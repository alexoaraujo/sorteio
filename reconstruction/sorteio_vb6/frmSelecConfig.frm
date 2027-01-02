VERSION 5.00
Begin VB.Form frmSelecConfig 
   Caption         =   "Programa��o Di�ria"
   ClientHeight    =   3330
   ClientLeft      =   60
   ClientTop       =   345
   ClientWidth     =   6615
   ClipControls    =   0   'False
   ControlBox      =   0   'False
   LinkTopic       =   "Form1"
   ScaleHeight     =   3330
   ScaleWidth      =   6615
   StartUpPosition =   2  'CenterScreen
   Begin VB.Label Label3 
      Alignment       =   2  'Center
      BackStyle       =   0  'Transparent
      Caption         =   "Escolha a Configura��o da Pr�xima Rodada"
      BeginProperty Font 
         Name            =   "MS Sans Serif"
         Size            =   9.75
         Charset         =   0
         Weight          =   700
         Underline       =   0   'False
         Italic          =   0   'False
         Strikethrough   =   0   'False
      EndProperty
      ForeColor       =   &H00800000&
      Height          =   255
      Left            =   600
      TabIndex        =   0
      Top             =   120
      Width           =   5175
   End
End
Attribute VB_Name = "frmSelecConfig"
Attribute VB_GlobalNameSpace = False
Attribute VB_Creatable = False
Attribute VB_PredeclaredId = True
Attribute VB_Exposed = False


Public Fl_Cancelou As Boolean
Public Dt As Date
Public Cd_Rodada As Integer
Public ID_Programacao As Long


Private Sub cmdConfirmar_UnknownEvent_9() '4880B0
  loc_004880B0: 55                    push ebp
  loc_004880B1: 8BEC                  mov ebp, esp
  loc_004880B3: 83EC18                sub esp, 00000018h
  loc_004880B6: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_004880BB: 64A100000000          mov eax, fs:[00000000h]
  loc_004880C1: 50                    push eax
  loc_004880C2: 64892500000000        mov fs:[00000000h], esp
  loc_004880C9: B8D0000000            mov eax, 000000D0h
  loc_004880CE: E8BD45F8FF            call 0040C690h ; __vbaChkstk
  loc_004880D3: 53                    push ebx
  loc_004880D4: 56                    push esi
  loc_004880D5: 57                    push edi
  loc_004880D6: 8965E8                mov var_18, esp
  loc_004880D9: C745EC902E4000        mov var_14, 00402E90h
  loc_004880E0: 8B4508                mov eax, arg_8
  loc_004880E3: 83E001                and eax, 00000001h
  loc_004880E6: 8945F0                mov var_10, eax
  loc_004880E9: 8B4D08                mov ecx, arg_8
  loc_004880EC: 83E1FE                and ecx, FFFFFFFEh
  loc_004880EF: 894D08                mov arg_8, ecx
  loc_004880F2: C745F400000000        mov var_C, 00000000h
  loc_004880F9: 8B5508                mov edx, arg_8
  loc_004880FC: 8B02                  mov eax, [edx]
  loc_004880FE: 8B4D08                mov ecx, arg_8
  loc_00488101: 51                    push ecx
  loc_00488102: FF5004                call [eax+00000004h]
  loc_00488105: C745FC01000000        mov var_4, 00000001h
  loc_0048810C: C745FC02000000        mov var_4, 00000002h
  loc_00488113: 6A01                  push 00000001h
  loc_00488115: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_0048811B: C745FC04000000        mov var_4, 00000004h
  loc_00488122: 8B5508                mov edx, arg_8
  loc_00488125: 66C742340000          mov [edx+00000034h], 0000h
  loc_0048812B: C745FC06000000        mov var_4, 00000006h
  loc_00488132: C7458464C84100        mov var_7C, 0041C864h ; "Data"
  loc_00488139: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_00488143: 6A00                  push 00000000h
  loc_00488145: 6A15                  push 00000015h
  loc_00488147: 6888C54100            push 0041C588h ; "㓗ൢ�ᇑ�怀悗킉h"
  loc_0048814C: B810000000            mov eax, 00000010h
  loc_00488151: E83A45F8FF            call 0040C690h ; __vbaChkstk
  loc_00488156: 8BC4                  mov eax, esp
  loc_00488158: 8B8D7CFFFFFF          mov ecx, var_84
  loc_0048815E: 8908                  mov [eax], ecx
  loc_00488160: 8B5580                mov edx, var_80
  loc_00488163: 895004                mov [eax+00000004h], edx
  loc_00488166: 8B4D84                mov ecx, var_7C
  loc_00488169: 894808                mov [eax+00000008h], ecx
  loc_0048816C: 8B5588                mov edx, var_78
  loc_0048816F: 89500C                mov [eax+0000000Ch], edx
  loc_00488172: 6A01                  push 00000001h
  loc_00488174: 6A00                  push 00000000h
  loc_00488176: 68D8C64100            push 0041C6D8h ; "㓖ൢ�ᇑ�怀悗킉"
  loc_0048817B: 6A00                  push 00000000h
  loc_0048817D: 6A08                  push 00000008h
  loc_0048817F: 8B4508                mov eax, arg_8
  loc_00488182: 8B08                  mov ecx, [eax]
  loc_00488184: 8B5508                mov edx, arg_8
  loc_00488187: 52                    push edx
  loc_00488188: FF9104030000          call [ecx+00000304h]
  loc_0048818E: 50                    push eax
  loc_0048818F: 8D45D4                lea eax, var_2C
  loc_00488192: 50                    push eax
  loc_00488193: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00488199: 50                    push eax
  loc_0048819A: 8D4DBC                lea ecx, var_44
  loc_0048819D: 51                    push ecx
  loc_0048819E: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_004881A4: 83C410                add esp, 00000010h
  loc_004881A7: 50                    push eax
  loc_004881A8: FF15C4114000          call [004011C4h] ; __vbaCastObjVar
  loc_004881AE: 50                    push eax
  loc_004881AF: 8D55D0                lea edx, var_30
  loc_004881B2: 52                    push edx
  loc_004881B3: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004881B9: 50                    push eax
  loc_004881BA: 8D45AC                lea eax, var_54
  loc_004881BD: 50                    push eax
  loc_004881BE: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_004881C4: 83C420                add esp, 00000020h
  loc_004881C7: 50                    push eax
  loc_004881C8: FF15C4114000          call [004011C4h] ; __vbaCastObjVar
  loc_004881CE: 50                    push eax
  loc_004881CF: 8D4DCC                lea ecx, var_34
  loc_004881D2: 51                    push ecx
  loc_004881D3: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004881D9: 50                    push eax
  loc_004881DA: 8D559C                lea edx, var_64
  loc_004881DD: 52                    push edx
  loc_004881DE: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_004881E4: 83C410                add esp, 00000010h
  loc_004881E7: 50                    push eax
  loc_004881E8: FF1578124000          call [00401278h] ; __vbaDateVar
  loc_004881EE: 8B4508                mov eax, arg_8
  loc_004881F1: DD5838                fstp real8 ptr [eax+00000038h]
  loc_004881F4: 8D4DCC                lea ecx, var_34
  loc_004881F7: 51                    push ecx
  loc_004881F8: 8D55D0                lea edx, var_30
  loc_004881FB: 52                    push edx
  loc_004881FC: 8D45D4                lea eax, var_2C
  loc_004881FF: 50                    push eax
  loc_00488200: 6A03                  push 00000003h
  loc_00488202: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00488208: 83C410                add esp, 00000010h
  loc_0048820B: 8D4D9C                lea ecx, var_64
  loc_0048820E: 51                    push ecx
  loc_0048820F: 8D55AC                lea edx, var_54
  loc_00488212: 52                    push edx
  loc_00488213: 8D45BC                lea eax, var_44
  loc_00488216: 50                    push eax
  loc_00488217: 6A03                  push 00000003h
  loc_00488219: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0048821F: 83C410                add esp, 00000010h
  loc_00488222: C745FC08000000        mov var_4, 00000008h
  loc_00488229: C7458478C64100        mov var_7C, 0041C678h ; "Cd_Rodada"
  loc_00488230: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_0048823A: 6A00                  push 00000000h
  loc_0048823C: 6A15                  push 00000015h
  loc_0048823E: 6888C54100            push 0041C588h ; "㓗ൢ�ᇑ�怀悗킉h"
  loc_00488243: B810000000            mov eax, 00000010h
  loc_00488248: E84344F8FF            call 0040C690h ; __vbaChkstk
  loc_0048824D: 8BCC                  mov ecx, esp
  loc_0048824F: 8B957CFFFFFF          mov edx, var_84
  loc_00488255: 8911                  mov [ecx], edx
  loc_00488257: 8B4580                mov eax, var_80
  loc_0048825A: 894104                mov [ecx+00000004h], eax
  loc_0048825D: 8B5584                mov edx, var_7C
  loc_00488260: 895108                mov [ecx+00000008h], edx
  loc_00488263: 8B4588                mov eax, var_78
  loc_00488266: 89410C                mov [ecx+0000000Ch], eax
  loc_00488269: 6A01                  push 00000001h
  loc_0048826B: 6A00                  push 00000000h
  loc_0048826D: 68D8C64100            push 0041C6D8h ; "㓖ൢ�ᇑ�怀悗킉"
  loc_00488272: 6A00                  push 00000000h
  loc_00488274: 6A08                  push 00000008h
  loc_00488276: 8B4D08                mov ecx, arg_8
  loc_00488279: 8B11                  mov edx, [ecx]
  loc_0048827B: 8B4508                mov eax, arg_8
  loc_0048827E: 50                    push eax
  loc_0048827F: FF9204030000          call [edx+00000304h]
  loc_00488285: 50                    push eax
  loc_00488286: 8D4DD4                lea ecx, var_2C
  loc_00488289: 51                    push ecx
  loc_0048828A: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00488290: 50                    push eax
  loc_00488291: 8D55BC                lea edx, var_44
  loc_00488294: 52                    push edx
  loc_00488295: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_0048829B: 83C410                add esp, 00000010h
  loc_0048829E: 50                    push eax
  loc_0048829F: FF15C4114000          call [004011C4h] ; __vbaCastObjVar
  loc_004882A5: 50                    push eax
  loc_004882A6: 8D45D0                lea eax, var_30
  loc_004882A9: 50                    push eax
  loc_004882AA: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004882B0: 50                    push eax
  loc_004882B1: 8D4DAC                lea ecx, var_54
  loc_004882B4: 51                    push ecx
  loc_004882B5: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_004882BB: 83C420                add esp, 00000020h
  loc_004882BE: 50                    push eax
  loc_004882BF: FF15C4114000          call [004011C4h] ; __vbaCastObjVar
  loc_004882C5: 50                    push eax
  loc_004882C6: 8D55CC                lea edx, var_34
  loc_004882C9: 52                    push edx
  loc_004882CA: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004882D0: 50                    push eax
  loc_004882D1: 8D459C                lea eax, var_64
  loc_004882D4: 50                    push eax
  loc_004882D5: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_004882DB: 83C410                add esp, 00000010h
  loc_004882DE: 50                    push eax
  loc_004882DF: FF157C124000          call [0040127Ch] ; __vbaI2Var
  loc_004882E5: 8B4D08                mov ecx, arg_8
  loc_004882E8: 66894140              mov [ecx+00000040h], ax
  loc_004882EC: 8D55CC                lea edx, var_34
  loc_004882EF: 52                    push edx
  loc_004882F0: 8D45D0                lea eax, var_30
  loc_004882F3: 50                    push eax
  loc_004882F4: 8D4DD4                lea ecx, var_2C
  loc_004882F7: 51                    push ecx
  loc_004882F8: 6A03                  push 00000003h
  loc_004882FA: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00488300: 83C410                add esp, 00000010h
  loc_00488303: 8D559C                lea edx, var_64
  loc_00488306: 52                    push edx
  loc_00488307: 8D45AC                lea eax, var_54
  loc_0048830A: 50                    push eax
  loc_0048830B: 8D4DBC                lea ecx, var_44
  loc_0048830E: 51                    push ecx
  loc_0048830F: 6A03                  push 00000003h
  loc_00488311: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00488317: 83C410                add esp, 00000010h
  loc_0048831A: C745FC0A000000        mov var_4, 0000000Ah
  loc_00488321: C7458474C84100        mov var_7C, 0041C874h ; "ID_Programacao"
  loc_00488328: C7857CFFFFFF08000000  mov var_84, 00000008h
  loc_00488332: 6A00                  push 00000000h
  loc_00488334: 6A15                  push 00000015h
  loc_00488336: 6888C54100            push 0041C588h ; "㓗ൢ�ᇑ�怀悗킉h"
  loc_0048833B: B810000000            mov eax, 00000010h
  loc_00488340: E84B43F8FF            call 0040C690h ; __vbaChkstk
  loc_00488345: 8BD4                  mov edx, esp
  loc_00488347: 8B857CFFFFFF          mov eax, var_84
  loc_0048834D: 8902                  mov [edx], eax
  loc_0048834F: 8B4D80                mov ecx, var_80
  loc_00488352: 894A04                mov [edx+00000004h], ecx
  loc_00488355: 8B4584                mov eax, var_7C
  loc_00488358: 894208                mov [edx+00000008h], eax
  loc_0048835B: 8B4D88                mov ecx, var_78
  loc_0048835E: 894A0C                mov [edx+0000000Ch], ecx
  loc_00488361: 6A01                  push 00000001h
  loc_00488363: 6A00                  push 00000000h
  loc_00488365: 68D8C64100            push 0041C6D8h ; "㓖ൢ�ᇑ�怀悗킉"
  loc_0048836A: 6A00                  push 00000000h
  loc_0048836C: 6A08                  push 00000008h
  loc_0048836E: 8B5508                mov edx, arg_8
  loc_00488371: 8B02                  mov eax, [edx]
  loc_00488373: 8B4D08                mov ecx, arg_8
  loc_00488376: 51                    push ecx
  loc_00488377: FF9004030000          call [eax+00000304h]
  loc_0048837D: 50                    push eax
  loc_0048837E: 8D55D4                lea edx, var_2C
  loc_00488381: 52                    push edx
  loc_00488382: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00488388: 50                    push eax
  loc_00488389: 8D45BC                lea eax, var_44
  loc_0048838C: 50                    push eax
  loc_0048838D: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_00488393: 83C410                add esp, 00000010h
  loc_00488396: 50                    push eax
  loc_00488397: FF15C4114000          call [004011C4h] ; __vbaCastObjVar
  loc_0048839D: 50                    push eax
  loc_0048839E: 8D4DD0                lea ecx, var_30
  loc_004883A1: 51                    push ecx
  loc_004883A2: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004883A8: 50                    push eax
  loc_004883A9: 8D55AC                lea edx, var_54
  loc_004883AC: 52                    push edx
  loc_004883AD: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_004883B3: 83C420                add esp, 00000020h
  loc_004883B6: 50                    push eax
  loc_004883B7: FF15C4114000          call [004011C4h] ; __vbaCastObjVar
  loc_004883BD: 50                    push eax
  loc_004883BE: 8D45CC                lea eax, var_34
  loc_004883C1: 50                    push eax
  loc_004883C2: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004883C8: 50                    push eax
  loc_004883C9: 8D4D9C                lea ecx, var_64
  loc_004883CC: 51                    push ecx
  loc_004883CD: FF15D4114000          call [004011D4h] ; __vbaLateIdCallLd
  loc_004883D3: 83C410                add esp, 00000010h
  loc_004883D6: 50                    push eax
  loc_004883D7: FF15E8124000          call [004012E8h] ; __vbaI4Var
  loc_004883DD: 8B5508                mov edx, arg_8
  loc_004883E0: 894244                mov [edx+00000044h], eax
  loc_004883E3: 8D45CC                lea eax, var_34
  loc_004883E6: 50                    push eax
  loc_004883E7: 8D4DD0                lea ecx, var_30
  loc_004883EA: 51                    push ecx
  loc_004883EB: 8D55D4                lea edx, var_2C
  loc_004883EE: 52                    push edx
  loc_004883EF: 6A03                  push 00000003h
  loc_004883F1: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004883F7: 83C410                add esp, 00000010h
  loc_004883FA: 8D459C                lea eax, var_64
  loc_004883FD: 50                    push eax
  loc_004883FE: 8D4DAC                lea ecx, var_54
  loc_00488401: 51                    push ecx
  loc_00488402: 8D55BC                lea edx, var_44
  loc_00488405: 52                    push edx
  loc_00488406: 6A03                  push 00000003h
  loc_00488408: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0048840E: 83C410                add esp, 00000010h
  loc_00488411: C745FC0C000000        mov var_4, 0000000Ch
  loc_00488418: 8B4508                mov eax, arg_8
  loc_0048841B: 8B08                  mov ecx, [eax]
  loc_0048841D: 8B5508                mov edx, arg_8
  loc_00488420: 52                    push edx
  loc_00488421: FF91B4020000          call [ecx+000002B4h]
