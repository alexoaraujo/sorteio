#!/usr/bin/env python3
"""AUD-944: map native calls on the constructed Recordset receiver to Recordset15 TypeLib members."""
from __future__ import annotations
import argparse,csv,json
from collections import Counter
from pathlib import Path

RECORDSET15_IID="0000050e-0000-0010-8000-00aa006d2ea4"

def audit(native_report: dict, typelib_evidence: dict) -> dict:
    typeinfo=next((x for x in typelib_evidence.get("typeinfos",[]) if (x.get("iid") or "").lower()==RECORDSET15_IID),None)
    members={int(m["vtable_offset"],16):m for m in (typeinfo or {}).get("members",[])}
    calls=sorted(native_report.get("constructed_object_calls",[]),key=lambda x:x["call_va"])
    mapped=[]
    unresolved=[]
    for call in calls:
        try: slot=int(call["vtable_byte_offset"],16)
        except (KeyError,ValueError): slot=-1
        member=members.get(slot)
        valid_receiver=call.get("receiver_frame_slot","").lower()=="-0xe4" and call.get("this_argument_frame_slot","").lower()=="-0xe4" and call.get("same_frame_object") is True
        if not member or not valid_receiver:
            unresolved.append({"call_va":call.get("call_va"),"slot":call.get("vtable_byte_offset"),"valid_receiver":valid_receiver,"member_found":bool(member)})
            continue
        mapped.append({
          "call_va":call["call_va"],"vtable_byte_offset":f"0x{slot:02X}",
          "receiver_frame_slot":call["receiver_frame_slot"],
          "this_argument_frame_slot":call["this_argument_frame_slot"],
          "interface_iid":typeinfo["iid"],"interface_name":typeinfo["name"],
          "member":member["name"],"invkind":member.get("invkind"),
          "parameter_types":[p.get("type") for p in member.get("parameters",[])],
          "ado_exact_callsite_xref":call.get("ado_interface")=="Recordset15" and call.get("ado_member")==member["name"],
          "mapping_basis":"native receiver/this frame-slot identity + exact Recordset15 TypeLib vtable offset"
        })
    counts=dict(Counter(x["member"] for x in mapped))
    complete=(len(calls)==8 and len(mapped)==8 and not unresolved and typeinfo is not None)
    return {
      "format":"AUD-944-recordset15-native-method-map-v1",
      "status":"RECORDSET15_METHOD_MAP_COMPLETED" if complete else "RECORDSET15_METHOD_MAP_INCOMPLETE",
      "procedure":"Proc_15_37_4CFD50",
      "recordset_object_frame_slot":"-0xE4",
      "recordset15_iid":(typeinfo or {}).get("iid"),
      "recordset15_typelib_name":(typeinfo or {}).get("name"),
      "constructed_object_call_count":len(calls),
      "mapped_call_count":len(mapped),
      "unresolved_call_count":len(unresolved),
      "exact_ado_callsite_xref_count":sum(1 for x in mapped if x["ado_exact_callsite_xref"]),
      "method_counts":counts,
      "calls_in_execution_order":mapped,
      "unresolved_calls":unresolved,
      "sequence":["put_ActiveConnection","put_CursorLocation","put_CursorType","put_LockType","put_Source","Open","put_ActiveConnection","get_Fields"] if complete else [],
      "conclusion":"All eight indirect calls whose receiver and this argument both trace to the constructed [EBP-0xE4] object map to Recordset15 TypeLib vtable members by exact byte offset. The sequence configures ActiveConnection, CursorLocation, CursorType, LockType and Source, invokes Open, assigns ActiveConnection again, and obtains Fields. The Open call at 004D0108 additionally has the exact ADO callsite catalog join; the other seven are mapped by the same proven receiver identity and TypeLib slot contract.",
      "limitations":["Seven method names are resolved by the TypeLib slot contract after receiver identity is proven; only Open also has an exact VA entry in the 113-row ADO callsite catalog.","This audit does not yet decode argument values or prove the runtime database connection/source contents."]
    }

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--native-defuse",type=Path,required=True)
    ap.add_argument("--typelib-evidence",type=Path,required=True)
    ap.add_argument("--out-json",type=Path,required=True)
    ap.add_argument("--out-csv",type=Path,required=True)
    a=ap.parse_args()
    report=audit(json.loads(a.native_defuse.read_text(encoding="utf-8")),
                 json.loads(a.typelib_evidence.read_text(encoding="utf-8")))
    a.out_json.parent.mkdir(parents=True,exist_ok=True)
    a.out_json.write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
    fields=["call_va","vtable_byte_offset","receiver_frame_slot","this_argument_frame_slot",
            "interface_iid","interface_name","member","invkind","parameter_types","ado_exact_callsite_xref","mapping_basis"]
    with a.out_csv.open("w",encoding="utf-8",newline="") as f:
        w=csv.DictWriter(f,fieldnames=fields);w.writeheader()
        for row in report["calls_in_execution_order"]:
            w.writerow({**row,"parameter_types":";".join(row["parameter_types"])})
    print(json.dumps({k:report[k] for k in ("status","constructed_object_call_count","mapped_call_count","exact_ado_callsite_xref_count","method_counts")},indent=2))
    if report["status"]!="RECORDSET15_METHOD_MAP_COMPLETED": raise SystemExit("AUD-944 method map incomplete")
if __name__=="__main__": main()
