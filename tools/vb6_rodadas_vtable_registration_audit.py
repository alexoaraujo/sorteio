from __future__ import annotations
import argparse,csv,hashlib,json,struct
from pathlib import Path
import pefile
from capstone import Cs,CS_ARCH_X86,CS_MODE_32
EXPECTED_SHA='73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3'
VTABLE_BASE=0x00415D00
VTABLE_ENTRY_COUNT=53
METHODS=[
 ('Proc_15_27_4C1B80',31,0x00417BEF),
 ('Proc_15_28_4C31C0',32,0x00417BFC),
 ('Proc_15_29_4C4800',33,0x00417C09),
 ('Proc_15_30_4C5E40',34,0x00417C16),
 ('Proc_15_31_4C7480',35,0x00417C23),
 ('Proc_15_32_4C8C10',36,0x00417C30),
 ('Proc_15_33_4CA3A0',37,0x00417C3D),
 ('Proc_15_34_4CBB30',38,0x00417C4A),
]
def audit(binary,commandtext_path,templates_path):
 raw=Path(binary).read_bytes();sha=hashlib.sha256(raw).hexdigest()
 if sha!=EXPECTED_SHA:raise ValueError('PE SHA256 mismatch: '+sha)
 pe=pefile.PE(data=raw,fast_load=True);md=Cs(CS_ARCH_X86,CS_MODE_32)
 def fileoff(va):
  rva=va-pe.OPTIONAL_HEADER.ImageBase
  return pe.get_offset_from_rva(rva)
 table_off=fileoff(VTABLE_BASE)
 table=[struct.unpack_from('<I',raw,table_off+i*4)[0] for i in range(VTABLE_ENTRY_COUNT)]
 if any(x==0 for x in table):raise ValueError('unexpected null inside 53-entry vtable')
 terminator=struct.unpack_from('<I',raw,table_off+VTABLE_ENTRY_COUNT*4)[0]
 if terminator!=0:raise ValueError('vtable null terminator not found at expected index 53')
 cmd=json.loads(Path(commandtext_path).read_text(encoding='utf-8-sig'))
 templates=json.loads(Path(templates_path).read_text(encoding='utf-8-sig'))
 cmd_by={x['procedure']:x for x in cmd['calls']};temp_by={x['procedure']:x for x in templates['calls']}
 rows=[]
 for proc,index,stub in METHODS:
  if proc not in cmd_by or proc not in temp_by:raise ValueError('missing AUD955/AUD984 procedure '+proc)
  entry_va=VTABLE_BASE+index*4;entry_ptr=table[index]
  if entry_ptr!=stub:raise ValueError(f'{proc}: vtable slot {index} points to {entry_ptr:08X}, expected {stub:08X}')
  target=int(cmd_by[proc]['procedure_start_va'],16)
  off=fileoff(stub-8);ins=list(md.disasm(raw[off:off+16],stub-8))
  if len(ins)<2:raise ValueError('short thunk bytes at '+hex(stub))
  prefix,entry=ins[0],ins[1]
  if prefix.address!=stub-8 or prefix.mnemonic!='sub' or prefix.op_str.lower()!='dword ptr [esp + 4], 0xffff':
   raise ValueError(f'{proc}: unexpected adjustor-prefix bytes {prefix.mnemonic} {prefix.op_str}')
  if entry.address!=stub or entry.mnemonic!='jmp' or int(entry.op_str,16)!=target:
   raise ValueError(f'{proc}: vtable JMP target mismatch')
  if temp_by[proc].get('owner_form')!='frmSorteioRandomico':raise ValueError(proc+': owner form mismatch')
  rows.append({'procedure':proc,'owner_form':temp_by[proc]['owner_form'],'vtable_index':index,'vtable_entry_va':f'0x{entry_va:08X}','vtable_pointer':f'0x{entry_ptr:08X}','prefix_va':f'0x{prefix.address:08X}','prefix_instruction':prefix.mnemonic+' '+prefix.op_str,'dispatch_entry_va':f'0x{entry.address:08X}','dispatch_instruction':entry.mnemonic+' '+entry.op_str,'procedure_target_va':f'0x{target:08X}','direct_named_callers':temp_by[proc].get('direct_named_callers',[])})
 return {'format':'AUD-986-rodadas-vtable-registration-v1','status':'ALL_EIGHT_RODADAS_BUILDERS_REGISTERED_IN_METHOD_POINTER_TABLE','binary_sha256':sha,'vtable_base':f'0x{VTABLE_BASE:08X}','vtable_entries_before_null':VTABLE_ENTRY_COUNT,'counts':{'builders_registered':8,'contiguous_vtable_slots':8,'dispatch_jmp_entries_verified':8,'adjustor_prefixes_bypassed_by_table_pointer':8,'direct_named_callers_in_decompiled_bas':4},'methods':rows,'interpretation':'The method-pointer table (vtable-like) entries point to the JMP instruction at each stub, not to the preceding SUB [ESP+4],0xFFFF prefix. Thus these dispatch pointers enter at the JMP and bypass that preceding adjustment instruction. All eight procedures are registered in the method-pointer table associated with frmSorteioRandomico; registration proves dispatch-table membership, not that every method is invoked at runtime. The absence of a direct named BAS call for six methods does not imply dead code.'}
def main():
 p=argparse.ArgumentParser()
 for n in ('binary','commandtext','templates','out-json','out-csv'):p.add_argument('--'+n,type=Path,required=True)
 a=p.parse_args();r=audit(a.binary,a.commandtext,a.templates)
 a.out_json.parent.mkdir(parents=True,exist_ok=True);a.out_json.write_text(json.dumps(r,indent=2,ensure_ascii=True)+'\n',encoding='utf-8')
 with a.out_csv.open('w',encoding='utf-8-sig',newline='') as f:
  w=csv.DictWriter(f,fieldnames=['procedure','owner_form','vtable_index','vtable_entry_va','vtable_pointer','prefix_va','prefix_instruction','dispatch_entry_va','dispatch_instruction','procedure_target_va','direct_named_callers'])
  w.writeheader()
  for x in r['methods']:
   y=dict(x);y['direct_named_callers']=';'.join(y['direct_named_callers']);w.writerow(y)
 print(json.dumps({'status':r['status'],'vtable_base':r['vtable_base'],'vtable_entries_before_null':r['vtable_entries_before_null'],'counts':r['counts']},indent=2))
if __name__=='__main__':main()
