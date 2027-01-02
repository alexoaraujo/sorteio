#!/usr/bin/env python3
"""AUD-945: reconstruct the ADO Connection -> Recordset -> Fields -> Field.Value data path."""
from __future__ import annotations
import argparse,csv,hashlib,json,re,struct,uuid
from pathlib import Path

LINE=re.compile(r"^\s*([0-9a-fA-F]{8}):\s+(?:(?:[0-9a-fA-F]{2}\s+)+)([A-Za-z][\w.]*)\s*(.*)$")
CALL_SLOT=re.compile(r"^call\s+dword ptr\s+\[(?:e(?:ax|bx|cx|dx|si|di))\s*\+\s*(0x[0-9a-f]+)\]$",re.I)

def parse_asm(text:str)->dict:
    out={}
    for line in text.splitlines():
        m=LINE.match(line)
        if m: out[m.group(1).upper()]={"mnemonic":m.group(2).lower(),"operands":m.group(3).strip().lower(),"raw":line.strip()}
    return out

def has(rows,va,fragment):
    row=rows.get(va.upper())
    return bool(row and fragment.lower() in (row["mnemonic"]+" "+row["operands"]))

def slot_at(rows,va):
    row=rows.get(va.upper())
    if not row:return None
    m=CALL_SLOT.match(row["mnemonic"]+" "+row["operands"])
    return int(m.group(1),16) if m else None

def has_push_before(rows,va,value,lookback=7):
    addresses=sorted(int(k,16) for k in rows if int(k,16)<int(va,16))[-lookback:]
    target=int(value,16) if isinstance(value,str) and value.lower().startswith("0x") else int(value)
    for addr in reversed(addresses):
        row=rows[f"{addr:08X}"]
        if row["mnemonic"]=="push":
            op=row["operands"].strip()
            try: pushed=int(op,16) if op.lower().startswith("0x") else int(op,10)
            except ValueError: continue
            if pushed==target:return True
    return False

def member_by_slot(evidence,typeinfo_name,slot):
    t=next((x for x in evidence.get("typeinfos",[]) if x.get("name")==typeinfo_name),None)
    if not t:return None
    return next((m for m in t.get("members",[]) if int(m.get("vtable_offset","0"),16)==slot),None)

