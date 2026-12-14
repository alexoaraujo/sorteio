VERSION 5.00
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
  Begin SSPanel SSPanel1 'Offset: 000258A0
    Left = 0
    Top = 0
    Width = 8295
    Height = 5400
    Tag = "F=0"
    TabIndex = 13
    Begin SSPanel pnlVlCartela 'Offset: 00025930
      Left = 120
      Top = 120
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 14
      Begin TDBNumber txtVl_Cartela 'Offset: 000259C4
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 0
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":0
      End
      Begin Label lblVl_Cartela 'Offset: 00025C8F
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
    Begin SSPanel pnlVlSerie 'Offset: 00025CDE
      Left = 120
      Top = 840
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 16
      Begin TDBNumber txtVl_Serie 'Offset: 00025D70
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 1
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":26E
      End
      Begin Label lblVl_Serie 'Offset: 00026037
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
    Begin SSPanel pnlVlLinha 'Offset: 00026082
      Left = 120
      Top = 1560
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 18
      Begin TDBNumber txtVl_Linha 'Offset: 00026114
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 2
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":4DC
      End
      Begin Label lblVl_Linha 'Offset: 000263DB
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
    Begin SSPanel pnlVlBingo 'Offset: 00026426
      Left = 120
      Top = 2280
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 20
      Begin TDBNumber txtVl_Bingo 'Offset: 000264B8
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 3
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":74A
      End
      Begin Label lblVl_Bingo 'Offset: 0002677F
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
    Begin SSPanel pnlVlAcumulado 'Offset: 000267CA
      Left = 3840
      Top = 120
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 22
      Begin TDBNumber txtVl_Acumulado 'Offset: 00026860
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 6
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":9B8
      End
      Begin Label lblVl_Acumulado 'Offset: 00026B2F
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
    Begin SSPanel pnlVlSuperBingo 'Offset: 00026B82
      Left = 3840
      Top = 840
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 24
      Begin TDBNumber txtVl_SuperBingo 'Offset: 00026C19
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 7
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":C26
      End
      Begin Label lblVl_SuperBingo 'Offset: 00026EEA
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
    Begin SSPanel pnlQtBolaMaxima 'Offset: 00026F40
      Left = 3840
      Top = 1560
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 26
      Begin TDBNumber txtQt_BolaMaxima 'Offset: 00026FD7
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 8
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":E94
      End
      Begin Label lblQt_BolaMaxima 'Offset: 0002728C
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
    Begin SSPanel pnlTipoSerie 'Offset: 000272E1
      Left = 3840
      Top = 2280
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 28
      Begin SSOleDBCombo cboTipoSerie 'Offset: 00027375
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        Tag = "SSOleDBCombo"
        TabIndex = 9
      End
      Begin Label lblTipoSerie 'Offset: 00027598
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
    Begin SSCommand cmdFechar 'Offset: 000275ED
      Left = 6345
      Top = 3720
      Width = 1185
      Height = 420
      Tag = "F=0"
      TabIndex = 12
    End
    Begin SSCommand cmdAtualizar 'Offset: 00027680
      Left = 5040
      Top = 3720
      Width = 1185
      Height = 420
      Tag = "F=0"
      TabIndex = 11
    End
    Begin SSPanel pnlQt_CartJogador 'Offset: 00027719
      Left = 3840
      Top = 3000
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 30
      Begin TDBNumber txtQt_CartJogador 'Offset: 000277B2
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 10
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":1102
      End
      Begin Label lblQt_CartJogador 'Offset: 00027A71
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
    Begin SSPanel SSPanel2 'Offset: 00027AC9
      Left = 120
      Top = 3000
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 32
      Begin SSOleDBCombo cboTipoRodada 'Offset: 00027B59
        Left = 1560
        Top = 120
        Width = 2055
        Height = 315
        Tag = "SSDBCombo"
        TabIndex = 4
      End
      Begin Label Label1 'Offset: 00027DA3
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
    Begin SSCheck chkHabilitarPreVenda 'Offset: 00027DE8
      Left = 0
      Top = 3600
      Width = 2295
      Height = 255
      TabIndex = 5
    End
End

Attribute VB_Name = "frmConfigGeralRodada"


