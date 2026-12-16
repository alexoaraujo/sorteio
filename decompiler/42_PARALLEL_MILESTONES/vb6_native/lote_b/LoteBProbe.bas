Attribute VB_Name = "LoteBProbe"
Option Explicit

Private OutputFile As Integer

Private Sub Check(ByVal OK As Boolean, ByVal ID As String)
    If Not OK Then
        Print #OutputFile, "FAIL|" & ID
        Err.Raise 513, "LoteBProbe", ID
    End If
    Print #OutputFile, "PASS|" & ID
End Sub

Public Sub Main()
    On Error GoTo Failed
    Dim p As String, flag As Boolean, t As Date, a As Date, b As Date
    Dim e As EstadoSelecRecuperado, v As Variant, item As Variant
    p = Environ$("SORTEIO_PROBE_OUTPUT")
    If Len(p) = 0 Then Exit Sub
    OutputFile = FreeFile
    Open p For Output As #OutputFile
    t = DateSerial(2020, 1, 2) + TimeSerial(12, 0, 0)
    DtIniCancelar flag
    Check flag, "B01"
    DtIniConfirmar flag
    Check Not flag, "B02"
    flag = True
    DtIniEstadoLoad t, a, b, flag
    Check DateDiff("s", t, a) = 120, "B03"
    Check a = b, "B04"
    Check Not flag, "B05"
    v = DtIniCampoNativo()
    Check LBound(v) = 0 And UBound(v) = 2, "B06"
    Check v(0) = "Fl_Cancelar" And v(1) = &H34& And v(2) = &H400B&, "B07"
    Check Not SelecCancelar(vbNo, e), "B08"
    Check Not e.Fl_Cancelou, "B09"
    Check SelecCancelar(vbYes, e), "B10"
    Check e.Fl_Cancelou, "B11"
    SelecConfirmar CVar(t), CVar(7), CVar(1234), e
    Check Not e.Fl_Cancelou, "B12"
    Check e.Dt = t, "B13"
    Check e.Cd_Rodada = 7, "B14"
    Check e.ID_Programacao = 1234, "B15"
    Check SelecTextoHoraLoad() = "23:59:59", "B16"
    Check SelecSemProgramacao(0) And Not SelecSemProgramacao(1), "B17"
    Check SelecSomenteEsquema(CDate(Empty)) And Not SelecSomenteEsquema(t), "B18"
    v = SelecContratoCursor()
    Check v(0) = 3 And v(1) = 1 And v(2) = 4, "B19"
    v = SelecCamposNativos()
    item = v(4)
    Check LBound(v) = 0 And UBound(v) = 4 And item(0) = "ID_Programacao" And item(1) = &H44& And item(2) = &H4003&, "B20"
    Print #OutputFile, "LOTE_B_20_PASS"
    Close #OutputFile
    Exit Sub
Failed:
    On Error Resume Next
    If OutputFile <> 0 Then
        Print #OutputFile, "FAIL|runtime"
        Close #OutputFile
    End If
End Sub
