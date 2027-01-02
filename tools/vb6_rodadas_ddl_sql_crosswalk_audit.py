from __future__ import annotations
import argparse,csv,hashlib,json,re
from pathlib import Path
TABLE_SHA='f8a6864aa840367e89f905f5fdaba0541f84f741453465934027d8b3ea1bcc50'
TYPE_SHA='e0c316dd6c478363d5685daaa19022fb120186dd810f5038eb0c4b8d67f5954a'
def parse_schema(path):
 s=Path(path).read_text(encoding='utf-8-sig')
 m=re.search(r'CREATE TABLE \[dbo\]\.\[Rodadas\]\s*\((.*?)\)\s+ON \[PRIMARY\]',s,re.I|re.S)
 if not m:raise ValueError('dbo.Rodadas DDL not found')
 cols={}
 for line in m.group(1).splitlines():
  x=re.match(r'\s*\[([^\]]+)\]\s+(?:\[[^\]]+\]\.)?\[([^\]]+)\](?:\(([^)]*)\))?\s*(.*?)\s*$',line)
  if x and x.group(1).upper() not in ('PK_RODADAS',):
   name,typ,size,tail=x.groups()
   cols[name]={'type':typ.lower(),'size':size,'nullable':not bool(re.search(r'\bNOT NULL\b',tail,re.I)),'identity':bool(re.search(r'\bIDENTITY\s*\(',tail,re.I))}
 pk=re.search(r'CONSTRAINT \[PK_Rodadas\]\s+PRIMARY KEY CLUSTERED\s*\(\s*\[([^\]]+)\]\s+ASC',m.group(0),re.I|re.S)
 if not pk:raise ValueError('PK_Rodadas clustered key not found')
 defaults={}
 for name,val,col in re.findall(r'ALTER TABLE \[dbo\]\.\[Rodadas\]\s+ADD\s+CONSTRAINT\s+\[([^\]]+)\]\s+DEFAULT\s+\((.*?)\)\s+FOR\s+\[([^\]]+)\]',s,re.I):
  defaults[col]={'constraint':name,'value':val.strip()}
 tm=re.search(r'CREATE TYPE \[dbo\]\.\[TP_FLAG\]\s+FROM\s+\[smallint\]\s+NOT NULL',s,re.I)
 if not tm:raise ValueError('TP_FLAG base type not found')
 return {'columns':cols,'primary_key':pk.group(1),'defaults':defaults,'tp_flag':{'base_type':'smallint','base_nullable':False},'table_ddl_sha256':hashlib.sha256(m.group(0).encode('ascii')).hexdigest(),'default_count':len(defaults)}
