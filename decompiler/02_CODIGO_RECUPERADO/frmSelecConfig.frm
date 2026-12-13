VERSION 5.00
Object = "{00000000-0000-0000-0000-000000000000}##0"; "ssa3d30.ocx"
Begin VB.Form frmSelecConfig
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
  Begin Threed.SSPanel pnlFundo
    Left = 0
    Top = 0
    Width = 7575
    Height = 4935
    Tag = "F=0"
    TabIndex = 0
    OleObjectBlob = "frmSelecConfig.frx":0000
    Begin TrueOleDBGrid60.TDBGrid grd
      Left = 0
      Top = 480
      Width = 6615
      Height = 2295
      Tag = "TDBGrid"
      TabIndex = 1
      OleObjectBlob = "frmSelecConfig.frx":0067
    End
    Begin Threed.SSCommand cmdCancelar
      Left = 4800
      Top = 2880
      Width = 855
      Height = 375
      TabIndex = 2
      OleObjectBlob = "frmSelecConfig.frx":55F7
    End
    Begin Threed.SSCommand cmdConfirmar
      Left = 5760
      Top = 2880
      Width = 855
      Height = 375
      TabIndex = 4
      OleObjectBlob = "frmSelecConfig.frx":565F
    End
    Begin VB.Label Label3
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
  loc_004880B0: push ebp
  loc_004880B1: mov ebp, esp
  loc_004880B3: sub esp, 00000018h
  loc_004880B6: push 0040C696h ; __vbaExceptHandler
  loc_004880BB: mov eax, fs:[00000000h]
  loc_004880C1: push eax
  loc_004880C2: mov fs:[00000000h], esp
  loc_004880C9: mov eax, 000000D0h
  loc_004880CE: call 0040C690h ; __vbaChkstk
  loc_004880D3: push ebx
  loc_004880D4: push esi
  loc_004880D5: push edi
  loc_004880D6: mov var_18, esp
  loc_004880D9: mov var_14, 00402E90h
  loc_004880E0: mov eax, arg_8
  loc_004880E3: and eax, 00000001h
  loc_004880E6: mov var_10, eax
  loc_004880E9: mov ecx, arg_8
  loc_004880EC: and ecx, FFFFFFFEh
  loc_004880EF: mov arg_8, ecx
  loc_004880F2: mov var_C, 00000000h
  loc_004880F9: mov edx, arg_8
  loc_004880FC: mov eax, [edx]
  loc_004880FE: mov ecx, arg_8
  loc_00488101: push ecx
  loc_00488102: call [eax+00000004h]
  loc_00488105: mov var_4, 00000001h
  loc_0048810C: mov var_4, 00000002h
  loc_00488113: push 00000001h
  loc_00488115: call [004010F8h] ; __vbaOnError
  loc_0048811B: mov var_4, 00000004h
  loc_00488122: mov edx, arg_8
  loc_00488125: mov [edx+00000034h], 0000h
  loc_0048812B: mov var_4, 00000006h
  loc_00488132: mov var_7C, 0041C864h ; "Data"
  loc_00488139: mov var_84, 00000008h
  loc_00488143: push 00000000h
  loc_00488145: push 00000015h
  loc_00488147: push 0041C588h
  loc_0048814C: mov eax, 00000010h
  loc_00488151: call 0040C690h ; __vbaChkstk
  loc_00488156: mov eax, esp
  loc_00488158: mov ecx, var_84
  loc_0048815E: mov [eax], ecx
  loc_00488160: mov edx, var_80
  loc_00488163: mov [eax+00000004h], edx
  loc_00488166: mov ecx, var_7C
  loc_00488169: mov [eax+00000008h], ecx
  loc_0048816C: mov edx, var_78
  loc_0048816F: mov [eax+0000000Ch], edx
  loc_00488172: push 00000001h
  loc_00488174: push 00000000h
  loc_00488176: push 0041C6D8h
  loc_0048817B: push 00000000h
  loc_0048817D: push 00000008h
  loc_0048817F: mov eax, arg_8
  loc_00488182: mov ecx, [eax]
  loc_00488184: mov edx, arg_8
  loc_00488187: push edx
  loc_00488188: call [ecx+00000304h]
  loc_0048818E: push eax
  loc_0048818F: lea eax, var_2C
  loc_00488192: push eax
  loc_00488193: call [004010FCh] ; __vbaObjSet
  loc_00488199: push eax
  loc_0048819A: lea ecx, var_44
  loc_0048819D: push ecx
  loc_0048819E: call [004011D4h] ; __vbaLateIdCallLd
  loc_004881A4: add esp, 00000010h
  loc_004881A7: push eax
  loc_004881A8: call [004011C4h] ; __vbaCastObjVar
  loc_004881AE: push eax
  loc_004881AF: lea edx, var_30
  loc_004881B2: push edx
  loc_004881B3: call [004010FCh] ; __vbaObjSet
  loc_004881B9: push eax
  loc_004881BA: lea eax, var_54
  loc_004881BD: push eax
  loc_004881BE: call [004011D4h] ; __vbaLateIdCallLd
  loc_004881C4: add esp, 00000020h
  loc_004881C7: push eax
  loc_004881C8: call [004011C4h] ; __vbaCastObjVar
  loc_004881CE: push eax
  loc_004881CF: lea ecx, var_34
  loc_004881D2: push ecx
  loc_004881D3: call [004010FCh] ; __vbaObjSet
  loc_004881D9: push eax
  loc_004881DA: lea edx, var_64
  loc_004881DD: push edx
  loc_004881DE: call [004011D4h] ; __vbaLateIdCallLd
  loc_004881E4: add esp, 00000010h
  loc_004881E7: push eax
  loc_004881E8: call [00401278h] ; __vbaDateVar
  loc_004881EE: mov eax, arg_8
  loc_004881F1: fstp real8 ptr [eax+00000038h]
  loc_004881F4: lea ecx, var_34
  loc_004881F7: push ecx
  loc_004881F8: lea edx, var_30
  loc_004881FB: push edx
  loc_004881FC: lea eax, var_2C
  loc_004881FF: push eax
  loc_00488200: push 00000003h
  loc_00488202: call [00401058h] ; __vbaFreeObjList
  loc_00488208: add esp, 00000010h
  loc_0048820B: lea ecx, var_64
  loc_0048820E: push ecx
  loc_0048820F: lea edx, var_54
  loc_00488212: push edx
  loc_00488213: lea eax, var_44
  loc_00488216: push eax
  loc_00488217: push 00000003h
  loc_00488219: call [0040104Ch] ; __vbaFreeVarList
  loc_0048821F: add esp, 00000010h
  loc_00488222: mov var_4, 00000008h
  loc_00488229: mov var_7C, 0041C678h ; "Cd_Rodada"
  loc_00488230: mov var_84, 00000008h
  loc_0048823A: push 00000000h
  loc_0048823C: push 00000015h
  loc_0048823E: push 0041C588h
  loc_00488243: mov eax, 00000010h
  loc_00488248: call 0040C690h ; __vbaChkstk
  loc_0048824D: mov ecx, esp
  loc_0048824F: mov edx, var_84
  loc_00488255: mov [ecx], edx
  loc_00488257: mov eax, var_80
  loc_0048825A: mov [ecx+00000004h], eax
  loc_0048825D: mov edx, var_7C
  loc_00488260: mov [ecx+00000008h], edx
  loc_00488263: mov eax, var_78
  loc_00488266: mov [ecx+0000000Ch], eax
  loc_00488269: push 00000001h
  loc_0048826B: push 00000000h
  loc_0048826D: push 0041C6D8h
  loc_00488272: push 00000000h
  loc_00488274: push 00000008h
  loc_00488276: mov ecx, arg_8
  loc_00488279: mov edx, [ecx]
  loc_0048827B: mov eax, arg_8
  loc_0048827E: push eax
  loc_0048827F: call [edx+00000304h]
  loc_00488285: push eax
  loc_00488286: lea ecx, var_2C
  loc_00488289: push ecx
  loc_0048828A: call [004010FCh] ; __vbaObjSet
  loc_00488290: push eax
  loc_00488291: lea edx, var_44
  loc_00488294: push edx
  loc_00488295: call [004011D4h] ; __vbaLateIdCallLd
  loc_0048829B: add esp, 00000010h
  loc_0048829E: push eax
  loc_0048829F: call [004011C4h] ; __vbaCastObjVar
  loc_004882A5: push eax
  loc_004882A6: lea eax, var_30
  loc_004882A9: push eax
  loc_004882AA: call [004010FCh] ; __vbaObjSet
  loc_004882B0: push eax
  loc_004882B1: lea ecx, var_54
  loc_004882B4: push ecx
  loc_004882B5: call [004011D4h] ; __vbaLateIdCallLd
  loc_004882BB: add esp, 00000020h
  loc_004882BE: push eax
  loc_004882BF: call [004011C4h] ; __vbaCastObjVar
  loc_004882C5: push eax
  loc_004882C6: lea edx, var_34
  loc_004882C9: push edx
  loc_004882CA: call [004010FCh] ; __vbaObjSet
  loc_004882D0: push eax
  loc_004882D1: lea eax, var_64
  loc_004882D4: push eax
  loc_004882D5: call [004011D4h] ; __vbaLateIdCallLd
  loc_004882DB: add esp, 00000010h
  loc_004882DE: push eax
  loc_004882DF: call [0040127Ch] ; __vbaI2Var
  loc_004882E5: mov ecx, arg_8
  loc_004882E8: mov [ecx+00000040h], ax
  loc_004882EC: lea edx, var_34
  loc_004882EF: push edx
  loc_004882F0: lea eax, var_30
  loc_004882F3: push eax
  loc_004882F4: lea ecx, var_2C
  loc_004882F7: push ecx
  loc_004882F8: push 00000003h
  loc_004882FA: call [00401058h] ; __vbaFreeObjList
  loc_00488300: add esp, 00000010h
  loc_00488303: lea edx, var_64
  loc_00488306: push edx
  loc_00488307: lea eax, var_54
  loc_0048830A: push eax
  loc_0048830B: lea ecx, var_44
  loc_0048830E: push ecx
  loc_0048830F: push 00000003h
  loc_00488311: call [0040104Ch] ; __vbaFreeVarList
  loc_00488317: add esp, 00000010h
  loc_0048831A: mov var_4, 0000000Ah
  loc_00488321: mov var_7C, 0041C874h ; "ID_Programacao"
  loc_00488328: mov var_84, 00000008h
  loc_00488332: push 00000000h
  loc_00488334: push 00000015h
  loc_00488336: push 0041C588h
  loc_0048833B: mov eax, 00000010h
  loc_00488340: call 0040C690h ; __vbaChkstk
  loc_00488345: mov edx, esp
  loc_00488347: mov eax, var_84
  loc_0048834D: mov [edx], eax
  loc_0048834F: mov ecx, var_80
  loc_00488352: mov [edx+00000004h], ecx
  loc_00488355: mov eax, var_7C
  loc_00488358: mov [edx+00000008h], eax
  loc_0048835B: mov ecx, var_78
  loc_0048835E: mov [edx+0000000Ch], ecx
  loc_00488361: push 00000001h
  loc_00488363: push 00000000h
  loc_00488365: push 0041C6D8h
  loc_0048836A: push 00000000h
  loc_0048836C: push 00000008h
  loc_0048836E: mov edx, arg_8
  loc_00488371: mov eax, [edx]
  loc_00488373: mov ecx, arg_8
  loc_00488376: push ecx
  loc_00488377: call [eax+00000304h]
  loc_0048837D: push eax
  loc_0048837E: lea edx, var_2C
  loc_00488381: push edx
  loc_00488382: call [004010FCh] ; __vbaObjSet
  loc_00488388: push eax
  loc_00488389: lea eax, var_44
  loc_0048838C: push eax
  loc_0048838D: call [004011D4h] ; __vbaLateIdCallLd
  loc_00488393: add esp, 00000010h
  loc_00488396: push eax
  loc_00488397: call [004011C4h] ; __vbaCastObjVar
  loc_0048839D: push eax
  loc_0048839E: lea ecx, var_30
  loc_004883A1: push ecx
  loc_004883A2: call [004010FCh] ; __vbaObjSet
  loc_004883A8: push eax
  loc_004883A9: lea edx, var_54
  loc_004883AC: push edx
  loc_004883AD: call [004011D4h] ; __vbaLateIdCallLd
  loc_004883B3: add esp, 00000020h
  loc_004883B6: push eax
  loc_004883B7: call [004011C4h] ; __vbaCastObjVar
  loc_004883BD: push eax
  loc_004883BE: lea eax, var_34
  loc_004883C1: push eax
  loc_004883C2: call [004010FCh] ; __vbaObjSet
  loc_004883C8: push eax
  loc_004883C9: lea ecx, var_64
  loc_004883CC: push ecx
  loc_004883CD: call [004011D4h] ; __vbaLateIdCallLd
  loc_004883D3: add esp, 00000010h
  loc_004883D6: push eax
  loc_004883D7: call [004012E8h] ; __vbaI4Var
  loc_004883DD: mov edx, arg_8
  loc_004883E0: mov [edx+00000044h], eax
  loc_004883E3: lea eax, var_34
  loc_004883E6: push eax
  loc_004883E7: lea ecx, var_30
  loc_004883EA: push ecx
  loc_004883EB: lea edx, var_2C
  loc_004883EE: push edx
  loc_004883EF: push 00000003h
  loc_004883F1: call [00401058h] ; __vbaFreeObjList
  loc_004883F7: add esp, 00000010h
  loc_004883FA: lea eax, var_64
  loc_004883FD: push eax
  loc_004883FE: lea ecx, var_54
  loc_00488401: push ecx
  loc_00488402: lea edx, var_44
  loc_00488405: push edx
  loc_00488406: push 00000003h
  loc_00488408: call [0040104Ch] ; __vbaFreeVarList
  loc_0048840E: add esp, 00000010h
  loc_00488411: mov var_4, 0000000Ch
  loc_00488418: mov eax, arg_8
  loc_0048841B: mov ecx, [eax]
  loc_0048841D: mov edx, arg_8
  loc_00488420: push edx
  loc_00488421: call [ecx+000002B4h]
  loc_00488427: fnclex
  loc_00488429: mov var_BC, eax
  loc_0048842F: cmp var_BC, 00000000h
  loc_00488436: jge 0048845Bh
  loc_00488438: push 000002B4h
  loc_0048843D: push 0041C6ECh
  loc_00488442: mov eax, arg_8
  loc_00488445: push eax
  loc_00488446: mov ecx, var_BC
  loc_0048844C: push ecx
  loc_0048844D: call [004010A8h] ; __vbaHresultCheckObj
  loc_00488453: mov var_E4, eax
  loc_00488459: jmp 00488465h
  loc_0048845B: mov var_E4, 00000000h
  loc_00488465: jmp 00488667h
  loc_0048846A: mov var_4, 0000000Fh
  loc_00488471: mov edx, 0041C838h ; "cmdConfirmar_Click"
  loc_00488476: lea ecx, var_28
  loc_00488479: call [004012B8h] ; __vbaStrCopy
  loc_0048847F: mov edx, 00418498h ; "frmSelecConfig"
  loc_00488484: lea ecx, var_24
  loc_00488487: call [004012B8h] ; __vbaStrCopy
  loc_0048848D: lea edx, var_28
  loc_00488490: push edx
  loc_00488491: lea eax, var_24
  loc_00488494: push eax
  loc_00488495: call 004D89D0h
  loc_0048849A: mov var_CC, eax
  loc_004884A0: lea ecx, var_28
  loc_004884A3: push ecx
  loc_004884A4: lea edx, var_24
  loc_004884A7: push edx
  loc_004884A8: push 00000002h
  loc_004884AA: call [004012C8h] ; __vbaFreeStrList
  loc_004884B0: add esp, 0000000Ch
  loc_004884B3: mov eax, var_CC
  loc_004884B9: mov var_E8, eax
  loc_004884BF: cmp var_E8, 00000003h
  loc_004884C6: jz 004884ECh
  loc_004884C8: cmp var_E8, 00000004h
  loc_004884CF: jz 00488647h
  loc_004884D5: cmp var_E8, 00000005h
  loc_004884DC: jz 00488658h
  loc_004884E2: jmp 00488667h
  loc_004884E7: jmp 00488667h
  loc_004884EC: mov var_4, 00000011h
  loc_004884F3: call [004012DCh] ; rtcErrObj
  loc_004884F9: push eax
  loc_004884FA: lea ecx, var_30
  loc_004884FD: push ecx
  loc_004884FE: call [004010FCh] ; __vbaObjSet
  loc_00488504: mov var_C4, eax
  loc_0048850A: mov var_6C, 80020004h
  loc_00488511: mov var_74, 0000000Ah
  loc_00488518: mov var_5C, 80020004h
  loc_0048851F: mov var_64, 0000000Ah
  loc_00488526: mov var_4C, 80020004h
  loc_0048852D: mov var_54, 0000000Ah
  loc_00488534: mov var_3C, 80020004h
  loc_0048853B: mov var_44, 0000000Ah
  loc_00488542: call [004012DCh] ; rtcErrObj
  loc_00488548: push eax
  loc_00488549: lea edx, var_2C
  loc_0048854C: push edx
  loc_0048854D: call [004010FCh] ; __vbaObjSet
  loc_00488553: mov var_BC, eax
  loc_00488559: lea eax, var_B8
  loc_0048855F: push eax
  loc_00488560: mov ecx, var_BC
  loc_00488566: mov edx, [ecx]
  loc_00488568: mov eax, var_BC
  loc_0048856E: push eax
  loc_0048856F: call [edx+0000001Ch]
  loc_00488572: fnclex
  loc_00488574: mov var_C0, eax
  loc_0048857A: cmp var_C0, 00000000h
  loc_00488581: jge 004885A6h
  loc_00488583: push 0000001Ch
  loc_00488585: push 004188D4h
  loc_0048858A: mov ecx, var_BC
  loc_00488590: push ecx
  loc_00488591: mov edx, var_C0
  loc_00488597: push edx
  loc_00488598: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048859E: mov var_EC, eax
  loc_004885A4: jmp 004885B0h
  loc_004885A6: mov var_EC, 00000000h
  loc_004885B0: lea eax, var_74
  loc_004885B3: push eax
  loc_004885B4: lea ecx, var_64
  loc_004885B7: push ecx
  loc_004885B8: lea edx, var_54
  loc_004885BB: push edx
  loc_004885BC: lea eax, var_44
  loc_004885BF: push eax
  loc_004885C0: mov ecx, var_B8
  loc_004885C6: push ecx
  loc_004885C7: mov edx, var_C4
  loc_004885CD: mov eax, [edx]
  loc_004885CF: mov ecx, var_C4
  loc_004885D5: push ecx
  loc_004885D6: call [eax+00000044h]
  loc_004885D9: fnclex
  loc_004885DB: mov var_C8, eax
  loc_004885E1: cmp var_C8, 00000000h
  loc_004885E8: jge 0048860Dh
  loc_004885EA: push 00000044h
  loc_004885EC: push 004188D4h
  loc_004885F1: mov edx, var_C4
  loc_004885F7: push edx
  loc_004885F8: mov eax, var_C8
  loc_004885FE: push eax
  loc_004885FF: call [004010A8h] ; __vbaHresultCheckObj
  loc_00488605: mov var_F0, eax
  loc_0048860B: jmp 00488617h
  loc_0048860D: mov var_F0, 00000000h
  loc_00488617: lea ecx, var_30
  loc_0048861A: push ecx
  loc_0048861B: lea edx, var_2C
  loc_0048861E: push edx
  loc_0048861F: push 00000002h
  loc_00488621: call [00401058h] ; __vbaFreeObjList
  loc_00488627: add esp, 0000000Ch
  loc_0048862A: lea eax, var_74
  loc_0048862D: push eax
  loc_0048862E: lea ecx, var_64
  loc_00488631: push ecx
  loc_00488632: lea edx, var_54
  loc_00488635: push edx
  loc_00488636: lea eax, var_44
  loc_00488639: push eax
  loc_0048863A: push 00000004h
  loc_0048863C: call [0040104Ch] ; __vbaFreeVarList
  loc_00488642: add esp, 00000014h
  loc_00488645: jmp 00488667h
  loc_00488647: mov var_4, 00000013h
  loc_0048864E: push FFFFFFFEh
  loc_00488650: call [0040107Ch] ; __vbaResume
  loc_00488656: jmp 00488667h
  loc_00488658: mov var_4, 00000015h
  loc_0048865F: push FFFFFFFFh
  loc_00488661: call [0040107Ch] ; __vbaResume
  loc_00488667: call [004010E0h] ; __vbaExitProc
  loc_0048866D: fwait
  loc_0048866E: push 004886BCh
  loc_00488673: jmp 004886BBh
  loc_00488675: lea ecx, var_28
  loc_00488678: push ecx
  loc_00488679: lea edx, var_24
  loc_0048867C: push edx
  loc_0048867D: push 00000002h
  loc_0048867F: call [004012C8h] ; __vbaFreeStrList
  loc_00488685: add esp, 0000000Ch
  loc_00488688: lea eax, var_34
  loc_0048868B: push eax
  loc_0048868C: lea ecx, var_30
  loc_0048868F: push ecx
  loc_00488690: lea edx, var_2C
  loc_00488693: push edx
  loc_00488694: push 00000003h
  loc_00488696: call [00401058h] ; __vbaFreeObjList
  loc_0048869C: add esp, 00000010h
  loc_0048869F: lea eax, var_74
  loc_004886A2: push eax
  loc_004886A3: lea ecx, var_64
  loc_004886A6: push ecx
  loc_004886A7: lea edx, var_54
  loc_004886AA: push edx
  loc_004886AB: lea eax, var_44
  loc_004886AE: push eax
  loc_004886AF: push 00000004h
  loc_004886B1: call [0040104Ch] ; __vbaFreeVarList
  loc_004886B7: add esp, 00000014h
  loc_004886BA: ret
  loc_004886BB: ret
  loc_004886BC: mov ecx, arg_8
  loc_004886BF: mov edx, [ecx]
  loc_004886C1: mov eax, arg_8
  loc_004886C4: push eax
  loc_004886C5: call [edx+00000008h]
  loc_004886C8: mov eax, var_10
  loc_004886CB: mov ecx, var_20
  loc_004886CE: mov fs:[00000000h], ecx
  loc_004886D5: pop edi
  loc_004886D6: pop esi
  loc_004886D7: pop ebx
  loc_004886D8: mov esp, ebp
  loc_004886DA: pop ebp
  loc_004886DB: retn 0004h
