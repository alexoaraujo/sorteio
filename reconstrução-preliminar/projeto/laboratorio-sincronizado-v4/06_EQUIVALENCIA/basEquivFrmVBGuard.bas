Attribute VB_Name = "basEquivFrmVBGuard"
Option Explicit

Public Sub TestarFrmVBGuard()
    Dim V As Variant, S As String, N As String, E As String
    Dim T As String, Er As Long
    Verificar VBGuardAssunto("demo") = "DEMO RELAT" & ChrW(&HD3) & "RIO DE ERROS", "004D9B60_SUBJECT"
    Verificar VBGuardCorpoEmail("A", "B") = "A" & vbCrLf & vbCrLf & "Condi" & ChrW(&HE7) & ChrW(&HF5) & "es onde o erro ocorreu :" & vbCrLf & vbCrLf & "B", "004D9B60_BODY"
    Verificar VBGuardEmailRetornoZero(0), "004D9B60_SUCCESS"
    Verificar Not VBGuardEmailRetornoZero(1), "004D9B60_NONZERO"
    Verificar Not VBGuardEmailRetornoZero(-1), "004D9B60_NEGATIVE"
    Verificar VBGuardTextoErroEmail(5, "fixture") = "Error  5: fixture", "004D9B60_ERR_POS"
    Verificar VBGuardTextoErroEmail(-5, "fixture") = "Error -5: fixture", "004D9B60_ERR_NEG"
    Verificar VBGuardCaminhoLog("X:\fixture") = "X:\fixture\Erros.txt", "004DA2B0_PATH"
    V = VBGuardLinhasLog("A", " ", "B")
    Verificar UBound(V) = 3, "004DA2B0_SKIP"
    Verificar V(0) = "A" And V(1) = "" And V(2) = "B", "004DA2B0_ORDER_SHORT"
    Verificar Len(V(3)) = 78 And V(3) = String$(78, "-"), "004DA2B0_SEPARATOR"
    V = VBGuardLinhasLog("A", " B ", "C")
    Verificar UBound(V) = 5, "004DA2B0_INCLUDE"
    Verificar V(0) = "A" And V(1) = "" And V(2) = " B " And V(3) = "" And V(4) = "C", "004DA2B0_ORDER_RAW"
    V = Array("fixture", "fixture@example.invalid")
    VBGuardDadosProgramador V, N, E
    Verificar N = "fixture" And E = "fixture@example.invalid", "004DA760_FIELDS"
    V = Array("partial")
    On Error Resume Next
    Err.Clear
    VBGuardDadosProgramador V, N, E
    Er = Err.Number
    Err.Clear
    On Error GoTo 0
    Verificar Er = 9 And N = "partial" And E = "fixture@example.invalid", "004DA760_PARTIAL"
    T = "fixture"
    VBGuardAtribuirDetalhes T, S
    Verificar S = T, "004DA8A0_SET"
    T = ""
    VBGuardAtribuirDetalhes T, S
    Verificar S = "", "004DA8A0_EMPTY"
    Verificar VBGuardContratoImpressao() = &H2B8&, "004DA960_SLOT"
    V = VBGuardPlanoLoad(1, "fixture@example.invalid")
    Verificar V(0) And V(1) And Not V(2), "004DA9F0_ENABLED"
    V = VBGuardPlanoLoad(1, "")
    Verificar V(0) And Not V(1) And V(2), "004DA9F0_EMPTY"
    V = VBGuardPlanoLoad(-1, "fixture@example.invalid")
    Verificar Not V(0) And Not V(1) And Not V(2), "004DA9F0_DEFAULT"
    V = VBGuardPlanoLoad(2, "")
    Verificar Not V(0) And Not V(1) And V(2), "004DA9F0_OTHER"
    V = VBGuardPlanoLoad(1, " ")
    Verificar V(0) And V(1) And Not V(2), "004DA9F0_NO_TRIM"
End Sub
