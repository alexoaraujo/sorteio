VERSION 5.00
Object = "{00000000-0000-0000-0000-000000000000}##0"; "ssa3d30.ocx"
Begin VB.Form frmSorteioRandomico 'Offset: 0002C0EA
  Caption = "Sorteio Virtual Randômico"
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
  Begin Threed.SSPanel pnlTela 'Offset: 0002C14F
    Left = 0
    Top = 0
    Width = 8265
    Height = 5775
    Tag = "F=0"
    TabIndex = 0
    OleObjectBlob = "frmSorteioRandomico.frx":0000
    Begin Cartela15.ctrlCartela15 Bilhete 'Offset: 0002C1DE
      Left = 3255
      Top = 3255
      Width = 1965
      Height = 1155
      TabIndex = 65
      OleObjectBlob = "frmSorteioRandomico.frx":0066
    End
    Begin VB.Timer tmrHora 'Offset: 0002C3E3
      Enabled = 0   'False
      Interval = 10000
      Left = 0
      Top = 0
    End
    Begin VB.PictureBox CartelaOLD 'Offset: 0002C406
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
    Begin SSDataWidgets_B_OLEDB.SSOleDBCombo cboProgramacao 'Offset: 0002C42E
      Left = 120
      Top = 4680
      Width = 1815
      Height = 300
      TabIndex = 61
      OleObjectBlob = "frmSorteioRandomico.frx":0242
    End
    Begin Threed.SSPanel SSPanel5 'Offset: 0002C843
      Left = 2160
      Top = 4680
      Width = 4170
      Height = 300
      Tag = "F=0"
      TabIndex = 54
      OleObjectBlob = "frmSorteioRandomico.frx":061C
      Begin VB.Label lblAviso 'Offset: 0002C8D3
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
    Begin VB.Timer tmrIniSorteio 'Offset: 0002C910
      Enabled = 0   'False
      Interval = 1000
      Left = 2760
      Top = 840
    End
    Begin VB.Timer tmrSorteio 'Offset: 0002C939
      Enabled = 0   'False
      Interval = 4000
      Left = 5880
      Top = 2880
    End
    Begin Threed.SSPanel pnlBotoes 'Offset: 0002C95F
      Left = 120
      Top = 5040
      Width = 8010
      Height = 600
      Tag = "F=0"
      TabIndex = 2
      OleObjectBlob = "frmSorteioRandomico.frx":0682
      Begin Threed.SSCheck chkEnviarEmail 'Offset: 0002C9F1
        Left = 5640
        Top = 60
        Width = 1335
        Height = 450
        TabIndex = 59
        OleObjectBlob = "frmSorteioRandomico.frx":06E9
      End
      Begin Threed.SSCommand cmdPause 'Offset: 0002CA87
        Left = 1005
        Top = 120
        Width = 375
        Height = 375
        TabIndex = 3
        OleObjectBlob = "frmSorteioRandomico.frx":0758
        ToolTipText = "Ao clicar aqui irá fazer pausa após o término da rodada atual"
      End
      Begin Threed.SSCommand cmdPlay 'Offset: 0002D156
        Left = 630
        Top = 120
        Width = 375
        Height = 375
        TabIndex = 4
        OleObjectBlob = "frmSorteioRandomico.frx":0DC3
        ToolTipText = "Iniciar Rodada"
      End
      Begin Threed.SSCommand cmdVerVenda 'Offset: 0002D7F5
        Left = 1890
        Top = 120
        Width = 375
        Height = 375
        TabIndex = 5
        OleObjectBlob = "frmSorteioRandomico.frx":142E
        ToolTipText = "Atualiza os valores da venda"
      End
      Begin Threed.SSCommand cmdConfRodada 'Offset: 0002DEA6
        Left = 7480
        Top = 120
        Width = 375
        Height = 375
        TabIndex = 6
        OleObjectBlob = "frmSorteioRandomico.frx":1A99
        ToolTipText = "Atualiza os valores da venda"
      End
      Begin Threed.SSCommand cmdCancelar 'Offset: 0002E253
        Left = 1380
        Top = 120
        Width = 375
        Height = 375
        TabIndex = 58
        OleObjectBlob = "frmSorteioRandomico.frx":1DFE
        ToolTipText = "Cancela a Rodada"
      End
      Begin Threed.SSCommand cmdProgramaDia 'Offset: 0002E8F8
        Left = 7080
        Top = 120
        Width = 375
        Height = 375
        TabIndex = 60
        OleObjectBlob = "frmSorteioRandomico.frx":2469
        ToolTipText = "Define programação diária das rodadas"
      End
      Begin Threed.SSCommand cmdProgramacao 'Offset: 0002F26F
        Left = 105
        Top = 120
        Width = 375
        Height = 375
        TabIndex = 64
        OleObjectBlob = "frmSorteioRandomico.frx":2D8E
        ToolTipText = "Atualiza os valores da venda"
      End
      Begin VB.Label lblQtArmado 'Offset: 0002F923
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
    Begin Threed.SSPanel pnlHrAtual 'Offset: 0002F968
      Left = 6360
      Top = 120
      Width = 1770
      Height = 660
      Tag = "F=0"
      TabIndex = 8
      OleObjectBlob = "frmSorteioRandomico.frx":33F9
      Begin VB.Timer tmrRelogio 'Offset: 0002F9FA
        Enabled = 0   'False
        Interval = 1000
        Left = 1575
        Top = 0
      End
      Begin VB.TextBox txtDt_Atual 'Offset: 0002FA20
        Left = 840
        Top = 50
        Width = 855
        Height = 315
        Text = "00:00:00"
        TabIndex = 9
        Alignment = 2 'Center
      End
      Begin VB.Label lblProxSorteio 'Offset: 0002FA50
        Caption = "Próx 00/00 - 00:00:00"
        BackColor = &HC0C0C0&
        Left = 120
        Top = 375
        Width = 1575
        Height = 195
        TabIndex = 57
        BackStyle = 0 'Transparent
      End
      Begin VB.Label Label1 'Offset: 0002FA95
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
    Begin Painel.ctrlPainel Painel 'Offset: 0002FAC8
      Left = 2280
      Top = 600
      Width = 3930
      Height = 2460
      TabIndex = 11
      OleObjectBlob = "frmSorteioRandomico.frx":345F
    End
    Begin Threed.SSPanel pnlNBola 'Offset: 0002FB4A
      Left = 120
      Top = 600
      Width = 2010
      Height = 420
      Tag = "F=0"
      TabIndex = 12
      OleObjectBlob = "frmSorteioRandomico.frx":34BF
      Begin VB.Label lblOrdemBola 'Offset: 0002FBDA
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
    Begin Threed.SSPanel pnlBolaSorteada 'Offset: 0002FC18
      Left = 120
      Top = 1080
      Width = 2010
      Height = 1605
      Tag = "F=0"
      TabIndex = 14
      OleObjectBlob = "frmSorteioRandomico.frx":3525
      Begin VB.Image imgBolaSorteada 'Offset: 0002FCAF
        Left = 360
        Top = 195
        Width = 1260
        Height = 1215
        Stretch = -1  'True
      End
    End
    Begin Threed.SSPanel pnlBolasRecentes 'Offset: 0002FCD5
      Left = 120
      Top = 2760
      Width = 2010
      Height = 765
      Tag = "F=0"
      TabIndex = 15
      OleObjectBlob = "frmSorteioRandomico.frx":358B
      Begin VB.Label Label3 'Offset: 0002FD6D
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
      Begin VB.Label lblBolasRecentes 'Offset: 0002FDB1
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
      Begin VB.Label lblBolasRecentes 'Offset: 0002FDFD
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
      Begin VB.Label lblBolasRecentes 'Offset: 0002FE49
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
      Begin VB.Label lblBolasRecentes 'Offset: 0002FE95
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
    Begin Threed.SSPanel pnlJogandoPara 'Offset: 0002FEE2
      Left = 120
      Top = 3600
      Width = 2010
      Height = 1020
      Tag = "F=0"
      TabIndex = 21
      OleObjectBlob = "frmSorteioRandomico.frx":35F1
      Begin VB.Label lblStatus 'Offset: 0002FF78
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
      Begin VB.Label Label5 'Offset: 0002FFB2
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
    Begin Threed.SSPanel pnlVlCartela 'Offset: 0002FFF5
      Left = 6360
      Top = 840
      Width = 1770
      Height = 435
      Tag = "F=0"
      TabIndex = 24
      OleObjectBlob = "frmSorteioRandomico.frx":3657
      Begin VB.Label Label9 'Offset: 00030089
        Caption = "Preço da Cartela"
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
      Begin VB.Label lblVl_Cartela 'Offset: 000300CD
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
    Begin Threed.SSPanel pnlVlLinha 'Offset: 0003010F
      Left = 6360
      Top = 1350
      Width = 1770
      Height = 435
      Tag = "F=0"
      TabIndex = 27
      OleObjectBlob = "frmSorteioRandomico.frx":36BD
      Begin VB.Label Label7 'Offset: 000301A1
        Caption = "Prêmio da Quina"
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
      Begin VB.Label lblVl_Linha 'Offset: 000301E4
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
    Begin Threed.SSPanel pnlVlBingo 'Offset: 00030224
      Left = 6360
      Top = 1860
      Width = 1770
      Height = 435
      Tag = "F=0"
      TabIndex = 30
      OleObjectBlob = "frmSorteioRandomico.frx":3723
      Begin VB.Label Label11 'Offset: 000302B6
        Caption = "Prêmio do Loto"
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
      Begin VB.Label lblVl_Bingo 'Offset: 000302F9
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
    Begin Threed.SSPanel pnlBolaMaxima 'Offset: 00030339
      Left = 6360
      Top = 3360
      Width = 1770
      Height = 420
      Tag = "F=0"
      TabIndex = 33
      OleObjectBlob = "frmSorteioRandomico.frx":3789
      Begin VB.Label Label17 'Offset: 000303CE
        Caption = "Bola Máxima:"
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
      Begin VB.Label lblQt_BolaMaxima 'Offset: 0003040F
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
    Begin Threed.SSPanel pnlVlSuperBingo 'Offset: 00030452
      Left = 6360
      Top = 2880
      Width = 1770
      Height = 435
      Tag = "F=0"
      TabIndex = 36
      OleObjectBlob = "frmSorteioRandomico.frx":37EF
      Begin VB.Label Label16 'Offset: 000304E9
        Caption = "Prêmio Sup. Loto"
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
      Begin VB.Label lblVl_SuperBingo 'Offset: 0003052E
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
    Begin Threed.SSPanel pnlVlAcumulado 'Offset: 00030573
      Left = 6360
      Top = 2370
      Width = 1770
      Height = 435
      Tag = "F=0"
      TabIndex = 39
      OleObjectBlob = "frmSorteioRandomico.frx":3855
      Begin VB.Label Label14 'Offset: 00030609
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
      Begin VB.Label lblVl_Acumulado 'Offset: 00030647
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
    Begin Threed.SSPanel SSPanel3 'Offset: 0003068B
      Left = 6360
      Top = 3840
      Width = 1770
      Height = 1140
      Tag = "F=0"
      TabIndex = 42
      OleObjectBlob = "frmSorteioRandomico.frx":38BB
      Begin VB.Label lblQtJogador 'Offset: 0003071B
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
      Begin VB.Label Label12 'Offset: 00030758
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
      Begin VB.Label Label8 'Offset: 00030797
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
      Begin VB.Label Label2 'Offset: 000307CE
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
      Begin VB.Label lblCartelaIni 'Offset: 00030805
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
      Begin VB.Label lblCartelaFim 'Offset: 00030843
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
      Begin VB.Label lblQtCartelas 'Offset: 00030881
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
      Begin VB.Label Label10 'Offset: 000308BF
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
      Begin VB.Label Label4 'Offset: 000308FD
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
    Begin Threed.SSPanel SSPanel4 'Offset: 00030941
      Left = 2160
      Top = 120
      Width = 4170
      Height = 420
      Tag = "F=0"
      TabIndex = 52
      OleObjectBlob = "frmSorteioRandomico.frx":3921
      Begin VB.Label lblRodada 'Offset: 000309D1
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
    Begin Threed.SSPanel SSPanel1 'Offset: 00030A0F
      Left = 120
      Top = 120
      Width = 2010
      Height = 420
      Tag = "F=0"
      TabIndex = 55
      OleObjectBlob = "frmSorteioRandomico.frx":3987
      Begin VB.Label lblTipoRodada 'Offset: 00030A9F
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
    Begin Threed.SSCommand cmdDt 'Offset: 00030ADE
      Left = 1950
      Top = 4680
      Width = 195
      Height = 195
      TabIndex = 63
      OleObjectBlob = "frmSorteioRandomico.frx":39ED
    End
  End
End

Attribute VB_Name = "frmSorteioRandomico"

Public Fl_AguardandoInicio As Boolean
Public Fl_RodadaEmAndamento As Boolean
Public Fl_SorteioEmAndamento As Boolean


Private Sub cmdProgramacao_UnknownEvent_9 '4B3B00
  Dim var_2C As Variant
  Dim var_BC As Variant
  Dim var_30 As Err
  Dim var_C4 As Me
  loc_004B3B65: On Error GoTo loc_004B443F
  loc_004B3B7B: If Fl_RodadaEmAndamento Then
  loc_004B3B86:   If Fl_SorteioEmAndamento = 0 Then GoTo loc_004B4383
  loc_004B3B8C: End If
  loc_004B3B93: var_8004 = Proc_11_8_4A7190(1)
  loc_004B3BC7: var_78 = Proc_11_8_4A7190(1)
  loc_004B3C16: frmSorteioRandomico.cboProgramacao.DispID_03F1
  loc_004B3C7F: frmSorteioRandomico.cboProgramacao.DispID_002E = global_92
  loc_004B3D2F: If (Trim(frmSorteioRandomico.cboProgramacao.DispID_FFFFFDFB) <> global_00418F58) Then
  loc_004B3D83:   global_68 = CDate(frmSorteioRandomico.cboProgramacao.DispID_FFFFFDFB)
  loc_004B3DA3: Else
  loc_004B3DB3:   global_68 = global_004DC284
  loc_004B3DBC:   global_72 = global_004DC288
  loc_004B3DBF: End If
  loc_004B3DD6: var_8014 = frmSorteioRandomico.Proc_15_44_4D5EC0(var_B4)
  loc_004B3DFD: var_BC = frmSorteioRandomico.lblProxSorteio
  loc_004B3E40: var_78 = global_68
  loc_004B3E90: var_BC.Caption = CStr("Próx " & Format(global_68, "dd/mm - hh:mm:ss"))
  loc_004B3E95: var_C0 = var_BC
  loc_004B3F1B: var_BC = frmSorteioRandomico.lblProxSorteio
  loc_004B3F30: var_BC.Refresh
  loc_004B3F38: var_C0 = var_BC.Refresh
  loc_004B3FA0: var_2C = global_164.UnkVCall_0000004Ch
  loc_004B3FA5: var_BC = var_2C
  loc_004B3FED: var_78 = "ID_Rodada"
  loc_004B4036: var_C4 = var_2C.UnkVCall_00000030h
  loc_004B4075: var_C8 = var_30
  loc_004B4081: var_88 = global_112
  loc_004B40D4: var_CC = GetPropHsz
  loc_004B4143: var_2C = global_164.UnkVCall_0000004Ch
  loc_004B4148: var_BC = var_2C
  loc_004B4190: var_78 = "Dt_IniSorteio"
  loc_004B41D9: var_C4 = var_2C.UnkVCall_00000030h
  loc_004B4218: var_C8 = var_30
  loc_004B4224: var_88 = global_68
  loc_004B422D: var_84 = global_72
  loc_004B4280: var_CC = GetPropHsz
  loc_004B4323: var_BC = global_164.UnkVCall_00000044h
  loc_004B437E: GoTo loc_004B443A
  loc_004B438A: Beep
  loc_004B4410: MsgBox("Não é posível 'refazer' as programações" & vbCrLf & "com a venda em andamento.", 64, "Sorteio Randômico", 10, 10)
  loc_004B443A: ' Referenced from: 004B437E
  loc_004B443A: GoTo loc_004B463C
  loc_004B443F: ' Referenced from: 004B3B65
  loc_004B444E: var_28 = "cmdProgramacao_Click"
  loc_004B449B: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004B44A4:   If var_10C = 4 Then GoTo loc_004B461C
  loc_004B44B1:   If var_10C = 5 Then GoTo loc_004B462D
  loc_004B44B7:   GoTo loc_004B463C
  loc_004B44C1: Else
  loc_004B44C8:   var_8024 = Err
  loc_004B4517:   var_8028 = Err
  loc_004B4528:   var_BC = Err
  loc_004B4544:   var_B8 = Err.Number
  loc_004B4549:   var_C0 = var_B8
  loc_004B45AB:   Err = var_B8
  loc_004B45B0:   var_C8 = Err
  loc_004B461A:   GoTo loc_004B463C
  loc_004B4625:   var_802C = Resume(-2)
  loc_004B462B:   GoTo loc_004B463C
  loc_004B4636:   var_8030 = Resume(-1)
  loc_004B463C: End If
  loc_004B463C: ' Referenced from: 004B461A
  loc_004B463C: ' Referenced from: 004B462B
  loc_004B463C: Exit Sub
  loc_004B4648: GoTo loc_004B468C
  loc_004B468B: Exit Sub
  loc_004B468C: ' Referenced from: 004B4648
End Sub

Private Sub cmdProgramaDia_UnknownEvent_9 '4B46B0
  Dim var_B8 As Variant
  loc_004B4715: On Error GoTo loc_004B482E
  loc_004B4759: var_B8 = var_E0
  loc_004B47EA: var_BC = frmProgramacao.Show 1, var_7C
  loc_004B4829: GoTo loc_004B4A2B
  loc_004B482E: ' Referenced from: 004B4715
  loc_004B483D: var_28 = "cmdProgramaDia_Click"
  loc_004B488A: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004B4893:   If var_E8 = 4 Then GoTo loc_004B4A0B
  loc_004B48A0:   If var_E8 = 5 Then GoTo loc_004B4A1C
  loc_004B48A6:   GoTo loc_004B4A2B
  loc_004B48B0: Else
  loc_004B48B7:   var_8010 = Err
  loc_004B4906:   var_8014 = Err
  loc_004B4917:   var_B8 = Err
  loc_004B4933:   var_B4 = Err.Number
  loc_004B4938:   var_BC = var_B4
  loc_004B499A:   Err = var_B4
  loc_004B499F:   var_C4 = Err
  loc_004B4A09:   GoTo loc_004B4A2B
  loc_004B4A14:   var_8018 = Resume(-2)
  loc_004B4A1A:   GoTo loc_004B4A2B
  loc_004B4A25:   var_801C = Resume(-1)
  loc_004B4A2B: End If
  loc_004B4A2B: ' Referenced from: 004B4A09
  loc_004B4A2B: ' Referenced from: 004B4A1A
  loc_004B4A2B: Exit Sub
  loc_004B4A36: GoTo loc_004B4A7A
  loc_004B4A79: Exit Sub
  loc_004B4A7A: ' Referenced from: 004B4A36
End Sub

Private Sub tmrHora_Timer() '4B7C50
  Dim var_44 As Variant
  Dim var_F4 As Variant
  Dim var_24 As Variant
  Dim var_48 As Err
  Dim var_FC As Me
  loc_004B7CB5: On Error GoTo loc_004B89DA
  loc_004B7CDC: var_F4 = frmSorteioRandomico.tmrHora
  loc_004B7CF3: var_F4.Enabled = False
  loc_004B7CF8: var_F8 = var_F4
  loc_004B7D4D: If Fl_AguardandoInicio = 0 Then
  loc_004B7D58:   If Fl_SorteioEmAndamento = 0 Then GoTo loc_004B7D6C
  loc_004B7D5A: End If
  loc_004B7D66: global_004DC284 = Proc_11_2_4A1DE0(1, Me, 0)
  loc_004B7D7C: If Fl_RodadaEmAndamento Then
  loc_004B7D87:   If Fl_SorteioEmAndamento = 0 Then
  loc_004B7D9F:     var_F4 = frmSorteioRandomico.cmdVerVenda_UnknownEvent_9
  loc_004B7DE0:   Else
  loc_004B7DE0:   End If
  loc_004B7DF0:   If Fl_SorteioEmAndamento Then
  loc_004B7DFD:     var_A4 = global_004DC284
  loc_004B7E1C:     var_58 = Second(global_004DC284)
  loc_004B7E36:     var_C4 = global_004DC284
  loc_004B7ED5:     If CBool((var_58 = 0) Or (Second(global_004DC284) = 30)) Then
  loc_004B7EFB:       If Proc_5_3_487650(global_112, var_38) Then
  loc_004B7F22:         var_F4 = frmSorteioRandomico.lblRodada
  loc_004B7F4B:         var_A4 = global_116
  loc_004B7F6D:         var_801C = Proc_11_17_4ADD10(var_58, global_116)
  loc_004B7FF0:         var_F4.Caption = CStr("Rodada Nº " & var_58 & " - PAUSADA por " & var_38)
  loc_004B7FF5:         var_F8 = var_F4
  loc_004B807C:         Set var_44 = frmSorteioRandomico.lblRodada
  loc_004B8082:         var_F4 = var_44
  loc_004B8097:         var_F4.Refresh
  loc_004B809F:         var_F8 = var_F4.Refresh
  loc_004B80E7:       End If
  loc_004B80E7:     End If
  loc_004B80E7:   End If
  loc_004B80E7: End If
  loc_004B80F7: var_8020 = global_104(0)
  loc_004B8102: If var_8020 = 0 Then
  loc_004B8124:   global_104.UnkVCall_0000013Ch
  loc_004B812C:   var_F4 = global_104.UnkVCall_0000013Ch
  loc_004B81AA:   var_F4 = SaveProp
  loc_004B81F3:   var_E4 = Recordset().Caption
  loc_004B81F8:   var_F8 = var_E4
  loc_004B824D:   If var_E4 + 1 Then
  loc_004B825F:     var_24 = var_24.WindowState
  loc_004B8267:     var_F4 = var_24
  loc_004B82A3:   End If
  loc_004B82BF:   var_F4 = SaveProp
  loc_004B8308:   var_E4 = var_24.Caption
  loc_004B830D:   var_F8 = var_E4
  loc_004B8362:   If var_E4 + 1 Then
  loc_004B8378:     var_24 = var_24.WindowState
  loc_004B8380:     var_F4 = var_24
  loc_004B83D0:     var_24.Caption = var_44
  loc_004B83D5:     var_F4 = var_24
  loc_004B8417:     var_A4 = "Dt"
  loc_004B8472:     var_FC = var_44.UnkVCall_00000028h
  loc_004B84B1:     var_100 = var_48
  loc_004B84CF:     var_104 = SaveProp
  loc_004B8515:     var_34 = var_58
  loc_004B8536:   Else
  loc_004B8543:     var_34 = global_004DC284
  loc_004B854B:     var_30 = global_004DC288
  loc_004B854E:   End If
  loc_004B854E: End If
  loc_004B855E: If Fl_AguardandoInicio Then
  loc_004B8570: End If
  loc_004B8579: If Fl_RodadaEmAndamento Then
  loc_004B8588:   If Fl_SorteioEmAndamento Then
  loc_004B85B5:     If Fl_AguardandoInicio = 0 Then
  loc_004B85C9:       var_E0 = CInt(2)
  loc_004B85DE:       var_8028 = Proc_11_4_4A3230(global_68)
  loc_004B85E3:     End If
  loc_004B85F3:     var_802C = frmSorteioRandomico.Proc_15_46_4D6DA0(var_E0)
  loc_004B8606:     var_B4 = global_68
  loc_004B8616:     var_A4 = global_004DC284
  loc_004B8645:     var_58 = DateDiff("n", global_004DC284, global_68, 1, 1)
  loc_004B8689:     If (var_58 > 30) Then
  loc_004B86A5:       var_F4 = frmSorteioRandomico.cmdPause_UnknownEvent_9
  loc_004B86E8:       var_8038 = Proc_11_2_4A1DE0(var_100, var_58, var_A8)
  loc_004B86F9:       var_B4 = global_68
  loc_004B8718:       var_4C = var_EC
  loc_004B8788:       If (DateDiff("n", global_68, global_68, 1, 1) > 20) Then
  loc_004B87CC:         var_F4 = var_15C
  loc_004B87FF:         ReDim var_9C(0 To 0)
  loc_004B889D:         var_8048 = Connection.Execute "UPDATE Rodada_Config SET Dt_ProxTurno = " & Proc_11_19_4AE990(var_9C, global_68, var_A0), 10, -1
  loc_004B88A2:         var_F8 = var_8048
  loc_004B8903:       End If
  loc_004B890D:       Fl_AguardandoInicio = &HFFFFFF
  loc_004B8915:     Else
  loc_004B8925:       If Fl_AguardandoInicio = 0 Then
  loc_004B8939:         var_E0 = CInt(5)
  loc_004B894E:         var_8050 = Proc_11_4_4A3230(global_68)
  loc_004B8953:       End If
  loc_004B8953:     End If
  loc_004B8953:   End If
  loc_004B8953: End If
  loc_004B8974: var_F4 = frmSorteioRandomico.tmrHora
  loc_004B898B: var_F4.Enabled = True
  loc_004B8990: var_F8 = var_F4
  loc_004B89D5: GoTo loc_004B8BE0
  loc_004B89DA: ' Referenced from: 004B7CB5
  loc_004B89E9: var_40 = "tmrHora_Timer"
  loc_004B8A36: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004B8A3F:   If var_168 = 4 Then GoTo loc_004B8BC0
  loc_004B8A4C:   If var_168 = 5 Then GoTo loc_004B8BD1
  loc_004B8A52:   GoTo loc_004B8BE0
  loc_004B8A5C: Else
  loc_004B8A63:   var_8058 = Err
  loc_004B8AB5:   var_805C = Err
  loc_004B8AC6:   var_F4 = Err
  loc_004B8AE2:   var_E8 = Err.Number
  loc_004B8AE7:   var_F8 = var_E8
  loc_004B8B4C:   Err = var_E8
  loc_004B8B51:   var_100 = Err
  loc_004B8BBE:   GoTo loc_004B8BE0
  loc_004B8BC9:   var_8060 = Resume(-2)
  loc_004B8BCF:   GoTo loc_004B8BE0
  loc_004B8BDA:   var_8064 = Resume(-1)
  loc_004B8BE0: End If
  loc_004B8BE0: ' Referenced from: 004B8BBE
  loc_004B8BE0: ' Referenced from: 004B8BCF
  loc_004B8BE0: Exit Sub
  loc_004B8BEC: GoTo loc_004B8C49
  loc_004B8C48: Exit Sub
  loc_004B8C49: ' Referenced from: 004B8BEC
End Sub

Private Sub tmrRelogio_Timer() '4B7730
  Dim var_B8 As Variant
  loc_004B7795: On Error GoTo loc_004B79D3
  loc_004B77BC: var_B8 = frmSorteioRandomico.tmrRelogio
  loc_004B77D3: var_B8.Enabled = False
  loc_004B77D8: var_BC = var_B8
  loc_004B7824: var_78 = global_004DC284
  loc_004B7856: global_004DC284 = DateAdd("s", 1, global_004DC284)
  loc_004B7886: var_B8 = frmSorteioRandomico.txtDt_Atual
  loc_004B78AF: var_78 = global_004DC284
  loc_004B78EA: var_B8.Text = Format$(global_004DC284, "HH:MM:SS")
  loc_004B78F2: var_BC = var_B8
  loc_004B796D: var_B8 = frmSorteioRandomico.tmrRelogio
  loc_004B7984: var_B8.Enabled = True
  loc_004B7989: var_BC = var_B8
  loc_004B79CE: GoTo loc_004B7BD0
  loc_004B79D3: ' Referenced from: 004B7795
  loc_004B79E2: var_28 = "tmrRelogio_Timer"
  loc_004B7A2F: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004B7A38:   If var_EC = 4 Then GoTo loc_004B7BB0
  loc_004B7A45:   If var_EC = 5 Then GoTo loc_004B7BC1
  loc_004B7A4B:   GoTo loc_004B7BD0
  loc_004B7A55: Else
  loc_004B7A5C:   var_800C = Err
  loc_004B7AAB:   var_8010 = Err
  loc_004B7ABC:   var_B8 = Err
  loc_004B7AD8:   var_B4 = Err.Number
  loc_004B7ADD:   var_BC = var_B4
  loc_004B7B3F:   Err = var_B4
  loc_004B7B44:   var_C4 = Err
  loc_004B7BAE:   GoTo loc_004B7BD0
  loc_004B7BB9:   var_8014 = Resume(-2)
  loc_004B7BBF:   GoTo loc_004B7BD0
  loc_004B7BCA:   var_8018 = Resume(-1)
  loc_004B7BD0: End If
  loc_004B7BD0: ' Referenced from: 004B7BAE
  loc_004B7BD0: ' Referenced from: 004B7BBF
  loc_004B7BD0: Exit Sub
  loc_004B7BDC: GoTo loc_004B7C20
  loc_004B7C1F: Exit Sub
  loc_004B7C20: ' Referenced from: 004B7BDC
End Sub

Private Sub tmrSorteio_Timer() '4B9E10
  Dim var_CC As Variant
  loc_004B9E75: On Error GoTo loc_004BA149
  loc_004B9E88: var_2C = global_004DC284
  loc_004B9E90: var_28 = global_004DC288
  loc_004B9EA5: If global_156 >= 90 Then
  loc_004B9ECC:   var_CC = frmSorteioRandomico.tmrSorteio
  loc_004B9EE3:   var_CC.Enabled = False
  loc_004B9EE8:   var_D0 = var_CC
  loc_004B9F37:   Fl_RodadaEmAndamento = 0
  loc_004B9F4D:   If global_108 Then
  loc_004B9F4F:     GoTo loc_004BA144
  loc_004B9F54:   End If
  loc_004B9F7B:   var_8004 = frmSorteioRandomico.Proc_15_19_4BA3C0(0, var_C4)
  loc_004B9FA2:   var_CC = frmSorteioRandomico.tmrIniSorteio
  loc_004B9FB9:   var_CC.Enabled = True
  loc_004B9FBE:   var_D0 = var_CC
  loc_004BA008: Else
  loc_004BA029:   var_CC = frmSorteioRandomico.lblAviso
  loc_004BA043:   var_CC.Caption = "Aguarde...Sorteando Bola"
  loc_004BA048:   var_D0 = var_CC
  loc_004BA0AE:   var_CC = frmSorteioRandomico.lblAviso
  loc_004BA0C3:   var_CC.Refresh
  loc_004BA0CB:   var_D0 = var_CC.Refresh
  loc_004BA123:   var_8008 = frmSorteioRandomico.Proc_15_38_4D0750(1)
  loc_004BA129: End If
  loc_004BA139: global_84 = global_004DC284
  loc_004BA141: global_88 = global_004DC288
  loc_004BA144: ' Referenced from: 004B9F4F
  loc_004BA144: GoTo loc_004BA346
  loc_004BA149: ' Referenced from: 004B9E75
  loc_004BA158: var_34 = "tmrSorteio_Timer"
  loc_004BA1A5: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004BA1AE:   If var_104 = 4 Then GoTo loc_004BA326
  loc_004BA1BB:   If var_104 = 5 Then GoTo loc_004BA337
  loc_004BA1C1:   GoTo loc_004BA346
  loc_004BA1CB: Else
  loc_004BA1D2:   var_8010 = Err
  loc_004BA221:   var_8014 = Err
  loc_004BA232:   var_CC = Err
  loc_004BA24E:   var_C8 = Err.Number
  loc_004BA253:   var_D0 = var_C8
  loc_004BA2B5:   Err = var_C8
  loc_004BA2BA:   var_D8 = Err
  loc_004BA324:   GoTo loc_004BA346
  loc_004BA32F:   var_8018 = Resume(-2)
  loc_004BA335:   GoTo loc_004BA346
  loc_004BA340:   var_801C = Resume(-1)
  loc_004BA346: End If
  loc_004BA346: ' Referenced from: 004BA324
  loc_004BA346: ' Referenced from: 004BA335
  loc_004BA346: Exit Sub
  loc_004BA352: GoTo loc_004BA396
  loc_004BA395: Exit Sub
  loc_004BA396: ' Referenced from: 004BA352
