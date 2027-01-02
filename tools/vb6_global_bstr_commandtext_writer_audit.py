#!/usr/bin/env python3
"""AUD-956: trace final native writes to global BSTR slot 004DC094 before Connection.Execute."""
from __future__ import annotations
import argparse,csv,json,hashlib,re
from pathlib import Path
import pefile
from capstone import Cs,CS_ARCH_X86,CS_MODE_32

def load_iat(text):
 out={}
 for r in csv.DictReader(text.splitlines()):
  try: out[int(r["iat_va"],16)]=r["import_name"].strip()
  except (ValueError,KeyError,AttributeError): pass
 return out

def decode(raw,pe,start,end,md):
 off=pe.get_offset_from_rva(start-pe.OPTIONAL_HEADER.ImageBase)
 return list(md.disasm(raw[off:off+end-start],start))

def find_global_bstr_store(ins,call_va,iat,slot=0x4dc094):
 ci=next((i for i,z in enumerate(ins) if z.address==call_va),None)
 if ci is None: raise ValueError(f"missing Execute call 0x{call_va:08X}")
 candidates=[]
 for i,z in enumerate(ins[:ci]):
  op=z.op_str.lower().replace(" ","")
  if z.mnemonic!="mov" or not op.endswith(f"0x{slot:x}"): continue
  dest=op.split(",",1)[0]
  for j in range(i+1,min(ci,i+4)):
   q=ins[j]
   if q.mnemonic!="call": continue
   m=re.search(r"\[0x([0-9a-f]+)\]",q.op_str.lower())
   if not m: continue
   sym=iat.get(int(m.group(1),16),"")
   if sym=="__vbaStrMove": candidates.append((i,j,dest,sym))
 if not candidates: raise ValueError(f"no __vbaStrMove write to global slot 0x{slot:08X} before 0x{call_va:08X}")
 i,j,dest,sym=candidates[-1]
 producer=next((k for k in range(j-1,-1,-1) if ins[k].mnemonic=="call"),None)
 if producer is None: raise ValueError(f"missing BSTR producer before global store at 0x{ins[j].address:08X}")
 m=re.search(r"\[0x([0-9a-f]+)\]",ins[producer].op_str.lower())
 psym=iat.get(int(m.group(1),16),"") if m else ""
 transfer=next((ins[k] for k in range(producer+1,j) if ins[k].mnemonic=="mov" and ins[k].op_str.lower().replace(" ","")=="edx,eax"),None)
 if transfer is None: raise ValueError(f"missing EAX-to-EDX BSTR transfer before global store at 0x{ins[j].address:08X}")
 return {"global_slot":f"0x{slot:08X}","destination_register":dest.upper(),
  "store_va":f"0x{ins[j].address:08X}","store_helper":sym,
  "producer_call_va":f"0x{ins[producer].address:08X}","producer_helper":psym or "unresolved",
  "producer_to_store_transfer_va":f"0x{transfer.address:08X}",
  "producer_to_store_transfer":transfer.mnemonic+" "+transfer.op_str,
  "classification":"GLOBAL_BSTR_SLOT_WRITTEN_FROM_RUNTIME_STRING_HELPER"}

def audit(binary,xref_text,iat_text,commandtext_text):
 raw=binary.read_bytes();pe=pefile.PE(data=raw,fast_load=True)
 if pe.FILE_HEADER.Machine!=0x14c: raise ValueError("expected PE32/I386")
 iat=load_iat(iat_text); cmd=json.loads(commandtext_text)
 targets=[c for c in cmd["calls"] if c["command_text_origin"]["origin"]=="GLOBAL_POINTER_SLOT"]
 if len(targets)!=11: raise ValueError(f"expected 11 global BSTR CommandText callsites, found {len(targets)}")
 md=Cs(CS_ARCH_X86,CS_MODE_32); out=[]
 for c in targets:
  start=int(c["procedure_start_va"],16); call=int(c["call_va"],16)
  ins=decode(raw,pe,start,call+16,md)
  w=find_global_bstr_store(ins,call,iat)
  w.update({"call_va":c["call_va"],"procedure":c["procedure"],
   "commandtext_push_va":c["command_text_push_va"],
   "commandtext_load_source_va":c["command_text_origin"]["source_va"],
   "nearby_source_sql_fragment_candidates":c.get("nearby_source_sql_fragment_candidates",[]),
   "source_evidence_lines":c.get("source_evidence_lines",[]),
   "source_reconstruction_status":c.get("source_reconstruction_status")})
  out.append(w)
 classes={}
 for x in out: classes[x["producer_helper"]]=classes.get(x["producer_helper"],0)+1
 return {"format":"AUD-956-global-bstr-commandtext-final-writer-defuse-v1",
  "status":"ALL_11_GLOBAL_COMMANDTEXT_SLOTS_HAVE_NATIVE_FINAL_WRITER",
  "binary_sha256":hashlib.sha256(raw).hexdigest(),
  "global_bstr_slot":"0x004DC094","counts":{"global_commandtext_calls":len(out),"final_writer_calls":len(out),"producer_helpers":classes},
  "calls":out,"limitations":["The final __vbaStrMove writer and its immediate producer helper are proven from PE32 bytes; earlier operands consumed by the producer helper are not fully reconstructed here.","Nearby AUD-953 source fragments are contextual and may include several string expressions within a procedure.","The final runtime BSTR contents and dynamic variable values are not captured; no SQL is executed."]}

def main():
 p=argparse.ArgumentParser(description=__doc__)
 for n in ("binary","xref","iat","commandtext","out-json","out-csv"): p.add_argument("--"+n,type=Path,required=True)
 a=p.parse_args();r=audit(a.binary,a.xref.read_text(encoding="utf-8-sig"),a.iat.read_text(encoding="utf-8-sig"),a.commandtext.read_text(encoding="utf-8"))
 a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2,ensure_ascii=False)+"\n",encoding="utf-8")
 fields=["call_va","procedure","store_va","store_helper","producer_call_va","producer_helper","producer_to_store_transfer_va","commandtext_push_va","commandtext_load_source_va"]
 with a.out_csv.open("w",encoding="utf-8-sig",newline="") as f:
  w=csv.DictWriter(f,fieldnames=fields);w.writeheader()
  for c in r["calls"]:w.writerow({k:c.get(k,"") for k in fields})
 print(json.dumps({"status":r["status"],"counts":r["counts"]},indent=2))
if __name__=="__main__":main()
