# AUD-922 - AtuInfoRodada and VerValoresVenda recordset-to-UI mapping

Date: 2027-01-01
Primary method: `frmSorteioRandomico.Proc_15_??_4D4E40` (MethodLinks exact name `AtuInfoRodada`).
Value renderer: `frmSorteioRandomico.Proc_15_23_4BF5E0` (error-context BSTR `VerValoresVenda`; MethodLinks alias candidate remains divergent).

## 1. AtuInfoRodada recordset fields

`AtuInfoRodada` uses the Recordset pointer stored at global `[004DC064]` and accesses its `Fields.Item(name).Value` properties. The observed field-to-form dataflow is:

| Recordset field | Conversion / destination | Evidence |
|---|---|---|
| `ID_Rodada` | I4 -> `[Me+0x70]` | `004D50E2`-`004D51xx` |
| `Cd_Rodada` | I4 -> `[Me+0x74]` | `004D5266`-`004D53xx` |
| `TipoRodada` | I4 -> `[Me+0x78]` | `004D53EB`-`004D54EC` |
| `Vl_Linha` | retained as Variant local `var_30` | `004D556F`-`004D562C` |
| `Vl_Bingo` | retained as Variant local `var_40` | `004D569F`-`004D575C` |

The code does not show explicit stack arguments carrying `var_30`/`var_40` into the later `VerValoresVenda` call; do not claim those locals are the target's inputs. The renderer independently reads the same Recordset pointer.

## 2. Header labels and type formatting

- `lblRodada` is obtained through form getter `+0x390` (ControlInfo ID 38); `Caption` is set at `004D5822` to `"Rodada N? " + CStr(Me+0x74)` using helper `004ADD10`.
- `lblTipoRodada` is obtained through getter `+0x394` (ControlInfo ID 39); helper `004872C0(Me+0x78)` produces the caption assigned through `_Label.put_Caption` at `004D58D6`.
- The method reads `lblTipoRodada.Caption`, compares its BSTR length with `20` at `004D59B0`-`004D59DA`, then calls `_Label` slots `+0x7C` and `+0x8C` with raw numeric values on the selected path. Member identities follow AUD-900; the exact layout intent is not inferred from those constants.
- After reading the round fields, it calls form slot `+0x76C` at `004D5C12`, target `004BF5E0`. The target's error-context strings at `004C0F9E`/`004C0FAC` are `"VerValoresVenda"` / `"frmSorteioRandomico"`; AUD-726 retains the alias as candidate because its MethodLinks name-match status is divergent.

## 3. VerValoresVenda field-to-label map

`VerValoresVenda` reads the following fields from the Recordset pointer `[004DC064]` and writes the formatted result to the corresponding Label `Caption` using the getter offsets and `_Label.put_Caption` slot `+0x54`:

| Recordset field | Label / ControlInfo ID | Getter slot | Caption setter VA |
|---|---|---:|---:|
| `Vl_Cartela` | `lblVl_Cartela` / 18 | `+0x340` | `004BFA95` |
| `Vl_Linha` | `lblVl_Linha` / 20 | `+0x348` | `004BFCB9` |
| `Vl_Bingo` | `lblVl_Bingo` / 22 | `+0x350` | `004BFEDD` |
| `Vl_Acumulado` | `lblVl_Acumulado` / 28 | `+0x368` | `004C0101` |
| `Vl_SuperBingo` | `lblVl_SuperBingo` / 26 | `+0x360` | `004C0325` |
| `Qt_BolaMaxima` | `lblQt_BolaMaxima` / 24 | `+0x358` | `004C052E` |
| `CartelaInicial` | `lblCartelaIni` / 33 | `+0x37C` | `004C097E` |
| `CartelaFinal` | `lblCartelaFim` / 34 | `+0x380` | `004C0B58` |
| `QtCartelas` | `lblQtCartelas` / 35 | `+0x384` | `004C0D32` |
| `QtJogadores` | `lblQtJogador` / 29 | `+0x36C` | `004C0F0C` |

The five monetary fields (`Vl_Cartela`, `Vl_Linha`, `Vl_Bingo`, `Vl_Acumulado`, `Vl_SuperBingo`) use the prefix BSTR `"R$ "` and format BSTR `"#0.00"` through `rtcVarFromFormatVar`. `Qt_BolaMaxima` is converted from the Field.Value Variant to BSTR through `__vbaStrVarMove` (no currency prefix). The four remaining count/range fields (`CartelaInicial`, `CartelaFinal`, `QtCartelas`, `QtJogadores`) are converted/formatted through helper `004ADD10` without the currency prefix. Exact locale-dependent rendered text is not asserted.

## 4. Timer-event relationship

AUD-921 establishes that `tmrIniSorteio_Timer` calls `AtuInfoRodada` through slot `+0x714` (target `004D4E40`) only on the due-time path where `rsQtJogadorRodada.Qt < 2`. The subsequent HRESULT check is error handling. This method refreshes the round identifiers/type labels and invokes the sale-value renderer; the timer's separate `Qt` gate and interruption updates remain as documented in AUD-921.

## Limits

- Field reads and UI setters are static evidence from the decompiled listing; no database or application execution occurred.
- `Vl_Linha` and `Vl_Bingo` are observed in local Variants before `VerValoresVenda`, but no direct argument transfer is shown.
- The semantic meaning of `TipoRodada` values and the exact helper mapping in `004872C0` are not reconstructed here.
- `VerValoresVenda` is supported by its error-context BSTRs; MethodLinks alias match remains divergent.
- No VB6 source file or binary was modified.

## Sources

- `Nova pasta/frmSorteioRandomico.frm` `AtuInfoRodada` `004D4E40`-`004D5E26`.
- `Nova pasta/frmSorteioRandomico.frm` `Proc_15_23_4BF5E0` `004BF5E0`-`004C1201`.
- AUD-726, AUD-899, AUD-900, AUD-921.


### Shared object pointer qualification (AUD-923)

The Recordset pointer `[004DC064]` used here is also consumed by `frmConfigGeralRodada.Form_Activate` and `AchaJogoRodadaAtual`. Its association with DataEnvironment member `rsqryCartelasRodada` remains a candidate only; see AUD-923.
