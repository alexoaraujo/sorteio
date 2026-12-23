#!/usr/bin/env python3
"""Structural VB6 error-flow inventory; deliberately omits all authorization and Variant values."""
import argparse,csv,hashlib,json,pathlib,re
SOURCE_SIZE=353773
SOURCE_SHA256='92caed55e8045fa91b78a396617c31eb873f6d4ca52839caf03d56f2942a12be'
PROC_RE=re.compile(r"^Private\s+(?:Sub|Function)\s+([^ (]+).*?'([0-9A-F]{6,8})",re.I)
INS_RE=re.compile(r'^\s*loc_([0-9A-F]{8}):\s+([0-9A-F]+)\s+(.+?)\s*$',re.I)
BR_RE=re.compile(r'^(j[a-z]+|call)\s+(?:loc_)?([0-9A-F]{6,8})h?\b',re.I)
def main():
 ap=argparse.ArgumentParser(); ap.add_argument('--input',required=True,type=pathlib.Path); ap.add_argument('--out',required=True,type=pathlib.Path); a=ap.parse_args()
 raw=a.input.read_bytes(); digest=hashlib.sha256(raw).hexdigest(); assert len(raw)==SOURCE_SIZE and digest==SOURCE_SHA256,'source identity mismatch'
 lines=raw.decode('utf-8',errors='replace').splitlines(); procs=[]; current=None
 for n,line in enumerate(lines,1):
  pm=PROC_RE.match(line)
  if pm:
   current={'name':pm.group(1),'entry':pm.group(2).upper().zfill(8),'start_line':n,'instructions':[]}; procs.append(current)
  if current is None: continue
  im=INS_RE.match(line)
  if im:
   rest=im.group(3).split(';',1)[0].strip(); parts=rest.split(None,1); mnemonic=parts[0].lower(); operands=parts[1].strip() if len(parts)>1 else ''
   current['instructions'].append({'line':n,'va':im.group(1).upper(),'bytes':im.group(2).upper(),'mnemonic':mnemonic,'operands':operands,'comment':line.split(';',1)[1].strip() if ';' in line else ''})
  if line.strip()=='End Sub' or line.strip()=='End Function': current=None
 rows=[]; branch_refs=[]
 for proc in procs:
  ins=proc['instructions']; on=[x for x in ins if '__vbaOnError' in x['comment']]; resume=[x for x in ins if '__vbaResume' in x['comment']]; hr=[x for x in ins if '__vbaHresultCheckObj' in x['comment']]; end=[x for x in ins if '__vbaEnd' in x['comment']]; excepts=[x for x in ins if '__vbaExceptHandler' in x['comment']]
  for i,x in enumerate(ins):
   m=re.fullmatch(r'(?:loc_)?([0-9A-F]{6,8})h?',x['operands'],re.I) if x['mnemonic'].startswith('j') or x['mnemonic']=='call' else None
   if m and x['mnemonic'].startswith('j'): branch_refs.append({'procedure':proc['name'],'site':x['va'],'mnemonic':x['mnemonic'],'target':m.group(1).upper().zfill(8)})
  resume_modes=[]
  for x in resume:
   idx=ins.index(x); prior=ins[idx-1] if idx else None
   mode=(prior['operands'].strip().rstrip('hH').upper() if prior and prior['mnemonic']=='push' else 'unresolved')
   resume_modes.append({'site':x['va'],'prior_push':mode})
  def operand_address(x, pattern):
   m=re.search(pattern,x['operands'],re.I)
   return m.group(1).upper() if m else 'unresolved'
  except_targets=[operand_address(x,r'([0-9A-F]{8})h?') for x in excepts]
  onerror_slots=[operand_address(x,r'\[([0-9A-F]{8})h?\]') for x in on]
  resume_slots=[operand_address(x,r'\[([0-9A-F]{8})h?\]') for x in resume]
  rows.append({'procedure':proc['name'],'entry':proc['entry'],'instruction_count':len(ins),
   'exception_handler_registration_count':len(excepts),'exception_handler_sites':','.join(x['va'] for x in excepts),
   'exception_handler_targets':','.join(except_targets),'onerror_registration_count':len(on),
   'onerror_sites':','.join(x['va'] for x in on),'onerror_iat_slots':','.join(onerror_slots),
   'resume_call_count':len(resume),'resume_sites_and_modes':';'.join(x['site']+':'+x['prior_push'] for x in resume_modes),
   'resume_iat_slots':';'.join(resume_slots),'hresult_check_count':len(hr),
   'hresult_check_first':hr[0]['va'] if hr else '', 'vba_end_count':len(end)})
 assert len([r for r in rows if r['onerror_registration_count']])==7
 assert all(r['exception_handler_registration_count']==1 and r['exception_handler_targets']=='0040C696' for r in rows)
 assert all(r['onerror_registration_count']==1 and r['onerror_iat_slots']=='004010F8' and r['resume_call_count']==2 for r in rows)
 assert all(r['resume_iat_slots']=='0040107C;0040107C' for r in rows)
 assert all(set(x['prior_push'] for x in [{'prior_push':s.split(':',1)[1]} for s in r['resume_sites_and_modes'].split(';')])=={'FFFFFFFE','FFFFFFFF'} for r in rows if r['onerror_registration_count'])
 out=a.out.resolve(); out.mkdir(parents=True,exist_ok=False)
 with (out/'procedure-error-flow.csv').open('w',newline='',encoding='utf-8') as f:
  w=csv.DictWriter(f,fieldnames=list(rows[0])); w.writeheader(); w.writerows(rows)
 main=next(p for p in procs if p['entry']=='00489B40'); by_va={x['va']:x for x in main['instructions']}
 required=('0048CF0D','0048CF12','0048CF2B','0048CF31','0048CF37','0048CF3E','0048CF40','0048CF47','0048CF4D','0048CF54','0048CF5A','0048D0DE','0048D0E0','0048D0EF','0048D0F1')
 assert all(x in by_va for x in required)
 assert by_va['0048CF0D']['mnemonic']=='call' and by_va['0048CF0D']['operands']=='004D89D0h'
 assert by_va['0048CF12']['operands']=='var_1A0, eax' and by_va['0048CF2B']['operands']=='eax, var_1A0' and by_va['0048CF31']['operands']=='var_2D0, eax'
 assert by_va['0048CF37']['operands']=='var_2D0, 00000003h' and by_va['0048CF40']['operands']=='var_2D0, 00000004h' and by_va['0048CF4D']['operands']=='var_2D0, 00000005h'
 assert by_va['0048CF47']['operands']=='0048D0D7h' and by_va['0048CF54']['operands']=='0048D0E8h' and by_va['0048CF5A']['operands']=='0048D0F7h'
 assert by_va['0048D0DE']['operands']=='FFFFFFFEh' and by_va['0048D0EF']['operands']=='FFFFFFFFh'
 control_slice={'opaque_callee_call_site':'0048CF0D','opaque_callee_target':'004D89D0','opaque_return_value_register':'EAX','return_value_storage_chain':['0048CF12: var_1A0 = EAX','0048CF2B: EAX = var_1A0','0048CF31: var_2D0 = EAX'],'branch_discriminators':[{'compare_site':'0048CF37','comparison':'var_2D0 == 3','branch_site':'0048CF3E','branch_target':'0048CF64'},{'compare_site':'0048CF40','comparison':'var_2D0 == 4','branch_site':'0048CF47','branch_target':'0048D0D7'},{'compare_site':'0048CF4D','comparison':'var_2D0 == 5','branch_site':'0048CF54','branch_target':'0048D0E8'}],'resume_paths':[{'entry':'0048D0D7','push_site':'0048D0DE','opaque_mode':'FFFFFFFE','resume_call':'0048D0E0'},{'entry':'0048D0E8','push_site':'0048D0EF','opaque_mode':'FFFFFFFF','resume_call':'0048D0F1'}],'default_exit_jump':'0048D0F7','interpretation':'Opaque callee result controls branch selection; numeric discriminators and Resume arguments are recorded as raw control-flow values only. No meaning is assigned to the callee or values.'}
 summary={'status':'PASS_BASSENHAMES_ERROR_FLOW_STRUCTURE','semantic_status':'STRUCTURAL_ONLY_NO_AUTHORIZATION_OR_VARIANT_VALUES','main_control_flow_slice':control_slice,'source':{'size':len(raw),'sha256':digest,'line_count':len(lines)},'procedure_count':len(rows),'procedures_with_vb_onerror':sum(r['onerror_registration_count']>0 for r in rows),'procedures_with_two_resume_modes':sum(r['resume_call_count']==2 for r in rows),'total_exception_handler_registrations':sum(r['exception_handler_registration_count'] for r in rows),'shared_exception_handler_targets':sorted({x for r in rows for x in r['exception_handler_targets'].split(',')}),'total_onerror_registrations':sum(r['onerror_registration_count'] for r in rows),'shared_onerror_iat_slots':sorted({x for r in rows for x in r['onerror_iat_slots'].split(',')}),'total_resume_calls':sum(r['resume_call_count'] for r in rows),'shared_resume_iat_slots':sorted({x for r in rows for x in r['resume_iat_slots'].split(';')}),'total_hresult_checks':sum(r['hresult_check_count'] for r in rows),'total_vba_end_calls':sum(r['vba_end_count'] for r in rows),'branch_reference_count':len(branch_refs),'main_resume_entry_branch_refs':[x for x in branch_refs if x['target'] in ('0048D0D7','0048D0E8')],'main_proc0':next(r for r in rows if r['entry']=='00489B40'),'procedure_rows':rows,'scope':'Per-procedure static helper inventory; branch targets are recorded but no exception semantics or authorization payloads are inferred.'}
 (out/'summary.json').write_text(json.dumps(summary,indent=2)+'\n',encoding='utf-8'); print(json.dumps({k:v for k,v in summary.items() if k!='procedure_rows'},indent=2))
if __name__=='__main__':main()
