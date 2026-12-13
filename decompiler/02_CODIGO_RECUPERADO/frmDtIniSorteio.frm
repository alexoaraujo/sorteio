VERSION 5.00
Object = "{00000000-0000-0000-0000-000000000000}##0"; "ssa3d30.ocx"
Begin VB.Form frmDtIniSorteio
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
  Begin Threed.SSPanel pnlFundo
    Left = 0
    Top = 0
    Width = 3135
    Height = 1455
    Tag = "F=0"
    TabIndex = 0
    OleObjectBlob = "frmDtIniSorteio.frx":0000
    Begin TDBTime6Ctl.TDBTime txtHr_IniSorteio
      Left = 1800
      Top = 360
      Width = 1095
      Height = 285
      TabIndex = 1
      OleObjectBlob = "frmDtIniSorteio.frx":0066
    End
    Begin Threed.SSCommand cmdOk
      Left = 2160
      Top = 960
      Width = 855
      Height = 375
      TabIndex = 2
      OleObjectBlob = "frmDtIniSorteio.frx":023E
    End
    Begin TDBDate6Ctl.TDBDate txtDt_IniSorteio
      Left = 120
      Top = 360
      Width = 1620
      Height = 285
      TabIndex = 3
      OleObjectBlob = "frmDtIniSorteio.frx":02A0
    End
    Begin Threed.SSCommand cmdCancelar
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

'VA: 423088
Private Declare Function MAPIResolveName Lib "mapi32" Alias "BMAPIResolveName" (ByVal Session As Long, ByVal UIParam As Long, ByVal UserName$, ByVal Flags As Long, ByVal Reserved As Long, Recipient As MapiRecip) As Long
'VA: 42303C
Private Declare Function MAPIDetails Lib "mapi32" Alias "BMAPIDetails" (ByVal Session As Long, ByVal UIParam As Long, Recipient As MapiRecip, ByVal Flags As Long, ByVal Reserved As Long) As Long
'VA: 422FF4
Private Declare Function BMAPIGetAddress Lib "mapi32" (ByVal lInfo As Long, ByVal nRecipients As Long, Recipients() As MapiRecip) As Long
'VA: 422FAC
Private Declare Function BMAPIAddress Lib "mapi32" (lInfo As Long, ByVal Session As Long, ByVal UIParam As Long, Caption$, ByVal nEditFields As Long, Label$, nRecipients As Long, Recip() As MapiRecip, ByVal Flags As Long, ByVal Reserved As Long) As Long
'VA: 422F64
Private Declare Function MAPISaveMail Lib "mapi32" Alias "BMAPISaveMail" (ByVal Session As Long, ByVal UIParam As Long, Message As MAPIMessage, Recipient() As MapiRecip, File() As MapiFile, ByVal Flags As Long, ByVal Reserved As Long, MsgID$) As Long
'VA: 422F1C
Private Declare Function MAPISendMail Lib "mapi32" Alias "BMAPISendMail" (ByVal Session As Long, ByVal UIParam As Long, Message As MAPIMessage, Recipient() As MapiRecip, File() As MapiFile, ByVal Flags As Long, ByVal Reserved As Long) As Long
'VA: 422ED4
Private Declare Function MAPIDeleteMail Lib "mapi32" (ByVal Session As Long, ByVal UIParam As Long, ByVal MsgID$, ByVal Flags As Long, ByVal Reserved As Long) As Long
'VA: 422E8C
Private Declare Function MAPISendDocuments Lib "mapi32" (ByVal UIParam As Long, ByVal DelimStr$, ByVal FilePaths$, ByVal FileNames$, ByVal Reserved As Long) As Long
'VA: 422E40
Private Declare Function MAPIFindNext Lib "mapi32" Alias "BMAPIFindNext" (ByVal Session As Long, ByVal UIParam As Long, MsgType$, SeedMsgID$, ByVal Flag As Long, ByVal Reserved As Long, MsgID$) As Long
'VA: 422DF8
Private Declare Function BMAPIGetReadMail Lib "mapi32" (ByVal lMsg As Long, Message As MAPIMessage, Recip() As MapiRecip, File() As MapiFile, Originator As MapiRecip) As Long
'VA: 422D84
Private Declare Function BMAPIReadMail Lib "mapi32" (lMsg As Long, nRecipients As Long, nFiles As Long, ByVal Session As Long, ByVal UIParam As Long, MessageID$, ByVal Flag As Long, ByVal Reserved As Long) As Long
'VA: 422D3C
Private Declare Function MAPILogoff Lib "mapi32" (ByVal Session As Long, ByVal UIParam As Long, ByVal Flags As Long, ByVal Reserved As Long) As Long
'VA: 422CF8
Private Declare Function MAPILogon Lib "mapi32" (ByVal UIParam As Long, ByVal User$, ByVal Password$, ByVal Flags As Long, ByVal Reserved As Long, Session As Long) As Long
'VA: 422CA4
Private Declare Function GetPrivateProfileInt Lib "kernel32" Alias "GetPrivateProfileIntA" (ByVal lpApplicationName As String, ByVal lpKeyName As String, ByVal nDefault As Long, ByVal lpFileName As String) As Long
'VA: 4188A4
Private Declare Function GetComputerName Lib "kernel32" Alias "GetComputerNameA" (ByVal lpBuffer As String, nSize As Long) As Long

Public Fl_Cancelar As Boolean


