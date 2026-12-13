Attribute VB_Name = "basRotinasBingoRecuperado"
Option Explicit

' 00485DD0 IniVarConexao: only decisions, no registry or real credentials.
' 00485E68 Trim; 00486164, 00486300, 004863C1, 00486481 Len.
' Empty user triggers both user/password fallback, not an empty password alone.
Public Function BingoPlanoConexao(ByVal Aplicacao As String, _
    ByVal Usuario As String, ByVal Servidor As String, _
    ByVal Banco As String, ByVal StrConexao As String) As Variant
    BingoPlanoConexao = Array(Len(Trim$(Aplicacao)) = 0, _
        Len(Usuario) = 0, Len(Servidor) = 0, Len(Banco) = 0, _
        Len(StrConexao) = 0)
End Function

' 00486EA0 DescJogada: ByRef I2, BSTR return. Normal path only.
Public Function DescJogadaRecuperada(ByRef Codigo As Integer) As String
    Select Case Codigo
        Case 0: DescJogadaRecuperada = "Proces. Pr" & ChrW(&HE9) & "-Venda"
        Case 1: DescJogadaRecuperada = "Em Venda"
        Case 10: DescJogadaRecuperada = "Quina"
        Case 11: DescJogadaRecuperada = "Loto"
        Case 254: DescJogadaRecuperada = "Cancel."
        Case 255: DescJogadaRecuperada = "Encerrada"
    End Select
End Function

' 004872C0 DescTipoRodada: ByRef I4; jump table 0048763A verified in PE.
Public Function DescTipoRodadaRecuperada(ByRef Codigo As Long) As String
    Select Case Codigo
        Case 0: DescTipoRodadaRecuperada = "Teste"
        Case 1: DescTipoRodadaRecuperada = "Especial"
        Case 2: DescTipoRodadaRecuperada = "Padr" & ChrW(&HE3) & "o"
        Case 3: DescTipoRodadaRecuperada = "Pr" & ChrW(&HEA) & "mio Garantido"
        Case 4: DescTipoRodadaRecuperada = "Especial (Pr" & ChrW(&HEA) & "mio Garantido)"
    End Select
End Function

' 00487650 RodadaEmPausa: caller 004A25E0, Variant ByRef I4.
' 004876E9 +50 (ADO EOF candidate); true => false, outputs untouched.
' 004878A6 string write precedes 00487A12/1B Date write.
' Input is a test-only recordset; no ADO creation or real query.
Public Function RodadaEmPausaRecorte(ByVal RS As Object, _
    ByRef Usuario As String, ByRef DataPausa As Date) As Boolean
    If RS.EOF Then Exit Function
    RodadaEmPausaRecorte = True
    Usuario = CStr(RS.Fields.Item("UsuPausa").Value)
    DataPausa = CDate(RS.Fields.Item("Dt_Pausa").Value)
End Function

' 004D96F0: PE BSTR 00418F58 empty, 0041B904 ";", 004230DC "=".
' Injected text stands in for two unresolved COM getters.
Public Function VBGuardConsultaNativaRecorte(ByVal Texto As String, _
    ByRef Chave As String) As String
    If Len(Texto) = 0 Then Exit Function
    VBGuardConsultaNativaRecorte = VBGuardConsultaTexto(Texto, Chave, ";", "=")
End Function
