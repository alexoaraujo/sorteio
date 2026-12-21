VERSION 5.00
Object = "{00000000-0000-0000-0000-000000000000}##0"; "ssa3d30.ocx"
Begin VB.Form frmProgramacao 'Offset: 0003B13E
  Caption = "Programação Diária das Rodadas"
  ScaleMode = 1
  AutoRedraw = False
  FontTransparent = True
  'Icon = n/a
  LinkTopic = "Form1"
  ControlBox = 0   'False
  ClipControls = 0   'False
  ClientLeft = 60
  ClientTop = 345
  ClientWidth = 6615
  ClientHeight = 5745
  StartUpPosition = 2 'CenterScreen
  Begin Threed.SSPanel SSPanel1 'Offset: 0003B1A3
    Left = 0
    Top = 0
    Width = 6615
    Height = 5775
    Tag = "F=0"
    TabIndex = 5
    OleObjectBlob = "frmProgramacao.frx":0000
    Begin TDBDate6Ctl.TDBDate txtDataInicio 'Offset: 0003B233
      Left = 120
      Top = 240
      Width = 1305
      Height = 300
      TabIndex = 0
      OleObjectBlob = "frmProgramacao.frx":0066
    End
    Begin Threed.SSCommand cmdVisualizar 'Offset: 0003B580
      Left = 5520
      Top = 75
      Width = 1095
      Height = 450
      TabIndex = 4
      OleObjectBlob = "frmProgramacao.frx":0388
    End
    Begin TDBTime6Ctl.TDBTime txtHoraInicio 'Offset: 0003B61B
      Left = 1440
      Top = 240
      Width = 1095
      Height = 300
      TabIndex = 1
      OleObjectBlob = "frmProgramacao.frx":03FB
    End
    Begin TDBTime6Ctl.TDBTime txtHoraFim 'Offset: 0003B81E
      Left = 4200
      Top = 240
      Width = 1095
      Height = 300
      TabIndex = 3
      OleObjectBlob = "frmProgramacao.frx":05D3
    End
    Begin TDBNumber6Ctl.TDBNumber txtVl_Cartela 'Offset: 0003BA1E
      Left = 1440
      Top = 720
      Width = 1620
      Height = 315
      TabIndex = 9
      Verb = 14416
      ObjectVerbs = "frmProgramacao.frx":07AB
    End
    Begin TDBNumber6Ctl.TDBNumber txtQt_BolaMaxima 'Offset: 0003BCE9
      Left = 4800
      Top = 720
      Width = 1620
      Height = 315
      TabIndex = 13
      Verb = 14416
      ObjectVerbs = "frmProgramacao.frx":0A19
    End
    Begin TDBNumber6Ctl.TDBNumber txtVl_Serie 'Offset: 0003BF9E
      Left = 1440
      Top = 1080
      Width = 1620
      Height = 315
      TabIndex = 10
      Verb = 14416
      ObjectVerbs = "frmProgramacao.frx":0C87
    End
    Begin TDBNumber6Ctl.TDBNumber txtVl_Linha 'Offset: 0003C265
      Left = 1440
      Top = 1440
      Width = 1620
      Height = 315
      TabIndex = 11
      Verb = 14416
      ObjectVerbs = "frmProgramacao.frx":0EF5
    End
    Begin SSDataWidgets_B_OLEDB.SSOleDBCombo cboTipoRodada 'Offset: 0003C52C
      Left = 4800
      Top = 1080
      Width = 1620
      Height = 315
      Tag = "SSDBCombo"
      TabIndex = 14
      OleObjectBlob = "frmProgramacao.frx":1163
    End
    Begin SSDataWidgets_B_OLEDB.SSOleDBCombo cboTipoSerie 'Offset: 0003C75C
      Left = 4800
      Top = 1440
      Width = 1620
      Height = 315
      Tag = "SSOleDBCombo"
      TabIndex = 15
      OleObjectBlob = "frmProgramacao.frx":1344
    End
    Begin TDBNumber6Ctl.TDBNumber txtVl_Bingo 'Offset: 0003C97F
      Left = 1440
      Top = 1800
      Width = 1620
      Height = 315
      TabIndex = 12
      Verb = 14416
      ObjectVerbs = "frmProgramacao.frx":1505
    End
    Begin TDBNumber6Ctl.TDBNumber txtQt_CartJogador 'Offset: 0003CC46
      Left = 4800
      Top = 1800
      Width = 1620
      Height = 315
      TabIndex = 16
      Verb = 14416
      ObjectVerbs = "frmProgramacao.frx":1773
    End
    Begin Threed.SSCommand cmdProcessar 'Offset: 0003CF05
      Left = 5640
      Top = 2520
      Width = 975
      Height = 375
      TabIndex = 17
      OleObjectBlob = "frmProgramacao.frx":19E1
    End
    Begin TDBNumber6Ctl.TDBNumber txtIntervalo 'Offset: 0003CFAD
      Left = 4800
      Top = 2250
      Width = 735
      Height = 300
      TabIndex = 18
      OleObjectBlob = "frmProgramacao.frx":1A62
    End
    Begin TDBTime6Ctl.TDBTime txtHr_Inicio 'Offset: 0003D1D5
      Left = 2280
      Top = 2280
      Width = 1095
      Height = 300
      TabIndex = 19
      OleObjectBlob = "frmProgramacao.frx":1C5C
    End
    Begin TDBTime6Ctl.TDBTime txtHr_Fim 'Offset: 0003D3D7
      Left = 2280
      Top = 2640
      Width = 1095
      Height = 300
      TabIndex = 20
      OleObjectBlob = "frmProgramacao.frx":1E34
    End
    Begin TrueOleDBGrid60.TDBGrid grd 'Offset: 0003D5D6
      Left = 0
      Top = 3000
      Width = 6615
      Height = 2175
      Tag = "TDBGrid"
      TabIndex = 32
      OleObjectBlob = "frmProgramacao.frx":200C
    End
    Begin Threed.SSCommand cmdFechar 'Offset: 0004319C
      Left = 6120
      Top = 5280
      Width = 450
      Height = 375
      TabIndex = 33
      OleObjectBlob = "frmProgramacao.frx":7B9C
    End
    Begin Threed.SSCommand cmdAtualizar 'Offset: 0004353D
      Left = 5640
      Top = 5280
      Width = 450
      Height = 375
      TabIndex = 34
      OleObjectBlob = "frmProgramacao.frx":7F19
    End
    Begin TDBDate6Ctl.TDBDate txtDataFim 'Offset: 00043BE7
      Left = 2880
      Top = 240
      Width = 1305
      Height = 300
      TabIndex = 2
      OleObjectBlob = "frmProgramacao.frx":859C
    End
    Begin TDBDate6Ctl.TDBDate txtDt_Inicio 'Offset: 00043F31
      Left = 960
      Top = 2280
      Width = 1305
      Height = 300
      TabIndex = 37
      OleObjectBlob = "frmProgramacao.frx":88BE
    End
    Begin TDBDate6Ctl.TDBDate txtDt_Fim 'Offset: 0004427D
      Left = 960
      Top = 2640
      Width = 1305
      Height = 300
      TabIndex = 38
      OleObjectBlob = "frmProgramacao.frx":8BE0
    End
    Begin Threed.SSCommand cmdChecaInconsistencia 'Offset: 000445C6
      Left = 2160
      Top = 5415
      Width = 2415
      Height = 255
      TabIndex = 39
      OleObjectBlob = "frmProgramacao.frx":8F02
    End
    Begin Threed.SSCommand cmdApagar 'Offset: 00044685
      Left = 120
      Top = 5280
      Width = 450
      Height = 375
      TabIndex = 40
      OleObjectBlob = "frmProgramacao.frx":8F90
      ToolTipText = "Apagar a programação do período selecionado"
    End
    Begin VB.Label lblQtInconsistencias 'Offset: 00044D43
      Caption = "Há XXX Inconsistências"
      ForeColor = &H80&
      Left = 600
      Top = 5280
      Width = 1455
      Height = 375
      TabIndex = 41
      Alignment = 2 'Center
      BackStyle = 0 'Transparent
      BeginProperty Font
        Name = "MS Sans Serif"
        Size = 8,25
        Charset = 0
        Weight = 700
        Underline = 0 'False
        Italic = 0 'False
        Strikethrough = 0 'False
      EndProperty
    End
    Begin VB.Line Line1 'Offset: 00044DAA
      X1 = 0
      Y1 = 600
      X2 = 6600
      Y2 = 600
      BorderWidth = 2
    End
    Begin VB.Label Label15 'Offset: 00044DD1
      Caption = "a"
      Left = 2520
      Top = 270
      Width = 375
      Height = 255
      Visible = 0   'False
      TabIndex = 36
      Alignment = 2 'Center
      BackStyle = 0 'Transparent
      BeginProperty Font
        Name = "MS Sans Serif"
        Size = 8,25
        Charset = 0
        Weight = 700
        Underline = 0 'False
        Italic = 0 'False
        Strikethrough = 0 'False
      EndProperty
    End
    Begin VB.Label lblQt_Rodada 'Offset: 00044E13
      Caption = "X Rodadas"
      ForeColor = &HC00000&
      Left = 2160
      Top = 5205
      Width = 2415
      Height = 255
      TabIndex = 35
      Alignment = 2 'Center
      BackStyle = 0 'Transparent
      BeginProperty Font
        Name = "MS Sans Serif"
        Size = 8,25
        Charset = 0
        Weight = 700
        Underline = 0 'False
        Italic = 0 'False
        Strikethrough = 0 'False
      EndProperty
    End
    Begin VB.Line Line2 'Offset: 00044E65
      X1 = 120
      Y1 = 2160
      X2 = 6420
      Y2 = 2160
    End
    Begin VB.Label Label5 'Offset: 00044E89
      Caption = "Valor da Cartela"
      Left = 120
      Top = 720
      Width = 1215
      Height = 255
      TabIndex = 31
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label11 'Offset: 00044EBC
      Caption = "Qt. Bola Máxima"
      Left = 3480
      Top = 720
      Width = 1215
      Height = 255
      TabIndex = 30
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label6 'Offset: 00044EEF
      Caption = "Valor da Série"
      Left = 120
      Top = 1080
      Width = 1095
      Height = 255
      TabIndex = 29
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label7 'Offset: 00044F20
      Caption = "Valor da Linha"
      Left = 120
      Top = 1440
      Width = 1095
      Height = 255
      TabIndex = 28
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label4 'Offset: 00044F51
      Caption = "Tipo da Rodada"
      Left = 3480
      Top = 1080
      Width = 1215
      Height = 255
      TabIndex = 27
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label12 'Offset: 00044F82
      Caption = "Tipo da Série"
      Left = 3480
      Top = 1440
      Width = 1215
      Height = 255
      TabIndex = 26
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label8 'Offset: 00044FB3
      Caption = "Valor do Bingo"
      Left = 120
      Top = 1800
      Width = 1095
      Height = 255
      TabIndex = 25
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label13 'Offset: 00044FE4
      Caption = "Qt. Cart. Jogador"
      Left = 3480
      Top = 1800
      Width = 1215
      Height = 255
      TabIndex = 24
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label2 'Offset: 00045019
      Caption = "Hora Inicial"
      Left = 120
      Top = 2320
      Width = 855
      Height = 255
      TabIndex = 23
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label3 'Offset: 00045048
      Caption = "Intervalo  a  cada                    minutos"
      Left = 3480
      Top = 2280
      Width = 3015
      Height = 255
      TabIndex = 22
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label9 'Offset: 00045098
      Caption = "Hora Final"
      Left = 120
      Top = 2700
      Width = 855
      Height = 255
      TabIndex = 21
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label14 'Offset: 000450C5
      Caption = "Hora Inicial"
      Left = 2040
      Top = 0
      Width = 855
      Height = 255
      Visible = 0   'False
      TabIndex = 8
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label10 'Offset: 000450F7
      Caption = "Hora Final"
      Left = 3000
      Top = 30
      Width = 855
      Height = 255
      Visible = 0   'False
      TabIndex = 7
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label1 'Offset: 00045127
      Caption = "Programação de"
      Left = 120
      Top = 30
      Width = 1215
      Height = 255
      TabIndex = 6
      BackStyle = 0 'Transparent
    End
  End
