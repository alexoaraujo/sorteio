# Pseudocódigo estrutural revisado (não VB6 compilável)
```text
collection.capacity = dword_at(+0x10)
collection.vector   = pointer_at(+0x18)

ensure_capacity(c, index):
    needed = index + 1
    if needed <= c.capacity: return 0
    if needed > 0x8000: return 0x156
    cap = min(needed + 10, 0x8000)
    heap = private_heap()
    if c.vector:
        ptr = HeapReAlloc(heap, 8, c.vector, cap * 4)
    else:
        ptr = HeapAlloc(heap, 8, cap * 4)
    if ptr == NULL: return 0x156
    c.vector = ptr
    c.capacity = cap
    return 0

insert(c, child):
    index = sign_extend(child.word_CC)
    if unsigned(index) >= c.capacity:
        err = ensure_capacity(c, index)
        if err != 0: return err
    child.parent_34 = c
    c.vector[index] = child
    if c.byte_24 == 0: c.byte_24 = child.byte_CE
    return 0

eligible_count(c):
    count = 0
    if c.vector != NULL:
        for i in 0 .. c.capacity-1:
            child = c.vector[i]
            if child != NULL and (child.flags_26 & 2) == 0:
                count += 1
    return count

transfer(obj, index, value):
    descriptor = obj.field_28.ptr0.field_1C[index]
    return handler_6606CAFB(obj,index,value,descriptor)
```
Caminhos de erro/overflow reproduzidos conceitualmente, não ABI compilável. Layout validado por escrita e leitura; não inferir nomes de classes nem vínculo DSX.
