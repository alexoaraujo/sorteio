from __future__ import annotations
import argparse,csv,hashlib,json,re,struct
from pathlib import Path
import pefile
from capstone import Cs,CS_ARCH_X86,CS_MODE_32
PE_SHA='73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3'
BSTRS={0x421B70:'UPDATE Rodada_Config Set Rodada_Config.Vl_Acumulado = Rodadas.Vl_Acumulado ',0x421C0C:'FROM Rodada_Config, Rodadas ',0x421C4C:'WHERE Rodadas.ID_Rodada = '}
PROC='Proc_15_35_4CD2C0'
def load(p):return json.loads(Path(p).read_text(encoding='utf-8-sig'))
def decode_bstr(raw,pe,va):
 off=pe.get_offset_from_rva(va-pe.OPTIONAL_HEADER.ImageBase);n=struct.unpack_from('<I',raw,off-4)[0]
 if n>4096 or n%2:raise ValueError('invalid BSTR length')
 return raw[off:off+n].decode('utf-16le')
def parse_table(path,table):
 s=Path(path).read_text(encoding='utf-8-sig')
 m=re.search(r'CREATE TABLE \[dbo\]\.\['+table+r'\]\s*\((.*?)\)\s+ON \[PRIMARY\]',s,re.I|re.S)
 if not m:raise ValueError(table+' DDL missing')
 cols={}
 for line in m.group(1).splitlines():
  x=re.match(r'\s*\[([^\]]+)\]\s+(?:\[[^\]]+\]\.)?\[([^\]]+)\](?:\(([^)]*)\))?\s*(.*?)\s*$',line)
  if x:
   name,typ,size,tail=x.groups();cols[name]={'type':typ.lower(),'nullable':not bool(re.search(r'\bNOT NULL\b',tail,re.I)),'identity':bool(re.search(r'\bIDENTITY\s*\(',tail,re.I))}
 defs={c:v.strip() for v,c in re.findall(r'ALTER TABLE \[dbo\]\.\['+table+r'\]\s+ADD\s+CONSTRAINT\s+\[[^\]]+\]\s+DEFAULT\s+\((.*?)\)\s+FOR\s+\[([^\]]+)\]',s,re.I)}
 pk=re.search(r'CONSTRAINT \[PK_Rodadas\]\s+PRIMARY KEY CLUSTERED\s*\(\s*\[([^\]]+)\]',m.group(0),re.I|re.S)
 return {'columns':cols,'defaults':defs,'has_pk':bool(re.search(r'\bPRIMARY\s+KEY\b',m.group(0),re.I)),'primary_key_field':pk.group(1) if pk else None,'has_unique':bool(re.search(r'\bUNIQUE\b',m.group(0),re.I))}
