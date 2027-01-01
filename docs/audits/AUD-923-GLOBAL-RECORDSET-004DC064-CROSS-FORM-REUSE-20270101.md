# AUD-923 - cross-form reuse of global Recordset pointer 004DC064

Date: 2027-01-01

## 1. Finding

The absolute global pointer slot `[004DC064]` is referenced by multiple procedures in both `frmSorteioRandomico.frm` and `frmConfigGeralRodada.frm`. The procedures use it with Recordset-style operations (`Fields`, `Fields.Item`, `Field.Value`, and state/open-related vtable slots). It is therefore a shared Recordset-like object pointer, not a private local to `AtuInfoRodada` or `VerValoresVenda`.

The object is lazily initialized at several callsites with `__vbaNew2` and descriptor `0040EDDC`. AUD-277/AUD-281 leave the descriptor/class semantics unresolved; the descriptor alone does not prove the exact COM coclass. The observed interface use is consistent with an ADO Recordset, but this audit preserves the distinction between interface behavior and class identity.

## 2. Cross-procedure consumers

| Form / procedure | Key use sites | Field vocabulary observed |
|---|---|---|
| `frmConfigGeralRodada.Form_Activate` | `0047D83B`, `0047D97B` | `Vl_Cartela`, `Vl_Serie`, `TipoRodada`, `Vl_Linha`, `Vl_Bingo`, `Vl_Acumulado`, `Vl_SuperBingo`, `Qt_BolaMaxima`, `Qt_CartJogador`, `TipoSerie`, `Fl_HabilitarPreVenda`, `Dt_ProxTurno` |
| `frmSorteioRandomico.AchaJogoRodadaAtual` | `004CE320`, `004CEB19` | `Cd_Jogada`, `Descricao`; also participates in status/interrupt update flow documented in AUD-331/AUD-325 |
| `frmSorteioRandomico.AtuInfoRodada` | `004D4EA7`, `004D4EF6`, `004D5036` | `ID_Rodada`, `Cd_Rodada`, `TipoRodada`, `Vl_Linha`, `Vl_Bingo` |
| `frmSorteioRandomico.VerValoresVenda` | `004BF651`, `004BF7A4`, `004C05B5`, `004C06F5` | `Vl_Cartela`, `Vl_Linha`, `Vl_Bingo`, `Vl_Acumulado`, `Vl_SuperBingo`, `Qt_BolaMaxima`, `CartelaInicial`, `CartelaFinal`, `QtCartelas`, `QtJogadores` |

The same pointer slot being reused across these methods does not prove that one query/resultset remains open unchanged. The methods may reopen or replace the contents of the Recordset object between operations. Do not merge their field lists into one asserted SQL projection without recovering the actual Open/Command sequence for each path.

## 3. Candidate DataEnvironment member association

AUD-281 records a `rsqryCartelasRodada` entry at descriptor record `0040F178`, with its `+0x0C` field equal to `0x84`. The absolute pointer slot `004DC064` is compatible with a hypothetical containing-object base of `004DBFE0` (`004DBFE0 + 0x84 = 004DC064`). The field vocabulary in `AtuInfoRodada`/`VerValoresVenda` is also compatible with a cartelas/round recordset.

However, the proposed base `004DBFE0` is not independently anchored by the current source crosswalk, and the descriptor's `+0x0C` semantics are not independently proven as an absolute instance offset. Consequently:

- `rsqryCartelasRodada` is a **candidate association**, not a confirmed name for `[004DC064]`.
- The pointer must not be renamed to `rsqryCartelasRodada` in reconstructed source yet.
- The descriptor `0040EDDC` remains structurally identified but not semantically assigned to a coclass.

## 4. Relationship to recent audits

- AUD-921: timer path queries `rsQtJogadorRodada` through helper `004A8C20`; that query is separate from the shared pointer `[004DC064]` unless a callsite explicitly connects them.
- AUD-922: `AtuInfoRodada` and `VerValoresVenda` read round/sales fields through `[004DC064]` and update form labels.
- AUD-331/AUD-325: `AchaJogoRodadaAtual` reads game fields and updates `Rodadas.StatusRodada` / `Fl_Interrompida` through a separate SQL-text binder. Its use of `[004DC064]` does not by itself prove it supplies the later `AtuInfoRodada` resultset.

## 5. Next evidence needed

1. Anchor the containing DataEnvironment/global object base, if any, and establish the meaning of descriptor `+0x0C`.
2. Trace each producer/reopen call for `[004DC064]`, including the exact Recordset `Open` source and the command/connection object.
3. Correlate the fields available at each consumer with the specific query projection.
4. Only then assign a stable DataEnvironment recordset name or merge field schemas.

## Sources

- `Nova pasta/frmSorteioRandomico.frm` procedures at `004BF5E0`, `004CE2B0`, `004D4E40`.
- `Nova pasta/frmConfigGeralRodada.frm` `Form_Activate`.
- AUD-277, AUD-281, AUD-315, AUD-325, AUD-331, AUD-921, AUD-922.


### AchaJogoRodadaAtual field read refinement (AUD-924)

Within `AchaJogoRodadaAtual`, the late-bound object obtained from `[004DC064]` supports `Recordset15.get_Fields` at `004CE7C3`; `Fields15.get_Item("Cd_Jogada")` at `004CE863` returns a `Field20` object whose `get_Value` at `004CE8C0` supplies the Variant converted into the UPDATE's `StatusRodada` parameter. This does not resolve the exact late-bound member/query that produced the Recordset or confirm the `rsqryCartelasRodada` candidate.


### AchaJogoRodadaAtual extended field use (AUD-925)

`AchaJogoRodadaAtual` reads `Cd_Jogada` and `Descricao` through the Recordset's Fields collection; `Cd_Jogada` is also stored in `Me+0x7C`, while `Descricao` is truncated to ten characters for `lblStatus.Caption`. The two Recordset references used for BOF/EOF checks come from repeated late-bound member `0x583`; pointer identity is not proven. See AUD-925.
