#!/usr/bin/env python3
"""Prove startup descriptor provenance and distinguish external storage from embedded DE payload."""
import argparse,hashlib,json,pathlib,struct,sys,uuid
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/"decompiler/34_P0_RECEIVER_PROVENANCE"))
import review as p
from review import PEImage,require,va,hx,rd16,rd32,cstring,dir_rva,own,methodlinks,rows,CONTRACTS
E=json.loads((HERE/"evidence.json").read_text())
def blob(img):
    return hashlib.sha1(("blob "+str(len(img.data))+chr(0)).encode()+img.data).hexdigest()
def import_at(img,site):
    root=img.base+dir_rva(img,1)
    for i in range(512):
        orig,_,_,name,first=struct.unpack("<5I",img.read_raw(root+i*20,20))
        if not name: break
        dll=cstring(img,img.base+name).lower()
        for j in range(8192):
            n=rd32(img,img.base+(orig or first)+j*4)
            if not n: break
            if img.base+first+j*4==site:
                return dll, n&0xffff if n&0x80000000 else cstring(img,img.base+n+2)
    raise ValueError("unmapped import")
def export_at(img,name):
    a=img.base+dir_rva(img,0);base=rd32(img,a+16);n=rd32(img,a+24)
    names=img.base+rd32(img,a+32);ords=img.base+rd32(img,a+36);funcs=img.base+rd32(img,a+28)
    for i in range(n):
        if cstring(img,img.base+rd32(img,names+i*4))==name:
            index=rd16(img,ords+i*2)
            return base+index,img.base+rd32(img,funcs+index*4)
    raise ValueError("unmapped export")