loc_00488427:   DBE2 fnclex
  loc_00488429: 898544FFFFFF          mov var_BC, eax
  loc_0048842F: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_00488436: 7D23                  jge 0048845Bh
  loc_00488438: 68B4020000            push 000002B4h
  loc_0048843D: 68ECC64100            push 0041C6ECh ; "ѻ髆䗡췩虉ᔅ왉㨱稿䞶缘촕Ἄ촲࠸ᰑ仼檺뷜蔰脘澋諒䷳䅆綘ꂾ늟浣䍤湯楦浲牡"
  loc_00488442: 8B4508                mov eax, arg_8
  loc_00488445: 50                    push eax
  loc_00488446: 8B8D44FFFFFF          mov ecx, var_BC
  loc_0048844C: 51                    push ecx
  loc_0048844D: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00488453: 89851CFFFFFF          mov var_E4, eax
  loc_00488459: EB0A                  jmp 00488465h
  loc_0048845B: C7851CFFFFFF00000000  mov var_E4, 00000000h
  loc_00488465: E9FD010000            jmp 00488667h
  loc_0048846A: C745FC0F000000        mov var_4, 0000000Fh
  loc_00488471: BA38C84100            mov edx, 0041C838h ; "cmdConfirmar_Click"
  loc_00488476: 8D4DD8                lea ecx, var_28
  loc_00488479: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0048847F: BA98844100            mov edx, 00418498h ; "frmSelecConfig"
  loc_00488484: 8D4DDC                lea ecx, var_24
  loc_00488487: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0048848D: 8D55D8                lea edx, var_28
  loc_00488490: 52                    push edx
  loc_00488491: 8D45DC                lea eax, var_24
  loc_00488494: 50                    push eax
  loc_00488495: E836050500            call 004D89D0h
  loc_0048849A: 898534FFFFFF          mov var_CC, eax
  loc_004884A0: 8D4DD8                lea ecx, var_28
  loc_004884A3: 51                    push ecx
  loc_004884A4: 8D55DC                lea edx, var_24
  loc_004884A7: 52                    push edx
  loc_004884A8: 6A02                  push 00000002h
  loc_004884AA: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_004884B0: 83C40C                add esp, 0000000Ch
  loc_004884B3: 8B8534FFFFFF          mov eax, var_CC
  loc_004884B9: 898518FFFFFF          mov var_E8, eax
  loc_004884BF: 83BD18FFFFFF03        cmp var_E8, 00000003h
  loc_004884C6: 7424                  jz 004884ECh
  loc_004884C8: 83BD18FFFFFF04        cmp var_E8, 00000004h
  loc_004884CF: 0F8472010000          jz 00488647h
  loc_004884D5: 83BD18FFFFFF05        cmp var_E8, 00000005h
  loc_004884DC: 0F8476010000          jz 00488658h
  loc_004884E2: E980010000            jmp 00488667h
  loc_004884E7: E97B010000            jmp 00488667h
  loc_004884EC: C745FC11000000        mov var_4, 00000011h
  loc_004884F3: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004884F9: 50                    push eax
  loc_004884FA: 8D4DD0                lea ecx, var_30
  loc_004884FD: 51                    push ecx
  loc_004884FE: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00488504: 89853CFFFFFF          mov var_C4, eax
  loc_0048850A: C7459404000280        mov var_6C, 80020004h
  loc_00488511: C7458C0A000000        mov var_74, 0000000Ah
  loc_00488518: C745A404000280        mov var_5C, 80020004h
  loc_0048851F: C7459C0A000000        mov var_64, 0000000Ah
  loc_00488526: C745B404000280        mov var_4C, 80020004h
  loc_0048852D: C745AC0A000000        mov var_54, 0000000Ah
  loc_00488534: C745C404000280        mov var_3C, 80020004h
  loc_0048853B: C745BC0A000000        mov var_44, 0000000Ah
  loc_00488542: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00488548: 50                    push eax
  loc_00488549: 8D55D4                lea edx, var_2C
  loc_0048854C: 52                    push edx
  loc_0048854D: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00488553: 898544FFFFFF          mov var_BC, eax
  loc_00488559: 8D8548FFFFFF          lea eax, var_B8
  loc_0048855F: 50                    push eax
  loc_00488560: 8B8D44FFFFFF          mov ecx, var_BC
  loc_00488566: 8B11                  mov edx, [ecx]
  loc_00488568: 8B8544FFFFFF          mov eax, var_BC
  loc_0048856E: 50                    push eax
  loc_0048856F: FF521C                call [edx+0000001Ch]
loc_00488572:   DBE2 fnclex
  loc_00488574: 898540FFFFFF          mov var_C0, eax
  loc_0048857A: 83BD40FFFFFF00        cmp var_C0, 00000000h
  loc_00488581: 7D23                  jge 004885A6h
  loc_00488583: 6A1C                  push 0000001Ch
  loc_00488585: 68D4884100            push 004188D4h
  loc_0048858A: 8B8D44FFFFFF          mov ecx, var_BC
  loc_00488590: 51                    push ecx
  loc_00488591: 8B9540FFFFFF          mov edx, var_C0
  loc_00488597: 52                    push edx
  loc_00488598: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0048859E: 898514FFFFFF          mov var_EC, eax
  loc_004885A4: EB0A                  jmp 004885B0h
  loc_004885A6: C78514FFFFFF00000000  mov var_EC, 00000000h
  loc_004885B0: 8D458C                lea eax, var_74
  loc_004885B3: 50                    push eax
  loc_004885B4: 8D4D9C                lea ecx, var_64
  loc_004885B7: 51                    push ecx
  loc_004885B8: 8D55AC                lea edx, var_54
  loc_004885BB: 52                    push edx
  loc_004885BC: 8D45BC                lea eax, var_44
  loc_004885BF: 50                    push eax
  loc_004885C0: 8B8D48FFFFFF          mov ecx, var_B8
  loc_004885C6: 51                    push ecx
  loc_004885C7: 8B953CFFFFFF          mov edx, var_C4
  loc_004885CD: 8B02                  mov eax, [edx]
  loc_004885CF: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_004885D5: 51                    push ecx
  loc_004885D6: FF5044                call [eax+00000044h]
loc_004885D9:   DBE2 fnclex
  loc_004885DB: 898538FFFFFF          mov var_C8, eax
  loc_004885E1: 83BD38FFFFFF00        cmp var_C8, 00000000h
  loc_004885E8: 7D23                  jge 0048860Dh
  loc_004885EA: 6A44                  push 00000044h
  loc_004885EC: 68D4884100            push 004188D4h
  loc_004885F1: 8B953CFFFFFF          mov edx, var_C4
  loc_004885F7: 52                    push edx
  loc_004885F8: 8B8538FFFFFF          mov eax, var_C8
  loc_004885FE: 50                    push eax
  loc_004885FF: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00488605: 898510FFFFFF          mov var_F0, eax
  loc_0048860B: EB0A                  jmp 00488617h
  loc_0048860D: C78510FFFFFF00000000  mov var_F0, 00000000h
  loc_00488617: 8D4DD0                lea ecx, var_30
  loc_0048861A: 51                    push ecx
  loc_0048861B: 8D55D4                lea edx, var_2C
  loc_0048861E: 52                    push edx
  loc_0048861F: 6A02                  push 00000002h
  loc_00488621: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00488627: 83C40C                add esp, 0000000Ch
  loc_0048862A: 8D458C                lea eax, var_74
  loc_0048862D: 50                    push eax
  loc_0048862E: 8D4D9C                lea ecx, var_64
  loc_00488631: 51                    push ecx
  loc_00488632: 8D55AC                lea edx, var_54
  loc_00488635: 52                    push edx
  loc_00488636: 8D45BC                lea eax, var_44
  loc_00488639: 50                    push eax
  loc_0048863A: 6A04                  push 00000004h
  loc_0048863C: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00488642: 83C414                add esp, 00000014h
  loc_00488645: EB20                  jmp 00488667h
  loc_00488647: C745FC13000000        mov var_4, 00000013h
  loc_0048864E: 6AFE                  push FFFFFFFEh
  loc_00488650: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00488656: EB0F                  jmp 00488667h
  loc_00488658: C745FC15000000        mov var_4, 00000015h
  loc_0048865F: 6AFF                  push FFFFFFFFh
  loc_00488661: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00488667: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_0048866D: 9B                    fwait
  loc_0048866E: 68BC864800            push 004886BCh ; "䶋謈謑ࡅｐࡒ䖋诰襤" & Chr(13)
  loc_00488673: EB46                  jmp 004886BBh
  loc_00488675: 8D4DD8                lea ecx, var_28
  loc_00488678: 51                    push ecx
  loc_00488679: 8D55DC                lea edx, var_24
  loc_0048867C: 52                    push edx
  loc_0048867D: 6A02                  push 00000002h
  loc_0048867F: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00488685: 83C40C                add esp, 0000000Ch
  loc_00488688: 8D45CC                lea eax, var_34
  loc_0048868B: 50                    push eax
  loc_0048868C: 8D4DD0                lea ecx, var_30
  loc_0048868F: 51                    push ecx
  loc_00488690: 8D55D4                lea edx, var_2C
  loc_00488693: 52                    push edx
  loc_00488694: 6A03                  push 00000003h
  loc_00488696: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0048869C: 83C410                add esp, 00000010h
  loc_0048869F: 8D458C                lea eax, var_74
  loc_004886A2: 50                    push eax
  loc_004886A3: 8D4D9C                lea ecx, var_64
  loc_004886A6: 51                    push ecx
  loc_004886A7: 8D55AC                lea edx, var_54
  loc_004886AA: 52                    push edx
  loc_004886AB: 8D45BC                lea eax, var_44
  loc_004886AE: 50                    push eax
  loc_004886AF: 6A04                  push 00000004h
  loc_004886B1: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004886B7: 83C414                add esp, 00000014h
loc_004886BA:   C3 ret
loc_004886BB:   C3 ret
  loc_004886BC: 8B4D08                mov ecx, arg_8
  loc_004886BF: 8B11                  mov edx, [ecx]
  loc_004886C1: 8B4508                mov eax, arg_8
  loc_004886C4: 50                    push eax
  loc_004886C5: FF5208                call [edx+00000008h]
  loc_004886C8: 8B45F0                mov eax, var_10
  loc_004886CB: 8B4DE0                mov ecx, var_20
  loc_004886CE: 64890D00000000        mov fs:[00000000h], ecx
  loc_004886D5: 5F                    pop edi
  loc_004886D6: 5E                    pop esi
  loc_004886D7: 5B                    pop ebx
  loc_004886D8: 8BE5                  mov esp, ebp
  loc_004886DA: 5D                    pop ebp
  loc_004886DB: C20400                retn 0004h
End Sub

