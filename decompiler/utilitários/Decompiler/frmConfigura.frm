VERSION 5.00
Begin VB.Form frmConfigura 'Offset: 00001E16
  Caption = "Altera Configurações"
  BackColor = &HE0E0E0&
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
  ClientWidth = 4710
  ClientHeight = 6255
  ShowInTaskbar = 0   'False
  StartUpPosition = 2 'CenterScreen
  Begin VB.OptionButton optLotoMania 'Offset: 00001E78
    Caption = "LotoMania"
    BackColor = &HE0E0E0&
    Left = 3255
    Top = 0
    Width = 1380
    Height = 330
    TabIndex = 23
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
  Begin VB.OptionButton optLoto 'Offset: 00001EC6
    Caption = "Loto"
    BackColor = &HE0E0E0&
    Left = 2205
    Top = 0
    Width = 855
    Height = 330
    TabIndex = 22
    Value = 255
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
  Begin VB.Frame Frame3 'Offset: 00001F0C
    Caption = "Modelo EMAIL"
    BackColor = &HE0E0E0&
    Left = 150
    Top = 4095
    Width = 4455
    Height = 1575
    TabIndex = 18
    Begin VB.TextBox txtHTM 'Offset: 00001F3E
      Left = 240
      Top = 480
      Width = 3495
      Height = 285
      TabIndex = 7
    End
    Begin VB.TextBox txt 'Offset: 00001F5B
      Left = 240
      Top = 1080
      Width = 3495
      Height = 285
      TabIndex = 8
    End
    Begin VB.Label Label8 'Offset: 00001F75
      Caption = "TXT"
      Left = 240
      Top = 860
      Width = 1215
      Height = 255
      TabIndex = 20
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label7 'Offset: 00001F9B
      Caption = "HTM"
      Left = 240
      Top = 240
      Width = 975
      Height = 255
      TabIndex = 19
      BackStyle = 0 'Transparent
    End
  End
  Begin VB.Frame Frame2 'Offset: 00001FC2
    Caption = "EMAIL"
    BackColor = &HE0E0E0&
    Left = 150
    Top = 1890
    Width = 4455
    Height = 2175
    TabIndex = 14
    Begin VB.TextBox txtEMailFromAddress 'Offset: 00001FED
      Left = 240
      Top = 1080
      Width = 3975
      Height = 285
      TabIndex = 5
    End
    Begin VB.TextBox txtEMailFromName 'Offset: 00002017
      Left = 240
      Top = 480
      Width = 3975
      Height = 285
      TabIndex = 4
    End
    Begin VB.TextBox txtEMailRemoteHost 'Offset: 0000203E
      Left = 240
      Top = 1680
      Width = 3975
      Height = 285
      TabIndex = 6
    End
    Begin VB.Label Label6 'Offset: 00002067
      Caption = "Endereço de Email"
      Left = 240
      Top = 840
      Width = 1935
      Height = 255
      TabIndex = 17
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label5 'Offset: 0000209B
      Caption = "Nome da Conta"
      Left = 240
      Top = 240
      Width = 1455
      Height = 255
      TabIndex = 16
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label4 'Offset: 000020CB
      Caption = "Nome do Servidor"
      Left = 240
      Top = 1440
      Width = 1335
      Height = 255
      TabIndex = 15
      BackStyle = 0 'Transparent
    End
  End
  Begin VB.CommandButton cmdOk 'Offset: 000020FF
    Caption = "&Ok"
    Left = 3990
    Top = 5775
    Width = 615
    Height = 375
    TabIndex = 9
    Default = -1  'True
  End
  Begin VB.Frame Frame1 'Offset: 00002124
    Caption = "Conexão"
    BackColor = &HE0E0E0&
    Left = 150
    Top = 315
    Width = 4455
    Height = 1575
    TabIndex = 10
    Begin VB.TextBox txtSenha 'Offset: 00002151
      Left = 2280
      Top = 1080
      Width = 1935
      Height = 285
      TabIndex = 3
      PasswordChar = "*"
    End
    Begin VB.TextBox txtUsuario 'Offset: 00002177
      Left = 210
      Top = 1080
      Width = 1935
      Height = 285
      TabIndex = 2
      PasswordChar = "*"
    End
    Begin VB.TextBox txtNm_Server 'Offset: 0000219F
      Left = 240
      Top = 480
      Width = 1935
      Height = 285
      TabIndex = 0
    End
    Begin VB.TextBox txtNm_Database 'Offset: 000021C2
      Left = 2280
      Top = 480
      Width = 1935
      Height = 285
      TabIndex = 1
    End
    Begin VB.Label Label9 'Offset: 000021E7
      Caption = "Senha"
      Left = 2280
      Top = 840
      Width = 1455
      Height = 255
      TabIndex = 21
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label3 'Offset: 0000220F
      Caption = "Usuário"
      Left = 240
      Top = 840
      Width = 1455
      Height = 255
      TabIndex = 13
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label2 'Offset: 00002239
      Caption = "Nome do Servidor"
      Left = 240
      Top = 240
      Width = 1935
      Height = 255
      TabIndex = 12
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label1 'Offset: 0000226C
      Caption = "Nome do Banco de Dados"
      Left = 2280
      Top = 240
      Width = 1935
      Height = 255
      TabIndex = 11
      BackStyle = 0 'Transparent
    End
  End
