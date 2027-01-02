# AUD-957 ? Me+0x70 integer-to-BSTR SQL concatenation

Date: 2027-01-02

## Result

For all ten global CommandText calls whose final producer is __vbaStrCat, the native code loads an integer field from the current method object (Me) at offset 0x70, converts it with MSVBVM60 __vbaStrI4, moves the returned BSTR to a local string slot, and consumes that BSTR in a subsequent __vbaStrCat call.

- 10/10 have the Me pointer loaded from [EBP+8].
- 10/10 read the integer at Me+0x70.
- 10/10 call __vbaStrI4.
- 10/10 move the converted BSTR into a local slot.
- 10/10 consume the converted BSTR through __vbaStrCat.
- The adjacent SQL fragments repeatedly contain Where/WHERE ID_Rodada =. Therefore ID_Rodada is a strong semantic candidate for the unnamed native field at offset 0x70, but the field name is not claimed as independently proven by a class-layout record.

## Per-callsite native chain

| Execute call | Procedure | Me load | Field load | StrI4 | Consuming StrCat |
|---|---|---|---|---|---|
| 0x004C2E63 | Proc_15_27_4C1B80 | 0x004C2D91 | 0x004C2D94 | 0x004C2D98 | 0x004C2DAD |
| 0x004C44A9 | Proc_15_28_4C31C0 | 0x004C43D7 | 0x004C43DA | 0x004C43DE | 0x004C43F3 |
| 0x004C5AE9 | Proc_15_29_4C4800 | 0x004C5A17 | 0x004C5A1A | 0x004C5A1E | 0x004C5A33 |
| 0x004C7123 | Proc_15_30_4C5E40 | 0x004C7051 | 0x004C7054 | 0x004C7058 | 0x004C706D |
| 0x004C88BA | Proc_15_31_4C7480 | 0x004C87E8 | 0x004C87EB | 0x004C87EF | 0x004C8804 |
| 0x004CA04A | Proc_15_32_4C8C10 | 0x004C9F78 | 0x004C9F7B | 0x004C9F7F | 0x004C9F94 |
| 0x004CB7DA | Proc_15_33_4CA3A0 | 0x004CB708 | 0x004CB70B | 0x004CB70F | 0x004CB724 |
| 0x004CCF6A | Proc_15_34_4CBB30 | 0x004CCE98 | 0x004CCE9B | 0x004CCE9F | 0x004CCEB4 |
| 0x004CD6B6 | Proc_15_35_4CD2C0 | 0x004CD5E1 | 0x004CD5E4 | 0x004CD5E8 | 0x004CD5FA |
| 0x004CD858 | Proc_15_35_4CD2C0 | 0x004CD79E | 0x004CD7A1 | 0x004CD7A5 | 0x004CD7B7 |

## Interpretation

The eight Proc_15_27 through Proc_15_34 callsites build the repeated Rodadas update queries and append a stringified Me+0x70 value after the Where Id_Rodada = fragment. Proc_15_35 contains two related builders: one for Rodada_Jogadas with an ID_Rodada subquery and one for the Rodada_Config/Rodadas accumulated-value update. The same integer member at offset 0x70 participates in both.

This is stronger than source proximity: the native field load, integer-to-BSTR helper, local BSTR move, and consuming concatenation are all present in the executable bytes and linked to the corresponding Execute callsite.

## Remaining limitations

- ID_Rodada remains a semantic candidate for Me+0x70 until an independent object/class field-layout source confirms the member name.
- The complete SQL expressions also depend on other literals, fields, and prior concatenations; this audit proves the integer operand chain, not the full query text.
- The separate 0047CC08 global CommandText path uses __vbaStrVarMove and is outside this ten-call subset.
- No SQL is executed and no runtime object values are captured.