Private Sub cmdCancelar_UnknownEvent_9() '487CB0
  loc_00487CB0: 55                    push ebp
  loc_00487CB1: 8BEC                  mov ebp, esp
  loc_00487CB3: 83EC18                sub esp, 00000018h
  loc_00487CB6: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_00487CBB: 64A100000000          mov eax, fs:[00000000h]
  loc_00487CC1: 50                    push eax
  loc_00487CC2: 64892500000000        mov fs:[00000000h], esp
  loc_00487CC9: B8CC000000            mov eax, 000000CCh
  loc_00487CCE: E8BD49F8FF            call 0040C690h ; __vbaChkstk
  loc_00487CD3: 53                    push ebx
  loc_00487CD4: 56                    push esi
  loc_00487CD5: 57                    push edi
  loc_00487CD6: 8965E8                mov var_18, esp
  loc_00487CD9: C745ECC02D4000        mov var_14, 00402DC0h
  loc_00487CE0: 8B4508                mov eax, arg_8
  loc_00487CE3: 83E001                and eax, 00000001h
  loc_00487CE6: 8945F0                mov var_10, eax
  loc_00487CE9: 8B4D08                mov ecx, arg_8
  loc_00487CEC: 83E1FE                and ecx, FFFFFFFEh
  loc_00487CEF: 894D08                mov arg_8, ecx
  loc_00487CF2: C745F400000000        mov var_C, 00000000h
  loc_00487CF9: 8B5508                mov edx, arg_8
  loc_00487CFC: 8B02                  mov eax, [edx]
  loc_00487CFE: 8B4D08                mov ecx, arg_8
  loc_00487D01: 51                    push ecx
  loc_00487D02: FF5004                call [eax+00000004h]
  loc_00487D05: C745FC01000000        mov var_4, 00000001h
  loc_00487D0C: C745FC02000000        mov var_4, 00000002h
  loc_00487D13: 6A01                  push 00000001h
  loc_00487D15: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_00487D1B: C745FC04000000        mov var_4, 00000004h
  loc_00487D22: FF1570124000          call [00401270h] ; rtcBeep
  loc_00487D28: C745FC06000000        mov var_4, 00000006h
  loc_00487D2F: C7459804000280        mov var_68, 80020004h
  loc_00487D36: C745900A000000        mov var_70, 0000000Ah
  loc_00487D3D: C745A804000280        mov var_58, 80020004h
  loc_00487D44: C745A00A000000        mov var_60, 0000000Ah
  loc_00487D4B: C78578FFFFFF10C84100  mov var_88, 0041C810h ; "Config. da Rodada"
  loc_00487D55: C78570FFFFFF08000000  mov var_90, 00000008h
  loc_00487D5F: 8D9570FFFFFF          lea edx, var_90
  loc_00487D65: 8D4DB0                lea ecx, var_50
  loc_00487D68: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_00487D6E: C74588C4C74100        mov var_78, 0041C7C4h ; "Sair sem escolher a Configuração ?"
  loc_00487D75: C7458008000000        mov var_80, 00000008h
  loc_00487D7C: 8D5580                lea edx, var_80
  loc_00487D7F: 8D4DC0                lea ecx, var_40
  loc_00487D82: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_00487D88: 8D5590                lea edx, var_70
  loc_00487D8B: 52                    push edx
  loc_00487D8C: 8D45A0                lea eax, var_60
  loc_00487D8F: 50                    push eax
  loc_00487D90: 8D4DB0                lea ecx, var_50
  loc_00487D93: 51                    push ecx
  loc_00487D94: 6A24                  push 00000024h
  loc_00487D96: 8D55C0                lea edx, var_40
  loc_00487D99: 52                    push edx
  loc_00487D9A: FF15F4104000          call [004010F4h] ; rtcMsgBox
  loc_00487DA0: 33C9                  xor ecx, ecx
  loc_00487DA2: 83F806                cmp eax, 00000006h
  loc_00487DA5: 0F94C1                setz cl
  loc_00487DA8: F7D9                  neg ecx
  loc_00487DAA: 66898D48FFFFFF        mov var_B8, cx
  loc_00487DB1: 8D5590                lea edx, var_70
  loc_00487DB4: 52                    push edx
  loc_00487DB5: 8D45A0                lea eax, var_60
  loc_00487DB8: 50                    push eax
  loc_00487DB9: 8D4DB0                lea ecx, var_50
  loc_00487DBC: 51                    push ecx
  loc_00487DBD: 8D55C0                lea edx, var_40
  loc_00487DC0: 52                    push edx
  loc_00487DC1: 6A04                  push 00000004h
  loc_00487DC3: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00487DC9: 83C414                add esp, 00000014h
  loc_00487DCC: 0FBF8548FFFFFF        movsx eax, var_B8
  loc_00487DD3: 85C0                  test eax, eax
  loc_00487DD5: 7464                  jz 00487E3Bh
  loc_00487DD7: C745FC08000000        mov var_4, 00000008h
  loc_00487DDE: 8B4D08                mov ecx, arg_8
  loc_00487DE1: 66C74134FFFF          mov [ecx+00000034h], FFFFFFh
  loc_00487DE7: C745FC0A000000        mov var_4, 0000000Ah
  loc_00487DEE: 8B5508                mov edx, arg_8
  loc_00487DF1: 8B02                  mov eax, [edx]
  loc_00487DF3: 8B4D08                mov ecx, arg_8
  loc_00487DF6: 51                    push ecx
  loc_00487DF7: FF90B4020000          call [eax+000002B4h]
loc_00487DFD:   DBE2 fnclex
  loc_00487DFF: 898548FFFFFF          mov var_B8, eax
  loc_00487E05: 83BD48FFFFFF00        cmp var_B8, 00000000h
  loc_00487E0C: 7D23                  jge 00487E31h
  loc_00487E0E: 68B4020000            push 000002B4h
  loc_00487E13: 68ECC64100            push 0041C6ECh ; "ѻ髆䗡췩虉ᔅ왉㨱稿䞶缘촕Ἄ촲࠸ᰑ仼檺뷜蔰脘澋諒䷳䅆綘ꂾ늟浣䍤湯楦浲牡"
  loc_00487E18: 8B5508                mov edx, arg_8
  loc_00487E1B: 52                    push edx
  loc_00487E1C: 8B8548FFFFFF          mov eax, var_B8
  loc_00487E22: 50                    push eax
  loc_00487E23: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00487E29: 898520FFFFFF          mov var_E0, eax
  loc_00487E2F: EB0A                  jmp 00487E3Bh
  loc_00487E31: C78520FFFFFF00000000  mov var_E0, 00000000h
  loc_00487E3B: E9FD010000            jmp 0048803Dh
  loc_00487E40: C745FC0F000000        mov var_4, 0000000Fh
  loc_00487E47: BA40884100            mov edx, 00418840h ; "cmdCancelar_Click"
  loc_00487E4C: 8D4DD8                lea ecx, var_28
  loc_00487E4F: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00487E55: BA98844100            mov edx, 00418498h ; "frmSelecConfig"
  loc_00487E5A: 8D4DDC                lea ecx, var_24
  loc_00487E5D: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00487E63: 8D4DD8                lea ecx, var_28
  loc_00487E66: 51                    push ecx
  loc_00487E67: 8D55DC                lea edx, var_24
  loc_00487E6A: 52                    push edx
  loc_00487E6B: E8600B0500            call 004D89D0h
  loc_00487E70: 898538FFFFFF          mov var_C8, eax
  loc_00487E76: 8D45D8                lea eax, var_28
  loc_00487E79: 50                    push eax
  loc_00487E7A: 8D4DDC                lea ecx, var_24
  loc_00487E7D: 51                    push ecx
  loc_00487E7E: 6A02                  push 00000002h
  loc_00487E80: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00487E86: 83C40C                add esp, 0000000Ch
  loc_00487E89: 8B9538FFFFFF          mov edx, var_C8
  loc_00487E8F: 89951CFFFFFF          mov var_E4, edx
  loc_00487E95: 83BD1CFFFFFF03        cmp var_E4, 00000003h
  loc_00487E9C: 7424                  jz 00487EC2h
  loc_00487E9E: 83BD1CFFFFFF04        cmp var_E4, 00000004h
  loc_00487EA5: 0F8472010000          jz 0048801Dh
  loc_00487EAB: 83BD1CFFFFFF05        cmp var_E4, 00000005h
  loc_00487EB2: 0F8476010000          jz 0048802Eh
  loc_00487EB8: E980010000            jmp 0048803Dh
  loc_00487EBD: E97B010000            jmp 0048803Dh
  loc_00487EC2: C745FC11000000        mov var_4, 00000011h
  loc_00487EC9: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00487ECF: 50                    push eax
  loc_00487ED0: 8D45D0                lea eax, var_30
  loc_00487ED3: 50                    push eax
  loc_00487ED4: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00487EDA: 898540FFFFFF          mov var_C0, eax
  loc_00487EE0: C7459804000280        mov var_68, 80020004h
  loc_00487EE7: C745900A000000        mov var_70, 0000000Ah
  loc_00487EEE: C745A804000280        mov var_58, 80020004h
  loc_00487EF5: C745A00A000000        mov var_60, 0000000Ah
  loc_00487EFC: C745B804000280        mov var_48, 80020004h
  loc_00487F03: C745B00A000000        mov var_50, 0000000Ah
  loc_00487F0A: C745C804000280        mov var_38, 80020004h
  loc_00487F11: C745C00A000000        mov var_40, 0000000Ah
  loc_00487F18: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00487F1E: 50                    push eax
  loc_00487F1F: 8D4DD4                lea ecx, var_2C
  loc_00487F22: 51                    push ecx
  loc_00487F23: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00487F29: 898548FFFFFF          mov var_B8, eax
  loc_00487F2F: 8D954CFFFFFF          lea edx, var_B4
  loc_00487F35: 52                    push edx
  loc_00487F36: 8B8548FFFFFF          mov eax, var_B8
  loc_00487F3C: 8B08                  mov ecx, [eax]
  loc_00487F3E: 8B9548FFFFFF          mov edx, var_B8
  loc_00487F44: 52                    push edx
  loc_00487F45: FF511C                call [ecx+0000001Ch]
loc_00487F48:   DBE2 fnclex
  loc_00487F4A: 898544FFFFFF          mov var_BC, eax
  loc_00487F50: 83BD44FFFFFF00        cmp var_BC, 00000000h
  loc_00487F57: 7D23                  jge 00487F7Ch
  loc_00487F59: 6A1C                  push 0000001Ch
  loc_00487F5B: 68D4884100            push 004188D4h
  loc_00487F60: 8B8548FFFFFF          mov eax, var_B8
  loc_00487F66: 50                    push eax
  loc_00487F67: 8B8D44FFFFFF          mov ecx, var_BC
  loc_00487F6D: 51                    push ecx
  loc_00487F6E: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00487F74: 898518FFFFFF          mov var_E8, eax
  loc_00487F7A: EB0A                  jmp 00487F86h
  loc_00487F7C: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_00487F86: 8D5590                lea edx, var_70
  loc_00487F89: 52                    push edx
  loc_00487F8A: 8D45A0                lea eax, var_60
  loc_00487F8D: 50                    push eax
  loc_00487F8E: 8D4DB0                lea ecx, var_50
  loc_00487F91: 51                    push ecx
  loc_00487F92: 8D55C0                lea edx, var_40
  loc_00487F95: 52                    push edx
  loc_00487F96: 8B854CFFFFFF          mov eax, var_B4
  loc_00487F9C: 50                    push eax
  loc_00487F9D: 8B8D40FFFFFF          mov ecx, var_C0
  loc_00487FA3: 8B11                  mov edx, [ecx]
  loc_00487FA5: 8B8540FFFFFF          mov eax, var_C0
  loc_00487FAB: 50                    push eax
  loc_00487FAC: FF5244                call [edx+00000044h]
loc_00487FAF:   DBE2 fnclex
  loc_00487FB1: 89853CFFFFFF          mov var_C4, eax
  loc_00487FB7: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_00487FBE: 7D23                  jge 00487FE3h
  loc_00487FC0: 6A44                  push 00000044h
  loc_00487FC2: 68D4884100            push 004188D4h
  loc_00487FC7: 8B8D40FFFFFF          mov ecx, var_C0
  loc_00487FCD: 51                    push ecx
  loc_00487FCE: 8B953CFFFFFF          mov edx, var_C4
  loc_00487FD4: 52                    push edx
  loc_00487FD5: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00487FDB: 898514FFFFFF          mov var_EC, eax
  loc_00487FE1: EB0A                  jmp 00487FEDh
  loc_00487FE3: C78514FFFFFF00000000  mov var_EC, 00000000h
  loc_00487FED: 8D45D0                lea eax, var_30
  loc_00487FF0: 50                    push eax
  loc_00487FF1: 8D4DD4                lea ecx, var_2C
  loc_00487FF4: 51                    push ecx
  loc_00487FF5: 6A02                  push 00000002h
  loc_00487FF7: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00487FFD: 83C40C                add esp, 0000000Ch
  loc_00488000: 8D5590                lea edx, var_70
  loc_00488003: 52                    push edx
  loc_00488004: 8D45A0                lea eax, var_60
  loc_00488007: 50                    push eax
  loc_00488008: 8D4DB0                lea ecx, var_50
  loc_0048800B: 51                    push ecx
  loc_0048800C: 8D55C0                lea edx, var_40
  loc_0048800F: 52                    push edx
  loc_00488010: 6A04                  push 00000004h
  loc_00488012: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00488018: 83C414                add esp, 00000014h
  loc_0048801B: EB20                  jmp 0048803Dh
  loc_0048801D: C745FC13000000        mov var_4, 00000013h
  loc_00488024: 6AFE                  push FFFFFFFEh
  loc_00488026: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0048802C: EB0F                  jmp 0048803Dh
  loc_0048802E: C745FC15000000        mov var_4, 00000015h
  loc_00488035: 6AFF                  push FFFFFFFFh
  loc_00488037: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0048803D: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_00488043: 688D804800            push 0048808Dh ; "喋謈謂ࡍｑࡐ䖋诰襤" & Chr(13)
  loc_00488048: EB42                  jmp 0048808Ch
  loc_0048804A: 8D45D8                lea eax, var_28
  loc_0048804D: 50                    push eax
  loc_0048804E: 8D4DDC                lea ecx, var_24
  loc_00488051: 51                    push ecx
  loc_00488052: 6A02                  push 00000002h
  loc_00488054: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0048805A: 83C40C                add esp, 0000000Ch
  loc_0048805D: 8D55D0                lea edx, var_30
  loc_00488060: 52                    push edx
  loc_00488061: 8D45D4                lea eax, var_2C
  loc_00488064: 50                    push eax
  loc_00488065: 6A02                  push 00000002h
  loc_00488067: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_0048806D: 83C40C                add esp, 0000000Ch
  loc_00488070: 8D4D90                lea ecx, var_70
  loc_00488073: 51                    push ecx
  loc_00488074: 8D55A0                lea edx, var_60
  loc_00488077: 52                    push edx
  loc_00488078: 8D45B0                lea eax, var_50
  loc_0048807B: 50                    push eax
  loc_0048807C: 8D4DC0                lea ecx, var_40
  loc_0048807F: 51                    push ecx
  loc_00488080: 6A04                  push 00000004h
  loc_00488082: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00488088: 83C414                add esp, 00000014h
