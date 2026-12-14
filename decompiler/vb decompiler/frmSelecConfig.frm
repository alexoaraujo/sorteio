VERSION 5.00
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
  Begin SSPanel pnlFundo 'Offset: 000358FF
    Left = 0
    Top = 0
    Width = 7575
    Height = 4935
    Tag = "F=0"
    TabIndex = 0
    Begin TDBGrid grd 'Offset: 00035990
      Left = 0
      Top = 480
      Width = 6615
      Height = 2295
      Tag = "TDBGrid"
      TabIndex = 1
    End
    Begin SSCommand cmdCancelar 'Offset: 0003AF56
      Left = 4800
      Top = 2880
      Width = 855
      Height = 375
      TabIndex = 2
    End
    Begin SSCommand cmdConfirmar 'Offset: 0003AFE4
      Left = 5760
      Top = 2880
      Width = 855
      Height = 375
      TabIndex = 4
    End
    Begin Label Label3 'Offset: 0003B074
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


Private Sub cmdConfirmar_UnknownEvent_9 '4880B0
  Dim var_30 As Me
  Dim var_34 As Me
  loc_004880D9: var_14 = &H402E90
  loc_004880F2: var_C = 0
  loc_00488105: var_4 = 1
  loc_0048810C: var_4 = 2
  loc_00488115: On Error Resume Next
  loc_0048811B: var_4 = 4
  loc_0048812B: var_4 = 6
  loc_00488132: var_7C = "Data"
  loc_00488139: var_84 = 8
  loc_0048819E: Me.DispID_A
  loc_004881B3: Set var_30 = Me
  loc_004881BE: QueryInterface
  loc_004881DE: QueryInterface
  loc_004881E8: call __vbaDateVar(var_54, 00000008h, 00000000h, 0041C6D8h, 00000000h, 00000001h, 0041C588h)
  loc_00488222: var_4 = 8
  loc_00488229: var_7C = "Cd_Rodada"
  loc_00488230: var_84 = 8
  loc_00488295: Me.DispID_A
  loc_004882B5: QueryInterface
  loc_004882CA: Set var_34 = Me
  loc_004882D5: QueryInterface
  loc_004882DF: var_64 = CInt(8)
  loc_00488321: var_7C = "ID_Programacao"
  loc_00488328: var_84 = 8
  loc_00488382: Set var_2C = var_2C
  loc_0048838D: Me.DispID_A
  loc_004883AD: QueryInterface
  loc_004883CD: QueryInterface
  loc_004883D7: Var_Ret_1 = CLng(var_44)
  loc_00488411: var_4 = 12
  loc_00488421: Unknown_VTable_Call[ecx+000002B4h]
  loc_00488436: If var_BC >= 0 Then GoTo loc_0048845B
  loc_00488459: GoTo loc_00488465
  loc_0048845B: var_E4 = 0
  loc_00488465: GoTo loc_00488667
  loc_0048846A: var_4 = 15
  loc_00488479: var_28 = "cmdConfirmar_Click"
  loc_00488487: var_24 = "frmSelecConfig"
  loc_00488495: Proc_004D89D0(var_24, var_28, ecx)
  loc_0048849A: var_CC = Proc_004D89D0(var_24, var_28, ecx)
  loc_004884B9: var_E8 = Proc_004D89D0(var_24, var_28, ecx)
  loc_004884C6: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_004884EC
  loc_004884CF: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_00488647
  loc_004884DC: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_00488658
  loc_004884F3: call Err(0041C6ECh, 000002B4h, Me, var_64)
  loc_004884FE: Set var_30 = Err(0041C6ECh, 000002B4h, Me, var_64)
  loc_00488504: var_C4 = var_30
  loc_0048850A: var_6C = 80020004h
  loc_00488511: var_74 = 10
  loc_00488518: var_5C = 80020004h
  loc_0048851F: var_64 = 10
  loc_00488526: var_4C = 80020004h
  loc_0048852D: var_54 = 10
  loc_00488534: var_3C = 80020004h
  loc_0048853B: var_44 = 10
  loc_00488542: call Err
  loc_00488553: var_BC = Err
  loc_0048856F: Unknown_VTable_Call[edx+1Ch]
  loc_00488581: If var_C0 >= 0 Then GoTo loc_004885A6
  loc_004885A4: GoTo loc_004885B0
  loc_004885A6: var_EC = 0
  loc_004885B0: 
  loc_004885D6: Unknown_VTable_Call[eax+44h]
  loc_004885E8: If var_C8 >= 0 Then GoTo loc_0048860D
  loc_00488605: var_F0 = var_C8
  loc_0048860B: GoTo loc_00488617
  loc_0048860D: var_F0 = 0
  loc_00488617: 
  loc_00488645: GoTo loc_00488667
  loc_00488647: var_4 = &H13
  loc_00488650: Resume
  loc_00488656: GoTo loc_00488667
  loc_00488658: var_4 = &H15
  loc_00488661: Resume
  loc_00488667: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, var_30, var_30, 004188D4h)
  loc_00488673: GoTo loc_004886BB
  loc_004886BA: Exit Sub
  loc_004886BB: Exit Sub
