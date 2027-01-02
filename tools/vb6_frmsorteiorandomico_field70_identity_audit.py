#!/usr/bin/env python3
"""AUD-959: bind the Me+0x70 member to frmSorteioRandomico via its shared native method-thunk table."""
from __future__ import annotations
import argparse,csv,json,hashlib
from pathlib import Path
import pefile
from capstone import Cs,CS_ARCH_X86,CS_MODE_32

def validate_thunk_targets(targets,required,anchor):
 missing=[f"0x{x:08X}" for x in required if x not in targets]
 if missing:raise ValueError("required methods missing from shared thunk table: "+", ".join(missing))
 if anchor not in targets:raise ValueError("known form method anchor missing from thunk table")
 return {"required_method_count":len(required),"known_form_anchor":f"0x{anchor:08X}","all_required_methods_present":True}

def decode_thunk_table(raw,pe,md,start=0x417AA2,count=49,stride=13):
 targets=[];entries=[]
 for n in range(count):
  va=start+n*stride;off=pe.get_offset_from_rva(va-pe.OPTIONAL_HEADER.ImageBase)
  ins=list(md.disasm(raw[off:off+stride],va))
  if len(ins)!=2 or ins[0].mnemonic!="sub" or "[esp + 4]" not in ins[0].op_str.lower() or ins[1].mnemonic!="jmp":
   raise ValueError(f"invalid this-adjusting thunk at 0x{va:08X}")
  target=int(ins[1].op_str,16)
  targets.append(target);entries.append({"thunk_start_va":f"0x{va:08X}","jmp_va":f"0x{ins[1].address:08X}","target_va":f"0x{target:08X}","this_adjustment":ins[0].op_str})
 return targets,entries