loc_0048808B:   C3 ret
loc_0048808C:   C3 ret
  loc_0048808D: 8B5508                mov edx, arg_8
  loc_00488090: 8B02                  mov eax, [edx]
  loc_00488092: 8B4D08                mov ecx, arg_8
  loc_00488095: 51                    push ecx
  loc_00488096: FF5008                call [eax+00000008h]
  loc_00488099: 8B45F0                mov eax, var_10
  loc_0048809C: 8B4DE0                mov ecx, var_20
  loc_0048809F: 64890D00000000        mov fs:[00000000h], ecx
  loc_004880A6: 5F                    pop edi
  loc_004880A7: 5E                    pop esi
  loc_004880A8: 5B                    pop ebx
  loc_004880A9: 8BE5                  mov esp, ebp
  loc_004880AB: 5D                    pop ebp
  loc_004880AC: C20400                retn 0004h
End Sub

Private Sub Form_Load() '4886E0
  loc_004886E0: 55                    push ebp
  loc_004886E1: 8BEC                  mov ebp, esp
  loc_004886E3: 83EC18                sub esp, 00000018h
  loc_004886E6: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_004886EB: 64A100000000          mov eax, fs:[00000000h]
  loc_004886F1: 50                    push eax
  loc_004886F2: 64892500000000        mov fs:[00000000h], esp
  loc_004886F9: B8D4000000            mov eax, 000000D4h
  loc_004886FE: E88D3FF8FF            call 0040C690h ; __vbaChkstk
  loc_00488703: 53                    push ebx
  loc_00488704: 56                    push esi
  loc_00488705: 57                    push edi
  loc_00488706: 8965E8                mov var_18, esp
  loc_00488709: C745EC602F4000        mov var_14, 00402F60h
  loc_00488710: 8B4508                mov eax, arg_8
  loc_00488713: 83E001                and eax, 00000001h
  loc_00488716: 8945F0                mov var_10, eax
  loc_00488719: 8B4D08                mov ecx, arg_8
  loc_0048871C: 83E1FE                and ecx, FFFFFFFEh
  loc_0048871F: 894D08                mov arg_8, ecx
  loc_00488722: C745F400000000        mov var_C, 00000000h
  loc_00488729: 8B5508                mov edx, arg_8
  loc_0048872C: 8B02                  mov eax, [edx]
  loc_0048872E: 8B4D08                mov ecx, arg_8
  loc_00488731: 51                    push ecx
  loc_00488732: FF5004                call [eax+00000004h]
  loc_00488735: C745FC01000000        mov var_4, 00000001h
  loc_0048873C: C745FC02000000        mov var_4, 00000002h
  loc_00488743: 6A01                  push 00000001h
  loc_00488745: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_0048874B: C745FC04000000        mov var_4, 00000004h
  loc_00488752: 6828894100            push 00418928h
  loc_00488757: 8B5508                mov edx, arg_8
  loc_0048875A: 52                    push edx
  loc_0048875B: FF155C134000          call [0040135Ch] ; __vbaCastObj
  loc_00488761: 50                    push eax
  loc_00488762: 8D45D4                lea eax, var_2C
  loc_00488765: 50                    push eax
  loc_00488766: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0048876C: 8D4DD4                lea ecx, var_2C
  loc_0048876F: 51                    push ecx
  loc_00488770: E81B93FFFF            call 00481A90h
  loc_00488775: 8D4DD4                lea ecx, var_2C
  loc_00488778: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0048877E: C745FC06000000        mov var_4, 00000006h
  loc_00488785: 8D55C0                lea edx, var_40
  loc_00488788: 52                    push edx
  loc_00488789: FF158C134000          call [0040138Ch] ; rtcGetPresentDate
  loc_0048878F: BA98C84100            mov edx, 0041C898h ; "23:59:59"
  loc_00488794: 8D4DDC                lea ecx, var_24
  loc_00488797: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_0048879D: 8D45C0                lea eax, var_40
  loc_004887A0: 50                    push eax
  loc_004887A1: FF1578124000          call [00401278h] ; __vbaDateVar
  loc_004887A7: DD9D44FFFFFF          fstp real8 ptr var_BC
  loc_004887AD: 8D4DDC                lea ecx, var_24
  loc_004887B0: 51                    push ecx
  loc_004887B1: 8D9544FFFFFF          lea edx, var_BC
  loc_004887B7: 52                    push edx
  loc_004887B8: 8B4508                mov eax, arg_8
  loc_004887BB: 8B08                  mov ecx, [eax]
  loc_004887BD: 8B5508                mov edx, arg_8
  loc_004887C0: 52                    push edx
  loc_004887C1: FF9124070000          call [ecx+00000724h]
  loc_004887C7: 8D4DDC                lea ecx, var_24
  loc_004887CA: FF15A8134000          call [004013A8h] ; __vbaFreeStr
  loc_004887D0: 8D4DC0                lea ecx, var_40
  loc_004887D3: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_004887D9: C745FC08000000        mov var_4, 00000008h
  loc_004887E0: 8D854CFFFFFF          lea eax, var_B4
  loc_004887E6: 50                    push eax
  loc_004887E7: 8B4D08                mov ecx, arg_8
  loc_004887EA: 8B5148                mov edx, [ecx+00000048h]
  loc_004887ED: 8B4508                mov eax, arg_8
  loc_004887F0: 8B4848                mov ecx, [eax+00000048h]
  loc_004887F3: 8B01                  mov eax, [ecx]
  loc_004887F5: 52                    push edx
  loc_004887F6: FF5068                call [eax+00000068h]
loc_004887F9:   DBE2 fnclex
  loc_004887FB: 898540FFFFFF          mov var_C0, eax
  loc_00488801: 83BD40FFFFFF00        cmp var_C0, 00000000h
  loc_00488808: 7D23                  jge 0048882Dh
  loc_0048880A: 6A68                  push 00000068h
  loc_0048880C: 68CC9C4100            push 00419CCCh
  loc_00488811: 8B4D08                mov ecx, arg_8
  loc_00488814: 8B5148                mov edx, [ecx+00000048h]
  loc_00488817: 52                    push edx
  loc_00488818: 8B8540FFFFFF          mov eax, var_C0
  loc_0048881E: 50                    push eax
  loc_0048881F: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00488825: 898518FFFFFF          mov var_E8, eax
  loc_0048882B: EB0A                  jmp 00488837h
  loc_0048882D: C78518FFFFFF00000000  mov var_E8, 00000000h
  loc_00488837: 83BD4CFFFFFF00        cmp var_B4, 00000000h
  loc_0048883E: 0F8507010000          jnz 0048894Bh
  loc_00488844: C745FC0A000000        mov var_4, 0000000Ah
  loc_0048884B: FF1570124000          call [00401270h] ; rtcBeep
  loc_00488851: C745FC0C000000        mov var_4, 0000000Ch
  loc_00488858: C7459804000280        mov var_68, 80020004h
  loc_0048885F: C745900A000000        mov var_70, 0000000Ah
  loc_00488866: C745A804000280        mov var_58, 80020004h
  loc_0048886D: C745A00A000000        mov var_60, 0000000Ah
  loc_00488874: C78578FFFFFF10C84100  mov var_88, 0041C810h ; "Config. da Rodada"
  loc_0048887E: C78570FFFFFF08000000  mov var_90, 00000008h
  loc_00488888: 8D9570FFFFFF          lea edx, var_90
  loc_0048888E: 8D4DB0                lea ecx, var_50
  loc_00488891: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_00488897: C74588B0C84100        mov var_78, 0041C8B0h ; "Não há programação definida."
  loc_0048889E: C7458008000000        mov var_80, 00000008h
  loc_004888A5: 8D5580                lea edx, var_80
  loc_004888A8: 8D4DC0                lea ecx, var_40
  loc_004888AB: FF150C134000          call [0040130Ch] ; __vbaVarDup
  loc_004888B1: 8D4D90                lea ecx, var_70
  loc_004888B4: 51                    push ecx
  loc_004888B5: 8D55A0                lea edx, var_60
  loc_004888B8: 52                    push edx
  loc_004888B9: 8D45B0                lea eax, var_50
  loc_004888BC: 50                    push eax
  loc_004888BD: 6A30                  push 00000030h
  loc_004888BF: 8D4DC0                lea ecx, var_40
  loc_004888C2: 51                    push ecx
  loc_004888C3: FF15F4104000          call [004010F4h] ; rtcMsgBox
  loc_004888C9: 8D5590                lea edx, var_70
  loc_004888CC: 52                    push edx
  loc_004888CD: 8D45A0                lea eax, var_60
  loc_004888D0: 50                    push eax
  loc_004888D1: 8D4DB0                lea ecx, var_50
  loc_004888D4: 51                    push ecx
  loc_004888D5: 8D55C0                lea edx, var_40
  loc_004888D8: 52                    push edx
  loc_004888D9: 6A04                  push 00000004h
  loc_004888DB: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004888E1: 83C414                add esp, 00000014h
  loc_004888E4: C745FC0E000000        mov var_4, 0000000Eh
  loc_004888EB: C7458800000000        mov var_78, 00000000h
  loc_004888F2: C745800B000000        mov var_80, 0000000Bh
  loc_004888F9: B810000000            mov eax, 00000010h
  loc_004888FE: E88D3DF8FF            call 0040C690h ; __vbaChkstk
  loc_00488903: 8BC4                  mov eax, esp
  loc_00488905: 8B4D80                mov ecx, var_80
  loc_00488908: 8908                  mov [eax], ecx
  loc_0048890A: 8B5584                mov edx, var_7C
  loc_0048890D: 895004                mov [eax+00000004h], edx
  loc_00488910: 8B4D88                mov ecx, var_78
  loc_00488913: 894808                mov [eax+00000008h], ecx
  loc_00488916: 8B558C                mov edx, var_74
  loc_00488919: 89500C                mov [eax+0000000Ch], edx
  loc_0048891C: 680D000180            push 8001000Dh
  loc_00488921: 8B4508                mov eax, arg_8
  loc_00488924: 8B08                  mov ecx, [eax]
  loc_00488926: 8B5508                mov edx, arg_8
  loc_00488929: 52                    push edx
  loc_0048892A: FF910C030000          call [ecx+0000030Ch]
  loc_00488930: 50                    push eax
  loc_00488931: 8D45D4                lea eax, var_2C
  loc_00488934: 50                    push eax
  loc_00488935: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_0048893B: 50                    push eax
  loc_0048893C: FF157C134000          call [0040137Ch] ; __vbaLateIdSt
  loc_00488942: 8D4DD4                lea ecx, var_2C
  loc_00488945: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_0048894B: E9FD010000            jmp 00488B4Dh
  loc_00488950: C745FC13000000        mov var_4, 00000013h
  loc_00488957: BA08894100            mov edx, 00418908h ; "Form_Load"
  loc_0048895C: 8D4DD8                lea ecx, var_28
  loc_0048895F: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00488965: BA98844100            mov edx, 00418498h ; "frmSelecConfig"
  loc_0048896A: 8D4DDC                lea ecx, var_24
  loc_0048896D: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00488973: 8D4DD8                lea ecx, var_28
  loc_00488976: 51                    push ecx
  loc_00488977: 8D55DC                lea edx, var_24
  loc_0048897A: 52                    push edx
  loc_0048897B: E850000500            call 004D89D0h
  loc_00488980: 898530FFFFFF          mov var_D0, eax
  loc_00488986: 8D45D8                lea eax, var_28
  loc_00488989: 50                    push eax
  loc_0048898A: 8D4DDC                lea ecx, var_24
  loc_0048898D: 51                    push ecx
  loc_0048898E: 6A02                  push 00000002h
  loc_00488990: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00488996: 83C40C                add esp, 0000000Ch
  loc_00488999: 8B9530FFFFFF          mov edx, var_D0
  loc_0048899F: 899514FFFFFF          mov var_EC, edx
  loc_004889A5: 83BD14FFFFFF03        cmp var_EC, 00000003h
  loc_004889AC: 7424                  jz 004889D2h
  loc_004889AE: 83BD14FFFFFF04        cmp var_EC, 00000004h
  loc_004889B5: 0F8472010000          jz 00488B2Dh
  loc_004889BB: 83BD14FFFFFF05        cmp var_EC, 00000005h
  loc_004889C2: 0F8476010000          jz 00488B3Eh
  loc_004889C8: E980010000            jmp 00488B4Dh
  loc_004889CD: E97B010000            jmp 00488B4Dh
  loc_004889D2: C745FC15000000        mov var_4, 00000015h
  loc_004889D9: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004889DF: 50                    push eax
  loc_004889E0: 8D45D0                lea eax, var_30
  loc_004889E3: 50                    push eax
  loc_004889E4: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004889EA: 898538FFFFFF          mov var_C8, eax
  loc_004889F0: C7459804000280        mov var_68, 80020004h
  loc_004889F7: C745900A000000        mov var_70, 0000000Ah
  loc_004889FE: C745A804000280        mov var_58, 80020004h
  loc_00488A05: C745A00A000000        mov var_60, 0000000Ah
  loc_00488A0C: C745B804000280        mov var_48, 80020004h
  loc_00488A13: C745B00A000000        mov var_50, 0000000Ah
  loc_00488A1A: C745C804000280        mov var_38, 80020004h
  loc_00488A21: C745C00A000000        mov var_40, 0000000Ah
  loc_00488A28: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_00488A2E: 50                    push eax
  loc_00488A2F: 8D4DD4                lea ecx, var_2C
  loc_00488A32: 51                    push ecx
  loc_00488A33: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00488A39: 898540FFFFFF          mov var_C0, eax
  loc_00488A3F: 8D954CFFFFFF          lea edx, var_B4
  loc_00488A45: 52                    push edx
  loc_00488A46: 8B8540FFFFFF          mov eax, var_C0
  loc_00488A4C: 8B08                  mov ecx, [eax]
  loc_00488A4E: 8B9540FFFFFF          mov edx, var_C0
  loc_00488A54: 52                    push edx
  loc_00488A55: FF511C                call [ecx+0000001Ch]
