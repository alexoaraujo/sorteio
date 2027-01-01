# AUD-911 - ctrlCartela15 TypeLib member and callsite coverage

Date: 2027-01-01
OCX: `Sorteio/ctrlCartela15.ocx`
Interface: `_ctrlCartela15`, IID `0D7A3EF8-674C-48E1-92BC-B3656FEFDD0E`.

## 1. Full TypeLib member inventory versus the executable

The embedded `_ctrlCartela15` TypeLib has 20 `FUNCDESC` entries (four methods plus eight color properties, each with PROPERTYPUT and PROPERTYGET). A literal DISPID scan of all decompiled `*.frm` and `*.bas` files under `D:\Ghidra_Loto\Nova pasta` found seven `push 0x600300xx` / `push 0x680300xx` instructions. Receiver and TypeLib correlation resolves **two direct `_ctrlCartela15` calls**; three other matching color DISPIDs are on the separate `Painel` control; the remaining TypeLib members have no direct literal callsite in the scanned corpus.

| TypeLib member | DISPID | Invoke kind | Vtable offset | Callsite coverage |
|---|---:|---|---:|---|
| `Inicializa` | `0x60030009` | FUNC | `0x07A4` | call 004BDD1D |
| `TrocaCores` | `0x6003000A` | FUNC | `0x07A8` | no direct Cartela15 call found |
| `NumerosCartela` | `0x6003000D` | FUNC | `0x07AC` | call 004D3C87 |
| `Sorteado` | `0x6003000E` | FUNC | `0x07B0` | no direct Cartela15 call found |
| `CorTitulo` | `0x68030007` | PROPERTYPUT | `0x07B4` | no direct Cartela15 call found |
| `CorTitulo` | `0x68030007` | PROPERTYGET | `0x07B8` | no direct Cartela15 call found |
| `CorTitulo_Fundo` | `0x68030006` | PROPERTYPUT | `0x07BC` | no direct Cartela15 call found |
| `CorTitulo_Fundo` | `0x68030006` | PROPERTYGET | `0x07C0` | no direct Cartela15 call found |
| `CorPadrao_Numero` | `0x68030005` | PROPERTYPUT | `0x07C4` | no direct Cartela15 call found |
| `CorPadrao_Numero` | `0x68030005` | PROPERTYGET | `0x07C8` | no direct Cartela15 call found |
| `CorPadrao_Fundo` | `0x68030004` | PROPERTYPUT | `0x07CC` | no direct Cartela15 call found |
| `CorPadrao_Fundo` | `0x68030004` | PROPERTYGET | `0x07D0` | no direct Cartela15 call found |
| `CorSorteado_Numero` | `0x68030003` | PROPERTYPUT | `0x07D4` | no direct Cartela15 call found |
| `CorSorteado_Numero` | `0x68030003` | PROPERTYGET | `0x07D8` | no direct Cartela15 call found |
| `CorSorteado_Fundo` | `0x68030002` | PROPERTYPUT | `0x07DC` | same DISPID on Painel only (004BDDA9) |
| `CorSorteado_Fundo` | `0x68030002` | PROPERTYGET | `0x07E0` | no direct Cartela15 call found |
| `CorArmado_Numero` | `0x68030001` | PROPERTYPUT | `0x07E4` | same DISPID on Painel only (004BDDF3) |
| `CorArmado_Numero` | `0x68030001` | PROPERTYGET | `0x07E8` | no direct Cartela15 call found |
| `CorArmado_Fundo` | `0x68030000` | PROPERTYPUT | `0x07EC` | same DISPID on Painel only (004BDE3D) |
| `CorArmado_Fundo` | `0x68030000` | PROPERTYGET | `0x07F0` | no direct Cartela15 call found |

Coverage counts: **2 direct Cartela15 callsites**, **6 same-DISPID occurrences on a different interface**, and **12 TypeLib member entries without a direct literal callsite**. The per-member signatures and callsite qualifications are in the companion CSV.

## 2. The two direct Cartela15 calls

### `Inicializa` - `004BDD1D`

Inside `Proc_15_21_4BCDF0` (`LimpaTela`), the form getter candidate `+0x39C` returns the object correlated with ControlInfo ID 41 `Bilhete` (`Cartela15.ctrlCartela15`). The following `__vbaLateIdCall` uses DISPID `0x60030009`. The first helper argument is `0`, so this call supplies **zero explicit arguments**. The TypeLib declares six optional `ByRef VARIANT` parameters (`p_CorPadrao_Numero`, `p_CorPadrao_Fundo`, `p_CorSorteado_Numero`, `p_CorSorteado_Fundo`, `p_CorArmado_Numero`, `p_CorArmado_Fundo`); all six are omitted at this callsite. Do not claim that the caller explicitly sets those six colors here.

