# AUD-904 - FinalizarRodada ADO, pause, and next-round scheduling flow

Date: 2027-01-01
Native procedure: `frmSorteioRandomico.Proc_15_40_4D1D50` (entry VA `004D1D50`).
MethodLinks alias: `FinalizarRodada` (candidate; `name_match_status=DIVERGENTE`).
Binary: `Sorteio.exe`, SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.

## 1. Entry and visible state

`SortearBola` tests the `FimRodada` output and, when nonzero, dispatches form slot `+0x7B0` at `004D17E5`. MethodLinks maps this slot to `Proc_15_40_4D1D50`; the alias `FinalizarRodada` is semantically consistent with the body but is not certified as the original source name.

At entry, the procedure obtains `lblAviso` (ControlInfo ID 3, candidate getter `+0x304`), sets Caption to `Rodada Finalizada !!!` (`VB6._Label.put_Caption`, `+0x54`), obtains it again and calls `VB6._Label.Refresh` (`+0x1C8`). It then obtains `tmrSorteio` (ID 5, getter `+0x30C`) and sets Timer `Enabled=False` (`+0x5C`). The `_Label.Refresh` slot is derived from the `VB6._Label` TypeLib member order and IID `33AD4ED9-6699-11CF-B70C-00AA0060D393`.

## 2. Stored-procedure binder and winner recordset

At `004D1F3F`, the procedure pushes only `Me+0x70` (`ID_Rodada`) and calls binder `004A3EE0`; the callee receives that pointer as `arg_8` and reads a DWORD (`VT_I4`). The source export labels the target `Proc_11_5_4A3EE0`; AUD-315 labels the same VA `Proc_14_2` (numbering drift, not a second target). The binder reuses Command cache `[004DC138+0x38]` and Connection cache `[004DC0A8]`, configures `CommandText="sp_FinalizaRodada"` / `CommandType=4` (`adCmdStoredProc`), and creates one `ID_Rodada` input parameter (`adInteger`, size 4, `VT_I4` from `Me+0x70`). On later calls it updates `Parameters.Item("ID_Rodada").Value` rather than recreating the parameter. Execute paths are `004A42EB` and `004A4569`. See AUD-914 for the full ADO ABI. The server-side T-SQL body is not established by this client audit.

The client then creates an `ADODB.Recordset` object (`Recordset15` IID `0000050E-0000-0010-8000-00AA006D2EA4`; class descriptor `0041A6EC`). If global Connection object `004DC0A8` is null, it is created using descriptor `00419654`. The Recordset's `ActiveConnection` is set to that connection. TypeLib-anchored calls configure:

- `CursorLocation=3` (`adUseClient`) via `Recordset15` slot `+0xF0` at `004D205E`.
- `CursorType=1` via slot `+0x4C` at `004D20BD`.
- `LockType=4` via slot `+0x5C` at `004D2116`.
- `Source` via slot `+0x70` at `004D21E2`.
- `Open` via slot `+0xA0` at `004D22E4` (five arguments; optional values include `DISP_E_PARAMNOTFOUND`/`-1`).

The inline SQL is assembled as:

```sql
select Jog.Cd_Jogador, Jog.Apelido, Jog.EMail, Jog.FormatoEMail,
       Gan.Cd_Jogada, Gan.Vl_Premio, EMail_FromName,
       EMail_FromAddress, EMail_RemoteHost
from GanhadoresRodada Gan
left join Jogador Jog on Jog.Cd_Jogador = Gan.Cd_Jogador
left join CadFranquia on CadFranquia.Cd_Franquia = Jog.Cd_Franquia
Where ID_Rodada = <Me+0x70>
```

There is no explicit `Fl_Cancelada` predicate in this inline SELECT. The code obtains `EOF`, `Fields`, and `Fields.Item` twice for the two winner fields, then reads the `Field.Value` through the `Recordset15`, `Fields15` (IID `00000506-0000-0010-8000-00AA006D2EA4`) and `Field20` (IID `0000054C-0000-0010-8000-00AA006D2EA4`) interfaces. The recovered loop reads `Vl_Premio` and `Cd_Jogador`, formats the prize amount (two decimal places, decimal separator normalized to `.`), and executes:

```sql
UPDATE Jogador
SET Premios = Premios + <formatted Vl_Premio>
WHERE Cd_Jogador = <Cd_Jogador>
```

