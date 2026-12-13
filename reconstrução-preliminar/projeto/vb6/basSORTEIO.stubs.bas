' Nomes recuperados de strings/contextos do Sorteio.exe.
' Stubs documentais: NAO sao o fonte VB6 original nem reconstituem
' assinaturas completas. Este arquivo nao esta listado no Project.vbp.
Option Explicit

Public Sub SortearTodasBolas()
    ' "SortearTodasBolas" e recuperado como contexto de erro no VDD;
    ' o corpo nativo associado e Proc_15_20_4BC830 (VA 0x004BC830).
    '
    ' Evidencia x86 (alta confianca):
    '   1. Inicializa o array BSTR em Me+0x90 com os textos "1".."90".
    '   2. Chama rtcRandomize sem argumento explicito.
    '   3. Para i=90 ate 1, calcula j=Fix(i*Rnd())+1.
    '   4. Troca A[i] com A[j] (Fisher-Yates descendente).
    '
    ' O export que mostra Randomize(10)/Rnd(10) exibe VT_ERROR (10) e
    ' DISP_E_PARAMNOTFOUND: nao existe seed literal 10 demonstrada.
    ' A implementacao funcional de referencia esta em
    ' basSORTEIO.reconstrucao.bas; nao e o corpo original.
End Sub

Public Sub SortearBola()
    ' Contexto de erro associado a Proc_15_38_4D0750 (VA 0x004D0750).
    ' Evidencia x86:
    '   - incrementa QtBolaSorteada em Me+0x9C;
    '   - le A[QtBolaSorteada] do array em Me+0x90;
    '   - grava o BSTR em NBolaAtual em Me+0xA0;
    '   - converte NBolaAtual para UI1 e chama o binder em 0x004D13CF.
    '
    ' O destino do call e Proc_11_0_49EF10 / qryBINGO, cujo CommandText
    ' e "sp_SORTEIO". Fl_Cancelar recebe zero no caminho normal observado.
    ' O corpo completo de SortearBola em VB6 e sua assinatura original
    ' continuam nao recuperados.
End Sub

Public Sub SortearBolaOLD()
    ' Apenas contexto de erro/string observado; nao prova um corpo ativo.
    ' sp_BolaSorteada e rsqryVerBolaSorteada continuam referencias binarias
    ' sem call site confirmado neste fluxo.
End Sub

Public Sub IniciaRodada()
    ' NOME RECUPERADO. Assinatura e corpo nao recuperados.
End Sub

Public Sub ProcessaPreReserva()
    ' NOME RECUPERADO. Assinatura e corpo nao recuperados.
End Sub

Public Sub CalcValores()
    ' NOME RECUPERADO. Assinatura e corpo nao recuperados.
End Sub

Public Sub FinalizarVenda()
    ' NOME RECUPERADO. Assinatura e corpo nao recuperados.
End Sub

Public Sub IniciarJogo()
    ' NOME RECUPERADO. Assinatura e corpo nao recuperados.
End Sub

Public Sub AchaJogoRodadaAtual()
    ' NOME RECUPERADO. Assinatura e corpo nao recuperados.
End Sub

Public Sub FinalizarRodada()
    ' NOME RECUPERADO. Assinatura e corpo nao recuperados.
End Sub

Public Sub AtuInfoRodada()
    ' NOME RECUPERADO. Assinatura e corpo nao recuperados.
End Sub