End Sub

Private Sub cmdCancelar_UnknownEvent_9 '487CB0
  Dim var_B8 As Me
  Dim var_30 As Me
  loc_00487CD9: var_14 = &H402DC0
  loc_00487CF2: var_C = 0
  loc_00487D05: var_4 = 1
  loc_00487D0C: var_4 = 2
  loc_00487D15: On Error Resume Next
  loc_00487D1B: var_4 = 4
  loc_00487D22: call Beep(00000001h, edi, esi, ebx)
  loc_00487D28: var_4 = 6
  loc_00487D2F: var_68 = 80020004h
  loc_00487D36: var_70 = 10
  loc_00487D3D: var_58 = 80020004h
  loc_00487D44: var_60 = 10
  loc_00487D4B: var_88 = "Config. da Rodada"
  loc_00487D55: var_90 = 8
  loc_00487D6E: var_78 = "Sair sem escolher a Configuração ?"
  loc_00487D75: var_80 = 8
  loc_00487D9A: MsgBox 8, 36, 8, 10, 10
  loc_00487DA5: setz cl
  loc_00487DD5: If word ptr var_B8 = 0 Then GoTo loc_00487E3B
  loc_00487DD7: var_4 = 8
  loc_00487DE7: var_4 = 10
  loc_00487DF7: call Me.Hide(10)
  loc_00487DFF: var_B8 = Me.Hide(10)
  loc_00487E0C: If var_B8 >= 0 Then GoTo loc_00487E31
  loc_00487E29: var_E0 = var_B8
  loc_00487E2F: GoTo loc_00487E3B
  loc_00487E31: var_E0 = 0
  loc_00487E3B: GoTo loc_0048803D
  loc_00487E40: var_4 = 15
  loc_00487E4F: var_28 = "cmdCancelar_Click"
  loc_00487E5D: var_24 = "frmSelecConfig"
  loc_00487E6B: Proc_004D89D0(var_24, var_24, var_28)
  loc_00487E70: var_C8 = Proc_004D89D0(var_24, var_24, var_28)
  loc_00487E8F: var_E4 = Proc_004D89D0(var_24, var_24, var_28)
  loc_00487E9C: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_00487EC2
  loc_00487EA5: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_0048801D
  loc_00487EB2: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_0048802E
  loc_00487EC9: call Err(0041C6ECh, 000002B4h)
  loc_00487ED4: Set var_30 = Err(0041C6ECh, 000002B4h)
  loc_00487EDA: var_C0 = var_30
  loc_00487EE0: var_68 = 80020004h
  loc_00487EE7: var_70 = 10
  loc_00487EEE: var_58 = 80020004h
  loc_00487EF5: var_60 = 10
  loc_00487EFC: var_48 = 80020004h
  loc_00487F03: var_50 = 10
  loc_00487F0A: var_38 = 80020004h
  loc_00487F11: var_40 = 10
  loc_00487F18: call Err
  loc_00487F29: var_B8 = Err
  loc_00487F45: Me.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_00487F4A: var_BC = var_B8
  loc_00487F57: If var_B8 >= 0 Then GoTo loc_00487F7C
  loc_00487F74: var_E8 = var_B8
  loc_00487F7A: GoTo loc_00487F86
  loc_00487F7C: var_E8 = 0
  loc_00487F86: 
  loc_00487FAC: Me = var_B4
  loc_00487FB1: var_C4 = var_30
  loc_00487FBE: If var_30 >= 0 Then GoTo loc_00487FE3
  loc_00487FDB: var_EC = var_30
  loc_00487FE1: GoTo loc_00487FED
  loc_00487FE3: var_EC = 0
  loc_00487FED: 
  loc_0048801B: GoTo loc_0048803D
  loc_0048801D: var_4 = &H13
  loc_00488026: Resume
  loc_0048802C: GoTo loc_0048803D
  loc_0048802E: var_4 = &H15
  loc_00488037: Resume
  loc_0048803D: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_00488048: GoTo loc_0048808C
  loc_0048808B: Exit Sub
  loc_0048808C: Exit Sub
