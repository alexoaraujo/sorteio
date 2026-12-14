#!/usr/bin/env python3
"""Static registry/ADO and normal-return cleanup proof, without executing legacy code."""
import argparse,csv,hashlib,io,json,pathlib,re,struct,zipfile
PINS={16797424078:'3bc84f0b6513352adedffb1b9d722694b16acf09b7a9e29eb45fe0359b92dd2b',16797358864:'c0925ea8c61fbb1a0ea6f17cb7a9f55a143b4ee1cfa92346509cc158735d756e',16798995959:'6e75e889ddccc473d3ec1c2adbee651bdc693893a02e76d9aa9154785c476c8e',16798509711:'cbaf28fc76cc2102eb725d0cc113bb1e38ebca1d9900ba3ed6390ea63df65c54'}
CALLBACKS=[0x4083a9,0x4083ef,0x408b13,0x40a529,0x40a57d,0x40aa8c,0x40aae8,0x40adc0,0x40b0c0,0x40cd7f,0x40cdfd]
ABI={'__vbaFreeStrList':(0x660e60f3,0),'__vbaFreeObjList':(0x660d9a68,0),'__vbaFreeVarList':(0x661072cc,0),'__vbaFreeVar':(0x660fea63,0),'__vbaFreeStr':(0x660e60c4,0),'__vbaRecDestructAnsi':(0x660dad9b,8),'__vbaRecDestruct':(0x660dacd2,8),'__vbaAryDestruct':(0x660db708,8)}
def sha(b):return hashlib.sha256(b).hexdigest()
def need(ok,msg):
    if not ok:raise ValueError(msg)
def load(folder,id):
    b=(folder/f'github-actions-artifact-{id}.zip').read_bytes();need(sha(b)==PINS[id],'archive hash')
    with zipfile.ZipFile(io.BytesIO(b)) as z:
        need(len(set(z.namelist()))==len(z.namelist()),'duplicate members');f={n:z.read(n) for n in z.namelist()}
    m=json.loads(f['checkpoint.json']);need(set(f)==set(m['files'])|{'checkpoint.json'},'manifest set')
    for n,v in m['files'].items():need(sha(f[n])==v['sha256'] and len(f[n])==v['size'],'manifest payload')
    return f,m['source_sha256']
def pe(path,expected,base):
    b=path.read_bytes();need(sha(b)==expected,'PE hash');p=struct.unpack_from('<I',b,60)[0];o=p+24
    need(b[p:p+4]==b'PE\0\0' and struct.unpack_from('<I',b,o+28)[0]==base,'PE identity')
    s=o+struct.unpack_from('<H',b,p+20)[0];sections=[struct.unpack_from('<IIII',b,s+i*40+8) for i in range(struct.unpack_from('<H',b,p+6)[0])]
    def read(va,n):
        r=va-base
        for _,v,size,raw in sections:
            if v<=r and r+n<=v+size:return b[raw+r-v:raw+r-v+n]
        raise ValueError('unmapped VA')
    return read
class ASM:
    def __init__(self,f,base,original=None):
        self.a={int(l.split('\t')[0],16):l.split('\t')[1:] for l in f['capstone.asm'].decode().splitlines()}
        self.o={int(m[1],16):bytes.fromhex(m[2]) for l in f['objdump.asm'].decode().splitlines() if (m:=re.match(r'\s*([0-9a-fA-F]+):\s*((?:[0-9a-fA-F]{2}\s+)+)',l))}
        self.im={int(x['iat_rva'])+base:x['symbol'].split('!')[-1] for x in csv.DictReader(io.StringIO(f['imports.csv'].decode()))};self.original=original
    def check(self,p,expected=None):
        raw=bytes.fromhex(self.a[p][0]);need(self.o.get(p)==raw,f'objdump {p:x}')
        if self.original:need(self.original(p,len(raw))==raw,'original bytes')
        if expected:need(raw.hex()==expected,f'expected {p:x}')
        return raw
    def bstr(self,va,text):
        b=text.encode('utf-16le');expected=struct.pack('<I',len(b))+b
        if self.original:need(self.original(va-4,len(expected))==expected,'original BSTR')
        else:
            mem={p+i:v for p,raw in self.o.items() if va-20<=p<=va+len(b) for i,v in enumerate(raw)}
            if not all(p in mem for p in range(va-4,va+len(b))):
                # objdump suppresses runs of zero bytes; use Capstone byte stream for empty BSTR only.
                need(not b,'missing literal bytes')
                mem={p+i:v for p,(raw,_,_) in self.a.items() if va-20<=p<=va for i,v in enumerate(bytes.fromhex(raw))}
            need(bytes(mem[p] for p in range(va-4,va+len(b)))==expected,'BSTR')
