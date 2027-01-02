# AUD-963 - Recordset CLSID, receiver-aware StatusRodada calls, caller def-use and DSX/control reconciliation

Date: 2027-01-02
Branch: `reconstruction/vb6-source-parser-20261230`
Binary: `Sorteio/Sorteio.exe` SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.

## 1. Identity of descriptor 0041A6EC

The PE bytes at VA `0041A6EC` are not an opaque untyped marker. The descriptor begins with a pointer to `0041A6DC`; the first 16 bytes at `0041A6DC` decode as GUID `{00000535-0000-0010-8000-00AA006D2EA4}`. The descriptor is passed to `__vbaNew` at `004CFDC1`/`004CFDC6` in `Proc_15_37_4CFD50`.

Independent host registry corroboration maps that CLSID to `ADODB.Recordset`; `InprocServer32` is `msado15.dll`, and the registered ProgID is `ADODB.Recordset.6.0`. This registry evidence describes the analysis host, not necessarily the exact provider installation used by the original 2004 application.

The receiver is then passed to calls whose HRESULT-failure paths supply IID pointer `00419CCC` to `__vbaHresultCheckObj`. The 16 bytes at `00419CCC` decode as `{0000050E-0000-0010-8000-00AA006D2EA4}`, `Recordset15_Deprecated` in AUD-958. This independently corroborates the instantiated class as `ADODB.Recordset` and the active interface as `Recordset15`.

Assessment: **CLSID/ProgID identity confirmed by PE descriptor plus host registry; Recordset15 receiver interface confirmed by PE IID crosswalk.** No COM activation or application execution was performed.

## 2. All 12 vtable calls in Proc_15_37_4CFD50

The receiver-aware map is in `AUD-963-PROC-15-37-VTABLE-CALLS-20270102.csv`.

| VA | Slot | Receiver IID/interface | Member |
|---|---:|---|---|
| `004CFE7B` | `+0x2C` | `0000050E` Recordset15 | ActiveConnection PUT |
| `004CFED4` | `+0xF0` | `0000050E` Recordset15 | CursorLocation PUT |
| `004CFF33` | `+0x4C` | `0000050E` Recordset15 | CursorType PUT |
| `004CFF8C` | `+0x5C` | `0000050E` Recordset15 | LockType PUT |
| `004D0012` | `+0x70` | `0000050E` Recordset15 | Source PUT |
| `004D0108` | `+0xA0` | `0000050E` Recordset15 | Open |
| `004D0196` | `+0x2C` | `0000050E` Recordset15 | ActiveConnection PUT (second assignment) |
| `004D01FA` | `+0x54` | `0000050E` Recordset15 | Fields GET |
| `004D029A` | `+0x28` | `00000506` Fields15 | Item GET (`StatusRodada`) |
| `004D02F7` | `+0x34` | `0000054C` Field20 | Value GET |
| `004D059B` | `+0x1C` | `A4C466B8-499F-101B-BB78-00AA00383CBB` `_ErrObject` | Number GET |
| `004D0605` | `+0x44` | same `_ErrObject` IID | Raise |

This accounts for all 12 indirect calls in the procedure: 10 ADO calls (eight on Recordset15, one Fields15, one Field20) and two VB runtime Err calls. The same numeric slot must not be named without the receiver IID. The `+0x1C/+0x44` pair is not ADO and is no longer unresolved: the receiver IID is `_ErrObject`, and AUD-958's TypeLib crosswalk identifies `Number` and `Raise`.

## 3. Proc_15_36_4CDC20: corrected def-use of the Boolean

At `004CDE96`, the form method slot `+0x710` is called with `arg_8` as receiver and `arg_8+0x70` as the second argument; the return value is written into a Variant at `var_40`.

At `004CDEE0`, `__vbaVarNot` consumes that Variant and writes a new Variant to `var_50`. `__vbaBoolVarNull` at `004CDEE7` converts/normalizes it; `AX` is stored in `var_BC` at `004CDEED`. The code sign-extends `var_BC` into EDX at `004CDEFD`, tests it at `004CDF04`, and branches at `004CDF06`.

- `var_BC != 0`: jump to `004CDF40`; the `+0x7A4` call is skipped.
- `var_BC == 0`: enter `004CDF0A`; copy the DWORD at `arg_8+0x70` into `var_B4`; pass `arg_8` and `&var_B4` to the form method slot `+0x7A4` at `004CDF31`.

Given the separately established Boolean Variant return of `AchaJogoRodadaAtual`, the sequence is `Not(AchaJogoRodadaAtual(...))` followed by Boolean normalization. Therefore a true return from Acha makes `var_BC` false and enters the branch that invokes `+0x7A4`; a false return makes `var_BC` true and skips it. This is a static control-flow conclusion, not runtime behavior evidence.

