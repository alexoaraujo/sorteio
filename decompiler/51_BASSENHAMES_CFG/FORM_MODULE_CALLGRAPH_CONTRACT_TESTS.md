# frmSenhaMes — call graph, contracts, persistence boundary and synthetic test plan

Date: 2026-12-23
Branch: `work/bassenhames-update-cfg-20261223`
Scope: static inspection of recovered exports plus a non-sensitive reconstruction contract. No legacy executable, DLL, VB6 runtime, COM server or database was executed or modified.

## 1. Call graph and reference inventory

### Confirmed edge

```text
basSenhaMes.Proc_8_2_48D730
  -> global form-instance slot 004DC19C
  -> COM/vtable dispatch at 0048D965 (slot +02B0h)
  -> frmSenhaMes.Show 1 (modal; independently represented in pseudocode)
  -> frmSenhaMes.Form_Load
  -> user interaction
  -> frmSenhaMes.cmdOK_Click
       -> reads txtSenha.Text
       -> transfers BSTR/Variant to global handoff slot 004DC180
       -> Unload Me
  -> caller resumes and consumes the handoff state
```

Evidence: `basSenhaMes.bas` x86 listing around lines 3725–3799 and the caller continuation after 0048D965; `frmSenhaMes.frm` designer and handlers; independent pseudocode export for the modal `Show 1` interpretation.

### Search results and limits

- The exact vtable instruction `FF91B0020000` occurs in the recovered `basSenhaMes.bas` at 0048D965 and in `modVBGuard.bas` at 004D9435.
- The latter is a separate object/context; no evidence links it to `frmSenhaMes`. Do not merge these edges in the graph.
- A content search for `frmSenhaMes` found the source export, project manifests, pseudocode and mirrored recovery copies. It did not establish a second independent runtime caller.
- A content search for `004DC19C` found the instance-slot references in `basSenhaMes.bas` and mirrored copies; no second module-level caller was established in the searched corpus.
- The `.frm` export contains no `Form_QueryUnload`, `Form_Unload`, `KeyPreview`, or Cancel-button declaration. This is evidence about the recovered form export only, not proof of Windows close-box/Esc behavior.
- This is a bounded textual/x86 reference inventory, not a complete executable-wide interprocedural graph. Indirect dispatches, missing exports, and runtime-created references remain open.

## 2. Close, Escape and cancellation semantics

Static evidence confirms a modal dialog and an OK handler that reads the text, writes the handoff slot and unloads the form. The designer has no Cancel button. No dedicated close/unload event handler was recovered in the 668-line export.

Therefore the legacy result for close-box, Alt+F4, Esc, focus loss, or external unload is **unknown**. Do not silently map any of these to an accepted or rejected result.

For the new application, define a distinct `Cancelled` outcome for every user-initiated dismissal path, unless a separately approved product requirement specifies otherwise. The UI must never call the provider on cancellation.

## 3. Non-sensitive application contract

These are proposed new-system contracts, not recovered VB6 signatures:

- `LoadMonthlyAccessView(attemptNumber?) -> ViewModel`: presentation data only; attempt number is display metadata.
- `SubmitMonthlyAccess(input) -> Task<ProviderResult>`: passes the input to an authorized provider; the UI does not make the authorization decision.
- `CancelMonthlyAccess() -> Cancelled`: closes the interaction without provider invocation or persistence.
- `GetMonthlyAccessStatus() -> StatusView`: exposes only non-secret state needed by the UI.

Provider result categories for the adapter boundary: `Accepted`, `Rejected`, `Unavailable`, `TimedOut`, and `Failed`. These are transport/application outcomes, not a specification of the proprietary decision mechanism.

Security invariants:
- Do not persist the entered value in UI state beyond the active interaction.
- Never place the input, derived credential material, or provider payload in logs, telemetry, exception text, crash reports, or analytics.
- Clear transient input references when the interaction ends, where the platform permits.
- Enforce single-flight submission and prevent duplicate clicks from issuing concurrent provider calls.
- Keep provider credentials and authorization logic outside the UI and outside this repository's reconstruction layer.

## 4. Persistence boundary

The recovered form handlers show UI data collection and handoff; they do not show an ADO/Recordset operation in `cmdOK_Click`. This does **not** prove that the caller or an external provider never persists related state.

The wider BAS inventory contains Recordset operations, but no schema-backed mapping from those operations to this form's input or authorization outcome has been established. Consequently:
- no database table, column, stored procedure, or transaction is assigned to the form;
- no secret or entered value is to be persisted by the new UI;
- any required audit record must contain only approved non-secret metadata and be designed separately;
- SQL integration tests must use a disposable database and synthetic data only.

## 5. Synthetic test matrix

These tests validate the new UI/application boundary with a fake provider. They must not contain real credentials or reproduce the legacy authorization algorithm.

| ID | Scenario | Expected assertion |
|---|---|---|
| UI-01 | Open dialog, first attempt | Correct title and input control; no provider call |
| UI-02 | Open with attempt number greater than one | Attempt metadata is presentation-only |
| UI-03 | Submit synthetic input once | Exactly one provider request; UI waits for typed result |
| UI-04 | Double-click/rapid submit | At most one in-flight provider request |
| UI-05 | Cancel action | Returns `Cancelled`; provider call count remains zero |
| UI-06 | Close box / Esc | New UI consistently returns `Cancelled`; no claim of legacy equivalence |
| UI-07 | Provider unavailable | Non-secret error state; input is not logged |
| UI-08 | Provider timeout | Timeout state; controls recover without duplicate submission |
| UI-09 | Provider failure | Generic safe error; exception/payload not exposed |
| UI-10 | Accepted/rejected fake result | UI renders the supplied typed state without deciding it |
| SEC-01 | Capture logs/telemetry during all cases | No input, secret, or provider payload appears |
| LIFE-01 | Close while request is pending | Cancellation policy is deterministic; late response cannot reopen or mutate disposed UI |
| PERSIST-01 | Run against disposable database, if persistence is later introduced | Rollback/isolation and no secret persistence |

## 6. Evidence and acceptance traceability

| Requirement | Legacy evidence | New-system verification |
|---|---|---|
| Modal presentation | `Proc_8_2_48D730`, call-site 0048D965; pseudocode `Show 1` | UI-01 |
| Attempt text is presentation | `Form_Load`, reads `Tentativa` and updates caption | UI-02 |
| Input is collected on OK | `cmdOK_Click`, reads `txtSenha.Text` | UI-03 |
| Input handoff precedes unload | `cmdOK_Click`, slot 004DC180 then `Unload Me` | UI-03 |
| Cancel/close legacy behavior | Not established by export | UI-05/UI-06 define new contract only |
| Provider decision | Opaque/out of scope | UI-10 with fake provider |
| Persistence mapping | Not established | PERSIST-01 only after schema approval |
| Secret redaction | New-system security requirement | SEC-01 |

## 7. Remaining blockers

1. Full executable-wide caller graph and indirect-dispatch resolution remain unproven.
2. Legacy close-box/Esc behavior remains unknown; no runtime exercise is authorized in this workstream.
3. No schema-backed persistence mapping exists for the form.
4. Synthetic test cases are specified here; implementation and execution in the new application's actual test framework remain pending.
5. No VB6 runtime equivalence, PE identity proof, or functional equivalence claim is made.

## 8. Safety and integrity

Inspection was read-only. No executable, DLL, VB6 runtime, COM component, original SQL database, or production procedure was run. No proprietary credential-generation, validation, recovery, or licensing algorithm is specified or reconstructed.
