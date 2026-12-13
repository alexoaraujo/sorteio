Attribute VB_Name = "basConfiguracaoVersaoRecuperado"
Option Explicit

' 00481A90: predicados de Tag. Os ramos sao independentes;
' nao aplicar configuracao, conexao ou estilos de producao.
Public Sub ClassificarTagSQL(ByVal Tag As String, ByRef ISGData As Boolean, _
    ByRef Grade As Boolean, ByRef Fundo0 As Boolean, ByRef Fundo1 As Boolean)
    ISGData = InStr(1, UCase$(Tag), "ISGDATA", vbTextCompare) > 0
    Grade = (InStr(1, UCase$(Tag), "TRUEDBGRID", vbTextCompare) > 0 Or _
             InStr(1, UCase$(Tag), "TDBGRID", vbTextCompare) > 0)
    Fundo0 = InStr(1, Tag, "F=0", vbTextCompare) > 0
    Fundo1 = InStr(1, Tag, "F=1", vbTextCompare) > 0
End Sub

' 00483880: comparacao inicial de texto em 00484557.
' True indica igualdade, nao autorizacao de acesso ao modulo.
Public Function TextoVersao(ByVal Major As Integer, ByVal Minor As Integer, _
    ByVal Revision As Integer) As String
    TextoVersao = CStr(Major) & "." & CStr(Minor) & "." & CStr(Revision)
End Function

Public Function VersoesTextuaisIguais(ByVal VersaoBanco As String, _
    ByVal VersaoLocal As String) As Boolean
    VersoesTextuaisIguais = (StrComp(VersaoBanco, VersaoLocal, vbTextCompare) = 0)
End Function
