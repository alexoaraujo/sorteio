# Recuperação paralela — snapshot verificado

[Workflow 45](https://github.com/alexoaraujo/sorteio/actions/runs/49593242378) — 2/2 jobs PASS; auditoria estática.

| Marco | Estado | Evidência |
| --- | --- | --- |
| 01 — Auditoria | PASS | Estado histórico preservado |
| 02 — Desmontagem | PASS | Estado histórico preservado |
| 03 — Base de conhecimento | PASS | Estado histórico preservado |
| 04 — COM | PASS | Estado histórico preservado |
| 05 — DSX | PARTIAL | TLS selector conditional static chain 66003125/6600313C/6600313E -> 660034BE -> TlsAlloc -> 660034CA writes selector+4; actual thread index and receiver not observed, 23 DSX pending. |
| 06 — VB6 | BLOCKED | 8/8 required OCX files identified by Git blob; license, registration and compilation unverified. |
| 07 — Tradução | PARTIAL | 142 mapped routines; 132 existing source references, 114 mapped into equivalence VBP; 10 no existing source reference; no semantic promotion. |
| 08 — Visual | PARTIAL | Name-only comparison: 42/43, 68/69, 9/10 catalog names matched for frmProgramacao, frmSorteioRandomico and frmVBGuard, unmatched literal form; 6 forms lack catalog rows in this CSV. Dynamic unverified. |
| 09 — SQL | PARTIAL | Historical snapshots agree on 177 tables/1279 columns; no restore. |
| 10 — Equivalência | BLOCKED | 31 suite entry/count pairs match harness and manifest; 1470 planned, zero executed. |
| 11 — Sincronização | PARTIAL | 18 pairs, 2 equal/16 distinct; both preserved. |
| 12 — Dashboard | PARTIAL | Parallel workflow emits TLS and contract JSON metrics; dashboard updated from verified result. |

[Readback](parallel_readback.json).