loc_00488A58:   DBE2 fnclex
  loc_00488A5A: 89853CFFFFFF          mov var_C4, eax
  loc_00488A60: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_00488A67: 7D23                  jge 00488A8Ch
  loc_00488A69: 6A1C                  push 0000001Ch
  loc_00488A6B: 68D4884100            push 004188D4h
  loc_00488A70: 8B8540FFFFFF          mov eax, var_C0
  loc_00488A76: 50                    push eax
  loc_00488A77: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_00488A7D: 51                    push ecx
  loc_00488A7E: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00488A84: 898510FFFFFF          mov var_F0, eax
  loc_00488A8A: EB0A                  jmp 00488A96h
  loc_00488A8C: C78510FFFFFF00000000  mov var_F0, 00000000h
  loc_00488A96: 8D5590                lea edx, var_70
  loc_00488A99: 52                    push edx
  loc_00488A9A: 8D45A0                lea eax, var_60
  loc_00488A9D: 50                    push eax
  loc_00488A9E: 8D4DB0                lea ecx, var_50
  loc_00488AA1: 51                    push ecx
  loc_00488AA2: 8D55C0                lea edx, var_40
  loc_00488AA5: 52                    push edx
  loc_00488AA6: 8B854CFFFFFF          mov eax, var_B4
  loc_00488AAC: 50                    push eax
  loc_00488AAD: 8B8D38FFFFFF          mov ecx, var_C8
  loc_00488AB3: 8B11                  mov edx, [ecx]
  loc_00488AB5: 8B8538FFFFFF          mov eax, var_C8
  loc_00488ABB: 50                    push eax
  loc_00488ABC: FF5244                call [edx+00000044h]
loc_00488ABF:   DBE2 fnclex
  loc_00488AC1: 898534FFFFFF          mov var_CC, eax
  loc_00488AC7: 83BD34FFFFFF00        cmp var_CC, 00000000h
  loc_00488ACE: 7D23                  jge 00488AF3h
  loc_00488AD0: 6A44                  push 00000044h
  loc_00488AD2: 68D4884100            push 004188D4h
  loc_00488AD7: 8B8D38FFFFFF          mov ecx, var_C8
  loc_00488ADD: 51                    push ecx
  loc_00488ADE: 8B9534FFFFFF          mov edx, var_CC
  loc_00488AE4: 52                    push edx
  loc_00488AE5: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00488AEB: 89850CFFFFFF          mov var_F4, eax
  loc_00488AF1: EB0A                  jmp 00488AFDh
  loc_00488AF3: C7850CFFFFFF00000000  mov var_F4, 00000000h
  loc_00488AFD: 8D45D0                lea eax, var_30
  loc_00488B00: 50                    push eax
  loc_00488B01: 8D4DD4                lea ecx, var_2C
  loc_00488B04: 51                    push ecx
  loc_00488B05: 6A02                  push 00000002h
  loc_00488B07: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00488B0D: 83C40C                add esp, 0000000Ch
  loc_00488B10: 8D5590                lea edx, var_70
  loc_00488B13: 52                    push edx
  loc_00488B14: 8D45A0                lea eax, var_60
  loc_00488B17: 50                    push eax
  loc_00488B18: 8D4DB0                lea ecx, var_50
  loc_00488B1B: 51                    push ecx
  loc_00488B1C: 8D55C0                lea edx, var_40
  loc_00488B1F: 52                    push edx
  loc_00488B20: 6A04                  push 00000004h
  loc_00488B22: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00488B28: 83C414                add esp, 00000014h
  loc_00488B2B: EB20                  jmp 00488B4Dh
  loc_00488B2D: C745FC17000000        mov var_4, 00000017h
  loc_00488B34: 6AFE                  push FFFFFFFEh
  loc_00488B36: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00488B3C: EB0F                  jmp 00488B4Dh
  loc_00488B3E: C745FC19000000        mov var_4, 00000019h
  loc_00488B45: 6AFF                  push FFFFFFFFh
  loc_00488B47: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_00488B4D: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_00488B53: 9B                    fwait
  loc_00488B54: 689E8B4800            push 00488B9Eh ; "喋謈謂ࡍｑࡐ䖋诰襤" & Chr(13)
  loc_00488B59: EB42                  jmp 00488B9Dh
  loc_00488B5B: 8D45D8                lea eax, var_28
  loc_00488B5E: 50                    push eax
  loc_00488B5F: 8D4DDC                lea ecx, var_24
  loc_00488B62: 51                    push ecx
  loc_00488B63: 6A02                  push 00000002h
  loc_00488B65: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00488B6B: 83C40C                add esp, 0000000Ch
  loc_00488B6E: 8D55D0                lea edx, var_30
  loc_00488B71: 52                    push edx
  loc_00488B72: 8D45D4                lea eax, var_2C
  loc_00488B75: 50                    push eax
  loc_00488B76: 6A02                  push 00000002h
  loc_00488B78: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00488B7E: 83C40C                add esp, 0000000Ch
  loc_00488B81: 8D4D90                lea ecx, var_70
  loc_00488B84: 51                    push ecx
  loc_00488B85: 8D55A0                lea edx, var_60
  loc_00488B88: 52                    push edx
  loc_00488B89: 8D45B0                lea eax, var_50
  loc_00488B8C: 50                    push eax
  loc_00488B8D: 8D4DC0                lea ecx, var_40
  loc_00488B90: 51                    push ecx
  loc_00488B91: 6A04                  push 00000004h
  loc_00488B93: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_00488B99: 83C414                add esp, 00000014h
loc_00488B9C:   C3 ret
loc_00488B9D:   C3 ret
  loc_00488B9E: 8B5508                mov edx, arg_8
  loc_00488BA1: 8B02                  mov eax, [edx]
  loc_00488BA3: 8B4D08                mov ecx, arg_8
  loc_00488BA6: 51                    push ecx
  loc_00488BA7: FF5008                call [eax+00000008h]
  loc_00488BAA: 8B45F0                mov eax, var_10
  loc_00488BAD: 8B4DE0                mov ecx, var_20
  loc_00488BB0: 64890D00000000        mov fs:[00000000h], ecx
  loc_00488BB7: 5F                    pop edi
  loc_00488BB8: 5E                    pop esi
  loc_00488BB9: 5B                    pop ebx
  loc_00488BBA: 8BE5                  mov esp, ebp
  loc_00488BBC: 5D                    pop ebp
  loc_00488BBD: C20400                retn 0004h
End Sub

Private Sub Proc_6_3_488BC0() '488BC0
  loc_00488BC0: 55                    push ebp
  loc_00488BC1: 8BEC                  mov ebp, esp
  loc_00488BC3: 83EC18                sub esp, 00000018h
  loc_00488BC6: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_00488BCB: 64A100000000          mov eax, fs:[00000000h]
  loc_00488BD1: 50                    push eax
  loc_00488BD2: 64892500000000        mov fs:[00000000h], esp
  loc_00488BD9: B8FC000000            mov eax, 000000FCh
  loc_00488BDE: E8AD3AF8FF            call 0040C690h ; __vbaChkstk
  loc_00488BE3: 53                    push ebx
  loc_00488BE4: 56                    push esi
  loc_00488BE5: 57                    push edi
  loc_00488BE6: 8965E8                mov var_18, esp
  loc_00488BE9: C745EC48304000        mov var_14, 00403048h
  loc_00488BF0: C745F000000000        mov var_10, 00000000h
  loc_00488BF7: C745F400000000        mov var_C, 00000000h
  loc_00488BFE: C745FC01000000        mov var_4, 00000001h
  loc_00488C05: C745FC02000000        mov var_4, 00000002h
  loc_00488C0C: 6A01                  push 00000001h
  loc_00488C0E: FF15F8104000          call [004010F8h] ; __vbaOnError
  loc_00488C14: C745FC04000000        mov var_4, 00000004h
  loc_00488C1B: 68ECA64100            push 0041A6ECh
  loc_00488C20: FF15EC114000          call [004011ECh] ; __vbaNew
  loc_00488C26: 50                    push eax
  loc_00488C27: 8D45CC                lea eax, var_34
  loc_00488C2A: 50                    push eax
  loc_00488C2B: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00488C31: 50                    push eax
  loc_00488C32: 8B4D08                mov ecx, arg_8
  loc_00488C35: 83C148                add ecx, 00000048h
  loc_00488C38: 51                    push ecx
  loc_00488C39: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_00488C3F: 8D4DCC                lea ecx, var_34
  loc_00488C42: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00488C48: C745FC06000000        mov var_4, 00000006h
  loc_00488C4F: 8B5508                mov edx, arg_8
  loc_00488C52: 8B4248                mov eax, [edx+00000048h]
  loc_00488C55: 50                    push eax
  loc_00488C56: 8D8D2CFFFFFF          lea ecx, var_D4
  loc_00488C5C: 51                    push ecx
  loc_00488C5D: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_00488C63: C745FC08000000        mov var_4, 00000008h
  loc_00488C6A: 833DA8C04D0000        cmp [004DC0A8h], 00000000h
  loc_00488C71: 751C                  jnz 00488C8Fh
  loc_00488C73: 68A8C04D00            push 004DC0A8h
  loc_00488C78: 6854964100            push 00419654h
  loc_00488C7D: FF159C124000          call [0040129Ch] ; __vbaNew2
  loc_00488C83: C78510FFFFFFA8C04D00  mov var_F0, 004DC0A8h
  loc_00488C8D: EB0A                  jmp 00488C99h
  loc_00488C8F: C78510FFFFFFA8C04D00  mov var_F0, 004DC0A8h
  loc_00488C99: 8B9510FFFFFF          mov edx, var_F0
  loc_00488C9F: 8B02                  mov eax, [edx]
  loc_00488CA1: 89857CFFFFFF          mov var_84, eax
  loc_00488CA7: C78574FFFFFF09000000  mov var_8C, 00000009h
  loc_00488CB1: B810000000            mov eax, 00000010h
  loc_00488CB6: E8D539F8FF            call 0040C690h ; __vbaChkstk
  loc_00488CBB: 8BCC                  mov ecx, esp
  loc_00488CBD: 8B9574FFFFFF          mov edx, var_8C
  loc_00488CC3: 8911                  mov [ecx], edx
  loc_00488CC5: 8B8578FFFFFF          mov eax, var_88
  loc_00488CCB: 894104                mov [ecx+00000004h], eax
  loc_00488CCE: 8B957CFFFFFF          mov edx, var_84
  loc_00488CD4: 895108                mov [ecx+00000008h], edx
  loc_00488CD7: 8B4580                mov eax, var_80
  loc_00488CDA: 89410C                mov [ecx+0000000Ch], eax
  loc_00488CDD: 8B8D2CFFFFFF          mov ecx, var_D4
  loc_00488CE3: 8B11                  mov edx, [ecx]
  loc_00488CE5: 8B852CFFFFFF          mov eax, var_D4
  loc_00488CEB: 50                    push eax
  loc_00488CEC: FF522C                call [edx+0000002Ch]
loc_00488CEF:   DBE2 fnclex
  loc_00488CF1: 89853CFFFFFF          mov var_C4, eax
  loc_00488CF7: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_00488CFE: 7D23                  jge 00488D23h
  loc_00488D00: 6A2C                  push 0000002Ch
  loc_00488D02: 68CC9C4100            push 00419CCCh
  loc_00488D07: 8B8D2CFFFFFF          mov ecx, var_D4
  loc_00488D0D: 51                    push ecx
  loc_00488D0E: 8B953CFFFFFF          mov edx, var_C4
  loc_00488D14: 52                    push edx
  loc_00488D15: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00488D1B: 89850CFFFFFF          mov var_F4, eax
  loc_00488D21: EB0A                  jmp 00488D2Dh
  loc_00488D23: C7850CFFFFFF00000000  mov var_F4, 00000000h
  loc_00488D2D: C745FC0A000000        mov var_4, 0000000Ah
  loc_00488D34: 6A03                  push 00000003h
  loc_00488D36: 8B852CFFFFFF          mov eax, var_D4
  loc_00488D3C: 8B08                  mov ecx, [eax]
  loc_00488D3E: 8B952CFFFFFF          mov edx, var_D4
  loc_00488D44: 52                    push edx
  loc_00488D45: FF91F0000000          call [ecx+000000F0h]
