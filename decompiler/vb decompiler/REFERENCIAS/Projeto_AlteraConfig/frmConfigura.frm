VERSION 5.00
Begin VB.Form frmConfigura 'Offset: 00001E16
  Caption = "Altera Configura��es"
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
      Caption = "Endere�o de Email"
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
    Caption = "Conex�o"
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
      Caption = "Usu�rio"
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

'VA: 4051F8
Private Declare Function MAPIResolveName Lib "mapi32" Alias "BMAPIResolveName" (ByVal Session As Long, ByVal UIParam As Long, ByVal UserName$, ByVal Flags As Long, ByVal Reserved As Long, Recipient As MapiRecip) As Long
'VA: 4051AC
Private Declare Function MAPIDetails Lib "mapi32" Alias "BMAPIDetails" (ByVal Session As Long, ByVal UIParam As Long, Recipient As MapiRecip, ByVal Flags As Long, ByVal Reserved As Long) As Long
'VA: 405160
Private Declare Function BMAPIGetAddress Lib "mapi32" (ByVal lInfo As Long, ByVal nRecipients As Long, Recipients() As MapiRecip) As Long
'VA: 405118
Private Declare Function BMAPIAddress Lib "mapi32" (lInfo As Long, ByVal Session As Long, ByVal UIParam As Long, Caption$, ByVal nEditFields As Long, Label$, nRecipients As Long, Recip() As MapiRecip, ByVal Flags As Long, ByVal Reserved As Long) As Long
'VA: 4050D0
Private Declare Function MAPISaveMail Lib "mapi32" Alias "BMAPISaveMail" (ByVal Session As Long, ByVal UIParam As Long, Message As MAPIMessage, Recipient() As MapiRecip, File() As MapiFile, ByVal Flags As Long, ByVal Reserved As Long, MsgID$) As Long
'VA: 405088
Private Declare Function MAPISendMail Lib "mapi32" Alias "BMAPISendMail" (ByVal Session As Long, ByVal UIParam As Long, Message As MAPIMessage, Recipient() As MapiRecip, File() As MapiFile, ByVal Flags As Long, ByVal Reserved As Long) As Long
'VA: 405040
Private Declare Function MAPIDeleteMail Lib "mapi32" (ByVal Session As Long, ByVal UIParam As Long, ByVal MsgID$, ByVal Flags As Long, ByVal Reserved As Long) As Long
'VA: 404FF8
Private Declare Function MAPISendDocuments Lib "mapi32" (ByVal UIParam As Long, ByVal DelimStr$, ByVal FilePaths$, ByVal FileNames$, ByVal Reserved As Long) As Long
'VA: 404FAC
Private Declare Function MAPIFindNext Lib "mapi32" Alias "BMAPIFindNext" (ByVal Session As Long, ByVal UIParam As Long, MsgType$, SeedMsgID$, ByVal Flag As Long, ByVal Reserved As Long, MsgID$) As Long
'VA: 404F64
Private Declare Function BMAPIGetReadMail Lib "mapi32" (ByVal lMsg As Long, Message As MAPIMessage, Recip() As MapiRecip, File() As MapiFile, Originator As MapiRecip) As Long
'VA: 404F18
Private Declare Function BMAPIReadMail Lib "mapi32" (lMsg As Long, nRecipients As Long, nFiles As Long, ByVal Session As Long, ByVal UIParam As Long, MessageID$, ByVal Flag As Long, ByVal Reserved As Long) As Long
'VA: 404ED0
Private Declare Function MAPILogoff Lib "mapi32" (ByVal Session As Long, ByVal UIParam As Long, ByVal Flags As Long, ByVal Reserved As Long) As Long
'VA: 404E8C
Private Declare Function MAPILogon Lib "mapi32" (ByVal UIParam As Long, ByVal User$, ByVal Password$, ByVal Flags As Long, ByVal Reserved As Long, Session As Long) As Long
'VA: 404E38
Private Declare Function GetPrivateProfileInt Lib "kernel32" Alias "GetPrivateProfileIntA" (ByVal lpApplicationName As String, ByVal lpKeyName As String, ByVal nDefault As Long, ByVal lpFileName As String) As Long
'VA: 404488
Private Declare Function GetComputerName Lib "kernel32" Alias "GetComputerNameA" (ByVal lpBuffer As String, nSize As Long) As Long


Private Sub optLoto_Click() '40AB30
  loc_0040AB30: 55                    push ebp
  loc_0040AB31: 8BEC                  mov ebp, esp
  loc_0040AB33: 83EC18                sub esp, 00000018h
  loc_0040AB36: 68B61A4000            push 00401AB6h ; __vbaExceptHandler
  loc_0040AB3B: 64A100000000          mov eax, fs:[00000000h]
  loc_0040AB41: 50                    push eax
  loc_0040AB42: 64892500000000        mov fs:[00000000h], esp
  loc_0040AB49: B8C8000000            mov eax, 000000C8h
  loc_0040AB4E: E85D6FFFFF            call 00401AB0h ; __vbaChkstk
  loc_0040AB53: 53                    push ebx
  loc_0040AB54: 56                    push esi
  loc_0040AB55: 57                    push edi
  loc_0040AB56: 8965E8                mov var_18, esp
  loc_0040AB59: C745EC70184000        mov var_14, 00401870h
  loc_0040AB60: 8B4508                mov eax, arg_8
  loc_0040AB63: 83E001                and eax, 00000001h
  loc_0040AB66: 8945F0                mov var_10, eax
  loc_0040AB69: 8B4D08                mov ecx, arg_8
  loc_0040AB6C: 83E1FE                and ecx, FFFFFFFEh
  loc_0040AB6F: 894D08                mov arg_8, ecx
  loc_0040AB72: C745F400000000        mov var_C, 00000000h
  loc_0040AB79: 8B5508                mov edx, arg_8
  loc_0040AB7C: 8B02                  mov eax, [edx]
  loc_0040AB7E: 8B4D08                mov ecx, arg_8
  loc_0040AB81: 51                    push ecx
  loc_0040AB82: FF5004                call [eax+00000004h]
  loc_0040AB85: C745FC01000000        mov var_4, 00000001h
  loc_0040AB8C: C745FC02000000        mov var_4, 00000002h
  loc_0040AB93: 6A01                  push 00000001h
  loc_0040AB95: FF1578104000          call [00401078h] ; __vbaOnError
  loc_0040AB9B: C745FC04000000        mov var_4, 00000004h
  loc_0040ABA2: 8B5508                mov edx, arg_8
  loc_0040ABA5: 8B02                  mov eax, [edx]
  loc_0040ABA7: 8B4D08                mov ecx, arg_8
  loc_0040ABAA: 51                    push ecx
  loc_0040ABAB: FF9004070000          call [eax+00000704h]
  loc_0040ABB1: E9FD010000            jmp 0040ADB3h
  loc_0040ABB6: C745FC07000000        mov var_4, 00000007h
  loc_0040ABBD: BAE4464000            mov edx, 004046E4h ; "optLoto_Click"
  loc_0040ABC2: 8D4DD8                lea ecx, var_28
  loc_0040ABC5: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040ABCB: BA243E4000            mov edx, 00403E24h ; "frmConfigura"
  loc_0040ABD0: 8D4DDC                lea ecx, var_24
  loc_0040ABD3: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040ABD9: 8D55D8                lea edx, var_28
  loc_0040ABDC: 52                    push edx
  loc_0040ABDD: 8D45DC                lea eax, var_24
  loc_0040ABE0: 50                    push eax
  loc_0040ABE1: E8EA090000            call 0040B5D0h
  loc_0040ABE6: 898538FFFFFF          mov var_C8, eax
  loc_0040ABEC: 8D4DD8                lea ecx, var_28
  loc_0040ABEF: 51                    push ecx
  loc_0040ABF0: 8D55DC                lea edx, var_24
  loc_0040ABF3: 52                    push edx
  loc_0040ABF4: 6A02                  push 00000002h
  loc_0040ABF6: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_0040ABFC: 83C40C                add esp, 0000000Ch
  loc_0040ABFF: 8B8538FFFFFF          mov eax, var_C8
  loc_0040AC05: 898520FFFFFF          mov var_E0, eax
  loc_0040AC0B: 83BD20FFFFFF03        cmp var_E0, 00000003h
  loc_0040AC12: 7424                  jz 0040AC38h
  loc_0040AC14: 83BD20FFFFFF04        cmp var_E0, 00000004h
  loc_0040AC1B: 0F8472010000          jz 0040AD93h
  loc_0040AC21: 83BD20FFFFFF05        cmp var_E0, 00000005h
  loc_0040AC28: 0F8476010000          jz 0040ADA4h
  loc_0040AC2E: E980010000            jmp 0040ADB3h
  loc_0040AC33: E97B010000            jmp 0040ADB3h
  loc_0040AC38: C745FC09000000        mov var_4, 00000009h
  loc_0040AC3F: FF157C114000          call [0040117Ch] ; rtcErrObj
  loc_0040AC45: 50                    push eax
  loc_0040AC46: 8D4DD0                lea ecx, var_30
  loc_0040AC49: 51                    push ecx
  loc_0040AC4A: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_0040AC50: 898540FFFFFF          mov var_C0, eax
  loc_0040AC56: C7459804000280        mov var_68, 80020004h
  loc_0040AC5D: C745900A000000        mov var_70, 0000000Ah
  loc_0040AC64: C745A804000280        mov var_58, 80020004h
  loc_0040AC6B: C745A00A000000        mov var_60, 0000000Ah
  loc_0040AC72: C745B804000280        mov var_48, 80020004h
  loc_0040AC79: C745B00A000000        mov var_50, 0000000Ah
  loc_0040AC80: C745C804000280        mov var_38, 80020004h
  loc_0040AC87: C745C00A000000        mov var_40, 0000000Ah
  loc_0040AC8E: FF157C114000          call [0040117Ch] ; rtcErrObj
  loc_0040AC94: 50                    push eax
  loc_0040AC95: 8D55D4                lea edx, var_2C
  loc_0040AC98: 52                    push edx
  loc_0040AC99: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_0040AC9F: 898548FFFFFF          mov var_B8, eax
  loc_0040ACA5: 8D854CFFFFFF          lea eax, var_B4
  loc_0040ACAB: 50                    push eax
  loc_0040ACAC: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0040ACB2: 8B11                  mov edx, [ecx]
  loc_0040ACB4: 8B8548FFFFFF          mov eax, var_B8
  loc_0040ACBA: 50                    push eax
  loc_0040ACBB: FF521C                call [edx+0000001Ch]
  loc_0040ACBE: DBE2                  fnclex
  loc_0040ACC0: 898544FFFFFF          mov var_BC, eax
  loc_0040ACC6: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_0040ACCD: 7D23                  jge 0040ACF2h
  loc_0040ACCF: 6A1C                  push 0000001Ch
  loc_0040ACD1: 68B8444000            push 004044B8h
  loc_0040ACD6: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0040ACDC: 51                    push ecx
  loc_0040ACDD: 8B9544FFFFFF          mov edx, var_BC
  loc_0040ACE3: 52                    push edx
  loc_0040ACE4: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040ACEA: 89851CFFFFFF          mov var_E4, eax
  loc_0040ACF0: EB0A                  jmp 0040ACFCh
  loc_0040ACF2: C7851CFFFFFF00000000  mov var_E4, 00000000h
  loc_0040ACFC: 8D4590                lea eax, var_70
  loc_0040ACFF: 50                    push eax
  loc_0040AD00: 8D4DA0                lea ecx, var_60
  loc_0040AD03: 51                    push ecx
  loc_0040AD04: 8D55B0                lea edx, var_50
  loc_0040AD07: 52                    push edx
  loc_0040AD08: 8D45C0                lea eax, var_40
  loc_0040AD0B: 50                    push eax
  loc_0040AD0C: 8B8D4CFFFFFF          mov ecx, var_B4
  loc_0040AD12: 51                    push ecx
  loc_0040AD13: 8B9540FFFFFF          mov edx, var_C0
  loc_0040AD19: 8B02                  mov eax, [edx]
  loc_0040AD1B: 8B8D40FFFFFF          mov ecx, var_C0
  loc_0040AD21: 51                    push ecx
  loc_0040AD22: FF5044                call [eax+00000044h]
  loc_0040AD25: DBE2                  fnclex
  loc_0040AD27: 89853CFFFFFF          mov var_C4, eax
  loc_0040AD2D: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0040AD34: 7D23                  jge 0040AD59h
  loc_0040AD36: 6A44                  push 00000044h
  loc_0040AD38: 68B8444000            push 004044B8h
  loc_0040AD3D: 8B9540FFFFFF          mov edx, var_C0
  loc_0040AD43: 52                    push edx
  loc_0040AD44: 8B853CFFFFFF          mov eax, var_C4
  loc_0040AD4A: 50                    push eax
  loc_0040AD4B: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040AD51: 898518FFFFFF          mov var_E8, eax
  loc_0040AD57: EB0A                  jmp 0040AD63h
  loc_0040AD59: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_0040AD63: 8D4DD0                lea ecx, var_30
  loc_0040AD66: 51                    push ecx
  loc_0040AD67: 8D55D4                lea edx, var_2C
  loc_0040AD6A: 52                    push edx
  loc_0040AD6B: 6A02                  push 00000002h
  loc_0040AD6D: FF1534104000          call [00401034h] ; __vbaFreeObjList
  loc_0040AD73: 83C40C                add esp, 0000000Ch
  loc_0040AD76: 8D4590                lea eax, var_70
  loc_0040AD79: 50                    push eax
  loc_0040AD7A: 8D4DA0                lea ecx, var_60
  loc_0040AD7D: 51                    push ecx
  loc_0040AD7E: 8D55B0                lea edx, var_50
  loc_0040AD81: 52                    push edx
  loc_0040AD82: 8D45C0                lea eax, var_40
  loc_0040AD85: 50                    push eax
  loc_0040AD86: 6A04                  push 00000004h
  loc_0040AD88: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_0040AD8E: 83C414                add esp, 00000014h
  loc_0040AD91: EB20                  jmp 0040ADB3h
  loc_0040AD93: C745FC0B000000        mov var_4, 0000000Bh
  loc_0040AD9A: 6AFE                  push FFFFFFFEh
  loc_0040AD9C: FF1548104000          call [00401048h] ; __vbaResume
  loc_0040ADA2: EB0F                  jmp 0040ADB3h
  loc_0040ADA4: C745FC0D000000        mov var_4, 0000000Dh
  loc_0040ADAB: 6AFF                  push FFFFFFFFh
  loc_0040ADAD: FF1548104000          call [00401048h] ; __vbaResume
  loc_0040ADB3: FF1574104000          call [00401074h] ; __vbaExitProc
  loc_0040ADB9: 6803AE4000            push 0040AE03h ; "䖋謈謈ࡕｒࡑ䖋诰襤" & Chr(13)
  loc_0040ADBE: EB42                  jmp 0040AE02h
  loc_0040ADC0: 8D4DD8                lea ecx, var_28
  loc_0040ADC3: 51                    push ecx
  loc_0040ADC4: 8D55DC                lea edx, var_24
  loc_0040ADC7: 52                    push edx
  loc_0040ADC8: 6A02                  push 00000002h
  loc_0040ADCA: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_0040ADD0: 83C40C                add esp, 0000000Ch
  loc_0040ADD3: 8D45D0                lea eax, var_30
  loc_0040ADD6: 50                    push eax
  loc_0040ADD7: 8D4DD4                lea ecx, var_2C
  loc_0040ADDA: 51                    push ecx
  loc_0040ADDB: 6A02                  push 00000002h
  loc_0040ADDD: FF1534104000          call [00401034h] ; __vbaFreeObjList
  loc_0040ADE3: 83C40C                add esp, 0000000Ch
  loc_0040ADE6: 8D5590                lea edx, var_70
  loc_0040ADE9: 52                    push edx
  loc_0040ADEA: 8D45A0                lea eax, var_60
  loc_0040ADED: 50                    push eax
  loc_0040ADEE: 8D4DB0                lea ecx, var_50
  loc_0040ADF1: 51                    push ecx
  loc_0040ADF2: 8D55C0                lea edx, var_40
  loc_0040ADF5: 52                    push edx
  loc_0040ADF6: 6A04                  push 00000004h
  loc_0040ADF8: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_0040ADFE: 83C414                add esp, 00000014h
  loc_0040AE01: C3                    ret
  loc_0040AE02: C3                    ret
  loc_0040AE03: 8B4508                mov eax, arg_8
  loc_0040AE06: 8B08                  mov ecx, [eax]
  loc_0040AE08: 8B5508                mov edx, arg_8
  loc_0040AE0B: 52                    push edx
  loc_0040AE0C: FF5108                call [ecx+00000008h]
  loc_0040AE0F: 8B45F0                mov eax, var_10
  loc_0040AE12: 8B4DE0                mov ecx, var_20
  loc_0040AE15: 64890D00000000        mov fs:[00000000h], ecx
  loc_0040AE1C: 5F                    pop edi
  loc_0040AE1D: 5E                    pop esi
  loc_0040AE1E: 5B                    pop ebx
  loc_0040AE1F: 8BE5                  mov esp, ebp
  loc_0040AE21: 5D                    pop ebp
  loc_0040AE22: C20400                retn 0004h
End Sub

Private Sub Form_Load() '408430
  loc_00408430: 55                    push ebp
  loc_00408431: 8BEC                  mov ebp, esp
  loc_00408433: 83EC18                sub esp, 00000018h
  loc_00408436: 68B61A4000            push 00401AB6h ; __vbaExceptHandler
  loc_0040843B: 64A100000000          mov eax, fs:[00000000h]
  loc_00408441: 50                    push eax
  loc_00408442: 64892500000000        mov fs:[00000000h], esp
  loc_00408449: B840010000            mov eax, 00000140h
  loc_0040844E: E85D96FFFF            call 00401AB0h ; __vbaChkstk
  loc_00408453: 53                    push ebx
  loc_00408454: 56                    push esi
  loc_00408455: 57                    push edi
  loc_00408456: 8965E8                mov var_18, esp
  loc_00408459: C745EC10144000        mov var_14, 00401410h
  loc_00408460: 8B4508                mov eax, arg_8
  loc_00408463: 83E001                and eax, 00000001h
  loc_00408466: 8945F0                mov var_10, eax
  loc_00408469: 8B4D08                mov ecx, arg_8
  loc_0040846C: 83E1FE                and ecx, FFFFFFFEh
  loc_0040846F: 894D08                mov arg_8, ecx
  loc_00408472: C745F400000000        mov var_C, 00000000h
  loc_00408479: 8B5508                mov edx, arg_8
  loc_0040847C: 8B02                  mov eax, [edx]
  loc_0040847E: 8B4D08                mov ecx, arg_8
  loc_00408481: 51                    push ecx
  loc_00408482: FF5004                call [eax+00000004h]
  loc_00408485: C745FC01000000        mov var_4, 00000001h
  loc_0040848C: C745FC02000000        mov var_4, 00000002h
  loc_00408493: 6A01                  push 00000001h
  loc_00408495: FF1578104000          call [00401078h] ; __vbaOnError
  loc_0040849B: C745FC04000000        mov var_4, 00000004h
  loc_004084A2: 833DCCE3400000        cmp [0040E3CCh], 00000000h
  loc_004084A9: 751C                  jnz 004084C7h
  loc_004084AB: 68CCE34000            push 0040E3CCh
  loc_004084B0: 6834454000            push 00404534h
  loc_004084B5: FF1554114000          call [00401154h] ; __vbaNew2
  loc_004084BB: C785D0FEFFFFCCE34000  mov var_130, 0040E3CCh
  loc_004084C5: EB0A                  jmp 004084D1h
  loc_004084C7: C785D0FEFFFFCCE34000  mov var_130, 0040E3CCh
  loc_004084D1: 8B95D0FEFFFF          mov edx, var_130
  loc_004084D7: 8B02                  mov eax, [edx]
  loc_004084D9: 89851CFFFFFF          mov var_E4, eax
  loc_004084DF: 8D4DB8                lea ecx, var_48
  loc_004084E2: 51                    push ecx
  loc_004084E3: 8B951CFFFFFF          mov edx, var_E4
  loc_004084E9: 8B02                  mov eax, [edx]
  loc_004084EB: 8B8D1CFFFFFF          mov ecx, var_E4
  loc_004084F1: 51                    push ecx
  loc_004084F2: FF5014                call [eax+00000014h]
  loc_004084F5: DBE2                  fnclex
  loc_004084F7: 898518FFFFFF          mov var_E8, eax
  loc_004084FD: 83BD18FFFFFF00        cmp var_E8, 00000000h
  loc_00408504: 7D23                  jge 00408529h
  loc_00408506: 6A14                  push 00000014h
  loc_00408508: 6824454000            push 00404524h
  loc_0040850D: 8B951CFFFFFF          mov edx, var_E4
  loc_00408513: 52                    push edx
  loc_00408514: 8B8518FFFFFF          mov eax, var_E8
  loc_0040851A: 50                    push eax
  loc_0040851B: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00408521: 8985CCFEFFFF          mov var_134, eax
  loc_00408527: EB0A                  jmp 00408533h
  loc_00408529: C785CCFEFFFF00000000  mov var_134, 00000000h
  loc_00408533: 8B4DB8                mov ecx, var_48
  loc_00408536: 898D14FFFFFF          mov var_EC, ecx
  loc_0040853C: 8D952CFFFFFF          lea edx, var_D4
  loc_00408542: 52                    push edx
  loc_00408543: 8B8514FFFFFF          mov eax, var_EC
  loc_00408549: 8B08                  mov ecx, [eax]
  loc_0040854B: 8B9514FFFFFF          mov edx, var_EC
  loc_00408551: 52                    push edx
  loc_00408552: FF91B8000000          call [ecx+000000B8h]
  loc_00408558: DBE2                  fnclex
  loc_0040855A: 898510FFFFFF          mov var_F0, eax
  loc_00408560: 83BD10FFFFFF00        cmp var_F0, 00000000h
  loc_00408567: 7D26                  jge 0040858Fh
  loc_00408569: 68B8000000            push 000000B8h
  loc_0040856E: 6844454000            push 00404544h
  loc_00408573: 8B8514FFFFFF          mov eax, var_EC
  loc_00408579: 50                    push eax
  loc_0040857A: 8B8D10FFFFFF          mov ecx, var_F0
  loc_00408580: 51                    push ecx
  loc_00408581: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00408587: 8985C8FEFFFF          mov var_138, eax
  loc_0040858D: EB0A                  jmp 00408599h
  loc_0040858F: C785C8FEFFFF00000000  mov var_138, 00000000h
  loc_00408599: 833DCCE3400000        cmp [0040E3CCh], 00000000h
  loc_004085A0: 751C                  jnz 004085BEh
  loc_004085A2: 68CCE34000            push 0040E3CCh
  loc_004085A7: 6834454000            push 00404534h
  loc_004085AC: FF1554114000          call [00401154h] ; __vbaNew2
  loc_004085B2: C785C4FEFFFFCCE34000  mov var_13C, 0040E3CCh
  loc_004085BC: EB0A                  jmp 004085C8h
  loc_004085BE: C785C4FEFFFFCCE34000  mov var_13C, 0040E3CCh
  loc_004085C8: 8B95C4FEFFFF          mov edx, var_13C
  loc_004085CE: 8B02                  mov eax, [edx]
  loc_004085D0: 89850CFFFFFF          mov var_F4, eax
  loc_004085D6: 8D4DB4                lea ecx, var_4C
  loc_004085D9: 51                    push ecx
  loc_004085DA: 8B950CFFFFFF          mov edx, var_F4
  loc_004085E0: 8B02                  mov eax, [edx]
  loc_004085E2: 8B8D0CFFFFFF          mov ecx, var_F4
  loc_004085E8: 51                    push ecx
  loc_004085E9: FF5014                call [eax+00000014h]
  loc_004085EC: DBE2                  fnclex
  loc_004085EE: 898508FFFFFF          mov var_F8, eax
  loc_004085F4: 83BD08FFFFFF00        cmp var_F8, 00000000h
  loc_004085FB: 7D23                  jge 00408620h
  loc_004085FD: 6A14                  push 00000014h
  loc_004085FF: 6824454000            push 00404524h
  loc_00408604: 8B950CFFFFFF          mov edx, var_F4
  loc_0040860A: 52                    push edx
  loc_0040860B: 8B8508FFFFFF          mov eax, var_F8
  loc_00408611: 50                    push eax
  loc_00408612: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00408618: 8985C0FEFFFF          mov var_140, eax
  loc_0040861E: EB0A                  jmp 0040862Ah
  loc_00408620: C785C0FEFFFF00000000  mov var_140, 00000000h
  loc_0040862A: 8B4DB4                mov ecx, var_4C
  loc_0040862D: 898D04FFFFFF          mov var_FC, ecx
  loc_00408633: 8D9528FFFFFF          lea edx, var_D8
  loc_00408639: 52                    push edx
  loc_0040863A: 8B8504FFFFFF          mov eax, var_FC
  loc_00408640: 8B08                  mov ecx, [eax]
  loc_00408642: 8B9504FFFFFF          mov edx, var_FC
  loc_00408648: 52                    push edx
  loc_00408649: FF91C0000000          call [ecx+000000C0h]
  loc_0040864F: DBE2                  fnclex
  loc_00408651: 898500FFFFFF          mov var_100, eax
  loc_00408657: 83BD00FFFFFF00        cmp var_100, 00000000h
  loc_0040865E: 7D26                  jge 00408686h
  loc_00408660: 68C0000000            push 000000C0h
  loc_00408665: 6844454000            push 00404544h
  loc_0040866A: 8B8504FFFFFF          mov eax, var_FC
  loc_00408670: 50                    push eax
  loc_00408671: 8B8D00FFFFFF          mov ecx, var_100
  loc_00408677: 51                    push ecx
  loc_00408678: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040867E: 8985BCFEFFFF          mov var_144, eax
  loc_00408684: EB0A                  jmp 00408690h
  loc_00408686: C785BCFEFFFF00000000  mov var_144, 00000000h
  loc_00408690: 833DCCE3400000        cmp [0040E3CCh], 00000000h
  loc_00408697: 751C                  jnz 004086B5h
  loc_00408699: 68CCE34000            push 0040E3CCh
  loc_0040869E: 6834454000            push 00404534h
  loc_004086A3: FF1554114000          call [00401154h] ; __vbaNew2
  loc_004086A9: C785B8FEFFFFCCE34000  mov var_148, 0040E3CCh
  loc_004086B3: EB0A                  jmp 004086BFh
  loc_004086B5: C785B8FEFFFFCCE34000  mov var_148, 0040E3CCh
  loc_004086BF: 8B95B8FEFFFF          mov edx, var_148
  loc_004086C5: 8B02                  mov eax, [edx]
  loc_004086C7: 8985FCFEFFFF          mov var_104, eax
  loc_004086CD: 8D4DB0                lea ecx, var_50
  loc_004086D0: 51                    push ecx
  loc_004086D1: 8B95FCFEFFFF          mov edx, var_104
  loc_004086D7: 8B02                  mov eax, [edx]
  loc_004086D9: 8B8DFCFEFFFF          mov ecx, var_104
  loc_004086DF: 51                    push ecx
  loc_004086E0: FF5014                call [eax+00000014h]
  loc_004086E3: DBE2                  fnclex
  loc_004086E5: 8985F8FEFFFF          mov var_108, eax
  loc_004086EB: 83BDF8FEFFFF00        cmp var_108, 00000000h
  loc_004086F2: 7D23                  jge 00408717h
  loc_004086F4: 6A14                  push 00000014h
  loc_004086F6: 6824454000            push 00404524h
  loc_004086FB: 8B95FCFEFFFF          mov edx, var_104
  loc_00408701: 52                    push edx
  loc_00408702: 8B85F8FEFFFF          mov eax, var_108
  loc_00408708: 50                    push eax
  loc_00408709: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040870F: 8985B4FEFFFF          mov var_14C, eax
  loc_00408715: EB0A                  jmp 00408721h
  loc_00408717: C785B4FEFFFF00000000  mov var_14C, 00000000h
  loc_00408721: 8B4DB0                mov ecx, var_50
  loc_00408724: 898DF4FEFFFF          mov var_10C, ecx
  loc_0040872A: 8D9524FFFFFF          lea edx, var_DC
  loc_00408730: 52                    push edx
  loc_00408731: 8B85F4FEFFFF          mov eax, var_10C
  loc_00408737: 8B08                  mov ecx, [eax]
  loc_00408739: 8B95F4FEFFFF          mov edx, var_10C
  loc_0040873F: 52                    push edx
  loc_00408740: FF91C8000000          call [ecx+000000C8h]
  loc_00408746: DBE2                  fnclex
  loc_00408748: 8985F0FEFFFF          mov var_110, eax
  loc_0040874E: 83BDF0FEFFFF00        cmp var_110, 00000000h
  loc_00408755: 7D26                  jge 0040877Dh
  loc_00408757: 68C8000000            push 000000C8h
  loc_0040875C: 6844454000            push 00404544h
  loc_00408761: 8B85F4FEFFFF          mov eax, var_10C
  loc_00408767: 50                    push eax
  loc_00408768: 8B8DF0FEFFFF          mov ecx, var_110
  loc_0040876E: 51                    push ecx
  loc_0040876F: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00408775: 8985B0FEFFFF          mov var_150, eax
  loc_0040877B: EB0A                  jmp 00408787h
  loc_0040877D: C785B0FEFFFF00000000  mov var_150, 00000000h
  loc_00408787: 68E4444000            push 004044E4h ; "Altera Configurações ("
  loc_0040878C: 668B952CFFFFFF        mov dx, var_D4
  loc_00408793: 52                    push edx
  loc_00408794: FF1508104000          call [00401008h] ; __vbaStrI2
  loc_0040879A: 8BD0                  mov edx, eax
  loc_0040879C: 8D4DDC                lea ecx, var_24
  loc_0040879F: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_004087A5: 50                    push eax
  loc_004087A6: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_004087AC: 8BD0                  mov edx, eax
  loc_004087AE: 8D4DD8                lea ecx, var_28
  loc_004087B1: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_004087B7: 50                    push eax
  loc_004087B8: 6858454000            push 00404558h ; "."
  loc_004087BD: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_004087C3: 8BD0                  mov edx, eax
  loc_004087C5: 8D4DD4                lea ecx, var_2C
  loc_004087C8: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_004087CE: 50                    push eax
  loc_004087CF: 668B8528FFFFFF        mov ax, var_D8
  loc_004087D6: 50                    push eax
  loc_004087D7: FF1508104000          call [00401008h] ; __vbaStrI2
  loc_004087DD: 8BD0                  mov edx, eax
  loc_004087DF: 8D4DD0                lea ecx, var_30
  loc_004087E2: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_004087E8: 50                    push eax
  loc_004087E9: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_004087EF: 8BD0                  mov edx, eax
  loc_004087F1: 8D4DCC                lea ecx, var_34
  loc_004087F4: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_004087FA: 50                    push eax
  loc_004087FB: 6858454000            push 00404558h ; "."
  loc_00408800: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_00408806: 8BD0                  mov edx, eax
  loc_00408808: 8D4DC8                lea ecx, var_38
  loc_0040880B: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_00408811: 50                    push eax
  loc_00408812: 668B8D24FFFFFF        mov cx, var_DC
  loc_00408819: 51                    push ecx
  loc_0040881A: FF1508104000          call [00401008h] ; __vbaStrI2
  loc_00408820: 8BD0                  mov edx, eax
  loc_00408822: 8D4DC4                lea ecx, var_3C
  loc_00408825: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040882B: 50                    push eax
  loc_0040882C: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_00408832: 8BD0                  mov edx, eax
  loc_00408834: 8D4DC0                lea ecx, var_40
  loc_00408837: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040883D: 50                    push eax
  loc_0040883E: 6860454000            push 00404560h
  loc_00408843: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_00408849: 8BD0                  mov edx, eax
  loc_0040884B: 8D4DBC                lea ecx, var_44
  loc_0040884E: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_00408854: 50                    push eax
  loc_00408855: 8B5508                mov edx, arg_8
  loc_00408858: 8B02                  mov eax, [edx]
  loc_0040885A: 8B4D08                mov ecx, arg_8
  loc_0040885D: 51                    push ecx
  loc_0040885E: FF5054                call [eax+00000054h]
  loc_00408861: DBE2                  fnclex
  loc_00408863: 8985ECFEFFFF          mov var_114, eax
  loc_00408869: 83BDECFEFFFF00        cmp var_114, 00000000h
  loc_00408870: 7D20                  jge 00408892h
  loc_00408872: 6A54                  push 00000054h
  loc_00408874: 68483E4000            push 00403E48h ; "늱հ껙䲱ꊊ琹ῖ㿛䛸苐䝣늧쑦娗먹潾뷃᫈䢗溊㤮ꋯ㤡൭蠭棓䋩ᢤ㠧�麊仚㎭暙ᇏಷꨀ怀鏓慌敢㍬"
  loc_00408879: 8B5508                mov edx, arg_8
  loc_0040887C: 52                    push edx
  loc_0040887D: 8B85ECFEFFFF          mov eax, var_114
  loc_00408883: 50                    push eax
  loc_00408884: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040888A: 8985ACFEFFFF          mov var_154, eax
  loc_00408890: EB0A                  jmp 0040889Ch
  loc_00408892: C785ACFEFFFF00000000  mov var_154, 00000000h
  loc_0040889C: 8D4DBC                lea ecx, var_44
  loc_0040889F: 51                    push ecx
  loc_004088A0: 8D55C0                lea edx, var_40
  loc_004088A3: 52                    push edx
  loc_004088A4: 8D45C4                lea eax, var_3C
  loc_004088A7: 50                    push eax
  loc_004088A8: 8D4DC8                lea ecx, var_38
  loc_004088AB: 51                    push ecx
  loc_004088AC: 8D55CC                lea edx, var_34
  loc_004088AF: 52                    push edx
  loc_004088B0: 8D45D0                lea eax, var_30
  loc_004088B3: 50                    push eax
  loc_004088B4: 8D4DD4                lea ecx, var_2C
  loc_004088B7: 51                    push ecx
  loc_004088B8: 8D55D8                lea edx, var_28
  loc_004088BB: 52                    push edx
  loc_004088BC: 8D45DC                lea eax, var_24
  loc_004088BF: 50                    push eax
  loc_004088C0: 6A09                  push 00000009h
  loc_004088C2: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_004088C8: 83C428                add esp, 00000028h
  loc_004088CB: 8D4DB0                lea ecx, var_50
  loc_004088CE: 51                    push ecx
  loc_004088CF: 8D55B4                lea edx, var_4C
  loc_004088D2: 52                    push edx
  loc_004088D3: 8D45B8                lea eax, var_48
  loc_004088D6: 50                    push eax
  loc_004088D7: 6A03                  push 00000003h
  loc_004088D9: FF1534104000          call [00401034h] ; __vbaFreeObjList
  loc_004088DF: 83C410                add esp, 00000010h
  loc_004088E2: C745FC06000000        mov var_4, 00000006h
  loc_004088E9: 8B4D08                mov ecx, arg_8
  loc_004088EC: 8B11                  mov edx, [ecx]
  loc_004088EE: 8B4508                mov eax, arg_8
  loc_004088F1: 50                    push eax
  loc_004088F2: FF9204070000          call [edx+00000704h]
  loc_004088F8: E909020000            jmp 00408B06h
  loc_004088FD: C745FC09000000        mov var_4, 00000009h
  loc_00408904: BACC444000            mov edx, 004044CCh ; "Form_Load"
  loc_00408909: 8D4DD8                lea ecx, var_28
  loc_0040890C: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_00408912: BA243E4000            mov edx, 00403E24h ; "frmConfigura"
  loc_00408917: 8D4DDC                lea ecx, var_24
  loc_0040891A: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_00408920: 8D4DD8                lea ecx, var_28
  loc_00408923: 51                    push ecx
  loc_00408924: 8D55DC                lea edx, var_24
  loc_00408927: 52                    push edx
  loc_00408928: E8A32C0000            call 0040B5D0h
  loc_0040892D: 8985E8FEFFFF          mov var_118, eax
  loc_00408933: 8D45D8                lea eax, var_28
  loc_00408936: 50                    push eax
  loc_00408937: 8D4DDC                lea ecx, var_24
  loc_0040893A: 51                    push ecx
  loc_0040893B: 6A02                  push 00000002h
  loc_0040893D: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_00408943: 83C40C                add esp, 0000000Ch
  loc_00408946: 8B95E8FEFFFF          mov edx, var_118
  loc_0040894C: 8995A8FEFFFF          mov var_158, edx
  loc_00408952: 83BDA8FEFFFF03        cmp var_158, 00000003h
  loc_00408959: 7424                  jz 0040897Fh
  loc_0040895B: 83BDA8FEFFFF04        cmp var_158, 00000004h
  loc_00408962: 0F847E010000          jz 00408AE6h
  loc_00408968: 83BDA8FEFFFF05        cmp var_158, 00000005h
  loc_0040896F: 0F8482010000          jz 00408AF7h
  loc_00408975: E98C010000            jmp 00408B06h
  loc_0040897A: E987010000            jmp 00408B06h
  loc_0040897F: C745FC0B000000        mov var_4, 0000000Bh
  loc_00408986: FF157C114000          call [0040117Ch] ; rtcErrObj
  loc_0040898C: 50                    push eax
  loc_0040898D: 8D45B4                lea eax, var_4C
  loc_00408990: 50                    push eax
  loc_00408991: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_00408997: 898514FFFFFF          mov var_EC, eax
  loc_0040899D: C78578FFFFFF04000280  mov var_88, 80020004h
  loc_004089A7: C78570FFFFFF0A000000  mov var_90, 0000000Ah
  loc_004089B1: C7458804000280        mov var_78, 80020004h
  loc_004089B8: C745800A000000        mov var_80, 0000000Ah
  loc_004089BF: C7459804000280        mov var_68, 80020004h
  loc_004089C6: C745900A000000        mov var_70, 0000000Ah
  loc_004089CD: C745A804000280        mov var_58, 80020004h
  loc_004089D4: C745A00A000000        mov var_60, 0000000Ah
  loc_004089DB: FF157C114000          call [0040117Ch] ; rtcErrObj
  loc_004089E1: 50                    push eax
  loc_004089E2: 8D4DB8                lea ecx, var_48
  loc_004089E5: 51                    push ecx
  loc_004089E6: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_004089EC: 89851CFFFFFF          mov var_E4, eax
  loc_004089F2: 8D9520FFFFFF          lea edx, var_E0
  loc_004089F8: 52                    push edx
  loc_004089F9: 8B851CFFFFFF          mov eax, var_E4
  loc_004089FF: 8B08                  mov ecx, [eax]
  loc_00408A01: 8B951CFFFFFF          mov edx, var_E4
  loc_00408A07: 52                    push edx
  loc_00408A08: FF511C                call [ecx+0000001Ch]
  loc_00408A0B: DBE2                  fnclex
  loc_00408A0D: 898518FFFFFF          mov var_E8, eax
  loc_00408A13: 83BD18FFFFFF00        cmp var_E8, 00000000h
  loc_00408A1A: 7D23                  jge 00408A3Fh
  loc_00408A1C: 6A1C                  push 0000001Ch
  loc_00408A1E: 68B8444000            push 004044B8h
  loc_00408A23: 8B851CFFFFFF          mov eax, var_E4
  loc_00408A29: 50                    push eax
  loc_00408A2A: 8B8D18FFFFFF          mov ecx, var_E8
  loc_00408A30: 51                    push ecx
  loc_00408A31: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00408A37: 8985A4FEFFFF          mov var_15C, eax
  loc_00408A3D: EB0A                  jmp 00408A49h
  loc_00408A3F: C785A4FEFFFF00000000  mov var_15C, 00000000h
  loc_00408A49: 8D9570FFFFFF          lea edx, var_90
  loc_00408A4F: 52                    push edx
  loc_00408A50: 8D4580                lea eax, var_80
  loc_00408A53: 50                    push eax
  loc_00408A54: 8D4D90                lea ecx, var_70
  loc_00408A57: 51                    push ecx
  loc_00408A58: 8D55A0                lea edx, var_60
  loc_00408A5B: 52                    push edx
  loc_00408A5C: 8B8520FFFFFF          mov eax, var_E0
  loc_00408A62: 50                    push eax
  loc_00408A63: 8B8D14FFFFFF          mov ecx, var_EC
  loc_00408A69: 8B11                  mov edx, [ecx]
  loc_00408A6B: 8B8514FFFFFF          mov eax, var_EC
  loc_00408A71: 50                    push eax
  loc_00408A72: FF5244                call [edx+00000044h]
  loc_00408A75: DBE2                  fnclex
  loc_00408A77: 898510FFFFFF          mov var_F0, eax
  loc_00408A7D: 83BD10FFFFFF00        cmp var_F0, 00000000h
  loc_00408A84: 7D23                  jge 00408AA9h
  loc_00408A86: 6A44                  push 00000044h
  loc_00408A88: 68B8444000            push 004044B8h
  loc_00408A8D: 8B8D14FFFFFF          mov ecx, var_EC
  loc_00408A93: 51                    push ecx
  loc_00408A94: 8B9510FFFFFF          mov edx, var_F0
  loc_00408A9A: 52                    push edx
  loc_00408A9B: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00408AA1: 8985A0FEFFFF          mov var_160, eax
  loc_00408AA7: EB0A                  jmp 00408AB3h
  loc_00408AA9: C785A0FEFFFF00000000  mov var_160, 00000000h
  loc_00408AB3: 8D45B4                lea eax, var_4C
  loc_00408AB6: 50                    push eax
  loc_00408AB7: 8D4DB8                lea ecx, var_48
  loc_00408ABA: 51                    push ecx
  loc_00408ABB: 6A02                  push 00000002h
  loc_00408ABD: FF1534104000          call [00401034h] ; __vbaFreeObjList
  loc_00408AC3: 83C40C                add esp, 0000000Ch
  loc_00408AC6: 8D9570FFFFFF          lea edx, var_90
  loc_00408ACC: 52                    push edx
  loc_00408ACD: 8D4580                lea eax, var_80
  loc_00408AD0: 50                    push eax
  loc_00408AD1: 8D4D90                lea ecx, var_70
  loc_00408AD4: 51                    push ecx
  loc_00408AD5: 8D55A0                lea edx, var_60
  loc_00408AD8: 52                    push edx
  loc_00408AD9: 6A04                  push 00000004h
  loc_00408ADB: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_00408AE1: 83C414                add esp, 00000014h
  loc_00408AE4: EB20                  jmp 00408B06h
  loc_00408AE6: C745FC0D000000        mov var_4, 0000000Dh
  loc_00408AED: 6AFE                  push FFFFFFFEh
  loc_00408AEF: FF1548104000          call [00401048h] ; __vbaResume
  loc_00408AF5: EB0F                  jmp 00408B06h
  loc_00408AF7: C745FC0F000000        mov var_4, 0000000Fh
  loc_00408AFE: 6AFF                  push FFFFFFFFh
  loc_00408B00: FF1548104000          call [00401048h] ; __vbaResume
  loc_00408B06: FF1574104000          call [00401074h] ; __vbaExitProc
  loc_00408B0C: 68798B4000            push 00408B79h ; "䶋謈謑ࡅｐࡒ䖋诰襤" & Chr(13)
  loc_00408B11: EB65                  jmp 00408B78h
  loc_00408B13: 8D45BC                lea eax, var_44
  loc_00408B16: 50                    push eax
  loc_00408B17: 8D4DC0                lea ecx, var_40
  loc_00408B1A: 51                    push ecx
  loc_00408B1B: 8D55C4                lea edx, var_3C
  loc_00408B1E: 52                    push edx
  loc_00408B1F: 8D45C8                lea eax, var_38
  loc_00408B22: 50                    push eax
  loc_00408B23: 8D4DCC                lea ecx, var_34
  loc_00408B26: 51                    push ecx
  loc_00408B27: 8D55D0                lea edx, var_30
  loc_00408B2A: 52                    push edx
  loc_00408B2B: 8D45D4                lea eax, var_2C
  loc_00408B2E: 50                    push eax
  loc_00408B2F: 8D4DD8                lea ecx, var_28
  loc_00408B32: 51                    push ecx
  loc_00408B33: 8D55DC                lea edx, var_24
  loc_00408B36: 52                    push edx
  loc_00408B37: 6A09                  push 00000009h
  loc_00408B39: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_00408B3F: 83C428                add esp, 00000028h
  loc_00408B42: 8D45B0                lea eax, var_50
  loc_00408B45: 50                    push eax
  loc_00408B46: 8D4DB4                lea ecx, var_4C
  loc_00408B49: 51                    push ecx
  loc_00408B4A: 8D55B8                lea edx, var_48
  loc_00408B4D: 52                    push edx
  loc_00408B4E: 6A03                  push 00000003h
  loc_00408B50: FF1534104000          call [00401034h] ; __vbaFreeObjList
  loc_00408B56: 83C410                add esp, 00000010h
  loc_00408B59: 8D8570FFFFFF          lea eax, var_90
  loc_00408B5F: 50                    push eax
  loc_00408B60: 8D4D80                lea ecx, var_80
  loc_00408B63: 51                    push ecx
  loc_00408B64: 8D5590                lea edx, var_70
  loc_00408B67: 52                    push edx
  loc_00408B68: 8D45A0                lea eax, var_60
  loc_00408B6B: 50                    push eax
  loc_00408B6C: 6A04                  push 00000004h
  loc_00408B6E: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_00408B74: 83C414                add esp, 00000014h
  loc_00408B77: C3                    ret
  loc_00408B78: C3                    ret
  loc_00408B79: 8B4D08                mov ecx, arg_8
  loc_00408B7C: 8B11                  mov edx, [ecx]
  loc_00408B7E: 8B4508                mov eax, arg_8
  loc_00408B81: 50                    push eax
  loc_00408B82: FF5208                call [edx+00000008h]
  loc_00408B85: 8B45F0                mov eax, var_10
  loc_00408B88: 8B4DE0                mov ecx, var_20
  loc_00408B8B: 64890D00000000        mov fs:[00000000h], ecx
  loc_00408B92: 5F                    pop edi
  loc_00408B93: 5E                    pop esi
  loc_00408B94: 5B                    pop ebx
  loc_00408B95: 8BE5                  mov esp, ebp
  loc_00408B97: 5D                    pop ebp
  loc_00408B98: C20400                retn 0004h
