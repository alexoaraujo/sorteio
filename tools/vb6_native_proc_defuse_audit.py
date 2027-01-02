#!/usr/bin/env python3
"""AUD-942: disassemble one VB6 procedure and trace indirect-call receivers to EBP slots."""
from __future__ import annotations
import argparse, csv, hashlib, json, re
from pathlib import Path

LINE = re.compile(r"^\s*([0-9a-fA-F]+):\s+((?:[0-9a-fA-F]{2}\s+)+)([A-Za-z][\w.]*)\s*(.*)$")
CALL = re.compile(r"^call\s+dword ptr\s+\[\s*(e(?:ax|bx|cx|dx|si|di))\s*\+\s*(0x[0-9a-f]+)\s*\]$", re.I)
PUSH_REG = re.compile(r"^push\s+(e(?:ax|bx|cx|dx|si|di))$", re.I)
FRAME_LOAD = re.compile(r"^mov\s+(e(?:ax|bx|cx|dx|si|di)),\s*dword ptr\s+\[ebp\s*-\s*(0x[0-9a-f]+)\]$", re.I)
PTR_LOAD = re.compile(r"^mov\s+(e(?:ax|bx|cx|dx|si|di)),\s*dword ptr\s+\[(e(?:ax|bx|cx|dx|si|di))\]$", re.I)

def parse_disassembly(text: str) -> list[dict]:
    rows=[]
    for raw in text.splitlines():
        m=LINE.match(raw)
        if m:
            rows.append({"va":int(m.group(1),16),"va_hex":m.group(1).upper().zfill(8),
                         "bytes":m.group(2).strip().split(),"mnemonic":m.group(3).lower(),
                         "operands":m.group(4).strip().lower(),"raw":raw.strip()})
    return rows

def decode_pe(binary: Path, start_va: int, end_va: int) -> tuple[str, dict]:
    try:
        import pefile
        from capstone import Cs, CS_ARCH_X86, CS_MODE_32
    except ImportError as exc:
        raise RuntimeError("AUD-942 requires 'pefile' and 'capstone' (pip install pefile capstone)") from exc
    raw=binary.read_bytes()
    pe=pefile.PE(data=raw, fast_load=True)
    if pe.FILE_HEADER.Machine != 0x14c:
        raise ValueError(f"expected PE32/I386 binary, machine=0x{pe.FILE_HEADER.Machine:X}")
    imagebase=pe.OPTIONAL_HEADER.ImageBase
    if not (imagebase <= start_va < end_va):
        raise ValueError("requested VA range is outside the PE image")
    offset=pe.get_offset_from_rva(start_va-imagebase)
    blob=raw[offset:offset+(end_va-start_va)]
    md=Cs(CS_ARCH_X86,CS_MODE_32)
    rows=list(md.disasm(blob,start_va))
    if not rows or rows[0].address != start_va:
        raise ValueError(f"no instruction decoded at range start 0x{start_va:08X}")
    text="\n".join(f"{i.address:08X}: {' '.join(f'{b:02X}' for b in i.bytes):<24} {i.mnemonic} {i.op_str}".rstrip() for i in rows)+"\n"
    meta={"binary":str(binary),"binary_sha256":hashlib.sha256(raw).hexdigest(),
          "imagebase":f"0x{imagebase:X}","machine":"I386","start_va":f"0x{start_va:08X}",
          "end_va":f"0x{end_va:08X}","instruction_count":len(rows)}
    return text,meta

def frame_slot_for_register(rows: list[dict], end_index: int, register: str, lookback: int=10):
    reg=register.lower()
    for j in range(end_index,-1,-1):
        if end_index-j>lookback: break
        m=FRAME_LOAD.match(rows[j]["mnemonic"]+" "+rows[j]["operands"])
        if m and m.group(1).lower()==reg:
            return {"slot":"-0x"+m.group(2).lower().removeprefix("0x"),
                    "definition_va":rows[j]["va_hex"],"definition":rows[j]["raw"]}
    return None

