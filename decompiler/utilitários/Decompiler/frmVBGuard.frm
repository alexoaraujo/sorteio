VERSION 5.00
Begin VB.Form frmVBGuard 'Offset: 000056CA
  Caption = "OCORREU UM ERRO INESPERADO!!!"
  ScaleMode = 1
  AutoRedraw = False
  FontTransparent = True
  Icon = "frmVBGuard.frx":0000
  LinkTopic = "Form1"
  ControlBox = 0   'False
  ClientLeft = 45
  ClientTop = 270
  ClientWidth = 6615
  ClientHeight = 4980
  StartUpPosition = 2 'CenterScreen
  Begin VB.CommandButton cmdImprimir 'Offset: 00005B66
    Caption = "Im&primir este   ERRO"
    Left = 4020
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 8
  End
  Begin VB.CommandButton cmdAcao 'Offset: 00005BA1
    Caption = "&Tentar Novamente"
    Index = 2
    Left = 2700
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 4
  End
  Begin VB.CommandButton cmdAcao 'Offset: 00005BD9
    Caption = "&Ignorar e Continuar"
    Index = 1
    Left = 1380
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 3
  End
  Begin VB.CommandButton cmdAcao 'Offset: 00005C14
    Caption = "&Sair do Sistema"
    Index = 0
    Left = 60
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 2
  End
  Begin VB.CommandButton cmdEmail 'Offset: 00005C4B
    Caption = "&Enviar e-mail"
    Left = 5340
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 5
    Picture = "frmVBGuard.frx":0442
    Style = 1
  End
  Begin VB.Frame Frame2 'Offset: 000060C1
    Caption = "Como este erro ocorreu ?"
    Left = 45
    Top = 3420
    Width = 6450
    Height = 876
    TabIndex = 7
    Begin VB.TextBox TxtCondErro 'Offset: 000060FA
      Left = 96
      Top = 240
      Width = 6285
      Height = 564
      TabIndex = 1
      MultiLine = -1  'True
    End
  End
  Begin VB.Frame Frame1 'Offset: 0000611F
    Caption = " Detalhes do Erro "
    Left = 45
    Top = 660
    Width = 6480
    Height = 2724
    TabIndex = 0
    Begin VB.TextBox TxtErro 'Offset: 00006152
      Left = 120
      Top = 240
      Width = 6240
      Height = 2412
      Text = "Text1"
      TabIndex = 6
      MultiLine = -1  'True
      TabStop = 0   'False
      Locked = -1  'True
      BeginProperty Font
        Name = "Courier"
        Size = 9,75
        Charset = 0
        Weight = 400
        Underline = 0 'False
        Italic = 0 'False
        Strikethrough = 0 'False
      EndProperty
    End
  End
  Begin VB.Image ImgMeta 'Offset: 00006193
    Picture = "frmVBGuard.frx":0884
    Left = 4200
    Top = 60
    Width = 2280
    Height = 735
    Stretch = -1  'True
  End
  Begin VB.Label lblInfo 'Offset: 00006DFC
    Caption = "Clique no botão de imprimir ou anote os dados abaixo para envio à META. Caso não saiba como proceder, ligue para 0xx13 - 289-5906"
    Left = 60
    Top = 0
    Width = 4095
    Height = 675
    TabIndex = 9
    BackStyle = 0 'Transparent
    BeginProperty Font
      Name = "Tahoma"
      Size = 8,25
      Charset = 0
      Weight = 700
      Underline = 0 'False
      Italic = 0 'False
      Strikethrough = 0 'False
    EndProperty
  End
End

Attribute VB_Name = "frmVBGuard"

Private Type UDT_1_00404C34
  bStruc(36) As Byte ' String fields: 5
End Type

Private Type UDT_2_00404930
  bStruc(24) As Byte ' String fields: 3
End Type

Private Type UDT_3_0040487C
  bStruc(24) As Byte ' String fields: 3
End Type


Private Sub cmdAcao_Click(Index As Integer) '40D200
  Dim global_0040E3CC As Global
  loc_0040D250: If (Index - ebx) Then
  loc_0040D253:   If (Index - ebx) - 1 Then
  loc_0040D256:     If (Index - ebx) - 1 - 1 Then GoTo loc_0040D292
  loc_0040D258:     global_0040E024 = 4
  loc_0040D269:   Else
  loc_0040D27A:   Else
  loc_0040D289:   End If
  loc_0040D289: End If
  loc_0040D299: var_8004 = frmVBGuard.Proc_2_6_40CE80("O programa foi terminado")
  loc_0040D2C4: var_34 = global_0040E3CC
  loc_0040D2D2: var_800C = Global.Unload Me
  loc_0040D2FB: GoTo loc_0040D307
  loc_0040D306: Exit Sub
  loc_0040D307: ' Referenced from: 0040D2FB
End Sub

