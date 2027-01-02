# AUD-950 - ADO enum constants and argument semantics for Proc_15_37_4CFD50

**Date:** 2027-01-02  
**Branch:** reconstruction/vb6-source-parser-20261230

## 1. Exact TypeLib source

The x86 msado15.dll used in the AUD-943 Recordset TypeLib evidence was read with pythoncom.LoadTypeLib and ITypeInfo.GetVarDesc. Its SHA-256 is 057843d205760d3cb4d2fce367647c3a850ccbf882cb33ecdcbcee5db9e95b62; TypeLib is Microsoft ActiveX Data Objects 6.1 Library, version 6.1. No registration or COM object activation was performed.

## 2. Native enum values reconciled

| Native property/argument | Native value | TypeLib constant | Result |
|---|---:|---|---|
| Recordset.CursorLocation | 3 | adUseClient = 3 | Match |
| Recordset.CursorType | 1 | adOpenKeyset = 1 | Match |
| Recordset.LockType | 4 | adLockBatchOptimistic = 4 | Match |
| Recordset.Open CursorType | -1 | adOpenUnspecified = -1 | Match |
| Recordset.Open LockType | -1 | adLockUnspecified = -1 | Match |
| Recordset.Open Options | -1 | adCmdUnspecified = -1 | Match |

Important ambiguity: CursorLocation value 3 is also assigned to adUseClientBatch, but that alias has VARFLAG_FRESTRICTED (64). The native integer alone cannot distinguish the names; adUseClient is the visible canonical constant.

## 3. Twelve call arguments

The AUD-949 map supplies method identity; AUD-945 supplies argument and object-chain evidence; AUD-946 supplies ID_Rodada and status semantics; AUD-947 supplies the Err rethrow signature. AUD-950 joins these into a 12-row argument map.

- ActiveConnection first receives the lazily created global ADODB.Connection at 004DC0A8.
- CursorLocation=3, CursorType=1 and LockType=4.
- Source is the BSTR query prefix plus CStr(ID_Rodada).
- Open receives Source and ActiveConnection as Missing VARIANTs, then three -1 enum sentinels.
- After Open, ActiveConnection is set to Nothing (VT_DISPATCH with null pdispVal), detaching the client-side Recordset.
- Fields.Item receives the BSTR StatusRodada; Field.Value returns VARIANT and is converted to Long for Me+0x7C.
- The two error calls read Err.Number and call Err.Raise with that number and four optional arguments Missing.

## 4. Reconstructed semantics and limits

The function accepts StatusRodada 10 or 11, returns a VARIANT containing VT_BOOL, and returns False after two Beeps and the information MsgBox for values outside that range. The connection variable's original source identifier and connection string/lifecycle are not recovered here.

The exact source-level syntax for Recordset.Open is not proven: the native values establish two Missing arguments and three -1 sentinels, but not whether the VB6 source wrote the enum names explicitly or relied on default optional values. The generated BAS overlay is a semantic reconstruction, not literal recovered source. The native value 3 also has the restricted adUseClientBatch alias.