End Sub

Private Sub tmrIniSorteio_Timer() '4B8C80
  Dim var_48 As Variant
  Dim var_100 As Variant
  Dim var_4C As Err
  loc_004B8CE5: On Error GoTo loc_004B9B70
  loc_004B8D0C: var_100 = frmSorteioRandomico.tmrIniSorteio
  loc_004B8D23: var_100.Enabled = False
  loc_004B8D28: var_104 = var_100
  loc_004B8D7D: If Fl_RodadaEmAndamento = 0 Then
  loc_004B8D7F:   GoTo loc_004B9B6B
  loc_004B8D84: End If
  loc_004B8D91: var_B8 = global_68
  loc_004B8DA1: var_A8 = global_004DC284
  loc_004B8DD0: var_60 = DateDiff("s", global_004DC284, global_68, 1, 1)
  loc_004B8DE0: var_2C = CLng(var_60)
  loc_004B8E06: var_30 = var_2C
  loc_004B8E24: var_28 = var_2C Mod 0000003Ch
  loc_004B8E3B: var_A8 = var_30
  loc_004B8E5D: var_8010 = Proc_11_17_4ADD10(var_60, var_30)
  loc_004B8E82: var_C8 = var_28
  loc_004B8EA4: var_8014 = Proc_11_17_4ADD10(var_80, var_28)
  loc_004B8EDC: var_3C = var_60 & ":" & var_80
  loc_004B8F0D: var_38 = global_004DC284
  loc_004B8F16: var_34 = global_004DC288
  loc_004B8F26: var_B8 = global_68
  loc_004B8F39: var_A8 = var_38
  loc_004B8FA8: If (DateDiff("s", var_38, global_68, 1, 1) < 1) Then
  loc_004B8FBE:   If global_58 Then
  loc_004B8FCA:     global_58 = 0
  loc_004B8FD0:   End If
  loc_004B8FE0:   global_76 = global_68
  loc_004B8FE6:   global_80 = global_72
  loc_004B8FF3:   var_A8 = var_38
  loc_004B901A:   var_60 = DateAdd("s", 30, var_38)
  loc_004B902D:   global_68 = var_60
  loc_004B9040:   var_8020 = Proc_11_10_4A8C20(var_F8, var_F4)
  loc_004B904A:   Set var_48 = Proc_11_10_4A8C20(var_F8, var_F4)
  loc_004B9069:   var_48.Caption = var_4C
  loc_004B906E:   var_104 = var_48
  loc_004B90B3:   var_A8 = "Qt"
  loc_004B9109:   var_48.var_B0 = Forms
  loc_004B910E:   var_10C = var_4C
  loc_004B914D:   var_110 = var_50
  loc_004B916B:   var_114 = SaveProp
  loc_004B91FC:   If (var_60 < 2) Then
  loc_004B9218:     var_100 = frmSorteioRandomico.AtuInfoRodada
  loc_004B9275:     var_100 = frmSorteioRandomico.lblQtArmado
  loc_004B92B5:     var_A8 = var_38
  loc_004B9301:     var_80 = "O sorteio previsto para " & Format(var_38, "hh:mm:ss")
  loc_004B9337:     var_100.Caption = CStr(var_80 & " não foi realizado.")
  loc_004B933C:     var_104 = var_100
  loc_004B93C3:     Set var_48 = frmSorteioRandomico.tmrIniSorteio
  loc_004B93C9:     var_100 = var_48
  loc_004B93E0:     var_100.Enabled = True
  loc_004B93E5:     var_104 = var_100
  loc_004B9468:     var_100 = var_150
  loc_004B94D3:     var_104 = Connection.Execute "UPDATE Rodadas SET Fl_Interrompida = -1 WHERE ID_Rodada = " & CStr(global_112), var_60, -1
  loc_004B9558:     var_803C = Proc_11_4_4A3230(var_38)
  loc_004B956D:     var_8040 = frmSorteioRandomico.Proc_15_46_4D6DA0(CInt(2))
  loc_004B959A:     var_8044 = frmSorteioRandomico.Proc_15_19_4BA3C0(0, var_F8)
  loc_004B95A9:     If var_F8 Then
  loc_004B95BB:       var_8048 = frmSorteioRandomico.Proc_15_22_4BE0F0(var_48)
  loc_004B95C1:     End If
  loc_004B95C6:   Else
  loc_004B95E7:     var_100 = frmSorteioRandomico.tmrIniSorteio
  loc_004B95FE:     var_100.Enabled = False
  loc_004B9603:     var_104 = var_100
  loc_004B9652:     Fl_SorteioEmAndamento = &HFFFFFF
  loc_004B96C2:     frmSorteioRandomico.cmdDt.Enabled = FFFFFFFFh
  loc_004B973B:     frmSorteioRandomico.cmdProgramacao.Enabled = FFFFFFFFh
  loc_004B9771:     var_8050 = Proc_11_4_4A3230(global_76)
  loc_004B9786:     var_8054 = frmSorteioRandomico.Proc_15_35_4CD2C0(CInt(3))
  loc_004B979C:     var_8058 = frmSorteioRandomico.Proc_15_45_4D64C0(1)
  loc_004B97B2:     var_805C = frmSorteioRandomico.Proc_15_36_4CDC20(1)
  loc_004B97D9:     var_100 = frmSorteioRandomico.tmrSorteio
  loc_004B97F0:     var_100.Enabled = True
  loc_004B97F5:     var_104 = var_100
  loc_004B985B:     var_100 = frmSorteioRandomico.lblRodada
  loc_004B9884:     var_A8 = global_116
  loc_004B98A6:     var_8060 = Proc_11_17_4ADD10(var_60, global_116)
  loc_004B98DB:     var_100.Caption = CStr("Rodada Nº " & var_60)
  loc_004B98E0:     var_104 = var_100
  loc_004B9946:   Else
  loc_004B9967:     var_100 = frmSorteioRandomico.lblRodada
  loc_004B9990:     var_A8 = global_116
  loc_004B99B2:     var_8064 = Proc_11_17_4ADD10(var_60, global_116)
  loc_004B9A13:     var_80 = "Rodada Nº " & var_60 & " - "
  loc_004B9A5E:     var_100.Caption = CStr(var_80 & var_3C & " p/o início do sorteio")
  loc_004B9A63:     var_104 = var_100
  loc_004B9AE4:     var_8068 = Proc_11_14_4AB930(global_112, 3, 3)
  loc_004B9B0A:     var_100 = frmSorteioRandomico.tmrIniSorteio
  loc_004B9B21:     var_100.Enabled = True
  loc_004B9B26:     var_104 = var_100
  loc_004B9B6B:   End If
  loc_004B9B6B: End If
  loc_004B9B6B: GoTo loc_004B9D79
  loc_004B9B70: ' Referenced from: 004B8CE5
  loc_004B9B7F: var_44 = "tmrIniSorteio_Timer"
  loc_004B9BCC: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004B9BD5:   If var_16C = 4 Then GoTo loc_004B9D59
  loc_004B9BE2:   If var_16C = 5 Then GoTo loc_004B9D6A
  loc_004B9BE8:   GoTo loc_004B9D79
  loc_004B9BF2: Else
  loc_004B9BF9:   var_8070 = Err
  loc_004B9C4E:   var_8074 = Err
  loc_004B9C5F:   var_100 = Err
  loc_004B9C7B:   var_FC = Err.Number
  loc_004B9C80:   var_104 = var_FC
  loc_004B9CE5:   Err = var_FC
  loc_004B9CEA:   var_10C = Err
  loc_004B9D57:   GoTo loc_004B9D79
  loc_004B9D62:   var_8078 = Resume(-2)
  loc_004B9D68:   GoTo loc_004B9D79
  loc_004B9D73:   var_807C = Resume(-1)
  loc_004B9D79: End If
  loc_004B9D79: ' Referenced from: 004B9D57
  loc_004B9D79: ' Referenced from: 004B9D68
  loc_004B9D79: Exit Sub
  loc_004B9D85: GoTo loc_004B9DD7
  loc_004B9DD6: Exit Sub
  loc_004B9DD7: ' Referenced from: 004B9D85
End Sub

Private Sub cboProgramacao_UnknownEvent_C '4AFC20
  Dim var_C0 As Err
  loc_004AFC85: On Error GoTo loc_004AFE51
  loc_004AFCA0: Set var_D0 = global_104
  loc_004AFCC8: var_C0 = var_D0.UnkVCall_00000050h
  loc_004AFD1A: var_B8 = var_D0.UnkVCall_00000034h
  loc_004AFD1F: var_C4 = var_B8
  loc_004AFD77: If var_B8 + 1 Then
  loc_004AFDA7:   var_40 = frmSorteioRandomico.cboProgramacao.DispID_0009
  loc_004AFDE8:   var_C0 = var_D0.UnkVCall_0000003Ch
  loc_004AFE36: End If
  loc_004AFE4C: GoTo loc_004B004E
  loc_004AFE51: ' Referenced from: 004AFC85
  loc_004AFE60: var_28 = "cboProgramacao_CloseUp"
  loc_004AFEAD: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004AFEB6:   If var_F8 = 4 Then GoTo loc_004B002E
  loc_004AFEC3:   If var_F8 = 5 Then GoTo loc_004B003F
  loc_004AFEC9:   GoTo loc_004B004E
  loc_004AFED3: Else
  loc_004AFEDA:   var_8008 = Err
  loc_004AFF29:   var_800C = Err
  loc_004AFF3A:   var_C0 = Err
  loc_004AFF56:   var_BC = Err.Number
  loc_004AFF5B:   var_C4 = var_BC
  loc_004AFFBD:   Err = var_BC
  loc_004AFFC2:   var_CC = Err
  loc_004B002C:   GoTo loc_004B004E
  loc_004B0037:   var_8010 = Resume(-2)
  loc_004B003D:   GoTo loc_004B004E
  loc_004B0048:   var_8014 = Resume(-1)
  loc_004B004E: End If
  loc_004B004E: ' Referenced from: 004B002C
  loc_004B004E: ' Referenced from: 004B003D
  loc_004B004E: Exit Sub
  loc_004B0059: GoTo loc_004B009D
  loc_004B009C: Exit Sub
  loc_004B009D: ' Referenced from: 004B0059
End Sub

Private Sub cboProgramacao_UnknownEvent_10 '4B00D0
  Dim var_B8 As Err
  loc_004B0135: On Error GoTo loc_004B01A4
  loc_004B0190: frmSorteioRandomico.cboProgramacao.DispID_000F = FFFFFFFFh
  loc_004B019F: GoTo loc_004B03A1
  loc_004B01A4: ' Referenced from: 004B0135
  loc_004B01B3: var_28 = "cboProgramacao_KeyPress"
  loc_004B0200: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004B0209:   If var_E0 = 4 Then GoTo loc_004B0381
  loc_004B0216:   If var_E0 = 5 Then GoTo loc_004B0392
  loc_004B021C:   GoTo loc_004B03A1
  loc_004B0226: Else
  loc_004B022D:   var_8008 = Err
  loc_004B027C:   var_800C = Err
  loc_004B028D:   var_B8 = Err
  loc_004B02A9:   var_B4 = Err.Number
  loc_004B02AE:   var_BC = var_B4
  loc_004B0310:   Err = var_B4
  loc_004B0315:   var_C4 = Err
  loc_004B037F:   GoTo loc_004B03A1
  loc_004B038A:   var_8010 = Resume(-2)
  loc_004B0390:   GoTo loc_004B03A1
  loc_004B039B:   var_8014 = Resume(-1)
  loc_004B03A1: End If
  loc_004B03A1: ' Referenced from: 004B037F
  loc_004B03A1: ' Referenced from: 004B0390
  loc_004B03A1: Exit Sub
  loc_004B03AC: GoTo loc_004B03F0
  loc_004B03EF: Exit Sub
  loc_004B03F0: ' Referenced from: 004B03AC
End Sub

Private Sub Form_Load() '4B4F50
  Dim var_50 As Variant
  Dim var_F0 As Global
  Dim var_F8 As App
  Dim var_100 As Global
  Dim var_110 As Global
  Dim var_118 As App
  Dim var_124 As Command
  Dim var_58 As 0
  Dim var_F4 As Me
  Dim var_128 As Command
  Dim var_12C As Command
  Dim var_EC As Variant
  Dim var_54 As Err
  loc_004B4FB5: On Error GoTo loc_004B6CBD
  loc_004B4FD6: Set var_50 = Form()
  loc_004B4FE0: var_8004 = Proc_3_0_481A90(var_50, 1, Me)
  loc_004B5002: var_24 = var_50.Caption
  loc_004B5007: var_EC = var_24
  loc_004B5077: var_F0 = var_170
  loc_004B5090: var_50 = Global.App
  loc_004B5095: var_F4 = var_50
  loc_004B50F0: var_DC = var_50.Major
  loc_004B50F8: var_FC = var_DC
  loc_004B516E: var_100 = var_17C
  loc_004B5187: var_54 = Global.App
  loc_004B518C: var_104 = var_54
  loc_004B51E7: var_E0 = var_54.Minor
  loc_004B51EF: var_10C = var_E0
  loc_004B5265: var_110 = var_188
  loc_004B527E: var_58 = Global.App
  loc_004B5283: var_114 = var_58
  loc_004B52C2: var_118 = var_58
  loc_004B52DE: var_E4 = var_118.Revision
  loc_004B52E6: var_11C = var_E4
  loc_004B5412: var_118.Caption = var_24 & " (" & CStr(var_DC) & "." & CStr(var_E0) & "." & CStr(var_E4) & global_0041A7EC
  loc_004B54A8: Fl_AguardandoInicio = &HFFFFFF
  loc_004B54B8: global_58 = &HFFFFFF
  loc_004B54C8: Fl_RodadaEmAndamento = 0
  loc_004B54D8: Fl_SorteioEmAndamento = 0
  loc_004B54E8: global_108 = 0
  loc_004B54F8: global_116 = 0
  loc_004B550E: var_803C = frmSorteioRandomico.Proc_15_21_4BCDF0(0)
  loc_004B5520: var_8040 = CreateObject(global_0041C3E0)
  loc_004B552B: Set var_50 = CreateObject(global_0041C3E0)
  loc_004B553C: Set global_180 = var_50
  loc_004B5563: Set var_124 = CreateObject(global_0041C3E0)
  loc_004B55A7: var_A0 = var_198
  loc_004B55F5: Command.ActiveConnection = var_A0
  loc_004B55FA: var_EC = var_124
  loc_004B564E: Command.CommandType = var_A0
  loc_004B5653: var_EC = var_124
  loc_004B56AA: Command.CommandText = "INSERT INTO Rodada_EmailGanhador (ID_Rodada) VALUES(?)"
  loc_004B56AF: var_EC = var_124
  loc_004B5705: var_54 = Command.Parameters
  loc_004B570A: var_F0 = var_54
  loc_004B57B5: var_EC = Command.CreateParameter "ID_Rodada", 3, 1
  loc_004B57F4: var_148 = var_50
  loc_004B5822: var_58.var_58 = Forms
  loc_004B5827: var_F8 = var_54
  loc_004B588E: Command.Prepared = 10
  loc_004B5893: var_EC = var_124
  loc_004B58F1: var_804C = CreateObject(global_0041C3E0)
  loc_004B58FC: Set var_50 = CreateObject(global_0041C3E0)
  loc_004B590D: Set global_168 = var_50
  loc_004B5934: Set var_128 = CreateObject(global_0041C3E0)
  loc_004B5978: var_A0 = var_1B8
  loc_004B59C6: Command.ActiveConnection = var_A0
  loc_004B59CB: var_EC = var_128
  loc_004B5A1F: Command.CommandType = var_A0
  loc_004B5A24: var_EC = var_128
  loc_004B5A7B: Command.CommandText = "sp_Creditos"
  loc_004B5A80: var_EC = var_128
  loc_004B5AD6: var_54 = Command.Parameters
  loc_004B5ADB: var_F0 = var_54
  loc_004B5B86: var_EC = Command.CreateParameter "Cd_Jogador", 3, 1
  loc_004B5BC5: var_14C = var_50
  loc_004B5BF3: var_58.var_58 = Forms
  loc_004B5BF8: var_F8 = var_54
  loc_004B5C61: var_54 = Command.Parameters
  loc_004B5C66: var_F0 = var_54
  loc_004B5D11: var_EC = Command.CreateParameter "Qt", 3, 1
  loc_004B5D7E: var_58.var_58 = Forms
  loc_004B5D83: var_F8 = var_54
  loc_004B5DEC: var_54 = Command.Parameters
  loc_004B5DF1: var_F0 = var_54
  loc_004B5E9C: var_EC = Command.CreateParameter "Valor", 5, 1
  loc_004B5F09: var_58.var_58 = Forms
  loc_004B5F0E: var_F8 = var_54
  loc_004B5F77: var_54 = Command.Parameters
  loc_004B5F7C: var_F0 = var_54
  loc_004B6027: var_EC = Command.CreateParameter "ID", 16, 1
  loc_004B6094: var_58.var_58 = Forms
  loc_004B6099: var_F8 = var_54
  loc_004B6102: var_54 = Command.Parameters
  loc_004B6107: var_F0 = var_54
  loc_004B614C: var_A0 = global_00418F58
  loc_004B61B8: var_EC = Command.CreateParameter "Obs", 200, 1
  loc_004B6225: var_58.var_58 = Forms
  loc_004B622A: var_F8 = var_54
  loc_004B6293: var_54 = Command.Parameters
  loc_004B6298: var_F0 = var_54
  loc_004B62DD: var_A0 = global_00418F58
  loc_004B6346: var_EC = Command.CreateParameter "Cd_Usuario", 129, 1
  loc_004B63B3: var_58.var_58 = Forms
  loc_004B63B8: var_F8 = var_54
  loc_004B641F: Command.Prepared = 8
  loc_004B6424: var_EC = var_128
  loc_004B6482: var_806C = CreateObject(global_0041C3E0)
  loc_004B648D: Set var_50 = CreateObject(global_0041C3E0)
  loc_004B649D: Set global_164 = var_50
  loc_004B64C4: Set var_12C = CreateObject(global_0041C3E0)
  loc_004B6508: var_A0 = var_214
  loc_004B6556: Command.ActiveConnection = var_A0
  loc_004B655B: var_EC = var_12C
  loc_004B65AF: Command.CommandType = var_A0
  loc_004B65B4: var_EC = var_12C
  loc_004B660B: Command.CommandText = "UPDATE Rodadas SET Dt_IniSorteio = ? WHERE ID_Rodada = ?"
  loc_004B6610: var_EC = var_12C
  loc_004B6666: var_54 = Command.Parameters
  loc_004B666B: var_F0 = var_54
  loc_004B6716: var_EC = Command.CreateParameter "Dt_IniSorteio", 7, 1
  loc_004B6755: var_164 = var_50
  loc_004B6783: var_58.var_58 = Forms
  loc_004B6788: var_F8 = var_54
  loc_004B67F1: var_54 = Command.Parameters
  loc_004B67F6: var_F0 = var_54
  loc_004B68A1: var_EC = Command.CreateParameter "ID_Rodada", 3, 1
  loc_004B690E: var_58.var_58 = Forms
  loc_004B6913: var_F8 = var_54
  loc_004B698E: var_EC = frmSorteioRandomico.tmrHora_Timer
  loc_004B69E0: var_EC = frmSorteioRandomico.tmrRelogio_Timer
  loc_004B6A3D: var_EC = frmSorteioRandomico.lblRodada
  loc_004B6A57: var_EC.Caption = "AGUARDANDO PARA INICIAR RODADAS"
  loc_004B6A5C: var_F0 = var_EC
  loc_004B6AC2: var_EC = frmSorteioRandomico.lblRodada
  loc_004B6AE1: var_F0 = var_EC
  loc_004B6B47: var_EC = frmSorteioRandomico.lblAviso
  loc_004B6B61: var_EC.Caption = "<<  Selecione a programação"
  loc_004B6B66: var_F0 = var_EC
  loc_004B6BCC: var_EC = frmSorteioRandomico.lblAviso
  loc_004B6BE6: var_EC.ForeColor = var_9C
  loc_004B6BEB: var_F0 = var_EC
  loc_004B6C51: var_EC = frmSorteioRandomico.lblAviso
  loc_004B6C70: var_F0 = var_EC
  loc_004B6CB8: GoTo loc_004B6ECF
  loc_004B6CBD: ' Referenced from: 004B4FB5
  loc_004B6CCC: var_28 = "Form_Load"
  loc_004B6D19: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004B6D22:   If var_258 = 4 Then GoTo loc_004B6EAF
  loc_004B6D2F:   If var_258 = 5 Then GoTo loc_004B6EC0
  loc_004B6D35:   GoTo loc_004B6ECF
  loc_004B6D3F: Else
  loc_004B6D46:   var_8088 = Err
  loc_004B6D9E:   var_808C = Err
  loc_004B6DAF:   var_EC = Err
  loc_004B6DCB:   var_E8 = Err.Number
  loc_004B6DD0:   var_F0 = var_E8
  loc_004B6E38:   Err = var_E8
  loc_004B6E3D:   var_F8 = Err
  loc_004B6EAD:   GoTo loc_004B6ECF
  loc_004B6EB8:   var_8090 = Resume(-2)
  loc_004B6EBE:   GoTo loc_004B6ECF
  loc_004B6EC9:   var_8094 = Resume(-1)
  loc_004B6ECF: End If
  loc_004B6ECF: ' Referenced from: 004B6EAD
  loc_004B6ECF: ' Referenced from: 004B6EBE
  loc_004B6ECF: Exit Sub
  loc_004B6EDA: GoTo loc_004B6F4C
  loc_004B6F4B: Exit Sub
  loc_004B6F4C: ' Referenced from: 004B6EDA
End Sub

Private Sub Form_Unload(Cancel As Integer) '4B6F90
  Dim var_E8 As Variant
  loc_004B6FF5: On Error GoTo loc_004B74B2
  loc_004B700B: If Fl_RodadaEmAndamento Then
  loc_004B7018:   Beep
  loc_004B7070:   var_70 = "Sorteio Virtual Randômico"
  loc_004B70D3:   var_60 = "A rodada está em andamento." & Chr(13) & "Sair mesmo assim ?"
  loc_004B70DA:   MsgBox(var_60, 292, var_70, var_80, var_90)
  loc_004B7120:   If (MsgBox(var_60, 292, var_70, var_80, var_90) = 7) Then
  loc_004B7136:   Else
  loc_004B7158:     var_8004 = frmSorteioRandomico.Proc_15_18_4B0730(0)
  loc_004B7167:   End If
  loc_004B71A5:   var_E8 = var_110
  loc_004B7202:   var_EC = Global.Unload var_114
  loc_004B7285:   var_E8 = var_11C
  loc_004B72E2:   var_EC = Global.Unload var_120
  loc_004B7348:   var_E8 = frmSorteioRandomico.tmrHora
  loc_004B735F:   var_E8.Enabled = False
  loc_004B7364:   var_EC = var_E8
  loc_004B73CA:   var_E8 = frmSorteioRandomico.tmrIniSorteio
  loc_004B73E1:   var_E8.Enabled = False
  loc_004B73E6:   var_EC = var_E8
  loc_004B744C:   var_E8 = frmSorteioRandomico.tmrSorteio
  loc_004B7463:   var_E8.Enabled = False
  loc_004B7468:   var_EC = var_E8
  loc_004B74AD: End If
  loc_004B74AD: GoTo loc_004B76AF
  loc_004B74B2: ' Referenced from: 004B6FF5
  loc_004B74C1: var_28 = "Form_Unload"
  loc_004B750E: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004B7517:   If var_134 = 4 Then GoTo loc_004B768F
  loc_004B7524:   If var_134 = 5 Then GoTo loc_004B76A0
  loc_004B752A:   GoTo loc_004B76AF
  loc_004B7534: Else
  loc_004B753B:   var_8024 = Err
  loc_004B758A:   var_8028 = Err
  loc_004B759B:   var_E8 = Err
  loc_004B75B7:   var_E4 = Err.Number
  loc_004B75BC:   var_EC = var_E4
  loc_004B761E:   Err = var_E4
  loc_004B7623:   var_F4 = Err
  loc_004B768D:   GoTo loc_004B76AF
  loc_004B7698:   var_802C = Resume(-2)
  loc_004B769E:   GoTo loc_004B76AF
  loc_004B76A9:   var_8030 = Resume(-1)
  loc_004B76AF: End If
  loc_004B76AF: ' Referenced from: 004B768D
  loc_004B76AF: ' Referenced from: 004B769E
  loc_004B76AF: Exit Sub
  loc_004B76BA: GoTo loc_004B7709
  loc_004B7708: Exit Sub
  loc_004B7709: ' Referenced from: 004B76BA
End Sub

Private Sub cmdCancelar_UnknownEvent_9 '4B0420
  Dim var_B8 As Err
  loc_004B0485: On Error GoTo loc_004B04C1
  loc_004B04AD: var_8004 = frmSorteioRandomico.Proc_15_18_4B0730(10)
  loc_004B04BC: GoTo loc_004B06BE
  loc_004B04C1: ' Referenced from: 004B0485
  loc_004B04D0: var_28 = "cmdCancelar_Click"
  loc_004B051D: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004B0526:   If var_E0 = 4 Then GoTo loc_004B069E
  loc_004B0533:   If var_E0 = 5 Then GoTo loc_004B06AF
  loc_004B0539:   GoTo loc_004B06BE
  loc_004B0543: Else
  loc_004B054A:   var_800C = Err
  loc_004B0599:   var_8010 = Err
  loc_004B05AA:   var_B8 = Err
  loc_004B05C6:   var_B4 = Err.Number
  loc_004B05CB:   var_BC = var_B4
  loc_004B062D:   Err = var_B4
  loc_004B0632:   var_C4 = Err
  loc_004B069C:   GoTo loc_004B06BE
  loc_004B06A7:   var_8014 = Resume(-2)
  loc_004B06AD:   GoTo loc_004B06BE
  loc_004B06B8:   var_8018 = Resume(-1)
  loc_004B06BE: End If
  loc_004B06BE: ' Referenced from: 004B069C
  loc_004B06BE: ' Referenced from: 004B06AD
  loc_004B06BE: Exit Sub
  loc_004B06C9: GoTo loc_004B070D
  loc_004B070C: Exit Sub
  loc_004B070D: ' Referenced from: 004B06C9
End Sub

Private Sub cmdVerVenda_UnknownEvent_9 '4B4AA0
  Dim var_BC As Err
  loc_004B4B05: On Error GoTo loc_004B4CD5
  loc_004B4B23: var_24 = Proc_11_9_4A7BA0(global_112)
  loc_004B4B31: If var_24 <> True Then
  loc_004B4B42:   If var_24 >= 10 Then
  loc_004B4B4F:     Beep
  loc_004B4B5C:     Beep
  loc_004B4BDA:     MsgBox("Jogo Já Iniciado !!!", 64, "VER VALORES VENDA", 10, 10)
  loc_004B4C00:   Else
  loc_004B4C05:   Else
  loc_004B4C0C:     Beep
  loc_004B4C19:     Beep
  loc_004B4C97:     MsgBox("Não Existe Rodada Iniciada !!!", 64, "VER VALORES VENDA", 10, 10)
  loc_004B4CBA:   Else
  loc_004B4CCA:     var_8008 = frmSorteioRandomico.Proc_15_23_4BF5E0(global_004DC284, 1)
  loc_004B4CD0:   End If
  loc_004B4CD0: End If
  loc_004B4CD0: GoTo loc_004B4ED2
  loc_004B4CD5: ' Referenced from: 004B4B05
  loc_004B4CE4: var_2C = "cmdVerVenda_Click"
  loc_004B4D31: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004B4D3A:   If var_E4 = 4 Then GoTo loc_004B4EB2
  loc_004B4D47:   If var_E4 = 5 Then GoTo loc_004B4EC3
  loc_004B4D4D:   GoTo loc_004B4ED2
  loc_004B4D57: Else
  loc_004B4D5E:   var_8010 = Err
  loc_004B4DAD:   var_8014 = Err
  loc_004B4DBE:   var_BC = Err
  loc_004B4DDA:   var_B8 = Err.Number
  loc_004B4DDF:   var_C0 = var_B8
  loc_004B4E41:   Err = var_B8
  loc_004B4E46:   var_C8 = Err
  loc_004B4EB0:   GoTo loc_004B4ED2
  loc_004B4EBB:   var_8018 = Resume(-2)
  loc_004B4EC1:   GoTo loc_004B4ED2
  loc_004B4ECC:   var_801C = Resume(-1)
  loc_004B4ED2: End If
  loc_004B4ED2: ' Referenced from: 004B4EB0
  loc_004B4ED2: ' Referenced from: 004B4EC1
  loc_004B4ED2: Exit Sub
  loc_004B4EDD: GoTo loc_004B4F21
  loc_004B4F20: Exit Sub
  loc_004B4F21: ' Referenced from: 004B4EDD
End Sub

Private Sub cmdPause_UnknownEvent_9 '4B2140
  Dim var_B8 As Variant
  loc_004B21A5: On Error GoTo loc_004B2399
  loc_004B21B5: global_108 = &HFFFFFF
  loc_004B2213: frmSorteioRandomico.cmdPause.Enabled = 0
  loc_004B227A: frmSorteioRandomico.cmdPlay.Enabled = FFFFFFFFh
  loc_004B22AA: var_B8 = frmSorteioRandomico.lblProxSorteio
  loc_004B22C4: var_B8.Caption = "Próx"
  loc_004B22C9: var_BC = var_B8
  loc_004B232F: var_B8 = frmSorteioRandomico.lblProxSorteio
  loc_004B2344: var_B8.Refresh
  loc_004B234C: var_BC = var_B8.Refresh
  loc_004B2394: GoTo loc_004B2596
  loc_004B2399: ' Referenced from: 004B21A5
  loc_004B23A8: var_28 = "cmdPause_Click"
  loc_004B23F5: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004B23FE:   If var_E8 = 4 Then GoTo loc_004B2576
  loc_004B240B:   If var_E8 = 5 Then GoTo loc_004B2587
  loc_004B2411:   GoTo loc_004B2596
  loc_004B241B: Else
  loc_004B2422:   var_8008 = Err
  loc_004B2471:   var_800C = Err
  loc_004B2482:   var_B8 = Err
  loc_004B249E:   var_B4 = Err.Number
  loc_004B24A3:   var_BC = var_B4
  loc_004B2505:   Err = var_B4
  loc_004B250A:   var_C4 = Err
  loc_004B2574:   GoTo loc_004B2596
  loc_004B257F:   var_8010 = Resume(-2)
  loc_004B2585:   GoTo loc_004B2596
  loc_004B2590:   var_8014 = Resume(-1)
  loc_004B2596: End If
  loc_004B2596: ' Referenced from: 004B2574
  loc_004B2596: ' Referenced from: 004B2585
  loc_004B2596: Exit Sub
  loc_004B25A1: GoTo loc_004B25E5
  loc_004B25E4: Exit Sub
  loc_004B25E5: ' Referenced from: 004B25A1
End Sub

