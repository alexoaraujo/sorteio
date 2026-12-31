# VB6 MethodLinks event-candidate lexical audit

Read-only analyzer for `FORM_METHODLINKS_V4.csv`.

## Usage

```powershell
python tools/vb6_event_candidate_audit.py FORM_METHODLINKS_V4.csv --json event-candidates.json --csv-out event-candidates.csv
```

The analyzer filters `kind=native_jmp` and classifies each `manifest_name` as:
- `unknown_event_placeholder`: contains `_UnknownEvent_`;
- `event_like_name`: ends in a recognized VB6-style event suffix;
- `non_event_or_procedure_name`: no recognized suffix.

These labels are lexical only. They do not establish native event dispatch, control binding, receiver identity, or runtime behavior. The separate historical count of 50 name-based candidates is deliberately not equated with the output classes.

No executable or COM component is loaded. Input is read only.
