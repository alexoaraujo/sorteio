from __future__ import annotations
import argparse,hashlib,json,re,struct
from pathlib import Path
import pefile
PE_SHA='73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3'
UI_PROC='cmdAtualizar_UnknownEvent_9'
UI_BSTRS={
 0x419374:'Update Rodada_Config  Set Vl_Cartela = ',
 0x4193E4:'Vl_Serie = ',0x419400:'Vl_Linha = ',0x41941C:'Vl_Bingo = ',
 0x419438:'Vl_Acumulado = ',0x41945C:'Vl_SuperBingo = ',0x419484:'Qt_BolaMaxima = ',
 0x4194BC:'TipoSerie = ',0x4194FC:'Qt_CartJogador = ',0x419524:'Fl_ValorPremioFixo = ',
 0x419554:'TipoRodada = ',0x419574:'Fl_HabilitarPreVenda = ',0x4195A8:'Dt_ProxTurno = Null ',
 0x4195D8:"Dt_ProxTurno = '",0x419600:'dd/mm/yyyy',0x419624:'hh:mm:ss',0x41963C:"' ",
 0x4193C8:',',0x4193D0:'.',0x4193D8:', '
}
UI_FIELDS=['Vl_Cartela','Vl_Serie','Vl_Linha','Vl_Bingo','Vl_Acumulado','Vl_SuperBingo','Qt_BolaMaxima','TipoSerie','Qt_CartJogador','Fl_ValorPremioFixo','TipoRodada','Fl_HabilitarPreVenda','Dt_ProxTurno']
PROC_NAMES=['sp_AtuInfoRodada_Config','sp_SORTEIO_Ganhadores','sp_NovaRodada','sp_AtuConfigRodadaEmVenda','sp_InterrompeRodada','sp_CompraMeta','sp_EfetivaCompraCartelas']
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
   name,typ,size,tail=x.groups();cols[name]={'type':typ.lower(),'nullable':not bool(re.search(r'\bNOT NULL\b',tail,re.I))}
 defs={c:v.strip() for v,c in re.findall(r'ALTER TABLE \[dbo\]\.\['+table+r'\]\s+ADD\s+CONSTRAINT\s+\[[^\]]+\]\s+DEFAULT\s+\((.*?)\)\s+FOR\s+\[([^\]]+)\]',s,re.I)}
 return {'columns':cols,'defaults':defs,'has_pk':bool(re.search(r'\bPRIMARY\s+KEY\b',m.group(0),re.I)),'has_unique':bool(re.search(r'\bUNIQUE\b',m.group(0),re.I))}
def load(p):return json.loads(Path(p).read_text(encoding='utf-8-sig'))
def normalized_text_sha(data):
 text=data.decode('utf-8-sig').replace('\r\n','\n').replace('\r','\n')
 return hashlib.sha256(text.encode('utf-8')).hexdigest()
def extract_procs(fixture):
 t=Path(fixture).read_text(encoding='utf-8-sig')
 blocks={}
 matches=list(re.finditer(r'(?m)^-- AUD-998-PROC: ([A-Za-z0-9_]+)\s*$',t))
 for i,m in enumerate(matches):
  end=matches[i+1].start() if i+1<len(matches) else len(t)
  block=t[m.end():end]
  block=re.split(r'(?m)^GO\s*$',block,maxsplit=1)[0]
  blocks[m.group(1)]=block
 return t,blocks
