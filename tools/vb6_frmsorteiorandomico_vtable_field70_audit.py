#!/usr/bin/env python3
"""AUD-960: resolve the actual frmSorteioRandomico method pointer table and confirm Me+0x70 identity."""
from __future__ import annotations
import argparse,csv,json,hashlib,struct
from pathlib import Path
import pefile
from capstone import Cs,CS_ARCH_X86,CS_MODE_32

def parse_method_pointer_entries(raw,pe,md,table_va=0x415d00,max_entries=100):
 off=pe.get_offset_from_rva(table_va-pe.OPTIONAL_HEADER.ImageBase);out=[]
 for i in range(max_entries):
  p=struct.unpack("<I",raw[off+i*4:off+i*4+4])[0]
  if p==0:break
  po=pe.get_offset_from_rva(p-pe.OPTIONAL_HEADER.ImageBase)
  ins=list(md.disasm(raw[po:po+20],p))
  if not ins:raise ValueError(f"undecodable method pointer entry {i} at 0x{p:08X}")
  if ins[0].mnemonic=="jmp" and ins[0].op_str.lower().startswith("0x"):
   kind="DIRECT_JMP";target=int(ins[0].op_str,16);adjust=None
  elif ins[0].mnemonic=="add" and "[esp + 4]" in ins[0].op_str.lower() and len(ins)>=3 and ins[1].mnemonic=="mov" and ins[2].mnemonic=="jmp":
   kind="THIS_ADJUSTOR_THUNK";target=int(ins[1].op_str.split(",")[-1].strip(),16);adjust=ins[0].op_str
  else:
   kind="OTHER";target=None;adjust=None
  out.append({"index":i,"entry_va":f"0x{p:08X}","entry_kind":kind,"target_va":f"0x{target:08X}" if target is not None else None,"this_adjustment":adjust})
 else:raise ValueError("method pointer table did not terminate within max_entries")
 return out

def validate_shared_methods(entries,required,anchors):
 targets={int(e["target_va"],16):e for e in entries if e["target_va"]}
 missing=[f"0x{x:08X}" for x in required+anchors if x not in targets]
 if missing:raise ValueError("methods absent from shared method pointer table: "+", ".join(missing))
 for x in required+anchors:
  if targets[x]["entry_kind"]!="DIRECT_JMP":raise ValueError(f"relevant method 0x{x:08X} is not a direct-jump entry")
 return targets

