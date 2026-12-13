Attribute VB_Name = "basEquivRecordset"
Option Explicit

' Fixtures sinteticas; nenhum provider ou banco.
Private Function Linha(ByVal Nome As String, ByVal Valor As Variant) As clsAdoFieldsMock
    Dim F As clsAdoFieldsMock
    Set F = New clsAdoFieldsMock
    F.Adicionar Nome, Valor
    Set Linha = F
End Function

Public Sub TestarRecordsetMock()
    Dim R As clsAdoRecordsetMock, C As clsAdoRecordsetMock
    Dim F As clsAdoFieldsMock, E As Long
    Set R = New clsAdoRecordsetMock
    R.Open "fixture", , -1, -1, -1
    Call Verificar((R.BOF And R.EOF), "rs:empty")
    On Error Resume Next
    Err.Clear
    Set F = R.Fields
    E = Err.Number
    Err.Clear
    On Error GoTo 0
    Call Verificar((E = 5), "rs:empty-field-error")
    Set R = New clsAdoRecordsetMock
    R.AdicionarLinha Linha("N", CLng(1))
    R.AdicionarLinha Linha("N", Null)
    R.Open "fixture", , -1, -1, -1
    Call Verificar((Not R.BOF And Not R.EOF), "rs:position")
    Call Verificar((R.Fields.Item(0).Value = 1), "rs:zero-index")
    Set C = R.Clone(-1)
    Call Verificar((Not (C Is R)), "rs:clone-identity")
    C.MoveNext
    Call Verificar((IsNull(C.Fields.Item("N").Value)), "rs:null")
    Call Verificar((R.Fields.Item("N").Value = 1), "rs:independent-cursor")
    C.MoveNext
    Call Verificar((C.EOF And Not R.EOF), "rs:clone-eof")
    C.Requery -1
    Call Verificar((C.Fields.Item("N").Value = 1), "rs:requery-position")
    Call Verificar((R.TotalClone = 1 And C.TotalRequery = 1), "rs:counters")
End Sub

Public Sub TestarBindersConsultaMock()
    Dim F As clsAdoFabricaMock, R As clsAdoRecordsetMock
    Dim L As clsAdoFieldsMock, P As clsAdoFieldMock
    Dim Cmd As Object, RS As Object, Ret As Object, Conn As Object
    Dim A As Object, ID As Long, IDV As Variant, D As Date, D0 As Date
    Dim Status As Long, E As Long, VA As Variant
    Set F = New clsAdoFabricaMock
    Set R = New clsAdoRecordsetMock
    D0 = DateSerial(2026, 12, 13)
    R.AdicionarLinha Linha("Dt_Atual", D0)
    Set F.ProximoRecordset = R
    Call Verificar((DtServidorCacheRecuperado(RS, F, Conn) = D0), "query:date")
    Call Verificar((R.CursorLocation = 2 And R.CursorType = 0 And R.LockType = 1), "query:date-cursors")
    Call Verificar((F.TotalCriado = 0 And F.TotalRecordsets = 1), "query:date-no-command")
    Call Verificar((DtServidorCacheRecuperado(RS, F, Conn) = D0 And R.TotalRequery = 1), "query:date-reuse")
    Set RS = Nothing
    Set R = New clsAdoRecordsetMock
    R.AdicionarLinha Linha("N", CLng(7))
    Set F.ProximoRecordset = R
    IDV = CLng(1)
    Set Ret = RsPausaCacheRecuperado(Cmd, RS, F, Conn, IDV)
    Call Verificar((Not (Ret Is RS)), "query:pause-clone")
    Call Verificar((R.TotalClone = 1 And R.TotalOpen = 1), "query:pause-first")
    Set A = Cmd
    IDV = CLng(2)
    Set Ret = RsPausaCacheRecuperado(Cmd, RS, F, Conn, IDV)
    Call Verificar((Cmd Is A), "query:pause-command-cache")
    Call Verificar((R.TotalClone = 2 And R.TotalRequery = 1), "query:pause-reuse")
    Call Verificar((Cmd.Parameters("ID_Rodada").Value = 2), "query:pause-parameter")
    Set RS = Nothing: Set Cmd = Nothing
    Set R = New clsAdoRecordsetMock
    Set L = Linha("Dt", D0)
    L.Adicionar "StatusRodada", Null
    R.AdicionarLinha L
    Set F.ProximoRecordset = R
    ID = 3
    Status = VerStatusRodadaCacheRecuperado(Cmd, RS, F, Conn, ID, D)
    Call Verificar((Status = -1 And D = D0), "query:status-null")
    Set P = L.Item("StatusRodada")
    P.Value = CLng(12)
    Status = VerStatusRodadaCacheRecuperado(Cmd, RS, F, Conn, ID, D)
    Call Verificar((Status = 12 And R.TotalRequery = 1), "query:status-reuse")
    P.FalharLeitura = True
    D = 0
    On Error Resume Next
    Err.Clear
    Status = VerStatusRodadaCacheRecuperado(Cmd, RS, F, Conn, ID, D)
    E = Err.Number
    Err.Clear
    On Error GoTo 0
    Call Verificar((E = 5 And D = D0), "query:status-partial-date")
    For Each VA In Array("004A7190", "004A8C20", "004AC310")
        Set RS = Nothing: Set Cmd = Nothing
        Set Ret = RsConsultaSemParametroRecuperada(CStr(VA), Cmd, RS, F, Conn)
        Call Verificar((Ret Is RS), "query:identity-" & CStr(VA))
        Set R = RS
        Set A = Cmd
        Set Ret = RsConsultaSemParametroRecuperada(CStr(VA), Cmd, RS, F, Conn)
        Call Verificar((Ret Is RS And Cmd Is A And R.TotalRequery = 1), "query:reuse-" & CStr(VA))
    Next VA
    R.FalharRequery = True
    On Error Resume Next
    Err.Clear
    Set Ret = RsConsultaSemParametroRecuperada("004AC310", Cmd, RS, F, Conn)
    E = Err.Number
    Err.Clear
    On Error GoTo 0
    Call Verificar((E = 5 And R.TotalRequery = 2), "query:requery-error")
End Sub