`var_2C` is not the condition for the `+0x7A4` call. It is an object local used later as receiver at `004CDFF2` for a separate `+0x7C` call. The previous AUD-960 statement that the branch condition was `var_2C` is superseded by this instruction-level def-use.

The second argument is only proven to originate from the DWORD at `arg_8+0x70`; its semantic field name/type remains unresolved. The call at `+0x7A4` is consistent with the MethodLinks target `Proc_15_37_4CFD50` from AUD-726.

## 4. Native branches that produce the StatusRodada message

`Proc_15_37_4CFD50` stores the integer read from `Field.Value` into `[arg_8+0x7C]` at `004D0345`.

The branch is exact:

- `cmp [arg_8+0x7C], 10` at `004D036E`; values below 10 branch to the warning path at `004D0381`.
- Otherwise `cmp [arg_8+0x7C], 11` at `004D0377`; values 10 or 11 branch to `004D044D`, bypassing the warning.
- Thus the warning path is precisely values `<10` or `>11`; accepted client-side values are the inclusive range `10..11`.

The warning path calls `rtcBeep` twice (`004D0388`, `004D0395`), constructs the message `Rodada não Iniciada ou Terminada !!!` at `004D03E4`, title `INFORMAR BOLA SORTEADA` at `004D03C1`, and calls `rtcMsgBox` at `004D041C` with style `0x40`. It sets `var_28=0` at `004D0447`. The accepted path retains the initial `var_28=0xFFFF` set at `004CFDB4`.

The output Variant is typed `VT_BOOL` (`var_98=0x0B`) and receives `var_28`; it is copied to caller buffer `arg_10` at `004D0714`–`004D072B`. This is the routine's Boolean output. Numeric business definitions of StatusRodada values 10 and 11 remain unverified independently of the client predicate.

## 5. DSX pending inventory and cboProgramacao selector correction

AUD-956's 34-command matrix partitions into:

- 11 `DATAENV_COMM_CALLSITE_FOUND` commands;
- 2 `DYNAMIC_ADO_COMMANDTEXT_LITERAL` commands (`sp_NovaRodada`, `sp_AtuInfoRodada_Config`);
- 3 `ADO_BINDER_RELATION_NO_COMM_CALLSITE` commands (`qryAtuStatusRodada`, `qryVerStatusRodada`, `sp_VenderCartelasPreVenda`);
- 18 `NO_DIRECT_REFERENCE_FOUND_IN_SCANNED_CORPUS` commands.

The 23 commands outside the first class are not 23 proven dead commands. The 2 dynamic literals and 3 binder relations have positive but different evidence; 18 have no direct reference in the scanned corpus. AUD-955's decoded-immediate scan did not discover additional executable CommDispId/RsDispId references; its two hits were false positives (`ljmp` selector and `retf` operand). These remain open for further DSR/DSX metadata, dynamic dispatch and source provenance analysis.

The five `cboProgramacao` selectors previously described as DISPID `-5` are **not** `-5`. AUD-907/AUD-936/AUD-935 show the exact pushed value `0xFFFFFDFB` (signed `-517`), TypeLib member `_DSSDBCombo.Text`, return type BSTR, at `004B3CA5`, `004B3D48`, `004B179B`, `004B1849`, and `004D74B8`. These five calls are TypeLib-confirmed Text getters. The distinct selector `0x8001000D` at `004BBFAE` is still an unresolved form-accessor selector; it is not a `_DSSDBCombo` TypeLib DISPID.

## 6. Limits and next evidence targets

- The local host registry reports `ADODB.Recordset.6.0`; this does not prove the exact historical ADO provider/runtime version on the original application machine.
- No SQL Server, database, COM activation, OCX or application runtime was executed.
- The meaning of the caller's `arg_8+0x70` field and the business meanings of StatusRodada 10/11 require independent schema/provenance.
- The 18 DSX commands without direct references remain candidates for deeper DataEnvironment serialized metadata, hidden dispatch paths and original source artifacts; do not classify them as unused.
- `0x8001000D` still needs wrapper/accessor translation evidence; the five `-517` Text getters are closed.

## Sources

- `Sorteio/Sorteio.exe`, SHA-256 above; PE bytes at VA `0041A6EC`, `0041A6DC`, `00419CCC`.
- `D:\Ghidra_Loto\Nova pasta\frmSorteioRandomico.frm`, `Proc_15_36_4CDC20` (`004CDC20`–`004CE2A0`) and `Proc_15_37_4CFD50` (`004CFD50`–`004D0740`).
- Host registry `HKCR\CLSID\{00000535-0000-0010-8000-00AA006D2EA4}` and its `ProgID`/`InprocServer32` subkeys.
- AUD-907, AUD-935, AUD-936, AUD-948, AUD-955, AUD-956, AUD-958, AUD-960, AUD-961, AUD-962.
