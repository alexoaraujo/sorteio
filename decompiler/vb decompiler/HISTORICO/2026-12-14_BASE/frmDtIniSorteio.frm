VERSION 5.00
Begin VB.Form frmDtIniSorteio 'Offset: 0002383A
  Caption = "Início do Próx. Sorteio"
  ScaleMode = 1
  AutoRedraw = False
  FontTransparent = True
  'Icon = n/a
  LinkTopic = "Form1"
  ControlBox = 0   'False
  ClientLeft = 60
  ClientTop = 345
  ClientWidth = 3045
  ClientHeight = 1455
  StartUpPosition = 2 'CenterScreen
  Begin SSPanel pnlFundo 'Offset: 00023897
    Left = 0
    Top = 0
    Width = 3135
    Height = 1455
    Tag = "F=0"
    TabIndex = 0
    Begin TDBTime txtHr_IniSorteio 'Offset: 00023927
      Left = 1800
      Top = 360
      Width = 1095
      Height = 285
      TabIndex = 1
    End
    Begin SSCommand cmdOk 'Offset: 00023B2D
      Left = 2160
      Top = 960
      Width = 855
      Height = 375
      TabIndex = 2
    End
    Begin TDBDate txtDt_IniSorteio 'Offset: 00023BAF
      Left = 120
      Top = 360
      Width = 1620
      Height = 285
      TabIndex = 3
    End
    Begin SSCommand cmdCancelar 'Offset: 00023EFF
      Left = 1200
      Top = 960
      Width = 855
      Height = 375
      TabIndex = 4
    End
  End
End

Attribute VB_Name = "frmDtIniSorteio"

'VA: 423090
Private Declare Sub BMAPIResolveName Lib "MAPI32.DLL"()
'VA: 423044
Private Declare Sub BMAPIDetails Lib "MAPI32.DLL"()
'VA: 422FFC
Private Declare Sub BMAPIGetAddress Lib "MAPI32.DLL"()
'VA: 422FB4
Private Declare Sub BMAPIAddress Lib "MAPI32.DLL"()
'VA: 422F6C
Private Declare Sub BMAPISaveMail Lib "MAPI32.DLL"()
'VA: 422F24
Private Declare Sub BMAPISendMail Lib "MAPI32.DLL"()
'VA: 422EDC
Private Declare Sub MAPIDeleteMail Lib "MAPI32.DLL"()
'VA: 422E94
Private Declare Sub MAPISendDocuments Lib "MAPI32.DLL"()
'VA: 422E48
Private Declare Sub BMAPIFindNext Lib "MAPI32.DLL"()
'VA: 422E00
Private Declare Sub BMAPIGetReadMail Lib "MAPI32.DLL"()
'VA: 422D8C
Private Declare Sub BMAPIReadMail Lib "MAPI32.DLL"()
'VA: 422D44
Private Declare Sub MAPILogoff Lib "MAPI32.DLL"()
'VA: 422D00
Private Declare Sub MAPILogon Lib "MAPI32.DLL"()
'VA: 422CAC
Private Declare Function GetPrivateProfileInt Lib "kernel32" Alias "GetPrivateProfileIntA" (ByVal lpApplicationName As String, ByVal lpKeyName As String, ByVal nDefault As Long, ByVal lpFileName As String) As Long
'VA: 4188AC
Private Declare Function GetComputerName Lib "kernel32" Alias "GetComputerNameA" (ByVal lpBuffer As String, nSize As Long) As Long


