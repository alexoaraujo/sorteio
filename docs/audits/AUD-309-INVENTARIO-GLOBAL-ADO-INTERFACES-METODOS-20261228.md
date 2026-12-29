# AUD-309 — Inventário global de chamadas ADO por interface e método

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Base de interfaces:** mingw-w64 `adoint_backcompat.h`, ADO 2.x.

## 1. Resultado da varredura global

Foi feita a varredura da seção de código por chamadas à IAT `__vbaHresultCheckObj` (`004010A8`). Para cada chamada, foram recuperados o ponteiro GUID e o offset de método usados pelo helper, e as referências foram atribuídas ao procedimento decompilado anterior mais próximo.

- Chamadas totais a `__vbaHresultCheckObj`: **1.622**.
- Chamadas associadas a GUIDs de interfaces ADO identificadas no header: **1.102**.
- Cobertura ADO dentro desse conjunto: **68,0%**.
- Restantes: **520**, incluindo `_ErrObject` do VB6, interfaces/runtime VB6, GUIDs de outras bibliotecas e casos ainda não classificados.

A contagem mede chamadas que passam por esse helper. Não é uma contagem de todas as chamadas COM/ADO possíveis do executável.

## 2. Interfaces ADO reconhecidas

| GUID | Interface ADO | Chamadas |
|---|---|---:|
| `0000050E-0000-0010-8000-00AA006D2EA4` | `Recordset15` | 454 |
| `00000508-0000-0010-8000-00AA006D2EA4` | `Command15` | 235 |
| `00000506-0000-0010-8000-00AA006D2EA4` | `Fields15` | 137 |
| `0000054C-0000-0010-8000-00AA006D2EA4` | `Field20` | 87 |
| `0000050D-0000-0010-8000-00AA006D2EA4` | `Parameters` | 50 |
| `0000050C-0000-0010-8000-00AA006D2EA4` | `_Parameter` | 50 |
| `00000513-0000-0010-8000-00AA006D2EA4` | `_ADODynaCollection` | 47 |
| `00000515-0000-0010-8000-00AA006D2EA4` | `Connection15` | 23 |
| `0000054F-0000-0010-8000-00AA006D2EA4` | `Recordset20` | 3 |
| `00000564-0000-0010-8000-00AA006D2EA4` | `ADOFields` | 2 |
| `00000512-0000-0010-8000-00AA006D2EA4` | `_ADOCollection` | 2 |
| `00000534-0000-0010-8000-00AA006D2EA4` | `_ADO` | 4 |
| `00000503-0000-0010-8000-00AA006D2EA4` | `ADOProperty` | 4 |
| `00000504-0000-0010-8000-00AA006D2EA4` | `ADOProperties` | 4 |

## 3. Métodos ADO e contagens

### Connection15 — 23 chamadas

| Offset | Método | Contagem |
|---:|---|---:|
| 0x20 | `get_ConnectionString` | 1 |
| 0x24 | `put_ConnectionString` | 1 |
| 0x40 | `Execute` | 17 |
| 0x50 | `Open` | 2 |
| 0x84 | `put_Provider` | 1 |
| 0x88 | `get_State` | 1 |

### Recordset15 — 454 chamadas

| Offset | Método | Contagem |
|---:|---|---:|
| 0x2C | `put_ActiveConnection` | 37 |
| 0x34 | `get_BOF` | 21 |
| 0x38 | `get_Bookmark` | 2 |
| 0x3C | `put_Bookmark` | 1 |
| 0x4C | `put_CursorType` | 21 |
| 0x50 | `get_EOF` | 31 |
| 0x54 | `get_Fields` | 141 |
| 0x5C | `put_LockType` | 21 |
| 0x68 | `get_RecordCount` | 3 |
| 0x70 | `put_Source` | 30 |
| 0x74 | `get_Source` | 13 |
| 0x78 | `AddNew` | 3 |
| 0x80 | `Close` | 22 |
| 0x90 | `MoveNext` | 5 |
| 0x98 | `MoveFirst` | 4 |
| 0xA0 | `Open` | 24 |
| 0xA4 | `Requery` | 6 |
| 0xAC | `Update` | 6 |
| 0xC0 | `put_Filter` | 2 |
| 0xD4 | `put_Sort` | 2 |
| 0xDC | `get_State` | 8 |
| 0x100 | `put_Collect` | 29 |
| 0x10C | `Find` | 1 |

