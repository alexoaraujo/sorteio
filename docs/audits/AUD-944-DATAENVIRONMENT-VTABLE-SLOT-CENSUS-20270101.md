# AUD-944 - Cross-procedure COM vtable-slot census in qryBINGO.bas (2027-01-01)

> Correction (AUD-954): the distinct-callsite counts remain valid for the supplied listing, but the aggregate attribution to a DataEnvironment vtable is superseded. Representative calls in AUD-943 are ADO Command/Parameter operations. The remaining census is structurally valid but receiver-untyped; do not assign all counts to one interface.

## Scope and method

A static census was performed over `D:\Ghidra_Loto\Nova pasta\qryBINGO.bas`. Calls were grouped by the explicit indirect-call instruction encoding and deduplicated by the `loc_` instruction address, because this listing contains repeated/overlapping procedure material (including duplicated address ranges). Procedure attribution uses the nearest preceding `Private Sub/Function Proc_*` declaration. This is a census of the supplied listing, not proof of a complete binary-wide call graph.

## Results

| Vtable byte offset | Distinct `loc_` callsite addresses | Procedures containing calls |
|---|---:|---:|
| `+0x28` | 54 | 17 |
| `+0x30` | 49 | 16 |
| `+0x48` | 27 | 15 |
| `+0x4C` | 68 | 17 |

The 17 procedure labels are `Proc_11_0_49EF10` through `Proc_11_16_4ACC40`, with the observed gaps/overlaps represented in the CSV. The census demonstrates that the four offsets recur across a broad group of COM-call procedures. AUD-943/AUD-954 type representative callsites as ADO Command/Parameter; the census does not establish that all remaining calls share those receivers.

## Important qualification

The counts are structural. They do not establish the receiver interface, member names, DISPIDs, argument contracts, or semantics for every callsite. The four offsets may occur on different COM interfaces and different object types. In particular, do not label all 198 counted calls as DataEnvironment operations or as ADO operations without receiver-by-receiver object-flow evidence.

The counts are deduplicated by instruction address, not by source-line occurrence. They should not be added together to estimate unique procedures or unique commands. The listing contains repeated/overlapping content, so the counts are specific to the current input file and parsing rule.

## Next steps

1. Classify the receiver object for each callsite before assigning interface/member names.
2. Compare known ADO Command/Parameter sequences with actual DataEnvironment `_DECommand` / `_DEConnection` interfaces from AUD-954.
3. Separate command lookup, parameter binding, execution, and result retrieval using object identity and argument/return evidence.

## Evidence

- `D:\Ghidra_Loto\Nova pasta\qryBINGO.bas`, distinct callsite addresses listed in `AUD-944-DATAENVIRONMENT-VTABLE-SLOT-CENSUS-20270101.csv`.
- AUD-941, AUD-942, AUD-943, AUD-954.

## Receiver-aware ADO interpretation (AUD-958)

A TypeLib ADO 6.1 e os IIDs passados a `__vbaHresultCheckObj` demonstram que os offsets deste census nao possuem semantica global. Exemplos confirmados: `Command15_Deprecated +0x28` = `ActiveConnection PUT`; `_DynaCollection +0x28` = `Append`; `_Parameter_Deprecated +0x28` = `Value GET`; `Command15_Deprecated +0x44` = `Execute`; `_ErrObject +0x44` e um metodo do runtime VB, nao ADO. `+0x30` pode ser `CommandText PUT` ou `Parameters.Item GET`, conforme o receptor.

Assim, os totais estruturais de AUD-944 permanecem validos, mas nao devem ser convertidos em contagens de metodos ADO/DataEnvironment sem identificar o IID e a identidade do objeto em cada callsite. A reconciliacao completa esta em AUD-958.