End

Attribute VB_Name = "frmConfigura"

'VA: 405200
Private Declare Function MAPIResolveName Lib "mapi32" Alias "BMAPIResolveName" (ByVal Session As Long, ByVal UIParam As Long, ByVal UserName$, ByVal Flags As Long, ByVal Reserved As Long, Recipient As MapiRecip) As Long
'VA: 4051B4
Private Declare Function MAPIDetails Lib "mapi32" Alias "BMAPIDetails" (ByVal Session As Long, ByVal UIParam As Long, Recipient As MapiRecip, ByVal Flags As Long, ByVal Reserved As Long) As Long
'VA: 405168
Private Declare Function BMAPIGetAddress Lib "mapi32" (ByVal lInfo As Long, ByVal nRecipients As Long, Recipients() As MapiRecip) As Long
'VA: 405120
Private Declare Function BMAPIAddress Lib "mapi32" (lInfo As Long, ByVal Session As Long, ByVal UIParam As Long, Caption$, ByVal nEditFields As Long, Label$, nRecipients As Long, Recip() As MapiRecip, ByVal Flags As Long, ByVal Reserved As Long) As Long
'VA: 4050D8
Private Declare Function MAPISaveMail Lib "mapi32" Alias "BMAPISaveMail" (ByVal Session As Long, ByVal UIParam As Long, Message As MAPIMessage, Recipient() As MapiRecip, File() As MapiFile, ByVal Flags As Long, ByVal Reserved As Long, MsgID$) As Long
'VA: 405090
Private Declare Function MAPISendMail Lib "mapi32" Alias "BMAPISendMail" (ByVal Session As Long, ByVal UIParam As Long, Message As MAPIMessage, Recipient() As MapiRecip, File() As MapiFile, ByVal Flags As Long, ByVal Reserved As Long) As Long
'VA: 405048
Private Declare Function MAPIDeleteMail Lib "mapi32" (ByVal Session As Long, ByVal UIParam As Long, ByVal MsgID$, ByVal Flags As Long, ByVal Reserved As Long) As Long
'VA: 405000
Private Declare Function MAPISendDocuments Lib "mapi32" (ByVal UIParam As Long, ByVal DelimStr$, ByVal FilePaths$, ByVal FileNames$, ByVal Reserved As Long) As Long
'VA: 404FB4
Private Declare Function MAPIFindNext Lib "mapi32" Alias "BMAPIFindNext" (ByVal Session As Long, ByVal UIParam As Long, MsgType$, SeedMsgID$, ByVal Flag As Long, ByVal Reserved As Long, MsgID$) As Long
'VA: 404F6C
Private Declare Function BMAPIGetReadMail Lib "mapi32" (ByVal lMsg As Long, Message As MAPIMessage, Recip() As MapiRecip, File() As MapiFile, Originator As MapiRecip) As Long
'VA: 404F20
Private Declare Function BMAPIReadMail Lib "mapi32" (lMsg As Long, nRecipients As Long, nFiles As Long, ByVal Session As Long, ByVal UIParam As Long, MessageID$, ByVal Flag As Long, ByVal Reserved As Long) As Long
'VA: 404ED8
Private Declare Function MAPILogoff Lib "mapi32" (ByVal Session As Long, ByVal UIParam As Long, ByVal Flags As Long, ByVal Reserved As Long) As Long
'VA: 404E94
Private Declare Function MAPILogon Lib "mapi32" (ByVal UIParam As Long, ByVal User$, ByVal Password$, ByVal Flags As Long, ByVal Reserved As Long, Session As Long) As Long
'VA: 404E40
Private Declare Function GetPrivateProfileInt Lib "kernel32" Alias "GetPrivateProfileIntA" (ByVal lpApplicationName As String, ByVal lpKeyName As String, ByVal nDefault As Long, ByVal lpFileName As String) As Long
'VA: 404490
Private Declare Function GetComputerName Lib "kernel32" Alias "GetComputerNameA" (ByVal lpBuffer As String, nSize As Long) As Long