Private Sub cmdOK_UnknownEvent_9 '47A420
  Dim var_30 As Me
  loc_0047A449: var_14 = &H401460
  loc_0047A462: var_C = 0
  loc_0047A475: var_4 = 1
  loc_0047A47C: var_4 = 2
  loc_0047A485: On Error Resume Next
  loc_0047A48B: var_4 = 4
  loc_0047A49B: var_4 = 6
  loc_0047A4AB: call Me.Hide(00000001h, edi, esi, ebx)
  loc_0047A4B3: var_B8 = Me.Hide(00000001h, edi, esi, ebx)
  loc_0047A4C0: If Me.Hide(00000001h, edi, esi, ebx) >= 0 Then GoTo loc_0047A4E5
  loc_0047A4E3: GoTo loc_0047A4EF
  loc_0047A4E5: var_E0 = 0
  loc_0047A4EF: GoTo loc_0047A6F1
  loc_0047A4F4: var_4 = 9
  loc_0047A503: var_28 = "cmdOK_Click"
  loc_0047A511: var_24 = "frmDtIniSorteio"
  loc_0047A51F: Proc_004D89D0(var_24, var_28, ecx)
  loc_0047A524: var_C8 = Proc_004D89D0(var_24, var_28, ecx)
  loc_0047A543: var_E4 = Proc_004D89D0(var_24, var_28, ecx)
  loc_0047A550: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0047A576
  loc_0047A559: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0047A6D1
  loc_0047A566: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0047A6E2
  loc_0047A57D: call Err(004185ACh, 000002B4h)
  loc_0047A588: Set var_30 = Err(004185ACh, 000002B4h)
  loc_0047A58E: var_C0 = var_30
  loc_0047A594: var_68 = 80020004h
  loc_0047A59B: var_70 = 10
  loc_0047A5A2: var_58 = 80020004h
  loc_0047A5A9: var_60 = 10
  loc_0047A5B0: var_48 = 80020004h
  loc_0047A5B7: var_50 = 10
  loc_0047A5BE: var_38 = 80020004h
  loc_0047A5C5: var_40 = 10
  loc_0047A5CC: call Err
  loc_0047A5DD: var_B8 = Err
  loc_0047A5F9: Me.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_0047A5FE: var_BC = Me.Hide(00000001h, edi, esi, ebx)
  loc_0047A60B: If Me.Hide(00000001h, edi, esi, ebx) >= 0 Then GoTo loc_0047A630
  loc_0047A628: var_E8 = Me.Hide(00000001h, edi, esi, ebx)
  loc_0047A62E: GoTo loc_0047A63A
  loc_0047A630: var_E8 = 0
  loc_0047A63A: 
  loc_0047A660: Me = var_B4
  loc_0047A665: var_C4 = var_30
  loc_0047A672: If var_30 >= 0 Then GoTo loc_0047A697
  loc_0047A68F: var_EC = var_30
  loc_0047A695: GoTo loc_0047A6A1
  loc_0047A697: var_EC = 0
  loc_0047A6A1: 
  loc_0047A6CF: GoTo loc_0047A6F1
  loc_0047A6D1: var_4 = 13
  loc_0047A6DA: Resume
  loc_0047A6E0: GoTo loc_0047A6F1
  loc_0047A6E2: var_4 = 15
  loc_0047A6EB: Resume
  loc_0047A6F1: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_0047A6FC: GoTo loc_0047A740
  loc_0047A73F: Exit Sub
  loc_0047A740: Exit Sub
End Sub

