Attribute VB_Name = "basEquivRuntimeProbes"
Option Explicit

' Probes para VB6 licenciado. Nao executam o PE original ou MSVBVM por endereco.
Private Function RetornoNaoAtribuido() As Variant
    ' Controle de linguagem, nao implementacao de 004A5D70.
End Function

Private Function ProbeResume(ByVal Avancar As Boolean, ByRef Tentativas As Long) As Long
    On Error GoTo Falhou
    Tentativas = Tentativas + 1
    If Tentativas = 1 Then Err.Raise 5
    ProbeResume = 7
    Exit Function
Falhou:
    If Avancar Then
        Resume Next
    Else
        Resume
    End If
End Function

Private Function ProbeResumeInstrucao(ByRef Tentativas As Long) As Long
    On Error GoTo Falhou
    Call FalhaUmaVez(Tentativas)
    ProbeResumeInstrucao = Tentativas
    Exit Function
Falhou:
    Resume
End Function

Private Sub FalhaUmaVez(ByRef N As Long)
    N = N + 1
    If N = 1 Then Err.Raise 5
End Sub

Public Sub TestarRuntimeProbes()
    Dim V As Variant, N As Long, R As Long
    V = RetornoNaoAtribuido()
    Call Verificar((IsEmpty(V) And VarType(V) = vbEmpty), "runtime:default-variant")
    N = 0
    R = ProbeResumeInstrucao(N)
    Call Verificar((R = 2 And N = 2), "runtime:resume-retry-statement")
    N = 0
    R = ProbeResume(True, N)
    Call Verificar((R = 7 And N = 1), "runtime:resume-next")
End Sub
