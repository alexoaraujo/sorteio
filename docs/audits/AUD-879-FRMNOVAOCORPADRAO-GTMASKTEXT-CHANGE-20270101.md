# AUD-879 - frmNovaOcorPadrao GTMaskText Change handler boolean branch

Date: 2027-01-01
Branch: reconstruction/vb6-source-parser-20261230
Scope: static control-event and VB6 form-accessor correlation for `frmNovaOcorPadrao`. This audit does not execute the form or ActiveX control.

## Source evidence

File: `reconstruction/gerencial/frmNovaOcorPadrao.frm`.
Procedure label: `txtDescricao_UnknownEvent_13`, entry VA `0063A370`.
The recovered procedure contains the literal event name `txtDescricao_Change` and form name `frmNovaOcorPadrao` passed to helper `007E8800`.

The TypeLib evidence in AUD-872/AUD-876/AUD-878 establishes:
- GTMaskText coclass: CLSID `AE34E623-D33A-11CF-907D-444553540000`.
- Dispatch interface `_DMask`: IID `AE34E621-D33A-11CF-907D-444553540000`.
- Event interface `_DMaskEvents`: IID `AE34E622-D33A-11CF-907D-444553540000`.
- `_DMask.Text`: DISPID `-517`, BSTR.
- `_DMaskEvents.Change`: DISPID `2`, no parameters.

## Recovered control-change flow

At VA `0063A3E2` onward:
1. The form's accessor at `+0x314` is called with selector arguments `0` and DISPID `-517`.
2. The returned object is passed through `__vbaObjSet` and `__vbaLateIdCallLd`; the result is converted to BSTR using `__vbaStrVarMove`.
3. `__vbaLenBstr` checks whether the returned BSTR length is greater than zero.
4. The result is normalized to a VB Boolean (`-1` for true, `0` for false).

Both branches then call the form accessor at `+0x318` with selector `0x8001000D`, wrap its result with `__vbaObjSet`, and pass a Boolean Variant to `__vbaLateIdSt`:
- Non-empty Text branch: Boolean `True` (`VT_BOOL=0x000B`, value `0xFFFF`).
- Empty Text branch: Boolean `False` (`VT_BOOL=0x000B`, value `0x0000`).

After this branch, the routine records the event name `txtDescricao_Change` and form name `frmNovaOcorPadrao` through helper `007E8800`. The helper's return values 3/4/5 enter the standard error-handling paths visible in the disassembly.

## What is established

- The event routine reads the GTMaskText `Text` property, not an arbitrary property inferred from the control's class.
- Its branch condition is exactly whether the BSTR length is positive.
- It sets a Boolean value on an object returned by the form accessor `+0x318`; the true/false direction is established by the disassembly.
- The TypeLib event inventory independently confirms that the literal `txtDescricao_Change` corresponds to `_DMaskEvents.Change`, DISPID 2.

## What remains unresolved

- The target object returned by form accessor `+0x318` for selector `0x8001000D` has not been identified as a named form control.
- The exact property targeted by `__vbaLateIdSt` is not yet decoded. In particular, this evidence is not sufficient to label it `cmdOK.Enabled`.
- The internal meaning of selector `0x8001000D` is not assigned a semantic name. The same selector appears in other reconstructed form disassemblies, suggesting a shared VB6 form-accessor convention, but that does not prove the selected control/property.
- The procedure remains labelled `UnknownEvent_13` in the recovered source listing; the literal event string and TypeLib correlation support the Change mapping but do not reconstruct the original source line structure.

## Safety and preservation

Only the recovered textual disassembly and hash-identified TypeLib inventories were inspected. No OCX, EXE, project, database, or SQL statement was executed. No recovered form or binary was modified.