def main():
    ap=argparse.ArgumentParser();ap.add_argument("--out",type=pathlib.Path,required=True);a=ap.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh external output");out.mkdir(parents=True)
    rt=PEImage(ROOT/"decompiler/sorteio_original/MSVBVM60.DLL")
    exe=PEImage(ROOT/"decompiler/sorteio_original/Sorteio.exe")
    require(blob(rt)==E["runtime_blob"] and blob(exe)==E["exe_blob"],"source blob identity")
    for img,k in ((rt,"rt_locks"),(exe,"exe_locks")):
        for addr,h in E[k].items():
            require(img.read_raw(va(addr),len(bytes.fromhex(h)))==bytes.fromhex(h),"byte lock "+addr)
    for site,target in E["direct_edges"].items():
        b=rt.read_raw(va(site),5)
        require(b[0]==0xe8 and (va(site)+5+struct.unpack_from("<i",b,1)[0])&0xffffffff==va(target),"direct edge "+site)
    require(import_at(exe,0x4012e0)==("msvbvm60.dll",100),"startup import")
    require(export_at(rt,"ThunRTMain")== (100,0x6600357c),"startup export")
    require(exe.read_raw(0x40cc20,5)==bytes.fromhex("68acce4000"),"startup push")
    require(exe.read_raw(0x40cc18,6)==bytes.fromhex("ff25e0124000"),"startup thunk")
    require(exe.read_raw(0x40ceac,4)==b"VB5!","header signature")
    count=rd16(exe,0x40ceac+0x44);cursor=rd32(exe,0x40ceac+0x4c)
    require(count==10 and cursor==0x40d8ac,"header descriptor list")
    observed=[]
    for i in range(count):
        length=rd32(exe,cursor);flags=rd32(exe,cursor+0x28)
        require(length==0x50,"descriptor length")
        observed.append({"index":i,"va":hx(cursor),"length":length,"kind":flags&15,"flags":hx(flags),"payload":hx(rd32(exe,cursor+0x48))})
        cursor+=length
    require(observed==E["descriptor_records"],"descriptor traversal")
    de=observed[1];require(de["va"]=="0040D8FC" and de["kind"]==6 and de["payload"]=="004283EC","DE descriptor")
    require(str(uuid.UUID(bytes_le=exe.read_raw(0x40d8fc+0x30,16))).upper()=="3D5C6BF2-69A3-11D0-B393-00A0C9055D8E","DE CLSID")
    require(rd32(rt,0x66029b40+0x30)==0x6606df91,"selector7 slot30")
    require(rd32(rt,0x6606e0f9+6*4)==0x6606e054,"type6 switch cell")
    require(rt.read_raw(0x6601f8dc,9)==bytes.fromhex("6a07593bc17703894d") and rt.read_raw(0x6606db60,6)==bytes.fromhex("c706409b0266"),"selector7 path and installer")
    require(rt.read_raw(0x6606dfbb,3)==bytes.fromhex("896b20"),"descriptor publication")
    for t in E["tables"]:
        base=va(t["base"]);require(rd32(rt,base+t["slot"])==va(t["target"]),"table cell "+t["base"])
        b=rt.read_raw(va(t["installer"]),len(bytes.fromhex(t["installer_bytes"])))
        require(b==bytes.fromhex(t["installer_bytes"]) and b[-4:]==struct.pack("<I",base),"table installer")
        if t["field"]:require(b[:2]==bytes.fromhex("c786") and struct.unpack_from("<I",b,2)[0]==t["field"],"table field")
        else:require(b[:2]==bytes.fromhex("c700"),"base store")
    require(import_at(rt,0x660019c8)==("ole32.dll","StgOpenStorage"),"storage import")
    require(rt.read_raw(0x6602b348,18).decode("utf-16le").rstrip(chr(0))=="CONTENTS","storage stream name")
    require(rt.read_raw(0x66088a91,3)==bytes.fromhex("ff5110"),"IStorage OpenStream slot")
    require(rt.read_raw(0x66088a9b,10)==bytes.fromhex("ff75f88d8768ffffff50"),"stream arg transfer")
    ranges={"storage_open":(0x66088a41,0x66088afa),"stream_wrapper_a":(0x66079fb4,0x6607a011),"stream_wrapper_b":(0x6608ac26,0x6608ac94),"selector7_factory":(0x6606daf0,0x6606dd17),"type6_handler_fragment":(0x6606e054,0x6606e092),"child_selector":(0x660a5d65,0x660a5d94),"guid_type_lookup":(0x6606da5b,0x6606daf0),"registration_consumer_prefix":(0x66008a7e,0x66008af9),"slot30_caller":(0x6606484b,0x660648a1)}
    flows={name:own.structural_cfg(rt,start,[(start,end)]) for name,(start,end) in ranges.items()}
    require(rt.read_raw(0x660a5d80,6)==bytes.fromhex("f64226027505"),"child eligible if bit1 set")
    require(rt.read_raw(0x660a5d8b,9)==bytes.fromhex("8b00c2040033c0ebf9"),"child selector return paths")
    require(rt.read_raw(0x6606dab6,11)==bytes.fromhex("8b060fb6403739450c7423"),"GUID lookup type check")
    flows["type6_handler_fragment"]=own.structural_cfg(rt,0x6606e054,[(0x6606e054,0x6606e092),(0x6606dffe,0x6606e045),(0x6606dfad,0x6606dfb4)])
    links=methodlinks(exe);require(len(links)==122 and all(x["pointer_matches"] for x in links),"MethodLinks regression")
    pending=list(rows(CONTRACTS/"DSX_PENDENTES_PRIORIDADE_V2.csv"));require(len(pending)==23,"DSX queue regression")
    summary={"semantic_status":"PARTIAL","runtime_blob":blob(rt),"exe_blob":blob(exe),"locks":len(E["rt_locks"])+len(E["exe_locks"]),"direct_edges_verified":len(E["direct_edges"]),"descriptor_count":count,"descriptor_index":1,"descriptor_static_startup_provenance_confirmed":True,"descriptor_type6_factory_selector":7,"descriptor_type6_handler":"6606E054","conditional_factory_slot30_target":"6606DF91","descriptor_stream_producer_confirmed":False,"external_storage_contents_producer_confirmed":True,"table_installers_verified":len(E["tables"]),"cfg":{name:{"instructions":len(f["instructions"]),"edges":len(f["edges"]),"stops":f["stops"],"budget_exhausted":f["budget_exhausted"]} for name,f in flows.items()},"methodlinks_pointers_verified":len(links),"dsx_pending":len(pending),"new_confirmed_dsx_calls":0,"child_selector_predicate":"non-null and bit1 set at child+26h","type6_guid_lookup_entry":"6606DA5B","receiver_confirmed":False,"designer_base_confirmed":False,"ownership_confirmed":False,"equivalence_certified":False}
    for name,val in (("summary",summary),("descriptor_records",observed),("flows",flows),("tables",E["tables"]),("external_storage",E["external_storage"]),("slot30",E["slot30"]),("type6_lookup",E["type6_lookup"]),("methodlinks_env",[x for x in links if x["form"]=="envJogoBingo"]),("dsx_pending",pending)):
        (out/(name+".json")).write_text(json.dumps(val,indent=2,sort_keys=True)+chr(10),encoding="utf-8")
    print(json.dumps(summary,indent=2))
if __name__=="__main__":main()