Private Sub Form_Activate() '47D770
  Dim var_DC As Me
  Dim var_BC As Me
  Dim var_2C As Variant
  Dim var_34 As Variant
  Dim  As DataObject
  loc_0047D799: var_14 = &H401A28
  loc_0047D7B2: var_C = 0
  loc_0047D7C5: var_4 = 1
  loc_0047D7CC: var_4 = 2
  loc_0047D7D5: On Error Resume Next
  loc_0047D7DB: var_4 = 4
  loc_0047D7EB: call __vbaCastObj(Me, 00418928h, 00000001h, edi, esi, ebx)
  loc_0047D7F6: Set var_2C = __vbaCastObj(Me, 00418928h, 00000001h, edi, esi, ebx)
  loc_0047D800: Proc_00481A90(var_2C, Me, var_2C)
  loc_0047D80E: var_4 = 6
  loc_0047D82E: frmConfigGeralRodada.Proc_2_10_47FC00(Me, var_B8)
  loc_0047D854: var_12C = &H4DC064
  loc_0047D85E: GoTo loc_0047D86A
  loc_0047D860: var_12C = &H4DC064
  loc_0047D86A: 
  loc_0047D883: .DispID_558
  loc_0047D89B: Set var_DC = &H4DC064
  loc_0047D8AA: var_4 = 10
  loc_0047D8C7: Unknown_VTable_Call[eax+000000DCh]
  loc_0047D8DC: If var_C4 >= 0 Then GoTo loc_0047D904
  loc_0047D8FC: var_130 = var_C4
  loc_0047D902: GoTo loc_0047D90E
  loc_0047D904: var_130 = 0
  loc_0047D915: If var_C0 = 0 Then GoTo loc_0047D974
  loc_0047D917: var_4 = 11
  loc_0047D92D: var_DC = envJogoBingo.Width
  loc_0047D942: If var_DC >= 0 Then GoTo loc_0047D96A
  loc_0047D962: var_134 = var_DC
  loc_0047D968: GoTo loc_0047D974
  loc_0047D96A: var_134 = 0
  loc_0047D994: var_138 = &H4DC064
  loc_0047D99E: GoTo loc_0047D9AA
  loc_0047D9A0: var_138 = &H4DC064
  loc_0047D9AA: 
  loc_0047D9C3: var_4 = 16
  loc_0047D9E0: call var_DC.SaveProp(var_B8, 00419CCCh, 00000080h, 00419CCCh, 000000DCh, var_DC, var_C0)
  loc_0047D9F2: If var_DC.SaveProp(var_B8, 00419CCCh, 00000080h, 00419CCCh, 000000DCh, var_DC, var_C0) >= 0 Then GoTo loc_0047DA17
  loc_0047DA0F: var_13C = var_DC
  loc_0047DA15: GoTo loc_0047DA21
  loc_0047DA17: var_13C = 0
  loc_0047DA21: 
  loc_0047DA37: var_BC = Me.Caption
  loc_0047DA3C: var_C8 = var_BC
  loc_0047DA49: If var_BC >= 0 Then GoTo loc_0047DA6E
  loc_0047DA66: var_140 = var_DC
  loc_0047DA6C: GoTo loc_0047DA78
  loc_0047DA6E: var_140 = 0
  loc_0047DA78: 
  loc_0047DA83: edx = word ptr var_B8 + 1
  loc_0047DA8F: eax = word ptr var_BC + 1
  loc_0047DA90: edx = word ptr var_B8 + 1 Or word ptr var_BC + 1
  loc_0047DA94: If word ptr var_B8 + 1 Or word ptr var_BC + 1 <> 0 Then GoTo loc_0047DB52
  loc_0047DA9A: var_4 = &H12
  loc_0047DAA1: call Beep(var_DC, 00419CCCh, 00000050h, var_DC, 00419CCCh, 00000034h)
  loc_0047DAA7: var_4 = &H14
  loc_0047DAAE: call Beep
  loc_0047DAB4: var_4 = &H16
  loc_0047DABB: var_6C = 80020004h
  loc_0047DAC2: var_74 = 10
  loc_0047DAC9: var_5C = 80020004h
  loc_0047DAD0: var_64 = 10
  loc_0047DAD7: var_8C = "CONFIG. RODADA ATUAL"
  loc_0047DAE1: var_94 = 8
  loc_0047DAFA: var_7C = "Configuração Inexistente !!!"
  loc_0047DB01: var_84 = 8
  loc_0047DB2C: MsgBox 8, 64, 8, 10, 10
  loc_0047DB4D: GoTo loc_0047F941
  loc_0047DB6C: Me.Caption = var_2C
  loc_0047DB7E: If var_DC >= 0 Then GoTo loc_0047DBA3
  loc_0047DB9B: var_144 = var_DC
  loc_0047DBA1: GoTo loc_0047DBAD
  loc_0047DBA3: var_144 = 0
  loc_0047DBAD: 
  loc_0047DBB0: var_C8 = var_2C
  loc_0047DBB6: var_7C = "Vl_Cartela"
  loc_0047DBBD: var_84 = 8
  loc_0047DC00: Me.var_30 = Forms
  loc_0047DC05: var_CC = var_BC
  loc_0047DC12: If var_BC >= 0 Then GoTo loc_0047DC37
  loc_0047DC2F: var_148 = var_BC
  loc_0047DC35: GoTo loc_0047DC41
  loc_0047DC37: var_148 = 0
  loc_0047DC41: var_8C = "#0.00"
  loc_0047DC4B: var_94 = 8
  loc_0047DC67: var_F8 = var_30
  loc_0047DC6D: var_30 = 0
  loc_0047DC7D: var_44 = 9
  loc_0047DC94: 10 = Format(9, 8)
  loc_0047DC9E: ecx = 10
  loc_0047DCA7: var_74 = 8
  loc_0047DCE7: Set var_34 = Me
  loc_0047DCEE: .DispID_A
  loc_0047DD3C: Unknown_VTable_Call[ecx+54h]
  loc_0047DD4E: If var_DC >= 0 Then GoTo loc_0047DD73
  loc_0047DD6B: var_14C = var_DC
  loc_0047DD71: GoTo loc_0047DD7D
  loc_0047DD73: var_14C = 0
  loc_0047DD7D: 
  loc_0047DD80: var_C8 = var_2C
  loc_0047DD86: var_7C = "Vl_Serie"
  loc_0047DD8D: var_84 = 8
  loc_0047DDD0: Unknown_VTable_Call[edx+28h]
  loc_0047DDE2: If var_BC >= 0 Then GoTo loc_0047DE07
  loc_0047DE05: GoTo loc_0047DE11
  loc_0047DE07: var_150 = 0
  loc_0047DE11: var_8C = "#0.00"
  loc_0047DE1B: var_94 = 8
  loc_0047DE3D: var_30 = 0
  loc_0047DE4A: var_3C = var_FC
  loc_0047DE4D: var_44 = 9
  loc_0047DE64: 10 = Format(9, 8)
  loc_0047DE6E: ecx = 10
  loc_0047DE77: var_74 = 8
  loc_0047DEB7: Set var_34 = Me
  loc_0047DEBE: .DispID_A
  loc_0047DF0C: Unknown_VTable_Call[eax+54h]
  loc_0047DF1E: If var_C4 >= 0 Then GoTo loc_0047DF43
  loc_0047DF3B: var_154 = var_C4
  loc_0047DF41: GoTo loc_0047DF4D
  loc_0047DF43: var_154 = 0
  loc_0047DF4D: 
  loc_0047DF50: var_C8 = var_2C
  loc_0047DF56: var_7C = "TipoRodada"
  loc_0047DF5D: var_84 = 8
  loc_0047DFA0: Unknown_VTable_Call[ecx+28h]
  loc_0047DFB2: If var_BC >= 0 Then GoTo loc_0047DFD7
  loc_0047DFCF: var_158 = var_BC
  loc_0047DFD5: GoTo loc_0047DFE1
  loc_0047DFD7: var_158 = 0
  loc_0047DFE1: 
  loc_0047DFEA: var_30 = 0
  loc_0047DFF7: var_3C = var_100
  loc_0047DFFA: var_44 = 9
  loc_0047E03A: Set var_34 = Me
  loc_0047E041: .DispID_A
  loc_0047E07D: Unknown_VTable_Call[eax+54h]
  loc_0047E08F: If var_C4 >= 0 Then GoTo loc_0047E0B4
  loc_0047E0AC: var_15C = var_C4
  loc_0047E0B2: GoTo loc_0047E0BE
  loc_0047E0B4: var_15C = 0
  loc_0047E0BE: 
  loc_0047E0C1: var_C8 = var_2C
  loc_0047E0C7: var_7C = "Vl_Linha"
  loc_0047E0CE: var_84 = 8
  loc_0047E111: Unknown_VTable_Call[ecx+28h]
  loc_0047E123: If var_BC >= 0 Then GoTo loc_0047E148
  loc_0047E140: var_160 = var_BC
  loc_0047E146: GoTo loc_0047E152
  loc_0047E148: var_160 = 0
  loc_0047E152: var_8C = "#0.00"
  loc_0047E15C: var_94 = 8
  loc_0047E17E: var_30 = 0
  loc_0047E18B: var_3C = var_104
  loc_0047E18E: var_44 = 9
  loc_0047E1A5: 10 = Format(9, 8)
  loc_0047E1AF: ecx = 9
  loc_0047E1B8: var_74 = 8
  loc_0047E1F8: Set var_34 = var_34
  loc_0047E1FF: .DispID_A
  loc_0047E24D: Unknown_VTable_Call[edx+54h]
  loc_0047E25F: If var_C4 >= 0 Then GoTo loc_0047E284
  loc_0047E282: GoTo loc_0047E28E
  loc_0047E284: var_164 = 0
  loc_0047E28E: 
  loc_0047E291: var_C8 = var_2C
  loc_0047E297: var_7C = "Vl_Bingo"
  loc_0047E29E: var_84 = 8
  loc_0047E2E1: Unknown_VTable_Call[eax+28h]
  loc_0047E2F3: If var_BC >= 0 Then GoTo loc_0047E318
  loc_0047E310: var_168 = var_BC
  loc_0047E316: GoTo loc_0047E322
  loc_0047E318: var_168 = 0
  loc_0047E322: var_8C = "#0.00"
  loc_0047E32C: var_94 = 8
  loc_0047E34E: var_30 = 0
  loc_0047E35B: var_3C = var_108
  loc_0047E35E: var_44 = 9
  loc_0047E375: 10 = Format(9, 8)
  loc_0047E37F: ecx = 10
  loc_0047E388: var_74 = 8
  loc_0047E3C8: Set var_34 = Me
  loc_0047E3CF: .DispID_A
  loc_0047E41D: Unknown_VTable_Call[ecx+54h]
  loc_0047E42F: If var_C4 >= 0 Then GoTo loc_0047E454
  loc_0047E44C: var_16C = var_DC
  loc_0047E452: GoTo loc_0047E45E
  loc_0047E454: var_16C = 0
  loc_0047E45E: 
  loc_0047E461: var_C8 = var_2C
  loc_0047E467: var_7C = "Vl_Acumulado"
  loc_0047E46E: var_84 = 8
  loc_0047E4B1: Unknown_VTable_Call[edx+28h]
  loc_0047E4C3: If var_BC >= 0 Then GoTo loc_0047E4E8
  loc_0047E4E6: GoTo loc_0047E4F2
  loc_0047E4E8: var_170 = 0
  loc_0047E4F2: var_8C = "#0.00"
  loc_0047E4FC: var_94 = 8
  loc_0047E51E: var_30 = 0
  loc_0047E52B: var_3C = var_10C
  loc_0047E52E: var_44 = 9
  loc_0047E545: 10 = Format(9, 8)
  loc_0047E54F: ecx = 10
  loc_0047E558: var_74 = 8
  loc_0047E598: Set var_34 = Me
  loc_0047E59F: .DispID_A
  loc_0047E5ED: Unknown_VTable_Call[eax+54h]
  loc_0047E5FF: If var_C4 >= 0 Then GoTo loc_0047E624
  loc_0047E61C: var_174 = var_C4
  loc_0047E622: GoTo loc_0047E62E
  loc_0047E624: var_174 = 0
  loc_0047E62E: 
  loc_0047E631: var_C8 = var_2C
  loc_0047E637: var_7C = "Vl_SuperBingo"
  loc_0047E63E: var_84 = 8
  loc_0047E681: Unknown_VTable_Call[ecx+28h]
  loc_0047E693: If var_BC >= 0 Then GoTo loc_0047E6B8
  loc_0047E6B0: var_178 = var_BC
  loc_0047E6B6: GoTo loc_0047E6C2
  loc_0047E6B8: var_178 = 0
  loc_0047E6C2: var_8C = "#0.00"
  loc_0047E6CC: var_94 = 8
  loc_0047E6EE: var_30 = 0
  loc_0047E6FB: var_3C = var_110
  loc_0047E6FE: var_44 = 9
  loc_0047E715: 10 = Format(9, 8)
  loc_0047E71F: ecx = 9
  loc_0047E728: var_74 = 8
  loc_0047E768: Set var_34 = var_34
  loc_0047E76F: .DispID_A
  loc_0047E7BD: Unknown_VTable_Call[edx+54h]
  loc_0047E7CF: If var_C4 >= 0 Then GoTo loc_0047E7F4
  loc_0047E7F2: GoTo loc_0047E7FE
  loc_0047E7F4: var_17C = 0
  loc_0047E7FE: 
  loc_0047E801: var_C8 = var_2C
  loc_0047E807: var_7C = "Qt_BolaMaxima"
  loc_0047E80E: var_84 = 8
  loc_0047E851: Unknown_VTable_Call[eax+28h]
  loc_0047E863: If var_BC >= 0 Then GoTo loc_0047E888
  loc_0047E880: var_180 = var_BC
  loc_0047E886: GoTo loc_0047E892
  loc_0047E888: var_180 = 0
  loc_0047E892: var_8C = "#0"
  loc_0047E89C: var_94 = 8
  loc_0047E8BE: var_30 = 0
  loc_0047E8CB: var_3C = var_114
  loc_0047E8CE: var_44 = 9
  loc_0047E8E5: 10 = Format(9, 8)
  loc_0047E924: Set var_34 = Me
  loc_0047E92B: .DispID_A
  loc_0047E975: Unknown_VTable_Call[edx+54h]
  loc_0047E987: If var_C4 >= 0 Then GoTo loc_0047E9AC
  loc_0047E9AA: GoTo loc_0047E9B6
  loc_0047E9AC: var_184 = 0
  loc_0047E9B6: 
  loc_0047E9B9: var_C8 = var_2C
  loc_0047E9BF: var_7C = "Qt_CartJogador"
  loc_0047E9C6: var_84 = 8
  loc_0047EA09: Unknown_VTable_Call[eax+28h]
  loc_0047EA1B: If var_BC >= 0 Then GoTo loc_0047EA40
  loc_0047EA38: var_188 = var_BC
  loc_0047EA3E: GoTo loc_0047EA4A
  loc_0047EA40: var_188 = 0
  loc_0047EA4A: var_8C = "#0"
  loc_0047EA54: var_94 = 8
  loc_0047EA67: var_54 = 8
  loc_0047EA76: var_30 = 0
  loc_0047EA83: var_3C = var_118
  loc_0047EA86: var_44 = 9
  loc_0047EA9D: 10 = Format(9, var_54)
  loc_0047EAA7: ecx = 10
  loc_0047EAB0: var_74 = 8
  loc_0047EAF0: Set var_34 = Me
  loc_0047EAF7: .DispID_A
  loc_0047EB2B: var_4 = &H2E
  loc_0047EB45: Unknown_VTable_Call[ecx+54h]
  loc_0047EB57: If var_C4 >= 0 Then GoTo loc_0047EB7C
  loc_0047EB74: var_18C = var_DC
  loc_0047EB7A: GoTo loc_0047EB86
  loc_0047EB7C: var_18C = 0
  loc_0047EB86: 
  loc_0047EB89: var_C8 = var_2C
  loc_0047EB8F: var_7C = "TipoSerie"
  loc_0047EB96: var_84 = 8
  loc_0047EBD9: Unknown_VTable_Call[edx+28h]
  loc_0047EBEB: If var_BC >= 0 Then GoTo loc_0047EC10
  loc_0047EC0E: GoTo loc_0047EC1A
  loc_0047EC10: var_190 = 0
  loc_0047EC1A: 
  loc_0047EC36: Unknown_VTable_Call[eax+34h]
  loc_0047EC48: If var_D4 >= 0 Then GoTo loc_0047EC6D
  loc_0047EC65: var_194 = var_D4
  loc_0047EC6B: GoTo loc_0047EC77
  loc_0047EC6D: var_194 = 0
  loc_0047EC77: var_8C = &H4185A8
  loc_0047EC81: var_94 = &H8008
  loc_0047EC96: Var_Ret_1 = (9 = 8)
  loc_0047EC9C: var_D8 = Var_Ret_1
  loc_0047ECC8: If Var_Ret_1 = 0 Then GoTo loc_0047EE63
  loc_0047ECCE: var_4 = &H30
  loc_0047ECD5: var_9C = &H4185A8
  loc_0047ECDF: var_A4 = 8
  loc_0047ECE9: var_7C = 0
  loc_0047ECF0: var_84 = 2
  loc_0047ED85: .DispID_A
  loc_0047ED9A: Set 0 = Me
  loc_0047EDA5: QueryInterface
  loc_0047EDBA: Set var_34 = var_54
  loc_0047EDC1: QueryInterface
  loc_0047EDF1: var_4 = &H32
  loc_0047EDF8: var_7C = "12000 cartelas"
  loc_0047EDFF: var_84 = 8
  loc_0047EE4F: .DispID_A
  loc_0047EE5E: GoTo loc_0047F205
  loc_0047EE63: var_4 = &H34
  loc_0047EE7D: Unknown_VTable_Call[ecx+54h]
  loc_0047EE8F: If var_C4 >= 0 Then GoTo loc_0047EEB4
  loc_0047EEAC: var_198 = var_DC
  loc_0047EEB2: GoTo loc_0047EEBE
  loc_0047EEB4: var_198 = 0
  loc_0047EEBE: 
  loc_0047EEC1: var_C8 = Me
  loc_0047EEC7: var_7C = "TipoSerie"
  loc_0047EECE: var_84 = 8
  loc_0047EF11: Unknown_VTable_Call[edx+28h]
  loc_0047EF23: If var_BC >= 0 Then GoTo loc_0047EF48
  loc_0047EF46: GoTo loc_0047EF52
  loc_0047EF48: var_19C = 0
  loc_0047EF52: 
  loc_0047EF6E: Unknown_VTable_Call[eax+34h]
  loc_0047EF80: If var_D4 >= 0 Then GoTo loc_0047EFA5
  loc_0047EF9D: var_1A0 = var_D4
  loc_0047EFA3: GoTo loc_0047EFAF
  loc_0047EFA5: var_1A0 = 0
  loc_0047EFAF: var_8C = &H419ECC
  loc_0047EFB9: var_94 = &H8008
  loc_0047EFCE: Var_Ret_2 = (9 = 8)
  loc_0047EFD4: var_D8 = Var_Ret_2
  loc_0047F000: If Var_Ret_1 = 0 Then GoTo loc_0047F198
  loc_0047F006: var_4 = &H36
  loc_0047F00D: var_9C = &H419ECC
  loc_0047F017: var_A4 = 8
  loc_0047F021: var_7C = 0
  loc_0047F028: var_84 = 2
  loc_0047F0BD: .DispID_A
  loc_0047F0D2: Set 0 = Me
  loc_0047F0DD: QueryInterface
  loc_0047F0F2: Set var_34 = var_54
  loc_0047F0F9: QueryInterface
  loc_0047F129: var_4 = &H38
  loc_0047F130: var_7C = "24000 cartelas"
  loc_0047F137: var_84 = 8
  loc_0047F180: Set var_2C = Me
  loc_0047F187: .DispID_A
  loc_0047F196: GoTo loc_0047F205
  loc_0047F198: var_4 = &H3C
  loc_0047F19F: var_7C = &H418F58
  loc_0047F1A6: var_84 = 8
  loc_0047F1EF: Set var_2C = var_2C
  loc_0047F1F6: .DispID_A
  loc_0047F21F: Unknown_VTable_Call[edx+54h]
  loc_0047F231: If var_C4 >= 0 Then GoTo loc_0047F256
  loc_0047F254: GoTo loc_0047F260
  loc_0047F256: var_1A4 = 0
  loc_0047F260: 
  loc_0047F263: var_C8 = var_2C
  loc_0047F269: var_7C = "Fl_HabilitarPreVenda"
  loc_0047F270: var_84 = 8
  loc_0047F2B3: Unknown_VTable_Call[eax+28h]
  loc_0047F2C5: If var_BC >= 0 Then GoTo loc_0047F2EA
  loc_0047F2E2: var_1A8 = var_BC
  loc_0047F2E8: GoTo loc_0047F2F4
  loc_0047F2EA: var_1A8 = 0
  loc_0047F2F4: 
  loc_0047F2FD: var_30 = 0
  loc_0047F30A: var_3C = var_11C
  loc_0047F30D: var_44 = 9
  loc_0047F354: Me.MousePointer
  loc_0047F390: Unknown_VTable_Call[edx+54h]
  loc_0047F3A2: If var_C4 >= 0 Then GoTo loc_0047F3C7
  loc_0047F3C5: GoTo loc_0047F3D1
  loc_0047F3C7: var_1AC = 0
  loc_0047F3D1: 
  loc_0047F3D4: var_C8 = var_2C
  loc_0047F3DA: var_7C = "Dt_ProxTurno"
  loc_0047F3E1: var_84 = 8
  loc_0047F424: Unknown_VTable_Call[eax+28h]
  loc_0047F436: If var_BC >= 0 Then GoTo loc_0047F45B
  loc_0047F453: var_1B0 = var_BC
  loc_0047F459: GoTo loc_0047F465
  loc_0047F45B: var_1B0 = 0
  loc_0047F465: 
  loc_0047F46E: var_30 = 0
  loc_0047F47B: var_3C = var_120
  loc_0047F47E: var_44 = 9
  loc_0047F492: var_D0 = Not (IsNull(9))
  loc_0047F4B4: If word ptr var_D0 = 0 Then GoTo loc_0047F7A1
  loc_0047F4D4: Unknown_VTable_Call[ecx+54h]
  loc_0047F4E6: If var_C4 >= 0 Then GoTo loc_0047F50B
  loc_0047F503: var_1B4 = var_DC
  loc_0047F509: GoTo loc_0047F515
  loc_0047F50B: var_1B4 = 0
  loc_0047F515: 
  loc_0047F518: var_C8 = var_2C
  loc_0047F51E: var_7C = "Dt_ProxTurno"
  loc_0047F525: var_84 = 8
  loc_0047F568: Unknown_VTable_Call[edx+28h]
  loc_0047F57A: If var_BC >= 0 Then GoTo loc_0047F59F
  loc_0047F59D: GoTo loc_0047F5A9
  loc_0047F59F: var_1B8 = 0
  loc_0047F5A9: 
  loc_0047F5B2: var_30 = 0
  loc_0047F5BF: var_3C = var_124
  loc_0047F5C2: var_44 = 9
  loc_0047F5F7: Unknown_VTable_Call[eax+00000388h]
  loc_0047F609: Unknown_VTable_Call[eax+00000388h].MousePointer
  loc_0047F645: Unknown_VTable_Call[ecx+54h]
  loc_0047F657: If var_C4 >= 0 Then GoTo loc_0047F67C
  loc_0047F674: var_1BC = var_DC
  loc_0047F67A: GoTo loc_0047F686
  loc_0047F67C: var_1BC = 0
  loc_0047F686: 
  loc_0047F689: var_C8 = var_2C
  loc_0047F68F: var_7C = "Dt_ProxTurno"
  loc_0047F696: var_84 = 8
  loc_0047F6D9: Unknown_VTable_Call[edx+28h]
  loc_0047F6EB: If var_BC >= 0 Then GoTo loc_0047F710
  loc_0047F70E: GoTo loc_0047F71A
  loc_0047F710: var_1C0 = 0
  loc_0047F71A: 
  loc_0047F723: var_30 = 0
  loc_0047F730: var_3C = var_128
  loc_0047F733: var_44 = 9
  loc_0047F768: Unknown_VTable_Call[eax+00000384h]
  loc_0047F77A: Unknown_VTable_Call[eax+00000384h].MousePointer
  loc_0047F79C: GoTo loc_0047F867
  loc_0047F7A1: var_4 = &H4A
  loc_0047F7A8: var_84 = 1
  loc_0047F7E3: Unknown_VTable_Call[eax+00000388h]
  loc_0047F7F5: Unknown_VTable_Call[eax+00000388h].MousePointer
  loc_0047F804: var_4 = &H4C
  loc_0047F80B: var_84 = 1
  loc_0047F846: Unknown_VTable_Call[ecx+00000384h]
  loc_0047F858: Unknown_VTable_Call[ecx+00000384h].MousePointer
  loc_0047F867: var_4 = &H50
  loc_0047F877: Set var_DC = 0
  loc_0047F87D: var_4 = &H52
  loc_0047F89D: frmConfigGeralRodada.Proc_2_10_47FC00(Me, var_B8, 00419D9Ch, 00000028h)
  loc_0047F8A3: var_4 = &H54
  loc_0047F8C5: Set var_2C = Me
  loc_0047F8D0: SSCheck.DispID_A
  loc_0047F8DA: Var_Ret_3 = 9
  loc_0047F8E0: var_C4 = Var_Ret_3
  loc_0047F902: If word ptr var_C4 = 0 Then GoTo loc_0047F93F
  loc_0047F904: var_4 = &H55
  loc_0047F926: Set var_2C = Me
  loc_0047F92D: Dim  As Variant:  = .SetFocus
  loc_0047F93F: GoTo loc_0047F97C
  loc_0047F941: var_4 = &H5C
  loc_0047F963: Set var_2C = Me
  loc_0047F96A: Dim  As Variant:  = .SetFocus
  loc_0047F97C: GoTo loc_0047FB7E
  loc_0047F981: var_4 = &H61
  loc_0047F990: var_28 = "Form_Activate"
  loc_0047F99E: var_24 = "frmConfigGeralRodada"
  loc_0047F9AC: Proc_004D89D0(var_24, var_28, ecx)
  loc_0047F9B1: var_E0 = Proc_004D89D0(var_24, var_28, ecx)
  loc_0047F9D0: var_1C4 = Proc_004D89D0(var_24, var_28, ecx)
  loc_0047F9DD: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0047FA03
  loc_0047F9E6: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0047FB5E
  loc_0047F9F3: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0047FB6F
  loc_0047FA0A: call Err(80011000h, 00000000h, 80011000h, 00000000h)
  loc_0047FA15: Set 0 = Err(80011000h, 00000000h, 80011000h, 00000000h)
  loc_0047FA1B: var_CC = Err(80011000h, 00000000h, 80011000h, 00000000h)
  loc_0047FA21: var_6C = 80020004h
  loc_0047FA28: var_74 = 10
  loc_0047FA2F: var_5C = 80020004h
  loc_0047FA36: var_64 = 10
  loc_0047FA3D: var_4C = 80020004h
  loc_0047FA44: var_54 = 10
  loc_0047FA4B: var_3C = 80020004h
  loc_0047FA52: var_44 = 10
  loc_0047FA59: call Err
  loc_0047FA6A: var_C4 = Err
  loc_0047FA86: Unknown_VTable_Call[edx+1Ch]
  loc_0047FA98: If var_BC >= 0 Then GoTo loc_0047FABD
  loc_0047FABB: GoTo loc_0047FAC7
  loc_0047FABD: var_1C8 = 0
  loc_0047FAC7: 
  loc_0047FAED: Unknown_VTable_Call[eax+44h]
  loc_0047FAFF: If var_D0 >= 0 Then GoTo loc_0047FB24
  loc_0047FB1C: var_1CC = var_D0
  loc_0047FB22: GoTo loc_0047FB2E
  loc_0047FB24: var_1CC = 0
  loc_0047FB2E: 
  loc_0047FB5C: GoTo loc_0047FB7E
  loc_0047FB5E: var_4 = &H65
  loc_0047FB67: Resume
  loc_0047FB6D: GoTo loc_0047FB7E
  loc_0047FB6F: var_4 = &H67
  loc_0047FB78: Resume
  loc_0047FB7E: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_BC, 004188D4h, 00000044h, var_BC, var_BC, 004188D4h)
  loc_0047FB89: GoTo loc_0047FBD1
  loc_0047FBD0: Exit Sub
  loc_0047FBD1: 
