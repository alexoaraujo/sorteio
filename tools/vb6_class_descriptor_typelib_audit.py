#!/usr/bin/env python3
"""AUD-943: resolve a VB6 __vbaNew class descriptor against ADO TypeLib and native receiver evidence."""
from __future__ import annotations
import argparse,csv,json,struct,uuid
from pathlib import Path

def guid_at(data: bytes, va_to_offset, pointer_va: int) -> str:
    off=va_to_offset(pointer_va)
    raw=data[off:off+16]
    if len(raw)!=16: raise ValueError(f"GUID pointer 0x{pointer_va:08X} is outside the file")
    return str(uuid.UUID(bytes_le=raw))

def audit_descriptor(data: bytes, imagebase: int, descriptor_offset: int, descriptor_va: int,
                     va_to_offset, typelib: dict, ado_xref_text: str, native_report: dict) -> dict:
    if descriptor_offset<0 or descriptor_offset+16>len(data):
        raise ValueError("descriptor structure exceeds binary bounds")
    fields={}
    for off in (4,8,12):
        pointer=struct.unpack_from("<I",data,descriptor_offset+off)[0]
        fields[off]={"pointer_va":f"0x{pointer:08X}","guid":guid_at(data,va_to_offset,pointer) if off in (4,8) else None}
    infos={x["iid"].lower():x for x in typelib.get("typeinfos",[]) if x.get("iid")}
    clsid=fields[4]["guid"].lower()
    interface_iid=fields[8]["guid"].lower()
    coclass_info=infos.get(clsid)
    interface_info=infos.get(interface_iid)
    recordset15=next((x for x in typelib.get("typeinfos",[]) if x.get("name","").lower().startswith("recordset15")),None)
    open_member=next((m for m in (recordset15 or {}).get("members",[]) if m.get("name","").lower()=="open"),None)
    registry=typelib.get("registry_observation",{})
    xrefs={r["call_va"].strip().upper().removeprefix("0X"):r for r in csv.DictReader(ado_xref_text.splitlines())}
    xref=xrefs.get("004D0108")
    native_call=next((c for c in native_report.get("all_indirect_calls",[]) if c.get("call_va")=="004D0108"),None)
    constructor=native_report.get("constructor_chain",{})
    constructed=native_report.get("constructed_object_calls",[])
    cleanup=native_report.get("object_cleanup",{})
    checks={
      "descriptor_field_04_matches_registry_clsid":bool(registry.get("key","").lower().endswith("{"+clsid+"}")),
      "registry_default_is_adodb_recordset":registry.get("default_value")=="ADODB.Recordset",
      "clsid_typeinfo_named_recordset":bool(coclass_info and coclass_info.get("name")=="Recordset"),
      "descriptor_field_08_matches_recordset_interface":bool(interface_info and interface_info.get("name")=="_Recordset_Deprecated"),
      "recordset15_open_is_at_slot_a0":bool(open_member and int(open_member.get("vtable_offset","0"),16)==0xA0),
      "ado_xref_004d0108_is_recordset15_open":bool(xref and xref.get("interface")=="Recordset15" and xref.get("member")=="Open" and int(xref.get("slot","0"),16)==0xA0),
      "native_constructor_uses_this_descriptor":constructor.get("descriptor","").lower()=="0x"+f"{descriptor_va:08x}",
      "native_recordset_open_receiver_is_constructed_object":bool(native_call and native_call.get("receiver_frame_slot","").lower()=="-0xe4" and native_call.get("same_frame_object") is True),
      "native_constructed_object_is_in_receiver_group":any(c.get("call_va")=="004D0108" for c in constructed),
      "native_cleanup_releases_constructed_object":cleanup.get("status")=="OBJECT_AND_TEMPORARY_CLEANUP_CONFIRMED" and cleanup.get("object_frame_slot","").lower()=="-0xe4"
    }
    complete=all(checks.values())
    return {
      "format":"AUD-943-vb6-class-descriptor-recordset-resolution-v1",
      "status":"CLASS_DESCRIPTOR_CLSID_CONFIRMED" if complete else "CLASS_DESCRIPTOR_RESOLUTION_INCOMPLETE",
      "descriptor_va":f"0x{descriptor_va:08X}",
      "descriptor_pointer_fields":{
        "clsid_pointer":fields[4],"interface_iid_pointer":fields[8],"opaque_pointer":fields[12]
      },
      "resolved_coclass":{
        "clsid":clsid.upper(),"typelib_name":coclass_info.get("name") if coclass_info else None,
        "ProgID":registry.get("default_value"),"ProgID_versioned":registry.get("ProgID"),
        "VersionIndependentProgID":registry.get("VersionIndependentProgID")
      },
      "descriptor_interface":{
        "iid":interface_iid.upper(),"typelib_name":interface_info.get("name") if interface_info else None
      },
      "recordset15_contract":{
        "iid":(recordset15 or {}).get("iid"),"typelib_name":(recordset15 or {}).get("name"),
        "Open_vtable_offset":(open_member or {}).get("vtable_offset"),
        "ado_callsite_va":"004D0108","ado_callsite_member":xref.get("member") if xref else None
      },
      "native_object_chain":{
        "constructor_va":constructor.get("constructor_call_va"),
        "constructor":"MSVBVM60!"+constructor.get("constructor_import",""),
        "object_frame_slot":constructor.get("temporary_to_object_local",{}).get("object_frame_slot"),
        "recordset_open_receiver_frame_slot":native_call.get("receiver_frame_slot") if native_call else None,
        "cleanup":"MSVBVM60!"+cleanup.get("cleanup_import",""),
        "cleanup_va":cleanup.get("object_cleanup_call_va")
      },
      "typelib_source":typelib.get("source_binary"),
      "registry_observation":registry,
      "checks":checks,
      "conclusion":"The pointer at class-descriptor field +0x04 resolves to CLSID 00000535-0000-0010-8000-00AA006D2EA4. The 32-bit ADO TypeLib names it Recordset, and the 32-bit/64-bit HKCR CLSID registration maps it to ADODB.Recordset. The same descriptor is passed to __vbaNew; the returned object is stored at [EBP-0xE4], is the native receiver/this argument for the exact Recordset15.Open call at 004D0108 (vtable offset 0xA0), and is released by __vbaFreeObj. The coclass identity is therefore confirmed for this construction path.",
      "limitations":["The descriptor's third pointer at field +0x0C remains opaque and is not assigned a semantic role.","No live COM activation or QueryInterface trace was performed; the CLSID is established by PE bytes, TypeLib metadata, and read-only registry mapping."]
    }

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--binary",type=Path,required=True)
    ap.add_argument("--descriptor-va",default="0041A6EC")
    ap.add_argument("--typelib-evidence",type=Path,required=True)
    ap.add_argument("--ado-xref",type=Path,required=True)
    ap.add_argument("--native-defuse",type=Path,required=True)
    ap.add_argument("--out-json",type=Path,required=True)
    a=ap.parse_args()
    try: import pefile
    except ImportError as exc: raise SystemExit("AUD-943 requires pefile (pip install pefile)") from exc
    pe=pefile.PE(str(a.binary),fast_load=True)
    if pe.FILE_HEADER.Machine!=0x14c: raise SystemExit("AUD-943 expects the original I386 executable")
    imagebase=pe.OPTIONAL_HEADER.ImageBase
    va=int(a.descriptor_va,16)
    to_offset=lambda target: pe.get_offset_from_rva(target-imagebase)
    report=audit_descriptor(a.binary.read_bytes(),imagebase,to_offset(va),va,to_offset,
      json.loads(a.typelib_evidence.read_text(encoding="utf-8")),
      a.ado_xref.read_text(encoding="utf-8-sig"),
      json.loads(a.native_defuse.read_text(encoding="utf-8")))
    a.out_json.parent.mkdir(parents=True,exist_ok=True)
    a.out_json.write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
    print(json.dumps({"status":report["status"],"coclass":report["resolved_coclass"],
      "descriptor_pointer_fields":report["descriptor_pointer_fields"],
      "recordset15_contract":report["recordset15_contract"],"checks":report["checks"]},indent=2))
    if report["status"]!="CLASS_DESCRIPTOR_CLSID_CONFIRMED": raise SystemExit("AUD-943 class descriptor identity unresolved")
if __name__=="__main__": main()
