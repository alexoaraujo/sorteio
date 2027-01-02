VERSION 5.00
Object = "{66A5AC41-25A9-11D2-9BBF-00A024695830}#1.0#0"; "titime6.ocx"
Object = "{A49CE0E0-C0F9-11D2-B0EA-00A024695830}#1.0#0"; "tidate6.ocx"
Begin VB.Form frmDtIniSorteio 
   Caption         =   "In�cio do Pr�x. Sorteio"
   ClientHeight    =   1455
   ClientLeft      =   60
   ClientTop       =   345
   ClientWidth     =   3045
   ControlBox      =   0   'False
   LinkTopic       =   "Form1"
   ScaleHeight     =   1455
   ScaleWidth      =   3045
   StartUpPosition =   2  'CenterScreen
   Begin TDBTime6Ctl.TDBTime txtHr_IniSorteio 
      Height          =   285
      Left            =   1800
      TabIndex        =   1
      Top             =   360
      Width           =   1095
      _Version        =   65536
      _ExtentX        =   1931
      _ExtentY        =   503
      Caption         =   "frmDtIniSorteio.frx":0000
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      Keys            =   "frmDtIniSorteio.frx":006C
      Spin            =   "frmDtIniSorteio.frx":00BC
      AlignHorizontal =   0
      AlignVertical   =   0
      Appearance      =   1
      BackColor       =   -2147483643
      BorderStyle     =   1
      ClipMode        =   0
      CursorPosition  =   0
      DataProperty    =   0
      DisplayFormat   =   "hh:nn:ss"
      EditMode        =   0
      Enabled         =   -1
      ErrorBeep       =   0
      ForeColor       =   -2147483640
      Format          =   "hh:nn:ss"
      HighlightText   =   0
      Hour12Mode      =   1
      IMEMode         =   3
      MarginBottom    =   1
      MarginLeft      =   1
      MarginRight     =   1
      MarginTop       =   1
      MaxTime         =   0.99999
      MidnightMode    =   0
      MinTime         =   0
      MousePointer    =   0
      MoveOnLRKey     =   0
      OLEDragMode     =   0
      OLEDropMode     =   0
      PromptChar      =   "_"
      ReadOnly        =   0
      ShowContextMenu =   -1
      ShowLiterals    =   0
      TabAction       =   0
      Text            =   "17:34:24"
      ValidateMode    =   0
      ValueVT         =   1549008903
      Value           =   0.732222222222222
   End
   Begin TDBDate6Ctl.TDBDate txtDt_IniSorteio 
      Height          =   285
      Left            =   120
      TabIndex        =   3
      Top             =   360
      Width           =   1620
      _Version        =   65536
      _ExtentX        =   2857
      _ExtentY        =   503
      Calendar        =   "frmDtIniSorteio.frx":00E4
      Caption         =   "frmDtIniSorteio.frx":01FC
      BeginProperty Font {0BE35203-8F91-11CE-9DE3-00AA004BB851} 
         Name            =   "MS Sans Serif"
         Size            =   8.25
         Charset         =   0
         Weight          =   400
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      DropDown        =   "frmDtIniSorteio.frx":0268
      Keys            =   "frmDtIniSorteio.frx":0286
      Spin            =   "frmDtIniSorteio.frx":02E4
      AlignHorizontal =   0
      AlignVertical   =   2
      Appearance      =   1
      BackColor       =   -2147483643
      BorderStyle     =   1
      BtnPositioning  =   0
      ClipMode        =   0
      CursorPosition  =   0
      DataProperty    =   0
      DisplayFormat   =   "dd/mm/yyyy"
      EditMode        =   0
      Enabled         =   -1
      ErrorBeep       =   0
      FirstMonth      =   4
      ForeColor       =   -2147483640
      Format          =   "dd/mm/yyyy"
      HighlightText   =   0
      IMEMode         =   3
      MarginBottom    =   1
      MarginLeft      =   1
      MarginRight     =   1
      MarginTop       =   1
      MaxDate         =   2958465
      MinDate         =   -657434
      MousePointer    =   0
      MoveOnLRKey     =   0
      OLEDragMode     =   0
      OLEDropMode     =   0
      PromptChar      =   " "
      ReadOnly        =   0
      ShowContextMenu =   1
      ShowLiterals    =   0
      TabAction       =   0
      Text            =   "  /  /    "
      ValidateMode    =   0
      ValueVT         =   1414397953
      Value           =   37119
      CenturyMode     =   0
   End
End
Attribute VB_Name = "frmDtIniSorteio"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False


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


Private Sub cmdOK_UnknownEvent_9() '47A420
  loc_0047A420: 55                    push ebp
  loc_0047A421: 8BEC                  mov ebp, esp
  loc_0047A423: 83EC18                sub esp, 00000018h
  loc_0047A426: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0047A42B: 64A100000000          mov eax, fs:[00000000h]
  loc_0047A431: 50                    push eax
  loc_0047A432: 64892500000000        mov fs:[00000000h], esp
  loc_0047A439: B8CC000000            mov eax, 000000CCh
  loc_0047A43E: E84D22F9FF            call 0040C690h ; __vbaChkstk
  loc_0047A443: 53                    push ebx
  loc_0047A444: 56                    push esi
  loc_0047A445: 57                    push edi
  loc_0047A446: 8965E8                mov var_18, esp
  loc_0047A449: C745EC60144000        mov var_14, 00401460h
  loc_0047A450: 8B4508                mov eax, arg_8
  loc_0047A453: 83E001                and eax, 00000001h
  loc_0047A456: 8945F0                mov var_10, eax
  loc_0047A459: 8B4D08                mov ecx, arg_8
  loc_0047A45C: 83E1FE                and ecx, FFFFFFFEh
  loc_0047A45F: 894D08                mov arg_8, ecx
  loc_0047A462: C745F400000000        mov var_C, 00000000h
  loc_0047A469: 8B5508                mov edx, arg_8
  loc_0047A46C: 8B02                  mov eax, [edx]
  loc_0047A46E: 8B4D08                mov ecx, arg_8
  loc_0047A471: 51                    push ecx
  loc_0047A472: FF5004                call [eax+00000004h]
  loc_0047A475: C745FC01000000        mov var_4, 00000001h
  loc_0047A47C: C745FC02000000        mov var_4, 00000002h
  loc_0047A483: 6A01                  push 00000001h
  loc_0047A485: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_0047A48B: C745FC04000000        mov var_4, 00000004h
  loc_0047A492: 8B5508                mov edx, arg_8
  loc_0047A495: 66C742340000          mov [edx+00000034h], 0000h
  loc_0047A49B: C745FC06000000        mov var_4, 00000006h
  loc_0047A4A2: 8B4508                mov eax, arg_8
  loc_0047A4A5: 8B08                  mov ecx, [eax]
  loc_0047A4A7: 8B5508                mov edx, arg_8
  loc_0047A4AA: 52                    push edx
  loc_0047A4AB: FF91B4020000          call [ecx+000002B4h]
