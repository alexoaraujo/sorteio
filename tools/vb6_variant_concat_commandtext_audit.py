#!/usr/bin/env python3
"""AUD-958: trace the Variant concatenation chain feeding the 0047CC08 CommandText BSTR."""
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

def slots_pushed_for_call(ins,call_i):
 start=next((i for i in range(call_i-1,-1,-1) if ins[i].mnemonic=="call"),-1)
 pushes=[]
 for i in range(start+1,call_i):
  if ins[i].mnemonic=="push":
   reg=ins[i].op_str.strip().lower()
   lea=next((ins[k] for k in range(i-1,max(start,-1),-1) if ins[k].mnemonic=="lea" and ins[k].op_str.lower().replace(" ","").startswith(reg+",")),None)
   slot=None
   if lea:
    m=re.search(r"\[ebp\s*-\s*(0x[0-9a-f]+)\]",lea.op_str.lower())
    if m:slot="-"+m.group(1)
   pushes.append({"push_va":f"0x{ins[i].address:08X}","operand":ins[i].op_str,"frame_slot":slot})
 return pushes

def analyze_variant_chain(ins,iat):
 calls=[(i,z) for i,z in enumerate(ins) if z.mnemonic=="call" and "0x40126c" in z.op_str.lower()]
 if len(calls)<2:raise ValueError("expected two __vbaVarCat calls")
 second_i,second=calls[-1];first_i,first=calls[-2]
 strmovevar=next(((i,z) for i,z in enumerate(ins[second_i+1:],second_i+1) if z.mnemonic=="call" and "0x401040" in z.op_str.lower()),None)
 if not strmovevar:raise ValueError("missing __vbaStrVarMove after final __vbaVarCat")
 smi,sm=strmovevar
 store=next(((i,z) for i,z in enumerate(ins[smi+1:],smi+1) if z.mnemonic=="call" and "0x401358" in z.op_str.lower()),None)
 if not store:raise ValueError("missing __vbaStrMove global store after __vbaStrVarMove")
 sti,st=store
 if not any(z.mnemonic=="mov" and z.op_str.lower().replace(" ","")=="ecx,0x4dc094" for z in ins[smi+1:sti]):
  raise ValueError("final __vbaStrMove does not target global BSTR slot 004DC094")
 return {"first_variant_concat_va":f"0x{first.address:08X}","first_variant_concat_helper":"__vbaVarCat",
  "first_variant_inputs":slots_pushed_for_call(ins,first_i),
  "second_variant_concat_va":f"0x{second.address:08X}","second_variant_concat_helper":"__vbaVarCat",
  "second_variant_inputs":slots_pushed_for_call(ins,second_i),
  "variant_to_bstr_va":f"0x{sm.address:08X}","variant_to_bstr_helper":"__vbaStrVarMove",
  "global_bstr_store_va":f"0x{st.address:08X}","global_bstr_store_helper":"__vbaStrMove",
  "global_bstr_slot":"0x004DC094"}

def audit(binary,iat_text,writer_text,commandtext_text,xref_text):
 raw=binary.read_bytes();pe=pefile.PE(data=raw,fast_load=True)
 if pe.FILE_HEADER.Machine!=0x14c:raise ValueError("expected PE32/I386")
 iat=iat_map(iat_text);writer=json.loads(writer_text);commandtext=json.loads(commandtext_text);xrefs={r["call_va"]:r for r in csv.DictReader(xref_text.splitlines())}
 target=next((c for c in writer["calls"] if c["call_va"]=="0x0047CC08"),None)
 cmd=next((c for c in commandtext["calls"] if c["call_va"]=="0x0047CC08"),None)
 if target is None or target["producer_helper"]!="__vbaStrVarMove" or cmd is None:raise ValueError("AUD-956/AUD-955 0047CC08 Variant producer missing")
 x=xrefs["0x0047CC08"];start=int(x["procedure_start_va"],16);call=int(x["call_va"],16)
 off=pe.get_offset_from_rva(start-pe.OPTIONAL_HEADER.ImageBase);md=Cs(CS_ARCH_X86,CS_MODE_32)
 ins=list(md.disasm(raw[off:off+call-start+16],start))
 chain=analyze_variant_chain(ins,iat)
 return {"format":"AUD-958-variant-concat-commandtext-chain-v1","status":"TWO_VARIANT_CONCAT_STAGES_FEED_GLOBAL_COMMANDTEXT",
  "binary_sha256":hashlib.sha256(raw).hexdigest(),"call_va":target["call_va"],"procedure":target["procedure"],
  "commandtext_push_va":cmd["command_text_push_va"],"source_sql_fragment_candidates":cmd.get("nearby_source_sql_fragment_candidates",[]),
  "source_evidence_lines":cmd.get("source_evidence_lines",[]),"chain":chain,
  "limitations":["The Variant slots are identified but their complete values and all upstream producers are not reconstructed.","AUD-953 strings are nearby source evidence, not a complete exact SQL statement.","The dynamic values and final runtime BSTR contents are not captured; no SQL is executed."]}

def main():
 p=argparse.ArgumentParser(description=__doc__)
 for n in ("binary","iat","writer","commandtext","xref","out-json","out-csv"):p.add_argument("--"+n,type=Path,required=True)
 a=p.parse_args();r=audit(a.binary,a.iat.read_text(encoding="utf-8-sig"),a.writer.read_text(encoding="utf-8"),a.commandtext.read_text(encoding="utf-8"),a.xref.read_text(encoding="utf-8-sig"))
 a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2,ensure_ascii=False)+"\n",encoding="utf-8")
 with a.out_csv.open("w",encoding="utf-8-sig",newline="") as f:
  w=csv.writer(f);w.writerow(["call_va","variant_concat_va","variant_inputs","variant_to_bstr_va","global_store_va","global_bstr_slot"])
  c=r["chain"];w.writerow([r["call_va"],c["first_variant_concat_va"]+";"+c["second_variant_concat_va"],json.dumps([c["first_variant_inputs"],c["second_variant_inputs"]]),c["variant_to_bstr_va"],c["global_bstr_store_va"],c["global_bstr_slot"]])
 print(json.dumps({"status":r["status"],"chain":r["chain"]},indent=2))
if __name__=="__main__":main()