def audit(asm_text:str,evidence:dict,recordset_method_map:dict,binary_facts:dict)->dict:
    rows=parse_asm(asm_text)
    conn_desc=binary_facts["connection_descriptor"]
    rs_desc=binary_facts["recordset_descriptor"]
    conn_registry=next(x for x in evidence["registry_observations"] if x["clsid"].lower()==conn_desc["clsid"].lower())
    rs_registry=next(x for x in evidence["registry_observations"] if x["clsid"].lower()==rs_desc["clsid"].lower())
    rs_fields=member_by_slot(evidence,"Recordset15_Deprecated",0x54)
    fields_item=member_by_slot(evidence,"Fields15_Deprecated",0x28)
    field_value=member_by_slot(evidence,"Field20_Deprecated",0x34)
    checks={
      "connection_descriptor_clsid_is_adodb_connection":conn_desc["clsid"].lower()=="00000514-0000-0010-8000-00aa006d2ea4",
      "connection_descriptor_iid_is_connection_interface":conn_desc["interface_iid"].lower()=="00000550-0000-0010-8000-00aa006d2ea4",
      "connection_registry_maps_to_adodb_connection":conn_registry["default_value"]=="ADODB.Connection",
      "global_connection_slot_is_zero_initialized_data":binary_facts["global_connection"]["initial_dword"]==0 and binary_facts["global_connection"]["section"]==".data",
      "connection_is_lazily_constructed":has(rows,"004CFDF6","cmp dword ptr [0x4dc0a8], 0") and has(rows,"004CFDFF","push 0x4dc0a8") and has(rows,"004CFE04","push 0x419654") and has(rows,"004CFE09","call dword ptr [0x40129c]"),
      "new2_import_resolves_to_vb_runtime":evidence["iat_imports"].get("0x0040129C")=="__vbaNew2",
      "first_activeconnection_uses_global_dispatch":has(rows,"004CFE0F","0x4dc0a8") and has(rows,"004CFE25","[ebp - 0x100]") and has(rows,"004CFE2B","[ecx]") and has(rows,"004CFE2D","[ebp - 0x90], edx") and has(rows,"004CFE33","[ebp - 0x98], 9") and slot_at(rows,"004CFE7B")==0x2c,
      "cursorlocation_is_aduseclient":slot_at(rows,"004CFED4")==0xf0 and has_push_before(rows,"004CFED4",3),
      "cursortype_is_adopenkeyset":slot_at(rows,"004CFF33")==0x4c and has_push_before(rows,"004CFF33",1),
      "locktype_is_adlockbatchoptimistic":slot_at(rows,"004CFF8C")==0x5c and has_push_before(rows,"004CFF8C",4),
      "source_query_uses_stri4_and_strcat":has(rows,"004CFFDF","call dword ptr [0x401024]") and has(rows,"004CFFF1","call dword ptr [0x401084]") and has(rows,"004CFFFC","call dword ptr [0x401358]") and slot_at(rows,"004D0012")==0x70,
      "source_query_literal_is_exact":binary_facts["sql_prefix"]=="Select StatusRodada From Rodadas Where ID_Rodada = ",
      "open_uses_missing_optional_variants":has(rows,"004D006D","0x80020004") and has(rows,"004D0077","0xa") and has(rows,"004D0081","0x80020004") and has(rows,"004D008B","0xa"),
      "open_uses_unspecified_enum_arguments":has(rows,"004D0095","push -1") and has(rows,"004D0097","push -1") and has(rows,"004D0099","push -1") and slot_at(rows,"004D0108")==0xa0,
      "activeconnection_is_reset_to_nothing":has(rows,"004D0156","[ebp - 0x50], 0") and has(rows,"004D015D","[ebp - 0x58], 9") and slot_at(rows,"004D0196")==0x2c,
      "recordset_fields_getter_is_typed":bool(rs_fields and rs_fields["name"]=="Fields" and rs_fields["invkind"]=="PROPERTYGET"),
      "fields_item_is_typed":bool(fields_item and fields_item["name"]=="Item" and fields_item["invkind"]=="PROPERTYGET"),
      "field_value_getter_is_typed":bool(field_value and field_value["name"]=="Value" and field_value["invkind"]=="PROPERTYGET"),
      "fields_getter_receiver_is_recordset":slot_at(rows,"004D01FA")==0x54 and has(rows,"004D023E","[ebp - 0xd4], eax"),
      "item_argument_is_statusrodada_bstr":has(rows,"004D0244","0x41da18") and has(rows,"004D024E","[ebp - 0x98], 8") and slot_at(rows,"004D029A")==0x28 and binary_facts["field_name"]=="StatusRodada",
      "item_result_becomes_field_receiver":has(rows,"004D02DE","[ebp - 0xdc], ecx") and slot_at(rows,"004D02F7")==0x34,
      "field_value_converts_to_long":has(rows,"004D033C","call dword ptr [0x4012e8]") and evidence["iat_imports"].get("0x004012E8")=="__vbaI4Var",
      "long_value_stored_on_me":has(rows,"004D0345","[ecx + 0x7c], eax"),
      "stored_status_is_compared_to_10_and_11":has(rows,"004D036E","[ecx + 0x7c], 0xa") and has(rows,"004D0377","[edx + 0x7c], 0xb"),
      "recordset_class_is_adodb_recordset":rs_desc["clsid"].lower()=="00000535-0000-0010-8000-00aa006d2ea4" and rs_registry["default_value"]=="ADODB.Recordset",
      "recordset_method_map_is_complete":recordset_method_map.get("status")=="RECORDSET15_METHOD_MAP_COMPLETED" and recordset_method_map.get("mapped_call_count")==8
    }
    complete=all(checks.values())
    return {
      "format":"AUD-945-ado-connection-recordset-fields-v1",
      "status":"ADO_QUERY_AND_FIELD_CHAIN_CONFIRMED" if complete else "ADO_QUERY_AND_FIELD_CHAIN_INCOMPLETE",
      "procedure":"Proc_15_37_4CFD50",
      "connection":{"clsid":conn_desc["clsid"].upper(),"progid":conn_registry["default_value"],"global_slot":"0x004DC0A8","initially_null":binary_facts["global_connection"]["initial_dword"]==0,"lazy_constructor":"MSVBVM60!__vbaNew2","class_descriptor":"0x00419654","activeconnection_first_assignment_va":"004CFE7B"},
      "recordset":{"clsid":rs_desc["clsid"].upper(),"progid":rs_registry["default_value"],"class_descriptor":"0x0041A6EC","object_frame_slot":"-0xE4","configuration":{
        "ActiveConnection":"global ADODB.Connection at 0x004DC0A8",
        "CursorLocation":{"value":3,"constant":"adUseClient"},"CursorType":{"value":1,"constant":"adOpenKeyset"},"LockType":{"value":4,"constant":"adLockBatchOptimistic"},
        "Source":binary_facts["sql_prefix"]+"CStr(arg_C)",
        "Open":{"Source":"Missing (VT_ERROR/DISP_E_PARAMNOTFOUND)","ActiveConnection":"Missing (VT_ERROR/DISP_E_PARAMNOTFOUND)","CursorType":-1,"LockType":-1,"Options":-1},
        "after_open_ActiveConnection":"Nothing (VT_DISPATCH with null pdispVal)"
      }},
      "field_read":{"recordset_fields":{"va":"004D01FA","slot":"0x54","member":rs_fields["name"] if rs_fields else None},
        "fields_item":{"va":"004D029A","slot":"0x28","member":fields_item["name"] if fields_item else None,"index":binary_facts["field_name"]},
        "field_value":{"va":"004D02F7","slot":"0x34","member":field_value["name"] if field_value else None},
        "conversion":{"va":"004D033C","helper":"MSVBVM60!__vbaI4Var","destination":"Me+0x7C"},
        "subsequent_comparisons":[{"va":"004D036E","value":10},{"va":"004D0377","value":11}]},
      "query_source":{"bstr":binary_facts["sql_prefix"],"argument":"arg_C formatted by __vbaStrI4","concatenation_helper":"__vbaStrCat"},
      "recordset_disconnect":{"variant_type":"VT_DISPATCH (9)","pdispVal":0,"call_va":"004D0196","interpretation":"ActiveConnection = Nothing; client-side Recordset is detached after Open."},
      "recordset_method_map":recordset_method_map.get("method_counts",{}),"checks":checks,
      "status_value_destination":"Me+0x7C (member name unresolved)",
      "limitations":["The semantic member name at Me+0x7C is not recovered; only its native object offset and use in comparisons are established.","arg_C is formatted as a 32-bit integer in the SQL predicate; its caller-level symbolic name is not yet proven.","The two remaining indirect calls at 004D059B and 004D0605 operate on Err-derived receivers and are outside this ADO data path."],
      "conclusion":"Proc_15_37_4CFD50 lazily creates/reuses a global ADODB.Connection, creates an ADODB.Recordset, assigns the connection, configures a client-side keyset/batch-optimistic cursor, builds a StatusRodada query using arg_C, opens with optional arguments omitted, then sets ActiveConnection to Nothing. It reads Fields.Item('StatusRodada').Value, converts the VARIANT to a Long, stores it at Me+0x7C, and compares that status slot with 10 and 11."
    }

