Attribute VB_Name = "modCRIPTO"
Option Explicit

' Reconstrucao estatica de frmConfigura.CRIPTO (VA 0040A5B0).
' XOR de valores ANSI, com repeticao ciclica da chave.
'
' ATENCAO:
' - A rotina original usa o code page ANSI ativo do Windows/VB6.
' - Asc$ / Chr$ sao evitados: Asc e Chr$ sao as primitivas VB6 para
'   conversao ANSI de caractere simples.
' - A chave default e aplicada somente quando xave esta ausente.
' - Uma chave explicitamente vazia nao e tratada como chave ausente;
'   o comportamento de erro do runtime deve ser mantido.
'
' Estado: reconstrucao de codigo; ainda requer comparacao em VB6 x86.

Public Function CRIPTO(s As Variant, Optional xave As Variant) As String
    Dim texto As String
    Dim chave As String
    Dim saida As String
    Dim i As Long
    Dim j As Long
    Dim n As Long
    Dim valor As Integer

    texto = CStr(s)

    If IsMissing(xave) Then
        chave = "CCLSW"
    Else
        chave = CStr(xave)
    End If

    n = Len(texto)
    saida = vbNullString
    j = 1

    For i = 1 To n
        ' Asc converte cada caractere usando o ANSI code page do sistema.
        valor = Asc(Mid$(texto, i, 1)) Xor Asc(Mid$(chave, j, 1))
        saida = saida & Chr$(valor)

        If j = Len(chave) Then
            j = 1
        Else
            j = j + 1
        End If
    Next i

    CRIPTO = saida
End Function
