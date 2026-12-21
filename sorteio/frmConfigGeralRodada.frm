VERSION 5.00
Object = "{00000000-0000-0000-0000-000000000000}##0"; "ssa3d30.ocx"
Begin VB.Form frmConfigGeralRodada 'Offset: 00025836
  Caption = "Configuração Padrão da Rodada"
  ScaleMode = 1
  AutoRedraw = False
  FontTransparent = True
  'Icon = n/a
  LinkTopic = "Form1"
  ControlBox = 0   'False
  ClipControls = 0   'False
  ClientLeft = 60
  ClientTop = 345
  ClientWidth = 7605
  ClientHeight = 4290
  StartUpPosition = 2 'CenterScreen
  Begin Threed.SSPanel SSPanel1 'Offset: 000258A0
    Left = 0
    Top = 0
    Width = 8295
    Height = 5400
    Tag = "F=0"
    TabIndex = 13
    OleObjectBlob = "frmConfigGeralRodada.frx":0000
    Begin Threed.SSPanel pnlVlCartela 'Offset: 00025930
      Left = 120
      Top = 120
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 14
      OleObjectBlob = "frmConfigGeralRodada.frx":0066
      Begin TDBNumber6Ctl.TDBNumber txtVl_Cartela 'Offset: 000259C4
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 0
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":00CC
      End
      Begin VB.Label lblVl_Cartela 'Offset: 00025C8F
        Caption = "Valor da Cartela:"
        Left = 120
        Top = 150
        Width = 1935
        Height = 315
        TabIndex = 15
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin Threed.SSPanel pnlVlSerie 'Offset: 00025CDE
      Left = 120
      Top = 840
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 16
      OleObjectBlob = "frmConfigGeralRodada.frx":033A
      Begin TDBNumber6Ctl.TDBNumber txtVl_Serie 'Offset: 00025D70
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 1
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":03A0
      End
      Begin VB.Label lblVl_Serie 'Offset: 00026037
        Caption = "Valor da Série:"
        Left = 120
        Top = 150
        Width = 1935
        Height = 315
        TabIndex = 17
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin Threed.SSPanel pnlVlLinha 'Offset: 00026082
      Left = 120
      Top = 1560
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 18
      OleObjectBlob = "frmConfigGeralRodada.frx":060E
      Begin TDBNumber6Ctl.TDBNumber txtVl_Linha 'Offset: 00026114
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 2
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":0674
      End
      Begin VB.Label lblVl_Linha 'Offset: 000263DB
        Caption = "Valor da Linha:"
        Left = 120
        Top = 150
        Width = 1935
        Height = 195
        TabIndex = 19
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin Threed.SSPanel pnlVlBingo 'Offset: 00026426
      Left = 120
      Top = 2280
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 20
      OleObjectBlob = "frmConfigGeralRodada.frx":08E2
      Begin TDBNumber6Ctl.TDBNumber txtVl_Bingo 'Offset: 000264B8
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 3
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":0948
      End
      Begin VB.Label lblVl_Bingo 'Offset: 0002677F
        Caption = "Valor do Bingo:"
        Left = 240
        Top = 150
        Width = 1815
        Height = 300
        TabIndex = 21
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin Threed.SSPanel pnlVlAcumulado 'Offset: 000267CA
      Left = 3840
      Top = 120
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 22
      OleObjectBlob = "frmConfigGeralRodada.frx":0BB6
      Begin TDBNumber6Ctl.TDBNumber txtVl_Acumulado 'Offset: 00026860
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 6
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":0C1C
      End
      Begin VB.Label lblVl_Acumulado 'Offset: 00026B2F
        Caption = "Valor do Acumulado:"
        Left = 120
        Top = 150
        Width = 1935
        Height = 195
        TabIndex = 23
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin Threed.SSPanel pnlVlSuperBingo 'Offset: 00026B82
      Left = 3840
      Top = 840
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 24
      OleObjectBlob = "frmConfigGeralRodada.frx":0E8A
      Begin TDBNumber6Ctl.TDBNumber txtVl_SuperBingo 'Offset: 00026C19
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 7
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":0EF0
      End
      Begin VB.Label lblVl_SuperBingo 'Offset: 00026EEA
        Caption = "Valor do Super Bingo:"
        Left = 120
        Top = 150
        Width = 1935
        Height = 300
        TabIndex = 25
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin Threed.SSPanel pnlQtBolaMaxima 'Offset: 00026F40
      Left = 3840
      Top = 1560
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 26
      OleObjectBlob = "frmConfigGeralRodada.frx":115E
      Begin TDBNumber6Ctl.TDBNumber txtQt_BolaMaxima 'Offset: 00026FD7
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 8
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":11C4
      End
      Begin VB.Label lblQt_BolaMaxima 'Offset: 0002728C
        Caption = "Qtde p/ Bola Máxima:"
        Left = 120
        Top = 150
        Width = 1935
        Height = 255
        TabIndex = 27
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin Threed.SSPanel pnlTipoSerie 'Offset: 000272E1
      Left = 3840
      Top = 2280
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 28
      OleObjectBlob = "frmConfigGeralRodada.frx":1432
      Begin SSDataWidgets_B_OLEDB.SSOleDBCombo cboTipoSerie 'Offset: 00027375
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        Tag = "SSOleDBCombo"
        TabIndex = 9
        OleObjectBlob = "frmConfigGeralRodada.frx":1498
      End
      Begin VB.Label lblTipoSerie 'Offset: 00027598
        Caption = "Tipo da Série p/ Rodada:"
        Left = 0
        Top = 165
        Width = 2055
        Height = 255
        TabIndex = 29
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin Threed.SSCommand cmdFechar 'Offset: 000275ED
      Left = 6345
      Top = 3720
      Width = 1185
      Height = 420
      Tag = "F=0"
      TabIndex = 12
      OleObjectBlob = "frmConfigGeralRodada.frx":1659
    End
    Begin Threed.SSCommand cmdAtualizar 'Offset: 00027680
      Left = 5040
      Top = 3720
      Width = 1185
      Height = 420
      Tag = "F=0"
      TabIndex = 11
      OleObjectBlob = "frmConfigGeralRodada.frx":16BF
    End
    Begin Threed.SSPanel pnlQt_CartJogador 'Offset: 00027719
      Left = 3840
      Top = 3000
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 30
      OleObjectBlob = "frmConfigGeralRodada.frx":1728
      Begin TDBNumber6Ctl.TDBNumber txtQt_CartJogador 'Offset: 000277B2
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 10
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":178E
      End
      Begin VB.Label lblQt_CartJogador 'Offset: 00027A71
        Caption = "Qtde Cartelas Jogador:"
        Left = 0
        Top = 165
        Width = 2055
        Height = 300
        TabIndex = 31
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin Threed.SSPanel SSPanel2 'Offset: 00027AC9
      Left = 120
      Top = 3000
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 32
      OleObjectBlob = "frmConfigGeralRodada.frx":19FC
      Begin SSDataWidgets_B_OLEDB.SSOleDBCombo cboTipoRodada 'Offset: 00027B59
        Left = 1560
        Top = 120
        Width = 2055
        Height = 315
        Tag = "SSDBCombo"
        TabIndex = 4
        OleObjectBlob = "frmConfigGeralRodada.frx":1A62
      End
      Begin VB.Label Label1 'Offset: 00027DA3
        Caption = "Tipo da Rodada"
        Left = 120
        Top = 150
        Width = 1335
        Height = 300
        TabIndex = 33
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin Threed.SSCheck chkHabilitarPreVenda 'Offset: 00027DE8
      Left = 0
      Top = 3600
      Width = 2295
      Height = 255
      TabIndex = 5
      OleObjectBlob = "frmConfigGeralRodada.frx":1C5D
    End
    Begin TDBTime6Ctl.TDBTime txtHr_ProxTurno 'Offset: 00027E95
      Left = 1800
      Top = 3840
      Width = 1095
      Height = 285
      TabIndex = 34
      OleObjectBlob = "frmConfigGeralRodada.frx":1CDD
    End
    Begin TDBDate6Ctl.TDBDate txtDt_ProxTurno 'Offset: 0002809A
      Left = 120
      Top = 3840
      Width = 1620
      Height = 285
      TabIndex = 35
      OleObjectBlob = "frmConfigGeralRodada.frx":1EB5
    End
  End
