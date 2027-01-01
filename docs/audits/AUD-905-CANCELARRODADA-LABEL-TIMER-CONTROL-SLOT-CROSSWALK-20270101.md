# AUD-905 - CancelarRodada: Label, Timer, and command-control slot crosswalk

Date: 2027-01-01
Native procedure: `frmSorteioRandomico.Proc_15_18_4B0730` (entry `004B0730`).
MethodLinks alias: `CancelarRodada` (candidate; preserve the native `Proc_15_*` symbol).
Binary: `Sorteio.exe`, SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.

## 1. Caller and confirmation gate

- `cmdCancelar_UnknownEvent_9` at `004B0420` calls form slot `+0x724` to target `004B0730`, passing additional values `10` and `1`.
- `Form_Unload` at `004B6F90` also calls slot `+0x724` to `004B0730`, with an additional value `11`. Do not assume the unload path is the same interaction as the button path.
- The procedure checks `IsMissing(arg_C)` at `004B078F`. When missing, it constructs a Boolean True Variant. It prepares title `Sorteio Rand?mico` and message `Confirma Interrup??o da rodada ?`, then calls `rtcMsgBox` at `004B086C`.
- The return is compared with `6` at `004B0874`. A response other than `6` branches to `004B102C`; the affirmative path continues through the interruption operations below. The full formal signature and semantics of the extra caller arguments remain unresolved.

## 2. Timer and `lblRodada` TypeLib resolution

The confirmed path obtains `tmrSorteio` (ControlInfo ID 5, `VB.Timer`, getter candidate `+0x30C`) at `004B08BE` and sets Timer `Enabled=False` through slot `+0x5C` at `004B08E6`.

It obtains `lblRodada` (ControlInfo ID 38, `VB.Label`, getter candidate `+0x390`) repeatedly. The object is checked against the `VB6._Label` IID `33AD4ED9-6699-11CF-B70C-00AA0060D393` (IID pointer `00419F6C`). AUD-901's corrected official TypeLib mapping applies; do not reuse the superseded slot names in the initial AUD-900 revision.

| VA | Slot | Correct `_Label` member | Raw argument / result |
|---|---:|---|---|
| `004B0A43` | `+0x54` | `put_Caption` | assembled interruption message |
| `004B0AF0` | `+0x6C` | `put_ForeColor` | `0x80` |
| `004B0B75` | `+0x8C` | `put_Height` | `0x43CD0000` (Single 410.0) |
| `004B0C00` | `+0x7C` | `put_Top` | `0x41200000` (Single 10.0) |
| `004B0C80` | `+0x1C8` | `Refresh` | no arguments |

The Caption is assembled from `Rodada N? `, a 16-bit value read from `Me+0x74`, ` - Interrompida !!!`, `vbCrLf`, and `A Pr?-Venda foi desabilidata.` (literal spelling preserved). This is not the `ID_Rodada` field: the binder call below uses `Me+0x70`.

This resolves the prior AUD-646 uncertainty for the `lblRodada` calls specifically. It does not resolve the late-bound `Threed.SSCommand` property calls below.

## 3. Interruption and next-programming calls

At `004B0D86`, the routine dispatches form slot `+0x7C8` to native target `004D6DA0` (MethodLinks alias candidate `ProximaProgramacao`). At `004B0D9A`, it calls helper `004AA570`, correlated by AUD-652 to the ADO binder `sp_InterrompeRodada`, with `ID_Rodada` from `Me+0x70` (`adInteger`, Input, 4 bytes).

The call to `004A3230` at `004B0D68` is also present, with a Word value `5` and an address based on `Me+0x44`; its contract remains unresolved. The procedure writes raw values to form fields `+0x34` (`0xFFFF`), `+0x36` (`0`) and `+0x38` (`0`) at `004B0DA9`, `004B0DB9` and `004B0DC9`; their business names are not assigned here.

The client path therefore reaches `sp_InterrompeRodada`, not `sp_CancelaRodada`. The separate SQL helper/planned `cancel_round_plan` must not be substituted for this observed UI path. AUD-669 documents the distinction. The SQL body summarized in AUD-708 comes from a separate schema copy and retains its provenance caveat; this audit establishes the client binder call, not production database execution.

## 4. Command controls: known receivers, unknown dispatch member

The procedure obtains five `Threed.SSCommand` controls and passes selector `0x8001000D` to each form accessor, then calls `__vbaLateIdSt` on the returned wrapper. Their ControlInfo identities and raw Boolean values are:

| VA getter | Control / ID | Getter candidate | LateIdSt VA | Raw Boolean |
|---|---|---:|---|---|
| `004B0E27` | `cmdCancelar` / 50 | `+0x3C0` | `004B0E39` | False |
| `004B0EA0` | `cmdVerVenda` / 48 | `+0x3B8` | `004B0EB2` | False |
| `004B0F19` | `cmdPlay` / 47 | `+0x3B4` | `004B0F2B` | True |
| `004B0F92` | `cmdPause` / 46 | `+0x3B0` | `004B0FA4` | False |
| `004B100B` | `cmdProgramacao` / 52 | `+0x3C8` | `004B101D` | True |

The dispatch property name is unresolved for all five controls. Do not assign a property name to selector `0x8001000D` (such as `Enabled` or `Visible`) without an exact TypeLib/IID mapping. The Boolean values are recorded as raw arguments only.

## 5. Corrected interpretation and limits

1. The button's user-facing ?Cancelar? action is an interruption flow: after affirmative confirmation, the client calls `sp_InterrompeRodada` through `004AA570`. This is not evidence that `sp_CancelaRodada` is called.
2. The `lblRodada` and `tmrSorteio` COM members are now resolved by ControlInfo + IID + TypeLib slot. The five `SSCommand` late-bound property names remain unresolved.
3. `ProximaProgramacao` is a MethodLinks alias candidate at target `004D6DA0`; do not merge it with `VerHorarioSorteio` (`004D64C0`) or `IniciaRodada` (`004BA3C0`).
4. The binder contract is `ID_Rodada/adInteger/Input/4`; the SQL body evidence and provenance are separate (AUD-652/AUD-708).
5. The `cmdCancelar_UnknownEvent_9` name is a decompiler work label, not proof that the original event was `Click`. The Form_Unload caller with argument `11` remains a distinct call path.
6. No original VB6 source was synthesized or modified; no OCX/ActiveX/COM runtime or SQL database was executed.

## Sources

- `D:\Ghidra_Loto\Nova pasta\frmSorteioRandomico.frm`, `Proc_15_18_4B0730`, callers `004B0420` and `004B6F90`.
- `OBJECTINFO_CONTROLES_COMPLETO.csv`, `ACCESSORS_CALLS_COMPLETO.csv`, `COM_LATEID_CORRELACAO_V2.csv`, `FORM_METHODLINKS_V3.csv`.
- AUD-646, AUD-652, AUD-669, AUD-708 and AUD-901.
