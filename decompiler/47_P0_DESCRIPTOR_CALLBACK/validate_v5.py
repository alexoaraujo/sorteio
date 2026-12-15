#!/usr/bin/env python3
"""Replay bounded original byte evidence and raw first-match selector."""
import json
import struct
from pathlib import Path
from validate_v3 import PE
HERE=Path(__file__).resolve().parent
E=json.loads((HERE/"evidence_v5.json").read_text(encoding="utf-8"))
def main():
    d,x=PE("MSVBVM60.DLL"),PE("Sorteio.exe")
    for va,raw in E["locks"].items():
        assert d.at(int(va,16),len(bytes.fromhex(raw)))==bytes.fromhex(raw),va
    for va,t in E["edges"].items():
        site=int(va,16)
        ins=d.at(site,5)
        assert ins[0]==0xe8 and (site+5+struct.unpack("<i",ins[1:])[0])&0xffffffff==int(t,16),va
    hdr=int(E["header"]["va"],16)
    count=struct.unpack("<H",x.at(hdr+0x46,2))[0]
    cur=x.word(hdr+0x50)
    assert count==12 and cur==0x4131a0
    rows=[]
    for i in range(count):
        size=x.word(cur)
        meta=cur+x.word(cur+4)
        assert size>=16 and cur<=meta<=cur+size-16
        rows.append(dict(index=i,base=f"{cur:08X}",size=size,metadata=f"{meta:08X}",guid=x.at(meta,16).hex()))
        cur+=size
    assert rows==E["rows"]
    guid=x.at(0x40d92c,16).hex()
    matches=[r["base"] for r in rows if r["guid"]==guid]
    assert matches==["004131A0","004132D0"] and matches[0]==E["lookup"]["first"]
    assert E["dsx_pending"]==23 and E["new_confirmed_dsx_calls"]==0
    assert not any(E[k] for k in ("tail_consumer_confirmed","actual_descriptor_receiver_proven","actual_callback_target_proven","descriptor_stream_producer_confirmed","original_objective6_closed","original_objective7_closed"))
    print(json.dumps({"status":E["status"],"locks":len(E["locks"]),"edges":len(E["edges"]),"raw_records":count,"raw_first_match":matches[0],"stream_attach_sites":len(E["stream_attach"]),"dsx_pending":23}))
if __name__=="__main__": main()
