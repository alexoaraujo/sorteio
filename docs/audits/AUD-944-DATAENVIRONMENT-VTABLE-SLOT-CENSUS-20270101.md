# AUD-944 - Cross-procedure DataEnvironment vtable-slot census (2027-01-01)

## Scope and method

A static census was performed over `D:\Ghidra_Loto\Nova pasta\qryBINGO.bas`. Calls were grouped by the explicit indirect-call instruction encoding and deduplicated by the `loc_` instruction address, because this listing contains repeated/overlapping procedure material (including duplicated address ranges). Procedure attribution uses the nearest preceding `Private Sub/Function Proc_*` declaration. This is a census of the supplied listing, not proof of a complete binary-wide call graph.

## Results

| Vtable byte offset | Distinct `loc_` callsite addresses | Procedures containing calls |
|---|---:|---:|
| `+0x28` | 54 | 17 |
| `+0x30` | 49 | 16 |
| `+0x48` | 27 | 15 |
| `+0x4C` | 68 | 17 |

The 17 procedure labels are `Proc_11_0_49EF10` through `Proc_11_16_4ACC40`, with the observed gaps/overlaps represented in the CSV. The census demonstrates that the four offsets are not isolated to the two callsites discussed in AUD-943: they recur across a broad group of DataEnvironment-related procedures.

## Important qualification

The repeated use of these offsets supports treating them as a shared structural interface pattern. It does not establish the member names, DISPIDs, argument contracts, or whether a particular call retrieves a command, creates a parameter, appends a parameter, executes a command, or fetches a result. Those semantics remain unresolved until supported by authoritative typelib metadata, interface declarations, or independently verified implementation evidence.

The counts are deduplicated by instruction address, not by source-line occurrence. They should not be added together to estimate unique procedures or unique commands. The listing contains repeated/overlapping content, so the counts are specific to the current input file and parsing rule.

## Next steps

1. Decode the DataEnvironment coclass/interface metadata and compare its vtable layout with the observed offsets.
2. Trace the object types flowing into and out of the four calls in each procedure.
3. Separate command-name lookup, parameter binding, execution, and result retrieval using argument and return-value evidence.
4. Keep all inferred member names provisional until a type-compatible interface match is found.

## Evidence

- `D:\Ghidra_Loto\Nova pasta\qryBINGO.bas`, distinct callsite addresses listed in `AUD-944-DATAENVIRONMENT-VTABLE-SLOT-CENSUS-20270101.csv`.
- AUD-941, AUD-942, AUD-943.
