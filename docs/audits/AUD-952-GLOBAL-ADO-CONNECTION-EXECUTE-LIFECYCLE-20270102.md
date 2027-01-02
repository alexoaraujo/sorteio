# AUD-952 - Native receiver proof for shared Connection.Execute

**Date:** 2027-01-02  
**Branch:** reconstruction/vb6-source-parser-20261230

## 1. Result

All **17** ADO-inventory callsites classified as Connection15.Execute (native slot 0x40) were independently traced with native register/frame def-use. Every receiver resolves to the shared global object slot 004DC0A8. The calls occur in **16 procedures**; Proc_15_35_4CD2C0 contains two Execute calls.

This advances the earlier AUD-731/AUD-941 typelib-contract join: the inventory identifies the Connection15 contract, and the native receiver trace independently ties the call's object pointer back to the global Connection slot.

## 2. Native provenance method

For each callsite, the audit:
1. decodes the procedure from its indexed start VA to the callsite;
2. uses the native vtable-call instruction to identify the receiver and this-argument frame slots;
3. follows the last definitions of those frame slots and registers;
4. recognizes the two-level sequence where a local frame slot contains the address 004DC0A8 and a subsequent dereference loads the global Connection object;
5. checks the Connection15.Execute contract and native slot 0x40.

Example: at 004917FB, the receiver frame slot is -0x1A0. Its last definition is sourced through register EDX, loaded from the global slot address held in frame slot -0x210, which was initialized with 004DC0A8. This confirms the receiver is the shared Connection object even though the decompiler reuses the local variable name for an earlier value.

## 3. Other vtable calls kept separate

The source listing contains **11 additional slot-0x40 calls**. Their receiver def-use does not resolve to 004DC0A8. They are deliberately left unclassified rather than being promoted to Connection.Execute based only on a matching slot or the presence of the global object elsewhere in the same procedure.

The listing contains one slot-0x3C call, at 004AFDE3. Its receiver does not resolve to 004DC0A8. Therefore no explicit Close call on the shared global Connection was found in the analysed listing.

## 4. Lifecycle conclusion

The shared global Connection is demonstrably used by 17 Connection15.Execute calls across 16 procedures. No explicit global Connection.Close call was found. This supports a long-lived shared connection design, but does not prove that VB6 runtime teardown or an unanalysed path never closes it.

## 5. Next step

Extract and normalize the CommandText arguments for all 17 Execute calls, reconstruct SQL statements and table/field dependencies, and map transaction boundaries. Keep dynamic values and credential-bearing literals redacted.
