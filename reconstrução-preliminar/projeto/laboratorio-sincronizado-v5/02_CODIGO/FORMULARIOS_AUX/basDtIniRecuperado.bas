Attribute VB_Name = "basDtIniRecuperado"
Option Explicit

' Recortes escalares; nao abre, fecha ou altera formularios reais.
' 0047A0D0: 0047A145 escreve True antes de chamar +2B4.
Public Sub DtIniCancelar(ByRef Fl_Cancelar As Boolean)
    Fl_Cancelar = True
End Sub

' 0047A420: 0047A495 escreve False antes de chamar +2B4.
Public Sub DtIniConfirmar(ByRef Fl_Cancelar As Boolean)
    Fl_Cancelar = False
End Sub

' 0047A770: DateAdd("s", 120, presente), valor Date nos dois setters DISPID 0.
' Presente fornecido pelo teste; nao consulta o relogio real.
Public Sub DtIniEstadoLoad(ByVal Presente As Date, ByRef Valor308 As Date, _
    ByRef Valor300 As Date, ByRef Fl_Cancelar As Boolean)
    Valor308 = DateAdd("s", 120, Presente)
    Valor300 = Valor308
    Fl_Cancelar = False
End Sub

' 0047ABD0: catalogo estatico do par nome/ByRef; nao cria alias nativo.
Public Function DtIniCampoNativo() As Variant
    DtIniCampoNativo = Array("Fl_Cancelar", &H34&, &H400B&)
End Function