End Sub

Private Sub optLotoMania_Click() '40AE30
  loc_0040AE30: 55                    push ebp
  loc_0040AE31: 8BEC                  mov ebp, esp
  loc_0040AE33: 83EC18                sub esp, 00000018h
  loc_0040AE36: 68B61A4000            push 00401AB6h ; __vbaExceptHandler
  loc_0040AE3B: 64A100000000          mov eax, fs:[00000000h]
  loc_0040AE41: 50                    push eax
  loc_0040AE42: 64892500000000        mov fs:[00000000h], esp
  loc_0040AE49: B8C8000000            mov eax, 000000C8h
  loc_0040AE4E: E85D6CFFFF            call 00401AB0h ; __vbaChkstk
  loc_0040AE53: 53                    push ebx
  loc_0040AE54: 56                    push esi
  loc_0040AE55: 57                    push edi
  loc_0040AE56: 8965E8                mov var_18, esp
  loc_0040AE59: C745EC10194000        mov var_14, 00401910h
  loc_0040AE60: 8B4508                mov eax, arg_8
  loc_0040AE63: 83E001                and eax, 00000001h
  loc_0040AE66: 8945F0                mov var_10, eax
  loc_0040AE69: 8B4D08                mov ecx, arg_8
  loc_0040AE6C: 83E1FE                and ecx, FFFFFFFEh
  loc_0040AE6F: 894D08                mov arg_8, ecx
  loc_0040AE72: C745F400000000        mov var_C, 00000000h
  loc_0040AE79: 8B5508                mov edx, arg_8
  loc_0040AE7C: 8B02                  mov eax, [edx]
  loc_0040AE7E: 8B4D08                mov ecx, arg_8
  loc_0040AE81: 51                    push ecx
  loc_0040AE82: FF5004                call [eax+00000004h]
  loc_0040AE85: C745FC01000000        mov var_4, 00000001h
  loc_0040AE8C: C745FC02000000        mov var_4, 00000002h
  loc_0040AE93: 6A01                  push 00000001h
  loc_0040AE95: FF1578104000          call [00401078h] ; __vbaOnError
  loc_0040AE9B: C745FC04000000        mov var_4, 00000004h
  loc_0040AEA2: 8B5508                mov edx, arg_8
  loc_0040AEA5: 8B02                  mov eax, [edx]
  loc_0040AEA7: 8B4D08                mov ecx, arg_8
  loc_0040AEAA: 51                    push ecx
  loc_0040AEAB: FF9004070000          call [eax+00000704h]
  loc_0040AEB1: E9FD010000            jmp 0040B0B3h
  loc_0040AEB6: C745FC07000000        mov var_4, 00000007h
  loc_0040AEBD: BA04474000            mov edx, 00404704h ; "optLotoMania_Click"
  loc_0040AEC2: 8D4DD8                lea ecx, var_28
  loc_0040AEC5: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040AECB: BA243E4000            mov edx, 00403E24h ; "frmConfigura"
  loc_0040AED0: 8D4DDC                lea ecx, var_24
  loc_0040AED3: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040AED9: 8D55D8                lea edx, var_28
  loc_0040AEDC: 52                    push edx
  loc_0040AEDD: 8D45DC                lea eax, var_24
  loc_0040AEE0: 50                    push eax
  loc_0040AEE1: E8EA060000            call 0040B5D0h
  loc_0040AEE6: 898538FFFFFF          mov var_C8, eax
  loc_0040AEEC: 8D4DD8                lea ecx, var_28
  loc_0040AEEF: 51                    push ecx
  loc_0040AEF0: 8D55DC                lea edx, var_24
  loc_0040AEF3: 52                    push edx
  loc_0040AEF4: 6A02                  push 00000002h
  loc_0040AEF6: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_0040AEFC: 83C40C                add esp, 0000000Ch
  loc_0040AEFF: 8B8538FFFFFF          mov eax, var_C8
  loc_0040AF05: 898520FFFFFF          mov var_E0, eax
  loc_0040AF0B: 83BD20FFFFFF03        cmp var_E0, 00000003h
  loc_0040AF12: 7424                  jz 0040AF38h
  loc_0040AF14: 83BD20FFFFFF04        cmp var_E0, 00000004h
  loc_0040AF1B: 0F8472010000          jz 0040B093h
  loc_0040AF21: 83BD20FFFFFF05        cmp var_E0, 00000005h
  loc_0040AF28: 0F8476010000          jz 0040B0A4h
  loc_0040AF2E: E980010000            jmp 0040B0B3h
  loc_0040AF33: E97B010000            jmp 0040B0B3h
  loc_0040AF38: C745FC09000000        mov var_4, 00000009h
  loc_0040AF3F: FF157C114000          call [0040117Ch] ; rtcErrObj
  loc_0040AF45: 50                    push eax
  loc_0040AF46: 8D4DD0                lea ecx, var_30
  loc_0040AF49: 51                    push ecx
  loc_0040AF4A: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_0040AF50: 898540FFFFFF          mov var_C0, eax
  loc_0040AF56: C7459804000280        mov var_68, 80020004h
  loc_0040AF5D: C745900A000000        mov var_70, 0000000Ah
  loc_0040AF64: C745A804000280        mov var_58, 80020004h
  loc_0040AF6B: C745A00A000000        mov var_60, 0000000Ah
  loc_0040AF72: C745B804000280        mov var_48, 80020004h
  loc_0040AF79: C745B00A000000        mov var_50, 0000000Ah
  loc_0040AF80: C745C804000280        mov var_38, 80020004h
  loc_0040AF87: C745C00A000000        mov var_40, 0000000Ah
  loc_0040AF8E: FF157C114000          call [0040117Ch] ; rtcErrObj
  loc_0040AF94: 50                    push eax
  loc_0040AF95: 8D55D4                lea edx, var_2C
  loc_0040AF98: 52                    push edx
  loc_0040AF99: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_0040AF9F: 898548FFFFFF          mov var_B8, eax
  loc_0040AFA5: 8D854CFFFFFF          lea eax, var_B4
  loc_0040AFAB: 50                    push eax
  loc_0040AFAC: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0040AFB2: 8B11                  mov edx, [ecx]
  loc_0040AFB4: 8B8548FFFFFF          mov eax, var_B8
  loc_0040AFBA: 50                    push eax
  loc_0040AFBB: FF521C                call [edx+0000001Ch]
  loc_0040AFBE: DBE2                  fnclex
  loc_0040AFC0: 898544FFFFFF          mov var_BC, eax
  loc_0040AFC6: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_0040AFCD: 7D23                  jge 0040AFF2h
  loc_0040AFCF: 6A1C                  push 0000001Ch
  loc_0040AFD1: 68B8444000            push 004044B8h
  loc_0040AFD6: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0040AFDC: 51                    push ecx
  loc_0040AFDD: 8B9544FFFFFF          mov edx, var_BC
  loc_0040AFE3: 52                    push edx
  loc_0040AFE4: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040AFEA: 89851CFFFFFF          mov var_E4, eax
  loc_0040AFF0: EB0A                  jmp 0040AFFCh
  loc_0040AFF2: C7851CFFFFFF00000000  mov var_E4, 00000000h
  loc_0040AFFC: 8D4590                lea eax, var_70
  loc_0040AFFF: 50                    push eax
  loc_0040B000: 8D4DA0                lea ecx, var_60
  loc_0040B003: 51                    push ecx
  loc_0040B004: 8D55B0                lea edx, var_50
  loc_0040B007: 52                    push edx
  loc_0040B008: 8D45C0                lea eax, var_40
  loc_0040B00B: 50                    push eax
  loc_0040B00C: 8B8D4CFFFFFF          mov ecx, var_B4
  loc_0040B012: 51                    push ecx
  loc_0040B013: 8B9540FFFFFF          mov edx, var_C0
  loc_0040B019: 8B02                  mov eax, [edx]
  loc_0040B01B: 8B8D40FFFFFF          mov ecx, var_C0
  loc_0040B021: 51                    push ecx
  loc_0040B022: FF5044                call [eax+00000044h]
  loc_0040B025: DBE2                  fnclex
  loc_0040B027: 89853CFFFFFF          mov var_C4, eax
  loc_0040B02D: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0040B034: 7D23                  jge 0040B059h
  loc_0040B036: 6A44                  push 00000044h
  loc_0040B038: 68B8444000            push 004044B8h
  loc_0040B03D: 8B9540FFFFFF          mov edx, var_C0
  loc_0040B043: 52                    push edx
  loc_0040B044: 8B853CFFFFFF          mov eax, var_C4
  loc_0040B04A: 50                    push eax
  loc_0040B04B: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040B051: 898518FFFFFF          mov var_E8, eax
  loc_0040B057: EB0A                  jmp 0040B063h
  loc_0040B059: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_0040B063: 8D4DD0                lea ecx, var_30
  loc_0040B066: 51                    push ecx
  loc_0040B067: 8D55D4                lea edx, var_2C
  loc_0040B06A: 52                    push edx
  loc_0040B06B: 6A02                  push 00000002h
  loc_0040B06D: FF1534104000          call [00401034h] ; __vbaFreeObjList
  loc_0040B073: 83C40C                add esp, 0000000Ch
  loc_0040B076: 8D4590                lea eax, var_70
  loc_0040B079: 50                    push eax
  loc_0040B07A: 8D4DA0                lea ecx, var_60
  loc_0040B07D: 51                    push ecx
  loc_0040B07E: 8D55B0                lea edx, var_50
  loc_0040B081: 52                    push edx
  loc_0040B082: 8D45C0                lea eax, var_40
  loc_0040B085: 50                    push eax
  loc_0040B086: 6A04                  push 00000004h
  loc_0040B088: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_0040B08E: 83C414                add esp, 00000014h
  loc_0040B091: EB20                  jmp 0040B0B3h
  loc_0040B093: C745FC0B000000        mov var_4, 0000000Bh
  loc_0040B09A: 6AFE                  push FFFFFFFEh
  loc_0040B09C: FF1548104000          call [00401048h] ; __vbaResume
  loc_0040B0A2: EB0F                  jmp 0040B0B3h
  loc_0040B0A4: C745FC0D000000        mov var_4, 0000000Dh
  loc_0040B0AB: 6AFF                  push FFFFFFFFh
  loc_0040B0AD: FF1548104000          call [00401048h] ; __vbaResume
  loc_0040B0B3: FF1574104000          call [00401074h] ; __vbaExitProc
  loc_0040B0B9: 6803B14000            push 0040B103h ; "䖋謈謈ࡕｒࡑ䖋诰襤" & Chr(13)
  loc_0040B0BE: EB42                  jmp 0040B102h
  loc_0040B0C0: 8D4DD8                lea ecx, var_28
  loc_0040B0C3: 51                    push ecx
  loc_0040B0C4: 8D55DC                lea edx, var_24
  loc_0040B0C7: 52                    push edx
  loc_0040B0C8: 6A02                  push 00000002h
  loc_0040B0CA: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_0040B0D0: 83C40C                add esp, 0000000Ch
  loc_0040B0D3: 8D45D0                lea eax, var_30
  loc_0040B0D6: 50                    push eax
  loc_0040B0D7: 8D4DD4                lea ecx, var_2C
  loc_0040B0DA: 51                    push ecx
  loc_0040B0DB: 6A02                  push 00000002h
  loc_0040B0DD: FF1534104000          call [00401034h] ; __vbaFreeObjList
  loc_0040B0E3: 83C40C                add esp, 0000000Ch
  loc_0040B0E6: 8D5590                lea edx, var_70
  loc_0040B0E9: 52                    push edx
  loc_0040B0EA: 8D45A0                lea eax, var_60
  loc_0040B0ED: 50                    push eax
  loc_0040B0EE: 8D4DB0                lea ecx, var_50
  loc_0040B0F1: 51                    push ecx
  loc_0040B0F2: 8D55C0                lea edx, var_40
  loc_0040B0F5: 52                    push edx
  loc_0040B0F6: 6A04                  push 00000004h
  loc_0040B0F8: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_0040B0FE: 83C414                add esp, 00000014h
  loc_0040B101: C3                    ret
  loc_0040B102: C3                    ret
  loc_0040B103: 8B4508                mov eax, arg_8
  loc_0040B106: 8B08                  mov ecx, [eax]
  loc_0040B108: 8B5508                mov edx, arg_8
  loc_0040B10B: 52                    push edx
  loc_0040B10C: FF5108                call [ecx+00000008h]
  loc_0040B10F: 8B45F0                mov eax, var_10
  loc_0040B112: 8B4DE0                mov ecx, var_20
  loc_0040B115: 64890D00000000        mov fs:[00000000h], ecx
  loc_0040B11C: 5F                    pop edi
  loc_0040B11D: 5E                    pop esi
  loc_0040B11E: 5B                    pop ebx
  loc_0040B11F: 8BE5                  mov esp, ebp
  loc_0040B121: 5D                    pop ebp
  loc_0040B122: C20400                retn 0004h
End Sub

