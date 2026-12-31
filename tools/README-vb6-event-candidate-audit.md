# VB6 MethodLinks event-candidate lexical audit

Read-only analyzer for `FORM_METHODLINKS_V4.csv`, optionally correlated to the parser's `listing.json`.

## Usage

```powershell
python tools/vb6_event_candidate_audit.py FORM_METHODLINKS_V4.csv --listing report-v2/listing.json --json event-candidates.json --csv-out event-candidates.csv
```

The analyzer filters `kind=native_jmp` and classifies each `manifest_name` as:
- `unknown_event_placeholder`: contains `_UnknownEvent_`;
- `event_like_name`: ends in a recognized VB6-style event suffix;
- `non_event_or_procedure_name`: no recognized suffix.

With `--listing`, it joins by normalized target VA, extracts quoted event-like strings from the matched pseudocode body, and emits a candidate only when exactly one distinct literal is found. The original signature/name is preserved. A literal may be a call-routing or logging string; it is not proof of a native event binding or dispatch.

The separate historical count of 50 name-based candidates is deliberately not equated with the lexical classes or pseudocode literals. No executable or COM component is loaded; all inputs are read only.
