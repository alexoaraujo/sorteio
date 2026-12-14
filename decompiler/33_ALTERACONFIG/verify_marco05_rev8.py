#!/usr/bin/env python3
"""Verify reconstructed vtable installation and selected SEH instructions from original PE files."""
import argparse, hashlib, json, pathlib, struct
def need(ok,msg):
    if not ok: raise ValueError(msg)
def sha(b): return hashlib.sha256(b).hexdigest()
class PE:
    def __init__(self,path,expected,base):
        self.data=path.read_bytes();need(sha(self.data)==expected,"binary SHA256")
        p=struct.unpack_from("<I",self.data,60)[0];o=p+24
        need(self.data[p:p+4]==b"PE\0\0" and struct.unpack_from("<H",self.data,o)[0]==0x10b,"PE32")
        need(struct.unpack_from("<I",self.data,o+28)[0]==base,"image base")
        s=o+struct.unpack_from("<H",self.data,p+20)[0]
        self.sections=[struct.unpack_from("<IIII",self.data,s+i*40+8) for i in range(struct.unpack_from("<H",self.data,p+6)[0])]
    def read(self,r,n):
        for vs,va,size,raw in self.sections:
            if va<=r and r+n<=va+size:return self.data[raw+r-va:raw+r-va+n]
        raise ValueError(f"unmapped RVA {r:x}")
    def u(self,r): return struct.unpack("<I",self.read(r,4))[0]
    def w(self,r): return struct.unpack("<H",self.read(r,2))[0]
def main(binary,runtime,out):
    e=json.loads(pathlib.Path(__file__).with_name("MARCO05_REV8_VTABLES.json").read_text(encoding="utf-8"))
    a=PE(binary,e["source_sha256"],0x400000);rt=PE(runtime,e["runtime_sha256"],0x66000000)
    for x in e["runtime_checks"]:
        raw=bytes.fromhex(x["bytes"]);need(rt.read(x["rva"],len(raw))==raw,"runtime instruction")
    targets={}
    for t in e["tables"]:
        d=t["descriptor"]; count=a.w(d+0x60); stub=a.w(d+0x62)
        source=a.u(d+0x68)-0x400000; storage=a.u(d+0x6c)-0x400000
        need((count,stub,source,storage)==(t["count"],t["base_stub_count"],t["source"],t["storage"]),"descriptor layout")
        need(a.u(d+0xc)==0x400000+t["secondary_descriptor"],"secondary descriptor")
        need(t["vtable_rva"]==storage+12 and count==len(t["methods"]),"vtable base")
        for i,m in enumerate(t["methods"]):
            slot=4*(stub+7+i)
            need(slot==m["slot"] and source+4*i==m["source_rva"] and storage+12+slot==m["destination_rva"],"slot calculation")
            jump=a.u(source+4*i)-0x400000
            raw=a.read(jump,5);need(raw[0]==0xe9,"native jump")
            body=jump+5+struct.unpack_from("<i",raw,1)[0]
            need(jump==m["jump_rva"] and body==m["body_rva"],"native target")
            targets[(t["name"],slot)]=body
    for x in e["calls"]:
        raw=bytes.fromhex(x["bytes"]);need(a.read(x["rva"],len(raw))==raw and struct.unpack_from("<I",raw,2)[0]==x["slot"],"indirect call")
        need(targets[(x["table"],x["slot"])]==x["static_target_rva"],"static call target")
    g=e["global_array"];needle=struct.pack("<I",0x400000+g["rva"])
    need([i for i in range(len(a.data)-3) if a.data[i:i+4]==needle]==g["absolute_operand_offsets"],"global references")
    need(a.u(g["project_info_pointer_rva"])==0x400000+g["project_global_base"] and g["rva"]-g["project_global_base"]==g["relative_offset"],"project global base")
    need(a.read(g["assignment_rva"],6).hex()=="ff1518104000","global assignment")
    groups={(x["table"],x["slot"]) for x in e["calls"]}
    need((len(targets),len(groups),len(e["calls"]))==(14,5,12),"counts")
    out.mkdir(parents=True,exist_ok=False)
    result={"original_bytes_verified":True,"runtime_instruction_checks":len(e["runtime_checks"]),"static_slots":len(targets),"priority_groups":len(groups),"priority_calls":len(e["calls"]),"dynamic_validation":False,"confirmed_global_consumers":0,"semantic_equivalence":False}
    (out/"summary.json").write_text(json.dumps(result,indent=2,sort_keys=True)+"\n",encoding="utf-8");print(json.dumps(result))
if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("--binary",type=pathlib.Path,required=True);p.add_argument("--runtime",type=pathlib.Path,required=True);p.add_argument("--out",type=pathlib.Path,required=True);a=p.parse_args();main(a.binary,a.runtime,a.out)
