# AUD-840 — Decomposição estrutural dos procedimentos

**Data:** 2026-12-31  
**Branch:** reconstruction/vb6-source-parser-20261230  
**Base:** AUD-834, AUD-835, AUD-837 e AUD-839.

## Objetivo

Converter o listing lexical dos seis procedimentos prioritários em blocos de pseudocódigo rastreáveis, identificando labels, desvios condicionais, GoTo, fluxo sequencial, terminações, chamadas lexicais e destinos de atribuições observáveis.

## Procedimentos

- cmdChecaInconsistencia_UnknownEvent_9 — 00493D60–00494A40
- cmdProcessar_UnknownEvent_9 — 00494DD0–00496850
- cmdVisualizar_UnknownEvent_9 — 00496850–004975C0
- grd_UnknownEvent_14 — 0049A3F0–0049A830
- Proc_10_16_49BB10 — 0049BB10–0049E0A0
- Proc_10_17_49E0A0 — 0049E0A0–0049EC60

## Método e limites

O script tools/vb6_procedure_decomposition.py separa blocos a partir de labels loc_ e mapeia apenas destinos de GoTo encontrados no próprio procedimento. Desvios sem label correspondente permanecem em unresolved_branch_targets. Resume fica sem destino inferido e é registrado em unresolved_resume_blocks.

As arestas são de estrutura lexical do pseudocódigo, não equivalem ao CFG do assembly AUD-835. As condições são preservadas sem interpretação semântica. Chamadas e atribuições são tokens textuais; não são efeitos runtime comprovados. On Error/Resume não são modelados como grafo completo de exceções.

## Artefatos automatizados

- AUD-840-PROCEDURE-STRUCTURAL-DECOMPOSITION.json
- AUD-840-PROCEDURE-BLOCKS.csv
- AUD-840-PROCEDURE-STRUCTURAL-DECOMPOSITION.md

O workflow executa testes unitários, gera os três artefatos e os publica junto ao inventário do parser.

**Status:** decomposição estrutural reproduzível dos seis procedimentos; ainda não é fonte VB6 canônica nem código executável.
