# AUD-953 - Connection15.Execute SQL fragment inventory

**Date:** 2027-01-02  
**Branch:** reconstruction/vb6-source-parser-20261230

## Result

The 17 native receiver-proven Connection15.Execute callsites have been associated with nearby VB6 decompiler statements containing SQL string literals. All 17 have at least one SQL-like literal fragment in the bounded source window.

This is an evidence inventory, not a complete SQL reconstruction. It preserves source line references and candidate fragments in JSON/CSV. It does not infer missing concatenated values, evaluate helper functions, or execute statements.

## Initial findings

- 0047CC08: UPDATE Rodada_Config SET Vl_Cartela = ...
- 004917FB: DELETE FROM Programacao WHERE Data >= ...
- 004B889D and 004D6824: UPDATE Rodada_Config SET Dt_ProxTurno = ...
- 004B94CE: UPDATE Rodadas SET Fl_Interrompida = -1 WHERE ID_Rodada = ...
- 004C2E63 through 004CCF6A: repeated UPDATE Rodadas value/field updates, including Vl_Linha, Vl_Clube, Vl_ReceitaBruta, Vl_Bingo and Vl_Acumulado.
- 004CD6B6: INSERT INTO Rodada_Jogadas ... SELECT ... FROM Rodada_Jogadas ...
- 004CD858: updates Rodada_Config.Vl_Acumulado from Rodadas.
- 004D284F: winner/player query fragments and UPDATE Jogador SET Premios = Premios + ...

## Limits and next work

The fragments can include strings belonging to nearby helper calls or multiple SQL statements before one Execute. They must not be blindly concatenated. The next stage should use native string-building def-use and the exact call argument stack to assign fragments to each Execute argument, recover complete dynamic expressions, and identify table/field dependencies. Keep secrets and runtime values redacted.
