# AUD-908 - Disambiguation of form MethodLinks +0x7A4 and Cartela15 COM vtable +0x7A4

Date: 2027-01-01
Scope: `frmSorteioRandomico` MethodLinks inventory, `_ctrlCartela15` TypeLib, and the two late-bound calls previously analyzed in AUD-896/AUD-898.

## 1. The numeric collision

The value `+0x7A4` appears in two unrelated structures:

1. **Form MethodLinks table:** AUD-726 records the `frmSorteioRandomico` candidate MethodLinks entry at slot `+0x7A4` (link VA `00415DA4`, thunk `00417C7E`) as a `native_jmp` to `004CFD50`, native procedure `Proc_15_37_4CFD50`. The alias `VerRodadaJogoValido` is only a candidate (`name_match_status=DIVERGENTE`). The AUD-728 306-row accessor crosswalk contains no row attributed to a form getter/accessor at `+0x7A4`.
2. **`_ctrlCartela15` COM TypeLib:** the TypeLib vtable offset `0x7A4` belongs to `_ctrlCartela15.Inicializa` (DISPID `0x60030009`). The next method, `_ctrlCartela15.NumerosCartela`, has TypeLib vtable offset `0x7AC` and DISPID `0x6003000D`.

The matching numeric offset does not make these the same slot or receiver. The MethodLinks entry is a native procedure link; the TypeLib offsets are members of the COM interface `_ctrlCartela15` (IID `0D7A3EF8-674C-48E1-92BC-B3656FEFDD0E`).

## 2. What the executable actually calls

AUD-896 anchors two calls in `frmSorteioRandomico`:

- `004BDD1D`, inside `Proc_15_21_4BCDF0`: the form instance is used as receiver for the control getter at `+0x39C`; the returned object is assigned with `__vbaObjSet`, then `__vbaLateIdCall` is issued with DISPID `0x60030009` (`Inicializa`).
- `004D3C87`, inside `Proc_15_41_4D38A0`: the same getter pattern at `+0x39C` is followed by `__vbaLateIdCall` with DISPID `0x6003000D` (`NumerosCartela`).

These are late-bound dispatch calls by **DISPID**, not direct calls through the form's MethodLinks slot `+0x7A4`. The TypeLib metadata confirms the member names and signatures. It does not convert the `+0x39C` getter call into a direct COM vtable call.

## 3. Receiver qualification: Bilhete is a strong structural candidate, not runtime proof

AUD-896 corrected the receiver interpretation: the receiver of the `+0x39C` getter call is the containing form instance (`arg_8`), not the Bilhete object itself. The getter's returned object is then used for the late-bound call.

AUD-898 correlates the candidate getter slot `+0x39C` with ControlInfo ID 41, designer type `Cartela15.ctrlCartela15`, control name `Bilhete`, and the two call shapes. This is a strong structural identification of the returned object as the Bilhete control, but the getter slot is computed from ControlInfo and no runtime pointer value or getter implementation has been captured. Preserve that qualification.

## 4. Separate custom IID is not `_ctrlCartela15`

The custom IID `0104BAD2-9AB4-4207-9093-899F473E8B02` (IID pointer `004196DC`) is distinct from `_ctrlCartela15` IID `0D7A3EF8-674C-48E1-92BC-B3656FEFDD0E`.

AUD-894 records two custom-IID calls in `frmSorteioRandomico.Form_Load` at slots `+0x50` and `+0x54`, plus a third call in `Rotinas.Proc_14_13_4ACC40` at `004ADA39`, slot `+0x2B0`, using a local receiver derived from the global `Cartela15` object. The third call's receiver provenance does not make the IID equal to `_ctrlCartela15`; no TypeLib identity equivalence was found. Keep these custom-IID calls separate from the two `_ctrlCartela15` dispatch calls above.

## 5. Conclusions and limits

- Do not label the form MethodLinks slot `+0x7A4` as `_ctrlCartela15.Inicializa`; its target is `004CFD50` (`Proc_15_37_4CFD50`, alias candidate `VerRodadaJogoValido`).
- `_ctrlCartela15.Inicializa` and `_ctrlCartela15.NumerosCartela` are TypeLib-confirmed by DISPIDs `0x60030009` and `0x6003000D`, respectively, and are invoked at `004BDD1D` and `004D3C87` through late-bound dispatch.
- The `+0x39C` getter's returned object is strongly correlated with `Bilhete` (ControlInfo ID 41), but its runtime identity remains unproven.
- The custom IID `0104BAD2...` is not the `_ctrlCartela15` IID; do not merge the callsites.
- No original VB6 source, OCX, or binary was modified; no COM activation or application runtime was used.

## Sources

- AUD-726, AUD-728, AUD-892, AUD-894, AUD-896, AUD-898.
- `ctrlCartela15.ocx` TypeLib inventory and `frmSorteioRandomico.frm` native listing.


### Follow-up: target body confirmed as ADO status validation (AUD-909)

AUD-909 analyzes `Proc_15_37_4CFD50` itself: it queries `Rodadas.StatusRodada` by `ID_Rodada`, stores the status in `Me+0x7C`, returns a Boolean Variant true only for status values 10 or 11, and displays an invalid-round warning otherwise. Its COM calls are ADODB Recordset/Connection calls; it does not invoke `_ctrlCartela15`. This independently confirms that the form MethodLinks target `004CFD50` is unrelated to the `_ctrlCartela15` vtable slot `+0x7A4`.