loc_00488D4B:   DBE2 fnclex
  loc_00488D4D: 89853CFFFFFF          mov var_C4, eax
  loc_00488D53: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_00488D5A: 7D26                  jge 00488D82h
  loc_00488D5C: 68F0000000            push 000000F0h
  loc_00488D61: 68CC9C4100            push 00419CCCh
  loc_00488D66: 8B852CFFFFFF          mov eax, var_D4
  loc_00488D6C: 50                    push eax
  loc_00488D6D: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_00488D73: 51                    push ecx
  loc_00488D74: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00488D7A: 898508FFFFFF          mov var_F8, eax
  loc_00488D80: EB0A                  jmp 00488D8Ch
  loc_00488D82: C78508FFFFFF00000000  mov var_F8, 00000000h
  loc_00488D8C: C745FC0C000000        mov var_4, 0000000Ch
  loc_00488D93: 6A01                  push 00000001h
  loc_00488D95: 8B952CFFFFFF          mov edx, var_D4
  loc_00488D9B: 8B02                  mov eax, [edx]
  loc_00488D9D: 8B8D2CFFFFFF          mov ecx, var_D4
  loc_00488DA3: 51                    push ecx
  loc_00488DA4: FF504C                call [eax+0000004Ch]
loc_00488DA7:   DBE2 fnclex
  loc_00488DA9: 89853CFFFFFF          mov var_C4, eax
  loc_00488DAF: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_00488DB6: 7D23                  jge 00488DDBh
  loc_00488DB8: 6A4C                  push 0000004Ch
  loc_00488DBA: 68CC9C4100            push 00419CCCh
  loc_00488DBF: 8B952CFFFFFF          mov edx, var_D4
  loc_00488DC5: 52                    push edx
  loc_00488DC6: 8B853CFFFFFF          mov eax, var_C4
  loc_00488DCC: 50                    push eax
  loc_00488DCD: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00488DD3: 898504FFFFFF          mov var_FC, eax
  loc_00488DD9: EB0A                  jmp 00488DE5h
  loc_00488DDB: C78504FFFFFF00000000  mov var_FC, 00000000h
  loc_00488DE5: C745FC0E000000        mov var_4, 0000000Eh
  loc_00488DEC: 6A04                  push 00000004h
  loc_00488DEE: 8B8D2CFFFFFF          mov ecx, var_D4
  loc_00488DF4: 8B11                  mov edx, [ecx]
  loc_00488DF6: 8B852CFFFFFF          mov eax, var_D4
  loc_00488DFC: 50                    push eax
  loc_00488DFD: FF525C                call [edx+0000005Ch]
loc_00488E00:   DBE2 fnclex
  loc_00488E02: 89853CFFFFFF          mov var_C4, eax
  loc_00488E08: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_00488E0F: 7D23                  jge 00488E34h
  loc_00488E11: 6A5C                  push 0000005Ch
  loc_00488E13: 68CC9C4100            push 00419CCCh
  loc_00488E18: 8B8D2CFFFFFF          mov ecx, var_D4
  loc_00488E1E: 51                    push ecx
  loc_00488E1F: 8B953CFFFFFF          mov edx, var_C4
  loc_00488E25: 52                    push edx
  loc_00488E26: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00488E2C: 898500FFFFFF          mov var_100, eax
  loc_00488E32: EB0A                  jmp 00488E3Eh
  loc_00488E34: C78500FFFFFF00000000  mov var_100, 00000000h
  loc_00488E3E: C745FC10000000        mov var_4, 00000010h
  loc_00488E45: 8B450C                mov eax, arg_C
  loc_00488E48: 8B08                  mov ecx, [eax]
  loc_00488E4A: 898D6CFFFFFF          mov var_94, ecx
  loc_00488E50: 8B5004                mov edx, [eax+00000004h]
  loc_00488E53: 899570FFFFFF          mov var_90, edx
  loc_00488E59: C78564FFFFFF07800000  mov var_9C, 00008007h
  loc_00488E63: C78574FFFFFF00000000  mov var_8C, 00000000h
  loc_00488E6D: 8D8564FFFFFF          lea eax, var_9C
  loc_00488E73: 50                    push eax
  loc_00488E74: 8D8D74FFFFFF          lea ecx, var_8C
  loc_00488E7A: 51                    push ecx
  loc_00488E7B: FF1598114000          call [00401198h] ; __vbaVarTstEq
  loc_00488E81: 0FBFD0                movsx edx, ax
  loc_00488E84: 85D2                  test edx, edx
  loc_00488E86: 7461                  jz 00488EE9h
  loc_00488E88: C745FC12000000        mov var_4, 00000012h
  loc_00488E8F: 680CC94100            push 0041C90Ch ; "Select Top 0 * From Programacao"
  loc_00488E94: 8B852CFFFFFF          mov eax, var_D4
  loc_00488E9A: 8B08                  mov ecx, [eax]
  loc_00488E9C: 8B952CFFFFFF          mov edx, var_D4
  loc_00488EA2: 52                    push edx
  loc_00488EA3: FF5170                call [ecx+00000070h]
loc_00488EA6:   DBE2 fnclex
  loc_00488EA8: 89853CFFFFFF          mov var_C4, eax
  loc_00488EAE: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_00488EB5: 7D23                  jge 00488EDAh
  loc_00488EB7: 6A70                  push 00000070h
  loc_00488EB9: 68CC9C4100            push 00419CCCh
  loc_00488EBE: 8B852CFFFFFF          mov eax, var_D4
  loc_00488EC4: 50                    push eax
  loc_00488EC5: 8B8D3CFFFFFF          mov ecx, var_C4
  loc_00488ECB: 51                    push ecx
  loc_00488ECC: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00488ED2: 8985FCFEFFFF          mov var_104, eax
  loc_00488ED8: EB0A                  jmp 00488EE4h
  loc_00488EDA: C785FCFEFFFF00000000  mov var_104, 00000000h
  loc_00488EE4: E929010000            jmp 00489012h
  loc_00488EE9: C745FC16000000        mov var_4, 00000016h
  loc_00488EF0: 6A00                  push 00000000h
  loc_00488EF2: 6A00                  push 00000000h
  loc_00488EF4: 6A01                  push 00000001h
  loc_00488EF6: 6A00                  push 00000000h
  loc_00488EF8: 8D5584                lea edx, var_7C
  loc_00488EFB: 52                    push edx
  loc_00488EFC: 6A10                  push 00000010h
  loc_00488EFE: 6880080000            push 00000880h
  loc_00488F03: FF15E0114000          call [004011E0h] ; __vbaRedim
  loc_00488F09: 83C41C                add esp, 0000001Ch
  loc_00488F0C: 8B450C                mov eax, arg_C
  loc_00488F0F: 89857CFFFFFF          mov var_84, eax
  loc_00488F15: C78574FFFFFF07400000  mov var_8C, 00004007h
  loc_00488F1F: 8D9574FFFFFF          lea edx, var_8C
  loc_00488F25: 8B4D84                mov ecx, var_7C
  loc_00488F28: 33C0                  xor eax, eax
  loc_00488F2A: 2B4114                sub eax, [ecx+00000014h]
  loc_00488F2D: C1E004                shl eax, 04h
  loc_00488F30: 8B4D84                mov ecx, var_7C
  loc_00488F33: 8B490C                mov ecx, [ecx+0000000Ch]
  loc_00488F36: 03C8                  add ecx, eax
  loc_00488F38: FF1568114000          call [00401168h] ; __vbaVarZero
  loc_00488F3E: 8D5584                lea edx, var_7C
  loc_00488F41: 52                    push edx
  loc_00488F42: E8495A0200            call 004AE990h
  loc_00488F47: 8BD0                  mov edx, eax
  loc_00488F49: 8D4DDC                lea ecx, var_24
  loc_00488F4C: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_00488F52: 8D4584                lea eax, var_7C
  loc_00488F55: 50                    push eax
  loc_00488F56: 6A00                  push 00000000h
  loc_00488F58: FF1554114000          call [00401154h] ; __vbaErase
  loc_00488F5E: 6850C94100            push 0041C950h ; "Select * From Programacao "
  loc_00488F63: 688CC94100            push 0041C98Ch ; "Where Data >= "
  loc_00488F68: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_00488F6E: 8BD0                  mov edx, eax
  loc_00488F70: 8D4DD8                lea ecx, var_28
  loc_00488F73: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_00488F79: 50                    push eax
  loc_00488F7A: 8B4DDC                mov ecx, var_24
  loc_00488F7D: 51                    push ecx
  loc_00488F7E: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_00488F84: 8BD0                  mov edx, eax
  loc_00488F86: 8D4DD4                lea ecx, var_2C
  loc_00488F89: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_00488F8F: 50                    push eax
  loc_00488F90: 68B0C94100            push 0041C9B0h ; " Order By Data"
  loc_00488F95: FF1584104000          call [00401084h] ; __vbaStrCat
  loc_00488F9B: 8BD0                  mov edx, eax
  loc_00488F9D: 8D4DD0                lea ecx, var_30
  loc_00488FA0: FF1558134000          call [00401358h] ; __vbaStrMove
  loc_00488FA6: 50                    push eax
  loc_00488FA7: 8B952CFFFFFF          mov edx, var_D4
  loc_00488FAD: 8B02                  mov eax, [edx]
  loc_00488FAF: 8B8D2CFFFFFF          mov ecx, var_D4
  loc_00488FB5: 51                    push ecx
  loc_00488FB6: FF5070                call [eax+00000070h]
loc_00488FB9:   DBE2 fnclex
  loc_00488FBB: 89853CFFFFFF          mov var_C4, eax
  loc_00488FC1: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_00488FC8: 7D23                  jge 00488FEDh
  loc_00488FCA: 6A70                  push 00000070h
  loc_00488FCC: 68CC9C4100            push 00419CCCh
  loc_00488FD1: 8B952CFFFFFF          mov edx, var_D4
  loc_00488FD7: 52                    push edx
  loc_00488FD8: 8B853CFFFFFF          mov eax, var_C4
  loc_00488FDE: 50                    push eax
  loc_00488FDF: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00488FE5: 8985F8FEFFFF          mov var_108, eax
  loc_00488FEB: EB0A                  jmp 00488FF7h
  loc_00488FED: C785F8FEFFFF00000000  mov var_108, 00000000h
  loc_00488FF7: 8D4DD0                lea ecx, var_30
  loc_00488FFA: 51                    push ecx
  loc_00488FFB: 8D55D4                lea edx, var_2C
  loc_00488FFE: 52                    push edx
  loc_00488FFF: 8D45DC                lea eax, var_24
  loc_00489002: 50                    push eax
  loc_00489003: 8D4DD8                lea ecx, var_28
  loc_00489006: 51                    push ecx
  loc_00489007: 6A04                  push 00000004h
  loc_00489009: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_0048900F: 83C414                add esp, 00000014h
  loc_00489012: C745FC1A000000        mov var_4, 0000001Ah
  loc_00489019: C7856CFFFFFF04000280  mov var_94, 80020004h
  loc_00489023: C78564FFFFFF0A000000  mov var_9C, 0000000Ah
  loc_0048902D: C7857CFFFFFF04000280  mov var_84, 80020004h
  loc_00489037: C78574FFFFFF0A000000  mov var_8C, 0000000Ah
  loc_00489041: 6AFF                  push FFFFFFFFh
  loc_00489043: 6AFF                  push FFFFFFFFh
  loc_00489045: 6AFF                  push FFFFFFFFh
  loc_00489047: B810000000            mov eax, 00000010h
  loc_0048904C: E83F36F8FF            call 0040C690h ; __vbaChkstk
  loc_00489051: 8BD4                  mov edx, esp
  loc_00489053: 8B8564FFFFFF          mov eax, var_9C
  loc_00489059: 8902                  mov [edx], eax
  loc_0048905B: 8B8D68FFFFFF          mov ecx, var_98
  loc_00489061: 894A04                mov [edx+00000004h], ecx
  loc_00489064: 8B856CFFFFFF          mov eax, var_94
  loc_0048906A: 894208                mov [edx+00000008h], eax
  loc_0048906D: 8B8D70FFFFFF          mov ecx, var_90
  loc_00489073: 894A0C                mov [edx+0000000Ch], ecx
  loc_00489076: B810000000            mov eax, 00000010h
  loc_0048907B: E81036F8FF            call 0040C690h ; __vbaChkstk
  loc_00489080: 8BD4                  mov edx, esp
  loc_00489082: 8B8574FFFFFF          mov eax, var_8C
  loc_00489088: 8902                  mov [edx], eax
  loc_0048908A: 8B8D78FFFFFF          mov ecx, var_88
  loc_00489090: 894A04                mov [edx+00000004h], ecx
  loc_00489093: 8B857CFFFFFF          mov eax, var_84
  loc_00489099: 894208                mov [edx+00000008h], eax
  loc_0048909C: 8B4D80                mov ecx, var_80
  loc_0048909F: 894A0C                mov [edx+0000000Ch], ecx
  loc_004890A2: 8B952CFFFFFF          mov edx, var_D4
  loc_004890A8: 8B02                  mov eax, [edx]
  loc_004890AA: 8B8D2CFFFFFF          mov ecx, var_D4
  loc_004890B0: 51                    push ecx
  loc_004890B1: FF90A0000000          call [eax+000000A0h]
