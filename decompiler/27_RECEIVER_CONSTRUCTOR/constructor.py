#!/usr/bin/env python3
"""Revalidate the discovered reader constructor; prioritize unresolved record consumers."""
import argparse,json,pathlib,sqlite3,sys,tempfile,zipfile,shutil,struct
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/"decompiler/17_BASE_CONHECIMENTO"))
sys.path.insert(0,str(ROOT/"decompiler/26_DEF_USE"))
from historical_graph import require, relative
from com_dsx_graph import PEImage
from batch_knowledge import download,members,read_json,sha
from def_use import decoder,inst,snapshot_at
PIN=json.loads((HERE/"pin.json").read_text())
def write(p,v):p.write_text(json.dumps(v,indent=2,sort_keys=True)+"\n")
def pointer(img,va):
    raw=img.read_raw(va,4);require(raw is not None,"unmapped pointer");return int.from_bytes(raw,"little")
def rawrefs(img,val):
    needle=struct.pack("<I",val);result=[]
    for rva,n,raw in img.raw_sections:
        data=img.data[raw:raw+n];off=0
        while (i:=data.find(needle,off))>=0:
            result.append(img.base+rva+i);off=i+1
    return sorted(set(result))
def prefix(img,va,n):
    raw=img.read(va,n);require(raw is not None,"unmapped prefix")
    return [inst(i) for i in decoder().disasm(raw,va) if i.id]
def main():
    p=argparse.ArgumentParser();p.add_argument("--out",required=True,type=pathlib.Path);a=p.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh external output");out.mkdir(parents=True)
    with tempfile.TemporaryDirectory() as t:
        with zipfile.ZipFile(download(PIN["artifact"],pathlib.Path(t))) as z:
            require({"summary.json","recovery.sqlite","vtable_store_candidates.json","target_windows.json"}<=members(z),"input members")
            s=read_json(z,"summary.json");stores=read_json(z,"vtable_store_candidates.json");windows=read_json(z,"target_windows.json")
            require(s["positive_controls"]==s["anchored_controls_matched"]==s["whole_image_controls_matched"]==32 and s["dsx_pending"]==23,"def-use scope")
            with z.open("recovery.sqlite") as f,(out/"recovery.sqlite").open("wb") as g:shutil.copyfileobj(f,g)
    img=PEImage(ROOT/"decompiler/sorteio_original/MSVBVM60.DLL")
    target=[x for x in stores if x["module"]=="MSVBVM60.DLL" and x["value"]["constant"]==0x6602AE88]
    require(len(target)==1 and target[0]["va"]==0x660850D8,"reader store identity")
    row=target[0];raw=bytes.fromhex(row["bytes"]);va=row["va"]
    require(img.read(va,len(raw))==raw and row["size"]==4,"store bytes")
    trace=snapshot_at(img,0x660850C6,va+len(raw))
    event=trace[-1]["event"]
    require(event is not None and event[0]=="store" and event[1]["value"]["constant"]==0x6602AE88,"constructor local propagation")
    call=relative(img.read(0x6608515D,5),0x6608515D)
    require(call is not None and call[0]=="call" and call[1]==0x660850C6,"factory call")
    require(pointer(img,0x6602AEB8)==0x660851EF,"reader slot")
    require(pointer(img,0x6610DCCC)==pointer(img,0x6610DD0C)==0x66085131,"factory cells")
    require(pointer(img,0x6601A358)==0x6610DCB8,"record index 38")
    slot_event=windows["slot30_receiver"][-1]["event"]
    require(slot_event and slot_event[0]=="call","receiver window")
    db=sqlite3.connect(out/"recovery.sqlite")
    try:
        require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","source integrity")
        require(db.execute("SELECT count(*) FROM batch_checkpoints WHERE target=? AND json_extract(data,'$.source_sha256')=?",("decompiler/sorteio_original/MSVBVM60.DLL",img.sha)).fetchone()[0]==3,"runtime identity")
        for path,h in db.execute("SELECT path,sha256 FROM evidence_files"):
            if not path.endswith("/ULTIMO_PONTO.md"):require(sha(ROOT/path)==h,"historical evidence changed")
        callers=[];slot14=[];near=[]
        for rva,data in db.execute("SELECT rva,data FROM com_global_calls WHERE binary_sha256=?",(img.sha,)):
            c=json.loads(data);address=img.base+rva
            if c.get("direct_va") in (0x660850C6,0x66085131,0x66008109,0x6600811E,0x6608526D):
                callers.append({"va":address,**c})
            if c.get("slot")==0x14:
                slot14.append({"va":address,**c})
                if 0x66008000<=address<0x66009000:near.append({"va":address,**c})
        # This proximity is not a receiver identity; all +14 candidates stay unresolved.
        result={"store":{"va":va,"bytes":raw.hex(),"mnemonic":row["mnemonic"],"operand":row["operand"],"local_expression":event[1]},
                "factory_call":{"va":0x6608515D,"target":call[1],"bytes":call[2].hex()},
                "factory_cells":[0x6610DCCC,0x6610DD0C],"record_index_38":0x6610DCB8,"reader_slot30":0x660851EF,
                "reader_receiver_window":slot_event,"constructor_trace":trace,
                "constructor_prefix":prefix(img,0x660850C6,96),"factory_prefix":prefix(img,0x66085131,80),
                "reader_prefix":prefix(img,0x660851EF,96),
                "raw_pointer_refs":{hex(v):rawrefs(img,v) for v in (0x6602AE88,0x660850C6,0x66085131,0x6610DCB8,0x6610DCF8)},
                "direct_callers":callers,"runtime_slot14_candidates":slot14,"near_metadata_slot14_candidates":near,
                "receiver_confirmed":False,"record_factory_consumer_confirmed":False}
        db.execute("CREATE TABLE receiver_constructor_evidence(name TEXT PRIMARY KEY,data TEXT NOT NULL)")
        db.executemany("INSERT INTO receiver_constructor_evidence VALUES(?,?)",((k,json.dumps(v,sort_keys=True)) for k,v in result.items()))
        db.commit();require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","output integrity")
    finally:db.close()
    write(out/"receiver_constructor.json",result)
    summary={"source_artifact":PIN["artifact"]["id"],"installer":hex(va),"store_bytes":raw.hex(),"store_instruction":row["mnemonic"]+" "+row["operand"],
             "factory_call":hex(0x6608515D),"factory_target":hex(call[1]),"reader_slot30":hex(0x660851EF),
             "constructor_trace":[{"va":hex(x["va"]),"instruction":x["mnemonic"]+" "+x["operand"]} for x in trace],
             "raw_vtable_references":[hex(x) for x in result["raw_pointer_refs"][hex(0x6602AE88)]],
             "direct_callers":len(callers),"runtime_slot14_candidates":len(slot14),"near_metadata_slot14_candidates":len(near),
             "near_metadata_sites":[hex(x["va"]) for x in near],"record_factory_consumer_confirmed":False,
             "receiver_confirmed":False,"dsx_pending":23,"equivalence_certified":False}
    write(out/"summary.json",summary);print(json.dumps(summary,indent=2))
if __name__=="__main__":main()
