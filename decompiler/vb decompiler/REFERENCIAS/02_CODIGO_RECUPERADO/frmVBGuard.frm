VERSION 5.00
Begin VB.Form frmVBGuard
  Caption = "OCORREU UM ERRO INESPERADO!!!"
  ScaleMode = 1
  AutoRedraw = False
  FontTransparent = True
  Icon = "frmVBGuard.frx":0000
  LinkTopic = "Form1"
  ControlBox = 0   'False
  ClientLeft = 45
  ClientTop = 270
  ClientWidth = 6615
  ClientHeight = 4980
  StartUpPosition = 2 'CenterScreen
  Begin VB.CommandButton cmdImprimir
    Caption = "Im&primir este   ERRO"
    Left = 4020
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 8
  End
  Begin VB.CommandButton cmdAcao
    Caption = "&Tentar Novamente"
    Index = 2
    Left = 2700
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 4
  End
  Begin VB.CommandButton cmdAcao
    Caption = "&Ignorar e Continuar"
    Index = 1
    Left = 1380
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 3
  End
  Begin VB.CommandButton cmdAcao
    Caption = "&Sair do Sistema"
    Index = 0
    Left = 60
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 2
  End
  Begin VB.CommandButton cmdEmail
    Caption = "&Enviar e-mail"
    Left = 5340
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 5
    Picture = "frmVBGuard.frx":0442
    Style = 1
  End
  Begin VB.Frame Frame2
    Caption = "Como este erro ocorreu ?"
    Left = 45
    Top = 3420
    Width = 6450
    Height = 876
    TabIndex = 7
    Begin VB.TextBox TxtCondErro
      Left = 96
      Top = 240
      Width = 6285
      Height = 564
      TabIndex = 1
      MultiLine = -1  'True
    End
  End
  Begin VB.Frame Frame1
    Caption = " Detalhes do Erro "
    Left = 45
    Top = 660
    Width = 6480
    Height = 2724
    TabIndex = 0
    Begin VB.TextBox TxtErro
      Left = 120
      Top = 240
      Width = 6240
      Height = 2412
      Text = "Text1"
      TabIndex = 6
      MultiLine = -1  'True
      TabStop = 0   'False
      Locked = -1  'True
      BeginProperty Font
        Name = "Courier"
        Size = 9,75
        Charset = 0
        Weight = 400
        Underline = 0 'False
        Italic = 0 'False
        Strikethrough = 0 'False
      EndProperty
    End
  End
  Begin VB.Image ImgMeta
    Picture = "frmVBGuard.frx":0884
    Left = 4200
    Top = 60
    Width = 2280
    Height = 735
    Stretch = -1  'True
  End
  Begin VB.Label lblInfo
    Caption = "Clique no botão de imprimir ou anote os dados abaixo para envio à META. Caso não saiba como proceder, ligue para 0xx13 - 289-5906"
    Left = 60
    Top = 0
    Width = 4095
    Height = 675
    TabIndex = 9
    BackStyle = 0 'Transparent
    BeginProperty Font
      Name = "Tahoma"
      Size = 8,25
      Charset = 0
      Weight = 700
      Underline = 0 'False
      Italic = 0 'False
      Strikethrough = 0 'False
    EndProperty
  End
End

Attribute VB_Name = "frmVBGuard"

Private Type UDT_1_00422C20
  bStruc(36) As Byte ' String fields: 5
End Type

Private Type UDT_2_00422C40
  bStruc(24) As Byte ' String fields: 3
End Type

Private Type UDT_3_00422C58
  bStruc(24) As Byte ' String fields: 3
End Type


