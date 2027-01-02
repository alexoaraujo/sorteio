#!/usr/bin/env python3
"""AUD-955: prove native Connection15.Execute CommandText argument provenance from PE32 call stacks."""
from __future__ import annotations
import argparse,csv,hashlib,json,re
from pathlib import Path
import pefile
from capstone import Cs,CS_ARCH_X86,CS_MODE_32

def read_iat(text):
    out={}
    for r in csv.DictReader(text.splitlines()):
        try: out[int(r.get("iat_va","").strip(),16)]=r.get("import_name","").strip()
        except (ValueError,AttributeError): pass
    return out

def decode_range(raw,pe,start,end,md):
    off=pe.get_offset_from_rva(start-pe.OPTIONAL_HEADER.ImageBase)
    return list(md.disasm(raw[off:off+(end-start)],start))

def reg_origin(ins, push_index, reg, helper_index, iat):
    for j in range(push_index-1,helper_index,-1):
        z=ins[j]; op=z.op_str.lower().replace(" ","")
        if z.mnemonic not in ("mov","lea","xor","pop"): continue
        if not op.startswith(reg.lower()+","): continue
        rhs=z.op_str.split(",",1)[1].strip()
        result={"producer_va":f"0x{z.address:08X}","producer_instruction":z.mnemonic+" "+z.op_str}
        m=re.search(r"\[0x([0-9a-f]+)\]",rhs,re.I)
        if m: return {**result,"origin":"GLOBAL_POINTER_SLOT","source_va":f"0x{int(m.group(1),16):08X}"}
        m=re.search(r"\[ebp\s*-\s*(0x[0-9a-f]+)\]",rhs,re.I)
        if m: return {**result,"origin":"FRAME_SLOT_POINTER","frame_slot":"-0x"+m.group(1).lower().removeprefix("0x")}
        if rhs in ("eax","ebx","ecx","edx","esi","edi"):
            return {**result,"origin":"REGISTER_COPY","source_register":rhs.upper()}
        if re.fullmatch(r"0x[0-9a-f]+",rhs,re.I):
            return {**result,"origin":"IMMEDIATE_POINTER","source_va":f"0x{int(rhs,16):08X}"}
    helper=ins[helper_index]
    target=helper.op_str.strip()
    m=re.search(r"\[0x([0-9a-f]+)\]",target,re.I)
    symbol=iat.get(int(m.group(1),16),"") if m else ""
    if reg.lower()=="eax":
        return {"origin":"HELPER_RETURN","producer_va":f"0x{helper.address:08X}",
                "producer_instruction":helper.mnemonic+" "+helper.op_str,"helper_iat_symbol":symbol or None}
    return {"origin":"UNRESOLVED_REGISTER","register":reg.upper()}

