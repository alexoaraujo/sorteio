Attribute VB_Name = "basFormataDataRecuperada"
Option Explicit

' 004833F0 - FormataData, caminho normal.
' Constante Double 0 em 004025E0 conferida diretamente no PE.
' Formatos preservados; Variant de retorno no listing.
Public Function FormataDataRecuperada(ByVal Data As Date) As Variant
    If Val(Format$(Data, "hhmmss")) <> 0 Then ' 00483494..004834B5
        FormataDataRecuperada = Format(Data, "mm/dd/yyyy hh:mm:ss") ' 0048355E
    Else
        FormataDataRecuperada = Format(Data, "mm/dd/yyyy") ' 004835CA
    End If
End Function
