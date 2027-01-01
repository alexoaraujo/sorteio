# AUD-903 - SortearBola image, recent-ball, panel, and Cartela flow

Date: 2027-01-01
Native procedure: `frmSorteioRandomico.Proc_15_38_4D0750` (VA `004D0750`).
Binary: `Sorteio.exe`, SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.

## 1. Counter and current ball

At `004D07B4`, the procedure obtains the candidate `tmrSorteio` control through form getter slot `+0x30C`, then calls its `+0x5C` setter with `0` (`Enabled=False`). It increments the WORD at `Me+0x9C` and checks the updated value against `0x5B` (91); values at or above 91 enter the VB bounds-error path. The expected valid draw positions are therefore 1..90, consistent with the shuffled 1..90 BSTR array in `Me+0x90` documented by the existing Fisher-Yates audit.

The selected array element is passed to `004ADD10` (`StrZero`) with width 2. The helper's recovered shape is `Format(Valor, String$(Largura, "0"))`; the result is copied to `Me+0xA0` (`NBolaAtual`). This is a zero-padded two-character ball string such as `01`..`90`. The current string is converted back to a numeric value where an integer index/argument is required.

The candidate control at form getter slot `+0x324` is `lblOrdemBola` (ControlInfo ID 11). Its Caption is set to `CStr(Me+0x9C) & "ª bola sorteada"`; this is the draw ordinal, not the ball number.

## 2. Picture source: frmImgBola.imgBola(1..90)

`frmSorteioRandomico.Form_Load` lazily constructs global object `004DC16C` with `__vbaNew2` at `004B7299`, passing ObjectInfo descriptor `0040CF40`. The MethodLinks inventory identifies that ObjectInfo as form `frmImgBola`. `SortearBola` reuses the same global at `004D09F2`/`004D09F9`.

The `frmImgBola` designer at `D:\Ghidra_Loto\Nova pasta\frmImgBola.frm` contains one form and 90 `VB.Image imgBola` controls. Their indices are unique and cover 1..90; there are 90 distinct `frmImgBola.frx` picture offsets. The FRX is 211,078 bytes with SHA-256 `DB3F9A6E5128421AD0945A3A71B48ADF2072DA2A871040DCEFB84B6A6ED8B400`.

At `004D0A2D`, `SortearBola` calls candidate getter slot `+0x2FC` on the `frmImgBola` object, then calls slot `+0x40` with the numeric current-ball value. The returned object is cast to `IPictureDisp` (IID `7BF80981-BF32-101A-8BBB-00AA00300CAB`) and supplied to `imgBolaSorteada` (form getter candidate `+0x328`, ControlInfo ID 12) through `_Image.putref_Picture` at `+0x5C` (`004D0AD3`). Thus the selected number indexes the 90-picture `imgBola` array and its picture is copied to the main display image.

The `+0x40` collection/item IID pointer `00418AE4` contains a null GUID. The exact interface/member name is unresolved; the form identity, designer array, 1..90 indices, numeric argument, IPictureDisp cast, and destination `_Image` setter provide the structural correlation. The `frmImgBola.frm` copy under `reconstruction/gerencial` also has 90 image entries and a byte-identical FRX, but its FRM SHA-256 is `195BF73C11DEC5AD746520BBA2704A15DA85921534766A4C2A5CD0929A440026` (25,992 bytes), different from the `Nova pasta` FRM SHA-256 `3F5E724746F554E628197CA56C076CDCCB1E4A37D237E96487423AB3A7DEB7AF` (33,510 bytes). Both FRX files are byte-identical. Neither FRM/FRX copy was changed or merged.

## 3. Panel and recent-ball display

The candidate `Painel` getter is `+0x3D0` (ControlInfo ID 54). At `004D0BEB`, the procedure late-binds DISPID `0x60030005`, which the `ctrlPainel.ocx` TypeLib identifies as `Bola(p_NumBola: ByRef I2, p_Fl_Sorteada: ByRef BOOL)`. The first argument is the 16-bit result of `__vbaI2Str` applied to `Me+0xA0`; the second is `True` (`VT_BOOL=-1`). The exact `_ctrlPainel` IID and signature are recorded in AUD-910. This is independent TypeLib confirmation of the panel call.