End

Attribute VB_Name = "frmProgramacao"


Private Sub txtVl_Serie_UnknownEvent_11(arg_C) '49B7D0
  Dim var_B8 As Err
  loc_0049B835: On Error GoTo loc_0049B896
  loc_0049B855: var_B8 = frmProgramacao.txtVl_Cartela_UnknownEvent_11
  loc_0049B891: GoTo loc_0049BA93
  loc_0049B896: ' Referenced from: 0049B835
  loc_0049B8A5: var_28 = "txtVl_Serie_KeyPress"
  loc_0049B8F2: If Proc_16_0_4D89D0("frmProgramacao") <> 3 Then
  loc_0049B8FB:   If var_E4 = 4 Then GoTo loc_0049BA73
  loc_0049B908:   If var_E4 = 5 Then GoTo loc_0049BA84
  loc_0049B90E:   GoTo loc_0049BA93
  loc_0049B918: Else
  loc_0049B91F:   var_800C = Err
  loc_0049B96E:   var_8010 = Err
  loc_0049B97F:   var_B8 = Err
  loc_0049B99B:   var_B4 = Err.Number
  loc_0049B9A0:   var_BC = var_B4
  loc_0049BA02:   Err = var_B4
  loc_0049BA07:   var_C4 = Err
  loc_0049BA71:   GoTo loc_0049BA93
  loc_0049BA7C:   var_8014 = Resume(-2)
  loc_0049BA82:   GoTo loc_0049BA93
  loc_0049BA8D:   var_8018 = Resume(-1)
  loc_0049BA93: End If
  loc_0049BA93: ' Referenced from: 0049BA71
  loc_0049BA93: ' Referenced from: 0049BA82
  loc_0049BA93: Exit Sub
  loc_0049BA9E: GoTo loc_0049BAE2
  loc_0049BAE1: Exit Sub
  loc_0049BAE2: ' Referenced from: 0049BA9E
End Sub

Private Sub txtVl_Linha_UnknownEvent_11(arg_C) '49B490
  Dim var_B8 As Err
  loc_0049B4F5: On Error GoTo loc_0049B556
  loc_0049B515: var_B8 = frmProgramacao.txtVl_Cartela_UnknownEvent_11
  loc_0049B551: GoTo loc_0049B753
  loc_0049B556: ' Referenced from: 0049B4F5
  loc_0049B565: var_28 = "txtVl_Linha_KeyPress"
  loc_0049B5B2: If Proc_16_0_4D89D0("frmProgramacao") <> 3 Then
  loc_0049B5BB:   If var_E4 = 4 Then GoTo loc_0049B733
  loc_0049B5C8:   If var_E4 = 5 Then GoTo loc_0049B744
  loc_0049B5CE:   GoTo loc_0049B753
  loc_0049B5D8: Else
  loc_0049B5DF:   var_800C = Err
  loc_0049B62E:   var_8010 = Err
  loc_0049B63F:   var_B8 = Err
  loc_0049B65B:   var_B4 = Err.Number
  loc_0049B660:   var_BC = var_B4
  loc_0049B6C2:   Err = var_B4
  loc_0049B6C7:   var_C4 = Err
  loc_0049B731:   GoTo loc_0049B753
  loc_0049B73C:   var_8014 = Resume(-2)
  loc_0049B742:   GoTo loc_0049B753
  loc_0049B74D:   var_8018 = Resume(-1)
  loc_0049B753: End If
  loc_0049B753: ' Referenced from: 0049B731
  loc_0049B753: ' Referenced from: 0049B742
  loc_0049B753: Exit Sub
  loc_0049B75E: GoTo loc_0049B7A2
  loc_0049B7A1: Exit Sub
  loc_0049B7A2: ' Referenced from: 0049B75E
End Sub

Private Sub cmdApagar_UnknownEvent_9 '490F00
  Dim var_C8 As Variant
  loc_00490F65: On Error GoTo loc_00491177
  loc_00490F72: Beep
  loc_00490FB8: var_50 = "Programação Diária"
  loc_00490FD2: var_40 = "Confirma exclusão da programação ?"
  loc_00490FED: MsgBox(var_40, 292, var_50, var_60, var_70)
  loc_00491028: If (MsgBox(var_40, 292, var_50, var_60, var_70) = 6) Then
  loc_00491080:   var_8004 = frmProgramacao.Proc_10_16_49BB10(var_80, 0)
  loc_004910A7:   var_C8 = frmProgramacao.lblQtInconsistencias
  loc_004910C1:   var_C8.Caption = global_00418F58
  loc_004910C6:   var_CC = var_C8
  loc_00491163:   frmProgramacao.cmdAtualizar.Enabled = FFFFFFFFh
  loc_00491172: End If
  loc_00491172: GoTo loc_00491374
  loc_00491177: ' Referenced from: 00490F65
  loc_00491186: var_28 = "cmdApagar_Click"
  loc_004911D3: If Proc_16_0_4D89D0("frmProgramacao") <> 3 Then
  loc_004911DC:   If var_F4 = 4 Then GoTo loc_00491354
  loc_004911E9:   If var_F4 = 5 Then GoTo loc_00491365
  loc_004911EF:   GoTo loc_00491374
  loc_004911F9: Else
  loc_00491200:   var_800C = Err
  loc_0049124F:   var_8010 = Err
  loc_00491260:   var_C8 = Err
  loc_0049127C:   var_B4 = Err.Number
  loc_00491281:   var_CC = var_B4
  loc_004912E3:   Err = var_B4
  loc_004912E8:   var_D4 = Err
  loc_00491352:   GoTo loc_00491374
  loc_0049135D:   var_8014 = Resume(-2)
  loc_00491363:   GoTo loc_00491374
  loc_0049136E:   var_8018 = Resume(-1)
  loc_00491374: End If
  loc_00491374: ' Referenced from: 00491352
  loc_00491374: ' Referenced from: 00491363
  loc_00491374: Exit Sub
  loc_00491380: GoTo loc_004913C4
  loc_004913C3: Exit Sub
  loc_004913C4: ' Referenced from: 00491380
End Sub

Private Sub cmdProcessar_UnknownEvent_9 '494DD0
  Dim var_118 As Variant
  loc_00494E35: On Error GoTo loc_004965AA
  loc_00494FA5: var_28 = frmProgramacao.txtDt_Fim.DispID_0000 & global_0041961C & frmProgramacao.txtHr_Fim.DispID_0000
  loc_00495030: frmProgramacao.grd.DispID_0009
  loc_00495055: var_38 = frmProgramacao.txtDt_Inicio.DispID_0000 & global_0041961C & frmProgramacao.txtHr_Inicio.DispID_0000
  loc_0049505B: var_34 = var_2C
  loc_00495158: If CBool((frmProgramacao.cboTipoRodada.DispID_002E <> 0) And (frmProgramacao.txtVl_Cartela.DispID_0000 = 0)) Then
  loc_00495165:   Beep
  loc_004951AE:   var_68 = "Programação Diária"
  loc_004951D1:   var_58 = "Gerar programação com o Valor da Cartela ZERADO ?"
  loc_004951EF:   MsgBox(var_58, 308, var_68, var_78, var_88)
  loc_0049522D:   If (MsgBox(var_58, 308, var_68, var_78, var_88) = 7) Then
  loc_00495258:     frmProgramacao.txtVl_Cartela.DispID_80011000
  loc_0049526F:   Else
  loc_0049526F:   End If
  loc_004952A4:   ReDim var_BC(0 To 0)
  loc_004952B0:   var_C4 = var_38
  loc_0049531A:   var_50 = "Data = " & Proc_11_19_4AE990(var_BC, 1, Me)
  loc_0049535E:   var_118 = global_52.UnkVCall_000000C0h
  loc_004953CC:   var_110 = global_52.UnkVCall_00000050h
  loc_004953D1:   var_118 = var_110
  loc_00495416:   If var_110 Then
  loc_004954BD:     var_118 = global_52.UnkVCall_00000078h
  loc_00495507:     global_58 = global_58 + 1
  loc_00495514:     global_58 = global_58+1
  loc_00495539:     var_118 = frmProgramacao.lblQt_Rodada
  loc_004955C6:     var_C4 = (global_58 > 1)
  loc_00495625:     var_F4 = (global_58 = 0)
  loc_0049568B:     var_118.Caption = CStr(IIf((global_58 = 0), global_00418F58, CStr(global_58) & " Rodada" & IIf((global_58 > 1), "s", global_00418F58)))
  loc_00495690:     var_11C = var_118
  loc_00495729:   End If
  loc_00495733:   var_D4 = var_38
  loc_0049573C:   var_D0 = var_34
  loc_0049574C:   var_C4 = "data"
  loc_004957D5:   var_118 = global_52.UnkVCall_00000100h
  loc_0049581B:   var_C4 = "Vl_Cartela"
  loc_00495852:   var_58 = frmProgramacao.txtVl_Cartela.DispID_0000
  loc_004958C5:   var_118 = global_52.UnkVCall_00000100h
  loc_0049591D:   var_C4 = "Vl_Serie"
  loc_00495954:   var_58 = frmProgramacao.txtVl_Serie.DispID_0000
  loc_004959C7:   var_118 = global_52.UnkVCall_00000100h
  loc_00495A1F:   var_C4 = "Vl_Linha"
  loc_00495A56:   var_58 = frmProgramacao.txtVl_Linha.DispID_0000
  loc_00495AC9:   var_118 = global_52.UnkVCall_00000100h
  loc_00495B21:   var_C4 = "Vl_Bingo"
  loc_00495B58:   var_58 = frmProgramacao.txtVl_Bingo.DispID_0000
  loc_00495BCB:   var_118 = global_52.UnkVCall_00000100h
  loc_00495C23:   var_C4 = "Qt_BolaMaxima"
  loc_00495C5A:   var_58 = frmProgramacao.txtQt_BolaMaxima.DispID_0000
  loc_00495CCD:   var_118 = global_52.UnkVCall_00000100h
  loc_00495D25:   var_C4 = "TipoSerie"
  loc_00495D5C:   var_58 = frmProgramacao.cboTipoSerie.DispID_002E
  loc_00495DCF:   var_118 = global_52.UnkVCall_00000100h
  loc_00495E27:   var_C4 = "Qt_CartJogador"
  loc_00495E5E:   var_58 = frmProgramacao.txtQt_CartJogador.DispID_0000
  loc_00495ED1:   var_118 = global_52.UnkVCall_00000100h
  loc_00495F29:   var_C4 = "TipoRodada"
  loc_00495F60:   var_58 = frmProgramacao.cboTipoRodada.DispID_002E
  loc_00495FD3:   var_118 = global_52.UnkVCall_00000100h
  loc_0049603F:   var_C4 = "Fl_HabilitarPreVenda"
  loc_004960C8:   var_118 = global_52.UnkVCall_00000100h
  loc_00496122:   var_C4 = "Situacao"
  loc_004961AB:   var_118 = global_52.UnkVCall_00000100h
  loc_0049628E:   var_118 = global_52.UnkVCall_000000ACh
  loc_004962D4:   DoEvents
  loc_00496310:   var_C4 = var_38
  loc_00496350:   var_38 = DateAdd("n", frmProgramacao.txtIntervalo.DispID_0000, )
  loc_0049636F:   GoTo loc_0049526F
  loc_004963D5:   var_118 = global_52.UnkVCall_000000C0h
  loc_0049642F:   global_52.UnkVCall_000000D4h
  loc_00496437:   var_118 = global_52.UnkVCall_000000D4h
  loc_00496483:   var_C4 = global_52
  loc_004964E1:   frmProgramacao.grd.DispID_0009
  loc_004964FA:   Beep
  loc_00496581:   MsgBox("Processo Concluído !!!", 64, "Programação Diária", 10, 10)
  loc_004965A5: End If
  loc_004965A5: GoTo loc_004967B0
  loc_004965AA: ' Referenced from: 00494E35
  loc_004965B9: var_40 = "cmdProcessar_Click"
  loc_00496606: If Proc_16_0_4D89D0("frmProgramacao") <> 3 Then
  loc_0049660F:   If var_188 = 4 Then GoTo loc_00496790
  loc_0049661C:   If var_188 = 5 Then GoTo loc_004967A1
  loc_00496622:   GoTo loc_004967B0
  loc_0049662C: Else
  loc_00496633:   var_8024 = Err
  loc_00496685:   var_8028 = Err
  loc_00496696:   var_118 = Err
  loc_004966B2:   var_114 = Err.Number
  loc_004966B7:   var_11C = var_114
  loc_0049671C:   Err = var_114
  loc_00496721:   var_124 = Err
  loc_0049678E:   GoTo loc_004967B0
  loc_00496799:   var_802C = Resume(-2)
  loc_0049679F:   GoTo loc_004967B0
  loc_004967AA:   var_8030 = Resume(-1)
  loc_004967B0: End If
  loc_004967B0: ' Referenced from: 0049678E
  loc_004967B0: ' Referenced from: 0049679F
  loc_004967B0: Exit Sub
  loc_004967BC: GoTo loc_00496827
  loc_00496826: Exit Sub
  loc_00496827: ' Referenced from: 004967BC
