# AUD-910 - ctrlPainel TypeLib crosswalk for LimpaTela and SortearBola

Date: 2027-01-01
Tracked OCX: `Sorteio/ctrlPainel.ocx`
Consumers: `frmSorteioRandomico.Proc_15_21_4BCDF0` (`LimpaTela`) and `Proc_15_38_4D0750` (`SortearBola`).

## 1. Binary and TypeLib identity

The tracked `ctrlPainel.ocx` is 61,440 bytes, SHA-256 `44CD65083AB9F51E94C3445163DC9477369128655A9666C40D7C556043109A1B`, Git blob `c4171d9e50eb3aa4cfe016d1a478ea44be3b24a4`. Static parsing with `tools/vb6_typelib_inventory.py` reports 3 TypeInfos, 5 functions and 0 variables.

- LIBID: `50867B00-BB69-11D0-A8FF-00A0C9110059`.
- `_ctrlPainel` IID: `2490DFF7-10CB-4411-8094-7A394BAE4669`.
- `ctrlPainel` coclass CLSID: `759428A0-DF83-42C4-97B1-506EE538E17A`.
- `__ctrlPainel` event IID: `0D8B5359-0764-4E9E-BA58-FA867D4E3CD4`.

The LIBID is also present in the `ctrlCartela15.ocx` TypeLib, but the interfaces and coclasses are distinct: `_ctrlPainel` IID `2490DFF7...` / CLSID `759428A0...` versus `_ctrlCartela15` IID `0D7A3EF8...` / CLSID `A727D19C...`. A shared LIBID is not proof that these are the same control or interface.

## 2. `_ctrlPainel` TypeLib members

| Member | DISPID | Invoke kind | TypeLib signature | Vtable offset |
|---|---:|---|---|---:|
| `CorSorteada` | `0x68030002` | PROPERTYPUT | one `ByRef VARIANT` | `+0x7A4` |
| `CorUltimaSorteada` | `0x68030001` | PROPERTYPUT | one `ByRef VARIANT` | `+0x7A8` |
| `CorNaoSorteada` | `0x68030000` | PROPERTYPUT | one `ByRef VARIANT` | `+0x7AC` |
| `Bola` | `0x60030005` | FUNC | `p_NumBola: ByRef I2`; `p_Fl_Sorteada: ByRef BOOL` | `+0x7B0` |
| `ZeraPainel` | `0x60030006` | FUNC | no parameters | `+0x7B4` |

These are `FUNCDESC` entries from the embedded TypeLib. The three color properties each have one `ByRef VARIANT` parameter; the `Bola` function has two ByRef parameters with the types above.

## 3. `LimpaTela` receiver and color reset

`LimpaTela` obtains the `Painel` control through form getter candidate `+0x3D0` at `004BDD51`. ControlInfo maps ID 54 to designer type `Painel.ctrlPainel`; the returned object is held in local `var_C8` for the following late-bound calls.

| Call VA | DISPID | Confirmed member | Raw Variant payload |
|---|---:|---|---|
| `004BDDA9` | `0x68030002` | `CorSorteada` | `VT_I4` (`0x00000003`), value `0x00FFFFFF` |
| `004BDDF3` | `0x68030001` | `CorUltimaSorteada` | `VT_I4` (`0x00000003`), value `0x00FFFFFF` |
| `004BDE3D` | `0x68030000` | `CorNaoSorteada` | `VT_I4` (`0x00000003`), value `0x00C0C0C0` |
| `004BDE58` | `0x60030006` | `ZeraPainel` | no arguments |

This resolves the generic ?three color setters and ZeraPainel? note in AUD-899. The color values are recorded raw; this audit does not assign UI palette names or infer a color meaning beyond the member names.

## 4. `SortearBola` receiver and `Bola` call

`SortearBola` obtains the same `Painel` control through getter candidate `+0x3D0` at `004D0BD9`, then calls `__vbaLateIdCall` at `004D0BEB` with DISPID `0x60030005` (`Bola`) and argument count 2.

The TypeLib parameters are `p_NumBola: ByRef I2` and `p_Fl_Sorteada: ByRef BOOL`. The call preparation constructs:

- a 16-bit argument from the form's `Me+0xA0` current-ball field through runtime conversion helper `__vbaI2Str`;
- a Boolean Variant with raw value `0xFFFFFFFF` (`VT_BOOL=True`).

The two Variant arguments are passed to the `Bola` method. This adds exact TypeLib parameter typing to the existing AUD-903 reconstruction. The current-ball field's broader storage semantics remain those documented in AUD-903.

## 5. Numeric offset collision warning

The numeric vtable offset `+0x7A4` is reused by unrelated interfaces:

- form MethodLinks `+0x7A4` -> native target `004CFD50` (`Proc_15_37_4CFD50`, ADO StatusRodada validator; AUD-908/AUD-909);
- `_ctrlCartela15.Inicializa` vtable `+0x7A4` (DISPID `0x60030009`);
- `_ctrlPainel.CorSorteada` vtable `+0x7A4` (DISPID `0x68030002`).

The receiver type/IID and dispatch ID are essential. Do not infer the interface from the numeric offset alone. Likewise, the `0x60030005` and `0x60030006` callsites at `004D0BEB` and `004BDE58` are `Painel.Bola` and `Painel.ZeraPainel`, not `_ctrlCartela15` methods.

## 6. Legacy text artifact discrepancy

The tracked `Sorteio/ctrlPainel.txt` points to an older `I:\hd antigo\...\ctrlPainel.ocx` path and prints two formal names for the color setters (for example `CorSorteada(pCor,pCor)`). The current tracked OCX TypeLib declares one `ByRef VARIANT` parameter for each color setter, and the PE callsites pass one Variant. Use the TypeLib and native callsites for the current tracked binary; do not infer two parameters from the legacy text file.

## Limits

- Control receiver identity is supported by ControlInfo ID 54, designer type and the `+0x3D0` getter pattern; the getter slot is still a candidate derived from the ControlInfo formula, not a runtime pointer capture.
- No OCX activation, COM registration, or application execution was performed.
- No original VB6 source or binary was modified.

## Sources

- `Sorteio/ctrlPainel.ocx`, `tools/vb6_typelib_inventory.py`, `Sorteio/ctrlPainel.txt` (legacy reference only).
- `Nova pasta/frmSorteioRandomico.frm`, VAs `004BDD51`, `004BDDA9`, `004BDDF3`, `004BDE3D`, `004BDE58`, `004D0BD9`, `004D0BEB`.
- AUD-899, AUD-903, AUD-896, AUD-908, AUD-909.


### Member-selector call protocol

Call protocol note: each TypeLib member ID is pushed as a selector to the form accessor (`+0x3D0`) before `__vbaObjSet`; the subsequent late-id helper operates on the returned wrapper. The TypeLib match identifies the member; it does not mean the selector is passed directly to `__vbaLateIdSt`.