End Sub

Private Sub txtVl_Linha_UnknownEvent_11 '481000
  Dim var_B8 As Me
  Dim var_30 As Me
  loc_00481029: var_14 = &H402028
  loc_00481042: var_C = 0
  loc_00481055: var_4 = 1
  loc_0048105C: var_4 = 2
  loc_00481065: On Error Resume Next
  loc_0048106B: var_4 = 4
  loc_0048107F: Call frmConfigGeralRodada.)
  loc_00481092: If var_B8 >= 0 Then GoTo loc_004810B7
  loc_004810B5: GoTo loc_004810C1
  loc_004810B7: var_E0 = 0
  loc_004810C1: GoTo loc_004812C3
  loc_004810C6: var_4 = 7
  loc_004810D5: var_28 = "txtVl_Linha_KeyPress"
  loc_004810E3: var_24 = "frmConfigGeralRodada"
  loc_004810F1: Proc_004D89D0(var_24, var_28, ecx)
  loc_004810F6: var_C8 = Proc_004D89D0(var_24, var_28, ecx)
  loc_00481115: var_E4 = Proc_004D89D0(var_24, var_28, ecx)
  loc_00481122: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_00481148
  loc_0048112B: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_004812A3
  loc_00481138: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_004812B4
  loc_0048114F: call Err("âym5µ‰@N¦A8Y|lÝÙ", 00000714h, arg_C, 00000001h)
  loc_0048115A: Set var_30 = Err("âym5µ‰@N¦A8Y|lÝÙ", 00000714h, arg_C, 00000001h)
  loc_00481160: var_C0 = var_30
  loc_00481166: var_68 = 80020004h
  loc_0048116D: var_70 = 10
  loc_00481174: var_58 = 80020004h
  loc_0048117B: var_60 = 10
  loc_00481182: var_48 = 80020004h
  loc_00481189: var_50 = 10
  loc_00481190: var_38 = 80020004h
  loc_00481197: var_40 = 10
  loc_0048119E: call Err
  loc_004811AF: var_B8 = Err
  loc_004811CB: Me.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_004811D0: var_BC = var_B8
  loc_004811DD: If var_B8 >= 0 Then GoTo loc_00481202
  loc_004811FA: var_E8 = var_B8
  loc_00481200: GoTo loc_0048120C
  loc_00481202: var_E8 = 0
  loc_0048120C: 
  loc_00481232: Me = var_B4
  loc_00481237: var_C4 = var_30
  loc_00481244: If var_30 >= 0 Then GoTo loc_00481269
  loc_00481261: var_EC = var_30
  loc_00481267: GoTo loc_00481273
  loc_00481269: var_EC = 0
  loc_00481273: 
  loc_004812A1: GoTo loc_004812C3
  loc_004812A3: var_4 = 11
  loc_004812AC: Resume
  loc_004812B2: GoTo loc_004812C3
  loc_004812B4: var_4 = 13
  loc_004812BD: Resume
  loc_004812C3: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_004812CE: GoTo loc_00481312
  loc_00481311: Exit Sub
  loc_00481312: Exit Sub