Private Sub cmdEmail_Click() '4D9B60
  loc_004D9B60: push ebp
  loc_004D9B61: mov ebp, esp
  loc_004D9B63: sub esp, 00000014h
  loc_004D9B66: push 0040C696h ; __vbaExceptHandler
  loc_004D9B6B: mov eax, fs:[00000000h]
  loc_004D9B71: push eax
  loc_004D9B72: mov fs:[00000000h], esp
  loc_004D9B79: sub esp, 0000014Ch
  loc_004D9B7F: push ebx
  loc_004D9B80: push esi
  loc_004D9B81: push edi
  loc_004D9B82: mov var_14, esp
  loc_004D9B85: mov var_10, 0040C608h
  loc_004D9B8C: mov ebx, arg_8
  loc_004D9B8F: mov eax, ebx
  loc_004D9B91: and eax, 00000001h
  loc_004D9B94: mov var_C, eax
  loc_004D9B97: and ebx, FFFFFFFEh
  loc_004D9B9A: mov arg_8, ebx
  loc_004D9B9D: xor esi, esi
  loc_004D9B9F: mov var_8, esi
  loc_004D9BA2: mov ecx, [ebx]
  loc_004D9BA4: push ebx
  loc_004D9BA5: call [ecx+00000004h]
  loc_004D9BA8: mov ecx, 00000009h
  loc_004D9BAD: xor eax, eax
  loc_004D9BAF: lea edi, var_64
  loc_004D9BB2: repz stosd
  loc_004D9BB4: mov var_84, esi
  loc_004D9BBA: mov var_88, esi
  loc_004D9BC0: mov var_8C, esi
  loc_004D9BC6: mov var_90, esi
  loc_004D9BCC: mov var_94, esi
  loc_004D9BD2: mov var_98, esi
  loc_004D9BD8: mov var_9C, esi
  loc_004D9BDE: mov var_A0, esi
  loc_004D9BE4: mov var_A4, esi
  loc_004D9BEA: mov var_A8, esi
  loc_004D9BF0: mov var_B8, esi
  loc_004D9BF6: mov var_C8, esi
  loc_004D9BFC: mov var_D8, esi
  loc_004D9C02: mov var_E8, esi
  loc_004D9C08: mov var_11C, esi
  loc_004D9C0E: mov var_120, esi
  loc_004D9C14: mov ecx, 00000009h
  loc_004D9C19: lea edi, var_158
  loc_004D9C1F: repz stosd
  loc_004D9C21: push esi
  loc_004D9C22: push 004234E8h
  loc_004D9C27: lea edx, var_3C
  loc_004D9C2A: push edx
  loc_004D9C2B: mov edi, [00401194h] ; __vbaAryConstruct2
  loc_004D9C31: call edi
  loc_004D9C33: push esi
  loc_004D9C34: push 004234E8h
  loc_004D9C39: lea eax, var_7C
  loc_004D9C3C: push eax
  loc_004D9C3D: call edi
  loc_004D9C3F: push 00000001h
  loc_004D9C41: call [004010F8h] ; __vbaOnError
  loc_004D9C47: cmp [004DCB20h], esi
  loc_004D9C4D: jnz 004D9C5Fh
  loc_004D9C4F: push 004DCB20h
  loc_004D9C54: push 00419C8Ch
  loc_004D9C59: call [0040129Ch] ; __vbaNew2
  loc_004D9C5F: mov edi, [004DCB20h]
  loc_004D9C65: mov ecx, [edi]
  loc_004D9C67: lea edx, var_A4
  loc_004D9C6D: push edx
  loc_004D9C6E: push edi
  loc_004D9C6F: call [ecx+00000014h]
  loc_004D9C72: fnclex
  loc_004D9C74: cmp eax, esi
  loc_004D9C76: jge 004D9C87h
  loc_004D9C78: push 00000014h
  loc_004D9C7A: push 00419C7Ch
  loc_004D9C7F: push edi
  loc_004D9C80: push eax
  loc_004D9C81: call [004010A8h] ; __vbaHresultCheckObj
  loc_004D9C87: mov eax, var_A4
  loc_004D9C8D: mov edi, eax
  loc_004D9C8F: mov ecx, [eax]
  loc_004D9C91: lea edx, var_84
  loc_004D9C97: push edx
  loc_004D9C98: push eax
  loc_004D9C99: call [ecx+00000058h]
  loc_004D9C9C: fnclex
  loc_004D9C9E: cmp eax, esi
  loc_004D9CA0: jge 004D9CB1h
  loc_004D9CA2: push 00000058h
  loc_004D9CA4: push 0041A7A0h
  loc_004D9CA9: push edi
  loc_004D9CAA: push eax
  loc_004D9CAB: call [004010A8h] ; __vbaHresultCheckObj
  loc_004D9CB1: mov eax, var_84
  loc_004D9CB7: push eax
  loc_004D9CB8: call [00401180h] ; rtcUpperCaseBstr
  loc_004D9CBE: mov edx, eax
  loc_004D9CC0: lea ecx, var_88
  loc_004D9CC6: mov esi, [00401358h] ; __vbaStrMove
  loc_004D9CCC: call __vbaStrMove
  loc_004D9CCE: push eax
  loc_004D9CCF: push 004233F0h ; " RELATÓRIO DE ERROS"
  loc_004D9CD4: mov edi, [00401084h] ; __vbaStrCat
  loc_004D9CDA: call edi
  loc_004D9CDC: mov edx, eax
  loc_004D9CDE: lea ecx, var_8C
  loc_004D9CE4: call __vbaStrMove
  loc_004D9CE6: mov edx, eax
  loc_004D9CE8: lea ecx, var_60
  loc_004D9CEB: call [004012B8h] ; __vbaStrCopy
  loc_004D9CF1: lea ecx, var_8C
  loc_004D9CF7: push ecx
  loc_004D9CF8: lea edx, var_88
  loc_004D9CFE: push edx
  loc_004D9CFF: lea eax, var_84
  loc_004D9D05: push eax
  loc_004D9D06: push 00000003h
  loc_004D9D08: call [004012C8h] ; __vbaFreeStrList
  loc_004D9D0E: add esp, 00000010h
  loc_004D9D11: lea ecx, var_A4
  loc_004D9D17: call [004013ACh] ; __vbaFreeObj
  loc_004D9D1D: mov ecx, [ebx]
  loc_004D9D1F: push ebx
  loc_004D9D20: call [ecx+00000314h]
  loc_004D9D26: push eax
  loc_004D9D27: lea edx, var_A4
  loc_004D9D2D: push edx
  loc_004D9D2E: call [004010FCh] ; __vbaObjSet
  loc_004D9D34: mov var_128, eax
  loc_004D9D3A: mov ecx, [eax]
  loc_004D9D3C: lea edx, var_84
  loc_004D9D42: push edx
  loc_004D9D43: push eax
  loc_004D9D44: call [ecx+000000A0h]
  loc_004D9D4A: fnclex
  loc_004D9D4C: test eax, eax
  loc_004D9D4E: jge 004D9D68h
  loc_004D9D50: push 000000A0h
  loc_004D9D55: push 0041CDB0h
  loc_004D9D5A: mov ecx, var_128
  loc_004D9D60: push ecx
  loc_004D9D61: push eax
  loc_004D9D62: call [004010A8h] ; __vbaHresultCheckObj
  loc_004D9D68: mov edx, [ebx]
  loc_004D9D6A: push ebx
  loc_004D9D6B: call [edx+0000030Ch]
  loc_004D9D71: push eax
  loc_004D9D72: lea eax, var_A8
  loc_004D9D78: push eax
  loc_004D9D79: call [004010FCh] ; __vbaObjSet
  loc_004D9D7F: mov var_130, eax
  loc_004D9D85: mov ecx, [eax]
  loc_004D9D87: lea edx, var_98
  loc_004D9D8D: push edx
  loc_004D9D8E: push eax
  loc_004D9D8F: call [ecx+000000A0h]
  loc_004D9D95: fnclex
  loc_004D9D97: test eax, eax
  loc_004D9D99: jge 004D9DB3h
  loc_004D9D9B: push 000000A0h
  loc_004D9DA0: push 0041CDB0h
  loc_004D9DA5: mov ecx, var_130
  loc_004D9DAB: push ecx
  loc_004D9DAC: push eax
  loc_004D9DAD: call [004010A8h] ; __vbaHresultCheckObj
  loc_004D9DB3: mov edx, var_84
  loc_004D9DB9: push edx
  loc_004D9DBA: push 0041C394h ; vbCrLf
  loc_004D9DBF: call edi
  loc_004D9DC1: mov edx, eax
  loc_004D9DC3: lea ecx, var_88
  loc_004D9DC9: call __vbaStrMove
  loc_004D9DCB: push eax
  loc_004D9DCC: push 0041C394h ; vbCrLf
  loc_004D9DD1: call edi
  loc_004D9DD3: mov edx, eax
  loc_004D9DD5: lea ecx, var_8C
  loc_004D9DDB: call __vbaStrMove
  loc_004D9DDD: push eax
  loc_004D9DDE: push 0042341Ch ; "Condições onde o erro ocorreu :"
  loc_004D9DE3: call edi
  loc_004D9DE5: mov edx, eax
  loc_004D9DE7: lea ecx, var_90
  loc_004D9DED: call __vbaStrMove
  loc_004D9DEF: push eax
  loc_004D9DF0: push 0041C394h ; vbCrLf
  loc_004D9DF5: call edi
  loc_004D9DF7: mov edx, eax
  loc_004D9DF9: lea ecx, var_94
  loc_004D9DFF: call __vbaStrMove
  loc_004D9E01: push eax
  loc_004D9E02: push 0041C394h ; vbCrLf
  loc_004D9E07: call edi
  loc_004D9E09: mov edx, eax
  loc_004D9E0B: lea ecx, var_9C
  loc_004D9E11: call __vbaStrMove
  loc_004D9E13: push eax
  loc_004D9E14: mov eax, var_98
  loc_004D9E1A: push eax
  loc_004D9E1B: call edi
  loc_004D9E1D: mov edx, eax
  loc_004D9E1F: lea ecx, var_A0
  loc_004D9E25: call __vbaStrMove
  loc_004D9E27: mov edx, eax
  loc_004D9E29: lea ecx, var_5C
  loc_004D9E2C: call [004012B8h] ; __vbaStrCopy
  loc_004D9E32: lea ecx, var_A0
  loc_004D9E38: push ecx
  loc_004D9E39: lea edx, var_98
  loc_004D9E3F: push edx
  loc_004D9E40: lea eax, var_9C
  loc_004D9E46: push eax
  loc_004D9E47: lea ecx, var_94
  loc_004D9E4D: push ecx
  loc_004D9E4E: lea edx, var_90
  loc_004D9E54: push edx
  loc_004D9E55: lea eax, var_8C
  loc_004D9E5B: push eax
  loc_004D9E5C: lea ecx, var_88
  loc_004D9E62: push ecx
  loc_004D9E63: lea edx, var_84
  loc_004D9E69: push edx
  loc_004D9E6A: push 00000008h
  loc_004D9E6C: call [004012C8h] ; __vbaFreeStrList
  loc_004D9E72: lea eax, var_A8
  loc_004D9E78: push eax
  loc_004D9E79: lea ecx, var_A4
  loc_004D9E7F: push ecx
  loc_004D9E80: push 00000002h
  loc_004D9E82: call [00401058h] ; __vbaFreeObjList
  loc_004D9E88: add esp, 00000030h
  loc_004D9E8B: mov var_44, 00000000h
  loc_004D9E92: mov eax, 00000001h
  loc_004D9E97: mov var_48, eax
  loc_004D9E9A: mov var_4C, 00000002h
  loc_004D9EA1: mov edx, var_70
  loc_004D9EA4: mov [edx+00000004h], eax
  loc_004D9EA7: push 00423460h ; "SMTP:"
  loc_004D9EAC: mov eax, [ebx+00000038h]
  loc_004D9EAF: push eax
  loc_004D9EB0: call edi
  loc_004D9EB2: mov edx, eax
  loc_004D9EB4: lea ecx, var_84
  loc_004D9EBA: call __vbaStrMove
  loc_004D9EBC: mov edx, eax
  loc_004D9EBE: mov ecx, var_70
  loc_004D9EC1: add ecx, 0000000Ch
  loc_004D9EC4: call [004012B8h] ; __vbaStrCopy
  loc_004D9ECA: lea ecx, var_84
  loc_004D9ED0: call [004013A8h] ; __vbaFreeStr
  loc_004D9ED6: mov edx, [ebx+00000034h]
  loc_004D9ED9: mov eax, var_70
  loc_004D9EDC: lea ecx, [eax+00000008h]
  loc_004D9EDF: call [004012B8h] ; __vbaStrCopy
  loc_004D9EE5: lea ecx, var_3C
  loc_004D9EE8: mov var_120, ecx
  loc_004D9EEE: lea edx, var_7C
  loc_004D9EF1: mov var_11C, edx
  loc_004D9EF7: push 00000000h
  loc_004D9EF9: push 00000001h
  loc_004D9EFB: lea eax, var_120
  loc_004D9F01: push eax
  loc_004D9F02: lea ecx, var_11C
  loc_004D9F08: push ecx
  loc_004D9F09: lea edx, var_64
  loc_004D9F0C: push edx
  loc_004D9F0D: lea eax, var_158
  loc_004D9F13: push eax
  loc_004D9F14: push 00422C20h ; UDT_1_00422C20
  loc_004D9F19: call [004011E4h] ; __vbaRecUniToAnsi
  loc_004D9F1F: push eax
  loc_004D9F20: push 00000000h
  loc_004D9F22: push 00000000h
  loc_004D9F24: call 00422F1Ch ; MAPISendMail(%x1e, %x2e, %x3e, %x4e, %x5e, %x6e, %x7e)
  loc_004D9F29: mov var_124, eax
  loc_004D9F2F: call [0040109Ch] ; __vbaSetSystemError
  loc_004D9F35: lea ecx, var_158
  loc_004D9F3B: push ecx
  loc_004D9F3C: lea edx, var_64
  loc_004D9F3F: push edx
  loc_004D9F40: push 00422C20h ; UDT_1_00422C20
  loc_004D9F45: call [0040106Ch] ; __vbaRecAnsiToUni
  loc_004D9F4B: lea eax, var_158
  loc_004D9F51: push eax
  loc_004D9F52: push 00422C20h ; UDT_1_00422C20
  loc_004D9F57: call [00401334h] ; __vbaRecDestructAnsi
  loc_004D9F5D: mov eax, var_124
  loc_004D9F63: test eax, eax
  loc_004D9F65: jnz 004DA1A2h
  loc_004D9F6B: mov ecx, 80020004h
  loc_004D9F70: mov var_E0, ecx
  loc_004D9F76: mov eax, 0000000Ah
  loc_004D9F7B: mov var_E8, eax
  loc_004D9F81: mov var_D0, ecx
  loc_004D9F87: mov var_D8, eax
  loc_004D9F8D: mov var_C0, ecx
  loc_004D9F93: mov var_C8, eax
  loc_004D9F99: push 00423470h ; "Relatório de Erros enviado para "
  loc_004D9F9E: mov ecx, [ebx+00000034h]
  loc_004D9FA1: push ecx
  loc_004D9FA2: call edi
  loc_004D9FA4: mov edx, eax
  loc_004D9FA6: lea ecx, var_84
  loc_004D9FAC: call __vbaStrMove
  loc_004D9FAE: push eax
  loc_004D9FAF: push 004234B8h ; " !!!!"
  loc_004D9FB4: call edi
  loc_004D9FB6: mov var_B0, eax
  loc_004D9FBC: mov var_B8, 00000008h
  loc_004D9FC6: lea edx, var_E8
  loc_004D9FCC: push edx
  loc_004D9FCD: lea eax, var_D8
  loc_004D9FD3: push eax
  loc_004D9FD4: lea ecx, var_C8
  loc_004D9FDA: push ecx
  loc_004D9FDB: push 00000040h
  loc_004D9FDD: lea edx, var_B8
  loc_004D9FE3: push edx
  loc_004D9FE4: call [004010F4h] ; rtcMsgBox
  loc_004D9FEA: lea ecx, var_84
  loc_004D9FF0: call [004013A8h] ; __vbaFreeStr
  loc_004D9FF6: lea eax, var_E8
  loc_004D9FFC: push eax
  loc_004D9FFD: lea ecx, var_D8
  loc_004DA003: push ecx
  loc_004DA004: lea edx, var_C8
  loc_004DA00A: push edx
  loc_004DA00B: lea eax, var_B8
  loc_004DA011: push eax
  loc_004DA012: push 00000004h
  loc_004DA014: call [0040104Ch] ; __vbaFreeVarList
  loc_004DA01A: add esp, 00000014h
  loc_004DA01D: jmp 004DA1A2h
  loc_004DA022: mov ecx, 80020004h
  loc_004DA027: mov var_E0, ecx
  loc_004DA02D: mov eax, 0000000Ah
  loc_004DA032: mov var_E8, eax
  loc_004DA038: mov var_D0, ecx
  loc_004DA03E: mov var_D8, eax
  loc_004DA044: mov var_C0, ecx
  loc_004DA04A: mov var_C8, eax
  loc_004DA050: mov edi, [004012DCh] ; rtcErrObj
  loc_004DA056: call edi
  loc_004DA058: push eax
  loc_004DA059: lea ecx, var_A4
  loc_004DA05F: push ecx
  loc_004DA060: mov ebx, [004010FCh] ; __vbaObjSet
  loc_004DA066: call ebx
  loc_004DA068: mov esi, eax
  loc_004DA06A: mov edx, [esi]
  loc_004DA06C: lea eax, var_11C
  loc_004DA072: push eax
  loc_004DA073: push esi
  loc_004DA074: call [edx+0000001Ch]
  loc_004DA077: fnclex
  loc_004DA079: test eax, eax
  loc_004DA07B: jge 004DA08Ch
  loc_004DA07D: push 0000001Ch
  loc_004DA07F: push 004188D4h
  loc_004DA084: push esi
  loc_004DA085: push eax
  loc_004DA086: call [004010A8h] ; __vbaHresultCheckObj
  loc_004DA08C: call edi
  loc_004DA08E: push eax
  loc_004DA08F: lea ecx, var_A8
  loc_004DA095: push ecx
  loc_004DA096: call ebx
  loc_004DA098: mov esi, eax
  loc_004DA09A: mov edx, [esi]
  loc_004DA09C: lea eax, var_8C
  loc_004DA0A2: push eax
  loc_004DA0A3: push esi
  loc_004DA0A4: call [edx+0000002Ch]
  loc_004DA0A7: fnclex
  loc_004DA0A9: test eax, eax
  loc_004DA0AB: jge 004DA0BCh
  loc_004DA0AD: push 0000002Ch
  loc_004DA0AF: push 004188D4h
  loc_004DA0B4: push esi
  loc_004DA0B5: push eax
  loc_004DA0B6: call [004010A8h] ; __vbaHresultCheckObj
  loc_004DA0BC: push 004234C8h ; "Error "
  loc_004DA0C1: mov ecx, var_11C
  loc_004DA0C7: push ecx
  loc_004DA0C8: call [00401024h] ; __vbaStrI4
  loc_004DA0CE: mov edx, eax
  loc_004DA0D0: lea ecx, var_84
  loc_004DA0D6: mov esi, [00401358h] ; __vbaStrMove
  loc_004DA0DC: call __vbaStrMove
  loc_004DA0DE: push eax
  loc_004DA0DF: mov edi, [00401084h] ; __vbaStrCat
  loc_004DA0E5: call edi
  loc_004DA0E7: mov edx, eax
  loc_004DA0E9: lea ecx, var_88
  loc_004DA0EF: call __vbaStrMove
  loc_004DA0F1: push eax
  loc_004DA0F2: push 004234DCh ; ": "
  loc_004DA0F7: call edi
  loc_004DA0F9: mov edx, eax
  loc_004DA0FB: lea ecx, var_90
  loc_004DA101: call __vbaStrMove
  loc_004DA103: push eax
  loc_004DA104: mov edx, var_8C
  loc_004DA10A: push edx
  loc_004DA10B: call edi
  loc_004DA10D: mov var_B0, eax
  loc_004DA113: mov var_B8, 00000008h
  loc_004DA11D: lea eax, var_E8
  loc_004DA123: push eax
  loc_004DA124: lea ecx, var_D8
  loc_004DA12A: push ecx
  loc_004DA12B: lea edx, var_C8
  loc_004DA131: push edx
  loc_004DA132: push 00000000h
  loc_004DA134: lea eax, var_B8
  loc_004DA13A: push eax
  loc_004DA13B: call [004010F4h] ; rtcMsgBox
  loc_004DA141: lea ecx, var_8C
  loc_004DA147: push ecx
  loc_004DA148: lea edx, var_90
  loc_004DA14E: push edx
  loc_004DA14F: lea eax, var_88
  loc_004DA155: push eax
  loc_004DA156: lea ecx, var_84
  loc_004DA15C: push ecx
  loc_004DA15D: push 00000004h
  loc_004DA15F: call [004012C8h] ; __vbaFreeStrList
  loc_004DA165: lea edx, var_A8
  loc_004DA16B: push edx
  loc_004DA16C: lea eax, var_A4
  loc_004DA172: push eax
  loc_004DA173: push 00000002h
  loc_004DA175: call [00401058h] ; __vbaFreeObjList
  loc_004DA17B: lea ecx, var_E8
  loc_004DA181: push ecx
  loc_004DA182: lea edx, var_D8
  loc_004DA188: push edx
  loc_004DA189: lea eax, var_C8
  loc_004DA18F: push eax
  loc_004DA190: lea ecx, var_B8
  loc_004DA196: push ecx
  loc_004DA197: push 00000004h
  loc_004DA199: call [0040104Ch] ; __vbaFreeVarList
  loc_004DA19F: add esp, 00000034h
  loc_004DA1A2: call [004010E0h] ; __vbaExitProc
  loc_004DA1A8: push 004DA283h
  loc_004DA1AD: jmp 004DA22Dh
  loc_004DA1AF: lea edx, var_A0
  loc_004DA1B5: push edx
  loc_004DA1B6: lea eax, var_9C
  loc_004DA1BC: push eax
  loc_004DA1BD: lea ecx, var_98
  loc_004DA1C3: push ecx
  loc_004DA1C4: lea edx, var_94
  loc_004DA1CA: push edx
  loc_004DA1CB: lea eax, var_90
  loc_004DA1D1: push eax
  loc_004DA1D2: lea ecx, var_8C
  loc_004DA1D8: push ecx
  loc_004DA1D9: lea edx, var_88
  loc_004DA1DF: push edx
  loc_004DA1E0: lea eax, var_84
  loc_004DA1E6: push eax
  loc_004DA1E7: push 00000008h
  loc_004DA1E9: call [004012C8h] ; __vbaFreeStrList
  loc_004DA1EF: lea ecx, var_A8
  loc_004DA1F5: push ecx
  loc_004DA1F6: lea edx, var_A4
  loc_004DA1FC: push edx
  loc_004DA1FD: push 00000002h
  loc_004DA1FF: call [00401058h] ; __vbaFreeObjList
  loc_004DA205: lea eax, var_E8
  loc_004DA20B: push eax
  loc_004DA20C: lea ecx, var_D8
  loc_004DA212: push ecx
  loc_004DA213: lea edx, var_C8
  loc_004DA219: push edx
  loc_004DA21A: lea eax, var_B8
  loc_004DA220: push eax
  loc_004DA221: push 00000004h
  loc_004DA223: call [0040104Ch] ; __vbaFreeVarList
  loc_004DA229: add esp, 00000044h
  loc_004DA22C: ret
  loc_004DA22D: lea ecx, var_158
  loc_004DA233: push ecx
  loc_004DA234: push 00422C20h ; UDT_1_00422C20
  loc_004DA239: call [00401334h] ; __vbaRecDestructAnsi
  loc_004DA23F: lea edx, var_3C
  loc_004DA242: mov var_11C, edx
  loc_004DA248: lea eax, var_11C
  loc_004DA24E: push eax
  loc_004DA24F: push 00422C58h ; UDT_3_00422C58
  loc_004DA254: mov esi, [004010C4h] ; __vbaAryDestruct
  loc_004DA25A: call __vbaAryDestruct
  loc_004DA25C: lea ecx, var_64
  loc_004DA25F: push ecx
  loc_004DA260: push 00422C20h ; UDT_1_00422C20
  loc_004DA265: call [00401098h] ; __vbaRecDestruct
  loc_004DA26B: lea edx, var_7C
  loc_004DA26E: mov var_120, edx
  loc_004DA274: lea eax, var_120
  loc_004DA27A: push eax
  loc_004DA27B: push 00422C40h ; UDT_2_00422C40
  loc_004DA280: call __vbaAryDestruct
  loc_004DA282: ret
  loc_004DA283: mov eax, arg_8
  loc_004DA286: mov ecx, [eax]
  loc_004DA288: push eax
  loc_004DA289: call [ecx+00000008h]
  loc_004DA28C: mov eax, var_C
  loc_004DA28F: mov ecx, var_1C
  loc_004DA292: mov fs:[00000000h], ecx
  loc_004DA299: pop edi
  loc_004DA29A: pop esi
  loc_004DA29B: pop ebx
  loc_004DA29C: mov esp, ebp
  loc_004DA29E: pop ebp
  loc_004DA29F: retn 0004h