### Command15 — 235 chamadas

| Offset | Método | Contagem |
|---:|---|---:|
| 0x28 | `put_ActiveConnection` | 19 |
| 0x30 | `put_CommandText` | 19 |
| 0x40 | `put_Prepared` | 11 |
| 0x44 | `Execute` | 23 |
| 0x48 | `CreateParameter` | 47 |
| 0x4C | `get_Parameters` | 97 |
| 0x50 | `put_CommandType` | 19 |

### Fields15 / Field20 / Parameters

| Interface | Offset | Método | Contagem |
|---|---:|---|---:|
| Fields15 | 0x28 | `get_Item` | 137 |
| Field20 | 0x24 | `get_Attributes` | 1 |
| Field20 | 0x28 | `get_DefinedSize` | 1 |
| Field20 | 0x2C | `get_Name` | 1 |
| Field20 | 0x30 | `get_Type` | 1 |
| Field20 | 0x34 | `get_Value` | 82 |
| Field20 | 0x38 | `put_Value` | 1 |
| Parameters | 0x30 | `get_Item` | 50 |
| _Parameter | 0x28 | `get_Value` | 7 |
| _Parameter | 0x2C | `put_Value` | 43 |
| _ADODynaCollection | 0x28 | `Append` | 47 |
| _ADOCollection | 0x1C | `get_Count` | 2 |
| ADOFields | 0x34 | `Append` | 2 |
| Recordset20 | 0x13C | `Clone` | 3 |
| _ADO | 0x1C | `get_Properties` | 4 |
| ADOProperties | 0x28 | `get_Item` | 4 |
| ADOProperty | 0x20 | `put_Value` | 4 |

Os nomes e offsets foram conferidos com as vtables no header ADO. Em especial, `Parameters` offset `0x30` é `get_Item` (não `Delete`); `_ADODynaCollection` offset `0x28` é `Append`.

## 4. Procedimentos com maior volume ADO

| Procedimento | Chamadas ADO |
|---|---:|
| `basSenhaMes.Proc_8_0_489B40` | 63 |
| `frmProgramacao.cmdAtualizar_UnknownEvent_9` | 63 |
| `qryBINGO.Proc_11_0_49EF10` | 60 |
| `frmProgramacao.Proc_10_16_49BB10` | 52 |
| `frmSorteioRandomico.Form_Load` | 38 |
| `frmConfigGeralRodada.Form_Activate` | 36 |
| `frmProgramacao.Form_Load` | 36 |
| `Rotinas.Proc_14_3_4A4860` | 32 |
| `frmSorteioRandomico.Proc_15_22_4BE0F0` | 32 |
| `Rotinas.Proc_14_4_4A5D70` | 29 |
| `frmSorteioRandomico.Proc_15_23_4BF5E0` | 29 |
| `frmSorteioRandomico.Proc_15_19_4BA3C0` | 28 |
| `frmSorteioRandomico.Proc_15_31_4C7480` | 27 |
| `frmSorteioRandomico.Proc_15_32_4C8C10` | 27 |
| `frmSorteioRandomico.Proc_15_33_4CA3A0` | 27 |
| `frmSorteioRandomico.Proc_15_34_4CBB30` | 27 |
| `frmSorteioRandomico.AchaJogoRodadaAtual` | 27 |
| `Rotinas.Proc_14_8_4A9530` | 24 |
| `RotinasSQL.Proc_3_2_483880` | 23 |
| `Rotinas.Proc_14_6_4A7BA0` | 23 |
| `frmSorteioRandomico.Proc_15_40_4D1D50` | 20 |
| `frmSorteioRandomico.Proc_15_27_4C1B80` | 19 |
| `frmSorteioRandomico.Proc_15_28_4C31C0` | 19 |
| `frmSorteioRandomico.Proc_15_29_4C4800` | 19 |
| `frmSorteioRandomico.Proc_15_30_4C5E40` | 19 |
| `Rotinas.Proc_14_13_4ACC40` | 18 |
| `frmProgramacao.cmdProcessar_UnknownEvent_9` | 17 |
| `Rotinas.Proc_14_1_4A3230` | 17 |
| `frmSorteioRandomico.cmdPlay_UnknownEvent_9` | 17 |
| `basCONST.Proc_12_0_4A11E0` | 16 |

