# AUD-311 — Mapa global dos pontos ADO Connection.Execute e Command.Execute

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Base de interfaces:** ADO 2.x, header mingw-w64 `adoint_backcompat.h`.

## 1. Resultado

A varredura global identificou 40 chamadas virtuais de execução ADO, cada uma seguida por verificação HRESULT:
- `Connection15.Execute` (offset vtable `0x40`): **17** chamadas;
- `Command15.Execute` (offset vtable `0x44`): **23** chamadas.

Os sites abaixo são as instruções CALL virtuais reais; o site seguinte é a chamada a `__vbaHresultCheckObj` que valida o HRESULT.

## 2. Connection15.Execute — 17 pontos

| CALL virtual | HresultCheckObj | Procedimento |
|---|---|---|
| 0047CC08 | 0047CC31 | `frmConfigGeralRodada.cmdAtualizar_UnknownEvent_9` |
| 004917FB | 00491824 | `frmProgramacao.cmdAtualizar_UnknownEvent_9` |
| 004B889D | 004B88C6 | `frmSorteioRandomico.tmrHora_Timer` |
| 004B94CE | 004B94F7 | `frmSorteioRandomico.tmrIniSorteio_Timer` |
| 004BF26A | 004BF293 | `frmSorteioRandomico.Proc_15_22_4BE0F0` |
| 004C2E63 | 004C2E8C | `frmSorteioRandomico.Proc_15_27_4C1B80` |
| 004C44A9 | 004C44D2 | `frmSorteioRandomico.Proc_15_28_4C31C0` |
| 004C5AE9 | 004C5B12 | `frmSorteioRandomico.Proc_15_29_4C4800` |
| 004C7123 | 004C714C | `frmSorteioRandomico.Proc_15_30_4C5E40` |
| 004C88BA | 004C88E3 | `frmSorteioRandomico.Proc_15_31_4C7480` |
| 004CA04A | 004CA073 | `frmSorteioRandomico.Proc_15_32_4C8C10` |
| 004CB7DA | 004CB803 | `frmSorteioRandomico.Proc_15_33_4CA3A0` |
| 004CCF6A | 004CCF93 | `frmSorteioRandomico.Proc_15_34_4CBB30` |
| 004CD6B6 | 004CD6DF | `frmSorteioRandomico.Proc_15_35_4CD2C0` |
| 004CD858 | 004CD881 | `frmSorteioRandomico.Proc_15_35_4CD2C0` |
| 004D284F | 004D2878 | `frmSorteioRandomico.Proc_15_40_4D1D50` |
| 004D6824 | 004D684D | `frmSorteioRandomico.Proc_15_45_4D64C0` |

## 3. Command15.Execute — 23 pontos

| CALL virtual | HresultCheckObj | Procedimento |
|---|---|---|
| 00493892 | 004938BB | `frmProgramacao.cmdAtualizar_UnknownEvent_9` |
| 0049FC95 | 0049FCBE | `qryBINGO.Proc_11_0_49EF10` |
| 004A08EB | 004A0914 | `qryBINGO.Proc_11_0_49EF10` |
| 004A1AE8 | 004A1B11 | `basCONST.Proc_12_0_4A11E0` |
| 004A37C3 | 004A37EC | `Rotinas.Proc_14_1_4A3230` |
| 004A3BEA | 004A3C13 | `Rotinas.Proc_14_1_4A3230` |
| 004A42EB | 004A4314 | `Rotinas.Proc_14_2_4A3EE0` |
| 004A4569 | 004A4592 | `Rotinas.Proc_14_2_4A3EE0` |
| 004A4FA6 | 004A4FCF | `Rotinas.Proc_14_3_4A4860` |
| 004A5591 | 004A55BA | `Rotinas.Proc_14_3_4A4860` |
| 004A6655 | 004A667E | `Rotinas.Proc_14_4_4A5D70` |
| 004A6E5E | 004A6E87 | `Rotinas.Proc_14_4_4A5D70` |
| 004A9CA4 | 004A9CCD | `Rotinas.Proc_14_8_4A9530` |
| 004AA270 | 004AA299 | `Rotinas.Proc_14_8_4A9530` |
| 004AA9D4 | 004AA9FD | `Rotinas.Proc_14_9_4AA570` |
| 004AAC51 | 004AAC7A | `Rotinas.Proc_14_9_4AA570` |
| 004AB3B4 | 004AB3DD | `Rotinas.Proc_14_10_4AAF50` |
| 004AB631 | 004AB65A | `Rotinas.Proc_14_10_4AAF50` |
| 004ABD94 | 004ABDBD | `Rotinas.Proc_14_11_4AB930` |
| 004AC011 | 004AC03A | `Rotinas.Proc_14_11_4AB930` |
| 004B1E01 | 004B1E2D | `frmSorteioRandomico.cmdDt_UnknownEvent_9` |
| 004B431E | 004B434A | `frmSorteioRandomico.cmdProgramacao_UnknownEvent_9` |
| 004D2C0B | 004D2C37 | `frmSorteioRandomico.Proc_15_40_4D1D50` |

