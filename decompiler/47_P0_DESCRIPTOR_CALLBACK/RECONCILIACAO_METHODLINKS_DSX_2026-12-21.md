# Continuidade da engenharia reversa — reconciliação MethodLinks e DSX

Data: 2026-12-21  
Branch de trabalho: `codex/p0-descriptor-provenance-20261216-v12`  
PR relacionado: #18  
PE de referência: `Sorteio.exe`, blob SHA-1 `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`.

## 1. Objetivo

Separar três conjuntos de evidência que aparecem próximos nos relatórios, mas não representam a mesma coisa:

1. MethodLinks de inicialização do DataEnvironment;
2. candidatos de slots absolutos do designer/objeto;
3. chamadas de comandos DSX e binders ADO independentes.

A separação evita promover um endereço de slot apenas porque outro MethodLink ou outro evento COM foi confirmado.

## 2. MethodLinks do DataEnvironment — dois destinos estáticos verificados

`DE_METHODLINKS_VERIFICADOS.csv` contém dois registros:

| Link | Thunk | Destino | Estado |
|---|---|---|---|
| `0040F1A8` | `0040F878` | `0047ACD0` | bytes do thunk e destino verificados; slot-base continua candidato |
| `0040F1AC` | `0040F885` | `0047B890` | bytes do thunk e destino verificados; slot-base continua candidato |

Os bytes registrados para os thunks são `E953B40600` e `E906C00600`. O arquivo marca ambos `verified=true`, mas também registra `slot_status=candidate_base`. Logo, a verificação é do encadeamento link → thunk → destino, não da base de slots que os produziria.

O arquivo de rescan mantém três ocorrências brutas de instruções indiretas:
- `0048D845`: candidato `+6FCh`;
- `004D9256`: candidato `+6F8h`;
- `004D930C`: candidato `+6FCh`.

Todas estão marcadas `raw_candidate_not_DE_confirmed`. Portanto, não há prova de que esses receptores sejam a instância/base do designer do DataEnvironment.

A revisão de evento do DataEnvironment descreve separadamente um sink com slot de evento `+1Ch`, cujo thunk aponta para o destino nativo `0047ACD0`. Esse slot de evento não deve ser confundido com os candidatos absolutos `+6F8h/+6FCh`. A própria revisão recomenda rastrear a branch de criação do designer e sua montagem de vtable.

## 3. MethodLinks em escala maior — cobertura e limites

`VALIDACAO_METHODLINKS_RUNTIME.json` registra, para sua base de código indicada:

- 81 links;
- 75 destinos JMP e 6 links não-JMP;
- 142 entradas, 132 cobertas;
- 53 módulos e 8 classes;
- 3 slots prioritários e 6 callsites prioritários;
- 58 aliases pendentes;
- `abi_verified=false`;
- `compiled=false`, `executed_vb6=false`, `probe_executed=false`, `executed_original_pe=false`;
- zero casos certificados.

Isso é uma validação estrutural estática e um fixture separado; não é prova de ABI, de identidade de receptores, nem execução do VB6 original. O valor `methodlinks_base_proven=false` no relatório P0 atual permanece coerente com esses limites: a base específica exigida pelo P0 ainda não foi estabelecida.

## 4. Cobertura DSX — reconciliação exata

`DSX_CALL_COVERAGE.csv` contém 34 comandos no inventário atual:

- 11 comandos com pelo menos um callsite corroborado estaticamente;
- 23 sem callsite corroborado no scan atual.

A soma de callsites registrados nas 11 linhas corroboradas é 32. Isso coincide com o relatório de validação de indiretas, que declara 11 comandos confirmados e 32 sites confirmados. A lista de 23 itens em `DSX_PENDENTES_EVENTSINK_V3.csv` também tem exatamente 23 registros, todos com estado `pending_designer_call`.

Os 11 comandos com sites corroborados são:

