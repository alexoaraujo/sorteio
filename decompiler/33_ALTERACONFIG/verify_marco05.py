#!/usr/bin/env python3
"""Verify focused contract evidence against pinned archives and original bytes."""
import argparse,csv,hashlib,io,json,pathlib,struct,uuid,zipfile
def need(ok,msg):
    if not ok: raise ValueError(msg)
def sha(b): return hashlib.sha256(b).hexdigest()
def build(folder,binary,out):
    e=json.loads(pathlib.Path(__file__).with_name('MARCO05_EVIDENCE.json').read_text(encoding='utf-8'))
    hashes={16802460141:'e50f4f7a9c5eb3587cd5a9061e7a73cace555335d18ae86b6408db03223c6306',16797424078:'3bc84f0b6513352adedffb1b9d722694b16acf09b7a9e29eb45fe0359b92dd2b'}
    z={}
    for aid,h in hashes.items():
        raw=(folder/f'github-actions-artifact-{aid}.zip').read_bytes();need(sha(raw)==h,'archive hash')
        with zipfile.ZipFile(io.BytesIO(raw)) as f: z[aid]={n:f.read(n) for n in f.namelist()}
    image=binary.read_bytes();need(sha(image)==e['source_sha256'],'binary hash')
    p=struct.unpack_from('<I',image,0x3c)[0];s=p+24+struct.unpack_from('<H',image,p+20)[0]
    need(image[s:s+8].rstrip(b'\0')==b'.text' and struct.unpack_from('<I',image,s+12)[0]==struct.unpack_from('<I',image,s+20)[0]==0x1000,'raw/RVA mapping')
    a=[l.split('\t') for l in z[16797424078]['capstone.asm'].decode().splitlines()];idx={int(l[0],16)-0x400000:i for i,l in enumerate(a)}
    def addr(l): return int(l[0],16)-0x400000
    def check(l): need(image[addr(l):addr(l)+len(bytes.fromhex(l[1]))]==bytes.fromhex(l[1]),'original instruction')
    def push(l,r): return l[2:]==['push',f'0x{0x400000+r:x}']
    def call(l,r): return l[2:]==['call',f'dword ptr [0x{0x400000+r:x}]']
    graph={int(r['source_rva'],16):r for r in csv.DictReader(io.StringIO(z[16802460141]['indirect_candidates.csv'].decode()))}
    n=0
    for g in e['guid_groups']:
        r=int(g['rva'],16);need(str(uuid.UUID(bytes_le=image[r:r+16]))==g['guid'],'GUID original')
        for slot,sites in g['slots'].items():
            for site in sites:
                v=int(site,16);k=idx[v];row=graph[v]
                need(row['kind']=='call' and row['owner_rva'] and row['objdump_agreement']=='1' and int(row['slot_offset'])==int(slot,16),'graph site')
                need(a[k][1]==row['bytes'],'graph bytes');check(a[k])
                w=a[k+1:k+23];gpush=[l for l in w if push(l,r)];hc=[l for l in w if call(l,0x1058)]
                need(len(gpush)==len(hc)==1 and addr(gpush[0])<addr(hc[0]),'HRESULT context');check(gpush[0]);check(hc[0]);n+=1
    settings=0
    for g in e['setting_groups']:
        section=int(g['section_rva'],16)
        for method,iat in [('save',0x1004),('get',0x1188)]:
            for i,site in enumerate(g[method]):
                key=int(g['key_rvas'][i%len(g['keys'])],16);k=idx[int(site,16)];need(call(a[k],iat),'setting import');check(a[k])
                w=a[k-9:k];ks=[l for l in w if push(l,key)];ss=[l for l in w if push(l,section)]
                need(bool(ks) and bool(ss) and addr(ks[-1])<addr(ss[-1]),'section/key push');check(ks[-1]);check(ss[-1]);settings+=1
    for ev in e['events']:
        k=idx[int(ev['guard_call_rva'],16)];l=a[k];need(l[2:]==['call','0x40b5d0'],'guard call');check(l)
        k=idx[int(ev['copy_rva'],16)];need(call(a[k],0x1164),'event StrCopy');check(a[k])
    need((n,settings)==(35,29),'counts');out.mkdir(parents=True,exist_ok=False)
    summary={'original_sha256':sha(image),'archives_verified':2,'priority_calls':n,'setting_calls':settings,'event_guard_calls':3,'original_bytes_checked':True,'interface_identity_complete':0,'semantic_equivalence':False}
    (out/'summary.json').write_text(json.dumps(summary,indent=2,sort_keys=True)+'\n',encoding='utf-8');print(json.dumps(summary))
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--archives',type=pathlib.Path,required=True);p.add_argument('--binary',type=pathlib.Path,required=True);p.add_argument('--out',type=pathlib.Path,required=True);a=p.parse_args();build(a.archives,a.binary,a.out)