The update is executed through `Connection15.Execute` (IID `00000515-0000-0010-8000-00AA006D2EA4`, slot `+0x40`, callsite `004D284F`). The loop advances with `Recordset15.MoveNext` (`+0x90`, `004D28C5`), tests `EOF` (`+0x50`, `004D23D9`) and closes the Recordset (`+0x80`, `004D2927`). The recovered client block updates `Jogador.Premios`, not `PremioLiquido`. No explicit client-side transaction around this loop is visible; atomicity/idempotence are not inferred.

## 3. Optional email queue (not an SMTP send)

The procedure obtains `chkEnviarEmail` (ControlInfo ID 45, `Threed.SSCheck`, getter candidate `+0x3AC`) and late-binds DISPID `0x2F` at `004D29C1`. AUD-930 parses the tracked `ssa3d30.ocx` TypeLib and identifies `ISSCheck.Value` at DISPID `0x2F` (IID `065E6FE0-1BF9-11D2-BAE8-00104B9E0792`). The call result is converted to I4 and normalized to zero/nonzero before the email-queue branch. This is strong static receiver/member correlation; runtime pointer identity is not proven. The property type is enum-like/user-defined; the TypeLib has `ssCBUnchecked`, `ssCBChecked`, and `ssCBGrayed`, but numeric assignments remain unresolved.

When the value is nonzero, the procedure reuses the form's prepared ADO Command at `Me+0xB4`. Its command text is initialized in `Form_Load` as `INSERT INTO Rodada_EmailGanhador (ID_Rodada) VALUES(?)`. The procedure obtains `Parameters` (`Command15 +0x4C`, `004D2A21`), selects `Parameters.Item("ID_Rodada")` (`Parameters +0x30`, `004D2AC4`), assigns the round ID through `_Parameter.Value` (`+0x2C`, `004D2B62`) and executes `Command15.Execute` (`+0x44`, `004D2C0B`). This is an enqueue of `ID_Rodada` in `Rodada_EmailGanhador`; this procedure does not establish that an SMTP message is sent. Although the winner SELECT includes email-related columns, the recovered loop's prize-update path does not prove their use by a mail sender. The email service/worker remains outside this audit.

## 4. Pause record and visible message

At `004D2CA4`, the procedure calls helper `00487650` (`RodadaEmPausa`) with `ID_Rodada` and ByRef outputs. The helper calls cached binder `rsPausa` at `004A25E0`, checks `Recordset15.EOF`, and reads `UsuPausa` and `Dt_Pausa` through the ADO Fields/Field interfaces. It returns false when no pause row exists; otherwise it returns true and supplies the user and date/time.

When paused, the procedure calls form slot `+0x730` at `004D2CC4`, whose MethodLinks target is `004B2140` (alias candidate `cmdPause_Click`). The target handler writes `0xFFFF` to `Me+0x6C` (`Fl_Pausa`) at `004B21B5`, sets the `cmdPause` control false and `cmdPlay` true through form-accessor selector `0x8001000D`, then `__vbaLateIdSt` on the returned wrapper, and sets `lblProxSorteio.Caption` to `Pr?x` before refreshing it. The dispatch property name remains unresolved. It then updates `lblQtArmado` (ControlInfo ID 6, `VB.Label`, getter `+0x310`) with a message beginning `Pausa das Rodadas efetuada por: `, followed by the pause user and formatted time/date (`hh:mm` and `dd/mm`). The final Caption setter is at `004D330D` (`_Label.put_Caption`, `+0x54`); `VB6._Label.Refresh` follows at `004D338D` (`+0x1C8`). The same `lblQtArmado` is the label identified in AUD-903 as the recipient of the `Qt_JogadoresParaBater`/`DescJogada` status during `SortearBola`.

## 5. Next-round scheduling

The scheduling branch reads `Me+0x6C` (`Fl_Pausa`, identified by the handler store at `004B21B5`). When `Fl_Pausa` is zero, it calls `Dt_Servidor` helper `004A1DE0` (observed at `004D33FA` and `004D3444`) and compares the server time with the form date/time field `Me+0x44`. If the server time has passed the stored schedule, it updates `Me+0x44`, dispatches form slot `+0x7C4` at `004D345F` (MethodLinks target `004D64C0`, alias candidate `VerHorarioSorteio`), then dispatches slot `+0x75C` at `004D348C` (target `004BA3C0`, alias candidate `IniciaRodada`). If the output word at local `var_13C` is nonzero, the procedure obtains `tmrIniSorteio` (ControlInfo ID 4, getter `+0x308`) and sets Timer `Enabled=True` (`+0x5C`, `004D34D9`). This is a conditional next-round/start-timer path, not proof that every finalization immediately starts a new round.