End

Attribute VB_Name = "frmConfigGeralRodada"


Private Sub Form_Activate() '47D770
  Dim var_2C As Variant
  Dim var_DC As Variant
  Dim var_C8 As Me
  Dim var_34 As Variant
  Dim var_30 As Variant
  Dim var_C4 As Err
  Dim var_CC As Me
  loc_0047D7D5: On Error GoTo loc_0047F981
  loc_0047D7F6: Set var_2C = Form()
  loc_0047D800: var_8004 = Proc_3_0_481A90(var_2C, 1, Me)
  loc_0047D82E: var_8008 = frmConfigGeralRodada.Proc_2_10_47FC00(0)
  loc_0047D883: var_44 = var_12C.DispID_0558
  loc_0047D89B: Set var_DC = var_12C.DispID_0558
  loc_0047D8C7: var_C0 = var_DC.UnkVCall_000000DCh
  loc_0047D8CF: var_C4 = var_C0
  loc_0047D915: If var_C0 Then
  loc_0047D935:   var_C4 = var_DC.Width
  loc_0047D974: End If
  loc_0047D9BA: var_138.DispID_04AC
  loc_0047D9E5: var_C4 = SaveProp
  loc_0047DA37: var_BC = var_138.Caption
  loc_0047DA3C: var_C8 = var_BC
  loc_0047DA94: If var_BC + 1 = 0 Then
  loc_0047DAA1:   Beep
  loc_0047DAAE:   Beep
  loc_0047DAD7:   var_8C = "CONFIG. RODADA ATUAL"
  loc_0047DB2C:   MsgBox("Configuração Inexistente !!!", 64, var_8C, 10, 10)
  loc_0047DB52: Else
  loc_0047DB6C:   var_138.Caption = var_2C
  loc_0047DB71:   var_C4 = var_DC
  loc_0047DBB6:   var_7C = "Vl_Cartela"
  loc_0047DC00:   var_138.var_84 = Forms
  loc_0047DC05:   var_CC = var_2C
  loc_0047DCE7:   Set var_34 = frmConfigGeralRodada.txtVl_Cartela
  loc_0047DCEE:   var_34.DispID_0044 = Format(0, var_8C)
  loc_0047DD3C:   var_2C = var_DC.UnkVCall_00000054h
  loc_0047DD41:   var_C4 = var_2C
  loc_0047DD86:   var_7C = "Vl_Serie"
  loc_0047DDD0:   var_34.var_84 = Forms
  loc_0047DDD5:   var_CC = var_2C
  loc_0047DEB7:   Set var_34 = frmConfigGeralRodada.txtVl_Serie
  loc_0047DEBE:   var_34.DispID_0044 = Format(0, var_8C)
  loc_0047DF0C:   var_2C = var_DC.UnkVCall_00000054h
  loc_0047DF11:   var_C4 = var_2C
  loc_0047DF56:   var_7C = "TipoRodada"
  loc_0047DFA0:   var_34.var_84 = Forms
  loc_0047DFA5:   var_CC = var_2C
  loc_0047E03A:   Set var_34 = frmConfigGeralRodada.cboTipoRodada
  loc_0047E07D:   var_2C = var_DC.UnkVCall_00000054h
  loc_0047E082:   var_C4 = var_2C
  loc_0047E0C7:   var_7C = "Vl_Linha"
  loc_0047E111:   var_34.var_84 = Forms
  loc_0047E116:   var_CC = var_2C
  loc_0047E1F8:   Set var_34 = frmConfigGeralRodada.txtVl_Linha
  loc_0047E1FF:   var_34.DispID_0044 = Format(0, var_8C)
  loc_0047E24D:   var_2C = var_DC.UnkVCall_00000054h
  loc_0047E252:   var_C4 = var_2C
  loc_0047E297:   var_7C = "Vl_Bingo"
  loc_0047E2E1:   var_34.var_84 = Forms
  loc_0047E2E6:   var_CC = var_2C
  loc_0047E3C8:   Set var_34 = frmConfigGeralRodada.txtVl_Bingo
  loc_0047E3CF:   var_34.DispID_0044 = Format(0, var_8C)
  loc_0047E41D:   var_2C = var_DC.UnkVCall_00000054h
  loc_0047E422:   var_C4 = var_2C
  loc_0047E467:   var_7C = "Vl_Acumulado"
  loc_0047E4B1:   var_34.var_84 = Forms
  loc_0047E4B6:   var_CC = var_2C
  loc_0047E598:   Set var_34 = frmConfigGeralRodada.txtVl_Acumulado
  loc_0047E59F:   var_34.DispID_0044 = Format(0, var_8C)
  loc_0047E5ED:   var_2C = var_DC.UnkVCall_00000054h
  loc_0047E5F2:   var_C4 = var_2C
  loc_0047E637:   var_7C = "Vl_SuperBingo"
  loc_0047E681:   var_34.var_84 = Forms
  loc_0047E686:   var_CC = var_2C
  loc_0047E768:   Set var_34 = frmConfigGeralRodada.txtVl_SuperBingo
  loc_0047E76F:   var_34.DispID_0044 = Format(0, var_8C)
  loc_0047E7BD:   var_2C = var_DC.UnkVCall_00000054h
  loc_0047E7C2:   var_C4 = var_2C
  loc_0047E807:   var_7C = "Qt_BolaMaxima"
  loc_0047E851:   var_34.var_84 = Forms
  loc_0047E856:   var_CC = var_2C
  loc_0047E924:   Set var_34 = frmConfigGeralRodada.txtQt_BolaMaxima
  loc_0047E92B:   var_34.DispID_0000 = Format(0, var_8C)
  loc_0047E975:   var_2C = var_DC.UnkVCall_00000054h
  loc_0047E97A:   var_C4 = var_2C
  loc_0047E9BF:   var_7C = "Qt_CartJogador"
  loc_0047EA09:   var_34.var_84 = Forms
  loc_0047EA0E:   var_CC = var_2C
  loc_0047EAF0:   Set var_34 = frmConfigGeralRodada.txtQt_CartJogador
  loc_0047EAF7:   var_34.DispID_0044 = Format(var_3C, var_8C)
  loc_0047EB45:   var_2C = var_DC.UnkVCall_00000054h
  loc_0047EB4A:   var_C4 = var_2C
  loc_0047EB8F:   var_7C = "TipoSerie"
  loc_0047EBD9:   var_34.var_84 = Forms
  loc_0047EBDE:   var_CC = var_2C
  loc_0047EC3B:   var_D4 = SaveProp
  loc_0047ECC8:   If (var_3C = var_8C) Then
  loc_0047ECD5:     var_9C = global_004185A8
  loc_0047ED7A:     Set var_2C = frmConfigGeralRodada.cboTipoSerie
  loc_0047ED85:     var_44 = var_2C.DispID_03E9
  loc_0047ED9A:     Set var_30 = var_2C.DispID_03E9
  loc_0047EDA5:     var_54 = var_30.DispID_004194D8
  loc_0047EDC1:     var_30.DispID_004194D8.DispID_0000 = global_004194E8
  loc_0047EE4F:     frmConfigGeralRodada.cboTipoSerie.DispID_FFFFFDFB = "12000 cartelas"
  loc_0047EE63:   Else
  loc_0047EE7D:     var_2C = var_DC.UnkVCall_00000054h
  loc_0047EE82:     var_C4 = var_2C
  loc_0047EEC7:     var_7C = "TipoSerie"
  loc_0047EF11:     var_2C.var_84 = Forms
  loc_0047EF16:     var_CC = var_2C
  loc_0047EF55:     var_D0 = var_30
  loc_0047EF73:     var_D4 = SaveProp
  loc_0047F000:     If (var_44 = var_8C) Then
  loc_0047F00D:       var_9C = global_00419ECC
  loc_0047F0B2:       Set var_2C = frmConfigGeralRodada.cboTipoSerie
  loc_0047F0BD:       var_44 = var_2C.DispID_03E9
  loc_0047F0D2:       Set var_30 = var_2C.DispID_03E9
  loc_0047F0DD:       var_54 = var_30.DispID_004194D8
  loc_0047F0F9:       var_30.DispID_004194D8.DispID_0000 = global_004194E8
  loc_0047F187:       frmConfigGeralRodada.cboTipoSerie.DispID_FFFFFDFB = "24000 cartelas"
  loc_0047F198:     Else
  loc_0047F1F6:       frmConfigGeralRodada.cboTipoSerie.DispID_FFFFFDFB = global_00418F58
  loc_0047F205:     End If
  loc_0047F205:   End If
  loc_0047F21F:   var_2C = var_DC.UnkVCall_00000054h
  loc_0047F224:   var_C4 = var_2C
  loc_0047F269:   var_7C = "Fl_HabilitarPreVenda"
  loc_0047F2B3:   var_2C.var_84 = Forms
  loc_0047F2B8:   var_CC = var_2C
  loc_0047F34D:   Set var_34 = frmConfigGeralRodada.chkHabilitarPreVenda
  loc_0047F390:   var_2C = var_DC.UnkVCall_00000054h
  loc_0047F395:   var_C4 = var_2C
  loc_0047F3DA:   var_7C = "Dt_ProxTurno"
  loc_0047F424:   var_34.var_84 = Forms
  loc_0047F429:   var_CC = var_2C
  loc_0047F4B4:   If Not (IsNull(0)) Then
  loc_0047F4D4:     var_34.Caption = var_2C
  loc_0047F4D9:     var_C4 = var_DC
  loc_0047F51E:     var_7C = "Dt_ProxTurno"
  loc_0047F568:     var_34.var_84 = Forms
  loc_0047F56D:     var_CC = var_2C
  loc_0047F602:     Set var_34 = frmConfigGeralRodada.txtDt_ProxTurno
  loc_0047F645:     var_2C = var_DC.UnkVCall_00000054h
  loc_0047F64A:     var_C4 = var_2C
  loc_0047F68F:     var_7C = "Dt_ProxTurno"
  loc_0047F6D9:     var_34.var_84 = Forms
  loc_0047F6DE:     var_CC = var_2C
  loc_0047F77A:     frmConfigGeralRodada.txtHr_ProxTurno.DispID_0000 = 0
  loc_0047F7A1:   Else
  loc_0047F7F5:     frmConfigGeralRodada.txtDt_ProxTurno.DispID_0000 = var_7C
  loc_0047F858:     frmConfigGeralRodada.txtHr_ProxTurno.DispID_0000 = var_7C
  loc_0047F867:   End If
  loc_0047F89D:   var_803C = frmConfigGeralRodada.Proc_2_10_47FC00(&HFFFFFF)
  loc_0047F902:   If CBool(frmConfigGeralRodada.txtVl_Cartela.DispID_8001000D) Then
  loc_0047F92D:     frmConfigGeralRodada.txtVl_Cartela.DispID_80011000
  loc_0047F93F:   End If
  loc_0047F941: Else
  loc_0047F96A:   Call frmConfigGeralRodada.cmdFechar.SetFocus
  loc_0047F97C: End If
  loc_0047F97C: GoTo loc_0047FB7E
  loc_0047F981: ' Referenced from: 0047D7D5
  loc_0047F990: var_28 = "Form_Activate"
  loc_0047F9DD: If Proc_16_0_4D89D0("frmConfigGeralRodada") <> 3 Then
  loc_0047F9E6:   If var_1C4 = 4 Then GoTo loc_0047FB5E
  loc_0047F9F3:   If var_1C4 = 5 Then GoTo loc_0047FB6F
  loc_0047F9F9:   GoTo loc_0047FB7E
  loc_0047FA03: Else
  loc_0047FA0A:   var_8048 = Err
  loc_0047FA59:   var_804C = Err
  loc_0047FA6A:   var_C4 = Err
  loc_0047FA86:   var_C0 = Err.Number
  loc_0047FA8B:   var_C8 = var_C0
  loc_0047FAED:   Err = var_C0
  loc_0047FAF2:   var_D0 = Err
  loc_0047FB5C:   GoTo loc_0047FB7E
  loc_0047FB67:   var_8050 = Resume(-2)
  loc_0047FB6D:   GoTo loc_0047FB7E
  loc_0047FB78:   var_8054 = Resume(-1)
  loc_0047FB7E: End If
  loc_0047FB7E: ' Referenced from: 0047FB5C
  loc_0047FB7E: ' Referenced from: 0047FB6D
  loc_0047FB7E: Exit Sub
  loc_0047FB89: GoTo loc_0047FBD1
  loc_0047FBD0: Exit Sub
  loc_0047FBD1: ' Referenced from: 0047FB89
