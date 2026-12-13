' REVISAO DE AUDITORIA 2026-12-13 — FONTE ORIGINAL NAO RECUPERADO.
' Evidencia correlacionada com docs/audit (branch audit/sorteio-readonly-20261212):
' - Proc_15_20_4BC830: inicializa BSTR 1..90 e Fisher-Yates descendente;
'   j = Fix(i * Rnd()) + 1, i = 90..1; Randomize/Rnd sem argumento.
' - Proc_15_38_4D0750: QtBolaSorteada++ e consome A[QtBolaSorteada].
' - Chama qryBINGO/sp_SORTEIO por bola; 3 Input e 4 Output ADO.
' - Outputs sao copiados para os argumentos ByRef pelo binder.
' - Finalizacao: FimRodada encaminha a Proc_15_40_4D1D50; chama
'   sp_FinalizaRodada(ID_Rodada), consulta GanhadoresRodada e atualiza
'   Jogador.Premios no cliente.
' LIMITES: corpo T-SQL de sp_SORTEIO/sp_FinalizaRodada e writer de
' BolasRodada nao recuperados. Nao inferir INSERT, Chave, BolaNum,
' transacao, rollback ou idempotencia. Este modulo permanece placeholder.
' Implementacao de referencia isolada: basSORTEIO.reconstrucao.bas.
' Stubs documentais: basSORTEIO.stubs.bas.
Option Explicit