def main(folder,out,repo=None):
    ids=[16797424078,16797358864,16798995959,16798509711];loaded=[load(folder,i) for i in ids];paths=['decompiler/utilitários/AlteraConfig.exe','decompiler/sorteio_original/Sorteio.exe','decompiler/sorteio_original/MSVBVM60.DLL'];bases=[0x400000,0x400000,0x66000000]
    u,s,r=[ASM(f,b,pe(repo/path,h,b) if repo else None) for (f,h),b,path in zip(loaded,bases,paths)];ex={x['ordinal']:x['name'] for x in json.loads(loaded[3][0]['contracts.json'])['exports']};need(ex[681]=='rtcImmediateIf','IIf export')
    for x,va,txt in [(u,0x4040d4,'LOTO'),(u,0x4040e4,'LOTOMANIA'),(s,0x41bc08,'LOTO'),(s,0x418f58,'')]:x.bstr(va,txt)
    for p,v in [(0x485e49,'c7854cffffffc4c04d00'),(0x485e6e,'c7853cffffff588f4100'),(0x485e8d,'ff1598114000'),(0x485eac,'7417'),(0x485eb5,'ba08bc4100'),(0x485eba,'b9c4c04d00'),(0x485ebf,'ff15b8124000'),(0x4acd65,'8b15acc04d00'),(0x4acd7b,'ff5124'),(0x4acdc3,'6aff'),(0x4acdc5,'68588f4100'),(0x4acdca,'68588f4100'),(0x4acdcf,'68588f4100'),(0x4acde3,'ff5050'),(0x4ace41,'ff9088000000'),(0x4ace88,'83bd44ffffff00'),(0x4ace8f,'0f85b3000000')]:s.check(p,v)
    need(s.im[0x401198]=='__vbaVarTstEq' and s.im[0x4012b8]=='__vbaStrCopy','namespace imports')
    for p,v in [(0x4072df,'c78560ffffffe4404000'),(0x407302,'c78570ffffffd4404000'),(0x40734d,'ff156c114000'),(0x407362,'ff15ac114000'),(0x408c78,'c78538ffffffe4404000'),(0x408c9b,'c78548ffffffd4404000'),(0x408ce9,'ff156c114000'),(0x408cfe,'ff15ac114000'),(0x408db2,'c78558ffffff90454000'),(0x408e03,'ff1588114000')]:u.check(p,v)
    u.bstr(0x404590,'dbBINGO');need(u.im[0x40116c]=='#681','IIf IAT')
    for p,v in [(0x660dcfac,'ff750c'),(0x660dcfbc,'7421'),(0x660dcfbe,'ff7510'),(0x660dcfdf,'ff7514'),(0x660dcff3,'c21000')]:r.check(p,v)
    settings=[]
    for first,last,frame,iat in [(0x407362,0x4080dd,'0x24',0x401004),(0x408cfe,0x40a220,'0x2c',0x401188)]:
        ordered=sorted(p for p in u.a if first<=p<last)
        for i,p in enumerate(ordered):
            if u.a[p][1:]==['call',f'dword ptr [{hex(iat)}]'] and i>=2:
                prev=ordered[i-2];op=u.a[prev][2]
                if re.fullmatch(r'(eax|ecx|edx), dword ptr \[ebp - '+frame+r'\]',op):
                    for q in ordered[i-2:i+1]:u.check(q)
                    settings.append(p)
    need(len(settings)==20,'application sites')
    for name,(p,n) in ABI.items():r.check(p,'c3' if n==0 else 'c20800')
    callbacks=[]
    for start in CALLBACKS:
        q=[(start,0,None)];seen=set();ins={};calls={};rets=set()
        while q:
            p,depth,esi=q.pop();state=(p,depth,esi)
            if state in seen:continue
            need(start<=p<start+0x200 and len(seen)<500,'callback bounds');seen.add(state)
            raw=u.check(p);ins[p]=raw;_,m,op=u.a[p];fall=p+len(raw)
            if m=='push':depth+=4
            elif m=='add' and op.startswith('esp, '):depth-=int(op.split(', ')[1],0)
            elif m=='mov' and op.startswith('esi, dword ptr [0x'):
                esi=u.im[int(op.split('[')[1][:-1],16)]
            elif m=='call':
                sym=esi if op=='esi' else u.im[int(op.split('[')[1][:-1],16)]
                need(sym in ABI,'unknown callback ABI');depth-=ABI[sym][1];calls[p]=sym
            elif m=='ret':need(not op and depth==0,'callback stack');rets.add(p);continue
            elif m=='je':q.append((int(op,16),depth,esi))
            else:need(m in ('lea','mov','and','test') and not op.startswith('esp,'),'unexpected callback instruction '+hex(p))
            need(depth>=0,'negative stack depth');q.append((fall,depth,esi))
        need(len(rets)==1,'callback returns');end=max(ins)+len(ins[max(ins)]);buf=b''.join(ins[p] for p in sorted(ins));need(len(buf)==end-start,'callback region coverage')
        callbacks.append({'entry_va':f'{start:08X}','end_va':f'{end:08X}','instructions':len(ins),'bytes':len(buf),'sha256':sha(buf),'normal_return_stack_delta':0,'calls':[calls[p] for p in sorted(calls)]})
    need(sum(x['instructions'] for x in callbacks)==259,'callback count')
    code=[(p,v) for p,v in u.a.items() if 0x4071e0<=p<0x40d7a0]
    hits=[p for p,v in code if v[1]=='call' and ('+ 0x710]' in v[2] or v[2] in ('0x40b130','0x403c86','0x403c8e'))]
    need(not hits,'producer direct/slot calls')
    result={'archive_hashes_verified':len(ids),'original_bytes_verified':bool(repo),'registry_application_sites':len(settings),'utility_namespaces':['LOTO','LOTOMANIA'],'sorteio_empty_namespace_default':'LOTO','ado_open_arguments':['','','',-1],'database_default':'dbBINGO','callback_count':len(callbacks),'callback_instructions':sum(x['instructions'] for x in callbacks),'callback_bytes':sum(x['bytes'] for x in callbacks),'normal_stack_balance':True,'producer_explicit_calls':len(hits),'confirmed_matrix_consumers':0,'live_sql_verified':False,'semantic_equivalence':False,'callbacks':callbacks}
    out.write_text(json.dumps(result,indent=2,sort_keys=True)+'\n');print(json.dumps({k:v for k,v in result.items() if k!='callbacks'},indent=2))
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--archives',type=pathlib.Path,required=True);p.add_argument('--out',type=pathlib.Path,required=True);p.add_argument('--repo',type=pathlib.Path);a=p.parse_args();main(a.archives,a.out,a.repo)