Private Sub cmdCancelar_UnknownEvent_9 '47A0D0
  Dim var_30 As Me
  loc_0047A0F9: var_14 = &H4013B8
  loc_0047A112: var_C = 0
  loc_0047A125: var_4 = 1
  loc_0047A12C: var_4 = 2
  loc_0047A135: On Error Resume Next
  loc_0047A13B: var_4 = 4
  loc_0047A14B: var_4 = 6
  loc_0047A15B: call Me.Hide(00000001h, edi, esi, ebx)
  loc_0047A163: var_B8 = Me.Hide(00000001h, edi, esi, ebx)
  loc_0047A170: If Me.Hide(00000001h, edi, esi, ebx) >= 0 Then GoTo loc_0047A195
  loc_0047A193: GoTo loc_0047A19F
  loc_0047A195: var_E0 = 0
  loc_0047A19F: GoTo loc_0047A3A1
  loc_0047A1A4: var_4 = 9
  loc_0047A1B3: var_28 = "cmdCancelar_Click"
  loc_0047A1C1: var_24 = "frmDtIniSorteio"
  loc_0047A1CF: Proc_004D89D0(var_24, var_28, ecx)
  loc_0047A1D4: var_C8 = Proc_004D89D0(var_24, var_28, ecx)
  loc_0047A1F3: var_E4 = Proc_004D89D0(var_24, var_28, ecx)
  loc_0047A200: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0047A226
  loc_0047A209: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0047A381
  loc_0047A216: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0047A392
  loc_0047A22D: call Err(004185ACh, 000002B4h)
  loc_0047A238: Set var_30 = Err(004185ACh, 000002B4h)
  loc_0047A23E: var_C0 = var_30
  loc_0047A244: var_68 = 80020004h
  loc_0047A24B: var_70 = 10
  loc_0047A252: var_58 = 80020004h
  loc_0047A259: var_60 = 10
  loc_0047A260: var_48 = 80020004h
  loc_0047A267: var_50 = 10
  loc_0047A26E: var_38 = 80020004h
  loc_0047A275: var_40 = 10
  loc_0047A27C: call Err
  loc_0047A28D: var_B8 = Err
  loc_0047A2A9: Me.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_0047A2AE: var_BC = Me.Hide(00000001h, edi, esi, ebx)
  loc_0047A2BB: If Me.Hide(00000001h, edi, esi, ebx) >= 0 Then GoTo loc_0047A2E0
  loc_0047A2D8: var_E8 = Me.Hide(00000001h, edi, esi, ebx)
  loc_0047A2DE: GoTo loc_0047A2EA
  loc_0047A2E0: var_E8 = 0
  loc_0047A2EA: 
  loc_0047A310: Me = var_B4
  loc_0047A315: var_C4 = var_30
  loc_0047A322: If var_30 >= 0 Then GoTo loc_0047A347
  loc_0047A33F: var_EC = var_30
  loc_0047A345: GoTo loc_0047A351
  loc_0047A347: var_EC = 0
  loc_0047A351: 
  loc_0047A37F: GoTo loc_0047A3A1
  loc_0047A381: var_4 = 13
  loc_0047A38A: Resume
  loc_0047A390: GoTo loc_0047A3A1
  loc_0047A392: var_4 = 15
  loc_0047A39B: Resume
  loc_0047A3A1: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_0047A3AC: GoTo loc_0047A3F0
  loc_0047A3EF: Exit Sub
  loc_0047A3F0: Exit Sub
End Sub

