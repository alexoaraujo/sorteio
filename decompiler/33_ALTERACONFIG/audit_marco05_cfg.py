"""Read-only bounded CFG review, with explicit candidate cleanup continuations."""
import hashlib, io, json, pathlib, re, sys, zipfile
RANGES=[(0x71f0,0x8430),(0x8430,0x8ba0),(0x8ba0,0xa5b0),(0xa5b0,0xab30),(0xab30,0xae30),(0xae30,0xb130),(0xb130,0xb5d0),(0xb5d0,0xc150),(0xd200,0xd330)]
SITES=[0x88f2,0xabab,0xaeab,0xd299,0xb58e,0x81ca,0x8928,0xa34a,0xa8a4]
BASE=0x400000
p=pathlib.Path(sys.argv[1]); raw=p.read_bytes()
if hashlib.sha256(raw).hexdigest()!='3bc84f0b6513352adedffb1b9d722694b16acf09b7a9e29eb45fe0359b92dd2b': raise ValueError('archive hash')
with zipfile.ZipFile(io.BytesIO(raw)) as z:
    a={int(l.split('\t')[0],16)-BASE:l.split('\t')[1:] for l in z.read('capstone.asm').decode().splitlines()}
    obj={int(m[1],16)-BASE:bytes.fromhex(m[2]) for l in z.read('objdump.asm').decode().splitlines() if (m:=re.match(r'\s*([0-9a-fA-F]+):\s*((?:[0-9a-fA-F]{2}\s+)+)',l))}
def target(op): return int(op,16)-BASE if re.fullmatch(r'0x[0-9a-f]+',op) else None
def same(x): return x in a and obj.get(x)==bytes.fromhex(a[x][0])
def walk(lo,hi,continuations):
    q=[lo]; seen=set(); stops=set(); exits=set(); rets=set(); indirect=set()
    while q:
        x=q.pop()
        if x in seen:continue
        if x not in a or not lo<=x<hi:stops.add(x);continue
        seen.add(x);b,m,op=a[x];fall=x+len(bytes.fromhex(b));t=target(op)
        if m.startswith('ret'):rets.add(x);continue
        if m in ('int3','int','ud2','hlt','.byte'):stops.add(x);continue
        if m.startswith(('j','loop')):
            if t is None:indirect.add(x)
            elif lo<=t<hi:q.append(t)
            else:exits.add(t)
            if m!='jmp':q.append(fall)
            if x in continuations:q.append(continuations[x])
        else:q.append(fall)
    return dict(reached=len(seen),same_objdump=sum(same(x) for x in seen),stops=sorted(stops),external_branches=sorted(exits),returns=sorted(rets),indirect_jumps=sorted(indirect),selected_sites={f'{v:04X}':v in seen for v in SITES if lo<=v<hi})
result=[]
for lo,hi in RANGES:
    candidates=[]
    for x in sorted(a):
        if not lo<=x<hi:continue
        b,m,op=a[x];y=x+len(bytes.fromhex(b));c=target(op)
        if m=='push' and c is not None and lo<=c<hi and y in a and a[y][1]=='jmp':
            t=target(a[y][2])
            if t is not None and lo<=t<hi and all(same(v) for v in (x,y,c,t)):
                candidates.append(dict(push=x,jump=y,cleanup=t,continuation=c))
    result.append(dict(entry=lo,end=hi,cleanup_candidates=candidates,baseline=walk(lo,hi,{}),expanded_candidate=walk(lo,hi,{p['jump']:p['continuation'] for p in candidates})))
print(json.dumps(dict(scope='bounded linear candidate CFG; calls fall through; no SEH/noreturn or stack proof',functions=result),indent=2))
