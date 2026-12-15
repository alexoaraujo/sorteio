"""Registered COM aggregation probe for the original class, separate from Sorteio.
No database, application password, or authorization state is used.
"""
import argparse, ctypes as C, pathlib, winreg
from lab_common import *
from probe import method,release
def main():
    ap=argparse.ArgumentParser();ap.add_argument("--lab",type=pathlib.Path,required=True);ap.add_argument("--out",type=pathlib.Path,required=True);a=ap.parse_args()
    z={"status":"PARTIAL","scope":"registered_com_aggregate_test_only","actual_sorteio_instance_confirmed":False,"interfaces":{}}
    save(a.out,z);factory=inner=None;interfaces=[];initialized=False;created=False
    regpath=r"Software\Classes\CLSID\{"+str(CLSID).upper()+r"}\InprocServer32"
    refs=[1];calls={"qi":0,"addref":0,"release":0}
    P=C.c_void_p;PP=C.POINTER(P)
    @C.WINFUNCTYPE(C.c_long,P,P,PP)
    def outer_qi(this,iid,out):
        calls["qi"]+=1;out[0]=None
        if C.string_at(iid,16)==IUNKNOWN.bytes_le:
            out[0]=this;refs[0]+=1;return 0
        return -2147467262
    @C.WINFUNCTYPE(C.c_ulong,P)
    def outer_addref(this):
        calls["addref"]+=1;refs[0]+=1;return refs[0]
    @C.WINFUNCTYPE(C.c_ulong,P)
    def outer_release(this):
        calls["release"]+=1;refs[0]=max(0,refs[0]-1);return refs[0]
    vt=(P*3)(*[C.cast(f,P).value for f in (outer_qi,outer_addref,outer_release)])
    outer=(P*1)(C.addressof(vt));outer_ptr=C.addressof(outer)
    try:
        check_lab(a.lab)
        try:
            with winreg.OpenKey(winreg.HKEY_CURRENT_USER,regpath,0,winreg.KEY_READ|winreg.KEY_WOW64_32KEY):pass
        except FileNotFoundError:
            with winreg.CreateKeyEx(winreg.HKEY_CURRENT_USER,regpath,0,winreg.KEY_WRITE|winreg.KEY_WOW64_32KEY) as key:
                winreg.SetValueEx(key,None,0,winreg.REG_SZ,str((a.lab/"MSDERUN.DLL").resolve()))
                winreg.SetValueEx(key,"ThreadingModel",0,winreg.REG_SZ,"Apartment")
            created=True
        else:raise RuntimeError("existing registration, refused overwrite")
        ole=C.WinDLL("ole32");co=ole.CoInitializeEx;co.argtypes=[P,C.c_ulong];co.restype=C.c_long
        hr=co(None,2);z["coinit_hresult"]=h(hr)
        if hr<0:raise RuntimeError("CoInitializeEx failed")
        initialized=True
        get=ole.CoGetClassObject;get.argtypes=[P,C.c_ulong,P,P,PP];get.restype=C.c_long
        p=P();hr=get(guid(CLSID),1,None,guid(FACTORY),C.byref(p));z["factory_hresult"]=h(hr);save(a.out,z)
        if hr<0 or not p.value:raise RuntimeError("CoGetClassObject failed")
        factory=p.value
        k=C.WinDLL("kernel32");k.GetModuleHandleW.argtypes=[W.LPCWSTR];k.GetModuleHandleW.restype=P
        k.GetModuleFileNameW.argtypes=[P,W.LPWSTR,W.DWORD];k.GetModuleFileNameW.restype=W.DWORD
        base=k.GetModuleHandleW("MSDERUN.DLL");buf=C.create_unicode_buffer(32768)
        if not base or not k.GetModuleFileNameW(base,buf,len(buf)):raise RuntimeError("module identity unavailable")
        z["original_blob_matches"]=blob(buf.value)==BLOBS["msderun.dll"]
        if not z["original_blob_matches"]:raise RuntimeError("loaded server blob mismatch")
        p=P();hr=method(factory,3,C.c_long,P,P,PP)(factory,outer_ptr,guid(IUNKNOWN),C.byref(p));z["aggregate_create_hresult"]=h(hr);save(a.out,z)
        if hr<0 or not p.value:raise RuntimeError("aggregate CreateInstance failed")
        inner=p.value
        z["inner_vtable_rva"]=h(C.cast(inner,PP)[0]-base)
        for name,iid,rva in (("IDispatch",IDISPATCH,0x12740),("IPersistStreamInit",IPERSIST,0x126a0),("_HDataEnvironment",HIDDEN,None)):
            p=P();hr=method(inner,0,C.c_long,P,PP)(inner,guid(iid),C.byref(p))
            v={"hresult":h(hr),"nonnull":bool(p.value)}
            if hr>=0 and p.value:
                interfaces.append(p.value);v["vtable_rva"]=h(C.cast(p.value,PP)[0]-base)
                q=P();qhr=method(p.value,0,C.c_long,P,PP)(p.value,guid(IUNKNOWN),C.byref(q))
                v["controlling_unknown_matches"]=qhr>=0 and q.value==outer_ptr
                if qhr>=0 and q.value:release(q.value)
            v["matches"]=(hr>=0 and v.get("vtable_rva")==h(rva) and v.get("controlling_unknown_matches") is True) if rva is not None else h(hr)=="80004002" and not p.value
            z["interfaces"][name]=v;save(a.out,z)
        z["status"]="PASS_AGGREGATION" if z["inner_vtable_rva"]=="00012998" and all(v["matches"] for v in z["interfaces"].values()) else "PARTIAL"
    except Exception as e:z["error"]=repr(e)
    finally:
        save(a.out,z)
        for p in reversed(interfaces):release(p)
        if inner:release(inner)
        if factory:release(factory)
        if initialized:ole.CoUninitialize()
        if created:
            try:winreg.DeleteKeyEx(winreg.HKEY_CURRENT_USER,regpath,winreg.KEY_WOW64_32KEY,0)
            except OSError as e:z["registry_cleanup_error"]=repr(e)
        z["outer_calls"]=calls;z["outer_final_reference_count"]=refs[0];save(a.out,z)
if __name__=="__main__":main()
