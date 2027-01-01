# AUD-941 - DataEnvironment DSX inventory and startup reconstruction gaps (2027-01-01)

> Supplement (AUD-955): all 34 CommDispId/RsDispId pairs were extracted from the DSX binary; 11/34 command DISPIDs and 8/19 positive Recordset DISPIDs have native callsites. The other 23 command DISPIDs remain unmatched in the scanned listings. See AUD-955.


## Scope and method

Static inspection only of the external VB6 decompiler listings under D:\Ghidra_Loto\Nova pasta. No executable, COM component, database, or DataEnvironment was loaded or run. The binary envJogoBingo.dsx was decoded as UTF-16LE text fragments; command records were extracted from its embedded printable strings and cross-checked against envJogoBingo.dsr and Project.vbp.

## Findings

1. Project.vbp declares Designer=envJogoBingo.dsr and Startup="Sub Main". The project lists modules basCONST.bas, basSORTEIO.bas, and Rotinas.bas, but each corresponding extracted file is zero bytes. A search across the recovered .bas, .frm, .dsr, and .vbp text files found no Sub Main procedure declaration; the only hit is the VBP startup directive at line 30. Therefore the startup entry point is unrecovered, not reconstructed.
2. envJogoBingo.dsr is 863 lines / 47,865 bytes and contains two decompiler procedure bodies: Proc_1_0_47ACD0 and Proc_1_1_47B890. The first contains ADO-style connection property setup for Data Source, Initial Catalog, and User ID; the exception/reporting path names DataEnvironment_Initialize. The second initializes and clears a Variant array. These are decompiler procedure labels, not recovered original VB6 method names; the event association is strongly suggested by the embedded diagnostic string, but the full source-level event declaration is not present.
3. envJogoBingo.dsx is 15,356 bytes and contains 34 command records: 26 query commands and 8 stored-procedure command records. The inventory is preserved in AUD-941-DATAENVIRONMENT-DSX-COMMAND-INVENTORY-20270101.csv.
4. The DSX includes concrete command text for round selection/status/configuration, played-ball lookup, round-jogada lookup/update, winner insertion, cartela/player counts, pre-sale, and stored procedure calls. The presence of a command definition does not prove its runtime callsite, execution order, server-side implementation, or successful database behavior.
5. The DSX connection fragment identifies provider SQLOLEDB.1, catalog DBBingo, and data source metaSQL. Credentials are intentionally not reproduced in this audit. No connection was attempted.
6. The DSX confirms the client-side qryBuscaJogoRodada predicate Fl_Jogou = 0 and qryAtuJogoRodadaAtual update Fl_Jogou = -1, corroborating the client side of AUD-938. It does not settle the possible conflict with the unverified server SQL candidate sp_SORTEIO_Ganhadores; that still requires authoritative server procedure source/version provenance.
7. The stored-procedure record named sp_ProvaveisCartelas_OLD calls dbo.sp_Provaveis; preserve both the DataEnvironment command name and target name rather than normalizing them into one identifier.

## Evidence hashes

| File | Bytes | SHA-256 |
|---|---:|---|
| Project.vbp | 1946 | d7412dbbda2ef4a87d21f40bf60887c3c749ea93be4eab407e121be3f5e1d6b2 |
| envJogoBingo.dsr | 47865 | 893027ee79011d6674ee4c8089c501d878b7f8443b11f6f923840a4433e0e8a7 |
| envJogoBingo.dsx | 15356 | 0587959b2880ef7e93d983af7755fbd980b35a993e50648d4f4f213fed36fb81 |
| basCONST.bas | 0 | e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 |
| basSORTEIO.bas | 0 | e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 |
| Rotinas.bas | 0 | e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855 |

## Reconstruction impact

- DataEnvironment command-definition coverage for this extracted DSX: 34/34 records inventoried. This is inventory coverage, not source-code recovery percentage.
- Sub Main: 0 source declarations recovered; startup remains blocked/unresolved.
- Three project-listed modules (basCONST.bas, basSORTEIO.bas, Rotinas.bas): 0 bytes each in this listing set. Their absence must not be filled with guessed VB6 code.
- The 34 command definitions are static evidence only; none is promoted to an authoritative server-side stored procedure body.

## Next actions
1. Continue mapping the 23 DSX commands without CommDispId callsites, using the numeric inventory and native matches in AUD-955.
1. Trace references to envJogoBingo and its command objects from the form/module disassemblies, recording each runtime callsite and argument binding.
2. Search remaining binary/source evidence for the actual Sub Main body and module contents; do not infer it from startup metadata.
3. Obtain authoritative SQL Server definitions and provenance for the eight stored-procedure targets before reconciling Fl_Jogou semantics.
4. Preserve the external source listing and all untracked reconstruction files; do not overwrite the zero-byte module evidence with speculative source.
