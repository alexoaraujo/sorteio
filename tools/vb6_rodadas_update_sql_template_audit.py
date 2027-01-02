from __future__ import annotations
import argparse,csv,hashlib,json,re,struct
from pathlib import Path
import pefile
from capstone import Cs,CS_ARCH_X86,CS_MODE_32
EXPECTED_SHA='73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3'
CALLS={
 '0x004C2E63':7,'0x004C44A9':7,'0x004C5AE9':7,'0x004C7123':7,
 '0x004C88BA':3,'0x004CA04A':3,'0x004CB7DA':3,'0x004CCF6A':3,
}
FIELD_LITERALS={
 'Vl_Linha':0x004214E8,'Vl_Bingo':0x0041941C,'Vl_Acumulado':0x00419438,
 'Vl_IR':0x0042132C,'Vl_Meta':0x0042152C,'Vl_Clube':0x00421548,'Vl_ReceitaBruta':0x00421564,
}
STATIC={
 0x004214E8:'UPDATE Rodadas SET Vl_Linha = ',0x004193C8:',',0x004193D0:'.',
 0x004193D8:', ',0x00421168:',  ',0x0041941C:'Vl_Bingo = ',
 0x00419438:'Vl_Acumulado = ',0x0042132C:'Vl_IR = ',0x0042152C:'Vl_Meta = ',
 0x00421548:'Vl_Clube = ',0x00421564:'Vl_ReceitaBruta = ',0x00421590:'Where Id_Rodada = ',
 0x0041961C:' ',
}
def rows(path):
 with Path(path).open(encoding='utf-8-sig',newline='') as f:return list(csv.DictReader(f))
def decode_bstr(raw,pe,va):
 off=pe.get_offset_from_rva(va-pe.OPTIONAL_HEADER.ImageBase)
 if off<4:raise ValueError('invalid BSTR offset')
 n=struct.unpack_from('<I',raw,off-4)[0]
 if n%2 or off+n>len(raw):raise ValueError(f'invalid BSTR length at 0x{va:08X}')
 return raw[off:off+n].decode('utf-16le')
def call_symbol(ins,va,iat):
 x=next((x for x in ins if x.address==va),None)
 if x is None or x.mnemonic!='call':raise ValueError(f'missing CALL 0x{va:08X}')
 m=re.search(r'\[0x([0-9a-f]+)\]',x.op_str.lower())
 if not m:raise ValueError(f'CALL 0x{va:08X} is not indirect IAT call')
 return iat.get(int(m.group(1),16),'')
def ebp_slot(op):
 m=re.search(r'\[ebp - (0x[0-9a-f]+)\]',op.lower())
 if not m:raise ValueError(f'expected EBP-relative currency word, got {op}')
 return m.group(1)
def parse_contexts(source_text):
 lines=source_text.splitlines()
 current=None
 owner_by_line=[]
 for line in lines:
  m=re.match(r'\s*Public Sub ([A-Za-z0-9_]+)',line)
  if m:current=m.group(1)
  owner_by_line.append(current)
  if line.strip()=='End Sub':current=None
 pattern=re.compile(r'Public Sub (Proc_15_(?:27|28|29|30|31|32|33|34)_[A-Za-z0-9_]+)\b(.*?)End Sub',re.S)
 result={}
 for m in pattern.finditer(source_text):
  proc=m.group(1);context=re.search(r'=\s*"([^"]*CalcValores[^"]*)"',m.group(2))
  owner=re.search(r'=\s*"(frmSorteioRandomico)"',m.group(2))
  if not (context and owner):continue
  sites=[]
  for i,line in enumerate(lines):
   if proc in line and not line.lstrip().startswith('Public Sub'):
    sites.append({'line':i+1,'caller':owner_by_line[i]})
  callers=sorted({x['caller'] for x in sites if x['caller']})
  result[proc]={'context_label':context.group(1),'owner_form':owner.group(1),'named_callsite_lines':[x['line'] for x in sites],'direct_named_callers':callers}
 return result
