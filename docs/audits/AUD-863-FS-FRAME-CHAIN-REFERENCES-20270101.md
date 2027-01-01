# AUD-863 — Referências FS e slot de frame candidato

## Objetivo
Inventariar referências ao segmento FS e ao slot EBP-0x14 no intervalo correlacionado de cmdImprimir_Click.

## Motivação
AUD-862 observou leitura de [EBP-0x14] no epílogo e escrita em FS:0 em 004DA9D9. AUD-863 procura todas as referências sintáticas a FS e ao slot selecionado, sem presumir sua função.

## Escopo
Intervalo inicial 0x4DA960–0x4DA9F0. O slot -0x14 é uma hipótese de rastreamento derivada do inventário de frame anterior.

## Limitações
Não reconstrói a cadeia SEH completa nem identifica handler, duração ou semântica de runtime. Não confunde presença de FS:0 com prova suficiente de um modelo de exceção específico.
