from __future__ import annotations
import argparse,csv,hashlib,json,re,struct
from pathlib import Path
import pefile
from capstone import Cs,CS_ARCH_X86,CS_MODE_32
PE_SHA='73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3'
ADO_SHA='057843d205760d3cb4d2fce367647c3a850ccbf882cb33ecdcbcee5db9e95b62'
BSTRS={'standard_prefix':0x4213A0,'standard_suffix':0x421480,'guaranteed_prefix':0x4216AC,'guaranteed_subquery_prefix':0x421708,'guaranteed_alias_suffix':0x421790,'guaranteed_tail':0x4217C0}
EXPECTED={
'Proc_15_27_4C1B80':'standard','Proc_15_28_4C31C0':'standard','Proc_15_29_4C4800':'standard','Proc_15_30_4C5E40':'standard',
'Proc_15_31_4C7480':'guaranteed','Proc_15_32_4C8C10':'guaranteed','Proc_15_33_4CA3A0':'guaranteed','Proc_15_34_4CBB30':'guaranteed'}
def load(p):return json.loads(Path(p).read_text(encoding='utf-8-sig'))
def parse_table(path,table):
 s=Path(path).read_text(encoding='utf-8-sig')
 m=re.search(r'CREATE TABLE \[dbo\]\.\['+re.escape(table)+r'\]\s*\((.*?)\)\s+ON \[PRIMARY\]',s,re.I|re.S)
 if not m:raise ValueError(table+' DDL missing')
 cols={}
 for line in m.group(1).splitlines():
  x=re.match(r'\s*\[([^\]]+)\]\s+(?:\[[^\]]+\]\.)?\[([^\]]+)\](?:\(([^)]*)\))?\s*(.*?)\s*$',line)
  if x:
   name,typ,size,tail=x.groups()
   cols[name]={'type':typ.lower(),'size':size,'nullable':not bool(re.search(r'\bNOT NULL\b',tail,re.I)),'identity':bool(re.search(r'\bIDENTITY\s*\(',tail,re.I))}
 defaults={}
 for name,val,col in re.findall(r'ALTER TABLE \[dbo\]\.\['+re.escape(table)+r'\]\s+ADD\s+CONSTRAINT\s+\[([^\]]+)\]\s+DEFAULT\s+\((.*?)\)\s+FOR\s+\[([^\]]+)\]',s,re.I):
  defaults[col]={'constraint':name,'value':val.strip()}
 return {'columns':cols,'defaults':defaults,'primary_key':(re.search(r'CONSTRAINT \[PK_Rodadas\]\s+PRIMARY KEY CLUSTERED\s*\(\s*\[([^\]]+)\]',m.group(0),re.I|re.S).group(1) if re.search(r'CONSTRAINT \[PK_Rodadas\]\s+PRIMARY KEY CLUSTERED\s*\(\s*\[([^\]]+)\]',m.group(0),re.I|re.S) else None),'unique_constraint':bool(re.search(r'\bUNIQUE\b',m.group(0),re.I)),'column_count':len(cols),'default_count':len(defaults),'ddl_text':m.group(0)}
def decode_bstr(raw,pe,va):
 off=pe.get_offset_from_rva(va-pe.OPTIONAL_HEADER.ImageBase)
 n=struct.unpack_from('<I',raw,off-4)[0]
 if n>4096 or n%2:raise ValueError(f'invalid BSTR length at {va:08X}: {n}')
 return raw[off:off+n].decode('utf-16le')
def ptr_refs(code,start,ptr):
 pat=struct.pack('<I',ptr);out=[];pos=0
 while True:
  pos=code.find(pat,pos)
  if pos<0:break
  out.append(f'0x{start+pos:08X}');pos+=1
 return out
