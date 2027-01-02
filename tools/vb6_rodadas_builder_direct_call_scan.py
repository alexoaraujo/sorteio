from __future__ import annotations
import argparse,csv,hashlib,json,struct,re
from pathlib import Path
import pefile
from capstone import Cs,CS_ARCH_X86,CS_MODE_32
EXPECTED_SHA='73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3'
def load(p):return json.loads(Path(p).read_text(encoding='utf-8-sig'))
def audit(binary,method_table_path,templates_path):
 raw=Path(binary).read_bytes();sha=hashlib.sha256(raw).hexdigest()
 if sha!=EXPECTED_SHA:raise ValueError('PE SHA mismatch')
 pe=pefile.PE(data=raw,fast_load=True);md=Cs(CS_ARCH_X86,CS_MODE_32)
 textsec=next((s for s in pe.sections if s.Name.startswith(b'.text')),None)
 if textsec is None:raise ValueError('.text missing')
 text=raw[textsec.PointerToRawData:textsec.PointerToRawData+textsec.SizeOfRawData]
 mt=load(method_table_path);tp=load(templates_path)
 if mt.get('binary_sha256')!=sha or tp.get('binary_sha256')!=sha:raise ValueError('cross-audit SHA mismatch')
 templates={x['procedure']:x for x in tp['calls']}
 results=[]
 for m in sorted(mt['methods'],key=lambda x:x['vtable_index']):
  targets={int(m[k],16):k for k in ('prefix_va','dispatch_entry_va','procedure_target_va')}
  hits=[]
  for pos,b in enumerate(text[:-4]):
   if b!=0xE8:continue
   disp=struct.unpack_from('<i',text,pos+1)[0]
   call_va=pe.OPTIONAL_HEADER.ImageBase+textsec.VirtualAddress+pos
   target=call_va+5+disp
   if target not in targets:continue
   fileoff=textsec.PointerToRawData+pos
   ins=list(md.disasm(raw[fileoff:fileoff+5],call_va))
   if not ins or ins[0].mnemonic!='call':continue
   hits.append({'call_va':f'0x{call_va:08X}','target_va':f'0x{target:08X}','target_kind':targets[target],'instruction':ins[0].mnemonic+' '+ins[0].op_str})
  temp=templates[m['procedure']]
  results.append({'procedure':m['procedure'],'method_table_index':m['vtable_index'],'prefix_va':m['prefix_va'],'dispatch_entry_va':m['dispatch_entry_va'],'procedure_target_va':m['procedure_target_va'],'direct_rel32_calls':hits,'direct_rel32_call_count':len(hits),'direct_named_callers_bas':temp['direct_named_callers'],'named_callsite_line_count':len(temp['named_callsite_lines'])})
 return {'format':'AUD-992-rodadas-builder-direct-rel32-call-scan-v1','status':'EIGHT_BUILDER_DIRECT_REL32_CALL_SCAN_COMPLETE','binary_sha256':sha,'text_section':{'va':f'0x{pe.OPTIONAL_HEADER.ImageBase+textsec.VirtualAddress:08X}','raw_size':textsec.SizeOfRawData},'counts':{'registered_builders':len(results),'direct_rel32_call_refs':sum(x['direct_rel32_call_count'] for x in results),'builders_with_direct_rel32_calls':sum(bool(x['direct_rel32_call_count']) for x in results),'builders_without_direct_rel32_calls':sum(not x['direct_rel32_call_count'] for x in results)},'methods':results,'limitations':['The scan covers E8 rel32 direct calls to the known adjustor prefix, dispatch entry and procedure body addresses.','Calls through other indirect forms, dynamic dispatch, aliases, or runtime-generated addresses are outside this scan.','A method without a direct rel32 call can still be invoked through its registered vtable slot.','No application code or database was executed.']}
def main():
 p=argparse.ArgumentParser()
 for n in ('binary','method-table','templates','out-json','out-csv'):p.add_argument('--'+n,type=Path,required=True)
 a=p.parse_args();r=audit(a.binary,a.method_table,a.templates)
 a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2,ensure_ascii=True)+'\n',encoding='utf-8')
 with a.out_csv.open('w',encoding='utf-8-sig',newline='') as f:
  w=csv.DictWriter(f,fieldnames=['procedure','method_table_index','prefix_va','dispatch_entry_va','procedure_target_va','direct_rel32_call_count','direct_named_callers_bas','named_callsite_line_count','direct_rel32_calls'])
  w.writeheader()
  for x in r['methods']:
   y=dict(x);y['direct_named_callers_bas']=';'.join(y['direct_named_callers_bas']);y['direct_rel32_calls']=json.dumps(y['direct_rel32_calls'],sort_keys=True)
   w.writerow({k:y[k] for k in w.fieldnames})
 print(json.dumps({'status':r['status'],'counts':r['counts']},indent=2))
if __name__=='__main__':main()
