VERSION 5.00
Object = "{00000000-0000-0000-0000-000000000000}##0"; "ssa3d30.ocx"
Begin VB.Form frmSelecConfig 'Offset: 000358A6
  Caption = "Programação Diária"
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
  ClientHeight = 3330
  StartUpPosition = 2 'CenterScreen
  Begin Threed.SSPanel pnlFundo 'Offset: 000358FF
    Left = 0
    Top = 0
    Width = 7575
    Height = 4935
    Tag = "F=0"
    TabIndex = 0
    OleObjectBlob = "frmSelecConfig.frx":0000
    Begin TrueOleDBGrid60.TDBGrid grd 'Offset: 00035990
      Left = 0
      Top = 480
      Width = 6615
      Height = 2295
      Tag = "TDBGrid"
      TabIndex = 1
      OleObjectBlob = "frmSelecConfig.frx":0067
    End
    Begin Threed.SSCommand cmdCancelar 'Offset: 0003AF56
      Left = 4800
      Top = 2880
      Width = 855
      Height = 375
      TabIndex = 2
      OleObjectBlob = "frmSelecConfig.frx":55F7
    End
    Begin Threed.SSCommand cmdConfirmar 'Offset: 0003AFE4
      Left = 5760
      Top = 2880
      Width = 855
      Height = 375
      TabIndex = 4
      OleObjectBlob = "frmSelecConfig.frx":565F
    End
    Begin VB.Label Label3 'Offset: 0003B074
      Caption = "Escolha a Configuração da Próxima Rodada"
      ForeColor = &H800000&
      Left = 600
      Top = 120
      Width = 5175
      Height = 255
      TabIndex = 3
      Alignment = 2 'Center
      BackStyle = 0 'Transparent
      BeginProperty Font
        Name = "MS Sans Serif"
        Size = 9,75
        Charset = 0
        Weight = 700
        Underline = 0 'False
        Italic = 0 'False
        Strikethrough = 0 'False
      EndProperty
    End
  End
End

Attribute VB_Name = "frmSelecConfig"

Public Fl_Cancelou As Boolean
Public Dt As Date
Public Cd_Rodada As Integer
Public ID_Programacao As Long


Private Sub cmdConfirmar_UnknownEvent_9 '4880B0
  Dim var_2C As Variant
  Dim var_30 As Variant
  Dim var_BC As Err
  loc_00488115: On Error GoTo loc_0048846A
  loc_00488125: Fl_Cancelou = 0
  loc_00488132: var_7C = "Data"
  loc_00488193: Set var_2C = frmSelecConfig.grd
  loc_0048819E: var_44 = var_2C.DispID_0008
  loc_004881B3: Set var_30 = var_2C.DispID_0008
  loc_004881BE: var_54 = var_30.DispID_0041C6D8
  loc_004881F1: Dt = var_30.DispID_0041C6D8.DispID_0000
  loc_00488229: var_7C = "Cd_Rodada"
  loc_0048828A: Set var_2C = frmSelecConfig.grd
  loc_00488295: var_44 = var_2C.DispID_0008
  loc_004882AA: Set var_30 = var_2C.DispID_0008
  loc_004882B5: var_54 = var_30.DispID_0041C6D8
  loc_004882E8: Cd_Rodada = CInt(var_30.DispID_0041C6D8.DispID_0000)
  loc_00488321: var_7C = "ID_Programacao"
  loc_00488382: Set var_2C = frmSelecConfig.grd
  loc_0048838D: var_44 = var_2C.DispID_0008
  loc_004883A2: Set var_30 = var_2C.DispID_0008
  loc_004883AD: var_54 = var_30.DispID_0041C6D8
  loc_004883CD: var_64 = var_30.DispID_0041C6D8.DispID_0000
  loc_004883E0: ID_Programacao = CLng(var_64)
  loc_00488421: var_64.Hide
  loc_00488429: var_BC = var_64.Hide
  loc_00488465: GoTo loc_00488667
  loc_0048846A: ' Referenced from: 00488115
  loc_00488479: var_28 = "cmdConfirmar_Click"
  loc_004884C6: If Proc_16_0_4D89D0("frmSelecConfig") <> 3 Then
  loc_004884CF:   If var_E8 = 4 Then GoTo loc_00488647
  loc_004884DC:   If var_E8 = 5 Then GoTo loc_00488658
  loc_004884E2:   GoTo loc_00488667
  loc_004884EC: Else
  loc_004884F3:   var_8010 = Err
  loc_00488542:   var_8014 = Err
  loc_00488553:   var_BC = Err
  loc_0048856F:   var_B8 = Err.Number
  loc_00488574:   var_C0 = var_B8
  loc_004885D6:   Err = var_B8
  loc_004885DB:   var_C8 = Err
  loc_00488645:   GoTo loc_00488667
  loc_00488650:   var_8018 = Resume(-2)
  loc_00488656:   GoTo loc_00488667
  loc_00488661:   var_801C = Resume(-1)
  loc_00488667: End If
  loc_00488667: ' Referenced from: 00488645
  loc_00488667: ' Referenced from: 00488656
  loc_00488667: Exit Sub
  loc_00488673: GoTo loc_004886BB
  loc_004886BA: Exit Sub
  loc_004886BB: ' Referenced from: 00488673
