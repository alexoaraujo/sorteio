#!/usr/bin/env python3
"""AUD-947: map VB6 Err.Number and Err.Raise calls to the VBA6 _ErrObject TypeLib."""
from __future__ import annotations
import argparse,csv,hashlib,json,re,struct,uuid
from pathlib import Path

LINE=re.compile(r"^\s*([0-9A-Fa-f]{8}):\s+(?:(?:[0-9A-Fa-f]{2}\s+)+)([A-Za-z][\w.]*)\s*(.*)$")
SLOT=re.compile(r"^call\s+dword ptr\s+\[(?:e(?:ax|bx|cx|dx|si|di))\s*\+\s*(0x[0-9a-f]+)\]$",re.I)

def parse_asm(text):
    rows={}
    for line in text.splitlines():
        m=LINE.match(line)
        if m:rows[m.group(1).upper()]={"mnemonic":m.group(2).lower(),"operands":m.group(3).strip().lower(),"raw":line.strip()}
    return rows

def has(rows,va,fragment):
    r=rows.get(va.upper())
    return bool(r and fragment.lower() in (r["mnemonic"]+" "+r["operands"]))

def slot_at(rows,va):
    r=rows.get(va.upper())
    if not r:return None
    m=SLOT.match(r["mnemonic"]+" "+r["operands"])
    return int(m.group(1),16) if m else None

def member_by_slot(interface,slot):
    return next((m for m in interface.get("members",[]) if int(m.get("vtable_offset","0"),16)==slot),None)

