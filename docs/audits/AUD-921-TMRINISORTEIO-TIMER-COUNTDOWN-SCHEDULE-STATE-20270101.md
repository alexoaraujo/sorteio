# AUD-921 - tmrIniSorteio_Timer countdown and schedule-state transitions

Date: 2027-01-01
Procedure: `frmSorteioRandomico.tmrIniSorteio_Timer`.

## 1. Timer entry and guard

At `004B8CFB`-`004B8D23`, the procedure obtains a Timer object through form getter candidate `+0x308` and calls vtable slot `+0x5C` with `0`, disabling it while the event is processed. AUD-727 maps `VB6._Timer` IID `33AD4F29-6699-11CF-B70C-00AA0060D393`, slot `+0x5C`, to `put_Enabled`.

It then tests raw I2 field `[Me+0x36]` at `004B8D74`-`004B8D7F`; if zero, it exits to `004B9B6B`. The field's semantic name is not established. Getter `+0x308` is consistent with event name `tmrIniSorteio_Timer`; an independent ControlInfo name for ID 4 was not recovered in the available crosswalk.

## 2. Countdown and first branch

The procedure computes `DateDiff("s", [004DC284] global Date value, Me+0x44)` at `004B8D8B`-`004B8DD0`, converts the result to I4 (`var_2C`), and derives minute/second components. A second seconds-difference comparison is made against `1` at `004B8F64`-`004B8FA8`.

- If `DateDiff < 1`, execution falls through to the due-time path at `004B8FAE`.
- Otherwise, control branches to `004B9946`, the countdown-display path.

The comparison's truth value is distinct from the later `Qt` comparison; do not conflate them.

## 3. Due-time path: query Qt and branch

The path at `004B8FAE` clears `[Me+0x3A]` if nonzero, copies the date/time values from `Me+0x44/+0x48` to `Me+0x4C/+0x50`, and adds 30 seconds to the Date value at `Me+0x44` (`rtcDateAdd("s", 30, ...)`, `004B8FF0`-`004B9035`).

At `004B9040`, it calls `004A8C20` (`Proc_14_7` in AUD-315), which obtains Recordset `rsQtJogadorRodada` from SQL:

`SELECT Count(Distinct Cd_Jogador) as Qt From Cartelas Where Not Cd_Jogador is Null`

The caller reads `Fields.Item("Qt").Value` (value retrieval through slot `+0x34`, `004B9153`-`004B9166`) and compares it with `2` using `__vbaVarTstLt` at `004B91C6`. The result is stored in `var_118`; `004B91F3` tests it and `jz 004B95C6` at `004B91FC` takes the branch when the comparison is false.

Therefore:

- **`Qt >= 2`** (`Qt < 2` comparison false): branch to `004B95C6` (section 4); the code does not call `AtuInfoRodada` on this path.
- **`Qt < 2`** (comparison true): fall through to call `AtuInfoRodada` through slot `+0x714` at `004B9212`, target `004D4E40` (MethodLinks exact name `AtuInfoRodada`). The following `__vbaHresultCheckObj` at `004B923C` is HRESULT/error handling; it is not the branch condition for `var_118`.

## 4. Due-time path when Qt >= 2

The branch target `004B95C6`:

- disables the `+0x308` Timer at `004B95FE`;
- writes `0xFFFF` to raw field `[Me+0x38]` at `004B964F`;
- performs late-bound writes using DISPID `0x8001000D` through form slots `+0x408` and `+0x3C8` (`004B96A2` and `004B971B`); member/control semantics are not assigned here;
- calls `Proc_11_4_4A3230` at `004B9771` with `Situacao=3` and Date `Me+0x4C` (AUD-919 parameter contract);
- calls form slots `+0x79C`, `+0x7C4`, and `+0x7A0` (`004B9786`, `004B979C`, `004B97B2`); contracts remain unresolved;
- obtains `tmrSorteio` through getter candidate `+0x30C` (ControlInfo ID 5) and sets `VB6._Timer.put_Enabled(True)` at `004B97F0`;
- assigns `lblRodada.Caption` through getter candidate `+0x390` (ControlInfo ID 38) and `_Label.put_Caption` slot `+0x54`, building `"Rodada N? " + Me+0x74 + " - " + formatted time + " p/o in?cio do sorteio"` (`004B984A`-`004B9A5E`);
- exits through the common path without the `sp_AtuTempoRodada` call at `004B9AE4`.

## 5. Due-time path when Qt < 2

