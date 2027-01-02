from __future__ import annotations
import argparse,csv,hashlib,json
from pathlib import Path

EXPECTED_SHA='73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3'
GLOBAL_BSTR='0x004DC094'
METHODS={
 'Proc_15_29_4C4800':{
  'aud985_formulas':{'Vl_Linha':'0.20 * (0.65 * base)','Vl_Bingo':'0.79 * (0.65 * base)','Vl_Acumulado':'current Vl_Acumulado + 0.01 * (0.65 * base)','Vl_IR':'0','Vl_Meta':'0.10 * (0.35 * base)','Vl_Clube':'0.07 * (0.35 * base)','Vl_ReceitaBruta':'base Vl_ArrecRodada'},
  'expressions':{
   'Vl_Linha':'0.20*(0.65*B)',
   'Vl_Bingo':'0.79*(0.65*B)',
   'Vl_Acumulado':'A+0.01*(0.65*B)',
   'Vl_IR':'0',
   'Vl_Meta':'0.10*(0.35*B)',
   'Vl_Clube':'0.07*(0.35*B)',
   'Vl_ReceitaBruta':'B'
  },
  'base':'B = computed alias (Qt_Cartelas * Vl_Cartela) as Vl_ArrecRodada from Rodadas',
  'state':'A = Rodada_Config.Vl_Acumulado via scalar subquery'
 },
 'Proc_15_33_4CA3A0':{
  'aud985_formulas':{'Vl_Linha':'max(current Rodada_Config.Vl_Linha, 0.20 * (0.65 * derived base))','Vl_Bingo':'max(current Rodada_Config.Vl_Bingo, 0.79 * (0.65 * derived base))','Vl_Acumulado':'current Rodada_Config.Vl_Acumulado + 0.01 * (0.65 * derived base)'},
  'expressions':{
   'Vl_Linha':'MAX(LI,0.20*(0.65*G))',
   'Vl_Bingo':'MAX(BI,0.79*(0.65*G))',
   'Vl_Acumulado':'AL+0.01*(0.65*G)'
  },
  'base':'G = (SELECT Qt_Cartelas * Vl_Cartela FROM Rodadas WHERE ID_Rodada = Me+0x70)',
  'state':'AL/LI/BI = Rodada_Config.Vl_Acumulado/Vl_Linha/Vl_Bingo'
 }
}

def load(path):
 return json.loads(Path(path).read_text(encoding='utf-8-sig'))

