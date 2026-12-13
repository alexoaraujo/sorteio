Attribute VB_Name = "basSelecConfigRecuperado"
Option Explicit

Public Type EstadoSelecRecuperado
    Fl_Cancelou As Boolean
    Dt As Date
    Cd_Rodada As Integer
    ID_Programacao As Long
End Type

' 00487CB0: somente vbYes altera flag; chamada +2B4 nao executada.
Public Function SelecCancelar(ByVal Resposta As Long, ByRef E As EstadoSelecRecuperado) As Boolean
    If Resposta <> vbYes Then Exit Function
    E.Fl_Cancelou = True
    SelecCancelar = True
End Function

' 004880B0: ordem das conversoes e escritas escalares.
' Os valores ja foram lidos; falhas de getters COM nao modeladas aqui.
Public Sub SelecConfirmar(ByVal VData As Variant, ByVal VCd As Variant, _
    ByVal VID As Variant, ByRef E As EstadoSelecRecuperado)
    E.Fl_Cancelou = False
    E.Dt = CDate(VData)
    E.Cd_Rodada = CInt(VCd)
    E.ID_Programacao = CLng(VID)
End Sub

' 004886E0: argumento textual passado ao slot +724.
' O valor presente permanece Date; nao presumir filtro pelo limite final.
Public Function SelecTextoHoraLoad() As String
    SelecTextoHoraLoad = "23:59:59"
End Function

' 00488837: resultado I4 de +68 igual a zero provoca aviso e setter False.
Public Function SelecSemProgramacao(ByVal Resultado68 As Long) As Boolean
    SelecSemProgramacao = (Resultado68 = 0)
End Function

' 00488BC0: decide apenas o ramo de consulta, sem gerar/executar SQL.
Public Function SelecSomenteEsquema(ByVal Inicio As Date) As Boolean
    SelecSomenteEsquema = (Inicio = CDate(Empty))
End Function

' 00488D45/00488DA4/00488DFD: valores enviados aos slots F0/4C/5C.
Public Function SelecContratoCursor() As Variant
    SelecContratoCursor = Array(3&, 1&, 4&)
End Function

' 004894B0: cinco pares, catalogo sem ponteiros ou registro global.
Public Function SelecCamposNativos() As Variant
    SelecCamposNativos = Array( _
        Array("rsGrid", &H48&, &H4009&), _
        Array("Fl_Cancelou", &H34&, &H400B&), _
        Array("Dt", &H38&, &H4007&), _
        Array("Cd_Rodada", &H40&, &H4002&), _
        Array("ID_Programacao", &H44&, &H4003&))
End Function
