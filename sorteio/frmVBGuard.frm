VERSION 5.00
Begin VB.Form frmVBGuard 'Offset: 00023FEE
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
  Begin VB.CommandButton cmdImprimir 'Offset: 0002448A
    Caption = "Im&primir este   ERRO"
    Left = 4020
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 8
  End
  Begin VB.CommandButton cmdAcao 'Offset: 000244C5
    Caption = "&Tentar Novamente"
    Index = 2
    Left = 2700
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 4
  End
  Begin VB.CommandButton cmdAcao 'Offset: 000244FD
    Caption = "&Ignorar e Continuar"
    Index = 1
    Left = 1380
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 3
  End
  Begin VB.CommandButton cmdAcao 'Offset: 00024538
    Caption = "&Sair do Sistema"
    Index = 0
    Left = 60
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 2
  End
  Begin VB.CommandButton cmdEmail 'Offset: 0002456F
    Caption = "&Enviar e-mail"
    Left = 5340
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 5
    Picture = "frmVBGuard.frx":0442
    Style = 1
  End
  Begin VB.Frame Frame2 'Offset: 000249E5
    Caption = "Como este erro ocorreu ?"
    Left = 45
    Top = 3420
    Width = 6450
    Height = 876
    TabIndex = 7
    Begin VB.TextBox TxtCondErro 'Offset: 00024A1E
      Left = 96
      Top = 240
      Width = 6285
      Height = 564
      TabIndex = 1
      MultiLine = -1  'True
    End
  End
  Begin VB.Frame Frame1 'Offset: 00024A43
    Caption = " Detalhes do Erro "
    Left = 45
    Top = 660
    Width = 6480
    Height = 2724
    TabIndex = 0
    Begin VB.TextBox TxtErro 'Offset: 00024A76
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
  Begin VB.Image ImgMeta 'Offset: 00024AB7
    Picture = "frmVBGuard.frx":0884
    Left = 4200
    Top = 60
    Width = 2280
    Height = 735
    Stretch = -1  'True
  End
  Begin VB.Label lblInfo 'Offset: 00025720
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

Private Type UDT_1_00422C20
  bStruc(36) As Byte ' String fields: 5
End Type

Private Type UDT_2_00422C40
  bStruc(24) As Byte ' String fields: 3
End Type

Private Type UDT_3_00422C58
  bStruc(24) As Byte ' String fields: 3
End Type


Private Sub cmdEmail_Click() '4D9B60
  Dim var_A4 As Variant
  Dim var_A8 As Variant
  loc_004D9C31: Dim var_3C(1)
  loc_004D9C3D: Dim var_7C(1)
  loc_004D9C41: On Error GoTo loc_004DA022
  loc_004D9CEB: var_60 = UCase$(Global.App.EXEName) & " RELATÓRIO DE ERROS"
  loc_004D9D2E: Set var_A4 = frmVBGuard.TxtErro
  loc_004D9D34: var_128 = var_A4
  loc_004D9D79: Set var_A8 = frmVBGuard.TxtCondErro
  loc_004D9D7F: var_130 = var_A8
  loc_004D9E2C: var_5C = var_A4.Text & vbCrLf & vbCrLf & "Condições onde o erro ocorreu :" & vbCrLf & vbCrLf & var_A8.Text
  loc_004D9EC4: var_70(4) = "SMTP:" & global_56
  loc_004D9EDF: var_70(8) = global_52
  loc_004D9F19: var_158 = UnicodeToAnsi(UDT_1_00422C20, var_64)
  loc_004D9F29: var_124 = MAPISendMail(0, 0, var_158, var_11C, var_120, 1, 0)
  loc_004D9F45: var_64 = AnsiToUnicode(UDT_1_00422C20, var_158)
  loc_004D9F65: If var_124 = 0 Then
  loc_004D9FE4:   MsgBox("Relatório de Erros enviado para " & global_52 & " !!!!", 64, 10, 10, 10)
  loc_004DA01D:   GoTo loc_004DA1A2
  loc_004DA022:   ' Referenced from: 004D9C41
  loc_004DA056:   var_803C = Err
  loc_004DA066:   Set var_A4 = Err
  loc_004DA08C:   var_8040 = Err
  loc_004DA096:   Set var_A8 = Err
  loc_004DA13B:   MsgBox("Error " & CStr(Err.Number) & ": " & Err.Description, 0, 10, 10, 10)
  loc_004DA1A2: End If
  loc_004DA1A2: ' Referenced from: 004DA01D
  loc_004DA1A2: Exit Sub
  loc_004DA1AD: GoTo loc_004DA22D
  loc_004DA22C: Exit Sub
  loc_004DA22D: ' Referenced from: 004DA1AD
