# Pseudocódigo estrutural — não é fonte VB6 compilável
```text
# recorte do lookup
record = record_table[index]
if cache[index] == NULL:
    cache[index] = init_metadata(0, record, 0, index, 0)

get_cache(index_byte):
    if index_byte >= 0x2B: return NULL
    return cache[index_byte]

first_eligible(collection):
    for child in collection.base[0:collection.count]:
        if child != NULL and (child.flags_26 & 2) == 0:
            return child
    return NULL

# ramo observado
child = first_eligible(collection)
helper_6605AE3D(child, &local, metadata_word)
# dentro de 6605AE3D, ramo 6605AF0C:
helper_6606D477(child, child, arg3)
# dentro de 6606D477, ramo seletor 2D:
# destino do slot ainda não confirmado
arg2.slot30(0x2D, stream)

module = GetModuleHandleA("oleaut32.dll")
if module != NULL:
    pSafeArraySetRecordInfo = GetProcAddress(module,"SafeArraySetRecordInfo")
    pSafeArraySetIID = GetProcAddress(module,"SafeArraySetIID")
# ordem acima é projeção; resolução original inclui outros símbolos e gates
```
Atribuições e nomes interpretativos, preservando a distinção entre cache de metadados e objeto COM efetivo.