End Sub

Private Sub cmdCancelar_UnknownEvent_9 '487CB0
  Dim var_B8 As Err
  loc_00487D15: On Error GoTo loc_00487E40
  loc_00487D22: Beep
  loc_00487D68: var_50 = "Config. da Rodada"
  loc_00487D82: var_40 = "Sair sem escolher a Configuração ?"
  loc_00487D9A: MsgBox(var_40, 36, var_50, var_60, var_70)
  loc_00487DD5: If (MsgBox(var_40, 36, var_50, var_60, var_70) = 6) Then
  loc_00487DE1:   Fl_Cancelou = &HFFFFFF
  loc_00487DF7:   Me.Hide
  loc_00487DFF:   var_B8 = Me.Hide
  loc_00487E3B: End If
  loc_00487E3B: GoTo loc_0048803D
  loc_00487E40: ' Referenced from: 00487D15
  loc_00487E4F: var_28 = "cmdCancelar_Click"
  loc_00487E9C: If Proc_16_0_4D89D0("frmSelecConfig") <> 3 Then
  loc_00487EA5:   If var_E4 = 4 Then GoTo loc_0048801D
  loc_00487EB2:   If var_E4 = 5 Then GoTo loc_0048802E
  loc_00487EB8:   GoTo loc_0048803D
  loc_00487EC2: Else
  loc_00487EC9:   var_8008 = Err
  loc_00487F18:   var_800C = Err
  loc_00487F29:   var_B8 = Err
  loc_00487F45:   var_B4 = Err.Number
  loc_00487F4A:   var_BC = var_B4
  loc_00487FAC:   Err = var_B4
  loc_00487FB1:   var_C4 = Err
  loc_0048801B:   GoTo loc_0048803D
  loc_00488026:   var_8010 = Resume(-2)
  loc_0048802C:   GoTo loc_0048803D
  loc_00488037:   var_8014 = Resume(-1)
  loc_0048803D: End If
  loc_0048803D: ' Referenced from: 0048801B
  loc_0048803D: ' Referenced from: 0048802C
  loc_0048803D: Exit Sub
  loc_00488048: GoTo loc_0048808C
  loc_0048808B: Exit Sub
  loc_0048808C: ' Referenced from: 00488048
End Sub

Private Sub Form_Load() '4886E0
  Dim var_C0 As Err
  loc_00488745: On Error GoTo loc_00488950
  loc_00488770: var_8004 = Proc_3_0_481A90(Form(), 1, Me)
  loc_00488797: var_24 = "23:59:59"
  loc_004887C1: var_8008 = frmSelecConfig.Proc_6_3_488BC0(Now)
  loc_004887FB: var_C0 = global_72.UnkVCall_00000068h
  loc_0048883E: If var_B4 = 0 Then
  loc_0048884B:   Beep
  loc_004888C3:   MsgBox("Não há programação definida.", 48, "Config. da Rodada", 10, 10)
  loc_0048893C:   frmSelecConfig.cmdConfirmar.Enabled = 0
  loc_0048894B: End If
  loc_0048894B: GoTo loc_00488B4D
  loc_00488950: ' Referenced from: 00488745
  loc_0048895F: var_28 = "Form_Load"
  loc_004889AC: If Proc_16_0_4D89D0("frmSelecConfig") <> 3 Then
  loc_004889B5:   If var_EC = 4 Then GoTo loc_00488B2D
  loc_004889C2:   If var_EC = 5 Then GoTo loc_00488B3E
  loc_004889C8:   GoTo loc_00488B4D
  loc_004889D2: Else
  loc_004889D9:   var_8010 = Err
  loc_00488A28:   var_8014 = Err
  loc_00488A39:   var_C0 = Err
  loc_00488A55:   var_B4 = Err.Number
  loc_00488A5A:   var_C4 = var_B4
  loc_00488ABC:   Err = var_B4
  loc_00488AC1:   var_CC = Err
  loc_00488B2B:   GoTo loc_00488B4D
  loc_00488B36:   var_8018 = Resume(-2)
  loc_00488B3C:   GoTo loc_00488B4D
  loc_00488B47:   var_801C = Resume(-1)
  loc_00488B4D: End If
  loc_00488B4D: ' Referenced from: 00488B2B
  loc_00488B4D: ' Referenced from: 00488B3C
  loc_00488B4D: Exit Sub
  loc_00488B59: GoTo loc_00488B9D
  loc_00488B9C: Exit Sub
  loc_00488B9D: ' Referenced from: 00488B59