End Sub

Private Sub cmdImprimir_Click() '4DA960
  loc_004DA9A3: Me.PrintForm
End Sub

Private Sub Form_Load() '4DA9F0
  loc_004DAABC: frmVBGuard.cmdEmail.Enabled = (GetPrivateProfileInt("MAIL", "MAPI", CLng("-1"), "WIN.INI") = 1)
  loc_004DAAEC: var_801C = (global_56 = global_00418F58)
  loc_004DAAF4: If var_801C = 0 Then
  loc_004DAB17:   frmVBGuard.cmdEmail.Enabled = False
  loc_004DAB5A:   frmVBGuard.cmdEmail.ToolTipText = "Não existe endereço de e-mail para envio!"
  loc_004DAB7D: End If
  loc_004DAB89: GoTo loc_004DABAC
  loc_004DABAB: Exit Sub
  loc_004DABAC: ' Referenced from: 004DAB89
End Sub

Private Sub cmdAcao_Click(Index As Integer) '4DA630
  Dim global_004DCB20 As Global
  loc_004DA680: If (Index - ebx) Then
  loc_004DA683:   If (Index - ebx) - 1 Then
  loc_004DA686:     If (Index - ebx) - 1 - 1 Then GoTo loc_004DA6C2
  loc_004DA688:     global_004DC024 = 4
  loc_004DA699:   Else
  loc_004DA6AA:   Else
  loc_004DA6B9:   End If
  loc_004DA6B9: End If
  loc_004DA6C9: var_8004 = frmVBGuard.Proc_17_6_4DA2B0("O programa foi terminado")
  loc_004DA6F4: var_34 = global_004DCB20
  loc_004DA702: var_800C = Global.Unload Me
  loc_004DA72B: GoTo loc_004DA737
  loc_004DA736: Exit Sub
  loc_004DA737: ' Referenced from: 004DA72B
End Sub

Public Sub SetProgrammerData(data) '4DA760
  loc_004DA7C4: var_28 = data(data)
  loc_004DA7E4: global_52 = data(data)
  loc_004DA81F: var_28 = data(1)
  loc_004DA83F: global_56 = data(1)
  loc_004DA85C: GoTo loc_004DA871
  loc_004DA870: Exit Sub
  loc_004DA871: ' Referenced from: 004DA85C
End Sub

Public Property Let ErrDetails(arg_C) '4DA8A0
  loc_004DA8F9: frmVBGuard.TxtErro.Text = arg_C
  loc_004DA925: GoTo loc_004DA931
  loc_004DA930: Exit Sub
  loc_004DA931: ' Referenced from: 004DA925
End Sub

Private Sub Proc_17_6_4DA2B0(arg_C) '4DA2B0
  loc_004DA32F: var_14 = String(78, "-")
  loc_004DA362: var_1C = FreeFile(10)
  loc_004DA408: Open Global.App.Path & "\Erros.txt" For Append As #var_1C Len = -1
  loc_004DA461: Print var_1C, frmVBGuard.TxtErro.Text
  loc_004DA488: Print var_1C, global_00418F58
  loc_004DA512: If (Trim$(frmVBGuard.TxtCondErro.Text) = global_00418F58) Then
  loc_004DA566:   Print var_1C, frmVBGuard.TxtCondErro.Text
  loc_004DA58C:   Print var_1C, global_00418F58
  loc_004DA593: Else
  loc_004DA59C: End If
  loc_004DA5AC: Print var_1C, arg_C
  loc_004DA5BF: Print var_1C, var_14
  loc_004DA5C9: Close #var_1C
  loc_004DA5D4: GoTo loc_004DA606
  loc_004DA605: Exit Sub
  loc_004DA606: ' Referenced from: 004DA5D4
End Sub
