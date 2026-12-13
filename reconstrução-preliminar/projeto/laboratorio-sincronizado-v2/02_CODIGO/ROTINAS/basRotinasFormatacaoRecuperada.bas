Attribute VB_Name = "basRotinasFormatacaoRecuperada"
Option Explicit

' Reconstrucao dos caminhos normais; nao recupera tratamento de erro.
' Export qryBINGO.bas atribui estas rotinas ao objeto 11, mas contexto
' de erro aponta Rotinas. VA e a identidade primaria.

' 004ADD10, contexto StrZero: rtcStringVar em 004ADD9D e
' rtcVarFromFormatVar em 004ADDB3. Mascara usa BSTR "0" em 0041CCE8.
Public Function StrZeroRecuperado(ByVal Valor As Variant, ByVal Largura As Integer) As Variant
    StrZeroRecuperado = Format(Valor, String$(Largura, "0"))
End Function

' 004AF690, contexto padZero: rtcIsMissing em 004AF6EF,
' default False em 004AF703-004AF720. Usa Trim, Len, String e concat.
' True: zeros antes do texto (004AF816-004AF828);
' False: zeros depois do texto (004AF932-004AF947).
' Nao truncar texto maior que Largura: o caminho nativo chama String
' com contagem negativa; comportamento do handler de erro nao recuperado.
Public Function PadZeroRecuperado(ByVal Valor As String, ByVal Largura As Integer, _
    Optional ByVal ZerosAntes As Boolean = False) As String
    Dim Texto As String
    Dim Zeros As String
    Texto = Trim$(Valor)
    Zeros = String$(Largura - Len(Texto), "0")
    If ZerosAntes Then
        PadZeroRecuperado = Zeros & Texto
    Else
        PadZeroRecuperado = Texto & Zeros
    End If
End Function