def analyze_callsite(ins,call_va,iat):
    ci=next((i for i,z in enumerate(ins) if z.address==call_va),None)
    if ci is None: raise ValueError(f"call 0x{call_va:08X} not decoded")
    if ci==0 or ins[ci-1].mnemonic!="push": raise ValueError(f"missing immediate this push at 0x{call_va:08X}")
    this_push=ins[ci-1]
    this_reg=this_push.op_str.strip().lower()
    helper_i=next((i for i in range(ci-2,-1,-1) if ins[i].mnemonic=="call"),None)
    if helper_i is None: raise ValueError(f"missing argument-preparation helper before 0x{call_va:08X}")
    pushes=[(i,z) for i,z in enumerate(ins[helper_i+1:ci-1],helper_i+1) if z.mnemonic=="push"]
    if not pushes: raise ValueError(f"no CommandText stack push before 0x{call_va:08X}")
    arg_i,arg_push=pushes[-1]
    operand=arg_push.op_str.strip().lower()
    if re.fullmatch(r"0x[0-9a-f]+",operand,re.I):
        origin={"origin":"STATIC_POINTER_LITERAL","source_va":f"0x{int(operand,16):08X}"}
    elif operand in ("eax","ebx","ecx","edx","esi","edi"):
        origin=reg_origin(ins,arg_i,operand,helper_i,iat)
    else:
        origin={"origin":"DIRECT_STACK_OR_MEMORY_OPERAND","operand":arg_push.op_str}
    push_roles=[]
    if len(pushes)==4:
        names=["retval_recordset_out","options_long","records_affected_variant_out","command_text_bstr"]
    elif len(pushes)==1:
        names=["command_text_bstr"]
    else:
        names=[f"stack_argument_{i+1}" for i in range(len(pushes)-1)]+["command_text_candidate"]
    for (idx,z),name in zip(pushes,names):
        push_roles.append({"va":f"0x{z.address:08X}","operand":z.op_str,"role":name})
    return {"call_va":f"0x{call_va:08X}","this_push_va":f"0x{this_push.address:08X}",
      "this_register":this_reg.upper(),"argument_preparation_helper_va":f"0x{ins[helper_i].address:08X}",
      "argument_preparation_helper_instruction":ins[helper_i].mnemonic+" "+ins[helper_i].op_str,
      "argument_preparation_helper_symbol":(iat.get(int(re.search(r"\[0x([0-9a-f]+)\]",ins[helper_i].op_str,re.I).group(1),16)) if re.search(r"\[0x([0-9a-f]+)\]",ins[helper_i].op_str,re.I) else None),
      "stack_push_count_before_this":len(pushes),"stack_pushes":push_roles,
      "command_text_push_va":f"0x{arg_push.address:08X}","command_text_operand":arg_push.op_str,
      "command_text_origin":origin,
      "argument_position":"last explicit push before this; first COM method parameter under right-to-left x86 stack convention",
      "proof":("NATIVE_STACK_ARGUMENT_AND_REGISTER_DEF_USE" if len(pushes)==4 and origin["origin"] not in ("UNRESOLVED_REGISTER","DIRECT_STACK_OR_MEMORY_OPERAND") else ("NATIVE_SINGLE_PUSH_CANDIDATE_OMITTED_ARGUMENTS_NOT_MODELED" if len(pushes)==1 and origin["origin"] not in ("UNRESOLVED_REGISTER","DIRECT_STACK_OR_MEMORY_OPERAND") else "STACK_POSITION_PROVEN_ORIGIN_PARTIAL"))}