loc_004890B7:   DBE2 fnclex
  loc_004890B9: 89853CFFFFFF          mov var_C4, eax
  loc_004890BF: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_004890C6: 7D26                  jge 004890EEh
  loc_004890C8: 68A0000000            push 000000A0h
  loc_004890CD: 68CC9C4100            push 00419CCCh
  loc_004890D2: 8B952CFFFFFF          mov edx, var_D4
  loc_004890D8: 52                    push edx
  loc_004890D9: 8B853CFFFFFF          mov eax, var_C4
  loc_004890DF: 50                    push eax
  loc_004890E0: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004890E6: 8985F4FEFFFF          mov var_10C, eax
  loc_004890EC: EB0A                  jmp 004890F8h
  loc_004890EE: C785F4FEFFFF00000000  mov var_10C, 00000000h
  loc_004890F8: C745FC1C000000        mov var_4, 0000001Ch
  loc_004890FF: C745C000000000        mov var_40, 00000000h
  loc_00489106: C745B809000000        mov var_48, 00000009h
  loc_0048910D: B810000000            mov eax, 00000010h
  loc_00489112: E87935F8FF            call 0040C690h ; __vbaChkstk
  loc_00489117: 8BCC                  mov ecx, esp
  loc_00489119: 8B55B8                mov edx, var_48
  loc_0048911C: 8911                  mov [ecx], edx
  loc_0048911E: 8B45BC                mov eax, var_44
  loc_00489121: 894104                mov [ecx+00000004h], eax
  loc_00489124: 8B55C0                mov edx, var_40
  loc_00489127: 895108                mov [ecx+00000008h], edx
  loc_0048912A: 8B45C4                mov eax, var_3C
  loc_0048912D: 89410C                mov [ecx+0000000Ch], eax
  loc_00489130: 8B8D2CFFFFFF          mov ecx, var_D4
  loc_00489136: 8B11                  mov edx, [ecx]
  loc_00489138: 8B852CFFFFFF          mov eax, var_D4
  loc_0048913E: 50                    push eax
  loc_0048913F: FF522C                call [edx+0000002Ch]
loc_00489142:   DBE2 fnclex
  loc_00489144: 89853CFFFFFF          mov var_C4, eax
  loc_0048914A: 83BD3CFFFFFF00        cmp var_C4, 00000000h
  loc_00489151: 7D23                  jge 00489176h
  loc_00489153: 6A2C                  push 0000002Ch
  loc_00489155: 68CC9C4100            push 00419CCCh
  loc_0048915A: 8B8D2CFFFFFF          mov ecx, var_D4
  loc_00489160: 51                    push ecx
  loc_00489161: 8B953CFFFFFF          mov edx, var_C4
  loc_00489167: 52                    push edx
  loc_00489168: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_0048916E: 8985F0FEFFFF          mov var_110, eax
  loc_00489174: EB0A                  jmp 00489180h
  loc_00489176: C785F0FEFFFF00000000  mov var_110, 00000000h
  loc_00489180: 8D4DB8                lea ecx, var_48
  loc_00489183: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00489189: C745FC1E000000        mov var_4, 0000001Eh
  loc_00489190: 6A00                  push 00000000h
  loc_00489192: 8D852CFFFFFF          lea eax, var_D4
  loc_00489198: 50                    push eax
  loc_00489199: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_0048919F: C745FC20000000        mov var_4, 00000020h
  loc_004891A6: 8B4D08                mov ecx, arg_8
  loc_004891A9: 8B5148                mov edx, [ecx+00000048h]
  loc_004891AC: 89957CFFFFFF          mov var_84, edx
  loc_004891B2: C78574FFFFFF09000000  mov var_8C, 00000009h
  loc_004891BC: B810000000            mov eax, 00000010h
  loc_004891C1: E8CA34F8FF            call 0040C690h ; __vbaChkstk
  loc_004891C6: 8BC4                  mov eax, esp
  loc_004891C8: 8B8D74FFFFFF          mov ecx, var_8C
  loc_004891CE: 8908                  mov [eax], ecx
  loc_004891D0: 8B9578FFFFFF          mov edx, var_88
  loc_004891D6: 895004                mov [eax+00000004h], edx
  loc_004891D9: 8B8D7CFFFFFF          mov ecx, var_84
  loc_004891DF: 894808                mov [eax+00000008h], ecx
  loc_004891E2: 8B5580                mov edx, var_80
  loc_004891E5: 89500C                mov [eax+0000000Ch], edx
  loc_004891E8: 6A00                  push 00000000h
  loc_004891EA: 6A09                  push 00000009h
  loc_004891EC: 8B4508                mov eax, arg_8
  loc_004891EF: 8B08                  mov ecx, [eax]
  loc_004891F1: 8B5508                mov edx, arg_8
  loc_004891F4: 52                    push edx
  loc_004891F5: FF9104030000          call [ecx+00000304h]
  loc_004891FB: 50                    push eax
  loc_004891FC: 8D45CC                lea eax, var_34
  loc_004891FF: 50                    push eax
  loc_00489200: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00489206: 50                    push eax
  loc_00489207: FF154C124000          call [0040124Ch] ; __vbaLateIdStAd
  loc_0048920D: 83C41C                add esp, 0000001Ch
  loc_00489210: 8D4DCC                lea ecx, var_34
  loc_00489213: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00489219: E9FD010000            jmp 0048941Bh
  loc_0048921E: C745FC23000000        mov var_4, 00000023h
  loc_00489225: BAF0C84100            mov edx, 0041C8F0h ; "Abre_rsGrid"
  loc_0048922A: 8D4DD8                lea ecx, var_28
  loc_0048922D: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00489233: BA98844100            mov edx, 00418498h ; "frmSelecConfig"
  loc_00489238: 8D4DDC                lea ecx, var_24
  loc_0048923B: FF15B8124000          call [004012B8h] ; __vbaStrCopy
  loc_00489241: 8D4DD8                lea ecx, var_28
  loc_00489244: 51                    push ecx
  loc_00489245: 8D55DC                lea edx, var_24
  loc_00489248: 52                    push edx
  loc_00489249: E882F70400            call 004D89D0h
  loc_0048924E: 898528FFFFFF          mov var_D8, eax
  loc_00489254: 8D45D8                lea eax, var_28
  loc_00489257: 50                    push eax
  loc_00489258: 8D4DDC                lea ecx, var_24
  loc_0048925B: 51                    push ecx
  loc_0048925C: 6A02                  push 00000002h
  loc_0048925E: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00489264: 83C40C                add esp, 0000000Ch
  loc_00489267: 8B9528FFFFFF          mov edx, var_D8
  loc_0048926D: 8995ECFEFFFF          mov var_114, edx
  loc_00489273: 83BDECFEFFFF03        cmp var_114, 00000003h
  loc_0048927A: 7424                  jz 004892A0h
  loc_0048927C: 83BDECFEFFFF04        cmp var_114, 00000004h
  loc_00489283: 0F8472010000          jz 004893FBh
  loc_00489289: 83BDECFEFFFF05        cmp var_114, 00000005h
  loc_00489290: 0F8476010000          jz 0048940Ch
  loc_00489296: E980010000            jmp 0048941Bh
  loc_0048929B: E97B010000            jmp 0048941Bh
  loc_004892A0: C745FC25000000        mov var_4, 00000025h
  loc_004892A7: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004892AD: 50                    push eax
  loc_004892AE: 8D45C8                lea eax, var_38
  loc_004892B1: 50                    push eax
  loc_004892B2: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_004892B8: 898534FFFFFF          mov var_CC, eax
  loc_004892BE: C7459004000280        mov var_70, 80020004h
  loc_004892C5: C745880A000000        mov var_78, 0000000Ah
  loc_004892CC: C745A004000280        mov var_60, 80020004h
  loc_004892D3: C745980A000000        mov var_68, 0000000Ah
  loc_004892DA: C745B004000280        mov var_50, 80020004h
  loc_004892E1: C745A80A000000        mov var_58, 0000000Ah
  loc_004892E8: C745C004000280        mov var_40, 80020004h
  loc_004892EF: C745B80A000000        mov var_48, 0000000Ah
  loc_004892F6: FF15DC124000          call [004012DCh] ; rtcErrObj
  loc_004892FC: 50                    push eax
  loc_004892FD: 8D4DCC                lea ecx, var_34
  loc_00489300: 51                    push ecx
  loc_00489301: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00489307: 89853CFFFFFF          mov var_C4, eax
  loc_0048930D: 8D9540FFFFFF          lea edx, var_C0
  loc_00489313: 52                    push edx
  loc_00489314: 8B853CFFFFFF          mov eax, var_C4
  loc_0048931A: 8B08                  mov ecx, [eax]
  loc_0048931C: 8B953CFFFFFF          mov edx, var_C4
  loc_00489322: 52                    push edx
  loc_00489323: FF511C                call [ecx+0000001Ch]
loc_00489326:   DBE2 fnclex
  loc_00489328: 898538FFFFFF          mov var_C8, eax
  loc_0048932E: 83BD38FFFFFF00        cmp var_C8, 00000000h
  loc_00489335: 7D23                  jge 0048935Ah
  loc_00489337: 6A1C                  push 0000001Ch
  loc_00489339: 68D4884100            push 004188D4h
  loc_0048933E: 8B853CFFFFFF          mov eax, var_C4
  loc_00489344: 50                    push eax
  loc_00489345: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0048934B: 51                    push ecx
  loc_0048934C: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_00489352: 8985E8FEFFFF          mov var_118, eax
  loc_00489358: EB0A                  jmp 00489364h
  loc_0048935A: C785E8FEFFFF00000000  mov var_118, 00000000h
  loc_00489364: 8D5588                lea edx, var_78
  loc_00489367: 52                    push edx
  loc_00489368: 8D4598                lea eax, var_68
  loc_0048936B: 50                    push eax
  loc_0048936C: 8D4DA8                lea ecx, var_58
  loc_0048936F: 51                    push ecx
  loc_00489370: 8D55B8                lea edx, var_48
  loc_00489373: 52                    push edx
  loc_00489374: 8B8540FFFFFF          mov eax, var_C0
  loc_0048937A: 50                    push eax
  loc_0048937B: 8B8D34FFFFFF          mov ecx, var_CC
  loc_00489381: 8B11                  mov edx, [ecx]
  loc_00489383: 8B8534FFFFFF          mov eax, var_CC
  loc_00489389: 50                    push eax
  loc_0048938A: FF5244                call [edx+00000044h]
loc_0048938D:   DBE2 fnclex
  loc_0048938F: 898530FFFFFF          mov var_D0, eax
  loc_00489395: 83BD30FFFFFF00        cmp var_D0, 00000000h
  loc_0048939C: 7D23                  jge 004893C1h
  loc_0048939E: 6A44                  push 00000044h
  loc_004893A0: 68D4884100            push 004188D4h
  loc_004893A5: 8B8D34FFFFFF          mov ecx, var_CC
  loc_004893AB: 51                    push ecx
  loc_004893AC: 8B9530FFFFFF          mov edx, var_D0
  loc_004893B2: 52                    push edx
  loc_004893B3: FF15A8104000          call [004010A8h] ; __vbaHresultCheckObj
  loc_004893B9: 8985E4FEFFFF          mov var_11C, eax
  loc_004893BF: EB0A                  jmp 004893CBh
  loc_004893C1: C785E4FEFFFF00000000  mov var_11C, 00000000h
  loc_004893CB: 8D45C8                lea eax, var_38
  loc_004893CE: 50                    push eax
  loc_004893CF: 8D4DCC                lea ecx, var_34
  loc_004893D2: 51                    push ecx
  loc_004893D3: 6A02                  push 00000002h
  loc_004893D5: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_004893DB: 83C40C                add esp, 0000000Ch
  loc_004893DE: 8D5588                lea edx, var_78
  loc_004893E1: 52                    push edx
  loc_004893E2: 8D4598                lea eax, var_68
  loc_004893E5: 50                    push eax
  loc_004893E6: 8D4DA8                lea ecx, var_58
  loc_004893E9: 51                    push ecx
  loc_004893EA: 8D55B8                lea edx, var_48
  loc_004893ED: 52                    push edx
  loc_004893EE: 6A04                  push 00000004h
  loc_004893F0: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_004893F6: 83C414                add esp, 00000014h
  loc_004893F9: EB20                  jmp 0048941Bh
  loc_004893FB: C745FC27000000        mov var_4, 00000027h
  loc_00489402: 6AFE                  push FFFFFFFEh
  loc_00489404: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0048940A: EB0F                  jmp 0048941Bh
  loc_0048940C: C745FC29000000        mov var_4, 00000029h
  loc_00489413: 6AFF                  push FFFFFFFFh
  loc_00489415: FF157C104000          call [0040107Ch] ; __vbaResume
  loc_0048941B: FF15E0104000          call [004010E0h] ; __vbaExitProc
  loc_00489421: 9B                    fwait
  loc_00489422: 688C944800            push 0048948Ch ; "쀳䶋擠ඉ"
  loc_00489427: EB56                  jmp 0048947Fh
  loc_00489429: 8D45D0                lea eax, var_30
  loc_0048942C: 50                    push eax
  loc_0048942D: 8D4DD4                lea ecx, var_2C
  loc_00489430: 51                    push ecx
  loc_00489431: 8D55D8                lea edx, var_28
  loc_00489434: 52                    push edx
  loc_00489435: 8D45DC                lea eax, var_24
  loc_00489438: 50                    push eax
  loc_00489439: 6A04                  push 00000004h
  loc_0048943B: FF15C8124000          call [004012C8h] ; __vbaFreeStrList
  loc_00489441: 83C414                add esp, 00000014h
  loc_00489444: 8D4DC8                lea ecx, var_38
  loc_00489447: 51                    push ecx
  loc_00489448: 8D55CC                lea edx, var_34
  loc_0048944B: 52                    push edx
  loc_0048944C: 6A02                  push 00000002h
  loc_0048944E: FF1558104000          call [00401058h] ; __vbaFreeObjList
  loc_00489454: 83C40C                add esp, 0000000Ch
  loc_00489457: 8D4588                lea eax, var_78
  loc_0048945A: 50                    push eax
  loc_0048945B: 8D4D98                lea ecx, var_68
  loc_0048945E: 51                    push ecx
  loc_0048945F: 8D55A8                lea edx, var_58
  loc_00489462: 52                    push edx
  loc_00489463: 8D45B8                lea eax, var_48
  loc_00489466: 50                    push eax
  loc_00489467: 6A04                  push 00000004h
  loc_00489469: FF154C104000          call [0040104Ch] ; __vbaFreeVarList
  loc_0048946F: 83C414                add esp, 00000014h
  loc_00489472: 8D4D84                lea ecx, var_7C
  loc_00489475: 51                    push ecx
  loc_00489476: 6A00                  push 00000000h
  loc_00489478: FF15C4104000          call [004010C4h] ; __vbaAryDestruct
