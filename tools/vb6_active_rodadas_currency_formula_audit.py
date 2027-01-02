from __future__ import annotations
import argparse,csv,hashlib,json,re,struct
from pathlib import Path
import pefile
from capstone import Cs,CS_ARCH_X86,CS_MODE_32
EXPECTED_SHA='73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3'
METHODS={
 'Proc_15_29_4C4800':{
  'execute':'0x004C5AE9','context':'CalcValoresPadraoSemIR',
  'base_slots':{'0x78','0x7c'},
  'fmul':[(0.0,{'0xa4','0xa0'},{'0x78','0x7c'}),(0.35,{'0xb4','0xb0'},{'0x78','0x7c'}),(0.10,{'0x84','0x80'},{'0xb4','0xb0'}),(0.07,{'0x6c','0x68'},{'0xb4','0xb0'}),(0.65,{'0x9c','0x98'},{'0x78','0x7c'}),(0.79,{'0x5c','0x58'},{'0x9c','0x98'}),(0.20,{'0x4c','0x48'},{'0x9c','0x98'}),(0.01,{'0x44','0x40'},{'0x9c','0x98'})],
  'cyadd_output':{'0x8c','0x88'},'cyadd_current':{'0x8c','0x88'},'cyadd_increment':{'0x44','0x40'},
 },
 'Proc_15_33_4CA3A0':{
  'execute':'0x004CB7DA','context':'CalcValoresPremioGarantidoSemIR',
  'base_slots':{'0x6c','0x68'},
  'fmul':[(0.35,{'0x9c','0x98'},{'0x6c','0x68'}),(0.0,{'0x64','0x60'},{'0x6c','0x68'}),(0.65,{'0x84','0x80'},{'0x6c','0x68'}),(0.79,{'0x54','0x50'},{'0x84','0x80'}),(0.20,{'0x44','0x40'},{'0x84','0x80'}),(0.01,{'0x3c','0x38'},{'0x84','0x80'})],
  'cyadd_output':{'0x74','0x70'},'cyadd_current':{'0x74','0x70'},'cyadd_increment':{'0x3c','0x38'},
 },
}
def csv_rows(path):
 with Path(path).open(encoding='utf-8-sig',newline='') as f:return list(csv.DictReader(f))
def slot(op):
 m=re.search(r'\[ebp - (0x[0-9a-f]+)\]',op.lower())
 if not m:raise ValueError('missing EBP slot in '+op)
 return m.group(1)
def call_name(x,iat):
 m=re.search(r'\[0x([0-9a-f]+)\]',x.op_str.lower())
 return iat.get(int(m.group(1),16),'') if m else ''
def output_slots(ins,call_index):
 got=[]
 for x in ins[call_index+1:call_index+6]:
  if x.mnemonic=='mov' and '[ebp -' in x.op_str.lower().split(',')[0]:
   got.append(slot(x.op_str.split(',')[0]))
   if len(got)==2:break
 if len(got)!=2:raise ValueError('cannot resolve helper output slots')
 return set(got)
def read_local_word(ins,before,offset):
 pat=f'[ebp - 0x{offset:x}]';value=None
 for x in ins[:before]:
  if x.mnemonic=='mov' and x.op_str.lower().split(',')[0].strip().endswith(pat):
   src=x.op_str.split(',',1)[1].strip().lower()
   if src.startswith('0x'):value=int(src,16)
   elif src=='0':value=0
 return value
def source_slots_before(ins,index):
 prev=ins[index-4:index]
 if len(prev)!=4 or prev[0].mnemonic!='mov' or prev[1].mnemonic!='push' or prev[2].mnemonic!='mov' or prev[3].mnemonic!='push':
  raise ValueError(f'nonstandard currency operand setup before {ins[index].address:08X}')
 return {slot(prev[0].op_str),slot(prev[2].op_str)}
def cyadd_input_slots(ins,index):
 prev=ins[index-8:index]
 if len(prev)!=8:raise ValueError('short CyAdd input setup')
 return {slot(prev[i].op_str) for i in (0,2,4,6)}
def cyvar_outputs(ins,iat):
 out=[]
 for i,x in enumerate(ins):
  if x.mnemonic=='call' and call_name(x,iat)=='__vbaCyVar':out.append(output_slots(ins,i))
 return out
def parse_field_reads(block):
 return re.findall(r'var_[A-Za-z0-9_]+\s*=\s*"(Vl_ArrecRodada|Vl_Acumulado|Vl_Linha|Vl_Bingo)"',block)
