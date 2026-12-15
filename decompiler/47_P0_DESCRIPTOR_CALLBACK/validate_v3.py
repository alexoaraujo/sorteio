#!/usr/bin/env python3
"""Recheck pinned original bytes; passing cannot certify runtime identity."""
import hashlib
import json
import struct
from pathlib import Path
HERE = Path(__file__).resolve().parent
E = json.loads((HERE / "evidence_v3.json").read_text(encoding="utf-8"))
class PE:
    def __init__(self, name):
        self.data = (HERE.parent / "sorteio_original" / name).read_bytes()
        assert hashlib.sha1(b"blob " + str(len(self.data)).encode() + b"\0" + self.data).hexdigest() == E["blobs"][name]
        p = self.u32(60)
        assert self.data[p:p+4] == b"PE\0\0"
        op = p+24
        assert self.u16(op) == 0x10b
        self.base = self.u32(op+28)
        s = op+self.u16(p+20)
        self.sections = [(self.u32(s+i*40+12),self.u32(s+i*40+20),self.u32(s+i*40+16)) for i in range(self.u16(p+6))]
    def u32(self,o): return struct.unpack_from("<I",self.data,o)[0]
    def u16(self,o): return struct.unpack_from("<H",self.data,o)[0]
    def at(self,va,n):
        for rva,raw,size in self.sections:
            delta=va-self.base-rva
            if 0<=delta and delta+n<=size:
                result=self.data[raw+delta:raw+delta+n]
                assert len(result)==n
                return result
        raise ValueError(f"unmapped {va:08X}")
    def word(self,va): return struct.unpack("<I",self.at(va,4))[0]
def main():
    images={name:PE(name) for name in E["blobs"]}
    dll=images["MSVBVM60.DLL"]
    for name,locks in E["locks"].items():
        for va,expected in locks.items():
            raw=bytes.fromhex(expected)
            assert images[name].at(int(va,16),len(raw))==raw,(name,va)
    for va,target in E["edges"].items():
        site=int(va,16)
        raw=dll.at(site,5)
        assert raw[0]==0xe8 and (site+5+struct.unpack("<i",raw[1:])[0])&0xffffffff==int(target,16),va
    for table in E["layout"]:
        for i,target in enumerate(table["slots"]):
            assert dll.word(int(table["table"],16)+4*i)==int(target,16),table
    for va,expected in E["pointer_checks"]:
        name="Sorteio.exe" if va.startswith("00") else "MSDERUN.DLL"
        assert images[name].word(int(va,16))==expected,va
    assert E["dsx_pending"]==23 and E["new_confirmed_dsx_calls"]==0
    assert not any(E[k] for k in ("actual_descriptor_receiver_proven","actual_callback_target_proven","descriptor_stream_producer_confirmed","original_objective6_closed","original_objective7_closed"))
    print(json.dumps({"status":E["status"],"locks":sum(map(len,E["locks"].values())),"edges":len(E["edges"]),"table_cells":sum(len(t["slots"]) for t in E["layout"]),"dsx_pending":23}))
if __name__=="__main__": main()