Private Sub cmdDt_UnknownEvent_9 '4B1690
  Dim var_2C As Variant
  Dim var_BC As Variant
  Dim var_30 As Err
  Dim var_C4 As Me
  loc_004B16F5: On Error GoTo loc_004B1ECD
  loc_004B1753: frmSorteioRandomico.cmdDt.Enabled = 0
  loc_004B1772: If Fl_RodadaEmAndamento Then
  loc_004B177D:   If Fl_SorteioEmAndamento = 0 Then
  loc_004B177F:     GoTo loc_004B1E61
  loc_004B1784:   End If
  loc_004B1784: End If
  loc_004B17CC: var_24 = frmSorteioRandomico.cboProgramacao.DispID_FFFFFDFB
  loc_004B17ED: GoTo loc_004B17F9
  loc_004B182C: If 0 Then
  loc_004B1884:   global_68 = CDate(frmSorteioRandomico.cboProgramacao.DispID_FFFFFDFB)
  loc_004B18B9:   var_800C = frmSorteioRandomico.Proc_15_44_4D5EC0(var_B4)
  loc_004B18E0:   var_BC = frmSorteioRandomico.lblProxSorteio
  loc_004B1923:   var_78 = global_68
  loc_004B1973:   var_BC.Caption = CStr("Próx " & Format(global_68, "dd/mm - hh:mm:ss"))
  loc_004B1978:   var_C0 = var_BC
  loc_004B19FE:   var_BC = frmSorteioRandomico.lblProxSorteio
  loc_004B1A13:   var_BC.Refresh
  loc_004B1A1B:   var_C0 = var_BC.Refresh
  loc_004B1A83:   var_2C = global_164.UnkVCall_0000004Ch
  loc_004B1A88:   var_BC = var_2C
  loc_004B1AD0:   var_78 = "ID_Rodada"
  loc_004B1B19:   var_C4 = var_2C.UnkVCall_00000030h
  loc_004B1B58:   var_C8 = var_30
  loc_004B1B64:   var_88 = global_112
  loc_004B1BB7:   var_CC = GetPropHsz
  loc_004B1C26:   var_2C = global_164.UnkVCall_0000004Ch
  loc_004B1C2B:   var_BC = var_2C
  loc_004B1C73:   var_78 = "Dt_IniSorteio"
  loc_004B1CBC:   var_C4 = var_2C.UnkVCall_00000030h
  loc_004B1CFB:   var_C8 = var_30
  loc_004B1D07:   var_88 = global_68
  loc_004B1D10:   var_84 = global_72
  loc_004B1D63:   var_CC = GetPropHsz
  loc_004B1E06:   var_BC = global_164.UnkVCall_00000044h
  loc_004B1E61: End If
  loc_004B1E61: ' Referenced from: 004B177F
  loc_004B1EB9: frmSorteioRandomico.cmdDt.Enabled = FFFFFFFFh
  loc_004B1EC8: GoTo loc_004B20CA
  loc_004B1ECD: ' Referenced from: 004B16F5
  loc_004B1EDC: var_28 = "cmdDt_Click"
  loc_004B1F29: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004B1F32:   If var_110 = 4 Then GoTo loc_004B20AA
  loc_004B1F3F:   If var_110 = 5 Then GoTo loc_004B20BB
  loc_004B1F45:   GoTo loc_004B20CA
  loc_004B1F4F: Else
  loc_004B1F56:   var_8014 = Err
  loc_004B1FA5:   var_8018 = Err
  loc_004B1FB6:   var_BC = Err
  loc_004B1FD2:   var_B8 = Err.Number
  loc_004B1FD7:   var_C0 = var_B8
  loc_004B2039:   Err = var_B8
  loc_004B203E:   var_C8 = Err
  loc_004B20A8:   GoTo loc_004B20CA
  loc_004B20B3:   var_801C = Resume(-2)
  loc_004B20B9:   GoTo loc_004B20CA
  loc_004B20C4:   var_8020 = Resume(-1)
  loc_004B20CA: End If
  loc_004B20CA: ' Referenced from: 004B20A8
  loc_004B20CA: ' Referenced from: 004B20B9
  loc_004B20CA: Exit Sub
  loc_004B20D6: GoTo loc_004B211A
  loc_004B2119: Exit Sub
  loc_004B211A: ' Referenced from: 004B20D6
End Sub

Private Sub cmdPlay_UnknownEvent_9 '4B2610
  Dim var_30 As Variant
  Dim var_174 As Variant
  Dim var_34 As Err
  Dim var_17C As Me
  loc_004B2675: On Error GoTo loc_004B384A
  loc_004B268B: If Fl_RodadaEmAndamento Then
  loc_004B269B:   global_108 = 0
  loc_004B270B:   frmSorteioRandomico.cmdPlay.Enabled = 0
  loc_004B2784:   frmSorteioRandomico.cmdPause.Enabled = FFFFFFFFh
  loc_004B27FD:   frmSorteioRandomico.cmdCancelar.Enabled = FFFFFFFFh
  loc_004B282D:   var_174 = frmSorteioRandomico.lblProxSorteio
  loc_004B2870:   var_EC = global_68
  loc_004B28C9:   var_174.Caption = CStr("Próx " & Format(global_68, "dd/mm - hh:mm:ss"))
  loc_004B28CE:   var_178 = var_174
  loc_004B2938: Else
  loc_004B2955:   var_168 = global_104.UnkVCall_00000034h
  loc_004B295A:   var_174 = var_168
  loc_004B29AC:   var_16C = global_104.UnkVCall_00000050h
  loc_004B29B1:   var_178 = var_16C
  loc_004B2A09:   If var_16C + 1 = 0 Then
  loc_004B2A16:     Beep
  loc_004B2A82:     var_54 = "Não há programações definidas."
  loc_004B2A9D:     MsgBox(var_54, 48, "Sorteio Randômico", var_74, 10)
  loc_004B2AC6:   Else
  loc_004B2AE0:     var_30 = global_104.UnkVCall_00000054h
  loc_004B2AE5:     var_174 = var_30
  loc_004B2B2A:     var_EC = "Situacao"
  loc_004B2B85:     var_17C = var_30.UnkVCall_00000028h
  loc_004B2BC4:     var_180 = var_34
  loc_004B2BE2:     var_184 = SaveProp
  loc_004B2C45:     var_38 = global_104.UnkVCall_00000054h
  loc_004B2C4A:     var_188 = var_38
  loc_004B2C8F:     var_10C = "Situacao"
  loc_004B2CEA:     var_190 = var_38.UnkVCall_00000028h
  loc_004B2D29:     var_194 = var_3C
  loc_004B2D47:     var_198 = SaveProp
  loc_004B2DAA:     var_40 = global_104.UnkVCall_00000054h
  loc_004B2DAF:     var_19C = var_40
  loc_004B2DF4:     var_12C = "Situacao"
  loc_004B2E4F:     var_1A4 = var_40.UnkVCall_00000028h
  loc_004B2E8E:     var_1A8 = var_44
  loc_004B2EAF:     var_1AC = SaveProp
  loc_004B2FB9:     If CBool((var_54 = 1) Or (var_74 = 6) Or (var_A4 = 2)) Then
  loc_004B2FD9:       var_30 = global_104.UnkVCall_00000054h
  loc_004B2FDE:       var_174 = var_30
  loc_004B3023:       var_EC = "Dt"
  loc_004B307E:       var_17C = var_30.UnkVCall_00000028h
  loc_004B30BD:       var_180 = var_34
  loc_004B30DB:       var_184 = SaveProp
  loc_004B315F:       var_C4 = "Sorteio Randômico"
  loc_004B3249:       var_B4 = "A rodada com sorteio previsto para" & vbCrLf & var_54 & " foi Interrompida." & global_00420738 & vbCrLf & "Continuar a venda da mesma rodada ?"
  loc_004B3250:       MsgBox(var_B4, 292, var_C4, var_D4, var_E4)
  loc_004B32CB:       If (MsgBox(var_B4, 292, var_C4, var_D4, var_E4) = 6) Then
  loc_004B32DC:       Else
  loc_004B32E1:       Else
  loc_004B32E6:       Else
  loc_004B3300:         var_30 = global_104.UnkVCall_00000054h
  loc_004B3305:         var_174 = var_30
  loc_004B334A:         var_EC = "Dt"
  loc_004B33A5:         var_17C = var_30.UnkVCall_00000028h
  loc_004B33E4:         var_180 = var_34
  loc_004B3402:         var_184 = SaveProp
  loc_004B3486:         var_94 = "Sorteio Randômico"
  loc_004B350C:         var_84 = "Iniciar rodada com sorteio previsto para" & vbCrLf & vbCrLf & var_54 & " ?"
  loc_004B3513:         MsgBox(var_84, 292, var_94, var_A4, var_B4)
  loc_004B3582:         If (MsgBox(var_84, 292, var_94, var_A4, var_B4) = 6) Then
  loc_004B3593:         Else
  loc_004B3598:         Else
  loc_004B3598:         End If
  loc_004B35A2:         global_58 = &HFFFFFF
  loc_004B35C3:         var_8020 = frmSorteioRandomico.Proc_15_19_4BA3C0(var_24, var_168)
  loc_004B35D2:         If var_168 Then
  loc_004B35E2:           global_108 = 0
  loc_004B3652:           frmSorteioRandomico.cmdPlay.Enabled = 0
  loc_004B36CB:           frmSorteioRandomico.cmdPause.Enabled = FFFFFFFFh
  loc_004B3744:           frmSorteioRandomico.cmdCancelar.Enabled = FFFFFFFFh
  loc_004B37BD:           frmSorteioRandomico.cmdProgramacao.Enabled = 0
  loc_004B3836:           frmSorteioRandomico.cmdDt.Enabled = 0
  loc_004B3845:         End If
  loc_004B3845:       End If
  loc_004B3845:     End If
  loc_004B3845:   End If
  loc_004B3845: End If
  loc_004B3845: GoTo loc_004B3A50
  loc_004B384A: ' Referenced from: 004B2675
  loc_004B3859: var_2C = "cmdPlay_Click"
  loc_004B38A6: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004B38AF:   If var_214 = 4 Then GoTo loc_004B3A30
  loc_004B38BC:   If var_214 = 5 Then GoTo loc_004B3A41
  loc_004B38C2:   GoTo loc_004B3A50
  loc_004B38CC: Else
  loc_004B38D3:   var_8028 = Err
  loc_004B3925:   var_802C = Err
  loc_004B3936:   var_174 = Err
  loc_004B3952:   var_170 = Err.Number
  loc_004B3957:   var_178 = var_170
  loc_004B39BC:   Err = var_170
  loc_004B39C1:   var_180 = Err
  loc_004B3A2E:   GoTo loc_004B3A50
  loc_004B3A39:   var_8030 = Resume(-2)
  loc_004B3A3F:   GoTo loc_004B3A50
  loc_004B3A4A:   var_8034 = Resume(-1)
  loc_004B3A50: End If
  loc_004B3A50: ' Referenced from: 004B3A2E
  loc_004B3A50: ' Referenced from: 004B3A3F
  loc_004B3A50: Exit Sub
  loc_004B3A5B: GoTo loc_004B3ADC
  loc_004B3ADB: Exit Sub
  loc_004B3ADC: ' Referenced from: 004B3A5B
End Sub

Private Sub cmdConfRodada_UnknownEvent_9 '4B12A0
  Dim var_B8 As Variant
  loc_004B1305: On Error GoTo loc_004B141E
  loc_004B1349: var_B8 = var_E0
  loc_004B13DA: var_BC = frmConfigGeralRodada.Show 1, var_7C
  loc_004B1419: GoTo loc_004B161B
  loc_004B141E: ' Referenced from: 004B1305
  loc_004B142D: var_28 = "cmdConfRodada_Click"
  loc_004B147A: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004B1483:   If var_E8 = 4 Then GoTo loc_004B15FB
  loc_004B1490:   If var_E8 = 5 Then GoTo loc_004B160C
  loc_004B1496:   GoTo loc_004B161B
  loc_004B14A0: Else
  loc_004B14A7:   var_8010 = Err
  loc_004B14F6:   var_8014 = Err
  loc_004B1507:   var_B8 = Err
  loc_004B1523:   var_B4 = Err.Number
  loc_004B1528:   var_BC = var_B4
  loc_004B158A:   Err = var_B4
  loc_004B158F:   var_C4 = Err
  loc_004B15F9:   GoTo loc_004B161B
  loc_004B1604:   var_8018 = Resume(-2)
  loc_004B160A:   GoTo loc_004B161B
  loc_004B1615:   var_801C = Resume(-1)
  loc_004B161B: End If
  loc_004B161B: ' Referenced from: 004B15F9
  loc_004B161B: ' Referenced from: 004B160A
  loc_004B161B: Exit Sub
  loc_004B1626: GoTo loc_004B166A
  loc_004B1669: Exit Sub
  loc_004B166A: ' Referenced from: 004B1626
End Sub

Public Function AchaJogoRodadaAtual(pID_Rodada) '4CE2B0
  Dim var_3C As Variant
  Dim var_D8 As Variant
  Dim var_40 As Variant
  Dim var_E0 As Me
  Dim var_E8 As Label
  loc_004CE313: On Error GoTo loc_004CFA8B
  loc_004CE35F: Set var_F4 = var_118
  loc_004CE383: var_58 = var_F4.DispID_0583
  loc_004CE3BA: var_D4 = var_F4.DispID_0583.UnkVCall_000000DCh
  loc_004CE3C2: var_DC = var_D4
  loc_004CE431: If (var_D4) Then
  loc_004CE455:   var_58 = var_F4.DispID_0583
  loc_004CE46A:   Set var_3C = var_F4.DispID_0583
  loc_004CE470:   var_D8 = var_3C
  loc_004CE48D:   var_DC = var_3C.Width
  loc_004CE4DE: End If
  loc_004CE535: var_F4.DispID_04D6(pID_Rodada)
  loc_004CE55C: var_58 = var_F4.DispID_0583
  loc_004CE577: var_D8 = var_F4.DispID_0583
  loc_004CE598: var_DC = SaveProp
  loc_004CE5EB: var_68 = var_F4.DispID_0583
  loc_004CE600: Set var_40 = var_F4.DispID_0583
  loc_004CE606: var_E0 = var_40
  loc_004CE622: var_D0 = var_40.Caption
  loc_004CE627: var_E4 = var_D0
  loc_004CE6A7: If (var_CC And var_D0) Then
  loc_004CE6B4:   Beep
  loc_004CE6C1:   Beep
  loc_004CE70A:   var_68 = "INICIAR RODADA"
  loc_004CE748:   MsgBox("Não existem Jogos Cadastrados ou Jogos já realizados para a Rodada !", 64, var_68, 10, 10)
  loc_004CE771: Else
  loc_004CE78F:   var_58 = var_F4.DispID_0583
  loc_004CE7A4:   Set var_3C = var_F4.DispID_0583
  loc_004CE7C3:   var_3C.Caption = var_40
  loc_004CE7C8:   var_DC = var_3C
  loc_004CE80D:   var_90 = "Cd_Jogada"
  loc_004CE863:   var_3C.var_98 = Forms
  loc_004CE868:   var_E4 = var_40
  loc_004CE8A7:   var_E8 = var_44
  loc_004CE8C5:   var_EC = SaveProp
  loc_004CE92D:   var_800C = Proc_11_11_4A9530(CInt(var_68), var_D0)
  loc_004CE98D:   var_58 = var_F4.DispID_0583
  loc_004CE9A2:   Set var_3C = var_F4.DispID_0583
  loc_004CE9C1:   var_3C.Caption = var_40
  loc_004CE9C6:   var_DC = var_3C
  loc_004CEA0B:   var_90 = "Cd_Jogada"
  loc_004CEA61:   var_3C.var_98 = Forms
  loc_004CEA66:   var_E4 = var_40
  loc_004CEAA5:   var_E8 = var_44
  loc_004CEAC3:   var_EC = SaveProp
  loc_004CEBB6:   var_144.DispID_04F1(pID_Rodada, CLng(var_68))
  loc_004CEC07:   var_58 = var_F4.DispID_0583
  loc_004CEC1C:   Set var_3C = var_F4.DispID_0583
  loc_004CEC3B:   var_3C.Caption = var_40
  loc_004CEC40:   var_DC = var_3C
  loc_004CEC85:   var_90 = "Cd_Jogada"
  loc_004CECDB:   var_3C.var_98 = Forms
  loc_004CECE0:   var_E4 = var_40
  loc_004CED1F:   var_E8 = var_44
  loc_004CED3D:   var_EC = SaveProp
  loc_004CEDD8:   If (var_68 = 255) Then
  loc_004CEDE5:     Beep
  loc_004CEDF2:     Beep
  loc_004CEE16:     var_58 = var_F4.DispID_0583
  loc_004CEE2B:     Set var_3C = var_F4.DispID_0583
  loc_004CEE4A:     var_3C.Caption = var_40
  loc_004CEE4F:     var_DC = var_3C
  loc_004CEE94:     var_90 = "Descricao"
  loc_004CEEEA:     var_3C.var_98 = Forms
  loc_004CEEEF:     var_E4 = var_40
  loc_004CEF45:     var_E8 = frmSorteioRandomico.lblStatus
  loc_004CEF61:     var_60 = var_44
  loc_004CEF99:     var_E8.Caption = CStr(Left(var_60, 10))
  loc_004CEF9E:     var_EC = var_E8
  loc_004CF018:     DoEvents
  loc_004CF023:   Else
  loc_004CF041:     var_58 = var_F4.DispID_04E1
  loc_004CF078:     var_D4 = var_F4.DispID_04E1.UnkVCall_000000DCh
  loc_004CF080:     var_DC = var_D4
  loc_004CF0EF:     If (var_D4) Then
  loc_004CF113:       var_58 = var_F4.DispID_04E1
  loc_004CF128:       Set var_3C = var_F4.DispID_04E1
  loc_004CF12E:       var_D8 = var_3C
  loc_004CF14B:       var_DC = var_3C.Width
  loc_004CF19C:     End If
  loc_004CF1BA:     var_58 = var_F4.DispID_0583
  loc_004CF1CF:     Set var_3C = var_F4.DispID_0583
  loc_004CF1EE:     var_3C.Caption = var_40
  loc_004CF1F3:     var_DC = var_3C
  loc_004CF238:     var_90 = "Cd_Jogada"
  loc_004CF28E:     var_3C.var_98 = Forms
  loc_004CF293:     var_E4 = var_40
  loc_004CF2D2:     var_E8 = var_44
  loc_004CF2F0:     var_EC = SaveProp
  loc_004CF383:     var_F4.DispID_04DC(CLng(var_60))
  loc_004CF3D4:     var_58 = var_F4.DispID_0583
  loc_004CF3E9:     Set var_3C = var_F4.DispID_0583
  loc_004CF408:     var_3C.Caption = var_40
  loc_004CF40D:     var_DC = var_3C
  loc_004CF452:     var_90 = "Cd_Jogada"
  loc_004CF4A8:     var_3C.var_98 = Forms
  loc_004CF4AD:     var_E4 = var_40
  loc_004CF4EC:     var_E8 = var_44
  loc_004CF50A:     var_EC = SaveProp
  loc_004CF553:     global_124 = CLng(var_60)
  loc_004CF59E:     var_58 = var_F4.DispID_04E1
  loc_004CF5B9:     var_D8 = var_F4.DispID_04E1
  loc_004CF5DA:     var_DC = SaveProp
  loc_004CF642:     Set var_40 = var_F4.DispID_04E1
  loc_004CF648:     var_E0 = var_40
  loc_004CF664:     var_D0 = var_40.Caption
  loc_004CF669:     var_E4 = var_D0
  loc_004CF6EC:     If Not ((CInt(var_F4.DispID_04E1) And var_D0)) Then
  loc_004CF710:       var_58 = var_F4.DispID_04E1
  loc_004CF725:       Set var_3C = var_F4.DispID_04E1
  loc_004CF744:       var_3C.Caption = var_40
  loc_004CF749:       var_DC = var_3C
  loc_004CF78E:       var_90 = "Descricao"
  loc_004CF7E4:       var_3C.var_98 = Forms
  loc_004CF7E9:       var_E4 = var_40
  loc_004CF83F:       var_E8 = frmSorteioRandomico.lblStatus
  loc_004CF893:       var_E8.Caption = CStr(Left(var_44, 10))
  loc_004CF898:       var_EC = var_E8
  loc_004CF92C:       var_D8 = frmSorteioRandomico.lblQtArmado
  loc_004CF946:       var_D8.Caption = global_00418F58
  loc_004CF94B:       var_DC = var_D8
  loc_004CF995:     Else
  loc_004CF9B6:       var_D8 = frmSorteioRandomico.lblStatus
  loc_004CF9D0:       var_D8.Caption = "Sem Jogo"
  loc_004CF9D5:       var_DC = var_D8
  loc_004CFA1A:     End If
  loc_004CFA54:     var_30 = True
  loc_004CFA5C:   Else
  loc_004CFA5C:   End If
  loc_004CFA86: End If
  loc_004CFA86: GoTo loc_004CFC91
  loc_004CFA8B: ' Referenced from: 004CE313
  loc_004CFA9A: var_38 = "AchaJogoRodadaAtual"
  loc_004CFAE7: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004CFAF0:   If var_19C = 4 Then GoTo loc_004CFC71
  loc_004CFAFD:   If var_19C = 5 Then GoTo loc_004CFC82
  loc_004CFB03:   GoTo loc_004CFC91
  loc_004CFB0D: Else
  loc_004CFB14:   var_8028 = Err
  loc_004CFB66:   var_802C = Err
  loc_004CFB77:   var_D8 = Err
  loc_004CFB93:   var_D4 = Err.Number
  loc_004CFB98:   var_DC = var_D4
  loc_004CFBFD:   Err = var_D4
  loc_004CFC02:   var_E4 = Err
  loc_004CFC6F:   GoTo loc_004CFC91
  loc_004CFC7A:   var_8030 = Resume(-2)
  loc_004CFC80:   GoTo loc_004CFC91
  loc_004CFC8B:   var_8034 = Resume(-1)
  loc_004CFC91: End If
  loc_004CFC91: ' Referenced from: 004CFC6F
  loc_004CFC91: ' Referenced from: 004CFC80
  loc_004CFC91: Exit Sub
  loc_004CFC9C: GoTo loc_004CFCFE
  loc_004CFCA6: If (0 And 4) Then
  loc_004CFCB1: End If
  loc_004CFCFD: Exit Function
  loc_004CFCFE: ' Referenced from: 004CFC9C
End Function

Public Sub AtuInfoRodada() '4D4E40
  Dim var_F0 As Variant
  Dim var_E0 As Me
  Dim var_4C As Variant
  Dim var_DC As Variant
  Dim var_50 As Err
  Dim var_E4 As Me
  loc_004D4E9A: On Error GoTo loc_004D5C1D
  loc_004D4EE6: var_114.DispID_0581
  loc_004D4F3E: var_60 = var_118.DispID_0596
  loc_004D4F56: Set var_F0 = var_118.DispID_0596
  loc_004D4F82: var_D8 = var_F0.UnkVCall_000000DCh
  loc_004D4F8A: var_DC = var_D8
  loc_004D4FD0: If var_D8 Then
  loc_004D4FF0:   var_DC = var_F0.Width
  loc_004D502F: End If
  loc_004D5075: var_124.DispID_03FE
  loc_004D5098: var_124.Caption = var_4C
  loc_004D509D: var_DC = var_F0
  loc_004D50E2: var_98 = "ID_Rodada"
  loc_004D5138: var_124.var_A0 = Forms
  loc_004D513D: var_E4 = var_4C
  loc_004D517C: var_E8 = var_50
  loc_004D519A: var_EC = SaveProp
  loc_004D51E3: global_112 = CLng(var_60)
  loc_004D521C: var_124.Caption = var_4C
  loc_004D5221: var_DC = var_F0
  loc_004D5266: var_98 = "Cd_Rodada"
  loc_004D52BC: var_124.var_A0 = Forms
  loc_004D52C1: var_E4 = var_4C
  loc_004D5300: var_E8 = var_50
  loc_004D531E: var_EC = SaveProp
  loc_004D5367: global_116 = CInt(var_60)
  loc_004D53A1: var_124.Caption = var_4C
  loc_004D53A6: var_DC = var_F0
  loc_004D53EB: var_98 = "TipoRodada"
  loc_004D5441: var_124.var_A0 = Forms
  loc_004D5446: var_E4 = var_4C
  loc_004D5485: var_E8 = var_50
  loc_004D54A3: var_EC = SaveProp
  loc_004D5525: var_124.Caption = var_4C
  loc_004D552A: var_DC = var_F0
  loc_004D556F: var_98 = "Vl_Linha"
  loc_004D55C5: var_124.var_A0 = Forms
  loc_004D55CA: var_E4 = var_4C
  loc_004D5655: var_124.Caption = var_4C
  loc_004D565A: var_DC = var_F0
  loc_004D569F: var_98 = "Vl_Bingo"
  loc_004D56F5: var_124.var_A0 = Forms
  loc_004D56FA: var_E4 = var_4C
  loc_004D575C: var_40 = var_58
  loc_004D57A2: var_DC = frmSorteioRandomico.lblRodada
  loc_004D57CB: var_98 = global_116
  loc_004D57ED: var_801C = Proc_11_17_4ADD10(var_58, global_116)
  loc_004D5822: var_DC.Caption = CStr("Rodada Nº " & var_58)
  loc_004D5827: var_E0 = var_DC
  loc_004D58A9: var_DC = frmSorteioRandomico.lblTipoRodada
  loc_004D58DB: var_E0 = var_DC
  loc_004D5963: var_44 = Proc_5_2_4872C0(CLng(var_60), 3, var_9C)
  loc_004D5968: var_E0 = var_44
  loc_004D59DA: If (Len(var_44) > 20) Then
  loc_004D5A01:   var_DC = frmSorteioRandomico.lblTipoRodada
  loc_004D5A1D:   var_E0 = var_DC
  loc_004D5A83:   var_DC = frmSorteioRandomico.lblTipoRodada
  loc_004D5A9D:   var_DC.Height = CInt(400)
  loc_004D5AA5:   var_E0 = var_DC
  loc_004D5AF2: Else
  loc_004D5B13:   var_DC = frmSorteioRandomico.lblTipoRodada
  loc_004D5B2D:   var_DC.Top = CInt(105)
  loc_004D5B32:   var_E0 = var_DC
  loc_004D5B98:   var_DC = frmSorteioRandomico.lblTipoRodada
  loc_004D5BB2:   var_DC.Height = CInt(195)
  loc_004D5BBA:   var_E0 = var_DC
  loc_004D5C02: End If
  loc_004D5C12: var_8028 = frmSorteioRandomico.Proc_15_23_4BF5E0(var_98)
  loc_004D5C18: GoTo loc_004D5E26
  loc_004D5C1D: ' Referenced from: 004D4E9A
  loc_004D5C2C: var_48 = "AtuInfoRodada"
  loc_004D5C79: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004D5C82:   If var_178 = 4 Then GoTo loc_004D5E06
  loc_004D5C8F:   If var_178 = 5 Then GoTo loc_004D5E17
  loc_004D5C95:   GoTo loc_004D5E26
  loc_004D5C9F: Else
  loc_004D5CA6:   var_8030 = Err
  loc_004D5CFB:   var_8034 = Err
  loc_004D5D0C:   var_DC = Err
  loc_004D5D28:   var_D8 = Err.Number
  loc_004D5D2D:   var_E0 = var_D8
  loc_004D5D92:   Err = var_D8
  loc_004D5D97:   var_E8 = Err
  loc_004D5E04:   GoTo loc_004D5E26
  loc_004D5E0F:   var_8038 = Resume(-2)
  loc_004D5E15:   GoTo loc_004D5E26
  loc_004D5E20:   var_803C = Resume(-1)
  loc_004D5E26: End If
  loc_004D5E26: ' Referenced from: 004D5E04
  loc_004D5E26: ' Referenced from: 004D5E15
  loc_004D5E26: Exit Sub
  loc_004D5E32: GoTo loc_004D5E79
  loc_004D5E78: Exit Sub
  loc_004D5E79: ' Referenced from: 004D5E32
End Sub

Private Sub Proc_15_18_4B0730(arg_C) '4B0730
  Dim var_E4 As Variant
  loc_004B077E: On Error GoTo loc_004B1031
  loc_004B079A: If IsMissing(arg_C) Then
  loc_004B07C0:   arg_C = True
  loc_004B07C6: End If
  loc_004B07E8: If CBool(arg_C) Then
  loc_004B082E:   var_50 = "Sorteio Randômico"
  loc_004B0851:   var_40 = "Confirma Interrupção da rodada ?"
  loc_004B086C:   MsgBox(var_40, 292, var_50, var_60, var_70)
  loc_004B08A7:   If (MsgBox(var_40, 292, var_50, var_60, var_70) <> 6) Then
  loc_004B08A9:     GoTo loc_004B102C
  loc_004B08AE:   End If
  loc_004B08AE: End If
  loc_004B08CF: var_E4 = frmSorteioRandomico.tmrSorteio
  loc_004B08E6: var_E4.Enabled = False
  loc_004B08EB: var_E8 = var_E4
  loc_004B0951: var_E4 = frmSorteioRandomico.lblRodada
  loc_004B097A: var_88 = global_116
  loc_004B099C: var_800C = Proc_11_17_4ADD10(var_40, global_116)
  loc_004B0A22: var_80 = "Rodada Nº " & var_40 & " - Interrompida !!!" & vbCrLf & "A Pré-Venda foi desabilidata."
  loc_004B0A43: var_E4.Caption = CStr(var_80)
  loc_004B0A48: var_E8 = var_E4
  loc_004B0AD6: var_E4 = frmSorteioRandomico.lblRodada
  loc_004B0AF0: var_E4.ForeColor = CInt(1)
  loc_004B0AF5: var_E8 = var_E4
  loc_004B0B5B: var_E4 = frmSorteioRandomico.lblRodada
  loc_004B0B75: var_E4.Height = CInt(410)
  loc_004B0B7D: var_E8 = var_E4
  loc_004B0BE6: var_E4 = frmSorteioRandomico.lblRodada
  loc_004B0C00: var_E4.Top = CInt(10)
  loc_004B0C05: var_E8 = var_E4
  loc_004B0C6B: var_E4 = frmSorteioRandomico.lblRodada
  loc_004B0C80: var_E4.Refresh
  loc_004B0C88: var_E8 = var_E4.Refresh
  loc_004B0CDD: var_A8 = global_68
  loc_004B0CF3: var_98 = global_76
  loc_004B0D09: var_88 = Fl_SorteioEmAndamento
  loc_004B0D68: var_8014 = Proc_11_4_4A3230(IIf(Fl_SorteioEmAndamento, global_76, global_68))
  loc_004B0D86: var_8018 = frmSorteioRandomico.Proc_15_46_4D6DA0(CInt(6))
  loc_004B0D9A: var_801C = Proc_11_12_4AA570(global_112, 0, 0)
  loc_004B0DA9: Fl_AguardandoInicio = &HFFFFFF
  loc_004B0DB9: Fl_RodadaEmAndamento = 0
  loc_004B0DC9: Fl_SorteioEmAndamento = 0
  loc_004B0E39: frmSorteioRandomico.cmdCancelar.Enabled = 0
  loc_004B0EB2: frmSorteioRandomico.cmdVerVenda.Enabled = 0
  loc_004B0F2B: frmSorteioRandomico.cmdPlay.Enabled = FFFFFFFFh
  loc_004B0FA4: frmSorteioRandomico.cmdPause.Enabled = 0
  loc_004B101D: frmSorteioRandomico.cmdProgramacao.Enabled = FFFFFFFFh
  loc_004B102C: ' Referenced from: 004B08A9
  loc_004B102C: GoTo loc_004B122E
  loc_004B1031: ' Referenced from: 004B077E
  loc_004B1040: var_28 = "CancelarRodada"
  loc_004B108D: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004B1096:   If var_124 = 4 Then GoTo loc_004B120E
  loc_004B10A3:   If var_124 = 5 Then GoTo loc_004B121F
  loc_004B10A9:   GoTo loc_004B122E
  loc_004B10B3: Else
  loc_004B10BA:   var_8024 = Err
  loc_004B1109:   var_8028 = Err
  loc_004B111A:   var_E4 = Err
  loc_004B1136:   var_D8 = Err.Number
  loc_004B113B:   var_E8 = var_D8
  loc_004B119D:   Err = var_D8
  loc_004B11A2:   var_F0 = Err
  loc_004B120C:   GoTo loc_004B122E
  loc_004B1217:   var_802C = Resume(-2)
  loc_004B121D:   GoTo loc_004B122E
  loc_004B1228:   var_8030 = Resume(-1)
  loc_004B122E: End If
  loc_004B122E: ' Referenced from: 004B120C
  loc_004B122E: ' Referenced from: 004B121D
  loc_004B122E: Exit Sub
  loc_004B123A: GoTo loc_004B1282
  loc_004B1281: Exit Sub
  loc_004B1282: ' Referenced from: 004B123A
