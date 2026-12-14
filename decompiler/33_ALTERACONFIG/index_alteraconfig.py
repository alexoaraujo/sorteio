#!/usr/bin/env python3
"""Read-only index of pinned AlteraConfig artifacts; no pseudocode text is published."""
import argparse, csv, hashlib, io, json, pathlib, sqlite3, zipfile

IDS = {'contracts':16799040482,'disassembly':16797424078,'decompilation':16796404688,'custody':16797354357,'runtime':16798509711}
HASHES = {'contracts':'ff98470da0dbece88c9f25a0c2d32055fdf01ffa54bc79b6f6d44d13c45113c2','disassembly':'3bc84f0b6513352adedffb1b9d722694b16acf09b7a9e29eb45fe0359b92dd2b','decompilation':'b5e028e61b748ca454b4f379e291bc78490a00abcce279d573bdcbafd8b87316','custody':'97f4ce6aa878c4446c6f485694cf1c947e7e7af6c5059f990c26df0a7e972ffc','runtime':'cbaf28fc76cc2102eb725d0cc113bb1e38ebca1d9900ba3ed6390ea63df65c54'}
COMMIT='e859c1a26e7e2466d6ceca9af21fb94707e9fc20'
SHA='1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1'
RUNTIME='3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e'

def need(ok,msg):
    if not ok: raise ValueError(msg)
def digest(b): return hashlib.sha256(b).hexdigest()
def unpack(folder):
    out={}
    for phase,aid in IDS.items():
        raw=(folder/f'github-actions-artifact-{aid}.zip').read_bytes()
        need(digest(raw)==HASHES[phase],f'{phase}: archive hash')
        with zipfile.ZipFile(io.BytesIO(raw)) as z:
            need(len(z.namelist())==len(set(z.namelist())),f'{phase}: duplicate member')
            files={n:z.read(n) for n in z.namelist()}
        if phase!='custody':
            m=json.loads(files['checkpoint.json']); expected=RUNTIME if phase=='runtime' else SHA
            need(m['commit']==COMMIT and m['source_sha256']==expected and m['status']=='complete' and m['phase']==('contracts' if phase=='runtime' else phase),f'{phase}: identity')
            need(m['target']==('decompiler/sorteio_original/MSVBVM60.DLL' if phase=='runtime' else 'decompiler/utilitários/AlteraConfig.exe'),f'{phase}: target')
            need(set(files)==set(m['files'])|{'checkpoint.json'},f'{phase}: manifest set')
            for n,v in m['files'].items(): need(len(files[n])==v['size'] and digest(files[n])==v['sha256'],f'{phase}: {n}')
        out[phase]=files
    c=json.loads(out['custody']['report.json']); need(c['commit']==COMMIT and c['verified']==c['expected']==3,'custody identity')
    need({r['phase'] for r in c['records']}=={'contracts','disassembly','decompilation'},'custody phases')
    for r in c['records']: need(r['status']=='PASS' and r['source_sha256']==SHA and r['checkpoint_sha256']==digest(out[r['phase']]['checkpoint.json']),'custody record')
    return out

