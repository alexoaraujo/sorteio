#!/usr/bin/env python3
"""Inventory repeated executable-pointer records around 660687A4; no vtable/class claim."""
import argparse,csv,hashlib,json,pathlib,struct,collections
import pefile
SOURCE_SIZE=1386496
SOURCE_SHA256='3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e'
SOURCE_BLOB='794c35890febf980e4d86402a72bb58d83139110'
TARGET=0x660687A4
COMMON=(0x6606873C,0x66068770,0x660687A4)
def main():
 ap=argparse.ArgumentParser(); ap.add_argument('--input',required=True,type=pathlib.Path); ap.add_argument('--out',required=True,type=pathlib.Path); a=ap.parse_args(); data=a.input.read_bytes()
 sha=hashlib.sha256(data).hexdigest(); blob=hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest(); assert len(data)==SOURCE_SIZE and sha==SOURCE_SHA256 and blob==SOURCE_BLOB
 pe_image=pefile.PE(str(a.input)); assert pe_image.OPTIONAL_HEADER.ImageBase==0x66000000
 highlow_relocations={pe_image.OPTIONAL_HEADER.ImageBase+entry.rva for block in getattr(pe_image,'DIRECTORY_ENTRY_BASERELOC',[]) for entry in block.entries if entry.type==pefile.RELOCATION_TYPE['IMAGE_REL_BASED_HIGHLOW']}
 pe=struct.unpack_from('<I',data,0x3c)[0]; n=struct.unpack_from('<H',data,pe+6)[0]; opt=struct.unpack_from('<H',data,pe+20)[0]; base=0x66000000; st=pe+24+opt; sections=[]
 for i in range(n):
  o=st+i*40; name=data[o:o+8].split(b'\0')[0].decode('ascii','replace'); vs,rva,rs,ro=struct.unpack_from('<IIII',data,o+8); flags=struct.unpack_from('<I',data,o+36)[0]; sections.append({'name':name,'rva':rva,'raw_size':rs,'raw':ro,'virtual_size':vs,'executable':bool(flags&0x20000000)})
 def raw_for_va(va,size=4):
  rva=va-base
  for s in sections:
   span=min(s['raw_size'],s['virtual_size'] or s['raw_size'])
   if s['rva']<=rva and rva+size<=s['rva']+span: return s['raw']+rva-s['rva']
  return None
 def executable_va(va): return any(s['executable'] and s['rva']<=va-base<s['rva']+min(s['raw_size'],s['virtual_size'] or s['raw_size']) for s in sections)
 refs=[]; needle=struct.pack('<I',TARGET)
 for s in sections:
  if not s['raw_size']: continue
  raw=data[s['raw']:s['raw']+min(s['raw_size'],s['virtual_size'] or s['raw_size'])]; pos=0
  while (hit:=raw.find(needle,pos))>=0: refs.append(base+s['rva']+hit); pos=hit+1
 refs=sorted(set(refs)); groups=collections.defaultdict(list); records=[]
 direct_targets=(0x66068653,0x6606873C,0x66068770,0x660687A4); direct_e8={}
 for target in direct_targets:
  hits=[]; needle_call=struct.pack('<I',target)
  for section in sections:
   if not section['executable'] or not section['raw_size']: continue
   raw=data[section['raw']:section['raw']+min(section['raw_size'],section['virtual_size'] or section['raw_size'])]
   for pos in range(max(0,len(raw)-4)):
    if raw[pos]==0xE8 and (base+section['rva']+pos+5+struct.unpack_from('<i',raw,pos+1)[0])&0xFFFFFFFF==target: hits.append(base+section['rva']+pos)
  direct_e8[f'{target:08X}']=len(set(hits))
 for ref in refs:
  start=ref-16; off=raw_for_va(start,36); assert off is not None
  vals=tuple(struct.unpack_from('<I',data,off+i*4)[0] for i in range(9)); assert vals[2:5]==COMMON
  assert all(executable_va(v) for v in vals),f'non-executable pointer in sequence {ref:08X}'
  reloc_flags=tuple(start+i*4 in highlow_relocations for i in range(9)); assert all(reloc_flags),f'missing HIGHLOW relocation in pointer record {start:08X}: {reloc_flags}'
  groups[vals].append(ref); records.append((ref,start,vals,reloc_flags))
 base_refs={}
 for vals,locs in groups.items():
  needle=struct.pack('<I',locs[0]-16); sites=[]
  for s in sections:
   if not s['raw_size']: continue
   raw=data[s['raw']:s['raw']+min(s['raw_size'],s['virtual_size'] or s['raw_size'])]; pos=0
   while (hit:=raw.find(needle,pos))>=0: sites.append(base+s['rva']+hit); pos=hit+1
  base_refs[locs[0]-16]=sorted(set(sites))
 assert len(refs)==33 and len(groups)==4 and sorted(map(len,groups.values()))==[1,2,2,28]
 assert all(count==0 for count in direct_e8.values())
 assert all(not sites for sites in base_refs.values())
 out=a.out.resolve(); out.mkdir(parents=True,exist_ok=False); rows=[]
 group_ids={vals:f'G{i:02d}' for i,vals in enumerate(sorted(groups),1)}
 for ref,start,vals,reloc_flags in records:
  row={'reference_va':f'{ref:08X}','record_start_va':f'{start:08X}','group':group_ids[vals]}
  row.update({f'slot_{i}':f'{v:08X}' for i,v in enumerate(vals)}); row.update({f'slot_{i}_highlow_relocated':int(flag) for i,flag in enumerate(reloc_flags)}); rows.append(row)
 with (out/'receiver-pointer-records.csv').open('w',newline='',encoding='utf-8') as f:
  w=csv.DictWriter(f,fieldnames=list(rows[0])); w.writeheader(); w.writerows(rows)
 summary={'status':'PASS_RECEIVER_POINTER_RECORD_GROUPING','semantic_status':'STRUCTURAL_POINTER_TABLES_CLASS_IDENTITY_UNRESOLVED','source':{'size':len(data),'sha256':sha,'git_blob_sha1':blob},'target':'660687A4','reference_count':len(refs),'unique_nine_dword_sequences':len(groups),'group_counts':{group_ids[v]:len(locs) for v,locs in groups.items()},'common_slots_2_to_4':[f'{x:08X}' for x in COMMON],'all_nine_entries_executable':True,'highlow_relocation_type':'IMAGE_REL_BASED_HIGHLOW','records_with_all_nine_highlow_relocations':len(records),'relocated_pointer_slots_total':sum(sum(flags) for _,_,_,flags in records),'exact_absolute_references_to_record_bases_all_pe_sections':0,'raw_direct_e8_callsite_counts_to_owner_entries':direct_e8,'groups':[{'group':group_ids[v],'count':len(locs),'record_start_vas':[f'{x-16:08X}' for x in locs],'entries':[f'{x:08X}' for x in v]} for v,locs in sorted(groups.items(),key=lambda item:group_ids[item[0]])],'scope':'Exact DWORD pointer records only; all nine slots per record must have HIGHLOW relocations; base-reference scan covers all PE raw sections; no class, COM vtable, interface identity, or runtime receiver equivalence inferred.'}
 (out/'summary.json').write_text(json.dumps(summary,indent=2)+'\n',encoding='utf-8'); print(json.dumps(summary,indent=2))
if __name__=='__main__': main()
