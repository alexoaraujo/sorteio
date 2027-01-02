# AUD-955 ? Native CommandText argument provenance for Connection15.Execute

Date: 2027-01-02

## Scope and result

This audit disassembles the checked-in PE32 executable Sorteio/Sorteio.exe at all 17 callsites catalogued by AUD-952, and joins the native call sequence to the Connection15_Deprecated.Execute TypeLib contract from AUD-951.

- Executable SHA-256: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3.
- Interface IID: 00000515-0000-0010-8000-00AA006D2EA4.
- Native vtable byte offset: 0x40.
- First method parameter: CommandText (BSTR).
- All 17 callsites have a decoded pre-call stack push whose producer is resolved to a global pointer slot, a VB runtime helper return, a static BSTR literal, or an EBP-relative frame slot.
- 13 callsites expose the full four-push sequence consistent with the TypeLib method's hidden _Recordset** retval, Options, RecordsAffected, and CommandText arguments.
- 4 callsites expose only one explicit push in the local call window. Their pushed value is a strong CommandText candidate from the TypeLib first-parameter contract, but the audit deliberately does not claim that other COM argument slots are absent or fully explained.

## CommandText producer classes

| Count | Producer | Interpretation |
|---:|---|---|
| 11 | Global pointer slot 0x004DC094 | The value loaded from this slot is pushed in the CommandText position. The runtime BSTR contents are not captured. |
| 4 | VB runtime helper return | __vbaStrVarVal or __vbaStrMove returns the BSTR pointer subsequently pushed. |
| 1 | Static pointer literal 0x00421208 | BSTR length prefix and UTF-16 payload decode to: Delete From PreVenda Where Cd_PreVenda = 0. |
| 1 | Frame slot -0x3C | The pointer loaded from the EBP-relative local slot is pushed in the CommandText position. |

## Per-callsite evidence

| Call VA | Procedure | Native source | Pushes before this | Assessment |
|---|---|---|---:|---|
| 0x0047CC08 | cmdAtualizar_UnknownEvent_9 '47BCB0 | GLOBAL_POINTER_SLOT 0x004DC094 | 4 | NATIVE_STACK_ARGUMENT_AND_REGISTER_DEF_USE |
| 0x004917FB | cmdAtualizar_UnknownEvent_9 '4913F0 | HELPER_RETURN __vbaStrVarVal | 1 | NATIVE_SINGLE_PUSH_CANDIDATE_OMITTED_ARGUMENTS_NOT_MODELED |
| 0x004B889D | tmrHora_Timer() '4B7C50 | HELPER_RETURN __vbaStrMove | 1 | NATIVE_SINGLE_PUSH_CANDIDATE_OMITTED_ARGUMENTS_NOT_MODELED |
| 0x004B94CE | tmrIniSorteio_Timer() '4B8C80 | HELPER_RETURN __vbaStrMove | 1 | NATIVE_SINGLE_PUSH_CANDIDATE_OMITTED_ARGUMENTS_NOT_MODELED |
| 0x004BF26A | Proc_15_22_4BE0F0 | STATIC_POINTER_LITERAL 0x00421208 | 4 | NATIVE_STACK_ARGUMENT_AND_REGISTER_DEF_USE |
| 0x004C2E63 | Proc_15_27_4C1B80 | GLOBAL_POINTER_SLOT 0x004DC094 | 4 | NATIVE_STACK_ARGUMENT_AND_REGISTER_DEF_USE |
| 0x004C44A9 | Proc_15_28_4C31C0 | GLOBAL_POINTER_SLOT 0x004DC094 | 4 | NATIVE_STACK_ARGUMENT_AND_REGISTER_DEF_USE |
| 0x004C5AE9 | Proc_15_29_4C4800 | GLOBAL_POINTER_SLOT 0x004DC094 | 4 | NATIVE_STACK_ARGUMENT_AND_REGISTER_DEF_USE |
| 0x004C7123 | Proc_15_30_4C5E40 | GLOBAL_POINTER_SLOT 0x004DC094 | 4 | NATIVE_STACK_ARGUMENT_AND_REGISTER_DEF_USE |
| 0x004C88BA | Proc_15_31_4C7480 | GLOBAL_POINTER_SLOT 0x004DC094 | 4 | NATIVE_STACK_ARGUMENT_AND_REGISTER_DEF_USE |
| 0x004CA04A | Proc_15_32_4C8C10 | GLOBAL_POINTER_SLOT 0x004DC094 | 4 | NATIVE_STACK_ARGUMENT_AND_REGISTER_DEF_USE |
| 0x004CB7DA | Proc_15_33_4CA3A0 | GLOBAL_POINTER_SLOT 0x004DC094 | 4 | NATIVE_STACK_ARGUMENT_AND_REGISTER_DEF_USE |
| 0x004CCF6A | Proc_15_34_4CBB30 | GLOBAL_POINTER_SLOT 0x004DC094 | 4 | NATIVE_STACK_ARGUMENT_AND_REGISTER_DEF_USE |
| 0x004CD6B6 | Proc_15_35_4CD2C0 | GLOBAL_POINTER_SLOT 0x004DC094 | 4 | NATIVE_STACK_ARGUMENT_AND_REGISTER_DEF_USE |
| 0x004CD858 | Proc_15_35_4CD2C0 | GLOBAL_POINTER_SLOT 0x004DC094 | 4 | NATIVE_STACK_ARGUMENT_AND_REGISTER_DEF_USE |
| 0x004D284F | Proc_15_40_4D1D50 | FRAME_SLOT_POINTER -0x3c | 4 | NATIVE_STACK_ARGUMENT_AND_REGISTER_DEF_USE |
| 0x004D6824 | Proc_15_45_4D64C0 | HELPER_RETURN __vbaStrMove | 1 | NATIVE_SINGLE_PUSH_CANDIDATE_OMITTED_ARGUMENTS_NOT_MODELED |

## Stack interpretation

The 13 four-push sequences are ordered right-to-left before the receiver (this) push. The TypeLib signature is Execute(BSTR CommandText, VARIANT* RecordsAffected, LONG Options) with _Recordset* as the retval. Thus the last explicit push before this is the first COM parameter, CommandText; the preceding pushes correspond to retval storage, Options, and RecordsAffected.

For the four single-push windows, the pushed value is retained as a CommandText candidate because the TypeLib declares CommandText as the first parameter and the callsite source context matches AUD-953 fragments. However, this local-window audit does not prove the full argument frame or explain any omitted/default argument slots. Those four remain lower-certainty than the 13 complete four-push sequences.

## Relation to AUD-953 and AUD-954

AUD-953 contributes nearby SQL literal fragments and source line references. These are contextual evidence only; they are not treated as proof that every nearby fragment belongs to the runtime BSTR.

AUD-954 correctly recorded that receiver def-use alone did not prove the SQL argument. AUD-955 supersedes that narrow gap by using the original PE32 bytes to trace the actual pre-call push source. AUD-954's historical output remains unchanged as an earlier evidence snapshot.

## Limitations

- The audit proves native push position and immediate producer, not the complete runtime contents of dynamically assembled BSTR values.
- The global pointer slot 0x004DC094 may be assigned by earlier concatenation and conversion operations; those runtime values are not captured.
- Four callsites have a single explicit push in the examined call window. Their full COM ABI argument layout remains unresolved.
- Nearby source fragments are not blindly concatenated into complete SQL statements.
- No SQL is executed and no live COM activation is performed.