End Sub

Private Sub txtVl_Serie_UnknownEvent_11 '481340
  Dim var_B8 As Me
  Dim var_30 As Me
  loc_00481369: var_14 = &H4020C8
  loc_00481382: var_C = 0
  loc_00481395: var_4 = 1
  loc_0048139C: var_4 = 2
  loc_004813A5: On Error Resume Next
  loc_004813AB: var_4 = 4
  loc_004813BF: Call frmConfigGeralRodada.)
  loc_004813D2: If var_B8 >= 0 Then GoTo loc_004813F7
  loc_004813F5: GoTo loc_00481401
  loc_004813F7: var_E0 = 0
  loc_00481401: GoTo loc_00481603
  loc_00481406: var_4 = 7
  loc_00481415: var_28 = "txtVl_Serie_KeyPress"
  loc_00481423: var_24 = "frmConfigGeralRodada"
  loc_00481431: Proc_004D89D0(var_24, var_28, ecx)
  loc_00481436: var_C8 = Proc_004D89D0(var_24, var_28, ecx)
  loc_00481455: var_E4 = Proc_004D89D0(var_24, var_28, ecx)
  loc_00481462: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_00481488
  loc_0048146B: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_004815E3
  loc_00481478: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_004815F4
  loc_0048148F: call Err("âym5µ‰@N¦A8Y|lÝÙ", 00000714h, arg_C, 00000001h)
  loc_0048149A: Set var_30 = Err("âym5µ‰@N¦A8Y|lÝÙ", 00000714h, arg_C, 00000001h)
  loc_004814A0: var_C0 = var_30
  loc_004814A6: var_68 = 80020004h
  loc_004814AD: var_70 = 10
  loc_004814B4: var_58 = 80020004h
  loc_004814BB: var_60 = 10
  loc_004814C2: var_48 = 80020004h
  loc_004814C9: var_50 = 10
  loc_004814D0: var_38 = 80020004h
  loc_004814D7: var_40 = 10
  loc_004814DE: call Err
  loc_004814EF: var_B8 = Err
  loc_0048150B: Me.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_00481510: var_BC = var_B8
  loc_0048151D: If var_B8 >= 0 Then GoTo loc_00481542
  loc_0048153A: var_E8 = var_B8
  loc_00481540: GoTo loc_0048154C
  loc_00481542: var_E8 = 0
  loc_0048154C: 
  loc_00481572: Me = var_B4
  loc_00481577: var_C4 = var_30
  loc_00481584: If var_30 >= 0 Then GoTo loc_004815A9
  loc_004815A1: var_EC = var_30
  loc_004815A7: GoTo loc_004815B3
  loc_004815A9: var_EC = 0
  loc_004815B3: 
  loc_004815E1: GoTo loc_00481603
  loc_004815E3: var_4 = 11
  loc_004815EC: Resume
  loc_004815F2: GoTo loc_00481603
  loc_004815F4: var_4 = 13
  loc_004815FD: Resume
  loc_00481603: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_0048160E: GoTo loc_00481652
  loc_00481651: Exit Sub
  loc_00481652: Exit Sub
End Sub

Private Sub cboTipoRodada_UnknownEvent_10 '47B960
  loc_0047B989: var_14 = &H4016C8
  loc_0047B9A2: var_C = 0
  loc_0047B9B5: var_4 = 1
  loc_0047B9BC: var_4 = 2
  loc_0047B9C5: On Error Resume Next
  loc_0047B9CB: var_4 = 4
  loc_0047B9D2: var_78 = FFFFFFFFh
  loc_0047B9D9: var_80 = 11
  loc_0047BA19: Set var_2C = var_2C
  loc_0047BA20: SSCommand.DispID_A
  loc_0047BA2F: GoTo loc_0047BC31
  loc_0047BA34: var_4 = 7
  loc_0047BA43: var_28 = "cboTipoRodada_KeyPress"
  loc_0047BA51: var_24 = "frmConfigGeralRodada"
  loc_0047BA5F: Proc_004D89D0(var_28, edx, var_24)
  loc_0047BA64: var_C8 = Proc_004D89D0(var_28, edx, var_24)
  loc_0047BA83: var_E0 = Proc_004D89D0(var_28, edx, var_24)
  loc_0047BA90: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_0047BAB6
  loc_0047BA99: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_0047BC11
  loc_0047BAA6: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_0047BC22
  loc_0047BABD: call Err(00000001h, edi, esi, ebx)
  loc_0047BAC8: Set var_30 = Err(00000001h, edi, esi, ebx)
  loc_0047BACE: var_C0 = var_30
  loc_0047BAD4: var_68 = 80020004h
  loc_0047BADB: var_70 = 10
  loc_0047BAE2: var_58 = 80020004h
  loc_0047BAE9: var_60 = 10
  loc_0047BAF0: var_48 = 80020004h
  loc_0047BAF7: var_50 = 10
  loc_0047BAFE: var_38 = 80020004h
  loc_0047BB05: var_40 = 10
  loc_0047BB0C: call Err
  loc_0047BB1D: var_B8 = Err
  loc_0047BB39: Unknown_VTable_Call[eax+1Ch]
  loc_0047BB4B: If var_BC >= 0 Then GoTo loc_0047BB70
  loc_0047BB68: var_E4 = var_BC
  loc_0047BB6E: GoTo loc_0047BB7A
  loc_0047BB70: var_E4 = 0
  loc_0047BB7A: 
  loc_0047BBA0: Unknown_VTable_Call[ecx+44h]
  loc_0047BBB2: If var_C4 >= 0 Then GoTo loc_0047BBD7
  loc_0047BBCF: var_E8 = var_30
  loc_0047BBD5: GoTo loc_0047BBE1
  loc_0047BBD7: var_E8 = 0
  loc_0047BBE1: 
  loc_0047BC0F: GoTo loc_0047BC31
  loc_0047BC11: var_4 = 11
  loc_0047BC1A: Resume
  loc_0047BC20: GoTo loc_0047BC31
  loc_0047BC22: var_4 = 13
  loc_0047BC2B: Resume
  loc_0047BC31: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, var_30, var_30, 004188D4h)
  loc_0047BC3C: GoTo loc_0047BC80
  loc_0047BC7F: Exit Sub
  loc_0047BC80: Exit Sub
