#!/usr/bin/env python3
"""Read-only FRX and original MethodLink event anchor audit."""
import argparse,collections,csv,hashlib,json,pathlib,re,struct,sys
ROOT=pathlib.Path(__file__).resolve().parents[2];D=ROOT/"decompiler";S=D/"15_SORTEIO_EXE";C=S/"03_CONTRATOS"
sys.path.insert(0,str(D/"35_P0_STARTUP_STORAGE"))
from startup_storage import PEImage,blob,require,rd32,rows
def main():
    p=argparse.ArgumentParser();p.add_argument("--out",type=pathlib.Path,required=True);a=p.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh output");out.mkdir(parents=True)
    exe=PEImage(D/"sorteio_original/Sorteio.exe")
    require(blob(exe)=="5019e05de395fb5f3878bb2cc6ec959b7fc03f49","original")
    forms=[];resources=[]
    for path in sorted((D/"02_CODIGO_RECUPERADO").glob("*.frm")):
        refs=[]
        for m in re.finditer(r'"([^"\r\n]+\.frx)"\s*:\s*([0-9a-fA-F]+)',path.read_bytes().decode("latin-1"),re.I):
            f=(path.parent/m.group(1)).resolve();off=int(m.group(2),16)
            require(f.is_relative_to(path.parent.resolve()) and f.is_file(),"FRX path")
            b=f.read_bytes();require(off<len(b),"FRX bounds")
            refs.append({"file":f.name,"offset":off,"blob":hashlib.sha1(f"blob {len(b)}\0".encode()+b).hexdigest(),"size":len(b)})
        groups=collections.defaultdict(set)
        for r in refs:groups[r["file"]].add(r["offset"])
        # Hash bounded intervals between successive referenced offsets, not
        # inferred VB6 resource payload lengths.
        for name,offsets in groups.items():
            b=(path.parent/name).read_bytes();os=sorted(offsets)
            for i,start in enumerate(os):
                end=os[i+1] if i+1<len(os) else len(b)
                resources.append({"form":path.stem,"file":name,"start":start,"end_exclusive":end,"sha256":hashlib.sha256(b[start:end]).hexdigest(),"scope":"referenced offset interval, not parsed resource"})
        forms.append({"form":path.stem,"references":len(refs),"unique_offsets":sum(len(v) for v in groups.values()),"files":len(groups)})
    require(sum(x["references"] for x in forms)==184,"historical FRX count")
    manifest={r["va"]:r for r in rows(S/"00_INVENTARIO/MAPA_VB_DECOMPILER_142.csv")}
    links=rows(C/"FORM_METHODLINKS_V4.csv");events=[]
    for r in links:
        if r["kind"]!="native_jmp":continue
        obj=int(r["objectinfo_va"],16);link=int(r["link_va"],16);thunk=int(r["thunk_va"],16);target=int(r["target_va"],16)
        require(rd32(exe,obj+0x68)+4*int(r["index"])==link and rd32(exe,link)==thunk,"methodlink cell")
        b=exe.read_raw(thunk,5);require(b[0]==0xe9 and thunk+5+struct.unpack_from("<i",b,1)[0]==target,"native jmp")
        m=manifest.get(r["target_va"])
        events.append({"form":r["form"],"link":r["link_va"],"thunk":r["thunk_va"],"target":r["target_va"],"manifest_target_present":m is not None,"manifest_object_matches":bool(m and m["objeto_export"]==r["form"]),"declared_name":r["manifest_name"],"event_name_only":bool(re.search(r"_(?:UnknownEvent_\d+|Click|Load|Unload|Timer|Change|KeyPress|DblClick)$",r["manifest_name"],re.I)),"actual_event_dispatch_proven":False})
    summary={"status":"PASS_FRX_INTERVAL_AND_METHODLINK_ANCHORS","source_blob":blob(exe),"forms":forms,"frx_references":sum(x["references"] for x in forms),"unique_offset_intervals":len(resources),"native_jump_anchors":len(events),"manifest_target_matches":sum(x["manifest_target_present"] for x in events),"manifest_object_matches":sum(x["manifest_object_matches"] for x in events),"event_name_candidates":sum(x["event_name_only"] for x in events),"serialized_property_values_verified":False,"actual_event_dispatch_verified":False,"visual_equivalence":False}
    for n,o in (("summary",summary),("frx_intervals",resources),("native_links",events)):
        (out/(n+".json")).write_text(json.dumps(o,indent=2)+"\n")
    print(json.dumps(summary,indent=2))
if __name__=="__main__":main()