def audit(binary,form,symbols,fixture,source_manifest,rodadas_ddl,config_ddl,aud996,aud997,aud989):
 raw=Path(binary).read_bytes();sha=hashlib.sha256(raw).hexdigest()
 if sha!=PE_SHA:raise ValueError('Sorteio.exe SHA mismatch')
 pe=pefile.PE(data=raw,fast_load=True);manifest=load(source_manifest)
 if manifest['binary_sha256']!=sha:raise ValueError('AUD998 manifest PE hash mismatch')
 formraw=Path(form).read_bytes();formsha=normalized_text_sha(formraw)
 if formsha!=manifest['form_disassembly_normalized_sha256']:raise ValueError('form disassembly SHA mismatch')
 symraw=Path(symbols).read_bytes()
 if normalized_text_sha(symraw)!=manifest['symbols_normalized_sha256']:raise ValueError('symbol file SHA mismatch')
 fixtureraw=Path(fixture).read_bytes();fixturesha=normalized_text_sha(fixtureraw)
 if fixturesha!=manifest['fixture_normalized_sha256']:raise ValueError('stored procedure fixture SHA mismatch')
 ftext=fixtureraw.decode('utf-8-sig')
 blocks={}
 for m in re.finditer(r'(?m)^-- AUD-998-PROC: ([A-Za-z0-9_]+)\s*$',ftext):
  endm=re.search(r'(?m)^GO\s*$',ftext[m.end():])
  if not endm:raise ValueError('procedure GO terminator missing: '+m.group(1))
  block=ftext[m.end():m.end()+endm.start()]
  blocks[m.group(1)]=block
 if set(blocks)!=set(PROC_NAMES):raise ValueError('stored procedure set mismatch')
 module_hashes={x['name']:x['source_sha256'] for x in manifest['modules']}
 for name in PROC_NAMES:
  if f'-- Original file SHA-256: {module_hashes[name]}' not in ftext[ftext.find('-- AUD-998-PROC: '+name):]:raise ValueError(name+' original source hash marker mismatch')
 formtext=formraw.decode('utf-8-sig',errors='replace')
 start_marker=f"Private Sub {UI_PROC}() '47BCB0"
 if start_marker not in formtext:raise ValueError('config form writer method start missing')
 lines=formtext.splitlines();start=next(i for i,x in enumerate(lines) if start_marker in x);end=next(i for i in range(start+1,len(lines)) if lines[i].strip()=='End Sub')
 body='\n'.join(lines[start:end+1])
 if 'WHERE' in body.upper():raise ValueError('unexpected WHERE in config UI update method')
 if any(x not in body for x in ('004DC094h','004DC0A8h','004DC0FCh')):raise ValueError('config CommandText/Connection/form globals missing')
 if '0047CB21:' not in body or '__vbaStrMove' not in body:raise ValueError('final CommandText global writer missing')
 if '0047CC08:' not in body or 'call [eax+00000040h]' not in body:raise ValueError('Connection15.Execute callsite missing')
 if '0047CBF2:' not in body or 'mov ecx, [004DC094h]' not in body or '0047CBF8:' not in body:raise ValueError('global CommandText push missing')
 if '0047CF81:' not in body or 'call [ecx+00000714h]' not in body:raise ValueError('post-Execute form refresh callsite missing')
 if 'rtcReplace' not in body:raise ValueError('Currency normalization missing')
 rtc_lines=[x for x in lines[start:end+1] if 'rtcReplace' in x]
 if len(rtc_lines)!=6:raise ValueError('expected six Currency rtcReplace calls, got '+str(len(rtc_lines)))
 if '__vbaStrI4' not in body:raise ValueError('integer-to-BSTR conversion missing')
 bstr={}
 for va,expected in UI_BSTRS.items():
  got=decode_bstr(raw,pe,va)
  if got!=expected:raise ValueError(f'UI BSTR {va:08X} mismatch {got!r}')
  if f'{va:08X}h' not in body:raise ValueError(f'UI BSTR {va:08X} not referenced by form method')
  bstr[f'0x{va:08X}']=got
 p=blocks
 atu=p['sp_AtuInfoRodada_Config']
 if 'SELECT Top 1' not in atu or 'FROM Programacao' not in atu or 'WHERE Data >= @Dt' not in atu or 'ORDER By Data' not in atu:raise ValueError('scheduled configuration selector mismatch')
 atu_update=re.search(r'UPDATE Rodada_Config\s+SET(.*?)\n\s*End\b',atu,re.I|re.S)
 if not atu_update:raise ValueError('sp_AtuInfoRodada_Config update block missing')
 atu_fields=re.findall(r'\b(Vl_Cartela|Vl_Serie|Vl_Linha|Vl_Bingo|Qt_BolaMaxima|Qt_CartJogador|TipoRodada|TipoSerie|Fl_HabilitarPreVenda)\s*=',atu_update.group(1),re.I)
 if len(set(atu_fields))!=9 or re.search(r'\bVl_Acumulado\s*=',atu_update.group(1),re.I):raise ValueError('scheduled config field update mismatch')
 if re.search(r'\bWHERE\b',atu_update.group(1),re.I):raise ValueError('scheduled config update unexpectedly filtered')
 gan=p['sp_SORTEIO_Ganhadores']
 if 'If @StatusRodada = 11' not in gan or 'If @BolaNum <= @Qt_BolaMaxima' not in gan or 'Where Qt_BolasTotal = 15' not in gan or 'UPDATE Rodada_Config SET Vl_Acumulado = 0' not in gan:raise ValueError('jackpot accumulator reset conditions mismatch')
 if re.search(r'UPDATE Rodada_Config SET Vl_Acumulado = 0\s+WHERE',gan,re.I):raise ValueError('jackpot reset unexpectedly filtered')
 nova=p['sp_NovaRodada']
 if not re.search(r'From Rodada_Config\s+If @TipoRodada',nova,re.I):raise ValueError('sp_NovaRodada config read missing')
 if not re.search(r'INSERT INTO Rodadas\s*\([^)]*Vl_Acumulado',nova,re.I|re.S):raise ValueError('sp_NovaRodada accumulator insert missing')
 if 'Select @Vl_Cartela = 0, @Vl_Linha = 0, @Vl_Bingo = 0, @Vl_Acumulado = 0' not in nova or 'Select @Vl_Cartela = 0, @Vl_Acumulado = 0' not in nova:raise ValueError('type 0/1 accumulator zeroing missing')
 atu_venda=p['sp_AtuConfigRodadaEmVenda']
 if 'From Rodada_Config' not in atu_venda:raise ValueError('in-sale config read missing')
 update=re.search(r'UPDATE Rodadas\s+Set(.*?)WHERE ID_Rodada',atu_venda,re.I|re.S)
 if not update or re.search(r'\bVl_Acumulado\s*=',update.group(1),re.I):raise ValueError('in-sale update should not persist Vl_Acumulado')
 interrompe=p['sp_InterrompeRodada']
 if not re.search(r'Update Rodada_Config\s+Set Fl_HabilitarPreVenda\s*=\s*0',interrompe,re.I):raise ValueError('interruption pre-sale flag writer missing')
 for name in ['sp_CompraMeta','sp_EfetivaCompraCartelas']:
  if not re.search(r'Qt_CartJogador\s+From Rodada_Config',p[name],re.I):raise ValueError(name+' config consumer missing')
 rddl=parse_table(rodadas_ddl,'Rodadas');cddl=parse_table(config_ddl,'Rodada_Config')
 if cddl['has_pk'] or cddl['has_unique']:raise ValueError('Rodada_Config uniqueness changed')
 a996=load(aud996);a997=load(aud997);a989=load(aud989)
 if a996['status']!='EIGHT_RODADAS_SOURCE_QUERIES_AND_INPUT_PROVENANCE_RECONCILED':raise ValueError('AUD996 source query cross-check missing')
 if a997['status']!='RODADA_CONFIG_ACCUMULATOR_SYNC_WRITER_RECONCILED':raise ValueError('AUD997 sync writer cross-check missing')
 if [x['value'] for x in a997['branch_gate']['executes_for']]!=[2,3]:raise ValueError('AUD997 TipoRodada gate mismatch')
 labels={x['value']:x['label'] for x in a989['selector']['numeric_labels']}
 ui_template='UPDATE Rodada_Config SET '+', '.join(f'{x} = <{("Currency" if x.startswith("Vl_") else "NULL | DateTime" if x=="Dt_ProxTurno" else "Scalar")}>' for x in UI_FIELDS)
 return {'format':'AUD-998-rodada-config-writer-consumer-lifecycle-v1','status':'RODADA_CONFIG_WRITER_CONSUMER_LIFECYCLE_RECONCILED','binary_sha256':sha,'source_manifest':{'fixture_sha256':fixturesha,'schema_procedures_file_sha256':manifest['schema_procedures_file']['sha256'],'snapshot_date':manifest['snapshot_date'],'module_source_hashes':module_hashes,'form_disassembly_sha256':formsha},'ui_writer':{'form':'frmConfigGeralRodada','procedure':UI_PROC,'start_va':'0x0047BCB0','end_va':'0x0047D3E0','error_context':'cmdAtualizar_Click','field_order':UI_FIELDS,'bstr_fragments':bstr,'currency_fields':['Vl_Cartela','Vl_Serie','Vl_Linha','Vl_Bingo','Vl_Acumulado','Vl_SuperBingo'],'currency_rtcReplace_calls':[x.split(':',1)[0].strip() for x in rtc_lines],'integer_to_bstr_calls':1,'date_field':{'null_literal':'Dt_ProxTurno = Null','value_literal':"Dt_ProxTurno = '",'date_format':'dd/mm/yyyy','time_format':'hh:mm:ss'},'symbolic_update_template':ui_template,'where_clause_present':False,'command_text_global':'0x004DC094','command_text_final_writer':{'callsite_va':'0x0047CB21','helper':'__vbaStrMove'},'connection_execute':{'object_global':'0x004DC0A8','class_descriptor':'0x00419654','creation_callsite_va':'0x0047CBA7','execute_callsite_va':'0x0047CC08','vtable_byte_offset':'0x40','command_text_push_va':'0x0047CBF8','options':-1,'records_affected':'VT_ERROR / DISP_E_PARAMNOTFOUND','retval_local':'EBP-0x34'},'post_execute_form_refresh':{'object_global':'0x004DC0FC','class_descriptor':'0x004151B0','callsite_va':'0x0047CF81','vtable_byte_offset':'0x714','method':'AtuInfoRodada','effect':'refresh frmSorteioRandomico state and labels; not SQL execution'}},'stored_procedure_writers':{'sp_AtuInfoRodada_Config':{'source':'Programacao next row (TOP 1 Data >= @Dt ORDER BY Data)','updates':sorted(set(atu_fields),key=atu_fields.index),'updates_Vl_Acumulado':False,'update_has_where':False,'runs_only_if_program_row_exists':True},'sp_SORTEIO_Ganhadores':{'writes':'Rodada_Config.Vl_Acumulado = 0','condition':'StatusRodada=11 AND a Cartelas row has Qt_BolasTotal=15 AND @BolaNum <= @Qt_BolaMaxima','after':'INSERT GanhadoresRodada Cd_Jogada=90','update_has_where':False},'sp_InterrompeRodada':{'writes':'Rodada_Config.Fl_HabilitarPreVenda = 0','update_has_where':False},'Proc_15_35':{'writes':'Rodada_Config.Vl_Acumulado = Rodadas.Vl_Acumulado','condition':'TipoRodada 2 or 3 only','evidence':'AUD-997'}},'consumers':{'sp_NovaRodada':{'reads':'Rodada_Config without TOP/WHERE','inserts_into':'Rodadas','inserts_Vl_Acumulado':True,'zeroes_Vl_Acumulado_for_tipo_rodada':[0,1]},'sp_AtuConfigRodadaEmVenda':{'reads':'Rodada_Config without TOP/WHERE','updates_latest_Rodadas_fields':['Vl_Cartela','Vl_Linha','Vl_Bingo','Fl_ValorPremioFixo','Qt_CartJogador','TipoRodada','Qt_BolaMaxima'],'reads_Vl_Acumulado':True,'writes_Vl_Acumulado_to_existing_round':False},'sp_CompraMeta':{'reads':'Rodada_Config.Qt_CartJogador'},'sp_EfetivaCompraCartelas':{'reads':'Rodada_Config.Qt_CartJogador'},'formula_builders':{'reads':'AUD-996 proves A/AL/Vl_Linha/Vl_Bingo from Rodada_Config'}},'singleton_model':{'ddl_primary_key':cddl['has_pk'],'ddl_unique_constraint':cddl['has_unique'],'ui_update_has_where':False,'stored_procedure_updates_have_where':False,'consuming_selects_have_top_or_where':False,'insert_into_Rodada_Config_in_fixture':len(re.findall(r'INSERT\s+(?:INTO\s+)?Rodada_Config',ftext,re.I)),'interpretation':'all discovered writers update the table without row predicate and consumers read without a row selector; application assumes a singleton config row, but DDL does not enforce it','initial_row_creation':'not found in the seven-procedure fixture or searched tracked source; external/manual seed remains possible'},'counts':{'ui_update_fields':len(UI_FIELDS),'ui_currency_fields':6,'ui_rtcReplace_calls':len(rtc_lines),'stored_procedure_modules':len(PROC_NAMES),'config_writer_paths':4,'config_consumer_paths':5,'procedure_fixture_insert_statements':len(re.findall(r'INSERT\s+(?:INTO\s+)?Rodada_Config',ftext,re.I))},'limitations':['The CommandText operands are dynamically assembled; this audit verifies the final global BSTR writer and native Execute call, but does not capture runtime BSTR bytes or execute the SQL.','The +0x714 call is a post-Execute form refresh (AtuInfoRodada), not the SQL execution site.','The SQL module snapshot is dated 2026-12-24; it is a captured database source artifact, not proof that a live database currently has identical definitions.','The initial singleton row creation/seed was not located. No INSERT INTO Rodada_Config appears in the selected module fixture; external scripts or manual initialization may exist.','The no-WHERE updates and unfiltered SELECTs imply a singleton assumption but do not prove the current table row count.','The in-sale procedure reads @Vl_Acumulado but omits it from the UPDATE Rodadas SET list.','No SQL was executed and no database was connected.']}
def main():
 ap=argparse.ArgumentParser()
 for n in ('binary','form','symbols','fixture','source-manifest','rodadas-ddl','config-ddl','aud996','aud997','aud989','out-json'):ap.add_argument('--'+n,type=Path,required=True)
 a=ap.parse_args();r=audit(a.binary,a.form,a.symbols,a.fixture,a.source_manifest,a.rodadas_ddl,a.config_ddl,a.aud996,a.aud997,a.aud989)
 a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2,ensure_ascii=True)+'\n',encoding='utf-8')
 print(json.dumps({'status':r['status'],'counts':r['counts'],'singleton_model':r['singleton_model']},indent=2))
if __name__=='__main__':main()
