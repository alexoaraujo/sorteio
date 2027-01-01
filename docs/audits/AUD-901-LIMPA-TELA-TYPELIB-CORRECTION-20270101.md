# AUD-901 - TypeLib slot correction and LimpaTela expansion

Date: 2027-01-01
Primary target: `frmSorteioRandomico.Proc_15_21_4BCDF0` (`004BCDF0`).
Binary: `Sorteio.exe`, PE32/i386, ImageBase `0x00400000`, SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.

## 1. Correct `_Label` interface mapping

The initial AUD-900 revision accepted method labels from a secondary slot table that was misaligned with the actual interface order. The authoritative source is the `VB6.OLB` TypeLib definition for `_Label`, IID `33AD4ED9-6699-11CF-B70C-00AA0060D393`. Counting inherited `IUnknown`/`IDispatch` slots, reserved methods, and the declared IDL order gives:

| Slot | `_Label` member |
|---:|---|
| `+0x50` | `get_Caption` |
| `+0x54` | `put_Caption` |
| `+0x6C` | `put_ForeColor` |
| `+0x7C` | `put_Top` |
| `+0x8C` | `put_Height` |
| `+0xEC` | `put_Alignment` |

The five LimpaTela calls are:

| VA | Control | Slot | Correct member | Raw value |
|---|---|---:|---|---|
| `004BD4EB` | `lblRodada` | `+0x6C` | `put_ForeColor` | `0` |
| `004BD570` | `lblRodada` | `+0x7C` | `put_Top` | `0x42F00000` (Single 120.0) |
| `004BD5F5` | `lblRodada` | `+0x8C` | `put_Height` | `0x437F0000` (Single 255.0) |
| `004BD702` | `lblAviso` | `+0x6C` | `put_ForeColor` | `0` |
| `004BD784` | `lblAviso` | `+0xEC` | `put_Alignment` | `2` |

The secondary table also misnamed seven calls of the same IID: `004B6ADC`, `004B6BE6` (+6C), `004BBD32`, `004BBE47` (+7C), `004BBDB7`, `004BBECC` (+8C), and `004B6C68` (+EC). The companion CSV records all 12 callsites. External reference snapshots under `D:\Ghidra_Loto` were not overwritten; this correction is recorded in the tracked repository documentation.

## 2. `_Image.Picture` on `imgBolaSorteada`

ControlInfo candidate slot `+0x328` identifies `imgBolaSorteada` (ID 12, `VB.Image`). Callsite `004BCF18` invokes `call [eax+0x5C]` on the object obtained from that slot. PE bytes at VA `00421038` contain IID `33AD4F91-6699-11CF-B70C-00AA0060D393`, the `VB6._Image` interface. In the `_Image` TypeLib order, `+0x5C` is `putref_Picture`.

Before the call, VA `00421028` points to IID `7BF80981-BF32-101A-8BBB-00AA00300CAB` (`IPictureDisp`). The code passes zero to `__vbaCastObj`, obtains a typed null reference, and supplies it to the setter. The operation is therefore `Picture = Nothing`, not a BSTR. The disassembly listing's string-like annotation at `00421028` is a false positive; the 16 bytes are a GUID.

## 3. Four indexed `lblBolasRecentes` elements

ControlInfo candidate slot `+0x330` identifies `lblBolasRecentes` (ID 14, `VB.Label`). Four sequences retrieve an item through slot `+0x40`, passing indices 1, 2, 3, and 4 (callsites `004BCFA8`, `004BD096`, `004BD184`, `004BD272`). Each returned object is stored locally and receives `_Label.put_Caption` at slot `+0x54` with empty BSTR `00418F58` (length zero; calls `004BD006`, `004BD0F4`, `004BD1E2`, `004BD2D0`). Thus, in addition to the 15 direct Caption setters from AUD-899, four array items are cleared: 19 empty Caption setters total.

IID pointer `00418AE4`, passed to `__vbaHresultCheckObj` for slot `+0x40`, contains 16 zero bytes in the PE. The operation strongly fits `Item(index)` on the controls collection, but the null IID does not identify that collection interface. The returned objects are subsequently treated as `_Label`; individual designer names beyond their membership in `lblBolasRecentes` were not recovered.

