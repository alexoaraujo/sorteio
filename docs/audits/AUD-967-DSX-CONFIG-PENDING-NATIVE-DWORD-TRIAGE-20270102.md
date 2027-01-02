# AUD-967 — Triagem nativa dos quatro comandos DSX de configuração pendentes

Data: 2027-01-02
Branch: `reconstruction/vb6-source-parser-20261230`
Fonte comparativa: `origin/decompiler`, inventários `DSX_PENDENTES_PRIORIDADE_V2.csv`, `DSX_PENDENTES_EVENTSINK_V3.csv`, `DSX_SEM_RECORDSET_V2.csv`, `DE_PENDING_DWORD_SCAN.csv` e `DE_PENDING_DWORD_TRIAGE.csv`.
Binário: `Sorteio.exe`, SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.

## 1. Distribuição dos 23 comandos pendentes

A matriz `DSX_PENDENTES_PRIORIDADE_V2.csv` classifica 23 comandos: 11 `P1_receiver_descriptor`, 3 `P2_independent_binder` e 9 `P3_name_and_event`. Os quatro comandos de configuração deste exame (`0x46D`, `0x4E6`, `0x4E8`, `0x556`) são todos P3. Nos quatro, `recordset_id=FFFFFFFF`, sem descritor, ControlInfo ou object offset de Recordset; o inventário de eventos os mantém `pending_designer_call` / `no_recordset_declared`.

## 2. Resultados do scan de DWORD e triagem de contexto

| CommDispId | Comando | Ocorrência | Classificação | Conclusão |
|---|---|---|---|---|
| `0x46D` | `qryAtuConfigRodadRES` | `004292FD` | `embedded_dsx` | Registro de metadados DSX, não callsite. |
| `0x4E6` | `qryAtuConfigGeralPreVenda` | `0042A3B3` | `embedded_dsx` | Registro de metadados DSX, não callsite. |
| `0x4E8` | `qryAtuConfigGeralRodada` | `0042A7A1` | `embedded_dsx` | Registro de metadados DSX, não callsite. |
| `0x4E8` | `qryAtuConfigGeralRodada` | `004D2425` | `jcc_rel32`, destino `004D2911` | O valor `0x4E8` é o displacement da instrução condicional `0F 85 E8 04 00 00`; não é CommDispId passado a um método nem destino de CALL. Excluir como falso positivo. |
| `0x556` | `qryAtuConfigRodada` | `0042B6E9` | `embedded_dsx` | Registro de metadados DSX, não callsite. |
| `0x556` | `qryAtuConfigRodada` | `00419CBC` | `pre_native_inventory_unresolved` | Contexto de dados sem semântica/callsite demonstrado; manter não resolvido, não promover. |

Nenhuma dessas ocorrências fornece uma chamada nativa confirmada para os quatro comandos. Em particular, a ocorrência de `0x4E8` em `004D2425` é uma colisão numérica com o deslocamento relativo de um Jcc, e não uma chamada do `qryAtuConfigGeralRodada`.

## 3. Correlação com AUD-965 e AUD-966

- AUD-965 demonstra a correspondência entre contagem de placeholders SQL e registros serializados de parâmetros, mas não recupera caller.
- AUD-966 demonstra que `frmConfigGeralRodada.cmdAtualizar` já tem caminho independente: SQL dinâmico de 13 atribuições enviado a `Connection15.Execute` (`0047CC08`). A sobreposição parcial com `qryAtuConfigGeralRodada` não resolve o callsite DSX.
- AUD-967 acrescenta a triagem contextual dos DWORDs e exclui o falso positivo `004D2425`.

## 4. Próxima prioridade revisada

1. Para P1, correlacionar os 11 descritores/ControlInfo/object offsets com getters de objetos e eventos, mantendo a distinção entre presença de Recordset e execução efetiva.
2. Para P2, aprofundar os três binders independentes (`0x3F3`, `0x46F`, `0x57A`) e reconciliar seus contratos ADO com o designer; o vínculo textual/SQL não torna os contratos equivalentes.
3. Para P3, investigar `0x46D`, `0x4E6`, `0x4E8`, `0x556` e os cinco restantes por eventos, dispatches indiretos e referências de objeto; continuar sem callsite confirmado até surgir evidência de instrução de chamada e fluxo de receptor.

## 5. Limitações

A ausência de CALL direto no corpus pesquisado não prova código morto. O scan de DWORD é uma triagem de candidatos, não análise completa de aliases, CFG, ponteiros ou todos os dispatches. Nenhum binário, COM, aplicação, provider ou banco foi executado; nenhum SQL/DML foi emitido. Não houve alteração dos artefatos não rastreados.