loc_0047A4B1:   DBE2 fnclex
  loc_0047A4B3: 898548FFFFFF          mov var_B8, eax
  loc_0047A4B9: 83BD48FFFFFF00        cmp var_B8, 00000000h
  loc_0047A4C0: 7D23                  jge 0047A4E5h
  loc_0047A4C2: 68B4020000            push 000002B4h
  loc_0047A4C7: 68AC854100            push 004185ACh ; "귈Ⓣ曷䫼咐빑䦜䌞㭛≘⓰䆑튚୮淊ಚ쳃梻染䳠풔臟줟ꬊ쀃捈梺䋪㪗⍓쭍꫻魪⢗夥侰뒙栚ୢ糲硴䡴彲湉卩牯整潩"
  loc_0047A4CC: 8B4508                mov eax, arg_8
  loc_0047A4CF: 50                    push eax
  loc_0047A4D0: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0047A4D6: 51                    push ecx
  loc_0047A4D7: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047A4DD: 898520FFFFFF          mov var_E0, eax
  loc_0047A4E3: EB0A                  jmp 0047A4EFh
  loc_0047A4E5: C78520FFFFFF00000000  mov var_E0, 00000000h
  loc_0047A4EF: E9FD010000            jmp 0047A6F1h
  loc_0047A4F4: C745FC09000000        mov var_4, 00000009h
  loc_0047A4FB: BAE8884100            mov edx, 004188E8h ; "cmdOK_Click"
  loc_0047A500: 8D4DD8                lea ecx, var_28
  loc_0047A503: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0047A509: BAB4834100            mov edx, 004183B4h ; "frmDtIniSorteio"
  loc_0047A50E: 8D4DDC                lea ecx, var_24
  loc_0047A511: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0047A517: 8D55D8                lea edx, var_28
  loc_0047A51A: 52                    push edx
  loc_0047A51B: 8D45DC                lea eax, var_24
  loc_0047A51E: 50                    push eax
  loc_0047A51F: E8ACE40500            call 004D89D0h
  loc_0047A524: 898538FFFFFF          mov var_C8, eax
  loc_0047A52A: 8D4DD8                lea ecx, var_28
  loc_0047A52D: 51                    push ecx
  loc_0047A52E: 8D55DC                lea edx, var_24
  loc_0047A531: 52                    push edx
  loc_0047A532: 6A02                  push 00000002h
  loc_0047A534: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0047A53A: 83C40C                add esp, 0000000Ch
  loc_0047A53D: 8B8538FFFFFF          mov eax, var_C8
  loc_0047A543: 89851CFFFFFF          mov var_E4, eax
  loc_0047A549: 83BD1CFFFFFF03        cmp var_E4, 00000003h
  loc_0047A550: 7424                  jz 0047A576h
  loc_0047A552: 83BD1CFFFFFF04        cmp var_E4, 00000004h
  loc_0047A559: 0F8472010000          jz 0047A6D1h
  loc_0047A55F: 83BD1CFFFFFF05        cmp var_E4, 00000005h
  loc_0047A566: 0F8476010000          jz 0047A6E2h
  loc_0047A56C: E980010000            jmp 0047A6F1h
  loc_0047A571: E97B010000            jmp 0047A6F1h
  loc_0047A576: C745FC0B000000        mov var_4, 0000000Bh
  loc_0047A57D: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0047A583: 50                    push eax
  loc_0047A584: 8D4DD0                lea ecx, var_30
  loc_0047A587: 51                    push ecx
  loc_0047A588: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047A58E: 898540FFFFFF          mov var_C0, eax
  loc_0047A594: C7459804000280        mov var_68, 80020004h
  loc_0047A59B: C745900A000000        mov var_70, 0000000Ah
  loc_0047A5A2: C745A804000280        mov var_58, 80020004h
  loc_0047A5A9: C745A00A000000        mov var_60, 0000000Ah
  loc_0047A5B0: C745B804000280        mov var_48, 80020004h
  loc_0047A5B7: C745B00A000000        mov var_50, 0000000Ah
  loc_0047A5BE: C745C804000280        mov var_38, 80020004h
  loc_0047A5C5: C745C00A000000        mov var_40, 0000000Ah
  loc_0047A5CC: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0047A5D2: 50                    push eax
  loc_0047A5D3: 8D55D4                lea edx, var_2C
  loc_0047A5D6: 52                    push edx
  loc_0047A5D7: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047A5DD: 898548FFFFFF          mov var_B8, eax
  loc_0047A5E3: 8D854CFFFFFF          lea eax, var_B4
  loc_0047A5E9: 50                    push eax
  loc_0047A5EA: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0047A5F0: 8B11                  mov edx, [ecx]
  loc_0047A5F2: 8B8548FFFFFF          mov eax, var_B8
  loc_0047A5F8: 50                    push eax
  loc_0047A5F9: FF521C                call [edx+0000001Ch]
loc_0047A5FC:   DBE2 fnclex
  loc_0047A5FE: 898544FFFFFF          mov var_BC, eax
  loc_0047A604: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_0047A60B: 7D23                  jge 0047A630h
  loc_0047A60D: 6A1C                  push 0000001Ch
  loc_0047A60F: 68D4884100            push 004188D4h
  loc_0047A614: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0047A61A: 51                    push ecx
  loc_0047A61B: 8B9544FFFFFF          mov edx, var_BC
  loc_0047A621: 52                    push edx
  loc_0047A622: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047A628: 898518FFFFFF          mov var_E8, eax
  loc_0047A62E: EB0A                  jmp 0047A63Ah
  loc_0047A630: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_0047A63A: 8D4590                lea eax, var_70
  loc_0047A63D: 50                    push eax
  loc_0047A63E: 8D4DA0                lea ecx, var_60
  loc_0047A641: 51                    push ecx
  loc_0047A642: 8D55B0                lea edx, var_50
  loc_0047A645: 52                    push edx
  loc_0047A646: 8D45C0                lea eax, var_40
  loc_0047A649: 50                    push eax
  loc_0047A64A: 8B8D4CFFFFFF          mov ecx, var_B4
  loc_0047A650: 51                    push ecx
  loc_0047A651: 8B9540FFFFFF          mov edx, var_C0
  loc_0047A657: 8B02                  mov eax, [edx]
  loc_0047A659: 8B8D40FFFFFF          mov ecx, var_C0
  loc_0047A65F: 51                    push ecx
  loc_0047A660: FF5044                call [eax+00000044h]
