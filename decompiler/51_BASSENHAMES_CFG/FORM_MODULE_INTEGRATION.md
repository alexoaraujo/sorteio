# basSenhaMes ↔ frmSenhaMes — fluxo de integração e lacunas

Date: 2026-12-23
Branch: `work/bassenhames-update-cfg-20261223`
Scope: static evidence only; no legacy executable, VB6 runtime, COM component, or original database was executed.

## 1. Object boundary confirmed

The recovered object index `Sorteio/decompile/Sorteio.txt` (blob `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c`) lists these adjacent objects and entries:

### `basSenhaMes`
- `Proc_8_0_489B40`
- `Proc_8_1_48D1E0`
- `Proc_8_2_48D730`
- `Proc_8_3_48DDD0`
- `Proc_8_4_48F4B0`
- `Proc_8_5_48F850`
- `Proc_8_6_48FEA0`

### `frmSenhaMes`
- `Form_Load` — `00490700`
- `cmdOK_Click` — `004902C0`
- `Proc_9_2_490AB0` — `00490AB0`

This proves that the form is a distinct recovered VB6 object, with two named event procedures and one additional procedure. The object index alone does not establish control properties, field names, parameter types, return values, or call order.

## 2. Caller-side relationship

A separate static analysis note in the repository describes a caller-side transition from the legacy authorization/access workflow into `frmSenhaMes`. That is useful evidence that the form participates in the monthly-access user journey, but the note is not a substitute for the actual event procedure listings or a verified cross-reference table.

For safety and clean separation, this document intentionally does not reproduce or specify the proprietary credential-generation, credential-validation, or licensing-gate algorithm. The new system must integrate with an authorized provider contract rather than reimplementing or bypassing that mechanism.

## 3. What is not yet proven

The currently available object index and recovered `basSenhaMes` listing do not prove:
- which exact `basSenhaMes` method instantiates or displays the form;
- whether the form is modal or modeless;
- which controls are read or written by `Form_Load` and `cmdOK_Click`;
- whether `Proc_9_2_490AB0` is a helper, event continuation, or externally invoked procedure;
- the form's complete close/cancel behavior;
- exact inputs/outputs crossing the form/module boundary;
- which Recordset fields are persisted by each UI action.

Do not infer these details from procedure names or address proximity.

## 4. Required evidence to finish the call graph

1. Recover the complete disassembly/decompiler listing range for `004902C0`, `00490700`, and `00490AB0`, preserving the original source blob and hashes.
2. Recover the form metadata (FRM/FRX or equivalent project metadata) to enumerate controls, names, captions, tab order, and event bindings.
3. Build direct call/xref edges from each `basSenhaMes` procedure to the form procedures and from form procedures back to module procedures. Record callsite address, target, argument setup, and return handling.
4. Trace only non-sensitive data contracts: UI state, validation outcome category, persistence request/result, cancellation, and error state. Treat the credential provider as an opaque authorized dependency.
5. Compare each observable UI state transition against an approved product specification; add synthetic tests for success, rejection, cancellation, provider unavailable, persistence failure, and retry.
6. Keep Recordset field mapping pending until actual field identifiers and assignments are recovered; do not infer schema from COM vtable slots.

## 5. New-system interface proposal (contract only)

The replacement UI should call an application service through a typed interface, for example:

- `LoadMonthlyAccessView()` → non-sensitive display state and allowed actions.
- `SubmitMonthlyAccess(request)` → typed outcome: accepted, rejected, cancelled, provider unavailable, or persistence failure.
- `CancelMonthlyAccess()` → cancellation outcome without side effects.
- `GetMonthlyAccessStatus()` → status needed by the UI, without exposing secret material.

The authorized provider owns any credential/licensing decision. The application service owns request validation, orchestration, persistence transaction boundaries, audit events, and error translation. No secret values should be logged or stored in UI state.

These are proposed new-system contracts, not claims about the exact legacy method signatures.

## 6. Completion status

- Object separation and procedure entry points: confirmed from recovered object index.
- Seven `basSenhaMes` listing boundaries: inventoried in `PROCEDURE_INVENTORY.md`.
- Caller-side association with the form: documented as secondary static evidence; exact edge/callsite still needs primary listing confirmation.
- Form event bodies, controls, parameter contracts, and full cross-object call graph: pending.
- Recordset schema and UI-to-persistence mapping: pending.
- Runtime/functional equivalence: not established.

No changes were made to the original executable, DLLs, database, or local machine.