def audit(binary,method_table,symbols,formulas,rodadas_fixture,config_fixture,typelib_fixture,aud943,manifest,field70,id_serialization):
 raw=Path(binary).read_bytes();sha=hashlib.sha256(raw).hexdigest()
 if sha!=PE_SHA:raise ValueError('Sorteio.exe SHA mismatch')
 pe=pefile.PE(data=raw,fast_load=True);md=Cs(CS_ARCH_X86,CS_MODE_32)
 mt=load(method_table);fm=load(formulas);tl=load(typelib_fixture);a943=load(aud943);man=load(manifest);f70=load(field70);iddata=load(id_serialization)
 if mt.get('binary_sha256')!=sha or fm.get('binary_sha256')!=sha:raise ValueError('native audit PE SHA mismatch')
 if tl['source_binary']['sha256']!=ADO_SHA or a943['source_binary']['sha256']!=ADO_SHA:raise ValueError('ADO TypeLib SHA mismatch')
 if man['source_schema_sql_sha256']!='f8a6864aa840367e89f905f5fdaba0541f84f741453465934027d8b3ea1bcc50':raise ValueError('dbBingo schema SHA mismatch')
 if f70['field_mapping']['offset']!='0x70' or f70['field_mapping']['name']!='ID_Rodada':raise ValueError('Me+0x70 ID_Rodada mapping missing')
 members={x['typeinfo_name']:x for x in tl['typeinfos']}
 for name in ['Recordset15_Deprecated','Recordset15']:
  t=members[name];m={(x['name'],x['invkind']):x['vtable_offset'] for x in t['members']}
  if m.get(('Source','PROPERTYPUT'))!='0x0070' or m.get(('Source','PROPERTYGET'))!='0x0074' or m.get(('Open','FUNC'))!='0x00A0':raise ValueError(name+' Source/Open offsets mismatch')
 desc=next(x for x in a943['descriptor_observation']['pointer_fields'] if x['role']=='_Recordset interface IID')
 if desc['target_guid'].lower()!=tl['class_descriptor_interface_iid'].lower():raise ValueError('ADO descriptor interface IID mismatch')
 legacy=next(x for x in a943['typeinfos'] if x['name']=='Recordset15_Deprecated')
 if not any(x['name']=='Source' and x['vtable_offset']=='0x0070' and x['invkind']=='PROPERTYPUT' for x in legacy['members']):raise ValueError('AUD943 Source put mapping mismatch')
 if not any(x['name']=='Open' and x['vtable_offset']=='0x00A0' for x in legacy['members']):raise ValueError('AUD943 Open mapping mismatch')
 rddl=parse_table(rodadas_fixture,'Rodadas');cddl=parse_table(config_fixture,'Rodada_Config')
 for col,typ,nullable in [('Qt_Cartelas','int',False),('Vl_Cartela','money',False),('ID_Rodada','int',False),('Vl_Acumulado','money',False)]:
  c=rddl['columns'].get(col)
  if not c or c['type']!=typ or c['nullable']!=nullable:raise ValueError('Rodadas.'+col+' DDL mismatch')
 if not rddl['columns']['ID_Rodada']['identity'] or rddl['primary_key']!='ID_Rodada':raise ValueError('Rodadas ID identity/PK mismatch')
 for col in ['Vl_Acumulado','Vl_Linha','Vl_Bingo']:
  c=cddl['columns'].get(col)
  if not c or c['type']!='money' or not c['nullable'] or col in cddl['defaults']:raise ValueError('Rodada_Config.'+col+' DDL mismatch')
 if cddl['primary_key'] or cddl['unique_constraint']:raise ValueError('Rodada_Config unexpectedly has PK/UNIQUE in table DDL')
 bstr={k:decode_bstr(raw,pe,v) for k,v in BSTRS.items()}
 expected_text={
 'standard_prefix':'Select Qt_Cartelas * Vl_Cartela as Vl_ArrecRodada, (Select Vl_Acumulado From Rodada_Config) as Vl_Acumulado ',
 'standard_suffix':'From Rodadas Where ID_Rodada = ',
 'guaranteed_prefix':'Select Vl_Linha, Vl_Bingo, Vl_Acumulado, ',
 'guaranteed_subquery_prefix':'(Select Qt_Cartelas * Vl_Cartela From Rodadas Where ID_Rodada = ',
 'guaranteed_alias_suffix':') as Vl_ArrecRodada ',
 'guaranteed_tail':'From Rodada_Config '}
 if bstr!=expected_text:raise ValueError('BSTR query literals mismatch: '+repr(bstr))
 std_query=bstr['standard_prefix']+bstr['standard_suffix']+'__vbaStrI4(Me+0x70)'
 gua_query=bstr['guaranteed_prefix']+bstr['guaranteed_subquery_prefix']+'__vbaStrI4(Me+0x70)'+bstr['guaranteed_alias_suffix']+bstr['guaranteed_tail']
 sym=Path(symbols).read_text(encoding='utf-8-sig',errors='replace')
 starts=sorted((int(m.group(2),16),m.group(1)) for m in re.finditer(r'Public Sub (Proc_15_\d+_[0-9A-Fa-f]{6,8}) Address:\s*([0-9A-Fa-f]{6,8})',sym))
 methods={x['procedure']:x for x in mt['methods']};form={x['procedure']:x for x in fm['formula_variants']};ids={x['procedure']:x for x in iddata['calls']}
 sec=next((x for x in pe.sections if x.Name.startswith(b'.text')),None)
 if sec is None:raise ValueError('.text missing')
 results=[]
 for proc,family in EXPECTED.items():
  m=methods[proc];f=form[proc];idrow=ids[proc];i=next(i for i,x in enumerate(starts) if x[1]==proc);start=starts[i][0];end=starts[i+1][0]
  if start!=int(m['procedure_target_va'],16):raise ValueError(proc+': symbol/method-table start mismatch')
  off=pe.get_offset_from_rva(start-pe.OPTIONAL_HEADER.ImageBase);code=raw[off:off+(end-start)]
  expected_ptrs=([BSTRS['standard_prefix'],BSTRS['standard_suffix']] if family=='standard' else [BSTRS['guaranteed_prefix'],BSTRS['guaranteed_subquery_prefix'],BSTRS['guaranteed_alias_suffix'],BSTRS['guaranteed_tail']])
  refs={}
  for ptr in expected_ptrs:
   hits=ptr_refs(code,start,ptr)
   if len(hits)!=1:raise ValueError(proc+': expected one BSTR reference '+hex(ptr)+', got '+str(len(hits)))
   refs[f'0x{ptr:08X}']=hits
  if any(ptr_refs(code,start,p) for p in set(BSTRS.values())-set(expected_ptrs)):raise ValueError(proc+': unexpected BSTR literal from other query family')
  calls={'Source_PROPERTYPUT':[],'Source_PROPERTYGET':[],'Open':[]}
  for ins in md.disasm(code,start):
   if ins.mnemonic!='call':continue
   op=ins.op_str.lower()
   if re.search(r'\+\s*0x70\b',op):calls['Source_PROPERTYPUT'].append(f'0x{ins.address:08X}')
   if re.search(r'\+\s*0x74\b',op):calls['Source_PROPERTYGET'].append(f'0x{ins.address:08X}')
   if re.search(r'\+\s*0xa0\b',op):calls['Open'].append(f'0x{ins.address:08X}')
  expected_calls={'Source_PROPERTYPUT':2,'Source_PROPERTYGET':1,'Open':1} if family=='standard' else {'Source_PROPERTYPUT':3,'Source_PROPERTYGET':2,'Open':1}
  if {k:len(v) for k,v in calls.items()}!=expected_calls:raise ValueError(proc+': Source/Open vtable call counts mismatch')
  expected_base=('B = computed alias Qt_Cartelas * Vl_Cartela as Vl_ArrecRodada from Rodadas' if family=='standard' else 'G = subquery Qt_Cartelas * Vl_Cartela from Rodadas')
  if idrow['integer_to_bstr_helper']!='__vbaStrI4' or idrow['field_offset']!='0x70' or idrow['semantic_candidate']!='ID_Rodada':raise ValueError(proc+': dynamic ID serialization mismatch')
  if expected_base not in f['base_definition']:raise ValueError(proc+': formula base definition mismatch')
  if 'Rodada_Config.Vl_Acumulado' not in f['state_definition']:raise ValueError(proc+': state field source mismatch')
  inputs=({'B':'Rodadas.Qt_Cartelas * Rodadas.Vl_Cartela (computed alias Vl_ArrecRodada)','A':'Rodada_Config.Vl_Acumulado (scalar subquery)'} if family=='standard' else {'G':'Rodadas.Qt_Cartelas * Rodadas.Vl_Cartela (scalar subquery alias Vl_ArrecRodada)','AL':'Rodada_Config.Vl_Acumulado','LI':'Rodada_Config.Vl_Linha','BI':'Rodada_Config.Vl_Bingo'})
  rows_expected=['Vl_ArrecRodada','Vl_Acumulado'] if family=='standard' else ['Vl_ArrecRodada','Vl_Acumulado','Vl_Linha','Vl_Bingo']
  if f['field_read_order']!=rows_expected:raise ValueError(proc+': field read order mismatch')
  results.append({'procedure':proc,'family':family,'procedure_range':{'start':f'0x{start:08X}','end_exclusive':f'0x{end:08X}'},'bstr_references':refs,'source_vtable_calls':calls,'source_vtable_call_counts':{k:len(v) for k,v in calls.items()},'recordset_field_read_order':f['field_read_order'],'formula_inputs':inputs,'source_query_template':std_query if family=='standard' else gua_query})
 return {'format':'AUD-996-rodadas-recordset-source-query-provenance-v1','status':'EIGHT_RODADAS_SOURCE_QUERIES_AND_INPUT_PROVENANCE_RECONCILED','binary_sha256':sha,'ado_typelib_sha256':ADO_SHA,'ado_interface_member_map':{'typeinfos':[{'name':x['typeinfo_name'],'iid':x['iid']} for x in tl['typeinfos']],'Source_PROPERTYPUT':'0x0070','Source_PROPERTYGET':'0x0074','Open':'0x00A0','class_descriptor_interface_iid':tl['class_descriptor_interface_iid'],'identity_note':'Method offsets are concordant in both Recordset15 TypeInfo views; descriptor IID is _Recordset. Full runtime QueryInterface/inheritance route remains unproven.'},'bstr_literals':{k:{'va':f'0x{BSTRS[k]:08X}','text':v} for k,v in bstr.items()},'source_query_families':{'standard':std_query,'guaranteed':gua_query},'ddl_crosswalk':{'Rodadas':{'column_count':rddl['column_count'],'primary_key':'ID_Rodada','ID_Rodada':rddl['columns']['ID_Rodada'],'Qt_Cartelas':rddl['columns']['Qt_Cartelas'],'Vl_Cartela':rddl['columns']['Vl_Cartela'],'Vl_Acumulado':rddl['columns']['Vl_Acumulado']},'Rodada_Config':{'column_count':cddl['column_count'],'primary_key_present':cddl['primary_key'],'unique_constraint_present':cddl['unique_constraint'],'default_count':cddl['default_count'],'Vl_Acumulado':cddl['columns']['Vl_Acumulado'],'Vl_Linha':cddl['columns']['Vl_Linha'],'Vl_Bingo':cddl['columns']['Vl_Bingo']}},'counts':{'builders':len(results),'standard_builders':4,'guaranteed_builders':4,'bstr_literals':len(BSTRS),'source_property_put_calls':sum(x['source_vtable_call_counts']['Source_PROPERTYPUT'] for x in results),'source_property_get_calls':sum(x['source_vtable_call_counts']['Source_PROPERTYGET'] for x in results),'recordset_open_calls':sum(x['source_vtable_call_counts']['Open'] for x in results),'formula_input_symbols':4},'methods':results,'field_origin_conclusions':{'B':'computed alias Qt_Cartelas * Vl_Cartela from dbo.Rodadas; Vl_ArrecRodada is not a physical column.','A':'dbo.Rodada_Config.Vl_Acumulado; not dbo.Rodadas.Vl_Acumulado.','LI':'dbo.Rodada_Config.Vl_Linha.','BI':'dbo.Rodada_Config.Vl_Bingo.'},'runtime_risks':['Rodada_Config.Vl_Acumulado, Vl_Linha and Vl_Bingo are nullable and have no DEFAULT in the snapshot DDL; runtime handling of NULL during Currency conversion is not established.','The standard query uses a scalar subquery SELECT Vl_Acumulado FROM Rodada_Config without WHERE/TOP/aggregate. Zero rows yields NULL; multiple rows cause a SQL Server scalar-subquery cardinality error.','The guaranteed query uses FROM Rodada_Config without a WHERE clause and the table DDL has no PK/UNIQUE constraint. A one-row configuration invariant is not enforced by this DDL extract.','The physical dbo.Rodadas.Vl_Acumulado column is money NOT NULL with default 0, but it is not the source of A in these eight builders.'],'limitations':['The schema is the read-only dbBingo snapshot dated 2026-12-24; it is not proof of the live production database schema.','The SQL is reconstructed from static BSTR literals and native Recordset Source/Open callsites; no runtime values or database rows are available.','The Recordset TypeInfo member offsets are corroborated, but the descriptor IID is _Recordset; the exact QueryInterface/inheritance route is not proven here.','No SQL was executed and no database was connected.']}