Private Sub cmdOk_Click() '4071F0
  loc_004071F0: 55                    push ebp
  loc_004071F1: 8BEC                  mov ebp, esp
  loc_004071F3: 83EC18                sub esp, 00000018h
  loc_004071F6: 68B61A4000            push 00401AB6h ; __vbaExceptHandler
  loc_004071FB: 64A100000000          mov eax, fs:[00000000h]
  loc_00407201: 50                    push eax
  loc_00407202: 64892500000000        mov fs:[00000000h], esp
  loc_00407209: B82C010000            mov eax, 0000012Ch
  loc_0040720E: E89DA8FFFF            call 00401AB0h ; __vbaChkstk
  loc_00407213: 53                    push ebx
  loc_00407214: 56                    push esi
  loc_00407215: 57                    push edi
  loc_00407216: 8965E8                mov var_18, esp
  loc_00407219: C745ECD8114000        mov var_14, 004011D8h
  loc_00407220: 8B4508                mov eax, arg_8
  loc_00407223: 83E001                and eax, 00000001h
  loc_00407226: 8945F0                mov var_10, eax
  loc_00407229: 8B4D08                mov ecx, arg_8
  loc_0040722C: 83E1FE                and ecx, FFFFFFFEh
  loc_0040722F: 894D08                mov arg_8, ecx
  loc_00407232: C745F400000000        mov var_C, 00000000h
  loc_00407239: 8B5508                mov edx, arg_8
  loc_0040723C: 8B02                  mov eax, [edx]
  loc_0040723E: 8B4D08                mov ecx, arg_8
  loc_00407241: 51                    push ecx
  loc_00407242: FF5004                call [eax+00000004h]
  loc_00407245: C745FC01000000        mov var_4, 00000001h
  loc_0040724C: C745FC02000000        mov var_4, 00000002h
  loc_00407253: 6A01                  push 00000001h
  loc_00407255: FF1578104000          call [00401078h] ; __vbaOnError
  loc_0040725B: C745FC05000000        mov var_4, 00000005h
  loc_00407262: 8B5508                mov edx, arg_8
  loc_00407265: 8B02                  mov eax, [edx]
  loc_00407267: 8B4D08                mov ecx, arg_8
  loc_0040726A: 51                    push ecx
  loc_0040726B: FF9000030000          call [eax+00000300h]
  loc_00407271: 50                    push eax
  loc_00407272: 8D55CC                lea edx, var_34
  loc_00407275: 52                    push edx
  loc_00407276: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_0040727C: 89853CFFFFFF          mov var_C4, eax
  loc_00407282: 8D8544FFFFFF          lea eax, var_BC
  loc_00407288: 50                    push eax
  loc_00407289: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_0040728F: 8B11                  mov edx, [ecx]
  loc_00407291: 8B853CFFFFFF          mov eax, var_C4
  loc_00407297: 50                    push eax
  loc_00407298: FF92E0000000          call [edx+000000E0h]
  loc_0040729E: DBE2                  fnclex
  loc_004072A0: 898538FFFFFF          mov var_C8, eax
  loc_004072A6: 83BD38FFFFFF00        cmp var_C8, 00000000h
  loc_004072AD: 7D26                  jge 004072D5h
  loc_004072AF: 68E0000000            push 000000E0h
  loc_004072B4: 68C0404000            push 004040C0h
  loc_004072B9: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_004072BF: 51                    push ecx
  loc_004072C0: 8B9538FFFFFF          mov edx, var_C8
  loc_004072C6: 52                    push edx
  loc_004072C7: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_004072CD: 8985F8FEFFFF          mov var_108, eax
  loc_004072D3: EB0A                  jmp 004072DFh
  loc_004072D5: C785F8FEFFFF00000000  mov var_108, 00000000h
  loc_004072DF: C78560FFFFFFE4404000  mov var_A0, 004040E4h ; "LOTOMANIA"
  loc_004072E9: C78558FFFFFF08000000  mov var_A8, 00000008h
  loc_004072F3: 8D9558FFFFFF          lea edx, var_A8
  loc_004072F9: 8D4DA8                lea ecx, var_58
  loc_004072FC: FF1594114000          call [00401194h] ; __vbaVarDup
  loc_00407302: C78570FFFFFFD4404000  mov var_90, 004040D4h ; "LOTO"
  loc_0040730C: C78568FFFFFF08000000  mov var_98, 00000008h
  loc_00407316: 8D9568FFFFFF          lea edx, var_98
  loc_0040731C: 8D4DB8                lea ecx, var_48
  loc_0040731F: FF1594114000          call [00401194h] ; __vbaVarDup
  loc_00407325: 668B8544FFFFFF        mov ax, var_BC
  loc_0040732C: 66894580              mov var_80, ax
  loc_00407330: C78578FFFFFF0B000000  mov var_88, 0000000Bh
  loc_0040733A: 8D4DA8                lea ecx, var_58
  loc_0040733D: 51                    push ecx
  loc_0040733E: 8D55B8                lea edx, var_48
  loc_00407341: 52                    push edx
  loc_00407342: 8D8578FFFFFF          lea eax, var_88
  loc_00407348: 50                    push eax
  loc_00407349: 8D4D98                lea ecx, var_68
  loc_0040734C: 51                    push ecx
  loc_0040734D: FF156C114000          call [0040116Ch] ; rtcImmediateIf
  loc_00407353: 8D5598                lea edx, var_68
  loc_00407356: 52                    push edx
  loc_00407357: FF1524104000          call [00401024h] ; __vbaStrVarMove
  loc_0040735D: 8BD0                  mov edx, eax
  loc_0040735F: 8D4DDC                lea ecx, var_24
  loc_00407362: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_00407368: 8D4DCC                lea ecx, var_34
  loc_0040736B: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_00407371: 8D4598                lea eax, var_68
  loc_00407374: 50                    push eax
  loc_00407375: 8D4DA8                lea ecx, var_58
  loc_00407378: 51                    push ecx
  loc_00407379: 8D55B8                lea edx, var_48
  loc_0040737C: 52                    push edx
  loc_0040737D: 8D8578FFFFFF          lea eax, var_88
  loc_00407383: 50                    push eax
  loc_00407384: 6A04                  push 00000004h
  loc_00407386: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_0040738C: 83C414                add esp, 00000014h
  loc_0040738F: C745FC07000000        mov var_4, 00000007h
  loc_00407396: C7459004000280        mov var_70, 80020004h
  loc_0040739D: C745880A000000        mov var_78, 0000000Ah
  loc_004073A4: C745A004000280        mov var_60, 80020004h
  loc_004073AB: C745980A000000        mov var_68, 0000000Ah
  loc_004073B2: C745B004000280        mov var_50, 80020004h
  loc_004073B9: C745A80A000000        mov var_58, 0000000Ah
  loc_004073C0: 68FC404000            push 004040FCh ; "Atualiza configurações do "
  loc_004073C5: 8B4DDC                mov ecx, var_24
  loc_004073C8: 51                    push ecx
  loc_004073C9: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_004073CF: 8BD0                  mov edx, eax
  loc_004073D1: 8D4DD8                lea ecx, var_28
  loc_004073D4: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_004073DA: 50                    push eax
  loc_004073DB: 6838414000            push 00404138h ; " ?"
  loc_004073E0: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_004073E6: 8945C0                mov var_40, eax
  loc_004073E9: C745B808000000        mov var_48, 00000008h
  loc_004073F0: 8D5588                lea edx, var_78
  loc_004073F3: 52                    push edx
  loc_004073F4: 8D4598                lea eax, var_68
  loc_004073F7: 50                    push eax
  loc_004073F8: 8D4DA8                lea ecx, var_58
  loc_004073FB: 51                    push ecx
  loc_004073FC: 6824010000            push 00000124h
  loc_00407401: 8D55B8                lea edx, var_48
  loc_00407404: 52                    push edx
  loc_00407405: FF1580104000          call [00401080h] ; rtcMsgBox
  loc_0040740B: 33C9                  xor ecx, ecx
  loc_0040740D: 83F806                cmp eax, 00000006h
  loc_00407410: 0F94C1                setz cl
  loc_00407413: F7D9                  neg ecx
  loc_00407415: 66898D3CFFFFFF        mov var_C4, cx
  loc_0040741C: 8D4DD8                lea ecx, var_28
  loc_0040741F: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_00407425: 8D5588                lea edx, var_78
  loc_00407428: 52                    push edx
  loc_00407429: 8D4598                lea eax, var_68
  loc_0040742C: 50                    push eax
  loc_0040742D: 8D4DA8                lea ecx, var_58
  loc_00407430: 51                    push ecx
  loc_00407431: 8D55B8                lea edx, var_48
  loc_00407434: 52                    push edx
  loc_00407435: 6A04                  push 00000004h
  loc_00407437: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_0040743D: 83C414                add esp, 00000014h
  loc_00407440: 0FBF853CFFFFFF        movsx eax, var_C4
  loc_00407447: 85C0                  test eax, eax
  loc_00407449: 0F844B0D0000          jz 0040819Ah
  loc_0040744F: C745FC09000000        mov var_4, 00000009h
  loc_00407456: C745C004000280        mov var_40, 80020004h
  loc_0040745D: C745B80A000000        mov var_48, 0000000Ah
  loc_00407464: 8B4D08                mov ecx, arg_8
  loc_00407467: 8B11                  mov edx, [ecx]
  loc_00407469: 8B4508                mov eax, arg_8
  loc_0040746C: 50                    push eax
  loc_0040746D: FF9240030000          call [edx+00000340h]
  loc_00407473: 50                    push eax
  loc_00407474: 8D4DCC                lea ecx, var_34
  loc_00407477: 51                    push ecx
  loc_00407478: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_0040747E: 89853CFFFFFF          mov var_C4, eax
  loc_00407484: 8D55D8                lea edx, var_28
  loc_00407487: 52                    push edx
  loc_00407488: 8B853CFFFFFF          mov eax, var_C4
  loc_0040748E: 8B08                  mov ecx, [eax]
  loc_00407490: 8B953CFFFFFF          mov edx, var_C4
  loc_00407496: 52                    push edx
  loc_00407497: FF91A0000000          call [ecx+000000A0h]
  loc_0040749D: DBE2                  fnclex
  loc_0040749F: 898538FFFFFF          mov var_C8, eax
  loc_004074A5: 83BD38FFFFFF00        cmp var_C8, 00000000h
  loc_004074AC: 7D26                  jge 004074D4h
  loc_004074AE: 68A0000000            push 000000A0h
  loc_004074B3: 6840414000            push 00404140h
  loc_004074B8: 8B853CFFFFFF          mov eax, var_C4
  loc_004074BE: 50                    push eax
  loc_004074BF: 8B8D38FFFFFF          mov ecx, var_C8
  loc_004074C5: 51                    push ecx
  loc_004074C6: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_004074CC: 8985F4FEFFFF          mov var_10C, eax
  loc_004074D2: EB0A                  jmp 004074DEh
  loc_004074D4: C785F4FEFFFF00000000  mov var_10C, 00000000h
  loc_004074DE: 8B55D8                mov edx, var_28
  loc_004074E1: 899504FFFFFF          mov var_FC, edx
  loc_004074E7: C745D800000000        mov var_28, 00000000h
  loc_004074EE: 8B9504FFFFFF          mov edx, var_FC
  loc_004074F4: 8D4DD4                lea ecx, var_2C
  loc_004074F7: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_004074FD: 8D45D0                lea eax, var_30
  loc_00407500: 50                    push eax
  loc_00407501: 8D4DB8                lea ecx, var_48
  loc_00407504: 51                    push ecx
  loc_00407505: 8D55D4                lea edx, var_2C
  loc_00407508: 52                    push edx
  loc_00407509: 8B4508                mov eax, arg_8
  loc_0040750C: 8B08                  mov ecx, [eax]
  loc_0040750E: 8B5508                mov edx, arg_8
  loc_00407511: 52                    push edx
  loc_00407512: FF91F8060000          call [ecx+000006F8h]
  loc_00407518: 898534FFFFFF          mov var_CC, eax
  loc_0040751E: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_00407525: 7D23                  jge 0040754Ah
  loc_00407527: 68F8060000            push 000006F8h
  loc_0040752C: 68783E4000            push 00403E78h ; "൭蠭棓䋩ᢤ㠧�麊仚㎭暙ᇏಷꨀ怀鏓慌敢㍬"
  loc_00407531: 8B4508                mov eax, arg_8
  loc_00407534: 50                    push eax
  loc_00407535: 8B8D34FFFFFF          mov ecx, var_CC
  loc_0040753B: 51                    push ecx
  loc_0040753C: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00407542: 8985F0FEFFFF          mov var_110, eax
  loc_00407548: EB0A                  jmp 00407554h
  loc_0040754A: C785F0FEFFFF00000000  mov var_110, 00000000h
  loc_00407554: 8B55D0                mov edx, var_30
  loc_00407557: 8B4D08                mov ecx, arg_8
  loc_0040755A: 83C13C                add ecx, 0000003Ch
  loc_0040755D: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_00407563: 8D55D0                lea edx, var_30
  loc_00407566: 52                    push edx
  loc_00407567: 8D45D4                lea eax, var_2C
  loc_0040756A: 50                    push eax
  loc_0040756B: 6A02                  push 00000002h
  loc_0040756D: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_00407573: 83C40C                add esp, 0000000Ch
  loc_00407576: 8D4DCC                lea ecx, var_34
  loc_00407579: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_0040757F: 8D4DB8                lea ecx, var_48
  loc_00407582: FF1520104000          call [00401020h] ; __vbaFreeVar
  loc_00407588: C745FC0B000000        mov var_4, 0000000Bh
  loc_0040758F: C745C004000280        mov var_40, 80020004h
  loc_00407596: C745B80A000000        mov var_48, 0000000Ah
  loc_0040759D: 8B4D08                mov ecx, arg_8
  loc_004075A0: 8B11                  mov edx, [ecx]
  loc_004075A2: 8B4508                mov eax, arg_8
  loc_004075A5: 50                    push eax
  loc_004075A6: FF923C030000          call [edx+0000033Ch]
  loc_004075AC: 50                    push eax
  loc_004075AD: 8D4DCC                lea ecx, var_34
  loc_004075B0: 51                    push ecx
  loc_004075B1: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_004075B7: 89853CFFFFFF          mov var_C4, eax
  loc_004075BD: 8D55D8                lea edx, var_28
  loc_004075C0: 52                    push edx
  loc_004075C1: 8B853CFFFFFF          mov eax, var_C4
  loc_004075C7: 8B08                  mov ecx, [eax]
  loc_004075C9: 8B953CFFFFFF          mov edx, var_C4
  loc_004075CF: 52                    push edx
  loc_004075D0: FF91A0000000          call [ecx+000000A0h]
  loc_004075D6: DBE2                  fnclex
  loc_004075D8: 898538FFFFFF          mov var_C8, eax
  loc_004075DE: 83BD38FFFFFF00        cmp var_C8, 00000000h
  loc_004075E5: 7D26                  jge 0040760Dh
  loc_004075E7: 68A0000000            push 000000A0h
  loc_004075EC: 6840414000            push 00404140h
  loc_004075F1: 8B853CFFFFFF          mov eax, var_C4
  loc_004075F7: 50                    push eax
  loc_004075F8: 8B8D38FFFFFF          mov ecx, var_C8
  loc_004075FE: 51                    push ecx
  loc_004075FF: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00407605: 8985ECFEFFFF          mov var_114, eax
  loc_0040760B: EB0A                  jmp 00407617h
  loc_0040760D: C785ECFEFFFF00000000  mov var_114, 00000000h
  loc_00407617: 8B55D8                mov edx, var_28
  loc_0040761A: 899500FFFFFF          mov var_100, edx
  loc_00407620: C745D800000000        mov var_28, 00000000h
  loc_00407627: 8B9500FFFFFF          mov edx, var_100
  loc_0040762D: 8D4DD4                lea ecx, var_2C
  loc_00407630: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_00407636: 8D45D0                lea eax, var_30
  loc_00407639: 50                    push eax
  loc_0040763A: 8D4DB8                lea ecx, var_48
  loc_0040763D: 51                    push ecx
  loc_0040763E: 8D55D4                lea edx, var_2C
  loc_00407641: 52                    push edx
  loc_00407642: 8B4508                mov eax, arg_8
  loc_00407645: 8B08                  mov ecx, [eax]
  loc_00407647: 8B5508                mov edx, arg_8
  loc_0040764A: 52                    push edx
  loc_0040764B: FF91F8060000          call [ecx+000006F8h]
  loc_00407651: 898534FFFFFF          mov var_CC, eax
  loc_00407657: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_0040765E: 7D23                  jge 00407683h
  loc_00407660: 68F8060000            push 000006F8h
  loc_00407665: 68783E4000            push 00403E78h ; "൭蠭棓䋩ᢤ㠧�麊仚㎭暙ᇏಷꨀ怀鏓慌敢㍬"
  loc_0040766A: 8B4508                mov eax, arg_8
  loc_0040766D: 50                    push eax
  loc_0040766E: 8B8D34FFFFFF          mov ecx, var_CC
  loc_00407674: 51                    push ecx
  loc_00407675: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040767B: 8985E8FEFFFF          mov var_118, eax
  loc_00407681: EB0A                  jmp 0040768Dh
  loc_00407683: C785E8FEFFFF00000000  mov var_118, 00000000h
  loc_0040768D: 8B55D0                mov edx, var_30
  loc_00407690: 8B4D08                mov ecx, arg_8
  loc_00407693: 83C140                add ecx, 00000040h
  loc_00407696: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040769C: 8D55D0                lea edx, var_30
  loc_0040769F: 52                    push edx
  loc_004076A0: 8D45D4                lea eax, var_2C
  loc_004076A3: 50                    push eax
  loc_004076A4: 6A02                  push 00000002h
  loc_004076A6: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_004076AC: 83C40C                add esp, 0000000Ch
  loc_004076AF: 8D4DCC                lea ecx, var_34
  loc_004076B2: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_004076B8: 8D4DB8                lea ecx, var_48
  loc_004076BB: FF1520104000          call [00401020h] ; __vbaFreeVar
  loc_004076C1: C745FC0D000000        mov var_4, 0000000Dh
  loc_004076C8: 8B4D08                mov ecx, arg_8
  loc_004076CB: 8B11                  mov edx, [ecx]
  loc_004076CD: 8B4508                mov eax, arg_8
  loc_004076D0: 50                    push eax
  loc_004076D1: FF9244030000          call [edx+00000344h]
  loc_004076D7: 50                    push eax
  loc_004076D8: 8D4DCC                lea ecx, var_34
  loc_004076DB: 51                    push ecx
  loc_004076DC: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_004076E2: 89853CFFFFFF          mov var_C4, eax
  loc_004076E8: 8D55D8                lea edx, var_28
  loc_004076EB: 52                    push edx
  loc_004076EC: 8B853CFFFFFF          mov eax, var_C4
  loc_004076F2: 8B08                  mov ecx, [eax]
  loc_004076F4: 8B953CFFFFFF          mov edx, var_C4
  loc_004076FA: 52                    push edx
  loc_004076FB: FF91A0000000          call [ecx+000000A0h]
  loc_00407701: DBE2                  fnclex
  loc_00407703: 898538FFFFFF          mov var_C8, eax
  loc_00407709: 83BD38FFFFFF00        cmp var_C8, 00000000h
  loc_00407710: 7D26                  jge 00407738h
  loc_00407712: 68A0000000            push 000000A0h
  loc_00407717: 6840414000            push 00404140h
  loc_0040771C: 8B853CFFFFFF          mov eax, var_C4
  loc_00407722: 50                    push eax
  loc_00407723: 8B8D38FFFFFF          mov ecx, var_C8
  loc_00407729: 51                    push ecx
  loc_0040772A: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00407730: 8985E4FEFFFF          mov var_11C, eax
  loc_00407736: EB0A                  jmp 00407742h
  loc_00407738: C785E4FEFFFF00000000  mov var_11C, 00000000h
  loc_00407742: 6A00                  push 00000000h
  loc_00407744: 6AFF                  push FFFFFFFFh
  loc_00407746: 6A01                  push 00000001h
  loc_00407748: 8B55D8                mov edx, var_28
  loc_0040774B: 52                    push edx
  loc_0040774C: 6854414000            push 00404154h ; "[Nm_Server]"
  loc_00407751: 8B4508                mov eax, arg_8
  loc_00407754: 8B4844                mov ecx, [eax+00000044h]
  loc_00407757: 51                    push ecx
  loc_00407758: FF1510114000          call [00401110h] ; rtcReplace
  loc_0040775E: 8BD0                  mov edx, eax
  loc_00407760: 8D4DD4                lea ecx, var_2C
  loc_00407763: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_00407769: 8BD0                  mov edx, eax
  loc_0040776B: 8B4D08                mov ecx, arg_8
  loc_0040776E: 83C144                add ecx, 00000044h
  loc_00407771: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_00407777: 8D55D4                lea edx, var_2C
  loc_0040777A: 52                    push edx
  loc_0040777B: 8D45D8                lea eax, var_28
  loc_0040777E: 50                    push eax
  loc_0040777F: 6A02                  push 00000002h
  loc_00407781: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_00407787: 83C40C                add esp, 0000000Ch
  loc_0040778A: 8D4DCC                lea ecx, var_34
  loc_0040778D: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_00407793: C745FC0F000000        mov var_4, 0000000Fh
  loc_0040779A: 8B4D08                mov ecx, arg_8
  loc_0040779D: 8B11                  mov edx, [ecx]
  loc_0040779F: 8B4508                mov eax, arg_8
  loc_004077A2: 50                    push eax
  loc_004077A3: FF9248030000          call [edx+00000348h]
  loc_004077A9: 50                    push eax
  loc_004077AA: 8D4DCC                lea ecx, var_34
  loc_004077AD: 51                    push ecx
  loc_004077AE: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_004077B4: 89853CFFFFFF          mov var_C4, eax
  loc_004077BA: 8D55D8                lea edx, var_28
  loc_004077BD: 52                    push edx
  loc_004077BE: 8B853CFFFFFF          mov eax, var_C4
  loc_004077C4: 8B08                  mov ecx, [eax]
  loc_004077C6: 8B953CFFFFFF          mov edx, var_C4
  loc_004077CC: 52                    push edx
  loc_004077CD: FF91A0000000          call [ecx+000000A0h]
  loc_004077D3: DBE2                  fnclex
  loc_004077D5: 898538FFFFFF          mov var_C8, eax
  loc_004077DB: 83BD38FFFFFF00        cmp var_C8, 00000000h
  loc_004077E2: 7D26                  jge 0040780Ah
  loc_004077E4: 68A0000000            push 000000A0h
  loc_004077E9: 6840414000            push 00404140h
  loc_004077EE: 8B853CFFFFFF          mov eax, var_C4
  loc_004077F4: 50                    push eax
  loc_004077F5: 8B8D38FFFFFF          mov ecx, var_C8
  loc_004077FB: 51                    push ecx
  loc_004077FC: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00407802: 8985E0FEFFFF          mov var_120, eax
  loc_00407808: EB0A                  jmp 00407814h
  loc_0040780A: C785E0FEFFFF00000000  mov var_120, 00000000h
  loc_00407814: 6A00                  push 00000000h
  loc_00407816: 6AFF                  push FFFFFFFFh
  loc_00407818: 6A01                  push 00000001h
  loc_0040781A: 8B55D8                mov edx, var_28
  loc_0040781D: 52                    push edx
  loc_0040781E: 6870414000            push 00404170h ; "[Nm_Database]"
  loc_00407823: 8B4508                mov eax, arg_8
  loc_00407826: 8B4844                mov ecx, [eax+00000044h]
  loc_00407829: 51                    push ecx
  loc_0040782A: FF1510114000          call [00401110h] ; rtcReplace
  loc_00407830: 8BD0                  mov edx, eax
  loc_00407832: 8D4DD4                lea ecx, var_2C
  loc_00407835: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040783B: 8BD0                  mov edx, eax
  loc_0040783D: 8B4D08                mov ecx, arg_8
  loc_00407840: 83C144                add ecx, 00000044h
  loc_00407843: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_00407849: 8D55D4                lea edx, var_2C
  loc_0040784C: 52                    push edx
  loc_0040784D: 8D45D8                lea eax, var_28
  loc_00407850: 50                    push eax
  loc_00407851: 6A02                  push 00000002h
  loc_00407853: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_00407859: 83C40C                add esp, 0000000Ch
  loc_0040785C: 8D4DCC                lea ecx, var_34
  loc_0040785F: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_00407865: C745FC11000000        mov var_4, 00000011h
  loc_0040786C: 6A00                  push 00000000h
  loc_0040786E: 6AFF                  push FFFFFFFFh
  loc_00407870: 6A01                  push 00000001h
  loc_00407872: 8B4D08                mov ecx, arg_8
  loc_00407875: 8B513C                mov edx, [ecx+0000003Ch]
  loc_00407878: 52                    push edx
  loc_00407879: 6890414000            push 00404190h ; "[User]"
  loc_0040787E: 8B4508                mov eax, arg_8
  loc_00407881: 8B4844                mov ecx, [eax+00000044h]
  loc_00407884: 51                    push ecx
  loc_00407885: FF1510114000          call [00401110h] ; rtcReplace
  loc_0040788B: 8BD0                  mov edx, eax
  loc_0040788D: 8D4DD8                lea ecx, var_28
  loc_00407890: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_00407896: 8BD0                  mov edx, eax
  loc_00407898: 8B4D08                mov ecx, arg_8
  loc_0040789B: 83C144                add ecx, 00000044h
  loc_0040789E: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_004078A4: 8D4DD8                lea ecx, var_28
  loc_004078A7: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_004078AD: C745FC13000000        mov var_4, 00000013h
  loc_004078B4: 6A00                  push 00000000h
  loc_004078B6: 6AFF                  push FFFFFFFFh
  loc_004078B8: 6A01                  push 00000001h
  loc_004078BA: 8B5508                mov edx, arg_8
  loc_004078BD: 8B4240                mov eax, [edx+00000040h]
  loc_004078C0: 50                    push eax
  loc_004078C1: 68A4414000            push 004041A4h ; "[Password]"
  loc_004078C6: 8B4D08                mov ecx, arg_8
  loc_004078C9: 8B5144                mov edx, [ecx+00000044h]
  loc_004078CC: 52                    push edx
  loc_004078CD: FF1510114000          call [00401110h] ; rtcReplace
  loc_004078D3: 8BD0                  mov edx, eax
  loc_004078D5: 8D4DD8                lea ecx, var_28
  loc_004078D8: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_004078DE: 8BD0                  mov edx, eax
  loc_004078E0: 8B4D08                mov ecx, arg_8
  loc_004078E3: 83C144                add ecx, 00000044h
  loc_004078E6: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_004078EC: 8D4DD8                lea ecx, var_28
  loc_004078EF: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_004078F5: C745FC15000000        mov var_4, 00000015h
  loc_004078FC: 8B4508                mov eax, arg_8
  loc_004078FF: 83C044                add eax, 00000044h
  loc_00407902: 894580                mov var_80, eax
  loc_00407905: C78578FFFFFF08400000  mov var_88, 00004008h
  loc_0040790F: 6A01                  push 00000001h
  loc_00407911: 8D8D78FFFFFF          lea ecx, var_88
  loc_00407917: 51                    push ecx
  loc_00407918: 8D55B8                lea edx, var_48
  loc_0040791B: 52                    push edx
  loc_0040791C: FF15B0114000          call [004011B0h] ; rtcRightCharVar
  loc_00407922: C78570FFFFFFC0414000  mov var_90, 004041C0h
  loc_0040792C: C78568FFFFFF08800000  mov var_98, 00008008h
  loc_00407936: 8D45B8                lea eax, var_48
  loc_00407939: 50                    push eax
  loc_0040793A: 8D8D68FFFFFF          lea ecx, var_98
  loc_00407940: 51                    push ecx
  loc_00407941: FF1584114000          call [00401184h] ; __vbaVarTstNe
  loc_00407947: 6689853CFFFFFF        mov var_C4, ax
  loc_0040794E: 8D4DB8                lea ecx, var_48
  loc_00407951: FF1520104000          call [00401020h] ; __vbaFreeVar
  loc_00407957: 0FBF953CFFFFFF        movsx edx, var_C4
  loc_0040795E: 85D2                  test edx, edx
  loc_00407960: 743B                  jz 0040799Dh
  loc_00407962: C745FC17000000        mov var_4, 00000017h
  loc_00407969: 8B4508                mov eax, arg_8
  loc_0040796C: 8B4844                mov ecx, [eax+00000044h]
  loc_0040796F: 51                    push ecx
  loc_00407970: 68C0414000            push 004041C0h
  loc_00407975: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040797B: 8BD0                  mov edx, eax
  loc_0040797D: 8D4DD8                lea ecx, var_28
  loc_00407980: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_00407986: 8BD0                  mov edx, eax
  loc_00407988: 8B4D08                mov ecx, arg_8
  loc_0040798B: 83C144                add ecx, 00000044h
  loc_0040798E: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_00407994: 8D4DD8                lea ecx, var_28
  loc_00407997: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040799D: C745FC1B000000        mov var_4, 0000001Bh
  loc_004079A4: 8B5508                mov edx, arg_8
  loc_004079A7: 8B02                  mov eax, [edx]
  loc_004079A9: 8B4D08                mov ecx, arg_8
  loc_004079AC: 51                    push ecx
  loc_004079AD: FF9044030000          call [eax+00000344h]
  loc_004079B3: 50                    push eax
  loc_004079B4: 8D55CC                lea edx, var_34
  loc_004079B7: 52                    push edx
  loc_004079B8: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_004079BE: 89853CFFFFFF          mov var_C4, eax
  loc_004079C4: 8D45D8                lea eax, var_28
  loc_004079C7: 50                    push eax
  loc_004079C8: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_004079CE: 8B11                  mov edx, [ecx]
  loc_004079D0: 8B853CFFFFFF          mov eax, var_C4
  loc_004079D6: 50                    push eax
  loc_004079D7: FF92A0000000          call [edx+000000A0h]
  loc_004079DD: DBE2                  fnclex
  loc_004079DF: 898538FFFFFF          mov var_C8, eax
  loc_004079E5: 83BD38FFFFFF00        cmp var_C8, 00000000h
  loc_004079EC: 7D26                  jge 00407A14h
  loc_004079EE: 68A0000000            push 000000A0h
  loc_004079F3: 6840414000            push 00404140h
  loc_004079F8: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_004079FE: 51                    push ecx
  loc_004079FF: 8B9538FFFFFF          mov edx, var_C8
  loc_00407A05: 52                    push edx
  loc_00407A06: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00407A0C: 8985DCFEFFFF          mov var_124, eax
  loc_00407A12: EB0A                  jmp 00407A1Eh
  loc_00407A14: C785DCFEFFFF00000000  mov var_124, 00000000h
  loc_00407A1E: 8B45D8                mov eax, var_28
  loc_00407A21: 50                    push eax
  loc_00407A22: 68DC414000            push 004041DCh ; "Nm_Server"
  loc_00407A27: 68C8414000            push 004041C8h ; "Conexao"
  loc_00407A2C: 8B4DDC                mov ecx, var_24
  loc_00407A2F: 51                    push ecx
  loc_00407A30: FF1504104000          call [00401004h] ; rtcSaveSetting
  loc_00407A36: 8D4DD8                lea ecx, var_28
  loc_00407A39: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_00407A3F: 8D4DCC                lea ecx, var_34
  loc_00407A42: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_00407A48: C745FC1D000000        mov var_4, 0000001Dh
  loc_00407A4F: 8B5508                mov edx, arg_8
  loc_00407A52: 8B02                  mov eax, [edx]
  loc_00407A54: 8B4D08                mov ecx, arg_8
  loc_00407A57: 51                    push ecx
  loc_00407A58: FF9048030000          call [eax+00000348h]
  loc_00407A5E: 50                    push eax
  loc_00407A5F: 8D55CC                lea edx, var_34
  loc_00407A62: 52                    push edx
  loc_00407A63: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_00407A69: 89853CFFFFFF          mov var_C4, eax
  loc_00407A6F: 8D45D8                lea eax, var_28
  loc_00407A72: 50                    push eax
  loc_00407A73: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_00407A79: 8B11                  mov edx, [ecx]
  loc_00407A7B: 8B853CFFFFFF          mov eax, var_C4
  loc_00407A81: 50                    push eax
  loc_00407A82: FF92A0000000          call [edx+000000A0h]
  loc_00407A88: DBE2                  fnclex
  loc_00407A8A: 898538FFFFFF          mov var_C8, eax
  loc_00407A90: 83BD38FFFFFF00        cmp var_C8, 00000000h
  loc_00407A97: 7D26                  jge 00407ABFh
  loc_00407A99: 68A0000000            push 000000A0h
  loc_00407A9E: 6840414000            push 00404140h
  loc_00407AA3: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_00407AA9: 51                    push ecx
  loc_00407AAA: 8B9538FFFFFF          mov edx, var_C8
  loc_00407AB0: 52                    push edx
  loc_00407AB1: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00407AB7: 8985D8FEFFFF          mov var_128, eax
  loc_00407ABD: EB0A                  jmp 00407AC9h
  loc_00407ABF: C785D8FEFFFF00000000  mov var_128, 00000000h
  loc_00407AC9: 8B45D8                mov eax, var_28
  loc_00407ACC: 50                    push eax
  loc_00407ACD: 68F4414000            push 004041F4h ; "Nm_Database"
  loc_00407AD2: 68C8414000            push 004041C8h ; "Conexao"
  loc_00407AD7: 8B4DDC                mov ecx, var_24
  loc_00407ADA: 51                    push ecx
  loc_00407ADB: FF1504104000          call [00401004h] ; rtcSaveSetting
  loc_00407AE1: 8D4DD8                lea ecx, var_28
  loc_00407AE4: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_00407AEA: 8D4DCC                lea ecx, var_34
  loc_00407AED: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_00407AF3: C745FC1F000000        mov var_4, 0000001Fh
  loc_00407AFA: 8B5508                mov edx, arg_8
  loc_00407AFD: 8B423C                mov eax, [edx+0000003Ch]
  loc_00407B00: 50                    push eax
  loc_00407B01: 6810424000            push 00404210h ; "User"
  loc_00407B06: 68C8414000            push 004041C8h ; "Conexao"
  loc_00407B0B: 8B4DDC                mov ecx, var_24
  loc_00407B0E: 51                    push ecx
  loc_00407B0F: FF1504104000          call [00401004h] ; rtcSaveSetting
  loc_00407B15: C745FC21000000        mov var_4, 00000021h
  loc_00407B1C: 8B5508                mov edx, arg_8
  loc_00407B1F: 8B4240                mov eax, [edx+00000040h]
  loc_00407B22: 50                    push eax
  loc_00407B23: 6820424000            push 00404220h ; "Password"
  loc_00407B28: 68C8414000            push 004041C8h ; "Conexao"
  loc_00407B2D: 8B4DDC                mov ecx, var_24
  loc_00407B30: 51                    push ecx
  loc_00407B31: FF1504104000          call [00401004h] ; rtcSaveSetting
  loc_00407B37: C745FC23000000        mov var_4, 00000023h
  loc_00407B3E: 8B5508                mov edx, arg_8
  loc_00407B41: 8B4244                mov eax, [edx+00000044h]
  loc_00407B44: 50                    push eax
  loc_00407B45: 6838424000            push 00404238h ; "StrConexao"
  loc_00407B4A: 68C8414000            push 004041C8h ; "Conexao"
  loc_00407B4F: 8B4DDC                mov ecx, var_24
  loc_00407B52: 51                    push ecx
  loc_00407B53: FF1504104000          call [00401004h] ; rtcSaveSetting
  loc_00407B59: C745FC25000000        mov var_4, 00000025h
  loc_00407B60: 8B5508                mov edx, arg_8
  loc_00407B63: 8B02                  mov eax, [edx]
  loc_00407B65: 8B4D08                mov ecx, arg_8
  loc_00407B68: 51                    push ecx
  loc_00407B69: FF9044030000          call [eax+00000344h]
  loc_00407B6F: 50                    push eax
  loc_00407B70: 8D55CC                lea edx, var_34
  loc_00407B73: 52                    push edx
  loc_00407B74: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_00407B7A: 89853CFFFFFF          mov var_C4, eax
  loc_00407B80: 8D45D8                lea eax, var_28
  loc_00407B83: 50                    push eax
  loc_00407B84: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_00407B8A: 8B11                  mov edx, [ecx]
  loc_00407B8C: 8B853CFFFFFF          mov eax, var_C4
  loc_00407B92: 50                    push eax
  loc_00407B93: FF92A0000000          call [edx+000000A0h]
  loc_00407B99: DBE2                  fnclex
  loc_00407B9B: 898538FFFFFF          mov var_C8, eax
  loc_00407BA1: 83BD38FFFFFF00        cmp var_C8, 00000000h
  loc_00407BA8: 7D26                  jge 00407BD0h
  loc_00407BAA: 68A0000000            push 000000A0h
  loc_00407BAF: 6840414000            push 00404140h
  loc_00407BB4: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_00407BBA: 51                    push ecx
  loc_00407BBB: 8B9538FFFFFF          mov edx, var_C8
  loc_00407BC1: 52                    push edx
  loc_00407BC2: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00407BC8: 8985D4FEFFFF          mov var_12C, eax
  loc_00407BCE: EB0A                  jmp 00407BDAh
  loc_00407BD0: C785D4FEFFFF00000000  mov var_12C, 00000000h
  loc_00407BDA: 8B45D8                mov eax, var_28
  loc_00407BDD: 8985FCFEFFFF          mov var_104, eax
  loc_00407BE3: C745D800000000        mov var_28, 00000000h
  loc_00407BEA: 8B8DFCFEFFFF          mov ecx, var_104
  loc_00407BF0: 894DC0                mov var_40, ecx
  loc_00407BF3: C745B808000000        mov var_48, 00000008h
  loc_00407BFA: 8D55B8                lea edx, var_48
  loc_00407BFD: 52                    push edx
  loc_00407BFE: 8D45A8                lea eax, var_58
  loc_00407C01: 50                    push eax
  loc_00407C02: FF15C4104000          call [004010C4h] ; rtcUpperCaseVar
  loc_00407C08: 8D55A8                lea edx, var_58
  loc_00407C0B: 8D8D20FFFFFF          lea ecx, var_E0
  loc_00407C11: FF1518104000          call [00401018h] ; __vbaVarMove
  loc_00407C17: 8D4DCC                lea ecx, var_34
  loc_00407C1A: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_00407C20: 8D4DB8                lea ecx, var_48
  loc_00407C23: FF1520104000          call [00401020h] ; __vbaFreeVar
  loc_00407C29: C745FC26000000        mov var_4, 00000026h
  loc_00407C30: C7458054424000        mov var_80, 00404254h ; "200.173.122.18"
  loc_00407C37: C78578FFFFFF08800000  mov var_88, 00008008h
  loc_00407C41: 8D8D20FFFFFF          lea ecx, var_E0
  loc_00407C47: 51                    push ecx
  loc_00407C48: 8D9578FFFFFF          lea edx, var_88
  loc_00407C4E: 52                    push edx
  loc_00407C4F: FF15D0104000          call [004010D0h] ; __vbaVarTstEq
  loc_00407C55: 0FBFC0                movsx eax, ax
  loc_00407C58: 85C0                  test eax, eax
  loc_00407C5A: 0F84A1000000          jz 00407D01h
  loc_00407C60: C745FC28000000        mov var_4, 00000028h
  loc_00407C67: 6A01                  push 00000001h
  loc_00407C69: FF1508104000          call [00401008h] ; __vbaStrI2
  loc_00407C6F: 8BD0                  mov edx, eax
  loc_00407C71: 8D4DD8                lea ecx, var_28
  loc_00407C74: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_00407C7A: 50                    push eax
  loc_00407C7B: 6894424000            push 00404294h ; "Cd_Cliente"
  loc_00407C80: 68D4404000            push 004040D4h ; "LOTO"
  loc_00407C85: 687C424000            push 0040427Ch ; "META.INI"
  loc_00407C8A: FF1504104000          call [00401004h] ; rtcSaveSetting
  loc_00407C90: 8D4DD8                lea ecx, var_28
  loc_00407C93: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_00407C99: C745FC2A000000        mov var_4, 0000002Ah
  loc_00407CA0: 68C4424000            push 004042C4h ; "LotoGames"
  loc_00407CA5: 68B0424000            push 004042B0h ; "Cliente"
  loc_00407CAA: 68D4404000            push 004040D4h ; "LOTO"
  loc_00407CAF: 687C424000            push 0040427Ch ; "META.INI"
  loc_00407CB4: FF1504104000          call [00401004h] ; rtcSaveSetting
  loc_00407CBA: C745FC2C000000        mov var_4, 0000002Ch
  loc_00407CC1: 68F4424000            push 004042F4h ; "2000-2004"
  loc_00407CC6: 68DC424000            push 004042DCh ; "CopyRight"
  loc_00407CCB: 68D4404000            push 004040D4h ; "LOTO"
  loc_00407CD0: 687C424000            push 0040427Ch ; "META.INI"
  loc_00407CD5: FF1504104000          call [00401004h] ; rtcSaveSetting
  loc_00407CDB: C745FC2E000000        mov var_4, 0000002Eh
  loc_00407CE2: 6820434000            push 00404320h ; "Loto Virtual"
  loc_00407CE7: 680C434000            push 0040430Ch ; "Sistema"
  loc_00407CEC: 68D4404000            push 004040D4h ; "LOTO"
  loc_00407CF1: 687C424000            push 0040427Ch ; "META.INI"
  loc_00407CF6: FF1504104000          call [00401004h] ; rtcSaveSetting
  loc_00407CFC: E99C000000            jmp 00407D9Dh
  loc_00407D01: C745FC31000000        mov var_4, 00000031h
  loc_00407D08: 6A00                  push 00000000h
  loc_00407D0A: FF1508104000          call [00401008h] ; __vbaStrI2
  loc_00407D10: 8BD0                  mov edx, eax
  loc_00407D12: 8D4DD8                lea ecx, var_28
  loc_00407D15: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_00407D1B: 50                    push eax
  loc_00407D1C: 6894424000            push 00404294h ; "Cd_Cliente"
  loc_00407D21: 68D4404000            push 004040D4h ; "LOTO"
  loc_00407D26: 687C424000            push 0040427Ch ; "META.INI"
  loc_00407D2B: FF1504104000          call [00401004h] ; rtcSaveSetting
  loc_00407D31: 8D4DD8                lea ecx, var_28
  loc_00407D34: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_00407D3A: C745FC33000000        mov var_4, 00000033h
  loc_00407D41: 6840434000            push 00404340h ; "Meta Sistemas"
  loc_00407D46: 68B0424000            push 004042B0h ; "Cliente"
  loc_00407D4B: 68D4404000            push 004040D4h ; "LOTO"
  loc_00407D50: 687C424000            push 0040427Ch ; "META.INI"
  loc_00407D55: FF1504104000          call [00401004h] ; rtcSaveSetting
  loc_00407D5B: C745FC35000000        mov var_4, 00000035h
  loc_00407D62: 68F4424000            push 004042F4h ; "2000-2004"
  loc_00407D67: 68DC424000            push 004042DCh ; "CopyRight"
  loc_00407D6C: 68D4404000            push 004040D4h ; "LOTO"
  loc_00407D71: 687C424000            push 0040427Ch ; "META.INI"
  loc_00407D76: FF1504104000          call [00401004h] ; rtcSaveSetting
  loc_00407D7C: C745FC37000000        mov var_4, 00000037h
  loc_00407D83: 6820434000            push 00404320h ; "Loto Virtual"
  loc_00407D88: 680C434000            push 0040430Ch ; "Sistema"
  loc_00407D8D: 68D4404000            push 004040D4h ; "LOTO"
  loc_00407D92: 687C424000            push 0040427Ch ; "META.INI"
  loc_00407D97: FF1504104000          call [00401004h] ; rtcSaveSetting
  loc_00407D9D: C745FC3A000000        mov var_4, 0000003Ah
  loc_00407DA4: 8B4D08                mov ecx, arg_8
  loc_00407DA7: 8B11                  mov edx, [ecx]
  loc_00407DA9: 8B4508                mov eax, arg_8
  loc_00407DAC: 50                    push eax
  loc_00407DAD: FF9220030000          call [edx+00000320h]
  loc_00407DB3: 50                    push eax
  loc_00407DB4: 8D4DCC                lea ecx, var_34
  loc_00407DB7: 51                    push ecx
  loc_00407DB8: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_00407DBE: 89853CFFFFFF          mov var_C4, eax
  loc_00407DC4: 8D55D8                lea edx, var_28
  loc_00407DC7: 52                    push edx
  loc_00407DC8: 8B853CFFFFFF          mov eax, var_C4
  loc_00407DCE: 8B08                  mov ecx, [eax]
  loc_00407DD0: 8B953CFFFFFF          mov edx, var_C4
  loc_00407DD6: 52                    push edx
  loc_00407DD7: FF91A0000000          call [ecx+000000A0h]
  loc_00407DDD: DBE2                  fnclex
  loc_00407DDF: 898538FFFFFF          mov var_C8, eax
  loc_00407DE5: 83BD38FFFFFF00        cmp var_C8, 00000000h
  loc_00407DEC: 7D26                  jge 00407E14h
  loc_00407DEE: 68A0000000            push 000000A0h
  loc_00407DF3: 6840414000            push 00404140h
  loc_00407DF8: 8B853CFFFFFF          mov eax, var_C4
  loc_00407DFE: 50                    push eax
  loc_00407DFF: 8B8D38FFFFFF          mov ecx, var_C8
  loc_00407E05: 51                    push ecx
  loc_00407E06: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00407E0C: 8985D0FEFFFF          mov var_130, eax
  loc_00407E12: EB0A                  jmp 00407E1Eh
  loc_00407E14: C785D0FEFFFF00000000  mov var_130, 00000000h
  loc_00407E1E: 8B55D8                mov edx, var_28
  loc_00407E21: 52                    push edx
  loc_00407E22: 6870434000            push 00404370h ; "FromName"
  loc_00407E27: 6860434000            push 00404360h ; "EMail"
  loc_00407E2C: 8B45DC                mov eax, var_24
  loc_00407E2F: 50                    push eax
  loc_00407E30: FF1504104000          call [00401004h] ; rtcSaveSetting
  loc_00407E36: 8D4DD8                lea ecx, var_28
  loc_00407E39: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_00407E3F: 8D4DCC                lea ecx, var_34
  loc_00407E42: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_00407E48: C745FC3C000000        mov var_4, 0000003Ch
  loc_00407E4F: 8B4D08                mov ecx, arg_8
  loc_00407E52: 8B11                  mov edx, [ecx]
  loc_00407E54: 8B4508                mov eax, arg_8
  loc_00407E57: 50                    push eax
  loc_00407E58: FF921C030000          call [edx+0000031Ch]
  loc_00407E5E: 50                    push eax
  loc_00407E5F: 8D4DCC                lea ecx, var_34
  loc_00407E62: 51                    push ecx
  loc_00407E63: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_00407E69: 89853CFFFFFF          mov var_C4, eax
  loc_00407E6F: 8D55D8                lea edx, var_28
  loc_00407E72: 52                    push edx
  loc_00407E73: 8B853CFFFFFF          mov eax, var_C4
  loc_00407E79: 8B08                  mov ecx, [eax]
  loc_00407E7B: 8B953CFFFFFF          mov edx, var_C4
  loc_00407E81: 52                    push edx
  loc_00407E82: FF91A0000000          call [ecx+000000A0h]
  loc_00407E88: DBE2                  fnclex
  loc_00407E8A: 898538FFFFFF          mov var_C8, eax
  loc_00407E90: 83BD38FFFFFF00        cmp var_C8, 00000000h
  loc_00407E97: 7D26                  jge 00407EBFh
  loc_00407E99: 68A0000000            push 000000A0h
  loc_00407E9E: 6840414000            push 00404140h
  loc_00407EA3: 8B853CFFFFFF          mov eax, var_C4
  loc_00407EA9: 50                    push eax
  loc_00407EAA: 8B8D38FFFFFF          mov ecx, var_C8
  loc_00407EB0: 51                    push ecx
  loc_00407EB1: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00407EB7: 8985CCFEFFFF          mov var_134, eax
  loc_00407EBD: EB0A                  jmp 00407EC9h
  loc_00407EBF: C785CCFEFFFF00000000  mov var_134, 00000000h
  loc_00407EC9: 8B55D8                mov edx, var_28
  loc_00407ECC: 52                    push edx
  loc_00407ECD: 6888434000            push 00404388h ; "FromAddress"
  loc_00407ED2: 6860434000            push 00404360h ; "EMail"
  loc_00407ED7: 8B45DC                mov eax, var_24
  loc_00407EDA: 50                    push eax
  loc_00407EDB: FF1504104000          call [00401004h] ; rtcSaveSetting
  loc_00407EE1: 8D4DD8                lea ecx, var_28
  loc_00407EE4: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_00407EEA: 8D4DCC                lea ecx, var_34
  loc_00407EED: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_00407EF3: C745FC3E000000        mov var_4, 0000003Eh
  loc_00407EFA: 8B4D08                mov ecx, arg_8
  loc_00407EFD: 8B11                  mov edx, [ecx]
  loc_00407EFF: 8B4508                mov eax, arg_8
  loc_00407F02: 50                    push eax
  loc_00407F03: FF9224030000          call [edx+00000324h]
  loc_00407F09: 50                    push eax
  loc_00407F0A: 8D4DCC                lea ecx, var_34
  loc_00407F0D: 51                    push ecx
  loc_00407F0E: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_00407F14: 89853CFFFFFF          mov var_C4, eax
  loc_00407F1A: 8D55D8                lea edx, var_28
  loc_00407F1D: 52                    push edx
  loc_00407F1E: 8B853CFFFFFF          mov eax, var_C4
  loc_00407F24: 8B08                  mov ecx, [eax]
  loc_00407F26: 8B953CFFFFFF          mov edx, var_C4
  loc_00407F2C: 52                    push edx
  loc_00407F2D: FF91A0000000          call [ecx+000000A0h]
  loc_00407F33: DBE2                  fnclex
  loc_00407F35: 898538FFFFFF          mov var_C8, eax
  loc_00407F3B: 83BD38FFFFFF00        cmp var_C8, 00000000h
  loc_00407F42: 7D26                  jge 00407F6Ah
  loc_00407F44: 68A0000000            push 000000A0h
  loc_00407F49: 6840414000            push 00404140h
  loc_00407F4E: 8B853CFFFFFF          mov eax, var_C4
  loc_00407F54: 50                    push eax
  loc_00407F55: 8B8D38FFFFFF          mov ecx, var_C8
  loc_00407F5B: 51                    push ecx
  loc_00407F5C: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00407F62: 8985C8FEFFFF          mov var_138, eax
  loc_00407F68: EB0A                  jmp 00407F74h
  loc_00407F6A: C785C8FEFFFF00000000  mov var_138, 00000000h
  loc_00407F74: 8B55D8                mov edx, var_28
  loc_00407F77: 52                    push edx
  loc_00407F78: 68A4434000            push 004043A4h ; "RemoteHost"
  loc_00407F7D: 6860434000            push 00404360h ; "EMail"
  loc_00407F82: 8B45DC                mov eax, var_24
  loc_00407F85: 50                    push eax
  loc_00407F86: FF1504104000          call [00401004h] ; rtcSaveSetting
  loc_00407F8C: 8D4DD8                lea ecx, var_28
  loc_00407F8F: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_00407F95: 8D4DCC                lea ecx, var_34
  loc_00407F98: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_00407F9E: C745FC40000000        mov var_4, 00000040h
  loc_00407FA5: 8B4D08                mov ecx, arg_8
  loc_00407FA8: 8B11                  mov edx, [ecx]
  loc_00407FAA: 8B4508                mov eax, arg_8
  loc_00407FAD: 50                    push eax
  loc_00407FAE: FF9208030000          call [edx+00000308h]
  loc_00407FB4: 50                    push eax
  loc_00407FB5: 8D4DCC                lea ecx, var_34
  loc_00407FB8: 51                    push ecx
  loc_00407FB9: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_00407FBF: 89853CFFFFFF          mov var_C4, eax
  loc_00407FC5: 8D55D8                lea edx, var_28
  loc_00407FC8: 52                    push edx
  loc_00407FC9: 8B853CFFFFFF          mov eax, var_C4
  loc_00407FCF: 8B08                  mov ecx, [eax]
  loc_00407FD1: 8B953CFFFFFF          mov edx, var_C4
  loc_00407FD7: 52                    push edx
  loc_00407FD8: FF91A0000000          call [ecx+000000A0h]
  loc_00407FDE: DBE2                  fnclex
  loc_00407FE0: 898538FFFFFF          mov var_C8, eax
  loc_00407FE6: 83BD38FFFFFF00        cmp var_C8, 00000000h
  loc_00407FED: 7D26                  jge 00408015h
  loc_00407FEF: 68A0000000            push 000000A0h
  loc_00407FF4: 6840414000            push 00404140h
  loc_00407FF9: 8B853CFFFFFF          mov eax, var_C4
  loc_00407FFF: 50                    push eax
  loc_00408000: 8B8D38FFFFFF          mov ecx, var_C8
  loc_00408006: 51                    push ecx
  loc_00408007: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040800D: 8985C4FEFFFF          mov var_13C, eax
  loc_00408013: EB0A                  jmp 0040801Fh
  loc_00408015: C785C4FEFFFF00000000  mov var_13C, 00000000h
  loc_0040801F: 8B55D8                mov edx, var_28
  loc_00408022: 52                    push edx
  loc_00408023: 68C0434000            push 004043C0h ; "HTM"
  loc_00408028: 6860434000            push 00404360h ; "EMail"
  loc_0040802D: 8B45DC                mov eax, var_24
  loc_00408030: 50                    push eax
  loc_00408031: FF1504104000          call [00401004h] ; rtcSaveSetting
  loc_00408037: 8D4DD8                lea ecx, var_28
  loc_0040803A: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_00408040: 8D4DCC                lea ecx, var_34
  loc_00408043: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_00408049: C745FC42000000        mov var_4, 00000042h
  loc_00408050: 8B4D08                mov ecx, arg_8
  loc_00408053: 8B11                  mov edx, [ecx]
  loc_00408055: 8B4508                mov eax, arg_8
  loc_00408058: 50                    push eax
  loc_00408059: FF920C030000          call [edx+0000030Ch]
  loc_0040805F: 50                    push eax
  loc_00408060: 8D4DCC                lea ecx, var_34
  loc_00408063: 51                    push ecx
  loc_00408064: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_0040806A: 89853CFFFFFF          mov var_C4, eax
  loc_00408070: 8D55D8                lea edx, var_28
  loc_00408073: 52                    push edx
  loc_00408074: 8B853CFFFFFF          mov eax, var_C4
  loc_0040807A: 8B08                  mov ecx, [eax]
  loc_0040807C: 8B953CFFFFFF          mov edx, var_C4
  loc_00408082: 52                    push edx
  loc_00408083: FF91A0000000          call [ecx+000000A0h]
  loc_00408089: DBE2                  fnclex
  loc_0040808B: 898538FFFFFF          mov var_C8, eax
  loc_00408091: 83BD38FFFFFF00        cmp var_C8, 00000000h
  loc_00408098: 7D26                  jge 004080C0h
  loc_0040809A: 68A0000000            push 000000A0h
  loc_0040809F: 6840414000            push 00404140h
  loc_004080A4: 8B853CFFFFFF          mov eax, var_C4
  loc_004080AA: 50                    push eax
  loc_004080AB: 8B8D38FFFFFF          mov ecx, var_C8
  loc_004080B1: 51                    push ecx
  loc_004080B2: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_004080B8: 8985C0FEFFFF          mov var_140, eax
  loc_004080BE: EB0A                  jmp 004080CAh
  loc_004080C0: C785C0FEFFFF00000000  mov var_140, 00000000h
  loc_004080CA: 8B55D8                mov edx, var_28
  loc_004080CD: 52                    push edx
  loc_004080CE: 68CC434000            push 004043CCh ; "TXT"
  loc_004080D3: 6860434000            push 00404360h ; "EMail"
  loc_004080D8: 8B45DC                mov eax, var_24
  loc_004080DB: 50                    push eax
  loc_004080DC: FF1504104000          call [00401004h] ; rtcSaveSetting
  loc_004080E2: 8D4DD8                lea ecx, var_28
  loc_004080E5: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_004080EB: 8D4DCC                lea ecx, var_34
  loc_004080EE: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_004080F4: C745FC44000000        mov var_4, 00000044h
  loc_004080FB: FF1538114000          call [00401138h] ; rtcBeep
  loc_00408101: C745FC46000000        mov var_4, 00000046h
  loc_00408108: C7459004000280        mov var_70, 80020004h
  loc_0040810F: C745880A000000        mov var_78, 0000000Ah
  loc_00408116: C745A004000280        mov var_60, 80020004h
  loc_0040811D: C745980A000000        mov var_68, 0000000Ah
  loc_00408124: C78570FFFFFF2C444000  mov var_90, 0040442Ch ; "Configurações"
  loc_0040812E: C78568FFFFFF08000000  mov var_98, 00000008h
  loc_00408138: 8D9568FFFFFF          lea edx, var_98
  loc_0040813E: 8D4DA8                lea ecx, var_58
  loc_00408141: FF1594114000          call [00401194h] ; __vbaVarDup
  loc_00408147: C74580D8434000        mov var_80, 004043D8h ; "Configurações alteradas com sucesso !!!"
  loc_0040814E: C78578FFFFFF08000000  mov var_88, 00000008h
  loc_00408158: 8D9578FFFFFF          lea edx, var_88
  loc_0040815E: 8D4DB8                lea ecx, var_48
  loc_00408161: FF1594114000          call [00401194h] ; __vbaVarDup
  loc_00408167: 8D4D88                lea ecx, var_78
  loc_0040816A: 51                    push ecx
  loc_0040816B: 8D5598                lea edx, var_68
  loc_0040816E: 52                    push edx
  loc_0040816F: 8D45A8                lea eax, var_58
  loc_00408172: 50                    push eax
  loc_00408173: 6A40                  push 00000040h
  loc_00408175: 8D4DB8                lea ecx, var_48
  loc_00408178: 51                    push ecx
  loc_00408179: FF1580104000          call [00401080h] ; rtcMsgBox
  loc_0040817F: 8D5588                lea edx, var_78
  loc_00408182: 52                    push edx
  loc_00408183: 8D4598                lea eax, var_68
  loc_00408186: 50                    push eax
  loc_00408187: 8D4DA8                lea ecx, var_58
  loc_0040818A: 51                    push ecx
  loc_0040818B: 8D55B8                lea edx, var_48
  loc_0040818E: 52                    push edx
  loc_0040818F: 6A04                  push 00000004h
  loc_00408191: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_00408197: 83C414                add esp, 00000014h
  loc_0040819A: E9FD010000            jmp 0040839Ch
  loc_0040819F: C745FC4B000000        mov var_4, 0000004Bh
  loc_004081A6: BAA8404000            mov edx, 004040A8h ; "cmdOk_Click"
  loc_004081AB: 8D4DD4                lea ecx, var_2C
  loc_004081AE: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_004081B4: BA243E4000            mov edx, 00403E24h ; "frmConfigura"
  loc_004081B9: 8D4DD8                lea ecx, var_28
  loc_004081BC: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_004081C2: 8D45D4                lea eax, var_2C
  loc_004081C5: 50                    push eax
  loc_004081C6: 8D4DD8                lea ecx, var_28
  loc_004081C9: 51                    push ecx
  loc_004081CA: E801340000            call 0040B5D0h
  loc_004081CF: 89851CFFFFFF          mov var_E4, eax
  loc_004081D5: 8D55D4                lea edx, var_2C
  loc_004081D8: 52                    push edx
  loc_004081D9: 8D45D8                lea eax, var_28
  loc_004081DC: 50                    push eax
  loc_004081DD: 6A02                  push 00000002h
  loc_004081DF: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_004081E5: 83C40C                add esp, 0000000Ch
  loc_004081E8: 8B8D1CFFFFFF          mov ecx, var_E4
  loc_004081EE: 898DBCFEFFFF          mov var_144, ecx
  loc_004081F4: 83BDBCFEFFFF03        cmp var_144, 00000003h
  loc_004081FB: 7424                  jz 00408221h
  loc_004081FD: 83BDBCFEFFFF04        cmp var_144, 00000004h
  loc_00408204: 0F8472010000          jz 0040837Ch
  loc_0040820A: 83BDBCFEFFFF05        cmp var_144, 00000005h
  loc_00408211: 0F8476010000          jz 0040838Dh
  loc_00408217: E980010000            jmp 0040839Ch
  loc_0040821C: E97B010000            jmp 0040839Ch
  loc_00408221: C745FC4D000000        mov var_4, 0000004Dh
  loc_00408228: FF157C114000          call [0040117Ch] ; rtcErrObj
  loc_0040822E: 50                    push eax
  loc_0040822F: 8D55C8                lea edx, var_38
  loc_00408232: 52                    push edx
  loc_00408233: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_00408239: 898534FFFFFF          mov var_CC, eax
  loc_0040823F: C7459004000280        mov var_70, 80020004h
  loc_00408246: C745880A000000        mov var_78, 0000000Ah
  loc_0040824D: C745A004000280        mov var_60, 80020004h
  loc_00408254: C745980A000000        mov var_68, 0000000Ah
  loc_0040825B: C745B004000280        mov var_50, 80020004h
  loc_00408262: C745A80A000000        mov var_58, 0000000Ah
  loc_00408269: C745C004000280        mov var_40, 80020004h
  loc_00408270: C745B80A000000        mov var_48, 0000000Ah
  loc_00408277: FF157C114000          call [0040117Ch] ; rtcErrObj
  loc_0040827D: 50                    push eax
  loc_0040827E: 8D45CC                lea eax, var_34
  loc_00408281: 50                    push eax
  loc_00408282: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_00408288: 89853CFFFFFF          mov var_C4, eax
  loc_0040828E: 8D8D40FFFFFF          lea ecx, var_C0
  loc_00408294: 51                    push ecx
  loc_00408295: 8B953CFFFFFF          mov edx, var_C4
  loc_0040829B: 8B02                  mov eax, [edx]
  loc_0040829D: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_004082A3: 51                    push ecx
  loc_004082A4: FF501C                call [eax+0000001Ch]
  loc_004082A7: DBE2                  fnclex
  loc_004082A9: 898538FFFFFF          mov var_C8, eax
  loc_004082AF: 83BD38FFFFFF00        cmp var_C8, 00000000h
  loc_004082B6: 7D23                  jge 004082DBh
  loc_004082B8: 6A1C                  push 0000001Ch
  loc_004082BA: 68B8444000            push 004044B8h
  loc_004082BF: 8B953CFFFFFF          mov edx, var_C4
  loc_004082C5: 52                    push edx
  loc_004082C6: 8B8538FFFFFF          mov eax, var_C8
  loc_004082CC: 50                    push eax
  loc_004082CD: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_004082D3: 8985B8FEFFFF          mov var_148, eax
  loc_004082D9: EB0A                  jmp 004082E5h
  loc_004082DB: C785B8FEFFFF00000000  mov var_148, 00000000h
  loc_004082E5: 8D4D88                lea ecx, var_78
  loc_004082E8: 51                    push ecx
  loc_004082E9: 8D5598                lea edx, var_68
  loc_004082EC: 52                    push edx
  loc_004082ED: 8D45A8                lea eax, var_58
  loc_004082F0: 50                    push eax
  loc_004082F1: 8D4DB8                lea ecx, var_48
  loc_004082F4: 51                    push ecx
  loc_004082F5: 8B9540FFFFFF          mov edx, var_C0
  loc_004082FB: 52                    push edx
  loc_004082FC: 8B8534FFFFFF          mov eax, var_CC
  loc_00408302: 8B08                  mov ecx, [eax]
  loc_00408304: 8B9534FFFFFF          mov edx, var_CC
  loc_0040830A: 52                    push edx
  loc_0040830B: FF5144                call [ecx+00000044h]
  loc_0040830E: DBE2                  fnclex
  loc_00408310: 898530FFFFFF          mov var_D0, eax
  loc_00408316: 83BD30FFFFFF00        cmp var_D0, 00000000h
  loc_0040831D: 7D23                  jge 00408342h
  loc_0040831F: 6A44                  push 00000044h
  loc_00408321: 68B8444000            push 004044B8h
  loc_00408326: 8B8534FFFFFF          mov eax, var_CC
  loc_0040832C: 50                    push eax
  loc_0040832D: 8B8D30FFFFFF          mov ecx, var_D0
  loc_00408333: 51                    push ecx
  loc_00408334: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040833A: 8985B4FEFFFF          mov var_14C, eax
  loc_00408340: EB0A                  jmp 0040834Ch
  loc_00408342: C785B4FEFFFF00000000  mov var_14C, 00000000h
  loc_0040834C: 8D55C8                lea edx, var_38
  loc_0040834F: 52                    push edx
  loc_00408350: 8D45CC                lea eax, var_34
  loc_00408353: 50                    push eax
  loc_00408354: 6A02                  push 00000002h
  loc_00408356: FF1534104000          call [00401034h] ; __vbaFreeObjList
  loc_0040835C: 83C40C                add esp, 0000000Ch
  loc_0040835F: 8D4D88                lea ecx, var_78
  loc_00408362: 51                    push ecx
  loc_00408363: 8D5598                lea edx, var_68
  loc_00408366: 52                    push edx
  loc_00408367: 8D45A8                lea eax, var_58
  loc_0040836A: 50                    push eax
  loc_0040836B: 8D4DB8                lea ecx, var_48
  loc_0040836E: 51                    push ecx
  loc_0040836F: 6A04                  push 00000004h
  loc_00408371: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_00408377: 83C414                add esp, 00000014h
  loc_0040837A: EB20                  jmp 0040839Ch
  loc_0040837C: C745FC4F000000        mov var_4, 0000004Fh
  loc_00408383: 6AFE                  push FFFFFFFEh
  loc_00408385: FF1548104000          call [00401048h] ; __vbaResume
  loc_0040838B: EB0F                  jmp 0040839Ch
  loc_0040838D: C745FC51000000        mov var_4, 00000051h
  loc_00408394: 6AFF                  push FFFFFFFFh
  loc_00408396: FF1548104000          call [00401048h] ; __vbaResume
  loc_0040839C: FF1574104000          call [00401074h] ; __vbaExitProc
  loc_004083A2: 6805844000            push 00408405h ; "喋謈謂ࡍｑࡐ䖋诰襤" & Chr(13)
  loc_004083A7: EB46                  jmp 004083EFh
  loc_004083A9: 8D55D0                lea edx, var_30
  loc_004083AC: 52                    push edx
  loc_004083AD: 8D45D4                lea eax, var_2C
  loc_004083B0: 50                    push eax
  loc_004083B1: 8D4DD8                lea ecx, var_28
  loc_004083B4: 51                    push ecx
  loc_004083B5: 6A03                  push 00000003h
  loc_004083B7: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_004083BD: 83C410                add esp, 00000010h
  loc_004083C0: 8D55C8                lea edx, var_38
  loc_004083C3: 52                    push edx
  loc_004083C4: 8D45CC                lea eax, var_34
  loc_004083C7: 50                    push eax
  loc_004083C8: 6A02                  push 00000002h
  loc_004083CA: FF1534104000          call [00401034h] ; __vbaFreeObjList
  loc_004083D0: 83C40C                add esp, 0000000Ch
  loc_004083D3: 8D4D88                lea ecx, var_78
  loc_004083D6: 51                    push ecx
  loc_004083D7: 8D5598                lea edx, var_68
  loc_004083DA: 52                    push edx
  loc_004083DB: 8D45A8                lea eax, var_58
  loc_004083DE: 50                    push eax
  loc_004083DF: 8D4DB8                lea ecx, var_48
  loc_004083E2: 51                    push ecx
  loc_004083E3: 6A04                  push 00000004h
  loc_004083E5: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_004083EB: 83C414                add esp, 00000014h
  loc_004083EE: C3                    ret
  loc_004083EF: 8D8D20FFFFFF          lea ecx, var_E0
  loc_004083F5: FF1520104000          call [00401020h] ; __vbaFreeVar
  loc_004083FB: 8D4DDC                lea ecx, var_24
  loc_004083FE: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_00408404: C3                    ret
  loc_00408405: 8B5508                mov edx, arg_8
  loc_00408408: 8B02                  mov eax, [edx]
  loc_0040840A: 8B4D08                mov ecx, arg_8
  loc_0040840D: 51                    push ecx
  loc_0040840E: FF5008                call [eax+00000008h]
  loc_00408411: 8B45F0                mov eax, var_10
  loc_00408414: 8B4DE0                mov ecx, var_20
  loc_00408417: 64890D00000000        mov fs:[00000000h], ecx
  loc_0040841E: 5F                    pop edi
  loc_0040841F: 5E                    pop esi
  loc_00408420: 5B                    pop ebx
  loc_00408421: 8BE5                  mov esp, ebp
  loc_00408423: 5D                    pop ebp
  loc_00408424: C20400                retn 0004h
