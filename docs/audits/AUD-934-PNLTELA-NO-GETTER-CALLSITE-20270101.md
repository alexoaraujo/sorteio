# AUD-934 - pnlTela: ControlInfo entry without getter callsite

Date: 2027-01-01
Source: complete external candidate listing `D:\Ghidra_Loto\Nova pasta\frmSorteioRandomico.frm`.

`pnlTela` is present in ControlInfo as ID 40, designer type `Threed.SSPanel`. The candidate form-accessor slot derived from the AUD-898 formula is `0x2F8 + 4*40 = 0x398`.

A whole-file search of the recovered `frmSorteioRandomico.frm` listing finds **zero** occurrences of `00000398h`. Therefore:

- `pnlTela` remains a ControlInfo/designer inventory entry only in this form listing.
- No member semantics can be assigned from a native getter callsite.
- This does not prove runtime non-use through designer binding, event plumbing, another form/helper, or code absent from this listing.
- Do not invent `pnlTela` calls in reconstructed source.

Important correction: `cboProgramacao` is not in this no-getter category; its derived slot `+0x3A0` occurs 17 times and is mapped separately in AUD-935.

## Sources

- `Nova pasta/frmSorteioRandomico.frm`, whole-file literal search for `00000398h` (zero occurrences).
- AUD-898, AUD-899, AUD-935.
