
Private Sub Proc_16_0_4D89D0() '4D89D0
  loc_004D89D0: push ebp
  loc_004D89D1: mov ebp, esp
  loc_004D89D3: sub esp, 00000018h
  loc_004D89D6: push 0040C696h ; __vbaExceptHandler
  loc_004D89DB: mov eax, fs:[00000000h]
  loc_004D89E1: push eax
  loc_004D89E2: mov fs:[00000000h], esp
  loc_004D89E9: mov eax, 0000016Ch
  loc_004D89EE: call 0040C690h ; __vbaChkstk
  loc_004D89F3: push ebx
  loc_004D89F4: push esi
  loc_004D89F5: push edi
  loc_004D89F6: mov var_18, esp
  loc_004D89F9: mov var_14, 0040C598h ; "&"
  loc_004D8A00: mov var_10, 00000000h
  loc_004D8A07: mov var_C, 00000000h
  loc_004D8A0E: mov var_4, 00000001h
  loc_004D8A15: mov var_4, 00000002h
  loc_004D8A1C: call [004012DCh] ; rtcErrObj
  loc_004D8A22: push eax
  loc_004D8A23: lea eax, var_8C
  loc_004D8A29: push eax
  loc_004D8A2A: call [004010FCh] ; __vbaObjSet
  loc_004D8A30: mov var_130, eax
  loc_004D8A36: lea ecx, var_12C
  loc_004D8A3C: push ecx
  loc_004D8A3D: mov edx, var_130
  loc_004D8A43: mov eax, [edx]
  loc_004D8A45: mov ecx, var_130
  loc_004D8A4B: push ecx
  loc_004D8A4C: call [eax+0000001Ch]
  loc_004D8A4F: fnclex
  loc_004D8A51: mov var_134, eax
  loc_004D8A57: cmp var_134, 00000000h
  loc_004D8A5E: jge 004D8A83h
  loc_004D8A60: push 0000001Ch
  loc_004D8A62: push 004188D4h
  loc_004D8A67: mov edx, var_130
  loc_004D8A6D: push edx
  loc_004D8A6E: mov eax, var_134
  loc_004D8A74: push eax
  loc_004D8A75: call [004010A8h] ; __vbaHresultCheckObj
  loc_004D8A7B: mov var_164, eax
  loc_004D8A81: jmp 004D8A8Dh
  loc_004D8A83: mov var_164, 00000000h
  loc_004D8A8D: call [004012DCh] ; rtcErrObj
  loc_004D8A93: push eax
  loc_004D8A94: lea ecx, var_90
  loc_004D8A9A: push ecx
  loc_004D8A9B: call [004010FCh] ; __vbaObjSet
  loc_004D8AA1: mov var_138, eax
  loc_004D8AA7: lea edx, var_3C
  loc_004D8AAA: push edx
  loc_004D8AAB: mov eax, var_138
  loc_004D8AB1: mov ecx, [eax]
  loc_004D8AB3: mov edx, var_138
  loc_004D8AB9: push edx
  loc_004D8ABA: call [ecx+0000002Ch]
  loc_004D8ABD: fnclex
  loc_004D8ABF: mov var_13C, eax
  loc_004D8AC5: cmp var_13C, 00000000h
  loc_004D8ACC: jge 004D8AF1h
  loc_004D8ACE: push 0000002Ch
  loc_004D8AD0: push 004188D4h
  loc_004D8AD5: mov eax, var_138
  loc_004D8ADB: push eax
  loc_004D8ADC: mov ecx, var_13C
  loc_004D8AE2: push ecx
  loc_004D8AE3: call [004010A8h] ; __vbaHresultCheckObj
  loc_004D8AE9: mov var_168, eax
  loc_004D8AEF: jmp 004D8AFBh
  loc_004D8AF1: mov var_168, 00000000h
  loc_004D8AFB: cmp [004DCB20h], 00000000h
  loc_004D8B02: jnz 004D8B20h
  loc_004D8B04: push 004DCB20h
  loc_004D8B09: push 00419C8Ch
  loc_004D8B0E: call [0040129Ch] ; __vbaNew2
  loc_004D8B14: mov var_16C, 004DCB20h
  loc_004D8B1E: jmp 004D8B2Ah
  loc_004D8B20: mov var_16C, 004DCB20h
  loc_004D8B2A: mov edx, var_16C
  loc_004D8B30: mov eax, [edx]
  loc_004D8B32: mov var_140, eax
  loc_004D8B38: lea ecx, var_94
  loc_004D8B3E: push ecx
  loc_004D8B3F: mov edx, var_140
  loc_004D8B45: mov eax, [edx]
  loc_004D8B47: mov ecx, var_140
  loc_004D8B4D: push ecx
  loc_004D8B4E: call [eax+00000014h]
  loc_004D8B51: fnclex
  loc_004D8B53: mov var_144, eax
  loc_004D8B59: cmp var_144, 00000000h
  loc_004D8B60: jge 004D8B85h
  loc_004D8B62: push 00000014h
  loc_004D8B64: push 00419C7Ch
  loc_004D8B69: mov edx, var_140
  loc_004D8B6F: push edx
  loc_004D8B70: mov eax, var_144
  loc_004D8B76: push eax
  loc_004D8B77: call [004010A8h] ; __vbaHresultCheckObj
  loc_004D8B7D: mov var_170, eax
  loc_004D8B83: jmp 004D8B8Fh
  loc_004D8B85: mov var_170, 00000000h
  loc_004D8B8F: mov ecx, var_94
  loc_004D8B95: mov var_148, ecx
  loc_004D8B9B: lea edx, var_58
  loc_004D8B9E: push edx
  loc_004D8B9F: mov eax, var_148
  loc_004D8BA5: mov ecx, [eax]
  loc_004D8BA7: mov edx, var_148
  loc_004D8BAD: push edx
  loc_004D8BAE: call [ecx+00000058h]
  loc_004D8BB1: fnclex
  loc_004D8BB3: mov var_14C, eax
  loc_004D8BB9: cmp var_14C, 00000000h
  loc_004D8BC0: jge 004D8BE5h
  loc_004D8BC2: push 00000058h
  loc_004D8BC4: push 0041A7A0h
  loc_004D8BC9: mov eax, var_148
  loc_004D8BCF: push eax
  loc_004D8BD0: mov ecx, var_14C
  loc_004D8BD6: push ecx
  loc_004D8BD7: call [004010A8h] ; __vbaHresultCheckObj
  loc_004D8BDD: mov var_174, eax
  loc_004D8BE3: jmp 004D8BEFh
  loc_004D8BE5: mov var_174, 00000000h
  loc_004D8BEF: push 004228D4h ; "Número do Erro      : "
  loc_004D8BF4: mov edx, var_12C
  loc_004D8BFA: push edx
  loc_004D8BFB: call [00401024h] ; __vbaStrI4
  loc_004D8C01: mov edx, eax
  loc_004D8C03: lea ecx, var_30
  loc_004D8C06: call [00401358h] ; __vbaStrMove
  loc_004D8C0C: push eax
  loc_004D8C0D: call [00401084h] ; __vbaStrCat
  loc_004D8C13: mov edx, eax
  loc_004D8C15: lea ecx, var_34
  loc_004D8C18: call [00401358h] ; __vbaStrMove
  loc_004D8C1E: push eax
  loc_004D8C1F: push 0041C394h ; vbCrLf
  loc_004D8C24: call [00401084h] ; __vbaStrCat
  loc_004D8C2A: mov edx, eax
  loc_004D8C2C: lea ecx, var_38
  loc_004D8C2F: call [00401358h] ; __vbaStrMove
  loc_004D8C35: push eax
  loc_004D8C36: push 00422908h ; "Descrição           : "
  loc_004D8C3B: call [00401084h] ; __vbaStrCat
  loc_004D8C41: mov edx, eax
  loc_004D8C43: lea ecx, var_40
  loc_004D8C46: call [00401358h] ; __vbaStrMove
  loc_004D8C4C: push eax
  loc_004D8C4D: mov eax, var_3C
  loc_004D8C50: push eax
  loc_004D8C51: call [00401084h] ; __vbaStrCat
  loc_004D8C57: mov edx, eax
  loc_004D8C59: lea ecx, var_44
  loc_004D8C5C: call [00401358h] ; __vbaStrMove
  loc_004D8C62: push eax
  loc_004D8C63: push 0041C394h ; vbCrLf
  loc_004D8C68: call [00401084h] ; __vbaStrCat
  loc_004D8C6E: mov edx, eax
  loc_004D8C70: lea ecx, var_48
  loc_004D8C73: call [00401358h] ; __vbaStrMove
  loc_004D8C79: push eax
  loc_004D8C7A: push 0042293Ch ; "Controle interno    : "
  loc_004D8C7F: call [00401084h] ; __vbaStrCat
  loc_004D8C85: mov edx, eax
  loc_004D8C87: lea ecx, var_4C
  loc_004D8C8A: call [00401358h] ; __vbaStrMove
  loc_004D8C90: push eax
  loc_004D8C91: push 004185A8h
  loc_004D8C96: call [00401084h] ; __vbaStrCat
  loc_004D8C9C: mov edx, eax
  loc_004D8C9E: lea ecx, var_50
  loc_004D8CA1: call [00401358h] ; __vbaStrMove
  loc_004D8CA7: push eax
  loc_004D8CA8: push 0041C394h ; vbCrLf
  loc_004D8CAD: call [00401084h] ; __vbaStrCat
  loc_004D8CB3: mov edx, eax
  loc_004D8CB5: lea ecx, var_54
  loc_004D8CB8: call [00401358h] ; __vbaStrMove
  loc_004D8CBE: push eax
  loc_004D8CBF: push 00422970h ; "Aplicação/Rotina    : "
  loc_004D8CC4: call [00401084h] ; __vbaStrCat
  loc_004D8CCA: mov edx, eax
  loc_004D8CCC: lea ecx, var_5C
  loc_004D8CCF: call [00401358h] ; __vbaStrMove
  loc_004D8CD5: push eax
  loc_004D8CD6: mov ecx, var_58
  loc_004D8CD9: push ecx
  loc_004D8CDA: call [00401084h] ; __vbaStrCat
  loc_004D8CE0: mov edx, eax
  loc_004D8CE2: lea ecx, var_60
  loc_004D8CE5: call [00401358h] ; __vbaStrMove
  loc_004D8CEB: push eax
  loc_004D8CEC: push 0041CB84h ; "/"
  loc_004D8CF1: call [00401084h] ; __vbaStrCat
  loc_004D8CF7: mov edx, eax
  loc_004D8CF9: lea ecx, var_64
  loc_004D8CFC: call [00401358h] ; __vbaStrMove
  loc_004D8D02: push eax
  loc_004D8D03: mov edx, arg_8
  loc_004D8D06: mov eax, [edx]
  loc_004D8D08: push eax
  loc_004D8D09: call [00401084h] ; __vbaStrCat
  loc_004D8D0F: mov edx, eax
  loc_004D8D11: lea ecx, var_68
  loc_004D8D14: call [00401358h] ; __vbaStrMove
  loc_004D8D1A: push eax
  loc_004D8D1B: push 0041C394h ; vbCrLf
  loc_004D8D20: call [00401084h] ; __vbaStrCat
  loc_004D8D26: mov edx, eax
  loc_004D8D28: lea ecx, var_6C
  loc_004D8D2B: call [00401358h] ; __vbaStrMove
  loc_004D8D31: push eax
  loc_004D8D32: push 004229A4h ; "Nome do Procedimento: "
  loc_004D8D37: call [00401084h] ; __vbaStrCat
  loc_004D8D3D: mov edx, eax
  loc_004D8D3F: lea ecx, var_70
  loc_004D8D42: call [00401358h] ; __vbaStrMove
  loc_004D8D48: push eax
  loc_004D8D49: mov ecx, arg_C
  loc_004D8D4C: mov edx, [ecx]
  loc_004D8D4E: push edx
  loc_004D8D4F: call [00401084h] ; __vbaStrCat
  loc_004D8D55: mov edx, eax
  loc_004D8D57: lea ecx, var_74
  loc_004D8D5A: call [00401358h] ; __vbaStrMove
  loc_004D8D60: push eax
  loc_004D8D61: push 0041C394h ; vbCrLf
  loc_004D8D66: call [00401084h] ; __vbaStrCat
  loc_004D8D6C: mov edx, eax
  loc_004D8D6E: lea ecx, var_78
  loc_004D8D71: call [00401358h] ; __vbaStrMove
  loc_004D8D77: push eax
  loc_004D8D78: push 004229D8h ; "Numero da Linha     : "
  loc_004D8D7D: call [00401084h] ; __vbaStrCat
  loc_004D8D83: mov edx, eax
  loc_004D8D85: lea ecx, var_7C
  loc_004D8D88: call [00401358h] ; __vbaStrMove
  loc_004D8D8E: push eax
  loc_004D8D8F: call [00401228h] ; rtcGetErl
  loc_004D8D95: push eax
  loc_004D8D96: call [00401024h] ; __vbaStrI4
  loc_004D8D9C: mov edx, eax
  loc_004D8D9E: lea ecx, var_80
  loc_004D8DA1: call [00401358h] ; __vbaStrMove
  loc_004D8DA7: push eax
  loc_004D8DA8: call [00401084h] ; __vbaStrCat
  loc_004D8DAE: mov edx, eax
  loc_004D8DB0: lea ecx, var_84
  loc_004D8DB6: call [00401358h] ; __vbaStrMove
  loc_004D8DBC: push eax
  loc_004D8DBD: push 0041C394h ; vbCrLf
  loc_004D8DC2: call [00401084h] ; __vbaStrCat
  loc_004D8DC8: mov edx, eax
  loc_004D8DCA: lea ecx, var_88
  loc_004D8DD0: call [00401358h] ; __vbaStrMove
  loc_004D8DD6: push eax
  loc_004D8DD7: push 00422A0Ch ; "Data e hora         : "
  loc_004D8DDC: call [00401084h] ; __vbaStrCat
  loc_004D8DE2: mov var_AC, eax
  loc_004D8DE8: mov var_B4, 00000008h
  loc_004D8DF2: lea eax, var_A4
  loc_004D8DF8: push eax
  loc_004D8DF9: call [0040138Ch] ; rtcGetPresentDate
  loc_004D8DFF: lea ecx, var_B4
  loc_004D8E05: push ecx
  loc_004D8E06: lea edx, var_A4
  loc_004D8E0C: push edx
  loc_004D8E0D: lea eax, var_C4
  loc_004D8E13: push eax
  loc_004D8E14: call [0040126Ch] ; __vbaVarCat
  loc_004D8E1A: push eax
  loc_004D8E1B: call [00401040h] ; __vbaStrVarMove
  loc_004D8E21: mov edx, eax
  loc_004D8E23: lea ecx, var_2C
  loc_004D8E26: call [00401358h] ; __vbaStrMove
  loc_004D8E2C: lea ecx, var_88
  loc_004D8E32: push ecx
  loc_004D8E33: lea edx, var_84
  loc_004D8E39: push edx
  loc_004D8E3A: lea eax, var_80
  loc_004D8E3D: push eax
  loc_004D8E3E: lea ecx, var_7C
  loc_004D8E41: push ecx
  loc_004D8E42: lea edx, var_78
  loc_004D8E45: push edx
  loc_004D8E46: lea eax, var_74
  loc_004D8E49: push eax
  loc_004D8E4A: lea ecx, var_70
  loc_004D8E4D: push ecx
  loc_004D8E4E: lea edx, var_6C
  loc_004D8E51: push edx
  loc_004D8E52: lea eax, var_68
  loc_004D8E55: push eax
  loc_004D8E56: lea ecx, var_64
  loc_004D8E59: push ecx
  loc_004D8E5A: lea edx, var_60
  loc_004D8E5D: push edx
  loc_004D8E5E: lea eax, var_58
  loc_004D8E61: push eax
  loc_004D8E62: lea ecx, var_5C
  loc_004D8E65: push ecx
  loc_004D8E66: lea edx, var_54
  loc_004D8E69: push edx
  loc_004D8E6A: lea eax, var_50
  loc_004D8E6D: push eax
  loc_004D8E6E: lea ecx, var_4C
  loc_004D8E71: push ecx
  loc_004D8E72: lea edx, var_48
  loc_004D8E75: push edx
  loc_004D8E76: lea eax, var_44
  loc_004D8E79: push eax
  loc_004D8E7A: lea ecx, var_3C
  loc_004D8E7D: push ecx
  loc_004D8E7E: lea edx, var_40
  loc_004D8E81: push edx
  loc_004D8E82: lea eax, var_38
  loc_004D8E85: push eax
  loc_004D8E86: lea ecx, var_34
  loc_004D8E89: push ecx
  loc_004D8E8A: lea edx, var_30
  loc_004D8E8D: push edx
  loc_004D8E8E: push 00000017h
  loc_004D8E90: call [004012C8h] ; __vbaFreeStrList
  loc_004D8E96: add esp, 00000060h
  loc_004D8E99: lea eax, var_94
  loc_004D8E9F: push eax
  loc_004D8EA0: lea ecx, var_90
  loc_004D8EA6: push ecx
  loc_004D8EA7: lea edx, var_8C
  loc_004D8EAD: push edx
  loc_004D8EAE: push 00000003h
  loc_004D8EB0: call [00401058h] ; __vbaFreeObjList
  loc_004D8EB6: add esp, 00000010h
  loc_004D8EB9: lea eax, var_C4
  loc_004D8EBF: push eax
  loc_004D8EC0: lea ecx, var_A4
  loc_004D8EC6: push ecx
  loc_004D8EC7: lea edx, var_B4
  loc_004D8ECD: push edx
  loc_004D8ECE: push 00000003h
  loc_004D8ED0: call [0040104Ch] ; __vbaFreeVarList
  loc_004D8ED6: add esp, 00000010h
  loc_004D8ED9: mov var_4, 00000003h
  loc_004D8EE0: push FFFFFFFFh
  loc_004D8EE2: call [004010F8h] ; __vbaOnError
  loc_004D8EE8: mov var_4, 00000004h
  loc_004D8EEF: mov eax, var_2C
  loc_004D8EF2: push eax
  loc_004D8EF3: push 0041C394h ; vbCrLf
  loc_004D8EF8: call [00401084h] ; __vbaStrCat
  loc_004D8EFE: mov edx, eax
  loc_004D8F00: lea ecx, var_30
  loc_004D8F03: call [00401358h] ; __vbaStrMove
  loc_004D8F09: push eax
  loc_004D8F0A: push 00422A40h ; "Usuário do sistema  : "
  loc_004D8F0F: call [00401084h] ; __vbaStrCat
  loc_004D8F15: mov edx, eax
  loc_004D8F17: lea ecx, var_34
  loc_004D8F1A: call [00401358h] ; __vbaStrMove
  loc_004D8F20: push eax
  loc_004D8F21: mov ecx, [004DC0C0h]
  loc_004D8F27: push ecx
  loc_004D8F28: call [00401084h] ; __vbaStrCat
  loc_004D8F2E: mov edx, eax
  loc_004D8F30: lea ecx, var_2C
  loc_004D8F33: call [00401358h] ; __vbaStrMove
  loc_004D8F39: lea edx, var_34
  loc_004D8F3C: push edx
  loc_004D8F3D: lea eax, var_30
  loc_004D8F40: push eax
  loc_004D8F41: push 00000002h
  loc_004D8F43: call [004012C8h] ; __vbaFreeStrList
  loc_004D8F49: add esp, 0000000Ch
  loc_004D8F4C: mov var_4, 00000005h
  loc_004D8F53: push 00000000h
  loc_004D8F55: call [004010F8h] ; __vbaOnError
  loc_004D8F5B: mov var_4, 00000006h
  loc_004D8F62: mov ecx, var_2C
  loc_004D8F65: push ecx
  loc_004D8F66: push 0041C394h ; vbCrLf
  loc_004D8F6B: call [00401084h] ; __vbaStrCat
  loc_004D8F71: mov edx, eax
  loc_004D8F73: lea ecx, var_30
  loc_004D8F76: call [00401358h] ; __vbaStrMove
  loc_004D8F7C: push eax
  loc_004D8F7D: push 00422A74h ; "Nome do Computador  : "
  loc_004D8F82: call [00401084h] ; __vbaStrCat
  loc_004D8F88: mov edx, eax
  loc_004D8F8A: lea ecx, var_34
  loc_004D8F8D: call [00401358h] ; __vbaStrMove
  loc_004D8F93: push eax
  loc_004D8F94: call 004D9580h
  loc_004D8F99: mov edx, eax
  loc_004D8F9B: lea ecx, var_38
  loc_004D8F9E: call [00401358h] ; __vbaStrMove
  loc_004D8FA4: push eax
  loc_004D8FA5: call [00401084h] ; __vbaStrCat
  loc_004D8FAB: mov edx, eax
  loc_004D8FAD: lea ecx, var_2C
  loc_004D8FB0: call [00401358h] ; __vbaStrMove
  loc_004D8FB6: lea edx, var_38
  loc_004D8FB9: push edx
  loc_004D8FBA: lea eax, var_34
  loc_004D8FBD: push eax
  loc_004D8FBE: lea ecx, var_30
  loc_004D8FC1: push ecx
  loc_004D8FC2: push 00000003h
  loc_004D8FC4: call [004012C8h] ; __vbaFreeStrList
  loc_004D8FCA: add esp, 00000010h
  loc_004D8FCD: mov var_4, 00000007h
  loc_004D8FD4: mov edx, 00422ADCh ; "MODULO"
  loc_004D8FD9: lea ecx, var_34
  loc_004D8FDC: call [004012B8h] ; __vbaStrCopy
  loc_004D8FE2: mov edx, var_2C
  loc_004D8FE5: push edx
  loc_004D8FE6: push 0041C394h ; vbCrLf
  loc_004D8FEB: call [00401084h] ; __vbaStrCat
  loc_004D8FF1: mov edx, eax
  loc_004D8FF3: lea ecx, var_30
  loc_004D8FF6: call [00401358h] ; __vbaStrMove
  loc_004D8FFC: push eax
  loc_004D8FFD: push 00422AA8h ; "Código do Módulo    : "
  loc_004D9002: call [00401084h] ; __vbaStrCat
  loc_004D9008: mov edx, eax
  loc_004D900A: lea ecx, var_38
  loc_004D900D: call [00401358h] ; __vbaStrMove
  loc_004D9013: push eax
  loc_004D9014: lea eax, var_34
  loc_004D9017: push eax
  loc_004D9018: call 004D96F0h
  loc_004D901D: mov edx, eax
  loc_004D901F: lea ecx, var_3C
  loc_004D9022: call [00401358h] ; __vbaStrMove
  loc_004D9028: push eax
  loc_004D9029: call [00401084h] ; __vbaStrCat
  loc_004D902F: mov edx, eax
  loc_004D9031: lea ecx, var_2C
  loc_004D9034: call [00401358h] ; __vbaStrMove
  loc_004D903A: lea ecx, var_3C
  loc_004D903D: push ecx
  loc_004D903E: lea edx, var_38
  loc_004D9041: push edx
  loc_004D9042: lea eax, var_34
  loc_004D9045: push eax
  loc_004D9046: lea ecx, var_30
  loc_004D9049: push ecx
  loc_004D904A: push 00000004h
  loc_004D904C: call [004012C8h] ; __vbaFreeStrList
  loc_004D9052: add esp, 00000014h
  loc_004D9055: mov var_4, 00000008h
  loc_004D905C: cmp [004DC298h], 00000000h
  loc_004D9063: jnz 004D9081h
  loc_004D9065: push 004DC298h
  loc_004D906A: push 0040E73Ch
  loc_004D906F: call [0040129Ch] ; __vbaNew2
  loc_004D9075: mov var_178, 004DC298h
  loc_004D907F: jmp 004D908Bh
  loc_004D9081: mov var_178, 004DC298h
  loc_004D908B: mov edx, var_178
  loc_004D9091: mov eax, [edx]
  loc_004D9093: mov var_130, eax
  loc_004D9099: push 00000000h
  loc_004D909B: push 00000005h
  loc_004D909D: push 00000001h
  loc_004D909F: push 00000000h
  loc_004D90A1: lea ecx, var_C8
  loc_004D90A7: push ecx
  loc_004D90A8: push 00000010h
  loc_004D90AA: push 00000880h
  loc_004D90AF: call [004011E0h] ; __vbaRedim
  loc_004D90B5: add esp, 0000001Ch
  loc_004D90B8: mov var_D0, 00418F58h
  loc_004D90C2: mov var_D8, 00000008h
  loc_004D90CC: lea edx, var_D8
  loc_004D90D2: mov eax, var_C8
  loc_004D90D8: xor ecx, ecx
  loc_004D90DA: sub ecx, [eax+00000014h]
  loc_004D90DD: shl ecx, 04h
  loc_004D90E0: mov eax, var_C8
  loc_004D90E6: mov eax, [eax+0000000Ch]
  loc_004D90E9: add ecx, eax
  loc_004D90EB: call [00401330h] ; __vbaVarCopy
  loc_004D90F1: mov var_E0, 00418F58h
  loc_004D90FB: mov var_E8, 00000008h
  loc_004D9105: lea edx, var_E8
  loc_004D910B: mov ecx, var_C8
  loc_004D9111: mov eax, 00000001h
  loc_004D9116: sub eax, [ecx+00000014h]
  loc_004D9119: shl eax, 04h
  loc_004D911C: mov ecx, var_C8
  loc_004D9122: mov ecx, [ecx+0000000Ch]
  loc_004D9125: add ecx, eax
  loc_004D9127: call [00401330h] ; __vbaVarCopy
  loc_004D912D: mov var_F0, 00422AF0h ; "Claudio Nunes"
  loc_004D9137: mov var_F8, 00000008h
  loc_004D9141: lea edx, var_F8
  loc_004D9147: mov eax, var_C8
  loc_004D914D: mov ecx, 00000002h
  loc_004D9152: sub ecx, [eax+00000014h]
  loc_004D9155: shl ecx, 04h
  loc_004D9158: mov eax, var_C8
  loc_004D915E: mov eax, [eax+0000000Ch]
  loc_004D9161: add ecx, eax
  loc_004D9163: call [00401330h] ; __vbaVarCopy
  loc_004D9169: mov var_100, 00422B10h ; "META SISTEMAS & ASSESSORIA"
  loc_004D9173: mov var_108, 00000008h
  loc_004D917D: lea edx, var_108
  loc_004D9183: mov ecx, var_C8
  loc_004D9189: mov eax, 00000003h
  loc_004D918E: sub eax, [ecx+00000014h]
  loc_004D9191: shl eax, 04h
  loc_004D9194: mov ecx, var_C8
  loc_004D919A: mov ecx, [ecx+0000000Ch]
  loc_004D919D: add ecx, eax
  loc_004D919F: call [00401330h] ; __vbaVarCopy
  loc_004D91A5: mov var_110, 00422B4Ch ; "622961962119"
  loc_004D91AF: mov var_118, 00000008h
  loc_004D91B9: lea edx, var_118
  loc_004D91BF: mov eax, var_C8
  loc_004D91C5: mov ecx, 00000004h
  loc_004D91CA: sub ecx, [eax+00000014h]
  loc_004D91CD: shl ecx, 04h
  loc_004D91D0: mov eax, var_C8
  loc_004D91D6: mov eax, [eax+0000000Ch]
  loc_004D91D9: add ecx, eax
  loc_004D91DB: call [00401330h] ; __vbaVarCopy
  loc_004D91E1: mov var_120, 00422B6Ch ; "2798214"
  loc_004D91EB: mov var_128, 00000008h
  loc_004D91F5: lea edx, var_128
  loc_004D91FB: mov ecx, var_C8
  loc_004D9201: mov eax, 00000005h
  loc_004D9206: sub eax, [ecx+00000014h]
  loc_004D9209: shl eax, 04h
  loc_004D920C: mov ecx, var_C8
  loc_004D9212: mov ecx, [ecx+0000000Ch]
  loc_004D9215: add ecx, eax
  loc_004D9217: call [00401330h] ; __vbaVarCopy
  loc_004D921D: lea edx, var_C8
  loc_004D9223: push edx
  loc_004D9224: lea eax, var_A4
  loc_004D922A: push eax
  loc_004D922B: call [004011F8h] ; rtcArray
  loc_004D9231: lea ecx, var_C8
  loc_004D9237: push ecx
  loc_004D9238: push 00000000h
  loc_004D923A: call [00401154h] ; __vbaErase
  loc_004D9240: lea edx, var_A4
  loc_004D9246: push edx
  loc_004D9247: mov eax, var_130
  loc_004D924D: mov ecx, [eax]
  loc_004D924F: mov edx, var_130
  loc_004D9255: push edx
  loc_004D9256: call [ecx+000006F8h]
  loc_004D925C: fnclex
  loc_004D925E: mov var_134, eax
  loc_004D9264: cmp var_134, 00000000h
  loc_004D926B: jge 004D9293h
  loc_004D926D: push 000006F8h
  loc_004D9272: push 00422BACh
  loc_004D9277: mov eax, var_130
  loc_004D927D: push eax
  loc_004D927E: mov ecx, var_134
  loc_004D9284: push ecx
  loc_004D9285: call [004010A8h] ; __vbaHresultCheckObj
  loc_004D928B: mov var_17C, eax
  loc_004D9291: jmp 004D929Dh
  loc_004D9293: mov var_17C, 00000000h
  loc_004D929D: lea ecx, var_A4
  loc_004D92A3: call [00401034h] ; __vbaFreeVar
  loc_004D92A9: mov var_4, 00000009h
  loc_004D92B0: cmp [004DC298h], 00000000h
  loc_004D92B7: jnz 004D92D5h
  loc_004D92B9: push 004DC298h
  loc_004D92BE: push 0040E73Ch
  loc_004D92C3: call [0040129Ch] ; __vbaNew2
  loc_004D92C9: mov var_180, 004DC298h
  loc_004D92D3: jmp 004D92DFh
  loc_004D92D5: mov var_180, 004DC298h
  loc_004D92DF: mov edx, var_180
  loc_004D92E5: mov eax, [edx]
  loc_004D92E7: mov var_130, eax
  loc_004D92ED: mov edx, var_2C
  loc_004D92F0: lea ecx, var_30
  loc_004D92F3: call [004012B8h] ; __vbaStrCopy
  loc_004D92F9: lea ecx, var_30
  loc_004D92FC: push ecx
  loc_004D92FD: mov edx, var_130
  loc_004D9303: mov eax, [edx]
  loc_004D9305: mov ecx, var_130
  loc_004D930B: push ecx
  loc_004D930C: call [eax+000006FCh]
  loc_004D9312: fnclex
  loc_004D9314: mov var_134, eax
  loc_004D931A: cmp var_134, 00000000h
  loc_004D9321: jge 004D9349h
  loc_004D9323: push 000006FCh
  loc_004D9328: push 00422BACh
  loc_004D932D: mov edx, var_130
  loc_004D9333: push edx
  loc_004D9334: mov eax, var_134
  loc_004D933A: push eax
  loc_004D933B: call [004010A8h] ; __vbaHresultCheckObj
  loc_004D9341: mov var_184, eax
  loc_004D9347: jmp 004D9353h
  loc_004D9349: mov var_184, 00000000h
  loc_004D9353: lea ecx, var_30
  loc_004D9356: call [004013A8h] ; __vbaFreeStr
  loc_004D935C: mov var_4, 0000000Ah
  loc_004D9363: cmp [004DC298h], 00000000h
  loc_004D936A: jnz 004D9388h
  loc_004D936C: push 004DC298h
  loc_004D9371: push 0040E73Ch
  loc_004D9376: call [0040129Ch] ; __vbaNew2
  loc_004D937C: mov var_188, 004DC298h
  loc_004D9386: jmp 004D9392h
  loc_004D9388: mov var_188, 004DC298h
  loc_004D9392: mov ecx, var_188
  loc_004D9398: mov edx, [ecx]
  loc_004D939A: mov var_130, edx
  loc_004D93A0: mov var_E0, 80020004h
  loc_004D93AA: mov var_E8, 0000000Ah
  loc_004D93B4: mov var_D0, 00000001h
  loc_004D93BE: mov var_D8, 00000002h
  loc_004D93C8: mov eax, 00000010h
  loc_004D93CD: call 0040C690h ; __vbaChkstk
  loc_004D93D2: mov eax, esp
  loc_004D93D4: mov ecx, var_E8
  loc_004D93DA: mov [eax], ecx
  loc_004D93DC: mov edx, var_E4
  loc_004D93E2: mov [eax+00000004h], edx
  loc_004D93E5: mov ecx, var_E0
  loc_004D93EB: mov [eax+00000008h], ecx
  loc_004D93EE: mov edx, var_DC
  loc_004D93F4: mov [eax+0000000Ch], edx
  loc_004D93F7: mov eax, 00000010h
  loc_004D93FC: call 0040C690h ; __vbaChkstk
  loc_004D9401: mov eax, esp
  loc_004D9403: mov ecx, var_D8
  loc_004D9409: mov [eax], ecx
  loc_004D940B: mov edx, var_D4
  loc_004D9411: mov [eax+00000004h], edx
  loc_004D9414: mov ecx, var_D0
  loc_004D941A: mov [eax+00000008h], ecx
  loc_004D941D: mov edx, var_CC
  loc_004D9423: mov [eax+0000000Ch], edx
  loc_004D9426: mov eax, var_130
  loc_004D942C: mov ecx, [eax]
  loc_004D942E: mov edx, var_130
  loc_004D9434: push edx
  loc_004D9435: call [ecx+000002B0h]
  loc_004D943B: fnclex
  loc_004D943D: mov var_134, eax
  loc_004D9443: cmp var_134, 00000000h
  loc_004D944A: jge 004D9472h
  loc_004D944C: push 000002B0h
  loc_004D9451: push 00422B7Ch
  loc_004D9456: mov eax, var_130
  loc_004D945C: push eax
  loc_004D945D: mov ecx, var_134
  loc_004D9463: push ecx
  loc_004D9464: call [004010A8h] ; __vbaHresultCheckObj
  loc_004D946A: mov var_18C, eax
  loc_004D9470: jmp 004D947Ch
  loc_004D9472: mov var_18C, 00000000h
  loc_004D947C: mov var_4, 0000000Bh
  loc_004D9483: mov edx, [004DC024h]
  loc_004D9489: mov var_28, edx
  loc_004D948C: push 004D955Dh
  loc_004D9491: jmp 004D9553h
  loc_004D9496: lea eax, var_88
  loc_004D949C: push eax
  loc_004D949D: lea ecx, var_84
  loc_004D94A3: push ecx
  loc_004D94A4: lea edx, var_80
  loc_004D94A7: push edx
  loc_004D94A8: lea eax, var_7C
  loc_004D94AB: push eax
  loc_004D94AC: lea ecx, var_78
  loc_004D94AF: push ecx
  loc_004D94B0: lea edx, var_74
  loc_004D94B3: push edx
  loc_004D94B4: lea eax, var_70
  loc_004D94B7: push eax
  loc_004D94B8: lea ecx, var_6C
  loc_004D94BB: push ecx
  loc_004D94BC: lea edx, var_68
  loc_004D94BF: push edx
  loc_004D94C0: lea eax, var_64
  loc_004D94C3: push eax
  loc_004D94C4: lea ecx, var_60
  loc_004D94C7: push ecx
  loc_004D94C8: lea edx, var_5C
  loc_004D94CB: push edx
  loc_004D94CC: lea eax, var_58
  loc_004D94CF: push eax
  loc_004D94D0: lea ecx, var_54
  loc_004D94D3: push ecx
  loc_004D94D4: lea edx, var_50
  loc_004D94D7: push edx
  loc_004D94D8: lea eax, var_4C
  loc_004D94DB: push eax
  loc_004D94DC: lea ecx, var_48
  loc_004D94DF: push ecx
  loc_004D94E0: lea edx, var_44
  loc_004D94E3: push edx
  loc_004D94E4: lea eax, var_40
  loc_004D94E7: push eax
  loc_004D94E8: lea ecx, var_3C
  loc_004D94EB: push ecx
  loc_004D94EC: lea edx, var_38
  loc_004D94EF: push edx
  loc_004D94F0: lea eax, var_34
  loc_004D94F3: push eax
  loc_004D94F4: lea ecx, var_30
  loc_004D94F7: push ecx
  loc_004D94F8: push 00000017h
  loc_004D94FA: call [004012C8h] ; __vbaFreeStrList
  loc_004D9500: add esp, 00000060h
  loc_004D9503: lea edx, var_94
  loc_004D9509: push edx
  loc_004D950A: lea eax, var_90
  loc_004D9510: push eax
  loc_004D9511: lea ecx, var_8C
  loc_004D9517: push ecx
  loc_004D9518: push 00000003h
  loc_004D951A: call [00401058h] ; __vbaFreeObjList
  loc_004D9520: add esp, 00000010h
  loc_004D9523: lea edx, var_C4
  loc_004D9529: push edx
  loc_004D952A: lea eax, var_B4
  loc_004D9530: push eax
  loc_004D9531: lea ecx, var_A4
  loc_004D9537: push ecx
  loc_004D9538: push 00000003h
  loc_004D953A: call [0040104Ch] ; __vbaFreeVarList
  loc_004D9540: add esp, 00000010h
  loc_004D9543: lea edx, var_C8
  loc_004D9549: push edx
  loc_004D954A: push 00000000h
  loc_004D954C: call [004010C4h] ; __vbaAryDestruct
  loc_004D9552: ret
  loc_004D9553: lea ecx, var_2C
  loc_004D9556: call [004013A8h] ; __vbaFreeStr
  loc_004D955C: ret
  loc_004D955D: mov eax, var_28
  loc_004D9560: mov ecx, var_20
  loc_004D9563: mov fs:[00000000h], ecx
  loc_004D956A: pop edi
  loc_004D956B: pop esi
  loc_004D956C: pop ebx
  loc_004D956D: mov esp, ebp
  loc_004D956F: pop ebp
  loc_004D9570: retn 0008h
