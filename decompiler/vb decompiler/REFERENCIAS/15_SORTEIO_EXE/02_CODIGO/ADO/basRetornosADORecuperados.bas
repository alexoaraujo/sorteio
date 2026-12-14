Attribute VB_Name = "basRetornosADORecuperados"
Option Explicit

' Operacoes de retorno isoladas do acesso ao banco.
' Objeto Recordset de teste fornecido pelo chamador.
' 004A1DE0: Dt_Servidor; 004A224B Dt_Atual; 004A233A DateVar.
Public Function RetornoDtServidor(ByVal RS As Object) As Date
    RetornoDtServidor = CDate(RS.Fields("Dt_Atual").Value)
End Function

' 004A7BA0: VerStatusRodada; 004A893F IIf, 004A8949 I4Var.
' -1 para Null; preserva conversao Long no caminho normal.
' Nao executa a consulta.
Public Function RetornoStatusRodada(ByVal Valor As Variant) As Long
    If IsNull(Valor) Then
        RetornoStatusRodada = -1
    Else
        RetornoStatusRodada = CLng(Valor)
    End If
End Function

' 004A0F89: handler comum; 3=ramo de Err.Raise,
' 4/5 chamam __vbaResume com -2/-1. Outros seguem epilogo.
' frmVBGuard.cmdAcao_Click: 3 sair, 4 tentar, 5 ignorar (004DC024).
' Contrato de referencia, nao implementa o handler original.
Public Function AcaoErroSorteio(ByVal RetornoHandler As Long) As String
    Select Case RetornoHandler
        Case 3: AcaoErroSorteio = "Err.Raise 004A10CA"
        Case 4: AcaoErroSorteio = "__vbaResume(-2) 004A1144"
        Case 5: AcaoErroSorteio = "__vbaResume(-1) 004A1155"
        Case Else: AcaoErroSorteio = "epilogo 004A115B"
    End Select
End Function

' 004A8692 / 004A869B: Dt e copiado ao Date ByRef antes de StatusRodada.
' Entrada RS fornecida por teste; nao chama Open/Requery.
Public Function RetornoVerStatusRodada(ByVal RS As Object, ByRef DataServidor As Date) As Long
    DataServidor = CDate(RS.Fields("Dt").Value)
    RetornoVerStatusRodada = RetornoStatusRodada(RS.Fields("StatusRodada").Value)
End Function
