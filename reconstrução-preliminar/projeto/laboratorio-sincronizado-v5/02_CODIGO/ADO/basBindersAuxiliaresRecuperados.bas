Attribute VB_Name = "basBindersAuxiliaresRecuperados"
Option Explicit

' Adaptadores para testes com mocks exclusivamente. Nenhuma instancia ADODB.
' Nao integra o VBP, nao deve receber conexao real. O handler e o Variant
' de retorno de 004A5D70 ainda nao sao reproduzidos.
Private Sub Adicionar(ByVal Cmd As Object, ByVal Nome As String, _
    ByVal Tipo As Long, ByVal Tamanho As Long, ByVal Valor As Variant)
    Dim P As Object
    Set P = Cmd.CreateParameter(Nome, Tipo, 1, Tamanho, Valor)
    Cmd.Parameters.Append P
End Sub

' 004A3230: assinatura nativa Date / Integer ByRef; ordem Append
' Situacao, Data; no reuso ordem Value Data, Situacao.
Public Sub AtualizaSituacaoProgramacaoMock(ByRef Cache As Object, _
    ByVal Fabrica As Object, ByVal ConexaoMock As Object, _
    ByRef Data As Date, ByRef Situacao As Integer)
    Dim RS As Object
    If Cache Is Nothing Then
        Set Cache = Fabrica.NovoComando()
        Set Cache.ActiveConnection = ConexaoMock
        Cache.CommandType = 1
        Cache.CommandText = "UPDATE Programacao SET Situacao = ? WHERE Data = ?"
        Adicionar Cache, "Situacao", 16, 0, Situacao ' 004A352E
        Adicionar Cache, "Data", 7, 0, Data ' 004A36B4
    Else
        Cache.Parameters("Data").Value = Data ' 004A39AC
        Cache.Parameters("Situacao").Value = Situacao ' 004A3B4D
    End If
    Set RS = Cache.Execute(, , -1) ' 004A37C3 / 004A3BEA
    Set RS = Nothing
End Sub

' 004A5D70: o contexto de erro e sp_CompraCartelas; CommandText
' real sp_EfetivaCompraCartelas. Criacao: flags VT_BOOL. Reuso:
' IIf(flag, Integer -1, Integer 0), portanto VT_I2, nao VT_BOOL.
' Este recorte nao recupera o Variant de retorno nem executa compra real.
Public Sub EfetivaCompraCartelasMock(ByRef Cache As Object, _
    ByVal Fabrica As Object, ByVal ConexaoMock As Object, _
    ByRef CdJogador As Long, ByRef Qt As Integer, _
    ByRef VendaAntecipada As Boolean, ByRef ProcessandoPreReserva As Boolean)
    Dim RS As Object
    If Cache Is Nothing Then
        Set Cache = Fabrica.NovoComando()
        Set Cache.ActiveConnection = ConexaoMock
        Cache.CommandType = 4
        Cache.CommandText = "sp_EfetivaCompraCartelas"
        Adicionar Cache, "Cd_Jogador", 3, 4, CdJogador
        Adicionar Cache, "Qt", 3, 4, Qt
        Adicionar Cache, "Fl_VendaAntecipada", 3, 4, VendaAntecipada ' 004A6349
        Adicionar Cache, "Fl_ProcessandoPreReserva", 3, 4, ProcessandoPreReserva ' 004A64E3
    Else
        Cache.Parameters("Cd_Jogador").Value = CdJogador ' 004A6842
        Cache.Parameters("Qt").Value = Qt ' 004A69EF
        Cache.Parameters("Fl_VendaAntecipada").Value = IIf(VendaAntecipada, CInt(-1), CInt(0)) ' 004A6BC1
        Cache.Parameters("Fl_ProcessandoPreReserva").Value = IIf(ProcessandoPreReserva, CInt(-1), CInt(0)) ' 004A6DAA
    End If
    Set RS = Cache.Execute(, , -1) ' 004A6655 / 004A6E5E
    Set RS = Nothing
End Sub

' 004A9530: status I2, flag BOOL, ID I4; cache +68.
Public Sub AtualizaStatusRodadaMock(ByRef Cache As Object, _
    ByVal Fabrica As Object, ByVal ConexaoMock As Object, _
    ByRef StatusRodada As Integer, ByRef FlInterrompida As Boolean, _
    ByRef IDRodada As Long)
    Dim RS As Object
    If Cache Is Nothing Then
        Set Cache = Fabrica.NovoComando()
        Set Cache.ActiveConnection = ConexaoMock
        Cache.CommandType = 1
        Cache.CommandText = "Update Rodadas Set StatusRodada = ?, Fl_Interrompida = ? Where ID_Rodada = ?"
        Adicionar Cache, "StatusRodada", 16, 0, StatusRodada
        Adicionar Cache, "Fl_Interrompida", 3, 0, FlInterrompida
        Adicionar Cache, "ID_Rodada", 3, 4, IDRodada
        Cache.Prepared = True
    Else
        Cache.Parameters("StatusRodada").Value = StatusRodada ' 004A9E87
        Cache.Parameters("Fl_Interrompida").Value = FlInterrompida ' 004AA028
        Cache.Parameters("ID_Rodada").Value = IDRodada ' 004AA1D3
    End If
    Set RS = Cache.Execute(, , -1) ' 004A9CA4 / 004AA270
    Set RS = Nothing
End Sub
