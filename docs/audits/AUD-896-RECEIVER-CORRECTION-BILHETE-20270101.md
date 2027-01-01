# AUD-896 — Receiver correction for two alleged Bilhete accessor callsites

**Date:** 2027-01-01
**Branch:** `reconstruction/vb6-source-parser-20261230`
**Base HEAD:** `540177f7e7f77b473dfb70e4ad0527239413c1c2`
**Method:** static PE/disassembly and MethodLinks cross-check; no binary execution or COM activation.

## 1. Question

AUD-728 assigned two calls at `004BDD1D` and `004D3C87`, both using vtable byte offset `+0x39C`, to designer control `Bilhete` (`Cartela15.ctrlCartela15`) based on `arg8_pattern`. This audit tests whether the receiver is actually that child control.

## 2. Independent method identity

The two containing procedures are independently anchored by AUD-726 MethodLinks to the `frmSorteioRandomico` object descriptor `objectinfo_va=004151B0`:

| Procedure entry | Native target | Manifest name | MethodLinks objectinfo | MethodLinks slot candidate |
|---|---|---|---|---|
| `004BCDF0` | `Proc_15_21_4BCDF0` | `LimpaTela` | `004151B0` | `0x764` |
| `004D38A0` | `Proc_15_41_4D38A0` | `MostraBilheteMaisAvancado` | `004151B0` | `0x7B4` |

Both MethodLinks entries have `target_entry_match=SIM`; their procedure-name divergence remains documented and is not resolved by this audit. Important identity caveat: AUD-258/AUD-259 downgraded the exclusive nominal identity of descriptor `004151B0`; it is safest here to call this the receiver associated with the `frmSorteioRandomico` candidate/method inventory, not to claim that the descriptor identity is independently exclusive.

## 3. Receiver provenance at the calls

At `004BDD1D`, the procedure loads `arg_8` into EAX, dereferences it into ECX, pushes the same `arg_8`, and calls `[ECX+0x39C]`:

```asm
004BDD14  mov eax, arg_8
004BDD17  mov ecx, [eax]
004BDD19  mov edx, arg_8
004BDD1C  push edx
004BDD1D  call [ecx+0000039Ch]
```

At `004D3C87`, the same pattern appears with EDX:

```asm
004D3C7E  mov ecx, arg_8
004D3C81  mov edx, [ecx]
004D3C83  mov eax, arg_8
004D3C86  push eax
004D3C87  call [edx+0000039Ch]
```

In these instance procedures, `arg_8` is the hidden instance receiver (`Me`/this), not an independently loaded child-control field. The containing procedure entries are mapped by AUD-726 to object descriptor `004151B0` in the `frmSorteioRandomico` candidate inventory (subject to the descriptor-identity caveat above). The calls therefore use the containing instance receiver's vtable, not a separately loaded `Bilhete` control pointer. The `arg8_pattern` heuristic alone did not justify identifying the direct receiver as the child control `Bilhete`.

## 4. Return-value usage and limits

Both calls pass an additional constant immediately before the receiver:
- `004BDD1D`: `0x60030009` and `0`.
- `004D3C87`: `0x6003000D` and `3`.

In both cases, EAX is passed to `__vbaObjSet`; the resulting object is then passed to `__vbaLateIdCall`. This establishes a static call chain in which the `+0x39C` method returns an object subsequently used in late-bound dispatch. Consequently, the returned object could still be a child control (including `Bilhete`), but the available evidence does not identify it as such. The constants are no longer merely unidentified values: their exact DISPIDs match the two named Cartela15 members above. The meaning of the adjacent `0`/`3` values and the exact ABI of slot `+0x39C` remain unresolved.

The cross-corpus TypeLib inventory contains no declared member at `+0x39C`. However, the two constants passed to that slot have exact DISPID matches in `ctrlCartela15.ocx` TypeLib: `0x60030009` = `_ctrlCartela15.Inicializa` (FUNC, TypeLib vtable offset `0x07A4`, six optional ByRef VARIANT parameters), and `0x6003000D` = `_ctrlCartela15.NumerosCartela` (FUNC, offset `0x07AC`, parameters `ByRef SAFEARRAY(BSTR)`, `I2`, and optional `ByRef BSTR`). This is strong cross-evidence that the returned object used by the late-bound call may be a `ctrlCartela15` object, and the external designer has a `Cartela15.ctrlCartela15` control named `Bilhete`. It does **not** prove that the returned object is that specific control: the receiver of `+0x39C` is still the containing instance, and the return-object identity is not independently resolved. The direct slot `+0x39C` itself is not a declared Cartela15 TypeLib member; inherited/private/runtime-facing contracts remain possible.

## 5. Correction

- Keep both machine callsites and their instruction validation in AUD-728 as historical observations.
- Remove the attribution of `004BDD1D` and `004D3C87` as calls whose **direct receiver** is child control `Bilhete`; retain the returned-object identity as unresolved because the result is late-bound.
- Keep `Bilhete` in the designer inventory, but set its confirmed AUD-728 direct-receiver accessor count to zero in the corrected AUD-892 crosswalk. The two form-mediated calls are strong indirect `ctrlCartela15` candidates because their DISPIDs match `Inicializa` and `NumerosCartela`, but the returned-object identity is not proven; they are not counted as confirmed Bilhete accessors.
- Clear the erroneous `form_field_offset=0x39C` in the AUD-892 row: `0x39C` is an indirect vtable byte offset, not a designer field offset.
- Correct the AUD-892 aggregate from 18 controls / 81 calls to 17 controls / 79 calls. `frmSorteioRandomico` changes from 10 / 50 to 9 / 48; `frmProgramacao` remains 8 / 31.
- Do not infer the child control, IID, method name, parameter signature, or semantics from these calls.

## 6. Reproducibility and safety

The exact call bytes are present in `Sorteio.exe` at file offsets `0x0BDD1D` and `0x0D3C87`, respectively: `FF 91 9C 03 00 00` and `FF 92 9C 03 00 00`. The disassembly rows, MethodLinks entries, prior descriptor identity caveats, and corrected AUD-892 CSV were cross-checked. No executable or COM object was run, loaded, registered, or instantiated.


### Call-argument-count clarification (AUD-911)

The TypeLib signature of `_ctrlCartela15.Inicializa` declares six optional `ByRef VARIANT` parameters, but the actual callsite `004BDD1D` pushes explicit argument count `0` before DISPID `0x60030009`. All six optional parameters are omitted at this callsite; do not describe this invocation as passing six color arguments. The `NumerosCartela` call at `004D3C87` pushes explicit argument count `3`, matching its three TypeLib parameters. See AUD-911.