def main():
 p=argparse.ArgumentParser()
 for n in ('binary','method-table','symbols','formulas','rodadas-ddl','config-ddl','typelib','aud943','manifest','field70','id-serialization','out-json','out-csv'):p.add_argument('--'+n,type=Path,required=True)
 a=p.parse_args();r=audit(a.binary,a.method_table,a.symbols,a.formulas,a.rodadas_ddl,a.config_ddl,a.typelib,a.aud943,a.manifest,a.field70,a.id_serialization)
 a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2,ensure_ascii=True)+'\n',encoding='utf-8')
 with a.out_csv.open('w',encoding='utf-8-sig',newline='') as f:
  w=csv.DictWriter(f,fieldnames=['procedure','family','source_query_template','recordset_field_read_order','source_property_put_calls','source_property_get_calls','recordset_open_calls','formula_inputs']);w.writeheader()
  for x in r['methods']:
   w.writerow({'procedure':x['procedure'],'family':x['family'],'source_query_template':x['source_query_template'],'recordset_field_read_order':';'.join(x['recordset_field_read_order']),'source_property_put_calls':';'.join(x['source_vtable_calls']['Source_PROPERTYPUT']),'source_property_get_calls':';'.join(x['source_vtable_calls']['Source_PROPERTYGET']),'recordset_open_calls':';'.join(x['source_vtable_calls']['Open']),'formula_inputs':json.dumps(x['formula_inputs'],sort_keys=True)})
 print(json.dumps({'status':r['status'],'counts':r['counts'],'field_origin_conclusions':r['field_origin_conclusions']},indent=2))
if __name__=='__main__':main()