End Sub

Private Sub txtVl_Linha_UnknownEvent_11(arg_C) '481000
  Dim var_B8 As Err
  loc_00481065: On Error GoTo loc_004810C6
  loc_00481085: var_B8 = frmConfigGeralRodada.txtVl_Cartela_UnknownEvent_11
  loc_004810C1: GoTo loc_004812C3
  loc_004810C6: ' Referenced from: 00481065
  loc_004810D5: var_28 = "txtVl_Linha_KeyPress"
  loc_00481122: If Proc_16_0_4D89D0("frmConfigGeralRodada") <> 3 Then
  loc_0048112B:   If var_E4 = 4 Then GoTo loc_004812A3
  loc_00481138:   If var_E4 = 5 Then GoTo loc_004812B4
  loc_0048113E:   GoTo loc_004812C3
  loc_00481148: Else
  loc_0048114F:   var_800C = Err
  loc_0048119E:   var_8010 = Err
  loc_004811AF:   var_B8 = Err
  loc_004811CB:   var_B4 = Err.Number
  loc_004811D0:   var_BC = var_B4
  loc_00481232:   Err = var_B4
  loc_00481237:   var_C4 = Err
  loc_004812A1:   GoTo loc_004812C3
  loc_004812AC:   var_8014 = Resume(-2)
  loc_004812B2:   GoTo loc_004812C3
  loc_004812BD:   var_8018 = Resume(-1)
  loc_004812C3: End If
  loc_004812C3: ' Referenced from: 004812A1
  loc_004812C3: ' Referenced from: 004812B2
  loc_004812C3: Exit Sub
  loc_004812CE: GoTo loc_00481312
  loc_00481311: Exit Sub
  loc_00481312: ' Referenced from: 004812CE
