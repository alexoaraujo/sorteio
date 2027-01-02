#!/usr/bin/env python3
"""AUD-952: native def-use proof for global Connection.Execute receivers."""
from __future__ import annotations
import argparse,csv,json,re
from pathlib import Path
import pefile
try:
    from tools.vb6_native_proc_defuse_audit import decode_pe,parse_disassembly,trace_receiver
except ModuleNotFoundError:
    from vb6_native_proc_defuse_audit import decode_pe,parse_disassembly,trace_receiver

GLOBAL_SLOT=0x004DC0A8
CONNECTION15_IID="00000515-0000-0010-8000-00AA006D2EA4"

def parse_source_blocks(text):
    blocks=[];current=None
    for line_no,line in enumerate(text.splitlines()):
        m=re.match(r"^(?:Public|Private)\s+(?:Sub|Function|Property)\s+(.+)",line,re.I)
        if m:
            if current:blocks.append(current)
            name=m.group(1).strip()
            addresses=re.findall(r"(?:_|'|\s)([0-9A-Fa-f]{6,8})(?:\b|$)",name)
            current={"name":name,"start_va":int(addresses[-1],16) if addresses else None,
                     "start_line":line_no,"lines":[line]}
        elif current:current["lines"].append(line)
    if current:blocks.append(current)
    by_call={}
    all_calls=[]
    for block in blocks:
        for line in block["lines"]:
            m=re.search(r"loc_([0-9A-F]{8}):\s*Unknown_VTable_Call\[(?:eax|ebx|ecx|edx|esi|edi)\+([0-9A-F]+)h\]",line,re.I)
            if m:
                call={"call_va":int(m.group(1),16),"slot":int(m.group(2),16),
                      "procedure":block["name"],"procedure_start_va":block["start_va"]}
                by_call[call["call_va"]]=call;all_calls.append(call)
    return blocks,by_call,all_calls

def _frame_offset(operand):
    m=re.search(r"\[ebp\s*-\s*(0x[0-9a-f]+)\]",operand,re.I)
    return -int(m.group(1),16) if m else None

def _last_slot_def(rows,before,slot):
    for i in range(before-1,-1,-1):
        r=rows[i]
        if r["mnemonic"]!="mov":continue
        ops=r["operands"].split(",",1)
        if len(ops)==2 and _frame_offset(ops[0])==slot:return i,ops[1].strip()
    return None

def _last_reg_def(rows,before,reg):
    for i in range(before-1,-1,-1):
        r=rows[i]
        if r["mnemonic"] not in ("mov","lea"):continue
        ops=r["operands"].split(",",1)
        if len(ops)==2 and ops[0].strip().lower()==reg.lower():return i,ops[1].strip()
    return None

def resolve_frame_origin(rows,before,slot,depth=0):
    if depth>10:return {"kind":"DEPTH_LIMIT","chain":[]}
    found=_last_slot_def(rows,before,slot)
    if not found:return {"kind":"NO_DEF","chain":[]}
    i,src=found;chain=[rows[i]["raw"]]
    result=resolve_operand(rows,i,src,depth+1)
    return {"kind":result["kind"],"global_slot":result.get("global_slot"),"chain":chain+result.get("chain",[])}

def resolve_register_origin(rows,before,reg,depth):
    if depth>10:return {"kind":"DEPTH_LIMIT","chain":[]}
    found=_last_reg_def(rows,before,reg)
    if not found:return {"kind":"NO_DEF","chain":[]}
    i,src=found;chain=[rows[i]["raw"]]
    result=resolve_operand(rows,i,src,depth+1)
    return {"kind":result["kind"],"global_slot":result.get("global_slot"),"chain":chain+result.get("chain",[])}

