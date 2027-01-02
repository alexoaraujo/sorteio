from __future__ import annotations
import argparse,csv,hashlib,json,re,struct
from pathlib import Path
import pefile
from capstone import Cs,CS_ARCH_X86,CS_MODE_32

EXPECTED_SHA='73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3'
def S(*values):return {f'0x{x:x}' for x in values}
STD_READS=[('Vl_ArrecRodada',S(0x78,0x7c)),('Vl_Acumulado',S(0x88,0x8c))]
GUA_READS=[('Vl_ArrecRodada',S(0x68,0x6c)),('Vl_Acumulado',S(0x70,0x74)),('Vl_Linha',S(0x88,0x8c)),('Vl_Bingo',S(0xa0,0xa4))]
STD_FIELDS={
 'Vl_Linha':S(0x48,0x4c),'Vl_Bingo':S(0x58,0x5c),'Vl_Acumulado':S(0x88,0x8c),
 'Vl_IR':S(0xa0,0xa4),'Vl_Meta':S(0x80,0x84),'Vl_Clube':S(0x68,0x6c)
}
GUA_FIELDS={'Vl_Linha':S(0x40,0x44),'Vl_Bingo':S(0x50,0x54),'Vl_Acumulado':S(0x70,0x74)}
def F(coef,inputs,outputs):return (coef,inputs,outputs)
METHODS={
 'Proc_15_27_4C1B80':{
  'index':31,'context':'CalcValoresPadraoOLD','kind':'standard','reads':STD_READS,
  'field_slots':{**STD_FIELDS,'Vl_ReceitaBruta':S(0xb0,0xb4)},
  'fmul':[F(.1,S(0x78,0x7c),S(0x80,0x84)),F(.225,S(0x78,0x7c),S(0xa0,0xa4)),F(.08,S(0x78,0x7c),S(0xb0,0xb4)),F(.07,S(0x78,0x7c),S(0x68,0x6c)),F(.525,S(0x78,0x7c),S(0x98,0x9c)),F(.75,S(0x98,0x9c),S(0x58,0x5c)),F(.2,S(0x98,0x9c),S(0x48,0x4c)),F(.05,S(0x98,0x9c),S(0x40,0x44))],
  'cyadd_out':S(0x88,0x8c),'cyadd_in':S(0x40,0x44,0x88,0x8c),'clamp':False,'pool':.525,
  'formulas':{'Vl_Linha':'0.20*(0.525*B)','Vl_Bingo':'0.75*(0.525*B)','Vl_Acumulado':'A+0.05*(0.525*B)','Vl_IR':'0.225*B','Vl_Meta':'0.10*B','Vl_Clube':'0.07*B','Vl_ReceitaBruta':'0.08*B'},
  'ratios':{'Vl_Linha':.105,'Vl_Bingo':.39375,'Vl_Acumulado_increment':.02625,'Vl_IR':.225,'Vl_Meta':.1,'Vl_Clube':.07,'Vl_ReceitaBruta':.08},
  'base':'B = computed alias Qt_Cartelas * Vl_Cartela as Vl_ArrecRodada from Rodadas','state':'A = Rodada_Config.Vl_Acumulado via scalar subquery'
 },
 'Proc_15_28_4C31C0':{
  'index':32,'context':'CalcValoresPadraoComIR','kind':'standard','reads':STD_READS,
  'field_slots':{**STD_FIELDS,'Vl_ReceitaBruta':S(0x78,0x7c)},
  'fmul':[F(.15,S(0x78,0x7c),S(0xa0,0xa4)),F(.35,S(0x78,0x7c),S(0xb0,0xb4)),F(.1,S(0xb0,0xb4),S(0x80,0x84)),F(.07,S(0xb0,0xb4),S(0x68,0x6c)),F(.5,S(0x78,0x7c),S(0x98,0x9c)),F(.77,S(0x98,0x9c),S(0x58,0x5c)),F(.22,S(0x98,0x9c),S(0x48,0x4c)),F(.01,S(0x98,0x9c),S(0x40,0x44))],
  'cyadd_out':S(0x88,0x8c),'cyadd_in':S(0x40,0x44,0x88,0x8c),'clamp':False,'pool':.5,
  'formulas':{'Vl_Linha':'0.22*(0.50*B)','Vl_Bingo':'0.77*(0.50*B)','Vl_Acumulado':'A+0.01*(0.50*B)','Vl_IR':'0.15*B','Vl_Meta':'0.10*(0.35*B)','Vl_Clube':'0.07*(0.35*B)','Vl_ReceitaBruta':'B'},
  'ratios':{'Vl_Linha':.11,'Vl_Bingo':.385,'Vl_Acumulado_increment':.005,'Vl_IR':.15,'Vl_Meta':.035,'Vl_Clube':.0245,'Vl_ReceitaBruta':1.0},
  'base':'B = computed alias Qt_Cartelas * Vl_Cartela as Vl_ArrecRodada from Rodadas','state':'A = Rodada_Config.Vl_Acumulado via scalar subquery'
 },
 'Proc_15_29_4C4800':{
  'index':33,'context':'CalcValoresPadraoSemIR','kind':'standard','reads':STD_READS,
  'field_slots':{**STD_FIELDS,'Vl_ReceitaBruta':S(0x78,0x7c)},
  'fmul':[F(0,S(0x78,0x7c),S(0xa0,0xa4)),F(.35,S(0x78,0x7c),S(0xb0,0xb4)),F(.1,S(0xb0,0xb4),S(0x80,0x84)),F(.07,S(0xb0,0xb4),S(0x68,0x6c)),F(.65,S(0x78,0x7c),S(0x98,0x9c)),F(.79,S(0x98,0x9c),S(0x58,0x5c)),F(.2,S(0x98,0x9c),S(0x48,0x4c)),F(.01,S(0x98,0x9c),S(0x40,0x44))],
  'cyadd_out':S(0x88,0x8c),'cyadd_in':S(0x40,0x44,0x88,0x8c),'clamp':False,'pool':.65,
  'formulas':{'Vl_Linha':'0.20*(0.65*B)','Vl_Bingo':'0.79*(0.65*B)','Vl_Acumulado':'A+0.01*(0.65*B)','Vl_IR':'0','Vl_Meta':'0.10*(0.35*B)','Vl_Clube':'0.07*(0.35*B)','Vl_ReceitaBruta':'B'},
  'ratios':{'Vl_Linha':.13,'Vl_Bingo':.5135,'Vl_Acumulado_increment':.0065,'Vl_IR':0.0,'Vl_Meta':.035,'Vl_Clube':.0245,'Vl_ReceitaBruta':1.0},
  'base':'B = computed alias Qt_Cartelas * Vl_Cartela as Vl_ArrecRodada from Rodadas','state':'A = Rodada_Config.Vl_Acumulado via scalar subquery'
 },
 'Proc_15_30_4C5E40':{
  'index':34,'context':'CalcValoresPadraoSemIR_ate_26122001','kind':'standard','reads':STD_READS,
  'field_slots':{**STD_FIELDS,'Vl_ReceitaBruta':S(0xb0,0xb4)},
  'fmul':[F(0,S(0x78,0x7c),S(0x80,0x84)),F(0,S(0x78,0x7c),S(0xa0,0xa4)),F(.35,S(0x78,0x7c),S(0xb0,0xb4)),F(0,S(0x78,0x7c),S(0x68,0x6c)),F(.65,S(0x78,0x7c),S(0x98,0x9c)),F(.75,S(0x98,0x9c),S(0x58,0x5c)),F(.2,S(0x98,0x9c),S(0x48,0x4c)),F(.05,S(0x98,0x9c),S(0x40,0x44))],
  'cyadd_out':S(0x88,0x8c),'cyadd_in':S(0x40,0x44,0x88,0x8c),'clamp':False,'pool':.65,
  'formulas':{'Vl_Linha':'0.20*(0.65*B)','Vl_Bingo':'0.75*(0.65*B)','Vl_Acumulado':'A+0.05*(0.65*B)','Vl_IR':'0','Vl_Meta':'0','Vl_Clube':'0','Vl_ReceitaBruta':'0.35*B'},
  'ratios':{'Vl_Linha':.13,'Vl_Bingo':.4875,'Vl_Acumulado_increment':.0325,'Vl_IR':0.0,'Vl_Meta':0.0,'Vl_Clube':0.0,'Vl_ReceitaBruta':.35},
  'base':'B = computed alias Qt_Cartelas * Vl_Cartela as Vl_ArrecRodada from Rodadas','state':'A = Rodada_Config.Vl_Acumulado via scalar subquery'
 },
 'Proc_15_31_4C7480':{
  'index':35,'context':'CalcValoresPremioGarantido','kind':'guaranteed','reads':GUA_READS,
  'field_slots':GUA_FIELDS,
  'fmul':[F(.18,S(0x68,0x6c),S(0x98,0x9c)),F(.07,S(0x68,0x6c),S(0x60,0x64)),F(.525,S(0x68,0x6c),S(0x80,0x84)),F(.75,S(0x80,0x84),S(0x50,0x54)),F(.2,S(0x80,0x84),S(0x40,0x44)),F(.05,S(0x80,0x84),S(0x38,0x3c))],
  'cyadd_out':S(0x70,0x74),'cyadd_in':S(0x38,0x3c,0x70,0x74),'clamp':True,'pool':.525,
  'formulas':{'Vl_Linha':'MAX(LI,0.20*(0.525*G))','Vl_Bingo':'MAX(BI,0.75*(0.525*G))','Vl_Acumulado':'AL+0.05*(0.525*G)'},
  'ratios':{'Vl_Linha_candidate':.105,'Vl_Bingo_candidate':.39375,'Vl_Acumulado_increment':.02625},
  'base':'G = subquery Qt_Cartelas * Vl_Cartela from Rodadas','state':'AL/LI/BI = Rodada_Config.Vl_Acumulado/Vl_Linha/Vl_Bingo'
 },
 'Proc_15_32_4C8C10':{
  'index':36,'context':'CalcValoresPremioGarantidoComIR','kind':'guaranteed','reads':GUA_READS,
  'field_slots':GUA_FIELDS,
  'fmul':[F(.35,S(0x68,0x6c),S(0x98,0x9c)),F(0,S(0x68,0x6c),S(0x60,0x64)),F(.5,S(0x68,0x6c),S(0x80,0x84)),F(.77,S(0x80,0x84),S(0x50,0x54)),F(.22,S(0x80,0x84),S(0x40,0x44)),F(.01,S(0x80,0x84),S(0x38,0x3c))],
  'cyadd_out':S(0x70,0x74),'cyadd_in':S(0x38,0x3c,0x70,0x74),'clamp':True,'pool':.5,
  'formulas':{'Vl_Linha':'MAX(LI,0.22*(0.50*G))','Vl_Bingo':'MAX(BI,0.77*(0.50*G))','Vl_Acumulado':'AL+0.01*(0.50*G)'},
  'ratios':{'Vl_Linha_candidate':.11,'Vl_Bingo_candidate':.385,'Vl_Acumulado_increment':.005},
  'base':'G = subquery Qt_Cartelas * Vl_Cartela from Rodadas','state':'AL/LI/BI = Rodada_Config.Vl_Acumulado/Vl_Linha/Vl_Bingo'
 },
 'Proc_15_33_4CA3A0':{
  'index':37,'context':'CalcValoresPremioGarantidoSemIR','kind':'guaranteed','reads':GUA_READS,
  'field_slots':GUA_FIELDS,
  'fmul':[F(.35,S(0x68,0x6c),S(0x98,0x9c)),F(0,S(0x68,0x6c),S(0x60,0x64)),F(.65,S(0x68,0x6c),S(0x80,0x84)),F(.79,S(0x80,0x84),S(0x50,0x54)),F(.2,S(0x80,0x84),S(0x40,0x44)),F(.01,S(0x80,0x84),S(0x38,0x3c))],
  'cyadd_out':S(0x70,0x74),'cyadd_in':S(0x38,0x3c,0x70,0x74),'clamp':True,'pool':.65,
  'formulas':{'Vl_Linha':'MAX(LI,0.20*(0.65*G))','Vl_Bingo':'MAX(BI,0.79*(0.65*G))','Vl_Acumulado':'AL+0.01*(0.65*G)'},
  'ratios':{'Vl_Linha_candidate':.13,'Vl_Bingo_candidate':.5135,'Vl_Acumulado_increment':.0065},
  'base':'G = subquery Qt_Cartelas * Vl_Cartela from Rodadas','state':'AL/LI/BI = Rodada_Config.Vl_Acumulado/Vl_Linha/Vl_Bingo'
 },
 'Proc_15_34_4CBB30':{
  'index':38,'context':'CalcValoresPremioGarantidoSemIR_ate_26122001','kind':'guaranteed','reads':GUA_READS,
  'field_slots':GUA_FIELDS,
  'fmul':[F(.35,S(0x68,0x6c),S(0x98,0x9c)),F(0,S(0x68,0x6c),S(0x60,0x64)),F(.65,S(0x68,0x6c),S(0x80,0x84)),F(.75,S(0x80,0x84),S(0x50,0x54)),F(.2,S(0x80,0x84),S(0x40,0x44)),F(.05,S(0x80,0x84),S(0x38,0x3c))],
  'cyadd_out':S(0x70,0x74),'cyadd_in':S(0x38,0x3c,0x70,0x74),'clamp':True,'pool':.65,
  'formulas':{'Vl_Linha':'MAX(LI,0.20*(0.65*G))','Vl_Bingo':'MAX(BI,0.75*(0.65*G))','Vl_Acumulado':'AL+0.05*(0.65*G)'},
  'ratios':{'Vl_Linha_candidate':.13,'Vl_Bingo_candidate':.4875,'Vl_Acumulado_increment':.0325},
  'base':'G = subquery Qt_Cartelas * Vl_Cartela from Rodadas','state':'AL/LI/BI = Rodada_Config.Vl_Acumulado/Vl_Linha/Vl_Bingo'
 }
}