loc_0047A663:   DBE2 fnclex
  loc_0047A665: 89853CFFFFFF          mov var_C4, eax
  loc_0047A66B: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0047A672: 7D23                  jge 0047A697h
  loc_0047A674: 6A44                  push 00000044h
  loc_0047A676: 68D4884100            push 004188D4h
  loc_0047A67B: 8B9540FFFFFF          mov edx, var_C0
  loc_0047A681: 52                    push edx
  loc_0047A682: 8B853CFFFFFF          mov eax, var_C4
  loc_0047A688: 50                    push eax
  loc_0047A689: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047A68F: 898514FFFFFF          mov var_EC, eax
  loc_0047A695: EB0A                  jmp 0047A6A1h
  loc_0047A697: C78514FFFFFF00000000  mov var_EC, 00000000h
  loc_0047A6A1: 8D4DD0                lea ecx, var_30
  loc_0047A6A4: 51                    push ecx
  loc_0047A6A5: 8D55D4                lea edx, var_2C
  loc_0047A6A8: 52                    push edx
  loc_0047A6A9: 6A02                  push 00000002h
  loc_0047A6AB: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047A6B1: 83C40C                add esp, 0000000Ch
  loc_0047A6B4: 8D4590                lea eax, var_70
  loc_0047A6B7: 50                    push eax
  loc_0047A6B8: 8D4DA0                lea ecx, var_60
  loc_0047A6BB: 51                    push ecx
  loc_0047A6BC: 8D55B0                lea edx, var_50
  loc_0047A6BF: 52                    push edx
  loc_0047A6C0: 8D45C0                lea eax, var_40
  loc_0047A6C3: 50                    push eax
  loc_0047A6C4: 6A04                  push 00000004h
  loc_0047A6C6: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047A6CC: 83C414                add esp, 00000014h
  loc_0047A6CF: EB20                  jmp 0047A6F1h
  loc_0047A6D1: C745FC0D000000        mov var_4, 0000000Dh
  loc_0047A6D8: 6AFE                  push FFFFFFFEh
  loc_0047A6DA: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0047A6E0: EB0F                  jmp 0047A6F1h
  loc_0047A6E2: C745FC0F000000        mov var_4, 0000000Fh
  loc_0047A6E9: 6AFF                  push FFFFFFFFh
  loc_0047A6EB: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0047A6F1: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_0047A6F7: 6841A74700            push 0047A741h ; "䖋謈謈ࡕｒࡑ䖋诰襤" & Chr(13)
  loc_0047A6FC: EB42                  jmp 0047A740h
  loc_0047A6FE: 8D4DD8                lea ecx, var_28
  loc_0047A701: 51                    push ecx
  loc_0047A702: 8D55DC                lea edx, var_24
  loc_0047A705: 52                    push edx
  loc_0047A706: 6A02                  push 00000002h
  loc_0047A708: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0047A70E: 83C40C                add esp, 0000000Ch
  loc_0047A711: 8D45D0                lea eax, var_30
  loc_0047A714: 50                    push eax
  loc_0047A715: 8D4DD4                lea ecx, var_2C
  loc_0047A718: 51                    push ecx
  loc_0047A719: 6A02                  push 00000002h
  loc_0047A71B: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047A721: 83C40C                add esp, 0000000Ch
  loc_0047A724: 8D5590                lea edx, var_70
  loc_0047A727: 52                    push edx
  loc_0047A728: 8D45A0                lea eax, var_60
  loc_0047A72B: 50                    push eax
  loc_0047A72C: 8D4DB0                lea ecx, var_50
  loc_0047A72F: 51                    push ecx
  loc_0047A730: 8D55C0                lea edx, var_40
  loc_0047A733: 52                    push edx
  loc_0047A734: 6A04                  push 00000004h
  loc_0047A736: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047A73C: 83C414                add esp, 00000014h
loc_0047A73F:   C3 ret
loc_0047A740:   C3 ret
  loc_0047A741: 8B4508                mov eax, arg_8
  loc_0047A744: 8B08                  mov ecx, [eax]
  loc_0047A746: 8B5508                mov edx, arg_8
  loc_0047A749: 52                    push edx
  loc_0047A74A: FF5108                call [ecx+00000008h]
  loc_0047A74D: 8B45F0                mov eax, var_10
  loc_0047A750: 8B4DE0                mov ecx, var_20
  loc_0047A753: 64890D00000000        mov fs:[00000000h], ecx
  loc_0047A75A: 5F                    pop edi
  loc_0047A75B: 5E                    pop esi
  loc_0047A75C: 5B                    pop ebx
  loc_0047A75D: 8BE5                  mov esp, ebp
  loc_0047A75F: 5D                    pop ebp
  loc_0047A760: C20400                retn 0004h
End Sub

Private Sub cmdCancelar_UnknownEvent_9() '47A0D0
  loc_0047A0D0: 55                    push ebp
  loc_0047A0D1: 8BEC                  mov ebp, esp
  loc_0047A0D3: 83EC18                sub esp, 00000018h
  loc_0047A0D6: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0047A0DB: 64A100000000          mov eax, fs:[00000000h]
  loc_0047A0E1: 50                    push eax
  loc_0047A0E2: 64892500000000        mov fs:[00000000h], esp
  loc_0047A0E9: B8CC000000            mov eax, 000000CCh
  loc_0047A0EE: E89D25F9FF            call 0040C690h ; __vbaChkstk
  loc_0047A0F3: 53                    push ebx
  loc_0047A0F4: 56                    push esi
  loc_0047A0F5: 57                    push edi
  loc_0047A0F6: 8965E8                mov var_18, esp
  loc_0047A0F9: C745ECB8134000        mov var_14, 004013B8h
  loc_0047A100: 8B4508                mov eax, arg_8
  loc_0047A103: 83E001                and eax, 00000001h
  loc_0047A106: 8945F0                mov var_10, eax
  loc_0047A109: 8B4D08                mov ecx, arg_8
  loc_0047A10C: 83E1FE                and ecx, FFFFFFFEh
  loc_0047A10F: 894D08                mov arg_8, ecx
  loc_0047A112: C745F400000000        mov var_C, 00000000h
  loc_0047A119: 8B5508                mov edx, arg_8
  loc_0047A11C: 8B02                  mov eax, [edx]
  loc_0047A11E: 8B4D08                mov ecx, arg_8
  loc_0047A121: 51                    push ecx
  loc_0047A122: FF5004                call [eax+00000004h]
  loc_0047A125: C745FC01000000        mov var_4, 00000001h
  loc_0047A12C: C745FC02000000        mov var_4, 00000002h
  loc_0047A133: 6A01                  push 00000001h
  loc_0047A135: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_0047A13B: C745FC04000000        mov var_4, 00000004h
  loc_0047A142: 8B5508                mov edx, arg_8
  loc_0047A145: 66C74234FFFF          mov [edx+00000034h], FFFFFFh
  loc_0047A14B: C745FC06000000        mov var_4, 00000006h
  loc_0047A152: 8B4508                mov eax, arg_8
  loc_0047A155: 8B08                  mov ecx, [eax]
  loc_0047A157: 8B5508                mov edx, arg_8
  loc_0047A15A: 52                    push edx
  loc_0047A15B: FF91B4020000          call [ecx+000002B4h]