End Sub

Private Sub cmdAtualizar_UnknownEvent_9 '47BCB0
  Dim var_34 As SSCommand
  Dim var_38 As Me
  Dim var_3C As Me
  Dim  As DataObject
  loc_0047BCD9: var_14 = &H401768
  loc_0047BCF2: var_C = 0
  loc_0047BD05: var_4 = 1
  loc_0047BD0C: var_4 = 2
  loc_0047BD15: On Error Resume Next
  loc_0047BD1B: var_4 = 4
  loc_0047BD22: var_104 = 0
  loc_0047BD2C: var_10C = 11
  loc_0047BD85: var_34.AutoSize
  loc_0047BD94: var_4 = 6
  loc_0047BD9B: var_104 = 0
  loc_0047BDA5: var_10C = 11
  loc_0047BDFE: Me.AutoSize
  loc_0047BE0D: var_4 = 8
  loc_0047BE2D: frmConfigGeralRodada.Proc_2_10_47FC00(Me, var_140, 00000001h)
  loc_0047BE52: Set var_34 = var_34
  loc_0047BE5D: SSCommand.DispID_A
  loc_0047BEC0: ecx = "Update Rodada_Config  Set Vl_Cartela =" & Replace(CStr(var_4C), 4297672, 4297680, 1, -1, 0) & 4297688
  loc_0047BF0E: Set var_34 = Me
  loc_0047BF19: SSCommand.DispID_A
  loc_0047BF95: ecx = 5095572 & "Vl_Serie =" & Replace(CStr(var_4C), 4297672, 4297680, 1, -1, 0) & 4297688
  loc_0047BFE7: Set var_34 = Me
  loc_0047BFF2: SSCommand.DispID_A
  loc_0047C06E: ecx = 5095572 & "Vl_Linha =" & Replace(CStr(var_4C), 4297672, 4297680, 1, -1, 0) & 4297688
  loc_0047C0C0: Set var_34 = Me
  loc_0047C0CB: SSCommand.DispID_A
  loc_0047C147: ecx = 5095572 & "Vl_Bingo =" & Replace(CStr(var_4C), 4297672, 4297680, 1, -1, 0) & 4297688
  loc_0047C199: Set var_34 = Me
  loc_0047C1A4: SSCommand.DispID_A
  loc_0047C220: ecx = 5095572 & "Vl_Acumulado =" & Replace(CStr(var_4C), 4297672, 4297680, 1, -1, 0) & 4297688
  loc_0047C272: Set var_34 = Me
  loc_0047C27D: SSCommand.DispID_A
  loc_0047C2F9: ecx = 5095572 & "Vl_SuperBingo =" & Replace(CStr(var_4C), 4297672, 4297680, 1, -1, 0) & 4297688
  loc_0047C349: var_24 = 4DC094h & "Qt_BolaMaxima ="
  loc_0047C368: Set var_34 = Me
  loc_0047C373: SSCommand.DispID_A
  loc_0047C37D: var_34 = var_4C
  loc_0047C3B3: ecx = var_34 & var_34 & 4297688
  loc_0047C3FD: var_6C = 8
  loc_0047C404: var_104 = 0
  loc_0047C40E: var_10C = 2
  loc_0047C418: var_124 = &H4193D8
  loc_0047C422: var_12C = 8
  loc_0047C48C: Set var_34 = var_34
  loc_0047C497: SSCommand.DispID_A
  loc_0047C4B7: QueryInterface
  loc_0047C4CC: Set var_3C = var_4C
  loc_0047C4D7: QueryInterface
  loc_0047C4E8: var_8C = 1001 & &H4193D8
  loc_0047C4FD: var_9C = var_8C & &H4193D8
  loc_0047C511: ecx = var_8C
  loc_0047C557: var_4 = &H1A
  loc_0047C573: var_4C = 8
  loc_0047C57A: var_104 = &H4193D8
  loc_0047C584: var_10C = 8
  loc_0047C5AA: Set var_34 = Me
  loc_0047C5B5: SSCommand.DispID_A
  loc_0047C5C3: 8 = 0 & &H4193D8
  loc_0047C5D5: var_7C = 8 & &H4193D8
  loc_0047C5DC: ecx = var_7C
  loc_0047C5E9: ecx = var_7C
  loc_0047C613: var_4 = &H1C
  loc_0047C632: Set var_34 = Me
  loc_0047C63D: SSCommand.DispID_A
  loc_0047C65D: var_AC = 8
  loc_0047C667: var_84 = 0
  loc_0047C671: var_8C = 2
  loc_0047C67B: var_74 = FFFFFFFFh
  loc_0047C682: var_7C = 2
  loc_0047C689: var_104 = 1
  loc_0047C693: var_10C = &H8003
  loc_0047C6AC: Var_Ret_1 = (8 = 11)
  loc_0047C6B7: ecx = Var_Ret_1
  loc_0047C6D3: var_9C = IIf(8, 2, 2)
  loc_0047C6D9: var_134 = &H4193D8
  loc_0047C6E3: var_13C = 8
  loc_0047C72B: ecx = 8
  loc_0047C774: var_4 = &H1E
  loc_0047C78F: var_4C = 8
  loc_0047C796: var_104 = &H4193D8
  loc_0047C7A0: var_10C = 8
  loc_0047C7C6: Set var_34 = var_34
  loc_0047C7D1: SSCommand.DispID_A
  loc_0047C7DF: 8 = 46 & &H4193D8
  loc_0047C7F1: 2 = var_5C & &H4193D8
  loc_0047C7F8: ecx = 11
  loc_0047C805: ecx = 2
  loc_0047C82F: var_4 = &H20
  loc_0047C84D: var_24 = 5095572 & "Fl_HabilitarPreVenda ="
  loc_0047C877: SSCheck.MousePointer
  loc_0047C881: Var_Ret_2 = CLng(Me)
  loc_0047C888: call __vbaStrI4(Var_Ret_2, 0000002Fh, 00000000h, var_24, 2, 2, 00000000h)
  loc_0047C8BE: ecx = %StkVar2 & __vbaStrI4(Var_Ret_2, 0000002Fh, 00000000h, var_24, 2, 2, 00000000h) & 4297688
  loc_0047C8ED: var_4 = &H22
  loc_0047C901: Unknown_VTable_Call[eax+00000388h]
  loc_0047C90C: Set var_34 = Unknown_VTable_Call[eax+00000388h]
  loc_0047C917: SSCheck.MousePointer
  loc_0047C927: var_14C = IsNull(8)
  loc_0047C949: If IsNull(8) = 0 Then GoTo loc_0047C976
  loc_0047C94B: var_4 = &H24
  loc_0047C96B: ecx = 5095572 & "Dt_ProxTurno = Null"
  loc_0047C971: GoTo loc_0047CB8D
  loc_0047C976: var_4 = &H28
  loc_0047C98A: Unknown_VTable_Call[ecx+00000388h]
  loc_0047C9A0: SSCheck.MousePointer
  loc_0047C9B6: Unknown_VTable_Call[eax+00000384h]
  loc_0047C9C1: Set var_38 = Unknown_VTable_Call[eax+00000384h]
  loc_0047C9CF: SSCheck.MousePointer
  loc_0047C9F0: var_DC = 8
  loc_0047C9FA: var_104 = "dd/mm/yyyy"
  loc_0047CA04: var_10C = 8
  loc_0047CA17: var_5C = 11
  loc_0047CA2D: 8 = Format(8, var_5C)
  loc_0047CA33: var_114 = &H41961C
  loc_0047CA3D: var_11C = 8
  loc_0047CA47: var_124 = "hh:mm:ss"
  loc_0047CA51: var_12C = 8
  loc_0047CA67: var_9C = 8
  loc_0047CA86: 8 = Format(2, var_9C)
  loc_0047CA9B: 2 = 8 & "hh:mm:ss"
  loc_0047CAB0: var_BC = 8 & "hh:mm:ss"
  loc_0047CAB7: call __vbaDateVar(var_BC, 00000001h, 00000001h, 00000001h, 00000001h, 00000000h, 00000000h, 00000000h, 00000000h)
  loc_0047CACA: Proc_004833F0(__vbaDateVar(var_BC, 00000001h, 00000001h, 00000001h, 00000001h, 00000000h, 00000000h, 00000000h, 00000000h), 8, 8 & &H4193D8 & &H4193D8)
  loc_0047CACF: var_134 = &H41963C
  loc_0047CAD9: var_13C = 8
  loc_0047CB0D: var_FC = 8 & &H41963C & &H41963C
  loc_0047CB21: ecx = 8
  loc_0047CB8D: var_4 = &H2C
  loc_0047CBAD: var_174 = &H4DC0A8
  loc_0047CBB7: GoTo loc_0047CBC3
  loc_0047CBB9: var_174 = &H4DC0A8
  loc_0047CBC3: 
  loc_0047CBCB: var_14C = &H4DC0A8
  loc_0047CBD1: var_44 = 80020004h
  loc_0047CBD8: var_4C = 10
  loc_0047CBE2: call __vbaFreeVarg(0000000Ch, 8, var_5C, 8, 2, var_9C, 2, 2, 2)
  loc_0047CC08: Unknown_VTable_Call[eax+40h]
  loc_0047CC1A: If var_150 >= 0 Then GoTo loc_0047CC3F
  loc_0047CC37: var_178 = var_150
  loc_0047CC3D: GoTo loc_0047CC49
  loc_0047CC3F: var_178 = 0
  loc_0047CC49: 
  loc_0047CC5B: var_4 = &H2E
  loc_0047CC62: call Beep(IsNull(8), 00418F44h, 00000040h, IsNull(8), 004DC094h, 8, FFFFFFFFh, Unknown_VTable_Call[ecx+00000388h])
  loc_0047CC68: var_4 = &H30
  loc_0047CC6F: call Beep
  loc_0047CC75: var_4 = &H32
  loc_0047CC7C: var_74 = 80020004h
  loc_0047CC83: var_7C = 10
  loc_0047CC8A: var_64 = 80020004h
  loc_0047CC91: var_6C = 10
  loc_0047CC98: var_114 = "CONFIGURAÇÃO DA RODADA"
  loc_0047CCA2: var_11C = 8
  loc_0047CCBB: var_104 = "Configuração atualizada !"
  loc_0047CCC5: var_10C = 8
  loc_0047CCD8: ecx = 11
  loc_0047CCF0: MsgBox 8, 64, 8, 8, 2
  loc_0047CD11: var_4 = &H34
  loc_0047CD31: var_17C = &H4DC0FC
  loc_0047CD3B: GoTo loc_0047CD47
  loc_0047CD3D: var_17C = &H4DC0FC
  loc_0047CD47: 
  loc_0047CD4F: var_14C = &H4DC0FC
  loc_0047CD6B: Call frmConfigGeralRodada.)
  loc_0047CD80: If var_150 >= 0 Then GoTo loc_0047CDA8
  loc_0047CDA0: var_180 = IsNull(8)
  loc_0047CDA6: GoTo loc_0047CDB2
  loc_0047CDA8: var_180 = 0
  loc_0047CDCB: var_184 = &H4DC0FC
  loc_0047CDD5: GoTo loc_0047CDE1
  loc_0047CDD7: var_184 = &H4DC0FC
  loc_0047CDE1: 
  loc_0047CDE9: var_154 = &H4DC0FC
  loc_0047CE05: frmConfigGeralRodada.Proc_2_10_47FC00(&H4DC0FC, var_144, 0041970Ch)
  loc_0047CE0D: var_158 = frmConfigGeralRodada.Proc_2_10_47FC00(&H4DC0FC, var_144, 0041970Ch)
  loc_0047CE1A: If frmConfigGeralRodada.Proc_2_10_47FC00(&H4DC0FC, var_144, 0041970Ch) >= 0 Then GoTo loc_0047CE42
  loc_0047CE3A: var_188 = frmConfigGeralRodada.Proc_2_10_47FC00(&H4DC0FC, var_144, 0041970Ch)
  loc_0047CE40: GoTo loc_0047CE4C
  loc_0047CE42: var_188 = 0
  loc_0047CE4C: 
  loc_0047CE57: ecx = word ptr var_140 + 1
  loc_0047CE65: ecx = word ptr var_140 + 1 Or word ptr var_144
  loc_0047CE69: If word ptr var_140 + 1 Or word ptr var_144 <> 0 Then GoTo loc_0047CFC8
  loc_0047CE6F: var_4 = &H36
  loc_0047CE76: var_74 = 80020004h
  loc_0047CE7D: var_7C = 10
  loc_0047CE84: var_64 = 80020004h
  loc_0047CE8B: var_6C = 10
  loc_0047CE92: var_114 = "Alterar Configuração da Rodada"
  loc_0047CE9C: var_11C = 8
  loc_0047CEB5: var_104 = "Alterar Configuração para a Rodada que está em Venda"
  loc_0047CEBF: var_10C = 8
  loc_0047CED2: ecx = 11
  loc_0047CEED: MsgBox 8, 292, 8, 8, 2
  loc_0047CEF8: setz cl
  loc_0047CF28: If IsNull(8) = 0 Then GoTo loc_0047CFC8
  loc_0047CF4E: var_18C = &H4DC0FC
  loc_0047CF58: GoTo loc_0047CF64
  loc_0047CF5A: var_18C = &H4DC0FC
  loc_0047CF64: 
  loc_0047CF6C: var_14C = &H4DC0FC
  loc_0047CF81: Call frmConfigGeralRodada.)
  loc_0047CF96: If var_150 >= 0 Then GoTo loc_0047CFBE
  loc_0047CFB6: var_190 = IsNull(8)
  loc_0047CFBC: GoTo loc_0047CFC8
  loc_0047CFBE: var_190 = 0
  loc_0047CFC8: var_4 = &H3E
  loc_0047CFE8: frmConfigGeralRodada.Proc_2_10_47FC00(Me, var_140, IsNull(8), 0041970Ch, 00000714h)
  loc_0047CFEE: var_4 = &H40
  loc_0047CFF5: var_104 = FFFFFFFFh
  loc_0047CFFF: var_10C = 11
  loc_0047D058: Me.AutoSize
  loc_0047D067: var_4 = &H42
  loc_0047D06E: var_104 = FFFFFFFFh
  loc_0047D078: var_10C = 11
  loc_0047D0D1: Me.AutoSize
  loc_0047D0E0: var_4 = &H44
  loc_0047D102: Set var_34 = var_34
  loc_0047D109: Dim  As Variant:  = .SetFocus
  loc_0047D11B: GoTo loc_0047D31D
  loc_0047D120: var_4 = &H47
  loc_0047D12F: var_28 = "cmdAtualizar_Click"
  loc_0047D13D: var_24 = "frmConfigGeralRodada"
  loc_0047D14B: Proc_004D89D0(var_28, edx, var_24)
  loc_0047D150: var_15C = Proc_004D89D0(var_28, edx, var_24)
  loc_0047D16F: var_194 = Proc_004D89D0(var_28, edx, var_24)
  loc_0047D17C: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_0047D1A2
  loc_0047D185: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_0047D2FD
  loc_0047D192: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_0047D30E
  loc_0047D1A9: call Err(80011000h, 00000000h, 2, &H4DC0FC)
  loc_0047D1BA: var_154 = Err(80011000h, 00000000h, 2, &H4DC0FC)
  loc_0047D1C0: var_74 = 80020004h
  loc_0047D1C7: var_7C = 10
  loc_0047D1CE: var_64 = 80020004h
  loc_0047D1D5: var_6C = 10
  loc_0047D1DC: var_54 = 80020004h
  loc_0047D1E3: var_5C = 10
  loc_0047D1EA: var_44 = 80020004h
  loc_0047D1F1: var_4C = 10
  loc_0047D1F8: call Err
  loc_0047D209: var_14C = Err
  loc_0047D225: Unknown_VTable_Call[eax+1Ch]
  loc_0047D237: If var_150 >= 0 Then GoTo loc_0047D25C
  loc_0047D254: var_198 = var_150
  loc_0047D25A: GoTo loc_0047D266
  loc_0047D25C: var_198 = 0
  loc_0047D266: 
  loc_0047D28C: Unknown_VTable_Call[ecx+44h]
  loc_0047D29E: If frmConfigGeralRodada.Proc_2_10_47FC00(&H4DC0FC, var_144, 0041970Ch) >= 0 Then GoTo loc_0047D2C3
  loc_0047D2C1: GoTo loc_0047D2CD
  loc_0047D2C3: var_19C = 0
  loc_0047D2CD: 
  loc_0047D2FB: GoTo loc_0047D31D
  loc_0047D2FD: var_4 = &H4B
  loc_0047D306: Resume
  loc_0047D30C: GoTo loc_0047D31D
  loc_0047D30E: var_4 = &H4D
  loc_0047D317: Resume
  loc_0047D31D: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 2, &H4DC0FC, 004188D4h, 00000044h, &H4DC0FC, &H4DC0FC, 004188D4h)
  loc_0047D329: GoTo loc_0047D3B4
  loc_0047D3B3: Exit Sub
  loc_0047D3B4: Exit Sub
