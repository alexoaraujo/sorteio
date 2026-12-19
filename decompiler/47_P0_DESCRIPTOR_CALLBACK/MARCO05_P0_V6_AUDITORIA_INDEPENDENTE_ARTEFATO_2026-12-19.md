# MARCO05 — auditoria independente do artefato P0 DSX v6

Data: 2026-12-19  
Branch: `decompiler`  
Escopo paralelo: MARCO05 / P0 descriptor-callback, revisão v6

## 1. Objetivo

Eliminar a ressalva documental de que o ZIP da revisão v6 tinha somente metadados verificados. O artefato foi baixado diretamente do GitHub Actions e revalidado localmente por SHA-256 e leitura integral do ZIP.

## 2. Integridade independente

| Campo | Valor |
|---|---|
| Run | `49662716881` |
| Job | `152965408062` |
| Artifact ID | `16938195004` |
| Tamanho ZIP | 1.316 bytes |
| Digest publicado | `6c60a3626fc6a13bd0d9202940cddf6368dfef60cf482bd3411197ad4c725290` |
| SHA-256 recalculado | Mesmo valor |
| Entradas | `v2.json`, `v3.json`, `v4.json`, `v5.json`, `v6.json` |

Todos os cinco membros foram lidos do ZIP. A revisão v6 declara `PASS_STATIC_NORMALIZER_ORIGINS_AND_COPYBACK`, com 12 locks, três janelas, 12 registros brutos, duas origens normalizadas, dois locais de copyback, 23 DSX pendentes e zero novas chamadas DSX confirmadas.

## 3. Replay do conteúdo do artefato

| Revisão | Estado do membro | Evidência resumida |
|---|---|---|
| v2 | PASS | 47 locks, 20 edges, 2 templates; 23 pendentes |
| v3 | PASS | 61 locks, 14 edges, 54 células; 23 pendentes |
| v4 | PASS | 25 candidatos construtores, 25 tabelas distintas, 302 bytes iguais, 19 âncoras |
| v5 | PASS | 19 locks, 18 edges, 12 registros, primeiro match em 004131A0, 5 attach sites |
| v6 | PASS | 12 locks, 3 janelas, 12 registros, 2 origens normalizadas, 2 copybacks |

O ZIP contém apenas os cinco resumos JSON. Portanto, a verificação independente confirma integridade e coerência dos resumos publicados; não substitui replay integral dos validadores contra os binários originais.

## 4. Limites preservados

O artefato declara explicitamente como falsos:
- receptor real do descritor demonstrado;
- destino real do callback demonstrado;
- produtor do stream do descritor confirmado;
- base MethodLinks confirmada;
- objetivo original 6 fechado;
- objetivo original 7 fechado.

As 23 chamadas DSX continuam pendentes e nenhuma nova chamada foi confirmada. O primeiro objetivo não encerrado continua sendo o objetivo 6. O objetivo 7 permanece condicionado; não promover tradução ou execução.

## 5. Próxima etapa paralela

**MARCO05-P0-v7:** prosseguir a partir do `evidence_v6.json`, rastreando as duas origens normalizadas (originais `004131D8` e `00413308`) até os consumidores `66008A7E` e `6606DA5B`; resolver proveniência de contexto/alias em `6605B60F` e argumentos em `6605A11F/6605A310`; correlacionar o stream `004283EC` ao loader original MSDERUN e os candidatos MethodLinks `+6F8/+6FC`. Manter 23 DSX pendentes até prova de callsite/receptor.

Estado: **PASS_INTEGRITY_ONLY / PARTIAL_SEMANTICS**. Nenhum binário executado ou alterado.