End Sub

Private Sub Proc_15_19_4BA3C0(arg_C, arg_10) '4BA3C0
  Dim var_54 As Variant
  Dim var_134 As Variant
  Dim var_14C As Variant
  Dim var_58 As Err
  Dim var_13C As Me
  loc_004BA40E: On Error GoTo loc_004BC566
  loc_004BA435: var_134 = frmSorteioRandomico.lblRodada
  loc_004BA44F: var_134.Caption = "Aguarde... Inicializando rodada"
  loc_004BA454: var_138 = var_134
  loc_004BA4BA: var_134 = frmSorteioRandomico.lblRodada
  loc_004BA4CF: var_134.Refresh
  loc_004BA4D7: var_138 = var_134.Refresh
  loc_004BA52F: If global_58 Then
  loc_004BA53F:   Fl_AguardandoInicio = 0
  loc_004BA55F:   var_54 = global_104.UnkVCall_00000054h
  loc_004BA564:   var_134 = var_54
  loc_004BA5A9:   var_D0 = "ID_Programacao"
  loc_004BA604:   var_13C = var_54.UnkVCall_00000028h
  loc_004BA643:   var_140 = var_58
  loc_004BA661:   var_144 = SaveProp
  loc_004BA6AA:   global_92 = CLng(var_68)
  loc_004BA6E3:   var_54 = global_104.UnkVCall_00000054h
  loc_004BA6E8:   var_134 = var_54
  loc_004BA72D:   var_D0 = "Cd_Rodada"
  loc_004BA788:   var_13C = var_54.UnkVCall_00000028h
  loc_004BA7C7:   var_140 = var_58
  loc_004BA7E5:   var_144 = SaveProp
  loc_004BA82E:   global_100 = CInt(var_68)
  loc_004BA868:   var_54 = global_104.UnkVCall_00000054h
  loc_004BA86D:   var_134 = var_54
  loc_004BA8B2:   var_D0 = "Dt"
  loc_004BA90D:   var_13C = var_54.UnkVCall_00000028h
  loc_004BA94C:   var_140 = var_58
  loc_004BA96A:   var_144 = SaveProp
  loc_004BA9B3:   global_68 = var_68
  loc_004BA9E2:   global_76 = global_68
  loc_004BA9E8:   global_80 = global_72
  loc_004BA9EB: End If
  loc_004BAA62: frmSorteioRandomico.cmdDt.Enabled = 0
  loc_004BAA92: var_134 = frmSorteioRandomico.lblAviso
  loc_004BAAAC: var_134.Caption = "Inicializando Rodada..."
  loc_004BAAB1: var_138 = var_134
  loc_004BAB11: Set var_54 = frmSorteioRandomico.lblAviso
  loc_004BAB17: var_134 = var_54
  loc_004BAB2C: var_134.Refresh
  loc_004BAB34: var_138 = var_134.Refresh
  loc_004BAB8C: var_800C = frmSorteioRandomico.Proc_15_21_4BCDF0(var_140)
  loc_004BAB99: DoEvents
  loc_004BABAE: If arg_C = 0 Then
  loc_004BABC7:   var_8010 = frmSorteioRandomico.Proc_15_44_4D5EC0(var_12C)
  loc_004BABD6:   If var_12C = 0 Then
  loc_004BABD8:     GoTo loc_004BC561
  loc_004BABDD:   End If
  loc_004BABF2:   var_8014 = Proc_11_1_4A11E0(global_100)
  loc_004BABF7: End If
  loc_004BAC01: Fl_RodadaEmAndamento = &HFFFFFF
  loc_004BAC0E: var_8018 = Proc_11_15_4AC310(global_68, var_68)
  loc_004BAC1B: Set var_14C = Proc_11_15_4AC310(global_68, var_68)
  loc_004BAC31: var_F0 = Not (arg_C)
  loc_004BAC6B: var_14C.Caption = var_54
  loc_004BAC70: var_134 = var_14C
  loc_004BACB5: var_D0 = "ID_Rodada"
  loc_004BAD10: var_13C = var_54.UnkVCall_00000028h
  loc_004BAD4F: var_140 = var_58
  loc_004BAD6D: var_144 = SaveProp
  loc_004BAE13: If CBool(Not (arg_C) And (global_112 = var_68)) Then
  loc_004BAE47:   var_134 = frmSorteioRandomico.tmrSorteio
  loc_004BAE5E:   var_134.Enabled = False
  loc_004BAE63:   var_138 = var_134
  loc_004BAEB2:   global_58 = &HFFFFFF
  loc_004BAEC2:   Fl_RodadaEmAndamento = 0
  loc_004BAED2:   Fl_SorteioEmAndamento = 0
  loc_004BAEE2:   global_108 = 0
  loc_004BAF52:   frmSorteioRandomico.cmdCancelar.Enabled = 0
  loc_004BAFCB:   frmSorteioRandomico.cmdVerVenda.Enabled = 0
  loc_004BB044:   frmSorteioRandomico.cmdPlay.Enabled = FFFFFFFFh
  loc_004BB0BD:   frmSorteioRandomico.cmdPause.Enabled = 0
  loc_004BB0E7:   Set var_54 = frmSorteioRandomico.lblAviso
  loc_004BB0ED:   var_134 = var_54
  loc_004BB107:   var_134.Caption = "Falha na inicialização."
  loc_004BB10C:   var_138 = var_134
  loc_004BB158:   Beep
  loc_004BB1CA:   var_68 = "Falha na inicialização da rodada."
  loc_004BB1E8:   MsgBox(var_68, 48, "Sorteio Randômico", 10, 10)
  loc_004BB214: Else
  loc_004BB22E:   var_134.Caption = var_54
  loc_004BB233:   var_134 = var_14C
  loc_004BB272:   var_138 = var_54
  loc_004BB278:   var_D0 = "ID_Rodada"
  loc_004BB2D3:   var_13C = var_138.UnkVCall_00000028h
  loc_004BB312:   var_140 = var_58
  loc_004BB330:   var_144 = SaveProp
  loc_004BB379:   global_112 = CLng(var_68)
  loc_004BB3B2:   var_138.Caption = var_54
  loc_004BB3B7:   var_134 = var_14C
  loc_004BB3F6:   var_138 = var_54
  loc_004BB3FC:   var_D0 = "Dt_IniRodada"
  loc_004BB457:   var_13C = var_138.UnkVCall_00000028h
  loc_004BB496:   var_140 = var_58
  loc_004BB4B4:   var_144 = SaveProp
  loc_004BB4FD:   global_60 = var_68
  loc_004BB536:   var_138.Caption = var_54
  loc_004BB53B:   var_134 = var_14C
  loc_004BB57A:   var_138 = var_54
  loc_004BB580:   var_D0 = "Cd_Rodada"
  loc_004BB5DB:   var_13C = var_138.UnkVCall_00000028h
  loc_004BB61A:   var_140 = var_58
  loc_004BB638:   var_144 = SaveProp
  loc_004BB681:   global_116 = CInt(var_68)
  loc_004BB6BB:   var_138.Caption = var_54
  loc_004BB6C0:   var_134 = var_14C
  loc_004BB6FF:   var_138 = var_54
  loc_004BB705:   var_D0 = "TipoRodada"
  loc_004BB760:   var_13C = var_138.UnkVCall_00000028h
  loc_004BB79F:   var_140 = var_58
  loc_004BB7BD:   var_144 = SaveProp
  loc_004BB83F:   var_138.Caption = var_54
  loc_004BB844:   var_134 = var_14C
  loc_004BB883:   var_138 = var_54
  loc_004BB889:   var_D0 = "Vl_Linha"
  loc_004BB8E4:   var_13C = var_138.UnkVCall_00000028h
  loc_004BB96F:   var_138.Caption = var_54
  loc_004BB974:   var_134 = var_14C
  loc_004BB9B9:   var_D0 = "Vl_Bingo"
  loc_004BBA14:   var_13C = var_54.UnkVCall_00000028h
  loc_004BBA76:   var_44 = var_60
  loc_004BBABC:   var_134 = frmSorteioRandomico.lblRodada
  loc_004BBAE5:   var_D0 = global_116
  loc_004BBB07:   var_8034 = Proc_11_17_4ADD10(var_60, global_116)
  loc_004BBB3C:   var_134.Caption = CStr("Rodada Nº " & var_60)
  loc_004BBB41:   var_138 = var_134
  loc_004BBBC3:   var_134 = frmSorteioRandomico.lblTipoRodada
  loc_004BBBF5:   var_138 = var_134
  loc_004BBC7D:   var_48 = Proc_5_2_4872C0(CLng(var_68), 3, var_D4)
  loc_004BBC82:   var_138 = var_48
  loc_004BBCF4:   If (Len(var_48) > 20) Then
  loc_004BBD1B:     var_134 = frmSorteioRandomico.lblTipoRodada
  loc_004BBD37:     var_138 = var_134
  loc_004BBD9D:     var_134 = frmSorteioRandomico.lblTipoRodada
  loc_004BBDB7:     var_134.Height = CInt(400)
  loc_004BBDBF:     var_138 = var_134
  loc_004BBE0C:   Else
  loc_004BBE2D:     var_134 = frmSorteioRandomico.lblTipoRodada
  loc_004BBE47:     var_134.Top = CInt(105)
  loc_004BBE4C:     var_138 = var_134
  loc_004BBEB2:     var_134 = frmSorteioRandomico.lblTipoRodada
  loc_004BBECC:     var_134.Height = CInt(195)
  loc_004BBED4:     var_138 = var_134
  loc_004BBF1C:   End If
  loc_004BBF2B:   If arg_C Then
  loc_004BBF3B:     var_8040 = Proc_11_13_4AAF50(global_112, var_D0, var_CC)
  loc_004BBF40:   End If
  loc_004BBF50:   var_8044 = frmSorteioRandomico.Proc_15_46_4D6DA0(var_58)
  loc_004BBFC0:   frmSorteioRandomico.cboProgramacao.DispID_8001000D = FFFFFFFFh
  loc_004BBFF0:   var_134 = frmSorteioRandomico.lblProxSorteio
  loc_004BC033:   var_D0 = global_68
  loc_004BC09C:   var_110 = global_68
  loc_004BC128:   var_134.Caption = CStr("Próx " & Format(global_68, "dd/mm") & " - " & Format(global_68, "hh:mm:ss"))
  loc_004BC12D:   var_138 = var_134
  loc_004BC21B:   frmSorteioRandomico.cmdDt.Enabled = FFFFFFFFh
  loc_004BC23A:   var_8048 = frmSorteioRandomico.Proc_15_20_4BC830(1)
  loc_004BC24A:   global_156 = 0
  loc_004BC262:   If arg_C = 0 Then
  loc_004BC2AA:     var_218.DispID_0458
  loc_004BC2B3:   End If
  loc_004BC2D4:   var_134 = frmSorteioRandomico.lblAviso
  loc_004BC2EE:   var_134.Caption = "Venda de Bilhetes Iniciada !!!"
  loc_004BC2F3:   var_138 = var_134
  loc_004BC33F:   DoEvents
  loc_004BC36C:   var_8054 = Proc_11_4_4A3230(global_68)
  loc_004BC3DB:   frmSorteioRandomico.cmdVerVenda.Enabled = FFFFFFFFh
  loc_004BC3FA:   var_8058 = frmSorteioRandomico.Proc_15_23_4BF5E0(CInt(1))
  loc_004BC421:   var_134 = frmSorteioRandomico.lblRodada
  loc_004BC47E:   var_134.Caption = "Rodada " & CStr(global_116) & " - Aguardando p/início do sorteio"
  loc_004BC483:   var_138 = var_134
  loc_004BC500:   var_134 = frmSorteioRandomico.tmrIniSorteio
  loc_004BC517:   var_134.Enabled = True
  loc_004BC51C:   var_138 = var_134
  loc_004BC561: End If
  loc_004BC561: GoTo loc_004BC778
  loc_004BC566: ' Referenced from: 004BA40E
  loc_004BC575: var_4C = "IniciaRodada"
  loc_004BC5C2: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004BC5CB:   If var_228 = 4 Then GoTo loc_004BC758
  loc_004BC5D8:   If var_228 = 5 Then GoTo loc_004BC769
  loc_004BC5DE:   GoTo loc_004BC778
  loc_004BC5E8: Else
  loc_004BC5EF:   var_806C = Err
  loc_004BC647:   var_8070 = Err
  loc_004BC658:   var_134 = Err
  loc_004BC674:   var_130 = Err.Number
  loc_004BC679:   var_138 = var_130
  loc_004BC6E1:   Err = var_130
  loc_004BC6E6:   var_140 = Err
  loc_004BC756:   GoTo loc_004BC778
  loc_004BC761:   var_8074 = Resume(-2)
  loc_004BC767:   GoTo loc_004BC778
  loc_004BC772:   var_8078 = Resume(-1)
  loc_004BC778: End If
  loc_004BC778: ' Referenced from: 004BC756
  loc_004BC778: ' Referenced from: 004BC767
  loc_004BC778: Exit Sub
  loc_004BC784: GoTo loc_004BC7E7
  loc_004BC7E6: Exit Sub
  loc_004BC7E7: ' Referenced from: 004BC784
End Sub

Private Sub Proc_15_20_4BC830
  Dim var_C4 As Err
  loc_004BC87E: On Error GoTo loc_004BCB79
  loc_004BC8A3: GoTo loc_004BC8BA
  loc_004BC8A9: var_2C = var_2C + var_D4
  loc_004BC8B6: var_2C = var_2C+var_D4
  loc_004BC8BA: ' Referenced from: 004BC8A3
  loc_004BC8C5: If var_2C <= var_D8 Then
  loc_004BC8D2:   var_C4 = var_2C
  loc_004BC8DF:   If var_C4 < 91 Then
  loc_004BC8ED:   Else
  loc_004BC8F3:     var_FC = Err.Raise
  loc_004BC8F9:   End If
  loc_004BC923:   global_144(var_C4*4) = CStr(var_2C)
  loc_004BC939:   GoTo loc_004BC8A5
  loc_004BC93E: End If
  loc_004BC957: Randomize(10)
  loc_004BC985: GoTo loc_004BC99C
  loc_004BC98B: var_2C = var_2C + var_DC
  loc_004BC998: var_2C = var_2C+var_DC
  loc_004BC99C: ' Referenced from: 004BC985
  loc_004BC9A7: If var_2C >= var_E0 Then
  loc_004BCA1A:   var_24 = CInt((Fix((var_2C * Rnd(10))) + 1))
  loc_004BCA32:   var_C4 = var_2C
  loc_004BCA3F:   If var_C4 < 91 Then
  loc_004BCA4D:   Else
  loc_004BCA53:     var_108 = Err.Raise
  loc_004BCA59:   End If
  loc_004BCA6C:   global_144(var_C4*4) = CInt(1)
  loc_004BCA72:   var_28 = global_144
  loc_004BCA81:   var_C8 = var_24
  loc_004BCA8E:   If var_C8 < 91 Then
  loc_004BCA9C:   Else
  loc_004BCAA2:     var_10C = Err.Raise
  loc_004BCAA8:   End If
  loc_004BCAAC:   var_C4 = var_2C
  loc_004BCAB9:   If var_C4 < 91 Then
  loc_004BCAC7:   Else
  loc_004BCACD:     var_110 = Err.Raise
  loc_004BCAD3:   End If
  loc_004BCAF7:   global_144(var_C4*4) = global_144(var_C8*4)
  loc_004BCB08:   var_C4 = var_24
  loc_004BCB15:   If var_C4 < 91 Then
  loc_004BCB23:   Else
  loc_004BCB29:     var_114 = Err.Raise
  loc_004BCB2F:   End If
  loc_004BCB59:   global_144(var_C4*4) = CStr(var_28)
  loc_004BCB6F:   GoTo loc_004BC987
  loc_004BCB74: End If
  loc_004BCB74: GoTo loc_004BCD76
  loc_004BCB79: ' Referenced from: 004BC87E
  loc_004BCB88: var_34 = "SortearTodasBolas"
  loc_004BCBD5: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004BCBDE:   If var_118 = 4 Then GoTo loc_004BCD56
  loc_004BCBEB:   If var_118 = 5 Then GoTo loc_004BCD67
  loc_004BCBF1:   GoTo loc_004BCD76
  loc_004BCBFB: Else
  loc_004BCC02:   var_8028 = Err
  loc_004BCC51:   var_802C = Err
  loc_004BCC62:   var_C4 = Err
  loc_004BCC7E:   var_C0 = Err.Number
  loc_004BCC83:   var_C8 = var_C0
  loc_004BCCE5:   Err = var_C0
  loc_004BCCEA:   var_D0 = Err
  loc_004BCD54:   GoTo loc_004BCD76
  loc_004BCD5F:   var_8030 = Resume(-2)
  loc_004BCD65:   GoTo loc_004BCD76
  loc_004BCD70:   var_8034 = Resume(-1)
  loc_004BCD76: End If
  loc_004BCD76: ' Referenced from: 004BCD54
  loc_004BCD76: ' Referenced from: 004BCD65
  loc_004BCD76: Exit Sub
  loc_004BCD82: GoTo loc_004BCDC6
  loc_004BCDC5: Exit Sub
  loc_004BCDC6: ' Referenced from: 004BCD82
End Sub

Private Sub Proc_15_21_4BCDF0
  Dim var_B8 As Variant
  Dim var_30 As Variant
  Dim var_C0 As Variant
  Dim var_C8 As frmSorteioRandomico.Painel
  loc_004BCE3E: On Error GoTo loc_004BDE7C
  loc_004BCE65: var_B8 = frmSorteioRandomico.lblOrdemBola
  loc_004BCE7F: var_B8.Caption = global_00418F58
  loc_004BCE84: var_BC = var_B8
  loc_004BCEEA: var_B8 = frmSorteioRandomico.imgBolaSorteada
  loc_004BCF18: var_B8.Picture = {7BF80981-BF32-101A-8BBB00AA00300CAB}()
  loc_004BCF1D: var_BC = var_B8
  loc_004BCFA8: Set var_30 = frmSorteioRandomico.lblBolasRecentes(1)
  loc_004BCFAD: var_BC = var_30
  loc_004BCFEC: var_C0 = var_30
  loc_004BD006: var_C0.Caption = global_00418F58
  loc_004BD00B: var_C4 = var_C0
  loc_004BD096: Set var_30 = frmSorteioRandomico.lblBolasRecentes(2)
  loc_004BD09B: var_BC = var_30
  loc_004BD0DA: var_C0 = var_30
  loc_004BD0F4: var_C0.Caption = global_00418F58
  loc_004BD0F9: var_C4 = var_C0
  loc_004BD184: Set var_30 = frmSorteioRandomico.lblBolasRecentes(3)
  loc_004BD189: var_BC = var_30
  loc_004BD1C8: var_C0 = var_30
  loc_004BD1E2: var_C0.Caption = global_00418F58
  loc_004BD1E7: var_C4 = var_C0
  loc_004BD272: Set var_30 = frmSorteioRandomico.lblBolasRecentes(4)
  loc_004BD277: var_BC = var_30
  loc_004BD2B6: var_C0 = var_30
  loc_004BD2D0: var_C0.Caption = global_00418F58
  loc_004BD2D5: var_C4 = var_C0
  loc_004BD345: var_B8 = frmSorteioRandomico.lblStatus
  loc_004BD35F: var_B8.Caption = global_00418F58
  loc_004BD364: var_BC = var_B8
  loc_004BD3CA: var_B8 = frmSorteioRandomico.lblTipoRodada
  loc_004BD3E4: var_B8.Caption = global_00418F58
  loc_004BD3E9: var_BC = var_B8
  loc_004BD44F: var_B8 = frmSorteioRandomico.lblRodada
  loc_004BD469: var_B8.Caption = global_00418F58
  loc_004BD46E: var_BC = var_B8
  loc_004BD4D4: var_B8 = frmSorteioRandomico.lblRodada
  loc_004BD4F0: var_BC = var_B8
  loc_004BD556: var_B8 = frmSorteioRandomico.lblRodada
  loc_004BD570: var_B8.Top = CInt(120)
  loc_004BD575: var_BC = var_B8
  loc_004BD5DB: var_B8 = frmSorteioRandomico.lblRodada
  loc_004BD5F5: var_B8.Height = CInt(255)
  loc_004BD5FD: var_BC = var_B8
  loc_004BD666: var_B8 = frmSorteioRandomico.lblAviso
  loc_004BD680: var_B8.Caption = global_00418F58
  loc_004BD685: var_BC = var_B8
  loc_004BD6EB: var_B8 = frmSorteioRandomico.lblAviso
  loc_004BD707: var_BC = var_B8
  loc_004BD76D: var_B8 = frmSorteioRandomico.lblAviso
  loc_004BD78C: var_BC = var_B8
  loc_004BD7F5: var_B8 = frmSorteioRandomico.lblVl_Cartela
  loc_004BD80F: var_B8.Caption = global_00418F58
  loc_004BD814: var_BC = var_B8
  loc_004BD87A: var_B8 = frmSorteioRandomico.lblVl_Linha
  loc_004BD894: var_B8.Caption = global_00418F58
  loc_004BD899: var_BC = var_B8
  loc_004BD8FF: var_B8 = frmSorteioRandomico.lblVl_Bingo
  loc_004BD919: var_B8.Caption = global_00418F58
  loc_004BD91E: var_BC = var_B8
  loc_004BD984: var_B8 = frmSorteioRandomico.lblVl_Acumulado
  loc_004BD99E: var_B8.Caption = global_00418F58
  loc_004BD9A3: var_BC = var_B8
  loc_004BDA09: var_B8 = frmSorteioRandomico.lblVl_SuperBingo
  loc_004BDA23: var_B8.Caption = global_00418F58
  loc_004BDA28: var_BC = var_B8
  loc_004BDA8E: var_B8 = frmSorteioRandomico.lblQt_BolaMaxima
  loc_004BDAA8: var_B8.Caption = global_00418F58
  loc_004BDAAD: var_BC = var_B8
  loc_004BDB13: var_B8 = frmSorteioRandomico.lblQtCartelas
  loc_004BDB2D: var_B8.Caption = global_00418F58
  loc_004BDB32: var_BC = var_B8
  loc_004BDB98: var_B8 = frmSorteioRandomico.lblCartelaIni
  loc_004BDBB2: var_B8.Caption = global_00418F58
  loc_004BDBB7: var_BC = var_B8
  loc_004BDC1D: var_B8 = frmSorteioRandomico.lblCartelaFim
  loc_004BDC37: var_B8.Caption = global_00418F58
  loc_004BDC3C: var_BC = var_B8
  loc_004BDCA2: var_B8 = frmSorteioRandomico.lblQtJogador
  loc_004BDCBC: var_B8.Caption = global_00418F58
  loc_004BDCC1: var_BC = var_B8
  loc_004BDD2F: frmSorteioRandomico.Bilhete.DispID_60030009
  loc_004BDD5F: Set var_C8 = frmSorteioRandomico.Painel
  loc_004BDE58: var_C8.DispID_60030006
  loc_004BDE77: GoTo loc_004BE079
  loc_004BDE7C: ' Referenced from: 004BCE3E
  loc_004BDE8B: var_28 = "LimpaTela"
  loc_004BDED8: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004BDEE1:   If var_158 = 4 Then GoTo loc_004BE059
  loc_004BDEEE:   If var_158 = 5 Then GoTo loc_004BE06A
  loc_004BDEF4:   GoTo loc_004BE079
  loc_004BDEFE: Else
  loc_004BDF05:   var_8008 = Err
  loc_004BDF54:   var_800C = Err
  loc_004BDF65:   var_B8 = Err
  loc_004BDF81:   var_B4 = Err.Number
  loc_004BDF86:   var_BC = var_B4
  loc_004BDFE8:   Err = var_B4
  loc_004BDFED:   var_C4 = Err
  loc_004BE057:   GoTo loc_004BE079
  loc_004BE062:   var_8010 = Resume(-2)
  loc_004BE068:   GoTo loc_004BE079
  loc_004BE073:   var_8014 = Resume(-1)
  loc_004BE079: End If
  loc_004BE079: ' Referenced from: 004BE057
  loc_004BE079: ' Referenced from: 004BE068
  loc_004BE079: Exit Sub
  loc_004BE085: GoTo loc_004BE0C9
  loc_004BE0C8: Exit Sub
  loc_004BE0C9: ' Referenced from: 004BE085
End Sub

Private Sub Proc_15_22_4BE0F0
  Dim var_24 As Variant
  Dim var_100 As Variant
  Dim var_DC As Me
  Dim var_D8 As Variant
  Dim var_38 As Err
  Dim var_34 As Err
  Dim var_E0 As Me
  loc_004BE13E: On Error GoTo loc_004BF34B
  loc_004BE150: var_8004 = CreateObject(global_0041A6EC)
  loc_004BE173: Set var_100 = CreateObject(global_0041A6EC)
  loc_004BE1B7: var_8C = var_11C
  loc_004BE205: Connection.CommandTimeout = 9
  loc_004BE20A: var_D8 = var_100
  loc_004BE25E: 3 = Connection.ScaleLeft
  loc_004BE266: var_D8 = var_100
  loc_004BE2BD: var_100.UnkVCall_0000004Ch
  loc_004BE2C2: var_D8 = var_100.UnkVCall_0000004Ch
  loc_004BE316: var_100.UnkVCall_0000005Ch
  loc_004BE31B: var_D8 = var_100.UnkVCall_0000005Ch
  loc_004BE374: ReDim var_84(0 To 0)
  loc_004BE383: var_8C = global_68
  loc_004BE3FE: var_8010 = "Select Cd_Jogador, Qt_Cartela From PreReserva Where Dt_Sorteio = " & Proc_11_19_4AE990(var_84, var_100, 4) & " Order By Chave"
  loc_004BE409: var_30 = var_8010
  loc_004BE424: var_D8 = Connection.Left
  loc_004BE521: var_D8 = Connection.MousePointer
  loc_004BE5AC: var_D8 = GetPropHsz
  loc_004BE613: var_D8 = Connection.Caption
  loc_004BE658: If var_C8 = 0 Then
  loc_004BE678:   Connection.Caption = var_34
  loc_004BE67D:   var_D8 = var_100
  loc_004BE6C2:   var_8C = "Cd_Jogador"
  loc_004BE718:   Connection.var_94 = Forms
  loc_004BE71D:   var_E0 = var_34
  loc_004BE75C:   var_E4 = var_38
  loc_004BE77A:   var_E8 = SaveProp
  loc_004BE7C9:   Connection.Caption = var_3C
  loc_004BE7CE:   var_EC = var_100
  loc_004BE813:   var_9C = "Qt_Cartela"
  loc_004BE869:   Connection.var_A4 = Forms
  loc_004BE86E:   var_F4 = var_3C
  loc_004BE8AD:   var_F8 = var_40
  loc_004BE8CB:   var_FC = SaveProp
  loc_004BE95A:   var_801C = Proc_11_7_4A5D70(var_70, CLng(var_48), CInt(var_60), &HFFFFFF)
  loc_004BE9AF:   var_D8 = Connection.Enabled
  loc_004BE9EE:   GoTo loc_004BE5F1
  loc_004BE9F3: End If
  loc_004BEA11: var_D8 = Connection.Width
  loc_004BEADC: Connection.CommandTimeout = 9
  loc_004BEAE1: var_D8 = var_100
  loc_004BEB38: "Select Cd_Jogador, Qt_Cartela " = Connection.Left
  loc_004BEB3D: var_D8 = var_100
  loc_004BEB93: Connection.Left = var_50
  loc_004BEB98: var_D8 = var_100
  loc_004BEBF7: var_60 = var_48 & var_160
  loc_004BEC02: var_28 = CStr(var_60)
  loc_004BEC1D: var_DC = Connection.Left
  loc_004BED1F: var_D8 = Connection.MousePointer
  loc_004BEDAA: var_D8 = GetPropHsz
  loc_004BEE11: var_D8 = Connection.Caption
  loc_004BEE56: If var_C8 = 0 Then
  loc_004BEE76:   Connection.Caption = var_34
  loc_004BEE7B:   var_D8 = var_100
  loc_004BEEC0:   var_8C = "Cd_Jogador"
  loc_004BEF16:   Connection.var_94 = Forms
  loc_004BEF1B:   var_E0 = var_34
  loc_004BEF5A:   var_E4 = var_38
  loc_004BEF78:   var_E8 = SaveProp
  loc_004BEFC7:   Connection.Caption = var_3C
  loc_004BEFCC:   var_EC = var_100
  loc_004BF011:   var_9C = "Qt_Cartela"
  loc_004BF067:   Connection.var_A4 = Forms
  loc_004BF06C:   var_F4 = var_3C
  loc_004BF0AB:   var_F8 = var_40
  loc_004BF0C9:   var_FC = SaveProp
  loc_004BF158:   var_802C = Proc_11_7_4A5D70(var_70, CLng(0), CInt(var_60), 0)
  loc_004BF1AD:   var_D8 = Connection.Enabled
  loc_004BF1EC:   GoTo loc_004BEDEF
  loc_004BF1F1: End If
  loc_004BF26A: Connection.Execute "Delete From PreVenda Where Cd_PreVenda = 0", 10, -1
  loc_004BF26F: var_DC = var_19C
  loc_004BF2EB: var_D8 = Connection.Width
  loc_004BF340: Set var_24 = Recordset()
  loc_004BF346: GoTo loc_004BF548
  loc_004BF34B: ' Referenced from: 004BE13E
  loc_004BF35A: var_2C = "ProcessaPreReserva"
  loc_004BF3A7: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004BF3B0:   If var_1A8 = 4 Then GoTo loc_004BF528
  loc_004BF3BD:   If var_1A8 = 5 Then GoTo loc_004BF539
  loc_004BF3C3:   GoTo loc_004BF548
  loc_004BF3CD: Else
  loc_004BF3D4:   var_8038 = Err
  loc_004BF423:   var_803C = Err
  loc_004BF434:   var_D8 = Err
  loc_004BF450:   var_D4 = Err.Number
  loc_004BF455:   var_DC = var_D4
  loc_004BF4B7:   Err = var_D4
  loc_004BF4BC:   var_E4 = Err
  loc_004BF526:   GoTo loc_004BF548
  loc_004BF531:   var_8040 = Resume(-2)
  loc_004BF537:   GoTo loc_004BF548
  loc_004BF542:   var_8044 = Resume(-1)
  loc_004BF548: End If
  loc_004BF548: ' Referenced from: 004BF526
  loc_004BF548: ' Referenced from: 004BF537
  loc_004BF548: Exit Sub
  loc_004BF553: GoTo loc_004BF5B2
  loc_004BF5B1: Exit Sub
  loc_004BF5B2: ' Referenced from: 004BF553
End Sub

