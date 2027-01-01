from __future__ import annotations

import argparse
import base64
import csv
import hashlib
import json
import struct
from pathlib import Path
from typing import Any

EXPECTED_SIZE = 18_868
EXPECTED_SHA256 = "129623e099225137f0faa6aa47b5ec7468de6e9f886ec73b1479a1454d8110d5"
NAME_TABLE_OFFSET = 0x30E8
DISPATCH = {"pblk": 0x13B7, "funcs_off": 0x16, "func_count": 14, "vars_off": 0x176, "var_count": 83}
EVENTS = {"pblk": 0x1DB4, "funcs_off": 0x16, "func_count": 23, "vars_off": 0xFFFF, "var_count": 0}
VARTYPES = {
    0: "EMPTY", 1: "NULL", 2: "I2", 3: "I4", 4: "R4", 5: "R8", 6: "CY", 7: "DATE",
    8: "BSTR", 9: "DISPATCH", 10: "ERROR", 11: "BOOL", 12: "VARIANT", 13: "UNKNOWN",
    14: "DECIMAL", 16: "I1", 17: "UI1", 18: "UI2", 19: "UI4", 20: "I8", 21: "UI8",
    22: "INT", 23: "UINT", 24: "VOID", 26: "PTR", 27: "SAFEARRAY", 28: "CARRAY", 29: "USERDEFINED",
}


def read_name(data: bytes, offset: int, previous: str | None = None) -> str | None:
    if offset in (0xFFFE, 0xFFFF):
        return previous if offset == 0xFFFE else None
    pos = NAME_TABLE_OFFSET + (offset & 0xFFFE) + 8
    if pos >= len(data):
        raise ValueError(f"name offset out of bounds: {offset:#x}")
    end = data.find(b"\0", pos)
    if end < 0:
        raise ValueError(f"unterminated name at {pos:#x}")
    return data[pos:end].decode("latin-1")


def read_type(data: bytes, pblk: int, value: int, *, inline: bool) -> dict[str, Any]:
    pos = None if inline else pblk + value
    raw = value if inline else struct.unpack_from("<H", data, pos)[0]
    pointer = (raw & 0x0E00) == 0x0E00
    base = raw & 0x3F
    result: dict[str, Any] = {"raw": raw, "vartype": VARTYPES.get(base, f"VT_{base}"), "pointer": pointer}
    if base == 29:
        if pos is None:
            raise ValueError("inline VT_USERDEFINED has no reference index")
        result["ref_index"] = struct.unpack_from("<H", data, pos + 2)[0] // 4
    elif base == 26:
        if pos is None:
            raise ValueError("inline VT_PTR has no target descriptor")
        nested = struct.unpack_from("<H", data, pos + 2)[0]
        result["target"] = read_type(data, pblk, nested, inline=False)
    elif base in (27, 28):
        if pos is None:
            raise ValueError("inline array type has no descriptor")
        result["element_raw"] = struct.unpack_from("<H", data, pos + 2)[0]
    return result


def read_function_chain(data: bytes, spec: dict[str, int]) -> list[dict[str, Any]]:
    pblk = spec["pblk"]
    off = spec["funcs_off"]
    rows: list[dict[str, Any]] = []
    visited: set[int] = set()
    for _ in range(spec["func_count"]):
        if off in visited:
            raise ValueError(f"function chain loop at {off:#x}")
        visited.add(off)
        pos = pblk + off
        if pos + 22 > len(data):
            raise ValueError(f"function record out of bounds at {pos:#x}")
        magic, inv, nxt, name_off, dispid, helpcontext, helpstring, arg_off, nacc, retnextopt, rettype, vtblpos = struct.unpack_from("<BBHHIHHHBBHH", data, pos)
        if magic & 0xDF not in (0x4C, 0xCB, 0x8B):
            raise ValueError(f"unexpected function magic {magic:#x} at {pos:#x}")
        name = read_name(data, name_off)
        nparams = nacc >> 3
        args: list[dict[str, Any]] = []
        if arg_off != 0xFFFF:
            arg_pos = pblk + arg_off
            if arg_pos + nparams * 4 > len(data):
                raise ValueError(f"argument table out of bounds at {arg_pos:#x}")
            for j in range(nparams):
                name_word, type_word = struct.unpack_from("<HH", data, arg_pos + j * 4)
                param_name = read_name(data, name_word)
                type_inline = bool(name_word & 1)
                type_info = read_type(data, pblk, type_word, inline=type_inline)
                raw_param_type = type_word if type_inline else struct.unpack_from("<H", data, pblk + type_word)[0]
                direction_bits = raw_param_type & 0xC000
                if direction_bits == 0xC000:
                    parameter_flags = "PARAMFLAG_NONE"
                elif direction_bits == 0x8000:
                    parameter_flags = "PARAMFLAG_FIN|PARAMFLAG_FOUT"
                elif direction_bits == 0x4000:
                    parameter_flags = "PARAMFLAG_FOUT"
                else:
                    parameter_flags = "PARAMFLAG_FIN"
                args.append({"name": param_name, "type": type_info, "parameter_flags": parameter_flags, "lcid": bool(raw_param_type & 0x2000), "retval": bool(raw_param_type & 0x0080)})
        return_type = read_type(data, pblk, rettype, inline=bool(retnextopt & 0x80))
        rows.append({
            "name": name,
            "dispid": dispid if dispid < 0x80000000 else dispid - 0x100000000,
            "invoke_kind": inv >> 4,
            "parameter_count": nparams,
            "parameters": args,
            "return_type": return_type,
            "vtable_position_raw": vtblpos,
            "magic": magic,
            "record_offset": pos,
        })
        if nxt == 0xFFFF:
            break
        off = nxt
    if len(rows) != spec["func_count"]:
        raise ValueError(f"function count mismatch: {len(rows)} != {spec['func_count']}")
    return rows


