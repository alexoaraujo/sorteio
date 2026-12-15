#!/usr/bin/env python3
"""Extend ControlInfo evidence from the original executable; no UI execution."""
import argparse,collections,csv,json,pathlib,re,struct,sys
ROOT=pathlib.Path(__file__).resolve().parents[2];D=ROOT/"decompiler";S=D/"15_SORTEIO_EXE";C=S/"03_CONTRATOS"
sys.path.insert(0,str(D/"35_P0_STARTUP_STORAGE"))
from startup_storage import PEImage,blob,require,rd32,cstring,rows
def hx(n):return f"{n:08X}"
def main():
    ap=argparse.ArgumentParser();ap.add_argument("--out",type=pathlib.Path,required=True);a=ap.parse_args()
    out=a.out.resolve();require(not out.is_relative_to(ROOT) and not out.exists(),"fresh output");out.mkdir(parents=True)
    exe=PEImage(D/"sorteio_original/Sorteio.exe")
    require(blob(exe)=="5019e05de395fb5f3878bb2cc6ec959b7fc03f49","source identity")
    objects={}
    for r in rows(C/"FORM_METHODLINKS_V4.csv"):
        form=r["form"];obj=int(r["objectinfo_va"],16)
        require(form not in objects or objects[form]==obj,"object pointer consistency")
        objects[form]=obj
    expected={"frmDtIniSorteio":6,"frmConfigGeralRodada":37,"frmFundo":3,"frmSelecConfig":6,"frmImgBola":2,"frmSenhaMes":3,"frmProgramacao":43,"frmSorteioRandomico":69,"frmVBGuard":10}
    old={(r["form"],r["controlinfo_va"]):r for r in rows(C/"OBJECTINFO_CONTROLES_COMPLETO.csv")}
    require(len(old)==122,"historical catalog")
    allrows=[];forms=[]
    for form,count in expected.items():
        obj=objects[form];require(rd32(exe,obj+0x58)==count,"count "+form)
        ptr=rd32(exe,obj+0x5c)
        frm=(D/"02_CODIGO_RECUPERADO"/(form+".frm")).read_bytes().decode("latin-1")
        names={m.casefold() for m in re.findall(r"^\s*Begin\s+\S+\s+(\w+)\s*$",frm,re.M|re.I)}
        entries=[]
        for i in range(count):
            va=ptr+0x28*i;words=struct.unpack("<10I",exe.read_raw(va,0x28));name=cstring(exe,words[8])
            require(bool(name) and re.fullmatch(r"[A-Za-z_][A-Za-z_0-9]*",name) is not None,"control name "+form+" "+hx(va))
            kind="form_self" if words[3]==0xffffffff else "control"
            cid=-1 if kind=="form_self" else words[3]&0xffff
            # Validate the name and every dword against historical records where available.
            if (form,hx(va)) in old:
                r=old[(form,hx(va))]
                require(r["control_name"]==name and int(r["control_id"])==cid,"historical name/id")
                require(all(int(r[f"raw_{k*4:02x}"],16)==w for k,w in enumerate(words)),"historical raw record")
            entries.append({"form":form,"objectinfo_va":hx(obj),"controlinfo_va":hx(va),"name_va":hx(words[8]),"control_name":name,"control_id":cid,"kind":kind,"getter_slot_candidate":None if cid==-1 else hx(0x2f8+4*cid),"raw_words":[hx(w) for w in words],"name_in_recovered_frm":name.casefold() in names})
        controls=[e for e in entries if e["kind"]=="control"]
        unique={e["control_name"].casefold() for e in controls}
        forms.append({"form":form,"records":len(entries),"form_self":len(entries)-len(controls),"control_records":len(controls),"unique_names":len(unique),"matched_names":len(unique&names),"missing_names":sorted(unique-names)})
        allrows.extend(entries)
    require(len(allrows)==179,"complete record count")
    require(sum(x["records"] for x in forms if x["form"] not in {"frmProgramacao","frmSorteioRandomico","frmVBGuard"})==57,"new records")
    summary={"status":"PASS_NINE_FORM_CONTROLINFO_INVENTORY","source_blob":blob(exe),"forms":forms,"records":len(allrows),"new_records":57,"historical_records_revalidated":len(old),"form_self":sum(x["form_self"] for x in forms),"control_records":sum(x["control_records"] for x in forms),"unique_names":sum(x["unique_names"] for x in forms),"matched_names":sum(x["matched_names"] for x in forms),"visual_equivalence":False,"actual_getter_receiver_proven":False}
    for name,o in (("summary",summary),("controlinfo_nine_forms",allrows)):
        (out/(name+".json")).write_text(json.dumps(o,indent=2)+"\n")
    print(json.dumps(summary,indent=2))
if __name__=="__main__":main()
