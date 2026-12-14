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
  Begin CommandButton cmdOK 'Offset: 00023796
    Caption = "&OK"
    Left = 2400
    Top = 600
    Width = 735
    Height = 375
    TabIndex = 1
    Default = -1  'True
  End
  Begin TextBox txtSenha 'Offset: 000237BB
    Left = 120
    Top = 120
    Width = 3015
    Height = 375
    TabIndex = 0
  End
End

Attribute VB_Name = "frmSenhaMes"


Private Sub Form_Load() '490700
  Dim var_34 As Me
  loc_00490729: var_14 = &H403D50
  loc_00490742: var_C = 0
  loc_00490755: var_4 = 1
  loc_0049075C: var_4 = 2
  loc_00490765: On Error Resume Next
  loc_0049076B: var_4 = 4
  loc_0049077A: If Me.SaveProp <= 0 Then GoTo loc_0049082D
  loc_00490780: var_4 = 6
  loc_00490794: call __vbaStrI2(Me.SaveProp, edi, esi, ebx)
  loc_004907D8: Me.Caption = %StkVar2 & __vbaStrI2(Me.SaveProp, edi, esi, ebx) & "ª tentativa)"
  loc_004907EA: If Me >= 0 Then GoTo loc_0049080C
  loc_0049080A: GoTo loc_00490816
  loc_0049080C: var_E4 = 0
  loc_00490816: 
  loc_0049082D: GoTo loc_00490A2F
  loc_00490832: var_4 = 11
  loc_00490841: var_28 = "Form_Load"
  loc_0049084F: var_24 = "frmSenhaMes"
  loc_0049085D: Proc_004D89D0(var_24, var_24, var_28)
  loc_00490862: var_CC = Proc_004D89D0(var_24, var_24, var_28)
  loc_00490881: var_E8 = Proc_004D89D0(var_24, var_24, var_28)
  loc_0049088E: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004908B4
  loc_00490897: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_00490A0F
  loc_004908A4: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_00490A20
  loc_004908BB: call Err(0041BD10h, 00000054h)
  loc_004908C6: Set var_34 = Err(0041BD10h, 00000054h)
  loc_004908CC: var_C4 = var_34
  loc_004908D2: var_6C = 80020004h
  loc_004908D9: var_74 = 10
  loc_004908E0: var_5C = 80020004h
  loc_004908E7: var_64 = 10
  loc_004908EE: var_4C = 80020004h
  loc_004908F5: var_54 = 10
  loc_004908FC: var_3C = 80020004h
  loc_00490903: var_44 = 10
  loc_0049090A: call Err
  loc_0049091B: var_BC = Err
  loc_00490937: Me.%x3 = PropBag.ReadProperty(var_B8, %x2)
  loc_00490949: If Me >= 0 Then GoTo loc_0049096E
  loc_0049096C: GoTo loc_00490978
  loc_0049096E: var_EC = 0
  loc_00490978: 
  loc_0049099E: Me = var_B8
  loc_004909A3: var_C8 = var_34
  loc_004909B0: If var_34 >= 0 Then GoTo loc_004909D5
  loc_004909CD: var_F0 = var_34
  loc_004909D3: GoTo loc_004909DF
  loc_004909D5: var_F0 = 0
  loc_004909DF: 
  loc_00490A0D: GoTo loc_00490A2F
  loc_00490A0F: var_4 = 15
  loc_00490A18: Resume
  loc_00490A1E: GoTo loc_00490A2F
  loc_00490A20: var_4 = &H11
  loc_00490A29: Resume
  loc_00490A2F: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_34, 004188D4h, 00000044h, 10, var_34, 004188D4h)
  loc_00490A3A: GoTo loc_00490A82
  loc_00490A81: Exit Sub
  loc_00490A82: Exit Sub
End Sub