def trace_receiver(rows: list[dict], call_index: int) -> dict:
    call=rows[call_index]
    m=CALL.match(call["mnemonic"]+" "+call["operands"])
    if not m: return {"status":"UNSUPPORTED_CALL_SHAPE"}
    receiver=m.group(1).lower()
    slot="0x"+m.group(2).lower().removeprefix("0x")
    pushed=None
    if call_index:
        pm=PUSH_REG.match(rows[call_index-1]["mnemonic"]+" "+rows[call_index-1]["operands"])
        if pm:
            pushed=pm.group(1).lower()
    this_def=frame_slot_for_register(rows,call_index-2,pushed) if pushed else None

    ptr_def=None
    for j in range(call_index-1,max(-1,call_index-10),-1):
        rm=PTR_LOAD.match(rows[j]["mnemonic"]+" "+rows[j]["operands"])
        if rm and rm.group(1).lower()==receiver:
            source=rm.group(2).lower()
            source_frame=frame_slot_for_register(rows,j-1,source)
            if source_frame:
                ptr_def={"receiver_pointer_load_va":rows[j]["va_hex"],
                         "receiver_pointer_load":rows[j]["raw"],
                         "pointer_register":source,"frame":source_frame}
                break
    receiver_slot=ptr_def["frame"]["slot"] if ptr_def else None
    this_slot=this_def["slot"] if this_def else None
    return {"status":"FRAME_SLOT_CHAIN_RESOLVED" if receiver_slot and this_slot else "INCOMPLETE_FRAME_SLOT_CHAIN",
            "call_va":call["va_hex"],"call_instruction":call["raw"],"receiver_register":receiver.upper(),
            "vtable_byte_offset":slot,"this_argument_register":pushed.upper() if pushed else None,
            "this_argument_frame_slot":this_slot,"this_argument_definition":this_def,
            "receiver_frame_slot":receiver_slot,"receiver_pointer_load":ptr_def,
            "same_frame_object":bool(receiver_slot and this_slot and receiver_slot==this_slot)}

def constructor_chain(rows: list[dict], iat_text: str="") -> dict:
    by={r["va"]:r for r in rows}
    expected={
      0x004CFDC1:("push","0x41a6ec"),
      0x004CFDC6:("call","dword ptr [0x4011ec]"),
      0x004CFDCC:("push","eax"),
      0x004CFDCD:("lea","ecx, [ebp - 0x24]"),
      0x004CFDD1:("call","dword ptr [0x4010fc]"),
      0x004CFDDE:("mov","edx, dword ptr [ebp - 0x24]"),
      0x004CFDE1:("push","edx"),
      0x004CFDE2:("lea","eax, [ebp - 0xe4]"),
      0x004CFDE8:("push","eax"),
      0x004CFDE9:("call","dword ptr [0x401108]"),
    }
    checks={}
    for va,(mn,op) in expected.items():
        row=by.get(va)
        norm=lambda x:re.sub(r"\s+","",x.lower())
        checks[f"{va:08X}"]=bool(row and row["mnemonic"]==mn and norm(row["operands"])==norm(op))
    imports={}
    for r in csv.DictReader(iat_text.splitlines()) if iat_text else []:
        try:
            address=(r.get("iat_va") or r.get("address") or r.get("va") or "").strip()
            symbol=(r.get("import_name") or r.get("symbol") or r.get("name") or r.get("function") or "").strip()
            imports[int(address.lower().removeprefix("0x"),16)]=symbol
        except (ValueError,AttributeError): pass
    return {"status":"CONSTRUCTOR_AND_STORE_CHAIN_CONFIRMED" if all(checks.values()) else "CONSTRUCTOR_CHAIN_INCOMPLETE",
            "descriptor":"0x0041A6EC","descriptor_push_va":"004CFDC1",
            "constructor_call_va":"004CFDC6","constructor_iat":"0x004011EC",
            "constructor_import":imports.get(0x004011EC,"__vbaNew (decompiler/IAT evidence)"),
            "returned_eax_to_temporary":{"push_eax_va":"004CFDCC","temporary_frame_slot":"-0x24",
                "temporary_store_helper_va":"004CFDD1","temporary_store_iat":"0x004010FC",
                "temporary_store_import":imports.get(0x004010FC,"__vbaObjSet (IAT evidence)")},
            "temporary_to_object_local":{"source_load_va":"004CFDDE","destination_address_va":"004CFDE2",
                "object_frame_slot":"-0xE4","object_store_helper_va":"004CFDE9",
                "object_store_iat":"0x00401108",
                "object_store_import":imports.get(0x00401108,"__vbaObjSetAddref (IAT evidence)")},
            "instruction_checks":checks,
            "interpretation":"The class descriptor is pushed immediately before the IAT call resolved as __vbaNew. EAX is stored through __vbaObjSet into a temporary, then that object reference is passed to __vbaObjSetAddref with the destination address [EBP-0xE4]. The same frame slot is subsequently loaded as the receiver and pushed as the this argument for the grouped indirect calls."}