def block_for(source,procedure):
 m=re.search(r'Public Sub '+re.escape(procedure)+r'\b(.*?)End Sub',source,re.S)
 if not m:raise ValueError('missing source block '+procedure)
 return m.group(1)
def audit(binary,iat_path,templates_path,source_path):
 raw=Path(binary).read_bytes();digest=hashlib.sha256(raw).hexdigest()
 if digest!=EXPECTED_SHA:raise ValueError('PE SHA256 mismatch: '+digest)
 pe=pefile.PE(data=raw,fast_load=True)
 iat={int(x['iat_va'],16):x['import_name'].strip() for x in csv_rows(iat_path)}
 for va,name in [(0x004011DC,'__vbaR8Cy'),(0x004012F4,'__vbaFpCy'),(0x00401178,'__vbaCyVar'),(0x004010F0,'__vbaCyAdd')]:
  if iat.get(va)!=name:raise ValueError(f'IAT mismatch at {va:08X}: {iat.get(va)}')
 templates=json.loads(Path(templates_path).read_text(encoding='utf-8-sig'))
 source=Path(source_path).read_text(encoding='utf-8-sig',errors='replace')
 md=Cs(CS_ARCH_X86,CS_MODE_32);results=[]
 template_by={x['procedure']:x for x in templates['calls']}
 for proc,spec in METHODS.items():
  c=template_by[proc]
  if c.get('direct_named_callers')!=['Proc_15_24_4C1220'] or len(c.get('named_callsite_lines',[]))!=2:raise ValueError(proc+': direct dispatcher call evidence mismatch')
  start=int(c['execute_call_va'],16);end=start
  cmd_start=int(c['currency_conversions'][0]['currency_helper_va'],16)
  # AUD-984 records the procedure's execute call; recover its start from AUD-955 via source-linked native metadata.
  # The start VA is carried by the matching procedure in the command-text def-use input.
  cmd_data=json.loads(Path(templates_path).with_name('AUD-955-CONNECTION15-EXECUTE-COMMANDTEXT-DEFUSE-20270102.json').read_text(encoding='utf-8-sig'))
  command=next(x for x in cmd_data['calls'] if x['call_va']==spec['execute'])
  start=int(command['procedure_start_va'],16);end=int(spec['execute'],16)
  off=pe.get_offset_from_rva(start-pe.OPTIONAL_HEADER.ImageBase);ins=list(md.disasm(raw[off:off+end-start],start))
  source_block=block_for(source,proc)
  if 'Vl_ArrecRodada' not in source_block or 'Vl_Acumulado' not in source_block:raise ValueError(proc+': base/accumulator field reads missing')
  if proc=='Proc_15_29_4C4800':
   if 'From Rodadas Where ID_Rodada =' not in source_block:raise ValueError('standard path query source missing')
   for token in ['Vl_IR','Vl_Meta','Vl_Clube','Vl_ReceitaBruta']: 
    if token not in source_block:raise ValueError('standard path field missing '+token)
  else:
   for token in ['Select Qt_Cartelas * Vl_Cartela From Rodadas Where ID_Rodada =','as Vl_ArrecRodada','From Rodada_Config','Vl_Linha','Vl_Bingo']:
    if token not in source_block:raise ValueError('guaranteed path source token missing '+token)
  expected_reads=(['Vl_ArrecRodada','Vl_Acumulado'] if proc=='Proc_15_29_4C4800' else ['Vl_ArrecRodada','Vl_Acumulado','Vl_Linha','Vl_Bingo'])
  field_reads=parse_field_reads(source_block)
  if field_reads!=expected_reads:raise ValueError(proc+': Recordset field-read order mismatch '+repr(field_reads))
  cyvar_pairs=cyvar_outputs(ins,iat)
  if len(cyvar_pairs)!=len(expected_reads):raise ValueError(proc+': __vbaCyVar field-read count mismatch')
  template_fields={x['field']:set(x['currency_frame_words']) for x in c['currency_conversions']}
  if proc=='Proc_15_29_4C4800':
   read_slots={'Vl_ArrecRodada':{'0x7c','0x78'},'Vl_Acumulado':{'0x8c','0x88'}}
   template_slots={'Vl_ReceitaBruta':{'0x7c','0x78'},'Vl_IR':{'0xa0','0xa4'},'Vl_Meta':{'0x80','0x84'},'Vl_Clube':{'0x68','0x6c'},'Vl_Bingo':{'0x58','0x5c'},'Vl_Linha':{'0x48','0x4c'},'Vl_Acumulado':{'0x88','0x8c'}}
  else:
   read_slots={'Vl_ArrecRodada':{'0x6c','0x68'},'Vl_Acumulado':{'0x74','0x70'},'Vl_Linha':{'0x8c','0x88'},'Vl_Bingo':{'0xa4','0xa0'}}
   template_slots={'Vl_Linha':{'0x44','0x40'},'Vl_Bingo':{'0x54','0x50'},'Vl_Acumulado':{'0x74','0x70'}}
  for field,slots in template_slots.items():
   if template_fields.get(field)!=slots:raise ValueError(proc+': AUD-984 slot mapping mismatch for '+field)
  if [sorted(x) for x in cyvar_pairs]!=[sorted(read_slots[n]) for n in expected_reads]:raise ValueError(proc+': __vbaCyVar source-field slot mapping mismatch')
  fpcy=[];r8cy=[];cyadd=[]
  for i,x in enumerate(ins):
   if x.mnemonic!='call':continue
   name=call_name(x,iat)
   if name=='__vbaFpCy':
    fpcy.append({'va':x.address,'slots':output_slots(ins,i)})
   elif name=='__vbaR8Cy':
    r8cy.append({'va':x.address,'input_slots':source_slots_before(ins,i)})
   elif name=='__vbaCyAdd':
    cyadd.append({'va':x.address,'slots':output_slots(ins,i),'push_slots':cyadd_input_slots(ins,i)})
  fmul_results=[]
  for i,x in enumerate(ins):
   if x.mnemonic!='fmul' or '[ebp -' not in x.op_str.lower():continue
   disp=int(re.search(r'\[ebp - (0x[0-9a-f]+)\]',x.op_str.lower()).group(1),16)
   low=read_local_word(ins,i,disp);high=read_local_word(ins,i,disp-4)
   if low is None or high is None:raise ValueError(f'{proc}: unresolved qword coefficient at {x.address:08X}')
   value=struct.unpack('<d',struct.pack('<II',low,high))[0]
   next_fp=next((z for z in fpcy if z['va']>x.address),None)
   if next_fp is None:raise ValueError('fmul without following __vbaFpCy')
   next_r8=next((z for z in reversed(r8cy) if z['va']<x.address and z['va']>x.address-0x80),None)
   if next_r8 is None:raise ValueError('fmul without preceding __vbaR8Cy')
   fmul_results.append({'fmul_va':f'0x{x.address:08X}','constant':value,'constant_words':[f'0x{low:08X}',f'0x{high:08X}'],'output_slots':sorted(next_fp['slots']),'input_slots':sorted(next_r8['input_slots']),'fpcy_va':'0x%08X' % next_fp['va']})
  expected=spec['fmul']
  if len(fmul_results)!=len(expected):raise ValueError(f'{proc}: expected {len(expected)} fmul results, got {len(fmul_results)}')
  for value,outs,inslots in expected:
   match=next((x for x in fmul_results if x['output_slots']==sorted(outs)),None)
   if match is None or abs(match['constant']-value)>1e-12 or match['input_slots']!=sorted(inslots):raise ValueError(f'{proc}: coefficient/output/input mismatch for {value} {outs} {inslots}')
  if len(cyadd)!=1 or cyadd[0]['slots']!=spec['cyadd_output']:raise ValueError(proc+': CyAdd output mismatch')
  if cyadd[0]['push_slots']!=spec['cyadd_current']|spec['cyadd_increment']:raise ValueError(proc+': CyAdd input slot set mismatch')
  clamp={}
  if proc=='Proc_15_33_4CA3A0':
   required=['cmp edx, dword ptr [ebp - 0xa0]','cmp eax, dword ptr [ebp - 0xa4]','jg 0x4cb3e3','jl 0x4cb3ca','jae 0x4cb3e3','mov dword ptr [ebp - 0x54], ecx','mov dword ptr [ebp - 0x50], edx','cmp edx, dword ptr [ebp - 0x88]','cmp eax, dword ptr [ebp - 0x8c]','jg 0x4cb461','jl 0x4cb448','jae 0x4cb461','mov dword ptr [ebp - 0x44], ecx','mov dword ptr [ebp - 0x40], edx']
   native_lines={x.mnemonic.lower()+' '+x.op_str.lower() for x in ins}
   missing=[z for z in required if z not in native_lines]
   if missing:raise ValueError('guaranteed path floor/clamp sequence missing: '+repr(missing))
   clamp={'Vl_Bingo':'max(current Rodada_Config.Vl_Bingo, 0.79 * (0.65 * base))','Vl_Linha':'max(current Rodada_Config.Vl_Linha, 0.20 * (0.65 * base))'}
  if proc=='Proc_15_29_4C4800':
   formulas={'Vl_ReceitaBruta':'base Vl_ArrecRodada','Vl_IR':'0','Vl_Meta':'0.10 * (0.35 * base)','Vl_Clube':'0.07 * (0.35 * base)','Vl_Bingo':'0.79 * (0.65 * base)','Vl_Linha':'0.20 * (0.65 * base)','Vl_Acumulado':'current Vl_Acumulado + 0.01 * (0.65 * base)'}
  else:
   formulas={'Vl_Bingo':'max(current Rodada_Config.Vl_Bingo, 0.79 * (0.65 * derived base))','Vl_Linha':'max(current Rodada_Config.Vl_Linha, 0.20 * (0.65 * derived base))','Vl_Acumulado':'current Rodada_Config.Vl_Acumulado + 0.01 * (0.65 * derived base)'}
  results.append({'procedure':proc,'context':spec['context'],'execute_call_va':spec['execute'],'base_source':('Recordset field Vl_ArrecRodada from Rodadas' if proc=='Proc_15_29_4C4800' else 'subquery Qt_Cartelas * Vl_Cartela from Rodadas, exposed as Vl_ArrecRodada in Rodada_Config recordset'),'currency_formulas':formulas,'native_fmul_results':fmul_results,'cyadd':[{'va':f'0x{x["va"]:08X}','slots':sorted(x['slots']),'push_slots':sorted(x['push_slots'])} for x in cyadd],'clamps':clamp,'source_field_names_verified':True,'direct_named_callers':c['direct_named_callers'],'named_callsite_lines':c['named_callsite_lines'],'recordset_field_reads':field_reads,'recordset_field_slots':[{'field':name,'slots':sorted(pair)} for name,pair in zip(field_reads,cyvar_pairs)]})
 return {'format':'AUD-985-active-rodadas-currency-formulas-v1','status':'ACTIVE_RODADAS_CURRENCY_FORMULAS_RECONCILED','binary_sha256':digest,'counts':{'active_helpers':2,'native_fmul_coefficients':sum(len(x['native_fmul_results']) for x in results),'cyadd_accumulators':2,'guaranteed_path_floor_checks':2,'direct_dispatcher_calls':4},'derived_ratios':{'0.35*0.10':0.035,'0.35*0.07':0.0245,'0.65*0.79':0.5135,'0.65*0.20':0.13,'0.65*0.01':0.0065},'methods':results,'limitations':['The formulas describe the native Currency conversion path before runtime rounding; exact final monetary values depend on VB6 Currency conversion semantics.','The two additional guaranteed-path intermediates 0.35 and 0.0 are not assigned to the three SQL columns by this audit.','The formulas are proven for the two direct dispatcher helpers Proc_15_29 and Proc_15_33; the six unreferenced builder procedures are not generalized from them.','No SQL or database operation was executed.']}
