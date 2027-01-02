from __future__ import annotations
import argparse,csv,hashlib,json,re,struct
from pathlib import Path
import pefile
from capstone import Cs,CS_ARCH_X86,CS_MODE_32
SHA='73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3'
HELPER=0x004D89D0
NAMES={
'Proc_15_27_4C1B80':'CalcValoresPadraoOLD',
'Proc_15_28_4C31C0':'CalcValoresPadraoComIR',
'Proc_15_29_4C4800':'CalcValoresPadraoSemIR',
'Proc_15_30_4C5E40':'CalcValoresPadraoSemIR_ate_26122001',
'Proc_15_31_4C7480':'CalcValoresPremioGarantido',
'Proc_15_32_4C8C10':'CalcValoresPremioGarantidoComIR',
'Proc_15_33_4CA3A0':'CalcValoresPremioGarantidoSemIR',
'Proc_15_34_4CBB30':'CalcValoresPremioGarantidoSemIR_ate_26122001'}
def audit(binary,method_table,bas_path,symbols_path):
 raw=Path(binary).read_bytes();sha=hashlib.sha256(raw).hexdigest()
 if sha!=SHA:raise ValueError('PE SHA mismatch')
 pe=pefile.PE(data=raw,fast_load=True);sec=next((s for s in pe.sections if s.Name.startswith(b'.text')),None)
 if sec is None:raise ValueError('.text missing')
 text=raw[sec.PointerToRawData:sec.PointerToRawData+sec.SizeOfRawData];base=pe.OPTIONAL_HEADER.ImageBase+sec.VirtualAddress
 md=Cs(CS_ARCH_X86,CS_MODE_32)
 mt=json.loads(Path(method_table).read_text(encoding='utf-8-sig'))
 if mt.get('binary_sha256')!=sha:raise ValueError('AUD-986 PE hash mismatch')
 bas=Path(bas_path).read_text(encoding='utf-8-sig',errors='replace')
 symbols=Path(symbols_path).read_text(encoding='utf-8-sig',errors='replace')
 if not re.search(r'Object:\s+modVBGuard[\s\S]{0,200}Public Sub Proc_16_0_4D89D0 Address:\s*4D89D0',symbols):raise ValueError('Proc_16_0 not registered under modVBGuard in symbol inventory')
 all_starts=[]
 for m in re.finditer(r'Public Sub (Proc_15_\d+_[0-9A-Fa-f]{6,8}) Address:\s*([0-9A-Fa-f]{6,8})',symbols):
  all_starts.append((int(m.group(2),16),m.group(1)))
 all_starts.sort()
 if len(all_starts)<9:raise ValueError('insufficient Proc_15 symbol boundaries')
 rows=[]
 for proc,expected in NAMES.items():
  entry=next((x for x in mt['methods'] if x['procedure']==proc),None)
  if not entry:raise ValueError('missing method '+proc)
  start=int(entry['procedure_target_va'],16)
  end=next((va for va,name in all_starts if va>start),None)
  if end is None:raise ValueError('missing next method boundary '+proc)
  hits=[]
  for pos in range(len(text)-5):
   if text[pos]!=0xE8:continue
   call_va=base+pos;target=call_va+5+struct.unpack_from('<i',text,pos+1)[0]
   if target==HELPER and start<=call_va<end:
    ins=list(md.disasm(raw[sec.PointerToRawData+pos:sec.PointerToRawData+pos+5],call_va))
    hits.append({'callsite_va':f'0x{call_va:08X}','target_va':f'0x{target:08X}','instruction':ins[0].mnemonic+' '+ins[0].op_str if ins else 'E8 rel32'})
  decl=re.search(r'(?m)^Public Sub '+re.escape(proc)+r'\s*(?:\r?\n)',bas)
  if not decl:raise ValueError('missing BAS procedure '+proc)
  end_decl=re.search(r'(?m)^End Sub\s*$',bas[decl.end():])
  if not end_decl:raise ValueError('unterminated BAS procedure '+proc)
  body=bas[decl.start():decl.end()+end_decl.end()]
  lines=body.splitlines()
  name_lines=[(i,x) for i,x in enumerate(lines) if '"'+expected+'"' in x]
  if len(name_lines)!=1:raise ValueError(proc+': expected exactly one error-name literal, got '+str(len(name_lines)))
  ni,nline=name_lines[0]
  if not any('frmSorteioRandomico' in x for x in lines[ni+1:ni+4]):raise ValueError(proc+': missing form context after error-name literal')
  if not any('Proc_004D89D0(' in x for x in lines[ni+1:ni+8]):raise ValueError(proc+': error-name literal is not passed to guard helper')
  prior=[x.strip() for x in lines[max(0,ni-12):ni] if 'GoTo loc_' in x]
  level=[x.strip() for x in lines[max(0,ni-4):ni] if re.search(r'var_4\s*=\s*&H(?:72|73)\b',x,re.I)]
  if not prior or not level:raise ValueError(proc+': no preceding normal-flow bypass / error-handler state evidence')
  rows.append({'procedure':proc,'expected_name':expected,'procedure_range':{'start':f'0x{start:08X}','end_exclusive':f'0x{end:08X}'},'native_modvbguard_call_count':len(hits),'native_modvbguard_calls':hits,'decompiler_name_literal_line':nline.strip(),'decompiler_form_context':next(x.strip() for x in lines[ni+1:ni+4] if 'frmSorteioRandomico' in x),'decompiler_guard_helper_context':next(x.strip() for x in lines[ni+1:ni+8] if 'Proc_004D89D0(' in x),'preceding_normal_flow_bypass':prior[-1],'error_handler_state':level[-1],'classification':'ERROR_HANDLER_CONTEXT_METADATA_NOT_DYNAMIC_DISPATCH'})
  if len(hits)!=1:raise ValueError(proc+': expected one native direct call to modVBGuard helper, got '+str(len(hits)))
 return {'format':'AUD-994-rodadas-builder-error-context-helper-vs-dispatch-v1','status':'EIGHT_BUILDER_ERROR_CONTEXT_CALLS_RECONCILED','binary_sha256':sha,'helper':{'va':f'0x{HELPER:08X}','symbol':'Proc_16_0_4D89D0','module':'modVBGuard','symbol_source':'Sorteio/decompile/Sorteio.txt'},'counts':{'builders':len(rows),'native_guard_calls':sum(x['native_modvbguard_call_count'] for x in rows),'builders_with_guard_call':sum(bool(x['native_modvbguard_call_count']) for x in rows),'name_literals_passed_as_error_context':sum(x['classification']=='ERROR_HANDLER_CONTEXT_METADATA_NOT_DYNAMIC_DISPATCH' for x in rows)},'methods':rows,'interpretation':['Each builder has one direct native E8 rel32 call to modVBGuard.','In each decompiled procedure, the corresponding procedure-name literal follows a normal-flow GoTo bypass and an error-handler state assignment, then is paired with frmSorteioRandomico and Proc_004D89D0.','The literals are therefore classified as error-context metadata; they are not evidence that the builders are invoked by name.','This audit does not identify the runtime dispatch slots for the six builders not selected by Proc_15_24.'],'limitations':['Control-flow interpretation uses the decompiler BAS listing correlated with native direct-call addresses.','The audit does not prove absence of all possible indirect callers or dynamic invocations elsewhere.','No application code or database was executed.']}