End Sub

Public Function CRIPTO(s, xave) '40A5B0
  loc_0040A5B0: 55                    push ebp
  loc_0040A5B1: 8BEC                  mov ebp, esp
  loc_0040A5B3: 83EC18                sub esp, 00000018h
  loc_0040A5B6: 68B61A4000            push 00401AB6h ; __vbaExceptHandler
  loc_0040A5BB: 64A100000000          mov eax, fs:[00000000h]
  loc_0040A5C1: 50                    push eax
  loc_0040A5C2: 64892500000000        mov fs:[00000000h], esp
  loc_0040A5C9: B8E4000000            mov eax, 000000E4h
  loc_0040A5CE: E8DD74FFFF            call 00401AB0h ; __vbaChkstk
  loc_0040A5D3: 53                    push ebx
  loc_0040A5D4: 56                    push esi
  loc_0040A5D5: 57                    push edi
  loc_0040A5D6: 8965E8                mov var_18, esp
  loc_0040A5D9: C745EC50174000        mov var_14, 00401750h
  loc_0040A5E0: C745F000000000        mov var_10, 00000000h
  loc_0040A5E7: C745F400000000        mov var_C, 00000000h
  loc_0040A5EE: 8B4508                mov eax, arg_8
  loc_0040A5F1: 8B08                  mov ecx, [eax]
  loc_0040A5F3: 8B5508                mov edx, arg_8
  loc_0040A5F6: 52                    push edx
  loc_0040A5F7: FF5104                call [ecx+00000004h]
  loc_0040A5FA: C745FC01000000        mov var_4, 00000001h
  loc_0040A601: 8B4514                mov eax, arg_14
  loc_0040A604: C70000000000          mov [eax], 00000000h
  loc_0040A60A: C745FC02000000        mov var_4, 00000002h
  loc_0040A611: 6A01                  push 00000001h
  loc_0040A613: FF1578104000          call [00401078h] ; __vbaOnError
  loc_0040A619: C745FC07000000        mov var_4, 00000007h
  loc_0040A620: BAB8464000            mov edx, 004046B8h
  loc_0040A625: 8D4DDC                lea ecx, var_24
  loc_0040A628: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040A62E: C745FC09000000        mov var_4, 00000009h
  loc_0040A635: 66C745D00100          mov var_30, 0001h
  loc_0040A63B: C745FC0B000000        mov var_4, 0000000Bh
  loc_0040A642: 8B4D10                mov ecx, arg_10
  loc_0040A645: 51                    push ecx
  loc_0040A646: FF1570104000          call [00401070h] ; rtcIsMissing
  loc_0040A64C: 0FBFD0                movsx edx, ax
  loc_0040A64F: 85D2                  test edx, edx
  loc_0040A651: 742A                  jz 0040A67Dh
  loc_0040A653: C745FC0C000000        mov var_4, 0000000Ch
  loc_0040A65A: C78574FFFFFFD4464000  mov var_8C, 004046D4h ; "CCLSW"
  loc_0040A664: C7856CFFFFFF08000000  mov var_94, 00000008h
  loc_0040A66E: 8D956CFFFFFF          lea edx, var_94
  loc_0040A674: 8B4D10                mov ecx, arg_10
  loc_0040A677: FF155C104000          call [0040105Ch] ; __vbaVargVarCopy
  loc_0040A67D: C745FC0F000000        mov var_4, 0000000Fh
  loc_0040A684: 8B450C                mov eax, arg_C
  loc_0040A687: 8B08                  mov ecx, [eax]
  loc_0040A689: 51                    push ecx
  loc_0040A68A: FF1528104000          call [00401028h] ; __vbaLenBstr
  loc_0040A690: 8BC8                  mov ecx, eax
  loc_0040A692: FF15D4104000          call [004010D4h] ; __vbaI2I4
  loc_0040A698: 66898520FFFFFF        mov var_E0, ax
  loc_0040A69F: 66C78524FFFFFF0100    mov var_DC, 0001h
  loc_0040A6A8: 66C745D80100          mov var_28, 0001h
  loc_0040A6AE: EB15                  jmp 0040A6C5h
  loc_0040A6B0: 668B55D8              mov dx, var_28
  loc_0040A6B4: 66039524FFFFFF        add dx, var_DC
  loc_0040A6BB: 0F805B040000          jo 0040AB1Ch
  loc_0040A6C1: 668955D8              mov var_28, dx
  loc_0040A6C5: 668B45D8              mov ax, var_28
  loc_0040A6C9: 663B8520FFFFFF        cmp ax, var_E0
  loc_0040A6D0: 0F8F8B010000          jg 0040A861h
  loc_0040A6D6: C745FC11000000        mov var_4, 00000011h
  loc_0040A6DD: 8B4DDC                mov ecx, var_24
  loc_0040A6E0: 898D44FFFFFF          mov var_BC, ecx
  loc_0040A6E6: C7853CFFFFFF08000000  mov var_C4, 00000008h
  loc_0040A6F0: C745B401000000        mov var_4C, 00000001h
  loc_0040A6F7: C745AC02000000        mov var_54, 00000002h
  loc_0040A6FE: C745A401000000        mov var_5C, 00000001h
  loc_0040A705: C7459C02000000        mov var_64, 00000002h
  loc_0040A70C: 8D55AC                lea edx, var_54
  loc_0040A70F: 52                    push edx
  loc_0040A710: 0FBF45D8              movsx eax, var_28
  loc_0040A714: 50                    push eax
  loc_0040A715: 8B4D0C                mov ecx, arg_C
  loc_0040A718: 8B11                  mov edx, [ecx]
  loc_0040A71A: 52                    push edx
  loc_0040A71B: FF15A0104000          call [004010A0h] ; rtcMidCharBstr
  loc_0040A721: 8BD0                  mov edx, eax
  loc_0040A723: 8D4DCC                lea ecx, var_34
  loc_0040A726: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040A72C: 50                    push eax
  loc_0040A72D: FF1538104000          call [00401038h] ; rtcAnsiValueBstr
  loc_0040A733: 668BF0                mov si, ax
  loc_0040A736: 8D459C                lea eax, var_64
  loc_0040A739: 50                    push eax
  loc_0040A73A: 0FBF4DD0              movsx ecx, var_30
  loc_0040A73E: 51                    push ecx
  loc_0040A73F: 8B5510                mov edx, arg_10
  loc_0040A742: 8D8D5CFFFFFF          lea ecx, var_A4
  loc_0040A748: FF151C104000          call [0040101Ch] ; __vbaVarVargNofree
  loc_0040A74E: 50                    push eax
  loc_0040A74F: 8D55C8                lea edx, var_38
  loc_0040A752: 52                    push edx
  loc_0040A753: FF1534114000          call [00401134h] ; __vbaStrVarVal
  loc_0040A759: 50                    push eax
  loc_0040A75A: FF15A0104000          call [004010A0h] ; rtcMidCharBstr
  loc_0040A760: 8BD0                  mov edx, eax
  loc_0040A762: 8D4DC4                lea ecx, var_3C
  loc_0040A765: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040A76B: 50                    push eax
  loc_0040A76C: FF1538104000          call [00401038h] ; rtcAnsiValueBstr
  loc_0040A772: 6633F0                xor si, ax
  loc_0040A775: 0FBFC6                movsx eax, si
  loc_0040A778: 50                    push eax
  loc_0040A779: 8D4D8C                lea ecx, var_74
  loc_0040A77C: 51                    push ecx
  loc_0040A77D: FF1524114000          call [00401124h] ; rtcVarBstrFromAnsi
  loc_0040A783: 8D953CFFFFFF          lea edx, var_C4
  loc_0040A789: 52                    push edx
  loc_0040A78A: 8D458C                lea eax, var_74
  loc_0040A78D: 50                    push eax
  loc_0040A78E: 8D8D7CFFFFFF          lea ecx, var_84
  loc_0040A794: 51                    push ecx
  loc_0040A795: FF158C114000          call [0040118Ch] ; __vbaVarAdd
  loc_0040A79B: 50                    push eax
  loc_0040A79C: FF1524104000          call [00401024h] ; __vbaStrVarMove
  loc_0040A7A2: 8BD0                  mov edx, eax
  loc_0040A7A4: 8D4DDC                lea ecx, var_24
  loc_0040A7A7: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040A7AD: 8D55C4                lea edx, var_3C
  loc_0040A7B0: 52                    push edx
  loc_0040A7B1: 8D45C8                lea eax, var_38
  loc_0040A7B4: 50                    push eax
  loc_0040A7B5: 8D4DCC                lea ecx, var_34
  loc_0040A7B8: 51                    push ecx
  loc_0040A7B9: 6A03                  push 00000003h
  loc_0040A7BB: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_0040A7C1: 83C410                add esp, 00000010h
  loc_0040A7C4: 8D957CFFFFFF          lea edx, var_84
  loc_0040A7CA: 52                    push edx
  loc_0040A7CB: 8D458C                lea eax, var_74
  loc_0040A7CE: 50                    push eax
  loc_0040A7CF: 8D4D9C                lea ecx, var_64
  loc_0040A7D2: 51                    push ecx
  loc_0040A7D3: 8D55AC                lea edx, var_54
  loc_0040A7D6: 52                    push edx
  loc_0040A7D7: 6A04                  push 00000004h
  loc_0040A7D9: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_0040A7DF: 83C414                add esp, 00000014h
  loc_0040A7E2: C745FC13000000        mov var_4, 00000013h
  loc_0040A7E9: 668B45D0              mov ax, var_30
  loc_0040A7ED: 66898564FFFFFF        mov var_9C, ax
  loc_0040A7F4: C7855CFFFFFF02800000  mov var_A4, 00008002h
  loc_0040A7FE: 8D8D5CFFFFFF          lea ecx, var_A4
  loc_0040A804: 51                    push ecx
  loc_0040A805: 8B5510                mov edx, arg_10
  loc_0040A808: 8D8D6CFFFFFF          lea ecx, var_94
  loc_0040A80E: FF151C104000          call [0040101Ch] ; __vbaVarVargNofree
  loc_0040A814: 50                    push eax
  loc_0040A815: 8D55AC                lea edx, var_54
  loc_0040A818: 52                    push edx
  loc_0040A819: FF1560104000          call [00401060h] ; __vbaLenVar
  loc_0040A81F: 50                    push eax
  loc_0040A820: FF15D0104000          call [004010D0h] ; __vbaVarTstEq
  loc_0040A826: 0FBFC0                movsx eax, ax
  loc_0040A829: 85C0                  test eax, eax
  loc_0040A82B: 740F                  jz 0040A83Ch
  loc_0040A82D: C745FC14000000        mov var_4, 00000014h
  loc_0040A834: 66C745D00100          mov var_30, 0001h
  loc_0040A83A: EB19                  jmp 0040A855h
  loc_0040A83C: C745FC16000000        mov var_4, 00000016h
  loc_0040A843: 668B4DD0              mov cx, var_30
  loc_0040A847: 6683C101              add cx, 0001h
  loc_0040A84B: 0F80CB020000          jo 0040AB1Ch
  loc_0040A851: 66894DD0              mov var_30, cx
  loc_0040A855: C745FC19000000        mov var_4, 00000019h
  loc_0040A85C: E94FFEFFFF            jmp 0040A6B0h
  loc_0040A861: C745FC1B000000        mov var_4, 0000001Bh
  loc_0040A868: 8B55DC                mov edx, var_24
  loc_0040A86B: 8D4DD4                lea ecx, var_2C
  loc_0040A86E: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040A874: E906020000            jmp 0040AA7Fh
  loc_0040A879: C745FC1E000000        mov var_4, 0000001Eh
  loc_0040A880: BAC0464000            mov edx, 004046C0h ; "CRIPTO"
  loc_0040A885: 8D4DC8                lea ecx, var_38
  loc_0040A888: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040A88E: BA243E4000            mov edx, 00403E24h ; "frmConfigura"
  loc_0040A893: 8D4DCC                lea ecx, var_34
  loc_0040A896: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040A89C: 8D55C8                lea edx, var_38
  loc_0040A89F: 52                    push edx
  loc_0040A8A0: 8D45CC                lea eax, var_34
  loc_0040A8A3: 50                    push eax
  loc_0040A8A4: E8270D0000            call 0040B5D0h
  loc_0040A8A9: 89851CFFFFFF          mov var_E4, eax
  loc_0040A8AF: 8D4DC8                lea ecx, var_38
  loc_0040A8B2: 51                    push ecx
  loc_0040A8B3: 8D55CC                lea edx, var_34
  loc_0040A8B6: 52                    push edx
  loc_0040A8B7: 6A02                  push 00000002h
  loc_0040A8B9: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_0040A8BF: 83C40C                add esp, 0000000Ch
  loc_0040A8C2: 8B851CFFFFFF          mov eax, var_E4
  loc_0040A8C8: 898504FFFFFF          mov var_FC, eax
  loc_0040A8CE: 83BD04FFFFFF03        cmp var_FC, 00000003h
  loc_0040A8D5: 7424                  jz 0040A8FBh
  loc_0040A8D7: 83BD04FFFFFF04        cmp var_FC, 00000004h
  loc_0040A8DE: 0F847B010000          jz 0040AA5Fh
  loc_0040A8E4: 83BD04FFFFFF05        cmp var_FC, 00000005h
  loc_0040A8EB: 0F847F010000          jz 0040AA70h
  loc_0040A8F1: E989010000            jmp 0040AA7Fh
  loc_0040A8F6: E984010000            jmp 0040AA7Fh
  loc_0040A8FB: C745FC20000000        mov var_4, 00000020h
  loc_0040A902: FF157C114000          call [0040117Ch] ; rtcErrObj
  loc_0040A908: 50                    push eax
  loc_0040A909: 8D4DBC                lea ecx, var_44
  loc_0040A90C: 51                    push ecx
  loc_0040A90D: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_0040A913: 89852CFFFFFF          mov var_D4, eax
  loc_0040A919: C7458404000280        mov var_7C, 80020004h
  loc_0040A920: C7857CFFFFFF0A000000  mov var_84, 0000000Ah
  loc_0040A92A: C7459404000280        mov var_6C, 80020004h
  loc_0040A931: C7458C0A000000        mov var_74, 0000000Ah
  loc_0040A938: C745A404000280        mov var_5C, 80020004h
  loc_0040A93F: C7459C0A000000        mov var_64, 0000000Ah
  loc_0040A946: C745B404000280        mov var_4C, 80020004h
  loc_0040A94D: C745AC0A000000        mov var_54, 0000000Ah
  loc_0040A954: FF157C114000          call [0040117Ch] ; rtcErrObj
  loc_0040A95A: 50                    push eax
  loc_0040A95B: 8D55C0                lea edx, var_40
  loc_0040A95E: 52                    push edx
  loc_0040A95F: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_0040A965: 898534FFFFFF          mov var_CC, eax
  loc_0040A96B: 8D8538FFFFFF          lea eax, var_C8
  loc_0040A971: 50                    push eax
  loc_0040A972: 8B8D34FFFFFF          mov ecx, var_CC
  loc_0040A978: 8B11                  mov edx, [ecx]
  loc_0040A97A: 8B8534FFFFFF          mov eax, var_CC
  loc_0040A980: 50                    push eax
  loc_0040A981: FF521C                call [edx+0000001Ch]
  loc_0040A984: DBE2                  fnclex
  loc_0040A986: 898530FFFFFF          mov var_D0, eax
  loc_0040A98C: 83BD30FFFFFF00        cmp var_D0, 00000000h
  loc_0040A993: 7D23                  jge 0040A9B8h
  loc_0040A995: 6A1C                  push 0000001Ch
  loc_0040A997: 68B8444000            push 004044B8h
  loc_0040A99C: 8B8D34FFFFFF          mov ecx, var_CC
  loc_0040A9A2: 51                    push ecx
  loc_0040A9A3: 8B9530FFFFFF          mov edx, var_D0
  loc_0040A9A9: 52                    push edx
  loc_0040A9AA: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040A9B0: 898500FFFFFF          mov var_100, eax
  loc_0040A9B6: EB0A                  jmp 0040A9C2h
  loc_0040A9B8: C78500FFFFFF00000000  mov var_100, 00000000h
  loc_0040A9C2: 8D857CFFFFFF          lea eax, var_84
  loc_0040A9C8: 50                    push eax
  loc_0040A9C9: 8D4D8C                lea ecx, var_74
  loc_0040A9CC: 51                    push ecx
  loc_0040A9CD: 8D559C                lea edx, var_64
  loc_0040A9D0: 52                    push edx
  loc_0040A9D1: 8D45AC                lea eax, var_54
  loc_0040A9D4: 50                    push eax
  loc_0040A9D5: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0040A9DB: 51                    push ecx
  loc_0040A9DC: 8B952CFFFFFF          mov edx, var_D4
  loc_0040A9E2: 8B02                  mov eax, [edx]
  loc_0040A9E4: 8B8D2CFFFFFF          mov ecx, var_D4
  loc_0040A9EA: 51                    push ecx
  loc_0040A9EB: FF5044                call [eax+00000044h]
  loc_0040A9EE: DBE2                  fnclex
  loc_0040A9F0: 898528FFFFFF          mov var_D8, eax
  loc_0040A9F6: 83BD28FFFFFF00        cmp var_D8, 00000000h
  loc_0040A9FD: 7D23                  jge 0040AA22h
  loc_0040A9FF: 6A44                  push 00000044h
  loc_0040AA01: 68B8444000            push 004044B8h
  loc_0040AA06: 8B952CFFFFFF          mov edx, var_D4
  loc_0040AA0C: 52                    push edx
  loc_0040AA0D: 8B8528FFFFFF          mov eax, var_D8
  loc_0040AA13: 50                    push eax
  loc_0040AA14: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040AA1A: 8985FCFEFFFF          mov var_104, eax
  loc_0040AA20: EB0A                  jmp 0040AA2Ch
  loc_0040AA22: C785FCFEFFFF00000000  mov var_104, 00000000h
  loc_0040AA2C: 8D4DBC                lea ecx, var_44
  loc_0040AA2F: 51                    push ecx
  loc_0040AA30: 8D55C0                lea edx, var_40
  loc_0040AA33: 52                    push edx
  loc_0040AA34: 6A02                  push 00000002h
  loc_0040AA36: FF1534104000          call [00401034h] ; __vbaFreeObjList
  loc_0040AA3C: 83C40C                add esp, 0000000Ch
  loc_0040AA3F: 8D857CFFFFFF          lea eax, var_84
  loc_0040AA45: 50                    push eax
  loc_0040AA46: 8D4D8C                lea ecx, var_74
  loc_0040AA49: 51                    push ecx
  loc_0040AA4A: 8D559C                lea edx, var_64
  loc_0040AA4D: 52                    push edx
  loc_0040AA4E: 8D45AC                lea eax, var_54
  loc_0040AA51: 50                    push eax
  loc_0040AA52: 6A04                  push 00000004h
  loc_0040AA54: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_0040AA5A: 83C414                add esp, 00000014h
  loc_0040AA5D: EB20                  jmp 0040AA7Fh
  loc_0040AA5F: C745FC22000000        mov var_4, 00000022h
  loc_0040AA66: 6AFE                  push FFFFFFFEh
  loc_0040AA68: FF1548104000          call [00401048h] ; __vbaResume
  loc_0040AA6E: EB0F                  jmp 0040AA7Fh
  loc_0040AA70: C745FC24000000        mov var_4, 00000024h
  loc_0040AA77: 6AFF                  push FFFFFFFFh
  loc_0040AA79: FF1548104000          call [00401048h] ; __vbaResume
  loc_0040AA7F: FF1574104000          call [00401074h] ; __vbaExitProc
  loc_0040AA85: 68F2AA4000            push 0040AAF2h ; "喋謈謂ࡍｑࡐ喋謔푅ʉ䖋诰襤" & Chr(13)
  loc_0040AA8A: EB5C                  jmp 0040AAE8h
  loc_0040AA8C: 8B4DF0                mov ecx, var_10
  loc_0040AA8F: 83E104                and ecx, 00000004h
  loc_0040AA92: 85C9                  test ecx, ecx
  loc_0040AA94: 7409                  jz 0040AA9Fh
  loc_0040AA96: 8D4DD4                lea ecx, var_2C
  loc_0040AA99: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040AA9F: 8D55C4                lea edx, var_3C
  loc_0040AAA2: 52                    push edx
  loc_0040AAA3: 8D45C8                lea eax, var_38
  loc_0040AAA6: 50                    push eax
  loc_0040AAA7: 8D4DCC                lea ecx, var_34
  loc_0040AAAA: 51                    push ecx
  loc_0040AAAB: 6A03                  push 00000003h
  loc_0040AAAD: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_0040AAB3: 83C410                add esp, 00000010h
  loc_0040AAB6: 8D55BC                lea edx, var_44
  loc_0040AAB9: 52                    push edx
  loc_0040AABA: 8D45C0                lea eax, var_40
  loc_0040AABD: 50                    push eax
  loc_0040AABE: 6A02                  push 00000002h
  loc_0040AAC0: FF1534104000          call [00401034h] ; __vbaFreeObjList
  loc_0040AAC6: 83C40C                add esp, 0000000Ch
  loc_0040AAC9: 8D8D7CFFFFFF          lea ecx, var_84
  loc_0040AACF: 51                    push ecx
  loc_0040AAD0: 8D558C                lea edx, var_74
  loc_0040AAD3: 52                    push edx
  loc_0040AAD4: 8D459C                lea eax, var_64
  loc_0040AAD7: 50                    push eax
  loc_0040AAD8: 8D4DAC                lea ecx, var_54
  loc_0040AADB: 51                    push ecx
  loc_0040AADC: 6A04                  push 00000004h
  loc_0040AADE: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_0040AAE4: 83C414                add esp, 00000014h
  loc_0040AAE7: C3                    ret
  loc_0040AAE8: 8D4DDC                lea ecx, var_24
  loc_0040AAEB: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040AAF1: C3                    ret
  loc_0040AAF2: 8B5508                mov edx, arg_8
  loc_0040AAF5: 8B02                  mov eax, [edx]
  loc_0040AAF7: 8B4D08                mov ecx, arg_8
  loc_0040AAFA: 51                    push ecx
  loc_0040AAFB: FF5008                call [eax+00000008h]
  loc_0040AAFE: 8B5514                mov edx, arg_14
  loc_0040AB01: 8B45D4                mov eax, var_2C
  loc_0040AB04: 8902                  mov [edx], eax
  loc_0040AB06: 8B45F0                mov eax, var_10
  loc_0040AB09: 8B4DE0                mov ecx, var_20
  loc_0040AB0C: 64890D00000000        mov fs:[00000000h], ecx
  loc_0040AB13: 5F                    pop edi
  loc_0040AB14: 5E                    pop esi
  loc_0040AB15: 5B                    pop ebx
  loc_0040AB16: 8BE5                  mov esp, ebp
  loc_0040AB18: 5D                    pop ebp
  loc_0040AB19: C21000                retn 0010h
