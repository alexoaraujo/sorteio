VERSION 5.00
Begin VB.Form frmSorteioRandomico 'Offset: 0002C0EA
  Caption = "Sorteio Virtual RandÙmico"
  ScaleMode = 1
  AutoRedraw = False
  FontTransparent = True
  BorderStyle = 1 'Fixed Single
  'Icon = n/a
  LinkTopic = "Form1"
  MaxButton = 0   'False
  ClientLeft = 45
  ClientTop = 330
  ClientWidth = 8265
  ClientHeight = 5775
  StartUpPosition = 2 'CenterScreen
  Begin SSPanel pnlTela 'Offset: 0002C14F
    Left = 0
    Top = 0
    Width = 8265
    Height = 5775
    Tag = "F=0"
    TabIndex = 0
    Begin ctrlCartela15 Bilhete 'Offset: 0002C1DE
      Left = 3255
      Top = 3255
      Width = 1965
      Height = 1155
      TabIndex = 65
    End
    Begin Timer tmrHora 'Offset: 0002C3E3
      Enabled = 0   'False
      Interval = 10000
      Left = 0
      Top = 0
    End
    Begin PictureBox CartelaOLD 'Offset: 0002C406
      Left = 2280
      Top = 3120
      Width = 3930
      Height = 1500
      Visible = 0   'False
      TabIndex = 1
      ScaleMode = 1
      AutoRedraw = False
      FontTransparent = True
    End
    Begin SSOleDBCombo cboProgramacao 'Offset: 0002C42E
      Left = 120
      Top = 4680
      Width = 1815
      Height = 300
      TabIndex = 61
    End
    Begin SSPanel SSPanel5 'Offset: 0002C843
      Left = 2160
      Top = 4680
      Width = 4170
      Height = 300
      Tag = "F=0"
      TabIndex = 54
      Begin Label lblAviso 'Offset: 0002C8D3
        Left = 105
        Top = 50
        Width = 3945
        Height = 255
        TabIndex = 62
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
    End
    Begin Timer tmrIniSorteio 'Offset: 0002C910
      Enabled = 0   'False
      Interval = 1000
      Left = 2760
      Top = 840
    End
    Begin Timer tmrSorteio 'Offset: 0002C939
      Enabled = 0   'False
      Interval = 4000
      Left = 5880
      Top = 2880
    End
    Begin SSPanel pnlBotoes 'Offset: 0002C95F
      Left = 120
      Top = 5040
      Width = 8010
      Height = 600
      Tag = "F=0"
      TabIndex = 2
      Begin SSCheck chkEnviarEmail 'Offset: 0002C9F1
        Left = 5640
        Top = 60
        Width = 1335
        Height = 450
        TabIndex = 59
      End
      Begin SSCommand cmdPause 'Offset: 0002CA87
        Left = 1005
        Top = 120
        Width = 375
        Height = 375
        TabIndex = 3
      End
      Begin SSCommand cmdPlay 'Offset: 0002D156
        Left = 630
        Top = 120
        Width = 375
        Height = 375
        TabIndex = 4
      End
      Begin SSCommand cmdVerVenda 'Offset: 0002D7F5
        Left = 1890
        Top = 120
        Width = 375
        Height = 375
        TabIndex = 5
      End
      Begin SSCommand cmdConfRodada 'Offset: 0002DEA6
        Left = 7480
        Top = 120
        Width = 375
        Height = 375
        TabIndex = 6
      End
      Begin SSCommand cmdCancelar 'Offset: 0002E253
        Left = 1380
        Top = 120
        Width = 375
        Height = 375
        TabIndex = 58
      End
      Begin SSCommand cmdProgramaDia 'Offset: 0002E8F8
        Left = 7080
        Top = 120
        Width = 375
        Height = 375
        TabIndex = 60
      End
      Begin SSCommand cmdProgramacao 'Offset: 0002F26F
        Left = 105
        Top = 120
        Width = 375
        Height = 375
        TabIndex = 64
      End
      Begin Label lblQtArmado 'Offset: 0002F923
        ForeColor = &H800000&
        Left = 2520
        Top = 120
        Width = 2895
        Height = 435
        TabIndex = 7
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
    End
    Begin SSPanel pnlHrAtual 'Offset: 0002F968
      Left = 6360
      Top = 120
      Width = 1770
      Height = 660
      Tag = "F=0"
      TabIndex = 8
      Begin Timer tmrRelogio 'Offset: 0002F9FA
        Enabled = 0   'False
        Interval = 1000
        Left = 1575
        Top = 0
      End
      Begin TextBox txtDt_Atual 'Offset: 0002FA20
        Left = 840
        Top = 50
        Width = 855
        Height = 315
        Text = "00:00:00"
        TabIndex = 9
        Alignment = 2 'Center
      End
      Begin Label lblProxSorteio 'Offset: 0002FA50
        Caption = "PrÛx 00/00 - 00:00:00"
        BackColor = &HC0C0C0&
        Left = 120
        Top = 375
        Width = 1575
        Height = 195
        TabIndex = 57
        BackStyle = 0 'Transparent
      End
      Begin Label Label1 'Offset: 0002FA95
        Caption = "Hr Atual"
        BackColor = &HC0C0C0&
        Left = 0
        Top = 90
        Width = 855
        Height = 200
        TabIndex = 10
        Alignment = 2 'Center
        BackStyle = 0 'Transparent
      End
    End
    Begin ctrlPainel Painel 'Offset: 0002FAC8
      Left = 2280
      Top = 600
      Width = 3930
      Height = 2460
      TabIndex = 11
    End
    Begin SSPanel pnlNBola 'Offset: 0002FB4A
      Left = 120
      Top = 600
      Width = 2010
      Height = 420
      Tag = "F=0"
      TabIndex = 12
      Begin Label lblOrdemBola 'Offset: 0002FBDA
        ForeColor = &H0&
        Left = 120
        Top = 120
        Width = 1815
        Height = 255
        TabIndex = 13
        Alignment = 2 'Center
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
    Begin SSPanel pnlBolaSorteada 'Offset: 0002FC18
      Left = 120
      Top = 1080
      Width = 2010
      Height = 1605
      Tag = "F=0"
      TabIndex = 14
      Begin Image imgBolaSorteada 'Offset: 0002FCAF
        Left = 360
        Top = 195
        Width = 1260
        Height = 1215
        Stretch = -1  'True
      End
    End
    Begin SSPanel pnlBolasRecentes 'Offset: 0002FCD5
      Left = 120
      Top = 2760
      Width = 2010
      Height = 765
      Tag = "F=0"
      TabIndex = 15
      Begin Label Label3 'Offset: 0002FD6D
        Caption = "Bolas Recentes"
        Left = 240
        Top = 0
        Width = 1575
        Height = 255
        TabIndex = 20
        Alignment = 2 'Center
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 8,25
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
      Begin Label lblBolasRecentes 'Offset: 0002FDB1
        Caption = "00"
        Index = 1
        ForeColor = &H0&
        Left = 210
        Top = 360
        Width = 255
        Height = 255
        TabIndex = 19
        Alignment = 2 'Center
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 11,25
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
      Begin Label lblBolasRecentes 'Offset: 0002FDFD
        Caption = "00"
        Index = 2
        ForeColor = &H0&
        Left = 660
        Top = 360
        Width = 255
        Height = 255
        TabIndex = 18
        Alignment = 2 'Center
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 11,25
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
      Begin Label lblBolasRecentes 'Offset: 0002FE49
        Caption = "00"
        Index = 3
        ForeColor = &H0&
        Left = 1110
        Top = 360
        Width = 255
        Height = 255
        TabIndex = 17
        Alignment = 2 'Center
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 11,25
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
      Begin Label lblBolasRecentes 'Offset: 0002FE95
        Caption = "00"
        Index = 4
        ForeColor = &H0&
        Left = 1560
        Top = 360
        Width = 255
        Height = 255
        TabIndex = 16
        Alignment = 2 'Center
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 11,25
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin SSPanel pnlJogandoPara 'Offset: 0002FEE2
      Left = 120
      Top = 3600
      Width = 2010
      Height = 1020
      Tag = "F=0"
      TabIndex = 21
      Begin Label lblStatus 'Offset: 0002FF78
        ForeColor = &H0&
        Left = 120
        Top = 360
        Width = 1815
        Height = 495
        TabIndex = 23
        Alignment = 2 'Center
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 12
          Charset = 0
          Weight = 700
          Underline = -1 'True
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
      Begin Label Label5 'Offset: 0002FFB2
        Caption = "Jogando para"
        Left = 240
        Top = 0
        Width = 1455
        Height = 315
        TabIndex = 22
        Alignment = 2 'Center
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 8,25
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin SSPanel pnlVlCartela 'Offset: 0002FFF5
      Left = 6360
      Top = 840
      Width = 1770
      Height = 435
      Tag = "F=0"
      TabIndex = 24
      Begin Label Label9 'Offset: 00030089
        Caption = "PreÁo da Cartela"
        Left = 120
        Top = 0
        Width = 1455
        Height = 255
        TabIndex = 26
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 8,25
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
      Begin Label lblVl_Cartela 'Offset: 000300CD
        Caption = "0,00"
        Left = 360
        Top = 200
        Width = 1335
        Height = 255
        TabIndex = 25
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 400
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin SSPanel pnlVlLinha 'Offset: 0003010F
      Left = 6360
      Top = 1350
      Width = 1770
      Height = 435
      Tag = "F=0"
      TabIndex = 27
      Begin Label Label7 'Offset: 000301A1
        Caption = "PrÍmio da Quina"
        Left = 120
        Top = 0
        Width = 1455
        Height = 195
        TabIndex = 29
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 8,25
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
      Begin Label lblVl_Linha 'Offset: 000301E4
        Caption = "0,00"
        Left = 360
        Top = 180
        Width = 1335
        Height = 255
        TabIndex = 28
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 400
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin SSPanel pnlVlBingo 'Offset: 00030224
      Left = 6360
      Top = 1860
      Width = 1770
      Height = 435
      Tag = "F=0"
      TabIndex = 30
      Begin Label Label11 'Offset: 000302B6
        Caption = "PrÍmio do Loto"
        Left = 120
        Top = 0
        Width = 1455
        Height = 195
        TabIndex = 32
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 8,25
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
      Begin Label lblVl_Bingo 'Offset: 000302F9
        Caption = "0,00"
        Left = 360
        Top = 180
        Width = 1335
        Height = 255
        TabIndex = 31
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 400
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin SSPanel pnlBolaMaxima 'Offset: 00030339
      Left = 6360
      Top = 3360
      Width = 1770
      Height = 420
      Tag = "F=0"
      TabIndex = 33
      Begin Label Label17 'Offset: 000303CE
        Caption = "Bola M·xima:"
        Left = 120
        Top = 100
        Width = 1215
        Height = 255
        TabIndex = 35
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 8,25
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
      Begin Label lblQt_BolaMaxima 'Offset: 0003040F
        Caption = "40"
        Left = 1200
        Top = 50
        Width = 495
        Height = 375
        TabIndex = 34
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 14,25
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin SSPanel pnlVlSuperBingo 'Offset: 00030452
      Left = 6360
      Top = 2880
      Width = 1770
      Height = 435
      Tag = "F=0"
      TabIndex = 36
      Begin Label Label16 'Offset: 000304E9
        Caption = "PrÍmio Sup. Loto"
        Left = 120
        Top = 0
        Width = 1695
        Height = 195
        TabIndex = 38
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 8,25
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
      Begin Label lblVl_SuperBingo 'Offset: 0003052E
        Caption = "0,00"
        Left = 480
        Top = 180
        Width = 1215
        Height = 255
        TabIndex = 37
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 400
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin SSPanel pnlVlAcumulado 'Offset: 00030573
      Left = 6360
      Top = 2370
      Width = 1770
      Height = 435
      Tag = "F=0"
      TabIndex = 39
      Begin Label Label14 'Offset: 00030609
        Caption = "Acumulado"
        Left = 120
        Top = 0
        Width = 1095
        Height = 195
        TabIndex = 41
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 8,25
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
      Begin Label lblVl_Acumulado 'Offset: 00030647
        Caption = "0,00"
        Left = 360
        Top = 180
        Width = 1335
        Height = 255
        TabIndex = 40
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 400
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin SSPanel SSPanel3 'Offset: 0003068B
      Left = 6360
      Top = 3840
      Width = 1770
      Height = 1140
      Tag = "F=0"
      TabIndex = 42
      Begin Label lblQtJogador 'Offset: 0003071B
        ForeColor = &H800000&
        Left = 1080
        Top = 840
        Width = 600
        Height = 195
        TabIndex = 51
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 8,25
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = -1 'True
          Strikethrough = 0 'False
        EndProperty
      End
      Begin Label Label12 'Offset: 00030758
        Caption = "Jogadores:"
        Left = 120
        Top = 840
        Width = 975
        Height = 255
        TabIndex = 50
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 8,25
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
      Begin Label Label8 'Offset: 00030797
        Caption = "De:"
        Left = 120
        Top = 480
        Width = 315
        Height = 255
        TabIndex = 49
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 8,25
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
      Begin Label Label2 'Offset: 000307CE
        Caption = "a"
        Left = 960
        Top = 480
        Width = 255
        Height = 255
        TabIndex = 48
        Alignment = 2 'Center
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 8,25
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
      Begin Label lblCartelaIni 'Offset: 00030805
        ForeColor = &H800000&
        Left = 360
        Top = 480
        Width = 600
        Height = 195
        TabIndex = 47
        Alignment = 2 'Center
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 8,25
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = -1 'True
          Strikethrough = 0 'False
        EndProperty
      End
      Begin Label lblCartelaFim 'Offset: 00030843
        ForeColor = &H800000&
        Left = 1140
        Top = 480
        Width = 600
        Height = 195
        TabIndex = 46
        Alignment = 2 'Center
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 8,25
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = -1 'True
          Strikethrough = 0 'False
        EndProperty
      End
      Begin Label lblQtCartelas 'Offset: 00030881
        ForeColor = &H800000&
        Left = 960
        Top = 240
        Width = 720
        Height = 195
        TabIndex = 45
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 8,25
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = -1 'True
          Strikethrough = 0 'False
        EndProperty
      End
      Begin Label Label10 'Offset: 000308BF
        Caption = "Bilhetes:"
        Left = 120
        Top = 240
        Width = 855
        Height = 255
        TabIndex = 44
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 8,25
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
      Begin Label Label4 'Offset: 000308FD
        Caption = "Qt. na Rodada"
        Left = 240
        Top = 0
        Width = 1215
        Height = 255
        TabIndex = 43
        Alignment = 2 'Center
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 8,25
          Charset = 0
          Weight = 700
          Underline = -1 'True
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin SSPanel SSPanel4 'Offset: 00030941
      Left = 2160
      Top = 120
      Width = 4170
      Height = 420
      Tag = "F=0"
      TabIndex = 52
      Begin Label lblRodada 'Offset: 000309D1
        Left = 120
        Top = 120
        Width = 3975
        Height = 255
        TabIndex = 53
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
    End
    Begin SSPanel SSPanel1 'Offset: 00030A0F
      Left = 120
      Top = 120
      Width = 2010
      Height = 420
      Tag = "F=0"
      TabIndex = 55
      Begin Label lblTipoRodada 'Offset: 00030A9F
        ForeColor = &H0&
        Left = 105
        Top = 105
        Width = 1815
        Height = 195
        TabIndex = 56
        Alignment = 2 'Center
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
    Begin SSCommand cmdDt 'Offset: 00030ADE
      Left = 1950
      Top = 4680
      Width = 195
      Height = 195
      TabIndex = 63
    End
  End
End

Attribute VB_Name = "frmSorteioRandomico"


Private Sub cmdProgramacao_UnknownEvent_9 '4B3B00
  Dim var_C0 As Variant
  Dim var_30 As Me
  Dim var_2C As Me
  Dim var_C4 As Me
  loc_004B3B29: var_14 = &H407D30
  loc_004B3B42: var_C = 0
  loc_004B3B55: var_4 = 1
  loc_004B3B5C: var_4 = 2
  loc_004B3B65: On Error Resume Next
  loc_004B3B6B: var_4 = 4
  loc_004B3B7B: If word ptr [edx+36h] = 0 Then GoTo loc_004B3B8C
  loc_004B3B86: If word ptr [ecx+38h] = 0 Then GoTo loc_004B4383
  loc_004B3B8C: var_4 = 6
  loc_004B3B93: Proc_004A7190(word ptr [edx+36h], word ptr [ecx+38h], Me)
  loc_004B3BAB: Set Me = Proc_004A7190(word ptr [edx+36h], word ptr [ecx+38h], Me)
  loc_004B3BBA: var_4 = 8
  loc_004B3BCA: var_80 = 9
  loc_004B3C16: call __vbaLateIdStAd(Me, Me, 000003F1h, 00000000h, edi, esi, ebx)
  loc_004B3C28: var_4 = 10
  loc_004B3C35: var_78 = edx+5Ch
  loc_004B3C38: var_80 = 3
  loc_004B3C78: Set var_2C = Me
  loc_004B3C7F: SSCommand.DispID_A
  loc_004B3CBB: SSCommand.DispID_A
  loc_004B3CC5: ecx = var_2C
  loc_004B3CCB: var_48 = var_40
  loc_004B3CCE: var_50 = 8
  loc_004B3CDD: var_60 = Trim(8)
  loc_004B3CE3: var_78 = &H418F58
  loc_004B3CEA: var_80 = &H8008
  loc_004B3CF9: Var_Ret_1 = (var_60 <> 9)
  loc_004B3CFF: var_BC = Var_Ret_1
  loc_004B3D2F: If Var_Ret_1 = 0 Then GoTo loc_004B3DA3
  loc_004B3D31: var_4 = 14
  loc_004B3D5E: SSCommand.DispID_A
  loc_004B3D68: var_40 = Me
  loc_004B3D7A: call __vbaDateStr(var_40, Me, FFFFFDFBh, 00000000h, var_60, var_40, FFFFFDFBh, 00000000h)
  loc_004B3DA1: GoTo loc_004B3DBF
  loc_004B3DA3: var_4 = &H12
  loc_004B3DBF: var_4 = &H16
  loc_004B3DD6: frmSorteioRandomico.Proc_15_44_4D5EC0(Me)
  loc_004B3DDC: var_4 = &H18
  loc_004B3DFD: var_BC = Me
  loc_004B3E03: var_98 = "PrÛx"
  loc_004B3E0D: var_A0 = 8
  loc_004B3E17: var_88 = "dd/mm - hh:mm:ss"
  loc_004B3E21: var_90 = 8
  loc_004B3E43: var_80 = &H4007
  loc_004B3E5A: 8 = Format(9, 8)
  loc_004B3E7A: var_24 = CStr(8 & Me)
  loc_004B3E90: Unknown_VTable_Call[edx+54h]
  loc_004B3EA2: If var_C0 >= 0 Then GoTo loc_004B3EC7
  loc_004B3EC5: GoTo loc_004B3ED1
  loc_004B3EC7: var_E8 = 0
  loc_004B3ED1: 
  loc_004B3EFA: var_4 = &H1A
  loc_004B3F15: Set var_2C = Me
  loc_004B3F1B: var_BC = var_2C
  loc_004B3F30: Unknown_VTable_Call[edx+000001C8h]
  loc_004B3F45: If var_C0 >= 0 Then GoTo loc_004B3F6D
  loc_004B3F6B: GoTo loc_004B3F77
  loc_004B3F6D: var_EC = 0
  loc_004B3F77: 
  loc_004B3F80: var_4 = &H1C
  loc_004B3FA0: Unknown_VTable_Call[eax+4Ch]
  loc_004B3FB2: If Var_Ret_1 >= 0 Then GoTo loc_004B3FDA
  loc_004B3FD2: var_F0 = Var_Ret_1
  loc_004B3FD8: GoTo loc_004B3FE4
  loc_004B3FDA: var_F0 = 0
  loc_004B3FE4: 
  loc_004B3FED: var_78 = "ID_Rodada"
  loc_004B3FF4: var_80 = 8
  loc_004B4043: If var_C4 >= 0 Then GoTo loc_004B4068
  loc_004B4060: var_F4 = var_2C
  loc_004B4066: GoTo loc_004B4072
  loc_004B4068: var_F4 = 0
  loc_004B4072: 
  loc_004B4075: var_C8 = var_30
  loc_004B4087: var_90 = 3
  loc_004B40CF: call Me.GetPropHsz(0041C520h, 00000030h, var_30, ecx+000000A4h, 0041C3F0h, 0000004Ch, ecx+000000A4h)
  loc_004B40D4: var_CC = Me.GetPropHsz(0041C520h, 00000030h, var_30, ecx+000000A4h, 0041C3F0h, 0000004Ch, ecx+000000A4h)
  loc_004B40E1: If Me.GetPropHsz(0041C520h, 00000030h, var_30, ecx+000000A4h, 0041C3F0h, 0000004Ch, ecx+000000A4h) >= 0 Then GoTo loc_004B4106
  loc_004B40FE: var_F8 = Me.GetPropHsz(0041C520h, 00000030h, var_30, ecx+000000A4h, 0041C3F0h, 0000004Ch, ecx+000000A4h)
  loc_004B4104: GoTo loc_004B4110
  loc_004B4106: var_F8 = 0
  loc_004B4110: 
  loc_004B4123: var_4 = &H1E
  loc_004B4143: Unknown_VTable_Call[eax+4Ch]
  loc_004B4155: If Var_Ret_1 >= 0 Then GoTo loc_004B417D
  loc_004B4175: var_FC = Var_Ret_1
  loc_004B417B: GoTo loc_004B4187
  loc_004B417D: var_FC = 0
  loc_004B4187: 
  loc_004B4190: var_78 = "Dt_IniSorteio"
  loc_004B4197: var_80 = 8
  loc_004B41D4: call Me.LoadProp(var_30, Me.MousePointer = %x1, 0000004Ch, Me.MousePointer = %x1, 0041C530h, 0000002Ch)
  loc_004B41E6: If Me.LoadProp(var_30, Me.MousePointer = %x1, 0000004Ch, Me.MousePointer = %x1, 0041C530h, 0000002Ch) >= 0 Then GoTo loc_004B420B
  loc_004B4203: var_100 = var_2C
  loc_004B4209: GoTo loc_004B4215
  loc_004B420B: var_100 = 0
  loc_004B4215: 
  loc_004B4218: var_C8 = var_30
  loc_004B4233: var_90 = 7
  loc_004B427B: call Me.GetPropHsz(00000030h)
  loc_004B4280: var_CC = Me.GetPropHsz(00000030h)
  loc_004B428D: If Me.GetPropHsz(0041C520h, 00000030h, var_30, ecx+000000A4h, 0041C3F0h, 0000004Ch, ecx+000000A4h) >= 0 Then GoTo loc_004B42B2
  loc_004B42AA: var_104 = var_30
  loc_004B42B0: GoTo loc_004B42BC
  loc_004B42B2: var_104 = 0
  loc_004B42BC: 
  loc_004B42CF: var_4 = &H20
  loc_004B42D6: var_48 = 80020004h
  loc_004B42DD: var_50 = 10
  loc_004B42E4: var_38 = 80020004h
  loc_004B42EB: var_40 = 10
  loc_004B42F5: call __vbaFreeVarg(var_30, 0041C530h, 0000002Ch)
  loc_004B431E: Me = -1
  loc_004B4323: var_BC = Me.MousePointer = %x1
  loc_004B4330: If Var_Ret_1 >= 0 Then GoTo loc_004B4358
  loc_004B4350: var_108 = Var_Ret_1
  loc_004B4356: GoTo loc_004B4362
  loc_004B4358: var_108 = 0
  loc_004B4362: 
  loc_004B437E: GoTo loc_004B443A
  loc_004B4383: var_4 = &H24
  loc_004B438A: call Beep(8, Me.MousePointer = %x1, 00000044h, var_2C)
  loc_004B4397: var_68 = 80020004h
  loc_004B439E: var_70 = 10
  loc_004B43A5: var_58 = 80020004h
  loc_004B43AC: var_60 = 10
  loc_004B43B3: var_78 = "Sorteio RandÙmico"
  loc_004B43BA: var_80 = 8
  loc_004B43C7: ecx = 9
  loc_004B43F4: var_38 = "N„o È posÌvel 'refazer' as programaÁıes" & "vbCrLf" & "com a venda em andamento."
  loc_004B43F7: var_40 = 8
  loc_004B4410: MsgBox 10, 64, 8, 10, 10
  loc_004B443A: GoTo loc_004B463C
  loc_004B443F: var_4 = &H2B
  loc_004B444E: var_28 = "cmdProgramacao_Click"
  loc_004B445C: var_24 = "frmSorteioRandomico"
  loc_004B446A: Proc_004D89D0(var_24, var_28, ecx)
  loc_004B446F: var_D0 = Proc_004D89D0(var_24, var_28, ecx)
  loc_004B448E: var_10C = Proc_004D89D0(var_24, var_28, ecx)
  loc_004B449B: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_004B44C1
  loc_004B44A4: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_004B461C
  loc_004B44B1: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_004B462D
  loc_004B44C8: call Err(10)
  loc_004B44D3: Set var_30 = Err(10)
  loc_004B44D9: var_C4 = var_30
  loc_004B44DF: var_68 = 80020004h
  loc_004B44E6: var_70 = 10
  loc_004B44ED: var_58 = 80020004h
  loc_004B44F4: var_60 = 10
  loc_004B44FB: var_48 = 80020004h
  loc_004B4502: var_50 = 10
  loc_004B4509: var_38 = 80020004h
  loc_004B4510: var_40 = 10
  loc_004B4517: call Err
  loc_004B4528: var_BC = Err
  loc_004B4544: Me.%x3 = PropBag.ReadProperty(var_B8, %x2)
  loc_004B4556: If Var_Ret_1 >= 0 Then GoTo loc_004B457B
  loc_004B4573: var_110 = Var_Ret_1
  loc_004B4579: GoTo loc_004B4585
  loc_004B457B: var_110 = 0
  loc_004B4585: 
  loc_004B45AB: Me = var_B8
  loc_004B45B0: var_C8 = var_C4
  loc_004B45BD: If var_30 >= 0 Then GoTo loc_004B45E2
  loc_004B45DA: var_114 = var_30
  loc_004B45E0: GoTo loc_004B45EC
  loc_004B45E2: var_114 = 0
  loc_004B45EC: 
  loc_004B461A: GoTo loc_004B463C
  loc_004B461C: var_4 = &H2F
  loc_004B4625: Resume
  loc_004B462B: GoTo loc_004B463C
  loc_004B462D: var_4 = &H31
  loc_004B4636: Resume
  loc_004B463C: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_C4, 004188D4h, 00000044h, 10, var_C4, 004188D4h)
  loc_004B4648: GoTo loc_004B468C
  loc_004B468B: Exit Sub
  loc_004B468C: Exit Sub
End Sub

Private Sub cmdProgramaDia_UnknownEvent_9 '4B46B0
  Dim var_30 As Me
  loc_004B46D9: var_14 = &H407EA8
  loc_004B46F2: var_C = 0
  loc_004B4705: var_4 = 1
  loc_004B470C: var_4 = 2
  loc_004B4715: On Error Resume Next
  loc_004B473B: var_E0 = &H4DC1B0
  loc_004B4745: GoTo loc_004B4751
  loc_004B4747: var_E0 = &H4DC1B0
  loc_004B4751: 
  loc_004B4759: var_B8 = &H4DC1B0
  loc_004B475F: var_88 = 80020004h
  loc_004B4769: var_90 = 10
  loc_004B4773: var_78 = 1
  loc_004B477A: var_80 = 2
  loc_004B47E2: frmProgramacao.Show 1, edi
  loc_004B47F7: If var_BC >= 0 Then GoTo loc_004B481F
  loc_004B481D: GoTo loc_004B4829
  loc_004B481F: var_E4 = 0
  loc_004B4829: GoTo loc_004B4A2B
  loc_004B482E: var_4 = 7
  loc_004B483D: var_28 = "cmdProgramaDia_Click"
  loc_004B484B: var_24 = "frmSorteioRandomico"
  loc_004B4859: Proc_004D89D0(var_28, edx, var_24)
  loc_004B485E: var_C8 = Proc_004D89D0(var_28, edx, var_24)
  loc_004B487D: var_E8 = Proc_004D89D0(var_28, edx, var_24)
  loc_004B488A: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004B48B0
  loc_004B4893: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004B4A0B
  loc_004B48A0: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004B4A1C
  loc_004B48B7: call Err(0041CE1Ch, 000002B0h, esi, ebx)
  loc_004B48C2: Set var_30 = Err(0041CE1Ch, 000002B0h, esi, ebx)
  loc_004B48C8: var_C0 = var_30
  loc_004B48CE: var_68 = 80020004h
  loc_004B48D5: var_70 = 10
  loc_004B48DC: var_58 = 80020004h
  loc_004B48E3: var_60 = 10
  loc_004B48EA: var_48 = 80020004h
  loc_004B48F1: var_50 = 10
  loc_004B48F8: var_38 = 80020004h
  loc_004B48FF: var_40 = 10
  loc_004B4906: call Err
  loc_004B4917: var_B8 = Err
  loc_004B4933: Me.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_004B4938: var_BC = &H4DC1B0
  loc_004B4945: If var_BC >= 0 Then GoTo loc_004B496A
  loc_004B4962: var_EC = var_BC
  loc_004B4968: GoTo loc_004B4974
  loc_004B496A: var_EC = 0
  loc_004B4974: 
  loc_004B499A: Me = var_B4
  loc_004B499F: var_C4 = var_30
  loc_004B49AC: If var_30 >= 0 Then GoTo loc_004B49D1
  loc_004B49C9: var_F0 = var_30
  loc_004B49CF: GoTo loc_004B49DB
  loc_004B49D1: var_F0 = 0
  loc_004B49DB: 
  loc_004B4A09: GoTo loc_004B4A2B
  loc_004B4A0B: var_4 = 11
  loc_004B4A14: Resume
  loc_004B4A1A: GoTo loc_004B4A2B
  loc_004B4A1C: var_4 = 13
  loc_004B4A25: Resume
  loc_004B4A2B: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_004B4A36: GoTo loc_004B4A7A
  loc_004B4A79: Exit Sub
  loc_004B4A7A: Exit Sub
End Sub

Private Sub tmrHora_Timer() '4B7C50
  Dim var_44 As Variant
  Dim var_24 As Variant
  Dim var_48 As Me
  loc_004B7C79: var_14 = &H408540
  loc_004B7C92: var_C = 0
  loc_004B7CA5: var_4 = 1
  loc_004B7CAC: var_4 = 2
  loc_004B7CB5: On Error Resume Next
  loc_004B7CBB: var_4 = 4
  loc_004B7CD6: Set var_44 = var_44
  loc_004B7CDC: var_F4 = var_44
  loc_004B7CF3: tmrHora.Enabled = False
  loc_004B7CF8: var_F8 = var_44
  loc_004B7D05: If var_44 >= 0 Then GoTo loc_004B7D2A
  loc_004B7D22: var_120 = var_44
  loc_004B7D28: GoTo loc_004B7D34
  loc_004B7D2A: var_120 = 0
  loc_004B7D34: 
  loc_004B7D3D: var_4 = 6
  loc_004B7D4D: If word ptr [edx+34h] <> 0 Then GoTo loc_004B7D5A
  loc_004B7D58: If word ptr [ecx+38h] = 0 Then GoTo loc_004B7D6C
  loc_004B7D5A: var_4 = 8
  loc_004B7D61: Proc_004A1DE0(word ptr [edx+34h], word ptr [ecx+38h], Me)
  loc_004B7D6C: var_4 = 12
  loc_004B7D99: Call frmSorteioRandomico.)
  loc_004B7DAC: If var_44 >= 0 Then GoTo loc_004B7DD1
  loc_004B7DCF: GoTo loc_004B7DDB
  loc_004B7DD1: var_124 = 0
  loc_004B7DDB: GoTo loc_004B80E7
  loc_004B7DE0: var_4 = 16
  loc_004B7DF0: If word ptr [eax+38h] = 0 Then GoTo loc_004B80E7
  loc_004B7DF6: var_4 = &H12
  loc_004B7DFD: var_A4 = &H4DC284
  loc_004B7E07: var_AC = &H4007
  loc_004B7E1C: var_58 = Second(&H4007)
  loc_004B7E22: var_B4 = 0
  loc_004B7E2C: var_BC = &H8002
  loc_004B7E36: var_C4 = &H4DC284
  loc_004B7E40: var_CC = &H4007
  loc_004B7E5B: var_D4 = &H1E
  loc_004B7E65: var_DC = &H8002
  loc_004B7E7E: Var_Ret_1 = (var_58 = &H8002)
  loc_004B7E97: Var_Ret_2 = (Second(&H4007) = &H8002)
  loc_004B7EA5: call Or(var_98, Var_Ret_2, Var_Ret_1, 0041970Ch, 00000740h, var_44, 0042050Ch, 0000005Ch, 0000005Ch)
  loc_004B7EB2: var_F4 = CBool(Or(var_98, Var_Ret_2, Var_Ret_1, 0041970Ch, 00000740h, var_44, 0042050Ch, 0000005Ch, 0000005Ch))
  loc_004B7ED5: If var_44 = 0 Then GoTo loc_004B80E7
  loc_004B7EDB: var_4 = &H15
  loc_004B7EF1: Proc_00487650(Me, var_38, var_2C)
  loc_004B7EFB: If Proc_00487650(Me, var_38, var_2C) = 0 Then GoTo loc_004B80E7
  loc_004B7F01: var_4 = &H17
  loc_004B7F1C: Set var_44 = var_44
  loc_004B7F22: var_F4 = var_44
  loc_004B7F28: var_B4 = "Rodada N∫"
  loc_004B7F32: var_BC = 8
  loc_004B7F51: var_AC = &H4002
  loc_004B7F6D: Proc_004ADD10(var_58, &H4007, var_E0)
  loc_004B7F72: var_C4 = "- PAUSADA por"
  loc_004B7F7C: var_CC = 8
  loc_004B7F89: var_D4 = var_38
  loc_004B7F8F: var_DC = 8
  loc_004B7FA8: var_68 = &H8002 & var_38
  loc_004B7FCF: var_88 = var_68 & var_38 & var_38
  loc_004B7FDA: var_3C = CStr(var_88)
  loc_004B7FF0: Unknown_VTable_Call[edx+54h]
  loc_004B8002: If var_44 >= 0 Then GoTo loc_004B8027
  loc_004B8025: GoTo loc_004B8031
  loc_004B8027: var_128 = 0
  loc_004B8031: 
  loc_004B8061: var_4 = &H19
  loc_004B807C: Set var_44 = Me
  loc_004B8082: var_F4 = var_44
  loc_004B8097: Unknown_VTable_Call[eax+000001C8h]
  loc_004B80AC: If var_44 >= 0 Then GoTo loc_004B80D4
  loc_004B80CC: var_12C = var_44
  loc_004B80D2: GoTo loc_004B80DE
  loc_004B80D4: var_12C = 0
  loc_004B80DE: 
  loc_004B80E7: var_4 = &H23
  loc_004B80F7: call __vbaObjIs(ecx+68h, 00000000h, var_44, 00419F6Ch, 000001C8h, var_44, Me, var_88, var_44)
  loc_004B8102: If __vbaObjIs(ecx+68h, 00000000h, var_44, 00419F6Ch, 000001C8h, var_44, Me, var_88, var_44) <> 0 Then GoTo loc_004B854E
  loc_004B8108: var_4 = &H25
  loc_004B8124: Unknown_VTable_Call[ecx+0000013Ch]
  loc_004B8139: If var_44 >= 0 Then GoTo loc_004B8161
  loc_004B8159: var_130 = edx+68h
  loc_004B815F: GoTo loc_004B816B
  loc_004B8161: var_130 = 0
  loc_004B816B: 
  loc_004B8174: call __vbaCastObj(var_44, 00419CBCh, edx+68h, 0041D0D8h, 0000013Ch, edx+68h, FFFFFFFFh, var_44)
  loc_004B817F: Set var_24 = __vbaCastObj(var_44, 00419CBCh, edx+68h, 0041D0D8h, 0000013Ch, edx+68h, FFFFFFFFh, var_44)
  loc_004B818E: var_4 = &H27
  loc_004B81A5: var_E0 = lblRodada.Standing
  loc_004B81AA: var_F4 = var_E0
  loc_004B81B7: If var_44 >= 0 Then GoTo loc_004B81D9
  loc_004B81D1: var_134 = var_44
  loc_004B81D7: GoTo loc_004B81E3
  loc_004B81D9: var_134 = 0
  loc_004B81E3: 
  loc_004B81F3: var_E4 = Me.Caption
  loc_004B81F8: var_F8 = var_E4
  loc_004B8205: If var_44 >= 0 Then GoTo loc_004B8227
  loc_004B821F: var_138 = var_44
  loc_004B8225: GoTo loc_004B8231
  loc_004B8227: var_138 = 0
  loc_004B8231: 
  loc_004B823C: ecx = word ptr var_E0 + 1
  loc_004B8248: edx = word ptr var_E4 + 1
  loc_004B8249: ecx = word ptr var_E0 + 1 Or word ptr var_E4 + 1
  loc_004B824D: If word ptr var_E0 + 1 Or word ptr var_E4 + 1 = 0 Then GoTo loc_004B82A3
  loc_004B825F: var_24 = Me.WindowState
  loc_004B8267: var_F4 = var_24
  loc_004B8274: If var_44 >= 0 Then GoTo loc_004B8299
  loc_004B8291: var_13C = var_24
  loc_004B8297: GoTo loc_004B82A3
  loc_004B8299: var_13C = 0
  loc_004B82A3: var_4 = &H2B
  loc_004B82BA: call Me.SaveProp(var_E0, var_24, 00419CCCh, 00000098h, 00419CCCh, 00000050h, var_24, 00419CCCh)
  loc_004B82BF: var_F4 = Me.SaveProp(var_E0, var_24, 00419CCCh, 00000098h, 00419CCCh, 00000050h, var_24, 00419CCCh)
  loc_004B82CC: If var_44 >= 0 Then GoTo loc_004B82EE
  loc_004B82E6: var_140 = var_24
  loc_004B82EC: GoTo loc_004B82F8
  loc_004B82EE: var_140 = 0
  loc_004B82F8: 
  loc_004B8308: var_E4 = Me.Caption
  loc_004B830D: var_F8 = var_E4
  loc_004B831A: If var_44 >= 0 Then GoTo loc_004B833C
  loc_004B8334: var_144 = var_24
  loc_004B833A: GoTo loc_004B8346
  loc_004B833C: var_144 = 0
  loc_004B8346: 
  loc_004B8351: edx = word ptr var_E0 + 1
  loc_004B835D: eax = word ptr var_E4 + 1
  loc_004B835E: edx = word ptr var_E0 + 1 Or word ptr var_E4 + 1
  loc_004B8362: If word ptr var_E0 + 1 Or word ptr var_E4 + 1 = 0 Then GoTo loc_004B8536
  loc_004B8378: var_24 = Me.WindowState
  loc_004B8380: var_F4 = var_24
  loc_004B838D: If var_44 >= 0 Then GoTo loc_004B83B2
  loc_004B83AA: var_148 = var_24
  loc_004B83B0: GoTo loc_004B83BC
  loc_004B83B2: var_148 = 0
  loc_004B83BC: var_4 = &H2F
  loc_004B83D0: Me.Caption = var_44
  loc_004B83D5: var_F4 = var_24
  loc_004B83E2: If var_44 >= 0 Then GoTo loc_004B8404
  loc_004B83FC: var_14C = var_24
  loc_004B8402: GoTo loc_004B840E
  loc_004B8404: var_14C = 0
  loc_004B840E: 
  loc_004B8411: var_F8 = var_44
  loc_004B8417: var_A4 = "Dt"
  loc_004B8421: var_AC = 8
  loc_004B846D: Me.var_48 = Forms
  loc_004B8472: var_FC = var_44
  loc_004B847F: If var_44 >= 0 Then GoTo loc_004B84A4
  loc_004B849C: var_150 = var_44
  loc_004B84A2: GoTo loc_004B84AE
  loc_004B84A4: var_150 = 0
  loc_004B84AE: 
  loc_004B84B1: var_100 = var_48
  loc_004B84CA: call Me.SaveProp(var_58, var_44, 00419D9Ch, 00000028h, var_24, 00419CCCh, 00000054h, var_24)
  loc_004B84CF: var_104 = Me.SaveProp(var_58, var_44, 00419D9Ch, 00000028h, var_24, 00419CCCh, 00000054h, var_24)
  loc_004B84DC: If Me.SaveProp(var_58, var_44, 00419D9Ch, 00000028h, var_24, 00419CCCh, 00000054h, var_24) >= 0 Then GoTo loc_004B8501
  loc_004B84F9: var_154 = var_48
  loc_004B84FF: GoTo loc_004B850B
  loc_004B8501: var_154 = 0
  loc_004B850B: 
  loc_004B850F: call __vbaDateVar(var_58, var_48, 00419CDCh, 00000034h)
  loc_004B8515: fstp real8 ptr var_34
  loc_004B8534: GoTo loc_004B854E
  loc_004B8536: var_4 = &H33
  loc_004B8543: var_34 = &H4DC284
  loc_004B854B: var_30 = 4DC288h
  loc_004B854E: var_4 = &H39
  loc_004B855E: If word ptr [ecx+34h] = 0 Then GoTo loc_004B8570
  loc_004B8563: fcomp real8 ptr [004DC284h] ; 
  loc_004B8570: 
  loc_004B8594: fcomp real8 ptr [004DC284h] ; 
  loc_004B859F: If Err.Number = 0 Then GoTo loc_004B8953
  loc_004B85A5: var_4 = &H3B
  loc_004B85B5: If word ptr [edx+34h] <> 0 Then GoTo loc_004B85E3
  loc_004B85B7: var_4 = &H3C
  loc_004B85C3: Var_Ret_3 = 00000002h
  loc_004B85C9: var_E0 = Var_Ret_3
  loc_004B85DE: Proc_004A3230(Var_Ret_3, Me, Var_Ret_3)
  loc_004B85E3: var_4 = &H3F
  loc_004B85F3: frmSorteioRandomico.Proc_15_46_4D6DA0(Me, Me)
  loc_004B860C: var_BC = &H4007
  loc_004B8616: var_A4 = &H4DC284
  loc_004B8620: var_AC = &H4007
  loc_004B8645: call DateDiff(var_58, 0041D2BCh, &H4007, &H8002, 00000001h, 00000001h, Var_Ret_3)
  loc_004B864B: var_C4 = &H1E
  loc_004B8655: var_CC = &H8002
  loc_004B866A: Var_Ret_4 = (var_58 > &H4007)
  loc_004B8670: var_F4 = Var_Ret_4
  loc_004B8689: If var_44 = 0 Then GoTo loc_004B8915
  loc_004B869F: Call frmSorteioRandomico.)
  loc_004B86B2: If var_44 >= 0 Then GoTo loc_004B86D7
  loc_004B86D5: GoTo loc_004B86E1
  loc_004B86D7: var_158 = 0
  loc_004B86E1: var_4 = &H45
  loc_004B86E8: Proc_004A1DE0(Call frmSorteioRandomico.), var_44, Me)
  loc_004B86ED: var_F0 = &H0000000300905A4D&H
  loc_004B86FF: var_BC = &H4007
  loc_004B8718: var_4C = var_EC
  loc_004B871B: var_58 = 7
  loc_004B873A: call DateDiff(var_68, 0041D2BCh, 7, &H8002, 00000001h, 00000001h, Me, 0041970Ch, 00000730h)
  loc_004B8740: var_C4 = &H14
  loc_004B874A: var_CC = &H8002
  loc_004B875F: Var_Ret_5 = (var_68 > &H4007)
  loc_004B8765: var_F4 = Var_Ret_5
  loc_004B8788: If var_44 = 0 Then GoTo loc_004B8903
  loc_004B878E: var_4 = &H47
  loc_004B87AE: var_15C = &H4DC0A8
  loc_004B87B8: GoTo loc_004B87C4
  loc_004B87BA: var_15C = &H4DC0A8
  loc_004B87C4: 
  loc_004B87CC: var_F4 = &H4DC0A8
  loc_004B87D2: var_50 = 80020004h
  loc_004B87D9: var_58 = 10
  loc_004B87E3: call __vbaFreeVarg
  loc_004B87FF: ReDim var_9C(0 To 0)
  loc_004B8814: var_AC = &H4007
  loc_004B882C: ecx = ecx - eax+14h
  loc_004B882F: shl ecx, 04h
  loc_004B883B: ecx-eax+14h = ecx-eax+14h + eax+0Ch
  loc_004B883D: call __vbaVarZero
  loc_004B884A: Proc_004AE990(__vbaVarZero, &H4007, var_9C)
  loc_004B8863: call Erase(00000000h, var_9C, var_9C)
  loc_004B8887: var_40 = "UPDATE Rodada_Config SET Dt_ProxTurno =" & Proc_004AE990(__vbaVarZero, &H4007, var_9C)
  loc_004B889D: Unknown_VTable_Call[ecx+40h]
  loc_004B88AF: If var_44 >= 0 Then GoTo loc_004B88D4
  loc_004B88CC: var_160 = var_44
  loc_004B88D2: GoTo loc_004B88DE
  loc_004B88D4: var_160 = 0
  loc_004B88DE: 
  loc_004B8903: var_4 = &H4B
  loc_004B8913: GoTo loc_004B8953
  loc_004B8915: var_4 = &H4D
  loc_004B8925: If word ptr [edx+34h] <> 0 Then GoTo loc_004B8953
  loc_004B8927: var_4 = &H4F
  loc_004B8933: Var_Ret_6 = 00000005h
  loc_004B8939: var_E0 = Var_Ret_6
  loc_004B894E: Proc_004A3230(Var_Ret_6, Me, Var_Ret_3)
  loc_004B8953: var_4 = &H55
  loc_004B896E: Set var_44 = Me
  loc_004B8974: var_F4 = var_44
  loc_004B898B: tmrHora.Enabled = True
  loc_004B8990: var_F8 = var_44
  loc_004B899D: If var_44 >= 0 Then GoTo loc_004B89C2
  loc_004B89BA: var_164 = var_44
  loc_004B89C0: GoTo loc_004B89CC
  loc_004B89C2: var_164 = 0
  loc_004B89CC: 
  loc_004B89D5: GoTo loc_004B8BE0
  loc_004B89DA: var_4 = &H58
  loc_004B89E9: var_40 = "tmrHora_Timer"
  loc_004B89F7: var_3C = "frmSorteioRandomico"
  loc_004B8A05: Proc_004D89D0(var_40, edx, var_3C)
  loc_004B8A0A: var_108 = Proc_004D89D0(var_40, edx, var_3C)
  loc_004B8A29: var_168 = Proc_004D89D0(var_40, edx, var_3C)
  loc_004B8A36: If Proc_004D89D0(var_40, edx, var_3C) = 0 Then GoTo loc_004B8A5C
  loc_004B8A3F: If Proc_004D89D0(var_40, edx, var_3C) = 0 Then GoTo loc_004B8BC0
  loc_004B8A4C: If Proc_004D89D0(var_40, edx, var_3C) = 0 Then GoTo loc_004B8BD1
  loc_004B8A63: call Err(0042050Ch, 0000005Ch, Me, Me)
  loc_004B8A6E: Set var_48 = Err(0042050Ch, 0000005Ch, Me, Me)
  loc_004B8A74: var_FC = var_48
  loc_004B8A7A: var_80 = 80020004h
  loc_004B8A81: var_88 = 10
  loc_004B8A8B: var_70 = 80020004h
  loc_004B8A92: var_78 = 10
  loc_004B8A99: var_60 = 80020004h
  loc_004B8AA0: var_68 = 10
  loc_004B8AA7: var_50 = 80020004h
  loc_004B8AAE: var_58 = 10
  loc_004B8AB5: call Err
  loc_004B8AC0: Set var_44 = Err
  loc_004B8AC6: var_F4 = var_44
  loc_004B8AE2: Me.%x3 = PropBag.ReadProperty(var_E8, %x2)
  loc_004B8AE7: var_F8 = var_44
  loc_004B8AF4: If var_44 >= 0 Then GoTo loc_004B8B19
  loc_004B8B11: var_16C = var_44
  loc_004B8B17: GoTo loc_004B8B23
  loc_004B8B19: var_16C = 0
  loc_004B8B23: 
  loc_004B8B4C: Me = var_E8
  loc_004B8B51: var_100 = var_44
  loc_004B8B5E: If var_48 >= 0 Then GoTo loc_004B8B83
  loc_004B8B7B: var_170 = var_44
  loc_004B8B81: GoTo loc_004B8B8D
  loc_004B8B83: var_170 = 0
  loc_004B8B8D: 
  loc_004B8BBE: GoTo loc_004B8BE0
  loc_004B8BC0: var_4 = &H5C
  loc_004B8BC9: Resume
  loc_004B8BCF: GoTo loc_004B8BE0
  loc_004B8BDA: Resume
  loc_004B8BE0: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_44, 004188D4h, 00000044h, 7, var_44, 004188D4h)
  loc_004B8BEC: GoTo loc_004B8C49
  loc_004B8C48: Exit Sub
  loc_004B8C49: 
End Sub

Private Sub tmrRelogio_Timer() '4B7730
  Dim var_2C As Variant
  Dim var_30 As Me
  loc_004B7759: var_14 = &H408480
  loc_004B7772: var_C = 0
  loc_004B7785: var_4 = 1
  loc_004B778C: var_4 = 2
  loc_004B7795: On Error Resume Next
  loc_004B779B: var_4 = 4
  loc_004B77B6: Set var_2C = var_2C
  loc_004B77BC: var_B8 = var_2C
  loc_004B77D3: tmrRelogio.Enabled = False
  loc_004B77D8: var_BC = var_2C
  loc_004B77E5: If var_2C >= 0 Then GoTo loc_004B780A
  loc_004B7802: var_E0 = var_2C
  loc_004B7808: GoTo loc_004B7814
  loc_004B780A: var_E0 = 0
  loc_004B7814: 
  loc_004B781D: var_4 = 6
  loc_004B7824: var_78 = &H4DC284
  loc_004B782B: var_80 = &H4007
  loc_004B7850: call __vbaDateVar(DateAdd(4294972, 0, "MZê"), &H4007, var_2C, 0042050Ch, 0000005Ch, Me, Me, Me, Me)
  loc_004B7865: var_4 = 8
  loc_004B7880: Set var_2C = var_2C
  loc_004B7886: var_B8 = var_2C
  loc_004B788C: var_88 = "HH:MM:SS"
  loc_004B7896: var_90 = 8
  loc_004B78AF: var_78 = &H4DC284
  loc_004B78B6: var_80 = &H4007
  loc_004B78EA: txtDt_Atual.Text = Format$(&H4007, 8)
  loc_004B78F2: var_BC = var_2C
  loc_004B78FF: If var_2C >= 0 Then GoTo loc_004B7927
  loc_004B791F: var_E4 = var_2C
  loc_004B7925: GoTo loc_004B7931
  loc_004B7927: var_E4 = 0
  loc_004B7931: 
  loc_004B794C: var_4 = 10
  loc_004B7967: Set var_2C = Me
  loc_004B796D: var_B8 = var_2C
  loc_004B7984: tmrRelogio.Enabled = True
  loc_004B7989: var_BC = var_2C
  loc_004B7996: If var_2C >= 0 Then GoTo loc_004B79BB
  loc_004B79B3: var_E8 = var_2C
  loc_004B79B9: GoTo loc_004B79C5
  loc_004B79BB: var_E8 = 0
  loc_004B79C5: 
  loc_004B79CE: GoTo loc_004B7BD0
  loc_004B79D3: var_4 = 13
  loc_004B79E2: var_28 = "tmrRelogio_Timer"
  loc_004B79F0: var_24 = "frmSorteioRandomico"
  loc_004B79FE: Proc_004D89D0(var_24, var_24, var_28)
  loc_004B7A03: var_C8 = Proc_004D89D0(var_24, var_24, var_28)
  loc_004B7A22: var_EC = Proc_004D89D0(var_24, var_24, var_28)
  loc_004B7A2F: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004B7A55
  loc_004B7A38: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004B7BB0
  loc_004B7A45: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004B7BC1
  loc_004B7A5C: call Err(0042050Ch, 0000005Ch, Me, var_2C)
  loc_004B7A67: Set var_30 = Err(0042050Ch, 0000005Ch, Me, var_2C)
  loc_004B7A6D: var_C0 = var_30
  loc_004B7A73: var_68 = 80020004h
  loc_004B7A7A: var_70 = 10
  loc_004B7A81: var_58 = 80020004h
  loc_004B7A88: var_60 = 10
  loc_004B7A8F: var_48 = 80020004h
  loc_004B7A96: var_50 = 10
  loc_004B7A9D: var_38 = 80020004h
  loc_004B7AA4: var_40 = 10
  loc_004B7AAB: call Err
  loc_004B7AB6: Set var_2C = Err
  loc_004B7ABC: var_B8 = var_2C
  loc_004B7AD8: Me.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_004B7ADD: var_BC = var_2C
  loc_004B7AEA: If var_2C >= 0 Then GoTo loc_004B7B0F
  loc_004B7B07: var_F0 = var_2C
  loc_004B7B0D: GoTo loc_004B7B19
  loc_004B7B0F: var_F0 = 0
  loc_004B7B19: 
  loc_004B7B3F: Me = var_B4
  loc_004B7B44: var_C4 = var_30
  loc_004B7B51: If var_30 >= 0 Then GoTo loc_004B7B76
  loc_004B7B6E: var_F4 = var_30
  loc_004B7B74: GoTo loc_004B7B80
  loc_004B7B76: var_F4 = 0
  loc_004B7B80: 
  loc_004B7BAE: GoTo loc_004B7BD0
  loc_004B7BB0: var_4 = &H11
  loc_004B7BB9: Resume
  loc_004B7BBF: GoTo loc_004B7BD0
  loc_004B7BC1: var_4 = &H13
  loc_004B7BCA: Resume
  loc_004B7BD0: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_004B7BDC: GoTo loc_004B7C20
  loc_004B7C1F: Exit Sub
  loc_004B7C20: Exit Sub
End Sub

Private Sub tmrSorteio_Timer() '4B9E10
  Dim var_38 As Variant
  Dim var_3C As Me
  loc_004B9E39: var_14 = &H408A60
  loc_004B9E52: var_C = 0
  loc_004B9E65: var_4 = 1
  loc_004B9E6C: var_4 = 2
  loc_004B9E75: On Error Resume Next
  loc_004B9E7B: var_4 = 5
  loc_004B9E88: var_2C = &H4DC284
  loc_004B9E90: var_28 = 4DC288h
  loc_004B9E93: var_4 = 7
  loc_004B9EA5: If Me.WindowState = %x1 < 0 Then GoTo loc_004BA008
  loc_004B9EAB: var_4 = 9
  loc_004B9EC6: Set var_38 = var_38
  loc_004B9ECC: var_CC = var_38
  loc_004B9EE3: tmrSorteio.Enabled = False
  loc_004B9EE8: var_D0 = var_38
  loc_004B9EF5: If var_38 >= 0 Then GoTo loc_004B9F1A
  loc_004B9F12: var_F4 = var_38
  loc_004B9F18: GoTo loc_004B9F24
  loc_004B9F1A: var_F4 = 0
  loc_004B9F24: 
  loc_004B9F2D: var_4 = 11
  loc_004B9F3D: var_4 = 13
  loc_004B9F4D: If word ptr [eax+6Ch] = 0 Then GoTo loc_004B9F54
  loc_004B9F4F: GoTo loc_004BA144
  loc_004B9F54: var_4 = &H13
  loc_004B9F7B: frmSorteioRandomico.Proc_15_19_4BA3C0(Me, var_C0, var_C4, 0042050Ch, 0000005Ch)
  loc_004B9F81: var_4 = &H15
  loc_004B9F9C: Set var_38 = Me
  loc_004B9FA2: var_CC = var_38
  loc_004B9FB9: tmrIniSorteio.Enabled = True
  loc_004B9FBE: var_D0 = var_38
  loc_004B9FCB: If var_38 >= 0 Then GoTo loc_004B9FF0
  loc_004B9FE8: var_F8 = var_38
  loc_004B9FEE: GoTo loc_004B9FFA
  loc_004B9FF0: var_F8 = 0
  loc_004B9FFA: 
  loc_004BA003: GoTo loc_004BA129
  loc_004BA008: var_4 = &H19
  loc_004BA023: Set var_38 = Me
  loc_004BA029: var_CC = var_38
  loc_004BA043: Unknown_VTable_Call[eax+54h]
  loc_004BA055: If var_38 >= 0 Then GoTo loc_004BA07A
  loc_004BA072: var_FC = var_38
  loc_004BA078: GoTo loc_004BA084
  loc_004BA07A: var_FC = 0
  loc_004BA084: 
  loc_004BA08D: var_4 = &H1B
  loc_004BA0A8: Set var_38 = Me
  loc_004BA0AE: var_CC = var_38
  loc_004BA0C3: Unknown_VTable_Call[eax+000001C8h]
  loc_004BA0D8: If var_38 >= 0 Then GoTo loc_004BA100
  loc_004BA0F8: var_100 = var_38
  loc_004BA0FE: GoTo loc_004BA10A
  loc_004BA100: var_100 = 0
  loc_004BA10A: 
  loc_004BA113: var_4 = &H1D
  loc_004BA123: frmSorteioRandomico.Proc_15_38_4D0750(Me, var_38, 00419F6Ch, 000001C8h, var_38)
  loc_004BA129: var_4 = &H21
  loc_004BA144: GoTo loc_004BA346
  loc_004BA149: var_4 = &H26
  loc_004BA158: var_34 = "tmrSorteio_Timer"
  loc_004BA166: var_30 = "frmSorteioRandomico"
  loc_004BA174: Proc_004D89D0(var_30, var_30, var_34)
  loc_004BA179: var_DC = Proc_004D89D0(var_30, var_30, var_34)
  loc_004BA198: var_104 = Proc_004D89D0(var_30, var_30, var_34)
  loc_004BA1A5: If Proc_004D89D0(var_30, var_30, var_34) = 0 Then GoTo loc_004BA1CB
  loc_004BA1AE: If Proc_004D89D0(var_30, var_30, var_34) = 0 Then GoTo loc_004BA326
  loc_004BA1BB: If Proc_004D89D0(var_30, var_30, var_34) = 0 Then GoTo loc_004BA337
  loc_004BA1D2: call Err(var_38, 00419F6Ch, 00000054h)
  loc_004BA1DD: Set var_3C = Err(var_38, 00419F6Ch, 00000054h)
  loc_004BA1E3: var_D4 = var_3C
  loc_004BA1E9: var_74 = 80020004h
  loc_004BA1F0: var_7C = 10
  loc_004BA1F7: var_64 = 80020004h
  loc_004BA1FE: var_6C = 10
  loc_004BA205: var_54 = 80020004h
  loc_004BA20C: var_5C = 10
  loc_004BA213: var_44 = 80020004h
  loc_004BA21A: var_4C = 10
  loc_004BA221: call Err
  loc_004BA22C: Set var_38 = Err
  loc_004BA232: var_CC = var_38
  loc_004BA24E: var_C8 = lblAviso.Backdrop
  loc_004BA253: var_D0 = var_C8
  loc_004BA260: If var_38 >= 0 Then GoTo loc_004BA285
  loc_004BA27D: var_108 = var_38
  loc_004BA283: GoTo loc_004BA28F
  loc_004BA285: var_108 = 0
  loc_004BA28F: 
  loc_004BA2B5: Me = var_C8
  loc_004BA2BA: var_D8 = var_3C
  loc_004BA2C7: If var_3C >= 0 Then GoTo loc_004BA2EC
  loc_004BA2E4: var_10C = var_3C
  loc_004BA2EA: GoTo loc_004BA2F6
  loc_004BA2EC: var_10C = 0
  loc_004BA2F6: 
  loc_004BA324: GoTo loc_004BA346
  loc_004BA326: var_4 = &H2A
  loc_004BA32F: Resume
  loc_004BA335: GoTo loc_004BA346
  loc_004BA337: var_4 = &H2C
  loc_004BA340: Resume
  loc_004BA346: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_3C, 004188D4h, 00000044h, 10, var_3C, 004188D4h)
  loc_004BA352: GoTo loc_004BA396
  loc_004BA395: Exit Sub
  loc_004BA396: Exit Sub
End Sub

Private Sub tmrIniSorteio_Timer() '4B8C80
  Dim var_48 As Variant
  Dim var_4C As Me
  Dim var_50 As Me
  loc_004B8CA9: var_14 = &H4087C0
  loc_004B8CC2: var_C = 0
  loc_004B8CD5: var_4 = 1
  loc_004B8CDC: var_4 = 2
  loc_004B8CE5: On Error Resume Next
  loc_004B8CEB: var_4 = 4
  loc_004B8D06: Set var_48 = var_48
  loc_004B8D0C: var_100 = var_48
  loc_004B8D23: tmrIniSorteio.Enabled = False
  loc_004B8D28: var_104 = var_48
  loc_004B8D35: If var_48 >= 0 Then GoTo loc_004B8D5A
  loc_004B8D52: var_134 = var_48
  loc_004B8D58: GoTo loc_004B8D64
  loc_004B8D5A: var_134 = 0
  loc_004B8D64: 
  loc_004B8D6D: var_4 = 6
  loc_004B8D7D: If word ptr [edx+36h] <> 0 Then GoTo loc_004B8D84
  loc_004B8D7F: GoTo loc_004B9B6B
  loc_004B8D84: var_4 = 13
  loc_004B8D97: var_C0 = &H4007
  loc_004B8DA1: var_A8 = &H4DC284
  loc_004B8DAB: var_B0 = &H4007
  loc_004B8DD0: call DateDiff(var_60, 0041893Ch, &H4007, &H4007, 00000001h, 00000001h, 0042050Ch, 0000005Ch, Me)
  loc_004B8DDA: Var_Ret_1 = CLng(var_60)
  loc_004B8DE0: var_2C = Var_Ret_1
  loc_004B8DEC: var_4 = 16
  loc_004B8DFC: idiv ecx
  loc_004B8E00: Var_Ret_2 = Var_Ret_1
  loc_004B8E06: var_30 = Var_Ret_2
  loc_004B8E0A: var_4 = &H12
  loc_004B8E1A: idiv ecx
  loc_004B8E1E: Var_Ret_3 = var_60
  loc_004B8E24: var_28 = Var_Ret_3
  loc_004B8E28: var_4 = &H14
  loc_004B8E3B: var_A8 = Var_Ret_2
  loc_004B8E41: var_B0 = &H4002
  loc_004B8E5D: Proc_004ADD10(var_F4, var_60, &H4007)
  loc_004B8E62: var_B8 = &H420C7C
  loc_004B8E6C: var_C0 = 8
  loc_004B8E82: var_C8 = Var_Ret_3
  loc_004B8E88: var_D0 = &H4002
  loc_004B8EA4: Proc_004ADD10(var_80, &H4002, var_F8)
  loc_004B8ECA: var_90 = var_60 & Var_Ret_3 & Var_Ret_3
  loc_004B8ED1: var_80 = var_90
  loc_004B8F00: var_4 = &H17
  loc_004B8F0D: var_38 = &H4DC284
  loc_004B8F16: var_34 = &H4DC288
  loc_004B8F2C: var_C0 = &H4007
  loc_004B8F3F: var_B0 = &H4007
  loc_004B8F64: call DateDiff(var_60, 0041893Ch, &H4007, &H4007, 00000001h, 00000001h, var_90, var_90, var_80)
  loc_004B8F6A: var_C8 = 1
  loc_004B8F74: var_D0 = &H8002
  loc_004B8F89: Var_Ret_4 = (var_60 < &H4002)
  loc_004B8F8F: var_100 = Var_Ret_4
  loc_004B8FA8: If var_48 = 0 Then GoTo loc_004B9946
  loc_004B8FAE: var_4 = &H1B
  loc_004B8FBE: If word ptr [edx+3Ah] = 0 Then GoTo loc_004B8FD0
  loc_004B8FC0: var_4 = &H1C
  loc_004B8FD0: var_4 = &H1F
  loc_004B8FE9: var_4 = &H21
  loc_004B8FF9: var_B0 = &H4007
  loc_004B901A: var_60 = DateAdd(4294972, 0, "MZê")
  loc_004B9024: call __vbaDateVar(var_60, &H4007)
  loc_004B9039: var_4 = &H23
  loc_004B9040: Proc_004A8C20(__vbaDateVar(var_60, &H4007), var_60, var_60)
  loc_004B904A: Set var_48 = Proc_004A8C20(__vbaDateVar(var_60, &H4007), var_60, var_60)
  loc_004B9050: var_100 = var_48
  loc_004B9069: Me.Caption = var_4C
  loc_004B906E: var_104 = var_48
  loc_004B907B: If var_48 >= 0 Then GoTo loc_004B90A0
  loc_004B9098: var_138 = var_48
  loc_004B909E: GoTo loc_004B90AA
  loc_004B90A0: var_138 = 0
  loc_004B90AA: 
  loc_004B90AD: var_108 = var_4C
  loc_004B90B3: var_A8 = "Qt"
  loc_004B90BD: var_B0 = 8
  loc_004B9109: Me.var_50 = Forms
  loc_004B910E: var_10C = var_4C
  loc_004B911B: If var_4C >= 0 Then GoTo loc_004B9140
  loc_004B9138: var_13C = var_4C
  loc_004B913E: GoTo loc_004B914A
  loc_004B9140: var_13C = 0
  loc_004B914A: 
  loc_004B914D: var_110 = var_50
  loc_004B9166: call Me.SaveProp(var_60, var_4C, 00419D9Ch, 00000028h, var_48, 00419CCCh, 00000054h)
  loc_004B916B: var_114 = Me.SaveProp(var_60, var_4C, 00419D9Ch, 00000028h, var_48, 00419CCCh, 00000054h)
  loc_004B9178: If Me.SaveProp(var_60, var_4C, 00419D9Ch, 00000028h, var_48, 00419CCCh, 00000054h) >= 0 Then GoTo loc_004B919D
  loc_004B9195: var_140 = var_50
  loc_004B919B: GoTo loc_004B91A7
  loc_004B919D: var_140 = 0
  loc_004B91A7: var_B8 = 2
  loc_004B91B1: var_C0 = &H8002
  loc_004B91C6: Var_Ret_5 = (var_60 < &H4007)
  loc_004B91CC: var_118 = Var_Ret_5
  loc_004B91FC: If Var_Ret_5 = 0 Then GoTo loc_004B95C6
  loc_004B9202: var_4 = &H25
  loc_004B9212: Call frmSorteioRandomico.AtuInfoRodada
  loc_004B9225: If var_48 >= 0 Then GoTo loc_004B924A
  loc_004B9242: var_144 = var_48
  loc_004B9248: GoTo loc_004B9254
  loc_004B924A: var_144 = 0
  loc_004B9254: var_4 = &H27
  loc_004B926F: Set var_48 = Me
  loc_004B9275: var_100 = var_48
  loc_004B927B: var_C8 = "O sorteio previsto para"
  loc_004B9285: var_D0 = 8
  loc_004B928F: var_B8 = "hh:mm:ss"
  loc_004B9299: var_C0 = 8
  loc_004B92BB: var_B0 = &H4007
  loc_004B92D8: var_70 = Format(&H4007, &H4007)
  loc_004B92DE: var_D8 = "n„o foi realizado."
  loc_004B92E8: var_E0 = 8
  loc_004B9316: var_90 = &H4002 & "n„o foi realizado." & "n„o foi realizado."
  loc_004B9321: var_40 = CStr(var_90)
  loc_004B9337: Unknown_VTable_Call[ecx+54h]
  loc_004B9349: If var_48 >= 0 Then GoTo loc_004B936E
  loc_004B9366: var_148 = var_48
  loc_004B936C: GoTo loc_004B9378
  loc_004B936E: var_148 = 0
  loc_004B9378: 
  loc_004B93A8: var_4 = &H29
  loc_004B93C3: Set var_48 = Me
  loc_004B93C9: var_100 = var_48
  loc_004B93E0: tmrIniSorteio.Enabled = True
  loc_004B93E5: var_104 = var_48
  loc_004B93F2: If var_48 >= 0 Then GoTo loc_004B9417
  loc_004B940F: var_14C = var_48
  loc_004B9415: GoTo loc_004B9421
  loc_004B9417: var_14C = 0
  loc_004B9421: 
  loc_004B942A: var_4 = &H2B
  loc_004B944A: var_150 = &H4DC0A8
  loc_004B9454: GoTo loc_004B9460
  loc_004B9456: var_150 = &H4DC0A8
  loc_004B9460: 
  loc_004B9468: var_100 = &H4DC0A8
  loc_004B946E: var_58 = 80020004h
  loc_004B9475: var_60 = 10
  loc_004B947F: call __vbaFreeVarg(0042050Ch, 0000005Ch, Me, var_90, var_48, 00419F6Ch, 00419F6Ch, 00419F6Ch)
  loc_004B949B: call __vbaStrI4(ecx+70h, "UPDATE Rodadas SET Fl_Interrompida = -1 WHERE ID_Rodada =", 10, FFFFFFFFh, var_48)
  loc_004B94CE: Unknown_VTable_Call[ecx+40h]
  loc_004B94E0: If var_48 >= 0 Then GoTo loc_004B9505
  loc_004B94FD: var_154 = var_48
  loc_004B9503: GoTo loc_004B950F
  loc_004B9505: var_154 = 0
  loc_004B950F: 
  loc_004B9534: var_4 = &H2D
  loc_004B9540: Var_Ret_6 = 00000002h
  loc_004B9546: var_F4 = Var_Ret_6
  loc_004B9558: Proc_004A3230(Var_Ret_6, &H4DC284, Var_Ret_6)
  loc_004B956D: frmSorteioRandomico.Proc_15_46_4D6DA0(Me, &H4DC284, Var_Ret_6, var_48)
  loc_004B9573: var_4 = &H31
  loc_004B959A: frmSorteioRandomico.Proc_15_19_4BA3C0(Me, Var_Ret_6, var_F8, 00418F44h)
  loc_004B95A9: If word ptr var_F8 = 0 Then GoTo loc_004B95C1
  loc_004B95AB: var_4 = &H33
  loc_004B95BB: frmSorteioRandomico.Proc_15_22_4BE0F0(Me, 00000040h)
  loc_004B95C1: GoTo loc_004B9B6B
  loc_004B95C6: var_4 = &H3B
  loc_004B95E1: Set var_48 = Me
  loc_004B95E7: var_100 = var_48
  loc_004B95FE: tmrIniSorteio.Enabled = False
  loc_004B9603: var_104 = var_48
  loc_004B9610: If var_48 >= 0 Then GoTo loc_004B9635
  loc_004B962D: var_158 = var_48
  loc_004B9633: GoTo loc_004B963F
  loc_004B9635: var_158 = 0
  loc_004B963F: 
  loc_004B9648: var_4 = &H3D
  loc_004B9658: var_4 = &H3F
  loc_004B965F: var_A8 = FFFFFFFFh
  loc_004B9669: var_B0 = 11
  loc_004B96C2: Me.AutoSize
  loc_004B96D1: var_4 = &H41
  loc_004B96D8: var_A8 = FFFFFFFFh
  loc_004B96E2: var_B0 = 11
  loc_004B9734: Set var_48 = var_48
  loc_004B973B: var_48.AutoSize
  loc_004B9756: Var_Ret_7 = 00000003h
  loc_004B975C: var_F4 = Var_Ret_7
  loc_004B9771: Proc_004A3230(Var_Ret_6, var_48, Me)
  loc_004B9786: frmSorteioRandomico.Proc_15_35_4CD2C0(Me, Me, Var_Ret_6, var_48, 0042050Ch)
  loc_004B978C: var_4 = &H47
  loc_004B979C: frmSorteioRandomico.Proc_15_45_4D64C0(Me, 0000005Ch, Me)
  loc_004B97B2: frmSorteioRandomico.Proc_15_36_4CDC20(Me, %StkVar2 & __vbaStrI4(ecx+70h, "UPDATE Rodadas SET Fl_Interrompida = -1 WHERE ID_Rodada =", 10, FFFFFFFFh, var_48))
  loc_004B97B8: var_4 = &H4B
  loc_004B97D3: Set var_48 = var_48
  loc_004B97D9: var_100 = var_48
  loc_004B97F0: tmrSorteio.Enabled = True
  loc_004B97F5: var_104 = var_48
  loc_004B9802: If var_48 >= 0 Then GoTo loc_004B9827
  loc_004B981F: var_15C = var_48
  loc_004B9825: GoTo loc_004B9831
  loc_004B9827: var_15C = 0
  loc_004B9831: 
  loc_004B983A: var_4 = &H4D
  loc_004B9855: Set var_48 = var_48
  loc_004B985B: var_100 = var_48
  loc_004B9861: var_B8 = "Rodada N∫"
  loc_004B986B: var_C0 = 8
  loc_004B988A: var_B0 = &H4002
  loc_004B98A6: Proc_004ADD10(10, &H4007, Var_Ret_6)
  loc_004B98C5: var_40 = CStr(&H4007 & Me)
  loc_004B98DB: Unknown_VTable_Call[eax+54h]
  loc_004B98ED: If var_48 >= 0 Then GoTo loc_004B9912
  loc_004B990A: var_160 = var_48
  loc_004B9910: GoTo loc_004B991C
  loc_004B9912: var_160 = 0
  loc_004B991C: 
  loc_004B9941: GoTo loc_004B9B6B
  loc_004B9946: var_4 = &H51
  loc_004B9961: Set var_48 = Me
  loc_004B9967: var_100 = var_48
  loc_004B996D: var_B8 = "Rodada N∫"
  loc_004B9977: var_C0 = 8
  loc_004B9996: var_B0 = &H4002
  loc_004B99B2: Proc_004ADD10(&H4007, Var_Ret_6, 10)
  loc_004B99B7: var_C8 = &H420D64
  loc_004B99C1: var_D0 = 8
  loc_004B99CE: var_D8 = &H4002 & "n„o foi realizado."
  loc_004B99D4: var_E0 = 8
  loc_004B99DE: var_E8 = "p/o inÌcio do sorteio"
  loc_004B99E8: var_F0 = 8
  loc_004B9A01: var_70 = &H4007 & "p/o inÌcio do sorteio"
  loc_004B9A48: var_40 = CStr(var_70 & "p/o inÌcio do sorteio" & "p/o inÌcio do sorteio" & "p/o inÌcio do sorteio")
  loc_004B9A5E: Unknown_VTable_Call[edx+54h]
  loc_004B9A70: If var_48 >= 0 Then GoTo loc_004B9A95
  loc_004B9A93: GoTo loc_004B9A9F
  loc_004B9A95: var_164 = 0
  loc_004B9A9F: 
  loc_004B9AD6: var_4 = &H53
  loc_004B9AE4: Proc_004AB930(var_70, Me, 10)
  loc_004B9AE9: var_4 = &H56
  loc_004B9B04: Set var_48 = Me
  loc_004B9B0A: var_100 = var_48
  loc_004B9B21: tmrIniSorteio.Enabled = True
  loc_004B9B26: var_104 = var_48
  loc_004B9B33: If var_48 >= 0 Then GoTo loc_004B9B58
  loc_004B9B50: var_168 = var_48
  loc_004B9B56: GoTo loc_004B9B62
  loc_004B9B58: var_168 = 0
  loc_004B9B62: 
  loc_004B9B6B: GoTo loc_004B9D79
  loc_004B9B70: var_4 = &H5D
  loc_004B9B7F: var_44 = "tmrIniSorteio_Timer"
  loc_004B9B8D: var_40 = "frmSorteioRandomico"
  loc_004B9B9B: Proc_004D89D0(var_44, edx, var_40)
  loc_004B9BA0: var_11C = Proc_004D89D0(var_44, edx, var_40)
  loc_004B9BBF: var_16C = Proc_004D89D0(var_44, edx, var_40)
  loc_004B9BCC: If Proc_004D89D0(var_44, edx, var_40) = 0 Then GoTo loc_004B9BF2
  loc_004B9BD5: If Proc_004D89D0(var_44, edx, var_40) = 0 Then GoTo loc_004B9D59
  loc_004B9BE2: If Proc_004D89D0(var_44, edx, var_40) = 0 Then GoTo loc_004B9D6A
  loc_004B9BF9: call Err(0042050Ch, 0000005Ch, Me, Me)
  loc_004B9C04: Set var_4C = Err(0042050Ch, 0000005Ch, Me, Me)
  loc_004B9C0A: var_108 = var_4C
  loc_004B9C10: var_88 = 80020004h
  loc_004B9C1A: var_90 = 10
  loc_004B9C24: var_78 = 80020004h
  loc_004B9C2B: var_80 = 10
  loc_004B9C32: var_68 = 80020004h
  loc_004B9C39: var_70 = 10
  loc_004B9C40: var_58 = 80020004h
  loc_004B9C47: var_60 = 10
  loc_004B9C4E: call Err
  loc_004B9C59: Set var_48 = Err
  loc_004B9C5F: var_100 = var_48
  loc_004B9C7B: Me.%x3 = PropBag.ReadProperty(var_FC, %x2)
  loc_004B9C80: var_104 = var_48
  loc_004B9C8D: If var_48 >= 0 Then GoTo loc_004B9CB2
  loc_004B9CAA: var_170 = var_48
  loc_004B9CB0: GoTo loc_004B9CBC
  loc_004B9CB2: var_170 = 0
  loc_004B9CBC: 
  loc_004B9CE5: Me = var_FC
  loc_004B9CEA: var_10C = var_4C
  loc_004B9CF7: If var_4C >= 0 Then GoTo loc_004B9D1C
  loc_004B9D14: var_174 = var_4C
  loc_004B9D1A: GoTo loc_004B9D26
  loc_004B9D1C: var_174 = 0
  loc_004B9D26: 
  loc_004B9D57: GoTo loc_004B9D79
  loc_004B9D59: var_4 = &H61
  loc_004B9D62: Resume
  loc_004B9D68: GoTo loc_004B9D79
  loc_004B9D73: Resume
  loc_004B9D79: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_4C, 004188D4h, 00000044h, 10, var_4C, 004188D4h)
  loc_004B9D85: GoTo loc_004B9DD7
  loc_004B9DD6: Exit Sub
  loc_004B9DD7: 
End Sub

Private Sub cboProgramacao_UnknownEvent_C '4AFC20
  Dim var_D0 As Me
  loc_004AFC49: var_14 = &H407478
  loc_004AFC62: var_C = 0
  loc_004AFC75: var_4 = 1
  loc_004AFC7C: var_4 = 2
  loc_004AFC85: On Error Resume Next
  loc_004AFC8B: var_4 = 4
  loc_004AFCA0: Set var_D0 = %x1 = Me.ForeColor
  loc_004AFCA6: var_4 = 6
  loc_004AFCC3: var_B4 = Me.Caption
  loc_004AFCC8: var_C0 = var_B4
  loc_004AFCD5: If var_B4 >= 0 Then GoTo loc_004AFCFA
  loc_004AFCF2: var_EC = var_D0
  loc_004AFCF8: GoTo loc_004AFD04
  loc_004AFCFA: var_EC = 0
  loc_004AFD04: 
  loc_004AFD1A: call Me.SaveProp(var_B8, var_D0, 00419CCCh, 00000050h, edi, esi, ebx)
  loc_004AFD1F: var_C4 = Me.SaveProp(var_B8, var_D0, 00419CCCh, 00000050h, edi, esi, ebx)
  loc_004AFD2C: If Me.SaveProp(var_B8, var_D0, 00419CCCh, 00000050h, edi, esi, ebx) >= 0 Then GoTo loc_004AFD51
  loc_004AFD49: var_F0 = var_D0
  loc_004AFD4F: GoTo loc_004AFD5B
  loc_004AFD51: var_F0 = 0
  loc_004AFD5B: 
  loc_004AFD66: edx = word ptr var_B4 + 1
  loc_004AFD72: eax = word ptr var_B8 + 1
  loc_004AFD73: edx = word ptr var_B4 + 1 Or word ptr var_B8 + 1
  loc_004AFD77: If word ptr var_B4 + 1 Or word ptr var_B8 + 1 = 0 Then GoTo loc_004AFE36
  loc_004AFD7D: var_4 = 8
  loc_004AFD9C: Set var_2C = Me
  loc_004AFDA7: SSCommand.DispID_A
  loc_004AFDE3: Unknown_VTable_Call[eax+3Ch]
  loc_004AFDF5: If var_B4 >= 0 Then GoTo loc_004AFE1A
  loc_004AFE12: var_F4 = var_B4
  loc_004AFE18: GoTo loc_004AFE24
  loc_004AFE1A: var_F4 = 0
  loc_004AFE24: 
  loc_004AFE36: var_4 = 12
  loc_004AFE46: Set var_D0 = 0
  loc_004AFE4C: GoTo loc_004B004E
  loc_004AFE51: var_4 = 15
  loc_004AFE60: var_28 = "cboProgramacao_CloseUp"
  loc_004AFE6E: var_24 = "frmSorteioRandomico"
  loc_004AFE7C: Proc_004D89D0(var_24, var_28, ecx)
  loc_004AFE81: var_D4 = Proc_004D89D0(var_24, var_28, ecx)
  loc_004AFEA0: var_F8 = Proc_004D89D0(var_24, var_28, ecx)
  loc_004AFEAD: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_004AFED3
  loc_004AFEB6: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_004B002E
  loc_004AFEC3: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_004B003F
  loc_004AFEDA: call Err(00419CCCh, 0000003Ch, var_D0, 00000009h)
  loc_004AFEE5: Set var_30 = Err(00419CCCh, 0000003Ch, var_D0, 00000009h)
  loc_004AFEEB: var_C8 = var_30
  loc_004AFEF1: var_68 = 80020004h
  loc_004AFEF8: var_70 = 10
  loc_004AFEFF: var_58 = 80020004h
  loc_004AFF06: var_60 = 10
  loc_004AFF0D: var_48 = 80020004h
  loc_004AFF14: var_50 = 10
  loc_004AFF1B: var_38 = 80020004h
  loc_004AFF22: var_40 = 10
  loc_004AFF29: call Err
  loc_004AFF3A: var_C0 = Err
  loc_004AFF56: Unknown_VTable_Call[edx+1Ch]
  loc_004AFF68: If Me.SaveProp(var_B8, var_D0, 00419CCCh, 00000050h, edi, esi, ebx) >= 0 Then GoTo loc_004AFF8D
  loc_004AFF8B: GoTo loc_004AFF97
  loc_004AFF8D: var_FC = 0
  loc_004AFF97: 
  loc_004AFFBD: Unknown_VTable_Call[eax+44h]
  loc_004AFFCF: If var_CC >= 0 Then GoTo loc_004AFFF4
  loc_004AFFEC: var_100 = var_CC
  loc_004AFFF2: GoTo loc_004AFFFE
  loc_004AFFF4: var_100 = 0
  loc_004AFFFE: 
  loc_004B002C: GoTo loc_004B004E
  loc_004B002E: var_4 = &H13
  loc_004B0037: Resume
  loc_004B003D: GoTo loc_004B004E
  loc_004B003F: var_4 = &H15
  loc_004B0048: Resume
  loc_004B004E: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, var_30, var_30, 004188D4h)
  loc_004B0059: GoTo loc_004B009D
  loc_004B009C: Exit Sub
  loc_004B009D: 
End Sub

Private Sub cboProgramacao_UnknownEvent_10 '4B00D0
  loc_004B00F9: var_14 = &H407548
  loc_004B0112: var_C = 0
  loc_004B0125: var_4 = 1
  loc_004B012C: var_4 = 2
  loc_004B0135: On Error Resume Next
  loc_004B013B: var_4 = 4
  loc_004B0142: var_78 = FFFFFFFFh
  loc_004B0149: var_80 = 11
  loc_004B0189: Set var_2C = var_2C
  loc_004B0190: SSCommand.DispID_A
  loc_004B019F: GoTo loc_004B03A1
  loc_004B01A4: var_4 = 7
  loc_004B01B3: var_28 = "cboProgramacao_KeyPress"
  loc_004B01C1: var_24 = "frmSorteioRandomico"
  loc_004B01CF: Proc_004D89D0(var_28, edx, var_24)
  loc_004B01D4: var_C8 = Proc_004D89D0(var_28, edx, var_24)
  loc_004B01F3: var_E0 = Proc_004D89D0(var_28, edx, var_24)
  loc_004B0200: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004B0226
  loc_004B0209: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004B0381
  loc_004B0216: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004B0392
  loc_004B022D: call Err(00000001h, edi, esi, ebx)
  loc_004B0238: Set var_30 = Err(00000001h, edi, esi, ebx)
  loc_004B023E: var_C0 = var_30
  loc_004B0244: var_68 = 80020004h
  loc_004B024B: var_70 = 10
  loc_004B0252: var_58 = 80020004h
  loc_004B0259: var_60 = 10
  loc_004B0260: var_48 = 80020004h
  loc_004B0267: var_50 = 10
  loc_004B026E: var_38 = 80020004h
  loc_004B0275: var_40 = 10
  loc_004B027C: call Err
  loc_004B028D: var_B8 = Err
  loc_004B02A9: Unknown_VTable_Call[eax+1Ch]
  loc_004B02BB: If var_BC >= 0 Then GoTo loc_004B02E0
  loc_004B02D8: var_E4 = var_BC
  loc_004B02DE: GoTo loc_004B02EA
  loc_004B02E0: var_E4 = 0
  loc_004B02EA: 
  loc_004B0310: Unknown_VTable_Call[ecx+44h]
  loc_004B0322: If var_C4 >= 0 Then GoTo loc_004B0347
  loc_004B033F: var_E8 = var_30
  loc_004B0345: GoTo loc_004B0351
  loc_004B0347: var_E8 = 0
  loc_004B0351: 
  loc_004B037F: GoTo loc_004B03A1
  loc_004B0381: var_4 = 11
  loc_004B038A: Resume
  loc_004B0390: GoTo loc_004B03A1
  loc_004B0392: var_4 = 13
  loc_004B039B: Resume
  loc_004B03A1: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, var_30, var_30, 004188D4h)
  loc_004B03AC: GoTo loc_004B03F0
  loc_004B03EF: Exit Sub
  loc_004B03F0: Exit Sub
End Sub

Private Sub Form_Load() '4B4F50
  Dim var_50 As Me
  Dim var_54 As Me
  Dim var_58 As Me
  loc_004B4F79: var_14 = &H408098
  loc_004B4F92: var_C = 0
  loc_004B4FA5: var_4 = 1
  loc_004B4FAC: var_4 = 2
  loc_004B4FB5: On Error Resume Next
  loc_004B4FBB: var_4 = 4
  loc_004B4FCB: call __vbaCastObj(Me, 00418928h, 00000001h, edi, esi, ebx)
  loc_004B4FE0: Proc_00481A90(__vbaCastObj(Me, 00418928h, 00000001h, edi, esi, ebx), Me, __vbaCastObj(Me, 00418928h, 00000001h, edi, esi, ebx))
  loc_004B4FEE: var_4 = 6
  loc_004B5002: var_24 = Me.Caption
  loc_004B5007: var_EC = var_24
  loc_004B5014: If var_24 >= 0 Then GoTo loc_004B5036
  loc_004B5034: GoTo loc_004B5040
  loc_004B5036: var_16C = 0
  loc_004B5059: var_170 = &H4DCB20
  loc_004B5063: GoTo loc_004B506F
  loc_004B5065: var_170 = &H4DCB20
  loc_004B506F: 
  loc_004B5077: var_F0 = &H4DCB20
  loc_004B5090: var_50 = Global.App
  loc_004B5095: var_F4 = var_50
  loc_004B50A2: If var_50 >= 0 Then GoTo loc_004B50C7
  loc_004B50BF: var_174 = var_50
  loc_004B50C5: GoTo loc_004B50D1
  loc_004B50C7: var_174 = 0
  loc_004B50D1: 
  loc_004B50D4: var_F8 = var_50
  loc_004B50F0: var_DC = Me.FontBold
  loc_004B50F8: var_FC = var_DC
  loc_004B5105: If var_DC >= 0 Then GoTo loc_004B512D
  loc_004B5125: var_178 = var_50
  loc_004B512B: GoTo loc_004B5137
  loc_004B512D: var_178 = 0
  loc_004B5150: var_17C = &H4DCB20
  loc_004B515A: GoTo loc_004B5166
  loc_004B515C: var_17C = &H4DCB20
  loc_004B5166: 
  loc_004B516E: var_100 = &H4DCB20
  loc_004B5187: var_54 = Global.App
  loc_004B518C: var_104 = var_54
  loc_004B5199: If var_54 >= 0 Then GoTo loc_004B51BE
  loc_004B51B6: var_180 = var_54
  loc_004B51BC: GoTo loc_004B51C8
  loc_004B51BE: var_180 = 0
  loc_004B51C8: 
  loc_004B51CB: var_108 = var_54
  loc_004B51E7: var_E0 = Me.FontItalic
  loc_004B51EF: var_10C = var_E0
  loc_004B51FC: If var_E0 >= 0 Then GoTo loc_004B5224
  loc_004B521C: var_184 = var_54
  loc_004B5222: GoTo loc_004B522E
  loc_004B5224: var_184 = 0
  loc_004B5247: var_188 = &H4DCB20
  loc_004B5251: GoTo loc_004B525D
  loc_004B5253: var_188 = &H4DCB20
  loc_004B525D: 
  loc_004B5265: var_110 = &H4DCB20
  loc_004B527E: var_58 = Global.App
  loc_004B5283: var_114 = var_58
  loc_004B5290: If var_58 >= 0 Then GoTo loc_004B52B5
  loc_004B52AD: var_18C = var_58
  loc_004B52B3: GoTo loc_004B52BF
  loc_004B52B5: var_18C = 0
  loc_004B52BF: 
  loc_004B52C2: var_118 = var_58
  loc_004B52DE: var_E4 = Me.FontStrikethru
  loc_004B52E6: var_11C = var_E4
  loc_004B52F3: If var_E4 >= 0 Then GoTo loc_004B531B
  loc_004B5313: var_190 = var_58
  loc_004B5319: GoTo loc_004B5325
  loc_004B531B: var_190 = 0
  loc_004B5325: 
  loc_004B5339: var_28 = var_24 & 4302816
  loc_004B5348: call __vbaStrI2(var_DC, var_28, var_58, 0041A7A0h, 000000C8h, &H4DCB20, 00419C7Ch, 00000014h, 0041A7A0h)
  loc_004B537C: var_34 = %StkVar2 & __vbaStrI2(var_DC, var_28, var_58, 0041A7A0h, 000000C8h, &H4DCB20, 00419C7Ch, 00000014h, 0041A7A0h) & 4297680
  loc_004B538B: call __vbaStrI2(var_E0, var_34)
  loc_004B53BF: var_40 = %StkVar2 & __vbaStrI2(var_E0, var_34) & 4297680
  loc_004B53CE: call __vbaStrI2(var_E4, var_40)
  loc_004B5412: Me.Caption = %StkVar2 & __vbaStrI2(var_E4, var_40) & 4302828
  loc_004B5424: If Me >= 0 Then GoTo loc_004B5446
  loc_004B5444: GoTo loc_004B5450
  loc_004B5446: var_194 = 0
  loc_004B5450: 
  loc_004B549E: var_4 = 8
  loc_004B54AE: var_4 = 10
  loc_004B54BE: var_4 = 12
  loc_004B54CE: var_4 = 14
  loc_004B54DE: var_4 = 16
  loc_004B54EE: var_4 = &H12
  loc_004B54FE: var_4 = &H14
  loc_004B550E: frmSorteioRandomico.Proc_15_21_4BCDF0(Me)
  loc_004B5514: var_4 = &H16
  loc_004B5520: call __vbaNew(0041C3E0h)
  loc_004B552B: Set var_50 = __vbaNew(0041C3E0h)
  loc_004B553C: Set Me = var_50
  loc_004B554B: var_4 = &H18
  loc_004B5563: Set var_124 = eax+000000B4h
  loc_004B5589: var_198 = &H4DC0A8
  loc_004B5593: GoTo loc_004B559F
  loc_004B5595: var_198 = &H4DC0A8
  loc_004B559F: 
  loc_004B55A7: var_A0 = &H4DC0A8
  loc_004B55AD: var_A8 = 9
  loc_004B55F5: Unknown_VTable_Call[eax+28h]
  loc_004B5607: If var_24 >= 0 Then GoTo loc_004B562C
  loc_004B5624: var_19C = var_24
  loc_004B562A: GoTo loc_004B5636
  loc_004B562C: var_19C = 0
  loc_004B5636: var_4 = &H1C
  loc_004B564E: Unknown_VTable_Call[edx+50h]
  loc_004B5660: If var_24 >= 0 Then GoTo loc_004B5685
  loc_004B5683: GoTo loc_004B568F
  loc_004B5685: var_1A0 = 0
  loc_004B568F: var_4 = &H1E
  loc_004B56AA: Unknown_VTable_Call[ecx+30h]
  loc_004B56BC: If var_24 >= 0 Then GoTo loc_004B56E1
  loc_004B56D9: var_1A4 = var_124
  loc_004B56DF: GoTo loc_004B56EB
  loc_004B56E1: var_1A4 = 0
  loc_004B56EB: var_4 = &H20
  loc_004B5705: Unknown_VTable_Call[ecx+4Ch]
  loc_004B5717: If &H4DCB20 >= 0 Then GoTo loc_004B573C
  loc_004B5734: var_1A8 = var_124
  loc_004B573A: GoTo loc_004B5746
  loc_004B573C: var_1A8 = 0
  loc_004B5746: 
  loc_004B5749: var_F4 = var_54
  loc_004B574F: var_A0 = 80020004h
  loc_004B5759: var_A8 = 10
  loc_004B57B0: Unknown_VTable_Call[edx+48h]
  loc_004B57C2: If var_24 >= 0 Then GoTo loc_004B57E7
  loc_004B57E5: GoTo loc_004B57F1
  loc_004B57E7: var_1AC = 0
  loc_004B57F1: 
  loc_004B57F4: var_148 = var_50
  loc_004B57FA: var_50 = 0
  loc_004B580C: Set var_58 = 0
  loc_004B5822: Unknown_VTable_Call[ecx+28h]
  loc_004B5834: If 0 >= 0 Then GoTo loc_004B5859
  loc_004B5857: GoTo loc_004B5863
  loc_004B5859: var_1B0 = 0
  loc_004B5863: 
  loc_004B5876: var_4 = &H22
  loc_004B588E: Unknown_VTable_Call[edx+40h]
  loc_004B58A0: If var_24 >= 0 Then GoTo loc_004B58C5
  loc_004B58C3: GoTo loc_004B58CF
  loc_004B58C5: var_1B4 = 0
  loc_004B58CF: var_4 = &H24
  loc_004B58DF: Set var_124 = 0
  loc_004B58E5: var_4 = &H26
  loc_004B58F1: call __vbaNew(0041C3E0h, var_124, 0041C3F0h, 00000040h, var_124, FFFFFFFFh, 0, 0, 0)
  loc_004B58FC: Set 0 = __vbaNew(0041C3E0h, var_124, 0041C3F0h, 00000040h, var_124, FFFFFFFFh, 0, 0, 0)
  loc_004B590D: Set Me = __vbaNew(0041C3E0h, var_124, 0041C3F0h, 00000040h, var_124, FFFFFFFFh, 0, 0, 0)
  loc_004B591C: var_4 = &H28
  loc_004B5934: Set var_128 = eax+000000A8h
  loc_004B595A: var_1B8 = &H4DC0A8
  loc_004B5964: GoTo loc_004B5970
  loc_004B5966: var_1B8 = &H4DC0A8
  loc_004B5970: 
  loc_004B5978: var_A0 = &H4DC0A8
  loc_004B597E: var_A8 = 9
  loc_004B59C6: Unknown_VTable_Call[eax+28h]
  loc_004B59D8: If var_24 >= 0 Then GoTo loc_004B59FD
  loc_004B59F5: var_1BC = var_24
  loc_004B59FB: GoTo loc_004B5A07
  loc_004B59FD: var_1BC = 0
  loc_004B5A07: var_4 = &H2C
  loc_004B5A1F: Unknown_VTable_Call[edx+50h]
  loc_004B5A31: If var_24 >= 0 Then GoTo loc_004B5A56
  loc_004B5A54: GoTo loc_004B5A60
  loc_004B5A56: var_1C0 = 0
  loc_004B5A60: var_4 = &H2E
  loc_004B5A7B: Unknown_VTable_Call[ecx+30h]
  loc_004B5A8D: If var_24 >= 0 Then GoTo loc_004B5AB2
  loc_004B5AAA: var_1C4 = var_128
  loc_004B5AB0: GoTo loc_004B5ABC
  loc_004B5AB2: var_1C4 = 0
  loc_004B5ABC: var_4 = &H30
  loc_004B5AD6: Unknown_VTable_Call[ecx+4Ch]
  loc_004B5AE8: If &H4DCB20 >= 0 Then GoTo loc_004B5B0D
  loc_004B5B05: var_1C8 = var_128
  loc_004B5B0B: GoTo loc_004B5B17
  loc_004B5B0D: var_1C8 = 0
  loc_004B5B17: 
  loc_004B5B1A: var_F4 = var_54
  loc_004B5B20: var_A0 = 0
  loc_004B5B2A: var_A8 = 2
  loc_004B5B81: Unknown_VTable_Call[edx+48h]
  loc_004B5B93: If var_24 >= 0 Then GoTo loc_004B5BB8
  loc_004B5BB6: GoTo loc_004B5BC2
  loc_004B5BB8: var_1CC = 0
  loc_004B5BC2: 
  loc_004B5BCB: var_50 = 0
  loc_004B5BDD: Set var_58 = var_14C
  loc_004B5BF3: Unknown_VTable_Call[ecx+28h]
  loc_004B5C05: If 0 >= 0 Then GoTo loc_004B5C2A
  loc_004B5C28: GoTo loc_004B5C34
  loc_004B5C2A: var_1D0 = 0
  loc_004B5C34: 
  loc_004B5C47: var_4 = &H32
  loc_004B5C61: Unknown_VTable_Call[eax+4Ch]
  loc_004B5C73: If &H4DCB20 >= 0 Then GoTo loc_004B5C98
  loc_004B5C96: GoTo loc_004B5CA2
  loc_004B5C98: var_1D4 = 0
  loc_004B5CA2: 
  loc_004B5CA5: var_F4 = var_54
  loc_004B5CAB: var_A0 = 0
  loc_004B5CB5: var_A8 = 2
  loc_004B5D0C: Unknown_VTable_Call[ecx+48h]
  loc_004B5D1E: If var_24 >= 0 Then GoTo loc_004B5D43
  loc_004B5D3B: var_1D8 = var_128
  loc_004B5D41: GoTo loc_004B5D4D
  loc_004B5D43: var_1D8 = 0
  loc_004B5D4D: 
  loc_004B5D56: var_50 = 0
  loc_004B5D68: Set var_58 = var_150
  loc_004B5D7E: Unknown_VTable_Call[eax+28h]
  loc_004B5D90: If 0 >= 0 Then GoTo loc_004B5DB5
  loc_004B5DB3: GoTo loc_004B5DBF
  loc_004B5DB5: var_1DC = 0
  loc_004B5DBF: 
  loc_004B5DD2: var_4 = &H34
  loc_004B5DEC: Unknown_VTable_Call[edx+4Ch]
  loc_004B5DFE: If &H4DCB20 >= 0 Then GoTo loc_004B5E23
  loc_004B5E21: GoTo loc_004B5E2D
  loc_004B5E23: var_1E0 = 0
  loc_004B5E2D: 
  loc_004B5E30: var_F4 = var_54
  loc_004B5E36: var_A0 = 0
  loc_004B5E40: var_A8 = 2
  loc_004B5E97: Unknown_VTable_Call[eax+48h]
  loc_004B5EA9: If var_24 >= 0 Then GoTo loc_004B5ECE
  loc_004B5EC6: var_1E4 = var_24
  loc_004B5ECC: GoTo loc_004B5ED8
  loc_004B5ECE: var_1E4 = 0
  loc_004B5ED8: 
  loc_004B5EE1: var_50 = 0
  loc_004B5EF3: Set var_58 = var_154
  loc_004B5F09: Unknown_VTable_Call[edx+28h]
  loc_004B5F1B: If 0 >= 0 Then GoTo loc_004B5F40
  loc_004B5F3E: GoTo loc_004B5F4A
  loc_004B5F40: var_1E8 = 0
  loc_004B5F4A: 
  loc_004B5F5D: var_4 = &H36
  loc_004B5F77: Unknown_VTable_Call[ecx+4Ch]
  loc_004B5F89: If &H4DCB20 >= 0 Then GoTo loc_004B5FAE
  loc_004B5FA6: var_1EC = var_128
  loc_004B5FAC: GoTo loc_004B5FB8
  loc_004B5FAE: var_1EC = 0
  loc_004B5FB8: 
  loc_004B5FBB: var_F4 = var_54
  loc_004B5FC1: var_A0 = 1
  loc_004B5FCB: var_A8 = 2
  loc_004B6022: Unknown_VTable_Call[edx+48h]
  loc_004B6034: If var_24 >= 0 Then GoTo loc_004B6059
  loc_004B6057: GoTo loc_004B6063
  loc_004B6059: var_1F0 = 0
  loc_004B6063: 
  loc_004B606C: var_50 = 0
  loc_004B607E: Set var_58 = var_158
  loc_004B6094: Unknown_VTable_Call[ecx+28h]
  loc_004B60A6: If 0 >= 0 Then GoTo loc_004B60CB
  loc_004B60C9: GoTo loc_004B60D5
  loc_004B60CB: var_1F4 = 0
  loc_004B60D5: 
  loc_004B60E8: var_4 = &H38
  loc_004B6102: Unknown_VTable_Call[eax+4Ch]
  loc_004B6114: If &H4DCB20 >= 0 Then GoTo loc_004B6139
  loc_004B6137: GoTo loc_004B6143
  loc_004B6139: var_1F8 = 0
  loc_004B6143: 
  loc_004B6146: var_F4 = var_54
  loc_004B614C: var_A0 = &H418F58
  loc_004B6156: var_A8 = 8
  loc_004B61B3: Unknown_VTable_Call[ecx+48h]
  loc_004B61C5: If var_24 >= 0 Then GoTo loc_004B61EA
  loc_004B61E2: var_1FC = var_128
  loc_004B61E8: GoTo loc_004B61F4
  loc_004B61EA: var_1FC = 0
  loc_004B61F4: 
  loc_004B61FD: var_50 = 0
  loc_004B620F: Set var_58 = var_15C
  loc_004B6225: Unknown_VTable_Call[eax+28h]
  loc_004B6237: If 0 >= 0 Then GoTo loc_004B625C
  loc_004B625A: GoTo loc_004B6266
  loc_004B625C: var_200 = 0
  loc_004B6266: 
  loc_004B6279: var_4 = &H3A
  loc_004B6293: Unknown_VTable_Call[edx+4Ch]
  loc_004B62A5: If &H4DCB20 >= 0 Then GoTo loc_004B62CA
  loc_004B62C8: GoTo loc_004B62D4
  loc_004B62CA: var_204 = 0
  loc_004B62D4: 
  loc_004B62D7: var_F4 = var_54
  loc_004B62DD: var_A0 = &H418F58
  loc_004B62E7: var_A8 = 8
  loc_004B6341: Unknown_VTable_Call[eax+48h]
  loc_004B6353: If var_24 >= 0 Then GoTo loc_004B6378
  loc_004B6370: var_208 = var_24
  loc_004B6376: GoTo loc_004B6382
  loc_004B6378: var_208 = 0
  loc_004B6382: 
  loc_004B638B: var_50 = 0
  loc_004B639D: Set var_58 = var_160
  loc_004B63B3: Unknown_VTable_Call[edx+28h]
  loc_004B63C5: If 0 >= 0 Then GoTo loc_004B63EA
  loc_004B63E8: GoTo loc_004B63F4
  loc_004B63EA: var_20C = 0
  loc_004B63F4: 
  loc_004B6407: var_4 = &H3C
  loc_004B641F: Unknown_VTable_Call[eax+40h]
  loc_004B6431: If var_24 >= 0 Then GoTo loc_004B6456
  loc_004B644E: var_210 = var_24
  loc_004B6454: GoTo loc_004B6460
  loc_004B6456: var_210 = 0
  loc_004B6460: var_4 = &H3E
  loc_004B6470: Set var_128 = 0
  loc_004B6476: var_4 = &H40
  loc_004B6482: call __vbaNew(0041C3E0h, var_128, 0041C3F0h, 00000040h, var_128, FFFFFFFFh, 0, 0, 0)
  loc_004B648D: Set 0 = __vbaNew(0041C3E0h, var_128, 0041C3F0h, 00000040h, var_128, FFFFFFFFh, 0, 0, 0)
  loc_004B649D: Set Me = __vbaNew(0041C3E0h, var_128, 0041C3F0h, 00000040h, var_128, FFFFFFFFh, 0, 0, 0)
  loc_004B64AC: var_4 = &H42
  loc_004B64C4: Set var_12C = ecx+000000A4h
  loc_004B64EA: var_214 = &H4DC0A8
  loc_004B64F4: GoTo loc_004B6500
  loc_004B64F6: var_214 = &H4DC0A8
  loc_004B6500: 
  loc_004B6508: var_A0 = &H4DC0A8
  loc_004B650E: var_A8 = 9
  loc_004B6556: Unknown_VTable_Call[ecx+28h]
  loc_004B6568: If var_24 >= 0 Then GoTo loc_004B658D
  loc_004B6585: var_218 = var_12C
  loc_004B658B: GoTo loc_004B6597
  loc_004B658D: var_218 = 0
  loc_004B6597: var_4 = &H46
  loc_004B65AF: Unknown_VTable_Call[eax+50h]
  loc_004B65C1: If var_24 >= 0 Then GoTo loc_004B65E6
  loc_004B65DE: var_21C = var_24
  loc_004B65E4: GoTo loc_004B65F0
  loc_004B65E6: var_21C = 0
  loc_004B65F0: var_4 = &H48
  loc_004B660B: Unknown_VTable_Call[edx+30h]
  loc_004B661D: If var_24 >= 0 Then GoTo loc_004B6642
  loc_004B6640: GoTo loc_004B664C
  loc_004B6642: var_220 = 0
  loc_004B664C: var_4 = &H4A
  loc_004B6666: Unknown_VTable_Call[edx+4Ch]
  loc_004B6678: If &H4DCB20 >= 0 Then GoTo loc_004B669D
  loc_004B669B: GoTo loc_004B66A7
  loc_004B669D: var_224 = 0
  loc_004B66A7: 
  loc_004B66AA: var_F4 = var_54
  loc_004B66B0: var_A0 = 80020004h
  loc_004B66BA: var_A8 = 10
  loc_004B6711: Unknown_VTable_Call[eax+48h]
  loc_004B6723: If var_24 >= 0 Then GoTo loc_004B6748
  loc_004B6740: var_228 = var_24
  loc_004B6746: GoTo loc_004B6752
  loc_004B6748: var_228 = 0
  loc_004B6752: 
  loc_004B675B: var_50 = 0
  loc_004B676D: Set var_58 = var_164
  loc_004B6783: Unknown_VTable_Call[edx+28h]
  loc_004B6795: If 0 >= 0 Then GoTo loc_004B67BA
  loc_004B67B8: GoTo loc_004B67C4
  loc_004B67BA: var_22C = 0
  loc_004B67C4: 
  loc_004B67D7: var_4 = &H4C
  loc_004B67F1: Unknown_VTable_Call[ecx+4Ch]
  loc_004B6803: If &H4DCB20 >= 0 Then GoTo loc_004B6828
  loc_004B6820: var_230 = var_12C
  loc_004B6826: GoTo loc_004B6832
  loc_004B6828: var_230 = 0
  loc_004B6832: 
  loc_004B6835: var_F4 = var_54
  loc_004B683B: var_A0 = 80020004h
  loc_004B6845: var_A8 = 10
  loc_004B689C: Unknown_VTable_Call[edx+48h]
  loc_004B68AE: If var_24 >= 0 Then GoTo loc_004B68D3
  loc_004B68D1: GoTo loc_004B68DD
  loc_004B68D3: var_234 = 0
  loc_004B68DD: 
  loc_004B68E6: var_50 = 0
  loc_004B68F8: Set var_58 = var_168
  loc_004B690E: Unknown_VTable_Call[ecx+28h]
  loc_004B6920: If 0 >= 0 Then GoTo loc_004B6945
  loc_004B6943: GoTo loc_004B694F
  loc_004B6945: var_238 = 0
  loc_004B694F: 
  loc_004B6962: var_4 = &H4E
  loc_004B6972: Set var_12C = 0
  loc_004B6978: var_4 = &H50
  loc_004B6988: Call frmSorteioRandomico.tmrHora_Timer
  loc_004B699B: If var_24 >= 0 Then GoTo loc_004B69C0
  loc_004B69B8: var_23C = var_24
  loc_004B69BE: GoTo loc_004B69CA
  loc_004B69C0: var_23C = 0
  loc_004B69CA: var_4 = &H52
  loc_004B69DA: Call frmSorteioRandomico.tmrRelogio_Timer
  loc_004B69ED: If var_24 >= 0 Then GoTo loc_004B6A12
  loc_004B6A10: GoTo loc_004B6A1C
  loc_004B6A12: var_240 = 0
  loc_004B6A1C: var_4 = &H54
  loc_004B6A37: Set 0 = Me
  loc_004B6A57: Unknown_VTable_Call[edx+54h]
  loc_004B6A69: If &H4DCB20 >= 0 Then GoTo loc_004B6A8E
  loc_004B6A8C: GoTo loc_004B6A98
  loc_004B6A8E: var_244 = 0
  loc_004B6A98: 
  loc_004B6AA1: var_4 = &H56
  loc_004B6ABC: Set 0 = Me
  loc_004B6ADC: Unknown_VTable_Call[edx+6Ch]
  loc_004B6AEE: If &H4DCB20 >= 0 Then GoTo loc_004B6B13
  loc_004B6B11: GoTo loc_004B6B1D
  loc_004B6B13: var_248 = 0
  loc_004B6B1D: 
  loc_004B6B26: var_4 = &H58
  loc_004B6B41: Set 0 = Me
  loc_004B6B61: Unknown_VTable_Call[edx+54h]
  loc_004B6B73: If &H4DCB20 >= 0 Then GoTo loc_004B6B98
  loc_004B6B96: GoTo loc_004B6BA2
  loc_004B6B98: var_24C = 0
  loc_004B6BA2: 
  loc_004B6BAB: var_4 = &H5A
  loc_004B6BC6: Set 0 = Me
  loc_004B6BE6: Unknown_VTable_Call[edx+6Ch]
  loc_004B6BF8: If &H4DCB20 >= 0 Then GoTo loc_004B6C1D
  loc_004B6C1B: GoTo loc_004B6C27
  loc_004B6C1D: var_250 = 0
  loc_004B6C27: 
  loc_004B6C30: var_4 = &H5C
  loc_004B6C4B: Set 0 = Me
  loc_004B6C68: Unknown_VTable_Call[edx+000000ECh]
  loc_004B6C7D: If &H4DCB20 >= 0 Then GoTo loc_004B6CA5
  loc_004B6CA3: GoTo loc_004B6CAF
  loc_004B6CA5: var_254 = 0
  loc_004B6CAF: 
  loc_004B6CB8: GoTo loc_004B6ECF
  loc_004B6CBD: var_4 = &H5F
  loc_004B6CDA: ecx = "frmSorteioRandomico"
  loc_004B6CE8: Proc_004D89D0("Form_Load", edx, ="")
  loc_004B6D0C: var_258 = var_130
  loc_004B6D19: If var_130 = 0 Then GoTo loc_004B6D3F
  loc_004B6D22: If var_130 = 0 Then GoTo loc_004B6EAF
  loc_004B6D2F: If var_130 = 0 Then GoTo loc_004B6EC0
  loc_004B6D46: call Err(00419F6Ch, 000000ECh, ="", 00000000h)
  loc_004B6D57: var_F4 = Err(00419F6Ch, 000000ECh, ="", 00000000h)
  loc_004B6D5D: var_90 = 80020004h
  loc_004B6D67: var_98 = 10
  loc_004B6D71: var_80 = 80020004h
  loc_004B6D78: var_88 = 10
  loc_004B6D82: var_70 = 80020004h
  loc_004B6D89: var_78 = 10
  loc_004B6D90: var_60 = 80020004h
  loc_004B6D97: var_68 = 10
  loc_004B6D9E: call Err
  loc_004B6DA9: Set 0 = Err
  loc_004B6DCB: var_E8 = lblAviso.Backdrop
  loc_004B6DD0: var_F0 = var_E8
  loc_004B6DDD: If &H4DCB20 >= 0 Then GoTo loc_004B6E02
  loc_004B6E00: GoTo loc_004B6E0C
  loc_004B6E02: var_25C = 0
  loc_004B6E0C: 
  loc_004B6E38: Me = var_E8
  loc_004B6E4A: If 0 >= 0 Then GoTo loc_004B6E6F
  loc_004B6E6D: GoTo loc_004B6E79
  loc_004B6E6F: var_260 = 0
  loc_004B6E79: 
  loc_004B6EAD: GoTo loc_004B6ECF
  loc_004B6EAF: var_4 = &H63
  loc_004B6EB8: Resume
  loc_004B6EBE: GoTo loc_004B6ECF
  loc_004B6EC9: Resume
  loc_004B6ECF: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, 0, 0, 004188D4h, 00000044h, 0, 0)
  loc_004B6EDA: GoTo loc_004B6F4C
  loc_004B6F4B: Exit Sub
  loc_004B6F4C: 
End Sub

Private Sub Form_Unload(Cancel As Integer) '4B6F90
  Dim var_E8 As Variant
  Dim var_30 As Me
  loc_004B6FB9: var_14 = &H408348
  loc_004B6FD2: var_C = 0
  loc_004B6FE5: var_4 = 1
  loc_004B6FEC: var_4 = 2
  loc_004B6FF5: On Error Resume Next
  loc_004B6FFB: var_4 = 4
  loc_004B700B: If word ptr [edx+36h] = 0 Then GoTo loc_004B7167
  loc_004B7011: var_4 = 6
  loc_004B7018: call Beep(00000001h, edi, esi, ebx)
  loc_004B702B: var_40 = Chr(13)
  loc_004B7031: var_88 = 80020004h
  loc_004B703B: var_90 = 10
  loc_004B7045: var_78 = 80020004h
  loc_004B704C: var_80 = 10
  loc_004B7053: var_B8 = "Sorteio Virtual RandÙmico"
  loc_004B705D: var_C0 = 8
  loc_004B7076: var_98 = "A rodada est· em andamento."
  loc_004B7080: var_A0 = 8
  loc_004B708A: var_A8 = "Sair mesmo assim ?"
  loc_004B7094: var_B0 = 8
  loc_004B70DA: MsgBox 8 & "Sair mesmo assim ?" & "Sair mesmo assim ?", 292, 8, 10, 10
  loc_004B70E5: setz cl
  loc_004B7120: If word ptr var_E8 = 0 Then GoTo loc_004B7136
  loc_004B7122: var_4 = 10
  loc_004B7131: GoTo loc_004B74AD
  loc_004B713D: var_38 = 0
  loc_004B7144: var_40 = 11
  loc_004B7158: frmSorteioRandomico.Proc_15_18_4B0730(Me, 11)
  loc_004B7167: var_4 = &H14
  loc_004B7187: var_110 = &H4DCB20
  loc_004B7191: GoTo loc_004B719D
  loc_004B7193: var_110 = &H4DCB20
  loc_004B719D: 
  loc_004B71A5: var_E8 = &H4DCB20
  loc_004B71C4: var_114 = &H4DC110
  loc_004B71CE: GoTo loc_004B71DA
  loc_004B71D0: var_114 = &H4DC110
  loc_004B71DA: 
  loc_004B71E7: Set var_2C = &H4DC110
  loc_004B71FD: call frmFundo.GetTypeInfo(var_2C, 10)
  loc_004B7202: var_EC = frmFundo.GetTypeInfo(var_2C, 10)
  loc_004B720F: If frmFundo.GetTypeInfo(var_2C, 10) >= 0 Then GoTo loc_004B7234
  loc_004B722C: var_118 = frmFundo.GetTypeInfo(var_2C, 10)
  loc_004B7232: GoTo loc_004B723E
  loc_004B7234: var_118 = 0
  loc_004B723E: 
  loc_004B7247: var_4 = &H16
  loc_004B7267: var_11C = &H4DCB20
  loc_004B7271: GoTo loc_004B727D
  loc_004B7273: var_11C = &H4DCB20
  loc_004B727D: 
  loc_004B7285: var_E8 = &H4DCB20
  loc_004B72A4: var_120 = &H4DC16C
  loc_004B72AE: GoTo loc_004B72BA
  loc_004B72B0: var_120 = &H4DC16C
  loc_004B72BA: 
  loc_004B72C7: Set var_2C = &H4DC16C
  loc_004B72DD: call frmImgBola.GetTypeInfo(var_2C, 00419C7Ch, 00000010h)
  loc_004B72E2: var_EC = frmImgBola.GetTypeInfo(var_2C, 00419C7Ch, 00000010h)
  loc_004B72EF: If frmFundo.GetTypeInfo(var_2C, 10) >= 0 Then GoTo loc_004B7314
  loc_004B730C: var_124 = frmFundo.GetTypeInfo(var_2C, 10)
  loc_004B7312: GoTo loc_004B731E
  loc_004B7314: var_124 = 0
  loc_004B731E: 
  loc_004B7327: var_4 = &H18
  loc_004B7342: Set var_2C = Me
  loc_004B735F: tmrHora.Enabled = False
  loc_004B7364: var_EC = var_2C
  loc_004B7371: If frmFundo.GetTypeInfo(var_2C, 10) >= 0 Then GoTo loc_004B7396
  loc_004B738E: var_128 = frmFundo.GetTypeInfo(var_2C, 10)
  loc_004B7394: GoTo loc_004B73A0
  loc_004B7396: var_128 = 0
  loc_004B73A0: 
  loc_004B73A9: var_4 = &H1A
  loc_004B73C4: Set var_2C = Me
  loc_004B73E1: tmrIniSorteio.Enabled = False
  loc_004B73E6: var_EC = var_2C
  loc_004B73F3: If frmFundo.GetTypeInfo(var_2C, 10) >= 0 Then GoTo loc_004B7418
  loc_004B7410: var_12C = frmFundo.GetTypeInfo(var_2C, 10)
  loc_004B7416: GoTo loc_004B7422
  loc_004B7418: var_12C = 0
  loc_004B7422: 
  loc_004B742B: var_4 = &H1C
  loc_004B7446: Set var_2C = Me
  loc_004B744C: var_E8 = var_2C
  loc_004B7463: tmrSorteio.Enabled = False
  loc_004B7468: var_EC = var_E8
  loc_004B7475: If frmFundo.GetTypeInfo(var_2C, 10) >= 0 Then GoTo loc_004B749A
  loc_004B7492: var_130 = frmFundo.GetTypeInfo(var_2C, 10)
  loc_004B7498: GoTo loc_004B74A4
  loc_004B749A: var_130 = 0
  loc_004B74A4: 
  loc_004B74AD: GoTo loc_004B76AF
  loc_004B74B2: var_4 = &H21
  loc_004B74C1: var_28 = "Form_Unload"
  loc_004B74CF: var_24 = "frmSorteioRandomico"
  loc_004B74DD: Proc_004D89D0(var_24, var_24, var_28)
  loc_004B74E2: var_F8 = Proc_004D89D0(var_24, var_24, var_28)
  loc_004B7501: var_134 = Proc_004D89D0(var_24, var_24, var_28)
  loc_004B750E: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004B7534
  loc_004B7517: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004B768F
  loc_004B7524: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004B76A0
  loc_004B753B: call Err(0042050Ch, 0000005Ch, Me, var_E8)
  loc_004B7546: Set var_30 = Err(0042050Ch, 0000005Ch, Me, var_E8)
  loc_004B754C: var_F0 = var_30
  loc_004B7552: var_68 = 80020004h
  loc_004B7559: var_70 = 10
  loc_004B7560: var_58 = 80020004h
  loc_004B7567: var_60 = 10
  loc_004B756E: var_48 = 80020004h
  loc_004B7575: var_50 = 10
  loc_004B757C: var_38 = 80020004h
  loc_004B7583: var_40 = 10
  loc_004B758A: call Err
  loc_004B7595: Set var_2C = Err
  loc_004B759B: var_E8 = var_2C
  loc_004B75B7: Me.%x3 = PropBag.ReadProperty(var_E4, %x2)
  loc_004B75BC: var_EC = var_E8
  loc_004B75C9: If frmFundo.GetTypeInfo(var_2C, 10) >= 0 Then GoTo loc_004B75EE
  loc_004B75E6: var_138 = var_E8
  loc_004B75EC: GoTo loc_004B75F8
  loc_004B75EE: var_138 = 0
  loc_004B75F8: 
  loc_004B761E: Me = var_E4
  loc_004B7623: var_F4 = var_30
  loc_004B7630: If var_30 >= 0 Then GoTo loc_004B7655
  loc_004B764D: var_13C = var_30
  loc_004B7653: GoTo loc_004B765F
  loc_004B7655: var_13C = 0
  loc_004B765F: 
  loc_004B768D: GoTo loc_004B76AF
  loc_004B768F: var_4 = &H25
  loc_004B7698: Resume
  loc_004B769E: GoTo loc_004B76AF
  loc_004B76A0: var_4 = &H27
  loc_004B76A9: Resume
  loc_004B76AF: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 11, var_30, 004188D4h)
  loc_004B76BA: GoTo loc_004B7709
  loc_004B7708: Exit Sub
  loc_004B7709: Exit Sub
End Sub

Private Sub cmdCancelar_UnknownEvent_9 '4B0420
  Dim var_2C As Me
  Dim var_30 As Me
  loc_004B0449: var_14 = &H4075E8
  loc_004B0462: var_C = 0
  loc_004B0475: var_4 = 1
  loc_004B047C: var_4 = 2
  loc_004B0485: On Error Resume Next
  loc_004B0492: var_38 = 80020004h
  loc_004B0499: var_40 = 10
  loc_004B04AD: frmSorteioRandomico.Proc_15_18_4B0730(Me, 10, 00000001h)
  loc_004B04BC: GoTo loc_004B06BE
  loc_004B04C1: var_4 = 7
  loc_004B04D0: var_28 = "cmdCancelar_Click"
  loc_004B04DE: var_24 = "frmSorteioRandomico"
  loc_004B04EC: Proc_004D89D0(var_28, edx, var_24)
  loc_004B04F1: var_C8 = Proc_004D89D0(var_28, edx, var_24)
  loc_004B0510: var_E0 = Proc_004D89D0(var_28, edx, var_24)
  loc_004B051D: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004B0543
  loc_004B0526: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004B069E
  loc_004B0533: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004B06AF
  loc_004B054A: call Err(esi, ebx)
  loc_004B0555: Set var_30 = Err(esi, ebx)
  loc_004B055B: var_C0 = var_30
  loc_004B0561: var_68 = 80020004h
  loc_004B0568: var_70 = 10
  loc_004B056F: var_58 = 80020004h
  loc_004B0576: var_60 = 10
  loc_004B057D: var_48 = 80020004h
  loc_004B0584: var_50 = 10
  loc_004B058B: var_38 = 80020004h
  loc_004B0592: var_40 = 10
  loc_004B0599: call Err
  loc_004B05A4: Set var_2C = Err
  loc_004B05AA: var_B8 = var_2C
  loc_004B05C6: Me.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_004B05CB: var_BC = var_2C
  loc_004B05D8: If var_2C >= 0 Then GoTo loc_004B05FD
  loc_004B05F5: var_E4 = var_2C
  loc_004B05FB: GoTo loc_004B0607
  loc_004B05FD: var_E4 = 0
  loc_004B0607: 
  loc_004B062D: Me = var_B4
  loc_004B0632: var_C4 = var_30
  loc_004B063F: If var_30 >= 0 Then GoTo loc_004B0664
  loc_004B065C: var_E8 = var_30
  loc_004B0662: GoTo loc_004B066E
  loc_004B0664: var_E8 = 0
  loc_004B066E: 
  loc_004B069C: GoTo loc_004B06BE
  loc_004B069E: var_4 = 11
  loc_004B06A7: Resume
  loc_004B06AD: GoTo loc_004B06BE
  loc_004B06AF: var_4 = 13
  loc_004B06B8: Resume
  loc_004B06BE: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_004B06C9: GoTo loc_004B070D
  loc_004B070C: Exit Sub
  loc_004B070D: Exit Sub
End Sub

Private Sub cmdVerVenda_UnknownEvent_9 '4B4AA0
  Dim var_30 As Me
  Dim var_34 As Me
  loc_004B4AC9: var_14 = &H407F48
  loc_004B4AE2: var_C = 0
  loc_004B4AF5: var_4 = 1
  loc_004B4AFC: var_4 = 2
  loc_004B4B05: On Error Resume Next
  loc_004B4B0B: var_4 = 5
  loc_004B4B1E: Proc_004A7BA0(On Error Resume Next, Me, Me)
  loc_004B4B23: var_24 = Proc_004A7BA0(On Error Resume Next, Me, Me)
  loc_004B4B26: var_4 = 7
  loc_004B4B31: If Proc_004A7BA0(On Error Resume Next, Me, Me) = 0 Then GoTo loc_004B4C05
  loc_004B4B37: var_4 = 9
  loc_004B4B42: If Proc_004A7BA0(On Error Resume Next, Me, Me) < 0 Then GoTo loc_004B4C00
  loc_004B4B48: var_4 = 11
  loc_004B4B4F: call Beep(Me, 004DC284h, 00000001h, edi, esi, ebx)
  loc_004B4B55: var_4 = 13
  loc_004B4B5C: call Beep
  loc_004B4B62: var_4 = 15
  loc_004B4B69: var_6C = 80020004h
  loc_004B4B70: var_74 = 10
  loc_004B4B77: var_5C = 80020004h
  loc_004B4B7E: var_64 = 10
  loc_004B4B85: var_8C = "VER VALORES VENDA"
  loc_004B4B8F: var_94 = 8
  loc_004B4BA8: var_7C = "Jogo J· Iniciado !!!"
  loc_004B4BAF: var_84 = 8
  loc_004B4BDA: MsgBox 8, 64, 8, 10, 10
  loc_004B4BFB: GoTo loc_004B4CD0
  loc_004B4C00: GoTo loc_004B4CBA
  loc_004B4C05: var_4 = &H17
  loc_004B4C0C: call Beep(10)
  loc_004B4C12: var_4 = &H19
  loc_004B4C19: call Beep
  loc_004B4C1F: var_4 = &H1B
  loc_004B4C26: var_6C = 80020004h
  loc_004B4C2D: var_74 = 10
  loc_004B4C34: var_5C = 80020004h
  loc_004B4C3B: var_64 = 10
  loc_004B4C42: var_8C = "VER VALORES VENDA"
  loc_004B4C4C: var_94 = 8
  loc_004B4C65: var_7C = "N„o Existe Rodada Iniciada !!!"
  loc_004B4C6C: var_84 = 8
  loc_004B4C97: MsgBox 8, 64, 8, 10, 10
  loc_004B4CB8: GoTo loc_004B4CD0
  loc_004B4CBA: var_4 = &H21
  loc_004B4CCA: frmSorteioRandomico.Proc_15_23_4BF5E0(Me)
  loc_004B4CD0: GoTo loc_004B4ED2
  loc_004B4CD5: var_4 = &H26
  loc_004B4CE4: var_2C = "cmdVerVenda_Click"
  loc_004B4CF2: var_28 = "frmSorteioRandomico"
  loc_004B4D00: Proc_004D89D0(var_28, var_28, var_2C)
  loc_004B4D05: var_CC = Proc_004D89D0(var_28, var_28, var_2C)
  loc_004B4D24: var_E4 = Proc_004D89D0(var_28, var_28, var_2C)
  loc_004B4D31: If Proc_004D89D0(var_28, var_28, var_2C) = 0 Then GoTo loc_004B4D57
  loc_004B4D3A: If Proc_004D89D0(var_28, var_28, var_2C) = 0 Then GoTo loc_004B4EB2
  loc_004B4D47: If Proc_004D89D0(var_28, var_28, var_2C) = 0 Then GoTo loc_004B4EC3
  loc_004B4D5E: call Err(10)
  loc_004B4D69: Set var_34 = Err(10)
  loc_004B4D6F: var_C4 = var_34
  loc_004B4D75: var_6C = 80020004h
  loc_004B4D7C: var_74 = 10
  loc_004B4D83: var_5C = 80020004h
  loc_004B4D8A: var_64 = 10
  loc_004B4D91: var_4C = 80020004h
  loc_004B4D98: var_54 = 10
  loc_004B4D9F: var_3C = 80020004h
  loc_004B4DA6: var_44 = 10
  loc_004B4DAD: call Err
  loc_004B4DB8: Set var_30 = Err
  loc_004B4DBE: var_BC = var_30
  loc_004B4DDA: Me.%x3 = PropBag.ReadProperty(var_B8, %x2)
  loc_004B4DDF: var_C0 = var_30
  loc_004B4DEC: If var_30 >= 0 Then GoTo loc_004B4E11
  loc_004B4E09: var_E8 = var_30
  loc_004B4E0F: GoTo loc_004B4E1B
  loc_004B4E11: var_E8 = 0
  loc_004B4E1B: 
  loc_004B4E41: Me = var_B8
  loc_004B4E46: var_C8 = var_34
  loc_004B4E53: If var_34 >= 0 Then GoTo loc_004B4E78
  loc_004B4E70: var_EC = var_34
  loc_004B4E76: GoTo loc_004B4E82
  loc_004B4E78: var_EC = 0
  loc_004B4E82: 
  loc_004B4EB0: GoTo loc_004B4ED2
  loc_004B4EB2: var_4 = &H2A
  loc_004B4EBB: Resume
  loc_004B4EC1: GoTo loc_004B4ED2
  loc_004B4EC3: var_4 = &H2C
  loc_004B4ECC: Resume
  loc_004B4ED2: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_34, 004188D4h, 00000044h, 10, var_34, 004188D4h)
  loc_004B4EDD: GoTo loc_004B4F21
  loc_004B4F20: Exit Sub
  loc_004B4F21: Exit Sub
End Sub

Private Sub cmdPause_UnknownEvent_9 '4B2140
  Dim var_2C As Variant
  Dim var_30 As Me
  loc_004B2169: var_14 = &H407A20
  loc_004B2182: var_C = 0
  loc_004B2195: var_4 = 1
  loc_004B219C: var_4 = 2
  loc_004B21A5: On Error Resume Next
  loc_004B21AB: var_4 = 4
  loc_004B21BB: var_4 = 6
  loc_004B21C2: var_78 = 0
  loc_004B21C9: var_80 = 11
  loc_004B2213: Me.AutoSize
  loc_004B2222: var_4 = 8
  loc_004B2229: var_78 = FFFFFFFFh
  loc_004B2230: var_80 = 11
  loc_004B227A: Me.AutoSize
  loc_004B2289: var_4 = 10
  loc_004B22A4: Set var_2C = var_2C
  loc_004B22AA: var_B8 = var_2C
  loc_004B22C4: Unknown_VTable_Call[ecx+54h]
  loc_004B22D6: If var_BC >= 0 Then GoTo loc_004B22FB
  loc_004B22F3: var_E0 = var_2C
  loc_004B22F9: GoTo loc_004B2305
  loc_004B22FB: var_E0 = 0
  loc_004B2305: 
  loc_004B230E: var_4 = 12
  loc_004B2329: Set var_2C = var_2C
  loc_004B232F: var_B8 = var_2C
  loc_004B2344: Unknown_VTable_Call[ecx+000001C8h]
  loc_004B2359: If var_BC >= 0 Then GoTo loc_004B2381
  loc_004B2379: var_E4 = var_2C
  loc_004B237F: GoTo loc_004B238B
  loc_004B2381: var_E4 = 0
  loc_004B238B: 
  loc_004B2394: GoTo loc_004B2596
  loc_004B2399: var_4 = 15
  loc_004B23A8: var_28 = "cmdPause_Click"
  loc_004B23B6: var_24 = "frmSorteioRandomico"
  loc_004B23C4: Proc_004D89D0(var_24, var_28, ecx)
  loc_004B23C9: var_C8 = Proc_004D89D0(var_24, var_28, ecx)
  loc_004B23E8: var_E8 = Proc_004D89D0(var_24, var_28, ecx)
  loc_004B23F5: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_004B241B
  loc_004B23FE: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_004B2576
  loc_004B240B: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_004B2587
  loc_004B2422: call Err(00419F6Ch, 000001C8h, var_2C, Me)
  loc_004B242D: Set var_30 = Err(00419F6Ch, 000001C8h, var_2C, Me)
  loc_004B2433: var_C0 = var_30
  loc_004B2439: var_68 = 80020004h
  loc_004B2440: var_70 = 10
  loc_004B2447: var_58 = 80020004h
  loc_004B244E: var_60 = 10
  loc_004B2455: var_48 = 80020004h
  loc_004B245C: var_50 = 10
  loc_004B2463: var_38 = 80020004h
  loc_004B246A: var_40 = 10
  loc_004B2471: call Err
  loc_004B2482: var_B8 = Err
  loc_004B249E: var_B4 = lblProxSorteio.Backdrop
  loc_004B24B0: If var_B4 >= 0 Then GoTo loc_004B24D5
  loc_004B24CD: var_EC = var_B4
  loc_004B24D3: GoTo loc_004B24DF
  loc_004B24D5: var_EC = 0
  loc_004B24DF: 
  loc_004B2505: Me = var_B4
  loc_004B250A: var_C4 = var_30
  loc_004B2517: If var_30 >= 0 Then GoTo loc_004B253C
  loc_004B2534: var_F0 = var_30
  loc_004B253A: GoTo loc_004B2546
  loc_004B253C: var_F0 = 0
  loc_004B2546: 
  loc_004B2574: GoTo loc_004B2596
  loc_004B2576: var_4 = &H13
  loc_004B257F: Resume
  loc_004B2585: GoTo loc_004B2596
  loc_004B2587: var_4 = &H15
  loc_004B2590: Resume
  loc_004B2596: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_004B25A1: GoTo loc_004B25E5
  loc_004B25E4: Exit Sub
  loc_004B25E5: Exit Sub
End Sub

Private Sub cmdDt_UnknownEvent_9 '4B1690
  Dim var_2C As Variant
  Dim var_C0 As Variant
  Dim var_30 As Me
  loc_004B16B9: var_14 = &H4078E8
  loc_004B16D2: var_C = 0
  loc_004B16E5: var_4 = 1
  loc_004B16EC: var_4 = 2
  loc_004B16F5: On Error Resume Next
  loc_004B16FB: var_4 = 4
  loc_004B1702: var_78 = 0
  loc_004B1709: var_80 = 11
  loc_004B1753: var_2C.AutoSize
  loc_004B1762: var_4 = 6
  loc_004B1784: var_4 = 10
  loc_004B17A6: Set var_2C = Me
  loc_004B17B1: SSCommand.DispID_A
  loc_004B17D3: call __vbaDateStr(var_40, var_40, FFFFFDFBh, 00000000h, 00000001h, edi, Me, ebx)
  loc_004B17D9: fcomp real8 ptr [esi+44h]
  loc_004B17E3: var_E8 = 1
  loc_004B17ED: GoTo loc_004B17F9
  loc_004B17EF: var_E8 = 0
  loc_004B17F9: 
  loc_004B182C: If word ptr var_BC = 0 Then GoTo loc_004B1E61
  loc_004B1832: var_4 = 12
  loc_004B185F: SSCommand.DispID_A
  loc_004B187B: call __vbaDateStr(Me, Me, FFFFFDFBh, 00000000h)
  loc_004B18A2: var_4 = 14
  loc_004B18B9: frmSorteioRandomico.Proc_15_44_4D5EC0(Me)
  loc_004B18BF: var_4 = 16
  loc_004B18E0: var_BC = Me
  loc_004B18E6: var_98 = "PrÛx"
  loc_004B18F0: var_A0 = 8
  loc_004B18FA: var_88 = "dd/mm - hh:mm:ss"
  loc_004B1904: var_90 = 8
  loc_004B1926: var_80 = &H4007
  loc_004B193D: var_50 = Format(11, 8)
  loc_004B195D: var_24 = CStr(8 & Me)
  loc_004B1973: Unknown_VTable_Call[edx+54h]
  loc_004B1985: If var_C0 >= 0 Then GoTo loc_004B19AA
  loc_004B19A8: GoTo loc_004B19B4
  loc_004B19AA: var_EC = 0
  loc_004B19B4: 
  loc_004B19DD: var_4 = &H12
  loc_004B19F8: Set var_2C = Me
  loc_004B19FE: var_BC = var_2C
  loc_004B1A13: Unknown_VTable_Call[edx+000001C8h]
  loc_004B1A28: If var_C0 >= 0 Then GoTo loc_004B1A50
  loc_004B1A4E: GoTo loc_004B1A5A
  loc_004B1A50: var_F0 = 0
  loc_004B1A5A: 
  loc_004B1A63: var_4 = &H14
  loc_004B1A83: Unknown_VTable_Call[eax+4Ch]
  loc_004B1A95: If var_BC >= 0 Then GoTo loc_004B1ABD
  loc_004B1AB5: var_F4 = var_BC
  loc_004B1ABB: GoTo loc_004B1AC7
  loc_004B1ABD: var_F4 = 0
  loc_004B1AC7: 
  loc_004B1AD0: var_78 = "ID_Rodada"
  loc_004B1AD7: var_80 = 8
  loc_004B1B26: If var_C4 >= 0 Then GoTo loc_004B1B4B
  loc_004B1B43: var_F8 = var_2C
  loc_004B1B49: GoTo loc_004B1B55
  loc_004B1B4B: var_F8 = 0
  loc_004B1B55: 
  loc_004B1B58: var_C8 = var_30
  loc_004B1B6A: var_90 = 3
  loc_004B1BB2: call Me.GetPropHsz(0041C520h, 00000030h, var_30, ecx+000000A4h, 0041C3F0h, 0000004Ch, ecx+000000A4h)
  loc_004B1BB7: var_CC = Me.GetPropHsz(0041C520h, 00000030h, var_30, ecx+000000A4h, 0041C3F0h, 0000004Ch, ecx+000000A4h)
  loc_004B1BC4: If Me.GetPropHsz(0041C520h, 00000030h, var_30, ecx+000000A4h, 0041C3F0h, 0000004Ch, ecx+000000A4h) >= 0 Then GoTo loc_004B1BE9
  loc_004B1BE1: var_FC = Me.GetPropHsz(0041C520h, 00000030h, var_30, ecx+000000A4h, 0041C3F0h, 0000004Ch, ecx+000000A4h)
  loc_004B1BE7: GoTo loc_004B1BF3
  loc_004B1BE9: var_FC = 0
  loc_004B1BF3: 
  loc_004B1C06: var_4 = &H16
  loc_004B1C26: Unknown_VTable_Call[eax+4Ch]
  loc_004B1C38: If var_BC >= 0 Then GoTo loc_004B1C60
  loc_004B1C58: var_100 = var_BC
  loc_004B1C5E: GoTo loc_004B1C6A
  loc_004B1C60: var_100 = 0
  loc_004B1C6A: 
  loc_004B1C73: var_78 = "Dt_IniSorteio"
  loc_004B1C7A: var_80 = 8
  loc_004B1CB7: call Me.LoadProp(var_30, Me.MousePointer = %x1, 0000004Ch, Me.MousePointer = %x1, 0041C530h, 0000002Ch)
  loc_004B1CC9: If Me.LoadProp(var_30, Me.MousePointer = %x1, 0000004Ch, Me.MousePointer = %x1, 0041C530h, 0000002Ch) >= 0 Then GoTo loc_004B1CEE
  loc_004B1CE6: var_104 = var_2C
  loc_004B1CEC: GoTo loc_004B1CF8
  loc_004B1CEE: var_104 = 0
  loc_004B1CF8: 
  loc_004B1CFB: var_C8 = var_30
  loc_004B1D16: var_90 = 7
  loc_004B1D5E: call Me.GetPropHsz(00000030h)
  loc_004B1D63: var_CC = Me.GetPropHsz(00000030h)
  loc_004B1D70: If Me.GetPropHsz(0041C520h, 00000030h, var_30, ecx+000000A4h, 0041C3F0h, 0000004Ch, ecx+000000A4h) >= 0 Then GoTo loc_004B1D95
  loc_004B1D8D: var_108 = var_30
  loc_004B1D93: GoTo loc_004B1D9F
  loc_004B1D95: var_108 = 0
  loc_004B1D9F: 
  loc_004B1DB2: var_4 = &H18
  loc_004B1DB9: var_48 = 80020004h
  loc_004B1DC0: var_50 = 10
  loc_004B1DC7: var_38 = 80020004h
  loc_004B1DCE: var_40 = 10
  loc_004B1DD8: call __vbaFreeVarg(var_30, 0041C530h, 0000002Ch)
  loc_004B1E01: Me = -1
  loc_004B1E06: var_BC = Me.MousePointer = %x1
  loc_004B1E13: If var_BC >= 0 Then GoTo loc_004B1E3B
  loc_004B1E33: var_10C = var_BC
  loc_004B1E39: GoTo loc_004B1E45
  loc_004B1E3B: var_10C = 0
  loc_004B1E45: 
  loc_004B1E61: var_4 = &H1E
  loc_004B1E68: var_78 = FFFFFFFFh
  loc_004B1E6F: var_80 = 11
  loc_004B1EB2: Set var_2C = Me
  loc_004B1EB9: var_2C.AutoSize
  loc_004B1EC8: GoTo loc_004B20CA
  loc_004B1ECD: var_4 = &H21
  loc_004B1EDC: var_28 = "cmdDt_Click"
  loc_004B1EEA: var_24 = "frmSorteioRandomico"
  loc_004B1EF8: Proc_004D89D0(var_24, var_24, var_28)
  loc_004B1EFD: var_D0 = Proc_004D89D0(var_24, var_24, var_28)
  loc_004B1F1C: var_110 = Proc_004D89D0(var_24, var_24, var_28)
  loc_004B1F29: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004B1F4F
  loc_004B1F32: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004B20AA
  loc_004B1F3F: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004B20BB
  loc_004B1F56: call Err(10, Me.MousePointer = %x1, 00000044h, var_2C)
  loc_004B1F61: Set var_30 = Err(10, Me.MousePointer = %x1, 00000044h, var_2C)
  loc_004B1F6D: var_68 = 80020004h
  loc_004B1F74: var_70 = 10
  loc_004B1F7B: var_58 = 80020004h
  loc_004B1F82: var_60 = 10
  loc_004B1F89: var_48 = 80020004h
  loc_004B1F90: var_50 = 10
  loc_004B1F97: var_38 = 80020004h
  loc_004B1F9E: var_40 = 10
  loc_004B1FA5: call Err
  loc_004B1FD2: Unknown_VTable_Call[ecx+1Ch]
  loc_004B1FE4: If Err >= 0 Then GoTo loc_004B2009
  loc_004B2001: var_114 = Err
  loc_004B2007: GoTo loc_004B2013
  loc_004B2009: var_114 = 0
  loc_004B2013: 
  loc_004B2039: Unknown_VTable_Call[edx+44h]
  loc_004B204B: If var_30 >= 0 Then GoTo loc_004B2070
  loc_004B206E: GoTo loc_004B207A
  loc_004B2070: var_118 = 0
  loc_004B207A: 
  loc_004B20A8: GoTo loc_004B20CA
  loc_004B20AA: var_4 = &H25
  loc_004B20B3: Resume
  loc_004B20B9: GoTo loc_004B20CA
  loc_004B20BB: var_4 = &H27
  loc_004B20C4: Resume
  loc_004B20CA: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, var_30, var_30, 004188D4h)
  loc_004B20D6: GoTo loc_004B211A
  loc_004B2119: Exit Sub
  loc_004B211A: Exit Sub
End Sub

Private Sub cmdPlay_UnknownEvent_9 '4B2610
  Dim var_30 As Variant
  Dim var_16C As Me
  Dim var_178 As Me
  Dim var_34 As Me
  Dim var_38 As Me
  Dim var_3C As Me
  Dim var_40 As Me
  Dim var_44 As Me
  Dim var_A4 As Me
  loc_004B2639: var_14 = &H407AF0
  loc_004B2652: var_C = 0
  loc_004B2665: var_4 = 1
  loc_004B266C: var_4 = 2
  loc_004B2675: On Error Resume Next
  loc_004B267B: var_4 = 4
  loc_004B268B: If word ptr [edx+36h] = 0 Then GoTo loc_004B2938
  loc_004B2691: var_4 = 6
  loc_004B26A1: var_4 = 8
  loc_004B26A8: var_EC = 0
  loc_004B26B2: var_F4 = 11
  loc_004B270B: var_30.AutoSize
  loc_004B271A: var_4 = 10
  loc_004B2721: var_EC = FFFFFFFFh
  loc_004B272B: var_F4 = 11
  loc_004B2784: Me.AutoSize
  loc_004B2793: var_4 = 12
  loc_004B279A: var_EC = FFFFFFFFh
  loc_004B27A4: var_F4 = 11
  loc_004B27FD: Me.AutoSize
  loc_004B280C: var_4 = 14
  loc_004B2827: Set var_30 = var_30
  loc_004B282D: var_174 = var_30
  loc_004B2833: var_10C = "PrÛx"
  loc_004B283D: var_114 = 8
  loc_004B2847: var_FC = "dd/mm - hh:mm:ss"
  loc_004B2851: var_104 = 8
  loc_004B2876: var_F4 = &H4007
  loc_004B2893: var_64 = Format(11, 8)
  loc_004B28B3: var_28 = CStr(8 & Me)
  loc_004B28C9: Unknown_VTable_Call[eax+54h]
  loc_004B28DB: If var_178 >= 0 Then GoTo loc_004B2900
  loc_004B28F8: var_1CC = var_178
  loc_004B28FE: GoTo loc_004B290A
  loc_004B2900: var_1CC = 0
  loc_004B290A: 
  loc_004B2933: GoTo loc_004B3845
  loc_004B2938: var_4 = &H13
  loc_004B2955: var_168 = lblProxSorteio.Standing
  loc_004B295A: var_174 = var_168
  loc_004B2967: If var_30 >= 0 Then GoTo loc_004B298C
  loc_004B298A: GoTo loc_004B2996
  loc_004B298C: var_1D0 = 0
  loc_004B2996: 
  loc_004B29AC: 52 = Me.Caption
  loc_004B29BE: If var_178 >= 0 Then GoTo loc_004B29E3
  loc_004B29E1: GoTo loc_004B29ED
  loc_004B29E3: var_1D4 = 0
  loc_004B29ED: 
  loc_004B29F8: eax = word ptr var_168 + 1
  loc_004B2A04: ecx = word ptr var_16C + 1
  loc_004B2A05: eax = word ptr var_168 + 1 Or word ptr var_16C + 1
  loc_004B2A09: If word ptr var_168 + 1 Or word ptr var_16C + 1 <> 0 Then GoTo loc_004B2AC6
  loc_004B2A0F: var_4 = &H15
  loc_004B2A16: call Beep(%x1 = Me.ForeColor, 00000050h, var_30, 00419F6Ch, 00000054h, var_30, 00419F6Ch, 00000054h)
  loc_004B2A1C: var_4 = &H17
  loc_004B2A23: var_7C = 80020004h
  loc_004B2A2A: var_84 = 10
  loc_004B2A34: var_6C = 80020004h
  loc_004B2A3B: var_74 = 10
  loc_004B2A42: var_FC = "Sorteio RandÙmico"
  loc_004B2A4C: var_104 = 8
  loc_004B2A65: var_EC = "N„o h· programaÁıes definidas."
  loc_004B2A6F: var_F4 = 8
  loc_004B2A82: var_54 = 11
  loc_004B2A9D: MsgBox var_54, 48, 8, 10, 10
  loc_004B2AC1: GoTo loc_004B3845
  loc_004B2AC6: var_4 = &H1B
  loc_004B2AE0: Me.Caption = %x1
  loc_004B2AF2: If var_30 >= 0 Then GoTo loc_004B2B17
  loc_004B2B15: GoTo loc_004B2B21
  loc_004B2B17: var_1D8 = 0
  loc_004B2B21: 
  loc_004B2B24: var_178 = var_30
  loc_004B2B2A: var_EC = "Situacao"
  loc_004B2B34: var_F4 = 8
  loc_004B2B80: Me.var_34 = Forms
  loc_004B2B85: var_17C = var_178
  loc_004B2B92: If var_178 >= 0 Then GoTo loc_004B2BB7
  loc_004B2BAF: var_1DC = var_178
  loc_004B2BB5: GoTo loc_004B2BC1
  loc_004B2BB7: var_1DC = 0
  loc_004B2BC1: 
  loc_004B2BC4: var_180 = var_34
  loc_004B2BDD: call Me.SaveProp(var_54, var_178, 00419D9Ch, 00000028h, %x1 = Me.ForeColor, 00000054h)
  loc_004B2BE2: var_184 = Me.SaveProp(var_54, var_178, 00419D9Ch, 00000028h, %x1 = Me.ForeColor, 00000054h)
  loc_004B2BEF: If Me.SaveProp(var_54, var_178, 00419D9Ch, 00000028h, %x1 <> Me.ForeColor, 00000054h) < 0 Then GoTo loc_004B2C14
  loc_004B2C0C: var_1E0 = Me.SaveProp(var_54, var_178, 00419D9Ch, 00000028h, %x1 = Me.ForeColor, 00000054h)
  loc_004B2C12: GoTo loc_004B2C1E
  loc_004B2C14: var_1E0 = 0
  loc_004B2C1E: var_FC = 1
  loc_004B2C28: var_104 = &H8003
  loc_004B2C45: Me.Caption = 4299996
  loc_004B2C57: If var_188 >= 0 Then GoTo loc_004B2C7C
  loc_004B2C7A: GoTo loc_004B2C86
  loc_004B2C7C: var_1E4 = 0
  loc_004B2C86: 
  loc_004B2C89: var_18C = var_38
  loc_004B2C8F: var_10C = "Situacao"
  loc_004B2C99: var_114 = 8
  loc_004B2CE5: Me.var_3C = Forms
  loc_004B2CEA: var_190 = var_38
  loc_004B2CF7: If var_38 >= 0 Then GoTo loc_004B2D1C
  loc_004B2D14: var_1E8 = var_38
  loc_004B2D1A: GoTo loc_004B2D26
  loc_004B2D1C: var_1E8 = 0
  loc_004B2D26: 
  loc_004B2D29: var_194 = var_3C
  loc_004B2D42: call Me.SaveProp(10, var_38, 00419D9Ch, 00000028h, %x1 = Me.ForeColor, 00000054h, 00000034h)
  loc_004B2D47: var_198 = Me.SaveProp(10, var_38, 00419D9Ch, 00000028h, %x1 = Me.ForeColor, 00000054h, 00000034h)
  loc_004B2D54: If Me.SaveProp(10, var_38, 00419D9Ch, 00000028h, %x1 <> Me.ForeColor, 00000054h, 00000034h) < 0 Then GoTo loc_004B2D79
  loc_004B2D71: var_1EC = Me.SaveProp(10, var_38, 00419D9Ch, 00000028h, %x1 = Me.ForeColor, 00000054h, 00000034h)
  loc_004B2D77: GoTo loc_004B2D83
  loc_004B2D79: var_1EC = 0
  loc_004B2D83: var_11C = 6
  loc_004B2D8D: var_124 = &H8003
  loc_004B2DAA: Me.Caption = 4299996
  loc_004B2DBC: If var_19C >= 0 Then GoTo loc_004B2DE1
  loc_004B2DDF: GoTo loc_004B2DEB
  loc_004B2DE1: var_1F0 = 0
  loc_004B2DEB: 
  loc_004B2DEE: var_1A0 = var_40
  loc_004B2DF4: var_12C = "Situacao"
  loc_004B2DFE: var_134 = 8
  loc_004B2E4A: Me.var_44 = Forms
  loc_004B2E4F: var_1A4 = var_40
  loc_004B2E5C: If var_40 >= 0 Then GoTo loc_004B2E81
  loc_004B2E79: var_1F4 = var_40
  loc_004B2E7F: GoTo loc_004B2E8B
  loc_004B2E81: var_1F4 = 0
  loc_004B2E8B: 
  loc_004B2E8E: var_1A8 = var_44
  loc_004B2EAA: call Me.SaveProp(var_A4, var_40, 00419D9Ch, 00000028h, %x1 = Me.ForeColor, 00000054h, 00000034h)
  loc_004B2EAF: var_1AC = Me.SaveProp(var_A4, var_40, 00419D9Ch, 00000028h, %x1 = Me.ForeColor, 00000054h, 00000034h)
  loc_004B2EBC: If Me.SaveProp(var_A4, var_40, 00419D9Ch, 00000028h, %x1 <> Me.ForeColor, 00000054h, 00000034h) < 0 Then GoTo loc_004B2EE1
  loc_004B2ED9: var_1F8 = Me.SaveProp(var_A4, var_40, 00419D9Ch, 00000028h, %x1 = Me.ForeColor, 00000054h, 00000034h)
  loc_004B2EDF: GoTo loc_004B2EEB
  loc_004B2EE1: var_1F8 = 0
  loc_004B2EEB: var_13C = 2
  loc_004B2EF5: var_144 = &H8003
  loc_004B2F0E: Var_Ret_1 = (var_54 = 8)
  loc_004B2F27: Var_Ret_2 = (10 = &H8003)
  loc_004B2F35: call Or(var_94, Var_Ret_2, Var_Ret_1, var_44, 00419CDCh, 00000034h)
  loc_004B2F51: Var_Ret_3 = (var_A4 = &H8003)
  loc_004B2F5F: call Or(var_C4, Var_Ret_3, Or(var_94, Var_Ret_2, Var_Ret_1, var_44, 00419CDCh, 00000034h))
  loc_004B2F6C: var_1B0 = CBool(Or(var_C4, Var_Ret_3, Or(var_94, Var_Ret_2, Var_Ret_1, var_44, 00419CDCh, 00000034h)))
  loc_004B2FB9: If CBool(Or(var_C4, Var_Ret_3, Or(var_94, Var_Ret_2, Var_Ret_1, var_44, 00419CDCh, 00000034h))) = 0 Then GoTo loc_004B32E6
  loc_004B2FBF: var_4 = &H1D
  loc_004B2FD9: Me.Caption = %x1
  loc_004B2FEB: If var_30 >= 0 Then GoTo loc_004B3010
  loc_004B300E: GoTo loc_004B301A
  loc_004B3010: var_1FC = 0
  loc_004B301A: 
  loc_004B301D: var_178 = var_30
  loc_004B3023: var_EC = "Dt"
  loc_004B302D: var_F4 = 8
  loc_004B3079: Me.var_34 = Forms
  loc_004B307E: var_17C = var_178
  loc_004B308B: If var_178 >= 0 Then GoTo loc_004B30B0
  loc_004B30A8: var_200 = var_178
  loc_004B30AE: GoTo loc_004B30BA
  loc_004B30B0: var_200 = 0
  loc_004B30BA: 
  loc_004B30BD: var_180 = var_34
  loc_004B30D6: call Me.SaveProp(var_54, var_178, 00419D9Ch, 00000028h, %x1 = Me.ForeColor, 00000054h)
  loc_004B30DB: var_184 = Me.SaveProp(var_54, var_178, 00419D9Ch, 00000028h, %x1 = Me.ForeColor, 00000054h)
  loc_004B30E8: If Me.SaveProp(var_54, var_178, 00419D9Ch, 00000028h, %x1 <> Me.ForeColor, 00000054h) < 0 Then GoTo loc_004B310D
  loc_004B3105: var_204 = Me.SaveProp(var_54, var_178, 00419D9Ch, 00000028h, %x1 = Me.ForeColor, 00000054h)
  loc_004B310B: GoTo loc_004B3117
  loc_004B310D: var_204 = 0
  loc_004B3117: var_DC = 80020004h
  loc_004B3121: var_E4 = 10
  loc_004B312B: var_CC = 80020004h
  loc_004B3135: var_D4 = 10
  loc_004B313F: var_13C = "Sorteio RandÙmico"
  loc_004B3149: var_144 = 8
  loc_004B3175: var_5C = "A rodada com sorteio previsto para" & "vbCrLf"
  loc_004B3178: var_64 = 8
  loc_004B317F: var_FC = "foi Interrompida."
  loc_004B3189: var_104 = 8
  loc_004B3193: var_10C = &H420738
  loc_004B319D: var_114 = 8
  loc_004B31A7: var_11C = "vbCrLf"
  loc_004B31B1: var_124 = 8
  loc_004B31BB: var_12C = "Continuar a venda da mesma rodada ?"
  loc_004B31C5: var_134 = 8
  loc_004B31F5: 10 = 8 & "Continuar a venda da mesma rodada ?"
  loc_004B320A: 10 = 10 & "Continuar a venda da mesma rodada ?"
  loc_004B3250: MsgBox 10 & "Continuar a venda da mesma rodada ?" & "Continuar a venda da mesma rodada ?" & "Continuar a venda da mesma rodada ?", 292, &H8003, 10, 10
  loc_004B325B: setz cl
  loc_004B32CB: If word ptr var_188 = 0 Then GoTo loc_004B32DC
  loc_004B32CD: var_4 = &H1F
  loc_004B32DA: GoTo loc_004B32E1
  loc_004B32DC: GoTo loc_004B3845
  loc_004B32E1: GoTo loc_004B3598
  loc_004B32E6: var_4 = &H29
  loc_004B3300: Me.Caption = 8
  loc_004B3305: var_174 = %x1 = Me.ForeColor
  loc_004B3312: If var_30 >= 0 Then GoTo loc_004B3337
  loc_004B332F: var_208 = var_30
  loc_004B3335: GoTo loc_004B3341
  loc_004B3337: var_208 = 0
  loc_004B3341: 
  loc_004B3344: var_178 = var_30
  loc_004B334A: var_EC = "Dt"
  loc_004B3354: var_F4 = 8
  loc_004B33A0: Me.var_34 = Forms
  loc_004B33A5: var_17C = var_178
  loc_004B33B2: If var_178 >= 0 Then GoTo loc_004B33D7
  loc_004B33CF: var_20C = var_178
  loc_004B33D5: GoTo loc_004B33E1
  loc_004B33D7: var_20C = 0
  loc_004B33E1: 
  loc_004B33E4: var_180 = var_34
  loc_004B33FD: call Me.SaveProp(var_54, var_178, 00419D9Ch, 00000028h, %x1 = Me.ForeColor, 00000054h, var_54, 10)
  loc_004B3402: var_184 = Me.SaveProp(var_54, var_178, 00419D9Ch, 00000028h, %x1 = Me.ForeColor, 00000054h, var_54, 10)
  loc_004B340F: If Me.SaveProp(var_54, var_178, 00419D9Ch, 00000028h, %x1 <> Me.ForeColor, 00000054h) < 0 Then GoTo loc_004B3434
  loc_004B342C: var_210 = Me.SaveProp(var_54, var_178, 00419D9Ch, 00000028h, %x1 = Me.ForeColor, 00000054h, var_54, 10)
  loc_004B3432: GoTo loc_004B343E
  loc_004B3434: var_210 = 0
  loc_004B343E: var_AC = 80020004h
  loc_004B3448: var_B4 = 10
  loc_004B3452: var_9C = 80020004h
  loc_004B345C: var_A4 = 10
  loc_004B3466: var_10C = "Sorteio RandÙmico"
  loc_004B3470: var_114 = 8
  loc_004B3486: var_94 = 8
  loc_004B34B3: var_5C = "Iniciar rodada com sorteio previsto para" & "vbCrLf" & "vbCrLf"
  loc_004B34B6: var_64 = 8
  loc_004B34BD: var_FC = &H4207E4
  loc_004B34C7: var_104 = 8
  loc_004B34F7: 10 = 8 & &H4207E4
  loc_004B350C: 10 = 8 & &H4207E4
  loc_004B3513: MsgBox 8, 292, var_94, 10, 10
  loc_004B351E: setz dl
  loc_004B3582: If word ptr var_188 = 0 Then GoTo loc_004B3593
  loc_004B3584: var_4 = &H2B
  loc_004B3591: GoTo loc_004B3598
  loc_004B3593: GoTo loc_004B3845
  loc_004B3598: var_4 = &H35
  loc_004B35A8: var_4 = &H37
  loc_004B35C3: frmSorteioRandomico.Proc_15_19_4BA3C0(Me, var_24, var_168, 10, var_34)
  loc_004B35D2: If word ptr var_168 = 0 Then GoTo loc_004B3845
  loc_004B35D8: var_4 = &H39
  loc_004B35E8: var_4 = &H3B
  loc_004B35EF: var_EC = 0
  loc_004B35F9: var_F4 = 11
  loc_004B3652: Me.AutoSize
  loc_004B3661: var_4 = &H3D
  loc_004B3668: var_EC = FFFFFFFFh
  loc_004B3672: var_F4 = 11
  loc_004B36CB: Me.AutoSize
  loc_004B36DA: var_4 = &H3F
  loc_004B36E1: var_EC = FFFFFFFFh
  loc_004B36EB: var_F4 = 11
  loc_004B3744: var_30.AutoSize
  loc_004B3753: var_4 = &H41
  loc_004B375A: var_EC = 0
  loc_004B3764: var_F4 = 11
  loc_004B37BD: Me.AutoSize
  loc_004B37CC: var_4 = &H43
  loc_004B37D3: var_EC = 0
  loc_004B37DD: var_F4 = 11
  loc_004B3836: Me.AutoSize
  loc_004B3845: GoTo loc_004B3A50
  loc_004B384A: var_4 = &H4E
  loc_004B3859: var_2C = "cmdPlay_Click"
  loc_004B3867: var_28 = "frmSorteioRandomico"
  loc_004B3875: Proc_004D89D0(var_28, var_2C, ecx)
  loc_004B387A: var_1B4 = Proc_004D89D0(var_28, var_2C, ecx)
  loc_004B3899: var_214 = Proc_004D89D0(var_28, var_2C, ecx)
  loc_004B38A6: If Proc_004D89D0(var_28, var_2C, ecx) = 0 Then GoTo loc_004B38CC
  loc_004B38AF: If Proc_004D89D0(var_28, var_2C, ecx) = 0 Then GoTo loc_004B3A30
  loc_004B38BC: If Proc_004D89D0(var_28, var_2C, ecx) = 0 Then GoTo loc_004B3A41
  loc_004B38DE: Set var_34 = Err(10, 10, var_94)
  loc_004B38E4: var_17C = var_34
  loc_004B38EA: var_7C = 80020004h
  loc_004B38F1: var_84 = 10
  loc_004B38FB: var_6C = 80020004h
  loc_004B3902: var_74 = 10
  loc_004B3909: var_5C = 80020004h
  loc_004B3910: var_64 = 10
  loc_004B3917: var_4C = 80020004h
  loc_004B391E: var_54 = 10
  loc_004B3925: call Err
  loc_004B3936: var_174 = Err
  loc_004B3952: Unknown_VTable_Call[edx+1Ch]
  loc_004B3964: If var_178 >= 0 Then GoTo loc_004B3989
  loc_004B3987: GoTo loc_004B3993
  loc_004B3989: var_218 = 0
  loc_004B3993: 
  loc_004B39BC: Unknown_VTable_Call[eax+44h]
  loc_004B39CE: If var_34 >= 0 Then GoTo loc_004B39F3
  loc_004B39EB: var_21C = var_34
  loc_004B39F1: GoTo loc_004B39FD
  loc_004B39F3: var_21C = 0
  loc_004B39FD: 
  loc_004B3A2E: GoTo loc_004B3A50
  loc_004B3A30: var_4 = &H52
  loc_004B3A39: Resume
  loc_004B3A3F: GoTo loc_004B3A50
  loc_004B3A4A: Resume
  loc_004B3A50: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_178, 004188D4h, 00000044h, var_178, var_178, 004188D4h)
  loc_004B3A5B: GoTo loc_004B39DC
End Sub

Private Sub cmdConfRodada_UnknownEvent_9 '4B12A0
  Dim var_30 As Me
  loc_004B12C9: var_14 = &H407848
  loc_004B12E2: var_C = 0
  loc_004B12F5: var_4 = 1
  loc_004B12FC: var_4 = 2
  loc_004B1305: On Error Resume Next
  loc_004B132B: var_E0 = &H4DC0E8
  loc_004B1335: GoTo loc_004B1341
  loc_004B1337: var_E0 = &H4DC0E8
  loc_004B1341: 
  loc_004B1349: var_B8 = &H4DC0E8
  loc_004B134F: var_88 = 80020004h
  loc_004B1359: var_90 = 10
  loc_004B1363: var_78 = 1
  loc_004B136A: var_80 = 2
  loc_004B13D2: frmConfigGeralRodada.Show 1, edi
  loc_004B13E7: If var_BC >= 0 Then GoTo loc_004B140F
  loc_004B140D: GoTo loc_004B1419
  loc_004B140F: var_E4 = 0
  loc_004B1419: GoTo loc_004B161B
  loc_004B141E: var_4 = 7
  loc_004B142D: var_28 = "cmdConfRodada_Click"
  loc_004B143B: var_24 = "frmSorteioRandomico"
  loc_004B1449: Proc_004D89D0(var_28, edx, var_24)
  loc_004B144E: var_C8 = Proc_004D89D0(var_28, edx, var_24)
  loc_004B146D: var_E8 = Proc_004D89D0(var_28, edx, var_24)
  loc_004B147A: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004B14A0
  loc_004B1483: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004B15FB
  loc_004B1490: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004B160C
  loc_004B14A7: call Err(00418FA0h, 000002B0h, esi, ebx)
  loc_004B14B2: Set var_30 = Err(00418FA0h, 000002B0h, esi, ebx)
  loc_004B14B8: var_C0 = var_30
  loc_004B14BE: var_68 = 80020004h
  loc_004B14C5: var_70 = 10
  loc_004B14CC: var_58 = 80020004h
  loc_004B14D3: var_60 = 10
  loc_004B14DA: var_48 = 80020004h
  loc_004B14E1: var_50 = 10
  loc_004B14E8: var_38 = 80020004h
  loc_004B14EF: var_40 = 10
  loc_004B14F6: call Err
  loc_004B1507: var_B8 = Err
  loc_004B1523: Me.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_004B1528: var_BC = &H4DC0E8
  loc_004B1535: If var_BC >= 0 Then GoTo loc_004B155A
  loc_004B1552: var_EC = var_BC
  loc_004B1558: GoTo loc_004B1564
  loc_004B155A: var_EC = 0
  loc_004B1564: 
  loc_004B158A: Me = var_B4
  loc_004B158F: var_C4 = var_30
  loc_004B159C: If var_30 >= 0 Then GoTo loc_004B15C1
  loc_004B15B9: var_F0 = var_30
  loc_004B15BF: GoTo loc_004B15CB
  loc_004B15C1: var_F0 = 0
  loc_004B15CB: 
  loc_004B15F9: GoTo loc_004B161B
  loc_004B15FB: var_4 = 11
  loc_004B1604: Resume
  loc_004B160A: GoTo loc_004B161B
  loc_004B160C: var_4 = 13
  loc_004B1615: Resume
  loc_004B161B: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_004B1626: GoTo loc_004B166A
  loc_004B1669: Exit Sub
  loc_004B166A: Exit Sub
End Sub

Public Function AchaJogoRodadaAtual(pID_Rodada) '4CE2B0
  Dim var_3C As Variant
  Dim var_E0 As Variant
  Dim var_CC And var_D0 As Me
  loc_004CE2D9: var_14 = &H40B3D8
  loc_004CE2E0: var_10 = 0
  loc_004CE2E7: var_C = 0
  loc_004CE2FA: var_4 = 1
  loc_004CE30A: var_4 = 2
  loc_004CE313: On Error Resume Next
  loc_004CE339: var_118 = &H4DC064
  loc_004CE343: GoTo loc_004CE34F
  loc_004CE345: var_118 = &H4DC064
  loc_004CE34F: 
  loc_004CE35F: Set var_F4 = &H4DC064
  loc_004CE365: var_4 = 6
  loc_004CE383: .DispID_583
  loc_004CE39E: var_D8 = var_F4
  loc_004CE3BA: Unknown_VTable_Call[eax+000000DCh]
  loc_004CE3CF: If var_DC >= 0 Then GoTo loc_004CE3F7
  loc_004CE3EF: var_11C = var_DC
  loc_004CE3F5: GoTo loc_004CE401
  loc_004CE3F7: var_11C = 0
  loc_004CE40A: setnz cl
  loc_004CE431: If word ptr var_E0 = 0 Then GoTo loc_004CE4DE
  loc_004CE437: var_4 = 7
  loc_004CE455: Me.DispID_583
  loc_004CE46A: Set var_3C = var_F4
  loc_004CE470: var_D8 = var_3C
  loc_004CE485: var_F4 = envJogoBingo.Width
  loc_004CE49A: If var_F4 >= 0 Then GoTo loc_004CE4C2
  loc_004CE4BA: var_120 = var_3C
  loc_004CE4C0: GoTo loc_004CE4CC
  loc_004CE4C2: var_120 = 0
  loc_004CE4CC: 
  loc_004CE4DE: var_4 = 10
  loc_004CE4E8: var_90 = pID_Rodada
  loc_004CE4EE: var_98 = &H4003
  loc_004CE535: Me.DispID_1
  loc_004CE53E: var_4 = 12
  loc_004CE55C: Me.DispID_583
  loc_004CE571: Set var_3C = var_F4
  loc_004CE577: var_D8 = var_3C
  loc_004CE593: call Me.SaveProp(var_CC, var_F4, 00000000h, 00419CBCh, var_3C, 00419CCCh, 00000080h, 00000000h)
  loc_004CE598: var_DC = Me.SaveProp(var_CC, var_F4, 00000000h, 00419CBCh, var_3C, 00419CCCh, 00000080h, 00000000h)
  loc_004CE5A5: If var_DC >= 0 Then GoTo loc_004CE5CA
  loc_004CE5C2: var_124 = var_DC
  loc_004CE5C8: GoTo loc_004CE5D4
  loc_004CE5CA: var_124 = 0
  loc_004CE5D4: 
  loc_004CE5EB: Me.DispID_583
  loc_004CE600: Set var_40 = vbEmpty
  loc_004CE622: var_D0 = Me.Caption
  loc_004CE627: var_E4 = var_D0
  loc_004CE634: If var_D0 >= 0 Then GoTo loc_004CE659
  loc_004CE651: var_128 = var_D0
  loc_004CE657: GoTo loc_004CE663
  loc_004CE659: var_128 = 0
  loc_004CE663: 
  loc_004CE66A: cx = var_CC And var_D0
  loc_004CE671: var_E8 = var_CC And var_D0
  loc_004CE6A7: If var_CC And var_D0 = 0 Then GoTo loc_004CE771
  loc_004CE6AD: var_4 = 14
  loc_004CE6B4: call Beep(var_68, var_40, 00419CCCh, 00000050h, var_DC, 00000050h, var_DC, 00000000h, 00419CBCh)
  loc_004CE6BA: var_4 = 16
  loc_004CE6C1: call Beep
  loc_004CE6C7: var_4 = &H12
  loc_004CE6CE: var_80 = 80020004h
  loc_004CE6D5: var_88 = 10
  loc_004CE6DF: var_70 = 80020004h
  loc_004CE6E6: var_78 = 10
  loc_004CE6ED: var_A0 = "INICIAR RODADA"
  loc_004CE6F7: var_A8 = 8
  loc_004CE70A: var_68 = 8
  loc_004CE710: var_90 = "N„o existem Jogos Cadastrados ou Jogos j· realizados para a Rodada !"
  loc_004CE71A: var_98 = 8
  loc_004CE72D: var_58 = &H4003
  loc_004CE748: MsgBox var_58, 64, var_68, 10, 10
  loc_004CE76C: GoTo loc_004CFA5C
  loc_004CE771: var_4 = &H18
  loc_004CE78F: Me.DispID_583
  loc_004CE7A4: Set var_3C = var_F4
  loc_004CE7AA: var_D8 = var_3C
  loc_004CE7C3: Me.Caption = var_40
  loc_004CE7D5: If var_3C >= 0 Then GoTo loc_004CE7FA
  loc_004CE7F2: var_12C = var_3C
  loc_004CE7F8: GoTo loc_004CE804
  loc_004CE7FA: var_12C = 0
  loc_004CE804: 
  loc_004CE807: var_E0 = var_40
  loc_004CE80D: var_90 = "Cd_Jogada"
  loc_004CE817: var_98 = 8
  loc_004CE863: Me.var_44 = Forms
  loc_004CE868: var_E4 = var_E0
  loc_004CE875: If var_D0 >= 0 Then GoTo loc_004CE89A
  loc_004CE892: var_130 = var_D0
  loc_004CE898: GoTo loc_004CE8A4
  loc_004CE89A: var_130 = 0
  loc_004CE8A4: 
  loc_004CE8A7: var_E8 = var_44
  loc_004CE8C0: call Me.SaveProp(var_68, var_E0, 00419D9Ch, 00000028h, var_3C, 00419CCCh, 00000054h, var_F4)
  loc_004CE8C5: var_EC = Me.SaveProp(var_68, var_E0, 00419D9Ch, 00000028h, var_3C, 00419CCCh, 00000054h, var_F4)
  loc_004CE8D2: If Me.SaveProp(var_68, var_E0, 00419D9Ch, 00000028h, var_3C, 00419CCCh, 00000054h, var_F4) >= 0 Then GoTo loc_004CE8F7
  loc_004CE8EF: var_134 = var_CC And var_D0
  loc_004CE8F5: GoTo loc_004CE901
  loc_004CE8F7: var_134 = 0
  loc_004CE901: 
  loc_004CE90E: var_68 = CInt(var_CC And var_D0)
  loc_004CE914: var_CC = var_68
  loc_004CE92D: Proc_004A9530(pID_Rodada, var_68, var_D0)
  loc_004CE95C: var_4 = &H1A
  loc_004CE966: var_A0 = pID_Rodada
  loc_004CE96C: var_A8 = &H4003
  loc_004CE98D: Me.DispID_583
  loc_004CE9A2: Set var_3C = var_F4
  loc_004CE9A8: var_D8 = var_3C
  loc_004CE9C1: Me.Caption = var_40
  loc_004CE9D3: If var_3C >= 0 Then GoTo loc_004CE9F8
  loc_004CE9F0: var_138 = var_3C
  loc_004CE9F6: GoTo loc_004CEA02
  loc_004CE9F8: var_138 = 0
  loc_004CEA02: 
  loc_004CEA05: var_E0 = var_40
  loc_004CEA0B: var_90 = "Cd_Jogada"
  loc_004CEA15: var_98 = 8
  loc_004CEA61: Me.var_44 = Forms
  loc_004CEA66: var_E4 = var_E0
  loc_004CEA73: If var_D0 >= 0 Then GoTo loc_004CEA98
  loc_004CEA90: var_13C = var_D0
  loc_004CEA96: GoTo loc_004CEAA2
  loc_004CEA98: var_13C = 0
  loc_004CEAA2: 
  loc_004CEAA5: var_E8 = var_44
  loc_004CEABE: call Me.SaveProp(var_68, var_E0, 00419D9Ch, 00000028h, var_3C, 00419CCCh, 00000054h, var_F4)
  loc_004CEAC3: var_EC = Me.SaveProp(var_68, var_E0, 00419D9Ch, 00000028h, var_3C, 00419CCCh, 00000054h, var_F4)
  loc_004CEAD0: If Me.SaveProp(var_68, var_E0, 00419D9Ch, 00000028h, var_3C, 00419CCCh, 00000054h, var_F4) >= 0 Then GoTo loc_004CEAF5
  loc_004CEAED: var_140 = var_CC And var_D0
  loc_004CEAF3: GoTo loc_004CEAFF
  loc_004CEAF5: var_140 = 0
  loc_004CEAFF: 
  loc_004CEB03: Var_Ret_1 = CLng(var_68)
  loc_004CEB09: var_B0 = Var_Ret_1
  loc_004CEB0F: var_B8 = 3
  loc_004CEB32: var_144 = &H4DC064
  loc_004CEB3C: GoTo loc_004CEB48
  loc_004CEB3E: var_144 = &H4DC064
  loc_004CEB48: 
  loc_004CEBB6: .DispID_2
  loc_004CEBE9: var_4 = &H1C
  loc_004CEC07: .DispID_583
  loc_004CEC1C: Set var_3C = var_58
  loc_004CEC22: var_D8 = var_3C
  loc_004CEC3B: envJogoBingo.Caption = var_40
  loc_004CEC40: var_DC = var_3C
  loc_004CEC4D: If var_DC >= 0 Then GoTo loc_004CEC72
  loc_004CEC6A: var_148 = var_DC
  loc_004CEC70: GoTo loc_004CEC7C
  loc_004CEC72: var_148 = 0
  loc_004CEC7C: 
  loc_004CEC7F: var_E0 = var_40
  loc_004CEC85: var_90 = "Cd_Jogada"
  loc_004CEC8F: var_98 = 8
  loc_004CECDB: Me.var_44 = Forms
  loc_004CECE0: var_E4 = var_E0
  loc_004CECED: If var_D0 >= 0 Then GoTo loc_004CED12
  loc_004CED0A: var_14C = var_E0
  loc_004CED10: GoTo loc_004CED1C
  loc_004CED12: var_14C = 0
  loc_004CED1C: 
  loc_004CED1F: var_E8 = var_44
  loc_004CED38: call Me.SaveProp(var_68, var_E0, 00419D9Ch, 00000028h, var_3C, 00419CCCh, 00000054h, var_58)
  loc_004CED3D: var_EC = Me.SaveProp(var_68, var_E0, 00419D9Ch, 00000028h, var_3C, 00419CCCh, 00000054h, var_58)
  loc_004CED4A: If Me.SaveProp(var_68, var_E0, 00419D9Ch, 00000028h, var_3C, 00419CCCh, 00000054h, var_F4) >= 0 Then GoTo loc_004CED6F
  loc_004CED67: var_150 = Me.SaveProp(var_68, var_E0, 00419D9Ch, 00000028h, var_3C, 00419CCCh, 00000054h, var_58)
  loc_004CED6D: GoTo loc_004CED79
  loc_004CED6F: var_150 = 0
  loc_004CED79: var_A0 = &HFF
  loc_004CED83: var_A8 = &H8002
  loc_004CED98: Var_Ret_2 = (var_68 = 8)
  loc_004CED9E: var_F0 = Var_Ret_2
  loc_004CEDD8: If Var_Ret_2 = 0 Then GoTo loc_004CF023
  loc_004CEDDE: var_4 = &H1E
  loc_004CEDE5: call Beep(var_68, var_CC And var_D0, 00419CDCh, 00000034h)
  loc_004CEDEB: var_4 = &H20
  loc_004CEDF2: call Beep
  loc_004CEDF8: var_4 = &H22
  loc_004CEE16: Me.DispID_583
  loc_004CEE2B: Set var_3C = var_58
  loc_004CEE31: var_D8 = var_3C
  loc_004CEE4A: Me.Caption = var_40
  loc_004CEE5C: If var_3C >= 0 Then GoTo loc_004CEE81
  loc_004CEE79: var_154 = var_3C
  loc_004CEE7F: GoTo loc_004CEE8B
  loc_004CEE81: var_154 = 0
  loc_004CEE8B: 
  loc_004CEE8E: var_E0 = var_40
  loc_004CEE94: var_90 = "Descricao"
  loc_004CEE9E: var_98 = 8
  loc_004CEEEA: Me.var_44 = Forms
  loc_004CEEEF: var_E4 = var_E0
  loc_004CEEFC: If var_D0 >= 0 Then GoTo loc_004CEF21
  loc_004CEF19: var_158 = var_E0
  loc_004CEF1F: GoTo loc_004CEF2B
  loc_004CEF21: var_158 = 0
  loc_004CEF2B: 
  loc_004CEF45: var_E8 = Me
  loc_004CEF4E: var_110 = var_44
  loc_004CEF54: var_44 = 0
  loc_004CEF64: var_68 = 9
  loc_004CEF75: 10 = Left(9, 10)
  loc_004CEF83: var_34 = CStr(10)
  loc_004CEF99: Unknown_VTable_Call[edx+54h]
  loc_004CEFAB: If Me.SaveProp(var_68, var_E0, 00419D9Ch, 00000028h, var_3C, 00419CCCh, 00000054h, var_F4) >= 0 Then GoTo loc_004CEFD0
  loc_004CEFCE: GoTo loc_004CEFDA
  loc_004CEFD0: var_15C = 0
  loc_004CEFDA: 
  loc_004CF011: var_4 = &H24
  loc_004CF018: DoEvents
  loc_004CF01E: GoTo loc_004CFA5C
  loc_004CF023: var_4 = &H2A
  loc_004CF041: Label.DispID_4E1
  loc_004CF05C: var_D8 = var_F4
  loc_004CF078: Unknown_VTable_Call[edx+000000DCh]
  loc_004CF08D: If var_F4 >= 0 Then GoTo loc_004CF0B5
  loc_004CF0B3: GoTo loc_004CF0BF
  loc_004CF0B5: var_160 = 0
  loc_004CF0C8: setnz al
  loc_004CF0EF: If word ptr var_E0 = 0 Then GoTo loc_004CF19C
  loc_004CF0F5: var_4 = &H2B
  loc_004CF113: Label.DispID_4E1
  loc_004CF12E: var_D8 = var_58
  loc_004CF143: Unknown_VTable_Call[eax+00000080h]
  loc_004CF158: If var_DC >= 0 Then GoTo loc_004CF180
  loc_004CF178: var_164 = var_DC
  loc_004CF17E: GoTo loc_004CF18A
  loc_004CF180: var_164 = 0
  loc_004CF18A: 
  loc_004CF1BA: Label.DispID_583
  loc_004CF1CF: Set var_3C = vbEmpty
  loc_004CF1D5: var_D8 = var_3C
  loc_004CF1EE: Unknown_VTable_Call[eax+54h]
  loc_004CF200: If var_DC >= 0 Then GoTo loc_004CF225
  loc_004CF21D: var_168 = var_DC
  loc_004CF223: GoTo loc_004CF22F
  loc_004CF225: var_168 = 0
  loc_004CF22F: 
  loc_004CF232: var_E0 = var_40
  loc_004CF238: var_90 = "Cd_Jogada"
  loc_004CF242: var_98 = 8
  loc_004CF28E: 0 = lblStatus.VtFont
  loc_004CF293: var_E4 = var_E0
  loc_004CF2A0: If var_D0 >= 0 Then GoTo loc_004CF2C5
  loc_004CF2BD: var_16C = var_E0
  loc_004CF2C3: GoTo loc_004CF2CF
  loc_004CF2C5: var_16C = 0
  loc_004CF2CF: 
  loc_004CF2EB: call Me.SaveProp(9, var_E0, 00419D9Ch, 00000028h, var_3C, 00419CCCh, 00000054h, var_3C)
  loc_004CF2F0: var_EC = Me.SaveProp(9, var_E0, 00419D9Ch, 00000028h, var_3C, 00419CCCh, 00000054h, var_3C)
  loc_004CF2FD: If Me.SaveProp(var_68, var_E0, 00419D9Ch, 00000028h, var_3C, 00419CCCh, 00000054h, var_F4) >= 0 Then GoTo loc_004CF322
  loc_004CF31A: var_170 = Me.SaveProp(9, var_E0, 00419D9Ch, 00000028h, var_3C, 00419CCCh, 00000054h, var_3C)
  loc_004CF320: GoTo loc_004CF32C
  loc_004CF322: var_170 = 0
  loc_004CF32C: 
  loc_004CF330: Var_Ret_3 = CLng(9)
  loc_004CF336: var_A0 = Var_Ret_3
  loc_004CF33C: var_A8 = 3
  loc_004CF383: Me.DispID_1
  loc_004CF3B6: var_4 = &H30
  loc_004CF3D4: Me.DispID_583
  loc_004CF3E9: Set var_3C = var_58
  loc_004CF3EF: var_D8 = var_3C
  loc_004CF408: Me.Caption = var_40
  loc_004CF40D: var_DC = var_3C
  loc_004CF41A: If var_DC >= 0 Then GoTo loc_004CF43F
  loc_004CF437: var_174 = var_DC
  loc_004CF43D: GoTo loc_004CF449
  loc_004CF43F: var_174 = 0
  loc_004CF449: 
  loc_004CF44C: var_E0 = var_40
  loc_004CF452: var_90 = "Cd_Jogada"
  loc_004CF45C: var_98 = 8
  loc_004CF4A8: Me.0 = Forms
  loc_004CF4AD: var_E4 = var_E0
  loc_004CF4BA: If var_D0 >= 0 Then GoTo loc_004CF4DF
  loc_004CF4D7: var_178 = var_E0
  loc_004CF4DD: GoTo loc_004CF4E9
  loc_004CF4DF: var_178 = 0
  loc_004CF4E9: 
  loc_004CF505: call Me.SaveProp(9, var_E0, 00419D9Ch, 00000028h, var_3C, 00419CCCh, 00000054h, var_58)
  loc_004CF50A: var_EC = Me.SaveProp(9, var_E0, 00419D9Ch, 00000028h, var_3C, 00419CCCh, 00000054h, var_58)
  loc_004CF517: If Me.SaveProp(var_68, var_E0, 00419D9Ch, 00000028h, var_3C, 00419CCCh, 00000054h, var_F4) >= 0 Then GoTo loc_004CF53C
  loc_004CF534: var_17C = Me.SaveProp(9, var_E0, 00419D9Ch, 00000028h, var_3C, 00419CCCh, 00000054h, var_58)
  loc_004CF53A: GoTo loc_004CF546
  loc_004CF53C: var_17C = 0
  loc_004CF546: 
  loc_004CF54A: Var_Ret_4 = CLng(9)
  loc_004CF580: var_4 = &H32
  loc_004CF59E: Me.DispID_4E1
  loc_004CF5B9: var_D8 = var_58
  loc_004CF5D5: call Me.SaveProp(9, var_58, 00000000h, 00419CBCh, 9, var_CC And var_D0, 00419CDCh, 00000034h)
  loc_004CF5DA: var_DC = Me.SaveProp(9, var_58, 00000000h, 00419CBCh, 9, var_CC And var_D0, 00419CDCh, 00000034h)
  loc_004CF5E7: If var_DC >= 0 Then GoTo loc_004CF60C
  loc_004CF604: var_180 = var_DC
  loc_004CF60A: GoTo loc_004CF616
  loc_004CF60C: var_180 = 0
  loc_004CF616: 
  loc_004CF62D: Me.DispID_4E1
  loc_004CF642: Set var_40 = vbEmpty
  loc_004CF648: var_E0 = var_40
  loc_004CF664: var_D0 = Me.Caption
  loc_004CF669: var_E4 = var_D0
  loc_004CF676: If var_D0 >= 0 Then GoTo loc_004CF69B
  loc_004CF693: var_184 = var_D0
  loc_004CF699: GoTo loc_004CF6A5
  loc_004CF69B: var_184 = 0
  loc_004CF6A5: 
  loc_004CF6AC: cx = 9 And var_D0
  loc_004CF6B6: var_E8 = Not (9 And var_D0)
  loc_004CF6EC: If var_CC And var_D0 = 0 Then GoTo loc_004CF995
  loc_004CF6F2: var_4 = &H34
  loc_004CF710: Me.DispID_4E1
  loc_004CF725: Set var_3C = var_CC And var_D0
  loc_004CF72B: var_D8 = var_3C
  loc_004CF744: Me.Caption = var_40
  loc_004CF749: var_DC = var_3C
  loc_004CF756: If var_DC >= 0 Then GoTo loc_004CF77B
  loc_004CF773: var_188 = var_DC
  loc_004CF779: GoTo loc_004CF785
  loc_004CF77B: var_188 = 0
  loc_004CF785: 
  loc_004CF788: var_E0 = var_40
  loc_004CF78E: var_90 = "Descricao"
  loc_004CF798: var_98 = 8
  loc_004CF7E4: Me.0 = Forms
  loc_004CF7E9: var_E4 = var_E0
  loc_004CF7F6: If var_D0 >= 0 Then GoTo loc_004CF81B
  loc_004CF813: var_18C = var_E0
  loc_004CF819: GoTo loc_004CF825
  loc_004CF81B: var_18C = 0
  loc_004CF825: 
  loc_004CF83F: var_E8 = var_48
  loc_004CF84E: var_44 = 0
  loc_004CF85B: var_60 = var_114
  loc_004CF86F: 10 = Left(9, 10)
  loc_004CF87D: var_34 = CStr(10)
  loc_004CF893: Unknown_VTable_Call[ecx+54h]
  loc_004CF8A5: If Me.SaveProp(9, var_E0, 00419D9Ch, 00000028h, var_3C, 00419CCCh, 00000054h, var_F4) >= 0 Then GoTo loc_004CF8CA
  loc_004CF8C2: var_190 = var_CC And var_D0
  loc_004CF8C8: GoTo loc_004CF8D4
  loc_004CF8CA: var_190 = 0
  loc_004CF8D4: 
  loc_004CF90B: var_4 = &H36
  loc_004CF926: Set var_3C = var_3C
  loc_004CF92C: var_D8 = var_3C
  loc_004CF946: Unknown_VTable_Call[ecx+54h]
  loc_004CF958: If var_DC >= 0 Then GoTo loc_004CF97D
  loc_004CF975: var_194 = var_3C
  loc_004CF97B: GoTo loc_004CF987
  loc_004CF97D: var_194 = 0
  loc_004CF987: 
  loc_004CF990: GoTo loc_004CFA1A
  loc_004CF995: var_4 = &H3A
  loc_004CF9B0: Set var_3C = var_3C
  loc_004CF9B6: var_D8 = var_3C
  loc_004CF9D0: Unknown_VTable_Call[ecx+54h]
  loc_004CF9E2: If var_DC >= 0 Then GoTo loc_004CFA07
  loc_004CF9FF: var_198 = var_3C
  loc_004CFA05: GoTo loc_004CFA11
  loc_004CFA07: var_198 = 0
  loc_004CFA11: 
  loc_004CFA1A: var_4 = &H3E
  loc_004CFA2A: Set var_F4 = 0
  loc_004CFA30: var_4 = &H40
  loc_004CFA37: var_90 = FFFFFFFFh
  loc_004CFA41: var_98 = 11
  loc_004CFA54: var_30 = &H4003
  loc_004CFA5A: GoTo loc_004CFA86
  loc_004CFA5C: var_4 = &H46
  loc_004CFA63: var_90 = 0
  loc_004CFA6D: var_98 = 11
  loc_004CFA80: var_30 = &H4003
  loc_004CFA86: GoTo loc_004CFC91
  loc_004CFA8B: var_4 = &H4B
  loc_004CFA9A: var_38 = "AchaJogoRodadaAtual"
  loc_004CFAA8: var_34 = "frmSorteioRandomico"
  loc_004CFAB6: Proc_004D89D0(var_38, edx, var_34)
  loc_004CFABB: var_F8 = Proc_004D89D0(var_38, edx, var_34)
  loc_004CFADA: var_19C = Proc_004D89D0(var_38, edx, var_34)
  loc_004CFAE7: If Proc_004D89D0(var_38, edx, var_34) = 0 Then GoTo loc_004CFB0D
  loc_004CFAF0: If Proc_004D89D0(var_38, edx, var_34) = 0 Then GoTo loc_004CFC71
  loc_004CFAFD: If Proc_004D89D0(var_38, edx, var_34) = 0 Then GoTo loc_004CFC82
  loc_004CFB14: call Err(00419F6Ch, 00000054h, var_3C, "Sem Jogo")
  loc_004CFB25: var_E0 = Err(00419F6Ch, 00000054h, var_3C, "Sem Jogo")
  loc_004CFB2B: var_80 = 80020004h
  loc_004CFB32: var_88 = 10
  loc_004CFB3C: var_70 = 80020004h
  loc_004CFB43: var_78 = 10
  loc_004CFB4A: var_60 = 80020004h
  loc_004CFB51: var_68 = 10
  loc_004CFB58: var_50 = 80020004h
  loc_004CFB5F: var_58 = 10
  loc_004CFB66: call Err
  loc_004CFB77: var_D8 = Err
  loc_004CFB93: var_D4 = lblStatus.Backdrop
  loc_004CFB98: var_DC = var_D4
  loc_004CFBA5: If var_DC >= 0 Then GoTo loc_004CFBCA
  loc_004CFBC2: var_1A0 = var_DC
  loc_004CFBC8: GoTo loc_004CFBD4
  loc_004CFBCA: var_1A0 = 0
  loc_004CFBD4: 
  loc_004CFBFD: Me = var_D4
  loc_004CFC02: var_E4 = var_E0
  loc_004CFC0F: If var_D0 >= 0 Then GoTo loc_004CFC34
  loc_004CFC2C: var_1A4 = var_E0
  loc_004CFC32: GoTo loc_004CFC3E
  loc_004CFC34: var_1A4 = 0
  loc_004CFC3E: 
  loc_004CFC6F: GoTo loc_004CFC91
  loc_004CFC71: var_4 = &H4F
  loc_004CFC7A: Resume
  loc_004CFC80: GoTo loc_004CFC91
  loc_004CFC8B: Resume
  loc_004CFC91: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_E0, 004188D4h, 00000044h, 10, var_E0, 004188D4h)
  loc_004CFC9C: GoTo loc_004CFCFE
  loc_004CFCA1: edx = 0 And 00000004h
  loc_004CFCFD: Exit Sub
  loc_004CFCFE: 
End Function

Public Sub AtuInfoRodada() '4D4E40
  Dim var_F0 As Me
  Dim var_4C As Me
  Dim var_50 As Me
  Dim var_DC As Label
  loc_004D4E69: var_14 = &H40C008
  loc_004D4E70: var_10 = 0
  loc_004D4E77: var_C = 0
  loc_004D4E8A: var_4 = 1
  loc_004D4E91: var_4 = 2
  loc_004D4E9A: On Error Resume Next
  loc_004D4EC0: var_114 = &H4DC064
  loc_004D4ECA: GoTo loc_004D4ED6
  loc_004D4ECC: var_114 = &H4DC064
  loc_004D4ED6: 
  loc_004D4F0F: var_118 = &H4DC064
  loc_004D4F19: GoTo loc_004D4F25
  loc_004D4F1B: var_118 = &H4DC064
  loc_004D4F25: 
  loc_004D4F3E: .DispID_596
  loc_004D4F56: Set var_F0 = var_F0
  loc_004D4F65: var_4 = 8
  loc_004D4F82: Unknown_VTable_Call[edx+000000DCh]
  loc_004D4F97: If var_DC >= 0 Then GoTo loc_004D4FBF
  loc_004D4FBD: GoTo loc_004D4FC9
  loc_004D4FBF: var_11C = 0
  loc_004D4FD0: If var_D8 = 0 Then GoTo loc_004D502F
  loc_004D4FD2: var_4 = 9
  loc_004D4FE8: var_F0 = envJogoBingo.Width
  loc_004D4FFD: If var_F0 >= 0 Then GoTo loc_004D5025
  loc_004D501D: var_120 = var_F0
  loc_004D5023: GoTo loc_004D502F
  loc_004D5025: var_120 = 0
  loc_004D504F: var_124 = &H4DC064
  loc_004D5059: GoTo loc_004D5065
  loc_004D505B: var_124 = &H4DC064
  loc_004D5065: 
  loc_004D507E: var_4 = 14
  loc_004D509D: var_DC = var_4C
  loc_004D50AA: If var_DC >= 0 Then GoTo loc_004D50CF
  loc_004D50C7: var_128 = var_DC
  loc_004D50CD: GoTo loc_004D50D9
  loc_004D50CF: var_128 = 0
  loc_004D50D9: 
  loc_004D50DC: var_E0 = var_4C
  loc_004D50E2: var_98 = "ID_Rodada"
  loc_004D50EC: var_A0 = 8
  loc_004D5138: Me.var_50 = Forms
  loc_004D513D: var_E4 = var_4C
  loc_004D514A: If var_4C >= 0 Then GoTo loc_004D516F
  loc_004D5167: var_12C = var_4C
  loc_004D516D: GoTo loc_004D5179
  loc_004D516F: var_12C = 0
  loc_004D5179: 
  loc_004D517C: var_E8 = var_50
  loc_004D5195: call Me.SaveProp(var_60, var_4C, 00419D9Ch, 00000028h, var_F0, 00419CCCh, 00000054h, 00419CCCh)
  loc_004D519A: var_EC = Me.SaveProp(var_60, var_4C, 00419D9Ch, 00000028h, var_F0, 00419CCCh, 00000054h, 00419CCCh)
  loc_004D51A7: If Me.SaveProp(var_60, var_4C, 00419D9Ch, 00000028h, var_F0, 00419CCCh, 00000054h, 00419CCCh) >= 0 Then GoTo loc_004D51CC
  loc_004D51C4: var_130 = Me.SaveProp(var_60, var_4C, 00419D9Ch, 00000028h, var_F0, 00419CCCh, 00000054h, 00419CCCh)
  loc_004D51CA: GoTo loc_004D51D6
  loc_004D51CC: var_130 = 0
  loc_004D51D6: 
  loc_004D51DA: Var_Ret_1 = CLng(var_60)
  loc_004D5202: var_4 = 16
  loc_004D521C: Me.Caption = var_4C
  loc_004D5221: var_DC = var_F0
  loc_004D522E: If var_DC >= 0 Then GoTo loc_004D5253
  loc_004D524B: var_134 = var_DC
  loc_004D5251: GoTo loc_004D525D
  loc_004D5253: var_134 = 0
  loc_004D525D: 
  loc_004D5260: var_E0 = var_4C
  loc_004D5266: var_98 = "Cd_Rodada"
  loc_004D5270: var_A0 = 8
  loc_004D52BC: Me.var_50 = Forms
  loc_004D52C1: var_E4 = var_4C
  loc_004D52CE: If var_4C >= 0 Then GoTo loc_004D52F3
  loc_004D52EB: var_138 = var_4C
  loc_004D52F1: GoTo loc_004D52FD
  loc_004D52F3: var_138 = 0
  loc_004D52FD: 
  loc_004D5300: var_E8 = var_50
  loc_004D5319: call Me.SaveProp(var_60, var_4C, 00419D9Ch, 00000028h, var_F0, 00419CCCh, 00000054h, var_50)
  loc_004D531E: var_EC = Me.SaveProp(var_60, var_4C, 00419D9Ch, 00000028h, var_F0, 00419CCCh, 00000054h, var_50)
  loc_004D532B: If Me.SaveProp(var_60, var_4C, 00419D9Ch, 00000028h, var_F0, 00419CCCh, 00000054h, 00419CCCh) >= 0 Then GoTo loc_004D5350
  loc_004D5348: var_13C = Me.SaveProp(var_60, var_4C, 00419D9Ch, 00000028h, var_F0, 00419CCCh, 00000054h, var_50)
  loc_004D534E: GoTo loc_004D535A
  loc_004D5350: var_13C = 0
  loc_004D535A: 
  loc_004D535E: var_60 = CInt(var_50)
  loc_004D5387: var_4 = &H12
  loc_004D53A1: Me.Caption = var_4C
  loc_004D53A6: var_DC = var_F0
  loc_004D53B3: If var_DC >= 0 Then GoTo loc_004D53D8
  loc_004D53D0: var_140 = var_DC
  loc_004D53D6: GoTo loc_004D53E2
  loc_004D53D8: var_140 = 0
  loc_004D53E2: 
  loc_004D53E5: var_E0 = var_4C
  loc_004D53EB: var_98 = "TipoRodada"
  loc_004D53F5: var_A0 = 8
  loc_004D5441: Me.var_50 = Forms
  loc_004D5446: var_E4 = var_4C
  loc_004D5453: If var_4C >= 0 Then GoTo loc_004D5478
  loc_004D5470: var_144 = var_4C
  loc_004D5476: GoTo loc_004D5482
  loc_004D5478: var_144 = 0
  loc_004D5482: 
  loc_004D5485: var_E8 = var_50
  loc_004D549E: call Me.SaveProp(var_60, var_4C, 00419D9Ch, 00000028h, var_F0, 00419CCCh, 00000054h, 00419CDCh)
  loc_004D54A3: var_EC = Me.SaveProp(var_60, var_4C, 00419D9Ch, 00000028h, var_F0, 00419CCCh, 00000054h, 00419CDCh)
  loc_004D54B0: If Me.SaveProp(var_60, var_4C, 00419D9Ch, 00000028h, var_F0, 00419CCCh, 00000054h, 00419CCCh) >= 0 Then GoTo loc_004D54D5
  loc_004D54CD: var_148 = Me.SaveProp(var_60, var_4C, 00419D9Ch, 00000028h, var_F0, 00419CCCh, 00000054h, 00419CDCh)
  loc_004D54D3: GoTo loc_004D54DF
  loc_004D54D5: var_148 = 0
  loc_004D54DF: 
  loc_004D54E3: Var_Ret_2 = CLng(var_60)
  loc_004D550B: var_4 = &H14
  loc_004D5525: Me.Caption = var_4C
  loc_004D552A: var_DC = var_F0
  loc_004D5537: If var_DC >= 0 Then GoTo loc_004D555C
  loc_004D5554: var_14C = var_DC
  loc_004D555A: GoTo loc_004D5566
  loc_004D555C: var_14C = 0
  loc_004D5566: 
  loc_004D5569: var_E0 = var_4C
  loc_004D556F: var_98 = "Vl_Linha"
  loc_004D5579: var_A0 = 8
  loc_004D55C5: Me.var_50 = Forms
  loc_004D55CA: var_E4 = var_4C
  loc_004D55D7: If var_4C >= 0 Then GoTo loc_004D55FC
  loc_004D55F4: var_150 = var_4C
  loc_004D55FA: GoTo loc_004D5606
  loc_004D55FC: var_150 = 0
  loc_004D5606: 
  loc_004D5609: var_10C = var_50
  loc_004D560F: var_50 = 0
  loc_004D561F: var_60 = 9
  loc_004D562C: var_30 = 9
  loc_004D563B: var_4 = &H16
  loc_004D5655: Me.Caption = var_4C
  loc_004D565A: var_DC = var_F0
  loc_004D5667: If var_DC >= 0 Then GoTo loc_004D568C
  loc_004D5684: var_154 = var_DC
  loc_004D568A: GoTo loc_004D5696
  loc_004D568C: var_154 = 0
  loc_004D5696: 
  loc_004D5699: var_E0 = var_4C
  loc_004D569F: var_98 = "Vl_Bingo"
  loc_004D56A9: var_A0 = 8
  loc_004D56F5: Me.0 = Forms
  loc_004D56FA: var_E4 = var_4C
  loc_004D5707: If var_4C >= 0 Then GoTo loc_004D572C
  loc_004D5724: var_158 = var_4C
  loc_004D572A: GoTo loc_004D5736
  loc_004D572C: var_158 = 0
  loc_004D5736: 
  loc_004D573F: var_50 = 0
  loc_004D574C: var_58 = var_110
  loc_004D574F: var_60 = 9
  loc_004D575C: var_40 = 9
  loc_004D576B: var_4 = &H18
  loc_004D577B: Set var_F0 = 0
  loc_004D5781: var_4 = &H1A
  loc_004D579C: Set var_4C = var_4C
  loc_004D57A2: var_DC = var_4C
  loc_004D57A8: var_A8 = "Rodada N∫"
  loc_004D57B2: var_B0 = 8
  loc_004D57D1: var_A0 = &H4002
  loc_004D57ED: Proc_004ADD10(9, 8, var_D4)
  loc_004D580C: var_44 = CStr(8 & Me)
  loc_004D5822: Unknown_VTable_Call[eax+54h]
  loc_004D5834: If var_4C >= 0 Then GoTo loc_004D5859
  loc_004D5851: var_15C = var_4C
  loc_004D5857: GoTo loc_004D5863
  loc_004D5859: var_15C = 0
  loc_004D5863: 
  loc_004D5888: var_4 = &H1C
  loc_004D58A3: Set var_4C = Me
  loc_004D58A9: var_DC = var_4C
  loc_004D58B6: Proc_004872C0(var_4C, Me, Me)
  loc_004D58C0: var_44 = Proc_004872C0(var_4C, Me, Me)
  loc_004D58D6: Unknown_VTable_Call[eax+54h]
  loc_004D58E8: If var_4C >= 0 Then GoTo loc_004D590D
  loc_004D5905: var_160 = var_4C
  loc_004D590B: GoTo loc_004D5917
  loc_004D590D: var_160 = 0
  loc_004D5917: 
  loc_004D5929: var_4 = &H1E
  loc_004D5944: Set var_4C = Me
  loc_004D5963: Unknown_VTable_Call[ecx+50h]
  loc_004D5975: If var_4C >= 0 Then GoTo loc_004D599A
  loc_004D5992: var_164 = var_4C
  loc_004D5998: GoTo loc_004D59A4
  loc_004D599A: var_164 = 0
  loc_004D59A4: 
  loc_004D59B3: setnle cl
  loc_004D59DA: If var_4C = 0 Then GoTo loc_004D5AF2
  loc_004D59E0: var_4 = &H20
  loc_004D59FB: Set var_4C = Me
  loc_004D5A01: var_DC = var_4C
  loc_004D5A18: Unknown_VTable_Call[edx+7Ch]
  loc_004D5A2A: If var_4C >= 0 Then GoTo loc_004D5A4F
  loc_004D5A4D: GoTo loc_004D5A59
  loc_004D5A4F: var_168 = 0
  loc_004D5A59: 
  loc_004D5A62: var_4 = &H22
  loc_004D5A7D: Set var_4C = Me
  loc_004D5A83: var_DC = var_4C
  loc_004D5A9D: Unknown_VTable_Call[edx+0000008Ch]
  loc_004D5AB2: If var_4C >= 0 Then GoTo loc_004D5ADA
  loc_004D5AD8: GoTo loc_004D5AE4
  loc_004D5ADA: var_16C = 0
  loc_004D5AE4: 
  loc_004D5AED: GoTo loc_004D5C02
  loc_004D5AF2: var_4 = &H26
  loc_004D5B0D: Set var_4C = Me
  loc_004D5B13: var_DC = var_4C
  loc_004D5B2D: Unknown_VTable_Call[edx+7Ch]
  loc_004D5B3F: If var_4C >= 0 Then GoTo loc_004D5B64
  loc_004D5B62: GoTo loc_004D5B6E
  loc_004D5B64: var_170 = 0
  loc_004D5B6E: 
  loc_004D5B77: var_4 = &H28
  loc_004D5B92: Set var_4C = Me
  loc_004D5B98: var_DC = var_4C
  loc_004D5BB2: Unknown_VTable_Call[edx+0000008Ch]
  loc_004D5BC7: If var_4C >= 0 Then GoTo loc_004D5BEF
  loc_004D5BED: GoTo loc_004D5BF9
  loc_004D5BEF: var_174 = 0
  loc_004D5BF9: 
  loc_004D5C02: var_4 = &H2C
  loc_004D5C12: frmSorteioRandomico.Proc_15_23_4BF5E0(Me, var_DC, 00419F6Ch, 0000008Ch, var_DC)
  loc_004D5C18: GoTo loc_004D5E26
  loc_004D5C1D: var_4 = &H2F
  loc_004D5C2C: var_48 = "AtuInfoRodada"
  loc_004D5C3A: var_44 = "frmSorteioRandomico"
  loc_004D5C48: Proc_004D89D0(var_48, edx, var_44)
  loc_004D5C4D: var_F4 = Proc_004D89D0(var_48, edx, var_44)
  loc_004D5C6C: var_178 = Proc_004D89D0(var_48, edx, var_44)
  loc_004D5C79: If Proc_004D89D0(var_48, edx, var_44) = 0 Then GoTo loc_004D5C9F
  loc_004D5C82: If Proc_004D89D0(var_48, edx, var_44) = 0 Then GoTo loc_004D5E06
  loc_004D5C8F: If Proc_004D89D0(var_48, edx, var_44) = 0 Then GoTo loc_004D5E17
  loc_004D5CA6: call Err(Me, var_DC, 00419F6Ch)
  loc_004D5CB1: Set 0 = Err(Me, var_DC, 00419F6Ch)
  loc_004D5CB7: var_E4 = Err(Me, var_DC, 00419F6Ch)
  loc_004D5CBD: var_88 = 80020004h
  loc_004D5CC7: var_90 = 10
  loc_004D5CD1: var_78 = 80020004h
  loc_004D5CD8: var_80 = 10
  loc_004D5CDF: var_68 = 80020004h
  loc_004D5CE6: var_70 = 10
  loc_004D5CED: var_58 = 80020004h
  loc_004D5CF4: var_60 = 10
  loc_004D5CFB: call Err
  loc_004D5D06: Set var_4C = Err
  loc_004D5D0C: var_DC = var_4C
  loc_004D5D28: var_D8 = lblTipoRodada.Backdrop
  loc_004D5D2D: var_E0 = var_D8
  loc_004D5D3A: If var_4C >= 0 Then GoTo loc_004D5D5F
  loc_004D5D57: var_17C = var_4C
  loc_004D5D5D: GoTo loc_004D5D69
  loc_004D5D5F: var_17C = 0
  loc_004D5D69: 
  loc_004D5D92: Me = var_D8
  loc_004D5D97: var_E8 = var_4C
  loc_004D5DA4: If 0 >= 0 Then GoTo loc_004D5DC9
  loc_004D5DC1: var_180 = var_4C
  loc_004D5DC7: GoTo loc_004D5DD3
  loc_004D5DC9: var_180 = 0
  loc_004D5DD3: 
  loc_004D5E04: GoTo loc_004D5E26
  loc_004D5E06: var_4 = &H33
  loc_004D5E0F: Resume
  loc_004D5E15: GoTo loc_004D5E26
  loc_004D5E20: Resume
  loc_004D5E26: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, 0, var_4C, 004188D4h, 00000044h, 0, var_4C)
  loc_004D5E32: GoTo loc_004D5E79
  loc_004D5E78: Exit Sub
  loc_004D5E79: 
End Sub

Public Sub Proc_15_18_4B0730
  Dim var_E4 As Timer
  Dim var_2C As SSCommand
  loc_004B0759: var_14 = &H407688
  loc_004B0760: var_10 = 0
  loc_004B0767: var_C = 0
  loc_004B076E: var_4 = 1
  loc_004B0775: var_4 = 2
  loc_004B077E: On Error Resume Next
  loc_004B0784: var_4 = 4
  loc_004B079A: If IsMissing(arg_C) = 0 Then GoTo loc_004B07C6
  loc_004B079C: var_4 = 5
  loc_004B07A3: var_88 = FFFFFFFFh
  loc_004B07AD: var_90 = 11
  loc_004B07C0: call __vbaVargVarMove(00000001h, edi, esi, ebx)
  loc_004B07C6: var_4 = 8
  loc_004B07D6: call __vbaVarVargNofree
  loc_004B07E8: If CBool(__vbaVarVargNofree) = 0 Then GoTo loc_004B08AE
  loc_004B07EE: var_4 = 10
  loc_004B07F5: var_68 = 80020004h
  loc_004B07FC: var_70 = 10
  loc_004B0803: var_58 = 80020004h
  loc_004B080A: var_60 = 10
  loc_004B0811: var_98 = "Sorteio RandÙmico"
  loc_004B081B: var_A0 = 8
  loc_004B0834: var_88 = "Confirma InterrupÁ„o da rodada ?"
  loc_004B083E: var_90 = 8
  loc_004B0851: var_40 = 11
  loc_004B086C: MsgBox var_40, 292, 8, 10, 10
  loc_004B0877: setnz cl
  loc_004B08A7: If word ptr var_E4 = 0 Then GoTo loc_004B08AE
  loc_004B08A9: GoTo loc_004B102C
  loc_004B08AE: var_4 = &H12
  loc_004B08CF: var_E4 = Me
  loc_004B08E6: tmrSorteio.Enabled = False
  loc_004B08EB: var_E8 = var_E4
  loc_004B08F8: If var_E4 >= 0 Then GoTo loc_004B091D
  loc_004B0915: var_10C = var_E4
  loc_004B091B: GoTo loc_004B0927
  loc_004B091D: var_10C = 0
  loc_004B0927: 
  loc_004B0957: var_98 = "Rodada N∫"
  loc_004B0961: var_A0 = 8
  loc_004B0980: var_90 = &H4002
  loc_004B099C: Proc_004ADD10(var_D4, var_40, 11)
  loc_004B09A1: var_A8 = "- Interrompida !!!"
  loc_004B09AB: var_B0 = 8
  loc_004B09B5: var_B8 = "vbCrLf"
  loc_004B09BF: var_C0 = 8
  loc_004B09C9: var_C8 = "A PrÈ-Venda foi desabilidata."
  loc_004B09D3: var_D0 = 8
  loc_004B09FE: 10 = 8 & "A PrÈ-Venda foi desabilidata." & "A PrÈ-Venda foi desabilidata."
  loc_004B0A10: 10 = 8 & "A PrÈ-Venda foi desabilidata."
  loc_004B0A2D: var_24 = CStr(10 & "A PrÈ-Venda foi desabilidata.")
  loc_004B0A43: Unknown_VTable_Call[edx+54h]
  loc_004B0A55: If Me >= 0 Then GoTo loc_004B0A7A
  loc_004B0A78: GoTo loc_004B0A84
  loc_004B0A7A: var_110 = 0
  loc_004B0A84: 
  loc_004B0AB5: var_4 = &H16
  loc_004B0AD6: var_E4 = var_2C
  loc_004B0AF0: Unknown_VTable_Call[ecx+6Ch]
  loc_004B0B02: If var_E4 >= 0 Then GoTo loc_004B0B27
  loc_004B0B1F: var_114 = var_E4
  loc_004B0B25: GoTo loc_004B0B31
  loc_004B0B27: var_114 = 0
  loc_004B0B31: 
  loc_004B0B3A: var_4 = &H18
  loc_004B0B5B: var_E4 = var_2C
  loc_004B0B75: Unknown_VTable_Call[ecx+0000008Ch]
  loc_004B0B8A: If var_E4 >= 0 Then GoTo loc_004B0BB2
  loc_004B0BAA: var_118 = var_E4
  loc_004B0BB0: GoTo loc_004B0BBC
  loc_004B0BB2: var_118 = 0
  loc_004B0BBC: 
  loc_004B0BC5: var_4 = &H1A
  loc_004B0BE6: var_E4 = var_2C
  loc_004B0C00: Unknown_VTable_Call[ecx+7Ch]
  loc_004B0C12: If var_E4 >= 0 Then GoTo loc_004B0C37
  loc_004B0C2F: var_11C = var_E4
  loc_004B0C35: GoTo loc_004B0C41
  loc_004B0C37: var_11C = 0
  loc_004B0C41: 
  loc_004B0C4A: var_4 = &H1C
  loc_004B0C6B: var_E4 = var_2C
  loc_004B0C80: Unknown_VTable_Call[ecx+000001C8h]
  loc_004B0C95: If var_E4 >= 0 Then GoTo loc_004B0CBD
  loc_004B0CB5: var_120 = var_E4
  loc_004B0CBB: GoTo loc_004B0CC7
  loc_004B0CBD: var_120 = 0
  loc_004B0CC7: 
  loc_004B0CD0: var_4 = &H1E
  loc_004B0CE3: var_B0 = &H4007
  loc_004B0CF9: var_A0 = &H4007
  loc_004B0D0F: var_90 = &H400B
  loc_004B0D32: var_40 = IIf(11, 8, 8)
  loc_004B0D3D: Var_Ret_1 = 00000006h
  loc_004B0D43: var_D4 = Var_Ret_1
  loc_004B0D4E: call __vbaDateVar(var_40, var_E4, 00419F6Ch, 000001C8h, var_E4, Me, Me, Me, Me)
  loc_004B0D54: fstp real8 ptr var_E0
  loc_004B0D68: Proc_004A3230(__vbaDateVar(var_40, var_E4, 00419F6Ch, 000001C8h, var_E4, Me, Me, Me, Me), var_E0, Var_Ret_1)
  loc_004B0D76: var_4 = &H20
  loc_004B0D86: frmSorteioRandomico.Proc_15_46_4D6DA0(Me, var_E0)
  loc_004B0D8C: var_4 = &H22
  loc_004B0D9A: Proc_004AA570(Me, Me, eax)
  loc_004B0D9F: var_4 = &H24
  loc_004B0DAF: var_4 = &H26
  loc_004B0DBF: var_4 = &H28
  loc_004B0DCF: var_4 = &H2A
  loc_004B0DD6: var_88 = 0
  loc_004B0DE0: var_90 = 11
  loc_004B0E39: Me.AutoSize
  loc_004B0E48: var_4 = &H2C
  loc_004B0E4F: var_88 = 0
  loc_004B0E59: var_90 = 11
  loc_004B0EB2: var_2C.AutoSize
  loc_004B0EC1: var_4 = &H2E
  loc_004B0EC8: var_88 = FFFFFFFFh
  loc_004B0ED2: var_90 = 11
  loc_004B0F2B: Me.AutoSize
  loc_004B0F3A: var_4 = &H30
  loc_004B0F41: var_88 = 0
  loc_004B0F4B: var_90 = 11
  loc_004B0FA4: Me.AutoSize
  loc_004B0FB3: var_4 = &H32
  loc_004B0FBA: var_88 = FFFFFFFFh
  loc_004B0FC4: var_90 = 11
  loc_004B101D: var_2C.AutoSize
  loc_004B102C: GoTo loc_004B122E
  loc_004B1031: var_4 = &H37
  loc_004B1040: var_28 = "CancelarRodada"
  loc_004B104E: var_24 = "frmSorteioRandomico"
  loc_004B105C: Proc_004D89D0(var_28, edx, var_24)
  loc_004B1061: var_F4 = Proc_004D89D0(var_28, edx, var_24)
  loc_004B1080: var_124 = Proc_004D89D0(var_28, edx, var_24)
  loc_004B108D: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004B10B3
  loc_004B1096: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004B120E
  loc_004B10A3: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004B121F
  loc_004B10BA: call Err(Var_Ret_1)
  loc_004B10C5: Set var_30 = Err(Var_Ret_1)
  loc_004B10CB: var_EC = var_30
  loc_004B10D1: var_68 = 80020004h
  loc_004B10D8: var_70 = 10
  loc_004B10DF: var_58 = 80020004h
  loc_004B10E6: var_60 = 10
  loc_004B10ED: var_48 = 80020004h
  loc_004B10F4: var_50 = 10
  loc_004B10FB: var_38 = 80020004h
  loc_004B1102: var_40 = 10
  loc_004B1109: call Err
  loc_004B111A: var_E4 = Err
  loc_004B1136: Unknown_VTable_Call[eax+1Ch]
  loc_004B1148: If var_E4 >= 0 Then GoTo loc_004B116D
  loc_004B1165: var_128 = var_E4
  loc_004B116B: GoTo loc_004B1177
  loc_004B116D: var_128 = 0
  loc_004B1177: 
  loc_004B119D: Unknown_VTable_Call[ecx+44h]
  loc_004B11AF: If var_F0 >= 0 Then GoTo loc_004B11D4
  loc_004B11CC: var_12C = var_30
  loc_004B11D2: GoTo loc_004B11DE
  loc_004B11D4: var_12C = 0
  loc_004B11DE: 
  loc_004B120C: GoTo loc_004B122E
  loc_004B120E: var_4 = &H3B
  loc_004B1217: Resume
  loc_004B121D: GoTo loc_004B122E
  loc_004B121F: var_4 = &H3D
  loc_004B1228: Resume
  loc_004B122E: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, var_30, var_30, 004188D4h)
  loc_004B123A: GoTo loc_004B1282
  loc_004B1281: Exit Sub
  loc_004B1282: 
End Sub

Public Sub Proc_15_19_4BA3C0
  Dim var_138 As Variant
  Dim var_58 As Me
  Dim var_54 As Variant
  Dim var_14C As Me
  loc_004BA3E9: var_14 = &H408BB0
  loc_004BA3F0: var_10 = 0
  loc_004BA3F7: var_C = 0
  loc_004BA3FE: var_4 = 1
  loc_004BA405: var_4 = 2
  loc_004BA40E: On Error Resume Next
  loc_004BA414: var_4 = 4
  loc_004BA435: var_134 = Me
  loc_004BA44F: Unknown_VTable_Call[edx+54h]
  loc_004BA461: If var_138 >= 0 Then GoTo loc_004BA486
  loc_004BA484: GoTo loc_004BA490
  loc_004BA486: var_170 = 0
  loc_004BA490: 
  loc_004BA499: var_4 = 6
  loc_004BA4B4: Set var_54 = Me
  loc_004BA4BA: var_134 = var_54
  loc_004BA4CF: Unknown_VTable_Call[edx+000001C8h]
  loc_004BA4E4: If var_138 >= 0 Then GoTo loc_004BA50C
  loc_004BA50A: GoTo loc_004BA516
  loc_004BA50C: var_174 = 0
  loc_004BA516: 
  loc_004BA51F: var_4 = 8
  loc_004BA52F: If word ptr [eax+3Ah] = 0 Then GoTo loc_004BA9EB
  loc_004BA535: var_4 = 10
  loc_004BA545: var_4 = 12
  loc_004BA55F: Unknown_VTable_Call[eax+54h]
  loc_004BA571: If var_54 >= 0 Then GoTo loc_004BA596
  loc_004BA58E: var_178 = var_54
  loc_004BA594: GoTo loc_004BA5A0
  loc_004BA596: var_178 = 0
  loc_004BA5A0: 
  loc_004BA5A3: var_138 = var_54
  loc_004BA5A9: var_D0 = "ID_Programacao"
  loc_004BA5B3: var_D8 = 8
  loc_004BA5FF: var_58 = lblRodada.VtFont
  loc_004BA604: var_13C = var_58
  loc_004BA611: If var_58 >= 0 Then GoTo loc_004BA636
  loc_004BA62E: var_17C = var_138
  loc_004BA634: GoTo loc_004BA640
  loc_004BA636: var_17C = 0
  loc_004BA640: 
  loc_004BA643: var_140 = var_58
  loc_004BA65C: call Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, ecx+68h, 00419CCCh, 00000054h, ecx+68h)
  loc_004BA661: var_144 = Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, ecx+68h, 00419CCCh, 00000054h, ecx+68h)
  loc_004BA66E: If Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, ecx+68h, 00419CCCh, 00000054h, ecx+68h) >= 0 Then GoTo loc_004BA693
  loc_004BA68B: var_180 = Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, ecx+68h, 00419CCCh, 00000054h, ecx+68h)
  loc_004BA691: GoTo loc_004BA69D
  loc_004BA693: var_180 = 0
  loc_004BA69D: 
  loc_004BA6A1: Var_Ret_1 = CLng(var_68)
  loc_004BA6C9: var_4 = 14
  loc_004BA6E3: Me.Caption = 4299996
  loc_004BA6F5: If var_54 >= 0 Then GoTo loc_004BA71A
  loc_004BA718: GoTo loc_004BA724
  loc_004BA71A: var_184 = 0
  loc_004BA724: 
  loc_004BA727: var_138 = var_54
  loc_004BA72D: var_D0 = "Cd_Rodada"
  loc_004BA737: var_D8 = 8
  loc_004BA783: Me.var_58 = Forms
  loc_004BA788: var_13C = var_138
  loc_004BA795: If var_58 >= 0 Then GoTo loc_004BA7BA
  loc_004BA7B2: var_188 = var_138
  loc_004BA7B8: GoTo loc_004BA7C4
  loc_004BA7BA: var_188 = 0
  loc_004BA7C4: 
  loc_004BA7C7: var_140 = var_58
  loc_004BA7E0: call Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, %x1 = Me.ForeColor, 00000054h, 00000034h)
  loc_004BA7E5: var_144 = Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, %x1 = Me.ForeColor, 00000054h, 00000034h)
  loc_004BA7F2: If Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, ecx+68h, 00419CCCh, 00000054h, ecx+68h) >= 0 Then GoTo loc_004BA817
  loc_004BA80F: var_18C = Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, ecx+68h, 00419CCCh, 00000054h, ecx+68h)
  loc_004BA815: GoTo loc_004BA821
  loc_004BA817: var_18C = 0
  loc_004BA821: 
  loc_004BA825: var_68 = CInt(var_58)
  loc_004BA84E: var_4 = 16
  loc_004BA868: Me.Caption = 52
  loc_004BA87A: If var_54 >= 0 Then GoTo loc_004BA89F
  loc_004BA89D: GoTo loc_004BA8A9
  loc_004BA89F: var_190 = 0
  loc_004BA8A9: 
  loc_004BA8AC: var_138 = var_54
  loc_004BA8B2: var_D0 = "Dt"
  loc_004BA8BC: var_D8 = 8
  loc_004BA908: Me.var_58 = Forms
  loc_004BA90D: var_13C = var_138
  loc_004BA91A: If var_58 >= 0 Then GoTo loc_004BA93F
  loc_004BA937: var_194 = var_58
  loc_004BA93D: GoTo loc_004BA949
  loc_004BA93F: var_194 = 0
  loc_004BA949: 
  loc_004BA94C: var_140 = var_58
  loc_004BA965: call Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, %x1 = Me.ForeColor, 00000054h)
  loc_004BA96A: var_144 = Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, %x1 = Me.ForeColor, 00000054h)
  loc_004BA977: If Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, ecx+68h, 00419CCCh, 00000054h, ecx+68h) >= 0 Then GoTo loc_004BA99C
  loc_004BA994: var_198 = var_58
  loc_004BA99A: GoTo loc_004BA9A6
  loc_004BA99C: var_198 = 0
  loc_004BA9A6: 
  loc_004BA9AA: call __vbaDateVar(var_68, var_58, 00419CDCh, 00000034h)
  loc_004BA9D2: var_4 = &H12
  loc_004BA9EB: var_4 = &H16
  loc_004BA9F8: var_4 = &H18
  loc_004BA9FF: var_D0 = 0
  loc_004BAA09: var_D8 = 11
  loc_004BAA62: Me.AutoSize
  loc_004BAA71: var_4 = &H1A
  loc_004BAA8C: Set var_54 = var_54
  loc_004BAA92: var_134 = var_54
  loc_004BAAAC: Unknown_VTable_Call[ecx+54h]
  loc_004BAABE: If var_138 >= 0 Then GoTo loc_004BAAE3
  loc_004BAADB: var_19C = var_54
  loc_004BAAE1: GoTo loc_004BAAED
  loc_004BAAE3: var_19C = 0
  loc_004BAAED: 
  loc_004BAAF6: var_4 = &H1C
  loc_004BAB11: Set var_54 = var_54
  loc_004BAB17: var_134 = var_54
  loc_004BAB2C: Unknown_VTable_Call[ecx+000001C8h]
  loc_004BAB41: If var_138 >= 0 Then GoTo loc_004BAB69
  loc_004BAB61: var_1A0 = var_54
  loc_004BAB67: GoTo loc_004BAB73
  loc_004BAB69: var_1A0 = 0
  loc_004BAB73: 
  loc_004BAB7C: var_4 = &H1E
  loc_004BAB8C: frmSorteioRandomico.Proc_15_21_4BCDF0(Me, var_54, 00419F6Ch, 000001C8h, var_54)
  loc_004BAB92: var_4 = &H20
  loc_004BAB99: DoEvents
  loc_004BAB9F: var_4 = &H22
  loc_004BABAE: If word ptr [edx] <> 0 Then GoTo loc_004BABF7
  loc_004BABB0: var_4 = &H24
  loc_004BABC7: frmSorteioRandomico.Proc_15_44_4D5EC0(Me, var_12C, Me)
  loc_004BABD6: If word ptr var_12C <> 0 Then GoTo loc_004BABDD
  loc_004BABD8: GoTo loc_004BC561
  loc_004BABDD: var_4 = &H2A
  loc_004BABF2: Proc_004A11E0(Me, word ptr var_12C, Me)
  loc_004BABF7: var_4 = &H2E
  loc_004BAC07: var_4 = &H30
  loc_004BAC0E: Proc_004AC310(Proc_004A11E0(Me, word ptr var_12C, Me), Me, ecx)
  loc_004BAC1B: Set var_14C = Proc_004AC310(Proc_004A11E0(Me, word ptr var_12C, Me), Me, ecx)
  loc_004BAC21: var_4 = &H32
  loc_004BAC31: var_F0 = Not (ecx)
  loc_004BAC38: var_F8 = 11
  loc_004BAC48: var_E0 = eax+70h
  loc_004BAC4E: var_E8 = &H8003
  loc_004BAC6B: Unknown_VTable_Call[ecx+54h]
  loc_004BAC7D: If var_54 >= 0 Then GoTo loc_004BACA2
  loc_004BAC9A: var_1A4 = var_14C
  loc_004BACA0: GoTo loc_004BACAC
  loc_004BACA2: var_1A4 = 0
  loc_004BACAC: 
  loc_004BACAF: var_138 = var_54
  loc_004BACB5: var_D0 = "ID_Rodada"
  loc_004BACBF: var_D8 = 8
  loc_004BAD0B: var_58 = lblAviso.VtFont
  loc_004BAD10: var_13C = var_58
  loc_004BAD1D: If var_58 >= 0 Then GoTo loc_004BAD42
  loc_004BAD3A: var_1A8 = var_58
  loc_004BAD40: GoTo loc_004BAD4C
  loc_004BAD42: var_1A8 = 0
  loc_004BAD4C: 
  loc_004BAD4F: var_140 = var_58
  loc_004BAD68: call Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, var_14C, 00419CCCh, 00000054h, var_14C)
  loc_004BAD6D: var_144 = Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, var_14C, 00419CCCh, 00000054h, var_14C)
  loc_004BAD7A: If Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, ecx+68h, 00419CCCh, 00000054h, ecx+68h) >= 0 Then GoTo loc_004BAD9F
  loc_004BAD97: var_1AC = Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, ecx+68h, 00419CCCh, 00000054h, ecx+68h)
  loc_004BAD9D: GoTo loc_004BADA9
  loc_004BAD9F: var_1AC = 0
  loc_004BADA9: 
  loc_004BADBF: Var_Ret_2 = (&H8003 = var_68)
  loc_004BADCD: Var_Ret_3 = 11 And Var_Ret_2
  loc_004BADDA: var_148 = CBool(Var_Ret_3)
  loc_004BAE13: If CBool(Var_Ret_3) = 0 Then GoTo loc_004BB214
  loc_004BAE19: var_4 = &H34
  loc_004BAE26: var_4 = &H36
  loc_004BAE41: Set var_54 = var_54
  loc_004BAE47: var_134 = var_54
  loc_004BAE5E: tmrSorteio.Enabled = False
  loc_004BAE70: If var_54 >= 0 Then GoTo loc_004BAE95
  loc_004BAE8D: var_1B0 = var_54
  loc_004BAE93: GoTo loc_004BAE9F
  loc_004BAE95: var_1B0 = 0
  loc_004BAE9F: 
  loc_004BAEA8: var_4 = &H38
  loc_004BAEB8: var_4 = &H3A
  loc_004BAEC8: var_4 = &H3C
  loc_004BAED8: var_4 = &H3E
  loc_004BAEE8: var_4 = &H40
  loc_004BAEEF: var_D0 = 0
  loc_004BAEF9: var_D8 = 11
  loc_004BAF52: Me.AutoSize
  loc_004BAF61: var_4 = &H42
  loc_004BAF68: var_D0 = 0
  loc_004BAF72: var_D8 = 11
  loc_004BAFCB: Me.AutoSize
  loc_004BAFDA: var_4 = &H44
  loc_004BAFE1: var_D0 = FFFFFFFFh
  loc_004BAFEB: var_D8 = 11
  loc_004BB044: var_54.AutoSize
  loc_004BB053: var_4 = &H46
  loc_004BB05A: var_D0 = 0
  loc_004BB064: var_D8 = 11
  loc_004BB0BD: Me.AutoSize
  loc_004BB0CC: var_4 = &H48
  loc_004BB0E7: Set var_54 = Me
  loc_004BB0ED: var_134 = var_54
  loc_004BB107: Unknown_VTable_Call[eax+54h]
  loc_004BB119: If var_54 >= 0 Then GoTo loc_004BB13E
  loc_004BB136: var_1B4 = var_138
  loc_004BB13C: GoTo loc_004BB148
  loc_004BB13E: var_1B4 = 0
  loc_004BB148: 
  loc_004BB151: var_4 = &H4A
  loc_004BB158: call Beep(var_54, 00419F6Ch, 00000054h, var_54, "Falha na inicializaÁ„o.", Me, var_54, 0042050Ch)
  loc_004BB15E: var_4 = &H4C
  loc_004BB165: var_90 = 80020004h
  loc_004BB16F: var_98 = 10
  loc_004BB179: var_80 = 80020004h
  loc_004BB180: var_88 = 10
  loc_004BB18A: var_E0 = "Sorteio RandÙmico"
  loc_004BB194: var_E8 = 8
  loc_004BB1AD: var_D0 = "Falha na inicializaÁ„o da rodada."
  loc_004BB1B7: var_D8 = 8
  loc_004BB1CA: var_68 = 8
  loc_004BB1E8: MsgBox var_68, 48, &H8003, 10, 10
  loc_004BB20F: GoTo loc_004BC561
  loc_004BB214: var_4 = &H52
  loc_004BB22E: Unknown_VTable_Call[edx+54h]
  loc_004BB240: If var_54 >= 0 Then GoTo loc_004BB265
  loc_004BB263: GoTo loc_004BB26F
  loc_004BB265: var_1B8 = 0
  loc_004BB26F: 
  loc_004BB272: var_138 = var_54
  loc_004BB278: var_D0 = "ID_Rodada"
  loc_004BB282: var_D8 = 8
  loc_004BB2CE: var_58 = lblAviso.VtFont
  loc_004BB2D3: var_13C = var_58
  loc_004BB2E0: If var_58 >= 0 Then GoTo loc_004BB305
  loc_004BB2FD: var_1BC = var_58
  loc_004BB303: GoTo loc_004BB30F
  loc_004BB305: var_1BC = 0
  loc_004BB30F: 
  loc_004BB312: var_140 = var_58
  loc_004BB32B: call Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, var_14C, 00419CCCh, 00000054h, var_14C)
  loc_004BB330: var_144 = Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, var_14C, 00419CCCh, 00000054h, var_14C)
  loc_004BB33D: If Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, ecx+68h, 00419CCCh, 00000054h, ecx+68h) >= 0 Then GoTo loc_004BB362
  loc_004BB35A: var_1C0 = var_58
  loc_004BB360: GoTo loc_004BB36C
  loc_004BB362: var_1C0 = 0
  loc_004BB36C: 
  loc_004BB370: Var_Ret_4 = CLng(var_68)
  loc_004BB398: var_4 = &H54
  loc_004BB3B2: Me.Caption = var_54
  loc_004BB3B7: var_134 = var_14C
  loc_004BB3C4: If var_54 >= 0 Then GoTo loc_004BB3E9
  loc_004BB3E1: var_1C4 = var_54
  loc_004BB3E7: GoTo loc_004BB3F3
  loc_004BB3E9: var_1C4 = 0
  loc_004BB3F3: 
  loc_004BB3F6: var_138 = var_54
  loc_004BB3FC: var_D0 = "Dt_IniRodada"
  loc_004BB406: var_D8 = 8
  loc_004BB452: Me.var_58 = Forms
  loc_004BB457: var_13C = var_138
  loc_004BB464: If var_58 >= 0 Then GoTo loc_004BB489
  loc_004BB481: var_1C8 = var_138
  loc_004BB487: GoTo loc_004BB493
  loc_004BB489: var_1C8 = 0
  loc_004BB493: 
  loc_004BB496: var_140 = var_58
  loc_004BB4AF: call Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, var_14C, 00419CCCh, 00000054h, var_58)
  loc_004BB4B4: var_144 = Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, var_14C, 00419CCCh, 00000054h, var_58)
  loc_004BB4C1: If Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, ecx+68h, 00419CCCh, 00000054h, ecx+68h) >= 0 Then GoTo loc_004BB4E6
  loc_004BB4DE: var_1CC = Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, var_14C, 00419CCCh, 00000054h, var_58)
  loc_004BB4E4: GoTo loc_004BB4F0
  loc_004BB4E6: var_1CC = 0
  loc_004BB4F0: 
  loc_004BB4F4: call __vbaDateVar(var_68, var_58, 00419CDCh, 00000034h)
  loc_004BB51C: var_4 = &H56
  loc_004BB536: Me.Caption = var_54
  loc_004BB53B: var_134 = var_14C
  loc_004BB548: If var_54 >= 0 Then GoTo loc_004BB56D
  loc_004BB565: var_1D0 = var_54
  loc_004BB56B: GoTo loc_004BB577
  loc_004BB56D: var_1D0 = 0
  loc_004BB577: 
  loc_004BB57A: var_138 = var_54
  loc_004BB580: var_D0 = "Cd_Rodada"
  loc_004BB58A: var_D8 = 8
  loc_004BB5D6: Me.var_58 = Forms
  loc_004BB5DB: var_13C = var_138
  loc_004BB5E8: If var_58 >= 0 Then GoTo loc_004BB60D
  loc_004BB605: var_1D4 = var_138
  loc_004BB60B: GoTo loc_004BB617
  loc_004BB60D: var_1D4 = 0
  loc_004BB617: 
  loc_004BB61A: var_140 = var_58
  loc_004BB633: call Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, var_14C, 00419CCCh, 00000054h)
  loc_004BB638: var_144 = Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, var_14C, 00419CCCh, 00000054h)
  loc_004BB645: If Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, ecx+68h, 00419CCCh, 00000054h, ecx+68h) >= 0 Then GoTo loc_004BB66A
  loc_004BB662: var_1D8 = Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, var_14C, 00419CCCh, 00000054h)
  loc_004BB668: GoTo loc_004BB674
  loc_004BB66A: var_1D8 = 0
  loc_004BB674: 
  loc_004BB678: var_68 = CInt(var_58)
  loc_004BB6A1: var_4 = &H58
  loc_004BB6BB: Me.Caption = var_54
  loc_004BB6C0: var_134 = var_14C
  loc_004BB6CD: If var_54 >= 0 Then GoTo loc_004BB6F2
  loc_004BB6EA: var_1DC = var_54
  loc_004BB6F0: GoTo loc_004BB6FC
  loc_004BB6F2: var_1DC = 0
  loc_004BB6FC: 
  loc_004BB6FF: var_138 = var_54
  loc_004BB705: var_D0 = "TipoRodada"
  loc_004BB70F: var_D8 = 8
  loc_004BB75B: Me.var_58 = Forms
  loc_004BB760: var_13C = var_138
  loc_004BB76D: If var_58 >= 0 Then GoTo loc_004BB792
  loc_004BB78A: var_1E0 = var_138
  loc_004BB790: GoTo loc_004BB79C
  loc_004BB792: var_1E0 = 0
  loc_004BB79C: 
  loc_004BB79F: var_140 = var_58
  loc_004BB7B8: call Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, var_14C, 00419CCCh, 00000054h, 00419CDCh)
  loc_004BB7BD: var_144 = Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, var_14C, 00419CCCh, 00000054h, 00419CDCh)
  loc_004BB7CA: If Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, ecx+68h, 00419CCCh, 00000054h, ecx+68h) >= 0 Then GoTo loc_004BB7EF
  loc_004BB7E7: var_1E4 = Me.SaveProp(var_68, var_138, 00419D9Ch, 00000028h, var_14C, 00419CCCh, 00000054h, 00419CDCh)
  loc_004BB7ED: GoTo loc_004BB7F9
  loc_004BB7EF: var_1E4 = 0
  loc_004BB7F9: 
  loc_004BB7FD: Var_Ret_5 = CLng(var_68)
  loc_004BB825: var_4 = &H5A
  loc_004BB83F: Me.Caption = var_54
  loc_004BB844: var_134 = var_14C
  loc_004BB851: If var_54 >= 0 Then GoTo loc_004BB876
  loc_004BB86E: var_1E8 = var_54
  loc_004BB874: GoTo loc_004BB880
  loc_004BB876: var_1E8 = 0
  loc_004BB880: 
  loc_004BB883: var_138 = var_54
  loc_004BB889: var_D0 = "Vl_Linha"
  loc_004BB893: var_D8 = 8
  loc_004BB8DF: Me.var_58 = Forms
  loc_004BB8E4: var_13C = var_138
  loc_004BB8F1: If var_58 >= 0 Then GoTo loc_004BB916
  loc_004BB90E: var_1EC = var_138
  loc_004BB914: GoTo loc_004BB920
  loc_004BB916: var_1EC = 0
  loc_004BB920: 
  loc_004BB923: var_168 = var_58
  loc_004BB929: var_58 = 0
  loc_004BB939: var_68 = 9
  loc_004BB946: var_34 = 9
  loc_004BB96F: Me.Caption = var_54
  loc_004BB974: var_134 = var_14C
  loc_004BB981: If var_54 >= 0 Then GoTo loc_004BB9A6
  loc_004BB99E: var_1F0 = var_54
  loc_004BB9A4: GoTo loc_004BB9B0
  loc_004BB9A6: var_1F0 = 0
  loc_004BB9B0: 
  loc_004BB9B3: var_138 = var_54
  loc_004BB9B9: var_D0 = "Vl_Bingo"
  loc_004BB9C3: var_D8 = 8
  loc_004BBA0F: Me.0 = Forms
  loc_004BBA14: var_13C = var_138
  loc_004BBA21: If 0 >= 0 Then GoTo loc_004BBA46
  loc_004BBA3E: var_1F4 = var_138
  loc_004BBA44: GoTo loc_004BBA50
  loc_004BBA46: var_1F4 = 0
  loc_004BBA50: 
  loc_004BBA59: var_58 = 0
  loc_004BBA66: var_60 = var_16C
  loc_004BBA69: var_68 = 9
  loc_004BBA76: var_44 = 9
  loc_004BBA85: var_4 = &H5E
  loc_004BBA95: Set var_14C = 0
  loc_004BBABC: var_134 = var_54
  loc_004BBAC2: var_E0 = "Rodada N∫"
  loc_004BBACC: var_E8 = 8
  loc_004BBAEB: var_D8 = &H4002
  loc_004BBB07: Proc_004ADD10(9, 8, var_12C)
  loc_004BBB26: var_48 = CStr(&H8003 & Me)
  loc_004BBB3C: Unknown_VTable_Call[eax+54h]
  loc_004BBB4E: If var_138 >= 0 Then GoTo loc_004BBB73
  loc_004BBB6B: var_1F8 = var_138
  loc_004BBB71: GoTo loc_004BBB7D
  loc_004BBB73: var_1F8 = 0
  loc_004BBB7D: 
  loc_004BBBBD: Set var_54 = Me
  loc_004BBBC3: var_134 = var_54
  loc_004BBBD0: Proc_004872C0(var_54, Me, Me)
  loc_004BBBDA: var_48 = Proc_004872C0(var_54, Me, Me)
  loc_004BBBF0: Unknown_VTable_Call[eax+54h]
  loc_004BBC02: If var_138 >= 0 Then GoTo loc_004BBC27
  loc_004BBC1F: var_1FC = var_138
  loc_004BBC25: GoTo loc_004BBC31
  loc_004BBC27: var_1FC = 0
  loc_004BBC31: 
  loc_004BBC43: var_4 = &H64
  loc_004BBC5E: Set var_54 = Me
  loc_004BBC64: var_134 = var_54
  loc_004BBC7D: Unknown_VTable_Call[ecx+50h]
  loc_004BBC8F: If var_138 >= 0 Then GoTo loc_004BBCB4
  loc_004BBCAC: var_200 = var_54
  loc_004BBCB2: GoTo loc_004BBCBE
  loc_004BBCB4: var_200 = 0
  loc_004BBCBE: 
  loc_004BBCCD: setnle cl
  loc_004BBCF4: If 0 = 0 Then GoTo loc_004BBE0C
  loc_004BBCFA: var_4 = &H66
  loc_004BBD1B: var_134 = Me
  loc_004BBD32: Unknown_VTable_Call[edx+7Ch]
  loc_004BBD44: If var_138 >= 0 Then GoTo loc_004BBD69
  loc_004BBD67: GoTo loc_004BBD73
  loc_004BBD69: var_204 = 0
  loc_004BBD73: 
  loc_004BBD7C: var_4 = &H68
  loc_004BBD9D: var_134 = Me
  loc_004BBDB7: Unknown_VTable_Call[edx+0000008Ch]
  loc_004BBDCC: If var_138 >= 0 Then GoTo loc_004BBDF4
  loc_004BBDF2: GoTo loc_004BBDFE
  loc_004BBDF4: var_208 = 0
  loc_004BBDFE: 
  loc_004BBE07: GoTo loc_004BBF1C
  loc_004BBE0C: var_4 = &H6C
  loc_004BBE2D: var_134 = Me
  loc_004BBE47: Unknown_VTable_Call[edx+7Ch]
  loc_004BBE59: If var_138 >= 0 Then GoTo loc_004BBE7E
  loc_004BBE7C: GoTo loc_004BBE88
  loc_004BBE7E: var_20C = 0
  loc_004BBE88: 
  loc_004BBE91: var_4 = &H6E
  loc_004BBEAC: Set var_54 = Me
  loc_004BBEB2: var_134 = var_54
  loc_004BBECC: Unknown_VTable_Call[edx+0000008Ch]
  loc_004BBEE1: If var_138 >= 0 Then GoTo loc_004BBF09
  loc_004BBF07: GoTo loc_004BBF13
  loc_004BBF09: var_210 = 0
  loc_004BBF13: 
  loc_004BBF1C: var_4 = &H72
  loc_004BBF2B: If word ptr [eax] = 0 Then GoTo loc_004BBF40
  loc_004BBF2D: var_4 = &H74
  loc_004BBF3B: Proc_004AAF50(arg_C, Me, word ptr [eax])
  loc_004BBF40: var_4 = &H78
  loc_004BBF50: frmSorteioRandomico.Proc_15_46_4D6DA0(Me, Me, var_54, 00419F6Ch, 0000008Ch)
  loc_004BBF56: var_4 = &H7A
  loc_004BBF5D: var_D0 = FFFFFFFFh
  loc_004BBF67: var_D8 = 11
  loc_004BBFB9: Set var_54 = Me
  loc_004BBFC0: SSCommand.DispID_A
  loc_004BBFEA: Set var_54 = Me
  loc_004BBFF0: var_134 = var_54
  loc_004BBFF6: var_F0 = "PrÛx"
  loc_004BC000: var_F8 = 8
  loc_004BC00A: var_E0 = "dd/mm"
  loc_004BC014: var_E8 = 8
  loc_004BC027: ecx = &H8003
  loc_004BC039: var_D8 = &H4007
  loc_004BC05C: var_100 = &H420D64
  loc_004BC066: var_108 = 8
  loc_004BC070: var_120 = "hh:mm:ss"
  loc_004BC07A: var_128 = 8
  loc_004BC0A2: var_118 = &H4007
  loc_004BC0C5: var_B8 = Format(&H4007, 8)
  loc_004BC0DD: 10 = 11 & Me
  loc_004BC0F2: 10 = 10 & Me
  loc_004BC107: var_C8 = 10 & Me
  loc_004BC112: var_48 = CStr(var_C8)
  loc_004BC128: Unknown_VTable_Call[ecx+54h]
  loc_004BC13A: If var_138 >= 0 Then GoTo loc_004BC15F
  loc_004BC157: var_214 = var_54
  loc_004BC15D: GoTo loc_004BC169
  loc_004BC15F: var_214 = 0
  loc_004BC169: 
  loc_004BC1B1: var_4 = &H7E
  loc_004BC1B8: var_D0 = FFFFFFFFh
  loc_004BC1C2: var_D8 = 11
  loc_004BC214: Set var_54 = Me
  loc_004BC21B: var_54.AutoSize
  loc_004BC22A: var_4 = &H80
  loc_004BC23A: frmSorteioRandomico.Proc_15_20_4BC830(Me, var_C8, var_54, Format(8, 9))
  loc_004BC240: var_4 = &H82
  loc_004BC253: var_4 = &H84
  loc_004BC262: If word ptr [edx] <> 0 Then GoTo loc_004BC2B3
  loc_004BC284: var_218 = &H4DC064
  loc_004BC28E: GoTo loc_004BC29A
  loc_004BC290: var_218 = &H4DC064
  loc_004BC29A: 
  loc_004BC2B3: var_4 = &H8A
  loc_004BC2D4: var_134 = Me
  loc_004BC2EE: Unknown_VTable_Call[edx+54h]
  loc_004BC300: If var_138 >= 0 Then GoTo loc_004BC325
  loc_004BC323: GoTo loc_004BC32F
  loc_004BC325: var_21C = 0
  loc_004BC32F: 
  loc_004BC338: var_4 = &H8C
  loc_004BC33F: DoEvents
  loc_004BC345: var_4 = &H8E
  loc_004BC351: Var_Ret_6 = 00000001h
  loc_004BC357: var_12C = Var_Ret_6
  loc_004BC36C: Proc_004A3230(Var_Ret_6, var_138, Me)
  loc_004BC371: var_4 = &H90
  loc_004BC378: var_D0 = FFFFFFFFh
  loc_004BC382: var_D8 = 11
  loc_004BC3D4: Set var_54 = var_54
  loc_004BC3DB: var_54.AutoSize
  loc_004BC3EA: var_4 = &H92
  loc_004BC3FA: frmSorteioRandomico.Proc_15_23_4BF5E0(Me, Me, Var_Ret_6, var_54)
  loc_004BC400: var_4 = &H94
  loc_004BC41B: Set var_54 = Me
  loc_004BC421: var_134 = var_54
  loc_004BC434: call __vbaStrI2(ecx+74h, "Rodada", Me, 00419F6Ch, 00000054h, 00000054h)
  loc_004BC468: var_50 = %StkVar2 & __vbaStrI2(ecx+74h, "Rodada", Me, 00419F6Ch, 00000054h, 00000054h) & "- Aguardando p/inÌcio do sorteio"
  loc_004BC47E: Unknown_VTable_Call[ecx+54h]
  loc_004BC490: If var_138 >= 0 Then GoTo loc_004BC4B5
  loc_004BC4AD: var_220 = var_54
  loc_004BC4B3: GoTo loc_004BC4BF
  loc_004BC4B5: var_220 = 0
  loc_004BC4BF: 
  loc_004BC4DF: var_4 = &H96
  loc_004BC4FA: Set var_54 = var_54
  loc_004BC500: var_134 = var_54
  loc_004BC517: tmrIniSorteio.Enabled = True
  loc_004BC529: If var_54 >= 0 Then GoTo loc_004BC54E
  loc_004BC546: var_224 = var_54
  loc_004BC54C: GoTo loc_004BC558
  loc_004BC54E: var_224 = 0
  loc_004BC558: 
  loc_004BC561: GoTo loc_004BC778
  loc_004BC566: var_4 = &H9B
  loc_004BC575: var_4C = "IniciaRodada"
  loc_004BC583: var_48 = "frmSorteioRandomico"
  loc_004BC591: Proc_004D89D0(var_48, var_4C, ecx)
  loc_004BC596: var_150 = Proc_004D89D0(var_48, var_4C, ecx)
  loc_004BC5B5: var_228 = Proc_004D89D0(var_48, var_4C, ecx)
  loc_004BC5C2: If Proc_004D89D0(var_48, var_4C, ecx) = 0 Then GoTo loc_004BC5E8
  loc_004BC5CB: If Proc_004D89D0(var_48, var_4C, ecx) = 0 Then GoTo loc_004BC758
  loc_004BC5D8: If Proc_004D89D0(var_48, var_4C, ecx) = 0 Then GoTo loc_004BC769
  loc_004BC5EF: call Err(0042050Ch, 0000005Ch, Me, var_54)
  loc_004BC5FA: Set 0 = Err(0042050Ch, 0000005Ch, Me, var_54)
  loc_004BC600: var_13C = Err(0042050Ch, 0000005Ch, Me, var_54)
  loc_004BC606: var_90 = 80020004h
  loc_004BC610: var_98 = 10
  loc_004BC61A: var_80 = 80020004h
  loc_004BC621: var_88 = 10
  loc_004BC62B: var_70 = 80020004h
  loc_004BC632: var_78 = 10
  loc_004BC639: var_60 = 80020004h
  loc_004BC640: var_68 = 10
  loc_004BC647: call Err
  loc_004BC652: Set var_54 = Err
  loc_004BC658: var_134 = var_54
  loc_004BC674: Me.%x3 = PropBag.ReadProperty(var_130, %x2)
  loc_004BC686: If var_54 >= 0 Then GoTo loc_004BC6AB
  loc_004BC6A3: var_22C = var_54
  loc_004BC6A9: GoTo loc_004BC6B5
  loc_004BC6AB: var_22C = 0
  loc_004BC6B5: 
  loc_004BC6E1: Me = var_130
  loc_004BC6E6: var_140 = 0
  loc_004BC6F3: If 0 >= 0 Then GoTo loc_004BC718
  loc_004BC716: GoTo loc_004BC722
  loc_004BC718: var_230 = 0
  loc_004BC722: 
  loc_004BC756: GoTo loc_004BC778
  loc_004BC758: var_4 = &H9F
  loc_004BC761: Resume
  loc_004BC767: GoTo loc_004BC778
  loc_004BC769: var_4 = &HA1
  loc_004BC772: Resume
  loc_004BC778: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, 0, 0, 004188D4h, 00000044h, 0, 0)
  loc_004BC784: GoTo loc_004BC7E7
  loc_004BC7E6: Exit Sub
  loc_004BC7E7: 
End Sub

Public Sub Proc_15_20_4BC830
  Dim var_2C+var_D4+var_DC As Me
  Dim var_3C As Me
  loc_004BC859: var_14 = &H408FC8
  loc_004BC860: var_10 = 0
  loc_004BC867: var_C = 0
  loc_004BC86E: var_4 = 1
  loc_004BC875: var_4 = 2
  loc_004BC87E: On Error Resume Next
  loc_004BC884: var_4 = 5
  loc_004BC8A3: GoTo loc_004BC8BA
  loc_004BC8A5: 
  loc_004BC8A9: var_2C = var_2C + var_D4
  loc_004BC8B6: var_2C = var_2C
  loc_004BC8BA: 
  loc_004BC8C5: If var_2C+var_D4 > 0 Then GoTo loc_004BC93E
  loc_004BC8C7: var_4 = 7
  loc_004BC8D2: var_C4 = var_2C+var_D4
  loc_004BC8DF: If var_2C+var_D4 >= 0 Then GoTo loc_004BC8ED
  loc_004BC8E1: var_FC = 0
  loc_004BC8EB: GoTo loc_004BC8F9
  loc_004BC8ED: Err.Raise
  loc_004BC8F9: 
  loc_004BC8FE: call __vbaStrI2(var_2C+var_D4, 00000001h, edi, esi, ebx)
  loc_004BC923: ecx = __vbaStrI2(var_2C+var_D4, 00000001h, edi, esi, ebx)
  loc_004BC932: var_4 = 9
  loc_004BC939: GoTo loc_004BC8A5
  loc_004BC93E: var_4 = 13
  loc_004BC945: var_44 = 80020004h
  loc_004BC94C: var_4C = 10
  loc_004BC957: Randomize(10)
  loc_004BC966: var_4 = 15
  loc_004BC985: GoTo loc_004BC99C
  loc_004BC987: 
  loc_004BC98B: var_2C+var_D4 = var_2C+var_D4 + var_DC
  loc_004BC998: var_2C = var_2C+var_D4
  loc_004BC99C: 
  loc_004BC9A7: If var_2C+var_D4+var_DC < 0 Then GoTo loc_004BCB74
  loc_004BC9AD: var_4 = &H11
  loc_004BC9B4: var_44 = 80020004h
  loc_004BC9BB: var_4C = 10
  loc_004BC9FE: call __vbaFPFix
  loc_004BCA14: Var_Ret_1 = CInt(((var_2C+var_D4+var_DC * Rnd(10)) + 1))
  loc_004BCA1A: var_24 = Var_Ret_1
  loc_004BCA27: var_4 = &H13
  loc_004BCA32: var_C4 = var_2C+var_D4+var_DC
  loc_004BCA3F: If var_2C+var_D4+var_DC >= 0 Then GoTo loc_004BCA4D
  loc_004BCA41: var_108 = 0
  loc_004BCA4B: GoTo loc_004BCA59
  loc_004BCA4D: Err.Raise
  loc_004BCA59: 
  loc_004BCA6C: eax+ecx*4 = CInt(%StkVar2)
  loc_004BCA76: var_4 = &H15
  loc_004BCA81: var_C8 = Var_Ret_1
  loc_004BCA8E: If Var_Ret_1 >= 0 Then GoTo loc_004BCA9C
  loc_004BCA90: var_10C = 0
  loc_004BCA9A: GoTo loc_004BCAA8
  loc_004BCA9C: Err.Raise
  loc_004BCAA8: 
  loc_004BCAAC: var_C4 = var_2C+var_D4+var_DC
  loc_004BCAB9: If var_2C+var_D4+var_DC >= 0 Then GoTo loc_004BCAC7
  loc_004BCABB: var_110 = 0
  loc_004BCAC5: GoTo loc_004BCAD3
  loc_004BCAC7: Err.Raise
  loc_004BCAD3: 
  loc_004BCAF7: ecx = eax+ecx*4
  loc_004BCAFD: var_4 = &H17
  loc_004BCB08: var_C4 = Var_Ret_1
  loc_004BCB15: If var_2C+var_D4+var_DC >= 0 Then GoTo loc_004BCB23
  loc_004BCB17: var_114 = 0
  loc_004BCB21: GoTo loc_004BCB2F
  loc_004BCB23: Err.Raise
  loc_004BCB2F: 
  loc_004BCB34: call __vbaStrI2(var_28)
  loc_004BCB59: ecx = __vbaStrI2(var_28)
  loc_004BCB68: var_4 = &H19
  loc_004BCB6F: GoTo loc_004BC987
  loc_004BCB74: GoTo loc_004BCD76
  loc_004BCB79: var_4 = &H1C
  loc_004BCB88: var_34 = "SortearTodasBolas"
  loc_004BCB96: var_30 = "frmSorteioRandomico"
  loc_004BCBA4: Proc_004D89D0(var_30, var_30, var_34)
  loc_004BCBA9: var_E4 = Proc_004D89D0(var_30, var_30, var_34)
  loc_004BCBC8: var_118 = Proc_004D89D0(var_30, var_30, var_34)
  loc_004BCBD5: If Proc_004D89D0(var_30, var_30, var_34) = 0 Then GoTo loc_004BCBFB
  loc_004BCBDE: If Proc_004D89D0(var_30, var_30, var_34) = 0 Then GoTo loc_004BCD56
  loc_004BCBEB: If Proc_004D89D0(var_30, var_30, var_34) = 0 Then GoTo loc_004BCD67
  loc_004BCC02: call Err
  loc_004BCC0D: Set var_3C = Err
  loc_004BCC13: var_CC = var_3C
  loc_004BCC19: var_74 = 80020004h
  loc_004BCC20: var_7C = 10
  loc_004BCC27: var_64 = 80020004h
  loc_004BCC2E: var_6C = 10
  loc_004BCC35: var_54 = 80020004h
  loc_004BCC3C: var_5C = 10
  loc_004BCC43: var_44 = 80020004h
  loc_004BCC4A: var_4C = 10
  loc_004BCC51: call Err
  loc_004BCC62: var_C4 = Err
  loc_004BCC7E: Me.%x3 = PropBag.ReadProperty(Rnd(10), %x2)
  loc_004BCC83: var_C8 = var_2C+var_D4+var_DC
  loc_004BCC90: If Var_Ret_1 >= 0 Then GoTo loc_004BCCB5
  loc_004BCCAD: var_11C = var_2C+var_D4+var_DC
  loc_004BCCB3: GoTo loc_004BCCBF
  loc_004BCCB5: var_11C = 0
  loc_004BCCBF: 
  loc_004BCCE5: Me = Rnd(10)
  loc_004BCCEA: var_D0 = var_3C
  loc_004BCCF7: If var_3C >= 0 Then GoTo loc_004BCD1C
  loc_004BCD14: var_120 = var_3C
  loc_004BCD1A: GoTo loc_004BCD26
  loc_004BCD1C: var_120 = 0
  loc_004BCD26: 
  loc_004BCD54: GoTo loc_004BCD76
  loc_004BCD56: var_4 = &H20
  loc_004BCD5F: Resume
  loc_004BCD65: GoTo loc_004BCD76
  loc_004BCD67: var_4 = &H22
  loc_004BCD70: Resume
  loc_004BCD76: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_3C, 004188D4h, 00000044h, 10, var_3C, 004188D4h)
  loc_004BCD82: GoTo loc_004BCDC6
  loc_004BCDC5: Exit Sub
  loc_004BCDC6: Exit Sub
End Sub

Public Sub Proc_15_21_4BCDF0
  Dim var_2C As Variant
  Dim var_30 As Me
  Dim Me As Me
  Dim var_C8 As Me
  Dim "MZê" As Me
  loc_004BCE19: var_14 = &H4090E0
  loc_004BCE20: var_10 = 0
  loc_004BCE27: var_C = 0
  loc_004BCE2E: var_4 = 1
  loc_004BCE35: var_4 = 2
  loc_004BCE3E: On Error Resume Next
  loc_004BCE44: var_4 = 4
  loc_004BCE5F: Set var_2C = Me
  loc_004BCE65: var_B8 = var_2C
  loc_004BCE7F: Unknown_VTable_Call[edx+54h]
  loc_004BCE91: If var_BC >= 0 Then GoTo loc_004BCEB6
  loc_004BCEB4: GoTo loc_004BCEC0
  loc_004BCEB6: var_E4 = 0
  loc_004BCEC0: 
  loc_004BCEC9: var_4 = 6
  loc_004BCEE4: Set var_30 = Me
  loc_004BCEEA: var_B8 = var_30
  loc_004BCEF7: call __vbaCastObj(00000000h, 00421028h, Me, var_2C, 00419F6Ch, 00000054h, var_2C, 00418F58h, Me)
  loc_004BCF02: Set var_2C = __vbaCastObj(00000000h, 00421028h, Me, var_2C, 00419F6Ch, 00000054h, var_2C, 00418F58h, Me)
  loc_004BCF18: imgBolaSorteada.Picture = var_2C
  loc_004BCF1D: var_BC = var_2C
  loc_004BCF2A: If var_BC >= 0 Then GoTo loc_004BCF4F
  loc_004BCF47: var_E8 = var_BC
  loc_004BCF4D: GoTo loc_004BCF59
  loc_004BCF4F: var_E8 = 0
  loc_004BCF59: 
  loc_004BCF6C: var_4 = 8
  loc_004BCF87: Set var_2C = Me
  loc_004BCF8D: var_B8 = var_2C
  loc_004BCFA8: 1 = lblBolasRecentes.FormatLength
  loc_004BCFAD: var_BC = var_2C
  loc_004BCFBA: If var_BC >= 0 Then GoTo loc_004BCFDF
  loc_004BCFD7: var_EC = var_BC
  loc_004BCFDD: GoTo loc_004BCFE9
  loc_004BCFDF: var_EC = 0
  loc_004BCFE9: 
  loc_004BCFEC: var_C0 = var_30
  loc_004BD006: Me.Caption = 4296536
  loc_004BD00B: var_C4 = var_30
  loc_004BD018: If var_30 >= 0 Then GoTo loc_004BD03D
  loc_004BD035: var_F0 = var_30
  loc_004BD03B: GoTo loc_004BD047
  loc_004BD03D: var_F0 = 0
  loc_004BD047: 
  loc_004BD05A: var_4 = 10
  loc_004BD075: Set var_2C = Me
  loc_004BD07B: var_B8 = var_2C
  loc_004BD096: 2 = lblBolasRecentes.FormatLength
  loc_004BD09B: var_BC = var_2C
  loc_004BD0A8: If var_BC >= 0 Then GoTo loc_004BD0CD
  loc_004BD0C5: var_F4 = var_BC
  loc_004BD0CB: GoTo loc_004BD0D7
  loc_004BD0CD: var_F4 = 0
  loc_004BD0D7: 
  loc_004BD0DA: var_C0 = var_30
  loc_004BD0F4: Me.Caption = 4296536
  loc_004BD0F9: var_C4 = var_30
  loc_004BD106: If var_30 >= 0 Then GoTo loc_004BD12B
  loc_004BD123: var_F8 = var_30
  loc_004BD129: GoTo loc_004BD135
  loc_004BD12B: var_F8 = 0
  loc_004BD135: 
  loc_004BD148: var_4 = 12
  loc_004BD163: Set var_2C = Me
  loc_004BD169: var_B8 = var_2C
  loc_004BD184: 3 = lblBolasRecentes.FormatLength
  loc_004BD189: var_BC = var_2C
  loc_004BD196: If var_BC >= 0 Then GoTo loc_004BD1BB
  loc_004BD1B3: var_FC = var_BC
  loc_004BD1B9: GoTo loc_004BD1C5
  loc_004BD1BB: var_FC = 0
  loc_004BD1C5: 
  loc_004BD1C8: var_C0 = var_30
  loc_004BD1E2: Me.Caption = 4296536
  loc_004BD1E7: var_C4 = var_30
  loc_004BD1F4: If var_30 >= 0 Then GoTo loc_004BD219
  loc_004BD211: var_100 = var_30
  loc_004BD217: GoTo loc_004BD223
  loc_004BD219: var_100 = 0
  loc_004BD223: 
  loc_004BD236: var_4 = 14
  loc_004BD251: Set var_2C = Me
  loc_004BD257: var_B8 = var_2C
  loc_004BD272: 4 = lblBolasRecentes.FormatLength
  loc_004BD277: var_BC = var_2C
  loc_004BD284: If var_BC >= 0 Then GoTo loc_004BD2A9
  loc_004BD2A1: var_104 = var_BC
  loc_004BD2A7: GoTo loc_004BD2B3
  loc_004BD2A9: var_104 = 0
  loc_004BD2B3: 
  loc_004BD2B6: var_C0 = var_30
  loc_004BD2D0: Me.Caption = 4296536
  loc_004BD2D5: var_C4 = var_30
  loc_004BD2E2: If var_30 >= 0 Then GoTo loc_004BD307
  loc_004BD2FF: var_108 = var_30
  loc_004BD305: GoTo loc_004BD311
  loc_004BD307: var_108 = 0
  loc_004BD311: 
  loc_004BD324: var_4 = 16
  loc_004BD345: var_B8 = Me
  loc_004BD35F: Unknown_VTable_Call[edx+54h]
  loc_004BD371: If var_BC >= 0 Then GoTo loc_004BD396
  loc_004BD394: GoTo loc_004BD3A0
  loc_004BD396: var_10C = 0
  loc_004BD3A0: 
  loc_004BD3A9: var_4 = &H12
  loc_004BD3CA: var_B8 = Me
  loc_004BD3E4: Unknown_VTable_Call[edx+54h]
  loc_004BD3F6: If var_BC >= 0 Then GoTo loc_004BD41B
  loc_004BD419: GoTo loc_004BD425
  loc_004BD41B: var_110 = 0
  loc_004BD425: 
  loc_004BD42E: var_4 = &H14
  loc_004BD44F: var_B8 = Me
  loc_004BD469: Unknown_VTable_Call[edx+54h]
  loc_004BD47B: If var_BC >= 0 Then GoTo loc_004BD4A0
  loc_004BD49E: GoTo loc_004BD4AA
  loc_004BD4A0: var_114 = 0
  loc_004BD4AA: 
  loc_004BD4B3: var_4 = &H16
  loc_004BD4D4: var_B8 = Me
  loc_004BD4EB: Unknown_VTable_Call[edx+6Ch]
  loc_004BD4FD: If var_BC >= 0 Then GoTo loc_004BD522
  loc_004BD520: GoTo loc_004BD52C
  loc_004BD522: var_118 = 0
  loc_004BD52C: 
  loc_004BD535: var_4 = &H18
  loc_004BD556: var_B8 = Me
  loc_004BD570: Unknown_VTable_Call[edx+7Ch]
  loc_004BD582: If var_BC >= 0 Then GoTo loc_004BD5A7
  loc_004BD5A5: GoTo loc_004BD5B1
  loc_004BD5A7: var_11C = 0
  loc_004BD5B1: 
  loc_004BD5BA: var_4 = &H1A
  loc_004BD5DB: var_B8 = Me
  loc_004BD5F5: Unknown_VTable_Call[edx+0000008Ch]
  loc_004BD60A: If var_BC >= 0 Then GoTo loc_004BD632
  loc_004BD630: GoTo loc_004BD63C
  loc_004BD632: var_120 = 0
  loc_004BD63C: 
  loc_004BD645: var_4 = &H1C
  loc_004BD666: var_B8 = Me
  loc_004BD680: Unknown_VTable_Call[edx+54h]
  loc_004BD692: If var_BC >= 0 Then GoTo loc_004BD6B7
  loc_004BD6B5: GoTo loc_004BD6C1
  loc_004BD6B7: var_124 = 0
  loc_004BD6C1: 
  loc_004BD6CA: var_4 = &H1E
  loc_004BD6EB: var_B8 = Me
  loc_004BD702: Unknown_VTable_Call[edx+6Ch]
  loc_004BD714: If var_BC >= 0 Then GoTo loc_004BD739
  loc_004BD737: GoTo loc_004BD743
  loc_004BD739: var_128 = 0
  loc_004BD743: 
  loc_004BD74C: var_4 = &H20
  loc_004BD76D: var_B8 = Me
  loc_004BD784: Unknown_VTable_Call[edx+000000ECh]
  loc_004BD799: If var_BC >= 0 Then GoTo loc_004BD7C1
  loc_004BD7BF: GoTo loc_004BD7CB
  loc_004BD7C1: var_12C = 0
  loc_004BD7CB: 
  loc_004BD7D4: var_4 = &H22
  loc_004BD7F5: var_B8 = Me
  loc_004BD80F: Unknown_VTable_Call[edx+54h]
  loc_004BD821: If var_BC >= 0 Then GoTo loc_004BD846
  loc_004BD844: GoTo loc_004BD850
  loc_004BD846: var_130 = 0
  loc_004BD850: 
  loc_004BD859: var_4 = &H24
  loc_004BD87A: var_B8 = Me
  loc_004BD894: Unknown_VTable_Call[edx+54h]
  loc_004BD8A6: If var_BC >= 0 Then GoTo loc_004BD8CB
  loc_004BD8C9: GoTo loc_004BD8D5
  loc_004BD8CB: var_134 = 0
  loc_004BD8D5: 
  loc_004BD8DE: var_4 = &H26
  loc_004BD8FF: var_B8 = Me
  loc_004BD919: Unknown_VTable_Call[edx+54h]
  loc_004BD92B: If var_BC >= 0 Then GoTo loc_004BD950
  loc_004BD94E: GoTo loc_004BD95A
  loc_004BD950: var_138 = 0
  loc_004BD95A: 
  loc_004BD963: var_4 = &H28
  loc_004BD984: var_B8 = Me
  loc_004BD99E: Unknown_VTable_Call[edx+54h]
  loc_004BD9B0: If var_BC >= 0 Then GoTo loc_004BD9D5
  loc_004BD9D3: GoTo loc_004BD9DF
  loc_004BD9D5: var_13C = 0
  loc_004BD9DF: 
  loc_004BD9E8: var_4 = &H2A
  loc_004BDA09: var_B8 = Me
  loc_004BDA23: Unknown_VTable_Call[edx+54h]
  loc_004BDA35: If var_BC >= 0 Then GoTo loc_004BDA5A
  loc_004BDA58: GoTo loc_004BDA64
  loc_004BDA5A: var_140 = 0
  loc_004BDA64: 
  loc_004BDA6D: var_4 = &H2C
  loc_004BDA8E: var_B8 = Me
  loc_004BDAA8: Unknown_VTable_Call[edx+54h]
  loc_004BDABA: If var_BC >= 0 Then GoTo loc_004BDADF
  loc_004BDADD: GoTo loc_004BDAE9
  loc_004BDADF: var_144 = 0
  loc_004BDAE9: 
  loc_004BDAF2: var_4 = &H2E
  loc_004BDB13: var_B8 = Me
  loc_004BDB2D: Unknown_VTable_Call[edx+54h]
  loc_004BDB3F: If var_BC >= 0 Then GoTo loc_004BDB64
  loc_004BDB62: GoTo loc_004BDB6E
  loc_004BDB64: var_148 = 0
  loc_004BDB6E: 
  loc_004BDB77: var_4 = &H30
  loc_004BDB98: var_B8 = Me
  loc_004BDBB2: Unknown_VTable_Call[edx+54h]
  loc_004BDBC4: If var_BC >= 0 Then GoTo loc_004BDBE9
  loc_004BDBE7: GoTo loc_004BDBF3
  loc_004BDBE9: var_14C = 0
  loc_004BDBF3: 
  loc_004BDBFC: var_4 = &H32
  loc_004BDC1D: var_B8 = Me
  loc_004BDC37: Unknown_VTable_Call[edx+54h]
  loc_004BDC49: If var_BC >= 0 Then GoTo loc_004BDC6E
  loc_004BDC6C: GoTo loc_004BDC78
  loc_004BDC6E: var_150 = 0
  loc_004BDC78: 
  loc_004BDC81: var_4 = &H34
  loc_004BDCA2: var_B8 = Me
  loc_004BDCBC: Unknown_VTable_Call[edx+54h]
  loc_004BDCCE: If var_BC >= 0 Then GoTo loc_004BDCF3
  loc_004BDCF1: GoTo loc_004BDCFD
  loc_004BDCF3: var_154 = 0
  loc_004BDCFD: 
  loc_004BDD06: var_4 = &H36
  loc_004BDD28: Set var_2C = Me
  loc_004BDD2F: Me.QueryInterface
  loc_004BDD41: var_4 = &H38
  loc_004BDD5F: Set var_C8 = Me
  loc_004BDD65: var_4 = &H3A
  loc_004BDD6C: var_78 = "MZê"
  loc_004BDD73: var_80 = 3
  loc_004BDDA9: var_C8.QueryInterface
  loc_004BDDAF: var_4 = &H3C
  loc_004BDDB6: var_78 = "MZê"
  loc_004BDDBD: var_80 = 3
  loc_004BDDF3: var_C8.QueryInterface
  loc_004BDDF9: var_4 = &H3E
  loc_004BDE00: var_78 = "MZê"
  loc_004BDE07: var_80 = 3
  loc_004BDE3D: var_C8.QueryInterface
  loc_004BDE43: var_4 = &H40
  loc_004BDE58: "MZê".QueryInterface
  loc_004BDE61: var_4 = &H42
  loc_004BDE71: Set var_C8 = 0
  loc_004BDE77: GoTo loc_004BE079
  loc_004BDE7C: var_4 = &H45
  loc_004BDE8B: var_28 = "LimpaTela"
  loc_004BDE99: var_24 = "frmSorteioRandomico"
  loc_004BDEA7: Proc_004D89D0(var_24, var_24, var_28)
  loc_004BDEAC: var_CC = Proc_004D89D0(var_24, var_24, var_28)
  loc_004BDECB: var_158 = Proc_004D89D0(var_24, var_24, var_28)
  loc_004BDED8: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004BDEFE
  loc_004BDEE1: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004BE059
  loc_004BDEEE: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004BE06A
  loc_004BDF05: call Err(00419F6Ch, 00000054h, var_2C, var_2C)
  loc_004BDF10: Set var_30 = Err(00419F6Ch, 00000054h, var_2C, var_2C)
  loc_004BDF16: var_C0 = var_30
  loc_004BDF1C: var_68 = 80020004h
  loc_004BDF23: var_70 = 10
  loc_004BDF2A: var_58 = 80020004h
  loc_004BDF31: var_60 = 10
  loc_004BDF38: var_48 = 80020004h
  loc_004BDF3F: var_50 = 10
  loc_004BDF46: var_38 = 80020004h
  loc_004BDF4D: var_40 = 10
  loc_004BDF54: call Err
  loc_004BDF5F: Set var_2C = Err
  loc_004BDF65: var_B8 = var_2C
  loc_004BDF81: Unknown_VTable_Call[ecx+1Ch]
  loc_004BDF93: If var_BC >= 0 Then GoTo loc_004BDFB8
  loc_004BDFB0: var_15C = var_2C
  loc_004BDFB6: GoTo loc_004BDFC2
  loc_004BDFB8: var_15C = 0
  loc_004BDFC2: 
  loc_004BDFE8: Unknown_VTable_Call[edx+44h]
  loc_004BDFFA: If var_30 >= 0 Then GoTo loc_004BE01F
  loc_004BE01D: GoTo loc_004BE029
  loc_004BE01F: var_160 = 0
  loc_004BE029: 
  loc_004BE057: GoTo loc_004BE079
  loc_004BE059: var_4 = &H49
  loc_004BE062: Resume
  loc_004BE068: GoTo loc_004BE079
  loc_004BE06A: var_4 = &H4B
  loc_004BE073: Resume
  loc_004BE079: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, var_30, var_30, 004188D4h)
  loc_004BE085: GoTo loc_004BE0C9
  loc_004BE0C8: Exit Sub
  loc_004BE0C9: 
End Sub

Public Sub Proc_15_22_4BE0F0
  loc_004BE119: var_14 = &H4092F0
  loc_004BE120: var_10 = 0
  loc_004BE127: var_C = 0
  loc_004BE12E: var_4 = 1
  loc_004BE135: var_4 = 2
  loc_004BE13E: On Error Resume Next
  loc_004BE144: var_4 = 5
  loc_004BE150: call __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_004BE15B: Set var_24 = __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_004BE161: var_4 = 7
  loc_004BE173: Set var_100 = var_24
  loc_004BE199: var_11C = &H4DC0A8
  loc_004BE1A3: GoTo loc_004BE1AF
  loc_004BE1A5: var_11C = &H4DC0A8
  loc_004BE1AF: 
  loc_004BE1B7: var_8C = &H4DC0A8
  loc_004BE1BD: var_94 = 9
  loc_004BE205: Unknown_VTable_Call[eax+2Ch]
  loc_004BE217: If var_D8 >= 0 Then GoTo loc_004BE23C
  loc_004BE234: var_120 = var_D8
  loc_004BE23A: GoTo loc_004BE246
  loc_004BE23C: var_120 = 0
  loc_004BE246: var_4 = 11
  loc_004BE25E: Unknown_VTable_Call[edx+000000F0h]
  loc_004BE273: If var_D8 >= 0 Then GoTo loc_004BE29B
  loc_004BE299: GoTo loc_004BE2A5
  loc_004BE29B: var_124 = 0
  loc_004BE2A5: var_4 = 13
  loc_004BE2BD: Unknown_VTable_Call[ecx+4Ch]
  loc_004BE2CF: If var_D8 >= 0 Then GoTo loc_004BE2F4
  loc_004BE2EC: var_128 = var_100
  loc_004BE2F2: GoTo loc_004BE2FE
  loc_004BE2F4: var_128 = 0
  loc_004BE2FE: var_4 = 15
  loc_004BE316: Unknown_VTable_Call[eax+5Ch]
  loc_004BE328: If var_D8 >= 0 Then GoTo loc_004BE34D
  loc_004BE345: var_12C = var_D8
  loc_004BE34B: GoTo loc_004BE357
  loc_004BE34D: var_12C = 0
  loc_004BE357: var_4 = &H11
  loc_004BE374: ReDim var_84(0 To 0)
  loc_004BE389: var_94 = &H4007
  loc_004BE3A1: ecx = ecx - eax+14h
  loc_004BE3A4: shl ecx, 04h
  loc_004BE3B0: ecx-eax+14h = ecx-eax+14h + eax+0Ch
  loc_004BE3B2: call __vbaVarZero(var_100, 00419CCCh, 00419CCCh, 00419CCCh, 00419CCCh, 00419CCCh, 00419CCCh, 00419CCCh, 00419CCCh)
  loc_004BE3BF: Proc_004AE990(__vbaVarZero(var_100, 00419CCCh, 00419CCCh, 00419CCCh, 00419CCCh, 00419CCCh, 00419CCCh, 00419CCCh, 00419CCCh), 9, var_84)
  loc_004BE3C9: var_28 = Proc_004AE990(__vbaVarZero(var_100, 00419CCCh, 00419CCCh, 00419CCCh, 00419CCCh, 00419CCCh, 00419CCCh, 00419CCCh, 00419CCCh), 9, var_84)
  loc_004BE3D8: call Erase(00000000h, var_84, var_84)
  loc_004BE409: var_30 = "Select Cd_Jogador, Qt_Cartela From PreReserva Where Dt_Sorteio =" & var_28 & "Order By Chave"
  loc_004BE41F: Unknown_VTable_Call[edx+70h]
  loc_004BE431: If var_D8 >= 0 Then GoTo loc_004BE456
  loc_004BE454: GoTo loc_004BE460
  loc_004BE456: var_130 = 0
  loc_004BE460: 
  loc_004BE477: var_4 = &H13
  loc_004BE47E: var_9C = 80020004h
  loc_004BE488: var_A4 = 10
  loc_004BE492: var_8C = 80020004h
  loc_004BE49C: var_94 = 10
  loc_004BE519: Unknown_VTable_Call[ecx+000000A0h]
  loc_004BE52E: If var_D8 >= 0 Then GoTo loc_004BE556
  loc_004BE54E: var_134 = var_100
  loc_004BE554: GoTo loc_004BE560
  loc_004BE556: var_134 = 0
  loc_004BE567: var_48 = 0
  loc_004BE56E: var_50 = 9
  loc_004BE5A7: Unknown_VTable_Call[eax+2Ch]
  loc_004BE5B9: If var_D8 >= 0 Then GoTo loc_004BE5DE
  loc_004BE5D6: var_138 = var_D8
  loc_004BE5DC: GoTo loc_004BE5E8
  loc_004BE5DE: var_138 = 0
  loc_004BE5E8: 
  loc_004BE5F1: var_4 = &H17
  loc_004BE60E: Unknown_VTable_Call[eax+50h]
  loc_004BE620: If var_D8 >= 0 Then GoTo loc_004BE645
  loc_004BE63D: var_13C = var_D8
  loc_004BE643: GoTo loc_004BE64F
  loc_004BE645: var_13C = 0
  loc_004BE64F: 
  loc_004BE658: If word ptr var_C8 <> 0 Then GoTo loc_004BE9F3
  loc_004BE65E: var_4 = &H19
  loc_004BE678: Unknown_VTable_Call[ecx+54h]
  loc_004BE68A: If var_D8 >= 0 Then GoTo loc_004BE6AF
  loc_004BE6A7: var_140 = var_100
  loc_004BE6AD: GoTo loc_004BE6B9
  loc_004BE6AF: var_140 = 0
  loc_004BE6B9: 
  loc_004BE6BC: var_DC = var_34
  loc_004BE6C2: var_8C = "Cd_Jogador"
  loc_004BE6CC: var_94 = 8
  loc_004BE718: Unknown_VTable_Call[edx+28h]
  loc_004BE72A: If var_E0 >= 0 Then GoTo loc_004BE74F
  loc_004BE74D: GoTo loc_004BE759
  loc_004BE74F: var_144 = 0
  loc_004BE759: 
  loc_004BE75C: var_E4 = var_38
  loc_004BE775: Unknown_VTable_Call[eax+34h]
  loc_004BE787: If var_E8 >= 0 Then GoTo loc_004BE7AC
  loc_004BE7A4: var_148 = var_E8
  loc_004BE7AA: GoTo loc_004BE7B6
  loc_004BE7AC: var_148 = 0
  loc_004BE7B6: 
  loc_004BE7C9: Unknown_VTable_Call[eax+54h]
  loc_004BE7DB: If var_EC >= 0 Then GoTo loc_004BE800
  loc_004BE7F8: var_14C = var_EC
  loc_004BE7FE: GoTo loc_004BE80A
  loc_004BE800: var_14C = 0
  loc_004BE80A: 
  loc_004BE80D: var_F0 = var_3C
  loc_004BE813: var_9C = "Qt_Cartela"
  loc_004BE81D: var_A4 = 8
  loc_004BE869: Unknown_VTable_Call[ecx+28h]
  loc_004BE87B: If var_F4 >= 0 Then GoTo loc_004BE8A0
  loc_004BE898: var_150 = var_3C
  loc_004BE89E: GoTo loc_004BE8AA
  loc_004BE8A0: var_150 = 0
  loc_004BE8AA: 
  loc_004BE8AD: var_F8 = var_40
  loc_004BE8C6: Unknown_VTable_Call[edx+34h]
  loc_004BE8D8: If var_FC >= 0 Then GoTo loc_004BE8FD
  loc_004BE8FB: GoTo loc_004BE907
  loc_004BE8FD: var_154 = 0
  loc_004BE907: 
  loc_004BE91D: var_60 = CInt(var_40)
  loc_004BE923: var_C8 = var_60
  loc_004BE92E: Var_Ret_1 = CLng(9)
  loc_004BE934: var_D4 = Var_Ret_1
  loc_004BE95A: Proc_004A5D70(var_70, Var_Ret_1, var_60)
  loc_004BE991: var_4 = &H1B
  loc_004BE9A7: Unknown_VTable_Call[eax+00000090h]
  loc_004BE9BC: If var_D8 >= 0 Then GoTo loc_004BE9E4
  loc_004BE9DC: var_158 = var_D8
  loc_004BE9E2: GoTo loc_004BE9EE
  loc_004BE9E4: var_158 = 0
  loc_004BE9EE: GoTo loc_004BE5F1
  loc_004BE9F3: var_4 = &H1F
  loc_004BEA09: Unknown_VTable_Call[edx+00000080h]
  loc_004BEA1E: If var_D8 >= 0 Then GoTo loc_004BEA46
  loc_004BEA44: GoTo loc_004BEA50
  loc_004BEA46: var_15C = 0
  loc_004BEA70: var_160 = &H4DC0A8
  loc_004BEA7A: GoTo loc_004BEA86
  loc_004BEA7C: var_160 = &H4DC0A8
  loc_004BEA86: 
  loc_004BEA8E: var_8C = &H4DC0A8
  loc_004BEA94: var_94 = 9
  loc_004BEADC: Unknown_VTable_Call[eax+2Ch]
  loc_004BEAEE: If var_D8 >= 0 Then GoTo loc_004BEB13
  loc_004BEB0B: var_164 = var_D8
  loc_004BEB11: GoTo loc_004BEB1D
  loc_004BEB13: var_164 = 0
  loc_004BEB1D: var_4 = &H23
  loc_004BEB38: Unknown_VTable_Call[edx+70h]
  loc_004BEB4A: If var_D8 >= 0 Then GoTo loc_004BEB6F
  loc_004BEB6D: GoTo loc_004BEB79
  loc_004BEB6F: var_168 = 0
  loc_004BEB79: var_4 = &H25
  loc_004BEB93: Unknown_VTable_Call[edx+74h]
  loc_004BEBA5: If var_D8 >= 0 Then GoTo loc_004BEBCA
  loc_004BEBC8: GoTo loc_004BEBD4
  loc_004BEBCA: var_16C = 0
  loc_004BEBD4: var_8C = "From PreVenda Where Cd_Prevenda = 0"
  loc_004BEBDE: var_94 = 8
  loc_004BEBF7: var_60 = 9 & "From PreVenda Where Cd_Prevenda
  loc_004BEC02: var_28 = CStr(var_60)
  loc_004BEC18: Unknown_VTable_Call[edx+70h]
  loc_004BEC2A: If var_34 >= 0 Then GoTo loc_004BEC4F
  loc_004BEC4D: GoTo loc_004BEC59
  loc_004BEC4F: var_170 = 0
  loc_004BEC59: 
  loc_004BEC75: var_4 = &H27
  loc_004BEC7C: var_9C = 80020004h
  loc_004BEC86: var_A4 = 10
  loc_004BEC90: var_8C = 80020004h
  loc_004BEC9A: var_94 = 10
  loc_004BED17: Unknown_VTable_Call[eax+000000A0h]
  loc_004BED2C: If var_D8 >= 0 Then GoTo loc_004BED54
  loc_004BED4C: var_174 = var_D8
  loc_004BED52: GoTo loc_004BED5E
  loc_004BED54: var_174 = 0
  loc_004BED65: var_48 = 0
  loc_004BED6C: var_50 = 9
  loc_004BEDA5: Unknown_VTable_Call[edx+2Ch]
  loc_004BEDB7: If var_D8 >= 0 Then GoTo loc_004BEDDC
  loc_004BEDDA: GoTo loc_004BEDE6
  loc_004BEDDC: var_178 = 0
  loc_004BEDE6: 
  loc_004BEDEF: var_4 = &H2B
  loc_004BEE0C: Unknown_VTable_Call[edx+50h]
  loc_004BEE1E: If var_D8 >= 0 Then GoTo loc_004BEE43
  loc_004BEE41: GoTo loc_004BEE4D
  loc_004BEE43: var_17C = 0
  loc_004BEE4D: 
  loc_004BEE56: If var_60 <> 0 Then GoTo loc_004BF1F1
  loc_004BEE5C: var_4 = &H2D
  loc_004BEE76: Unknown_VTable_Call[eax+54h]
  loc_004BEE88: If var_D8 >= 0 Then GoTo loc_004BEEAD
  loc_004BEEA5: var_180 = var_D8
  loc_004BEEAB: GoTo loc_004BEEB7
  loc_004BEEAD: var_180 = 0
  loc_004BEEB7: 
  loc_004BEEBA: var_DC = var_34
  loc_004BEEC0: var_8C = "Cd_Jogador"
  loc_004BEECA: var_94 = 8
  loc_004BEF16: Unknown_VTable_Call[ecx+28h]
  loc_004BEF28: If var_E0 >= 0 Then GoTo loc_004BEF4D
  loc_004BEF45: var_184 = var_34
  loc_004BEF4B: GoTo loc_004BEF57
  loc_004BEF4D: var_184 = 0
  loc_004BEF57: 
  loc_004BEF5A: var_E4 = var_38
  loc_004BEF73: Unknown_VTable_Call[edx+34h]
  loc_004BEF85: If var_E8 >= 0 Then GoTo loc_004BEFAA
  loc_004BEFA8: GoTo loc_004BEFB4
  loc_004BEFAA: var_188 = 0
  loc_004BEFB4: 
  loc_004BEFC7: Unknown_VTable_Call[edx+54h]
  loc_004BEFD9: If var_EC >= 0 Then GoTo loc_004BEFFE
  loc_004BEFFC: GoTo loc_004BF008
  loc_004BEFFE: var_18C = 0
  loc_004BF008: 
  loc_004BF00B: var_F0 = var_3C
  loc_004BF011: var_9C = "Qt_Cartela"
  loc_004BF01B: var_A4 = 8
  loc_004BF067: Unknown_VTable_Call[eax+28h]
  loc_004BF079: If var_F4 >= 0 Then GoTo loc_004BF09E
  loc_004BF096: var_190 = var_F4
  loc_004BF09C: GoTo loc_004BF0A8
  loc_004BF09E: var_190 = 0
  loc_004BF0A8: 
  loc_004BF0AB: var_F8 = var_40
  loc_004BF0C4: Unknown_VTable_Call[ecx+34h]
  loc_004BF0D6: If var_FC >= 0 Then GoTo loc_004BF0FB
  loc_004BF0F3: var_194 = var_40
  loc_004BF0F9: GoTo loc_004BF105
  loc_004BF0FB: var_194 = 0
  loc_004BF105: 
  loc_004BF11B: var_60 = CInt(var_40)
  loc_004BF121: var_C8 = var_60
  loc_004BF12C: Var_Ret_2 = CLng(9)
  loc_004BF132: var_D4 = Var_Ret_2
  loc_004BF158: Proc_004A5D70(var_60, var_70, Var_Ret_1)
  loc_004BF18F: var_4 = &H2F
  loc_004BF1A5: Unknown_VTable_Call[edx+00000090h]
  loc_004BF1BA: If var_D8 >= 0 Then GoTo loc_004BF1E2
  loc_004BF1E0: GoTo loc_004BF1EC
  loc_004BF1E2: var_198 = 0
  loc_004BF1EC: GoTo loc_004BEDEF
  loc_004BF1F1: var_4 = &H33
  loc_004BF211: var_19C = &H4DC0A8
  loc_004BF21B: GoTo loc_004BF227
  loc_004BF21D: var_19C = &H4DC0A8
  loc_004BF227: 
  loc_004BF22F: var_D8 = &H4DC0A8
  loc_004BF235: var_48 = 80020004h
  loc_004BF23C: var_50 = 10
  loc_004BF246: call __vbaFreeVarg(00419CCCh, 00000090h, var_100, var_70, var_70, Var_Ret_1, var_60, var_60, var_60)
  loc_004BF26A: Unknown_VTable_Call[edx+40h]
  loc_004BF27C: If var_34 >= 0 Then GoTo loc_004BF2A1
  loc_004BF29F: GoTo loc_004BF2AB
  loc_004BF2A1: var_1A0 = 0
  loc_004BF2AB: 
  loc_004BF2BD: var_4 = &H35
  loc_004BF2CD: Set var_100 = 0
  loc_004BF2D3: var_4 = &H37
  loc_004BF2E3: Unknown_VTable_Call[edx+00000080h]
  loc_004BF2F8: If var_D8 >= 0 Then GoTo loc_004BF31D
  loc_004BF31B: GoTo loc_004BF327
  loc_004BF31D: var_1A4 = 0
  loc_004BF327: var_4 = &H39
  loc_004BF335: call __vbaCastObj(00000000h, 00419CBCh, var_24, 00419CCCh, 00000080h, var_24, var_D8, 00418F44h, 00000040h)
  loc_004BF340: Set var_24 = __vbaCastObj(00000000h, 00419CBCh, var_24, 00419CCCh, 00000080h, var_24, var_D8, 00418F44h, 00000040h)
  loc_004BF346: GoTo loc_004BF548
  loc_004BF34B: var_4 = &H3C
  loc_004BF35A: var_2C = "ProcessaPreReserva"
  loc_004BF368: var_28 = "frmSorteioRandomico"
  loc_004BF376: Proc_004D89D0(var_28, var_28, var_2C)
  loc_004BF37B: var_104 = Proc_004D89D0(var_28, var_28, var_2C)
  loc_004BF39A: var_1A8 = Proc_004D89D0(var_28, var_28, var_2C)
  loc_004BF3A7: If Proc_004D89D0(var_28, var_28, var_2C) = 0 Then GoTo loc_004BF3CD
  loc_004BF3B0: If Proc_004D89D0(var_28, var_28, var_2C) = 0 Then GoTo loc_004BF528
  loc_004BF3BD: If Proc_004D89D0(var_28, var_28, var_2C) = 0 Then GoTo loc_004BF539
  loc_004BF3DF: Set var_38 = Err
  loc_004BF3EB: var_78 = 80020004h
  loc_004BF3F2: var_80 = 10
  loc_004BF3F9: var_68 = 80020004h
  loc_004BF400: var_70 = 10
  loc_004BF407: var_58 = 80020004h
  loc_004BF40E: var_60 = 10
  loc_004BF415: var_48 = 80020004h
  loc_004BF41C: var_50 = 10
  loc_004BF423: call Err
  loc_004BF42E: Set var_34 = Err
  loc_004BF450: Unknown_VTable_Call[ecx+1Ch]
  loc_004BF462: If var_34 >= 0 Then GoTo loc_004BF487
  loc_004BF47F: var_1AC = var_34
  loc_004BF485: GoTo loc_004BF491
  loc_004BF487: var_1AC = 0
  loc_004BF491: 
  loc_004BF4B7: Unknown_VTable_Call[edx+44h]
  loc_004BF4C9: If var_38 >= 0 Then GoTo loc_004BF4EE
  loc_004BF4EC: GoTo loc_004BF4F8
  loc_004BF4EE: var_1B0 = 0
  loc_004BF4F8: 
  loc_004BF526: GoTo loc_004BF548
  loc_004BF528: var_4 = &H40
  loc_004BF531: Resume
  loc_004BF537: GoTo loc_004BF548
  loc_004BF542: Resume
  loc_004BF548: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_38, 004188D4h, 00000044h, var_38, var_38, 004188D4h)
  loc_004BF553: GoTo loc_004BF5B2
  loc_004BF5B1: Exit Sub
  loc_004BF5B2: 
End Sub

Public Sub Proc_15_23_4BF5E0
  Dim var_E0 As Me
  Dim var_BC As Variant
  Dim var_34 As Me
  Dim var_E4 As Me
  Dim var_C4 As Label
  loc_004BF609: var_14 = &H4094C8
  loc_004BF610: var_10 = 0
  loc_004BF617: var_C = 0
  loc_004BF61E: var_4 = 1
  loc_004BF625: var_4 = 2
  loc_004BF62E: On Error Resume Next
  loc_004BF634: var_4 = 4
  loc_004BF644: frmSorteioRandomico.Proc_15_24_4C1220(Me, 00000001h, edi, esi)
  loc_004BF66A: var_124 = &H4DC064
  loc_004BF674: GoTo loc_004BF680
  loc_004BF676: var_124 = &H4DC064
  loc_004BF680: 
  loc_004BF699: .DispID_534
  loc_004BF6B1: Set var_E0 = &H4DC064
  loc_004BF6C0: var_4 = 8
  loc_004BF6DD: Unknown_VTable_Call[eax+000000DCh]
  loc_004BF6F2: If var_C4 >= 0 Then GoTo loc_004BF71A
  loc_004BF712: var_128 = var_C4
  loc_004BF718: GoTo loc_004BF724
  loc_004BF71A: var_128 = 0
  loc_004BF72B: If var_C0 = 0 Then GoTo loc_004BF78A
  loc_004BF72D: var_4 = 9
  loc_004BF743: var_E0 = envJogoBingo.Width
  loc_004BF758: If var_E0 >= 0 Then GoTo loc_004BF780
  loc_004BF778: var_12C = var_E0
  loc_004BF77E: GoTo loc_004BF78A
  loc_004BF780: var_12C = 0
  loc_004BF79A: var_84 = &H4003
  loc_004BF7BD: var_130 = &H4DC064
  loc_004BF7C7: GoTo loc_004BF7D3
  loc_004BF7C9: var_130 = &H4DC064
  loc_004BF7D3: 
  loc_004BF809: .DispID_1
  loc_004BF812: var_4 = 14
  loc_004BF82F: call envJogoBingo.SaveProp(var_B8, 00419CCCh, 00000080h, 00419CCCh, 000000DCh, var_E0, var_C0)
  loc_004BF841: If envJogoBingo.SaveProp(var_B8, 00419CCCh, 00000080h, 00419CCCh, 000000DCh, var_E0, var_C0) >= 0 Then GoTo loc_004BF866
  loc_004BF85E: var_134 = envJogoBingo.SaveProp(var_B8, 00419CCCh, 00000080h, 00419CCCh, 000000DCh, var_E0, var_C0)
  loc_004BF864: GoTo loc_004BF870
  loc_004BF866: var_134 = 0
  loc_004BF870: 
  loc_004BF886: var_BC = Me.Caption
  loc_004BF88B: var_C8 = var_BC
  loc_004BF898: If var_BC >= 0 Then GoTo loc_004BF8BD
  loc_004BF8B5: var_138 = var_BC
  loc_004BF8BB: GoTo loc_004BF8C7
  loc_004BF8BD: var_138 = 0
  loc_004BF8C7: 
  loc_004BF8D2: eax = word ptr var_B8 + 1
  loc_004BF8DE: ecx = word ptr var_BC + 1
  loc_004BF8DF: eax = word ptr var_B8 + 1 Or word ptr var_BC + 1
  loc_004BF8E3: If word ptr var_B8 + 1 Or word ptr var_BC + 1 = 0 Then GoTo loc_004C0598
  loc_004BF903: Me.Caption = var_2C
  loc_004BF915: If var_E0 >= 0 Then GoTo loc_004BF93A
  loc_004BF932: var_13C = var_E0
  loc_004BF938: GoTo loc_004BF944
  loc_004BF93A: var_13C = 0
  loc_004BF944: 
  loc_004BF947: var_C8 = var_2C
  loc_004BF94D: var_7C = "Vl_Cartela"
  loc_004BF954: var_84 = 8
  loc_004BF997: Me.var_30 = Forms
  loc_004BF99C: var_CC = var_BC
  loc_004BF9A9: If var_BC >= 0 Then GoTo loc_004BF9CE
  loc_004BF9C6: var_140 = var_BC
  loc_004BF9CC: GoTo loc_004BF9D8
  loc_004BF9CE: var_140 = 0
  loc_004BF9D8: 
  loc_004BF9F2: var_D0 = Me
  loc_004BF9F8: var_9C = "R$"
  loc_004BFA02: var_A4 = 8
  loc_004BFA0C: var_8C = "#0.00"
  loc_004BFA16: var_94 = 8
  loc_004BFA32: var_100 = var_30
  loc_004BFA38: var_30 = 0
  loc_004BFA48: var_44 = 9
  loc_004BFA5F: var_64 = Format(9, 8)
  loc_004BFA7F: var_24 = CStr(8 & "")
  loc_004BFA95: Unknown_VTable_Call[edx+54h]
  loc_004BFAA7: If var_D4 >= 0 Then GoTo loc_004BFACC
  loc_004BFACA: GoTo loc_004BFAD6
  loc_004BFACC: var_144 = 0
  loc_004BFAD6: 
  loc_004BFB27: Unknown_VTable_Call[edx+54h]
  loc_004BFB39: If var_E0 >= 0 Then GoTo loc_004BFB5E
  loc_004BFB5C: GoTo loc_004BFB68
  loc_004BFB5E: var_148 = 0
  loc_004BFB68: 
  loc_004BFB6B: var_C8 = var_2C
  loc_004BFB71: var_7C = "Vl_Linha"
  loc_004BFB78: var_84 = 8
  loc_004BFBBB: 0 = lblVl_Cartela.VtFont
  loc_004BFBC0: var_CC = var_BC
  loc_004BFBCD: If var_BC >= 0 Then GoTo loc_004BFBF2
  loc_004BFBEA: var_14C = var_BC
  loc_004BFBF0: GoTo loc_004BFBFC
  loc_004BFBF2: var_14C = 0
  loc_004BFBFC: 
  loc_004BFC16: var_D0 = Me
  loc_004BFC1C: var_9C = "R$"
  loc_004BFC26: var_A4 = 8
  loc_004BFC30: var_8C = "#0.00"
  loc_004BFC3A: var_94 = 8
  loc_004BFC5C: var_30 = 0
  loc_004BFC69: var_3C = var_104
  loc_004BFC6C: var_44 = 9
  loc_004BFC83: var_64 = Format(9, 8)
  loc_004BFCA3: var_24 = CStr(8 & var_104)
  loc_004BFCB9: Unknown_VTable_Call[eax+54h]
  loc_004BFCCB: If var_D4 >= 0 Then GoTo loc_004BFCF0
  loc_004BFCE8: var_150 = var_D4
  loc_004BFCEE: GoTo loc_004BFCFA
  loc_004BFCF0: var_150 = 0
  loc_004BFCFA: 
  loc_004BFD4B: Unknown_VTable_Call[eax+54h]
  loc_004BFD5D: If var_C4 >= 0 Then GoTo loc_004BFD82
  loc_004BFD7A: var_154 = var_C4
  loc_004BFD80: GoTo loc_004BFD8C
  loc_004BFD82: var_154 = 0
  loc_004BFD8C: 
  loc_004BFD8F: var_C8 = var_2C
  loc_004BFD95: var_7C = "Vl_Bingo"
  loc_004BFD9C: var_84 = 8
  loc_004BFDDF: 0 = lblVl_Linha.VtFont
  loc_004BFDE4: var_CC = var_BC
  loc_004BFDF1: If var_BC >= 0 Then GoTo loc_004BFE16
  loc_004BFE0E: var_158 = var_BC
  loc_004BFE14: GoTo loc_004BFE20
  loc_004BFE16: var_158 = 0
  loc_004BFE20: 
  loc_004BFE34: Set var_34 = var_34
  loc_004BFE3A: var_D0 = var_34
  loc_004BFE40: var_9C = "R$"
  loc_004BFE4A: var_A4 = 8
  loc_004BFE54: var_8C = "#0.00"
  loc_004BFE5E: var_94 = 8
  loc_004BFE80: var_30 = 0
  loc_004BFE8D: var_3C = var_108
  loc_004BFE90: var_44 = 9
  loc_004BFEA7: var_64 = Format(9, 8)
  loc_004BFEC7: var_24 = CStr(8 & var_108)
  loc_004BFEDD: Unknown_VTable_Call[ecx+54h]
  loc_004BFEEF: If var_D4 >= 0 Then GoTo loc_004BFF14
  loc_004BFF0C: var_15C = var_34
  loc_004BFF12: GoTo loc_004BFF1E
  loc_004BFF14: var_15C = 0
  loc_004BFF1E: 
  loc_004BFF6F: Unknown_VTable_Call[ecx+54h]
  loc_004BFF81: If var_C4 >= 0 Then GoTo loc_004BFFA6
  loc_004BFF9E: var_160 = var_E0
  loc_004BFFA4: GoTo loc_004BFFB0
  loc_004BFFA6: var_160 = 0
  loc_004BFFB0: 
  loc_004BFFB3: var_C8 = var_2C
  loc_004BFFB9: var_7C = "Vl_Acumulado"
  loc_004BFFC0: var_84 = 8
  loc_004C0003: 0 = lblVl_Bingo.VtFont
  loc_004C0008: var_CC = var_BC
  loc_004C0015: If var_BC >= 0 Then GoTo loc_004C003A
  loc_004C0032: var_164 = var_BC
  loc_004C0038: GoTo loc_004C0044
  loc_004C003A: var_164 = 0
  loc_004C0044: 
  loc_004C005E: var_D0 = Me
  loc_004C0064: var_9C = "R$"
  loc_004C006E: var_A4 = 8
  loc_004C0078: var_8C = "#0.00"
  loc_004C0082: var_94 = 8
  loc_004C00A4: var_30 = 0
  loc_004C00B1: var_3C = var_10C
  loc_004C00B4: var_44 = 9
  loc_004C00CB: var_64 = Format(9, 8)
  loc_004C00EB: var_24 = CStr(8 & var_10C)
  loc_004C0101: Unknown_VTable_Call[edx+54h]
  loc_004C0113: If var_D4 >= 0 Then GoTo loc_004C0138
  loc_004C0136: GoTo loc_004C0142
  loc_004C0138: var_168 = 0
  loc_004C0142: 
  loc_004C0193: Unknown_VTable_Call[edx+54h]
  loc_004C01A5: If var_C4 >= 0 Then GoTo loc_004C01CA
  loc_004C01C8: GoTo loc_004C01D4
  loc_004C01CA: var_16C = 0
  loc_004C01D4: 
  loc_004C01D7: var_C8 = var_2C
  loc_004C01DD: var_7C = "Vl_SuperBingo"
  loc_004C01E4: var_84 = 8
  loc_004C0227: 0 = lblVl_Acumulado.VtFont
  loc_004C022C: var_CC = var_BC
  loc_004C0239: If var_BC >= 0 Then GoTo loc_004C025E
  loc_004C0256: var_170 = var_BC
  loc_004C025C: GoTo loc_004C0268
  loc_004C025E: var_170 = 0
  loc_004C0268: 
  loc_004C0282: var_D0 = Me
  loc_004C0288: var_9C = "R$"
  loc_004C0292: var_A4 = 8
  loc_004C029C: var_8C = "#0.00"
  loc_004C02A6: var_94 = 8
  loc_004C02B9: var_54 = 8
  loc_004C02C8: var_30 = 0
  loc_004C02D5: var_3C = var_110
  loc_004C02D8: var_44 = 9
  loc_004C02EF: var_64 = Format(9, var_54)
  loc_004C030F: var_24 = CStr(8 & var_110)
  loc_004C0325: Unknown_VTable_Call[eax+54h]
  loc_004C0337: If var_D4 >= 0 Then GoTo loc_004C035C
  loc_004C0354: var_174 = var_D4
  loc_004C035A: GoTo loc_004C0366
  loc_004C035C: var_174 = 0
  loc_004C0366: 
  loc_004C039D: var_4 = &H1A
  loc_004C03B8: Set var_34 = Me
  loc_004C03BE: var_D8 = var_34
  loc_004C03D7: Unknown_VTable_Call[ecx+54h]
  loc_004C03E9: If var_C4 >= 0 Then GoTo loc_004C040E
  loc_004C0406: var_178 = var_E0
  loc_004C040C: GoTo loc_004C0418
  loc_004C040E: var_178 = 0
  loc_004C0418: 
  loc_004C041B: var_C8 = var_2C
  loc_004C0421: var_7C = "Qt_BolaMaxima"
  loc_004C0428: var_84 = 8
  loc_004C046B: 0 = lblQt_BolaMaxima.VtFont
  loc_004C0470: var_CC = var_BC
  loc_004C047D: If var_BC >= 0 Then GoTo loc_004C04A2
  loc_004C049A: var_17C = var_BC
  loc_004C04A0: GoTo loc_004C04AC
  loc_004C04A2: var_17C = 0
  loc_004C04AC: 
  loc_004C04C8: call Me.SaveProp(9, var_BC, 00419D9Ch, 00000028h, var_E0, 00419CCCh, 00000054h, var_E0)
  loc_004C04CD: var_D4 = Me.SaveProp(9, var_BC, 00419D9Ch, 00000028h, var_E0, 00419CCCh, 00000054h, var_E0)
  loc_004C04DA: If var_D4 >= 0 Then GoTo loc_004C04FF
  loc_004C04F7: var_180 = var_D4
  loc_004C04FD: GoTo loc_004C0509
  loc_004C04FF: var_180 = 0
  loc_004C0509: 
  loc_004C050D: ecx = var_34
  loc_004C052E: Me.Caption = var_D4
  loc_004C0533: var_DC = var_34
  loc_004C0540: If var_34 >= 0 Then GoTo loc_004C0565
  loc_004C055D: var_184 = var_34
  loc_004C0563: GoTo loc_004C056F
  loc_004C0565: var_184 = 0
  loc_004C056F: 
  loc_004C0598: var_4 = &H1E
  loc_004C05A8: Set var_E0 = 0
  loc_004C05CE: var_188 = &H4DC064
  loc_004C05D8: GoTo loc_004C05E4
  loc_004C05DA: var_188 = &H4DC064
  loc_004C05E4: 
  loc_004C05FD: .DispID_4FF
  loc_004C0615: Set var_E4 = var_E4
  loc_004C0624: var_4 = &H22
  loc_004C0641: Unknown_VTable_Call[edx+000000DCh]
  loc_004C0656: If var_C4 >= 0 Then GoTo loc_004C067E
  loc_004C067C: GoTo loc_004C0688
  loc_004C067E: var_18C = 0
  loc_004C068F: If var_C0 = 0 Then GoTo loc_004C06EE
  loc_004C0691: var_4 = &H23
  loc_004C06A7: var_E4 = envJogoBingo.Width
  loc_004C06BC: If var_E4 >= 0 Then GoTo loc_004C06E4
  loc_004C06DC: var_190 = var_E4
  loc_004C06E2: GoTo loc_004C06EE
  loc_004C06E4: var_190 = 0
  loc_004C070E: var_194 = &H4DC064
  loc_004C0718: GoTo loc_004C0724
  loc_004C071A: var_194 = &H4DC064
  loc_004C0724: 
  loc_004C073D: var_4 = &H28
  loc_004C075A: call var_E4.SaveProp(var_B8, 00419CCCh, 00000080h, 00419CCCh, 000000DCh, var_E4, var_C0)
  loc_004C075F: var_C4 = var_E4.SaveProp(var_B8, 00419CCCh, 00000080h, 00419CCCh, 000000DCh, var_E4, var_C0)
  loc_004C076C: If var_C4 >= 0 Then GoTo loc_004C0791
  loc_004C0789: var_198 = var_C4
  loc_004C078F: GoTo loc_004C079B
  loc_004C0791: var_198 = 0
  loc_004C079B: 
  loc_004C07B1: var_BC = Me.Caption
  loc_004C07B6: var_C8 = var_BC
  loc_004C07C3: If var_BC >= 0 Then GoTo loc_004C07E8
  loc_004C07E0: var_19C = var_BC
  loc_004C07E6: GoTo loc_004C07F2
  loc_004C07E8: var_19C = 0
  loc_004C07F2: 
  loc_004C07FD: ecx = word ptr var_B8 + 1
  loc_004C0809: edx = word ptr var_BC + 1
  loc_004C080A: ecx = word ptr var_B8 + 1 Or word ptr var_BC + 1
  loc_004C080E: If word ptr var_B8 + 1 Or word ptr var_BC + 1 = 0 Then GoTo loc_004C0F7C
  loc_004C082E: Me.Caption = var_2C
  loc_004C0840: If var_E4 >= 0 Then GoTo loc_004C0865
  loc_004C085D: var_1A0 = var_E4
  loc_004C0863: GoTo loc_004C086F
  loc_004C0865: var_1A0 = 0
  loc_004C086F: 
  loc_004C0872: var_C8 = var_2C
  loc_004C0878: var_7C = "CartelaInicial"
  loc_004C087F: var_84 = 8
  loc_004C08C2: Me.0 = Forms
  loc_004C08C7: var_CC = var_BC
  loc_004C08D4: If var_BC >= 0 Then GoTo loc_004C08F9
  loc_004C08F1: var_1A4 = var_BC
  loc_004C08F7: GoTo loc_004C0903
  loc_004C08F9: var_1A4 = 0
  loc_004C0903: 
  loc_004C0917: Set var_34 = Me
  loc_004C091D: var_D0 = var_34
  loc_004C0935: var_30 = 0
  loc_004C0942: var_3C = var_114
  loc_004C0945: var_44 = 9
  loc_004C095B: Proc_004ADD10(var_54, 9, var_B8)
  loc_004C0968: var_24 = CStr(var_54)
  loc_004C097E: Unknown_VTable_Call[ecx+54h]
  loc_004C0990: If var_D4 >= 0 Then GoTo loc_004C09B5
  loc_004C09AD: var_1A8 = var_34
  loc_004C09B3: GoTo loc_004C09BF
  loc_004C09B5: var_1A8 = 0
  loc_004C09BF: 
  loc_004C0A08: Unknown_VTable_Call[edx+54h]
  loc_004C0A1A: If var_E4 >= 0 Then GoTo loc_004C0A3F
  loc_004C0A3D: GoTo loc_004C0A49
  loc_004C0A3F: var_1AC = 0
  loc_004C0A49: 
  loc_004C0A4C: var_C8 = var_2C
  loc_004C0A52: var_7C = "CartelaFinal"
  loc_004C0A59: var_84 = 8
  loc_004C0A9C: 0 = lblCartelaIni.VtFont
  loc_004C0AA1: var_CC = var_BC
  loc_004C0AAE: If var_BC >= 0 Then GoTo loc_004C0AD3
  loc_004C0ACB: var_1B0 = var_BC
  loc_004C0AD1: GoTo loc_004C0ADD
  loc_004C0AD3: var_1B0 = 0
  loc_004C0ADD: 
  loc_004C0AF1: Set var_34 = Me
  loc_004C0AF7: var_D0 = var_34
  loc_004C0B0F: var_30 = 0
  loc_004C0B1C: var_3C = var_118
  loc_004C0B1F: var_44 = 9
  loc_004C0B35: Proc_004ADD10(var_54, 9, var_B8)
  loc_004C0B42: var_24 = CStr(var_54)
  loc_004C0B58: Unknown_VTable_Call[ecx+54h]
  loc_004C0B6A: If var_D4 >= 0 Then GoTo loc_004C0B8F
  loc_004C0B87: var_1B4 = var_34
  loc_004C0B8D: GoTo loc_004C0B99
  loc_004C0B8F: var_1B4 = 0
  loc_004C0B99: 
  loc_004C0BE2: Unknown_VTable_Call[edx+54h]
  loc_004C0BF4: If var_C4 >= 0 Then GoTo loc_004C0C19
  loc_004C0C17: GoTo loc_004C0C23
  loc_004C0C19: var_1B8 = 0
  loc_004C0C23: 
  loc_004C0C26: var_C8 = var_2C
  loc_004C0C2C: var_7C = "QtCartelas"
  loc_004C0C33: var_84 = 8
  loc_004C0C76: 0 = lblCartelaFim.VtFont
  loc_004C0C7B: var_CC = var_BC
  loc_004C0C88: If var_BC >= 0 Then GoTo loc_004C0CAD
  loc_004C0CA5: var_1BC = var_BC
  loc_004C0CAB: GoTo loc_004C0CB7
  loc_004C0CAD: var_1BC = 0
  loc_004C0CB7: 
  loc_004C0CCB: Set var_34 = Me
  loc_004C0CD1: var_D0 = var_34
  loc_004C0CE9: var_30 = 0
  loc_004C0CF6: var_3C = var_11C
  loc_004C0CF9: var_44 = 9
  loc_004C0D0F: Proc_004ADD10(var_54, 9, var_B8)
  loc_004C0D1C: var_24 = CStr(var_54)
  loc_004C0D32: Unknown_VTable_Call[ecx+54h]
  loc_004C0D44: If var_D4 >= 0 Then GoTo loc_004C0D69
  loc_004C0D61: var_1C0 = var_34
  loc_004C0D67: GoTo loc_004C0D73
  loc_004C0D69: var_1C0 = 0
  loc_004C0D73: 
  loc_004C0DBC: Unknown_VTable_Call[edx+54h]
  loc_004C0DCE: If var_C4 >= 0 Then GoTo loc_004C0DF3
  loc_004C0DF1: GoTo loc_004C0DFD
  loc_004C0DF3: var_1C4 = 0
  loc_004C0DFD: 
  loc_004C0E00: var_C8 = var_2C
  loc_004C0E06: var_7C = "QtJogadores"
  loc_004C0E0D: var_84 = 8
  loc_004C0E50: 0 = lblQtCartelas.VtFont
  loc_004C0E55: var_CC = var_BC
  loc_004C0E62: If var_BC >= 0 Then GoTo loc_004C0E87
  loc_004C0E7F: var_1C8 = var_BC
  loc_004C0E85: GoTo loc_004C0E91
  loc_004C0E87: var_1C8 = 0
  loc_004C0E91: 
  loc_004C0EA5: Set var_34 = Me
  loc_004C0EAB: var_D0 = var_34
  loc_004C0EC3: var_30 = 0
  loc_004C0ED0: var_3C = var_120
  loc_004C0ED3: var_44 = 9
  loc_004C0EE9: Proc_004ADD10(var_54, 9, var_B8)
  loc_004C0EF6: var_24 = CStr(var_54)
  loc_004C0F0C: Unknown_VTable_Call[ecx+54h]
  loc_004C0F1E: If var_D4 >= 0 Then GoTo loc_004C0F43
  loc_004C0F3B: var_1CC = var_34
  loc_004C0F41: GoTo loc_004C0F4D
  loc_004C0F43: var_1CC = 0
  loc_004C0F4D: 
  loc_004C0F7C: var_4 = &H34
  loc_004C0F8C: Set var_E4 = 0
  loc_004C0F92: GoTo loc_004C1194
  loc_004C0F97: var_4 = &H37
  loc_004C0FA6: var_28 = "VerValoresVenda"
  loc_004C0FB4: var_24 = "frmSorteioRandomico"
  loc_004C0FC2: Proc_004D89D0(var_24, var_24, var_28)
  loc_004C0FC7: var_E8 = Proc_004D89D0(var_24, var_24, var_28)
  loc_004C0FE6: var_1D0 = Proc_004D89D0(var_24, var_24, var_28)
  loc_004C0FF3: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004C1019
  loc_004C0FFC: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004C1174
  loc_004C1009: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004C1185
  loc_004C1020: call Err(var_34, 00419F6Ch, 00000054h, var_34)
  loc_004C102B: Set 0 = Err(var_34, 00419F6Ch, 00000054h, var_34)
  loc_004C1037: var_6C = 80020004h
  loc_004C103E: var_74 = 10
  loc_004C1045: var_5C = 80020004h
  loc_004C104C: var_64 = 10
  loc_004C1053: var_4C = 80020004h
  loc_004C105A: var_54 = 10
  loc_004C1061: var_3C = 80020004h
  loc_004C1068: var_44 = 10
  loc_004C106F: call Err
  loc_004C109C: var_C0 = lblQtJogador.Backdrop
  loc_004C10A1: var_C8 = var_C0
  loc_004C10AE: If var_BC >= 0 Then GoTo loc_004C10D3
  loc_004C10CB: var_1D4 = Err
  loc_004C10D1: GoTo loc_004C10DD
  loc_004C10D3: var_1D4 = 0
  loc_004C10DD: 
  loc_004C1103: Me = var_C0
  loc_004C1108: var_D0 = var_BC
  loc_004C1115: If var_34 >= 0 Then GoTo loc_004C113A
  loc_004C1132: var_1D8 = var_BC
  loc_004C1138: GoTo loc_004C1144
  loc_004C113A: var_1D8 = 0
  loc_004C1144: 
  loc_004C1172: GoTo loc_004C1194
  loc_004C1174: var_4 = &H3B
  loc_004C117D: Resume
  loc_004C1183: GoTo loc_004C1194
  loc_004C1185: var_4 = &H3D
  loc_004C118E: Resume
  loc_004C1194: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_BC, 004188D4h, 00000044h, 9, var_BC, 004188D4h)
  loc_004C119F: GoTo loc_004C11E7
  loc_004C11E6: Exit Sub
  loc_004C11E7: 
End Sub

Public Sub Proc_15_24_4C1220
  Dim var_3C As Me
  Dim var_40 As Me
  loc_004C1249: var_14 = &H409688
  loc_004C1250: var_10 = 0
  loc_004C1257: var_C = 0
  loc_004C125E: var_4 = 1
  loc_004C1265: var_4 = 2
  loc_004C126E: On Error Resume Next
  loc_004C1274: var_4 = 4
  loc_004C128D: var_F4 = var_D8
  loc_004C129A: If var_D8 = 0 Then GoTo loc_004C12C6
  loc_004C12A3: If var_D8 <= 0 Then GoTo loc_004C138D
  loc_004C12B0: If var_D8 <= 0 Then GoTo loc_004C132A
  loc_004C12C1: GoTo loc_004C138D
  loc_004C12C6: var_4 = 9
  loc_004C12D2: var_88 = 4DC280h
  loc_004C12D8: var_90 = &H8003
  loc_004C12ED: Var_Ret_1 = (&H8003 = var_30)
  loc_004C12F8: If Var_Ret_1 = 0 Then GoTo loc_004C1312
  loc_004C12FA: var_4 = 11
  loc_004C130A: frmSorteioRandomico.Proc_15_29_4C4800(Me)
  loc_004C1310: GoTo loc_004C1328
  loc_004C1312: var_4 = 15
  loc_004C1322: frmSorteioRandomico.Proc_15_29_4C4800(Me)
  loc_004C1328: GoTo loc_004C138D
  loc_004C132A: var_4 = &H14
  loc_004C1337: var_88 = &H4DC280
  loc_004C133D: var_90 = &H8003
  loc_004C1352: Var_Ret_2 = (&H8003 = var_30)
  loc_004C135D: If Var_Ret_2 = 0 Then GoTo loc_004C1377
  loc_004C135F: var_4 = &H16
  loc_004C136F: frmSorteioRandomico.Proc_15_33_4CA3A0(Me)
  loc_004C1375: GoTo loc_004C138D
  loc_004C1377: var_4 = &H1A
  loc_004C1387: frmSorteioRandomico.Proc_15_33_4CA3A0(Me)
  loc_004C138D: GoTo loc_004C158F
  loc_004C1392: var_4 = &H20
  loc_004C13A1: var_38 = "CalcValores"
  loc_004C13AF: var_34 = "frmSorteioRandomico"
  loc_004C13BD: Proc_004D89D0(var_34, var_38, ecx)
  loc_004C13C2: var_DC = Proc_004D89D0(var_34, var_38, ecx)
  loc_004C13E1: var_F8 = Proc_004D89D0(var_34, var_38, ecx)
  loc_004C13EE: If Proc_004D89D0(var_34, var_38, ecx) = 0 Then GoTo loc_004C1414
  loc_004C13F7: If Proc_004D89D0(var_34, var_38, ecx) = 0 Then GoTo loc_004C156F
  loc_004C1404: If Proc_004D89D0(var_34, var_38, ecx) = 0 Then GoTo loc_004C1580
  loc_004C141B: call Err
  loc_004C1426: Set var_40 = Err
  loc_004C142C: var_D0 = var_40
  loc_004C1432: var_78 = 80020004h
  loc_004C1439: var_80 = 10
  loc_004C1440: var_68 = 80020004h
  loc_004C1447: var_70 = 10
  loc_004C144E: var_58 = 80020004h
  loc_004C1455: var_60 = 10
  loc_004C145C: var_48 = 80020004h
  loc_004C1463: var_50 = 10
  loc_004C146A: call Err
  loc_004C1475: Set var_3C = Err
  loc_004C147B: var_C8 = var_3C
  loc_004C1497: Me.%x3 = PropBag.ReadProperty(var_C4, %x2)
  loc_004C149C: var_CC = var_3C
  loc_004C14A9: If var_3C >= 0 Then GoTo loc_004C14CE
  loc_004C14C6: var_FC = var_3C
  loc_004C14CC: GoTo loc_004C14D8
  loc_004C14CE: var_FC = 0
  loc_004C14D8: 
  loc_004C14FE: Me = var_C4
  loc_004C1503: var_D4 = var_40
  loc_004C1510: If var_40 >= 0 Then GoTo loc_004C1535
  loc_004C152D: var_100 = var_40
  loc_004C1533: GoTo loc_004C153F
  loc_004C1535: var_100 = 0
  loc_004C153F: 
  loc_004C156D: GoTo loc_004C158F
  loc_004C156F: var_4 = &H24
  loc_004C1578: Resume
  loc_004C157E: GoTo loc_004C158F
  loc_004C1589: Resume
  loc_004C158F: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_40, 004188D4h, 00000044h, 10, var_40, 004188D4h)
  loc_004C159A: GoTo loc_004C15DE
  loc_004C15DD: Exit Sub
  loc_004C15DE: 
End Sub

Public Sub Proc_15_25_4C1600
  Dim var_2C As Me
  Dim var_30 As Me
  loc_004C1629: var_14 = &H4097B8
  loc_004C1630: var_10 = 0
  loc_004C1637: var_C = 0
  loc_004C163E: var_4 = 1
  loc_004C1645: var_4 = 2
  loc_004C164E: On Error Resume Next
  loc_004C1654: GoTo loc_004C1856
  loc_004C1659: var_4 = 5
  loc_004C1668: var_28 = "CalcValoresTeste"
  loc_004C1676: var_24 = "frmSorteioRandomico"
  loc_004C1684: Proc_004D89D0(var_28, edx, var_24)
  loc_004C1689: var_C8 = Proc_004D89D0(var_28, edx, var_24)
  loc_004C16A8: var_E0 = Proc_004D89D0(var_28, edx, var_24)
  loc_004C16B5: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004C16DB
  loc_004C16BE: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004C1836
  loc_004C16CB: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004C1847
  loc_004C16E2: call Err(00000001h, edi, esi, ebx)
  loc_004C16ED: Set var_30 = Err(00000001h, edi, esi, ebx)
  loc_004C16F3: var_C0 = var_30
  loc_004C16F9: var_68 = 80020004h
  loc_004C1700: var_70 = 10
  loc_004C1707: var_58 = 80020004h
  loc_004C170E: var_60 = 10
  loc_004C1715: var_48 = 80020004h
  loc_004C171C: var_50 = 10
  loc_004C1723: var_38 = 80020004h
  loc_004C172A: var_40 = 10
  loc_004C1731: call Err
  loc_004C173C: Set var_2C = Err
  loc_004C1742: var_B8 = var_2C
  loc_004C175E: var_2C.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_004C1763: var_BC = var_2C.%x3
  loc_004C1770: If var_2C.%x3 >= 0 Then GoTo loc_004C1795
  loc_004C178D: var_E4 = var_2C.%x3
  loc_004C1793: GoTo loc_004C179F
  loc_004C1795: var_E4 = 0
  loc_004C179F: 
  loc_004C17C5: Me = var_B4
  loc_004C17CA: var_C4 = var_30
  loc_004C17D7: If var_30 >= 0 Then GoTo loc_004C17FC
  loc_004C17F4: var_E8 = var_30
  loc_004C17FA: GoTo loc_004C1806
  loc_004C17FC: var_E8 = 0
  loc_004C1806: 
  loc_004C1834: GoTo loc_004C1856
  loc_004C1836: var_4 = 9
  loc_004C183F: Resume
  loc_004C1845: GoTo loc_004C1856
  loc_004C1847: var_4 = 11
  loc_004C1850: Resume
  loc_004C1856: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_004C1861: GoTo loc_004C18A5
  loc_004C18A4: Exit Sub
  loc_004C18A5: 
End Sub

Public Sub Proc_15_26_4C18C0
  Dim var_2C As Me
  Dim var_30 As Me
  loc_004C18E9: var_14 = &H409820
  loc_004C18F0: var_10 = 0
  loc_004C18F7: var_C = 0
  loc_004C18FE: var_4 = 1
  loc_004C1905: var_4 = 2
  loc_004C190E: On Error Resume Next
  loc_004C1914: GoTo loc_004C1B16
  loc_004C1919: var_4 = 5
  loc_004C1928: var_28 = "CalcValoresEspecial"
  loc_004C1936: var_24 = "frmSorteioRandomico"
  loc_004C1944: Proc_004D89D0(var_28, edx, var_24)
  loc_004C1949: var_C8 = Proc_004D89D0(var_28, edx, var_24)
  loc_004C1968: var_E0 = Proc_004D89D0(var_28, edx, var_24)
  loc_004C1975: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004C199B
  loc_004C197E: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004C1AF6
  loc_004C198B: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004C1B07
  loc_004C19A2: call Err(00000001h, edi, esi, ebx)
  loc_004C19AD: Set var_30 = Err(00000001h, edi, esi, ebx)
  loc_004C19B3: var_C0 = var_30
  loc_004C19B9: var_68 = 80020004h
  loc_004C19C0: var_70 = 10
  loc_004C19C7: var_58 = 80020004h
  loc_004C19CE: var_60 = 10
  loc_004C19D5: var_48 = 80020004h
  loc_004C19DC: var_50 = 10
  loc_004C19E3: var_38 = 80020004h
  loc_004C19EA: var_40 = 10
  loc_004C19F1: call Err
  loc_004C19FC: Set var_2C = Err
  loc_004C1A02: var_B8 = var_2C
  loc_004C1A1E: var_2C.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_004C1A23: var_BC = var_2C.%x3
  loc_004C1A30: If var_2C.%x3 >= 0 Then GoTo loc_004C1A55
  loc_004C1A4D: var_E4 = var_2C.%x3
  loc_004C1A53: GoTo loc_004C1A5F
  loc_004C1A55: var_E4 = 0
  loc_004C1A5F: 
  loc_004C1A85: Me = var_B4
  loc_004C1A8A: var_C4 = var_30
  loc_004C1A97: If var_30 >= 0 Then GoTo loc_004C1ABC
  loc_004C1AB4: var_E8 = var_30
  loc_004C1ABA: GoTo loc_004C1AC6
  loc_004C1ABC: var_E8 = 0
  loc_004C1AC6: 
  loc_004C1AF4: GoTo loc_004C1B16
  loc_004C1AF6: var_4 = 9
  loc_004C1AFF: Resume
  loc_004C1B05: GoTo loc_004C1B16
  loc_004C1B07: var_4 = 11
  loc_004C1B10: Resume
  loc_004C1B16: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_004C1B21: GoTo loc_004C1B65
  loc_004C1B64: Exit Sub
  loc_004C1B65: 
End Sub

Public Sub Proc_15_27_4C1B80
  loc_004C1BA9: var_14 = &H409888
  loc_004C1BB0: var_10 = 0
  loc_004C1BB7: var_C = 0
  loc_004C1BBE: var_4 = 1
  loc_004C1BC5: var_4 = 2
  loc_004C1BCE: On Error Resume Next
  loc_004C1BD4: var_4 = 5
  loc_004C1BE0: call __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_004C1BEB: Set var_3C = __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_004C1BF1: var_4 = 7
  loc_004C1C03: Set var_170 = var_3C
  loc_004C1C29: var_18C = &H4DC0A8
  loc_004C1C33: GoTo loc_004C1C3F
  loc_004C1C35: var_18C = &H4DC0A8
  loc_004C1C3F: 
  loc_004C1C47: var_114 = &H4DC0A8
  loc_004C1C4D: var_11C = 9
  loc_004C1C95: Unknown_VTable_Call[eax+2Ch]
  loc_004C1CA7: If var_15C >= 0 Then GoTo loc_004C1CCC
  loc_004C1CC4: var_190 = var_15C
  loc_004C1CCA: GoTo loc_004C1CD6
  loc_004C1CCC: var_190 = 0
  loc_004C1CD6: var_4 = 11
  loc_004C1CEE: Unknown_VTable_Call[edx+000000F0h]
  loc_004C1D03: If var_15C >= 0 Then GoTo loc_004C1D2B
  loc_004C1D29: GoTo loc_004C1D35
  loc_004C1D2B: var_194 = 0
  loc_004C1D35: var_4 = 13
  loc_004C1D4D: Unknown_VTable_Call[ecx+4Ch]
  loc_004C1D5F: If var_15C >= 0 Then GoTo loc_004C1D84
  loc_004C1D7C: var_198 = var_170
  loc_004C1D82: GoTo loc_004C1D8E
  loc_004C1D84: var_198 = 0
  loc_004C1D8E: var_4 = 15
  loc_004C1DA6: Unknown_VTable_Call[eax+5Ch]
  loc_004C1DB8: If var_15C >= 0 Then GoTo loc_004C1DDD
  loc_004C1DD5: var_19C = var_15C
  loc_004C1DDB: GoTo loc_004C1DE7
  loc_004C1DDD: var_19C = 0
  loc_004C1DE7: var_4 = &H11
  loc_004C1E02: Unknown_VTable_Call[edx+70h]
  loc_004C1E14: If var_15C >= 0 Then GoTo loc_004C1E39
  loc_004C1E37: GoTo loc_004C1E43
  loc_004C1E39: var_1A0 = 0
  loc_004C1E43: var_4 = &H13
  loc_004C1E60: Unknown_VTable_Call[edx+74h]
  loc_004C1E72: If var_15C >= 0 Then GoTo loc_004C1E97
  loc_004C1E95: GoTo loc_004C1EA1
  loc_004C1E97: var_1A4 = 0
  loc_004C1EA1: var_114 = "From Rodadas Where ID_Rodada ="
  loc_004C1EAB: var_11C = 8
  loc_004C1EBB: var_124 = eax+70h
  loc_004C1EC1: var_12C = 3
  loc_004C1F03: var_B8 = CStr(var_DC & eax+70h & eax+70h)
  loc_004C1F19: Unknown_VTable_Call[eax+70h]
  loc_004C1F2B: If var_160 >= 0 Then GoTo loc_004C1F50
  loc_004C1F48: var_1A8 = var_160
  loc_004C1F4E: GoTo loc_004C1F5A
  loc_004C1F50: var_1A8 = 0
  loc_004C1F5A: 
  loc_004C1F86: var_4 = &H15
  loc_004C1F8D: var_124 = 80020004h
  loc_004C1F97: var_12C = 10
  loc_004C1FA1: var_114 = 80020004h
  loc_004C1FAB: var_11C = 10
  loc_004C2028: Unknown_VTable_Call[edx+000000A0h]
  loc_004C203D: If var_15C >= 0 Then GoTo loc_004C2065
  loc_004C2063: GoTo loc_004C206F
  loc_004C2065: var_1AC = 0
  loc_004C206F: var_4 = &H17
  loc_004C2076: var_D4 = 0
  loc_004C2080: var_DC = 9
  loc_004C20C8: Unknown_VTable_Call[ecx+2Ch]
  loc_004C20DA: If var_15C >= 0 Then GoTo loc_004C20FF
  loc_004C20F7: var_1B0 = var_170
  loc_004C20FD: GoTo loc_004C2109
  loc_004C20FF: var_1B0 = 0
  loc_004C2109: 
  loc_004C2115: var_4 = &H19
  loc_004C2125: Set var_170 = 0
  loc_004C212B: var_4 = &H1C
  loc_004C2142: Unknown_VTable_Call[edx+34h]
  loc_004C2154: If var_15C >= 0 Then GoTo loc_004C2176
  loc_004C2174: GoTo loc_004C2180
  loc_004C2176: var_1B4 = 0
  loc_004C2180: 
  loc_004C2190: Unknown_VTable_Call[edx+50h]
  loc_004C21A2: If var_160 >= 0 Then GoTo loc_004C21C4
  loc_004C21C2: GoTo loc_004C21CE
  loc_004C21C4: var_1B8 = 0
  loc_004C21CE: 
  loc_004C21D9: eax = word ptr var_150 + 1
  loc_004C21E5: ecx = word ptr var_154 + 1
  loc_004C21E6: eax = word ptr var_150 + 1 Or word ptr var_154 + 1
  loc_004C21EA: If word ptr var_150 + 1 Or word ptr var_154 + 1 = 0 Then GoTo loc_004C2524
  loc_004C21F0: var_4 = &H1E
  loc_004C2207: Unknown_VTable_Call[ecx+54h]
  loc_004C2219: If var_15C >= 0 Then GoTo loc_004C223B
  loc_004C2233: var_1BC = var_3C
  loc_004C2239: GoTo loc_004C2245
  loc_004C223B: var_1BC = 0
  loc_004C2245: 
  loc_004C224B: var_160 = var_C8
  loc_004C2251: var_114 = "Vl_ArrecRodada"
  loc_004C225B: var_11C = 8
  loc_004C22AA: Unknown_VTable_Call[edx+28h]
  loc_004C22BC: If var_164 >= 0 Then GoTo loc_004C22E1
  loc_004C22DF: GoTo loc_004C22EB
  loc_004C22E1: var_1C0 = 0
  loc_004C22EB: 
  loc_004C22F1: var_168 = var_CC
  loc_004C230D: Unknown_VTable_Call[eax+34h]
  loc_004C231F: If var_16C >= 0 Then GoTo loc_004C2344
  loc_004C233C: var_1C4 = var_16C
  loc_004C2342: GoTo loc_004C234E
  loc_004C2344: var_1C4 = 0
  loc_004C234E: 
  loc_004C2355: call __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h)
  loc_004C235B: var_7C = __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h)
  loc_004C235E: var_78 = var_CC
  loc_004C2386: var_4 = &H20
  loc_004C239D: Unknown_VTable_Call[eax+54h]
  loc_004C23AF: If var_15C >= 0 Then GoTo loc_004C23D1
  loc_004C23C9: var_1C8 = var_15C
  loc_004C23CF: GoTo loc_004C23DB
  loc_004C23D1: var_1C8 = 0
  loc_004C23DB: 
  loc_004C23E1: var_160 = var_C8
  loc_004C23E7: var_114 = "Vl_Acumulado"
  loc_004C23F1: var_11C = 8
  loc_004C2440: Unknown_VTable_Call[ecx+28h]
  loc_004C2452: If var_164 >= 0 Then GoTo loc_004C2477
  loc_004C246F: var_1CC = var_160
  loc_004C2475: GoTo loc_004C2481
  loc_004C2477: var_1CC = 0
  loc_004C2481: 
  loc_004C2487: var_168 = var_CC
  loc_004C24A3: Unknown_VTable_Call[edx+34h]
  loc_004C24B5: If var_16C >= 0 Then GoTo loc_004C24DA
  loc_004C24D8: GoTo loc_004C24E4
  loc_004C24DA: var_1D0 = 0
  loc_004C24E4: 
  loc_004C24EB: call __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h)
  loc_004C24F1: var_8C = __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h)
  loc_004C24F7: var_88 = var_16C
  loc_004C2522: GoTo loc_004C2554
  loc_004C2524: var_4 = &H24
  loc_004C252D: call __vbaCyI2(00000000h)
  loc_004C2533: var_7C = __vbaCyI2(00000000h)
  loc_004C2536: var_78 = var_C8
  loc_004C2539: var_4 = &H26
  loc_004C2542: call __vbaCyI2(00000000h)
  loc_004C2548: var_8C = __vbaCyI2(00000000h)
  loc_004C254E: var_88 = var_C8
  loc_004C2554: var_4 = &H2A
  loc_004C2564: Unknown_VTable_Call[ecx+00000080h]
  loc_004C2579: If var_15C >= 0 Then GoTo loc_004C259E
  loc_004C2596: var_1D4 = var_3C
  loc_004C259C: GoTo loc_004C25A8
  loc_004C259E: var_1D4 = 0
  loc_004C25A8: var_4 = &H2C
  loc_004C25B6: call __vbaCastObj(00000000h, 00419CBCh, var_3C, 00419CCCh, 00000080h, var_3C)
  loc_004C25C1: Set var_3C = __vbaCastObj(00000000h, 00419CBCh, var_3C, 00419CCCh, 00000080h, var_3C)
  loc_004C25C7: var_4 = &H30
  loc_004C25CE: var_38 = 9999999Ah
  loc_004C25D5: var_34 = "MZê"
  loc_004C25DC: var_4 = &H32
  loc_004C25EB: call __vbaR8Cy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_CC)
  loc_004C25FE: call __vbaFpCy
  loc_004C260A: var_80 = var_3C
  loc_004C260D: var_4 = &H36
  loc_004C2614: var_74 = CCCCCCCDh
  loc_004C261B: var_70 = "MZê"
  loc_004C2622: var_4 = &H38
  loc_004C2631: call __vbaR8Cy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_CC)
  loc_004C2644: call __vbaFpCy
  loc_004C2650: var_A0 = var_CC
  loc_004C2656: var_4 = &H3C
  loc_004C265D: var_AC = "MZê"
  loc_004C2667: var_A8 = "MZê"
  loc_004C2671: var_4 = &H3E
  loc_004C2680: call __vbaR8Cy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_CC)
  loc_004C2696: call __vbaFpCy
  loc_004C26A2: var_B0 = __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h)
  loc_004C26A8: var_4 = &H42
  loc_004C26AF: var_94 = "MZê"
  loc_004C26B9: var_90 = "MZê"
  loc_004C26C3: var_4 = &H44
  loc_004C26D2: call __vbaR8Cy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_CC)
  loc_004C26E8: call __vbaFpCy
  loc_004C26F1: var_68 = __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h)
  loc_004C26F4: var_4 = &H48
  loc_004C26FB: var_64 = CCCCCCCDh
  loc_004C2702: var_60 = "MZê"
  loc_004C2709: var_4 = &H4A
  loc_004C2718: call __vbaR8Cy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_CC)
  loc_004C272B: call __vbaFpCy
  loc_004C2737: var_98 = var_CC
  loc_004C273D: var_4 = &H4E
  loc_004C2744: var_54 = 0
  loc_004C274B: var_50 = "MZê"
  loc_004C2752: var_4 = &H50
  loc_004C2767: call __vbaR8Cy(var_9C, var_CC)
  loc_004C277A: call __vbaFpCy
  loc_004C2783: var_58 = var_9C
  loc_004C2786: var_4 = &H54
  loc_004C278D: var_30 = 9999999Ah
  loc_004C2794: var_2C = "MZê"
  loc_004C279B: var_4 = &H56
  loc_004C27B0: call __vbaR8Cy(var_9C, var_CC)
  loc_004C27C3: call __vbaFpCy
  loc_004C27CC: var_48 = var_9C
  loc_004C27CF: var_4 = &H5A
  loc_004C27D6: var_28 = 9999999Ah
  loc_004C27DD: var_24 = "MZê"
  loc_004C27E4: var_4 = &H5C
  loc_004C27F9: call __vbaR8Cy(var_9C, var_CC)
  loc_004C280C: call __vbaFpCy
  loc_004C2815: var_40 = var_CC
  loc_004C2818: var_4 = &H5E
  loc_004C2835: call __vbaCyAdd(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_16C, var_44, var_CC)
  loc_004C283B: var_8C = __vbaCyAdd(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_16C, var_44, var_CC)
  loc_004C2841: var_88 = var_44
  loc_004C2847: var_4 = &H60
  loc_004C286B: call __vbaStrCy(var_4C, var_9C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, "UPDATE Rodadas SET Vl_Linha =")
  loc_004C288E: var_BC = Replace(__vbaStrCy(var_4C, var_9C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, "UPDATE Rodadas SET Vl_Linha ="), %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6)
  loc_004C28BC: ecx = %StkVar2 & var_BC & 4297688
  loc_004C28E2: var_4 = &H62
  loc_004C2903: var_BC = 5095572 & "Vl_Bingo ="
  loc_004C2922: call __vbaStrCy(var_5C, var_9C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C2945: var_C0 = Replace(__vbaStrCy(var_5C, var_9C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC), %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6)
  loc_004C2973: ecx = %StkVar2 & var_C0 & 4329832
  loc_004C29A0: var_4 = &H64
  loc_004C29C1: var_BC = 5095572 & "Vl_Acumulado ="
  loc_004C29E6: call __vbaStrCy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_16C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C29F4: var_B8 = __vbaStrCy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_16C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C2A37: ecx = %StkVar2 & Replace(var_B8, %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6) & 4297688
  loc_004C2A64: var_4 = &H66
  loc_004C2A84: var_BC = 4DC094h & "Vl_IR ="
  loc_004C2AA9: call __vbaStrCy(var_A4, var_CC, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C2ACC: var_C0 = Replace(__vbaStrCy(var_A4, var_CC, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC), %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6)
  loc_004C2AFA: ecx = %StkVar2 & var_C0 & 4297688
  loc_004C2B27: var_4 = &H68
  loc_004C2B48: var_BC = 5095572 & "Vl_Meta ="
  loc_004C2B6A: call __vbaStrCy(var_84, var_3C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C2B8D: var_C0 = Replace(__vbaStrCy(var_84, var_3C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC), %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6)
  loc_004C2BBB: ecx = %StkVar2 & var_C0 & 4297688
  loc_004C2BE8: var_4 = &H6A
  loc_004C2C09: var_BC = 5095572 & "Vl_Clube ="
  loc_004C2C28: call __vbaStrCy(var_6C, __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C2C36: var_B8 = __vbaStrCy(var_6C, __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C2C79: ecx = %StkVar2 & Replace(var_B8, %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6) & 4297688
  loc_004C2CA6: var_4 = &H6C
  loc_004C2CC6: var_BC = 4DC094h & "Vl_ReceitaBruta ="
  loc_004C2CEB: call __vbaStrCy(var_B4, __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C2CF9: var_B8 = __vbaStrCy(var_B4, __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C2D3C: ecx = %StkVar2 & Replace(var_B8, %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6) & 4298268
  loc_004C2D69: var_4 = &H6E
  loc_004C2D8A: var_B8 = 5095572 & "Where Id_Rodada ="
  loc_004C2D98: call __vbaStrI4(edx+70h, var_B8)
  loc_004C2DBA: ecx = %StkVar2 & __vbaStrI4(edx+70h, var_B8)
  loc_004C2DF9: var_1D8 = &H4DC0A8
  loc_004C2E03: GoTo loc_004C2E0F
  loc_004C2E05: var_1D8 = &H4DC0A8
  loc_004C2E0F: 
  loc_004C2E17: var_15C = &H4DC0A8
  loc_004C2E1D: var_D4 = 80020004h
  loc_004C2E27: var_DC = 10
  loc_004C2E37: call __vbaFreeVarg
  loc_004C2E63: Unknown_VTable_Call[eax+40h]
  loc_004C2E75: If var_160 >= 0 Then GoTo loc_004C2E9A
  loc_004C2E92: var_1DC = var_160
  loc_004C2E98: GoTo loc_004C2EA4
  loc_004C2E9A: var_1DC = 0
  loc_004C2EA4: 
  loc_004C2EBC: GoTo loc_004C310C
  loc_004C2EC1: var_4 = &H73
  loc_004C2ED3: var_BC = "CalcValoresPadraoOLD"
  loc_004C2EE4: var_B8 = "frmSorteioRandomico"
  loc_004C2EF8: Proc_004D89D0(var_B8, var_B8, var_BC)
  loc_004C2EFD: var_174 = Proc_004D89D0(var_B8, var_B8, var_BC)
  loc_004C2F22: var_1E0 = Proc_004D89D0(var_B8, var_B8, var_BC)
  loc_004C2F2F: If Proc_004D89D0(var_B8, var_B8, var_BC) = 0 Then GoTo loc_004C2F55
  loc_004C2F38: If Proc_004D89D0(var_B8, var_B8, var_BC) = 0 Then GoTo loc_004C30EC
  loc_004C2F45: If Proc_004D89D0(var_B8, var_B8, var_BC) = 0 Then GoTo loc_004C30FD
  loc_004C2F5C: call Err(00418F44h, 00000040h, var_15C, 004DC094h)
  loc_004C2F6A: Set var_CC = Err(00418F44h, 00000040h, var_15C, 004DC094h)
  loc_004C2F76: var_104 = 80020004h
  loc_004C2F80: var_10C = 10
  loc_004C2F8A: var_F4 = 80020004h
  loc_004C2F94: var_FC = 10
  loc_004C2F9E: var_E4 = 80020004h
  loc_004C2FA8: var_EC = 10
  loc_004C2FB2: var_D4 = 80020004h
  loc_004C2FBC: var_DC = 10
  loc_004C2FC6: call Err
  loc_004C2FF6: Unknown_VTable_Call[ecx+1Ch]
  loc_004C3008: If var_160 >= 0 Then GoTo loc_004C302D
  loc_004C3025: var_1E4 = Err
  loc_004C302B: GoTo loc_004C3037
  loc_004C302D: var_1E4 = 0
  loc_004C3037: 
  loc_004C3069: Unknown_VTable_Call[edx+44h]
  loc_004C307B: If var_CC >= 0 Then GoTo loc_004C30A0
  loc_004C309E: GoTo loc_004C30AA
  loc_004C30A0: var_1E8 = 0
  loc_004C30AA: 
  loc_004C30EA: GoTo loc_004C310C
  loc_004C30EC: var_4 = &H77
  loc_004C30F5: Resume
  loc_004C30FB: GoTo loc_004C310C
  loc_004C30FD: var_4 = &H79
  loc_004C3106: Resume
  loc_004C310C: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_CC, 004188D4h, 00000044h, var_CC, var_CC, 004188D4h)
  loc_004C3118: GoTo loc_004C3182
  loc_004C3181: Exit Sub
  loc_004C3182: 
  loc_004C3197: Exit Sub
End Sub

Public Sub Proc_15_28_4C31C0
  loc_004C31E9: var_14 = &H409BB0
  loc_004C31F0: var_10 = 0
  loc_004C31F7: var_C = 0
  loc_004C31FE: var_4 = 1
  loc_004C3205: var_4 = 2
  loc_004C320E: On Error Resume Next
  loc_004C3214: var_4 = 5
  loc_004C3220: call __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_004C322B: Set var_3C = __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_004C3231: var_4 = 7
  loc_004C3243: Set var_170 = var_3C
  loc_004C3269: var_18C = &H4DC0A8
  loc_004C3273: GoTo loc_004C327F
  loc_004C3275: var_18C = &H4DC0A8
  loc_004C327F: 
  loc_004C3287: var_114 = &H4DC0A8
  loc_004C328D: var_11C = 9
  loc_004C32D5: Unknown_VTable_Call[eax+2Ch]
  loc_004C32E7: If var_15C >= 0 Then GoTo loc_004C330C
  loc_004C3304: var_190 = var_15C
  loc_004C330A: GoTo loc_004C3316
  loc_004C330C: var_190 = 0
  loc_004C3316: var_4 = 11
  loc_004C332E: Unknown_VTable_Call[edx+000000F0h]
  loc_004C3343: If var_15C >= 0 Then GoTo loc_004C336B
  loc_004C3369: GoTo loc_004C3375
  loc_004C336B: var_194 = 0
  loc_004C3375: var_4 = 13
  loc_004C338D: Unknown_VTable_Call[ecx+4Ch]
  loc_004C339F: If var_15C >= 0 Then GoTo loc_004C33C4
  loc_004C33BC: var_198 = var_170
  loc_004C33C2: GoTo loc_004C33CE
  loc_004C33C4: var_198 = 0
  loc_004C33CE: var_4 = 15
  loc_004C33E6: Unknown_VTable_Call[eax+5Ch]
  loc_004C33F8: If var_15C >= 0 Then GoTo loc_004C341D
  loc_004C3415: var_19C = var_15C
  loc_004C341B: GoTo loc_004C3427
  loc_004C341D: var_19C = 0
  loc_004C3427: var_4 = &H11
  loc_004C3442: Unknown_VTable_Call[edx+70h]
  loc_004C3454: If var_15C >= 0 Then GoTo loc_004C3479
  loc_004C3477: GoTo loc_004C3483
  loc_004C3479: var_1A0 = 0
  loc_004C3483: var_4 = &H13
  loc_004C34A0: Unknown_VTable_Call[edx+74h]
  loc_004C34B2: If var_15C >= 0 Then GoTo loc_004C34D7
  loc_004C34D5: GoTo loc_004C34E1
  loc_004C34D7: var_1A4 = 0
  loc_004C34E1: var_114 = "From Rodadas Where ID_Rodada ="
  loc_004C34EB: var_11C = 8
  loc_004C34FB: var_124 = eax+70h
  loc_004C3501: var_12C = 3
  loc_004C3543: var_B8 = CStr(var_DC & eax+70h & eax+70h)
  loc_004C3559: Unknown_VTable_Call[eax+70h]
  loc_004C356B: If var_160 >= 0 Then GoTo loc_004C3590
  loc_004C3588: var_1A8 = var_160
  loc_004C358E: GoTo loc_004C359A
  loc_004C3590: var_1A8 = 0
  loc_004C359A: 
  loc_004C35C6: var_4 = &H15
  loc_004C35CD: var_124 = 80020004h
  loc_004C35D7: var_12C = 10
  loc_004C35E1: var_114 = 80020004h
  loc_004C35EB: var_11C = 10
  loc_004C3668: Unknown_VTable_Call[edx+000000A0h]
  loc_004C367D: If var_15C >= 0 Then GoTo loc_004C36A5
  loc_004C36A3: GoTo loc_004C36AF
  loc_004C36A5: var_1AC = 0
  loc_004C36AF: var_4 = &H17
  loc_004C36B6: var_D4 = 0
  loc_004C36C0: var_DC = 9
  loc_004C3708: Unknown_VTable_Call[ecx+2Ch]
  loc_004C371A: If var_15C >= 0 Then GoTo loc_004C373F
  loc_004C3737: var_1B0 = var_170
  loc_004C373D: GoTo loc_004C3749
  loc_004C373F: var_1B0 = 0
  loc_004C3749: 
  loc_004C3755: var_4 = &H19
  loc_004C3765: Set var_170 = 0
  loc_004C376B: var_4 = &H1C
  loc_004C3782: Unknown_VTable_Call[edx+34h]
  loc_004C3794: If var_15C >= 0 Then GoTo loc_004C37B6
  loc_004C37B4: GoTo loc_004C37C0
  loc_004C37B6: var_1B4 = 0
  loc_004C37C0: 
  loc_004C37D0: Unknown_VTable_Call[edx+50h]
  loc_004C37E2: If var_160 >= 0 Then GoTo loc_004C3804
  loc_004C3802: GoTo loc_004C380E
  loc_004C3804: var_1B8 = 0
  loc_004C380E: 
  loc_004C3819: eax = word ptr var_150 + 1
  loc_004C3825: ecx = word ptr var_154 + 1
  loc_004C3826: eax = word ptr var_150 + 1 Or word ptr var_154 + 1
  loc_004C382A: If word ptr var_150 + 1 Or word ptr var_154 + 1 = 0 Then GoTo loc_004C3B64
  loc_004C3830: var_4 = &H1E
  loc_004C3847: Unknown_VTable_Call[ecx+54h]
  loc_004C3859: If var_15C >= 0 Then GoTo loc_004C387B
  loc_004C3873: var_1BC = var_3C
  loc_004C3879: GoTo loc_004C3885
  loc_004C387B: var_1BC = 0
  loc_004C3885: 
  loc_004C388B: var_160 = var_C8
  loc_004C3891: var_114 = "Vl_ArrecRodada"
  loc_004C389B: var_11C = 8
  loc_004C38EA: Unknown_VTable_Call[edx+28h]
  loc_004C38FC: If var_164 >= 0 Then GoTo loc_004C3921
  loc_004C391F: GoTo loc_004C392B
  loc_004C3921: var_1C0 = 0
  loc_004C392B: 
  loc_004C3931: var_168 = var_CC
  loc_004C394D: Unknown_VTable_Call[eax+34h]
  loc_004C395F: If var_16C >= 0 Then GoTo loc_004C3984
  loc_004C397C: var_1C4 = var_16C
  loc_004C3982: GoTo loc_004C398E
  loc_004C3984: var_1C4 = 0
  loc_004C398E: 
  loc_004C3995: call __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h)
  loc_004C399B: var_7C = __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h)
  loc_004C399E: var_78 = var_CC
  loc_004C39C6: var_4 = &H20
  loc_004C39DD: Unknown_VTable_Call[eax+54h]
  loc_004C39EF: If var_15C >= 0 Then GoTo loc_004C3A11
  loc_004C3A09: var_1C8 = var_15C
  loc_004C3A0F: GoTo loc_004C3A1B
  loc_004C3A11: var_1C8 = 0
  loc_004C3A1B: 
  loc_004C3A21: var_160 = var_C8
  loc_004C3A27: var_114 = "Vl_Acumulado"
  loc_004C3A31: var_11C = 8
  loc_004C3A80: Unknown_VTable_Call[ecx+28h]
  loc_004C3A92: If var_164 >= 0 Then GoTo loc_004C3AB7
  loc_004C3AAF: var_1CC = var_160
  loc_004C3AB5: GoTo loc_004C3AC1
  loc_004C3AB7: var_1CC = 0
  loc_004C3AC1: 
  loc_004C3AC7: var_168 = var_CC
  loc_004C3AE3: Unknown_VTable_Call[edx+34h]
  loc_004C3AF5: If var_16C >= 0 Then GoTo loc_004C3B1A
  loc_004C3B18: GoTo loc_004C3B24
  loc_004C3B1A: var_1D0 = 0
  loc_004C3B24: 
  loc_004C3B2B: call __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h)
  loc_004C3B31: var_8C = __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h)
  loc_004C3B37: var_88 = var_16C
  loc_004C3B62: GoTo loc_004C3B94
  loc_004C3B64: var_4 = &H24
  loc_004C3B6D: call __vbaCyI2(00000000h)
  loc_004C3B73: var_7C = __vbaCyI2(00000000h)
  loc_004C3B76: var_78 = var_C8
  loc_004C3B79: var_4 = &H26
  loc_004C3B82: call __vbaCyI2(00000000h)
  loc_004C3B88: var_8C = __vbaCyI2(00000000h)
  loc_004C3B8E: var_88 = var_C8
  loc_004C3B94: var_4 = &H2A
  loc_004C3BA4: Unknown_VTable_Call[ecx+00000080h]
  loc_004C3BB9: If var_15C >= 0 Then GoTo loc_004C3BDE
  loc_004C3BD6: var_1D4 = var_3C
  loc_004C3BDC: GoTo loc_004C3BE8
  loc_004C3BDE: var_1D4 = 0
  loc_004C3BE8: var_4 = &H2C
  loc_004C3BF6: call __vbaCastObj(00000000h, 00419CBCh, var_3C, 00419CCCh, 00000080h, var_3C)
  loc_004C3C01: Set var_3C = __vbaCastObj(00000000h, 00419CBCh, var_3C, 00419CCCh, 00000080h, var_3C)
  loc_004C3C07: var_4 = &H30
  loc_004C3C0E: var_74 = "MZê"
  loc_004C3C15: var_70 = "MZê"
  loc_004C3C1C: var_4 = &H32
  loc_004C3C2B: call __vbaR8Cy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_CC)
  loc_004C3C3E: call __vbaFpCy
  loc_004C3C4A: var_A0 = var_3C
  loc_004C3C50: var_4 = &H36
  loc_004C3C57: var_AC = "MZê"
  loc_004C3C61: var_A8 = "MZê"
  loc_004C3C6B: var_4 = &H38
  loc_004C3C7A: call __vbaR8Cy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_CC)
  loc_004C3C90: call __vbaFpCy
  loc_004C3C9C: var_B0 = var_CC
  loc_004C3CA2: var_4 = &H3C
  loc_004C3CA9: var_38 = 9999999Ah
  loc_004C3CB0: var_34 = "MZê"
  loc_004C3CB7: var_4 = &H3E
  loc_004C3CCC: call __vbaR8Cy(var_B4, var_CC)
  loc_004C3CDF: call __vbaFpCy
  loc_004C3CEB: var_80 = var_B4
  loc_004C3CEE: var_4 = &H42
  loc_004C3CF5: var_94 = "MZê"
  loc_004C3CFF: var_90 = "MZê"
  loc_004C3D09: var_4 = &H44
  loc_004C3D1E: call __vbaR8Cy(var_B4, var_CC)
  loc_004C3D34: call __vbaFpCy
  loc_004C3D3D: var_68 = var_B4
  loc_004C3D40: var_4 = &H48
  loc_004C3D47: var_64 = 0
  loc_004C3D4E: var_60 = "MZê"
  loc_004C3D55: var_4 = &H4A
  loc_004C3D64: call __vbaR8Cy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_CC)
  loc_004C3D77: call __vbaFpCy
  loc_004C3D83: var_98 = var_CC
  loc_004C3D89: var_4 = &H4E
  loc_004C3D90: var_54 = "MZê"
  loc_004C3D97: var_50 = "MZê"
  loc_004C3D9E: var_4 = &H50
  loc_004C3DB3: call __vbaR8Cy(var_9C, var_CC)
  loc_004C3DC6: call __vbaFpCy
  loc_004C3DCF: var_58 = var_9C
  loc_004C3DD2: var_4 = &H54
  loc_004C3DD9: var_30 = C28F5C29h
  loc_004C3DE0: var_2C = "MZê"
  loc_004C3DE7: var_4 = &H56
  loc_004C3DFC: call __vbaR8Cy(var_9C, var_CC)
  loc_004C3E0F: call __vbaFpCy
  loc_004C3E18: var_48 = var_9C
  loc_004C3E1B: var_4 = &H5A
  loc_004C3E22: var_28 = "MZê"
  loc_004C3E29: var_24 = "MZê"
  loc_004C3E30: var_4 = &H5C
  loc_004C3E45: call __vbaR8Cy(var_9C, var_CC)
  loc_004C3E58: call __vbaFpCy
  loc_004C3E61: var_40 = var_CC
  loc_004C3E64: var_4 = &H5E
  loc_004C3E81: call __vbaCyAdd(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_16C, var_44, var_CC)
  loc_004C3E87: var_8C = __vbaCyAdd(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_16C, var_44, var_CC)
  loc_004C3E8D: var_88 = var_44
  loc_004C3E93: var_4 = &H60
  loc_004C3EB7: call __vbaStrCy(var_4C, var_9C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, "UPDATE Rodadas SET Vl_Linha =")
  loc_004C3EDA: var_BC = Replace(__vbaStrCy(var_4C, var_9C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, "UPDATE Rodadas SET Vl_Linha ="), %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6)
  loc_004C3F08: ecx = %StkVar2 & var_BC & 4297688
  loc_004C3F2E: var_4 = &H62
  loc_004C3F4F: var_BC = 5095572 & "Vl_Bingo ="
  loc_004C3F6E: call __vbaStrCy(var_5C, var_9C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C3F91: var_C0 = Replace(__vbaStrCy(var_5C, var_9C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC), %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6)
  loc_004C3FBF: ecx = %StkVar2 & var_C0 & 4329832
  loc_004C3FEC: var_4 = &H64
  loc_004C400D: var_BC = 5095572 & "Vl_Acumulado ="
  loc_004C4032: call __vbaStrCy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_16C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C4040: var_B8 = __vbaStrCy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_16C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C4083: ecx = %StkVar2 & Replace(var_B8, %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6) & 4297688
  loc_004C40B0: var_4 = &H66
  loc_004C40D0: var_BC = 4DC094h & "Vl_IR ="
  loc_004C40F5: call __vbaStrCy(var_A4, var_3C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C4118: var_C0 = Replace(__vbaStrCy(var_A4, var_3C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC), %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6)
  loc_004C4146: ecx = %StkVar2 & var_C0 & 4297688
  loc_004C4173: var_4 = &H68
  loc_004C4194: var_BC = 5095572 & "Vl_Meta ="
  loc_004C41B6: call __vbaStrCy(var_84, var_B4, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C41D9: var_C0 = Replace(__vbaStrCy(var_84, var_B4, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC), %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6)
  loc_004C4207: ecx = %StkVar2 & var_C0 & 4297688
  loc_004C4234: var_4 = &H6A
  loc_004C4255: var_BC = 5095572 & "Vl_Clube ="
  loc_004C4274: call __vbaStrCy(var_6C, var_B4, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C4297: var_C0 = Replace(__vbaStrCy(var_6C, var_B4, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC), %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6)
  loc_004C42C5: ecx = %StkVar2 & var_C0 & 4297688
  loc_004C42F2: var_4 = &H6C
  loc_004C4312: var_BC = 4DC094h & "Vl_ReceitaBruta ="
  loc_004C4331: call __vbaStrCy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_CC, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C433F: var_B8 = __vbaStrCy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_CC, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C4382: ecx = %StkVar2 & Replace(var_B8, %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6) & 4298268
  loc_004C43AF: var_4 = &H6E
  loc_004C43D0: var_B8 = 5095572 & "Where Id_Rodada ="
  loc_004C43DE: call __vbaStrI4(edx+70h, var_B8)
  loc_004C4400: ecx = %StkVar2 & __vbaStrI4(edx+70h, var_B8)
  loc_004C443F: var_1D8 = &H4DC0A8
  loc_004C4449: GoTo loc_004C4455
  loc_004C444B: var_1D8 = &H4DC0A8
  loc_004C4455: 
  loc_004C445D: var_15C = &H4DC0A8
  loc_004C4463: var_D4 = 80020004h
  loc_004C446D: var_DC = 10
  loc_004C447D: call __vbaFreeVarg
  loc_004C44A9: Unknown_VTable_Call[eax+40h]
  loc_004C44BB: If var_160 >= 0 Then GoTo loc_004C44E0
  loc_004C44D8: var_1DC = var_160
  loc_004C44DE: GoTo loc_004C44EA
  loc_004C44E0: var_1DC = 0
  loc_004C44EA: 
  loc_004C4502: GoTo loc_004C4752
  loc_004C4507: var_4 = &H73
  loc_004C4519: var_BC = "CalcValoresPadraoComIR"
  loc_004C452A: var_B8 = "frmSorteioRandomico"
  loc_004C453E: Proc_004D89D0(var_B8, var_B8, var_BC)
  loc_004C4543: var_174 = Proc_004D89D0(var_B8, var_B8, var_BC)
  loc_004C4568: var_1E0 = Proc_004D89D0(var_B8, var_B8, var_BC)
  loc_004C4575: If Proc_004D89D0(var_B8, var_B8, var_BC) = 0 Then GoTo loc_004C459B
  loc_004C457E: If Proc_004D89D0(var_B8, var_B8, var_BC) = 0 Then GoTo loc_004C4732
  loc_004C458B: If Proc_004D89D0(var_B8, var_B8, var_BC) = 0 Then GoTo loc_004C4743
  loc_004C45A2: call Err(00418F44h, 00000040h, var_15C, 004DC094h)
  loc_004C45B0: Set var_CC = Err(00418F44h, 00000040h, var_15C, 004DC094h)
  loc_004C45BC: var_104 = 80020004h
  loc_004C45C6: var_10C = 10
  loc_004C45D0: var_F4 = 80020004h
  loc_004C45DA: var_FC = 10
  loc_004C45E4: var_E4 = 80020004h
  loc_004C45EE: var_EC = 10
  loc_004C45F8: var_D4 = 80020004h
  loc_004C4602: var_DC = 10
  loc_004C460C: call Err
  loc_004C463C: Unknown_VTable_Call[ecx+1Ch]
  loc_004C464E: If var_160 >= 0 Then GoTo loc_004C4673
  loc_004C466B: var_1E4 = Err
  loc_004C4671: GoTo loc_004C467D
  loc_004C4673: var_1E4 = 0
  loc_004C467D: 
  loc_004C46AF: Unknown_VTable_Call[edx+44h]
  loc_004C46C1: If var_CC >= 0 Then GoTo loc_004C46E6
  loc_004C46E4: GoTo loc_004C46F0
  loc_004C46E6: var_1E8 = 0
  loc_004C46F0: 
  loc_004C4730: GoTo loc_004C4752
  loc_004C4732: var_4 = &H77
  loc_004C473B: Resume
  loc_004C4741: GoTo loc_004C4752
  loc_004C4743: var_4 = &H79
  loc_004C474C: Resume
  loc_004C4752: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_CC, 004188D4h, 00000044h, var_CC, var_CC, 004188D4h)
  loc_004C475E: GoTo loc_004C47C8
  loc_004C47C7: Exit Sub
  loc_004C47C8: 
  loc_004C47DD: Exit Sub
End Sub

Public Sub Proc_15_29_4C4800
  loc_004C4829: var_14 = &H409ED8
  loc_004C4830: var_10 = 0
  loc_004C4837: var_C = 0
  loc_004C483E: var_4 = 1
  loc_004C4845: var_4 = 2
  loc_004C484E: On Error Resume Next
  loc_004C4854: var_4 = 5
  loc_004C4860: call __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_004C486B: Set var_3C = __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_004C4871: var_4 = 7
  loc_004C4883: Set var_170 = var_3C
  loc_004C48A9: var_18C = &H4DC0A8
  loc_004C48B3: GoTo loc_004C48BF
  loc_004C48B5: var_18C = &H4DC0A8
  loc_004C48BF: 
  loc_004C48C7: var_114 = &H4DC0A8
  loc_004C48CD: var_11C = 9
  loc_004C4915: Unknown_VTable_Call[eax+2Ch]
  loc_004C4927: If var_15C >= 0 Then GoTo loc_004C494C
  loc_004C4944: var_190 = var_15C
  loc_004C494A: GoTo loc_004C4956
  loc_004C494C: var_190 = 0
  loc_004C4956: var_4 = 11
  loc_004C496E: Unknown_VTable_Call[edx+000000F0h]
  loc_004C4983: If var_15C >= 0 Then GoTo loc_004C49AB
  loc_004C49A9: GoTo loc_004C49B5
  loc_004C49AB: var_194 = 0
  loc_004C49B5: var_4 = 13
  loc_004C49CD: Unknown_VTable_Call[ecx+4Ch]
  loc_004C49DF: If var_15C >= 0 Then GoTo loc_004C4A04
  loc_004C49FC: var_198 = var_170
  loc_004C4A02: GoTo loc_004C4A0E
  loc_004C4A04: var_198 = 0
  loc_004C4A0E: var_4 = 15
  loc_004C4A26: Unknown_VTable_Call[eax+5Ch]
  loc_004C4A38: If var_15C >= 0 Then GoTo loc_004C4A5D
  loc_004C4A55: var_19C = var_15C
  loc_004C4A5B: GoTo loc_004C4A67
  loc_004C4A5D: var_19C = 0
  loc_004C4A67: var_4 = &H11
  loc_004C4A82: Unknown_VTable_Call[edx+70h]
  loc_004C4A94: If var_15C >= 0 Then GoTo loc_004C4AB9
  loc_004C4AB7: GoTo loc_004C4AC3
  loc_004C4AB9: var_1A0 = 0
  loc_004C4AC3: var_4 = &H13
  loc_004C4AE0: Unknown_VTable_Call[edx+74h]
  loc_004C4AF2: If var_15C >= 0 Then GoTo loc_004C4B17
  loc_004C4B15: GoTo loc_004C4B21
  loc_004C4B17: var_1A4 = 0
  loc_004C4B21: var_114 = "From Rodadas Where ID_Rodada ="
  loc_004C4B2B: var_11C = 8
  loc_004C4B3B: var_124 = eax+70h
  loc_004C4B41: var_12C = 3
  loc_004C4B83: var_B8 = CStr(var_DC & eax+70h & eax+70h)
  loc_004C4B99: Unknown_VTable_Call[eax+70h]
  loc_004C4BAB: If var_160 >= 0 Then GoTo loc_004C4BD0
  loc_004C4BC8: var_1A8 = var_160
  loc_004C4BCE: GoTo loc_004C4BDA
  loc_004C4BD0: var_1A8 = 0
  loc_004C4BDA: 
  loc_004C4C06: var_4 = &H15
  loc_004C4C0D: var_124 = 80020004h
  loc_004C4C17: var_12C = 10
  loc_004C4C21: var_114 = 80020004h
  loc_004C4C2B: var_11C = 10
  loc_004C4CA8: Unknown_VTable_Call[edx+000000A0h]
  loc_004C4CBD: If var_15C >= 0 Then GoTo loc_004C4CE5
  loc_004C4CE3: GoTo loc_004C4CEF
  loc_004C4CE5: var_1AC = 0
  loc_004C4CEF: var_4 = &H17
  loc_004C4CF6: var_D4 = 0
  loc_004C4D00: var_DC = 9
  loc_004C4D48: Unknown_VTable_Call[ecx+2Ch]
  loc_004C4D5A: If var_15C >= 0 Then GoTo loc_004C4D7F
  loc_004C4D77: var_1B0 = var_170
  loc_004C4D7D: GoTo loc_004C4D89
  loc_004C4D7F: var_1B0 = 0
  loc_004C4D89: 
  loc_004C4D95: var_4 = &H19
  loc_004C4DA5: Set var_170 = 0
  loc_004C4DAB: var_4 = &H1C
  loc_004C4DC2: Unknown_VTable_Call[edx+34h]
  loc_004C4DD4: If var_15C >= 0 Then GoTo loc_004C4DF6
  loc_004C4DF4: GoTo loc_004C4E00
  loc_004C4DF6: var_1B4 = 0
  loc_004C4E00: 
  loc_004C4E10: Unknown_VTable_Call[edx+50h]
  loc_004C4E22: If var_160 >= 0 Then GoTo loc_004C4E44
  loc_004C4E42: GoTo loc_004C4E4E
  loc_004C4E44: var_1B8 = 0
  loc_004C4E4E: 
  loc_004C4E59: eax = word ptr var_150 + 1
  loc_004C4E65: ecx = word ptr var_154 + 1
  loc_004C4E66: eax = word ptr var_150 + 1 Or word ptr var_154 + 1
  loc_004C4E6A: If word ptr var_150 + 1 Or word ptr var_154 + 1 = 0 Then GoTo loc_004C51A4
  loc_004C4E70: var_4 = &H1E
  loc_004C4E87: Unknown_VTable_Call[ecx+54h]
  loc_004C4E99: If var_15C >= 0 Then GoTo loc_004C4EBB
  loc_004C4EB3: var_1BC = var_3C
  loc_004C4EB9: GoTo loc_004C4EC5
  loc_004C4EBB: var_1BC = 0
  loc_004C4EC5: 
  loc_004C4ECB: var_160 = var_C8
  loc_004C4ED1: var_114 = "Vl_ArrecRodada"
  loc_004C4EDB: var_11C = 8
  loc_004C4F2A: Unknown_VTable_Call[edx+28h]
  loc_004C4F3C: If var_164 >= 0 Then GoTo loc_004C4F61
  loc_004C4F5F: GoTo loc_004C4F6B
  loc_004C4F61: var_1C0 = 0
  loc_004C4F6B: 
  loc_004C4F71: var_168 = var_CC
  loc_004C4F8D: Unknown_VTable_Call[eax+34h]
  loc_004C4F9F: If var_16C >= 0 Then GoTo loc_004C4FC4
  loc_004C4FBC: var_1C4 = var_16C
  loc_004C4FC2: GoTo loc_004C4FCE
  loc_004C4FC4: var_1C4 = 0
  loc_004C4FCE: 
  loc_004C4FD5: call __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h)
  loc_004C4FDB: var_7C = __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h)
  loc_004C4FDE: var_78 = var_CC
  loc_004C5006: var_4 = &H20
  loc_004C501D: Unknown_VTable_Call[eax+54h]
  loc_004C502F: If var_15C >= 0 Then GoTo loc_004C5051
  loc_004C5049: var_1C8 = var_15C
  loc_004C504F: GoTo loc_004C505B
  loc_004C5051: var_1C8 = 0
  loc_004C505B: 
  loc_004C5061: var_160 = var_C8
  loc_004C5067: var_114 = "Vl_Acumulado"
  loc_004C5071: var_11C = 8
  loc_004C50C0: Unknown_VTable_Call[ecx+28h]
  loc_004C50D2: If var_164 >= 0 Then GoTo loc_004C50F7
  loc_004C50EF: var_1CC = var_160
  loc_004C50F5: GoTo loc_004C5101
  loc_004C50F7: var_1CC = 0
  loc_004C5101: 
  loc_004C5107: var_168 = var_CC
  loc_004C5123: Unknown_VTable_Call[edx+34h]
  loc_004C5135: If var_16C >= 0 Then GoTo loc_004C515A
  loc_004C5158: GoTo loc_004C5164
  loc_004C515A: var_1D0 = 0
  loc_004C5164: 
  loc_004C516B: call __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h)
  loc_004C5171: var_8C = __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h)
  loc_004C5177: var_88 = var_16C
  loc_004C51A2: GoTo loc_004C51D4
  loc_004C51A4: var_4 = &H24
  loc_004C51AD: call __vbaCyI2(00000000h)
  loc_004C51B3: var_7C = __vbaCyI2(00000000h)
  loc_004C51B6: var_78 = var_C8
  loc_004C51B9: var_4 = &H26
  loc_004C51C2: call __vbaCyI2(00000000h)
  loc_004C51C8: var_8C = __vbaCyI2(00000000h)
  loc_004C51CE: var_88 = var_C8
  loc_004C51D4: var_4 = &H2A
  loc_004C51E4: Unknown_VTable_Call[ecx+00000080h]
  loc_004C51F9: If var_15C >= 0 Then GoTo loc_004C521E
  loc_004C5216: var_1D4 = var_3C
  loc_004C521C: GoTo loc_004C5228
  loc_004C521E: var_1D4 = 0
  loc_004C5228: var_4 = &H2C
  loc_004C5236: call __vbaCastObj(00000000h, 00419CBCh, var_3C, 00419CCCh, 00000080h, var_3C)
  loc_004C5241: Set var_3C = __vbaCastObj(00000000h, 00419CBCh, var_3C, 00419CCCh, 00000080h, var_3C)
  loc_004C5247: var_4 = &H30
  loc_004C524E: var_74 = 0
  loc_004C5255: var_70 = 0
  loc_004C525C: var_4 = &H32
  loc_004C526B: call __vbaR8Cy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_CC)
  loc_004C527E: call __vbaFpCy
  loc_004C528A: var_A0 = var_3C
  loc_004C5290: var_4 = &H36
  loc_004C5297: var_AC = "MZê"
  loc_004C52A1: var_A8 = "MZê"
  loc_004C52AB: var_4 = &H38
  loc_004C52BA: call __vbaR8Cy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_CC)
  loc_004C52D0: call __vbaFpCy
  loc_004C52DC: var_B0 = var_CC
  loc_004C52E2: var_4 = &H3C
  loc_004C52E9: var_38 = 9999999Ah
  loc_004C52F0: var_34 = "MZê"
  loc_004C52F7: var_4 = &H3E
  loc_004C530C: call __vbaR8Cy(var_B4, var_CC)
  loc_004C531F: call __vbaFpCy
  loc_004C532B: var_80 = var_B4
  loc_004C532E: var_4 = &H42
  loc_004C5335: var_94 = "MZê"
  loc_004C533F: var_90 = "MZê"
  loc_004C5349: var_4 = &H44
  loc_004C535E: call __vbaR8Cy(var_B4, var_CC)
  loc_004C5374: call __vbaFpCy
  loc_004C537D: var_68 = var_B4
  loc_004C5380: var_4 = &H48
  loc_004C5387: var_64 = CCCCCCCDh
  loc_004C538E: var_60 = "MZê"
  loc_004C5395: var_4 = &H4A
  loc_004C53A4: call __vbaR8Cy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_CC)
  loc_004C53B7: call __vbaFpCy
  loc_004C53C3: var_98 = var_CC
  loc_004C53C9: var_4 = &H4E
  loc_004C53D0: var_54 = "MZê"
  loc_004C53D7: var_50 = "MZê"
  loc_004C53DE: var_4 = &H50
  loc_004C53F3: call __vbaR8Cy(var_9C, var_CC)
  loc_004C5406: call __vbaFpCy
  loc_004C540F: var_58 = var_9C
  loc_004C5412: var_4 = &H54
  loc_004C5419: var_30 = 9999999Ah
  loc_004C5420: var_2C = "MZê"
  loc_004C5427: var_4 = &H56
  loc_004C543C: call __vbaR8Cy(var_9C, var_CC)
  loc_004C544F: call __vbaFpCy
  loc_004C5458: var_48 = var_9C
  loc_004C545B: var_4 = &H5A
  loc_004C5462: var_28 = "MZê"
  loc_004C5469: var_24 = "MZê"
  loc_004C5470: var_4 = &H5C
  loc_004C5485: call __vbaR8Cy(var_9C, var_CC)
  loc_004C5498: call __vbaFpCy
  loc_004C54A1: var_40 = var_CC
  loc_004C54A4: var_4 = &H5E
  loc_004C54C1: call __vbaCyAdd(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_16C, var_44, var_CC)
  loc_004C54C7: var_8C = __vbaCyAdd(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_16C, var_44, var_CC)
  loc_004C54CD: var_88 = var_44
  loc_004C54D3: var_4 = &H60
  loc_004C54F7: call __vbaStrCy(var_4C, var_9C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, "UPDATE Rodadas SET Vl_Linha =")
  loc_004C551A: var_BC = Replace(__vbaStrCy(var_4C, var_9C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, "UPDATE Rodadas SET Vl_Linha ="), %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6)
  loc_004C5548: ecx = %StkVar2 & var_BC & 4297688
  loc_004C556E: var_4 = &H62
  loc_004C558F: var_BC = 5095572 & "Vl_Bingo ="
  loc_004C55AE: call __vbaStrCy(var_5C, var_9C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C55D1: var_C0 = Replace(__vbaStrCy(var_5C, var_9C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC), %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6)
  loc_004C55FF: ecx = %StkVar2 & var_C0 & 4329832
  loc_004C562C: var_4 = &H64
  loc_004C564D: var_BC = 5095572 & "Vl_Acumulado ="
  loc_004C5672: call __vbaStrCy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_16C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C5680: var_B8 = __vbaStrCy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_16C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C56C3: ecx = %StkVar2 & Replace(var_B8, %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6) & 4297688
  loc_004C56F0: var_4 = &H66
  loc_004C5710: var_BC = 4DC094h & "Vl_IR ="
  loc_004C5735: call __vbaStrCy(var_A4, var_3C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C5758: var_C0 = Replace(__vbaStrCy(var_A4, var_3C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC), %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6)
  loc_004C5786: ecx = %StkVar2 & var_C0 & 4297688
  loc_004C57B3: var_4 = &H68
  loc_004C57D4: var_BC = 5095572 & "Vl_Meta ="
  loc_004C57F6: call __vbaStrCy(var_84, var_B4, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C5819: var_C0 = Replace(__vbaStrCy(var_84, var_B4, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC), %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6)
  loc_004C5847: ecx = %StkVar2 & var_C0 & 4297688
  loc_004C5874: var_4 = &H6A
  loc_004C5895: var_BC = 5095572 & "Vl_Clube ="
  loc_004C58B4: call __vbaStrCy(var_6C, var_B4, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C58D7: var_C0 = Replace(__vbaStrCy(var_6C, var_B4, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC), %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6)
  loc_004C5905: ecx = %StkVar2 & var_C0 & 4297688
  loc_004C5932: var_4 = &H6C
  loc_004C5952: var_BC = 4DC094h & "Vl_ReceitaBruta ="
  loc_004C5971: call __vbaStrCy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_CC, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C597F: var_B8 = __vbaStrCy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_CC, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C59C2: ecx = %StkVar2 & Replace(var_B8, %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6) & 4298268
  loc_004C59EF: var_4 = &H6E
  loc_004C5A10: var_B8 = 5095572 & "Where Id_Rodada ="
  loc_004C5A1E: call __vbaStrI4(edx+70h, var_B8)
  loc_004C5A40: ecx = %StkVar2 & __vbaStrI4(edx+70h, var_B8)
  loc_004C5A7F: var_1D8 = &H4DC0A8
  loc_004C5A89: GoTo loc_004C5A95
  loc_004C5A8B: var_1D8 = &H4DC0A8
  loc_004C5A95: 
  loc_004C5A9D: var_15C = &H4DC0A8
  loc_004C5AA3: var_D4 = 80020004h
  loc_004C5AAD: var_DC = 10
  loc_004C5ABD: call __vbaFreeVarg
  loc_004C5AE9: Unknown_VTable_Call[eax+40h]
  loc_004C5AFB: If var_160 >= 0 Then GoTo loc_004C5B20
  loc_004C5B18: var_1DC = var_160
  loc_004C5B1E: GoTo loc_004C5B2A
  loc_004C5B20: var_1DC = 0
  loc_004C5B2A: 
  loc_004C5B42: GoTo loc_004C5D92
  loc_004C5B47: var_4 = &H73
  loc_004C5B59: var_BC = "CalcValoresPadraoSemIR"
  loc_004C5B6A: var_B8 = "frmSorteioRandomico"
  loc_004C5B7E: Proc_004D89D0(var_B8, var_B8, var_BC)
  loc_004C5B83: var_174 = Proc_004D89D0(var_B8, var_B8, var_BC)
  loc_004C5BA8: var_1E0 = Proc_004D89D0(var_B8, var_B8, var_BC)
  loc_004C5BB5: If Proc_004D89D0(var_B8, var_B8, var_BC) = 0 Then GoTo loc_004C5BDB
  loc_004C5BBE: If Proc_004D89D0(var_B8, var_B8, var_BC) = 0 Then GoTo loc_004C5D72
  loc_004C5BCB: If Proc_004D89D0(var_B8, var_B8, var_BC) = 0 Then GoTo loc_004C5D83
  loc_004C5BE2: call Err(00418F44h, 00000040h, var_15C, 004DC094h)
  loc_004C5BF0: Set var_CC = Err(00418F44h, 00000040h, var_15C, 004DC094h)
  loc_004C5BFC: var_104 = 80020004h
  loc_004C5C06: var_10C = 10
  loc_004C5C10: var_F4 = 80020004h
  loc_004C5C1A: var_FC = 10
  loc_004C5C24: var_E4 = 80020004h
  loc_004C5C2E: var_EC = 10
  loc_004C5C38: var_D4 = 80020004h
  loc_004C5C42: var_DC = 10
  loc_004C5C4C: call Err
  loc_004C5C7C: Unknown_VTable_Call[ecx+1Ch]
  loc_004C5C8E: If var_160 >= 0 Then GoTo loc_004C5CB3
  loc_004C5CAB: var_1E4 = Err
  loc_004C5CB1: GoTo loc_004C5CBD
  loc_004C5CB3: var_1E4 = 0
  loc_004C5CBD: 
  loc_004C5CEF: Unknown_VTable_Call[edx+44h]
  loc_004C5D01: If var_CC >= 0 Then GoTo loc_004C5D26
  loc_004C5D24: GoTo loc_004C5D30
  loc_004C5D26: var_1E8 = 0
  loc_004C5D30: 
  loc_004C5D70: GoTo loc_004C5D92
  loc_004C5D72: var_4 = &H77
  loc_004C5D7B: Resume
  loc_004C5D81: GoTo loc_004C5D92
  loc_004C5D83: var_4 = &H79
  loc_004C5D8C: Resume
  loc_004C5D92: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_CC, 004188D4h, 00000044h, var_CC, var_CC, 004188D4h)
  loc_004C5D9E: GoTo loc_004C5E08
  loc_004C5E07: Exit Sub
  loc_004C5E08: 
  loc_004C5E1D: Exit Sub
End Sub

Public Sub Proc_15_30_4C5E40
  loc_004C5E69: var_14 = &H40A200
  loc_004C5E70: var_10 = 0
  loc_004C5E77: var_C = 0
  loc_004C5E7E: var_4 = 1
  loc_004C5E85: var_4 = 2
  loc_004C5E8E: On Error Resume Next
  loc_004C5E94: var_4 = 5
  loc_004C5EA0: call __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_004C5EAB: Set var_3C = __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_004C5EB1: var_4 = 7
  loc_004C5EC3: Set var_170 = var_3C
  loc_004C5EE9: var_18C = &H4DC0A8
  loc_004C5EF3: GoTo loc_004C5EFF
  loc_004C5EF5: var_18C = &H4DC0A8
  loc_004C5EFF: 
  loc_004C5F07: var_114 = &H4DC0A8
  loc_004C5F0D: var_11C = 9
  loc_004C5F55: Unknown_VTable_Call[eax+2Ch]
  loc_004C5F67: If var_15C >= 0 Then GoTo loc_004C5F8C
  loc_004C5F84: var_190 = var_15C
  loc_004C5F8A: GoTo loc_004C5F96
  loc_004C5F8C: var_190 = 0
  loc_004C5F96: var_4 = 11
  loc_004C5FAE: Unknown_VTable_Call[edx+000000F0h]
  loc_004C5FC3: If var_15C >= 0 Then GoTo loc_004C5FEB
  loc_004C5FE9: GoTo loc_004C5FF5
  loc_004C5FEB: var_194 = 0
  loc_004C5FF5: var_4 = 13
  loc_004C600D: Unknown_VTable_Call[ecx+4Ch]
  loc_004C601F: If var_15C >= 0 Then GoTo loc_004C6044
  loc_004C603C: var_198 = var_170
  loc_004C6042: GoTo loc_004C604E
  loc_004C6044: var_198 = 0
  loc_004C604E: var_4 = 15
  loc_004C6066: Unknown_VTable_Call[eax+5Ch]
  loc_004C6078: If var_15C >= 0 Then GoTo loc_004C609D
  loc_004C6095: var_19C = var_15C
  loc_004C609B: GoTo loc_004C60A7
  loc_004C609D: var_19C = 0
  loc_004C60A7: var_4 = &H11
  loc_004C60C2: Unknown_VTable_Call[edx+70h]
  loc_004C60D4: If var_15C >= 0 Then GoTo loc_004C60F9
  loc_004C60F7: GoTo loc_004C6103
  loc_004C60F9: var_1A0 = 0
  loc_004C6103: var_4 = &H13
  loc_004C6120: Unknown_VTable_Call[edx+74h]
  loc_004C6132: If var_15C >= 0 Then GoTo loc_004C6157
  loc_004C6155: GoTo loc_004C6161
  loc_004C6157: var_1A4 = 0
  loc_004C6161: var_114 = "From Rodadas Where ID_Rodada ="
  loc_004C616B: var_11C = 8
  loc_004C617B: var_124 = eax+70h
  loc_004C6181: var_12C = 3
  loc_004C61C3: var_B8 = CStr(var_DC & eax+70h & eax+70h)
  loc_004C61D9: Unknown_VTable_Call[eax+70h]
  loc_004C61EB: If var_160 >= 0 Then GoTo loc_004C6210
  loc_004C6208: var_1A8 = var_160
  loc_004C620E: GoTo loc_004C621A
  loc_004C6210: var_1A8 = 0
  loc_004C621A: 
  loc_004C6246: var_4 = &H15
  loc_004C624D: var_124 = 80020004h
  loc_004C6257: var_12C = 10
  loc_004C6261: var_114 = 80020004h
  loc_004C626B: var_11C = 10
  loc_004C62E8: Unknown_VTable_Call[edx+000000A0h]
  loc_004C62FD: If var_15C >= 0 Then GoTo loc_004C6325
  loc_004C6323: GoTo loc_004C632F
  loc_004C6325: var_1AC = 0
  loc_004C632F: var_4 = &H17
  loc_004C6336: var_D4 = 0
  loc_004C6340: var_DC = 9
  loc_004C6388: Unknown_VTable_Call[ecx+2Ch]
  loc_004C639A: If var_15C >= 0 Then GoTo loc_004C63BF
  loc_004C63B7: var_1B0 = var_170
  loc_004C63BD: GoTo loc_004C63C9
  loc_004C63BF: var_1B0 = 0
  loc_004C63C9: 
  loc_004C63D5: var_4 = &H19
  loc_004C63E5: Set var_170 = 0
  loc_004C63EB: var_4 = &H1C
  loc_004C6402: Unknown_VTable_Call[edx+34h]
  loc_004C6414: If var_15C >= 0 Then GoTo loc_004C6436
  loc_004C6434: GoTo loc_004C6440
  loc_004C6436: var_1B4 = 0
  loc_004C6440: 
  loc_004C6450: Unknown_VTable_Call[edx+50h]
  loc_004C6462: If var_160 >= 0 Then GoTo loc_004C6484
  loc_004C6482: GoTo loc_004C648E
  loc_004C6484: var_1B8 = 0
  loc_004C648E: 
  loc_004C6499: eax = word ptr var_150 + 1
  loc_004C64A5: ecx = word ptr var_154 + 1
  loc_004C64A6: eax = word ptr var_150 + 1 Or word ptr var_154 + 1
  loc_004C64AA: If word ptr var_150 + 1 Or word ptr var_154 + 1 = 0 Then GoTo loc_004C67E4
  loc_004C64B0: var_4 = &H1E
  loc_004C64C7: Unknown_VTable_Call[ecx+54h]
  loc_004C64D9: If var_15C >= 0 Then GoTo loc_004C64FB
  loc_004C64F3: var_1BC = var_3C
  loc_004C64F9: GoTo loc_004C6505
  loc_004C64FB: var_1BC = 0
  loc_004C6505: 
  loc_004C650B: var_160 = var_C8
  loc_004C6511: var_114 = "Vl_ArrecRodada"
  loc_004C651B: var_11C = 8
  loc_004C656A: Unknown_VTable_Call[edx+28h]
  loc_004C657C: If var_164 >= 0 Then GoTo loc_004C65A1
  loc_004C659F: GoTo loc_004C65AB
  loc_004C65A1: var_1C0 = 0
  loc_004C65AB: 
  loc_004C65B1: var_168 = var_CC
  loc_004C65CD: Unknown_VTable_Call[eax+34h]
  loc_004C65DF: If var_16C >= 0 Then GoTo loc_004C6604
  loc_004C65FC: var_1C4 = var_16C
  loc_004C6602: GoTo loc_004C660E
  loc_004C6604: var_1C4 = 0
  loc_004C660E: 
  loc_004C6615: call __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h)
  loc_004C661B: var_7C = __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h)
  loc_004C661E: var_78 = var_CC
  loc_004C6646: var_4 = &H20
  loc_004C665D: Unknown_VTable_Call[eax+54h]
  loc_004C666F: If var_15C >= 0 Then GoTo loc_004C6691
  loc_004C6689: var_1C8 = var_15C
  loc_004C668F: GoTo loc_004C669B
  loc_004C6691: var_1C8 = 0
  loc_004C669B: 
  loc_004C66A1: var_160 = var_C8
  loc_004C66A7: var_114 = "Vl_Acumulado"
  loc_004C66B1: var_11C = 8
  loc_004C6700: Unknown_VTable_Call[ecx+28h]
  loc_004C6712: If var_164 >= 0 Then GoTo loc_004C6737
  loc_004C672F: var_1CC = var_160
  loc_004C6735: GoTo loc_004C6741
  loc_004C6737: var_1CC = 0
  loc_004C6741: 
  loc_004C6747: var_168 = var_CC
  loc_004C6763: Unknown_VTable_Call[edx+34h]
  loc_004C6775: If var_16C >= 0 Then GoTo loc_004C679A
  loc_004C6798: GoTo loc_004C67A4
  loc_004C679A: var_1D0 = 0
  loc_004C67A4: 
  loc_004C67AB: call __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h)
  loc_004C67B1: var_8C = __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h)
  loc_004C67B7: var_88 = var_16C
  loc_004C67E2: GoTo loc_004C6814
  loc_004C67E4: var_4 = &H24
  loc_004C67ED: call __vbaCyI2(00000000h)
  loc_004C67F3: var_7C = __vbaCyI2(00000000h)
  loc_004C67F6: var_78 = var_C8
  loc_004C67F9: var_4 = &H26
  loc_004C6802: call __vbaCyI2(00000000h)
  loc_004C6808: var_8C = __vbaCyI2(00000000h)
  loc_004C680E: var_88 = var_C8
  loc_004C6814: var_4 = &H2A
  loc_004C6824: Unknown_VTable_Call[ecx+00000080h]
  loc_004C6839: If var_15C >= 0 Then GoTo loc_004C685E
  loc_004C6856: var_1D4 = var_3C
  loc_004C685C: GoTo loc_004C6868
  loc_004C685E: var_1D4 = 0
  loc_004C6868: var_4 = &H2C
  loc_004C6876: call __vbaCastObj(00000000h, 00419CBCh, var_3C, 00419CCCh, 00000080h, var_3C)
  loc_004C6881: Set var_3C = __vbaCastObj(00000000h, 00419CBCh, var_3C, 00419CCCh, 00000080h, var_3C)
  loc_004C6887: var_4 = &H30
  loc_004C688E: var_38 = 0
  loc_004C6895: var_34 = 0
  loc_004C689C: var_4 = &H32
  loc_004C68AB: call __vbaR8Cy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_CC)
  loc_004C68BE: call __vbaFpCy
  loc_004C68CA: var_80 = var_3C
  loc_004C68CD: var_4 = &H36
  loc_004C68D4: var_74 = 0
  loc_004C68DB: var_70 = 0
  loc_004C68E2: var_4 = &H38
  loc_004C68F1: call __vbaR8Cy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_CC)
  loc_004C6904: call __vbaFpCy
  loc_004C6910: var_A0 = var_CC
  loc_004C6916: var_4 = &H3C
  loc_004C691D: var_AC = "MZê"
  loc_004C6927: var_A8 = "MZê"
  loc_004C6931: var_4 = &H3E
  loc_004C6940: call __vbaR8Cy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_CC)
  loc_004C6956: call __vbaFpCy
  loc_004C6962: var_B0 = __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h)
  loc_004C6968: var_4 = &H42
  loc_004C696F: var_94 = 0
  loc_004C6979: var_90 = 0
  loc_004C6983: var_4 = &H44
  loc_004C6992: call __vbaR8Cy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_CC)
  loc_004C69A8: call __vbaFpCy
  loc_004C69B1: var_68 = __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h)
  loc_004C69B4: var_4 = &H48
  loc_004C69BB: var_64 = CCCCCCCDh
  loc_004C69C2: var_60 = "MZê"
  loc_004C69C9: var_4 = &H4A
  loc_004C69D8: call __vbaR8Cy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_CC)
  loc_004C69EB: call __vbaFpCy
  loc_004C69F7: var_98 = var_CC
  loc_004C69FD: var_4 = &H4E
  loc_004C6A04: var_54 = 0
  loc_004C6A0B: var_50 = "MZê"
  loc_004C6A12: var_4 = &H50
  loc_004C6A27: call __vbaR8Cy(var_9C, var_CC)
  loc_004C6A3A: call __vbaFpCy
  loc_004C6A43: var_58 = var_9C
  loc_004C6A46: var_4 = &H54
  loc_004C6A4D: var_30 = 9999999Ah
  loc_004C6A54: var_2C = "MZê"
  loc_004C6A5B: var_4 = &H56
  loc_004C6A70: call __vbaR8Cy(var_9C, var_CC)
  loc_004C6A83: call __vbaFpCy
  loc_004C6A8C: var_48 = var_9C
  loc_004C6A8F: var_4 = &H5A
  loc_004C6A96: var_28 = 9999999Ah
  loc_004C6A9D: var_24 = "MZê"
  loc_004C6AA4: var_4 = &H5C
  loc_004C6AB9: call __vbaR8Cy(var_9C, var_CC)
  loc_004C6ACC: call __vbaFpCy
  loc_004C6AD5: var_40 = var_CC
  loc_004C6AD8: var_4 = &H5E
  loc_004C6AF5: call __vbaCyAdd(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_16C, var_44, var_CC)
  loc_004C6AFB: var_8C = __vbaCyAdd(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_16C, var_44, var_CC)
  loc_004C6B01: var_88 = var_44
  loc_004C6B07: var_4 = &H60
  loc_004C6B2B: call __vbaStrCy(var_4C, var_9C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, "UPDATE Rodadas SET Vl_Linha =")
  loc_004C6B4E: var_BC = Replace(__vbaStrCy(var_4C, var_9C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, "UPDATE Rodadas SET Vl_Linha ="), %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6)
  loc_004C6B7C: ecx = %StkVar2 & var_BC & 4297688
  loc_004C6BA2: var_4 = &H62
  loc_004C6BC3: var_BC = 5095572 & "Vl_Bingo ="
  loc_004C6BE2: call __vbaStrCy(var_5C, var_9C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C6C05: var_C0 = Replace(__vbaStrCy(var_5C, var_9C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC), %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6)
  loc_004C6C33: ecx = %StkVar2 & var_C0 & 4329832
  loc_004C6C60: var_4 = &H64
  loc_004C6C81: var_BC = 5095572 & "Vl_Acumulado ="
  loc_004C6CA6: call __vbaStrCy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_16C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C6CB4: var_B8 = __vbaStrCy(__vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), var_16C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C6CF7: ecx = %StkVar2 & Replace(var_B8, %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6) & 4297688
  loc_004C6D24: var_4 = &H66
  loc_004C6D44: var_BC = 4DC094h & "Vl_IR ="
  loc_004C6D69: call __vbaStrCy(var_A4, var_CC, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C6D8C: var_C0 = Replace(__vbaStrCy(var_A4, var_CC, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC), %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6)
  loc_004C6DBA: ecx = %StkVar2 & var_C0 & 4297688
  loc_004C6DE7: var_4 = &H68
  loc_004C6E08: var_BC = 5095572 & "Vl_Meta ="
  loc_004C6E2A: call __vbaStrCy(var_84, var_3C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C6E4D: var_C0 = Replace(__vbaStrCy(var_84, var_3C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC), %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6)
  loc_004C6E7B: ecx = %StkVar2 & var_C0 & 4297688
  loc_004C6EA8: var_4 = &H6A
  loc_004C6EC9: var_BC = 5095572 & "Vl_Clube ="
  loc_004C6EE8: call __vbaStrCy(var_6C, __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C6EF6: var_B8 = __vbaStrCy(var_6C, __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C6F39: ecx = %StkVar2 & Replace(var_B8, %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6) & 4297688
  loc_004C6F66: var_4 = &H6C
  loc_004C6F86: var_BC = 4DC094h & "Vl_ReceitaBruta ="
  loc_004C6FAB: call __vbaStrCy(var_B4, __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C6FB9: var_B8 = __vbaStrCy(var_B4, __vbaCyVar(9, var_CC, 00419CDCh, 00000034h, var_CC, 9, var_160, 00419D9Ch, 00000028h), 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_BC)
  loc_004C6FFC: ecx = %StkVar2 & Replace(var_B8, %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6) & 4298268
  loc_004C7029: var_4 = &H6E
  loc_004C704A: var_B8 = 5095572 & "Where Id_Rodada ="
  loc_004C7058: call __vbaStrI4(edx+70h, var_B8)
  loc_004C707A: ecx = %StkVar2 & __vbaStrI4(edx+70h, var_B8)
  loc_004C70B9: var_1D8 = &H4DC0A8
  loc_004C70C3: GoTo loc_004C70CF
  loc_004C70C5: var_1D8 = &H4DC0A8
  loc_004C70CF: 
  loc_004C70D7: var_15C = &H4DC0A8
  loc_004C70DD: var_D4 = 80020004h
  loc_004C70E7: var_DC = 10
  loc_004C70F7: call __vbaFreeVarg
  loc_004C7123: Unknown_VTable_Call[eax+40h]
  loc_004C7135: If var_160 >= 0 Then GoTo loc_004C715A
  loc_004C7152: var_1DC = var_160
  loc_004C7158: GoTo loc_004C7164
  loc_004C715A: var_1DC = 0
  loc_004C7164: 
  loc_004C717C: GoTo loc_004C73CC
  loc_004C7181: var_4 = &H73
  loc_004C7193: var_BC = "CalcValoresPadraoSemIR_ate_26122001"
  loc_004C71A4: var_B8 = "frmSorteioRandomico"
  loc_004C71B8: Proc_004D89D0(var_B8, var_B8, var_BC)
  loc_004C71BD: var_174 = Proc_004D89D0(var_B8, var_B8, var_BC)
  loc_004C71E2: var_1E0 = Proc_004D89D0(var_B8, var_B8, var_BC)
  loc_004C71EF: If Proc_004D89D0(var_B8, var_B8, var_BC) = 0 Then GoTo loc_004C7215
  loc_004C71F8: If Proc_004D89D0(var_B8, var_B8, var_BC) = 0 Then GoTo loc_004C73AC
  loc_004C7205: If Proc_004D89D0(var_B8, var_B8, var_BC) = 0 Then GoTo loc_004C73BD
  loc_004C721C: call Err(00418F44h, 00000040h, var_15C, 004DC094h)
  loc_004C722A: Set var_CC = Err(00418F44h, 00000040h, var_15C, 004DC094h)
  loc_004C7236: var_104 = 80020004h
  loc_004C7240: var_10C = 10
  loc_004C724A: var_F4 = 80020004h
  loc_004C7254: var_FC = 10
  loc_004C725E: var_E4 = 80020004h
  loc_004C7268: var_EC = 10
  loc_004C7272: var_D4 = 80020004h
  loc_004C727C: var_DC = 10
  loc_004C7286: call Err
  loc_004C72B6: Unknown_VTable_Call[ecx+1Ch]
  loc_004C72C8: If var_160 >= 0 Then GoTo loc_004C72ED
  loc_004C72E5: var_1E4 = Err
  loc_004C72EB: GoTo loc_004C72F7
  loc_004C72ED: var_1E4 = 0
  loc_004C72F7: 
  loc_004C7329: Unknown_VTable_Call[edx+44h]
  loc_004C733B: If var_CC >= 0 Then GoTo loc_004C7360
  loc_004C735E: GoTo loc_004C736A
  loc_004C7360: var_1E8 = 0
  loc_004C736A: 
  loc_004C73AA: GoTo loc_004C73CC
  loc_004C73AC: var_4 = &H77
  loc_004C73B5: Resume
  loc_004C73BB: GoTo loc_004C73CC
  loc_004C73BD: var_4 = &H79
  loc_004C73C6: Resume
  loc_004C73CC: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_CC, 004188D4h, 00000044h, var_CC, var_CC, 004188D4h)
  loc_004C73D8: GoTo loc_004C7442
  loc_004C7441: Exit Sub
  loc_004C7442: 
  loc_004C7457: Exit Sub
End Sub

Public Sub Proc_15_31_4C7480
  loc_004C74A9: var_14 = &H40A528
  loc_004C74B0: var_10 = 0
  loc_004C74B7: var_C = 0
  loc_004C74BE: var_4 = 1
  loc_004C74C5: var_4 = 2
  loc_004C74CE: On Error Resume Next
  loc_004C74D4: var_4 = 5
  loc_004C74E0: call __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_004C74EB: Set var_34 = __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_004C74F1: var_4 = 7
  loc_004C7503: Set var_160 = var_34
  loc_004C7529: var_17C = &H4DC0A8
  loc_004C7533: GoTo loc_004C753F
  loc_004C7535: var_17C = &H4DC0A8
  loc_004C753F: 
  loc_004C7547: var_104 = &H4DC0A8
  loc_004C754D: var_10C = 9
  loc_004C7595: Unknown_VTable_Call[eax+2Ch]
  loc_004C75A7: If var_14C >= 0 Then GoTo loc_004C75CC
  loc_004C75C4: var_180 = var_14C
  loc_004C75CA: GoTo loc_004C75D6
  loc_004C75CC: var_180 = 0
  loc_004C75D6: var_4 = 11
  loc_004C75EE: Unknown_VTable_Call[edx+000000F0h]
  loc_004C7603: If var_14C >= 0 Then GoTo loc_004C762B
  loc_004C7629: GoTo loc_004C7635
  loc_004C762B: var_184 = 0
  loc_004C7635: var_4 = 13
  loc_004C764D: Unknown_VTable_Call[ecx+4Ch]
  loc_004C765F: If var_14C >= 0 Then GoTo loc_004C7684
  loc_004C767C: var_188 = var_160
  loc_004C7682: GoTo loc_004C768E
  loc_004C7684: var_188 = 0
  loc_004C768E: var_4 = 15
  loc_004C76A6: Unknown_VTable_Call[eax+5Ch]
  loc_004C76B8: If var_14C >= 0 Then GoTo loc_004C76DD
  loc_004C76D5: var_18C = var_14C
  loc_004C76DB: GoTo loc_004C76E7
  loc_004C76DD: var_18C = 0
  loc_004C76E7: var_4 = &H11
  loc_004C7702: Unknown_VTable_Call[edx+70h]
  loc_004C7714: If var_14C >= 0 Then GoTo loc_004C7739
  loc_004C7737: GoTo loc_004C7743
  loc_004C7739: var_190 = 0
  loc_004C7743: var_4 = &H13
  loc_004C7760: Unknown_VTable_Call[edx+74h]
  loc_004C7772: If var_14C >= 0 Then GoTo loc_004C7797
  loc_004C7795: GoTo loc_004C77A1
  loc_004C7797: var_194 = 0
  loc_004C77A1: var_104 = "(Select Qt_Cartelas * Vl_Cartela From Rodadas Where ID_Rodada ="
  loc_004C77AB: var_10C = 8
  loc_004C77BB: var_114 = eax+70h
  loc_004C77C1: var_11C = 3
  loc_004C77CB: var_124 = ") as Vl_ArrecRodada"
  loc_004C77D5: var_12C = 8
  loc_004C782C: var_A8 = CStr(var_CC & ") as Vl_ArrecRodada" & ") as Vl_ArrecRodada" & ") as Vl_ArrecRodada")
  loc_004C7842: Unknown_VTable_Call[edx+70h]
  loc_004C7854: If var_150 >= 0 Then GoTo loc_004C7879
  loc_004C7877: GoTo loc_004C7883
  loc_004C7879: var_198 = 0
  loc_004C7883: 
  loc_004C78B6: var_4 = &H15
  loc_004C78D3: Unknown_VTable_Call[eax+74h]
  loc_004C78E5: If var_14C >= 0 Then GoTo loc_004C790A
  loc_004C7902: var_19C = var_14C
  loc_004C7908: GoTo loc_004C7914
  loc_004C790A: var_19C = 0
  loc_004C7914: var_104 = "From Rodada_Config"
  loc_004C791E: var_10C = 8
  loc_004C794B: var_A8 = CStr(var_CC & "From Rodada_Config")
  loc_004C7961: Unknown_VTable_Call[eax+70h]
  loc_004C7973: If var_150 >= 0 Then GoTo loc_004C7998
  loc_004C7990: var_1A0 = var_150
  loc_004C7996: GoTo loc_004C79A2
  loc_004C7998: var_1A0 = 0
  loc_004C79A2: 
  loc_004C79C7: var_4 = &H17
  loc_004C79CE: var_114 = 80020004h
  loc_004C79D8: var_11C = 10
  loc_004C79E2: var_104 = 80020004h
  loc_004C79EC: var_10C = 10
  loc_004C7A69: Unknown_VTable_Call[ecx+000000A0h]
  loc_004C7A7E: If var_14C >= 0 Then GoTo loc_004C7AA6
  loc_004C7A9E: var_1A4 = var_160
  loc_004C7AA4: GoTo loc_004C7AB0
  loc_004C7AA6: var_1A4 = 0
  loc_004C7AB0: var_4 = &H19
  loc_004C7AB7: var_C4 = 0
  loc_004C7AC1: var_CC = 9
  loc_004C7B09: Unknown_VTable_Call[eax+2Ch]
  loc_004C7B1B: If var_14C >= 0 Then GoTo loc_004C7B40
  loc_004C7B38: var_1A8 = var_14C
  loc_004C7B3E: GoTo loc_004C7B4A
  loc_004C7B40: var_1A8 = 0
  loc_004C7B4A: 
  loc_004C7B56: var_4 = &H1B
  loc_004C7B66: Set var_160 = 0
  loc_004C7B6C: var_4 = &H1F
  loc_004C7B83: Unknown_VTable_Call[ecx+34h]
  loc_004C7B95: If var_14C >= 0 Then GoTo loc_004C7BB7
  loc_004C7BAF: var_1AC = var_34
  loc_004C7BB5: GoTo loc_004C7BC1
  loc_004C7BB7: var_1AC = 0
  loc_004C7BC1: 
  loc_004C7BD1: Unknown_VTable_Call[ecx+50h]
  loc_004C7BE3: If var_150 >= 0 Then GoTo loc_004C7C05
  loc_004C7BFD: var_1B0 = var_34
  loc_004C7C03: GoTo loc_004C7C0F
  loc_004C7C05: var_1B0 = 0
  loc_004C7C0F: 
  loc_004C7C1A: edx = word ptr var_140 + 1
  loc_004C7C26: eax = word ptr var_144 + 1
  loc_004C7C27: edx = word ptr var_140 + 1 Or word ptr var_144 + 1
  loc_004C7C2B: If word ptr var_140 + 1 Or word ptr var_144 + 1 = 0 Then GoTo loc_004C8297
  loc_004C7C31: var_4 = &H21
  loc_004C7C48: Unknown_VTable_Call[eax+54h]
  loc_004C7C5A: If var_14C >= 0 Then GoTo loc_004C7C7C
  loc_004C7C74: var_1B4 = var_14C
  loc_004C7C7A: GoTo loc_004C7C86
  loc_004C7C7C: var_1B4 = 0
  loc_004C7C86: 
  loc_004C7C8C: var_150 = var_B8
  loc_004C7C92: var_104 = "Vl_ArrecRodada"
  loc_004C7C9C: var_10C = 8
  loc_004C7CEB: Unknown_VTable_Call[ecx+28h]
  loc_004C7CFD: If var_154 >= 0 Then GoTo loc_004C7D22
  loc_004C7D1A: var_1B8 = var_150
  loc_004C7D20: GoTo loc_004C7D2C
  loc_004C7D22: var_1B8 = 0
  loc_004C7D2C: 
  loc_004C7D32: var_158 = var_BC
  loc_004C7D4E: Unknown_VTable_Call[edx+34h]
  loc_004C7D60: If var_15C >= 0 Then GoTo loc_004C7D85
  loc_004C7D83: GoTo loc_004C7D8F
  loc_004C7D85: var_1BC = 0
  loc_004C7D8F: 
  loc_004C7D96: call __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C7D9C: var_6C = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C7D9F: var_68 = var_15C
  loc_004C7DC7: var_4 = &H23
  loc_004C7DDE: Unknown_VTable_Call[edx+54h]
  loc_004C7DF0: If var_14C >= 0 Then GoTo loc_004C7E12
  loc_004C7E10: GoTo loc_004C7E1C
  loc_004C7E12: var_1C0 = 0
  loc_004C7E1C: 
  loc_004C7E22: var_150 = var_B8
  loc_004C7E28: var_104 = "Vl_Acumulado"
  loc_004C7E32: var_10C = 8
  loc_004C7E81: Unknown_VTable_Call[eax+28h]
  loc_004C7E93: If var_154 >= 0 Then GoTo loc_004C7EB8
  loc_004C7EB0: var_1C4 = var_154
  loc_004C7EB6: GoTo loc_004C7EC2
  loc_004C7EB8: var_1C4 = 0
  loc_004C7EC2: 
  loc_004C7EC8: var_158 = var_BC
  loc_004C7EE4: Unknown_VTable_Call[ecx+34h]
  loc_004C7EF6: If var_15C >= 0 Then GoTo loc_004C7F1B
  loc_004C7F13: var_1C8 = var_BC
  loc_004C7F19: GoTo loc_004C7F25
  loc_004C7F1B: var_1C8 = 0
  loc_004C7F25: 
  loc_004C7F2C: call __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C7F32: var_74 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C7F5D: var_4 = &H25
  loc_004C7F74: Unknown_VTable_Call[ecx+54h]
  loc_004C7F86: If var_14C >= 0 Then GoTo loc_004C7FA8
  loc_004C7FA0: var_1CC = var_34
  loc_004C7FA6: GoTo loc_004C7FB2
  loc_004C7FA8: var_1CC = 0
  loc_004C7FB2: 
  loc_004C7FB8: var_150 = var_B8
  loc_004C7FBE: var_104 = "Vl_Linha"
  loc_004C7FC8: var_10C = 8
  loc_004C8017: Unknown_VTable_Call[edx+28h]
  loc_004C8029: If var_154 >= 0 Then GoTo loc_004C804E
  loc_004C804C: GoTo loc_004C8058
  loc_004C804E: var_1D0 = 0
  loc_004C8058: 
  loc_004C805E: var_158 = var_BC
  loc_004C807A: Unknown_VTable_Call[eax+34h]
  loc_004C808C: If var_15C >= 0 Then GoTo loc_004C80B1
  loc_004C80A9: var_1D4 = var_15C
  loc_004C80AF: GoTo loc_004C80BB
  loc_004C80B1: var_1D4 = 0
  loc_004C80BB: 
  loc_004C80C2: call __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C80C8: var_8C = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C80CE: var_88 = var_BC
  loc_004C80F9: var_4 = &H27
  loc_004C8110: Unknown_VTable_Call[eax+54h]
  loc_004C8122: If var_14C >= 0 Then GoTo loc_004C8144
  loc_004C813C: var_1D8 = var_14C
  loc_004C8142: GoTo loc_004C814E
  loc_004C8144: var_1D8 = 0
  loc_004C814E: 
  loc_004C8154: var_150 = var_B8
  loc_004C815A: var_104 = "Vl_Bingo"
  loc_004C8164: var_10C = 8
  loc_004C81B3: Unknown_VTable_Call[ecx+28h]
  loc_004C81C5: If var_154 >= 0 Then GoTo loc_004C81EA
  loc_004C81E2: var_1DC = var_150
  loc_004C81E8: GoTo loc_004C81F4
  loc_004C81EA: var_1DC = 0
  loc_004C81F4: 
  loc_004C81FA: var_158 = var_BC
  loc_004C8216: Unknown_VTable_Call[edx+34h]
  loc_004C8228: If var_15C >= 0 Then GoTo loc_004C824D
  loc_004C824B: GoTo loc_004C8257
  loc_004C824D: var_1E0 = 0
  loc_004C8257: 
  loc_004C825E: call __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C8264: var_A4 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C826A: var_A0 = var_15C
  loc_004C8295: GoTo loc_004C82F7
  loc_004C8297: var_4 = &H2B
  loc_004C82A0: call __vbaCyI2(00000000h)
  loc_004C82A6: var_6C = __vbaCyI2(00000000h)
  loc_004C82A9: var_68 = var_B8
  loc_004C82AC: var_4 = &H2D
  loc_004C82B5: call __vbaCyI2(00000000h)
  loc_004C82BB: var_74 = __vbaCyI2(00000000h)
  loc_004C82BE: var_70 = var_B8
  loc_004C82C1: var_4 = &H2F
  loc_004C82CA: call __vbaCyI2(00000000h)
  loc_004C82D0: var_8C = __vbaCyI2(00000000h)
  loc_004C82D6: var_88 = var_B8
  loc_004C82DC: var_4 = &H31
  loc_004C82E5: call __vbaCyI2(00000000h)
  loc_004C82EB: var_A4 = __vbaCyI2(00000000h)
  loc_004C82F1: var_A0 = var_B8
  loc_004C82F7: var_4 = &H35
  loc_004C8307: Unknown_VTable_Call[ecx+00000080h]
  loc_004C831C: If var_14C >= 0 Then GoTo loc_004C8341
  loc_004C8339: var_1E4 = var_34
  loc_004C833F: GoTo loc_004C834B
  loc_004C8341: var_1E4 = 0
  loc_004C834B: var_4 = &H37
  loc_004C8359: call __vbaCastObj(00000000h, 00419CBCh, var_34, 00419CCCh, 00000080h, var_34)
  loc_004C836A: var_4 = &H3B
  loc_004C8371: var_94 = "MZê"
  loc_004C837B: var_90 = "MZê"
  loc_004C8385: var_4 = &H3D
  loc_004C8394: call __vbaR8Cy(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_15C)
  loc_004C83AA: call __vbaFpCy
  loc_004C83B6: var_98 = __vbaCastObj(00000000h, 00419CBCh, var_34, 00419CCCh, 00000080h, var_34)
  loc_004C83BC: var_4 = &H41
  loc_004C83C3: var_7C = "MZê"
  loc_004C83CA: var_78 = "MZê"
  loc_004C83D1: var_4 = &H43
  loc_004C83E0: call __vbaR8Cy(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_15C)
  loc_004C83F3: call __vbaFpCy
  loc_004C83FC: var_60 = var_15C
  loc_004C83FF: var_4 = &H47
  loc_004C8406: var_5C = CCCCCCCDh
  loc_004C840D: var_58 = "MZê"
  loc_004C8414: var_4 = &H49
  loc_004C8423: call __vbaR8Cy(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_15C)
  loc_004C8436: call __vbaFpCy
  loc_004C8442: var_80 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C8445: var_4 = &H4D
  loc_004C844C: var_4C = 0
  loc_004C8453: var_48 = "MZê"
  loc_004C845A: var_4 = &H4F
  loc_004C846C: call __vbaR8Cy(var_84, __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h))
  loc_004C847F: call __vbaFpCy
  loc_004C8488: var_50 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C848B: var_4 = &H51
  loc_004C849B: If __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h) > 0 Then GoTo loc_004C84C3
  loc_004C849D: If Not Asm.l_flag Then GoTo loc_004C84AA
  loc_004C84A8: If var_54 >= 0 Then GoTo loc_004C84C3
  loc_004C84AA: var_4 = &H52
  loc_004C84B7: var_54 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C84C0: var_50 = var_15C
  loc_004C84C3: var_4 = &H57
  loc_004C84CA: var_30 = 9999999Ah
  loc_004C84D1: var_2C = "MZê"
  loc_004C84D8: var_4 = &H59
  loc_004C84EA: call __vbaR8Cy(var_84, __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h))
  loc_004C84FD: call __vbaFpCy
  loc_004C8506: var_40 = var_15C
  loc_004C8519: If var_15C > 0 Then GoTo loc_004C8541
  loc_004C851B: If Not Asm.l_flag Then GoTo loc_004C8528
  loc_004C8526: If var_44 >= 0 Then GoTo loc_004C8541
  loc_004C8528: var_4 = &H5C
  loc_004C8535: var_44 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C853E: var_40 = var_BC
  loc_004C8541: var_4 = &H61
  loc_004C8548: var_28 = 9999999Ah
  loc_004C854F: var_24 = "MZê"
  loc_004C8556: var_4 = &H63
  loc_004C8568: call __vbaR8Cy(var_84, __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h))
  loc_004C857B: call __vbaFpCy
  loc_004C8584: var_38 = var_BC
  loc_004C8587: var_4 = &H65
  loc_004C859E: call __vbaCyAdd(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_70, var_3C, var_BC)
  loc_004C85A4: var_74 = __vbaCyAdd(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_70, var_3C, var_BC)
  loc_004C85A7: var_70 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C85AA: var_4 = &H67
  loc_004C85CE: call __vbaStrCy(var_44, var_15C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, "UPDATE Rodadas SET Vl_Linha =")
  loc_004C85F1: var_AC = Replace(__vbaStrCy(var_44, var_15C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, "UPDATE Rodadas SET Vl_Linha ="), %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6)
  loc_004C861F: ecx = %StkVar2 & var_AC & 4297688
  loc_004C8645: var_4 = &H69
  loc_004C8666: var_AC = 5095572 & "Vl_Bingo ="
  loc_004C8685: call __vbaStrCy(var_54, __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_AC)
  loc_004C8693: var_A8 = __vbaStrCy(var_54, __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_AC)
  loc_004C86D6: ecx = %StkVar2 & Replace(var_A8, %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6) & 4329832
  loc_004C8703: var_4 = &H6B
  loc_004C8723: var_AC = 4DC094h & "Vl_Acumulado ="
  loc_004C8742: call __vbaStrCy(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_70, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_AC)
  loc_004C8750: var_A8 = __vbaStrCy(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_70, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_AC)
  loc_004C8793: ecx = %StkVar2 & Replace(var_A8, %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6) & 4298268
  loc_004C87C0: var_4 = &H6D
  loc_004C87E1: var_A8 = 5095572 & "Where Id_Rodada ="
  loc_004C87EF: call __vbaStrI4(edx+70h, var_A8)
  loc_004C8811: ecx = %StkVar2 & __vbaStrI4(edx+70h, var_A8)
  loc_004C8850: var_1E8 = &H4DC0A8
  loc_004C885A: GoTo loc_004C8866
  loc_004C885C: var_1E8 = &H4DC0A8
  loc_004C8866: 
  loc_004C886E: var_14C = &H4DC0A8
  loc_004C8874: var_C4 = 80020004h
  loc_004C887E: var_CC = 10
  loc_004C888E: call __vbaFreeVarg
  loc_004C88BA: Unknown_VTable_Call[eax+40h]
  loc_004C88CC: If var_150 >= 0 Then GoTo loc_004C88F1
  loc_004C88E9: var_1EC = var_150
  loc_004C88EF: GoTo loc_004C88FB
  loc_004C88F1: var_1EC = 0
  loc_004C88FB: 
  loc_004C8913: GoTo loc_004C8B63
  loc_004C8918: var_4 = &H72
  loc_004C892A: var_AC = "CalcValoresPremioGarantido"
  loc_004C893B: var_A8 = "frmSorteioRandomico"
  loc_004C894F: Proc_004D89D0(var_A8, var_A8, var_AC)
  loc_004C8954: var_164 = Proc_004D89D0(var_A8, var_A8, var_AC)
  loc_004C8979: var_1F0 = Proc_004D89D0(var_A8, var_A8, var_AC)
  loc_004C8986: If Proc_004D89D0(var_A8, var_A8, var_AC) = 0 Then GoTo loc_004C89AC
  loc_004C898F: If Proc_004D89D0(var_A8, var_A8, var_AC) = 0 Then GoTo loc_004C8B43
  loc_004C899C: If Proc_004D89D0(var_A8, var_A8, var_AC) = 0 Then GoTo loc_004C8B54
  loc_004C89B3: call Err(00418F44h, 00000040h, var_14C, 004DC094h)
  loc_004C89C1: Set var_BC = Err(00418F44h, 00000040h, var_14C, 004DC094h)
  loc_004C89CD: var_F4 = 80020004h
  loc_004C89D7: var_FC = 10
  loc_004C89E1: var_E4 = 80020004h
  loc_004C89EB: var_EC = 10
  loc_004C89F5: var_D4 = 80020004h
  loc_004C89FF: var_DC = 10
  loc_004C8A09: var_C4 = 80020004h
  loc_004C8A13: var_CC = 10
  loc_004C8A1D: call Err
  loc_004C8A4D: Unknown_VTable_Call[ecx+1Ch]
  loc_004C8A5F: If var_150 >= 0 Then GoTo loc_004C8A84
  loc_004C8A7C: var_1F4 = Err
  loc_004C8A82: GoTo loc_004C8A8E
  loc_004C8A84: var_1F4 = 0
  loc_004C8A8E: 
  loc_004C8AC0: Unknown_VTable_Call[edx+44h]
  loc_004C8AD2: If var_BC >= 0 Then GoTo loc_004C8AF7
  loc_004C8AF5: GoTo loc_004C8B01
  loc_004C8AF7: var_1F8 = 0
  loc_004C8B01: 
  loc_004C8B41: GoTo loc_004C8B63
  loc_004C8B43: var_4 = &H76
  loc_004C8B4C: Resume
  loc_004C8B52: GoTo loc_004C8B63
  loc_004C8B54: var_4 = &H78
  loc_004C8B5D: Resume
  loc_004C8B63: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_BC, 004188D4h, 00000044h, var_BC, var_BC, 004188D4h)
  loc_004C8B6F: GoTo loc_004C8BD9
  loc_004C8BD8: Exit Sub
  loc_004C8BD9: 
  loc_004C8BEE: Exit Sub
End Sub

Public Sub Proc_15_32_4C8C10
  loc_004C8C39: var_14 = &H40A840
  loc_004C8C40: var_10 = 0
  loc_004C8C47: var_C = 0
  loc_004C8C4E: var_4 = 1
  loc_004C8C55: var_4 = 2
  loc_004C8C5E: On Error Resume Next
  loc_004C8C64: var_4 = 5
  loc_004C8C70: call __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_004C8C7B: Set var_34 = __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_004C8C81: var_4 = 7
  loc_004C8C93: Set var_160 = var_34
  loc_004C8CB9: var_17C = &H4DC0A8
  loc_004C8CC3: GoTo loc_004C8CCF
  loc_004C8CC5: var_17C = &H4DC0A8
  loc_004C8CCF: 
  loc_004C8CD7: var_104 = &H4DC0A8
  loc_004C8CDD: var_10C = 9
  loc_004C8D25: Unknown_VTable_Call[eax+2Ch]
  loc_004C8D37: If var_14C >= 0 Then GoTo loc_004C8D5C
  loc_004C8D54: var_180 = var_14C
  loc_004C8D5A: GoTo loc_004C8D66
  loc_004C8D5C: var_180 = 0
  loc_004C8D66: var_4 = 11
  loc_004C8D7E: Unknown_VTable_Call[edx+000000F0h]
  loc_004C8D93: If var_14C >= 0 Then GoTo loc_004C8DBB
  loc_004C8DB9: GoTo loc_004C8DC5
  loc_004C8DBB: var_184 = 0
  loc_004C8DC5: var_4 = 13
  loc_004C8DDD: Unknown_VTable_Call[ecx+4Ch]
  loc_004C8DEF: If var_14C >= 0 Then GoTo loc_004C8E14
  loc_004C8E0C: var_188 = var_160
  loc_004C8E12: GoTo loc_004C8E1E
  loc_004C8E14: var_188 = 0
  loc_004C8E1E: var_4 = 15
  loc_004C8E36: Unknown_VTable_Call[eax+5Ch]
  loc_004C8E48: If var_14C >= 0 Then GoTo loc_004C8E6D
  loc_004C8E65: var_18C = var_14C
  loc_004C8E6B: GoTo loc_004C8E77
  loc_004C8E6D: var_18C = 0
  loc_004C8E77: var_4 = &H11
  loc_004C8E92: Unknown_VTable_Call[edx+70h]
  loc_004C8EA4: If var_14C >= 0 Then GoTo loc_004C8EC9
  loc_004C8EC7: GoTo loc_004C8ED3
  loc_004C8EC9: var_190 = 0
  loc_004C8ED3: var_4 = &H13
  loc_004C8EF0: Unknown_VTable_Call[edx+74h]
  loc_004C8F02: If var_14C >= 0 Then GoTo loc_004C8F27
  loc_004C8F25: GoTo loc_004C8F31
  loc_004C8F27: var_194 = 0
  loc_004C8F31: var_104 = "(Select Qt_Cartelas * Vl_Cartela From Rodadas Where ID_Rodada ="
  loc_004C8F3B: var_10C = 8
  loc_004C8F4B: var_114 = eax+70h
  loc_004C8F51: var_11C = 3
  loc_004C8F5B: var_124 = ") as Vl_ArrecRodada"
  loc_004C8F65: var_12C = 8
  loc_004C8FBC: var_A8 = CStr(var_CC & ") as Vl_ArrecRodada" & ") as Vl_ArrecRodada" & ") as Vl_ArrecRodada")
  loc_004C8FD2: Unknown_VTable_Call[edx+70h]
  loc_004C8FE4: If var_150 >= 0 Then GoTo loc_004C9009
  loc_004C9007: GoTo loc_004C9013
  loc_004C9009: var_198 = 0
  loc_004C9013: 
  loc_004C9046: var_4 = &H15
  loc_004C9063: Unknown_VTable_Call[eax+74h]
  loc_004C9075: If var_14C >= 0 Then GoTo loc_004C909A
  loc_004C9092: var_19C = var_14C
  loc_004C9098: GoTo loc_004C90A4
  loc_004C909A: var_19C = 0
  loc_004C90A4: var_104 = "From Rodada_Config"
  loc_004C90AE: var_10C = 8
  loc_004C90DB: var_A8 = CStr(var_CC & "From Rodada_Config")
  loc_004C90F1: Unknown_VTable_Call[eax+70h]
  loc_004C9103: If var_150 >= 0 Then GoTo loc_004C9128
  loc_004C9120: var_1A0 = var_150
  loc_004C9126: GoTo loc_004C9132
  loc_004C9128: var_1A0 = 0
  loc_004C9132: 
  loc_004C9157: var_4 = &H17
  loc_004C915E: var_114 = 80020004h
  loc_004C9168: var_11C = 10
  loc_004C9172: var_104 = 80020004h
  loc_004C917C: var_10C = 10
  loc_004C91F9: Unknown_VTable_Call[ecx+000000A0h]
  loc_004C920E: If var_14C >= 0 Then GoTo loc_004C9236
  loc_004C922E: var_1A4 = var_160
  loc_004C9234: GoTo loc_004C9240
  loc_004C9236: var_1A4 = 0
  loc_004C9240: var_4 = &H19
  loc_004C9247: var_C4 = 0
  loc_004C9251: var_CC = 9
  loc_004C9299: Unknown_VTable_Call[eax+2Ch]
  loc_004C92AB: If var_14C >= 0 Then GoTo loc_004C92D0
  loc_004C92C8: var_1A8 = var_14C
  loc_004C92CE: GoTo loc_004C92DA
  loc_004C92D0: var_1A8 = 0
  loc_004C92DA: 
  loc_004C92E6: var_4 = &H1B
  loc_004C92F6: Set var_160 = 0
  loc_004C92FC: var_4 = &H1F
  loc_004C9313: Unknown_VTable_Call[ecx+34h]
  loc_004C9325: If var_14C >= 0 Then GoTo loc_004C9347
  loc_004C933F: var_1AC = var_34
  loc_004C9345: GoTo loc_004C9351
  loc_004C9347: var_1AC = 0
  loc_004C9351: 
  loc_004C9361: Unknown_VTable_Call[ecx+50h]
  loc_004C9373: If var_150 >= 0 Then GoTo loc_004C9395
  loc_004C938D: var_1B0 = var_34
  loc_004C9393: GoTo loc_004C939F
  loc_004C9395: var_1B0 = 0
  loc_004C939F: 
  loc_004C93AA: edx = word ptr var_140 + 1
  loc_004C93B6: eax = word ptr var_144 + 1
  loc_004C93B7: edx = word ptr var_140 + 1 Or word ptr var_144 + 1
  loc_004C93BB: If word ptr var_140 + 1 Or word ptr var_144 + 1 = 0 Then GoTo loc_004C9A27
  loc_004C93C1: var_4 = &H21
  loc_004C93D8: Unknown_VTable_Call[eax+54h]
  loc_004C93EA: If var_14C >= 0 Then GoTo loc_004C940C
  loc_004C9404: var_1B4 = var_14C
  loc_004C940A: GoTo loc_004C9416
  loc_004C940C: var_1B4 = 0
  loc_004C9416: 
  loc_004C941C: var_150 = var_B8
  loc_004C9422: var_104 = "Vl_ArrecRodada"
  loc_004C942C: var_10C = 8
  loc_004C947B: Unknown_VTable_Call[ecx+28h]
  loc_004C948D: If var_154 >= 0 Then GoTo loc_004C94B2
  loc_004C94AA: var_1B8 = var_150
  loc_004C94B0: GoTo loc_004C94BC
  loc_004C94B2: var_1B8 = 0
  loc_004C94BC: 
  loc_004C94C2: var_158 = var_BC
  loc_004C94DE: Unknown_VTable_Call[edx+34h]
  loc_004C94F0: If var_15C >= 0 Then GoTo loc_004C9515
  loc_004C9513: GoTo loc_004C951F
  loc_004C9515: var_1BC = 0
  loc_004C951F: 
  loc_004C9526: call __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C952C: var_6C = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C952F: var_68 = var_15C
  loc_004C9557: var_4 = &H23
  loc_004C956E: Unknown_VTable_Call[edx+54h]
  loc_004C9580: If var_14C >= 0 Then GoTo loc_004C95A2
  loc_004C95A0: GoTo loc_004C95AC
  loc_004C95A2: var_1C0 = 0
  loc_004C95AC: 
  loc_004C95B2: var_150 = var_B8
  loc_004C95B8: var_104 = "Vl_Acumulado"
  loc_004C95C2: var_10C = 8
  loc_004C9611: Unknown_VTable_Call[eax+28h]
  loc_004C9623: If var_154 >= 0 Then GoTo loc_004C9648
  loc_004C9640: var_1C4 = var_154
  loc_004C9646: GoTo loc_004C9652
  loc_004C9648: var_1C4 = 0
  loc_004C9652: 
  loc_004C9658: var_158 = var_BC
  loc_004C9674: Unknown_VTable_Call[ecx+34h]
  loc_004C9686: If var_15C >= 0 Then GoTo loc_004C96AB
  loc_004C96A3: var_1C8 = var_BC
  loc_004C96A9: GoTo loc_004C96B5
  loc_004C96AB: var_1C8 = 0
  loc_004C96B5: 
  loc_004C96BC: call __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C96C2: var_74 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C96ED: var_4 = &H25
  loc_004C9704: Unknown_VTable_Call[ecx+54h]
  loc_004C9716: If var_14C >= 0 Then GoTo loc_004C9738
  loc_004C9730: var_1CC = var_34
  loc_004C9736: GoTo loc_004C9742
  loc_004C9738: var_1CC = 0
  loc_004C9742: 
  loc_004C9748: var_150 = var_B8
  loc_004C974E: var_104 = "Vl_Linha"
  loc_004C9758: var_10C = 8
  loc_004C97A7: Unknown_VTable_Call[edx+28h]
  loc_004C97B9: If var_154 >= 0 Then GoTo loc_004C97DE
  loc_004C97DC: GoTo loc_004C97E8
  loc_004C97DE: var_1D0 = 0
  loc_004C97E8: 
  loc_004C97EE: var_158 = var_BC
  loc_004C980A: Unknown_VTable_Call[eax+34h]
  loc_004C981C: If var_15C >= 0 Then GoTo loc_004C9841
  loc_004C9839: var_1D4 = var_15C
  loc_004C983F: GoTo loc_004C984B
  loc_004C9841: var_1D4 = 0
  loc_004C984B: 
  loc_004C9852: call __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C9858: var_8C = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C985E: var_88 = var_BC
  loc_004C9889: var_4 = &H27
  loc_004C98A0: Unknown_VTable_Call[eax+54h]
  loc_004C98B2: If var_14C >= 0 Then GoTo loc_004C98D4
  loc_004C98CC: var_1D8 = var_14C
  loc_004C98D2: GoTo loc_004C98DE
  loc_004C98D4: var_1D8 = 0
  loc_004C98DE: 
  loc_004C98E4: var_150 = var_B8
  loc_004C98EA: var_104 = "Vl_Bingo"
  loc_004C98F4: var_10C = 8
  loc_004C9943: Unknown_VTable_Call[ecx+28h]
  loc_004C9955: If var_154 >= 0 Then GoTo loc_004C997A
  loc_004C9972: var_1DC = var_150
  loc_004C9978: GoTo loc_004C9984
  loc_004C997A: var_1DC = 0
  loc_004C9984: 
  loc_004C998A: var_158 = var_BC
  loc_004C99A6: Unknown_VTable_Call[edx+34h]
  loc_004C99B8: If var_15C >= 0 Then GoTo loc_004C99DD
  loc_004C99DB: GoTo loc_004C99E7
  loc_004C99DD: var_1E0 = 0
  loc_004C99E7: 
  loc_004C99EE: call __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C99F4: var_A4 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C99FA: var_A0 = var_15C
  loc_004C9A25: GoTo loc_004C9A87
  loc_004C9A27: var_4 = &H2B
  loc_004C9A30: call __vbaCyI2(00000000h)
  loc_004C9A36: var_6C = __vbaCyI2(00000000h)
  loc_004C9A39: var_68 = var_B8
  loc_004C9A3C: var_4 = &H2D
  loc_004C9A45: call __vbaCyI2(00000000h)
  loc_004C9A4B: var_74 = __vbaCyI2(00000000h)
  loc_004C9A4E: var_70 = var_B8
  loc_004C9A51: var_4 = &H2F
  loc_004C9A5A: call __vbaCyI2(00000000h)
  loc_004C9A60: var_8C = __vbaCyI2(00000000h)
  loc_004C9A66: var_88 = var_B8
  loc_004C9A6C: var_4 = &H31
  loc_004C9A75: call __vbaCyI2(00000000h)
  loc_004C9A7B: var_A4 = __vbaCyI2(00000000h)
  loc_004C9A81: var_A0 = var_B8
  loc_004C9A87: var_4 = &H35
  loc_004C9A97: Unknown_VTable_Call[ecx+00000080h]
  loc_004C9AAC: If var_14C >= 0 Then GoTo loc_004C9AD1
  loc_004C9AC9: var_1E4 = var_34
  loc_004C9ACF: GoTo loc_004C9ADB
  loc_004C9AD1: var_1E4 = 0
  loc_004C9ADB: var_4 = &H37
  loc_004C9AE9: call __vbaCastObj(00000000h, 00419CBCh, var_34, 00419CCCh, 00000080h, var_34)
  loc_004C9AFA: var_4 = &H3B
  loc_004C9B01: var_94 = "MZê"
  loc_004C9B0B: var_90 = "MZê"
  loc_004C9B15: var_4 = &H3D
  loc_004C9B24: call __vbaR8Cy(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_15C)
  loc_004C9B3A: call __vbaFpCy
  loc_004C9B46: var_98 = __vbaCastObj(00000000h, 00419CBCh, var_34, 00419CCCh, 00000080h, var_34)
  loc_004C9B4C: var_4 = &H41
  loc_004C9B53: var_7C = 0
  loc_004C9B5A: var_78 = 0
  loc_004C9B61: var_4 = &H43
  loc_004C9B70: call __vbaR8Cy(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_15C)
  loc_004C9B83: call __vbaFpCy
  loc_004C9B8C: var_60 = var_15C
  loc_004C9B8F: var_4 = &H47
  loc_004C9B96: var_5C = 0
  loc_004C9B9D: var_58 = "MZê"
  loc_004C9BA4: var_4 = &H49
  loc_004C9BB3: call __vbaR8Cy(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_15C)
  loc_004C9BC6: call __vbaFpCy
  loc_004C9BD2: var_80 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C9BD5: var_4 = &H4D
  loc_004C9BDC: var_4C = "MZê"
  loc_004C9BE3: var_48 = "MZê"
  loc_004C9BEA: var_4 = &H4F
  loc_004C9BFC: call __vbaR8Cy(var_84, __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h))
  loc_004C9C0F: call __vbaFpCy
  loc_004C9C18: var_50 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C9C1B: var_4 = &H51
  loc_004C9C2B: If __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h) > 0 Then GoTo loc_004C9C53
  loc_004C9C2D: If Not Asm.l_flag Then GoTo loc_004C9C3A
  loc_004C9C38: If var_54 >= 0 Then GoTo loc_004C9C53
  loc_004C9C3A: var_4 = &H52
  loc_004C9C47: var_54 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C9C50: var_50 = var_15C
  loc_004C9C53: var_4 = &H57
  loc_004C9C5A: var_30 = C28F5C29h
  loc_004C9C61: var_2C = "MZê"
  loc_004C9C68: var_4 = &H59
  loc_004C9C7A: call __vbaR8Cy(var_84, __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h))
  loc_004C9C8D: call __vbaFpCy
  loc_004C9C96: var_40 = var_15C
  loc_004C9CA9: If var_15C > 0 Then GoTo loc_004C9CD1
  loc_004C9CAB: If Not Asm.l_flag Then GoTo loc_004C9CB8
  loc_004C9CB6: If var_44 >= 0 Then GoTo loc_004C9CD1
  loc_004C9CB8: var_4 = &H5C
  loc_004C9CC5: var_44 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C9CCE: var_40 = var_BC
  loc_004C9CD1: var_4 = &H61
  loc_004C9CD8: var_28 = "MZê"
  loc_004C9CDF: var_24 = "MZê"
  loc_004C9CE6: var_4 = &H63
  loc_004C9CF8: call __vbaR8Cy(var_84, __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h))
  loc_004C9D0B: call __vbaFpCy
  loc_004C9D14: var_38 = var_BC
  loc_004C9D17: var_4 = &H65
  loc_004C9D2E: call __vbaCyAdd(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_70, var_3C, var_BC)
  loc_004C9D34: var_74 = __vbaCyAdd(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_70, var_3C, var_BC)
  loc_004C9D37: var_70 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004C9D3A: var_4 = &H67
  loc_004C9D5E: call __vbaStrCy(var_44, var_15C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, "UPDATE Rodadas SET Vl_Linha =")
  loc_004C9D81: var_AC = Replace(__vbaStrCy(var_44, var_15C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, "UPDATE Rodadas SET Vl_Linha ="), %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6)
  loc_004C9DAF: ecx = %StkVar2 & var_AC & 4297688
  loc_004C9DD5: var_4 = &H69
  loc_004C9DF6: var_AC = 5095572 & "Vl_Bingo ="
  loc_004C9E15: call __vbaStrCy(var_54, __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_AC)
  loc_004C9E23: var_A8 = __vbaStrCy(var_54, __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_AC)
  loc_004C9E66: ecx = %StkVar2 & Replace(var_A8, %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6) & 4329832
  loc_004C9E93: var_4 = &H6B
  loc_004C9EB3: var_AC = 4DC094h & "Vl_Acumulado ="
  loc_004C9ED2: call __vbaStrCy(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_70, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_AC)
  loc_004C9EE0: var_A8 = __vbaStrCy(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_70, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_AC)
  loc_004C9F23: ecx = %StkVar2 & Replace(var_A8, %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6) & 4298268
  loc_004C9F50: var_4 = &H6D
  loc_004C9F71: var_A8 = 5095572 & "Where Id_Rodada ="
  loc_004C9F7F: call __vbaStrI4(edx+70h, var_A8)
  loc_004C9FA1: ecx = %StkVar2 & __vbaStrI4(edx+70h, var_A8)
  loc_004C9FE0: var_1E8 = &H4DC0A8
  loc_004C9FEA: GoTo loc_004C9FF6
  loc_004C9FEC: var_1E8 = &H4DC0A8
  loc_004C9FF6: 
  loc_004C9FFE: var_14C = &H4DC0A8
  loc_004CA004: var_C4 = 80020004h
  loc_004CA00E: var_CC = 10
  loc_004CA01E: call __vbaFreeVarg
  loc_004CA04A: Unknown_VTable_Call[eax+40h]
  loc_004CA05C: If var_150 >= 0 Then GoTo loc_004CA081
  loc_004CA079: var_1EC = var_150
  loc_004CA07F: GoTo loc_004CA08B
  loc_004CA081: var_1EC = 0
  loc_004CA08B: 
  loc_004CA0A3: GoTo loc_004CA2F3
  loc_004CA0A8: var_4 = &H72
  loc_004CA0BA: var_AC = "CalcValoresPremioGarantidoComIR"
  loc_004CA0CB: var_A8 = "frmSorteioRandomico"
  loc_004CA0DF: Proc_004D89D0(var_A8, var_A8, var_AC)
  loc_004CA0E4: var_164 = Proc_004D89D0(var_A8, var_A8, var_AC)
  loc_004CA109: var_1F0 = Proc_004D89D0(var_A8, var_A8, var_AC)
  loc_004CA116: If Proc_004D89D0(var_A8, var_A8, var_AC) = 0 Then GoTo loc_004CA13C
  loc_004CA11F: If Proc_004D89D0(var_A8, var_A8, var_AC) = 0 Then GoTo loc_004CA2D3
  loc_004CA12C: If Proc_004D89D0(var_A8, var_A8, var_AC) = 0 Then GoTo loc_004CA2E4
  loc_004CA143: call Err(00418F44h, 00000040h, var_14C, 004DC094h)
  loc_004CA151: Set var_BC = Err(00418F44h, 00000040h, var_14C, 004DC094h)
  loc_004CA15D: var_F4 = 80020004h
  loc_004CA167: var_FC = 10
  loc_004CA171: var_E4 = 80020004h
  loc_004CA17B: var_EC = 10
  loc_004CA185: var_D4 = 80020004h
  loc_004CA18F: var_DC = 10
  loc_004CA199: var_C4 = 80020004h
  loc_004CA1A3: var_CC = 10
  loc_004CA1AD: call Err
  loc_004CA1DD: Unknown_VTable_Call[ecx+1Ch]
  loc_004CA1EF: If var_150 >= 0 Then GoTo loc_004CA214
  loc_004CA20C: var_1F4 = Err
  loc_004CA212: GoTo loc_004CA21E
  loc_004CA214: var_1F4 = 0
  loc_004CA21E: 
  loc_004CA250: Unknown_VTable_Call[edx+44h]
  loc_004CA262: If var_BC >= 0 Then GoTo loc_004CA287
  loc_004CA285: GoTo loc_004CA291
  loc_004CA287: var_1F8 = 0
  loc_004CA291: 
  loc_004CA2D1: GoTo loc_004CA2F3
  loc_004CA2D3: var_4 = &H76
  loc_004CA2DC: Resume
  loc_004CA2E2: GoTo loc_004CA2F3
  loc_004CA2E4: var_4 = &H78
  loc_004CA2ED: Resume
  loc_004CA2F3: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_BC, 004188D4h, 00000044h, var_BC, var_BC, 004188D4h)
  loc_004CA2FF: GoTo loc_004CA369
  loc_004CA368: Exit Sub
  loc_004CA369: 
  loc_004CA37E: Exit Sub
End Sub

Public Sub Proc_15_33_4CA3A0
  loc_004CA3C9: var_14 = &H40AB58
  loc_004CA3D0: var_10 = 0
  loc_004CA3D7: var_C = 0
  loc_004CA3DE: var_4 = 1
  loc_004CA3E5: var_4 = 2
  loc_004CA3EE: On Error Resume Next
  loc_004CA3F4: var_4 = 5
  loc_004CA400: call __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_004CA40B: Set var_34 = __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_004CA411: var_4 = 7
  loc_004CA423: Set var_160 = var_34
  loc_004CA449: var_17C = &H4DC0A8
  loc_004CA453: GoTo loc_004CA45F
  loc_004CA455: var_17C = &H4DC0A8
  loc_004CA45F: 
  loc_004CA467: var_104 = &H4DC0A8
  loc_004CA46D: var_10C = 9
  loc_004CA4B5: Unknown_VTable_Call[eax+2Ch]
  loc_004CA4C7: If var_14C >= 0 Then GoTo loc_004CA4EC
  loc_004CA4E4: var_180 = var_14C
  loc_004CA4EA: GoTo loc_004CA4F6
  loc_004CA4EC: var_180 = 0
  loc_004CA4F6: var_4 = 11
  loc_004CA50E: Unknown_VTable_Call[edx+000000F0h]
  loc_004CA523: If var_14C >= 0 Then GoTo loc_004CA54B
  loc_004CA549: GoTo loc_004CA555
  loc_004CA54B: var_184 = 0
  loc_004CA555: var_4 = 13
  loc_004CA56D: Unknown_VTable_Call[ecx+4Ch]
  loc_004CA57F: If var_14C >= 0 Then GoTo loc_004CA5A4
  loc_004CA59C: var_188 = var_160
  loc_004CA5A2: GoTo loc_004CA5AE
  loc_004CA5A4: var_188 = 0
  loc_004CA5AE: var_4 = 15
  loc_004CA5C6: Unknown_VTable_Call[eax+5Ch]
  loc_004CA5D8: If var_14C >= 0 Then GoTo loc_004CA5FD
  loc_004CA5F5: var_18C = var_14C
  loc_004CA5FB: GoTo loc_004CA607
  loc_004CA5FD: var_18C = 0
  loc_004CA607: var_4 = &H11
  loc_004CA622: Unknown_VTable_Call[edx+70h]
  loc_004CA634: If var_14C >= 0 Then GoTo loc_004CA659
  loc_004CA657: GoTo loc_004CA663
  loc_004CA659: var_190 = 0
  loc_004CA663: var_4 = &H13
  loc_004CA680: Unknown_VTable_Call[edx+74h]
  loc_004CA692: If var_14C >= 0 Then GoTo loc_004CA6B7
  loc_004CA6B5: GoTo loc_004CA6C1
  loc_004CA6B7: var_194 = 0
  loc_004CA6C1: var_104 = "(Select Qt_Cartelas * Vl_Cartela From Rodadas Where ID_Rodada ="
  loc_004CA6CB: var_10C = 8
  loc_004CA6DB: var_114 = eax+70h
  loc_004CA6E1: var_11C = 3
  loc_004CA6EB: var_124 = ") as Vl_ArrecRodada"
  loc_004CA6F5: var_12C = 8
  loc_004CA74C: var_A8 = CStr(var_CC & ") as Vl_ArrecRodada" & ") as Vl_ArrecRodada" & ") as Vl_ArrecRodada")
  loc_004CA762: Unknown_VTable_Call[edx+70h]
  loc_004CA774: If var_150 >= 0 Then GoTo loc_004CA799
  loc_004CA797: GoTo loc_004CA7A3
  loc_004CA799: var_198 = 0
  loc_004CA7A3: 
  loc_004CA7D6: var_4 = &H15
  loc_004CA7F3: Unknown_VTable_Call[eax+74h]
  loc_004CA805: If var_14C >= 0 Then GoTo loc_004CA82A
  loc_004CA822: var_19C = var_14C
  loc_004CA828: GoTo loc_004CA834
  loc_004CA82A: var_19C = 0
  loc_004CA834: var_104 = "From Rodada_Config"
  loc_004CA83E: var_10C = 8
  loc_004CA86B: var_A8 = CStr(var_CC & "From Rodada_Config")
  loc_004CA881: Unknown_VTable_Call[eax+70h]
  loc_004CA893: If var_150 >= 0 Then GoTo loc_004CA8B8
  loc_004CA8B0: var_1A0 = var_150
  loc_004CA8B6: GoTo loc_004CA8C2
  loc_004CA8B8: var_1A0 = 0
  loc_004CA8C2: 
  loc_004CA8E7: var_4 = &H17
  loc_004CA8EE: var_114 = 80020004h
  loc_004CA8F8: var_11C = 10
  loc_004CA902: var_104 = 80020004h
  loc_004CA90C: var_10C = 10
  loc_004CA989: Unknown_VTable_Call[ecx+000000A0h]
  loc_004CA99E: If var_14C >= 0 Then GoTo loc_004CA9C6
  loc_004CA9BE: var_1A4 = var_160
  loc_004CA9C4: GoTo loc_004CA9D0
  loc_004CA9C6: var_1A4 = 0
  loc_004CA9D0: var_4 = &H19
  loc_004CA9D7: var_C4 = 0
  loc_004CA9E1: var_CC = 9
  loc_004CAA29: Unknown_VTable_Call[eax+2Ch]
  loc_004CAA3B: If var_14C >= 0 Then GoTo loc_004CAA60
  loc_004CAA58: var_1A8 = var_14C
  loc_004CAA5E: GoTo loc_004CAA6A
  loc_004CAA60: var_1A8 = 0
  loc_004CAA6A: 
  loc_004CAA76: var_4 = &H1B
  loc_004CAA86: Set var_160 = 0
  loc_004CAA8C: var_4 = &H1F
  loc_004CAAA3: Unknown_VTable_Call[ecx+34h]
  loc_004CAAB5: If var_14C >= 0 Then GoTo loc_004CAAD7
  loc_004CAACF: var_1AC = var_34
  loc_004CAAD5: GoTo loc_004CAAE1
  loc_004CAAD7: var_1AC = 0
  loc_004CAAE1: 
  loc_004CAAF1: Unknown_VTable_Call[ecx+50h]
  loc_004CAB03: If var_150 >= 0 Then GoTo loc_004CAB25
  loc_004CAB1D: var_1B0 = var_34
  loc_004CAB23: GoTo loc_004CAB2F
  loc_004CAB25: var_1B0 = 0
  loc_004CAB2F: 
  loc_004CAB3A: edx = word ptr var_140 + 1
  loc_004CAB46: eax = word ptr var_144 + 1
  loc_004CAB47: edx = word ptr var_140 + 1 Or word ptr var_144 + 1
  loc_004CAB4B: If word ptr var_140 + 1 Or word ptr var_144 + 1 = 0 Then GoTo loc_004CB1B7
  loc_004CAB51: var_4 = &H21
  loc_004CAB68: Unknown_VTable_Call[eax+54h]
  loc_004CAB7A: If var_14C >= 0 Then GoTo loc_004CAB9C
  loc_004CAB94: var_1B4 = var_14C
  loc_004CAB9A: GoTo loc_004CABA6
  loc_004CAB9C: var_1B4 = 0
  loc_004CABA6: 
  loc_004CABAC: var_150 = var_B8
  loc_004CABB2: var_104 = "Vl_ArrecRodada"
  loc_004CABBC: var_10C = 8
  loc_004CAC0B: Unknown_VTable_Call[ecx+28h]
  loc_004CAC1D: If var_154 >= 0 Then GoTo loc_004CAC42
  loc_004CAC3A: var_1B8 = var_150
  loc_004CAC40: GoTo loc_004CAC4C
  loc_004CAC42: var_1B8 = 0
  loc_004CAC4C: 
  loc_004CAC52: var_158 = var_BC
  loc_004CAC6E: Unknown_VTable_Call[edx+34h]
  loc_004CAC80: If var_15C >= 0 Then GoTo loc_004CACA5
  loc_004CACA3: GoTo loc_004CACAF
  loc_004CACA5: var_1BC = 0
  loc_004CACAF: 
  loc_004CACB6: call __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CACBC: var_6C = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CACBF: var_68 = var_15C
  loc_004CACE7: var_4 = &H23
  loc_004CACFE: Unknown_VTable_Call[edx+54h]
  loc_004CAD10: If var_14C >= 0 Then GoTo loc_004CAD32
  loc_004CAD30: GoTo loc_004CAD3C
  loc_004CAD32: var_1C0 = 0
  loc_004CAD3C: 
  loc_004CAD42: var_150 = var_B8
  loc_004CAD48: var_104 = "Vl_Acumulado"
  loc_004CAD52: var_10C = 8
  loc_004CADA1: Unknown_VTable_Call[eax+28h]
  loc_004CADB3: If var_154 >= 0 Then GoTo loc_004CADD8
  loc_004CADD0: var_1C4 = var_154
  loc_004CADD6: GoTo loc_004CADE2
  loc_004CADD8: var_1C4 = 0
  loc_004CADE2: 
  loc_004CADE8: var_158 = var_BC
  loc_004CAE04: Unknown_VTable_Call[ecx+34h]
  loc_004CAE16: If var_15C >= 0 Then GoTo loc_004CAE3B
  loc_004CAE33: var_1C8 = var_BC
  loc_004CAE39: GoTo loc_004CAE45
  loc_004CAE3B: var_1C8 = 0
  loc_004CAE45: 
  loc_004CAE4C: call __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CAE52: var_74 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CAE7D: var_4 = &H25
  loc_004CAE94: Unknown_VTable_Call[ecx+54h]
  loc_004CAEA6: If var_14C >= 0 Then GoTo loc_004CAEC8
  loc_004CAEC0: var_1CC = var_34
  loc_004CAEC6: GoTo loc_004CAED2
  loc_004CAEC8: var_1CC = 0
  loc_004CAED2: 
  loc_004CAED8: var_150 = var_B8
  loc_004CAEDE: var_104 = "Vl_Linha"
  loc_004CAEE8: var_10C = 8
  loc_004CAF37: Unknown_VTable_Call[edx+28h]
  loc_004CAF49: If var_154 >= 0 Then GoTo loc_004CAF6E
  loc_004CAF6C: GoTo loc_004CAF78
  loc_004CAF6E: var_1D0 = 0
  loc_004CAF78: 
  loc_004CAF7E: var_158 = var_BC
  loc_004CAF9A: Unknown_VTable_Call[eax+34h]
  loc_004CAFAC: If var_15C >= 0 Then GoTo loc_004CAFD1
  loc_004CAFC9: var_1D4 = var_15C
  loc_004CAFCF: GoTo loc_004CAFDB
  loc_004CAFD1: var_1D4 = 0
  loc_004CAFDB: 
  loc_004CAFE2: call __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CAFE8: var_8C = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CAFEE: var_88 = var_BC
  loc_004CB019: var_4 = &H27
  loc_004CB030: Unknown_VTable_Call[eax+54h]
  loc_004CB042: If var_14C >= 0 Then GoTo loc_004CB064
  loc_004CB05C: var_1D8 = var_14C
  loc_004CB062: GoTo loc_004CB06E
  loc_004CB064: var_1D8 = 0
  loc_004CB06E: 
  loc_004CB074: var_150 = var_B8
  loc_004CB07A: var_104 = "Vl_Bingo"
  loc_004CB084: var_10C = 8
  loc_004CB0D3: Unknown_VTable_Call[ecx+28h]
  loc_004CB0E5: If var_154 >= 0 Then GoTo loc_004CB10A
  loc_004CB102: var_1DC = var_150
  loc_004CB108: GoTo loc_004CB114
  loc_004CB10A: var_1DC = 0
  loc_004CB114: 
  loc_004CB11A: var_158 = var_BC
  loc_004CB136: Unknown_VTable_Call[edx+34h]
  loc_004CB148: If var_15C >= 0 Then GoTo loc_004CB16D
  loc_004CB16B: GoTo loc_004CB177
  loc_004CB16D: var_1E0 = 0
  loc_004CB177: 
  loc_004CB17E: call __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CB184: var_A4 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CB18A: var_A0 = var_15C
  loc_004CB1B5: GoTo loc_004CB217
  loc_004CB1B7: var_4 = &H2B
  loc_004CB1C0: call __vbaCyI2(00000000h)
  loc_004CB1C6: var_6C = __vbaCyI2(00000000h)
  loc_004CB1C9: var_68 = var_B8
  loc_004CB1CC: var_4 = &H2D
  loc_004CB1D5: call __vbaCyI2(00000000h)
  loc_004CB1DB: var_74 = __vbaCyI2(00000000h)
  loc_004CB1DE: var_70 = var_B8
  loc_004CB1E1: var_4 = &H2F
  loc_004CB1EA: call __vbaCyI2(00000000h)
  loc_004CB1F0: var_8C = __vbaCyI2(00000000h)
  loc_004CB1F6: var_88 = var_B8
  loc_004CB1FC: var_4 = &H31
  loc_004CB205: call __vbaCyI2(00000000h)
  loc_004CB20B: var_A4 = __vbaCyI2(00000000h)
  loc_004CB211: var_A0 = var_B8
  loc_004CB217: var_4 = &H35
  loc_004CB227: Unknown_VTable_Call[ecx+00000080h]
  loc_004CB23C: If var_14C >= 0 Then GoTo loc_004CB261
  loc_004CB259: var_1E4 = var_34
  loc_004CB25F: GoTo loc_004CB26B
  loc_004CB261: var_1E4 = 0
  loc_004CB26B: var_4 = &H37
  loc_004CB279: call __vbaCastObj(00000000h, 00419CBCh, var_34, 00419CCCh, 00000080h, var_34)
  loc_004CB28A: var_4 = &H3B
  loc_004CB291: var_94 = "MZê"
  loc_004CB29B: var_90 = "MZê"
  loc_004CB2A5: var_4 = &H3D
  loc_004CB2B4: call __vbaR8Cy(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_15C)
  loc_004CB2CA: call __vbaFpCy
  loc_004CB2D6: var_98 = __vbaCastObj(00000000h, 00419CBCh, var_34, 00419CCCh, 00000080h, var_34)
  loc_004CB2DC: var_4 = &H41
  loc_004CB2E3: var_7C = 0
  loc_004CB2EA: var_78 = 0
  loc_004CB2F1: var_4 = &H43
  loc_004CB300: call __vbaR8Cy(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_15C)
  loc_004CB313: call __vbaFpCy
  loc_004CB31C: var_60 = var_15C
  loc_004CB31F: var_4 = &H47
  loc_004CB326: var_5C = CCCCCCCDh
  loc_004CB32D: var_58 = "MZê"
  loc_004CB334: var_4 = &H49
  loc_004CB343: call __vbaR8Cy(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_15C)
  loc_004CB356: call __vbaFpCy
  loc_004CB362: var_80 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CB365: var_4 = &H4D
  loc_004CB36C: var_4C = "MZê"
  loc_004CB373: var_48 = "MZê"
  loc_004CB37A: var_4 = &H4F
  loc_004CB38C: call __vbaR8Cy(var_84, __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h))
  loc_004CB39F: call __vbaFpCy
  loc_004CB3A8: var_50 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CB3AB: var_4 = &H51
  loc_004CB3BB: If __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h) > 0 Then GoTo loc_004CB3E3
  loc_004CB3BD: If Not Asm.l_flag Then GoTo loc_004CB3CA
  loc_004CB3C8: If var_54 >= 0 Then GoTo loc_004CB3E3
  loc_004CB3CA: var_4 = &H52
  loc_004CB3D7: var_54 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CB3E0: var_50 = var_15C
  loc_004CB3E3: var_4 = &H57
  loc_004CB3EA: var_30 = 9999999Ah
  loc_004CB3F1: var_2C = "MZê"
  loc_004CB3F8: var_4 = &H59
  loc_004CB40A: call __vbaR8Cy(var_84, __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h))
  loc_004CB41D: call __vbaFpCy
  loc_004CB426: var_40 = var_15C
  loc_004CB439: If var_15C > 0 Then GoTo loc_004CB461
  loc_004CB43B: If Not Asm.l_flag Then GoTo loc_004CB448
  loc_004CB446: If var_44 >= 0 Then GoTo loc_004CB461
  loc_004CB448: var_4 = &H5C
  loc_004CB455: var_44 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CB45E: var_40 = var_BC
  loc_004CB461: var_4 = &H61
  loc_004CB468: var_28 = "MZê"
  loc_004CB46F: var_24 = "MZê"
  loc_004CB476: var_4 = &H63
  loc_004CB488: call __vbaR8Cy(var_84, __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h))
  loc_004CB49B: call __vbaFpCy
  loc_004CB4A4: var_38 = var_BC
  loc_004CB4A7: var_4 = &H65
  loc_004CB4BE: call __vbaCyAdd(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_70, var_3C, var_BC)
  loc_004CB4C4: var_74 = __vbaCyAdd(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_70, var_3C, var_BC)
  loc_004CB4C7: var_70 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CB4CA: var_4 = &H67
  loc_004CB4EE: call __vbaStrCy(var_44, var_15C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, "UPDATE Rodadas SET Vl_Linha =")
  loc_004CB511: var_AC = Replace(__vbaStrCy(var_44, var_15C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, "UPDATE Rodadas SET Vl_Linha ="), %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6)
  loc_004CB53F: ecx = %StkVar2 & var_AC & 4297688
  loc_004CB565: var_4 = &H69
  loc_004CB586: var_AC = 5095572 & "Vl_Bingo ="
  loc_004CB5A5: call __vbaStrCy(var_54, __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_AC)
  loc_004CB5B3: var_A8 = __vbaStrCy(var_54, __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_AC)
  loc_004CB5F6: ecx = %StkVar2 & Replace(var_A8, %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6) & 4329832
  loc_004CB623: var_4 = &H6B
  loc_004CB643: var_AC = 4DC094h & "Vl_Acumulado ="
  loc_004CB662: call __vbaStrCy(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_70, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_AC)
  loc_004CB670: var_A8 = __vbaStrCy(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_70, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_AC)
  loc_004CB6B3: ecx = %StkVar2 & Replace(var_A8, %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6) & 4298268
  loc_004CB6E0: var_4 = &H6D
  loc_004CB701: var_A8 = 5095572 & "Where Id_Rodada ="
  loc_004CB70F: call __vbaStrI4(edx+70h, var_A8)
  loc_004CB731: ecx = %StkVar2 & __vbaStrI4(edx+70h, var_A8)
  loc_004CB770: var_1E8 = &H4DC0A8
  loc_004CB77A: GoTo loc_004CB786
  loc_004CB77C: var_1E8 = &H4DC0A8
  loc_004CB786: 
  loc_004CB78E: var_14C = &H4DC0A8
  loc_004CB794: var_C4 = 80020004h
  loc_004CB79E: var_CC = 10
  loc_004CB7AE: call __vbaFreeVarg
  loc_004CB7DA: Unknown_VTable_Call[eax+40h]
  loc_004CB7EC: If var_150 >= 0 Then GoTo loc_004CB811
  loc_004CB809: var_1EC = var_150
  loc_004CB80F: GoTo loc_004CB81B
  loc_004CB811: var_1EC = 0
  loc_004CB81B: 
  loc_004CB833: GoTo loc_004CBA83
  loc_004CB838: var_4 = &H72
  loc_004CB84A: var_AC = "CalcValoresPremioGarantidoSemIR"
  loc_004CB85B: var_A8 = "frmSorteioRandomico"
  loc_004CB86F: Proc_004D89D0(var_A8, var_A8, var_AC)
  loc_004CB874: var_164 = Proc_004D89D0(var_A8, var_A8, var_AC)
  loc_004CB899: var_1F0 = Proc_004D89D0(var_A8, var_A8, var_AC)
  loc_004CB8A6: If Proc_004D89D0(var_A8, var_A8, var_AC) = 0 Then GoTo loc_004CB8CC
  loc_004CB8AF: If Proc_004D89D0(var_A8, var_A8, var_AC) = 0 Then GoTo loc_004CBA63
  loc_004CB8BC: If Proc_004D89D0(var_A8, var_A8, var_AC) = 0 Then GoTo loc_004CBA74
  loc_004CB8D3: call Err(00418F44h, 00000040h, var_14C, 004DC094h)
  loc_004CB8E1: Set var_BC = Err(00418F44h, 00000040h, var_14C, 004DC094h)
  loc_004CB8ED: var_F4 = 80020004h
  loc_004CB8F7: var_FC = 10
  loc_004CB901: var_E4 = 80020004h
  loc_004CB90B: var_EC = 10
  loc_004CB915: var_D4 = 80020004h
  loc_004CB91F: var_DC = 10
  loc_004CB929: var_C4 = 80020004h
  loc_004CB933: var_CC = 10
  loc_004CB93D: call Err
  loc_004CB96D: Unknown_VTable_Call[ecx+1Ch]
  loc_004CB97F: If var_150 >= 0 Then GoTo loc_004CB9A4
  loc_004CB99C: var_1F4 = Err
  loc_004CB9A2: GoTo loc_004CB9AE
  loc_004CB9A4: var_1F4 = 0
  loc_004CB9AE: 
  loc_004CB9E0: Unknown_VTable_Call[edx+44h]
  loc_004CB9F2: If var_BC >= 0 Then GoTo loc_004CBA17
  loc_004CBA15: GoTo loc_004CBA21
  loc_004CBA17: var_1F8 = 0
  loc_004CBA21: 
  loc_004CBA61: GoTo loc_004CBA83
  loc_004CBA63: var_4 = &H76
  loc_004CBA6C: Resume
  loc_004CBA72: GoTo loc_004CBA83
  loc_004CBA74: var_4 = &H78
  loc_004CBA7D: Resume
  loc_004CBA83: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_BC, 004188D4h, 00000044h, var_BC, var_BC, 004188D4h)
  loc_004CBA8F: GoTo loc_004CBAF9
  loc_004CBAF8: Exit Sub
  loc_004CBAF9: 
  loc_004CBB0E: Exit Sub
End Sub

Public Sub Proc_15_34_4CBB30
  loc_004CBB59: var_14 = &H40AE70
  loc_004CBB60: var_10 = 0
  loc_004CBB67: var_C = 0
  loc_004CBB6E: var_4 = 1
  loc_004CBB75: var_4 = 2
  loc_004CBB7E: On Error Resume Next
  loc_004CBB84: var_4 = 5
  loc_004CBB90: call __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_004CBB9B: Set var_34 = __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_004CBBA1: var_4 = 7
  loc_004CBBB3: Set var_160 = var_34
  loc_004CBBD9: var_17C = &H4DC0A8
  loc_004CBBE3: GoTo loc_004CBBEF
  loc_004CBBE5: var_17C = &H4DC0A8
  loc_004CBBEF: 
  loc_004CBBF7: var_104 = &H4DC0A8
  loc_004CBBFD: var_10C = 9
  loc_004CBC45: Unknown_VTable_Call[eax+2Ch]
  loc_004CBC57: If var_14C >= 0 Then GoTo loc_004CBC7C
  loc_004CBC74: var_180 = var_14C
  loc_004CBC7A: GoTo loc_004CBC86
  loc_004CBC7C: var_180 = 0
  loc_004CBC86: var_4 = 11
  loc_004CBC9E: Unknown_VTable_Call[edx+000000F0h]
  loc_004CBCB3: If var_14C >= 0 Then GoTo loc_004CBCDB
  loc_004CBCD9: GoTo loc_004CBCE5
  loc_004CBCDB: var_184 = 0
  loc_004CBCE5: var_4 = 13
  loc_004CBCFD: Unknown_VTable_Call[ecx+4Ch]
  loc_004CBD0F: If var_14C >= 0 Then GoTo loc_004CBD34
  loc_004CBD2C: var_188 = var_160
  loc_004CBD32: GoTo loc_004CBD3E
  loc_004CBD34: var_188 = 0
  loc_004CBD3E: var_4 = 15
  loc_004CBD56: Unknown_VTable_Call[eax+5Ch]
  loc_004CBD68: If var_14C >= 0 Then GoTo loc_004CBD8D
  loc_004CBD85: var_18C = var_14C
  loc_004CBD8B: GoTo loc_004CBD97
  loc_004CBD8D: var_18C = 0
  loc_004CBD97: var_4 = &H11
  loc_004CBDB2: Unknown_VTable_Call[edx+70h]
  loc_004CBDC4: If var_14C >= 0 Then GoTo loc_004CBDE9
  loc_004CBDE7: GoTo loc_004CBDF3
  loc_004CBDE9: var_190 = 0
  loc_004CBDF3: var_4 = &H13
  loc_004CBE10: Unknown_VTable_Call[edx+74h]
  loc_004CBE22: If var_14C >= 0 Then GoTo loc_004CBE47
  loc_004CBE45: GoTo loc_004CBE51
  loc_004CBE47: var_194 = 0
  loc_004CBE51: var_104 = "(Select Qt_Cartelas * Vl_Cartela From Rodadas Where ID_Rodada ="
  loc_004CBE5B: var_10C = 8
  loc_004CBE6B: var_114 = eax+70h
  loc_004CBE71: var_11C = 3
  loc_004CBE7B: var_124 = ") as Vl_ArrecRodada"
  loc_004CBE85: var_12C = 8
  loc_004CBEDC: var_A8 = CStr(var_CC & ") as Vl_ArrecRodada" & ") as Vl_ArrecRodada" & ") as Vl_ArrecRodada")
  loc_004CBEF2: Unknown_VTable_Call[edx+70h]
  loc_004CBF04: If var_150 >= 0 Then GoTo loc_004CBF29
  loc_004CBF27: GoTo loc_004CBF33
  loc_004CBF29: var_198 = 0
  loc_004CBF33: 
  loc_004CBF66: var_4 = &H15
  loc_004CBF83: Unknown_VTable_Call[eax+74h]
  loc_004CBF95: If var_14C >= 0 Then GoTo loc_004CBFBA
  loc_004CBFB2: var_19C = var_14C
  loc_004CBFB8: GoTo loc_004CBFC4
  loc_004CBFBA: var_19C = 0
  loc_004CBFC4: var_104 = "From Rodada_Config"
  loc_004CBFCE: var_10C = 8
  loc_004CBFFB: var_A8 = CStr(var_CC & "From Rodada_Config")
  loc_004CC011: Unknown_VTable_Call[eax+70h]
  loc_004CC023: If var_150 >= 0 Then GoTo loc_004CC048
  loc_004CC040: var_1A0 = var_150
  loc_004CC046: GoTo loc_004CC052
  loc_004CC048: var_1A0 = 0
  loc_004CC052: 
  loc_004CC077: var_4 = &H17
  loc_004CC07E: var_114 = 80020004h
  loc_004CC088: var_11C = 10
  loc_004CC092: var_104 = 80020004h
  loc_004CC09C: var_10C = 10
  loc_004CC119: Unknown_VTable_Call[ecx+000000A0h]
  loc_004CC12E: If var_14C >= 0 Then GoTo loc_004CC156
  loc_004CC14E: var_1A4 = var_160
  loc_004CC154: GoTo loc_004CC160
  loc_004CC156: var_1A4 = 0
  loc_004CC160: var_4 = &H19
  loc_004CC167: var_C4 = 0
  loc_004CC171: var_CC = 9
  loc_004CC1B9: Unknown_VTable_Call[eax+2Ch]
  loc_004CC1CB: If var_14C >= 0 Then GoTo loc_004CC1F0
  loc_004CC1E8: var_1A8 = var_14C
  loc_004CC1EE: GoTo loc_004CC1FA
  loc_004CC1F0: var_1A8 = 0
  loc_004CC1FA: 
  loc_004CC206: var_4 = &H1B
  loc_004CC216: Set var_160 = 0
  loc_004CC21C: var_4 = &H1F
  loc_004CC233: Unknown_VTable_Call[ecx+34h]
  loc_004CC245: If var_14C >= 0 Then GoTo loc_004CC267
  loc_004CC25F: var_1AC = var_34
  loc_004CC265: GoTo loc_004CC271
  loc_004CC267: var_1AC = 0
  loc_004CC271: 
  loc_004CC281: Unknown_VTable_Call[ecx+50h]
  loc_004CC293: If var_150 >= 0 Then GoTo loc_004CC2B5
  loc_004CC2AD: var_1B0 = var_34
  loc_004CC2B3: GoTo loc_004CC2BF
  loc_004CC2B5: var_1B0 = 0
  loc_004CC2BF: 
  loc_004CC2CA: edx = word ptr var_140 + 1
  loc_004CC2D6: eax = word ptr var_144 + 1
  loc_004CC2D7: edx = word ptr var_140 + 1 Or word ptr var_144 + 1
  loc_004CC2DB: If word ptr var_140 + 1 Or word ptr var_144 + 1 = 0 Then GoTo loc_004CC947
  loc_004CC2E1: var_4 = &H21
  loc_004CC2F8: Unknown_VTable_Call[eax+54h]
  loc_004CC30A: If var_14C >= 0 Then GoTo loc_004CC32C
  loc_004CC324: var_1B4 = var_14C
  loc_004CC32A: GoTo loc_004CC336
  loc_004CC32C: var_1B4 = 0
  loc_004CC336: 
  loc_004CC33C: var_150 = var_B8
  loc_004CC342: var_104 = "Vl_ArrecRodada"
  loc_004CC34C: var_10C = 8
  loc_004CC39B: Unknown_VTable_Call[ecx+28h]
  loc_004CC3AD: If var_154 >= 0 Then GoTo loc_004CC3D2
  loc_004CC3CA: var_1B8 = var_150
  loc_004CC3D0: GoTo loc_004CC3DC
  loc_004CC3D2: var_1B8 = 0
  loc_004CC3DC: 
  loc_004CC3E2: var_158 = var_BC
  loc_004CC3FE: Unknown_VTable_Call[edx+34h]
  loc_004CC410: If var_15C >= 0 Then GoTo loc_004CC435
  loc_004CC433: GoTo loc_004CC43F
  loc_004CC435: var_1BC = 0
  loc_004CC43F: 
  loc_004CC446: call __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CC44C: var_6C = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CC44F: var_68 = var_15C
  loc_004CC477: var_4 = &H23
  loc_004CC48E: Unknown_VTable_Call[edx+54h]
  loc_004CC4A0: If var_14C >= 0 Then GoTo loc_004CC4C2
  loc_004CC4C0: GoTo loc_004CC4CC
  loc_004CC4C2: var_1C0 = 0
  loc_004CC4CC: 
  loc_004CC4D2: var_150 = var_B8
  loc_004CC4D8: var_104 = "Vl_Acumulado"
  loc_004CC4E2: var_10C = 8
  loc_004CC531: Unknown_VTable_Call[eax+28h]
  loc_004CC543: If var_154 >= 0 Then GoTo loc_004CC568
  loc_004CC560: var_1C4 = var_154
  loc_004CC566: GoTo loc_004CC572
  loc_004CC568: var_1C4 = 0
  loc_004CC572: 
  loc_004CC578: var_158 = var_BC
  loc_004CC594: Unknown_VTable_Call[ecx+34h]
  loc_004CC5A6: If var_15C >= 0 Then GoTo loc_004CC5CB
  loc_004CC5C3: var_1C8 = var_BC
  loc_004CC5C9: GoTo loc_004CC5D5
  loc_004CC5CB: var_1C8 = 0
  loc_004CC5D5: 
  loc_004CC5DC: call __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CC5E2: var_74 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CC60D: var_4 = &H25
  loc_004CC624: Unknown_VTable_Call[ecx+54h]
  loc_004CC636: If var_14C >= 0 Then GoTo loc_004CC658
  loc_004CC650: var_1CC = var_34
  loc_004CC656: GoTo loc_004CC662
  loc_004CC658: var_1CC = 0
  loc_004CC662: 
  loc_004CC668: var_150 = var_B8
  loc_004CC66E: var_104 = "Vl_Linha"
  loc_004CC678: var_10C = 8
  loc_004CC6C7: Unknown_VTable_Call[edx+28h]
  loc_004CC6D9: If var_154 >= 0 Then GoTo loc_004CC6FE
  loc_004CC6FC: GoTo loc_004CC708
  loc_004CC6FE: var_1D0 = 0
  loc_004CC708: 
  loc_004CC70E: var_158 = var_BC
  loc_004CC72A: Unknown_VTable_Call[eax+34h]
  loc_004CC73C: If var_15C >= 0 Then GoTo loc_004CC761
  loc_004CC759: var_1D4 = var_15C
  loc_004CC75F: GoTo loc_004CC76B
  loc_004CC761: var_1D4 = 0
  loc_004CC76B: 
  loc_004CC772: call __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CC778: var_8C = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CC77E: var_88 = var_BC
  loc_004CC7A9: var_4 = &H27
  loc_004CC7C0: Unknown_VTable_Call[eax+54h]
  loc_004CC7D2: If var_14C >= 0 Then GoTo loc_004CC7F4
  loc_004CC7EC: var_1D8 = var_14C
  loc_004CC7F2: GoTo loc_004CC7FE
  loc_004CC7F4: var_1D8 = 0
  loc_004CC7FE: 
  loc_004CC804: var_150 = var_B8
  loc_004CC80A: var_104 = "Vl_Bingo"
  loc_004CC814: var_10C = 8
  loc_004CC863: Unknown_VTable_Call[ecx+28h]
  loc_004CC875: If var_154 >= 0 Then GoTo loc_004CC89A
  loc_004CC892: var_1DC = var_150
  loc_004CC898: GoTo loc_004CC8A4
  loc_004CC89A: var_1DC = 0
  loc_004CC8A4: 
  loc_004CC8AA: var_158 = var_BC
  loc_004CC8C6: Unknown_VTable_Call[edx+34h]
  loc_004CC8D8: If var_15C >= 0 Then GoTo loc_004CC8FD
  loc_004CC8FB: GoTo loc_004CC907
  loc_004CC8FD: var_1E0 = 0
  loc_004CC907: 
  loc_004CC90E: call __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CC914: var_A4 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CC91A: var_A0 = var_15C
  loc_004CC945: GoTo loc_004CC9A7
  loc_004CC947: var_4 = &H2B
  loc_004CC950: call __vbaCyI2(00000000h)
  loc_004CC956: var_6C = __vbaCyI2(00000000h)
  loc_004CC959: var_68 = var_B8
  loc_004CC95C: var_4 = &H2D
  loc_004CC965: call __vbaCyI2(00000000h)
  loc_004CC96B: var_74 = __vbaCyI2(00000000h)
  loc_004CC96E: var_70 = var_B8
  loc_004CC971: var_4 = &H2F
  loc_004CC97A: call __vbaCyI2(00000000h)
  loc_004CC980: var_8C = __vbaCyI2(00000000h)
  loc_004CC986: var_88 = var_B8
  loc_004CC98C: var_4 = &H31
  loc_004CC995: call __vbaCyI2(00000000h)
  loc_004CC99B: var_A4 = __vbaCyI2(00000000h)
  loc_004CC9A1: var_A0 = var_B8
  loc_004CC9A7: var_4 = &H35
  loc_004CC9B7: Unknown_VTable_Call[ecx+00000080h]
  loc_004CC9CC: If var_14C >= 0 Then GoTo loc_004CC9F1
  loc_004CC9E9: var_1E4 = var_34
  loc_004CC9EF: GoTo loc_004CC9FB
  loc_004CC9F1: var_1E4 = 0
  loc_004CC9FB: var_4 = &H37
  loc_004CCA09: call __vbaCastObj(00000000h, 00419CBCh, var_34, 00419CCCh, 00000080h, var_34)
  loc_004CCA1A: var_4 = &H3B
  loc_004CCA21: var_94 = "MZê"
  loc_004CCA2B: var_90 = "MZê"
  loc_004CCA35: var_4 = &H3D
  loc_004CCA44: call __vbaR8Cy(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_15C)
  loc_004CCA5A: call __vbaFpCy
  loc_004CCA66: var_98 = __vbaCastObj(00000000h, 00419CBCh, var_34, 00419CCCh, 00000080h, var_34)
  loc_004CCA6C: var_4 = &H41
  loc_004CCA73: var_7C = 0
  loc_004CCA7A: var_78 = 0
  loc_004CCA81: var_4 = &H43
  loc_004CCA90: call __vbaR8Cy(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_15C)
  loc_004CCAA3: call __vbaFpCy
  loc_004CCAAC: var_60 = var_15C
  loc_004CCAAF: var_4 = &H47
  loc_004CCAB6: var_5C = CCCCCCCDh
  loc_004CCABD: var_58 = "MZê"
  loc_004CCAC4: var_4 = &H49
  loc_004CCAD3: call __vbaR8Cy(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_15C)
  loc_004CCAE6: call __vbaFpCy
  loc_004CCAF2: var_80 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CCAF5: var_4 = &H4D
  loc_004CCAFC: var_4C = 0
  loc_004CCB03: var_48 = "MZê"
  loc_004CCB0A: var_4 = &H4F
  loc_004CCB1C: call __vbaR8Cy(var_84, __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h))
  loc_004CCB2F: call __vbaFpCy
  loc_004CCB38: var_50 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CCB3B: var_4 = &H51
  loc_004CCB4B: If __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h) > 0 Then GoTo loc_004CCB73
  loc_004CCB4D: If Not Asm.l_flag Then GoTo loc_004CCB5A
  loc_004CCB58: If var_54 >= 0 Then GoTo loc_004CCB73
  loc_004CCB5A: var_4 = &H52
  loc_004CCB67: var_54 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CCB70: var_50 = var_15C
  loc_004CCB73: var_4 = &H57
  loc_004CCB7A: var_30 = 9999999Ah
  loc_004CCB81: var_2C = "MZê"
  loc_004CCB88: var_4 = &H59
  loc_004CCB9A: call __vbaR8Cy(var_84, __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h))
  loc_004CCBAD: call __vbaFpCy
  loc_004CCBB6: var_40 = var_15C
  loc_004CCBC9: If var_15C > 0 Then GoTo loc_004CCBF1
  loc_004CCBCB: If Not Asm.l_flag Then GoTo loc_004CCBD8
  loc_004CCBD6: If var_44 >= 0 Then GoTo loc_004CCBF1
  loc_004CCBD8: var_4 = &H5C
  loc_004CCBE5: var_44 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CCBEE: var_40 = var_BC
  loc_004CCBF1: var_4 = &H61
  loc_004CCBF8: var_28 = 9999999Ah
  loc_004CCBFF: var_24 = "MZê"
  loc_004CCC06: var_4 = &H63
  loc_004CCC18: call __vbaR8Cy(var_84, __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h))
  loc_004CCC2B: call __vbaFpCy
  loc_004CCC34: var_38 = var_BC
  loc_004CCC37: var_4 = &H65
  loc_004CCC4E: call __vbaCyAdd(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_70, var_3C, var_BC)
  loc_004CCC54: var_74 = __vbaCyAdd(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_70, var_3C, var_BC)
  loc_004CCC57: var_70 = __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h)
  loc_004CCC5A: var_4 = &H67
  loc_004CCC7E: call __vbaStrCy(var_44, var_15C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, "UPDATE Rodadas SET Vl_Linha =")
  loc_004CCCA1: var_AC = Replace(__vbaStrCy(var_44, var_15C, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, "UPDATE Rodadas SET Vl_Linha ="), %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6)
  loc_004CCCCF: ecx = %StkVar2 & var_AC & 4297688
  loc_004CCCF5: var_4 = &H69
  loc_004CCD16: var_AC = 5095572 & "Vl_Bingo ="
  loc_004CCD35: call __vbaStrCy(var_54, __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_AC)
  loc_004CCD43: var_A8 = __vbaStrCy(var_54, __vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_AC)
  loc_004CCD86: ecx = %StkVar2 & Replace(var_A8, %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6) & 4329832
  loc_004CCDB3: var_4 = &H6B
  loc_004CCDD3: var_AC = 4DC094h & "Vl_Acumulado ="
  loc_004CCDF2: call __vbaStrCy(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_70, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_AC)
  loc_004CCE00: var_A8 = __vbaStrCy(__vbaCyVar(9, var_BC, 00419CDCh, 00000034h, var_BC, 9, var_150, 00419D9Ch, 00000028h), var_70, 004193C8h, 004193D0h, 00000001h, FFFFFFFFh, 00000000h, var_AC)
  loc_004CCE43: ecx = %StkVar2 & Replace(var_A8, %StkVar2, %StkVar3, %StkVar4, %StkVar5, %StkVar6) & 4298268
  loc_004CCE70: var_4 = &H6D
  loc_004CCE91: var_A8 = 5095572 & "Where Id_Rodada ="
  loc_004CCE9F: call __vbaStrI4(edx+70h, var_A8)
  loc_004CCEC1: ecx = %StkVar2 & __vbaStrI4(edx+70h, var_A8)
  loc_004CCF00: var_1E8 = &H4DC0A8
  loc_004CCF0A: GoTo loc_004CCF16
  loc_004CCF0C: var_1E8 = &H4DC0A8
  loc_004CCF16: 
  loc_004CCF1E: var_14C = &H4DC0A8
  loc_004CCF24: var_C4 = 80020004h
  loc_004CCF2E: var_CC = 10
  loc_004CCF3E: call __vbaFreeVarg
  loc_004CCF6A: Unknown_VTable_Call[eax+40h]
  loc_004CCF7C: If var_150 >= 0 Then GoTo loc_004CCFA1
  loc_004CCF99: var_1EC = var_150
  loc_004CCF9F: GoTo loc_004CCFAB
  loc_004CCFA1: var_1EC = 0
  loc_004CCFAB: 
  loc_004CCFC3: GoTo loc_004CD213
  loc_004CCFC8: var_4 = &H72
  loc_004CCFDA: var_AC = "CalcValoresPremioGarantidoSemIR_ate_26122001"
  loc_004CCFEB: var_A8 = "frmSorteioRandomico"
  loc_004CCFFF: Proc_004D89D0(var_A8, var_A8, var_AC)
  loc_004CD004: var_164 = Proc_004D89D0(var_A8, var_A8, var_AC)
  loc_004CD029: var_1F0 = Proc_004D89D0(var_A8, var_A8, var_AC)
  loc_004CD036: If Proc_004D89D0(var_A8, var_A8, var_AC) = 0 Then GoTo loc_004CD05C
  loc_004CD03F: If Proc_004D89D0(var_A8, var_A8, var_AC) = 0 Then GoTo loc_004CD1F3
  loc_004CD04C: If Proc_004D89D0(var_A8, var_A8, var_AC) = 0 Then GoTo loc_004CD204
  loc_004CD063: call Err(00418F44h, 00000040h, var_14C, 004DC094h)
  loc_004CD071: Set var_BC = Err(00418F44h, 00000040h, var_14C, 004DC094h)
  loc_004CD07D: var_F4 = 80020004h
  loc_004CD087: var_FC = 10
  loc_004CD091: var_E4 = 80020004h
  loc_004CD09B: var_EC = 10
  loc_004CD0A5: var_D4 = 80020004h
  loc_004CD0AF: var_DC = 10
  loc_004CD0B9: var_C4 = 80020004h
  loc_004CD0C3: var_CC = 10
  loc_004CD0CD: call Err
  loc_004CD0FD: Unknown_VTable_Call[ecx+1Ch]
  loc_004CD10F: If var_150 >= 0 Then GoTo loc_004CD134
  loc_004CD12C: var_1F4 = Err
  loc_004CD132: GoTo loc_004CD13E
  loc_004CD134: var_1F4 = 0
  loc_004CD13E: 
  loc_004CD170: Unknown_VTable_Call[edx+44h]
  loc_004CD182: If var_BC >= 0 Then GoTo loc_004CD1A7
  loc_004CD1A5: GoTo loc_004CD1B1
  loc_004CD1A7: var_1F8 = 0
  loc_004CD1B1: 
  loc_004CD1F1: GoTo loc_004CD213
  loc_004CD1F3: var_4 = &H76
  loc_004CD1FC: Resume
  loc_004CD202: GoTo loc_004CD213
  loc_004CD204: var_4 = &H78
  loc_004CD20D: Resume
  loc_004CD213: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_BC, 004188D4h, 00000044h, var_BC, var_BC, 004188D4h)
  loc_004CD21F: GoTo loc_004CD289
  loc_004CD288: Exit Sub
  loc_004CD289: 
  loc_004CD29E: Exit Sub
End Sub

Public Sub Proc_15_35_4CD2C0
  Dim var_30 As Variant
  loc_004CD2E9: var_14 = &H40B188
  loc_004CD2F0: var_10 = 0
  loc_004CD2F7: var_C = 0
  loc_004CD2FE: var_4 = 1
  loc_004CD305: var_4 = 2
  loc_004CD30E: On Error Resume Next
  loc_004CD334: var_E4 = &H4DCB20
  loc_004CD33E: GoTo loc_004CD34A
  loc_004CD340: var_E4 = &H4DCB20
  loc_004CD34A: 
  loc_004CD352: var_BC = &H4DCB20
  loc_004CD36B: var_30 = Global.Screen
  loc_004CD370: var_C0 = var_30
  loc_004CD37D: If var_30 >= 0 Then GoTo loc_004CD3A2
  loc_004CD3A0: GoTo loc_004CD3AC
  loc_004CD3A2: var_E8 = 0
  loc_004CD3AC: 
  loc_004CD3AF: var_C4 = var_30
  loc_004CD3C6: Me.Top = 1,541428E-44
  loc_004CD3CB: var_C8 = var_30
  loc_004CD3D8: If var_30 >= 0 Then GoTo loc_004CD3FD
  loc_004CD3F5: var_EC = var_30
  loc_004CD3FB: GoTo loc_004CD407
  loc_004CD3FD: var_EC = 0
  loc_004CD407: 
  loc_004CD410: var_4 = 6
  loc_004CD42B: Set var_30 = var_30
  loc_004CD431: var_BC = var_30
  loc_004CD44B: Unknown_VTable_Call[ecx+54h]
  loc_004CD45D: If var_30 >= 0 Then GoTo loc_004CD482
  loc_004CD480: GoTo loc_004CD48C
  loc_004CD482: var_F0 = 0
  loc_004CD48C: 
  loc_004CD495: var_4 = 8
  loc_004CD49C: var_7C = 0
  loc_004CD4A3: var_84 = 11
  loc_004CD4EC: Set var_30 = var_30
  loc_004CD4F3: var_30.AutoSize
  loc_004CD502: var_4 = 10
  loc_004CD513: ecx = "INSERT INTO Rodada_Jogadas (ID_Rodada, Cd_Jogada, Ordem)"
  loc_004CD519: var_4 = 12
  loc_004CD536: var_24 = 4DC094h & "SELECT"
  loc_004CD544: call __vbaStrI4(ecx+70h, var_24, &H4DCB20, 00419F6Ch, 00000054h, &H4DCB20, "Venda de Bilhetes Finalizada !!!", "Venda de Bilhetes Finalizada !!!")
  loc_004CD54F: var_28 = __vbaStrI4(ecx+70h, var_24, &H4DCB20, 00419F6Ch, 00000054h, &H4DCB20, "Venda de Bilhetes Finalizada !!!", "Venda de Bilhetes Finalizada !!!")
  loc_004CD57A: ecx = %StkVar2 & var_28 & ", Cd_Jogada, Ordem"
  loc_004CD597: var_4 = 14
  loc_004CD5B6: ecx = 4DC094h & "From Rodada_Jogadas"
  loc_004CD5BC: var_4 = 16
  loc_004CD5DA: var_24 = 5095572 & "Where ID_Rodada = 0 and Not Cd_Jogada in (Select Cd_Jogada From Rodada_Jogadas Where ID_Rodada ="
  loc_004CD5E8: call __vbaStrI4(edx+70h, var_24)
  loc_004CD61E: ecx = %StkVar2 & __vbaStrI4(edx+70h, var_24) & 4302828
  loc_004CD63B: var_4 = &H12
  loc_004CD65B: var_F4 = &H4DC0A8
  loc_004CD665: GoTo loc_004CD671
  loc_004CD667: var_F4 = &H4DC0A8
  loc_004CD671: 
  loc_004CD679: var_BC = &H4DC0A8
  loc_004CD67F: var_3C = 80020004h
  loc_004CD686: var_44 = 10
  loc_004CD690: call __vbaFreeVarg
  loc_004CD6B6: Unknown_VTable_Call[ecx+40h]
  loc_004CD6C8: If var_30 >= 0 Then GoTo loc_004CD6ED
  loc_004CD6EB: GoTo loc_004CD6F7
  loc_004CD6ED: var_F8 = 0
  loc_004CD6F7: 
  loc_004CD709: var_4 = &H14
  loc_004CD719: frmSorteioRandomico.Proc_15_23_4BF5E0(Me, &H4DCB20, 00418F44h, 00000040h, &H4DCB20)
  loc_004CD71F: var_4 = &H16
  loc_004CD72D: If  Then GoTo loc_004CD73C
  loc_004CD736: If  Then GoTo loc_004CD8AB
  loc_004CD73C: var_4 = &H18
  loc_004CD74D: ecx = "UPDATE Rodada_Config Set Rodada_Config.Vl_Acumulado = Rodadas.Vl_Acumulado"
  loc_004CD753: var_4 = &H1A
  loc_004CD773: ecx = 5095572 & "FROM Rodada_Config, Rodadas"
  loc_004CD779: var_4 = &H1C
  loc_004CD797: var_24 = 5095572 & "WHERE Rodadas.ID_Rodada ="
  loc_004CD7A5: call __vbaStrI4(eax+70h, var_24, 004DC094h, 10, FFFFFFFFh, var_30)
  loc_004CD7C4: ecx = %StkVar2 & __vbaStrI4(eax+70h, var_24, 004DC094h, 10, FFFFFFFFh, var_30)
  loc_004CD7DD: var_4 = &H1E
  loc_004CD7FD: var_FC = &H4DC0A8
  loc_004CD807: GoTo loc_004CD813
  loc_004CD809: var_FC = &H4DC0A8
  loc_004CD813: 
  loc_004CD81B: var_BC = &H4DC0A8
  loc_004CD821: var_3C = 80020004h
  loc_004CD828: var_44 = 10
  loc_004CD832: call __vbaFreeVarg
  loc_004CD858: Unknown_VTable_Call[ecx+40h]
  loc_004CD86A: If var_30 >= 0 Then GoTo loc_004CD88F
  loc_004CD88D: GoTo loc_004CD899
  loc_004CD88F: var_100 = 0
  loc_004CD899: 
  loc_004CD8CB: var_104 = &H4DCB20
  loc_004CD8D5: GoTo loc_004CD8E1
  loc_004CD8D7: var_104 = &H4DCB20
  loc_004CD8E1: 
  loc_004CD8E9: var_BC = &H4DCB20
  loc_004CD902: var_30 = Global.Screen
  loc_004CD907: var_C0 = var_30
  loc_004CD914: If var_30 >= 0 Then GoTo loc_004CD939
  loc_004CD931: var_108 = var_30
  loc_004CD937: GoTo loc_004CD943
  loc_004CD939: var_108 = 0
  loc_004CD943: 
  loc_004CD946: var_C4 = var_30
  loc_004CD95D: Me.Top = 0
  loc_004CD962: var_C8 = var_30
  loc_004CD96F: If var_30 >= 0 Then GoTo loc_004CD994
  loc_004CD98C: var_10C = var_30
  loc_004CD992: GoTo loc_004CD99E
  loc_004CD994: var_10C = 0
  loc_004CD99E: 
  loc_004CD9A7: GoTo loc_004CDBA9
  loc_004CD9AC: var_4 = &H25
  loc_004CD9BB: var_28 = "FinalizarVenda"
  loc_004CD9C9: var_24 = "frmSorteioRandomico"
  loc_004CD9D7: Proc_004D89D0(var_24, var_24, var_28)
  loc_004CD9DC: var_CC = Proc_004D89D0(var_24, var_24, var_28)
  loc_004CD9FB: var_110 = Proc_004D89D0(var_24, var_24, var_28)
  loc_004CDA08: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004CDA2E
  loc_004CDA11: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004CDB89
  loc_004CDA1E: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004CDB9A
  loc_004CDA35: call Err(0041E08Ch, 0000007Ch, &H4DCB20, 00419C7Ch)
  loc_004CDA46: var_C4 = Err(0041E08Ch, 0000007Ch, &H4DCB20, 00419C7Ch)
  loc_004CDA4C: var_6C = 80020004h
  loc_004CDA53: var_74 = 10
  loc_004CDA5A: var_5C = 80020004h
  loc_004CDA61: var_64 = 10
  loc_004CDA68: var_4C = 80020004h
  loc_004CDA6F: var_54 = 10
  loc_004CDA76: var_3C = 80020004h
  loc_004CDA7D: var_44 = 10
  loc_004CDA84: call Err
  loc_004CDA8F: Set var_30 = Err
  loc_004CDA95: var_BC = var_30
  loc_004CDAB1: Me.%x3 = PropBag.ReadProperty(var_B8, %x2)
  loc_004CDAC3: If var_30 >= 0 Then GoTo loc_004CDAE8
  loc_004CDAE6: GoTo loc_004CDAF2
  loc_004CDAE8: var_114 = 0
  loc_004CDAF2: 
  loc_004CDB18: Me = var_B8
  loc_004CDB1D: var_C8 = var_30
  loc_004CDB2A: If var_30 >= 0 Then GoTo loc_004CDB4F
  loc_004CDB47: var_118 = var_30
  loc_004CDB4D: GoTo loc_004CDB59
  loc_004CDB4F: var_118 = 0
  loc_004CDB59: 
  loc_004CDB87: GoTo loc_004CDBA9
  loc_004CDB89: var_4 = &H29
  loc_004CDB92: Resume
  loc_004CDB98: GoTo loc_004CDBA9
  loc_004CDB9A: var_4 = &H2B
  loc_004CDBA3: Resume
  loc_004CDBA9: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_004CDBB4: GoTo loc_004CDBFC
  loc_004CDBFB: Exit Sub
  loc_004CDBFC: 
End Sub

Public Sub Proc_15_36_4CDC20
  Dim var_2C As Me
  loc_004CDC49: var_14 = &H40B2D8
  loc_004CDC50: var_10 = 0
  loc_004CDC57: var_C = 0
  loc_004CDC5E: var_4 = 1
  loc_004CDC65: var_4 = 2
  loc_004CDC6E: On Error Resume Next
  loc_004CDC94: var_E0 = &H4DCB20
  loc_004CDC9E: GoTo loc_004CDCAA
  loc_004CDCA0: var_E0 = &H4DCB20
  loc_004CDCAA: 
  loc_004CDCB2: var_B8 = &H4DCB20
  loc_004CDCCB: var_2C = Global.Screen
  loc_004CDCD0: var_BC = var_2C
  loc_004CDCDD: If var_2C >= 0 Then GoTo loc_004CDD02
  loc_004CDD00: GoTo loc_004CDD0C
  loc_004CDD02: var_E4 = 0
  loc_004CDD0C: 
  loc_004CDD0F: var_C0 = var_2C
  loc_004CDD26: Me.Top = 1,541428E-44
  loc_004CDD2B: var_C4 = var_2C
  loc_004CDD38: If var_2C >= 0 Then GoTo loc_004CDD5D
  loc_004CDD55: var_E8 = var_2C
  loc_004CDD5B: GoTo loc_004CDD67
  loc_004CDD5D: var_E8 = 0
  loc_004CDD67: 
  loc_004CDD70: var_4 = 6
  loc_004CDD8B: Set var_2C = var_2C
  loc_004CDD91: var_B8 = var_2C
  loc_004CDDAB: Unknown_VTable_Call[ecx+54h]
  loc_004CDDBD: If var_2C >= 0 Then GoTo loc_004CDDE2
  loc_004CDDE0: GoTo loc_004CDDEC
  loc_004CDDE2: var_EC = 0
  loc_004CDDEC: 
  loc_004CDDF5: var_4 = 8
  loc_004CDE10: Set var_2C = var_2C
  loc_004CDE16: var_B8 = var_2C
  loc_004CDE2B: Unknown_VTable_Call[ecx+000001C8h]
  loc_004CDE40: If var_2C >= 0 Then GoTo loc_004CDE68
  loc_004CDE66: GoTo loc_004CDE72
  loc_004CDE68: var_F0 = 0
  loc_004CDE72: 
  loc_004CDE7B: var_4 = 10
  loc_004CDE96: var_40 = AchaJogoRodadaAtual(Me)
  loc_004CDE9C: var_B8 = var_40
  loc_004CDEA9: If &H4DCB20 >= 0 Then GoTo loc_004CDECE
  loc_004CDEC6: var_F4 = var_40
  loc_004CDECC: GoTo loc_004CDED8
  loc_004CDECE: var_F4 = 0
  loc_004CDED8: 
  loc_004CDEE0: call Not(var_50, var_40, Me, 0041970Ch, 00000710h, &H4DCB20, 00419F6Ch, 000001C8h, &H4DCB20)
  loc_004CDEED: var_BC = CBool(Not(var_50, var_40, Me, 0041970Ch, 00000710h, &H4DCB20, 00419F6Ch, 000001C8h, &H4DCB20))
  loc_004CDF06: If var_2C = 0 Then GoTo loc_004CDF0A
  loc_004CDF08: GoTo loc_004CDF40
  loc_004CDF0A: var_4 = 16
  loc_004CDF17: var_B4 = eax+70h
  loc_004CDF31: frmSorteioRandomico.Proc_15_37_4CFD50(Me, eax+70h)
  loc_004CDF60: var_F8 = &H4DCB20
  loc_004CDF6A: GoTo loc_004CDF76
  loc_004CDF6C: var_F8 = &H4DCB20
  loc_004CDF76: 
  loc_004CDF7E: var_B8 = &H4DCB20
  loc_004CDF97: var_2C = Global.Screen
  loc_004CDF9C: var_BC = var_2C
  loc_004CDFA9: If var_2C >= 0 Then GoTo loc_004CDFCE
  loc_004CDFC6: var_FC = var_2C
  loc_004CDFCC: GoTo loc_004CDFD8
  loc_004CDFCE: var_FC = 0
  loc_004CDFD8: 
  loc_004CDFDB: var_C0 = var_2C
  loc_004CDFF2: Me.Top = 0
  loc_004CDFF7: var_C4 = var_2C
  loc_004CE004: If var_2C >= 0 Then GoTo loc_004CE029
  loc_004CE021: var_100 = var_2C
  loc_004CE027: GoTo loc_004CE033
  loc_004CE029: var_100 = 0
  loc_004CE033: 
  loc_004CE03C: GoTo loc_004CE23E
  loc_004CE041: var_4 = &H17
  loc_004CE050: var_28 = "IniciarJogo"
  loc_004CE05E: var_24 = "frmSorteioRandomico"
  loc_004CE06C: Proc_004D89D0(var_28, edx, var_24)
  loc_004CE071: var_C8 = Proc_004D89D0(var_28, edx, var_24)
  loc_004CE090: var_104 = Proc_004D89D0(var_28, edx, var_24)
  loc_004CE09D: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004CE0C3
  loc_004CE0A6: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004CE21E
  loc_004CE0B3: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004CE22F
  loc_004CE0CA: call Err(0041E08Ch, 0000007Ch, &H4DCB20, 00419C7Ch)
  loc_004CE0DB: var_C0 = Err(0041E08Ch, 0000007Ch, &H4DCB20, 00419C7Ch)
  loc_004CE0E1: var_68 = 80020004h
  loc_004CE0E8: var_70 = 10
  loc_004CE0EF: var_58 = 80020004h
  loc_004CE0F6: var_60 = 10
  loc_004CE0FD: var_48 = 80020004h
  loc_004CE104: var_50 = 10
  loc_004CE10B: var_38 = 80020004h
  loc_004CE112: var_40 = 10
  loc_004CE119: call Err
  loc_004CE124: Set var_2C = Err
  loc_004CE12A: var_B8 = var_2C
  loc_004CE146: Me.%x3 = PropBag.ReadProperty(%x1 = Me.Left, %x2)
  loc_004CE14B: var_BC = &H4DCB20
  loc_004CE158: If var_2C >= 0 Then GoTo loc_004CE17D
  loc_004CE175: var_108 = var_2C
  loc_004CE17B: GoTo loc_004CE187
  loc_004CE17D: var_108 = 0
  loc_004CE187: 
  loc_004CE1AD: Me = %x1 = Me.Left
  loc_004CE1B2: var_C4 = var_2C
  loc_004CE1BF: If var_2C >= 0 Then GoTo loc_004CE1E4
  loc_004CE1DC: var_10C = var_2C
  loc_004CE1E2: GoTo loc_004CE1EE
  loc_004CE1E4: var_10C = 0
  loc_004CE1EE: 
  loc_004CE21C: GoTo loc_004CE23E
  loc_004CE21E: var_4 = &H1B
  loc_004CE227: Resume
  loc_004CE22D: GoTo loc_004CE23E
  loc_004CE22F: var_4 = &H1D
  loc_004CE238: Resume
  loc_004CE23E: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_2C, 004188D4h, 00000044h, 10, var_2C, 004188D4h)
  loc_004CE249: GoTo loc_004CE28D
  loc_004CE28C: Exit Sub
  loc_004CE28D: 
End Sub

Public Sub Proc_15_37_4CFD50
  loc_004CFD79: var_14 = &H40B610
  loc_004CFD80: var_10 = 0
  loc_004CFD87: var_C = 0
  loc_004CFD8E: var_4 = 1
  loc_004CFD9E: var_4 = 2
  loc_004CFDA7: On Error Resume Next
  loc_004CFDAD: var_4 = 5
  loc_004CFDBA: var_4 = 8
  loc_004CFDC6: call __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_004CFDD7: var_4 = 10
  loc_004CFDE9: Set var_E4 = __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_004CFE0F: var_100 = &H4DC0A8
  loc_004CFE19: GoTo loc_004CFE25
  loc_004CFE1B: var_100 = &H4DC0A8
  loc_004CFE25: 
  loc_004CFE2D: var_90 = &H4DC0A8
  loc_004CFE33: var_98 = 9
  loc_004CFE7B: Unknown_VTable_Call[ecx+2Ch]
  loc_004CFE8D: If var_D0 >= 0 Then GoTo loc_004CFEB2
  loc_004CFEAA: var_104 = var_E4
  loc_004CFEB0: GoTo loc_004CFEBC
  loc_004CFEB2: var_104 = 0
  loc_004CFEBC: var_4 = 14
  loc_004CFED4: Unknown_VTable_Call[eax+000000F0h]
  loc_004CFEE9: If var_D0 >= 0 Then GoTo loc_004CFF11
  loc_004CFF09: var_108 = var_D0
  loc_004CFF0F: GoTo loc_004CFF1B
  loc_004CFF11: var_108 = 0
  loc_004CFF1B: var_4 = 16
  loc_004CFF33: Unknown_VTable_Call[edx+4Ch]
  loc_004CFF45: If var_D0 >= 0 Then GoTo loc_004CFF6A
  loc_004CFF68: GoTo loc_004CFF74
  loc_004CFF6A: var_10C = 0
  loc_004CFF74: var_4 = &H12
  loc_004CFF8C: Unknown_VTable_Call[ecx+5Ch]
  loc_004CFF9E: If var_D0 >= 0 Then GoTo loc_004CFFC3
  loc_004CFFBB: var_110 = var_E4
  loc_004CFFC1: GoTo loc_004CFFCD
  loc_004CFFC3: var_110 = 0
  loc_004CFFDF: call __vbaStrI4(arg_C, "Select StatusRodada From Rodadas Where ID_Rodada =", var_E4, 00419CCCh, 0000005Ch, var_E4, 00000004h, var_E4, 00419CCCh)
  loc_004CFFEA: var_3C = __vbaStrI4(arg_C, "Select StatusRodada From Rodadas Where ID_Rodada =", var_E4, 00419CCCh, 0000005Ch, var_E4, 00000004h, var_E4, 00419CCCh)
  loc_004CFFFC: var_40 = %StkVar2 & var_3C
  loc_004D0012: Unknown_VTable_Call[edx+70h]
  loc_004D0024: If var_D0 >= 0 Then GoTo loc_004D0049
  loc_004D0047: GoTo loc_004D0053
  loc_004D0049: var_114 = 0
  loc_004D0053: 
  loc_004D0066: var_4 = &H16
  loc_004D006D: var_A0 = 80020004h
  loc_004D0077: var_A8 = 10
  loc_004D0081: var_90 = 80020004h
  loc_004D008B: var_98 = 10
  loc_004D0108: Unknown_VTable_Call[eax+000000A0h]
  loc_004D011D: If var_D0 >= 0 Then GoTo loc_004D0145
  loc_004D013D: var_118 = var_D0
  loc_004D0143: GoTo loc_004D014F
  loc_004D0145: var_118 = 0
  loc_004D014F: var_4 = &H18
  loc_004D0156: var_50 = 0
  loc_004D015D: var_58 = 9
  loc_004D0196: Unknown_VTable_Call[edx+2Ch]
  loc_004D01A8: If var_D0 >= 0 Then GoTo loc_004D01CD
  loc_004D01CB: GoTo loc_004D01D7
  loc_004D01CD: var_11C = 0
  loc_004D01D7: 
  loc_004D01E0: var_4 = &H1A
  loc_004D01FA: Unknown_VTable_Call[edx+54h]
  loc_004D020C: If var_D0 >= 0 Then GoTo loc_004D0231
  loc_004D022F: GoTo loc_004D023B
  loc_004D0231: var_120 = 0
  loc_004D023B: 
  loc_004D023E: var_D4 = var_44
  loc_004D0244: var_90 = "StatusRodada"
  loc_004D024E: var_98 = 8
  loc_004D029A: Unknown_VTable_Call[eax+28h]
  loc_004D02AC: If var_D8 >= 0 Then GoTo loc_004D02D1
  loc_004D02C9: var_124 = var_D8
  loc_004D02CF: GoTo loc_004D02DB
  loc_004D02D1: var_124 = 0
  loc_004D02DB: 
  loc_004D02DE: var_DC = var_48
  loc_004D02F7: Unknown_VTable_Call[ecx+34h]
  loc_004D0309: If var_E0 >= 0 Then GoTo loc_004D032E
  loc_004D0326: var_128 = var_48
  loc_004D032C: GoTo loc_004D0338
  loc_004D032E: var_128 = 0
  loc_004D0338: 
  loc_004D033C: Var_Ret_1 = CLng(9)
  loc_004D0364: var_4 = &H1C
  loc_004D0372: If  Then GoTo loc_004D0381
  loc_004D037B: If  Then GoTo loc_004D044D
  loc_004D0388: call Beep(var_48, 00419CDCh, 00000034h, var_48, 9, var_44)
  loc_004D038E: var_4 = &H20
  loc_004D0395: call Beep
  loc_004D039B: var_4 = &H22
  loc_004D03A2: var_80 = 80020004h
  loc_004D03A9: var_88 = 10
  loc_004D03B3: var_70 = 80020004h
  loc_004D03BA: var_78 = 10
  loc_004D03C1: var_A0 = "INFORMAR BOLA SORTEADA"
  loc_004D03CB: var_A8 = 8
  loc_004D03E4: var_90 = "Rodada n„o Iniciada ou Terminada !!!"
  loc_004D03EE: var_98 = 8
  loc_004D0401: ecx = 9
  loc_004D041C: MsgBox 9, 64, 10, 10, 10
  loc_004D0440: var_4 = &H24
  loc_004D044D: var_4 = &H28
  loc_004D045D: Set var_E4 = 0
  loc_004D0463: var_4 = &H2A
  loc_004D046E: var_90 = var_28
  loc_004D0475: var_98 = 11
  loc_004D0488: var_38 = 9
  loc_004D048E: GoTo loc_004D0699
  loc_004D0493: var_4 = &H2D
  loc_004D04A2: var_40 = "VerRodadaJogoValido"
  loc_004D04B0: var_3C = "frmSorteioRandomico"
  loc_004D04BE: Proc_004D89D0(var_3C, var_3C, var_40)
  loc_004D04C3: var_E8 = Proc_004D89D0(var_3C, var_3C, var_40)
  loc_004D04E2: var_12C = Proc_004D89D0(var_3C, var_3C, var_40)
  loc_004D04EF: If Proc_004D89D0(var_3C, var_3C, var_40) = 0 Then GoTo loc_004D0515
  loc_004D04F8: If Proc_004D89D0(var_3C, var_3C, var_40) = 0 Then GoTo loc_004D0679
  loc_004D0505: If Proc_004D89D0(var_3C, var_3C, var_40) = 0 Then GoTo loc_004D068A
  loc_004D051C: call Err(10)
  loc_004D0527: Set var_48 = Err(10)
  loc_004D0533: var_80 = 80020004h
  loc_004D053A: var_88 = 10
  loc_004D0544: var_70 = 80020004h
  loc_004D054B: var_78 = 10
  loc_004D0552: var_60 = 80020004h
  loc_004D0559: var_68 = 10
  loc_004D0560: var_50 = 80020004h
  loc_004D0567: var_58 = 10
  loc_004D056E: call Err
  loc_004D0579: Set var_44 = Err
  loc_004D059B: Unknown_VTable_Call[ecx+1Ch]
  loc_004D05AD: If var_44 >= 0 Then GoTo loc_004D05D2
  loc_004D05CA: var_130 = var_44
  loc_004D05D0: GoTo loc_004D05DC
  loc_004D05D2: var_130 = 0
  loc_004D05DC: 
  loc_004D0605: Unknown_VTable_Call[edx+44h]
  loc_004D0617: If var_48 >= 0 Then GoTo loc_004D063C
  loc_004D063A: GoTo loc_004D0646
  loc_004D063C: var_134 = 0
  loc_004D0646: 
  loc_004D0677: GoTo loc_004D0699
  loc_004D0679: var_4 = &H31
  loc_004D0682: Resume
  loc_004D0688: GoTo loc_004D0699
  loc_004D068A: var_4 = &H33
  loc_004D0693: Resume
  loc_004D0699: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_48, 004188D4h, 00000044h, var_48, var_48, 004188D4h)
  loc_004D06A4: GoTo loc_004D06FE
  loc_004D06A9: eax = 0 And 00000004h
  loc_004D06FD: Exit Sub
  loc_004D06FE: 
End Sub

Public Sub Proc_15_38_4D0750
  Dim var_3C As Variant
  Dim var_40 As Image
  Dim var_48 As Me
  Dim Me As Me
  Dim var_44 As Label
  loc_004D0779: var_14 = &H40B790
  loc_004D0780: var_10 = 0
  loc_004D0787: var_C = 0
  loc_004D078E: var_4 = 1
  loc_004D0795: var_4 = 2
  loc_004D079E: On Error Resume Next
  loc_004D07A4: var_4 = 4
  loc_004D07BF: Set var_3C = Me
  loc_004D07C5: var_F8 = var_3C
  loc_004D07DC: tmrSorteio.Enabled = False
  loc_004D07E1: var_FC = var_3C
  loc_004D07EE: If var_3C >= 0 Then GoTo loc_004D0813
  loc_004D080B: var_130 = var_3C
  loc_004D0811: GoTo loc_004D081D
  loc_004D0813: var_130 = 0
  loc_004D081D: 
  loc_004D0826: var_4 = 6
  loc_004D0837: Me.WindowState = %x1 = Me.WindowState = %x1 + 0001h
  loc_004D084B: var_4 = 8
  loc_004D0872: If var_3C >= 0 Then GoTo loc_004D0880
  loc_004D0874: var_134 = 0
  loc_004D087E: GoTo loc_004D088C
  loc_004D0880: Err.Raise
  loc_004D088C: 
  loc_004D08A4: var_B8 = &H4008
  loc_004D08C0: Proc_004ADD10(var_EC, var_58, &H4008)
  loc_004D08C9: ecx =
  loc_004D08E5: ecx = var_58
  loc_004D08FD: var_4 = 10
  loc_004D0918: Set var_3C = Me
  loc_004D091E: var_F8 = var_3C
  loc_004D092F: call __vbaStrI2(Me.WindowState = %x1, Me, var_58, var_58, &H4008, var_EC, 0000005Ch, Me, Me)
  loc_004D0951: var_38 = __vbaStrI2(Me.WindowState = %x1, Me, var_58, var_58, &H4008, var_EC, 0000005Ch, Me, Me) & "™ bola sorteada"
  loc_004D0967: Unknown_VTable_Call[edx+54h]
  loc_004D0979: If var_3C >= 0 Then GoTo loc_004D099E
  loc_004D099C: GoTo loc_004D09A8
  loc_004D099E: var_138 = 0
  loc_004D09A8: 
  loc_004D09C4: var_4 = 12
  loc_004D09E5: var_100 = var_48
  loc_004D0A04: var_13C = &H4DC16C
  loc_004D0A0E: GoTo loc_004D0A1A
  loc_004D0A10: var_13C = &H4DC16C
  loc_004D0A1A: 
  loc_004D0A3E: var_F8 = eax
  loc_004D0A52: %x1 = frmImgBola.imgBola.Parent = CInt(%x1 = frmImgBola.imgBola.Parent)
  loc_004D0A68: Set var_3C = Me(%x1 = frmImgBola.imgBola.Parent)
  loc_004D0A6D: var_FC = var_3C
  loc_004D0A7A: If var_3C >= 0 Then GoTo loc_004D0A9F
  loc_004D0A97: var_140 = var_3C
  loc_004D0A9D: GoTo loc_004D0AA9
  loc_004D0A9F: var_140 = 0
  loc_004D0AA9: 
  loc_004D0AB2: call __vbaCastObj(var_40, 00421028h, var_3C, 00418AE4h, 00000040h, 00419F6Ch, 00000054h, var_3C, var_38)
  loc_004D0ABD: Set var_44 = __vbaCastObj(var_40, 00421028h, var_3C, 00418AE4h, 00000040h, 00419F6Ch, 00000054h, var_3C, var_38)
  loc_004D0AD3: Unknown_VTable_Call[eax+5Ch]
  loc_004D0AE5: If var_104 >= 0 Then GoTo loc_004D0B0A
  loc_004D0B02: var_144 = var_104
  loc_004D0B08: GoTo loc_004D0B14
  loc_004D0B0A: var_144 = 0
  loc_004D0B14: 
  loc_004D0B2F: var_4 = 14
  loc_004D0B40: %x1 = Me.MousePointer = CInt(4329528)
  loc_004D0B4D: var_B8 = 2
  loc_004D0B57: var_D0 = FFFFFFFFh
  loc_004D0B61: var_D8 = 11
  loc_004D0BE4: Set var_3C = Me
  loc_004D0BEB: Me.QueryInterface
  loc_004D0BFD: var_4 = 16
  loc_004D0C0F: If  Then GoTo loc_004D0D16
  loc_004D0C15: var_4 = &H12
  loc_004D0C30: Set var_3C = Me
  loc_004D0C36: var_F8 = var_3C
  loc_004D0C5A: Me.WindowState = %x1 = lblBolasRecentes.FormatLength
  loc_004D0C5F: var_FC = var_3C
  loc_004D0C6C: If var_3C >= 0 Then GoTo loc_004D0C91
  loc_004D0C89: var_148 = var_3C
  loc_004D0C8F: GoTo loc_004D0C9B
  loc_004D0C91: var_148 = 0
  loc_004D0C9B: 
  loc_004D0C9E: var_100 = var_40
  loc_004D0CBD: Me.Caption = %x1 = Me.MousePointer
  loc_004D0CCF: If var_48 >= 0 Then GoTo loc_004D0CF4
  loc_004D0CEC: var_14C = var_48
  loc_004D0CF2: GoTo loc_004D0CFE
  loc_004D0CF4: var_14C = 0
  loc_004D0CFE: 
  loc_004D0D11: GoTo loc_004D137C
  loc_004D0D16: var_4 = &H16
  loc_004D0D31: Set var_44 = Me
  loc_004D0D37: var_108 = var_44
  loc_004D0D52: 1 = lblBolasRecentes.FormatLength
  loc_004D0D57: var_10C = var_44
  loc_004D0D64: If var_44 >= 0 Then GoTo loc_004D0D89
  loc_004D0D81: var_150 = var_44
  loc_004D0D87: GoTo loc_004D0D93
  loc_004D0D89: var_150 = 0
  loc_004D0D93: 
  loc_004D0D96: var_110 = var_48
  loc_004D0DB0: Set var_3C = Me
  loc_004D0DB6: var_F8 = var_3C
  loc_004D0DD1: 2 = lblBolasRecentes.FormatLength
  loc_004D0DD6: var_FC = var_3C
  loc_004D0DE3: If var_3C >= 0 Then GoTo loc_004D0E08
  loc_004D0E00: var_154 = var_3C
  loc_004D0E06: GoTo loc_004D0E12
  loc_004D0E08: var_154 = 0
  loc_004D0E12: 
  loc_004D0E15: var_100 = var_40
  loc_004D0E2E: var_34 = Me.Caption
  loc_004D0E40: If var_34 >= 0 Then GoTo loc_004D0E65
  loc_004D0E5D: var_158 = var_48
  loc_004D0E63: GoTo loc_004D0E6F
  loc_004D0E65: var_158 = 0
  loc_004D0E6F: 
  loc_004D0E82: Me.Caption = var_34
  loc_004D0E87: var_114 = var_48
  loc_004D0E94: If var_48 >= 0 Then GoTo loc_004D0EB9
  loc_004D0EB1: var_15C = var_48
  loc_004D0EB7: GoTo loc_004D0EC3
  loc_004D0EB9: var_15C = 0
  loc_004D0EC3: 
  loc_004D0EE7: var_4 = &H18
  loc_004D0F02: Set var_44 = Me
  loc_004D0F08: var_108 = var_44
  loc_004D0F23: 2 = lblBolasRecentes.FormatLength
  loc_004D0F28: var_10C = var_44
  loc_004D0F35: If var_44 >= 0 Then GoTo loc_004D0F5A
  loc_004D0F52: var_160 = var_44
  loc_004D0F58: GoTo loc_004D0F64
  loc_004D0F5A: var_160 = 0
  loc_004D0F64: 
  loc_004D0F67: var_110 = var_48
  loc_004D0F81: Set var_3C = var_3C
  loc_004D0F87: var_F8 = var_3C
  loc_004D0FA2: 3 = lblBolasRecentes.FormatLength
  loc_004D0FA7: var_FC = var_3C
  loc_004D0FB4: If var_3C >= 0 Then GoTo loc_004D0FD9
  loc_004D0FD1: var_164 = var_3C
  loc_004D0FD7: GoTo loc_004D0FE3
  loc_004D0FD9: var_164 = 0
  loc_004D0FE3: 
  loc_004D0FE6: var_100 = var_40
  loc_004D0FFF: var_34 = Me.Caption
  loc_004D1004: var_104 = var_34
  loc_004D1011: If var_104 >= 0 Then GoTo loc_004D1036
  loc_004D102E: var_168 = var_104
  loc_004D1034: GoTo loc_004D1040
  loc_004D1036: var_168 = 0
  loc_004D1040: 
  loc_004D1053: Me.Caption = var_34
  loc_004D1058: var_114 = var_48
  loc_004D1065: If var_48 >= 0 Then GoTo loc_004D108A
  loc_004D1082: var_16C = var_48
  loc_004D1088: GoTo loc_004D1094
  loc_004D108A: var_16C = 0
  loc_004D1094: 
  loc_004D10B8: var_4 = &H1A
  loc_004D10D3: Set var_44 = var_44
  loc_004D10D9: var_108 = var_44
  loc_004D10F4: 3 = lblBolasRecentes.FormatLength
  loc_004D10F9: var_10C = var_44
  loc_004D1106: If var_44 >= 0 Then GoTo loc_004D112B
  loc_004D1123: var_170 = var_44
  loc_004D1129: GoTo loc_004D1135
  loc_004D112B: var_170 = 0
  loc_004D1135: 
  loc_004D1138: var_110 = var_48
  loc_004D1152: Set var_3C = Me
  loc_004D1158: var_F8 = var_3C
  loc_004D1173: 4 = lblBolasRecentes.FormatLength
  loc_004D1178: var_FC = var_3C
  loc_004D1185: If var_3C >= 0 Then GoTo loc_004D11AA
  loc_004D11A2: var_174 = var_3C
  loc_004D11A8: GoTo loc_004D11B4
  loc_004D11AA: var_174 = 0
  loc_004D11B4: 
  loc_004D11B7: var_100 = var_40
  loc_004D11D0: var_34 = Me.Caption
  loc_004D11E2: If var_34 >= 0 Then GoTo loc_004D1207
  loc_004D11FF: var_178 = var_34
  loc_004D1205: GoTo loc_004D1211
  loc_004D1207: var_178 = 0
  loc_004D1211: 
  loc_004D1224: Me.Caption = var_34
  loc_004D1229: var_114 = var_48
  loc_004D1236: If var_48 >= 0 Then GoTo loc_004D125B
  loc_004D1253: var_17C = var_48
  loc_004D1259: GoTo loc_004D1265
  loc_004D125B: var_17C = 0
  loc_004D1265: 
  loc_004D1289: var_4 = &H1C
  loc_004D12A4: Set var_3C = Me
  loc_004D12AA: var_F8 = var_3C
  loc_004D12C5: 4 = lblBolasRecentes.FormatLength
  loc_004D12CA: var_FC = var_3C
  loc_004D12D7: If var_3C >= 0 Then GoTo loc_004D12FC
  loc_004D12F4: var_180 = var_3C
  loc_004D12FA: GoTo loc_004D1306
  loc_004D12FC: var_180 = 0
  loc_004D1306: 
  loc_004D1309: var_100 = var_40
  loc_004D1328: Me.Caption = %x1 = Me.MousePointer
  loc_004D132D: var_104 = var_48
  loc_004D133A: If var_104 >= 0 Then GoTo loc_004D135F
  loc_004D1357: var_184 = var_104
  loc_004D135D: GoTo loc_004D1369
  loc_004D135F: var_184 = 0
  loc_004D1369: 
  loc_004D137C: var_4 = &H21
  loc_004D1396: %x1 = Me.MousePointer = CInt(4300652)
  loc_004D139E: call __vbaUI1I2(00000054h, 00418AE4h, 00000040h, var_40)
  loc_004D13A4: var_EC = __vbaUI1I2(00000054h, 00418AE4h, 00000040h, var_40)
  loc_004D13CF: Proc_0049EF10(var_F0, Me, __vbaUI1I2(00000054h, 00418AE4h, 00000040h, var_40))
  loc_004D13E8: frmSorteioRandomico.Proc_15_41_4D38A0(Me, var_24, Me, __vbaUI1I2(00000054h, 00418AE4h, 00000040h, var_40), var_F0)
  loc_004D13EE: var_4 = &H25
  loc_004D13F5: DoEvents
  loc_004D13FB: var_4 = &H27
  loc_004D1416: Set var_3C = Me
  loc_004D141C: var_F8 = var_3C
  loc_004D1426: Proc_00486EA0(var_3C, var_30, var_3C)
  loc_004D1430: var_34 = Proc_00486EA0(var_3C, var_30, var_3C)
  loc_004D1446: Unknown_VTable_Call[ecx+54h]
  loc_004D1458: If var_3C >= 0 Then GoTo loc_004D147D
  loc_004D1475: var_188 = var_3C
  loc_004D147B: GoTo loc_004D1487
  loc_004D147D: var_188 = 0
  loc_004D1487: 
  loc_004D1499: var_4 = &H29
  loc_004D14B4: Set var_3C = var_3C
  loc_004D14BA: var_F8 = var_3C
  loc_004D14CF: Unknown_VTable_Call[ecx+000001C8h]
  loc_004D14E4: If var_3C >= 0 Then GoTo loc_004D150C
  loc_004D1504: var_18C = var_3C
  loc_004D150A: GoTo loc_004D1516
  loc_004D150C: var_18C = 0
  loc_004D1516: 
  loc_004D151F: var_4 = &H2B
  loc_004D152A: Proc_00486EA0(var_3C, var_30, var_3C)
  loc_004D152F: var_50 = Proc_00486EA0(var_3C, var_30, var_3C)
  loc_004D1532: var_58 = 8
  loc_004D1541: var_68 = Ucase(8)
  loc_004D155B: Set var_3C = var_3C
  loc_004D1561: var_F8 = var_3C
  loc_004D1567: var_C0 = &H418F58
  loc_004D1571: var_C8 = 8
  loc_004D1592: call __vbaStrI2(var_28, Me, var_30, var_3C, 00419F6Ch, 000001C8h, var_3C, Me, Me)
  loc_004D15AF: var_70 = __vbaStrI2(var_28, Me, var_30, var_3C, 00419F6Ch, 000001C8h, var_3C, Me, Me) & "para bater o prÍmio"
  loc_004D15B2: var_78 = 8
  loc_004D15C0: setnle cl
  loc_004D15CC: var_B8 = 11
  loc_004D1612: var_38 = CStr(IIf(&H4008, 8 & "", 8))
  loc_004D1628: Unknown_VTable_Call[edx+54h]
  loc_004D163A: If var_3C >= 0 Then GoTo loc_004D165F
  loc_004D165D: GoTo loc_004D1669
  loc_004D165F: var_190 = 0
  loc_004D1669: 
  loc_004D16B8: var_4 = &H2D
  loc_004D16D3: Set var_3C = Me
  loc_004D16D9: var_F8 = var_3C
  loc_004D16EE: Unknown_VTable_Call[edx+000001C8h]
  loc_004D1703: If var_3C >= 0 Then GoTo loc_004D172B
  loc_004D1729: GoTo loc_004D1735
  loc_004D172B: var_194 = 0
  loc_004D1735: 
  loc_004D173E: var_4 = &H2F
  loc_004D174B: If word ptr var_2C <> 0 Then GoTo loc_004D17D5
  loc_004D1751: var_4 = &H31
  loc_004D176C: Set var_3C = Me
  loc_004D1772: var_F8 = var_3C
  loc_004D1789: tmrSorteio.Enabled = True
  loc_004D178E: var_FC = var_3C
  loc_004D179B: If var_3C >= 0 Then GoTo loc_004D17C0
  loc_004D17B8: var_198 = var_3C
  loc_004D17BE: GoTo loc_004D17CA
  loc_004D17C0: var_198 = 0
  loc_004D17CA: 
  loc_004D17D3: GoTo loc_004D17EB
  loc_004D17D5: var_4 = &H39
  loc_004D17E5: frmSorteioRandomico.Proc_15_40_4D1D50(Me, 0042050Ch, 0000005Ch, Me)
  loc_004D17EB: GoTo loc_004D19F6
  loc_004D17F0: var_4 = &H3E
  loc_004D17FF: var_38 = "SortearBola"
  loc_004D180D: var_34 = "frmSorteioRandomico"
  loc_004D181B: Proc_004D89D0(var_34, var_34, var_38)
  loc_004D1820: var_118 = Proc_004D89D0(var_34, var_34, var_38)
  loc_004D183F: var_19C = Proc_004D89D0(var_34, var_34, var_38)
  loc_004D184C: If Proc_004D89D0(var_34, var_34, var_38) = 0 Then GoTo loc_004D1872
  loc_004D1855: If Proc_004D89D0(var_34, var_34, var_38) = 0 Then GoTo loc_004D19D6
  loc_004D1862: If Proc_004D89D0(var_34, var_34, var_38) = 0 Then GoTo loc_004D19E7
  loc_004D1879: call Err(00419F6Ch, 000001C8h, var_3C)
  loc_004D188A: var_100 = Err(00419F6Ch, 000001C8h, var_3C)
  loc_004D1890: var_80 = 80020004h
  loc_004D1897: var_88 = 10
  loc_004D18A1: var_70 = 80020004h
  loc_004D18A8: var_78 = 10
  loc_004D18AF: var_60 = 80020004h
  loc_004D18B6: var_68 = 10
  loc_004D18BD: var_50 = 80020004h
  loc_004D18C4: var_58 = 10
  loc_004D18CB: call Err
  loc_004D18D6: Set var_3C = Err
  loc_004D18DC: var_F8 = var_3C
  loc_004D18F8: Me.%x3 = PropBag.ReadProperty(var_F4, %x2)
  loc_004D18FD: var_FC = var_3C
  loc_004D190A: If var_3C >= 0 Then GoTo loc_004D192F
  loc_004D1927: var_1A0 = var_3C
  loc_004D192D: GoTo loc_004D1939
  loc_004D192F: var_1A0 = 0
  loc_004D1939: 
  loc_004D1962: Me = var_F4
  loc_004D1974: If var_48 >= 0 Then GoTo loc_004D1999
  loc_004D1991: var_1A4 = var_48
  loc_004D1997: GoTo loc_004D19A3
  loc_004D1999: var_1A4 = 0
  loc_004D19A3: 
  loc_004D19D4: GoTo loc_004D19F6
  loc_004D19D6: var_4 = &H42
  loc_004D19DF: Resume
  loc_004D19E5: GoTo loc_004D19F6
  loc_004D19E7: var_4 = &H44
  loc_004D19F0: Resume
  loc_004D19F6: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_48, 004188D4h, 00000044h, 8, var_48, 004188D4h)
  loc_004D1A01: GoTo loc_004D1A5E
  loc_004D1A5D: Exit Sub
  loc_004D1A5E: 
  loc_004D1A67: Exit Sub
End Sub

Public Sub Proc_15_39_4D1A90
  Dim var_2C As Me
  Dim var_30 As Me
  loc_004D1AB9: var_14 = &H40B970
  loc_004D1AC0: var_10 = 0
  loc_004D1AC7: var_C = 0
  loc_004D1ACE: var_4 = 1
  loc_004D1AD5: var_4 = 2
  loc_004D1ADE: On Error Resume Next
  loc_004D1AE4: GoTo loc_004D1CE6
  loc_004D1AE9: var_4 = 5
  loc_004D1AF8: var_28 = "SortearBolaOLD"
  loc_004D1B06: var_24 = "frmSorteioRandomico"
  loc_004D1B14: Proc_004D89D0(var_28, edx, var_24)
  loc_004D1B19: var_C8 = Proc_004D89D0(var_28, edx, var_24)
  loc_004D1B38: var_E0 = Proc_004D89D0(var_28, edx, var_24)
  loc_004D1B45: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004D1B6B
  loc_004D1B4E: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004D1CC6
  loc_004D1B5B: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004D1CD7
  loc_004D1B72: call Err(00000001h, edi, esi, ebx)
  loc_004D1B7D: Set var_30 = Err(00000001h, edi, esi, ebx)
  loc_004D1B83: var_C0 = var_30
  loc_004D1B89: var_68 = 80020004h
  loc_004D1B90: var_70 = 10
  loc_004D1B97: var_58 = 80020004h
  loc_004D1B9E: var_60 = 10
  loc_004D1BA5: var_48 = 80020004h
  loc_004D1BAC: var_50 = 10
  loc_004D1BB3: var_38 = 80020004h
  loc_004D1BBA: var_40 = 10
  loc_004D1BC1: call Err
  loc_004D1BCC: Set var_2C = Err
  loc_004D1BD2: var_B8 = var_2C
  loc_004D1BEE: var_2C.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_004D1BF3: var_BC = var_2C.%x3
  loc_004D1C00: If var_2C.%x3 >= 0 Then GoTo loc_004D1C25
  loc_004D1C1D: var_E4 = var_2C.%x3
  loc_004D1C23: GoTo loc_004D1C2F
  loc_004D1C25: var_E4 = 0
  loc_004D1C2F: 
  loc_004D1C55: Me = var_B4
  loc_004D1C5A: var_C4 = var_30
  loc_004D1C67: If var_30 >= 0 Then GoTo loc_004D1C8C
  loc_004D1C84: var_E8 = var_30
  loc_004D1C8A: GoTo loc_004D1C96
  loc_004D1C8C: var_E8 = 0
  loc_004D1C96: 
  loc_004D1CC4: GoTo loc_004D1CE6
  loc_004D1CC6: var_4 = 9
  loc_004D1CCF: Resume
  loc_004D1CD5: GoTo loc_004D1CE6
  loc_004D1CD7: var_4 = 11
  loc_004D1CE0: Resume
  loc_004D1CE6: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_004D1CF1: GoTo loc_004D1D35
  loc_004D1D34: Exit Sub
  loc_004D1D35: 
End Sub

Public Sub Proc_15_40_4D1D50
  Dim var_60 As Variant
  loc_004D1D79: var_14 = &H40B9D8
  loc_004D1D80: var_10 = 0
  loc_004D1D87: var_C = 0
  loc_004D1D8E: var_4 = 1
  loc_004D1D95: var_4 = 2
  loc_004D1D9E: On Error Resume Next
  loc_004D1DA4: var_4 = 4
  loc_004D1DC5: var_14C = Me
  loc_004D1DDF: Unknown_VTable_Call[edx+54h]
  loc_004D1DF1: If var_150 >= 0 Then GoTo loc_004D1E16
  loc_004D1E14: GoTo loc_004D1E20
  loc_004D1E16: var_188 = 0
  loc_004D1E20: 
  loc_004D1E29: var_4 = 6
  loc_004D1E4A: var_14C = Me
  loc_004D1E5F: Unknown_VTable_Call[edx+000001C8h]
  loc_004D1E74: If var_150 >= 0 Then GoTo loc_004D1E9C
  loc_004D1E9A: GoTo loc_004D1EA6
  loc_004D1E9C: var_18C = 0
  loc_004D1EA6: 
  loc_004D1EAF: var_4 = 8
  loc_004D1ECA: Set var_60 = Me
  loc_004D1ED0: var_14C = var_60
  loc_004D1EE7: tmrSorteio.Enabled = False
  loc_004D1EEC: var_150 = var_60
  loc_004D1EF9: If var_150 >= 0 Then GoTo loc_004D1F1E
  loc_004D1F16: var_190 = var_60
  loc_004D1F1C: GoTo loc_004D1F28
  loc_004D1F1E: var_190 = 0
  loc_004D1F28: 
  loc_004D1F31: var_4 = 10
  loc_004D1F3F: Proc_004A3EE0(Me, var_150, var_60)
  loc_004D1F50: call __vbaNew(0041A6ECh, Me, var_60, 0042050Ch, 0000005Ch, Me, var_60, 00419F6Ch, 000001C8h)
  loc_004D1F73: Set var_160 = __vbaNew(0041A6ECh, Me, var_60, 0042050Ch, 0000005Ch, Me, var_60, 00419F6Ch, 000001C8h)
  loc_004D1F99: var_194 = &H4DC0A8
  loc_004D1FA3: GoTo loc_004D1FAF
  loc_004D1FA5: var_194 = &H4DC0A8
  loc_004D1FAF: 
  loc_004D1FB7: var_EC = &H4DC0A8
  loc_004D1FBD: var_F4 = 9
  loc_004D2005: Unknown_VTable_Call[ecx+2Ch]
  loc_004D2017: If var_60 >= 0 Then GoTo loc_004D203C
  loc_004D2034: var_198 = var_160
  loc_004D203A: GoTo loc_004D2046
  loc_004D203C: var_198 = 0
  loc_004D2046: var_4 = &H13
  loc_004D205E: Unknown_VTable_Call[eax+000000F0h]
  loc_004D2073: If var_60 >= 0 Then GoTo loc_004D209B
  loc_004D2093: var_19C = var_60
  loc_004D2099: GoTo loc_004D20A5
  loc_004D209B: var_19C = 0
  loc_004D20A5: var_4 = &H15
  loc_004D20BD: Unknown_VTable_Call[edx+4Ch]
  loc_004D20CF: If var_60 >= 0 Then GoTo loc_004D20F4
  loc_004D20F2: GoTo loc_004D20FE
  loc_004D20F4: var_1A0 = 0
  loc_004D20FE: var_4 = &H17
  loc_004D2116: Unknown_VTable_Call[ecx+5Ch]
  loc_004D2128: If var_60 >= 0 Then GoTo loc_004D214D
  loc_004D2145: var_1A4 = var_160
  loc_004D214B: GoTo loc_004D2157
  loc_004D214D: var_1A4 = 0
  loc_004D2157: var_4 = &H19
  loc_004D2173: var_4C = "select Jog.Cd_Jogador, Jog.Apelido, Jog.EMail, Jog.FormatoEMail," & "Gan.Cd_Jogada, Gan.Vl_Premio, EMail_FromName, EMail_FromAddress, EMail_RemoteHost"
  loc_004D218A: var_50 = var_4C & "From GanhadoresRodada Gan left join Jogador Jog on Jog.Cd_Jogador = Gan.Cd_Jogador left join CadFranquia on CadFranquia.Cd_Franquia = Jog.Cd_Franquia"
  loc_004D21A1: var_54 = var_50 & "Where ID_Rodada ="
  loc_004D21AF: call __vbaStrI4(edx+70h, var_54, var_160, 00419CCCh, 0000005Ch, var_160, 00000004h, var_160, 00419CCCh)
  loc_004D21CC: var_5C = %StkVar2 & __vbaStrI4(edx+70h, var_54, var_160, 00419CCCh, 0000005Ch, var_160, 00000004h, var_160, 00419CCCh)
  loc_004D21E2: Unknown_VTable_Call[edx+70h]
  loc_004D21F4: If var_60 >= 0 Then GoTo loc_004D2219
  loc_004D2217: GoTo loc_004D2223
  loc_004D2219: var_1A8 = 0
  loc_004D2223: 
  loc_004D2242: var_4 = &H1B
  loc_004D2249: var_FC = 80020004h
  loc_004D2253: var_104 = 10
  loc_004D225D: var_EC = 80020004h
  loc_004D2267: var_F4 = 10
  loc_004D22E4: Unknown_VTable_Call[eax+000000A0h]
  loc_004D22F9: If var_60 >= 0 Then GoTo loc_004D2321
  loc_004D2319: var_1AC = var_60
  loc_004D231F: GoTo loc_004D232B
  loc_004D2321: var_1AC = 0
  loc_004D232B: var_4 = &H1D
  loc_004D2332: var_6C = 0
  loc_004D2339: var_74 = 9
  loc_004D2372: Unknown_VTable_Call[edx+2Ch]
  loc_004D2384: If var_60 >= 0 Then GoTo loc_004D23A9
  loc_004D23A7: GoTo loc_004D23B3
  loc_004D23A9: var_1B0 = 0
  loc_004D23B3: 
  loc_004D23BC: var_4 = &H21
  loc_004D23D9: Unknown_VTable_Call[edx+50h]
  loc_004D23EB: If var_60 >= 0 Then GoTo loc_004D2410
  loc_004D240E: GoTo loc_004D241A
  loc_004D2410: var_1B4 = 0
  loc_004D241A: 
  loc_004D2423: If word ptr var_138 <> 0 Then GoTo loc_004D2911
  loc_004D2429: var_4 = &H23
  loc_004D2443: Unknown_VTable_Call[eax+54h]
  loc_004D2455: If var_60 >= 0 Then GoTo loc_004D247A
  loc_004D2472: var_1B8 = var_60
  loc_004D2478: GoTo loc_004D2484
  loc_004D247A: var_1B8 = 0
  loc_004D2484: 
  loc_004D248D: var_EC = "Vl_Premio"
  loc_004D2497: var_F4 = 8
  loc_004D24E3: Unknown_VTable_Call[ecx+28h]
  loc_004D24F5: If var_154 >= 0 Then GoTo loc_004D251A
  loc_004D2512: var_1BC = var_60
  loc_004D2518: GoTo loc_004D2524
  loc_004D251A: var_1BC = 0
  loc_004D2524: var_FC = "#0.00"
  loc_004D252E: var_104 = 8
  loc_004D254D: var_17C = var_64
  loc_004D2553: var_64 = 0
  loc_004D2563: var_74 = 9
  loc_004D25A6: var_4C = CStr(Format(9, 10))
  loc_004D2609: var_4 = &H25
  loc_004D261F: var_7C = "UPDATE Jogador SET Premios = Premios +" & Replace(var_4C, 4297672, 4297680, 1, -1, 0) & "WHERE Cd_Jogador ="
  loc_004D2622: var_84 = 8
  loc_004D263F: Unknown_VTable_Call[edx+54h]
  loc_004D2651: If var_60 >= 0 Then GoTo loc_004D2676
  loc_004D2674: GoTo loc_004D2680
  loc_004D2676: var_1C0 = 0
  loc_004D2680: 
  loc_004D2683: var_150 = var_60
  loc_004D2689: var_EC = "Cd_Jogador"
  loc_004D2693: var_F4 = 8
  loc_004D26DF: Unknown_VTable_Call[eax+28h]
  loc_004D26F1: If var_154 >= 0 Then GoTo loc_004D2716
  loc_004D270E: var_1C4 = var_154
  loc_004D2714: GoTo loc_004D2720
  loc_004D2716: var_1C4 = 0
  loc_004D2720: 
  loc_004D273C: Unknown_VTable_Call[ecx+34h]
  loc_004D274E: If var_15C >= 0 Then GoTo loc_004D2773
  loc_004D276B: var_1C8 = var_158
  loc_004D2771: GoTo loc_004D277D
  loc_004D2773: var_1C8 = 0
  loc_004D277D: 
  loc_004D278F: var_94 = 8 & var_158
  loc_004D2796: var_94 = 8
  loc_004D27A1: var_3C = var_94
  loc_004D27F7: var_1CC = &H4DC0A8
  loc_004D2801: GoTo loc_004D280D
  loc_004D2803: var_1CC = &H4DC0A8
  loc_004D280D: 
  loc_004D2815: var_14C = &H4DC0A8
  loc_004D281B: var_6C = 80020004h
  loc_004D2822: var_74 = 10
  loc_004D282C: call __vbaFreeVarg(var_94, var_158, 00419CDCh, 00000034h, var_158, 00419CDCh, 00419CDCh, 00419CDCh)
  loc_004D284F: Unknown_VTable_Call[ecx+40h]
  loc_004D2861: If var_150 >= 0 Then GoTo loc_004D2886
  loc_004D287E: var_1D0 = var_60
  loc_004D2884: GoTo loc_004D2890
  loc_004D2886: var_1D0 = 0
  loc_004D2890: 
  loc_004D28A2: var_4 = &H29
  loc_004D28A9: DoEvents
  loc_004D28AF: var_4 = &H2B
  loc_004D28C5: Unknown_VTable_Call[eax+00000090h]
  loc_004D28DA: If var_60 >= 0 Then GoTo loc_004D2902
  loc_004D28FA: var_1D4 = var_60
  loc_004D2900: GoTo loc_004D290C
  loc_004D2902: var_1D4 = 0
  loc_004D290C: GoTo loc_004D23BC
  loc_004D2911: var_4 = &H2F
  loc_004D2927: Unknown_VTable_Call[edx+00000080h]
  loc_004D293C: If var_60 >= 0 Then GoTo loc_004D2964
  loc_004D2962: GoTo loc_004D296E
  loc_004D2964: var_1D8 = 0
  loc_004D296E: var_4 = &H31
  loc_004D297B: call __vbaVarSetObjAddref(var_30, 00000000h, var_160, 00419CCCh, 00000080h, var_160, 00419CCCh, 00000090h, var_160)
  loc_004D2981: var_4 = &H33
  loc_004D2991: Set var_160 = 0
  loc_004D2997: var_4 = &H35
  loc_004D29B6: Set var_60 = var_60
  loc_004D29C1: SSCheck.MousePointer
  loc_004D29CB: Var_Ret_1 = CLng(9)
  loc_004D29D9: var_14C = Var_Ret_1
  loc_004D29FB: If var_60 = 0 Then GoTo loc_004D2C6E
  loc_004D2A01: var_4 = &H37
  loc_004D2A21: Unknown_VTable_Call[edx+4Ch]
  loc_004D2A33: If var_60 >= 0 Then GoTo loc_004D2A5B
  loc_004D2A59: GoTo loc_004D2A65
  loc_004D2A5B: var_1DC = 0
  loc_004D2A65: 
  loc_004D2A6E: var_EC = "ID_Rodada"
  loc_004D2A78: var_F4 = 8
  loc_004D2AC4: Unknown_VTable_Call[eax+30h]
  loc_004D2AD6: If var_154 >= 0 Then GoTo loc_004D2AFB
  loc_004D2AF3: var_1E0 = var_154
  loc_004D2AF9: GoTo loc_004D2B05
  loc_004D2AFB: var_1E0 = 0
  loc_004D2B05: 
  loc_004D2B14: var_FC = edx+70h
  loc_004D2B1A: var_104 = 3
  loc_004D2B62: Unknown_VTable_Call[edx+2Ch]
  loc_004D2B74: If var_15C >= 0 Then GoTo loc_004D2B99
  loc_004D2B97: GoTo loc_004D2BA3
  loc_004D2B99: var_1E4 = 0
  loc_004D2BA3: 
  loc_004D2BB6: var_4 = &H39
  loc_004D2BBD: var_7C = 80020004h
  loc_004D2BC4: var_84 = 10
  loc_004D2BCE: var_6C = 80020004h
  loc_004D2BD5: var_74 = 10
  loc_004D2BDF: call __vbaFreeVarg(var_158, 0041C530h, 0000002Ch, var_158, var_60, 0041C520h)
  loc_004D2C0B: Unknown_VTable_Call[ecx+44h]
  loc_004D2C1D: If var_60 >= 0 Then GoTo loc_004D2C45
  loc_004D2C3D: var_1E8 = edx+000000B4h
  loc_004D2C43: GoTo loc_004D2C4F
  loc_004D2C45: var_1E8 = 0
  loc_004D2C4F: 
  loc_004D2C6E: var_4 = &H3F
  loc_004D2C7E: var_4 = &H41
  loc_004D2C8E: var_4 = &H44
  loc_004D2CA4: Proc_00487650(var_38, Me, var_44)
  loc_004D2CAE: If Proc_00487650(var_38, Me, var_44) = 0 Then GoTo loc_004D32D2
  loc_004D2CB4: var_4 = &H46
  loc_004D2CC4: Call frmSorteioRandomico.)
  loc_004D2CD7: If var_60 >= 0 Then GoTo loc_004D2CFC
  loc_004D2CFA: GoTo loc_004D2D06
  loc_004D2CFC: var_1EC = 0
  loc_004D2D0D: call Beep(Me, 0041970Ch, 00000730h, Me, var_44, var_38, 8, Me.WindowState = %x1)
  loc_004D2D13: var_4 = &H4A
  loc_004D2D34: var_14C = Me
  loc_004D2D4D: Unknown_VTable_Call[eax+50h]
  loc_004D2D5F: If Me >= 0 Then GoTo loc_004D2D84
  loc_004D2D7C: var_1F0 = var_150
  loc_004D2D82: GoTo loc_004D2D8E
  loc_004D2D84: var_1F0 = 0
  loc_004D2D8E: 
  loc_004D2D91: var_180 = var_4C
  loc_004D2D97: var_4C = 0
  loc_004D2DA7: var_74 = 8
  loc_004D2DB9: 8 = Trim(9)
  loc_004D2DBF: var_EC = &H418F58
  loc_004D2DC9: var_F4 = &H8008
  loc_004D2DE1: Var_Ret_2 = (8 <> 9)
  loc_004D2DE7: var_154 = Var_Ret_2
  loc_004D2E16: If word ptr var_154 = 0 Then GoTo loc_004D2F93
  loc_004D2E37: Set 0 = Me
  loc_004D2E5D: var_14C = var_60
  loc_004D2E76: Unknown_VTable_Call[edx+50h]
  loc_004D2E88: If var_150 >= 0 Then GoTo loc_004D2EAD
  loc_004D2EAB: GoTo loc_004D2EB7
  loc_004D2EAD: var_1F4 = 0
  loc_004D2EB7: 
  loc_004D2EC0: var_4C = 0
  loc_004D2ECD: var_7C = var_184
  loc_004D2ED0: var_84 = 8
  loc_004D2EE0: 9 = Chr(13)
  loc_004D2F03: var_50 = CStr(8 & var_184)
  loc_004D2F19: Unknown_VTable_Call[edx+54h]
  loc_004D2F2B: If var_158 >= 0 Then GoTo loc_004D2F50
  loc_004D2F4E: GoTo loc_004D2F5A
  loc_004D2F50: var_1F8 = 0
  loc_004D2F5A: 
  loc_004D2FAE: Set 0 = 0
  loc_004D2FB4: var_154 = 0
  loc_004D2FD4: var_14C = Me
  loc_004D2FED: Unknown_VTable_Call[eax+50h]
  loc_004D2FFF: If var_150 >= 0 Then GoTo loc_004D3024
  loc_004D301C: var_1FC = var_150
  loc_004D3022: GoTo loc_004D302E
  loc_004D3024: var_1FC = 0
  loc_004D302E: 
  loc_004D306A: var_8C = 0 & "Pausa das Rodadas efetuada por:" & var_44 & "‡s"
  loc_004D3070: var_94 = 8
  loc_004D307A: var_FC = "hh:mm"
  loc_004D3084: var_104 = 8
  loc_004D3097: ecx = 10
  loc_004D30A0: var_EC = var_38
  loc_004D30A6: var_F4 = &H4007
  loc_004D30C6: 8 = Format(9, 9)
  loc_004D30CC: var_10C = "de"
  loc_004D30D6: var_114 = 8
  loc_004D30E0: var_12C = "dd/mm"
  loc_004D30EA: var_134 = 8
  loc_004D3109: var_11C = var_38
  loc_004D310F: var_124 = &H4007
  loc_004D3132: var_D4 = Format(&H4007, 8)
  loc_004D3182: var_58 = CStr(8 & var_38 & var_38 & var_38)
  loc_004D3198: Unknown_VTable_Call[edx+54h]
  loc_004D31AA: If var_158 >= 0 Then GoTo loc_004D31CF
  loc_004D31CD: GoTo loc_004D31D9
  loc_004D31CF: var_200 = 0
  loc_004D31D9: 
  loc_004D3247: var_4 = &H50
  loc_004D3262: Set var_60 = var_60
  loc_004D3268: var_14C = var_60
  loc_004D327D: Unknown_VTable_Call[ecx+000001C8h]
  loc_004D3292: If var_150 >= 0 Then GoTo loc_004D32BA
  loc_004D32B2: var_204 = var_60
  loc_004D32B8: GoTo loc_004D32C4
  loc_004D32BA: var_204 = 0
  loc_004D32C4: 
  loc_004D32CD: GoTo loc_004D33DD
  loc_004D32D2: var_4 = &H54
  loc_004D32ED: Set var_60 = var_60
  loc_004D32F3: var_14C = var_60
  loc_004D330D: Unknown_VTable_Call[ecx+54h]
  loc_004D331F: If var_150 >= 0 Then GoTo loc_004D3344
  loc_004D333C: var_208 = var_60
  loc_004D3342: GoTo loc_004D334E
  loc_004D3344: var_208 = 0
  loc_004D334E: 
  loc_004D3357: var_4 = &H56
  loc_004D3372: Set var_60 = var_60
  loc_004D3378: var_14C = var_60
  loc_004D338D: Unknown_VTable_Call[ecx+000001C8h]
  loc_004D33A2: If var_150 >= 0 Then GoTo loc_004D33CA
  loc_004D33C2: var_20C = var_60
  loc_004D33C8: GoTo loc_004D33D4
  loc_004D33CA: var_20C = 0
  loc_004D33D4: 
  loc_004D33DD: var_4 = &H5A
  loc_004D33ED: If word ptr [edx+6Ch] <> 0 Then GoTo loc_004D3525
  loc_004D33F3: var_4 = &H5C
  loc_004D33FA: Proc_004A1DE0(word ptr [edx+6Ch], Me, var_60)
  loc_004D33FF: fstp real8 ptr var_148
  loc_004D340B: fcomp real8 ptr var_148
  loc_004D3416: If Err.Number = 0 Then GoTo loc_004D3424
  loc_004D3418: var_210 = 1
  loc_004D3422: GoTo loc_004D342E
  loc_004D3424: var_210 = 0
  loc_004D342E: 
  loc_004D343B: If 1 = 0 Then GoTo loc_004D3465
  loc_004D343D: var_4 = &H5E
  loc_004D3444: Proc_004A1DE0(1, 1, Me)
  loc_004D344F: var_4 = &H60
  loc_004D345F: frmSorteioRandomico.Proc_15_45_4D64C0(Me, 00419F6Ch, 000001C8h, var_60)
  loc_004D3465: var_4 = &H64
  loc_004D348C: frmSorteioRandomico.Proc_15_19_4BA3C0(Me, var_138, var_13C, Me)
  loc_004D349B: If word ptr var_13C = 0 Then GoTo loc_004D3523
  loc_004D34A1: var_4 = &H66
  loc_004D34BC: Set var_60 = var_60
  loc_004D34C2: var_14C = var_60
  loc_004D34D9: tmrIniSorteio.Enabled = True
  loc_004D34EB: If var_60 >= 0 Then GoTo loc_004D3510
  loc_004D3508: var_214 = var_60
  loc_004D350E: GoTo loc_004D351A
  loc_004D3510: var_214 = 0
  loc_004D351A: 
  loc_004D3523: GoTo loc_004D359E
  loc_004D3525: var_4 = &H6C
  loc_004D352C: var_EC = 0
  loc_004D3536: var_F4 = 11
  loc_004D3588: Set var_60 = var_60
  loc_004D358F: var_60.AutoSize
  loc_004D359E: GoTo loc_004D37C1
  loc_004D35A3: var_4 = &H71
  loc_004D35B2: var_50 = "FinalizarRodada"
  loc_004D35C0: ecx = "frmSorteioRandomico"
  loc_004D35CE: Proc_004D89D0(var_50, edx, 0)
  loc_004D35D3: var_164 = Proc_004D89D0(var_50, edx, 0)
  loc_004D35F2: var_218 = Proc_004D89D0(var_50, edx, 0)
  loc_004D35FF: If Proc_004D89D0(var_50, edx, 0) = 0 Then GoTo loc_004D3625
  loc_004D3608: If Proc_004D89D0(var_50, edx, 0) = 0 Then GoTo loc_004D37A1
  loc_004D3615: If Proc_004D89D0(var_50, edx, 0) = 0 Then GoTo loc_004D37B2
  loc_004D362C: call Err(0, var_50, 0042050Ch, 0000005Ch, Me, var_60)
  loc_004D3637: Set 0 = Err(0, var_50, 0042050Ch, 0000005Ch, Me, var_60)
  loc_004D363D: var_154 = Err(0, var_50, 0042050Ch, 0000005Ch, Me, var_60)
  loc_004D3643: var_9C = 80020004h
  loc_004D364D: var_A4 = 10
  loc_004D3657: var_8C = 80020004h
  loc_004D3661: var_94 = 10
  loc_004D366B: var_7C = 80020004h
  loc_004D3672: var_84 = 10
  loc_004D367C: var_6C = 80020004h
  loc_004D3683: var_74 = 10
  loc_004D368A: call Err
  loc_004D369B: var_14C = Err
  loc_004D36B7: Unknown_VTable_Call[eax+1Ch]
  loc_004D36C9: If Err >= 0 Then GoTo loc_004D36EE
  loc_004D36E6: var_21C = var_150
  loc_004D36EC: GoTo loc_004D36F8
  loc_004D36EE: var_21C = 0
  loc_004D36F8: 
  loc_004D3727: Unknown_VTable_Call[ecx+44h]
  loc_004D3739: If var_158 >= 0 Then GoTo loc_004D375E
  loc_004D3756: var_220 = var_154
  loc_004D375C: GoTo loc_004D3768
  loc_004D375E: var_220 = 0
  loc_004D3768: 
  loc_004D379F: GoTo loc_004D37C1
  loc_004D37A1: var_4 = &H75
  loc_004D37AA: Resume
  loc_004D37B0: GoTo loc_004D37C1
  loc_004D37B2: var_4 = &H77
  loc_004D37BB: Resume
  loc_004D37C1: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_154, 004188D4h, 00000044h, var_154, var_154, 004188D4h)
  loc_004D37CD: GoTo loc_004D3842
  loc_004D3841: Exit Sub
  loc_004D3842: 
End Sub

Public Sub Proc_15_41_4D38A0
  Dim Me As Me
  loc_004D38C9: var_14 = &H40BCF0
  loc_004D38D0: var_10 = 0
  loc_004D38D7: var_C = 0
  loc_004D38DE: var_4 = 1
  loc_004D38F0: Dim var_3C(15) As String
  loc_004D38F6: var_4 = 2
  loc_004D38FF: On Error Resume Next
  loc_004D3905: var_4 = 6
  loc_004D390F: var_A4 = arg_C
  loc_004D3915: var_AC = &H4008
  loc_004D3930: var_B4 = &H418F58
  loc_004D393A: var_BC = &H8008
  loc_004D394F: Var_Ret_1 = (Trim(&H4008) <> &H8008)
  loc_004D3955: var_F8 = Var_Ret_1
  loc_004D396E: If Var_Ret_1 = 0 Then GoTo loc_004D3CBE
  loc_004D3974: var_4 = 8
  loc_004D3987: Len(arg_C) = Len(arg_C) - 0000000Ah
  loc_004D3990: var_64 = Len(arg_C)
  loc_004D3993: var_6C = 3
  loc_004D399D: var_A4 = arg_C
  loc_004D39A3: var_AC = &H4008
  loc_004D39BE: var_7C = Mid$(&H4008, 7, 3)
  loc_004D39C8: var_7C = &H4008
  loc_004D39F6: var_A4 = arg_C
  loc_004D39FC: var_AC = &H4008
  loc_004D3A13: 3 = Right(&H4008, 10)
  loc_004D3A1D: 3 = CInt(var_7C)
  loc_004D3A30: var_4 = 12
  loc_004D3A3D: var_4 = 14
  loc_004D3A5C: GoTo loc_004D3A73
  loc_004D3A5E: 
  loc_004D3A62: var_48 = var_48 + var_108
  loc_004D3A6F: var_48 = var_48
  loc_004D3A73: 
  loc_004D3A7E: If var_48+var_108 > 0 Then GoTo loc_004D3B85
  loc_004D3A84: var_4 = 16
  loc_004D3A8B: var_64 = 2
  loc_004D3A92: var_6C = 2
  loc_004D3A9C: var_A4 = var_7C
  loc_004D3AA2: var_AC = &H4008
  loc_004D3AE1: Proc_004ADD10(var_F0, var_8C, Mid$(&H4008, word ptr var_44, 3))
  loc_004D3AEA: var_F8 = var_48+var_108
  loc_004D3AF7: If Var_Ret_1 >= 0 Then GoTo loc_004D3B05
  loc_004D3AF9: var_128 = 0
  loc_004D3B03: GoTo loc_004D3B11
  loc_004D3B05: Err.Raise
  loc_004D3B11: 
  loc_004D3B18: var_8C = vbEmpty
  loc_004D3B37: ecx = var_8C
  loc_004D3B60: var_4 = &H12
  loc_004D3B6B: var_44 = var_44 + 0002h
  loc_004D3B75: var_44 = var_44
  loc_004D3B79: var_4 = &H14
  loc_004D3B80: GoTo loc_004D3A5E
  loc_004D3B8F: var_F4 = var_3C
  loc_004D3B9B: var_C4 = var_3C
  loc_004D3BA1: var_CC = &H6008
  loc_004D3BAE: var_D4 = var_4C
  loc_004D3BB4: var_DC = &H4002
  loc_004D3BBE: var_64 = 5
  loc_004D3BC5: var_6C = 2
  loc_004D3BCF: var_A4 = arg_C
  loc_004D3BD5: var_AC = &H4008
  loc_004D3BF0: var_7C = Mid$(&H4008, 1, 3)
  loc_004D3C92: Set var_58 = Me
  loc_004D3C99: Me.QueryInterface
  loc_004D3CBE: GoTo loc_004D3ED8
  loc_004D3CC3: var_4 = &H1D
  loc_004D3CD2: var_54 = "MostraBilheteMaisAvancado"
  loc_004D3CE0: var_50 = "frmSorteioRandomico"
  loc_004D3CEE: Proc_004D89D0(var_50, var_50, var_54)
  loc_004D3CF3: var_110 = Proc_004D89D0(var_50, var_50, var_54)
  loc_004D3D12: var_12C = Proc_004D89D0(var_50, var_50, var_54)
  loc_004D3D1F: If Proc_004D89D0(var_50, var_50, var_54) = 0 Then GoTo loc_004D3D45
  loc_004D3D28: If Proc_004D89D0(var_50, var_50, var_54) = 0 Then GoTo loc_004D3EB8
  loc_004D3D35: If Proc_004D89D0(var_50, var_50, var_54) = 0 Then GoTo loc_004D3EC9
  loc_004D3D4C: call Err(00000003h, var_8C, var_7C, var_F0)
  loc_004D3D57: Set var_5C = Err(00000003h, var_8C, var_7C, var_F0)
  loc_004D3D5D: var_100 = var_5C
  loc_004D3D63: var_94 = 80020004h
  loc_004D3D6D: var_9C = 10
  loc_004D3D77: var_84 = 80020004h
  loc_004D3D81: var_8C = 10
  loc_004D3D8B: var_74 = 80020004h
  loc_004D3D92: var_7C = 10
  loc_004D3D99: var_64 = 80020004h
  loc_004D3DA0: var_6C = 10
  loc_004D3DA7: call Err
  loc_004D3DB8: var_F8 = Err
  loc_004D3DD4: Unknown_VTable_Call[ecx+1Ch]
  loc_004D3DE6: If var_FC >= 0 Then GoTo loc_004D3E0B
  loc_004D3E03: var_130 = Var_Ret_1
  loc_004D3E09: GoTo loc_004D3E15
  loc_004D3E0B: var_130 = 0
  loc_004D3E15: 
  loc_004D3E41: Unknown_VTable_Call[edx+44h]
  loc_004D3E53: If var_104 >= 0 Then GoTo loc_004D3E78
  loc_004D3E76: GoTo loc_004D3E82
  loc_004D3E78: var_134 = 0
  loc_004D3E82: 
  loc_004D3EB6: GoTo loc_004D3ED8
  loc_004D3EB8: var_4 = &H21
  loc_004D3EC1: Resume
  loc_004D3EC7: GoTo loc_004D3ED8
  loc_004D3EC9: var_4 = &H23
  loc_004D3ED2: Resume
  loc_004D3ED8: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_5C, 004188D4h, 00000044h, var_5C, var_5C, 004188D4h)
  loc_004D3EE3: GoTo loc_004D3F2D
  loc_004D3F2C: Exit Sub
  loc_004D3F2D: 
  loc_004D3F39: var_F4 = var_3C
  loc_004D3F4E: Exit Sub
End Sub

Public Sub Proc_15_42_4D3F70
  Dim var_2C As Me
  Dim var_30 As Me
  loc_004D3F99: var_14 = &H40BE10
  loc_004D3FA0: var_10 = 0
  loc_004D3FA7: var_C = 0
  loc_004D3FAE: var_4 = 1
  loc_004D3FB5: var_4 = 2
  loc_004D3FBE: On Error Resume Next
  loc_004D3FC4: GoTo loc_004D41C6
  loc_004D3FC9: var_4 = 5
  loc_004D3FD8: var_28 = "MostraCartelaMaisAvancadaOLD"
  loc_004D3FE6: var_24 = "frmSorteioRandomico"
  loc_004D3FF4: Proc_004D89D0(var_28, edx, var_24)
  loc_004D3FF9: var_C8 = Proc_004D89D0(var_28, edx, var_24)
  loc_004D4018: var_E0 = Proc_004D89D0(var_28, edx, var_24)
  loc_004D4025: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004D404B
  loc_004D402E: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004D41A6
  loc_004D403B: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004D41B7
  loc_004D4052: call Err(00000001h, edi, esi, ebx)
  loc_004D405D: Set var_30 = Err(00000001h, edi, esi, ebx)
  loc_004D4063: var_C0 = var_30
  loc_004D4069: var_68 = 80020004h
  loc_004D4070: var_70 = 10
  loc_004D4077: var_58 = 80020004h
  loc_004D407E: var_60 = 10
  loc_004D4085: var_48 = 80020004h
  loc_004D408C: var_50 = 10
  loc_004D4093: var_38 = 80020004h
  loc_004D409A: var_40 = 10
  loc_004D40A1: call Err
  loc_004D40AC: Set var_2C = Err
  loc_004D40B2: var_B8 = var_2C
  loc_004D40CE: var_2C.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_004D40D3: var_BC = var_2C.%x3
  loc_004D40E0: If var_2C.%x3 >= 0 Then GoTo loc_004D4105
  loc_004D40FD: var_E4 = var_2C.%x3
  loc_004D4103: GoTo loc_004D410F
  loc_004D4105: var_E4 = 0
  loc_004D410F: 
  loc_004D4135: Me = var_B4
  loc_004D413A: var_C4 = var_30
  loc_004D4147: If var_30 >= 0 Then GoTo loc_004D416C
  loc_004D4164: var_E8 = var_30
  loc_004D416A: GoTo loc_004D4176
  loc_004D416C: var_E8 = 0
  loc_004D4176: 
  loc_004D41A4: GoTo loc_004D41C6
  loc_004D41A6: var_4 = 9
  loc_004D41AF: Resume
  loc_004D41B5: GoTo loc_004D41C6
  loc_004D41B7: var_4 = 11
  loc_004D41C0: Resume
  loc_004D41C6: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_004D41D1: GoTo loc_004D4215
  loc_004D4214: Exit Sub
  loc_004D4215: 
End Sub

Public Sub Proc_15_43_4D4230
  Dim var_CC As Me
  Dim var_2C As Me
  Dim var_30 As Me
  Dim var_D0 As Me
  Dim var_B8 As Label
  loc_004D4259: var_14 = &H40BE78
  loc_004D4260: var_10 = 0
  loc_004D4267: var_C = 0
  loc_004D426E: var_4 = 1
  loc_004D4275: var_4 = 2
  loc_004D427E: On Error Resume Next
  loc_004D4284: var_4 = 4
  loc_004D42C3: CreateObject(4255196, 5095524)
  loc_004D42C9: var_EC = &H4DC064
  loc_004D42D3: GoTo loc_004D42DF
  loc_004D42D5: var_EC = &H4DC064
  loc_004D42DF: 
  loc_004D42F8: .DispID_500
  loc_004D4310: Set var_CC = var_CC
  loc_004D431F: var_4 = 8
  loc_004D433C: Unknown_VTable_Call[edx+000000DCh]
  loc_004D4351: If var_B8 >= 0 Then GoTo loc_004D4379
  loc_004D4377: GoTo loc_004D4383
  loc_004D4379: var_F0 = 0
  loc_004D438A: If var_B4 = 0 Then GoTo loc_004D43E9
  loc_004D438C: var_4 = 9
  loc_004D43A2: var_CC = envJogoBingo.Width
  loc_004D43B7: If var_CC >= 0 Then GoTo loc_004D43DF
  loc_004D43D7: var_F4 = var_CC
  loc_004D43DD: GoTo loc_004D43E9
  loc_004D43DF: var_F4 = 0
  loc_004D4409: var_F8 = &H4DC064
  loc_004D4413: GoTo loc_004D441F
  loc_004D4415: var_F8 = &H4DC064
  loc_004D441F: 
  loc_004D4438: var_4 = 14
  loc_004D4457: var_B8 = var_2C
  loc_004D4464: If var_B8 >= 0 Then GoTo loc_004D4489
  loc_004D4481: var_FC = var_B8
  loc_004D4487: GoTo loc_004D4493
  loc_004D4489: var_FC = 0
  loc_004D4493: 
  loc_004D4496: var_BC = var_2C
  loc_004D449C: var_78 = "QtJogadoresLinha"
  loc_004D44A3: var_80 = 8
  loc_004D44E0: Me.var_30 = Forms
  loc_004D44E5: var_C0 = var_2C
  loc_004D44F2: If var_2C >= 0 Then GoTo loc_004D4517
  loc_004D450F: var_100 = var_2C
  loc_004D4515: GoTo loc_004D4521
  loc_004D4517: var_100 = 0
  loc_004D4521: 
  loc_004D4524: var_C4 = var_30
  loc_004D453D: call Me.SaveProp(var_40, var_2C, 00419D9Ch, 00000028h, var_CC, 00419CCCh, 00000054h, 00419CCCh)
  loc_004D4542: var_C8 = Me.SaveProp(var_40, var_2C, 00419D9Ch, 00000028h, var_CC, 00419CCCh, 00000054h, 00419CCCh)
  loc_004D454F: If Me.SaveProp(var_40, var_2C, 00419D9Ch, 00000028h, var_CC, 00419CCCh, 00000054h, 00419CCCh) >= 0 Then GoTo loc_004D4574
  loc_004D456C: var_104 = Me.SaveProp(var_40, var_2C, 00419D9Ch, 00000028h, var_CC, 00419CCCh, 00000054h, 00419CCCh)
  loc_004D4572: GoTo loc_004D457E
  loc_004D4574: var_104 = 0
  loc_004D457E: 
  loc_004D4582: var_40 = CInt(var_30)
  loc_004D458C: ebp = esp - 1
  loc_004D458D: var_72AE2FB3 = var_72AE2FB3 + var_30
  loc_004D4594: aam 52h
  loc_004D45B9: If var_4DC0A0 <= 0 Then GoTo loc_004D4683
  loc_004D45BF: var_4 = &H11
  loc_004D45DA: Set var_2C = Me
  loc_004D45E0: var_B8 = var_2C
  loc_004D45EE: call __vbaStrI2(004DC0A0h, Me, 00000034h)
  loc_004D4610: var_28 = __vbaStrI2(004DC0A0h, Me, 00000034h) & "para bater a Linha"
  loc_004D4626: Unknown_VTable_Call[eax+54h]
  loc_004D4638: If var_2C >= 0 Then GoTo loc_004D465D
  loc_004D4655: var_108 = var_2C
  loc_004D465B: GoTo loc_004D4667
  loc_004D465D: var_108 = 0
  loc_004D4667: 
  loc_004D4683: var_4 = &H14
  loc_004D469E: Set var_2C = Me
  loc_004D46A4: var_B8 = var_2C
  loc_004D46B9: Unknown_VTable_Call[edx+000001C8h]
  loc_004D46CE: If var_2C >= 0 Then GoTo loc_004D46F6
  loc_004D46F4: GoTo loc_004D4700
  loc_004D46F6: var_10C = 0
  loc_004D4700: 
  loc_004D4709: var_4 = &H16
  loc_004D4719: Set var_CC = 0
  loc_004D471F: GoTo loc_004D4BBF
  loc_004D4724: var_4 = &H18
  loc_004D4763: CreateObject(4255196, 5095524)
  loc_004D4769: var_110 = &H4DC064
  loc_004D4773: GoTo loc_004D477F
  loc_004D4775: var_110 = &H4DC064
  loc_004D477F: 
  loc_004D4798: .DispID_501
  loc_004D47B0: Set var_D0 = &H4DC064
  loc_004D47BF: var_4 = &H1C
  loc_004D47DC: Unknown_VTable_Call[eax+000000DCh]
  loc_004D47F1: If var_B8 >= 0 Then GoTo loc_004D4819
  loc_004D4811: var_114 = var_B8
  loc_004D4817: GoTo loc_004D4823
  loc_004D4819: var_114 = 0
  loc_004D482A: If var_B4 = 0 Then GoTo loc_004D4889
  loc_004D482C: var_4 = &H1D
  loc_004D4842: var_D0 = envJogoBingo.Width
  loc_004D4857: If var_D0 >= 0 Then GoTo loc_004D487F
  loc_004D4877: var_118 = var_D0
  loc_004D487D: GoTo loc_004D4889
  loc_004D487F: var_118 = 0
  loc_004D48A9: var_11C = &H4DC064
  loc_004D48B3: GoTo loc_004D48BF
  loc_004D48B5: var_11C = &H4DC064
  loc_004D48BF: 
  loc_004D48D8: var_4 = &H22
  loc_004D4904: If var_2C >= 0 Then GoTo loc_004D4929
  loc_004D4921: var_120 = var_D0
  loc_004D4927: GoTo loc_004D4933
  loc_004D4929: var_120 = 0
  loc_004D4933: 
  loc_004D4936: var_BC = var_2C
  loc_004D493C: var_78 = "QtJogadoresBingo"
  loc_004D4943: var_80 = 8
  loc_004D4980: Me.var_30 = Forms
  loc_004D4985: var_C0 = var_2C
  loc_004D4992: If var_2C >= 0 Then GoTo loc_004D49B7
  loc_004D49AF: var_124 = var_2C
  loc_004D49B5: GoTo loc_004D49C1
  loc_004D49B7: var_124 = 0
  loc_004D49C1: 
  loc_004D49C4: var_C4 = var_30
  loc_004D49DD: call Me.SaveProp(var_40, var_2C, 00419D9Ch, 00000028h, var_D0, 00419CCCh, 00000054h, 00419CCCh)
  loc_004D49E2: var_C8 = Me.SaveProp(var_40, var_2C, 00419D9Ch, 00000028h, var_D0, 00419CCCh, 00000054h, 00419CCCh)
  loc_004D49EF: If Me.SaveProp(var_40, var_2C, 00419D9Ch, 00000028h, var_CC, 00419CCCh, 00000054h, 00419CCCh) >= 0 Then GoTo loc_004D4A14
  loc_004D4A0C: var_128 = Me.SaveProp(var_40, var_2C, 00419D9Ch, 00000028h, var_CC, 00419CCCh, 00000054h, 00419CCCh)
  loc_004D4A12: GoTo loc_004D4A1E
  loc_004D4A14: var_128 = 0
  loc_004D4A1E: 
  loc_004D4A2C: ebp = esp - 1 - 1
  loc_004D4A2D: var_72AD2FAB = var_72AD2FAB + CInt(var_30)
  loc_004D4A33: ebp = esp - 1 - 1 + 1
  loc_004D4A34: aam 50h
  loc_004D4A59: If var_4DC0A2 <= 0 Then GoTo loc_004D4B23
  loc_004D4A5F: var_4 = &H25
  loc_004D4A7A: Set var_2C = Me
  loc_004D4A8E: call __vbaStrI2(004DC0A2h, Me)
  loc_004D4AB0: var_28 = __vbaStrI2(004DC0A2h, Me) & "para bater o Bingo"
  loc_004D4AC6: Unknown_VTable_Call[ecx+54h]
  loc_004D4AD8: If var_2C >= 0 Then GoTo loc_004D4AFD
  loc_004D4AF5: var_12C = var_2C
  loc_004D4AFB: GoTo loc_004D4B07
  loc_004D4AFD: var_12C = 0
  loc_004D4B07: 
  loc_004D4B23: var_4 = &H28
  loc_004D4B3E: Set var_2C = Me
  loc_004D4B44: var_B8 = var_2C
  loc_004D4B59: Unknown_VTable_Call[eax+000001C8h]
  loc_004D4B6E: If var_2C >= 0 Then GoTo loc_004D4B96
  loc_004D4B8E: var_130 = var_2C
  loc_004D4B94: GoTo loc_004D4BA0
  loc_004D4B96: var_130 = 0
  loc_004D4BA0: 
  loc_004D4BA9: var_4 = &H2A
  loc_004D4BB9: Set var_D0 = 0
  loc_004D4BBF: GoTo loc_004D4DC1
  loc_004D4BC4: var_4 = &H2F
  loc_004D4BD3: var_28 = "AchaQtJogadoresBaterLinhaBingo"
  loc_004D4BE1: var_24 = "frmSorteioRandomico"
  loc_004D4BEF: Proc_004D89D0(var_24, var_28, ecx)
  loc_004D4BF4: var_D4 = Proc_004D89D0(var_24, var_28, ecx)
  loc_004D4C13: var_134 = Proc_004D89D0(var_24, var_28, ecx)
  loc_004D4C20: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_004D4C46
  loc_004D4C29: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_004D4DA1
  loc_004D4C36: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_004D4DB2
  loc_004D4C4D: call Err(00419F6Ch, 000001C8h, var_B8, Me)
  loc_004D4C58: Set var_30 = Err(00419F6Ch, 000001C8h, var_B8, Me)
  loc_004D4C5E: var_C0 = var_30
  loc_004D4C64: var_68 = 80020004h
  loc_004D4C6B: var_70 = 10
  loc_004D4C72: var_58 = 80020004h
  loc_004D4C79: var_60 = 10
  loc_004D4C80: var_48 = 80020004h
  loc_004D4C87: var_50 = 10
  loc_004D4C8E: var_38 = 80020004h
  loc_004D4C95: var_40 = 10
  loc_004D4C9C: call Err
  loc_004D4CA7: Set var_2C = Err
  loc_004D4CAD: var_B8 = var_2C
  loc_004D4CC9: var_B4 = lblQtArmado.Backdrop
  loc_004D4CCE: var_BC = var_B4
  loc_004D4CDB: If var_2C >= 0 Then GoTo loc_004D4D00
  loc_004D4CF8: var_138 = var_B4
  loc_004D4CFE: GoTo loc_004D4D0A
  loc_004D4D00: var_138 = 0
  loc_004D4D0A: 
  loc_004D4D30: Me = var_B4
  loc_004D4D35: var_C4 = var_2C
  loc_004D4D42: If var_30 >= 0 Then GoTo loc_004D4D67
  loc_004D4D5F: var_13C = var_30
  loc_004D4D65: GoTo loc_004D4D71
  loc_004D4D67: var_13C = 0
  loc_004D4D71: 
  loc_004D4D9F: GoTo loc_004D4DC1
  loc_004D4DA1: var_4 = &H33
  loc_004D4DAA: Resume
  loc_004D4DB0: GoTo loc_004D4DC1
  loc_004D4DB2: var_4 = &H35
  loc_004D4DBB: Resume
  loc_004D4DC1: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_2C, 004188D4h, 00000044h, 10, var_2C, 004188D4h)
  loc_004D4DCC: GoTo loc_004D4E10
  loc_004D4E0F: Exit Sub
  loc_004D4E10: 
End Sub

Public Sub Proc_15_44_4D5EC0
  Dim var_4C As Me
  Dim var_2C As Me
  loc_004D5EE9: var_14 = &H40C198
  loc_004D5EF0: var_10 = 0
  loc_004D5EF7: var_C = 0
  loc_004D5EFE: var_4 = 1
  loc_004D5F05: var_4 = 2
  loc_004D5F0E: On Error Resume Next
  loc_004D5F14: var_4 = 5
  loc_004D5F47: Proc_004A4860(var_4C, var_2C, Me)
  loc_004D5F55: var_4 = 9
  loc_004D5F6B: var_4 = 11
  loc_004D5F80: var_4 = 13
  loc_004D5F93: var_4 = 15
  loc_004D5F9A: Proc_004A7190(%x1 = Me.BackColor, Me, Me)
  loc_004D5FB2: Set Me = 0
  loc_004D5FC1: var_4 = &H11
  loc_004D5FD4: var_AC = 9
  loc_004D602F: call __vbaLateIdStAd(var_38, Me, 000003F1h, 00000000h, Me, Me, esi, ebx, ebx)
  loc_004D6041: var_4 = &H13
  loc_004D605B: Unknown_VTable_Call[eax+38h]
  loc_004D606D: If var_E4 >= 0 Then GoTo loc_004D6092
  loc_004D608A: var_10C = var_E4
  loc_004D6090: GoTo loc_004D609C
  loc_004D6092: var_10C = 0
  loc_004D609C: 
  loc_004D60D5: Set var_38 = Me
  loc_004D60DC: .DispID_A
  loc_004D60F4: var_4 = &H15
  loc_004D6101: var_A4 = edx+5Ch
  loc_004D6107: var_AC = 3
  loc_004D6156: Set var_38 = Me
  loc_004D615D: .DispID_A
  loc_004D616C: var_4 = &H17
  loc_004D6176: var_A4 = var_2C
  loc_004D617C: var_AC = &H4007
  loc_004D6197: var_84 = FFFFFFFFh
  loc_004D61A1: var_8C = 11
  loc_004D61AB: var_74 = 0
  loc_004D61B2: var_7C = 11
  loc_004D61B9: var_B4 = &H418F58
  loc_004D61C3: var_BC = &H8008
  loc_004D61DC: Var_Ret_1 = (Trim(9) = &H8008)
  loc_004D61E7: var_6C = Var_Ret_1
  loc_004D6203: var_9C = IIf(var_6C, 11, 11)
  loc_004D6210: Var_Ret_2 = var_6C
  loc_004D6216: var_24 = Var_Ret_2
  loc_004D623F: GoTo loc_004D6441
  loc_004D6244: var_4 = &H1A
  loc_004D6253: var_34 = "ProxSorteio"
  loc_004D6261: var_30 = "frmSorteioRandomico"
  loc_004D626F: Proc_004D89D0(var_34, edx, var_30)
  loc_004D6274: var_F4 = Proc_004D89D0(var_34, edx, var_30)
  loc_004D6293: var_110 = Proc_004D89D0(var_34, edx, var_30)
  loc_004D62A0: If Proc_004D89D0(var_34, edx, var_30) = 0 Then GoTo loc_004D62C6
  loc_004D62A9: If Proc_004D89D0(var_34, edx, var_30) = 0 Then GoTo loc_004D6421
  loc_004D62B6: If Proc_004D89D0(var_34, edx, var_30) = 0 Then GoTo loc_004D6432
  loc_004D62CD: call Err(var_9C, ecx+68h, 00419CCCh, 11)
  loc_004D62D8: Set var_3C = Err(var_9C, ecx+68h, 00419CCCh, 11)
  loc_004D62DE: var_EC = var_3C
  loc_004D62E4: var_74 = 80020004h
  loc_004D62EB: var_7C = 10
  loc_004D62F2: var_64 = 80020004h
  loc_004D62F9: var_6C = 10
  loc_004D6300: var_54 = 80020004h
  loc_004D6307: var_5C = 10
  loc_004D630E: var_44 = 80020004h
  loc_004D6315: var_4C = 10
  loc_004D631C: call Err
  loc_004D632D: var_E4 = Err
  loc_004D6349: Unknown_VTable_Call[eax+1Ch]
  loc_004D635B: If var_E8 >= 0 Then GoTo loc_004D6380
  loc_004D6378: var_114 = var_E8
  loc_004D637E: GoTo loc_004D638A
  loc_004D6380: var_114 = 0
  loc_004D638A: 
  loc_004D63B0: Unknown_VTable_Call[ecx+44h]
  loc_004D63C2: If var_F0 >= 0 Then GoTo loc_004D63E7
  loc_004D63DF: var_118 = var_3C
  loc_004D63E5: GoTo loc_004D63F1
  loc_004D63E7: var_118 = 0
  loc_004D63F1: 
  loc_004D641F: GoTo loc_004D6441
  loc_004D6421: var_4 = &H1E
  loc_004D642A: Resume
  loc_004D6430: GoTo loc_004D6441
  loc_004D6432: var_4 = &H20
  loc_004D643B: Resume
  loc_004D6441: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 11, var_3C, 004188D4h, 00000044h, var_3C, var_3C, 004188D4h)
  loc_004D644D: GoTo loc_004D649F
  loc_004D649E: Exit Sub
  loc_004D649F: Exit Sub
End Sub

Public Sub Proc_15_45_4D64C0
  Dim var_30 As Me
  loc_004D64E9: var_14 = &H40C2A0
  loc_004D64F0: var_10 = 0
  loc_004D64F7: var_C = 0
  loc_004D64FE: var_4 = 1
  loc_004D6505: var_4 = 2
  loc_004D650E: On Error Resume Next
  loc_004D6514: var_4 = 4
  loc_004D651B: Proc_004A1DE0(On Error Resume Next, edx, ecx)
  loc_004D6520: fstp real8 ptr var_114
  loc_004D6536: frmSorteioRandomico.Proc_15_44_4D5EC0(Me, var_108, 00000001h)
  loc_004D6546: var_DC = Not (var_108)
  loc_004D654D: var_E4 = 11
  loc_004D6563: var_C4 = &H4007
  loc_004D6573: var_38 = var_114
  loc_004D657C: var_34 = var_110
  loc_004D657F: var_40 = 7
  loc_004D659E: call DateDiff(var_50, 0041D2BCh, 7, &H4007, 00000001h, 00000001h, edi, esi, ebx)
  loc_004D65A4: var_CC = &H14
  loc_004D65AE: var_D4 = &H8002
  loc_004D65CE: call __vbaVarCmpGt(var_60, &H8002, var_50, 11)
  loc_004D65D9: call Or(var_70, __vbaVarCmpGt(var_60, &H8002, var_50, 11))
  loc_004D65E6: var_118 = CBool(Or(var_70, __vbaVarCmpGt(var_60, &H8002, var_50, 11)))
  loc_004D6610: If CBool(Or(var_70, __vbaVarCmpGt(var_60, &H8002, var_50, 11))) = 0 Then GoTo loc_004D688F
  loc_004D6616: var_4 = 6
  loc_004D6626: Call frmSorteioRandomico.)
  loc_004D6639: If CBool(Or(var_70, __vbaVarCmpGt(var_60, &H8002, var_50, 11))) >= 0 Then GoTo loc_004D665E
  loc_004D6656: var_140 = CBool(Or(var_70, __vbaVarCmpGt(var_60, &H8002, var_50, 11)))
  loc_004D665C: GoTo loc_004D6668
  loc_004D665E: var_140 = 0
  loc_004D666F: Proc_004A1DE0(CBool(Or(var_70, __vbaVarCmpGt(var_60, &H8002, var_50, 11))), Me, Me)
  loc_004D6674: fstp real8 ptr var_114
  loc_004D6686: var_C4 = &H4007
  loc_004D6696: var_38 = var_114
  loc_004D669F: var_34 = var_110
  loc_004D66A2: var_40 = 7
  loc_004D66C1: call DateDiff(var_50, 0041D2BCh, 7, &H4007, 00000001h, 00000001h, Me, 0041970Ch, 00000730h)
  loc_004D66C7: var_CC = &H14
  loc_004D66D1: var_D4 = &H8002
  loc_004D66E6: Var_Ret_1 = (var_50 > &H8002)
  loc_004D66EC: var_118 = Var_Ret_1
  loc_004D670F: If CBool(Or(var_70, __vbaVarCmpGt(var_60, &H8002, var_50, 11))) = 0 Then GoTo loc_004D688A
  loc_004D6715: var_4 = 10
  loc_004D6735: var_144 = &H4DC0A8
  loc_004D673F: GoTo loc_004D674B
  loc_004D6741: var_144 = &H4DC0A8
  loc_004D674B: 
  loc_004D6753: var_118 = &H4DC0A8
  loc_004D6759: var_38 = 80020004h
  loc_004D6760: var_40 = 10
  loc_004D676A: call __vbaFreeVarg
  loc_004D6786: ReDim var_A4(0 To 0)
  loc_004D679B: var_B4 = &H4007
  loc_004D67B3: eax = eax - ecx+14h
  loc_004D67B6: shl eax, 04h
  loc_004D67C2: ecx+0Ch = ecx+0Ch + eax-ecx+14h
  loc_004D67C4: call __vbaVarZero
  loc_004D67D1: Proc_004AE990(__vbaVarZero, var_A4, ecx+0Ch)
  loc_004D67EA: call Erase(00000000h, var_A4, var_A4)
  loc_004D680E: var_28 = "UPDATE Rodada_Config SET Dt_ProxTurno =" & Proc_004AE990(__vbaVarZero, var_A4, ecx+0Ch)
  loc_004D6824: Unknown_VTable_Call[edx+40h]
  loc_004D6836: If var_11C >= 0 Then GoTo loc_004D685B
  loc_004D6859: GoTo loc_004D6865
  loc_004D685B: var_148 = 0
  loc_004D6865: 
  loc_004D688A: GoTo loc_004D6B0E
  loc_004D688F: var_4 = 16
  loc_004D68B0: var_118 = var_2C
  loc_004D68B6: var_CC = "PrÛx"
  loc_004D68C0: var_D4 = 8
  loc_004D68CA: var_BC = "dd/mm"
  loc_004D68D4: var_C4 = 8
  loc_004D68E7: ecx = &H4007
  loc_004D68F9: var_B4 = &H4007
  loc_004D6916: var_50 = Format(&H4007, 7)
  loc_004D691C: var_DC = &H420D64
  loc_004D6926: var_E4 = 8
  loc_004D6930: var_FC = "hh:mm:ss"
  loc_004D693A: var_104 = 8
  loc_004D695F: var_F4 = &H4007
  loc_004D697F: var_90 = Format(&H4007, 8)
  loc_004D6994: var_60 = &H8002 & Me
  loc_004D69A6: var_70 = var_60 & Me
  loc_004D69C6: var_24 = CStr(var_70 & Me)
  loc_004D69DC: Unknown_VTable_Call[edx+54h]
  loc_004D69EE: If var_11C >= 0 Then GoTo loc_004D6A13
  loc_004D6A11: GoTo loc_004D6A1D
  loc_004D6A13: var_14C = 0
  loc_004D6A1D: 
  loc_004D6A5C: var_4 = &H12
  loc_004D6A7D: var_118 = Me
  loc_004D6A92: Unknown_VTable_Call[eax+000001C8h]
  loc_004D6AA7: If var_11C >= 0 Then GoTo loc_004D6ACF
  loc_004D6AC7: var_150 = var_11C
  loc_004D6ACD: GoTo loc_004D6AD9
  loc_004D6ACF: var_150 = 0
  loc_004D6AD9: 
  loc_004D6AE2: var_4 = &H14
  loc_004D6AEE: Var_Ret_2 = 00000005h
  loc_004D6AF4: var_108 = Var_Ret_2
  loc_004D6B09: Proc_004A3230(Var_Ret_2, Me, Var_Ret_2)
  loc_004D6B0E: GoTo loc_004D6D10
  loc_004D6B13: var_4 = &H19
  loc_004D6B22: var_28 = "VerHorarioSorteio"
  loc_004D6B30: var_24 = "frmSorteioRandomico"
  loc_004D6B3E: Proc_004D89D0(var_28, edx, var_24)
  loc_004D6B43: var_128 = Proc_004D89D0(var_28, edx, var_24)
  loc_004D6B62: var_154 = Proc_004D89D0(var_28, edx, var_24)
  loc_004D6B6F: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004D6B95
  loc_004D6B78: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004D6CF0
  loc_004D6B85: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004D6D01
  loc_004D6B9C: call Err(Var_Ret_2, CBool(Or(var_70, __vbaVarCmpGt(var_60, &H8002, var_50, 11))), 00419F6Ch, 000001C8h)
  loc_004D6BA7: Set var_30 = Err(Var_Ret_2, CBool(Or(var_70, __vbaVarCmpGt(var_60, &H8002, var_50, 11))), 00419F6Ch, 000001C8h)
  loc_004D6BAD: var_120 = var_30
  loc_004D6BB3: var_68 = 80020004h
  loc_004D6BBA: var_70 = 10
  loc_004D6BC1: var_58 = 80020004h
  loc_004D6BC8: var_60 = 10
  loc_004D6BCF: var_48 = 80020004h
  loc_004D6BD6: var_50 = 10
  loc_004D6BDD: var_38 = 80020004h
  loc_004D6BE4: var_40 = 10
  loc_004D6BEB: call Err
  loc_004D6BFC: var_118 = Err
  loc_004D6C18: var_10C = lblProxSorteio.Backdrop
  loc_004D6C1D: var_11C = var_10C
  loc_004D6C2A: If var_11C >= 0 Then GoTo loc_004D6C4F
  loc_004D6C47: var_158 = var_11C
  loc_004D6C4D: GoTo loc_004D6C59
  loc_004D6C4F: var_158 = 0
  loc_004D6C59: 
  loc_004D6C7F: Me = var_10C
  loc_004D6C84: var_124 = var_30
  loc_004D6C91: If var_30 >= 0 Then GoTo loc_004D6CB6
  loc_004D6CAE: var_15C = var_30
  loc_004D6CB4: GoTo loc_004D6CC0
  loc_004D6CB6: var_15C = 0
  loc_004D6CC0: 
  loc_004D6CEE: GoTo loc_004D6D10
  loc_004D6CF0: var_4 = &H1D
  loc_004D6CF9: Resume
  loc_004D6CFF: GoTo loc_004D6D10
  loc_004D6D01: var_4 = &H1F
  loc_004D6D0A: Resume
  loc_004D6D10: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 7, var_30, 004188D4h)
  loc_004D6D1C: GoTo loc_004D6D81
  loc_004D6D80: Exit Sub
  loc_004D6D81: 
End Sub

Public Sub Proc_15_46_4D6DA0
  Dim var_4C As Me
  Dim var_118 As Label
  Dim var_120 As Me
  loc_004D6DC9: var_14 = &H40C3A8
  loc_004D6DD0: var_10 = 0
  loc_004D6DD7: var_C = 0
  loc_004D6DDE: var_4 = 1
  loc_004D6DE5: var_4 = 2
  loc_004D6DEE: On Error Resume Next
  loc_004D6DF4: var_4 = 5
  loc_004D6E00: var_28 = 4DC284h
  loc_004D6E09: var_24 = &H4DC288
  loc_004D6E29: Proc_004A4860(Me, var_4C, 4DC284h)
  loc_004D6E37: var_4 = 9
  loc_004D6E4D: var_4 = 11
  loc_004D6E54: Proc_004A7190(Me, &H4DC288, 4DC284h)
  loc_004D6E6C: Set Me = Proc_004A7190(Me, &H4DC288, 4DC284h)
  loc_004D6E7B: var_4 = 13
  loc_004D6E8E: var_BC = 9
  loc_004D6EE9: call __vbaLateIdStAd(Me, Me, 000003F1h, 00000000h, 4DC284h, Me, Me, 00000001h, 00000001h)
  loc_004D6EFB: var_4 = 15
  loc_004D6F18: Unknown_VTable_Call[edx+50h]
  loc_004D6F2A: If var_118 >= 0 Then GoTo loc_004D6F4F
  loc_004D6F4D: GoTo loc_004D6F59
  loc_004D6F4F: var_148 = 0
  loc_004D6F59: 
  loc_004D6F62: If word ptr var_110 <> 0 Then GoTo loc_004D76EC
  loc_004D6F68: var_4 = &H11
  loc_004D6F82: Unknown_VTable_Call[ecx+38h]
  loc_004D6F94: If var_118 >= 0 Then GoTo loc_004D6FB9
  loc_004D6FB1: var_14C = edx+68h
  loc_004D6FB7: GoTo loc_004D6FC3
  loc_004D6FB9: var_14C = 0
  loc_004D6FC3: 
  loc_004D6FFC: Set var_34 = var_34
  loc_004D7003: .DispID_A
  loc_004D701B: var_4 = &H13
  loc_004D7035: Unknown_VTable_Call[eax+54h]
  loc_004D7047: If var_118 >= 0 Then GoTo loc_004D706C
  loc_004D7064: var_150 = var_118
  loc_004D706A: GoTo loc_004D7076
  loc_004D706C: var_150 = 0
  loc_004D7076: 
  loc_004D7079: var_11C = var_34
  loc_004D707F: var_B4 = "ID_Programacao"
  loc_004D7089: var_BC = 8
  loc_004D70D5: Unknown_VTable_Call[ecx+28h]
  loc_004D70E7: If var_120 >= 0 Then GoTo loc_004D710C
  loc_004D7104: var_154 = var_34
  loc_004D710A: GoTo loc_004D7116
  loc_004D710C: var_154 = 0
  loc_004D7116: 
  loc_004D7119: var_144 = var_38
  loc_004D711F: var_38 = 0
  loc_004D712F: var_4C = 9
  loc_004D716F: Set var_3C = Me
  loc_004D7176: .DispID_A
  loc_004D7198: var_4 = &H15
  loc_004D71B2: Unknown_VTable_Call[ecx+54h]
  loc_004D71C4: If var_118 >= 0 Then GoTo loc_004D71E9
  loc_004D71E1: var_158 = edx+68h
  loc_004D71E7: GoTo loc_004D71F3
  loc_004D71E9: var_158 = 0
  loc_004D71F3: 
  loc_004D71F6: var_11C = var_34
  loc_004D71FC: var_B4 = "Cd_Rodada"
  loc_004D7206: var_BC = 8
  loc_004D7252: Unknown_VTable_Call[edx+28h]
  loc_004D7264: If var_120 >= 0 Then GoTo loc_004D7289
  loc_004D7287: GoTo loc_004D7293
  loc_004D7289: var_15C = 0
  loc_004D7293: 
  loc_004D72AF: Unknown_VTable_Call[eax+34h]
  loc_004D72C1: If var_128 >= 0 Then GoTo loc_004D72E6
  loc_004D72DE: var_160 = var_128
  loc_004D72E4: GoTo loc_004D72F0
  loc_004D72E6: var_160 = 0
  loc_004D72F0: 
  loc_004D72F4: 9 = CInt(var_124)
  loc_004D731D: var_4 = &H17
  loc_004D7337: Unknown_VTable_Call[edx+54h]
  loc_004D7349: If var_118 >= 0 Then GoTo loc_004D736E
  loc_004D736C: GoTo loc_004D7378
  loc_004D736E: var_164 = 0
  loc_004D7378: 
  loc_004D737B: var_11C = var_34
  loc_004D7381: var_B4 = "ID_Programacao"
  loc_004D738B: var_BC = 8
  loc_004D73D7: Unknown_VTable_Call[eax+28h]
  loc_004D73E9: If var_120 >= 0 Then GoTo loc_004D740E
  loc_004D7406: var_168 = var_120
  loc_004D740C: GoTo loc_004D7418
  loc_004D740E: var_168 = 0
  loc_004D7418: 
  loc_004D7434: Unknown_VTable_Call[ecx+34h]
  loc_004D7446: If var_128 >= 0 Then GoTo loc_004D746B
  loc_004D7463: var_16C = var_124
  loc_004D7469: GoTo loc_004D7475
  loc_004D746B: var_16C = 0
  loc_004D7475: 
  loc_004D7479: Var_Ret_1 = CLng(9)
  loc_004D74A1: var_4 = &H19
  loc_004D74C3: Set var_34 = Me
  loc_004D74CE: .DispID_A
  loc_004D74D8: var_34 = 9
  loc_004D74EA: call __vbaDateStr(var_34, var_34, FFFFFDFBh, 00000000h, var_124, 00419CDCh, 00000034h, var_124)
  loc_004D7511: var_4 = &H1B
  loc_004D752C: Set var_34 = Me
  loc_004D7532: var_118 = var_34
  loc_004D7538: var_D4 = "PrÛx"
  loc_004D7542: var_DC = 8
  loc_004D754C: var_C4 = "dd/mm"
  loc_004D7556: var_CC = 8
  loc_004D7569: ecx = 8
  loc_004D757B: var_BC = &H4007
  loc_004D759E: var_E4 = &H420D64
  loc_004D75A8: var_EC = 8
  loc_004D75B2: var_104 = "hh:mm:ss"
  loc_004D75BC: var_10C = 8
  loc_004D75D2: var_8C = 8
  loc_004D75E4: var_FC = &H4007
  loc_004D7607: var_9C = Format(&H4007, var_8C)
  loc_004D761C: var_6C = 8 & Me
  loc_004D762E: var_7C = var_6C & Me
  loc_004D764E: var_2C = CStr(var_7C & Me)
  loc_004D7664: Unknown_VTable_Call[ecx+54h]
  loc_004D7676: If var_34 >= 0 Then GoTo loc_004D769B
  loc_004D7693: var_170 = var_118
  loc_004D7699: GoTo loc_004D76A5
  loc_004D769B: var_170 = 0
  loc_004D76A5: 
  loc_004D76E7: GoTo loc_004D782C
  loc_004D76EC: var_4 = &H1F
  loc_004D76F3: var_B4 = 0
  loc_004D76FD: var_BC = 2
  loc_004D774C: Set var_34 = Me
  loc_004D7753: .DispID_A
  loc_004D7762: var_4 = &H21
  loc_004D7772: var_4 = &H23
  loc_004D7783: var_4 = &H25
  loc_004D778A: var_BC = 0
  loc_004D779B: call __vbaDateVar(9, var_118, Format(9, 9), var_6C, var_8C, var_7C, var_7C)
  loc_004D77A7: var_4 = &H27
  loc_004D77C2: Set var_34 = var_34
  loc_004D77C8: var_118 = var_34
  loc_004D77E2: Unknown_VTable_Call[ecx+54h]
  loc_004D77F4: If var_34 >= 0 Then GoTo loc_004D7819
  loc_004D7811: var_174 = var_118
  loc_004D7817: GoTo loc_004D7823
  loc_004D7819: var_174 = 0
  loc_004D7823: 
  loc_004D782C: GoTo loc_004D7A2E
  loc_004D7831: var_4 = &H2C
  loc_004D7840: var_30 = "ProximaProgramacao"
  loc_004D784E: var_2C = "frmSorteioRandomico"
  loc_004D785C: Proc_004D89D0(var_2C, var_30, ecx)
  loc_004D7861: var_12C = Proc_004D89D0(var_2C, var_30, ecx)
  loc_004D7880: var_178 = Proc_004D89D0(var_2C, var_30, ecx)
  loc_004D788D: If Proc_004D89D0(var_2C, var_30, ecx) = 0 Then GoTo loc_004D78B3
  loc_004D7896: If Proc_004D89D0(var_2C, var_30, ecx) = 0 Then GoTo loc_004D7A0E
  loc_004D78A3: If Proc_004D89D0(var_2C, var_30, ecx) = 0 Then GoTo loc_004D7A1F
  loc_004D78BA: call Err(00419F6Ch, 00000054h, var_118, "PrÛx")
  loc_004D78C5: Set 0 = Err(00419F6Ch, 00000054h, var_118, "PrÛx")
  loc_004D78CB: var_120 = Err(00419F6Ch, 00000054h, var_118, "PrÛx")
  loc_004D78D1: var_74 = 80020004h
  loc_004D78D8: var_7C = 10
  loc_004D78DF: var_64 = 80020004h
  loc_004D78E6: var_6C = 10
  loc_004D78ED: var_54 = 80020004h
  loc_004D78F4: var_5C = 10
  loc_004D78FB: var_44 = 80020004h
  loc_004D7902: var_4C = 10
  loc_004D7909: call Err
  loc_004D7914: Set var_34 = Err
  loc_004D791A: var_118 = var_34
  loc_004D7936: var_114 = lblProxSorteio.Backdrop
  loc_004D793B: var_11C = var_114
  loc_004D7948: If var_34 >= 0 Then GoTo loc_004D796D
  loc_004D7965: var_17C = var_114
  loc_004D796B: GoTo loc_004D7977
  loc_004D796D: var_17C = 0
  loc_004D7977: 
  loc_004D799D: Me = var_114
  loc_004D79A2: var_124 = var_120
  loc_004D79AF: If var_124 >= 0 Then GoTo loc_004D79D4
  loc_004D79CC: var_180 = var_124
  loc_004D79D2: GoTo loc_004D79DE
  loc_004D79D4: var_180 = 0
  loc_004D79DE: 
  loc_004D7A0C: GoTo loc_004D7A2E
  loc_004D7A0E: var_4 = &H30
  loc_004D7A17: Resume
  loc_004D7A1D: GoTo loc_004D7A2E
  loc_004D7A1F: var_4 = &H32
  loc_004D7A28: Resume
  loc_004D7A2E: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_120, 004188D4h, 00000044h, 9, var_120, 004188D4h)
  loc_004D7A3A: GoTo loc_004D7A97
  loc_004D7A96: Exit Sub
  loc_004D7A97: 
End Sub

Public Sub Proc_15_47_4D7AB0
  Dim var_2C As Me
  Dim var_30 As Me
  loc_004D7AD9: var_14 = &H40C520
  loc_004D7AE0: var_10 = 0
  loc_004D7AE7: var_C = 0
  loc_004D7AEE: var_4 = 1
  loc_004D7AF5: var_4 = 2
  loc_004D7AFE: On Error Resume Next
  loc_004D7B04: GoTo loc_004D7D06
  loc_004D7B09: var_4 = 5
  loc_004D7B18: var_28 = "CodigoAntigo"
  loc_004D7B26: var_24 = "frmSorteioRandomico"
  loc_004D7B34: Proc_004D89D0(var_28, edx, var_24)
  loc_004D7B39: var_C8 = Proc_004D89D0(var_28, edx, var_24)
  loc_004D7B58: var_E0 = Proc_004D89D0(var_28, edx, var_24)
  loc_004D7B65: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004D7B8B
  loc_004D7B6E: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004D7CE6
  loc_004D7B7B: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004D7CF7
  loc_004D7B92: call Err(00000001h, edi, esi, ebx)
  loc_004D7B9D: Set var_30 = Err(00000001h, edi, esi, ebx)
  loc_004D7BA3: var_C0 = var_30
  loc_004D7BA9: var_68 = 80020004h
  loc_004D7BB0: var_70 = 10
  loc_004D7BB7: var_58 = 80020004h
  loc_004D7BBE: var_60 = 10
  loc_004D7BC5: var_48 = 80020004h
  loc_004D7BCC: var_50 = 10
  loc_004D7BD3: var_38 = 80020004h
  loc_004D7BDA: var_40 = 10
  loc_004D7BE1: call Err
  loc_004D7BEC: Set var_2C = Err
  loc_004D7BF2: var_B8 = var_2C
  loc_004D7C0E: var_2C.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_004D7C13: var_BC = var_2C.%x3
  loc_004D7C20: If var_2C.%x3 >= 0 Then GoTo loc_004D7C45
  loc_004D7C3D: var_E4 = var_2C.%x3
  loc_004D7C43: GoTo loc_004D7C4F
  loc_004D7C45: var_E4 = 0
  loc_004D7C4F: 
  loc_004D7C75: Me = var_B4
  loc_004D7C7A: var_C4 = var_30
  loc_004D7C87: If var_30 >= 0 Then GoTo loc_004D7CAC
  loc_004D7CA4: var_E8 = var_30
  loc_004D7CAA: GoTo loc_004D7CB6
  loc_004D7CAC: var_E8 = 0
  loc_004D7CB6: 
  loc_004D7CE4: GoTo loc_004D7D06
  loc_004D7CE6: var_4 = 9
  loc_004D7CEF: Resume
  loc_004D7CF5: GoTo loc_004D7D06
  loc_004D7CF7: var_4 = 11
  loc_004D7D00: Resume
  loc_004D7D06: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_004D7D11: GoTo loc_004D7D55
  loc_004D7D54: Exit Sub
  loc_004D7D55: 
End Sub

Public Sub Proc_15_48_4D7D70
  loc_004D7D95: var_4 = &H40C588
  loc_004D7EF3: ReDim var_34(esi To 51)
  loc_004D7EFC: var_3C = "Fl_AguardandoInicio"
  loc_004D7F03: var_44 = 8
  loc_004D7F13: shl ecx, 04h
  loc_004D7F1B: Me.GetTypeInfoCount = Me.GetTypeInfoCount - edi.%x1 = GetIDsOfNames(%x2) 'Ignore this
  loc_004D7F23: ecx = "Fl_AguardandoInicio"
  loc_004D7F2B: var_54 = &H400B
  loc_004D7F3B: shl ecx, 04h
  loc_004D7F3E: var_380 = Me.%x1 = GetIDsOfNames(%x2) 'Ignore this
  loc_004D7F50: Me.GetTypeInfoCount = Me.GetTypeInfoCount - Me.%x1 = GetIDsOfNames(%x2) 'Ignore this
  loc_004D7F52: Me.GetTypeInfoCount = Me.GetTypeInfoCount + 00000010h
  loc_004D7F55: call __vbaVarZero(esi, esi, esi, esi)
  loc_004D7F63: var_5C = "Fl_RodadaEmAndamento"
  loc_004D7F6A: var_64 = 8
  loc_004D7F71: 00000002h = 00000002h - eax+14h
  loc_004D7F77: shl ecx, 04h
  loc_004D7F7A: 00000002h = 00000002h + eax+0Ch
  loc_004D7F7D: ecx = "Fl_RodadaEmAndamento"
  loc_004D7F85: var_6C = ebx+36h
  loc_004D7F8D: var_74 = &H400B
  loc_004D7F94: 00000003h = 00000003h - eax+14h
  loc_004D7F9A: shl ecx, 04h
  loc_004D7F9D: 00000003h = 00000003h + eax+0Ch
  loc_004D7FA0: call __vbaVarZero
  loc_004D7FAE: var_7C = "Fl_SorteioEmAndamento"
  loc_004D7FB5: var_84 = 8
  loc_004D7FBF: 00000004h = 00000004h - eax+14h
  loc_004D7FC8: shl ecx, 04h
  loc_004D7FCB: 00000004h = 00000004h + eax+0Ch
  loc_004D7FCE: ecx = "Fl_SorteioEmAndamento"
  loc_004D7FE1: var_94 = &H400B
  loc_004D7FEB: 00000005h = 00000005h - eax+14h
  loc_004D7FF4: shl ecx, 04h
  loc_004D7FF7: 00000005h = 00000005h + eax+0Ch
  loc_004D7FFA: call __vbaVarZero
  loc_004D8008: var_9C = "Fl_PrimeiraRodada"
  loc_004D8012: var_A4 = 8
  loc_004D801C: 00000006h = 00000006h - eax+14h
  loc_004D8025: shl ecx, 04h
  loc_004D8028: 00000006h = 00000006h + eax+0Ch
  loc_004D802B: ecx = "Fl_PrimeiraRodada"
  loc_004D8035: var_AC = ebx+3Ah
  loc_004D803E: var_B4 = &H400B
  loc_004D804E: 00000007h = 00000007h - eax+14h
  loc_004D8051: shl ecx, 04h
  loc_004D8054: 00000007h = 00000007h + eax+0Ch
  loc_004D8057: call __vbaVarZero
  loc_004D8065: var_BC = "Dt_IniRodada"
  loc_004D806F: var_C4 = 8
  loc_004D807B: 00000008h = 00000008h - eax+14h
  loc_004D807E: shl ecx, 04h
  loc_004D8081: 00000008h = 00000008h + eax+0Ch
  loc_004D8084: ecx = "Dt_IniRodada"
  loc_004D8097: var_D4 = &H4007
  loc_004D80A1: 00000009h = 00000009h - eax+14h
  loc_004D80AA: shl ecx, 04h
  loc_004D80AD: 00000009h = 00000009h + eax+0Ch
  loc_004D80B0: call __vbaVarZero
  loc_004D80BE: var_DC = "Dt_IniProxSorteio"
  loc_004D80C8: var_E4 = 8
  loc_004D80D2: 0000000Ah = 0000000Ah - eax+14h
  loc_004D80DB: shl ecx, 04h
  loc_004D80DE: 0000000Ah = 0000000Ah + eax+0Ch
  loc_004D80E1: ecx = "Dt_IniProxSorteio"
  loc_004D80F4: var_F4 = &H4007
  loc_004D80FE: 0000000Bh = 0000000Bh - eax+14h
  loc_004D8107: shl ecx, 04h
  loc_004D810A: 0000000Bh = 0000000Bh + eax+0Ch
  loc_004D810D: call __vbaVarZero
  loc_004D811B: var_FC = "Dt_IniSorteioAtual"
  loc_004D8125: var_104 = 8
  loc_004D812F: 0000000Ch = 0000000Ch - eax+14h
  loc_004D8138: shl ecx, 04h
  loc_004D813B: 0000000Ch = 0000000Ch + eax+0Ch
  loc_004D813E: ecx =
  loc_004D8148: var_10C = ebx+4Ch
  loc_004D8151: var_114 = &H4007
  loc_004D8161: 0000000Dh = 0000000Dh - eax+14h
  loc_004D8164: shl ecx, 04h
  loc_004D8167: 0000000Dh = 0000000Dh + eax+0Ch
  loc_004D816A: call __vbaVarZero
  loc_004D8178: var_11C = "Dt_UltSorteio"
  loc_004D8182: var_124 = 8
  loc_004D818C: 0000000Eh = 0000000Eh - eax+14h
  loc_004D8195: shl ecx, 04h
  loc_004D8198: 0000000Eh = 0000000Eh + eax+0Ch
  loc_004D819B: ecx = "Dt_UltSorteio"
  loc_004D81AE: var_134 = &H4007
  loc_004D81B8: 0000000Fh = 0000000Fh - eax+14h
  loc_004D81C1: shl ecx, 04h
  loc_004D81C4: 0000000Fh = 0000000Fh + eax+0Ch
  loc_004D81C7: call __vbaVarZero
  loc_004D81D5: var_13C = "ID_ProgramacaoAtual"
  loc_004D81DF: var_144 = 8
  loc_004D81E9: 00000010h = 00000010h - eax+14h
  loc_004D81F2: shl ecx, 04h
  loc_004D81F5: 00000010h = 00000010h + eax+0Ch
  loc_004D81F8: ecx = "ID_ProgramacaoAtual"
  loc_004D8205: var_14C = ebx+5Ch
  loc_004D820B: var_154 = &H4003
  loc_004D8215: 00000011h = 00000011h - eax+14h
  loc_004D821E: shl ecx, 04h
  loc_004D8221: 00000011h = 00000011h + eax+0Ch
  loc_004D8224: call __vbaVarZero
  loc_004D8232: var_15C = "ID_ProxProgramacao"
  loc_004D823C: var_164 = 8
  loc_004D8246: 00000012h = 00000012h - eax+14h
  loc_004D824F: shl ecx, 04h
  loc_004D8252: 00000012h = 00000012h + eax+0Ch
  loc_004D8255: ecx = "ID_ProxProgramacao"
  loc_004D8268: var_174 = &H4003
  loc_004D8278: 00000013h = 00000013h - eax+14h
  loc_004D827B: shl ecx, 04h
  loc_004D827E: 00000013h = 00000013h + eax+0Ch
  loc_004D8281: call __vbaVarZero
  loc_004D828F: var_17C = "Cd_RodadaProgramacao"
  loc_004D8299: var_184 = 8
  loc_004D82A3: 00000014h = 00000014h - eax+14h
  loc_004D82AC: shl ecx, 04h
  loc_004D82AF: 00000014h = 00000014h + eax+0Ch
  loc_004D82B2: ecx = "Cd_RodadaProgramacao"
  loc_004D82C5: var_194 = &H4002
  loc_004D82CF: 00000015h = 00000015h - eax+14h
  loc_004D82D8: shl ecx, 04h
  loc_004D82DB: 00000015h = 00000015h + eax+0Ch
  loc_004D82DE: call __vbaVarZero
  loc_004D82EC: var_19C = "Cd_RodadaProxProgramacao"
  loc_004D82F6: var_1A4 = 8
  loc_004D8300: 00000016h = 00000016h - eax+14h
  loc_004D8309: shl ecx, 04h
  loc_004D830C: 00000016h = 00000016h + eax+0Ch
  loc_004D830F: ecx = "Cd_RodadaProxProgramacao"
  loc_004D831C: var_1AC = ebx+66h
  loc_004D8322: var_1B4 = &H4002
  loc_004D832C: 00000017h = 00000017h - eax+14h
  loc_004D8335: shl ecx, 04h
  loc_004D8338: 00000017h = 00000017h + eax+0Ch
  loc_004D833B: call __vbaVarZero
  loc_004D8349: var_1BC = "rsProgramacao"
  loc_004D8353: var_1C4 = 8
  loc_004D835D: 00000018h = 00000018h - eax+14h
  loc_004D8366: shl ecx, 04h
  loc_004D8369: 00000018h = 00000018h + eax+0Ch
  loc_004D836C: ecx = "rsProgramacao"
  loc_004D837E: Set var_14 = eax
  loc_004D838F: var_1CC = var_14
  loc_004D8395: var_1D4 = &H4009
  loc_004D839F: 00000019h = 00000019h - eax+14h
  loc_004D83A8: shl ecx, 04h
  loc_004D83AB: 00000019h = 00000019h + eax+0Ch
  loc_004D83AE: call __vbaVarZero
  loc_004D83BC: var_1DC = "Fl_Pausa"
  loc_004D83C6: var_1E4 = 8
  loc_004D83D0: 0000001Ah = 0000001Ah - eax+14h
  loc_004D83D9: shl ecx, 04h
  loc_004D83DC: 0000001Ah = 0000001Ah + eax+0Ch
  loc_004D83DF: ecx = "Fl_Pausa"
  loc_004D83F2: var_1F4 = &H400B
  loc_004D8402: 0000001Bh = 0000001Bh - eax+14h
  loc_004D8405: shl ecx, 04h
  loc_004D8408: 0000001Bh = 0000001Bh + eax+0Ch
  loc_004D840B: call __vbaVarZero
  loc_004D8419: var_1FC = "ID_Rodada"
  loc_004D8423: var_204 = 8
  loc_004D842D: 0000001Ch = 0000001Ch - eax+14h
  loc_004D8436: shl ecx, 04h
  loc_004D8439: 0000001Ch = 0000001Ch + eax+0Ch
  loc_004D843C: ecx = "ID_Rodada"
  loc_004D844F: var_214 = &H4003
  loc_004D8459: 0000001Dh = 0000001Dh - eax+14h
  loc_004D8462: shl ecx, 04h
  loc_004D8465: 0000001Dh = 0000001Dh + eax+0Ch
  loc_004D8468: call __vbaVarZero
  loc_004D8476: var_21C = "Cd_Rodada"
  loc_004D8480: var_224 = 8
  loc_004D848A: 0000001Eh = 0000001Eh - eax+14h
  loc_004D8493: shl ecx, 04h
  loc_004D8496: 0000001Eh = 0000001Eh + eax+0Ch
  loc_004D8499: ecx = "Cd_Rodada"
  loc_004D84AC: var_234 = &H4002
  loc_004D84B6: 0000001Fh = 0000001Fh - eax+14h
  loc_004D84BF: shl ecx, 04h
  loc_004D84C2: 0000001Fh = 0000001Fh + eax+0Ch
  loc_004D84C5: call __vbaVarZero
  loc_004D84D3: var_23C = "TipoRodada"
  loc_004D84DD: var_244 = 8
  loc_004D84E7: 00000020h = 00000020h - eax+14h
  loc_004D84F0: shl ecx, 04h
  loc_004D84F3: 00000020h = 00000020h + eax+0Ch
  loc_004D84F6: ecx = "TipoRodada"
  loc_004D84FB: var_254 = &H4003
  loc_004D8519: 00000021h = 00000021h - eax+14h
  loc_004D851C: shl ecx, 04h
  loc_004D851F: 00000021h = 00000021h + eax+0Ch
  loc_004D8522: call __vbaVarZero
  loc_004D8530: var_25C = "StatusRodada"
  loc_004D853A: var_264 = 8
  loc_004D8544: 00000022h = 00000022h - eax+14h
  loc_004D854D: shl ecx, 04h
  loc_004D8550: 00000022h = 00000022h + eax+0Ch
  loc_004D8553: ecx = "StatusRodada"
  loc_004D8566: var_274 = &H4003
  loc_004D8570: 00000023h = 00000023h - eax+14h
  loc_004D8579: shl ecx, 04h
  loc_004D857C: 00000023h = 00000023h + eax+0Ch
  loc_004D857F: call __vbaVarZero
  loc_004D858D: var_27C = "matBolasSorteadas"
  loc_004D8597: var_284 = 8
  loc_004D85A1: 00000024h = 00000024h - eax+14h
  loc_004D85AA: shl ecx, 04h
  loc_004D85AD: 00000024h = 00000024h + eax+0Ch
  loc_004D85B0: ecx = "matBolasSorteadas"
  loc_004D85BE: var_28C = var_378
  loc_004D85D2: var_294 = &H6008
  loc_004D85DC: 00000025h = 00000025h - eax+14h
  loc_004D85E5: shl ecx, 04h
  loc_004D85E8: 00000025h = 00000025h + eax+0Ch
  loc_004D85EB: call __vbaVarZero
  loc_004D85F9: var_29C = "QtBolaSorteada"
  loc_004D8603: var_2A4 = 8
  loc_004D860D: 00000026h = 00000026h - eax+14h
  loc_004D8616: shl ecx, 04h
  loc_004D8619: 00000026h = 00000026h + eax+0Ch
  loc_004D861C: ecx = "QtBolaSorteada"
  loc_004D8632: var_2B4 = &H4002
  loc_004D863C: 00000027h = 00000027h - eax+14h
  loc_004D8645: shl ecx, 04h
  loc_004D8648: 00000027h = 00000027h + eax+0Ch
  loc_004D864B: call __vbaVarZero
  loc_004D8659: var_2BC = "NBolaAtual"
  loc_004D8663: var_2C4 = 8
  loc_004D866D: 00000028h = 00000028h - eax+14h
  loc_004D8676: shl ecx, 04h
  loc_004D8679: 00000028h = 00000028h + eax+0Ch
  loc_004D867C: ecx = "NBolaAtual"
  loc_004D8692: var_2D4 = &H4008
  loc_004D869C: 00000029h = 00000029h - eax+14h
  loc_004D86A5: shl ecx, 04h
  loc_004D86A8: 00000029h = 00000029h + eax+0Ch
  loc_004D86AB: call __vbaVarZero
  loc_004D86B9: var_2DC = "qryAtu_DtHrSorteio"
  loc_004D86C3: var_2E4 = 8
  loc_004D86CD: 0000002Ah = 0000002Ah - eax+14h
  loc_004D86D6: shl ecx, 04h
  loc_004D86D9: 0000002Ah = 0000002Ah + eax+0Ch
  loc_004D86DC: ecx = "qryAtu_DtHrSorteio"
  loc_004D86F1: Set var_18 = eax
  loc_004D8702: var_2EC = var_18
  loc_004D8708: var_2F4 = &H4009
  loc_004D8712: 0000002Bh = 0000002Bh - eax+14h
  loc_004D871B: shl ecx, 04h
  loc_004D871E: 0000002Bh = 0000002Bh + eax+0Ch
  loc_004D8721: call __vbaVarZero
  loc_004D872F: var_2FC = "sp_Creditos"
  loc_004D8739: var_304 = 8
  loc_004D8743: 0000002Ch = 0000002Ch - eax+14h
  loc_004D874C: shl ecx, 04h
  loc_004D874F: 0000002Ch = 0000002Ch + eax+0Ch
  loc_004D8752: ecx = "sp_Creditos"
  loc_004D8767: Set var_1C = eax
  loc_004D8778: var_30C = var_1C
  loc_004D877E: var_314 = &H4009
  loc_004D8788: 0000002Dh = 0000002Dh - eax+14h
  loc_004D8791: shl ecx, 04h
  loc_004D8794: 0000002Dh = 0000002Dh + eax+0Ch
  loc_004D8797: call __vbaVarZero
  loc_004D87A5: var_31C = "TextoEmail_HTM"
  loc_004D87AF: var_324 = 8
  loc_004D87B9: 0000002Eh = 0000002Eh - eax+14h
  loc_004D87C2: shl ecx, 04h
  loc_004D87C5: 0000002Eh = 0000002Eh + eax+0Ch
  loc_004D87C8: ecx = "TextoEmail_HTM"
  loc_004D87DE: var_334 = &H4008
  loc_004D87EE: 0000002Fh = 0000002Fh - eax+14h
  loc_004D87F1: shl ecx, 04h
  loc_004D87F4: 0000002Fh = 0000002Fh + eax+0Ch
  loc_004D87F7: call __vbaVarZero
  loc_004D8805: var_33C = "TextoEmail_TXT"
  loc_004D880F: var_344 = 8
  loc_004D8819: 00000030h = 00000030h - eax+14h
  loc_004D8822: shl ecx, 04h
  loc_004D8825: 00000030h = 00000030h + eax+0Ch
  loc_004D8828: ecx = "TextoEmail_TXT"
  loc_004D883E: var_354 = &H4008
  loc_004D8848: 00000031h = 00000031h - eax+14h
  loc_004D8851: shl ecx, 04h
  loc_004D8854: 00000031h = 00000031h + eax+0Ch
  loc_004D8857: call __vbaVarZero
  loc_004D8865: var_35C = "qryRodada_EmailGanhador"
  loc_004D886F: var_364 = 8
  loc_004D8879: 00000032h = 00000032h - eax+14h
  loc_004D8882: shl ecx, 04h
  loc_004D8885: 00000032h = 00000032h + eax+0Ch
  loc_004D8888: ecx = "qryRodada_EmailGanhador"
  loc_004D88A1: Set var_20 = Me.FontSize = %x1s
  loc_004D88AD: var_36C = var_20
  loc_004D88B3: var_374 = &H4009
  loc_004D88C5: 00000033h = 00000033h - Me.%x1 = GetIDsOfNames(%x2) 'Ignore this
  loc_004D88CA: shl ecx, 04h
  loc_004D88D3: 00000033h = 00000033h + Me.GetTypeInfoCount
  loc_004D88D5: call __vbaVarZero
  loc_004D88E3: var_30 = Array("")
  loc_004D88F8: call __vbaCastObj(var_14, 00419CBCh)
  loc_004D8908: Set var_384 = __vbaCastObj(var_14, 00419CBCh)
  loc_004D8913: call __vbaCastObj(var_18, 0041C3D0h)
  loc_004D891D: Set var_388 = __vbaCastObj(var_18, 0041C3D0h)
  loc_004D8928: call __vbaCastObj(var_1C, 0041C3D0h)
  loc_004D8932: Set var_38C = __vbaCastObj(var_1C, 0041C3D0h)
  loc_004D893D: call __vbaCastObj(var_20, 0041C3D0h)
  loc_004D8947: Set Me = __vbaCastObj(var_20, 0041C3D0h)
  loc_004D894E: call Erase(esi, var_34)
  loc_004D895C: ecx = vbEmpty
  loc_004D8982: GoTo loc_004D89B5
  loc_004D89B4: Exit Sub
  loc_004D89B5: 
End Sub

