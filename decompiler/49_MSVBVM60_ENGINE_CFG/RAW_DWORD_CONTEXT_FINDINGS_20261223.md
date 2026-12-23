# Raw DWORD occurrence context findings — 660687A4

Date: 2026-12-23
Source: hash-locked `MSVBVM60.DLL` (SHA-256 `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`)

## Automated extraction result

- Exactly 33 byte-exact little-endian occurrences of `A4 87 06 66` were found, matching the existing inventory.
- All 33 are in the PE `.text` executable section.
- Each occurrence has a 24-byte before/after context in CI artifact `sorteio-msvbvm60-raw-dword-context`.
- The conservative Capstone probe found zero candidate instructions whose decoded immediate or memory displacement equals `660687A4` while spanning the four matched bytes.
- This zero is not proof of data: the probe deliberately does not assume instruction alignment and does not decode arbitrary data as code.

## Repeated-context structure

The 33 context windows collapse to four exact 52-byte patterns (24 bytes before + 4-byte match + 24 bytes after):

| Exact context frequency | Interpretation |
|---:|---|
| 28 | One dominant repeated template |
| 2 | Second repeated template |
| 2 | Third repeated template |
| 1 | Fourth template |

In every record, the match begins at context offset 24. The surrounding bytes therefore show repeated DWORD-sized fields around the target value, rather than isolated occurrences embedded in otherwise unrelated instruction bytes. This is consistent with a repeated pointer-like or dispatch-record layout, but does not establish the field type, table boundaries, ownership, or whether each neighboring DWORD is an address.

The sites are spread through `.text` and include recurring spacing patterns. Executable section membership alone is not evidence that these bytes are instructions.

## Next validation required

1. Decode each neighboring DWORD against PE section ranges and test candidate destinations for plausible entry bytes, keeping the results as candidate evidence.
2. Check whether the repeated contexts are part of bounded structures referenced by code, using verified xrefs to the structure bases.
3. Compare the four templates and their site spacing before assigning any table or record interpretation.
4. Keep `660687A4` classified as an untyped raw DWORD match until structure-base references and field use are proven.

No DLL execution, process memory access, COM activation, or database operation was performed.