Private Sub optLoto_Click() '40AB30
  Dim var_B8 As Err
  loc_0040AB95: On Error GoTo loc_0040ABB6
  loc_0040ABAB: var_8004 = frmConfigura.Proc_0_5_408BA0(1)
  loc_0040ABB1: GoTo loc_0040ADB3
  loc_0040ABB6: ' Referenced from: 0040AB95
  loc_0040ABC5: var_28 = "optLoto_Click"
  loc_0040AC12: If Proc_1_0_40B5D0("frmConfigura") <> 3 Then
  loc_0040AC1B:   If var_E0 = 4 Then GoTo loc_0040AD93
  loc_0040AC28:   If var_E0 = 5 Then GoTo loc_0040ADA4
  loc_0040AC2E:   GoTo loc_0040ADB3
  loc_0040AC38: Else
  loc_0040AC3F:   var_800C = Err
  loc_0040AC8E:   var_8010 = Err
  loc_0040AC9F:   var_B8 = Err
  loc_0040ACBB:   var_B4 = Err.Number
  loc_0040ACC0:   var_BC = var_B4
  loc_0040AD22:   Err = var_B4
  loc_0040AD27:   var_C4 = Err
  loc_0040AD91:   GoTo loc_0040ADB3
  loc_0040AD9C:   var_8014 = Resume(-2)
  loc_0040ADA2:   GoTo loc_0040ADB3
  loc_0040ADAD:   var_8018 = Resume(-1)
  loc_0040ADB3: End If
  loc_0040ADB3: ' Referenced from: 0040AD91
  loc_0040ADB3: ' Referenced from: 0040ADA2
  loc_0040ADB3: Exit Sub
  loc_0040ADBE: GoTo loc_0040AE02
  loc_0040AE01: Exit Sub
  loc_0040AE02: ' Referenced from: 0040ADBE
End Sub

Private Sub Form_Load() '408430
  Dim var_E4 As Variant
  Dim var_F4 As Global
  Dim var_104 As Global
  Dim var_10C As App
  Dim var_4C As Err
  Dim var_48 As Err
  loc_00408495: On Error GoTo loc_004088FD
  loc_004084D9: var_E4 = var_130
  loc_004084F2: var_48 = Global.App
  loc_004084F7: var_E8 = var_48
  loc_00408552: var_D4 = var_48.Major
  loc_0040855A: var_F0 = var_D4
  loc_004085D0: var_F4 = var_13C
  loc_004085E9: var_4C = Global.App
  loc_004085EE: var_F8 = var_4C
  loc_00408649: var_D8 = var_4C.Minor
  loc_00408651: var_100 = var_D8
  loc_004086C7: var_104 = var_148
  loc_004086E0: var_50 = Global.App
  loc_004086E5: var_108 = var_50
  loc_00408724: var_10C = var_50
  loc_00408740: var_DC = var_10C.Revision
  loc_00408748: var_110 = var_DC
  loc_0040885E: var_10C.Caption = "Altera Configurações (" & CStr(var_D4) & "." & CStr(var_D8) & "." & CStr(var_DC) & global_00404560
  loc_00408863: var_114 = Me
  loc_004088F2: var_8034 = frmConfigura.Proc_0_5_408BA0(1)
  loc_004088F8: GoTo loc_00408B06
  loc_004088FD: ' Referenced from: 00408495
  loc_0040890C: var_28 = "Form_Load"
  loc_00408959: If Proc_1_0_40B5D0("frmConfigura") <> 3 Then
  loc_00408962:   If var_158 = 4 Then GoTo loc_00408AE6
  loc_0040896F:   If var_158 = 5 Then GoTo loc_00408AF7
  loc_00408975:   GoTo loc_00408B06
  loc_0040897F: Else
  loc_00408986:   var_803C = Err
  loc_004089DB:   var_8040 = Err
  loc_004089EC:   var_E4 = Err
  loc_00408A08:   var_E0 = Err.Number
  loc_00408A0D:   var_E8 = var_E0
  loc_00408A72:   Err = var_E0
  loc_00408A77:   var_F0 = Err
  loc_00408AE4:   GoTo loc_00408B06
  loc_00408AEF:   var_8044 = Resume(-2)
  loc_00408AF5:   GoTo loc_00408B06
  loc_00408B00:   var_8048 = Resume(-1)
  loc_00408B06: End If
  loc_00408B06: ' Referenced from: 00408AE4
  loc_00408B06: ' Referenced from: 00408AF5
  loc_00408B06: Exit Sub
  loc_00408B11: GoTo loc_00408B78
  loc_00408B77: Exit Sub
  loc_00408B78: ' Referenced from: 00408B11
