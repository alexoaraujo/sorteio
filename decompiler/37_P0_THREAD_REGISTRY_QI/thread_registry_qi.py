#!/usr/bin/env python3
"""Ordered P0 gates: static thread registry, owner-link consumers, conditional QI."""
import argparse,json,pathlib,struct,sys,uuid
HERE=pathlib.Path(__file__).resolve().parent
ROOT=HERE.parents[1]
sys.path.insert(0,str(ROOT/"decompiler/35_P0_STARTUP_STORAGE"))
from startup_storage import blob,import_at,PEImage,require,va,hx,rd32,own,methodlinks,rows,CONTRACTS
E=json.loads((HERE/"evidence.json").read_text())
def raw_call_sites(img,target):
    out=[]
    p=struct.unpack_from("<I",img.data,60)[0]
    n=struct.unpack_from("<H",img.data,p+6)[0]
    st=p+24+struct.unpack_from("<H",img.data,p+20)[0]
    for i in range(n):
        o=st+i*40
        rva,length,off=struct.unpack_from("<III",img.data,o+12)
        flags=struct.unpack_from("<I",img.data,o+36)[0]
        if not flags&0x20000000:continue
        for j in range(off,off+length-4):
            if img.data[j]!=0xe8:continue
            site=img.base+rva+j-off
            if (site+5+struct.unpack_from("<i",img.data,j+1)[0])&0xffffffff==target:out.append(hx(site))
    return out
def main():
    ap=argparse.ArgumentParser();ap.add_argument("--out",type=pathlib.Path,required=True);a=ap.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh external output");out.mkdir(parents=True)
    rt=PEImage(ROOT/"decompiler/sorteio_original/MSVBVM60.DLL")
    exe=PEImage(ROOT/"decompiler/sorteio_original/Sorteio.exe")
    require(blob(rt)==E["runtime_blob"],"runtime blob")
    for site,raw in E["locks"].items():
        require(rt.read_raw(va(site),len(bytes.fromhex(raw)))==bytes.fromhex(raw),"byte lock "+site)
    for site,target in E["direct_edges"].items():
        b=rt.read_raw(va(site),5)
        require(b[0]==0xe8 and (va(site)+5+struct.unpack_from("<i",b,1)[0])&0xffffffff==va(target),"call "+site)
    for site,target in E["pointer_cells"].items():
        require(rd32(rt,va(site))==va(target),"table cell "+site)
    require(import_at(rt,0x660010c8)==("kernel32.dll","GetCurrentThreadId"),"thread key import")
    checks={0x6600965f:"ff15c8100066",0x66009691:"83e0078b4c8704",0x6600969e:"ff5010",0x660096a7:"395e140f85b0550100",0x6601ec60:"8b068bcee935aafeff",0x660096b6:"8930",0x66007e74:"ff15c810006683e007",0x66007eb9:"8906",0x66007ec6:"ff5004",0x66003859:"89410885d2895008",0x6600355b:"8b4108c3",0x66050cec:"c706e88a0266",0x66007f50:"894610ff15c8100066894614",0x66078691:"c70070a10266c7400450a10266",0x660780b9:"894714",0x6605be1d:"8930897804",0x6601bb92:"89781c",0x66068eb4:"8b701c85f6",0x6604e0f6:"8b763c8b4e748b098a4937",0x6604e101:"80f90a743480f911759b",0x6604e0b0:"b802400080",0x6604e1e2:"83c6e48937"}
    for site,b in checks.items():require(rt.read_raw(site,len(bytes.fromhex(b)))==bytes.fromhex(b),"semantic anchor "+hx(site))
    for address,guid,_ in E["qi_guid_table"]:
        require(str(uuid.UUID(bytes_le=rt.read_raw(va(address),16))).upper()==guid,"IID "+address)
    require(raw_call_sites(rt,0x66050ca9)==E["raw_rel32_caller_inventory"],"raw caller inventory")
    flows={name:own.structural_cfg(rt,ranges[0][0],ranges) for name,ranges in E["ranges"].items()}
    for name in ("forwarder","thread_key","lookup","bucket_factory","bucket_insert","next_node","record_factory","record_init","registry_insert","registered_constructor","registration_pair","find_registration","registration_caller","qi"):
        require(not flows[name]["stops"] and not flows[name]["budget_exhausted"],"CFG closure "+name+": "+str(flows[name]["stops"]))
    links=methodlinks(exe);require(len(links)==122 and all(x["pointer_matches"] for x in links),"MethodLinks regression")
    pending=list(rows(CONTRACTS/"DSX_PENDENTES_PRIORIDADE_V2.csv"));require(len(pending)==23,"DSX queue regression")
    summary={"semantic_status":"PARTIAL","ordered_objectives":E["ordered_objectives"],"locks":len(E["locks"]),"semantic_anchors":len(checks),"direct_edges_verified":len(E["direct_edges"]),"pointer_cells_verified":len(E["pointer_cells"]),"raw_direct_caller_candidates":len(E["raw_rel32_caller_inventory"]),"cfg":{name:{"instructions":len(f["instructions"]),"edges":len(f["edges"]),"stops":f["stops"],"budget_exhausted":f["budget_exhausted"]} for name,f in flows.items()},"thread_registry_provenance_static":True,"registered_object_layout_static":True,"actual_de_instance_confirmed":False,"qi_fixed_iids_verified":len(E["qi_guid_table"]),"qi_actual_interface_confirmed":False,"methodlinks_pointers_verified":len(links),"dsx_pending":len(pending),"new_confirmed_dsx_calls":0,"descriptor_stream_producer_confirmed":False,"public_designer_base_confirmed":False,"equivalence_certified":False}
    for name,val in (("summary",summary),("flows",flows),("callers",E["callers"]),("qi_guid_table",E["qi_guid_table"]),("dsx_pending",pending)):
        (out/(name+".json")).write_text(json.dumps(val,indent=2,sort_keys=True)+chr(10),encoding="utf-8")
    print(json.dumps(summary,indent=2))
if __name__=="__main__":main()