loc_0048947E:   C3 ret
  loc_0048947F: 8D8D2CFFFFFF          lea ecx, var_D4
  loc_00489485: FF15AC134000          call [004013ACh] ; __vbaFreeObj
loc_0048948B:   C3 ret
  loc_0048948C: 33C0                  xor eax, eax
  loc_0048948E: 8B4DE0                mov ecx, var_20
  loc_00489491: 64890D00000000        mov fs:[00000000h], ecx
  loc_00489498: 5F                    pop edi
  loc_00489499: 5E                    pop esi
  loc_0048949A: 5B                    pop ebx
  loc_0048949B: 8BE5                  mov esp, ebp
  loc_0048949D: 5D                    pop ebp
  loc_0048949E: C20C00                retn 000Ch
End Sub

Private Sub Proc_6_4_4894B0() '4894B0
  loc_004894B0: 55                    push ebp
  loc_004894B1: 8BEC                  mov ebp, esp
  loc_004894B3: 83EC08                sub esp, 00000008h
  loc_004894B6: 6896C64000            push 0040C696h ; __vbaExceptHandler
  loc_004894BB: 64A100000000          mov eax, fs:[00000000h]
  loc_004894C1: 50                    push eax
  loc_004894C2: 64892500000000        mov fs:[00000000h], esp
  loc_004894C9: 81ECC4000000          sub esp, 000000C4h
  loc_004894CF: 53                    push ebx
  loc_004894D0: 56                    push esi
  loc_004894D1: 57                    push edi
  loc_004894D2: 8965F8                mov var_8, esp
  loc_004894D5: C745FC90314000        mov var_4, 00403190h
  loc_004894DC: 33F6                  xor esi, esi
  loc_004894DE: 8D45D8                lea eax, var_28
  loc_004894E1: 56                    push esi
  loc_004894E2: 6A09                  push 00000009h
  loc_004894E4: 6A01                  push 00000001h
  loc_004894E6: 56                    push esi
  loc_004894E7: 50                    push eax
  loc_004894E8: 6A10                  push 00000010h
  loc_004894EA: 6880080000            push 00000880h
  loc_004894EF: 8975EC                mov var_14, esi
  loc_004894F2: 8975DC                mov var_24, esi
  loc_004894F5: 8975D8                mov var_28, esi
  loc_004894F8: 8975C8                mov var_38, esi
  loc_004894FB: 8975B8                mov var_48, esi
  loc_004894FE: 8975A8                mov var_58, esi
  loc_00489501: 897598                mov var_68, esi
  loc_00489504: 897588                mov var_78, esi
  loc_00489507: 89B578FFFFFF          mov var_88, esi
  loc_0048950D: 89B568FFFFFF          mov var_98, esi
  loc_00489513: 89B558FFFFFF          mov var_A8, esi
  loc_00489519: 89B548FFFFFF          mov var_B8, esi
  loc_0048951F: 89B538FFFFFF          mov var_C8, esi
  loc_00489525: FF15E0114000          call [004011E0h] ; __vbaRedim
  loc_0048952B: 8B45D8                mov eax, var_28
  loc_0048952E: C745D0D4C94100        mov var_30, 0041C9D4h ; "rsGrid"
  loc_00489535: C745C808000000        mov var_38, 00000008h
  loc_0048953C: 83C41C                add esp, 0000001Ch
  loc_0048953F: 8B4814                mov ecx, [eax+00000014h]
  loc_00489542: 8D55C8                lea edx, var_38
  loc_00489545: C1E104                shl ecx, 04h
  loc_00489548: 8BF9                  mov edi, ecx
  loc_0048954A: 8B480C                mov ecx, [eax+0000000Ch]
  loc_0048954D: 2BCF                  sub ecx, edi
  loc_0048954F: 8B3D30134000          mov edi, [00401330h] ; __vbaVarCopy
  loc_00489555: FFD7                  call edi
  loc_00489557: 8B5D08                mov ebx, arg_8
  loc_0048955A: 8B5348                mov edx, [ebx+00000048h]
  loc_0048955D: 8D4348                lea eax, [ebx+00000048h]
  loc_00489560: 898530FFFFFF          mov var_D0, eax
  loc_00489566: 8D45EC                lea eax, var_14
  loc_00489569: 52                    push edx
  loc_0048956A: 50                    push eax
  loc_0048956B: FF1508114000          call [00401108h] ; __vbaObjSetAddref
  loc_00489571: 8B45D8                mov eax, var_28
  loc_00489574: 8D4DEC                lea ecx, var_14
  loc_00489577: 894DC0                mov var_40, ecx
  loc_0048957A: C745B809400000        mov var_48, 00004009h
  loc_00489581: 8B4814                mov ecx, [eax+00000014h]
  loc_00489584: 8D55B8                lea edx, var_48
  loc_00489587: C1E104                shl ecx, 04h
  loc_0048958A: 898D2CFFFFFF          mov var_D4, ecx
  loc_00489590: 8B480C                mov ecx, [eax+0000000Ch]
  loc_00489593: 8B852CFFFFFF          mov eax, var_D4
  loc_00489599: 2BC8                  sub ecx, eax
  loc_0048959B: 83C110                add ecx, 00000010h
  loc_0048959E: FF1568114000          call [00401168h] ; __vbaVarZero
  loc_004895A4: 8B45D8                mov eax, var_28
  loc_004895A7: B902000000            mov ecx, 00000002h
  loc_004895AC: C745B0E8C94100        mov var_50, 0041C9E8h ; "Fl_Cancelou"
  loc_004895B3: C745A808000000        mov var_58, 00000008h
  loc_004895BA: 2B4814                sub ecx, [eax+00000014h]
  loc_004895BD: 8D55A8                lea edx, var_58
  loc_004895C0: C1E104                shl ecx, 04h
  loc_004895C3: 03480C                add ecx, [eax+0000000Ch]
  loc_004895C6: FFD7                  call edi
  loc_004895C8: 8B45D8                mov eax, var_28
  loc_004895CB: 8D4B34                lea ecx, [ebx+00000034h]
  loc_004895CE: 894DA0                mov var_60, ecx
  loc_004895D1: B903000000            mov ecx, 00000003h
  loc_004895D6: C745980B400000        mov var_68, 0000400Bh
  loc_004895DD: 2B4814                sub ecx, [eax+00000014h]
  loc_004895E0: 8D5598                lea edx, var_68
  loc_004895E3: C1E104                shl ecx, 04h
  loc_004895E6: 03480C                add ecx, [eax+0000000Ch]
  loc_004895E9: FF1568114000          call [00401168h] ; __vbaVarZero
  loc_004895EF: C7459004CA4100        mov var_70, 0041CA04h ; "Dt"
  loc_004895F6: 8B45D8                mov eax, var_28
  loc_004895F9: B904000000            mov ecx, 00000004h
  loc_004895FE: C7458808000000        mov var_78, 00000008h
  loc_00489605: 8D5588                lea edx, var_78
  loc_00489608: 2B4814                sub ecx, [eax+00000014h]
  loc_0048960B: C1E104                shl ecx, 04h
  loc_0048960E: 03480C                add ecx, [eax+0000000Ch]
  loc_00489611: FFD7                  call edi
  loc_00489613: 8B45D8                mov eax, var_28
  loc_00489616: 8D5338                lea edx, [ebx+00000038h]
  loc_00489619: B905000000            mov ecx, 00000005h
  loc_0048961E: 895580                mov var_80, edx
  loc_00489621: C78578FFFFFF07400000  mov var_88, 00004007h
  loc_0048962B: 2B4814                sub ecx, [eax+00000014h]
  loc_0048962E: 8D9578FFFFFF          lea edx, var_88
  loc_00489634: C1E104                shl ecx, 04h
  loc_00489637: 03480C                add ecx, [eax+0000000Ch]
  loc_0048963A: FF1568114000          call [00401168h] ; __vbaVarZero
  loc_00489640: 8B45D8                mov eax, var_28
  loc_00489643: B906000000            mov ecx, 00000006h
  loc_00489648: C78570FFFFFF78C64100  mov var_90, 0041C678h ; "Cd_Rodada"
  loc_00489652: C78568FFFFFF08000000  mov var_98, 00000008h
  loc_0048965C: 2B4814                sub ecx, [eax+00000014h]
  loc_0048965F: 8D9568FFFFFF          lea edx, var_98
  loc_00489665: C1E104                shl ecx, 04h
  loc_00489668: 03480C                add ecx, [eax+0000000Ch]
  loc_0048966B: FFD7                  call edi
  loc_0048966D: 8D4340                lea eax, [ebx+00000040h]
  loc_00489670: B907000000            mov ecx, 00000007h
  loc_00489675: 898560FFFFFF          mov var_A0, eax
  loc_0048967B: 8B45D8                mov eax, var_28
  loc_0048967E: C78558FFFFFF02400000  mov var_A8, 00004002h
  loc_00489688: 8D9558FFFFFF          lea edx, var_A8
  loc_0048968E: 2B4814                sub ecx, [eax+00000014h]
  loc_00489691: C1E104                shl ecx, 04h
  loc_00489694: 03480C                add ecx, [eax+0000000Ch]
  loc_00489697: FF1568114000          call [00401168h] ; __vbaVarZero
  loc_0048969D: 8B45D8                mov eax, var_28
  loc_004896A0: B908000000            mov ecx, 00000008h
  loc_004896A5: C78550FFFFFF74C84100  mov var_B0, 0041C874h ; "ID_Programacao"
  loc_004896AF: 898D48FFFFFF          mov var_B8, ecx
  loc_004896B5: 2B4814                sub ecx, [eax+00000014h]
  loc_004896B8: 8D9548FFFFFF          lea edx, var_B8
  loc_004896BE: C1E104                shl ecx, 04h
  loc_004896C1: 03480C                add ecx, [eax+0000000Ch]
  loc_004896C4: FFD7                  call edi
  loc_004896C6: 8B45D8                mov eax, var_28
  loc_004896C9: 83C344                add ebx, 00000044h
  loc_004896CC: 899D40FFFFFF          mov var_C0, ebx
  loc_004896D2: C78538FFFFFF03400000  mov var_C8, 00004003h
  loc_004896DC: 8B7814                mov edi, [eax+00000014h]
  loc_004896DF: B909000000            mov ecx, 00000009h
  loc_004896E4: 2BCF                  sub ecx, edi
  loc_004896E6: 8B780C                mov edi, [eax+0000000Ch]
  loc_004896E9: C1E104                shl ecx, 04h
  loc_004896EC: 8D9538FFFFFF          lea edx, var_C8
  loc_004896F2: 03CF                  add ecx, edi
  loc_004896F4: FF1568114000          call [00401168h] ; __vbaVarZero
  loc_004896FA: 8D4DD8                lea ecx, var_28
  loc_004896FD: 8D55DC                lea edx, var_24
  loc_00489700: 51                    push ecx
  loc_00489701: 52                    push edx
  loc_00489702: FF15F8114000          call [004011F8h] ; rtcArray
  loc_00489708: 8B45EC                mov eax, var_14
  loc_0048970B: 68BC9C4100            push 00419CBCh
  loc_00489710: 50                    push eax
  loc_00489711: FF155C134000          call [0040135Ch] ; __vbaCastObj
  loc_00489717: 8B8D30FFFFFF          mov ecx, var_D0
  loc_0048971D: 50                    push eax
  loc_0048971E: 51                    push ecx
  loc_0048971F: FF15FC104000          call [004010FCh] ; __vbaObjSet
  loc_00489725: 8D55D8                lea edx, var_28
  loc_00489728: 52                    push edx
  loc_00489729: 56                    push esi
  loc_0048972A: FF1554114000          call [00401154h] ; __vbaErase
  loc_00489730: 8D55DC                lea edx, var_24
  loc_00489733: B938C04D00            mov ecx, 004DC038h
  loc_00489738: FF1528104000          call [00401028h] ; __vbaVarMove
  loc_0048973E: 8D4DEC                lea ecx, var_14
  loc_00489741: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00489747: 686E974800            push 0048976Eh ; "䶋忰㍞擀ඉ"
  loc_0048974C: EB1F                  jmp 0048976Dh
  loc_0048974E: 8D4DEC                lea ecx, var_14
  loc_00489751: FF15AC134000          call [004013ACh] ; __vbaFreeObj
  loc_00489757: 8D4DDC                lea ecx, var_24
  loc_0048975A: FF1534104000          call [00401034h] ; __vbaFreeVar
  loc_00489760: 8D45D8                lea eax, var_28
  loc_00489763: 50                    push eax
  loc_00489764: 6A00                  push 00000000h
  loc_00489766: FF15C4104000          call [004010C4h] ; __vbaAryDestruct
loc_0048976C:   C3 ret
loc_0048976D:   C3 ret
  loc_0048976E: 8B4DF0                mov ecx, var_10
  loc_00489771: 5F                    pop edi
  loc_00489772: 5E                    pop esi
  loc_00489773: 33C0                  xor eax, eax
  loc_00489775: 64890D00000000        mov fs:[00000000h], ecx
  loc_0048977C: 5B                    pop ebx
  loc_0048977D: 8BE5                  mov esp, ebp
  loc_0048977F: 5D                    pop ebp
  loc_00489780: C20400                retn 0004h
End Sub
