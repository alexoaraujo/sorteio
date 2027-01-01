# AUD-943 - Static trace of DataEnvironment command-object setup (2027-01-01)

## Scope

Follow-up to AUD-942. This audit traces the first native operations after the two literal DataEnvironment command-name lookups in `qryBINGO.bas`. It is limited to statically visible object references, vtable offsets, argument preparation, and local-variable flow. It does not assign undocumented COM member names or claim that a SQL command is executed at any particular callsite.

## Findings

### `sp_NovaRodada` — `Proc_11_1_4A11E0`

- `004A13CD` pushes the literal `sp_NovaRodada` and calls the DataEnvironment receiver's vtable slot `+0x30` at `004A13E1`.
- The HRESULT is checked; the subsequent path calls the same receiver at `+0x4C` (`004A143C`) with the address of local `var_30`, then copies that local into `var_C4`.
- The code prepares a four-DWORD argument block and calls the same DataEnvironment receiver at `+0x48` (`004A14DB`) after pushing the literal `Cd_Rodada` and three numeric arguments (`3`, `1`, `0` in the observed push order).
- The returned local object is transferred through `__vbaObjSet` at `004A1537`; the resulting object is passed to vtable slot `+0x28` on the object previously held in `var_C4` (`004A154D`).
- The procedure later repeats the `+0x4C` / `+0x48` / `+0x28` structural pattern for `Dt_IniSorteio` (beginning at `004A15A8` and `004A165D`).

### `sp_AtuInfoRodada_Config` — `Proc_11_6_4A4860`

- `004A4A59` pushes the literal `sp_AtuInfoRodada_Config` and calls the DataEnvironment receiver's vtable slot `+0x30` at `004A4A6D`.
- The code calls the same receiver at `+0x4C` (`004A4AC8`) with `var_40` as an output location; the resulting object is copied to `var_D4`.
- It prepares a four-DWORD argument block and calls the DataEnvironment receiver at `+0x48` (`004A4B7D`) with the literal `Data` and numeric arguments (`7`, `3`, `0` in the observed push order).
- The returned object is transferred through `__vbaObjSet` at `004A4BD9` and passed to vtable slot `+0x28` on the object held in `var_D4` (`004A4BEF`).
- The same procedure repeats the structural pattern for `Id_Programacao` beginning at `004A4C4A` / `004A4D09`.

## Interpretation and limits

The new evidence extends AUD-942 beyond command-name lookup: both procedures retrieve a named command object, obtain another object through a `+0x4C` call, prepare named DataEnvironment values through `+0x48`, and pass returned objects into a `+0x28` call on a previously retained object. The repeated pattern is consistent with staged DataEnvironment command/parameter setup.

The available evidence does **not** identify the original COM member names for vtable offsets `+0x30`, `+0x4C`, `+0x48`, or `+0x28`. It also does not establish whether `+0x28` adds, binds, or otherwise associates a parameter, nor does it identify the eventual command-execution call. These offsets must remain structural labels until an authoritative interface definition or independently decoded vtable implementation is available.

No SQL body, stored-procedure implementation, database execution, or runtime behavior is certified by this audit. The other 32 DSX names and the existing 23 pending items remain open.

## Evidence sources

- `D:\Ghidra_Loto\Nova pasta\qryBINGO.bas`, `Proc_11_1_4A11E0`, addresses `004A13CD`–`004A154D` and `004A15A8`–`004A165D`.
- `D:\Ghidra_Loto\Nova pasta\qryBINGO.bas`, `Proc_11_6_4A4860`, addresses `004A4A59`–`004A4BEF` and `004A4C4A`–`004A4D09`.
- AUD-941 and AUD-942 DataEnvironment inventory/crosswalk.

## Next actions

1. Continue tracing both procedures after the parameter-object calls to identify later command execution or result retrieval, without assigning names to vtable offsets prematurely.
2. Compare the repeated patterns across the remaining `qryBINGO.bas` procedures and DSX command inventory.
3. Seek authoritative ADO/DataEnvironment interface metadata for the vtable offsets and preserve all unresolved classifications.
