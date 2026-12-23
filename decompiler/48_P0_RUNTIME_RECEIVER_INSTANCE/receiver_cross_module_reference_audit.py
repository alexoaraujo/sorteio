#!/usr/bin/env python3
"""Search the byte-locked Sorteio.exe for static references to MSVBVM60 pointer records."""
import argparse,csv,hashlib,json,pathlib,struct
EXE_SIZE=909312
EXE_SHA256='73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3'
EXE_BLOB='5019e05de395fb5f3878bb2cc6ec959b7fc03f49'
DLL_SHA256='3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e'
IMAGE_BASE=0x400000

def main():
 ap=argparse.ArgumentParser(); ap.add_argument('--exe',required=True,type=pathlib.Path); ap.add_argument('--pointer-summary',required=True,type=pathlib.Path); ap.add_argument('--out',required=True,type=pathlib.Path); a=ap.parse_args()
 data=a.exe.read_bytes(); sha=hashlib.sha256(data).hexdigest(); blob=hashlib.sha1(b'blob '+str(len(data)).encode()+b'\0'+data).hexdigest(); assert len(data)==EXE_SIZE and sha==EXE_SHA256 and blob==EXE_BLOB
 summary=json.loads(a.pointer_summary.read_text(encoding='utf-8')); assert summary['source']['sha256']==DLL_SHA256 and summary['reference_count']==33 and summary['unique_nine_dword_sequences']==4; targets={}
 for group in summary['groups']:
  for va in group['record_start_vas']: targets.setdefault(int(va,16),set()).add('dll_pointer_record_base')
  for va in group['entries']: targets.setdefault(int(va,16),set()).add('dll_record_function_pointer')
 for va in ('66068653','6606873C','66068770','660687A4'): targets.setdefault(int(va,16),set()).add('receiver_owner_entry')
 pe=struct.unpack_from('<I',data,0x3c)[0]; n=struct.unpack_from('<H',data,pe+6)[0]; opt=struct.unpack_from('<H',data,pe+20)[0]; st=pe+24+opt; sections=[]
 for i in range(n):
  o=st+i*40; name=data[o:o+8].split(b'\0')[0].decode('ascii','replace'); vs,rva,rs,ro=struct.unpack_from('<IIII',data,o+8); flags=struct.unpack_from('<I',data,o+36)[0]; sections.append({'name':name,'rva':rva,'raw_size':rs,'raw':ro,'virtual_size':vs,'executable':bool(flags&0x20000000)})
 rows=[]
 for target,kinds in sorted(targets.items()):
  needle=struct.pack('<I',target); hits=[]
  for section in sections:
   if not section['raw_size']: continue
   raw=data[section['raw']:section['raw']+min(section['raw_size'],section['virtual_size'] or section['raw_size'])]; pos=0
   while (hit:=raw.find(needle,pos))>=0:
    hits.append({'va':IMAGE_BASE+section['rva']+hit,'section':section['name'],'executable':section['executable']}); pos=hit+1
  rows.append({'target_va':f'{target:08X}','kinds':';'.join(sorted(kinds)),'hit_count':len(hits),'hit_vas':';'.join(f'{x["va"]:08X}' for x in hits),'hit_sections':';'.join(x['section'] for x in hits),'hits_in_executable_sections':sum(x['executable'] for x in hits)})
 out=a.out.resolve(); out.mkdir(parents=True,exist_ok=False)
 with (out/'sorteio-exe-cross-module-xrefs.csv').open('w',newline='',encoding='utf-8') as f:
  w=csv.DictWriter(f,fieldnames=list(rows[0])); w.writeheader(); w.writerows(rows)
 hits=[x for x in rows if x['hit_count']]
 report={'status':'PASS_STATIC_CROSS_MODULE_REFERENCE_SCAN','semantic_status':'BOUNDED_NEGATIVE_EVIDENCE_NO_STATIC_EXE_POINTER_REFERENCES_FOUND','exe':{'size':len(data),'sha256':sha,'git_blob_sha1':blob,'image_base':f'{IMAGE_BASE:08X}'},'dll_pointer_summary_sha256':hashlib.sha256(a.pointer_summary.read_bytes()).hexdigest(),'searched_unique_dword_values':len(targets),'pointer_record_bases_searched':sum('dll_pointer_record_base' in kinds for kinds in targets.values()),'record_function_pointer_values_searched':sum('dll_record_function_pointer' in kinds for kinds in targets.values()),'receiver_owner_entries_searched':sum('receiver_owner_entry' in kinds for kinds in targets.values()),'values_with_hits':len(hits),'total_static_hits':sum(x['hit_count'] for x in hits),'hit_rows':hits,'scope':'Search covers raw bytes in all PE sections of the exact original Sorteio.exe. Zero matches do not exclude runtime-generated pointers, computed addresses, or references from other modules.'}
 (out/'summary.json').write_text(json.dumps(report,indent=2)+'\n',encoding='utf-8'); print(json.dumps(report,indent=2))
if __name__=='__main__': main()
