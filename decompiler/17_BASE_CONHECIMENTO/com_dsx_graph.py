#!/usr/bin/env python3
"""Join historical COM/DSX evidence without promoting candidate receivers."""
import argparse
import collections
import json
import pathlib
import sqlite3
import struct
import sys
import uuid
from historical_graph import Image, ROOT, CONTRACTS, relative
from recovery_engine import build, digest, require, rows, keyed

class PEImage(Image):
    def __init__(self,path):
        super().__init__(path)
        pe=struct.unpack_from("<I",self.data,0x3c)[0]
        count=struct.unpack_from("<H",self.data,pe+6)[0]
        opt=struct.unpack_from("<H",self.data,pe+20)[0]
        self.raw_sections=[]
        for i in range(count):
            off=pe+24+opt+40*i
            virt,rva,size,raw=struct.unpack_from("<IIII",self.data,off+8)
            self.raw_sections.append((rva,min(size,virt or size),raw))
    def read_raw(self,va,n):
        rva=va-self.base
        for start,size,raw in self.raw_sections:
            if start<=rva and rva+n<=start+size:
                off=raw+rva-start
                if off+n<=len(self.data):
                    return self.data[off:off+n]
        return None

def number(s):
    return int(s,16)

def slot_call(data):
    """Only FF /2, no SIB; identify displacement, not runtime receiver."""
    if not data or len(data)<2 or data[0]!=0xff or (data[1]>>3)&7!=2:
        return None
    mod,reg=data[1]>>6,data[1]&7
    if reg==4 or mod==3 or (mod==0 and reg==5):
        return None
    if mod==0: return 0
    n=1 if mod==1 else 4
    if len(data)<2+n: return None
    return int.from_bytes(data[2:2+n],"little",signed=True)

def provenance(name,line,row):
    p=CONTRACTS/name
    return {"file":p.relative_to(ROOT).as_posix(),"line":line,"raw":row}

def table(name):
    return rows(CONTRACTS/name)

def join_dsx(image):
    cov=keyed(table("DSX_CALL_COVERAGE.csv"),"command_dispid")
    cmds=keyed(table("DSX_COMANDOS_COMPLETO.csv"),"command_dispid")
    priority=keyed(table("DSX_PENDENTES_PRIORIDADE_V2.csv"),"id")
    cross=keyed(table("DE_MSDERUN_DSX_CROSSWALK.csv"),"command_dispid")
    reader=keyed(table("DE_DSX_READER_PENDING.csv"),"command_dispid")
    embedded=keyed(table("DE_DSX_EMBEDDED_RUNTIME_MAP.csv"),"dispid")
    calls=collections.defaultdict(list)
    scans=collections.defaultdict(list)
    for i,r in enumerate(table("DSX_CALLS_CORROBORADOS_V2.csv"),2):
        calls[r["command_dispid"]].append(provenance("DSX_CALLS_CORROBORADOS_V2.csv",i,r))
    for i,r in enumerate(table("DSX_RESCAN_DISPID_CANDIDATOS.csv"),2):
        scans[(r["command_dispid"],r["call_va"])].append(provenance("DSX_RESCAN_DISPID_CANDIDATOS.csv",i,r))
    pending={k for k,r in cov.items() if r["status"]!="corroborated_static"}
    require(set(cov)==set(cmds),"DSX inventory mismatch")
    require(pending==set(priority)==set(cross)==set(reader),"pending sets differ")
    result=[]
    for k,c in sorted(cov.items()):
        cmd=cmds[k]
        e=embedded[k]
        require(c["command"]==cmd["command"]==e["name"],f"command mismatch {k}")
        require(c["recordset_dispid"]==cmd["recordset_dispid"]==e["alternate_dispid"],f"recordset mismatch {k}")
        require(c["status"]==e["call_status"] and int(c["corroborated_calls"])==int(e["call_sites_count"]),f"coverage mismatch {k}")
        sites={x for x in c["call_sites"].split(";") if x}
        require(sites=={x["raw"]["call_va"] for x in calls[k]} and len(sites)==int(c["corroborated_calls"]),f"call sites mismatch {k}")
        verified=[]
        for item in calls[k]:
            r=item["raw"]
            require(r["dispid"] in {k,c["recordset_dispid"]},f"unexpected member {k}")
            candidates=scans[(k,r["call_va"])]
            for candidate in candidates:
                x=candidate["raw"]
                data=bytes.fromhex(x["call_hex"])
                push=image.read(number(x["push_va"]),5)
                same=(image.read(number(x["call_va"]),len(data))==data and
                      push==b"\x68"+struct.pack("<I",number(x["pushed_dispid_candidate"])) and
                      x["pushed_dispid_candidate"]==r["dispid"])
                verified.append({"call_va":r["call_va"],"literal_and_call_bytes_match":same,
                                 "corroborated_record":item,"scan_record":candidate})
        p=priority.get(k)
        if p:
            require(p["command"]==cross[k]["command"]==reader[k]["command"]==c["command"],f"pending name {k}")
            require(p["recordset_id"]==cross[k]["recordset_dispid"]==reader[k]["recordset_dispid"]==c["recordset_dispid"],f"pending recordset {k}")
        result.append({"command_dispid":k,"command":c["command"],"recordset_dispid":c["recordset_dispid"],
                       "status":c["status"],"binary_sha256":image.sha,"embedded_rva":image.rva(number(e["pe_va"])),
                       "priority":p["priority"] if p else None,"descriptor":p["descriptor"] if p else None,
                       "independent_binder":p["independent_binder"] if p else None,"reader_blocker":reader[k]["blocker"] if p else None,
                       "runtime_metadata":cross.get(k),"call_evidence":verified})
    return result