loc_0047A161:   DBE2 fnclex
  loc_0047A163: 898548FFFFFF          mov var_B8, eax
  loc_0047A169: 83BD48FFFFFF00        cmp var_B8, 00000000h
  loc_0047A170: 7D23                  jge 0047A195h
  loc_0047A172: 68B4020000            push 000002B4h
  loc_0047A177: 68AC854100            push 004185ACh ; "귈Ⓣ曷䫼咐빑䦜䌞㭛≘⓰䆑튚୮淊ಚ쳃梻染䳠풔臟줟ꬊ쀃捈梺䋪㪗⍓쭍꫻魪⢗夥侰뒙栚ୢ糲硴䡴彲湉卩牯整潩"
  loc_0047A17C: 8B4508                mov eax, arg_8
  loc_0047A17F: 50                    push eax
  loc_0047A180: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0047A186: 51                    push ecx
  loc_0047A187: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047A18D: 898520FFFFFF          mov var_E0, eax
  loc_0047A193: EB0A                  jmp 0047A19Fh
  loc_0047A195: C78520FFFFFF00000000  mov var_E0, 00000000h
  loc_0047A19F: E9FD010000            jmp 0047A3A1h
  loc_0047A1A4: C745FC09000000        mov var_4, 00000009h
  loc_0047A1AB: BA40884100            mov edx, 00418840h ; "cmdCancelar_Click"
  loc_0047A1B0: 8D4DD8                lea ecx, var_28
  loc_0047A1B3: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0047A1B9: BAB4834100            mov edx, 004183B4h ; "frmDtIniSorteio"
  loc_0047A1BE: 8D4DDC                lea ecx, var_24
  loc_0047A1C1: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0047A1C7: 8D55D8                lea edx, var_28
  loc_0047A1CA: 52                    push edx
  loc_0047A1CB: 8D45DC                lea eax, var_24
  loc_0047A1CE: 50                    push eax
  loc_0047A1CF: E8FCE70500            call 004D89D0h
  loc_0047A1D4: 898538FFFFFF          mov var_C8, eax
  loc_0047A1DA: 8D4DD8                lea ecx, var_28
  loc_0047A1DD: 51                    push ecx
  loc_0047A1DE: 8D55DC                lea edx, var_24
  loc_0047A1E1: 52                    push edx
  loc_0047A1E2: 6A02                  push 00000002h
  loc_0047A1E4: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0047A1EA: 83C40C                add esp, 0000000Ch
  loc_0047A1ED: 8B8538FFFFFF          mov eax, var_C8
  loc_0047A1F3: 89851CFFFFFF          mov var_E4, eax
  loc_0047A1F9: 83BD1CFFFFFF03        cmp var_E4, 00000003h
  loc_0047A200: 7424                  jz 0047A226h
  loc_0047A202: 83BD1CFFFFFF04        cmp var_E4, 00000004h
  loc_0047A209: 0F8472010000          jz 0047A381h
  loc_0047A20F: 83BD1CFFFFFF05        cmp var_E4, 00000005h
  loc_0047A216: 0F8476010000          jz 0047A392h
  loc_0047A21C: E980010000            jmp 0047A3A1h
  loc_0047A221: E97B010000            jmp 0047A3A1h
  loc_0047A226: C745FC0B000000        mov var_4, 0000000Bh
  loc_0047A22D: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0047A233: 50                    push eax
  loc_0047A234: 8D4DD0                lea ecx, var_30
  loc_0047A237: 51                    push ecx
  loc_0047A238: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047A23E: 898540FFFFFF          mov var_C0, eax
  loc_0047A244: C7459804000280        mov var_68, 80020004h
  loc_0047A24B: C745900A000000        mov var_70, 0000000Ah
  loc_0047A252: C745A804000280        mov var_58, 80020004h
  loc_0047A259: C745A00A000000        mov var_60, 0000000Ah
  loc_0047A260: C745B804000280        mov var_48, 80020004h
  loc_0047A267: C745B00A000000        mov var_50, 0000000Ah
  loc_0047A26E: C745C804000280        mov var_38, 80020004h
  loc_0047A275: C745C00A000000        mov var_40, 0000000Ah
  loc_0047A27C: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0047A282: 50                    push eax
  loc_0047A283: 8D55D4                lea edx, var_2C
  loc_0047A286: 52                    push edx
  loc_0047A287: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047A28D: 898548FFFFFF          mov var_B8, eax
  loc_0047A293: 8D854CFFFFFF          lea eax, var_B4
  loc_0047A299: 50                    push eax
  loc_0047A29A: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0047A2A0: 8B11                  mov edx, [ecx]
  loc_0047A2A2: 8B8548FFFFFF          mov eax, var_B8
  loc_0047A2A8: 50                    push eax
  loc_0047A2A9: FF521C                call [edx+0000001Ch]
loc_0047A2AC:   DBE2 fnclex
  loc_0047A2AE: 898544FFFFFF          mov var_BC, eax
  loc_0047A2B4: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_0047A2BB: 7D23                  jge 0047A2E0h
  loc_0047A2BD: 6A1C                  push 0000001Ch
  loc_0047A2BF: 68D4884100            push 004188D4h
  loc_0047A2C4: 8B8D48FFFFFF          mov ecx, var_B8
  loc_0047A2CA: 51                    push ecx
  loc_0047A2CB: 8B9544FFFFFF          mov edx, var_BC
  loc_0047A2D1: 52                    push edx
  loc_0047A2D2: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047A2D8: 898518FFFFFF          mov var_E8, eax
  loc_0047A2DE: EB0A                  jmp 0047A2EAh
  loc_0047A2E0: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_0047A2EA: 8D4590                lea eax, var_70
  loc_0047A2ED: 50                    push eax
  loc_0047A2EE: 8D4DA0                lea ecx, var_60
  loc_0047A2F1: 51                    push ecx
  loc_0047A2F2: 8D55B0                lea edx, var_50
  loc_0047A2F5: 52                    push edx
  loc_0047A2F6: 8D45C0                lea eax, var_40
  loc_0047A2F9: 50                    push eax
  loc_0047A2FA: 8B8D4CFFFFFF          mov ecx, var_B4
  loc_0047A300: 51                    push ecx
  loc_0047A301: 8B9540FFFFFF          mov edx, var_C0
  loc_0047A307: 8B02                  mov eax, [edx]
  loc_0047A309: 8B8D40FFFFFF          mov ecx, var_C0
  loc_0047A30F: 51                    push ecx
  loc_0047A310: FF5044                call [eax+00000044h]
