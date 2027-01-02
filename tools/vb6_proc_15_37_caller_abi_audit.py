#!/usr/bin/env python3
"""AUD-946: recover Proc_15_37_4CFD50 caller ABI, member names and status gate."""
from __future__ import annotations
import argparse,csv,hashlib,json,struct
from pathlib import Path

def disassemble(binary:Path,start:int,end:int):
    import pefile
    from capstone import Cs,CS_ARCH_X86,CS_MODE_32
    raw=binary.read_bytes(); pe=pefile.PE(data=raw,fast_load=True); base=pe.OPTIONAL_HEADER.ImageBase
    off=pe.get_offset_from_rva(start-base); endoff=pe.get_offset_from_rva(end-base)
    md=Cs(CS_ARCH_X86,CS_MODE_32)
    rows={}
    for i in md.disasm(raw[off:endoff],start):
        rows[f"{i.address:08X}"]={"mnemonic":i.mnemonic.lower(),"operands":i.op_str.lower(),"raw":f"{i.address:08X}: {i.mnemonic} {i.op_str}"}
    return raw,pe,rows

def has(rows,va,fragment):
    r=rows.get(va.upper())
    return bool(r and fragment.lower() in (r["mnemonic"]+" "+r["operands"]))

def read_bstr(raw,pe,va):
    base=pe.OPTIONAL_HEADER.ImageBase
    off=pe.get_offset_from_rva(va-base)
    n=struct.unpack_from("<I",raw,pe.get_offset_from_rva(va-4-base))[0]
    return raw[off:off+n].decode("utf-16le",errors="replace"),n

def audit(caller:dict,target:dict,aud945:dict,strings:dict,binary_sha256:str)->dict:
    checks={
      "caller_reads_me_plus_70":has(caller,"004CDF14","[eax + 0x70]"),
      "caller_copies_id_to_byref_local":has(caller,"004CDF17","[ebp - 0xb4], ecx") and has(caller,"004CDF21","[ebp - 0xb4]"),
      "caller_passes_variant_result_buffer":has(caller,"004CDF1D","[ebp - 0x40]") and has(caller,"004CDF20","push edx"),
      "caller_calls_target_vtable_slot_7a4":has(caller,"004CDF31","call dword ptr [edx + 0x7a4]"),
      "target_initializes_boolean_true":has(target,"004CFDB4","[ebp - 0x28], 0xffff"),
      "target_stores_status_to_me_plus_7c":has(target,"004D0345","[ecx + 0x7c], eax"),
      "status_lower_bound_branch":has(target,"004D036E","[ecx + 0x7c], 0xa") and has(target,"004D0372","jl 0x4d0381"),
      "status_upper_bound_branch":has(target,"004D0377","[edx + 0x7c], 0xb") and has(target,"004D037B","jle 0x4d044d"),
      "invalid_status_sets_boolean_false":has(target,"004D0447","[ebp - 0x28], 0"),
      "two_beeps_on_invalid_status":has(target,"004D0388","call dword ptr [0x401270]") and has(target,"004D0395","call dword ptr [0x401270]"),
      "messagebox_uses_information_flag":has(target,"004D0416","push 0x40") and has(target,"004D041C","call dword ptr [0x4010f4]"),
      "message_text_matches_binary":strings.get("message")=="Rodada não Iniciada ou Terminada !!!",
      "message_title_matches_binary":strings.get("title")=="INFORMAR BOLA SORTEADA",
      "return_variant_uses_vt_bool":has(target,"004D046A","[ebp - 0x28]") and has(target,"004D0475","[ebp - 0x98], 0xb") and has(target,"004D0488","call dword ptr [0x401028]"),
      "return_variant_copied_to_caller":has(target,"004D0714","[ebp + 0x10]") and has(target,"004D072B","[eax + 0xc], edx"),
      "return_is_hresult_zero_and_ret_0c":has(target,"004D072E","xor eax, eax") and has(target,"004D0740","ret 0xc"),
      "aud945_ado_chain_is_confirmed":aud945.get("status")=="ADO_QUERY_AND_FIELD_CHAIN_CONFIRMED"
    }
    complete=all(checks.values())
    return {
      "format":"AUD-946-proc-15-37-caller-abi-state-map-v1",
      "status":"CALLER_ABI_AND_ROUND_STATUS_SEMANTICS_CONFIRMED" if complete else "CALLER_ABI_AND_ROUND_STATUS_SEMANTICS_INCOMPLETE",
      "procedure":"Proc_15_37_4CFD50",
      "caller":{"procedure":"Proc_15_36_4CDC20","call_va":"004CDF31","vtable_byte_offset":"0x7A4","receiver":"Me"},
      "signature_assessment":{"corrected_declaration":"Public Function Proc_15_37_4CFD50(ByRef ID_Rodada As Long) As Variant",
        "decompiler_listing_declaration":"Public Sub Proc_15_37_4CFD50",
        "reason":"Caller passes a VARIANT result buffer, the callee copies a 16-byte VARIANT to [EBP+0x10], sets VARTYPE VT_BOOL (11), returns HRESULT 0 and cleans the three ABI stack arguments."},
      "parameters":[{"name":"ID_Rodada","passing":"ByRef Long","caller_source":"Me+0x70","caller_copy_local":"[EBP-0xB4]","callee_argument":"[EBP+0x0C]","use":"SQL predicate Rodadas.ID_Rodada"}],
      "form_members":[{"name":"ID_Rodada","offset":"0x70","confidence":"confirmed_by_caller_load_and_SQL_predicate"},
        {"name":"StatusRodada","offset":"0x7C","confidence":"high_semantic_confidence","basis":"Field named StatusRodada is read from Recordset.Fields.Item and its Long value is stored to Me+0x7C."}],
      "status_gate":{"member":"Me.StatusRodada","accepted_values":[10,11],"invalid_condition":"StatusRodada < 10 OR StatusRodada > 11",
        "invalid_action":{"beep_count":2,"message":strings.get("message"),"title":strings.get("title"),"msgbox_flags":"0x40 (vbInformation)"},
        "return_default":True,"return_on_invalid_status":False},
      "return_abi":{"kind":"Variant return buffer","buffer_argument":"[EBP+0x10]","variant_size_bytes":16,"vartype":11,"vartype_name":"VT_BOOL","boolean_source":"local [EBP-0x28]","true_value":-1,"false_value":0,"hresult_eax":0,"callee_cleanup_bytes":12},
      "ado_chain":aud945.get("conclusion"),
      "checks":checks,
      "limitations":["The function's boolean return is proven at the ABI/type level; the caller immediately releases the result, and its downstream use is not required to identify the side effects.","Error-handler branches involving Err receivers at 004D059B and 004D0605 remain unmapped.","The name StatusRodada for Me+0x7C is a strong semantic mapping from the exact database field-to-member def-use; no original VB6 declaration table has yet been recovered."],
      "conclusion":"The caller passes its Me.ID_Rodada member (offset +0x70) by reference to Proc_15_37_4CFD50. The callee stores the database column StatusRodada at Me+0x7C, accepts only status values 10 or 11, and otherwise beeps twice, displays 'Rodada não Iniciada ou Terminada !!!' with the title 'INFORMAR BOLA SORTEADA', and sets its Boolean Variant result to False. On the normal valid-status path the result remains True."
    }

