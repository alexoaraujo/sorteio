#!/usr/bin/env python3
"""Conservative MethodLink pointer and immediate CALL encoding audit; not a receiver proof."""
import argparse,collections,csv,json,struct,uuid
from pathlib import Path
from validate_msderun_load_init import PE
def n(s): return int(s,16)
def h(x): return f"{x:08X}"
def need(ok,reason):
    if not ok: raise ValueError(reason)
def main():
    p=argparse.ArgumentParser(); p.add_argument("--root",type=Path,default=Path(".")); p.add_argument("--out",type=Path,required=True); a=p.parse_args()
    root=a.root; exe=PE(root/"decompiler/sorteio_original/Sorteio.exe")
    contracts=root/"decompiler/15_SORTEIO_EXE/03_CONTRATOS"
    with (contracts/"FORM_METHODLINKS_V4.csv").open(encoding="utf-8-sig",newline="") as f: rows=list(csv.DictReader(f))
    need(len(rows)==122,"unexpected methodlink count")
    groups=collections.defaultdict(list)
    for r in rows: groups[r["form"]].append(r)
    need(len(groups)==10,"unexpected object count")
    for form,rs in groups.items():
        for i,r in enumerate(sorted(rs,key=lambda r:int(r["index"]))):
            obj=n(r["objectinfo_va"]); link=n(r["link_va"]); thunk=n(r["thunk_va"])
            need(int(r["index"])==i and exe.dword(obj+0x68)+4*i==link,form+" table/index mismatch")
            need(exe.dword(link)==thunk,form+" pointer mismatch")
            if r["kind"]=="native_jmp":
                raw=exe.read(thunk,5); need(raw[0]==0xe9,form+" expected E9")
                need(thunk+5+struct.unpack_from("<i",raw,1)[0]==n(r["target_va"]),form+" rel32 mismatch")
    env=groups["envJogoBingo"]
    need([(n(r["link_va"]),n(r["thunk_va"]),n(r["target_va"])) for r in env]==[(0x40F1A8,0x40F878,0x47ACD0),(0x40F1AC,0x40F885,0x47B890)],"DE links")
    base=n(env[0]["link_va"])-n(env[0]["slot_candidate"])
    expected={0x48D845:(0x6fc,0x41cbc0),0x4D9256:(0x6f8,0x422bac),0x4D930C:(0x6fc,0x422bac)}
    candidates=[]
    # Search executable sections only, including SIB encodings. Raw offsets are candidates.
    pe=struct.unpack_from("<I",exe.data,60)[0]; section=pe+24+struct.unpack_from("<H",exe.data,pe+20)[0]
    for i,s in enumerate(exe.sections):
        flags=struct.unpack_from("<I",exe.data,section+i*40+36)[0]
        if not flags&0x20000000: continue
        for off in range(s["raw"],s["raw"]+s["raw_size"]-7):
            if exe.data[off]!=255 or exe.data[off+1]&0xf8!=0x90: continue
            disp_off=off+2+int(exe.data[off+1]&7==4)
            slot=struct.unpack_from("<I",exe.data,disp_off)[0]
            if slot not in (0x6f8,0x6fc): continue
            va=exe.image_base+s["va"]+off-s["raw"]
            need(va in expected and expected[va][0]==slot,"new raw candidate "+h(va))
            iid_va=expected[va][1]
            # Exact post-call HRESULT-check sequence ties the encoded slot to an IID literal.
            pattern=b"\x68"+struct.pack("<I",slot)+b"\x68"+struct.pack("<I",iid_va)
            need(pattern in exe.read(va+6,64),"HRESULT slot/IID anchor "+h(va))
            candidates.append({"va":h(va),"slot":h(slot),"iid_literal_va":h(iid_va),"iid_literal":str(uuid.UUID(bytes_le=exe.read(iid_va,16))).upper(),"status":"raw_call_with_local_hresult_anchor"})
    need({n(x["va"]) for x in candidates}==set(expected),"candidate set mismatch")
    env_iid=str(uuid.UUID(bytes_le=exe.read(0x428401,16))).upper()
    need(all(x["iid_literal"]!=env_iid for x in candidates),"candidate uses DE default IID")
    raw_refs=sum(exe.data[i:i+4]==struct.pack("<I",base) for i in range(len(exe.data)-3))
    need(raw_refs==0,"new base literal references")
    result={"status":"PASS_POINTERS_AND_NEGATIVE_SCOPE","source_sha256":exe.sha(),"pointers":len(rows),"objects":len(groups),"env_links":[{k:r[k] for k in ("link_va","thunk_va","target_va","slot_candidate")} for r in env],"candidate_base":h(base),"literal_base_references":raw_refs,"env_default_iid":env_iid,"raw_calls":candidates,"raw_calls_with_env_default_iid":0,"actual_env_base_confirmed":False,"new_confirmed_dsx_calls":0,"scope":"FF /2 mod10 disp32 encoding scan, not register-computed slot calls or interprocedural receiver proof"}
    a.out.parent.mkdir(parents=True,exist_ok=True); a.out.write_text(json.dumps(result,indent=2)+"\n",encoding="utf-8")
    print(json.dumps(result,indent=2))
if __name__=="__main__": main()
