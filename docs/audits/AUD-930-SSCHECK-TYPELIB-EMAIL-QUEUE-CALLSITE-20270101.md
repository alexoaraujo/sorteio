# AUD-930 - ssa3d30.ocx TypeLib: chkEnviarEmail / ISSCheck.Value

Date: 2027-01-01
Callsite: `frmSorteioRandomico.Proc_15_40_4D1D50`, `004D29AB`-`004D29FB`.

## 1. Binary and static TypeLib inventory

The tracked binary `Sorteio/ssa3d30.ocx` and external copy `D:\Ghidra_Loto\Nova pasta\ssa3d30.ocx` are byte-identical by SHA-256:

- Size: 345,544 bytes.
- SHA-256: `455461CA3F246C07F8B7F8C1E56719E7B21F5FF0D30710D857F1E2DA7E733845`.
- LIBID: `065E6FD1-1BF9-11D2-BAE8-00104B9E0792`.
- Static parser: `tools/vb6_typelib_inventory.py` (MSFT TypeLib resource; no COM activation, registration, loading, or execution).
- Inventory: 58 TypeInfos, 348 functions, 261 variables. One initial TypeInfo name is malformed in the parser output; the target `ISSCheck` TypeInfo is parsed fully (17/17 functions).

Relevant TypeInfos:

| TypeInfo | Index | IID | Parsed members |
|---|---:|---|---:|
| `ISSCheck` | 49 | `065E6FE0-1BF9-11D2-BAE8-00104B9E0792` | 17 functions |
| `SSCheck` | 52 | `065E6FE3-1BF9-11D2-BAE8-00104B9E0792` | coclass entry |
| `Constants_CheckBoxValue` | 21 | enum/constants TypeInfo | 3 variables |
| `ISSButtonBase` | 36 | `065E6FD4-1BF9-11D2-BAE8-00104B9E0792` | 35 functions |

## 2. `ISSCheck.Value` member

The `ISSCheck` TypeInfo declares:

| Member | DISPID | Invocation | Vtable byte offset | Type descriptor |
|---|---:|---|---:|---|
| `Value` | `0x0000002F` | PROPERTYGET | `+0x160` | parser reports a user-defined/opaque enum-like type |
| `Value` | `0x0000002F` | PROPERTYPUT | `+0x164` | parser reports USERDEFINED descriptor |

The same TypeLib contains `Constants_CheckBoxValue` with symbolic entries `ssCBUnchecked`, `ssCBChecked`, and `ssCBGrayed`. The current parser does not resolve the `ISSCheck.Value` HREFTYPE to that named enum or recover the numeric values, so this audit does not assign numeric values to those constants.

Important receiver distinction: `ISSButtonBase` also has a `Value` property at DISPID `0x2F`, but its signature is BOOL. The `chkEnviarEmail` receiver is ControlInfo type `Threed.SSCheck`, so the applicable member evidence is `ISSCheck.Value`, not `ISSButtonBase.Value`. A matching DISPID alone is not sufficient to transfer a signature between interfaces.

## 3. Native callsite correlation

- ControlInfo maps `chkEnviarEmail` to ID 45, type `Threed.SSCheck`; getter candidate is `+0x3AC` (`AUD-898`).
- `004D29AB`: `arg_8` form receiver invokes getter candidate `+0x3AC`; returned object is stored in `var_60`.
- `004D29A0`: pushes DISPID `0x2F`.
- `004D29C1`: `__vbaLateIdCallLd` invokes that DISPID on the returned control object.
- `004D29CB`: converts the result Variant to I4 (`__vbaI4Var`).
- `004D29D1`-`004D29D9`: normalizes the integer to a Boolean-like 0/1 word; `004D29FB` branches on zero/nonzero.
- The nonzero branch obtains the prepared ADO Command at `Me+0xB4`, assigns `Parameters.Item("ID_Rodada").Value = Me+0x70`, and executes `INSERT INTO Rodada_EmailGanhador (ID_Rodada) VALUES(?)` (`AUD-904`).

This is strong static receiver/member correlation: ControlInfo type `Threed.SSCheck` + getter `+0x3AC` + TypeLib `ISSCheck.Value` DISPID `0x2F` + native late-bound call. It is not runtime pointer identity proof.

## 4. Recovered behavior and limits

The code queues the current `ID_Rodada` for winner-email processing whenever `chkEnviarEmail.Value` converts to a nonzero I4. It does not prove that an email is sent by this procedure; the visible operation is an INSERT into `Rodada_EmailGanhador`.

Because `ISSCheck.Value` is enum-like and the TypeLib exposes three symbolic states, the native nonzero test may treat more than one state as enabled. Numeric values for `ssCBUnchecked`, `ssCBChecked`, and `ssCBGrayed` were not decoded here; do not claim whether the grayed state passes the branch.

The separate `cmdCancelar` property operation at `004D358F` still uses form-accessor selector `0x8001000D`. This audit does not map that selector to `ISSBase.Enabled` or any other control property. `ISSBase.Enabled` has TypeLib DISPID `0xFFFFFDFE`, which is not the same value as the form-accessor selector.

## Sources

- `Sorteio/ssa3d30.ocx` (SHA-256 above), static MSFT TypeLib resource.
- `tools/vb6_typelib_inventory.py` output in `C:\Temp\ssa3d30_typelib_audit` (temporary, not committed).
- `Nova pasta/frmSorteioRandomico.frm`, `004D29AB`-`004D29FB` and `004D2A21`-`004D2C0B`.
- AUD-728, AUD-898, AUD-904, AUD-912, AUD-830.