End Function

Private Sub Proc_0_5_408BA0() '408BA0
  loc_00408BA0: 55                    push ebp
  loc_00408BA1: 8BEC                  mov ebp, esp
  loc_00408BA3: 83EC18                sub esp, 00000018h
  loc_00408BA6: 68B61A4000            push 00401AB6h ; __vbaExceptHandler
  loc_00408BAB: 64A100000000          mov eax, fs:[00000000h]
  loc_00408BB1: 50                    push eax
  loc_00408BB2: 64892500000000        mov fs:[00000000h], esp
  loc_00408BB9: B85C010000            mov eax, 0000015Ch
  loc_00408BBE: E8ED8EFFFF            call 00401AB0h ; __vbaChkstk
  loc_00408BC3: 53                    push ebx
  loc_00408BC4: 56                    push esi
  loc_00408BC5: 57                    push edi
  loc_00408BC6: 8965E8                mov var_18, esp
  loc_00408BC9: C745ECB8144000        mov var_14, 004014B8h
  loc_00408BD0: C745F000000000        mov var_10, 00000000h
  loc_00408BD7: C745F400000000        mov var_C, 00000000h
  loc_00408BDE: C745FC01000000        mov var_4, 00000001h
  loc_00408BE5: C745FC02000000        mov var_4, 00000002h
  loc_00408BEC: 6A01                  push 00000001h
  loc_00408BEE: FF1578104000          call [00401078h] ; __vbaOnError
  loc_00408BF4: C745FC05000000        mov var_4, 00000005h
  loc_00408BFB: 8B4508                mov eax, arg_8
  loc_00408BFE: 8B08                  mov ecx, [eax]
  loc_00408C00: 8B5508                mov edx, arg_8
  loc_00408C03: 52                    push edx
  loc_00408C04: FF9100030000          call [ecx+00000300h]
  loc_00408C0A: 50                    push eax
  loc_00408C0B: 8D45C4                lea eax, var_3C
  loc_00408C0E: 50                    push eax
  loc_00408C0F: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_00408C15: 898504FFFFFF          mov var_FC, eax
  loc_00408C1B: 8D8D0CFFFFFF          lea ecx, var_F4
  loc_00408C21: 51                    push ecx
  loc_00408C22: 8B9504FFFFFF          mov edx, var_FC
  loc_00408C28: 8B02                  mov eax, [edx]
  loc_00408C2A: 8B8D04FFFFFF          mov ecx, var_FC
  loc_00408C30: 51                    push ecx
  loc_00408C31: FF90E0000000          call [eax+000000E0h]
  loc_00408C37: DBE2                  fnclex
  loc_00408C39: 898500FFFFFF          mov var_100, eax
  loc_00408C3F: 83BD00FFFFFF00        cmp var_100, 00000000h
  loc_00408C46: 7D26                  jge 00408C6Eh
  loc_00408C48: 68E0000000            push 000000E0h
  loc_00408C4D: 68C0404000            push 004040C0h
  loc_00408C52: 8B9504FFFFFF          mov edx, var_FC
  loc_00408C58: 52                    push edx
  loc_00408C59: 8B8500FFFFFF          mov eax, var_100
  loc_00408C5F: 50                    push eax
  loc_00408C60: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00408C66: 8985C4FEFFFF          mov var_13C, eax
  loc_00408C6C: EB0A                  jmp 00408C78h
  loc_00408C6E: C785C4FEFFFF00000000  mov var_13C, 00000000h
  loc_00408C78: C78538FFFFFFE4404000  mov var_C8, 004040E4h ; "LOTOMANIA"
  loc_00408C82: C78530FFFFFF08000000  mov var_D0, 00000008h
  loc_00408C8C: 8D9530FFFFFF          lea edx, var_D0
  loc_00408C92: 8D4DA0                lea ecx, var_60
  loc_00408C95: FF1594114000          call [00401194h] ; __vbaVarDup
  loc_00408C9B: C78548FFFFFFD4404000  mov var_B8, 004040D4h ; "LOTO"
  loc_00408CA5: C78540FFFFFF08000000  mov var_C0, 00000008h
  loc_00408CAF: 8D9540FFFFFF          lea edx, var_C0
  loc_00408CB5: 8D4DB0                lea ecx, var_50
  loc_00408CB8: FF1594114000          call [00401194h] ; __vbaVarDup
  loc_00408CBE: 668B8D0CFFFFFF        mov cx, var_F4
  loc_00408CC5: 66898D58FFFFFF        mov var_A8, cx
  loc_00408CCC: C78550FFFFFF0B000000  mov var_B0, 0000000Bh
  loc_00408CD6: 8D55A0                lea edx, var_60
  loc_00408CD9: 52                    push edx
  loc_00408CDA: 8D45B0                lea eax, var_50
  loc_00408CDD: 50                    push eax
  loc_00408CDE: 8D8D50FFFFFF          lea ecx, var_B0
  loc_00408CE4: 51                    push ecx
  loc_00408CE5: 8D5590                lea edx, var_70
  loc_00408CE8: 52                    push edx
  loc_00408CE9: FF156C114000          call [0040116Ch] ; rtcImmediateIf
  loc_00408CEF: 8D4590                lea eax, var_70
  loc_00408CF2: 50                    push eax
  loc_00408CF3: FF1524104000          call [00401024h] ; __vbaStrVarMove
  loc_00408CF9: 8BD0                  mov edx, eax
  loc_00408CFB: 8D4DD4                lea ecx, var_2C
  loc_00408CFE: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_00408D04: 8D4DC4                lea ecx, var_3C
  loc_00408D07: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_00408D0D: 8D4D90                lea ecx, var_70
  loc_00408D10: 51                    push ecx
  loc_00408D11: 8D55A0                lea edx, var_60
  loc_00408D14: 52                    push edx
  loc_00408D15: 8D45B0                lea eax, var_50
  loc_00408D18: 50                    push eax
  loc_00408D19: 8D8D50FFFFFF          lea ecx, var_B0
  loc_00408D1F: 51                    push ecx
  loc_00408D20: 6A04                  push 00000004h
  loc_00408D22: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_00408D28: 83C414                add esp, 00000014h
  loc_00408D2B: C745FC07000000        mov var_4, 00000007h
  loc_00408D32: C78558FFFFFF54424000  mov var_A8, 00404254h ; "200.173.122.18"
  loc_00408D3C: C78550FFFFFF08000000  mov var_B0, 00000008h
  loc_00408D46: B810000000            mov eax, 00000010h
  loc_00408D4B: E8608DFFFF            call 00401AB0h ; __vbaChkstk
  loc_00408D50: 8BD4                  mov edx, esp
  loc_00408D52: 8B8550FFFFFF          mov eax, var_B0
  loc_00408D58: 8902                  mov [edx], eax
  loc_00408D5A: 8B8D54FFFFFF          mov ecx, var_AC
  loc_00408D60: 894A04                mov [edx+00000004h], ecx
  loc_00408D63: 8B8558FFFFFF          mov eax, var_A8
  loc_00408D69: 894208                mov [edx+00000008h], eax
  loc_00408D6C: 8B8D5CFFFFFF          mov ecx, var_A4
  loc_00408D72: 894A0C                mov [edx+0000000Ch], ecx
  loc_00408D75: 68DC414000            push 004041DCh ; "Nm_Server"
  loc_00408D7A: 68C8414000            push 004041C8h ; "Conexao"
  loc_00408D7F: 8B55D4                mov edx, var_2C
  loc_00408D82: 52                    push edx
  loc_00408D83: FF1588114000          call [00401188h] ; rtcGetSetting
  loc_00408D89: 8BD0                  mov edx, eax
  loc_00408D8B: 8D4DD0                lea ecx, var_30
  loc_00408D8E: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_00408D94: 8BD0                  mov edx, eax
  loc_00408D96: 8B4D08                mov ecx, arg_8
  loc_00408D99: 83C134                add ecx, 00000034h
  loc_00408D9C: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_00408DA2: 8D4DD0                lea ecx, var_30
  loc_00408DA5: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_00408DAB: C745FC09000000        mov var_4, 00000009h
  loc_00408DB2: C78558FFFFFF90454000  mov var_A8, 00404590h ; "dbBINGO"
  loc_00408DBC: C78550FFFFFF08000000  mov var_B0, 00000008h
  loc_00408DC6: B810000000            mov eax, 00000010h
  loc_00408DCB: E8E08CFFFF            call 00401AB0h ; __vbaChkstk
  loc_00408DD0: 8BC4                  mov eax, esp
  loc_00408DD2: 8B8D50FFFFFF          mov ecx, var_B0
  loc_00408DD8: 8908                  mov [eax], ecx
  loc_00408DDA: 8B9554FFFFFF          mov edx, var_AC
  loc_00408DE0: 895004                mov [eax+00000004h], edx
  loc_00408DE3: 8B8D58FFFFFF          mov ecx, var_A8
  loc_00408DE9: 894808                mov [eax+00000008h], ecx
  loc_00408DEC: 8B955CFFFFFF          mov edx, var_A4
  loc_00408DF2: 89500C                mov [eax+0000000Ch], edx
  loc_00408DF5: 68F4414000            push 004041F4h ; "Nm_Database"
  loc_00408DFA: 68C8414000            push 004041C8h ; "Conexao"
  loc_00408DFF: 8B45D4                mov eax, var_2C
  loc_00408E02: 50                    push eax
  loc_00408E03: FF1588114000          call [00401188h] ; rtcGetSetting
  loc_00408E09: 8BD0                  mov edx, eax
  loc_00408E0B: 8D4DD0                lea ecx, var_30
  loc_00408E0E: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_00408E14: 8BD0                  mov edx, eax
  loc_00408E16: 8B4D08                mov ecx, arg_8
  loc_00408E19: 83C138                add ecx, 00000038h
  loc_00408E1C: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_00408E22: 8D4DD0                lea ecx, var_30
  loc_00408E25: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_00408E2B: C745FC0B000000        mov var_4, 0000000Bh
  loc_00408E32: C745B804000280        mov var_48, 80020004h
  loc_00408E39: C745B00A000000        mov var_50, 0000000Ah
  loc_00408E40: BAA4454000            mov edx, 004045A4h ; "sa"
  loc_00408E45: 8D4DD0                lea ecx, var_30
  loc_00408E48: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_00408E4E: 8D4DCC                lea ecx, var_34
  loc_00408E51: 51                    push ecx
  loc_00408E52: 8D55B0                lea edx, var_50
  loc_00408E55: 52                    push edx
  loc_00408E56: 8D45D0                lea eax, var_30
  loc_00408E59: 50                    push eax
  loc_00408E5A: 8B4D08                mov ecx, arg_8
  loc_00408E5D: 8B11                  mov edx, [ecx]
  loc_00408E5F: 8B4508                mov eax, arg_8
  loc_00408E62: 50                    push eax
  loc_00408E63: FF92F8060000          call [edx+000006F8h]
  loc_00408E69: 898504FFFFFF          mov var_FC, eax
  loc_00408E6F: 83BD04FFFFFF00        cmp var_FC, 00000000h
  loc_00408E76: 7D23                  jge 00408E9Bh
  loc_00408E78: 68F8060000            push 000006F8h
  loc_00408E7D: 68783E4000            push 00403E78h ; "൭蠭棓䋩ᢤ㠧�麊仚㎭暙ᇏಷꨀ怀鏓慌敢㍬"
  loc_00408E82: 8B4D08                mov ecx, arg_8
  loc_00408E85: 51                    push ecx
  loc_00408E86: 8B9504FFFFFF          mov edx, var_FC
  loc_00408E8C: 52                    push edx
  loc_00408E8D: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00408E93: 8985C0FEFFFF          mov var_140, eax
  loc_00408E99: EB0A                  jmp 00408EA5h
  loc_00408E9B: C785C0FEFFFF00000000  mov var_140, 00000000h
  loc_00408EA5: 8B45CC                mov eax, var_34
  loc_00408EA8: 8985CCFEFFFF          mov var_134, eax
  loc_00408EAE: C745CC00000000        mov var_34, 00000000h
  loc_00408EB5: 8B8DCCFEFFFF          mov ecx, var_134
  loc_00408EBB: 894DA8                mov var_58, ecx
  loc_00408EBE: C745A008000000        mov var_60, 00000008h
  loc_00408EC5: B810000000            mov eax, 00000010h
  loc_00408ECA: E8E18BFFFF            call 00401AB0h ; __vbaChkstk
  loc_00408ECF: 8BD4                  mov edx, esp
  loc_00408ED1: 8B45A0                mov eax, var_60
  loc_00408ED4: 8902                  mov [edx], eax
  loc_00408ED6: 8B4DA4                mov ecx, var_5C
  loc_00408ED9: 894A04                mov [edx+00000004h], ecx
  loc_00408EDC: 8B45A8                mov eax, var_58
  loc_00408EDF: 894208                mov [edx+00000008h], eax
  loc_00408EE2: 8B4DAC                mov ecx, var_54
  loc_00408EE5: 894A0C                mov [edx+0000000Ch], ecx
  loc_00408EE8: 6810424000            push 00404210h ; "User"
  loc_00408EED: 68C8414000            push 004041C8h ; "Conexao"
  loc_00408EF2: 8B55D4                mov edx, var_2C
  loc_00408EF5: 52                    push edx
  loc_00408EF6: FF1588114000          call [00401188h] ; rtcGetSetting
  loc_00408EFC: 8BD0                  mov edx, eax
  loc_00408EFE: 8D4DC8                lea ecx, var_38
  loc_00408F01: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_00408F07: 8BD0                  mov edx, eax
  loc_00408F09: 8B4D08                mov ecx, arg_8
  loc_00408F0C: 83C13C                add ecx, 0000003Ch
  loc_00408F0F: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_00408F15: 8D45C8                lea eax, var_38
  loc_00408F18: 50                    push eax
  loc_00408F19: 8D4DD0                lea ecx, var_30
  loc_00408F1C: 51                    push ecx
  loc_00408F1D: 6A02                  push 00000002h
  loc_00408F1F: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_00408F25: 83C40C                add esp, 0000000Ch
  loc_00408F28: 8D55A0                lea edx, var_60
  loc_00408F2B: 52                    push edx
  loc_00408F2C: 8D45B0                lea eax, var_50
  loc_00408F2F: 50                    push eax
  loc_00408F30: 6A02                  push 00000002h
  loc_00408F32: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_00408F38: 83C40C                add esp, 0000000Ch
  loc_00408F3B: C745FC0D000000        mov var_4, 0000000Dh
  loc_00408F42: C745B804000280        mov var_48, 80020004h
  loc_00408F49: C745B00A000000        mov var_50, 0000000Ah
  loc_00408F50: BAB0454000            mov edx, 004045B0h ; "meta23408651"
  loc_00408F55: 8D4DD0                lea ecx, var_30
  loc_00408F58: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_00408F5E: 8D4DCC                lea ecx, var_34
  loc_00408F61: 51                    push ecx
  loc_00408F62: 8D55B0                lea edx, var_50
  loc_00408F65: 52                    push edx
  loc_00408F66: 8D45D0                lea eax, var_30
  loc_00408F69: 50                    push eax
  loc_00408F6A: 8B4D08                mov ecx, arg_8
  loc_00408F6D: 8B11                  mov edx, [ecx]
  loc_00408F6F: 8B4508                mov eax, arg_8
  loc_00408F72: 50                    push eax
  loc_00408F73: FF92F8060000          call [edx+000006F8h]
  loc_00408F79: 898504FFFFFF          mov var_FC, eax
  loc_00408F7F: 83BD04FFFFFF00        cmp var_FC, 00000000h
  loc_00408F86: 7D23                  jge 00408FABh
  loc_00408F88: 68F8060000            push 000006F8h
  loc_00408F8D: 68783E4000            push 00403E78h ; "൭蠭棓䋩ᢤ㠧�麊仚㎭暙ᇏಷꨀ怀鏓慌敢㍬"
  loc_00408F92: 8B4D08                mov ecx, arg_8
  loc_00408F95: 51                    push ecx
  loc_00408F96: 8B9504FFFFFF          mov edx, var_FC
  loc_00408F9C: 52                    push edx
  loc_00408F9D: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00408FA3: 8985BCFEFFFF          mov var_144, eax
  loc_00408FA9: EB0A                  jmp 00408FB5h
  loc_00408FAB: C785BCFEFFFF00000000  mov var_144, 00000000h
  loc_00408FB5: 8B45CC                mov eax, var_34
  loc_00408FB8: 8985C8FEFFFF          mov var_138, eax
  loc_00408FBE: C745CC00000000        mov var_34, 00000000h
  loc_00408FC5: 8B8DC8FEFFFF          mov ecx, var_138
  loc_00408FCB: 894DA8                mov var_58, ecx
  loc_00408FCE: C745A008000000        mov var_60, 00000008h
  loc_00408FD5: B810000000            mov eax, 00000010h
  loc_00408FDA: E8D18AFFFF            call 00401AB0h ; __vbaChkstk
  loc_00408FDF: 8BD4                  mov edx, esp
  loc_00408FE1: 8B45A0                mov eax, var_60
  loc_00408FE4: 8902                  mov [edx], eax
  loc_00408FE6: 8B4DA4                mov ecx, var_5C
  loc_00408FE9: 894A04                mov [edx+00000004h], ecx
  loc_00408FEC: 8B45A8                mov eax, var_58
  loc_00408FEF: 894208                mov [edx+00000008h], eax
  loc_00408FF2: 8B4DAC                mov ecx, var_54
  loc_00408FF5: 894A0C                mov [edx+0000000Ch], ecx
  loc_00408FF8: 6820424000            push 00404220h ; "Password"
  loc_00408FFD: 68C8414000            push 004041C8h ; "Conexao"
  loc_00409002: 8B55D4                mov edx, var_2C
  loc_00409005: 52                    push edx
  loc_00409006: FF1588114000          call [00401188h] ; rtcGetSetting
  loc_0040900C: 8BD0                  mov edx, eax
  loc_0040900E: 8D4DC8                lea ecx, var_38
  loc_00409011: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_00409017: 8BD0                  mov edx, eax
  loc_00409019: 8B4D08                mov ecx, arg_8
  loc_0040901C: 83C140                add ecx, 00000040h
  loc_0040901F: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_00409025: 8D45C8                lea eax, var_38
  loc_00409028: 50                    push eax
  loc_00409029: 8D4DD0                lea ecx, var_30
  loc_0040902C: 51                    push ecx
  loc_0040902D: 6A02                  push 00000002h
  loc_0040902F: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_00409035: 83C40C                add esp, 0000000Ch
  loc_00409038: 8D55A0                lea edx, var_60
  loc_0040903B: 52                    push edx
  loc_0040903C: 8D45B0                lea eax, var_50
  loc_0040903F: 50                    push eax
  loc_00409040: 6A02                  push 00000002h
  loc_00409042: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_00409048: 83C40C                add esp, 0000000Ch
  loc_0040904B: C745FC0F000000        mov var_4, 0000000Fh
  loc_00409052: C78558FFFFFFE0454000  mov var_A8, 004045E0h ; "driver={SQL SERVER};server=[Nm_Server];UID=[User];PWD=[Password];database=[Nm_Database];"
  loc_0040905C: C78550FFFFFF08000000  mov var_B0, 00000008h
  loc_00409066: B810000000            mov eax, 00000010h
  loc_0040906B: E8408AFFFF            call 00401AB0h ; __vbaChkstk
  loc_00409070: 8BCC                  mov ecx, esp
  loc_00409072: 8B9550FFFFFF          mov edx, var_B0
  loc_00409078: 8911                  mov [ecx], edx
  loc_0040907A: 8B8554FFFFFF          mov eax, var_AC
  loc_00409080: 894104                mov [ecx+00000004h], eax
  loc_00409083: 8B9558FFFFFF          mov edx, var_A8
  loc_00409089: 895108                mov [ecx+00000008h], edx
  loc_0040908C: 8B855CFFFFFF          mov eax, var_A4
  loc_00409092: 89410C                mov [ecx+0000000Ch], eax
  loc_00409095: 6838424000            push 00404238h ; "StrConexao"
  loc_0040909A: 68C8414000            push 004041C8h ; "Conexao"
  loc_0040909F: 8B4DD4                mov ecx, var_2C
  loc_004090A2: 51                    push ecx
  loc_004090A3: FF1588114000          call [00401188h] ; rtcGetSetting
  loc_004090A9: 8BD0                  mov edx, eax
  loc_004090AB: 8D4DD0                lea ecx, var_30
  loc_004090AE: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_004090B4: 8BD0                  mov edx, eax
  loc_004090B6: 8B4D08                mov ecx, arg_8
  loc_004090B9: 83C144                add ecx, 00000044h
  loc_004090BC: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_004090C2: 8D4DD0                lea ecx, var_30
  loc_004090C5: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_004090CB: C745FC11000000        mov var_4, 00000011h
  loc_004090D2: 6A01                  push 00000001h
  loc_004090D4: 8B5508                mov edx, arg_8
  loc_004090D7: 8B4244                mov eax, [edx+00000044h]
  loc_004090DA: 50                    push eax
  loc_004090DB: 8B4D08                mov ecx, arg_8
  loc_004090DE: 8B5134                mov edx, [ecx+00000034h]
  loc_004090E1: 52                    push edx
  loc_004090E2: 6A00                  push 00000000h
  loc_004090E4: FF1558114000          call [00401158h] ; __vbaInStr
  loc_004090EA: 85C0                  test eax, eax
  loc_004090EC: 0F843F010000          jz 00409231h
  loc_004090F2: C745FC13000000        mov var_4, 00000013h
  loc_004090F9: 8B4508                mov eax, arg_8
  loc_004090FC: 83C044                add eax, 00000044h
  loc_004090FF: 898558FFFFFF          mov var_A8, eax
  loc_00409105: C78550FFFFFF08400000  mov var_B0, 00004008h
  loc_0040910F: 6A01                  push 00000001h
  loc_00409111: 8B4D08                mov ecx, arg_8
  loc_00409114: 8B5144                mov edx, [ecx+00000044h]
  loc_00409117: 52                    push edx
  loc_00409118: 8B4508                mov eax, arg_8
  loc_0040911B: 8B4834                mov ecx, [eax+00000034h]
  loc_0040911E: 51                    push ecx
  loc_0040911F: 6A00                  push 00000000h
  loc_00409121: FF1558114000          call [00401158h] ; __vbaInStr
  loc_00409127: 83E801                sub eax, 00000001h
  loc_0040912A: 0F8075140000          jo 0040A5A5h
  loc_00409130: 50                    push eax
  loc_00409131: 8D9550FFFFFF          lea edx, var_B0
  loc_00409137: 52                    push edx
  loc_00409138: 8D45B0                lea eax, var_50
  loc_0040913B: 50                    push eax
  loc_0040913C: FF15A4114000          call [004011A4h] ; rtcLeftCharVar
  loc_00409142: C78548FFFFFF54414000  mov var_B8, 00404154h ; "[Nm_Server]"
  loc_0040914C: C78540FFFFFF08000000  mov var_C0, 00000008h
  loc_00409156: C7459804000280        mov var_68, 80020004h
  loc_0040915D: C745900A000000        mov var_70, 0000000Ah
  loc_00409164: 8B4D08                mov ecx, arg_8
  loc_00409167: 83C144                add ecx, 00000044h
  loc_0040916A: 898D38FFFFFF          mov var_C8, ecx
  loc_00409170: C78530FFFFFF08400000  mov var_D0, 00004008h
  loc_0040917A: 8D5590                lea edx, var_70
  loc_0040917D: 52                    push edx
  loc_0040917E: 6A01                  push 00000001h
  loc_00409180: 8B4508                mov eax, arg_8
  loc_00409183: 8B4844                mov ecx, [eax+00000044h]
  loc_00409186: 51                    push ecx
  loc_00409187: 8B5508                mov edx, arg_8
  loc_0040918A: 8B4234                mov eax, [edx+00000034h]
  loc_0040918D: 50                    push eax
  loc_0040918E: 6A00                  push 00000000h
  loc_00409190: FF1558114000          call [00401158h] ; __vbaInStr
  loc_00409196: 8BF0                  mov esi, eax
  loc_00409198: 8B4D08                mov ecx, arg_8
  loc_0040919B: 8B5134                mov edx, [ecx+00000034h]
  loc_0040919E: 52                    push edx
  loc_0040919F: FF1528104000          call [00401028h] ; __vbaLenBstr
  loc_004091A5: 03F0                  add esi, eax
  loc_004091A7: 0F80F8130000          jo 0040A5A5h
  loc_004091AD: 56                    push esi
  loc_004091AE: 8D8530FFFFFF          lea eax, var_D0
  loc_004091B4: 50                    push eax
  loc_004091B5: 8D4D80                lea ecx, var_80
  loc_004091B8: 51                    push ecx
  loc_004091B9: FF15A8104000          call [004010A8h] ; rtcMidCharVar
  loc_004091BF: 8D55B0                lea edx, var_50
  loc_004091C2: 52                    push edx
  loc_004091C3: 8D8540FFFFFF          lea eax, var_C0
  loc_004091C9: 50                    push eax
  loc_004091CA: 8D4DA0                lea ecx, var_60
  loc_004091CD: 51                    push ecx
  loc_004091CE: FF153C114000          call [0040113Ch] ; __vbaVarCat
  loc_004091D4: 50                    push eax
  loc_004091D5: 8D5580                lea edx, var_80
  loc_004091D8: 52                    push edx
  loc_004091D9: 8D8570FFFFFF          lea eax, var_90
  loc_004091DF: 50                    push eax
  loc_004091E0: FF153C114000          call [0040113Ch] ; __vbaVarCat
  loc_004091E6: 50                    push eax
  loc_004091E7: FF1524104000          call [00401024h] ; __vbaStrVarMove
  loc_004091ED: 8BD0                  mov edx, eax
  loc_004091EF: 8D4DD0                lea ecx, var_30
  loc_004091F2: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_004091F8: 8BD0                  mov edx, eax
  loc_004091FA: 8B4D08                mov ecx, arg_8
  loc_004091FD: 83C144                add ecx, 00000044h
  loc_00409200: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_00409206: 8D4DD0                lea ecx, var_30
  loc_00409209: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040920F: 8D8D70FFFFFF          lea ecx, var_90
  loc_00409215: 51                    push ecx
  loc_00409216: 8D5580                lea edx, var_80
  loc_00409219: 52                    push edx
  loc_0040921A: 8D45A0                lea eax, var_60
  loc_0040921D: 50                    push eax
  loc_0040921E: 8D4D90                lea ecx, var_70
  loc_00409221: 51                    push ecx
  loc_00409222: 8D55B0                lea edx, var_50
  loc_00409225: 52                    push edx
  loc_00409226: 6A05                  push 00000005h
  loc_00409228: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_0040922E: 83C418                add esp, 00000018h
  loc_00409231: C745FC17000000        mov var_4, 00000017h
  loc_00409238: 6A01                  push 00000001h
  loc_0040923A: 8B4508                mov eax, arg_8
  loc_0040923D: 8B4844                mov ecx, [eax+00000044h]
  loc_00409240: 51                    push ecx
  loc_00409241: 8B5508                mov edx, arg_8
  loc_00409244: 8B4238                mov eax, [edx+00000038h]
  loc_00409247: 50                    push eax
  loc_00409248: 6A00                  push 00000000h
  loc_0040924A: FF1558114000          call [00401158h] ; __vbaInStr
  loc_00409250: 85C0                  test eax, eax
  loc_00409252: 0F843F010000          jz 00409397h
  loc_00409258: C745FC19000000        mov var_4, 00000019h
  loc_0040925F: 8B4D08                mov ecx, arg_8
  loc_00409262: 83C144                add ecx, 00000044h
  loc_00409265: 898D58FFFFFF          mov var_A8, ecx
  loc_0040926B: C78550FFFFFF08400000  mov var_B0, 00004008h
  loc_00409275: 6A01                  push 00000001h
  loc_00409277: 8B5508                mov edx, arg_8
  loc_0040927A: 8B4244                mov eax, [edx+00000044h]
  loc_0040927D: 50                    push eax
  loc_0040927E: 8B4D08                mov ecx, arg_8
  loc_00409281: 8B5138                mov edx, [ecx+00000038h]
  loc_00409284: 52                    push edx
  loc_00409285: 6A00                  push 00000000h
  loc_00409287: FF1558114000          call [00401158h] ; __vbaInStr
  loc_0040928D: 83E801                sub eax, 00000001h
  loc_00409290: 0F800F130000          jo 0040A5A5h
  loc_00409296: 50                    push eax
  loc_00409297: 8D8550FFFFFF          lea eax, var_B0
  loc_0040929D: 50                    push eax
  loc_0040929E: 8D4DB0                lea ecx, var_50
  loc_004092A1: 51                    push ecx
  loc_004092A2: FF15A4114000          call [004011A4h] ; rtcLeftCharVar
  loc_004092A8: C78548FFFFFF70414000  mov var_B8, 00404170h ; "[Nm_Database]"
  loc_004092B2: C78540FFFFFF08000000  mov var_C0, 00000008h
  loc_004092BC: C7459804000280        mov var_68, 80020004h
  loc_004092C3: C745900A000000        mov var_70, 0000000Ah
  loc_004092CA: 8B5508                mov edx, arg_8
  loc_004092CD: 83C244                add edx, 00000044h
  loc_004092D0: 899538FFFFFF          mov var_C8, edx
  loc_004092D6: C78530FFFFFF08400000  mov var_D0, 00004008h
  loc_004092E0: 8D4590                lea eax, var_70
  loc_004092E3: 50                    push eax
  loc_004092E4: 6A01                  push 00000001h
  loc_004092E6: 8B4D08                mov ecx, arg_8
  loc_004092E9: 8B5144                mov edx, [ecx+00000044h]
  loc_004092EC: 52                    push edx
  loc_004092ED: 8B4508                mov eax, arg_8
  loc_004092F0: 8B4838                mov ecx, [eax+00000038h]
  loc_004092F3: 51                    push ecx
  loc_004092F4: 6A00                  push 00000000h
  loc_004092F6: FF1558114000          call [00401158h] ; __vbaInStr
  loc_004092FC: 8BF0                  mov esi, eax
  loc_004092FE: 8B5508                mov edx, arg_8
  loc_00409301: 8B4238                mov eax, [edx+00000038h]
  loc_00409304: 50                    push eax
  loc_00409305: FF1528104000          call [00401028h] ; __vbaLenBstr
  loc_0040930B: 03F0                  add esi, eax
  loc_0040930D: 0F8092120000          jo 0040A5A5h
  loc_00409313: 56                    push esi
  loc_00409314: 8D8D30FFFFFF          lea ecx, var_D0
  loc_0040931A: 51                    push ecx
  loc_0040931B: 8D5580                lea edx, var_80
  loc_0040931E: 52                    push edx
  loc_0040931F: FF15A8104000          call [004010A8h] ; rtcMidCharVar
  loc_00409325: 8D45B0                lea eax, var_50
  loc_00409328: 50                    push eax
  loc_00409329: 8D8D40FFFFFF          lea ecx, var_C0
  loc_0040932F: 51                    push ecx
  loc_00409330: 8D55A0                lea edx, var_60
  loc_00409333: 52                    push edx
  loc_00409334: FF153C114000          call [0040113Ch] ; __vbaVarCat
  loc_0040933A: 50                    push eax
  loc_0040933B: 8D4580                lea eax, var_80
  loc_0040933E: 50                    push eax
  loc_0040933F: 8D8D70FFFFFF          lea ecx, var_90
  loc_00409345: 51                    push ecx
  loc_00409346: FF153C114000          call [0040113Ch] ; __vbaVarCat
  loc_0040934C: 50                    push eax
  loc_0040934D: FF1524104000          call [00401024h] ; __vbaStrVarMove
  loc_00409353: 8BD0                  mov edx, eax
  loc_00409355: 8D4DD0                lea ecx, var_30
  loc_00409358: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040935E: 8BD0                  mov edx, eax
  loc_00409360: 8B4D08                mov ecx, arg_8
  loc_00409363: 83C144                add ecx, 00000044h
  loc_00409366: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040936C: 8D4DD0                lea ecx, var_30
  loc_0040936F: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_00409375: 8D9570FFFFFF          lea edx, var_90
  loc_0040937B: 52                    push edx
  loc_0040937C: 8D4580                lea eax, var_80
  loc_0040937F: 50                    push eax
  loc_00409380: 8D4DA0                lea ecx, var_60
  loc_00409383: 51                    push ecx
  loc_00409384: 8D5590                lea edx, var_70
  loc_00409387: 52                    push edx
  loc_00409388: 8D45B0                lea eax, var_50
  loc_0040938B: 50                    push eax
  loc_0040938C: 6A05                  push 00000005h
  loc_0040938E: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_00409394: 83C418                add esp, 00000018h
  loc_00409397: C745FC1E000000        mov var_4, 0000001Eh
  loc_0040939E: 8B4D08                mov ecx, arg_8
  loc_004093A1: 83C144                add ecx, 00000044h
  loc_004093A4: 898D58FFFFFF          mov var_A8, ecx
  loc_004093AA: C78550FFFFFF08400000  mov var_B0, 00004008h
  loc_004093B4: 8D9550FFFFFF          lea edx, var_B0
  loc_004093BA: 52                    push edx
  loc_004093BB: 8D45B0                lea eax, var_50
  loc_004093BE: 50                    push eax
  loc_004093BF: FF15C4104000          call [004010C4h] ; rtcUpperCaseVar
  loc_004093C5: C78548FFFFFF98464000  mov var_B8, 00404698h ; "UID="
  loc_004093CF: C78540FFFFFF08000000  mov var_C0, 00000008h
  loc_004093D9: 6A01                  push 00000001h
  loc_004093DB: 8D4DB0                lea ecx, var_50
  loc_004093DE: 51                    push ecx
  loc_004093DF: 8D9540FFFFFF          lea edx, var_C0
  loc_004093E5: 52                    push edx
  loc_004093E6: 6A00                  push 00000000h
  loc_004093E8: 8D45A0                lea eax, var_60
  loc_004093EB: 50                    push eax
  loc_004093EC: FF152C114000          call [0040112Ch] ; __vbaInStrVar
  loc_004093F2: 50                    push eax
  loc_004093F3: FF1598104000          call [00401098h] ; __vbaBoolVarNull
  loc_004093F9: 66898504FFFFFF        mov var_FC, ax
  loc_00409400: 8D4DA0                lea ecx, var_60
  loc_00409403: 51                    push ecx
  loc_00409404: 8D55B0                lea edx, var_50
  loc_00409407: 52                    push edx
  loc_00409408: 6A02                  push 00000002h
  loc_0040940A: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_00409410: 83C40C                add esp, 0000000Ch
  loc_00409413: 0FBF8504FFFFFF        movsx eax, var_FC
  loc_0040941A: 85C0                  test eax, eax
  loc_0040941C: 0F8408030000          jz 0040972Ah
  loc_00409422: C745FC20000000        mov var_4, 00000020h
  loc_00409429: 8B4D08                mov ecx, arg_8
  loc_0040942C: 83C144                add ecx, 00000044h
  loc_0040942F: 898D58FFFFFF          mov var_A8, ecx
  loc_00409435: C78550FFFFFF08400000  mov var_B0, 00004008h
  loc_0040943F: 8D9550FFFFFF          lea edx, var_B0
  loc_00409445: 52                    push edx
  loc_00409446: 8D45B0                lea eax, var_50
  loc_00409449: 50                    push eax
  loc_0040944A: FF15C4104000          call [004010C4h] ; rtcUpperCaseVar
  loc_00409450: C78548FFFFFF98464000  mov var_B8, 00404698h ; "UID="
  loc_0040945A: C78540FFFFFF08000000  mov var_C0, 00000008h
  loc_00409464: 6898464000            push 00404698h ; "UID="
  loc_00409469: FF1528104000          call [00401028h] ; __vbaLenBstr
  loc_0040946F: 898538FFFFFF          mov var_C8, eax
  loc_00409475: C78530FFFFFF03000000  mov var_D0, 00000003h
  loc_0040947F: C78528FFFFFF01000000  mov var_D8, 00000001h
  loc_00409489: C78520FFFFFF02000000  mov var_E0, 00000002h
  loc_00409493: 6A01                  push 00000001h
  loc_00409495: 8D4DB0                lea ecx, var_50
  loc_00409498: 51                    push ecx
  loc_00409499: 8D9540FFFFFF          lea edx, var_C0
  loc_0040949F: 52                    push edx
  loc_004094A0: 6A00                  push 00000000h
  loc_004094A2: 8D45A0                lea eax, var_60
  loc_004094A5: 50                    push eax
  loc_004094A6: FF152C114000          call [0040112Ch] ; __vbaInStrVar
  loc_004094AC: 50                    push eax
  loc_004094AD: 8D8D30FFFFFF          lea ecx, var_D0
  loc_004094B3: 51                    push ecx
  loc_004094B4: 8D5590                lea edx, var_70
  loc_004094B7: 52                    push edx
  loc_004094B8: FF158C114000          call [0040118Ch] ; __vbaVarAdd
  loc_004094BE: 50                    push eax
  loc_004094BF: 8D8520FFFFFF          lea eax, var_E0
  loc_004094C5: 50                    push eax
  loc_004094C6: 8D4D80                lea ecx, var_80
  loc_004094C9: 51                    push ecx
  loc_004094CA: FF1500104000          call [00401000h] ; __vbaVarSub
  loc_004094D0: 8BD0                  mov edx, eax
  loc_004094D2: 8D8D70FFFFFF          lea ecx, var_90
  loc_004094D8: FF1518104000          call [00401018h] ; __vbaVarMove
  loc_004094DE: 8B5508                mov edx, arg_8
  loc_004094E1: 83C244                add edx, 00000044h
  loc_004094E4: 899518FFFFFF          mov var_E8, edx
  loc_004094EA: C78510FFFFFF08400000  mov var_F0, 00004008h
  loc_004094F4: 8D8570FFFFFF          lea eax, var_90
  loc_004094FA: 50                    push eax
  loc_004094FB: 6A01                  push 00000001h
  loc_004094FD: 8D8D10FFFFFF          lea ecx, var_F0
  loc_00409503: 51                    push ecx
  loc_00409504: 8D9560FFFFFF          lea edx, var_A0
  loc_0040950A: 52                    push edx
  loc_0040950B: FF15A8104000          call [004010A8h] ; rtcMidCharVar
  loc_00409511: 8D8560FFFFFF          lea eax, var_A0
  loc_00409517: 50                    push eax
  loc_00409518: FF1524104000          call [00401024h] ; __vbaStrVarMove
  loc_0040951E: 8BD0                  mov edx, eax
  loc_00409520: 8D4DDC                lea ecx, var_24
  loc_00409523: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_00409529: 8D8D60FFFFFF          lea ecx, var_A0
  loc_0040952F: 51                    push ecx
  loc_00409530: 8D9570FFFFFF          lea edx, var_90
  loc_00409536: 52                    push edx
  loc_00409537: 8D4590                lea eax, var_70
  loc_0040953A: 50                    push eax
  loc_0040953B: 8D4DA0                lea ecx, var_60
  loc_0040953E: 51                    push ecx
  loc_0040953F: 8D55B0                lea edx, var_50
  loc_00409542: 52                    push edx
  loc_00409543: 6A05                  push 00000005h
  loc_00409545: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_0040954B: 83C418                add esp, 00000018h
  loc_0040954E: C745FC22000000        mov var_4, 00000022h
  loc_00409555: 8B4508                mov eax, arg_8
  loc_00409558: 8B4844                mov ecx, [eax+00000044h]
  loc_0040955B: 51                    push ecx
  loc_0040955C: FF1528104000          call [00401028h] ; __vbaLenBstr
  loc_00409562: 8BC8                  mov ecx, eax
  loc_00409564: FF15D4104000          call [004010D4h] ; __vbaI2I4
  loc_0040956A: 668985F0FEFFFF        mov var_110, ax
  loc_00409571: 66C785F4FEFFFF0100    mov var_10C, 0001h
  loc_0040957A: 8B55DC                mov edx, var_24
  loc_0040957D: 52                    push edx
  loc_0040957E: FF1528104000          call [00401028h] ; __vbaLenBstr
  loc_00409584: 8BC8                  mov ecx, eax
  loc_00409586: FF15D4104000          call [004010D4h] ; __vbaI2I4
  loc_0040958C: 668945D8              mov var_28, ax
  loc_00409590: EB15                  jmp 004095A7h
  loc_00409592: 668B45D8              mov ax, var_28
  loc_00409596: 660385F4FEFFFF        add ax, var_10C
  loc_0040959D: 0F8002100000          jo 0040A5A5h
  loc_004095A3: 668945D8              mov var_28, ax
  loc_004095A7: 668B4DD8              mov cx, var_28
  loc_004095AB: 663B8DF0FEFFFF        cmp cx, var_110
  loc_004095B2: 0F8F5C010000          jg 00409714h
  loc_004095B8: C745FC24000000        mov var_4, 00000024h
  loc_004095BF: C745B801000000        mov var_48, 00000001h
  loc_004095C6: C745B002000000        mov var_50, 00000002h
  loc_004095CD: 8B5508                mov edx, arg_8
  loc_004095D0: 83C244                add edx, 00000044h
  loc_004095D3: 899558FFFFFF          mov var_A8, edx
  loc_004095D9: C78550FFFFFF08400000  mov var_B0, 00004008h
  loc_004095E3: 8D45B0                lea eax, var_50
  loc_004095E6: 50                    push eax
  loc_004095E7: 0FBF4DD8              movsx ecx, var_28
  loc_004095EB: 51                    push ecx
  loc_004095EC: 8D9550FFFFFF          lea edx, var_B0
  loc_004095F2: 52                    push edx
  loc_004095F3: 8D45A0                lea eax, var_60
  loc_004095F6: 50                    push eax
  loc_004095F7: FF15A8104000          call [004010A8h] ; rtcMidCharVar
  loc_004095FD: C78538FFFFFFC0414000  mov var_C8, 004041C0h
  loc_00409607: C78530FFFFFF08800000  mov var_D0, 00008008h
  loc_00409611: 8D4DA0                lea ecx, var_60
  loc_00409614: 51                    push ecx
  loc_00409615: 8D9530FFFFFF          lea edx, var_D0
  loc_0040961B: 52                    push edx
  loc_0040961C: FF15D0104000          call [004010D0h] ; __vbaVarTstEq
  loc_00409622: 66898504FFFFFF        mov var_FC, ax
  loc_00409629: 8D45A0                lea eax, var_60
  loc_0040962C: 50                    push eax
  loc_0040962D: 8D4DB0                lea ecx, var_50
  loc_00409630: 51                    push ecx
  loc_00409631: 6A02                  push 00000002h
  loc_00409633: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_00409639: 83C40C                add esp, 0000000Ch
  loc_0040963C: 0FBF9504FFFFFF        movsx edx, var_FC
  loc_00409643: 85D2                  test edx, edx
  loc_00409645: 0F84BD000000          jz 00409708h
  loc_0040964B: C745FC26000000        mov var_4, 00000026h
  loc_00409652: 8B45DC                mov eax, var_24
  loc_00409655: 50                    push eax
  loc_00409656: 6890414000            push 00404190h ; "[User]"
  loc_0040965B: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_00409661: 894598                mov var_68, eax
  loc_00409664: C7459008000000        mov var_70, 00000008h
  loc_0040966B: C745B804000280        mov var_48, 80020004h
  loc_00409672: C745B00A000000        mov var_50, 0000000Ah
  loc_00409679: 8B4D08                mov ecx, arg_8
  loc_0040967C: 83C144                add ecx, 00000044h
  loc_0040967F: 898D58FFFFFF          mov var_A8, ecx
  loc_00409685: C78550FFFFFF08400000  mov var_B0, 00004008h
  loc_0040968F: 8D55B0                lea edx, var_50
  loc_00409692: 52                    push edx
  loc_00409693: 0FBF45D8              movsx eax, var_28
  loc_00409697: 50                    push eax
  loc_00409698: 8D8D50FFFFFF          lea ecx, var_B0
  loc_0040969E: 51                    push ecx
  loc_0040969F: 8D55A0                lea edx, var_60
  loc_004096A2: 52                    push edx
  loc_004096A3: FF15A8104000          call [004010A8h] ; rtcMidCharVar
  loc_004096A9: 8D4590                lea eax, var_70
  loc_004096AC: 50                    push eax
  loc_004096AD: 8D4DA0                lea ecx, var_60
  loc_004096B0: 51                    push ecx
  loc_004096B1: 8D5580                lea edx, var_80
  loc_004096B4: 52                    push edx
  loc_004096B5: FF153C114000          call [0040113Ch] ; __vbaVarCat
  loc_004096BB: 50                    push eax
  loc_004096BC: FF1524104000          call [00401024h] ; __vbaStrVarMove
  loc_004096C2: 8BD0                  mov edx, eax
  loc_004096C4: 8D4DDC                lea ecx, var_24
  loc_004096C7: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_004096CD: 8D4580                lea eax, var_80
  loc_004096D0: 50                    push eax
  loc_004096D1: 8D4DA0                lea ecx, var_60
  loc_004096D4: 51                    push ecx
  loc_004096D5: 8D5590                lea edx, var_70
  loc_004096D8: 52                    push edx
  loc_004096D9: 8D45B0                lea eax, var_50
  loc_004096DC: 50                    push eax
  loc_004096DD: 6A04                  push 00000004h
  loc_004096DF: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_004096E5: 83C414                add esp, 00000014h
  loc_004096E8: C745FC28000000        mov var_4, 00000028h
  loc_004096EF: 8B4D08                mov ecx, arg_8
  loc_004096F2: 8B5144                mov edx, [ecx+00000044h]
  loc_004096F5: 52                    push edx
  loc_004096F6: FF1528104000          call [00401028h] ; __vbaLenBstr
  loc_004096FC: 8BC8                  mov ecx, eax
  loc_004096FE: FF15D4104000          call [004010D4h] ; __vbaI2I4
  loc_00409704: 668945D8              mov var_28, ax
  loc_00409708: C745FC2C000000        mov var_4, 0000002Ch
  loc_0040970F: E97EFEFFFF            jmp 00409592h
  loc_00409714: C745FC2E000000        mov var_4, 0000002Eh
  loc_0040971B: 8B55DC                mov edx, var_24
  loc_0040971E: 8B4D08                mov ecx, arg_8
  loc_00409721: 83C144                add ecx, 00000044h
  loc_00409724: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040972A: C745FC32000000        mov var_4, 00000032h
  loc_00409731: 8B4508                mov eax, arg_8
  loc_00409734: 83C044                add eax, 00000044h
  loc_00409737: 898558FFFFFF          mov var_A8, eax
  loc_0040973D: C78550FFFFFF08400000  mov var_B0, 00004008h
  loc_00409747: 8D8D50FFFFFF          lea ecx, var_B0
  loc_0040974D: 51                    push ecx
  loc_0040974E: 8D55B0                lea edx, var_50
  loc_00409751: 52                    push edx
  loc_00409752: FF15C4104000          call [004010C4h] ; rtcUpperCaseVar
  loc_00409758: C78548FFFFFFA8464000  mov var_B8, 004046A8h ; "PWD="
  loc_00409762: C78540FFFFFF08000000  mov var_C0, 00000008h
  loc_0040976C: 6A01                  push 00000001h
  loc_0040976E: 8D45B0                lea eax, var_50
  loc_00409771: 50                    push eax
  loc_00409772: 8D8D40FFFFFF          lea ecx, var_C0
  loc_00409778: 51                    push ecx
  loc_00409779: 6A00                  push 00000000h
  loc_0040977B: 8D55A0                lea edx, var_60
  loc_0040977E: 52                    push edx
  loc_0040977F: FF152C114000          call [0040112Ch] ; __vbaInStrVar
  loc_00409785: 50                    push eax
  loc_00409786: FF1598104000          call [00401098h] ; __vbaBoolVarNull
  loc_0040978C: 66898504FFFFFF        mov var_FC, ax
  loc_00409793: 8D45A0                lea eax, var_60
  loc_00409796: 50                    push eax
  loc_00409797: 8D4DB0                lea ecx, var_50
  loc_0040979A: 51                    push ecx
  loc_0040979B: 6A02                  push 00000002h
  loc_0040979D: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_004097A3: 83C40C                add esp, 0000000Ch
  loc_004097A6: 0FBF9504FFFFFF        movsx edx, var_FC
  loc_004097AD: 85D2                  test edx, edx
  loc_004097AF: 0F8408030000          jz 00409ABDh
  loc_004097B5: C745FC34000000        mov var_4, 00000034h
  loc_004097BC: 8B4508                mov eax, arg_8
  loc_004097BF: 83C044                add eax, 00000044h
  loc_004097C2: 898558FFFFFF          mov var_A8, eax
  loc_004097C8: C78550FFFFFF08400000  mov var_B0, 00004008h
  loc_004097D2: 8D8D50FFFFFF          lea ecx, var_B0
  loc_004097D8: 51                    push ecx
  loc_004097D9: 8D55B0                lea edx, var_50
  loc_004097DC: 52                    push edx
  loc_004097DD: FF15C4104000          call [004010C4h] ; rtcUpperCaseVar
  loc_004097E3: C78548FFFFFFA8464000  mov var_B8, 004046A8h ; "PWD="
  loc_004097ED: C78540FFFFFF08000000  mov var_C0, 00000008h
  loc_004097F7: 68A8464000            push 004046A8h ; "PWD="
  loc_004097FC: FF1528104000          call [00401028h] ; __vbaLenBstr
  loc_00409802: 898538FFFFFF          mov var_C8, eax
  loc_00409808: C78530FFFFFF03000000  mov var_D0, 00000003h
  loc_00409812: C78528FFFFFF01000000  mov var_D8, 00000001h
  loc_0040981C: C78520FFFFFF02000000  mov var_E0, 00000002h
  loc_00409826: 6A01                  push 00000001h
  loc_00409828: 8D45B0                lea eax, var_50
  loc_0040982B: 50                    push eax
  loc_0040982C: 8D8D40FFFFFF          lea ecx, var_C0
  loc_00409832: 51                    push ecx
  loc_00409833: 6A00                  push 00000000h
  loc_00409835: 8D55A0                lea edx, var_60
  loc_00409838: 52                    push edx
  loc_00409839: FF152C114000          call [0040112Ch] ; __vbaInStrVar
  loc_0040983F: 50                    push eax
  loc_00409840: 8D8530FFFFFF          lea eax, var_D0
  loc_00409846: 50                    push eax
  loc_00409847: 8D4D90                lea ecx, var_70
  loc_0040984A: 51                    push ecx
  loc_0040984B: FF158C114000          call [0040118Ch] ; __vbaVarAdd
  loc_00409851: 50                    push eax
  loc_00409852: 8D9520FFFFFF          lea edx, var_E0
  loc_00409858: 52                    push edx
  loc_00409859: 8D4580                lea eax, var_80
  loc_0040985C: 50                    push eax
  loc_0040985D: FF1500104000          call [00401000h] ; __vbaVarSub
  loc_00409863: 8BD0                  mov edx, eax
  loc_00409865: 8D8D70FFFFFF          lea ecx, var_90
  loc_0040986B: FF1518104000          call [00401018h] ; __vbaVarMove
  loc_00409871: 8B4D08                mov ecx, arg_8
  loc_00409874: 83C144                add ecx, 00000044h
  loc_00409877: 898D18FFFFFF          mov var_E8, ecx
  loc_0040987D: C78510FFFFFF08400000  mov var_F0, 00004008h
  loc_00409887: 8D9570FFFFFF          lea edx, var_90
  loc_0040988D: 52                    push edx
  loc_0040988E: 6A01                  push 00000001h
  loc_00409890: 8D8510FFFFFF          lea eax, var_F0
  loc_00409896: 50                    push eax
  loc_00409897: 8D8D60FFFFFF          lea ecx, var_A0
  loc_0040989D: 51                    push ecx
  loc_0040989E: FF15A8104000          call [004010A8h] ; rtcMidCharVar
  loc_004098A4: 8D9560FFFFFF          lea edx, var_A0
  loc_004098AA: 52                    push edx
  loc_004098AB: FF1524104000          call [00401024h] ; __vbaStrVarMove
  loc_004098B1: 8BD0                  mov edx, eax
  loc_004098B3: 8D4DDC                lea ecx, var_24
  loc_004098B6: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_004098BC: 8D8560FFFFFF          lea eax, var_A0
  loc_004098C2: 50                    push eax
  loc_004098C3: 8D8D70FFFFFF          lea ecx, var_90
  loc_004098C9: 51                    push ecx
  loc_004098CA: 8D5590                lea edx, var_70
  loc_004098CD: 52                    push edx
  loc_004098CE: 8D45A0                lea eax, var_60
  loc_004098D1: 50                    push eax
  loc_004098D2: 8D4DB0                lea ecx, var_50
  loc_004098D5: 51                    push ecx
  loc_004098D6: 6A05                  push 00000005h
  loc_004098D8: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_004098DE: 83C418                add esp, 00000018h
  loc_004098E1: C745FC36000000        mov var_4, 00000036h
  loc_004098E8: 8B5508                mov edx, arg_8
  loc_004098EB: 8B4244                mov eax, [edx+00000044h]
  loc_004098EE: 50                    push eax
  loc_004098EF: FF1528104000          call [00401028h] ; __vbaLenBstr
  loc_004098F5: 8BC8                  mov ecx, eax
  loc_004098F7: FF15D4104000          call [004010D4h] ; __vbaI2I4
  loc_004098FD: 668985E8FEFFFF        mov var_118, ax
  loc_00409904: 66C785ECFEFFFF0100    mov var_114, 0001h
  loc_0040990D: 8B4DDC                mov ecx, var_24
  loc_00409910: 51                    push ecx
  loc_00409911: FF1528104000          call [00401028h] ; __vbaLenBstr
  loc_00409917: 8BC8                  mov ecx, eax
  loc_00409919: FF15D4104000          call [004010D4h] ; __vbaI2I4
  loc_0040991F: 668945D8              mov var_28, ax
  loc_00409923: EB15                  jmp 0040993Ah
  loc_00409925: 668B55D8              mov dx, var_28
  loc_00409929: 660395ECFEFFFF        add dx, var_114
  loc_00409930: 0F806F0C0000          jo 0040A5A5h
  loc_00409936: 668955D8              mov var_28, dx
  loc_0040993A: 668B45D8              mov ax, var_28
  loc_0040993E: 663B85E8FEFFFF        cmp ax, var_118
  loc_00409945: 0F8F5C010000          jg 00409AA7h
  loc_0040994B: C745FC38000000        mov var_4, 00000038h
  loc_00409952: C745B801000000        mov var_48, 00000001h
  loc_00409959: C745B002000000        mov var_50, 00000002h
  loc_00409960: 8B4D08                mov ecx, arg_8
  loc_00409963: 83C144                add ecx, 00000044h
  loc_00409966: 898D58FFFFFF          mov var_A8, ecx
  loc_0040996C: C78550FFFFFF08400000  mov var_B0, 00004008h
  loc_00409976: 8D55B0                lea edx, var_50
  loc_00409979: 52                    push edx
  loc_0040997A: 0FBF45D8              movsx eax, var_28
  loc_0040997E: 50                    push eax
  loc_0040997F: 8D8D50FFFFFF          lea ecx, var_B0
  loc_00409985: 51                    push ecx
  loc_00409986: 8D55A0                lea edx, var_60
  loc_00409989: 52                    push edx
  loc_0040998A: FF15A8104000          call [004010A8h] ; rtcMidCharVar
  loc_00409990: C78538FFFFFFC0414000  mov var_C8, 004041C0h
  loc_0040999A: C78530FFFFFF08800000  mov var_D0, 00008008h
  loc_004099A4: 8D45A0                lea eax, var_60
  loc_004099A7: 50                    push eax
  loc_004099A8: 8D8D30FFFFFF          lea ecx, var_D0
  loc_004099AE: 51                    push ecx
  loc_004099AF: FF15D0104000          call [004010D0h] ; __vbaVarTstEq
  loc_004099B5: 66898504FFFFFF        mov var_FC, ax
  loc_004099BC: 8D55A0                lea edx, var_60
  loc_004099BF: 52                    push edx
  loc_004099C0: 8D45B0                lea eax, var_50
  loc_004099C3: 50                    push eax
  loc_004099C4: 6A02                  push 00000002h
  loc_004099C6: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_004099CC: 83C40C                add esp, 0000000Ch
  loc_004099CF: 0FBF8D04FFFFFF        movsx ecx, var_FC
  loc_004099D6: 85C9                  test ecx, ecx
  loc_004099D8: 0F84BD000000          jz 00409A9Bh
  loc_004099DE: C745FC3A000000        mov var_4, 0000003Ah
  loc_004099E5: 8B55DC                mov edx, var_24
  loc_004099E8: 52                    push edx
  loc_004099E9: 68A4414000            push 004041A4h ; "[Password]"
  loc_004099EE: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_004099F4: 894598                mov var_68, eax
  loc_004099F7: C7459008000000        mov var_70, 00000008h
  loc_004099FE: C745B804000280        mov var_48, 80020004h
  loc_00409A05: C745B00A000000        mov var_50, 0000000Ah
  loc_00409A0C: 8B4508                mov eax, arg_8
  loc_00409A0F: 83C044                add eax, 00000044h
  loc_00409A12: 898558FFFFFF          mov var_A8, eax
  loc_00409A18: C78550FFFFFF08400000  mov var_B0, 00004008h
  loc_00409A22: 8D4DB0                lea ecx, var_50
  loc_00409A25: 51                    push ecx
  loc_00409A26: 0FBF55D8              movsx edx, var_28
  loc_00409A2A: 52                    push edx
  loc_00409A2B: 8D8550FFFFFF          lea eax, var_B0
  loc_00409A31: 50                    push eax
  loc_00409A32: 8D4DA0                lea ecx, var_60
  loc_00409A35: 51                    push ecx
  loc_00409A36: FF15A8104000          call [004010A8h] ; rtcMidCharVar
  loc_00409A3C: 8D5590                lea edx, var_70
  loc_00409A3F: 52                    push edx
  loc_00409A40: 8D45A0                lea eax, var_60
  loc_00409A43: 50                    push eax
  loc_00409A44: 8D4D80                lea ecx, var_80
  loc_00409A47: 51                    push ecx
  loc_00409A48: FF153C114000          call [0040113Ch] ; __vbaVarCat
  loc_00409A4E: 50                    push eax
  loc_00409A4F: FF1524104000          call [00401024h] ; __vbaStrVarMove
  loc_00409A55: 8BD0                  mov edx, eax
  loc_00409A57: 8D4DDC                lea ecx, var_24
  loc_00409A5A: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_00409A60: 8D5580                lea edx, var_80
  loc_00409A63: 52                    push edx
  loc_00409A64: 8D45A0                lea eax, var_60
  loc_00409A67: 50                    push eax
  loc_00409A68: 8D4D90                lea ecx, var_70
  loc_00409A6B: 51                    push ecx
  loc_00409A6C: 8D55B0                lea edx, var_50
  loc_00409A6F: 52                    push edx
  loc_00409A70: 6A04                  push 00000004h
  loc_00409A72: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_00409A78: 83C414                add esp, 00000014h
  loc_00409A7B: C745FC3C000000        mov var_4, 0000003Ch
  loc_00409A82: 8B4508                mov eax, arg_8
  loc_00409A85: 8B4844                mov ecx, [eax+00000044h]
  loc_00409A88: 51                    push ecx
  loc_00409A89: FF1528104000          call [00401028h] ; __vbaLenBstr
  loc_00409A8F: 8BC8                  mov ecx, eax
  loc_00409A91: FF15D4104000          call [004010D4h] ; __vbaI2I4
  loc_00409A97: 668945D8              mov var_28, ax
  loc_00409A9B: C745FC40000000        mov var_4, 00000040h
  loc_00409AA2: E97EFEFFFF            jmp 00409925h
  loc_00409AA7: C745FC42000000        mov var_4, 00000042h
  loc_00409AAE: 8B55DC                mov edx, var_24
  loc_00409AB1: 8B4D08                mov ecx, arg_8
  loc_00409AB4: 83C144                add ecx, 00000044h
  loc_00409AB7: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_00409ABD: C745FC46000000        mov var_4, 00000046h
  loc_00409AC4: 8B5508                mov edx, arg_8
  loc_00409AC7: 8B02                  mov eax, [edx]
  loc_00409AC9: 8B4D08                mov ecx, arg_8
  loc_00409ACC: 51                    push ecx
  loc_00409ACD: FF9044030000          call [eax+00000344h]
  loc_00409AD3: 50                    push eax
  loc_00409AD4: 8D55C4                lea edx, var_3C
  loc_00409AD7: 52                    push edx
  loc_00409AD8: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_00409ADE: 898504FFFFFF          mov var_FC, eax
  loc_00409AE4: 8B4508                mov eax, arg_8
  loc_00409AE7: 8B4834                mov ecx, [eax+00000034h]
  loc_00409AEA: 51                    push ecx
  loc_00409AEB: 8B9504FFFFFF          mov edx, var_FC
  loc_00409AF1: 8B02                  mov eax, [edx]
  loc_00409AF3: 8B8D04FFFFFF          mov ecx, var_FC
  loc_00409AF9: 51                    push ecx
  loc_00409AFA: FF90A4000000          call [eax+000000A4h]
  loc_00409B00: DBE2                  fnclex
  loc_00409B02: 898500FFFFFF          mov var_100, eax
  loc_00409B08: 83BD00FFFFFF00        cmp var_100, 00000000h
  loc_00409B0F: 7D26                  jge 00409B37h
  loc_00409B11: 68A4000000            push 000000A4h
  loc_00409B16: 6840414000            push 00404140h
  loc_00409B1B: 8B9504FFFFFF          mov edx, var_FC
  loc_00409B21: 52                    push edx
  loc_00409B22: 8B8500FFFFFF          mov eax, var_100
  loc_00409B28: 50                    push eax
  loc_00409B29: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00409B2F: 8985B8FEFFFF          mov var_148, eax
  loc_00409B35: EB0A                  jmp 00409B41h
  loc_00409B37: C785B8FEFFFF00000000  mov var_148, 00000000h
  loc_00409B41: 8D4DC4                lea ecx, var_3C
  loc_00409B44: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_00409B4A: C745FC48000000        mov var_4, 00000048h
  loc_00409B51: 8B4D08                mov ecx, arg_8
  loc_00409B54: 8B11                  mov edx, [ecx]
  loc_00409B56: 8B4508                mov eax, arg_8
  loc_00409B59: 50                    push eax
  loc_00409B5A: FF9248030000          call [edx+00000348h]
  loc_00409B60: 50                    push eax
  loc_00409B61: 8D4DC4                lea ecx, var_3C
  loc_00409B64: 51                    push ecx
  loc_00409B65: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_00409B6B: 898504FFFFFF          mov var_FC, eax
  loc_00409B71: 8B5508                mov edx, arg_8
  loc_00409B74: 8B4238                mov eax, [edx+00000038h]
  loc_00409B77: 50                    push eax
  loc_00409B78: 8B8D04FFFFFF          mov ecx, var_FC
  loc_00409B7E: 8B11                  mov edx, [ecx]
  loc_00409B80: 8B8504FFFFFF          mov eax, var_FC
  loc_00409B86: 50                    push eax
  loc_00409B87: FF92A4000000          call [edx+000000A4h]
  loc_00409B8D: DBE2                  fnclex
  loc_00409B8F: 898500FFFFFF          mov var_100, eax
  loc_00409B95: 83BD00FFFFFF00        cmp var_100, 00000000h
  loc_00409B9C: 7D26                  jge 00409BC4h
  loc_00409B9E: 68A4000000            push 000000A4h
  loc_00409BA3: 6840414000            push 00404140h
  loc_00409BA8: 8B8D04FFFFFF          mov ecx, var_FC
  loc_00409BAE: 51                    push ecx
  loc_00409BAF: 8B9500FFFFFF          mov edx, var_100
  loc_00409BB5: 52                    push edx
  loc_00409BB6: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00409BBC: 8985B4FEFFFF          mov var_14C, eax
  loc_00409BC2: EB0A                  jmp 00409BCEh
  loc_00409BC4: C785B4FEFFFF00000000  mov var_14C, 00000000h
  loc_00409BCE: 8D4DC4                lea ecx, var_3C
  loc_00409BD1: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_00409BD7: C745FC4A000000        mov var_4, 0000004Ah
  loc_00409BDE: 8B4508                mov eax, arg_8
  loc_00409BE1: 8B08                  mov ecx, [eax]
  loc_00409BE3: 8B5508                mov edx, arg_8
  loc_00409BE6: 52                    push edx
  loc_00409BE7: FF9140030000          call [ecx+00000340h]
  loc_00409BED: 50                    push eax
  loc_00409BEE: 8D45C4                lea eax, var_3C
  loc_00409BF1: 50                    push eax
  loc_00409BF2: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_00409BF8: 898500FFFFFF          mov var_100, eax
  loc_00409BFE: C745B804000280        mov var_48, 80020004h
  loc_00409C05: C745B00A000000        mov var_50, 0000000Ah
  loc_00409C0C: 8D4DD0                lea ecx, var_30
  loc_00409C0F: 51                    push ecx
  loc_00409C10: 8D55B0                lea edx, var_50
  loc_00409C13: 52                    push edx
  loc_00409C14: 8B4508                mov eax, arg_8
  loc_00409C17: 83C03C                add eax, 0000003Ch
  loc_00409C1A: 50                    push eax
  loc_00409C1B: 8B4D08                mov ecx, arg_8
  loc_00409C1E: 8B11                  mov edx, [ecx]
  loc_00409C20: 8B4508                mov eax, arg_8
  loc_00409C23: 50                    push eax
  loc_00409C24: FF92F8060000          call [edx+000006F8h]
  loc_00409C2A: 898504FFFFFF          mov var_FC, eax
  loc_00409C30: 83BD04FFFFFF00        cmp var_FC, 00000000h
  loc_00409C37: 7D23                  jge 00409C5Ch
  loc_00409C39: 68F8060000            push 000006F8h
  loc_00409C3E: 68783E4000            push 00403E78h ; "൭蠭棓䋩ᢤ㠧�麊仚㎭暙ᇏಷꨀ怀鏓慌敢㍬"
  loc_00409C43: 8B4D08                mov ecx, arg_8
  loc_00409C46: 51                    push ecx
  loc_00409C47: 8B9504FFFFFF          mov edx, var_FC
  loc_00409C4D: 52                    push edx
  loc_00409C4E: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00409C54: 8985B0FEFFFF          mov var_150, eax
  loc_00409C5A: EB0A                  jmp 00409C66h
  loc_00409C5C: C785B0FEFFFF00000000  mov var_150, 00000000h
  loc_00409C66: 8B45D0                mov eax, var_30
  loc_00409C69: 50                    push eax
  loc_00409C6A: 8B8D00FFFFFF          mov ecx, var_100
  loc_00409C70: 8B11                  mov edx, [ecx]
  loc_00409C72: 8B8500FFFFFF          mov eax, var_100
  loc_00409C78: 50                    push eax
  loc_00409C79: FF92A4000000          call [edx+000000A4h]
  loc_00409C7F: DBE2                  fnclex
  loc_00409C81: 8985FCFEFFFF          mov var_104, eax
  loc_00409C87: 83BDFCFEFFFF00        cmp var_104, 00000000h
  loc_00409C8E: 7D26                  jge 00409CB6h
  loc_00409C90: 68A4000000            push 000000A4h
  loc_00409C95: 6840414000            push 00404140h
  loc_00409C9A: 8B8D00FFFFFF          mov ecx, var_100
  loc_00409CA0: 51                    push ecx
  loc_00409CA1: 8B95FCFEFFFF          mov edx, var_104
  loc_00409CA7: 52                    push edx
  loc_00409CA8: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00409CAE: 8985ACFEFFFF          mov var_154, eax
  loc_00409CB4: EB0A                  jmp 00409CC0h
  loc_00409CB6: C785ACFEFFFF00000000  mov var_154, 00000000h
  loc_00409CC0: 8D4DD0                lea ecx, var_30
  loc_00409CC3: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_00409CC9: 8D4DC4                lea ecx, var_3C
  loc_00409CCC: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_00409CD2: 8D4DB0                lea ecx, var_50
  loc_00409CD5: FF1520104000          call [00401020h] ; __vbaFreeVar
  loc_00409CDB: C745FC4C000000        mov var_4, 0000004Ch
  loc_00409CE2: 8B4508                mov eax, arg_8
  loc_00409CE5: 8B08                  mov ecx, [eax]
  loc_00409CE7: 8B5508                mov edx, arg_8
  loc_00409CEA: 52                    push edx
  loc_00409CEB: FF913C030000          call [ecx+0000033Ch]
  loc_00409CF1: 50                    push eax
  loc_00409CF2: 8D45C4                lea eax, var_3C
  loc_00409CF5: 50                    push eax
  loc_00409CF6: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_00409CFC: 898500FFFFFF          mov var_100, eax
  loc_00409D02: C745B804000280        mov var_48, 80020004h
  loc_00409D09: C745B00A000000        mov var_50, 0000000Ah
  loc_00409D10: 8D4DD0                lea ecx, var_30
  loc_00409D13: 51                    push ecx
  loc_00409D14: 8D55B0                lea edx, var_50
  loc_00409D17: 52                    push edx
  loc_00409D18: 8B4508                mov eax, arg_8
  loc_00409D1B: 83C040                add eax, 00000040h
  loc_00409D1E: 50                    push eax
  loc_00409D1F: 8B4D08                mov ecx, arg_8
  loc_00409D22: 8B11                  mov edx, [ecx]
  loc_00409D24: 8B4508                mov eax, arg_8
  loc_00409D27: 50                    push eax
  loc_00409D28: FF92F8060000          call [edx+000006F8h]
  loc_00409D2E: 898504FFFFFF          mov var_FC, eax
  loc_00409D34: 83BD04FFFFFF00        cmp var_FC, 00000000h
  loc_00409D3B: 7D23                  jge 00409D60h
  loc_00409D3D: 68F8060000            push 000006F8h
  loc_00409D42: 68783E4000            push 00403E78h ; "൭蠭棓䋩ᢤ㠧�麊仚㎭暙ᇏಷꨀ怀鏓慌敢㍬"
  loc_00409D47: 8B4D08                mov ecx, arg_8
  loc_00409D4A: 51                    push ecx
  loc_00409D4B: 8B9504FFFFFF          mov edx, var_FC
  loc_00409D51: 52                    push edx
  loc_00409D52: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00409D58: 8985A8FEFFFF          mov var_158, eax
  loc_00409D5E: EB0A                  jmp 00409D6Ah
  loc_00409D60: C785A8FEFFFF00000000  mov var_158, 00000000h
  loc_00409D6A: 8B45D0                mov eax, var_30
  loc_00409D6D: 50                    push eax
  loc_00409D6E: 8B8D00FFFFFF          mov ecx, var_100
  loc_00409D74: 8B11                  mov edx, [ecx]
  loc_00409D76: 8B8500FFFFFF          mov eax, var_100
  loc_00409D7C: 50                    push eax
  loc_00409D7D: FF92A4000000          call [edx+000000A4h]
  loc_00409D83: DBE2                  fnclex
  loc_00409D85: 8985FCFEFFFF          mov var_104, eax
  loc_00409D8B: 83BDFCFEFFFF00        cmp var_104, 00000000h
  loc_00409D92: 7D26                  jge 00409DBAh
  loc_00409D94: 68A4000000            push 000000A4h
  loc_00409D99: 6840414000            push 00404140h
  loc_00409D9E: 8B8D00FFFFFF          mov ecx, var_100
  loc_00409DA4: 51                    push ecx
  loc_00409DA5: 8B95FCFEFFFF          mov edx, var_104
  loc_00409DAB: 52                    push edx
  loc_00409DAC: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00409DB2: 8985A4FEFFFF          mov var_15C, eax
  loc_00409DB8: EB0A                  jmp 00409DC4h
  loc_00409DBA: C785A4FEFFFF00000000  mov var_15C, 00000000h
  loc_00409DC4: 8D4DD0                lea ecx, var_30
  loc_00409DC7: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_00409DCD: 8D4DC4                lea ecx, var_3C
  loc_00409DD0: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_00409DD6: 8D4DB0                lea ecx, var_50
  loc_00409DD9: FF1520104000          call [00401020h] ; __vbaFreeVar
  loc_00409DDF: C745FC4E000000        mov var_4, 0000004Eh
  loc_00409DE6: 8B4508                mov eax, arg_8
  loc_00409DE9: 8B08                  mov ecx, [eax]
  loc_00409DEB: 8B5508                mov edx, arg_8
  loc_00409DEE: 52                    push edx
  loc_00409DEF: FF9120030000          call [ecx+00000320h]
  loc_00409DF5: 50                    push eax
  loc_00409DF6: 8D45C4                lea eax, var_3C
  loc_00409DF9: 50                    push eax
  loc_00409DFA: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_00409E00: 898504FFFFFF          mov var_FC, eax
  loc_00409E06: C78558FFFFFFB8464000  mov var_A8, 004046B8h
  loc_00409E10: C78550FFFFFF08000000  mov var_B0, 00000008h
  loc_00409E1A: B810000000            mov eax, 00000010h
  loc_00409E1F: E88C7CFFFF            call 00401AB0h ; __vbaChkstk
  loc_00409E24: 8BCC                  mov ecx, esp
  loc_00409E26: 8B9550FFFFFF          mov edx, var_B0
  loc_00409E2C: 8911                  mov [ecx], edx
  loc_00409E2E: 8B8554FFFFFF          mov eax, var_AC
  loc_00409E34: 894104                mov [ecx+00000004h], eax
  loc_00409E37: 8B9558FFFFFF          mov edx, var_A8
  loc_00409E3D: 895108                mov [ecx+00000008h], edx
  loc_00409E40: 8B855CFFFFFF          mov eax, var_A4
  loc_00409E46: 89410C                mov [ecx+0000000Ch], eax
  loc_00409E49: 6870434000            push 00404370h ; "FromName"
  loc_00409E4E: 6860434000            push 00404360h ; "EMail"
  loc_00409E53: 8B4DD4                mov ecx, var_2C
  loc_00409E56: 51                    push ecx
  loc_00409E57: FF1588114000          call [00401188h] ; rtcGetSetting
  loc_00409E5D: 8BD0                  mov edx, eax
  loc_00409E5F: 8D4DD0                lea ecx, var_30
  loc_00409E62: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_00409E68: 50                    push eax
  loc_00409E69: 8B9504FFFFFF          mov edx, var_FC
  loc_00409E6F: 8B02                  mov eax, [edx]
  loc_00409E71: 8B8D04FFFFFF          mov ecx, var_FC
  loc_00409E77: 51                    push ecx
  loc_00409E78: FF90A4000000          call [eax+000000A4h]
  loc_00409E7E: DBE2                  fnclex
  loc_00409E80: 898500FFFFFF          mov var_100, eax
  loc_00409E86: 83BD00FFFFFF00        cmp var_100, 00000000h
  loc_00409E8D: 7D26                  jge 00409EB5h
  loc_00409E8F: 68A4000000            push 000000A4h
  loc_00409E94: 6840414000            push 00404140h
  loc_00409E99: 8B9504FFFFFF          mov edx, var_FC
  loc_00409E9F: 52                    push edx
  loc_00409EA0: 8B8500FFFFFF          mov eax, var_100
  loc_00409EA6: 50                    push eax
  loc_00409EA7: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00409EAD: 8985A0FEFFFF          mov var_160, eax
  loc_00409EB3: EB0A                  jmp 00409EBFh
  loc_00409EB5: C785A0FEFFFF00000000  mov var_160, 00000000h
  loc_00409EBF: 8D4DD0                lea ecx, var_30
  loc_00409EC2: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_00409EC8: 8D4DC4                lea ecx, var_3C
  loc_00409ECB: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_00409ED1: C745FC50000000        mov var_4, 00000050h
  loc_00409ED8: 8B4D08                mov ecx, arg_8
  loc_00409EDB: 8B11                  mov edx, [ecx]
  loc_00409EDD: 8B4508                mov eax, arg_8
  loc_00409EE0: 50                    push eax
  loc_00409EE1: FF921C030000          call [edx+0000031Ch]
  loc_00409EE7: 50                    push eax
  loc_00409EE8: 8D4DC4                lea ecx, var_3C
  loc_00409EEB: 51                    push ecx
  loc_00409EEC: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_00409EF2: 898504FFFFFF          mov var_FC, eax
  loc_00409EF8: C78558FFFFFFB8464000  mov var_A8, 004046B8h
  loc_00409F02: C78550FFFFFF08000000  mov var_B0, 00000008h
  loc_00409F0C: B810000000            mov eax, 00000010h
  loc_00409F11: E89A7BFFFF            call 00401AB0h ; __vbaChkstk
  loc_00409F16: 8BD4                  mov edx, esp
  loc_00409F18: 8B8550FFFFFF          mov eax, var_B0
  loc_00409F1E: 8902                  mov [edx], eax
  loc_00409F20: 8B8D54FFFFFF          mov ecx, var_AC
  loc_00409F26: 894A04                mov [edx+00000004h], ecx
  loc_00409F29: 8B8558FFFFFF          mov eax, var_A8
  loc_00409F2F: 894208                mov [edx+00000008h], eax
  loc_00409F32: 8B8D5CFFFFFF          mov ecx, var_A4
  loc_00409F38: 894A0C                mov [edx+0000000Ch], ecx
  loc_00409F3B: 6888434000            push 00404388h ; "FromAddress"
  loc_00409F40: 6860434000            push 00404360h ; "EMail"
  loc_00409F45: 8B55D4                mov edx, var_2C
  loc_00409F48: 52                    push edx
  loc_00409F49: FF1588114000          call [00401188h] ; rtcGetSetting
  loc_00409F4F: 8BD0                  mov edx, eax
  loc_00409F51: 8D4DD0                lea ecx, var_30
  loc_00409F54: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_00409F5A: 50                    push eax
  loc_00409F5B: 8B8504FFFFFF          mov eax, var_FC
  loc_00409F61: 8B08                  mov ecx, [eax]
  loc_00409F63: 8B9504FFFFFF          mov edx, var_FC
  loc_00409F69: 52                    push edx
  loc_00409F6A: FF91A4000000          call [ecx+000000A4h]
  loc_00409F70: DBE2                  fnclex
  loc_00409F72: 898500FFFFFF          mov var_100, eax
  loc_00409F78: 83BD00FFFFFF00        cmp var_100, 00000000h
  loc_00409F7F: 7D26                  jge 00409FA7h
  loc_00409F81: 68A4000000            push 000000A4h
  loc_00409F86: 6840414000            push 00404140h
  loc_00409F8B: 8B8504FFFFFF          mov eax, var_FC
  loc_00409F91: 50                    push eax
  loc_00409F92: 8B8D00FFFFFF          mov ecx, var_100
  loc_00409F98: 51                    push ecx
  loc_00409F99: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_00409F9F: 89859CFEFFFF          mov var_164, eax
  loc_00409FA5: EB0A                  jmp 00409FB1h
  loc_00409FA7: C7859CFEFFFF00000000  mov var_164, 00000000h
  loc_00409FB1: 8D4DD0                lea ecx, var_30
  loc_00409FB4: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_00409FBA: 8D4DC4                lea ecx, var_3C
  loc_00409FBD: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_00409FC3: C745FC52000000        mov var_4, 00000052h
  loc_00409FCA: 8B5508                mov edx, arg_8
  loc_00409FCD: 8B02                  mov eax, [edx]
  loc_00409FCF: 8B4D08                mov ecx, arg_8
  loc_00409FD2: 51                    push ecx
  loc_00409FD3: FF9024030000          call [eax+00000324h]
  loc_00409FD9: 50                    push eax
  loc_00409FDA: 8D55C4                lea edx, var_3C
  loc_00409FDD: 52                    push edx
  loc_00409FDE: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_00409FE4: 898504FFFFFF          mov var_FC, eax
  loc_00409FEA: C78558FFFFFFB8464000  mov var_A8, 004046B8h
  loc_00409FF4: C78550FFFFFF08000000  mov var_B0, 00000008h
  loc_00409FFE: B810000000            mov eax, 00000010h
  loc_0040A003: E8A87AFFFF            call 00401AB0h ; __vbaChkstk
  loc_0040A008: 8BC4                  mov eax, esp
  loc_0040A00A: 8B8D50FFFFFF          mov ecx, var_B0
  loc_0040A010: 8908                  mov [eax], ecx
  loc_0040A012: 8B9554FFFFFF          mov edx, var_AC
  loc_0040A018: 895004                mov [eax+00000004h], edx
  loc_0040A01B: 8B8D58FFFFFF          mov ecx, var_A8
  loc_0040A021: 894808                mov [eax+00000008h], ecx
  loc_0040A024: 8B955CFFFFFF          mov edx, var_A4
  loc_0040A02A: 89500C                mov [eax+0000000Ch], edx
  loc_0040A02D: 68A4434000            push 004043A4h ; "RemoteHost"
  loc_0040A032: 6860434000            push 00404360h ; "EMail"
  loc_0040A037: 8B45D4                mov eax, var_2C
  loc_0040A03A: 50                    push eax
  loc_0040A03B: FF1588114000          call [00401188h] ; rtcGetSetting
  loc_0040A041: 8BD0                  mov edx, eax
  loc_0040A043: 8D4DD0                lea ecx, var_30
  loc_0040A046: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040A04C: 50                    push eax
  loc_0040A04D: 8B8D04FFFFFF          mov ecx, var_FC
  loc_0040A053: 8B11                  mov edx, [ecx]
  loc_0040A055: 8B8504FFFFFF          mov eax, var_FC
  loc_0040A05B: 50                    push eax
  loc_0040A05C: FF92A4000000          call [edx+000000A4h]
  loc_0040A062: DBE2                  fnclex
  loc_0040A064: 898500FFFFFF          mov var_100, eax
  loc_0040A06A: 83BD00FFFFFF00        cmp var_100, 00000000h
  loc_0040A071: 7D26                  jge 0040A099h
  loc_0040A073: 68A4000000            push 000000A4h
  loc_0040A078: 6840414000            push 00404140h
  loc_0040A07D: 8B8D04FFFFFF          mov ecx, var_FC
  loc_0040A083: 51                    push ecx
  loc_0040A084: 8B9500FFFFFF          mov edx, var_100
  loc_0040A08A: 52                    push edx
  loc_0040A08B: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040A091: 898598FEFFFF          mov var_168, eax
  loc_0040A097: EB0A                  jmp 0040A0A3h
  loc_0040A099: C78598FEFFFF00000000  mov var_168, 00000000h
  loc_0040A0A3: 8D4DD0                lea ecx, var_30
  loc_0040A0A6: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040A0AC: 8D4DC4                lea ecx, var_3C
  loc_0040A0AF: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_0040A0B5: C745FC54000000        mov var_4, 00000054h
  loc_0040A0BC: 8B4508                mov eax, arg_8
  loc_0040A0BF: 8B08                  mov ecx, [eax]
  loc_0040A0C1: 8B5508                mov edx, arg_8
  loc_0040A0C4: 52                    push edx
  loc_0040A0C5: FF9108030000          call [ecx+00000308h]
  loc_0040A0CB: 50                    push eax
  loc_0040A0CC: 8D45C4                lea eax, var_3C
  loc_0040A0CF: 50                    push eax
  loc_0040A0D0: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_0040A0D6: 898504FFFFFF          mov var_FC, eax
  loc_0040A0DC: C78558FFFFFFB8464000  mov var_A8, 004046B8h
  loc_0040A0E6: C78550FFFFFF08000000  mov var_B0, 00000008h
  loc_0040A0F0: B810000000            mov eax, 00000010h
  loc_0040A0F5: E8B679FFFF            call 00401AB0h ; __vbaChkstk
  loc_0040A0FA: 8BCC                  mov ecx, esp
  loc_0040A0FC: 8B9550FFFFFF          mov edx, var_B0
  loc_0040A102: 8911                  mov [ecx], edx
  loc_0040A104: 8B8554FFFFFF          mov eax, var_AC
  loc_0040A10A: 894104                mov [ecx+00000004h], eax
  loc_0040A10D: 8B9558FFFFFF          mov edx, var_A8
  loc_0040A113: 895108                mov [ecx+00000008h], edx
  loc_0040A116: 8B855CFFFFFF          mov eax, var_A4
  loc_0040A11C: 89410C                mov [ecx+0000000Ch], eax
  loc_0040A11F: 68C0434000            push 004043C0h ; "HTM"
  loc_0040A124: 6860434000            push 00404360h ; "EMail"
  loc_0040A129: 8B4DD4                mov ecx, var_2C
  loc_0040A12C: 51                    push ecx
  loc_0040A12D: FF1588114000          call [00401188h] ; rtcGetSetting
  loc_0040A133: 8BD0                  mov edx, eax
  loc_0040A135: 8D4DD0                lea ecx, var_30
  loc_0040A138: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040A13E: 50                    push eax
  loc_0040A13F: 8B9504FFFFFF          mov edx, var_FC
  loc_0040A145: 8B02                  mov eax, [edx]
  loc_0040A147: 8B8D04FFFFFF          mov ecx, var_FC
  loc_0040A14D: 51                    push ecx
  loc_0040A14E: FF90A4000000          call [eax+000000A4h]
  loc_0040A154: DBE2                  fnclex
  loc_0040A156: 898500FFFFFF          mov var_100, eax
  loc_0040A15C: 83BD00FFFFFF00        cmp var_100, 00000000h
  loc_0040A163: 7D26                  jge 0040A18Bh
  loc_0040A165: 68A4000000            push 000000A4h
  loc_0040A16A: 6840414000            push 00404140h
  loc_0040A16F: 8B9504FFFFFF          mov edx, var_FC
  loc_0040A175: 52                    push edx
  loc_0040A176: 8B8500FFFFFF          mov eax, var_100
  loc_0040A17C: 50                    push eax
  loc_0040A17D: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040A183: 898594FEFFFF          mov var_16C, eax
  loc_0040A189: EB0A                  jmp 0040A195h
  loc_0040A18B: C78594FEFFFF00000000  mov var_16C, 00000000h
  loc_0040A195: 8D4DD0                lea ecx, var_30
  loc_0040A198: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040A19E: 8D4DC4                lea ecx, var_3C
  loc_0040A1A1: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_0040A1A7: C745FC56000000        mov var_4, 00000056h
  loc_0040A1AE: 8B4D08                mov ecx, arg_8
  loc_0040A1B1: 8B11                  mov edx, [ecx]
  loc_0040A1B3: 8B4508                mov eax, arg_8
  loc_0040A1B6: 50                    push eax
  loc_0040A1B7: FF920C030000          call [edx+0000030Ch]
  loc_0040A1BD: 50                    push eax
  loc_0040A1BE: 8D4DC4                lea ecx, var_3C
  loc_0040A1C1: 51                    push ecx
  loc_0040A1C2: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_0040A1C8: 898504FFFFFF          mov var_FC, eax
  loc_0040A1CE: C78558FFFFFFB8464000  mov var_A8, 004046B8h
  loc_0040A1D8: C78550FFFFFF08000000  mov var_B0, 00000008h
  loc_0040A1E2: B810000000            mov eax, 00000010h
  loc_0040A1E7: E8C478FFFF            call 00401AB0h ; __vbaChkstk
  loc_0040A1EC: 8BD4                  mov edx, esp
  loc_0040A1EE: 8B8550FFFFFF          mov eax, var_B0
  loc_0040A1F4: 8902                  mov [edx], eax
  loc_0040A1F6: 8B8D54FFFFFF          mov ecx, var_AC
  loc_0040A1FC: 894A04                mov [edx+00000004h], ecx
  loc_0040A1FF: 8B8558FFFFFF          mov eax, var_A8
  loc_0040A205: 894208                mov [edx+00000008h], eax
  loc_0040A208: 8B8D5CFFFFFF          mov ecx, var_A4
  loc_0040A20E: 894A0C                mov [edx+0000000Ch], ecx
  loc_0040A211: 68CC434000            push 004043CCh ; "TXT"
  loc_0040A216: 6860434000            push 00404360h ; "EMail"
  loc_0040A21B: 8B55D4                mov edx, var_2C
  loc_0040A21E: 52                    push edx
  loc_0040A21F: FF1588114000          call [00401188h] ; rtcGetSetting
  loc_0040A225: 8BD0                  mov edx, eax
  loc_0040A227: 8D4DD0                lea ecx, var_30
  loc_0040A22A: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040A230: 50                    push eax
  loc_0040A231: 8B8504FFFFFF          mov eax, var_FC
  loc_0040A237: 8B08                  mov ecx, [eax]
  loc_0040A239: 8B9504FFFFFF          mov edx, var_FC
  loc_0040A23F: 52                    push edx
  loc_0040A240: FF91A4000000          call [ecx+000000A4h]
  loc_0040A246: DBE2                  fnclex
  loc_0040A248: 898500FFFFFF          mov var_100, eax
  loc_0040A24E: 83BD00FFFFFF00        cmp var_100, 00000000h
  loc_0040A255: 7D26                  jge 0040A27Dh
  loc_0040A257: 68A4000000            push 000000A4h
  loc_0040A25C: 6840414000            push 00404140h
  loc_0040A261: 8B8504FFFFFF          mov eax, var_FC
  loc_0040A267: 50                    push eax
  loc_0040A268: 8B8D00FFFFFF          mov ecx, var_100
  loc_0040A26E: 51                    push ecx
  loc_0040A26F: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040A275: 898590FEFFFF          mov var_170, eax
  loc_0040A27B: EB0A                  jmp 0040A287h
  loc_0040A27D: C78590FEFFFF00000000  mov var_170, 00000000h
  loc_0040A287: 8D4DD0                lea ecx, var_30
  loc_0040A28A: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040A290: 8D4DC4                lea ecx, var_3C
  loc_0040A293: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_0040A299: C745FC58000000        mov var_4, 00000058h
  loc_0040A2A0: C78558FFFFFF01000000  mov var_A8, 00000001h
  loc_0040A2AA: C78550FFFFFF02000000  mov var_B0, 00000002h
  loc_0040A2B4: B810000000            mov eax, 00000010h
  loc_0040A2B9: E8F277FFFF            call 00401AB0h ; __vbaChkstk
  loc_0040A2BE: 8BD4                  mov edx, esp
  loc_0040A2C0: 8B8550FFFFFF          mov eax, var_B0
  loc_0040A2C6: 8902                  mov [edx], eax
  loc_0040A2C8: 8B8D54FFFFFF          mov ecx, var_AC
  loc_0040A2CE: 894A04                mov [edx+00000004h], ecx
  loc_0040A2D1: 8B8558FFFFFF          mov eax, var_A8
  loc_0040A2D7: 894208                mov [edx+00000008h], eax
  loc_0040A2DA: 8B8D5CFFFFFF          mov ecx, var_A4
  loc_0040A2E0: 894A0C                mov [edx+0000000Ch], ecx
  loc_0040A2E3: 6894424000            push 00404294h ; "Cd_Cliente"
  loc_0040A2E8: 68D4404000            push 004040D4h ; "LOTO"
  loc_0040A2ED: 687C424000            push 0040427Ch ; "META.INI"
  loc_0040A2F2: FF1588114000          call [00401188h] ; rtcGetSetting
  loc_0040A2F8: 8BD0                  mov edx, eax
  loc_0040A2FA: 8D4DD0                lea ecx, var_30
  loc_0040A2FD: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040A303: 50                    push eax
  loc_0040A304: FF1520114000          call [00401120h] ; __vbaI2Str
  loc_0040A30A: 8B5508                mov edx, arg_8
  loc_0040A30D: 66894258              mov [edx+00000058h], ax
  loc_0040A311: 8D4DD0                lea ecx, var_30
  loc_0040A314: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040A31A: E9FD010000            jmp 0040A51Ch
  loc_0040A31F: C745FC5B000000        mov var_4, 0000005Bh
  loc_0040A326: BA68454000            mov edx, 00404568h ; "RecuperaRegistro"
  loc_0040A32B: 8D4DCC                lea ecx, var_34
  loc_0040A32E: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040A334: BA243E4000            mov edx, 00403E24h ; "frmConfigura"
  loc_0040A339: 8D4DD0                lea ecx, var_30
  loc_0040A33C: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040A342: 8D45CC                lea eax, var_34
  loc_0040A345: 50                    push eax
  loc_0040A346: 8D4DD0                lea ecx, var_30
  loc_0040A349: 51                    push ecx
  loc_0040A34A: E881120000            call 0040B5D0h
  loc_0040A34F: 8985E4FEFFFF          mov var_11C, eax
  loc_0040A355: 8D55CC                lea edx, var_34
  loc_0040A358: 52                    push edx
  loc_0040A359: 8D45D0                lea eax, var_30
  loc_0040A35C: 50                    push eax
  loc_0040A35D: 6A02                  push 00000002h
  loc_0040A35F: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_0040A365: 83C40C                add esp, 0000000Ch
  loc_0040A368: 8B8DE4FEFFFF          mov ecx, var_11C
  loc_0040A36E: 898D8CFEFFFF          mov var_174, ecx
  loc_0040A374: 83BD8CFEFFFF03        cmp var_174, 00000003h
  loc_0040A37B: 7424                  jz 0040A3A1h
  loc_0040A37D: 83BD8CFEFFFF04        cmp var_174, 00000004h
  loc_0040A384: 0F8472010000          jz 0040A4FCh
  loc_0040A38A: 83BD8CFEFFFF05        cmp var_174, 00000005h
  loc_0040A391: 0F8476010000          jz 0040A50Dh
  loc_0040A397: E980010000            jmp 0040A51Ch
  loc_0040A39C: E97B010000            jmp 0040A51Ch
  loc_0040A3A1: C745FC5D000000        mov var_4, 0000005Dh
  loc_0040A3A8: FF157C114000          call [0040117Ch] ; rtcErrObj
  loc_0040A3AE: 50                    push eax
  loc_0040A3AF: 8D55C0                lea edx, var_40
  loc_0040A3B2: 52                    push edx
  loc_0040A3B3: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_0040A3B9: 8985FCFEFFFF          mov var_104, eax
  loc_0040A3BF: C7458804000280        mov var_78, 80020004h
  loc_0040A3C6: C745800A000000        mov var_80, 0000000Ah
  loc_0040A3CD: C7459804000280        mov var_68, 80020004h
  loc_0040A3D4: C745900A000000        mov var_70, 0000000Ah
  loc_0040A3DB: C745A804000280        mov var_58, 80020004h
  loc_0040A3E2: C745A00A000000        mov var_60, 0000000Ah
  loc_0040A3E9: C745B804000280        mov var_48, 80020004h
  loc_0040A3F0: C745B00A000000        mov var_50, 0000000Ah
  loc_0040A3F7: FF157C114000          call [0040117Ch] ; rtcErrObj
  loc_0040A3FD: 50                    push eax
  loc_0040A3FE: 8D45C4                lea eax, var_3C
  loc_0040A401: 50                    push eax
  loc_0040A402: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_0040A408: 898504FFFFFF          mov var_FC, eax
  loc_0040A40E: 8D8D08FFFFFF          lea ecx, var_F8
  loc_0040A414: 51                    push ecx
  loc_0040A415: 8B9504FFFFFF          mov edx, var_FC
  loc_0040A41B: 8B02                  mov eax, [edx]
  loc_0040A41D: 8B8D04FFFFFF          mov ecx, var_FC
  loc_0040A423: 51                    push ecx
  loc_0040A424: FF501C                call [eax+0000001Ch]
  loc_0040A427: DBE2                  fnclex
  loc_0040A429: 898500FFFFFF          mov var_100, eax
  loc_0040A42F: 83BD00FFFFFF00        cmp var_100, 00000000h
  loc_0040A436: 7D23                  jge 0040A45Bh
  loc_0040A438: 6A1C                  push 0000001Ch
  loc_0040A43A: 68B8444000            push 004044B8h
  loc_0040A43F: 8B9504FFFFFF          mov edx, var_FC
  loc_0040A445: 52                    push edx
  loc_0040A446: 8B8500FFFFFF          mov eax, var_100
  loc_0040A44C: 50                    push eax
  loc_0040A44D: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040A453: 898588FEFFFF          mov var_178, eax
  loc_0040A459: EB0A                  jmp 0040A465h
  loc_0040A45B: C78588FEFFFF00000000  mov var_178, 00000000h
  loc_0040A465: 8D4D80                lea ecx, var_80
  loc_0040A468: 51                    push ecx
  loc_0040A469: 8D5590                lea edx, var_70
  loc_0040A46C: 52                    push edx
  loc_0040A46D: 8D45A0                lea eax, var_60
  loc_0040A470: 50                    push eax
  loc_0040A471: 8D4DB0                lea ecx, var_50
  loc_0040A474: 51                    push ecx
  loc_0040A475: 8B9508FFFFFF          mov edx, var_F8
  loc_0040A47B: 52                    push edx
  loc_0040A47C: 8B85FCFEFFFF          mov eax, var_104
  loc_0040A482: 8B08                  mov ecx, [eax]
  loc_0040A484: 8B95FCFEFFFF          mov edx, var_104
  loc_0040A48A: 52                    push edx
  loc_0040A48B: FF5144                call [ecx+00000044h]
  loc_0040A48E: DBE2                  fnclex
  loc_0040A490: 8985F8FEFFFF          mov var_108, eax
  loc_0040A496: 83BDF8FEFFFF00        cmp var_108, 00000000h
  loc_0040A49D: 7D23                  jge 0040A4C2h
  loc_0040A49F: 6A44                  push 00000044h
  loc_0040A4A1: 68B8444000            push 004044B8h
  loc_0040A4A6: 8B85FCFEFFFF          mov eax, var_104
  loc_0040A4AC: 50                    push eax
  loc_0040A4AD: 8B8DF8FEFFFF          mov ecx, var_108
  loc_0040A4B3: 51                    push ecx
  loc_0040A4B4: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040A4BA: 898584FEFFFF          mov var_17C, eax
  loc_0040A4C0: EB0A                  jmp 0040A4CCh
  loc_0040A4C2: C78584FEFFFF00000000  mov var_17C, 00000000h
  loc_0040A4CC: 8D55C0                lea edx, var_40
  loc_0040A4CF: 52                    push edx
  loc_0040A4D0: 8D45C4                lea eax, var_3C
  loc_0040A4D3: 50                    push eax
  loc_0040A4D4: 6A02                  push 00000002h
  loc_0040A4D6: FF1534104000          call [00401034h] ; __vbaFreeObjList
  loc_0040A4DC: 83C40C                add esp, 0000000Ch
  loc_0040A4DF: 8D4D80                lea ecx, var_80
  loc_0040A4E2: 51                    push ecx
  loc_0040A4E3: 8D5590                lea edx, var_70
  loc_0040A4E6: 52                    push edx
  loc_0040A4E7: 8D45A0                lea eax, var_60
  loc_0040A4EA: 50                    push eax
  loc_0040A4EB: 8D4DB0                lea ecx, var_50
  loc_0040A4EE: 51                    push ecx
  loc_0040A4EF: 6A04                  push 00000004h
  loc_0040A4F1: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_0040A4F7: 83C414                add esp, 00000014h
  loc_0040A4FA: EB20                  jmp 0040A51Ch
  loc_0040A4FC: C745FC5F000000        mov var_4, 0000005Fh
  loc_0040A503: 6AFE                  push FFFFFFFEh
  loc_0040A505: FF1548104000          call [00401048h] ; __vbaResume
  loc_0040A50B: EB0F                  jmp 0040A51Ch
  loc_0040A50D: C745FC61000000        mov var_4, 00000061h
  loc_0040A514: 6AFF                  push FFFFFFFFh
  loc_0040A516: FF1548104000          call [00401048h] ; __vbaResume
  loc_0040A51C: FF1574104000          call [00401074h] ; __vbaExitProc
  loc_0040A522: 6890A54000            push 0040A590h ; "쀳䶋擠ඉ"
  loc_0040A527: EB54                  jmp 0040A57Dh
  loc_0040A529: 8D55C8                lea edx, var_38
  loc_0040A52C: 52                    push edx
  loc_0040A52D: 8D45CC                lea eax, var_34
  loc_0040A530: 50                    push eax
  loc_0040A531: 8D4DD0                lea ecx, var_30
  loc_0040A534: 51                    push ecx
  loc_0040A535: 6A03                  push 00000003h
  loc_0040A537: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_0040A53D: 83C410                add esp, 00000010h
  loc_0040A540: 8D55C0                lea edx, var_40
  loc_0040A543: 52                    push edx
  loc_0040A544: 8D45C4                lea eax, var_3C
  loc_0040A547: 50                    push eax
  loc_0040A548: 6A02                  push 00000002h
  loc_0040A54A: FF1534104000          call [00401034h] ; __vbaFreeObjList
  loc_0040A550: 83C40C                add esp, 0000000Ch
  loc_0040A553: 8D8D60FFFFFF          lea ecx, var_A0
  loc_0040A559: 51                    push ecx
  loc_0040A55A: 8D9570FFFFFF          lea edx, var_90
  loc_0040A560: 52                    push edx
  loc_0040A561: 8D4580                lea eax, var_80
  loc_0040A564: 50                    push eax
  loc_0040A565: 8D4D90                lea ecx, var_70
  loc_0040A568: 51                    push ecx
  loc_0040A569: 8D55A0                lea edx, var_60
  loc_0040A56C: 52                    push edx
  loc_0040A56D: 8D45B0                lea eax, var_50
  loc_0040A570: 50                    push eax
  loc_0040A571: 6A06                  push 00000006h
  loc_0040A573: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_0040A579: 83C41C                add esp, 0000001Ch
  loc_0040A57C: C3                    ret
  loc_0040A57D: 8D4DDC                lea ecx, var_24
  loc_0040A580: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040A586: 8D4DD4                lea ecx, var_2C
  loc_0040A589: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040A58F: C3                    ret
  loc_0040A590: 33C0                  xor eax, eax
  loc_0040A592: 8B4DE0                mov ecx, var_20
  loc_0040A595: 64890D00000000        mov fs:[00000000h], ecx
  loc_0040A59C: 5F                    pop edi
  loc_0040A59D: 5E                    pop esi
  loc_0040A59E: 5B                    pop ebx
  loc_0040A59F: 8BE5                  mov esp, ebp
  loc_0040A5A1: 5D                    pop ebp
  loc_0040A5A2: C20400                retn 0004h
