# AUD-899 - Control mapping for LimpaTela

Date: 2027-01-01
Native target: `frmSorteioRandomico.Proc_15_21_4BCDF0`, VA `004BCDF0`.

## Basis

AUD-898 correlated 61/61 `direct_me_control_shape` calls to unique ControlInfo candidates for `frmProgramacao` and `frmSorteioRandomico`. The slot formula `0x2F8 + 4*control_id` is generated as a candidate; it is not an independently observed field or proof of the runtime getter receiver.

## Fifteen direct Caption setters

The native procedure contains 15 direct Caption-empty setters on Label controls. Their ControlInfo mappings are in the companion CSV. They are all `VB.Label` controls and are resolved by name.

## Other controls and actual operations

| Candidate slot | Control | ID | Designer type | Actual LimpaTela evidence |
|---:|---|---:|---|---|
| `+0x328` | `imgBolaSorteada` | 12 | `VB.Image` | `_Image.putref_Picture` (+5C) receives typed `Nothing`; see AUD-901 |
| `+0x330` | `lblBolasRecentes` | 14 | `VB.Label` | `Item(index)` (+40), indices 1..4; each returned Label gets empty Caption (+54) |
| `+0x39C` | `Bilhete` | 41 | `Cartela15.ctrlCartela15` | Late-bound `Inicializa` candidate; strong structural correlation, but returned pointer identity is not proven (AUD-896/AUD-898) |
| `+0x3D0` | `Painel` | 54 | `Painel.ctrlPainel` | `CorSorteada` (`0x68030002`), `CorUltimaSorteada` (`0x68030001`), `CorNaoSorteada` (`0x68030000`) and `ZeraPainel` (`0x60030006`); exact members and raw colors in AUD-910 |

The ControlInfo inventory also contains `pnlTela` (+398), `cboProgramacao` (+3A0), and `chkEnviarEmail` (+3AC). These three controls are **not referenced by getter calls in the native body of LimpaTela**; their presence in the form inventory must not be described as evidence of use by this procedure.

## Indexed Labels and Caption count

The `lblBolasRecentes` getter is called four times. Each sequence passes index 1, 2, 3, or 4 to slot +40, stores the returned object, and invokes `_Label.put_Caption` (+54) with the empty BSTR at `00418F58` (length zero). The IID pointer used for error handling at `00418AE4` contains a null GUID in the PE, so the collection interface cannot be named from this evidence. The four returned objects are treated as Labels for the subsequent Caption setter, but individual designer names were not recovered.

Therefore the procedure has 15 direct Caption-empty setters plus four indexed setters: 19 in total.

## LimpaTela Label member semantics

The correct `_Label` mapping from the official VB6.OLB TypeLib is `+54=put_Caption`, `+6C=put_ForeColor`, `+7C=put_Top`, `+8C=put_Height`, and `+EC=put_Alignment`. The five additional setters are detailed in AUD-901; do not use the superseded AUD-900 initial mapping.

## Limits

This is a partial static reconstruction, not a full translation of the procedure. The 1,236-line native listing remains only partially interpreted. No original VB6 source was created or modified; pseudocode mocks remain isolated.

## Sources

- `Nova pasta/frmSorteioRandomico.frm`, procedure VA `004BCDF0`.
- `OBJECTINFO_CONTROLES_COMPLETO.csv`, `DE_LATE_CALL_FLOW_SHAPES.csv`, and `44_P0_TLS_CALLERS/controls.py`.
- `AUD-896-RECEIVER-CORRECTION-BILHETE-20270101.md`, `AUD-898-OBJECTINFO-CONTROL-GETTER-SLOT-CORRELATION-20270101.md`, `AUD-901-LIMPA-TELA-TYPELIB-CORRECTION-20270101.md`.


### Painel TypeLib member resolution (AUD-910)

The three color setters in `LimpaTela` are `CorSorteada` (raw VT_I4 `0x00FFFFFF`), `CorUltimaSorteada` (raw VT_I4 `0x00FFFFFF`) and `CorNaoSorteada` (raw VT_I4 `0x00C0C0C0`), followed by `ZeraPainel`. See AUD-910 for the exact `_ctrlPainel` IID, DISPIDs, signatures and call VAs.


### Whole-form getter census (AUD-934)

`pnlTela` (ID40, derived getter `+0x398`) and `cboProgramacao` (ID42, derived getter `+0x3A0`) have zero occurrences of those getter-slot immediates in the entire external `frmSorteioRandomico.frm` listing, not merely inside `LimpaTela`. Their entries remain ControlInfo/designer inventory only; no member call is reconstructed. This does not prove runtime non-use through event/design-time plumbing or external helpers. See AUD-934.


### Whole-form getter census refinement (AUD-934/AUD-935)

`pnlTela` (ID40, derived getter `+0x398`) has zero occurrences in the entire external `frmSorteioRandomico.frm` listing (AUD-934). In contrast, `cboProgramacao` (ID42, derived getter `+0x3A0`) occurs 17 times across seven procedure bodies; AUD-935 maps `DataSourceList`, `Bookmark`, `Value`, and `DroppedDown` through the `ssdw3bo.ocx` TypeLib. The five DISPID `-5` calls and selector `0x8001000D` remain unresolved.
