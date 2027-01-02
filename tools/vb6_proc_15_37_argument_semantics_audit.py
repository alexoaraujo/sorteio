#!/usr/bin/env python3
"""AUD-950: validate ADO enum constants against Proc_15_37 native argument values."""
from __future__ import annotations
import argparse,csv,json
from pathlib import Path

def enum_constant(evidence,enum_name,const_name):
    ti=next((x for x in evidence["enum_typeinfos"] if x["name"]==enum_name),None)
    if not ti:raise ValueError(f"TypeLib enum {enum_name} missing")
    return next((x for x in ti["constants"] if x["name"]==const_name),None)

def audit(ado,caller,err,callmap,enums):
    cfg=ado["recordset"]["configuration"]
    checks={
      "ado_chain_confirmed":ado.get("status")=="ADO_QUERY_AND_FIELD_CHAIN_CONFIRMED",
      "caller_abi_confirmed":caller.get("status")=="CALLER_ABI_AND_ROUND_STATUS_SEMANTICS_CONFIRMED",
      "err_reraise_confirmed":err.get("status")=="ERR_OBJECT_NUMBER_RERAISE_CONFIRMED",
      "all_12_callsites_classified":callmap.get("status")=="ALL_12_CALLSITES_CLASSIFIED" and callmap.get("classified_call_count")==12,
      "cursorlocation_matches_aduseclient":cfg["CursorLocation"]["value"]==enum_constant(enums,"CursorLocationEnum","adUseClient")["value"]==3,
      "cursortype_matches_adopenkeyset":cfg["CursorType"]["value"]==enum_constant(enums,"CursorTypeEnum","adOpenKeyset")["value"]==1,
      "locktype_matches_adlockbatchoptimistic":cfg["LockType"]["value"]==enum_constant(enums,"LockTypeEnum","adLockBatchOptimistic")["value"]==4,
      "open_cursor_unspecified_matches_typelib":cfg["Open"]["CursorType"]==enum_constant(enums,"CursorTypeEnum","adOpenUnspecified")["value"]==-1,
      "open_lock_unspecified_matches_typelib":cfg["Open"]["LockType"]==enum_constant(enums,"LockTypeEnum","adLockUnspecified")["value"]==-1,
      "open_command_unspecified_matches_typelib":cfg["Open"]["Options"]==enum_constant(enums,"CommandTypeEnum","adCmdUnspecified")["value"]==-1,
      "activeconnection_is_global_adodb_connection":"0x004DC0A8" in ado["connection"]["global_slot"],
      "activeconnection_reset_is_null_dispatch":ado["recordset_disconnect"]["variant_type"]=="VT_DISPATCH (9)" and ado["recordset_disconnect"]["pdispVal"]==0,
      "source_query_uses_id_rodada":ado["query_source"]["argument"]=="arg_C formatted by __vbaStrI4" and caller["parameters"][0]["name"]=="ID_Rodada",
      "field_item_is_statusrodada":ado["field_read"]["fields_item"]["index"]=="StatusRodada",
      "field_value_stored_at_status_offset":ado["field_read"]["conversion"]["destination"]=="Me+0x7C" and caller["form_members"][1]["offset"]=="0x7C",
      "status_gate_accepts_10_and_11":caller["status_gate"]["accepted_values"]==[10,11],
      "return_is_variant_vt_bool":caller["return_abi"]["vartype_name"]=="VT_BOOL",
      "err_raise_reuses_err_number":err["raise_call"]["arguments"]["Number"]==err["number_getter"]["out_local"]
    }
    use_client_batch=enum_constant(enums,"CursorLocationEnum","adUseClientBatch")
    use_client=enum_constant(enums,"CursorLocationEnum","adUseClient")
    argument_map=[
      {"call_va":"004CFE7B","member":"Recordset15.ActiveConnection put","arguments":"global ADODB.Connection at 0x004DC0A8","interpretation":"lazy-created connection object; original global variable identifier not recovered"},
      {"call_va":"004CFED4","member":"Recordset15.CursorLocation put","arguments":"I4 value 3","interpretation":"adUseClient=3; adUseClientBatch also equals 3 but is VARFLAG_FRESTRICTED"},
      {"call_va":"004CFF33","member":"Recordset15.CursorType put","arguments":"I4 value 1","interpretation":"adOpenKeyset=1"},
      {"call_va":"004CFF8C","member":"Recordset15.LockType put","arguments":"I4 value 4","interpretation":"adLockBatchOptimistic=4"},
      {"call_va":"004D0012","member":"Recordset15.Source put","arguments":ado["query_source"]["bstr"]+" + CStr(ID_Rodada)","interpretation":"BSTR query assembled by __vbaStrCat and __vbaStrI4"},
      {"call_va":"004D0108","member":"Recordset15.Open","arguments":"Source=Missing; ActiveConnection=Missing; CursorType=-1; LockType=-1; Options=-1","interpretation":"-1 maps to adOpenUnspecified, adLockUnspecified and adCmdUnspecified"},
      {"call_va":"004D0196","member":"Recordset15.ActiveConnection put","arguments":"Nothing (VT_DISPATCH, null pdispVal)","interpretation":"detach client-side Recordset after Open"},
      {"call_va":"004D01FA","member":"Recordset15.Fields get","arguments":"no explicit arguments","interpretation":"returns Fields collection"},
      {"call_va":"004D029A","member":"Fields15.Item get","arguments":"BSTR StatusRodada","interpretation":"returns the Field object"},
      {"call_va":"004D02F7","member":"Field20.Value get","arguments":"no explicit arguments","interpretation":"returns VARIANT; __vbaI4Var converts to Long"},
      {"call_va":"004D059B","member":"_ErrObject.Number get","arguments":"out I4* at [EBP-0xCC]","interpretation":"current VB6 Err number"},
      {"call_va":"004D0605","member":"_ErrObject.Raise","arguments":"Number=[EBP-0xCC]; Source/Description/HelpFile/HelpContext=Missing","interpretation":"re-raises the same numeric error"}
    ]
    complete=all(checks.values()) and len(argument_map)==12 and use_client_batch["flags"]==64
    return {
      "format":"AUD-950-proc-15-37-ado-enum-argument-map-v1",
      "status":"ALL_12_ARGUMENT_FORMS_RECONCILED" if complete else "ARGUMENT_OR_ENUM_RECONCILIATION_INCOMPLETE",
      "procedure":"Proc_15_37_4CFD50",
      "ado_typelib":{"name":enums["typelib"]["name"],"guid":enums["typelib"]["guid"],"version":f'{enums["typelib"]["major"]}.{enums["typelib"]["minor"]}',"binary_sha256":enums["source_binary"]["sha256"]},
      "enum_validation":{
        "CursorLocation":{"native_value":cfg["CursorLocation"]["value"],"public_constant":"adUseClient","constant_value":use_client["value"],"restricted_alias":{"name":use_client_batch["name"],"value":use_client_batch["value"],"flags":use_client_batch["flags"]},"caveat":"The native value 3 alone cannot distinguish adUseClient from restricted adUseClientBatch; adUseClient is the visible canonical constant."},
        "CursorType":{"native_value":cfg["CursorType"]["value"],"constant":"adOpenKeyset","constant_value":enum_constant(enums,"CursorTypeEnum","adOpenKeyset")["value"]},
        "LockType":{"native_value":cfg["LockType"]["value"],"constant":"adLockBatchOptimistic","constant_value":enum_constant(enums,"LockTypeEnum","adLockBatchOptimistic")["value"]},
        "Open":{"CursorType":{"native_value":cfg["Open"]["CursorType"],"constant":"adOpenUnspecified"},"LockType":{"native_value":cfg["Open"]["LockType"],"constant":"adLockUnspecified"},"Options":{"native_value":cfg["Open"]["Options"],"constant":"adCmdUnspecified"}}
      },
      "argument_map":argument_map,
      "function_semantics":{"signature":caller["signature_assessment"]["corrected_declaration"],"id_member":"ID_Rodada at Me+0x70","status_member":"StatusRodada at Me+0x7C","accepted_status_values":[10,11],"invalid_status_return":False,"return_vartype":"VT_BOOL"},
      "error_semantics":{"number_getter_va":"004D059B","raise_va":"004D0605","same_numeric_error_reused":True,"optional_raise_arguments":"Source, Description, HelpFile and HelpContext are Missing."},
      "checks":checks,
      "limitations":["The native integer 3 cannot distinguish the public adUseClient constant from the restricted adUseClientBatch alias; the former is the canonical visible VB6 constant.","The native Open arguments prove the three -1 enum sentinels and two Missing VARIANTs, but not whether the original VB6 source wrote explicit sentinel names or relied on optional-argument defaults.","The original identifier of the global Connection variable and its connection string/open lifecycle are not recovered by this routine-level audit.","The argument forms are classified for all 12 calls; not every downstream error cleanup branch is reconstructed."]
    }

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    for n in ("ado-chain","caller-abi","err-map","callsite-map","enum-evidence","out-json","out-csv","out-bas"):
        ap.add_argument("--"+n,type=Path,required=True)
    a=ap.parse_args();load=lambda p:json.loads(p.read_text(encoding="utf-8"))
    r=audit(load(a.ado_chain),load(a.caller_abi),load(a.err_map),load(a.callsite_map),load(a.enum_evidence))
    a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2)+"\n",encoding="utf-8")
    with a.out_csv.open("w",encoding="utf-8",newline="") as f:
        w=csv.DictWriter(f,fieldnames=["call_va","member","arguments","interpretation"]);w.writeheader();w.writerows(r["argument_map"])
    bas="""' AUD-950 semantic reconstruction overlay; not recovered literal VB6 source.
' The global connection identifier and exact optional-argument source spelling remain unknown.
Public Function Proc_15_37_4CFD50(ByRef ID_Rodada As Long) As Variant
    Dim rs As ADODB.Recordset
    Dim fld As ADODB.Field
    Dim errNumber As Long

    ' Placeholder for the global ADODB.Connection stored at native slot 004DC0A8.
    If g_Connection Is Nothing Then Set g_Connection = New ADODB.Connection

    Set rs = New ADODB.Recordset
    Set rs.ActiveConnection = g_Connection
    rs.CursorLocation = adUseClient
    rs.CursorType = adOpenKeyset
    rs.LockType = adLockBatchOptimistic
    rs.Source = "Select StatusRodada From Rodadas Where ID_Rodada = " & CStr(ID_Rodada)

    ' Native Open args: Source/ActiveConnection Missing; enum args are -1.
    ' This is the semantic equivalent; exact original source syntax is not proven.
    rs.Open , , adOpenUnspecified, adLockUnspecified, adCmdUnspecified
    Set rs.ActiveConnection = Nothing

    Set fld = rs.Fields.Item("StatusRodada")
    Me.StatusRodada = CLng(fld.Value)

    If Me.StatusRodada < 10 Or Me.StatusRodada > 11 Then
        Beep
        Beep
        MsgBox "Rodada não Iniciada ou Terminada !!!", vbInformation, "INFORMAR BOLA SORTEADA"
        Proc_15_37_4CFD50 = False
    Else
        Proc_15_37_4CFD50 = True
    End If

    ' Native error propagation: errNumber = Err.Number; Err.Raise errNumber, , , , .
    ' The exact handler label and cleanup order are not reconstructed here.
End Function
"""
    a.out_bas.write_text(bas,encoding="utf-8")
    print(json.dumps({"status":r["status"],"enum_validation":r["enum_validation"],"argument_count":len(r["argument_map"]),"checks":r["checks"]},indent=2))
    if r["status"]!="ALL_12_ARGUMENT_FORMS_RECONCILED":raise SystemExit("AUD-950 argument/enum reconciliation incomplete")
if __name__=="__main__":main()
