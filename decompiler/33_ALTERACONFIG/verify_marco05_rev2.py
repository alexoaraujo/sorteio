#!/usr/bin/env python3
"""Verify native thunk/metadata and slot evidence without executing the utility."""
import argparse, hashlib, json, pathlib, struct, zipfile
def need(ok,msg):
    if not ok: raise ValueError(msg)
def digest(b): return hashlib.sha256(b).hexdigest()
def main(binary,runtime,out):
    ev=json.loads(pathlib.Path(__file__).with_name("MARCO05_REV2_EVIDENCE.json").read_text(encoding="utf-8"))
    b=binary.read_bytes(); need(digest(b)==ev["source_sha256"],"source hash")
    u=lambda r:struct.unpack_from("<I",b,r)[0]
    pe=u(0x3c); s=pe+24+struct.unpack_from("<H",b,pe+20)[0]
    need(b[s:s+8].rstrip(b"\0")==b".text" and u(s+12)==u(s+20)==0x1000,"text mapping")
    links=0
    for t in ev["thunks"]:
        r=t["rva"]; need(b[r:r+4]==bytes.fromhex("816c2404") and b[r+8]==0xe9,"thunk opcode")
        need(u(r+4)==t["adjustment"] and r+13+struct.unpack_from("<i",b,r+9)[0]==t["target_rva"],"thunk target")
        if t["pointer_rva"] is not None:
            need(u(t["pointer_rva"])==0x400000+r,"metadata pointer"); links+=1
    for e in ev["events"]:
        r=e["literal_rva"]; raw=e["name"].encode("utf-16le")
        need(u(r-4)==len(raw) and b[r:r+len(raw)]==raw,"event literal")
        p=e["guard_call_rva"]; need(b[p]==0xe8 and p+5+struct.unpack_from("<i",b,p+1)[0]==0xb5d0,"guard call")
        need(any(t["rva"]==e["thunk_rva"] and t["target_rva"]==e["body_rva"] for t in ev["thunks"]),"body mapping")
    for q in ev["slot704"]:
        r=q["site_rva"]; need(b[r:r+6].hex()==q["bytes"],"slot704")
    cr=ev["cripto"];need(u(cr["name_table_rva"])==0x400000+cr["name_rva"] and b[cr["name_rva"]:cr["name_rva"]+7]==b"CRIPTO\0","CRIPTO name pointer")
    need(b[cr["return_rva"]:cr["return_rva"]+3]==bytes.fromhex("c21000"),"CRIPTO ret")
    raw=runtime.read_bytes();need(digest(raw)==ev["runtime_archive"]["sha256"],"runtime ZIP hash")
    with zipfile.ZipFile(runtime) as z:
        m=json.loads(z.read("checkpoint.json"))
        need(set(z.namelist())==set(m["files"])|{"checkpoint.json"},"manifest set")
        for n,v in m["files"].items():need(digest(z.read(n))==v["sha256"] and len(z.read(n))==v["size"],"runtime manifest")
        ex={x["ordinal"]:x for x in json.loads(z.read("contracts.json"))["exports"]}
        for x in cr["runtime_contracts"]:need(all(ex[x["ordinal"]][k]==v for k,v in x.items()) and ex[x["ordinal"]]["forwarder"] is None,"runtime export")
    need((len(ev["thunks"]),links,len(ev["events"]),len(ev["slot704"]))==(14,8,6,4),"counts")
    out.mkdir(parents=True,exist_ok=False)
    summary={"source_sha256":digest(b),"thunks":14,"metadata_pointer_links":links,"named_body_candidates":6,"slot704_sites":4,"runtime_exports_verified":4,"exact_slot_destinations_confirmed":0,"semantic_equivalence":False}
    (out/"summary.json").write_text(json.dumps(summary,sort_keys=True,indent=2)+"\n",encoding="utf-8")
    print(json.dumps(summary))
if __name__=="__main__":
    p=argparse.ArgumentParser();p.add_argument("--binary",type=pathlib.Path,required=True);p.add_argument("--runtime",type=pathlib.Path,required=True);p.add_argument("--out",type=pathlib.Path,required=True);a=p.parse_args();main(a.binary,a.runtime,a.out)