End Sub

Private Sub cmdChecaInconsistencia_UnknownEvent_9 '493D60
  Dim var_44 As Variant
  Dim var_48 As Variant
  Dim var_E4 As frmProgramacao.grd
  Dim var_D4 As Variant
  loc_00493DC5: On Error GoTo loc_0049479B
  loc_00493E30: var_5C = frmProgramacao.grd.DispID_006B
  loc_00493E3A: var_8004 = CBool(var_5C)
  loc_00493EB2: If Not ((CBool(var_5C) And CBool(frmProgramacao.grd.DispID_006C))) Then
  loc_00493EDA:   frmProgramacao.grd.DispID_0067
  loc_00493EEC: End If
  loc_00493F0A: Set var_E4 = frmProgramacao.grd
  loc_00493F52: If Not (CBool(var_E4.DispID_006C)) Then
  loc_00493F7F:   var_94 = "Data"
  loc_00493FEC:   Set var_44 = frmProgramacao.grd
  loc_00493FF7:   var_5C = var_44.DispID_0008
  loc_0049400C:   Set var_48 = var_44.DispID_0008
  loc_00494017:   var_6C = var_48.DispID_0041C6D8
  loc_00494043:   var_B4 = var_30
  loc_004940D4:   If CLng(DateDiff("s", var_30, var_48.DispID_0041C6D8.DispID_0000, 1, 1)) < 0 Then
  loc_004940F5:     var_94 = "Fl_Inconsistente"
  loc_0049417E:     var_D4 = global_52.UnkVCall_00000100h
  loc_004941D2:     var_34 = var_34(1)
  loc_004941DB:   Else
  loc_004941F6:     var_94 = "Fl_Inconsistente"
  loc_0049427F:     var_D4 = global_52.UnkVCall_00000100h
  loc_004942BE:   End If
  loc_00494362:   var_D4 = global_52.UnkVCall_000000ACh
  loc_004943A8:   var_94 = "Data"
  loc_00494415:   Set var_44 = frmProgramacao.grd
  loc_00494420:   var_5C = var_44.DispID_0008
  loc_00494435:   Set var_48 = var_44.DispID_0008
  loc_00494440:   var_6C = var_48.DispID_0041C6D8
  loc_00494470:   var_30 = var_48.DispID_0041C6D8.DispID_0000
  loc_004944B3:   var_E4.DispID_0069
  loc_004944BC:   GoTo loc_00493F10
  loc_004944C1: End If
  loc_004944E4: If var_34 = 0 Then
  loc_0049450B:   var_D4 = frmProgramacao.lblQtInconsistencias
  loc_00494525:   var_D4.Caption = global_00418F58
  loc_0049452A:   var_D8 = var_D4
  loc_004945D9:   frmProgramacao.cmdAtualizar.Enabled = FFFFFFFFh
  loc_004945ED: Else
  loc_0049460E:   var_D4 = frmProgramacao.lblQtInconsistencias
  loc_004946A2:   var_D4.Caption = CStr("Há " & CStr(var_34) & Chr(13) & "Inconsistências")
  loc_004946A7:   var_D8 = var_D4
  loc_00494787:   frmProgramacao.cmdAtualizar.Enabled = 0
  loc_00494796: End If
  loc_00494796: GoTo loc_004949A4
  loc_0049479B: ' Referenced from: 00493DC5
  loc_004947AA: var_40 = "cmdChecaInconsistencia_Click"
  loc_004947F7: If Proc_16_0_4D89D0("frmProgramacao") <> 3 Then
  loc_00494800:   If var_114 = 4 Then GoTo loc_00494984
  loc_0049480D:   If var_114 = 5 Then GoTo loc_00494995
  loc_00494813:   GoTo loc_004949A4
  loc_0049481D: Else
  loc_00494824:   var_8020 = Err
  loc_00494879:   var_8024 = Err
  loc_0049488A:   var_D4 = Err
  loc_004948A6:   var_D0 = Err.Number
  loc_004948AB:   var_D8 = var_D0
  loc_00494910:   Err = var_D0
  loc_00494915:   var_E0 = Err
  loc_00494982:   GoTo loc_004949A4
  loc_0049498D:   var_8028 = Resume(-2)
  loc_00494993:   GoTo loc_004949A4
  loc_0049499E:   var_802C = Resume(-1)
  loc_004949A4: End If
  loc_004949A4: ' Referenced from: 00494982
  loc_004949A4: ' Referenced from: 00494993
  loc_004949A4: Exit Sub
  loc_004949B0: GoTo loc_004949FB
  loc_004949FA: Exit Sub
  loc_004949FB: ' Referenced from: 004949B0
End Sub

Private Sub txtQt_BolaMaxima_UnknownEvent_1 '49A830
  Dim var_BC As Err
  loc_0049A895: On Error GoTo loc_0049ABB9
  loc_0049A8F4: var_8008 = CDbl(Val(frmProgramacao.txtQt_BolaMaxima.DispID_0044))
  loc_0049A911: GoTo loc_0049A91D
  loc_0049A950: If 0 Then
  loc_0049A96A:   Beep
  loc_0049A9E8:   MsgBox("A Qt. de Bola Máxima não pode ser inferior a 15.", 48, "Programação Diária", 10, 10)
  loc_0049AA09: End If
  loc_0049AA55: var_8010 = CDbl(Val(frmProgramacao.txtQt_BolaMaxima.DispID_0044))
  loc_0049AA72: GoTo loc_0049AA7E
  loc_0049AAB1: If 0 Then
  loc_0049AACB:   Beep
  loc_0049AB49:   MsgBox("A Qt. de Bola Máxima não pode ser superior a 90.", 48, "Programação Diária", 10, 10)
  loc_0049AB6A: End If
  loc_0049AB77: If var_24 Then
  loc_0049ABA2:   frmProgramacao.txtQt_BolaMaxima.DispID_80011000
  loc_0049ABB4: End If
  loc_0049ABB4: GoTo loc_0049ADB6
  loc_0049ABB9: ' Referenced from: 0049A895
  loc_0049ABC8: var_2C = "txtQt_BolaMaxima_LostFocus"
  loc_0049AC15: If Proc_16_0_4D89D0("frmProgramacao") <> 3 Then
  loc_0049AC1E:   If var_EC = 4 Then GoTo loc_0049AD96
  loc_0049AC2B:   If var_EC = 5 Then GoTo loc_0049ADA7
  loc_0049AC31:   GoTo loc_0049ADB6
  loc_0049AC3B: Else
  loc_0049AC42:   var_8018 = Err
  loc_0049AC91:   var_801C = Err
  loc_0049ACA2:   var_BC = Err
  loc_0049ACBE:   var_B8 = Err.Number
  loc_0049ACC3:   var_C0 = var_B8
  loc_0049AD25:   Err = var_B8
  loc_0049AD2A:   var_C8 = Err
  loc_0049AD94:   GoTo loc_0049ADB6
  loc_0049AD9F:   var_8020 = Resume(-2)
  loc_0049ADA5:   GoTo loc_0049ADB6
  loc_0049ADB0:   var_8024 = Resume(-1)
  loc_0049ADB6: End If
  loc_0049ADB6: ' Referenced from: 0049AD94
  loc_0049ADB6: ' Referenced from: 0049ADA5
  loc_0049ADB6: Exit Sub
  loc_0049ADC2: GoTo loc_0049AE06
  loc_0049AE05: Exit Sub
  loc_0049AE06: ' Referenced from: 0049ADC2
End Sub

