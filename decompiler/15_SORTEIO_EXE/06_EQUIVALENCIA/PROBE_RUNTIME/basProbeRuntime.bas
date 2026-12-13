Attribute VB_Name = "basProbeRuntime"
Option Explicit
' Standalone native-compile probe, not part of equivalence runner.
' Only synthetic Variants, no database, no original executable.
Public Function ProbeLt(ByVal V As Variant) As Boolean
    If V < 2 Then ProbeLt = True
End Function
Public Function ProbeLtReverso(ByVal V As Variant) As Boolean
    If 2 < V Then ProbeLtReverso = True
End Function
Public Function ProbeEqAnd(ByVal V As Variant, ByVal B As Boolean) As Boolean
    If (Not B) And (V = 42) Then ProbeEqAnd = True
End Function
Public Sub Main()
    Dim F As Integer, V As Variant, A As Boolean, B As Boolean, C As Boolean
    Dim E As Long
    F = FreeFile
    Open App.Path & "\probe_runtime.txt" For Output As #F
    For Each V In Array(CLng(1), CLng(2), CLng(3), Null, Empty, "x")
        A = False: B = False: C = False
        On Error Resume Next
        Err.Clear
        A = ProbeLt(V)
        E = Err.Number
        Print #F, VarType(V); "|lt|"; A; "|"; E
        Err.Clear
        B = ProbeLtReverso(V)
        E = Err.Number
        Print #F, VarType(V); "|gt|"; B; "|"; E
        Err.Clear
        C = ProbeEqAnd(V, False)
        E = Err.Number
        Print #F, VarType(V); "|eqand|"; C; "|"; E
        On Error GoTo 0
    Next V
    Close #F
End Sub
