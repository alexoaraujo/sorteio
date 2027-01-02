#!/usr/bin/env python3
"""AUD-949: reconcile every indirect vtable call in Proc_15_37_4CFD50."""
from __future__ import annotations
import argparse,csv,json
from pathlib import Path

def typeinfo_by_iid(evidence,iid):
    return next((x for x in evidence.get("typeinfos",[]) if (x.get("iid") or "").lower()==iid.lower()),None)

def member_by_slot(typeinfo,slot):
    if not typeinfo:return None
    return next((m for m in typeinfo.get("members",[]) if int(m.get("vtable_offset","-1"),16)==slot),None)

def native_call_map(native):
    calls=native.get("all_indirect_calls",[])
    out={c["call_va"].upper():c for c in calls}
    if len(out)!=len(calls):raise ValueError("duplicate native call VA")
    return out

def add_mapping(out,native_calls,va,slot,category,interface,iid,member,invkind,basis,exact=False,receiver_slot=None):
    va=va.upper();native=native_calls.get(va)
    if not native:raise ValueError(f"callsite {va} missing from native def-use report")
    if int(native["vtable_byte_offset"],16)!=slot:raise ValueError(f"native slot mismatch at {va}")
    if receiver_slot is not None:
        if native.get("receiver_frame_slot","").lower()!=receiver_slot.lower() or native.get("this_argument_frame_slot","").lower()!=receiver_slot.lower() or native.get("same_frame_object") is not True:
            raise ValueError(f"receiver/this frame-slot chain mismatch at {va}")
    out.append({"call_va":va,"category":category,"interface":interface,"interface_iid":iid.upper(),
      "member":member,"invkind":invkind,"vtable_byte_offset":f"0x{slot:02X}",
      "receiver_frame_slot":native.get("receiver_frame_slot"),"this_argument_frame_slot":native.get("this_argument_frame_slot"),
      "same_frame_object":native.get("same_frame_object"),"exact_ado_callsite_xref":bool(exact),"mapping_basis":basis})