End Sub

Private Sub optLotoMania_Click() '40AE30
  Dim var_B8 As Err
  loc_0040AE95: On Error GoTo loc_0040AEB6
  loc_0040AEAB: var_8004 = frmConfigura.Proc_0_5_408BA0(1)
  loc_0040AEB1: GoTo loc_0040B0B3
  loc_0040AEB6: ' Referenced from: 0040AE95
  loc_0040AEC5: var_28 = "optLotoMania_Click"
  loc_0040AF12: If Proc_1_0_40B5D0("frmConfigura") <> 3 Then
  loc_0040AF1B:   If var_E0 = 4 Then GoTo loc_0040B093
  loc_0040AF28:   If var_E0 = 5 Then GoTo loc_0040B0A4
  loc_0040AF2E:   GoTo loc_0040B0B3
  loc_0040AF38: Else
  loc_0040AF3F:   var_800C = Err
  loc_0040AF8E:   var_8010 = Err
  loc_0040AF9F:   var_B8 = Err
  loc_0040AFBB:   var_B4 = Err.Number
  loc_0040AFC0:   var_BC = var_B4
  loc_0040B022:   Err = var_B4
  loc_0040B027:   var_C4 = Err
  loc_0040B091:   GoTo loc_0040B0B3
  loc_0040B09C:   var_8014 = Resume(-2)
  loc_0040B0A2:   GoTo loc_0040B0B3
  loc_0040B0AD:   var_8018 = Resume(-1)
  loc_0040B0B3: End If
  loc_0040B0B3: ' Referenced from: 0040B091
  loc_0040B0B3: ' Referenced from: 0040B0A2
  loc_0040B0B3: Exit Sub
  loc_0040B0BE: GoTo loc_0040B102
  loc_0040B101: Exit Sub
  loc_0040B102: ' Referenced from: 0040B0BE
End Sub

