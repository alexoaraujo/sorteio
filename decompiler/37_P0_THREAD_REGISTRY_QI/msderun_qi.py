#!/usr/bin/env python3
"""Original MSDERUN class factory and QueryInterface: conditional static proof only."""
import argparse,json,pathlib,struct,sys
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/"decompiler/35_P0_STARTUP_STORAGE"))
from startup_storage import blob,PEImage,require,va,hx,rd32,own
E=json.loads((HERE/"msderun_qi_evidence.json").read_text())
def guid_scan(img,needle):
    p=struct.unpack_from("<I",img.data,60)[0]
    n=struct.unpack_from("<H",img.data,p+6)[0]
    st=p+24+struct.unpack_from("<H",img.data,p+20)[0]
    out=[]
    for i in range(n):
        o=st+i*40
        name=img.data[o:o+8].split(bytes(1),1)[0].decode("ascii")
        rva,length,off=struct.unpack_from("<III",img.data,o+12)
        j=off
        while (j:=img.data.find(needle,j,off+length))>=0:
            out.append({"va":hx(img.base+rva+j-off),"section":name});j+=1
    return out
def main():
    ap=argparse.ArgumentParser();ap.add_argument("--out",type=pathlib.Path,required=True);a=ap.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh external output");out.mkdir(parents=True)
    imgs={k:PEImage(ROOT/"decompiler/sorteio_original"/n) for k,n in (("runtime","MSVBVM60.DLL"),("msderun","MSDERUN.DLL"),("exe","Sorteio.exe"))}
    for k,img in imgs.items():require(blob(img)==E["blobs"][k],"source "+k)
    rt,d,x=imgs["runtime"],imgs["msderun"],imgs["exe"]
    for img,key in ((d,"locks"),(rt,"runtime_locks")):
        for site,raw in E[key].items():require(img.read_raw(va(site),len(bytes.fromhex(raw)))==bytes.fromhex(raw),"lock "+site)
    for site,target in E["edges"].items():
        b=d.read_raw(va(site),5);require(b[0]==0xe8 and (va(site)+5+struct.unpack_from("<i",b,1)[0])&0xffffffff==va(target),"edge "+site)
    for site,target in E["cells"].items():require(rd32(d,va(site))==va(target),"cell "+site)
    for name,a in E["anchors"].items():require(d.read_raw(va(a["site"]),len(bytes.fromhex(a["bytes"])))==bytes.fromhex(a["bytes"]),"anchor "+name)
    for site,target in E["runtime_edges"].items():
        b=rt.read_raw(va(site),5);require(b[0]==0xe8 and (va(site)+5+struct.unpack_from("<i",b,1)[0])&0xffffffff==va(target),"runtime edge "+site)
    for name,a in E["runtime_anchors"].items():require(rt.read_raw(va(a["site"]),len(bytes.fromhex(a["bytes"])))==bytes.fromhex(a["bytes"]),"runtime anchor "+name)
    require(x.read_raw(0x40d8fc,0x50)==bytes.fromhex(E["descriptor_hex"]),"descriptor")
    clsid=bytes.fromhex(E["iid_hex"]["clsid"])
    require(x.read_raw(0x40d92c,16)==clsid==d.read_raw(0x57212540,16),"CLSID equality")
    require(d.read_raw(0x57213020,16)==bytes.fromhex(E["iid_hex"]["dispatch"]),"IDispatch IID")
    require(d.read_raw(0x57213090,16)==bytes.fromhex(E["iid_hex"]["persist_init"]),"IPersistStreamInit IID")
    actual={n:guid_scan(d,bytes.fromhex(raw)) for n,raw in E["iid_hex"].items()}
    require(actual==E["iid_occurrences"],"GUID occurrence inventory")
    require(all(z["section"]==".rsrc" for z in actual["hidden"]) and len(actual["hidden"])==1,"hidden IID only resource")
    flows={name:own.structural_cfg(d,start,[(start,end)]) for name,(start,end) in E["ranges"].items()}
    require(guid_scan(rt,clsid)==[],"CLSID not embedded in runtime raw sections")
    critical=tuple(flows)
    for name in critical:require(not flows[name]["stops"] and not flows[name]["budget_exhausted"],"CFG "+name+": "+str(flows[name]["stops"]))
    summary={"semantic_status":"PARTIAL","locks":len(E["locks"])+len(E["runtime_locks"]),"direct_edges_verified":len(E["edges"]),"pointer_cells_verified":len(E["cells"]),"semantic_anchors":len(E["anchors"]),"runtime_edges_verified":len(E["runtime_edges"]),"runtime_anchors_verified":len(E["runtime_anchors"]),"external_idispatch_publication_conditional":True,"guid_occurrences":actual,"cfg":{n:{"instructions":len(f["instructions"]),"edges":len(f["edges"]),"stops":f["stops"],"budget_exhausted":f["budget_exhausted"]} for n,f in flows.items()},"original_class_callback":"57204458","factory_return_subobject_offset":"0C","nondelegating_iunknown_vtable":"57212998","dispatch_offset":"3C","dispatch_vtable":"57212740","persist_stream_init_offset":"48","persist_stream_init_vtable":"572126A0","persist_load_target":"57204C4C","hidden_iid_direct_qi_rejected_for_original_class":True,"effective_runtime_instance_confirmed":False,"first_unclosed":6,"dsx_pending":23,"new_confirmed_dsx_calls":0,"equivalence_certified":False}
    for name,v in (("summary",summary),("flows",flows)):
        (out/(name+".json")).write_text(json.dumps(v,indent=2,sort_keys=True)+chr(10),encoding="utf-8")
    print(json.dumps(summary,indent=2))
if __name__=="__main__":main()
