# AUD-925 - AchaJogoRodadaAtual: Cd_Jogada, Descricao and Recordset branches

Date: 2027-01-01
Procedure: `frmSorteioRandomico.AchaJogoRodadaAtual(pID_Rodada)`, entry `004CE2B0`.

## 1. Recordset and Field interface usage

The method obtains Recordset-like objects from the shared global pointer `[004DC064]` using late-bound member DISPID `0x583`. The member/query name is not recovered. ADO interface slots are confirmed by AUD-307:

| Interface | Slot | Member |
|---|---:|---|
| `Recordset15` | `+0x34` | `get_BOF` |
| `Recordset15` | `+0x50` | `get_EOF` |
| `Recordset15` | `+0x54` | `get_Fields` |
| `Fields15` | `+0x28` | `get_Item` |
| `Field20` | `+0x34` | `get_Value` |

### BOF/EOF gate

- `004CE593`: `Recordset15.get_BOF` on the object reference held in `var_D8`; output goes to `var_CC`.
- `004CE622`: `Recordset15.get_EOF` on a second object reference obtained through another late-bound call to DISPID `0x583`; output goes to `var_D0`.
- `004CE671` combines the two Boolean results with bitwise AND. If nonzero, the path beeps twice, displays title `INICIAR RODADA` and message `N?o existem Jogos Cadastrados ou Jogos j? realizados para a Rodada !`, then returns Variant Boolean False.

The two references are obtained by repeated calls to the same late-bound member on the same global receiver, but pointer identity is not compared. The paired BOF/EOF test is consistent with an empty-recordset check if both calls return the same underlying Recordset; that identity remains unproven.

## 2. Cd_Jogada field flow

`Recordset15.get_Fields` (`+0x54`) supplies the Fields collection. `Fields15.get_Item("Cd_Jogada")` (`+0x28`) returns a Field object. Explicit `Field20.get_Value` (`+0x34`) calls read this field at:

| Value call | Conversion / use |
|---|---|
| `004CE8C0` | Variant `[EBP-0x68]` -> `__vbaI2Var` at `004CE90A` -> `StatusRodada` input to `Proc_14_8` at `004CE92D` (AUD-924) |
| `004CEABE` | Variant -> `__vbaI4Var` at `004CEB03`; the converted value is included in late-bound DISPID `0x4F1` call at `004CEBB6` with another Variant argument `3`; method semantics unresolved |
| `004CED38` | Variant compared with I2 `255` using `__vbaVarTstEq` at `004CED98`; if equal, beeps twice, shows the `INICIAR RODADA` warning and returns False |
| `004CF2EB` | Variant -> I4 at `004CF330`; included in late-bound DISPID `0x4DC` call at `004CF37C` with an additional argument; member semantics unresolved |
| `004CF505` | Variant -> I4 at `004CF54A`, then stored to `[Me+0x7C]` at `004CF553` |

The write at `004CF553` establishes `[Me+0x7C]` as the form field holding the current `Cd_Jogada` value in this procedure. It does not establish the business meaning of `Cd_Jogada` or the meanings of late-bound DISPIDs `0x4F1` and `0x4DC`.

## 3. Descricao-to-label flow

The method performs `Fields15.get_Item("Descricao")` at `004CEEEA` and again at `004CF7E4`. In each branch, the returned Field object is wrapped as a `VT_DISPATCH` Variant, passed to `rtcLeftCharVar` with length `10`, converted to BSTR by `__vbaStrVarVal`, and assigned through `VB6._Label.put_Caption` (`+0x54`) to `lblStatus` (getter `+0x334`, ControlInfo ID 15).

This is a runtime coercion of a dispatch-valued Field object followed by `Left(...,10)`. The method does not issue an explicit `Field20.get_Value` call for these `Descricao` reads; do not rewrite it as an explicit getter without further evidence. The flow is consistent with the Field object's default-value coercion, but that invocation is not separately decoded here.

## 4. Second Recordset gate and visible UI/return paths