End Sub

Private Sub Form_Load() '4886E0
  Dim var_B4 As Me
  Dim var_24 As Me
  Dim var_2C As SSCommand
  loc_00488709: var_14 = &H402F60
  loc_00488722: var_C = 0
  loc_00488735: var_4 = 1
  loc_0048873C: var_4 = 2
  loc_00488745: On Error Resume Next
  loc_0048874B: var_4 = 4
  loc_0048875B: call __vbaCastObj(Me, 00418928h, 00000001h, edi, esi, ebx)
  loc_00488766: Set var_2C = __vbaCastObj(Me, 00418928h, 00000001h, edi, esi, ebx)
  loc_00488770: Proc_00481A90(var_2C, Me, var_2C)
  loc_0048877E: var_4 = 6
  loc_00488797: var_24 = "23:59:59"
  loc_004887A1: call __vbaDateVar(Now, var_2C)
  loc_004887A7: fstp real8 ptr var_BC
  loc_004887C1: frmSelecConfig.Proc_6_3_488BC0(Me, var_BC)
  loc_004887D9: var_4 = 8
  loc_004887F6: %x1 = Me.ForeColor
  loc_004887FB: var_C0 = %x1 = Me.Name
  loc_00488808: If %x1 <> Me.Name < 0 Then GoTo loc_0048882D
  loc_0048882B: GoTo loc_00488837
  loc_0048882D: var_E8 = 0
  loc_0048883E: If var_B4 <> 0 Then GoTo loc_0048894B
  loc_00488844: var_4 = 10
  loc_0048884B: call Beep(%x1 = Me.Name, 00000068h)
  loc_00488851: var_4 = 12
  loc_00488858: var_68 = 80020004h
  loc_0048885F: var_70 = 10
  loc_00488866: var_58 = 80020004h
  loc_0048886D: var_60 = 10
  loc_00488874: var_88 = "Config. da Rodada"
  loc_0048887E: var_90 = 8
  loc_00488897: var_78 = "Não há programação definida."
  loc_0048889E: var_80 = 8
  loc_004888C3: MsgBox 8, 48, 8, 10, 10
  loc_004888E4: var_4 = 14
  loc_004888EB: var_78 = 0
  loc_004888F2: var_80 = 11
  loc_0048893C: Me.AutoSize
  loc_0048894B: GoTo loc_00488B4D
  loc_00488950: var_4 = &H13
  loc_0048895F: var_28 = "Form_Load"
  loc_0048896D: var_24 = "frmSelecConfig"
  loc_0048897B: Proc_004D89D0(var_24, var_24, var_28)
  loc_00488980: var_D0 = Proc_004D89D0(var_24, var_24, var_28)
  loc_0048899F: var_EC = Proc_004D89D0(var_24, var_24, var_28)
  loc_004889AC: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004889D2
  loc_004889B5: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_00488B2D
  loc_004889C2: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_00488B3E
  loc_004889D9: call Err(10)
  loc_004889E4: Set var_30 = Err(10)
  loc_004889EA: var_C8 = var_30
  loc_004889F0: var_68 = 80020004h
  loc_004889F7: var_70 = 10
  loc_004889FE: var_58 = 80020004h
  loc_00488A05: var_60 = 10
  loc_00488A0C: var_48 = 80020004h
  loc_00488A13: var_50 = 10
  loc_00488A1A: var_38 = 80020004h
  loc_00488A21: var_40 = 10
  loc_00488A28: call Err
  loc_00488A39: var_C0 = Err
  loc_00488A55: Unknown_VTable_Call[ecx+1Ch]
  loc_00488A67: If var_C4 >= 0 Then GoTo loc_00488A8C
  loc_00488A8A: GoTo loc_00488A96
  loc_00488A8C: var_F0 = 0
  loc_00488A96: 
  loc_00488ABC: Unknown_VTable_Call[edx+44h]
  loc_00488ACE: If var_CC >= 0 Then GoTo loc_00488AF3
  loc_00488AF1: GoTo loc_00488AFD
  loc_00488AF3: var_F4 = 0
  loc_00488AFD: 
  loc_00488B2B: GoTo loc_00488B4D
  loc_00488B2D: var_4 = &H17
  loc_00488B36: Resume
  loc_00488B3C: GoTo loc_00488B4D
  loc_00488B3E: var_4 = &H19
  loc_00488B47: Resume
  loc_00488B4D: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, var_30, var_30, 004188D4h)
  loc_00488B59: GoTo loc_00488B9D
  loc_00488B9C: Exit Sub
  loc_00488B9D: Exit Sub
