# MARCO05 P0-v7 — plano de rastreio das origens normalizadas e do stream

Data: 2026-12-19  
Baseline: evidência v6, commit de origem `f40b76cfb4da5b518c538308c5abd7815392584e`

## Baseline não repetido

O artefato v6 já foi recuperado e lido independentemente no turno anterior. O validador v6 confirma estaticamente 12 locks, 3 janelas, 12 registros brutos, 2 origens normalizadas, 2 sites de copyback IStream e 23 comandos DSX pendentes. O artefato de CI v6 é um resumo JSON; não contém o readback integral de instruções/pseudocódigo. Não repetir v2–v6 como se fossem novas descobertas.

## Trilhas prioritárias

### V7-A — origens normalizadas

- Origem A: metadata `004131D8`, derivada do registro `004131A0`.
- Origem B: metadata `00413308`, derivada do registro `004132D0`.
- Resolver usos de ambos os ponteiros e suas referências indiretas até os consumidores candidatos `66008A7E` e `6606DA5B`.
- Em cada aresta registrar instrução, operandos, bloco básico, função proprietária, origem do valor e transformação aplicada. Não considerar mera proximidade de endereço como fluxo de dados.

### V7-B — contexto e argumentos

- Investigar `6605B60F`, `6605A11F` e `6605A310` em conjunto com a prova já documentada em README.
- Preservar a distinção entre arg5 recebido, eventual arg5 substituído por `6605B589`, e a célula de saída. O acesso indireto `[EDX+14h]` em `6605A310` não identifica sozinho a interface nem o alvo final.
- Resolver os produtores de arg3 e arg5, incluindo caminhos alternativos e estados de saída nula/não nula.

### V7-C — stream e loader

- Investigar o anchor `004283EC` contra o loader original de MSDERUN, seguindo o ponteiro `+48h` do registro startup `0040D8FC`.
- Correlacionar produtor do stream, objeto IStream, chamada de cópia e consumidor do buffer. Os sites de copyback em MSVBVM60 (slots `+1Ch` e limpeza `+08h`) não identificam por si só o produtor do stream do Sorteio.

### V7-D — MethodLinks

- Testar candidatos `+6F8` e `+6FC` com leitura de estrutura, base concreta, escritores e consumidores. Não promover `MethodLinks base` sem uma cadeia de proveniência observável.

## Saídas exigidas

- locks de bytes e instruções por endereço;
- CFG/callsites e pseudocódigo das funções envolvidas;
- tabela de def-use com origem, destino, instrução e tipo de referência;
- rastreio separado de alias/ponteiros indiretos;
- validação reproduzível contra os binários originais pinados;
- relatório de limitações e contadores.

## Critérios de promoção

Só contar como chamada DSX confirmada quando existir callsite real e receptor/argumentos coerentes com a tabela de cobertura. Só fechar objetivo 6 quando o receptor efetivo e o destino do slot `+14h` estiverem demonstrados por cadeia de dados e controle. Objetivo 7 requer ainda vínculo do recurso/stream ao produtor original MSDERUN. Manter as 23 entradas pendentes até prova individual.

## Estado após planejamento

- 23 DSX pendentes; 0 novas chamadas confirmadas.
- `actual_descriptor_receiver_proven=false`.
- `actual_callback_target_proven=false`.
- `descriptor_stream_producer_confirmed=false`.
- `methodlink_base_confirmed=false`.
- objetivos 6 e 7 permanecem OPEN.

Este é um plano de análise para v7, não um resultado de execução nem uma conclusão semântica nova.
