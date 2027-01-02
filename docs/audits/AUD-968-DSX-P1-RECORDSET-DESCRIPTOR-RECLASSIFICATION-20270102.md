# AUD-968 — Reclassificação dos descritores P1: Recordset metadata versus Command receiver

Data: 2027-01-02
Branch de trabalho: `reconstruction/vb6-source-parser-20261230`
Branch de referência: `origin/decompiler`; PE blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`; DSX blob `cb29b8f2043ce0500117d80394c4c1df02243f5a`.

## 1. Correção semântica da prioridade P1

A matriz `DSX_PENDENTES_PRIORIDADE_V2.csv` classifica 11 comandos como `P1_receiver_descriptor`. O cruzamento com `DE_DESCRIPTOR_XREF_FULL.csv`, `DE_DESCRIPTOR_RUNTIME.csv`, `DE_CONTROLINFO_EVENT_TABLE.csv` e `DE_EVENTSINK_DESCRIPTOR_TEMPLATES.csv` demonstra que esses endereços são descritores de Recordsets/metadata EVENT_SINK associados ao DataEnvironment, não evidência de um receptor Command15 nem de execução do comando DSX.

A classificação recomendada é `P1_recordset_descriptor_metadata` (prioridade alta para rastrear o objeto Recordset e suas referências), não `P1_command_receiver`. Os 11 descritores têm ponteiros forward/back/owner consistentes e compartilham owner `0040EDDC` e os sete thunks EVENT_SINK. Porém, cada linha tem `count=0`, tabela local `00000000`, status `no_local_event_entries`, e o xref mantém `metadata_verified_no_execution_site`.

## 2. Os 11 descritores correlacionados

| Command DSX | Recordset | Recordset ID | Offset | ControlInfo | Descriptor |
|---|---|---:|---:|---:|---:|
| `qryVerBolaSorteada` | `rsqryVerBolaSorteada` | `0x433` | `0x44` | `0040EF00` | `0040F300` |
| `qryBuscaConfigRodada` | `rsqryBuscaConfigRodada` | `0x517` | `0x74` | `0040F0E0` | `0040F6D4` |
| `qryVerStatusRodada` | `rsqryVerStatusRodada` | `0x47D` | `0x70` | `0040F0B8` | `0040F680` |
| `qryCadConfigGeralPreVenda` | `rsqryCadConfigGeralPreVenda` | `0x53B` | `0x6C` | `0040F090` | `0040F62C` |
| `qryBuscaVlConfigRodadaGeral` | `rsqryBuscaVlConfigRodadaGeral` | `0x4C9` | `0x68` | `0040F068` | `0040F5D8` |
| `qryCadTipoJogada` | `rsqryCadTipoJogada` | `0x4CC` | `0x64` | `0040F040` | `0040F584` |
| `qryCadJogoRodadaAtual` | `rsqryCadJogoRodadaAtual` | `0x4D5` | `0x60` | `0040F018` | `0040F530` |
| `sp_ProvaveisCartelas_OLD` | `rssp_ProvaveisCartelas_OLD` | `0x58E` | `0x5C` | `0040EFF0` | `0040F4DC` |
| `qrySeleJogadorPreVenda` | `rsqrySeleJogadorPreVenda` | `0x512` | `0x58` | `0040EFC8` | `0040F488` |
| `qryAchaVlArrecRodada` | `rsqryAchaVlArrecRodada` | `0x52D` | `0x54` | `0040EFA0` | `0040F434` |
| `qrySeleTodasCartelas` | `rsqrySeleTodasCartelas` | `0x537` | `0x50` | `0040EF78` | `0040F3E0` |

O descritor `0040F3B0` do próprio `DataEnvironment` tem um evento declarado (`count=1`, event id `FFFFFFFA`, member `60030000`); ele não deve ser transferido para qualquer dos 11 Recordsets, cujos contadores permanecem zero.

## 3. Registro EVENT_SINK

- Os 11 descritores repetem o owner `0040EDDC` e os thunks `0040CBCA`, `0040CBD0`, `0040CBD6`, `0040CC00`, `0040CC06`, `0040CC0C`, `0040CC12`.
- As importações verificadas são `EVENT_SINK_QueryInterface`, `EVENT_SINK_AddRef`, `EVENT_SINK_Release`, `Zombie_GetTypeInfoCount`, `Zombie_GetTypeInfo`, `EVENT_SINK_GetIDsOfNames` e `EVENT_SINK_Invoke`.
- `DE_EVENTSINK_DESCRIPTOR_TEMPLATES.csv` rotula explicitamente cada template como `event_sink_metadata_not_command_receiver`.
- O estudo de registration/QI valida sete stores de tabelas e sete importações, mas não recupera a origem do bloco GUID nem a classe concreta do sink. Não promove o dispatch slot `+0x30`, o bloco GUID ou o helper `660EA9C1` a semântica comprovada.

## 4. Push scan e limites

`DE_PENDING_PUSH_SCAN.csv` contém 34 linhas (IDs primários e alternativos) com `raw_push_hits=0`. Isso só informa que o padrão de push imediato pesquisado não apareceu; não exclui Command access por aliases, dispatch indireto, nomes construídos ou outro padrão de chamada. Os cinco binders conhecidos continuam sendo caminhos ADO independentes com seus próprios contratos; não os confundir com estes 11 metadados Recordset.

## 5. Próximo passo técnico corrigido

1. Rastrear usos dos offsets DataEnvironment `+0x44..+0x74` por load/store e chamadas que recebam o Recordset como receiver, não apenas procurar o DISPID numérico em push.
2. Investigar `EVENT_SINK_Invoke` e o dispatch slot da estrutura de registration sem assumir que seja Command15.
3. Manter os quatro comandos P3 de configuração (AUD-967) separados dos 11 descritores Recordset.
4. Preservar as categorias: metadata comprovada, callsite confirmado, binder ADO independente e ausência de evidência no corpus.

## 6. Limitações

A evidência é estática, derivada dos CSVs e das janelas PE/registration já validadas na branch de referência. Não houve execução do EXE, VB6, COM, TypeLib, provider ou banco. `metadata_verified_no_execution_site` não é sinônimo de dead code. Esta auditoria reclassifica a semântica da prioridade P1; não declara resolvidos os 11 comandos.
