# AUD-882 — MSDERUN/MSVBVM60 descriptor lookup-to-context insertion chain

Date: 2027-01-01
Repository branch: `reconstruction/vb6-source-parser-20261230`
Scope: static disassembly of the bundled x86 runtime in the original Sorteio distribution. No runtime execution or source reconstruction is claimed.

## 1. Binary custody and module identity

Inputs:

| File | Size | SHA-256 | Preferred ImageBase |
|---|---:|---|---:|
| `Sorteio.exe` | 909,312 | `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3` | not used in this audit |
| `MSDERUN.DLL` | 136,192 | `b49a5bdd1fd88de34d807d68a8e18068ef906844d925d3a486f5bea4a031ee84` | `0x57200000` |
| `MSVBVM60.DLL` (bundled) | 1,386,496 | `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e` | `0x66000000` |

The bundled MSVBVM60 is **not** byte-identical to `C:\Windows\SysWOW64\MSVBVM60.DLL` (1,436,032 bytes; SHA-256 `898288bd3b21d0e7d5f406df2e0b69a5bbfa4f241baf29a2cdf8a3cf4d4619f2`). Both report file version 6.0.0.0 and the same preferred base, but target VAs must be interpreted against the correct image. This audit's disassembly and byte signatures are exclusively from the bundled DLL.

Tooling: PE32 parsing with pefile 2024.8.26 and x86 disassembly with Capstone 5.0.7. All addresses below are VAs under the bundled image base.

## 2. Confirmed chain: type-6 parser branch -> GUID/category lookup -> context registration

### 2.1 Parser object initialization

At `MSVBVM60!6606DF91`:

- `EBX := ECX` retains the parser/descriptor wrapper.
- Calls `66050C2A(EBX)`; the callee allocates a `0xA0`-byte object (allocator call at `66050C3A`) and returns its interior pointer.
- Stores that returned object at `[EBX+0x18]`.
- The constructor also links it through the object at `[returned+0x10]`, writing that object's `+0x2C` and the returned object's `+0x78`; then invokes `66007E51`.

The parser later selects a branch from `([EBP+0x28] & 0x0F)`. The jump table at `6606E0F9` has eight entries; index 6 targets `6606E054`.

### 2.2 Case 6 performs lookup

At `6606E054–6606E08D`:

```asm
6606E054  mov ecx, [ebx+10h]       ; context passed to lookup
6606E057  mov esi, [ebx+18h]       ; newly initialized child
6606E05A  lea eax, [ebp+30h]       ; address of 16-byte key
6606E05D  push 20h                 ; required record category/tag
6606E05F  push eax
6606E060  call 6606DA5Bh
6606E071  mov [esi+74h], eax       ; save lookup result on child
...
6606E080  mov ecx, [ebx+10h]
6606E085  push [esi+74h]
6606E088  call 66008A7Eh           ; register result in same context
6606E08D  jmp 6606DFFEh
```

The key is a 16-byte value at `EBP+0x30`. The lookup category argument `0x20` is distinct from the parser's low-nibble branch selector 6.

### 2.3 Lookup semantics

At `6606DA5B`, the routine:

1. Uses the context's collection at `ECX+0xC4), with a cleanup/guard object initialized from `ECX+0xDC).
2. Calls `6600C152` to obtain the first candidate and iterates via `6600C1B1`.
3. Compares four DWORDs at candidate offsets `+0x84,+0x88,+0x8C,+0x90` with the four DWORDs at the supplied 16-byte key.
4. Dereferences the candidate's first field and compares the byte at `[record+0x37]` with the second argument (here `0x20`).
5. Returns the matching candidate pointer or null.

This is a structural GUID-plus-category lookup. It is not proof that the GUID is the embedded Sorteio DataEnvironment CLSID or that the returned candidate is the live application DataEnvironment.

### 2.4 Registration semantics

