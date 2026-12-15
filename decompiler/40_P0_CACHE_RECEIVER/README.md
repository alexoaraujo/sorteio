# Revisão P0 ordenada 1–8

Auditoria exclusivamente estática, por bytes originais e reexecução de validadores anteriores. O workflow 43 processa cache, publicação, junção, candidatos de consumidores EBC, QI, MethodLinks, IStream e 23 DSX em sequência. Candidatos de instrução e ponteiros brutos não comprovam ownership nem execução. Sem AWS, sem credenciais e sem execução de originais. O objetivo6 continua aberto até prova da instância efetiva. Resultados só promovidos mediante evidência.

## Resultado confirmado


## Revisão P0 ordenada 1–8 — 15/12/2026

Workflow43 [49588234041](https://github.com/alexoaraujo/sorteio/actions/runs/49588234041), job 152698020571, artifact 16904950088 (27489 bytes, SHA256 publicado 9fd20a86e67bc52ab589f26890be5c11daa6a0ed1610aeacef773549bc7d9bd1; ZIP não reextraído). 8/8 auditorias estáticas passaram. Cache get 19/20, find 23/25, put 62/67; pós-junção fábrica 60 instruções. 6606E525 escreve contexto+EBCh; 6606E55D lê, 6606E568 publica no out, 6606E56F chama slot+4 se não nulo; accessor 6606E544 CFG 26/27/0. Candidato rel32 6604B0C1. MethodLinks: 0040EE44 = ObjectInfo+68h, 0040F1A8/AC células da tabela; 122 ponteiros, 3 candidatos de slot de outros IIDs, base efetiva não comprovada. IStream 35/35 formato estático; 11 pares DSX recíprocos descriptor/controlinfo, 22 refs na janela de metadados, 17 SQL schema-only, 6 SP sem corpo no MDF. Sem nova chamada DSX confirmada. Próxima fronteira: 6604B0C1, 66005887/6610E470, 660CACDD. Primeiro objetivo original aberto6; Marco05 PARTIAL, 23 pendentes. [Readback](ordered_audit_readback.json).
