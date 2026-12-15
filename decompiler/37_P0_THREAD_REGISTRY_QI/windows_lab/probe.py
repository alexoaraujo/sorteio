"""Direct DllGetClassObject probe: real original DLL, no registry or database dependency."""
import argparse, ctypes as C, pathlib
from lab_common import *
def method(ptr,slot,ret,*args):
    vt=C.cast(ptr,C.POINTER(C.c_void_p))[0]
    fn=C.cast(vt,C.POINTER(C.c_void_p))[slot]
    return C.WINFUNCTYPE(ret,C.c_void_p,*args)(fn)
def release(ptr):
    if ptr:method(ptr,2,C.c_ulong)(ptr)
def main():
    ap=argparse.ArgumentParser();ap.add_argument("--lab",type=pathlib.Path,required=True);ap.add_argument("--out",type=pathlib.Path,required=True);a=ap.parse_args()
    z={"status":"PARTIAL","scope":"direct_original_class_only","actual_sorteio_instance_confirmed":False,"interfaces":{}}
    save(a.out,z);factory=unknown=None;interfaces=[];initialized=False
    try:
        check_lab(a.lab)
        ole=C.OleDLL("ole32")
        co=C.windll.ole32.CoInitializeEx;co.argtypes=[C.c_void_p,C.c_ulong];co.restype=C.c_long
        hr=co(None,2);z["coinit_hresult"]=h(hr);save(a.out,z)
        if hr<0:raise RuntimeError("CoInitializeEx failed")
        initialized=True
        dll=C.WinDLL(str((a.lab/"MSDERUN.DLL").resolve()),winmode=0x1100)
        base=dll._handle;z["original_blob"]=BLOBS["msderun.dll"];z["module_base"]=h(base)
        f=dll.DllGetClassObject;f.argtypes=[C.c_void_p,C.c_void_p,C.POINTER(C.c_void_p)];f.restype=C.c_long
        p=C.c_void_p();hr=f(guid(CLSID),guid(FACTORY),C.byref(p));z["factory_hresult"]=h(hr);save(a.out,z)
        if hr<0 or not p.value:raise RuntimeError("DllGetClassObject failed")
        factory=p.value
        p=C.c_void_p();hr=method(factory,3,C.c_long,C.c_void_p,C.c_void_p,C.POINTER(C.c_void_p))(factory,None,guid(IUNKNOWN),C.byref(p));z["create_hresult"]=h(hr);save(a.out,z)
        if hr<0 or not p.value:raise RuntimeError("CreateInstance failed")
        unknown=p.value
        z["unknown_vtable_rva"]=h(C.cast(unknown,C.POINTER(C.c_void_p))[0]-base)
        for name,iid,rva in [("IDispatch",IDISPATCH,0x12740),("IPersistStreamInit",IPERSIST,0x126a0),("_HDataEnvironment",HIDDEN,None)]:
            p=C.c_void_p();hr=method(unknown,0,C.c_long,C.c_void_p,C.POINTER(C.c_void_p))(unknown,guid(iid),C.byref(p))
            v={"hresult":h(hr),"nonnull":bool(p.value),"expected_rva":h(rva) if rva is not None else None}
            if hr>=0 and p.value:
                interfaces.append(p.value);v["vtable_rva"]=h(C.cast(p.value,C.POINTER(C.c_void_p))[0]-base);v["delta_from_unknown"]=p.value-unknown
            v["matches"]=(hr>=0 and p.value is not None and v.get("vtable_rva")==h(rva)) if rva is not None else (h(hr)=="80004002" and not p.value)
            z["interfaces"][name]=v;save(a.out,z)
        z["status"]="PASS" if all(v["matches"] for v in z["interfaces"].values()) else "PARTIAL"
    except Exception as e:z["error"]=repr(e)
    finally:
        save(a.out,z)
        for p in reversed(interfaces):release(p)
        if unknown:release(unknown)
        if factory:release(factory)
        if initialized:C.windll.ole32.CoUninitialize()
if __name__=="__main__":main()
