#!/usr/bin/env python3
"""Validate original descriptor-array evidence without executing VB6."""
import argparse, hashlib, json, pathlib, struct, zipfile
def need(ok,msg):
    if not ok: raise ValueError(msg)
def sha(b): return hashlib.sha256(b).hexdigest()
def main(binary,runtime,out):
    e=json.loads(pathlib.Path(__file__).with_name("MARCO05_REV3_EVIDENCE.json").read_text(encoding="utf-8"))
    b=binary.read_bytes();need(sha(b)==e["source_sha256"],"source hash")
    u=lambda r:struct.unpack_from("<I",b,r)[0]
    p=u(0x3c);s=p+24+struct.unpack_from("<H",b,p+20)[0]
    need(b[s:s+8].rstrip(b"\0")==b".text" and u(s+12)==u(s+20)==0x1000,"raw mapping")
    def verify(i):
        r=i["rva"];v=bytes.fromhex(i["bytes"]);need(b[r:r+len(v)]==v,"original instruction")
    pairs=e["procedure"]["pairs"];need(len(pairs)==10,"pair count")
    for n,x in enumerate(pairs):
        r=x["literal_rva"];v=x["key"].encode("utf-16le")
        need(u(r-4)==len(v) and b[r:r+len(v)]==v,"key")
        need(x["array_indices"]==[2*n,2*n+1] and x["field_offset"]==0x34+4*n,"pair layout")
        need(x["variant_type"]==(0x4002 if n==9 else 0x4008),"type")
        for k in ("key_instruction","field_instruction","type_instruction","copy_instruction","zero_instruction"):verify(x[k])
    for i in e["instruction_checks"]:verify(i)
    for i in e["descriptor_pointer_checks"]:need(u(i["rva"])==i["value"],"descriptor pointer")
    r=e["additional_runtime_export"];need(sha(runtime.read_bytes())==r["archive_sha256"],"runtime archive")
    with zipfile.ZipFile(runtime) as z:
        m=json.loads(z.read("checkpoint.json"));need(set(z.namelist())==set(m["files"])|{"checkpoint.json"},"manifest")
        for n,v in m["files"].items():need(sha(z.read(n))==v["sha256"] and len(z.read(n))==v["size"],"manifest entry")
        ex=[x for x in json.loads(z.read("contracts.json"))["exports"] if x["ordinal"]==r["ordinal"]]
        need(len(ex)==1 and ex[0]["name"]==r["name"] and not ex[0]["forwarder"],"runtime export")
    out.mkdir(parents=True,exist_ok=False)
    result={"source_sha256":sha(b),"pairs_verified":len(pairs),"instruction_checks":len(e["instruction_checks"])+5*len(pairs),"descriptor_pointers_verified":len(e["descriptor_pointer_checks"]),"rtcArray_export_verified":True,"exact_slot_destinations_confirmed":0,"semantic_equivalence":False}
    (out/"summary.json").write_text(json.dumps(result,indent=2,sort_keys=True)+"\n",encoding="utf-8")
    print(json.dumps(result))
if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("--binary",type=pathlib.Path,required=True);p.add_argument("--runtime",type=pathlib.Path,required=True);p.add_argument("--out",type=pathlib.Path,required=True);a=p.parse_args();main(a.binary,a.runtime,a.out)
