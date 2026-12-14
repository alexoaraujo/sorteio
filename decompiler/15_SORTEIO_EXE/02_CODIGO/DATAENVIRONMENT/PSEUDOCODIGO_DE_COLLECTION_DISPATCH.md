# Pseudocódigo estrutural (não compilável como VB6)
```text
first(collection):
    for i in 0 .. collection.count-1:
        obj = collection.base[i]
        if obj != NULL and (obj.flags26 & 2) == 0:
            return obj
    return NULL

last(collection):
    # mesmo filtro, ordem inversa
    for i in collection.count-1 .. 0:
        obj = collection.base[i]
        if obj != NULL and (obj.flags26 & 2) == 0:
            return obj
    return NULL

snapshot(heap, collection, out):
    count = count_eligible(collection)
    vector = HeapAlloc(heap,8,count*4)
    if vector == NULL: return 0
    j = 0
    for obj in collection.base[0:collection.count]:
        if obj != NULL and (obj.flags26 & 2) == 0:
            vector[j] = obj
            j += 1
    *out = vector
    return count

# 660674C7 / 660674F0: somente ramo de sucesso após precheck
*out_word = first_or_last(collection).word_CC
return S_OK
```
Snapshot copia ponteiros sem demonstrar AddRef; não equivale à criação da coleção original. Não atribuir a vtable de 6606D4F3 ao leitor sem def-use.
