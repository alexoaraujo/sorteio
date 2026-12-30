# AUD-681 — Sincronização do crosswalk Dt_ProxTurno

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`  
HEAD-base: `606e51b244a1d877b3a413770dfc049b646aadb4`

## Registro

AUD-680 documenta dois callsites de construção de `UPDATE Rodada_Config SET Dt_ProxTurno = ...`: `tmrHora_Timer` e `Proc_15_45_4D64C0`. Ambos usam chamadas vtable sem executor identificado. As matrizes foram atualizadas sequencialmente e relidas com igualdade exata:

| Projeto | Blob SHA | Linhas |
|---|---|---:|
| VB6 | `23dfabc7c7b853cc9699a53fafc32db0b6206efc` | 158 |
| C# | `7ebe09659c29ac68536127f21c65ff4b2e6f105d` | 87 |
| Python | `4a223975663893e638d5f92eeb859be1cbe56ff4` | 64 |

Commits:
- VB6: `e9c87c6a890f9602b769167ae203ad79bbdda831`
- C#: `6f47c0877961a35708e3385cf15a6eaa2a5fcaa2`
- Python: `606e51b244a1d877b3a413770dfc049b646aadb4`

## Limites

Nenhum código funcional alterado, nenhum build/teste, execução COM, SQL ou banco. Sem alteração em `main` ou `decompiler`.