loc_0047A313:   DBE2 fnclex
  loc_0047A315: 89853CFFFFFF          mov var_C4, eax
  loc_0047A31B: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0047A322: 7D23                  jge 0047A347h
  loc_0047A324: 6A44                  push 00000044h
  loc_0047A326: 68D4884100            push 004188D4h
  loc_0047A32B: 8B9540FFFFFF          mov edx, var_C0
  loc_0047A331: 52                    push edx
  loc_0047A332: 8B853CFFFFFF          mov eax, var_C4
  loc_0047A338: 50                    push eax
  loc_0047A339: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047A33F: 898514FFFFFF          mov var_EC, eax
  loc_0047A345: EB0A                  jmp 0047A351h
  loc_0047A347: C78514FFFFFF00000000  mov var_EC, 00000000h
  loc_0047A351: 8D4DD0                lea ecx, var_30
  loc_0047A354: 51                    push ecx
  loc_0047A355: 8D55D4                lea edx, var_2C
  loc_0047A358: 52                    push edx
  loc_0047A359: 6A02                  push 00000002h
  loc_0047A35B: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047A361: 83C40C                add esp, 0000000Ch
  loc_0047A364: 8D4590                lea eax, var_70
  loc_0047A367: 50                    push eax
  loc_0047A368: 8D4DA0                lea ecx, var_60
  loc_0047A36B: 51                    push ecx
  loc_0047A36C: 8D55B0                lea edx, var_50
  loc_0047A36F: 52                    push edx
  loc_0047A370: 8D45C0                lea eax, var_40
  loc_0047A373: 50                    push eax
  loc_0047A374: 6A04                  push 00000004h
  loc_0047A376: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047A37C: 83C414                add esp, 00000014h
  loc_0047A37F: EB20                  jmp 0047A3A1h
  loc_0047A381: C745FC0D000000        mov var_4, 0000000Dh
  loc_0047A388: 6AFE                  push FFFFFFFEh
  loc_0047A38A: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0047A390: EB0F                  jmp 0047A3A1h
  loc_0047A392: C745FC0F000000        mov var_4, 0000000Fh
  loc_0047A399: 6AFF                  push FFFFFFFFh
  loc_0047A39B: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0047A3A1: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_0047A3A7: 68F1A34700            push 0047A3F1h ; "䖋謈謈ࡕｒࡑ䖋诰襤" & Chr(13)
  loc_0047A3AC: EB42                  jmp 0047A3F0h
  loc_0047A3AE: 8D4DD8                lea ecx, var_28
  loc_0047A3B1: 51                    push ecx
  loc_0047A3B2: 8D55DC                lea edx, var_24
  loc_0047A3B5: 52                    push edx
  loc_0047A3B6: 6A02                  push 00000002h
  loc_0047A3B8: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0047A3BE: 83C40C                add esp, 0000000Ch
  loc_0047A3C1: 8D45D0                lea eax, var_30
  loc_0047A3C4: 50                    push eax
  loc_0047A3C5: 8D4DD4                lea ecx, var_2C
  loc_0047A3C8: 51                    push ecx
  loc_0047A3C9: 6A02                  push 00000002h
  loc_0047A3CB: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047A3D1: 83C40C                add esp, 0000000Ch
  loc_0047A3D4: 8D5590                lea edx, var_70
  loc_0047A3D7: 52                    push edx
  loc_0047A3D8: 8D45A0                lea eax, var_60
  loc_0047A3DB: 50                    push eax
  loc_0047A3DC: 8D4DB0                lea ecx, var_50
  loc_0047A3DF: 51                    push ecx
  loc_0047A3E0: 8D55C0                lea edx, var_40
  loc_0047A3E3: 52                    push edx
  loc_0047A3E4: 6A04                  push 00000004h
  loc_0047A3E6: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047A3EC: 83C414                add esp, 00000014h
loc_0047A3EF:   C3 ret
loc_0047A3F0:   C3 ret
  loc_0047A3F1: 8B4508                mov eax, arg_8
  loc_0047A3F4: 8B08                  mov ecx, [eax]
  loc_0047A3F6: 8B5508                mov edx, arg_8
  loc_0047A3F9: 52                    push edx
  loc_0047A3FA: FF5108                call [ecx+00000008h]
  loc_0047A3FD: 8B45F0                mov eax, var_10
  loc_0047A400: 8B4DE0                mov ecx, var_20
  loc_0047A403: 64890D00000000        mov fs:[00000000h], ecx
  loc_0047A40A: 5F                    pop edi
  loc_0047A40B: 5E                    pop esi
  loc_0047A40C: 5B                    pop ebx
  loc_0047A40D: 8BE5                  mov esp, ebp
  loc_0047A40F: 5D                    pop ebp
  loc_0047A410: C20400                retn 0004h
End Sub