End Sub

Private Sub Proc_0_6_40B130() '40B130
  loc_0040B130: 55                    push ebp
  loc_0040B131: 8BEC                  mov ebp, esp
  loc_0040B133: 83EC08                sub esp, 00000008h
  loc_0040B136: 68B61A4000            push 00401AB6h ; __vbaExceptHandler
  loc_0040B13B: 64A100000000          mov eax, fs:[00000000h]
  loc_0040B141: 50                    push eax
  loc_0040B142: 64892500000000        mov fs:[00000000h], esp
  loc_0040B149: 81EC5C010000          sub esp, 0000015Ch
  loc_0040B14F: 53                    push ebx
  loc_0040B150: 56                    push esi
  loc_0040B151: 57                    push edi
  loc_0040B152: 8965F8                mov var_8, esp
  loc_0040B155: C745FCB0194000        mov var_4, 004019B0h
  loc_0040B15C: 33F6                  xor esi, esi
  loc_0040B15E: 8D45DC                lea eax, var_24
  loc_0040B161: 56                    push esi
  loc_0040B162: 6A13                  push 00000013h
  loc_0040B164: 6A01                  push 00000001h
  loc_0040B166: 56                    push esi
  loc_0040B167: 50                    push eax
  loc_0040B168: 6A10                  push 00000010h
  loc_0040B16A: 6880080000            push 00000880h
  loc_0040B16F: 8975E0                mov var_20, esi
  loc_0040B172: 8975DC                mov var_24, esi
  loc_0040B175: 8975CC                mov var_34, esi
  loc_0040B178: 8975BC                mov var_44, esi
  loc_0040B17B: 8975AC                mov var_54, esi
  loc_0040B17E: 89759C                mov var_64, esi
  loc_0040B181: 89758C                mov var_74, esi
  loc_0040B184: 89B57CFFFFFF          mov var_84, esi
  loc_0040B18A: 89B56CFFFFFF          mov var_94, esi
  loc_0040B190: 89B55CFFFFFF          mov var_A4, esi
  loc_0040B196: 89B54CFFFFFF          mov var_B4, esi
  loc_0040B19C: 89B53CFFFFFF          mov var_C4, esi
  loc_0040B1A2: 89B52CFFFFFF          mov var_D4, esi
  loc_0040B1A8: 89B51CFFFFFF          mov var_E4, esi
  loc_0040B1AE: 89B50CFFFFFF          mov var_F4, esi
  loc_0040B1B4: 89B5FCFEFFFF          mov var_104, esi
  loc_0040B1BA: 89B5ECFEFFFF          mov var_114, esi
  loc_0040B1C0: 89B5DCFEFFFF          mov var_124, esi
  loc_0040B1C6: 89B5CCFEFFFF          mov var_134, esi
  loc_0040B1CC: 89B5BCFEFFFF          mov var_144, esi
  loc_0040B1D2: 89B5ACFEFFFF          mov var_154, esi
  loc_0040B1D8: 89B59CFEFFFF          mov var_164, esi
  loc_0040B1DE: FF15E4104000          call [004010E4h] ; __vbaRedim
  loc_0040B1E4: 8B45DC                mov eax, var_24
  loc_0040B1E7: C745D4DC414000        mov var_2C, 004041DCh ; "Nm_Server"
  loc_0040B1EE: C745CC08000000        mov var_34, 00000008h
  loc_0040B1F5: 83C41C                add esp, 0000001Ch
  loc_0040B1F8: 8B4814                mov ecx, [eax+00000014h]
  loc_0040B1FB: 8D55CC                lea edx, var_34
  loc_0040B1FE: C1E104                shl ecx, 04h
  loc_0040B201: 8BF9                  mov edi, ecx
  loc_0040B203: 8B480C                mov ecx, [eax+0000000Ch]
  loc_0040B206: 2BCF                  sub ecx, edi
  loc_0040B208: 8B3D9C114000          mov edi, [0040119Ch] ; __vbaVarCopy
  loc_0040B20E: FFD7                  call edi
  loc_0040B210: 8B5D08                mov ebx, arg_8
  loc_0040B213: 8B45DC                mov eax, var_24
  loc_0040B216: C745BC08400000        mov var_44, 00004008h
  loc_0040B21D: 8D5334                lea edx, [ebx+00000034h]
  loc_0040B220: 8955C4                mov var_3C, edx
  loc_0040B223: 8B4814                mov ecx, [eax+00000014h]
  loc_0040B226: C1E104                shl ecx, 04h
  loc_0040B229: 898D94FEFFFF          mov var_16C, ecx
  loc_0040B22F: 8B480C                mov ecx, [eax+0000000Ch]
  loc_0040B232: 8B8594FEFFFF          mov eax, var_16C
  loc_0040B238: 8D55BC                lea edx, var_44
  loc_0040B23B: 2BC8                  sub ecx, eax
  loc_0040B23D: 83C110                add ecx, 00000010h
  loc_0040B240: FF15AC104000          call [004010ACh] ; __vbaVarZero
  loc_0040B246: 8B45DC                mov eax, var_24
  loc_0040B249: B902000000            mov ecx, 00000002h
  loc_0040B24E: C745B4F4414000        mov var_4C, 004041F4h ; "Nm_Database"
  loc_0040B255: C745AC08000000        mov var_54, 00000008h
  loc_0040B25C: 2B4814                sub ecx, [eax+00000014h]
  loc_0040B25F: 8D55AC                lea edx, var_54
  loc_0040B262: C1E104                shl ecx, 04h
  loc_0040B265: 03480C                add ecx, [eax+0000000Ch]
  loc_0040B268: FFD7                  call edi
  loc_0040B26A: 8B45DC                mov eax, var_24
  loc_0040B26D: 8D4B38                lea ecx, [ebx+00000038h]
  loc_0040B270: 894DA4                mov var_5C, ecx
  loc_0040B273: B903000000            mov ecx, 00000003h
  loc_0040B278: C7459C08400000        mov var_64, 00004008h
  loc_0040B27F: 2B4814                sub ecx, [eax+00000014h]
  loc_0040B282: 8D559C                lea edx, var_64
  loc_0040B285: C1E104                shl ecx, 04h
  loc_0040B288: 03480C                add ecx, [eax+0000000Ch]
  loc_0040B28B: FF15AC104000          call [004010ACh] ; __vbaVarZero
  loc_0040B291: 8B45DC                mov eax, var_24
  loc_0040B294: B904000000            mov ecx, 00000004h
  loc_0040B299: C7459410424000        mov var_6C, 00404210h ; "User"
  loc_0040B2A0: C7458C08000000        mov var_74, 00000008h
  loc_0040B2A7: 2B4814                sub ecx, [eax+00000014h]
  loc_0040B2AA: 8D558C                lea edx, var_74
  loc_0040B2AD: C1E104                shl ecx, 04h
  loc_0040B2B0: 03480C                add ecx, [eax+0000000Ch]
  loc_0040B2B3: FFD7                  call edi
  loc_0040B2B5: 8B45DC                mov eax, var_24
  loc_0040B2B8: 8D533C                lea edx, [ebx+0000003Ch]
  loc_0040B2BB: B905000000            mov ecx, 00000005h
  loc_0040B2C0: 895584                mov var_7C, edx
  loc_0040B2C3: C7857CFFFFFF08400000  mov var_84, 00004008h
  loc_0040B2CD: 2B4814                sub ecx, [eax+00000014h]
  loc_0040B2D0: 8D957CFFFFFF          lea edx, var_84
  loc_0040B2D6: C1E104                shl ecx, 04h
  loc_0040B2D9: 03480C                add ecx, [eax+0000000Ch]
  loc_0040B2DC: FF15AC104000          call [004010ACh] ; __vbaVarZero
  loc_0040B2E2: 8B45DC                mov eax, var_24
  loc_0040B2E5: B906000000            mov ecx, 00000006h
  loc_0040B2EA: C78574FFFFFF20424000  mov var_8C, 00404220h ; "Password"
  loc_0040B2F4: C7856CFFFFFF08000000  mov var_94, 00000008h
  loc_0040B2FE: 2B4814                sub ecx, [eax+00000014h]
  loc_0040B301: 8D956CFFFFFF          lea edx, var_94
  loc_0040B307: C1E104                shl ecx, 04h
  loc_0040B30A: 03480C                add ecx, [eax+0000000Ch]
  loc_0040B30D: FFD7                  call edi
  loc_0040B30F: 8D4340                lea eax, [ebx+00000040h]
  loc_0040B312: B907000000            mov ecx, 00000007h
  loc_0040B317: 898564FFFFFF          mov var_9C, eax
  loc_0040B31D: 8B45DC                mov eax, var_24
  loc_0040B320: C7855CFFFFFF08400000  mov var_A4, 00004008h
  loc_0040B32A: 8D955CFFFFFF          lea edx, var_A4
  loc_0040B330: 2B4814                sub ecx, [eax+00000014h]
  loc_0040B333: C1E104                shl ecx, 04h
  loc_0040B336: 03480C                add ecx, [eax+0000000Ch]
  loc_0040B339: FF15AC104000          call [004010ACh] ; __vbaVarZero
  loc_0040B33F: 8B45DC                mov eax, var_24
  loc_0040B342: B908000000            mov ecx, 00000008h
  loc_0040B347: C78554FFFFFF38424000  mov var_AC, 00404238h ; "StrConexao"
  loc_0040B351: 898D4CFFFFFF          mov var_B4, ecx
  loc_0040B357: 2B4814                sub ecx, [eax+00000014h]
  loc_0040B35A: 8D954CFFFFFF          lea edx, var_B4
  loc_0040B360: C1E104                shl ecx, 04h
  loc_0040B363: 03480C                add ecx, [eax+0000000Ch]
  loc_0040B366: FFD7                  call edi
  loc_0040B368: 8B45DC                mov eax, var_24
  loc_0040B36B: 8D4B44                lea ecx, [ebx+00000044h]
  loc_0040B36E: 898D44FFFFFF          mov var_BC, ecx
  loc_0040B374: B909000000            mov ecx, 00000009h
  loc_0040B379: C7853CFFFFFF08400000  mov var_C4, 00004008h
  loc_0040B383: 2B4814                sub ecx, [eax+00000014h]
  loc_0040B386: 8D953CFFFFFF          lea edx, var_C4
  loc_0040B38C: C1E104                shl ecx, 04h
  loc_0040B38F: 03480C                add ecx, [eax+0000000Ch]
  loc_0040B392: FF15AC104000          call [004010ACh] ; __vbaVarZero
  loc_0040B398: 8B45DC                mov eax, var_24
  loc_0040B39B: B90A000000            mov ecx, 0000000Ah
  loc_0040B3A0: C78534FFFFFF30474000  mov var_CC, 00404730h ; "AbreDialogoImpressao"
  loc_0040B3AA: C7852CFFFFFF08000000  mov var_D4, 00000008h
  loc_0040B3B4: 2B4814                sub ecx, [eax+00000014h]
  loc_0040B3B7: 8D952CFFFFFF          lea edx, var_D4
  loc_0040B3BD: C1E104                shl ecx, 04h
  loc_0040B3C0: 03480C                add ecx, [eax+0000000Ch]
  loc_0040B3C3: FFD7                  call edi
  loc_0040B3C5: 8B45DC                mov eax, var_24
  loc_0040B3C8: 8D5348                lea edx, [ebx+00000048h]
  loc_0040B3CB: B90B000000            mov ecx, 0000000Bh
  loc_0040B3D0: 899524FFFFFF          mov var_DC, edx
  loc_0040B3D6: C7851CFFFFFF08400000  mov var_E4, 00004008h
  loc_0040B3E0: 2B4814                sub ecx, [eax+00000014h]
  loc_0040B3E3: 8D951CFFFFFF          lea edx, var_E4
  loc_0040B3E9: C1E104                shl ecx, 04h
  loc_0040B3EC: 03480C                add ecx, [eax+0000000Ch]
  loc_0040B3EF: FF15AC104000          call [004010ACh] ; __vbaVarZero
  loc_0040B3F5: C78514FFFFFF60474000  mov var_EC, 00404760h ; "ImprimeNotaAbaixoColorida"
  loc_0040B3FF: C7850CFFFFFF08000000  mov var_F4, 00000008h
  loc_0040B409: 8D950CFFFFFF          lea edx, var_F4
  loc_0040B40F: B90C000000            mov ecx, 0000000Ch
  loc_0040B414: 8B45DC                mov eax, var_24
  loc_0040B417: 2B4814                sub ecx, [eax+00000014h]
  loc_0040B41A: C1E104                shl ecx, 04h
  loc_0040B41D: 03480C                add ecx, [eax+0000000Ch]
  loc_0040B420: FFD7                  call edi
  loc_0040B422: 8D434C                lea eax, [ebx+0000004Ch]
  loc_0040B425: B90D000000            mov ecx, 0000000Dh
  loc_0040B42A: 898504FFFFFF          mov var_FC, eax
  loc_0040B430: 8B45DC                mov eax, var_24
  loc_0040B433: C785FCFEFFFF08400000  mov var_104, 00004008h
  loc_0040B43D: 8D95FCFEFFFF          lea edx, var_104
  loc_0040B443: 2B4814                sub ecx, [eax+00000014h]
  loc_0040B446: C1E104                shl ecx, 04h
  loc_0040B449: 03480C                add ecx, [eax+0000000Ch]
  loc_0040B44C: FF15AC104000          call [004010ACh] ; __vbaVarZero
  loc_0040B452: 8B45DC                mov eax, var_24
  loc_0040B455: B90E000000            mov ecx, 0000000Eh
  loc_0040B45A: C785F4FEFFFF98474000  mov var_10C, 00404798h ; "PathFotos"
  loc_0040B464: C785ECFEFFFF08000000  mov var_114, 00000008h
  loc_0040B46E: 2B4814                sub ecx, [eax+00000014h]
  loc_0040B471: 8D95ECFEFFFF          lea edx, var_114
  loc_0040B477: C1E104                shl ecx, 04h
  loc_0040B47A: 03480C                add ecx, [eax+0000000Ch]
  loc_0040B47D: FFD7                  call edi
  loc_0040B47F: 8B45DC                mov eax, var_24
  loc_0040B482: 8D4B50                lea ecx, [ebx+00000050h]
  loc_0040B485: 898DE4FEFFFF          mov var_11C, ecx
  loc_0040B48B: B90F000000            mov ecx, 0000000Fh
  loc_0040B490: C785DCFEFFFF08400000  mov var_124, 00004008h
  loc_0040B49A: 2B4814                sub ecx, [eax+00000014h]
  loc_0040B49D: 8D95DCFEFFFF          lea edx, var_124
  loc_0040B4A3: C1E104                shl ecx, 04h
  loc_0040B4A6: 03480C                add ecx, [eax+0000000Ch]
  loc_0040B4A9: FF15AC104000          call [004010ACh] ; __vbaVarZero
  loc_0040B4AF: 8B45DC                mov eax, var_24
  loc_0040B4B2: B910000000            mov ecx, 00000010h
  loc_0040B4B7: C785D4FEFFFFB4474000  mov var_12C, 004047B4h ; "LayOutPlano"
  loc_0040B4C1: C785CCFEFFFF08000000  mov var_134, 00000008h
  loc_0040B4CB: 2B4814                sub ecx, [eax+00000014h]
  loc_0040B4CE: 8D95CCFEFFFF          lea edx, var_134
  loc_0040B4D4: C1E104                shl ecx, 04h
  loc_0040B4D7: 03480C                add ecx, [eax+0000000Ch]
  loc_0040B4DA: FFD7                  call edi
  loc_0040B4DC: 8B45DC                mov eax, var_24
  loc_0040B4DF: 8D5354                lea edx, [ebx+00000054h]
  loc_0040B4E2: B911000000            mov ecx, 00000011h
  loc_0040B4E7: 8995C4FEFFFF          mov var_13C, edx
  loc_0040B4ED: C785BCFEFFFF08400000  mov var_144, 00004008h
  loc_0040B4F7: 2B4814                sub ecx, [eax+00000014h]
  loc_0040B4FA: 8D95BCFEFFFF          lea edx, var_144
  loc_0040B500: C1E104                shl ecx, 04h
  loc_0040B503: 03480C                add ecx, [eax+0000000Ch]
  loc_0040B506: FF15AC104000          call [004010ACh] ; __vbaVarZero
  loc_0040B50C: 8B45DC                mov eax, var_24
  loc_0040B50F: B912000000            mov ecx, 00000012h
  loc_0040B514: C785B4FEFFFF94424000  mov var_14C, 00404294h ; "Cd_Cliente"
  loc_0040B51E: C785ACFEFFFF08000000  mov var_154, 00000008h
  loc_0040B528: 2B4814                sub ecx, [eax+00000014h]
  loc_0040B52B: 8D95ACFEFFFF          lea edx, var_154
  loc_0040B531: C1E104                shl ecx, 04h
  loc_0040B534: 03480C                add ecx, [eax+0000000Ch]
  loc_0040B537: FFD7                  call edi
  loc_0040B539: 8B45DC                mov eax, var_24
  loc_0040B53C: 83C358                add ebx, 00000058h
  loc_0040B53F: 899DA4FEFFFF          mov var_15C, ebx
  loc_0040B545: C7859CFEFFFF02400000  mov var_164, 00004002h
  loc_0040B54F: 8B7814                mov edi, [eax+00000014h]
  loc_0040B552: B913000000            mov ecx, 00000013h
  loc_0040B557: 2BCF                  sub ecx, edi
  loc_0040B559: 8B780C                mov edi, [eax+0000000Ch]
  loc_0040B55C: C1E104                shl ecx, 04h
  loc_0040B55F: 8D959CFEFFFF          lea edx, var_164
  loc_0040B565: 03CF                  add ecx, edi
  loc_0040B567: FF15AC104000          call [004010ACh] ; __vbaVarZero
  loc_0040B56D: 8D45DC                lea eax, var_24
  loc_0040B570: 8D4DE0                lea ecx, var_20
  loc_0040B573: 50                    push eax
  loc_0040B574: 51                    push ecx
  loc_0040B575: FF15F0104000          call [004010F0h] ; rtcArray
  loc_0040B57B: 8D55DC                lea edx, var_24
  loc_0040B57E: 52                    push edx
  loc_0040B57F: 56                    push esi
  loc_0040B580: FF15A4104000          call [004010A4h] ; __vbaErase
  loc_0040B586: 8D55E0                lea edx, var_20
  loc_0040B589: B938E04000            mov ecx, 0040E038h
  loc_0040B58E: FF1518104000          call [00401018h] ; __vbaVarMove
  loc_0040B594: 68B2B54000            push 0040B5B2h ; "䶋忰㍞擀ඉ"
  loc_0040B599: EB16                  jmp 0040B5B1h
  loc_0040B59B: 8D4DE0                lea ecx, var_20
  loc_0040B59E: FF1520104000          call [00401020h] ; __vbaFreeVar
  loc_0040B5A4: 8D45DC                lea eax, var_24
  loc_0040B5A7: 50                    push eax
  loc_0040B5A8: 6A00                  push 00000000h
  loc_0040B5AA: FF1568104000          call [00401068h] ; __vbaAryDestruct
  loc_0040B5B0: C3                    ret
  loc_0040B5B1: C3                    ret
  loc_0040B5B2: 8B4DF0                mov ecx, var_10
  loc_0040B5B5: 5F                    pop edi
  loc_0040B5B6: 5E                    pop esi
  loc_0040B5B7: 33C0                  xor eax, eax
  loc_0040B5B9: 64890D00000000        mov fs:[00000000h], ecx
  loc_0040B5C0: 5B                    pop ebx
  loc_0040B5C1: 8BE5                  mov esp, ebp
  loc_0040B5C3: 5D                    pop ebp
  loc_0040B5C4: C20400                retn 0004h
End Sub