Private Sub Proc_15_23_4BF5E0
  Dim var_E0 As Variant
  Dim var_C8 As Me
  Dim var_34 As Variant
  Dim var_D0 As Label
  Dim var_D8 As Label
  Dim var_E4 As Variant
  Dim var_30 As Err
  Dim var_2C As Err
  Dim var_C4 As Err
  Dim var_CC As Me
  loc_004BF62E: On Error GoTo loc_004C0F97
  loc_004BF644: var_8004 = frmSorteioRandomico.Proc_15_24_4C1220(1)
  loc_004BF699: var_44 = var_124.DispID_0534
  loc_004BF6B1: Set var_E0 = var_124.DispID_0534
  loc_004BF6DD: var_C0 = var_E0.UnkVCall_000000DCh
  loc_004BF6E5: var_C4 = var_C0
  loc_004BF72B: If var_C0 Then
  loc_004BF74B:   var_C4 = var_E0.Width
  loc_004BF78A: End If
  loc_004BF809: var_130.DispID_052F(global_112)
  loc_004BF834: var_C4 = SaveProp
  loc_004BF886: var_BC = var_130.Caption
  loc_004BF88B: var_C8 = var_BC
  loc_004BF8E3: If var_BC + 1 Then
  loc_004BF903:   var_130.Caption = var_2C
  loc_004BF908:   var_C4 = var_E0
  loc_004BF94D:   var_7C = "Vl_Cartela"
  loc_004BF997:   var_130.var_84 = Forms
  loc_004BF99C:   var_CC = var_2C
  loc_004BF9F2:   var_D0 = frmSorteioRandomico.lblVl_Cartela
  loc_004BFA95:   var_D0.Caption = CStr("R$ " & Format(0, "#0.00"))
  loc_004BFA9A:   var_D4 = var_D0
  loc_004BFB27:   var_D0.Caption = var_2C
  loc_004BFB2C:   var_C4 = var_E0
  loc_004BFB71:   var_7C = "Vl_Linha"
  loc_004BFBBB:   var_D0.var_84 = Forms
  loc_004BFBC0:   var_CC = var_2C
  loc_004BFC16:   var_D0 = frmSorteioRandomico.lblVl_Linha
  loc_004BFCB9:   var_D0.Caption = CStr("R$ " & Format(0, "#0.00"))
  loc_004BFCBE:   var_D4 = var_D0
  loc_004BFD4B:   var_D0.Caption = var_2C
  loc_004BFD50:   var_C4 = var_E0
  loc_004BFD95:   var_7C = "Vl_Bingo"
  loc_004BFDDF:   var_D0.var_84 = Forms
  loc_004BFDE4:   var_CC = var_2C
  loc_004BFE3A:   var_D0 = frmSorteioRandomico.lblVl_Bingo
  loc_004BFEDD:   var_D0.Caption = CStr("R$ " & Format(0, "#0.00"))
  loc_004BFEE2:   var_D4 = var_D0
  loc_004BFF6F:   var_D0.Caption = var_2C
  loc_004BFF74:   var_C4 = var_E0
  loc_004BFFB9:   var_7C = "Vl_Acumulado"
  loc_004C0003:   var_D0.var_84 = Forms
  loc_004C0008:   var_CC = var_2C
  loc_004C005E:   var_D0 = frmSorteioRandomico.lblVl_Acumulado
  loc_004C0101:   var_D0.Caption = CStr("R$ " & Format(0, "#0.00"))
  loc_004C0106:   var_D4 = var_D0
  loc_004C0193:   var_D0.Caption = var_2C
  loc_004C0198:   var_C4 = var_E0
  loc_004C01DD:   var_7C = "Vl_SuperBingo"
  loc_004C0227:   var_D0.var_84 = Forms
  loc_004C022C:   var_CC = var_2C
  loc_004C0282:   var_D0 = frmSorteioRandomico.lblVl_SuperBingo
  loc_004C02B9:   var_54 = "#0.00"
  loc_004C0325:   var_D0.Caption = CStr("R$ " & Format(0, var_54))
  loc_004C032A:   var_D4 = var_D0
  loc_004C03B8:   Set var_34 = frmSorteioRandomico.lblQt_BolaMaxima
  loc_004C03BE:   var_D8 = var_34
  loc_004C03D7:   var_34.Caption = var_2C
  loc_004C03DC:   var_C4 = var_E0
  loc_004C0421:   var_7C = "Qt_BolaMaxima"
  loc_004C046B:   var_34.var_84 = Forms
  loc_004C0470:   var_CC = var_2C
  loc_004C04AF:   var_D0 = var_30
  loc_004C04CD:   var_D4 = SaveProp
  loc_004C0533:   var_DC = var_D8
  loc_004C0598: End If
  loc_004C05FD: var_44 = var_188.DispID_04FF
  loc_004C0615: Set var_E4 = var_188.DispID_04FF
  loc_004C0641: var_C0 = var_E4.UnkVCall_000000DCh
  loc_004C0649: var_C4 = var_C0
  loc_004C068F: If var_C0 Then
  loc_004C06AF:   var_C4 = var_E4.Width
  loc_004C06EE: End If
  loc_004C0734: var_194.DispID_0434
  loc_004C075F: var_C4 = SaveProp
  loc_004C07B1: var_BC = var_194.Caption
  loc_004C07B6: var_C8 = var_BC
  loc_004C080E: If var_BC + 1 Then
  loc_004C082E:   var_194.Caption = var_2C
  loc_004C0833:   var_C4 = var_E4
  loc_004C0878:   var_7C = "CartelaInicial"
  loc_004C08C2:   var_194.var_84 = Forms
  loc_004C08C7:   var_CC = var_2C
  loc_004C091D:   var_D0 = frmSorteioRandomico.lblCartelaIni
  loc_004C095B:   var_801C = Proc_11_17_4ADD10(var_54, 0)
  loc_004C097E:   var_D0.Caption = CStr(var_54)
  loc_004C0983:   var_D4 = var_D0
  loc_004C0A08:   var_D0.Caption = var_2C
  loc_004C0A0D:   var_C4 = var_E4
  loc_004C0A52:   var_7C = "CartelaFinal"
  loc_004C0A9C:   var_D0.var_84 = Forms
  loc_004C0AA1:   var_CC = var_2C
  loc_004C0AF7:   var_D0 = frmSorteioRandomico.lblCartelaFim
  loc_004C0B35:   var_8020 = Proc_11_17_4ADD10(var_54, 0)
  loc_004C0B58:   var_D0.Caption = CStr(var_54)
  loc_004C0B5D:   var_D4 = var_D0
  loc_004C0BE2:   var_D0.Caption = var_2C
  loc_004C0BE7:   var_C4 = var_E4
  loc_004C0C2C:   var_7C = "QtCartelas"
  loc_004C0C76:   var_D0.var_84 = Forms
  loc_004C0C7B:   var_CC = var_2C
  loc_004C0CD1:   var_D0 = frmSorteioRandomico.lblQtCartelas
  loc_004C0D0F:   var_8024 = Proc_11_17_4ADD10(var_54, 0)
  loc_004C0D32:   var_D0.Caption = CStr(var_54)
  loc_004C0D37:   var_D4 = var_D0
  loc_004C0DBC:   var_D0.Caption = var_2C
  loc_004C0DC1:   var_C4 = var_E4
  loc_004C0E06:   var_7C = "QtJogadores"
  loc_004C0E50:   var_D0.var_84 = Forms
  loc_004C0E55:   var_CC = var_2C
  loc_004C0EAB:   var_D0 = frmSorteioRandomico.lblQtJogador
  loc_004C0EE9:   var_8028 = Proc_11_17_4ADD10(var_54, 0)
  loc_004C0F0C:   var_D0.Caption = CStr(var_54)
  loc_004C0F11:   var_D4 = var_D0
  loc_004C0F7C: End If
  loc_004C0F92: GoTo loc_004C1194
  loc_004C0F97: ' Referenced from: 004BF62E
  loc_004C0FA6: var_28 = "VerValoresVenda"
  loc_004C0FF3: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004C0FFC:   If var_1D0 = 4 Then GoTo loc_004C1174
  loc_004C1009:   If var_1D0 = 5 Then GoTo loc_004C1185
  loc_004C100F:   GoTo loc_004C1194
  loc_004C1019: Else
  loc_004C1020:   var_8030 = Err
  loc_004C106F:   var_8034 = Err
  loc_004C1080:   var_C4 = Err
  loc_004C109C:   var_C0 = Err.Number
  loc_004C10A1:   var_C8 = var_C0
  loc_004C1103:   Err = var_C0
  loc_004C1108:   var_D0 = Err
  loc_004C1172:   GoTo loc_004C1194
  loc_004C117D:   var_8038 = Resume(-2)
  loc_004C1183:   GoTo loc_004C1194
  loc_004C118E:   var_803C = Resume(-1)
  loc_004C1194: End If
  loc_004C1194: ' Referenced from: 004C1172
  loc_004C1194: ' Referenced from: 004C1183
  loc_004C1194: Exit Sub
  loc_004C119F: GoTo loc_004C11E7
  loc_004C11E6: Exit Sub
  loc_004C11E7: ' Referenced from: 004C119F
End Sub

Private Sub Proc_15_24_4C1220
  Dim var_C8 As Err
  loc_004C126E: On Error GoTo loc_004C1392
  loc_004C128D: var_F4 = global_120
  loc_004C129A: If var_F4 <> 2 Then
  loc_004C12A3:   If var_F4 <= 2 Then GoTo loc_004C138D
  loc_004C12B0:   If var_F4 <= 4 Then GoTo loc_004C132A
  loc_004C12B2:   GoTo loc_004C138D
  loc_004C12B7:   GoTo loc_004C138D
  loc_004C12BC:   GoTo loc_004C138D
  loc_004C12C6: Else
  loc_004C12F8:   If (global_004DC280 = var_30) Then
  loc_004C130A:     var_8008 = frmSorteioRandomico.Proc_15_29_4C4800(1)
  loc_004C1312:   Else
  loc_004C1322:     var_800C = frmSorteioRandomico.Proc_15_29_4C4800(0)
  loc_004C1328:   End If
  loc_004C1328:   GoTo loc_004C138D
  loc_004C135D:   If (global_004DC280 = var_30) Then
  loc_004C136F:     var_8014 = frmSorteioRandomico.Proc_15_33_4CA3A0(0)
  loc_004C1377:   Else
  loc_004C1387:     var_8018 = frmSorteioRandomico.Proc_15_33_4CA3A0(0)
  loc_004C138D:   End If
  loc_004C138D: End If
  loc_004C138D: GoTo loc_004C158F
  loc_004C1392: ' Referenced from: 004C126E
  loc_004C13A1: var_38 = "CalcValores"
  loc_004C13EE: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004C13F7:   If var_F8 = 4 Then GoTo loc_004C156F
  loc_004C1404:   If var_F8 = 5 Then GoTo loc_004C1580
  loc_004C140A:   GoTo loc_004C158F
  loc_004C1414: Else
  loc_004C141B:   var_8020 = Err
  loc_004C146A:   var_8024 = Err
  loc_004C147B:   var_C8 = Err
  loc_004C1497:   var_C4 = Err.Number
  loc_004C149C:   var_CC = var_C4
  loc_004C14FE:   Err = var_C4
  loc_004C1503:   var_D4 = Err
  loc_004C156D:   GoTo loc_004C158F
  loc_004C1578:   var_8028 = Resume(-2)
  loc_004C157E:   GoTo loc_004C158F
  loc_004C1589:   var_802C = Resume(-1)
  loc_004C158F: End If
  loc_004C158F: ' Referenced from: 004C156D
  loc_004C158F: ' Referenced from: 004C157E
  loc_004C158F: Exit Sub
  loc_004C159A: GoTo loc_004C15DE
  loc_004C15DD: Exit Sub
  loc_004C15DE: ' Referenced from: 004C159A
End Sub

Private Sub Proc_15_25_4C1600
  Dim var_B8 As Err
  loc_004C164E: On Error GoTo loc_004C1659
  loc_004C1654: GoTo loc_004C1856
  loc_004C1659: ' Referenced from: 004C164E
  loc_004C1668: var_28 = "CalcValoresTeste"
  loc_004C16B5: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004C16BE:   If var_E0 = 4 Then GoTo loc_004C1836
  loc_004C16CB:   If var_E0 = 5 Then GoTo loc_004C1847
  loc_004C16D1:   GoTo loc_004C1856
  loc_004C16DB: Else
  loc_004C16E2:   var_8008 = Err
  loc_004C1731:   var_800C = Err
  loc_004C1742:   var_B8 = Err
  loc_004C175E:   var_B4 = Err.Number
  loc_004C1763:   var_BC = var_B4
  loc_004C17C5:   Err = var_B4
  loc_004C17CA:   var_C4 = Err
  loc_004C1834:   GoTo loc_004C1856
  loc_004C183F:   var_8010 = Resume(-2)
  loc_004C1845:   GoTo loc_004C1856
  loc_004C1850:   var_8014 = Resume(-1)
  loc_004C1856: End If
  loc_004C1856: ' Referenced from: 004C1834
  loc_004C1856: ' Referenced from: 004C1845
  loc_004C1856: Exit Sub
  loc_004C1861: GoTo loc_004C18A5
  loc_004C18A4: Exit Sub
  loc_004C18A5: ' Referenced from: 004C1861
End Sub

Private Sub Proc_15_26_4C18C0
  Dim var_B8 As Err
  loc_004C190E: On Error GoTo loc_004C1919
  loc_004C1914: GoTo loc_004C1B16
  loc_004C1919: ' Referenced from: 004C190E
  loc_004C1928: var_28 = "CalcValoresEspecial"
  loc_004C1975: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004C197E:   If var_E0 = 4 Then GoTo loc_004C1AF6
  loc_004C198B:   If var_E0 = 5 Then GoTo loc_004C1B07
  loc_004C1991:   GoTo loc_004C1B16
  loc_004C199B: Else
  loc_004C19A2:   var_8008 = Err
  loc_004C19F1:   var_800C = Err
  loc_004C1A02:   var_B8 = Err
  loc_004C1A1E:   var_B4 = Err.Number
  loc_004C1A23:   var_BC = var_B4
  loc_004C1A85:   Err = var_B4
  loc_004C1A8A:   var_C4 = Err
  loc_004C1AF4:   GoTo loc_004C1B16
  loc_004C1AFF:   var_8010 = Resume(-2)
  loc_004C1B05:   GoTo loc_004C1B16
  loc_004C1B10:   var_8014 = Resume(-1)
  loc_004C1B16: End If
  loc_004C1B16: ' Referenced from: 004C1AF4
  loc_004C1B16: ' Referenced from: 004C1B05
  loc_004C1B16: Exit Sub
  loc_004C1B21: GoTo loc_004C1B65
  loc_004C1B64: Exit Sub
  loc_004C1B65: ' Referenced from: 004C1B21
End Sub

Private Sub Proc_15_27_4C1B80
  Dim var_3C As Variant
  Dim var_170 As Variant
  Dim var_160 As Me
  Dim var_15C As Variant
  Dim var_CC As Err
  Dim var_C8 As Err
  Dim var_164 As Me
  loc_004C1BCE: On Error GoTo loc_004C2EC1
  loc_004C1BE0: var_8004 = CreateObject(global_0041A6EC)
  loc_004C1BEB: Set var_3C = CreateObject(global_0041A6EC)
  loc_004C1C03: Set var_170 = var_3C
  loc_004C1C95: Connection.CommandTimeout = 9
  loc_004C1C9A: var_15C = var_170
  loc_004C1CEE: 3 = Connection.ScaleLeft
  loc_004C1CF6: var_15C = var_170
  loc_004C1D4D: var_170.UnkVCall_0000004Ch
  loc_004C1D52: var_15C = var_170.UnkVCall_0000004Ch
  loc_004C1DA6: var_170.UnkVCall_0000005Ch
  loc_004C1DAB: var_15C = var_170.UnkVCall_0000005Ch
  loc_004C1E02: "Select Qt_Cartelas * Vl_Cartela as Vl_ArrecRodada, (Select Vl_Acumulado From Rodada_Config) as Vl_Acumulado " = Connection.Left
  loc_004C1E07: var_15C = var_170
  loc_004C1E60: Connection.Left = var_DC
  loc_004C1E65: var_15C = var_170
  loc_004C1F03: var_B8 = CStr(var_DC & var_18C & global_112)
  loc_004C1F1E: var_160 = Connection.Left
  loc_004C2030: var_15C = Connection.MousePointer
  loc_004C20CD: var_15C = GetPropHsz
  loc_004C2147: var_15C = SaveProp
  loc_004C2190: var_154 = Connection.Caption
  loc_004C2195: var_160 = var_154
  loc_004C21EA: If var_154 + 1 Then
  loc_004C2207:   Connection.Caption = var_C8
  loc_004C220C:   var_15C = var_3C
  loc_004C2251:   var_114 = "Vl_ArrecRodada"
  loc_004C22AA:   Connection.var_11C = Forms
  loc_004C22AF:   var_164 = var_C8
  loc_004C2312:   var_16C = SaveProp
  loc_004C235B:   var_7C = CCur(var_D4)
  loc_004C235E:   var_78 = var_CC
  loc_004C239D:   Connection.Caption = var_C8
  loc_004C23A2:   var_15C = var_3C
  loc_004C23E7:   var_114 = "Vl_Acumulado"
  loc_004C2440:   Connection.var_11C = Forms
  loc_004C2445:   var_164 = var_C8
  loc_004C2487:   var_168 = var_CC
  loc_004C24F1:   var_8C = CCur(var_D4)
  loc_004C24F7:   var_88 = SaveProp
  loc_004C2524: Else
  loc_004C2533:   var_7C = CCur(0)
  loc_004C2536:   var_78 = var_C8
  loc_004C2548:   var_8C = CCur(0)
  loc_004C254E:   var_88 = var_C8
  loc_004C2554: End If
  loc_004C256C: var_15C = Connection.Width
  loc_004C260A: var_80 = Recordset()
  loc_004C2650: var_A0 = var_78
  loc_004C26A2: var_B0 = var_7C
  loc_004C26F1: var_68 = var_7C
  loc_004C2731: var_9C = CCur((CDbl(var_7C) * CCCCCCCDh))
  loc_004C2783: var_58 = var_9C
  loc_004C27CC: var_48 = var_9C
  loc_004C2812: var_44 = CCur((CDbl(var_9C) * 9999999Ah))
  loc_004C2815: var_40 = var_78
  loc_004C2841: var_88 = var_44
  loc_004C28BC: global_004DC094 = "UPDATE Rodadas SET Vl_Linha = " & Replace(CStr(CCur((CDbl(var_9C) * 9999999Ah))), global_004193C8, ".", 1, -1, 0) & ", "
  loc_004C29C1: var_BC = global_004DC094 & "Vl_Bingo = " & Replace(CStr(CCur((CDbl(var_9C) * 0))), global_004193C8, ".", 1, -1, 0) & ",  " & "Vl_Acumulado = "
  loc_004C2AD3: var_8074 = var_BC & Replace(CStr(var_8C + var_44 + var_44), global_004193C8, ".", 1, -1, 0) & ", " & "Vl_IR = " & Replace(CStr(CCur((CDbl(var_7C) * CCCCCCCDh))), global_004193C8, ".", 1, -1, 0)
  loc_004C2BBB: global_004DC094 = var_8074 & ", " & "Vl_Meta = " & Replace(CStr(CCur((CDbl(var_7C) * 9999999Ah))), global_004193C8, ".", 1, -1, 0) & ", "
  loc_004C2C79: global_004DC094 = global_004DC094 & "Vl_Clube = " & Replace(CStr(CCur((CDbl(var_7C) * 1EB851ECh))), global_004193C8, ".", 1, -1, 0) & ", "
  loc_004C2D2F: var_80A8 = global_004DC094 & "Vl_ReceitaBruta = " & Replace(CStr(CCur((CDbl(var_7C) * 47AE147Bh))), global_004193C8, ".", 1, -1, 0) & global_0041961C
  loc_004C2E17: var_15C = var_1D8
  loc_004C2E68: var_160 = Connection.Execute var_80A8 & "Where Id_Rodada = " & CStr(global_112), 10, -1
  loc_004C2EBC: GoTo loc_004C310C
  loc_004C2EC1: ' Referenced from: 004C1BCE
  loc_004C2ED3: var_BC = "CalcValoresPadraoOLD"
  loc_004C2F2F: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004C2F38:   If var_1E0 = 4 Then GoTo loc_004C30EC
  loc_004C2F45:   If var_1E0 = 5 Then GoTo loc_004C30FD
  loc_004C2F4B:   GoTo loc_004C310C
  loc_004C2F55: Else
  loc_004C2F5C:   var_80C0 = Err
  loc_004C2FC6:   var_80C4 = Err
  loc_004C2FDA:   var_15C = Err
  loc_004C2FF6:   var_158 = Err.Number
  loc_004C2FFB:   var_160 = var_158
  loc_004C3069:   Err = var_158
  loc_004C306E:   var_168 = Err
  loc_004C30EA:   GoTo loc_004C310C
  loc_004C30F5:   var_80C8 = Resume(-2)
  loc_004C30FB:   GoTo loc_004C310C
  loc_004C3106:   var_80CC = Resume(-1)
  loc_004C310C: End If
  loc_004C310C: ' Referenced from: 004C30EA
  loc_004C310C: ' Referenced from: 004C30FB
  loc_004C310C: Exit Sub
  loc_004C3118: GoTo loc_004C3182
  loc_004C3181: Exit Sub
  loc_004C3182: ' Referenced from: 004C3118
End Sub

Private Sub Proc_15_28_4C31C0
  Dim var_3C As Variant
  Dim var_170 As Variant
  Dim var_160 As Me
  Dim var_15C As Variant
  Dim var_CC As Err
  Dim var_C8 As Err
  Dim var_164 As Me
  loc_004C320E: On Error GoTo loc_004C4507
  loc_004C3220: var_8004 = CreateObject(global_0041A6EC)
  loc_004C322B: Set var_3C = CreateObject(global_0041A6EC)
  loc_004C3243: Set var_170 = var_3C
  loc_004C32D5: Connection.CommandTimeout = 9
  loc_004C32DA: var_15C = var_170
  loc_004C332E: 3 = Connection.ScaleLeft
  loc_004C3336: var_15C = var_170
  loc_004C338D: var_170.UnkVCall_0000004Ch
  loc_004C3392: var_15C = var_170.UnkVCall_0000004Ch
  loc_004C33E6: var_170.UnkVCall_0000005Ch
  loc_004C33EB: var_15C = var_170.UnkVCall_0000005Ch
  loc_004C3442: "Select Qt_Cartelas * Vl_Cartela as Vl_ArrecRodada, (Select Vl_Acumulado From Rodada_Config) as Vl_Acumulado " = Connection.Left
  loc_004C3447: var_15C = var_170
  loc_004C34A0: Connection.Left = var_DC
  loc_004C34A5: var_15C = var_170
  loc_004C3543: var_B8 = CStr(var_DC & var_18C & global_112)
  loc_004C355E: var_160 = Connection.Left
  loc_004C3670: var_15C = Connection.MousePointer
  loc_004C370D: var_15C = GetPropHsz
  loc_004C3787: var_15C = SaveProp
  loc_004C37D0: var_154 = Connection.Caption
  loc_004C37D5: var_160 = var_154
  loc_004C382A: If var_154 + 1 Then
  loc_004C3847:   Connection.Caption = var_C8
  loc_004C384C:   var_15C = var_3C
  loc_004C3891:   var_114 = "Vl_ArrecRodada"
  loc_004C38EA:   Connection.var_11C = Forms
  loc_004C38EF:   var_164 = var_C8
  loc_004C3952:   var_16C = SaveProp
  loc_004C399B:   var_7C = CCur(var_D4)
  loc_004C399E:   var_78 = var_CC
  loc_004C39DD:   Connection.Caption = var_C8
  loc_004C39E2:   var_15C = var_3C
  loc_004C3A27:   var_114 = "Vl_Acumulado"
  loc_004C3A80:   Connection.var_11C = Forms
  loc_004C3A85:   var_164 = var_C8
  loc_004C3AC7:   var_168 = var_CC
  loc_004C3B31:   var_8C = CCur(var_D4)
  loc_004C3B37:   var_88 = SaveProp
  loc_004C3B64: Else
  loc_004C3B73:   var_7C = CCur(0)
  loc_004C3B76:   var_78 = var_C8
  loc_004C3B88:   var_8C = CCur(0)
  loc_004C3B8E:   var_88 = var_C8
  loc_004C3B94: End If
  loc_004C3BAC: var_15C = Connection.Width
  loc_004C3C4A: var_A0 = Recordset()
  loc_004C3C96: var_B4 = CCur((CDbl(var_7C) * 66666666h))
  loc_004C3C9C: var_B0 = var_78
  loc_004C3CEB: var_80 = var_B4
  loc_004C3D3D: var_68 = var_B4
  loc_004C3D7D: var_9C = CCur((CDbl(var_7C) * 0))
  loc_004C3DCF: var_58 = var_9C
  loc_004C3E18: var_48 = var_9C
  loc_004C3E5E: var_44 = CCur((CDbl(var_9C) * 47AE147Bh))
  loc_004C3E61: var_40 = var_78
  loc_004C3E8D: var_88 = var_44
  loc_004C3F08: global_004DC094 = "UPDATE Rodadas SET Vl_Linha = " & Replace(CStr(CCur((CDbl(var_9C) * C28F5C29h))), global_004193C8, ".", 1, -1, 0) & ", "
  loc_004C3FBF: global_004DC094 = global_004DC094 & "Vl_Bingo = " & Replace(CStr(CCur((CDbl(var_9C) * &HA3D70A4))), global_004193C8, ".", 1, -1, 0) & ",  "
  loc_004C4083: global_004DC094 = global_004DC094 & "Vl_Acumulado = " & Replace(CStr(var_8C + var_44 + var_44), global_004193C8, ".", 1, -1, 0) & ", "
  loc_004C4146: global_004DC094 = global_004DC094 & "Vl_IR = " & Replace(CStr(CCur((CDbl(var_7C) * 33333333h))), global_004193C8, ".", 1, -1, 0) & ", "
  loc_004C4207: global_004DC094 = global_004DC094 & "Vl_Meta = " & Replace(CStr(CCur((CDbl(var_B4) * 9999999Ah))), global_004193C8, ".", 1, -1, 0) & ", "
  loc_004C42C5: global_004DC094 = global_004DC094 & "Vl_Clube = " & Replace(CStr(CCur((CDbl(var_B4) * 1EB851ECh))), global_004193C8, ".", 1, -1, 0) & ", "
  loc_004C43D0: var_B8 = global_004DC094 & "Vl_ReceitaBruta = " & Replace(CStr(var_7C), global_004193C8, ".", 1, -1, 0) & global_0041961C & "Where Id_Rodada = "
  loc_004C445D: var_15C = var_1D8
  loc_004C44AE: var_160 = Connection.Execute var_B8 & CStr(global_112), 10, -1
  loc_004C4502: GoTo loc_004C4752
  loc_004C4507: ' Referenced from: 004C320E
  loc_004C4519: var_BC = "CalcValoresPadraoComIR"
  loc_004C4575: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004C457E:   If var_1E0 = 4 Then GoTo loc_004C4732
  loc_004C458B:   If var_1E0 = 5 Then GoTo loc_004C4743
  loc_004C4591:   GoTo loc_004C4752
  loc_004C459B: Else
  loc_004C45A2:   var_80C0 = Err
  loc_004C460C:   var_80C4 = Err
  loc_004C4620:   var_15C = Err
  loc_004C463C:   var_158 = Err.Number
  loc_004C4641:   var_160 = var_158
  loc_004C46AF:   Err = var_158
  loc_004C46B4:   var_168 = Err
  loc_004C4730:   GoTo loc_004C4752
  loc_004C473B:   var_80C8 = Resume(-2)
  loc_004C4741:   GoTo loc_004C4752
  loc_004C474C:   var_80CC = Resume(-1)
  loc_004C4752: End If
  loc_004C4752: ' Referenced from: 004C4730
  loc_004C4752: ' Referenced from: 004C4741
  loc_004C4752: Exit Sub
  loc_004C475E: GoTo loc_004C47C8
  loc_004C47C7: Exit Sub
  loc_004C47C8: ' Referenced from: 004C475E
End Sub

Private Sub Proc_15_29_4C4800
  Dim var_3C As Variant
  Dim var_170 As Variant
  Dim var_160 As Me
  Dim var_15C As Variant
  Dim var_CC As Err
  Dim var_C8 As Err
  Dim var_164 As Me
  loc_004C484E: On Error GoTo loc_004C5B47
  loc_004C4860: var_8004 = CreateObject(global_0041A6EC)
  loc_004C486B: Set var_3C = CreateObject(global_0041A6EC)
  loc_004C4883: Set var_170 = var_3C
  loc_004C4915: Connection.CommandTimeout = 9
  loc_004C491A: var_15C = var_170
  loc_004C496E: 3 = Connection.ScaleLeft
  loc_004C4976: var_15C = var_170
  loc_004C49CD: var_170.UnkVCall_0000004Ch
  loc_004C49D2: var_15C = var_170.UnkVCall_0000004Ch
  loc_004C4A26: var_170.UnkVCall_0000005Ch
  loc_004C4A2B: var_15C = var_170.UnkVCall_0000005Ch
  loc_004C4A82: "Select Qt_Cartelas * Vl_Cartela as Vl_ArrecRodada, (Select Vl_Acumulado From Rodada_Config) as Vl_Acumulado " = Connection.Left
  loc_004C4A87: var_15C = var_170
  loc_004C4AE0: Connection.Left = var_DC
  loc_004C4AE5: var_15C = var_170
  loc_004C4B83: var_B8 = CStr(var_DC & var_18C & global_112)
  loc_004C4B9E: var_160 = Connection.Left
  loc_004C4CB0: var_15C = Connection.MousePointer
  loc_004C4D4D: var_15C = GetPropHsz
  loc_004C4DC7: var_15C = SaveProp
  loc_004C4E10: var_154 = Connection.Caption
  loc_004C4E15: var_160 = var_154
  loc_004C4E6A: If var_154 + 1 Then
  loc_004C4E87:   Connection.Caption = var_C8
  loc_004C4E8C:   var_15C = var_3C
  loc_004C4ED1:   var_114 = "Vl_ArrecRodada"
  loc_004C4F2A:   Connection.var_11C = Forms
  loc_004C4F2F:   var_164 = var_C8
  loc_004C4F92:   var_16C = SaveProp
  loc_004C4FDB:   var_7C = CCur(var_D4)
  loc_004C4FDE:   var_78 = var_CC
  loc_004C501D:   Connection.Caption = var_C8
  loc_004C5022:   var_15C = var_3C
  loc_004C5067:   var_114 = "Vl_Acumulado"
  loc_004C50C0:   Connection.var_11C = Forms
  loc_004C50C5:   var_164 = var_C8
  loc_004C5107:   var_168 = var_CC
  loc_004C5171:   var_8C = CCur(var_D4)
  loc_004C5177:   var_88 = SaveProp
  loc_004C51A4: Else
  loc_004C51B3:   var_7C = CCur(0)
  loc_004C51B6:   var_78 = var_C8
  loc_004C51C8:   var_8C = CCur(0)
  loc_004C51CE:   var_88 = var_C8
  loc_004C51D4: End If
  loc_004C51EC: var_15C = Connection.Width
  loc_004C528A: var_A0 = Recordset()
  loc_004C52D6: var_B4 = CCur((CDbl(var_7C) * 66666666h))
  loc_004C52DC: var_B0 = var_78
  loc_004C532B: var_80 = var_B4
  loc_004C537D: var_68 = var_B4
  loc_004C53BD: var_9C = CCur((CDbl(var_7C) * CCCCCCCDh))
  loc_004C540F: var_58 = var_9C
  loc_004C5458: var_48 = var_9C
  loc_004C549E: var_44 = CCur((CDbl(var_9C) * 47AE147Bh))
  loc_004C54A1: var_40 = var_78
  loc_004C54CD: var_88 = var_44
  loc_004C5548: global_004DC094 = "UPDATE Rodadas SET Vl_Linha = " & Replace(CStr(CCur((CDbl(var_9C) * 9999999Ah))), global_004193C8, ".", 1, -1, 0) & ", "
  loc_004C55FF: global_004DC094 = global_004DC094 & "Vl_Bingo = " & Replace(CStr(CCur((CDbl(var_9C) * 147AE148h))), global_004193C8, ".", 1, -1, 0) & ",  "
  loc_004C56C3: global_004DC094 = global_004DC094 & "Vl_Acumulado = " & Replace(CStr(var_8C + var_44 + var_44), global_004193C8, ".", 1, -1, 0) & ", "
  loc_004C5820: var_8084 = global_004DC094 & "Vl_IR = " & Replace(CStr(CCur((CDbl(var_7C) * 0))), global_004193C8, ".", 1, -1, 0) & ", " & "Vl_IR = " & Replace(CStr(CCur((CDbl(var_7C) * 0))), global_004193C8, ".", 1, -1, 0) & ", " & "Vl_Meta = " & Replace(CStr(CCur((CDbl(var_B4) * 9999999Ah))), global_004193C8, ".", 1, -1, 0)
  loc_004C5905: global_004DC094 = var_8084 & ", " & "Vl_Clube = " & Replace(CStr(CCur((CDbl(var_B4) * 1EB851ECh))), global_004193C8, ".", 1, -1, 0) & ", "
  loc_004C5A10: var_B8 = global_004DC094 & "Vl_ReceitaBruta = " & Replace(CStr(var_7C), global_004193C8, ".", 1, -1, 0) & global_0041961C & "Where Id_Rodada = "
  loc_004C5A9D: var_15C = var_1D8
  loc_004C5AEE: var_160 = Connection.Execute var_B8 & CStr(global_112), 10, -1
  loc_004C5B42: GoTo loc_004C5D92
  loc_004C5B47: ' Referenced from: 004C484E
  loc_004C5B59: var_BC = "CalcValoresPadraoSemIR"
  loc_004C5BB5: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004C5BBE:   If var_1E0 = 4 Then GoTo loc_004C5D72
  loc_004C5BCB:   If var_1E0 = 5 Then GoTo loc_004C5D83
  loc_004C5BD1:   GoTo loc_004C5D92
  loc_004C5BDB: Else
  loc_004C5BE2:   var_80C0 = Err
  loc_004C5C4C:   var_80C4 = Err
  loc_004C5C60:   var_15C = Err
  loc_004C5C7C:   var_158 = Err.Number
  loc_004C5C81:   var_160 = var_158
  loc_004C5CEF:   Err = var_158
  loc_004C5CF4:   var_168 = Err
  loc_004C5D70:   GoTo loc_004C5D92
  loc_004C5D7B:   var_80C8 = Resume(-2)
  loc_004C5D81:   GoTo loc_004C5D92
  loc_004C5D8C:   var_80CC = Resume(-1)
  loc_004C5D92: End If
  loc_004C5D92: ' Referenced from: 004C5D70
  loc_004C5D92: ' Referenced from: 004C5D81
  loc_004C5D92: Exit Sub
  loc_004C5D9E: GoTo loc_004C5E08
  loc_004C5E07: Exit Sub
  loc_004C5E08: ' Referenced from: 004C5D9E