def resolve_operand(rows,before,src,depth):
    if depth>10:return {"kind":"DEPTH_LIMIT","chain":[]}
    s=src.strip().lower()
    if re.fullmatch(r"0x[0-9a-f]+",s):
        n=int(s,16)
        return {"kind":"GLOBAL_SLOT_ADDRESS","global_slot":f"0x{n:08X}","chain":[]} if n==GLOBAL_SLOT else {"kind":"IMMEDIATE","chain":[]}
    fs=_frame_offset(s)
    if fs is not None:return resolve_frame_origin(rows,before,fs,depth+1)
    mr=re.search(r"\[\s*([a-z]{3})\s*\]",s)
    if mr:
        result=resolve_register_origin(rows,before,mr.group(1),depth+1)
        if result["kind"]=="GLOBAL_SLOT_ADDRESS":
            return {"kind":"GLOBAL_OBJECT","global_slot":f"0x{GLOBAL_SLOT:08X}","chain":result["chain"]}
        if result["kind"]=="GLOBAL_OBJECT":return result
        return {"kind":"DEREFERENCE_OF_"+result["kind"],"chain":result["chain"]}
    if re.fullmatch(r"[a-z]{3}",s):return resolve_register_origin(rows,before,s,depth+1)
    return {"kind":"UNRESOLVED_OPERAND","chain":[]}

def analyse_call(binary,call,expected_slot):
    start=call["procedure_start_va"]
    if start is None:raise ValueError(f"missing procedure start for {call['call_va']:08X}")
    asm,_=decode_pe(Path(binary),start,call["call_va"]+16)
    rows=parse_disassembly(asm)
    ix=next((i for i,r in enumerate(rows) if r["va"]==call["call_va"]),None)
    if ix is None:raise ValueError(f"call opcode {call['call_va']:08X} absent from decoded procedure")
    trace=trace_receiver(rows,ix)
    if trace.get("vtable_byte_offset")!=f"0x{expected_slot:x}":raise ValueError("receiver tracer slot mismatch")
    slot=int(trace["receiver_frame_slot"],16)
    origin=resolve_frame_origin(rows,ix,slot)
    return {"call_va":f"0x{call['call_va']:08X}","procedure":call["procedure"],
      "procedure_start_va":f"0x{start:08X}","vtable_slot":f"0x{expected_slot:02X}",
      "receiver_frame_slot":trace["receiver_frame_slot"],
      "this_argument_frame_slot":trace["this_argument_frame_slot"],
      "same_frame_object":trace["same_frame_object"],
      "receiver_origin":origin["kind"],"global_slot":origin.get("global_slot"),
      "def_use_chain":origin["chain"]}

