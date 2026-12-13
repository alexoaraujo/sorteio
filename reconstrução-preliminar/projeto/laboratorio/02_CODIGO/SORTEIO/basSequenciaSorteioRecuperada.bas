Attribute VB_Name = "basSequenciaSorteioRecuperada"
Option Explicit

' Modelo isolado de estado e consumo, sem ADO, interface grafica ou sorteio real.
' Nomes de campos sao rotulos analiticos do layout do frmSorteioRandomico.
' VA 004BC830: inicializacao BSTR 1..90, shuffle descendente.
' VA 004D0750: consumo; call site do binder 004D13CF excluido deste helper.
Public Sub InicializarSequencia(ByRef Bolas() As String)
    Dim i As Integer
    ReDim Bolas(1 To 90)
    For i = 1 To 90
        Bolas(i) = CStr(i)
    Next i
End Sub

' Recebe uma amostra sintetica no intervalo [0,1). Nao usa PRNG real.
' Expressao observada em 004BC9FE-004BCA14.
Public Function IndiceDaTroca(ByVal i As Integer, ByVal Amostra As Single) As Integer
    If i < 1 Or i > 90 Or Amostra < 0 Or Amostra >= 1 Then
        Err.Raise 5, "IndiceDaTroca", "Amostra ou indice invalido"
    End If
    IndiceDaTroca = CInt(Fix(i * Amostra) + 1)
End Function

' Reproduz somente a troca BSTR -> I2 -> BSTR; amostras sao externas.
Public Sub TrocarPosicoes(ByRef Bolas() As String, ByVal i As Integer, ByVal j As Integer)
    Dim temporario As Integer
    temporario = CInt(Bolas(i)) ' 004BCA6C
    Bolas(i) = Bolas(j) ' 004BCAF7
    Bolas(j) = CStr(temporario) ' 004BCB34/004BCB59
End Sub

' Reproducao isolada da ordem de mutacoes do consumidor.
' Contador Me+9C incrementa antes de acessar Me+90.
' BolaAtual Me+A0 recebe o BSTR, que e convertido a I2 e UI1.
' Nao incluir tratamento de erro, timer ou commit SQL nao recuperado.
Public Function ConsumirPosicao(ByRef Bolas() As String, _
    ByRef Contador As Integer, ByRef BolaAtual As String) As Byte
    Contador = Contador + 1
    BolaAtual = Bolas(Contador)
    ConsumirPosicao = CByte(CInt(BolaAtual))
End Function
