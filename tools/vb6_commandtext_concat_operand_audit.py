from __future__ import annotations
import argparse,csv,hashlib,json,re,struct
from pathlib import Path
import pefile
from capstone import Cs,CS_ARCH_X86,CS_MODE_32

EXPECTED_BINARY_SHA256='73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3'
GLOBAL_BSTR=0x004DC094
STATIC={
 0x00421590:'Where Id_Rodada = ',
 0x00421AA8:'Where ID_Rodada = 0 and Not Cd_Jogada in (Select Cd_Jogada From Rodada_Jogadas Where ID_Rodada = ',
 0x0041A7EC:')',
 0x00421940:'INSERT INTO Rodada_Jogadas (ID_Rodada, Cd_Jogada, Ordem) ',
 0x004219B8:'SELECT ',
 0x004219CC:', Cd_Jogada, Ordem ',
 0x004219F8:'From Rodada_Jogadas ',
 0x00421B70:'UPDATE Rodada_Config Set Rodada_Config.Vl_Acumulado = Rodadas.Vl_Acumulado ',
 0x00421C0C:'FROM Rodada_Config, Rodadas ',
 0x00421C4C:'WHERE Rodadas.ID_Rodada = ',
}
UPDATE_SUFFIX_CALLS={
 '0x004C2E63':0x004C2D7C,'0x004C44A9':0x004C43C2,
 '0x004C5AE9':0x004C5A02,'0x004C7123':0x004C703C,
 '0x004C88BA':0x004C87D3,'0x004CA04A':0x004C9F63,
 '0x004CB7DA':0x004CB6F3,'0x004CCF6A':0x004CCE83,
}

def load_csv(path):
 with Path(path).open(encoding='utf-8-sig',newline='') as f:return list(csv.DictReader(f))
def decode_bstr_bytes(raw:bytes,offset:int)->str:
 if offset<4 or offset+4>len(raw):raise ValueError('BSTR offset out of bounds')
 n=struct.unpack_from('<I',raw,offset-4)[0]
 if n>len(raw)-offset:raise ValueError('BSTR length out of bounds')
 if n%2:raise ValueError('BSTR length is not UTF-16 byte aligned')
 return raw[offset:offset+n].decode('utf-16le')
def decode_bstr(raw,pe,va):
 off=pe.get_offset_from_rva(va-pe.OPTIONAL_HEADER.ImageBase)
 return decode_bstr_bytes(raw,off)
def load_iat(path):
 return {int(r['iat_va'],16):r['import_name'].strip() for r in load_csv(path)}
def disassemble(raw,pe,start,end,md):
 off=pe.get_offset_from_rva(start-pe.OPTIONAL_HEADER.ImageBase)
 return list(md.disasm(raw[off:off+end-start],start))
def call_symbol(ins,address,iat):
 x=next((z for z in ins if z.address==address),None)
 if x is None or x.mnemonic!='call':raise ValueError(f'missing CALL at 0x{address:08X}')
 m=re.search(r'\[0x([0-9a-f]+)\]',x.op_str.lower())
 if not m:raise ValueError(f'CALL at 0x{address:08X} is not an IAT indirect call')
 return iat.get(int(m.group(1),16),'')
def find_instruction(ins,address):
 x=next((z for z in ins if z.address==address),None)
 if x is None:raise ValueError(f'missing instruction at 0x{address:08X}')
 return x
def verify_literal_cat(ins,call_va,literal_va,iat,global_left=False):
 if call_symbol(ins,call_va,iat)!='__vbaStrCat':raise ValueError(f'0x{call_va:08X} is not __vbaStrCat')
 i=next(i for i,z in enumerate(ins) if z.address==call_va)
 if i<2:raise ValueError('missing concat argument pushes')
 right=ins[i-1];left=ins[i-2]
 if right.mnemonic!='push' or int(right.op_str,16)!=literal_va:raise ValueError(f'0x{call_va:08X} does not push literal 0x{literal_va:08X}')
 if left.mnemonic!='push':raise ValueError(f'0x{call_va:08X} missing left BSTR push')
 if global_left:
  if i<3:raise ValueError('missing global BSTR load')
  load=ins[i-3]
  if load.mnemonic!='mov' or '0x4dc094' not in load.op_str.lower().replace(' ','') or load.op_str.split(',')[0].strip()!=left.op_str.strip().split()[0]:
   raise ValueError(f'0x{call_va:08X} left operand is not loaded from global BSTR slot')
 return {'call_va':f'0x{call_va:08X}','literal_va':f'0x{literal_va:08X}','left_push':left.op_str,'right_push':right.op_str,'left_is_global_bstr':global_left}
