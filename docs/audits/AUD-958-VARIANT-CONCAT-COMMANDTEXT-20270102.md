# AUD-958 ? Variant concatenation chain for the 0047CC08 CommandText

Date: 2027-01-02

## Result

The remaining global CommandText path at 0047CC08 differs from the ten StrCat-backed builders. Native PE32 instructions show two chained __vbaVarCat operations; the second result is converted/moved through __vbaStrVarMove, then written by __vbaStrMove into global BSTR pointer slot 004DC094. The Execute call later loads that slot as CommandText.

- First Variant concatenation: 0047CAF8, with three EBP-relative Variant inputs.
- Second Variant concatenation: 0047CB0D, with the first concat result plus two more EBP-relative Variant inputs.
- Variant-to-string helper: __vbaStrVarMove at 0047CB14.
- Final global BSTR write: __vbaStrMove at 0047CB21.
- CommandText is subsequently pushed at the Execute callsite 0047CC08.

## Native input slots

### First __vbaVarCat

| Push VA | Operand | Frame slot |
|---|---|---|
| 0x0047CAE9 | edx | -0xdc |
| 0x0047CAF0 | eax | -0xcc |
| 0x0047CAF7 | ecx | -0xec |

### Second __vbaVarCat

| Push VA | Operand | Frame slot |
|---|---|---|
| 0x0047CAFE | eax | first Variant concat result |
| 0x0047CB05 | edx | -0x13c |
| 0x0047CB0C | eax | -0xfc |

## Source context

AUD-953 associates this procedure with fragments for updating Rodada_Config fields, including Vl_Cartela, Vl_Serie, Vl_Linha, Vl_Bingo, Vl_Acumulado, Vl_SuperBingo, Qt_BolaMaxima, Fl_HabilitarPreVenda, and Dt_ProxTurno. It also shows Replace/CStr and date/time formatting expressions in the same source window. These fragments are contextual; this report does not claim to have reconstructed the complete concatenation order or the exact runtime values.

## Limits

- The three Variant inputs in each stage are identified as native frame slots, but their full Variant contents and earlier producers remain unresolved.
- The helper chain proves two Variant concatenation stages feeding the final BSTR slot, not the complete SQL string.
- No database or COM runtime execution was performed.
