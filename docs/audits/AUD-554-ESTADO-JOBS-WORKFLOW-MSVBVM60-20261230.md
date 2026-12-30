# AUD-554 — Verificação dos jobs do workflow histórico MSVBVM60

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 26127647009075d774ef8e33c0bf92977244aaae

## Objetivo

Correlacionar os 19 artefatos listados na AUD-553 com os jobs da execução histórica 49293726999. A consulta foi somente de metadados de jobs e steps; não abriu logs, baixou artefatos nem reexecutou o workflow.

## Execução

- Run ID: 49293726999
- Workflow: 05-msvbvm60-recovery.yml
- Branch executada: decompiler
- Head SHA: d23aaa6d54d61f6251a31ac4d05388aa43e60f63
- Jobs retornados: 19
- Run status: completed
- Run conclusion: failure

## Resultado agregado

| Categoria | Quantidade | Conclusão |
|---|---:|---|
| project | 1 | success |
| historical | 1 | success |
| shard (0–15) | 16 | success |
| consolidate | 1 | failure |
| Total | 19 | 18 success / 1 failure |

## Jobs de shard

| Job | Job ID | Conclusão |
|---|---:|---|
| shard (0) | 151669632337 | success |
| shard (1) | 151669632373 | success |
| shard (2) | 151669632642 | success |
| shard (3) | 151669632410 | success |
| shard (4) | 151669632427 | success |
| shard (5) | 151669632540 | success |
| shard (6) | 151669632525 | success |
| shard (7) | 151669632473 | success |
| shard (8) | 151669632422 | success |
| shard (9) | 151669632474 | success |
| shard (10) | 151669632450 | success |
| shard (11) | 151669632507 | success |
| shard (12) | 151669633050 | success |
| shard (13) | 151669635356 | success |
| shard (14) | 151669635284 | success |
| shard (15) | 151669635466 | success |

## Jobs de preparação e consolidação

- project — job 151667537662 — success.
  - Instalação do Ghidra e autoanálise limitada concluíram; upload do artefato do projeto concluiu.
- historical — job 151667538152 — success.
  - Validação dos 41 checkpoints arquivados concluiu; upload do artefato histórico concluiu.
- consolidate — job 151672378245 — failure.
  - Step "Download evidence and reconcile function inventory" falhou.
  - O upload do artefato final foi concluído mesmo após a falha do step.
  - AUD-517/518 já documentam a exceção de consolidação e o relatório final parcial.

Os 16 jobs de shard registram sucesso nos steps de restauração do projeto verificado, instalação do Ghidra, exportação do shard sem repetir autoanálise e upload do artefato. Isso não significa que todas as funções individuais tenham pseudocódigo: o relatório final identifica duas funções unavailable.

## Interpretação

A falha está concentrada na reconciliação/consolidação, não na execução dos jobs de projeto, histórico ou shards. O sucesso de todos os shards é compatível com a presença dos 16 artefatos e com a existência de duas funções marcadas unavailable nos exports.

Não se deve converter 18 jobs bem-sucedidos em "recovery completo". O critério de aceitação do pipeline dependia da consolidação; ela falhou. O relatório final indica timeout e duas funções indisponíveis, e equivalence_certified=false.

## Decisão operacional

Não reexecutar o job consolidate. Não disparar workflow de recovery. Não baixar os artefatos sem autorização específica. Os metadados são suficientes para confirmar o estado de cada job e priorizar, numa futura recuperação autorizada, os artefatos de projeto e shards 0 e 12 associados às duas funções unavailable.

## Segurança e integridade

Somente metadados da API de jobs foram consultados. Nenhum log foi baixado. Nenhum ZIP foi baixado ou extraído. Nenhum workflow foi executado/reexecutado. Nenhum Ghidra foi instalado/executado nesta etapa. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum banco foi aberto. Nenhum código foi alterado.

## Próxima etapa — AUD-555

Conferir se os jobs de shard 0 e 12 correspondem aos IDs dos artefatos que contêm MethCallEngine e ProcCallEngine, usando exclusivamente metadados e os relatórios AUD-519/520. Se a associação já estiver comprovada, consolidar a prioridade dos artefatos para uma eventual recuperação autorizada, sem baixar conteúdo.