def main():
    ap=argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--binary",type=Path,required=True);ap.add_argument("--aud945",type=Path,required=True)
    ap.add_argument("--out-json",type=Path,required=True);ap.add_argument("--out-csv",type=Path,required=True);ap.add_argument("--out-bas",type=Path,required=True)
    a=ap.parse_args()
    raw,pe,caller=disassemble(a.binary,0x4CDC20,0x4CFD50)
    _,_,target=disassemble(a.binary,0x4CFD50,0x4D0743)
    msg,n1=read_bstr(raw,pe,0x00421E04);title,n2=read_bstr(raw,pe,0x00421E54)
    strings={"message":msg,"message_byte_length":n1,"title":title,"title_byte_length":n2}
    aud945=json.loads(a.aud945.read_text(encoding="utf-8"))
    report=audit(caller,target,aud945,strings,hashlib.sha256(raw).hexdigest())
    report["binary_provenance"]={"sha256":hashlib.sha256(raw).hexdigest(),"caller_range":"0x004CDC20-0x004CFD50","target_range":"0x004CFD50-0x004D0743"}
    a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(report,indent=2)+"\n",encoding="utf-8")
    rows=[("caller","004CDF14","load Me+0x70","ID_Rodada source"),("caller","004CDF21","push address of local copy","ByRef ID_Rodada"),
      ("call","004CDF31","vtable slot 0x7A4","Proc_15_37_4CFD50"),
      ("ADO","004D0345","store Me+0x7C","StatusRodada"),
      ("gate","004D036E/004D0372","StatusRodada < 10","invalid path"),
      ("gate","004D0377/004D037B","StatusRodada <= 11","valid range upper bound"),
      ("message","004D0388/004D0395","Beep x2","invalid status"),
      ("message","004D041C","MsgBox vbInformation","Rodada não Iniciada ou Terminada !!!"),
      ("return","004D0475/004D0488","VT_BOOL in VARIANT","return var_28"),
      ("return","004D0714-004D0740","copy 16-byte VARIANT; ret 0xC","Function As Variant")]
    with a.out_csv.open("w",encoding="utf-8",newline="") as f:
        w=csv.writer(f);w.writerow(["stage","va","native_evidence","interpretation"]);w.writerows(rows)
    bas="""' AUD-946 reconstruction overlay. This is not recovered original source.
' Signature and field names are inferred from native caller/def-use and ADO contracts.
Public Function Proc_15_37_4CFD50(ByRef ID_Rodada As Long) As Variant
    Dim rs As ADODB.Recordset
    Dim fld As ADODB.Field

    If g_Connection Is Nothing Then Set g_Connection = New ADODB.Connection

    Set rs = New ADODB.Recordset
    Set rs.ActiveConnection = g_Connection
    rs.CursorLocation = adUseClient
    rs.CursorType = adOpenKeyset
    rs.LockType = adLockBatchOptimistic
    rs.Source = "Select StatusRodada From Rodadas Where ID_Rodada = " & CStr(ID_Rodada)
    rs.Open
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

    ' The native result is a VARIANT with VT_BOOL (11).
    ' Error-path cleanup/Err receiver behavior remains a separate reconstruction task.
End Function
"""
    a.out_bas.write_text(bas,encoding="utf-8")
    print(json.dumps({"status":report["status"],"signature":report["signature_assessment"],"parameters":report["parameters"],"form_members":report["form_members"],"status_gate":report["status_gate"],"return_abi":report["return_abi"],"checks":report["checks"]},indent=2))
    if report["status"]!="CALLER_ABI_AND_ROUND_STATUS_SEMANTICS_CONFIRMED":raise SystemExit("AUD-946 caller/ABI map incomplete")
if __name__=="__main__":main()
