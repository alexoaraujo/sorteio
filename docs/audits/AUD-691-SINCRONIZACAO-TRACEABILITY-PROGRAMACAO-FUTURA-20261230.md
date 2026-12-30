# AUD-691 — Sincronização da consulta de programação futura

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`

## Arquivos sincronizados

- `reconstruction/sorteio_vb6/TRACEABILITY.md`: blob `a7ca08ac751e67c7c4512af071d3b5ec3f908ec5`, 172 linhas.
- `reconstruction/sorteio_csharp/TRACEABILITY.md`: blob `8316ff6f0ed9a511fdc12f29fa6fa1c5c8c96505`, 105 linhas.
- `reconstruction/sorteio_python/TRACEABILITY.md`: blob `d5974deaa39e726f41f174f739b811ef422ef011`, 82 linhas.

As três atualizações foram precedidas por leitura do HEAD e do blob, escritas explicitamente na branch autorizada e confirmadas por readback integral exato.

## Conteúdo sincronizado

A consulta de `Proc_14_5_4A7190` seleciona até oito registros futuros de `Programacao`, exclui `Situacao = 2`, junta descrições e ordena por `Data`. Permanecem não resolvidos o executor COM, o consumo de `rsAcompProgramacao`, o domínio de `Situacao` e a ligação com `ProximaProgramacao`/`ID_ProxProgramacao`. Nenhuma implementação foi inferida.

## Integridade

HEAD após as três sincronizações: `b49bf449d76d8cdce597978ac90c20979aeccd01`.

Sem merge, cherry-pick, reset, force-push, execução SQL ou acesso ao banco. `main` e `decompiler` não foram modificadas.
