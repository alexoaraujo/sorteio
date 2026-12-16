Attribute VB_Name = "LoteC2Probe"
Option Explicit
Private OutputFile As Integer
Private MockTrace As String

Public Sub RegistrarTraceMock(ByVal Evento As String)
    MockTrace = MockTrace & Evento & "|"
End Sub

Private Sub Check(ByVal OK As Boolean, ByVal ID As String)
    If Not OK Then
        Print #OutputFile, "FAIL|" & ID
        Err.Raise 513, "LoteC2Probe", ID
    End If
    Print #OutputFile, "PASS|" & ID
End Sub

Private Sub InvokeBinder(ByVal VA As String, ByRef Cache As Object, ByVal F As clsAdoFabricaMock, ByVal Second As Boolean)
    Dim Conn As Object, Cd As Integer, Id As Long, D As Date, Flag As Boolean
    Cd = 3: Id = 101: D = DateSerial(2020, 1, 2): Flag = False
    If Second Then
        Cd = 7: Id = 202: D = DateSerial(2020, 1, 3): Flag = True
    End If
    Select Case VA
        Case "004A11E0": NovaRodadaRecuperada Cache, F, Conn, Cd, D
        Case "004AA570", "004AAF50", "004AB930": ComandoIDRodadaRecuperado VA, Cache, F, Conn, Id
        Case "004A3EE0": FinalizaRodadaRecuperada Cache, F, Conn, Id
        Case "004A3230": AtualizaSituacaoProgramacaoMock Cache, F, Conn, D, Cd
        Case "004A9530": AtualizaStatusRodadaMock Cache, F, Conn, Cd, Flag, Id
        Case Else: Err.Raise 5
    End Select
End Sub

Private Function ParamsMatch(ByVal C As clsAdoComandoMock, ByVal Names As Variant, ByVal Types As Variant, ByVal Sizes As Variant, ByVal Values As Variant) As Boolean
    Dim i As Long, P As clsAdoParametroMock, V As Variant
    If C.Parameters.Count <> UBound(Names) + 1 Then Exit Function
    For i = 0 To UBound(Names)
        Set P = C.Parameters.Item(i)
        If P.Nome <> Names(i) Or P.TipoADO <> Types(i) Or P.Tamanho <> Sizes(i) Or P.Direcao <> 1 Then Exit Function
        V = P.Value
        If VarType(V) <> VarType(Values(i)) Then Exit Function
        If V <> Values(i) Then Exit Function
    Next i
    ParamsMatch = True
End Function

Private Sub TestBinder(ByVal VA As String, ByVal CommandText As String, ByVal CommandType As Long, ByVal Prepared As Boolean, ByVal Names As Variant, ByVal Types As Variant, ByVal Sizes As Variant, ByVal FirstValues As Variant, ByVal SecondValues As Variant, ByVal ReuseTrace As String)
    Dim F As clsAdoFabricaMock, C As clsAdoComandoMock
    Dim Cache As Object, Original As Object, E As Long, Observed As String
    Set F = New clsAdoFabricaMock
    MockTrace = ""
    InvokeBinder VA, Cache, F, False
    Set Original = Cache
    Set C = Cache
    Check C.CommandText = CommandText And C.CommandType = CommandType And C.Prepared = Prepared, VA & ".metadata"
    Check ParamsMatch(C, Names, Types, Sizes, FirstValues), VA & ".initial-params"
    Check F.TotalCriado = 1 And C.TotalExecute = 1 And (C.ActiveConnection Is Nothing), VA & ".creation"
    MockTrace = ""
    InvokeBinder VA, Cache, F, True
    Observed = MockTrace
    Check (Cache Is Original), VA & ".identity"
    Check ParamsMatch(C, Names, Types, Sizes, SecondValues), VA & ".reuse-params"
    Check Observed = ReuseTrace, VA & ".reuse-order"
    Check F.TotalCriado = 1 And C.TotalExecute = 2, VA & ".reuse-count"
    C.FalharExecute = True
    On Error Resume Next
    Err.Clear
    InvokeBinder VA, Cache, F, True
    E = Err.Number
    Err.Clear
    On Error GoTo 0
    Check E = 5 And F.TotalCriado = 1 And C.TotalExecute = 3 And (Cache Is Original), VA & ".error-no-retry"
End Sub

Public Sub Main()
    On Error GoTo Failed
    Dim Path As String, D1 As Date, D2 As Date, VA As Variant, T As String
    Path = Environ$("SORTEIO_PROBE_OUTPUT")
    If Len(Path) = 0 Then Exit Sub
    OutputFile = FreeFile
    Open Path For Output As #OutputFile
    D1 = DateSerial(2020, 1, 2): D2 = DateSerial(2020, 1, 3)
    TestBinder "004A11E0", "sp_NovaRodada", 4, False, Array("Cd_Rodada", "Dt_IniSorteio"), Array(3, 135), Array(0, 0), Array(CInt(3), D1), Array(CInt(7), D2), "Value:Cd_Rodada:2|Value:Dt_IniSorteio:7|Execute|"
    For Each VA In Array("004AA570", "004AAF50", "004AB930")
        Select Case CStr(VA)
            Case "004AA570": T = "sp_InterrompeRodada"
            Case "004AAF50": T = "sp_RestartaVendaRodada"
            Case "004AB930": T = "sp_AtuTempoRodada"
        End Select
        TestBinder CStr(VA), T, 4, True, Array("ID_Rodada"), Array(3), Array(4), Array(CLng(101)), Array(CLng(202)), "Value:ID_Rodada:3|Execute|"
    Next VA
    TestBinder "004A3EE0", "sp_FinalizaRodada", 4, False, Array("ID_Rodada"), Array(3), Array(4), Array(CLng(101)), Array(CLng(202)), "Value:ID_Rodada:3|Execute|"
    TestBinder "004A3230", "UPDATE Programacao SET Situacao = ? WHERE Data = ?", 1, False, Array("Situacao", "Data"), Array(16, 7), Array(0, 0), Array(CInt(3), D1), Array(CInt(7), D2), "Value:Data:7|Value:Situacao:2|Execute|"
    TestBinder "004A9530", "Update Rodadas Set StatusRodada = ?, Fl_Interrompida = ? Where ID_Rodada = ?", 1, True, Array("StatusRodada", "Fl_Interrompida", "ID_Rodada"), Array(16, 3, 3), Array(0, 0, 4), Array(CInt(3), False, CLng(101)), Array(CInt(7), True, CLng(202)), "Value:StatusRodada:2|Value:Fl_Interrompida:11|Value:ID_Rodada:3|Execute|"
    Print #OutputFile, "LOTE_C2_56_PASS"
    Close #OutputFile
    Exit Sub
Failed:
    On Error Resume Next
    If OutputFile <> 0 Then
        Print #OutputFile, "FAIL|runtime"
        Close #OutputFile
    End If
End Sub