def audit(binary,form_text,field70_text,xref_text):
 raw=binary.read_bytes();pe=pefile.PE(data=raw,fast_load=True)
 if pe.FILE_HEADER.Machine!=0x14c:raise ValueError("expected PE32/I386")
 if "Private Sub tmrIniSorteio_Timer() '4B8C80" not in form_text:raise ValueError("frmSorteioRandomico tmrIniSorteio_Timer anchor not found")
 if 'loc_004B9497: 8B5170                mov edx, [ecx+00000070h]' not in form_text:raise ValueError("tmrIni form anchor does not contain Me+0x70 load")
 if 'UPDATE Rodadas SET Fl_Interrompida = -1 WHERE ID_Rodada =' not in form_text:raise ValueError("tmrIni form anchor lacks ID_Rodada SQL literal")
 if "Private Sub cmdProgramacao_UnknownEvent_9() '4B3B00" not in form_text:raise ValueError("cmdProgramacao form anchor not found")
 if 'loc_004B407E: 8B4870                mov ecx, [eax+00000070h]' not in form_text:raise ValueError("cmdProgramacao form anchor lacks Me+0x70 load")
 if 'loc_004B3FED: C74588B8D84100        mov var_78, 0041D8B8h ; "ID_Rodada"' not in form_text:raise ValueError("cmdProgramacao form anchor lacks ID_Rodada parameter name")
 field=json.loads(field70_text);xrefs=list(csv.DictReader(xref_text.splitlines()))
 required=sorted({int(x["procedure_start_va"],16) for x in xrefs if x["call_va"] in {c["call_va"] for c in field["calls"]}})
 if len(required)!=9:raise ValueError(f"expected 9 unique SQL builder methods, found {len(required)}")
 md=Cs(CS_ARCH_X86,CS_MODE_32);targets,entries=decode_thunk_table(raw,pe,md)
 anchor=0x4b8c80;proof=validate_thunk_targets(targets,required,anchor)
 entries_by_target={int(x["target_va"],16):x for x in entries}
 cmd_anchor=0x4b3b00
 if cmd_anchor not in entries_by_target:raise ValueError("cmdProgramacao form method anchor missing from thunk table")
 calls=[]
 for c in field["calls"]:
  va=int(next(x["procedure_start_va"] for x in xrefs if x["call_va"]==c["call_va"]),16)
  calls.append({"execute_call_va":c["call_va"],"procedure":c["procedure"],"method_entry_target_va":f"0x{va:08X}","shared_thunk_va":entries_by_target[va]["thunk_start_va"],"this_adjustment":entries_by_target[va]["this_adjustment"],"field_offset":c["field_offset"],"semantic_field_name_candidate":"ID_Rodada"})
 form_anchors=[{"method":"tmrIniSorteio_Timer","target_va":"0x004B8C80","thunk_va":entries_by_target[0x4b8c80]["thunk_start_va"],"this_adjustment":entries_by_target[0x4b8c80]["this_adjustment"],"evidence":"Me+0x70 is appended after UPDATE Rodadas SET Fl_Interrompida = -1 WHERE ID_Rodada ="},
  {"method":"cmdProgramacao_UnknownEvent_9","target_va":"0x004B3B00","thunk_va":entries_by_target[0x4b3b00]["thunk_start_va"],"this_adjustment":entries_by_target[0x4b3b00]["this_adjustment"],"evidence":"Me+0x70 is loaded in a procedure that also sets an ADO parameter name to ID_Rodada"}]
 builder_adjustments=sorted(set(entries_by_target[v]["this_adjustment"] for v in required))
 anchor_adjustments=sorted(set(entries_by_target[v]["this_adjustment"] for v in [anchor,cmd_anchor]))
 return {"format":"AUD-959-frmsorteiorandomico-me-field70-identity-v1","status":"THUNK_TABLE_MEMBERSHIP_CONFIRMED_FIELD_IDENTITY_REMAINS_CANDIDATE",
  "binary_sha256":hashlib.sha256(raw).hexdigest(),"known_form_context":"frmSorteioRandomico","thunk_table":{"start_va":"0x00417AA2","entry_count":len(entries),"entry_stride_bytes":13,"entries":entries},
  "method_identity_proof":proof,"known_form_method_anchors":form_anchors,
  "field_mapping":{"offset":"0x70","name_candidate":"ID_Rodada","status":"CANDIDATE_ONLY","basis":"Two known frmSorteioRandomico methods use Me+0x70 in ID_Rodada-related SQL/ADO context. However their this-adjustments differ from the nine Execute-builder methods; the shared thunk-table membership does not prove identical adjusted Me bases. Do not promote the member name to confirmed for the nine builders until the object/subobject layout is resolved."},
  "adjustment_comparison":{"execute_builder_adjustments":builder_adjustments,"known_form_anchor_adjustments":anchor_adjustments,"same_adjustment_as_form_anchor":bool(set(builder_adjustments)&set(anchor_adjustments))},
  "counts":{"execute_calls":len(calls),"unique_execute_builder_methods":len(required),"same_thunk_table_methods":len(required),"known_form_anchor_methods":len(form_anchors)},"calls":calls,
  "limitations":["The shared thunk-table association is static native evidence, but different this-adjustments may indicate different interface subobjects or object bases.","The ID_Rodada field mapping remains a semantic candidate; the original VB6 field declaration and adjusted object layout are not yet recovered.","No runtime instance pointer or live VB6 activation was observed."]}

def main():
 p=argparse.ArgumentParser(description=__doc__)
 for n in ("binary","form","field70","xref","out-json","out-csv"):p.add_argument("--"+n,type=Path,required=True)
 a=p.parse_args();r=audit(a.binary,a.form.read_text(encoding="cp1252",errors="replace"),a.field70.read_text(encoding="utf-8"),a.xref.read_text(encoding="utf-8-sig"))
 a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2,ensure_ascii=False)+"\n",encoding="utf-8")
 with a.out_csv.open("w",encoding="utf-8-sig",newline="") as f:
  fields=["execute_call_va","procedure","method_entry_target_va","shared_thunk_va","this_adjustment","field_offset","semantic_field_name_candidate"]
  w=csv.DictWriter(f,fieldnames=fields);w.writeheader();w.writerows(r["calls"])
 print(json.dumps({"status":r["status"],"counts":r["counts"],"field_mapping":r["field_mapping"]},indent=2))
if __name__=="__main__":main()
