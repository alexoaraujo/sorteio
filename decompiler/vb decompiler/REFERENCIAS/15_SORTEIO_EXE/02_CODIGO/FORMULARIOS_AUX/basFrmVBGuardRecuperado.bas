Attribute VB_Name = "basFrmVBGuardRecuperado"
Option Explicit

' 004D9B60: 004D9CB8 UpperCase, 004D9CDA suffix concatenation.
Public Function VBGuardAssunto(ByVal NomeApp As String) As String
    VBGuardAssunto = UCase$(NomeApp) & " RELAT" & ChrW(&HD3) & "RIO DE ERROS"
End Function

' 004D9D44/004D9D8F getters; 004D9DBF..004D9E2C concat.
' Inputs are synthetic strings, not actual diagnostic collection.
Public Function VBGuardCorpoEmail(ByVal Detalhes As String, _
    ByVal Condicoes As String) As String
    VBGuardCorpoEmail = Detalhes & vbCrLf & vbCrLf & _
        "Condi" & ChrW(&HE7) & ChrW(&HF5) & "es onde o erro ocorreu :" & _
        vbCrLf & vbCrLf & Condicoes
End Function

' 004D9F24 MAPISendMail; 004D9F63 test EAX.
' True denotes success-message branch, no actual send.
Public Function VBGuardEmailRetornoZero(ByVal RetornoMAPI As Long) As Boolean
    VBGuardEmailRetornoZero = (RetornoMAPI = 0)
End Function

' 004DA0BC..004DA10B: Str(I4) preserves leading sign space.
Public Function VBGuardTextoErroEmail(ByVal Numero As Long, _
    ByVal Descricao As String) As String
    VBGuardTextoErroEmail = "Error " & Str$(Numero) & ": " & Descricao
End Function

' 004DA2B0: 004DA3D0 suffix; no file system call.
Public Function VBGuardCaminhoLog(ByVal Pasta As String) As String
    VBGuardCaminhoLog = Pasta & "\Erros.txt"
End Function

' 004DA461/488 print details and empty string; 004DA4CC Trim
' gates optional raw conditions and empty string at 004DA566/58C.
' 004DA5AC prints argument; 004DA5BF prints 78 dashes.
' Models ordered PrintFile payloads, not physical file bytes.
Public Function VBGuardLinhasLog(ByVal Detalhes As String, _
    ByVal Condicoes As String, ByVal Argumento As String) As Variant
    If Len(Trim$(Condicoes)) <> 0 Then
        VBGuardLinhasLog = Array(Detalhes, "", Condicoes, "", _
            Argumento, String$(78, "-"))
    Else
        VBGuardLinhasLog = Array(Detalhes, "", Argumento, String$(78, "-"))
    End If
End Function

' 004DA760 SetProgrammerData: index 0 to +34 then 1 to +38.
' 004DA7E4/004DA83F. Variant argument; no array prevalidation.
Public Sub VBGuardDadosProgramador(ByRef Dados As Variant, _
    ByRef Nome As String, ByRef Endereco As String)
    Nome = CStr(Dados(0))
    Endereco = CStr(Dados(1))
End Sub

' 004DA8A0 Property Let ErrDetails: BSTR pointer passed to
' accessor +314, setter +A4 (004DA8DD/004DA8F9).
' Isolated storage model, not real textbox.
Public Sub VBGuardAtribuirDetalhes(ByRef Texto As String, _
    ByRef Destino As String)
    Destino = Texto
End Sub

' 004DA960 cmdImprimir_Click: direct call Me+2B8 004DA9A3.
' No PrintForm call, no printer, name of slot still candidate.
Public Function VBGuardContratoImpressao() As Long
    VBGuardContratoImpressao = &H2B8&
End Function

' 004DA9F0: GetPrivateProfileInt MAIL/MAPI default -1
' at 004DAA74; setter +8C gets (MAPI=1) at 004DAABC.
' If +38 empty, second setter False and +174 text.
' Return [initial enabled, final enabled, writes warning].
Public Function VBGuardPlanoLoad(ByVal MAPI As Long, _
    ByVal Endereco As String) As Variant
    Dim Inicial As Boolean, Vazio As Boolean
    Inicial = (MAPI = 1)
    Vazio = (Len(Endereco) = 0)
    VBGuardPlanoLoad = Array(Inicial, Inicial And Not Vazio, Vazio)
End Function