## 4. Correlação com SQL já recuperado

- `frmConfigGeralRodada.cmdAtualizar`: Connection.Execute em `0047CC08`; o procedimento monta SQL por concatenação (AUD-299) e usa a rotina `RotinasSQL.Proc_3_1` no caminho de erro (AUD-297/AUD-306).
- `frmProgramacao.cmdAtualizar`: Connection.Execute em `004917FB` e Command.Execute em `00493892`; há strings DELETE/INSERT/UPDATE para `Programacao` documentadas na AUD-304.
- `frmSorteioRandomico.Proc_15_35`: duas Connection.Execute para os fragmentos de INSERT/SELECT em `Rodada_Jogadas` e UPDATE de `Rodada_Config.Vl_Acumulado` (AUD-305/AUD-307).
- `frmSorteioRandomico.Proc_15_40`: Connection.Execute para consulta de ganhadores e Command.Execute para atualização de `Jogador.Premios`, com Recordset/Parameters (AUD-305/AUD-307).
- `frmSorteioRandomico.Proc_15_27–Proc_15_34`: Connection.Execute em oito procedimentos que referenciam o prefixo `UPDATE Rodadas SET Vl_Linha = ` (AUD-304).
- `tmrHora_Timer`, `tmrIniSorteio_Timer` e `Proc_15_45`: Connection.Execute em rotinas de atualização de estado/tempo da rodada (AUD-304).

Os demais pontos estão atribuídos a procedimentos, mas a string e os parâmetros de cada chamada ainda precisam ser correlacionados individualmente.

## 5. Observações

1. `Connection.Execute` e `Command.Execute` são métodos ADO identificados pelo GUID da interface e offset da vtable, não por inferência a partir do nome do procedimento.
2. A presença de CALL virtual confirma que o código contém invocações desses métodos.
3. Os pares CALL/HRESULT check não comprovam execução real, sucesso do comando, commit ou persistência.
4. Não foram identificadas chamadas `Connection15.BeginTrans`, `CommitTrans` ou `RollbackTrans` no conjunto mapeado (AUD-309).
5. Os procedimentos `Rotinas.Proc_14_1` a `Proc_14_11` apresentam pares de chamadas `Command.Execute`, sugerindo um conjunto de rotinas parametrizadas; a query e os parâmetros de cada uma devem ser documentados separadamente.

## 6. Próxima sequência prioritária

- Mapear os BSTRs e parâmetros entregues a cada um dos 40 CALLs.
- Agrupar as rotinas `Rotinas.Proc_14_1–Proc_14_11` por tabela e operação SQL.
- Correlacionar as chamadas `Connection.Execute` dos oito procedimentos `Proc_15_27–Proc_15_34` com os valores de `Vl_Linha` e seus parâmetros.

## 7. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Nenhuma conexão real, consulta, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main` foi realizada.
