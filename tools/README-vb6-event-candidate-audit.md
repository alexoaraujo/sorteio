# VB6 MethodLinks event-candidate lexical audit

Read-only analyzer for `FORM_METHODLINKS_V4.csv`, optionally correlated to the parser's `listing.json`.

## Usage

```powershell
python tools/vb6_event_candidate_audit.py FORM_METHODLINKS_V4.csv --listing report-v2/listing.json --json event-candidates.json --csv-out event-candidates.csv
```

The analyzer filters `kind=native_jmp` and classifies each `manifest_name` as:
- `unknown_event_placeholder`: contains `_UnknownEvent_`;
- `event_like_name`: ends in a recognized broad VB6-style event suffix;
- `non_event_or_procedure_name`: no recognized broad suffix.

It also reproduces the exact historical Workflow49 name-only candidate predicate:
```python
r"_(?:UnknownEvent_\\d+|Click|Load|Unload|Timer|Change|KeyPress|DblClick)$"
```
The result is exposed as `workflow49_name_candidate_count`, `workflow49_name_candidate_forms`, and per-row `workflow49_name_candidate`. For the current MethodLinks V4 input, this reproduces 50/104 records, matching the historical Workflow49 readback. This is only a lexical count, not proof of event binding or runtime dispatch.

With `--listing`, the tool joins by normalized target VA, extracts quoted event-like strings from the matched pseudocode body, and emits a candidate only when exactly one distinct literal is found. The original signature/name is preserved. A literal may be a call-routing or logging string; it is not proof of a native event binding or dispatch.

No executable or COM component is loaded; all inputs are read only.
