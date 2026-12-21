VERSION 5.00
Object = "{00000000-0000-0000-0000-000000000000}##0"; "ssa3d30.ocx"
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
  Begin Threed.SSPanel pnlFundo 'Offset: 00023897
    Left = 0
    Top = 0
    Width = 3135
    Height = 1455
    Tag = "F=0"
    TabIndex = 0
    OleObjectBlob = "frmDtIniSorteio.frx":0000
    Begin TDBTime6Ctl.TDBTime txtHr_IniSorteio 'Offset: 00023927
      Left = 1800
      Top = 360
      Width = 1095
      Height = 285
      TabIndex = 1
      OleObjectBlob = "frmDtIniSorteio.frx":0066
    End
    Begin Threed.SSCommand cmdOk 'Offset: 00023B2D
      Left = 2160
      Top = 960
      Width = 855
      Height = 375
      TabIndex = 2
      OleObjectBlob = "frmDtIniSorteio.frx":023E
    End
    Begin TDBDate6Ctl.TDBDate txtDt_IniSorteio 'Offset: 00023BAF
      Left = 120
      Top = 360
      Width = 1620
      Height = 285
      TabIndex = 3
      OleObjectBlob = "frmDtIniSorteio.frx":02A0
    End
    Begin Threed.SSCommand cmdCancelar 'Offset: 00023EFF
      Left = 1200
      Top = 960
      Width = 855
      Height = 375
      TabIndex = 4
      OleObjectBlob = "frmDtIniSorteio.frx":05C2
    End
  End
End

Attribute VB_Name = "frmDtIniSorteio"

'VA: 423090
Private Declare Function MAPIResolveName Lib "mapi32" Alias "BMAPIResolveName" (ByVal Session As Long, ByVal UIParam As Long, ByVal UserName$, ByVal Flags As Long, ByVal Reserved As Long, Recipient As MapiRecip) As Long
'VA: 423044
Private Declare Function MAPIDetails Lib "mapi32" Alias "BMAPIDetails" (ByVal Session As Long, ByVal UIParam As Long, Recipient As MapiRecip, ByVal Flags As Long, ByVal Reserved As Long) As Long
'VA: 422FFC
Private Declare Function BMAPIGetAddress Lib "mapi32" (ByVal lInfo As Long, ByVal nRecipients As Long, Recipients() As MapiRecip) As Long
'VA: 422FB4
Private Declare Function BMAPIAddress Lib "mapi32" (lInfo As Long, ByVal Session As Long, ByVal UIParam As Long, Caption$, ByVal nEditFields As Long, Label$, nRecipients As Long, Recip() As MapiRecip, ByVal Flags As Long, ByVal Reserved As Long) As Long
'VA: 422F6C
Private Declare Function MAPISaveMail Lib "mapi32" Alias "BMAPISaveMail" (ByVal Session As Long, ByVal UIParam As Long, Message As MAPIMessage, Recipient() As MapiRecip, File() As MapiFile, ByVal Flags As Long, ByVal Reserved As Long, MsgID$) As Long
'VA: 422F24
Private Declare Function MAPISendMail Lib "mapi32" Alias "BMAPISendMail" (ByVal Session As Long, ByVal UIParam As Long, Message As MAPIMessage, Recipient() As MapiRecip, File() As MapiFile, ByVal Flags As Long, ByVal Reserved As Long) As Long
'VA: 422EDC
Private Declare Function MAPIDeleteMail Lib "mapi32" (ByVal Session As Long, ByVal UIParam As Long, ByVal MsgID$, ByVal Flags As Long, ByVal Reserved As Long) As Long
'VA: 422E94
Private Declare Function MAPISendDocuments Lib "mapi32" (ByVal UIParam As Long, ByVal DelimStr$, ByVal FilePaths$, ByVal FileNames$, ByVal Reserved As Long) As Long
'VA: 422E48
Private Declare Function MAPIFindNext Lib "mapi32" Alias "BMAPIFindNext" (ByVal Session As Long, ByVal UIParam As Long, MsgType$, SeedMsgID$, ByVal Flag As Long, ByVal Reserved As Long, MsgID$) As Long
'VA: 422E00
Private Declare Function BMAPIGetReadMail Lib "mapi32" (ByVal lMsg As Long, Message As MAPIMessage, Recip() As MapiRecip, File() As MapiFile, Originator As MapiRecip) As Long
'VA: 422D8C
Private Declare Function BMAPIReadMail Lib "mapi32" (lMsg As Long, nRecipients As Long, nFiles As Long, ByVal Session As Long, ByVal UIParam As Long, MessageID$, ByVal Flag As Long, ByVal Reserved As Long) As Long
'VA: 422D44
Private Declare Function MAPILogoff Lib "mapi32" (ByVal Session As Long, ByVal UIParam As Long, ByVal Flags As Long, ByVal Reserved As Long) As Long
'VA: 422D00
Private Declare Function MAPILogon Lib "mapi32" (ByVal UIParam As Long, ByVal User$, ByVal Password$, ByVal Flags As Long, ByVal Reserved As Long, Session As Long) As Long
'VA: 422CAC
Private Declare Function GetPrivateProfileInt Lib "kernel32" Alias "GetPrivateProfileIntA" (ByVal lpApplicationName As String, ByVal lpKeyName As String, ByVal nDefault As Long, ByVal lpFileName As String) As Long
'VA: 4188AC
Private Declare Function GetComputerName Lib "kernel32" Alias "GetComputerNameA" (ByVal lpBuffer As String, nSize As Long) As Long