End Sub

Private Sub cmdCancelar_UnknownEvent_9 '487CB0
  loc_00487CB0: push ebp
  loc_00487CB1: mov ebp, esp
  loc_00487CB3: sub esp, 00000018h
  loc_00487CB6: push 0040C696h ; __vbaExceptHandler
  loc_00487CBB: mov eax, fs:[00000000h]
  loc_00487CC1: push eax
  loc_00487CC2: mov fs:[00000000h], esp
  loc_00487CC9: mov eax, 000000CCh
  loc_00487CCE: call 0040C690h ; __vbaChkstk
  loc_00487CD3: push ebx
  loc_00487CD4: push esi
  loc_00487CD5: push edi
  loc_00487CD6: mov var_18, esp
  loc_00487CD9: mov var_14, 00402DC0h
  loc_00487CE0: mov eax, arg_8
  loc_00487CE3: and eax, 00000001h
  loc_00487CE6: mov var_10, eax
  loc_00487CE9: mov ecx, arg_8
  loc_00487CEC: and ecx, FFFFFFFEh
  loc_00487CEF: mov arg_8, ecx
  loc_00487CF2: mov var_C, 00000000h
  loc_00487CF9: mov edx, arg_8
  loc_00487CFC: mov eax, [edx]
  loc_00487CFE: mov ecx, arg_8
  loc_00487D01: push ecx
  loc_00487D02: call [eax+00000004h]
  loc_00487D05: mov var_4, 00000001h
  loc_00487D0C: mov var_4, 00000002h
  loc_00487D13: push 00000001h
  loc_00487D15: call [004010F8h] ; __vbaOnError
  loc_00487D1B: mov var_4, 00000004h
  loc_00487D22: call [00401270h] ; rtcBeep
  loc_00487D28: mov var_4, 00000006h
  loc_00487D2F: mov var_68, 80020004h
  loc_00487D36: mov var_70, 0000000Ah
  loc_00487D3D: mov var_58, 80020004h
  loc_00487D44: mov var_60, 0000000Ah
  loc_00487D4B: mov var_88, 0041C810h ; "Config. da Rodada"
  loc_00487D55: mov var_90, 00000008h
  loc_00487D5F: lea edx, var_90
  loc_00487D65: lea ecx, var_50
  loc_00487D68: call [0040130Ch] ; __vbaVarDup
  loc_00487D6E: mov var_78, 0041C7C4h ; "Sair sem escolher a Configuração ?"
  loc_00487D75: mov var_80, 00000008h
  loc_00487D7C: lea edx, var_80
  loc_00487D7F: lea ecx, var_40
  loc_00487D82: call [0040130Ch] ; __vbaVarDup
  loc_00487D88: lea edx, var_70
  loc_00487D8B: push edx
  loc_00487D8C: lea eax, var_60
  loc_00487D8F: push eax
  loc_00487D90: lea ecx, var_50
  loc_00487D93: push ecx
  loc_00487D94: push 00000024h
  loc_00487D96: lea edx, var_40
  loc_00487D99: push edx
  loc_00487D9A: call [004010F4h] ; rtcMsgBox
  loc_00487DA0: xor ecx, ecx
  loc_00487DA2: cmp eax, 00000006h
  loc_00487DA5: setz cl
  loc_00487DA8: neg ecx
  loc_00487DAA: mov var_B8, cx
  loc_00487DB1: lea edx, var_70
  loc_00487DB4: push edx
  loc_00487DB5: lea eax, var_60
  loc_00487DB8: push eax
  loc_00487DB9: lea ecx, var_50
  loc_00487DBC: push ecx
  loc_00487DBD: lea edx, var_40
  loc_00487DC0: push edx
  loc_00487DC1: push 00000004h
  loc_00487DC3: call [0040104Ch] ; __vbaFreeVarList
  loc_00487DC9: add esp, 00000014h
  loc_00487DCC: movsx eax, var_B8
  loc_00487DD3: test eax, eax
  loc_00487DD5: jz 00487E3Bh
  loc_00487DD7: mov var_4, 00000008h
  loc_00487DDE: mov ecx, arg_8
  loc_00487DE1: mov [ecx+00000034h], FFFFFFh
  loc_00487DE7: mov var_4, 0000000Ah
  loc_00487DEE: mov edx, arg_8
  loc_00487DF1: mov eax, [edx]
  loc_00487DF3: mov ecx, arg_8
  loc_00487DF6: push ecx
  loc_00487DF7: call [eax+000002B4h]
  loc_00487DFD: fnclex
  loc_00487DFF: mov var_B8, eax
  loc_00487E05: cmp var_B8, 00000000h
  loc_00487E0C: jge 00487E31h
  loc_00487E0E: push 000002B4h
  loc_00487E13: push 0041C6ECh
  loc_00487E18: mov edx, arg_8
  loc_00487E1B: push edx
  loc_00487E1C: mov eax, var_B8
  loc_00487E22: push eax
  loc_00487E23: call [004010A8h] ; __vbaHresultCheckObj
  loc_00487E29: mov var_E0, eax
  loc_00487E2F: jmp 00487E3Bh
  loc_00487E31: mov var_E0, 00000000h
  loc_00487E3B: jmp 0048803Dh
  loc_00487E40: mov var_4, 0000000Fh
  loc_00487E47: mov edx, 00418840h ; "cmdCancelar_Click"
  loc_00487E4C: lea ecx, var_28
  loc_00487E4F: call [004012B8h] ; __vbaStrCopy
  loc_00487E55: mov edx, 00418498h ; "frmSelecConfig"
  loc_00487E5A: lea ecx, var_24
  loc_00487E5D: call [004012B8h] ; __vbaStrCopy
  loc_00487E63: lea ecx, var_28
  loc_00487E66: push ecx
  loc_00487E67: lea edx, var_24
  loc_00487E6A: push edx
  loc_00487E6B: call 004D89D0h
  loc_00487E70: mov var_C8, eax
  loc_00487E76: lea eax, var_28
  loc_00487E79: push eax
  loc_00487E7A: lea ecx, var_24
  loc_00487E7D: push ecx
  loc_00487E7E: push 00000002h
  loc_00487E80: call [004012C8h] ; __vbaFreeStrList
  loc_00487E86: add esp, 0000000Ch
  loc_00487E89: mov edx, var_C8
  loc_00487E8F: mov var_E4, edx
  loc_00487E95: cmp var_E4, 00000003h
  loc_00487E9C: jz 00487EC2h
  loc_00487E9E: cmp var_E4, 00000004h
  loc_00487EA5: jz 0048801Dh
  loc_00487EAB: cmp var_E4, 00000005h
  loc_00487EB2: jz 0048802Eh
  loc_00487EB8: jmp 0048803Dh
  loc_00487EBD: jmp 0048803Dh
  loc_00487EC2: mov var_4, 00000011h
  loc_00487EC9: call [004012DCh] ; rtcErrObj
  loc_00487ECF: push eax
  loc_00487ED0: lea eax, var_30
  loc_00487ED3: push eax
  loc_00487ED4: call [004010FCh] ; __vbaObjSet
  loc_00487EDA: mov var_C0, eax
  loc_00487EE0: mov var_68, 80020004h
  loc_00487EE7: mov var_70, 0000000Ah
  loc_00487EEE: mov var_58, 80020004h
  loc_00487EF5: mov var_60, 0000000Ah
  loc_00487EFC: mov var_48, 80020004h
  loc_00487F03: mov var_50, 0000000Ah
  loc_00487F0A: mov var_38, 80020004h
  loc_00487F11: mov var_40, 0000000Ah
  loc_00487F18: call [004012DCh] ; rtcErrObj
  loc_00487F1E: push eax
  loc_00487F1F: lea ecx, var_2C
  loc_00487F22: push ecx
  loc_00487F23: call [004010FCh] ; __vbaObjSet
  loc_00487F29: mov var_B8, eax
  loc_00487F2F: lea edx, var_B4
  loc_00487F35: push edx
  loc_00487F36: mov eax, var_B8
  loc_00487F3C: mov ecx, [eax]
  loc_00487F3E: mov edx, var_B8
  loc_00487F44: push edx
  loc_00487F45: call [ecx+0000001Ch]
  loc_00487F48: fnclex
  loc_00487F4A: mov var_BC, eax
  loc_00487F50: cmp var_BC, 00000000h
  loc_00487F57: jge 00487F7Ch
  loc_00487F59: push 0000001Ch
  loc_00487F5B: push 004188D4h
  loc_00487F60: mov eax, var_B8
  loc_00487F66: push eax
  loc_00487F67: mov ecx, var_BC
  loc_00487F6D: push ecx
  loc_00487F6E: call [004010A8h] ; __vbaHresultCheckObj
  loc_00487F74: mov var_E8, eax
  loc_00487F7A: jmp 00487F86h
  loc_00487F7C: mov var_E8, 00000000h
  loc_00487F86: lea edx, var_70
  loc_00487F89: push edx
  loc_00487F8A: lea eax, var_60
  loc_00487F8D: push eax
  loc_00487F8E: lea ecx, var_50
  loc_00487F91: push ecx
  loc_00487F92: lea edx, var_40
  loc_00487F95: push edx
  loc_00487F96: mov eax, var_B4
  loc_00487F9C: push eax
  loc_00487F9D: mov ecx, var_C0
  loc_00487FA3: mov edx, [ecx]
  loc_00487FA5: mov eax, var_C0
  loc_00487FAB: push eax
  loc_00487FAC: call [edx+00000044h]
  loc_00487FAF: fnclex
  loc_00487FB1: mov var_C4, eax
  loc_00487FB7: cmp var_C4, 00000000h
  loc_00487FBE: jge 00487FE3h
  loc_00487FC0: push 00000044h
  loc_00487FC2: push 004188D4h
  loc_00487FC7: mov ecx, var_C0
  loc_00487FCD: push ecx
  loc_00487FCE: mov edx, var_C4
  loc_00487FD4: push edx
  loc_00487FD5: call [004010A8h] ; __vbaHresultCheckObj
  loc_00487FDB: mov var_EC, eax
  loc_00487FE1: jmp 00487FEDh
  loc_00487FE3: mov var_EC, 00000000h
  loc_00487FED: lea eax, var_30
  loc_00487FF0: push eax
  loc_00487FF1: lea ecx, var_2C
  loc_00487FF4: push ecx
  loc_00487FF5: push 00000002h
  loc_00487FF7: call [00401058h] ; __vbaFreeObjList
  loc_00487FFD: add esp, 0000000Ch
  loc_00488000: lea edx, var_70
  loc_00488003: push edx
  loc_00488004: lea eax, var_60
  loc_00488007: push eax
  loc_00488008: lea ecx, var_50
  loc_0048800B: push ecx
  loc_0048800C: lea edx, var_40
  loc_0048800F: push edx
  loc_00488010: push 00000004h
  loc_00488012: call [0040104Ch] ; __vbaFreeVarList
  loc_00488018: add esp, 00000014h
  loc_0048801B: jmp 0048803Dh
  loc_0048801D: mov var_4, 00000013h
  loc_00488024: push FFFFFFFEh
  loc_00488026: call [0040107Ch] ; __vbaResume
  loc_0048802C: jmp 0048803Dh
  loc_0048802E: mov var_4, 00000015h
  loc_00488035: push FFFFFFFFh
  loc_00488037: call [0040107Ch] ; __vbaResume
  loc_0048803D: call [004010E0h] ; __vbaExitProc
  loc_00488043: push 0048808Dh
  loc_00488048: jmp 0048808Ch
  loc_0048804A: lea eax, var_28
  loc_0048804D: push eax
  loc_0048804E: lea ecx, var_24
  loc_00488051: push ecx
  loc_00488052: push 00000002h
  loc_00488054: call [004012C8h] ; __vbaFreeStrList
  loc_0048805A: add esp, 0000000Ch
  loc_0048805D: lea edx, var_30
  loc_00488060: push edx
  loc_00488061: lea eax, var_2C
  loc_00488064: push eax
  loc_00488065: push 00000002h
  loc_00488067: call [00401058h] ; __vbaFreeObjList
  loc_0048806D: add esp, 0000000Ch
  loc_00488070: lea ecx, var_70
  loc_00488073: push ecx
  loc_00488074: lea edx, var_60
  loc_00488077: push edx
  loc_00488078: lea eax, var_50
  loc_0048807B: push eax
  loc_0048807C: lea ecx, var_40
  loc_0048807F: push ecx
  loc_00488080: push 00000004h
  loc_00488082: call [0040104Ch] ; __vbaFreeVarList
  loc_00488088: add esp, 00000014h
  loc_0048808B: ret
  loc_0048808C: ret
  loc_0048808D: mov edx, arg_8
  loc_00488090: mov eax, [edx]
  loc_00488092: mov ecx, arg_8
  loc_00488095: push ecx
  loc_00488096: call [eax+00000008h]
  loc_00488099: mov eax, var_10
  loc_0048809C: mov ecx, var_20
  loc_0048809F: mov fs:[00000000h], ecx
  loc_004880A6: pop edi
  loc_004880A7: pop esi
  loc_004880A8: pop ebx
  loc_004880A9: mov esp, ebp
  loc_004880AB: pop ebp
  loc_004880AC: retn 0004h
