VERSION 5.00
Begin VB.Form frmFundo
  Caption = "Fundos"
  ScaleMode = 1
  AutoRedraw = False
  FontTransparent = True
  'Icon = n/a
  LinkTopic = "Form1"
  ClientLeft = 60
  ClientTop = 345
  ClientWidth = 1710
  ClientHeight = 1590
  StartUpPosition = 3 'Windows Default
  Begin VB.PictureBox picFundo1
    Picture = "frmFundo.frx":0000
    Left = 105
    Top = 840
    Width = 1485
    Height = 645
    TabIndex = 1
    ScaleMode = 1
    AutoRedraw = False
    FontTransparent = True
  End
  Begin VB.PictureBox picFundo0
    Picture = "frmFundo.frx":23AC
    Left = 105
    Top = 105
    Width = 1485
    Height = 645
    TabIndex = 0
    ScaleMode = 1
    AutoRedraw = False
    FontTransparent = True
  End
End

Attribute VB_Name = "frmFundo"


Private Sub Proc_4_0_485D00() '485D00
  loc_00485D00: push ebp
  loc_00485D01: mov ebp, esp
  loc_00485D03: sub esp, 00000008h
  loc_00485D06: push 0040C696h ; __vbaExceptHandler
  loc_00485D0B: mov eax, fs:[00000000h]
  loc_00485D11: push eax
  loc_00485D12: mov fs:[00000000h], esp
  loc_00485D19: sub esp, 00000028h
  loc_00485D1C: push ebx
  loc_00485D1D: push esi
  loc_00485D1E: push edi
  loc_00485D1F: mov var_8, esp
  loc_00485D22: mov var_4, 00402818h
  loc_00485D29: xor esi, esi
  loc_00485D2B: lea eax, var_24
  loc_00485D2E: push esi
  loc_00485D2F: push esi
  loc_00485D30: push 00000001h
  loc_00485D32: push esi
  loc_00485D33: push eax
  loc_00485D34: push 00000010h
  loc_00485D36: push 00000880h
  loc_00485D3B: mov var_20, esi
  loc_00485D3E: mov var_24, esi
  loc_00485D41: mov var_34, esi
  loc_00485D44: call [004011E0h] ; __vbaRedim
  loc_00485D4A: mov eax, var_24
  loc_00485D4D: mov var_2C, 00418F60h ; "Empty"
  loc_00485D54: mov var_34, 00000008h
  loc_00485D5B: add esp, 0000001Ch
  loc_00485D5E: mov ecx, [eax+00000014h]
  loc_00485D61: lea edx, var_34
  loc_00485D64: shl ecx, 04h
  loc_00485D67: mov edi, ecx
  loc_00485D69: mov ecx, [eax+0000000Ch]
  loc_00485D6C: sub ecx, edi
  loc_00485D6E: call [00401330h] ; __vbaVarCopy
  loc_00485D74: lea edx, var_24
  loc_00485D77: lea eax, var_20
  loc_00485D7A: push edx
  loc_00485D7B: push eax
  loc_00485D7C: call [004011F8h] ; rtcArray
  loc_00485D82: lea ecx, var_24
  loc_00485D85: push ecx
  loc_00485D86: push esi
  loc_00485D87: call [00401154h] ; __vbaErase
  loc_00485D8D: lea edx, var_20
  loc_00485D90: mov ecx, 004DC038h
  loc_00485D95: call [00401028h] ; __vbaVarMove
  loc_00485D9B: push 00485DB9h
  loc_00485DA0: jmp 00485DB8h
  loc_00485DA2: lea ecx, var_20
  loc_00485DA5: call [00401034h] ; __vbaFreeVar
  loc_00485DAB: lea edx, var_24
  loc_00485DAE: push edx
  loc_00485DAF: push 00000000h
  loc_00485DB1: call [004010C4h] ; __vbaAryDestruct
  loc_00485DB7: ret
  loc_00485DB8: ret
  loc_00485DB9: mov ecx, var_10
  loc_00485DBC: pop edi
  loc_00485DBD: pop esi
  loc_00485DBE: xor eax, eax
  loc_00485DC0: mov fs:[00000000h], ecx
  loc_00485DC7: pop ebx
  loc_00485DC8: mov esp, ebp
  loc_00485DCA: pop ebp
  loc_00485DCB: retn 0004h
End Sub
