# AUD-954 ? Connection15.Execute SQL argument proof gap

Date: 2027-01-02

## Result

The audit correlates the 17 Connection15.Execute callsites from AUD-941 with receiver provenance recorded by AUD-952 and nearby decompiler source context from Sorteio/decompile/Sorteio.bas.

- 17/17 calls have a receiver classified as the global object at 004DC0A8 by AUD-952.
- 17/17 callsites have source context containing string/SQL candidates.
- 0/17 SQL BSTR arguments are physically proven by the available receiver def-use evidence.
- 17/17 SQL argument chains remain unresolved.

## Critical distinction

AUD-952's frame-slot chain proves the COM receiver passed to the vtable call. It does not prove the separate SQL argument passed to Connection15.Execute. Nearby string literals and decompiler expressions are contextual candidates only. AUD-953 remains a fragment inventory, not a full query reconstruction.

## Next required evidence

For each native callsite, recover the actual argument stack layout and trace the BSTR SQL argument backward through stack stores, temporaries, __vbaStr* helpers, concatenation and Variant/BSTR conversions. Where the original executable/disassembly does not expose enough data, preserve the unresolved classification rather than promoting source proximity to argument proof.

## Safety and scope

No SQL is executed. No dynamic database values or credentials are decoded. The JSON/CSV are deterministic evidence reports generated from the checked-in source and prior audit inventory.

## Superseded by AUD-955

The initial gap result above used receiver def-use and decompiler source context only. AUD-955 subsequently disassembled the checked-in Sorteio/Sorteio.exe and traced the native CommandText push source at all 17 Execute callsites. Thirteen have a four-push sequence consistent with the complete TypeLib ABI; four expose only a single push in the local call window and retain an explicit stack-layout caveat. See docs/audits/AUD-955-CONNECTION15-EXECUTE-COMMANDTEXT-DEFUSE-20270102.md.