def audit(binary,symbols,bas,iat_csv,connection_typelib,field70,dispatch,rodadas_ddl,config_ddl):
 raw=Path(binary).read_bytes();sha=hashlib.sha256(raw).hexdigest()
 if sha!=PE_SHA:raise ValueError('PE SHA mismatch')
 pe=pefile.PE(data=raw,fast_load=True);md=Cs(CS_ARCH_X86,CS_MODE_32)
 sym=Path(symbols).read_text(encoding='utf-8-sig',errors='replace')
 starts=sorted((int(m.group(2),16),m.group(1)) for m in re.finditer(r'Public Sub (Proc_15_\d+_[0-9A-Fa-f]{6,8}) Address:\s*([0-9A-Fa-f]{6,8})',sym))
 i=next(i for i,x in enumerate(starts) if x[1]==PROC);start=starts[i][0];end=starts[i+1][0]
 if start!=0x4CD2C0:raise ValueError('Proc_15_35 start mismatch')
 off=pe.get_offset_from_rva(start-pe.OPTIONAL_HEADER.ImageBase);code=raw[off:off+(end-start)]
 bstr={}
 for va,expected in BSTRS.items():
  got=decode_bstr(raw,pe,va)
  if got!=expected:raise ValueError(f'BSTR {va:08X} mismatch: {got!r}')
  hits=[];pos=0;pat=struct.pack('<I',va)
  while True:
   pos=code.find(pat,pos)
   if pos<0:break
   hits.append(f'0x{start+pos:08X}');pos+=1
  if len(hits)!=1:raise ValueError(f'BSTR reference count {va:08X} = {len(hits)}')
  bstr[f'0x{va:08X}']={'text':got,'code_reference':hits[0]}
 ins={x.address:x for x in md.disasm(code,start)}
 iat={}
 with Path(iat_csv).open(encoding='utf-8-sig',newline='') as f:
  for row in csv.DictReader(f):iat[int(row['iat_va'],16)]=row['import_name']
 expected_helpers={0x4012B8:'__vbaStrCopy',0x401084:'__vbaStrCat',0x401358:'__vbaStrMove',0x401024:'__vbaStrI4'}
 for va,name in expected_helpers.items():
  if iat.get(va)!=name:raise ValueError(f'IAT helper mismatch at {va:08X}: {iat.get(va)}')
 helper_calls={0x4CD74D:(0x4012B8,'__vbaStrCopy'),0x4CD766:(0x401084,'__vbaStrCat'),0x4CD773:(0x401358,'__vbaStrMove'),0x4CD78C:(0x401084,'__vbaStrCat'),0x4CD797:(0x401358,'__vbaStrMove'),0x4CD7A5:(0x401024,'__vbaStrI4'),0x4CD7B7:(0x401084,'__vbaStrCat'),0x4CD7C4:(0x401358,'__vbaStrMove')}
 for va,(iat_va,name) in helper_calls.items():
  x=ins.get(va)
  if not x or x.mnemonic!='call' or x.op_str.lower()!=f'dword ptr [0x{iat_va:x}]':raise ValueError(f'{name} callsite mismatch at {va:08X}')
 required={
  0x4CD729:('cmp','dword ptr [edx + 0x78], 2'),
  0x4CD72D:('je','0x4cd73c'),
  0x4CD732:('cmp','dword ptr [eax + 0x78], 3'),
  0x4CD736:('jne','0x4cd8ab'),
  0x4CD858:('call','dword ptr [ecx + 0x40]')}
 for va,(mn,op) in required.items():
  x=ins.get(va)
  if not x or x.mnemonic!=mn or x.op_str.lower()!=op:raise ValueError(f'branch/call instruction mismatch at {va:08X}')
 extra={
  0x4CD7E4:('cmp','dword ptr [0x4dc0a8], 0'),
  0x4CD7A1:('mov','ecx, dword ptr [eax + 0x70]'),
  0x4CD821:('mov','dword ptr [ebp - 0x3c], 0x80020004'),
  0x4CD828:('mov','dword ptr [ebp - 0x44], 0xa'),
  0x4CD83C:('push','-1'),
  0x4CD842:('mov','edx, dword ptr [0x4dc094]')}
 for va,(mn,op) in extra.items():
  x=ins.get(va)
  if not x or x.mnemonic!=mn or x.op_str.lower()!=op:raise ValueError(f'execute argument/global mismatch at {va:08X}')
 conn=load(connection_typelib);f70=load(field70);disp=load(dispatch)
 ex=next(x for x in conn['interface']['methods'] if x['name']=='Execute')
 if ex['native_byte_offset']!='0x40' or ex['parameters'][0]['type']!='BSTR':raise ValueError('Connection15.Execute TypeLib mapping mismatch')
 if conn['source_binary']['sha256']!='057843d205760d3cb4d2fce367647c3a850ccbf882cb33ecdcbcee5db9e95b62':raise ValueError('ADO TypeLib SHA mismatch')
 if f70['field_mapping']['offset']!='0x70' or f70['field_mapping']['name']!='ID_Rodada':raise ValueError('Me+0x70 mapping mismatch')
 if disp['selector']['form_offset']!='0x78' or disp['selector']['member']!='TipoRodada':raise ValueError('Me+0x78 mapping mismatch')
 labels={x['value']:x['label'] for x in disp['selector']['numeric_labels']}
 if not all(x in labels for x in [2,3,4]):raise ValueError('TipoRodada labels missing')
 rd=parse_table(rodadas_ddl,'Rodadas');cfg=parse_table(config_ddl,'Rodada_Config')
 if rd['columns']['Vl_Acumulado']['type']!='money' or rd['columns']['Vl_Acumulado']['nullable'] or rd['defaults'].get('Vl_Acumulado')!='0':raise ValueError('Rodadas.Vl_Acumulado DDL mismatch')
 if not rd['columns']['ID_Rodada']['identity'] or rd['primary_key_field']!='ID_Rodada':raise ValueError('Rodadas.ID_Rodada identity/PK mismatch')
 if cfg['columns']['Vl_Acumulado']['type']!='money' or not cfg['columns']['Vl_Acumulado']['nullable'] or 'Vl_Acumulado' in cfg['defaults']:raise ValueError('Rodada_Config.Vl_Acumulado DDL mismatch')
 if cfg['has_pk'] or cfg['has_unique']:raise ValueError('unexpected Rodada_Config uniqueness constraint')
 bastext=Path(bas).read_text(encoding='utf-8-sig',errors='replace')
 if 'loc_004CD719: frmSorteioRandomico.Proc_15_23_4BF5E0' not in bastext:raise ValueError('precondition helper call not present in BAS')
 if 'var_28 = "FinalizarVenda"' not in bastext:raise ValueError('FinalizarVenda error context not present in BAS')
 update_literal='UPDATE Rodada_Config Set Rodada_Config.Vl_Acumulado = Rodadas.Vl_Acumulado'
 count=bastext.count(update_literal)
 if count!=1:raise ValueError('expected one BAS writer literal, got '+str(count))
 if re.search(r'INSERT\s+INTO\s+Rodada_Config',bastext,re.I):insert_count=1
 else:insert_count=0
 query=''.join(BSTRS.values())+'__vbaStrI4(Me+0x70)'
 return {'format':'AUD-997-rodada-config-accumulator-sync-writer-v1','status':'RODADA_CONFIG_ACCUMULATOR_SYNC_WRITER_RECONCILED','binary_sha256':sha,'procedure':{'name':PROC,'start_va':'0x004CD2C0','error_context':'FinalizarVenda','precondition_callsite':'0x004CD719','precondition_call':'Proc_15_23_4BF5E0'},'bstr_fragments':bstr,'sql_template':query,'native_builder_steps':[{'va':f'0x{va:08X}','helper':name} for va,(_,name) in helper_calls.items()],'execution':{'callsite_va':'0x004CD858','interface':'Connection15_Deprecated','member':'Execute','vtable_byte_offset':'0x40','command_text_global':'0x004DC094','connection_global':'0x004DC0A8','records_affected_argument':'VT_ERROR / DISP_E_PARAMNOTFOUND (omitted)','options_argument':'-1 (ADO default)','return_type':'_Recordset*'},'branch_gate':{'field':'TipoRodada','form_offset':'0x78','native_checks':[{'va':'0x004CD729','instruction':'cmp [edx+0x78], 2'},{'va':'0x004CD72D','instruction':'je 0x004CD73C'},{'va':'0x004CD732','instruction':'cmp [eax+0x78], 3'},{'va':'0x004CD736','instruction':'jne 0x004CD8AB'}],'executes_for':[{'value':2,'label':labels[2]},{'value':3,'label':labels[3]}],'bypasses_for':[{'value':0,'label':labels[0]},{'value':1,'label':labels[1]},{'value':4,'label':labels[4]}]},'field_mappings':{'Me+0x70':'ID_Rodada','Me+0x78':'TipoRodada'},'write_semantics':{'target':'Rodada_Config.Vl_Acumulado','source':'Rodadas.Vl_Acumulado','from_clause':'Rodada_Config, Rodadas','where':'Rodadas.ID_Rodada = __vbaStrI4(Me+0x70)','join_predicate_between_config_and_rodadas':False,'if_config_rows_multiple':'all Rodada_Config rows are eligible target rows for the selected Rodadas row','if_config_empty':'zero target rows updated'},'ddl_contract':{'Rodadas.ID_Rodada':rd['columns']['ID_Rodada'],'Rodadas.primary_key_field':rd['primary_key_field'],'Rodadas.Vl_Acumulado':{**rd['columns']['Vl_Acumulado'],'default':rd['defaults'].get('Vl_Acumulado')},'Rodada_Config.Vl_Acumulado':cfg['columns']['Vl_Acumulado'],'Rodada_Config.default':cfg['defaults'].get('Vl_Acumulado'),'Rodada_Config.primary_key':cfg['has_pk'],'Rodada_Config.unique_constraint':cfg['has_unique']},'source_scan':{'BAS_update_literal_count':count,'BAS_insert_into_Rodada_Config_literal_count':insert_count,'scope':'Sorteio/decompile/Sorteio.bas only'},'counts':{'native_writer_calls':1,'bstr_fragments':3,'execute_calls':1,'eligible_tipo_rodada_values':2,'bypassed_tipo_rodada_values':3},'runtime_risks':['The sync writer is conditional: only TipoRodada 2 and 3 reach it; TipoRodada 4 bypasses this path even though it uses the guaranteed formula builder in AUD-989.','The position of this sync relative to each formula-builder invocation is not proven; it may refresh the next cycle but is not a universal initialization guarantee.','Rodada_Config has no PK/UNIQUE in the snapshot DDL. The UPDATE has no join predicate to restrict config rows; it updates every config row for the selected Rodadas ID.','No INSERT INTO Rodada_Config literal was found in the decompiled Sorteio.bas; this is a scoped source search, not proof that no external initializer exists.','Rodada_Config.Vl_Linha and Vl_Bingo are not written by this command and remain nullable without defaults.','No SQL was executed and no database was connected.']}
def main():
 p=argparse.ArgumentParser()
 for n in ('binary','symbols','bas','iat','connection-typelib','field70','dispatch','rodadas-ddl','config-ddl','out-json'):p.add_argument('--'+n,type=Path,required=True)
 a=p.parse_args();r=audit(a.binary,a.symbols,a.bas,a.iat,a.connection_typelib,a.field70,a.dispatch,a.rodadas_ddl,a.config_ddl)
 a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2,ensure_ascii=True)+'\n',encoding='utf-8')
 print(json.dumps({'status':r['status'],'branch_gate':r['branch_gate'],'execution':r['execution'],'sql_template':r['sql_template']},indent=2))
if __name__=='__main__':main()