End Sub

Private Sub Proc_16_1_4D9580() '4D9580
  loc_004D9580: push ebp
  loc_004D9581: mov ebp, esp
  loc_004D9583: sub esp, 0000000Ch
  loc_004D9586: push 0040C696h ; __vbaExceptHandler
  loc_004D958B: mov eax, fs:[00000000h]
  loc_004D9591: push eax
  loc_004D9592: mov fs:[00000000h], esp
  loc_004D9599: sub esp, 00000038h
  loc_004D959C: push ebx
  loc_004D959D: push esi
  loc_004D959E: push edi
  loc_004D959F: mov var_C, esp
  loc_004D95A2: mov var_8, 0040C5E8h
  loc_004D95A9: mov ebx, [00401280h] ; rtcBstrFromAnsi
  loc_004D95AF: xor edi, edi
  loc_004D95B1: push edi
  loc_004D95B2: mov var_18, edi
  loc_004D95B5: mov var_1C, edi
  loc_004D95B8: mov var_20, edi
  loc_004D95BB: mov var_30, edi
  loc_004D95BE: mov var_40, edi
  loc_004D95C1: mov var_44, edi
  loc_004D95C4: call ebx
  loc_004D95C6: mov var_28, eax
  loc_004D95C9: lea eax, var_30
  loc_004D95CC: push eax
  loc_004D95CD: lea ecx, var_40
  loc_004D95D0: push 000000FFh
  loc_004D95D5: push ecx
  loc_004D95D6: mov var_30, 00000008h
  loc_004D95DD: call [00401248h] ; rtcStringVar
  loc_004D95E3: lea edx, var_40
  loc_004D95E6: push edx
  loc_004D95E7: call [00401040h] ; __vbaStrVarMove
  loc_004D95ED: mov esi, [00401358h] ; __vbaStrMove
  loc_004D95F3: mov edx, eax
  loc_004D95F5: lea ecx, var_18
  loc_004D95F8: call __vbaStrMove
  loc_004D95FA: lea eax, var_40
  loc_004D95FD: lea ecx, var_30
  loc_004D9600: push eax
  loc_004D9601: push ecx
  loc_004D9602: push 00000002h
  loc_004D9604: call [0040104Ch] ; __vbaFreeVarList
  loc_004D960A: mov eax, var_18
  loc_004D960D: add esp, 0000000Ch
  loc_004D9610: lea edx, var_44
  loc_004D9613: lea ecx, var_20
  loc_004D9616: push edx
  loc_004D9617: push eax
  loc_004D9618: push ecx
  loc_004D9619: mov var_44, 000000FFh
  loc_004D9620: call [00401308h] ; __vbaStrToAnsi
  loc_004D9626: push eax
  loc_004D9627: call 004188A4h ; GetComputerName(%x1e, %x2e)
  loc_004D962C: call [0040109Ch] ; __vbaSetSystemError
  loc_004D9632: mov edx, var_20
  loc_004D9635: lea eax, var_18
  loc_004D9638: push edx
  loc_004D9639: push eax
  loc_004D963A: call [0040122Ch] ; __vbaStrToUnicode
  loc_004D9640: lea ecx, var_20
  loc_004D9643: call [004013A8h] ; __vbaFreeStr
  loc_004D9649: mov ecx, var_18
  loc_004D964C: push 00000001h
  loc_004D964E: push ecx
  loc_004D964F: push edi
  loc_004D9650: call ebx
  loc_004D9652: mov edx, eax
  loc_004D9654: lea ecx, var_20
  loc_004D9657: call __vbaStrMove
  loc_004D9659: push eax
  loc_004D965A: push edi
  loc_004D965B: call [00401294h] ; __vbaInStr
  loc_004D9661: mov edx, var_18
  loc_004D9664: sub eax, 00000001h
  loc_004D9667: jo 004D96DEh
  loc_004D9669: push eax
  loc_004D966A: push edx
  loc_004D966B: call [00401324h] ; rtcLeftCharBstr
  loc_004D9671: mov edx, eax
  loc_004D9673: lea ecx, var_18
  loc_004D9676: call __vbaStrMove
  loc_004D9678: lea ecx, var_20
  loc_004D967B: call [004013A8h] ; __vbaFreeStr
  loc_004D9681: mov edx, var_18
  loc_004D9684: lea ecx, var_1C
  loc_004D9687: call [004012B8h] ; __vbaStrCopy
  loc_004D968D: push 004D96CAh
  loc_004D9692: jmp 004D96C0h
  loc_004D9694: test var_4, 04h
  loc_004D9698: jz 004D96A3h
  loc_004D969A: lea ecx, var_1C
  loc_004D969D: call [004013A8h] ; __vbaFreeStr
  loc_004D96A3: lea ecx, var_20
  loc_004D96A6: call [004013A8h] ; __vbaFreeStr
  loc_004D96AC: lea eax, var_40
  loc_004D96AF: lea ecx, var_30
  loc_004D96B2: push eax
  loc_004D96B3: push ecx
  loc_004D96B4: push 00000002h
  loc_004D96B6: call [0040104Ch] ; __vbaFreeVarList
  loc_004D96BC: add esp, 0000000Ch
  loc_004D96BF: ret
  loc_004D96C0: lea ecx, var_18
  loc_004D96C3: call [004013A8h] ; __vbaFreeStr
  loc_004D96C9: ret
  loc_004D96CA: mov ecx, var_14
  loc_004D96CD: mov eax, var_1C
  loc_004D96D0: pop edi
  loc_004D96D1: pop esi
  loc_004D96D2: mov fs:[00000000h], ecx
  loc_004D96D9: pop ebx
  loc_004D96DA: mov esp, ebp
  loc_004D96DC: pop ebp
  loc_004D96DD: ret
