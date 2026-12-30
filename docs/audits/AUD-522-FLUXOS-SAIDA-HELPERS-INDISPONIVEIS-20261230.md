# AUD-522 — Fluxos de saída e destinos resolvidos dos helpers indisponíveis

Data: 2026-12-30
Branch: docs/aud-242-form-descriptor-20261228
Run histórico: 49293726999
Commit analisado: d23aaa6d54d61f6251a31ac4d05388aa43e60f63

## Objetivo

Aprofundar a inspeção estática dos fluxos de saída de MethCallEngine e ProcCallEngine, mapeando destinos resolvidos contra o índice histórico de entradas de função. Nenhuma nova análise Ghidra foi executada.

## Fontes

- Artefato histórico msvbvm60-project, ID 16754611361, contendo functions.tsv e manifest.json.
- Artefatos dos 16 shards, contendo flows.tsv.
- RuntimeShard.java histórico, blob d5031d086ab01626c04c2b3dac8f9d6ce7a6f7c8.
- Relatório AUD-519: dois RVAs unavailable identificados como 103c99 e fd05d.

## Resultado: MethCallEngine (RVA 103c99)

O shard 12 registra uma única instrução de fluxo:
- origem 103ca2;
- tipo UNCONDITIONAL_JUMP;
- destino fd06c.

O endereço fd06c não corresponde a uma entrada no índice functions.tsv. Portanto, não é possível atribuir-lhe um nome de função a partir desse índice. O exportador não fornece bytes/disassembly dessa instrução nem o bloco de destino; o resultado é apenas um edge de fluxo do Ghidra.

## Resultado: ProcCallEngine (RVA fd05d)

O shard 0 registra 33 instruções de fluxo:
- 5 UNCONDITIONAL_CALL com destinos de entrada presentes no índice;
- 1 CALL_TERMINATOR com destino de entrada presente no índice;
- 2 COMPUTED_CALL sem destino resolvido;
- 1 COMPUTED_JUMP sem destino resolvido;
- os demais registros são saltos condicionais ou incondicionais internos.

Destinos de chamada resolvidos:

| Origem RVA | Destino RVA | Nome no índice |
|---|---|---|
| fd13e | fd009 | FUN_660fd009 |
| fea67 | ceef9 | FUN_660ceef9 |
| fea80 | d6381 | FUN_660d6381 |
| feb23 | fd009 | FUN_660fd009 |
| feb37 | cddb3 | FUN_660cddb3 |
| feb6f | da28a | FUN_660da28a |

Dois fluxos permanecem sem destino resolvido:
- COMPUTED_CALL em feb02;
- COMPUTED_CALL em feb4c;
e um COMPUTED_JUMP em fd156.

## Interpretação limitada

1. ProcCallEngine possui estrutura de fluxo mais complexa do que a única transferência registrada para MethCallEngine.
2. As chamadas resolvidas apontam para funções identificadas pelo Ghidra apenas como FUN_<endereço>; os nomes não revelam sua semântica.
3. Os fluxos computados sem destino são lacunas relevantes: o CSV não revela o destino final nem o mecanismo de resolução.
4. O salto de MethCallEngine para fd06c não é uma chamada direta registrada nem aponta para uma entrada de função no índice. Não concluir que seja tail-call sem disassembly e contexto do bloco de destino.
5. Os fluxos internos não explicam por que a decompilação falhou. O status unavailable permanece separado da análise estrutural de controle.
6. Nenhum desses dados prova uma relação com dispatch de eventos VB6, COM, callback de formulário ou qualquer estrutura de metadata previamente auditada.

## Próximas ações seguras

1. Inspecionar os bytes/disassembly preservados em torno de 103c99, 103ca2 e fd06c, se disponíveis em artefatos existentes.
2. Inspecionar as instruções e blocos de ProcCallEngine em torno de fd13e, fd156, feb02, feb23, feb37, feb4c e feb6f.
3. Mapear as cinco/seis funções chamadas pelos respectivos endereços e comparar seus fluxos, sem atribuir semântica pelos nomes automáticos.
4. Manter os destinos computados sem resolução como pendências explícitas.
5. Não alterar o exportador histórico nem substituir o estado unavailable.

## Limites

- Somente ZIPs e arquivos de índice/fluxo preservados foram lidos como dados.
- Nenhum workflow foi repetido; nenhum Ghidra foi iniciado.
- Nenhum PE, DLL, OCX ou ActiveX foi executado/carregado.
- Nenhum banco de dados foi acessado.
- Nenhum código VB6, C# ou Python foi alterado.
- Nenhuma escrita foi feita em decompiler ou main.

## Conclusão

A inspeção confirma um salto único não mapeado em MethCallEngine e 33 instruções de fluxo em ProcCallEngine, incluindo seis transferências com destinos de função identificados e três fluxos computados sem destino. Isso fornece uma trilha concreta para a próxima análise estática, mas não recupera a semântica nem resolve a indisponibilidade das duas funções.