End Sub

Public Sub Proc_6_3_488BC0
  loc_00488BE9: var_14 = &H403048
  loc_00488BF0: var_10 = 0
  loc_00488BF7: var_C = 0
  loc_00488BFE: var_4 = 1
  loc_00488C05: var_4 = 2
  loc_00488C0E: On Error Resume Next
  loc_00488C14: var_4 = 4
  loc_00488C20: call __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_00488C39: Set Me = __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_00488C48: var_4 = 6
  loc_00488C5D: Set var_D4 = edx+48h
  loc_00488C83: var_F0 = &H4DC0A8
  loc_00488C8D: GoTo loc_00488C99
  loc_00488C8F: var_F0 = &H4DC0A8
  loc_00488C99: 
  loc_00488CA1: var_84 = &H4DC0A8
  loc_00488CA7: var_8C = 9
  loc_00488CEC: Unknown_VTable_Call[edx+2Ch]
  loc_00488CFE: If var_C4 >= 0 Then GoTo loc_00488D23
  loc_00488D21: GoTo loc_00488D2D
  loc_00488D23: var_F4 = 0
  loc_00488D2D: var_4 = 10
  loc_00488D45: Unknown_VTable_Call[ecx+000000F0h]
  loc_00488D5A: If var_C4 >= 0 Then GoTo loc_00488D82
  loc_00488D7A: var_F8 = var_D4
  loc_00488D80: GoTo loc_00488D8C
  loc_00488D82: var_F8 = 0
  loc_00488D8C: var_4 = 12
  loc_00488DA4: Unknown_VTable_Call[eax+4Ch]
  loc_00488DB6: If var_C4 >= 0 Then GoTo loc_00488DDB
  loc_00488DD3: var_FC = var_C4
  loc_00488DD9: GoTo loc_00488DE5
  loc_00488DDB: var_FC = 0
  loc_00488DE5: var_4 = 14
  loc_00488DFD: Unknown_VTable_Call[edx+5Ch]
  loc_00488E0F: If var_C4 >= 0 Then GoTo loc_00488E34
  loc_00488E32: GoTo loc_00488E3E
  loc_00488E34: var_100 = 0
  loc_00488E3E: var_4 = 16
  loc_00488E4A: var_94 = arg_C
  loc_00488E53: var_90 = eax+04h
  loc_00488E59: var_9C = &H8007
  loc_00488E63: var_8C = 0
  loc_00488E7B: Var_Ret_1 = (&H8007 = 9)
  loc_00488E86: If Var_Ret_1 = 0 Then GoTo loc_00488EE9
  loc_00488E88: var_4 = &H12
  loc_00488EA3: Unknown_VTable_Call[ecx+70h]
  loc_00488EB5: If var_C4 >= 0 Then GoTo loc_00488EDA
  loc_00488ED2: var_104 = var_D4
  loc_00488ED8: GoTo loc_00488EE4
  loc_00488EDA: var_104 = 0
  loc_00488EE4: GoTo loc_00489012
  loc_00488EE9: var_4 = &H16
  loc_00488F03: ReDim var_7C(0 To 0)
  loc_00488F0F: var_84 = arg_C
  loc_00488F15: var_8C = &H4007
  loc_00488F2A: eax = eax - ecx+14h
  loc_00488F2D: shl eax, 04h
  loc_00488F36: ecx+0Ch = ecx+0Ch + eax-ecx+14h
  loc_00488F38: call __vbaVarZero(00419CCCh, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h)
  loc_00488F42: Proc_004AE990(__vbaVarZero(00419CCCh, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h), var_7C, ecx+0Ch)
  loc_00488F4C: var_24 = Proc_004AE990(__vbaVarZero(00419CCCh, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h), var_7C, ecx+0Ch)
  loc_00488F58: call Erase(00000000h, var_7C, var_7C)
  loc_00488FA0: var_30 = "Select * From Programacao" & "Where Data >=" & var_24 & "Order By Data"
  loc_00488FB6: Unknown_VTable_Call[eax+70h]
  loc_00488FC8: If var_C4 >= 0 Then GoTo loc_00488FED
  loc_00488FE5: var_108 = var_C4
  loc_00488FEB: GoTo loc_00488FF7
  loc_00488FED: var_108 = 0
  loc_00488FF7: 
  loc_00489012: var_4 = &H1A
  loc_00489019: var_94 = 80020004h
  loc_00489023: var_9C = 10
  loc_0048902D: var_84 = 80020004h
  loc_00489037: var_8C = 10
  loc_004890B1: Unknown_VTable_Call[eax+000000A0h]
  loc_004890C6: If var_C4 >= 0 Then GoTo loc_004890EE
  loc_004890E6: var_10C = var_C4
  loc_004890EC: GoTo loc_004890F8
  loc_004890EE: var_10C = 0
  loc_004890F8: var_4 = &H1C
  loc_004890FF: var_40 = 0
  loc_00489106: var_48 = 9
  loc_0048913F: Unknown_VTable_Call[edx+2Ch]
  loc_00489151: If var_C4 >= 0 Then GoTo loc_00489176
  loc_00489174: GoTo loc_00489180
  loc_00489176: var_110 = 0
  loc_00489180: 
  loc_00489189: var_4 = &H1E
  loc_0048919F: var_4 = &H20
  loc_004891AC: var_84 = ecx+48h
  loc_004891B2: var_8C = 9
  loc_00489207: call __vbaLateIdStAd(Me, Me, 00000009h, 00000000h, 0, 00419CCCh, 0000002Ch, 0, 0)
  loc_00489219: GoTo loc_0048941B
  loc_0048921E: var_4 = &H23
  loc_0048922D: var_28 = "Abre_rsGrid"
  loc_0048923B: var_24 = "frmSelecConfig"
  loc_00489249: Proc_004D89D0(var_24, var_24, var_28)
  loc_0048924E: var_D8 = Proc_004D89D0(var_24, var_24, var_28)
  loc_0048926D: var_114 = Proc_004D89D0(var_24, var_24, var_28)
  loc_0048927A: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004892A0
  loc_00489283: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004893FB
  loc_00489290: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_0048940C
  loc_004892A7: call Err
  loc_004892B2: Set var_38 = Err
  loc_004892B8: var_CC = var_38
  loc_004892BE: var_70 = 80020004h
  loc_004892C5: var_78 = 10
  loc_004892CC: var_60 = 80020004h
  loc_004892D3: var_68 = 10
  loc_004892DA: var_50 = 80020004h
  loc_004892E1: var_58 = 10
  loc_004892E8: var_40 = 80020004h
  loc_004892EF: var_48 = 10
  loc_004892F6: call Err
  loc_00489323: Unknown_VTable_Call[ecx+1Ch]
  loc_00489335: If var_C8 >= 0 Then GoTo loc_0048935A
  loc_00489352: var_118 = Err
  loc_00489358: GoTo loc_00489364
  loc_0048935A: var_118 = 0
  loc_00489364: 
  loc_0048938A: Unknown_VTable_Call[edx+44h]
  loc_0048939C: If var_D0 >= 0 Then GoTo loc_004893C1
  loc_004893BF: GoTo loc_004893CB
  loc_004893C1: var_11C = 0
  loc_004893CB: 
  loc_004893F9: GoTo loc_0048941B
  loc_004893FB: var_4 = &H27
  loc_00489404: Resume
  loc_0048940A: GoTo loc_0048941B
  loc_0048940C: var_4 = &H29
  loc_00489415: Resume
  loc_0048941B: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_38, 004188D4h, 00000044h, var_38, var_38, 004188D4h)
  loc_00489427: GoTo loc_0048947F
  loc_0048947E: Exit Sub
  loc_0048947F: 