## 5. Leitura de arquitetura

A concentração de chamadas `Recordset15`, `Fields15` e `Field20` demonstra uso amplo de Recordsets e leitura de campos. A concentração de `Command15`, `Parameters`, `_Parameter` e `_ADODynaCollection` demonstra uso de comandos ADO e parâmetros, inclusive criação, indexação, append e atribuição de valores.

Em conjunto com AUD-304/AUD-305/AUD-307:
- o código usa `Connection.Execute` e `Command.Execute`;
- abre, percorre, consulta e fecha Recordsets;
- consulta e atualiza campos;
- cria e manipula coleções de parâmetros;
- executa consultas em vários formulários e módulos, não apenas em `RotinasSQL`.

## 6. Transações e limites

No subconjunto `Connection15` capturado por `__vbaHresultCheckObj`, não aparecem offsets:
- `0x44` — `BeginTrans`;
- `0x48` — `CommitTrans`;
- `0x4C` — `RollbackTrans`.

Isso não prova ausência absoluta de transações: chamadas late-bound, interfaces diferentes ou caminhos não capturados por esse helper podem existir.

A análise demonstra chamadas ADO presentes no código estático. Não demonstra execução real, resultado de comandos, commit, persistência ou estado atual do banco.

## 7. Interfaces não ADO restantes

Os 520 casos não atribuídos a interfaces ADO reconhecidas incluem:
- 250 chamadas com GUID `A4C466B8-499F-101B-BB78-00AA00383CBB` (`_ErrObject`, AUD-306);
- 135 com GUID `33AD4ED9-6699-11CF-B70C-00AA0060D393`;
- 25 com `FCFB3D22-A0FA-1068-A738-08002B3371B5`;
- outros GUIDs de runtime e bibliotecas ainda sem classificação.

Esses grupos ficam fora da contagem ADO até identificação individual.

## 8. Fontes técnicas

- `Connection15` e vtable: https://sources.debian.org/src/mingw-w64/12.0.0-5/mingw-w64-headers/include/adoint_backcompat.h/ (linhas 5057–5175).
- `Recordset15` e vtable: mesmo header (linhas 5686–5875).
- `Command15` e vtable: mesmo header (linhas 4626–4707).
- `Fields15`, `Fields20`, `ADOFields`: mesmo header (linhas 6789–6937).
- `_Parameter` e `Parameters`: mesmo header (linhas 6941–7077).
- `ADOProperties`: mesmo header (linhas 7134–7158).

## 9. Próxima sequência prioritária

- Rastrear o ponto único de configuração `ConnectionString`/`Provider`, com quaisquer credenciais ou segredos omitidos dos relatórios.
- Agrupar os procedimentos ADO por tabela/SQL e relacionar cada `Command15.Execute` ao BSTR e aos parâmetros efetivos.
- Identificar os GUIDs não ADO restantes, separando runtime VB6, controles ActiveX e interfaces customizadas.

## 10. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
