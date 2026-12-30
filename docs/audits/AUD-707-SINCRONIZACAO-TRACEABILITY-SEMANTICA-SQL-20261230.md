# AUD-707 — Sincronização da semântica SQL de sorteio

Data: 2026-12-30  
Branch: docs/aud-242-form-descriptor-20261228

## Matrizes sincronizadas

- VB6 `reconstruction/sorteio_vb6/TRACEABILITY.md`: blob `c6391c4c0b35fa528f24ff209dcca088f357dc14`, 196 linhas.
- C# `reconstruction/sorteio_csharp/TRACEABILITY.md`: blob `4f9a12408cb45c8855027bf6960b8c7501ff0094`, 129 linhas.
- Python `reconstruction/sorteio_python/TRACEABILITY.md`: blob `227ab92fb28e0b5ffc83337d19d33fce0e40d462`, 106 linhas.

Todas as escritas usaram SHA de blob previamente lido, branch explícita e readback exato.

## Conteúdo

As matrizes registram o cálculo de BolaNum, ramos de inclusão/cancelamento, outputs, avaliação de Linha/Bingo e risco de concorrência conforme AUD-706. C#/Python continuam thin adapters sem duplicar regras de negócio. Os testes offline de sentinels foram ampliados em AUD-705, mas não executados nesta etapa.

## Integridade

HEAD após sincronização: `d2860835f9d9c272d0cc73721d816ef333d65199`.
Sem acesso a banco, execução de binários/OCX/ActiveX, merge/reset/force-push. `main` e `decompiler` não foram modificadas.