def read_csv(path):
 with Path(path).open(encoding='utf-8-sig',newline='') as f:return list(csv.DictReader(f))
def call_name(ins,iat):
 m=re.search(r'\[0x([0-9a-f]+)\]',ins.op_str.lower())
 return iat.get(int(m.group(1),16),'') if m else ''
def slot(op):
 m=re.search(r'\[ebp - (0x[0-9a-f]+)\]',op.lower())
 if not m:raise ValueError('missing EBP slot '+op)
 return m.group(1)
def output_slots(ins,index):
 result=[]
 for x in ins[index+1:index+6]:
  if x.mnemonic=='mov' and '[ebp -' in x.op_str.lower().split(',')[0]:
   result.append(slot(x.op_str.split(',')[0]))
   if len(result)==2:break
 if len(result)!=2:raise ValueError('cannot decode helper output pair')
 return set(result)
def input_slots(ins,index):
 p=ins[index-4:index]
 if len(p)!=4:raise ValueError('short __vbaR8Cy setup')
 return {slot(p[0].op_str),slot(p[2].op_str)}
def cyadd_inputs(ins,index):
 p=ins[index-8:index]
 if len(p)!=8:raise ValueError('short __vbaCyAdd setup')
 return {slot(p[x].op_str) for x in (0,2,4,6)}