End Sub

Private Sub Proc_15_30_4C5E40
  Dim var_3C As Variant
  Dim var_170 As Variant
  Dim var_160 As Me
  Dim var_15C As Variant
  Dim var_CC As Err
  Dim var_C8 As Err
  Dim var_164 As Me
  loc_004C5E8E: On Error GoTo loc_004C7181
  loc_004C5EA0: var_8004 = CreateObject(global_0041A6EC)
  loc_004C5EAB: Set var_3C = CreateObject(global_0041A6EC)
  loc_004C5EC3: Set var_170 = var_3C
  loc_004C5F55: Connection.CommandTimeout = 9
  loc_004C5F5A: var_15C = var_170
  loc_004C5FAE: 3 = Connection.ScaleLeft
  loc_004C5FB6: var_15C = var_170
  loc_004C600D: var_170.UnkVCall_0000004Ch
  loc_004C6012: var_15C = var_170.UnkVCall_0000004Ch
  loc_004C6066: var_170.UnkVCall_0000005Ch
  loc_004C606B: var_15C = var_170.UnkVCall_0000005Ch
  loc_004C60C2: "Select Qt_Cartelas * Vl_Cartela as Vl_ArrecRodada, (Select Vl_Acumulado From Rodada_Config) as Vl_Acumulado " = Connection.Left
  loc_004C60C7: var_15C = var_170
  loc_004C6120: Connection.Left = var_DC
  loc_004C6125: var_15C = var_170
  loc_004C61C3: var_B8 = CStr(var_DC & var_18C & global_112)
  loc_004C61DE: var_160 = Connection.Left
  loc_004C62F0: var_15C = Connection.MousePointer
  loc_004C638D: var_15C = GetPropHsz
  loc_004C6407: var_15C = SaveProp
  loc_004C6450: var_154 = Connection.Caption
  loc_004C6455: var_160 = var_154
  loc_004C64AA: If var_154 + 1 Then
  loc_004C64C7:   Connection.Caption = var_C8
  loc_004C64CC:   var_15C = var_3C
  loc_004C6511:   var_114 = "Vl_ArrecRodada"
  loc_004C656A:   Connection.var_11C = Forms
  loc_004C656F:   var_164 = var_C8
  loc_004C65D2:   var_16C = SaveProp
  loc_004C661B:   var_7C = CCur(var_D4)
  loc_004C661E:   var_78 = var_CC
  loc_004C665D:   Connection.Caption = var_C8
  loc_004C6662:   var_15C = var_3C
  loc_004C66A7:   var_114 = "Vl_Acumulado"
  loc_004C6700:   Connection.var_11C = Forms
  loc_004C6705:   var_164 = var_C8
  loc_004C6747:   var_168 = var_CC
  loc_004C67B1:   var_8C = CCur(var_D4)
  loc_004C67B7:   var_88 = SaveProp
  loc_004C67E4: Else
  loc_004C67F3:   var_7C = CCur(0)
  loc_004C67F6:   var_78 = var_C8
  loc_004C6808:   var_8C = CCur(0)
  loc_004C680E:   var_88 = var_C8
  loc_004C6814: End If
  loc_004C682C: var_15C = Connection.Width
  loc_004C68CA: var_80 = Recordset()
  loc_004C6910: var_A0 = var_78
  loc_004C6962: var_B0 = var_7C
  loc_004C69B1: var_68 = var_7C
  loc_004C69F1: var_9C = CCur((CDbl(var_7C) * CCCCCCCDh))
  loc_004C6A43: var_58 = var_9C
  loc_004C6A8C: var_48 = var_9C
  loc_004C6AD2: var_44 = CCur((CDbl(var_9C) * 9999999Ah))
  loc_004C6AD5: var_40 = var_78
  loc_004C6B01: var_88 = var_44
  loc_004C6B7C: global_004DC094 = "UPDATE Rodadas SET Vl_Linha = " & Replace(CStr(CCur((CDbl(var_9C) * 9999999Ah))), global_004193C8, ".", 1, -1, 0) & ", "
  loc_004C6C81: var_BC = global_004DC094 & "Vl_Bingo = " & Replace(CStr(CCur((CDbl(var_9C) * 0))), global_004193C8, ".", 1, -1, 0) & ",  " & "Vl_Acumulado = "
  loc_004C6D93: var_8074 = var_BC & Replace(CStr(var_8C + var_44 + var_44), global_004193C8, ".", 1, -1, 0) & ", " & "Vl_IR = " & Replace(CStr(CCur((CDbl(var_7C) * 0))), global_004193C8, ".", 1, -1, 0)
  loc_004C6EC9: var_BC = var_8074 & ", " & "Vl_Meta = " & Replace(CStr(CCur((CDbl(var_7C) * 0))), global_004193C8, ".", 1, -1, 0) & ", " & "Vl_Clube = "
  loc_004C6FD5: var_80A4 = var_BC & Replace(CStr(CCur((CDbl(var_7C) * 0))), global_004193C8, ".", 1, -1, 0) & ", " & "Vl_ReceitaBruta = " & Replace(CStr(CCur((CDbl(var_7C) * 66666666h))), global_004193C8, ".", 1, -1, 0)
  loc_004C70D7: var_15C = var_1D8
  loc_004C7128: var_160 = Connection.Execute var_80A4 & global_0041961C & "Where Id_Rodada = " & CStr(global_112), 10, -1
  loc_004C717C: GoTo loc_004C73CC
  loc_004C7181: ' Referenced from: 004C5E8E
  loc_004C7193: var_BC = "CalcValoresPadraoSemIR_ate_26122001"
  loc_004C71EF: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004C71F8:   If var_1E0 = 4 Then GoTo loc_004C73AC
  loc_004C7205:   If var_1E0 = 5 Then GoTo loc_004C73BD
  loc_004C720B:   GoTo loc_004C73CC
  loc_004C7215: Else
  loc_004C721C:   var_80C0 = Err
  loc_004C7286:   var_80C4 = Err
  loc_004C729A:   var_15C = Err
  loc_004C72B6:   var_158 = Err.Number
  loc_004C72BB:   var_160 = var_158
  loc_004C7329:   Err = var_158
  loc_004C732E:   var_168 = Err
  loc_004C73AA:   GoTo loc_004C73CC
  loc_004C73B5:   var_80C8 = Resume(-2)
  loc_004C73BB:   GoTo loc_004C73CC
  loc_004C73C6:   var_80CC = Resume(-1)
  loc_004C73CC: End If
  loc_004C73CC: ' Referenced from: 004C73AA
  loc_004C73CC: ' Referenced from: 004C73BB
  loc_004C73CC: Exit Sub
  loc_004C73D8: GoTo loc_004C7442
  loc_004C7441: Exit Sub
  loc_004C7442: ' Referenced from: 004C73D8
End Sub

Private Sub Proc_15_31_4C7480
  Dim var_34 As Variant
  Dim var_160 As Variant
  Dim var_150 As Me
  Dim var_14C As Variant
  Dim var_BC As Err
  Dim var_B8 As Err
  Dim var_154 As Me
  loc_004C74CE: On Error GoTo loc_004C8918
  loc_004C74E0: var_8004 = CreateObject(global_0041A6EC)
  loc_004C74EB: Set var_34 = CreateObject(global_0041A6EC)
  loc_004C7503: Set var_160 = var_34
  loc_004C7547: var_104 = var_17C
  loc_004C7595: Connection.CommandTimeout = 9
  loc_004C759A: var_14C = var_160
  loc_004C75EE: 3 = Connection.ScaleLeft
  loc_004C75F6: var_14C = var_160
  loc_004C764D: var_160.UnkVCall_0000004Ch
  loc_004C7652: var_14C = var_160.UnkVCall_0000004Ch
  loc_004C76A6: var_160.UnkVCall_0000005Ch
  loc_004C76AB: var_14C = var_160.UnkVCall_0000005Ch
  loc_004C7702: "Select Vl_Linha, Vl_Bingo, Vl_Acumulado, " = Connection.Left
  loc_004C7707: var_14C = var_160
  loc_004C7760: Connection.Left = var_CC
  loc_004C7765: var_14C = var_160
  loc_004C782C: var_A8 = CStr(var_CC & var_104 & global_112 & ") as Vl_ArrecRodada ")
  loc_004C7847: var_150 = Connection.Left
  loc_004C78D3: Connection.Left = var_CC
  loc_004C78D8: var_14C = var_160
  loc_004C794B: var_A8 = CStr(var_CC & var_104)
  loc_004C7966: var_150 = Connection.Left
  loc_004C7A71: var_14C = Connection.MousePointer
  loc_004C7B0E: var_14C = GetPropHsz
  loc_004C7B88: var_14C = SaveProp
  loc_004C7BD1: var_144 = Connection.Caption
  loc_004C7BD6: var_150 = var_144
  loc_004C7C2B: If var_144 + 1 Then
  loc_004C7C48:   Connection.Caption = var_B8
  loc_004C7C4D:   var_14C = var_34
  loc_004C7C92:   var_104 = "Vl_ArrecRodada"
  loc_004C7CEB:   Connection.var_10C = Forms
  loc_004C7CF0:   var_154 = var_B8
  loc_004C7D32:   var_158 = var_BC
  loc_004C7D9C:   var_6C = CCur(var_C4)
  loc_004C7D9F:   var_68 = SaveProp
  loc_004C7DDE:   Connection.Caption = var_B8
  loc_004C7DE3:   var_14C = var_34
  loc_004C7E28:   var_104 = "Vl_Acumulado"
  loc_004C7E81:   Connection.var_10C = Forms
  loc_004C7E86:   var_154 = var_B8
  loc_004C7EC8:   var_158 = var_BC
  loc_004C7EE9:   var_15C = SaveProp
  loc_004C7F32:   var_74 = CCur(var_C4)
  loc_004C7F74:   Connection.Caption = var_B8
  loc_004C7F79:   var_14C = var_34
  loc_004C7FBE:   var_104 = "Vl_Linha"
  loc_004C8017:   Connection.var_10C = Forms
  loc_004C801C:   var_154 = var_B8
  loc_004C807F:   var_15C = SaveProp
  loc_004C80C8:   var_8C = CCur(var_C4)
  loc_004C80CE:   var_88 = var_BC
  loc_004C8110:   Connection.Caption = var_B8
  loc_004C8115:   var_14C = var_34
  loc_004C815A:   var_104 = "Vl_Bingo"
  loc_004C81B3:   Connection.var_10C = Forms
  loc_004C81B8:   var_154 = var_B8
  loc_004C81FA:   var_158 = var_BC
  loc_004C8264:   var_A4 = CCur(var_C4)
  loc_004C826A:   var_A0 = SaveProp
  loc_004C8297: Else
  loc_004C82A6:   var_6C = CCur(0)
  loc_004C82A9:   var_68 = var_B8
  loc_004C82BB:   var_74 = CCur(0)
  loc_004C82BE:   var_70 = var_B8
  loc_004C82D0:   var_8C = CCur(0)
  loc_004C82D6:   var_88 = var_B8
  loc_004C82EB:   var_A4 = CCur(0)
  loc_004C82F1:   var_A0 = var_B8
  loc_004C82F7: End If
  loc_004C830F: var_14C = Connection.Width
  loc_004C83B0: var_9C = CCur((CDbl(var_6C) * 70A3D70Ah))
  loc_004C83B6: var_98 = Recordset()
  loc_004C83F9: var_64 = CCur((CDbl(var_6C) * 1EB851ECh))
  loc_004C83FC: var_60 = var_68
  loc_004C843C: var_84 = CCur((CDbl(var_6C) * CCCCCCCDh))
  loc_004C8442: var_80 = var_6C
  loc_004C849B: If var_6C <= var_A0 Then
  loc_004C849D:   If Not Asm.l_flag Then
  loc_004C84A8:     If CCur((CDbl(var_84) * 0)) >= var_A4 Then GoTo loc_004C84C3
  loc_004C84AA:   End If
  loc_004C84B7:   var_54 = var_A4
  loc_004C84C0:   var_50 = var_A0
  loc_004C84C3: End If
  loc_004C8519: If var_A0 <= var_88 Then
  loc_004C851B:   If Not Asm.l_flag Then
  loc_004C8526:     If CCur((CDbl(var_84) * 9999999Ah)) >= var_8C Then GoTo loc_004C8541
  loc_004C8528:   End If
  loc_004C8535:   var_44 = var_8C
  loc_004C853E:   var_40 = var_88
  loc_004C8541: End If
  loc_004C8584: var_38 = var_88
  loc_004C85A4: var_74 = var_74 + CCur((CDbl(var_84) * 9999999Ah))
  loc_004C85A7: var_70 = var_74
  loc_004C86AF: var_805C = "UPDATE Rodadas SET Vl_Linha = " & Replace(CStr(var_44), global_004193C8, ".", 1, -1, 0) & ", " & "Vl_Bingo = " & Replace(CStr(var_54), global_004193C8, ".", 1, -1, 0)
  loc_004C87E1: var_A8 = var_805C & ",  " & "Vl_Acumulado = " & Replace(CStr(var_74), global_004193C8, ".", 1, -1, 0) & global_0041961C & "Where Id_Rodada = "
  loc_004C886E: var_14C = var_1E8
  loc_004C88BF: var_150 = Connection.Execute var_A8 & CStr(global_112), 10, -1
  loc_004C8913: GoTo loc_004C8B63
  loc_004C8918: ' Referenced from: 004C74CE
  loc_004C892A: var_AC = "CalcValoresPremioGarantido"
  loc_004C8986: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004C898F:   If var_1F0 = 4 Then GoTo loc_004C8B43
  loc_004C899C:   If var_1F0 = 5 Then GoTo loc_004C8B54
  loc_004C89A2:   GoTo loc_004C8B63
  loc_004C89AC: Else
  loc_004C89B3:   var_8088 = Err
  loc_004C8A1D:   var_808C = Err
  loc_004C8A31:   var_14C = Err
  loc_004C8A4D:   var_148 = Err.Number
  loc_004C8A52:   var_150 = var_148
  loc_004C8AC0:   Err = var_148
  loc_004C8AC5:   var_158 = Err
  loc_004C8B41:   GoTo loc_004C8B63
  loc_004C8B4C:   var_8090 = Resume(-2)
  loc_004C8B52:   GoTo loc_004C8B63
  loc_004C8B5D:   var_8094 = Resume(-1)
  loc_004C8B63: End If
  loc_004C8B63: ' Referenced from: 004C8B41
  loc_004C8B63: ' Referenced from: 004C8B52
  loc_004C8B63: Exit Sub
  loc_004C8B6F: GoTo loc_004C8BD9
  loc_004C8BD8: Exit Sub
  loc_004C8BD9: ' Referenced from: 004C8B6F
End Sub

Private Sub Proc_15_32_4C8C10
  Dim var_34 As Variant
  Dim var_160 As Variant
  Dim var_150 As Me
  Dim var_14C As Variant
  Dim var_BC As Err
  Dim var_B8 As Err
  Dim var_154 As Me
  loc_004C8C5E: On Error GoTo loc_004CA0A8
  loc_004C8C70: var_8004 = CreateObject(global_0041A6EC)
  loc_004C8C7B: Set var_34 = CreateObject(global_0041A6EC)
  loc_004C8C93: Set var_160 = var_34
  loc_004C8CD7: var_104 = var_17C
  loc_004C8D25: Connection.CommandTimeout = 9
  loc_004C8D2A: var_14C = var_160
  loc_004C8D7E: 3 = Connection.ScaleLeft
  loc_004C8D86: var_14C = var_160
  loc_004C8DDD: var_160.UnkVCall_0000004Ch
  loc_004C8DE2: var_14C = var_160.UnkVCall_0000004Ch
  loc_004C8E36: var_160.UnkVCall_0000005Ch
  loc_004C8E3B: var_14C = var_160.UnkVCall_0000005Ch
  loc_004C8E92: "Select Vl_Linha, Vl_Bingo, Vl_Acumulado, " = Connection.Left
  loc_004C8E97: var_14C = var_160
  loc_004C8EF0: Connection.Left = var_CC
  loc_004C8EF5: var_14C = var_160
  loc_004C8FBC: var_A8 = CStr(var_CC & var_104 & global_112 & ") as Vl_ArrecRodada ")
  loc_004C8FD7: var_150 = Connection.Left
  loc_004C9063: Connection.Left = var_CC
  loc_004C9068: var_14C = var_160
  loc_004C90DB: var_A8 = CStr(var_CC & var_104)
  loc_004C90F6: var_150 = Connection.Left
  loc_004C9201: var_14C = Connection.MousePointer
  loc_004C929E: var_14C = GetPropHsz
  loc_004C9318: var_14C = SaveProp
  loc_004C9361: var_144 = Connection.Caption
  loc_004C9366: var_150 = var_144
  loc_004C93BB: If var_144 + 1 Then
  loc_004C93D8:   Connection.Caption = var_B8
  loc_004C93DD:   var_14C = var_34
  loc_004C9422:   var_104 = "Vl_ArrecRodada"
  loc_004C947B:   Connection.var_10C = Forms
  loc_004C9480:   var_154 = var_B8
  loc_004C94C2:   var_158 = var_BC
  loc_004C952C:   var_6C = CCur(var_C4)
  loc_004C952F:   var_68 = SaveProp
  loc_004C956E:   Connection.Caption = var_B8
  loc_004C9573:   var_14C = var_34
  loc_004C95B8:   var_104 = "Vl_Acumulado"
  loc_004C9611:   Connection.var_10C = Forms
  loc_004C9616:   var_154 = var_B8
  loc_004C9658:   var_158 = var_BC
  loc_004C9679:   var_15C = SaveProp
  loc_004C96C2:   var_74 = CCur(var_C4)
  loc_004C9704:   Connection.Caption = var_B8
  loc_004C9709:   var_14C = var_34
  loc_004C974E:   var_104 = "Vl_Linha"
  loc_004C97A7:   Connection.var_10C = Forms
  loc_004C97AC:   var_154 = var_B8
  loc_004C980F:   var_15C = SaveProp
  loc_004C9858:   var_8C = CCur(var_C4)
  loc_004C985E:   var_88 = var_BC
  loc_004C98A0:   Connection.Caption = var_B8
  loc_004C98A5:   var_14C = var_34
  loc_004C98EA:   var_104 = "Vl_Bingo"
  loc_004C9943:   Connection.var_10C = Forms
  loc_004C9948:   var_154 = var_B8
  loc_004C998A:   var_158 = var_BC
  loc_004C99F4:   var_A4 = CCur(var_C4)
  loc_004C99FA:   var_A0 = SaveProp
  loc_004C9A27: Else
  loc_004C9A36:   var_6C = CCur(0)
  loc_004C9A39:   var_68 = var_B8
  loc_004C9A4B:   var_74 = CCur(0)
  loc_004C9A4E:   var_70 = var_B8
  loc_004C9A60:   var_8C = CCur(0)
  loc_004C9A66:   var_88 = var_B8
  loc_004C9A7B:   var_A4 = CCur(0)
  loc_004C9A81:   var_A0 = var_B8
  loc_004C9A87: End If
  loc_004C9A9F: var_14C = Connection.Width
  loc_004C9B40: var_9C = CCur((CDbl(var_6C) * 66666666h))
  loc_004C9B46: var_98 = Recordset()
  loc_004C9B89: var_64 = CCur((CDbl(var_6C) * 0))
  loc_004C9B8C: var_60 = var_68
  loc_004C9BCC: var_84 = CCur((CDbl(var_6C) * 0))
  loc_004C9BD2: var_80 = var_6C
  loc_004C9C2B: If var_6C <= var_A0 Then
  loc_004C9C2D:   If Not Asm.l_flag Then
  loc_004C9C38:     If CCur((CDbl(var_84) * &HA3D70A4)) >= var_A4 Then GoTo loc_004C9C53
  loc_004C9C3A:   End If
  loc_004C9C47:   var_54 = var_A4
  loc_004C9C50:   var_50 = var_A0
  loc_004C9C53: End If
  loc_004C9CA9: If var_A0 <= var_88 Then
  loc_004C9CAB:   If Not Asm.l_flag Then
  loc_004C9CB6:     If CCur((CDbl(var_84) * C28F5C29h)) >= var_8C Then GoTo loc_004C9CD1
  loc_004C9CB8:   End If
  loc_004C9CC5:   var_44 = var_8C
  loc_004C9CCE:   var_40 = var_88
  loc_004C9CD1: End If
  loc_004C9D14: var_38 = var_88
  loc_004C9D34: var_74 = var_74 + CCur((CDbl(var_84) * 47AE147Bh))
  loc_004C9D37: var_70 = var_74
  loc_004C9E3F: var_805C = "UPDATE Rodadas SET Vl_Linha = " & Replace(CStr(var_44), global_004193C8, ".", 1, -1, 0) & ", " & "Vl_Bingo = " & Replace(CStr(var_54), global_004193C8, ".", 1, -1, 0)
  loc_004C9F71: var_A8 = var_805C & ",  " & "Vl_Acumulado = " & Replace(CStr(var_74), global_004193C8, ".", 1, -1, 0) & global_0041961C & "Where Id_Rodada = "
  loc_004C9FFE: var_14C = var_1E8
  loc_004CA04F: var_150 = Connection.Execute var_A8 & CStr(global_112), 10, -1
  loc_004CA0A3: GoTo loc_004CA2F3
  loc_004CA0A8: ' Referenced from: 004C8C5E
  loc_004CA0BA: var_AC = "CalcValoresPremioGarantidoComIR"
  loc_004CA116: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004CA11F:   If var_1F0 = 4 Then GoTo loc_004CA2D3
  loc_004CA12C:   If var_1F0 = 5 Then GoTo loc_004CA2E4
  loc_004CA132:   GoTo loc_004CA2F3
  loc_004CA13C: Else
  loc_004CA143:   var_8088 = Err
  loc_004CA1AD:   var_808C = Err
  loc_004CA1C1:   var_14C = Err
  loc_004CA1DD:   var_148 = Err.Number
  loc_004CA1E2:   var_150 = var_148
  loc_004CA250:   Err = var_148
  loc_004CA255:   var_158 = Err
  loc_004CA2D1:   GoTo loc_004CA2F3
  loc_004CA2DC:   var_8090 = Resume(-2)
  loc_004CA2E2:   GoTo loc_004CA2F3
  loc_004CA2ED:   var_8094 = Resume(-1)
  loc_004CA2F3: End If
  loc_004CA2F3: ' Referenced from: 004CA2D1
  loc_004CA2F3: ' Referenced from: 004CA2E2
  loc_004CA2F3: Exit Sub
  loc_004CA2FF: GoTo loc_004CA369
  loc_004CA368: Exit Sub
  loc_004CA369: ' Referenced from: 004CA2FF
End Sub

Private Sub Proc_15_33_4CA3A0
  Dim var_34 As Variant
  Dim var_160 As Variant
  Dim var_150 As Me
  Dim var_14C As Variant
  Dim var_BC As Err
  Dim var_B8 As Err
  Dim var_154 As Me
  loc_004CA3EE: On Error GoTo loc_004CB838
  loc_004CA400: var_8004 = CreateObject(global_0041A6EC)
  loc_004CA40B: Set var_34 = CreateObject(global_0041A6EC)
  loc_004CA423: Set var_160 = var_34
  loc_004CA467: var_104 = var_17C
  loc_004CA4B5: Connection.CommandTimeout = 9
  loc_004CA4BA: var_14C = var_160
  loc_004CA50E: 3 = Connection.ScaleLeft
  loc_004CA516: var_14C = var_160
  loc_004CA56D: var_160.UnkVCall_0000004Ch
  loc_004CA572: var_14C = var_160.UnkVCall_0000004Ch
  loc_004CA5C6: var_160.UnkVCall_0000005Ch
  loc_004CA5CB: var_14C = var_160.UnkVCall_0000005Ch
  loc_004CA622: "Select Vl_Linha, Vl_Bingo, Vl_Acumulado, " = Connection.Left
  loc_004CA627: var_14C = var_160
  loc_004CA680: Connection.Left = var_CC
  loc_004CA685: var_14C = var_160
  loc_004CA74C: var_A8 = CStr(var_CC & var_104 & global_112 & ") as Vl_ArrecRodada ")
  loc_004CA767: var_150 = Connection.Left
  loc_004CA7F3: Connection.Left = var_CC
  loc_004CA7F8: var_14C = var_160
  loc_004CA86B: var_A8 = CStr(var_CC & var_104)
  loc_004CA886: var_150 = Connection.Left
  loc_004CA991: var_14C = Connection.MousePointer
  loc_004CAA2E: var_14C = GetPropHsz
  loc_004CAAA8: var_14C = SaveProp
  loc_004CAAF1: var_144 = Connection.Caption
  loc_004CAAF6: var_150 = var_144
  loc_004CAB4B: If var_144 + 1 Then
  loc_004CAB68:   Connection.Caption = var_B8
  loc_004CAB6D:   var_14C = var_34
  loc_004CABB2:   var_104 = "Vl_ArrecRodada"
  loc_004CAC0B:   Connection.var_10C = Forms
  loc_004CAC10:   var_154 = var_B8
  loc_004CAC52:   var_158 = var_BC
  loc_004CACBC:   var_6C = CCur(var_C4)
  loc_004CACBF:   var_68 = SaveProp
  loc_004CACFE:   Connection.Caption = var_B8
  loc_004CAD03:   var_14C = var_34
  loc_004CAD48:   var_104 = "Vl_Acumulado"
  loc_004CADA1:   Connection.var_10C = Forms
  loc_004CADA6:   var_154 = var_B8
  loc_004CADE8:   var_158 = var_BC
  loc_004CAE09:   var_15C = SaveProp
  loc_004CAE52:   var_74 = CCur(var_C4)
  loc_004CAE94:   Connection.Caption = var_B8
  loc_004CAE99:   var_14C = var_34
  loc_004CAEDE:   var_104 = "Vl_Linha"
  loc_004CAF37:   Connection.var_10C = Forms
  loc_004CAF3C:   var_154 = var_B8
  loc_004CAF9F:   var_15C = SaveProp
  loc_004CAFE8:   var_8C = CCur(var_C4)
  loc_004CAFEE:   var_88 = var_BC
  loc_004CB030:   Connection.Caption = var_B8
  loc_004CB035:   var_14C = var_34
  loc_004CB07A:   var_104 = "Vl_Bingo"
  loc_004CB0D3:   Connection.var_10C = Forms
  loc_004CB0D8:   var_154 = var_B8
  loc_004CB11A:   var_158 = var_BC
  loc_004CB184:   var_A4 = CCur(var_C4)
  loc_004CB18A:   var_A0 = SaveProp
  loc_004CB1B7: Else
  loc_004CB1C6:   var_6C = CCur(0)
  loc_004CB1C9:   var_68 = var_B8
  loc_004CB1DB:   var_74 = CCur(0)
  loc_004CB1DE:   var_70 = var_B8
  loc_004CB1F0:   var_8C = CCur(0)
  loc_004CB1F6:   var_88 = var_B8
  loc_004CB20B:   var_A4 = CCur(0)
  loc_004CB211:   var_A0 = var_B8
  loc_004CB217: End If
  loc_004CB22F: var_14C = Connection.Width
  loc_004CB2D0: var_9C = CCur((CDbl(var_6C) * 66666666h))
  loc_004CB2D6: var_98 = Recordset()
  loc_004CB319: var_64 = CCur((CDbl(var_6C) * 0))
  loc_004CB31C: var_60 = var_68
  loc_004CB35C: var_84 = CCur((CDbl(var_6C) * CCCCCCCDh))
  loc_004CB362: var_80 = var_6C
  loc_004CB3BB: If var_6C <= var_A0 Then
  loc_004CB3BD:   If Not Asm.l_flag Then
  loc_004CB3C8:     If CCur((CDbl(var_84) * 147AE148h)) >= var_A4 Then GoTo loc_004CB3E3
  loc_004CB3CA:   End If
  loc_004CB3D7:   var_54 = var_A4
  loc_004CB3E0:   var_50 = var_A0
  loc_004CB3E3: End If
  loc_004CB439: If var_A0 <= var_88 Then
  loc_004CB43B:   If Not Asm.l_flag Then
  loc_004CB446:     If CCur((CDbl(var_84) * 9999999Ah)) >= var_8C Then GoTo loc_004CB461
  loc_004CB448:   End If
  loc_004CB455:   var_44 = var_8C
  loc_004CB45E:   var_40 = var_88
  loc_004CB461: End If
  loc_004CB4A4: var_38 = var_88
  loc_004CB4C4: var_74 = var_74 + CCur((CDbl(var_84) * 47AE147Bh))
  loc_004CB4C7: var_70 = var_74
  loc_004CB5CF: var_805C = "UPDATE Rodadas SET Vl_Linha = " & Replace(CStr(var_44), global_004193C8, ".", 1, -1, 0) & ", " & "Vl_Bingo = " & Replace(CStr(var_54), global_004193C8, ".", 1, -1, 0)
  loc_004CB701: var_A8 = var_805C & ",  " & "Vl_Acumulado = " & Replace(CStr(var_74), global_004193C8, ".", 1, -1, 0) & global_0041961C & "Where Id_Rodada = "
  loc_004CB78E: var_14C = var_1E8
  loc_004CB7DF: var_150 = Connection.Execute var_A8 & CStr(global_112), 10, -1
  loc_004CB833: GoTo loc_004CBA83
  loc_004CB838: ' Referenced from: 004CA3EE
  loc_004CB84A: var_AC = "CalcValoresPremioGarantidoSemIR"
  loc_004CB8A6: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004CB8AF:   If var_1F0 = 4 Then GoTo loc_004CBA63
  loc_004CB8BC:   If var_1F0 = 5 Then GoTo loc_004CBA74
  loc_004CB8C2:   GoTo loc_004CBA83
  loc_004CB8CC: Else
  loc_004CB8D3:   var_8088 = Err
  loc_004CB93D:   var_808C = Err
  loc_004CB951:   var_14C = Err
  loc_004CB96D:   var_148 = Err.Number
  loc_004CB972:   var_150 = var_148
  loc_004CB9E0:   Err = var_148
  loc_004CB9E5:   var_158 = Err
  loc_004CBA61:   GoTo loc_004CBA83
  loc_004CBA6C:   var_8090 = Resume(-2)
  loc_004CBA72:   GoTo loc_004CBA83
  loc_004CBA7D:   var_8094 = Resume(-1)
  loc_004CBA83: End If
  loc_004CBA83: ' Referenced from: 004CBA61
  loc_004CBA83: ' Referenced from: 004CBA72
  loc_004CBA83: Exit Sub
  loc_004CBA8F: GoTo loc_004CBAF9
  loc_004CBAF8: Exit Sub
  loc_004CBAF9: ' Referenced from: 004CBA8F