def audit(asm_text,evidence,err_iid):
    rows=parse_asm(asm_text)
    iface=evidence["interface"]
    number=member_by_slot(iface,0x1c)
    raise_method=member_by_slot(iface,0x44)
    optional_names=[p["name"] for p in raise_method["parameters"][1:]] if raise_method else []
    missing=[
      ("004D0533","0x80020004","004D053A","0xa"),
      ("004D0544","0x80020004","004D054B","0xa"),
      ("004D0552","0x80020004","004D0559","0xa"),
      ("004D0560","0x80020004","004D0567","0xa")
    ]
    missing_ok=all(has(rows,a,b) and has(rows,c,d) for a,b,c,d in missing)
    checks={
      "interface_iid_matches_native_guid":iface["iid"].lower()==err_iid.lower(),
      "registry_names_interface_err_object":evidence["registry"]["default_value"]=="_ErrObject",
      "number_getter_is_slot_1c":bool(number and number["name"]=="Number" and number["invkind"]=="PROPERTYGET" and number["parameters"][0]["type"]=="ByRef I4"),
      "raise_method_is_slot_44":bool(raise_method and raise_method["name"]=="Raise" and raise_method["invkind"]=="FUNC"),
      "raise_signature_has_number_and_four_optional_args":bool(raise_method and [p["name"] for p in raise_method["parameters"]]==["Number","Source","Description","HelpFile","HelpContext"] and all("OPTIONAL" in p["flags"] for p in raise_method["parameters"][1:])),
      "runtime_err_object_requested_twice":has(rows,"004D051C","call dword ptr [0x4012dc]") and has(rows,"004D056E","call dword ptr [0x4012dc]"),
      "runtime_err_objects_stored":has(rows,"004D0527","call dword ptr [0x4010fc]") and has(rows,"004D0579","call dword ptr [0x4010fc]"),
      "err_number_getter_call_matches_typelib":slot_at(rows,"004D059B")==0x1c,
      "err_number_out_pointer_is_passed":has(rows,"004D0585","[ebp - 0xcc]") and has(rows,"004D058B","push edx"),
      "err_number_hresult_checked_with_iid":has(rows,"004D05AF","push 0x1c") and has(rows,"004D05B1","push 0x4188d4") and has(rows,"004D05C4","call dword ptr [0x4010a8]"),
      "four_optional_raise_args_are_missing":missing_ok,
      "err_number_is_passed_to_raise":has(rows,"004D05EF","[ebp - 0xcc]") and has(rows,"004D05F5","push eax"),
      "err_raise_call_matches_typelib":slot_at(rows,"004D0605")==0x44,
      "raise_hresult_checked_with_iid":has(rows,"004D0619","push 0x44") and has(rows,"004D061B","push 0x4188d4") and has(rows,"004D062E","call dword ptr [0x4010a8]")
    }
    complete=all(checks.values())
    return {
      "format":"AUD-947-vba6-err-reraise-v1",
      "status":"ERR_OBJECT_NUMBER_RERAISE_CONFIRMED" if complete else "ERR_OBJECT_NUMBER_RERAISE_INCOMPLETE",
      "interface":{"name":iface["name"],"iid":iface["iid"].upper(),"typelib_guid":evidence["typelib"]["library_guid"].upper(),"typelib_name":evidence["typelib"]["name"],"typelib_version":evidence["typelib"]["version"]},
      "number_getter":{"va":"004D059B","slot":"0x1C","member":"Err.Number","out_type":"Long","out_local":"[EBP-0xCC]"},
      "raise_call":{"va":"004D0605","slot":"0x44","member":"Err.Raise","arguments":{
        "Number":"[EBP-0xCC]","Source":"Missing (VT_ERROR/DISP_E_PARAMNOTFOUND)",
        "Description":"Missing (VT_ERROR/DISP_E_PARAMNOTFOUND)","HelpFile":"Missing (VT_ERROR/DISP_E_PARAMNOTFOUND)",
        "HelpContext":"Missing (VT_ERROR/DISP_E_PARAMNOTFOUND)" }},
      "semantics":{"action":"Re-raise the current Err.Number through the VB6 Err object.",
        "preserved":"The numeric error code is reused.",
        "not_explicitly_preserved":["Source","Description","HelpFile","HelpContext"],
        "optional_arguments":"All four are VT_ERROR (10) with scode 0x80020004 (DISP_E_PARAMNOTFOUND); VB6 runtime defaults apply.",
        "scope":"This is an error-propagation path, not an ADO vtable call."},
      "ado_callsite_reconciliation":{"AUD731_native_calls":12,"exact_ado_join":1,"now_resolved_as_vb6_err_object":2,"still_unclassified":9},
      "checks":checks,
      "limitations":["The IID and TypeLib contract identify the Err interface and method signatures; the exact runtime-generated Source/Description values after Raise are not statically recovered.","The surrounding cleanup and resume behavior beyond this Err.Number/Err.Raise sequence remains to be reconstructed."],
      "conclusion":"The native calls at 004D059B and 004D0605 are exactly _ErrObject.Number (vtable 0x1C) and _ErrObject.Raise (vtable 0x44), confirmed by the embedded IID, registered interface name, and VBA6 TypeLib. The procedure reads Err.Number and raises that same number with Source, Description, HelpFile and HelpContext omitted."
    }

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--binary",type=Path,required=True);ap.add_argument("--native-asm",type=Path,required=True)
    ap.add_argument("--typelib-evidence",type=Path,required=True);ap.add_argument("--out-json",type=Path,required=True);ap.add_argument("--out-csv",type=Path,required=True)
    a=ap.parse_args()
    raw=a.binary.read_bytes()
    try:import pefile
    except ImportError as exc:raise RuntimeError("AUD-947 requires pefile") from exc
    pe=pefile.PE(data=raw,fast_load=True);base=pe.OPTIONAL_HEADER.ImageBase
    off=pe.get_offset_from_rva(0x004188D4-base);iid=str(uuid.UUID(bytes_le=raw[off:off+16]))
    evidence=json.loads(a.typelib_evidence.read_text(encoding="utf-8"))
    report=audit(a.native_asm.read_text(encoding="utf-8"),evidence,iid)
    report["binary_provenance"]={"sha256":hashlib.sha256(raw).hexdigest(),"err_iid_va":"0x004188D4","err_iid":iid}
    a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
    with a.out_csv.open("w",encoding="utf-8",newline="") as f:
        w=csv.writer(f);w.writerow(["va","interface","member","slot","native_arguments","meaning"])
        w.writerow(["004D059B","_ErrObject","Number","0x1C","out I4* -> [EBP-0xCC]","read current Err.Number"])
        w.writerow(["004D0605","_ErrObject","Raise","0x44","Number=[EBP-0xCC]; Source/Description/HelpFile/HelpContext=Missing","re-raise current numeric error"])
    print(json.dumps({"status":report["status"],"interface":report["interface"],"number_getter":report["number_getter"],"raise_call":report["raise_call"],"reconciliation":report["ado_callsite_reconciliation"],"checks":report["checks"]},indent=2))
    if report["status"]!="ERR_OBJECT_NUMBER_RERAISE_CONFIRMED":raise SystemExit("AUD-947 ErrObject mapping incomplete")
if __name__=="__main__":main()
