# AUD-959 ? Shared method-thunk table and Me+0x70 identity boundary

Date: 2027-01-02

## What is confirmed

The PE32 image contains a contiguous 49-entry native method-thunk table beginning at 0x00417AA2, with 13-byte entries. The table includes all nine unique methods that contain the ten Connection15.Execute callsites, as well as two known methods from frmSorteioRandomico.frm:

- tmrIniSorteio_Timer at 0x004B8C80.
- cmdProgramacao_UnknownEvent_9 at 0x004B3B00.

The two known form methods use Me+0x70 in ID_Rodada-related SQL/ADO context:
- tmrIniSorteio_Timer appends Me+0x70 after the literal UPDATE Rodadas SET Fl_Interrompida = -1 WHERE ID_Rodada =.
- cmdProgramacao_UnknownEvent_9 reads Me+0x70 in the same method that assigns the ADO parameter name ID_Rodada.

## Critical adjustment mismatch

The nine Execute-builder methods have thunk adjustment dword ptr [esp + 4], 0xffff. The known form anchors have adjustments 0xff and 0xcb. Because the this-adjustments differ, the method-thunk-table membership alone does not prove that the adjusted Me pointer bases are identical.

Therefore, AUD-959 deliberately does not upgrade the semantic candidate ID_Rodada for the Execute-builder methods to a confirmed field name. The native offset remains +0x70; ID_Rodada remains a strong candidate supported by the adjacent SQL fragments and the form-method evidence, but the adjusted object/subobject layout is still needed.

## Execute-builder method entries

| Execute call | Procedure | Shared thunk | This adjustment |
|---|---|---|---|
| 0x004C2E63 | Proc_15_27_4C1B80 | 0x00417BE7 | dword ptr [esp + 4], 0xffff |
| 0x004C44A9 | Proc_15_28_4C31C0 | 0x00417BF4 | dword ptr [esp + 4], 0xffff |
| 0x004C5AE9 | Proc_15_29_4C4800 | 0x00417C01 | dword ptr [esp + 4], 0xffff |
| 0x004C7123 | Proc_15_30_4C5E40 | 0x00417C0E | dword ptr [esp + 4], 0xffff |
| 0x004C88BA | Proc_15_31_4C7480 | 0x00417C1B | dword ptr [esp + 4], 0xffff |
| 0x004CA04A | Proc_15_32_4C8C10 | 0x00417C28 | dword ptr [esp + 4], 0xffff |
| 0x004CB7DA | Proc_15_33_4CA3A0 | 0x00417C35 | dword ptr [esp + 4], 0xffff |
| 0x004CCF6A | Proc_15_34_4CBB30 | 0x00417C42 | dword ptr [esp + 4], 0xffff |
| 0x004CD6B6 | Proc_15_35_4CD2C0 | 0x00417C4F | dword ptr [esp + 4], 0xffff |
| 0x004CD858 | Proc_15_35_4CD2C0 | 0x00417C4F | dword ptr [esp + 4], 0xffff |

## Next proof required

Resolve the interface/subobject base for the nine builder methods and the two known form methods, or recover an authoritative VB6 class field-layout map that ties the builder methods' adjusted Me+0x70 slot to the ID_Rodada member. Until then, keep the field name as a candidate and do not silently promote it.

## Scope

This is a static PE32/thunk-table audit. No runtime object pointer or live VB6 activation was observed.

## Superseded by AUD-960

AUD-960 resolved the actual method-pointer table at 0x00415D00. It points directly to the JMP entrypoints for the nine Execute-builder methods and both known frmSorteioRandomico anchors. The preceding adjustor-prefix bytes compared here are not part of those direct-JMP dispatch entries. AUD-960 therefore confirms Me+0x70 as ID_Rodada for the shared method table. See docs/audits/AUD-960-FRMSORTEIORANDOMICO-VTABLE-FIELD70-20270102.md.