Private Sub cmdOK_UnknownEvent_9 '47A420
  loc_0047A420: push ebp
  loc_0047A421: mov ebp, esp
  loc_0047A423: sub esp, 00000018h
  loc_0047A426: push 0040C696h ; __vbaExceptHandler
  loc_0047A42B: mov eax, fs:[00000000h]
  loc_0047A431: push eax
  loc_0047A432: mov fs:[00000000h], esp
  loc_0047A439: mov eax, 000000CCh
  loc_0047A43E: call 0040C690h ; __vbaChkstk
  loc_0047A443: push ebx
  loc_0047A444: push esi
  loc_0047A445: push edi
  loc_0047A446: mov var_18, esp
  loc_0047A449: mov var_14, 00401460h
  loc_0047A450: mov eax, arg_8
  loc_0047A453: and eax, 00000001h
  loc_0047A456: mov var_10, eax
  loc_0047A459: mov ecx, arg_8
  loc_0047A45C: and ecx, FFFFFFFEh
  loc_0047A45F: mov arg_8, ecx
  loc_0047A462: mov var_C, 00000000h
  loc_0047A469: mov edx, arg_8
  loc_0047A46C: mov eax, [edx]
  loc_0047A46E: mov ecx, arg_8
  loc_0047A471: push ecx
  loc_0047A472: call [eax+00000004h]
  loc_0047A475: mov var_4, 00000001h
  loc_0047A47C: mov var_4, 00000002h
  loc_0047A483: push 00000001h
  loc_0047A485: call [004010F8h] ; __vbaOnError
  loc_0047A48B: mov var_4, 00000004h
  loc_0047A492: mov edx, arg_8
  loc_0047A495: mov [edx+00000034h], 0000h
  loc_0047A49B: mov var_4, 00000006h
  loc_0047A4A2: mov eax, arg_8
  loc_0047A4A5: mov ecx, [eax]
  loc_0047A4A7: mov edx, arg_8
  loc_0047A4AA: push edx
  loc_0047A4AB: call [ecx+000002B4h]
  loc_0047A4B1: fnclex
  loc_0047A4B3: mov var_B8, eax
  loc_0047A4B9: cmp var_B8, 00000000h
  loc_0047A4C0: jge 0047A4E5h
  loc_0047A4C2: push 000002B4h
  loc_0047A4C7: push 004185ACh
  loc_0047A4CC: mov eax, arg_8
  loc_0047A4CF: push eax
  loc_0047A4D0: mov ecx, var_B8
  loc_0047A4D6: push ecx
  loc_0047A4D7: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047A4DD: mov var_E0, eax
  loc_0047A4E3: jmp 0047A4EFh
  loc_0047A4E5: mov var_E0, 00000000h
  loc_0047A4EF: jmp 0047A6F1h
  loc_0047A4F4: mov var_4, 00000009h
  loc_0047A4FB: mov edx, 004188E8h ; "cmdOK_Click"
  loc_0047A500: lea ecx, var_28
  loc_0047A503: call [004012B8h] ; __vbaStrCopy
  loc_0047A509: mov edx, 004183B4h ; "frmDtIniSorteio"
  loc_0047A50E: lea ecx, var_24
  loc_0047A511: call [004012B8h] ; __vbaStrCopy
  loc_0047A517: lea edx, var_28
  loc_0047A51A: push edx
  loc_0047A51B: lea eax, var_24
  loc_0047A51E: push eax
  loc_0047A51F: call 004D89D0h
  loc_0047A524: mov var_C8, eax
  loc_0047A52A: lea ecx, var_28
  loc_0047A52D: push ecx
  loc_0047A52E: lea edx, var_24
  loc_0047A531: push edx
  loc_0047A532: push 00000002h
  loc_0047A534: call [004012C8h] ; __vbaFreeStrList
  loc_0047A53A: add esp, 0000000Ch
  loc_0047A53D: mov eax, var_C8
  loc_0047A543: mov var_E4, eax
  loc_0047A549: cmp var_E4, 00000003h
  loc_0047A550: jz 0047A576h
  loc_0047A552: cmp var_E4, 00000004h
  loc_0047A559: jz 0047A6D1h
  loc_0047A55F: cmp var_E4, 00000005h
  loc_0047A566: jz 0047A6E2h
  loc_0047A56C: jmp 0047A6F1h
  loc_0047A571: jmp 0047A6F1h
  loc_0047A576: mov var_4, 0000000Bh
  loc_0047A57D: call [004012DCh] ; rtcErrObj
  loc_0047A583: push eax
  loc_0047A584: lea ecx, var_30
  loc_0047A587: push ecx
  loc_0047A588: call [004010FCh] ; __vbaObjSet
  loc_0047A58E: mov var_C0, eax
  loc_0047A594: mov var_68, 80020004h
  loc_0047A59B: mov var_70, 0000000Ah
  loc_0047A5A2: mov var_58, 80020004h
  loc_0047A5A9: mov var_60, 0000000Ah
  loc_0047A5B0: mov var_48, 80020004h
  loc_0047A5B7: mov var_50, 0000000Ah
  loc_0047A5BE: mov var_38, 80020004h
  loc_0047A5C5: mov var_40, 0000000Ah
  loc_0047A5CC: call [004012DCh] ; rtcErrObj
  loc_0047A5D2: push eax
  loc_0047A5D3: lea edx, var_2C
  loc_0047A5D6: push edx
  loc_0047A5D7: call [004010FCh] ; __vbaObjSet
  loc_0047A5DD: mov var_B8, eax
  loc_0047A5E3: lea eax, var_B4
  loc_0047A5E9: push eax
  loc_0047A5EA: mov ecx, var_B8
  loc_0047A5F0: mov edx, [ecx]
  loc_0047A5F2: mov eax, var_B8
  loc_0047A5F8: push eax
  loc_0047A5F9: call [edx+0000001Ch]
  loc_0047A5FC: fnclex
  loc_0047A5FE: mov var_BC, eax
  loc_0047A604: cmp var_BC, 00000000h
  loc_0047A60B: jge 0047A630h
  loc_0047A60D: push 0000001Ch
  loc_0047A60F: push 004188D4h
  loc_0047A614: mov ecx, var_B8
  loc_0047A61A: push ecx
  loc_0047A61B: mov edx, var_BC
  loc_0047A621: push edx
  loc_0047A622: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047A628: mov var_E8, eax
  loc_0047A62E: jmp 0047A63Ah
  loc_0047A630: mov var_E8, 00000000h
  loc_0047A63A: lea eax, var_70
  loc_0047A63D: push eax
  loc_0047A63E: lea ecx, var_60
  loc_0047A641: push ecx
  loc_0047A642: lea edx, var_50
  loc_0047A645: push edx
  loc_0047A646: lea eax, var_40
  loc_0047A649: push eax
  loc_0047A64A: mov ecx, var_B4
  loc_0047A650: push ecx
  loc_0047A651: mov edx, var_C0
  loc_0047A657: mov eax, [edx]
  loc_0047A659: mov ecx, var_C0
  loc_0047A65F: push ecx
  loc_0047A660: call [eax+00000044h]
  loc_0047A663: fnclex
  loc_0047A665: mov var_C4, eax
  loc_0047A66B: cmp var_C4, 00000000h
  loc_0047A672: jge 0047A697h
  loc_0047A674: push 00000044h
  loc_0047A676: push 004188D4h
  loc_0047A67B: mov edx, var_C0
  loc_0047A681: push edx
  loc_0047A682: mov eax, var_C4
  loc_0047A688: push eax
  loc_0047A689: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047A68F: mov var_EC, eax
  loc_0047A695: jmp 0047A6A1h
  loc_0047A697: mov var_EC, 00000000h
  loc_0047A6A1: lea ecx, var_30
  loc_0047A6A4: push ecx
  loc_0047A6A5: lea edx, var_2C
  loc_0047A6A8: push edx
  loc_0047A6A9: push 00000002h
  loc_0047A6AB: call [00401058h] ; __vbaFreeObjList
  loc_0047A6B1: add esp, 0000000Ch
  loc_0047A6B4: lea eax, var_70
  loc_0047A6B7: push eax
  loc_0047A6B8: lea ecx, var_60
  loc_0047A6BB: push ecx
  loc_0047A6BC: lea edx, var_50
  loc_0047A6BF: push edx
  loc_0047A6C0: lea eax, var_40
  loc_0047A6C3: push eax
  loc_0047A6C4: push 00000004h
  loc_0047A6C6: call [0040104Ch] ; __vbaFreeVarList
  loc_0047A6CC: add esp, 00000014h
  loc_0047A6CF: jmp 0047A6F1h
  loc_0047A6D1: mov var_4, 0000000Dh
  loc_0047A6D8: push FFFFFFFEh
  loc_0047A6DA: call [0040107Ch] ; __vbaResume
  loc_0047A6E0: jmp 0047A6F1h
  loc_0047A6E2: mov var_4, 0000000Fh
  loc_0047A6E9: push FFFFFFFFh
  loc_0047A6EB: call [0040107Ch] ; __vbaResume
  loc_0047A6F1: call [004010E0h] ; __vbaExitProc
  loc_0047A6F7: push 0047A741h
  loc_0047A6FC: jmp 0047A740h
  loc_0047A6FE: lea ecx, var_28
  loc_0047A701: push ecx
  loc_0047A702: lea edx, var_24
  loc_0047A705: push edx
  loc_0047A706: push 00000002h
  loc_0047A708: call [004012C8h] ; __vbaFreeStrList
  loc_0047A70E: add esp, 0000000Ch
  loc_0047A711: lea eax, var_30
  loc_0047A714: push eax
  loc_0047A715: lea ecx, var_2C
  loc_0047A718: push ecx
  loc_0047A719: push 00000002h
  loc_0047A71B: call [00401058h] ; __vbaFreeObjList
  loc_0047A721: add esp, 0000000Ch
  loc_0047A724: lea edx, var_70
  loc_0047A727: push edx
  loc_0047A728: lea eax, var_60
  loc_0047A72B: push eax
  loc_0047A72C: lea ecx, var_50
  loc_0047A72F: push ecx
  loc_0047A730: lea edx, var_40
  loc_0047A733: push edx
  loc_0047A734: push 00000004h
  loc_0047A736: call [0040104Ch] ; __vbaFreeVarList
  loc_0047A73C: add esp, 00000014h
  loc_0047A73F: ret
  loc_0047A740: ret
  loc_0047A741: mov eax, arg_8
  loc_0047A744: mov ecx, [eax]
  loc_0047A746: mov edx, arg_8
  loc_0047A749: push edx
  loc_0047A74A: call [ecx+00000008h]
  loc_0047A74D: mov eax, var_10
  loc_0047A750: mov ecx, var_20
  loc_0047A753: mov fs:[00000000h], ecx
  loc_0047A75A: pop edi
  loc_0047A75B: pop esi
  loc_0047A75C: pop ebx
  loc_0047A75D: mov esp, ebp
  loc_0047A75F: pop ebp
  loc_0047A760: retn 0004h
