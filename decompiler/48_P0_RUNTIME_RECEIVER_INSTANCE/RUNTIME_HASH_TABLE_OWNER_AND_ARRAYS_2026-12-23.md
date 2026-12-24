# MSVBVM60 hash-table owner and per-index arrays — 2026-12-23

**Supersedes the earlier owner-status limitation** in `ALL_MODULE_AND_REGISTRY_AUDIT_2026-12-23.md`. The registration sequence is now anchored to its containing function and direct caller.

## 1. Provenance and validation

Source: `decompiler/sorteio_original/MSVBVM60.DLL`

- Size: 1,386,496 bytes
- SHA-256: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`
- Git blob SHA-1: `794c35890febf980e4d86402a72bb58d83139110`

The new auditor `receiver_hash_table_owner_audit.py` was run by GitHub Actions. Workflow run [51469404943](https://github.com/alexoaraujo/sorteio/actions/runs/51469404943) completed **successfully**, including the test suite, owner/array audit, and artifact uploads.

Artifact: `sorteio-runtime-receiver-hash-table-owner`  
SHA-256 of `hash-table-owner-array-audit.json`: `a85f6244e7433dad353c2ccec48e03face0d4065a18297d34cd4867d68ed3ed2`

## 2. Primary initializer and owner

The sequence previously isolated at `660049AD–660049D8` belongs to function `66004933`. A direct caller is confirmed at `66003D53`.

The caller obtains the count from the 16-bit field at `[[6610E76C] + 0x48]` and passes it to `66004933`.

The initializer allocates two parallel arrays of `count * 4` bytes. For each index from 16 through `count - 1`:

- It creates a tuple `[offset, 66068653, index]`.
- It creates a companion tuple `[offset, 66068685, index]`.
- The offset starts at `0x40` and advances by `4`.
- Each tuple is looked up/inserted through `66004AC5`; the returned hash-entry payload pointer is stored in the corresponding array.

Global array mapping, now confirmed by allocation and assignment order:

| Global | Contents |
|---|---|
| `6610EC50` | First allocation: returned hash-entry payload pointers for `66068653` |
| `6610EC58` | Second allocation: returned hash-entry payload pointers for `66068685` |
| `6610EC54` | Count |

This corrects the earlier preliminary interpretation of the two global array assignments.

## 3. Generic hash-table descriptor

The 12-byte descriptor at `6610EC40` is:

`21 0E 01 04 04 04 2A 00 C6 99 01 66`

The lookup helper `66004B30` reads the first six descriptor bytes as three field offsets `[0x21, 0x0E, 0x01]` and three field widths `[4, 4, 4]`. The helper chain is:

- `66004B13`: sum of the three DWORD key fields modulo `0x35` (53).
- `66004B30`: bucket lookup and three-field comparison.
- `66004BA4`: allocation/expansion and insertion path.
- `66004AC5`: lookup-or-insert wrapper; returns the node payload pointer at `node_base + 4`.

This is a generic three-field hash/interner table. The fact that one key field is a code address does not, by itself, prove callback dispatch or COM semantics.

## 4. Secondary initializer

Function `66009AF7`, called directly at `66009A1D`, uses the same generic helper:

- In table `6610EC40`, it registers tuples containing `66067109`, with the offset beginning at `0x40) and advancing by `4), and indices beginning at 16.
- It also registers a separate tuple `[0xE8, 0x20, 0]` in table `6610F160`.
- Its returned pointers are stored in an allocated array attached at `[argument_1 + 0x108]`.

This second initializer confirms that `66004AC5` is a generic metadata/hash-table helper, not a helper dedicated to a single callback pair.

## 5. Per-object array copying and cleanup

The helper `66009BD3` receives a pointer-to-pointer, a shared target pointer, and a DWORD count. If the existing pointer differs from the shared target, it copies the requested DWORDs with `REP MOVSD`, then replaces the pointer. Confirmed direct callers include:

- `6605A060` and `6605A34C`, passing global array `6610EC50`;
- `66009D59`, passing global array `6610EC58`;
- Additional callsites `66009A2F` and `6605A1CF`.

The cleanup routine at `6600EA20` frees and clears both global arrays.

This establishes that the per-index hash-entry pointers are propagated into object-owned pointer fields. It does **not** establish that the stored code addresses are subsequently called.

## 6. Receiver and COM/ActiveX conclusions

- `66068653` loads the receiver from `[argument_1]` into ECX and calls `66068595`; its failure path writes through argument 2.
- `66068685` is a companion two-argument wrapper. It checks object flags, calls `66064762` and `66063F3B`, and has a `0x80020009` Automation-error path.
- `660653AB` decrements the DWORD at `[ECX + 8]`; when the count reaches zero and flag conditions permit, it calls `66059C7D`.
- `66068595` reads `[receiver + 0x30]` and fields of that pointed object. `660653AB` also reads `[receiver + 0x30]`. This is evidence of a shared layout pattern, not proof that the two paths receive the same instance.
- The three adjustment thunks at `6606873C`, `66068770`, and `660687A4` still subtract `0x14` before calling `66068595`.

The new full-operand linear scan of executable sections found zero memory operands at descriptor candidate displacements `0x0E`, `0x12`, `0x21`, and `0x25), and zero indirect CALL/JMP candidates at those exact displacements. This is bounded evidence only; computed offsets, register-indirect calls, and other modules' runtime interactions are not ruled out.

## 7. Status and next blocker

**Completed:** owner anchoring, direct caller proof, generic hash-table schema, two primary per-index arrays, secondary initializer, copy/cleanup paths, and reproducible Windows Actions validation.

**Still unproven:**
- the final consumer/dispatcher that invokes any stored function pointer;
- the symbolic COM interface/class/IID represented by these records;
- whether the `66068595` receiver aliases the `660653AB` receiver from the `66059C7D` path;
- dynamic behavior and semantic equivalence.

The repository policy prohibits executing original PE/COM modules in the Codex environment. No original binary was executed or modified. The next required evidence is either a reviewed isolated-lab trace supplied from an authorized Windows test environment, or a further static Ghidra data-flow result that connects the returned node payload to its eventual indirect invocation. Do not mark callback invocation or same-instance identity as PASS without that evidence.