def main():
 p=argparse.ArgumentParser()
 for n in ('binary','iat','templates','source','out-json','out-csv'):p.add_argument('--'+n,type=Path,required=True)
 a=p.parse_args();r=audit(a.binary,a.iat,a.templates,a.source)
 a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2,ensure_ascii=True)+'\n',encoding='utf-8')
 with a.out_csv.open('w',encoding='utf-8-sig',newline='') as f:
  w=csv.DictWriter(f,fieldnames=['procedure','context','execute_call_va','direct_named_callers','named_callsite_lines','base_source','currency_formulas','native_fmul_coefficients','clamps'])
  w.writeheader()
  for x in r['methods']:w.writerow({'procedure':x['procedure'],'context':x['context'],'execute_call_va':x['execute_call_va'],'direct_named_callers':';'.join(x['direct_named_callers']),'named_callsite_lines':';'.join(map(str,x['named_callsite_lines'])),'base_source':x['base_source'],'currency_formulas':json.dumps(x['currency_formulas'],sort_keys=True),'native_fmul_coefficients':json.dumps([{'constant':z['constant'],'output_slots':z['output_slots'],'input_slots':z['input_slots']} for z in x['native_fmul_results']],sort_keys=True),'clamps':json.dumps(x['clamps'],sort_keys=True)})
 print(json.dumps({'status':r['status'],'counts':r['counts'],'derived_ratios':r['derived_ratios']},indent=2))
if __name__=='__main__':main()