End Sub

Private Sub Form_Load() '4886E0
  loc_004886E0: push ebp
  loc_004886E1: mov ebp, esp
  loc_004886E3: sub esp, 00000018h
  loc_004886E6: push 0040C696h ; __vbaExceptHandler
  loc_004886EB: mov eax, fs:[00000000h]
  loc_004886F1: push eax
  loc_004886F2: mov fs:[00000000h], esp
  loc_004886F9: mov eax, 000000D4h
  loc_004886FE: call 0040C690h ; __vbaChkstk
  loc_00488703: push ebx
  loc_00488704: push esi
  loc_00488705: push edi
  loc_00488706: mov var_18, esp
  loc_00488709: mov var_14, 00402F60h
  loc_00488710: mov eax, arg_8
  loc_00488713: and eax, 00000001h
  loc_00488716: mov var_10, eax
  loc_00488719: mov ecx, arg_8
  loc_0048871C: and ecx, FFFFFFFEh
  loc_0048871F: mov arg_8, ecx
  loc_00488722: mov var_C, 00000000h
  loc_00488729: mov edx, arg_8
  loc_0048872C: mov eax, [edx]
  loc_0048872E: mov ecx, arg_8
  loc_00488731: push ecx
  loc_00488732: call [eax+00000004h]
  loc_00488735: mov var_4, 00000001h
  loc_0048873C: mov var_4, 00000002h
  loc_00488743: push 00000001h
  loc_00488745: call [004010F8h] ; __vbaOnError
  loc_0048874B: mov var_4, 00000004h
  loc_00488752: push 00418928h
  loc_00488757: mov edx, arg_8
  loc_0048875A: push edx
  loc_0048875B: call [0040135Ch] ; __vbaCastObj
  loc_00488761: push eax
  loc_00488762: lea eax, var_2C
  loc_00488765: push eax
  loc_00488766: call [004010FCh] ; __vbaObjSet
  loc_0048876C: lea ecx, var_2C
  loc_0048876F: push ecx
  loc_00488770: call 00481A90h
  loc_00488775: lea ecx, var_2C
  loc_00488778: call [004013ACh] ; __vbaFreeObj
  loc_0048877E: mov var_4, 00000006h
  loc_00488785: lea edx, var_40
  loc_00488788: push edx
  loc_00488789: call [0040138Ch] ; rtcGetPresentDate
  loc_0048878F: mov edx, 0041C898h ; "23:59:59"
  loc_00488794: lea ecx, var_24
  loc_00488797: call [004012B8h] ; __vbaStrCopy
  loc_0048879D: lea eax, var_40
  loc_004887A0: push eax
  loc_004887A1: call [00401278h] ; __vbaDateVar
  loc_004887A7: fstp real8 ptr var_BC
  loc_004887AD: lea ecx, var_24
  loc_004887B0: push ecx
  loc_004887B1: lea edx, var_BC
  loc_004887B7: push edx
  loc_004887B8: mov eax, arg_8
  loc_004887BB: mov ecx, [eax]
  loc_004887BD: mov edx, arg_8
  loc_004887C0: push edx
  loc_004887C1: call [ecx+00000724h]
  loc_004887C7: lea ecx, var_24
  loc_004887CA: call [004013A8h] ; __vbaFreeStr
  loc_004887D0: lea ecx, var_40
  loc_004887D3: call [00401034h] ; __vbaFreeVar
  loc_004887D9: mov var_4, 00000008h
  loc_004887E0: lea eax, var_B4
  loc_004887E6: push eax
  loc_004887E7: mov ecx, arg_8
  loc_004887EA: mov edx, [ecx+00000048h]
  loc_004887ED: mov eax, arg_8
  loc_004887F0: mov ecx, [eax+00000048h]
  loc_004887F3: mov eax, [ecx]
  loc_004887F5: push edx
  loc_004887F6: call [eax+00000068h]
  loc_004887F9: fnclex
  loc_004887FB: mov var_C0, eax
  loc_00488801: cmp var_C0, 00000000h
  loc_00488808: jge 0048882Dh
  loc_0048880A: push 00000068h
  loc_0048880C: push 00419CCCh
  loc_00488811: mov ecx, arg_8
  loc_00488814: mov edx, [ecx+00000048h]
  loc_00488817: push edx
  loc_00488818: mov eax, var_C0
  loc_0048881E: push eax
  loc_0048881F: call [004010A8h] ; __vbaHresultCheckObj
  loc_00488825: mov var_E8, eax
  loc_0048882B: jmp 00488837h
  loc_0048882D: mov var_E8, 00000000h
  loc_00488837: cmp var_B4, 00000000h
  loc_0048883E: jnz 0048894Bh
  loc_00488844: mov var_4, 0000000Ah
  loc_0048884B: call [00401270h] ; rtcBeep
  loc_00488851: mov var_4, 0000000Ch
  loc_00488858: mov var_68, 80020004h
  loc_0048885F: mov var_70, 0000000Ah
  loc_00488866: mov var_58, 80020004h
  loc_0048886D: mov var_60, 0000000Ah
  loc_00488874: mov var_88, 0041C810h ; "Config. da Rodada"
  loc_0048887E: mov var_90, 00000008h
  loc_00488888: lea edx, var_90
  loc_0048888E: lea ecx, var_50
  loc_00488891: call [0040130Ch] ; __vbaVarDup
  loc_00488897: mov var_78, 0041C8B0h ; "Não há programação definida."
  loc_0048889E: mov var_80, 00000008h
  loc_004888A5: lea edx, var_80
  loc_004888A8: lea ecx, var_40
  loc_004888AB: call [0040130Ch] ; __vbaVarDup
  loc_004888B1: lea ecx, var_70
  loc_004888B4: push ecx
  loc_004888B5: lea edx, var_60
  loc_004888B8: push edx
  loc_004888B9: lea eax, var_50
  loc_004888BC: push eax
  loc_004888BD: push 00000030h
  loc_004888BF: lea ecx, var_40
  loc_004888C2: push ecx
  loc_004888C3: call [004010F4h] ; rtcMsgBox
  loc_004888C9: lea edx, var_70
  loc_004888CC: push edx
  loc_004888CD: lea eax, var_60
  loc_004888D0: push eax
  loc_004888D1: lea ecx, var_50
  loc_004888D4: push ecx
  loc_004888D5: lea edx, var_40
  loc_004888D8: push edx
  loc_004888D9: push 00000004h
  loc_004888DB: call [0040104Ch] ; __vbaFreeVarList
  loc_004888E1: add esp, 00000014h
  loc_004888E4: mov var_4, 0000000Eh
  loc_004888EB: mov var_78, 00000000h
  loc_004888F2: mov var_80, 0000000Bh
  loc_004888F9: mov eax, 00000010h
  loc_004888FE: call 0040C690h ; __vbaChkstk
  loc_00488903: mov eax, esp
  loc_00488905: mov ecx, var_80
  loc_00488908: mov [eax], ecx
  loc_0048890A: mov edx, var_7C
  loc_0048890D: mov [eax+00000004h], edx
  loc_00488910: mov ecx, var_78
  loc_00488913: mov [eax+00000008h], ecx
  loc_00488916: mov edx, var_74
  loc_00488919: mov [eax+0000000Ch], edx
  loc_0048891C: push 8001000Dh
  loc_00488921: mov eax, arg_8
  loc_00488924: mov ecx, [eax]
  loc_00488926: mov edx, arg_8
  loc_00488929: push edx
  loc_0048892A: call [ecx+0000030Ch]
  loc_00488930: push eax
  loc_00488931: lea eax, var_2C
  loc_00488934: push eax
  loc_00488935: call [004010FCh] ; __vbaObjSet
  loc_0048893B: push eax
  loc_0048893C: call [0040137Ch] ; __vbaLateIdSt
  loc_00488942: lea ecx, var_2C
  loc_00488945: call [004013ACh] ; __vbaFreeObj
  loc_0048894B: jmp 00488B4Dh
  loc_00488950: mov var_4, 00000013h
  loc_00488957: mov edx, 00418908h ; "Form_Load"
  loc_0048895C: lea ecx, var_28
  loc_0048895F: call [004012B8h] ; __vbaStrCopy
  loc_00488965: mov edx, 00418498h ; "frmSelecConfig"
  loc_0048896A: lea ecx, var_24
  loc_0048896D: call [004012B8h] ; __vbaStrCopy
  loc_00488973: lea ecx, var_28
  loc_00488976: push ecx
  loc_00488977: lea edx, var_24
  loc_0048897A: push edx
  loc_0048897B: call 004D89D0h
  loc_00488980: mov var_D0, eax
  loc_00488986: lea eax, var_28
  loc_00488989: push eax
  loc_0048898A: lea ecx, var_24
  loc_0048898D: push ecx
  loc_0048898E: push 00000002h
  loc_00488990: call [004012C8h] ; __vbaFreeStrList
  loc_00488996: add esp, 0000000Ch
  loc_00488999: mov edx, var_D0
  loc_0048899F: mov var_EC, edx
  loc_004889A5: cmp var_EC, 00000003h
  loc_004889AC: jz 004889D2h
  loc_004889AE: cmp var_EC, 00000004h
  loc_004889B5: jz 00488B2Dh
  loc_004889BB: cmp var_EC, 00000005h
  loc_004889C2: jz 00488B3Eh
  loc_004889C8: jmp 00488B4Dh
  loc_004889CD: jmp 00488B4Dh
  loc_004889D2: mov var_4, 00000015h
  loc_004889D9: call [004012DCh] ; rtcErrObj
  loc_004889DF: push eax
  loc_004889E0: lea eax, var_30
  loc_004889E3: push eax
  loc_004889E4: call [004010FCh] ; __vbaObjSet
  loc_004889EA: mov var_C8, eax
  loc_004889F0: mov var_68, 80020004h
  loc_004889F7: mov var_70, 0000000Ah
  loc_004889FE: mov var_58, 80020004h
  loc_00488A05: mov var_60, 0000000Ah
  loc_00488A0C: mov var_48, 80020004h
  loc_00488A13: mov var_50, 0000000Ah
  loc_00488A1A: mov var_38, 80020004h
  loc_00488A21: mov var_40, 0000000Ah
  loc_00488A28: call [004012DCh] ; rtcErrObj
  loc_00488A2E: push eax
  loc_00488A2F: lea ecx, var_2C
  loc_00488A32: push ecx
  loc_00488A33: call [004010FCh] ; __vbaObjSet
  loc_00488A39: mov var_C0, eax
  loc_00488A3F: lea edx, var_B4
  loc_00488A45: push edx
  loc_00488A46: mov eax, var_C0
  loc_00488A4C: mov ecx, [eax]
  loc_00488A4E: mov edx, var_C0
  loc_00488A54: push edx
  loc_00488A55: call [ecx+0000001Ch]
  loc_00488A58: fnclex
  loc_00488A5A: mov var_C4, eax
  loc_00488A60: cmp var_C4, 00000000h
  loc_00488A67: jge 00488A8Ch
  loc_00488A69: push 0000001Ch
  loc_00488A6B: push 004188D4h
  loc_00488A70: mov eax, var_C0
  loc_00488A76: push eax
  loc_00488A77: mov ecx, var_C4
  loc_00488A7D: push ecx
  loc_00488A7E: call [004010A8h] ; __vbaHresultCheckObj
  loc_00488A84: mov var_F0, eax
  loc_00488A8A: jmp 00488A96h
  loc_00488A8C: mov var_F0, 00000000h
  loc_00488A96: lea edx, var_70
  loc_00488A99: push edx
  loc_00488A9A: lea eax, var_60
  loc_00488A9D: push eax
  loc_00488A9E: lea ecx, var_50
  loc_00488AA1: push ecx
  loc_00488AA2: lea edx, var_40
  loc_00488AA5: push edx
  loc_00488AA6: mov eax, var_B4
  loc_00488AAC: push eax
  loc_00488AAD: mov ecx, var_C8
  loc_00488AB3: mov edx, [ecx]
  loc_00488AB5: mov eax, var_C8
  loc_00488ABB: push eax
  loc_00488ABC: call [edx+00000044h]
  loc_00488ABF: fnclex
  loc_00488AC1: mov var_CC, eax
  loc_00488AC7: cmp var_CC, 00000000h
  loc_00488ACE: jge 00488AF3h
  loc_00488AD0: push 00000044h
  loc_00488AD2: push 004188D4h
  loc_00488AD7: mov ecx, var_C8
  loc_00488ADD: push ecx
  loc_00488ADE: mov edx, var_CC
  loc_00488AE4: push edx
  loc_00488AE5: call [004010A8h] ; __vbaHresultCheckObj
  loc_00488AEB: mov var_F4, eax
  loc_00488AF1: jmp 00488AFDh
  loc_00488AF3: mov var_F4, 00000000h
  loc_00488AFD: lea eax, var_30
  loc_00488B00: push eax
  loc_00488B01: lea ecx, var_2C
  loc_00488B04: push ecx
  loc_00488B05: push 00000002h
  loc_00488B07: call [00401058h] ; __vbaFreeObjList
  loc_00488B0D: add esp, 0000000Ch
  loc_00488B10: lea edx, var_70
  loc_00488B13: push edx
  loc_00488B14: lea eax, var_60
  loc_00488B17: push eax
  loc_00488B18: lea ecx, var_50
  loc_00488B1B: push ecx
  loc_00488B1C: lea edx, var_40
  loc_00488B1F: push edx
  loc_00488B20: push 00000004h
  loc_00488B22: call [0040104Ch] ; __vbaFreeVarList
  loc_00488B28: add esp, 00000014h
  loc_00488B2B: jmp 00488B4Dh
  loc_00488B2D: mov var_4, 00000017h
  loc_00488B34: push FFFFFFFEh
  loc_00488B36: call [0040107Ch] ; __vbaResume
  loc_00488B3C: jmp 00488B4Dh
  loc_00488B3E: mov var_4, 00000019h
  loc_00488B45: push FFFFFFFFh
  loc_00488B47: call [0040107Ch] ; __vbaResume
  loc_00488B4D: call [004010E0h] ; __vbaExitProc
  loc_00488B53: fwait
  loc_00488B54: push 00488B9Eh
  loc_00488B59: jmp 00488B9Dh
  loc_00488B5B: lea eax, var_28
  loc_00488B5E: push eax
  loc_00488B5F: lea ecx, var_24
  loc_00488B62: push ecx
  loc_00488B63: push 00000002h
  loc_00488B65: call [004012C8h] ; __vbaFreeStrList
  loc_00488B6B: add esp, 0000000Ch
  loc_00488B6E: lea edx, var_30
  loc_00488B71: push edx
  loc_00488B72: lea eax, var_2C
  loc_00488B75: push eax
  loc_00488B76: push 00000002h
  loc_00488B78: call [00401058h] ; __vbaFreeObjList
  loc_00488B7E: add esp, 0000000Ch
  loc_00488B81: lea ecx, var_70
  loc_00488B84: push ecx
  loc_00488B85: lea edx, var_60
  loc_00488B88: push edx
  loc_00488B89: lea eax, var_50
  loc_00488B8C: push eax
  loc_00488B8D: lea ecx, var_40
  loc_00488B90: push ecx
  loc_00488B91: push 00000004h
  loc_00488B93: call [0040104Ch] ; __vbaFreeVarList
  loc_00488B99: add esp, 00000014h
  loc_00488B9C: ret
  loc_00488B9D: ret
  loc_00488B9E: mov edx, arg_8
  loc_00488BA1: mov eax, [edx]
  loc_00488BA3: mov ecx, arg_8
  loc_00488BA6: push ecx
  loc_00488BA7: call [eax+00000008h]
  loc_00488BAA: mov eax, var_10
  loc_00488BAD: mov ecx, var_20
  loc_00488BB0: mov fs:[00000000h], ecx
  loc_00488BB7: pop edi
  loc_00488BB8: pop esi
  loc_00488BB9: pop ebx
  loc_00488BBA: mov esp, ebp
  loc_00488BBC: pop ebp
  loc_00488BBD: retn 0004h
