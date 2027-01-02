# AUD-956 ? Final native writer for global BSTR CommandText slot

Date: 2027-01-02

## Result

AUD-955 identified 11 Connection15.Execute CommandText values loaded from global slot 0x004DC094. AUD-956 traces the last native write to that slot before each of those 11 calls.

- 11/11 have a final write through MSVBVM60 __vbaStrMove.
- 10/11 final source values come from __vbaStrCat.
- 1/11 comes from __vbaStrVarMove.
- The helper return is moved from EAX to EDX, the global destination address is loaded into ECX, and __vbaStrMove writes the resulting BSTR pointer to 0x004DC094.
- The Execute call subsequently loads the value from 0x004DC094 and pushes it in the CommandText position.

## Per-callsite final writer

| Execute call | Procedure | Final global store call | Immediate producer | Nearby source candidates |
|---|---|---|---|---|
| 0x0047CC08 | cmdAtualizar_UnknownEvent_9 '47BCB0 | 0x0047CB21 | __vbaStrVarMove | ['Update Rodada_Config  Set Vl_Cartela ='] |
| 0x004C2E63 | Proc_15_27_4C1B80 | 0x004C2DBA | __vbaStrCat | ['From Rodadas Where ID_Rodada =', 'UPDATE Rodadas SET Vl_Linha ='] |
| 0x004C44A9 | Proc_15_28_4C31C0 | 0x004C4400 | __vbaStrCat | ['From Rodadas Where ID_Rodada =', 'UPDATE Rodadas SET Vl_Linha ='] |
| 0x004C5AE9 | Proc_15_29_4C4800 | 0x004C5A40 | __vbaStrCat | ['From Rodadas Where ID_Rodada =', 'UPDATE Rodadas SET Vl_Linha ='] |
| 0x004C7123 | Proc_15_30_4C5E40 | 0x004C707A | __vbaStrCat | ['From Rodadas Where ID_Rodada =', 'UPDATE Rodadas SET Vl_Linha ='] |
| 0x004C88BA | Proc_15_31_4C7480 | 0x004C8811 | __vbaStrCat | ['(Select Qt_Cartelas * Vl_Cartela From Rodadas Where ID_Rodada =', 'From Rodada_Config'] |
| 0x004CA04A | Proc_15_32_4C8C10 | 0x004C9FA1 | __vbaStrCat | ['(Select Qt_Cartelas * Vl_Cartela From Rodadas Where ID_Rodada =', 'From Rodada_Config'] |
| 0x004CB7DA | Proc_15_33_4CA3A0 | 0x004CB731 | __vbaStrCat | ['(Select Qt_Cartelas * Vl_Cartela From Rodadas Where ID_Rodada =', 'From Rodada_Config'] |
| 0x004CCF6A | Proc_15_34_4CBB30 | 0x004CCEC1 | __vbaStrCat | ['(Select Qt_Cartelas * Vl_Cartela From Rodadas Where ID_Rodada =', 'From Rodada_Config'] |
| 0x004CD6B6 | Proc_15_35_4CD2C0 | 0x004CD61E | __vbaStrCat | ['INSERT INTO Rodada_Jogadas (ID_Rodada, Cd_Jogada, Ordem)', 'SELECT'] |
| 0x004CD858 | Proc_15_35_4CD2C0 | 0x004CD7C4 | __vbaStrCat | ['UPDATE Rodada_Config Set Rodada_Config.Vl_Acumulado = Rodadas.Vl_Acumulado', 'FROM Rodada_Config, Rodadas'] |

## Interpretation

This establishes a native producer chain for the shared BSTR pointer slot, rather than merely observing a source-level string nearby. The ten __vbaStrCat results indicate concatenated strings are committed to the shared global slot; the remaining call uses __vbaStrVarMove. The actual concatenation operands and their dynamic runtime values are not fully reconstructed by this audit.

## Limits

- The audit traces the final writer and immediate producer helper, not every operand consumed by that helper.
- AUD-953 fragments remain contextual evidence; fragments are not blindly joined into SQL.
- The four single-push call windows identified in AUD-955 retain their ABI caveat.
- No SQL execution or live COM/database runtime observation was performed.