Private Sub cmdOk_Click() '4071F0
  Dim var_C4 As Variant
  Dim var_CC As Me
  loc_00407255: On Error GoTo loc_0040819F
  loc_00407298: var_BC = frmConfigura.optLoto.Value
  loc_004072A0: var_C8 = var_BC
  loc_0040732C: var_80 = var_BC
  loc_00407362: var_24 = IIf(var_BC, "LOTO", var_A0)
  loc_004073E6: var_40 = "Atualiza configurações do " & var_24 & " ?"
  loc_00407405: MsgBox(var_40, 292, var_58, var_68, var_78)
  loc_00407449: If (MsgBox(var_40, 292, var_58, var_68, var_78) = 6) Then
  loc_00407497:   var_28 = frmConfigura.txtUsuario.Text
  loc_0040749F:   var_C8 = var_28
  loc_00407512:   var_30 = frmConfigura.CRIPTO(var_28, 10)
  loc_00407518:   var_CC = var_30
  loc_0040755D:   global_60 = var_30
  loc_004075D0:   var_28 = frmConfigura.txtSenha.Text
  loc_004075D8:   var_C8 = var_28
  loc_0040764B:   var_30 = frmConfigura.CRIPTO(var_28, 10)
  loc_00407651:   var_CC = var_30
  loc_00407696:   global_64 = var_30
  loc_004076FB:   var_28 = frmConfigura.txtNm_Server.Text
  loc_00407703:   var_C8 = var_28
  loc_004077CD:   var_28 = frmConfigura.txtNm_Database.Text
  loc_004077D5:   var_C8 = var_28
  loc_00407885:   var_8018 = Replace(Replace(Replace(global_68, "[Nm_Server]", var_28, 1, -1, 0), "[Nm_Database]", var_28, 1, -1, 0), "[User]", global_60, 1, -1, 0)
  loc_004078E6:   global_68 = Replace(var_8018, "[Password]", global_64, 1, -1, 0)
  loc_00407902:   var_80 = global_68
  loc_00407960:   If (Right(var_80, 1) <> global_004041C0) Then
  loc_0040798E:     global_68 = global_68 & global_004041C0
  loc_0040799D:   End If
  loc_004079D7:   var_28 = frmConfigura.txtNm_Server.Text
  loc_004079DF:   var_C8 = var_28
  loc_00407A30:   SaveSetting(var_24, "Conexao", "Nm_Server", var_28)
  loc_00407A82:   var_28 = frmConfigura.txtNm_Database.Text
  loc_00407A8A:   var_C8 = var_28
  loc_00407ADB:   SaveSetting(var_24, "Conexao", "Nm_Database", var_28)
  loc_00407B0F:   SaveSetting(var_24, "Conexao", "User", global_60)
  loc_00407B31:   SaveSetting(var_24, "Conexao", "Password", global_64)
  loc_00407B53:   SaveSetting(var_24, "Conexao", "StrConexao", global_68)
  loc_00407B93:   var_28 = frmConfigura.txtNm_Server.Text
  loc_00407B9B:   var_C8 = var_28
  loc_00407C30:   var_80 = "200.173.122.18"
  loc_00407C5A:   If (Ucase(var_28) = var_80) Then
  loc_00407C8A:     SaveSetting("META.INI", "LOTO", "Cd_Cliente", CStr(1))
  loc_00407CB4:     SaveSetting("META.INI", "LOTO", "Cliente", "LotoGames")
  loc_00407CD5:     SaveSetting("META.INI", "LOTO", "CopyRight", "2000-2004")
  loc_00407CF6:     SaveSetting("META.INI", "LOTO", "Sistema", "Loto Virtual")
  loc_00407D01:   Else
  loc_00407D2B:     SaveSetting("META.INI", "LOTO", "Cd_Cliente", CStr(0))
  loc_00407D55:     SaveSetting("META.INI", "LOTO", "Cliente", "Meta Sistemas")
  loc_00407D76:     SaveSetting("META.INI", "LOTO", "CopyRight", "2000-2004")
  loc_00407D97:     SaveSetting("META.INI", "LOTO", "Sistema", "Loto Virtual")
  loc_00407D9D:   End If
  loc_00407DD7:   var_28 = frmConfigura.txtEMailFromName.Text
  loc_00407DDF:   var_C8 = var_28
  loc_00407E30:   SaveSetting(var_24, "EMail", "FromName", var_28)
  loc_00407E82:   var_28 = frmConfigura.txtEMailFromAddress.Text
  loc_00407E8A:   var_C8 = var_28
  loc_00407EDB:   SaveSetting(var_24, "EMail", "FromAddress", var_28)
  loc_00407F2D:   var_28 = frmConfigura.txtEMailRemoteHost.Text
  loc_00407F35:   var_C8 = var_28
  loc_00407F86:   SaveSetting(var_24, "EMail", "RemoteHost", var_28)
  loc_00407FD8:   var_28 = frmConfigura.txtHTM.Text
  loc_00407FE0:   var_C8 = var_28
  loc_00408031:   SaveSetting(var_24, "EMail", "HTM", var_28)
  loc_00408083:   var_28 = frmConfigura.txt.Text
  loc_0040808B:   var_C8 = var_28
  loc_004080DC:   SaveSetting(var_24, "EMail", "TXT", var_28)
  loc_004080FB:   Beep
  loc_00408147:   var_80 = "Configurações alteradas com sucesso !!!"
  loc_00408179:   MsgBox(var_80, 64, "Configurações", 10, 10)
  loc_0040819A: End If
  loc_0040819A: GoTo loc_0040839C
  loc_0040819F: ' Referenced from: 00407255
  loc_004081AE: var_2C = "cmdOk_Click"
  loc_004081FB: If Proc_1_0_40B5D0("frmConfigura") <> 3 Then
  loc_00408204:   If var_144 = 4 Then GoTo loc_0040837C
  loc_00408211:   If var_144 = 5 Then GoTo loc_0040838D
  loc_00408217:   GoTo loc_0040839C
  loc_00408221: Else
  loc_00408228:   var_8038 = Err
  loc_00408277:   var_803C = Err
  loc_00408288:   var_C4 = Err
  loc_004082A4:   var_C0 = Err.Number
  loc_004082A9:   var_C8 = var_C0
  loc_0040830B:   Err = var_C0
  loc_00408310:   var_D0 = Err
  loc_0040837A:   GoTo loc_0040839C
  loc_00408385:   var_8040 = Resume(-2)
  loc_0040838B:   GoTo loc_0040839C
  loc_00408396:   var_8044 = Resume(-1)
  loc_0040839C: End If
  loc_0040839C: ' Referenced from: 0040837A
  loc_0040839C: ' Referenced from: 0040838B
  loc_0040839C: Exit Sub
  loc_004083A7: GoTo loc_004083EF
  loc_004083EE: Exit Sub
  loc_004083EF: ' Referenced from: 004083A7
