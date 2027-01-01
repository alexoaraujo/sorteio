# AUD-895 — Cross-corpus TypeLib search for custom IID and vtable slots

**Date:** 2027-01-01
**Branch:** `reconstruction/vb6-source-parser-20261230`
**Base HEAD:** `31f4b84593e079652aff5ea18b3f93d14b26824b`
**Method:** static byte parsing only; no COM activation, registration, DLL/OCX loading, or application execution.

## 1. Objective

Continue AUD-894 by checking whether IID `0104BAD2-9AB4-4207-9093-899F473E8B02`, the shared metadata GUID `C90D13F8-7C32-477B-ACD8-5B2267E3C423`, or the observed vtable byte offsets `0x50`, `0x54`, and `0x2B0` can be identified in the available public MSFT TypeLib corpus.

## 2. Corpus and method

The candidate inventory in `decompiler/15_SORTEIO_EXE/03_CONTRATOS/AUD-830-COM-TYPELIB-CANDIDATES-20261231.csv` lists 16 binaries with parsed MSFT TypeLib resources. The generic parser was rerun over all 16 candidates, producing 17 parsed library records (one PE contains multiple MSFT resources), 682 TypeInfos, 2,550 functions, 2,972 variables, and 5,522 normalized member rows.

Output was written outside the repository to `D:\AUD895_TYPELIB_CROSSCORPUS_20270101`. Search inputs were the complete generated `typelib-inventory.json` and `typelib-members.csv`. No candidate binary was loaded or executed.

## 3. Results

| Test | Result |
|---|---|
| IID `0104BAD2-9AB4-4207-9093-899F473E8B02` in parsed TypeInfo identities | No match |
| GUID `C90D13F8-7C32-477B-ACD8-5B2267E3C423` in parsed TypeLib GUID fields | No match |
| Declared member at vtable byte offset `0x2B0` | No match |
| Declared members at offsets `0x50` / `0x54` | Multiple matches across unrelated interfaces |
| Cartela15 public TypeLib member at `0x7B4` | `_ctrlCartela15.CorTitulo` PROPERTYPUT |

The `0x50` and `0x54` matches occur in multiple unrelated libraries, including MSVBVM60 interfaces (`AmbientProperties`, `DataBinding`, and `_HiddenInterface`), plus third-party controls and standard libraries. These offsets are therefore not discriminating evidence for the custom IID.

The `0x7B4` match in `ctrlCartela15.ocx` is a separate, exact public TypeLib member: `_ctrlCartela15.CorTitulo` PROPERTYPUT, IID `0D7A3EF8-674C-48E1-92BC-B3656FEFDD0E`. It is not the custom IID from AUD-894. AUD-381's call at slot `+0x7B4` has its receiver identified as the form argument `arg_8`, not as the global Cartela15 receiver. Offset equality alone does not establish that AUD-381 invokes the Cartela15 member; this is recorded as a numeric coincidence pending receiver/interface proof.

## 4. Interpretation

The scanned public TypeLib corpus does not identify the custom IID or the GUID in the shared metadata block. It also provides no declared member for slot `+0x2B0`. The widespread `+0x50`/`+0x54` matches show why slot numbers without a confirmed IID and receiver cannot be used to name a method.

The evidence remains compatible with a private interface, a runtime/host contract, an interface omitted from the scanned TypeLibs, or metadata whose identity is not exposed through the parsed public TypeInfos. These are alternatives, not established classifications.

## 5. Impact on reconstruction

- Keep IID `0104BAD2-9AB4-4207-9093-899F473E8B02` and slots `+0x50`, `+0x54`, `+0x2B0` unresolved.
- Do not map the AUD-381 `+0x7B4` call to `CorTitulo` based only on offset equality.
- Do not synthesize COM interfaces, method names, argument types, or ABI behavior in VB6/C#/Python.
- Preserve AUD-727 and AUD-894 scope/counts; this cross-corpus audit is additive and does not rewrite their inventories.

## 6. Next evidence required

1. Resolve the IID through executable data references, COM metadata structures, and any embedded/private interface descriptors not represented in public TypeLibs.
2. Compare the Cartela15 object's runtime-facing interface pointer provenance with the exact call at `004ADA39`, without activating the control.
3. Continue tracing the form receiver at AUD-381's `004D13E8` call independently from the Cartela15 object.
4. Inspect the TypeLibs/metadata of any additional recovered binaries only when their provenance and identity are established.

## 7. Safety and reproducibility

The parser consumed files as bytes and emitted inventory data. No executable, OCX, DLL, or COM object was run, loaded, registered, or instantiated. No database access occurred. Existing untracked recovery artifacts were not modified, staged, or removed.
