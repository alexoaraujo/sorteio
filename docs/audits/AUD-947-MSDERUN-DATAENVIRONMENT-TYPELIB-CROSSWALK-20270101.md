# AUD-947 — TypeLib do Microsoft Data Environment e crosswalk do envJogoBingo.dsr

Data: 2027-01-01
Branch: `reconstruction/vb6-source-parser-20261230`
Escopo: inventário estático do runtime `MSDERUN.DLL` e correlação com o designer `envJogoBingo.dsr`.

## 1. Achado principal

O `Project.vbp` recuperado referencia `MSDERUN.DLL` como `DERuntime`. O arquivo existe no computador e contém uma TypeLib MSFT identificável:

- Caminho: `C:\\Arquivos de programas\\Arquivos comuns\\Designer\\MSDERUN.DLL`.
- Tamanho: 136.192 bytes.
- SHA-256: `b49a5bdd1fd88de34d807d68a8e18068ef906844d925d3a486f5bea4a031ee84`.
- TypeLib GUID: `3d5c6bf0-69a3-11d0-b393-00a0c9055d8e`.
- Inventário estático: 7 TypeInfos, 15 funções, 0 variáveis.

O header de `envJogoBingo.dsr` identifica o designer como CLSID `C0E45035-5775-11D0-B388-00A0C9055D8E`. A família de interfaces da TypeLib inclui `_HDataEnvironment` IID `C0E45033-5775-11D0-B388-00A0C9055D8E` e `_DataEnvironment` IID `C0E4503B-5775-11D0-B388-00A0C9055D8E`.

## 2. Contratos TypeLib do DataEnvironment

### 2.1 Interface _HDataEnvironment

IID: `c0e45033-5775-11d0-b388-00a0c9055d8e`, cbSizeVft 24.

| Offset | Membro | Tipo |
|---|---|---|
| +0x00 | Recordsets | PROPERTYGET |
| +0x04 | Connections | PROPERTYGET |
| +0x08 | Commands | PROPERTYGET |
| +0x0C | Load | FUNC |
| +0x10 | Init | FUNC |
| +0x14 | AboutBox | FUNC |

### 2.2 Coleções

| TypeInfo | IID | +0x1C | +0x20 | +0x24 |
|---|---|---|---|---|
| Connections | `3d5c6bf4-69a3-11d0-b393-00a0c9055d8e` | Count | Item | _NewEnum |
| Recordsets | `3d5c6bf5-69a3-11d0-b393-00a0c9055d8e` | Count | Item | _NewEnum |
| Commands | `3d5c6bf6-69a3-11d0-b393-00a0c9055d8e` | Count | Item | _NewEnum |

A TypeLib recuperada não contém TypeInfos nomeados `DECommand`, `DEConnection` ou `DEParameter`. As strings de documentação desses objetos existem no binário, mas a interface completa dos objetos não foi exposta pelo inventário TypeLib de 7 TypeInfos. Não preencher os slots desses objetos apenas a partir dos nomes das strings.

## 3. Correlação com envJogoBingo.dsr

Fonte: `D:\\Ghidra_Loto\\Nova pasta\\envJogoBingo.dsr`, 863 linhas, SHA-256 `893027ee79011d6674ee4c8089c501d878b7f8443b11f6f923840a4433e0e8a7`.

O corpo `Proc_1_0_47ACD0` contém o texto diagnóstico `DataEnvironment_Initialize` e o nome `envJogoBingo`.

### 3.1 DataEnvironment root

- Linha 39 / VA `0047AD22`: call `[eax+0x04]` com receiver `arg_8`. O mesmo argumento é o objeto raiz do designer; o offset coincide com `_HDataEnvironment.Connections PROPERTYGET`.
- Linha 782 / VA `0047B875`: call `[edx+0x08]` com receiver `arg_8`. O offset coincide com `_HDataEnvironment.Commands PROPERTYGET`.

Essas duas correspondências ligam diretamente o objeto do DSR à TypeLib MSderun.

### 3.2 Cadeia de propriedades ADO da conexão

A rotina obtém um objeto nomeado do DataEnvironment via `__vbaLateIdCallLd` (DISPID literal `0x3E9`) e depois executa uma cadeia de propriedades:

- Linha 67 / VA `0047AD8A`: `+0x1C` no objeto de conexão. O contrato ADO base `_ADO` (IID `00000534-0000-0010-8000-00aa006d2ea4`) define `Properties PROPERTYGET` em `+0x1C`.
- Linha 103 / VA `0047AE1E`: `+0x28` no objeto coleção obtido, compatível com `Properties.Item PROPERTYGET` (MSADO20, IID `00000504-0000-0010-8000-00aa006d2ea4`).
- Linha 138 / VA `0047AEBC`: `+0x20` no objeto Property obtido, compatível com `Property.Value PROPERTYPUT` (MSADO20, IID `00000503-0000-0010-8000-00aa006d2ea4`).

A rotina repete o padrão de propriedades em outras posições: `+0x1C` em VAs `0047AF6C`, `0047B14D`, `0047B32F`; `+0x28` em `0047B000`, `0047B1E1`, `0047B3C3`; `+0x20` em `0047B09D`, `0047B27F`, `0047B461` e `0047B546`. O mapeamento é por cadeia/receptor, não uma equivalência global do offset.

### 3.3 Abertura da conexão

- Linha 587 / VA `0047B5A6`: call `[eax+0x50]` no objeto `var_C4`, após empilhar quatro argumentos: `var_24` (connection string), duas strings e `0xFFFFFFFF` (Options).
- A TypeLib MSADO20 define `_Connection15.Open` no offset `+0x50`, com assinatura `Open(ConnectionString, UserID, Password, Options)`.

A quantidade e a forma dos argumentos são compatíveis com o método ADO `Open`. O callsite é um forte match contextual.

### 3.4 Controle negativo: +0x44

A chamada `0047B787` (+0x44) ocorre depois de `rtcErrObj` e de uma nova atribuição do receiver `var_C4` a um objeto de erro VB. Portanto, não deve ser classificada como `_Connection15.BeginTrans` apenas porque esse membro também ocupa `+0x44` na TypeLib ADO. O receptor mudou; a chamada permanece não resolvida no escopo desta auditoria.

## 4. Limites e implicações

1. O runtime MSderun confirma os contratos do objeto DataEnvironment raiz e das coleções Connections/Commands.
2. O DSR inicializa propriedades de uma conexão ADO e chama Connection.Open.
3. A TypeLib MSderun não expõe os contratos completos de DECommand/DEParameter; a interface exata dos objetos de comando ainda depende de rastreamento adicional.
4. O cruzamento ADO de AUD-945 permanece forte para os Command/Parameters cujos objetos e argumentos foram rastreados, mas a TypeLib MSderun não substitui a prova de identidade IID em runtime.
5. O slot +0x44 demonstra por que a análise deve acompanhar o objeto receptor: o mesmo offset pode significar métodos diferentes em interfaces diferentes e em objetos diferentes dentro da mesma rotina.

Nenhum componente COM foi registrado ou instanciado. Nenhum binário, DSR, DSX, formulário, FRX ou banco foi alterado.
