#!/usr/bin/env python3
"""Derive indirect-call candidates from the pinned utility knowledge artifact."""
import argparse, collections, csv, hashlib, json, pathlib, re, sqlite3, zipfile
SHA='1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1'
ARCHIVE='1f7586b434fb06099adb48d95bf7296a228792b376036ec8ed877ca0f48d862a'
REG=r'e(?:ax|bx|cx|dx|si|di|bp|sp)'
MEM=re.compile(r'dword ptr \[('+REG+r')(?: \+ (0x[0-9a-f]+|\d+))?\]')
def need(ok,msg):
    if not ok: raise ValueError(msg)
def build(archive,out):
    need(hashlib.sha256(archive.read_bytes()).hexdigest()==ARCHIVE,'archive hash')
    with zipfile.ZipFile(archive) as z:
        need(sorted(z.namelist())==['alteraconfig.sqlite','summary.json'],'archive members')
        data=z.read('alteraconfig.sqlite'); prior=json.loads(z.read('summary.json'))
    need(prior['source_sha256']==SHA and prior['record_total']==3588,'source identity')
    db=sqlite3.connect(':memory:'); db.deserialize(data)
    need(db.execute('pragma integrity_check').fetchone()[0]=='ok','SQLite integrity')
    def rows(kind):
        return [json.loads(x[0]) for x in db.execute('select payload from records where binary_sha256=? and kind=? order by seq',(SHA,kind))]
    by=collections.defaultdict(set)
    for r in rows('flow'): by[int(r['source_rva'],16)].add(int(r['function_rva'],16))
    result=[]
    for r in rows('linear_edge'):
        if r['classification']!='indirect_unresolved': continue
        site=int(r['source_rva']); owners=by[site]; owner=next(iter(owners)) if len(owners)==1 else None
        m=MEM.fullmatch(r['operand']); reg=re.fullmatch(REG,r['operand'])
        result.append(dict(binary_sha256=SHA,source_rva=f'{site:08X}',owner_rva=f'{owner:08X}' if owner is not None else '',kind=r['kind'],operand=r['operand'],bytes=r['bytes'],objdump_agreement=int(r['objdump_same_boundary']),shape='memory_slot_candidate' if m else 'register' if reg else 'other',register=m[1] if m else r['operand'] if reg else '',slot_offset=int(m[2] or '0',0) if m else '',receiver_status='unresolved'))
    owned=[r for r in result if r['owner_rva'] and r['objdump_agreement']]; calls=[r for r in owned if r['kind']=='call']
    counts=collections.Counter(r['shape'] for r in calls); slots=collections.Counter(r['slot_offset'] for r in calls if r['shape']=='memory_slot_candidate')
    summary=dict(source_sha256=SHA,source_artifact=16800562688,source_archive_sha256=ARCHIVE,indirect_edges=len(result),indirect_calls=sum(r['kind']=='call' for r in result),indirect_jumps=sum(r['kind']=='jump' for r in result),owned_agreement_edges=len(owned),owned_agreement_calls=len(calls),unowned_or_unmatched_edges=len(result)-len(owned),owned_call_shapes=dict(counts),slot_counts={f'{k:X}':v for k,v in sorted(slots.items())},confirmed_receivers=0,semantic_equivalence=False)
    need((len(result),len(owned),len(calls),counts['memory_slot_candidate'],counts['register'])==(297,198,192,110,82),'candidate count regression')
    out.mkdir(parents=True,exist_ok=False)
    with (out/'indirect_candidates.csv').open('w',encoding='utf-8',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(result[0]));w.writeheader();w.writerows(result)
    (out/'summary.json').write_text(json.dumps(summary,indent=2,sort_keys=True)+'\n',encoding='utf-8')
    print(json.dumps(summary,sort_keys=True))
if __name__=='__main__':
    p=argparse.ArgumentParser();p.add_argument('--archive',required=True,type=pathlib.Path);p.add_argument('--out',required=True,type=pathlib.Path);a=p.parse_args();build(a.archive,a.out)