End Sub

Public Function CRIPTO(s, xave) '40A5B0
  Dim var_CC As Err
  loc_0040A613: On Error GoTo loc_0040A879
  loc_0040A651: If IsMissing(xave) Then
  loc_0040A677:   xave = "CCLSW"
  loc_0040A67D: End If
  loc_0040A698: var_E0 = Len(s)
  loc_0040A6AE: GoTo loc_0040A6C5
  loc_0040A6B4: var_28 = var_28 + var_DC
  loc_0040A6C1: var_28 = var_28+var_DC
  loc_0040A6C5: ' Referenced from: 0040A6AE
  loc_0040A6D0: If var_28 <= var_E0 Then
  loc_0040A76C:   var_801C = Asc(Mid$(CStr(xave), vbNull, 1))
  loc_0040A7A7:   var_24 = var_24 + Chr(Asc(Mid$(s, var_28, 1)) xor eax)
  loc_0040A7ED:   var_9C = var_30
  loc_0040A82B:   If (var_30 = Len(xave)) Then
  loc_0040A83C:   Else
  loc_0040A851:     var_30 = var_30(1)
  loc_0040A855:   End If
  loc_0040A85C:   GoTo loc_0040A6B0
  loc_0040A861: End If
  loc_0040A86E: var_2C = var_24
  loc_0040A874: GoTo loc_0040AA7F
  loc_0040A879: ' Referenced from: 0040A613
  loc_0040A888: var_38 = "CRIPTO"
  loc_0040A8D5: If Proc_1_0_40B5D0("frmConfigura") <> 3 Then
  loc_0040A8DE:   If var_FC = 4 Then GoTo loc_0040AA5F
  loc_0040A8EB:   If var_FC = 5 Then GoTo loc_0040AA70
  loc_0040A8F1:   GoTo loc_0040AA7F
  loc_0040A8FB: Else
  loc_0040A902:   var_8030 = Err
  loc_0040A954:   var_8034 = Err
  loc_0040A965:   var_CC = Err
  loc_0040A981:   var_C8 = Err.Number
  loc_0040A986:   var_D0 = var_C8
  loc_0040A9EB:   Err = var_C8
  loc_0040A9F0:   var_D8 = Err
  loc_0040AA5D:   GoTo loc_0040AA7F
  loc_0040AA68:   var_8038 = Resume(-2)
  loc_0040AA6E:   GoTo loc_0040AA7F
  loc_0040AA79:   var_803C = Resume(-1)
  loc_0040AA7F: End If
  loc_0040AA7F: ' Referenced from: 0040AA5D
  loc_0040AA7F: ' Referenced from: 0040AA6E
  loc_0040AA7F: Exit Sub
  loc_0040AA8A: GoTo loc_0040AAE8
  loc_0040AA94: If (0 And 4) Then
  loc_0040AA9F: End If
  loc_0040AAE7: Exit Function
  loc_0040AAE8: ' Referenced from: 0040AA8A
End Function