End Sub

Private Sub Proc_6_3_488BC0() '488BC0
  loc_00488BC0: push ebp
  loc_00488BC1: mov ebp, esp
  loc_00488BC3: sub esp, 00000018h
  loc_00488BC6: push 0040C696h ; __vbaExceptHandler
  loc_00488BCB: mov eax, fs:[00000000h]
  loc_00488BD1: push eax
  loc_00488BD2: mov fs:[00000000h], esp
  loc_00488BD9: mov eax, 000000FCh
  loc_00488BDE: call 0040C690h ; __vbaChkstk
  loc_00488BE3: push ebx
  loc_00488BE4: push esi
  loc_00488BE5: push edi
  loc_00488BE6: mov var_18, esp
  loc_00488BE9: mov var_14, 00403048h
  loc_00488BF0: mov var_10, 00000000h
  loc_00488BF7: mov var_C, 00000000h
  loc_00488BFE: mov var_4, 00000001h
  loc_00488C05: mov var_4, 00000002h
  loc_00488C0C: push 00000001h
  loc_00488C0E: call [004010F8h] ; __vbaOnError
  loc_00488C14: mov var_4, 00000004h
  loc_00488C1B: push 0041A6ECh
  loc_00488C20: call [004011ECh] ; __vbaNew
  loc_00488C26: push eax
  loc_00488C27: lea eax, var_34
  loc_00488C2A: push eax
  loc_00488C2B: call [004010FCh] ; __vbaObjSet
  loc_00488C31: push eax
  loc_00488C32: mov ecx, arg_8
  loc_00488C35: add ecx, 00000048h
  loc_00488C38: push ecx
  loc_00488C39: call [00401108h] ; __vbaObjSetAddref
  loc_00488C3F: lea ecx, var_34
  loc_00488C42: call [004013ACh] ; __vbaFreeObj
  loc_00488C48: mov var_4, 00000006h
  loc_00488C4F: mov edx, arg_8
  loc_00488C52: mov eax, [edx+00000048h]
  loc_00488C55: push eax
  loc_00488C56: lea ecx, var_D4
  loc_00488C5C: push ecx
  loc_00488C5D: call [00401108h] ; __vbaObjSetAddref
  loc_00488C63: mov var_4, 00000008h
  loc_00488C6A: cmp [004DC0A8h], 00000000h
  loc_00488C71: jnz 00488C8Fh
  loc_00488C73: push 004DC0A8h
  loc_00488C78: push 00419654h
  loc_00488C7D: call [0040129Ch] ; __vbaNew2
  loc_00488C83: mov var_F0, 004DC0A8h
  loc_00488C8D: jmp 00488C99h
  loc_00488C8F: mov var_F0, 004DC0A8h
  loc_00488C99: mov edx, var_F0
  loc_00488C9F: mov eax, [edx]
  loc_00488CA1: mov var_84, eax
  loc_00488CA7: mov var_8C, 00000009h
  loc_00488CB1: mov eax, 00000010h
  loc_00488CB6: call 0040C690h ; __vbaChkstk
  loc_00488CBB: mov ecx, esp
  loc_00488CBD: mov edx, var_8C
  loc_00488CC3: mov [ecx], edx
  loc_00488CC5: mov eax, var_88
  loc_00488CCB: mov [ecx+00000004h], eax
  loc_00488CCE: mov edx, var_84
  loc_00488CD4: mov [ecx+00000008h], edx
  loc_00488CD7: mov eax, var_80
  loc_00488CDA: mov [ecx+0000000Ch], eax
  loc_00488CDD: mov ecx, var_D4
  loc_00488CE3: mov edx, [ecx]
  loc_00488CE5: mov eax, var_D4
  loc_00488CEB: push eax
  loc_00488CEC: call [edx+0000002Ch]
  loc_00488CEF: fnclex
  loc_00488CF1: mov var_C4, eax
  loc_00488CF7: cmp var_C4, 00000000h
  loc_00488CFE: jge 00488D23h
  loc_00488D00: push 0000002Ch
  loc_00488D02: push 00419CCCh
  loc_00488D07: mov ecx, var_D4
  loc_00488D0D: push ecx
  loc_00488D0E: mov edx, var_C4
  loc_00488D14: push edx
  loc_00488D15: call [004010A8h] ; __vbaHresultCheckObj
  loc_00488D1B: mov var_F4, eax
  loc_00488D21: jmp 00488D2Dh
  loc_00488D23: mov var_F4, 00000000h
  loc_00488D2D: mov var_4, 0000000Ah
  loc_00488D34: push 00000003h
  loc_00488D36: mov eax, var_D4
  loc_00488D3C: mov ecx, [eax]
  loc_00488D3E: mov edx, var_D4
  loc_00488D44: push edx
  loc_00488D45: call [ecx+000000F0h]
  loc_00488D4B: fnclex
  loc_00488D4D: mov var_C4, eax
  loc_00488D53: cmp var_C4, 00000000h
  loc_00488D5A: jge 00488D82h
  loc_00488D5C: push 000000F0h
  loc_00488D61: push 00419CCCh
  loc_00488D66: mov eax, var_D4
  loc_00488D6C: push eax
  loc_00488D6D: mov ecx, var_C4
  loc_00488D73: push ecx
  loc_00488D74: call [004010A8h] ; __vbaHresultCheckObj
  loc_00488D7A: mov var_F8, eax
  loc_00488D80: jmp 00488D8Ch
  loc_00488D82: mov var_F8, 00000000h
  loc_00488D8C: mov var_4, 0000000Ch
  loc_00488D93: push 00000001h
  loc_00488D95: mov edx, var_D4
  loc_00488D9B: mov eax, [edx]
  loc_00488D9D: mov ecx, var_D4
  loc_00488DA3: push ecx
  loc_00488DA4: call [eax+0000004Ch]
  loc_00488DA7: fnclex
  loc_00488DA9: mov var_C4, eax
  loc_00488DAF: cmp var_C4, 00000000h
  loc_00488DB6: jge 00488DDBh
  loc_00488DB8: push 0000004Ch
  loc_00488DBA: push 00419CCCh
  loc_00488DBF: mov edx, var_D4
  loc_00488DC5: push edx
  loc_00488DC6: mov eax, var_C4
  loc_00488DCC: push eax
  loc_00488DCD: call [004010A8h] ; __vbaHresultCheckObj
  loc_00488DD3: mov var_FC, eax
  loc_00488DD9: jmp 00488DE5h
  loc_00488DDB: mov var_FC, 00000000h
  loc_00488DE5: mov var_4, 0000000Eh
  loc_00488DEC: push 00000004h
  loc_00488DEE: mov ecx, var_D4
  loc_00488DF4: mov edx, [ecx]
  loc_00488DF6: mov eax, var_D4
  loc_00488DFC: push eax
  loc_00488DFD: call [edx+0000005Ch]
  loc_00488E00: fnclex
  loc_00488E02: mov var_C4, eax
  loc_00488E08: cmp var_C4, 00000000h
  loc_00488E0F: jge 00488E34h
  loc_00488E11: push 0000005Ch
  loc_00488E13: push 00419CCCh
  loc_00488E18: mov ecx, var_D4
  loc_00488E1E: push ecx
  loc_00488E1F: mov edx, var_C4
  loc_00488E25: push edx
  loc_00488E26: call [004010A8h] ; __vbaHresultCheckObj
  loc_00488E2C: mov var_100, eax
  loc_00488E32: jmp 00488E3Eh
  loc_00488E34: mov var_100, 00000000h
  loc_00488E3E: mov var_4, 00000010h
  loc_00488E45: mov eax, arg_C
  loc_00488E48: mov ecx, [eax]
  loc_00488E4A: mov var_94, ecx
  loc_00488E50: mov edx, [eax+00000004h]
  loc_00488E53: mov var_90, edx
  loc_00488E59: mov var_9C, 00008007h
  loc_00488E63: mov var_8C, 00000000h
  loc_00488E6D: lea eax, var_9C
  loc_00488E73: push eax
  loc_00488E74: lea ecx, var_8C
  loc_00488E7A: push ecx
  loc_00488E7B: call [00401198h] ; __vbaVarTstEq
  loc_00488E81: movsx edx, ax
  loc_00488E84: test edx, edx
  loc_00488E86: jz 00488EE9h
  loc_00488E88: mov var_4, 00000012h
  loc_00488E8F: push 0041C90Ch ; "Select Top 0 * From Programacao"
  loc_00488E94: mov eax, var_D4
  loc_00488E9A: mov ecx, [eax]
  loc_00488E9C: mov edx, var_D4
  loc_00488EA2: push edx
  loc_00488EA3: call [ecx+00000070h]
  loc_00488EA6: fnclex
  loc_00488EA8: mov var_C4, eax
  loc_00488EAE: cmp var_C4, 00000000h
  loc_00488EB5: jge 00488EDAh
  loc_00488EB7: push 00000070h
  loc_00488EB9: push 00419CCCh
  loc_00488EBE: mov eax, var_D4
  loc_00488EC4: push eax
  loc_00488EC5: mov ecx, var_C4
  loc_00488ECB: push ecx
  loc_00488ECC: call [004010A8h] ; __vbaHresultCheckObj
  loc_00488ED2: mov var_104, eax
  loc_00488ED8: jmp 00488EE4h
  loc_00488EDA: mov var_104, 00000000h
  loc_00488EE4: jmp 00489012h
  loc_00488EE9: mov var_4, 00000016h
  loc_00488EF0: push 00000000h
  loc_00488EF2: push 00000000h
  loc_00488EF4: push 00000001h
  loc_00488EF6: push 00000000h
  loc_00488EF8: lea edx, var_7C
  loc_00488EFB: push edx
  loc_00488EFC: push 00000010h
  loc_00488EFE: push 00000880h
  loc_00488F03: call [004011E0h] ; __vbaRedim
  loc_00488F09: add esp, 0000001Ch
  loc_00488F0C: mov eax, arg_C
  loc_00488F0F: mov var_84, eax
  loc_00488F15: mov var_8C, 00004007h
  loc_00488F1F: lea edx, var_8C
  loc_00488F25: mov ecx, var_7C
  loc_00488F28: xor eax, eax
  loc_00488F2A: sub eax, [ecx+00000014h]
  loc_00488F2D: shl eax, 04h
  loc_00488F30: mov ecx, var_7C
  loc_00488F33: mov ecx, [ecx+0000000Ch]
  loc_00488F36: add ecx, eax
  loc_00488F38: call [00401168h] ; __vbaVarZero
  loc_00488F3E: lea edx, var_7C
  loc_00488F41: push edx
  loc_00488F42: call 004AE990h
  loc_00488F47: mov edx, eax
  loc_00488F49: lea ecx, var_24
  loc_00488F4C: call [00401358h] ; __vbaStrMove
  loc_00488F52: lea eax, var_7C
  loc_00488F55: push eax
  loc_00488F56: push 00000000h
  loc_00488F58: call [00401154h] ; __vbaErase
  loc_00488F5E: push 0041C950h ; "Select * From Programacao "
  loc_00488F63: push 0041C98Ch ; "Where Data >= "
  loc_00488F68: call [00401084h] ; __vbaStrCat
  loc_00488F6E: mov edx, eax
  loc_00488F70: lea ecx, var_28
  loc_00488F73: call [00401358h] ; __vbaStrMove
  loc_00488F79: push eax
  loc_00488F7A: mov ecx, var_24
  loc_00488F7D: push ecx
  loc_00488F7E: call [00401084h] ; __vbaStrCat
  loc_00488F84: mov edx, eax
  loc_00488F86: lea ecx, var_2C
  loc_00488F89: call [00401358h] ; __vbaStrMove
  loc_00488F8F: push eax
  loc_00488F90: push 0041C9B0h ; " Order By Data"
  loc_00488F95: call [00401084h] ; __vbaStrCat
  loc_00488F9B: mov edx, eax
  loc_00488F9D: lea ecx, var_30
  loc_00488FA0: call [00401358h] ; __vbaStrMove
  loc_00488FA6: push eax
  loc_00488FA7: mov edx, var_D4
  loc_00488FAD: mov eax, [edx]
  loc_00488FAF: mov ecx, var_D4
  loc_00488FB5: push ecx
  loc_00488FB6: call [eax+00000070h]
  loc_00488FB9: fnclex
  loc_00488FBB: mov var_C4, eax
  loc_00488FC1: cmp var_C4, 00000000h
  loc_00488FC8: jge 00488FEDh
  loc_00488FCA: push 00000070h
  loc_00488FCC: push 00419CCCh
  loc_00488FD1: mov edx, var_D4
  loc_00488FD7: push edx
  loc_00488FD8: mov eax, var_C4
  loc_00488FDE: push eax
  loc_00488FDF: call [004010A8h] ; __vbaHresultCheckObj
  loc_00488FE5: mov var_108, eax
  loc_00488FEB: jmp 00488FF7h
  loc_00488FED: mov var_108, 00000000h
  loc_00488FF7: lea ecx, var_30
  loc_00488FFA: push ecx
  loc_00488FFB: lea edx, var_2C
  loc_00488FFE: push edx
  loc_00488FFF: lea eax, var_24
  loc_00489002: push eax
  loc_00489003: lea ecx, var_28
  loc_00489006: push ecx
  loc_00489007: push 00000004h
  loc_00489009: call [004012C8h] ; __vbaFreeStrList
  loc_0048900F: add esp, 00000014h
  loc_00489012: mov var_4, 0000001Ah
  loc_00489019: mov var_94, 80020004h
  loc_00489023: mov var_9C, 0000000Ah
  loc_0048902D: mov var_84, 80020004h
  loc_00489037: mov var_8C, 0000000Ah
  loc_00489041: push FFFFFFFFh
  loc_00489043: push FFFFFFFFh
  loc_00489045: push FFFFFFFFh
  loc_00489047: mov eax, 00000010h
  loc_0048904C: call 0040C690h ; __vbaChkstk
  loc_00489051: mov edx, esp
  loc_00489053: mov eax, var_9C
  loc_00489059: mov [edx], eax
  loc_0048905B: mov ecx, var_98
  loc_00489061: mov [edx+00000004h], ecx
  loc_00489064: mov eax, var_94
  loc_0048906A: mov [edx+00000008h], eax
  loc_0048906D: mov ecx, var_90
  loc_00489073: mov [edx+0000000Ch], ecx
  loc_00489076: mov eax, 00000010h
  loc_0048907B: call 0040C690h ; __vbaChkstk
  loc_00489080: mov edx, esp
  loc_00489082: mov eax, var_8C
  loc_00489088: mov [edx], eax
  loc_0048908A: mov ecx, var_88
  loc_00489090: mov [edx+00000004h], ecx
  loc_00489093: mov eax, var_84
  loc_00489099: mov [edx+00000008h], eax
  loc_0048909C: mov ecx, var_80
  loc_0048909F: mov [edx+0000000Ch], ecx
  loc_004890A2: mov edx, var_D4
  loc_004890A8: mov eax, [edx]
  loc_004890AA: mov ecx, var_D4
  loc_004890B0: push ecx
  loc_004890B1: call [eax+000000A0h]
  loc_004890B7: fnclex
  loc_004890B9: mov var_C4, eax
  loc_004890BF: cmp var_C4, 00000000h
  loc_004890C6: jge 004890EEh
  loc_004890C8: push 000000A0h
  loc_004890CD: push 00419CCCh
  loc_004890D2: mov edx, var_D4
  loc_004890D8: push edx
  loc_004890D9: mov eax, var_C4
  loc_004890DF: push eax
  loc_004890E0: call [004010A8h] ; __vbaHresultCheckObj
  loc_004890E6: mov var_10C, eax
  loc_004890EC: jmp 004890F8h
  loc_004890EE: mov var_10C, 00000000h
  loc_004890F8: mov var_4, 0000001Ch
  loc_004890FF: mov var_40, 00000000h
  loc_00489106: mov var_48, 00000009h
  loc_0048910D: mov eax, 00000010h
  loc_00489112: call 0040C690h ; __vbaChkstk
  loc_00489117: mov ecx, esp
  loc_00489119: mov edx, var_48
  loc_0048911C: mov [ecx], edx
  loc_0048911E: mov eax, var_44
  loc_00489121: mov [ecx+00000004h], eax
  loc_00489124: mov edx, var_40
  loc_00489127: mov [ecx+00000008h], edx
  loc_0048912A: mov eax, var_3C
  loc_0048912D: mov [ecx+0000000Ch], eax
  loc_00489130: mov ecx, var_D4
  loc_00489136: mov edx, [ecx]
  loc_00489138: mov eax, var_D4
  loc_0048913E: push eax
  loc_0048913F: call [edx+0000002Ch]
  loc_00489142: fnclex
  loc_00489144: mov var_C4, eax
  loc_0048914A: cmp var_C4, 00000000h
  loc_00489151: jge 00489176h
  loc_00489153: push 0000002Ch
  loc_00489155: push 00419CCCh
  loc_0048915A: mov ecx, var_D4
  loc_00489160: push ecx
  loc_00489161: mov edx, var_C4
  loc_00489167: push edx
  loc_00489168: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048916E: mov var_110, eax
  loc_00489174: jmp 00489180h
  loc_00489176: mov var_110, 00000000h
  loc_00489180: lea ecx, var_48
  loc_00489183: call [00401034h] ; __vbaFreeVar
  loc_00489189: mov var_4, 0000001Eh
  loc_00489190: push 00000000h
  loc_00489192: lea eax, var_D4
  loc_00489198: push eax
  loc_00489199: call [00401108h] ; __vbaObjSetAddref
  loc_0048919F: mov var_4, 00000020h
  loc_004891A6: mov ecx, arg_8
  loc_004891A9: mov edx, [ecx+00000048h]
  loc_004891AC: mov var_84, edx
  loc_004891B2: mov var_8C, 00000009h
  loc_004891BC: mov eax, 00000010h
  loc_004891C1: call 0040C690h ; __vbaChkstk
  loc_004891C6: mov eax, esp
  loc_004891C8: mov ecx, var_8C
  loc_004891CE: mov [eax], ecx
  loc_004891D0: mov edx, var_88
  loc_004891D6: mov [eax+00000004h], edx
  loc_004891D9: mov ecx, var_84
  loc_004891DF: mov [eax+00000008h], ecx
  loc_004891E2: mov edx, var_80
  loc_004891E5: mov [eax+0000000Ch], edx
  loc_004891E8: push 00000000h
  loc_004891EA: push 00000009h
  loc_004891EC: mov eax, arg_8
  loc_004891EF: mov ecx, [eax]
  loc_004891F1: mov edx, arg_8
  loc_004891F4: push edx
  loc_004891F5: call [ecx+00000304h]
  loc_004891FB: push eax
  loc_004891FC: lea eax, var_34
  loc_004891FF: push eax
  loc_00489200: call [004010FCh] ; __vbaObjSet
  loc_00489206: push eax
  loc_00489207: call [0040124Ch] ; __vbaLateIdStAd
  loc_0048920D: add esp, 0000001Ch
  loc_00489210: lea ecx, var_34
  loc_00489213: call [004013ACh] ; __vbaFreeObj
  loc_00489219: jmp 0048941Bh
  loc_0048921E: mov var_4, 00000023h
  loc_00489225: mov edx, 0041C8F0h ; "Abre_rsGrid"
  loc_0048922A: lea ecx, var_28
  loc_0048922D: call [004012B8h] ; __vbaStrCopy
  loc_00489233: mov edx, 00418498h ; "frmSelecConfig"
  loc_00489238: lea ecx, var_24
  loc_0048923B: call [004012B8h] ; __vbaStrCopy
  loc_00489241: lea ecx, var_28
  loc_00489244: push ecx
  loc_00489245: lea edx, var_24
  loc_00489248: push edx
  loc_00489249: call 004D89D0h
  loc_0048924E: mov var_D8, eax
  loc_00489254: lea eax, var_28
  loc_00489257: push eax
  loc_00489258: lea ecx, var_24
  loc_0048925B: push ecx
  loc_0048925C: push 00000002h
  loc_0048925E: call [004012C8h] ; __vbaFreeStrList
  loc_00489264: add esp, 0000000Ch
  loc_00489267: mov edx, var_D8
  loc_0048926D: mov var_114, edx
  loc_00489273: cmp var_114, 00000003h
  loc_0048927A: jz 004892A0h
  loc_0048927C: cmp var_114, 00000004h
  loc_00489283: jz 004893FBh
  loc_00489289: cmp var_114, 00000005h
  loc_00489290: jz 0048940Ch
  loc_00489296: jmp 0048941Bh
  loc_0048929B: jmp 0048941Bh
  loc_004892A0: mov var_4, 00000025h
  loc_004892A7: call [004012DCh] ; rtcErrObj
  loc_004892AD: push eax
  loc_004892AE: lea eax, var_38
  loc_004892B1: push eax
  loc_004892B2: call [004010FCh] ; __vbaObjSet
  loc_004892B8: mov var_CC, eax
  loc_004892BE: mov var_70, 80020004h
  loc_004892C5: mov var_78, 0000000Ah
  loc_004892CC: mov var_60, 80020004h
  loc_004892D3: mov var_68, 0000000Ah
  loc_004892DA: mov var_50, 80020004h
  loc_004892E1: mov var_58, 0000000Ah
  loc_004892E8: mov var_40, 80020004h
  loc_004892EF: mov var_48, 0000000Ah
  loc_004892F6: call [004012DCh] ; rtcErrObj
  loc_004892FC: push eax
  loc_004892FD: lea ecx, var_34
  loc_00489300: push ecx
  loc_00489301: call [004010FCh] ; __vbaObjSet
  loc_00489307: mov var_C4, eax
  loc_0048930D: lea edx, var_C0
  loc_00489313: push edx
  loc_00489314: mov eax, var_C4
  loc_0048931A: mov ecx, [eax]
  loc_0048931C: mov edx, var_C4
  loc_00489322: push edx
  loc_00489323: call [ecx+0000001Ch]
  loc_00489326: fnclex
  loc_00489328: mov var_C8, eax
  loc_0048932E: cmp var_C8, 00000000h
  loc_00489335: jge 0048935Ah
  loc_00489337: push 0000001Ch
  loc_00489339: push 004188D4h
  loc_0048933E: mov eax, var_C4
  loc_00489344: push eax
  loc_00489345: mov ecx, var_C8
  loc_0048934B: push ecx
  loc_0048934C: call [004010A8h] ; __vbaHresultCheckObj
  loc_00489352: mov var_118, eax
  loc_00489358: jmp 00489364h
  loc_0048935A: mov var_118, 00000000h
  loc_00489364: lea edx, var_78
  loc_00489367: push edx
  loc_00489368: lea eax, var_68
  loc_0048936B: push eax
  loc_0048936C: lea ecx, var_58
  loc_0048936F: push ecx
  loc_00489370: lea edx, var_48
  loc_00489373: push edx
  loc_00489374: mov eax, var_C0
  loc_0048937A: push eax
  loc_0048937B: mov ecx, var_CC
  loc_00489381: mov edx, [ecx]
  loc_00489383: mov eax, var_CC
  loc_00489389: push eax
  loc_0048938A: call [edx+00000044h]
  loc_0048938D: fnclex
  loc_0048938F: mov var_D0, eax
  loc_00489395: cmp var_D0, 00000000h
  loc_0048939C: jge 004893C1h
  loc_0048939E: push 00000044h
  loc_004893A0: push 004188D4h
  loc_004893A5: mov ecx, var_CC
  loc_004893AB: push ecx
  loc_004893AC: mov edx, var_D0
  loc_004893B2: push edx
  loc_004893B3: call [004010A8h] ; __vbaHresultCheckObj
  loc_004893B9: mov var_11C, eax
  loc_004893BF: jmp 004893CBh
  loc_004893C1: mov var_11C, 00000000h
  loc_004893CB: lea eax, var_38
  loc_004893CE: push eax
  loc_004893CF: lea ecx, var_34
  loc_004893D2: push ecx
  loc_004893D3: push 00000002h
  loc_004893D5: call [00401058h] ; __vbaFreeObjList
  loc_004893DB: add esp, 0000000Ch
  loc_004893DE: lea edx, var_78
  loc_004893E1: push edx
  loc_004893E2: lea eax, var_68
  loc_004893E5: push eax
  loc_004893E6: lea ecx, var_58
  loc_004893E9: push ecx
  loc_004893EA: lea edx, var_48
  loc_004893ED: push edx
  loc_004893EE: push 00000004h
  loc_004893F0: call [0040104Ch] ; __vbaFreeVarList
  loc_004893F6: add esp, 00000014h
  loc_004893F9: jmp 0048941Bh
  loc_004893FB: mov var_4, 00000027h
  loc_00489402: push FFFFFFFEh
  loc_00489404: call [0040107Ch] ; __vbaResume
  loc_0048940A: jmp 0048941Bh
  loc_0048940C: mov var_4, 00000029h
  loc_00489413: push FFFFFFFFh
  loc_00489415: call [0040107Ch] ; __vbaResume
  loc_0048941B: call [004010E0h] ; __vbaExitProc
  loc_00489421: fwait
  loc_00489422: push 0048948Ch
  loc_00489427: jmp 0048947Fh
  loc_00489429: lea eax, var_30
  loc_0048942C: push eax
  loc_0048942D: lea ecx, var_2C
  loc_00489430: push ecx
  loc_00489431: lea edx, var_28
  loc_00489434: push edx
  loc_00489435: lea eax, var_24
  loc_00489438: push eax
  loc_00489439: push 00000004h
  loc_0048943B: call [004012C8h] ; __vbaFreeStrList
  loc_00489441: add esp, 00000014h
  loc_00489444: lea ecx, var_38
  loc_00489447: push ecx
  loc_00489448: lea edx, var_34
  loc_0048944B: push edx
  loc_0048944C: push 00000002h
  loc_0048944E: call [00401058h] ; __vbaFreeObjList
  loc_00489454: add esp, 0000000Ch
  loc_00489457: lea eax, var_78
  loc_0048945A: push eax
  loc_0048945B: lea ecx, var_68
  loc_0048945E: push ecx
  loc_0048945F: lea edx, var_58
  loc_00489462: push edx
  loc_00489463: lea eax, var_48
  loc_00489466: push eax
  loc_00489467: push 00000004h
  loc_00489469: call [0040104Ch] ; __vbaFreeVarList
  loc_0048946F: add esp, 00000014h
  loc_00489472: lea ecx, var_7C
  loc_00489475: push ecx
  loc_00489476: push 00000000h
  loc_00489478: call [004010C4h] ; __vbaAryDestruct
  loc_0048947E: ret
  loc_0048947F: lea ecx, var_D4
  loc_00489485: call [004013ACh] ; __vbaFreeObj
  loc_0048948B: ret
  loc_0048948C: xor eax, eax
  loc_0048948E: mov ecx, var_20
  loc_00489491: mov fs:[00000000h], ecx
  loc_00489498: pop edi
  loc_00489499: pop esi
  loc_0048949A: pop ebx
  loc_0048949B: mov esp, ebp
  loc_0048949D: pop ebp
  loc_0048949E: retn 000Ch
