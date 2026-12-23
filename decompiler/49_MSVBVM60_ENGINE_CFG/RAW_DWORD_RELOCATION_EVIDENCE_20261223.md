# PE relocation evidence for raw DWORD fields around 660687A4

Date: 2026-12-23
Source DLL: MSVBVM60.DLL, size 1,386,496 bytes, SHA-256 3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e.
Validator: raw_dword_relocation_audit.py

## Result

Local execution returned PASS_HIGHLOW_RELOCATION_BACKED_ABSOLUTE_VA_FIELDS.

- All 33 raw occurrences of 660687A4 have a PE base-relocation entry of type 3 (IMAGE_REL_BASED_HIGHLOW) at the field location.
- The 33 contexts contain 396 neighboring DWORD slots in total. Of these, 363 nonzero slots have type-3 HIGHLOW relocations; the remaining 33 slots are zero DWORDs without relocations.
- All 363 nonzero neighboring field values map into raw-backed executable PE sections.
- The 363 nonzero neighboring fields contain 30 distinct destination VAs.
- The relocation table contains 30,554 non-ABSOLUTE relocation entries in the source image.

## What is proven

IMAGE_REL_BASED_HIGHLOW instructs the PE loader to add the image-base delta to the 32-bit field. The relocation entries therefore prove that these 396 locations are absolute relocatable VA fields, rather than merely DWORD values that happen to resemble addresses.

For the 363 neighboring fields, the stored VAs also fall within executable raw-backed PE sections. This is direct evidence of relocatable address fields whose values point into executable image ranges.

## What remains unproven

- Whether each destination is an instruction boundary or function entry.
- Whether the fields are callbacks, dispatch entries, helper references, or another code-address-bearing structure.
- The base address, extent, owner, and runtime use of the repeated records.
- Whether all four exact byte-context templates share the same semantic layout.

The HIGHLOW relocation proves absolute-VA relocation semantics for the field, not the higher-level meaning of the field or its destination. Function names, pointer types, COM ownership, and runtime reachability remain unassigned.

## Reproducibility

The validator consumes the prior bounded-context JSON and the exact hash-locked DLL. It asserts 33/33 HIGHLOW-relocated match fields, 363/396 HIGHLOW-relocated neighboring slots, 33/396 zero/unrelocated slots, and 363/396 executable raw-backed destinations. The workflow now runs this assertion before uploading the combined raw-DWORD context artifact.

No DLL execution, process-memory access, COM activation, or database operation was performed.
