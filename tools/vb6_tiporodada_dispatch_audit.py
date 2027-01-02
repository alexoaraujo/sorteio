from __future__ import annotations
import argparse,csv,json,struct
from pathlib import Path
import pefile
from capstone import Cs,CS_ARCH_X86,CS_MODE_32

EXPECTED_SHA='73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3'
LABEL_VAS={0:0x0041BF38,1:0x0041BF48,2:0x0041BF60,3:0x0041BF74,4:0x0041BF9C}
EXPECTED_LABELS={0:'Teste',1:'Especial',2:'Padrão',3:'Prêmio Garantido',4:'Especial (Prêmio Garantido)'}
CALLS={0x004C130A:0x784,0x004C1322:0x784,0x004C136F:0x794,0x004C1387:0x794}
def load(p):return json.loads(Path(p).read_text(encoding='utf-8-sig'))
def disasm(pe,raw,md,start,end):
 off=pe.get_offset_from_rva(start-pe.OPTIONAL_HEADER.ImageBase)
 return list(md.disasm(raw[off:off+end-start],start))
def at(ins,va):
 x=next((z for z in ins if z.address==va),None)
 if x is None:raise ValueError(f'missing instruction at {va:08X}')
 return x
def bstr(pe,raw,va):
 off=pe.get_offset_from_rva(va-pe.OPTIONAL_HEADER.ImageBase)
 n=struct.unpack_from('<I',raw,off-4)[0]
 return raw[off:off+n].decode('utf-16le','replace')
def audit(binary,source_path,method_table_path,templates_path):
 raw=Path(binary).read_bytes();pe=pefile.PE(data=raw,fast_load=True);md=Cs(CS_ARCH_X86,CS_MODE_32)
 import hashlib
 sha=hashlib.sha256(raw).hexdigest()
 if sha!=EXPECTED_SHA:raise ValueError('PE SHA mismatch')
 caller=disasm(pe,raw,md,0x004C1220,0x004C1392)
 read=at(caller,0x004C127E)
 if read.mnemonic!='mov' or read.op_str.lower()!='ecx, dword ptr [eax + 0x78]':raise ValueError('TipoRodada member read mismatch')
 checks=[at(caller,0x004C1293),at(caller,0x004C129C),at(caller,0x004C12A9)]
 if [(x.mnemonic,x.op_str.lower()) for x in checks]!=[('cmp','dword ptr [ebp - 0xf4], 2'),('cmp','dword ptr [ebp - 0xf4], 2'),('cmp','dword ptr [ebp - 0xf4], 4')]:
  raise ValueError('TipoRodada compare sequence mismatch')
 branches=[at(caller,0x004C129A),at(caller,0x004C12A3),at(caller,0x004C12B0)]
 if [(x.mnemonic,int(x.op_str,16)) for x in branches]!=[('je',0x004C12C6),('jle',0x004C138D),('jle',0x004C132A)]:
  raise ValueError('TipoRodada branch targets mismatch')
 call_rows=[]
 for va,offset in CALLS.items():
  x=at(caller,va)
  if x.mnemonic!='call' or f'+ {hex(offset)}' not in x.op_str.lower():raise ValueError(f'vtable call mismatch at {va:08X}: {x.op_str}')
  proc='Proc_15_29_4C4800' if offset==0x784 else 'Proc_15_33_4CA3A0'
  call_rows.append({'call_va':f'0x{va:08X}','vtable_byte_offset':f'0x{offset:03X}','target_procedure':proc,'tipo_rodada_range':'2' if offset==0x784 else '3..4'})
 helper=disasm(pe,raw,md,0x004872C0,0x00487638)
 cmp4=at(helper,0x00487332);ja=at(helper,0x00487339);jump=at(helper,0x00487345)
 if cmp4.op_str.lower()!='dword ptr [ebp - 0xe8], 4' or ja.mnemonic!='ja' or int(ja.op_str,16)!=0x004873BF:
  raise ValueError('TipoRodada label helper range check mismatch')
 if jump.mnemonic!='jmp' or jump.op_str.lower()!='dword ptr [eax*4 + 0x48763a]':
  raise ValueError('TipoRodada jump table dispatch mismatch')
 table=[]
 for i in range(5):
  va=0x0048763A+i*4;off=pe.get_offset_from_rva(va-pe.OPTIONAL_HEADER.ImageBase);target=struct.unpack_from('<I',raw,off)[0]
  expected_target=[0x0048734E,0x00487365,0x0048737C,0x00487393,0x004873AA][i]
  if target!=expected_target:raise ValueError(f'jump table index {i} target mismatch')
  table.append({'value':i,'table_entry_va':f'0x{va:08X}','target_va':f'0x{target:08X}','string_va':f'0x{LABEL_VAS[i]:08X}','label':bstr(pe,raw,LABEL_VAS[i])})
 if {x['value']:x['label'] for x in table}!=EXPECTED_LABELS:raise ValueError('TipoRodada numeric label map mismatch')
 src=Path(source_path).read_text(encoding='utf-8-sig',errors='replace')
 def block(name):
  import re
  m=re.search(r'Public Sub '+re.escape(name)+r'\b(.*?)End Sub',src,re.S)
  if not m:raise ValueError('missing source procedure '+name)
  return m.group(1)
 dispatcher_src=block('Proc_15_24_4C1220')
 helper_src=block('Proc_5_2_4872C0')
 decompiler_conditions=[x.strip() for x in dispatcher_src.splitlines() if 'var_D8' in x and ('If ' in x or 'if ' in x)]
 if not any('var_D8 = 0' in x for x in decompiler_conditions) or sum('var_D8 <= 0' in x for x in decompiler_conditions)<2:
  raise ValueError('expected decompiler branch pseudocode mismatch not found')
 if 'If Me > 0 Then GoTo loc_004873BF' not in helper_src:
  raise ValueError('expected helper decompiler guard mismatch not found')
 mt=load(method_table_path);t=load(templates_path)
 if mt.get('binary_sha256')!=EXPECTED_SHA or t.get('binary_sha256')!=EXPECTED_SHA:raise ValueError('cross-audit binary SHA mismatch')
 mt_by={x['procedure']:x for x in mt['methods']};t_by={x['procedure']:x for x in t['calls']}
 mappings=[]
 for proc,offset,index in [('Proc_15_29_4C4800',0x784,33),('Proc_15_33_4CA3A0',0x794,37)]:
  if mt_by[proc]['vtable_index']!=index:raise ValueError(proc+' method-table index mismatch')
  if t_by[proc]['direct_named_callers']!=['Proc_15_24_4C1220'] or len(t_by[proc]['named_callsite_lines'])!=2:
   raise ValueError(proc+' direct named caller mismatch')
  mappings.append({'procedure':proc,'method_pointer_table_index':index,'method_pointer_table_entry_va':f'0x{0x415D00+index*4:08X}','proc15_24_internal_vtable_byte_offset':f'0x{offset:03X}','direct_named_callsite_count':2})
 return {
  'format':'AUD-989-tiporodada-formula-dispatch-v1',
  'status':'TIPORODADA_DISPATCH_TO_TWO_FORMULA_BUILDERS_CONFIRMED',
  'binary_sha256':sha,
  'selector':{'member':'TipoRodada','form_offset':'0x78','field_identity_source':'AUD-929','numeric_labels':table},
  'dispatch_rules':[
   {'condition':'TipoRodada == 2','label':'Padrão','procedure':'Proc_15_29_4C4800','formula_family':'CalcValoresPadraoSemIR','vtable_byte_offset':'0x784','callsite_vas':['0x004C130A','0x004C1322']},
   {'condition':'3 <= TipoRodada <= 4','labels':['Prêmio Garantido','Especial (Prêmio Garantido)'],'procedure':'Proc_15_33_4CA3A0','formula_family':'CalcValoresPremioGarantidoSemIR','vtable_byte_offset':'0x794','callsite_vas':['0x004C136F','0x004C1387']},
   {'condition':'TipoRodada < 2 OR TipoRodada > 4','result':'no formula builder call in Proc_15_24'}
  ],
  'native_branch_checks':[
   {'va':'0x004C1293','instruction':'cmp [ebp-0xF4], 2'},
   {'va':'0x004C129A','instruction':'je 0x004C12C6'},
   {'va':'0x004C129C','instruction':'cmp [ebp-0xF4], 2'},
   {'va':'0x004C12A3','instruction':'jle 0x004C138D'},
   {'va':'0x004C12A9','instruction':'cmp [ebp-0xF4], 4'},
   {'va':'0x004C12B0','instruction':'jle 0x004C132A'}
  ],
  'method_table_crosswalk':mappings,
  'decompiler_mismatch':{'proc15_24_source_conditions':decompiler_conditions,'proc5_2_source_guard':'If Me > 0 Then GoTo loc_004873BF','native_proc5_2_guard':'cmp [ebp-0xE8], 4; ja 0x004873BF','assessment':'The decompiled BAS loses the native immediates 2/4 in Proc_15_24 and 4 in Proc_5_2. Use native comparisons for numeric dispatch semantics.'},
  'notes':['Proc_15_24 has two callsites per selected formula helper because a secondary 0x8003 test selects between duplicate calls to the same vtable byte offset; it does not select a different formula builder.','The internal vtable byte offsets 0x784/0x794 are distinct from the separate AUD-986 method-pointer-table indices 33/37. The crosswalk is by procedure identity, not arithmetic equivalence.','TipoRodada is distinct from StatusRodada: Me+0x78 is TipoRodada (AUD-929), while Me+0x7C is StatusRodada (AUD-946).','The six other formula builders remain registered in the method-pointer table, but this dispatcher has direct calls only to Proc_15_29 and Proc_15_33.','No SQL was executed and no database was connected.']
 }
