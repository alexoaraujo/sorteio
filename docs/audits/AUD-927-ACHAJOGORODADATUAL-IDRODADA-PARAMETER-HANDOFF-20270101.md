# AUD-927 - AchaJogoRodadaAtual: ID_Rodada parameter handoff to qryBuscaJogoRodada

Date: 2027-01-01
Procedure: `frmSorteioRandomico.AchaJogoRodadaAtual(pID_Rodada)`, entry `004CE2B0`.

## 1. Native argument flow

The method signature in the external complete form listing is `AchaJogoRodadaAtual(pID_Rodada)`. In the native body:

1. `004CE4E5`: load `[EBP+0x0C]` (`arg_C`, the sole explicit parameter `pID_Rodada`) into `var_90`.
2. `004CE4EE`: set the Variant type word to `0x4003` (`VT_I4` with the BYREF flag used by the VB runtime's argument representation).
3. `004CE502`-`004CE524`: copy the 16-byte Variant argument to the call stack.
4. `004CE527`-`004CE535`: call `__vbaLateIdCall` on DataEnvironment object `var_F4` with DISPID `0x4D6` and one argument.
5. `004CE545`-`004CE55C`: immediately retrieve DISPID `0x583` from the same DataEnvironment object using `__vbaLateIdCallLd`; this is the `rsqryBuscaJogoRodada` command per AUD-274.

This is the only explicit input parameter to `AchaJogoRodadaAtual`, and it is passed as an I4 Variant into the immediately preceding DataEnvironment late-bound operation before the `rsqryBuscaJogoRodada` retrieval.

## 2. DSX parameter contract

The `envJogoBingo.dsx` UTF-16LE command record for `qryBuscaJogoRodada` contains:

- SQL filter: `Rodada_Jogadas.ID_Rodada = ?`;
- parameter name: `ID_Rodada`;
- additional fixed filter: `Rodada_Jogadas.Fl_Jogou = 0`;
- ordering: `Rodada_Jogadas.Ordem`.

AUD-274 maps DataEnvironment DISPID `0x583` to `rsqryBuscaJogoRodada` at record VA `0040EEA8`.

## 3. Conclusion and confidence

<em>Structural parameter correlation ? strong; exact setter name unresolved.</em>

The native `pID_Rodada` I4 Variant is passed to DataEnvironment DISPID `0x4D6` immediately before retrieving `rsqryBuscaJogoRodada` (`0x583`), whose DSX SQL has exactly one parameter named `ID_Rodada`. This strongly identifies the `0x4D6` operation as the parameter handoff for that query. The source does not yet independently name DISPID `0x4D6` as a `put_Parameter` or identify the exact COM member signature, so the report does not promote the member name to a proven fact.

## 4. Remaining open item

The second command `rsqryBuscaCadJogada` (`0x4E1`) has DSX parameter `pCd_Jogada`. Its current parameter handoff is not yet proven. DISPID `0x4F1` is called with two Variants (including the current `Cd_Jogada` value and constant `3`); DISPID `0x4DC` is called with one I4 Variant derived from `Cd_Jogada`. Their receiver is the same DataEnvironment object, but their COM member semantics and relationship to the `pCd_Jogada` parameter need separate evidence. Do not equate either call to the `pCd_Jogada` setter yet.

## Sources

- `Nova pasta/frmSorteioRandomico.frm`, `AchaJogoRodadaAtual`, `004CE4E5`-`004CE55C`.
- `Nova pasta/envJogoBingo.dsr/.dsx` (DSX UTF-16LE query/parameter record).
- AUD-274, AUD-926.


### Extended command map (AUD-928)

The same method also calls `0x4F1` with `pID_Rodada` plus current `Cd_Jogada`, strongly matching the two parameters of DSX `qryAtuJogoRodadaAtual`; and `0x4DC` with current `Cd_Jogada`, strongly matching `qryBuscaCadJogada.pCd_Jogada`, followed by recordset accessor `0x4E1`. Exact COM member names remain unresolved. See AUD-928.
