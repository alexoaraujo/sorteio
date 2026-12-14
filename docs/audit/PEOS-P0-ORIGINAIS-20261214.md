# PEOS — readback P0: confronto das fontes em Sorteio/

Base 10f6ad074749cf40623755e91e568c234b51eb70. Árvore Sorteio/: 39 arquivos, nenhum .sql/.mdf/.ldf/.bak/.trn. Originais preservados. Git blobs: Sorteio.exe 5019e05de395fb5f3878bb2cc6ec959b7fc03f49; MSVBVM60.DLL 794c35890febf980e4d86402a72bb58d83139110; Sorteio/decompile/Sorteio.bas 633dd994a7db6d281533b3d517be53262a5ba8e3. A listagem BAS de 976972 bytes contém loc_004A0F6D (sp_SORTEIO) e loc_004BCB88 (SortearTodasBolas); não é fonte original certificada. O ZIP Ghidra 16751886813 SHA-256 56a86704090883849ebac5f2d1c8b6615849949f0008895367978a1bc4c3480c foi relido. Corroboração estática:

| RVA | Candidato | SHA-256 | Observação |
|---|---|---|---|
| bc830 | pseudocode/bc830.c | 9cccb0ef70d0833c64f97f4d89c6ea75925025c2f2b172de2a43b11ce8730d93 | limites 0x5a, rtcRandomize linha 70, rtcRandomNext 86, __vbaFPFix 89, __vbaFpI2 92, acesso +0x90 linha 100 e cópias BSTR |
| d0750 | pseudocode/d0750.c | 9acd5015b66bb17653efe286bac561f7cf09b7cb94c40633056470950e6b86a2 | chamada FUN_0049ef10 linha 457, limite 0x5a linha 108 |
| 9ef10 | pseudocode/9ef10.c | 8e6d56967dffdcdf1317494b090db2462729ed88b5fb1d347145b791cc754bc5 | sete parâmetros e referências HRESULT slots 0x44/0x4c; não inferir assinatura exata a partir dos tipos Ghidra |

A auditoria existente de ADO e persistência em decompiler/11_SQL/ETAPA_07_SP_SORTEIO_PERSISTENCIA.md permanece válida. A listagem e o pseudocódigo são evidências derivadas; não provam DML server-side, transação ou idempotência. A pasta original não contém banco consultável. Recuperação do corpo T-SQL de sp_SORTEIO continua HOLD até obter fonte SQL correspondente ou export de catálogo isolado. Não inventar implementação histórica. Nenhum dado real consultado ou alterado.