def read_binary_facts(binary:Path)->dict:
    try: import pefile
    except ImportError as exc: raise RuntimeError("AUD-945 requires pefile") from exc
    raw=binary.read_bytes(); pe=pefile.PE(data=raw,fast_load=True); base=pe.OPTIONAL_HEADER.ImageBase
    to_offset=lambda va:pe.get_offset_from_rva(va-base)
    def u32(va): return struct.unpack_from("<I",raw,to_offset(va))[0]
    def guid(ptr): return str(uuid.UUID(bytes_le=raw[to_offset(ptr):to_offset(ptr)+16]))
    def descriptor(va):
        p4,p8,pC=(u32(va+4),u32(va+8),u32(va+12))
        n=struct.unpack_from("<I",raw,to_offset(pC))[0]
        metadata=raw[to_offset(pC)+4:to_offset(pC)+4+n].decode("utf-16le",errors="replace") if n<4096 else None
        return {"clsid":guid(p4),"interface_iid":guid(p8),"pointer_0c":f"0x{pC:08X}","metadata_bstr":metadata}
    global_slot=0x004DC0A8; sec=pe.get_section_by_rva(global_slot-base)
    section=sec.Name.rstrip(b"\0").decode(errors="replace") if sec else None
    def bstr(data_va):
        n=struct.unpack_from("<I",raw,to_offset(data_va-4))[0]
        return raw[to_offset(data_va):to_offset(data_va)+n].decode("utf-16le",errors="replace"),n
    sql,n1=bstr(0x00421D98); field,n2=bstr(0x0041DA18)
    return {"binary_sha256":hashlib.sha256(raw).hexdigest(),"connection_descriptor":descriptor(0x00419654),
      "recordset_descriptor":descriptor(0x0041A6EC),"global_connection":{"initial_dword":u32(global_slot),"section":section},
      "sql_prefix":sql,"sql_prefix_byte_length":n1,"field_name":field,"field_name_byte_length":n2,"imagebase":f"0x{base:08X}"}

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--binary",type=Path,required=True);ap.add_argument("--native-asm",type=Path,required=True)
    ap.add_argument("--typelib-evidence",type=Path,required=True);ap.add_argument("--recordset-method-map",type=Path,required=True)
    ap.add_argument("--out-json",type=Path,required=True);ap.add_argument("--out-csv",type=Path,required=True)
    a=ap.parse_args()
    evidence=json.loads(a.typelib_evidence.read_text(encoding="utf-8"));methods=json.loads(a.recordset_method_map.read_text(encoding="utf-8"))
    facts=read_binary_facts(a.binary);report=audit(a.native_asm.read_text(encoding="utf-8"),evidence,methods,facts);report["binary_provenance"]=facts
    a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
    steps=[("Connection","004CFE09","__vbaNew2","global ADODB.Connection at 004DC0A8"),("Recordset.ActiveConnection","004CFE7B","PROPERTYPUT","global ADODB.Connection"),("Recordset.CursorLocation","004CFED4","PROPERTYPUT","3 = adUseClient"),("Recordset.CursorType","004CFF33","PROPERTYPUT","1 = adOpenKeyset"),("Recordset.LockType","004CFF8C","PROPERTYPUT","4 = adLockBatchOptimistic"),("Recordset.Source","004D0012","PROPERTYPUT","SELECT StatusRodada ... = CStr(arg_C)"),("Recordset.Open","004D0108","FUNC","all five optional arguments omitted"),("Recordset.ActiveConnection","004D0196","PROPERTYPUT","Nothing / VT_DISPATCH null"),("Recordset.Fields","004D01FA","PROPERTYGET","returns Fields collection"),("Fields.Item","004D029A","PROPERTYGET","BSTR index StatusRodada"),("Field.Value","004D02F7","PROPERTYGET","VARIANT result"),("CLng(Field.Value)","004D033C","__vbaI4Var","stores to Me+0x7C")]
    with a.out_csv.open("w",encoding="utf-8",newline="") as f:
        w=csv.writer(f);w.writerow(["step","call_va","member_kind","reconstructed_effect"]);w.writerows(steps)
    print(json.dumps({"status":report["status"],"connection":report["connection"],"recordset":report["recordset"],"field_read":report["field_read"],"checks":report["checks"]},indent=2))
    if report["status"]!="ADO_QUERY_AND_FIELD_CHAIN_CONFIRMED":raise SystemExit("AUD-945 ADO data path incomplete")
if __name__=="__main__":main()
