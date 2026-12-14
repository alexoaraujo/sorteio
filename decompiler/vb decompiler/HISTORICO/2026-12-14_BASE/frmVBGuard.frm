VERSION 5.00
Begin VB.Form frmVBGuard 'Offset: 00023FEE
  Caption = "OCORREU UM ERRO INESPERADO!!!"
  ScaleMode = 1
  AutoRedraw = False
  FontTransparent = True
  Icon = "frmVBGuard.frx":0
  LinkTopic = "Form1"
  ControlBox = 0   'False
  ClientLeft = 45
  ClientTop = 270
  ClientWidth = 6615
  ClientHeight = 4980
  StartUpPosition = 2 'CenterScreen
  Begin CommandButton cmdImprimir 'Offset: 0002448A
    Caption = "Im&primir este   ERRO"
    Left = 4020
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 8
  End
  Begin CommandButton cmdAcao 'Offset: 000244C5
    Caption = "&Tentar Novamente"
    Index = 2
    Left = 2700
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 4
  End
  Begin CommandButton cmdAcao 'Offset: 000244FD
    Caption = "&Ignorar e Continuar"
    Index = 1
    Left = 1380
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 3
  End
  Begin CommandButton cmdAcao 'Offset: 00024538
    Caption = "&Sair do Sistema"
    Index = 0
    Left = 60
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 2
  End
  Begin CommandButton cmdEmail 'Offset: 0002456F
    Caption = "&Enviar e-mail"
    Left = 5340
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 5
    Picture = "frmVBGuard.frx":442
    Style = 1
  End
  Begin Frame Frame2 'Offset: 000249E5
    Caption = "Como este erro ocorreu ?"
    Left = 45
    Top = 3420
    Width = 6450
    Height = 876
    TabIndex = 7
    Begin TextBox TxtCondErro 'Offset: 00024A1E
      Left = 96
      Top = 240
      Width = 6285
      Height = 564
      TabIndex = 1
      MultiLine = -1  'True
    End
  End
  Begin Frame Frame1 'Offset: 00024A43
    Caption = " Detalhes do Erro "
    Left = 45
    Top = 660
    Width = 6480
    Height = 2724
    TabIndex = 0
    Begin TextBox TxtErro 'Offset: 00024A76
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
  Begin Image ImgMeta 'Offset: 00024AB7
    Picture = "frmVBGuard.frx":884
    Left = 4200
    Top = 60
    Width = 2280
    Height = 735
    Stretch = -1  'True
  End
  Begin Label lblInfo 'Offset: 00025720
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


