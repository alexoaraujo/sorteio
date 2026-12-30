# AUD-679 — Sincronização do callsite temporal e limites COM

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`

## Registro

AUD-678 separa o caminho temporal de `Proc_15_45_4D64C0` do executor de prêmios e documenta o UPDATE de `Rodada_Config.Dt_ProxTurno` como texto encaminhado por vtable não identificada. A recorrência de `__vbaNew(0041A6ECh)` não resolve a identidade COM. As três matrizes foram atualizadas e relidas após cada escrita:

| Arquivo | Blob SHA | Linhas |
|---|---|---:|
| `reconstruction/sorteio_vb6/TRACEABILITY.md` | `75ac0603e573d8068d192ba89be167503f4c6c9e` | 154 |
| `reconstruction/sorteio_csharp/TRACEABILITY.md` | `c76d0d09a1d9e4c7071784a7f24be7405f419479` | 83 |
| `reconstruction/sorteio_python/TRACEABILITY.md` | `81369bb51f25afb0402ae0403abb54a9c8948e3c` | 60 |

Commits sequenciais:
- VB6: `d8eb83c7262252df7d0be7b5fe144f9d076ea3a6`
- C#: `f0af8acd88b66fab6f3bca4e13f28d577a4a6d12`
- Python: `2ade2a1a96d9dd418769ad62a72db055f3f5ca68`

Cada readback correspondeu exatamente ao conteúdo enviado.

## Limites

Nenhum código funcional foi alterado. Nenhum build/teste, binário, COM, SQL ou banco foi executado/acessado. Nenhuma alteração em `main` ou `decompiler`.
