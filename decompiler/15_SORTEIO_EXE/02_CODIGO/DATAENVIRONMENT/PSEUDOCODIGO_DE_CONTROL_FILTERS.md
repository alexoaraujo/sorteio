# Filtros de ControlInfo — pseudocódigo não compilável
```cpp
unsigned ControlFlag(ObjectInfo* info, unsigned index, unsigned bit) {
    if (!index) return 0;
    return (read_u8(info->controlInfo + (index-1)*0x28) >> bit) & 1;
}
// 660CC866: bit=1; 660CC8A1: bit=2.
// Não há verificação de limite nesses recortes.
// Nomes descritivos, não símbolos originais.
```
