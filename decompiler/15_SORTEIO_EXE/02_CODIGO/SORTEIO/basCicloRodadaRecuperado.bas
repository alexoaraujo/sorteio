Attribute VB_Name = "basCicloRodadaRecuperado"
Option Explicit

' Recortes analiticos do caminho normal, exclusivamente para testes offline.
' Nomes e tipos dos campos recuperados em 004D7D70.
' Nao e layout binario; nao usar CopyMemory ou executar banco/controles reais.
Public Type EstadoCicloRecuperado
    Fl_AguardandoInicio As Boolean
    Fl_RodadaEmAndamento As Boolean
    Fl_SorteioEmAndamento As Boolean
    Fl_PrimeiraRodada As Boolean
    Fl_Pausa As Boolean
    Dt_IniProxSorteio As Date
    Dt_IniSorteioAtual As Date
End Type

' Entrada 004B0730 - CancelarRodada.
' 004B078F-004B07C0: Missing e substituido por Boolean True.
' 004B07DD: se True solicita confirmacao; 004B0874 aceita vbYes.
Public Function ConfirmacaoInterrupcao(ByVal Resposta As Long, _
    Optional ByVal Solicitar As Variant) As Boolean
    Dim Perguntar As Boolean
    If IsMissing(Solicitar) Then
        Perguntar = True
    Else
        Perguntar = CBool(Solicitar)
    End If
    ConfirmacaoInterrupcao = (Not Perguntar Or Resposta = vbYes)
End Function

' 004B0DA9/004B0DB9/004B0DC9: APOS chamadas externas.
' Nao e uma operacao de cancelamento nem substitui o binder.
Public Sub EstadoAposInterrupcao(ByRef E As EstadoCicloRecuperado)
    E.Fl_AguardandoInicio = True
    E.Fl_RodadaEmAndamento = False
    E.Fl_SorteioEmAndamento = False
End Sub

' Entrada 004B2140 - cmdPause_Click.
' 004B21B5; 004B2213/004B227A: DISPID 8001000D.
' Os booleanos representam valores de propriedades, sem nome definitivo.
Public Sub EstadoPause(ByRef E As EstadoCicloRecuperado, _
    ByRef Prop3B0 As Boolean, ByRef Prop3B4 As Boolean, ByRef Legenda As String)
    E.Fl_Pausa = True
    Prop3B0 = False
    Prop3B4 = True
    Legenda = "Pr" & ChrW(243) & "x" ' 004B22B0
End Sub

' Entrada 004B2610 - cmdPlay_Click.
' 004B2685: ramo de rodada ja em andamento (004B269B-004B2933).
Public Function EstadoPlayRodadaAtiva(ByRef E As EstadoCicloRecuperado, _
    ByRef Prop3B0 As Boolean, ByRef Prop3B4 As Boolean, _
    ByRef Prop3C0 As Boolean) As Boolean
    If Not E.Fl_RodadaEmAndamento Then Exit Function
    E.Fl_Pausa = False
    Prop3B4 = False
    Prop3B0 = True
    Prop3C0 = True
    EstadoPlayRodadaAtiva = True
End Function

' 004B29ED-004B2A09: caminho sem programacao so quando BOF AND EOF.
Public Function ProgramacaoVazia(ByVal BOFValor As Boolean, _
    ByVal EOFValor As Boolean) As Boolean
    ProgramacaoVazia = BOFValor And EOFValor
End Function

' 004B3258/004B351B: somente vbYes chega ao ponto comum 004B3598.
' 004B35A2: grava Fl_PrimeiraRodada antes do slot +75C.
' Nao chama o slot nem decide se uma rodada deve ser retomada.
Public Function EstadoAntesSlot75C(ByVal Resposta As Long, _
    ByRef E As EstadoCicloRecuperado) As Boolean
    If Resposta <> vbYes Then Exit Function
    E.Fl_PrimeiraRodada = True
    EstadoAntesSlot75C = True
End Function

' Entradas 004CD2C0 - FinalizarVenda e 004CDC20 - IniciarJogo.
' 004CD437 e 004CDD97: textos exatos dos dois eventos.
Public Function AvisoFinalizarVenda() As String
    AvisoFinalizarVenda = "Venda de Bilhetes Finalizada !!!"
End Function
Public Function AvisoIniciarJogo() As String
    AvisoIniciarJogo = "Aguarde...Iniciando Jogo"
End Function

' 004CDEE0-004CDF08: Not do Variant retornado por +710, convertido
' por __vbaBoolVarNull. Adaptador restrito a entrada Boolean.
Public Function ProssegueAposValidacao(ByVal Resultado As Boolean) As Boolean
    ProssegueAposValidacao = Resultado
End Function

' 004CD729/004CD732: ramo de tipo 2 ou 3, apos slot +76C.
' Retorna apenas a classificacao do ramo; nao atualiza nenhum registro.
Public Function TipoNoRamoAcumulado(ByVal TipoRodada As Long) As Boolean
    TipoNoRamoAcumulado = (TipoRodada = 2 Or TipoRodada = 3)
End Function

' Entrada 004BE0F0 - ProcessaPreReserva.
' 004BE91D/004BE92E e 004BF11B/004BF12C: conversoes dos campos.
' Somente dados sinteticos, nenhum binder ou persistencia.
Public Sub ConverterCamposPreReserva(ByVal ValorJogador As Variant, _
    ByVal ValorQuantidade As Variant, ByRef CdJogador As Long, ByRef Qt As Integer)
    Qt = CInt(ValorQuantidade)
    CdJogador = CLng(ValorJogador)
End Sub