def main():
 p=argparse.ArgumentParser()
 for n in ('binary','method-table','bas','symbols','out-json','out-csv'):p.add_argument('--'+n,type=Path,required=True)
 a=p.parse_args();r=audit(a.binary,a.method_table,a.bas,a.symbols)
 a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2,ensure_ascii=True)+'\n',encoding='utf-8')
 with a.out_csv.open('w',encoding='utf-8-sig',newline='') as f:
  w=csv.DictWriter(f,fieldnames=['procedure','expected_name','procedure_start','procedure_end_exclusive','native_guard_call_count','native_guard_calls','decompiler_name_literal_line','decompiler_form_context','decompiler_guard_helper_context','preceding_normal_flow_bypass','error_handler_state','classification'])
  w.writeheader()
  for x in r['methods']:
   w.writerow({'procedure':x['procedure'],'expected_name':x['expected_name'],'procedure_start':x['procedure_range']['start'],'procedure_end_exclusive':x['procedure_range']['end_exclusive'],'native_guard_call_count':x['native_modvbguard_call_count'],'native_guard_calls':json.dumps(x['native_modvbguard_calls']),'decompiler_name_literal_line':x['decompiler_name_literal_line'],'decompiler_form_context':x['decompiler_form_context'],'decompiler_guard_helper_context':x['decompiler_guard_helper_context'],'preceding_normal_flow_bypass':x['preceding_normal_flow_bypass'],'error_handler_state':x['error_handler_state'],'classification':x['classification']})
 print(json.dumps({'status':r['status'],'counts':r['counts']},indent=2))
if __name__=='__main__':main()