End Sub

Private Sub cmdImprimir_Click() '4DA960
  loc_004DA960: push ebp
  loc_004DA961: mov ebp, esp
  loc_004DA963: sub esp, 0000000Ch
  loc_004DA966: push 0040C696h ; __vbaExceptHandler
  loc_004DA96B: mov eax, fs:[00000000h]
  loc_004DA971: push eax
  loc_004DA972: mov fs:[00000000h], esp
  loc_004DA979: sub esp, 0000000Ch
  loc_004DA97C: push ebx
  loc_004DA97D: push esi
  loc_004DA97E: push edi
  loc_004DA97F: mov var_C, esp
  loc_004DA982: mov var_8, 0040C670h
  loc_004DA989: mov esi, arg_8
  loc_004DA98C: mov eax, esi
  loc_004DA98E: and eax, 00000001h
  loc_004DA991: mov var_4, eax
  loc_004DA994: and esi, FFFFFFFEh
  loc_004DA997: push esi
  loc_004DA998: mov arg_8, esi
  loc_004DA99B: mov ecx, [esi]
  loc_004DA99D: call [ecx+00000004h]
  loc_004DA9A0: mov edx, [esi]
  loc_004DA9A2: push esi
  loc_004DA9A3: call [edx+000002B8h]
  loc_004DA9A9: test eax, eax
  loc_004DA9AB: fnclex
  loc_004DA9AD: jge 004DA9C1h
  loc_004DA9AF: push 000002B8h
  loc_004DA9B4: push 00422B7Ch
  loc_004DA9B9: push esi
  loc_004DA9BA: push eax
  loc_004DA9BB: call [004010A8h] ; __vbaHresultCheckObj
  loc_004DA9C1: mov var_4, 00000000h
  loc_004DA9C8: mov eax, arg_8
  loc_004DA9CB: push eax
  loc_004DA9CC: mov ecx, [eax]
  loc_004DA9CE: call [ecx+00000008h]
  loc_004DA9D1: mov eax, var_4
  loc_004DA9D4: mov ecx, var_14
  loc_004DA9D7: pop edi
  loc_004DA9D8: pop esi
  loc_004DA9D9: mov fs:[00000000h], ecx
  loc_004DA9E0: pop ebx
  loc_004DA9E1: mov esp, ebp
  loc_004DA9E3: pop ebp
  loc_004DA9E4: retn 0004h
