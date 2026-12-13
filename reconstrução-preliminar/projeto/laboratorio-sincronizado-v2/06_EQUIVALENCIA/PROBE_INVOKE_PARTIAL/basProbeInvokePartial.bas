Attribute VB_Name = "basProbeInvokePartial"
Option Explicit
Private Declare Function ProbeMake Lib "ProbeInvokeFixture.dll" (ByRef V As Variant, ByVal Mode As Long) As Long
Private Declare Function ProbeLiveResult Lib "ProbeInvokeFixture.dll" () As Long
Private Declare Function ProbeCalls Lib "ProbeInvokeFixture.dll" () As Long
Private Declare Function ProbeDeferredCalls Lib "ProbeInvokeFixture.dll" () As Long
Private Function LeftProbe(ByVal V As Variant) As Variant
    LeftProbe = Left(V, 10)
End Function
Public Sub Main()
    Dim Mode As Long, F As Integer, V As Variant, R As Variant, H As Long
    Dim E As Long, D As String, C As String, Antes As Long, N As Long, L As Long
    C = Trim$(Command$)
    If Len(C) <> 1 Then Exit Sub
    If C < "0" Or C > "4" Then Exit Sub
    Mode = CLng(C)
    F = FreeFile
    Open App.Path & "\probe_invoke_" & C & ".txt" For Output As #F
    H = ProbeMake(V, Mode)
    Print #F, "make|"; H
    If H < 0 Then Close #F: Exit Sub
    On Error Resume Next
    Err.Clear
    R = LeftProbe(V)
    E = Err.Number
    Antes = ProbeDeferredCalls(): N = ProbeCalls(): L = ProbeLiveResult()
    D = Err.Description
    Print #F, "after_left|"; E; "|"; VarType(R); "|"; N; "|"; L; "|"; Antes
    Print #F, "description|"; D; "|"; ProbeDeferredCalls()
    Err.Clear
    If IsObject(R) Then Set R = Nothing
    R = Empty
    Set V = Nothing
    V = Empty
    Print #F, "after_clear|"; ProbeLiveResult(); "|"; ProbeDeferredCalls(); "|"; Err.Number
    On Error GoTo 0
    Close #F
End Sub