Public Fl_Cancelar As Boolean


Private Sub cmdOK_UnknownEvent_9 '47A420
  Dim var_B8 As Err
  loc_0047A485: On Error GoTo loc_0047A4F4
  loc_0047A495: Fl_Cancelar = 0
  loc_0047A4AB: Me.Hide
  loc_0047A4B3: var_B8 = Me.Hide
  loc_0047A4EF: GoTo loc_0047A6F1
  loc_0047A4F4: ' Referenced from: 0047A485
  loc_0047A503: var_28 = "cmdOK_Click"
  loc_0047A550: If Proc_16_0_4D89D0("frmDtIniSorteio") <> 3 Then
  loc_0047A559:   If var_E4 = 4 Then GoTo loc_0047A6D1
  loc_0047A566:   If var_E4 = 5 Then GoTo loc_0047A6E2
  loc_0047A56C:   GoTo loc_0047A6F1
  loc_0047A576: Else
  loc_0047A57D:   var_8008 = Err
  loc_0047A5CC:   var_800C = Err
  loc_0047A5DD:   var_B8 = Err
  loc_0047A5F9:   var_B4 = Err.Number
  loc_0047A5FE:   var_BC = var_B4
  loc_0047A660:   Err = var_B4
  loc_0047A665:   var_C4 = Err
  loc_0047A6CF:   GoTo loc_0047A6F1
  loc_0047A6DA:   var_8010 = Resume(-2)
  loc_0047A6E0:   GoTo loc_0047A6F1
  loc_0047A6EB:   var_8014 = Resume(-1)
  loc_0047A6F1: End If
  loc_0047A6F1: ' Referenced from: 0047A6CF
  loc_0047A6F1: ' Referenced from: 0047A6E0
  loc_0047A6F1: Exit Sub
  loc_0047A6FC: GoTo loc_0047A740
  loc_0047A73F: Exit Sub
  loc_0047A740: ' Referenced from: 0047A6FC
End Sub

