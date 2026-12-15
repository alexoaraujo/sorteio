#!/usr/bin/env python3
"""Startup external class records and factory-cache proof, without PE execution."""
import argparse,json,pathlib,struct,sys
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/"decompiler/35_P0_STARTUP_STORAGE"))
from startup_storage import blob,PEImage,require,va,hx,rd16,rd32,own,import_at
E=json.loads((HERE/"class_registry_evidence.json").read_text())
def main():
    ap=argparse.ArgumentParser();ap.add_argument("--out",type=pathlib.Path,required=True);a=ap.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh external output");out.mkdir(parents=True)
    r=PEImage(ROOT/"decompiler/sorteio_original/MSVBVM60.DLL");x=PEImage(ROOT/"decompiler/sorteio_original/Sorteio.exe")
    require(blob(r)==E["blobs"]["runtime"] and blob(x)==E["blobs"]["exe"],"source blobs")
    for site,raw in E["locks"].items():require(r.read_raw(va(site),len(bytes.fromhex(raw)))==bytes.fromhex(raw),"lock "+site)
    for site,target in E["edges"].items():
        b=r.read_raw(va(site),5);require(b[0]==0xe8 and (va(site)+5+struct.unpack_from("<i",b,1)[0])&0xffffffff==va(target),"edge "+site)
    for n,a in E["anchors"].items():require(r.read_raw(va(a["site"]),len(bytes.fromhex(a["bytes"])))==bytes.fromhex(a["bytes"]),"anchor "+n)
    count=rd16(x,0x40ceac+0x46);p=rd32(x,0x40ceac+0x50)
    require(count==12 and p==0x4131a0,"startup external record array")
    records=[]
    for i in range(count):
        length=rd32(x,p);q=p+rd32(x,p+4)
        require(0x40<=length<=0x10000 and p<=q and q+0x8a<=p+length,"record bounds")
        records.append({"index":i,"address":hx(p),"length":length,"metadata":hx(q),"clsid_raw":x.read_raw(q,16).hex(),"flags84":rd16(x,q+0x84),"flags86":x.read_raw(q+0x86,1)[0],"flags88":rd16(x,q+0x88)})
        p+=length
    require(records==E["rows"] and hx(p)==E["record_end"],"record traversal")
    clsid=x.read_raw(0x40d92c,16).hex()
    require(clsid==E["descriptor_clsid"] and [z["index"] for z in records if z["clsid_raw"]==clsid]==[0,1],"matching CLSIDs")
    for z in records[:2]:
        require(z["flags86"]&0x80 and z["flags84"]&0x800,"metadata selector")
        require(b"MSDERUN.DLL"+bytes(1) in x.read_raw(va(z["address"]),z["length"]),"original DLL name")
    require(r.read_raw(0x6610e410+0x37,1)==bytes([0x20]),"tag20 selected template")
    require(import_at(r,0x6600195c)==("ole32.dll","CoGetClassObject"),"factory API")
    require(import_at(r,0x660010d0)==("kernel32.dll","HeapAlloc"),"zero memory allocation API")
    require(import_at(r,0x660019a0)==("ole32.dll","IIDFromString"),"alternate GUID parsing API")
    flows={n:own.structural_cfg(r,rr[0][0],rr) for n,rr in E["ranges"].items()}
    for n,f in flows.items():require(not f["stops"] and not f["budget_exhausted"],"CFG "+n+": "+str(f["stops"]))
    summary={"status":"PARTIAL","external_records":count,"dataenvironment_records":records[:2],"metadata_guid_field":"84h","selected_template":"6610E410","selected_tag":32,"initial_alias_zero_from_heapalloc":True,"alias_writer_at_factory_proven":False,"runtime_server_identity_proven":False,"cache_key":"metadata pointer","cache_value":"pair+4","cache_base":"context+4E4h","cache_count":"context+4ECh","locks":len(E["locks"]),"edges_verified":len(E["edges"]),"anchors":len(E["anchors"]),"cfg":{n:{"instructions":len(f["instructions"]),"edges":len(f["edges"]),"stops":f["stops"]} for n,f in flows.items()},"first_unclosed":6}
    for n,v in (("summary",summary),("flows",flows),("records",records)):
        (out/(n+".json")).write_text(json.dumps(v,indent=2,sort_keys=True)+chr(10),encoding="utf-8")
    print(json.dumps(summary,indent=2))
if __name__=="__main__":main()
