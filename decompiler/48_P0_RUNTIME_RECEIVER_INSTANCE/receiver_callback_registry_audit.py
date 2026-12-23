#!/usr/bin/env python3
"""Byte-locked static readback of the MSVBVM60 three-DWORD callback-like registry tuple."""
from __future__ import annotations

import argparse
import hashlib
import json
import pathlib
import sys

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parents[1]
sys.path.insert(0, str(ROOT / "_deps"))
sys.path.insert(0, str(ROOT / "decompiler/31_P0_OWNERSHIP"))
import capstone
from ownership_review import PEImage, require

SOURCE_SIZE = 1_386_496
SOURCE_SHA256 = "3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e"
SOURCE_BLOB = "794c35890febf980e4d86402a72bb58d83139110"

BYTE_LOCKS = {
    0x660049AD: "C745F840000000",
    0x660049B4: "BF40EC1066",
    0x660049B9: "FF75FC",
    0x660049BC: "6853860666",
    0x660049C1: "FF75F8",
    0x660049C4: "57",
    0x660049C5: "E8FB000000",
    0x660049CA: "FF75FC",
    0x660049CF: "6885860666",
    0x660049D4: "FF75F8",
    0x660049D7: "57",
    0x660049D8: "E8E8000000",
    0x66004AE2: "E82C000000",
    0x66004AF1: "E83A000000",
    0x66004B02: "E89D000000",
    0x66004B13: "8B4C24046A0333C05A030183C1044A75F86A3533D259F7F18BC2C20400",
    0x66068653: "53578B7C240C8B0FE835FFFFFF",
    0x6606865B: "E835FFFFFF",
    0x6606867E: "C20800",
}

CALL_TARGETS = {
    0x660049C5: 0x66004AC5,
    0x660049D8: 0x66004AC5,
    0x66004AE2: 0x66004B13,
    0x66004AF1: 0x66004B30,
    0x66004B02: 0x66004BA4,
    0x6606865B: 0x66068595,
}


def git_blob_sha(data: bytes) -> str:
    return hashlib.sha1(b"blob " + str(len(data)).encode() + b"\0" + data).hexdigest()


def rel32_target(img: PEImage, site: int) -> int:
    raw = img.read_raw(site, 5)
    require(raw is not None and raw[0] == 0xE8, f"expected E8 CALL at {site:08X}")
    disp = int.from_bytes(raw[1:5], "little", signed=True)
    return (site + 5 + disp) & 0xFFFFFFFF


def disassemble(img: PEImage, start: int, end: int):
    raw = img.read_raw(start, end - start)
    require(raw is not None, f"unmapped code window {start:08X}-{end:08X}")
    md = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    return [
        {"va": f"{ins.address:08X}", "bytes": bytes(ins.bytes).hex(),
         "mnemonic": ins.mnemonic, "op_str": ins.op_str}
        for ins in md.disasm(raw, start)
    ]