Private Sub cmdCancelar_UnknownEvent_9 '47A0D0
  Dim var_B8 As Err
  loc_0047A135: On Error GoTo loc_0047A1A4
  loc_0047A145: Fl_Cancelar = &HFFFFFF
  loc_0047A15B: Me.Hide
  loc_0047A163: var_B8 = Me.Hide
  loc_0047A19F: GoTo loc_0047A3A1
  loc_0047A1A4: ' Referenced from: 0047A135
  loc_0047A1B3: var_28 = "cmdCancelar_Click"
  loc_0047A200: If Proc_16_0_4D89D0("frmDtIniSorteio") <> 3 Then
  loc_0047A209:   If var_E4 = 4 Then GoTo loc_0047A381
  loc_0047A216:   If var_E4 = 5 Then GoTo loc_0047A392
  loc_0047A21C:   GoTo loc_0047A3A1
  loc_0047A226: Else
  loc_0047A22D:   var_8008 = Err
  loc_0047A27C:   var_800C = Err
  loc_0047A28D:   var_B8 = Err
  loc_0047A2A9:   var_B4 = Err.Number
  loc_0047A2AE:   var_BC = var_B4
  loc_0047A310:   Err = var_B4
  loc_0047A315:   var_C4 = Err
  loc_0047A37F:   GoTo loc_0047A3A1
  loc_0047A38A:   var_8010 = Resume(-2)
  loc_0047A390:   GoTo loc_0047A3A1
  loc_0047A39B:   var_8014 = Resume(-1)
  loc_0047A3A1: End If
  loc_0047A3A1: ' Referenced from: 0047A37F
  loc_0047A3A1: ' Referenced from: 0047A390
  loc_0047A3A1: Exit Sub
  loc_0047A3AC: GoTo loc_0047A3F0
  loc_0047A3EF: Exit Sub
  loc_0047A3F0: ' Referenced from: 0047A3AC
End Sub

Private Sub Form_Load() '47A770
  Dim var_C0 As Err
  loc_0047A7D5: On Error GoTo loc_0047A952
  loc_0047A800: var_8004 = Proc_3_0_481A90(Form(), 1, Me)
  loc_0047A843: var_28 = DateAdd("s", 120, Now)
  loc_0047A869: var_7C = var_24
  loc_0047A8BC: frmDtIniSorteio.txtDt_IniSorteio.DispID_0000 = var_28
  loc_0047A8D5: var_80 = var_28
  loc_0047A8DB: var_7C = var_24
  loc_0047A92E: frmDtIniSorteio.txtHr_IniSorteio.DispID_0000 = var_80
  loc_0047A947: Fl_Cancelar = 0
  loc_0047A94D: GoTo loc_0047AB4F
  loc_0047A952: ' Referenced from: 0047A7D5
  loc_0047A961: var_30 = "Form_Load"
  loc_0047A9AE: If Proc_16_0_4D89D0("frmDtIniSorteio") <> 3 Then
  loc_0047A9B7:   If var_E8 = 4 Then GoTo loc_0047AB2F
  loc_0047A9C4:   If var_E8 = 5 Then GoTo loc_0047AB40
  loc_0047A9CA:   GoTo loc_0047AB4F
  loc_0047A9D4: Else
  loc_0047A9DB:   var_800C = Err
  loc_0047AA2A:   var_8010 = Err
  loc_0047AA3B:   var_C0 = Err
  loc_0047AA57:   var_BC = Err.Number
  loc_0047AA5C:   var_C4 = var_BC
  loc_0047AABE:   Err = var_BC
  loc_0047AAC3:   var_CC = Err
  loc_0047AB2D:   GoTo loc_0047AB4F
  loc_0047AB38:   var_8014 = Resume(-2)
  loc_0047AB3E:   GoTo loc_0047AB4F
  loc_0047AB49:   var_8018 = Resume(-1)
  loc_0047AB4F: End If
  loc_0047AB4F: ' Referenced from: 0047AB2D
  loc_0047AB4F: ' Referenced from: 0047AB3E
  loc_0047AB4F: Exit Sub
  loc_0047AB5B: GoTo loc_0047AB9F
  loc_0047AB9E: Exit Sub
  loc_0047AB9F: ' Referenced from: 0047AB5B
End Sub

Private Sub Proc_0_3_47ABD0
  loc_0047AC18: ReDim var_24(0 To 1)
  loc_0047AC58: var_3C = Fl_Cancelar
  loc_0047AC95: global_004DC038 = Array("Fl_Cancelar")
  loc_0047ACA0: GoTo loc_0047ACB8
  loc_0047ACB7: Exit Sub
  loc_0047ACB8: ' Referenced from: 0047ACA0
End Sub
