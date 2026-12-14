# Pseudocódigo estrutural — não é VB6 executável
```text
HRESULT fill_error(EXCEPINFO *e):
    hr = CreateErrorInfo(&builder)
    if FAILED(hr): return hr
    if e.deferred != NULL:
        e.deferred(e)
        e.deferred = NULL
    builder.SetGUID(IID_NULL)
    builder.SetSource(e.source)
    builder.SetDescription(e.description)
    builder.SetHelpFile(e.helpfile)
    builder.SetHelpContext(e.helpcontext)
    if SUCCEEDED(builder.QueryInterface(IID_IErrorInfo, &info)):
        SetErrorInfo(0, info)
        info.Release()
    builder.Release()
    return 0

cleanup_excepinfo(e):
    if e != NULL:
        SysFreeString(e.source)
        SysFreeString(e.description)
        SysFreeString(e.helpfile)
        zero(e, 32)

# recorte do ramo Advise, não o corpo completo do wrapper:
cp = NULL
hr = helper_660CA22C(..., &cp, ...)
if SUCCEEDED(hr):
    hr = cp.Advise(sink, &cookie)
    if SUCCEEDED(hr) and cookie_out != NULL: *cookie_out = cookie
if cp != NULL: cp.Release()
return hr
```
Nomes funcionais interpretativos, não símbolos originais. Não extrapolar propriedade da conexão ao DataEnvironment.
