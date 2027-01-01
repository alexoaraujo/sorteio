# AUD-914 - sp_FinalizaRodada ADO parameter ABI and command cache

Date: 2027-01-01
Caller: `frmSorteioRandomico.Proc_15_40_4D1D50` (MethodLinks alias candidate `FinalizarRodada`).

## 1. Callsite and argument contract

At `004D1F3F`, `Proc_15_40_4D1D50` pushes only the address `Me+0x70` and calls `004A3EE0`. The target receives this as its sole explicit argument, `arg_8`; the binder reads the DWORD at `[arg_8]` and wraps it as `VT_I4` (`var_84=3`). The caller therefore supplies the 32-bit `ID_Rodada` field by reference. No second or third explicit argument is pushed at this callsite.

The decompiled source `Nova pasta/qryBINGO.bas` labels VA `004A3EE0` as `Proc_11_5_4A3EE0`. The older AUD-315 procedure inventory labels the same VA `Proc_14_2`. The VA, CommandText and callsite identify one binder; retain the VA as the stable identity and record the export-name drift.

## 2. Command and connection caches

The binder reuses two global objects:

- Command cache: `[004DC138+0x38]`. If null, it creates an `ADODB.Command` using class descriptor `0041C3E0` and stores it in this field.
- Connection cache: `[004DC0A8]`. If null, it creates an object using descriptor `00419654`; this object is assigned to the Command's `ActiveConnection` through Command vtable slot `+0x28`.

The binder then configures:

| VA | Operation | Recovered value |
|---|---|---|
| `004A4085` | Command vtable `+0x50` | `CommandType=4` (`adCmdStoredProc`) |
| `004A40E1` | Command vtable `+0x30` | `CommandText="sp_FinalizaRodada"` |
| `004A413C` | Command vtable `+0x4C` | obtains `Parameters` collection |

## 3. Parameter definition and reuse

On the first-use path, the binder calls `CreateParameter` at `004A41DC` with:

| Field | Value | Evidence |
|---|---:|---|
| Name | `ID_Rodada` | BSTR at `0041D8B8` |
| ADO DataTypeEnum | `3` (`adInteger`) | immediate at `004A41C6` |
| Direction | `1` (`adParamInput`) | immediate at `004A41C4` |
| Size | `4` bytes | immediate at `004A41C2` |
| Value type | `VT_I4` | `var_84=3` at `004A418E` |
| Value source | DWORD `[arg_8]` | read at `004A4186`-`004A418B` |

The resulting Parameter object is appended to `Parameters` at `004A424E` (Parameters vtable `+0x28`).

On the cached-command path, the binder obtains the Parameters collection, selects `Item("ID_Rodada")`, and updates `_Parameter.Value` at `004A44CC` (Parameter vtable `+0x2C`) from the current DWORD `[arg_8]`, again wrapped as `VT_I4` (`var_94=3`). It does not recreate the parameter on each call.

## 4. Execute behavior

The first-use and cached paths call Command.Execute at `004A42EB` and `004A4569`, respectively (Command vtable `+0x44`). The call frame contains literal `-1` and two `VT_ERROR` values `0x80020004` (`DISP_E_PARAMNOTFOUND`) for omitted optional arguments. The returned object is released; no resultset data is consumed by this binder.

## 5. What this proves / does not prove

Confirmed client contract: cached ADO Command for stored procedure `sp_FinalizaRodada`, with one input `ID_Rodada` parameter, `adInteger`, size 4, supplied as `VT_I4` from `Me+0x70`. This resolves the parameter type/direction/size/value-source portion of AUD-315 item 1 for this procedure.

Not recovered: server-side T-SQL body, transaction semantics, triggers, idempotence, or the database effect of executing the procedure. No database call was performed.

## Sources

- `Nova pasta/frmSorteioRandomico.frm` at `004D1F3F`.
- `Nova pasta/qryBINGO.bas` at `004A3EE0`-`004A4841`.
- AUD-315, AUD-904, `basFinalizaRodadaRecuperado.bas` (derived adapter only; not treated as primary evidence).


### Candidate SQL body cross-check (AUD-933)

The candidate SQL body for `sp_FinalizaRodada` has the same sole input `@ID_Rodada int` as this binder and the origin catalog parameter inventory. It marks all game rows except `Cd_Jogada=255` played, sets `Dt_FimRodada`, and updates related `Programacao.Situacao=4`. Source identity is not certified; see AUD-933.
