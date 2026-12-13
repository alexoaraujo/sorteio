Attribute VB_Name = "basEquivVisuaisDiagnostico"
Option Explicit

Public Sub TestarVisuaisDiagnostico()
    Dim V As Variant, W As Variant, S As String, N As Long
    V = FundoRegistroVazio()
    W = ImgBolaRegistroVazio()
    Verificar IsArray(V) And IsArray(W), "00485D00_00489A70_ARRAY"
    Verificar LBound(V) = 0 And UBound(V) = 0, "00485D00_BOUNDS"
    Verificar LBound(W) = 0 And UBound(W) = 0, "00489A70_BOUNDS"
    Verificar VarType(V(0)) = vbString And V(0) = "Empty", "00485D00_BSTR"
    Verificar VarType(W(0)) = vbString And W(0) = "Empty", "00489A70_BSTR"
    Verificar ImgBolaDespachoErro(3) = "Err.Raise Err.Number", "00489790_RAISE"
    Verificar ImgBolaDespachoErro(4) = "__vbaResume(-2)", "00489790_RETRY"
    Verificar ImgBolaDespachoErro(5) = "__vbaResume(-1)", "00489790_NEXT"
    Verificar ImgBolaDespachoErro(0) = "epilogo", "00489790_DEFAULT"
    Verificar VBGuardNomeDoBuffer("PC" & Chr$(0) & "tail") = "PC", "004D9580_NUL"
    Verificar VBGuardNomeDoBuffer(Chr$(0) & "tail") = "", "004D9580_FIRST_NUL"
    On Error Resume Next
    Err.Clear
    S = VBGuardNomeDoBuffer("PC")
    N = Err.Number
    Err.Clear
    On Error GoTo 0
    Verificar N = 5, "004D9580_NO_NUL"
    Verificar VBGuardConsultaTexto("a:1|b:2", "B", "|", ":") = "2", "004D96F0_CASE"
    Verificar VBGuardConsultaTexto("a:1|A:2", "a", "|", ":") = "2", "004D96F0_LAST"
    Verificar VBGuardConsultaTexto("a:1", "b", "|", ":") = "", "004D96F0_ABSENT"
    On Error Resume Next
    Err.Clear
    S = VBGuardConsultaTexto("a", "a", "|", ":")
    N = Err.Number
    Err.Clear
    On Error GoTo 0
    Verificar N = 9, "004D96F0_MISSING_FIELD"
End Sub