End Sub

Private Sub Form_Load() '4DA9F0
  loc_004DA9F0: push ebp
  loc_004DA9F1: mov ebp, esp
  loc_004DA9F3: sub esp, 0000000Ch
  loc_004DA9F6: push 0040C696h ; __vbaExceptHandler
  loc_004DA9FB: mov eax, fs:[00000000h]
  loc_004DAA01: push eax
  loc_004DAA02: mov fs:[00000000h], esp
  loc_004DAA09: sub esp, 00000028h
  loc_004DAA0C: push ebx
  loc_004DAA0D: push esi
  loc_004DAA0E: push edi
  loc_004DAA0F: mov var_C, esp
  loc_004DAA12: mov var_8, 0040C678h
  loc_004DAA19: mov esi, arg_8
  loc_004DAA1C: mov eax, esi
  loc_004DAA1E: and eax, 00000001h
  loc_004DAA21: mov var_4, eax
  loc_004DAA24: and esi, FFFFFFFEh
  loc_004DAA27: push esi
  loc_004DAA28: mov arg_8, esi
  loc_004DAA2B: mov ecx, [esi]
  loc_004DAA2D: call [ecx+00000004h]
  loc_004DAA30: mov edi, [00401308h] ; __vbaStrToAnsi
  loc_004DAA36: lea edx, var_24
  loc_004DAA39: xor eax, eax
  loc_004DAA3B: push 004235FCh ; "WIN.INI"
  loc_004DAA40: push edx
  loc_004DAA41: mov var_1C, eax
  loc_004DAA44: mov var_20, eax
  loc_004DAA47: mov var_24, eax
  loc_004DAA4A: mov var_28, eax
  loc_004DAA4D: call edi
  loc_004DAA4F: push eax
  loc_004DAA50: push 004235F0h ; "-1"
  loc_004DAA55: call [004012BCh] ; __vbaI4Str
  loc_004DAA5B: push eax
  loc_004DAA5C: lea eax, var_20
  loc_004DAA5F: push 004235E0h ; "MAPI"
  loc_004DAA64: push eax
  loc_004DAA65: call edi
  loc_004DAA67: push eax
  loc_004DAA68: lea ecx, var_1C
  loc_004DAA6B: push 004235D0h ; "MAIL"
  loc_004DAA70: push ecx
  loc_004DAA71: call edi
  loc_004DAA73: push eax
  loc_004DAA74: call 00422CA4h ; GetPrivateProfileInt(%x1e, %x2e, %x3e, %x4e)
  loc_004DAA79: mov ebx, eax
  loc_004DAA7B: call [0040109Ch] ; __vbaSetSystemError
  loc_004DAA81: lea edx, var_24
  loc_004DAA84: lea eax, var_20
  loc_004DAA87: push edx
  loc_004DAA88: lea ecx, var_1C
  loc_004DAA8B: push eax
  loc_004DAA8C: push ecx
  loc_004DAA8D: push 00000003h
  loc_004DAA8F: call [004012C8h] ; __vbaFreeStrList
  loc_004DAA95: mov edx, [esi]
  loc_004DAA97: add esp, 00000010h
  loc_004DAA9A: push esi
  loc_004DAA9B: call [edx+00000304h]
  loc_004DAAA1: push eax
  loc_004DAAA2: lea eax, var_28
  loc_004DAAA5: push eax
  loc_004DAAA6: call [004010FCh] ; __vbaObjSet
  loc_004DAAAC: xor edx, edx
  loc_004DAAAE: cmp ebx, 00000001h
  loc_004DAAB1: setz dl
  loc_004DAAB4: mov edi, eax
  loc_004DAAB6: neg edx
  loc_004DAAB8: mov ecx, [edi]
  loc_004DAABA: push edx
  loc_004DAABB: push edi
  loc_004DAABC: call [ecx+0000008Ch]
  loc_004DAAC2: test eax, eax
  loc_004DAAC4: fnclex
  loc_004DAAC6: jge 004DAADAh
  loc_004DAAC8: push 0000008Ch
  loc_004DAACD: push 0042360Ch
  loc_004DAAD2: push edi
  loc_004DAAD3: push eax
  loc_004DAAD4: call [004010A8h] ; __vbaHresultCheckObj
  loc_004DAADA: lea ecx, var_28
  loc_004DAADD: call [004013ACh] ; __vbaFreeObj
  loc_004DAAE3: mov eax, [esi+00000038h]
  loc_004DAAE6: push eax
  loc_004DAAE7: push 00418F58h
  loc_004DAAEC: call [0040118Ch] ; __vbaStrCmp
  loc_004DAAF2: test eax, eax
  loc_004DAAF4: jnz 004DAB7Dh
  loc_004DAAFA: mov ecx, [esi]
  loc_004DAAFC: push esi
  loc_004DAAFD: call [ecx+00000304h]
  loc_004DAB03: mov ebx, [004010FCh] ; __vbaObjSet
  loc_004DAB09: lea edx, var_28
  loc_004DAB0C: push eax
  loc_004DAB0D: push edx
  loc_004DAB0E: call ebx
  loc_004DAB10: mov edi, eax
  loc_004DAB12: push 00000000h
  loc_004DAB14: push edi
  loc_004DAB15: mov eax, [edi]
  loc_004DAB17: call [eax+0000008Ch]
  loc_004DAB1D: test eax, eax
  loc_004DAB1F: fnclex
  loc_004DAB21: jge 004DAB35h
  loc_004DAB23: push 0000008Ch
  loc_004DAB28: push 0042360Ch
  loc_004DAB2D: push edi
  loc_004DAB2E: push eax
  loc_004DAB2F: call [004010A8h] ; __vbaHresultCheckObj
  loc_004DAB35: mov edi, [004013ACh] ; __vbaFreeObj
  loc_004DAB3B: lea ecx, var_28
  loc_004DAB3E: call edi
  loc_004DAB40: mov ecx, [esi]
  loc_004DAB42: push esi
  loc_004DAB43: call [ecx+00000304h]
  loc_004DAB49: lea edx, var_28
  loc_004DAB4C: push eax
  loc_004DAB4D: push edx
  loc_004DAB4E: call ebx
  loc_004DAB50: mov esi, eax
  loc_004DAB52: push 00423620h ; "Não existe endereço de e-mail para envio!"
  loc_004DAB57: push esi
  loc_004DAB58: mov eax, [esi]
  loc_004DAB5A: call [eax+00000174h]
  loc_004DAB60: test eax, eax
  loc_004DAB62: fnclex
  loc_004DAB64: jge 004DAB78h
  loc_004DAB66: push 00000174h
  loc_004DAB6B: push 0042360Ch
  loc_004DAB70: push esi
  loc_004DAB71: push eax
  loc_004DAB72: call [004010A8h] ; __vbaHresultCheckObj
  loc_004DAB78: lea ecx, var_28
  loc_004DAB7B: call edi
  loc_004DAB7D: mov var_4, 00000000h
  loc_004DAB84: push 004DABADh
  loc_004DAB89: jmp 004DABACh
  loc_004DAB8B: lea ecx, var_24
  loc_004DAB8E: lea edx, var_20
  loc_004DAB91: push ecx
  loc_004DAB92: lea eax, var_1C
  loc_004DAB95: push edx
  loc_004DAB96: push eax
  loc_004DAB97: push 00000003h
  loc_004DAB99: call [004012C8h] ; __vbaFreeStrList
  loc_004DAB9F: add esp, 00000010h
  loc_004DABA2: lea ecx, var_28
  loc_004DABA5: call [004013ACh] ; __vbaFreeObj
  loc_004DABAB: ret
  loc_004DABAC: ret
  loc_004DABAD: mov eax, arg_8
  loc_004DABB0: push eax
  loc_004DABB1: mov ecx, [eax]
  loc_004DABB3: call [ecx+00000008h]
  loc_004DABB6: mov eax, var_4
  loc_004DABB9: mov ecx, var_14
  loc_004DABBC: pop edi
  loc_004DABBD: pop esi
  loc_004DABBE: mov fs:[00000000h], ecx
  loc_004DABC5: pop ebx
  loc_004DABC6: mov esp, ebp
  loc_004DABC8: pop ebp
  loc_004DABC9: retn 0004h