Private Sub Form_Load() '4975C0
  Dim var_30 As Variant
  Dim var_D0 As Variant
  Dim var_E0 As Command
  Dim var_38 As 0
  Dim var_34 As Err
  loc_00497625: On Error GoTo loc_004995E3
  loc_00497650: var_8004 = Proc_3_0_481A90(Form(), 1, Me)
  loc_00497668: global_56 = &HFFFFFF
  loc_00497675: var_80 = global_00418F58
  loc_004976FC: If (GetSetting("BINGO", "ProgDiaria", "Dt_Inicio", var_80) = global_00418F58) Then
  loc_00497795:   frmProgramacao.txtDataInicio.DispID_0000 = GetSetting("BINGO", "ProgDiaria", "Dt_Inicio", Date)
  loc_004977BE:   var_80 = "15:00:00"
  loc_00497857:   frmProgramacao.txtHoraInicio.DispID_0000 = GetSetting("BINGO", "ProgDiaria", "Hr_Inicio", var_80)
  loc_0049791C:   frmProgramacao.txtDataFim.DispID_0000 = GetSetting("BINGO", "ProgDiaria", "Dt_Fim", DateAdd("d", 1, Date))
  loc_00497949:   var_80 = "01:00:00"
  loc_00497992:   var_801C = GetSetting("BINGO", "ProgDiaria", "Hr_Fim", var_80)
  loc_004979E2:   frmProgramacao.txtHoraFim.DispID_0000 = var_801C
  loc_004979FF: Else
  loc_00497A50:   frmProgramacao.txtDataInicio.DispID_0000 = Date
  loc_00497AC6:   frmProgramacao.txtHoraInicio.DispID_0000 = "15:00:00"
  loc_00497B40:   frmProgramacao.txtDataFim.DispID_0000 = DateAdd("d", 1, Date)
  loc_00497BC0:   frmProgramacao.txtHoraFim.DispID_0000 = "01:00:00"
  loc_00497BCF: End If
  loc_00497C76: frmProgramacao.txtVl_Cartela.DispID_0000 = GetSetting("BINGO", "ProgDiaria", "Vl_Cartela", var_801C)
  loc_00497D2E: frmProgramacao.txtVl_Serie.DispID_0000 = GetSetting("BINGO", "ProgDiaria", "Vl_Serie", GetSetting("BINGO", "ProgDiaria", "Vl_Cartela", var_801C))
  loc_00497D96: var_8028 = GetSetting("BINGO", "ProgDiaria", "Vl_Linha", GetSetting("BINGO", "ProgDiaria", "Vl_Serie", GetSetting("BINGO", "ProgDiaria", "Vl_Cartela", var_801C)))
  loc_00497DE6: frmProgramacao.txtVl_Linha.DispID_0000 = var_8028
  loc_00497E4E: var_802C = GetSetting("BINGO", "ProgDiaria", "Vl_Bingo", GetSetting("BINGO", "ProgDiaria", "Vl_Linha", GetSetting("BINGO", "ProgDiaria", "Vl_Serie", GetSetting("BINGO", "ProgDiaria", "Vl_Cartela", var_801C))))
  loc_00497E9E: frmProgramacao.txtVl_Bingo.DispID_0000 = var_802C
  loc_00497F06: var_8030 = GetSetting("BINGO", "ProgDiaria", "BolaMaxima", GetSetting("BINGO", "ProgDiaria", "Vl_Bingo", GetSetting("BINGO", "ProgDiaria", "Vl_Linha", GetSetting("BINGO", "ProgDiaria", "Vl_Serie", GetSetting("BINGO", "ProgDiaria", "Vl_Cartela", var_801C)))))
  loc_00497F56: frmProgramacao.txtQt_BolaMaxima.DispID_0000 = var_8030
  loc_0049800E: frmProgramacao.cboTipoRodada.DispID_002E = GetSetting("BINGO", "ProgDiaria", "TipoRodada", var_80)
  loc_004980C6: frmProgramacao.cboTipoSerie.DispID_002E = GetSetting("BINGO", "ProgDiaria", "TipoSerie", GetSetting("BINGO", "ProgDiaria", "TipoRodada", var_80))
  loc_0049812E: var_803C = GetSetting("BINGO", "ProgDiaria", "Qt_CartJogador", GetSetting("BINGO", "ProgDiaria", "TipoSerie", GetSetting("BINGO", "ProgDiaria", "TipoRodada", var_80)))
  loc_0049817E: frmProgramacao.txtQt_CartJogador.DispID_0000 = var_803C
  loc_004981A0: global_58 = 0
  loc_004981C7: var_D0 = frmProgramacao.lblQt_Rodada
  loc_004981E1: var_D0.Caption = global_00418F58
  loc_004981E6: var_D4 = var_D0
  loc_00498283: var_8040 = frmProgramacao.Proc_10_16_49BB10(0, 0)
  loc_004982AA: var_D0 = frmProgramacao.lblQtInconsistencias
  loc_004982C4: var_D0.Caption = global_00418F58
  loc_004982C9: var_D4 = var_D0
  loc_0049831A: var_8044 = CreateObject(global_0041C3E0)
  loc_00498325: Set var_30 = CreateObject(global_0041C3E0)
  loc_00498333: Set global_60 = var_30
  loc_00498357: Set var_E0 = CreateObject(global_0041C3E0)
  loc_0049839B: var_80 = var_130
  loc_004983E0: Command.ActiveConnection = var_80
  loc_004983E5: var_D0 = var_E0
  loc_00498439: Command.CommandType = var_80
  loc_0049843E: var_D0 = var_E0
  loc_004984A2: var_8050 = "INSERT INTO Programacao (Data, Vl_Cartela, Vl_Serie, " & "Vl_Linha, Vl_Bingo, Qt_BolaMaxima, TipoSerie, Qt_CartJogador, " & "TipoRodada, Fl_habilitarPreVenda, Situacao) "
  loc_004984DA: Command.CommandText = var_8050 & global_0041D5F0
  loc_004984DF: var_D0 = var_E0
  loc_0049854C: var_34 = Command.Parameters
  loc_00498551: var_D4 = var_34
  loc_004985F3: var_D0 = Command.CreateParameter "Data", 7, 1
  loc_00498632: var_FC = var_30
  loc_00498660: var_38.var_38 = Forms
  loc_00498665: var_DC = var_34
  loc_004986CE: var_34 = Command.Parameters
  loc_004986D3: var_D4 = var_34
  loc_00498775: var_D0 = Command.CreateParameter "Vl_Cartela", 6, 1
  loc_004987E2: var_38.var_38 = Forms
  loc_004987E7: var_DC = var_34
  loc_00498850: var_34 = Command.Parameters
  loc_00498855: var_D4 = var_34
  loc_004988F7: var_D0 = Command.CreateParameter "Vl_Serie", 6, 1
  loc_00498964: var_38.var_38 = Forms
  loc_00498969: var_DC = var_34
  loc_004989D2: var_34 = Command.Parameters
  loc_004989D7: var_D4 = var_34
  loc_00498A79: var_D0 = Command.CreateParameter "Vl_Linha", 6, 1
  loc_00498AE6: var_38.var_38 = Forms
  loc_00498AEB: var_DC = var_34
  loc_00498B54: var_34 = Command.Parameters
  loc_00498B59: var_D4 = var_34
  loc_00498BFB: var_D0 = Command.CreateParameter "Vl_Bingo", 6, 1
  loc_00498C68: var_38.var_38 = Forms
  loc_00498C6D: var_DC = var_34
  loc_00498CD6: var_34 = Command.Parameters
  loc_00498CDB: var_D4 = var_34
  loc_00498D7D: var_D0 = Command.CreateParameter "Qt_BolaMaxima", 2, 1
  loc_00498DEA: var_38.var_38 = Forms
  loc_00498DEF: var_DC = var_34
  loc_00498E58: var_34 = Command.Parameters
  loc_00498E5D: var_D4 = var_34
  loc_00498EFF: var_D0 = Command.CreateParameter "TipoSerie", 16, 1
  loc_00498F6C: var_38.var_38 = Forms
  loc_00498F71: var_DC = var_34
  loc_00498FDA: var_34 = Command.Parameters
  loc_00498FDF: var_D4 = var_34
  loc_00499081: var_D0 = Command.CreateParameter "Qt_CartJogador", 3, 1
  loc_004990EE: var_38.var_38 = Forms
  loc_004990F3: var_DC = var_34
  loc_0049915C: var_34 = Command.Parameters
  loc_00499161: var_D4 = var_34
  loc_00499203: var_D0 = Command.CreateParameter "TipoRodada", 16, 1
  loc_00499270: var_38.var_38 = Forms
  loc_00499275: var_DC = var_34
  loc_004992DE: var_34 = Command.Parameters
  loc_004992E3: var_D4 = var_34
  loc_00499385: var_D0 = Command.CreateParameter "Fl_HabilitarPreVenda", 2, 1
  loc_004993F2: var_38.var_38 = Forms
  loc_004993F7: var_DC = var_34
  loc_00499460: var_34 = Command.Parameters
  loc_00499465: var_D4 = var_34
  loc_00499507: var_D0 = Command.CreateParameter "Situacao", 16, 1
  loc_00499574: var_38.var_38 = Forms
  loc_00499579: var_DC = var_34
  loc_004995DE: GoTo loc_004997E0
  loc_004995E3: ' Referenced from: 00497625
  loc_004995F2: var_28 = "Form_Load"
  loc_0049963F: If Proc_16_0_4D89D0("frmProgramacao") <> 3 Then
  loc_00499648:   If var_1C4 = 4 Then GoTo loc_004997C0
  loc_00499655:   If var_1C4 = 5 Then GoTo loc_004997D1
  loc_0049965B:   GoTo loc_004997E0
  loc_00499665: Else
  loc_0049966C:   var_8088 = Err
  loc_004996BB:   var_808C = Err
  loc_004996CC:   var_D0 = Err
  loc_004996E8:   var_BC = Err.Number
  loc_004996ED:   var_D4 = var_BC
  loc_0049974F:   Err = var_BC
  loc_00499754:   var_DC = Err
  loc_004997BE:   GoTo loc_004997E0
  loc_004997C9:   var_8090 = Resume(-2)
  loc_004997CF:   GoTo loc_004997E0
  loc_004997DA:   var_8094 = Resume(-1)
  loc_004997E0: End If
  loc_004997E0: ' Referenced from: 004997BE
  loc_004997E0: ' Referenced from: 004997CF
  loc_004997E0: Exit Sub
  loc_004997EC: GoTo loc_00499838
  loc_00499837: Exit Sub
  loc_00499838: ' Referenced from: 004997EC
End Sub

Private Sub Form_Unload(Cancel As Integer) '499870
  Dim var_B8 As Err
  loc_004998D5: On Error GoTo loc_00499C58
  loc_00499929: SaveSetting("BINGO", "ProgDiaria", "Vl_Cartela", CStr(frmProgramacao.txtVl_Cartela.DispID_0000))
  loc_00499998: SaveSetting("BINGO", "ProgDiaria", "Vl_Serie", CStr(frmProgramacao.txtVl_Serie.DispID_0000))
  loc_00499A07: SaveSetting("BINGO", "ProgDiaria", "Vl_Linha", CStr(frmProgramacao.txtVl_Linha.DispID_0000))
  loc_00499A76: SaveSetting("BINGO", "ProgDiaria", "Vl_Bingo", CStr(frmProgramacao.txtVl_Bingo.DispID_0000))
  loc_00499AE5: SaveSetting("BINGO", "ProgDiaria", "BolaMaxima", CStr(frmProgramacao.txtQt_BolaMaxima.DispID_0000))
  loc_00499B54: SaveSetting("BINGO", "ProgDiaria", "TipoRodada", CStr(frmProgramacao.cboTipoRodada.DispID_002E))
  loc_00499BC3: SaveSetting("BINGO", "ProgDiaria", "TipoSerie", CStr(frmProgramacao.cboTipoSerie.DispID_002E))
  loc_00499C32: SaveSetting("BINGO", "ProgDiaria", "Qt_CartJogador", CStr(frmProgramacao.txtQt_CartJogador.DispID_0000))
  loc_00499C53: GoTo loc_00499E55
  loc_00499C58: ' Referenced from: 004998D5
  loc_00499C67: var_28 = "Form_Unload"
  loc_00499CB4: If Proc_16_0_4D89D0("frmProgramacao") <> 3 Then
  loc_00499CBD:   If var_E0 = 4 Then GoTo loc_00499E35
  loc_00499CCA:   If var_E0 = 5 Then GoTo loc_00499E46
  loc_00499CD0:   GoTo loc_00499E55
  loc_00499CDA: Else
  loc_00499CE1:   var_8008 = Err
  loc_00499D30:   var_800C = Err
  loc_00499D41:   var_B8 = Err
  loc_00499D5D:   var_B4 = Err.Number
  loc_00499D62:   var_BC = var_B4
  loc_00499DC4:   Err = var_B4
  loc_00499DC9:   var_C4 = Err
  loc_00499E33:   GoTo loc_00499E55
  loc_00499E3E:   var_8010 = Resume(-2)
  loc_00499E44:   GoTo loc_00499E55
  loc_00499E4F:   var_8014 = Resume(-1)
  loc_00499E55: End If
  loc_00499E55: ' Referenced from: 00499E33
  loc_00499E55: ' Referenced from: 00499E44
  loc_00499E55: Exit Sub
  loc_00499E60: GoTo loc_00499EA4
  loc_00499EA3: Exit Sub
  loc_00499EA4: ' Referenced from: 00499E60
