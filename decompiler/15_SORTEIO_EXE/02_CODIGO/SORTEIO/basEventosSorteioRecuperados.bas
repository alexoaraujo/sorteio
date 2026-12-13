Attribute VB_Name = "basEventosSorteioRecuperados"
Option Explicit

' Adaptadores de referencia. Nao sao eventos do formulario original.
' Os objetos sao injetados em testes; nao instanciar o sistema de producao.
' 004B7730: caminho normal de tmrRelogio_Timer.
' 004B77D3: timer +5C = False; 004B7846: DateAdd("s",1,...)
' 004B78EA: objeto +318, slot +A4, texto; 004B7984: timer True.
Public Sub RelogioTick(ByRef DataInterna As Date, ByVal Temporizador As Object, ByVal Mostrador As Object)
    Temporizador.Enabled = False
    DataInterna = DateAdd("s", 1, DataInterna)
    ' O nome Caption e um adaptador: slot +A4 nao foi resolvido por TypeLib.
    Mostrador.Caption = Format$(DataInterna, "HH:MM:SS")
    Temporizador.Enabled = True
End Sub

' 004B9E10: somente decisao e efeitos escalares, sem chamar sorteio/SQL.
' Modelo: 0 = termina sem acao adicional; 1 = ramo de finalizacao;
' 2 = ramo de consumo. Valores do enum sao analiticos, nao do PE.
Public Enum AcaoTickRecuperada
    TickSemAcao = 0
    TickFinalizar = 1
    TickConsumir = 2
End Enum

Public Function ClassificarTick(ByVal Contador9C As Integer, ByVal Flag6C As Integer, _
    ByRef DesabilitarTimer30C As Boolean, ByRef Campo36 As Integer) As AcaoTickRecuperada
    DesabilitarTimer30C = False
    If Contador9C >= 90 Then ' 004B9E9D
        DesabilitarTimer30C = True ' 004B9EE3
        Campo36 = 0 ' 004B9F37
        If Flag6C <> 0 Then Exit Function ' 004B9F4D
        ClassificarTick = TickFinalizar ' 004B9F7B slot +75C
    Else
        ClassificarTick = TickConsumir ' 004BA123 slot +7A8
    End If
End Function

' 004B0420: cancelar chama Me+724 com Variant Missing.
' Sem nome/assinatura COM comprovados, registrar o contrato em vez de executar.
Public Function CancelarArgumentoAusente() As String
    CancelarArgumentoAusente = "004B04AD: Me.vtable+724; VT_ERROR 80020004"
End Function

' Os caminhos normais abaixo saltam diretamente para o epilogo.
' Nao recuperar codigo historico inexistente no corpo exportado.
Public Sub CalcValoresTeste()
    ' 004C1654 -> 004C1856
End Sub
Public Sub CalcValoresEspecial()
    ' 004C1914 -> epilogo; conferir no listing se mudar o blob.
End Sub
Public Sub SortearBolaOLD()
    ' 004D1AE4 -> 004D1CE6
End Sub
Public Sub MostraCartelaMaisAvancadaOLD()
    ' 004D3FC4 -> epilogo
End Sub
Public Sub CodigoAntigo()
    ' 004D7B04 -> 004D7D06
End Sub
