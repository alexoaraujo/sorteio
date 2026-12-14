# Pseudocódigo de contratos recuperados (não compilável)
Nomes descritivos, layout de 32 bits. Não substituir fontes VB6 originais.

```cpp
uint32_t ControlMember_660CA20E(ObjectInfo* info, uint32_t index) {
    if (index == 0) return 0xFFFFFFFF;
    // Sem verificação de limite neste helper.
    return read_u32(info->controlInfo + (index - 1) * 0x28 + 0x0C);
}
Object* Constructor_66033014(Object* self, uint32_t arg1, uint32_t arg2) {
    helper_66009740(self);
    write_u32(self, 0x28, arg1);
    write_u32(self, 0x30, arg2);
    // Stores transitórios omitidos nesta visão semântica.
    write_u32(self, 0x00, 0x660281F0);
    write_u32(self, 0x04, 0x660281E0);
    write_u32(self, 0x0C, 0x660281D0);
    write_u32(self, 0x10, 0x660281C0);
    write_u32(self, 0x14, 0x660281A8);
    write_u32(self, 0x18, 0x66028190);
    write_u32(self, 0x1C, 0x66028180);
    write_u32(self, 0x20, 0x66028170);
    // Chamada final e efeitos internos ainda não traduzidos.
    return self;
}
```
