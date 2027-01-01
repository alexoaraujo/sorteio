# AUD-873 - VB6 occurrence forms and Ocorrencias data flow

Date: 2027-01-01
Project: Sorteio Decompiler (online bingo game)
Scope: static reconstruction of Gerencial VB6 forms and schema comparison. No executable, OCX, database or SQL statement was run.

## Source artifacts and hashes

- `reconstruction/gerencial/frmNovaOcor.frm`: 179,522 bytes; SHA-256 `EC5C53B815F763CF55D97573B4227F96A33FCC0381DBBBE0ADAE0B34917D4930`; 5,250 lines; 18 Begin/End pairs; 10 procedures.
- `reconstruction/gerencial/frmNovaOcor.frx`: 1,939 bytes; SHA-256 `E5027C4651463674D6D6914810C9EC45FB5A87559CF8773A9F22FD77D407A69B`.
- `reconstruction/gerencial/frmNovaOcorPadrao.frm`: 107,686 bytes; SHA-256 `2455D1B7196A9DD455A3E3EFC849E4D43C090AD20824C1620B999B4B802CC16B`; 3,124 lines; 10 Begin/End pairs; 5 procedures.
- `reconstruction/gerencial/frmNovaOcorPadrao.frx`: 1,274 bytes; SHA-256 `FAA4BE93D1C977C2A77E346D485B40D864567AB6C9139960F7D7F0A0453F859E`.
- Schema source `D:\PROJETO-AUDITORIA\AUDITORIA\data\schema_Tables_dbBingo.sql`: 254,762 bytes; SHA-256 `F8A6864AA840367E89F905F5FDABA0541F84F741453465934027D8B3EA1BCC50`.

## frmNovaOcor designer and command flow

- Controls include `cboOcorrencia` (`SSDataWidgets_B_OLEDB.SSOleDBCombo`), `txtDtOcor` (`TDBDate6Ctl.TDBDate`), `txtHrOcor` (disabled TextBox), and `txtObs` (multiline TextBox, MaxLength 255, disabled in the designer).
- `cmdConfirmar_Click` starts at VA `00707930`.
- The handler checks a BSTR length against 4 before proceeding. The failure branch displays: `Nao e possivel gravar uma ocorrencia sem o codigo da mesma`.
- The DDL defines `CadOcor.Cd_Ocor` as `char(4)`, consistent with the four-character check.
- The handler obtains date/time values through VB runtime helpers and builds an SQL string beginning `INSERT INTO Ocorrencias (Cd_Jogador, Dt_Ocor, Cd_Ocor, ...`.
- String fragments establish the remaining columns `Cd_Usuario` and `Descricao`; the statement shape is `INSERT INTO Ocorrencias (Cd_Jogador, Dt_Ocor, Cd_Ocor, Cd_Usuario, Descricao) VALUES (...)`.
- The values are assembled with string concatenation helpers (`__vbaStrCat`), integer-to-string conversion (`__vbaStrI4`), date conversion (`__vbaDateStr`) and runtime date/time helpers. The description branch uses `rtcImmediateIf` based on a string-length test.
- After construction, the code makes an indirect COM call at VA `0070841D`, vtable offset `+0x40`, with HRESULT checking. The receiver is created/retrieved through a global object slot; its interface and method name are not resolved. A later message says `Ocorrencia lancada com sucesso !!!`, but that UI message is not proof of committed database persistence.
- SQL is assembled by concatenating values into quoted literals. No parameter binding or explicit quote-escaping was identified in the inspected handler region. This is a static risk indicator for malformed SQL and possible injection if user-controlled text reaches the literal unchanged; exploitability is not established because upstream normalization and the full receiver contract remain unresolved.

## Schema cross-check

`Ocorrencias` DDL declares:

- `Chave int IDENTITY(1,1) NOT NULL`.
- `Cd_Jogador int NULL`.
- `Dt_Ocor datetime NULL`.
- `Cd_Ocor char(4) NULL`.
- `Descricao text NULL`.
- `Cd_Usuario char(4) NULL`.

The observed INSERT columns match the schema and omit `Chave`, consistent with the IDENTITY declaration. The excerpt does not show a primary-key constraint for this table. This is structural compatibility, not proof that the SQL executed or persisted successfully.

## frmNovaOcorPadrao and CadOcor

- Designer declares `GTMaskText.GTMaskText txtCodigo` and `GTMaskText.GTMaskText txtDescricao`, plus `cboTipoOcor` (`SSOleDBCombo`).
- `cmdOK_Click` at VA `00638040` prepares late-bound assignments to `Cd_Ocor`, `descricao` and `TipoOcor` on a data object. No direct SQL INSERT/UPDATE/DELETE appears in this form; final persistence is delegated and unproven.
- The GTMask32 TypeLib inventory maps `txtDescricao_Change` to `_DMaskEvents.Change` (DISPID 2). The control exposes `DataSource` as a pointer to `IRowCursor` and `DataField` as BSTR, but no actual `DataSource`/`DataField` binding assignment was recovered from this designer; form-level data binding remains unproven.
- `Form_Load` builds `SELECT * FROM CadOcor WHERE Cd_Ocor = '...'` from a form field.
- It also builds `SELECT Max(Cd_Ocor) as UltCodigo FROM CadOcor WHERE Cd_Ocor < '9'`. This is a character comparison against a one-character threshold; its ordering/numbering semantics depend on the stored code format and SQL collation.
- DDL for `CadOcor`: `Cd_Ocor char(4) NOT NULL`, `Descricao varchar(50) NOT NULL`, `TipoOcor tinyint NOT NULL`. No primary-key constraint is shown in the inspected table block.
- `gtmask32.ocx` TypeLib identity is separately documented in AUD-872. No form or project source was modified as part of this audit.

## Limits and next actions

1. Resolve the COM receiver and vtable method used at `0070841D` before assigning an Execute/Save method name.
2. Trace the source of each INSERT value, especially `Descricao`, and confirm whether any normalization or escaping occurs before concatenation.
3. Cross-check the exact column/value order against the complete `Ocorrencias` DDL and any triggers/procedures preserved in the SQL snapshots.
4. Reconstruct the delegated data-object contract used by `frmNovaOcorPadrao.cmdOK_Click`.
5. Keep all local untracked `.frm`/`.frx` variants intact until a controlled candidate copy is prepared.

No runtime behavior, SQL execution, database persistence or ActiveX compatibility is claimed.