def read_variable_chain(data: bytes, spec: dict[str, int]) -> list[dict[str, Any]]:
    pblk = spec["pblk"]
    off = spec["vars_off"]
    rows: list[dict[str, Any]] = []
    visited: set[int] = set()
    previous_name = None
    for _ in range(spec["var_count"]):
        if off in visited:
            raise ValueError(f"variable chain loop at {off:#x}")
        visited.add(off)
        pos = pblk + off
        if pos + 16 > len(data):
            raise ValueError(f"variable record out of bounds at {pos:#x}")
        magic, flags, nxt, name_off, byte_offs, type_word, memid, helpcontext, helpstring = struct.unpack_from("<BBHHHHIHH", data, pos)
        if magic not in (0x0A, 0x2A):
            raise ValueError(f"unexpected variable magic {magic:#x} at {pos:#x}")
        name = read_name(data, name_off, previous_name)
        previous_name = name
        type_info = read_type(data, pblk, type_word, inline=bool(flags & 0x02))
        rows.append({
            "name": name,
            "dispid": memid if memid < 0x80000000 else memid - 0x100000000,
            "type": type_info,
            "readonly": bool(flags & 0x80),
            "byte_offset": byte_offs,
            "flags": flags,
            "record_offset": pos,
        })
        if nxt == 0xFFFF:
            break
        off = nxt
    if len(rows) != spec["var_count"]:
        raise ValueError(f"variable count mismatch: {len(rows)} != {spec['var_count']}")
    return rows


def parse(data: bytes) -> dict[str, Any]:
    if not data.startswith(b"SLTG"):
        raise ValueError("input does not have SLTG signature")
    if len(data) != EXPECTED_SIZE:
        raise ValueError(f"unexpected payload size: {len(data)}")
    digest = hashlib.sha256(data).hexdigest()
    if digest != EXPECTED_SHA256:
        raise ValueError(f"unexpected payload SHA-256: {digest}")
    dispatch = read_function_chain(data, DISPATCH)
    events = read_function_chain(data, EVENTS)
    properties = read_variable_chain(data, DISPATCH)
    assert len(dispatch) == 14 and len(events) == 23 and len(properties) == 83
    assert next(x for x in events if x["name"] == "Change")["dispid"] == 2
    assert next(x for x in properties if x["name"] == "InputMask")["dispid"] == 2
    assert next(x for x in properties if x["name"] == "Text")["dispid"] == -517
    return {
        "source_size": len(data),
        "source_sha256": digest,
        "name_table_offset": NAME_TABLE_OFFSET,
        "interfaces": [
            {"name": "_DMask", "iid": "AE34E621-D33A-11CF-907D-444553540000", "kind": "dispatch", "functions": dispatch, "properties": properties},
            {"name": "_DMaskEvents", "iid": "AE34E622-D33A-11CF-907D-444553540000", "kind": "dispinterface-events", "functions": events, "properties": []},
        ],
    }


def write_outputs(report: dict[str, Any], out_dir: Path) -> None:
    out_dir.mkdir(parents=True, exist_ok=True)
    (out_dir / "gtmask32-member-inventory.json").write_text(json.dumps(report, indent=2), encoding="utf-8")
    with (out_dir / "gtmask32-member-inventory.csv").open("w", newline="", encoding="utf-8") as f:
        writer = csv.writer(f)
        writer.writerow(["interface", "kind", "member", "dispid", "parameter_count", "parameters", "return_type", "vtable_position_raw", "property_type", "readonly"])
        for interface in report["interfaces"]:
            for fn in interface["functions"]:
                writer.writerow([interface["name"], "function/event", fn["name"], fn["dispid"], fn["parameter_count"], json.dumps(fn["parameters"], separators=(",", ":")), json.dumps(fn["return_type"], separators=(",", ":")), fn["vtable_position_raw"], "", ""])
            for prop in interface["properties"]:
                writer.writerow([interface["name"], "property", prop["name"], prop["dispid"], 0, "[]", "", "", json.dumps(prop["type"], separators=(",", ":")), prop["readonly"]])


def main() -> int:
    parser = argparse.ArgumentParser()
    parser.add_argument("--input", required=True, type=Path)
    parser.add_argument("--out-dir", required=True, type=Path)
    args = parser.parse_args()
    report = parse(args.input.read_bytes())
    write_outputs(report, args.out_dir)
    print("GTMask32 members:", len(report["interfaces"][0]["functions"]), "dispatch functions;", len(report["interfaces"][1]["functions"]), "events;", len(report["interfaces"][0]["properties"]), "properties")
    return 0

if __name__ == "__main__":
    raise SystemExit(main())
