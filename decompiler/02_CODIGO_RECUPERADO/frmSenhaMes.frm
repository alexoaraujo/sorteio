VERSION 5.00
Begin VB.Form frmSenhaMes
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
  Begin VB.CommandButton cmdOK
    Caption = "&OK"
    Left = 2400
    Top = 600
    Width = 735
    Height = 375
    TabIndex = 1
    Default = -1  'True
  End
  Begin VB.TextBox txtSenha
    Left = 120
    Top = 120
    Width = 3015
    Height = 375
    TabIndex = 0
  End
End

Attribute VB_Name = "frmSenhaMes"

Public Tentativa As Integer


Private Sub Form_Load() '490700
  loc_00490700: push ebp
  loc_00490701: mov ebp, esp
  loc_00490703: sub esp, 00000018h
  loc_00490706: push 0040C696h ; __vbaExceptHandler
  loc_0049070B: mov eax, fs:[00000000h]
  loc_00490711: push eax
  loc_00490712: mov fs:[00000000h], esp
  loc_00490719: mov eax, 000000D0h
  loc_0049071E: call 0040C690h ; __vbaChkstk
  loc_00490723: push ebx
  loc_00490724: push esi
  loc_00490725: push edi
  loc_00490726: mov var_18, esp
  loc_00490729: mov var_14, 00403D50h
  loc_00490730: mov eax, arg_8
  loc_00490733: and eax, 00000001h
  loc_00490736: mov var_10, eax
  loc_00490739: mov ecx, arg_8
  loc_0049073C: and ecx, FFFFFFFEh
  loc_0049073F: mov arg_8, ecx
  loc_00490742: mov var_C, 00000000h
  loc_00490749: mov edx, arg_8
  loc_0049074C: mov eax, [edx]
  loc_0049074E: mov ecx, arg_8
  loc_00490751: push ecx
  loc_00490752: call [eax+00000004h]
  loc_00490755: mov var_4, 00000001h
  loc_0049075C: mov var_4, 00000002h
  loc_00490763: push 00000001h
  loc_00490765: call [004010F8h] ; __vbaOnError
  loc_0049076B: mov var_4, 00000004h
  loc_00490772: mov edx, arg_8
  loc_00490775: cmp [edx+00000034h], 0001h
  loc_0049077A: jle 0049082Dh
  loc_00490780: mov var_4, 00000006h
  loc_00490787: push 0041CDC4h ; "Senha do Mês ("
  loc_0049078C: mov eax, arg_8
  loc_0049078F: mov cx, [eax+00000034h]
  loc_00490793: push ecx
  loc_00490794: call [0040100Ch] ; __vbaStrI2
  loc_0049079A: mov edx, eax
  loc_0049079C: lea ecx, var_24
  loc_0049079F: call [00401358h] ; __vbaStrMove
  loc_004907A5: push eax
  loc_004907A6: call [00401084h] ; __vbaStrCat
  loc_004907AC: mov edx, eax
  loc_004907AE: lea ecx, var_28
  loc_004907B1: call [00401358h] ; __vbaStrMove
  loc_004907B7: push eax
  loc_004907B8: push 0041CDE8h ; "ª tentativa)"
  loc_004907BD: call [00401084h] ; __vbaStrCat
  loc_004907C3: mov edx, eax
  loc_004907C5: lea ecx, var_2C
  loc_004907C8: call [00401358h] ; __vbaStrMove
  loc_004907CE: push eax
  loc_004907CF: mov edx, arg_8
  loc_004907D2: mov eax, [edx]
  loc_004907D4: mov ecx, arg_8
  loc_004907D7: push ecx
  loc_004907D8: call [eax+00000054h]
  loc_004907DB: fnclex
  loc_004907DD: mov var_BC, eax
  loc_004907E3: cmp var_BC, 00000000h
  loc_004907EA: jge 0049080Ch
  loc_004907EC: push 00000054h
  loc_004907EE: push 0041BD10h
  loc_004907F3: mov edx, arg_8
  loc_004907F6: push edx
  loc_004907F7: mov eax, var_BC
  loc_004907FD: push eax
  loc_004907FE: call [004010A8h] ; __vbaHresultCheckObj
  loc_00490804: mov var_E4, eax
  loc_0049080A: jmp 00490816h
  loc_0049080C: mov var_E4, 00000000h
  loc_00490816: lea ecx, var_2C
  loc_00490819: push ecx
  loc_0049081A: lea edx, var_28
  loc_0049081D: push edx
  loc_0049081E: lea eax, var_24
  loc_00490821: push eax
  loc_00490822: push 00000003h
  loc_00490824: call [004012C8h] ; __vbaFreeStrList
  loc_0049082A: add esp, 00000010h
  loc_0049082D: jmp 00490A2Fh
  loc_00490832: mov var_4, 0000000Bh
  loc_00490839: mov edx, 00418908h ; "Form_Load"
  loc_0049083E: lea ecx, var_28
  loc_00490841: call [004012B8h] ; __vbaStrCopy
  loc_00490847: mov edx, 004184F4h ; "frmSenhaMes"
  loc_0049084C: lea ecx, var_24
  loc_0049084F: call [004012B8h] ; __vbaStrCopy
  loc_00490855: lea ecx, var_28
  loc_00490858: push ecx
  loc_00490859: lea edx, var_24
  loc_0049085C: push edx
  loc_0049085D: call 004D89D0h
  loc_00490862: mov var_CC, eax
  loc_00490868: lea eax, var_28
  loc_0049086B: push eax
  loc_0049086C: lea ecx, var_24
  loc_0049086F: push ecx
  loc_00490870: push 00000002h
  loc_00490872: call [004012C8h] ; __vbaFreeStrList
  loc_00490878: add esp, 0000000Ch
  loc_0049087B: mov edx, var_CC
  loc_00490881: mov var_E8, edx
  loc_00490887: cmp var_E8, 00000003h
  loc_0049088E: jz 004908B4h
  loc_00490890: cmp var_E8, 00000004h
  loc_00490897: jz 00490A0Fh
  loc_0049089D: cmp var_E8, 00000005h
  loc_004908A4: jz 00490A20h
  loc_004908AA: jmp 00490A2Fh
  loc_004908AF: jmp 00490A2Fh
  loc_004908B4: mov var_4, 0000000Dh
  loc_004908BB: call [004012DCh] ; rtcErrObj
  loc_004908C1: push eax
  loc_004908C2: lea eax, var_34
  loc_004908C5: push eax
  loc_004908C6: call [004010FCh] ; __vbaObjSet
  loc_004908CC: mov var_C4, eax
  loc_004908D2: mov var_6C, 80020004h
  loc_004908D9: mov var_74, 0000000Ah
  loc_004908E0: mov var_5C, 80020004h
  loc_004908E7: mov var_64, 0000000Ah
  loc_004908EE: mov var_4C, 80020004h
  loc_004908F5: mov var_54, 0000000Ah
  loc_004908FC: mov var_3C, 80020004h
  loc_00490903: mov var_44, 0000000Ah
  loc_0049090A: call [004012DCh] ; rtcErrObj
  loc_00490910: push eax
  loc_00490911: lea ecx, var_30
  loc_00490914: push ecx
  loc_00490915: call [004010FCh] ; __vbaObjSet
  loc_0049091B: mov var_BC, eax
  loc_00490921: lea edx, var_B8
  loc_00490927: push edx
  loc_00490928: mov eax, var_BC
  loc_0049092E: mov ecx, [eax]
  loc_00490930: mov edx, var_BC
  loc_00490936: push edx
  loc_00490937: call [ecx+0000001Ch]
  loc_0049093A: fnclex
  loc_0049093C: mov var_C0, eax
  loc_00490942: cmp var_C0, 00000000h
  loc_00490949: jge 0049096Eh
  loc_0049094B: push 0000001Ch
  loc_0049094D: push 004188D4h
  loc_00490952: mov eax, var_BC
  loc_00490958: push eax
  loc_00490959: mov ecx, var_C0
  loc_0049095F: push ecx
  loc_00490960: call [004010A8h] ; __vbaHresultCheckObj
  loc_00490966: mov var_EC, eax
  loc_0049096C: jmp 00490978h
  loc_0049096E: mov var_EC, 00000000h
  loc_00490978: lea edx, var_74
  loc_0049097B: push edx
  loc_0049097C: lea eax, var_64
  loc_0049097F: push eax
  loc_00490980: lea ecx, var_54
  loc_00490983: push ecx
  loc_00490984: lea edx, var_44
  loc_00490987: push edx
  loc_00490988: mov eax, var_B8
  loc_0049098E: push eax
  loc_0049098F: mov ecx, var_C4
  loc_00490995: mov edx, [ecx]
  loc_00490997: mov eax, var_C4
  loc_0049099D: push eax
  loc_0049099E: call [edx+00000044h]
  loc_004909A1: fnclex
  loc_004909A3: mov var_C8, eax
  loc_004909A9: cmp var_C8, 00000000h
  loc_004909B0: jge 004909D5h
  loc_004909B2: push 00000044h
  loc_004909B4: push 004188D4h
  loc_004909B9: mov ecx, var_C4
  loc_004909BF: push ecx
  loc_004909C0: mov edx, var_C8
  loc_004909C6: push edx
  loc_004909C7: call [004010A8h] ; __vbaHresultCheckObj
  loc_004909CD: mov var_F0, eax
  loc_004909D3: jmp 004909DFh
  loc_004909D5: mov var_F0, 00000000h
  loc_004909DF: lea eax, var_34
  loc_004909E2: push eax
  loc_004909E3: lea ecx, var_30
  loc_004909E6: push ecx
  loc_004909E7: push 00000002h
  loc_004909E9: call [00401058h] ; __vbaFreeObjList
  loc_004909EF: add esp, 0000000Ch
  loc_004909F2: lea edx, var_74
  loc_004909F5: push edx
  loc_004909F6: lea eax, var_64
  loc_004909F9: push eax
  loc_004909FA: lea ecx, var_54
  loc_004909FD: push ecx
  loc_004909FE: lea edx, var_44
  loc_00490A01: push edx
  loc_00490A02: push 00000004h
  loc_00490A04: call [0040104Ch] ; __vbaFreeVarList
  loc_00490A0A: add esp, 00000014h
  loc_00490A0D: jmp 00490A2Fh
  loc_00490A0F: mov var_4, 0000000Fh
  loc_00490A16: push FFFFFFFEh
  loc_00490A18: call [0040107Ch] ; __vbaResume
  loc_00490A1E: jmp 00490A2Fh
  loc_00490A20: mov var_4, 00000011h
  loc_00490A27: push FFFFFFFFh
  loc_00490A29: call [0040107Ch] ; __vbaResume
  loc_00490A2F: call [004010E0h] ; __vbaExitProc
  loc_00490A35: push 00490A83h
  loc_00490A3A: jmp 00490A82h
  loc_00490A3C: lea eax, var_2C
  loc_00490A3F: push eax
  loc_00490A40: lea ecx, var_28
  loc_00490A43: push ecx
  loc_00490A44: lea edx, var_24
  loc_00490A47: push edx
  loc_00490A48: push 00000003h
  loc_00490A4A: call [004012C8h] ; __vbaFreeStrList
  loc_00490A50: add esp, 00000010h
  loc_00490A53: lea eax, var_34
  loc_00490A56: push eax
  loc_00490A57: lea ecx, var_30
  loc_00490A5A: push ecx
  loc_00490A5B: push 00000002h
  loc_00490A5D: call [00401058h] ; __vbaFreeObjList
  loc_00490A63: add esp, 0000000Ch
  loc_00490A66: lea edx, var_74
  loc_00490A69: push edx
  loc_00490A6A: lea eax, var_64
  loc_00490A6D: push eax
  loc_00490A6E: lea ecx, var_54
  loc_00490A71: push ecx
  loc_00490A72: lea edx, var_44
  loc_00490A75: push edx
  loc_00490A76: push 00000004h
  loc_00490A78: call [0040104Ch] ; __vbaFreeVarList
  loc_00490A7E: add esp, 00000014h
  loc_00490A81: ret
  loc_00490A82: ret
  loc_00490A83: mov eax, arg_8
  loc_00490A86: mov ecx, [eax]
  loc_00490A88: mov edx, arg_8
  loc_00490A8B: push edx
  loc_00490A8C: call [ecx+00000008h]
  loc_00490A8F: mov eax, var_10
  loc_00490A92: mov ecx, var_20
  loc_00490A95: mov fs:[00000000h], ecx
  loc_00490A9C: pop edi
  loc_00490A9D: pop esi
  loc_00490A9E: pop ebx
  loc_00490A9F: mov esp, ebp
  loc_00490AA1: pop ebp
  loc_00490AA2: retn 0004h
