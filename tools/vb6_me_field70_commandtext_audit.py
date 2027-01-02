#!/usr/bin/env python3
"""AUD-957: trace Me+0x70 integer conversion into dynamic SQL BSTR concatenation."""
from __future__ import annotations
import argparse,csv,json,hashlib,re
from pathlib import Path
import pefile
from capstone import Cs,CS_ARCH_X86,CS_MODE_32

def iat_map(text):
 out={}
 for r in csv.DictReader(text.splitlines()):
  try:out[int(r["iat_va"],16)]=r["import_name"].strip()
  except (ValueError,KeyError,AttributeError):pass
 return out

def find_member_conversion(ins,producer_va,iat):
 pi=next((i for i,z in enumerate(ins) if z.address==producer_va),None)
 if pi is None:raise ValueError(f"missing final producer call 0x{producer_va:08X}")
 hits=[i for i,z in enumerate(ins[:pi]) if z.mnemonic=="call" and "0x401024" in z.op_str.lower()]
 if not hits:raise ValueError(f"no __vbaStrI4 before producer 0x{producer_va:08X}")
 ci=hits[-1];push_i=ci-1
 if push_i<0 or ins[push_i].mnemonic!="push":raise ValueError("StrI4 input is not pushed immediately before helper")
 value_reg=ins[push_i].op_str.strip().lower()
 field_i=next((i for i in range(push_i-1,max(-1,push_i-5),-1) if ins[i].mnemonic=="mov" and ins[i].op_str.lower().replace(" ","").startswith(value_reg+",") and "+0x70]" in ins[i].op_str.lower().replace(" ","")),None)
 if field_i is None:raise ValueError(f"no Me+0x70 field load before __vbaStrI4 at 0x{ins[ci].address:08X}")
 field=ins[field_i]; lhs,rhs=[v.strip() for v in field.op_str.split(",",1)]
 base_reg=rhs.split("[",1)[1].split("]",1)[0].split("+",1)[0].strip()
 # Find the immediately preceding load of the method's Me pointer from [ebp+8].
 me_i=next((i for i in range(field_i-1,max(-1,field_i-5),-1) if ins[i].mnemonic=="mov" and ins[i].op_str.lower().replace(" ","").endswith("[ebp+8]") and ins[i].op_str.split(",",1)[0].strip().lower()==base_reg),None)
 if me_i is None:raise ValueError(f"no Me pointer load for field at 0x{field.address:08X}")
 after=next((i for i in range(ci+1,min(len(ins),ci+5)) if ins[i].mnemonic=="call" and "0x401358" in ins[i].op_str.lower()),None)
 if after is None:raise ValueError(f"no __vbaStrMove of converted integer after 0x{ins[ci].address:08X}")
 dest=next((ins[k] for k in range(after-1,ci,-1) if ins[k].mnemonic=="lea" and ins[k].op_str.lower().replace(" ","").startswith("ecx,")),None)
 if dest is None:raise ValueError(f"no local BSTR destination for converted integer at 0x{ins[after].address:08X}")
 concat=next((i for i in range(after+1,min(len(ins),after+5)) if ins[i].mnemonic=="call" and "0x401084" in ins[i].op_str.lower()),None)
 if concat is None:raise ValueError(f"converted integer BSTR is not consumed by __vbaStrCat after 0x{ins[after].address:08X}")
 return {"me_pointer_load_va":f"0x{ins[me_i].address:08X}","me_pointer_load":ins[me_i].mnemonic+" "+ins[me_i].op_str,
  "field_load_va":f"0x{field.address:08X}","field_load":field.mnemonic+" "+field.op_str,
  "field_offset":"0x70","value_register":value_reg.upper(),"value_push_va":f"0x{ins[push_i].address:08X}",
  "integer_to_bstr_helper_va":f"0x{ins[ci].address:08X}","integer_to_bstr_helper":"__vbaStrI4",
  "converted_bstr_move_va":f"0x{ins[after].address:08X}","converted_bstr_move_helper":"__vbaStrMove",
  "converted_bstr_local_destination":dest.op_str,
  "concat_consuming_converted_bstr_va":f"0x{ins[concat].address:08X}","concat_consuming_converted_bstr_helper":"__vbaStrCat",
  "semantic_candidate":"ID_Rodada","semantic_basis":"adjacent SQL fragments contain WHERE/Where ... ID_Rodada =; native field offset remains unnamed by an independent class-layout map"}