End Sub

Private Sub txtVl_Bingo_UnknownEvent_11 '49AE30
  Dim var_B8 As Err
  loc_0049AE95: On Error GoTo loc_0049AEF6
  loc_0049AEB5: var_B8 = frmProgramacao.txtVl_Cartela_UnknownEvent_11
  loc_0049AEF1: GoTo loc_0049B0F3
  loc_0049AEF6: ' Referenced from: 0049AE95
  loc_0049AF05: var_28 = "txtVl_Bingo_KeyPress"
  loc_0049AF52: If Proc_16_0_4D89D0("frmProgramacao") <> 3 Then
  loc_0049AF5B:   If var_E4 = 4 Then GoTo loc_0049B0D3
  loc_0049AF68:   If var_E4 = 5 Then GoTo loc_0049B0E4
  loc_0049AF6E:   GoTo loc_0049B0F3
  loc_0049AF78: Else
  loc_0049AF7F:   var_800C = Err
  loc_0049AFCE:   var_8010 = Err
  loc_0049AFDF:   var_B8 = Err
  loc_0049AFFB:   var_B4 = Err.Number
  loc_0049B000:   var_BC = var_B4
  loc_0049B062:   Err = var_B4
  loc_0049B067:   var_C4 = Err
  loc_0049B0D1:   GoTo loc_0049B0F3
  loc_0049B0DC:   var_8014 = Resume(-2)
  loc_0049B0E2:   GoTo loc_0049B0F3
  loc_0049B0ED:   var_8018 = Resume(-1)
  loc_0049B0F3: End If
  loc_0049B0F3: ' Referenced from: 0049B0D1
  loc_0049B0F3: ' Referenced from: 0049B0E2
  loc_0049B0F3: Exit Sub
  loc_0049B0FE: GoTo loc_0049B142
  loc_0049B141: Exit Sub
  loc_0049B142: ' Referenced from: 0049B0FE
End Sub

Private Sub grd_UnknownEvent_C '499ED0
  Dim var_F8 As Variant
  loc_00499F35: On Error GoTo loc_0049A161
  loc_00499F56: global_58 = (global_58 - 1)
  loc_00499F7B: var_F8 = frmProgramacao.lblQt_Rodada
  loc_0049A005: var_A8 = (global_58 > 1)
  loc_0049A064: var_D8 = (global_58 = 0)
  loc_0049A081: var_80 = CStr(global_58) & " Rodada" & IIf((global_58 > 1), "s", global_00418F58)
  loc_0049A0C4: var_F8.Caption = CStr(IIf((global_58 = 0), global_00418F58, var_80))
  loc_0049A0C9: var_FC = var_F8
  loc_0049A15C: GoTo loc_0049A35E
  loc_0049A161: ' Referenced from: 00499F35
  loc_0049A170: var_28 = "grd_AfterDelete"
  loc_0049A1BD: If Proc_16_0_4D89D0("frmProgramacao") <> 3 Then
  loc_0049A1C6:   If var_124 = 4 Then GoTo loc_0049A33E
  loc_0049A1D3:   If var_124 = 5 Then GoTo loc_0049A34F
  loc_0049A1D9:   GoTo loc_0049A35E
  loc_0049A1E3: Else
  loc_0049A1EA:   var_8010 = Err
  loc_0049A239:   var_8014 = Err
  loc_0049A24A:   var_F8 = Err
  loc_0049A266:   var_F4 = Err.Number
  loc_0049A26B:   var_FC = var_F4
  loc_0049A2CD:   Err = var_F4
  loc_0049A2D2:   var_104 = Err
  loc_0049A33C:   GoTo loc_0049A35E
  loc_0049A347:   var_8018 = Resume(-2)
  loc_0049A34D:   GoTo loc_0049A35E
  loc_0049A358:   var_801C = Resume(-1)
  loc_0049A35E: End If
  loc_0049A35E: ' Referenced from: 0049A33C
  loc_0049A35E: ' Referenced from: 0049A34D
  loc_0049A35E: Exit Sub
  loc_0049A369: GoTo loc_0049A3BF
  loc_0049A3BE: Exit Sub
  loc_0049A3BF: ' Referenced from: 0049A369
End Sub

Private Sub grd_UnknownEvent_14 '49A3F0
  Dim var_2C As Variant
  Dim var_30 As Variant
  Dim var_BC As Err
  loc_0049A455: On Error GoTo loc_0049A5BD
  loc_0049A466: var_7C = Cancel
  loc_0049A4C4: Set var_2C = frmProgramacao.grd
  loc_0049A4CF: var_44 = var_2C.DispID_0008
  loc_0049A4E4: Set var_30 = var_2C.DispID_0008
  loc_0049A4EF: var_54 = var_30.DispID_0041C6D8
  loc_0049A524: var_24 = var_30.DispID_0041C6D8.DispID_0000
  loc_0049A542: var_BC = global_52.UnkVCall_000000D4h
  loc_0049A5B8: GoTo loc_0049A7BA
  loc_0049A5BD: ' Referenced from: 0049A455
  loc_0049A5CC: var_28 = "grd_HeadClick"
  loc_0049A619: If Proc_16_0_4D89D0("frmProgramacao") <> 3 Then
  loc_0049A622:   If var_E8 = 4 Then GoTo loc_0049A79A
  loc_0049A62F:   If var_E8 = 5 Then GoTo loc_0049A7AB
  loc_0049A635:   GoTo loc_0049A7BA
  loc_0049A63F: Else
  loc_0049A646:   var_800C = Err
  loc_0049A695:   var_8010 = Err
  loc_0049A6A6:   var_BC = Err
  loc_0049A6C2:   var_B8 = Err.Number
  loc_0049A6C7:   var_C0 = var_B8
  loc_0049A729:   Err = var_B8
  loc_0049A72E:   var_C8 = Err
  loc_0049A798:   GoTo loc_0049A7BA
  loc_0049A7A3:   var_8014 = Resume(-2)
  loc_0049A7A9:   GoTo loc_0049A7BA
  loc_0049A7B4:   var_8018 = Resume(-1)
  loc_0049A7BA: End If
  loc_0049A7BA: ' Referenced from: 0049A798
  loc_0049A7BA: ' Referenced from: 0049A7A9
  loc_0049A7BA: Exit Sub
  loc_0049A7C5: GoTo loc_0049A80D
  loc_0049A80C: Exit Sub
  loc_0049A80D: ' Referenced from: 0049A7C5
End Sub

Private Sub txtVl_Cartela_UnknownEvent_11 '49B170
  Dim var_B8 As Err
  loc_0049B1D5: On Error GoTo loc_0049B212
  loc_0049B1F3: If Cancel = Asc(".") Then
  loc_0049B201:   var_8008 = Asc(global_004193C8)
  loc_0049B20D: End If
  loc_0049B20D: GoTo loc_0049B40F
  loc_0049B212: ' Referenced from: 0049B1D5
  loc_0049B221: var_28 = "txtVl_Cartela_KeyPress"
  loc_0049B26E: If Proc_16_0_4D89D0("frmProgramacao") <> 3 Then
  loc_0049B277:   If var_E0 = 4 Then GoTo loc_0049B3EF
  loc_0049B284:   If var_E0 = 5 Then GoTo loc_0049B400
  loc_0049B28A:   GoTo loc_0049B40F
  loc_0049B294: Else
  loc_0049B29B:   var_8010 = Err
  loc_0049B2EA:   var_8014 = Err
  loc_0049B2FB:   var_B8 = Err
  loc_0049B317:   var_B4 = Err.Number
  loc_0049B31C:   var_BC = var_B4
  loc_0049B37E:   Err = var_B4
  loc_0049B383:   var_C4 = Err
  loc_0049B3ED:   GoTo loc_0049B40F
  loc_0049B3F8:   var_8018 = Resume(-2)
  loc_0049B3FE:   GoTo loc_0049B40F
  loc_0049B409:   var_801C = Resume(-1)
  loc_0049B40F: End If
  loc_0049B40F: ' Referenced from: 0049B3ED
  loc_0049B40F: ' Referenced from: 0049B3FE
  loc_0049B40F: Exit Sub
  loc_0049B41A: GoTo loc_0049B45E
  loc_0049B45D: Exit Sub
  loc_0049B45E: ' Referenced from: 0049B41A
End Sub

Private Sub cmdVisualizar_UnknownEvent_9 '496850
  Dim var_1B4 As Variant
  loc_004968B5: On Error GoTo loc_004972EB
  loc_004968CB: If global_56 Then
  loc_00496AD7:   var_138 = Format(frmProgramacao.txtDataFim.DispID_0000, "DD/MM/YYYY") & global_0041961C & Format(frmProgramacao.txtHoraFim.DispID_0000, "HH:MM:SS")
  loc_00496B2E:   var_B8 = Format(frmProgramacao.txtDataInicio.DispID_0000, "DD/MM/YYYY") & global_0041961C & Format(frmProgramacao.txtHoraInicio.DispID_0000, "HH:MM:SS")
  loc_00496B64:   var_8004 = frmProgramacao.Proc_10_16_49BB10(CDate(var_B8), CDate(var_138))
  loc_00496C22:   var_8008 = frmProgramacao.Proc_10_17_49E0A0(&HFFFFFF)
  loc_00496C2F:   var_140 = "&Nova Seleção"
  loc_00496C92:   frmProgramacao.cmdVisualizar.Caption
  loc_00496CAB:   global_56 = 0
  loc_00496D25:   frmProgramacao.txtDt_Inicio.DispID_0000 = frmProgramacao.txtDataInicio.DispID_0000
  loc_00496DBB:   frmProgramacao.txtHr_Inicio.DispID_0000 = frmProgramacao.txtHoraInicio.DispID_0000
  loc_00496E51:   frmProgramacao.txtDt_Fim.DispID_0000 = frmProgramacao.txtDataFim.DispID_0000
  loc_00496EE7:   frmProgramacao.txtHr_Fim.DispID_0000 = frmProgramacao.txtHoraFim.DispID_0000
  loc_00496F32:   frmProgramacao.txtVl_Cartela.DispID_80011000
  loc_00496F92:   SaveSetting("BINGO", "ProgDiaria", "Dt_Inicio", CStr(frmProgramacao.txtDataInicio.DispID_0000))
  loc_00497001:   SaveSetting("BINGO", "ProgDiaria", "Hr_Inicio", CStr(frmProgramacao.txtHoraInicio.DispID_0000))
  loc_00497070:   SaveSetting("BINGO", "ProgDiaria", "Dt_Fim", CStr(frmProgramacao.txtDataFim.DispID_0000))
  loc_004970DF:   SaveSetting("BINGO", "ProgDiaria", "Hr_Fim", CStr(frmProgramacao.txtHoraFim.DispID_0000))
  loc_00497105: Else
  loc_0049715C:   frmProgramacao.grd.DispID_0009
  loc_00497197:   var_800C = frmProgramacao.Proc_10_17_49E0A0(0)
  loc_004971A4:   var_140 = "Definir &Programação"
  loc_00497207:   frmProgramacao.cmdVisualizar.Caption
  loc_00497237:   var_1B4 = frmProgramacao.lblQt_Rodada
  loc_00497251:   var_1B4.Caption = global_00418F58
  loc_00497256:   var_1B8 = var_1B4
  loc_004972A5:   global_56 = &HFFFFFF
  loc_004972D4:   frmProgramacao.txtDataInicio.DispID_80011000
  loc_004972E6: End If
  loc_004972E6: GoTo loc_004974E8
  loc_004972EB: ' Referenced from: 004968B5
  loc_004972FA: var_28 = "cmdVisualizar_Click"
  loc_00497347: If Proc_16_0_4D89D0("frmProgramacao") <> 3 Then
  loc_00497350:   If var_1E0 = 4 Then GoTo loc_004974C8
  loc_0049735D:   If var_1E0 = 5 Then GoTo loc_004974D9
  loc_00497363:   GoTo loc_004974E8
  loc_0049736D: Else
  loc_00497374:   var_8014 = Err
  loc_004973C3:   var_8018 = Err
  loc_004973D4:   var_1B4 = Err
  loc_004973F0:   var_1A0 = Err.Number
  loc_004973F5:   var_1B8 = var_1A0
  loc_00497457:   Err = var_1A0
  loc_0049745C:   var_1C0 = Err
  loc_004974C6:   GoTo loc_004974E8
  loc_004974D1:   var_801C = Resume(-2)
  loc_004974D7:   GoTo loc_004974E8
  loc_004974E2:   var_8020 = Resume(-1)
  loc_004974E8: End If
  loc_004974E8: ' Referenced from: 004974C6
  loc_004974E8: ' Referenced from: 004974D7
  loc_004974E8: Exit Sub
  loc_004974F4: GoTo loc_00497597
  loc_00497596: Exit Sub
  loc_00497597: ' Referenced from: 004974F4