End Sub

Private Sub Proc_6_4_4894B0() '4894B0
  loc_004894B0: push ebp
  loc_004894B1: mov ebp, esp
  loc_004894B3: sub esp, 00000008h
  loc_004894B6: push 0040C696h ; __vbaExceptHandler
  loc_004894BB: mov eax, fs:[00000000h]
  loc_004894C1: push eax
  loc_004894C2: mov fs:[00000000h], esp
  loc_004894C9: sub esp, 000000C4h
  loc_004894CF: push ebx
  loc_004894D0: push esi
  loc_004894D1: push edi
  loc_004894D2: mov var_8, esp
  loc_004894D5: mov var_4, 00403190h
  loc_004894DC: xor esi, esi
  loc_004894DE: lea eax, var_28
  loc_004894E1: push esi
  loc_004894E2: push 00000009h
  loc_004894E4: push 00000001h
  loc_004894E6: push esi
  loc_004894E7: push eax
  loc_004894E8: push 00000010h
  loc_004894EA: push 00000880h
  loc_004894EF: mov var_14, esi
  loc_004894F2: mov var_24, esi
  loc_004894F5: mov var_28, esi
  loc_004894F8: mov var_38, esi
  loc_004894FB: mov var_48, esi
  loc_004894FE: mov var_58, esi
  loc_00489501: mov var_68, esi
  loc_00489504: mov var_78, esi
  loc_00489507: mov var_88, esi
  loc_0048950D: mov var_98, esi
  loc_00489513: mov var_A8, esi
  loc_00489519: mov var_B8, esi
  loc_0048951F: mov var_C8, esi
  loc_00489525: call [004011E0h] ; __vbaRedim
  loc_0048952B: mov eax, var_28
  loc_0048952E: mov var_30, 0041C9D4h ; "rsGrid"
  loc_00489535: mov var_38, 00000008h
  loc_0048953C: add esp, 0000001Ch
  loc_0048953F: mov ecx, [eax+00000014h]
  loc_00489542: lea edx, var_38
  loc_00489545: shl ecx, 04h
  loc_00489548: mov edi, ecx
  loc_0048954A: mov ecx, [eax+0000000Ch]
  loc_0048954D: sub ecx, edi
  loc_0048954F: mov edi, [00401330h] ; __vbaVarCopy
  loc_00489555: call edi
  loc_00489557: mov ebx, arg_8
  loc_0048955A: mov edx, [ebx+00000048h]
  loc_0048955D: lea eax, [ebx+00000048h]
  loc_00489560: mov var_D0, eax
  loc_00489566: lea eax, var_14
  loc_00489569: push edx
  loc_0048956A: push eax
  loc_0048956B: call [00401108h] ; __vbaObjSetAddref
  loc_00489571: mov eax, var_28
  loc_00489574: lea ecx, var_14
  loc_00489577: mov var_40, ecx
  loc_0048957A: mov var_48, 00004009h
  loc_00489581: mov ecx, [eax+00000014h]
  loc_00489584: lea edx, var_48
  loc_00489587: shl ecx, 04h
  loc_0048958A: mov var_D4, ecx
  loc_00489590: mov ecx, [eax+0000000Ch]
  loc_00489593: mov eax, var_D4
  loc_00489599: sub ecx, eax
  loc_0048959B: add ecx, 00000010h
  loc_0048959E: call [00401168h] ; __vbaVarZero
  loc_004895A4: mov eax, var_28
  loc_004895A7: mov ecx, 00000002h
  loc_004895AC: mov var_50, 0041C9E8h ; "Fl_Cancelou"
  loc_004895B3: mov var_58, 00000008h
  loc_004895BA: sub ecx, [eax+00000014h]
  loc_004895BD: lea edx, var_58
  loc_004895C0: shl ecx, 04h
  loc_004895C3: add ecx, [eax+0000000Ch]
  loc_004895C6: call edi
  loc_004895C8: mov eax, var_28
  loc_004895CB: lea ecx, [ebx+00000034h]
  loc_004895CE: mov var_60, ecx
  loc_004895D1: mov ecx, 00000003h
  loc_004895D6: mov var_68, 0000400Bh
  loc_004895DD: sub ecx, [eax+00000014h]
  loc_004895E0: lea edx, var_68
  loc_004895E3: shl ecx, 04h
  loc_004895E6: add ecx, [eax+0000000Ch]
  loc_004895E9: call [00401168h] ; __vbaVarZero
  loc_004895EF: mov var_70, 0041CA04h ; "Dt"
  loc_004895F6: mov eax, var_28
  loc_004895F9: mov ecx, 00000004h
  loc_004895FE: mov var_78, 00000008h
  loc_00489605: lea edx, var_78
  loc_00489608: sub ecx, [eax+00000014h]
  loc_0048960B: shl ecx, 04h
  loc_0048960E: add ecx, [eax+0000000Ch]
  loc_00489611: call edi
  loc_00489613: mov eax, var_28
  loc_00489616: lea edx, [ebx+00000038h]
  loc_00489619: mov ecx, 00000005h
  loc_0048961E: mov var_80, edx
  loc_00489621: mov var_88, 00004007h
  loc_0048962B: sub ecx, [eax+00000014h]
  loc_0048962E: lea edx, var_88
  loc_00489634: shl ecx, 04h
  loc_00489637: add ecx, [eax+0000000Ch]
  loc_0048963A: call [00401168h] ; __vbaVarZero
  loc_00489640: mov eax, var_28
  loc_00489643: mov ecx, 00000006h
  loc_00489648: mov var_90, 0041C678h ; "Cd_Rodada"
  loc_00489652: mov var_98, 00000008h
  loc_0048965C: sub ecx, [eax+00000014h]
  loc_0048965F: lea edx, var_98
  loc_00489665: shl ecx, 04h
  loc_00489668: add ecx, [eax+0000000Ch]
  loc_0048966B: call edi
  loc_0048966D: lea eax, [ebx+00000040h]
  loc_00489670: mov ecx, 00000007h
  loc_00489675: mov var_A0, eax
  loc_0048967B: mov eax, var_28
  loc_0048967E: mov var_A8, 00004002h
  loc_00489688: lea edx, var_A8
  loc_0048968E: sub ecx, [eax+00000014h]
  loc_00489691: shl ecx, 04h
  loc_00489694: add ecx, [eax+0000000Ch]
  loc_00489697: call [00401168h] ; __vbaVarZero
  loc_0048969D: mov eax, var_28
  loc_004896A0: mov ecx, 00000008h
  loc_004896A5: mov var_B0, 0041C874h ; "ID_Programacao"
  loc_004896AF: mov var_B8, ecx
  loc_004896B5: sub ecx, [eax+00000014h]
  loc_004896B8: lea edx, var_B8
  loc_004896BE: shl ecx, 04h
  loc_004896C1: add ecx, [eax+0000000Ch]
  loc_004896C4: call edi
  loc_004896C6: mov eax, var_28
  loc_004896C9: add ebx, 00000044h
  loc_004896CC: mov var_C0, ebx
  loc_004896D2: mov var_C8, 00004003h
  loc_004896DC: mov edi, [eax+00000014h]
  loc_004896DF: mov ecx, 00000009h
  loc_004896E4: sub ecx, edi
  loc_004896E6: mov edi, [eax+0000000Ch]
  loc_004896E9: shl ecx, 04h
  loc_004896EC: lea edx, var_C8
  loc_004896F2: add ecx, edi
  loc_004896F4: call [00401168h] ; __vbaVarZero
  loc_004896FA: lea ecx, var_28
  loc_004896FD: lea edx, var_24
  loc_00489700: push ecx
  loc_00489701: push edx
  loc_00489702: call [004011F8h] ; rtcArray
  loc_00489708: mov eax, var_14
  loc_0048970B: push 00419CBCh
  loc_00489710: push eax
  loc_00489711: call [0040135Ch] ; __vbaCastObj
  loc_00489717: mov ecx, var_D0
  loc_0048971D: push eax
  loc_0048971E: push ecx
  loc_0048971F: call [004010FCh] ; __vbaObjSet
  loc_00489725: lea edx, var_28
  loc_00489728: push edx
  loc_00489729: push esi
  loc_0048972A: call [00401154h] ; __vbaErase
  loc_00489730: lea edx, var_24
  loc_00489733: mov ecx, 004DC038h
  loc_00489738: call [00401028h] ; __vbaVarMove
  loc_0048973E: lea ecx, var_14
  loc_00489741: call [004013ACh] ; __vbaFreeObj
  loc_00489747: push 0048976Eh
  loc_0048974C: jmp 0048976Dh
  loc_0048974E: lea ecx, var_14
  loc_00489751: call [004013ACh] ; __vbaFreeObj
  loc_00489757: lea ecx, var_24
  loc_0048975A: call [00401034h] ; __vbaFreeVar
  loc_00489760: lea eax, var_28
  loc_00489763: push eax
  loc_00489764: push 00000000h
  loc_00489766: call [004010C4h] ; __vbaAryDestruct
  loc_0048976C: ret
  loc_0048976D: ret
  loc_0048976E: mov ecx, var_10
  loc_00489771: pop edi
  loc_00489772: pop esi
  loc_00489773: xor eax, eax
  loc_00489775: mov fs:[00000000h], ecx
  loc_0048977C: pop ebx
  loc_0048977D: mov esp, ebp
  loc_0048977F: pop ebp
  loc_00489780: retn 0004h
End Sub
