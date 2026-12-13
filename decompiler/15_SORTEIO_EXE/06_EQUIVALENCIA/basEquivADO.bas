Attribute VB_Name = "basEquivADO"
Option Explicit

' Testes dos recortes, com valores sinteticos. Nao cria ADODB.
Public Sub TestarAdoCopybacksMock()
    Dim C As clsAdoComandoMock, P As clsAdoParametroMock
    Dim J As Integer, Q As Integer, T As String, F As Boolean
    Dim D As Date, Id As Long, Cd As Integer, E As Long
    Dim R As Date
    Set C = New clsAdoComandoMock
    Set P = C.CreateParameter("Cd_Jogada", 3, 2, 0, CLng(7))
    C.Parameters.Append P
    Set P = C.CreateParameter("Qt_JogadoresParaBater", 3, 2, 0, CLng(12))
    C.Parameters.Append P
    Set P = C.CreateParameter("Cartela", 200, 2, 255, "SYNTHETIC")
    C.Parameters.Append P
    Set P = C.CreateParameter("FimRodada", 3, 2, 0, CLng(-1))
    C.Parameters.Append P
    Call Verificar((C.Parameters.Count = 4), "ado:out-count")
    Call Verificar((C.Parameters.Item(2).Tamanho = 255), "ado:out-size")
    Call Verificar((C.Parameters.Item(0).Direcao = 2), "ado:out-direction")
    Call CopiarSaidasSpSorteio(C.Parameters.Item(0).Value, C.Parameters.Item(1).Value, _
        C.Parameters.Item(2).Value, C.Parameters.Item(3).Value, J, Q, T, F)
    Call Verificar((J = 7 And Q = 12 And T = "SYNTHETIC" And F), "ado:four-copybacks")
    ' Segundo argumento falha: o primeiro ja foi gravado.
    J = 0: Q = 99: T = "BEFORE": F = True
    On Error Resume Next
    Err.Clear
    Call CopiarSaidasSpSorteio(CLng(8), CLng(32768), "AFTER", False, J, Q, T, F)
    E = Err.Number
    Err.Clear
    On Error GoTo 0
    Call Verificar((E = 6), "ado:i2-overflow")
    Call Verificar((J = 8 And Q = 99 And T = "BEFORE" And F), "ado:partial-copyback")
    ' Null deve falhar na conversao de String, nao ser substituido por vazio.
    On Error Resume Next
    Err.Clear
    Call CopiarSaidasSpSorteio(CInt(1), CInt(2), Null, False, J, Q, T, F)
    E = Err.Number
    Err.Clear
    On Error GoTo 0
    Call Verificar((E = 94), "ado:null-string")
    Call Verificar((J = 1 And Q = 2 And T = "BEFORE" And F), "ado:null-partial")
    R = DateSerial(2026, 12, 13) + TimeSerial(12, 30, 0)
    Set C = New clsAdoComandoMock
    Set P = C.CreateParameter("Data", 7, 3, 0, R)
    C.Parameters.Append P
    Set P = C.CreateParameter("Id_Programacao", 3, 3, 4, CLng(65536))
    C.Parameters.Append P
    Set P = C.CreateParameter("Cd_Rodada", 3, 3, 4, CInt(4))
    C.Parameters.Append P
    Call Verificar((C.Parameters.Count = 3 And C.Parameters.Item(0).Direcao = 3), "ado:inout-count")
    Call Verificar((VarType(C.Parameters.Item(0).Value) = vbDate), "ado:date-type")
    Call CopiarSaidasAtuInfoRodadaConfig(C.Parameters.Item(0).Value, _
        C.Parameters.Item(1).Value, C.Parameters.Item(2).Value, D, Id, Cd)
    Call Verificar((D = R And Id = 65536 And Cd = 4), "ado:three-copybacks")
    Cd = 9
    On Error Resume Next
    Err.Clear
    Call CopiarSaidasAtuInfoRodadaConfig(DateAdd("n", 1, R), CLng(17), CLng(32768), D, Id, Cd)
    E = Err.Number
    Err.Clear
    On Error GoTo 0
    Call Verificar((E = 6 And D = DateAdd("n", 1, R) And Id = 17 And Cd = 9), "ado:inout-partial")
    ' Reemissao do codigo, nao do dialogo nem de Resume nativo.
    On Error Resume Next
    Err.Clear
    ReemitirErroOriginal 6
    E = Err.Number
    Err.Clear
    On Error GoTo 0
    Call Verificar((E = 6), "guard:raise-number")
    Call Verificar((DespachoVBGuard(3) = "Err.Raise Err.Number"), "guard:3")
    Call Verificar((DespachoVBGuard(4) = "__vbaResume(-2)"), "guard:4")
    Call Verificar((DespachoVBGuard(5) = "__vbaResume(-1)"), "guard:5")
    Call Verificar((DespachoVBGuard(0) = "epilogo"), "guard:unknown")
End Sub

Public Sub TestarAdoCacheMock()
    Dim Fabrica As clsAdoFabricaMock
    Dim Cache As Object, Original As Object, Conexao As Object
    Dim C As clsAdoComandoMock, P As clsAdoParametroMock
    Dim Jogador As Long, Qt As Integer, A As Boolean, B As Boolean, E As Long
    Set Fabrica = New clsAdoFabricaMock
    ' Conexao permanece Nothing; mock jamais abre conexao.
    Jogador = 1: Qt = 2: A = True: B = False
    LimparTraceMock
    EfetivaCompraCartelasMock Cache, Fabrica, Conexao, Jogador, Qt, A, B
    Set Original = Cache
    Set C = Cache
    Call Verificar((Fabrica.TotalCriado = 1 And C.TotalExecute = 1), "cache:create")
    Call Verificar((C.Parameters.Count = 4 And C.CommandType = 4), "cache:contract")
    Set P = C.Parameters.Item("Fl_VendaAntecipada")
    Call Verificar((VarType(P.Value) = vbBoolean And P.Value = True), "cache:create-bool")
    Call Verificar((C.Parameters.Item(3).Nome = "Fl_ProcessandoPreReserva"), "cache:append-order")
    Jogador = 3: Qt = 4: A = False: B = True
    LimparTraceMock
    EfetivaCompraCartelasMock Cache, Fabrica, Conexao, Jogador, Qt, A, B
    Call Verificar((Cache Is Original), "cache:identity")
    Call Verificar((Fabrica.TotalCriado = 1 And C.TotalExecute = 2), "cache:reuse")
    Call Verificar((TraceMock() = "Value:Cd_Jogador:3|Value:Qt:2|" & _
        "Value:Fl_VendaAntecipada:2|Value:Fl_ProcessandoPreReserva:2|Execute|"), "cache:reuse-order-types")
    Call Verificar((VarType(P.Value) = vbInteger And P.Value = 0), "cache:reuse-i2")
    Call Verificar((C.Parameters.Item(3).Value = -1), "cache:reuse-true")
    C.FalharExecute = True
    On Error Resume Next
    Err.Clear
    EfetivaCompraCartelasMock Cache, Fabrica, Conexao, Jogador, Qt, A, B
    E = Err.Number
    Err.Clear
    On Error GoTo 0
    Call Verificar((E = 5), "cache:execute-error")
    Call Verificar((C.TotalExecute = 3 And Fabrica.TotalCriado = 1), "cache:no-auto-retry")
    Call Verificar((Cache Is Original), "cache:identity-after-error")
End Sub