Private Sub Form_Load() '47A770
  loc_0047A770: 55                    push ebp
  loc_0047A771: 8BEC                  mov ebp, esp
  loc_0047A773: 83EC18                sub esp, 00000018h
  loc_0047A776: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0047A77B: 64A100000000          mov eax, fs:[00000000h]
  loc_0047A781: 50                    push eax
  loc_0047A782: 64892500000000        mov fs:[00000000h], esp
  loc_0047A789: B8D0000000            mov eax, 000000D0h
  loc_0047A78E: E8FD1EF9FF            call 0040C690h ; __vbaChkstk
  loc_0047A793: 53                    push ebx
  loc_0047A794: 56                    push esi
  loc_0047A795: 57                    push edi
  loc_0047A796: 8965E8                mov var_18, esp
  loc_0047A799: C745EC08154000        mov var_14, 00401508h
  loc_0047A7A0: 8B4508                mov eax, arg_8
  loc_0047A7A3: 83E001                and eax, 00000001h
  loc_0047A7A6: 8945F0                mov var_10, eax
  loc_0047A7A9: 8B4D08                mov ecx, arg_8
  loc_0047A7AC: 83E1FE                and ecx, FFFFFFFEh
  loc_0047A7AF: 894D08                mov arg_8, ecx
  loc_0047A7B2: C745F400000000        mov var_C, 00000000h
  loc_0047A7B9: 8B5508                mov edx, arg_8
  loc_0047A7BC: 8B02                  mov eax, [edx]
  loc_0047A7BE: 8B4D08                mov ecx, arg_8
  loc_0047A7C1: 51                    push ecx
  loc_0047A7C2: FF5004                call [eax+00000004h]
  loc_0047A7C5: C745FC01000000        mov var_4, 00000001h
  loc_0047A7CC: C745FC02000000        mov var_4, 00000002h
  loc_0047A7D3: 6A01                  push 00000001h
  loc_0047A7D5: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_0047A7DB: C745FC04000000        mov var_4, 00000004h
  loc_0047A7E2: 6828894100            push 00418928h
  loc_0047A7E7: 8B5508                mov edx, arg_8
  loc_0047A7EA: 52                    push edx
  loc_0047A7EB: FF155C134000          call [0040135Ch] ; __vbaCastObj
  loc_0047A7F1: 50                    push eax
  loc_0047A7F2: 8D45CC                lea eax, var_34
  loc_0047A7F5: 50                    push eax
  loc_0047A7F6: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047A7FC: 8D4DCC                lea ecx, var_34
  loc_0047A7FF: 51                    push ecx
  loc_0047A800: E88B720000            call 00481A90h
  loc_0047A805: 8D4DCC                lea ecx, var_34
  loc_0047A808: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047A80E: C745FC07000000        mov var_4, 00000007h
  loc_0047A815: 8D55B8                lea edx, var_48
  loc_0047A818: 52                    push edx
  loc_0047A819: FF158C134000          call [0040138Ch] ; rtcGetPresentDate
  loc_0047A81F: 8D45B8                lea eax, var_48
  loc_0047A822: 50                    push eax
  loc_0047A823: 6800005E40            push 405E0000h
  loc_0047A828: 6A00                  push 00000000h
  loc_0047A82A: 683C894100            push 0041893Ch ; "s"
  loc_0047A82F: 8D4DA8                lea ecx, var_58
  loc_0047A832: 51                    push ecx
  loc_0047A833: FF15A0104000          call [004010A0h] ; rtcDateAdd
  loc_0047A839: 8D55A8                lea edx, var_58
  loc_0047A83C: 52                    push edx
  loc_0047A83D: FF1578124000          call [00401278h] ; __vbaDateVar
  loc_0047A843: DD5DD8                fstp real8 ptr var_28
  loc_0047A846: 8D45A8                lea eax, var_58
  loc_0047A849: 50                    push eax
  loc_0047A84A: 8D4DB8                lea ecx, var_48
  loc_0047A84D: 51                    push ecx
  loc_0047A84E: 6A02                  push 00000002h
  loc_0047A850: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047A856: 83C40C                add esp, 0000000Ch
  loc_0047A859: C745FC09000000        mov var_4, 00000009h
  loc_0047A860: 8B55D8                mov edx, var_28
  loc_0047A863: 895580                mov var_80, edx
  loc_0047A866: 8B45DC                mov eax, var_24
  loc_0047A869: 894584                mov var_7C, eax
  loc_0047A86C: C78578FFFFFF07000000  mov var_88, 00000007h
  loc_0047A876: B810000000            mov eax, 00000010h
  loc_0047A87B: E8101EF9FF            call 0040C690h ; __vbaChkstk
  loc_0047A880: 8BCC                  mov ecx, esp
  loc_0047A882: 8B9578FFFFFF          mov edx, var_88
  loc_0047A888: 8911                  mov [ecx], edx
  loc_0047A88A: 8B857CFFFFFF          mov eax, var_84
  loc_0047A890: 894104                mov [ecx+00000004h], eax
  loc_0047A893: 8B5580                mov edx, var_80
  loc_0047A896: 895108                mov [ecx+00000008h], edx
  loc_0047A899: 8B4584                mov eax, var_7C
  loc_0047A89C: 89410C                mov [ecx+0000000Ch], eax
  loc_0047A89F: 6A00                  push 00000000h
  loc_0047A8A1: 8B4D08                mov ecx, arg_8
  loc_0047A8A4: 8B11                  mov edx, [ecx]
  loc_0047A8A6: 8B4508                mov eax, arg_8
  loc_0047A8A9: 50                    push eax
  loc_0047A8AA: FF9208030000          call [edx+00000308h]
  loc_0047A8B0: 50                    push eax
  loc_0047A8B1: 8D4DCC                lea ecx, var_34
  loc_0047A8B4: 51                    push ecx
  loc_0047A8B5: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047A8BB: 50                    push eax
  loc_0047A8BC: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047A8C2: 8D4DCC                lea ecx, var_34
  loc_0047A8C5: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047A8CB: C745FC0B000000        mov var_4, 0000000Bh
  loc_0047A8D2: 8B55D8                mov edx, var_28
  loc_0047A8D5: 895580                mov var_80, edx
  loc_0047A8D8: 8B45DC                mov eax, var_24
  loc_0047A8DB: 894584                mov var_7C, eax
  loc_0047A8DE: C78578FFFFFF07000000  mov var_88, 00000007h
  loc_0047A8E8: B810000000            mov eax, 00000010h
  loc_0047A8ED: E89E1DF9FF            call 0040C690h ; __vbaChkstk
  loc_0047A8F2: 8BCC                  mov ecx, esp
  loc_0047A8F4: 8B9578FFFFFF          mov edx, var_88
  loc_0047A8FA: 8911                  mov [ecx], edx
  loc_0047A8FC: 8B857CFFFFFF          mov eax, var_84
  loc_0047A902: 894104                mov [ecx+00000004h], eax
  loc_0047A905: 8B5580                mov edx, var_80
  loc_0047A908: 895108                mov [ecx+00000008h], edx
  loc_0047A90B: 8B4584                mov eax, var_7C
  loc_0047A90E: 89410C                mov [ecx+0000000Ch], eax
  loc_0047A911: 6A00                  push 00000000h
  loc_0047A913: 8B4D08                mov ecx, arg_8
  loc_0047A916: 8B11                  mov edx, [ecx]
  loc_0047A918: 8B4508                mov eax, arg_8
  loc_0047A91B: 50                    push eax
  loc_0047A91C: FF9200030000          call [edx+00000300h]
  loc_0047A922: 50                    push eax
  loc_0047A923: 8D4DCC                lea ecx, var_34
  loc_0047A926: 51                    push ecx
  loc_0047A927: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047A92D: 50                    push eax
  loc_0047A92E: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_0047A934: 8D4DCC                lea ecx, var_34
  loc_0047A937: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0047A93D: C745FC0D000000        mov var_4, 0000000Dh
  loc_0047A944: 8B5508                mov edx, arg_8
  loc_0047A947: 66C742340000          mov [edx+00000034h], 0000h
  loc_0047A94D: E9FD010000            jmp 0047AB4Fh
  loc_0047A952: C745FC10000000        mov var_4, 00000010h
  loc_0047A959: BA08894100            mov edx, 00418908h ; "Form_Load"
  loc_0047A95E: 8D4DD0                lea ecx, var_30
  loc_0047A961: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0047A967: BAB4834100            mov edx, 004183B4h ; "frmDtIniSorteio"
  loc_0047A96C: 8D4DD4                lea ecx, var_2C
  loc_0047A96F: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0047A975: 8D45D0                lea eax, var_30
  loc_0047A978: 50                    push eax
  loc_0047A979: 8D4DD4                lea ecx, var_2C
  loc_0047A97C: 51                    push ecx
  loc_0047A97D: E84EE00500            call 004D89D0h
  loc_0047A982: 898530FFFFFF          mov var_D0, eax
  loc_0047A988: 8D55D0                lea edx, var_30
  loc_0047A98B: 52                    push edx
  loc_0047A98C: 8D45D4                lea eax, var_2C
  loc_0047A98F: 50                    push eax
  loc_0047A990: 6A02                  push 00000002h
  loc_0047A992: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0047A998: 83C40C                add esp, 0000000Ch
  loc_0047A99B: 8B8D30FFFFFF          mov ecx, var_D0
  loc_0047A9A1: 898D18FFFFFF          mov var_E8, ecx
  loc_0047A9A7: 83BD18FFFFFF03        cmp var_E8, 00000003h
  loc_0047A9AE: 7424                  jz 0047A9D4h
  loc_0047A9B0: 83BD18FFFFFF04        cmp var_E8, 00000004h
  loc_0047A9B7: 0F8472010000          jz 0047AB2Fh
  loc_0047A9BD: 83BD18FFFFFF05        cmp var_E8, 00000005h
  loc_0047A9C4: 0F8476010000          jz 0047AB40h
  loc_0047A9CA: E980010000            jmp 0047AB4Fh
  loc_0047A9CF: E97B010000            jmp 0047AB4Fh
  loc_0047A9D4: C745FC12000000        mov var_4, 00000012h
  loc_0047A9DB: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0047A9E1: 50                    push eax
  loc_0047A9E2: 8D55C8                lea edx, var_38
  loc_0047A9E5: 52                    push edx
  loc_0047A9E6: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047A9EC: 898538FFFFFF          mov var_C8, eax
  loc_0047A9F2: C7459004000280        mov var_70, 80020004h
  loc_0047A9F9: C745880A000000        mov var_78, 0000000Ah
  loc_0047AA00: C745A004000280        mov var_60, 80020004h
  loc_0047AA07: C745980A000000        mov var_68, 0000000Ah
  loc_0047AA0E: C745B004000280        mov var_50, 80020004h
  loc_0047AA15: C745A80A000000        mov var_58, 0000000Ah
  loc_0047AA1C: C745C004000280        mov var_40, 80020004h
  loc_0047AA23: C745B80A000000        mov var_48, 0000000Ah
  loc_0047AA2A: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_0047AA30: 50                    push eax
  loc_0047AA31: 8D45CC                lea eax, var_34
  loc_0047AA34: 50                    push eax
  loc_0047AA35: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0047AA3B: 898540FFFFFF          mov var_C0, eax
  loc_0047AA41: 8D8D44FFFFFF          lea ecx, var_BC
  loc_0047AA47: 51                    push ecx
  loc_0047AA48: 8B9540FFFFFF          mov edx, var_C0
  loc_0047AA4E: 8B02                  mov eax, [edx]
  loc_0047AA50: 8B8D40FFFFFF          mov ecx, var_C0
  loc_0047AA56: 51                    push ecx
  loc_0047AA57: FF501C                call [eax+0000001Ch]