End Sub

Private Sub Proc_15_34_4CBB30
  Dim var_34 As Variant
  Dim var_160 As Variant
  Dim var_150 As Me
  Dim var_14C As Variant
  Dim var_BC As Err
  Dim var_B8 As Err
  Dim var_154 As Me
  loc_004CBB7E: On Error GoTo loc_004CCFC8
  loc_004CBB90: var_8004 = CreateObject(global_0041A6EC)
  loc_004CBB9B: Set var_34 = CreateObject(global_0041A6EC)
  loc_004CBBB3: Set var_160 = var_34
  loc_004CBBF7: var_104 = var_17C
  loc_004CBC45: Connection.CommandTimeout = 9
  loc_004CBC4A: var_14C = var_160
  loc_004CBC9E: 3 = Connection.ScaleLeft
  loc_004CBCA6: var_14C = var_160
  loc_004CBCFD: var_160.UnkVCall_0000004Ch
  loc_004CBD02: var_14C = var_160.UnkVCall_0000004Ch
  loc_004CBD56: var_160.UnkVCall_0000005Ch
  loc_004CBD5B: var_14C = var_160.UnkVCall_0000005Ch
  loc_004CBDB2: "Select Vl_Linha, Vl_Bingo, Vl_Acumulado, " = Connection.Left
  loc_004CBDB7: var_14C = var_160
  loc_004CBE10: Connection.Left = var_CC
  loc_004CBE15: var_14C = var_160
  loc_004CBEDC: var_A8 = CStr(var_CC & var_104 & global_112 & ") as Vl_ArrecRodada ")
  loc_004CBEF7: var_150 = Connection.Left
  loc_004CBF83: Connection.Left = var_CC
  loc_004CBF88: var_14C = var_160
  loc_004CBFFB: var_A8 = CStr(var_CC & var_104)
  loc_004CC016: var_150 = Connection.Left
  loc_004CC121: var_14C = Connection.MousePointer
  loc_004CC1BE: var_14C = GetPropHsz
  loc_004CC238: var_14C = SaveProp
  loc_004CC281: var_144 = Connection.Caption
  loc_004CC286: var_150 = var_144
  loc_004CC2DB: If var_144 + 1 Then
  loc_004CC2F8:   Connection.Caption = var_B8
  loc_004CC2FD:   var_14C = var_34
  loc_004CC342:   var_104 = "Vl_ArrecRodada"
  loc_004CC39B:   Connection.var_10C = Forms
  loc_004CC3A0:   var_154 = var_B8
  loc_004CC3E2:   var_158 = var_BC
  loc_004CC44C:   var_6C = CCur(var_C4)
  loc_004CC44F:   var_68 = SaveProp
  loc_004CC48E:   Connection.Caption = var_B8
  loc_004CC493:   var_14C = var_34
  loc_004CC4D8:   var_104 = "Vl_Acumulado"
  loc_004CC531:   Connection.var_10C = Forms
  loc_004CC536:   var_154 = var_B8
  loc_004CC578:   var_158 = var_BC
  loc_004CC599:   var_15C = SaveProp
  loc_004CC5E2:   var_74 = CCur(var_C4)
  loc_004CC624:   Connection.Caption = var_B8
  loc_004CC629:   var_14C = var_34
  loc_004CC66E:   var_104 = "Vl_Linha"
  loc_004CC6C7:   Connection.var_10C = Forms
  loc_004CC6CC:   var_154 = var_B8
  loc_004CC72F:   var_15C = SaveProp
  loc_004CC778:   var_8C = CCur(var_C4)
  loc_004CC77E:   var_88 = var_BC
  loc_004CC7C0:   Connection.Caption = var_B8
  loc_004CC7C5:   var_14C = var_34
  loc_004CC80A:   var_104 = "Vl_Bingo"
  loc_004CC863:   Connection.var_10C = Forms
  loc_004CC868:   var_154 = var_B8
  loc_004CC8AA:   var_158 = var_BC
  loc_004CC914:   var_A4 = CCur(var_C4)
  loc_004CC91A:   var_A0 = SaveProp
  loc_004CC947: Else
  loc_004CC956:   var_6C = CCur(0)
  loc_004CC959:   var_68 = var_B8
  loc_004CC96B:   var_74 = CCur(0)
  loc_004CC96E:   var_70 = var_B8
  loc_004CC980:   var_8C = CCur(0)
  loc_004CC986:   var_88 = var_B8
  loc_004CC99B:   var_A4 = CCur(0)
  loc_004CC9A1:   var_A0 = var_B8
  loc_004CC9A7: End If
  loc_004CC9BF: var_14C = Connection.Width
  loc_004CCA60: var_9C = CCur((CDbl(var_6C) * 66666666h))
  loc_004CCA66: var_98 = Recordset()
  loc_004CCAA9: var_64 = CCur((CDbl(var_6C) * 0))
  loc_004CCAAC: var_60 = var_68
  loc_004CCAEC: var_84 = CCur((CDbl(var_6C) * CCCCCCCDh))
  loc_004CCAF2: var_80 = var_6C
  loc_004CCB4B: If var_6C <= var_A0 Then
  loc_004CCB4D:   If Not Asm.l_flag Then
  loc_004CCB58:     If CCur((CDbl(var_84) * 0)) >= var_A4 Then GoTo loc_004CCB73
  loc_004CCB5A:   End If
  loc_004CCB67:   var_54 = var_A4
  loc_004CCB70:   var_50 = var_A0
  loc_004CCB73: End If
  loc_004CCBC9: If var_A0 <= var_88 Then
  loc_004CCBCB:   If Not Asm.l_flag Then
  loc_004CCBD6:     If CCur((CDbl(var_84) * 9999999Ah)) >= var_8C Then GoTo loc_004CCBF1
  loc_004CCBD8:   End If
  loc_004CCBE5:   var_44 = var_8C
  loc_004CCBEE:   var_40 = var_88
  loc_004CCBF1: End If
  loc_004CCC34: var_38 = var_88
  loc_004CCC54: var_74 = var_74 + CCur((CDbl(var_84) * 9999999Ah))
  loc_004CCC57: var_70 = var_74
  loc_004CCD5F: var_805C = "UPDATE Rodadas SET Vl_Linha = " & Replace(CStr(var_44), global_004193C8, ".", 1, -1, 0) & ", " & "Vl_Bingo = " & Replace(CStr(var_54), global_004193C8, ".", 1, -1, 0)
  loc_004CCE91: var_A8 = var_805C & ",  " & "Vl_Acumulado = " & Replace(CStr(var_74), global_004193C8, ".", 1, -1, 0) & global_0041961C & "Where Id_Rodada = "
  loc_004CCF1E: var_14C = var_1E8
  loc_004CCF6F: var_150 = Connection.Execute var_A8 & CStr(global_112), 10, -1
  loc_004CCFC3: GoTo loc_004CD213
  loc_004CCFC8: ' Referenced from: 004CBB7E
  loc_004CCFDA: var_AC = "CalcValoresPremioGarantidoSemIR_ate_26122001"
  loc_004CD036: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004CD03F:   If var_1F0 = 4 Then GoTo loc_004CD1F3
  loc_004CD04C:   If var_1F0 = 5 Then GoTo loc_004CD204
  loc_004CD052:   GoTo loc_004CD213
  loc_004CD05C: Else
  loc_004CD063:   var_8088 = Err
  loc_004CD0CD:   var_808C = Err
  loc_004CD0E1:   var_14C = Err
  loc_004CD0FD:   var_148 = Err.Number
  loc_004CD102:   var_150 = var_148
  loc_004CD170:   Err = var_148
  loc_004CD175:   var_158 = Err
  loc_004CD1F1:   GoTo loc_004CD213
  loc_004CD1FC:   var_8090 = Resume(-2)
  loc_004CD202:   GoTo loc_004CD213
  loc_004CD20D:   var_8094 = Resume(-1)
  loc_004CD213: End If
  loc_004CD213: ' Referenced from: 004CD1F1
  loc_004CD213: ' Referenced from: 004CD202
  loc_004CD213: Exit Sub
  loc_004CD21F: GoTo loc_004CD289
  loc_004CD288: Exit Sub
  loc_004CD289: ' Referenced from: 004CD21F
End Sub

Private Sub Proc_15_35_4CD2C0
  Dim var_BC As Variant
  Dim var_C4 As Variant
  Dim var_30 As Variant
  loc_004CD30E: On Error GoTo loc_004CD9AC
  loc_004CD352: var_BC = var_E4
  loc_004CD36B: var_30 = Global.Screen
  loc_004CD370: var_C0 = var_30
  loc_004CD3AF: var_C4 = var_30
  loc_004CD3CB: var_C8 = var_C4
  loc_004CD431: var_BC = frmSorteioRandomico.lblAviso
  loc_004CD44B: var_BC.Caption = "Venda de Bilhetes Finalizada !!!"
  loc_004CD450: var_C0 = var_BC
  loc_004CD4EC: Set var_30 = frmSorteioRandomico.cmdVerVenda
  loc_004CD5A9: var_8018 = "INSERT INTO Rodada_Jogadas (ID_Rodada, Cd_Jogada, Ordem) " & "SELECT " & CStr(global_112) & ", Cd_Jogada, Ordem " & "From Rodada_Jogadas "
  loc_004CD5FA: var_8020 = var_8018 & "Where ID_Rodada = 0 and Not Cd_Jogada in (Select Cd_Jogada From Rodada_Jogadas Where ID_Rodada = " & CStr(global_112)
  loc_004CD679: var_BC = var_F4
  loc_004CD6BB: var_C0 = Connection.Execute var_8020 & global_0041A7EC, 10, -1
  loc_004CD719: var_8030 = frmSorteioRandomico.Proc_15_23_4BF5E0(var_30)
  loc_004CD72D: If global_120 <> 2 Then
  loc_004CD736:   If global_120 <> 3 Then GoTo loc_004CD8AB
  loc_004CD73C: End If
  loc_004CD797: var_24 = "UPDATE Rodada_Config Set Rodada_Config.Vl_Acumulado = Rodadas.Vl_Acumulado " & "FROM Rodada_Config, Rodadas " & "WHERE Rodadas.ID_Rodada = "
  loc_004CD81B: var_BC = var_FC
  loc_004CD85D: var_C0 = Connection.Execute var_24 & CStr(global_112), 10, -1
  loc_004CD8E9: var_BC = var_104
  loc_004CD902: var_30 = Global.Screen
  loc_004CD907: var_C0 = var_30
  loc_004CD946: var_C4 = var_30
  loc_004CD962: var_C8 = var_C4
  loc_004CD9A7: GoTo loc_004CDBA9
  loc_004CD9AC: ' Referenced from: 004CD30E
  loc_004CD9BB: var_28 = "FinalizarVenda"
  loc_004CDA08: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004CDA11:   If var_110 = 4 Then GoTo loc_004CDB89
  loc_004CDA1E:   If var_110 = 5 Then GoTo loc_004CDB9A
  loc_004CDA24:   GoTo loc_004CDBA9
  loc_004CDA2E: Else
  loc_004CDA35:   var_8050 = Err
  loc_004CDA84:   var_8054 = Err
  loc_004CDA95:   var_BC = Err
  loc_004CDAB1:   var_B8 = Err.Number
  loc_004CDAB6:   var_C0 = var_B8
  loc_004CDB18:   Err = var_B8
  loc_004CDB1D:   var_C8 = Err
  loc_004CDB87:   GoTo loc_004CDBA9
  loc_004CDB92:   var_8058 = Resume(-2)
  loc_004CDB98:   GoTo loc_004CDBA9
  loc_004CDBA3:   var_805C = Resume(-1)
  loc_004CDBA9: End If
  loc_004CDBA9: ' Referenced from: 004CDB87
  loc_004CDBA9: ' Referenced from: 004CDB98
  loc_004CDBA9: Exit Sub
  loc_004CDBB4: GoTo loc_004CDBFC
  loc_004CDBFB: Exit Sub
  loc_004CDBFC: ' Referenced from: 004CDBB4
End Sub

Private Sub Proc_15_36_4CDC20
  Dim var_B8 As Variant
  Dim var_C0 As Variant
  Dim var_2C As Variant
  loc_004CDC6E: On Error GoTo loc_004CE041
  loc_004CDCB2: var_B8 = var_E0
  loc_004CDCCB: var_2C = Global.Screen
  loc_004CDCD0: var_BC = var_2C
  loc_004CDD0F: var_C0 = var_2C
  loc_004CDD2B: var_C4 = var_C0
  loc_004CDD91: var_B8 = frmSorteioRandomico.lblAviso
  loc_004CDDAB: var_B8.Caption = "Aguarde...Iniciando Jogo"
  loc_004CDDB0: var_BC = var_B8
  loc_004CDE16: var_B8 = frmSorteioRandomico.lblAviso
  loc_004CDE2B: var_B8.Refresh
  loc_004CDE33: var_BC = var_B8.Refresh
  loc_004CDE96: var_40 = frmSorteioRandomico.AchaJogoRodadaAtual(global_112)
  loc_004CDE9C: var_B8 = var_40
  loc_004CDF06: If CBool(Not(var_40)) Then
  loc_004CDF08:   GoTo loc_004CDF40
  loc_004CDF0A: End If
  loc_004CDF31: var_800C = frmSorteioRandomico.Proc_15_37_4CFD50(global_112, var_40)
  loc_004CDF40: ' Referenced from: 004CDF08
  loc_004CDF7E: var_B8 = var_F8
  loc_004CDF97: var_2C = Global.Screen
  loc_004CDF9C: var_BC = var_2C
  loc_004CDFDB: var_C0 = var_2C
  loc_004CDFF7: var_C4 = var_C0
  loc_004CE03C: GoTo loc_004CE23E
  loc_004CE041: ' Referenced from: 004CDC6E
  loc_004CE050: var_28 = "IniciarJogo"
  loc_004CE09D: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004CE0A6:   If var_104 = 4 Then GoTo loc_004CE21E
  loc_004CE0B3:   If var_104 = 5 Then GoTo loc_004CE22F
  loc_004CE0B9:   GoTo loc_004CE23E
  loc_004CE0C3: Else
  loc_004CE0CA:   var_8018 = Err
  loc_004CE119:   var_801C = Err
  loc_004CE12A:   var_B8 = Err
  loc_004CE146:   var_B4 = Err.Number
  loc_004CE14B:   var_BC = var_B4
  loc_004CE1AD:   Err = var_B4
  loc_004CE1B2:   var_C4 = Err
  loc_004CE21C:   GoTo loc_004CE23E
  loc_004CE227:   var_8020 = Resume(-2)
  loc_004CE22D:   GoTo loc_004CE23E
  loc_004CE238:   var_8024 = Resume(-1)
  loc_004CE23E: End If
  loc_004CE23E: ' Referenced from: 004CE21C
  loc_004CE23E: ' Referenced from: 004CE22D
  loc_004CE23E: Exit Sub
  loc_004CE249: GoTo loc_004CE28D
  loc_004CE28C: Exit Sub
  loc_004CE28D: ' Referenced from: 004CE249
End Sub

Private Sub Proc_15_37_4CFD50(arg_C, arg_10) '4CFD50
  Dim var_E4 As Variant
  Dim var_D4 As Me
  Dim var_48 As Err
  Dim var_44 As Err
  Dim var_D0 As Err
  Dim var_D8 As Me
  loc_004CFDA7: On Error GoTo loc_004D0493
  loc_004CFDC6: var_8004 = CreateObject(global_0041A6EC)
  loc_004CFDE9: Set var_E4 = CreateObject(global_0041A6EC)
  loc_004CFE2D: var_90 = var_100
  loc_004CFE7B: Connection.CommandTimeout = 9
  loc_004CFE80: var_D0 = var_E4
  loc_004CFED4: 3 = Connection.ScaleLeft
  loc_004CFEDC: var_D0 = var_E4
  loc_004CFF33: var_E4.UnkVCall_0000004Ch
  loc_004CFF38: var_D0 = var_E4.UnkVCall_0000004Ch
  loc_004CFF8C: var_E4.UnkVCall_0000005Ch
  loc_004CFF91: var_D0 = var_E4.UnkVCall_0000005Ch
  loc_004CFFFC: var_40 = "Select StatusRodada From Rodadas Where ID_Rodada = " & CStr(arg_C)
  loc_004D0017: var_D0 = Connection.Left
  loc_004D0110: var_D0 = Connection.MousePointer
  loc_004D019B: var_D0 = GetPropHsz
  loc_004D01FA: Connection.Caption = var_44
  loc_004D01FF: var_D0 = var_E4
  loc_004D0244: var_90 = "StatusRodada"
  loc_004D029A: Connection.var_98 = Forms
  loc_004D029F: var_D8 = var_44
  loc_004D02DE: var_DC = var_48
  loc_004D02FC: var_E0 = SaveProp
  loc_004D0345: global_124 = CLng(0)
  loc_004D0372: If global_124 >= 10 Then
  loc_004D037B:   If global_124 <= 11 Then GoTo loc_004D044D
  loc_004D0381: End If
  loc_004D0388: Beep
  loc_004D0395: Beep
  loc_004D041C: MsgBox("Rodada não Iniciada ou Terminada !!!", 64, "INFORMAR BOLA SORTEADA", 10, 10)
  loc_004D046E: var_90 = var_28
  loc_004D0488: var_38 = var_28
  loc_004D048E: GoTo loc_004D0699
  loc_004D0493: ' Referenced from: 004CFDA7
  loc_004D04A2: var_40 = "VerRodadaJogoValido"
  loc_004D04EF: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004D04F8:   If var_12C = 4 Then GoTo loc_004D0679
  loc_004D0505:   If var_12C = 5 Then GoTo loc_004D068A
  loc_004D050B:   GoTo loc_004D0699
  loc_004D0515: Else
  loc_004D051C:   var_8018 = Err
  loc_004D056E:   var_801C = Err
  loc_004D057F:   var_D0 = Err
  loc_004D059B:   var_CC = Err.Number
  loc_004D05A0:   var_D4 = var_CC
  loc_004D0605:   Err = var_CC
  loc_004D060A:   var_DC = Err
  loc_004D0677:   GoTo loc_004D0699
  loc_004D0682:   var_8020 = Resume(-2)
  loc_004D0688:   GoTo loc_004D0699
  loc_004D0693:   var_8024 = Resume(-1)
  loc_004D0699: End If
  loc_004D0699: ' Referenced from: 004D0677
  loc_004D0699: ' Referenced from: 004D0688
  loc_004D0699: Exit Sub
  loc_004D06A4: GoTo loc_004D06FE
  loc_004D06AE: If (0 And 4) Then
  loc_004D06B9: End If
  loc_004D06FD: Exit Sub
  loc_004D06FE: ' Referenced from: 004D06A4
End Sub

Private Sub Proc_15_38_4D0750
  Dim var_F8 As Variant
  Dim var_48 As frmSorteioRandomico.imgBolaSorteada
  Dim var_100 As Variant
  Dim var_40 As Err
  loc_004D079E: On Error GoTo loc_004D17F0
  loc_004D07C5: var_F8 = frmSorteioRandomico.tmrSorteio
  loc_004D07DC: var_F8.Enabled = False
  loc_004D07E1: var_FC = var_F8
  loc_004D0837: global_156 = global_156 + 1
  loc_004D0844: global_156 = global_156+1
  loc_004D0865: var_F8 = global_156
  loc_004D0872: If var_F8 < 91 Then
  loc_004D0880: Else
  loc_004D0886:   var_134 = Err.Raise
  loc_004D088C: End If
  loc_004D08C0: var_8008 = Proc_11_17_4ADD10(var_58, global_144(var_F8*4))
  loc_004D08E5: global_160 = var_58
  loc_004D091E: var_F8 = frmSorteioRandomico.lblOrdemBola
  loc_004D0967: var_F8.Caption = CStr(global_156) & "ª bola sorteada"
  loc_004D096C: var_FC = var_F8
  loc_004D09E5: var_100 = frmSorteioRandomico.imgBolaSorteada
  loc_004D0A6D: var_FC = frmImgBola.imgBola(CInt(var_40))
  loc_004D0AD3: var_100.Picture = {7BF80981-BF32-101A-8BBB00AA00300CAB}()
  loc_004D0AD8: var_104 = var_100
  loc_004D0B40: global_160 = CInt(1)
  loc_004D0BEB: frmSorteioRandomico.Painel.DispID_60030005(global_160, FFFFFFFFh)
  loc_004D0C0F: If global_156 <= 4 Then
  loc_004D0C5A:   Set var_40 = frmSorteioRandomico.lblBolasRecentes(global_156)
  loc_004D0C5F:   var_FC = var_40
  loc_004D0C9E:   var_100 = var_40
  loc_004D0CBD:   var_100.Caption = global_160
  loc_004D0CC2:   var_104 = var_100
  loc_004D0D16: Else
  loc_004D0D52:   Set var_48 = frmSorteioRandomico.lblBolasRecentes(1)
  loc_004D0D57:   var_10C = var_48
  loc_004D0DD1:   Set var_40 = frmSorteioRandomico.lblBolasRecentes(2)
  loc_004D0DD6:   var_FC = var_40
  loc_004D0E15:   var_100 = var_40
  loc_004D0E2E:   var_34 = var_100.Caption
  loc_004D0E33:   var_104 = var_34
  loc_004D0E87:   var_114 = var_48
  loc_004D0F23:   Set var_48 = frmSorteioRandomico.lblBolasRecentes(2)
  loc_004D0F28:   var_10C = var_48
  loc_004D0FA2:   Set var_40 = frmSorteioRandomico.lblBolasRecentes(3)
  loc_004D0FA7:   var_FC = var_40
  loc_004D0FE6:   var_100 = var_40
  loc_004D0FFF:   var_34 = var_34
  loc_004D1004:   var_104 = var_34
  loc_004D1058:   var_114 = var_48
  loc_004D10F4:   Set var_48 = frmSorteioRandomico.lblBolasRecentes(3)
  loc_004D10F9:   var_10C = var_48
  loc_004D1173:   Set var_40 = frmSorteioRandomico.lblBolasRecentes(4)
  loc_004D1178:   var_FC = var_40
  loc_004D11B7:   var_100 = var_40
  loc_004D11D0:   var_34 = var_34
  loc_004D11D5:   var_104 = var_34
  loc_004D1224:   var_100.Caption = var_34
  loc_004D1229:   var_114 = var_48
  loc_004D12C5:   Set var_40 = frmSorteioRandomico.lblBolasRecentes(4)
  loc_004D12CA:   var_FC = var_40
  loc_004D1309:   var_100 = var_40
  loc_004D1328:   var_100.Caption = global_160
  loc_004D132D:   var_104 = var_100
  loc_004D137C: End If
  loc_004D13CF: var_8020 = Proc_11_0_49EF10(global_112, CInt(0), 0, var_30, var_28, var_24)
  loc_004D13E8: var_8024 = frmSorteioRandomico.Proc_15_41_4D38A0(var_24)
  loc_004D13F5: DoEvents
  loc_004D141C: var_F8 = frmSorteioRandomico.lblStatus
  loc_004D1446: var_F8.Caption = Proc_5_1_486EA0(var_30, var_2C, 0)
  loc_004D144B: var_FC = var_F8
  loc_004D14BA: var_F8 = frmSorteioRandomico.lblStatus
  loc_004D14CF: var_F8.Refresh
  loc_004D14D7: var_FC = var_F8.Refresh
  loc_004D1561: var_F8 = frmSorteioRandomico.lblQtArmado
  loc_004D15C5: var_B0 = (var_28 > 0)
  loc_004D1601: var_A8 = IIf((var_28 > 0), CStr(var_28) & " para bater o prêmio " & Ucase(Proc_5_1_486EA0(var_30, 0, fs:[00000000h])), global_00418F58)
  loc_004D1628: var_F8.Caption = CStr(var_A8)
  loc_004D162D: var_FC = var_F8
  loc_004D16D9: var_F8 = frmSorteioRandomico.lblQtArmado
  loc_004D16EE: var_F8.Refresh
  loc_004D16F6: var_FC = var_F8.Refresh
  loc_004D174B: If var_2C = 0 Then
  loc_004D1772:   var_F8 = frmSorteioRandomico.tmrSorteio
  loc_004D1789:   var_F8.Enabled = True
  loc_004D178E:   var_FC = var_F8
  loc_004D17D5: Else
  loc_004D17E5:   var_8038 = frmSorteioRandomico.Proc_15_40_4D1D50
  loc_004D17EB: End If
  loc_004D17EB: GoTo loc_004D19F6
  loc_004D17F0: ' Referenced from: 004D079E
  loc_004D17FF: var_38 = "SortearBola"
  loc_004D184C: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004D1855:   If var_19C = 4 Then GoTo loc_004D19D6
  loc_004D1862:   If var_19C = 5 Then GoTo loc_004D19E7
  loc_004D1868:   GoTo loc_004D19F6
  loc_004D1872: Else
  loc_004D1879:   var_8040 = Err
  loc_004D18CB:   var_8044 = Err
  loc_004D18DC:   var_F8 = Err
  loc_004D18F8:   var_F4 = Err.Number
  loc_004D18FD:   var_FC = var_F4
  loc_004D1962:   Err = var_F4
  loc_004D1967:   var_104 = Err
  loc_004D19D4:   GoTo loc_004D19F6
  loc_004D19DF:   var_8048 = Resume(-2)
  loc_004D19E5:   GoTo loc_004D19F6
  loc_004D19F0:   var_804C = Resume(-1)
  loc_004D19F6: End If
  loc_004D19F6: ' Referenced from: 004D19D4
  loc_004D19F6: ' Referenced from: 004D19E5
  loc_004D19F6: Exit Sub
  loc_004D1A01: GoTo loc_004D1A5E
  loc_004D1A5D: Exit Sub
  loc_004D1A5E: ' Referenced from: 004D1A01
End Sub

Private Sub Proc_15_39_4D1A90
  Dim var_B8 As Err
  loc_004D1ADE: On Error GoTo loc_004D1AE9
  loc_004D1AE4: GoTo loc_004D1CE6
  loc_004D1AE9: ' Referenced from: 004D1ADE
  loc_004D1AF8: var_28 = "SortearBolaOLD"
  loc_004D1B45: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004D1B4E:   If var_E0 = 4 Then GoTo loc_004D1CC6
  loc_004D1B5B:   If var_E0 = 5 Then GoTo loc_004D1CD7
  loc_004D1B61:   GoTo loc_004D1CE6
  loc_004D1B6B: Else
  loc_004D1B72:   var_8008 = Err
  loc_004D1BC1:   var_800C = Err
  loc_004D1BD2:   var_B8 = Err
  loc_004D1BEE:   var_B4 = Err.Number
  loc_004D1BF3:   var_BC = var_B4
  loc_004D1C55:   Err = var_B4
  loc_004D1C5A:   var_C4 = Err
  loc_004D1CC4:   GoTo loc_004D1CE6
  loc_004D1CCF:   var_8010 = Resume(-2)
  loc_004D1CD5:   GoTo loc_004D1CE6
  loc_004D1CE0:   var_8014 = Resume(-1)
  loc_004D1CE6: End If
  loc_004D1CE6: ' Referenced from: 004D1CC4
  loc_004D1CE6: ' Referenced from: 004D1CD5
  loc_004D1CE6: Exit Sub
  loc_004D1CF1: GoTo loc_004D1D35
  loc_004D1D34: Exit Sub
  loc_004D1D35: ' Referenced from: 004D1CF1
End Sub