' REVISAO DE AUDITORIA 2026-12-13 — CONTRATOS E FRONTEIRAS.
' Consumidor / persistencia:
'   Proc_15_38_4D0750 incrementa QtBolaSorteada antes de ler A[n],
'   copia o BSTR para NBolaAtual e converte para UI1.
'   O call site 0x004D13CF chama Proc_11_0_49EF10 (qryBINGO), que
'   executa sp_SORTEIO: ID_Rodada, BolaSorteada, Fl_Cancelar (Input);
'   Cd_Jogada, Qt_JogadoresParaBater, Cartela(255), FimRodada (Output).
'   O binder faz readback e copyback dos quatro Outputs para ByRef.
'   Fl_Cancelar e adInteger com valor inicial VT_BOOL; FimRodada e
'   adInteger Output consumido como boolean; Cartela e adVarChar(255).
'
' Finalizacao:
'   FimRodada nao-zero no consumidor leva por dispatch indireto
'   (vtable +0x7B0 / thunk 0x00417CA5) a Proc_15_40_4D1D50.
'   A rotina chama o binder VA 0x004A3EE0 para sp_FinalizaRodada,
'   com ID_Rodada adInteger Input; Execute em 0x004A42EB/0x004A4569.
'   Depois consulta GanhadoresRodada com LEFT JOIN Jogador/CadFranquia
'   e atualiza Jogador.Premios por SQL dinamico no cliente.
'
' Limites obrigatorios: nao foi recuperado o corpo T-SQL de sp_SORTEIO,
' sp_FinalizaRodada ou sp_BolaSorteada. Nao ha prova de INSERT/UPDATE em
' BolasRodada, geracao de Chave/BolaNum, transacao/rollback ou idempotencia.
' As rotinas abaixo sao stubs de documentacao, nao implementacoes.

' REVISAO COMPLEMENTAR DBBINGO-SNAPSHOT-20261213 — PERSISTENCIA.
' Snapshot metadata-only: nao contem linhas, definicoes T-SQL de
' sp_SORTEIO/sp_FinalizaRodada, triggers ou dependencias. BolasRodada
' possui cinco campos NOT NULL (Chave int, ID_Rodada int, BolaNum
' tinyint, BolaSorteada tinyint, Fl_Cancelada int), sem IDENTITY/DEFAULT
' ou PK/FK/indice identificados no inventario.
' SQL cliente recuperado contem somente leitores conhecidos de
' BolasRodada: TOP 1 por BolaNum/cursor, busca por BolaSorteada e
' acompanhamento ordenado por BolaNum. Nenhum writer direto foi localizado.
' A query TOP 1 usa BolaNum > cursor e ORDER BY BolaNum DESC; nao assumir
' que isso define a regra de alocacao do proximo ordinal.
' Fl_Cancelar e adInteger com valor inicial VT_BOOL; Fl_Cancelada e
' int NOT NULL. A conversao e os efeitos dependem do corpo T-SQL ausente.
' Sem dados/procedure nao ha como inferir Chave, BolaNum, cancelamento,
' rollback, atomicidade, concorrencia ou idempotencia.

' REVISAO EXECUTAVEL 2026-12-13 — AUXILIARES E LIMITES.
' Call sites adicionais no Sorteio.exe:
'   0x004CE92D -> UPDATE Rodadas (StatusRodada, Fl_Interrompida,
'       ID_Rodada); 0x004B0D9A -> sp_InterrompeRodada(ID_Rodada);
'   0x004BBF3B -> sp_RestartaVendaRodada(ID_Rodada);
'   0x004B9AE4 -> sp_AtuTempoRodada(ID_Rodada);
'   0x004BABF2 -> sp_NovaRodada(Cd_Rodada, Dt_IniSorteio);
'   0x004D5F47/0x004D6E29 -> sp_AtuInfoRodada_Config.
' 004A9530: adCmdText; StatusRodada vem de arg_8 (VT_I2), nao constante.
' 004A3230: UPDATE Programacao adCmdText; 004A5D70: sp_EfetivaCompraCartelas.
' Esses sao contratos e chamadas ADO, nao corpos de procedures.
' sp_BolaSorteada aparece apenas como string no binario; sem call site
' confirmado. Nao atribuir a ela a persistencia por bola.
' A listagem Sorteio/decompile/Sorteio.bas nao contem corpo de
' sp_SORTEIO/sp_FinalizaRodada, nem DML textual em BolasRodada.
