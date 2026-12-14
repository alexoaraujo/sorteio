Attribute VB_Name = "basContratosADORecuperados"
Option Explicit

' Reconstrucao de metadados, nao fonte original. Nenhuma conexao ou Execute.
' Sorteio.exe blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49.
' Veja ../11_SQL/CONSOLIDACAO_BRANCHES_20261213.md.
Public Type ParametroADORecuperado
    Nome As String
    TipoADO As Integer
    Direcao As Integer
    Tamanho As Long
    TipoVariantInicial As Integer
    VACreateParameter As String
    VACopyback As String
End Type

' Retorna False para VA desconhecido, sem inventar contrato.
' Os arrays retornados preservam a ordem de Append; indices 1..N.
Public Function ObterContratoAuxiliar(ByVal VA As String, _
    ByRef Texto As String, ByRef TipoComando As Integer, _
    ByRef P() As ParametroADORecuperado) As Boolean
    Texto = vbNullString
    TipoComando = 0
    Erase P
    Select Case UCase$(VA)
        Case "004A11E0"
            Texto = "sp_NovaRodada"
            TipoComando = 4
            ReDim P(1 To 2)
            Preencher P(1), "Cd_Rodada", 3, 1, 0, 10, "004A14DB", ""
            Preencher P(2), "Dt_IniSorteio", 135, 1, 0, 10, "004A165D", ""
        Case "004A3230"
            Texto = "UPDATE Programacao SET Situacao = ? WHERE Data = ?"
            TipoComando = 1
            ReDim P(1 To 2)
            Preencher P(1), "Situacao", 16, 1, 0, 2, "004A352E", ""
            Preencher P(2), "Data", 7, 1, 0, 7, "004A36B4", ""
        Case "004A4860"
            Texto = "sp_AtuInfoRodada_Config"
            TipoComando = 4
            ReDim P(1 To 3)
            Preencher P(1), "Data", 7, 3, 0, 7, "004A4B7D", "004A5772"
            Preencher P(2), "Id_Programacao", 3, 3, 4, 3, "004A4D09", "004A58FC"
            Preencher P(3), "Cd_Rodada", 3, 3, 4, 2, "004A4E97", "004A5A88"
        Case "004A5D70"
            Texto = "sp_EfetivaCompraCartelas"
            TipoComando = 4
            ReDim P(1 To 4)
            Preencher P(1), "Cd_Jogador", 3, 1, 4, 3, "004A6084", ""
            Preencher P(2), "Qt", 3, 1, 4, 2, "004A6212", ""
            Preencher P(3), "Fl_VendaAntecipada", 3, 1, 4, 11, "004A63A0", ""
            Preencher P(4), "Fl_ProcessandoPreReserva", 3, 1, 4, 11, "004A653A", ""
        Case "004A9530"
            Texto = "Update Rodadas Set StatusRodada = ?, Fl_Interrompida = ? Where ID_Rodada = ?"
            TipoComando = 1
            ReDim P(1 To 3)
            Preencher P(1), "StatusRodada", 16, 1, 0, 2, "004A982E", ""
            Preencher P(2), "Fl_Interrompida", 3, 1, 0, 11, "004A99B0", ""
            Preencher P(3), "ID_Rodada", 3, 1, 4, 3, "004A9B3C", ""
        Case Else
            Exit Function
    End Select
    ObterContratoAuxiliar = True
End Function

Private Sub Preencher(ByRef P As ParametroADORecuperado, _
    ByVal Nome As String, ByVal Tipo As Integer, ByVal Direcao As Integer, _
    ByVal Tamanho As Long, ByVal VT As Integer, ByVal Criacao As String, _
    ByVal Retorno As String)
    P.Nome = Nome
    P.TipoADO = Tipo
    P.Direcao = Direcao
    P.Tamanho = Tamanho
    P.TipoVariantInicial = VT
    P.VACreateParameter = Criacao
    P.VACopyback = Retorno
End Sub