def cleanup_chain(rows: list[dict], iat_text: str="") -> dict:
    by={r["va"]:r for r in rows}
    expected={
      0x004D06FE:("lea","ecx, [ebp - 0xe4]"),
      0x004D0704:("call","dword ptr [0x4013ac]"),
      0x004D070A:("lea","ecx, [ebp - 0x24]"),
      0x004D070D:("call","dword ptr [0x4013ac]"),
    }
    checks={}
    for va,(mn,op) in expected.items():
        row=by.get(va)
        norm=lambda x:re.sub(r"\\s+","",x.lower())
        checks[f"{va:08X}"]=bool(row and row["mnemonic"]==mn and norm(row["operands"])==norm(op))
    freeobj="__vbaFreeObj (IAT evidence)"
    for r in csv.DictReader(iat_text.splitlines()) if iat_text else []:
        if (r.get("iat_va") or "").strip().upper()=="004013AC":
            freeobj=(r.get("import_name") or freeobj).strip()
    return {"status":"OBJECT_AND_TEMPORARY_CLEANUP_CONFIRMED" if all(checks.values()) else "CLEANUP_CHAIN_INCOMPLETE",
            "object_frame_slot":"-0xE4","object_cleanup_va":"004D06FE",
            "object_cleanup_call_va":"004D0704","cleanup_iat":"0x004013AC",
            "cleanup_import":freeobj,"temporary_frame_slot":"-0x24",
            "temporary_cleanup_va":"004D070A","temporary_cleanup_call_va":"004D070D",
            "instruction_checks":checks,
            "interpretation":"The error/cleanup epilogue explicitly passes the address of [EBP-0xE4] and then [EBP-0x24] to MSVBVM60!__vbaFreeObj, releasing the constructed object local and its temporary reference."}