def verify_global_store(ins,call_va,iat):
 if call_symbol(ins,call_va,iat)!='__vbaStrMove':raise ValueError(f'0x{call_va:08X} is not __vbaStrMove')
 i=next(i for i,z in enumerate(ins) if z.address==call_va)
 if i<2 or ins[i-2].mnemonic!='mov' or ins[i-2].op_str.lower().replace(' ','')!='edx,eax' or ins[i-1].mnemonic!='mov' or '0x4dc094' not in ins[i-1].op_str.lower().replace(' ',''):
  raise ValueError(f'0x{call_va:08X} does not store EAX BSTR into global slot')
 return {'store_call_va':f'0x{call_va:08X}','helper':'__vbaStrMove','destination':f'0x{GLOBAL_BSTR:08X}'}
def verify_global_copy(ins,call_va,literal_va,iat):
 if call_symbol(ins,call_va,iat)!='__vbaStrCopy':raise ValueError(f'0x{call_va:08X} is not __vbaStrCopy')
 i=next(i for i,z in enumerate(ins) if z.address==call_va)
 prior=ins[max(0,i-2):i]
 if len(prior)!=2 or prior[0].mnemonic!='mov' or prior[1].mnemonic!='mov':raise ValueError('unexpected StrCopy setup')
 if int(prior[0].op_str.split(',')[1].strip(),16)!=literal_va:raise ValueError('StrCopy source literal mismatch')
 if int(prior[1].op_str.split(',')[1].strip(),16)!=GLOBAL_BSTR:raise ValueError('StrCopy destination global mismatch')
 return {'call_va':f'0x{call_va:08X}','literal_va':f'0x{literal_va:08X}','destination':f'0x{GLOBAL_BSTR:08X}'}