Private Sub cmdEmail_Click() '4D9B60
  Dim var_A4 As Variant
  Dim var_A8 As Variant
  loc_004D9B85: var_10 = &H40C608
  loc_004D9BB2: rep stosd
  loc_004D9C1F: rep stosd
  loc_004D9C31: Dim var_3C(1)
  loc_004D9C3D: Dim var_7C(1)
  loc_004D9C41: On Error Resume Next
  loc_004D9C99: var_84 = Me.hWnd
  loc_004D9CEB: var_60 = UCase$(var_84) & "RELATÓRIO DE ERROS"
  loc_004D9D34: var_128 = var_84
  loc_004D9D44: var_84 = TxtErro.Text
  loc_004D9D7F: var_130 = var_84
  loc_004D9D8F: var_98 = TxtCondErro.Text
  loc_004D9DDB: var_8C = var_84 & "vbCrLf" & "vbCrLf"
  loc_004D9E2C: var_5C = var_8C & "Condições onde o erro ocorreu :" & "vbCrLf" & "vbCrLf" & var_98
  loc_004D9E8B: var_44 = 0
  loc_004D9E97: var_48 = 1
  loc_004D9E9A: var_4C = 2
  loc_004D9EC1: var_70 = var_70 + 0000000Ch
  loc_004D9EC4: var_70 = %StkVar2 & Me.GetPalette
  loc_004D9EDF: ecx = Me.SaveProp
  loc_004D9EE8: var_120 = var_3C
  loc_004D9EF1: var_11C = var_7C
  loc_004D9F19: call __vbaRecUniToAnsi(00422C20h, var_158, var_64, var_11C, var_120, 00000001h, 00000000h)
  loc_004D9F24: GetComputerName(0, 0)
  loc_004D9F29: var_124 = GetComputerName(0, 0)
  loc_004D9F2F: GetLastError
  loc_004D9F45: call __vbaRecAnsiToUni(00422C20h, var_64, var_158, __vbaRecUniToAnsi(00422C20h, var_158, var_64, var_11C, var_120, 00000001h, 00000000h))
  loc_004D9F57: call __vbaRecDestructAnsi(00422C20h, var_158)
  loc_004D9F65: If GetComputerName(0, 0) <> 0 Then GoTo loc_004DA1A2
  loc_004D9F70: var_E0 = 80020004h
  loc_004D9F7B: var_E8 = 10
  loc_004D9F81: var_D0 = 80020004h
  loc_004D9F87: var_D8 = 10
  loc_004D9F8D: var_C0 = 80020004h
  loc_004D9F93: var_C8 = 10
  loc_004D9FAC: var_84 = %StkVar2 & Me.SaveProp
  loc_004D9FB6: var_B0 = var_84 & "!!!!"
  loc_004D9FBC: var_B8 = 8
  loc_004D9FE4: MsgBox var_84 & "!!!!", 64
  loc_004DA01D: GoTo loc_004DA1A2
  loc_004DA027: var_E0 = 80020004h
  loc_004DA038: var_D0 = 80020004h
  loc_004DA03E: var_D8 = 10
  loc_004DA044: var_C0 = 80020004h
  loc_004DA04A: var_C8 = 10
  loc_004DA056: call Err
  loc_004DA066: Set var_A4 = Err
  loc_004DA074: Me.%x3 = PropBag.ReadProperty(var_11C, %x2)
  loc_004DA096: Set var_A8 = Err(var_11C, var_A4, 004188D4h, 0000001Ch)
  loc_004DA0A4: call Me.GetPropHsz(var_8C)
  loc_004DA0C8: call __vbaStrI4(var_11C, "Error", Me.GetPropHsz(var_8C), var_A8, 004188D4h, 0000002Ch)
  loc_004DA101: var_90 = %StkVar2 & __vbaStrI4(var_11C, "Error", Me.GetPropHsz(var_8C), var_A8, 004188D4h, 0000002Ch) & 4338908
  loc_004DA10D: var_B0 = var_90 & var_8C
  loc_004DA113: var_B8 = 8
  loc_004DA13B: MsgBox var_90 & var_8C, 0
  loc_004DA1A2: call Exit Sub(10)
  loc_004DA1AD: GoTo loc_004DA12D
End Sub

Private Sub cmdImprimir_Click() '4DA960
  loc_004DA982: var_8 = &H40C670
  loc_004DA9A3: call Me.PrintForm(edi, Me, ebx)
End Sub

Private Sub Form_Load() '4DA9F0
  Dim var_28 As CommandButton
  loc_004DAA12: var_8 = &H40C678
  loc_004DAA4D: Var_Ret_1 = "WIN.INI"
  loc_004DAA55: Var_Ret_2 = CLng("-1")
  loc_004DAA65: Var_Ret_3 = "MAPI"
  loc_004DAA71: Var_Ret_4 = "MAIL"
  loc_004DAA74: GetPrivateProfileInt(Var_Ret_4, Var_Ret_3, Var_Ret_2, Var_Ret_1)
  loc_004DAA7B: GetLastError
  loc_004DAAA6: Set var_28 = var_20
  loc_004DAAB1: setz dl
  loc_004DAAF4: If (Me.GetPalette <> 4296536) <> 0 Then GoTo loc_004DAB7D
  loc_004DAB17: cmdEmail.Enabled = False
  loc_004DAB5A: cmdEmail.ToolTipText = "Não existe endereço de e-mail para envio!"
  loc_004DAB89: GoTo loc_004DABAC
  loc_004DABAB: Exit Sub
  loc_004DABAC: Exit Sub
End Sub

Private Sub cmdAcao_Click() '4DA630
  loc_004DA652: var_8 = &H40C640
  loc_004DA67E: word ptr [edx] = word ptr [edx] - ebx
  loc_004DA680: If word ptr [edx] = 0 Then GoTo loc_004DA6AA
  loc_004DA682: eax = word ptr [edx] - 1
  loc_004DA683: If word ptr [edx] - 1 = 0 Then GoTo loc_004DA699
  loc_004DA685: eax = word ptr [edx] - 1 - 1
  loc_004DA686: If word ptr [edx] - 1 - 1 <> 0 Then GoTo loc_004DA6C2
  loc_004DA688: var_4DC024 = 4
  loc_004DA697: GoTo loc_004DA6B9
  loc_004DA699: var_4DC024 = 5
  loc_004DA6A8: GoTo loc_004DA6B9
  loc_004DA6AA: var_4DC024 = 3
  loc_004DA6B9: 
  loc_004DA6C2: 
  loc_004DA6C9: frmVBGuard.Proc_17_6_4DA2B0(Me, "O programa foi terminado", ebx)
  loc_004DA6F4: var_34 = &H4DCB20
  loc_004DA6F7: Set var_1C = Me
  loc_004DA702: Global.Unload var_1C
  loc_004DA72B: GoTo loc_004DA737
  loc_004DA736: Exit Sub
  loc_004DA737: 
