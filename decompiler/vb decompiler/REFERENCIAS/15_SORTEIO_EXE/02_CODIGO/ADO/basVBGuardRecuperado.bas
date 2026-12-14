Attribute VB_Name = "basVBGuardRecuperado"
Option Explicit

' 004DC024: global Long de retorno, nao e HRESULT.
' 004DA630: cmdAcao_Click. Sem interface, logging ou efeitos externos.
Public Enum AcaoVBGuard
    VBGuardSair = 3
    VBGuardTentar = 4
    VBGuardIgnorar = 5
End Enum

Public Sub RegistrarAcaoVBGuard(ByVal Index As Integer, ByRef CodigoAcao As Long)
    Select Case Index
        Case 0: CodigoAcao = VBGuardSair ' 004DA6AA
        Case 1: CodigoAcao = VBGuardIgnorar ' 004DA699
        Case 2: CodigoAcao = VBGuardTentar ' 004DA688
    End Select
End Sub

' 004D9483: retorno do decisor apos o dialogo.
Public Function RetornoVBGuard(ByVal CodigoAcao As Long) As Long
    RetornoVBGuard = CodigoAcao
End Function

' Contrato do caller 0049EF10; nao executa Resume nem Err.Raise.
Public Function DespachoVBGuard(ByVal CodigoAcao As Long) As String
    Select Case CodigoAcao
        Case VBGuardSair: DespachoVBGuard = "Err.Raise Err.Number"
        Case VBGuardTentar: DespachoVBGuard = "__vbaResume(-2)"
        Case VBGuardIgnorar: DespachoVBGuard = "__vbaResume(-1)"
        Case Else: DespachoVBGuard = "epilogo"
    End Select
End Function