Private Sub Proc_15_40_4D1D50
  Dim var_60 As Variant
  Dim var_14C As Variant
  Dim var_160 As Variant
  Dim var_64 As Variant
  Dim var_154 As Variant
  loc_004D1D9E: On Error GoTo loc_004D35A3
  loc_004D1DC5: var_14C = frmSorteioRandomico.lblAviso
  loc_004D1DDF: var_14C.Caption = "Rodada Finalizada !!!"
  loc_004D1DE4: var_150 = var_14C
  loc_004D1E4A: var_14C = frmSorteioRandomico.lblAviso
  loc_004D1E5F: var_14C.Refresh
  loc_004D1E67: var_150 = var_14C.Refresh
  loc_004D1ECA: Set var_60 = frmSorteioRandomico.tmrSorteio
  loc_004D1ED0: var_14C = var_60
  loc_004D1EE7: var_14C.Enabled = False
  loc_004D1EEC: var_150 = var_14C
  loc_004D1F3F: var_8004 = Proc_11_5_4A3EE0(global_112, 1, 0)
  loc_004D1F50: var_8008 = CreateObject(global_0041A6EC)
  loc_004D1F73: Set var_160 = CreateObject(global_0041A6EC)
  loc_004D1FB7: var_EC = var_194
  loc_004D2005: Connection.CommandTimeout = 9
  loc_004D200A: var_14C = var_160
  loc_004D205E: 3 = Connection.ScaleLeft
  loc_004D2066: var_14C = var_160
  loc_004D20BD: var_160.UnkVCall_0000004Ch
  loc_004D20C2: var_14C = var_160.UnkVCall_0000004Ch
  loc_004D2116: var_160.UnkVCall_0000005Ch
  loc_004D211B: var_14C = var_160.UnkVCall_0000005Ch
  loc_004D2168: var_8010 = "select Jog.Cd_Jogador, Jog.Apelido, Jog.EMail, Jog.FormatoEMail, " & "Gan.Cd_Jogada, Gan.Vl_Premio, EMail_FromName, EMail_FromAddress, EMail_RemoteHost "
  loc_004D218A: var_50 = var_8010 & "From GanhadoresRodada Gan left join Jogador Jog on Jog.Cd_Jogador = Gan.Cd_Jogador left join CadFranquia on CadFranquia.Cd_Franquia = Jog.Cd_Franquia "
  loc_004D21CC: var_5C = var_50 & "Where ID_Rodada = " & CStr(global_112)
  loc_004D21E7: var_14C = Connection.Left
  loc_004D22EC: var_14C = Connection.MousePointer
  loc_004D2377: var_14C = GetPropHsz
  loc_004D23DE: var_14C = Connection.Caption
  loc_004D2423: If var_138 = 0 Then
  loc_004D2443:   Connection.Caption = var_60
  loc_004D2448:   var_14C = var_160
  loc_004D2487:   var_150 = var_60
  loc_004D248D:   var_EC = "Vl_Premio"
  loc_004D24E8:   var_154 = var_150.UnkVCall_00000028h
  loc_004D2560:   var_6C = var_64
  loc_004D261F:   var_7C = "UPDATE Jogador SET Premios = Premios + " & Replace(CStr(Format(var_6C, 80020004h)), global_004193C8, ".", 1, -1, 0) & " WHERE Cd_Jogador = "
  loc_004D263F:   var_150.Caption = var_60
  loc_004D2644:   var_14C = var_160
  loc_004D2689:   var_EC = "Cd_Jogador"
  loc_004D26E4:   var_154 = var_60.UnkVCall_00000028h
  loc_004D2723:   var_158 = var_64
  loc_004D2741:   var_15C = SaveProp
  loc_004D2815:   var_14C = var_1CC
  loc_004D2854:   var_150 = Connection.Execute var_7C & var_6C, 10, -1
  loc_004D28A9:   DoEvents
  loc_004D28CD:   var_14C = Connection.Enabled
  loc_004D290C:   GoTo loc_004D23BC
  loc_004D2911: End If
  loc_004D292F: var_14C = Connection.Width
  loc_004D29FB: If CLng(frmSorteioRandomico.chkEnviarEmail.DispID_002F) Then
  loc_004D2A21:   var_60 = global_180.UnkVCall_0000004Ch
  loc_004D2A26:   var_14C = var_60
  loc_004D2A6E:   var_EC = "ID_Rodada"
  loc_004D2AC9:   var_154 = var_60.UnkVCall_00000030h
  loc_004D2B08:   var_158 = var_64
  loc_004D2B14:   var_FC = global_112
  loc_004D2B67:   var_15C = GetPropHsz
  loc_004D2C10:   var_14C = global_180.UnkVCall_00000044h
  loc_004D2C6E: End If
  loc_004D2C78: Fl_RodadaEmAndamento = 0
  loc_004D2C88: Fl_SorteioEmAndamento = 0
  loc_004D2CAE: If Proc_5_3_487650(global_112, var_44) Then
  loc_004D2CCA:   var_14C = frmSorteioRandomico.cmdPause_UnknownEvent_9
  loc_004D2D0D:   Beep
  loc_004D2D4D:   var_4C = frmSorteioRandomico.lblQtArmado.Caption
  loc_004D2D52:   var_150 = var_4C
  loc_004D2E16:   If (Trim(var_4C) <> global_00418F58) Then
  loc_004D2E3D:     var_154 = frmSorteioRandomico.lblQtArmado
  loc_004D2E76:     var_4C = frmSorteioRandomico.lblQtArmado.Caption
  loc_004D2E7B:     var_150 = var_4C
  loc_004D2F19:     var_154.Caption = CStr(var_4C & Chr(13))
  loc_004D2F1E:     var_158 = var_154
  loc_004D2F93:   End If
  loc_004D2FB4:   var_154 = frmSorteioRandomico.lblQtArmado
  loc_004D2FED:   var_4C = frmSorteioRandomico.lblQtArmado.Caption
  loc_004D2FF2:   var_150 = var_4C
  loc_004D30A0:   var_EC = var_38
  loc_004D30C6:   var_84 = Format(var_38, "hh:mm")
  loc_004D3109:   var_11C = var_38
  loc_004D3198:   var_154.Caption = CStr(var_4C & "Pausa das Rodadas efetuada por: " & var_44 & " às " & var_84 & " de " & Format(var_38, "dd/mm"))
  loc_004D319D:   var_158 = var_154
  loc_004D3268:   var_14C = frmSorteioRandomico.lblQtArmado
  loc_004D327D:   var_14C.Refresh
  loc_004D3285:   var_150 = var_14C.Refresh
  loc_004D32D2: Else
  loc_004D32F3:   var_14C = frmSorteioRandomico.lblQtArmado
  loc_004D330D:   var_14C.Caption = global_00418F58
  loc_004D3312:   var_150 = var_14C
  loc_004D3378:   var_14C = frmSorteioRandomico.lblQtArmado
  loc_004D338D:   var_14C.Refresh
  loc_004D3395:   var_150 = var_14C.Refresh
  loc_004D33DD: End If
  loc_004D33ED: If global_108 = 0 Then
  loc_004D33FF:   var_148 = Proc_11_2_4A1DE0(1, 1, 1)
  loc_004D3422:   GoTo loc_004D342E
  loc_004D343B:   If 0 Then
  loc_004D3444:     var_804C = Proc_11_2_4A1DE0(1, var_38, var_84)
  loc_004D344C:     global_68 = global_68
  loc_004D345F:     var_8050 = frmSorteioRandomico.Proc_15_45_4D64C0(-1)
  loc_004D3465:   End If
  loc_004D348C:   var_8054 = frmSorteioRandomico.Proc_15_19_4BA3C0(0, var_13C)
  loc_004D349B:   If var_13C Then
  loc_004D34C2:     var_14C = frmSorteioRandomico.tmrIniSorteio
  loc_004D34D9:     var_14C.Enabled = True
  loc_004D34DE:     var_150 = var_14C
  loc_004D3523:   End If
  loc_004D3525: Else
  loc_004D358F:   frmSorteioRandomico.cmdCancelar.Enabled = 0
  loc_004D359E: End If
  loc_004D359E: GoTo loc_004D37C1
  loc_004D35A3: ' Referenced from: 004D1D9E
  loc_004D35B2: var_50 = "FinalizarRodada"
  loc_004D35FF: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004D3608:   If var_218 = 4 Then GoTo loc_004D37A1
  loc_004D3615:   If var_218 = 5 Then GoTo loc_004D37B2
  loc_004D361B:   GoTo loc_004D37C1
  loc_004D3625: Else
  loc_004D362C:   var_805C = Err
  loc_004D368A:   var_8060 = Err
  loc_004D369B:   var_14C = Err
  loc_004D36B7:   var_140 = Err.Number
  loc_004D36BC:   var_150 = var_140
  loc_004D3727:   Err = var_140
  loc_004D372C:   var_158 = Err
  loc_004D379F:   GoTo loc_004D37C1
  loc_004D37AA:   var_8064 = Resume(-2)
  loc_004D37B0:   GoTo loc_004D37C1
  loc_004D37BB:   var_8068 = Resume(-1)
  loc_004D37C1: End If
  loc_004D37C1: ' Referenced from: 004D379F
  loc_004D37C1: ' Referenced from: 004D37B0
  loc_004D37C1: Exit Sub
  loc_004D37CD: GoTo loc_004D3842
  loc_004D3841: Exit Sub
  loc_004D3842: ' Referenced from: 004D37CD
End Sub

Private Sub Proc_15_41_4D38A0(arg_C) '4D38A0
  Dim var_F8 As Err
  loc_004D38F0: Dim var_3C(15) As String
  loc_004D38FF: On Error GoTo loc_004D3CC3
  loc_004D396E: If (Trim(arg_C) <> global_00418F58) Then
  loc_004D39D3:   var_24 = Mid(arg_C, 7, Len(arg_C)(-10))
  loc_004D3A23:   var_4C = CInt(Right(arg_C, 10))
  loc_004D3A5C:   GoTo loc_004D3A73
  loc_004D3A62:   var_48 = var_48 + var_108
  loc_004D3A6F:   var_48 = var_48+var_108
  loc_004D3A73:   ' Referenced from: 004D3A5C
  loc_004D3A7E:   If var_48 <= var_10C Then
  loc_004D3AE1:     var_8014 = Proc_11_17_4ADD10(var_8C, Mid(var_24, vbNull, 2))
  loc_004D3AEA:     var_F8 = var_48
  loc_004D3AF7:     If var_F8 < 16 Then
  loc_004D3B05:     Else
  loc_004D3B0B:       var_128 = Err.Raise
  loc_004D3B11:     End If
  loc_004D3B37:     var_30(var_F8*4) = var_8C
  loc_004D3B75:     var_44 = var_44(1)
  loc_004D3B80:     GoTo loc_004D3A5E
  loc_004D3B85:   End If
  loc_004D3B9B:   var_C4 = var_F4
  loc_004D3BAE:   var_D4 = var_4C
  loc_004D3C99:   frmSorteioRandomico.Bilhete.DispID_6003000D(var_74, var_78, Mid(arg_C, 1, 5))
  loc_004D3CBE: End If
  loc_004D3CBE: GoTo loc_004D3ED8
  loc_004D3CC3: ' Referenced from: 004D38FF
  loc_004D3CD2: var_54 = "MostraBilheteMaisAvancado"
  loc_004D3D1F: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004D3D28:   If var_12C = 4 Then GoTo loc_004D3EB8
  loc_004D3D35:   If var_12C = 5 Then GoTo loc_004D3EC9
  loc_004D3D3B:   GoTo loc_004D3ED8
  loc_004D3D45: Else
  loc_004D3D4C:   var_8024 = Err
  loc_004D3DA7:   var_8028 = Err
  loc_004D3DB8:   var_F8 = Err
  loc_004D3DD4:   var_F4 = Err.Number
  loc_004D3DD9:   var_FC = var_F4
  loc_004D3E41:   Err = var_F4
  loc_004D3E46:   var_104 = Err
  loc_004D3EB6:   GoTo loc_004D3ED8
  loc_004D3EC1:   var_802C = Resume(-2)
  loc_004D3EC7:   GoTo loc_004D3ED8
  loc_004D3ED2:   var_8030 = Resume(-1)
  loc_004D3ED8: End If
  loc_004D3ED8: ' Referenced from: 004D3EB6
  loc_004D3ED8: ' Referenced from: 004D3EC7
  loc_004D3ED8: Exit Sub
  loc_004D3EE3: GoTo loc_004D3F2D
  loc_004D3F2C: Exit Sub
  loc_004D3F2D: ' Referenced from: 004D3EE3
End Sub

Private Sub Proc_15_42_4D3F70
  Dim var_B8 As Err
  loc_004D3FBE: On Error GoTo loc_004D3FC9
  loc_004D3FC4: GoTo loc_004D41C6
  loc_004D3FC9: ' Referenced from: 004D3FBE
  loc_004D3FD8: var_28 = "MostraCartelaMaisAvancadaOLD"
  loc_004D4025: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004D402E:   If var_E0 = 4 Then GoTo loc_004D41A6
  loc_004D403B:   If var_E0 = 5 Then GoTo loc_004D41B7
  loc_004D4041:   GoTo loc_004D41C6
  loc_004D404B: Else
  loc_004D4052:   var_8008 = Err
  loc_004D40A1:   var_800C = Err
  loc_004D40B2:   var_B8 = Err
  loc_004D40CE:   var_B4 = Err.Number
  loc_004D40D3:   var_BC = var_B4
  loc_004D4135:   Err = var_B4
  loc_004D413A:   var_C4 = Err
  loc_004D41A4:   GoTo loc_004D41C6
  loc_004D41AF:   var_8010 = Resume(-2)
  loc_004D41B5:   GoTo loc_004D41C6
  loc_004D41C0:   var_8014 = Resume(-1)
  loc_004D41C6: End If
  loc_004D41C6: ' Referenced from: 004D41A4
  loc_004D41C6: ' Referenced from: 004D41B5
  loc_004D41C6: Exit Sub
  loc_004D41D1: GoTo loc_004D4215
  loc_004D4214: Exit Sub
  loc_004D4215: ' Referenced from: 004D41D1
End Sub

Private Sub Proc_15_43_4D4230
  Dim var_CC As Variant
  Dim var_BC As Me
  Dim var_2C As Variant
  Dim var_B8 As Variant
  Dim var_D0 As Variant
  Dim var_30 As Err
  Dim var_C0 As Me
  loc_004D427E: On Error GoTo loc_004D4BC4
  loc_004D4292: If global_124 = 10 Then
  loc_004D42A3:   If global_156 >= 4 Then
  loc_004D42F8:     var_40 = var_EC.DispID_0500
  loc_004D4310:     Set var_CC = var_EC.DispID_0500
  loc_004D433C:     var_B4 = var_CC.UnkVCall_000000DCh
  loc_004D4344:     var_B8 = var_B4
  loc_004D438A:     If var_B4 Then
  loc_004D43AA:       var_B8 = var_CC.Width
  loc_004D43E9:     End If
  loc_004D442F:     var_F8.DispID_0448
  loc_004D4452:     var_F8.Caption = var_2C
  loc_004D4457:     var_B8 = var_CC
  loc_004D449C:     var_78 = "QtJogadoresLinha"
  loc_004D44E0:     var_F8.var_80 = Forms
  loc_004D44E5:     var_C0 = var_2C
  loc_004D4524:     var_C4 = var_30
  loc_004D4542:     var_C8 = SaveProp
  loc_004D4588:     global_004DC0A0 = CInt(var_40)
  loc_004D45B9:     If global_004DC0A0 > 0 Then
  loc_004D45E0:       var_B8 = frmSorteioRandomico.lblQtArmado
  loc_004D4626:       var_B8.Caption = CStr(global_004DC0A0) & " para bater a Linha"
  loc_004D462B:       var_BC = var_B8
  loc_004D4683:     End If
  loc_004D469E:     Set var_2C = frmSorteioRandomico.lblQtArmado
  loc_004D46A4:     var_B8 = var_2C
  loc_004D46B9:     var_B8.Refresh
  loc_004D46C1:     var_BC = var_B8.Refresh
  loc_004D4724:   Else
  loc_004D4724:   End If
  loc_004D4732:   If global_124 = 11 Then
  loc_004D4743:     If global_156 >= 14 Then
  loc_004D4798:       var_40 = var_110.DispID_0501
  loc_004D47B0:       Set var_D0 = var_110.DispID_0501
  loc_004D47DC:       var_B4 = var_D0.UnkVCall_000000DCh
  loc_004D47E4:       var_B8 = var_B4
  loc_004D482A:       If var_B4 Then
  loc_004D484A:         var_B8 = var_D0.Width
  loc_004D4889:       End If
  loc_004D48CF:       var_11C.DispID_044E
  loc_004D48F2:       var_11C.Caption = var_2C
  loc_004D48F7:       var_B8 = var_D0
  loc_004D493C:       var_78 = "QtJogadoresBingo"
  loc_004D4980:       var_80 = var_2C.UnkVCall_00000028h
  loc_004D4985:       var_C0 = var_80
  loc_004D49C4:       var_C4 = var_30
  loc_004D49E2:       var_C8 = SaveProp
  loc_004D4A28:       global_004DC0A2 = CInt(var_40)
  loc_004D4A59:       If global_004DC0A2 > 0 Then
  loc_004D4A80:         var_B8 = frmSorteioRandomico.lblQtArmado
  loc_004D4AC6:         var_B8.Caption = CStr(global_004DC0A2) & " para bater o Bingo"
  loc_004D4ACB:         var_BC = var_B8
  loc_004D4B23:       End If
  loc_004D4B44:       var_B8 = frmSorteioRandomico.lblQtArmado
  loc_004D4B59:       var_B8.Refresh
  loc_004D4B61:       var_BC = var_B8.Refresh
  loc_004D4BBF:     End If
  loc_004D4BBF:   End If
  loc_004D4BBF: End If
  loc_004D4BBF: GoTo loc_004D4DC1
  loc_004D4BC4: ' Referenced from: 004D427E
  loc_004D4BD3: var_28 = "AchaQtJogadoresBaterLinhaBingo"
  loc_004D4C20: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004D4C29:   If var_134 = 4 Then GoTo loc_004D4DA1
  loc_004D4C36:   If var_134 = 5 Then GoTo loc_004D4DB2
  loc_004D4C3C:   GoTo loc_004D4DC1
  loc_004D4C46: Else
  loc_004D4C4D:   var_8030 = Err
  loc_004D4C9C:   var_8034 = Err
  loc_004D4CAD:   var_B8 = Err
  loc_004D4CC9:   var_B4 = Err.Number
  loc_004D4CCE:   var_BC = var_B4
  loc_004D4D30:   Err = var_B4
  loc_004D4D35:   var_C4 = Err
  loc_004D4D9F:   GoTo loc_004D4DC1
  loc_004D4DAA:   var_8038 = Resume(-2)
  loc_004D4DB0:   GoTo loc_004D4DC1
  loc_004D4DBB:   var_803C = Resume(-1)
  loc_004D4DC1: End If
  loc_004D4DC1: ' Referenced from: 004D4D9F
  loc_004D4DC1: ' Referenced from: 004D4DB0
  loc_004D4DC1: Exit Sub
  loc_004D4DCC: GoTo loc_004D4E10
  loc_004D4E0F: Exit Sub
  loc_004D4E10: ' Referenced from: 004D4DCC
End Sub

Private Sub Proc_15_44_4D5EC0(arg_C) '4D5EC0
  Dim var_E4 As Err
  loc_004D5F0E: On Error GoTo loc_004D6244
  loc_004D5F21: var_2C = global_68
  loc_004D5F47: var_8004 = Proc_11_6_4A4860(var_4C, var_2C, global_96)
  loc_004D5F62: global_68 = var_2C
  loc_004D5F68: global_72 = global_72
  loc_004D5F7C: global_100 = global_102
  loc_004D5F9A: var_8008 = Proc_11_8_4A7190(global_102)
  loc_004D5FB2: Set global_104 = Proc_11_8_4A7190(global_102)
  loc_004D5FCE: var_A4 = global_104
  loc_004D602F: frmSorteioRandomico.cboProgramacao.DispID_03F1
  loc_004D605B: var_4C = global_104.UnkVCall_00000038h
  loc_004D6060: var_E4 = var_4C
  loc_004D60DC: frmSorteioRandomico.cboProgramacao.DispID_0009 = var_4C
  loc_004D615D: frmSorteioRandomico.cboProgramacao.DispID_002E = global_96
  loc_004D6176: var_A4 = var_2C
  loc_004D6216: var_24 = CBool(IIf((Trim(var_2C) = global_00418F58), 0, True))
  loc_004D623F: GoTo loc_004D6441
  loc_004D6244: ' Referenced from: 004D5F0E
  loc_004D6253: var_34 = "ProxSorteio"
  loc_004D62A0: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004D62A9:   If var_110 = 4 Then GoTo loc_004D6421
  loc_004D62B6:   If var_110 = 5 Then GoTo loc_004D6432
  loc_004D62BC:   GoTo loc_004D6441
  loc_004D62C6: Else
  loc_004D62CD:   var_8018 = Err
  loc_004D631C:   var_801C = Err
  loc_004D632D:   var_E4 = Err
  loc_004D6349:   var_E0 = Err.Number
  loc_004D634E:   var_E8 = var_E0
  loc_004D63B0:   Err = var_E0
  loc_004D63B5:   var_F0 = Err
  loc_004D641F:   GoTo loc_004D6441
  loc_004D642A:   var_8020 = Resume(-2)
  loc_004D6430:   GoTo loc_004D6441
  loc_004D643B:   var_8024 = Resume(-1)
  loc_004D6441: End If
  loc_004D6441: ' Referenced from: 004D641F
  loc_004D6441: ' Referenced from: 004D6430
  loc_004D6441: Exit Sub
  loc_004D644D: GoTo loc_004D649F
  loc_004D649E: Exit Sub
  loc_004D649F: ' Referenced from: 004D644D
End Sub

Private Sub Proc_15_45_4D64C0
  Dim var_118 As Variant
  loc_004D650E: On Error GoTo loc_004D6B13
  loc_004D6536: var_8008 = frmSorteioRandomico.Proc_15_44_4D5EC0(var_108)
  loc_004D6546: var_DC = Not (var_108)
  loc_004D655D: var_BC = global_68
  loc_004D657C: var_34 = var_110
  loc_004D6610: If CBool(Not (var_108) Or (DateDiff("n", Proc_11_2_4A1DE0(1, 0, 0), global_68, 1, 1) > 20)) Then
  loc_004D662C:   var_118 = frmSorteioRandomico.cmdPause_UnknownEvent_9
  loc_004D6680:   var_BC = global_68
  loc_004D669F:   var_34 = var_110
  loc_004D670F:   If (DateDiff("n", Proc_11_2_4A1DE0(0, fs:[00000000h], ), global_68, 1, 1) > 20) Then
  loc_004D6753:     var_118 = var_144
  loc_004D6786:     ReDim var_A4(0 To 0)
  loc_004D6795:     var_AC = global_68
  loc_004D6829:     var_11C = Connection.Execute "UPDATE Rodada_Config SET Dt_ProxTurno = " & Proc_11_19_4AE990(var_A4, , ), 10, -1
  loc_004D688A:   End If
  loc_004D688F: Else
  loc_004D68B0:   var_118 = frmSorteioRandomico.lblProxSorteio
  loc_004D68F3:   var_AC = global_68
  loc_004D694D:   var_80 = "hh:mm:ss"
  loc_004D6959:   var_EC = global_68
  loc_004D69DC:   var_118.Caption = CStr("Próx " & Format(global_68, "dd/mm") & " - " & Format(global_68, var_80))
  loc_004D69E1:   var_11C = var_118
  loc_004D6A7D:   var_118 = frmSorteioRandomico.lblProxSorteio
  loc_004D6A92:   var_118.Refresh
  loc_004D6A9A:   var_11C = var_118.Refresh
  loc_004D6AF4:   var_108 = CInt(5)
  loc_004D6B09:   var_8030 = Proc_11_4_4A3230(global_68)
  loc_004D6B0E: End If
  loc_004D6B0E: GoTo loc_004D6D10
  loc_004D6B13: ' Referenced from: 004D650E
  loc_004D6B22: var_28 = "VerHorarioSorteio"
  loc_004D6B6F: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004D6B78:   If var_154 = 4 Then GoTo loc_004D6CF0
  loc_004D6B85:   If var_154 = 5 Then GoTo loc_004D6D01
  loc_004D6B8B:   GoTo loc_004D6D10
  loc_004D6B95: Else
  loc_004D6B9C:   var_8038 = Err
  loc_004D6BEB:   var_803C = Err
  loc_004D6BFC:   var_118 = Err
  loc_004D6C18:   var_10C = Err.Number
  loc_004D6C1D:   var_11C = var_10C
  loc_004D6C7F:   Err = var_10C
  loc_004D6C84:   var_124 = Err
  loc_004D6CEE:   GoTo loc_004D6D10
  loc_004D6CF9:   var_8040 = Resume(-2)
  loc_004D6CFF:   GoTo loc_004D6D10
  loc_004D6D0A:   var_8044 = Resume(-1)
  loc_004D6D10: End If
  loc_004D6D10: ' Referenced from: 004D6CEE
  loc_004D6D10: ' Referenced from: 004D6CFF
  loc_004D6D10: Exit Sub
  loc_004D6D1C: GoTo loc_004D6D81
  loc_004D6D80: Exit Sub
  loc_004D6D81: ' Referenced from: 004D6D1C
End Sub

Private Sub Proc_15_46_4D6DA0
  Dim var_34 As Variant
  Dim var_118 As Variant
  Dim var_38 As Err
  Dim var_120 As Me
  loc_004D6DEE: On Error GoTo loc_004D7831
  loc_004D6E00: var_28 = global_004DC284
  loc_004D6E29: var_8004 = Proc_11_6_4A4860(var_4C, var_28, global_96)
  loc_004D6E44: global_68 = var_28
  loc_004D6E4A: global_72 = global_004DC288
  loc_004D6E54: var_8008 = Proc_11_8_4A7190(global_102)
  loc_004D6E6C: Set global_104 = Proc_11_8_4A7190(global_102)
  loc_004D6E88: var_B4 = global_104
  loc_004D6EE9: frmSorteioRandomico.cboProgramacao.DispID_03F1
  loc_004D6F1D: var_118 = global_104.UnkVCall_00000050h
  loc_004D6F62: If var_110 = 0 Then
  loc_004D6F82:   var_4C = global_104.UnkVCall_00000038h
  loc_004D6F87:   var_118 = var_4C
  loc_004D7003:   frmSorteioRandomico.cboProgramacao.DispID_0009 = var_4C
  loc_004D7035:   var_34 = global_104.UnkVCall_00000054h
  loc_004D703A:   var_118 = var_34
  loc_004D707F:   var_B4 = "ID_Programacao"
  loc_004D70DA:   var_120 = var_34.UnkVCall_00000028h
  loc_004D712C:   var_44 = var_38
  loc_004D7176:   frmSorteioRandomico.cboProgramacao.DispID_002E = var_44
  loc_004D71B2:   var_34 = global_104.UnkVCall_00000054h
  loc_004D71B7:   var_118 = var_34
  loc_004D71FC:   var_B4 = "Cd_Rodada"
  loc_004D7257:   var_120 = var_34.UnkVCall_00000028h
  loc_004D7296:   var_124 = var_38
  loc_004D72B4:   var_128 = SaveProp
  loc_004D72FD:   global_102 = CInt(var_44)
  loc_004D7337:   var_34 = global_104.UnkVCall_00000054h
  loc_004D733C:   var_118 = var_34
  loc_004D7381:   var_B4 = "ID_Programacao"
  loc_004D73DC:   var_120 = var_34.UnkVCall_00000028h
  loc_004D741B:   var_124 = var_38
  loc_004D7439:   var_128 = SaveProp
  loc_004D7482:   global_96 = CLng(var_44)
  loc_004D74F3:   global_68 = CDate(frmSorteioRandomico.cboProgramacao.DispID_FFFFFDFB)
  loc_004D7532:   var_118 = frmSorteioRandomico.lblProxSorteio
  loc_004D7575:   var_B4 = global_68
  loc_004D75DE:   var_F4 = global_68
  loc_004D7664:   var_118.Caption = CStr("Próx " & Format(global_68, "dd/mm") & " - " & Format(global_68, "hh:mm:ss"))
  loc_004D7669:   var_11C = var_118
  loc_004D76EC: Else
  loc_004D7753:   frmSorteioRandomico.cboProgramacao.DispID_002E = 0
  loc_004D776C:   global_102 = 0
  loc_004D777C:   global_96 = 0
  loc_004D77A4:   global_68 = 0
  loc_004D77C8:   var_118 = frmSorteioRandomico.lblProxSorteio
  loc_004D77E2:   var_118.Caption = "Próx "
  loc_004D77E7:   var_11C = var_118
  loc_004D782C: End If
  loc_004D782C: GoTo loc_004D7A2E
  loc_004D7831: ' Referenced from: 004D6DEE
  loc_004D7840: var_30 = "ProximaProgramacao"
  loc_004D788D: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004D7896:   If var_178 = 4 Then GoTo loc_004D7A0E
  loc_004D78A3:   If var_178 = 5 Then GoTo loc_004D7A1F
  loc_004D78A9:   GoTo loc_004D7A2E
  loc_004D78B3: Else
  loc_004D78BA:   var_801C = Err
  loc_004D7909:   var_8020 = Err
  loc_004D791A:   var_118 = Err
  loc_004D7936:   var_114 = Err.Number
  loc_004D793B:   var_11C = var_114
  loc_004D799D:   Err = var_114
  loc_004D79A2:   var_124 = Err
  loc_004D7A0C:   GoTo loc_004D7A2E
  loc_004D7A17:   var_8024 = Resume(-2)
  loc_004D7A1D:   GoTo loc_004D7A2E
  loc_004D7A28:   var_8028 = Resume(-1)
  loc_004D7A2E: End If
  loc_004D7A2E: ' Referenced from: 004D7A0C
  loc_004D7A2E: ' Referenced from: 004D7A1D
  loc_004D7A2E: Exit Sub
  loc_004D7A3A: GoTo loc_004D7A97
  loc_004D7A96: Exit Sub
  loc_004D7A97: ' Referenced from: 004D7A3A
End Sub

Private Sub Proc_15_47_4D7AB0
  Dim var_B8 As Err
  loc_004D7AFE: On Error GoTo loc_004D7B09
  loc_004D7B04: GoTo loc_004D7D06
  loc_004D7B09: ' Referenced from: 004D7AFE
  loc_004D7B18: var_28 = "CodigoAntigo"
  loc_004D7B65: If Proc_16_0_4D89D0("frmSorteioRandomico") <> 3 Then
  loc_004D7B6E:   If var_E0 = 4 Then GoTo loc_004D7CE6
  loc_004D7B7B:   If var_E0 = 5 Then GoTo loc_004D7CF7
  loc_004D7B81:   GoTo loc_004D7D06
  loc_004D7B8B: Else
  loc_004D7B92:   var_8008 = Err
  loc_004D7BE1:   var_800C = Err
  loc_004D7BF2:   var_B8 = Err
  loc_004D7C0E:   var_B4 = Err.Number
  loc_004D7C13:   var_BC = var_B4
  loc_004D7C75:   Err = var_B4
  loc_004D7C7A:   var_C4 = Err
  loc_004D7CE4:   GoTo loc_004D7D06
  loc_004D7CEF:   var_8010 = Resume(-2)
  loc_004D7CF5:   GoTo loc_004D7D06
  loc_004D7D00:   var_8014 = Resume(-1)
  loc_004D7D06: End If
  loc_004D7D06: ' Referenced from: 004D7CE4
  loc_004D7D06: ' Referenced from: 004D7CF5
  loc_004D7D06: Exit Sub
  loc_004D7D11: GoTo loc_004D7D55
  loc_004D7D54: Exit Sub
  loc_004D7D55: ' Referenced from: 004D7D11
End Sub

Private Sub Proc_15_48_4D7D70
  Dim var_384 As Recordset()
  Dim var_388 As Command()
  Dim var_38C As Command()
  Dim var_390 As Command()
  loc_004D7EF3: ReDim var_34(0 To 51)
  loc_004D7F23: var_34 = "Fl_AguardandoInicio"
  loc_004D7F35: var_4C = Fl_AguardandoInicio
  loc_004D7F7D: var_34 = "Fl_RodadaEmAndamento"
  loc_004D7F85: var_6C = Fl_RodadaEmAndamento
  loc_004D7FCE: var_34 = "Fl_SorteioEmAndamento"
  loc_004D7FDB: var_8C = Fl_SorteioEmAndamento
  loc_004D802B: var_34 = "Fl_PrimeiraRodada"
  loc_004D8035: var_AC = global_58
  loc_004D8084: var_34 = "Dt_IniRodada"
  loc_004D808C: var_CC = global_60
  loc_004D80E1: var_34 = "Dt_IniProxSorteio"
  loc_004D80EE: var_EC = global_68
  loc_004D813E: var_34 = "Dt_IniSorteioAtual"
  loc_004D8148: var_10C = global_76
  loc_004D819B: var_34 = "Dt_UltSorteio"
  loc_004D81A3: var_12C = global_84
  loc_004D81F8: var_34 = "ID_ProgramacaoAtual"
  loc_004D8205: var_14C = global_92
  loc_004D8255: var_34 = "ID_ProxProgramacao"
  loc_004D825F: var_16C = global_96
  loc_004D82B2: var_34 = "Cd_RodadaProgramacao"
  loc_004D82BA: var_18C = global_100
  loc_004D830F: var_34 = "Cd_RodadaProxProgramacao"
  loc_004D831C: var_1AC = global_102
  loc_004D836C: var_34 = "rsProgramacao"
  loc_004D8374: var_384 = global_104
  loc_004D838F: var_1CC = global_104
  loc_004D83DF: var_34 = "Fl_Pausa"
  loc_004D83E9: var_1EC = global_108
  loc_004D843C: var_34 = "ID_Rodada"
  loc_004D8444: var_20C = global_112
  loc_004D8499: var_34 = "Cd_Rodada"
  loc_004D84A6: var_22C = global_116
  loc_004D84F6: var_34 = "TipoRodada"
  loc_004D8505: var_24C = global_120
  loc_004D8553: var_34 = "StatusRodada"
  loc_004D855B: var_26C = global_124
  loc_004D85B0: var_34 = "matBolasSorteadas"
  loc_004D85BE: var_28C = var_378
  loc_004D85CC: var_378 = global_132
  loc_004D861C: var_34 = "QtBolaSorteada"
  loc_004D8627: var_2AC = global_156
  loc_004D867C: var_34 = "NBolaAtual"
  loc_004D868C: var_2CC = global_160
  loc_004D86DC: var_34 = "qryAtu_DtHrSorteio"
  loc_004D86E7: var_388 = global_164
  loc_004D8702: var_2EC = global_164
  loc_004D8752: var_34 = "sp_Creditos"
  loc_004D875D: var_38C = global_168
  loc_004D8778: var_30C = global_168
  loc_004D87D5: var_32C = global_172
  loc_004D8833: var_34C = global_176
  loc_004D889B: var_390 = global_180
  loc_004D88AD: var_36C = global_180
  loc_004D8908: Set var_384 = Recordset()
  loc_004D891D: Set var_388 = Command()
  loc_004D8932: Set var_38C = Command()
  loc_004D8947: Set var_390 = Command()
  loc_004D895C: global_004DC038 = Array("qryRodada_EmailGanhador")
  loc_004D8982: GoTo loc_004D89B5
  loc_004D89B4: Exit Sub
  loc_004D89B5: ' Referenced from: 004D8982
End Sub
