# AUD-553 — Estado dos artefatos históricos no GitHub Actions (somente metadados)

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada para documentação: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: e1cc615106eb8c039c4cf34dda4c31e02a87b7da

## Objetivo

Verificar se os artefatos históricos do workflow de recuperação MSVBVM60 ainda existem e estão acessíveis por metadados. Nenhum ZIP foi baixado, nenhum conteúdo foi aberto e nenhum workflow foi executado.

## Execução histórica identificada

- Workflow run: 49293726999
- Nome: Sorteio MSVBVM60 targeted recovery
- Workflow: .github/workflows/05-msvbvm60-recovery.yml
- Branch do run: decompiler
- Head SHA do run: d23aaa6d54d61f6251a31ac4d05388aa43e60f63
- Estado: completed
- Conclusão: failure
- Criado: 2026-12-14T13:09:35Z
- Atualizado: 2026-12-14T13:17:22Z

A falha global permanece coerente com AUD-517/518: a consolidação não concluiu e o relatório final registra analysis=timeout, duas funções unavailable e recovery_checkpoint=HOLD.

## Resultado da consulta de artefatos

O endpoint de artefatos específico do run retornou total_count=19. Todos os 19 registros têm expired=false e expires_at=2027-03-14T13:09:35Z. Os 16 shards, o projeto, o relatório histórico e o relatório final continuam registrados como artefatos disponíveis no momento desta consulta.

| Artefato | ID | Tamanho (bytes) | SHA-256 do artefato |
|---|---:|---:|---|
| msvbvm60-final-report-1 | 16756265310 | 651 | 8b1aca2c7740eb551fb215947a6bba5bb90e8a2576d342e7b743a5484d84abbd |
| msvbvm60-shard-1 | 16755880128 | 184517 | 77a11299d85969f576b01bd80b1e8425c476616a86d73b706696ce0d61d1f963 |
| msvbvm60-shard-3 | 16755710735 | 176500 | 256ac0d0f54c74c118f2f0b1e4f4a4fe6be7c5a065476e7fecf5dd3cbe68ca9c |
| msvbvm60-shard-6 | 16755490404 | 183106 | de042c75ce89b201c733bd395f09131a72e8a574621b284387fd65a7d9983077 |
| msvbvm60-shard-15 | 16755465993 | 187136 | 13028893aee4c4799bda6e342cdba8943687718222a902279ba06825c5b2501f |
| msvbvm60-shard-5 | 16755425569 | 169251 | f58bfc7755934dbf801878ddf0aabda82509c8d48b216c38935add4aed2827d4 |
| msvbvm60-shard-7 | 16755420715 | 167554 | e31e021df6538e2d30c0a40a0976f8e9442c8c60b0feeed5c0fb0a78d9b662a4 |
| msvbvm60-shard-0 | 16755240509 | 180827 | 324dca31194e3c2bfa3430c003fdb6156fb9f6a0dd52fb2171209448234e9a4b |
| msvbvm60-shard-4 | 16755190428 | 170977 | f689bff1551c764b1f3d35ebaf6aba30c62201da243ca36ad7b8ba87a2409cb7 |
| msvbvm60-shard-11 | 16755096063 | 171463 | 8241831a8c0a95134ad67e9970b81ad99a5cfdd842cdbcfcf15414d02b97ef72 |
| msvbvm60-project | 16754611361 | 6577190 | 6d72259e649b3ffd6aaa969d91fdbc7b9f2a8ba1e3265ee2edd55896d18b738c |
| msvbvm60-shard-14 | 16754607117 | 185913 | 607cd11fbaf7e4247f5d3a34b7790ac214c9b4dc9fd2e34d509fc34e5f0d182a |
| msvbvm60-shard-13 | 16754572234 | 175676 | 4294b147984d38e64424a62a8d8a2c2bb5c9a46f20bbf7f206da28265e6038df |
| msvbvm60-shard-8 | 16754257674 | 186164 | 502caadf3990bb5ef4d0e8255dc8068daf5f59fd762d83f91e879ea271468129 |
| msvbvm60-shard-9 | 16754212739 | 186229 | 03891ef6101579b925bf6637b44c3acb61f14f022a07e62637b7894ee90023e4 |
| msvbvm60-shard-12 | 16754192868 | 189296 | bb0fa4ef17d300f2f7ac22d4b158d66ff5cb1c4c6ead6d204336fed21097d711 |
| msvbvm60-shard-10 | 16754182743 | 186423 | 1454cfe7d9e6110d3d133ab488ceec15bba01e704499201fa71d8decdbe5fe08 |
| msvbvm60-shard-2 | 16754182275 | 174363 | ebae0ac87ae387a69134c22eea660123cac1db41938ac7798bdffe9cd66c66fb |
| msvbvm60-historical | 16753983404 | 3279 | 09550cf91ed258eed40406e9e84ef68b54b3818f8858d6028f16885e06d54b6a |

Os digests acima são os SHA-256 publicados pelo serviço de artefatos para cada ZIP. Não foram recalculados localmente nesta etapa. O SHA-256 interno de project.tar.gz permanece registrado separadamente em AUD-516/528.

## Decisão operacional

A disponibilidade dos artefatos elimina a necessidade de repetir workflow ou reconstruir o pipeline para recuperar as evidências históricas. Entretanto, a regra operacional da trilha exige autorização explícita antes de baixar novamente os bytes.

Portanto:
- nenhum artefato foi baixado nesta etapa;
- nenhum conteúdo foi inspecionado;
- nenhum ZIP foi extraído;
- nenhum pseudocódigo foi executado;
- nenhum workflow foi reexecutado;
- nenhuma DLL foi carregada.

Os 19 artefatos estão registrados como não expirados, com expiração indicada para 14/03/2027. Essa data deve ser tratada como prazo observado no momento da consulta, não como garantia de retenção após alterações de política do GitHub.

## Próxima etapa

A próxima etapa técnica, se autorizada, é recuperar somente os artefatos específicos necessários, começando pelo projeto Ghidra e pelos shards 0 e 12, que contêm as duas funções unavailable. Antes de qualquer download, preservar os IDs e digests acima; após download, validar SHA-256 e inspecionar os ZIPs como dados, sem executar conteúdo.

Sem autorização específica para recuperar bytes, manter HOLD e continuar apenas com análise documental. Não usar a disponibilidade dos artefatos como autorização para download.

## Segurança e integridade

Somente metadados da execução e dos artefatos foram consultados. Nenhum ZIP foi baixado. Nenhum artefato foi aberto ou extraído. Nenhum workflow foi executado/reexecutado. Nenhum Ghidra foi instalado/executado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum banco foi aberto. Nenhum arquivo de código foi alterado. VB6, C# e Python permanecem inalterados.