def local_word(ins,index,offset):
 pat=f'[ebp - 0x{offset:x}]';value=None
 for x in ins[:index]:
  if x.mnemonic=='mov' and x.op_str.lower().split(',')[0].strip().endswith(pat):
   src=x.op_str.split(',',1)[1].strip().lower()
   if src.startswith('0x'):value=int(src,16)
   elif src=='0':value=0
 return value
def field_reads(block):
 return re.findall(r'var_[A-Za-z0-9_]+\s*=\s*"(Vl_ArrecRodada|Vl_Acumulado|Vl_Linha|Vl_Bingo)"',block)
def has_clamp(ins,fpcy_va,current_hi,current_lo,candidate_hi,candidate_lo):
 idx=next(i for i,x in enumerate(ins) if x.address==fpcy_va)
 window=ins[idx+1:idx+45]
 cmp_hi=next((i for i,x in enumerate(window) if x.mnemonic=='cmp' and x.op_str.lower()==f'edx, dword ptr [ebp - {current_hi}]'),None)
 if cmp_hi is None:return False
 jg=next((i for i,x in enumerate(window[cmp_hi+1:],cmp_hi+1) if x.mnemonic=='jg'),None)
 jl=next((i for i,x in enumerate(window[cmp_hi+1:],cmp_hi+1) if x.mnemonic=='jl'),None)
 if jg is None or jl is None or jg>jl:return False
 cmp_lo=next((i for i,x in enumerate(window[jl+1:],jl+1) if x.mnemonic=='cmp' and x.op_str.lower()==f'eax, dword ptr [ebp - {current_lo}]'),None)
 if cmp_lo is None:return False
 jae=next((i for i,x in enumerate(window[cmp_lo+1:],cmp_lo+1) if x.mnemonic=='jae'),None)
 if jae is None:return False
 try:
  skip_target=int(window[jg].op_str,16);jl_target=int(window[jl].op_str,16);jae_target=int(window[jae].op_str,16)
 except ValueError:return False
 if skip_target!=jae_target:return False
 marker_index=next((i for i,x in enumerate(ins) if x.address==jl_target),None)
 if marker_index is None:return False
 copy_index=marker_index+1
 expected=[
  ('mov',f'ecx, dword ptr [ebp - {current_lo}]'),
  ('mov',f'dword ptr [ebp - {candidate_lo}], ecx'),
  ('mov',f'edx, dword ptr [ebp - {current_hi}]'),
  ('mov',f'dword ptr [ebp - {candidate_hi}], edx')
 ]
 actual=[(x.mnemonic,x.op_str.lower()) for x in ins[copy_index:copy_index+4]]
 if actual!=expected:return False
 return ins[copy_index+4].address==skip_target