After `AtuInfoRodada` and its HRESULT check, the method obtains the label through getter candidate `+0x310` (ControlInfo ID 6) at `004B9264` and assigns:

`"O sorteio previsto para " + Format(Date, "hh:mm:ss") + " n?o foi realizado."`

The exact Caption setter is `004B9337` (`_Label.put_Caption`, slot `+0x54`). It then:

1. re-enables the `+0x308` Timer at `004B93E0`;
2. executes inline SQL `UPDATE Rodadas SET Fl_Interrompida = -1 WHERE ID_Rodada = ` plus decimal `Me+0x70`. SQL literal at `004B948F`; `ADODB.Connection.Execute` through slot `+0x40` at `004B94CE`. This is concatenated SQL, not a parameterized command;
3. calls `Proc_11_4_4A3230` at `004B9558` with `Situacao=2` and Date `var_38` (AUD-919);
4. calls form slot `+0x7C8` at `004B956D`, target `004D6DA0` / `Proc_15_46_4D6DA0` (alias candidate `ProximaProgramacao`, AUD-906);
5. calls slots `+0x75C` and, conditionally, `+0x768` (`004B959A`, `004B95BB`); contracts remain unresolved;
6. exits through `004B95C1` to common cleanup.

This path does not reach `sp_AtuTempoRodada` at `004B9AE4`.

## 6. Countdown path when DateDiff >= 1

The branch target `004B9946` builds and assigns `lblRodada.Caption` using getter candidate `+0x390` and `_Label.put_Caption` slot `+0x54`:

`"Rodada N? " + Me+0x74 + " - " + formatted time + " p/o in?cio do sorteio"`

It then calls `sp_AtuTempoRodada` with `Me+0x70` (`ID_Rodada`) at `004B9AE4` (AUD-920), re-enables the `+0x308` Timer at `004B9B21`, and exits. This path does not execute the Programacao status 3 update at `004B9771`; that update belongs only to the `Qt >= 2` branch in section 4.

## 7. Cross-audit state map

| Operation | Condition / evidence |
|---|---|
| `rsQtJogadorRodada.Qt` | due-time path; `Count(Distinct Cd_Jogador)` query, compared `<2` |
| `AtuInfoRodada` | only `Qt < 2`; slot `+0x714` -> `004D4E40`; HRESULT check is error handling |
| `Programacao.Situacao=3` | `Qt >= 2`; `004B9771`, Date `Me+0x4C` |
| `tmrSorteio.Enabled=True` | `Qt >= 2`; getter `+0x30C`, `004B97F0` |
| `Rodadas.Fl_Interrompida=-1` | `Qt < 2`; inline SQL at `004B948F`, Connection.Execute `004B94CE` |
| `Programacao.Situacao=2` | `Qt < 2`; `004B9558`, Date `var_38` |
| `ProximaProgramacao` | `Qt < 2`; slot `+0x7C8` -> `004D6DA0` at `004B956D` |
| `sp_AtuTempoRodada(ID_Rodada)` | DateDiff >= 1; `004B9AE4` |

Numeric `Situacao` values 2 and 3 are raw values only; their business meanings are not proven. Contracts of slots `+0x75C`, `+0x768`, `+0x79C`, `+0x7C4`, and `+0x7A0` remain open.

## Limits

- Static decompilation evidence only; no timer event, application or database was executed.
- `[004DC284]` is described as a global Date value; its higher-level source/meaning is not established.
- `Me+0x36`, `Me+0x3A`, `Me+0x38`, `Me+0x44`, `Me+0x48`, `Me+0x4C`, `Me+0x50`, and `Me+0x74` retain raw offsets except where dataflow is explicitly stated.
- Meaning of `Programacao.Situacao` values 2 and 3 is unknown.

## Sources

- `Nova pasta/frmSorteioRandomico.frm` `tmrIniSorteio_Timer`, `004B8CFB`-`004B9B6B`.
- `Nova pasta/qryBINGO.bas` `Proc_14_7_4A8C20`.
- AUD-315, AUD-325, AUD-727, AUD-726, AUD-899, AUD-906, AUD-919, AUD-920.


### AtuInfoRodada body refinement (AUD-922)

The `AtuInfoRodada` call on the `Qt<2` path reads `ID_Rodada`, `Cd_Rodada`, and `TipoRodada` into form offsets `+0x70/+0x74/+0x78`, updates `lblRodada` and `lblTipoRodada`, and invokes slot `+0x76C` to target `004BF5E0` (`VerValoresVenda` alias candidate). That renderer maps ten Recordset fields to the monetary/count labels. See AUD-922.
