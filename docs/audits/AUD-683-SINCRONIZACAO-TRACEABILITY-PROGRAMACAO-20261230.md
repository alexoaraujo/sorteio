# AUD-683 — sincronização de rastreabilidade do crosswalk de programação — 2026-12-30

## Registro da sincronização

A análise AUD-682 foi registrada na branch `docs/aud-242-form-descriptor-20261228` e referenciada nos três projetos de reconstrução. O conteúdo de cada arquivo foi relido após a gravação e comparado byte a byte com o conteúdo enviado.

| Arquivo | Blob SHA após readback | Linhas |
|---|---|---:|
| `docs/audits/AUD-682-ANALISE-CRUZADA-PROGRAMACAO-PROXIMA-PROGRAMACAO-20261230.md` | `ba736c43448cd71e9e8fcbe593a6f81e1696f946` | 56 |
| `reconstruction/sorteio_vb6/TRACEABILITY.md` | `385fc981b50c2c3075b5a802f143e4b716d313ee` | 162 |
| `reconstruction/sorteio_csharp/TRACEABILITY.md` | `0616c469851f25801edd4823f8db369202282ebd` | 91 |
| `reconstruction/sorteio_python/TRACEABILITY.md` | `b52856dea16215480c414a0cb26aa43420c52e85` | 68 |

## Evidência técnica consolidada

- `Proc_15_44_4D5EC0`: helper com late binding e slots COM não identificados; não há SQL textual explícito no corpo examinado.
- `Proc_15_46_4D6DA0`: acessa `ID_Programacao` em operações COM e prepara apresentação de próxima programação; seleção/origem/destino dos dados não resolvidos.
- `tmrHora_Timer` e `Proc_15_45_4D64C0`: montam texto `UPDATE Rodada_Config SET Dt_ProxTurno = ...`, encaminhado por slots vtable desconhecidos.
- As propriedades `ID_ProgramacaoAtual`, `ID_ProxProgramacao`, `Cd_RodadaProgramacao`, `Cd_RodadaProxProgramacao` e `Dt_IniProxSorteio` são mantidas distintas; não se declarou equivalência com `ID_Programacao` ou `Rodada_Config.Dt_ProxTurno`.
- Nenhuma lógica funcional foi modificada em VB6, C# ou Python; somente documentação de rastreabilidade foi atualizada.

## Integridade Git

- Branch autorizada: `docs/aud-242-form-descriptor-20261228`
- HEAD antes do registro de sincronização: `95bd611e6b265d8a7f31f6de0fca18250d7be802`
- Branch `main` observada: `3486c9400db51205f512681472efee71cd3ae342`
- Branch `decompiler` observada: `b1dcefca3f9e28227c91d5b49edd0e5bcad50248`
- Nenhuma operação foi direcionada a `main` ou `decompiler`; não houve merge, cherry-pick, reset ou force-push.

## Validação e limites

Readback exato dos quatro arquivos documentais. Não houve build, teste de runtime, execução de timer, carga de DLL/OCX/ActiveX/typelibrary, acesso SQL ou banco. A análise permanece estática e não resolve executor COM nem contrato de dados.