Private Sub Form_Load() '47A770
  loc_0047A799: var_14 = &H401508
  loc_0047A7B2: var_C = 0
  loc_0047A7C5: var_4 = 1
  loc_0047A7CC: var_4 = 2
  loc_0047A7D5: On Error Resume Next
  loc_0047A7DB: var_4 = 4
  loc_0047A7EB: call __vbaCastObj(Me, 00418928h, 00000001h, edi, esi, ebx)
  loc_0047A7F6: Set var_34 = __vbaCastObj(Me, 00418928h, 00000001h, edi, esi, ebx)
  loc_0047A800: Proc_00481A90(var_34, Me, var_34)
  loc_0047A80E: var_4 = 7
  loc_0047A83D: call __vbaDateVar(DateAdd(4294972, 0, "MZ"), Now, var_34)
  loc_0047A843: fstp real8 ptr var_28
  loc_0047A859: var_4 = 9
  loc_0047A863: var_80 = var_28
  loc_0047A869: var_7C = var_24
  loc_0047A86C: var_88 = 7
  loc_0047A8B5: Set var_34 = Me
  loc_0047A8BC: SSCommand.DispID_A
  loc_0047A8CB: var_4 = 11
  loc_0047A8D5: var_80 = var_28
  loc_0047A8DB: var_7C = var_24
  loc_0047A8DE: var_88 = 7
  loc_0047A927: Set var_34 = Me
  loc_0047A92E: SSCommand.DispID_A
  loc_0047A93D: var_4 = 13
  loc_0047A94D: GoTo loc_0047AB4F
  loc_0047A952: var_4 = 16
  loc_0047A961: var_30 = "Form_Load"
  loc_0047A96F: var_2C = "frmDtIniSorteio"
  loc_0047A97D: Proc_004D89D0(var_30, edx, var_2C)
  loc_0047A982: var_D0 = Proc_004D89D0(var_30, edx, var_2C)
  loc_0047A9A1: var_E8 = Proc_004D89D0(var_30, edx, var_2C)
  loc_0047A9AE: If Proc_004D89D0(var_30, edx, var_2C) = 0 Then GoTo loc_0047A9D4
  loc_0047A9B7: If Proc_004D89D0(var_30, edx, var_2C) = 0 Then GoTo loc_0047AB2F
  loc_0047A9C4: If Proc_004D89D0(var_30, edx, var_2C) = 0 Then GoTo loc_0047AB40
  loc_0047A9DB: call Err
  loc_0047A9E6: Set var_38 = Err
  loc_0047A9EC: var_C8 = var_38
  loc_0047A9F2: var_70 = 80020004h
  loc_0047A9F9: var_78 = 10
  loc_0047AA00: var_60 = 80020004h
  loc_0047AA07: var_68 = 10
  loc_0047AA0E: var_50 = 80020004h
  loc_0047AA15: var_58 = 10
  loc_0047AA1C: var_40 = 80020004h
  loc_0047AA23: var_48 = 10
  loc_0047AA2A: call Err
  loc_0047AA3B: var_C0 = Err
  loc_0047AA57: Unknown_VTable_Call[eax+1Ch]
  loc_0047AA69: If var_C4 >= 0 Then GoTo loc_0047AA8E
  loc_0047AA86: var_EC = var_C4
  loc_0047AA8C: GoTo loc_0047AA98
  loc_0047AA8E: var_EC = 0
  loc_0047AA98: 
  loc_0047AABE: Unknown_VTable_Call[ecx+44h]
  loc_0047AAD0: If var_CC >= 0 Then GoTo loc_0047AAF5
  loc_0047AAED: var_F0 = var_38
  loc_0047AAF3: GoTo loc_0047AAFF
  loc_0047AAF5: var_F0 = 0
  loc_0047AAFF: 
  loc_0047AB2D: GoTo loc_0047AB4F
  loc_0047AB2F: var_4 = &H14
  loc_0047AB38: Resume
  loc_0047AB3E: GoTo loc_0047AB4F
  loc_0047AB40: var_4 = &H16
  loc_0047AB49: Resume
  loc_0047AB4F: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_38, 004188D4h, 00000044h, var_38, var_38, 004188D4h)
  loc_0047AB5B: GoTo loc_0047AB9F
  loc_0047AB9E: Exit Sub
  loc_0047AB9F: Exit Sub
End Sub

Public Sub Proc_0_3_47ABD0
  loc_0047ABF2: var_4 = &H4015D8
  loc_0047AC18: ReDim var_24(esi To 1)
  loc_0047AC21: var_2C = "Fl_Cancelar"
  loc_0047AC28: var_34 = 8
  loc_0047AC38: shl ecx, 04h
  loc_0047AC40: Me.GetTypeInfoCount = Me.GetTypeInfoCount - edi.%x1 = GetIDsOfNames(%x2) 'Ignore this
  loc_0047AC42: ecx = "Fl_Cancelar"
  loc_0047AC51: var_44 = &H400B
  loc_0047AC5E: shl ecx, 04h
  loc_0047AC66: Me.GetTypeInfoCount = Me.GetTypeInfoCount - Me.%x1 = GetIDsOfNames(%x2) 'Ignore this
  loc_0047AC6B: Me.GetTypeInfoCount = Me.GetTypeInfoCount + 00000010h
  loc_0047AC6E: call __vbaVarZero(esi, esi, esi, esi, esi)
  loc_0047AC87: call Erase(esi, var_24)
  loc_0047AC95: ecx = Array(var_24)
  loc_0047ACA0: GoTo loc_0047ACB8
  loc_0047ACB7: Exit Sub
  loc_0047ACB8: 
End Sub

