#!/usr/bin/env python3
"""Replay record distinction, constructor candidates and stream anchors."""
import json
import struct
import hashlib
from pathlib import Path
from validate_v3 import PE
HERE=Path(__file__).resolve().parent
E=json.loads((HERE/"evidence_v4.json").read_text(encoding="utf-8"))
def main():
    d,x=PE("MSVBVM60.DLL"),PE("Sorteio.exe")
    for name,im in (("MSVBVM60.DLL",d),("Sorteio.exe",x)):
        assert hashlib.sha1(b"blob "+str(len(im.data)).encode()+b"\0"+im.data).hexdigest()==E["blobs"][name]
    a,b=x.at(0x4131a0,304),x.at(0x4132d0,304)
    assert [i for i,(p,q) in enumerate(zip(a,b)) if p!=q]==[300,301]
    assert (x.word(0x4132cc),x.word(0x4133fc))==(300,604)
    for row in E["constructor_candidates"]:
        site=int(row["site"],16)
        assert d.at(site-11,11)==bytes.fromhex("568bf1ff74240cff74240c")
        ins=d.at(site,5)
        assert ins[0]==0xe8 and (site+5+struct.unpack("<i",ins[1:])[0])&0xffffffff==0x66033014
        assert d.at(int(row["primary_store"],16),6)==b"\xc7\x06"+struct.pack("<I",int(row["primary_table"],16))
    assert len(E["constructor_candidates"])==25
    assert len({r["primary_table"] for r in E["constructor_candidates"]})==25
    for site,raw in E["checks"].items():
        assert d.at(int(site,16),len(bytes.fromhex(raw)))==bytes.fromhex(raw),site
    assert b"\x93\xb2" not in x.at(0x4283ec,0x3c9d)
    assert E["dsx_pending"]==23 and E["new_confirmed_dsx_calls"]==0
    assert not any(E[k] for k in ("actual_descriptor_receiver_proven","actual_callback_target_proven","descriptor_stream_producer_confirmed","original_objective6_closed","original_objective7_closed"))
    print(json.dumps({"status":E["status"],"constructor_candidates":25,"distinct_tables":25,"record_equal_bytes":302,"stream_anchors":len(E["checks"]),"dsx_pending":23}))
if __name__=="__main__": main()
