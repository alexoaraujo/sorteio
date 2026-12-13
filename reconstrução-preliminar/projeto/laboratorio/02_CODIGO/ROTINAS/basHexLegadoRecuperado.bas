Attribute VB_Name = "basHexLegadoRecuperado"
Option Explicit

' 004AE070 - CRIPTO: apenas a etapa opcional de codificacao hexadecimal
' (004AE4E1..004AE694). Nao e a rotina CRIPTO completa.
' Somente texto sintetico ASCII; Asc ANSI e padZero dependem de locale.
' Nenhuma chave, segredo, credencial ou chamada ao sistema original.
Public Function HexTextoASCIIRecuperado(ByVal Texto As String) As String
    Dim I As Integer, Parte As String, Codigo As Integer
    For I = 1 To CInt(Len(Texto))
        Codigo = Asc(Mid$(Texto, I, 1))
        If Codigo < 0 Or Codigo > 127 Then Err.Raise 5
        Parte = Hex$(Codigo)
        HexTextoASCIIRecuperado = HexTextoASCIIRecuperado & Right$("00" & Parte, 2)
    Next I
End Function
