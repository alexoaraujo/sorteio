# AUD-835 — CFG e propagação conservadora de estados de pilha

**Data:** 2026-12-31  
**Branch:** \`reconstruction/vb6-source-parser-20261230\`  
**Referências:** AUD-829, AUD-832, AUD-833 e AUD-834.

## 1. Objetivo e método

Foi criado \`tools/vb6_cfg_stack_audit.py\` para construir CFGs a partir das seis listagens objdump e propagar um componente conhecido do estado ESP. A análise:
- reconhece alvos de desvios condicionais/incondicionais e fall-through contíguo;
- separa blocos básicos e constrói predecessores/sucessores;
- trata \`PUSH/POP\`, \`SUB/ADD ESP\`, \`LEA ESP\`, \`MOV EBP,ESP\`, \`MOV ESP,EBP\` e \`LEAVE\`;
- aplica as limpezas verificadas dos oito helpers, incluindo a reserva dinâmica de \`__vbaChkstk\`;
- preserva os callsites desconhecidos como termos não resolvidos;
- alarga para estado desconhecido quando entradas de uma junção têm deltas conhecidos diferentes;
- resolve o fluxo direto por iteração finita, identificando backedges de DFS.

Foi necessário corrigir o parser de objdump para juntar linhas de continuação de bytes de instruções x86 longas. Sem isso, os tamanhos das instruções ficavam truncados e os fall-throughs eram perdidos.

## 2. Métricas globais

| Indicador | Resultado |
|---|---:|
| Procedimentos | 6 |
| Blocos básicos | 408 |
| Arestas diretas | 513 |
| Junções com mais de um predecessor alcançável | 83 |
| Backedges identificados | 4 |
| Blocos alcançáveis por arestas diretas | 289 |
| Blocos sem alcançabilidade direta | 119 |
| Blocos com divergência de estado conhecido | 270 |
| Chamadas sem ABI resolvida | 555 |
| Call sites vtable confirmados | 13 |

## 3. Métricas por procedimento

| Procedimento | Blocos | Arestas | Junções | Backedges | Alcançáveis | Não alcançáveis diretamente | Conflitos ESP | Calls desconhecidos | Vtable |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| \`cmdChecaInconsistencia_UnknownEvent_9\` | 50 | 61 | 6 | 1 | 28 | 22 | 26 | 67 | 6 |
| \`cmdProcessar_UnknownEvent_9\` | 84 | 107 | 18 | 0 | 58 | 26 | 55 | 134 | 2 |
| \`cmdVisualizar_UnknownEvent_9\` | 27 | 29 | 1 | 0 | 9 | 18 | 4 | 89 | 1 |
| \`grd_UnknownEvent_14\` | 22 | 25 | 1 | 0 | 6 | 16 | 3 | 29 | 1 |
| \`Proc_10_16_49BB10\` | 205 | 270 | 57 | 3 | 185 | 20 | 182 | 191 | 1 |
| \`Proc_10_17_49E0A0\` | 20 | 21 | 0 | 0 | 3 | 17 | 0 | 45 | 2 |

## 4. Interpretação conservadora

- **Bloco sem alcançabilidade direta não significa código morto.** O CFG não resolve destinos de saltos indiretos nem cria arestas SEH/exceção a partir de registros em \`FS:[0]\`. Em particular, os 17 blocos não alcançáveis de \`Proc_10_17\` podem incluir destinos de dispatch indireto.
- **Conflito de estado não significa corrupção de pilha.** Indica que os predecessores diretos chegam com componentes conhecidos de ESP/EBP diferentes; o analisador não escolhe um caminho nem inventa um saldo.
- **Call desconhecido mantém efeito simbólico.** O delta conhecido é apenas o componente derivado de instruções e helpers auditados. A limpeza do destino vtable \`+0x38C\` continua desconhecida.
- **Quatro backedges** são os ciclos reconhecidos pelo DFS no grafo direto; não garantem que todos os loops do programa tenham sido identificados.
- **Arestas indiretas e SEH não estão completas.** O resultado é um CFG parcial e estático, não um modelo completo de execução.

## 5. Artefatos

- Script: \`tools/vb6_cfg_stack_audit.py\`.
- Testes: \`tools/tests/test_vb6_cfg_stack_audit.py\`.
- CSV resumo versionado: \`decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-835-CFG-PROCEDURE-SUMMARY-20261231.csv\`.
- JSON detalhado: \`AUD-835-CFG-STACK-20261231.json\` no artefato CI.
- CSV por bloco: \`AUD-835-CFG-STACK-20261231.csv\` no artefato CI.

A validação compara o resumo CSV versionado com os dados do JSON gerado para cada procedimento e para os totais. [GitHub Actions 53056873906](https://github.com/alexoaraujo/sorteio/actions/runs/53056873906) concluiu com sucesso, incluindo os testes CFG, geração do JSON/CSV por bloco e comparação do resumo versionado. Artefato: `18367177956`.

## 6. Próxima etapa — AUD-836

1. Resolver os destinos indiretos relevantes, em especial o slot \`+0x38C\`, com base em metadados de classe/interface, vtables e callsites.
2. Identificar saltos por tabela e destinos indiretos dos procedimentos que apresentam blocos não alcançáveis diretamente.
3. Adicionar arestas SEH/exceção quando a estrutura puder ser comprovada estaticamente.
4. Expandir a matriz ABI para os helpers ainda desconhecidos que aparecem nos 555 callsites, priorizando os que afetam ESP.
5. Reexecutar a propagação com os novos destinos/contratos e reavaliar as 270 junções com estado divergente.
6. Só então fechar a limpeza da reserva de 16 bytes e o saldo dos caminhos de 32 bytes.

**Status:** CFG direto e propagação conservadora executados para seis procedimentos; 13 chamadas vtable localizadas; ABI do destino \`+0x38C\` e arestas indiretas/SEH permanecem pendentes. Nenhum merge automático foi realizado.