End Sub

Private Sub Proc_16_2_4D96F0() '4D96F0
  loc_004D96F0: push ebp
  loc_004D96F1: mov ebp, esp
  loc_004D96F3: sub esp, 0000000Ch
  loc_004D96F6: push 0040C696h ; __vbaExceptHandler
  loc_004D96FB: mov eax, fs:[00000000h]
  loc_004D9701: push eax
  loc_004D9702: mov fs:[00000000h], esp
  loc_004D9709: sub esp, 000000C8h
  loc_004D970F: push ebx
  loc_004D9710: push esi
  loc_004D9711: push edi
  loc_004D9712: mov var_C, esp
  loc_004D9715: mov var_8, 0040C5F8h
  loc_004D971C: xor edi, edi
  loc_004D971E: mov edx, 00418F58h
  loc_004D9723: lea ecx, var_1C
  loc_004D9726: mov var_18, edi
  loc_004D9729: mov var_1C, edi
  loc_004D972C: mov var_2C, edi
  loc_004D972F: mov var_3C, edi
  loc_004D9732: mov var_40, edi
  loc_004D9735: mov var_44, edi
  loc_004D9738: mov var_48, edi
  loc_004D973B: mov var_58, edi
  loc_004D973E: mov var_68, edi
  loc_004D9741: mov var_78, edi
  loc_004D9744: mov var_88, edi
  loc_004D974A: mov var_98, edi
  loc_004D9750: mov var_A8, edi
  loc_004D9756: mov var_B8, edi
  loc_004D975C: call [004012B8h] ; __vbaStrCopy
  loc_004D9762: cmp [004DCB20h], edi
  loc_004D9768: jnz 004D977Ah
  loc_004D976A: push 004DCB20h
  loc_004D976F: push 00419C8Ch
  loc_004D9774: call [0040129Ch] ; __vbaNew2
  loc_004D977A: mov esi, [004DCB20h]
  loc_004D9780: lea ecx, var_48
  loc_004D9783: push ecx
  loc_004D9784: push esi
  loc_004D9785: mov eax, [esi]
  loc_004D9787: call [eax+00000014h]
  loc_004D978A: cmp eax, edi
  loc_004D978C: fnclex
  loc_004D978E: jge 004D979Fh
  loc_004D9790: push 00000014h
  loc_004D9792: push 00419C7Ch
  loc_004D9797: push esi
  loc_004D9798: push eax
  loc_004D9799: call [004010A8h] ; __vbaHresultCheckObj
  loc_004D979F: mov eax, var_48
  loc_004D97A2: lea ecx, var_44
  loc_004D97A5: push ecx
  loc_004D97A6: push eax
  loc_004D97A7: mov edx, [eax]
  loc_004D97A9: mov esi, eax
  loc_004D97AB: call [edx+000000E8h]
  loc_004D97B1: cmp eax, edi
  loc_004D97B3: fnclex
  loc_004D97B5: jge 004D97C9h
  loc_004D97B7: push 000000E8h
  loc_004D97BC: push 0041A7A0h
  loc_004D97C1: push esi
  loc_004D97C2: push eax
  loc_004D97C3: call [004010A8h] ; __vbaHresultCheckObj
  loc_004D97C9: mov edx, var_44
  loc_004D97CC: push edx
  loc_004D97CD: push 00418F58h
  loc_004D97D2: call [0040118Ch] ; __vbaStrCmp
  loc_004D97D8: mov esi, [004013A8h] ; __vbaFreeStr
  loc_004D97DE: mov edi, eax
  loc_004D97E0: neg edi
  loc_004D97E2: sbb edi, edi
  loc_004D97E4: lea ecx, var_44
  loc_004D97E7: neg edi
  loc_004D97E9: neg edi
  loc_004D97EB: call __vbaFreeStr
  loc_004D97ED: mov ebx, [004013ACh] ; __vbaFreeObj
  loc_004D97F3: lea ecx, var_48
  loc_004D97F6: call ebx
  loc_004D97F8: test di, di
  loc_004D97FB: jz 004D9AD7h
  loc_004D9801: mov eax, [004DCB20h]
  loc_004D9806: test eax, eax
  loc_004D9808: jnz 004D981Ah
  loc_004D980A: push 004DCB20h
  loc_004D980F: push 00419C8Ch
  loc_004D9814: call [0040129Ch] ; __vbaNew2
  loc_004D981A: mov edi, [004DCB20h]
  loc_004D9820: lea ecx, var_48
  loc_004D9823: push ecx
  loc_004D9824: push edi
  loc_004D9825: mov eax, [edi]
  loc_004D9827: call [eax+00000014h]
  loc_004D982A: test eax, eax
  loc_004D982C: fnclex
  loc_004D982E: jge 004D983Fh
  loc_004D9830: push 00000014h
  loc_004D9832: push 00419C7Ch
  loc_004D9837: push edi
  loc_004D9838: push eax
  loc_004D9839: call [004010A8h] ; __vbaHresultCheckObj
  loc_004D983F: mov eax, var_48
  loc_004D9842: lea ecx, var_44
  loc_004D9845: push ecx
  loc_004D9846: push eax
  loc_004D9847: mov edx, [eax]
  loc_004D9849: mov edi, eax
  loc_004D984B: call [edx+000000E8h]
  loc_004D9851: test eax, eax
  loc_004D9853: fnclex
  loc_004D9855: jge 004D9869h
  loc_004D9857: push 000000E8h
  loc_004D985C: push 0041A7A0h
  loc_004D9861: push edi
  loc_004D9862: push eax
  loc_004D9863: call [004010A8h] ; __vbaHresultCheckObj
  loc_004D9869: lea edx, var_98
  loc_004D986F: lea ecx, var_58
  loc_004D9872: mov var_90, 0041B904h
  loc_004D987C: mov var_98, 00000008h
  loc_004D9886: call [0040130Ch] ; __vbaVarDup
  loc_004D988C: mov eax, var_44
  loc_004D988F: push 00000000h
  loc_004D9891: lea edx, var_58
  loc_004D9894: push FFFFFFFFh
  loc_004D9896: push edx
  loc_004D9897: lea ecx, var_68
  loc_004D989A: push eax
  loc_004D989B: push ecx
  loc_004D989C: call [00401220h] ; rtcSplit
  loc_004D98A2: lea edx, var_68
  loc_004D98A5: lea ecx, var_3C
  loc_004D98A8: call [00401028h] ; __vbaVarMove
  loc_004D98AE: lea ecx, var_44
  loc_004D98B1: call __vbaFreeStr
  loc_004D98B3: lea ecx, var_48
  loc_004D98B6: call ebx
  loc_004D98B8: lea ecx, var_58
  loc_004D98BB: call [00401034h] ; __vbaFreeVar
  loc_004D98C1: mov edi, [00401144h] ; __vbaRefVarAry
  loc_004D98C7: lea edx, var_3C
  loc_004D98CA: push edx
  loc_004D98CB: call edi
  loc_004D98CD: mov eax, [eax]
  loc_004D98CF: push eax
  loc_004D98D0: push 00000001h
  loc_004D98D2: call [00401264h] ; __vbaUbound
  loc_004D98D8: mov ebx, [004011A8h] ; __vbaI2I4
  loc_004D98DE: mov ecx, eax
  loc_004D98E0: call ebx
  loc_004D98E2: lea ecx, var_3C
  loc_004D98E5: mov var_D4, eax
  loc_004D98EB: push ecx
  loc_004D98EC: call edi
  loc_004D98EE: mov edx, [eax]
  loc_004D98F0: push edx
  loc_004D98F1: push 00000001h
  loc_004D98F3: call [004011C8h] ; __vbaLbound
  loc_004D98F9: mov ecx, eax
  loc_004D98FB: call ebx
  loc_004D98FD: mov edi, [0040104Ch] ; __vbaFreeVarList
  loc_004D9903: mov ebx, [00401184h] ; rtcUpperCaseVar
  loc_004D9909: mov var_18, eax
  loc_004D990C: cmp ax, var_D4
  loc_004D9913: jg 004D9AD7h
  loc_004D9919: sub esp, 00000010h
  loc_004D991C: mov ecx, 00004002h
  loc_004D9921: mov edx, esp
  loc_004D9923: mov var_98, ecx
  loc_004D9929: lea eax, var_18
  loc_004D992C: push 00000001h
  loc_004D992E: mov [edx], ecx
  loc_004D9930: mov ecx, var_94
  loc_004D9936: mov var_90, eax
  loc_004D993C: mov [edx+00000004h], ecx
  loc_004D993F: lea ecx, var_3C
  loc_004D9942: push ecx
  loc_004D9943: mov [edx+00000008h], eax
  loc_004D9946: mov eax, var_8C
  loc_004D994C: mov [edx+0000000Ch], eax
  loc_004D994F: lea edx, var_58
  loc_004D9952: push edx
  loc_004D9953: call [00401114h] ; __vbaVarIndexLoad
  loc_004D9959: add esp, 0000001Ch
  loc_004D995C: lea edx, var_A8
  loc_004D9962: lea ecx, var_68
  loc_004D9965: mov var_A0, 004230DCh
  loc_004D996F: mov var_A8, 00000008h
  loc_004D9979: call [0040130Ch] ; __vbaVarDup
  loc_004D997F: push 00000000h
  loc_004D9981: lea eax, var_68
  loc_004D9984: push FFFFFFFFh
  loc_004D9986: lea ecx, var_58
  loc_004D9989: push eax
  loc_004D998A: lea edx, var_44
  loc_004D998D: push ecx
  loc_004D998E: push edx
  loc_004D998F: call [00401268h] ; __vbaStrVarVal
  loc_004D9995: push eax
  loc_004D9996: lea eax, var_78
  loc_004D9999: push eax
  loc_004D999A: call [00401220h] ; rtcSplit
  loc_004D99A0: lea edx, var_78
  loc_004D99A3: lea ecx, var_2C
  loc_004D99A6: call [00401028h] ; __vbaVarMove
  loc_004D99AC: lea ecx, var_44
  loc_004D99AF: call __vbaFreeStr
  loc_004D99B1: lea ecx, var_68
  loc_004D99B4: lea edx, var_58
  loc_004D99B7: push ecx
  loc_004D99B8: push edx
  loc_004D99B9: push 00000002h
  loc_004D99BB: call edi
  loc_004D99BD: mov ecx, 00000002h
  loc_004D99C2: xor eax, eax
  loc_004D99C4: push ecx
  loc_004D99C5: mov var_98, ecx
  loc_004D99CB: mov edx, esp
  loc_004D99CD: mov var_90, eax
  loc_004D99D3: push 00000001h
  loc_004D99D5: mov [edx], ecx
  loc_004D99D7: mov ecx, var_94
  loc_004D99DD: mov [edx+00000004h], ecx
  loc_004D99E0: lea ecx, var_40
  loc_004D99E3: push ecx
  loc_004D99E4: mov [edx+00000008h], eax
  loc_004D99E7: mov eax, var_8C
  loc_004D99ED: mov [edx+0000000Ch], eax
  loc_004D99F0: lea edx, var_2C
  loc_004D99F3: lea eax, var_58
  loc_004D99F6: push edx
  loc_004D99F7: push eax
  loc_004D99F8: call [004010D0h] ; __vbaVarIndexLoadRefLock
  loc_004D99FE: add esp, 00000020h
  loc_004D9A01: lea ecx, var_68
  loc_004D9A04: push eax
  loc_004D9A05: push ecx
  loc_004D9A06: call ebx
  loc_004D9A08: lea edx, var_40
  loc_004D9A0B: push edx
  loc_004D9A0C: call [00401398h] ; __vbaAryUnlock
  loc_004D9A12: mov eax, arg_8
  loc_004D9A15: lea ecx, var_B8
  loc_004D9A1B: mov var_B0, eax
  loc_004D9A21: mov var_B8, 00004008h
  loc_004D9A2B: push ecx
  loc_004D9A2C: lea edx, var_78
  loc_004D9A2F: push edx
  loc_004D9A30: call ebx
  loc_004D9A32: lea eax, var_68
  loc_004D9A35: lea ecx, var_78
  loc_004D9A38: push eax
  loc_004D9A39: push ecx
  loc_004D9A3A: call [00401198h] ; __vbaVarTstEq
  loc_004D9A40: mov esi, eax
  loc_004D9A42: lea edx, var_78
  loc_004D9A45: lea eax, var_68
  loc_004D9A48: push edx
  loc_004D9A49: lea ecx, var_58
  loc_004D9A4C: push eax
  loc_004D9A4D: push ecx
  loc_004D9A4E: push 00000003h
  loc_004D9A50: call edi
  loc_004D9A52: add esp, 00000010h
  loc_004D9A55: test si, si
  loc_004D9A58: jz 004D9ABAh
  loc_004D9A5A: sub esp, 00000010h
  loc_004D9A5D: mov ecx, 00000002h
  loc_004D9A62: mov edx, esp
  loc_004D9A64: mov var_98, ecx
  loc_004D9A6A: mov eax, 00000001h
  loc_004D9A6F: push 00000001h
  loc_004D9A71: mov [edx], ecx
  loc_004D9A73: mov ecx, var_94
  loc_004D9A79: mov var_90, eax
  loc_004D9A7F: mov [edx+00000004h], ecx
  loc_004D9A82: lea ecx, var_2C
  loc_004D9A85: push ecx
  loc_004D9A86: mov [edx+00000008h], eax
  loc_004D9A89: mov eax, var_8C
  loc_004D9A8F: mov [edx+0000000Ch], eax
  loc_004D9A92: lea edx, var_58
  loc_004D9A95: push edx
  loc_004D9A96: call [00401114h] ; __vbaVarIndexLoad
  loc_004D9A9C: add esp, 0000001Ch
  loc_004D9A9F: push eax
  loc_004D9AA0: call [00401040h] ; __vbaStrVarMove
  loc_004D9AA6: mov edx, eax
  loc_004D9AA8: lea ecx, var_1C
  loc_004D9AAB: call [00401358h] ; __vbaStrMove
  loc_004D9AB1: lea ecx, var_58
  loc_004D9AB4: call [00401034h] ; __vbaFreeVar
  loc_004D9ABA: mov esi, [004013A8h] ; __vbaFreeStr
  loc_004D9AC0: mov eax, 00000001h
  loc_004D9AC5: add ax, var_18
  loc_004D9AC9: jo 004D9B4Fh
  loc_004D9ACF: mov var_18, eax
  loc_004D9AD2: jmp 004D990Ch
  loc_004D9AD7: push 004D9B39h
  loc_004D9ADC: jmp 004D9B28h
  loc_004D9ADE: test var_4, 04h
  loc_004D9AE2: jz 004D9AEDh
  loc_004D9AE4: lea ecx, var_1C
  loc_004D9AE7: call [004013A8h] ; __vbaFreeStr
  loc_004D9AED: lea eax, var_40
  loc_004D9AF0: push eax
  loc_004D9AF1: call [00401398h] ; __vbaAryUnlock
  loc_004D9AF7: lea ecx, var_44
  loc_004D9AFA: call [004013A8h] ; __vbaFreeStr
  loc_004D9B00: lea ecx, var_48
  loc_004D9B03: call [004013ACh] ; __vbaFreeObj
  loc_004D9B09: lea ecx, var_88
  loc_004D9B0F: lea edx, var_78
  loc_004D9B12: push ecx
  loc_004D9B13: lea eax, var_68
  loc_004D9B16: push edx
  loc_004D9B17: lea ecx, var_58
  loc_004D9B1A: push eax
  loc_004D9B1B: push ecx
  loc_004D9B1C: push 00000004h
  loc_004D9B1E: call [0040104Ch] ; __vbaFreeVarList
  loc_004D9B24: add esp, 00000014h
  loc_004D9B27: ret
  loc_004D9B28: mov esi, [00401034h] ; __vbaFreeVar
  loc_004D9B2E: lea ecx, var_2C
  loc_004D9B31: call __vbaFreeVar
  loc_004D9B33: lea ecx, var_3C
  loc_004D9B36: call __vbaFreeVar
  loc_004D9B38: ret
  loc_004D9B39: mov ecx, var_14
  loc_004D9B3C: mov eax, var_1C
  loc_004D9B3F: pop edi
  loc_004D9B40: pop esi
  loc_004D9B41: mov fs:[00000000h], ecx
  loc_004D9B48: pop ebx
  loc_004D9B49: mov esp, ebp
  loc_004D9B4B: pop ebp
  loc_004D9B4C: retn 0004h
End Sub