End Sub

Private Sub cmdAcao_Click(Index As Integer) '4DA630
  loc_004DA630: push ebp
  loc_004DA631: mov ebp, esp
  loc_004DA633: sub esp, 0000000Ch
  loc_004DA636: push 0040C696h ; __vbaExceptHandler
  loc_004DA63B: mov eax, fs:[00000000h]
  loc_004DA641: push eax
  loc_004DA642: mov fs:[00000000h], esp
  loc_004DA649: sub esp, 00000020h
  loc_004DA64C: push ebx
  loc_004DA64D: push esi
  loc_004DA64E: push edi
  loc_004DA64F: mov var_C, esp
  loc_004DA652: mov var_8, 0040C640h
  loc_004DA659: mov esi, arg_8
  loc_004DA65C: mov eax, esi
  loc_004DA65E: and eax, 00000001h
  loc_004DA661: mov var_4, eax
  loc_004DA664: and esi, FFFFFFFEh
  loc_004DA667: push esi
  loc_004DA668: mov arg_8, esi
  loc_004DA66B: mov ecx, [esi]
  loc_004DA66D: call [ecx+00000004h]
  loc_004DA670: mov edx, arg_C
  loc_004DA673: xor ebx, ebx
  loc_004DA675: mov var_18, ebx
  loc_004DA678: mov var_1C, ebx
  loc_004DA67B: movsx eax, [edx]
  loc_004DA67E: sub eax, ebx
  loc_004DA680: jz 004DA6AAh
  loc_004DA682: dec eax
  loc_004DA683: jz 004DA699h
  loc_004DA685: dec eax
  loc_004DA686: jnz 004DA6C2h
  loc_004DA688: mov [004DC024h], 00000004h
  loc_004DA692: mov edx, 00423590h ; "Foi feita uma nova tentativa"
  loc_004DA697: jmp 004DA6B9h
  loc_004DA699: mov [004DC024h], 00000005h
  loc_004DA6A3: mov edx, 00423560h ; "O erro foi ignorado "
  loc_004DA6A8: jmp 004DA6B9h
  loc_004DA6AA: mov [004DC024h], 00000003h
  loc_004DA6B4: mov edx, 00423528h ; "O programa foi terminado"
  loc_004DA6B9: lea ecx, var_18
  loc_004DA6BC: call [004012B8h] ; __vbaStrCopy
  loc_004DA6C2: mov eax, [esi]
  loc_004DA6C4: lea ecx, var_18
  loc_004DA6C7: push ecx
  loc_004DA6C8: push esi
  loc_004DA6C9: call [eax+00000704h]
  loc_004DA6CF: cmp [004DCB20h], ebx
  loc_004DA6D5: jnz 004DA6E7h
  loc_004DA6D7: push 004DCB20h
  loc_004DA6DC: push 00419C8Ch
  loc_004DA6E1: call [0040129Ch] ; __vbaNew2
  loc_004DA6E7: mov edi, [004DCB20h]
  loc_004DA6ED: lea eax, var_1C
  loc_004DA6F0: push esi
  loc_004DA6F1: push eax
  loc_004DA6F2: mov edx, [edi]
  loc_004DA6F4: mov var_34, edx
  loc_004DA6F7: call [00401108h] ; __vbaObjSetAddref
  loc_004DA6FD: mov ecx, var_34
  loc_004DA700: push eax
  loc_004DA701: push edi
  loc_004DA702: call [ecx+00000010h]
  loc_004DA705: cmp eax, ebx
  loc_004DA707: fnclex
  loc_004DA709: jge 004DA71Ah
  loc_004DA70B: push 00000010h
  loc_004DA70D: push 00419C7Ch
  loc_004DA712: push edi
  loc_004DA713: push eax
  loc_004DA714: call [004010A8h] ; __vbaHresultCheckObj
  loc_004DA71A: lea ecx, var_1C
  loc_004DA71D: call [004013ACh] ; __vbaFreeObj
  loc_004DA723: mov var_4, ebx
  loc_004DA726: push 004DA741h
  loc_004DA72B: jmp 004DA737h
  loc_004DA72D: lea ecx, var_1C
  loc_004DA730: call [004013ACh] ; __vbaFreeObj
  loc_004DA736: ret
  loc_004DA737: lea ecx, var_18
  loc_004DA73A: call [004013A8h] ; __vbaFreeStr
  loc_004DA740: ret
  loc_004DA741: mov eax, arg_8
  loc_004DA744: push eax
  loc_004DA745: mov edx, [eax]
  loc_004DA747: call [edx+00000008h]
  loc_004DA74A: mov eax, var_4
  loc_004DA74D: mov ecx, var_14
  loc_004DA750: pop edi
  loc_004DA751: pop esi
  loc_004DA752: mov fs:[00000000h], ecx
  loc_004DA759: pop ebx
  loc_004DA75A: mov esp, ebp
  loc_004DA75C: pop ebp
  loc_004DA75D: retn 0008h
