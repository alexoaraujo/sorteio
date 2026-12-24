# All-module receiver and callback-registry audit — 2026-12-23

## Scope and custody

This continuation extends the static receiver comparison to every archived PE-formatted file in `decompiler/sorteio_original`, and separately byte-locks the registration-like path around `66068653`.

No original executable, DLL, OCX, or TLB was executed or modified. The analysis read PE bytes only and used Capstone 5.0.9 / Python 3.14 on the connected Windows analysis device.

| Source | Size | SHA-256 | Git blob SHA-1 |
|---|---:|---|---|
| `MSVBVM60.DLL` | 1,386,496 | `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e` | `794c35890febf980e4d86402a72bb58d83139110` |
| `Sorteio.exe` | 909,312 | `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3` | `5019e05de395fb5f3878bb2cc6ec959b7fc03f49` |

The audit rechecked both identities before producing results.

## 1. Cross-module scan

**Result:** `PASS_ALL_ARCHIVED_PE_MODULES_SCANNED`.

- 35 archived files with `.exe`, `.dll`, `.ocx` or `.tlb` extensions were examined; all 35 had valid PE headers.
- The scan covered 8 named runtime functions, 20 unique function-pointer values from the 33 repeated nine-DWORD records, and all 33 record-base addresses.
- 299 exact absolute-DWORD references and 7 validated rel32 CALL/JMP references were found.
- All 306 physical matches were in `MSVBVM60.DLL`.
- The other 34 modules, including `Sorteio.exe`, `MSDERUN.DLL`, `OLEAUT32.DLL`, `OLEPRO32.DLL`, and the archived OCXs, had zero exact matches.
- No exact reference to any of the 33 nine-DWORD record bases was found in the scanned modules.

Breakdown of the seven validated direct calls:
- `66068595`: four callers — `6606865B`, `66068746`, `6606877A`, `660687B0`.
- `660653AB`: three callers — `66048E08`, `6604A0D6`, `6605A047`.

The 299 absolute references include the repeated table entries: each of `6606873C`, `66068770`, `660687A4` and `66068854` appears in all 33 pointer records. The scan also found one code-immediate reference to `66068653` and one to its companion `66068685`.

This extends the earlier Sorteio.exe-only negative scan to the full archived PE set. It is still bounded negative evidence: computed addresses, indirect dispatch, relocations applied only at load time, and runtime-generated pointers are not resolved by exact raw-DWORD scanning.

## 2. Callback-like registration tuple around 66068653

A separate byte-locked readback verified the following instruction sequence:

- `660049AD`: stores `0x40` in a local field.
- `660049B4`: loads table address `6610EC40`.
- `660049BC`: pushes function pointer `66068653`.
- `660049C5`: calls `66004AC5`.
- `660049CF`: pushes companion function pointer `66068685`.
- `660049D8`: calls `66004AC5` again with the same table, `0x40`, and local key field.

The argument tuple passed on the first call is `[0x40, 66068653, [EBP-4]]`; the second is `[0x40, 66068685, [EBP-4]]`. The meaning of `0x40` and `[EBP-4]` remains unknown. The containing function's entry and owner CFG have not yet been anchored, so this remains a local instruction-sequence observation rather than a fully owned caller proof.

The helper at `66004AC5` copies three DWORD fields, calls:
- `66004B13` to compute the sum of the three DWORDs modulo `0x35` (53);
- `66004B30` to search the corresponding bucket chain;
- `66004BA4` on the not-found path to allocate/expand storage, copy the tuple and link a node into the bucket.

This supports a three-DWORD hash-table lookup/insert path. It does **not** prove that the stored function pointer is later invoked; the consumer/dispatcher of table `6610EC40` remains unidentified.

### Wrapper 66068653

The wrapper has a two-argument stack cleanup (`RET 8`). It obtains argument 1 as a pointer to a DWORD, loads the receiver from `[EDI]` into ECX, and calls `66068595` at `6606865B`. On the negative-result path it uses the second argument and calls `660A0394`. Its symbolic role remains unresolved.

No COM class, IID, IStream identity, connection point, event-sink role, or object-class name is assigned by this evidence.

## 3. Receiver identity conclusion

The prior proof remains intact: in the `66059C7D` path, the first argument is loaded into ESI and that same ESI is supplied to `660653AB` and to `6605B67C`.

The separate `66068595` paths are still not linked to that ESI source. The `+0x30` field access shared by `660653AB` and `66068595`, and the `-0x14` adjustments in the three pointer-table thunks, are insufficient to prove same-instance identity or disjointness.

**Status:** static comparison expanded and reproducible; receiver identity **UNRESOLVED**; callback invocation **NOT PROVEN**; semantic equivalence **NOT CERTIFIED**.

## 4. Reproducibility and validation

New source files:
- `receiver_all_module_xref_audit.py`
- `test_receiver_all_module_xref_audit.py`
- `receiver_callback_registry_audit.py`
- `test_receiver_callback_registry_audit.py`

The local validation command was:

```powershell
Set-Location decompiler/48_P0_RUNTIME_RECEIVER_INSTANCE
py -3.14 -m unittest discover -v -p 'test_*.py'
```

Result: **8 tests passed**. A full six-auditor workflow replay also completed with exit code 0: receiver-instance comparison, 6605B680 stack provenance, pointer-table grouping, Sorteio.exe cross-module scan, all-archived-module scan, and callback-registry readback. The Windows replay used the repository-local `_deps` directory for Capstone and the existing analysis modules.

The all-module scan exited 0 and emitted `all-module-xref-audit.json` and `all-module-xref-matches.csv`. The callback-registry audit exited 0 and emitted `callback-registry-audit.json`. Committed evidence copies are in `evidence/2026-12-23/`.

### SHA-256 of analysis artifacts

| Artifact | SHA-256 |
|---|---|
| `receiver_all_module_xref_audit.py` | `FFF858344A3C912E6BB9E5C953ECC6CAAC7F80EF02028BB8A913DA5D4336CF25` |
| `test_receiver_all_module_xref_audit.py` | `03EE3261136B2D6BC6741E1598C8156E0982DB874DB294558DA551682CEF99B9` |
| `receiver_callback_registry_audit.py` | `F17577C7B8CFB8918DC92D986C782A000342445556AC83DD8455C4F307DF9DB0` |
| `test_receiver_callback_registry_audit.py` | `E32B11B14BB16B1732976077DDB1B824D3BC00AC23F70A6318C091E200AA6882` |
| `all-module-xref-audit.json` | `5735DC7332B1751406BF689FBDAF07922E99F53F56910F7DC13EF0CDB2826324` |
| `all-module-xref-matches.csv` | `D16833A114A59C4DDBC3551FF3C2A75942C4A04668DF11664057AFFF9AA4E672` |
| `callback-registry-audit.json` | `DFC510C49B622267886012FFC968B2C131C5757213684AC5CC3029EC2152C0FA` |
| workflow `88-sorteio-runtime-receiver-instance.yml` | `8DD8E2F031FFE415598B3A3D29FEEDD505D3EE7B232E5E06E7B98492268FFADC` |

## 5. Next technical action

Continue statically from the consumer side of `6610EC40`: identify code that looks up and invokes the stored function pointer, anchor the owner of the registration sequence at `660049AD`, and trace the pointer passed into `66068653` back to its producer. Do not promote same-instance identity until a path-sensitive pointer-provenance chain connects it to the `66059C7D` ESI value.

No dynamic execution of the original PE/COM modules was performed. Any future dynamic experiment remains subject to the repository's isolated-lab and original-binary execution restrictions.