End Sub

Private Sub txtVl_Serie_UnknownEvent_11(arg_C) '481340
  Dim var_B8 As Err
  loc_004813A5: On Error GoTo loc_00481406
  loc_004813C5: var_B8 = frmConfigGeralRodada.txtVl_Cartela_UnknownEvent_11
  loc_00481401: GoTo loc_00481603
  loc_00481406: ' Referenced from: 004813A5
  loc_00481415: var_28 = "txtVl_Serie_KeyPress"
  loc_00481462: If Proc_16_0_4D89D0("frmConfigGeralRodada") <> 3 Then
  loc_0048146B:   If var_E4 = 4 Then GoTo loc_004815E3
  loc_00481478:   If var_E4 = 5 Then GoTo loc_004815F4
  loc_0048147E:   GoTo loc_00481603
  loc_00481488: Else
  loc_0048148F:   var_800C = Err
  loc_004814DE:   var_8010 = Err
  loc_004814EF:   var_B8 = Err
  loc_0048150B:   var_B4 = Err.Number
  loc_00481510:   var_BC = var_B4
  loc_00481572:   Err = var_B4
  loc_00481577:   var_C4 = Err
  loc_004815E1:   GoTo loc_00481603
  loc_004815EC:   var_8014 = Resume(-2)
  loc_004815F2:   GoTo loc_00481603
  loc_004815FD:   var_8018 = Resume(-1)
  loc_00481603: End If
  loc_00481603: ' Referenced from: 004815E1
  loc_00481603: ' Referenced from: 004815F2
  loc_00481603: Exit Sub
  loc_0048160E: GoTo loc_00481652
  loc_00481651: Exit Sub
  loc_00481652: ' Referenced from: 0048160E
