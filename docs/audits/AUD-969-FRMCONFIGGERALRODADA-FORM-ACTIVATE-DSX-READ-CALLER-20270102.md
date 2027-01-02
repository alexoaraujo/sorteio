# AUD-969 — Caller DSX de leitura da configuração em frmConfigGeralRodada.Form_Activate

Data: 2027-01-02
Branch: `reconstruction/vb6-source-parser-20261230`
PE: `Sorteio.exe` SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`
DSX: blob SHA-1 `cb29b8f2043ce0500117d80394c4c1df02243f5a`.

## 1. Sequência nativa em Form_Activate (entry `0047D770`)

| VA | Evidência | Interpretação estática |
|---|---|---|
| `0047D83B` | compara global `004DC064` com zero | testa cache/objeto DataEnvironment. |
| `0047D844` | se Nothing, `__vbaNew2(004DC064, 0040EDDC)` | cria/obtém o objeto DataEnvironment pelo ObjectInfo conhecido. |
| `0047D86A..0047D883` | empilha DISPID `0x558`, receiver `004DC064`, output `var_44`; chama `__vbaLateIdCallLd` | lê o membro Recordset `rsqryCadConfigGeralRodada` (correlação `DSX_CALLS_CORROBORADOS.csv`). |
| `0047D88D` | `__vbaCastObjVar` | converte o Variant retornado em objeto para uso tipado. |
| `0047D8C7` | `Recordset15.State`, slot `+0xDC` | testa estado do Recordset. |
| `0047D92D` | `Recordset15.Close`, slot `+0x80` | fecha o Recordset anterior se o estado não for zero. |
| `0047D97B..0047D9AA` | testa/recria global `004DC064` | garante o DataEnvironment para a chamada seguinte. |
| `0047D9AA..0047D9BA` | empilha zero argumentos e DISPID `0x4AC`; chama `__vbaLateIdCall` | invoca o comando DSX `qryCadConfigGeralRodada`. |

## 2. Contrato DSX confirmado

O registro `DSX_COMANDOS_COMPLETO.csv` associa:

- Command: `qryCadConfigGeralRodada`
- Command DISPID: `0x4AC`
- Recordset: `rsqryCadConfigGeralRodada`
- Recordset DISPID: `0x558`
- ControlInfo: `0040EF28`
- SQL literal: `SELECT * FROM Rodada_Config`
- Placeholders: zero

`DE_CONTROLINFO.csv` localiza o Recordset em `0040EF28`, com object offset `+0x48`, e descriptor `0040F354`. O par de callsites `0047D883`/`0047D9BA` aparece em `DSX_CALLS_CORROBORADOS.csv`, com o mesmo receiver global `004DC064`.

## 3. Distinção essencial dos comandos UPDATE

Este comando de leitura `qryCadConfigGeralRodada` (`0x4AC`) não é `qryAtuConfigGeralRodada` (`0x4E8`). O primeiro tem `SELECT * FROM Rodada_Config`, Recordset associado e zero parâmetros. O segundo tem `UPDATE Rodada_Config SET ...` com 11 parâmetros e `recordset_id=FFFFFFFF`; continua sem callsite corroborado.

O handler `cmdAtualizar_UnknownEvent_9` (`0047BCB0`) é outro caminho: constrói SQL dinâmico com 13 atribuições e chama `ADODB.Connection.Execute` em `0047CC08` (AUD-966). Portanto, três operações devem permanecer separadas:

1. `Form_Activate` -> DSX `qryCadConfigGeralRodada` -> SELECT do Recordset;
2. `cmdAtualizar` -> SQL dinâmico de 13 campos -> `Connection.Execute`;
3. DSX `qryAtuConfigGeralRodada` -> UPDATE de 11 parâmetros -> caller ainda não localizado.

## 4. Implicações para reconstrução

- O caminho de leitura da tela está mais bem definido: getter do Recordset, State/Close condicional e invocação do comando sem argumentos.
- O DSX fornece um SELECT sem filtro; não adicionar `WHERE`, parâmetros ou filtro por rodada sem evidência adicional.
- A relação de `Form_Activate` com o comando de leitura é confirmada por endereço/callsite e metadados DSX, não apenas por semelhança de nomes.
- A associação do UPDATE de 11 parâmetros ao botão continua não demonstrada. Não substituir o SQL dinâmico observado por um `Command.Execute` reconstruído.

## 5. Limitações

A análise é estática. Não houve execução do formulário, criação real de COM, leitura de banco ou execução do SELECT/UPDATE. O comportamento do provider e o conteúdo efetivo do Recordset permanecem desconhecidos. O listing `frmConfigGeralRodada.frm` não rastreado foi apenas lido; não foi incluído no commit.