def audit(binary,iat_csv,cmd_json,writer_json,field_json):
 raw=Path(binary).read_bytes();digest=hashlib.sha256(raw).hexdigest()
 if digest!=EXPECTED_BINARY_SHA256:raise ValueError(f'binary SHA256 mismatch: {digest}')
 pe=pefile.PE(data=raw,fast_load=True)
 if pe.FILE_HEADER.Machine!=0x14c:raise ValueError('expected PE32/I386')
 iat=load_iat(iat_csv);cmd=json.loads(Path(cmd_json).read_text(encoding='utf-8-sig'));writers=json.loads(Path(writer_json).read_text(encoding='utf-8-sig'));fields=json.loads(Path(field_json).read_text(encoding='utf-8-sig'))
 cmd_by={x['call_va']:x for x in cmd['calls']};field_by={x['call_va']:x for x in fields['calls']};writer_by={x['call_va']:x for x in writers['calls']}
 if len(UPDATE_SUFFIX_CALLS)!=8 or len(field_by)!=10:raise ValueError('expected eight update builders and ten Me+0x70 chains')
 for va,expected in STATIC.items():
  actual=decode_bstr(raw,pe,va)
  if actual!=expected:raise ValueError(f'BSTR 0x{va:08X} mismatch: {actual!r}')
 md=Cs(CS_ARCH_X86,CS_MODE_32);out=[]
 for call_va,suffix_call in UPDATE_SUFFIX_CALLS.items():
  c=cmd_by[call_va];w=writer_by[call_va];f=field_by[call_va];start=int(c['procedure_start_va'],16);end=int(call_va,16)
  ins=disassemble(raw,pe,start,end+16,md);literal=STATIC[0x00421590]
  suffix=verify_literal_cat(ins,suffix_call,0x00421590,iat,global_left=True)
  dyn=int(f['concat_consuming_converted_bstr_va'],16)
  if call_symbol(ins,dyn,iat)!='__vbaStrCat':raise ValueError(f'dynamic concat unresolved for {call_va}')
  if int(f['field_offset'],16)!=0x70:raise ValueError('unexpected dynamic field offset')
  if call_symbol(ins,int(w['producer_call_va'],16),iat)!='__vbaStrCat':raise ValueError('final producer helper mismatch')
  store=verify_global_store(ins,int(w['store_va'],16),iat)
  out.append({'call_va':call_va,'procedure':c['procedure'],'kind':'UPDATE_RODADAS_SUFFIX','suffix_call_va':f'0x{suffix_call:08X}','suffix_literal_va':'0x00421590','suffix_literal':literal,'dynamic_concat_call_va':f['concat_consuming_converted_bstr_va'],'dynamic_field_offset':'0x70','dynamic_field_semantic':'ID_Rodada (AUD-960)','prefix':'previous global BSTR content; not fully reconstructed by this audit','suffix_proof':suffix,'final_global_store':store})
 # Proc_15_35: INSERT INTO Rodada_Jogadas builder.
 call='0x004CD6B6';c=cmd_by[call];w=writer_by[call];f=field_by[call];start=int(c['procedure_start_va'],16);ins=disassemble(raw,pe,start,int(call,16)+16,md)
 seed=verify_global_copy(ins,0x004CD513,0x00421940,iat)
 insert_literals=[(0x004CD52B,0x004219B8),(0x004CD56D,0x004219CC),(0x004CD5A9,0x004219F8),(0x004CD5CF,0x00421AA8),(0x004CD611,0x0041A7EC)]
 cats=[verify_literal_cat(ins,a,b,iat,global_left=(a==0x004CD5CF)) for a,b in insert_literals]
 dyn=int(f['concat_consuming_converted_bstr_va'],16)
 if dyn!=0x004CD5FA or call_symbol(ins,dyn,iat)!='__vbaStrCat':raise ValueError('INSERT builder dynamic ID_Rodada concat mismatch')
 store=verify_global_store(ins,int(w['store_va'],16),iat)
 out.append({'call_va':call,'procedure':c['procedure'],'kind':'INSERT_RODADA_JOGADAS_TEMPLATE','seed':seed,'literal_operands':[{'va':f'0x{a:08X}','text':STATIC[b]} for a,b in [(0x00421940,0x00421940),(0x004219B8,0x004219B8),(0x004219CC,0x004219CC),(0x004219F8,0x004219F8),(0x00421AA8,0x00421AA8),(0x0041A7EC,0x0041A7EC)]],'dynamic_concat_calls':[f['concat_consuming_converted_bstr_va']],'dynamic_field_offset':'0x70','dynamic_field_semantic':'ID_Rodada (AUD-960)','expression_template':'INSERT INTO Rodada_Jogadas (ID_Rodada, Cd_Jogada, Ordem) SELECT <ID_Rodada>, Cd_Jogada, Ordem From Rodada_Jogadas Where ID_Rodada = 0 and Not Cd_Jogada in (Select Cd_Jogada From Rodada_Jogadas Where ID_Rodada = <ID_Rodada>)','concat_proofs':cats,'final_global_store':store})
 # Proc_15_35: UPDATE Rodada_Config builder.
 call='0x004CD858';c=cmd_by[call];w=writer_by[call];f=field_by[call];start=int(c['procedure_start_va'],16);ins=disassemble(raw,pe,start,int(call,16)+16,md)
 seed=verify_global_copy(ins,0x004CD74D,0x00421B70,iat)
 update_literals=[(0x004CD766,0x00421C0C),(0x004CD78C,0x00421C4C)]
 cats=[verify_literal_cat(ins,a,b,iat,global_left=True) for a,b in update_literals]
 dyn=int(f['concat_consuming_converted_bstr_va'],16)
 if dyn!=0x004CD7B7 or call_symbol(ins,dyn,iat)!='__vbaStrCat':raise ValueError('UPDATE Rodada_Config dynamic ID_Rodada concat mismatch')
 store=verify_global_store(ins,int(w['store_va'],16),iat)
 out.append({'call_va':call,'procedure':c['procedure'],'kind':'UPDATE_RODADA_CONFIG_TEMPLATE','seed':seed,'literal_operands':[{'va':f'0x{a:08X}','text':STATIC[b]} for a,b in [(0x00421B70,0x00421B70),(0x00421C0C,0x00421C0C),(0x00421C4C,0x00421C4C)]],'dynamic_concat_calls':[f['concat_consuming_converted_bstr_va']],'dynamic_field_offset':'0x70','dynamic_field_semantic':'ID_Rodada (AUD-960)','expression_template':'UPDATE Rodada_Config Set Rodada_Config.Vl_Acumulado = Rodadas.Vl_Acumulado FROM Rodada_Config, Rodadas WHERE Rodadas.ID_Rodada = <ID_Rodada>','concat_proofs':cats,'final_global_store':store})
 return {'format':'AUD-983-native-commandtext-concat-operands-v1','status':'ALL_10_EXECUTE_CALLS_HAVE_CONCAT_OPERAND_PROOFS','binary_sha256':digest,'counts':{'execute_calls':len(out),'update_rodadas_suffix_builders':8,'complete_sql_templates':2,'static_bstr_literals':len(STATIC)},'static_bstr_literals':{f'0x{k:08X}':v for k,v in STATIC.items()},'calls':out,'limitations':['The eight UPDATE Rodadas builders append a proven ID_Rodada suffix to a prior global BSTR; this audit does not claim the entire preceding assignment list is fully reconstructed.','The two Proc_15_35 SQL templates are statically reconstructed with dynamic ID_Rodada placeholders; runtime values and database effects are unknown.','AUD-960 supplies the independent semantic identity of Me+0x70 as ID_Rodada.','No SQL, COM, or database was executed.']}

def main():
 p=argparse.ArgumentParser(description=__doc__)
 for n in ('binary','iat','commandtext','writer','field','out-json','out-csv'):p.add_argument('--'+n,type=Path,required=True)
 a=p.parse_args();r=audit(a.binary,a.iat,a.commandtext,a.writer,a.field)
 a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2,ensure_ascii=False)+'\n',encoding='utf-8')
 cols=['call_va','procedure','kind','dynamic_field_offset','dynamic_field_semantic','expression_template','final_global_store_va']
 with a.out_csv.open('w',encoding='utf-8-sig',newline='') as f:
  w=csv.DictWriter(f,fieldnames=cols);w.writeheader()
  for x in r['calls']:w.writerow({k:x.get(k,'') for k in cols})
 print(json.dumps({'status':r['status'],'counts':r['counts']},indent=2))
if __name__=='__main__':main()