loc_0047AA5A:   DBE2 fnclex
  loc_0047AA5C: 89853CFFFFFF          mov var_C4, eax
  loc_0047AA62: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_0047AA69: 7D23                  jge 0047AA8Eh
  loc_0047AA6B: 6A1C                  push 0000001Ch
  loc_0047AA6D: 68D4884100            push 004188D4h
  loc_0047AA72: 8B9540FFFFFF          mov edx, var_C0
  loc_0047AA78: 52                    push edx
  loc_0047AA79: 8B853CFFFFFF          mov eax, var_C4
  loc_0047AA7F: 50                    push eax
  loc_0047AA80: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047AA86: 898514FFFFFF          mov var_EC, eax
  loc_0047AA8C: EB0A                  jmp 0047AA98h
  loc_0047AA8E: C78514FFFFFF00000000  mov var_EC, 00000000h
  loc_0047AA98: 8D4D88                lea ecx, var_78
  loc_0047AA9B: 51                    push ecx
  loc_0047AA9C: 8D5598                lea edx, var_68
  loc_0047AA9F: 52                    push edx
  loc_0047AAA0: 8D45A8                lea eax, var_58
  loc_0047AAA3: 50                    push eax
  loc_0047AAA4: 8D4DB8                lea ecx, var_48
  loc_0047AAA7: 51                    push ecx
  loc_0047AAA8: 8B9544FFFFFF          mov edx, var_BC
  loc_0047AAAE: 52                    push edx
  loc_0047AAAF: 8B8538FFFFFF          mov eax, var_C8
  loc_0047AAB5: 8B08                  mov ecx, [eax]
  loc_0047AAB7: 8B9538FFFFFF          mov edx, var_C8
  loc_0047AABD: 52                    push edx
  loc_0047AABE: FF5144                call [ecx+00000044h]
loc_0047AAC1:   DBE2 fnclex
  loc_0047AAC3: 898534FFFFFF          mov var_CC, eax
  loc_0047AAC9: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_0047AAD0: 7D23                  jge 0047AAF5h
  loc_0047AAD2: 6A44                  push 00000044h
  loc_0047AAD4: 68D4884100            push 004188D4h
  loc_0047AAD9: 8B8538FFFFFF          mov eax, var_C8
  loc_0047AADF: 50                    push eax
  loc_0047AAE0: 8B8D34FFFFFF          mov ecx, var_CC
  loc_0047AAE6: 51                    push ecx
  loc_0047AAE7: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0047AAED: 898510FFFFFF          mov var_F0, eax
  loc_0047AAF3: EB0A                  jmp 0047AAFFh
  loc_0047AAF5: C78510FFFFFF00000000  mov var_F0, 00000000h
  loc_0047AAFF: 8D55C8                lea edx, var_38
  loc_0047AB02: 52                    push edx
  loc_0047AB03: 8D45CC                lea eax, var_34
  loc_0047AB06: 50                    push eax
  loc_0047AB07: 6A02                  push 00000002h
  loc_0047AB09: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047AB0F: 83C40C                add esp, 0000000Ch
  loc_0047AB12: 8D4D88                lea ecx, var_78
  loc_0047AB15: 51                    push ecx
  loc_0047AB16: 8D5598                lea edx, var_68
  loc_0047AB19: 52                    push edx
  loc_0047AB1A: 8D45A8                lea eax, var_58
  loc_0047AB1D: 50                    push eax
  loc_0047AB1E: 8D4DB8                lea ecx, var_48
  loc_0047AB21: 51                    push ecx
  loc_0047AB22: 6A04                  push 00000004h
  loc_0047AB24: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047AB2A: 83C414                add esp, 00000014h
  loc_0047AB2D: EB20                  jmp 0047AB4Fh
  loc_0047AB2F: C745FC14000000        mov var_4, 00000014h
  loc_0047AB36: 6AFE                  push FFFFFFFEh
  loc_0047AB38: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0047AB3E: EB0F                  jmp 0047AB4Fh
  loc_0047AB40: C745FC16000000        mov var_4, 00000016h
  loc_0047AB47: 6AFF                  push FFFFFFFFh
  loc_0047AB49: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0047AB4F: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_0047AB55: 9B                    fwait
  loc_0047AB56: 68A0AB4700            push 0047ABA0h ; "䶋謈謑ࡅｐࡒ䖋诰襤" & Chr(13)
  loc_0047AB5B: EB42                  jmp 0047AB9Fh
  loc_0047AB5D: 8D55D0                lea edx, var_30
  loc_0047AB60: 52                    push edx
  loc_0047AB61: 8D45D4                lea eax, var_2C
  loc_0047AB64: 50                    push eax
  loc_0047AB65: 6A02                  push 00000002h
  loc_0047AB67: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0047AB6D: 83C40C                add esp, 0000000Ch
  loc_0047AB70: 8D4DC8                lea ecx, var_38
  loc_0047AB73: 51                    push ecx
  loc_0047AB74: 8D55CC                lea edx, var_34
  loc_0047AB77: 52                    push edx
  loc_0047AB78: 6A02                  push 00000002h
  loc_0047AB7A: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0047AB80: 83C40C                add esp, 0000000Ch
  loc_0047AB83: 8D4588                lea eax, var_78
  loc_0047AB86: 50                    push eax
  loc_0047AB87: 8D4D98                lea ecx, var_68
  loc_0047AB8A: 51                    push ecx
  loc_0047AB8B: 8D55A8                lea edx, var_58
  loc_0047AB8E: 52                    push edx
  loc_0047AB8F: 8D45B8                lea eax, var_48
  loc_0047AB92: 50                    push eax
  loc_0047AB93: 6A04                  push 00000004h
  loc_0047AB95: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0047AB9B: 83C414                add esp, 00000014h
