# AUD-944 — Mapeamento dos oito métodos Recordset15 no objeto 0041A6EC

**Data:** 2027-01-02  
**Branch:** `reconstruction/vb6-source-parser-20261230`  
**Dependências:** AUD-942 (receiver/def-use nativo), AUD-943 (CLSID ADODB.Recordset), TypeLib MSADO15 de 32 bits.

## Resultado

Os oito callsites cujo receiver e argumento `this` derivam de `[EBP-0xE4]` foram cruzados com os offsets de vtable do TypeInfo `Recordset15` (IID `0000050E-0000-0010-8000-00AA006D2EA4`).

| VA | Slot | Método | InvKind |
|---|---:|---|---|
| 004CFE7B | 0x2C | ActiveConnection | PROPERTYPUT |
| 004CFED4 | 0xF0 | CursorLocation | PROPERTYPUT |
| 004CFF33 | 0x4C | CursorType | PROPERTYPUT |
| 004CFF8C | 0x5C | LockType | PROPERTYPUT |
| 004D0012 | 0x70 | Source | PROPERTYPUT |
| 004D0108 | 0xA0 | Open | FUNC |
| 004D0196 | 0x2C | ActiveConnection | PROPERTYPUT |
| 004D01FA | 0x54 | Fields | PROPERTYGET |

**Cobertura:** 8/8 chamadas mapeadas; 1 possui também join exato por VA no catálogo ADO AUD-941. As outras sete são resolvidas pelo receiver comum já provado na AUD-942 e pelo offset exato no TypeLib Recordset15.

## Sequência semântica reconstruída

1. Define `ActiveConnection`.
2. Define `CursorLocation`.
3. Define `CursorType`.
4. Define `LockType`.
5. Define `Source`.
6. Executa `Open`.
7. Define `ActiveConnection` novamente.
8. Obtém a coleção `Fields`.

Isso reconstrói a sequência de chamadas ADO do objeto, sem inferir ainda os valores efetivos dos argumentos nem o estado do banco de dados.

## Próximo aprofundamento

A etapa seguinte é recuperar os valores e origens dos argumentos empilhados para os sete setters/getters, com atenção especial ao segundo `put_ActiveConnection`, e relacionar os quatro receivers restantes (`D4/DC/D0/D8`) às suas respectivas coclasses/interfaces.