Private Sub Proc_0_5_408BA0
  Dim var_FC As Variant
  Dim var_100 As TextBox
  Dim var_104 As Me
  loc_00408BEE: On Error GoTo loc_0040A31F
  loc_00408C31: var_F4 = frmConfigura.optLoto.Value
  loc_00408C39: var_100 = var_F4
  loc_00408CC5: var_A8 = var_F4
  loc_00408CFE: var_2C = IIf(var_F4, "LOTO", var_C8)
  loc_00408D9C: global_52 = GetSetting(var_2C, "Conexao", "Nm_Server", "200.173.122.18")
  loc_00408E1C: global_56 = GetSetting(var_2C, "Conexao", "Nm_Database", "dbBINGO")
  loc_00408E63: var_34 = frmConfigura.CRIPTO("sa", 10)
  loc_00408E69: var_FC = var_34
  loc_00408F0F: global_60 = GetSetting(var_2C, "Conexao", "User", var_34)
  loc_00408F73: var_34 = frmConfigura.CRIPTO("meta23408651", 10)
  loc_00408F79: var_FC = var_34
  loc_0040901F: global_64 = GetSetting(var_2C, "Conexao", "Password", var_34)
  loc_004090A3: var_8018 = GetSetting(var_2C, "Conexao", "StrConexao", "driver={SQL SERVER};server=[Nm_Server];UID=[User];PWD=[Password];database=[Nm_Database];")
  loc_004090BC: global_68 = var_8018
  loc_004090EC: If InStr(1, global_68, global_52, 0) Then
  loc_00409190:   var_8024 = InStr(1, global_68, global_52, 0)
  loc_0040919F:   var_8028 = Len(global_52)
  loc_004091B9:   var_80 = Mid(global_68, var_8024+var_8028, 10)
  loc_00409200:   global_68 = Left(global_68, InStr(1, global_68, global_52, 0)(-1)) & "[Nm_Server]" & var_80
  loc_00409231: End If
  loc_00409252: If InStr(1, global_68, global_56, 0) Then
  loc_004092F6:   var_8038 = InStr(1, global_68, global_56, 0)
  loc_00409305:   var_803C = Len(global_56)
  loc_0040931F:   var_80 = Mid(global_68, var_8038+var_803C, 10)
  loc_00409366:   global_68 = Left(global_68, InStr(1, global_68, global_56, 0)(-1)) & "[Nm_Database]" & var_80
  loc_00409397: End If
  loc_0040941C: If CBool(InStr(1, Ucase(global_68), "UID=", 0)) Then
  loc_004094CA:   var_80 = InStr(1, Ucase(global_68), "UID=", 0) + Len("UID=") - 1
  loc_00409523:   var_24 = Mid(global_68, 1, var_80)
  loc_0040956A:   var_110 = Len(global_68)
  loc_0040958C:   var_28 = Len(var_24)
  loc_00409590:   GoTo loc_004095A7
  loc_00409596:   var_28 = var_28 + var_10C
  loc_004095A3:   var_28 = var_28+var_10C
  loc_004095A7:   ' Referenced from: 00409590
  loc_004095B2:   If var_28 <= var_110 Then
  loc_00409645:     If (Mid(global_68, var_28, 1) = global_004041C0) Then
  loc_004096B5:       var_80 = var_24 & "[User]" & Mid(global_68, var_28, 10)
  loc_004096C7:       var_24 = var_80
  loc_00409704:       var_28 = Len(global_68)
  loc_00409708:     End If
  loc_0040970F:     GoTo loc_00409592
  loc_00409714:   End If
  loc_00409724:   global_68 = var_24
  loc_0040972A: End If
  loc_004097AF: If CBool(InStr(1, Ucase(global_68), "PWD=", 0)) Then
  loc_0040985D:   var_80 = InStr(1, Ucase(global_68), "PWD=", 0) + Len("PWD=") - 1
  loc_004098B6:   var_24 = Mid(global_68, 1, var_80)
  loc_004098FD:   var_118 = Len(global_68)
  loc_0040991F:   var_28 = Len(var_24)
  loc_00409923:   GoTo loc_0040993A
  loc_00409929:   var_28 = var_28 + var_114
  loc_00409936:   var_28 = var_28+var_114
  loc_0040993A:   ' Referenced from: 00409923
  loc_00409945:   If var_28 <= var_118 Then
  loc_004099D8:     If (Mid(global_68, var_28, 1) = global_004041C0) Then
  loc_00409A48:       var_80 = var_24 & "[Password]" & Mid(global_68, var_28, 10)
  loc_00409A5A:       var_24 = var_80
  loc_00409A97:       var_28 = Len(global_68)
  loc_00409A9B:     End If
  loc_00409AA2:     GoTo loc_00409925
  loc_00409AA7:   End If
  loc_00409AB7:   global_68 = var_24
  loc_00409ABD: End If
  loc_00409ADE: var_FC = frmConfigura.txtNm_Server
  loc_00409AFA: var_FC.Text = global_52
  loc_00409B02: var_100 = var_FC
  loc_00409B6B: var_FC = frmConfigura.txtNm_Database
  loc_00409B87: var_FC.Text = global_56
  loc_00409B8F: var_100 = var_FC
  loc_00409BF8: var_100 = frmConfigura.txtUsuario
  loc_00409C24: var_30 = frmConfigura.CRIPTO(global_60, 10)
  loc_00409C2A: var_FC = var_30
  loc_00409C79: var_100.Text = var_30
  loc_00409C81: var_104 = var_100
  loc_00409CFC: var_100 = frmConfigura.txtSenha
  loc_00409D28: var_30 = frmConfigura.CRIPTO(global_64, 10)
  loc_00409D2E: var_FC = var_30
  loc_00409D7D: var_100.Text = var_30
  loc_00409D85: var_104 = var_100
  loc_00409E00: var_FC = frmConfigura.txtEMailFromName
  loc_00409E78: var_FC.Text = GetSetting(var_2C, "EMail", "FromName", global_004046B8)
  loc_00409E80: var_100 = var_FC
  loc_00409EF2: var_FC = frmConfigura.txtEMailFromAddress
  loc_00409F6A: var_FC.Text = GetSetting(var_2C, "EMail", "FromAddress", global_004046B8)
  loc_00409F72: var_100 = var_FC
  loc_00409FE4: var_FC = frmConfigura.txtEMailRemoteHost
  loc_0040A05C: var_FC.Text = GetSetting(var_2C, "EMail", "RemoteHost", global_004046B8)
  loc_0040A064: var_100 = var_FC
  loc_0040A0D6: var_FC = frmConfigura.txtHTM
  loc_0040A14E: var_FC.Text = GetSetting(var_2C, "EMail", "HTM", global_004046B8)
  loc_0040A156: var_100 = var_FC
  loc_0040A1C8: var_FC = frmConfigura.txt
  loc_0040A240: var_FC.Text = GetSetting(var_2C, "EMail", "TXT", global_004046B8)
  loc_0040A248: var_100 = var_FC
  loc_0040A2FD: var_30 = GetSetting("META.INI", "LOTO", "Cd_Cliente", 1)
  loc_0040A30D: global_88 = CInt(var_AC)
  loc_0040A31A: GoTo loc_0040A51C
  loc_0040A31F: ' Referenced from: 00408BEE
  loc_0040A32E: var_34 = "RecuperaRegistro"
  loc_0040A37B: If Proc_1_0_40B5D0("frmConfigura") <> 3 Then
  loc_0040A384:   If var_174 = 4 Then GoTo loc_0040A4FC
  loc_0040A391:   If var_174 = 5 Then GoTo loc_0040A50D
  loc_0040A397:   GoTo loc_0040A51C
  loc_0040A3A1: Else
  loc_0040A3A8:   var_80C8 = Err
  loc_0040A3F7:   var_80CC = Err
  loc_0040A408:   var_FC = Err
  loc_0040A424:   var_F8 = Err.Number
  loc_0040A429:   var_100 = var_F8
  loc_0040A48B:   Err = var_F8
  loc_0040A490:   var_108 = Err
  loc_0040A4FA:   GoTo loc_0040A51C
  loc_0040A505:   var_80D0 = Resume(-2)
  loc_0040A50B:   GoTo loc_0040A51C
  loc_0040A516:   var_80D4 = Resume(-1)
  loc_0040A51C: End If
  loc_0040A51C: ' Referenced from: 0040A4FA
  loc_0040A51C: ' Referenced from: 0040A50B
  loc_0040A51C: Exit Sub
  loc_0040A527: GoTo loc_0040A57D
  loc_0040A57C: Exit Sub
  loc_0040A57D: ' Referenced from: 0040A527