End Sub

Public Sub SetProgrammerData(data) '4DA760
  loc_004DA760: push ebp
  loc_004DA761: mov ebp, esp
  loc_004DA763: sub esp, 0000000Ch
  loc_004DA766: push 0040C696h ; __vbaExceptHandler
  loc_004DA76B: mov eax, fs:[00000000h]
  loc_004DA771: push eax
  loc_004DA772: mov fs:[00000000h], esp
  loc_004DA779: sub esp, 0000003Ch
  loc_004DA77C: push ebx
  loc_004DA77D: push esi
  loc_004DA77E: push edi
  loc_004DA77F: mov var_C, esp
  loc_004DA782: mov var_8, 0040C650h
  loc_004DA789: xor edi, edi
  loc_004DA78B: mov var_4, edi
  loc_004DA78E: mov esi, arg_8
  loc_004DA791: push esi
  loc_004DA792: mov eax, [esi]
  loc_004DA794: call [eax+00000004h]
  loc_004DA797: sub esp, 00000010h
  loc_004DA79A: mov ecx, 00000002h
  loc_004DA79F: mov edx, esp
  loc_004DA7A1: mov var_18, edi
  loc_004DA7A4: mov var_28, edi
  loc_004DA7A7: mov edi, var_34
  loc_004DA7AA: mov [edx], ecx
  loc_004DA7AC: mov ebx, var_2C
  loc_004DA7AF: xor eax, eax
  loc_004DA7B1: push 00000001h
  loc_004DA7B3: mov [edx+00000004h], edi
  loc_004DA7B6: lea ecx, var_28
  loc_004DA7B9: mov [edx+00000008h], eax
  loc_004DA7BC: mov eax, arg_C
  loc_004DA7BF: push eax
  loc_004DA7C0: push ecx
  loc_004DA7C1: mov [edx+0000000Ch], ebx
  loc_004DA7C4: call [00401114h] ; __vbaVarIndexLoad
  loc_004DA7CA: add esp, 0000001Ch
  loc_004DA7CD: push eax
  loc_004DA7CE: call [00401040h] ; __vbaStrVarMove
  loc_004DA7D4: mov edx, eax
  loc_004DA7D6: lea ecx, var_18
  loc_004DA7D9: call [00401358h] ; __vbaStrMove
  loc_004DA7DF: mov edx, eax
  loc_004DA7E1: lea ecx, [esi+00000034h]
  loc_004DA7E4: call [004012B8h] ; __vbaStrCopy
  loc_004DA7EA: lea ecx, var_18
  loc_004DA7ED: call [004013A8h] ; __vbaFreeStr
  loc_004DA7F3: lea ecx, var_28
  loc_004DA7F6: call [00401034h] ; __vbaFreeVar
  loc_004DA7FC: sub esp, 00000010h
  loc_004DA7FF: mov ecx, 00000002h
  loc_004DA804: mov edx, esp
  loc_004DA806: mov eax, 00000001h
  loc_004DA80B: push eax
  loc_004DA80C: mov [edx], ecx
  loc_004DA80E: lea ecx, var_28
  loc_004DA811: mov [edx+00000004h], edi
  loc_004DA814: mov [edx+00000008h], eax
  loc_004DA817: mov eax, arg_C
  loc_004DA81A: push eax
  loc_004DA81B: push ecx
  loc_004DA81C: mov [edx+0000000Ch], ebx
  loc_004DA81F: call [00401114h] ; __vbaVarIndexLoad
  loc_004DA825: add esp, 0000001Ch
  loc_004DA828: push eax
  loc_004DA829: call [00401040h] ; __vbaStrVarMove
  loc_004DA82F: mov edx, eax
  loc_004DA831: lea ecx, var_18
  loc_004DA834: call [00401358h] ; __vbaStrMove
  loc_004DA83A: mov edx, eax
  loc_004DA83C: lea ecx, [esi+00000038h]
  loc_004DA83F: call [004012B8h] ; __vbaStrCopy
  loc_004DA845: lea ecx, var_18
  loc_004DA848: call [004013A8h] ; __vbaFreeStr
  loc_004DA84E: lea ecx, var_28
  loc_004DA851: call [00401034h] ; __vbaFreeVar
  loc_004DA857: push 004DA872h
  loc_004DA85C: jmp 004DA871h
  loc_004DA85E: lea ecx, var_18
  loc_004DA861: call [004013A8h] ; __vbaFreeStr
  loc_004DA867: lea ecx, var_28
  loc_004DA86A: call [00401034h] ; __vbaFreeVar
  loc_004DA870: ret
  loc_004DA871: ret
  loc_004DA872: mov eax, arg_8
  loc_004DA875: push eax
  loc_004DA876: mov edx, [eax]
  loc_004DA878: call [edx+00000008h]
  loc_004DA87B: mov eax, var_4
  loc_004DA87E: mov ecx, var_14
  loc_004DA881: pop edi
  loc_004DA882: pop esi
  loc_004DA883: mov fs:[00000000h], ecx
  loc_004DA88A: pop ebx
  loc_004DA88B: mov esp, ebp
  loc_004DA88D: pop ebp
  loc_004DA88E: retn 0008h
End Sub

