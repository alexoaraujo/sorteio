# AUD-817 — Inventário de slots VARIANT passados a __vbaFreeVarList

Data: 2026-12-31  
Escopo: decodificação das instruções LEA/PUSH em todos os callsites do helper, identificando os endereços dos slots VARIANT passados ao export.  
Método: análise estática do dump; nenhuma execução ou carregamento de binários/COM.

## Proveniência

- Fonte: `decompiler/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_A_3.txt`.
- Branch da fonte: `audit/dbbingo-origem-2004-20261215`.
- Blob SHA-1: `9ba3bf684baa6ad6703d36af49556887785a3179`.
- IAT: `0040104C` → `__vbaFreeVarList`.
- Export resolvido por AUD-814: ordinal 245, VA `0x661072A2`.

## Resultado

- Call sites examinados: 51.
- Argumentos-pontes decodificados: 253.
- Todos os endereços de origem são LEA EBP-relative: 253/253.
- Deslocamentos EBP-relative distintos no conjunto: 42.
- Todos os deslocamentos observados são múltiplos de 16, consistentes com slots de 16 bytes (tamanho usual de VARIANT): não.

**Importante:** os 42 deslocamentos distintos são valores relativos a frames de procedimentos potencialmente diferentes. Não representam 42 variáveis globais nem provam que o mesmo deslocamento em dois procedimentos seja a mesma variável. O dump consultado não contém neste passo uma delimitação de função suficiente para agrupar com segurança todos os callsites por procedimento.

## O que foi estabelecido

Cada ponteiro é formado por uma instrução `LEA reg,[EBP+disp]` seguida imediatamente por `PUSH reg`. O CSV registra a ordem dos argumentos como recebidos pelo helper (ordem inversa à sequência de PUSH), o registrador usado, endereços das instruções e slot frame-relative decodificado.

A correlação com AUD-814 indica que cada endereço é um ponteiro para um slot VARIANT processado pelo helper interno `0x660FEA4C`. A ABI de lista (count, ptr1, ptr2, ...) e a limpeza de pilha pelo caller estão reconciliadas em AUD-814/AUD-816.

## Limites da conclusão

Este inventário identifica endereços dos slots, não o conteúdo dos VARIANTs. Ainda não classifica VARTYPE, origem de valor, atribuições, aliasing, vida útil ou recurso liberado em cada caminho. Não infere nomes de variáveis VB6 nem semântica de negócio. Para isso, é necessário reconstruir limites de procedimentos e rastrear cada slot desde sua inicialização até o callsite, respeitando fluxo de controle e reutilização de stack slots.

## Artefato por argumento

`decompiler/15_SORTEIO_EXE/03_CONTRATOS/DE_FREEVARLIST_VARIANT_SLOTS.csv` contém 253 registros (um por ponteiro de slot passado), com callsite, índice de argumento, LEA/PUSH e endereço frame-relative.

## Próxima etapa

Identificar limites de procedimento e blocos básicos ao redor dos 51 callsites; agrupar deslocamentos por frame; em seguida fazer rastreamento def-use dos slots candidatos e classificar VARTYPE somente quando as instruções de escrita/leitura sustentarem a conclusão.