A second pair of late-bound calls uses DISPID `0x4E1` on the same global receiver `[004DC064]`:

- `004CF61B` obtains a Recordset15 object; `get_BOF` at `004CF5D5` (slot `+0x34`) is performed on one reference, with result `var_CC`.
- A second call to DISPID `0x4E1` obtains another reference; `get_EOF` at `004CF664` (slot `+0x50`) writes `var_D0`.
- `004CF6A5`-`004CF6B6` computes `NOT(BOF AND EOF)`. If zero (the two properties both indicated boundary/empty), branch `004CF6EC -> 004CF995` sets `lblStatus.Caption = "Sem Jogo"` (getter `+0x334`, ControlInfo ID 15).
- If nonzero, the method follows the alternate path and sets `lblQtArmado.Caption` from BSTR VA `00418F58` at `004CF946` (getter `+0x310`, ControlInfo ID 6). The literal text at `00418F58` remains undecoded.

The two references are obtained through repeated calls to DISPID `0x4E1`; pointer identity is not checked. The BOF/EOF combination is consistent with an empty-recordset test if they refer to the same underlying Recordset.

The function uses a hidden Variant return slot (`arg_10`); it constructs `VARIANT_BOOL -1` at `004CFA37` and `VARIANT_BOOL 0` at `004CFA5C`. The warning/early-exit paths observed at `004CE76C` and `004CF01E` reach the False return block. Both second-gate display paths (`lblQtArmado` and `Sem Jogo`) reach the True return block. The semantic meaning of True/False for callers is not assigned here.

## 5. Relation to status update

AUD-924 resolves the `StatusRodada` input source: the `Cd_Jogada` Field.Value read at `004CE8C0` is converted to I2 and passed to `Proc_14_8` with `Fl_Interrompida=0` and `ID_Rodada=pID_Rodada`. The later reads and comparisons documented here are separate operations and do not change that provenance.

## Remaining unknowns

1. Late-bound member/query names for DISPIDs `0x583`, `0x4F1`, and `0x4DC`.
2. Whether the two references used for BOF/EOF are the same underlying Recordset instance.
3. The business meaning/range of `Cd_Jogada`, including the significance of literal comparison `255` and argument constant `3`.
4. The text stored at BSTR VA `00418F58`.
5. Caller interpretation of the Variant Boolean return.
6. The exact query/producer for the Recordset remains unresolved; `rsqryCartelasRodada` remains candidate only (AUD-923).

## Sources

- `Nova pasta/frmSorteioRandomico.frm` `AchaJogoRodadaAtual`, `004CE2B0`-`004CFD50`.
- AUD-307, AUD-315, AUD-331, AUD-333, AUD-923, AUD-924, AUD-899, AUD-900.


### DataEnvironment command resolution (AUD-926)

The `0x583` command maps to `rsqryBuscaJogoRodada` / DSX `qryBuscaJogoRodada`; SQL returns `ID_Rodada`, `Cd_Jogada`, `Descricao`, `Ordem` from `Rodada_Jogadas LEFT JOIN CadJogada`, filtered by `ID_Rodada` and `Fl_Jogou=0`. The `0x4E1` command maps to `rsqryBuscaCadJogada` / DSX `qryBuscaCadJogada`, SQL `SELECT * FROM CadJogada WHERE Cd_Jogada = ?`. DSX parameter names are `ID_Rodada` and `pCd_Jogada`. The binding of either placeholder at the specific callsites remains unproven. See AUD-926.


### Query parameter handoffs (AUD-928)

`pID_Rodada` is passed to command-side DISPID `0x4D6` before `rsqryBuscaJogoRodada`; the current `Cd_Jogada` is passed with `pID_Rodada` to `0x4F1` (DSX `qryAtuJogoRodadaAtual` update), and later a current `Cd_Jogada` I4 is passed to `0x4DC` before the `rsqryBuscaCadJogada` retrieval. These are strong DSX/native argument correlations; COM member names remain unresolved. See AUD-928.