### `NumerosCartela` - `004D3C87`

Inside `Proc_15_41_4D38A0`, the same getter candidate `+0x39C` is followed by `__vbaLateIdCall` with DISPID `0x6003000D` and explicit argument count `3`. The TypeLib signature is `p_NumerosBilhete: ByRef SAFEARRAY(BSTR)`, `p_Sorteado: I2`, and optional `p_Bilhete: ByRef BSTR`. The native body constructs the 15-element BSTR array and derives the I2 and BSTR values as described in AUD-903. This is the second direct Cartela15 method call found.

The returned object is strongly correlated with `Bilhete` through ControlInfo ID 41 and getter candidate `+0x39C`, but its runtime pointer identity remains unproven (AUD-896/AUD-898).

## 3. Members not directly called

No direct callsite with a `_ctrlCartela15` / Bilhete receiver was found for `TrocaCores` (`0x6003000A`), `Sorteado` (`0x6003000E`), or any of the Cartela15 color properties. Three numeric DISPIDs (`0x68030000..02`) occur in the executable on the separate Painel receiver, where `_ctrlPainel` maps them to different member names; the corresponding Cartela15 PROPERTYGET entries have no direct callsite. This is a static source-listing result, not proof that those members can never be invoked dynamically or from an unscanned component.

Three numeric DISPIDs overlap with calls on `Painel`:

- `0x68030002` at `004BDDA9` is `Painel.CorSorteada`, not `Cartela15.CorSorteado_Fundo`.
- `0x68030001` at `004BDDF3` is `Painel.CorUltimaSorteada`, not `Cartela15.CorArmado_Numero`.
- `0x68030000` at `004BDE3D` is `Painel.CorNaoSorteada`, not `Cartela15.CorArmado_Fundo`.

The receiver is obtained from form getter `+0x3D0` (ControlInfo ID 54, `Painel.ctrlPainel`), and AUD-910 confirms the `_ctrlPainel` IID and member names. The same LIBID is shared by the two OCXs, but `_ctrlPainel` and `_ctrlCartela15` have different IIDs and coclass CLSIDs. Never map a DISPID to a member without the receiver interface.

## 4. Other numeric collisions

The vtable offset `+0x7A4` is independently used by the form MethodLinks entry (target `004CFD50`), `_ctrlCartela15.Inicializa`, and `_ctrlPainel.CorSorteada`. The same number is not a common member identity. See AUD-908, AUD-909 and AUD-910.

## Limits

- The scan covers the current decompiled forms/modules under `Nova pasta` and the current TypeLib inventory. Indirect or dynamically computed DISPIDs outside that corpus are not ruled out.
- The `Bilhete` receiver correlation remains structural, not runtime pointer proof.
- No OCX activation, COM registration, application execution, or source/binary modification occurred.

## Sources

- `Sorteio/ctrlCartela15.ocx`, `tools/vb6_typelib_inventory.py`, all decompiled `Nova pasta/*.frm` and `*.bas` listings.
- AUD-896, AUD-898, AUD-903, AUD-908, AUD-909, AUD-910.


### Member-selector call protocol

Call protocol note: the member selector is pushed before the form getter candidate `+0x39C`; the getter returns the object/wrapper later consumed by `__vbaLateIdCall`. The selector matches the TypeLib member ID but is not pushed as a standalone argument directly to the late-id helper.


### Upstream Cartela BSTR dataflow (AUD-916)

AUD-916 closes the upstream caller gap for the `NumerosCartela` call: `sp_SORTEIO` output parameter `Cartela` (`adVarChar(255)`) is copied to `SortearBola.var_24`, passed through form slot `+0x7B4` at `004D13E8` to `Proc_15_41_4D38A0`, and parsed into the SAFEARRAY/I2/BSTR arguments used by `Bilhete.NumerosCartela` at `004D3C87`. The slot target is confirmed by AUD-726; the alias `MostraBilheteMaisAvancado` is corroborated by the method's error-context string but remains a candidate. See `AUD-916-SORTEARBOLA-CARTELA-TO-CARTELA15-DATAFLOW-20270101.md`.