End Sub

Private Sub Proc_0_6_40B130
  loc_0040B1DE: ReDim var_24(0 To 19)
  loc_0040B20E: var_24 = "Nm_Server"
  loc_0040B220: var_3C = global_52
  loc_0040B268: var_24 = "Nm_Database"
  loc_0040B270: var_5C = global_56
  loc_0040B2B3: var_24 = "User"
  loc_0040B2C0: var_7C = global_60
  loc_0040B30D: var_24 = "Password"
  loc_0040B317: var_9C = global_64
  loc_0040B366: var_24 = "StrConexao"
  loc_0040B36E: var_BC = global_68
  loc_0040B3C3: var_24 = "AbreDialogoImpressao"
  loc_0040B3D0: var_DC = global_72
  loc_0040B420: var_24 = "ImprimeNotaAbaixoColorida"
  loc_0040B42A: var_FC = global_76
  loc_0040B47D: var_24 = "PathFotos"
  loc_0040B485: var_11C = global_80
  loc_0040B4DA: var_24 = "LayOutPlano"
  loc_0040B4E7: var_13C = global_84
  loc_0040B53F: var_15C = global_88
  loc_0040B58E: global_0040E038 = Array("Cd_Cliente")
  loc_0040B599: GoTo loc_0040B5B1
  loc_0040B5B0: Exit Sub
  loc_0040B5B1: ' Referenced from: 0040B599
End Sub
