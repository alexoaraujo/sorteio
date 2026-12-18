# AUD-01 — Matriz HEAD / checkpoints

**Data de corte:** 2026-12-18  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `decompiler`  
**HEAD observado:** `b28b3433c25c94fffea736aa7d25db0f26793ee6`  
**Árvore:** `3a7c4baaf9c773b9ca5a466b4e459fd18e42d208`  
**Commit pai:** `689d57a4dabff610304496d62304277bfef8897f`

## Matriz de checkpoints consultados

| Área | Evidência | Estado registrado | Interpretação de auditoria |
|---|---|---|---|
| AlteraConfig — Marco 05 | `decompiler/33_ALTERACONFIG/MARCO05_CHECKPOINT.json` | PARTIAL | Revisões estáticas e readbacks históricos; equivalência semântica não demonstrada; consumidores globais ainda não confirmados. |
| AlteraConfig — Marco 06 | `decompiler/33_ALTERACONFIG/MARCO06_CHECKPOINT.json` | BLOCKED | Preparação implementada e CI estática PASS; compilador VB6 licenciado, VM Windows isolada, smoke compile e runtime não verificados. |
| SQLOLEDB REV32-BQ | `.github/workflows/REA-SQLOLEDB-REV32-BQ.yml` | Workflow definido | Pipeline de análise estática REA/Ghidra; a definição do workflow não é prova de execução concluída nem de readback. |
| Catálogo SQL Server × Neon | `decompiler/11_SQL/RECONCILIACAO_CATALOGO_SQLSERVER_NEON_DBBINGO_20261215.md` | Reconciliação estrutural documentada | Correspondência de catálogo reportada; não implica integridade operacional, dados equivalentes ou execução SQL ao vivo. |
| Sorteio / persistência | `decompiler/vb decompiler/REFERENCIAS/15_SORTEIO_EXE/ULTIMO_PONTO.md` | Parcial / fronteira aberta | Identidade nativa independente de persistência comprovada; instância efetiva no processo Sorteio e execução de Load/Save não comprovadas. |

## Regras de leitura

1. O HEAD acima é o commit observado no início desta auditoria. Qualquer commit posterior exige nova captura de HEAD e reconciliação.
2. Checkpoints são evidências versionadas, não autorização para executar binários ou alterar ambientes.
3. `PASS` estático não equivale a teste de runtime, compilação, equivalência semântica ou conexão com banco.
4. Os arquivos originais, reconstruídos e checkpoints históricos permanecem intocados; este documento é aditivo.
5. Estados não explicitamente confirmados permanecem PENDENTES, sem inferência por ausência de erro.

## Resultado

AUD-01 registra a linha de base versionada e as fronteiras conhecidas. Não declara o projeto encerrado nem promove marcos parciais a concluídos.