End Sub

Private Sub cboTipoRodada_UnknownEvent_10 '47B960
  Dim var_B8 As Err
  loc_0047B9C5: On Error GoTo loc_0047BA34
  loc_0047BA20: frmConfigGeralRodada.cboTipoRodada.DispID_000F = FFFFFFFFh
  loc_0047BA2F: GoTo loc_0047BC31
  loc_0047BA34: ' Referenced from: 0047B9C5
  loc_0047BA43: var_28 = "cboTipoRodada_KeyPress"
  loc_0047BA90: If Proc_16_0_4D89D0("frmConfigGeralRodada") <> 3 Then
  loc_0047BA99:   If var_E0 = 4 Then GoTo loc_0047BC11
  loc_0047BAA6:   If var_E0 = 5 Then GoTo loc_0047BC22
  loc_0047BAAC:   GoTo loc_0047BC31
  loc_0047BAB6: Else
  loc_0047BABD:   var_8008 = Err
  loc_0047BB0C:   var_800C = Err
  loc_0047BB1D:   var_B8 = Err
  loc_0047BB39:   var_B4 = Err.Number
  loc_0047BB3E:   var_BC = var_B4
  loc_0047BBA0:   Err = var_B4
  loc_0047BBA5:   var_C4 = Err
  loc_0047BC0F:   GoTo loc_0047BC31
  loc_0047BC1A:   var_8010 = Resume(-2)
  loc_0047BC20:   GoTo loc_0047BC31
  loc_0047BC2B:   var_8014 = Resume(-1)
  loc_0047BC31: End If
  loc_0047BC31: ' Referenced from: 0047BC0F
  loc_0047BC31: ' Referenced from: 0047BC20
  loc_0047BC31: Exit Sub
  loc_0047BC3C: GoTo loc_0047BC80
  loc_0047BC7F: Exit Sub
  loc_0047BC80: ' Referenced from: 0047BC3C
End Sub

