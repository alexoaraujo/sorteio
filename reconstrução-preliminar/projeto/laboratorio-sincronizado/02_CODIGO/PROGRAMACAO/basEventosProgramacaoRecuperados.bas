Attribute VB_Name = "basEventosProgramacaoRecuperados"
Option Explicit

' 0049B170: txtVl_Cartela_KeyPress, caminho normal.
' Strings "." e "," confirmadas no PE (004193D0 e 004193C8).
Public Sub TxtVlCartelaKeyPress(ByRef KeyAscii As Integer)
    If KeyAscii = Asc(".") Then KeyAscii = Asc(",") ' 0049B1F0..0049B20A
End Sub

' 0049AE30, 0049B490, 0049B7D0: encaminham arg_C ByRef
' ao mesmo slot +72C. O receptor e o proprio formulario.
' Nao presumir que o slot tenha a mesma logica da cartela.
Public Function SlotKeyPressValor(ByVal EntradaVA As String) As String
    Select Case UCase$(EntradaVA)
        Case "0049AE30": SlotKeyPressValor = "0049AEAF:+72C"
        Case "0049B490": SlotKeyPressValor = "0049B50F:+72C"
        Case "0049B7D0": SlotKeyPressValor = "0049B84F:+72C"
    End Select
End Function
