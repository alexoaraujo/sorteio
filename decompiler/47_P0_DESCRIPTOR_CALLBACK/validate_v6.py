#!/usr/bin/env python3
"""Replay pinned normalization origins, record-offset census and IStream copyback."""
import csv
import json
import struct
from pathlib import Path
from validate_v3 import PE

HERE = Path(__file__).resolve().parent
E = json.loads((HERE / "evidence_v6.json").read_text(encoding="utf-8"))

def main():
    d, x = PE("MSVBVM60.DLL"), PE("Sorteio.exe")
    for group in ("locks", "windows"):
        for va, raw in E[group].items():
            expected = bytes.fromhex(raw)
            assert d.at(int(va, 16), len(expected)) == expected, (group, va)
    base = x.word(0x40ceac + 0x50)
    count = struct.unpack("<H", x.at(0x40ceac + 0x46, 2))[0]
    assert base == int(E["header"]["base"], 16) and count == E["header"]["count"] == 12
    cur = base
    rows, normalized = [], []
    hx = lambda n: f"{n:08X}"
    for i in range(count):
        size = x.word(cur)
        raw = x.at(cur, size)
        u = lambda k: struct.unpack_from("<I", raw, k)[0]
        hits = [k for k in range(size - 3) if u(k) == cur + k - base]
        rows.append(dict(base=hx(cur), size=size, last_dword=hx(u(size-4)), self_offset_hits=hits))
        if i < 2:
            off = u(4)
            normalized.append({
                "base": hx(cur), "size": size, "metadata": hx(cur+off),
                "out_original": {"+00": hx(cur+off), "+24": hx(cur+u(0x28)), "+04": hx(cur+u(0x2c)), "+08": hx(cur+u(0x30))},
                "out_copy": {"+28": u(0x1c), "+30": 0},
                "out_scalar_2c": hx(u(0x20)),
                "count_metadata_92": struct.unpack_from("<H", raw, off+0x92)[0],
                "raw_18": u(0x18), "tail_relative": hx(u(size-4)),
            })
        cur += size
    assert rows == E["rows"] and normalized == E["de"]
    assert normalized[0]["metadata"] != normalized[1]["metadata"]
    assert all(n["count_metadata_92"] == n["raw_18"] == 0 for n in normalized)
    assert [n["tail_relative"] for n in normalized] == ["0000012C", "0000025C"]
    for site in E["stream_copyback"]:
        assert d.at(int(site["site"],16), 3) == bytes.fromhex("ff511c")
        assert d.at(int(site["cleanup"],16), 3) == bytes.fromhex("ff5108")
    path = HERE.parent / "15_SORTEIO_EXE/03_CONTRATOS/DSX_CALL_COVERAGE.csv"
    with path.open(encoding="utf-8", newline="") as f:
        pending = [{"dispid": r["command_dispid"], "name": r["command"], "recordset": r["recordset_dispid"]} for r in csv.DictReader(f) if r["corroborated_calls"] == "0"]
    assert pending == E["pending"] and len(pending) == 23
    assert sum(r["recordset"] == "FFFFFFFF" for r in pending) == 12
    assert E["dsx_pending"] == 23 and E["new_confirmed_dsx_calls"] == 0
    assert not any(E[k] for k in ("tail_consumer_confirmed","actual_descriptor_receiver_proven","actual_callback_target_proven","descriptor_stream_producer_confirmed","methodlink_base_confirmed","original_objective6_closed","original_objective7_closed"))
    print(json.dumps({"status": E["status"], "locks": len(E["locks"]), "windows": len(E["windows"]), "raw_records": count, "normalized_origins": len(normalized), "copyback_sites": len(E["stream_copyback"]), "dsx_pending": len(pending), "new_confirmed_dsx_calls": 0}))

if __name__ == "__main__":
    main()