End Sub

Private Sub cmdOK_Click() '4902C0
  loc_004902C0: push ebp
  loc_004902C1: mov ebp, esp
  loc_004902C3: sub esp, 00000018h
  loc_004902C6: push 0040C696h ; __vbaExceptHandler
  loc_004902CB: mov eax, fs:[00000000h]
  loc_004902D1: push eax
  loc_004902D2: mov fs:[00000000h], esp
  loc_004902D9: mov eax, 000000D8h
  loc_004902DE: call 0040C690h ; __vbaChkstk
  loc_004902E3: push ebx
  loc_004902E4: push esi
  loc_004902E5: push edi
  loc_004902E6: mov var_18, esp
  loc_004902E9: mov var_14, 00403CA8h
  loc_004902F0: mov eax, arg_8
  loc_004902F3: and eax, 00000001h
  loc_004902F6: mov var_10, eax
  loc_004902F9: mov ecx, arg_8
  loc_004902FC: and ecx, FFFFFFFEh
  loc_004902FF: mov arg_8, ecx
  loc_00490302: mov var_C, 00000000h
  loc_00490309: mov edx, arg_8
  loc_0049030C: mov eax, [edx]
  loc_0049030E: mov ecx, arg_8
  loc_00490311: push ecx
  loc_00490312: call [eax+00000004h]
  loc_00490315: mov var_4, 00000001h
  loc_0049031C: mov var_4, 00000002h
  loc_00490323: push 00000001h
  loc_00490325: call [004010F8h] ; __vbaOnError
  loc_0049032B: mov var_4, 00000004h
  loc_00490332: mov edx, arg_8
  loc_00490335: mov eax, [edx]
  loc_00490337: mov ecx, arg_8
  loc_0049033A: push ecx
  loc_0049033B: call [eax+00000300h]
  loc_00490341: push eax
  loc_00490342: lea edx, var_2C
  loc_00490345: push edx
  loc_00490346: call [004010FCh] ; __vbaObjSet
  loc_0049034C: mov var_B8, eax
  loc_00490352: lea eax, var_24
  loc_00490355: push eax
  loc_00490356: mov ecx, var_B8
  loc_0049035C: mov edx, [ecx]
  loc_0049035E: mov eax, var_B8
  loc_00490364: push eax
  loc_00490365: call [edx+000000A0h]
  loc_0049036B: fnclex
  loc_0049036D: mov var_BC, eax
  loc_00490373: cmp var_BC, 00000000h
  loc_0049037A: jge 004903A2h
  loc_0049037C: push 000000A0h
  loc_00490381: push 0041CDB0h
  loc_00490386: mov ecx, var_B8
  loc_0049038C: push ecx
  loc_0049038D: mov edx, var_BC
  loc_00490393: push edx
  loc_00490394: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049039A: mov var_E4, eax
  loc_004903A0: jmp 004903ACh
  loc_004903A2: mov var_E4, 00000000h
  loc_004903AC: mov eax, var_24
  loc_004903AF: mov var_E0, eax
  loc_004903B5: mov var_24, 00000000h
  loc_004903BC: mov edx, var_E0
  loc_004903C2: mov ecx, 004DC180h
  loc_004903C7: call [00401358h] ; __vbaStrMove
  loc_004903CD: lea ecx, var_2C
  loc_004903D0: call [004013ACh] ; __vbaFreeObj
  loc_004903D6: mov var_4, 00000006h
  loc_004903DD: cmp [004DCB20h], 00000000h
  loc_004903E4: jnz 00490402h
  loc_004903E6: push 004DCB20h
  loc_004903EB: push 00419C8Ch
  loc_004903F0: call [0040129Ch] ; __vbaNew2
  loc_004903F6: mov var_E8, 004DCB20h
  loc_00490400: jmp 0049040Ch
  loc_00490402: mov var_E8, 004DCB20h
  loc_0049040C: mov ecx, var_E8
  loc_00490412: mov edx, [ecx]
  loc_00490414: mov var_B8, edx
  loc_0049041A: mov eax, arg_8
  loc_0049041D: push eax
  loc_0049041E: lea ecx, var_2C
  loc_00490421: push ecx
  loc_00490422: call [00401108h] ; __vbaObjSetAddref
  loc_00490428: push eax
  loc_00490429: mov edx, var_B8
  loc_0049042F: mov eax, [edx]
  loc_00490431: mov ecx, var_B8
  loc_00490437: push ecx
  loc_00490438: call [eax+00000010h]
  loc_0049043B: fnclex
  loc_0049043D: mov var_BC, eax
  loc_00490443: cmp var_BC, 00000000h
  loc_0049044A: jge 0049046Fh
  loc_0049044C: push 00000010h
  loc_0049044E: push 00419C7Ch
  loc_00490453: mov edx, var_B8
  loc_00490459: push edx
  loc_0049045A: mov eax, var_BC
  loc_00490460: push eax
  loc_00490461: call [004010A8h] ; __vbaHresultCheckObj
  loc_00490467: mov var_EC, eax
  loc_0049046D: jmp 00490479h
  loc_0049046F: mov var_EC, 00000000h
  loc_00490479: lea ecx, var_2C
  loc_0049047C: call [004013ACh] ; __vbaFreeObj
  loc_00490482: jmp 00490684h
  loc_00490487: mov var_4, 00000009h
  loc_0049048E: mov edx, 004188E8h ; "cmdOK_Click"
  loc_00490493: lea ecx, var_28
  loc_00490496: call [004012B8h] ; __vbaStrCopy
  loc_0049049C: mov edx, 004184F4h ; "frmSenhaMes"
  loc_004904A1: lea ecx, var_24
  loc_004904A4: call [004012B8h] ; __vbaStrCopy
  loc_004904AA: lea ecx, var_28
  loc_004904AD: push ecx
  loc_004904AE: lea edx, var_24
  loc_004904B1: push edx
  loc_004904B2: call 004D89D0h
  loc_004904B7: mov var_C8, eax
  loc_004904BD: lea eax, var_28
  loc_004904C0: push eax
  loc_004904C1: lea ecx, var_24
  loc_004904C4: push ecx
  loc_004904C5: push 00000002h
  loc_004904C7: call [004012C8h] ; __vbaFreeStrList
  loc_004904CD: add esp, 0000000Ch
  loc_004904D0: mov edx, var_C8
  loc_004904D6: mov var_F0, edx
  loc_004904DC: cmp var_F0, 00000003h
  loc_004904E3: jz 00490509h
  loc_004904E5: cmp var_F0, 00000004h
  loc_004904EC: jz 00490664h
  loc_004904F2: cmp var_F0, 00000005h
  loc_004904F9: jz 00490675h
  loc_004904FF: jmp 00490684h
  loc_00490504: jmp 00490684h
  loc_00490509: mov var_4, 0000000Bh
  loc_00490510: call [004012DCh] ; rtcErrObj
  loc_00490516: push eax
  loc_00490517: lea eax, var_30
  loc_0049051A: push eax
  loc_0049051B: call [004010FCh] ; __vbaObjSet
  loc_00490521: mov var_C0, eax
  loc_00490527: mov var_68, 80020004h
  loc_0049052E: mov var_70, 0000000Ah
  loc_00490535: mov var_58, 80020004h
  loc_0049053C: mov var_60, 0000000Ah
  loc_00490543: mov var_48, 80020004h
  loc_0049054A: mov var_50, 0000000Ah
  loc_00490551: mov var_38, 80020004h
  loc_00490558: mov var_40, 0000000Ah
  loc_0049055F: call [004012DCh] ; rtcErrObj
  loc_00490565: push eax
  loc_00490566: lea ecx, var_2C
  loc_00490569: push ecx
  loc_0049056A: call [004010FCh] ; __vbaObjSet
  loc_00490570: mov var_B8, eax
  loc_00490576: lea edx, var_B4
  loc_0049057C: push edx
  loc_0049057D: mov eax, var_B8
  loc_00490583: mov ecx, [eax]
  loc_00490585: mov edx, var_B8
  loc_0049058B: push edx
  loc_0049058C: call [ecx+0000001Ch]
  loc_0049058F: fnclex
  loc_00490591: mov var_BC, eax
  loc_00490597: cmp var_BC, 00000000h
  loc_0049059E: jge 004905C3h
  loc_004905A0: push 0000001Ch
  loc_004905A2: push 004188D4h
  loc_004905A7: mov eax, var_B8
  loc_004905AD: push eax
  loc_004905AE: mov ecx, var_BC
  loc_004905B4: push ecx
  loc_004905B5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004905BB: mov var_F4, eax
  loc_004905C1: jmp 004905CDh
  loc_004905C3: mov var_F4, 00000000h
  loc_004905CD: lea edx, var_70
  loc_004905D0: push edx
  loc_004905D1: lea eax, var_60
  loc_004905D4: push eax
  loc_004905D5: lea ecx, var_50
  loc_004905D8: push ecx
  loc_004905D9: lea edx, var_40
  loc_004905DC: push edx
  loc_004905DD: mov eax, var_B4
  loc_004905E3: push eax
  loc_004905E4: mov ecx, var_C0
  loc_004905EA: mov edx, [ecx]
  loc_004905EC: mov eax, var_C0
  loc_004905F2: push eax
  loc_004905F3: call [edx+00000044h]
  loc_004905F6: fnclex
  loc_004905F8: mov var_C4, eax
  loc_004905FE: cmp var_C4, 00000000h
  loc_00490605: jge 0049062Ah
  loc_00490607: push 00000044h
  loc_00490609: push 004188D4h
  loc_0049060E: mov ecx, var_C0
  loc_00490614: push ecx
  loc_00490615: mov edx, var_C4
  loc_0049061B: push edx
  loc_0049061C: call [004010A8h] ; __vbaHresultCheckObj
  loc_00490622: mov var_F8, eax
  loc_00490628: jmp 00490634h
  loc_0049062A: mov var_F8, 00000000h
  loc_00490634: lea eax, var_30
  loc_00490637: push eax
  loc_00490638: lea ecx, var_2C
  loc_0049063B: push ecx
  loc_0049063C: push 00000002h
  loc_0049063E: call [00401058h] ; __vbaFreeObjList
  loc_00490644: add esp, 0000000Ch
  loc_00490647: lea edx, var_70
  loc_0049064A: push edx
  loc_0049064B: lea eax, var_60
  loc_0049064E: push eax
  loc_0049064F: lea ecx, var_50
  loc_00490652: push ecx
  loc_00490653: lea edx, var_40
  loc_00490656: push edx
  loc_00490657: push 00000004h
  loc_00490659: call [0040104Ch] ; __vbaFreeVarList
  loc_0049065F: add esp, 00000014h
  loc_00490662: jmp 00490684h
  loc_00490664: mov var_4, 0000000Dh
  loc_0049066B: push FFFFFFFEh
  loc_0049066D: call [0040107Ch] ; __vbaResume
  loc_00490673: jmp 00490684h
  loc_00490675: mov var_4, 0000000Fh
  loc_0049067C: push FFFFFFFFh
  loc_0049067E: call [0040107Ch] ; __vbaResume
  loc_00490684: call [004010E0h] ; __vbaExitProc
  loc_0049068A: push 004906D4h
  loc_0049068F: jmp 004906D3h
  loc_00490691: lea eax, var_28
  loc_00490694: push eax
  loc_00490695: lea ecx, var_24
  loc_00490698: push ecx
  loc_00490699: push 00000002h
  loc_0049069B: call [004012C8h] ; __vbaFreeStrList
  loc_004906A1: add esp, 0000000Ch
  loc_004906A4: lea edx, var_30
  loc_004906A7: push edx
  loc_004906A8: lea eax, var_2C
  loc_004906AB: push eax
  loc_004906AC: push 00000002h
  loc_004906AE: call [00401058h] ; __vbaFreeObjList
  loc_004906B4: add esp, 0000000Ch
  loc_004906B7: lea ecx, var_70
  loc_004906BA: push ecx
  loc_004906BB: lea edx, var_60
  loc_004906BE: push edx
  loc_004906BF: lea eax, var_50
  loc_004906C2: push eax
  loc_004906C3: lea ecx, var_40
  loc_004906C6: push ecx
  loc_004906C7: push 00000004h
  loc_004906C9: call [0040104Ch] ; __vbaFreeVarList
  loc_004906CF: add esp, 00000014h
  loc_004906D2: ret
  loc_004906D3: ret
  loc_004906D4: mov edx, arg_8
  loc_004906D7: mov eax, [edx]
  loc_004906D9: mov ecx, arg_8
  loc_004906DC: push ecx
  loc_004906DD: call [eax+00000008h]
  loc_004906E0: mov eax, var_10
  loc_004906E3: mov ecx, var_20
  loc_004906E6: mov fs:[00000000h], ecx
  loc_004906ED: pop edi
  loc_004906EE: pop esi
  loc_004906EF: pop ebx
  loc_004906F0: mov esp, ebp
  loc_004906F2: pop ebp
  loc_004906F3: retn 0004h
