Attribute VB_Name = "basEventosFormularioRecuperados"
Option Explicit

' 004AFC20: leitura EOF e BOF; o binario combina Not-nonzero em OR.
' Se ambos True, nao le o DISPID 9 nem atribui Bookmark.
Public Function DeveSincronizarBookmark(ByVal EOFValor As Boolean, ByVal BOFValor As Boolean) As Boolean
    DeveSincronizarBookmark = (Not EOFValor) Or (Not BOFValor)
End Function

' 004AFD91 / 004AFDA7 / 004AFDE3: membro +3A0, DISPID 9 GET,
' Recordset15 +3C put_Bookmark. Nome do membro tardio ainda pendente.
Public Function ContratoCloseUp() As String
    ContratoCloseUp = "004AFDA7: GET DISPID 9; 004AFDE3: put_Bookmark"
End Function

' 004B00D0: KeyPress ignora argumento KeyAscii no caminho normal;
' late property put, DISPID 0F, Variant Boolean True.
Public Function ContratoComboKeyPress() As String
    ContratoComboKeyPress = "004B0190: PUT DISPID 0F = True"
End Function

' 004B12A0 / 004B46B0: abertura modal com Owner Missing.
' Retorna o endereco do global do receptor, sem instanciar formulario.
Public Function GlobalDialogoModal(ByVal Entrada As String) As String
    Select Case UCase$(Entrada)
        Case "004B12A0": GlobalDialogoModal = "004DC0E8"
        Case "004B46B0": GlobalDialogoModal = "004DC1B0"
    End Select
End Function

' 004B4AA0: VerStatusRodada(ID_Rodada, DataServidor ByRef);
' este recorte recebe o retorno ja calculado pelo binder.
' Resultados de texto sao isolados; o chamador nao executa SQL aqui.
Public Function DecisaoVerVenda(ByVal Status As Long, ByRef Beeps As Integer, _
    ByRef Mensagem As String, ByRef Titulo As String, ByRef Slot As Long) As Boolean
    Beeps = 0
    Mensagem = vbNullString
    Titulo = vbNullString
    Slot = 0
    If Status = -1 Then
        Mensagem = "N" & ChrW$(227) & "o Existe Rodada Iniciada !!!"
    ElseIf Status >= 10 Then
        Mensagem = "Jogo J" & ChrW$(225) & " Iniciado !!!"
    Else
        Slot = &H76C ' 004B4CCA
        DecisaoVerVenda = True
        Exit Function
    End If
    Beeps = 2
    Titulo = "VER VALORES VENDA"
End Function