def run_audit(source: pathlib.Path | None = None):
    source = source or ROOT / "decompiler/sorteio_original/MSVBVM60.DLL"
    img = PEImage(source)
    digest = hashlib.sha256(img.data).hexdigest()
    require(len(img.data) == SOURCE_SIZE, "MSVBVM60.DLL size mismatch")
    require(digest == SOURCE_SHA256, "MSVBVM60.DLL SHA-256 mismatch")
    require(git_blob_sha(img.data) == SOURCE_BLOB, "MSVBVM60.DLL Git blob mismatch")

    locked = {}
    for address, expected_hex in BYTE_LOCKS.items():
        actual = img.read_raw(address, len(bytes.fromhex(expected_hex)))
        require(actual == bytes.fromhex(expected_hex), f"byte-lock mismatch at {address:08X}")
        locked[f"{address:08X}"] = expected_hex.lower()

    call_targets = {}
    for site, expected in CALL_TARGETS.items():
        actual = rel32_target(img, site)
        require(actual == expected, f"CALL target mismatch at {site:08X}: {actual:08X}")
        call_targets[f"{site:08X}"] = f"{actual:08X}"

    # The three tuple fields are copied from arguments 2..4 by 66004AC5.
    # Caller push order (right-to-left) supplies [0x40, callback VA, [EBP-4]].
    report = {
        "status": "PASS_STATIC_REGISTRY_TUPLE_READBACK",
        "source": {
            "file": source.name, "size": len(img.data),
            "sha256": digest, "git_blob_sha1": git_blob_sha(img.data),
        },
        "registration_candidate": {
            "table_va": "6610EC40",
            "registration_helper_va": "66004AC5",
            "call_sites": ["660049C5", "660049D8"],
            "tuple_1": ["00000040", "66068653", "[EBP-4]"],
            "tuple_2": ["00000040", "66068685", "[EBP-4]"],
            "tuple_field_meanings": "UNRESOLVED",
            "containing_function_owner_cfg_anchored": False,
        },
        "registry_helper": {
            "entry_va": "66004AC5",
            "return": "RET 10h",
            "hash_helper_va": "66004B13",
            "lookup_helper_va": "66004B30",
            "insert_or_expand_helper_va": "66004BA4",
            "hash": "sum of three DWORD tuple fields modulo 0x35 (53)",
            "behavior": [
                "copy three tuple fields from arguments 2..4",
                "compute bucket index through 66004B13",
                "search the bucket chain through 66004B30",
                "if no matching tuple is found, enter 66004BA4 allocation/copy/link path",
            ],
            "does_not_prove_callback_invocation": True,
        },
        "callback_like_wrapper_66068653": {
            "entry_va": "66068653",
            "argument_1": "pointer to a DWORD containing the receiver pointer",
            "receiver_load": "66068659 MOV ECX,[EDI]",
            "callee_va": "66068595",
            "call_site_va": "6606865B",
            "argument_2": "pointer used by the negative-HRESULT path",
            "return": "RET 8",
            "symbolic_role": "UNRESOLVED",
        },
        "disassembly": {
            "registration_sequence": disassemble(img, 0x660049AD, 0x660049E0),
            "registry_helper": disassemble(img, 0x66004AC5, 0x66004B11),
            "hash_helper": disassemble(img, 0x66004B13, 0x66004B30),
            "lookup_helper": disassemble(img, 0x66004B30, 0x66004BA4),
            "insert_or_expand_helper": disassemble(img, 0x66004BA4, 0x66004D59),
            "callback_wrapper": disassemble(img, 0x66068653, 0x66068685),
        },
        "byte_locks": locked,
        "validated_rel32_call_targets": call_targets,
        "limits": [
            "The 0x40 and [EBP-4] tuple-field meanings are not identified.",
            "The registration sequence's containing function entry/owner CFG is not anchored by this audit.",
            "The table's later lookup consumer and indirect callback invocation are not proven.",
            "No COM interface, class, IID, IStream identity, or receiver-instance alias is inferred.",
            "No original EXE, DLL, OCX, or TLB was executed or modified.",
        ],
        "callback_invocation_confirmed": False,
        "receiver_identity_confirmed": False,
        "semantic_equivalence": False,
    }
    return report


def main():
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--source", type=pathlib.Path, default=ROOT / "decompiler/sorteio_original/MSVBVM60.DLL")
    ap.add_argument("--out", required=True, type=pathlib.Path)
    args = ap.parse_args()
    if args.out.exists():
        raise SystemExit(f"output already exists: {args.out}")
    report = run_audit(args.source)
    args.out.mkdir(parents=True)
    target = args.out / "callback-registry-audit.json"
    target.write_text(json.dumps(report, indent=2, sort_keys=True) + "\n", encoding="utf-8")
    print(json.dumps({
        "status": report["status"],
        "tuple_1": report["registration_candidate"]["tuple_1"],
        "tuple_2": report["registration_candidate"]["tuple_2"],
        "call_targets": report["validated_rel32_call_targets"],
        "callback_invocation_confirmed": report["callback_invocation_confirmed"],
        "receiver_identity_confirmed": report["receiver_identity_confirmed"],
    }, indent=2, sort_keys=True))


if __name__ == "__main__":
    main()
