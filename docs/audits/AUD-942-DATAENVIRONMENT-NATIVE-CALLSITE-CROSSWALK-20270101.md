# AUD-942 - DataEnvironment command-name to native callsite crosswalk (2027-01-01)

## Scope

Follow-up to AUD-941. The 34 names extracted from envJogoBingo.dsx were searched as literal strings in recovered .bas, .frm and .dsr listings under D:\Ghidra_Loto\Nova pasta. This is a textual cross-reference only; it does not assume every command name must occur as a literal in the native listings.

## Results

- Two of the 34 DataEnvironment command names have literal references in qryBINGO.bas: sp_NovaRodada and sp_AtuInfoRodada_Config.
- Each name appears twice, but the two appearances have different roles:
  - sp_NovaRodada: 004A13CD is a command-object accessor pattern in Proc_11_1_4A11E0; 004A1B67 is diagnostic/error-report metadata that passes the command and module names to 004D89D0.
  - sp_AtuInfoRodada_Config: 004A4A59 is a command-object accessor pattern in Proc_11_6_4A4860; 004A5AB3 is diagnostic/error-report metadata to 004D89D0.
- The accessor pattern pushes the DSX command name and invokes an indirect vtable call at [eax+0x30]. The returned object is retained in a local variable. This supports association with the DataEnvironment command object, but this audit does not claim that the call itself executes SQL or establish the full parameter/execute chain.
- The other 32 DSX command names have no exact literal-name match in the scanned recovered .bas/.frm/.dsr text. This is a negative text-search result only, not proof that the commands are unused or dead.

## Evidence table

See AUD-942-DATAENVIRONMENT-NATIVE-CALLSITE-CROSSWALK-20270101.csv for the four literal references and their distinct classifications.

## Reconstruction impact and limits

This crosswalk improves static traceability for two DataEnvironment commands but does not close the 23 DSX command pending items from the existing project ledger. A literal name match is not equivalent to a complete runtime call chain. The aliases of Proc_11_1_4A11E0 and Proc_11_6_4A4860 remain decompiler labels; no original VB6 procedure names are asserted.

## Next actions

1. Trace the returned command objects from 004A13CD and 004A4A59 through parameter binding and execution calls.
2. Search additional source listings and binary string/reference data for the remaining command names, preserving the distinction between command retrieval, execution, and error reporting.
3. Keep the eight stored-procedure target bodies unverified until authoritative SQL definitions and provenance are available.