def methodlinks(image):
    result=[]
    for i,r in enumerate(table("FORM_METHODLINKS_V4.csv"),2):
        link,thunk=number(r["link_va"]),number(r["thunk_va"])
        ptr=image.read_raw(link,4)
        pointer_ok=ptr==struct.pack("<I",thunk)
        target=number(r["target_va"]) if r["target_va"] else None
        parsed=relative(image.read(thunk,5),thunk) if target is not None else None
        target_ok=bool(parsed and parsed[0]=="jump" and parsed[1]==target) if target is not None else None
        result.append({"binary_sha256":image.sha,"form":r["form"],"index":int(r["index"]),
                       "link_rva":image.rva(link),"thunk_rva":image.rva(thunk),
                       "target_rva":image.rva(target) if target is not None else None,
                       "slot_candidate":r["slot_candidate"],"basis":r["basis"],
                       "pointer_matches":pointer_ok,"native_jump_matches":target_ok,
                       "evidence":provenance("FORM_METHODLINKS_V4.csv",i,r)})
    return result

def com_calls(image):
    contracts=collections.defaultdict(list)
    for i,r in enumerate(table("ADO_25_VTABLE_INTEGRAL.csv"),2):
        contracts[(r["receiver_iid"].upper(),number(r["slot"]))].append(provenance("ADO_25_VTABLE_INTEGRAL.csv",i,r))
    result=[]
    for name in ("COM_VTABLE_CALLS_FORM_FLOW.csv","COM_VTABLE_CALLS_TIMERS_ADO.csv"):
        for i,r in enumerate(table(name),2):
            va=number(r["call_va"])
            slot=number(r["slot"])
            iid=r["interface_guid"].upper()
            data=image.read(va,6)
            literal=image.read_raw(number(r["guid_pointer_va"]),16) if r["guid_pointer_va"] else None
            try:
                iid_ok=literal==uuid.UUID(iid).bytes_le if literal else False
            except ValueError:
                iid_ok=False
            matches=contracts.get((iid,slot),[])
            result.append({"binary_sha256":image.sha,"call_rva":image.rva(va),"iid":iid,"slot":slot,
                           "call_slot_matches":slot_call(data)==slot,"iid_literal_matches":iid_ok,
                           "contract_candidates":matches,"evidence":provenance(name,i,r),
                           "status":"contract_candidate" if matches else "no_ado_contract"})
    return result

