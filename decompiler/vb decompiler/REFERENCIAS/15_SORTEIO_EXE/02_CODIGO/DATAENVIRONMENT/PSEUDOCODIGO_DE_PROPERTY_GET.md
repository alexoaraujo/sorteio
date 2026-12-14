# Getter de propriedade — pseudocódigo estático (não compilável)

```cpp
HRESULT PropertyGet_660CA381(IUnknown* object, DISPID member, LCID lcid, VARIANT* result) {
    IDispatch* dispatch;
    HRESULT hr = object->QueryInterface(IID_IDispatch, &dispatch);
    if (FAILED(hr)) return hr;
    DISPPARAMS params = {};
    EXCEPINFO exception = {};
    UINT argError;
    hr = dispatch->Invoke(member, IID_NULL, lcid, DISPATCH_PROPERTYGET,
                          &params, result, &exception, &argError);
    dispatch->Release();
    if (hr == DISP_E_EXCEPTION) {
        helper_660D8351(&exception);
        hr = exception.scode;
        helper_6600E194(&exception);
    }
    return hr;
}
```
Nomes descritivos; efeitos integrais dos helpers ainda não confirmados.