def main():
 p=argparse.ArgumentParser()
 p.add_argument('--binary',type=Path,required=True);p.add_argument('--source',type=Path,required=True)
 p.add_argument('--method-table',type=Path,required=True);p.add_argument('--templates',type=Path,required=True)
 p.add_argument('--out-json',type=Path,required=True);p.add_argument('--out-csv',type=Path,required=True)
 a=p.parse_args();r=audit(a.binary,a.source,a.method_table,a.templates)
 a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2,ensure_ascii=True)+'\n',encoding='utf-8')
 with a.out_csv.open('w',encoding='utf-8-sig',newline='') as f:
  w=csv.DictWriter(f,fieldnames=['tipo_rodada_condition','labels','procedure','formula_family','vtable_byte_offset','callsite_vas','method_pointer_table_index'])
  w.writeheader()
  for x in r['dispatch_rules']:
   if 'procedure' not in x:continue
   m=next(z for z in r['method_table_crosswalk'] if z['procedure']==x['procedure'])
   w.writerow({'tipo_rodada_condition':x['condition'],'labels':';'.join(x.get('labels',[x.get('label','')])), 'procedure':x['procedure'],'formula_family':x['formula_family'],'vtable_byte_offset':x['vtable_byte_offset'],'callsite_vas':';'.join(x['callsite_vas']),'method_pointer_table_index':m['method_pointer_table_index']})
 print(json.dumps({'status':r['status'],'selector':r['selector']['member'],'dispatch_rules':len(r['dispatch_rules']),'method_table_crosswalk':len(r['method_table_crosswalk'])},indent=2))
if __name__=='__main__':main()