On the alternate `Fl_Pausa != 0` branch, the procedure obtains `cmdCancelar` (ControlInfo ID 50, `Threed.SSCommand`, getter `+0x3C0`) and performs a late-bound property put with form-accessor selector `0x8001000D` and Boolean false (`004D358F`). The property name remains unresolved; it must not be labeled `Enabled` without a TypeLib/IID proof.

## 6. Confirmed ControlInfo mapping

| Control | ControlInfo ID | Getter candidate | Type |
|---|---:|---:|---|
| `lblAviso` | 3 | `+0x304` | `VB.Label` |
| `tmrIniSorteio` | 4 | `+0x308` | `VB.Timer` |
| `tmrSorteio` | 5 | `+0x30C` | `VB.Timer` |
| `lblQtArmado` | 6 | `+0x310` | `VB.Label` |
| `chkEnviarEmail` | 45 | `+0x3AC` | `Threed.SSCheck` |
| `cmdCancelar` | 50 | `+0x3C0` | `Threed.SSCommand` |

The getter offsets are ControlInfo-derived candidates using `0x2F8 + 4*control_id`; they are not independent proof of the runtime pointer returned by each getter. The callsite, ControlInfo name/type, IID/slot and subsequent member use provide the structural correlation.

## 7. Evidence limits

- `FinalizarRodada`, `cmdPause_Click`, `VerHorarioSorteio`, and `IniciaRodada` are MethodLinks aliases with divergent name-match status. Keep native `Proc_15_*` symbols as the authoritative identifiers.
- The `sp_FinalizaRodada` binder contract is identified; the original server-side T-SQL body, transaction boundaries, and idempotence are not established by this client flow.
- The inline winner query has no explicit `Fl_Cancelada` filter. Do not infer how cancelled rounds are excluded elsewhere.
- The email checkbox branch queues the round ID; no SMTP `Send` call is proven in this procedure.
- `cmdCancelar` form-accessor selector `0x8001000D` remains unresolved. `Fl_Pausa` is identified by the `cmdPause_Click` handler store at `004B21B5`.
- This is static x86/TypeLib reconstruction, not dynamic runtime equivalence or original VB6 source recovery. No original FRM/FRX or source module was created or modified.

## Sources

- `D:\Ghidra_Loto\Nova pasta\frmSorteioRandomico.frm`, `Proc_15_40_4D1D50` (entry `004D1D50`) and caller `Proc_15_38_4D0750` (`004D17E5`).
- `COM_VTABLE_SLOTS.md`, `ADO_25_CALLS_PE_V2.csv`, `BINDERS_CORPOS_E_ERROS.md`, `OBJECTINFO_CONTROLES_COMPLETO.csv`, `REVISAO_CONTROLINFO_COMPLETO.md`, `REVISAO_AGENDA_CONSULTAS.md`, `REVISAO_DE_CALL_GRAPH.md`, `INICIA_FINALIZA_RODADA.md`, `basFinalizaRodadaClienteRecuperado.bas`.
- `AUD-726-FORM-METHODLINKS-VA-122.csv`, `AUD-902-INICIARODADA-LABEL-LAYOUT-BRANCH-20270101.md`, and `AUD-903-SORTEARBOLA-IMAGE-CARTELA-UI-FLOW-20270101.md`.


### SSCheck TypeLib refinement (AUD-930)

The provisional DISPID `0x2F` Value label is now resolved against the tracked `ssa3d30.ocx` TypeLib: `ISSCheck.Value` (getter `+0x160`, setter `+0x164`). The callsite converts the result to I4 and tests nonzero before queuing `ID_Rodada`. The TypeLib exposes unchecked/checked/grayed symbolic states, but the numeric enum values are not recovered; do not assume how the grayed state is treated. `cmdCancelar` selector `0x8001000D` remains unresolved and is not equated to `ISSBase.Enabled`.


### Candidate server SQL body (AUD-933)

A candidate `sp_FinalizaRodada` body exists on branch `decompiler`. It matches the one-input `@ID_Rodada int` catalog signature and client ABI, and performs: mark `Rodada_Jogadas` played except `Cd_Jogada=255`, set `Rodadas.Dt_FimRodada=GETDATE()`, and set the related `Programacao.Situacao=4` (candidate comment: schedule completed). The origin catalog body remains truncated and the candidate script uses `dbBingo`, not proven identical to `dbBingo_Origem_2004`; see AUD-933.