End Sub

Public Sub SetProgrammerData(data) '4DA760
  loc_004DA782: var_8 = &H40C650
  loc_004DA7C4: call __vbaVarIndexLoad(var_28, data, 00000001h, var_34, Me, var_2C)
  loc_004DA7CE: var_28 = 00000002h
  loc_004DA7E4: ecx = var_28
  loc_004DA81F: call __vbaVarIndexLoad(var_28, data, 00000001h)
  loc_004DA83F: ecx = 00000002h
  loc_004DA85C: GoTo loc_004DA871
  loc_004DA870: Exit Sub
  loc_004DA871: Exit Sub
End Sub

Public Property Let ErrDetails(s, Unknown) '4DA8A0
  Dim var_18 As TextBox
  loc_004DA8C2: var_8 = &H40C660
  loc_004DA8E8: Set var_18 = Me
  loc_004DA8F9: TxtErro.Text = s
  loc_004DA925: GoTo loc_004DA931
  loc_004DA930: Exit Sub
  loc_004DA931: Exit Sub
End Sub

Public Sub Proc_17_6_4DA2B0
  Dim var_28 As Variant
  loc_004DA2D2: var_4 = &H40C630
  loc_004DA2F6: var_50 = &H41FAD8
  loc_004DA2FD: var_58 = 8
  loc_004DA314: var_48 = String(78, &H41FAD8)
  loc_004DA31E: var_48 = var_48
  loc_004DA347: var_30 = 80020004h
  loc_004DA34E: var_38 = 10
  loc_004DA362: var_1C = FreeFile(var_38, var_48, var_48, edi, esi, %ecx = %edx, esi, %ecx = %edx)
  loc_004DA3B4: var_20 = Me.Caption
  loc_004DA3E0: var_18 = var_20 & "\Erros.txt"
  loc_004DA401: Var_Ret_1 = FreeFile(var_38, var_48, var_48, edi, esi, %ecx = %edx, esi, %ecx = %edx)
  loc_004DA408: Open var_18 For Random As #Var_Ret_1
  loc_004DA41F: Set var_28 = Open var_18 For Random As #Var_Ret_1
  loc_004DA42E: var_20 = TxtErro.Text
  loc_004DA453: Var_Ret_2 = FreeFile(var_38, var_48, var_48, edi, esi, %ecx = %edx, esi, %ecx = %edx)
  loc_004DA461: Print #Var_Ret_2, var_20
  loc_004DA480: Var_Ret_3 = FreeFile(var_38, var_48, var_48, edi, esi, %ecx = %edx, esi, %ecx = %edx)
  loc_004DA488: Print #Var_Ret_3, 4296536
  loc_004DA49B: Set var_28 = Print #Var_Ret_3, 4296536
  loc_004DA4AA: var_20 = TxtCondErro.Text
  loc_004DA4D7: var_24 = Trim$(var_20)
  loc_004DA512: If (var_24 = 4296536) = 0 Then GoTo loc_004DA493
  loc_004DA522: Set var_28 = var_24
  loc_004DA531: var_20 = TxtCondErro.Text
  loc_004DA558: Var_Ret_4 = FreeFile(var_38, var_48, var_48, edi, esi, %ecx = %edx, esi, %ecx = %edx)
  loc_004DA566: Print #Var_Ret_4, var_20
  loc_004DA584: Var_Ret_5 = FreeFile(var_38, var_48, var_48, edi, esi, %ecx = %edx, esi, %ecx = %edx)
  loc_004DA58C: Print #Var_Ret_5, 4296536
  loc_004DA5A4: Var_Ret_6 = FreeFile(var_38, var_48, var_48, edi, esi, %ecx = %edx, esi, %ecx = %edx)
  loc_004DA5AC: Print #Var_Ret_6, ecx
  loc_004DA5B7: Var_Ret_7 = FreeFile(var_38, var_48, var_48, edi, esi, %ecx = %edx, esi, %ecx = %edx)
  loc_004DA5BF: Print #Var_Ret_7, var_48
  loc_004DA5C6: Var_Ret_8 = FreeFile(var_38, var_48, var_48, edi, esi, %ecx = %edx, esi, %ecx = %edx)
  loc_004DA5C9: Close #Var_Ret_8
  loc_004DA5D4: GoTo loc_004DA606
  loc_004DA605: Exit Sub
  loc_004DA606: 
End Sub