End Sub

Private Sub cmdCancelar_UnknownEvent_9 '47A0D0
  loc_0047A0D0: push ebp
  loc_0047A0D1: mov ebp, esp
  loc_0047A0D3: sub esp, 00000018h
  loc_0047A0D6: push 0040C696h ; __vbaExceptHandler
  loc_0047A0DB: mov eax, fs:[00000000h]
  loc_0047A0E1: push eax
  loc_0047A0E2: mov fs:[00000000h], esp
  loc_0047A0E9: mov eax, 000000CCh
  loc_0047A0EE: call 0040C690h ; __vbaChkstk
  loc_0047A0F3: push ebx
  loc_0047A0F4: push esi
  loc_0047A0F5: push edi
  loc_0047A0F6: mov var_18, esp
  loc_0047A0F9: mov var_14, 004013B8h
  loc_0047A100: mov eax, arg_8
  loc_0047A103: and eax, 00000001h
  loc_0047A106: mov var_10, eax
  loc_0047A109: mov ecx, arg_8
  loc_0047A10C: and ecx, FFFFFFFEh
  loc_0047A10F: mov arg_8, ecx
  loc_0047A112: mov var_C, 00000000h
  loc_0047A119: mov edx, arg_8
  loc_0047A11C: mov eax, [edx]
  loc_0047A11E: mov ecx, arg_8
  loc_0047A121: push ecx
  loc_0047A122: call [eax+00000004h]
  loc_0047A125: mov var_4, 00000001h
  loc_0047A12C: mov var_4, 00000002h
  loc_0047A133: push 00000001h
  loc_0047A135: call [004010F8h] ; __vbaOnError
  loc_0047A13B: mov var_4, 00000004h
  loc_0047A142: mov edx, arg_8
  loc_0047A145: mov [edx+00000034h], FFFFFFh
  loc_0047A14B: mov var_4, 00000006h
  loc_0047A152: mov eax, arg_8
  loc_0047A155: mov ecx, [eax]
  loc_0047A157: mov edx, arg_8
  loc_0047A15A: push edx
  loc_0047A15B: call [ecx+000002B4h]
  loc_0047A161: fnclex
  loc_0047A163: mov var_B8, eax
  loc_0047A169: cmp var_B8, 00000000h
  loc_0047A170: jge 0047A195h
  loc_0047A172: push 000002B4h
  loc_0047A177: push 004185ACh
  loc_0047A17C: mov eax, arg_8
  loc_0047A17F: push eax
  loc_0047A180: mov ecx, var_B8
  loc_0047A186: push ecx
  loc_0047A187: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047A18D: mov var_E0, eax
  loc_0047A193: jmp 0047A19Fh
  loc_0047A195: mov var_E0, 00000000h
  loc_0047A19F: jmp 0047A3A1h
  loc_0047A1A4: mov var_4, 00000009h
  loc_0047A1AB: mov edx, 00418840h ; "cmdCancelar_Click"
  loc_0047A1B0: lea ecx, var_28
  loc_0047A1B3: call [004012B8h] ; __vbaStrCopy
  loc_0047A1B9: mov edx, 004183B4h ; "frmDtIniSorteio"
  loc_0047A1BE: lea ecx, var_24
  loc_0047A1C1: call [004012B8h] ; __vbaStrCopy
  loc_0047A1C7: lea edx, var_28
  loc_0047A1CA: push edx
  loc_0047A1CB: lea eax, var_24
  loc_0047A1CE: push eax
  loc_0047A1CF: call 004D89D0h
  loc_0047A1D4: mov var_C8, eax
  loc_0047A1DA: lea ecx, var_28
  loc_0047A1DD: push ecx
  loc_0047A1DE: lea edx, var_24
  loc_0047A1E1: push edx
  loc_0047A1E2: push 00000002h
  loc_0047A1E4: call [004012C8h] ; __vbaFreeStrList
  loc_0047A1EA: add esp, 0000000Ch
  loc_0047A1ED: mov eax, var_C8
  loc_0047A1F3: mov var_E4, eax
  loc_0047A1F9: cmp var_E4, 00000003h
  loc_0047A200: jz 0047A226h
  loc_0047A202: cmp var_E4, 00000004h
  loc_0047A209: jz 0047A381h
  loc_0047A20F: cmp var_E4, 00000005h
  loc_0047A216: jz 0047A392h
  loc_0047A21C: jmp 0047A3A1h
  loc_0047A221: jmp 0047A3A1h
  loc_0047A226: mov var_4, 0000000Bh
  loc_0047A22D: call [004012DCh] ; rtcErrObj
  loc_0047A233: push eax
  loc_0047A234: lea ecx, var_30
  loc_0047A237: push ecx
  loc_0047A238: call [004010FCh] ; __vbaObjSet
  loc_0047A23E: mov var_C0, eax
  loc_0047A244: mov var_68, 80020004h
  loc_0047A24B: mov var_70, 0000000Ah
  loc_0047A252: mov var_58, 80020004h
  loc_0047A259: mov var_60, 0000000Ah
  loc_0047A260: mov var_48, 80020004h
  loc_0047A267: mov var_50, 0000000Ah
  loc_0047A26E: mov var_38, 80020004h
  loc_0047A275: mov var_40, 0000000Ah
  loc_0047A27C: call [004012DCh] ; rtcErrObj
  loc_0047A282: push eax
  loc_0047A283: lea edx, var_2C
  loc_0047A286: push edx
  loc_0047A287: call [004010FCh] ; __vbaObjSet
  loc_0047A28D: mov var_B8, eax
  loc_0047A293: lea eax, var_B4
  loc_0047A299: push eax
  loc_0047A29A: mov ecx, var_B8
  loc_0047A2A0: mov edx, [ecx]
  loc_0047A2A2: mov eax, var_B8
  loc_0047A2A8: push eax
  loc_0047A2A9: call [edx+0000001Ch]
  loc_0047A2AC: fnclex
  loc_0047A2AE: mov var_BC, eax
  loc_0047A2B4: cmp var_BC, 00000000h
  loc_0047A2BB: jge 0047A2E0h
  loc_0047A2BD: push 0000001Ch
  loc_0047A2BF: push 004188D4h
  loc_0047A2C4: mov ecx, var_B8
  loc_0047A2CA: push ecx
  loc_0047A2CB: mov edx, var_BC
  loc_0047A2D1: push edx
  loc_0047A2D2: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047A2D8: mov var_E8, eax
  loc_0047A2DE: jmp 0047A2EAh
  loc_0047A2E0: mov var_E8, 00000000h
  loc_0047A2EA: lea eax, var_70
  loc_0047A2ED: push eax
  loc_0047A2EE: lea ecx, var_60
  loc_0047A2F1: push ecx
  loc_0047A2F2: lea edx, var_50
  loc_0047A2F5: push edx
  loc_0047A2F6: lea eax, var_40
  loc_0047A2F9: push eax
  loc_0047A2FA: mov ecx, var_B4
  loc_0047A300: push ecx
  loc_0047A301: mov edx, var_C0
  loc_0047A307: mov eax, [edx]
  loc_0047A309: mov ecx, var_C0
  loc_0047A30F: push ecx
  loc_0047A310: call [eax+00000044h]
  loc_0047A313: fnclex
  loc_0047A315: mov var_C4, eax
  loc_0047A31B: cmp var_C4, 00000000h
  loc_0047A322: jge 0047A347h
  loc_0047A324: push 00000044h
  loc_0047A326: push 004188D4h
  loc_0047A32B: mov edx, var_C0
  loc_0047A331: push edx
  loc_0047A332: mov eax, var_C4
  loc_0047A338: push eax
  loc_0047A339: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047A33F: mov var_EC, eax
  loc_0047A345: jmp 0047A351h
  loc_0047A347: mov var_EC, 00000000h
  loc_0047A351: lea ecx, var_30
  loc_0047A354: push ecx
  loc_0047A355: lea edx, var_2C
  loc_0047A358: push edx
  loc_0047A359: push 00000002h
  loc_0047A35B: call [00401058h] ; __vbaFreeObjList
  loc_0047A361: add esp, 0000000Ch
  loc_0047A364: lea eax, var_70
  loc_0047A367: push eax
  loc_0047A368: lea ecx, var_60
  loc_0047A36B: push ecx
  loc_0047A36C: lea edx, var_50
  loc_0047A36F: push edx
  loc_0047A370: lea eax, var_40
  loc_0047A373: push eax
  loc_0047A374: push 00000004h
  loc_0047A376: call [0040104Ch] ; __vbaFreeVarList
  loc_0047A37C: add esp, 00000014h
  loc_0047A37F: jmp 0047A3A1h
  loc_0047A381: mov var_4, 0000000Dh
  loc_0047A388: push FFFFFFFEh
  loc_0047A38A: call [0040107Ch] ; __vbaResume
  loc_0047A390: jmp 0047A3A1h
  loc_0047A392: mov var_4, 0000000Fh
  loc_0047A399: push FFFFFFFFh
  loc_0047A39B: call [0040107Ch] ; __vbaResume
  loc_0047A3A1: call [004010E0h] ; __vbaExitProc
  loc_0047A3A7: push 0047A3F1h
  loc_0047A3AC: jmp 0047A3F0h
  loc_0047A3AE: lea ecx, var_28
  loc_0047A3B1: push ecx
  loc_0047A3B2: lea edx, var_24
  loc_0047A3B5: push edx
  loc_0047A3B6: push 00000002h
  loc_0047A3B8: call [004012C8h] ; __vbaFreeStrList
  loc_0047A3BE: add esp, 0000000Ch
  loc_0047A3C1: lea eax, var_30
  loc_0047A3C4: push eax
  loc_0047A3C5: lea ecx, var_2C
  loc_0047A3C8: push ecx
  loc_0047A3C9: push 00000002h
  loc_0047A3CB: call [00401058h] ; __vbaFreeObjList
  loc_0047A3D1: add esp, 0000000Ch
  loc_0047A3D4: lea edx, var_70
  loc_0047A3D7: push edx
  loc_0047A3D8: lea eax, var_60
  loc_0047A3DB: push eax
  loc_0047A3DC: lea ecx, var_50
  loc_0047A3DF: push ecx
  loc_0047A3E0: lea edx, var_40
  loc_0047A3E3: push edx
  loc_0047A3E4: push 00000004h
  loc_0047A3E6: call [0040104Ch] ; __vbaFreeVarList
  loc_0047A3EC: add esp, 00000014h
  loc_0047A3EF: ret
  loc_0047A3F0: ret
  loc_0047A3F1: mov eax, arg_8
  loc_0047A3F4: mov ecx, [eax]
  loc_0047A3F6: mov edx, arg_8
  loc_0047A3F9: push edx
  loc_0047A3FA: call [ecx+00000008h]
  loc_0047A3FD: mov eax, var_10
  loc_0047A400: mov ecx, var_20
  loc_0047A403: mov fs:[00000000h], ecx
  loc_0047A40A: pop edi
  loc_0047A40B: pop esi
  loc_0047A40C: pop ebx
  loc_0047A40D: mov esp, ebp
  loc_0047A40F: pop ebp
  loc_0047A410: retn 0004h