Public Property Let ErrDetails(s) '4DA8A0
  loc_004DA8A0: push ebp
  loc_004DA8A1: mov ebp, esp
  loc_004DA8A3: sub esp, 0000000Ch
  loc_004DA8A6: push 0040C696h ; __vbaExceptHandler
  loc_004DA8AB: mov eax, fs:[00000000h]
  loc_004DA8B1: push eax
  loc_004DA8B2: mov fs:[00000000h], esp
  loc_004DA8B9: sub esp, 00000014h
  loc_004DA8BC: push ebx
  loc_004DA8BD: push esi
  loc_004DA8BE: push edi
  loc_004DA8BF: mov var_C, esp
  loc_004DA8C2: mov var_8, 0040C660h
  loc_004DA8C9: xor edi, edi
  loc_004DA8CB: mov var_4, edi
  loc_004DA8CE: mov esi, arg_8
  loc_004DA8D1: push esi
  loc_004DA8D2: mov eax, [esi]
  loc_004DA8D4: call [eax+00000004h]
  loc_004DA8D7: mov ecx, [esi]
  loc_004DA8D9: push esi
  loc_004DA8DA: mov var_18, edi
  loc_004DA8DD: call [ecx+00000314h]
  loc_004DA8E3: lea edx, var_18
  loc_004DA8E6: push eax
  loc_004DA8E7: push edx
  loc_004DA8E8: call [004010FCh] ; __vbaObjSet
  loc_004DA8EE: mov ecx, arg_C
  loc_004DA8F1: mov esi, eax
  loc_004DA8F3: mov edx, [ecx]
  loc_004DA8F5: mov eax, [esi]
  loc_004DA8F7: push edx
  loc_004DA8F8: push esi
  loc_004DA8F9: call [eax+000000A4h]
  loc_004DA8FF: cmp eax, edi
  loc_004DA901: fnclex
  loc_004DA903: jge 004DA917h
  loc_004DA905: push 000000A4h
  loc_004DA90A: push 0041CDB0h
  loc_004DA90F: push esi
  loc_004DA910: push eax
  loc_004DA911: call [004010A8h] ; __vbaHresultCheckObj
  loc_004DA917: lea ecx, var_18
  loc_004DA91A: call [004013ACh] ; __vbaFreeObj
  loc_004DA920: push 004DA932h
  loc_004DA925: jmp 004DA931h
  loc_004DA927: lea ecx, var_18
  loc_004DA92A: call [004013ACh] ; __vbaFreeObj
  loc_004DA930: ret
  loc_004DA931: ret
  loc_004DA932: mov eax, arg_8
  loc_004DA935: push eax
  loc_004DA936: mov ecx, [eax]
  loc_004DA938: call [ecx+00000008h]
  loc_004DA93B: mov eax, var_4
  loc_004DA93E: mov ecx, var_14
  loc_004DA941: pop edi
  loc_004DA942: pop esi
  loc_004DA943: mov fs:[00000000h], ecx
  loc_004DA94A: pop ebx
  loc_004DA94B: mov esp, ebp
  loc_004DA94D: pop ebp
  loc_004DA94E: retn 0008h
End Sub

