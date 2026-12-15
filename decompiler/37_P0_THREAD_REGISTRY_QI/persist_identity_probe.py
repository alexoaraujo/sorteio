#!/usr/bin/env python3
"""Isolated original MSDERUN QI topology; no EXE, DB or authorization execution."""
import argparse, ctypes as C, pathlib, sys, uuid
sys.path.insert(0,str(pathlib.Path(__file__).resolve().parent/"windows_lab"))
from lab_common import CLSID,IUNKNOWN,IDISPATCH,IPERSIST,HIDDEN,FACTORY,BLOBS,blob,guid,h,save
from probe import method,release
P=C.c_void_p
PP=C.POINTER(P)
IPERSISTSTORAGE=uuid.UUID("0000010A-0000-0000-C000-000000000046")
EXPECTED=(
    ("IDispatch",IDISPATCH,0x12740,0x30),
    ("IPersistStreamInit",IPERSIST,0x126A0,0x3C),
    ("IPersistStorage",IPERSISTSTORAGE,0x12678,0x40),
)
STORAGE_SLOTS=(0x5808,0x5812,0x581C,0x5826,0x5830,0x4E9C,0x4EA7,0x4F62,0x4F6A,0x4C31)
def need(ok,msg):
    if not ok:raise RuntimeError(msg)
def qi(ptr,iid):
    out=P()
    hr=method(ptr,0,C.c_long,P,PP)(ptr,guid(iid),C.byref(out))
    return hr,out.value
def vtable(ptr,base):
    return C.cast(ptr,PP)[0]-base
def inspect(factory,base,aggregate):
    z={"aggregation":aggregate,"interfaces":{},"actual_sorteio_instance_confirmed":False}
    refs=[1];counts={"qi":0,"addref":0,"release":0}
    @C.WINFUNCTYPE(C.c_long,P,P,PP)
    def outer_qi(this,iid,out):
        counts["qi"]+=1;out[0]=None
        if C.string_at(iid,16)==IUNKNOWN.bytes_le:
            out[0]=this;refs[0]+=1;return 0
        return -2147467262
    @C.WINFUNCTYPE(C.c_ulong,P)
    def outer_add(this):
        counts["addref"]+=1;refs[0]+=1;return refs[0]
    @C.WINFUNCTYPE(C.c_ulong,P)
    def outer_release(this):
        counts["release"]+=1;refs[0]-=1;return refs[0]
    vt=(P*3)(*[C.cast(f,P).value for f in (outer_qi,outer_add,outer_release)])
    outer=(P*1)(C.addressof(vt));outer_ptr=C.addressof(outer)
    inner=None;held=[]
    try:
        out=P()
        hr=method(factory,3,C.c_long,P,P,PP)(factory,outer_ptr if aggregate else None,guid(IUNKNOWN),C.byref(out))
        z["create_hresult"]=h(hr);need(hr>=0 and out.value,"CreateInstance")
        inner=out.value
        z["inner_vtable_rva"]=h(vtable(inner,base))
        need(z["inner_vtable_rva"]=="00012998","inner IUnknown vtable")
        controlling=outer_ptr if aggregate else inner
        by_name={}
        for name,iid,expected,delta in EXPECTED:
            hr,ptr=qi(inner,iid);need(hr>=0 and ptr,name+" QI");held.append(ptr);by_name[name]=ptr
            row={"hresult":h(hr),"vtable_rva":h(vtable(ptr,base)),"delta_from_inner":ptr-inner}
            z["interfaces"][name]=row
            need(vtable(ptr,base)==expected,name+" vtable")
            need(ptr-inner==delta,name+" subobject offset")
            qhr,q=qi(ptr,IUNKNOWN)
            try:
                row["controlling_unknown_matches"]=qhr>=0 and q==controlling
                need(row["controlling_unknown_matches"],name+" controlling IUnknown")
            finally:
                if qhr>=0 and q:release(q)
            if name=="IPersistStorage":
                slots=C.cast(C.cast(ptr,PP)[0],PP)
                observed=tuple(slots[i]-base for i in range(10))
                row["slot_rvas"]=[h(x) for x in observed]
                need(observed==STORAGE_SLOTS,"IPersistStorage ten native slots")
        hr,ptr=qi(inner,HIDDEN)
        z["hidden_iid_hresult"]=h(hr)
        if hr>=0 and ptr:release(ptr)
        need(h(hr)=="80004002" and not ptr,"hidden IID rejection")
        # Cross-QI is meaningful for the nonaggregated object; in aggregation it
        # is controlled by the deliberately minimal outer IUnknown.
        z["cross_qi"]=[]
        if not aggregate:
            for source,ptr in by_name.items():
                for dest,iid,_,_ in EXPECTED:
                    hr,q=qi(ptr,iid)
                    try:
                        matches=hr>=0 and q==by_name[dest]
                        z["cross_qi"].append({"from":source,"to":dest,"hresult":h(hr),"same_subobject":matches})
                        need(matches,"cross QI "+source+" -> "+dest)
                    finally:
                        if hr>=0 and q:release(q)
        z["status"]="PASS"
    finally:
        for ptr in reversed(held):release(ptr)
        if inner:release(inner)
        z["outer_calls"]=counts;z["outer_final_reference_count"]=refs[0]
    need(refs[0]==1,"controlling IUnknown reference balance")
    return z
def main():
    ap=argparse.ArgumentParser();ap.add_argument("--dll",type=pathlib.Path,required=True);ap.add_argument("--out",type=pathlib.Path,required=True);a=ap.parse_args()
    z={"status":"PARTIAL","scope":"independent_native_class_only","actual_sorteio_instance_confirmed":False,"first_unclosed":6}
    factory=None;initialized=False
    try:
        need(C.sizeof(P)==4,"x86 required")
        z["original_blob"]=blob(a.dll);need(z["original_blob"]==BLOBS["msderun.dll"],"original DLL blob")
        ole=C.WinDLL("ole32")
        co=ole.CoInitializeEx;co.argtypes=[P,C.c_ulong];co.restype=C.c_long
        hr=co(None,2);need(hr>=0,"CoInitializeEx");initialized=True
        dll=C.WinDLL(str(a.dll.resolve()),winmode=0x1100);base=dll._handle
        f=dll.DllGetClassObject;f.argtypes=[P,P,PP];f.restype=C.c_long
        out=P();hr=f(guid(CLSID),guid(FACTORY),C.byref(out));z["factory_hresult"]=h(hr)
        need(hr>=0 and out.value,"DllGetClassObject");factory=out.value
        z["nonaggregated"]=inspect(factory,base,False);save(a.out,z)
        z["aggregated"]=inspect(factory,base,True)
        z["status"]="PASS_NATIVE_QI_TOPOLOGY"
    except Exception as e:
        z["error"]=repr(e)
        raise
    finally:
        if factory:release(factory)
        if initialized:ole.CoUninitialize()
        save(a.out,z)
    print(__import__("json").dumps(z,indent=2))
if __name__=="__main__":main()