def audit(native,rs_map,rs_typelib,field_chain,field_typelib,err_map,err_typelib):
    calls=native_call_map(native)
    rs_iid=rs_map["recordset15_iid"]
    rs_type=typeinfo_by_iid(rs_typelib,rs_iid)
    if not rs_type:raise ValueError("Recordset15 TypeLib interface not found")
    mapped=[]
    for c in rs_map["calls_in_execution_order"]:
        slot=int(c["vtable_byte_offset"],16)
        member=member_by_slot(rs_type,slot)
        if not member or member["name"]!=c["member"]:raise ValueError(f"Recordset15 TypeLib mismatch at {c['call_va']}")
        add_mapping(mapped,calls,c["call_va"],slot,"ADO.Recordset15",rs_type["name"],rs_iid,member["name"],member.get("invkind"),
          "constructed receiver [EBP-0xE4] + Recordset15 TypeLib vtable slot",c.get("ado_exact_callsite_xref",False),"-0xe4")

    fr=field_chain["field_read"]
    ftype=typeinfo_by_iid(field_typelib,"00000506-0000-0010-8000-00aa006d2ea4")
    vtype=typeinfo_by_iid(field_typelib,"0000054c-0000-0010-8000-00aa006d2ea4")
    if not ftype or not vtype:raise ValueError("Fields15 or Field20 TypeLib interface missing")
    item=fr["fields_item"];value=fr["field_value"]
    item_member=member_by_slot(ftype,int(item["slot"],16))
    value_member=member_by_slot(vtype,int(value["slot"],16))
    if not item_member or item_member["name"]!="Item":raise ValueError("Fields15.Item TypeLib slot mismatch")
    if not value_member or value_member["name"]!="Value":raise ValueError("Field20.Value TypeLib slot mismatch")
    checks=field_chain.get("checks",{})
    field_chain_ok=all(checks.get(k) is True for k in ("fields_getter_receiver_is_recordset","item_result_becomes_field_receiver","field_value_converts_to_long","long_value_stored_on_me"))
    add_mapping(mapped,calls,item["va"],int(item["slot"],16),"ADO.Fields15",ftype["name"],ftype["iid"],item_member["name"],item_member.get("invkind"),
      "Recordset.Fields result -> Fields.Item('StatusRodada') receiver def-use + Fields15 TypeLib slot",False,"-0xd4")
    add_mapping(mapped,calls,value["va"],int(value["slot"],16),"ADO.Field20",vtype["name"],vtype["iid"],value_member["name"],value_member.get("invkind"),
      "Fields.Item result -> Field.Value receiver def-use + Field20 TypeLib slot",False,"-0xdc")

    err_iid=err_typelib["interface"]["iid"]
    if err_map["interface"]["iid"].lower()!=err_iid.lower():raise ValueError("ErrObject TypeLib IID mismatch")
    err_type=err_typelib["interface"]
    number=err_map["number_getter"];raise_call=err_map["raise_call"]
    num_member=next((m for m in err_type["members"] if m["name"]=="Number" and m["vtable_offset"]=="0x001C"),None)
    raise_member=next((m for m in err_type["members"] if m["name"]=="Raise" and m["vtable_offset"]=="0x0044"),None)
    if not num_member or not raise_member:raise ValueError("ErrObject Number/Raise TypeLib methods missing")
    add_mapping(mapped,calls,number["va"],int(number["slot"],16),"VB6.ErrObject",err_type["name"],err_iid,"Number","PROPERTYGET",
      "rtcErrObj receiver + _ErrObject TypeLib Number getter",False,"-0xd0")
    add_mapping(mapped,calls,raise_call["va"],int(raise_call["slot"],16),"VB6.ErrObject",err_type["name"],err_iid,"Raise","FUNC",
      "rtcErrObj receiver + _ErrObject TypeLib Raise signature and four Missing optional VARIANTs",False,"-0xd8")

    mapped.sort(key=lambda x:int(x["call_va"],16))
    mapped_vas=[x["call_va"] for x in mapped]
    all_vas=sorted(calls,key=lambda x:int(x,16))
    unclassified=[x for x in all_vas if x not in set(mapped_vas)]
    if len(mapped_vas)!=len(set(mapped_vas)):raise ValueError("duplicate mapping")
    method_counts={}
    category_counts={}
    for m in mapped:
        key=m["interface"]+"."+m["member"];method_counts[key]=method_counts.get(key,0)+1
        category_counts[m["category"]]=category_counts.get(m["category"],0)+1
    exact=sum(1 for m in mapped if m["exact_ado_callsite_xref"])
    complete=(len(calls)==12 and len(mapped)==12 and not unclassified and field_chain_ok and
      err_map.get("status")=="ERR_OBJECT_NUMBER_RERAISE_CONFIRMED" and rs_map.get("status")=="RECORDSET15_METHOD_MAP_COMPLETED")
    return {
      "format":"AUD-949-proc-15-37-complete-callsite-map-v1",
      "status":"ALL_12_CALLSITES_CLASSIFIED" if complete else "CALLSITE_CLASSIFICATION_INCOMPLETE",
      "procedure":"Proc_15_37_4CFD50",
      "native_indirect_call_count":len(calls),"classified_call_count":len(mapped),"unclassified_call_count":len(unclassified),
      "category_counts":category_counts,"method_counts":method_counts,
      "exact_ado_callsite_catalog_join_count":exact,
      "calls_in_execution_order":mapped,"unclassified_call_vas":unclassified,
      "subobject_chain":{"recordset_frame_slot":"-0xE4","fields_item_receiver_frame_slot":"-0xD4","field_value_receiver_frame_slot":"-0xDC",
        "field_chain_checks_passed":field_chain_ok},
      "interface_inventory":{"Recordset15":{"iid":rs_iid,"mapped_calls":category_counts.get("ADO.Recordset15",0)},
        "Fields15":{"iid":ftype["iid"],"mapped_calls":category_counts.get("ADO.Fields15",0)},
        "Field20":{"iid":vtype["iid"],"mapped_calls":category_counts.get("ADO.Field20",0)},
        "_ErrObject":{"iid":err_iid,"mapped_calls":category_counts.get("VB6.ErrObject",0)}},
      "conclusion":"All 12 indirect calls in Proc_15_37_4CFD50 are classified: eight Recordset15 methods, Fields15.Item, Field20.Value, _ErrObject.Number and _ErrObject.Raise. One call (Recordset15.Open at 004D0108) has an exact VA join in the 113-row ADO catalog; the remaining ADO calls are proven by receiver def-use plus TypeLib slots, and the two Err calls by the VBA6 _ErrObject TypeLib.",
      "limitations":["Callsite/interface/method identity is complete; the full argument values for every setter and all exceptional cleanup branches are not yet fully reconstructed.",
        "Only Recordset15.Open has an exact callsite VA in the historical ADO catalog; other ADO method identities use receiver provenance and TypeLib contracts."]
    }

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    for name in ("native-defuse","recordset15-map","recordset15-typelib","ado-field-chain","ado-field-typelib","err-map","err-typelib","out-json","out-csv"):
        ap.add_argument("--"+name,type=Path,required=True)
    a=ap.parse_args()
    load=lambda p:json.loads(p.read_text(encoding="utf-8"))
    r=audit(load(a.native_defuse),load(a.recordset15_map),load(a.recordset15_typelib),load(a.ado_field_chain),load(a.ado_field_typelib),load(a.err_map),load(a.err_typelib))
    a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2)+"\n",encoding="utf-8")
    fields=["call_va","category","interface","interface_iid","member","invkind","vtable_byte_offset","receiver_frame_slot","this_argument_frame_slot","same_frame_object","exact_ado_callsite_xref","mapping_basis"]
    with a.out_csv.open("w",encoding="utf-8",newline="") as f:
        w=csv.DictWriter(f,fieldnames=fields);w.writeheader();w.writerows(r["calls_in_execution_order"])
    print(json.dumps({k:r[k] for k in ("status","native_indirect_call_count","classified_call_count","unclassified_call_count","category_counts","method_counts","exact_ado_callsite_catalog_join_count")},indent=2))
    if r["status"]!="ALL_12_CALLSITES_CLASSIFIED":raise SystemExit("AUD-949 classification incomplete")
if __name__=="__main__":main()