def main():
    p=argparse.ArgumentParser(description=__doc__)
    p.add_argument("--out",type=pathlib.Path,required=True)
    a=p.parse_args(); out=a.out.resolve()
    require(not out.is_relative_to(ROOT) and not out.exists(),"use fresh external directory")
    out.mkdir()
    inventory=build(ROOT,out/"inventory")
    image=PEImage(ROOT/"decompiler/sorteio_original/Sorteio.exe")
    dsx=join_dsx(image); links=methodlinks(image); com=com_calls(image)
    slot_candidates=[]
    for i,r in enumerate(table("DE_METHODLINK_SLOT_SCAN.csv"),2):
        va=number(r["site"]); raw=bytes.fromhex(r["bytes"])
        slot_candidates.append({"binary_sha256":image.sha,"call_rva":image.rva(va),
                                "slot":r["slot"],"bytes_match":image.read(va,len(raw))==raw,
                                "status":r["status"],"evidence":provenance("DE_METHODLINK_SLOT_SCAN.csv",i,r)})
    data={"dsx_join":dsx,"methodlinks":links,"com_calls":com,"de_slot_candidates":slot_candidates}
    db=sqlite3.connect(out/"inventory/recovery.sqlite")
    try:
        for name,records in data.items():
            db.execute(f"CREATE TABLE {name} (id INTEGER PRIMARY KEY, data TEXT NOT NULL)")
            db.executemany(f"INSERT INTO {name}(data) VALUES(?)",((json.dumps(r,ensure_ascii=False),) for r in records))
            (out/(name+".json")).write_text(json.dumps(records,ensure_ascii=False,indent=2)+"\n",encoding="utf-8")
        db.commit()
        require(db.execute("PRAGMA integrity_check").fetchone()[0]=="ok","SQLite integrity")
    finally:
        db.close()
    candidates=[r for r in dsx if r["priority"]]
    call_checks=[v for r in dsx for v in r["call_evidence"]]
    summary={"inventory_records":inventory["indexed_csv_records"],"dsx_commands":len(dsx),
             "dsx_pending":len(candidates),"dsx_priority":dict(collections.Counter(r["priority"] for r in candidates)),
             "dsx_call_records":len(call_checks),"dsx_bytes_match":sum(v["literal_and_call_bytes_match"] for v in call_checks),
             "methodlinks":len(links),"methodlink_pointers_match":sum(r["pointer_matches"] for r in links),
             "native_jumps":sum(r["native_jump_matches"] is not None for r in links),
             "native_jumps_match":sum(r["native_jump_matches"] is True for r in links),
             "methodlink_candidate_bases":dict(collections.Counter(r["form"] for r in links if r["basis"]=="candidate_base")),
             "de_slot_candidates":len(slot_candidates),"de_slot_bytes_match":sum(r["bytes_match"] for r in slot_candidates),
             "com_call_records":len(com),"com_slot_bytes_match":sum(r["call_slot_matches"] for r in com),
             "com_iid_literals_match":sum(r["iid_literal_matches"] for r in com),
             "com_ado_contract_candidates":sum(bool(r["contract_candidates"]) for r in com),
             "new_confirmed_dsx_calls":0,"scope":"Physical bytes and historical joins; no runtime receiver or equivalence promotion."}
    (out/"com_dsx_summary.json").write_text(json.dumps(summary,indent=2)+"\n",encoding="utf-8")
    print(json.dumps(summary,indent=2))
    require(all(r["pointer_matches"] for r in links),"MethodLink pointer disagreement")
    require(all(r["native_jump_matches"] is not False for r in links),"MethodLink jump disagreement")
    require(all(r["bytes_match"] for r in slot_candidates),"DE slot bytes disagreement")
    require(len(call_checks)==sum(int(r["corroborated_calls"]) for r in table("DSX_CALL_COVERAGE.csv")),"missing DSX rescans")
    require(all(v["literal_and_call_bytes_match"] for v in call_checks),"DSX physical bytes disagreement")

if __name__=="__main__":
    main()