## 4. Actual scope of other controls

The native body references candidate getters `+0x328` (`imgBolaSorteada`), `+0x330` (`lblBolasRecentes`), `+0x39C` (late-bound return strongly correlated with `Bilhete`, but pointer identity not proven), and `+0x3D0` (`Painel`). There are no calls to `+0x398` (`pnlTela`), `+0x3A0` (`cboProgramacao`), or `+0x3AC` (`chkEnviarEmail`) in the LimpaTela native interval. Those controls exist in the form ControlInfo inventory but are not operations of this procedure.

For `Painel`, the late-bound calls recorded in AUD-899 remain: three color setters and `ZeraPainel`. The object returned by `+0x39C` remains subject to AUD-896/AUD-898: strong structural correlation with `Bilhete`, without data-flow proof of the returned pointer identity.

## 5. Recovery status

The analysis now confirms 19 empty Caption assignments, five additional `_Label` setters, one `Picture = Nothing` setter, three color setters and one `ZeraPainel` call, plus a candidate late-bound `Bilhete.Inicializa`. This is a substantial static slice, not a complete translation of `LimpaTela`: the native listing contains 1,236 instruction lines and remains only partially interpreted. No original VB6 source was created or changed; pseudocode mocks remain isolated.

## Sources and method

- `VB6.OLB` IDL: `_Label` (IID `33AD4ED9-6699-11CF-B70C-00AA0060D393`) and `_Image` (IID `33AD4F91-6699-11CF-B70C-00AA0060D393`), public TypeLib: https://gist.github.com/wqweto/2ed92644768663e3e218333747d4ae1a.
- PE `Sorteio.exe`: calls at `004BD4EB`, `004BD570`, `004BD5F5`, `004BD702`, `004BD784`, `004BCF18`; GUID data at `00421028`, `00421038`, `00418AE4`; empty BSTR at `00418F58`.
- `D:\Ghidra_Loto\Nova pasta\frmSorteioRandomico.frm`, full listing for `Proc_15_21_4BCDF0`.
- `AUD-898-OBJECTINFO-CONTROL-GETTER-SLOT-CORRELATION-20270101.md`, `AUD-899-LIMPA-TELA-CONTROL-SLOT-MAPPING-20270101.md`, `AUD-896-RECEIVER-CORRECTION-BILHETE-20270101.md`.


## 2A. Source picture array used by SortearBola

The global object at `004DC16C` is instantiated in `frmSorteioRandomico.Form_Load` by `__vbaNew2` at `004B7299`, using ObjectInfo descriptor `0040CF40`. The MethodLinks inventory identifies ObjectInfo `0040CF40` as form `frmImgBola`. The same global object is reused by `Proc_15_38_4D0750` at `004D09F2`/`004D09F9`.

The external designer `D:\Ghidra_Loto\Nova pasta\frmImgBola.frm` contains one form and 90 `VB.Image imgBola` controls, with unique indices 1..90 and 90 distinct FRX picture offsets. The matching FRX is 211,078 bytes, SHA-256 `DB3F9A6E5128421AD0945A3A71B48ADF2072DA2A871040DCEFB84B6A6ED8B400`. The repository's `reconstruction/gerencial/frmImgBola.frm` also has 90 image controls and uses a byte-identical FRX, but its FRM is SHA-256 `195BF73C11DEC5AD746520BBA2704A15DA85921534766A4C2A5CD0929A440026` (25,992 bytes), different from the `Nova pasta` FRM. Both FRX files are byte-identical. Neither copy was overwritten or merged.

In `SortearBola`, the code obtains a candidate `imgBola` array object from the `frmImgBola` form through slot `+0x2FC`, calls slot `+0x40` with the numeric current-ball value, casts the returned object to `IPictureDisp`, and assigns it to `imgBolaSorteada.Picture` through `_Image.putref_Picture` (`+0x5C`). The collection/item IID pointer `00418AE4` is a null GUID, so the exact interface/member name for `+0x40` remains unresolved; the designer array, 1..90 indices, call argument, cast, and destination setter jointly identify the picture-selection path with high structural confidence.