End Sub

Private Sub Proc_6_3_488BC0(arg_C) '488BC0
  Dim var_D4 As Recordset
  Dim var_C4 As Err
  loc_00488C0E: On Error GoTo loc_0048921E
  loc_00488C20: var_8004 = CreateObject(global_0041A6EC)
  loc_00488C39: Set global_72 = CreateObject(global_0041A6EC)
  loc_00488C5D: Set var_D4 = CreateObject(global_0041A6EC)
  loc_00488CA1: var_84 = var_F0
  loc_00488CF1: var_C4 = Recordset.ActiveConnection
  loc_00488D45: Recordset.CursorLocation = var_88
  loc_00488D4D: var_C4 = var_D4
  loc_00488DA4: Recordset.CursorType = global_72
  loc_00488DA9: var_C4 = var_D4
  loc_00488DFD: Recordset.LockType = 0
  loc_00488E02: var_C4 = var_D4
  loc_00488E53: var_90 = arg_C(4)
  loc_00488E86: If (arg_C = 0) Then
  loc_00488EA8:   var_C4 = Recordset.Source
  loc_00488EE9: Else
  loc_00488F03:   ReDim var_7C(0 To 0)
  loc_00488F0F:   var_84 = arg_C
  loc_00488F7E:   var_8020 = "Select * From Programacao " & "Where Data >= " & Proc_11_19_4AE990(var_7C, "Select Top 0 * From Programacao", fs:[00000000h])
  loc_00488FA0:   var_30 = var_8020 & " Order By Data"
  loc_00488FBB:   var_C4 = Recordset.Source
  loc_00489012: End If
  loc_004890B9: var_C4 = Recordset.Open 10, var_88, 80020004h
  loc_00489144: var_C4 = Recordset.ActiveConnection
  loc_004891AC: var_84 = global_72
  loc_00489207: frmSelecConfig.grd.DispID_0009
  loc_00489219: GoTo loc_0048941B
  loc_0048921E: ' Referenced from: 00488C0E
  loc_0048922D: var_28 = "Abre_rsGrid"
  loc_0048927A: If Proc_16_0_4D89D0("frmSelecConfig") <> 3 Then
  loc_00489283:   If var_114 = 4 Then GoTo loc_004893FB
  loc_00489290:   If var_114 = 5 Then GoTo loc_0048940C
  loc_00489296:   GoTo loc_0048941B
  loc_004892A0: Else
  loc_004892A7:   var_8038 = Err
  loc_004892F6:   var_803C = Err
  loc_00489307:   var_C4 = Err
  loc_00489323:   var_C0 = Err.Number
  loc_00489328:   var_C8 = var_C0
  loc_0048938A:   Err = var_C0
  loc_0048938F:   var_D0 = Err
  loc_004893F9:   GoTo loc_0048941B
  loc_00489404:   var_8040 = Resume(-2)
  loc_0048940A:   GoTo loc_0048941B
  loc_00489415:   var_8044 = Resume(-1)
  loc_0048941B: End If
  loc_0048941B: ' Referenced from: 004893F9
  loc_0048941B: ' Referenced from: 0048940A
  loc_0048941B: Exit Sub
  loc_00489427: GoTo loc_0048947F
  loc_0048947E: Exit Sub
  loc_0048947F: ' Referenced from: 00489427
End Sub

Private Sub Proc_6_4_4894B0
  Dim var_D0 As Recordset()
  loc_00489525: ReDim var_28(0 To 9)
  loc_00489555: var_28 = "rsGrid"
  loc_00489560: var_D0 = global_72
  loc_00489577: var_40 = global_72
  loc_004895C6: var_28 = "Fl_Cancelou"
  loc_004895CE: var_60 = Fl_Cancelou
  loc_00489611: var_28 = "Dt"
  loc_0048961E: var_80 = Dt
  loc_0048966B: var_28 = "Cd_Rodada"
  loc_00489675: var_A0 = Cd_Rodada
  loc_004896CC: var_C0 = ID_Programacao
  loc_0048971F: Set var_D0 = Recordset()
  loc_00489738: global_004DC038 = Array("ID_Programacao")
  loc_0048974C: GoTo loc_0048976D
  loc_0048976C: Exit Sub
  loc_0048976D: ' Referenced from: 0048974C
End Sub