def audit(binary,form_text,field70_text,xref_text):
 raw=binary.read_bytes();pe=pefile.PE(data=raw,fast_load=True)
 if pe.FILE_HEADER.Machine!=0x14c:raise ValueError("expected PE32/I386")
 required_text=["Private Sub tmrIniSorteio_Timer() '4B8C80","loc_004B9497: 8B5170                mov edx, [ecx+00000070h]","UPDATE Rodadas SET Fl_Interrompida = -1 WHERE ID_Rodada =","Private Sub cmdProgramacao_UnknownEvent_9() '4B3B00","loc_004B407E: 8B4870                mov ecx, [eax+00000070h]"]
 for q in required_text:
  if q not in form_text:raise ValueError("missing form source anchor: "+q)
 if "loc_004B3FED:" not in form_text or '"ID_Rodada"' not in form_text:raise ValueError("cmdProgramacao ID_Rodada parameter anchor missing")
 field=json.loads(field70_text);xrefs={r["call_va"]:r for r in csv.DictReader(xref_text.splitlines())}
 required=sorted({int(xrefs[c["call_va"]]["procedure_start_va"],16) for c in field["calls"]})
 if len(required)!=9:raise ValueError(f"expected 9 unique Execute builder methods, found {len(required)}")
 md=Cs(CS_ARCH_X86,CS_MODE_32);entries=parse_method_pointer_entries(raw,pe,md)
 anchors=[0x4b8c80,0x4b3b00];targets=validate_shared_methods(entries,required,anchors)
 calls=[]
 for c in field["calls"]:
  va=int(xrefs[c["call_va"]]["procedure_start_va"],16);e=targets[va]
  calls.append({"execute_call_va":c["call_va"],"procedure":c["procedure"],"method_start_va":f"0x{va:08X}","method_pointer_table_index":e["index"],"method_pointer_entry_va":e["entry_va"],"field_offset":c["field_offset"],"field_name":"ID_Rodada"})
 return {"format":"AUD-960-frmsorteiorandomico-vtable-field70-confirmation-v1","status":"FIELD_0X70_CONFIRMED_AS_ID_RODADA_FOR_SHARED_METHOD_TABLE",
  "binary_sha256":hashlib.sha256(raw).hexdigest(),"form_class":"frmSorteioRandomico",
  "method_pointer_table":{"table_va":"0x00415D00","entry_count":len(entries),"entries":entries,
   "entry_kinds":{"DIRECT_JMP":sum(e["entry_kind"]=="DIRECT_JMP" for e in entries),"THIS_ADJUSTOR_THUNK":sum(e["entry_kind"]=="THIS_ADJUSTOR_THUNK" for e in entries),"OTHER":sum(e["entry_kind"]=="OTHER" for e in entries)}},
  "form_method_anchors":[{"name":"tmrIniSorteio_Timer","target_va":"0x004B8C80","table_index":targets[0x4b8c80]["index"],"evidence":"frmSorteioRandomico.frm identifies this method; native code reads Me+0x70 and appends it after UPDATE Rodadas ... WHERE ID_Rodada ="},{"name":"cmdProgramacao_UnknownEvent_9","target_va":"0x004B3B00","table_index":targets[0x4b3b00]["index"],"evidence":"frmSorteioRandomico.frm identifies this method; native code reads Me+0x70 and the method assigns the ADO parameter name ID_Rodada"}],
  "field_mapping":{"offset":"0x70","name":"ID_Rodada","status":"CONFIRMED_FOR_SHARED_METHOD_POINTER_TABLE","basis":"The two known frmSorteioRandomico methods and all nine Execute-builder methods are direct-jump entries in the same method pointer table. The known form methods independently tie Me+0x70 to ID_Rodada SQL/ADO usage. The actual table entries point to the jmp instructions, not the preceding adjustor-prefix bytes, so the earlier apparent this-adjustment mismatch is not part of this table's dispatch path."},
  "counts":{"table_entries":len(entries),"execute_calls":len(calls),"unique_execute_builder_methods":len(required),"known_form_method_anchors":len(anchors),"execute_methods_direct_jmp":len(calls),"field_offset_confirmed_calls":len(calls)},
  "calls":calls,"correction_to_aud959":"AUD-959 inspected the bytes immediately preceding the vtable entry addresses and mistook those separate adjustor-prefix instructions for the vtable dispatch path. The actual method pointer table at 0x00415D00 points directly to the jmp instructions. For the relevant methods, those are direct-jump entries; the prior adjustment mismatch therefore does not invalidate the shared Me base."}

def main():
 p=argparse.ArgumentParser(description=__doc__)
 for n in ("binary","form","field70","xref","out-json","out-csv"):p.add_argument("--"+n,type=Path,required=True)
 a=p.parse_args();r=audit(a.binary,a.form.read_text(encoding="cp1252",errors="replace"),a.field70.read_text(encoding="utf-8"),a.xref.read_text(encoding="utf-8-sig"))
 a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2,ensure_ascii=False)+"\n",encoding="utf-8")
 fields=["execute_call_va","procedure","method_start_va","method_pointer_table_index","method_pointer_entry_va","field_offset","field_name"]
 with a.out_csv.open("w",encoding="utf-8-sig",newline="") as f:
  w=csv.DictWriter(f,fieldnames=fields);w.writeheader();w.writerows(r["calls"])
 print(json.dumps({"status":r["status"],"counts":r["counts"],"field_mapping":r["field_mapping"]},indent=2))
if __name__=="__main__":main()