Private Sub cmdEmail_Click() '40C730
  Dim var_A4 As Variant
  Dim var_A8 As Variant
  loc_0040C801: Dim var_3C(1)
  loc_0040C80D: Dim var_7C(1)
  loc_0040C811: On Error GoTo loc_0040CBF2
  loc_0040C8BB: var_60 = UCase$(Global.App.EXEName) & " RELATÓRIO DE ERROS"
  loc_0040C8FE: Set var_A4 = frmVBGuard.TxtErro
  loc_0040C904: var_128 = var_A4
  loc_0040C949: Set var_A8 = frmVBGuard.TxtCondErro
  loc_0040C94F: var_130 = var_A8
  loc_0040C9FC: var_5C = var_A4.Text & vbCrLf & vbCrLf & "Condições onde o erro ocorreu :" & vbCrLf & vbCrLf & var_A8.Text
  loc_0040CA94: var_70(4) = "SMTP:" & global_56
  loc_0040CAAF: var_70(8) = global_52
  loc_0040CAE9: var_158 = UnicodeToAnsi(UDT_1_00404C34, var_64)
  loc_0040CAF9: var_124 = MAPISendMail(0, 0, var_158, var_11C, var_120, 1, 0)
  loc_0040CB15: var_64 = AnsiToUnicode(UDT_1_00404C34, var_158)
  loc_0040CB35: If var_124 = 0 Then
  loc_0040CBB4:   MsgBox("Relatório de Erros enviado para " & global_52 & " !!!!", 64, 10, 10, 10)
  loc_0040CBED:   GoTo loc_0040CD72
  loc_0040CBF2:   ' Referenced from: 0040C811
  loc_0040CC26:   var_803C = Err
  loc_0040CC36:   Set var_A4 = Err
  loc_0040CC5C:   var_8040 = Err
  loc_0040CC66:   Set var_A8 = Err
  loc_0040CD0B:   MsgBox("Error " & CStr(Err.Number) & ": " & Err.Description, 0, 10, 10, 10)
  loc_0040CD72: End If
  loc_0040CD72: ' Referenced from: 0040CBED
  loc_0040CD72: Exit Sub
  loc_0040CD7D: GoTo loc_0040CDFD
  loc_0040CDFC: Exit Sub
  loc_0040CDFD: ' Referenced from: 0040CD7D
End Sub

Private Sub Form_Load() '40D5C0
  loc_0040D68C: frmVBGuard.cmdEmail.Enabled = (GetPrivateProfileInt("MAIL", "MAPI", CLng("-1"), "WIN.INI") = 1)
  loc_0040D6BC: var_801C = (global_56 = global_004046B8)
  loc_0040D6C4: If var_801C = 0 Then
  loc_0040D6E7:   frmVBGuard.cmdEmail.Enabled = False
  loc_0040D72A:   frmVBGuard.cmdEmail.ToolTipText = "Não existe endereço de e-mail para envio!"
  loc_0040D74D: End If
  loc_0040D759: GoTo loc_0040D77C
  loc_0040D77B: Exit Sub
  loc_0040D77C: ' Referenced from: 0040D759
End Sub

Private Sub cmdImprimir_Click() '40D530
  loc_0040D573: Me.PrintForm
End Sub

Public Sub SetProgrammerData(data) '40D330
  loc_0040D394: var_28 = data(data)
  loc_0040D3B4: global_52 = data(data)
  loc_0040D3EF: var_28 = data(1)
  loc_0040D40F: global_56 = data(1)
  loc_0040D42C: GoTo loc_0040D441
  loc_0040D440: Exit Sub
  loc_0040D441: ' Referenced from: 0040D42C
End Sub

Public Property Let ErrDetails(arg_C) '40D470
  loc_0040D4C9: frmVBGuard.TxtErro.Text = arg_C
  loc_0040D4F5: GoTo loc_0040D501
  loc_0040D500: Exit Sub
  loc_0040D501: ' Referenced from: 0040D4F5
End Sub

Private Sub Proc_2_6_40CE80(arg_C) '40CE80
  loc_0040CEFF: var_14 = String(78, "-")
  loc_0040CF32: var_1C = FreeFile(10)
  loc_0040CFD8: Open Global.App.Path & "\Erros.txt" For Append As #var_1C Len = -1
  loc_0040D031: Print var_1C, frmVBGuard.TxtErro.Text
  loc_0040D058: Print var_1C, global_004046B8
  loc_0040D0E2: If (Trim$(frmVBGuard.TxtCondErro.Text) = global_004046B8) Then
  loc_0040D136:   Print var_1C, frmVBGuard.TxtCondErro.Text
  loc_0040D15C:   Print var_1C, global_004046B8
  loc_0040D163: Else
  loc_0040D16C: End If
  loc_0040D17C: Print var_1C, arg_C
  loc_0040D18F: Print var_1C, var_14
  loc_0040D199: Close #var_1C
  loc_0040D1A4: GoTo loc_0040D1D6
  loc_0040D1D5: Exit Sub
  loc_0040D1D6: ' Referenced from: 0040D1A4
End Sub