End Sub

Private Sub Form_Load() '47A770
  loc_0047A770: push ebp
  loc_0047A771: mov ebp, esp
  loc_0047A773: sub esp, 00000018h
  loc_0047A776: push 0040C696h ; __vbaExceptHandler
  loc_0047A77B: mov eax, fs:[00000000h]
  loc_0047A781: push eax
  loc_0047A782: mov fs:[00000000h], esp
  loc_0047A789: mov eax, 000000D0h
  loc_0047A78E: call 0040C690h ; __vbaChkstk
  loc_0047A793: push ebx
  loc_0047A794: push esi
  loc_0047A795: push edi
  loc_0047A796: mov var_18, esp
  loc_0047A799: mov var_14, 00401508h
  loc_0047A7A0: mov eax, arg_8
  loc_0047A7A3: and eax, 00000001h
  loc_0047A7A6: mov var_10, eax
  loc_0047A7A9: mov ecx, arg_8
  loc_0047A7AC: and ecx, FFFFFFFEh
  loc_0047A7AF: mov arg_8, ecx
  loc_0047A7B2: mov var_C, 00000000h
  loc_0047A7B9: mov edx, arg_8
  loc_0047A7BC: mov eax, [edx]
  loc_0047A7BE: mov ecx, arg_8
  loc_0047A7C1: push ecx
  loc_0047A7C2: call [eax+00000004h]
  loc_0047A7C5: mov var_4, 00000001h
  loc_0047A7CC: mov var_4, 00000002h
  loc_0047A7D3: push 00000001h
  loc_0047A7D5: call [004010F8h] ; __vbaOnError
  loc_0047A7DB: mov var_4, 00000004h
  loc_0047A7E2: push 00418928h
  loc_0047A7E7: mov edx, arg_8
  loc_0047A7EA: push edx
  loc_0047A7EB: call [0040135Ch] ; __vbaCastObj
  loc_0047A7F1: push eax
  loc_0047A7F2: lea eax, var_34
  loc_0047A7F5: push eax
  loc_0047A7F6: call [004010FCh] ; __vbaObjSet
  loc_0047A7FC: lea ecx, var_34
  loc_0047A7FF: push ecx
  loc_0047A800: call 00481A90h
  loc_0047A805: lea ecx, var_34
  loc_0047A808: call [004013ACh] ; __vbaFreeObj
  loc_0047A80E: mov var_4, 00000007h
  loc_0047A815: lea edx, var_48
  loc_0047A818: push edx
  loc_0047A819: call [0040138Ch] ; rtcGetPresentDate
  loc_0047A81F: lea eax, var_48
  loc_0047A822: push eax
  loc_0047A823: push 405E0000h
  loc_0047A828: push 00000000h
  loc_0047A82A: push 0041893Ch ; "s"
  loc_0047A82F: lea ecx, var_58
  loc_0047A832: push ecx
  loc_0047A833: call [004010A0h] ; rtcDateAdd
  loc_0047A839: lea edx, var_58
  loc_0047A83C: push edx
  loc_0047A83D: call [00401278h] ; __vbaDateVar
  loc_0047A843: fstp real8 ptr var_28
  loc_0047A846: lea eax, var_58
  loc_0047A849: push eax
  loc_0047A84A: lea ecx, var_48
  loc_0047A84D: push ecx
  loc_0047A84E: push 00000002h
  loc_0047A850: call [0040104Ch] ; __vbaFreeVarList
  loc_0047A856: add esp, 0000000Ch
  loc_0047A859: mov var_4, 00000009h
  loc_0047A860: mov edx, var_28
  loc_0047A863: mov var_80, edx
  loc_0047A866: mov eax, var_24
  loc_0047A869: mov var_7C, eax
  loc_0047A86C: mov var_88, 00000007h
  loc_0047A876: mov eax, 00000010h
  loc_0047A87B: call 0040C690h ; __vbaChkstk
  loc_0047A880: mov ecx, esp
  loc_0047A882: mov edx, var_88
  loc_0047A888: mov [ecx], edx
  loc_0047A88A: mov eax, var_84
  loc_0047A890: mov [ecx+00000004h], eax
  loc_0047A893: mov edx, var_80
  loc_0047A896: mov [ecx+00000008h], edx
  loc_0047A899: mov eax, var_7C
  loc_0047A89C: mov [ecx+0000000Ch], eax
  loc_0047A89F: push 00000000h
  loc_0047A8A1: mov ecx, arg_8
  loc_0047A8A4: mov edx, [ecx]
  loc_0047A8A6: mov eax, arg_8
  loc_0047A8A9: push eax
  loc_0047A8AA: call [edx+00000308h]
  loc_0047A8B0: push eax
  loc_0047A8B1: lea ecx, var_34
  loc_0047A8B4: push ecx
  loc_0047A8B5: call [004010FCh] ; __vbaObjSet
  loc_0047A8BB: push eax
  loc_0047A8BC: call [0040137Ch] ; __vbaLateIdSt
  loc_0047A8C2: lea ecx, var_34
  loc_0047A8C5: call [004013ACh] ; __vbaFreeObj
  loc_0047A8CB: mov var_4, 0000000Bh
  loc_0047A8D2: mov edx, var_28
  loc_0047A8D5: mov var_80, edx
  loc_0047A8D8: mov eax, var_24
  loc_0047A8DB: mov var_7C, eax
  loc_0047A8DE: mov var_88, 00000007h
  loc_0047A8E8: mov eax, 00000010h
  loc_0047A8ED: call 0040C690h ; __vbaChkstk
  loc_0047A8F2: mov ecx, esp
  loc_0047A8F4: mov edx, var_88
  loc_0047A8FA: mov [ecx], edx
  loc_0047A8FC: mov eax, var_84
  loc_0047A902: mov [ecx+00000004h], eax
  loc_0047A905: mov edx, var_80
  loc_0047A908: mov [ecx+00000008h], edx
  loc_0047A90B: mov eax, var_7C
  loc_0047A90E: mov [ecx+0000000Ch], eax
  loc_0047A911: push 00000000h
  loc_0047A913: mov ecx, arg_8
  loc_0047A916: mov edx, [ecx]
  loc_0047A918: mov eax, arg_8
  loc_0047A91B: push eax
  loc_0047A91C: call [edx+00000300h]
  loc_0047A922: push eax
  loc_0047A923: lea ecx, var_34
  loc_0047A926: push ecx
  loc_0047A927: call [004010FCh] ; __vbaObjSet
  loc_0047A92D: push eax
  loc_0047A92E: call [0040137Ch] ; __vbaLateIdSt
  loc_0047A934: lea ecx, var_34
  loc_0047A937: call [004013ACh] ; __vbaFreeObj
  loc_0047A93D: mov var_4, 0000000Dh
  loc_0047A944: mov edx, arg_8
  loc_0047A947: mov [edx+00000034h], 0000h
  loc_0047A94D: jmp 0047AB4Fh
  loc_0047A952: mov var_4, 00000010h
  loc_0047A959: mov edx, 00418908h ; "Form_Load"
  loc_0047A95E: lea ecx, var_30
  loc_0047A961: call [004012B8h] ; __vbaStrCopy
  loc_0047A967: mov edx, 004183B4h ; "frmDtIniSorteio"
  loc_0047A96C: lea ecx, var_2C
  loc_0047A96F: call [004012B8h] ; __vbaStrCopy
  loc_0047A975: lea eax, var_30
  loc_0047A978: push eax
  loc_0047A979: lea ecx, var_2C
  loc_0047A97C: push ecx
  loc_0047A97D: call 004D89D0h
  loc_0047A982: mov var_D0, eax
  loc_0047A988: lea edx, var_30
  loc_0047A98B: push edx
  loc_0047A98C: lea eax, var_2C
  loc_0047A98F: push eax
  loc_0047A990: push 00000002h
  loc_0047A992: call [004012C8h] ; __vbaFreeStrList
  loc_0047A998: add esp, 0000000Ch
  loc_0047A99B: mov ecx, var_D0
  loc_0047A9A1: mov var_E8, ecx
  loc_0047A9A7: cmp var_E8, 00000003h
  loc_0047A9AE: jz 0047A9D4h
  loc_0047A9B0: cmp var_E8, 00000004h
  loc_0047A9B7: jz 0047AB2Fh
  loc_0047A9BD: cmp var_E8, 00000005h
  loc_0047A9C4: jz 0047AB40h
  loc_0047A9CA: jmp 0047AB4Fh
  loc_0047A9CF: jmp 0047AB4Fh
  loc_0047A9D4: mov var_4, 00000012h
  loc_0047A9DB: call [004012DCh] ; rtcErrObj
  loc_0047A9E1: push eax
  loc_0047A9E2: lea edx, var_38
  loc_0047A9E5: push edx
  loc_0047A9E6: call [004010FCh] ; __vbaObjSet
  loc_0047A9EC: mov var_C8, eax
  loc_0047A9F2: mov var_70, 80020004h
  loc_0047A9F9: mov var_78, 0000000Ah
  loc_0047AA00: mov var_60, 80020004h
  loc_0047AA07: mov var_68, 0000000Ah
  loc_0047AA0E: mov var_50, 80020004h
  loc_0047AA15: mov var_58, 0000000Ah
  loc_0047AA1C: mov var_40, 80020004h
  loc_0047AA23: mov var_48, 0000000Ah
  loc_0047AA2A: call [004012DCh] ; rtcErrObj
  loc_0047AA30: push eax
  loc_0047AA31: lea eax, var_34
  loc_0047AA34: push eax
  loc_0047AA35: call [004010FCh] ; __vbaObjSet
  loc_0047AA3B: mov var_C0, eax
  loc_0047AA41: lea ecx, var_BC
  loc_0047AA47: push ecx
  loc_0047AA48: mov edx, var_C0
  loc_0047AA4E: mov eax, [edx]
  loc_0047AA50: mov ecx, var_C0
  loc_0047AA56: push ecx
  loc_0047AA57: call [eax+0000001Ch]
  loc_0047AA5A: fnclex
  loc_0047AA5C: mov var_C4, eax
  loc_0047AA62: cmp var_C4, 00000000h
  loc_0047AA69: jge 0047AA8Eh
  loc_0047AA6B: push 0000001Ch
  loc_0047AA6D: push 004188D4h
  loc_0047AA72: mov edx, var_C0
  loc_0047AA78: push edx
  loc_0047AA79: mov eax, var_C4
  loc_0047AA7F: push eax
  loc_0047AA80: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047AA86: mov var_EC, eax
  loc_0047AA8C: jmp 0047AA98h
  loc_0047AA8E: mov var_EC, 00000000h
  loc_0047AA98: lea ecx, var_78
  loc_0047AA9B: push ecx
  loc_0047AA9C: lea edx, var_68
  loc_0047AA9F: push edx
  loc_0047AAA0: lea eax, var_58
  loc_0047AAA3: push eax
  loc_0047AAA4: lea ecx, var_48
  loc_0047AAA7: push ecx
  loc_0047AAA8: mov edx, var_BC
  loc_0047AAAE: push edx
  loc_0047AAAF: mov eax, var_C8
  loc_0047AAB5: mov ecx, [eax]
  loc_0047AAB7: mov edx, var_C8
  loc_0047AABD: push edx
  loc_0047AABE: call [ecx+00000044h]
  loc_0047AAC1: fnclex
  loc_0047AAC3: mov var_CC, eax
  loc_0047AAC9: cmp var_CC, 00000000h
  loc_0047AAD0: jge 0047AAF5h
  loc_0047AAD2: push 00000044h
  loc_0047AAD4: push 004188D4h
  loc_0047AAD9: mov eax, var_C8
  loc_0047AADF: push eax
  loc_0047AAE0: mov ecx, var_CC
  loc_0047AAE6: push ecx
  loc_0047AAE7: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047AAED: mov var_F0, eax
  loc_0047AAF3: jmp 0047AAFFh
  loc_0047AAF5: mov var_F0, 00000000h
  loc_0047AAFF: lea edx, var_38
  loc_0047AB02: push edx
  loc_0047AB03: lea eax, var_34
  loc_0047AB06: push eax
  loc_0047AB07: push 00000002h
  loc_0047AB09: call [00401058h] ; __vbaFreeObjList
  loc_0047AB0F: add esp, 0000000Ch
  loc_0047AB12: lea ecx, var_78
  loc_0047AB15: push ecx
  loc_0047AB16: lea edx, var_68
  loc_0047AB19: push edx
  loc_0047AB1A: lea eax, var_58
  loc_0047AB1D: push eax
  loc_0047AB1E: lea ecx, var_48
  loc_0047AB21: push ecx
  loc_0047AB22: push 00000004h
  loc_0047AB24: call [0040104Ch] ; __vbaFreeVarList
  loc_0047AB2A: add esp, 00000014h
  loc_0047AB2D: jmp 0047AB4Fh
  loc_0047AB2F: mov var_4, 00000014h
  loc_0047AB36: push FFFFFFFEh
  loc_0047AB38: call [0040107Ch] ; __vbaResume
  loc_0047AB3E: jmp 0047AB4Fh
  loc_0047AB40: mov var_4, 00000016h
  loc_0047AB47: push FFFFFFFFh
  loc_0047AB49: call [0040107Ch] ; __vbaResume
  loc_0047AB4F: call [004010E0h] ; __vbaExitProc
  loc_0047AB55: fwait
  loc_0047AB56: push 0047ABA0h
  loc_0047AB5B: jmp 0047AB9Fh
  loc_0047AB5D: lea edx, var_30
  loc_0047AB60: push edx
  loc_0047AB61: lea eax, var_2C
  loc_0047AB64: push eax
  loc_0047AB65: push 00000002h
  loc_0047AB67: call [004012C8h] ; __vbaFreeStrList
  loc_0047AB6D: add esp, 0000000Ch
  loc_0047AB70: lea ecx, var_38
  loc_0047AB73: push ecx
  loc_0047AB74: lea edx, var_34
  loc_0047AB77: push edx
  loc_0047AB78: push 00000002h
  loc_0047AB7A: call [00401058h] ; __vbaFreeObjList
  loc_0047AB80: add esp, 0000000Ch
  loc_0047AB83: lea eax, var_78
  loc_0047AB86: push eax
  loc_0047AB87: lea ecx, var_68
  loc_0047AB8A: push ecx
  loc_0047AB8B: lea edx, var_58
  loc_0047AB8E: push edx
  loc_0047AB8F: lea eax, var_48
  loc_0047AB92: push eax
  loc_0047AB93: push 00000004h
  loc_0047AB95: call [0040104Ch] ; __vbaFreeVarList
  loc_0047AB9B: add esp, 00000014h
  loc_0047AB9E: ret
  loc_0047AB9F: ret
  loc_0047ABA0: mov ecx, arg_8
  loc_0047ABA3: mov edx, [ecx]
  loc_0047ABA5: mov eax, arg_8
  loc_0047ABA8: push eax
  loc_0047ABA9: call [edx+00000008h]
  loc_0047ABAC: mov eax, var_10
  loc_0047ABAF: mov ecx, var_20
  loc_0047ABB2: mov fs:[00000000h], ecx
  loc_0047ABB9: pop edi
  loc_0047ABBA: pop esi
  loc_0047ABBB: pop ebx
  loc_0047ABBC: mov esp, ebp
  loc_0047ABBE: pop ebp
  loc_0047ABBF: retn 0004h
