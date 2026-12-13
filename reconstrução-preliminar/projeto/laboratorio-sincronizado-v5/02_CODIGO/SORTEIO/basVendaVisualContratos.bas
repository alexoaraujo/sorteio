Attribute VB_Name = "basVendaVisualContratos"
Option Explicit
' Static contracts for synthetic data only; no live ADO or COM.
Public Function ComandoPorRecordsetDE(ByVal ID As Long) As Long
    Select Case ID
        Case &H00000596: ComandoPorRecordsetDE = &H000003FE
        Case &H00000433: ComandoPorRecordsetDE = &H0000042B
        Case &H000004FF: ComandoPorRecordsetDE = &H00000434
        Case &H00000500: ComandoPorRecordsetDE = &H00000448
        Case &H00000501: ComandoPorRecordsetDE = &H0000044E
        Case &H00000517: ComandoPorRecordsetDE = &H0000045A
        Case &H0000047D: ComandoPorRecordsetDE = &H00000478
        Case &H0000053B: ComandoPorRecordsetDE = &H000004A8
        Case &H00000558: ComandoPorRecordsetDE = &H000004AC
        Case &H000004C9: ComandoPorRecordsetDE = &H000004C0
        Case &H000004CC: ComandoPorRecordsetDE = &H000004CA
        Case &H000004D5: ComandoPorRecordsetDE = &H000004CD
        Case &H00000583: ComandoPorRecordsetDE = &H000004D6
        Case &H000004E1: ComandoPorRecordsetDE = &H000004DC
        Case &H00000512: ComandoPorRecordsetDE = &H00000509
        Case &H0000052D: ComandoPorRecordsetDE = &H00000528
        Case &H00000534: ComandoPorRecordsetDE = &H0000052F
        Case &H00000537: ComandoPorRecordsetDE = &H00000535
    End Select
End Function
Public Function NomeRecordsetDE(ByVal ID As Long) As String
    Select Case ID
        Case &H00000596: NomeRecordsetDE = "rsqryNRodadaAtual"
        Case &H00000433: NomeRecordsetDE = "rsqryVerBolaSorteada"
        Case &H000004FF: NomeRecordsetDE = "rsqryCartelasRodada"
        Case &H00000500: NomeRecordsetDE = "rsqryJogadoresBaterLinha"
        Case &H00000501: NomeRecordsetDE = "rsqryJogadoresBaterBingo"
        Case &H00000517: NomeRecordsetDE = "rsqryBuscaConfigRodada"
        Case &H0000047D: NomeRecordsetDE = "rsqryVerStatusRodada"
        Case &H0000053B: NomeRecordsetDE = "rsqryCadConfigGeralPreVenda"
        Case &H00000558: NomeRecordsetDE = "rsqryCadConfigGeralRodada"
        Case &H000004C9: NomeRecordsetDE = "rsqryBuscaVlConfigRodadaGeral"
        Case &H000004CC: NomeRecordsetDE = "rsqryCadTipoJogada"
        Case &H000004D5: NomeRecordsetDE = "rsqryCadJogoRodadaAtual"
        Case &H00000583: NomeRecordsetDE = "rsqryBuscaJogoRodada"
        Case &H000004E1: NomeRecordsetDE = "rsqryBuscaCadJogada"
        Case &H00000512: NomeRecordsetDE = "rsqrySeleJogadorPreVenda"
        Case &H0000052D: NomeRecordsetDE = "rsqryAchaVlArrecRodada"
        Case &H00000534: NomeRecordsetDE = "rsqryBuscaValoresRodada"
        Case &H00000537: NomeRecordsetDE = "rsqrySeleTodasCartelas"
    End Select
End Function
Public Function IndiceLimpaBolasRecentes(ByVal VA As Long) As Integer
    Select Case VA
        Case &H004BCFA8: IndiceLimpaBolasRecentes = 1
        Case &H004BD096: IndiceLimpaBolasRecentes = 2
        Case &H004BD184: IndiceLimpaBolasRecentes = 3
        Case &H004BD272: IndiceLimpaBolasRecentes = 4
    End Select
End Function
Public Function SetterLimpaTela(ByVal VA As Long) As String
    Select Case VA
        Case &H004BCF18: SetterLimpaTela = "imgBolaSorteada|Picture.putref|Nothing"
        Case &H004BCFA8: SetterLimpaTela = "lblBolasRecentes|Item|1"
        Case &H004BD096: SetterLimpaTela = "lblBolasRecentes|Item|2"
        Case &H004BD184: SetterLimpaTela = "lblBolasRecentes|Item|3"
        Case &H004BD272: SetterLimpaTela = "lblBolasRecentes|Item|4"
        Case &H004BD4EB: SetterLimpaTela = "lblRodada|ForeColor.put|0"
        Case &H004BD570: SetterLimpaTela = "lblRodada|Top.put|120"
        Case &H004BD5F5: SetterLimpaTela = "lblRodada|Height.put|255"
        Case &H004BD702: SetterLimpaTela = "lblAviso|ForeColor.put|0"
        Case &H004BD784: SetterLimpaTela = "lblAviso|Alignment.put|2"
    End Select
End Function
Public Function RefreshLabelObservado(ByVal VA As Long) As Boolean
    Select Case VA
        Case &H004B3F30: RefreshLabelObservado = True
        Case &H004B8097: RefreshLabelObservado = True
        Case &H004BA0C3: RefreshLabelObservado = True
        Case &H004B2344: RefreshLabelObservado = True
        Case &H004B1A13: RefreshLabelObservado = True
        Case &H004B0C80: RefreshLabelObservado = True
        Case &H004BA4CF: RefreshLabelObservado = True
        Case &H004BAB2C: RefreshLabelObservado = True
        Case &H004CDE2B: RefreshLabelObservado = True
        Case &H004D14CF: RefreshLabelObservado = True
        Case &H004D16EE: RefreshLabelObservado = True
        Case &H004D1E5F: RefreshLabelObservado = True
        Case &H004D327D: RefreshLabelObservado = True
        Case &H004D338D: RefreshLabelObservado = True
        Case &H004D46B9: RefreshLabelObservado = True
        Case &H004D4B59: RefreshLabelObservado = True
        Case &H004D6A92: RefreshLabelObservado = True
    End Select
End Function
' Both recordsets: State <> 0 -> Close; no bitmask substitution.
Public Function FechaAntesConsultaVenda(ByVal Estado As Long) As Boolean
    FechaAntesConsultaVenda = (Estado <> 0)
End Function
' Original gate is NOT BOF OR NOT EOF, not a test for both false.
Public Function LeCamposVenda(ByVal BOFValor As Boolean, ByVal EOFValor As Boolean) As Boolean
    LeCamposVenda = (Not BOFValor) Or (Not EOFValor)
End Function
' 004BF809 passes VT_BYREF|VT_I4, not a new Variant copyback.
' Return a copy for offline assertions only.
Public Function ArgumentoBuscaValores(ByVal IDRodada As Long) As Long
    ArgumentoBuscaValores = IDRodada
End Function