Private Sub cmdAtualizar_UnknownEvent_9 '47BCB0
  Dim var_34 As Variant
  Dim var_38 As Variant
  Dim var_4C As Variant
  Dim var_14C As Variant
  Dim var_154 As Me
  loc_0047BD15: On Error GoTo loc_0047D120
  loc_0047BD85: frmConfigGeralRodada.cmdAtualizar.Enabled = 0
  loc_0047BDFE: frmConfigGeralRodada.cmdFechar.Enabled = 0
  loc_0047BE2D: var_8004 = frmConfigGeralRodada.Proc_2_10_47FC00(var_140)
  loc_0047BEA7: var_2C = "Update Rodada_Config  Set Vl_Cartela = " & Replace(CStr(frmConfigGeralRodada.txtVl_Cartela.DispID_0000), global_004193C8, ".", 1, -1, 0)
  loc_0047BF71: var_8014 = Replace(CStr(frmConfigGeralRodada.txtVl_Serie.DispID_0000), global_004193C8, ".", 1, -1, 0) & ", " & "Vl_Serie = " & Replace(CStr(frmConfigGeralRodada.txtVl_Serie.DispID_0000), global_004193C8, ".", 1, -1, 0)
  loc_0047C04A: var_8020 = var_8014 & ", " & "Vl_Linha = " & Replace(CStr(frmConfigGeralRodada.txtVl_Linha.DispID_0000), global_004193C8, ".", 1, -1, 0)
  loc_0047C123: var_802C = var_8020 & ", " & "Vl_Bingo = " & Replace(CStr(frmConfigGeralRodada.txtVl_Bingo.DispID_0000), global_004193C8, ".", 1, -1, 0)
  loc_0047C1FC: var_8038 = var_802C & ", " & "Vl_Acumulado = " & Replace(CStr(frmConfigGeralRodada.txtVl_Acumulado.DispID_0000), global_004193C8, ".", 1, -1, 0)
  loc_0047C2D5: var_8044 = var_8038 & ", " & "Vl_SuperBingo = " & Replace(CStr(frmConfigGeralRodada.txtVl_SuperBingo.DispID_0000), global_004193C8, ".", 1, -1, 0)
  loc_0047C3FA: var_64 = var_8044 & ", " & "Qt_BolaMaxima = " & frmConfigGeralRodada.txtQt_BolaMaxima.DispID_0044 & ", " & "TipoSerie = "
  loc_0047C48C: Set var_34 = frmConfigGeralRodada.cboTipoSerie
  loc_0047C497: var_4C = var_34.DispID_03E9
  loc_0047C4AC: Set var_38 = var_34.DispID_03E9
  loc_0047C4B7: var_5C = var_38.DispID_004194D8
  loc_0047C5D5: var_7C = 16 & var_38.DispID_004194D8.DispID_0000 & ", " & "Qt_CartJogador = " & frmConfigGeralRodada.txtQt_CartJogador.DispID_0000 & ", "
  loc_0047C717: var_CC = var_7C & "Fl_ValorPremioFixo = " & IIf((frmConfigGeralRodada.cboTipoRodada.DispID_002E = 1), -1, 0) & ", "
  loc_0047C89A: var_8074 = var_CC & "TipoRodada = " & frmConfigGeralRodada.cboTipoRodada.DispID_002E & ", " & "Fl_HabilitarPreVenda = " & CStr(CLng(frmConfigGeralRodada.chkHabilitarPreVenda.DispID_002F))
  loc_0047C8BE: global_004DC094 = var_8074 & ", "
  loc_0047C949: If IsNull(frmConfigGeralRodada.txtDt_ProxTurno.DispID_0000) Then
  loc_0047C96B:   global_004DC094 = global_004DC094 & "Dt_ProxTurno = Null "
  loc_0047C976: Else
  loc_0047CAB0:   var_BC = Format(frmConfigGeralRodada.txtDt_ProxTurno.DispID_0000, "dd/mm/yyyy") & global_0041961C & Format(frmConfigGeralRodada.txtHr_ProxTurno.DispID_0000, "hh:mm:ss")
  loc_0047CACA:   var_8080 = Proc_3_1_4833F0(var_CC)
  loc_0047CB21:   global_004DC094 = global_004DC094 & "Dt_ProxTurno = '" & var_CC & "' "
  loc_0047CB8D: End If
  loc_0047CBCB: var_14C = var_174
  loc_0047CC0D: var_150 = Connection.Execute global_004DC094, 10, -1
  loc_0047CC62: Beep
  loc_0047CC6F: Beep
  loc_0047CCF0: MsgBox("Configuração atualizada !", 64, "CONFIGURAÇÃO DA RODADA", 10, 10)
  loc_0047CD4F: var_14C = var_17C
  loc_0047CD73: var_150 = .cmdFechar_UnknownEvent_9
  loc_0047CDE9: var_154 = var_184
  loc_0047CE0D: var_158 = .Proc_2_10_47FC00(var_144)
  loc_0047CE69: If (var_140 + 1 Or var_144) = 0 Then
  loc_0047CEAF:   var_5C = "Alterar Configuração da Rodada"
  loc_0047CED2:   var_4C = "Alterar Configuração para a Rodada que está em Venda"
  loc_0047CEED:   MsgBox(var_4C, 292, var_5C, var_6C, var_7C)
  loc_0047CF28:   If (MsgBox(var_4C, 292, var_5C, var_6C, var_7C) = 6) Then
  loc_0047CF6C:     var_14C = var_18C
  loc_0047CF89:     var_150 = .txtVl_Cartela_UnknownEvent_11
  loc_0047CFC8:   End If
  loc_0047CFC8: End If
  loc_0047CFE8: var_80A8 = frmConfigGeralRodada.Proc_2_10_47FC00(&HFFFFFF)
  loc_0047D058: frmConfigGeralRodada.cmdAtualizar.Enabled = FFFFFFFFh
  loc_0047D0D1: frmConfigGeralRodada.cmdFechar.Enabled = FFFFFFFFh
  loc_0047D109: Call frmConfigGeralRodada.cmdFechar.SetFocus
  loc_0047D11B: GoTo loc_0047D31D
  loc_0047D120: ' Referenced from: 0047BD15
  loc_0047D12F: var_28 = "cmdAtualizar_Click"
  loc_0047D17C: If Proc_16_0_4D89D0("frmConfigGeralRodada") <> 3 Then
  loc_0047D185:   If var_194 = 4 Then GoTo loc_0047D2FD
  loc_0047D192:   If var_194 = 5 Then GoTo loc_0047D30E
  loc_0047D198:   GoTo loc_0047D31D
  loc_0047D1A2: Else
  loc_0047D1A9:   var_80B0 = Err
  loc_0047D1F8:   var_80B4 = Err
  loc_0047D209:   var_14C = Err
  loc_0047D225:   var_148 = Err.Number
  loc_0047D22A:   var_150 = var_148
  loc_0047D28C:   Err = var_148
  loc_0047D291:   var_158 = Err
  loc_0047D2FB:   GoTo loc_0047D31D
  loc_0047D306:   var_80B8 = Resume(-2)
  loc_0047D30C:   GoTo loc_0047D31D
  loc_0047D317:   var_80BC = Resume(-1)
  loc_0047D31D: End If
  loc_0047D31D: ' Referenced from: 0047D2FB
  loc_0047D31D: ' Referenced from: 0047D30C
  loc_0047D31D: Exit Sub
  loc_0047D329: GoTo loc_0047D3B4
  loc_0047D3B3: Exit Sub
  loc_0047D3B4: ' Referenced from: 0047D329
End Sub

Private Sub cmdFechar_UnknownEvent_9 '47D3E0
  Dim var_B8 As Variant
  loc_0047D445: On Error GoTo loc_0047D4FC
  loc_0047D489: var_B8 = var_E0
  loc_0047D4B2: var_BC = Global.Unload Me
  loc_0047D4F7: GoTo loc_0047D6F9
  loc_0047D4FC: ' Referenced from: 0047D445
  loc_0047D50B: var_28 = "cmdFechar_Click"
  loc_0047D558: If Proc_16_0_4D89D0("frmConfigGeralRodada") <> 3 Then
  loc_0047D561:   If var_E8 = 4 Then GoTo loc_0047D6D9
  loc_0047D56E:   If var_E8 = 5 Then GoTo loc_0047D6EA
  loc_0047D574:   GoTo loc_0047D6F9
  loc_0047D57E: Else
  loc_0047D585:   var_8010 = Err
  loc_0047D5D4:   var_8014 = Err
  loc_0047D5E5:   var_B8 = Err
  loc_0047D601:   var_B4 = Err.Number
  loc_0047D606:   var_BC = var_B4
  loc_0047D668:   Err = var_B4
  loc_0047D66D:   var_C4 = Err
  loc_0047D6D7:   GoTo loc_0047D6F9
  loc_0047D6E2:   var_8018 = Resume(-2)
  loc_0047D6E8:   GoTo loc_0047D6F9
  loc_0047D6F3:   var_801C = Resume(-1)
  loc_0047D6F9: End If
  loc_0047D6F9: ' Referenced from: 0047D6D7
  loc_0047D6F9: ' Referenced from: 0047D6E8
  loc_0047D6F9: Exit Sub
  loc_0047D704: GoTo loc_0047D748
  loc_0047D747: Exit Sub
  loc_0047D748: ' Referenced from: 0047D704
