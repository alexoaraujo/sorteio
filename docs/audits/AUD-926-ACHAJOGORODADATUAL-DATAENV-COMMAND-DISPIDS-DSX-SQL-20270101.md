# AUD-926 - AchaJogoRodadaAtual: DataEnvironment command DISPIDs and DSX SQL

Date: 2027-01-01
Procedure: `frmSorteioRandomico.AchaJogoRodadaAtual(pID_Rodada)`, entry `004CE2B0`.

## 1. Exact DataEnvironment command mapping

The two late-bound DISPIDs in AUD-925 are present in the static DataEnvironment command descriptor inventory (AUD-274):

| DISPID | Native DataEnvironment record | Command name | DSX command / SQL |
|---:|---:|---|---|
| `0x583` | `0040EEA8` | `rsqryBuscaJogoRodada` | `qryBuscaJogoRodada`: `SELECT Rodada_Jogadas.ID_Rodada, Rodada_Jogadas.Cd_Jogada, CadJogada.Descricao, Rodada_Jogadas.Ordem FROM Rodada_Jogadas LEFT JOIN CadJogada ON Rodada_Jogadas.Cd_Jogada = CadJogada.Cd_Jogada WHERE Rodada_Jogadas.ID_Rodada = ? AND Rodada_Jogadas.Fl_Jogou = 0 ORDER BY Rodada_Jogadas.Ordem` |
| `0x4E1` | `0040EEF8` | `rsqryBuscaCadJogada` | `qryBuscaCadJogada`: `SELECT * FROM CadJogada WHERE Cd_Jogada = ?` |

The command-name/ID correspondence comes from AUD-274's decoded records; the SQL and parameter names come from the UTF-16LE `envJogoBingo.dsx` payload (OleObjectBlob referenced by `envJogoBingo.dsr`). This is a cross-artifact match, not a guess based on a numeric coincidence.

## 2. Correlation to AchaJogoRodadaAtual

- The calls using `0x583` in `AchaJogoRodadaAtual` retrieve the `rsqryBuscaJogoRodada` recordset. Its DSX SQL exposes `Cd_Jogada` and `Descricao`, exactly the field names used by the routine in AUD-924/AUD-925.
- The calls using `0x4E1` retrieve `rsqryBuscaCadJogada`; the returned object is treated as a Recordset (`get_BOF` at `004CF5D5`, `get_EOF` at `004CF664`). Its SQL filters `CadJogada` by `Cd_Jogada`.
- The DSX parameter metadata names the first query parameter `ID_Rodada` and the second `pCd_Jogada`.

## 3. Parameter binding caveat

The specific late-bound call sequences that fetch the two command/recordset objects do not, at the visible `__vbaLateIdCallLd` callsite, show a straightforward explicit argument corresponding to the SQL placeholder. This audit therefore identifies the command and its SQL parameter contract, but does **not** claim that `pID_Rodada` or the current `Cd_Jogada` has been proven to populate the corresponding command parameter. The `0x4F1` and `0x4DC` late-bound operations in the same procedure, as well as any prior command-parameter state, still require receiver/argument analysis before being assigned that role.

In particular:
- `0x583` is the query command whose SQL expects `ID_Rodada`; the exact runtime binding of that parameter remains open.
- `0x4E1` is the query command whose SQL expects `pCd_Jogada`; the exact runtime binding of that parameter remains open.
- Do not infer that a previously cached parameter value is the current procedure argument without tracing the setter/call sequence.

## 4. Corrections and scope

AUD-925's generic labels ?late-bound DISPID 0x583/0x4E1? can now be annotated with the command names above. AUD-924's source-field resolution remains valid: the `Cd_Jogada` value read from the `rsqryBuscaJogoRodada` Field object is passed to the `StatusRodada` wrapper argument at `004CE92D`. This does not imply that the same value is passed to `rsqryBuscaCadJogada`'s `pCd_Jogada` parameter; that binding remains open.

## 5. Evidence and limits

- AUD-274: command descriptor records, including `0040EEA8`/`0x583` and `0040EEF8`/`0x4E1`.
- `envJogoBingo.dsr`: DataEnvironment object `envJogoBingo`, OleObjectBlob points to `envJogoBingo.dsx` offset zero.
- `envJogoBingo.dsx` UTF-16LE strings/records: query names, SQL, and parameter names.
- `frmSorteioRandomico.frm`: native callsites in `AchaJogoRodadaAtual`.
- AUD-924 and AUD-925: field provenance and Recordset/field/UI flows.

All work is static. No application execution, DB connection, DML, or COM registration was performed.
