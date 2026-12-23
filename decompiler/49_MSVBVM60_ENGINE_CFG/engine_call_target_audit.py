#!/usr/bin/env python3
"""Static inventory of direct/indirect calls and indirect exits in the VB runtime engine."""
import argparse,csv,hashlib,json,pathlib,struct,collections,re
import pefile
SOURCE_SIZE=1386496
SOURCE_SHA256='3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e'
SOURCE_BLOB='794c35890febf980e4d86402a72bb58d83139110'
IMAGE_BASE=0x66000000

def main():
 ap=argparse.ArgumentParser(); ap.add_argument('--dll',required=True,type=pathlib.Path); ap.add_argument('--graph',required=True,type=pathlib.Path); ap.add_argument('--out',required=True,type=pathlib.Path); a=ap.parse_args()
 b=a.dll.read_bytes(); sha=hashlib.sha256(b).hexdigest(); blob=hashlib.sha1(b'blob '+str(len(b)).encode()+b'\0'+b).hexdigest(); assert len(b)==SOURCE_SIZE and sha==SOURCE_SHA256 and blob==SOURCE_BLOB
 g=json.loads(a.graph.read_text(encoding='utf-8')); lo,hi=[int(x,16) for x in g['engine_range']]
 pe=pefile.PE(str(a.dll)); imports={item.address:(dll.dll.decode('ascii','replace'),item.name.decode('ascii','replace') if item.name else f'ordinal_{item.ordinal}') for dll in getattr(pe,'DIRECTORY_ENTRY_IMPORT',[]) for item in dll.imports}; exports={pe.OPTIONAL_HEADER.ImageBase+item.address:(item.name.decode('ascii','replace') if item.name else f'ordinal_{item.ordinal}') for item in getattr(getattr(pe,'DIRECTORY_ENTRY_EXPORT',None),'symbols',[])}
 pe=struct.unpack_from('<I',b,0x3c)[0]; n=struct.unpack_from('<H',b,pe+6)[0]; opt=struct.unpack_from('<H',b,pe+20)[0]; st=pe+24+opt; sections=[]
 for i in range(n):
  o=st+i*40; name=b[o:o+8].split(b'\0')[0].decode('ascii','replace'); vs,rva,rs,ro=struct.unpack_from('<IIII',b,o+8); flags=struct.unpack_from('<I',b,o+36)[0]; sections.append({'name':name,'rva':rva,'raw_size':rs,'raw':ro,'virtual_size':vs,'executable':bool(flags&0x20000000)})
 def read_va(va,size):
  rva=va-IMAGE_BASE
  for s in sections:
   span=min(s['raw_size'],s['virtual_size'] or s['raw_size'])
   if s['rva']<=rva<s['rva']+span:
    nread=min(size,s['rva']+span-rva); return b[s['raw']+rva-s['rva']:s['raw']+rva-s['rva']+nread],s['name'],s['executable']
  return b'',None,False
 try:
  import capstone
  md=capstone.Cs(capstone.CS_ARCH_X86,capstone.CS_MODE_32)
 except ImportError as e: raise SystemExit('Capstone required: '+str(e))
 instructions={int(x['va'],16):x for x in g['instructions']}; groups=collections.defaultdict(list); indirect=[]
 for c in g['calls']:
  if c.get('target') is None: indirect.append(c)
  else: groups[int(c['target'],16)].append(c)
 direct_rows=[]; thunk_count=0; outside_count=0; inside_count=0; decoded_count=0
 for target,sites in sorted(groups.items()):
  raw,section,executable=read_va(target,64); decoded=list(md.disasm(raw,target))[:10]
  first=decoded[0] if decoded else None; is_iat_thunk=bool(first and first.mnemonic=='jmp' and first.op_str.startswith('dword ptr [0x')); slot=int(re.search(r'0x([0-9a-fA-F]+)',first.op_str).group(1),16) if is_iat_thunk else None; imported=imports.get(slot) if slot is not None else None; exported=exports.get(target)
  in_engine=lo<=target<hi; thunk_count+=int(is_iat_thunk); inside_count+=int(in_engine); outside_count+=int(not in_engine); decoded_count+=int(target in instructions)
  if in_engine: cls='engine_internal_direct_target'
  elif imported: cls='import_thunk_to_named_external_api'
  elif exported: cls='exported_runtime_helper'
  elif is_iat_thunk: cls='absolute_indirect_jump_thunk_unresolved_import'
  elif executable: cls='same_image_executable_helper_candidate'
  else: cls='unmapped_or_non_executable_target'
  direct_rows.append({'target':f'{target:08X}','call_sites':len(sites),'sites':';'.join(x['site'] for x in sites),'section':section or 'UNMAPPED','executable':int(executable),'inside_engine_range':int(in_engine),'target_is_graph_instruction':int(target in instructions),'structural_class':cls,'import_module':imported[0] if imported else '','import_name':imported[1] if imported else '','export_name':exported or '', 'entry_bytes':raw[:12].hex(),'linear_decode':' | '.join(f'{i.mnemonic} {i.op_str}'.strip() for i in decoded[:8])})
 indirect_rows=[]; operand_counts=collections.Counter()
 for c in indirect:
  op=c['instruction'].split(' ',1)[1] if ' ' in c['instruction'] else c['instruction']; operand_counts[op]+=1; site=int(c['site'],16); prev=[instructions[x] for x in sorted(k for k in instructions if site-24<=k<site)]; indirect_rows.append({'site':c['site'],'instruction':c['instruction'],'operand_form':op,'preceding_instructions':' | '.join((x['mnemonic']+' '+x['op_str']).strip() for x in prev[-5:])})
 exit_rows=[]; exit_forms=collections.Counter()
 for x in g['indirect_exits']:
  ins=x['instruction']; form=ins.split(' ',1)[1] if ' ' in ins else ins; exit_forms[form]+=1; exit_rows.append({'site':x['va'],'instruction':ins,'operand_form':form})
 out=a.out.resolve(); out.mkdir(parents=True,exist_ok=False)
 for name,rows in [('direct-call-targets.csv',direct_rows),('indirect-call-sites.csv',indirect_rows),('indirect-exit-sites.csv',exit_rows)]:
  with (out/name).open('w',newline='',encoding='utf-8') as f:
   w=csv.DictWriter(f,fieldnames=list(rows[0]) if rows else ['empty']); w.writeheader(); w.writerows(rows)
 summary={'status':'PASS_STATIC_CALL_TARGET_INVENTORY','semantic_status':'STRUCTURAL_ONLY_NO_OPCODE_OR_COM_SEMANTICS_ASSIGNED','source':{'size':len(b),'sha256':sha,'git_blob_sha1':blob},'engine_range':[f'{lo:08X}',f'{hi:08X}'],'graph_call_records':len(g['calls']),'direct_call_sites':sum(len(x) for x in groups.values()),'direct_unique_targets':len(groups),'direct_targets_inside_engine_range':inside_count,'direct_targets_outside_engine_range':outside_count,'direct_targets_matching_graph_instruction_nodes':decoded_count,'absolute_indirect_jump_thunk_candidates':thunk_count,'resolved_import_thunks':sum(1 for x in direct_rows if x['import_name']),'exported_runtime_helper_targets':sum(1 for x in direct_rows if x['export_name']),'exported_targets_outside_engine':sum(1 for x in direct_rows if x['export_name'] and not x['inside_engine_range']),'exported_targets_inside_engine':sum(1 for x in direct_rows if x['export_name'] and x['inside_engine_range']),'same_image_unexported_executable_helpers_outside_engine':sum(1 for x in direct_rows if x['structural_class']=='same_image_executable_helper_candidate'),'indirect_call_sites':len(indirect),'indirect_call_operand_forms':dict(sorted(operand_counts.items())),'indirect_exit_sites':len(exit_rows),'indirect_exit_operand_forms':dict(sorted(exit_forms.items())),'graph_instruction_count':len(g['instructions']),'scope':'Direct call target bytes are linearly decoded for inventory only; no function boundaries, import names, COM interfaces, opcode meanings, or runtime reachability are inferred. Indirect calls are not resolved.'}
 (out/'summary.json').write_text(json.dumps(summary,indent=2)+'\n',encoding='utf-8'); print(json.dumps(summary,indent=2))
if __name__=='__main__': main()
