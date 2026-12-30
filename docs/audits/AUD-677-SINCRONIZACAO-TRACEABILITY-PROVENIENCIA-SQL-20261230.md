# AUD-677 — Sincronização da proveniência SQL nas matrizes

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`

## Registro

AUD-676 confirma que a branch do relatório mestre não contém o export SQL legado; os três arquivos SQL encontrados são schemas do protótipo `src/draw_engine` e não representam o schema dbBingo. A matriz de cada projeto foi atualizada para impedir que tais schemas sejam tratados como contrato legado.

| Arquivo | Blob SHA | Linhas |
|---|---|---:|
| `reconstruction/sorteio_vb6/TRACEABILITY.md` | `349248e2a74a1381b24137f92cc34908f06c5f30` | 150 |
| `reconstruction/sorteio_csharp/TRACEABILITY.md` | `4d472f28884544de8628c49136cfddb70aaa1323` | 79 |
| `reconstruction/sorteio_python/TRACEABILITY.md` | `01370178da6524d5b3a4431acee9d5f19a1c31a9` | 56 |

Cada arquivo foi relido após escrita e o conteúdo retornado correspondeu exatamente ao enviado. Commits sequenciais:
- VB6: `4c7402d5fa14f9d754e5d361776f85e135b6bbbf`
- C#: `1b80c051d8507b3376dbbc5ae7cba7f2fa17967f`
- Python: `0c2882406b40ca275aa047f1792cf67228cb4bea`

## Limites

Nenhuma alteração funcional, build, teste, SQL ou acesso ao banco. Nenhum merge/cherry-pick. `main` e `decompiler` permanecem fora das escritas.
