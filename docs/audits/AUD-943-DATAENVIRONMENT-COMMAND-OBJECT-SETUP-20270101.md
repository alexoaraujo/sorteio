# AUD-943 - Static trace of ADO Command/Parameter setup in two DSX-related procedures (2027-01-01)

> Correction (AUD-954): the callsites in this audit are ADODB.Command/Parameter operations, not calls on a DataEnvironment receiver. The original structural addresses remain valid.

## Scope

Follow-up to AUD-942. This audit traces object creation, CommandText setup, Parameters access and parameter-object setters in two procedures. The DataEnvironment `_DECommand` interface is ruled out by the TypeLib signature comparison in AUD-954. The ADO TypeLib itself was not found in the standard directories searched, so member names beyond the CommandText setter remain structural candidates.

## Findings

### `sp_NovaRodada` — `Proc_11_1_4A11E0`

- A new ADO Command object is created at `004A1263` and stored in global slot `004DC140` (+0x08), as mapped in AUD-952.
- `004A13CD` pushes the BSTR `sp_NovaRodada`; `004A13E1` calls slot `+0x30` on that Command object. This is the CommandText put operation.
- `004A143C` calls slot `+0x4C` on the same Command object and returns an object into local `var_30), later copied to `var_C4`. This matches a Parameters getter candidate.
- `004A14DB` calls slot `+0x48` with the named value `Cd_Rodada` and numeric arguments. The object return and argument pattern match a CreateParameter candidate.
- The returned object is transferred through `__vbaObjSet` at `004A1537`; `004A154D` calls slot `+0x28` on that returned Parameter object. This is a property setter; `Value` is a candidate member name, not confirmed by an ADO TypeLib in this audit.
- The procedure repeats the parameter-binding structure for `Dt_IniSorteio`; the second Parameter-object setter is at `004A165D`.

### `sp_AtuInfoRodada_Config` — `Proc_11_6_4A4860`

- A new ADO Command object is created at `004A48E3` and stored in global slot `004DC174` (+0x3C), as mapped in AUD-952.
- `004A4A59` pushes the BSTR `sp_AtuInfoRodada_Config`; `004A4A6D` calls slot `+0x30` on that Command object (CommandText put).
- `004A4AC8` calls slot `+0x4C` and returns an object into local `var_40), later copied to `var_D4` (Parameters getter candidate).
- `004A4B7D` calls slot `+0x48` with the named value `Data` and numeric arguments (CreateParameter candidate).
- The returned object is transferred through `__vbaObjSet` at `004A4BD9`; `004A4BEF` calls slot `+0x28` on the returned Parameter object (property setter; Value candidate).
- The second named value `Id_Programacao` is assigned through a Parameter-object setter at `004A4D09`.

## Interpretation and limits

- The observed receiver flow and argument/return shapes match dynamically created ADO Command and Parameter objects.
- The DataEnvironment `_DECommand` interface is not the receiver: its +0x30 is CacheSize put, +0x4C is CommandText get, +0x48 is ConnectionName put, and +0x28 is CommandType put. Those signatures do not match the observed BSTR CommandText assignment, object-returning Parameters access, multi-argument parameter creation, and setter on a separate Parameter object. See AUD-954.
- +0x30 is identified as CommandText put. +0x4C Parameters getter and +0x48 CreateParameter are strong candidates. +0x28 is a setter on the returned Parameter object; Value remains a candidate, not TypeLib-confirmed.
- This audit does not establish the final Execute call or certify SQL execution. Related Execute callsites and command definitions are covered by AUD-949/AUD-951.
- The remaining DSX command names and the 23 pending DSX items remain open.

## Evidence sources

- `D:\Ghidra_Loto\Nova pasta\qryBINGO.bas`, `Proc_11_1_4A11E0`, addresses `004A1263`–`004A165D`.
- `D:\Ghidra_Loto\Nova pasta\qryBINGO.bas`, `Proc_11_6_4A4860`, addresses `004A48E3`–`004A4D09`.
- AUD-949/AUD-952 for ADO Command creation and global slots.
- AUD-954 and its TypeLib inventory for the DataEnvironment interface comparison.

## Next actions

1. Continue tracing the Execute/result path without treating the parameter setter as execution.
2. Search DSX commands by numeric `CommDispId` / `RsDispId`.
3. Obtain the ADO TypeLib to confirm the remaining ADO member names, especially the Parameter property setter.

## Correction AUD-958 - ADO receiver-aware TypeLib mapping

A TypeLib ADO 6.1 registrada no host foi extraida de `msado15.dll`; o executavel referencia os IIDs ADO legados `Command15_Deprecated`, `_DynaCollection`, `Parameters_Deprecated` e `_Parameter_Deprecated`. O slot `+0x28` nao e um unico setter: seu significado depende do IID do receptor.

- `004A132C` e `004A49B8`: `Command15_Deprecated.ActiveConnection PROPERTYPUT` (`+0x28`).
- `004A154D`, `004A165D`, `004A4BEF`, `004A4D7B`, `004A4F09`: `_DynaCollection.Append` (`+0x28`), recebendo o objeto criado por `CreateParameter`.
- `004A5772`, `004A58FC`, `004A5A88`: `_Parameter_Deprecated.Value PROPERTYGET` (`+0x28`), usado no copyback.
- `004A18A3`, `004A1A4B`, `004A519C`, `004A5347`, `004A54F4`: `_Parameter_Deprecated.Value PROPERTYPUT` (`+0x2C`).
- `004A1385` e `004A4A11`: `CommandType PROPERTYPUT` (`+0x50`); valor 4, consistente com `adCmdStoredProc`.
- `004A1AE8`, `004A4FA6`, `004A5591`: `Command15_Deprecated.Execute` (`+0x44`).
- `004A1CCC` e `004A5C1E`: o IID passado ao verificador e `_ErrObject`, portanto nao sao chamadas ADO `Execute`; o membro exato de `_ErrObject +0x44` nao foi confirmado.

A sequencia `sp_NovaRodada` tem dois parametros criados com Value inicial Missing, adicionados por Append, preenchidos via Value PUT e executados uma vez. `sp_AtuInfoRodada_Config` cria tres parametros com valores iniciais tipados, executa, atualiza os tres Values, executa novamente e le os tres Values para copyback. Ver AUD-958 para assinaturas e limites. Esta secao supersede a interpretacao anterior de `+0x28` como setter de `Parameter.Value`.

### Callsite address correction from AUD-958

A revisao da sequencia completa corrige dois pontos do quadro inicial: para `Dt_IniSorteio`, `CreateParameter` e o callsite `004A165D` (`+0x48`) e `Parameters.Append` e `004A16CF` (`+0x28`); `004A15BB` e um `Parameters GET`. Em `sp_AtuInfoRodada_Config` existem tres pares `CreateParameter/Append`: `Data` (`004A4B7D`/`004A4BEF`), `Id_Programacao` (`004A4D09`/`004A4D7B`) e `Cd_Rodada` (`004A4E97`/`004A4F09`). A sequencia completa, incluindo `Parameters.Item`, `Parameter.Value PUT/GET`, `Command.Execute` e os IIDs de erro, esta no CSV AUD-958.