def rows(b,sep=','): return list(csv.DictReader(io.StringIO(b.decode('utf-8')),delimiter=sep))
def build(folder,out):
    a=unpack(folder); d=a['disassembly']; g=a['decompilation']; c=json.loads(a['contracts']['contracts.json']); rt=json.loads(a['runtime']['contracts.json'])
    functions=rows(g['ghidra_functions.tsv'],'\t'); flows=rows(g['ghidra_flows.tsv'],'\t'); edges=rows(d['edges.csv']); imports=rows(d['imports.csv']); focus=rows(g['ghidra_focus.tsv'],'\t'); pseudo=rows(g['ghidra_decompilation.tsv'],'\t')
    need(all(r['binary_sha256']==SHA for r in edges+imports),'row binary identity')
    need(all(0<=int(r['source_rva'])<0x11000 for r in edges),'edge source outside image')
    owners={int(r['entry_rva'],16) for r in functions}; need(len(owners)==len(functions),'duplicate function'); need(all(int(r['function_rva'],16) in owners for r in flows),'orphan flow')
    need(all(not r['owner_rva'] or int(r['owner_rva'],16) in owners for r in focus),'orphan focus')
    need(all(int(r['entry_rva'],16) in owners for r in pseudo),'orphan pseudocode')
    exports={r['ordinal']:r for r in rt['exports']}; wanted={100:'ThunRTMain',689:'rtcGetSetting',690:'rtcSaveSetting'}
    need(all(exports[n]['name']==v and not exports[n]['forwarder'] for n,v in wanted.items()),'runtime export mismatch')
    out.mkdir(parents=True,exist_ok=False)
    with sqlite3.connect(out/'alteraconfig.sqlite') as db:
        db.executescript('''CREATE TABLE evidence(kind TEXT, artifact_id INTEGER, archive_sha256 TEXT, PRIMARY KEY(kind));
CREATE TABLE records(binary_sha256 TEXT, kind TEXT, seq INTEGER, rva INTEGER, payload TEXT, PRIMARY KEY(binary_sha256,kind,seq));
CREATE INDEX records_rva ON records(binary_sha256,rva);
CREATE TABLE resolved_calls(binary_sha256 TEXT, source_rva INTEGER, owner_rva INTEGER, ordinal INTEGER, runtime_sha256 TEXT, export_rva INTEGER, symbol TEXT, PRIMARY KEY(binary_sha256,source_rva));''')
        db.executemany('INSERT INTO evidence VALUES(?,?,?)',[(k,v,HASHES[k]) for k,v in IDS.items()])
        pack=lambda x: json.dumps(x,sort_keys=True,ensure_ascii=False)
        groups=[('function',functions,'entry_rva',16),('flow',flows,'source_rva',16),('linear_edge',edges,'source_rva',10),('import',imports,'iat_rva',10),('focus',focus,'pointer_rva',16),('resource',c['resources'],'rva',10)]
        for kind,rr,key,base in groups:
            db.executemany('INSERT INTO records VALUES(?,?,?,?,?)',[(SHA,kind,i,int(str(r[key]),base),pack(r)) for i,r in enumerate(rr,1)])
        for i,r in enumerate(pseudo,1):
            n='pseudocode/'+r['entry_rva']+'.c'; record={**r,'path':n,'sha256':digest(g[n])}
            db.execute('INSERT INTO records VALUES(?,?,?,?,?)',(SHA,'pseudocode_metadata',i,int(r['entry_rva'],16),pack(record)))
        for n in wanted:
            db.execute('INSERT INTO records VALUES(?,?,?,?,?)',(RUNTIME,'runtime_export',n,exports[n]['rva'],pack(exports[n])))
        by={}
        for r in flows: by.setdefault(int(r['source_rva'],16),set()).add(int(r['function_rva'],16))
        calls=[]
        for r in edges:
            for n in (689,690):
                site=int(r['source_rva']); o=by.get(site,set())
                if r['kind']=='call' and r['import_symbol']==f'MSVBVM60.DLL!#{n}' and r['objdump_same_boundary']=='1' and len(o)==1:
                    calls.append((SHA,site,next(iter(o)),n,RUNTIME,exports[n]['rva'],wanted[n]))
        need(sum(x[3]==689 for x in calls)==11 and sum(x[3]==690 for x in calls)==18,'setting call counts')
        db.executemany('INSERT INTO resolved_calls VALUES(?,?,?,?,?,?,?)',calls)
        need(db.execute('PRAGMA integrity_check').fetchone()[0]=='ok','SQLite integrity')
        counts=dict(db.execute('SELECT kind,count(*) FROM records GROUP BY kind'))
    summary={'source_sha256':SHA,'runtime_sha256':RUNTIME,'artifact_commit':COMMIT,'archives_verified':len(a),'records':counts,'record_total':sum(counts.values()),'setting_calls':len(calls),'get_setting_calls':11,'save_setting_calls':18,'linear_edge_sites_with_ghidra_flow':sum(int(r['source_rva']) in by for r in edges),'focus_unresolved':sum(not r['owner_rva'] for r in focus),'sqlite_integrity':'ok','semantic_equivalence':False}
    (out/'summary.json').write_text(json.dumps(summary,indent=2,sort_keys=True)+'\n',encoding='utf-8')
    print(json.dumps(summary,sort_keys=True))
if __name__=='__main__':
    p=argparse.ArgumentParser(description=__doc__); p.add_argument('--archives',required=True,type=pathlib.Path);p.add_argument('--out',required=True,type=pathlib.Path);a=p.parse_args();build(a.archives,a.out)