End Sub

Private Sub cmdFechar_UnknownEvent_9 '47D3E0
  Dim var_30 As Me
  loc_0047D409: var_14 = &H401988
  loc_0047D422: var_C = 0
  loc_0047D435: var_4 = 1
  loc_0047D43C: var_4 = 2
  loc_0047D445: On Error Resume Next
  loc_0047D46B: var_E0 = &H4DCB20
  loc_0047D475: GoTo loc_0047D481
  loc_0047D477: var_E0 = &H4DCB20
  loc_0047D481: 
  loc_0047D489: var_B8 = &H4DCB20
  loc_0047D4AD: Global.Unload Me
  loc_0047D4BF: If var_BC >= 0 Then GoTo loc_0047D4E4
  loc_0047D4E2: GoTo loc_0047D4EE
  loc_0047D4E4: var_E4 = 0
  loc_0047D4EE: 
  loc_0047D4F7: GoTo loc_0047D6F9
  loc_0047D4FC: var_4 = 7
  loc_0047D50B: var_28 = "cmdFechar_Click"
  loc_0047D519: var_24 = "frmConfigGeralRodada"
  loc_0047D527: Proc_004D89D0(var_24, var_28, ecx)
  loc_0047D52C: var_C8 = Proc_004D89D0(var_24, var_28, ecx)
  loc_0047D54B: var_E8 = Proc_004D89D0(var_24, var_28, ecx)
  loc_0047D558: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0047D57E
  loc_0047D561: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0047D6D9
  loc_0047D56E: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0047D6EA
  loc_0047D585: call Err(00419C7Ch, 00000010h, 00000001h, edi)
  loc_0047D590: Set var_30 = Err(00419C7Ch, 00000010h, 00000001h, edi)
  loc_0047D596: var_C0 = var_30
  loc_0047D59C: var_68 = 80020004h
  loc_0047D5A3: var_70 = 10
  loc_0047D5AA: var_58 = 80020004h
  loc_0047D5B1: var_60 = 10
  loc_0047D5B8: var_48 = 80020004h
  loc_0047D5BF: var_50 = 10
  loc_0047D5C6: var_38 = 80020004h
  loc_0047D5CD: var_40 = 10
  loc_0047D5D4: call Err
  loc_0047D5E5: var_B8 = Err
  loc_0047D601: Me.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_0047D613: If var_BC >= 0 Then GoTo loc_0047D638
  loc_0047D636: GoTo loc_0047D642
  loc_0047D638: var_EC = 0
  loc_0047D642: 
  loc_0047D668: Me = var_B4
  loc_0047D66D: var_C4 = var_30
  loc_0047D67A: If var_30 >= 0 Then GoTo loc_0047D69F
  loc_0047D697: var_F0 = var_30
  loc_0047D69D: GoTo loc_0047D6A9
  loc_0047D69F: var_F0 = 0
  loc_0047D6A9: 
  loc_0047D6D7: GoTo loc_0047D6F9
  loc_0047D6D9: var_4 = 11
  loc_0047D6E2: Resume
  loc_0047D6E8: GoTo loc_0047D6F9
  loc_0047D6EA: var_4 = 13
  loc_0047D6F3: Resume
  loc_0047D6F9: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_0047D704: GoTo loc_0047D748
  loc_0047D747: Exit Sub
  loc_0047D748: Exit Sub
End Sub