The candidate `lblBolasRecentes` getter is `+0x330` (ControlInfo ID 14). The branch at `004D0C07` checks the draw counter against 4:

- For positions 1..4, it obtains `lblBolasRecentes(counter)` via slot `+0x40` and sets that item's Caption to `NBolaAtual` via `_Label.put_Caption` (`+0x54`).
- After position 4, it shifts the four displayed captions toward the oldest end (item 1 receives item 2; item 2 receives item 3; item 3 receives item 4) and writes the current ball into item 4.

The indexed item interface pointer remains unnamed because the error-check IID pointer is null, but the same control array and Caption semantics are corroborated by AUD-901. This yields a rolling four-ball recent display.

## 4. ADO result, Bilhete population, and status UI

The call at `004D13CF` invokes binder `0049EF10`, already reconstructed as the `sp_SORTEIO` ADO binder in AUD-365/AUD-366 and `FLUXO_X86_SORTearTodasBolas_SP_SORTEIO.md`. Its output `Cartela` is local `var_24`.

Immediately after the binder, `004D13E8` calls the form receiver `arg_8` at vtable slot `+0x7B4`, passing the address of `var_24`. MethodLinks/AUD-726 and AUD-893 map this slot to target VA `004D38A0` (`Proc_15_41_4D38A0`); the MethodLinks manifest alias is `MostraBilheteMaisAvancado`, but its name-match status is divergent, so the native procedure symbol remains authoritative.

The target procedure receives the Cartela BSTR as `arg_C`, trims/tests it, derives an intermediate BSTR, extracts 15 two-character elements in a loop, normalizes them through `StrZero`, and constructs a BSTR array. It also derives an I2 and a BSTR argument from the input. At `004D3C87`, it late-binds DISPID `0x6003000D` on the object returned by candidate getter `+0x39C`. The `ctrlCartela15.ocx` TypeLib identifies this DISPID as `_ctrlCartela15.NumerosCartela`, with parameters `ByRef SAFEARRAY(BSTR)`, `I2`, and optional `ByRef BSTR`. The signature and data shape match the call. ControlInfo candidate slot `+0x39C` identifies `Bilhete` (ID 41, `Cartela15.ctrlCartela15`); AUD-896/AUD-898/AUD-897 already established strong structural correlation, and this call adds direct TypeLib/member corroboration. Runtime pointer identity is still not proven.

Important distinction: `+0x7B4` is a form-method dispatch whose target is `Proc_15_41_4D38A0`; it is not the unrelated `_ctrlCartela15.CorTitulo` member that happens to have the same numeric TypeLib offset. The receiver at `004D13E8` is the form `arg_8`, not the Cartela15 object.

After `rtcDoEvents` (`004D13F5`), helper `00486EA0` (`DescJogada`) converts the ADO output `Cd_Jogada` to a status string and the result is assigned to candidate `lblStatus` (`+0x334`, ControlInfo ID 15). The same Label object receives `VB6._Label.Refresh` at slot `+0x1C8` (`004D14CF`). Control `lblQtArmado` at getter candidate `+0x310` (ControlInfo ID 6) receives a Caption assembled from `Qt_JogadoresParaBater` and uppercased `DescJogada` text. The control name `lblQtArmado` is resolved by the full ControlInfo inventory. The object is treated as `VB6._Label` (IID pointer `00419F6C`) and receives `VB6._Label.Refresh` at `+0x1C8` (`004D16EE`); only the exact Caption concatenation order remains unasserted.

Finally, the returned `FimRodada` flag controls the branch at `004D174B`: when nonzero, form slot `+0x7B0` dispatches to `Proc_15_40_4D1D50` (MethodLinks alias candidate `FinalizarRodada`); when zero, `tmrSorteio` is re-enabled through getter `+0x30C` and Timer setter `+0x5C` with `-1`.

## 5. Evidence and limits

