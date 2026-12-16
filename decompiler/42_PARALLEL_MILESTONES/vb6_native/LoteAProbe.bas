Attribute VB_Name = "LoteAProbe"
Option Explicit

Private OutputFile As Integer

Private Sub Check(ByVal ok As Boolean, ByVal id As String)
    If Not ok Then
        Print #OutputFile, "FAIL|" & id
        Err.Raise 513, "LoteAProbe", id
    End If
    Print #OutputFile, "PASS|" & id
End Sub

Private Sub CheckArray(ByVal v As Variant, ByVal tag As String)
    Check IsArray(v), tag & ".array"
    Check LBound(v) = 0 And UBound(v) = 0, tag & ".bounds"
    Check VarType(v(0)) = vbString, tag & ".type"
    Check v(0) = "Empty", tag & ".value"
End Sub

Public Sub Main()
    On Error GoTo Failed
    Dim p As String
    p = Environ$("SORTEIO_PROBE_OUTPUT")
    If Len(p) = 0 Then Exit Sub
    OutputFile = FreeFile
    Open p For Output As #OutputFile
    CheckArray FundoRegistroVazio(), "00485D00"
    CheckArray ImgBolaRegistroVazio(), "00489A70"
    Check ImgBolaDespachoErro(3) = "Err.Raise Err.Number", "00489790.case3"
    Check ImgBolaDespachoErro(4) = "__vbaResume(-2)", "00489790.case4"
    Check ImgBolaDespachoErro(5) = "__vbaResume(-1)", "00489790.case5"
    Check ImgBolaDespachoErro(0) = "epilogo", "00489790.default"
    Print #OutputFile, "LOTE_A_12_PASS"
    Close #OutputFile
    Exit Sub
Failed:
    On Error Resume Next
    If OutputFile <> 0 Then
        Print #OutputFile, "FAIL|runtime"
        Close #OutputFile
    End If
End Sub