End Sub

Private Sub cboTipoRodada_UnknownEvent_10 '490BB0
  Dim var_B8 As Err
  loc_00490C15: On Error GoTo loc_00490C84
  loc_00490C70: frmProgramacao.cboTipoRodada.DispID_000F = FFFFFFFFh
  loc_00490C7F: GoTo loc_00490E81
  loc_00490C84: ' Referenced from: 00490C15
  loc_00490C93: var_28 = "cboTipoRodada_KeyPress"
  loc_00490CE0: If Proc_16_0_4D89D0("frmProgramacao") <> 3 Then
  loc_00490CE9:   If var_E0 = 4 Then GoTo loc_00490E61
  loc_00490CF6:   If var_E0 = 5 Then GoTo loc_00490E72
  loc_00490CFC:   GoTo loc_00490E81
  loc_00490D06: Else
  loc_00490D0D:   var_8008 = Err
  loc_00490D5C:   var_800C = Err
  loc_00490D6D:   var_B8 = Err
  loc_00490D89:   var_B4 = Err.Number
  loc_00490D8E:   var_BC = var_B4
  loc_00490DF0:   Err = var_B4
  loc_00490DF5:   var_C4 = Err
  loc_00490E5F:   GoTo loc_00490E81
  loc_00490E6A:   var_8010 = Resume(-2)
  loc_00490E70:   GoTo loc_00490E81
  loc_00490E7B:   var_8014 = Resume(-1)
  loc_00490E81: End If
  loc_00490E81: ' Referenced from: 00490E5F
  loc_00490E81: ' Referenced from: 00490E70
  loc_00490E81: Exit Sub
  loc_00490E8C: GoTo loc_00490ED0
  loc_00490ECF: Exit Sub
  loc_00490ED0: ' Referenced from: 00490E8C
End Sub

Private Sub cmdAtualizar_UnknownEvent_9 '4913F0
  Dim var_30 As Variant
  Dim var_34 As Variant
  Dim var_38 As frmProgramacao.txtDataFim
  Dim var_3C As frmProgramacao.txtHoraFim
  Dim var_1A0 As Variant
  Dim var_1C0 As Variant
  Dim var_1A4 As Me
  Dim var_1A8 As Me
  loc_00491455: On Error GoTo loc_00493A7F
  loc_00491462: Beep
  loc_004914A8: var_60 = "Programação Diária"
  loc_004914CB: var_50 = "Confirma Atualização da Programação ?"
  loc_004914E6: MsgBox(var_50, 292, var_60, var_70, var_80)
  loc_00491521: If (MsgBox(var_50, 292, var_60, var_70, var_80) = 6) Then
  loc_00491543:   Me.MousePointer = CInt(11)
  loc_004915BA:   Set var_30 = frmProgramacao.txtDataInicio
  loc_004915F9:   Set var_34 = frmProgramacao.txtHoraInicio
  loc_00491612:   var_80 = var_30.DispID_0000 & global_0041961C & var_34.DispID_0000
  loc_0049162C:   var_8008 = Proc_3_1_4833F0(var_90)
  loc_004916C1:   var_F0 = frmProgramacao.txtDataFim.DispID_0000 & global_0041961C & frmProgramacao.txtHoraFim.DispID_0000
  loc_004916DB:   var_800C = Proc_3_1_4833F0(var_100)
  loc_00491717:   var_1A0 = var_210
  loc_00491800:   var_1A4 = Connection.Execute CStr("DELETE FROM Programacao Where Data >= '" & var_90 & "' and Data <= '" & var_100 & "'"), 10, -1
  loc_004918E8:   global_52.UnkVCall_0000013Ch
  loc_004918F0:   var_1A0 = global_52.UnkVCall_0000013Ch
  loc_00491932:   var_1DC = var_30
  loc_00491975:   var_1A0 = SaveProp
  loc_004919C7:   var_198 = 0.Caption
  loc_004919CC:   var_1A4 = var_198
  loc_00491A24:   If var_198 + 1 Then
  loc_00491A3C:     var_1C0 = var_1C0.WindowState
  loc_00491A44:     var_1A0 = var_1C0
  loc_00491A83:   End If
  loc_00491AA5:   var_1A0 = var_1C0.Caption
  loc_00491AEA:   If var_194 = 0 Then
  loc_00491B0A:     var_38 = global_60.UnkVCall_0000004Ch
  loc_00491B0F:     var_1AC = var_38
  loc_00491B54:     var_148 = "Data"
  loc_00491BAF:     var_1B4 = var_38.UnkVCall_00000030h
  loc_00491C07:     global_60.UnkVCall_0000004Ch.Caption = var_30
  loc_00491C0C:     var_1A0 = var_1C0
  loc_00491C51:     var_138 = "data"
  loc_00491CA7:     global_60.UnkVCall_0000004Ch.var_140 = Forms
  loc_00491CAC:     var_1A8 = var_30
  loc_00491D3F:     var_1BC = var_3C.UnkVCall_0000002Ch
  loc_00491DB5:     var_38 = global_60.UnkVCall_0000004Ch
  loc_00491DBA:     var_1AC = var_38
  loc_00491DFF:     var_148 = "Vl_Cartela"
  loc_00491E5A:     var_1B4 = var_38.UnkVCall_00000030h
  loc_00491EB2:     global_60.UnkVCall_0000004Ch.Caption = var_30
  loc_00491EB7:     var_1A0 = var_1C0
  loc_00491EFC:     var_138 = "Vl_Cartela"
  loc_00491F52:     global_60.UnkVCall_0000004Ch.var_140 = Forms
  loc_00491F57:     var_1A8 = var_30
  loc_00491FEA:     var_1BC = var_3C.UnkVCall_0000002Ch
  loc_00492060:     var_38 = global_60.UnkVCall_0000004Ch
  loc_00492065:     var_1AC = var_38
  loc_004920AA:     var_148 = "Vl_Serie"
  loc_00492105:     var_1B4 = var_38.UnkVCall_00000030h
  loc_0049215D:     global_60.UnkVCall_0000004Ch.Caption = var_30
  loc_00492162:     var_1A0 = var_1C0
  loc_004921A7:     var_138 = "Vl_Serie"
  loc_004921FD:     global_60.UnkVCall_0000004Ch.var_140 = Forms
  loc_00492202:     var_1A8 = var_30
  loc_00492295:     var_1BC = var_3C.UnkVCall_0000002Ch
  loc_0049230B:     var_38 = global_60.UnkVCall_0000004Ch
  loc_00492310:     var_1AC = var_38
  loc_00492355:     var_148 = "Vl_Linha"
  loc_004923B0:     var_1B4 = var_38.UnkVCall_00000030h
  loc_00492408:     global_60.UnkVCall_0000004Ch.Caption = var_30
  loc_0049240D:     var_1A0 = var_1C0
  loc_00492452:     var_138 = "Vl_Linha"
  loc_004924A8:     global_60.UnkVCall_0000004Ch.var_140 = Forms
  loc_004924AD:     var_1A8 = var_30
  loc_00492540:     var_1BC = var_3C.UnkVCall_0000002Ch
  loc_004925B6:     var_38 = global_60.UnkVCall_0000004Ch
  loc_004925BB:     var_1AC = var_38
  loc_00492600:     var_148 = "Vl_Bingo"
  loc_0049265B:     var_1B4 = var_38.UnkVCall_00000030h
  loc_004926B3:     global_60.UnkVCall_0000004Ch.Caption = var_30
  loc_004926B8:     var_1A0 = var_1C0
  loc_004926FD:     var_138 = "Vl_Bingo"
  loc_00492753:     global_60.UnkVCall_0000004Ch.var_140 = Forms
  loc_00492758:     var_1A8 = var_30
  loc_004927EB:     var_1BC = var_3C.UnkVCall_0000002Ch
  loc_00492861:     var_38 = global_60.UnkVCall_0000004Ch
  loc_00492866:     var_1AC = var_38
  loc_004928AB:     var_148 = "Qt_BolaMaxima"
  loc_00492906:     var_1B4 = var_38.UnkVCall_00000030h
  loc_0049295E:     global_60.UnkVCall_0000004Ch.Caption = var_30
  loc_00492963:     var_1A0 = var_1C0
  loc_004929A8:     var_138 = "Qt_BolaMaxima"
  loc_004929FE:     global_60.UnkVCall_0000004Ch.var_140 = Forms
  loc_00492A03:     var_1A8 = var_30
  loc_00492A96:     var_1BC = var_3C.UnkVCall_0000002Ch
  loc_00492B0C:     var_38 = global_60.UnkVCall_0000004Ch
  loc_00492B11:     var_1AC = var_38
  loc_00492B56:     var_148 = "TipoSerie"
  loc_00492BB1:     var_1B4 = var_38.UnkVCall_00000030h
  loc_00492C09:     global_60.UnkVCall_0000004Ch.Caption = var_30
  loc_00492C0E:     var_1A0 = var_1C0
  loc_00492C53:     var_138 = "TipoSerie"
  loc_00492CA9:     global_60.UnkVCall_0000004Ch.var_140 = Forms
  loc_00492CAE:     var_1A8 = var_30
  loc_00492D41:     var_1BC = var_3C.UnkVCall_0000002Ch
  loc_00492DB7:     var_38 = global_60.UnkVCall_0000004Ch
  loc_00492DBC:     var_1AC = var_38
  loc_00492E01:     var_148 = "Qt_CartJogador"
  loc_00492E5C:     var_1B4 = var_38.UnkVCall_00000030h
  loc_00492EB4:     global_60.UnkVCall_0000004Ch.Caption = var_30
  loc_00492EB9:     var_1A0 = var_1C0
  loc_00492EFE:     var_138 = "Qt_CartJogador"
  loc_00492F54:     global_60.UnkVCall_0000004Ch.var_140 = Forms
  loc_00492F59:     var_1A8 = var_30
  loc_00492FEC:     var_1BC = var_3C.UnkVCall_0000002Ch
  loc_00493062:     var_38 = global_60.UnkVCall_0000004Ch
  loc_00493067:     var_1AC = var_38
  loc_004930AC:     var_148 = "TipoRodada"
  loc_00493107:     var_1B4 = var_38.UnkVCall_00000030h
  loc_0049315F:     global_60.UnkVCall_0000004Ch.Caption = var_30
  loc_00493164:     var_1A0 = var_1C0
  loc_004931A9:     var_138 = "TipoRodada"
  loc_004931FF:     global_60.UnkVCall_0000004Ch.var_140 = Forms
  loc_00493204:     var_1A8 = var_30
  loc_00493297:     var_1BC = var_3C.UnkVCall_0000002Ch
  loc_0049330D:     var_38 = global_60.UnkVCall_0000004Ch
  loc_00493312:     var_1AC = var_38
  loc_00493357:     var_148 = "Fl_HabilitarPreVenda"
  loc_004933B2:     var_1B4 = var_38.UnkVCall_00000030h
  loc_0049340A:     global_60.UnkVCall_0000004Ch.Caption = var_30
  loc_0049340F:     var_1A0 = var_1C0
  loc_00493454:     var_138 = "Fl_HabilitarPreVenda"
  loc_004934AA:     global_60.UnkVCall_0000004Ch.var_140 = Forms
  loc_004934AF:     var_1A8 = var_30
  loc_00493542:     var_1BC = var_3C.UnkVCall_0000002Ch
  loc_004935B8:     var_38 = global_60.UnkVCall_0000004Ch
  loc_004935BD:     var_1AC = var_38
  loc_00493602:     var_148 = "Situacao"
  loc_0049365D:     var_1B4 = var_38.UnkVCall_00000030h
  loc_004936B5:     global_60.UnkVCall_0000004Ch.Caption = var_30
  loc_004936BA:     var_1A0 = var_1C0
  loc_004936FF:     var_138 = "Situacao"
  loc_00493755:     global_60.UnkVCall_0000004Ch.var_140 = Forms
  loc_0049375A:     var_1A8 = var_30
  loc_004937ED:     var_1BC = var_3C.UnkVCall_0000002Ch
  loc_00493897:     var_1A0 = global_60.UnkVCall_00000044h
  loc_004938F6:     DoEvents
  loc_0049391A:     var_1A0 = global_60.Enabled
  loc_00493959:     GoTo loc_00491A83
  loc_0049395E:   End If
  loc_0049398D:   global_60.MousePointer = ecx
  loc_004939D8:   Beep
  loc_00493A59:   MsgBox("Atualizado com sucesso !!!", 64, "Programação Diária", 10, var_80)
  loc_00493A7A: End If
  loc_00493A7A: GoTo loc_00493C7C
  loc_00493A7F: ' Referenced from: 00491455
  loc_00493A8E: var_2C = "cmdAtualizar_Click"
  loc_00493ADB: If Proc_16_0_4D89D0("frmProgramacao") <> 3 Then
  loc_00493AE4:   If var_314 = 4 Then GoTo loc_00493C5C
  loc_00493AF1:   If var_314 = 5 Then GoTo loc_00493C6D
  loc_00493AF7:   GoTo loc_00493C7C
  loc_00493B01: Else
  loc_00493B08:   var_8020 = Err
  loc_00493B57:   var_8024 = Err
  loc_00493B68:   var_1A0 = Err
  loc_00493B84:   var_19C = Err.Number
  loc_00493B89:   var_1A4 = var_19C
  loc_00493BEB:   Err = var_19C
  loc_00493BF0:   var_1AC = Err
  loc_00493C5A:   GoTo loc_00493C7C
  loc_00493C65:   var_8028 = Resume(-2)
  loc_00493C6B:   GoTo loc_00493C7C
  loc_00493C76:   var_802C = Resume(-1)
  loc_00493C7C: End If
  loc_00493C7C: ' Referenced from: 00493C5A
  loc_00493C7C: ' Referenced from: 00493C6B
  loc_00493C7C: Exit Sub
  loc_00493C88: GoTo loc_00493D28
  loc_00493D27: Exit Sub
  loc_00493D28: ' Referenced from: 00493C88