- Direct native evidence: counter increment, 91 bounds gate, StrZero call, label Caption setter, global form construction, image-array index, IPictureDisp cast, `_Image.putref_Picture`, Painel DISPID call, four-item recent-ball branch, ADO call, Cartela output handoff, `rtcDoEvents`, DescJogada helper, and FimRodada branch.
- TypeLib evidence: `ctrlPainel.Bola` (`0x60030005`) and `ctrlCartela15.NumerosCartela` (`0x6003000D`); `_Image.putref_Picture` at +0x5C.
- MethodLink evidence: form slot +0x7B4 targets `Proc_15_41_4D38A0`; the alias `MostraBilheteMaisAvancado` remains a candidate, not an original name certification.
- Getter slots are ControlInfo-derived candidates. `+0x39C` strongly correlates with `Bilhete` but no runtime pointer proof exists. `+0x40` on the `imgBola`/`lblBolasRecentes` arrays has a null IID and remains unnamed.
- This is a static flow reconstruction, not a full source recovery or dynamic equivalence test. No original VB6 source, FRM, or FRX was created, modified, or merged.

## Sources

- `D:\Ghidra_Loto\Nova pasta\frmSorteioRandomico.frm`, `Proc_15_38_4D0750` (VAs `004D0750`..`004D19F6`) and `Proc_15_41_4D38A0` (`004D38A0`..`004D3F64`).
- `D:\Ghidra_Loto\Nova pasta\frmImgBola.frm` / `.frx`; `reconstruction/gerencial/frmImgBola.frm` / `.frx` (read-only comparison).
- `AUD-726-FORM-METHODLINKS-VA-122.csv`, `AUD-893-ME-METHODLINK-RECONCILIATION-20270101.csv`, `AUD-896`, `AUD-897`, `AUD-898`, `AUD-901`, `AUD-902`.
- `VB6.OLB` TypeLib `_Label` IID `33AD4ED9-6699-11CF-B70C-00AA0060D393` (including `Refresh` order): https://gist.github.com/wqweto/2ed92644768663e3e218333747d4ae1a.
- `ctrlPainel.typelib.md`, `ctrlCartela15.typelib.md`, `FLUXO_X86_SORTearTodasBolas_SP_SORTEIO.md`, `REVISAO_ROTINAS_BINGO.md`, and `PROCEDIMENTOS_RECONSTRUCAO.md` (`StrZero`).


## 6. `_Label.Refresh` slot resolution

The two calls at `004D14CF` and `004D16EE` use slot `+0x1C8` on Label objects and are resolved as `VB6._Label.Refresh` by the official `VB6.OLB` member order. The TypeLib declares `OLEDrag` immediately before `Refresh`, followed by `ZOrder` and `Move`; counting the inherited and preceding `_Label` members places `Refresh` at `+0x1C8`. The TypeLib helpstring describes a complete repaint. The call on `lblQtArmado` (`+0x310`, ControlInfo ID 6) is therefore not an unknown method; the remaining limitation is the exact Caption concatenation order.


### Panel TypeLib crosswalk (AUD-910)

The `ctrlPainel.ocx` TypeLib confirms `Bola` (`0x60030005`) and `ZeraPainel` (`0x60030006`) on `_ctrlPainel` IID `2490DFF7-10CB-4411-8094-7A394BAE4669`; the three color setters in `LimpaTela` are `CorSorteada`, `CorUltimaSorteada` and `CorNaoSorteada`. These DISPIDs belong to `Painel.ctrlPainel`, not `Cartela15.ctrlCartela15`; see AUD-910 for the full crosswalk and the numeric-offset warning.


### Server-side candidate cross-check (AUD-931)

The client binder/output flow is unchanged. A candidate T-SQL implementation of `sp_SORTEIO` and `sp_SORTEIO_Ganhadores` was found on branch `decompiler`; its procedure names and parameter signatures strongly match the `dbBingo_Origem_2004` catalog, but the source database identity differs (`dbBingo` vs `dbBingo_Origem_2004`) and the origin catalog payload marks the bodies truncated. Candidate semantics for `FimRodada` are documented in AUD-931 and are not counted as authoritative original body recovery.