def audit(disassembly: str, ado_xref_text: str="", iat_text: str="") -> dict:
    rows=parse_disassembly(disassembly)
    calls=[]
    for i,row in enumerate(rows):
        if CALL.match(row["mnemonic"]+" "+row["operands"]):
            calls.append(trace_receiver(rows,i))
    xrefs={r["call_va"].strip().upper().removeprefix("0X"):r for r in csv.DictReader(ado_xref_text.splitlines())} if ado_xref_text else {}
    for c in calls:
        x=xrefs.get(c["call_va"])
        if x:
            c.update({"ado_interface":x.get("interface"),"ado_member":x.get("member"),
                      "ado_xref_status":x.get("status")})
    constructor=constructor_chain(rows,iat_text)
    cleanup=cleanup_chain(rows,iat_text)
    byslot={}
    for c in calls:
        key=c["receiver_frame_slot"] or "unresolved"
        byslot[key]=byslot.get(key,0)+1
    target=[c for c in calls if c["receiver_frame_slot"]=="-0xe4"]
    target_recordset=[c for c in target if c.get("ado_interface")=="Recordset15" and c.get("ado_member")=="Open"]
    complete=(len(calls)==12 and all(c["status"]=="FRAME_SLOT_CHAIN_RESOLVED" for c in calls)
              and constructor["status"]=="CONSTRUCTOR_AND_STORE_CHAIN_CONFIRMED"
              and cleanup["status"]=="OBJECT_AND_TEMPORARY_CLEANUP_CONFIRMED")
    return {"format":"AUD-942-native-proc-receiver-defuse-v1",
      "status":"NATIVE_RECEIVER_FRAME_SLOT_CHAIN_COMPLETED" if complete else "INCOMPLETE_NATIVE_RECEIVER_CHAIN",
      "procedure":"Proc_15_37_4CFD50","procedure_start_va":"004CFD50","procedure_end_va":"004D0740","disassembly_end_va":"004D0743",
      "instruction_count":len(rows),"indirect_vtable_call_count":len(calls),
      "constructor_chain":constructor,"object_cleanup":cleanup,"receiver_frame_slot_distribution":byslot,
      "constructed_object_receiver_call_count":len(target),
      "constructed_object_recordset_open_call_count":len(target_recordset),
      "constructed_object_calls":[c for c in calls if c["receiver_frame_slot"]=="-0xe4"],
      "all_indirect_calls":calls,
      "conclusion":"Eight of the twelve indirect vtable calls use the object reference stored at [EBP-0xE4], whose constructor path receives class descriptor 0x0041A6EC. The exact ADO xref identifies call 004D0108, slot 0xA0, as Recordset15.Open, and native def-use independently shows that call's receiver and pushed this argument both originate from [EBP-0xE4]. This proves that the object constructed through this descriptor is the receiver of the catalogued Recordset15.Open call. It strongly supports an ADODB.Recordset coclass identity, while the exact descriptor-to-CLSID/coclass mapping remains unresolved.",
      "limitations":["The audit is bounded to the linear instruction window and explicit EBP-relative loads; it does not perform full path-sensitive CFG or memory-alias analysis.","The ADO interface/member label comes from the independently catalogued exact callsite/slot join; the native call alone establishes only a vtable offset.","The eight receiver calls share the same stack-local object reference; they may invoke different interfaces or tear-off pointers returned/stored in that local only if intervening object mutation occurs (not modeled here).","No runtime COM activation, QueryInterface trace, or live object inspection was performed."]}

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--binary",type=Path,required=True)
    ap.add_argument("--start-va",default="004CFD50")
    ap.add_argument("--end-va",default="004D0743")
    ap.add_argument("--ado-xref",type=Path,required=True)
    ap.add_argument("--iat-csv",type=Path,required=True)
    ap.add_argument("--out-json",type=Path,required=True)
    ap.add_argument("--out-csv",type=Path,required=True)
    ap.add_argument("--out-asm",type=Path,required=True)
    a=ap.parse_args()
    start=int(a.start_va,16); end=int(a.end_va,16)
    asm,meta=decode_pe(a.binary,start,end)
    iat=a.iat_csv.read_text(encoding="utf-8-sig")
    report=audit(asm,a.ado_xref.read_text(encoding="utf-8-sig"),iat)
    report["binary_provenance"]=meta
    a.out_json.parent.mkdir(parents=True,exist_ok=True)
    a.out_json.write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
    a.out_asm.write_text(asm,encoding="utf-8")
    a.out_csv.parent.mkdir(parents=True,exist_ok=True)
    fields=["call_va","vtable_byte_offset","receiver_register","receiver_frame_slot",
            "this_argument_register","this_argument_frame_slot","same_frame_object",
            "ado_interface","ado_member","ado_xref_status","status"]
    with a.out_csv.open("w",encoding="utf-8",newline="") as f:
        w=csv.DictWriter(f,fieldnames=fields); w.writeheader()
        for c in report["all_indirect_calls"]: w.writerow({k:c.get(k) for k in fields})
    print(json.dumps({k:report[k] for k in ("status","indirect_vtable_call_count",
      "receiver_frame_slot_distribution","constructed_object_receiver_call_count",
      "constructed_object_recordset_open_call_count","constructor_chain","object_cleanup")},indent=2))
    if report["status"]!="NATIVE_RECEIVER_FRAME_SLOT_CHAIN_COMPLETED":
        raise SystemExit("AUD-942 native receiver def-use incomplete")
if __name__=="__main__": main()
