Attribute VB_Name = "basEquivMain"
Option Explicit
Private F As Integer
Private Total As Long, Falhas As Long, InicioSuite As Long
Private NomeSuite As String, RegistroMock As String
Public Sub Verificar(ByVal Condicao As Boolean, ByVal ID As String)
    Total = Total + 1
    If Condicao Then
        Print #F, "PASS|" & NomeSuite & "|" & ID
    Else
        Falhas = Falhas + 1
        Print #F, "FAIL|" & NomeSuite & "|" & ID
    End If
End Sub
Public Sub RegistrarTraceMock(ByVal Evento As String)
    RegistroMock = RegistroMock & Evento & "|"
End Sub
Public Sub LimparTraceMock()
    RegistroMock = vbNullString
End Sub
Public Function TraceMock() As String
    TraceMock = RegistroMock
End Function
Public Sub Main()
    F = FreeFile
    Open App.Path & "\equivalencia.log" For Output As #F
    Print #F, "MODE=RECONSTRUCTION_REGRESSION_ONLY"
    Print #F, "DECIMAL_SAMPLE=" & CStr(1.5)
    Print #F, "DATE_SAMPLE=" & CStr(DateSerial(2026, 12, 13))
    Suite1
    Suite2
    Suite3
    Suite4
    Suite5
    Suite6
    Suite7
    Suite8
    Suite9
    Suite10
    Suite11
    Suite12
    Suite13
    Suite14
    Suite15
    Suite16
    Suite17
    Suite18
    Suite19
    Suite20
    Suite21
    Suite22
    Suite23
    Suite24
    Suite25
    Suite26
    Suite27
    Suite28
    Suite29
    Suite30
    Suite31
    Print #F, "TOTAL=" & CStr(Total)
    Print #F, "FAILURES=" & CStr(Falhas)
    If Falhas = 0 And Total = 1470 Then
        Print #F, "RESULT=PASS"
    Else
        Print #F, "RESULT=FAIL"
    End If
    Close #F
