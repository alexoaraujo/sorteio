# AUD-524 — Relação de endereços entre MethCallEngine e ProcCallEngine

Data: 2026-12-30
Branch: docs/aud-242-form-descriptor-20261228
Run histórico: 49293726999
Commit analisado: d23aaa6d54d61f6251a31ac4d05388aa43e60f63

## Objetivo

Verificar a posição do destino do salto registrado em MethCallEngine em relação às entradas de função do índice Ghidra histórico.

## Evidência do índice

O functions.tsv do projeto histórico registra:
- MethCallEngine: RVA 103c99.
- Próxima entrada de função após MethCallEngine: RVA 103ca7.
- ProcCallEngine: RVA fd05d.
- Próxima entrada de função após ProcCallEngine: RVA fd40a.

O flows.tsv do shard 12 registra uma única transferência para MethCallEngine:
- origem 103ca2;
- UNCONDITIONAL_JUMP;
- destino fd06c.

O destino fd06c está numericamente após a entrada de ProcCallEngine (fd05d) e antes da próxima entrada de função listada (fd40a).

## Interpretação estritamente limitada

A posição do destino é compatível com uma transferência de controle para uma região interna do intervalo de endereços iniciado em ProcCallEngine. Isso sugere uma possível relação de thunk/alias/entrada alternativa ou salto para bloco interno, mas não prova qual delas é correta.

O índice de funções lista entradas, não limites completos dos corpos nem relações de sobreposição. O CSV de fluxos não fornece bytes, instrução assembly completa, fluxo de dados ou prova de pertencimento do destino ao corpo de ProcCallEngine. Por isso, não afirmar que MethCallEngine é um alias, wrapper ou tail-call de ProcCallEngine.

O fato de o salto ocorrer para o intervalo de endereços de ProcCallEngine é uma pista nova e mais específica do que a simples ausência de destino direto para a entrada fd05d registrada em AUD-521.

## Próxima verificação segura

1. Localizar no disassembly preservado o bloco em 103ca2 e o destino fd06c.
2. Confirmar se fd06c pertence ao corpo Ghidra de ProcCallEngine ou a uma função/bloco separado.
3. Se o projeto histórico contiver limites de corpo e instruções, extrair esses metadados de forma offline e somente leitura, sem iniciar o Ghidra ou executar o PE.
4. Comparar o contexto do salto com o primeiro bloco de ProcCallEngine e com o estado de entrada esperado, sem inferir semântica pelo nome.
5. Manter ambas as funções como unavailable no relatório de decompilação; a observação estrutural não altera o status histórico.

## Limites

- Somente functions.tsv e flows.tsv preservados foram lidos.
- Nenhum workflow foi repetido.
- Nenhum Ghidra, PE, DLL, OCX ou ActiveX foi executado/carregado.
- Nenhum banco foi acessado.
- Nenhum código VB6, C# ou Python foi alterado.
- Nenhuma escrita foi feita em decompiler ou main.

## Conclusão

MethCallEngine (103c99) contém um salto incondicional em 103ca2 para fd06c, endereço situado entre a entrada de ProcCallEngine (fd05d) e a próxima entrada de função listada (fd40a). Isso é compatível com transferência para região associada ao intervalo de ProcCallEngine, mas a pertença ao corpo e a semântica do salto continuam pendentes de disassembly/limites de corpo preservados.