Private Sub txtVl_Cartela_UnknownEvent_11 '480CE0
  Dim var_2C As Me
  Dim var_30 As Me
  loc_00480D09: var_14 = &H401F70
  loc_00480D22: var_C = 0
  loc_00480D35: var_4 = 1
  loc_00480D3C: var_4 = 2
  loc_00480D45: On Error Resume Next
  loc_00480D4B: var_4 = 4
  loc_00480D63: If arg_C <> 0 Then GoTo loc_00480D7D
  loc_00480D65: var_4 = 6
  loc_00480D7D: GoTo loc_00480F7F
  loc_00480D82: var_4 = 11
  loc_00480D91: var_28 = "txtVl_Cartela_KeyPress"
  loc_00480D9F: var_24 = "frmConfigGeralRodada"
  loc_00480DAD: Proc_004D89D0(var_24, var_28, ecx)
  loc_00480DB2: var_C8 = Proc_004D89D0(var_24, var_28, ecx)
  loc_00480DD1: var_E0 = Proc_004D89D0(var_24, var_28, ecx)
  loc_00480DDE: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_00480E04
  loc_00480DE7: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_00480F5F
  loc_00480DF4: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_00480F70
  loc_00480E0B: call Err(00000001h, edi, esi, ebx)
  loc_00480E16: Set var_30 = Err(00000001h, edi, esi, ebx)
  loc_00480E1C: var_C0 = var_30
  loc_00480E22: var_68 = 80020004h
  loc_00480E29: var_70 = 10
  loc_00480E30: var_58 = 80020004h
  loc_00480E37: var_60 = 10
  loc_00480E3E: var_48 = 80020004h
  loc_00480E45: var_50 = 10
  loc_00480E4C: var_38 = 80020004h
  loc_00480E53: var_40 = 10
  loc_00480E5A: call Err
  loc_00480E65: Set var_2C = Err
  loc_00480E6B: var_B8 = var_2C
  loc_00480E87: Me.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_00480E8C: var_BC = var_2C
  loc_00480E99: If var_2C >= 0 Then GoTo loc_00480EBE
  loc_00480EB6: var_E4 = var_2C
  loc_00480EBC: GoTo loc_00480EC8
  loc_00480EBE: var_E4 = 0
  loc_00480EC8: 
  loc_00480EEE: Me = var_B4
  loc_00480EF3: var_C4 = var_30
  loc_00480F00: If var_30 >= 0 Then GoTo loc_00480F25
  loc_00480F1D: var_E8 = var_30
  loc_00480F23: GoTo loc_00480F2F
  loc_00480F25: var_E8 = 0
  loc_00480F2F: 
  loc_00480F5D: GoTo loc_00480F7F
  loc_00480F5F: var_4 = 15
  loc_00480F68: Resume
  loc_00480F6E: GoTo loc_00480F7F
  loc_00480F70: var_4 = &H11
  loc_00480F79: Resume
  loc_00480F7F: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_00480F8A: GoTo loc_00480FCE
  loc_00480FCD: Exit Sub
  loc_00480FCE: Exit Sub
End Sub

Private Sub txtVl_Bingo_UnknownEvent_11 '4809A0
  Dim var_B8 As Me
  Dim var_30 As Me
  loc_004809C9: var_14 = &H401ED0
  loc_004809E2: var_C = 0
  loc_004809F5: var_4 = 1
  loc_004809FC: var_4 = 2
  loc_00480A05: On Error Resume Next
  loc_00480A0B: var_4 = 4
  loc_00480A1F: Call frmConfigGeralRodada.)
  loc_00480A32: If var_B8 >= 0 Then GoTo loc_00480A57
  loc_00480A55: GoTo loc_00480A61
  loc_00480A57: var_E0 = 0
  loc_00480A61: GoTo loc_00480C63
  loc_00480A66: var_4 = 7
  loc_00480A75: var_28 = "txtVl_Bingo_KeyPress"
  loc_00480A83: var_24 = "frmConfigGeralRodada"
  loc_00480A91: Proc_004D89D0(var_24, var_28, ecx)
  loc_00480A96: var_C8 = Proc_004D89D0(var_24, var_28, ecx)
  loc_00480AB5: var_E4 = Proc_004D89D0(var_24, var_28, ecx)
  loc_00480AC2: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_00480AE8
  loc_00480ACB: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_00480C43
  loc_00480AD8: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_00480C54
  loc_00480AEF: call Err("âym5µ‰@N¦A8Y|lÝÙ", 00000714h, arg_C, 00000001h)
  loc_00480AFA: Set var_30 = Err("âym5µ‰@N¦A8Y|lÝÙ", 00000714h, arg_C, 00000001h)
  loc_00480B00: var_C0 = var_30
  loc_00480B06: var_68 = 80020004h
  loc_00480B0D: var_70 = 10
  loc_00480B14: var_58 = 80020004h
  loc_00480B1B: var_60 = 10
  loc_00480B22: var_48 = 80020004h
  loc_00480B29: var_50 = 10
  loc_00480B30: var_38 = 80020004h
  loc_00480B37: var_40 = 10
  loc_00480B3E: call Err
  loc_00480B4F: var_B8 = Err
  loc_00480B6B: Me.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_00480B70: var_BC = var_B8
  loc_00480B7D: If var_B8 >= 0 Then GoTo loc_00480BA2
  loc_00480B9A: var_E8 = var_B8
  loc_00480BA0: GoTo loc_00480BAC
  loc_00480BA2: var_E8 = 0
  loc_00480BAC: 
  loc_00480BD2: Me = var_B4
  loc_00480BD7: var_C4 = var_30
  loc_00480BE4: If var_30 >= 0 Then GoTo loc_00480C09
  loc_00480C01: var_EC = var_30
  loc_00480C07: GoTo loc_00480C13
  loc_00480C09: var_EC = 0
  loc_00480C13: 
  loc_00480C41: GoTo loc_00480C63
  loc_00480C43: var_4 = 11
  loc_00480C4C: Resume
  loc_00480C52: GoTo loc_00480C63
  loc_00480C54: var_4 = 13
  loc_00480C5D: Resume
  loc_00480C63: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_00480C6E: GoTo loc_00480CB2
  loc_00480CB1: Exit Sub
  loc_00480CB2: Exit Sub
End Sub

Private Sub txtVl_Acumulado_UnknownEvent_11 '480660
  Dim var_B8 As Me
  Dim var_30 As Me
  loc_00480689: var_14 = &H401E30
  loc_004806A2: var_C = 0
  loc_004806B5: var_4 = 1
  loc_004806BC: var_4 = 2
  loc_004806C5: On Error Resume Next
  loc_004806CB: var_4 = 4
  loc_004806DF: Call frmConfigGeralRodada.)
  loc_004806F2: If var_B8 >= 0 Then GoTo loc_00480717
  loc_00480715: GoTo loc_00480721
  loc_00480717: var_E0 = 0
  loc_00480721: GoTo loc_00480923
  loc_00480726: var_4 = 7
  loc_00480735: var_28 = "txtVl_Acumulado_KeyPress"
  loc_00480743: var_24 = "frmConfigGeralRodada"
  loc_00480751: Proc_004D89D0(var_24, var_28, ecx)
  loc_00480756: var_C8 = Proc_004D89D0(var_24, var_28, ecx)
  loc_00480775: var_E4 = Proc_004D89D0(var_24, var_28, ecx)
  loc_00480782: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_004807A8
  loc_0048078B: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_00480903
  loc_00480798: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_00480914
  loc_004807AF: call Err("âym5µ‰@N¦A8Y|lÝÙ", 00000714h, arg_C, 00000001h)
  loc_004807BA: Set var_30 = Err("âym5µ‰@N¦A8Y|lÝÙ", 00000714h, arg_C, 00000001h)
  loc_004807C0: var_C0 = var_30
  loc_004807C6: var_68 = 80020004h
  loc_004807CD: var_70 = 10
  loc_004807D4: var_58 = 80020004h
  loc_004807DB: var_60 = 10
  loc_004807E2: var_48 = 80020004h
  loc_004807E9: var_50 = 10
  loc_004807F0: var_38 = 80020004h
  loc_004807F7: var_40 = 10
  loc_004807FE: call Err
  loc_0048080F: var_B8 = Err
  loc_0048082B: Me.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_00480830: var_BC = var_B8
  loc_0048083D: If var_B8 >= 0 Then GoTo loc_00480862
  loc_0048085A: var_E8 = var_B8
  loc_00480860: GoTo loc_0048086C
  loc_00480862: var_E8 = 0
  loc_0048086C: 
  loc_00480892: Me = var_B4
  loc_00480897: var_C4 = var_30
  loc_004808A4: If var_30 >= 0 Then GoTo loc_004808C9
  loc_004808C1: var_EC = var_30
  loc_004808C7: GoTo loc_004808D3
  loc_004808C9: var_EC = 0
  loc_004808D3: 
  loc_00480901: GoTo loc_00480923
  loc_00480903: var_4 = 11
  loc_0048090C: Resume
  loc_00480912: GoTo loc_00480923
  loc_00480914: var_4 = 13
  loc_0048091D: Resume
  loc_00480923: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_0048092E: GoTo loc_00480972
  loc_00480971: Exit Sub
  loc_00480972: Exit Sub
End Sub

