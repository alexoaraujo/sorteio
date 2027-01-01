# AUD-942 - Literal DSX command-name strings in native ADO Command setup (2027-01-01)

> Correction (AUD-954): the two literal names below are CommandText values on dynamically created ADODB.Command objects. They are not DataEnvironment.Commands lookups.

## Scope

The 34 command names extracted from `envJogoBingo.dsx` were searched as literal strings in recovered .bas, .frm and .dsr listings under `D:\Ghidra_Loto\Nova pasta`. This is a textual cross-reference only; a missing literal does not prove a command is unused.

## Results

- Two DSX names have literal matches in `qryBINGO.bas`:
  - `sp_NovaRodada`: BSTR pushed at `004A13CD`; ADODB.Command slot `+0x30` called at `004A13E1` (CommandText put). The second occurrence at `004A1B67` is diagnostic/error-report metadata passed to `004D89D0`.
  - `sp_AtuInfoRodada_Config`: BSTR pushed at `004A4A59`; ADODB.Command slot `+0x30` called at `004A4A6D` (CommandText put). The second occurrence at `004A5AB3` is diagnostic/error-report metadata passed to `004D89D0`.
- These are not calls to the DataEnvironment `Commands.Item` collection. The strings configure dynamically created ADO Command objects, cross-mapped in AUD-949/AUD-952/AUD-954.
- The other 32 DSX command names have no exact literal-name match in the scanned listings. This is a negative text-search result only, not proof that the commands are unused or dead.

## Evidence

See `AUD-942-DATAENVIRONMENT-NATIVE-CALLSITE-CROSSWALK-20270101.csv` for the corrected literal-push / CommandText-setter / diagnostic crosswalk and AUD-954 for the COM interface reclassification.

## Reconstruction impact and limits

- The two literal strings are associated with ADO CommandText setup, not with a DataEnvironment command-object lookup.
- No SQL body, stored-procedure implementation, database execution, or runtime behavior is certified.
- AUD-955 extracted all 34 CommDispId/RsDispId pairs and found 11 native CommDispId matches; 23 commands remain without a CommDispId callsite in the scanned listings.
- The 23 pending DSX items remain open.

## Next actions

1. Continue the numeric callsite mapping using the IDs extracted in AUD-955; investigate the 23 unmatched commands.
2. Search late-bound DataEnvironment callsites by those numeric DISPIDs, not only by literal command names.
3. Keep ADO Command objects separate from DataEnvironment `_DECommand` objects in the reconstruction.