End Sub

Private Sub Proc_9_2_490AB0() '490AB0
  loc_00490AB0: push ebp
  loc_00490AB1: mov ebp, esp
  loc_00490AB3: sub esp, 00000008h
  loc_00490AB6: push 0040C696h ; __vbaExceptHandler
  loc_00490ABB: mov eax, fs:[00000000h]
  loc_00490AC1: push eax
  loc_00490AC2: mov fs:[00000000h], esp
  loc_00490AC9: sub esp, 00000038h
  loc_00490ACC: push ebx
  loc_00490ACD: push esi
  loc_00490ACE: push edi
  loc_00490ACF: mov var_8, esp
  loc_00490AD2: mov var_4, 00403E08h
  loc_00490AD9: xor esi, esi
  loc_00490ADB: lea eax, var_24
  loc_00490ADE: push esi
  loc_00490ADF: push 00000001h
  loc_00490AE1: push 00000001h
  loc_00490AE3: push esi
  loc_00490AE4: push eax
  loc_00490AE5: push 00000010h
  loc_00490AE7: push 00000880h
  loc_00490AEC: mov var_20, esi
  loc_00490AEF: mov var_24, esi
  loc_00490AF2: mov var_34, esi
  loc_00490AF5: mov var_44, esi
  loc_00490AF8: call [004011E0h] ; __vbaRedim
  loc_00490AFE: mov eax, var_24
  loc_00490B01: mov var_2C, 0041CE08h ; "Tentativa"
  loc_00490B08: mov var_34, 00000008h
  loc_00490B0F: add esp, 0000001Ch
  loc_00490B12: mov ecx, [eax+00000014h]
  loc_00490B15: lea edx, var_34
  loc_00490B18: shl ecx, 04h
  loc_00490B1B: mov edi, ecx
  loc_00490B1D: mov ecx, [eax+0000000Ch]
  loc_00490B20: sub ecx, edi
  loc_00490B22: call [00401330h] ; __vbaVarCopy
  loc_00490B28: mov edx, arg_8
  loc_00490B2B: mov eax, var_24
  loc_00490B2E: add edx, 00000034h
  loc_00490B31: mov var_44, 00004002h
  loc_00490B38: mov var_3C, edx
  loc_00490B3B: mov ecx, [eax+00000014h]
  loc_00490B3E: shl ecx, 04h
  loc_00490B41: mov edi, ecx
  loc_00490B43: mov ecx, [eax+0000000Ch]
  loc_00490B46: sub ecx, edi
  loc_00490B48: lea edx, var_44
  loc_00490B4B: add ecx, 00000010h
  loc_00490B4E: call [00401168h] ; __vbaVarZero
  loc_00490B54: lea edx, var_24
  loc_00490B57: lea eax, var_20
  loc_00490B5A: push edx
  loc_00490B5B: push eax
  loc_00490B5C: call [004011F8h] ; rtcArray
  loc_00490B62: lea ecx, var_24
  loc_00490B65: push ecx
  loc_00490B66: push esi
  loc_00490B67: call [00401154h] ; __vbaErase
  loc_00490B6D: lea edx, var_20
  loc_00490B70: mov ecx, 004DC038h
  loc_00490B75: call [00401028h] ; __vbaVarMove
  loc_00490B7B: push 00490B99h
  loc_00490B80: jmp 00490B98h
  loc_00490B82: lea ecx, var_20
  loc_00490B85: call [00401034h] ; __vbaFreeVar
  loc_00490B8B: lea edx, var_24
  loc_00490B8E: push edx
  loc_00490B8F: push 00000000h
  loc_00490B91: call [004010C4h] ; __vbaAryDestruct
  loc_00490B97: ret
  loc_00490B98: ret
  loc_00490B99: mov ecx, var_10
  loc_00490B9C: pop edi
  loc_00490B9D: pop esi
  loc_00490B9E: xor eax, eax
  loc_00490BA0: mov fs:[00000000h], ecx
  loc_00490BA7: pop ebx
  loc_00490BA8: mov esp, ebp
  loc_00490BAA: pop ebp
  loc_00490BAB: retn 0004h
End Sub
