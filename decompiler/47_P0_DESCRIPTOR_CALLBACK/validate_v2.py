#!/usr/bin/env python3
"""Replay exact original PE locks and conditional callback gate; no PE execution."""
import hashlib
import json
import struct
from pathlib import Path

HERE = Path(__file__).resolve().parent
E = json.loads((HERE / "evidence_v2.json").read_text(encoding="utf-8"))

class PE:
    def __init__(self, name):
        self.data = (HERE.parent / "sorteio_original" / name).read_bytes()
        assert hashlib.sha1(b"blob " + str(len(self.data)).encode() + b"\0" + self.data).hexdigest() == E["blobs"][name]
        p = self.u32(0x3c)
        assert self.data[p:p+4] == b"PE\0\0"
        op = p + 24
        assert self.u16(op) == 0x10b
        self.base = self.u32(op+28)
        self.sections = []
        s = op + self.u16(p+20)
        for i in range(self.u16(p+6)):
            a = s + 40*i
            self.sections.append((self.u32(a+12), self.u32(a+20), self.u32(a+16)))
    def u16(self, o): return struct.unpack_from("<H", self.data, o)[0]
    def u32(self, o): return struct.unpack_from("<I", self.data, o)[0]
    def at(self, va, n):
        for rva, raw, size in self.sections:
            delta = va-self.base-rva
            if 0 <= delta and delta+n <= size:
                result = self.data[raw+delta:raw+delta+n]
                assert len(result) == n
                return result
        raise ValueError(f"Unmapped VA: {va:08X}")
    def word(self, va): return struct.unpack("<I", self.at(va, 4))[0]

def main():
    dll, exe = PE("MSVBVM60.DLL"), PE("Sorteio.exe")
    for site, expected in E["locks"].items():
        raw = bytes.fromhex(expected)
        assert dll.at(int(site,16),len(raw)) == raw, site
    for site, target in E["edges"].items():
        va = int(site,16)
        raw = dll.at(va,5)
        assert raw[0] == 0xe8 and (va+5+struct.unpack("<i",raw[1:])[0]) & 0xffffffff == int(target,16), site
    for item in E["template_cells"]:
        base = int(item["base"],16)
        assert dll.at(base+0x37,1).hex() == "20"
        assert dll.word(base+0x14) == 0x6604a2dc
    guid = bytes.fromhex(E["descriptor"]["guid_raw"])
    hits = []
    for rva, raw, size in exe.sections:
        part = exe.data[raw:raw+size]
        start = 0
        while (i := part.find(guid,start)) != -1:
            hits.append(f"{exe.base+rva+i:08X}")
            start = i+1
    assert hits == E["descriptor"]["guid_hits"]
    assert exe.word(0x0040d944) == 0x004283ec
    assert not E["actual_descriptor_receiver_proven"] and not E["actual_callback_target_proven"]
    assert E["dsx_pending"] == 23 and E["new_confirmed_dsx_calls"] == 0
    print(json.dumps({"status":E["status"],"locks":len(E["locks"]),"edges":len(E["edges"]),"templates":2,"guid_hits":hits,"dsx_pending":23,"first_open_original_objective":6}))

if __name__ == "__main__":
    main()
