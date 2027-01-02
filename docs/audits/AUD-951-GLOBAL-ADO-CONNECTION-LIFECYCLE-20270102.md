# AUD-951 - Shared global ADODB.Connection lifecycle

**Date:** 2027-01-02  
**Branch:** reconstruction/vb6-source-parser-20261230

## 1. Shared global Connection object

The x86 executable contains 60 repetitions of the exact lazy-construction sequence:

- compare global object slot 004DC0A8 with null;
- push output slot 004DC0A8;
- push class descriptor 00419654;
- call IAT 0040129C, resolved by AUD-823 to MSVBVM60.DLL!__vbaNew2.

AUD-945 maps descriptor 00419654 to ADODB.Connection. The 60 constructor sites map by nearest preceding procedure-index entry to 38 indexed procedures. This is a shared, lazily initialized global Connection slot, not 60 independent Connection objects.

## 2. Connection15 interface and setup sequence

The exact x86 ADO 6.1 TypeLib (same msado15.dll hash as AUD-943) identifies IID 00000515-0000-0010-8000-00AA006D2EA4 as Connection15_Deprecated. Its relevant native slots are:

| Call | Native slot | TypeLib member |
|---|---:|---|
| 004ACD17 | 0x84 | Provider put |
| 004ACD7B | 0x24 | ConnectionString put |
| 004ACDE3 | 0x50 | Open |
| 004ACE41 | 0x88 | State get |

PythonCOM reports FUNCDESC.oVft at twice the native byte offset for this x86 TypeLib extraction; AUD-951 records both raw and normalized offsets and cross-checks Connection.Open against the native call and other ADO interfaces.

The binary passes BSTR SQLOLEDB at 0041DEB0 to Provider. Before ConnectionString put, native code at 004ACD65 loads the BSTR pointer from global slot 004DC0AC. The helper Proc_5_0_485DD0 maintains this StrConexao value. The procedure Proc_14_13_4ACC40 then calls Connection.Open and reads Connection.State.

## 3. Connection settings and credential handling

Proc_5_0_485DD0 uses VB6 GetSetting/SaveSetting under section Conexao with keys User, Password, Nm_Server, Nm_Database and StrConexao. When the connection string is absent, the helper builds this redacted template:

driver={SQL SERVER};server=<server>;UID=<user>;PWD=<redacted>;database=<database>

User and Password pass through Proc_14_15_4AE070, which uses a reversible XOR/hex string transformation. This is obfuscation, not evidence of cryptographic protection. No actual credential values or live registry settings were read, decoded or included in the report.

The binary sets Provider=SQLOLEDB while the helper builds an ODBC-style driver string. This exact combination is preserved as observed; no live connection was attempted to test compatibility.

## 4. Separate DataEnvironment connection

The second Connection15.Open catalog row at label 0047B5A6 belongs to Proc_1_0_47ACD0 (DataEnvironment_Initialize). Its native call opcode is at 0047B5A6 and its receiver is a local DataEnvironment-owned object at [EBP-0x1CC]. That routine reads Data Source, Initial Catalog, User ID and Password from the DataEnvironment property bag into globals 004DC0B0..004DC0BC. It does not reference global Connection slot 004DC0A8 in that procedure. This path must not be conflated with the shared global Connection opened at 004ACDE3.

## 5. Remaining work

- Recover the exact optional Options argument placement for Connection.Open at 004ACDE3.
- Trace where the global Connection is closed/released and whether the 60 lazy checks all share the same lifecycle.
- Compare the DataEnvironment property-bag values with the settings-derived StrConexao without exposing credentials.
- Validate the SQLOLEDB/ODBC-style connection-string combination only in an authorized test environment; no live connection or credential replay was performed.

**Security note:** all UID/PWD values are redacted. The audit documents storage and transformation logic only.