ACTIVE_AUD985={
 'Proc_15_29_4C4800':{
  'Vl_Linha':'0.20 * (0.65 * base)','Vl_Bingo':'0.79 * (0.65 * base)',
  'Vl_Acumulado':'current Vl_Acumulado + 0.01 * (0.65 * base)','Vl_IR':'0',
  'Vl_Meta':'0.10 * (0.35 * base)','Vl_Clube':'0.07 * (0.35 * base)','Vl_ReceitaBruta':'base Vl_ArrecRodada'
 },
 'Proc_15_33_4CA3A0':{
  'Vl_Linha':'max(current Rodada_Config.Vl_Linha, 0.20 * (0.65 * derived base))',
  'Vl_Bingo':'max(current Rodada_Config.Vl_Bingo, 0.79 * (0.65 * derived base))',
  'Vl_Acumulado':'current Rodada_Config.Vl_Acumulado + 0.01 * (0.65 * derived base)'
 }
}
def audit(binary,iat_path,commandtext_path,templates_path,method_table_path,source_path,active_formula_path):
 raw=Path(binary).read_bytes();sha=hashlib.sha256(raw).hexdigest()
 if sha!=EXPECTED_SHA:raise ValueError('PE SHA256 mismatch')
 pe=pefile.PE(data=raw,fast_load=True);md=Cs(CS_ARCH_X86,CS_MODE_32)
 iat={int(x['iat_va'],16):x['import_name'].strip() for x in read_csv(iat_path)}
 for va,name in [(0x401178,'__vbaCyVar'),(0x4011dc,'__vbaR8Cy'),(0x4012f4,'__vbaFpCy'),(0x4010f0,'__vbaCyAdd')]:
  if iat.get(va)!=name:raise ValueError(f'IAT mismatch {va:08X}')
 command=load_json(commandtext_path);templates=load_json(templates_path);table=load_json(method_table_path);active=load_json(active_formula_path)
 src=Path(source_path).read_text(encoding='utf-8-sig',errors='replace')
 for label,data in [('AUD955',command),('AUD984',templates),('AUD986',table),('AUD985',active)]:
  sha=data.get('binary_sha256') or data.get('binary',{}).get('sha256')
  if sha!=EXPECTED_SHA:raise ValueError(label+' PE hash mismatch')
 cmd_by={x['procedure']:x for x in command['calls']};temp_by={x['procedure']:x for x in templates['calls']};table_by={x['procedure']:x for x in table['methods']}
 active_by={x['procedure']:x for x in active['methods']}
 results=[]
 for proc,spec in METHODS.items():
  cmd=cmd_by[proc];temp=temp_by[proc];tab=table_by[proc]
  if temp['context_label']!=spec['context'] or temp['owner_form']!='frmSorteioRandomico':raise ValueError(proc+': context/owner mismatch')
  if tab['vtable_index']!=spec['index'] or int(tab['procedure_target_va'],16)!=int(cmd['procedure_start_va'],16):raise ValueError(proc+': method-table mapping mismatch')
  expected_callers=['Proc_15_24_4C1220'] if proc in ('Proc_15_29_4C4800','Proc_15_33_4CA3A0') else []
  if temp['direct_named_callers']!=expected_callers or len(temp['named_callsite_lines'])!=(2 if expected_callers else 0):raise ValueError(proc+': direct caller classification mismatch')
  start=int(cmd['procedure_start_va'],16);end=int(cmd['call_va'],16);off=pe.get_offset_from_rva(start-pe.OPTIONAL_HEADER.ImageBase)
  ins=list(md.disasm(raw[off:off+end-start],start))
  block=re.search(r'Public Sub '+re.escape(proc)+r'\b(.*?)End Sub',src,re.S).group(1)
  reads=field_reads(block);expected_reads=[x[0] for x in spec['reads']]
  if reads!=expected_reads:raise ValueError(proc+': source field-read sequence mismatch')
  if spec['kind']=='standard':
   if 'From Rodadas Where ID_Rodada =' not in block:raise ValueError(proc+': standard base query missing')
  else:
   for token in ['(Select Qt_Cartelas * Vl_Cartela From Rodadas Where ID_Rodada =',') as Vl_ArrecRodada','From Rodada_Config']:
    if token not in block:raise ValueError(proc+': guaranteed base query token missing '+token)
  cyvar=[]
  r8=[];fpcy=[];cyadd=[]
  for i,x in enumerate(ins):
   if x.mnemonic!='call':continue
   name=call_name(x,iat)
   if name=='__vbaCyVar':cyvar.append(output_slots(ins,i))
   elif name=='__vbaR8Cy':r8.append((x.address,input_slots(ins,i)))
   elif name=='__vbaFpCy':fpcy.append((x.address,output_slots(ins,i)))
   elif name=='__vbaCyAdd':cyadd.append((x.address,output_slots(ins,i),cyadd_inputs(ins,i)))
  if [sorted(x) for x in cyvar]!=[sorted(x[1]) for x in spec['reads']]:raise ValueError(proc+': __vbaCyVar field slot map mismatch')
  actual_fmul=[]
  for i,x in enumerate(ins):
   if x.mnemonic!='fmul' or '[ebp -' not in x.op_str.lower():continue
   disp=int(re.search(r'\[ebp - (0x[0-9a-f]+)\]',x.op_str.lower()).group(1),16)
   lo=local_word(ins,i,disp);hi=local_word(ins,i,disp-4)
   if lo is None or hi is None:raise ValueError(proc+': unresolved qword constant')
   value=struct.unpack('<d',struct.pack('<II',lo,hi))[0]
   fp=next((z for z in fpcy if z[0]>x.address),None)
   r8call=next((z for z in reversed(r8) if z[0]<x.address and z[0]>x.address-0x80),None)
   if fp is None or r8call is None:raise ValueError(proc+': FMUL helper chain incomplete')
   actual_fmul.append({'fmul_va':f'0x{x.address:08X}','constant':value,'input_slots':r8call[1],'output_slots':fp[1],'fpcy_va':fp[0]})
  if len(actual_fmul)!=len(spec['fmul']):raise ValueError(proc+': FMUL count mismatch')
  for expected in spec['fmul']:
   coef,inputs,outputs=expected
   match=next((x for x in actual_fmul if x['output_slots']==outputs),None)
   if match is None or abs(match['constant']-coef)>1e-12 or match['input_slots']!=inputs:raise ValueError(proc+f': FMUL def-use mismatch for {coef} {inputs} -> {outputs}')
  if len(cyadd)!=1 or cyadd[0][1]!=spec['cyadd_out'] or cyadd[0][2]!=spec['cyadd_in']:raise ValueError(proc+': CyAdd accumulation mismatch')
  actual_field_slots={x['field']:set(x['currency_frame_words']) for x in temp['currency_conversions']}
  if actual_field_slots!=spec['field_slots']:raise ValueError(proc+': SQL field Currency slots mismatch')
  expected_conversion='__vbaStrCy -> rtcReplace(\",\", \".\")'
  if any(x['conversion']!=expected_conversion for x in temp['currency_conversions']):raise ValueError(proc+': Currency-to-BSTR locale normalization mismatch')
  if temp['assignment_fields']!=list(spec['formulas']):raise ValueError(proc+': SQL field order mismatch')
  clamps={}
  if spec['clamp']:
   bingo=next(x for x in actual_fmul if x['output_slots']==S(0x50,0x54))
   line=next(x for x in actual_fmul if x['output_slots']==S(0x40,0x44))
   if not has_clamp(ins,bingo['fpcy_va'],'0xa0','0xa4','0x50','0x54'):raise ValueError(proc+': Vl_Bingo floor not proven')
   if not has_clamp(ins,line['fpcy_va'],'0x88','0x8c','0x40','0x44'):raise ValueError(proc+': Vl_Linha floor not proven')
   clamps={'Vl_Bingo':'MAX(current Rodada_Config.Vl_Bingo, candidate)','Vl_Linha':'MAX(current Rodada_Config.Vl_Linha, candidate)'}
  field_slot_sets={frozenset(v) for v in spec['field_slots'].values()}
  aux=[x for x in actual_fmul if frozenset(x['output_slots']) not in field_slot_sets]
  results.append({
   'procedure':proc,'context_label':spec['context'],'method_table_index':spec['index'],
   'direct_named_callers':expected_callers,'direct_named_callsite_count':len(temp['named_callsite_lines']),
   'kind':spec['kind'],'base_definition':spec['base'],'state_definition':spec['state'],
   'field_read_order':reads,'field_read_slots':[{'field':name,'slots':sorted(slots)} for name,slots in spec['reads']],
   'field_formulas':spec['formulas'],'derived_ratios':spec['ratios'],'pool_coefficient':spec['pool'],
   'native_fmul_count':len(actual_fmul),
   'native_fmul':[{**x,'input_slots':sorted(x['input_slots']),'output_slots':sorted(x['output_slots']),'fpcy_va':f'0x{x["fpcy_va"]:08X}'} for x in actual_fmul],
   'auxiliary_intermediates':[{'constant':x['constant'],'input_slots':sorted(x['input_slots']),'output_slots':sorted(x['output_slots'])} for x in aux],
   'cyadd':{'call_va':f'0x{cyadd[0][0]:08X}','output_slots':sorted(cyadd[0][1]),'input_slots':sorted(cyadd[0][2])},
   'floors':clamps,'execute_call_va':cmd['call_va'],'final_global_store_va':temp['final_global_store_va']
  })
  if proc in ACTIVE_AUD985 and active_by[proc]['currency_formulas']!=ACTIVE_AUD985[proc]:
   raise ValueError(proc+': active formula map differs from AUD985')
 return {'format':'AUD-988-all-eight-rodadas-builder-formulas-v1','status':'ALL_EIGHT_RODADAS_BUILDER_FORMULAS_RECONCILED','binary_sha256':sha,'counts':{'registered_builders':8,'native_fmul_coefficients':sum(x['native_fmul_count'] for x in results),'currency_accumulators':len(results),'guaranteed_path_floor_pairs':sum(2 for x in results if x['kind']=='guaranteed'),'direct_named_callers':4,'method_table_slots':8,'currency_bstr_conversions':sum(len(x['currency_conversions']) for x in templates['calls'])},'formula_variants':results,'limitations':['Formula ratios are pre-rounding; __vbaFpCy converts to VB6 Currency and runtime rounding affects final values.','Intermediate coefficients not assigned to an UPDATE field are preserved as auxiliary nodes and are not assigned an inferred business meaning.','The six methods without direct named BAS callers are registered in the method-pointer table, but registration alone does not prove runtime invocation.','No SQL or database operation was executed.']}