def audit(binary,iat_path,commandtext_path,writer_path,field_path,source_path):
 raw=Path(binary).read_bytes();digest=hashlib.sha256(raw).hexdigest()
 if digest!=EXPECTED_SHA:raise ValueError(f'PE SHA256 mismatch: {digest}')
 pe=pefile.PE(data=raw,fast_load=True)
 if pe.FILE_HEADER.Machine!=0x14c:raise ValueError('expected I386 PE32')
 iat={int(x['iat_va'],16):x['import_name'].strip() for x in rows(iat_path)}
 for va,name in [(0x004013A4,'__vbaStrCy'),(0x00401230,'rtcReplace'),(0x00401084,'__vbaStrCat'),(0x00401358,'__vbaStrMove')]:
  if iat.get(va)!=name:raise ValueError(f'IAT mismatch at 0x{va:08X}: {iat.get(va)}')
 cmd=json.loads(Path(commandtext_path).read_text(encoding='utf-8-sig'))
 writers=json.loads(Path(writer_path).read_text(encoding='utf-8-sig'))
 fields=json.loads(Path(field_path).read_text(encoding='utf-8-sig'))
 contexts=parse_contexts(Path(source_path).read_text(encoding='utf-8-sig',errors='replace'))
 cmd_by={x['call_va']:x for x in cmd['calls']};writer_by={x['call_va']:x for x in writers['calls']};field_by={x['call_va']:x for x in fields['calls']}
 for va,expected in STATIC.items():
  actual=decode_bstr(raw,pe,va)
  if actual!=expected:raise ValueError(f'BSTR mismatch at 0x{va:08X}: {actual!r}')
 md=Cs(CS_ARCH_X86,CS_MODE_32);out=[]
 for execute_va,nfields in CALLS.items():
  c=cmd_by[execute_va];w=writer_by[execute_va];f=field_by[execute_va]
  if c['procedure'] not in contexts:raise ValueError('missing lexical context for ' + c['procedure'])
  context=contexts[c['procedure']]
  start=int(c['procedure_start_va'],16);end=int(execute_va,16)
  off=pe.get_offset_from_rva(start-pe.OPTIONAL_HEADER.ImageBase)
  ins=list(md.disasm(raw[off:off+end-start],start))
  calls=[]
  for x in ins:
   if x.mnemonic=='call':
    m=re.search(r'\[0x([0-9a-f]+)\]',x.op_str.lower())
    if m:
     sym=iat.get(int(m.group(1),16),'')
     if sym in ('__vbaStrCy','rtcReplace','__vbaStrCat'):calls.append((x.address,sym))
  strcy=[va for va,sym in calls if sym=='__vbaStrCy'];replace=[va for va,sym in calls if sym=='rtcReplace'];strcat=[va for va,sym in calls if sym=='__vbaStrCat']
  if len(strcy)!=nfields or len(replace)!=nfields:raise ValueError(f'{execute_va}: expected {nfields} StrCy/Replace calls, got {len(strcy)}/{len(replace)}')
  expected_names=['Vl_Linha','Vl_Bingo','Vl_Acumulado']+(['Vl_IR','Vl_Meta','Vl_Clube','Vl_ReceitaBruta'] if nfields==7 else [])
  expected_addrs=[FIELD_LITERALS[n] for n in expected_names]+[0x00421590]
  actual_addrs=[]
  for x in ins:
   if x.mnemonic=='push' and x.op_str.startswith('0x'):
    v=int(x.op_str,16)
    if v in expected_addrs:actual_addrs.append(v)
  if actual_addrs!=expected_addrs:raise ValueError(f'{execute_va}: field literal order mismatch: {[hex(x) for x in actual_addrs]}')
  sep_addrs=[]
  for x in ins:
   if x.mnemonic=='push' and x.op_str.startswith('0x') and int(x.op_str,16) in (0x004193D8,0x00421168,0x0041961C):sep_addrs.append(int(x.op_str,16))
  expected_seps=([0x004193D8,0x00421168,0x004193D8,0x004193D8,0x004193D8,0x004193D8,0x0041961C] if nfields==7 else [0x004193D8,0x00421168,0x0041961C])
  if sep_addrs!=expected_seps:raise ValueError(f'{execute_va}: separator order mismatch')
  values=[]
  for name,sc in zip(expected_names,strcy):
   idx=next(i for i,x in enumerate(ins) if x.address==sc)
   prev=ins[idx-4:idx]
   if len(prev)!=4 or prev[0].mnemonic!='mov' or prev[1].mnemonic!='push' or prev[2].mnemonic!='mov' or prev[3].mnemonic!='push':raise ValueError(f'{sc:08X}: unexpected 64-bit currency stack setup')
   slots=[ebp_slot(prev[0].op_str),ebp_slot(prev[2].op_str)]
   if call_symbol(ins,sc,iat)!='__vbaStrCy':raise ValueError('currency conversion helper mismatch')
   next_replace=next((rv for rv in replace if rv>sc),None)
   next_strcy=next((sv for sv in strcy if sv>sc),None)
   if next_replace is None or (next_strcy is not None and next_replace>next_strcy):raise ValueError(f'{sc:08X}: missing following rtcReplace')
   setup=ins[max(0,idx-8):idx]
   pushed={int(x.op_str,16) for x in setup if x.mnemonic=='push' and x.op_str.startswith('0x')}
   if not {0x004193C8,0x004193D0}.issubset(pushed):raise ValueError(f'{sc:08X}: decimal separator args absent')
   values.append({'field':name,'currency_helper_va':f'0x{sc:08X}','replace_helper_va':f'0x{next_replace:08X}','currency_frame_words':slots,'conversion':'__vbaStrCy -> rtcReplace(",", ".")'})
  if len(strcat)!=(22 if nfields==7 else 10):raise ValueError(f'{execute_va}: unexpected StrCat count {len(strcat)}')
  suffix=int(f['concat_consuming_converted_bstr_va'],16)
  if suffix not in strcat or int(f['field_offset'],16)!=0x70:raise ValueError(f'{execute_va}: ID_Rodada suffix chain mismatch')
  if call_symbol(ins,int(w['store_va'],16),iat)!='__vbaStrMove':raise ValueError(f'{execute_va}: global store helper mismatch')
  template=('UPDATE Rodadas SET Vl_Linha = <currency_1>, Vl_Bingo = <currency_2>,  Vl_Acumulado = <currency_3>, Vl_IR = <currency_4>, Vl_Meta = <currency_5>, Vl_Clube = <currency_6>, Vl_ReceitaBruta = <currency_7> Where Id_Rodada = <ID_Rodada>' if nfields==7 else 'UPDATE Rodadas SET Vl_Linha = <currency_1>, Vl_Bingo = <currency_2>,  Vl_Acumulado = <currency_3> Where Id_Rodada = <ID_Rodada>')
  out.append({'execute_call_va':execute_va,'procedure':c['procedure'],'context_label':context['context_label'],'owner_form':context['owner_form'],'named_callsite_lines':context['named_callsite_lines'],'direct_named_callers':context['direct_named_callers'],'assignment_count':nfields,'assignment_fields':expected_names,'currency_conversions':values,'separator_literal_vas':[f'0x{x:08X}' for x in sep_addrs],'field_literal_vas':[f'0x{x:08X}' for x in expected_addrs],'strcat_count':len(strcat),'dynamic_id_concat_call_va':f['concat_consuming_converted_bstr_va'],'dynamic_id_field':'ID_Rodada','dynamic_id_offset':'0x70','final_global_store_va':w['store_va'],'sql_template':template})
 return {'format':'AUD-984-rodadas-update-currency-template-v1','status':'ALL_8_RODADAS_UPDATE_TEMPLATES_RECONCILED','binary_sha256':digest,'counts':{'execute_calls':8,'seven_field_updates':4,'three_field_updates':4,'currency_conversions':sum(CALLS.values()),'rtc_replace_calls':sum(CALLS.values()),'sql_template_variants':2,'context_labels_verified':len(contexts),'direct_named_call_sites':sum(len(x['named_callsite_lines']) for x in contexts.values()),'direct_named_called_procedures':sum(bool(x['named_callsite_lines']) for x in contexts.values())},'static_bstr_literals':{f'0x{k:08X}':v for k,v in STATIC.items()},'calls':out,'limitations':['Currency expressions are represented by EBP-relative 64-bit stack-word pairs; their full business-source def-use is not resolved here.','The native rtcReplace argument pair is the literal comma and period, consistent with decimal-separator normalization.','ID_Rodada identity at Me+0x70 comes from AUD-960; no SQL was executed.']}
def main():
 p=argparse.ArgumentParser()
 for n in ('binary','iat','commandtext','writer','field','source','out-json','out-csv'):p.add_argument('--'+n,type=Path,required=True)
 a=p.parse_args();r=audit(a.binary,a.iat,a.commandtext,a.writer,a.field,a.source)
 a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2,ensure_ascii=False)+'\n',encoding='utf-8')
 cols=['execute_call_va','procedure','context_label','owner_form','named_callsite_lines','direct_named_callers','assignment_count','assignment_fields','currency_conversions','dynamic_id_concat_call_va','dynamic_id_field','sql_template']
 with a.out_csv.open('w',encoding='utf-8-sig',newline='') as f:
  w=csv.DictWriter(f,fieldnames=cols);w.writeheader()
  for x in r['calls']:w.writerow({k:(';'.join(map(str,x[k])) if k in ('assignment_fields','named_callsite_lines','direct_named_callers') else (len(x[k]) if k=='currency_conversions' else x.get(k,''))) for k in cols})
 print(json.dumps({'status':r['status'],'counts':r['counts']},indent=2))
if __name__=='__main__':main()