def audit(binary, xref_text, iat_text, typelib_text, sql_fragment_text):
    raw=binary.read_bytes(); pe=pefile.PE(data=raw,fast_load=True)
    if pe.FILE_HEADER.Machine!=0x14c: raise ValueError("expected I386 PE32")
    iat=read_iat(iat_text); xrefs=list(csv.DictReader(xref_text.splitlines()))
    targets=xrefs
    fragments={r["call_va"].strip().upper().removeprefix("0X"):r for r in json.loads(sql_fragment_text)["calls"]}
    if len(targets)!=17: raise ValueError(f"expected 17 Execute callsites, found {len(targets)}")
    lib=json.loads(typelib_text)
    method=next(m for m in lib["interface"]["methods"] if m["name"]=="Execute" and m["invkind"]=="FUNC")
    if method["native_byte_offset"]!="0x40" or method["parameters"][0]!={"name":"CommandText","type":"BSTR"}:
        raise ValueError("TypeLib Execute signature does not match expected slot/CommandText contract")
    md=Cs(CS_ARCH_X86,CS_MODE_32); out=[]
    for x in targets:
        start=int(x["procedure_start_va"],16); call=int(x["call_va"],16)
        ins=decode_range(raw,pe,start,call+16,md)
        c=analyze_callsite(ins,call,iat)
        c["nearby_source_sql_fragment_candidates"]=fragments.get(x["call_va"].strip().upper().removeprefix("0X"),{}).get("sql_literal_fragments",[])
        c["source_evidence_lines"]=fragments.get(x["call_va"].strip().upper().removeprefix("0X"),{}).get("evidence_lines",[])
        c["source_reconstruction_status"]=fragments.get(x["call_va"].strip().upper().removeprefix("0X"),{}).get("reconstruction_status")
        if c["command_text_origin"]["origin"]=="STATIC_POINTER_LITERAL":
            va=int(c["command_text_origin"]["source_va"],16)
            off=pe.get_offset_from_rva(va-pe.OPTIONAL_HEADER.ImageBase)
            length=int.from_bytes(raw[off-4:off],"little")
            if length>4096 or length%2: raise ValueError(f"invalid BSTR byte length at 0x{va:08X}: {length}")
            c["command_text_origin"]["bstr_byte_length"]=length
            c["command_text_origin"]["static_literal_preview"]=raw[off:off+length].decode("utf-16le",errors="replace")
        if c["stack_push_count_before_this"]==1:
            c["argument_position"]="only explicit push in the local call window; candidate CommandText from TypeLib first-parameter contract; other COM stack slots are not proven absent"
        c.update({"procedure":x["procedure"],"procedure_start_va":f"0x{start:08X}",
          "receiver_frame_slot":x["receiver_frame_slot"],"receiver_origin":x["receiver_origin"],
          "typelib_interface":lib["interface"]["name"],"typelib_iid":lib["interface"]["iid"],
          "typelib_method":"Execute","typelib_slot":"0x40","first_parameter":"CommandText BSTR"})
        out.append(c)
    counts={}
    for c in out: counts[c["command_text_origin"]["origin"]]=counts.get(c["command_text_origin"]["origin"],0)+1
    return {"format":"AUD-955-native-connection15-execute-commandtext-defuse-v1",
      "status":"ALL_17_COMMANDTEXT_PUSH_SOURCES_IDENTIFIED" if all(c["command_text_origin"]["origin"] not in ("UNRESOLVED_REGISTER","DIRECT_STACK_OR_MEMORY_OPERAND") for c in out) else "PARTIAL_COMMANDTEXT_ARGUMENT_PROVENANCE",
      "binary":{"path":str(binary),"sha256":hashlib.sha256(raw).hexdigest(),"machine":"I386","imagebase":f"0x{pe.OPTIONAL_HEADER.ImageBase:08X}"},
      "typelib_contract":{"interface":lib["interface"]["name"],"iid":lib["interface"]["iid"],"method":"Execute","slot":"0x40","parameters":method["parameters"],"return_type":method["return_type"]},
      "counts":{"execute_calls":len(out),"commandtext_push_sources_identified":sum(c["command_text_origin"]["origin"] not in ("UNRESOLVED_REGISTER","DIRECT_STACK_OR_MEMORY_OPERAND") for c in out),"full_four_push_abi_sequences":sum(c["stack_push_count_before_this"]==4 for c in out),"single_push_call_windows":sum(c["stack_push_count_before_this"]==1 for c in out),"origin_classes":counts},
      "calls":out,"limitations":["The audit proves the CommandText argument slot and its immediate native producer, not the complete runtime contents of a dynamically built BSTR.","A global pointer slot or frame-local BSTR may be populated by earlier runtime string concatenation; no runtime values are captured.","Single-push callsites are reported as a CommandText candidate from the TypeLib first-parameter contract; omitted/default COM argument slots are not proven absent or reconstructed.","AUD-953 source fragments are proximity-based context and are not asserted to be the exact runtime contents of CommandText."]}

def main():
    p=argparse.ArgumentParser(description=__doc__)
    for n in ("binary","xref","iat","typelib","sql-fragments","out-json","out-csv"): p.add_argument("--"+n,type=Path,required=True)
    a=p.parse_args(); r=audit(a.binary,a.xref.read_text(encoding="utf-8-sig"),a.iat.read_text(encoding="utf-8-sig"),a.typelib.read_text(encoding="utf-8"),a.sql_fragments.read_text(encoding="utf-8-sig"))
    a.out_json.parent.mkdir(parents=True,exist_ok=True); a.out_json.write_text(json.dumps(r,indent=2,ensure_ascii=False)+"\n",encoding="utf-8")
    fields=["call_va","procedure","stack_push_count_before_this","command_text_push_va","command_text_operand","command_text_origin","nearby_source_sql_fragment_candidates","proof"]
    with a.out_csv.open("w",encoding="utf-8-sig",newline="") as f:
        w=csv.DictWriter(f,fieldnames=fields);w.writeheader()
        for c in r["calls"]: w.writerow({**{k:c.get(k,"") for k in fields},"command_text_origin":json.dumps(c["command_text_origin"],ensure_ascii=False),"nearby_source_sql_fragment_candidates":" | ".join(c["nearby_source_sql_fragment_candidates"])})
    print(json.dumps({"status":r["status"],"counts":r["counts"]},indent=2))
if __name__=="__main__": main()
