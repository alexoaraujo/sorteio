Attribute VB_Name = "basTesteProgramacaoAuxiliares"
Option Explicit

' Casos sinteticos, sem SQL, registro, OCX ou dados de producao.
' Testes VB6 criados, nao executados.
Public Sub TestarProgramacaoAuxiliares()
    Dim A As Date, B As Date, Qt As Integer, Inconsistente As Integer
    Dim O As Variant, V As Variant, C As Variant
    Dim ISG As Boolean, Grade As Boolean, F0 As Boolean, F1 As Boolean
    A = DateSerial(2026, 12, 13) + TimeSerial(8, 0, 0)
    B = DateAdd("s", 419, A)
    Debug.Assert ClassificarIntervaloProgramacao(A, B, Inconsistente)
    Debug.Assert Inconsistente = -1
    B = DateAdd("s", 420, A)
    Debug.Assert ClassificarIntervaloProgramacao(A, B, Inconsistente)
    Debug.Assert Inconsistente = 0
    Inconsistente = 8
    Debug.Assert Not ClassificarIntervaloProgramacao(CDate(Empty), A, Inconsistente)
    Debug.Assert Inconsistente = 8
    Debug.Assert ClassificarBolaMaxima("14") = -1
    Debug.Assert ClassificarBolaMaxima("15") = 0
    Debug.Assert ClassificarBolaMaxima("90") = 0
    Debug.Assert ClassificarBolaMaxima("91") = 1
    Debug.Assert ClassificarBolaMaxima("15xyz") = 0
    Qt = 3
    Debug.Assert ContadorAposDelete(Qt) = "2 Rodadas"
    Debug.Assert ContadorAposDelete(Qt) = "1 Rodada"
    Debug.Assert ContadorAposDelete(Qt) = ""
    Debug.Assert ContadorAposDelete(Qt) = "-1 Rodada"
    Debug.Assert Not ConfirmaApagarProgramacao(vbNo, A, B)
    Debug.Assert ConfirmaApagarProgramacao(vbYes, A, B)
    Debug.Assert AbreSomenteEsquema(A) And AbreSomenteEsquema(B)
    ContratoHabilitar True, O, V
    Debug.Assert UBound(O) = 21 And UBound(V) = 21
    Debug.Assert Not V(0) And Not V(3) And V(4) And V(21)
    ContratoHabilitar False, O, V
    Debug.Assert V(0) And V(3) And Not V(4) And Not V(21)
    C = CamposNativosProgramacao()
    Debug.Assert UBound(C) = 3
    Debug.Assert C(2)(0) = "Qt_Rodada" And C(2)(1) = &H3A
    C = ChavesProgramacaoUnload()
    Debug.Assert UBound(C) = 7
    ClassificarTagSQL "isgdata;tdbgrid;F=1", ISG, Grade, F0, F1
    Debug.Assert ISG And Grade And Not F0 And F1
    Debug.Assert TextoVersao(1, 2, 3) = "1.2.3"
    Debug.Assert VersoesTextuaisIguais("1.2.3", "1.2.3")
    Debug.Assert Not VersoesTextuaisIguais("1.2.3", "1.2.4")
    Debug.Assert HexTextoASCIIRecuperado("A" & Chr$(10)) = "410A"
    Debug.Assert HexTextoASCIIRecuperado("") = ""
End Sub
