# AUD-960 ? frmSorteioRandomico method table confirms Me+0x70 = ID_Rodada

Date: 2027-01-02

## Result

AUD-960 resolves the actual method-pointer table at 0x00415D00 in the original PE32 executable.

- The table contains 53 entries before its null terminator.
- 49 entries are direct JMP stubs; 4 are this-adjustor thunks.
- All nine unique methods containing the ten Connection15.Execute callsites are direct-JMP entries in this same table.
- Two methods identified by frmSorteioRandomico.frm are also direct-JMP entries in the table:
  - tmrIniSorteio_Timer at 0x004B8C80, table index 21.
  - cmdProgramacao_UnknownEvent_9 at 0x004B3B00, table index 14.
- The known form methods tie Me+0x70 to ID_Rodada SQL/ADO usage.
- Because the actual table entries for the relevant methods point directly to the JMP instructions, the preceding adjustor-prefix bytes examined in AUD-959 are not executed by this method-pointer table. The apparent adjustment mismatch is therefore not applicable to these dispatch entries.

## Execute methods in the shared table

| Execute call | Procedure | Table index | Native method |
|---|---|---:|---|
| 0x004C2E63 | Proc_15_27_4C1B80 | 31 | 0x004C1B80 |
| 0x004C44A9 | Proc_15_28_4C31C0 | 32 | 0x004C31C0 |
| 0x004C5AE9 | Proc_15_29_4C4800 | 33 | 0x004C4800 |
| 0x004C7123 | Proc_15_30_4C5E40 | 34 | 0x004C5E40 |
| 0x004C88BA | Proc_15_31_4C7480 | 35 | 0x004C7480 |
| 0x004CA04A | Proc_15_32_4C8C10 | 36 | 0x004C8C10 |
| 0x004CB7DA | Proc_15_33_4CA3A0 | 37 | 0x004CA3A0 |
| 0x004CCF6A | Proc_15_34_4CBB30 | 38 | 0x004CBB30 |
| 0x004CD6B6 | Proc_15_35_4CD2C0 | 39 | 0x004CD2C0 |
| 0x004CD858 | Proc_15_35_4CD2C0 | 39 | 0x004CD2C0 |

## Field identity

The form source identifies tmrIniSorteio_Timer and contains the native sequence that reads Me+0x70, converts it to BSTR, and appends it after the SQL literal:

UPDATE Rodadas SET Fl_Interrompida = -1 WHERE ID_Rodada =

The same form source identifies cmdProgramacao_UnknownEvent_9, which reads Me+0x70 in the procedure that assigns the ADO parameter name ID_Rodada.

The nine Execute-builder methods are direct entries in the same 53-entry method-pointer table as these two known form methods. Therefore their Me pointer is the same class-instance base, and the member at offset +0x70 is identified as ID_Rodada.

## Correction to AUD-959

AUD-959 compared instructions immediately preceding the JMP entrypoints and treated them as if they were part of the method-pointer dispatch path. The actual pointer table at 0x00415D00 points to the JMP instructions themselves. The four adjustor thunks are separate entries; the nine Execute-builder methods and both known form anchors are direct-JMP entries. AUD-960 supersedes the earlier conservative field-name caveat in AUD-959.

## Scope

Static PE32 method-table and source correlation only. No runtime form instance or live VB6 activation was observed.