End Sub

Private Sub cmdFechar_UnknownEvent_9 '494A40
  Dim var_B8 As Variant
  loc_00494AA5: On Error GoTo loc_00494B5C
  loc_00494AE9: var_B8 = var_E0
  loc_00494B12: var_BC = Global.Unload Me
  loc_00494B57: GoTo loc_00494D59
  loc_00494B5C: ' Referenced from: 00494AA5
  loc_00494B6B: var_28 = "cmdFechar_Click"
  loc_00494BB8: If Proc_16_0_4D89D0("frmProgramacao") <> 3 Then
  loc_00494BC1:   If var_E8 = 4 Then GoTo loc_00494D39
  loc_00494BCE:   If var_E8 = 5 Then GoTo loc_00494D4A
  loc_00494BD4:   GoTo loc_00494D59
  loc_00494BDE: Else
  loc_00494BE5:   var_8010 = Err
  loc_00494C34:   var_8014 = Err
  loc_00494C45:   var_B8 = Err
  loc_00494C61:   var_B4 = Err.Number
  loc_00494C66:   var_BC = var_B4
  loc_00494CC8:   Err = var_B4
  loc_00494CCD:   var_C4 = Err
  loc_00494D37:   GoTo loc_00494D59
  loc_00494D42:   var_8018 = Resume(-2)
  loc_00494D48:   GoTo loc_00494D59
  loc_00494D53:   var_801C = Resume(-1)
  loc_00494D59: End If
  loc_00494D59: ' Referenced from: 00494D37
  loc_00494D59: ' Referenced from: 00494D48
  loc_00494D59: Exit Sub
  loc_00494D64: GoTo loc_00494DA8
  loc_00494DA7: Exit Sub
  loc_00494DA8: ' Referenced from: 00494D64
End Sub

