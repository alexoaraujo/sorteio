# AUD-980 — sp_BolaSorteada / qryInserirGanhadorRodada versus binder manual sp_SORTEIO

Data: 2027-01-02
Branch de trabalho: reconstruction/vb6-source-parser-20261230
PE SHA-256: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3
DSX SHA-1: cb29b8f2043ce0500117d80394c4c1df02243f5a

## 1. DSX contracts

sp_BolaSorteada (CommDispId 0x3F9) is a stored procedure command for dbo.sp_BolaSorteada with four serialized parameters: RETURN_VALUE (Direction 4/type 3), Id_Rodada (1/3), @BolaSorteada (1/17), Cancelar (1/3). No native CommDispId callsite or manual CommandText with this stored procedure name was found.

qryInserirGanhadorRodada (CommDispId 0x4E4) is SQL Text:

Insert Into GanhadoresRodada (ID_Rodada, Cd_Jogada, Cd_Jogador, Cd_Cartela) VALUES (?,?,?,?)

Its four parameter records are generic Param1..Param4, all Direction 1/type 3/raw size 4. No native CommDispId callsite, exact manual SQL literal, or matching ADO CommandText was found in the scanned client corpus.

## 2. Manual sp_SORTEIO binder

The client has a separate manual ADO Command binder at 0049EF10:

- CommandType 4 (stored procedure), CommandText sp_SORTEIO, cache Command at 004DC138+0x00.
- Seven parameters: ID_Rodada, BolaSorteada, Fl_Cancelar, Cd_Jogada, Qt_JogadoresParaBater, Cartela, FimRodada.
- First three inputs: ADO types 3,17,3 and Direction 1.
- Four outputs: Cd_Jogada (type 3/Direction 2), Qt_JogadoresParaBater (3/2), Cartela (200/2), FimRodada (3/2).
- Execute sites 0049FC95 and 004A08EB.

The native caller is procedure entry 004D0750, callsite 004D13CF. It passes Me+0x70 as ID_Rodada, local var_EC as BolaSorteada, local var_F0 as Fl_Cancelar; outputs copy back to var_30, var_28, var_24 and var_2C. The FimRodada output controls the timer path: zero reactivates timer at 004D1789; nonzero branches to +0x7B0 at 004D17E5 (AUD-REVISAO_TIMER_FLUXOS).

## 3. Comparison and classification

The first three input parameters of DSX sp_BolaSorteada and manual sp_SORTEIO match by order, direction and ADO type:

- Id_Rodada ↔ ID_Rodada: type 3/Input;
- @BolaSorteada ↔ BolaSorteada: type 17/Input;
- Cancelar ↔ Fl_Cancelar: type 3/Input.

However, the stored procedure names differ (dbo.sp_BolaSorteada versus sp_SORTEIO), DSX includes a ReturnValue not present in the manual binder, and the manual binder adds four output parameters. This is a plausible workflow/semantic neighbor, not evidence that DSX command 0x3F9 is invoked or that the two server procedures are equivalent.

The DSX INSERT qryInserirGanhadorRodada is also not directly corroborated by the sp_SORTEIO binder. The server-side body of sp_SORTEIO could write GanhadoresRodada, but no T-SQL body was recovered. The native client listing shows a later SELECT from GanhadoresRodada (004D217A) and UPDATE Jogador SET Premios (004D2586), not a client-side INSERT into GanhadoresRodada. A separate INSERT into Rodada_EmailGanhador at 004B5696 targets a different table.

Therefore neither DSX command is removed from the 16-command residual matrix. Keep sp_SORTEIO as a distinct, confirmed manual binder with similar inputs, and keep qryInserirGanhadorRodada as no-callsite.

## 4. Next evidence needed

1. Authoritative T-SQL source/body for dbo.sp_BolaSorteada and sp_SORTEIO to test whether they share server-side effects.
2. Native caller/event for qryInserirGanhadorRodada or an exact manual SQL/CommandText path.
3. Resolve Param1..Param4 only from a native binder/caller; SQL column order alone supports ordinal targets, not original parameter names.

## 5. Limitations

No stored procedure body, server schema, or database runtime was available. No SQL or COM was executed. Similar parameter tuples do not establish procedure identity or equivalence. The disassembly listing is not original VB6 source.