Private Sub Proc_17_6_4DA2B0() '4DA2B0
  loc_004DA2B0: push ebp
  loc_004DA2B1: mov ebp, esp
  loc_004DA2B3: sub esp, 00000008h
  loc_004DA2B6: push 0040C696h ; __vbaExceptHandler
  loc_004DA2BB: mov eax, fs:[00000000h]
  loc_004DA2C1: push eax
  loc_004DA2C2: mov fs:[00000000h], esp
  loc_004DA2C9: sub esp, 0000005Ch
  loc_004DA2CC: push ebx
  loc_004DA2CD: push esi
  loc_004DA2CE: push edi
  loc_004DA2CF: mov var_8, esp
  loc_004DA2D2: mov var_4, 0040C630h
  loc_004DA2D9: xor edi, edi
  loc_004DA2DB: lea edx, var_58
  loc_004DA2DE: lea ecx, var_38
  loc_004DA2E1: mov var_14, edi
  loc_004DA2E4: mov var_18, edi
  loc_004DA2E7: mov var_20, edi
  loc_004DA2EA: mov var_24, edi
  loc_004DA2ED: mov var_28, edi
  loc_004DA2F0: mov var_38, edi
  loc_004DA2F3: mov var_48, edi
  loc_004DA2F6: mov var_50, 0041FAD8h ; "-"
  loc_004DA2FD: mov var_58, 00000008h
  loc_004DA304: call [0040130Ch] ; __vbaVarDup
  loc_004DA30A: lea eax, var_38
  loc_004DA30D: lea ecx, var_48
  loc_004DA310: push eax
  loc_004DA311: push 0000004Eh
  loc_004DA313: push ecx
  loc_004DA314: call [00401248h] ; rtcStringVar
  loc_004DA31A: lea edx, var_48
  loc_004DA31D: push edx
  loc_004DA31E: call [00401040h] ; __vbaStrVarMove
  loc_004DA324: mov ebx, [00401358h] ; __vbaStrMove
  loc_004DA32A: mov edx, eax
  loc_004DA32C: lea ecx, var_14
  loc_004DA32F: call ebx
  loc_004DA331: lea eax, var_48
  loc_004DA334: lea ecx, var_38
  loc_004DA337: push eax
  loc_004DA338: push ecx
  loc_004DA339: push 00000002h
  loc_004DA33B: call [0040104Ch] ; __vbaFreeVarList
  loc_004DA341: add esp, 0000000Ch
  loc_004DA344: lea edx, var_38
  loc_004DA347: mov var_30, 80020004h
  loc_004DA34E: mov var_38, 0000000Ah
  loc_004DA355: push edx
  loc_004DA356: call [00401290h] ; rtcFreeFile
  loc_004DA35C: movsx eax, ax
  loc_004DA35F: lea ecx, var_38
  loc_004DA362: mov var_1C, eax
  loc_004DA365: call [00401034h] ; __vbaFreeVar
  loc_004DA36B: cmp [004DCB20h], edi
  loc_004DA371: jnz 004DA383h
  loc_004DA373: push 004DCB20h
  loc_004DA378: push 00419C8Ch
  loc_004DA37D: call [0040129Ch] ; __vbaNew2
  loc_004DA383: mov esi, [004DCB20h]
  loc_004DA389: lea edx, var_28
  loc_004DA38C: push edx
  loc_004DA38D: push esi
  loc_004DA38E: mov ecx, [esi]
  loc_004DA390: call [ecx+00000014h]
  loc_004DA393: cmp eax, edi
  loc_004DA395: fnclex
  loc_004DA397: jge 004DA3A8h
  loc_004DA399: push 00000014h
  loc_004DA39B: push 00419C7Ch
  loc_004DA3A0: push esi
  loc_004DA3A1: push eax
  loc_004DA3A2: call [004010A8h] ; __vbaHresultCheckObj
  loc_004DA3A8: mov eax, var_28
  loc_004DA3AB: lea edx, var_20
  loc_004DA3AE: push edx
  loc_004DA3AF: push eax
  loc_004DA3B0: mov ecx, [eax]
  loc_004DA3B2: mov esi, eax
  loc_004DA3B4: call [ecx+00000050h]
  loc_004DA3B7: cmp eax, edi
  loc_004DA3B9: fnclex
  loc_004DA3BB: jge 004DA3CCh
  loc_004DA3BD: push 00000050h
  loc_004DA3BF: push 0041A7A0h
  loc_004DA3C4: push esi
  loc_004DA3C5: push eax
  loc_004DA3C6: call [004010A8h] ; __vbaHresultCheckObj
  loc_004DA3CC: mov eax, var_20
  loc_004DA3CF: push eax
  loc_004DA3D0: push 00423504h ; "\Erros.txt"
  loc_004DA3D5: call [00401084h] ; __vbaStrCat
  loc_004DA3DB: mov edx, eax
  loc_004DA3DD: lea ecx, var_18
  loc_004DA3E0: call ebx
  loc_004DA3E2: lea ecx, var_20
  loc_004DA3E5: call [004013A8h] ; __vbaFreeStr
  loc_004DA3EB: lea ecx, var_28
  loc_004DA3EE: call [004013ACh] ; __vbaFreeObj
  loc_004DA3F4: mov ecx, var_18
  loc_004DA3F7: mov edi, [004011A8h] ; __vbaI2I4
  loc_004DA3FD: push ecx
  loc_004DA3FE: mov ecx, var_1C
  loc_004DA401: call edi
  loc_004DA403: push eax
  loc_004DA404: push FFFFFFFFh
  loc_004DA406: push 00000008h
  loc_004DA408: call [0040128Ch] ; __vbaFileOpen
  loc_004DA40E: mov ebx, arg_8
  loc_004DA411: push ebx
  loc_004DA412: mov edx, [ebx]
  loc_004DA414: call [edx+00000314h]
  loc_004DA41A: push eax
  loc_004DA41B: lea eax, var_28
  loc_004DA41E: push eax
  loc_004DA41F: call [004010FCh] ; __vbaObjSet
  loc_004DA425: mov esi, eax
  loc_004DA427: lea edx, var_20
  loc_004DA42A: push edx
  loc_004DA42B: push esi
  loc_004DA42C: mov ecx, [esi]
  loc_004DA42E: call [ecx+000000A0h]
  loc_004DA434: test eax, eax
  loc_004DA436: fnclex
  loc_004DA438: jge 004DA44Ch
  loc_004DA43A: push 000000A0h
  loc_004DA43F: push 0041CDB0h
  loc_004DA444: push esi
  loc_004DA445: push eax
  loc_004DA446: call [004010A8h] ; __vbaHresultCheckObj
  loc_004DA44C: mov eax, var_20
  loc_004DA44F: mov ecx, var_1C
  loc_004DA452: push eax
  loc_004DA453: call edi
  loc_004DA455: mov esi, [00401224h] ; __vbaPrintFile
  loc_004DA45B: push eax
  loc_004DA45C: push 00423520h
  loc_004DA461: call __vbaPrintFile
  loc_004DA463: add esp, 0000000Ch
  loc_004DA466: lea ecx, var_20
  loc_004DA469: call [004013A8h] ; __vbaFreeStr
  loc_004DA46F: lea ecx, var_28
  loc_004DA472: call [004013ACh] ; __vbaFreeObj
  loc_004DA478: mov ecx, var_1C
  loc_004DA47B: push 00418F58h
  loc_004DA480: call edi
  loc_004DA482: push eax
  loc_004DA483: push 00423520h
  loc_004DA488: call __vbaPrintFile
  loc_004DA48A: mov ecx, [ebx]
  loc_004DA48C: add esp, 0000000Ch
  loc_004DA48F: push ebx
  loc_004DA490: call [ecx+0000030Ch]
  loc_004DA496: lea edx, var_28
  loc_004DA499: push eax
  loc_004DA49A: push edx
  loc_004DA49B: call [004010FCh] ; __vbaObjSet
  loc_004DA4A1: mov esi, eax
  loc_004DA4A3: lea ecx, var_20
  loc_004DA4A6: push ecx
  loc_004DA4A7: push esi
  loc_004DA4A8: mov eax, [esi]
  loc_004DA4AA: call [eax+000000A0h]
  loc_004DA4B0: test eax, eax
  loc_004DA4B2: fnclex
  loc_004DA4B4: jge 004DA4C8h
  loc_004DA4B6: push 000000A0h
  loc_004DA4BB: push 0041CDB0h
  loc_004DA4C0: push esi
  loc_004DA4C1: push eax
  loc_004DA4C2: call [004010A8h] ; __vbaHresultCheckObj
  loc_004DA4C8: mov edx, var_20
  loc_004DA4CB: push edx
  loc_004DA4CC: call [00401074h] ; rtcTrimBstr
  loc_004DA4D2: mov edx, eax
  loc_004DA4D4: lea ecx, var_24
  loc_004DA4D7: call [00401358h] ; __vbaStrMove
  loc_004DA4DD: push eax
  loc_004DA4DE: push 00418F58h
  loc_004DA4E3: call [0040118Ch] ; __vbaStrCmp
  loc_004DA4E9: mov esi, eax
  loc_004DA4EB: lea eax, var_24
  loc_004DA4EE: neg esi
  loc_004DA4F0: sbb esi, esi
  loc_004DA4F2: lea ecx, var_20
  loc_004DA4F5: push eax
  loc_004DA4F6: push ecx
  loc_004DA4F7: neg esi
  loc_004DA4F9: push 00000002h
  loc_004DA4FB: neg esi
  loc_004DA4FD: call [004012C8h] ; __vbaFreeStrList
  loc_004DA503: add esp, 0000000Ch
  loc_004DA506: lea ecx, var_28
  loc_004DA509: call [004013ACh] ; __vbaFreeObj
  loc_004DA50F: test si, si
  loc_004DA512: jz 004DA593h
  loc_004DA514: mov edx, [ebx]
  loc_004DA516: push ebx
  loc_004DA517: call [edx+0000030Ch]
  loc_004DA51D: push eax
  loc_004DA51E: lea eax, var_28
  loc_004DA521: push eax
  loc_004DA522: call [004010FCh] ; __vbaObjSet
  loc_004DA528: mov esi, eax
  loc_004DA52A: lea edx, var_20
  loc_004DA52D: push edx
  loc_004DA52E: push esi
  loc_004DA52F: mov ecx, [esi]
  loc_004DA531: call [ecx+000000A0h]
  loc_004DA537: test eax, eax
  loc_004DA539: fnclex
  loc_004DA53B: jge 004DA54Fh
  loc_004DA53D: push 000000A0h
  loc_004DA542: push 0041CDB0h
  loc_004DA547: push esi
  loc_004DA548: push eax
  loc_004DA549: call [004010A8h] ; __vbaHresultCheckObj
  loc_004DA54F: mov eax, var_20
  loc_004DA552: mov esi, var_1C
  loc_004DA555: push eax
  loc_004DA556: mov ecx, esi
  loc_004DA558: call edi
  loc_004DA55A: mov ebx, [00401224h] ; __vbaPrintFile
  loc_004DA560: push eax
  loc_004DA561: push 00423520h
  loc_004DA566: call ebx
  loc_004DA568: add esp, 0000000Ch
  loc_004DA56B: lea ecx, var_20
  loc_004DA56E: call [004013A8h] ; __vbaFreeStr
  loc_004DA574: lea ecx, var_28
  loc_004DA577: call [004013ACh] ; __vbaFreeObj
  loc_004DA57D: push 00418F58h
  loc_004DA582: mov ecx, esi
  loc_004DA584: call edi
  loc_004DA586: push eax
  loc_004DA587: push 00423520h
  loc_004DA58C: call ebx
  loc_004DA58E: add esp, 0000000Ch
  loc_004DA591: jmp 004DA59Ch
  loc_004DA593: mov esi, var_1C
  loc_004DA596: mov ebx, [00401224h] ; __vbaPrintFile
  loc_004DA59C: mov ecx, arg_C
  loc_004DA59F: mov edx, [ecx]
  loc_004DA5A1: mov ecx, esi
  loc_004DA5A3: push edx
  loc_004DA5A4: call edi
  loc_004DA5A6: push eax
  loc_004DA5A7: push 00423520h
  loc_004DA5AC: call ebx
  loc_004DA5AE: mov eax, var_14
  loc_004DA5B1: add esp, 0000000Ch
  loc_004DA5B4: mov ecx, esi
  loc_004DA5B6: push eax
  loc_004DA5B7: call edi
  loc_004DA5B9: push eax
  loc_004DA5BA: push 00423520h
  loc_004DA5BF: call ebx
  loc_004DA5C1: add esp, 0000000Ch
  loc_004DA5C4: mov ecx, esi
  loc_004DA5C6: call edi
  loc_004DA5C8: push eax
  loc_004DA5C9: call [00401174h] ; __vbaFileClose
  loc_004DA5CF: push 004DA617h
  loc_004DA5D4: jmp 004DA606h
  loc_004DA5D6: lea ecx, var_24
  loc_004DA5D9: lea edx, var_20
  loc_004DA5DC: push ecx
  loc_004DA5DD: push edx
  loc_004DA5DE: push 00000002h
  loc_004DA5E0: call [004012C8h] ; __vbaFreeStrList
  loc_004DA5E6: add esp, 0000000Ch
  loc_004DA5E9: lea ecx, var_28
  loc_004DA5EC: call [004013ACh] ; __vbaFreeObj
  loc_004DA5F2: lea eax, var_48
  loc_004DA5F5: lea ecx, var_38
  loc_004DA5F8: push eax
  loc_004DA5F9: push ecx
  loc_004DA5FA: push 00000002h
  loc_004DA5FC: call [0040104Ch] ; __vbaFreeVarList
  loc_004DA602: add esp, 0000000Ch
  loc_004DA605: ret
  loc_004DA606: mov esi, [004013A8h] ; __vbaFreeStr
  loc_004DA60C: lea ecx, var_14
  loc_004DA60F: call __vbaFreeStr
  loc_004DA611: lea ecx, var_18
  loc_004DA614: call __vbaFreeStr
  loc_004DA616: ret
  loc_004DA617: mov ecx, var_10
  loc_004DA61A: pop edi
  loc_004DA61B: pop esi
  loc_004DA61C: xor eax, eax
  loc_004DA61E: mov fs:[00000000h], ecx
  loc_004DA625: pop ebx
  loc_004DA626: mov esp, ebp
  loc_004DA628: pop ebp
  loc_004DA629: retn 0008h
End Sub