Private Sub Proc_10_16_49BB10(arg_C, arg_10) '49BB10
  Dim var_28 As Variant
  Dim var_1B8 As Variant
  Dim var_5C As Variant
  Dim var_160 As Me
  Dim global_52 As Me
  Dim var_15C As Variant
  Dim var_60 As Err
  Dim var_164 As Me
  loc_0049BB5E: On Error GoTo loc_0049DD69
  loc_0049BB91: var_8004 = CreateObject(global_0041A6EC)
  loc_0049BBB4: Set var_1B8 = CreateObject(global_0041A6EC)
  loc_0049BBF8: var_FC = var_1E8
  loc_0049BC46: Connection.CommandTimeout = 9
  loc_0049BC4B: var_15C = var_1B8
  loc_0049BC9F: 3 = Connection.ScaleLeft
  loc_0049BCA7: var_15C = var_1B8
  loc_0049BCFE: var_1B8.UnkVCall_0000004Ch
  loc_0049BD03: var_15C = var_1B8.UnkVCall_0000004Ch
  loc_0049BD57: var_1B8.UnkVCall_0000005Ch
  loc_0049BD5C: var_15C = var_1B8.UnkVCall_0000005Ch
  loc_0049BDAD: var_108 = arg_C(4)
  loc_0049BDE0: If (arg_C = 0) Then
  loc_0049BDFD:   "Select Top 0 * From Programacao" = Connection.Left
  loc_0049BE02:   var_15C = var_1B8
  loc_0049BE43: Else
  loc_0049BE60:   ReDim var_F0(0 To 0)
  loc_0049BE6C:   var_FC = arg_C
  loc_0049BEDD:   ReDim var_F4(0 To 0)
  loc_0049BEE9:   var_10C = arg_10
  loc_0049BFA8:   var_8028 = "Select * From Programacao " & "Where Data >= " & Proc_11_19_4AE990(var_F0, var_1B8, 4) & " and " & "Data <= " & Proc_11_19_4AE990(var_F4, var_1B8, 1)
  loc_0049BFE1:   var_58 = var_8028 & global_0041961C & "Order By Data"
  loc_0049BFFC:   var_15C = Connection.Left
  loc_0049C067: End If
  loc_0049C111: var_15C = Connection.MousePointer
  loc_0049C1AB: var_15C = GetPropHsz
  loc_0049C1FF: var_8034 = CreateObject(global_0041A6EC)
  loc_0049C218: Set global_52 = CreateObject(global_0041A6EC)
  loc_0049C241: var_5C = Recordset.Fields
  loc_0049C246: var_15C = var_5C
  loc_0049C2A1: Recordset.var_8C = PropBag.ReadProperty(var_150, var_1B8)
  loc_0049C2A6: var_164 = var_5C
  loc_0049C2F7: var_1C0 = var_150(-1)
  loc_0049C316: GoTo loc_0049C32D
  loc_0049C31C: var_2C = var_2C + var_1BC
  loc_0049C329: var_2C = var_2C+var_1BC
  loc_0049C32D: ' Referenced from: 0049C316
  loc_0049C338: If var_2C <= var_1C0 Then
  loc_0049C358:   Recordset.Caption = var_5C
  loc_0049C35D:   var_15C = var_1B8
  loc_0049C3A6:   var_FC = var_2C
  loc_0049C3F9:   Recordset.var_104 = Forms
  loc_0049C3FE:   var_164 = var_5C
  loc_0049C43D:   var_168 = var_60
  loc_0049C45B:   var_16C = GetPropHsz
  loc_0049C4AA:   Recordset.Caption = var_64
  loc_0049C4AF:   var_170 = var_1B8
  loc_0049C4F8:   var_10C = var_2C
  loc_0049C54B:   Recordset.var_114 = Forms
  loc_0049C550:   var_178 = var_64
  loc_0049C58F:   var_17C = var_68
  loc_0049C5B0:   var_180 = LoadProp
  loc_0049C5FF:   Recordset.Caption = var_6C
  loc_0049C604:   var_184 = var_1B8
  loc_0049C64D:   var_11C = var_2C
  loc_0049C6A0:   Recordset.var_124 = Forms
  loc_0049C6A5:   var_18C = var_6C
  loc_0049C700:   Recordset.var_154 = Forms
  loc_0049C705:   var_194 = var_70
  loc_0049C754:   Recordset.Caption = var_74
  loc_0049C759:   var_198 = var_1B8
  loc_0049C7A2:   var_12C = var_2C
  loc_0049C7F5:   Recordset.var_134 = Forms
  loc_0049C7FA:   var_1A0 = var_74
  loc_0049C839:   var_1A4 = var_78
  loc_0049C85A:   var_1A8 = SetPropA
  loc_0049C8A9:   Recordset.Caption = var_7C
  loc_0049C8AE:   var_1AC = global_52
  loc_0049C8ED:   var_1B0 = var_7C
  loc_0049C963:   var_1B4 = SaveProp
  loc_0049C9DE:   GoTo loc_0049C318
  loc_0049C9E3: End If
  loc_0049C9FD: Recordset.Caption = var_5C
  loc_0049CA02: var_15C = global_52
  loc_0049CA41: var_160 = var_5C
  loc_0049CAA9: var_164 = SaveProp
  loc_0049CB98: var_15C = Recordset.MousePointer
  loc_0049CBF9: var_15C = Recordset.Caption
  loc_0049CC3E: If var_148 = 0 Then
  loc_0049CCE5:   var_15C = Recordset.Top
  loc_0049CD3B:   Recordset.Caption = var_5C
  loc_0049CD40:   var_15C = var_1B8
  loc_0049CD9B:   Recordset.var_FC = PropBag.ReadProperty(var_150, var_100)
  loc_0049CDA0:   var_164 = var_5C
  loc_0049CDF1:   var_1C8 = var_150(-1)
  loc_0049CE10:   GoTo loc_0049CE27
  loc_0049CE16:   var_2C = var_2C + var_1C4
  loc_0049CE23:   var_2C = var_2C+var_1C4
  loc_0049CE27:   ' Referenced from: 0049CE10
  loc_0049CE32:   If var_2C <= var_1C8 Then
  loc_0049CE52:     Recordset.Caption = var_64
  loc_0049CE57:     var_170 = global_52
  loc_0049CEA0:     var_10C = var_2C
  loc_0049CEF3:     Recordset.var_114 = Forms
  loc_0049CEF8:     var_178 = var_64
  loc_0049CF37:     var_17C = var_68
  loc_0049CF50:     Recordset.Caption = var_5C
  loc_0049CF55:     var_15C = var_1B8
  loc_0049CF9E:     var_FC = var_2C
  loc_0049CFF1:     Recordset.var_104 = Forms
  loc_0049CFF6:     var_164 = var_5C
  loc_0049D035:     var_168 = var_60
  loc_0049D056:     var_16C = SaveProp
  loc_0049D0D2:     var_180 = GetPalette
  loc_0049D13C:     GoTo loc_0049CE12
  loc_0049D141:   End If
  loc_0049D17B:   Recordset.Caption = var_5C
  loc_0049D180:   var_15C = var_1B8
  loc_0049D1C5:   var_FC = "data"
  loc_0049D21B:   Recordset.var_104 = Forms
  loc_0049D220:   var_164 = var_5C
  loc_0049D272:   var_84 = var_60
  loc_0049D285:   var_10C = var_34
  loc_0049D2F9:   If CLng(DateDiff("s", var_34, var_84, 1, 1)) < 420 Then
  loc_0049D31A:     var_FC = "Fl_Inconsistente"
  loc_0049D3A3:     var_15C = Recordset.ScaleWidth
  loc_0049D3E7:   Else
  loc_0049D402:     var_FC = "Fl_Inconsistente"
  loc_0049D48B:     var_15C = Recordset.ScaleWidth
  loc_0049D4CA:   End If
  loc_0049D4CA:   GoTo loc_0049D5B2
  loc_0049D4EA:   var_FC = "Fl_Inconsistente"
  loc_0049D573:   var_15C = Recordset.ScaleWidth
  loc_0049D5B2:   ' Referenced from: 0049D4CA
  loc_0049D64E:   Recordset.FontName = 10
  loc_0049D656:   var_15C = global_52
  loc_0049D6AF:   Recordset.Caption = var_5C
  loc_0049D6B4:   var_15C = var_1B8
  loc_0049D6F9:   var_FC = "data"
  loc_0049D74F:   Recordset.var_104 = Forms
  loc_0049D754:   var_164 = var_5C
  loc_0049D793:   var_168 = var_60
  loc_0049D7B4:   var_16C = SaveProp
  loc_0049D7FD:   var_34 = var_84
  loc_0049D826:   DoEvents
  loc_0049D84A:   var_15C = Recordset.Enabled
  loc_0049D889:   GoTo loc_0049CBD7
  loc_0049D88E: End If
  loc_0049D8B0: var_15C = SaveProp
  loc_0049D902: var_14C = Recordset.Caption
  loc_0049D907: var_160 = var_14C
  loc_0049D95F: If var_14C + 1 Then
  loc_0049D977:   global_52 = Recordset.WindowState
  loc_0049D97F:   var_15C = global_52
  loc_0049D9BE: End If
  loc_0049D9DB: var_150 = Recordset.ForeColor
  loc_0049D9E0: var_15C = var_150
  loc_0049DA2B: global_58 = var_150
  loc_0049DA50: var_15C = frmProgramacao.lblQt_Rodada
  loc_0049DAE6: var_FC = (global_58 > 1)
  loc_0049DB4E: var_12C = (global_58 = 0)
  loc_0049DBB7: var_15C.Caption = CStr(IIf((global_58 = 0), global_00418F58, CStr(global_58) & " Rodada" & IIf((global_58 > 1), "s", global_00418F58)))
  loc_0049DBBC: var_160 = var_15C
  loc_0049DC8C: var_15C = var_15C.Width
  loc_0049DCE1: Set var_28 = Recordset()
  loc_0049DCF4: var_FC = global_52
  loc_0049DD52: frmProgramacao.grd.DispID_0009
  loc_0049DD64: GoTo loc_0049DF96
  loc_0049DD69: ' Referenced from: 0049BB5E
  loc_0049DD78: var_3C = "Abre_rsGrid"
  loc_0049DDC5: If Proc_16_0_4D89D0("frmProgramacao") <> 3 Then
  loc_0049DDCE:   If var_2C0 = 4 Then GoTo loc_0049DF76
  loc_0049DDDB:   If var_2C0 = 5 Then GoTo loc_0049DF87
  loc_0049DDE1:   GoTo loc_0049DF96
  loc_0049DDEB: Else
  loc_0049DDF2:   var_8054 = Err
  loc_0049DE59:   var_8058 = Err
  loc_0049DE6A:   var_15C = Err
  loc_0049DE86:   var_150 = Err.Number
  loc_0049DE8B:   var_160 = var_150
  loc_0049DEF9:   Err = var_150
  loc_0049DEFE:   var_168 = Err
  loc_0049DF74:   GoTo loc_0049DF96
  loc_0049DF7F:   var_805C = Resume(-2)
  loc_0049DF85:   GoTo loc_0049DF96
  loc_0049DF90:   var_8060 = Resume(-1)
  loc_0049DF96: End If
  loc_0049DF96: ' Referenced from: 0049DF74
  loc_0049DF96: ' Referenced from: 0049DF85
  loc_0049DF96: Exit Sub
  loc_0049DFA2: GoTo loc_0049E060
  loc_0049E05F: Exit Sub
  loc_0049E060: ' Referenced from: 0049DFA2
End Sub

Private Sub Proc_10_17_49E0A0(arg_C) '49E0A0
  Dim var_B8 As Err
  loc_0049E0EE: On Error GoTo loc_0049E9FD
  loc_0049E152: frmProgramacao.txtDataInicio.DispID_8001000D = Not (arg_C)
  loc_0049E1C8: frmProgramacao.txtHoraInicio.DispID_8001000D = Not (arg_C)
  loc_0049E23E: frmProgramacao.txtDataFim.DispID_8001000D = Not (arg_C)
  loc_0049E2B4: frmProgramacao.txtHoraFim.DispID_8001000D = Not (arg_C)
  loc_0049E323: frmProgramacao.txtVl_Cartela.DispID_8001000D = arg_C
  loc_0049E389: frmProgramacao.txtVl_Serie.DispID_8001000D = arg_C
  loc_0049E3EF: frmProgramacao.txtVl_Linha.DispID_8001000D = arg_C
  loc_0049E455: frmProgramacao.txtVl_Bingo.DispID_8001000D = arg_C
  loc_0049E4BB: frmProgramacao.txtQt_BolaMaxima.DispID_8001000D = arg_C
  loc_0049E521: frmProgramacao.cboTipoSerie.DispID_8001000D = arg_C
  loc_0049E587: frmProgramacao.txtQt_CartJogador.DispID_8001000D = arg_C
  loc_0049E5ED: frmProgramacao.cboTipoRodada.DispID_8001000D = arg_C
  loc_0049E653: frmProgramacao.txtDt_Inicio.DispID_8001000D = arg_C
  loc_0049E6B9: frmProgramacao.txtHr_Inicio.DispID_8001000D = arg_C
  loc_0049E71F: frmProgramacao.txtDt_Fim.DispID_8001000D = arg_C
  loc_0049E785: frmProgramacao.txtHr_Fim.DispID_8001000D = arg_C
  loc_0049E7EB: frmProgramacao.txtIntervalo.DispID_8001000D = arg_C
  loc_0049E851: frmProgramacao.cmdApagar.Enabled = arg_C
  loc_0049E8B7: frmProgramacao.cmdProcessar.Enabled = arg_C
  loc_0049E91D: frmProgramacao.grd.DispID_8001000D = arg_C
  loc_0049E983: frmProgramacao.cmdChecaInconsistencia.Enabled = arg_C
  loc_0049E9E9: frmProgramacao.cmdAtualizar.Enabled = arg_C
  loc_0049E9F8: GoTo loc_0049EBFA
  loc_0049E9FD: ' Referenced from: 0049E0EE
  loc_0049EA0C: var_28 = "Habilitar"
  loc_0049EA59: If Proc_16_0_4D89D0("frmProgramacao") <> 3 Then
  loc_0049EA62:   If var_E0 = 4 Then GoTo loc_0049EBDA
  loc_0049EA6F:   If var_E0 = 5 Then GoTo loc_0049EBEB
  loc_0049EA75:   GoTo loc_0049EBFA
  loc_0049EA7F: Else
  loc_0049EA86:   var_8008 = Err
  loc_0049EAD5:   var_800C = Err
  loc_0049EAE6:   var_B8 = Err
  loc_0049EB02:   var_B4 = Err.Number
  loc_0049EB07:   var_BC = var_B4
  loc_0049EB69:   Err = var_B4
  loc_0049EB6E:   var_C4 = Err
  loc_0049EBD8:   GoTo loc_0049EBFA
  loc_0049EBE3:   var_8010 = Resume(-2)
  loc_0049EBE9:   GoTo loc_0049EBFA
  loc_0049EBF4:   var_8014 = Resume(-1)
  loc_0049EBFA: End If
  loc_0049EBFA: ' Referenced from: 0049EBD8
  loc_0049EBFA: ' Referenced from: 0049EBE9
  loc_0049EBFA: Exit Sub
  loc_0049EC05: GoTo loc_0049EC49
  loc_0049EC48: Exit Sub
  loc_0049EC49: ' Referenced from: 0049EC05
End Sub

Private Sub Proc_10_18_49EC60
  Dim var_B4 As Recordset()
  Dim global_60 As Command()
  loc_0049ECCC: ReDim var_2C(0 To 7)
  loc_0049ECFC: var_2C = "rsGrid"
  loc_0049ED07: var_B4 = global_52
  loc_0049ED1E: var_44 = global_52
  loc_0049ED6D: var_2C = "Fl_Definir"
  loc_0049ED75: var_64 = global_56
  loc_0049EDB8: var_2C = "Qt_Rodada"
  loc_0049EDC5: var_84 = global_58
  loc_0049EE2E: var_A4 = global_60
  loc_0049EE83: Set var_B4 = Recordset()
  loc_0049EE96: Set global_60 = Command()
  loc_0049EEAF: global_004DC038 = Array("qryInsereProgramacao")
  loc_0049EECD: GoTo loc_0049EEF8
  loc_0049EEF7: Exit Sub
  loc_0049EEF8: ' Referenced from: 0049EECD
End Sub
