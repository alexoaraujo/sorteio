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
   current['instructions'].append({'line':n,'va':im.group(1).upper(),'mnemonic':mnemonic,'operands':operands,'comment':line.split(';',1)[1].strip() if ';' in line else ''})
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
  rows.append({'procedure':proc['name'],'entry':proc['entry'],'instruction_count':len(ins),'exception_handler_registration_count':len(excepts),'onerror_registration_count':len(on),'onerror_sites':','.join(x['va'] for x in on),'resume_call_count':len(resume),'resume_sites_and_modes':';'.join(x['site']+':'+x['prior_push'] for x in resume_modes),'hresult_check_count':len(hr),'hresult_check_first':hr[0]['va'] if hr else '', 'vba_end_count':len(end)})
 assert len([r for r in rows if r['onerror_registration_count']])==7
 assert all(r['onerror_registration_count']==1 and r['resume_call_count']==2 for r in rows if r['onerror_registration_count'])
 assert all(set(x['prior_push'] for x in [{'prior_push':s.split(':',1)[1]} for s in r['resume_sites_and_modes'].split(';')])=={'FFFFFFFE','FFFFFFFF'} for r in rows if r['onerror_registration_count'])
 out=a.out.resolve(); out.mkdir(parents=True,exist_ok=False)
 with (out/'procedure-error-flow.csv').open('w',newline='',encoding='utf-8') as f:
  w=csv.DictWriter(f,fieldnames=list(rows[0])); w.writeheader(); w.writerows(rows)
 summary={'status':'PASS_BASSENHAMES_ERROR_FLOW_STRUCTURE','semantic_status':'STRUCTURAL_ONLY_NO_AUTHORIZATION_OR_VARIANT_VALUES','source':{'size':len(raw),'sha256':digest,'line_count':len(lines)},'procedure_count':len(rows),'procedures_with_vb_onerror':sum(r['onerror_registration_count']>0 for r in rows),'procedures_with_two_resume_modes':sum(r['resume_call_count']==2 for r in rows),'total_onerror_registrations':sum(r['onerror_registration_count'] for r in rows),'total_resume_calls':sum(r['resume_call_count'] for r in rows),'total_hresult_checks':sum(r['hresult_check_count'] for r in rows),'total_vba_end_calls':sum(r['vba_end_count'] for r in rows),'branch_reference_count':len(branch_refs),'main_resume_entry_branch_refs':[x for x in branch_refs if x['target'] in ('0048D0D7','0048D0E8')],'main_proc0':next(r for r in rows if r['entry']=='00489B40'),'procedure_rows':rows,'scope':'Per-procedure static helper inventory; branch targets are recorded but no exception semantics or authorization payloads are inferred.'}
 (out/'summary.json').write_text(json.dumps(summary,indent=2)+'\n',encoding='utf-8'); print(json.dumps({k:v for k,v in summary.items() if k!='procedure_rows'},indent=2))
if __name__=='__main__':main()




