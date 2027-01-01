# AUD-909 - Proc_15_37_4CFD50: StatusRodada validation and Boolean output

Date: 2027-01-01
Native entry: `004CFD50`, `frmSorteioRandomico.Proc_15_37_4CFD50`.
MethodLinks: form candidate slot `+0x7A4` -> native target `004CFD50` (AUD-726).
Alias `VerRodadaJogoValido`: strongly supported by the procedure's error-context string, but retain the native `Proc_15_*` identifier.

## 1. Database read

The routine clears the first DWORD of the caller's output buffer at `004CFD95` and creates an `ADODB.Recordset` using class descriptor `0041A6EC`. It uses the global connection pointer `004DC0A8`, constructing it with descriptor `00419654` if null.

The Recordset is configured and opened through the ADO interface slots:

- `ActiveConnection` setter `+0x2C` (`004CFE7B`), using global connection `004DC0A8`;
- `CursorLocation` setter `+0xF0` (`004CFED4`) with raw value `3`;
- `CursorType` setter `+0x4C` (`004CFF33`) with raw value `1`;
- `LockType` setter `+0x5C` (`004CFF8C`) with raw value `4`;
- `Source` setter `+0x70` (`004D0012`) with SQL text;
- `Open` `+0xA0` (`004D0108`).

The SQL string is assembled directly in the PE as:

```sql
Select StatusRodada From Rodadas Where ID_Rodada = <arg_C>
```

`arg_C` is read as a 32-bit value and converted with `__vbaStrI4` before concatenation. The routine obtains `Recordset.Fields` (`+0x54` at `004D01FA`), calls `Fields.Item` (`+0x28` at `004D029A`) with literal `StatusRodada`, reads `Field.Value` (`+0x34` at `004D02F7`), converts it with `__vbaI4Var` at `004D0338`, and stores the resulting integer in the containing form field `Me+0x7C` at `004D0345`.

## 2. Validity condition and output

The native comparisons at `004D036E` and `004D0377` implement this inclusive range:

`10 <= Me+0x7C <= 11`

- If the stored `StatusRodada` is 10 or 11, the default output value `0xFFFF` is retained.
- If the value is below 10 or above 11, the routine calls `rtcBeep` twice (`004D0388`, `004D0395`), displays the message `Rodada n?o Iniciada ou Terminada !!!` with title `INFORMAR BOLA SORTEADA` (`rtcMsgBox` at `004D041C`, style argument `0x40`), and sets the output value to zero at `004D0447`.

The output is built as a Variant of type `0x0B` (`VT_BOOL`): `var_98` is assigned `0x0B` and `var_90` receives either `0xFFFF` or `0`; the Variant is moved to the caller-provided `arg_10` buffer at `004D0714` through `004D072B`. The procedure returns zero in EAX and executes `retn 0x0C` at `004D072E`/`004D0740`.

## 3. Alias evidence and Cartela15 separation

The error path copies the literal `VerRodadaJogoValido` at `004D049A` and `frmSorteioRandomico` at `004D04A8`, then calls the common error logger `004D89D0`. Together with the SQL query and Boolean validity result, this strongly supports `VerRodadaJogoValido` as a semantic alias, but it is still not an original VB6 symbol recovered from source.

This body uses ADODB Connection/Recordset/Fields/Field operations. It does not invoke `_ctrlCartela15`, the `Cartela15` control getter `+0x39C`, or the `ctrlCartela15.ocx` DISPIDs. Thus the form MethodLinks slot `+0x7A4` resolves to an ADO status-validation procedure and is not the COM vtable offset `+0x7A4` of `_ctrlCartela15.Inicializa` (AUD-908).

## 4. Limits

- `Me+0x7C` is directly shown receiving the integer `StatusRodada`; this audit does not infer a broader business meaning for the field.
- The accepted numeric range 10..11 is exact in the client code; the business definitions of those status codes require independent database/schema provenance.
- The SQL text is a direct PE string. No live SQL Server, COM activation, OCX execution or application runtime was used.
- `VerRodadaJogoValido` remains a strong alias candidate, not a proven original procedure name.

## Sources

- `D:\Ghidra_Loto\Nova pasta\frmSorteioRandomico.frm`, lines containing `Proc_15_37_4CFD50` / VAs `004CFD50`-`004D0740`.
- AUD-726, AUD-728, AUD-904, AUD-908; ADO TypeLib slot mapping used by AUD-904.
