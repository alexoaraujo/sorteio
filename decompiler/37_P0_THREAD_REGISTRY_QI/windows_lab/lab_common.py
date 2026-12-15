"""Common isolated x86 lab helpers; do not connect to a database."""
import ctypes as C, hashlib, json, pathlib, uuid
from ctypes import wintypes as W
CLSID=uuid.UUID("3D5C6BF2-69A3-11D0-B393-00A0C9055D8E")
IUNKNOWN=uuid.UUID("00000000-0000-0000-C000-000000000046")
IDISPATCH=uuid.UUID("00020400-0000-0000-C000-000000000046")
IPERSIST=uuid.UUID("7FD52380-4E07-101B-AE2D-08002B2EC713")
HIDDEN=uuid.UUID("C0E45033-5775-11D0-B388-00A0C9055D8E")
FACTORY=uuid.UUID("00000001-0000-0000-C000-000000000046")
BLOBS={"sorteio.exe":"5019e05de395fb5f3878bb2cc6ec959b7fc03f49","msvbvm60.dll":"794c35890febf980e4d86402a72bb58d83139110","msderun.dll":"c5c130af8992bc7558a7863a546f5d4fa3bd965b"}
def blob(path):
    raw=pathlib.Path(path).read_bytes()
    return hashlib.sha1(("blob %d\0"%len(raw)).encode()+raw).hexdigest()
def check_lab(path):
    if C.sizeof(C.c_void_p)!=4:raise RuntimeError("x86 Python required")
    for n,expected in BLOBS.items():
        if blob(path/n)!=expected:raise RuntimeError("original blob mismatch: "+n)
def save(path,obj):
    path=pathlib.Path(path);path.parent.mkdir(parents=True,exist_ok=True)
    tmp=path.with_suffix(".tmp");tmp.write_text(json.dumps(obj,indent=2,sort_keys=True)+"\n",encoding="utf-8");tmp.replace(path)
def h(v):return "%08X"%(v&0xffffffff)
def guid(g):return (C.c_ubyte*16).from_buffer_copy(g.bytes_le)