End Sub

Private Sub Proc_0_3_47ABD0() '47ABD0
  loc_0047ABD0: push ebp
  loc_0047ABD1: mov ebp, esp
  loc_0047ABD3: sub esp, 00000008h
  loc_0047ABD6: push 0040C696h ; __vbaExceptHandler
  loc_0047ABDB: mov eax, fs:[00000000h]
  loc_0047ABE1: push eax
  loc_0047ABE2: mov fs:[00000000h], esp
  loc_0047ABE9: sub esp, 00000038h
  loc_0047ABEC: push ebx
  loc_0047ABED: push esi
  loc_0047ABEE: push edi
  loc_0047ABEF: mov var_8, esp
  loc_0047ABF2: mov var_4, 004015D8h
  loc_0047ABF9: xor esi, esi
  loc_0047ABFB: lea eax, var_24
  loc_0047ABFE: push esi
  loc_0047ABFF: push 00000001h
  loc_0047AC01: push 00000001h
  loc_0047AC03: push esi
  loc_0047AC04: push eax
  loc_0047AC05: push 00000010h
  loc_0047AC07: push 00000880h
  loc_0047AC0C: mov var_20, esi
  loc_0047AC0F: mov var_24, esi
  loc_0047AC12: mov var_34, esi
  loc_0047AC15: mov var_44, esi
  loc_0047AC18: call [004011E0h] ; __vbaRedim
  loc_0047AC1E: mov eax, var_24
  loc_0047AC21: mov var_2C, 00418944h ; "Fl_Cancelar"
  loc_0047AC28: mov var_34, 00000008h
  loc_0047AC2F: add esp, 0000001Ch
  loc_0047AC32: mov ecx, [eax+00000014h]
  loc_0047AC35: lea edx, var_34
  loc_0047AC38: shl ecx, 04h
  loc_0047AC3B: mov edi, ecx
  loc_0047AC3D: mov ecx, [eax+0000000Ch]
  loc_0047AC40: sub ecx, edi
  loc_0047AC42: call [00401330h] ; __vbaVarCopy
  loc_0047AC48: mov edx, arg_8
  loc_0047AC4B: mov eax, var_24
  loc_0047AC4E: add edx, 00000034h
  loc_0047AC51: mov var_44, 0000400Bh
  loc_0047AC58: mov var_3C, edx
  loc_0047AC5B: mov ecx, [eax+00000014h]
  loc_0047AC5E: shl ecx, 04h
  loc_0047AC61: mov edi, ecx
  loc_0047AC63: mov ecx, [eax+0000000Ch]
  loc_0047AC66: sub ecx, edi
  loc_0047AC68: lea edx, var_44
  loc_0047AC6B: add ecx, 00000010h
  loc_0047AC6E: call [00401168h] ; __vbaVarZero
  loc_0047AC74: lea edx, var_24
  loc_0047AC77: lea eax, var_20
  loc_0047AC7A: push edx
  loc_0047AC7B: push eax
  loc_0047AC7C: call [004011F8h] ; rtcArray
  loc_0047AC82: lea ecx, var_24
  loc_0047AC85: push ecx
  loc_0047AC86: push esi
  loc_0047AC87: call [00401154h] ; __vbaErase
  loc_0047AC8D: lea edx, var_20
  loc_0047AC90: mov ecx, 004DC038h
  loc_0047AC95: call [00401028h] ; __vbaVarMove
  loc_0047AC9B: push 0047ACB9h
  loc_0047ACA0: jmp 0047ACB8h
  loc_0047ACA2: lea ecx, var_20
  loc_0047ACA5: call [00401034h] ; __vbaFreeVar
  loc_0047ACAB: lea edx, var_24
  loc_0047ACAE: push edx
  loc_0047ACAF: push 00000000h
  loc_0047ACB1: call [004010C4h] ; __vbaAryDestruct
  loc_0047ACB7: ret
  loc_0047ACB8: ret
  loc_0047ACB9: mov ecx, var_10
  loc_0047ACBC: pop edi
  loc_0047ACBD: pop esi
  loc_0047ACBE: xor eax, eax
  loc_0047ACC0: mov fs:[00000000h], ecx
  loc_0047ACC7: pop ebx
  loc_0047ACC8: mov esp, ebp
  loc_0047ACCA: pop ebp
  loc_0047ACCB: retn 0004h
End Sub
