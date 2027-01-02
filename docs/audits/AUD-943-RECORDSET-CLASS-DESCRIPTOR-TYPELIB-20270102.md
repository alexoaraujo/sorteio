# AUD-943 — Resolução do CLSID do descritor 0041A6EC

**Data:** 2027-01-02  
**Branch:** `reconstruction/vb6-source-parser-20261230`  
**Executável:** `Sorteio/Sorteio.exe` — SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`  
**ADO TypeLib:** `C:\Program Files (x86)\Common Files\System\ado\msado15.dll` — SHA-256 `057843d205760d3cb4d2fce367647c3a850ccbf882cb33ecdcbcee5db9e95b62`  
**Método:** extração estática MSFT TypeLib, leitura PE e consulta somente leitura ao registro COM; nenhum objeto COM foi ativado.

## 1. Ponteiros GUID dentro do descritor

A estrutura em `0041A6EC` contém ponteiros relativos ao próprio executável:

| Campo | Ponteiro | GUID resolvido | Identificação TypeLib |
|---|---|---|---|
| +0x04 | 0041A6DC | 00000535-0000-0010-8000-00AA006D2EA4 | `Recordset` |
| +0x08 | 00419CBC | 00000556-0000-0010-8000-00AA006D2EA4 | `_Recordset_Deprecated` |
| +0x0C | 0041A1D0 | — | ponteiro opaco, não classificado |

O GUID em +0x04 foi resolvido pelo registro do Windows:

- CLSID: `{00000535-0000-0010-8000-00AA006D2EA4}`
- valor padrão HKCR: `ADODB.Recordset`
- ProgID: `ADODB.Recordset.6.0`
- VersionIndependentProgID: `ADODB.Recordset`

A consulta foi repetida nas visões padrão, 32 bits e 64 bits; todas retornaram o mesmo ProgID.

## 2. TypeLib MSADO15 de 32 bits

O parser `tools/vb6_typelib_inventory.py` extraiu estaticamente 120 TypeInfos, 586 funções e 422 variáveis da DLL de 32 bits. Os três registros relevantes:

| IID | Nome | Funções | Vftable |
|---|---|---:|---:|
| 00000535-0000-0010-8000-00AA006D2EA4 | `Recordset` | 0 | 0 |
| 00000556-0000-0010-8000-00AA006D2EA4 | `_Recordset_Deprecated` | 1 | 340 bytes |
| 0000050E-0000-0010-8000-00AA006D2EA4 | `Recordset15_Deprecated` | 60 | 272 bytes |

O TypeInfo `Recordset15_Deprecated` declara `Open` no offset de vtable `0x00A0`, com cinco parâmetros opcionais: Source, ActiveConnection, CursorType, LockType e Options.

## 3. Correlação com a instância nativa

A cadeia de construção e uso já demonstrada na AUD-942 é:

1. `004CFDC1`: push do descritor `0041A6EC`.
2. `004CFDC6`: `MSVBVM60!__vbaNew`.
3. `004CFDE9`: `MSVBVM60!__vbaObjSetAddref` armazena a referência em `[EBP-0xE4]`.
4. `004D0108`: chamada indireta no slot `0xA0`, catalogada como `Recordset15.Open`; receiver e argumento `this` derivam de `[EBP-0xE4]`.
5. `004D0704`: `MSVBVM60!__vbaFreeObj` recebe o endereço de `[EBP-0xE4]` no caminho de limpeza.

Portanto, a identidade CLSID do objeto criado é corroborada por bytes do executável, TypeLib ADO, registro COM e proveniência nativa do receiver.

## 4. Conclusão

<badge color="success">CLSID confirmado</badge>

**`0041A6EC` resolve para a coclasse COM `ADODB.Recordset`, CLSID `00000535-0000-0010-8000-00AA006D2EA4`.** A instância criada por esse descritor é a mesma referência local que recebe a chamada `Recordset15.Open` em `004D0108`.

A identidade da coclasse deixa de ser hipótese. O terceiro ponteiro do descritor (+0x0C) continua sem classificação semântica; isso não afeta a resolução do CLSID já confirmada.

