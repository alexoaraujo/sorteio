from __future__ import annotations
import argparse,csv,hashlib,json,re
from pathlib import Path
import pefile
from capstone import Cs,CS_ARCH_X86,CS_MODE_32
EXPECTED_SHA='73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3'
ANCHORS={33:0x784,37:0x794}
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
 textsec=next((s for s in pe.sections if s.Name.startswith(b'.text')),None)
 if textsec is None:raise ValueError('.text section missing')
 text=raw[textsec.PointerToRawData:textsec.PointerToRawData+textsec.SizeOfRawData]
 mt=load(method_table_path);templates=load(templates_path)
 if mt.get('binary_sha256')!=sha or templates.get('binary_sha256')!=sha:raise ValueError('cross-audit PE hash mismatch')
 methods={x['procedure']:x for x in mt['methods']};temps={x['procedure']:x for x in templates['calls']}
 bases={offset-index*4 for index,offset in ANCHORS.items()}
 if len(bases)!=1:raise ValueError('method table/vtable anchor base mismatch')
 base=next(iter(bases))
 if base!=0x700:raise ValueError('unexpected internal vtable base')
 starts=[]
 src=Path(source_path).read_text(encoding='utf-8-sig',errors='replace')
 for m in re.finditer(r'Public (?:Sub|Function) ([A-Za-z0-9_]+)',src):
  q=re.search(r'_([0-9A-Fa-f]{6,8})$',m.group(1))
  if q:starts.append((int(q.group(1),16),m.group(1)))
 starts.sort()
 def owner(va):
  for i,(st,name) in enumerate(starts):
   en=starts[i+1][0] if i+1<len(starts) else 0xFFFFFFFF
   if st<=va<en:return name
  return None
 rows=[]
 for proc,method in sorted(methods.items(),key=lambda z:z[1]['vtable_index']):
  index=method['vtable_index'];offset=base+index*4
  patterns=[]
  for reg in range(8):
   patterns.append(('call',bytes([0xff,0x90+reg])+offset.to_bytes(4,'little')))
   patterns.append(('jmp',bytes([0xff,0xa0+reg])+offset.to_bytes(4,'little')))
  patterns.extend([('call',bytes([0xff,0x94,0x24])+offset.to_bytes(4,'little')),('jmp',bytes([0xff,0xa4,0x24])+offset.to_bytes(4,'little'))])
  refs=[]
  for kind,pat in patterns:
   for pos in scan_pattern(text,pat):
    va=pe.OPTIONAL_HEADER.ImageBase+textsec.VirtualAddress+(pos)
    fileoff=textsec.PointerToRawData+pos
    ins=list(md.disasm(raw[fileoff:fileoff+8],va))
    if not ins:continue
    x=ins[0]
    if x.mnemonic!=kind or f'+ {hex(offset)}' not in x.op_str.lower():continue
    refs.append({'va':f'0x{va:08X}','kind':kind,'operand':x.op_str,'owner_procedure':owner(va)})
  refs.sort(key=lambda x:int(x['va'],16))
  t=temps[proc]
  rows.append({'procedure':proc,'method_table_index':index,'method_table_entry_va':f'0x{0x415D00+index*4:08X}','predicted_internal_vtable_byte_offset':f'0x{offset:03X}','offset_mapping':'inferred base 0x700 + 4*method_table_index; anchored by indices 33 and 37','native_indirect_refs':refs,'native_indirect_call_count':sum(x['kind']=='call' for x in refs),'native_indirect_jump_count':sum(x['kind']=='jmp' for x in refs),'direct_named_callers':t['direct_named_callers'],'named_callsite_line_count':len(t['named_callsite_lines'])})
 return {'format':'AUD-990-rodadas-builder-vtable-slot-reference-scan-v1','status':'EIGHT_BUILDER_SLOT_REFERENCE_SCAN_COMPLETE','binary_sha256':sha,'text_section':{'va':f'0x{pe.OPTIONAL_HEADER.ImageBase+textsec.VirtualAddress:08X}','raw_size':textsec.SizeOfRawData},'offset_mapping':{'formula':'0x700 + 4 * method_table_index','base':'0x700','anchors':[{'method_table_index':i,'observed_vtable_byte_offset':f'0x{o:03X}'} for i,o in ANCHORS.items()],'confidence':'inferred from two independently observed call offsets; predicted offsets for other six are not independently anchored'},'counts':{'registered_builders':len(rows),'native_indirect_call_refs':sum(x['native_indirect_call_count'] for x in rows),'native_indirect_jump_refs':sum(x['native_indirect_jump_count'] for x in rows),'builders_with_native_indirect_call_refs':sum(bool(x['native_indirect_call_count']) for x in rows),'builders_without_native_indirect_call_refs':sum(not x['native_indirect_call_count'] for x in rows)},'methods':rows,'limitations':['The predicted offsets for the six uncalled methods depend on the inferred linear mapping anchored by the two observed calls at indices 33 and 37.','Absence of an indirect call instruction at a predicted slot is not proof of runtime unreachability; dynamic dispatch, aliases or other call mechanisms may exist.','Direct named BAS caller inventory is used as a separate corroborating layer.','No application code or database was executed.']}
def main():
 p=argparse.ArgumentParser()
 for n in ('binary','source','method-table','templates','out-json','out-csv'):p.add_argument('--'+n,type=Path,required=True)
 a=p.parse_args();r=audit(a.binary,a.source,a.method_table,a.templates)
 a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2,ensure_ascii=True)+'\n',encoding='utf-8')
 with a.out_csv.open('w',encoding='utf-8-sig',newline='') as f:
  w=csv.DictWriter(f,fieldnames=['procedure','method_table_index','method_table_entry_va','predicted_internal_vtable_byte_offset','native_indirect_call_count','native_indirect_jump_count','direct_named_callers','named_callsite_line_count','native_indirect_refs'])
  w.writeheader()
  for x in r['methods']:
   y=dict(x);y['direct_named_callers']=';'.join(y['direct_named_callers']);y['native_indirect_refs']=json.dumps(y['native_indirect_refs'],sort_keys=True)
   w.writerow({k:y[k] for k in w.fieldnames})
 print(json.dumps({'status':r['status'],'counts':r['counts'],'offset_base':r['offset_mapping']['base']},indent=2))
if __name__=='__main__':main()