loc_0047AB9E:   C3 ret
loc_0047AB9F:   C3 ret
  loc_0047ABA0: 8B4D08                mov ecx, arg_8
  loc_0047ABA3: 8B11                  mov edx, [ecx]
  loc_0047ABA5: 8B4508                mov eax, arg_8
  loc_0047ABA8: 50                    push eax
  loc_0047ABA9: FF5208                call [edx+00000008h]
  loc_0047ABAC: 8B45F0                mov eax, var_10
  loc_0047ABAF: 8B4DE0                mov ecx, var_20
  loc_0047ABB2: 64890D00000000        mov fs:[00000000h], ecx
  loc_0047ABB9: 5F                    pop edi
  loc_0047ABBA: 5E                    pop esi
  loc_0047ABBB: 5B                    pop ebx
  loc_0047ABBC: 8BE5                  mov esp, ebp
  loc_0047ABBE: 5D                    pop ebp
  loc_0047ABBF: C20400                retn 0004h
End Sub

Private Sub Proc_0_3_47ABD0() '47ABD0
  loc_0047ABD0: 55                    push ebp
  loc_0047ABD1: 8BEC                  mov ebp, esp
  loc_0047ABD3: 83EC08                sub esp, 00000008h
  loc_0047ABD6: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_0047ABDB: 64A100000000          mov eax, fs:[00000000h]
  loc_0047ABE1: 50                    push eax
  loc_0047ABE2: 64892500000000        mov fs:[00000000h], esp
  loc_0047ABE9: 83EC38                sub esp, 00000038h
  loc_0047ABEC: 53                    push ebx
  loc_0047ABED: 56                    push esi
  loc_0047ABEE: 57                    push edi
  loc_0047ABEF: 8965F8                mov var_8, esp
  loc_0047ABF2: C745FCD8154000        mov var_4, 004015D8h
  loc_0047ABF9: 33F6                  xor esi, esi
  loc_0047ABFB: 8D45DC                lea eax, var_24
  loc_0047ABFE: 56                    push esi
  loc_0047ABFF: 6A01                  push 00000001h
  loc_0047AC01: 6A01                  push 00000001h
  loc_0047AC03: 56                    push esi
  loc_0047AC04: 50                    push eax
  loc_0047AC05: 6A10                  push 00000010h
  loc_0047AC07: 6880080000            push 00000880h
  loc_0047AC0C: 8975E0                mov var_20, esi
  loc_0047AC0F: 8975DC                mov var_24, esi
  loc_0047AC12: 8975CC                mov var_34, esi
  loc_0047AC15: 8975BC                mov var_44, esi
  loc_0047AC18: FF15E0114000          call [004011E0h] ; __vbaRedim
  loc_0047AC1E: 8B45DC                mov eax, var_24
  loc_0047AC21: C745D444894100        mov var_2C, 00418944h ; "Fl_Cancelar"
  loc_0047AC28: C745CC08000000        mov var_34, 00000008h
  loc_0047AC2F: 83C41C                add esp, 0000001Ch
  loc_0047AC32: 8B4814                mov ecx, [eax+00000014h]
  loc_0047AC35: 8D55CC                lea edx, var_34
  loc_0047AC38: C1E104                shl ecx, 04h
  loc_0047AC3B: 8BF9                  mov edi, ecx
  loc_0047AC3D: 8B480C                mov ecx, [eax+0000000Ch]
  loc_0047AC40: 2BCF                  sub ecx, edi
  loc_0047AC42: FF1530134000          call [00401330h] ; __vbaVarCopy
  loc_0047AC48: 8B5508                mov edx, arg_8
  loc_0047AC4B: 8B45DC                mov eax, var_24
  loc_0047AC4E: 83C234                add edx, 00000034h
  loc_0047AC51: C745BC0B400000        mov var_44, 0000400Bh
  loc_0047AC58: 8955C4                mov var_3C, edx
  loc_0047AC5B: 8B4814                mov ecx, [eax+00000014h]
  loc_0047AC5E: C1E104                shl ecx, 04h
  loc_0047AC61: 8BF9                  mov edi, ecx
  loc_0047AC63: 8B480C                mov ecx, [eax+0000000Ch]
  loc_0047AC66: 2BCF                  sub ecx, edi
  loc_0047AC68: 8D55BC                lea edx, var_44
  loc_0047AC6B: 83C110                add ecx, 00000010h
  loc_0047AC6E: FF1568114000          call [00401168h] ; __vbaVarZero
  loc_0047AC74: 8D55DC                lea edx, var_24
  loc_0047AC77: 8D45E0                lea eax, var_20
  loc_0047AC7A: 52                    push edx
  loc_0047AC7B: 50                    push eax
  loc_0047AC7C: FF15F8114000          call [004011F8h] ; rtcArray
  loc_0047AC82: 8D4DDC                lea ecx, var_24
  loc_0047AC85: 51                    push ecx
  loc_0047AC86: 56                    push esi
  loc_0047AC87: FF1554114000          call [00401154h] ; __vbaErase
  loc_0047AC8D: 8D55E0                lea edx, var_20
  loc_0047AC90: B938C04D00            mov ecx, 004DC038h
  loc_0047AC95: FF1528104000          call [00401028h] ; __vbaVarMove
  loc_0047AC9B: 68B9AC4700            push 0047ACB9h ; "䶋忰㍞擀ඉ"
  loc_0047ACA0: EB16                  jmp 0047ACB8h
  loc_0047ACA2: 8D4DE0                lea ecx, var_20
  loc_0047ACA5: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_0047ACAB: 8D55DC                lea edx, var_24
  loc_0047ACAE: 52                    push edx
  loc_0047ACAF: 6A00                  push 00000000h
  loc_0047ACB1: FF15C4104000          call [004010C4h] ; __vbaAryDestruct
loc_0047ACB7:   C3 ret
loc_0047ACB8:   C3 ret
  loc_0047ACB9: 8B4DF0                mov ecx, var_10
  loc_0047ACBC: 5F                    pop edi
  loc_0047ACBD: 5E                    pop esi
  loc_0047ACBE: 33C0                  xor eax, eax
  loc_0047ACC0: 64890D00000000        mov fs:[00000000h], ecx
  loc_0047ACC7: 5B                    pop ebx
  loc_0047ACC8: 8BE5                  mov esp, ebp
  loc_0047ACCA: 5D                    pop ebp
  loc_0047ACCB: C20400                retn 0004h
End Sub