def load_json(path):return json.loads(Path(path).read_text(encoding='utf-8-sig'))
def main():
 parser=argparse.ArgumentParser()
 for n in ('binary','iat','commandtext','templates','method-table','source','active-formulas','out-json','out-csv'):parser.add_argument('--'+n,type=Path,required=True)
 a=parser.parse_args()
 result=audit(a.binary,a.iat,a.commandtext,a.templates,a.method_table,a.source,a.active_formulas)
 a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(result,indent=2,ensure_ascii=True)+'\n',encoding='utf-8')
 with a.out_csv.open('w',encoding='utf-8-sig',newline='') as stream:
  writer=csv.DictWriter(stream,fieldnames=['procedure','context_label','method_table_index','kind','base_definition','pool_coefficient','derived_ratios','field_formulas','direct_named_callers','native_fmul_count','cyadd_call_va','floors'])
  writer.writeheader()
  for x in result['formula_variants']:
   writer.writerow({'procedure':x['procedure'],'context_label':x['context_label'],'method_table_index':x['method_table_index'],'kind':x['kind'],'base_definition':x['base_definition'],'pool_coefficient':x['pool_coefficient'],'derived_ratios':json.dumps(x['derived_ratios'],sort_keys=True),'field_formulas':json.dumps(x['field_formulas'],sort_keys=True),'direct_named_callers':';'.join(x['direct_named_callers']),'native_fmul_count':x['native_fmul_count'],'cyadd_call_va':x['cyadd']['call_va'],'floors':json.dumps(x['floors'],sort_keys=True)})
 print(json.dumps({'status':result['status'],'counts':result['counts']},indent=2))
if __name__=='__main__':main()
