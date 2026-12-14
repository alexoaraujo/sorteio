# Pseudocódigo estrutural (não VB6 compilável)
```text
reader_factory(a,b,out):
    raw = HeapAlloc(heap,8,248)
    if raw == NULL: return E_OUTOFMEMORY
    *raw = heap
    obj = constructor_660850C6(raw+4,a,b)
    if obj == NULL: return E_OUTOFMEMORY
    *out = obj
    return S_OK

disconnect_by_sink(source,index,sink,selector):
    hr = helper_660CA22C(source,index,&cp,selector)
    if FAILED(hr): return hr
    hr = cp.EnumConnections(&enumerator)
    if FAILED(hr):
        cp.Release()
        return hr
    while enumerator.Next(1,&cd,NULL) == S_OK:
        cd.pUnk.Release()
        if cd.pUnk == sink:
            cp.Unadvise(cd.dwCookie)  # HRESULT descartado
            break
    enumerator.Release()
    cp.Release()
    return S_OK

# recorte de 6606D477, não corpo completo
if metadata_flag_40 and index == 0x2D:
    hr = create_stream_66054C60(0,0x800,&stream)
    if FAILED(hr): goto error
    hr = arg1.slot34(0x2D,stream)
    if SUCCEEDED(hr):
        helper_66054848(stream,0)
        hr = arg2.slot30(0x2D,stream)
    helper_6605437B(stream)
    if FAILED(hr): goto error
```
A correspondência arg2.slot30 -> 660851EF ainda é candidata; não declarar equivalência de DE.
