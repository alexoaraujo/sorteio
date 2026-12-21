VERSION 5.00
Begin VB.Form frmSenhaMes 'Offset: 00023742
  Caption = "Senha do Mês"
  ScaleMode = 1
  AutoRedraw = False
  FontTransparent = True
  BorderStyle = 3 'Fixed Dialog
  'Icon = n/a
  LinkTopic = "Form1"
  MaxButton = 0   'False
  MinButton = 0   'False
  ClientLeft = 45
  ClientTop = 330
  ClientWidth = 3255
  ClientHeight = 1050
  ShowInTaskbar = 0   'False
  StartUpPosition = 2 'CenterScreen
  Begin VB.CommandButton cmdOK 'Offset: 00023796
    Caption = "&OK"
    Left = 2400
    Top = 600
    Width = 735
    Height = 375
    TabIndex = 1
    Default = -1  'True
  End
  Begin VB.TextBox txtSenha 'Offset: 000237BB
    Left = 120
    Top = 120
    Width = 3015
    Height = 375
    TabIndex = 0
  End
End

Attribute VB_Name = "frmSenhaMes"

Public Tentativa As Integer


Private Sub Form_Load() '490700
  Dim var_BC As Err
  loc_00490765: On Error GoTo loc_00490832
  loc_0049077A: If Tentativa > 1 Then
  loc_004907D8:   Me.Caption = "Senha do Mês (" & CStr(Tentativa) & "ª tentativa)"
  loc_004907DD:   var_BC = Me
  loc_0049082D: End If
  loc_0049082D: GoTo loc_00490A2F
  loc_00490832: ' Referenced from: 00490765
  loc_00490841: var_28 = "Form_Load"
  loc_0049088E: If Proc_16_0_4D89D0("frmSenhaMes") <> 3 Then
  loc_00490897:   If var_E8 = 4 Then GoTo loc_00490A0F
  loc_004908A4:   If var_E8 = 5 Then GoTo loc_00490A20
  loc_004908AA:   GoTo loc_00490A2F
  loc_004908B4: Else
  loc_004908BB:   var_8014 = Err
  loc_0049090A:   var_8018 = Err
  loc_0049091B:   var_BC = Err
  loc_00490937:   var_B8 = Err.Number
  loc_0049093C:   var_C0 = var_B8
  loc_0049099E:   Err = var_B8
  loc_004909A3:   var_C8 = Err
  loc_00490A0D:   GoTo loc_00490A2F
  loc_00490A18:   var_801C = Resume(-2)
  loc_00490A1E:   GoTo loc_00490A2F
  loc_00490A29:   var_8020 = Resume(-1)
  loc_00490A2F: End If
  loc_00490A2F: ' Referenced from: 00490A0D
  loc_00490A2F: ' Referenced from: 00490A1E
  loc_00490A2F: Exit Sub
  loc_00490A3A: GoTo loc_00490A82
  loc_00490A81: Exit Sub
  loc_00490A82: ' Referenced from: 00490A3A
End Sub

Private Sub cmdOK_Click() '4902C0
  Dim var_B8 As Variant
  loc_00490325: On Error GoTo loc_00490487
  loc_00490365: var_24 = frmSenhaMes.txtSenha.Text
  loc_0049036D: var_BC = var_24
  loc_004903C7: global_004DC180 = var_24
  loc_00490414: var_B8 = var_E8
  loc_0049043D: var_BC = Global.Unload Me
  loc_00490482: GoTo loc_00490684
  loc_00490487: ' Referenced from: 00490325
  loc_00490496: var_28 = "cmdOK_Click"
  loc_004904E3: If Proc_16_0_4D89D0("frmSenhaMes") <> 3 Then
  loc_004904EC:   If var_F0 = 4 Then GoTo loc_00490664
  loc_004904F9:   If var_F0 = 5 Then GoTo loc_00490675
  loc_004904FF:   GoTo loc_00490684
  loc_00490509: Else
  loc_00490510:   var_8010 = Err
  loc_0049055F:   var_8014 = Err
  loc_00490570:   var_B8 = Err
  loc_0049058C:   var_B4 = Err.Number
  loc_00490591:   var_BC = var_B4
  loc_004905F3:   Err = var_B4
  loc_004905F8:   var_C4 = Err
  loc_00490662:   GoTo loc_00490684
  loc_0049066D:   var_8018 = Resume(-2)
  loc_00490673:   GoTo loc_00490684
  loc_0049067E:   var_801C = Resume(-1)
  loc_00490684: End If
  loc_00490684: ' Referenced from: 00490662
  loc_00490684: ' Referenced from: 00490673
  loc_00490684: Exit Sub
  loc_0049068F: GoTo loc_004906D3
  loc_004906D2: Exit Sub
  loc_004906D3: ' Referenced from: 0049068F
End Sub

Private Sub Proc_9_2_490AB0
  loc_00490AF8: ReDim var_24(0 To 1)
  loc_00490B38: var_3C = Tentativa
  loc_00490B75: global_004DC038 = Array("Tentativa")
  loc_00490B80: GoTo loc_00490B98
  loc_00490B97: Exit Sub
  loc_00490B98: ' Referenced from: 00490B80
End Sub