End Sub

Private Sub txtVl_Cartela_UnknownEvent_11(arg_C) '480CE0
  Dim var_B8 As Err
  loc_00480D45: On Error GoTo loc_00480D82
  loc_00480D63: If arg_C = Asc(".") Then
  loc_00480D71:   var_8008 = Asc(global_004193C8)
  loc_00480D7D: End If
  loc_00480D7D: GoTo loc_00480F7F
  loc_00480D82: ' Referenced from: 00480D45
  loc_00480D91: var_28 = "txtVl_Cartela_KeyPress"
  loc_00480DDE: If Proc_16_0_4D89D0("frmConfigGeralRodada") <> 3 Then
  loc_00480DE7:   If var_E0 = 4 Then GoTo loc_00480F5F
  loc_00480DF4:   If var_E0 = 5 Then GoTo loc_00480F70
  loc_00480DFA:   GoTo loc_00480F7F
  loc_00480E04: Else
  loc_00480E0B:   var_8010 = Err
  loc_00480E5A:   var_8014 = Err
  loc_00480E6B:   var_B8 = Err
  loc_00480E87:   var_B4 = Err.Number
  loc_00480E8C:   var_BC = var_B4
  loc_00480EEE:   Err = var_B4
  loc_00480EF3:   var_C4 = Err
  loc_00480F5D:   GoTo loc_00480F7F
  loc_00480F68:   var_8018 = Resume(-2)
  loc_00480F6E:   GoTo loc_00480F7F
  loc_00480F79:   var_801C = Resume(-1)
  loc_00480F7F: End If
  loc_00480F7F: ' Referenced from: 00480F5D
  loc_00480F7F: ' Referenced from: 00480F6E
  loc_00480F7F: Exit Sub
  loc_00480F8A: GoTo loc_00480FCE
  loc_00480FCD: Exit Sub
  loc_00480FCE: ' Referenced from: 00480F8A
End Sub

Private Sub txtVl_Bingo_UnknownEvent_11(arg_C) '4809A0
  Dim var_B8 As Err
  loc_00480A05: On Error GoTo loc_00480A66
  loc_00480A25: var_B8 = frmConfigGeralRodada.txtVl_Cartela_UnknownEvent_11(arg_C)
  loc_00480A61: GoTo loc_00480C63
  loc_00480A66: ' Referenced from: 00480A05
  loc_00480A75: var_28 = "txtVl_Bingo_KeyPress"
  loc_00480AC2: If Proc_16_0_4D89D0("frmConfigGeralRodada") <> 3 Then
  loc_00480ACB:   If var_E4 = 4 Then GoTo loc_00480C43
  loc_00480AD8:   If var_E4 = 5 Then GoTo loc_00480C54
  loc_00480ADE:   GoTo loc_00480C63
  loc_00480AE8: Else
  loc_00480AEF:   var_800C = Err
  loc_00480B3E:   var_8010 = Err
  loc_00480B4F:   var_B8 = Err
  loc_00480B6B:   var_B4 = Err.Number
  loc_00480B70:   var_BC = var_B4
  loc_00480BD2:   Err = var_B4
  loc_00480BD7:   var_C4 = Err
  loc_00480C41:   GoTo loc_00480C63
  loc_00480C4C:   var_8014 = Resume(-2)
  loc_00480C52:   GoTo loc_00480C63
  loc_00480C5D:   var_8018 = Resume(-1)
  loc_00480C63: End If
  loc_00480C63: ' Referenced from: 00480C41
  loc_00480C63: ' Referenced from: 00480C52
  loc_00480C63: Exit Sub
  loc_00480C6E: GoTo loc_00480CB2
  loc_00480CB1: Exit Sub
  loc_00480CB2: ' Referenced from: 00480C6E
End Sub

Private Sub txtVl_Acumulado_UnknownEvent_11(arg_C) '480660
  Dim var_B8 As Err
  loc_004806C5: On Error GoTo loc_00480726
  loc_004806E5: var_B8 = frmConfigGeralRodada.txtVl_Cartela_UnknownEvent_11(arg_C)
  loc_00480721: GoTo loc_00480923
  loc_00480726: ' Referenced from: 004806C5
  loc_00480735: var_28 = "txtVl_Acumulado_KeyPress"
  loc_00480782: If Proc_16_0_4D89D0("frmConfigGeralRodada") <> 3 Then
  loc_0048078B:   If var_E4 = 4 Then GoTo loc_00480903
  loc_00480798:   If var_E4 = 5 Then GoTo loc_00480914
  loc_0048079E:   GoTo loc_00480923
  loc_004807A8: Else
  loc_004807AF:   var_800C = Err
  loc_004807FE:   var_8010 = Err
  loc_0048080F:   var_B8 = Err
  loc_0048082B:   var_B4 = Err.Number
  loc_00480830:   var_BC = var_B4
  loc_00480892:   Err = var_B4
  loc_00480897:   var_C4 = Err
  loc_00480901:   GoTo loc_00480923
  loc_0048090C:   var_8014 = Resume(-2)
  loc_00480912:   GoTo loc_00480923
  loc_0048091D:   var_8018 = Resume(-1)
  loc_00480923: End If
  loc_00480923: ' Referenced from: 00480901
  loc_00480923: ' Referenced from: 00480912
  loc_00480923: Exit Sub
  loc_0048092E: GoTo loc_00480972
  loc_00480971: Exit Sub
  loc_00480972: ' Referenced from: 0048092E
End Sub

