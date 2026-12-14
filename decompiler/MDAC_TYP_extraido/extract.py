#!/usr/bin/env python3
"""Extract the original installer without executing its PE code."""
import hashlib, json, pathlib, struct, subprocess, tempfile, shutil
root=pathlib.Path(__file__).resolve().parents[2]
source=root/"decompiler/sorteio_original/MDAC_TYP.EXE"
dest=pathlib.Path(__file__).resolve().parent
data=source.read_bytes()
assert hashlib.sha1(b"blob "+str(len(data)).encode()+b"\0"+data).hexdigest()=="6947edcea1fb1775f866c9a7f75d5cc11fcb824e", "Unexpected source blob"
offset=67232
assert data[offset:offset+4]==b"MSCF"
size=struct.unpack_from("<I",data,offset+8)[0]
assert size==7779533
def extract(cab, out):
    out.mkdir(parents=True)
    subprocess.run(["cabextract","-d",str(out),str(cab)],check=True)
with tempfile.TemporaryDirectory() as tmp:
    work=pathlib.Path(tmp)
    outer=work/"MDAC_TYP.cab"
    outer.write_bytes(data[offset:offset+size])
    extract(outer,work/"externo")
    queue=list(sorted((work/"externo").rglob("*")))
    seen=set()
    while queue:
        cab=queue.pop(0)
        if not cab.is_file() or cab.suffix.lower()!=".cab": continue
        rel=cab.relative_to(work)
        if rel in seen: continue
        seen.add(rel)
        out=work/"internos"/rel.with_suffix("")
        extract(cab,out)
        queue.extend(sorted(out.rglob("*")))
    assert len(seen)>=5
    files=[{"path":p.relative_to(work).as_posix(),"size":p.stat().st_size,"sha256":hashlib.sha256(p.read_bytes()).hexdigest()} for p in sorted(work.rglob("*")) if p.is_file()]
    (work/"manifest.json").write_text(json.dumps({"source":str(source.relative_to(root)),"source_sha256":hashlib.sha256(data).hexdigest(),"cab_offset":offset,"cab_size":size,"internal_cabs":len(seen),"files":files},indent=2)+"\n")
    names = ("MDAC_TYP.cab","externo","internos","manifest.json")
    present = [name for name in names if (dest/name).exists()]
    if present:
        if len(present) != len(names):
            raise FileExistsError("Partial extraction exists; refusing to overwrite: " + ", ".join(present))
        def snapshot(base):
            result = {}
            for name in names:
                path = base/name
                entries = [path] if path.is_file() else sorted(path.rglob("*"))
                for p in entries:
                    if p.is_symlink():
                        raise ValueError("Unexpected symlink: " + str(p))
                    if p.is_file():
                        result[p.relative_to(base).as_posix()] = hashlib.sha256(p.read_bytes()).hexdigest()
            return result
        expected, current = snapshot(work), snapshot(dest)
        # Preserve historical manifest bytes. Only the source relocation is equivalent.
        old_manifest = json.loads((dest/"manifest.json").read_text())
        new_manifest = json.loads((work/"manifest.json").read_text())
        if old_manifest.get("source") == "Sorteio/MDAC_TYP.EXE":
            old_manifest["source"] = "decompiler/sorteio_original/MDAC_TYP.EXE"
        if old_manifest == new_manifest:
            expected.pop("manifest.json", None)
            current.pop("manifest.json", None)
        if expected != current:
            changes = sorted(k for k in expected.keys() | current.keys() if expected.get(k) != current.get(k))
            raise ValueError("Existing extraction differs; preserved without overwrite: " + ", ".join(changes))
        print(f"Verified existing extraction: {len(files)} files from {len(seen)} internal CABs")
    else:
        for name in names:
            shutil.move(str(work/name),str(dest/name))
    print(f"Extracted {len(files)} files from {len(seen)} internal CABs")
