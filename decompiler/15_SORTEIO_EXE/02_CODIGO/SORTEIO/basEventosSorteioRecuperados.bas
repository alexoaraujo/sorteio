Attribute VB_Name = "basEventosSorteioRecuperados"
Option Explicit

Public Enum AcaoTickRecuperada
    TickSemAcao = 0
    TickFinalizar = 1
    TickConsumir = 2
End Enum

' Adaptadores de referencia. Nao sao eventos do formulario original.
' Os objetos sao injetados em testes; nao instanciar o sistema de producao.
' 004B7730: caminho normal de tmrRelogio_Timer.
' 004B77D3: timer +5C = False; 004B7846: DateAdd("s",1,...)
' 004B78EA: txtDt_Atual (Me+318), VB6._TextBox.put_Text (+A4); 004B7984: timer True.
Public Sub RelogioTick(ByRef DataInterna As Date, ByVal Temporizador As Object, ByVal CampoDataHora As Object)
    Temporizador.Enabled = False
    DataInterna = DateAdd("s", 1, DataInterna)
    ' IID 33AD4EE1 = VB6._TextBox; slot +A4 = put_Text.
    CampoDataHora.Text = Format$(DataInterna, "HH:MM:SS")
    Temporizador.Enabled = True
End Sub

' 004B9E10: somente decisao e efeitos escalares, sem chamar sorteio/SQL.
' Modelo: 0 = termina sem acao adicional; 1 = ramo de finalizacao;
' 2 = ramo de consumo. Valores do enum sao analiticos, nao do PE.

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
    ' 004C1914 -> 004C1B16
End Sub
Public Sub SortearBolaOLD()
    ' 004D1AE4 -> 004D1CE6
End Sub
Public Sub MostraCartelaMaisAvancadaOLD()
    ' 004D3FC4 -> 004D41C6
End Sub
Public Sub CodigoAntigo()
    ' 004D7B04 -> 004D7D06
End Sub

' 004B8D84..004B8EDC: calculo do texto de contagem regressiva.
' Chamador verifica flag +36; timer +308 foi desabilitado antes.
Public Function TextoContagemInicio(ByVal DataInterna As Date, ByVal Data44 As Date) As String
    Dim Segundos As Long, Minutos As Integer, Resto As Integer
    Segundos = DateDiff("s", DataInterna, Data44) ' 004B8DD0
    Minutos = CInt(Segundos \ 60) ' 004B8DFC
    Resto = CInt(Segundos Mod 60) ' 004B8E1A
    TextoContagemInicio = Format$(Minutos, "00") & ":" & Format$(Resto, "00")
End Function

' 004C1220: despachante CalcValores, ambos ramos da comparacao
' com 004DC280 convergem no mesmo slot para cada tipo.
' Resultado representa offset de vtable, nao enum de negocio.
Public Function SlotCalcValores(ByVal Tipo78 As Long) As Long
    Select Case Tipo78
        Case 2: SlotCalcValores = &H784 ' 004C130A/004C1322
        Case 3, 4: SlotCalcValores = &H794 ' 004C136F/004C1387
        Case Else: SlotCalcValores = 0 ' sem chamada de calculo
    End Select
End Function
