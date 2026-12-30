# AUD-555 — Correlação dos shards 0 e 12 com as funções unavailable

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 9546adcee586294214b2d8fa5f99a6523efc9d4b

## Objetivo

Correlacionar as funções MethCallEngine e ProcCallEngine com os artefatos shard específicos e seus jobs históricos, usando somente os relatórios AUD-519/520 e metadados do run 49293726999. Nenhum artefato foi baixado ou aberto.

## Correlação comprovada pelos relatórios históricos

| Função | RVA | Shard | Artefato | Artifact ID | Job | Job ID | Estado |
|---|---:|---:|---|---:|---|---:|---|
| MethCallEngine | 0x103C99 | 12 | msvbvm60-shard-12 | 16754192868 | shard (12) | 151669633050 | unavailable no export; job success |
| ProcCallEngine | 0xFD05D | 0 | msvbvm60-shard-0 | 16755240509 | shard (0) | 151669632337 | unavailable no export; job success |

AUD-519 registra explicitamente MethCallEngine/RVA 103c99 no shard 12 e ProcCallEngine/RVA fd05d no shard 0. AUD-520 identifica os artifact IDs dos dois shards. A API do run confirma os nomes dos jobs shard (0) e shard (12), ambos concluídos com sucesso. A API de artefatos confirma os nomes e IDs correspondentes no mesmo run histórico.

## Interpretação

O sucesso do job significa que a tarefa de exportação do shard foi concluída e o artefato foi publicado. Não significa que todas as funções daquele shard tenham pseudocódigo. O exportador classificou especificamente as duas funções como unavailable porque decompileCompleted()/getDecompiledFunction() não satisfizeram o critério de candidate.

Portanto:
- shard 12 contém o registro unavailable de MethCallEngine;
- shard 0 contém o registro unavailable de ProcCallEngine;
- os jobs dos dois shards concluíram com sucesso;
- a falha do workflow global ocorreu na consolidação, não nos jobs de shard;
- não há pseudocódigo dessas duas funções nos exports históricos descritos.

## Prioridade para eventual recuperação autorizada

Se houver autorização específica para recuperar bytes, a ordem de interesse é:
1. msvbvm60-project (ID 16754611361), necessário para contexto e integridade do projeto;
2. msvbvm60-shard-12 (ID 16754192868), para MethCallEngine;
3. msvbvm60-shard-0 (ID 16755240509), para ProcCallEngine;
4. msvbvm60-final-report-1 (ID 16756265310) e msvbvm60-historical (ID 16753983404), como controle de estado e proveniência.

Os hashes/digests e expiração foram registrados na AUD-553. Esta lista não constitui autorização de download.

## Decisão

A associação entre funções, shards, IDs de artefato e jobs está suficientemente documentada. Não é necessário reabrir os 16 shards para confirmar essa associação.

Manter HOLD. Não baixar conteúdo, não reexecutar Ghidra, não abrir o projeto, não carregar DLL e não atualizar VB6/C#/Python.

## Segurança e integridade

Somente relatórios já preservados e metadados do GitHub Actions foram consultados. Nenhum ZIP foi baixado. Nenhum projeto foi aberto. Nenhum workflow foi executado/reexecutado. Nenhum Ghidra foi instalado/executado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum banco foi aberto. Nenhum código foi alterado.

## Próxima etapa — AUD-556

Consolidar o plano mínimo de recuperação autorizado, limitado ao projeto Ghidra e shards 0 e 12, com validação de digest, inventário, conteúdo esperado e preservação dos originais. Não iniciar o download ou a abertura dos artefatos; o plano deve permanecer documental até autorização específica.