Private Sub cmdOK_Click() '4902C0
  Dim var_2C As Variant
  Dim var_30 As Me
  loc_004902E9: var_14 = &H403CA8
  loc_00490302: var_C = 0
  loc_00490315: var_4 = 1
  loc_0049031C: var_4 = 2
  loc_00490325: On Error Resume Next
  loc_0049032B: var_4 = 4
  loc_0049034C: var_B8 = var_2C
  loc_00490365: var_24 = txtSenha.Text
  loc_0049036D: var_BC = var_24
  loc_0049037A: If var_24 >= 0 Then GoTo loc_004903A2
  loc_0049039A: var_E4 = var_24
  loc_004903A0: GoTo loc_004903AC
  loc_004903A2: var_E4 = 0
  loc_004903AC: 
  loc_004903AF: var_E0 = var_24
  loc_004903B5: var_24 = 0
  loc_004903C7: ecx = 0
  loc_004903F6: var_E8 = &H4DCB20
  loc_00490400: GoTo loc_0049040C
  loc_00490402: var_E8 = &H4DCB20
  loc_0049040C: 
  loc_00490414: var_B8 = &H4DCB20
  loc_00490422: Set var_2C = Me
  loc_00490438: Global.Unload var_2C
  loc_0049044A: If 0 >= 0 Then GoTo loc_0049046F
  loc_0049046D: GoTo loc_00490479
  loc_0049046F: var_EC = 0
  loc_00490479: 
  loc_00490482: GoTo loc_00490684
  loc_00490487: var_4 = 9
  loc_00490496: var_28 = "cmdOK_Click"
  loc_004904A4: ecx = "frmSenhaMes"
  loc_004904B2: Proc_004D89D0(var_28, 0, var_28)
  loc_004904B7: var_C8 = Proc_004D89D0(var_28, 0, var_28)
  loc_004904D6: var_F0 = Proc_004D89D0(var_28, 0, var_28)
  loc_004904E3: If Proc_004D89D0(var_28, 0, var_28) = 0 Then GoTo loc_00490509
  loc_004904EC: If Proc_004D89D0(var_28, 0, var_28) = 0 Then GoTo loc_00490664
  loc_004904F9: If Proc_004D89D0(var_28, 0, var_28) = 0 Then GoTo loc_00490675
  loc_00490510: call Err(0, var_28, 0, var_2C, 00419C7Ch, 00000010h)
  loc_0049051B: Set var_30 = Err(0, var_28, 0, var_2C, 00419C7Ch, 00000010h)
  loc_00490521: var_C0 = var_30
  loc_00490527: var_68 = 80020004h
  loc_0049052E: var_70 = 10
  loc_00490535: var_58 = 80020004h
  loc_0049053C: var_60 = 10
  loc_00490543: var_48 = 80020004h
  loc_0049054A: var_50 = 10
  loc_00490551: var_38 = 80020004h
  loc_00490558: var_40 = 10
  loc_0049055F: call Err
  loc_0049056A: Set var_2C = Err
  loc_00490570: var_B8 = var_2C
  loc_0049058C: Me.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_00490591: var_BC = var_2C
  loc_0049059E: If 0 >= 0 Then GoTo loc_004905C3
  loc_004905BB: var_F4 = var_2C
  loc_004905C1: GoTo loc_004905CD
  loc_004905C3: var_F4 = 0
  loc_004905CD: 
  loc_004905F3: Me = var_B4
  loc_004905F8: var_C4 = var_30
  loc_00490605: If var_30 >= 0 Then GoTo loc_0049062A
  loc_00490622: var_F8 = var_30
  loc_00490628: GoTo loc_00490634
  loc_0049062A: var_F8 = 0
  loc_00490634: 
  loc_00490662: GoTo loc_00490684
  loc_00490664: var_4 = 13
  loc_0049066D: Resume
  loc_00490673: GoTo loc_00490684
  loc_00490675: var_4 = 15
  loc_0049067E: Resume
  loc_00490684: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_0049068F: GoTo loc_004906D3
  loc_004906D2: Exit Sub
  loc_004906D3: Exit Sub
End Sub

Public Sub Proc_9_2_490AB0
  loc_00490AD2: var_4 = &H403E08
  loc_00490AF8: ReDim var_24(esi To 1)
  loc_00490B01: var_2C = "Tentativa"
  loc_00490B08: var_34 = 8
  loc_00490B18: shl ecx, 04h
  loc_00490B20: Me.GetTypeInfoCount = Me.GetTypeInfoCount - edi.%x1 = GetIDsOfNames(%x2) 'Ignore this
  loc_00490B22: ecx = "Tentativa"
  loc_00490B31: var_44 = &H4002
  loc_00490B3E: shl ecx, 04h
  loc_00490B46: Me.GetTypeInfoCount = Me.GetTypeInfoCount - Me.%x1 = GetIDsOfNames(%x2) 'Ignore this
  loc_00490B4B: Me.GetTypeInfoCount = Me.GetTypeInfoCount + 00000010h
  loc_00490B4E: call __vbaVarZero(esi, esi, esi, esi, esi)
  loc_00490B67: call Erase(esi, var_24)
  loc_00490B75: ecx = Array(var_24)
  loc_00490B80: GoTo loc_00490B98
  loc_00490B97: Exit Sub
  loc_00490B98: 
End Sub