At `66008A7E`, the context's table at `ECX+0xC4` is searched through `66008A3F`. If the passed pointer is not already present, the routine creates/updates the associated record through `66008AF9` and appends it through `6600899A`. The list helper at `6600899A` uses the collection's lock/guard at `+0x18` and its backing storage at `+0x04`.

Thus, for parser case 6, the lookup result saved at child `+0x74` is then inserted into the same context's collection. This closes the local static dataflow from lookup result to context registration.

## 3. Cross-reference controls

Raw rel32-call scan of the bundled runtime found:

- `6606DF98 -> 66050C2A`: parser object constructor call.
- `6606E060 -> 6606DA5B`: type-6 branch lookup.
- `6606E088 -> 66008A7E`: registration of the lookup result.
- `6605B60F` and `6605B620 -> 6606DA5B`: separate GUID/category lookup caller.
- `6607805E -> 6606DA5B`: another lookup caller.
- `660080EA` and `6601F89B -> 66008A7E`: other registration callers.

The caller `6605B589` converts a textual key into a 16-byte local value before its two lookup attempts (categories `0x20` and `0x13`). It is a separate path and is not merged with the parser case-6 path.

## 4. What this proves and what remains open

**Proven statically in the bundled runtime:**

- The type-6 branch uses the context pointer at wrapper `+0x10`.
- It supplies a 16-byte key at parser-frame `+0x30` and category `0x20` to the lookup routine.
- The returned record pointer is stored at child `+0x74` and then registered in the same context collection.
- The local path is closed across `6606E054`, `6606DA5B`, and `66008A7E`.

**Not proven:**

- The origin and identity of the context pointer `[EBX+0x10]`.
- The origin of the key at `[EBP+0x30]` as the exact GUID at Sorteio descriptor `0040D8FC`.
- Whether the candidate record represents the external MSDERUN `_HDataEnvironment`, another internal wrapper, or a different COM identity.
- Whether the path is reached by the original Sorteio process with the expected object instance.
- The effective runtime class/registry alias, callback identity, or a new DSX command callsite.

No objectives 6/7 or DSX command were promoted by this audit. The 23-command pending metric remains unchanged.

## 5. Follow-up

Next bounded proof should start at the caller/initializer that supplies the wrapper to `6606DF91`, trace the actual write and provenance of wrapper `+0x10`, then trace the four DWORDs at parser-frame `+0x30` back to the original resource bytes. Keep bundled-runtime addresses separate from the system MSVBVM60 image. Only promote a receiver after the original process/object identity is established.


## 6. Additional provenance closure: context pointer `[EBX+0x10]`

A follow-up readback traced the context field one level farther upstream:

- The factory at `6606DAF0` dispatches on its second argument. The selector-7 arm at `6606DB21` allocates a `0x34`-byte wrapper and calls `6606DD7E` with the factory's first argument.
- `6606DD7E` forwards that first argument to `6606DF64`.
- `6606DF64` executes `mov [ESI+0x10], EAX`, where EAX is the forwarded constructor argument. Therefore wrapper `+0x10` is not an arbitrary uninitialized field: it is the first argument supplied to the selector-7 factory.
- The selector-7 wrapper installs vtable `0x66029B40`; the pointer cell at `0x66029B40+0x30` is `0x6606DF91`. The object field `+0x24=7` is set by the factory after construction.
- The method `6606DF91` separately dispatches its input record using `([EBP+0x28] & 0x0F)`; index 6 selects `6606E054`. Thus **factory object selector 7** and **method record selector 6** are different values and must not be conflated.
- In the caller at `6601F8E6–6601F8EC`, the arguments are pushed in reverse order: the factory receives the caller's `[EBP+0x0C]` as its first argument (the value ultimately copied into wrapper `+0x10`) and `[EBP+0x08]` as its second argument (the selector).

This closes the local field provenance from the selector-7 factory argument into the context used by the type-6 lookup/registration path. It still does **not** identify the caller's `[EBP+0x0C]` as the original Sorteio DataEnvironment instance or prove that the original application reaches this branch. The next trace point is the caller-side definition and origin of that argument before `6601F8E6`.
