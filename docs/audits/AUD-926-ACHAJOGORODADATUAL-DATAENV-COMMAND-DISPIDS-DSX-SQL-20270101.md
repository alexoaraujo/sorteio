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

The command retrieval calls themselves do not show a direct SQL placeholder argument. Further native flow analysis (AUD-927) found that the sole explicit argument `pID_Rodada` is passed as an I4 Variant to DataEnvironment DISPID `0x4D6` immediately before retrieving command `0x583`. This is a strong structural correlation to `qryBuscaJogoRodada`'s sole DSX parameter `ID_Rodada`, although the exact COM member name for `0x4D6` remains unresolved.

The second command `0x4E1` expects `pCd_Jogada`; its binding remains open. DISPID `0x4F1` (two Variants, including `Cd_Jogada` and constant 3) and `0x4DC` (one I4 derived from `Cd_Jogada`) are not assigned to this parameter without proof. See AUD-927.

## 4. Corrections and scope

AUD-925's generic labels ?late-bound DISPID 0x583/0x4E1? can now be annotated with the command names above. AUD-924's source-field resolution remains valid: the `Cd_Jogada` value read from the `rsqryBuscaJogoRodada` Field object is passed to the `StatusRodada` wrapper argument at `004CE92D`. This does not imply that the same value is passed to `rsqryBuscaCadJogada`'s `pCd_Jogada` parameter; that binding remains open.

## 5. Evidence and limits

- AUD-274: command descriptor records, including `0040EEA8`/`0x583` and `0040EEF8`/`0x4E1`.
- `envJogoBingo.dsr`: DataEnvironment object `envJogoBingo`, OleObjectBlob points to `envJogoBingo.dsx` offset zero.
- `envJogoBingo.dsx` UTF-16LE strings/records: query names, SQL, and parameter names.
- `frmSorteioRandomico.frm`: native callsites in `AchaJogoRodadaAtual`.
- AUD-924 and AUD-925: field provenance and Recordset/field/UI flows.

All work is static. No application execution, DB connection, DML, or COM registration was performed.


### Parameter handoff resolution (AUD-928)

The three command-side DISPIDs correlate strongly with DSX parameters: `0x4D6` receives `pID_Rodada` for `qryBuscaJogoRodada` (`ID_Rodada`); `0x4F1` receives `pID_Rodada` plus current `Cd_Jogada` for `qryAtuJogoRodadaAtual` (`pID_Rodada`, `pCd_Jogada`); `0x4DC` receives current `Cd_Jogada` for `qryBuscaCadJogada` (`pCd_Jogada`). Their exact COM member names remain unresolved. See AUD-928.