Private Sub txtVl_SuperBingo_UnknownEvent_11(arg_C) '481680
  Dim var_B8 As Err
  loc_004816E5: On Error GoTo loc_00481746
  loc_00481705: var_B8 = frmConfigGeralRodada.txtVl_Cartela_UnknownEvent_11(arg_C)
  loc_00481741: GoTo loc_00481943
  loc_00481746: ' Referenced from: 004816E5
  loc_00481755: var_28 = "txtVl_SuperBingo_KeyPress"
  loc_004817A2: If Proc_16_0_4D89D0("frmConfigGeralRodada") <> 3 Then
  loc_004817AB:   If var_E4 = 4 Then GoTo loc_00481923
  loc_004817B8:   If var_E4 = 5 Then GoTo loc_00481934
  loc_004817BE:   GoTo loc_00481943
  loc_004817C8: Else
  loc_004817CF:   var_800C = Err
  loc_0048181E:   var_8010 = Err
  loc_0048182F:   var_B8 = Err
  loc_0048184B:   var_B4 = Err.Number
  loc_00481850:   var_BC = var_B4
  loc_004818B2:   Err = var_B4
  loc_004818B7:   var_C4 = Err
  loc_00481921:   GoTo loc_00481943
  loc_0048192C:   var_8014 = Resume(-2)
  loc_00481932:   GoTo loc_00481943
  loc_0048193D:   var_8018 = Resume(-1)
  loc_00481943: End If
  loc_00481943: ' Referenced from: 00481921
  loc_00481943: ' Referenced from: 00481932
  loc_00481943: Exit Sub
  loc_0048194E: GoTo loc_00481992
  loc_00481991: Exit Sub
  loc_00481992: ' Referenced from: 0048194E
End Sub

Private Sub Proc_2_10_47FC00(arg_C) '47FC00
  Dim var_B8 As Variant
  loc_0047FC4E: On Error GoTo loc_004803F1
  loc_0047FC75: var_B8 = frmConfigGeralRodada.lblVl_Cartela
  loc_0047FC91: var_B8.Enabled = arg_C
  loc_0047FC99: var_BC = var_B8
  loc_0047FD38: frmConfigGeralRodada.txtVl_Cartela.DispID_8001000D = arg_C
  loc_0047FD68: var_B8 = frmConfigGeralRodada.lblVl_Serie
  loc_0047FD84: var_B8.Enabled = arg_C
  loc_0047FD8C: var_BC = var_B8
  loc_0047FE2B: frmConfigGeralRodada.txtVl_Serie.DispID_8001000D = arg_C
  loc_0047FE5B: var_B8 = frmConfigGeralRodada.lblVl_Linha
  loc_0047FE77: var_B8.Enabled = arg_C
  loc_0047FE7F: var_BC = var_B8
  loc_0047FF1E: frmConfigGeralRodada.txtVl_Linha.DispID_8001000D = arg_C
  loc_0047FF4E: var_B8 = frmConfigGeralRodada.lblVl_Bingo
  loc_0047FF6A: var_B8.Enabled = arg_C
  loc_0047FF72: var_BC = var_B8
  loc_00480011: frmConfigGeralRodada.txtVl_Bingo.DispID_8001000D = arg_C
  loc_00480041: var_B8 = frmConfigGeralRodada.lblVl_Acumulado
  loc_0048005D: var_B8.Enabled = arg_C
  loc_00480065: var_BC = var_B8
  loc_00480104: frmConfigGeralRodada.txtVl_Acumulado.DispID_8001000D = arg_C
  loc_00480134: var_B8 = frmConfigGeralRodada.lblVl_SuperBingo
  loc_00480150: var_B8.Enabled = arg_C
  loc_00480158: var_BC = var_B8
  loc_004801F7: frmConfigGeralRodada.txtVl_SuperBingo.DispID_8001000D = arg_C
  loc_00480227: var_B8 = frmConfigGeralRodada.lblQt_BolaMaxima
  loc_00480243: var_B8.Enabled = arg_C
  loc_0048024B: var_BC = var_B8
  loc_004802EA: frmConfigGeralRodada.txtQt_BolaMaxima.DispID_8001000D = arg_C
  loc_0048031A: var_B8 = frmConfigGeralRodada.lblTipoSerie
  loc_00480336: var_B8.Enabled = arg_C
  loc_0048033E: var_BC = var_B8
  loc_004803DD: frmConfigGeralRodada.cboTipoSerie.DispID_8001000D = arg_C
  loc_004803EC: GoTo loc_004805EE
  loc_004803F1: ' Referenced from: 0047FC4E
  loc_00480400: var_28 = "HabilitaControles"
  loc_0048044D: If Proc_16_0_4D89D0("frmConfigGeralRodada") <> 3 Then
  loc_00480456:   If var_100 = 4 Then GoTo loc_004805CE
  loc_00480463:   If var_100 = 5 Then GoTo loc_004805DF
  loc_00480469:   GoTo loc_004805EE
  loc_00480473: Else
  loc_0048047A:   var_8008 = Err
  loc_004804C9:   var_800C = Err
  loc_004804DA:   var_B8 = Err
  loc_004804F6:   var_B4 = Err.Number
  loc_004804FB:   var_BC = var_B4
  loc_0048055D:   Err = var_B4
  loc_00480562:   var_C4 = Err
  loc_004805CC:   GoTo loc_004805EE
  loc_004805D7:   var_8010 = Resume(-2)
  loc_004805DD:   GoTo loc_004805EE
  loc_004805E8:   var_8014 = Resume(-1)
  loc_004805EE: End If
  loc_004805EE: ' Referenced from: 004805CC
  loc_004805EE: ' Referenced from: 004805DD
  loc_004805EE: Exit Sub
  loc_004805F9: GoTo loc_0048063D
  loc_0048063C: Exit Sub
  loc_0048063D: ' Referenced from: 004805F9
End Sub

Private Sub Proc_2_11_4819C0
  loc_00481A04: ReDim var_24(0 To 0)
  loc_00481A55: global_004DC038 = Array("Empty")
  loc_00481A60: GoTo loc_00481A78
  loc_00481A77: Exit Sub
  loc_00481A78: ' Referenced from: 00481A60
End Sub
