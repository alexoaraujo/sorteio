Attribute VB_Name = "basQryBingoContratos"
Option Explicit

' Reconstrucao offline; nenhum objeto ADO criado e nenhum SQL executado.
' Identidade por VA do PE original, nao por nome de erro do export.
' TipoComando=0 significa Recordset.Open; nao e CommandTypeEnum recuperado.
' TipoVariantInicial=-1 indica Variant de arg_8 sem subtipo fixo.
Public Type ParametroRecuperado
    Nome As String
    TipoADO As Integer
    Direcao As Integer
    Tamanho As Long
    TipoVariantInicial As Integer
    VACreate As String
    VACopyback As String
End Type

Public Function ObterComando(ByVal VA As String, ByRef Contexto As String, _
    ByRef Texto As String, ByRef TipoComando As Integer, _
    ByRef P() As ParametroRecuperado) As Boolean
    Contexto = vbNullString
    Texto = vbNullString
    TipoComando = 0
    Erase P
    Select Case UCase$(VA)
        Case "0049EF10"
            Contexto = "sp_SORTEIO"
            Texto = "sp_SORTEIO"
            TipoComando = 4
            ReDim P(1 To 7)
            Param P(1), "ID_Rodada", 3, 1, 0, 3, "0049F207", ""
            Param P(2), "BolaSorteada", 17, 1, 0, 17, "0049F387", ""
            Param P(3), "Fl_Cancelar", 3, 1, 0, 11, "0049F509", ""
            Param P(4), "Cd_Jogada", 3, 2, 0, 2, "0049F697", "004A0ABD"
            Param P(5), "Qt_JogadoresParaBater", 3, 2, 0, 2, "0049F819", "004A0C39"
            Param P(6), "Cartela", 200, 2, 255, 8, "0049F99F", "004A0DB9"
            Param P(7), "FimRodada", 3, 2, 0, 11, "0049FB21", "004A0F3A"
        Case "004A11E0"
            Contexto = "sp_NovaRodada"
            Texto = "sp_NovaRodada"
            TipoComando = 4
            ReDim P(1 To 2)
            Param P(1), "Cd_Rodada", 3, 1, 0, 10, "004A14DB", ""
            Param P(2), "Dt_IniSorteio", 135, 1, 0, 10, "004A165D", ""
        Case "004A1DE0"
            Contexto = "Dt_Servidor"
            Texto = "Select getDate() as Dt_Atual"
            TipoComando = 0
        Case "004A25E0"
            Contexto = "rsPausa"
            Texto = "Select Rodadas_Pausadas.*, Usuarios.Apelido as UsuPausa From Rodadas_Pausadas left join Usuarios on " & _
                "Usuarios.Cd_Usuario = Rodadas_Pausadas.Cd_UsuPausa Where ID_Rodada = ?"
            TipoComando = 1
            ReDim P(1 To 1)
            Param P(1), "ID_Rodada", 3, 1, 4, -1, "004A28FA", ""
        Case "004A3230"
            Contexto = "sp_AtualizaSituacaoProgramacao"
            Texto = "UPDATE Programacao SET Situacao = ? WHERE Data = ?"
            TipoComando = 1
            ReDim P(1 To 2)
            Param P(1), "Situacao", 16, 1, 0, 2, "004A352E", ""
            Param P(2), "Data", 7, 1, 0, 7, "004A36B4", ""
        Case "004A3EE0"
            Contexto = "sp_FinalizaRodada"
            Texto = "sp_FinalizaRodada"
            TipoComando = 4
            ReDim P(1 To 1)
            Param P(1), "ID_Rodada", 3, 1, 4, 3, "004A41DC", ""
        Case "004A4860"
            Contexto = "sp_AtuInfoRodada_Config"
            Texto = "sp_AtuInfoRodada_Config"
            TipoComando = 4
            ReDim P(1 To 3)
            Param P(1), "Data", 7, 3, 0, 7, "004A4B7D", "004A5772"
            Param P(2), "Id_Programacao", 3, 3, 4, 3, "004A4D09", "004A58FC"
            Param P(3), "Cd_Rodada", 3, 3, 4, 2, "004A4E97", "004A5A88"
        Case "004A5D70"
            Contexto = "sp_CompraCartelas"
            Texto = "sp_EfetivaCompraCartelas"
            TipoComando = 4
            ReDim P(1 To 4)
            Param P(1), "Cd_Jogador", 3, 1, 4, 3, "004A6084", ""
            Param P(2), "Qt", 3, 1, 4, 2, "004A6212", ""
            Param P(3), "Fl_VendaAntecipada", 3, 1, 4, 11, "004A63A0", ""
            Param P(4), "Fl_ProcessandoPreReserva", 3, 1, 4, 11, "004A653A", ""
        Case "004A7190"
            Contexto = "rsAcompProgramacao"
            Texto = "Select Top 8 ID_Programacao, Convert(varchar(10), Data, 103) + ' ' + Convert(varchar(5), Data, 114) " & _
                "as Dt, TpRodada.Descricao As TipoRodada, Cd_Rodada, Vl_Linha, Vl_Bingo, Fl_HabilitarPreVenda, Fl_Hab" & _
                "ilitarVendaAntecipada, Situacao, StProgramacao.Descricao as DescSituacao From Programacao Prog left " & _
                "join DescTipoRodada TpRodada on TpRodada.Cd_TipoRodada = TipoRodada left join DescSituacaoProgramaca" & _
                "o StProgramacao on StProgramacao.Cd_SituacaoProgramacao = Situacao Where Data > getDate() and Situac" & _
                "ao <> 2 Order BY Data "
            TipoComando = 1
        Case "004A7BA0"
            Contexto = "VerStatusRodada"
            Texto = "Select (Select StatusRodada From Rodadas Where ID_Rodada = ?) as StatusRodada, getDate() as Dt "
            TipoComando = 1
            ReDim P(1 To 1)
            Param P(1), "ID_Rodada", 3, 1, 4, 3, "004A7EAE", ""
        Case "004A8C20"
            Contexto = "rsQtJogadorRodada"
            Texto = "Select Count(Distinct Cd_Jogador) as Qt From Cartelas Where Not Cd_Jogador is Null"
            TipoComando = 1
        Case "004A9530"
            Contexto = "sp_AtuStatusRodada"
            Texto = "Update Rodadas Set StatusRodada = ?, Fl_Interrompida = ? Where ID_Rodada = ?"
            TipoComando = 1
            ReDim P(1 To 3)
            Param P(1), "StatusRodada", 16, 1, 0, 2, "004A982E", ""
            Param P(2), "Fl_Interrompida", 3, 1, 0, 11, "004A99B0", ""
            Param P(3), "ID_Rodada", 3, 1, 4, 3, "004A9B3C", ""
        Case "004AA570"
            Contexto = "sp_InterrompeRodada"
            Texto = "sp_InterrompeRodada"
            TipoComando = 4
            ReDim P(1 To 1)
            Param P(1), "ID_Rodada", 3, 1, 4, 3, "004AA86C", ""
        Case "004AAF50"
            Contexto = "sp_RestartaVendaRodada"
            Texto = "sp_RestartaVendaRodada"
            TipoComando = 4
            ReDim P(1 To 1)
            Param P(1), "ID_Rodada", 3, 1, 4, 3, "004AB24C", ""
        Case "004AB930"
            Contexto = "sp_AtuTempoRodada"
            Texto = "sp_AtuTempoRodada"
            TipoComando = 4
            ReDim P(1 To 1)
            Param P(1), "ID_Rodada", 3, 1, 4, 3, "004ABC2C", ""
        Case "004AC310"
            Contexto = "rsInfoRodadaAtual"
            Texto = "Select Top 1 ID_Rodada, Cd_Rodada, Dt_IniRodada, TipoRodada,  StatusRodada, Vl_Linha, Vl_Bingo, Temp" & _
                "o_Ini_Rodada, Tempo_Fim_Venda From Rodadas Order By ID_Rodada Desc"
            TipoComando = 1

        Case Else
            Exit Function
    End Select
    ObterComando = True
End Function

Private Sub Param(ByRef P As ParametroRecuperado, ByVal Nome As String, _
    ByVal TipoADO As Integer, ByVal Direcao As Integer, ByVal Tamanho As Long, _
    ByVal VT As Integer, ByVal VA As String, ByVal Copyback As String)
    P.Nome = Nome
    P.TipoADO = TipoADO
    P.Direcao = Direcao
    P.Tamanho = Tamanho
    P.TipoVariantInicial = VT
    P.VACreate = VA
    P.VACopyback = Copyback
End Sub