def audit(binary,source,ado_xref,connection_typelib,aud951):
    blocks,by_call,all_calls=parse_source_blocks(source)
    xrefs=list(csv.DictReader(ado_xref.splitlines()))
    execute_rows=[r for r in xrefs if r["interface"]=="Connection15" and r["member"]=="Execute"]
    if len(execute_rows)!=17:raise ValueError(f"expected 17 Connection15.Execute xrefs, found {len(execute_rows)}")
    methods={(m["name"],m["invkind"]):m for m in connection_typelib["interface"]["methods"]}
    if int(methods[("Execute","FUNC")]["native_byte_offset"],16)!=0x40:raise ValueError("Connection15.Execute slot mismatch")
    if int(methods[("Close","FUNC")]["native_byte_offset"],16)!=0x3c:raise ValueError("Connection15.Close slot mismatch")
    if connection_typelib["interface"]["iid"].upper()!=CONNECTION15_IID:raise ValueError("Connection15 IID mismatch")
    if int(aud951["global_connection"]["global_slot"],16)!=GLOBAL_SLOT:raise ValueError("AUD-951 global slot mismatch")

    execute_calls=[]
    for row in execute_rows:
        va=int(row["call_va"],16)
        call=by_call.get(va)
        if not call or call["slot"]!=0x40:raise ValueError(f"ADO Execute callsite {va:08X} missing slot-0x40 source label")
        result=analyse_call(binary,call,0x40)
        if result["receiver_origin"]!="GLOBAL_OBJECT" or result["global_slot"]!="0x004DC0A8":
            raise ValueError(f"Connection.Execute receiver at {va:08X} does not resolve to global 004DC0A8: {result}")
        if not result["same_frame_object"]:raise ValueError(f"receiver/this frame mismatch at {va:08X}")
        result["xref_status"]=row["status"]
        execute_calls.append(result)

    known={int(r["call_va"],16) for r in execute_rows}
    extra=[]
    for call in all_calls:
        if call["slot"]!=0x40 or call["call_va"] in known:continue
        try:result=analyse_call(binary,call,0x40)
        except Exception as e:result={"call_va":f"0x{call['call_va']:08X}","procedure":call["procedure"],"receiver_origin":"ANALYSIS_ERROR","error":str(e)}
        extra.append(result)
    close_calls=[]
    for call in all_calls:
        if call["slot"]!=0x3c:continue
        try:result=analyse_call(binary,call,0x3c)
        except Exception as e:result={"call_va":f"0x{call['call_va']:08X}","procedure":call["procedure"],"receiver_origin":"ANALYSIS_ERROR","error":str(e)}
        close_calls.append(result)

    if len(execute_calls)!=17:raise ValueError("not all Connection15.Execute receivers resolved")
    if len({x["procedure"] for x in execute_calls})!=16:raise ValueError("expected 17 Execute calls across 16 procedures")
    if len(extra)!=11:raise ValueError(f"expected 11 uncatalogued slot-0x40 calls, found {len(extra)}")
    if any(x["receiver_origin"]=="GLOBAL_OBJECT" for x in extra):raise ValueError("uncatalogued slot-0x40 call unexpectedly resolves to global Connection; review classification")
    if len(close_calls)!=1:raise ValueError(f"expected one slot-0x3C call in listing, found {len(close_calls)}")
    if any(x["receiver_origin"]=="GLOBAL_OBJECT" for x in close_calls):raise ValueError("global Connection.Close call found; update lifecycle conclusion")

    return {"format":"AUD-952-global-ado-connection-execute-lifecycle-v1",
      "status":"GLOBAL_CONNECTION_EXECUTE_RECEIVERS_CONFIRMED",
      "global_connection_slot":"0x004DC0A8","connection15_iid":CONNECTION15_IID,
      "connection_execute_calls":execute_calls,
      "unclassified_slot_0x40_calls":extra,
      "slot_0x3c_calls":close_calls,
      "counts":{"connection15_execute_xrefs":len(execute_calls),
        "unique_execute_procedures":len({x["procedure"] for x in execute_calls}),
        "uncatalogued_slot_0x40_calls":len(extra),"slot_0x3c_calls":len(close_calls),
        "global_connection_close_calls_found":0},
      "conclusions":["All 17 catalogued Connection15.Execute call receivers resolve through native frame/register def-use to the shared global object slot 004DC0A8.",
        "The 17 Execute calls occur in 16 procedures; Proc_15_35_4CD2C0 contains two.",
        "Eleven other slot-0x40 calls do not resolve to global 004DC0A8 and remain unclassified; same-procedure use of the global is not treated as proof of receiver identity.",
        "The sole slot-0x3C call in the source listing does not resolve to the shared global Connection. No explicit global Connection.Close call was found in the analysed listing."],
      "limitations":["The ADO xref supplies the Connection15 contract; native def-use independently establishes receiver provenance.",
        "No global Close call in this decompiled listing does not prove that runtime teardown never closes the connection.",
        "The eleven uncatalogued slot-0x40 calls are intentionally not assigned an ADO interface without IID/receiver proof."]}

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    for n in ("binary","source","ado-xref","connection-typelib","aud951","out-json","out-csv"):ap.add_argument("--"+n,type=Path,required=True)
    a=ap.parse_args()
    r=audit(a.binary,a.source.read_text(encoding="cp1252",errors="replace"),a.ado_xref.read_text(encoding="utf-8-sig"),
      json.loads(a.connection_typelib.read_text(encoding="utf-8")),json.loads(a.aud951.read_text(encoding="utf-8")))
    a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2)+"\n",encoding="utf-8")
    with a.out_csv.open("w",encoding="utf-8",newline="") as f:
        w=csv.DictWriter(f,fieldnames=["call_va","procedure","procedure_start_va","vtable_slot","receiver_frame_slot","this_argument_frame_slot","same_frame_object","receiver_origin","global_slot","def_use_chain","xref_status"])
        w.writeheader()
        for x in r["connection_execute_calls"]:
            row=dict(x);row["def_use_chain"]=json.dumps(row["def_use_chain"]);w.writerow(row)
    print(json.dumps({"status":r["status"],"counts":r["counts"],"global_execute_calls":[{"call_va":x["call_va"],"procedure":x["procedure"],"receiver_frame_slot":x["receiver_frame_slot"],"def_use_chain":x["def_use_chain"]} for x in r["connection_execute_calls"]]},indent=2))
if __name__=="__main__":main()
