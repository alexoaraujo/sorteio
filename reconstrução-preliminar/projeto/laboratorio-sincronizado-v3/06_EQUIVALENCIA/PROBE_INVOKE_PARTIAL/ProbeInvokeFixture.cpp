// x86-only, standalone synthetic COM fixture. Never use as a production provider.
#include <windows.h>
#include <oaidl.h>
#include <oleauto.h>
#include <new>
static volatile LONG liveResult=0,calls=0,deferredCalls=0;
static HRESULT STDMETHODCALLTYPE Deferred(EXCEPINFO* e){
 if(!e)return E_POINTER;
 InterlockedIncrement(&deferredCalls);
 e->bstrSource=SysAllocString(L"ProbeInvokeFixture");
 e->bstrDescription=SysAllocString(L"synthetic deferred exception");
 return e->bstrSource&&e->bstrDescription?S_OK:E_OUTOFMEMORY;
}
class ProbeDispatch final:public IDispatch{
 volatile LONG refs=1; LONG mode; bool payload;
public:
 ProbeDispatch(LONG m,bool p):mode(m),payload(p){if(payload)InterlockedIncrement(&liveResult);}
 ~ProbeDispatch(){if(payload)InterlockedDecrement(&liveResult);}
 HRESULT STDMETHODCALLTYPE QueryInterface(REFIID i,void** o) override{
  if(!o)return E_POINTER;*o=nullptr;
  if(IsEqualIID(i,IID_IUnknown)||IsEqualIID(i,IID_IDispatch)){*o=static_cast<IDispatch*>(this);AddRef();return S_OK;}return E_NOINTERFACE;
 }
 ULONG STDMETHODCALLTYPE AddRef() override{return InterlockedIncrement(&refs);}
 ULONG STDMETHODCALLTYPE Release() override{LONG r=InterlockedDecrement(&refs);if(!r)delete this;return r;}
 HRESULT STDMETHODCALLTYPE GetTypeInfoCount(UINT* n) override{if(!n)return E_POINTER;*n=0;return S_OK;}
 HRESULT STDMETHODCALLTYPE GetTypeInfo(UINT,LCID,ITypeInfo**) override{return E_NOTIMPL;}
 HRESULT STDMETHODCALLTYPE GetIDsOfNames(REFIID,LPOLESTR*,UINT,LCID,DISPID*) override{return DISP_E_UNKNOWNNAME;}
 HRESULT STDMETHODCALLTYPE Invoke(DISPID id,REFIID iid,LCID,WORD flags,DISPPARAMS* dp,VARIANT* result,EXCEPINFO* ex,UINT*) override{
  if(id!=DISPID_VALUE||!IsEqualIID(iid,IID_NULL)||!(flags&(DISPATCH_METHOD|DISPATCH_PROPERTYGET)))return DISP_E_MEMBERNOTFOUND;
  if(!dp||dp->cArgs||dp->cNamedArgs)return DISP_E_BADPARAMCOUNT;
  if(!result)return E_POINTER;
  InterlockedIncrement(&calls);VariantInit(result);
  if(mode==0){V_BSTR(result)=SysAllocString(L"ABCDEFGHIJK");if(!V_BSTR(result))return E_OUTOFMEMORY;V_VT(result)=VT_BSTR;return S_OK;}
  if(mode==1)return E_FAIL;
  // Modes 2/3 deliberately anomalous. One isolated test process per mode.
  if(mode==2){auto* p=new(std::nothrow) ProbeDispatch(0,true);if(!p)return E_OUTOFMEMORY;V_DISPATCH(result)=p;V_VT(result)=VT_DISPATCH;return E_FAIL;}
  if(mode==3){V_BSTR(result)=SysAllocString(L"partial");if(!V_BSTR(result))return E_OUTOFMEMORY;V_VT(result)=VT_BSTR;return E_FAIL;}
  if(mode==4){if(!ex)return E_POINTER;ZeroMemory(ex,sizeof(*ex));ex->scode=MAKE_HRESULT(SEVERITY_ERROR,FACILITY_CONTROL,440);ex->pfnDeferredFillIn=Deferred;return DISP_E_EXCEPTION;}
  return E_INVALIDARG;
 }
};
extern "C" HRESULT __stdcall ProbeMake(VARIANT* out,LONG mode){if(!out||V_VT(out)!=VT_EMPTY||mode<0||mode>4)return E_INVALIDARG;auto* p=new(std::nothrow) ProbeDispatch(mode,false);if(!p)return E_OUTOFMEMORY;V_DISPATCH(out)=p;V_VT(out)=VT_DISPATCH;return S_OK;}
extern "C" LONG __stdcall ProbeLiveResult(){return InterlockedCompareExchange(&liveResult,0,0);}
extern "C" LONG __stdcall ProbeCalls(){return InterlockedCompareExchange(&calls,0,0);}
extern "C" LONG __stdcall ProbeDeferredCalls(){return InterlockedCompareExchange(&deferredCalls,0,0);}