def audit(templates_path,formulas_path,field70_path,id_path,execute_path,global_path):
 t=load(templates_path);f=load(formulas_path);field=load(field70_path)
 iddata=load(id_path);execute=load(execute_path);globaldata=load(global_path)
 for name,data in [('AUD984',t),('AUD985',f),('AUD960',field),('AUD957',iddata),('AUD955',execute),('AUD956',globaldata)]:
  sha=data.get('binary_sha256') or data.get('binary',{}).get('sha256')
  if sha!=EXPECTED_SHA:
   raise ValueError(name+' binary SHA mismatch')
 mapping=field['field_mapping']
 if mapping['offset']!='0x70' or mapping['name']!='ID_Rodada' or mapping['status']!='CONFIRMED_FOR_SHARED_METHOD_POINTER_TABLE':
  raise ValueError('Me+0x70 is not confirmed as ID_Rodada by AUD960')
 t_by={x['procedure']:x for x in t['calls']}
 f_by={x['procedure']:x for x in f['methods']}
 id_by={x['procedure']:x for x in iddata['calls']}
 e_by={x['procedure']:x for x in execute['calls']}
 results=[]
 for proc,spec in METHODS.items():
  tc=t_by[proc];fc=f_by[proc];ic=id_by[proc];ec=e_by[proc]
  if tc['dynamic_id_field']!='ID_Rodada' or tc['dynamic_id_offset']!='0x70':
   raise ValueError(proc+': AUD984 dynamic key mismatch')
  if ic['integer_to_bstr_helper']!='__vbaStrI4' or ic['field_offset']!='0x70' or ic['semantic_candidate']!='ID_Rodada':
   raise ValueError(proc+': AUD957 Long-to-BSTR mismatch')
  if ec['command_text_origin']['origin']!='GLOBAL_POINTER_SLOT' or ec['command_text_origin']['source_va']!=GLOBAL_BSTR:
   raise ValueError(proc+': AUD955 CommandText global origin mismatch')
  gc=next((x for x in globaldata['calls'] if x['call_va']==tc['execute_call_va']),None)
  if gc is None or gc['global_slot']!=GLOBAL_BSTR or gc['producer_helper']!='__vbaStrCat' or gc['store_va']!=tc['final_global_store_va']:
   raise ValueError(proc+': AUD956 final global writer mismatch')
  if fc['currency_formulas']!=spec['aud985_formulas']:
   raise ValueError(proc+': formula map differs from AUD985')
  fields=tc['assignment_fields']
  if fields!=list(spec['expressions']):
   raise ValueError(proc+': SQL assignment order mismatch')
  if [x['field'] for x in tc['currency_conversions']]!=fields:
   raise ValueError(proc+': currency BSTR conversion order mismatch')
  expected_conversion='__vbaStrCy -> rtcReplace(",", ".")'
  if any(x['conversion']!=expected_conversion for x in tc['currency_conversions']):
   raise ValueError(proc+': currency BSTR locale-normalization chain mismatch')
  sql=tc['sql_template']
  for index,field_name in enumerate(fields,1):
   expr=spec['expressions'][field_name]
   replacement="rtcReplace(__vbaStrCy("+expr+"), ',', '.')"
   sql=sql.replace('<currency_'+str(index)+'>',replacement)
  sql=sql.replace('<ID_Rodada>','__vbaStrI4(Me+0x70)')
  if '<currency_' in sql or '<ID_Rodada>' in sql:
   raise ValueError(proc+': unresolved SQL template placeholder')
  results.append({
   'procedure':proc,
   'context_label':tc['context_label'],
   'base_definition':spec['base'],
   'state_definition':spec['state'],
   'assignment_fields':fields,
   'symbolic_bstr_sql':sql,
   'currency_serialization':'__vbaStrCy(expression) followed by rtcReplace(",", ".")',
   'id_serialization':'__vbaStrI4(Me+0x70)',
   'id_semantic_name':'ID_Rodada',
   'global_bstr_slot':GLOBAL_BSTR,
   'final_global_store_va':tc['final_global_store_va'],
   'connection_execute_call_va':tc['execute_call_va'],
   'execute_interface':ec['typelib_interface'],
   'execute_iid':ec['typelib_iid'],
   'execute_slot':ec['typelib_slot'],
   'strcat_count':tc['strcat_count']
  })
 return {
  'format':'AUD-987-active-rodadas-final-sql-bstr-expression-v1',
  'status':'ACTIVE_RODADAS_FINAL_SQL_BSTR_EXPRESSIONS_RECONCILED',
  'binary_sha256':EXPECTED_SHA,
  'counts':{
   'symbolic_sql_expressions':2,
   'currency_values_serialized':10,
   'execute_calls_reconciled':2,
   'global_bstr_final_stores':2,
   'confirmed_id_rodada_fields':2
  },
  'global_bstr_slot':GLOBAL_BSTR,
  'methods':results,
  'limitations':[
   'These are symbolic BSTR expression trees, not literal runtime SQL strings; currency values and rounding depend on runtime data and VB6 Currency conversion.',
   'MAX operations in the guaranteed-prize path occur in VB6 before string serialization; MAX is explanatory notation and is not emitted as a SQL function.',
   'The ID_Rodada semantic name is confirmed by AUD960; the native source value is the Long at Me+0x70 converted by __vbaStrI4.',
   'No SQL was executed and no database was connected.'
  ]
 }

def main():
 parser=argparse.ArgumentParser()
 parser.add_argument('--templates',type=Path,required=True)
 parser.add_argument('--formulas',type=Path,required=True)
 parser.add_argument('--field70',type=Path,required=True)
 parser.add_argument('--id',type=Path,required=True)
 parser.add_argument('--execute',type=Path,required=True)
 parser.add_argument('--global-writer',type=Path,required=True)
 parser.add_argument('--out-json',type=Path,required=True)
 parser.add_argument('--out-csv',type=Path,required=True)
 args=parser.parse_args()
 result=audit(args.templates,args.formulas,args.field70,args.id,args.execute,args.global_writer)
 args.out_json.parent.mkdir(parents=True,exist_ok=True)
 args.out_json.write_text(json.dumps(result,indent=2,ensure_ascii=True)+'\n',encoding='utf-8')
 with args.out_csv.open('w',encoding='utf-8-sig',newline='') as stream:
  writer=csv.DictWriter(stream,fieldnames=['procedure','context_label','base_definition','state_definition','assignment_fields','symbolic_bstr_sql','global_bstr_slot','final_global_store_va','connection_execute_call_va','execute_interface','execute_iid','execute_slot','strcat_count'])
  writer.writeheader()
  for method in result['methods']:
   row=dict(method)
   row['assignment_fields']=';'.join(row['assignment_fields'])
   writer.writerow({key:row[key] for key in writer.fieldnames})
 print(json.dumps({'status':result['status'],'counts':result['counts'],'global_bstr_slot':result['global_bstr_slot']},indent=2))

if __name__=='__main__':
 main()
