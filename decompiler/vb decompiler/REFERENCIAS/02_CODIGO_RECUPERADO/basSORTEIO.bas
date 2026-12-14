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

' REVISAO COMPLEMENTAR DBBINGO-SNAPSHOT-20261213.
' Schema de BolasRodada: Chave int, ID_Rodada int, BolaNum tinyint,
' BolaSorteada tinyint e Fl_Cancelada int; todos NOT NULL. Snapshot nao
' identifica IDENTITY/DEFAULT, PK/FK/indice, trigger ou linhas de dados.
' Leituras recuperadas filtram Fl_Cancelada=0 e usam BolaNum como cursor/
' ordenacao; isso sugere ordinal, mas nao demonstra como e gravado.
' Fl_Cancelar e parametro ADO adInteger com valor inicial Variant Boolean;
' nao presumir mapeamento direto para Fl_Cancelada.
' O inventario SQL nao recuperou corpo de procedure, parametro de
' Chave/BolaNum ou DML. O helper deste repositorio nao e writer.

' REVISAO EXECUTAVEL 2026-12-13 — PROCEDURES AUXILIARES OBSERVADAS.
' O cliente chama, alem de sp_SORTEIO:
'   sp_FinalizaRodada(ID_Rodada) no fluxo de finalizacao;
'   sp_NovaRodada(Cd_Rodada, Dt_IniSorteio);
'   UPDATE Rodadas (StatusRodada, Fl_Interrompida, ID_Rodada);
'   sp_InterrompeRodada(ID_Rodada);
'   sp_RestartaVendaRodada(ID_Rodada);
'   sp_AtuTempoRodada(ID_Rodada);
'   sp_AtuInfoRodada_Config(Data, Id_Programacao, Cd_Rodada);
'   UPDATE Programacao (Situacao, Data).
' Os itens UPDATE sao SQL parametrizado adCmdText; os demais sao contratos ADO, nao corpos SQL.
' O export do Sorteio.exe nao contem T-SQL de implementacao, nem literais
' BolasRodada/BolaNum/Fl_Cancelada na listagem principal. Nenhum writer
' direto em BolasRodada foi recuperado. Este modulo segue placeholder.

' CONSOLIDACAO ENTRE BRANCHES: 004A9530 e 004A3230 sao adCmdText.
' 004A5D70 executa sp_EfetivaCompraCartelas, nao sp_CompraCartelas.
' 004A4860 tem tres InputOutput, com copyback Date/Long/Integer.
' Ver basContratosADO.reconstrucao.bas e ../11_SQL/ADO_AUXILIARES_PARAMETROS.csv.

' REVISAO DA DESMONTAGEM: Main/basSORTEIO aparece no contexto de erro
' em 004ADA8C/004ADA9A, dentro da entrada 004ACC40 exportada em qryBINGO.
' Nao assumir que o arquivo basSORTEIO vazio de corpos indica ausencia de Main.
' O helper de sequencia isolada esta em ../15_SORTEIO_EXE/02_CODIGO/SORTEIO/.
' Nenhuma conexao ou inicializacao de producao foi reconstruida aqui.
