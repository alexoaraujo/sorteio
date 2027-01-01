# AUD-939 - Expanded TypeLib exclusion test for form-accessor selector 0x8001000D

Date: 2027-01-01
Base HEAD: `a78ef05fcd50162a9a784b4d6ad5d1d935352648`

## Objective

Extend AUD-912 beyond its initial TypeLib subset by scanning the ActiveX control binaries shipped in `Sorteio/` that cover the six designer control families observed with selector `0x8001000D`. The analysis is bytes-only: the parser did not load, register, instantiate, or execute any COM component.

## Result

The parser successfully extracted **9 MSFT TypeLibs**, containing **421 TypeInfos, 1,778 function records and 2,127 variable records**. A direct search of every extracted member DISPID found **zero exact matches** for `0x8001000D` (unsigned `2147549197`, signed `-2147418099`). This extends the negative TypeLib evidence for the selector.

| Binary | TypeInfos | SHA-256 |
|---|---:|---|
| `ctrlCartela15.ocx` | 3 | `f6e8dc45b880101344aa4453bf03a7c8373ca3d73eafd17914efc7f730ff1fdd` |
| `ctrlPainel.ocx` | 3 | `44cd65083ab9f51e94c3445163dc9477369128655a9666c40d7c556043109a1b` |
| `ssa3d30.ocx` | 58 | `455461ca3f246c07f8b7f8c1e56719e7b21f5ff0d30710d857f1e2da7e733845` |
| `ssdw3bo.ocx` | 92 | `252848027d55415f24bacd84954f920dcfc4423d229824a9777af460afb4aade` |
| `SSLstBar.ocx` | 41 | `d589fcd290fe4704cc238f693857415a84a36c4ac97b8346f5b8986162f6083d` |
| `tidate6.ocx` | 50 | `916d58eb77db1b587431fb49f92b97311ddf8b73a3ccd3ea7ae91ea002ce7ecd` |
| `tinumb6.ocx` | 40 | `1ffff220dc8924e2c79de70cda16fed222ed9bdfc4318707c13e50172960e69d` |
| `titime6.ocx` | 41 | `fc028bab1beb7ec67146b54fafb8ebec3d23c4df8fd5f858e9ec3ae5d8ffdf5e` |
| `todg6.ocx` | 93 | `0e98d7aa3e01e3a8fe4958a656d49b0e267417510972f690e898aab192909cf9` |

## Specific cross-checks

- `Sheridan3D.ISSBase.Enabled` is DISPID `0xFFFFFDFE` (-514), not `0x8001000D`. The inherited `DataWidgets._DSSDBCombo.Enabled` is also `0xFFFFFDFE` (-514). Thus the selector must not be renamed `Enabled` based on these interfaces.
- `DataWidgets._DSSDBCombo.Text` is DISPID `0xFFFFFDFB` (-517), consistent with AUD-906/AUD-907/AUD-936 and distinct from `0x8001000D`.
- The selector is still observed as an argument to the containing form's control accessor before the returned wrapper is passed to `__vbaLateIdSt`. This audit does not reinterpret it as the late-bound member ID.

## GTDate32 SLTG follow-up - decoded by CI (run 53202241212)

The local MSFT-only parser records `gtdate32.ocx` as unsupported because its embedded TypeLib is SLTG. The GitHub Actions workflow already installs `winedump-stable` and statically decodes this resource. A fresh successful run on commit `e893d0277603dcc4dd1733bed03789b312b95f52` (run **53202241212**, artifact `18425783060`, SHA-256 `debcd9de4ac67d77684638cef83ed2691b98e9c38f88a017b0e7fcf598e12b18`) produced:

- source OCX: `gtdate32.ocx`, 183,264 bytes, SHA-256 `0fed8a9377507bfc429fe0d2f781df3293f16d5097fb3d1b33306522b3439560`;
- extracted SLTG resource: 30,822 bytes, SHA-256 `d1c97b259cfa34c243716773df462b2dfc79865112a2717f580bb52a073848b4`;
- `winedump-stable` exit code 0; **39 TypeInfos**; no vtblpos records; stderr empty;
- 89 textual `memid` records in the dump, none equal to `0x8001000D`; the set of decoded memid values is `0x40000000` through `0x40000010`;
- a raw payload search for little-endian DWORD bytes `0D 00 01 80` returned zero occurrences.

The SLTG resource is therefore no longer an undecoded gap for this selector check. The result now covers the nine MSFT TypeLibs above plus the GTDate32 SLTG resource through the independent static Wine decoder. The raw resource and full decoder output are preserved in the Actions artifact; they were not added to or substituted into the repository's tracked binaries.

## Conclusion

AUD-939 strengthens AUD-912: no exact `0x8001000D` member ID was found in the nine parsed MSFT TypeLibs or in the decoded GTDate32 SLTG resource. Its internal form-accessor protocol meaning remains unresolved. Do not map it to `Enabled`, `Visible`, or any other property without evidence from the accessor implementation.

## Reproducibility

Command: `python tools/vb6_typelib_inventory.py --binary ctrlCartela15=Sorteio/ctrlCartela15.ocx --binary ctrlPainel=Sorteio/ctrlPainel.ocx --binary GTDate32=Sorteio/gtdate32.ocx --binary Sheridan3D=Sorteio/ssa3d30.ocx --binary DataWidgets=Sorteio/ssdw3bo.ocx --binary SSListBar=Sorteio/SSLstBar.ocx --binary TDBDate=Sorteio/tidate6.ocx --binary TDBNumber=Sorteio/tinumb6.ocx --binary TDBTime=Sorteio/titime6.ocx --binary TrueDBGrid=Sorteio/todg6.ocx --out build/typelib-selector-8001000d`.

Inventory JSON SHA-256: `4bdcc8765315d3a8574fcc0fe666b0c1570ee32bc0efb46df0c0b353dac5cca3`. Member CSV SHA-256: `0f8199642cd739ca851bbe3cd1d398d830003062cb4798c1b8da79d83fc8cb5d`. No binary or VB6 source was modified.


## CI confirmation (run 53202241212)

The `VB6 TypeLib parser validation` workflow completed with conclusion `success`; its 106 reported steps completed with no failed step. The `Decode SLTG and cross-check parsed MSFT TypeLib resources with winedump (static)` step completed successfully and decoded `gtdate32.ocx.sltg` as 39 TypeInfos. This closes the specific SLTG parsing gap noted in the first version of this audit.
