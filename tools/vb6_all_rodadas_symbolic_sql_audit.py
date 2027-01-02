from __future__ import annotations
import argparse,csv,json,re
from pathlib import Path
def load(p):return json.loads(Path(p).read_text(encoding='utf-8-sig'))
def build_sql(template,fields,formulas):
 sql=template
 for i,field in enumerate(fields,1):
  token=f'<currency_{i}>'
  if token not in sql:raise ValueError(f'missing {token}')
  sql=sql.replace(token,f"rtcReplace(__vbaStrCy({formulas[field]}), ',', '.')",1)
 if '<ID_Rodada>' not in sql:raise ValueError('missing dynamic ID placeholder')
 sql=sql.replace('<ID_Rodada>','__vbaStrI4(Me+0x70)')
 if re.search(r'<currency_\d+>|<ID_Rodada>',sql):raise ValueError('unresolved SQL placeholder')
 return sql
def audit(templates_path,formulas_path,suffix_path,active_path,dispatch_path,slot_scan_path):
 t=load(templates_path);f=load(formulas_path);s=load(suffix_path);a=load(active_path);d=load(dispatch_path);v=load(slot_scan_path)
 hashes={x.get('binary_sha256') for x in (t,f,s,a,d,v)}
 if len(hashes)!=1 or None in hashes:raise ValueError('cross-audit binary SHA mismatch')
 t_by={x['procedure']:x for x in t['calls']};f_by={x['procedure']:x for x in f['formula_variants']};s_by={x['procedure']:x for x in s['calls'] if x['kind']=='UPDATE_RODADAS_SUFFIX'};a_by={x['procedure']:x for x in a['methods']};v_by={x['procedure']:x for x in v['methods']}
 dispatch={x['procedure']:x for x in d['dispatch_rules'] if 'procedure' in x}
 results=[]
 for proc,temp in t_by.items():
  formula=f_by[proc];suffix=s_by[proc];slot=v_by[proc]
  if temp['assignment_fields']!=list(formula['field_formulas']):raise ValueError(proc+': formula/SQL field order mismatch')
  if len(temp['currency_conversions'])!=len(temp['assignment_fields']):raise ValueError(proc+': Currency conversion count mismatch')
  if suffix['dynamic_field_offset']!='0x70' or suffix['dynamic_field_semantic']!='ID_Rodada (AUD-960)' or suffix['suffix_literal']!='Where Id_Rodada = ':raise ValueError(proc+': ID_Rodada suffix proof mismatch')
  if suffix['final_global_store']['store_call_va']!=temp['final_global_store_va']:raise ValueError(proc+': global BSTR final store mismatch')
  if slot['method_table_index']!=formula['method_table_index']:raise ValueError(proc+': method table index mismatch')
  sql=build_sql(temp['sql_template'],temp['assignment_fields'],formula['field_formulas'])
  active=proc in a_by
  if active and a_by[proc]['symbolic_bstr_sql']!=sql:raise ValueError(proc+': active symbolic SQL differs from AUD987')
  rule=dispatch.get(proc)
  results.append({
   'procedure':proc,'context_label':temp['context_label'],'method_table_index':formula['method_table_index'],
   'owner_form':temp['owner_form'],'assignment_fields':temp['assignment_fields'],
   'formula_family':'guaranteed' if formula['kind']=='guaranteed' else 'standard',
   'field_formulas':formula['field_formulas'],'symbolic_bstr_sql':sql,
   'currency_values_serialized':len(temp['currency_conversions']),
   'currency_conversion':'__vbaStrCy -> rtcReplace(",", ".")',
   'dynamic_id':'__vbaStrI4(Me+0x70)','dynamic_id_semantic':'ID_Rodada',
   'execute_call_va':temp['execute_call_va'],'final_global_store_va':temp['final_global_store_va'],
   'strcat_count':temp['strcat_count'],'suffix_proof_call_va':suffix['dynamic_concat_call_va'],
   'direct_named_callers':temp['direct_named_callers'],
   'native_indirect_call_count':slot['native_indirect_call_count'],
   'observed_internal_dispatch_offset':slot['observed_internal_dispatch_offset'],
   'dispatch_slot_status':slot['dispatch_slot_status'],
   'dispatch_condition':rule['condition'] if rule else 'no direct Proc_15_24 dispatch identified',
   'active_sql_crosscheck':'AUD-987 exact match' if active else 'not in active-only AUD-987 scope'
  })
 return {'format':'AUD-991-all-eight-rodadas-symbolic-sql-v1','status':'ALL_EIGHT_RODADAS_SYMBOLIC_SQL_EXPRESSIONS_RECONCILED','binary_sha256':next(iter(hashes)),'counts':{'symbolic_sql_expressions':len(results),'seven_field_updates':sum(len(x['assignment_fields'])==7 for x in results),'three_field_updates':sum(len(x['assignment_fields'])==3 for x in results),'currency_values_serialized':sum(x['currency_values_serialized'] for x in results),'active_sql_exact_crosschecks':sum(x['active_sql_crosscheck']=='AUD-987 exact match' for x in results),'suffix_proofs':len(results),'registered_method_slots':len(results)},'methods':results,'limitations':['All eight expressions are symbolic BSTR SQL; runtime Currency values, locale conversion results and ID_Rodada are not substituted.','AUD-987 exact-string crosschecks cover only Proc_15_29 and Proc_15_33; the other six are assembled from AUD-984 native templates plus AUD-988 native formula maps and AUD-983 suffix proofs.','Six methods have no direct named caller in the BAS; their object-vtable dispatch slots remain unmapped in corrected AUD-990, so no absence-of-indirect-reference claim is made.','MAX expressions in guaranteed methods are VB6 pre-serialization floors, not SQL MAX functions.','No SQL was executed and no database was connected.']}
def main():
 p=argparse.ArgumentParser()
 for n in ('templates','formulas','suffix','active','dispatch','slot-scan','out-json','out-csv'):p.add_argument('--'+n,type=Path,required=True)
 x=p.parse_args();r=audit(x.templates,x.formulas,x.suffix,x.active,x.dispatch,x.slot_scan)
 x.out_json.parent.mkdir(parents=True,exist_ok=True);x.out_json.write_text(json.dumps(r,indent=2,ensure_ascii=True)+'\n',encoding='utf-8')
 with x.out_csv.open('w',encoding='utf-8-sig',newline='') as f:
  w=csv.DictWriter(f,fieldnames=['procedure','context_label','method_table_index','formula_family','assignment_fields','symbolic_bstr_sql','currency_values_serialized','dynamic_id','execute_call_va','final_global_store_va','direct_named_callers','native_indirect_call_count','observed_internal_dispatch_offset','dispatch_slot_status','dispatch_condition','active_sql_crosscheck'])
  w.writeheader()
  for row in r['methods']:
   q=dict(row);q['assignment_fields']=';'.join(q['assignment_fields']);q['direct_named_callers']=';'.join(q['direct_named_callers'])
   w.writerow({k:q[k] for k in w.fieldnames})
 print(json.dumps({'status':r['status'],'counts':r['counts']},indent=2))
if __name__=='__main__':main()