def audit(binary,iat_text,writer_text,xref_text):
 raw=binary.read_bytes();pe=pefile.PE(data=raw,fast_load=True)
 if pe.FILE_HEADER.Machine!=0x14c:raise ValueError("expected PE32/I386")
 iat=iat_map(iat_text);writer=json.loads(writer_text)
 xrefs={x["call_va"]:x for x in csv.DictReader(xref_text.splitlines())}
 targets=[c for c in writer["calls"] if c["producer_helper"]=="__vbaStrCat"]
 if len(targets)!=10:raise ValueError(f"expected 10 StrCat-backed global CommandText calls, found {len(targets)}")
 md=Cs(CS_ARCH_X86,CS_MODE_32);out=[]
 for c in targets:
  x=xrefs[c["call_va"]]
  start=int(x["procedure_start_va"],16);call=int(c["call_va"],16);off=pe.get_offset_from_rva(start-pe.OPTIONAL_HEADER.ImageBase)
  ins=list(md.disasm(raw[off:off+call-start+16],start))
  conv=find_member_conversion(ins,int(c["producer_call_va"],16),iat)
  out.append({"call_va":c["call_va"],"procedure":c["procedure"],"final_global_writer_va":c["store_va"],
   "final_builder_call_va":c["producer_call_va"],"final_builder_helper":c["producer_helper"],
   **conv,"nearby_source_sql_fragment_candidates":c.get("nearby_source_sql_fragment_candidates",[]),
   "source_reconstruction_status":c.get("source_reconstruction_status")})
 return {"format":"AUD-957-me-field-0x70-integer-to-commandtext-bstr-v1",
  "status":"ALL_10_STRCAT_COMMANDTEXT_CHAINS_USE_ME_PLUS_0X70",
  "binary_sha256":hashlib.sha256(raw).hexdigest(),
  "counts":{"strcat_backed_calls":len(out),"me_plus_0x70_loads":len(out),"__vbaStrI4_conversions":len(out),"converted_bstr_moves":len(out),"converted_bstrs_consumed_by_strcat":sum(c["concat_consuming_converted_bstr_helper"]=="__vbaStrCat" for c in out),"semantic_id_rodada_candidates":len(out)},
  "field":{"offset":"0x70","native_source":"[EBP+8] + 0x70","conversion":"__vbaStrI4 (Long to BSTR)","semantic_candidate":"ID_Rodada"},
  "calls":out,"limitations":["The native integer field at Me+0x70 is identified; the semantic name ID_Rodada is a candidate supported by adjacent SQL literals, not an independent class-layout field-name proof.","The audit proves conversion and insertion into the BSTR-building chain, not every SQL operand or the complete runtime SQL text.","One additional global CommandText call is produced by __vbaStrVarMove and is outside this StrCat/Me+0x70 subset."]}

def main():
 p=argparse.ArgumentParser(description=__doc__)
 for n in ("binary","iat","writer","xref","out-json","out-csv"):p.add_argument("--"+n,type=Path,required=True)
 a=p.parse_args();r=audit(a.binary,a.iat.read_text(encoding="utf-8-sig"),a.writer.read_text(encoding="utf-8"),a.xref.read_text(encoding="utf-8-sig"))
 a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2,ensure_ascii=False)+"\n",encoding="utf-8")
 fields=["call_va","procedure","me_pointer_load_va","field_load_va","field_load","integer_to_bstr_helper_va","converted_bstr_move_va","converted_bstr_local_destination","concat_consuming_converted_bstr_va","final_builder_call_va","semantic_candidate"]
 with a.out_csv.open("w",encoding="utf-8-sig",newline="") as f:
  w=csv.DictWriter(f,fieldnames=fields);w.writeheader()
  for c in r["calls"]:w.writerow({k:c.get(k,"") for k in fields})
 print(json.dumps({"status":r["status"],"counts":r["counts"]},indent=2))
if __name__=="__main__":main()