| DISPID | Comando | Sites |
|---|---|---|
| `03FE` | `qryNRodadaAtual` | 2 |
| `0434` | `qryCartelasRodada` | 2 |
| `0448` | `qryJogadoresBaterLinha` | 2 |
| `044E` | `qryJogadoresBaterBingo` | 2 |
| `0458` | `sp_IniciarVenda` | 1 |
| `04AC` | `qryCadConfigGeralRodada` | 2 |
| `04D6` | `qryBuscaJogoRodada` | 11 |
| `04DC` | `qryBuscaCadJogada` | 6 |
| `04F1` | `qryAtuJogoRodadaAtual` | 1 |
| `052F` | `qryBuscaValoresRodada` | 2 |
| `0581` | `sp_AtuConfigRodadaEmVenda` | 1 |

O estado `corroborated_static` significa que os callsites foram associados estaticamente no PE e no mapa correspondente. Não implica execução do comando, validade dos parâmetros em runtime ou equivalência completa do designer.

## 5. Os 23 comandos pendentes

Os 23 registros de `DSX_PENDENTES_EVENTSINK_V3.csv` continuam pendentes de callsite do designer. A classificação de prioridade separa:

- P1 — há descriptor/ControlInfo/offset de objeto e falta provar o receptor/callsite;
- P2 — há binder independente ou nome em BSTR, mas falta a chamada do designer;
- P3 — há nome/evento sem uma cadeia de receptor suficiente.

Esses dados fornecem uma ordem de trabalho, não autorizam inferir que o comando é executado. Em especial, nomes ASCII/UTF-16 no DSX, ControlInfo ou BSTR são metadados; não são, isoladamente, uma chamada.

## 6. Achados que não devem ser misturados

- Os dois MethodLinks verificados são links do DataEnvironment; não validam os slots absolutos candidatos do designer.
- O evento sink com slot `+1Ch` é uma rota de evento específica; não valida os slots `+6F8h/+6FCh`.
- Os 32 callsites DSX corroborados são chamadas ADO mapeadas; não resolvem os 23 eventos do designer que ainda faltam.
- As quatro rotas ADO independentes identificadas em revisão anterior não devem ser somadas à cobertura DSX.
- O fato de o PE conter um nome de comando não prova execução nem ausência de caminhos dinâmicos.

## 7. Próximas tarefas ordenadas

1. Para os candidatos `+6F8h/+6FCh`, identificar a criação do objeto receptor e provar a base de vtable por cadeia de inicialização, sem usar apenas os bytes `FF90/FF91`.
2. Rastrear o caminho da branch de criação do designer indicada na revisão anterior, separando a vtable BASIC_CLASS da vtable específica do designer.
3. Para os 23 pendentes P1, fechar primeiro o receptor usando descriptor + ControlInfo + offset + callsite, depois os parâmetros.
4. Para os pendentes P2, provar o uso do binder independente e a ligação do nome BSTR ao receptor.
5. Para os P3, localizar callsites e eventos sem presumir execução com base no nome.
6. Atualizar os CSVs e validadores somente quando houver nova aresta binária verificada; manter a contagem 11/32 e 23 pendentes até lá.

## 8. Estado consolidado

| Área | Estado |
|---|---|
| Dois MethodLinks link → thunk → destino | corroborados estaticamente |
| Base absoluta `+6F8h/+6FCh` do designer | candidata, não confirmada |
| Slot de evento DataEnvironment `+1Ch` | corroborado em revisão própria |
| ABI geral dos MethodLinks | não verificada |
| Aliases de MethodLinks pendentes | 58 |
| Comandos DSX no inventário | 34 |
| Comandos DSX com callsites | 11 |
| Call sites DSX corroborados | 32 |
| Comandos DSX pendentes | 23 |
| Gates P0 de identidade/alias/callback/COM/stream | permanecem abertos |

Não foram executados binários, VB6, COM, ADO ou SQL. Nenhum arquivo executável foi modificado.
