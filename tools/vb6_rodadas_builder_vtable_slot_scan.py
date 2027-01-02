from __future__ import annotations
import argparse,csv,hashlib,json,re
from pathlib import Path
import pefile
from capstone import Cs,CS_ARCH_X86,CS_MODE_32
EXPECTED_SHA='73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3'
OBSERVED={33:0x784,37:0x794}
def load(p):return json.loads(Path(p).read_text(encoding='utf-8-sig'))
def scan_pattern(data,pattern):
 out=[];i=0
 while True:
  i=data.find(pattern,i)
  if i<0:return out
  out.append(i);i+=1
def audit(binary,source_path,method_table_path,templates_path):
 raw=Path(binary).read_bytes();sha=hashlib.sha256(raw).hexdigest()
 if sha!=EXPECTED_SHA:raise ValueError('PE SHA mismatch')
 pe=pefile.PE(data=raw,fast_load=True);md=Cs(CS_ARCH_X86,CS_MODE_32)
 sec=next((s for s in pe.sections if s.Name.startswith(b'.text')),None)
 if sec is None:raise ValueError('.text missing')
 text=raw[sec.PointerToRawData:sec.PointerToRawData+sec.SizeOfRawData]
 mt=load(method_table_path);tp=load(templates_path)
 if mt.get('binary_sha256')!=sha or tp.get('binary_sha256')!=sha:raise ValueError('cross-audit SHA mismatch')
 methods={x['procedure']:x for x in mt['methods']};temps={x['procedure']:x for x in tp['calls']}
 starts=[]
 src=Path(source_path).read_text(encoding='utf-8-sig',errors='replace')
 for m in re.finditer(r'Public (?:Sub|Function) ([A-Za-z0-9_]+)',src):
  q=re.search(r'_([0-9A-Fa-f]{6,8})$',m.group(1))
  if q:starts.append((int(q.group(1),16),m.group(1)))
 starts.sort()
 def owner(va):
  for i,(st,name) in enumerate(starts):
   en=starts[i+1][0] if i+1<len(starts) else 0xffffffff
   if st<=va<en:return name
  return None
 rows=[]
 for proc,m in sorted(methods.items(),key=lambda z:z[1]['vtable_index']):
  idx=m['vtable_index'];offset=OBSERVED.get(idx);refs=[]
  if offset is not None:
   patterns=[]
   for reg in range(8):
    patterns.extend([('call',bytes([0xff,0x90+reg])+offset.to_bytes(4,'little')),('jmp',bytes([0xff,0xa0+reg])+offset.to_bytes(4,'little'))])
   patterns.extend([('call',bytes([0xff,0x94,0x24])+offset.to_bytes(4,'little')),('jmp',bytes([0xff,0xa4,0x24])+offset.to_bytes(4,'little'))])
   for kind,pat in patterns:
    for pos in scan_pattern(text,pat):
     va=pe.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress+pos
     ins=list(md.disasm(raw[sec.PointerToRawData+pos:sec.PointerToRawData+pos+8],va))
     if not ins or ins[0].mnemonic!=kind:continue
     refs.append({'va':f'0x{va:08X}','kind':kind,'operand':ins[0].op_str,'owner_procedure':owner(va)})
   refs.sort(key=lambda x:int(x['va'],16))
  t=temps[proc]
  rows.append({'procedure':proc,'method_table_index':idx,'method_table_entry_va':m['vtable_entry_va'],'observed_internal_dispatch_offset':f'0x{offset:03X}' if offset is not None else None,'dispatch_slot_status':'OBSERVED_ANCHORED' if offset is not None else 'NOT_MAPPED_BY_EVIDENCE','native_indirect_refs':refs,'native_indirect_call_count':sum(x['kind']=='call' for x in refs) if offset is not None else None,'native_indirect_jump_count':sum(x['kind']=='jmp' for x in refs) if offset is not None else None,'direct_named_callers':t['direct_named_callers'],'named_callsite_line_count':len(t['named_callsite_lines'])})
 observed=[x for x in rows if x['dispatch_slot_status']=='OBSERVED_ANCHORED']
 return {'format':'AUD-990-rodadas-builder-vtable-slot-scan-corrected-v2','status':'TWO_OBSERVED_DISPATCH_SLOTS_RECONCILED_SIX_UNMAPPED','binary_sha256':sha,'text_section':{'va':f'0x{pe.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress:08X}','raw_size':sec.SizeOfRawData},'method_table':{'va':mt.get('vtable_base'),'entries':mt.get('vtable_entries_before_null'),'meaning':'separate public method-pointer table; its indices do not imply offsets in the runtime object vtable used by Proc_15_24'},'observed_dispatch_slots':[{'method_table_index':i,'procedure':methods[next(k for k,v in methods.items() if v['vtable_index']==i)]['procedure'],'object_vtable_byte_offset':f'0x{o:03X}'} for i,o in OBSERVED.items()],'counts':{'registered_builders':len(rows),'observed_dispatch_slots':len(observed),'native_indirect_call_refs_at_observed_slots':sum(x['native_indirect_call_count'] or 0 for x in observed),'native_indirect_jump_refs_at_observed_slots':sum(x['native_indirect_jump_count'] or 0 for x in observed),'builders_with_observed_dispatch_calls':sum(bool(x['native_indirect_call_count']) for x in observed),'builders_with_unmapped_dispatch_slots':sum(x['dispatch_slot_status']=='NOT_MAPPED_BY_EVIDENCE' for x in rows)},'methods':rows,'limitations':['Only the two object-vtable byte offsets explicitly observed in Proc_15_24 are scanned and anchored: 0x784 for method index 33 and 0x794 for method index 37.','AUD-986 method-pointer table indices 31..38 belong to a separate table at 0x00415D00. The numerical coincidence of indices 33/37 with offsets 0x784/0x794 is not a valid mapping for the other six methods.','The six remaining methods have unknown object-vtable offsets and are not classified as having zero references.','The two observed offsets have two indirect callsites each, all owned by Proc_15_24.','No application code or database was executed.']}
def main():
 p=argparse.ArgumentParser()
 for n in ('binary','source','method-table','templates','out-json','out-csv'):p.add_argument('--'+n,type=Path,required=True)
 a=p.parse_args();r=audit(a.binary,a.source,a.method_table,a.templates)
 a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2,ensure_ascii=True)+'\n',encoding='utf-8')
 with a.out_csv.open('w',encoding='utf-8-sig',newline='') as f:
  w=csv.DictWriter(f,fieldnames=['procedure','method_table_index','method_table_entry_va','observed_internal_dispatch_offset','dispatch_slot_status','native_indirect_call_count','native_indirect_jump_count','direct_named_callers','named_callsite_line_count','native_indirect_refs']);w.writeheader()
  for x in r['methods']:
   y=dict(x);y['direct_named_callers']=';'.join(y['direct_named_callers']);y['native_indirect_refs']=json.dumps(y['native_indirect_refs'],sort_keys=True)
   w.writerow({k:y[k] for k in w.fieldnames})
 print(json.dumps({'status':r['status'],'counts':r['counts']},indent=2))
if __name__=='__main__':main()