def audit(fixture,manifest,sql):
 d=parse_schema(fixture);man=json.loads(Path(manifest).read_text(encoding='utf-8-sig'));q=json.loads(Path(sql).read_text(encoding='utf-8-sig'))
 if man['source_schema_sql_sha256']!=TABLE_SHA:raise ValueError('manifest/source DDL SHA mismatch')
 if q.get('binary_sha256')!='73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3':raise ValueError('AUD991 binary SHA mismatch')
 if len(d['columns'])!=38 or d['default_count']!=22:raise ValueError('Rodadas DDL shape mismatch')
 if d['primary_key']!='ID_Rodada':raise ValueError('unexpected Rodadas PK')
 idcol=d['columns']['ID_Rodada']
 if idcol['type']!='int' or idcol['nullable'] or not idcol['identity']:raise ValueError('ID_Rodada identity contract mismatch')
 if d['tp_flag']!={'base_type':'smallint','base_nullable':False}:raise ValueError('TP_FLAG mismatch')
 expected={
  'Vl_Linha':('money',False,'0'),'Vl_Bingo':('money',False,'0'),'Vl_Acumulado':('money',False,'0'),
  'Vl_IR':('money',True,None),'Vl_Meta':('money',True,None),'Vl_Clube':('money',True,None),'Vl_ReceitaBruta':('money',True,None)}
 for name,(typ,nullable,default) in expected.items():
  c=d['columns'].get(name)
  if not c or c['type']!=typ or c['nullable']!=nullable:raise ValueError(name+': type/nullability mismatch')
  actual=d['defaults'].get(name,{}).get('value')
  if actual!=default:raise ValueError(name+': default mismatch, expected '+str(default)+' got '+str(actual))
 tr=d['columns'].get('TipoRodada')
 if not tr or tr['type']!='tinyint' or tr['nullable'] or d['defaults'].get('TipoRodada',{}).get('value')!='0':raise ValueError('TipoRodada contract mismatch')
 fi=d['columns'].get('Fl_Interrompida')
 if not fi or fi['type']!='tp_flag' or fi['nullable'] or d['defaults'].get('Fl_Interrompida',{}).get('value')!='0':raise ValueError('Fl_Interrompida contract mismatch')
 fv=d['columns'].get('Fl_ValorPremioFixo')
 if not fv or fv['type']!='tp_flag' or not fv['nullable'] or d['defaults'].get('Fl_ValorPremioFixo',{}).get('value')!='0':raise ValueError('Fl_ValorPremioFixo contract mismatch')
 rows=[]
 for m in q['methods']:
  fields=m['assignment_fields']
  if not fields or any(f not in expected for f in fields):raise ValueError(m['procedure']+': unknown SQL assignment field')
  if m['dynamic_id_semantic']!='ID_Rodada':raise ValueError(m['procedure']+': dynamic identifier semantic mismatch')
  for f in fields:
   typ,nullable,default=expected[f]
   rows.append({'procedure':m['procedure'],'field':f,'sql_assignment_family':m['formula_family'],'ddl_type':typ,'ddl_nullable':nullable,'ddl_default':default,'write_semantics':'explicit Currency-derived value; DDL default is not applied by this UPDATE'})
 return {'format':'AUD-995-rodadas-ddl-vs-native-sql-crosswalk-v1','status':'EIGHT_RODADAS_SQL_FIELDS_RECONCILED_TO_DBBINGO_DDL','provenance':{'schema_manifest':'reconstruction/dbBingo-schema-manifest.json','snapshot_date':man['snapshot_date'],'sql_server':man['sql_server'],'source_tables_file_sha256':TABLE_SHA,'source_types_file_sha256':TYPE_SHA,'fixture':str(fixture),'binary_sha256':q['binary_sha256'],'schema_source_mode':man['source_mode']},'table':{'name':'dbo.Rodadas','column_count':len(d['columns']),'default_constraint_count':d['default_count'],'primary_key':d['primary_key'],'primary_key_type':idcol['type'],'primary_key_identity':idcol['identity'],'tp_flag_base_type':d['tp_flag']['base_type']},'counts':{'builders':len(q['methods']),'sql_field_assignments':len(rows),'seven_field_builders':sum(len(x['assignment_fields'])==7 for x in q['methods']),'three_field_builders':sum(len(x['assignment_fields'])==3 for x in q['methods']),'money_not_null_fields':3,'money_nullable_fields':4,'dynamic_id_pk_matches':len(q['methods'])},'key_field_contract':{'ID_Rodada':idcol,'primary_key':d['primary_key'],'sql_predicate_expression':'__vbaStrI4(Me+0x70)','crosscheck':'AUD-960 and AUD-983/991'},'financial_field_contract':{k:{'type':d['columns'][k]['type'],'nullable':d['columns'][k]['nullable'],'default':d['defaults'].get(k)} for k in expected},'control_field_contract':{'TipoRodada':{'type':tr['type'],'nullable':tr['nullable'],'default':d['defaults']['TipoRodada']},'Fl_ValorPremioFixo':{'type':fv['type'],'nullable':fv['nullable'],'default':d['defaults']['Fl_ValorPremioFixo']},'Fl_Interrompida':{'type':fi['type'],'nullable':fi['nullable'],'default':d['defaults']['Fl_Interrompida']}},'field_assignments':rows,'limitations':['The schema is the read-only dbBingo snapshot dated 2026-12-24 in the versioned manifest; it is not proof of the live production database schema.','The source DDL files were external local artifacts; this repository contains only an exact evidence extract for dbo.Rodadas, its 22 defaults and TP_FLAG. Original SHA-256 values are pinned.','SQL UPDATE statements explicitly supply all assigned values; defaults do not substitute for these values.','Nullable DDL fields do not prove that runtime values are NULL or non-NULL.','No check constraint or allowed-value domain for TipoRodada is inferred from its tinyint type. Dispatch values 2, 3 and 4 are native program behavior (AUD-989).','No SQL was executed and no database was connected.']}
def main():
 p=argparse.ArgumentParser()
 for n in ('fixture','manifest','sql','out-json','out-csv'):p.add_argument('--'+n,type=Path,required=True)
 a=p.parse_args();r=audit(a.fixture,a.manifest,a.sql)
 a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2,ensure_ascii=True)+'\n',encoding='utf-8')
 with a.out_csv.open('w',encoding='utf-8-sig',newline='') as f:
  w=csv.DictWriter(f,fieldnames=['procedure','field','sql_assignment_family','ddl_type','ddl_nullable','ddl_default','write_semantics']);w.writeheader();w.writerows(r['field_assignments'])
 print(json.dumps({'status':r['status'],'counts':r['counts'],'table':r['table']},indent=2))
if __name__=='__main__':main()