Private Sub txtVl_SuperBingo_UnknownEvent_11 '481680
  Dim var_B8 As Me
  Dim var_30 As Me
  loc_004816A9: var_14 = &H402168
  loc_004816C2: var_C = 0
  loc_004816D5: var_4 = 1
  loc_004816DC: var_4 = 2
  loc_004816E5: On Error Resume Next
  loc_004816EB: var_4 = 4
  loc_004816FF: Call frmConfigGeralRodada.)
  loc_00481712: If var_B8 >= 0 Then GoTo loc_00481737
  loc_00481735: GoTo loc_00481741
  loc_00481737: var_E0 = 0
  loc_00481741: GoTo loc_00481943
  loc_00481746: var_4 = 7
  loc_00481755: var_28 = "txtVl_SuperBingo_KeyPress"
  loc_00481763: var_24 = "frmConfigGeralRodada"
  loc_00481771: Proc_004D89D0(var_24, var_28, ecx)
  loc_00481776: var_C8 = Proc_004D89D0(var_24, var_28, ecx)
  loc_00481795: var_E4 = Proc_004D89D0(var_24, var_28, ecx)
  loc_004817A2: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_004817C8
  loc_004817AB: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_00481923
  loc_004817B8: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_00481934
  loc_004817CF: call Err("âym5µ‰@N¦A8Y|lÝÙ", 00000714h, arg_C, 00000001h)
  loc_004817DA: Set var_30 = Err("âym5µ‰@N¦A8Y|lÝÙ", 00000714h, arg_C, 00000001h)
  loc_004817E0: var_C0 = var_30
  loc_004817E6: var_68 = 80020004h
  loc_004817ED: var_70 = 10
  loc_004817F4: var_58 = 80020004h
  loc_004817FB: var_60 = 10
  loc_00481802: var_48 = 80020004h
  loc_00481809: var_50 = 10
  loc_00481810: var_38 = 80020004h
  loc_00481817: var_40 = 10
  loc_0048181E: call Err
  loc_0048182F: var_B8 = Err
  loc_0048184B: Me.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_00481850: var_BC = var_B8
  loc_0048185D: If var_B8 >= 0 Then GoTo loc_00481882
  loc_0048187A: var_E8 = var_B8
  loc_00481880: GoTo loc_0048188C
  loc_00481882: var_E8 = 0
  loc_0048188C: 
  loc_004818B2: Me = var_B4
  loc_004818B7: var_C4 = var_30
  loc_004818C4: If var_30 >= 0 Then GoTo loc_004818E9
  loc_004818E1: var_EC = var_30
  loc_004818E7: GoTo loc_004818F3
  loc_004818E9: var_EC = 0
  loc_004818F3: 
  loc_00481921: GoTo loc_00481943
  loc_00481923: var_4 = 11
  loc_0048192C: Resume
  loc_00481932: GoTo loc_00481943
  loc_00481934: var_4 = 13
  loc_0048193D: Resume
  loc_00481943: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_0048194E: GoTo loc_00481992
  loc_00481991: Exit Sub
  loc_00481992: Exit Sub
End Sub

Public Sub Proc_2_10_47FC00
  loc_0047FC29: var_14 = &H401CE0
  loc_0047FC30: var_10 = 0
  loc_0047FC37: var_C = 0
  loc_0047FC3E: var_4 = 1
  loc_0047FC45: var_4 = 2
  loc_0047FC4E: On Error Resume Next
  loc_0047FC54: var_4 = 4
  loc_0047FC6F: Set var_2C = Me
  loc_0047FC75: var_B8 = var_2C
  loc_0047FC91: Unknown_VTable_Call[ecx+00000094h]
  loc_0047FCA6: If var_BC >= 0 Then GoTo loc_0047FCCE
  loc_0047FCC6: var_E0 = var_2C
  loc_0047FCCC: GoTo loc_0047FCD8
  loc_0047FCCE: var_E0 = 0
  loc_0047FCD8: 
  loc_0047FCE1: var_4 = 6
  loc_0047FCEB: var_78 = arg_C
  loc_0047FCEE: var_80 = &H400B
  loc_0047FD31: Set var_2C = Me
  loc_0047FD38: SSCommand.DispID_A
  loc_0047FD47: var_4 = 8
  loc_0047FD68: var_B8 = Me
  loc_0047FD84: Unknown_VTable_Call[edx+00000094h]
  loc_0047FD99: If var_BC >= 0 Then GoTo loc_0047FDC1
  loc_0047FDBF: GoTo loc_0047FDCB
  loc_0047FDC1: var_E4 = 0
  loc_0047FDCB: 
  loc_0047FDD4: var_4 = 10
  loc_0047FDDE: var_78 = arg_C
  loc_0047FDE1: var_80 = &H400B
  loc_0047FE24: Set var_2C = Me
  loc_0047FE2B: SSCommand.DispID_A
  loc_0047FE3A: var_4 = 12
  loc_0047FE5B: var_B8 = var_2C
  loc_0047FE77: Unknown_VTable_Call[eax+00000094h]
  loc_0047FE8C: If var_BC >= 0 Then GoTo loc_0047FEB4
  loc_0047FEAC: var_E8 = var_BC
  loc_0047FEB2: GoTo loc_0047FEBE
  loc_0047FEB4: var_E8 = 0
  loc_0047FEBE: 
  loc_0047FEC7: var_4 = 14
  loc_0047FED1: var_78 = arg_C
  loc_0047FED4: var_80 = &H400B
  loc_0047FF17: Set var_2C = var_2C
  loc_0047FF1E: SSCommand.DispID_A
  loc_0047FF2D: var_4 = 16
  loc_0047FF48: Set var_2C = Me
  loc_0047FF4E: var_B8 = var_2C
  loc_0047FF6A: Unknown_VTable_Call[ecx+00000094h]
  loc_0047FF7F: If var_BC >= 0 Then GoTo loc_0047FFA7
  loc_0047FF9F: var_EC = var_2C
  loc_0047FFA5: GoTo loc_0047FFB1
  loc_0047FFA7: var_EC = 0
  loc_0047FFB1: 
  loc_0047FFBA: var_4 = &H12
  loc_0047FFC4: var_78 = arg_C
  loc_0047FFC7: var_80 = &H400B
  loc_0048000A: Set var_2C = Me
  loc_00480011: SSCommand.DispID_A
  loc_00480020: var_4 = &H14
  loc_00480041: var_B8 = Me
  loc_0048005D: Unknown_VTable_Call[edx+00000094h]
  loc_00480072: If var_BC >= 0 Then GoTo loc_0048009A
  loc_00480098: GoTo loc_004800A4
  loc_0048009A: var_F0 = 0
  loc_004800A4: 
  loc_004800AD: var_4 = &H16
  loc_004800B7: var_78 = arg_C
  loc_004800BA: var_80 = &H400B
  loc_004800FD: Set var_2C = Me
  loc_00480104: SSCommand.DispID_A
  loc_00480113: var_4 = &H18
  loc_00480134: var_B8 = var_2C
  loc_00480150: Unknown_VTable_Call[eax+00000094h]
  loc_00480165: If var_BC >= 0 Then GoTo loc_0048018D
  loc_00480185: var_F4 = var_BC
  loc_0048018B: GoTo loc_00480197
  loc_0048018D: var_F4 = 0
  loc_00480197: 
  loc_004801A0: var_4 = &H1A
  loc_004801AA: var_78 = arg_C
  loc_004801AD: var_80 = &H400B
  loc_004801F0: Set var_2C = var_2C
  loc_004801F7: SSCommand.DispID_A
  loc_00480206: var_4 = &H1C
  loc_00480221: Set var_2C = Me
  loc_00480227: var_B8 = var_2C
  loc_00480243: Unknown_VTable_Call[ecx+00000094h]
  loc_00480258: If var_BC >= 0 Then GoTo loc_00480280
  loc_00480278: var_F8 = var_2C
  loc_0048027E: GoTo loc_0048028A
  loc_00480280: var_F8 = 0
  loc_0048028A: 
  loc_00480293: var_4 = &H1E
  loc_0048029D: var_78 = arg_C
  loc_004802A0: var_80 = &H400B
  loc_004802E3: Set var_2C = Me
  loc_004802EA: SSCommand.DispID_A
  loc_004802F9: var_4 = &H20
  loc_0048031A: var_B8 = Me
  loc_00480336: Unknown_VTable_Call[edx+00000094h]
  loc_0048034B: If var_BC >= 0 Then GoTo loc_00480373
  loc_00480371: GoTo loc_0048037D
  loc_00480373: var_FC = 0
  loc_0048037D: 
  loc_00480386: var_4 = &H22
  loc_00480390: var_78 = arg_C
  loc_00480393: var_80 = &H400B
  loc_004803D6: Set var_2C = Me
  loc_004803DD: SSCommand.DispID_A
  loc_004803EC: GoTo loc_004805EE
  loc_004803F1: var_4 = &H25
  loc_00480400: var_28 = "HabilitaControles"
  loc_0048040E: var_24 = "frmConfigGeralRodada"
  loc_0048041C: Proc_004D89D0(var_24, var_28, ecx)
  loc_00480421: var_C8 = Proc_004D89D0(var_24, var_28, ecx)
  loc_00480440: var_100 = Proc_004D89D0(var_24, var_28, ecx)
  loc_0048044D: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_00480473
  loc_00480456: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_004805CE
  loc_00480463: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_004805DF
  loc_0048047A: call Err(00419F6Ch, 00000094h, var_2C, var_24)
  loc_00480485: Set var_30 = Err(00419F6Ch, 00000094h, var_2C, var_24)
  loc_0048048B: var_C0 = var_30
  loc_00480491: var_68 = 80020004h
  loc_00480498: var_70 = 10
  loc_0048049F: var_58 = 80020004h
  loc_004804A6: var_60 = 10
  loc_004804AD: var_48 = 80020004h
  loc_004804B4: var_50 = 10
  loc_004804BB: var_38 = 80020004h
  loc_004804C2: var_40 = 10
  loc_004804C9: call Err
  loc_004804DA: var_B8 = Err
  loc_004804F6: Unknown_VTable_Call[edx+1Ch]
  loc_00480508: If var_BC >= 0 Then GoTo loc_0048052D
  loc_0048052B: GoTo loc_00480537
  loc_0048052D: var_104 = 0
  loc_00480537: 
  loc_0048055D: Unknown_VTable_Call[eax+44h]
  loc_0048056F: If var_C4 >= 0 Then GoTo loc_00480594
  loc_0048058C: var_108 = var_C4
  loc_00480592: GoTo loc_0048059E
  loc_00480594: var_108 = 0
  loc_0048059E: 
  loc_004805CC: GoTo loc_004805EE
  loc_004805CE: var_4 = &H29
  loc_004805D7: Resume
  loc_004805DD: GoTo loc_004805EE
  loc_004805DF: var_4 = &H2B
  loc_004805E8: Resume
  loc_004805EE: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, var_30, var_30, 004188D4h)
  loc_004805F9: GoTo loc_0048063D
  loc_0048063C: Exit Sub
  loc_0048063D: 
End Sub

Public Sub Proc_2_11_4819C0
  loc_004819E2: var_4 = &H402208
  loc_00481A04: ReDim var_24(esi To esi)
  loc_00481A0D: var_2C = "Empty"
  loc_00481A14: var_34 = 8
  loc_00481A24: shl ecx, 04h
  loc_00481A2C: Me.GetTypeInfoCount = Me.GetTypeInfoCount - edi.%x1 = GetIDsOfNames(%x2) 'Ignore this
  loc_00481A2E: ecx = "Empty"
  loc_00481A47: call Erase(esi, var_24, esi, esi, esi, esi, esi, esi, esi)
  loc_00481A55: ecx = Array(var_24)
  loc_00481A60: GoTo loc_00481A78
  loc_00481A77: Exit Sub
  loc_00481A78: 
End Sub

