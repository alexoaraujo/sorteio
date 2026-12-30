# AUD-525 — Pseudocódigos das entradas adjacentes a MethCallEngine e ProcCallEngine

Data: 2026-12-30
Branch: docs/aud-242-form-descriptor-20261228
Run histórico: 49293726999
Commit analisado: d23aaa6d54d61f6251a31ac4d05388aa43e60f63

## Objetivo

Inspecionar pseudocódigos preservados das entradas de função imediatamente posteriores a MethCallEngine e ProcCallEngine, para evitar atribuir ao helper indisponível instruções que pertencem a uma entrada separada.

## Entradas e pseudocódigos

### Região de MethCallEngine

O índice registra:
- MethCallEngine em 103c99;
- próxima entrada em 103ca7.

O pseudocódigo preservado para 103ca7 (pseudocode/103ca7.c, shard 5) é:
- recebe param_1;
- compara param_1 com ExceptionList;
- se forem diferentes, chama FUN_66103ccf;
- executa chamada indireta por ponteiro em param_1 + 8;
- o Ghidra registra aviso de jumptable não recuperada e trata o salto indireto como chamada.

Este pseudocódigo pertence à entrada 103ca7, não à entrada unavailable 103c99. Não usar seu conteúdo como substituto do corpo de MethCallEngine.

### Região de ProcCallEngine

O índice registra:
- ProcCallEngine em fd05d;
- próxima entrada em fd40a.

O pseudocódigo preservado para fd40a (pseudocode/fd40a.c, shard 10) contém:
- teste de bit 0x8000 em campo de stack;
- chamada indireta por ponteiro em objeto/estrutura apontada por EBP+8;
- chamadas FUN_660fd50b, FUN_660da47e ou FUN_6601b0f4 conforme condições;
- gravação de campos em estrutura apontada por variável local.

Este pseudocódigo pertence à entrada fd40a, não é o corpo de ProcCallEngine. Não atribuir essas operações à função unavailable fd05d.

## Relação com o salto MethCallEngine -> fd06c

O destino fd06c está entre a entrada fd05d e a próxima entrada fd40a no índice. O pseudocódigo de fd40a começa somente em fd40a e não esclarece o bloco fd06c. O pseudocódigo de 103ca7 também não explica a transferência de 103ca2 para fd06c.

Assim, a hipótese de que MethCallEngine transfere controle para uma região do corpo de ProcCallEngine permanece plausível, mas não confirmada por limites de corpo ou disassembly do destino.

## Interpretação

1. Os pseudocódigos de funções adjacentes não podem ser confundidos com o pseudocódigo das entradas unavailable.
2. A chamada indireta em 103ca7 e em fd40a mostra que o runtime contém dispatch indireto em outras funções próximas, mas não prova que os dois helpers indisponíveis executem o mesmo mecanismo.
3. O aviso de jumptable não recuperada em 103ca7 reforça que o export histórico não resolveu todos os destinos computados.
4. Não há base para atribuir os campos/flags observados a estruturas COM, descriptors VB6 ou eventos de formulário.

## Próximas ações seguras

1. Se houver disassembly bruto preservado no projeto, extrair apenas o intervalo 103c99–103cb0 e fd05d–fd420, mantendo offsets e bytes.
2. Recuperar limites de corpo e referências de fluxo para determinar se fd06c pertence ao corpo de ProcCallEngine.
3. Não usar pseudocódigo de entradas adjacentes como preenchimento das funções unavailable.
4. Em nova extração autorizada, capturar mensagens e estado do decompilador para as duas entradas, mantendo o checkpoint histórico imutável.

## Limites

- Foram lidos somente pseudocódigos .c dos shards históricos.
- Nenhum workflow foi repetido; nenhum Ghidra foi iniciado.
- Nenhum PE, DLL, OCX ou ActiveX foi executado/carregado.
- Nenhum banco foi acessado.
- Nenhum código VB6, C# ou Python foi alterado.
- Nenhuma escrita foi feita em decompiler ou main.

## Conclusão

Os pseudocódigos preservados das entradas 103ca7 e fd40a são de funções distintas, adjacentes às duas entradas unavailable. Eles mostram chamadas indiretas e manipulação de estado, mas não resolvem os corpos de MethCallEngine ou ProcCallEngine nem confirmam o destino fd06c como parte de ProcCallEngine.