End Sub

Public Sub Proc_6_4_4894B0
  loc_004894D5: var_4 = &H403190
  loc_00489525: ReDim var_28(esi To 9)
  loc_0048952E: var_30 = "rsGrid"
  loc_00489535: var_38 = 8
  loc_00489545: shl ecx, 04h
  loc_0048954D: Me.GetTypeInfoCount = Me.GetTypeInfoCount - edi.%x1 = GetIDsOfNames(%x2) 'Ignore this
  loc_00489555: ecx = "rsGrid"
  loc_0048956B: Set var_14 = %x1 = Me.Name
  loc_00489577: var_40 = var_14
  loc_0048957A: var_48 = &H4009
  loc_00489587: shl ecx, 04h
  loc_0048958A: var_D4 = Me.%x1 = GetIDsOfNames(%x2) 'Ignore this
  loc_00489599: Me.GetTypeInfoCount = Me.GetTypeInfoCount - Me.%x1 = GetIDsOfNames(%x2) 'Ignore this
  loc_0048959B: Me.GetTypeInfoCount = Me.GetTypeInfoCount + 00000010h
  loc_0048959E: call __vbaVarZero(esi, esi, esi)
  loc_004895AC: var_50 = "Fl_Cancelou"
  loc_004895B3: var_58 = 8
  loc_004895BA: 00000002h = 00000002h - eax+14h
  loc_004895C0: shl ecx, 04h
  loc_004895C3: 00000002h = 00000002h + eax+0Ch
  loc_004895C6: ecx = "Fl_Cancelou"
  loc_004895D6: var_68 = &H400B
  loc_004895DD: 00000003h = 00000003h - eax+14h
  loc_004895E3: shl ecx, 04h
  loc_004895E6: 00000003h = 00000003h + eax+0Ch
  loc_004895E9: call __vbaVarZero
  loc_004895EF: var_70 = "Dt"
  loc_004895FE: var_78 = 8
  loc_00489608: 00000004h = 00000004h - eax+14h
  loc_0048960B: shl ecx, 04h
  loc_0048960E: 00000004h = 00000004h + eax+0Ch
  loc_00489611: ecx = "Dt"
  loc_00489621: var_88 = &H4007
  loc_0048962B: 00000005h = 00000005h - eax+14h
  loc_00489634: shl ecx, 04h
  loc_00489637: 00000005h = 00000005h + eax+0Ch
  loc_0048963A: call __vbaVarZero
  loc_00489648: var_90 = "Cd_Rodada"
  loc_00489652: var_98 = 8
  loc_0048965C: 00000006h = 00000006h - eax+14h
  loc_00489665: shl ecx, 04h
  loc_00489668: 00000006h = 00000006h + eax+0Ch
  loc_0048966B: ecx = "Cd_Rodada"
  loc_00489675: var_A0 = Set %x2 = Me(%x1)
  loc_0048967E: var_A8 = &H4002
  loc_0048968E: 00000007h = 00000007h - eax+14h
  loc_00489691: shl ecx, 04h
  loc_00489694: 00000007h = 00000007h + eax+0Ch
  loc_00489697: call __vbaVarZero
  loc_004896A5: var_B0 = "ID_Programacao"
  loc_004896AF: var_B8 = 8
  loc_004896B5: 00000008h = 00000008h - eax+14h
  loc_004896BE: shl ecx, 04h
  loc_004896C1: 00000008h = 00000008h + eax+0Ch
  loc_004896C4: ecx = "ID_Programacao"
  loc_004896D2: var_C8 = &H4003
  loc_004896E4: 00000009h = 00000009h - Me.%x1 = GetIDsOfNames(%x2) 'Ignore this
  loc_004896E9: shl ecx, 04h
  loc_004896F2: 00000009h = 00000009h + Me.GetTypeInfoCount
  loc_004896F4: call __vbaVarZero
  loc_00489711: call __vbaCastObj(var_14, 00419CBCh)
  loc_0048971F: Set var_D0 = __vbaCastObj(var_14, 00419CBCh)
  loc_0048972A: call Erase(esi, var_28)
  loc_00489738: ecx = Array(var_28)
  loc_0048974C: GoTo loc_0048976D
  loc_0048976C: Exit Sub
  loc_0048976D: 
End Sub