End Sub
Private Sub Suite1()
    On Error GoTo Falhou
    NomeSuite = "TestarCacheVBGuardEventos"
    InicioSuite = Total
    TestarCacheVBGuardEventos
    If Total - InicioSuite <> 24 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite2()
    On Error GoTo Falhou
    NomeSuite = "TestarOitoCalcValores"
    InicioSuite = Total
    TestarOitoCalcValores
    If Total - InicioSuite <> 40 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite3()
    On Error GoTo Falhou
    NomeSuite = "TestarCicloMetadados"
    InicioSuite = Total
    TestarCicloMetadados
    If Total - InicioSuite <> 76 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite4()
    On Error GoTo Falhou
    NomeSuite = "TestarEventosVisuaisRecuperados"
    InicioSuite = Total
    TestarEventosVisuaisRecuperados
    If Total - InicioSuite <> 30 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite5()
    On Error GoTo Falhou
    NomeSuite = "TestarMontagemFinalizacao"
    InicioSuite = Total
    TestarMontagemFinalizacao
    If Total - InicioSuite <> 5 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite6()
    On Error GoTo Falhou
    NomeSuite = "TestarProgramacaoAuxiliares"
    InicioSuite = Total
    TestarProgramacaoAuxiliares
    If Total - InicioSuite <> 30 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite7()
    On Error GoTo Falhou
    NomeSuite = "TestarCaminhosRecuperados"
    InicioSuite = Total
    TestarCaminhosRecuperados
    If Total - InicioSuite <> 23 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite8()
    On Error GoTo Falhou
    NomeSuite = "TestarEstadoRelogioMock"
    InicioSuite = Total
    TestarEstadoRelogioMock
    If Total - InicioSuite <> 14 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite9()
    On Error GoTo Falhou
    NomeSuite = "TestarAdoCopybacksMock"
    InicioSuite = Total
    TestarAdoCopybacksMock
    If Total - InicioSuite <> 17 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite10()
    On Error GoTo Falhou
    NomeSuite = "TestarAdoCacheMock"
    InicioSuite = Total
    TestarAdoCacheMock
    If Total - InicioSuite <> 12 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite11()
    On Error GoTo Falhou
    NomeSuite = "TestarFluxoFormularioContrato"
    InicioSuite = Total
    TestarFluxoFormularioContrato
    If Total - InicioSuite <> 11 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite12()
    On Error GoTo Falhou
    NomeSuite = "TestarRecordsetMock"
    InicioSuite = Total
    TestarRecordsetMock
    If Total - InicioSuite <> 10 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite13()
    On Error GoTo Falhou
    NomeSuite = "TestarBindersConsultaMock"
    InicioSuite = Total
    TestarBindersConsultaMock
    If Total - InicioSuite <> 19 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite14()
    On Error GoTo Falhou
    NomeSuite = "TestarRuntimeProbes"
    InicioSuite = Total
    TestarRuntimeProbes
    If Total - InicioSuite <> 3 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite15()
    On Error GoTo Falhou
    NomeSuite = "TestarFormulariosAux"
    InicioSuite = Total
    TestarFormulariosAux
    If Total - InicioSuite <> 28 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite16()
    On Error GoTo Falhou
    NomeSuite = "TestarVisuaisDiagnostico"
    InicioSuite = Total
    TestarVisuaisDiagnostico
    If Total - InicioSuite <> 16 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite17()
    On Error GoTo Falhou
    NomeSuite = "TestarRotinasBingo"
    InicioSuite = Total
    TestarRotinasBingo
    If Total - InicioSuite <> 23 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite18()
    On Error GoTo Falhou
    NomeSuite = "TestarFrmVBGuard"
    InicioSuite = Total
    TestarFrmVBGuard
    If Total - InicioSuite <> 23 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite19()
    On Error GoTo Falhou
    NomeSuite = "TestarVBGuardCOM"
    InicioSuite = Total
    TestarVBGuardCOM
    If Total - InicioSuite <> 15 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite20()
    On Error GoTo Falhou
    NomeSuite = "TestarObjectInfo"
    InicioSuite = Total
    TestarObjectInfo
    If Total - InicioSuite <> 24 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite21()
    On Error GoTo Falhou
    NomeSuite = "TestarControlesCompletos"
    InicioSuite = Total
    TestarControlesCompletos
    If Total - InicioSuite <> 116 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite22()
    On Error GoTo Falhou
    NomeSuite = "TestarTDBInputs"
    InicioSuite = Total
    TestarTDBInputs
    If Total - InicioSuite <> 39 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite23()
    On Error GoTo Falhou
    NomeSuite = "TestarTimerValores"
    InicioSuite = Total
    TestarTimerValores
    If Total - InicioSuite <> 23 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite24()
    On Error GoTo Falhou
    NomeSuite = "TestarTimerFluxo"
    InicioSuite = Total
    TestarTimerFluxo
    If Total - InicioSuite <> 40 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite25()
    On Error GoTo Falhou
    NomeSuite = "TestarPredicadosAdo"
    InicioSuite = Total
    TestarPredicadosAdo
    If Total - InicioSuite <> 43 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite26()
    On Error GoTo Falhou
    NomeSuite = "TestarMethodLinks"
    InicioSuite = Total
    TestarMethodLinks
    If Total - InicioSuite <> 67 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite27()
    On Error GoTo Falhou
    NomeSuite = "TestarAgendaLinks"
    InicioSuite = Total
    TestarAgendaLinks
    If Total - InicioSuite <> 45 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite28()
    On Error GoTo Falhou
    NomeSuite = "TestarPropriedadesAgenda"
    InicioSuite = Total
    TestarPropriedadesAgenda
    If Total - InicioSuite <> 67 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite29()
    On Error GoTo Falhou
    NomeSuite = "TestarVendaVisual"
    InicioSuite = Total
    TestarVendaVisual
    If Total - InicioSuite <> 61 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite30()
    On Error GoTo Falhou
    NomeSuite = "TestarDsxCatalogo"
    InicioSuite = Total
    TestarDsxCatalogo
    If Total - InicioSuite <> 501 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub

Private Sub Suite31()
    On Error GoTo Falhou
    NomeSuite = "TestarAbreRsGrid"
    InicioSuite = Total
    TestarAbreRsGrid
    If Total - InicioSuite <> 25 Then
        Falhas = Falhas + 1
        Print #F, "COUNT_MISMATCH|" & NomeSuite
    End If
    Exit Sub
Falhou:
    Falhas = Falhas + 1
    Print #F, "ERROR|" & NomeSuite & "|" & CStr(Err.Number) & "|" & Err.Description
End Sub
