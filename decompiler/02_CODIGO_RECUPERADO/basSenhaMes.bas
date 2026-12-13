
Private Sub Proc_8_0_489B40() '489B40
  loc_00489B40: push ebp
  loc_00489B41: mov ebp, esp
  loc_00489B43: sub esp, 00000018h
  loc_00489B46: push 0040C696h ; __vbaExceptHandler
  loc_00489B4B: mov eax, fs:[00000000h]
  loc_00489B51: push eax
  loc_00489B52: mov fs:[00000000h], esp
  loc_00489B59: mov eax, 000002B8h
  loc_00489B5E: call 0040C690h ; __vbaChkstk
  loc_00489B63: push ebx
  loc_00489B64: push esi
  loc_00489B65: push edi
  loc_00489B66: mov var_18, esp
  loc_00489B69: mov var_14, 00403218h
  loc_00489B70: mov var_10, 00000000h
  loc_00489B77: mov var_C, 00000000h
  loc_00489B7E: mov var_4, 00000001h
  loc_00489B85: mov var_4, 00000002h
  loc_00489B8C: push 00000001h
  loc_00489B8E: call [004010F8h] ; __vbaOnError
  loc_00489B94: mov var_4, 00000004h
  loc_00489B9B: mov var_24, 0000h
  loc_00489BA1: mov var_4, 00000006h
  loc_00489BA8: call 0048FEA0h
  loc_00489BAD: mov edx, eax
  loc_00489BAF: mov ecx, 004DC18Ch
  loc_00489BB4: call [00401358h] ; __vbaStrMove
  loc_00489BBA: mov var_4, 00000008h
  loc_00489BC1: push 00418F58h
  loc_00489BC6: mov eax, [004DC184h]
  loc_00489BCB: push eax
  loc_00489BCC: call [00401084h] ; __vbaStrCat
  loc_00489BD2: mov edx, eax
  loc_00489BD4: lea ecx, var_34
  loc_00489BD7: call [00401358h] ; __vbaStrMove
  loc_00489BDD: push eax
  loc_00489BDE: call [0040103Ch] ; __vbaLenBstr
  loc_00489BE4: neg eax
  loc_00489BE6: sbb eax, eax
  loc_00489BE8: inc eax
  loc_00489BE9: neg eax
  loc_00489BEB: mov var_17C, ax
  loc_00489BF2: lea ecx, var_34
  loc_00489BF5: call [004013A8h] ; __vbaFreeStr
  loc_00489BFB: movsx ecx, var_17C
  loc_00489C02: test ecx, ecx
  loc_00489C04: jz 00489C1Dh
  loc_00489C06: mov var_4, 00000009h
  loc_00489C0D: mov edx, 0041CAD0h ; "_TabCod"
  loc_00489C12: mov ecx, 004DC184h
  loc_00489C17: call [004012B8h] ; __vbaStrCopy
  loc_00489C1D: mov var_4, 0000000Dh
  loc_00489C24: push 0041A6ECh
  loc_00489C29: call [004011ECh] ; __vbaNew
  loc_00489C2F: push eax
  loc_00489C30: lea edx, var_30
  loc_00489C33: push edx
  loc_00489C34: call [004010FCh] ; __vbaObjSet
  loc_00489C3A: mov var_4, 0000000Fh
  loc_00489C41: mov eax, var_30
  loc_00489C44: push eax
  loc_00489C45: lea ecx, var_198
  loc_00489C4B: push ecx
  loc_00489C4C: call [00401108h] ; __vbaObjSetAddref
  loc_00489C52: mov var_4, 00000011h
  loc_00489C59: cmp [004DC0A8h], 00000000h
  loc_00489C60: jnz 00489C7Eh
  loc_00489C62: push 004DC0A8h
  loc_00489C67: push 00419654h
  loc_00489C6C: call [0040129Ch] ; __vbaNew2
  loc_00489C72: mov var_1D0, 004DC0A8h
  loc_00489C7C: jmp 00489C88h
  loc_00489C7E: mov var_1D0, 004DC0A8h
  loc_00489C88: mov edx, var_1D0
  loc_00489C8E: mov eax, [edx]
  loc_00489C90: mov var_114, eax
  loc_00489C96: mov var_11C, 00000009h
  loc_00489CA0: mov eax, 00000010h
  loc_00489CA5: call 0040C690h ; __vbaChkstk
  loc_00489CAA: mov ecx, esp
  loc_00489CAC: mov edx, var_11C
  loc_00489CB2: mov [ecx], edx
  loc_00489CB4: mov eax, var_118
  loc_00489CBA: mov [ecx+00000004h], eax
  loc_00489CBD: mov edx, var_114
  loc_00489CC3: mov [ecx+00000008h], edx
  loc_00489CC6: mov eax, var_110
  loc_00489CCC: mov [ecx+0000000Ch], eax
  loc_00489CCF: mov ecx, var_198
  loc_00489CD5: mov edx, [ecx]
  loc_00489CD7: mov eax, var_198
  loc_00489CDD: push eax
  loc_00489CDE: call [edx+0000002Ch]
  loc_00489CE1: fnclex
  loc_00489CE3: mov var_17C, eax
  loc_00489CE9: cmp var_17C, 00000000h
  loc_00489CF0: jge 00489D15h
  loc_00489CF2: push 0000002Ch
  loc_00489CF4: push 00419CCCh
  loc_00489CF9: mov ecx, var_198
  loc_00489CFF: push ecx
  loc_00489D00: mov edx, var_17C
  loc_00489D06: push edx
  loc_00489D07: call [004010A8h] ; __vbaHresultCheckObj
  loc_00489D0D: mov var_1D4, eax
  loc_00489D13: jmp 00489D1Fh
  loc_00489D15: mov var_1D4, 00000000h
  loc_00489D1F: mov var_4, 00000013h
  loc_00489D26: push 00000002h
  loc_00489D28: mov eax, var_198
  loc_00489D2E: mov ecx, [eax]
  loc_00489D30: mov edx, var_198
  loc_00489D36: push edx
  loc_00489D37: call [ecx+000000F0h]
  loc_00489D3D: fnclex
  loc_00489D3F: mov var_17C, eax
  loc_00489D45: cmp var_17C, 00000000h
  loc_00489D4C: jge 00489D74h
  loc_00489D4E: push 000000F0h
  loc_00489D53: push 00419CCCh
  loc_00489D58: mov eax, var_198
  loc_00489D5E: push eax
  loc_00489D5F: mov ecx, var_17C
  loc_00489D65: push ecx
  loc_00489D66: call [004010A8h] ; __vbaHresultCheckObj
  loc_00489D6C: mov var_1D8, eax
  loc_00489D72: jmp 00489D7Eh
  loc_00489D74: mov var_1D8, 00000000h
  loc_00489D7E: mov var_4, 00000015h
  loc_00489D85: push 00000001h
  loc_00489D87: mov edx, var_198
  loc_00489D8D: mov eax, [edx]
  loc_00489D8F: mov ecx, var_198
  loc_00489D95: push ecx
  loc_00489D96: call [eax+0000004Ch]
  loc_00489D99: fnclex
  loc_00489D9B: mov var_17C, eax
  loc_00489DA1: cmp var_17C, 00000000h
  loc_00489DA8: jge 00489DCDh
  loc_00489DAA: push 0000004Ch
  loc_00489DAC: push 00419CCCh
  loc_00489DB1: mov edx, var_198
  loc_00489DB7: push edx
  loc_00489DB8: mov eax, var_17C
  loc_00489DBE: push eax
  loc_00489DBF: call [004010A8h] ; __vbaHresultCheckObj
  loc_00489DC5: mov var_1DC, eax
  loc_00489DCB: jmp 00489DD7h
  loc_00489DCD: mov var_1DC, 00000000h
  loc_00489DD7: mov var_4, 00000017h
  loc_00489DDE: push 00000003h
  loc_00489DE0: mov ecx, var_198
  loc_00489DE6: mov edx, [ecx]
  loc_00489DE8: mov eax, var_198
  loc_00489DEE: push eax
  loc_00489DEF: call [edx+0000005Ch]
  loc_00489DF2: fnclex
  loc_00489DF4: mov var_17C, eax
  loc_00489DFA: cmp var_17C, 00000000h
  loc_00489E01: jge 00489E26h
  loc_00489E03: push 0000005Ch
  loc_00489E05: push 00419CCCh
  loc_00489E0A: mov ecx, var_198
  loc_00489E10: push ecx
  loc_00489E11: mov edx, var_17C
  loc_00489E17: push edx
  loc_00489E18: call [004010A8h] ; __vbaHresultCheckObj
  loc_00489E1E: mov var_1E0, eax
  loc_00489E24: jmp 00489E30h
  loc_00489E26: mov var_1E0, 00000000h
  loc_00489E30: mov var_4, 00000019h
  loc_00489E37: mov var_114, 80020004h
  loc_00489E41: mov var_11C, 0000000Ah
  loc_00489E4B: push 0041CAE4h ; "SELECT * FROM "
  loc_00489E50: mov eax, [004DC184h]
  loc_00489E55: push eax
  loc_00489E56: call [00401084h] ; __vbaStrCat
  loc_00489E5C: mov edx, eax
  loc_00489E5E: lea ecx, var_34
  loc_00489E61: call [00401358h] ; __vbaStrMove
  loc_00489E67: push eax
  loc_00489E68: push 0041CB08h ; " WHERE Chave = 'Cd_Meta'"
  loc_00489E6D: call [00401084h] ; __vbaStrCat
  loc_00489E73: mov var_64, eax
  loc_00489E76: mov var_6C, 00000008h
  loc_00489E7D: push FFFFFFFFh
  loc_00489E7F: push FFFFFFFFh
  loc_00489E81: push FFFFFFFFh
  loc_00489E83: mov eax, 00000010h
  loc_00489E88: call 0040C690h ; __vbaChkstk
  loc_00489E8D: mov ecx, esp
  loc_00489E8F: mov edx, var_11C
  loc_00489E95: mov [ecx], edx
  loc_00489E97: mov eax, var_118
  loc_00489E9D: mov [ecx+00000004h], eax
  loc_00489EA0: mov edx, var_114
  loc_00489EA6: mov [ecx+00000008h], edx
  loc_00489EA9: mov eax, var_110
  loc_00489EAF: mov [ecx+0000000Ch], eax
  loc_00489EB2: mov eax, 00000010h
  loc_00489EB7: call 0040C690h ; __vbaChkstk
  loc_00489EBC: mov ecx, esp
  loc_00489EBE: mov edx, var_6C
  loc_00489EC1: mov [ecx], edx
  loc_00489EC3: mov eax, var_68
  loc_00489EC6: mov [ecx+00000004h], eax
  loc_00489EC9: mov edx, var_64
  loc_00489ECC: mov [ecx+00000008h], edx
  loc_00489ECF: mov eax, var_60
  loc_00489ED2: mov [ecx+0000000Ch], eax
  loc_00489ED5: mov ecx, var_198
  loc_00489EDB: mov edx, [ecx]
  loc_00489EDD: mov eax, var_198
  loc_00489EE3: push eax
  loc_00489EE4: call [edx+000000A0h]
  loc_00489EEA: fnclex
  loc_00489EEC: mov var_17C, eax
  loc_00489EF2: cmp var_17C, 00000000h
  loc_00489EF9: jge 00489F21h
  loc_00489EFB: push 000000A0h
  loc_00489F00: push 00419CCCh
  loc_00489F05: mov ecx, var_198
  loc_00489F0B: push ecx
  loc_00489F0C: mov edx, var_17C
  loc_00489F12: push edx
  loc_00489F13: call [004010A8h] ; __vbaHresultCheckObj
  loc_00489F19: mov var_1E4, eax
  loc_00489F1F: jmp 00489F2Bh
  loc_00489F21: mov var_1E4, 00000000h
  loc_00489F2B: lea ecx, var_34
  loc_00489F2E: call [004013A8h] ; __vbaFreeStr
  loc_00489F34: lea ecx, var_6C
  loc_00489F37: call [00401034h] ; __vbaFreeVar
  loc_00489F3D: mov var_4, 0000001Bh
  loc_00489F44: push 00000000h
  loc_00489F46: lea eax, var_198
  loc_00489F4C: push eax
  loc_00489F4D: call [00401108h] ; __vbaObjSetAddref
  loc_00489F53: mov var_4, 0000001Eh
  loc_00489F5A: mov ecx, var_30
  loc_00489F5D: push ecx
  loc_00489F5E: lea edx, var_19C
  loc_00489F64: push edx
  loc_00489F65: call [00401108h] ; __vbaObjSetAddref
  loc_00489F6B: mov var_4, 00000020h
  loc_00489F72: lea eax, var_170
  loc_00489F78: push eax
  loc_00489F79: mov ecx, var_19C
  loc_00489F7F: mov edx, [ecx]
  loc_00489F81: mov eax, var_19C
  loc_00489F87: push eax
  loc_00489F88: call [edx+00000034h]
  loc_00489F8B: fnclex
  loc_00489F8D: mov var_17C, eax
  loc_00489F93: cmp var_17C, 00000000h
  loc_00489F9A: jge 00489FBFh
  loc_00489F9C: push 00000034h
  loc_00489F9E: push 00419CCCh
  loc_00489FA3: mov ecx, var_19C
  loc_00489FA9: push ecx
  loc_00489FAA: mov edx, var_17C
  loc_00489FB0: push edx
  loc_00489FB1: call [004010A8h] ; __vbaHresultCheckObj
  loc_00489FB7: mov var_1E8, eax
  loc_00489FBD: jmp 00489FC9h
  loc_00489FBF: mov var_1E8, 00000000h
  loc_00489FC9: lea eax, var_174
  loc_00489FCF: push eax
  loc_00489FD0: mov ecx, var_19C
  loc_00489FD6: mov edx, [ecx]
  loc_00489FD8: mov eax, var_19C
  loc_00489FDE: push eax
  loc_00489FDF: call [edx+00000050h]
  loc_00489FE2: fnclex
  loc_00489FE4: mov var_180, eax
  loc_00489FEA: cmp var_180, 00000000h
  loc_00489FF1: jge 0048A016h
  loc_00489FF3: push 00000050h
  loc_00489FF5: push 00419CCCh
  loc_00489FFA: mov ecx, var_19C
  loc_0048A000: push ecx
  loc_0048A001: mov edx, var_180
  loc_0048A007: push edx
  loc_0048A008: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048A00E: mov var_1EC, eax
  loc_0048A014: jmp 0048A020h
  loc_0048A016: mov var_1EC, 00000000h
  loc_0048A020: movsx eax, var_170
  loc_0048A027: neg eax
  loc_0048A029: sbb eax, eax
  loc_0048A02B: inc eax
  loc_0048A02C: movsx ecx, var_174
  loc_0048A033: neg ecx
  loc_0048A035: sbb ecx, ecx
  loc_0048A037: inc ecx
  loc_0048A038: or eax, ecx
  loc_0048A03A: test eax, eax
  loc_0048A03C: jnz 0048A21Ch
  loc_0048A042: mov var_4, 00000022h
  loc_0048A049: mov var_124, 80020004h
  loc_0048A053: mov var_12C, 0000000Ah
  loc_0048A05D: mov var_114, 80020004h
  loc_0048A067: mov var_11C, 0000000Ah
  loc_0048A071: mov eax, 00000010h
  loc_0048A076: call 0040C690h ; __vbaChkstk
  loc_0048A07B: mov edx, esp
  loc_0048A07D: mov eax, var_12C
  loc_0048A083: mov [edx], eax
  loc_0048A085: mov ecx, var_128
  loc_0048A08B: mov [edx+00000004h], ecx
  loc_0048A08E: mov eax, var_124
  loc_0048A094: mov [edx+00000008h], eax
  loc_0048A097: mov ecx, var_120
  loc_0048A09D: mov [edx+0000000Ch], ecx
  loc_0048A0A0: mov eax, 00000010h
  loc_0048A0A5: call 0040C690h ; __vbaChkstk
  loc_0048A0AA: mov edx, esp
  loc_0048A0AC: mov eax, var_11C
  loc_0048A0B2: mov [edx], eax
  loc_0048A0B4: mov ecx, var_118
  loc_0048A0BA: mov [edx+00000004h], ecx
  loc_0048A0BD: mov eax, var_114
  loc_0048A0C3: mov [edx+00000008h], eax
  loc_0048A0C6: mov ecx, var_110
  loc_0048A0CC: mov [edx+0000000Ch], ecx
  loc_0048A0CF: mov edx, var_19C
  loc_0048A0D5: mov eax, [edx]
  loc_0048A0D7: mov ecx, var_19C
  loc_0048A0DD: push ecx
  loc_0048A0DE: call [eax+00000078h]
  loc_0048A0E1: fnclex
  loc_0048A0E3: mov var_17C, eax
  loc_0048A0E9: cmp var_17C, 00000000h
  loc_0048A0F0: jge 0048A115h
  loc_0048A0F2: push 00000078h
  loc_0048A0F4: push 00419CCCh
  loc_0048A0F9: mov edx, var_19C
  loc_0048A0FF: push edx
  loc_0048A100: mov eax, var_17C
  loc_0048A106: push eax
  loc_0048A107: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048A10D: mov var_1F0, eax
  loc_0048A113: jmp 0048A11Fh
  loc_0048A115: mov var_1F0, 00000000h
  loc_0048A11F: mov var_4, 00000024h
  loc_0048A126: mov var_124, 0041CB40h ; "Cd_Meta"
  loc_0048A130: mov var_12C, 00000008h
  loc_0048A13A: mov var_114, 0041CB54h ; "Chave"
  loc_0048A144: mov var_11C, 00000008h
  loc_0048A14E: mov eax, 00000010h
  loc_0048A153: call 0040C690h ; __vbaChkstk
  loc_0048A158: mov ecx, esp
  loc_0048A15A: mov edx, var_12C
  loc_0048A160: mov [ecx], edx
  loc_0048A162: mov eax, var_128
  loc_0048A168: mov [ecx+00000004h], eax
  loc_0048A16B: mov edx, var_124
  loc_0048A171: mov [ecx+00000008h], edx
  loc_0048A174: mov eax, var_120
  loc_0048A17A: mov [ecx+0000000Ch], eax
  loc_0048A17D: mov eax, 00000010h
  loc_0048A182: call 0040C690h ; __vbaChkstk
  loc_0048A187: mov ecx, esp
  loc_0048A189: mov edx, var_11C
  loc_0048A18F: mov [ecx], edx
  loc_0048A191: mov eax, var_118
  loc_0048A197: mov [ecx+00000004h], eax
  loc_0048A19A: mov edx, var_114
  loc_0048A1A0: mov [ecx+00000008h], edx
  loc_0048A1A3: mov eax, var_110
  loc_0048A1A9: mov [ecx+0000000Ch], eax
  loc_0048A1AC: mov ecx, var_19C
  loc_0048A1B2: mov edx, [ecx]
  loc_0048A1B4: mov eax, var_19C
  loc_0048A1BA: push eax
  loc_0048A1BB: call [edx+00000100h]
  loc_0048A1C1: fnclex
  loc_0048A1C3: mov var_17C, eax
  loc_0048A1C9: cmp var_17C, 00000000h
  loc_0048A1D0: jge 0048A1F8h
  loc_0048A1D2: push 00000100h
  loc_0048A1D7: push 00419CCCh
  loc_0048A1DC: mov ecx, var_19C
  loc_0048A1E2: push ecx
  loc_0048A1E3: mov edx, var_17C
  loc_0048A1E9: push edx
  loc_0048A1EA: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048A1F0: mov var_1F4, eax
  loc_0048A1F6: jmp 0048A202h
  loc_0048A1F8: mov var_1F4, 00000000h
  loc_0048A202: mov var_4, 00000026h
  loc_0048A209: mov eax, arg_10
  loc_0048A20C: mov ecx, [eax]
  loc_0048A20E: mov var_2C, ecx
  loc_0048A211: mov edx, [eax+00000004h]
  loc_0048A214: mov var_28, edx
  loc_0048A217: jmp 0048A739h
  loc_0048A21C: mov var_4, 0000002Ah
  loc_0048A223: lea eax, var_50
  loc_0048A226: push eax
  loc_0048A227: mov ecx, var_19C
  loc_0048A22D: mov edx, [ecx]
  loc_0048A22F: mov eax, var_19C
  loc_0048A235: push eax
  loc_0048A236: call [edx+00000054h]
  loc_0048A239: fnclex
  loc_0048A23B: mov var_17C, eax
  loc_0048A241: cmp var_17C, 00000000h
  loc_0048A248: jge 0048A26Dh
  loc_0048A24A: push 00000054h
  loc_0048A24C: push 00419CCCh
  loc_0048A251: mov ecx, var_19C
  loc_0048A257: push ecx
  loc_0048A258: mov edx, var_17C
  loc_0048A25E: push edx
  loc_0048A25F: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048A265: mov var_1F8, eax
  loc_0048A26B: jmp 0048A277h
  loc_0048A26D: mov var_1F8, 00000000h
  loc_0048A277: mov eax, var_50
  loc_0048A27A: mov var_180, eax
  loc_0048A280: mov var_114, 0041CB64h ; "ULTIMO"
  loc_0048A28A: mov var_11C, 00000008h
  loc_0048A294: lea ecx, var_54
  loc_0048A297: push ecx
  loc_0048A298: mov eax, 00000010h
  loc_0048A29D: call 0040C690h ; __vbaChkstk
  loc_0048A2A2: mov edx, esp
  loc_0048A2A4: mov eax, var_11C
  loc_0048A2AA: mov [edx], eax
  loc_0048A2AC: mov ecx, var_118
  loc_0048A2B2: mov [edx+00000004h], ecx
  loc_0048A2B5: mov eax, var_114
  loc_0048A2BB: mov [edx+00000008h], eax
  loc_0048A2BE: mov ecx, var_110
  loc_0048A2C4: mov [edx+0000000Ch], ecx
  loc_0048A2C7: mov edx, var_180
  loc_0048A2CD: mov eax, [edx]
  loc_0048A2CF: mov ecx, var_180
  loc_0048A2D5: push ecx
  loc_0048A2D6: call [eax+00000028h]
  loc_0048A2D9: fnclex
  loc_0048A2DB: mov var_184, eax
  loc_0048A2E1: cmp var_184, 00000000h
  loc_0048A2E8: jge 0048A30Dh
  loc_0048A2EA: push 00000028h
  loc_0048A2EC: push 00419D9Ch
  loc_0048A2F1: mov edx, var_180
  loc_0048A2F7: push edx
  loc_0048A2F8: mov eax, var_184
  loc_0048A2FE: push eax
  loc_0048A2FF: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048A305: mov var_1FC, eax
  loc_0048A30B: jmp 0048A317h
  loc_0048A30D: mov var_1FC, 00000000h
  loc_0048A317: mov ecx, var_54
  loc_0048A31A: mov var_1B8, ecx
  loc_0048A320: mov var_54, 00000000h
  loc_0048A327: mov edx, var_1B8
  loc_0048A32D: mov var_64, edx
  loc_0048A330: mov var_6C, 00000009h
  loc_0048A337: lea eax, var_6C
  loc_0048A33A: push eax
  loc_0048A33B: call [004011A0h] ; rtcIsNull
  loc_0048A341: not ax
  loc_0048A344: mov var_188, ax
  loc_0048A34B: lea ecx, var_50
  loc_0048A34E: call [004013ACh] ; __vbaFreeObj
  loc_0048A354: lea ecx, var_6C
  loc_0048A357: call [00401034h] ; __vbaFreeVar
  loc_0048A35D: movsx ecx, var_188
  loc_0048A364: test ecx, ecx
  loc_0048A366: jz 0048A739h
  loc_0048A36C: mov var_4, 0000002Bh
  loc_0048A373: lea edx, var_50
  loc_0048A376: push edx
  loc_0048A377: mov eax, var_19C
  loc_0048A37D: mov ecx, [eax]
  loc_0048A37F: mov edx, var_19C
  loc_0048A385: push edx
  loc_0048A386: call [ecx+00000054h]
  loc_0048A389: fnclex
  loc_0048A38B: mov var_17C, eax
  loc_0048A391: cmp var_17C, 00000000h
  loc_0048A398: jge 0048A3BDh
  loc_0048A39A: push 00000054h
  loc_0048A39C: push 00419CCCh
  loc_0048A3A1: mov eax, var_19C
  loc_0048A3A7: push eax
  loc_0048A3A8: mov ecx, var_17C
  loc_0048A3AE: push ecx
  loc_0048A3AF: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048A3B5: mov var_200, eax
  loc_0048A3BB: jmp 0048A3C7h
  loc_0048A3BD: mov var_200, 00000000h
  loc_0048A3C7: mov edx, var_50
  loc_0048A3CA: mov var_180, edx
  loc_0048A3D0: mov var_114, 0041CB64h ; "ULTIMO"
  loc_0048A3DA: mov var_11C, 00000008h
  loc_0048A3E4: lea eax, var_54
  loc_0048A3E7: push eax
  loc_0048A3E8: mov eax, 00000010h
  loc_0048A3ED: call 0040C690h ; __vbaChkstk
  loc_0048A3F2: mov ecx, esp
  loc_0048A3F4: mov edx, var_11C
  loc_0048A3FA: mov [ecx], edx
  loc_0048A3FC: mov eax, var_118
  loc_0048A402: mov [ecx+00000004h], eax
  loc_0048A405: mov edx, var_114
  loc_0048A40B: mov [ecx+00000008h], edx
  loc_0048A40E: mov eax, var_110
  loc_0048A414: mov [ecx+0000000Ch], eax
  loc_0048A417: mov ecx, var_180
  loc_0048A41D: mov edx, [ecx]
  loc_0048A41F: mov eax, var_180
  loc_0048A425: push eax
  loc_0048A426: call [edx+00000028h]
  loc_0048A429: fnclex
  loc_0048A42B: mov var_184, eax
  loc_0048A431: cmp var_184, 00000000h
  loc_0048A438: jge 0048A45Dh
  loc_0048A43A: push 00000028h
  loc_0048A43C: push 00419D9Ch
  loc_0048A441: mov ecx, var_180
  loc_0048A447: push ecx
  loc_0048A448: mov edx, var_184
  loc_0048A44E: push edx
  loc_0048A44F: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048A455: mov var_204, eax
  loc_0048A45B: jmp 0048A467h
  loc_0048A45D: mov var_204, 00000000h
  loc_0048A467: mov var_74, 00000002h
  loc_0048A46E: mov var_7C, 00000002h
  loc_0048A475: mov eax, var_54
  loc_0048A478: mov var_1BC, eax
  loc_0048A47E: mov var_54, 00000000h
  loc_0048A485: mov ecx, var_1BC
  loc_0048A48B: mov var_64, ecx
  loc_0048A48E: mov var_6C, 00000009h
  loc_0048A495: lea edx, var_7C
  loc_0048A498: push edx
  loc_0048A499: push 00000009h
  loc_0048A49B: lea eax, var_6C
  loc_0048A49E: push eax
  loc_0048A49F: lea ecx, var_8C
  loc_0048A4A5: push ecx
  loc_0048A4A6: call [00401164h] ; rtcMidCharVar
  loc_0048A4AC: lea edx, var_58
  loc_0048A4AF: push edx
  loc_0048A4B0: mov eax, var_19C
  loc_0048A4B6: mov ecx, [eax]
  loc_0048A4B8: mov edx, var_19C
  loc_0048A4BE: push edx
  loc_0048A4BF: call [ecx+00000054h]
  loc_0048A4C2: fnclex
  loc_0048A4C4: mov var_188, eax
  loc_0048A4CA: cmp var_188, 00000000h
  loc_0048A4D1: jge 0048A4F6h
  loc_0048A4D3: push 00000054h
  loc_0048A4D5: push 00419CCCh
  loc_0048A4DA: mov eax, var_19C
  loc_0048A4E0: push eax
  loc_0048A4E1: mov ecx, var_188
  loc_0048A4E7: push ecx
  loc_0048A4E8: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048A4EE: mov var_208, eax
  loc_0048A4F4: jmp 0048A500h
  loc_0048A4F6: mov var_208, 00000000h
  loc_0048A500: mov edx, var_58
  loc_0048A503: mov var_18C, edx
  loc_0048A509: mov var_144, 0041CB64h ; "ULTIMO"
  loc_0048A513: mov var_14C, 00000008h
  loc_0048A51D: lea eax, var_5C
  loc_0048A520: push eax
  loc_0048A521: mov eax, 00000010h
  loc_0048A526: call 0040C690h ; __vbaChkstk
  loc_0048A52B: mov ecx, esp
  loc_0048A52D: mov edx, var_14C
  loc_0048A533: mov [ecx], edx
  loc_0048A535: mov eax, var_148
  loc_0048A53B: mov [ecx+00000004h], eax
  loc_0048A53E: mov edx, var_144
  loc_0048A544: mov [ecx+00000008h], edx
  loc_0048A547: mov eax, var_140
  loc_0048A54D: mov [ecx+0000000Ch], eax
  loc_0048A550: mov ecx, var_18C
  loc_0048A556: mov edx, [ecx]
  loc_0048A558: mov eax, var_18C
  loc_0048A55E: push eax
  loc_0048A55F: call [edx+00000028h]
  loc_0048A562: fnclex
  loc_0048A564: mov var_190, eax
  loc_0048A56A: cmp var_190, 00000000h
  loc_0048A571: jge 0048A596h
  loc_0048A573: push 00000028h
  loc_0048A575: push 00419D9Ch
  loc_0048A57A: mov ecx, var_18C
  loc_0048A580: push ecx
  loc_0048A581: mov edx, var_190
  loc_0048A587: push edx
  loc_0048A588: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048A58E: mov var_20C, eax
  loc_0048A594: jmp 0048A5A0h
  loc_0048A596: mov var_20C, 00000000h
  loc_0048A5A0: mov var_A4, 00000002h
  loc_0048A5AA: mov var_AC, 00000002h
  loc_0048A5B4: mov eax, var_5C
  loc_0048A5B7: mov var_1C0, eax
  loc_0048A5BD: mov var_5C, 00000000h
  loc_0048A5C4: mov ecx, var_1C0
  loc_0048A5CA: mov var_94, ecx
  loc_0048A5D0: mov var_9C, 00000009h
  loc_0048A5DA: lea edx, var_AC
  loc_0048A5E0: push edx
  loc_0048A5E1: push 0000000Bh
  loc_0048A5E3: lea eax, var_9C
  loc_0048A5E9: push eax
  loc_0048A5EA: lea ecx, var_BC
  loc_0048A5F0: push ecx
  loc_0048A5F1: call [00401164h] ; rtcMidCharVar
  loc_0048A5F7: mov var_134, 004DC18Ch
  loc_0048A601: mov var_13C, 00004008h
  loc_0048A60B: lea edx, var_8C
  loc_0048A611: push edx
  loc_0048A612: call [00401040h] ; __vbaStrVarMove
  loc_0048A618: mov edx, eax
  loc_0048A61A: lea ecx, var_34
  loc_0048A61D: call [00401358h] ; __vbaStrMove
  loc_0048A623: mov var_164, 004DC18Ch
  loc_0048A62D: mov var_16C, 00004008h
  loc_0048A637: lea eax, var_BC
  loc_0048A63D: push eax
  loc_0048A63E: call [00401040h] ; __vbaStrVarMove
  loc_0048A644: mov edx, eax
  loc_0048A646: lea ecx, var_40
  loc_0048A649: call [00401358h] ; __vbaStrMove
  loc_0048A64F: push 0041CB78h ; "01/"
  loc_0048A654: lea ecx, var_13C
  loc_0048A65A: push ecx
  loc_0048A65B: lea edx, var_34
  loc_0048A65E: push edx
  loc_0048A65F: call 0048D1E0h
  loc_0048A664: mov edx, eax
  loc_0048A666: lea ecx, var_38
  loc_0048A669: call [00401358h] ; __vbaStrMove
  loc_0048A66F: push eax
  loc_0048A670: call [00401084h] ; __vbaStrCat
  loc_0048A676: mov edx, eax
  loc_0048A678: lea ecx, var_3C
  loc_0048A67B: call [00401358h] ; __vbaStrMove
  loc_0048A681: push eax
  loc_0048A682: push 0041CB84h ; "/"
  loc_0048A687: call [00401084h] ; __vbaStrCat
  loc_0048A68D: mov edx, eax
  loc_0048A68F: lea ecx, var_44
  loc_0048A692: call [00401358h] ; __vbaStrMove
  loc_0048A698: push eax
  loc_0048A699: lea eax, var_16C
  loc_0048A69F: push eax
  loc_0048A6A0: lea ecx, var_40
  loc_0048A6A3: push ecx
  loc_0048A6A4: call 0048D1E0h
  loc_0048A6A9: mov edx, eax
  loc_0048A6AB: lea ecx, var_48
  loc_0048A6AE: call [00401358h] ; __vbaStrMove
  loc_0048A6B4: push eax
  loc_0048A6B5: call [00401084h] ; __vbaStrCat
  loc_0048A6BB: mov edx, eax
  loc_0048A6BD: lea ecx, var_4C
  loc_0048A6C0: call [00401358h] ; __vbaStrMove
  loc_0048A6C6: push eax
  loc_0048A6C7: call [00401238h] ; __vbaDateStr
  loc_0048A6CD: fstp real8 ptr var_2C
  loc_0048A6D0: lea edx, var_4C
  loc_0048A6D3: push edx
  loc_0048A6D4: lea eax, var_48
  loc_0048A6D7: push eax
  loc_0048A6D8: lea ecx, var_44
  loc_0048A6DB: push ecx
  loc_0048A6DC: lea edx, var_40
  loc_0048A6DF: push edx
  loc_0048A6E0: lea eax, var_3C
  loc_0048A6E3: push eax
  loc_0048A6E4: lea ecx, var_38
  loc_0048A6E7: push ecx
  loc_0048A6E8: lea edx, var_34
  loc_0048A6EB: push edx
  loc_0048A6EC: push 00000007h
  loc_0048A6EE: call [004012C8h] ; __vbaFreeStrList
  loc_0048A6F4: add esp, 00000020h
  loc_0048A6F7: lea eax, var_58
  loc_0048A6FA: push eax
  loc_0048A6FB: lea ecx, var_50
  loc_0048A6FE: push ecx
  loc_0048A6FF: push 00000002h
  loc_0048A701: call [00401058h] ; __vbaFreeObjList
  loc_0048A707: add esp, 0000000Ch
  loc_0048A70A: lea edx, var_BC
  loc_0048A710: push edx
  loc_0048A711: lea eax, var_AC
  loc_0048A717: push eax
  loc_0048A718: lea ecx, var_9C
  loc_0048A71E: push ecx
  loc_0048A71F: lea edx, var_8C
  loc_0048A725: push edx
  loc_0048A726: lea eax, var_7C
  loc_0048A729: push eax
  loc_0048A72A: lea ecx, var_6C
  loc_0048A72D: push ecx
  loc_0048A72E: push 00000006h
  loc_0048A730: call [0040104Ch] ; __vbaFreeVarList
  loc_0048A736: add esp, 0000001Ch
  loc_0048A739: mov var_4, 00000030h
  loc_0048A740: mov edx, arg_10
  loc_0048A743: mov var_114, edx
  loc_0048A749: mov var_11C, 00004007h
  loc_0048A753: lea eax, var_11C
  loc_0048A759: push eax
  loc_0048A75A: lea ecx, var_6C
  loc_0048A75D: push ecx
  loc_0048A75E: call [00401380h] ; rtcGetMonthOfYear
  loc_0048A764: mov edx, arg_10
  loc_0048A767: mov var_124, edx
  loc_0048A76D: mov var_12C, 00004007h
  loc_0048A777: lea eax, var_12C
  loc_0048A77D: push eax
  loc_0048A77E: lea ecx, var_AC
  loc_0048A784: push ecx
  loc_0048A785: call [0040108Ch] ; rtcGetYear
  loc_0048A78B: push 00000002h
  loc_0048A78D: lea edx, var_AC
  loc_0048A793: push edx
  loc_0048A794: lea eax, var_BC
  loc_0048A79A: push eax
  loc_0048A79B: call [00401364h] ; rtcRightCharVar
  loc_0048A7A1: mov ecx, arg_8
  loc_0048A7A4: mov edx, [ecx]
  loc_0048A7A6: push edx
  loc_0048A7A7: mov eax, arg_C
  loc_0048A7AA: mov ecx, [eax]
  loc_0048A7AC: push ecx
  loc_0048A7AD: call [00401084h] ; __vbaStrCat
  loc_0048A7B3: mov var_84, eax
  loc_0048A7B9: mov var_8C, 00000008h
  loc_0048A7C3: mov var_170, 0002h
  loc_0048A7CC: lea edx, var_170
  loc_0048A7D2: push edx
  loc_0048A7D3: lea eax, var_6C
  loc_0048A7D6: push eax
  loc_0048A7D7: lea ecx, var_7C
  loc_0048A7DA: push ecx
  loc_0048A7DB: call 0048F4B0h
  loc_0048A7E0: mov var_174, 0002h
  loc_0048A7E9: lea edx, var_174
  loc_0048A7EF: push edx
  loc_0048A7F0: lea eax, var_BC
  loc_0048A7F6: push eax
  loc_0048A7F7: lea ecx, var_CC
  loc_0048A7FD: push ecx
  loc_0048A7FE: call 0048F4B0h
  loc_0048A803: lea edx, var_8C
  loc_0048A809: push edx
  loc_0048A80A: lea eax, var_7C
  loc_0048A80D: push eax
  loc_0048A80E: lea ecx, var_9C
  loc_0048A814: push ecx
  loc_0048A815: call [0040126Ch] ; __vbaVarCat
  loc_0048A81B: push eax
  loc_0048A81C: lea edx, var_CC
  loc_0048A822: push edx
  loc_0048A823: lea eax, var_DC
  loc_0048A829: push eax
  loc_0048A82A: call [0040126Ch] ; __vbaVarCat
  loc_0048A830: push eax
  loc_0048A831: call [00401040h] ; __vbaStrVarMove
  loc_0048A837: mov edx, eax
  loc_0048A839: mov ecx, 004DC188h
  loc_0048A83E: call [00401358h] ; __vbaStrMove
  loc_0048A844: lea ecx, var_DC
  loc_0048A84A: push ecx
  loc_0048A84B: lea edx, var_CC
  loc_0048A851: push edx
  loc_0048A852: lea eax, var_9C
  loc_0048A858: push eax
  loc_0048A859: lea ecx, var_BC
  loc_0048A85F: push ecx
  loc_0048A860: lea edx, var_AC
  loc_0048A866: push edx
  loc_0048A867: lea eax, var_7C
  loc_0048A86A: push eax
  loc_0048A86B: lea ecx, var_8C
  loc_0048A871: push ecx
  loc_0048A872: lea edx, var_6C
  loc_0048A875: push edx
  loc_0048A876: push 00000008h
  loc_0048A878: call [0040104Ch] ; __vbaFreeVarList
  loc_0048A87E: add esp, 00000024h
  loc_0048A881: mov var_4, 00000032h
  loc_0048A888: lea eax, var_50
  loc_0048A88B: push eax
  loc_0048A88C: mov ecx, var_19C
  loc_0048A892: mov edx, [ecx]
  loc_0048A894: mov eax, var_19C
  loc_0048A89A: push eax
  loc_0048A89B: call [edx+00000054h]
  loc_0048A89E: fnclex
  loc_0048A8A0: mov var_17C, eax
  loc_0048A8A6: cmp var_17C, 00000000h
  loc_0048A8AD: jge 0048A8D2h
  loc_0048A8AF: push 00000054h
  loc_0048A8B1: push 00419CCCh
  loc_0048A8B6: mov ecx, var_19C
  loc_0048A8BC: push ecx
  loc_0048A8BD: mov edx, var_17C
  loc_0048A8C3: push edx
  loc_0048A8C4: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048A8CA: mov var_210, eax
  loc_0048A8D0: jmp 0048A8DCh
  loc_0048A8D2: mov var_210, 00000000h
  loc_0048A8DC: mov eax, var_50
  loc_0048A8DF: mov var_180, eax
  loc_0048A8E5: mov var_114, 0041CB64h ; "ULTIMO"
  loc_0048A8EF: mov var_11C, 00000008h
  loc_0048A8F9: lea ecx, var_54
  loc_0048A8FC: push ecx
  loc_0048A8FD: mov eax, 00000010h
  loc_0048A902: call 0040C690h ; __vbaChkstk
  loc_0048A907: mov edx, esp
  loc_0048A909: mov eax, var_11C
  loc_0048A90F: mov [edx], eax
  loc_0048A911: mov ecx, var_118
  loc_0048A917: mov [edx+00000004h], ecx
  loc_0048A91A: mov eax, var_114
  loc_0048A920: mov [edx+00000008h], eax
  loc_0048A923: mov ecx, var_110
  loc_0048A929: mov [edx+0000000Ch], ecx
  loc_0048A92C: mov edx, var_180
  loc_0048A932: mov eax, [edx]
  loc_0048A934: mov ecx, var_180
  loc_0048A93A: push ecx
  loc_0048A93B: call [eax+00000028h]
  loc_0048A93E: fnclex
  loc_0048A940: mov var_184, eax
  loc_0048A946: cmp var_184, 00000000h
  loc_0048A94D: jge 0048A972h
  loc_0048A94F: push 00000028h
  loc_0048A951: push 00419D9Ch
  loc_0048A956: mov edx, var_180
  loc_0048A95C: push edx
  loc_0048A95D: mov eax, var_184
  loc_0048A963: push eax
  loc_0048A964: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048A96A: mov var_214, eax
  loc_0048A970: jmp 0048A97Ch
  loc_0048A972: mov var_214, 00000000h
  loc_0048A97C: mov ecx, var_54
  loc_0048A97F: mov var_1C4, ecx
  loc_0048A985: mov var_54, 00000000h
  loc_0048A98C: mov edx, var_1C4
  loc_0048A992: mov var_64, edx
  loc_0048A995: mov var_6C, 00000009h
  loc_0048A99C: lea eax, var_6C
  loc_0048A99F: push eax
  loc_0048A9A0: call [004011A0h] ; rtcIsNull
  loc_0048A9A6: mov var_188, ax
  loc_0048A9AD: lea ecx, var_50
  loc_0048A9B0: call [004013ACh] ; __vbaFreeObj
  loc_0048A9B6: lea ecx, var_6C
  loc_0048A9B9: call [00401034h] ; __vbaFreeVar
  loc_0048A9BF: movsx ecx, var_188
  loc_0048A9C6: test ecx, ecx
  loc_0048A9C8: jz 0048B45Fh
  loc_0048A9CE: mov var_4, 00000034h
  loc_0048A9D5: lea edx, var_6C
  loc_0048A9D8: push edx
  loc_0048A9D9: call 0048D730h
  loc_0048A9DE: lea ecx, var_6C
  loc_0048A9E1: call [00401034h] ; __vbaFreeVar
  loc_0048A9E7: mov var_4, 00000036h
  loc_0048A9EE: mov var_114, 004DC18Ch
  loc_0048A9F8: mov var_11C, 00004008h
  loc_0048AA02: lea eax, var_11C
  loc_0048AA08: push eax
  loc_0048AA09: mov ecx, arg_8
  loc_0048AA0C: push ecx
  loc_0048AA0D: call 0048D1E0h
  loc_0048AA12: mov var_64, eax
  loc_0048AA15: mov var_6C, 00000008h
  loc_0048AA1C: mov var_124, 0041CB64h ; "ULTIMO"
  loc_0048AA26: mov var_12C, 00000008h
  loc_0048AA30: mov eax, 00000010h
  loc_0048AA35: call 0040C690h ; __vbaChkstk
  loc_0048AA3A: mov edx, esp
  loc_0048AA3C: mov eax, var_6C
  loc_0048AA3F: mov [edx], eax
  loc_0048AA41: mov ecx, var_68
  loc_0048AA44: mov [edx+00000004h], ecx
  loc_0048AA47: mov eax, var_64
  loc_0048AA4A: mov [edx+00000008h], eax
  loc_0048AA4D: mov ecx, var_60
  loc_0048AA50: mov [edx+0000000Ch], ecx
  loc_0048AA53: mov eax, 00000010h
  loc_0048AA58: call 0040C690h ; __vbaChkstk
  loc_0048AA5D: mov edx, esp
  loc_0048AA5F: mov eax, var_12C
  loc_0048AA65: mov [edx], eax
  loc_0048AA67: mov ecx, var_128
  loc_0048AA6D: mov [edx+00000004h], ecx
  loc_0048AA70: mov eax, var_124
  loc_0048AA76: mov [edx+00000008h], eax
  loc_0048AA79: mov ecx, var_120
  loc_0048AA7F: mov [edx+0000000Ch], ecx
  loc_0048AA82: mov edx, var_19C
  loc_0048AA88: mov eax, [edx]
  loc_0048AA8A: mov ecx, var_19C
  loc_0048AA90: push ecx
  loc_0048AA91: call [eax+00000100h]
  loc_0048AA97: fnclex
  loc_0048AA99: mov var_17C, eax
  loc_0048AA9F: cmp var_17C, 00000000h
  loc_0048AAA6: jge 0048AACEh
  loc_0048AAA8: push 00000100h
  loc_0048AAAD: push 00419CCCh
  loc_0048AAB2: mov edx, var_19C
  loc_0048AAB8: push edx
  loc_0048AAB9: mov eax, var_17C
  loc_0048AABF: push eax
  loc_0048AAC0: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048AAC6: mov var_218, eax
  loc_0048AACC: jmp 0048AAD8h
  loc_0048AACE: mov var_218, 00000000h
  loc_0048AAD8: lea ecx, var_6C
  loc_0048AADB: call [00401034h] ; __vbaFreeVar
  loc_0048AAE1: mov var_4, 00000038h
  loc_0048AAE8: lea ecx, var_50
  loc_0048AAEB: push ecx
  loc_0048AAEC: mov edx, var_19C
  loc_0048AAF2: mov eax, [edx]
  loc_0048AAF4: mov ecx, var_19C
  loc_0048AAFA: push ecx
  loc_0048AAFB: call [eax+00000054h]
  loc_0048AAFE: fnclex
  loc_0048AB00: mov var_17C, eax
  loc_0048AB06: cmp var_17C, 00000000h
  loc_0048AB0D: jge 0048AB32h
  loc_0048AB0F: push 00000054h
  loc_0048AB11: push 00419CCCh
  loc_0048AB16: mov edx, var_19C
  loc_0048AB1C: push edx
  loc_0048AB1D: mov eax, var_17C
  loc_0048AB23: push eax
  loc_0048AB24: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048AB2A: mov var_21C, eax
  loc_0048AB30: jmp 0048AB3Ch
  loc_0048AB32: mov var_21C, 00000000h
  loc_0048AB3C: mov ecx, var_50
  loc_0048AB3F: mov var_180, ecx
  loc_0048AB45: mov var_114, 0041CB64h ; "ULTIMO"
  loc_0048AB4F: mov var_11C, 00000008h
  loc_0048AB59: lea edx, var_54
  loc_0048AB5C: push edx
  loc_0048AB5D: mov eax, 00000010h
  loc_0048AB62: call 0040C690h ; __vbaChkstk
  loc_0048AB67: mov eax, esp
  loc_0048AB69: mov ecx, var_11C
  loc_0048AB6F: mov [eax], ecx
  loc_0048AB71: mov edx, var_118
  loc_0048AB77: mov [eax+00000004h], edx
  loc_0048AB7A: mov ecx, var_114
  loc_0048AB80: mov [eax+00000008h], ecx
  loc_0048AB83: mov edx, var_110
  loc_0048AB89: mov [eax+0000000Ch], edx
  loc_0048AB8C: mov eax, var_180
  loc_0048AB92: mov ecx, [eax]
  loc_0048AB94: mov edx, var_180
  loc_0048AB9A: push edx
  loc_0048AB9B: call [ecx+00000028h]
  loc_0048AB9E: fnclex
  loc_0048ABA0: mov var_184, eax
  loc_0048ABA6: cmp var_184, 00000000h
  loc_0048ABAD: jge 0048ABD2h
  loc_0048ABAF: push 00000028h
  loc_0048ABB1: push 00419D9Ch
  loc_0048ABB6: mov eax, var_180
  loc_0048ABBC: push eax
  loc_0048ABBD: mov ecx, var_184
  loc_0048ABC3: push ecx
  loc_0048ABC4: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048ABCA: mov var_220, eax
  loc_0048ABD0: jmp 0048ABDCh
  loc_0048ABD2: mov var_220, 00000000h
  loc_0048ABDC: mov edx, var_54
  loc_0048ABDF: mov var_188, edx
  loc_0048ABE5: lea eax, var_6C
  loc_0048ABE8: push eax
  loc_0048ABE9: mov ecx, var_188
  loc_0048ABEF: mov edx, [ecx]
  loc_0048ABF1: mov eax, var_188
  loc_0048ABF7: push eax
  loc_0048ABF8: call [edx+00000034h]
  loc_0048ABFB: fnclex
  loc_0048ABFD: mov var_18C, eax
  loc_0048AC03: cmp var_18C, 00000000h
  loc_0048AC0A: jge 0048AC2Fh
  loc_0048AC0C: push 00000034h
  loc_0048AC0E: push 00419CDCh
  loc_0048AC13: mov ecx, var_188
  loc_0048AC19: push ecx
  loc_0048AC1A: mov edx, var_18C
  loc_0048AC20: push edx
  loc_0048AC21: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048AC27: mov var_224, eax
  loc_0048AC2D: jmp 0048AC39h
  loc_0048AC2F: mov var_224, 00000000h
  loc_0048AC39: mov var_124, 004DC18Ch
  loc_0048AC43: mov var_12C, 00004008h
  loc_0048AC4D: lea eax, var_12C
  loc_0048AC53: push eax
  loc_0048AC54: mov ecx, arg_C
  loc_0048AC57: push ecx
  loc_0048AC58: call 0048D1E0h
  loc_0048AC5D: mov var_74, eax
  loc_0048AC60: mov var_7C, 00000008h
  loc_0048AC67: mov var_134, 0041CB64h ; "ULTIMO"
  loc_0048AC71: mov var_13C, 00000008h
  loc_0048AC7B: lea edx, var_6C
  loc_0048AC7E: push edx
  loc_0048AC7F: lea eax, var_7C
  loc_0048AC82: push eax
  loc_0048AC83: lea ecx, var_8C
  loc_0048AC89: push ecx
  loc_0048AC8A: call [0040126Ch] ; __vbaVarCat
  loc_0048AC90: mov edx, eax
  loc_0048AC92: mov eax, 00000010h
  loc_0048AC97: call 0040C690h ; __vbaChkstk
  loc_0048AC9C: mov eax, esp
  loc_0048AC9E: mov ecx, [edx]
  loc_0048ACA0: mov [eax], ecx
  loc_0048ACA2: mov ecx, [edx+00000004h]
  loc_0048ACA5: mov [eax+00000004h], ecx
  loc_0048ACA8: mov ecx, [edx+00000008h]
  loc_0048ACAB: mov [eax+00000008h], ecx
  loc_0048ACAE: mov edx, [edx+0000000Ch]
  loc_0048ACB1: mov [eax+0000000Ch], edx
  loc_0048ACB4: mov eax, 00000010h
  loc_0048ACB9: call 0040C690h ; __vbaChkstk
  loc_0048ACBE: mov eax, esp
  loc_0048ACC0: mov ecx, var_13C
  loc_0048ACC6: mov [eax], ecx
  loc_0048ACC8: mov edx, var_138
  loc_0048ACCE: mov [eax+00000004h], edx
  loc_0048ACD1: mov ecx, var_134
  loc_0048ACD7: mov [eax+00000008h], ecx
  loc_0048ACDA: mov edx, var_130
  loc_0048ACE0: mov [eax+0000000Ch], edx
  loc_0048ACE3: mov eax, var_19C
  loc_0048ACE9: mov ecx, [eax]
  loc_0048ACEB: mov edx, var_19C
  loc_0048ACF1: push edx
  loc_0048ACF2: call [ecx+00000100h]
  loc_0048ACF8: fnclex
  loc_0048ACFA: mov var_190, eax
  loc_0048AD00: cmp var_190, 00000000h
  loc_0048AD07: jge 0048AD2Fh
  loc_0048AD09: push 00000100h
  loc_0048AD0E: push 00419CCCh
  loc_0048AD13: mov eax, var_19C
  loc_0048AD19: push eax
  loc_0048AD1A: mov ecx, var_190
  loc_0048AD20: push ecx
  loc_0048AD21: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048AD27: mov var_228, eax
  loc_0048AD2D: jmp 0048AD39h
  loc_0048AD2F: mov var_228, 00000000h
  loc_0048AD39: lea edx, var_54
  loc_0048AD3C: push edx
  loc_0048AD3D: lea eax, var_50
  loc_0048AD40: push eax
  loc_0048AD41: push 00000002h
  loc_0048AD43: call [00401058h] ; __vbaFreeObjList
  loc_0048AD49: add esp, 0000000Ch
  loc_0048AD4C: lea ecx, var_8C
  loc_0048AD52: push ecx
  loc_0048AD53: lea edx, var_7C
  loc_0048AD56: push edx
  loc_0048AD57: lea eax, var_6C
  loc_0048AD5A: push eax
  loc_0048AD5B: push 00000003h
  loc_0048AD5D: call [0040104Ch] ; __vbaFreeVarList
  loc_0048AD63: add esp, 00000010h
  loc_0048AD66: mov var_4, 0000003Ah
  loc_0048AD6D: mov ecx, arg_10
  loc_0048AD70: mov var_124, ecx
  loc_0048AD76: mov var_12C, 00004007h
  loc_0048AD80: lea edx, var_12C
  loc_0048AD86: push edx
  loc_0048AD87: lea eax, var_6C
  loc_0048AD8A: push eax
  loc_0048AD8B: call [00401380h] ; rtcGetMonthOfYear
  loc_0048AD91: mov var_170, 0002h
  loc_0048AD9A: lea ecx, var_170
  loc_0048ADA0: push ecx
  loc_0048ADA1: lea edx, var_6C
  loc_0048ADA4: push edx
  loc_0048ADA5: lea eax, var_7C
  loc_0048ADA8: push eax
  loc_0048ADA9: call 0048F4B0h
  loc_0048ADAE: lea ecx, var_50
  loc_0048ADB1: push ecx
  loc_0048ADB2: mov edx, var_19C
  loc_0048ADB8: mov eax, [edx]
  loc_0048ADBA: mov ecx, var_19C
  loc_0048ADC0: push ecx
  loc_0048ADC1: call [eax+00000054h]
  loc_0048ADC4: fnclex
  loc_0048ADC6: mov var_17C, eax
  loc_0048ADCC: cmp var_17C, 00000000h
  loc_0048ADD3: jge 0048ADF8h
  loc_0048ADD5: push 00000054h
  loc_0048ADD7: push 00419CCCh
  loc_0048ADDC: mov edx, var_19C
  loc_0048ADE2: push edx
  loc_0048ADE3: mov eax, var_17C
  loc_0048ADE9: push eax
  loc_0048ADEA: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048ADF0: mov var_22C, eax
  loc_0048ADF6: jmp 0048AE02h
  loc_0048ADF8: mov var_22C, 00000000h
  loc_0048AE02: mov ecx, var_50
  loc_0048AE05: mov var_180, ecx
  loc_0048AE0B: mov var_114, 0041CB64h ; "ULTIMO"
  loc_0048AE15: mov var_11C, 00000008h
  loc_0048AE1F: lea edx, var_54
  loc_0048AE22: push edx
  loc_0048AE23: mov eax, 00000010h
  loc_0048AE28: call 0040C690h ; __vbaChkstk
  loc_0048AE2D: mov eax, esp
  loc_0048AE2F: mov ecx, var_11C
  loc_0048AE35: mov [eax], ecx
  loc_0048AE37: mov edx, var_118
  loc_0048AE3D: mov [eax+00000004h], edx
  loc_0048AE40: mov ecx, var_114
  loc_0048AE46: mov [eax+00000008h], ecx
  loc_0048AE49: mov edx, var_110
  loc_0048AE4F: mov [eax+0000000Ch], edx
  loc_0048AE52: mov eax, var_180
  loc_0048AE58: mov ecx, [eax]
  loc_0048AE5A: mov edx, var_180
  loc_0048AE60: push edx
  loc_0048AE61: call [ecx+00000028h]
  loc_0048AE64: fnclex
  loc_0048AE66: mov var_184, eax
  loc_0048AE6C: cmp var_184, 00000000h
  loc_0048AE73: jge 0048AE98h
  loc_0048AE75: push 00000028h
  loc_0048AE77: push 00419D9Ch
  loc_0048AE7C: mov eax, var_180
  loc_0048AE82: push eax
  loc_0048AE83: mov ecx, var_184
  loc_0048AE89: push ecx
  loc_0048AE8A: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048AE90: mov var_230, eax
  loc_0048AE96: jmp 0048AEA2h
  loc_0048AE98: mov var_230, 00000000h
  loc_0048AEA2: mov edx, var_54
  loc_0048AEA5: mov var_188, edx
  loc_0048AEAB: lea eax, var_8C
  loc_0048AEB1: push eax
  loc_0048AEB2: mov ecx, var_188
  loc_0048AEB8: mov edx, [ecx]
  loc_0048AEBA: mov eax, var_188
  loc_0048AEC0: push eax
  loc_0048AEC1: call [edx+00000034h]
  loc_0048AEC4: fnclex
  loc_0048AEC6: mov var_18C, eax
  loc_0048AECC: cmp var_18C, 00000000h
  loc_0048AED3: jge 0048AEF8h
  loc_0048AED5: push 00000034h
  loc_0048AED7: push 00419CDCh
  loc_0048AEDC: mov ecx, var_188
  loc_0048AEE2: push ecx
  loc_0048AEE3: mov edx, var_18C
  loc_0048AEE9: push edx
  loc_0048AEEA: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048AEF0: mov var_234, eax
  loc_0048AEF6: jmp 0048AF02h
  loc_0048AEF8: mov var_234, 00000000h
  loc_0048AF02: mov var_134, 004DC18Ch
  loc_0048AF0C: mov var_13C, 00004008h
  loc_0048AF16: lea eax, var_7C
  loc_0048AF19: push eax
  loc_0048AF1A: call [00401040h] ; __vbaStrVarMove
  loc_0048AF20: mov edx, eax
  loc_0048AF22: lea ecx, var_34
  loc_0048AF25: call [00401358h] ; __vbaStrMove
  loc_0048AF2B: lea ecx, var_13C
  loc_0048AF31: push ecx
  loc_0048AF32: lea edx, var_34
  loc_0048AF35: push edx
  loc_0048AF36: call 0048D1E0h
  loc_0048AF3B: mov var_94, eax
  loc_0048AF41: mov var_9C, 00000008h
  loc_0048AF4B: mov var_144, 0041CB64h ; "ULTIMO"
  loc_0048AF55: mov var_14C, 00000008h
  loc_0048AF5F: lea eax, var_8C
  loc_0048AF65: push eax
  loc_0048AF66: lea ecx, var_9C
  loc_0048AF6C: push ecx
  loc_0048AF6D: lea edx, var_AC
  loc_0048AF73: push edx
  loc_0048AF74: call [0040126Ch] ; __vbaVarCat
  loc_0048AF7A: mov ecx, eax
  loc_0048AF7C: mov eax, 00000010h
  loc_0048AF81: call 0040C690h ; __vbaChkstk
  loc_0048AF86: mov edx, esp
  loc_0048AF88: mov eax, [ecx]
  loc_0048AF8A: mov [edx], eax
  loc_0048AF8C: mov eax, [ecx+00000004h]
  loc_0048AF8F: mov [edx+00000004h], eax
  loc_0048AF92: mov eax, [ecx+00000008h]
  loc_0048AF95: mov [edx+00000008h], eax
  loc_0048AF98: mov ecx, [ecx+0000000Ch]
  loc_0048AF9B: mov [edx+0000000Ch], ecx
  loc_0048AF9E: mov eax, 00000010h
  loc_0048AFA3: call 0040C690h ; __vbaChkstk
  loc_0048AFA8: mov edx, esp
  loc_0048AFAA: mov eax, var_14C
  loc_0048AFB0: mov [edx], eax
  loc_0048AFB2: mov ecx, var_148
  loc_0048AFB8: mov [edx+00000004h], ecx
  loc_0048AFBB: mov eax, var_144
  loc_0048AFC1: mov [edx+00000008h], eax
  loc_0048AFC4: mov ecx, var_140
  loc_0048AFCA: mov [edx+0000000Ch], ecx
  loc_0048AFCD: mov edx, var_19C
  loc_0048AFD3: mov eax, [edx]
  loc_0048AFD5: mov ecx, var_19C
  loc_0048AFDB: push ecx
  loc_0048AFDC: call [eax+00000100h]
  loc_0048AFE2: fnclex
  loc_0048AFE4: mov var_190, eax
  loc_0048AFEA: cmp var_190, 00000000h
  loc_0048AFF1: jge 0048B019h
  loc_0048AFF3: push 00000100h
  loc_0048AFF8: push 00419CCCh
  loc_0048AFFD: mov edx, var_19C
  loc_0048B003: push edx
  loc_0048B004: mov eax, var_190
  loc_0048B00A: push eax
  loc_0048B00B: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048B011: mov var_238, eax
  loc_0048B017: jmp 0048B023h
  loc_0048B019: mov var_238, 00000000h
  loc_0048B023: lea ecx, var_34
  loc_0048B026: call [004013A8h] ; __vbaFreeStr
  loc_0048B02C: lea ecx, var_54
  loc_0048B02F: push ecx
  loc_0048B030: lea edx, var_50
  loc_0048B033: push edx
  loc_0048B034: push 00000002h
  loc_0048B036: call [00401058h] ; __vbaFreeObjList
  loc_0048B03C: add esp, 0000000Ch
  loc_0048B03F: lea eax, var_AC
  loc_0048B045: push eax
  loc_0048B046: lea ecx, var_9C
  loc_0048B04C: push ecx
  loc_0048B04D: lea edx, var_8C
  loc_0048B053: push edx
  loc_0048B054: lea eax, var_7C
  loc_0048B057: push eax
  loc_0048B058: lea ecx, var_6C
  loc_0048B05B: push ecx
  loc_0048B05C: push 00000005h
  loc_0048B05E: call [0040104Ch] ; __vbaFreeVarList
  loc_0048B064: add esp, 00000018h
  loc_0048B067: mov var_4, 0000003Ch
  loc_0048B06E: mov edx, arg_10
  loc_0048B071: mov var_124, edx
  loc_0048B077: mov var_12C, 00004007h
  loc_0048B081: push 00000002h
  loc_0048B083: lea eax, var_12C
  loc_0048B089: push eax
  loc_0048B08A: lea ecx, var_6C
  loc_0048B08D: push ecx
  loc_0048B08E: call [00401364h] ; rtcRightCharVar
  loc_0048B094: mov var_170, 0002h
  loc_0048B09D: lea edx, var_170
  loc_0048B0A3: push edx
  loc_0048B0A4: lea eax, var_6C
  loc_0048B0A7: push eax
  loc_0048B0A8: lea ecx, var_7C
  loc_0048B0AB: push ecx
  loc_0048B0AC: call 0048F4B0h
  loc_0048B0B1: lea edx, var_50
  loc_0048B0B4: push edx
  loc_0048B0B5: mov eax, var_19C
  loc_0048B0BB: mov ecx, [eax]
  loc_0048B0BD: mov edx, var_19C
  loc_0048B0C3: push edx
  loc_0048B0C4: call [ecx+00000054h]
  loc_0048B0C7: fnclex
  loc_0048B0C9: mov var_17C, eax
  loc_0048B0CF: cmp var_17C, 00000000h
  loc_0048B0D6: jge 0048B0FBh
  loc_0048B0D8: push 00000054h
  loc_0048B0DA: push 00419CCCh
  loc_0048B0DF: mov eax, var_19C
  loc_0048B0E5: push eax
  loc_0048B0E6: mov ecx, var_17C
  loc_0048B0EC: push ecx
  loc_0048B0ED: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048B0F3: mov var_23C, eax
  loc_0048B0F9: jmp 0048B105h
  loc_0048B0FB: mov var_23C, 00000000h
  loc_0048B105: mov edx, var_50
  loc_0048B108: mov var_180, edx
  loc_0048B10E: mov var_114, 0041CB64h ; "ULTIMO"
  loc_0048B118: mov var_11C, 00000008h
  loc_0048B122: lea eax, var_54
  loc_0048B125: push eax
  loc_0048B126: mov eax, 00000010h
  loc_0048B12B: call 0040C690h ; __vbaChkstk
  loc_0048B130: mov ecx, esp
  loc_0048B132: mov edx, var_11C
  loc_0048B138: mov [ecx], edx
  loc_0048B13A: mov eax, var_118
  loc_0048B140: mov [ecx+00000004h], eax
  loc_0048B143: mov edx, var_114
  loc_0048B149: mov [ecx+00000008h], edx
  loc_0048B14C: mov eax, var_110
  loc_0048B152: mov [ecx+0000000Ch], eax
  loc_0048B155: mov ecx, var_180
  loc_0048B15B: mov edx, [ecx]
  loc_0048B15D: mov eax, var_180
  loc_0048B163: push eax
  loc_0048B164: call [edx+00000028h]
  loc_0048B167: fnclex
  loc_0048B169: mov var_184, eax
  loc_0048B16F: cmp var_184, 00000000h
  loc_0048B176: jge 0048B19Bh
  loc_0048B178: push 00000028h
  loc_0048B17A: push 00419D9Ch
  loc_0048B17F: mov ecx, var_180
  loc_0048B185: push ecx
  loc_0048B186: mov edx, var_184
  loc_0048B18C: push edx
  loc_0048B18D: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048B193: mov var_240, eax
  loc_0048B199: jmp 0048B1A5h
  loc_0048B19B: mov var_240, 00000000h
  loc_0048B1A5: mov eax, var_54
  loc_0048B1A8: mov var_188, eax
  loc_0048B1AE: lea ecx, var_8C
  loc_0048B1B4: push ecx
  loc_0048B1B5: mov edx, var_188
  loc_0048B1BB: mov eax, [edx]
  loc_0048B1BD: mov ecx, var_188
  loc_0048B1C3: push ecx
  loc_0048B1C4: call [eax+00000034h]
  loc_0048B1C7: fnclex
  loc_0048B1C9: mov var_18C, eax
  loc_0048B1CF: cmp var_18C, 00000000h
  loc_0048B1D6: jge 0048B1FBh
  loc_0048B1D8: push 00000034h
  loc_0048B1DA: push 00419CDCh
  loc_0048B1DF: mov edx, var_188
  loc_0048B1E5: push edx
  loc_0048B1E6: mov eax, var_18C
  loc_0048B1EC: push eax
  loc_0048B1ED: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048B1F3: mov var_244, eax
  loc_0048B1F9: jmp 0048B205h
  loc_0048B1FB: mov var_244, 00000000h
  loc_0048B205: mov var_134, 004DC18Ch
  loc_0048B20F: mov var_13C, 00004008h
  loc_0048B219: lea ecx, var_7C
  loc_0048B21C: push ecx
  loc_0048B21D: call [00401040h] ; __vbaStrVarMove
  loc_0048B223: mov edx, eax
  loc_0048B225: lea ecx, var_34
  loc_0048B228: call [00401358h] ; __vbaStrMove
  loc_0048B22E: lea edx, var_13C
  loc_0048B234: push edx
  loc_0048B235: lea eax, var_34
  loc_0048B238: push eax
  loc_0048B239: call 0048D1E0h
  loc_0048B23E: mov var_94, eax
  loc_0048B244: mov var_9C, 00000008h
  loc_0048B24E: mov var_144, 0041CB64h ; "ULTIMO"
  loc_0048B258: mov var_14C, 00000008h
  loc_0048B262: lea ecx, var_8C
  loc_0048B268: push ecx
  loc_0048B269: lea edx, var_9C
  loc_0048B26F: push edx
  loc_0048B270: lea eax, var_AC
  loc_0048B276: push eax
  loc_0048B277: call [0040126Ch] ; __vbaVarCat
  loc_0048B27D: mov ecx, eax
  loc_0048B27F: mov eax, 00000010h
  loc_0048B284: call 0040C690h ; __vbaChkstk
  loc_0048B289: mov edx, esp
  loc_0048B28B: mov eax, [ecx]
  loc_0048B28D: mov [edx], eax
  loc_0048B28F: mov eax, [ecx+00000004h]
  loc_0048B292: mov [edx+00000004h], eax
  loc_0048B295: mov eax, [ecx+00000008h]
  loc_0048B298: mov [edx+00000008h], eax
  loc_0048B29B: mov ecx, [ecx+0000000Ch]
  loc_0048B29E: mov [edx+0000000Ch], ecx
  loc_0048B2A1: mov eax, 00000010h
  loc_0048B2A6: call 0040C690h ; __vbaChkstk
  loc_0048B2AB: mov edx, esp
  loc_0048B2AD: mov eax, var_14C
  loc_0048B2B3: mov [edx], eax
  loc_0048B2B5: mov ecx, var_148
  loc_0048B2BB: mov [edx+00000004h], ecx
  loc_0048B2BE: mov eax, var_144
  loc_0048B2C4: mov [edx+00000008h], eax
  loc_0048B2C7: mov ecx, var_140
  loc_0048B2CD: mov [edx+0000000Ch], ecx
  loc_0048B2D0: mov edx, var_19C
  loc_0048B2D6: mov eax, [edx]
  loc_0048B2D8: mov ecx, var_19C
  loc_0048B2DE: push ecx
  loc_0048B2DF: call [eax+00000100h]
  loc_0048B2E5: fnclex
  loc_0048B2E7: mov var_190, eax
  loc_0048B2ED: cmp var_190, 00000000h
  loc_0048B2F4: jge 0048B31Ch
  loc_0048B2F6: push 00000100h
  loc_0048B2FB: push 00419CCCh
  loc_0048B300: mov edx, var_19C
  loc_0048B306: push edx
  loc_0048B307: mov eax, var_190
  loc_0048B30D: push eax
  loc_0048B30E: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048B314: mov var_248, eax
  loc_0048B31A: jmp 0048B326h
  loc_0048B31C: mov var_248, 00000000h
  loc_0048B326: lea ecx, var_34
  loc_0048B329: call [004013A8h] ; __vbaFreeStr
  loc_0048B32F: lea ecx, var_54
  loc_0048B332: push ecx
  loc_0048B333: lea edx, var_50
  loc_0048B336: push edx
  loc_0048B337: push 00000002h
  loc_0048B339: call [00401058h] ; __vbaFreeObjList
  loc_0048B33F: add esp, 0000000Ch
  loc_0048B342: lea eax, var_AC
  loc_0048B348: push eax
  loc_0048B349: lea ecx, var_9C
  loc_0048B34F: push ecx
  loc_0048B350: lea edx, var_8C
  loc_0048B356: push edx
  loc_0048B357: lea eax, var_7C
  loc_0048B35A: push eax
  loc_0048B35B: lea ecx, var_6C
  loc_0048B35E: push ecx
  loc_0048B35F: push 00000005h
  loc_0048B361: call [0040104Ch] ; __vbaFreeVarList
  loc_0048B367: add esp, 00000018h
  loc_0048B36A: mov var_4, 0000003Eh
  loc_0048B371: mov var_124, 80020004h
  loc_0048B37B: mov var_12C, 0000000Ah
  loc_0048B385: mov var_114, 80020004h
  loc_0048B38F: mov var_11C, 0000000Ah
  loc_0048B399: mov eax, 00000010h
  loc_0048B39E: call 0040C690h ; __vbaChkstk
  loc_0048B3A3: mov edx, esp
  loc_0048B3A5: mov eax, var_12C
  loc_0048B3AB: mov [edx], eax
  loc_0048B3AD: mov ecx, var_128
  loc_0048B3B3: mov [edx+00000004h], ecx
  loc_0048B3B6: mov eax, var_124
  loc_0048B3BC: mov [edx+00000008h], eax
  loc_0048B3BF: mov ecx, var_120
  loc_0048B3C5: mov [edx+0000000Ch], ecx
  loc_0048B3C8: mov eax, 00000010h
  loc_0048B3CD: call 0040C690h ; __vbaChkstk
  loc_0048B3D2: mov edx, esp
  loc_0048B3D4: mov eax, var_11C
  loc_0048B3DA: mov [edx], eax
  loc_0048B3DC: mov ecx, var_118
  loc_0048B3E2: mov [edx+00000004h], ecx
  loc_0048B3E5: mov eax, var_114
  loc_0048B3EB: mov [edx+00000008h], eax
  loc_0048B3EE: mov ecx, var_110
  loc_0048B3F4: mov [edx+0000000Ch], ecx
  loc_0048B3F7: mov edx, var_19C
  loc_0048B3FD: mov eax, [edx]
  loc_0048B3FF: mov ecx, var_19C
  loc_0048B405: push ecx
  loc_0048B406: call [eax+000000ACh]
  loc_0048B40C: fnclex
  loc_0048B40E: mov var_17C, eax
  loc_0048B414: cmp var_17C, 00000000h
  loc_0048B41B: jge 0048B443h
  loc_0048B41D: push 000000ACh
  loc_0048B422: push 00419CCCh
  loc_0048B427: mov edx, var_19C
  loc_0048B42D: push edx
  loc_0048B42E: mov eax, var_17C
  loc_0048B434: push eax
  loc_0048B435: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048B43B: mov var_24C, eax
  loc_0048B441: jmp 0048B44Dh
  loc_0048B443: mov var_24C, 00000000h
  loc_0048B44D: mov var_4, 00000040h
  loc_0048B454: mov var_24, FFFFFFh
  loc_0048B45A: jmp 0048CEC7h
  loc_0048B45F: mov var_4, 00000042h
  loc_0048B466: lea ecx, var_50
  loc_0048B469: push ecx
  loc_0048B46A: mov edx, var_19C
  loc_0048B470: mov eax, [edx]
  loc_0048B472: mov ecx, var_19C
  loc_0048B478: push ecx
  loc_0048B479: call [eax+00000054h]
  loc_0048B47C: fnclex
  loc_0048B47E: mov var_17C, eax
  loc_0048B484: cmp var_17C, 00000000h
  loc_0048B48B: jge 0048B4B0h
  loc_0048B48D: push 00000054h
  loc_0048B48F: push 00419CCCh
  loc_0048B494: mov edx, var_19C
  loc_0048B49A: push edx
  loc_0048B49B: mov eax, var_17C
  loc_0048B4A1: push eax
  loc_0048B4A2: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048B4A8: mov var_250, eax
  loc_0048B4AE: jmp 0048B4BAh
  loc_0048B4B0: mov var_250, 00000000h
  loc_0048B4BA: mov ecx, var_50
  loc_0048B4BD: mov var_180, ecx
  loc_0048B4C3: mov var_114, 0041CB64h ; "ULTIMO"
  loc_0048B4CD: mov var_11C, 00000008h
  loc_0048B4D7: lea edx, var_54
  loc_0048B4DA: push edx
  loc_0048B4DB: mov eax, 00000010h
  loc_0048B4E0: call 0040C690h ; __vbaChkstk
  loc_0048B4E5: mov eax, esp
  loc_0048B4E7: mov ecx, var_11C
  loc_0048B4ED: mov [eax], ecx
  loc_0048B4EF: mov edx, var_118
  loc_0048B4F5: mov [eax+00000004h], edx
  loc_0048B4F8: mov ecx, var_114
  loc_0048B4FE: mov [eax+00000008h], ecx
  loc_0048B501: mov edx, var_110
  loc_0048B507: mov [eax+0000000Ch], edx
  loc_0048B50A: mov eax, var_180
  loc_0048B510: mov ecx, [eax]
  loc_0048B512: mov edx, var_180
  loc_0048B518: push edx
  loc_0048B519: call [ecx+00000028h]
  loc_0048B51C: fnclex
  loc_0048B51E: mov var_184, eax
  loc_0048B524: cmp var_184, 00000000h
  loc_0048B52B: jge 0048B550h
  loc_0048B52D: push 00000028h
  loc_0048B52F: push 00419D9Ch
  loc_0048B534: mov eax, var_180
  loc_0048B53A: push eax
  loc_0048B53B: mov ecx, var_184
  loc_0048B541: push ecx
  loc_0048B542: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048B548: mov var_254, eax
  loc_0048B54E: jmp 0048B55Ah
  loc_0048B550: mov var_254, 00000000h
  loc_0048B55A: mov edx, var_54
  loc_0048B55D: mov var_1C8, edx
  loc_0048B563: mov var_54, 00000000h
  loc_0048B56A: mov eax, var_1C8
  loc_0048B570: mov var_64, eax
  loc_0048B573: mov var_6C, 00000009h
  loc_0048B57A: push 00000004h
  loc_0048B57C: lea ecx, var_6C
  loc_0048B57F: push ecx
  loc_0048B580: lea edx, var_7C
  loc_0048B583: push edx
  loc_0048B584: call [00401340h] ; rtcLeftCharVar
  loc_0048B58A: lea eax, var_58
  loc_0048B58D: push eax
  loc_0048B58E: mov ecx, var_19C
  loc_0048B594: mov edx, [ecx]
  loc_0048B596: mov eax, var_19C
  loc_0048B59C: push eax
  loc_0048B59D: call [edx+00000054h]
  loc_0048B5A0: fnclex
  loc_0048B5A2: mov var_188, eax
  loc_0048B5A8: cmp var_188, 00000000h
  loc_0048B5AF: jge 0048B5D4h
  loc_0048B5B1: push 00000054h
  loc_0048B5B3: push 00419CCCh
  loc_0048B5B8: mov ecx, var_19C
  loc_0048B5BE: push ecx
  loc_0048B5BF: mov edx, var_188
  loc_0048B5C5: push edx
  loc_0048B5C6: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048B5CC: mov var_258, eax
  loc_0048B5D2: jmp 0048B5DEh
  loc_0048B5D4: mov var_258, 00000000h
  loc_0048B5DE: mov eax, var_58
  loc_0048B5E1: mov var_18C, eax
  loc_0048B5E7: mov var_134, 0041CB64h ; "ULTIMO"
  loc_0048B5F1: mov var_13C, 00000008h
  loc_0048B5FB: lea ecx, var_5C
  loc_0048B5FE: push ecx
  loc_0048B5FF: mov eax, 00000010h
  loc_0048B604: call 0040C690h ; __vbaChkstk
  loc_0048B609: mov edx, esp
  loc_0048B60B: mov eax, var_13C
  loc_0048B611: mov [edx], eax
  loc_0048B613: mov ecx, var_138
  loc_0048B619: mov [edx+00000004h], ecx
  loc_0048B61C: mov eax, var_134
  loc_0048B622: mov [edx+00000008h], eax
  loc_0048B625: mov ecx, var_130
  loc_0048B62B: mov [edx+0000000Ch], ecx
  loc_0048B62E: mov edx, var_18C
  loc_0048B634: mov eax, [edx]
  loc_0048B636: mov ecx, var_18C
  loc_0048B63C: push ecx
  loc_0048B63D: call [eax+00000028h]
  loc_0048B640: fnclex
  loc_0048B642: mov var_190, eax
  loc_0048B648: cmp var_190, 00000000h
  loc_0048B64F: jge 0048B674h
  loc_0048B651: push 00000028h
  loc_0048B653: push 00419D9Ch
  loc_0048B658: mov edx, var_18C
  loc_0048B65E: push edx
  loc_0048B65F: mov eax, var_190
  loc_0048B665: push eax
  loc_0048B666: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048B66C: mov var_25C, eax
  loc_0048B672: jmp 0048B67Eh
  loc_0048B674: mov var_25C, 00000000h
  loc_0048B67E: mov var_94, 00000004h
  loc_0048B688: mov var_9C, 00000002h
  loc_0048B692: mov ecx, var_5C
  loc_0048B695: mov var_1CC, ecx
  loc_0048B69B: mov var_5C, 00000000h
  loc_0048B6A2: mov edx, var_1CC
  loc_0048B6A8: mov var_84, edx
  loc_0048B6AE: mov var_8C, 00000009h
  loc_0048B6B8: lea eax, var_9C
  loc_0048B6BE: push eax
  loc_0048B6BF: push 00000005h
  loc_0048B6C1: lea ecx, var_8C
  loc_0048B6C7: push ecx
  loc_0048B6C8: lea edx, var_AC
  loc_0048B6CE: push edx
  loc_0048B6CF: call [00401164h] ; rtcMidCharVar
  loc_0048B6D5: mov var_124, 004DC18Ch
  loc_0048B6DF: mov var_12C, 00004008h
  loc_0048B6E9: lea eax, var_7C
  loc_0048B6EC: push eax
  loc_0048B6ED: call [00401040h] ; __vbaStrVarMove
  loc_0048B6F3: mov edx, eax
  loc_0048B6F5: lea ecx, var_34
  loc_0048B6F8: call [00401358h] ; __vbaStrMove
  loc_0048B6FE: mov var_154, 004DC18Ch
  loc_0048B708: mov var_15C, 00004008h
  loc_0048B712: lea ecx, var_AC
  loc_0048B718: push ecx
  loc_0048B719: call [00401040h] ; __vbaStrVarMove
  loc_0048B71F: mov edx, eax
  loc_0048B721: lea ecx, var_3C
  loc_0048B724: call [00401358h] ; __vbaStrMove
  loc_0048B72A: mov edx, arg_8
  loc_0048B72D: mov eax, [edx]
  loc_0048B72F: push eax
  loc_0048B730: lea ecx, var_12C
  loc_0048B736: push ecx
  loc_0048B737: lea edx, var_34
  loc_0048B73A: push edx
  loc_0048B73B: call 0048D1E0h
  loc_0048B740: mov edx, eax
  loc_0048B742: lea ecx, var_38
  loc_0048B745: call [00401358h] ; __vbaStrMove
  loc_0048B74B: push eax
  loc_0048B74C: call [0040118Ch] ; __vbaStrCmp
  loc_0048B752: mov esi, eax
  loc_0048B754: neg esi
  loc_0048B756: sbb esi, esi
  loc_0048B758: neg esi
  loc_0048B75A: neg esi
  loc_0048B75C: mov eax, arg_C
  loc_0048B75F: mov ecx, [eax]
  loc_0048B761: push ecx
  loc_0048B762: lea edx, var_15C
  loc_0048B768: push edx
  loc_0048B769: lea eax, var_3C
  loc_0048B76C: push eax
  loc_0048B76D: call 0048D1E0h
  loc_0048B772: mov edx, eax
  loc_0048B774: lea ecx, var_40
  loc_0048B777: call [00401358h] ; __vbaStrMove
  loc_0048B77D: push eax
  loc_0048B77E: call [0040118Ch] ; __vbaStrCmp
  loc_0048B784: neg eax
  loc_0048B786: sbb eax, eax
  loc_0048B788: neg eax
  loc_0048B78A: neg eax
  loc_0048B78C: or si, ax
  loc_0048B78F: mov var_194, si
  loc_0048B796: lea ecx, var_40
  loc_0048B799: push ecx
  loc_0048B79A: lea edx, var_3C
  loc_0048B79D: push edx
  loc_0048B79E: lea eax, var_38
  loc_0048B7A1: push eax
  loc_0048B7A2: lea ecx, var_34
  loc_0048B7A5: push ecx
  loc_0048B7A6: push 00000004h
  loc_0048B7A8: call [004012C8h] ; __vbaFreeStrList
  loc_0048B7AE: add esp, 00000014h
  loc_0048B7B1: lea edx, var_58
  loc_0048B7B4: push edx
  loc_0048B7B5: lea eax, var_50
  loc_0048B7B8: push eax
  loc_0048B7B9: push 00000002h
  loc_0048B7BB: call [00401058h] ; __vbaFreeObjList
  loc_0048B7C1: add esp, 0000000Ch
  loc_0048B7C4: lea ecx, var_AC
  loc_0048B7CA: push ecx
  loc_0048B7CB: lea edx, var_9C
  loc_0048B7D1: push edx
  loc_0048B7D2: lea eax, var_8C
  loc_0048B7D8: push eax
  loc_0048B7D9: lea ecx, var_7C
  loc_0048B7DC: push ecx
  loc_0048B7DD: lea edx, var_6C
  loc_0048B7E0: push edx
  loc_0048B7E1: push 00000005h
  loc_0048B7E3: call [0040104Ch] ; __vbaFreeVarList
  loc_0048B7E9: add esp, 00000018h
  loc_0048B7EC: movsx eax, var_194
  loc_0048B7F3: test eax, eax
  loc_0048B7F5: jz 0048C28Ch
  loc_0048B7FB: mov var_4, 00000044h
  loc_0048B802: lea ecx, var_6C
  loc_0048B805: push ecx
  loc_0048B806: call 0048D730h
  loc_0048B80B: lea ecx, var_6C
  loc_0048B80E: call [00401034h] ; __vbaFreeVar
  loc_0048B814: mov var_4, 00000046h
  loc_0048B81B: mov var_114, 004DC18Ch
  loc_0048B825: mov var_11C, 00004008h
  loc_0048B82F: lea edx, var_11C
  loc_0048B835: push edx
  loc_0048B836: mov eax, arg_8
  loc_0048B839: push eax
  loc_0048B83A: call 0048D1E0h
  loc_0048B83F: mov var_64, eax
  loc_0048B842: mov var_6C, 00000008h
  loc_0048B849: mov var_124, 0041CB64h ; "ULTIMO"
  loc_0048B853: mov var_12C, 00000008h
  loc_0048B85D: mov eax, 00000010h
  loc_0048B862: call 0040C690h ; __vbaChkstk
  loc_0048B867: mov ecx, esp
  loc_0048B869: mov edx, var_6C
  loc_0048B86C: mov [ecx], edx
  loc_0048B86E: mov eax, var_68
  loc_0048B871: mov [ecx+00000004h], eax
  loc_0048B874: mov edx, var_64
  loc_0048B877: mov [ecx+00000008h], edx
  loc_0048B87A: mov eax, var_60
  loc_0048B87D: mov [ecx+0000000Ch], eax
  loc_0048B880: mov eax, 00000010h
  loc_0048B885: call 0040C690h ; __vbaChkstk
  loc_0048B88A: mov ecx, esp
  loc_0048B88C: mov edx, var_12C
  loc_0048B892: mov [ecx], edx
  loc_0048B894: mov eax, var_128
  loc_0048B89A: mov [ecx+00000004h], eax
  loc_0048B89D: mov edx, var_124
  loc_0048B8A3: mov [ecx+00000008h], edx
  loc_0048B8A6: mov eax, var_120
  loc_0048B8AC: mov [ecx+0000000Ch], eax
  loc_0048B8AF: mov ecx, var_19C
  loc_0048B8B5: mov edx, [ecx]
  loc_0048B8B7: mov eax, var_19C
  loc_0048B8BD: push eax
  loc_0048B8BE: call [edx+00000100h]
  loc_0048B8C4: fnclex
  loc_0048B8C6: mov var_17C, eax
  loc_0048B8CC: cmp var_17C, 00000000h
  loc_0048B8D3: jge 0048B8FBh
  loc_0048B8D5: push 00000100h
  loc_0048B8DA: push 00419CCCh
  loc_0048B8DF: mov ecx, var_19C
  loc_0048B8E5: push ecx
  loc_0048B8E6: mov edx, var_17C
  loc_0048B8EC: push edx
  loc_0048B8ED: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048B8F3: mov var_260, eax
  loc_0048B8F9: jmp 0048B905h
  loc_0048B8FB: mov var_260, 00000000h
  loc_0048B905: lea ecx, var_6C
  loc_0048B908: call [00401034h] ; __vbaFreeVar
  loc_0048B90E: mov var_4, 00000048h
  loc_0048B915: lea eax, var_50
  loc_0048B918: push eax
  loc_0048B919: mov ecx, var_19C
  loc_0048B91F: mov edx, [ecx]
  loc_0048B921: mov eax, var_19C
  loc_0048B927: push eax
  loc_0048B928: call [edx+00000054h]
  loc_0048B92B: fnclex
  loc_0048B92D: mov var_17C, eax
  loc_0048B933: cmp var_17C, 00000000h
  loc_0048B93A: jge 0048B95Fh
  loc_0048B93C: push 00000054h
  loc_0048B93E: push 00419CCCh
  loc_0048B943: mov ecx, var_19C
  loc_0048B949: push ecx
  loc_0048B94A: mov edx, var_17C
  loc_0048B950: push edx
  loc_0048B951: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048B957: mov var_264, eax
  loc_0048B95D: jmp 0048B969h
  loc_0048B95F: mov var_264, 00000000h
  loc_0048B969: mov eax, var_50
  loc_0048B96C: mov var_180, eax
  loc_0048B972: mov var_114, 0041CB64h ; "ULTIMO"
  loc_0048B97C: mov var_11C, 00000008h
  loc_0048B986: lea ecx, var_54
  loc_0048B989: push ecx
  loc_0048B98A: mov eax, 00000010h
  loc_0048B98F: call 0040C690h ; __vbaChkstk
  loc_0048B994: mov edx, esp
  loc_0048B996: mov eax, var_11C
  loc_0048B99C: mov [edx], eax
  loc_0048B99E: mov ecx, var_118
  loc_0048B9A4: mov [edx+00000004h], ecx
  loc_0048B9A7: mov eax, var_114
  loc_0048B9AD: mov [edx+00000008h], eax
  loc_0048B9B0: mov ecx, var_110
  loc_0048B9B6: mov [edx+0000000Ch], ecx
  loc_0048B9B9: mov edx, var_180
  loc_0048B9BF: mov eax, [edx]
  loc_0048B9C1: mov ecx, var_180
  loc_0048B9C7: push ecx
  loc_0048B9C8: call [eax+00000028h]
  loc_0048B9CB: fnclex
  loc_0048B9CD: mov var_184, eax
  loc_0048B9D3: cmp var_184, 00000000h
  loc_0048B9DA: jge 0048B9FFh
  loc_0048B9DC: push 00000028h
  loc_0048B9DE: push 00419D9Ch
  loc_0048B9E3: mov edx, var_180
  loc_0048B9E9: push edx
  loc_0048B9EA: mov eax, var_184
  loc_0048B9F0: push eax
  loc_0048B9F1: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048B9F7: mov var_268, eax
  loc_0048B9FD: jmp 0048BA09h
  loc_0048B9FF: mov var_268, 00000000h
  loc_0048BA09: mov ecx, var_54
  loc_0048BA0C: mov var_188, ecx
  loc_0048BA12: lea edx, var_6C
  loc_0048BA15: push edx
  loc_0048BA16: mov eax, var_188
  loc_0048BA1C: mov ecx, [eax]
  loc_0048BA1E: mov edx, var_188
  loc_0048BA24: push edx
  loc_0048BA25: call [ecx+00000034h]
  loc_0048BA28: fnclex
  loc_0048BA2A: mov var_18C, eax
  loc_0048BA30: cmp var_18C, 00000000h
  loc_0048BA37: jge 0048BA5Ch
  loc_0048BA39: push 00000034h
  loc_0048BA3B: push 00419CDCh
  loc_0048BA40: mov eax, var_188
  loc_0048BA46: push eax
  loc_0048BA47: mov ecx, var_18C
  loc_0048BA4D: push ecx
  loc_0048BA4E: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048BA54: mov var_26C, eax
  loc_0048BA5A: jmp 0048BA66h
  loc_0048BA5C: mov var_26C, 00000000h
  loc_0048BA66: mov var_124, 004DC18Ch
  loc_0048BA70: mov var_12C, 00004008h
  loc_0048BA7A: lea edx, var_12C
  loc_0048BA80: push edx
  loc_0048BA81: mov eax, arg_C
  loc_0048BA84: push eax
  loc_0048BA85: call 0048D1E0h
  loc_0048BA8A: mov var_74, eax
  loc_0048BA8D: mov var_7C, 00000008h
  loc_0048BA94: mov var_134, 0041CB64h ; "ULTIMO"
  loc_0048BA9E: mov var_13C, 00000008h
  loc_0048BAA8: lea ecx, var_6C
  loc_0048BAAB: push ecx
  loc_0048BAAC: lea edx, var_7C
  loc_0048BAAF: push edx
  loc_0048BAB0: lea eax, var_8C
  loc_0048BAB6: push eax
  loc_0048BAB7: call [0040126Ch] ; __vbaVarCat
  loc_0048BABD: mov ecx, eax
  loc_0048BABF: mov eax, 00000010h
  loc_0048BAC4: call 0040C690h ; __vbaChkstk
  loc_0048BAC9: mov edx, esp
  loc_0048BACB: mov eax, [ecx]
  loc_0048BACD: mov [edx], eax
  loc_0048BACF: mov eax, [ecx+00000004h]
  loc_0048BAD2: mov [edx+00000004h], eax
  loc_0048BAD5: mov eax, [ecx+00000008h]
  loc_0048BAD8: mov [edx+00000008h], eax
  loc_0048BADB: mov ecx, [ecx+0000000Ch]
  loc_0048BADE: mov [edx+0000000Ch], ecx
  loc_0048BAE1: mov eax, 00000010h
  loc_0048BAE6: call 0040C690h ; __vbaChkstk
  loc_0048BAEB: mov edx, esp
  loc_0048BAED: mov eax, var_13C
  loc_0048BAF3: mov [edx], eax
  loc_0048BAF5: mov ecx, var_138
  loc_0048BAFB: mov [edx+00000004h], ecx
  loc_0048BAFE: mov eax, var_134
  loc_0048BB04: mov [edx+00000008h], eax
  loc_0048BB07: mov ecx, var_130
  loc_0048BB0D: mov [edx+0000000Ch], ecx
  loc_0048BB10: mov edx, var_19C
  loc_0048BB16: mov eax, [edx]
  loc_0048BB18: mov ecx, var_19C
  loc_0048BB1E: push ecx
  loc_0048BB1F: call [eax+00000100h]
  loc_0048BB25: fnclex
  loc_0048BB27: mov var_190, eax
  loc_0048BB2D: cmp var_190, 00000000h
  loc_0048BB34: jge 0048BB5Ch
  loc_0048BB36: push 00000100h
  loc_0048BB3B: push 00419CCCh
  loc_0048BB40: mov edx, var_19C
  loc_0048BB46: push edx
  loc_0048BB47: mov eax, var_190
  loc_0048BB4D: push eax
  loc_0048BB4E: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048BB54: mov var_270, eax
  loc_0048BB5A: jmp 0048BB66h
  loc_0048BB5C: mov var_270, 00000000h
  loc_0048BB66: lea ecx, var_54
  loc_0048BB69: push ecx
  loc_0048BB6A: lea edx, var_50
  loc_0048BB6D: push edx
  loc_0048BB6E: push 00000002h
  loc_0048BB70: call [00401058h] ; __vbaFreeObjList
  loc_0048BB76: add esp, 0000000Ch
  loc_0048BB79: lea eax, var_8C
  loc_0048BB7F: push eax
  loc_0048BB80: lea ecx, var_7C
  loc_0048BB83: push ecx
  loc_0048BB84: lea edx, var_6C
  loc_0048BB87: push edx
  loc_0048BB88: push 00000003h
  loc_0048BB8A: call [0040104Ch] ; __vbaFreeVarList
  loc_0048BB90: add esp, 00000010h
  loc_0048BB93: mov var_4, 0000004Ah
  loc_0048BB9A: mov eax, arg_10
  loc_0048BB9D: mov var_124, eax
  loc_0048BBA3: mov var_12C, 00004007h
  loc_0048BBAD: lea ecx, var_12C
  loc_0048BBB3: push ecx
  loc_0048BBB4: lea edx, var_6C
  loc_0048BBB7: push edx
  loc_0048BBB8: call [00401380h] ; rtcGetMonthOfYear
  loc_0048BBBE: mov var_170, 0002h
  loc_0048BBC7: lea eax, var_170
  loc_0048BBCD: push eax
  loc_0048BBCE: lea ecx, var_6C
  loc_0048BBD1: push ecx
  loc_0048BBD2: lea edx, var_7C
  loc_0048BBD5: push edx
  loc_0048BBD6: call 0048F4B0h
  loc_0048BBDB: lea eax, var_50
  loc_0048BBDE: push eax
  loc_0048BBDF: mov ecx, var_19C
  loc_0048BBE5: mov edx, [ecx]
  loc_0048BBE7: mov eax, var_19C
  loc_0048BBED: push eax
  loc_0048BBEE: call [edx+00000054h]
  loc_0048BBF1: fnclex
  loc_0048BBF3: mov var_17C, eax
  loc_0048BBF9: cmp var_17C, 00000000h
  loc_0048BC00: jge 0048BC25h
  loc_0048BC02: push 00000054h
  loc_0048BC04: push 00419CCCh
  loc_0048BC09: mov ecx, var_19C
  loc_0048BC0F: push ecx
  loc_0048BC10: mov edx, var_17C
  loc_0048BC16: push edx
  loc_0048BC17: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048BC1D: mov var_274, eax
  loc_0048BC23: jmp 0048BC2Fh
  loc_0048BC25: mov var_274, 00000000h
  loc_0048BC2F: mov eax, var_50
  loc_0048BC32: mov var_180, eax
  loc_0048BC38: mov var_114, 0041CB64h ; "ULTIMO"
  loc_0048BC42: mov var_11C, 00000008h
  loc_0048BC4C: lea ecx, var_54
  loc_0048BC4F: push ecx
  loc_0048BC50: mov eax, 00000010h
  loc_0048BC55: call 0040C690h ; __vbaChkstk
  loc_0048BC5A: mov edx, esp
  loc_0048BC5C: mov eax, var_11C
  loc_0048BC62: mov [edx], eax
  loc_0048BC64: mov ecx, var_118
  loc_0048BC6A: mov [edx+00000004h], ecx
  loc_0048BC6D: mov eax, var_114
  loc_0048BC73: mov [edx+00000008h], eax
  loc_0048BC76: mov ecx, var_110
  loc_0048BC7C: mov [edx+0000000Ch], ecx
  loc_0048BC7F: mov edx, var_180
  loc_0048BC85: mov eax, [edx]
  loc_0048BC87: mov ecx, var_180
  loc_0048BC8D: push ecx
  loc_0048BC8E: call [eax+00000028h]
  loc_0048BC91: fnclex
  loc_0048BC93: mov var_184, eax
  loc_0048BC99: cmp var_184, 00000000h
  loc_0048BCA0: jge 0048BCC5h
  loc_0048BCA2: push 00000028h
  loc_0048BCA4: push 00419D9Ch
  loc_0048BCA9: mov edx, var_180
  loc_0048BCAF: push edx
  loc_0048BCB0: mov eax, var_184
  loc_0048BCB6: push eax
  loc_0048BCB7: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048BCBD: mov var_278, eax
  loc_0048BCC3: jmp 0048BCCFh
  loc_0048BCC5: mov var_278, 00000000h
  loc_0048BCCF: mov ecx, var_54
  loc_0048BCD2: mov var_188, ecx
  loc_0048BCD8: lea edx, var_8C
  loc_0048BCDE: push edx
  loc_0048BCDF: mov eax, var_188
  loc_0048BCE5: mov ecx, [eax]
  loc_0048BCE7: mov edx, var_188
  loc_0048BCED: push edx
  loc_0048BCEE: call [ecx+00000034h]
  loc_0048BCF1: fnclex
  loc_0048BCF3: mov var_18C, eax
  loc_0048BCF9: cmp var_18C, 00000000h
  loc_0048BD00: jge 0048BD25h
  loc_0048BD02: push 00000034h
  loc_0048BD04: push 00419CDCh
  loc_0048BD09: mov eax, var_188
  loc_0048BD0F: push eax
  loc_0048BD10: mov ecx, var_18C
  loc_0048BD16: push ecx
  loc_0048BD17: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048BD1D: mov var_27C, eax
  loc_0048BD23: jmp 0048BD2Fh
  loc_0048BD25: mov var_27C, 00000000h
  loc_0048BD2F: mov var_134, 004DC18Ch
  loc_0048BD39: mov var_13C, 00004008h
  loc_0048BD43: lea edx, var_7C
  loc_0048BD46: push edx
  loc_0048BD47: call [00401040h] ; __vbaStrVarMove
  loc_0048BD4D: mov edx, eax
  loc_0048BD4F: lea ecx, var_34
  loc_0048BD52: call [00401358h] ; __vbaStrMove
  loc_0048BD58: lea eax, var_13C
  loc_0048BD5E: push eax
  loc_0048BD5F: lea ecx, var_34
  loc_0048BD62: push ecx
  loc_0048BD63: call 0048D1E0h
  loc_0048BD68: mov var_94, eax
  loc_0048BD6E: mov var_9C, 00000008h
  loc_0048BD78: mov var_144, 0041CB64h ; "ULTIMO"
  loc_0048BD82: mov var_14C, 00000008h
  loc_0048BD8C: lea edx, var_8C
  loc_0048BD92: push edx
  loc_0048BD93: lea eax, var_9C
  loc_0048BD99: push eax
  loc_0048BD9A: lea ecx, var_AC
  loc_0048BDA0: push ecx
  loc_0048BDA1: call [0040126Ch] ; __vbaVarCat
  loc_0048BDA7: mov edx, eax
  loc_0048BDA9: mov eax, 00000010h
  loc_0048BDAE: call 0040C690h ; __vbaChkstk
  loc_0048BDB3: mov eax, esp
  loc_0048BDB5: mov ecx, [edx]
  loc_0048BDB7: mov [eax], ecx
  loc_0048BDB9: mov ecx, [edx+00000004h]
  loc_0048BDBC: mov [eax+00000004h], ecx
  loc_0048BDBF: mov ecx, [edx+00000008h]
  loc_0048BDC2: mov [eax+00000008h], ecx
  loc_0048BDC5: mov edx, [edx+0000000Ch]
  loc_0048BDC8: mov [eax+0000000Ch], edx
  loc_0048BDCB: mov eax, 00000010h
  loc_0048BDD0: call 0040C690h ; __vbaChkstk
  loc_0048BDD5: mov eax, esp
  loc_0048BDD7: mov ecx, var_14C
  loc_0048BDDD: mov [eax], ecx
  loc_0048BDDF: mov edx, var_148
  loc_0048BDE5: mov [eax+00000004h], edx
  loc_0048BDE8: mov ecx, var_144
  loc_0048BDEE: mov [eax+00000008h], ecx
  loc_0048BDF1: mov edx, var_140
  loc_0048BDF7: mov [eax+0000000Ch], edx
  loc_0048BDFA: mov eax, var_19C
  loc_0048BE00: mov ecx, [eax]
  loc_0048BE02: mov edx, var_19C
  loc_0048BE08: push edx
  loc_0048BE09: call [ecx+00000100h]
  loc_0048BE0F: fnclex
  loc_0048BE11: mov var_190, eax
  loc_0048BE17: cmp var_190, 00000000h
  loc_0048BE1E: jge 0048BE46h
  loc_0048BE20: push 00000100h
  loc_0048BE25: push 00419CCCh
  loc_0048BE2A: mov eax, var_19C
  loc_0048BE30: push eax
  loc_0048BE31: mov ecx, var_190
  loc_0048BE37: push ecx
  loc_0048BE38: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048BE3E: mov var_280, eax
  loc_0048BE44: jmp 0048BE50h
  loc_0048BE46: mov var_280, 00000000h
  loc_0048BE50: lea ecx, var_34
  loc_0048BE53: call [004013A8h] ; __vbaFreeStr
  loc_0048BE59: lea edx, var_54
  loc_0048BE5C: push edx
  loc_0048BE5D: lea eax, var_50
  loc_0048BE60: push eax
  loc_0048BE61: push 00000002h
  loc_0048BE63: call [00401058h] ; __vbaFreeObjList
  loc_0048BE69: add esp, 0000000Ch
  loc_0048BE6C: lea ecx, var_AC
  loc_0048BE72: push ecx
  loc_0048BE73: lea edx, var_9C
  loc_0048BE79: push edx
  loc_0048BE7A: lea eax, var_8C
  loc_0048BE80: push eax
  loc_0048BE81: lea ecx, var_7C
  loc_0048BE84: push ecx
  loc_0048BE85: lea edx, var_6C
  loc_0048BE88: push edx
  loc_0048BE89: push 00000005h
  loc_0048BE8B: call [0040104Ch] ; __vbaFreeVarList
  loc_0048BE91: add esp, 00000018h
  loc_0048BE94: mov var_4, 0000004Ch
  loc_0048BE9B: mov eax, arg_10
  loc_0048BE9E: mov var_124, eax
  loc_0048BEA4: mov var_12C, 00004007h
  loc_0048BEAE: push 00000002h
  loc_0048BEB0: lea ecx, var_12C
  loc_0048BEB6: push ecx
  loc_0048BEB7: lea edx, var_6C
  loc_0048BEBA: push edx
  loc_0048BEBB: call [00401364h] ; rtcRightCharVar
  loc_0048BEC1: mov var_170, 0002h
  loc_0048BECA: lea eax, var_170
  loc_0048BED0: push eax
  loc_0048BED1: lea ecx, var_6C
  loc_0048BED4: push ecx
  loc_0048BED5: lea edx, var_7C
  loc_0048BED8: push edx
  loc_0048BED9: call 0048F4B0h
  loc_0048BEDE: lea eax, var_50
  loc_0048BEE1: push eax
  loc_0048BEE2: mov ecx, var_19C
  loc_0048BEE8: mov edx, [ecx]
  loc_0048BEEA: mov eax, var_19C
  loc_0048BEF0: push eax
  loc_0048BEF1: call [edx+00000054h]
  loc_0048BEF4: fnclex
  loc_0048BEF6: mov var_17C, eax
  loc_0048BEFC: cmp var_17C, 00000000h
  loc_0048BF03: jge 0048BF28h
  loc_0048BF05: push 00000054h
  loc_0048BF07: push 00419CCCh
  loc_0048BF0C: mov ecx, var_19C
  loc_0048BF12: push ecx
  loc_0048BF13: mov edx, var_17C
  loc_0048BF19: push edx
  loc_0048BF1A: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048BF20: mov var_284, eax
  loc_0048BF26: jmp 0048BF32h
  loc_0048BF28: mov var_284, 00000000h
  loc_0048BF32: mov eax, var_50
  loc_0048BF35: mov var_180, eax
  loc_0048BF3B: mov var_114, 0041CB64h ; "ULTIMO"
  loc_0048BF45: mov var_11C, 00000008h
  loc_0048BF4F: lea ecx, var_54
  loc_0048BF52: push ecx
  loc_0048BF53: mov eax, 00000010h
  loc_0048BF58: call 0040C690h ; __vbaChkstk
  loc_0048BF5D: mov edx, esp
  loc_0048BF5F: mov eax, var_11C
  loc_0048BF65: mov [edx], eax
  loc_0048BF67: mov ecx, var_118
  loc_0048BF6D: mov [edx+00000004h], ecx
  loc_0048BF70: mov eax, var_114
  loc_0048BF76: mov [edx+00000008h], eax
  loc_0048BF79: mov ecx, var_110
  loc_0048BF7F: mov [edx+0000000Ch], ecx
  loc_0048BF82: mov edx, var_180
  loc_0048BF88: mov eax, [edx]
  loc_0048BF8A: mov ecx, var_180
  loc_0048BF90: push ecx
  loc_0048BF91: call [eax+00000028h]
  loc_0048BF94: fnclex
  loc_0048BF96: mov var_184, eax
  loc_0048BF9C: cmp var_184, 00000000h
  loc_0048BFA3: jge 0048BFC8h
  loc_0048BFA5: push 00000028h
  loc_0048BFA7: push 00419D9Ch
  loc_0048BFAC: mov edx, var_180
  loc_0048BFB2: push edx
  loc_0048BFB3: mov eax, var_184
  loc_0048BFB9: push eax
  loc_0048BFBA: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048BFC0: mov var_288, eax
  loc_0048BFC6: jmp 0048BFD2h
  loc_0048BFC8: mov var_288, 00000000h
  loc_0048BFD2: mov ecx, var_54
  loc_0048BFD5: mov var_188, ecx
  loc_0048BFDB: lea edx, var_8C
  loc_0048BFE1: push edx
  loc_0048BFE2: mov eax, var_188
  loc_0048BFE8: mov ecx, [eax]
  loc_0048BFEA: mov edx, var_188
  loc_0048BFF0: push edx
  loc_0048BFF1: call [ecx+00000034h]
  loc_0048BFF4: fnclex
  loc_0048BFF6: mov var_18C, eax
  loc_0048BFFC: cmp var_18C, 00000000h
  loc_0048C003: jge 0048C028h
  loc_0048C005: push 00000034h
  loc_0048C007: push 00419CDCh
  loc_0048C00C: mov eax, var_188
  loc_0048C012: push eax
  loc_0048C013: mov ecx, var_18C
  loc_0048C019: push ecx
  loc_0048C01A: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048C020: mov var_28C, eax
  loc_0048C026: jmp 0048C032h
  loc_0048C028: mov var_28C, 00000000h
  loc_0048C032: mov var_134, 004DC18Ch
  loc_0048C03C: mov var_13C, 00004008h
  loc_0048C046: lea edx, var_7C
  loc_0048C049: push edx
  loc_0048C04A: call [00401040h] ; __vbaStrVarMove
  loc_0048C050: mov edx, eax
  loc_0048C052: lea ecx, var_34
  loc_0048C055: call [00401358h] ; __vbaStrMove
  loc_0048C05B: lea eax, var_13C
  loc_0048C061: push eax
  loc_0048C062: lea ecx, var_34
  loc_0048C065: push ecx
  loc_0048C066: call 0048D1E0h
  loc_0048C06B: mov var_94, eax
  loc_0048C071: mov var_9C, 00000008h
  loc_0048C07B: mov var_144, 0041CB64h ; "ULTIMO"
  loc_0048C085: mov var_14C, 00000008h
  loc_0048C08F: lea edx, var_8C
  loc_0048C095: push edx
  loc_0048C096: lea eax, var_9C
  loc_0048C09C: push eax
  loc_0048C09D: lea ecx, var_AC
  loc_0048C0A3: push ecx
  loc_0048C0A4: call [0040126Ch] ; __vbaVarCat
  loc_0048C0AA: mov edx, eax
  loc_0048C0AC: mov eax, 00000010h
  loc_0048C0B1: call 0040C690h ; __vbaChkstk
  loc_0048C0B6: mov eax, esp
  loc_0048C0B8: mov ecx, [edx]
  loc_0048C0BA: mov [eax], ecx
  loc_0048C0BC: mov ecx, [edx+00000004h]
  loc_0048C0BF: mov [eax+00000004h], ecx
  loc_0048C0C2: mov ecx, [edx+00000008h]
  loc_0048C0C5: mov [eax+00000008h], ecx
  loc_0048C0C8: mov edx, [edx+0000000Ch]
  loc_0048C0CB: mov [eax+0000000Ch], edx
  loc_0048C0CE: mov eax, 00000010h
  loc_0048C0D3: call 0040C690h ; __vbaChkstk
  loc_0048C0D8: mov eax, esp
  loc_0048C0DA: mov ecx, var_14C
  loc_0048C0E0: mov [eax], ecx
  loc_0048C0E2: mov edx, var_148
  loc_0048C0E8: mov [eax+00000004h], edx
  loc_0048C0EB: mov ecx, var_144
  loc_0048C0F1: mov [eax+00000008h], ecx
  loc_0048C0F4: mov edx, var_140
  loc_0048C0FA: mov [eax+0000000Ch], edx
  loc_0048C0FD: mov eax, var_19C
  loc_0048C103: mov ecx, [eax]
  loc_0048C105: mov edx, var_19C
  loc_0048C10B: push edx
  loc_0048C10C: call [ecx+00000100h]
  loc_0048C112: fnclex
  loc_0048C114: mov var_190, eax
  loc_0048C11A: cmp var_190, 00000000h
  loc_0048C121: jge 0048C149h
  loc_0048C123: push 00000100h
  loc_0048C128: push 00419CCCh
  loc_0048C12D: mov eax, var_19C
  loc_0048C133: push eax
  loc_0048C134: mov ecx, var_190
  loc_0048C13A: push ecx
  loc_0048C13B: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048C141: mov var_290, eax
  loc_0048C147: jmp 0048C153h
  loc_0048C149: mov var_290, 00000000h
  loc_0048C153: lea ecx, var_34
  loc_0048C156: call [004013A8h] ; __vbaFreeStr
  loc_0048C15C: lea edx, var_54
  loc_0048C15F: push edx
  loc_0048C160: lea eax, var_50
  loc_0048C163: push eax
  loc_0048C164: push 00000002h
  loc_0048C166: call [00401058h] ; __vbaFreeObjList
  loc_0048C16C: add esp, 0000000Ch
  loc_0048C16F: lea ecx, var_AC
  loc_0048C175: push ecx
  loc_0048C176: lea edx, var_9C
  loc_0048C17C: push edx
  loc_0048C17D: lea eax, var_8C
  loc_0048C183: push eax
  loc_0048C184: lea ecx, var_7C
  loc_0048C187: push ecx
  loc_0048C188: lea edx, var_6C
  loc_0048C18B: push edx
  loc_0048C18C: push 00000005h
  loc_0048C18E: call [0040104Ch] ; __vbaFreeVarList
  loc_0048C194: add esp, 00000018h
  loc_0048C197: mov var_4, 0000004Eh
  loc_0048C19E: mov var_124, 80020004h
  loc_0048C1A8: mov var_12C, 0000000Ah
  loc_0048C1B2: mov var_114, 80020004h
  loc_0048C1BC: mov var_11C, 0000000Ah
  loc_0048C1C6: mov eax, 00000010h
  loc_0048C1CB: call 0040C690h ; __vbaChkstk
  loc_0048C1D0: mov eax, esp
  loc_0048C1D2: mov ecx, var_12C
  loc_0048C1D8: mov [eax], ecx
  loc_0048C1DA: mov edx, var_128
  loc_0048C1E0: mov [eax+00000004h], edx
  loc_0048C1E3: mov ecx, var_124
  loc_0048C1E9: mov [eax+00000008h], ecx
  loc_0048C1EC: mov edx, var_120
  loc_0048C1F2: mov [eax+0000000Ch], edx
  loc_0048C1F5: mov eax, 00000010h
  loc_0048C1FA: call 0040C690h ; __vbaChkstk
  loc_0048C1FF: mov eax, esp
  loc_0048C201: mov ecx, var_11C
  loc_0048C207: mov [eax], ecx
  loc_0048C209: mov edx, var_118
  loc_0048C20F: mov [eax+00000004h], edx
  loc_0048C212: mov ecx, var_114
  loc_0048C218: mov [eax+00000008h], ecx
  loc_0048C21B: mov edx, var_110
  loc_0048C221: mov [eax+0000000Ch], edx
  loc_0048C224: mov eax, var_19C
  loc_0048C22A: mov ecx, [eax]
  loc_0048C22C: mov edx, var_19C
  loc_0048C232: push edx
  loc_0048C233: call [ecx+000000ACh]
  loc_0048C239: fnclex
  loc_0048C23B: mov var_17C, eax
  loc_0048C241: cmp var_17C, 00000000h
  loc_0048C248: jge 0048C270h
  loc_0048C24A: push 000000ACh
  loc_0048C24F: push 00419CCCh
  loc_0048C254: mov eax, var_19C
  loc_0048C25A: push eax
  loc_0048C25B: mov ecx, var_17C
  loc_0048C261: push ecx
  loc_0048C262: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048C268: mov var_294, eax
  loc_0048C26E: jmp 0048C27Ah
  loc_0048C270: mov var_294, 00000000h
  loc_0048C27A: mov var_4, 00000050h
  loc_0048C281: mov var_24, FFFFFFh
  loc_0048C287: jmp 0048CEC7h
  loc_0048C28C: mov var_4, 00000052h
  loc_0048C293: mov edx, arg_10
  loc_0048C296: mov var_114, edx
  loc_0048C29C: mov var_11C, 00004007h
  loc_0048C2A6: lea eax, var_11C
  loc_0048C2AC: push eax
  loc_0048C2AD: lea ecx, var_6C
  loc_0048C2B0: push ecx
  loc_0048C2B1: call [00401380h] ; rtcGetMonthOfYear
  loc_0048C2B7: lea edx, var_2C
  loc_0048C2BA: mov var_124, edx
  loc_0048C2C0: mov var_12C, 00004007h
  loc_0048C2CA: lea eax, var_12C
  loc_0048C2D0: push eax
  loc_0048C2D1: lea ecx, var_7C
  loc_0048C2D4: push ecx
  loc_0048C2D5: call [00401380h] ; rtcGetMonthOfYear
  loc_0048C2DB: mov edx, arg_10
  loc_0048C2DE: mov var_134, edx
  loc_0048C2E4: mov var_13C, 00004007h
  loc_0048C2EE: lea eax, var_13C
  loc_0048C2F4: push eax
  loc_0048C2F5: lea ecx, var_9C
  loc_0048C2FB: push ecx
  loc_0048C2FC: call [0040108Ch] ; rtcGetYear
  loc_0048C302: lea edx, var_2C
  loc_0048C305: mov var_144, edx
  loc_0048C30B: mov var_14C, 00004007h
  loc_0048C315: lea eax, var_14C
  loc_0048C31B: push eax
  loc_0048C31C: lea ecx, var_AC
  loc_0048C322: push ecx
  loc_0048C323: call [0040108Ch] ; rtcGetYear
  loc_0048C329: mov edx, arg_10
  loc_0048C32C: mov var_154, edx
  loc_0048C332: mov var_15C, 00004007h
  loc_0048C33C: lea eax, var_15C
  loc_0048C342: push eax
  loc_0048C343: lea ecx, var_DC
  loc_0048C349: push ecx
  loc_0048C34A: call [0040108Ch] ; rtcGetYear
  loc_0048C350: lea edx, var_2C
  loc_0048C353: mov var_164, edx
  loc_0048C359: mov var_16C, 00004007h
  loc_0048C363: lea eax, var_16C
  loc_0048C369: push eax
  loc_0048C36A: lea ecx, var_EC
  loc_0048C370: push ecx
  loc_0048C371: call [0040108Ch] ; rtcGetYear
  loc_0048C377: lea edx, var_6C
  loc_0048C37A: push edx
  loc_0048C37B: lea eax, var_7C
  loc_0048C37E: push eax
  loc_0048C37F: lea ecx, var_8C
  loc_0048C385: push ecx
  loc_0048C386: call [00401158h] ; __vbaVarCmpGt
  loc_0048C38C: push eax
  loc_0048C38D: lea edx, var_9C
  loc_0048C393: push edx
  loc_0048C394: lea eax, var_AC
  loc_0048C39A: push eax
  loc_0048C39B: lea ecx, var_BC
  loc_0048C3A1: push ecx
  loc_0048C3A2: call [004010C0h] ; __vbaVarCmpGe
  loc_0048C3A8: push eax
  loc_0048C3A9: lea edx, var_CC
  loc_0048C3AF: push edx
  loc_0048C3B0: call [00401204h] ; __vbaVarAnd
  loc_0048C3B6: push eax
  loc_0048C3B7: lea eax, var_DC
  loc_0048C3BD: push eax
  loc_0048C3BE: lea ecx, var_EC
  loc_0048C3C4: push ecx
  loc_0048C3C5: lea edx, var_FC
  loc_0048C3CB: push edx
  loc_0048C3CC: call [00401158h] ; __vbaVarCmpGt
  loc_0048C3D2: push eax
  loc_0048C3D3: lea eax, var_10C
  loc_0048C3D9: push eax
  loc_0048C3DA: call [004011B4h] ; __vbaVarOr
  loc_0048C3E0: push eax
  loc_0048C3E1: call [0040113Ch] ; __vbaBoolVarNull
  loc_0048C3E7: mov var_17C, ax
  loc_0048C3EE: lea ecx, var_EC
  loc_0048C3F4: push ecx
  loc_0048C3F5: lea edx, var_DC
  loc_0048C3FB: push edx
  loc_0048C3FC: lea eax, var_AC
  loc_0048C402: push eax
  loc_0048C403: lea ecx, var_9C
  loc_0048C409: push ecx
  loc_0048C40A: lea edx, var_7C
  loc_0048C40D: push edx
  loc_0048C40E: lea eax, var_6C
  loc_0048C411: push eax
  loc_0048C412: push 00000006h
  loc_0048C414: call [0040104Ch] ; __vbaFreeVarList
  loc_0048C41A: add esp, 0000001Ch
  loc_0048C41D: movsx ecx, var_17C
  loc_0048C424: test ecx, ecx
  loc_0048C426: jz 0048CEBAh
  loc_0048C42C: mov var_4, 00000054h
  loc_0048C433: lea edx, var_6C
  loc_0048C436: push edx
  loc_0048C437: call 0048D730h
  loc_0048C43C: lea ecx, var_6C
  loc_0048C43F: call [00401034h] ; __vbaFreeVar
  loc_0048C445: mov var_4, 00000056h
  loc_0048C44C: mov var_114, 004DC18Ch
  loc_0048C456: mov var_11C, 00004008h
  loc_0048C460: lea eax, var_11C
  loc_0048C466: push eax
  loc_0048C467: mov ecx, arg_8
  loc_0048C46A: push ecx
  loc_0048C46B: call 0048D1E0h
  loc_0048C470: mov var_64, eax
  loc_0048C473: mov var_6C, 00000008h
  loc_0048C47A: mov var_124, 0041CB64h ; "ULTIMO"
  loc_0048C484: mov var_12C, 00000008h
  loc_0048C48E: mov eax, 00000010h
  loc_0048C493: call 0040C690h ; __vbaChkstk
  loc_0048C498: mov edx, esp
  loc_0048C49A: mov eax, var_6C
  loc_0048C49D: mov [edx], eax
  loc_0048C49F: mov ecx, var_68
  loc_0048C4A2: mov [edx+00000004h], ecx
  loc_0048C4A5: mov eax, var_64
  loc_0048C4A8: mov [edx+00000008h], eax
  loc_0048C4AB: mov ecx, var_60
  loc_0048C4AE: mov [edx+0000000Ch], ecx
  loc_0048C4B1: mov eax, 00000010h
  loc_0048C4B6: call 0040C690h ; __vbaChkstk
  loc_0048C4BB: mov edx, esp
  loc_0048C4BD: mov eax, var_12C
  loc_0048C4C3: mov [edx], eax
  loc_0048C4C5: mov ecx, var_128
  loc_0048C4CB: mov [edx+00000004h], ecx
  loc_0048C4CE: mov eax, var_124
  loc_0048C4D4: mov [edx+00000008h], eax
  loc_0048C4D7: mov ecx, var_120
  loc_0048C4DD: mov [edx+0000000Ch], ecx
  loc_0048C4E0: mov edx, var_19C
  loc_0048C4E6: mov eax, [edx]
  loc_0048C4E8: mov ecx, var_19C
  loc_0048C4EE: push ecx
  loc_0048C4EF: call [eax+00000100h]
  loc_0048C4F5: fnclex
  loc_0048C4F7: mov var_17C, eax
  loc_0048C4FD: cmp var_17C, 00000000h
  loc_0048C504: jge 0048C52Ch
  loc_0048C506: push 00000100h
  loc_0048C50B: push 00419CCCh
  loc_0048C510: mov edx, var_19C
  loc_0048C516: push edx
  loc_0048C517: mov eax, var_17C
  loc_0048C51D: push eax
  loc_0048C51E: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048C524: mov var_298, eax
  loc_0048C52A: jmp 0048C536h
  loc_0048C52C: mov var_298, 00000000h
  loc_0048C536: lea ecx, var_6C
  loc_0048C539: call [00401034h] ; __vbaFreeVar
  loc_0048C53F: mov var_4, 00000058h
  loc_0048C546: lea ecx, var_50
  loc_0048C549: push ecx
  loc_0048C54A: mov edx, var_19C
  loc_0048C550: mov eax, [edx]
  loc_0048C552: mov ecx, var_19C
  loc_0048C558: push ecx
  loc_0048C559: call [eax+00000054h]
  loc_0048C55C: fnclex
  loc_0048C55E: mov var_17C, eax
  loc_0048C564: cmp var_17C, 00000000h
  loc_0048C56B: jge 0048C590h
  loc_0048C56D: push 00000054h
  loc_0048C56F: push 00419CCCh
  loc_0048C574: mov edx, var_19C
  loc_0048C57A: push edx
  loc_0048C57B: mov eax, var_17C
  loc_0048C581: push eax
  loc_0048C582: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048C588: mov var_29C, eax
  loc_0048C58E: jmp 0048C59Ah
  loc_0048C590: mov var_29C, 00000000h
  loc_0048C59A: mov ecx, var_50
  loc_0048C59D: mov var_180, ecx
  loc_0048C5A3: mov var_114, 0041CB64h ; "ULTIMO"
  loc_0048C5AD: mov var_11C, 00000008h
  loc_0048C5B7: lea edx, var_54
  loc_0048C5BA: push edx
  loc_0048C5BB: mov eax, 00000010h
  loc_0048C5C0: call 0040C690h ; __vbaChkstk
  loc_0048C5C5: mov eax, esp
  loc_0048C5C7: mov ecx, var_11C
  loc_0048C5CD: mov [eax], ecx
  loc_0048C5CF: mov edx, var_118
  loc_0048C5D5: mov [eax+00000004h], edx
  loc_0048C5D8: mov ecx, var_114
  loc_0048C5DE: mov [eax+00000008h], ecx
  loc_0048C5E1: mov edx, var_110
  loc_0048C5E7: mov [eax+0000000Ch], edx
  loc_0048C5EA: mov eax, var_180
  loc_0048C5F0: mov ecx, [eax]
  loc_0048C5F2: mov edx, var_180
  loc_0048C5F8: push edx
  loc_0048C5F9: call [ecx+00000028h]
  loc_0048C5FC: fnclex
  loc_0048C5FE: mov var_184, eax
  loc_0048C604: cmp var_184, 00000000h
  loc_0048C60B: jge 0048C630h
  loc_0048C60D: push 00000028h
  loc_0048C60F: push 00419D9Ch
  loc_0048C614: mov eax, var_180
  loc_0048C61A: push eax
  loc_0048C61B: mov ecx, var_184
  loc_0048C621: push ecx
  loc_0048C622: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048C628: mov var_2A0, eax
  loc_0048C62E: jmp 0048C63Ah
  loc_0048C630: mov var_2A0, 00000000h
  loc_0048C63A: mov edx, var_54
  loc_0048C63D: mov var_188, edx
  loc_0048C643: lea eax, var_6C
  loc_0048C646: push eax
  loc_0048C647: mov ecx, var_188
  loc_0048C64D: mov edx, [ecx]
  loc_0048C64F: mov eax, var_188
  loc_0048C655: push eax
  loc_0048C656: call [edx+00000034h]
  loc_0048C659: fnclex
  loc_0048C65B: mov var_18C, eax
  loc_0048C661: cmp var_18C, 00000000h
  loc_0048C668: jge 0048C68Dh
  loc_0048C66A: push 00000034h
  loc_0048C66C: push 00419CDCh
  loc_0048C671: mov ecx, var_188
  loc_0048C677: push ecx
  loc_0048C678: mov edx, var_18C
  loc_0048C67E: push edx
  loc_0048C67F: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048C685: mov var_2A4, eax
  loc_0048C68B: jmp 0048C697h
  loc_0048C68D: mov var_2A4, 00000000h
  loc_0048C697: mov var_124, 004DC18Ch
  loc_0048C6A1: mov var_12C, 00004008h
  loc_0048C6AB: lea eax, var_12C
  loc_0048C6B1: push eax
  loc_0048C6B2: mov ecx, arg_C
  loc_0048C6B5: push ecx
  loc_0048C6B6: call 0048D1E0h
  loc_0048C6BB: mov var_74, eax
  loc_0048C6BE: mov var_7C, 00000008h
  loc_0048C6C5: mov var_134, 0041CB64h ; "ULTIMO"
  loc_0048C6CF: mov var_13C, 00000008h
  loc_0048C6D9: lea edx, var_6C
  loc_0048C6DC: push edx
  loc_0048C6DD: lea eax, var_7C
  loc_0048C6E0: push eax
  loc_0048C6E1: lea ecx, var_8C
  loc_0048C6E7: push ecx
  loc_0048C6E8: call [0040126Ch] ; __vbaVarCat
  loc_0048C6EE: mov edx, eax
  loc_0048C6F0: mov eax, 00000010h
  loc_0048C6F5: call 0040C690h ; __vbaChkstk
  loc_0048C6FA: mov eax, esp
  loc_0048C6FC: mov ecx, [edx]
  loc_0048C6FE: mov [eax], ecx
  loc_0048C700: mov ecx, [edx+00000004h]
  loc_0048C703: mov [eax+00000004h], ecx
  loc_0048C706: mov ecx, [edx+00000008h]
  loc_0048C709: mov [eax+00000008h], ecx
  loc_0048C70C: mov edx, [edx+0000000Ch]
  loc_0048C70F: mov [eax+0000000Ch], edx
  loc_0048C712: mov eax, 00000010h
  loc_0048C717: call 0040C690h ; __vbaChkstk
  loc_0048C71C: mov eax, esp
  loc_0048C71E: mov ecx, var_13C
  loc_0048C724: mov [eax], ecx
  loc_0048C726: mov edx, var_138
  loc_0048C72C: mov [eax+00000004h], edx
  loc_0048C72F: mov ecx, var_134
  loc_0048C735: mov [eax+00000008h], ecx
  loc_0048C738: mov edx, var_130
  loc_0048C73E: mov [eax+0000000Ch], edx
  loc_0048C741: mov eax, var_19C
  loc_0048C747: mov ecx, [eax]
  loc_0048C749: mov edx, var_19C
  loc_0048C74F: push edx
  loc_0048C750: call [ecx+00000100h]
  loc_0048C756: fnclex
  loc_0048C758: mov var_190, eax
  loc_0048C75E: cmp var_190, 00000000h
  loc_0048C765: jge 0048C78Dh
  loc_0048C767: push 00000100h
  loc_0048C76C: push 00419CCCh
  loc_0048C771: mov eax, var_19C
  loc_0048C777: push eax
  loc_0048C778: mov ecx, var_190
  loc_0048C77E: push ecx
  loc_0048C77F: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048C785: mov var_2A8, eax
  loc_0048C78B: jmp 0048C797h
  loc_0048C78D: mov var_2A8, 00000000h
  loc_0048C797: lea edx, var_54
  loc_0048C79A: push edx
  loc_0048C79B: lea eax, var_50
  loc_0048C79E: push eax
  loc_0048C79F: push 00000002h
  loc_0048C7A1: call [00401058h] ; __vbaFreeObjList
  loc_0048C7A7: add esp, 0000000Ch
  loc_0048C7AA: lea ecx, var_8C
  loc_0048C7B0: push ecx
  loc_0048C7B1: lea edx, var_7C
  loc_0048C7B4: push edx
  loc_0048C7B5: lea eax, var_6C
  loc_0048C7B8: push eax
  loc_0048C7B9: push 00000003h
  loc_0048C7BB: call [0040104Ch] ; __vbaFreeVarList
  loc_0048C7C1: add esp, 00000010h
  loc_0048C7C4: mov var_4, 0000005Ah
  loc_0048C7CB: mov ecx, arg_10
  loc_0048C7CE: mov var_124, ecx
  loc_0048C7D4: mov var_12C, 00004007h
  loc_0048C7DE: lea edx, var_12C
  loc_0048C7E4: push edx
  loc_0048C7E5: lea eax, var_6C
  loc_0048C7E8: push eax
  loc_0048C7E9: call [00401380h] ; rtcGetMonthOfYear
  loc_0048C7EF: mov var_170, 0002h
  loc_0048C7F8: lea ecx, var_170
  loc_0048C7FE: push ecx
  loc_0048C7FF: lea edx, var_6C
  loc_0048C802: push edx
  loc_0048C803: lea eax, var_7C
  loc_0048C806: push eax
  loc_0048C807: call 0048F4B0h
  loc_0048C80C: lea ecx, var_50
  loc_0048C80F: push ecx
  loc_0048C810: mov edx, var_19C
  loc_0048C816: mov eax, [edx]
  loc_0048C818: mov ecx, var_19C
  loc_0048C81E: push ecx
  loc_0048C81F: call [eax+00000054h]
  loc_0048C822: fnclex
  loc_0048C824: mov var_17C, eax
  loc_0048C82A: cmp var_17C, 00000000h
  loc_0048C831: jge 0048C856h
  loc_0048C833: push 00000054h
  loc_0048C835: push 00419CCCh
  loc_0048C83A: mov edx, var_19C
  loc_0048C840: push edx
  loc_0048C841: mov eax, var_17C
  loc_0048C847: push eax
  loc_0048C848: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048C84E: mov var_2AC, eax
  loc_0048C854: jmp 0048C860h
  loc_0048C856: mov var_2AC, 00000000h
  loc_0048C860: mov ecx, var_50
  loc_0048C863: mov var_180, ecx
  loc_0048C869: mov var_114, 0041CB64h ; "ULTIMO"
  loc_0048C873: mov var_11C, 00000008h
  loc_0048C87D: lea edx, var_54
  loc_0048C880: push edx
  loc_0048C881: mov eax, 00000010h
  loc_0048C886: call 0040C690h ; __vbaChkstk
  loc_0048C88B: mov eax, esp
  loc_0048C88D: mov ecx, var_11C
  loc_0048C893: mov [eax], ecx
  loc_0048C895: mov edx, var_118
  loc_0048C89B: mov [eax+00000004h], edx
  loc_0048C89E: mov ecx, var_114
  loc_0048C8A4: mov [eax+00000008h], ecx
  loc_0048C8A7: mov edx, var_110
  loc_0048C8AD: mov [eax+0000000Ch], edx
  loc_0048C8B0: mov eax, var_180
  loc_0048C8B6: mov ecx, [eax]
  loc_0048C8B8: mov edx, var_180
  loc_0048C8BE: push edx
  loc_0048C8BF: call [ecx+00000028h]
  loc_0048C8C2: fnclex
  loc_0048C8C4: mov var_184, eax
  loc_0048C8CA: cmp var_184, 00000000h
  loc_0048C8D1: jge 0048C8F6h
  loc_0048C8D3: push 00000028h
  loc_0048C8D5: push 00419D9Ch
  loc_0048C8DA: mov eax, var_180
  loc_0048C8E0: push eax
  loc_0048C8E1: mov ecx, var_184
  loc_0048C8E7: push ecx
  loc_0048C8E8: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048C8EE: mov var_2B0, eax
  loc_0048C8F4: jmp 0048C900h
  loc_0048C8F6: mov var_2B0, 00000000h
  loc_0048C900: mov edx, var_54
  loc_0048C903: mov var_188, edx
  loc_0048C909: lea eax, var_8C
  loc_0048C90F: push eax
  loc_0048C910: mov ecx, var_188
  loc_0048C916: mov edx, [ecx]
  loc_0048C918: mov eax, var_188
  loc_0048C91E: push eax
  loc_0048C91F: call [edx+00000034h]
  loc_0048C922: fnclex
  loc_0048C924: mov var_18C, eax
  loc_0048C92A: cmp var_18C, 00000000h
  loc_0048C931: jge 0048C956h
  loc_0048C933: push 00000034h
  loc_0048C935: push 00419CDCh
  loc_0048C93A: mov ecx, var_188
  loc_0048C940: push ecx
  loc_0048C941: mov edx, var_18C
  loc_0048C947: push edx
  loc_0048C948: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048C94E: mov var_2B4, eax
  loc_0048C954: jmp 0048C960h
  loc_0048C956: mov var_2B4, 00000000h
  loc_0048C960: mov var_134, 004DC18Ch
  loc_0048C96A: mov var_13C, 00004008h
  loc_0048C974: lea eax, var_7C
  loc_0048C977: push eax
  loc_0048C978: call [00401040h] ; __vbaStrVarMove
  loc_0048C97E: mov edx, eax
  loc_0048C980: lea ecx, var_34
  loc_0048C983: call [00401358h] ; __vbaStrMove
  loc_0048C989: lea ecx, var_13C
  loc_0048C98F: push ecx
  loc_0048C990: lea edx, var_34
  loc_0048C993: push edx
  loc_0048C994: call 0048D1E0h
  loc_0048C999: mov var_94, eax
  loc_0048C99F: mov var_9C, 00000008h
  loc_0048C9A9: mov var_144, 0041CB64h ; "ULTIMO"
  loc_0048C9B3: mov var_14C, 00000008h
  loc_0048C9BD: lea eax, var_8C
  loc_0048C9C3: push eax
  loc_0048C9C4: lea ecx, var_9C
  loc_0048C9CA: push ecx
  loc_0048C9CB: lea edx, var_AC
  loc_0048C9D1: push edx
  loc_0048C9D2: call [0040126Ch] ; __vbaVarCat
  loc_0048C9D8: mov ecx, eax
  loc_0048C9DA: mov eax, 00000010h
  loc_0048C9DF: call 0040C690h ; __vbaChkstk
  loc_0048C9E4: mov edx, esp
  loc_0048C9E6: mov eax, [ecx]
  loc_0048C9E8: mov [edx], eax
  loc_0048C9EA: mov eax, [ecx+00000004h]
  loc_0048C9ED: mov [edx+00000004h], eax
  loc_0048C9F0: mov eax, [ecx+00000008h]
  loc_0048C9F3: mov [edx+00000008h], eax
  loc_0048C9F6: mov ecx, [ecx+0000000Ch]
  loc_0048C9F9: mov [edx+0000000Ch], ecx
  loc_0048C9FC: mov eax, 00000010h
  loc_0048CA01: call 0040C690h ; __vbaChkstk
  loc_0048CA06: mov edx, esp
  loc_0048CA08: mov eax, var_14C
  loc_0048CA0E: mov [edx], eax
  loc_0048CA10: mov ecx, var_148
  loc_0048CA16: mov [edx+00000004h], ecx
  loc_0048CA19: mov eax, var_144
  loc_0048CA1F: mov [edx+00000008h], eax
  loc_0048CA22: mov ecx, var_140
  loc_0048CA28: mov [edx+0000000Ch], ecx
  loc_0048CA2B: mov edx, var_19C
  loc_0048CA31: mov eax, [edx]
  loc_0048CA33: mov ecx, var_19C
  loc_0048CA39: push ecx
  loc_0048CA3A: call [eax+00000100h]
  loc_0048CA40: fnclex
  loc_0048CA42: mov var_190, eax
  loc_0048CA48: cmp var_190, 00000000h
  loc_0048CA4F: jge 0048CA77h
  loc_0048CA51: push 00000100h
  loc_0048CA56: push 00419CCCh
  loc_0048CA5B: mov edx, var_19C
  loc_0048CA61: push edx
  loc_0048CA62: mov eax, var_190
  loc_0048CA68: push eax
  loc_0048CA69: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048CA6F: mov var_2B8, eax
  loc_0048CA75: jmp 0048CA81h
  loc_0048CA77: mov var_2B8, 00000000h
  loc_0048CA81: lea ecx, var_34
  loc_0048CA84: call [004013A8h] ; __vbaFreeStr
  loc_0048CA8A: lea ecx, var_54
  loc_0048CA8D: push ecx
  loc_0048CA8E: lea edx, var_50
  loc_0048CA91: push edx
  loc_0048CA92: push 00000002h
  loc_0048CA94: call [00401058h] ; __vbaFreeObjList
  loc_0048CA9A: add esp, 0000000Ch
  loc_0048CA9D: lea eax, var_AC
  loc_0048CAA3: push eax
  loc_0048CAA4: lea ecx, var_9C
  loc_0048CAAA: push ecx
  loc_0048CAAB: lea edx, var_8C
  loc_0048CAB1: push edx
  loc_0048CAB2: lea eax, var_7C
  loc_0048CAB5: push eax
  loc_0048CAB6: lea ecx, var_6C
  loc_0048CAB9: push ecx
  loc_0048CABA: push 00000005h
  loc_0048CABC: call [0040104Ch] ; __vbaFreeVarList
  loc_0048CAC2: add esp, 00000018h
  loc_0048CAC5: mov var_4, 0000005Ch
  loc_0048CACC: mov edx, arg_10
  loc_0048CACF: mov var_124, edx
  loc_0048CAD5: mov var_12C, 00004007h
  loc_0048CADF: push 00000002h
  loc_0048CAE1: lea eax, var_12C
  loc_0048CAE7: push eax
  loc_0048CAE8: lea ecx, var_6C
  loc_0048CAEB: push ecx
  loc_0048CAEC: call [00401364h] ; rtcRightCharVar
  loc_0048CAF2: mov var_170, 0002h
  loc_0048CAFB: lea edx, var_170
  loc_0048CB01: push edx
  loc_0048CB02: lea eax, var_6C
  loc_0048CB05: push eax
  loc_0048CB06: lea ecx, var_7C
  loc_0048CB09: push ecx
  loc_0048CB0A: call 0048F4B0h
  loc_0048CB0F: lea edx, var_50
  loc_0048CB12: push edx
  loc_0048CB13: mov eax, var_19C
  loc_0048CB19: mov ecx, [eax]
  loc_0048CB1B: mov edx, var_19C
  loc_0048CB21: push edx
  loc_0048CB22: call [ecx+00000054h]
  loc_0048CB25: fnclex
  loc_0048CB27: mov var_17C, eax
  loc_0048CB2D: cmp var_17C, 00000000h
  loc_0048CB34: jge 0048CB59h
  loc_0048CB36: push 00000054h
  loc_0048CB38: push 00419CCCh
  loc_0048CB3D: mov eax, var_19C
  loc_0048CB43: push eax
  loc_0048CB44: mov ecx, var_17C
  loc_0048CB4A: push ecx
  loc_0048CB4B: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048CB51: mov var_2BC, eax
  loc_0048CB57: jmp 0048CB63h
  loc_0048CB59: mov var_2BC, 00000000h
  loc_0048CB63: mov edx, var_50
  loc_0048CB66: mov var_180, edx
  loc_0048CB6C: mov var_114, 0041CB64h ; "ULTIMO"
  loc_0048CB76: mov var_11C, 00000008h
  loc_0048CB80: lea eax, var_54
  loc_0048CB83: push eax
  loc_0048CB84: mov eax, 00000010h
  loc_0048CB89: call 0040C690h ; __vbaChkstk
  loc_0048CB8E: mov ecx, esp
  loc_0048CB90: mov edx, var_11C
  loc_0048CB96: mov [ecx], edx
  loc_0048CB98: mov eax, var_118
  loc_0048CB9E: mov [ecx+00000004h], eax
  loc_0048CBA1: mov edx, var_114
  loc_0048CBA7: mov [ecx+00000008h], edx
  loc_0048CBAA: mov eax, var_110
  loc_0048CBB0: mov [ecx+0000000Ch], eax
  loc_0048CBB3: mov ecx, var_180
  loc_0048CBB9: mov edx, [ecx]
  loc_0048CBBB: mov eax, var_180
  loc_0048CBC1: push eax
  loc_0048CBC2: call [edx+00000028h]
  loc_0048CBC5: fnclex
  loc_0048CBC7: mov var_184, eax
  loc_0048CBCD: cmp var_184, 00000000h
  loc_0048CBD4: jge 0048CBF9h
  loc_0048CBD6: push 00000028h
  loc_0048CBD8: push 00419D9Ch
  loc_0048CBDD: mov ecx, var_180
  loc_0048CBE3: push ecx
  loc_0048CBE4: mov edx, var_184
  loc_0048CBEA: push edx
  loc_0048CBEB: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048CBF1: mov var_2C0, eax
  loc_0048CBF7: jmp 0048CC03h
  loc_0048CBF9: mov var_2C0, 00000000h
  loc_0048CC03: mov eax, var_54
  loc_0048CC06: mov var_188, eax
  loc_0048CC0C: lea ecx, var_8C
  loc_0048CC12: push ecx
  loc_0048CC13: mov edx, var_188
  loc_0048CC19: mov eax, [edx]
  loc_0048CC1B: mov ecx, var_188
  loc_0048CC21: push ecx
  loc_0048CC22: call [eax+00000034h]
  loc_0048CC25: fnclex
  loc_0048CC27: mov var_18C, eax
  loc_0048CC2D: cmp var_18C, 00000000h
  loc_0048CC34: jge 0048CC59h
  loc_0048CC36: push 00000034h
  loc_0048CC38: push 00419CDCh
  loc_0048CC3D: mov edx, var_188
  loc_0048CC43: push edx
  loc_0048CC44: mov eax, var_18C
  loc_0048CC4A: push eax
  loc_0048CC4B: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048CC51: mov var_2C4, eax
  loc_0048CC57: jmp 0048CC63h
  loc_0048CC59: mov var_2C4, 00000000h
  loc_0048CC63: mov var_134, 004DC18Ch
  loc_0048CC6D: mov var_13C, 00004008h
  loc_0048CC77: lea ecx, var_7C
  loc_0048CC7A: push ecx
  loc_0048CC7B: call [00401040h] ; __vbaStrVarMove
  loc_0048CC81: mov edx, eax
  loc_0048CC83: lea ecx, var_34
  loc_0048CC86: call [00401358h] ; __vbaStrMove
  loc_0048CC8C: lea edx, var_13C
  loc_0048CC92: push edx
  loc_0048CC93: lea eax, var_34
  loc_0048CC96: push eax
  loc_0048CC97: call 0048D1E0h
  loc_0048CC9C: mov var_94, eax
  loc_0048CCA2: mov var_9C, 00000008h
  loc_0048CCAC: mov var_144, 0041CB64h ; "ULTIMO"
  loc_0048CCB6: mov var_14C, 00000008h
  loc_0048CCC0: lea ecx, var_8C
  loc_0048CCC6: push ecx
  loc_0048CCC7: lea edx, var_9C
  loc_0048CCCD: push edx
  loc_0048CCCE: lea eax, var_AC
  loc_0048CCD4: push eax
  loc_0048CCD5: call [0040126Ch] ; __vbaVarCat
  loc_0048CCDB: mov ecx, eax
  loc_0048CCDD: mov eax, 00000010h
  loc_0048CCE2: call 0040C690h ; __vbaChkstk
  loc_0048CCE7: mov edx, esp
  loc_0048CCE9: mov eax, [ecx]
  loc_0048CCEB: mov [edx], eax
  loc_0048CCED: mov eax, [ecx+00000004h]
  loc_0048CCF0: mov [edx+00000004h], eax
  loc_0048CCF3: mov eax, [ecx+00000008h]
  loc_0048CCF6: mov [edx+00000008h], eax
  loc_0048CCF9: mov ecx, [ecx+0000000Ch]
  loc_0048CCFC: mov [edx+0000000Ch], ecx
  loc_0048CCFF: mov eax, 00000010h
  loc_0048CD04: call 0040C690h ; __vbaChkstk
  loc_0048CD09: mov edx, esp
  loc_0048CD0B: mov eax, var_14C
  loc_0048CD11: mov [edx], eax
  loc_0048CD13: mov ecx, var_148
  loc_0048CD19: mov [edx+00000004h], ecx
  loc_0048CD1C: mov eax, var_144
  loc_0048CD22: mov [edx+00000008h], eax
  loc_0048CD25: mov ecx, var_140
  loc_0048CD2B: mov [edx+0000000Ch], ecx
  loc_0048CD2E: mov edx, var_19C
  loc_0048CD34: mov eax, [edx]
  loc_0048CD36: mov ecx, var_19C
  loc_0048CD3C: push ecx
  loc_0048CD3D: call [eax+00000100h]
  loc_0048CD43: fnclex
  loc_0048CD45: mov var_190, eax
  loc_0048CD4B: cmp var_190, 00000000h
  loc_0048CD52: jge 0048CD7Ah
  loc_0048CD54: push 00000100h
  loc_0048CD59: push 00419CCCh
  loc_0048CD5E: mov edx, var_19C
  loc_0048CD64: push edx
  loc_0048CD65: mov eax, var_190
  loc_0048CD6B: push eax
  loc_0048CD6C: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048CD72: mov var_2C8, eax
  loc_0048CD78: jmp 0048CD84h
  loc_0048CD7A: mov var_2C8, 00000000h
  loc_0048CD84: lea ecx, var_34
  loc_0048CD87: call [004013A8h] ; __vbaFreeStr
  loc_0048CD8D: lea ecx, var_54
  loc_0048CD90: push ecx
  loc_0048CD91: lea edx, var_50
  loc_0048CD94: push edx
  loc_0048CD95: push 00000002h
  loc_0048CD97: call [00401058h] ; __vbaFreeObjList
  loc_0048CD9D: add esp, 0000000Ch
  loc_0048CDA0: lea eax, var_AC
  loc_0048CDA6: push eax
  loc_0048CDA7: lea ecx, var_9C
  loc_0048CDAD: push ecx
  loc_0048CDAE: lea edx, var_8C
  loc_0048CDB4: push edx
  loc_0048CDB5: lea eax, var_7C
  loc_0048CDB8: push eax
  loc_0048CDB9: lea ecx, var_6C
  loc_0048CDBC: push ecx
  loc_0048CDBD: push 00000005h
  loc_0048CDBF: call [0040104Ch] ; __vbaFreeVarList
  loc_0048CDC5: add esp, 00000018h
  loc_0048CDC8: mov var_4, 0000005Eh
  loc_0048CDCF: mov var_124, 80020004h
  loc_0048CDD9: mov var_12C, 0000000Ah
  loc_0048CDE3: mov var_114, 80020004h
  loc_0048CDED: mov var_11C, 0000000Ah
  loc_0048CDF7: mov eax, 00000010h
  loc_0048CDFC: call 0040C690h ; __vbaChkstk
  loc_0048CE01: mov edx, esp
  loc_0048CE03: mov eax, var_12C
  loc_0048CE09: mov [edx], eax
  loc_0048CE0B: mov ecx, var_128
  loc_0048CE11: mov [edx+00000004h], ecx
  loc_0048CE14: mov eax, var_124
  loc_0048CE1A: mov [edx+00000008h], eax
  loc_0048CE1D: mov ecx, var_120
  loc_0048CE23: mov [edx+0000000Ch], ecx
  loc_0048CE26: mov eax, 00000010h
  loc_0048CE2B: call 0040C690h ; __vbaChkstk
  loc_0048CE30: mov edx, esp
  loc_0048CE32: mov eax, var_11C
  loc_0048CE38: mov [edx], eax
  loc_0048CE3A: mov ecx, var_118
  loc_0048CE40: mov [edx+00000004h], ecx
  loc_0048CE43: mov eax, var_114
  loc_0048CE49: mov [edx+00000008h], eax
  loc_0048CE4C: mov ecx, var_110
  loc_0048CE52: mov [edx+0000000Ch], ecx
  loc_0048CE55: mov edx, var_19C
  loc_0048CE5B: mov eax, [edx]
  loc_0048CE5D: mov ecx, var_19C
  loc_0048CE63: push ecx
  loc_0048CE64: call [eax+000000ACh]
  loc_0048CE6A: fnclex
  loc_0048CE6C: mov var_17C, eax
  loc_0048CE72: cmp var_17C, 00000000h
  loc_0048CE79: jge 0048CEA1h
  loc_0048CE7B: push 000000ACh
  loc_0048CE80: push 00419CCCh
  loc_0048CE85: mov edx, var_19C
  loc_0048CE8B: push edx
  loc_0048CE8C: mov eax, var_17C
  loc_0048CE92: push eax
  loc_0048CE93: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048CE99: mov var_2CC, eax
  loc_0048CE9F: jmp 0048CEABh
  loc_0048CEA1: mov var_2CC, 00000000h
  loc_0048CEAB: mov var_4, 00000060h
  loc_0048CEB2: mov var_24, FFFFFFh
  loc_0048CEB8: jmp 0048CEC7h
  loc_0048CEBA: mov var_4, 00000064h
  loc_0048CEC1: mov var_24, FFFFFFh
  loc_0048CEC7: mov var_4, 00000068h
  loc_0048CECE: push 00000000h
  loc_0048CED0: lea ecx, var_19C
  loc_0048CED6: push ecx
  loc_0048CED7: call [00401108h] ; __vbaObjSetAddref
  loc_0048CEDD: jmp 0048D0F7h
  loc_0048CEE2: mov var_4, 0000006Bh
  loc_0048CEE9: mov edx, 0041CAB8h ; "SenhaMes"
  loc_0048CEEE: lea ecx, var_38
  loc_0048CEF1: call [004012B8h] ; __vbaStrCopy
  loc_0048CEF7: mov edx, 004184D8h ; "basSenhaMes"
  loc_0048CEFC: lea ecx, var_34
  loc_0048CEFF: call [004012B8h] ; __vbaStrCopy
  loc_0048CF05: lea edx, var_38
  loc_0048CF08: push edx
  loc_0048CF09: lea eax, var_34
  loc_0048CF0C: push eax
  loc_0048CF0D: call 004D89D0h
  loc_0048CF12: mov var_1A0, eax
  loc_0048CF18: lea ecx, var_38
  loc_0048CF1B: push ecx
  loc_0048CF1C: lea edx, var_34
  loc_0048CF1F: push edx
  loc_0048CF20: push 00000002h
  loc_0048CF22: call [004012C8h] ; __vbaFreeStrList
  loc_0048CF28: add esp, 0000000Ch
  loc_0048CF2B: mov eax, var_1A0
  loc_0048CF31: mov var_2D0, eax
  loc_0048CF37: cmp var_2D0, 00000003h
  loc_0048CF3E: jz 0048CF64h
  loc_0048CF40: cmp var_2D0, 00000004h
  loc_0048CF47: jz 0048D0D7h
  loc_0048CF4D: cmp var_2D0, 00000005h
  loc_0048CF54: jz 0048D0E8h
  loc_0048CF5A: jmp 0048D0F7h
  loc_0048CF5F: jmp 0048D0F7h
  loc_0048CF64: mov var_4, 0000006Dh
  loc_0048CF6B: call [004012DCh] ; rtcErrObj
  loc_0048CF71: push eax
  loc_0048CF72: lea ecx, var_54
  loc_0048CF75: push ecx
  loc_0048CF76: call [004010FCh] ; __vbaObjSet
  loc_0048CF7C: mov var_184, eax
  loc_0048CF82: mov var_94, 80020004h
  loc_0048CF8C: mov var_9C, 0000000Ah
  loc_0048CF96: mov var_84, 80020004h
  loc_0048CFA0: mov var_8C, 0000000Ah
  loc_0048CFAA: mov var_74, 80020004h
  loc_0048CFB1: mov var_7C, 0000000Ah
  loc_0048CFB8: mov var_64, 80020004h
  loc_0048CFBF: mov var_6C, 0000000Ah
  loc_0048CFC6: call [004012DCh] ; rtcErrObj
  loc_0048CFCC: push eax
  loc_0048CFCD: lea edx, var_50
  loc_0048CFD0: push edx
  loc_0048CFD1: call [004010FCh] ; __vbaObjSet
  loc_0048CFD7: mov var_17C, eax
  loc_0048CFDD: lea eax, var_178
  loc_0048CFE3: push eax
  loc_0048CFE4: mov ecx, var_17C
  loc_0048CFEA: mov edx, [ecx]
  loc_0048CFEC: mov eax, var_17C
  loc_0048CFF2: push eax
  loc_0048CFF3: call [edx+0000001Ch]
  loc_0048CFF6: fnclex
  loc_0048CFF8: mov var_180, eax
  loc_0048CFFE: cmp var_180, 00000000h
  loc_0048D005: jge 0048D02Ah
  loc_0048D007: push 0000001Ch
  loc_0048D009: push 004188D4h
  loc_0048D00E: mov ecx, var_17C
  loc_0048D014: push ecx
  loc_0048D015: mov edx, var_180
  loc_0048D01B: push edx
  loc_0048D01C: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048D022: mov var_2D4, eax
  loc_0048D028: jmp 0048D034h
  loc_0048D02A: mov var_2D4, 00000000h
  loc_0048D034: lea eax, var_9C
  loc_0048D03A: push eax
  loc_0048D03B: lea ecx, var_8C
  loc_0048D041: push ecx
  loc_0048D042: lea edx, var_7C
  loc_0048D045: push edx
  loc_0048D046: lea eax, var_6C
  loc_0048D049: push eax
  loc_0048D04A: mov ecx, var_178
  loc_0048D050: push ecx
  loc_0048D051: mov edx, var_184
  loc_0048D057: mov eax, [edx]
  loc_0048D059: mov ecx, var_184
  loc_0048D05F: push ecx
  loc_0048D060: call [eax+00000044h]
  loc_0048D063: fnclex
  loc_0048D065: mov var_188, eax
  loc_0048D06B: cmp var_188, 00000000h
  loc_0048D072: jge 0048D097h
  loc_0048D074: push 00000044h
  loc_0048D076: push 004188D4h
  loc_0048D07B: mov edx, var_184
  loc_0048D081: push edx
  loc_0048D082: mov eax, var_188
  loc_0048D088: push eax
  loc_0048D089: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048D08F: mov var_2D8, eax
  loc_0048D095: jmp 0048D0A1h
  loc_0048D097: mov var_2D8, 00000000h
  loc_0048D0A1: lea ecx, var_54
  loc_0048D0A4: push ecx
  loc_0048D0A5: lea edx, var_50
  loc_0048D0A8: push edx
  loc_0048D0A9: push 00000002h
  loc_0048D0AB: call [00401058h] ; __vbaFreeObjList
  loc_0048D0B1: add esp, 0000000Ch
  loc_0048D0B4: lea eax, var_9C
  loc_0048D0BA: push eax
  loc_0048D0BB: lea ecx, var_8C
  loc_0048D0C1: push ecx
  loc_0048D0C2: lea edx, var_7C
  loc_0048D0C5: push edx
  loc_0048D0C6: lea eax, var_6C
  loc_0048D0C9: push eax
  loc_0048D0CA: push 00000004h
  loc_0048D0CC: call [0040104Ch] ; __vbaFreeVarList
  loc_0048D0D2: add esp, 00000014h
  loc_0048D0D5: jmp 0048D0F7h
  loc_0048D0D7: mov var_4, 0000006Fh
  loc_0048D0DE: push FFFFFFFEh
  loc_0048D0E0: call [0040107Ch] ; __vbaResume
  loc_0048D0E6: jmp 0048D0F7h
  loc_0048D0E8: mov var_4, 00000071h
  loc_0048D0EF: push FFFFFFFFh
  loc_0048D0F1: call [0040107Ch] ; __vbaResume
  loc_0048D0F7: call [004010E0h] ; __vbaExitProc
  loc_0048D0FD: fwait
  loc_0048D0FE: push 0048D1C0h
  loc_0048D103: jmp 0048D19Dh
  loc_0048D108: lea ecx, var_4C
  loc_0048D10B: push ecx
  loc_0048D10C: lea edx, var_48
  loc_0048D10F: push edx
  loc_0048D110: lea eax, var_44
  loc_0048D113: push eax
  loc_0048D114: lea ecx, var_40
  loc_0048D117: push ecx
  loc_0048D118: lea edx, var_3C
  loc_0048D11B: push edx
  loc_0048D11C: lea eax, var_38
  loc_0048D11F: push eax
  loc_0048D120: lea ecx, var_34
  loc_0048D123: push ecx
  loc_0048D124: push 00000007h
  loc_0048D126: call [004012C8h] ; __vbaFreeStrList
  loc_0048D12C: add esp, 00000020h
  loc_0048D12F: lea edx, var_5C
  loc_0048D132: push edx
  loc_0048D133: lea eax, var_58
  loc_0048D136: push eax
  loc_0048D137: lea ecx, var_54
  loc_0048D13A: push ecx
  loc_0048D13B: lea edx, var_50
  loc_0048D13E: push edx
  loc_0048D13F: push 00000004h
  loc_0048D141: call [00401058h] ; __vbaFreeObjList
  loc_0048D147: add esp, 00000014h
  loc_0048D14A: lea eax, var_10C
  loc_0048D150: push eax
  loc_0048D151: lea ecx, var_FC
  loc_0048D157: push ecx
  loc_0048D158: lea edx, var_EC
  loc_0048D15E: push edx
  loc_0048D15F: lea eax, var_DC
  loc_0048D165: push eax
  loc_0048D166: lea ecx, var_CC
  loc_0048D16C: push ecx
  loc_0048D16D: lea edx, var_BC
  loc_0048D173: push edx
  loc_0048D174: lea eax, var_AC
  loc_0048D17A: push eax
  loc_0048D17B: lea ecx, var_9C
  loc_0048D181: push ecx
  loc_0048D182: lea edx, var_8C
  loc_0048D188: push edx
  loc_0048D189: lea eax, var_7C
  loc_0048D18C: push eax
  loc_0048D18D: lea ecx, var_6C
  loc_0048D190: push ecx
  loc_0048D191: push 0000000Bh
  loc_0048D193: call [0040104Ch] ; __vbaFreeVarList
  loc_0048D199: add esp, 00000030h
  loc_0048D19C: ret
  loc_0048D19D: lea edx, var_19C
  loc_0048D1A3: push edx
  loc_0048D1A4: lea eax, var_198
  loc_0048D1AA: push eax
  loc_0048D1AB: push 00000002h
  loc_0048D1AD: call [00401058h] ; __vbaFreeObjList
  loc_0048D1B3: add esp, 0000000Ch
  loc_0048D1B6: lea ecx, var_30
  loc_0048D1B9: call [004013ACh] ; __vbaFreeObj
  loc_0048D1BF: ret
  loc_0048D1C0: mov ax, var_24
  loc_0048D1C4: mov ecx, var_20
  loc_0048D1C7: mov fs:[00000000h], ecx
  loc_0048D1CE: pop edi
  loc_0048D1CF: pop esi
  loc_0048D1D0: pop ebx
  loc_0048D1D1: mov esp, ebp
  loc_0048D1D3: pop ebp
  loc_0048D1D4: retn 000Ch
End Sub

Private Sub Proc_8_1_48D1E0() '48D1E0
  loc_0048D1E0: push ebp
  loc_0048D1E1: mov ebp, esp
  loc_0048D1E3: sub esp, 00000018h
  loc_0048D1E6: push 0040C696h ; __vbaExceptHandler
  loc_0048D1EB: mov eax, fs:[00000000h]
  loc_0048D1F1: push eax
  loc_0048D1F2: mov fs:[00000000h], esp
  loc_0048D1F9: mov eax, 000000E4h
  loc_0048D1FE: call 0040C690h ; __vbaChkstk
  loc_0048D203: push ebx
  loc_0048D204: push esi
  loc_0048D205: push edi
  loc_0048D206: mov var_18, esp
  loc_0048D209: mov var_14, 00403510h ; "~"
  loc_0048D210: mov var_10, 00000000h
  loc_0048D217: mov var_C, 00000000h
  loc_0048D21E: mov var_4, 00000001h
  loc_0048D225: mov var_4, 00000002h
  loc_0048D22C: push 00000001h
  loc_0048D22E: call [004010F8h] ; __vbaOnError
  loc_0048D234: mov var_4, 00000006h
  loc_0048D23B: mov edx, 00418F58h
  loc_0048D240: lea ecx, var_24
  loc_0048D243: call [004012B8h] ; __vbaStrCopy
  loc_0048D249: mov var_4, 00000008h
  loc_0048D250: mov var_30, 0001h
  loc_0048D256: mov var_4, 0000000Ah
  loc_0048D25D: mov eax, arg_C
  loc_0048D260: push eax
  loc_0048D261: call [004010D4h] ; rtcIsMissing
  loc_0048D267: movsx ecx, ax
  loc_0048D26A: test ecx, ecx
  loc_0048D26C: jz 0048D298h
  loc_0048D26E: mov var_4, 0000000Bh
  loc_0048D275: mov var_8C, 0041CBA0h ; "CCLSW"
  loc_0048D27F: mov var_94, 00000008h
  loc_0048D289: lea edx, var_94
  loc_0048D28F: mov ecx, arg_C
  loc_0048D292: call [004010B0h] ; __vbaVargVarCopy
  loc_0048D298: mov var_4, 0000000Eh
  loc_0048D29F: mov edx, arg_8
  loc_0048D2A2: mov eax, [edx]
  loc_0048D2A4: push eax
  loc_0048D2A5: call [0040103Ch] ; __vbaLenBstr
  loc_0048D2AB: mov ecx, eax
  loc_0048D2AD: call [004011A8h] ; __vbaI2I4
  loc_0048D2B3: mov var_E0, ax
  loc_0048D2BA: mov var_DC, 0001h
  loc_0048D2C3: mov var_28, 0001h
  loc_0048D2C9: jmp 0048D2E0h
  loc_0048D2CB: mov cx, var_28
  loc_0048D2CF: add cx, var_DC
  loc_0048D2D6: jo 0048D723h
  loc_0048D2DC: mov var_28, cx
  loc_0048D2E0: mov dx, var_28
  loc_0048D2E4: cmp dx, var_E0
  loc_0048D2EB: jg 0048D47Ch
  loc_0048D2F1: mov var_4, 00000010h
  loc_0048D2F8: mov eax, var_24
  loc_0048D2FB: mov var_BC, eax
  loc_0048D301: mov var_C4, 00000008h
  loc_0048D30B: mov var_4C, 00000001h
  loc_0048D312: mov var_54, 00000002h
  loc_0048D319: mov var_5C, 00000001h
  loc_0048D320: mov var_64, 00000002h
  loc_0048D327: lea ecx, var_54
  loc_0048D32A: push ecx
  loc_0048D32B: movsx edx, var_28
  loc_0048D32F: push edx
  loc_0048D330: mov eax, arg_8
  loc_0048D333: mov ecx, [eax]
  loc_0048D335: push ecx
  loc_0048D336: call [0040114Ch] ; rtcMidCharBstr
  loc_0048D33C: mov edx, eax
  loc_0048D33E: lea ecx, var_34
  loc_0048D341: call [00401358h] ; __vbaStrMove
  loc_0048D347: push eax
  loc_0048D348: call [0040105Ch] ; rtcAnsiValueBstr
  loc_0048D34E: mov si, ax
  loc_0048D351: lea edx, var_64
  loc_0048D354: push edx
  loc_0048D355: movsx eax, var_30
  loc_0048D359: push eax
  loc_0048D35A: mov edx, arg_C
  loc_0048D35D: lea ecx, var_A4
  loc_0048D363: call [0040102Ch] ; __vbaVarVargNofree
  loc_0048D369: push eax
  loc_0048D36A: lea ecx, var_38
  loc_0048D36D: push ecx
  loc_0048D36E: call [00401268h] ; __vbaStrVarVal
  loc_0048D374: push eax
  loc_0048D375: call [0040114Ch] ; rtcMidCharBstr
  loc_0048D37B: mov edx, eax
  loc_0048D37D: lea ecx, var_3C
  loc_0048D380: call [00401358h] ; __vbaStrMove
  loc_0048D386: push eax
  loc_0048D387: call [0040105Ch] ; rtcAnsiValueBstr
  loc_0048D38D: xor si, ax
  loc_0048D390: movsx edx, si
  loc_0048D393: push edx
  loc_0048D394: lea eax, var_74
  loc_0048D397: push eax
  loc_0048D398: call [00401254h] ; rtcVarBstrFromAnsi
  loc_0048D39E: lea ecx, var_C4
  loc_0048D3A4: push ecx
  loc_0048D3A5: lea edx, var_74
  loc_0048D3A8: push edx
  loc_0048D3A9: lea eax, var_84
  loc_0048D3AF: push eax
  loc_0048D3B0: call [00401304h] ; __vbaVarAdd
  loc_0048D3B6: push eax
  loc_0048D3B7: call [00401040h] ; __vbaStrVarMove
  loc_0048D3BD: mov edx, eax
  loc_0048D3BF: lea ecx, var_24
  loc_0048D3C2: call [00401358h] ; __vbaStrMove
  loc_0048D3C8: lea ecx, var_3C
  loc_0048D3CB: push ecx
  loc_0048D3CC: lea edx, var_38
  loc_0048D3CF: push edx
  loc_0048D3D0: lea eax, var_34
  loc_0048D3D3: push eax
  loc_0048D3D4: push 00000003h
  loc_0048D3D6: call [004012C8h] ; __vbaFreeStrList
  loc_0048D3DC: add esp, 00000010h
  loc_0048D3DF: lea ecx, var_84
  loc_0048D3E5: push ecx
  loc_0048D3E6: lea edx, var_74
  loc_0048D3E9: push edx
  loc_0048D3EA: lea eax, var_64
  loc_0048D3ED: push eax
  loc_0048D3EE: lea ecx, var_54
  loc_0048D3F1: push ecx
  loc_0048D3F2: push 00000004h
  loc_0048D3F4: call [0040104Ch] ; __vbaFreeVarList
  loc_0048D3FA: add esp, 00000014h
  loc_0048D3FD: mov var_4, 00000012h
  loc_0048D404: mov dx, var_30
  loc_0048D408: mov var_9C, dx
  loc_0048D40F: mov var_A4, 00008002h
  loc_0048D419: lea eax, var_A4
  loc_0048D41F: push eax
  loc_0048D420: mov edx, arg_C
  loc_0048D423: lea ecx, var_94
  loc_0048D429: call [0040102Ch] ; __vbaVarVargNofree
  loc_0048D42F: push eax
  loc_0048D430: lea ecx, var_54
  loc_0048D433: push ecx
  loc_0048D434: call [004010B4h] ; __vbaLenVar
  loc_0048D43A: push eax
  loc_0048D43B: call [00401198h] ; __vbaVarTstEq
  loc_0048D441: movsx edx, ax
  loc_0048D444: test edx, edx
  loc_0048D446: jz 0048D457h
  loc_0048D448: mov var_4, 00000013h
  loc_0048D44F: mov var_30, 0001h
  loc_0048D455: jmp 0048D470h
  loc_0048D457: mov var_4, 00000015h
  loc_0048D45E: mov ax, var_30
  loc_0048D462: add ax, 0001h
  loc_0048D466: jo 0048D723h
  loc_0048D46C: mov var_30, ax
  loc_0048D470: mov var_4, 00000018h
  loc_0048D477: jmp 0048D2CBh
  loc_0048D47C: mov var_4, 0000001Ah
  loc_0048D483: mov edx, var_24
  loc_0048D486: lea ecx, var_2C
  loc_0048D489: call [004012B8h] ; __vbaStrCopy
  loc_0048D48F: jmp 0048D69Ah
  loc_0048D494: mov var_4, 0000001Dh
  loc_0048D49B: mov edx, 0041CB8Ch ; "CRIPTO"
  loc_0048D4A0: lea ecx, var_38
  loc_0048D4A3: call [004012B8h] ; __vbaStrCopy
  loc_0048D4A9: mov edx, 004184D8h ; "basSenhaMes"
  loc_0048D4AE: lea ecx, var_34
  loc_0048D4B1: call [004012B8h] ; __vbaStrCopy
  loc_0048D4B7: lea ecx, var_38
  loc_0048D4BA: push ecx
  loc_0048D4BB: lea edx, var_34
  loc_0048D4BE: push edx
  loc_0048D4BF: call 004D89D0h
  loc_0048D4C4: mov var_E4, eax
  loc_0048D4CA: lea eax, var_38
  loc_0048D4CD: push eax
  loc_0048D4CE: lea ecx, var_34
  loc_0048D4D1: push ecx
  loc_0048D4D2: push 00000002h
  loc_0048D4D4: call [004012C8h] ; __vbaFreeStrList
  loc_0048D4DA: add esp, 0000000Ch
  loc_0048D4DD: mov edx, var_E4
  loc_0048D4E3: mov var_FC, edx
  loc_0048D4E9: cmp var_FC, 00000003h
  loc_0048D4F0: jz 0048D516h
  loc_0048D4F2: cmp var_FC, 00000004h
  loc_0048D4F9: jz 0048D67Ah
  loc_0048D4FF: cmp var_FC, 00000005h
  loc_0048D506: jz 0048D68Bh
  loc_0048D50C: jmp 0048D69Ah
  loc_0048D511: jmp 0048D69Ah
  loc_0048D516: mov var_4, 0000001Fh
  loc_0048D51D: call [004012DCh] ; rtcErrObj
  loc_0048D523: push eax
  loc_0048D524: lea eax, var_44
  loc_0048D527: push eax
  loc_0048D528: call [004010FCh] ; __vbaObjSet
  loc_0048D52E: mov var_D4, eax
  loc_0048D534: mov var_7C, 80020004h
  loc_0048D53B: mov var_84, 0000000Ah
  loc_0048D545: mov var_6C, 80020004h
  loc_0048D54C: mov var_74, 0000000Ah
  loc_0048D553: mov var_5C, 80020004h
  loc_0048D55A: mov var_64, 0000000Ah
  loc_0048D561: mov var_4C, 80020004h
  loc_0048D568: mov var_54, 0000000Ah
  loc_0048D56F: call [004012DCh] ; rtcErrObj
  loc_0048D575: push eax
  loc_0048D576: lea ecx, var_40
  loc_0048D579: push ecx
  loc_0048D57A: call [004010FCh] ; __vbaObjSet
  loc_0048D580: mov var_CC, eax
  loc_0048D586: lea edx, var_C8
  loc_0048D58C: push edx
  loc_0048D58D: mov eax, var_CC
  loc_0048D593: mov ecx, [eax]
  loc_0048D595: mov edx, var_CC
  loc_0048D59B: push edx
  loc_0048D59C: call [ecx+0000001Ch]
  loc_0048D59F: fnclex
  loc_0048D5A1: mov var_D0, eax
  loc_0048D5A7: cmp var_D0, 00000000h
  loc_0048D5AE: jge 0048D5D3h
  loc_0048D5B0: push 0000001Ch
  loc_0048D5B2: push 004188D4h
  loc_0048D5B7: mov eax, var_CC
  loc_0048D5BD: push eax
  loc_0048D5BE: mov ecx, var_D0
  loc_0048D5C4: push ecx
  loc_0048D5C5: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048D5CB: mov var_100, eax
  loc_0048D5D1: jmp 0048D5DDh
  loc_0048D5D3: mov var_100, 00000000h
  loc_0048D5DD: lea edx, var_84
  loc_0048D5E3: push edx
  loc_0048D5E4: lea eax, var_74
  loc_0048D5E7: push eax
  loc_0048D5E8: lea ecx, var_64
  loc_0048D5EB: push ecx
  loc_0048D5EC: lea edx, var_54
  loc_0048D5EF: push edx
  loc_0048D5F0: mov eax, var_C8
  loc_0048D5F6: push eax
  loc_0048D5F7: mov ecx, var_D4
  loc_0048D5FD: mov edx, [ecx]
  loc_0048D5FF: mov eax, var_D4
  loc_0048D605: push eax
  loc_0048D606: call [edx+00000044h]
  loc_0048D609: fnclex
  loc_0048D60B: mov var_D8, eax
  loc_0048D611: cmp var_D8, 00000000h
  loc_0048D618: jge 0048D63Dh
  loc_0048D61A: push 00000044h
  loc_0048D61C: push 004188D4h
  loc_0048D621: mov ecx, var_D4
  loc_0048D627: push ecx
  loc_0048D628: mov edx, var_D8
  loc_0048D62E: push edx
  loc_0048D62F: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048D635: mov var_104, eax
  loc_0048D63B: jmp 0048D647h
  loc_0048D63D: mov var_104, 00000000h
  loc_0048D647: lea eax, var_44
  loc_0048D64A: push eax
  loc_0048D64B: lea ecx, var_40
  loc_0048D64E: push ecx
  loc_0048D64F: push 00000002h
  loc_0048D651: call [00401058h] ; __vbaFreeObjList
  loc_0048D657: add esp, 0000000Ch
  loc_0048D65A: lea edx, var_84
  loc_0048D660: push edx
  loc_0048D661: lea eax, var_74
  loc_0048D664: push eax
  loc_0048D665: lea ecx, var_64
  loc_0048D668: push ecx
  loc_0048D669: lea edx, var_54
  loc_0048D66C: push edx
  loc_0048D66D: push 00000004h
  loc_0048D66F: call [0040104Ch] ; __vbaFreeVarList
  loc_0048D675: add esp, 00000014h
  loc_0048D678: jmp 0048D69Ah
  loc_0048D67A: mov var_4, 00000021h
  loc_0048D681: push FFFFFFFEh
  loc_0048D683: call [0040107Ch] ; __vbaResume
  loc_0048D689: jmp 0048D69Ah
  loc_0048D68B: mov var_4, 00000023h
  loc_0048D692: push FFFFFFFFh
  loc_0048D694: call [0040107Ch] ; __vbaResume
  loc_0048D69A: call [004010E0h] ; __vbaExitProc
  loc_0048D6A0: push 0048D70Dh
  loc_0048D6A5: jmp 0048D703h
  loc_0048D6A7: mov eax, var_10
  loc_0048D6AA: and eax, 00000004h
  loc_0048D6AD: test eax, eax
  loc_0048D6AF: jz 0048D6BAh
  loc_0048D6B1: lea ecx, var_2C
  loc_0048D6B4: call [004013A8h] ; __vbaFreeStr
  loc_0048D6BA: lea ecx, var_3C
  loc_0048D6BD: push ecx
  loc_0048D6BE: lea edx, var_38
  loc_0048D6C1: push edx
  loc_0048D6C2: lea eax, var_34
  loc_0048D6C5: push eax
  loc_0048D6C6: push 00000003h
  loc_0048D6C8: call [004012C8h] ; __vbaFreeStrList
  loc_0048D6CE: add esp, 00000010h
  loc_0048D6D1: lea ecx, var_44
  loc_0048D6D4: push ecx
  loc_0048D6D5: lea edx, var_40
  loc_0048D6D8: push edx
  loc_0048D6D9: push 00000002h
  loc_0048D6DB: call [00401058h] ; __vbaFreeObjList
  loc_0048D6E1: add esp, 0000000Ch
  loc_0048D6E4: lea eax, var_84
  loc_0048D6EA: push eax
  loc_0048D6EB: lea ecx, var_74
  loc_0048D6EE: push ecx
  loc_0048D6EF: lea edx, var_64
  loc_0048D6F2: push edx
  loc_0048D6F3: lea eax, var_54
  loc_0048D6F6: push eax
  loc_0048D6F7: push 00000004h
  loc_0048D6F9: call [0040104Ch] ; __vbaFreeVarList
  loc_0048D6FF: add esp, 00000014h
  loc_0048D702: ret
  loc_0048D703: lea ecx, var_24
  loc_0048D706: call [004013A8h] ; __vbaFreeStr
  loc_0048D70C: ret
  loc_0048D70D: mov eax, var_2C
  loc_0048D710: mov ecx, var_20
  loc_0048D713: mov fs:[00000000h], ecx
  loc_0048D71A: pop edi
  loc_0048D71B: pop esi
  loc_0048D71C: pop ebx
  loc_0048D71D: mov esp, ebp
  loc_0048D71F: pop ebp
  loc_0048D720: retn 0008h
End Sub

Private Sub Proc_8_2_48D730() '48D730
  loc_0048D730: push ebp
  loc_0048D731: mov ebp, esp
  loc_0048D733: sub esp, 00000018h
  loc_0048D736: push 0040C696h ; __vbaExceptHandler
  loc_0048D73B: mov eax, fs:[00000000h]
  loc_0048D741: push eax
  loc_0048D742: mov fs:[00000000h], esp
  loc_0048D749: mov eax, 00000120h
  loc_0048D74E: call 0040C690h ; __vbaChkstk
  loc_0048D753: push ebx
  loc_0048D754: push esi
  loc_0048D755: push edi
  loc_0048D756: mov var_18, esp
  loc_0048D759: mov var_14, 00403630h ; "~"
  loc_0048D760: mov var_10, 00000000h
  loc_0048D767: mov var_C, 00000000h
  loc_0048D76E: mov var_4, 00000001h
  loc_0048D775: mov var_4, 00000002h
  loc_0048D77C: push 00000001h
  loc_0048D77E: call [004010F8h] ; __vbaOnError
  loc_0048D784: mov var_4, 00000005h
  loc_0048D78B: push 004DC188h
  loc_0048D790: lea eax, var_58
  loc_0048D793: push eax
  loc_0048D794: call 0048DDD0h
  loc_0048D799: lea ecx, var_58
  loc_0048D79C: push ecx
  loc_0048D79D: call [00401040h] ; __vbaStrVarMove
  loc_0048D7A3: mov edx, eax
  loc_0048D7A5: lea ecx, var_38
  loc_0048D7A8: call [00401358h] ; __vbaStrMove
  loc_0048D7AE: lea ecx, var_58
  loc_0048D7B1: call [00401034h] ; __vbaFreeVar
  loc_0048D7B7: mov var_4, 00000008h
  loc_0048D7BE: mov var_34, 0001h
  loc_0048D7C4: mov var_4, 0000000Ah
  loc_0048D7CB: cmp var_34, 0003h
  loc_0048D7D0: jg 0048D9E8h
  loc_0048D7D6: mov var_4, 0000000Ch
  loc_0048D7DD: mov edx, 00418F58h
  loc_0048D7E2: mov ecx, 004DC180h
  loc_0048D7E7: call [004012B8h] ; __vbaStrCopy
  loc_0048D7ED: mov var_4, 0000000Eh
  loc_0048D7F4: cmp [004DC19Ch], 00000000h
  loc_0048D7FB: jnz 0048D819h
  loc_0048D7FD: push 004DC19Ch
  loc_0048D802: push 0040D5F0h
  loc_0048D807: call [0040129Ch] ; __vbaNew2
  loc_0048D80D: mov var_128, 004DC19Ch
  loc_0048D817: jmp 0048D823h
  loc_0048D819: mov var_128, 004DC19Ch
  loc_0048D823: mov edx, var_128
  loc_0048D829: mov eax, [edx]
  loc_0048D82B: mov var_100, eax
  loc_0048D831: mov cx, var_34
  loc_0048D835: push ecx
  loc_0048D836: mov edx, var_100
  loc_0048D83C: mov eax, [edx]
  loc_0048D83E: mov ecx, var_100
  loc_0048D844: push ecx
  loc_0048D845: call [eax+000006FCh]
  loc_0048D84B: fnclex
  loc_0048D84D: mov var_104, eax
  loc_0048D853: cmp var_104, 00000000h
  loc_0048D85A: jge 0048D882h
  loc_0048D85C: push 000006FCh
  loc_0048D861: push 0041CBC0h
  loc_0048D866: mov edx, var_100
  loc_0048D86C: push edx
  loc_0048D86D: mov eax, var_104
  loc_0048D873: push eax
  loc_0048D874: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048D87A: mov var_12C, eax
  loc_0048D880: jmp 0048D88Ch
  loc_0048D882: mov var_12C, 00000000h
  loc_0048D88C: mov var_4, 00000010h
  loc_0048D893: cmp [004DC19Ch], 00000000h
  loc_0048D89A: jnz 0048D8B8h
  loc_0048D89C: push 004DC19Ch
  loc_0048D8A1: push 0040D5F0h
  loc_0048D8A6: call [0040129Ch] ; __vbaNew2
  loc_0048D8AC: mov var_130, 004DC19Ch
  loc_0048D8B6: jmp 0048D8C2h
  loc_0048D8B8: mov var_130, 004DC19Ch
  loc_0048D8C2: mov ecx, var_130
  loc_0048D8C8: mov edx, [ecx]
  loc_0048D8CA: mov var_100, edx
  loc_0048D8D0: mov var_C0, 80020004h
  loc_0048D8DA: mov var_C8, 0000000Ah
  loc_0048D8E4: mov var_B0, 00000001h
  loc_0048D8EE: mov var_B8, 00000002h
  loc_0048D8F8: mov eax, 00000010h
  loc_0048D8FD: call 0040C690h ; __vbaChkstk
  loc_0048D902: mov eax, esp
  loc_0048D904: mov ecx, var_C8
  loc_0048D90A: mov [eax], ecx
  loc_0048D90C: mov edx, var_C4
  loc_0048D912: mov [eax+00000004h], edx
  loc_0048D915: mov ecx, var_C0
  loc_0048D91B: mov [eax+00000008h], ecx
  loc_0048D91E: mov edx, var_BC
  loc_0048D924: mov [eax+0000000Ch], edx
  loc_0048D927: mov eax, 00000010h
  loc_0048D92C: call 0040C690h ; __vbaChkstk
  loc_0048D931: mov eax, esp
  loc_0048D933: mov ecx, var_B8
  loc_0048D939: mov [eax], ecx
  loc_0048D93B: mov edx, var_B4
  loc_0048D941: mov [eax+00000004h], edx
  loc_0048D944: mov ecx, var_B0
  loc_0048D94A: mov [eax+00000008h], ecx
  loc_0048D94D: mov edx, var_AC
  loc_0048D953: mov [eax+0000000Ch], edx
  loc_0048D956: mov eax, var_100
  loc_0048D95C: mov ecx, [eax]
  loc_0048D95E: mov edx, var_100
  loc_0048D964: push edx
  loc_0048D965: call [ecx+000002B0h]
  loc_0048D96B: fnclex
  loc_0048D96D: mov var_104, eax
  loc_0048D973: cmp var_104, 00000000h
  loc_0048D97A: jge 0048D9A2h
  loc_0048D97C: push 000002B0h
  loc_0048D981: push 0041BD10h
  loc_0048D986: mov eax, var_100
  loc_0048D98C: push eax
  loc_0048D98D: mov ecx, var_104
  loc_0048D993: push ecx
  loc_0048D994: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048D99A: mov var_134, eax
  loc_0048D9A0: jmp 0048D9ACh
  loc_0048D9A2: mov var_134, 00000000h
  loc_0048D9AC: mov var_4, 00000012h
  loc_0048D9B3: mov edx, [004DC180h]
  loc_0048D9B9: push edx
  loc_0048D9BA: mov eax, var_38
  loc_0048D9BD: push eax
  loc_0048D9BE: call [0040118Ch] ; __vbaStrCmp
  loc_0048D9C4: test eax, eax
  loc_0048D9C6: jnz 0048D9CAh
  loc_0048D9C8: jmp 0048D9E8h
  loc_0048D9CA: mov var_4, 00000018h
  loc_0048D9D1: mov cx, var_34
  loc_0048D9D5: add cx, 0001h
  loc_0048D9D9: jo 0048DDC6h
  loc_0048D9DF: mov var_34, cx
  loc_0048D9E3: jmp 0048D7C4h
  loc_0048D9E8: mov var_4, 0000001Ch
  loc_0048D9EF: cmp var_34, 0003h
  loc_0048D9F4: jle 0048DB0Eh
  loc_0048D9FA: mov var_4, 0000001Eh
  loc_0048DA01: call [00401270h] ; rtcBeep
  loc_0048DA07: mov var_4, 00000020h
  loc_0048DA0E: push 0000000Dh
  loc_0048DA10: lea edx, var_58
  loc_0048DA13: push edx
  loc_0048DA14: call [00401254h] ; rtcVarBstrFromAnsi
  loc_0048DA1A: mov var_A0, 80020004h
  loc_0048DA24: mov var_A8, 0000000Ah
  loc_0048DA2E: mov var_90, 80020004h
  loc_0048DA38: mov var_98, 0000000Ah
  loc_0048DA42: mov var_D0, 0041CC70h ; "Senha do Mês"
  loc_0048DA4C: mov var_D8, 00000008h
  loc_0048DA56: lea edx, var_D8
  loc_0048DA5C: lea ecx, var_88
  loc_0048DA62: call [0040130Ch] ; __vbaVarDup
  loc_0048DA68: mov var_B0, 0041CBFCh ; "Senha INCORRETA."
  loc_0048DA72: mov var_B8, 00000008h
  loc_0048DA7C: mov var_C0, 0041CC24h ; "Não será possível acessar o Sistema"
  loc_0048DA86: mov var_C8, 00000008h
  loc_0048DA90: lea eax, var_A8
  loc_0048DA96: push eax
  loc_0048DA97: lea ecx, var_98
  loc_0048DA9D: push ecx
  loc_0048DA9E: lea edx, var_88
  loc_0048DAA4: push edx
  loc_0048DAA5: push 00000030h
  loc_0048DAA7: lea eax, var_B8
  loc_0048DAAD: push eax
  loc_0048DAAE: lea ecx, var_58
  loc_0048DAB1: push ecx
  loc_0048DAB2: lea edx, var_68
  loc_0048DAB5: push edx
  loc_0048DAB6: call [0040126Ch] ; __vbaVarCat
  loc_0048DABC: push eax
  loc_0048DABD: lea eax, var_C8
  loc_0048DAC3: push eax
  loc_0048DAC4: lea ecx, var_78
  loc_0048DAC7: push ecx
  loc_0048DAC8: call [0040126Ch] ; __vbaVarCat
  loc_0048DACE: push eax
  loc_0048DACF: call [004010F4h] ; rtcMsgBox
  loc_0048DAD5: lea edx, var_A8
  loc_0048DADB: push edx
  loc_0048DADC: lea eax, var_98
  loc_0048DAE2: push eax
  loc_0048DAE3: lea ecx, var_88
  loc_0048DAE9: push ecx
  loc_0048DAEA: lea edx, var_78
  loc_0048DAED: push edx
  loc_0048DAEE: lea eax, var_68
  loc_0048DAF1: push eax
  loc_0048DAF2: lea ecx, var_58
  loc_0048DAF5: push ecx
  loc_0048DAF6: push 00000006h
  loc_0048DAF8: call [0040104Ch] ; __vbaFreeVarList
  loc_0048DAFE: add esp, 0000001Ch
  loc_0048DB01: mov var_4, 00000022h
  loc_0048DB08: call [00401048h] ; __vbaEnd
  loc_0048DB0E: jmp 0048DD19h
  loc_0048DB13: mov var_4, 00000027h
  loc_0048DB1A: mov edx, 0041CA20h ; "PedeSenha"
  loc_0048DB1F: lea ecx, var_40
  loc_0048DB22: call [004012B8h] ; __vbaStrCopy
  loc_0048DB28: mov edx, 004184D8h ; "basSenhaMes"
  loc_0048DB2D: lea ecx, var_3C
  loc_0048DB30: call [004012B8h] ; __vbaStrCopy
  loc_0048DB36: lea edx, var_40
  loc_0048DB39: push edx
  loc_0048DB3A: lea eax, var_3C
  loc_0048DB3D: push eax
  loc_0048DB3E: call 004D89D0h
  loc_0048DB43: mov var_110, eax
  loc_0048DB49: lea ecx, var_40
  loc_0048DB4C: push ecx
  loc_0048DB4D: lea edx, var_3C
  loc_0048DB50: push edx
  loc_0048DB51: push 00000002h
  loc_0048DB53: call [004012C8h] ; __vbaFreeStrList
  loc_0048DB59: add esp, 0000000Ch
  loc_0048DB5C: mov eax, var_110
  loc_0048DB62: mov var_138, eax
  loc_0048DB68: cmp var_138, 00000003h
  loc_0048DB6F: jz 0048DB95h
  loc_0048DB71: cmp var_138, 00000004h
  loc_0048DB78: jz 0048DCF9h
  loc_0048DB7E: cmp var_138, 00000005h
  loc_0048DB85: jz 0048DD0Ah
  loc_0048DB8B: jmp 0048DD19h
  loc_0048DB90: jmp 0048DD19h
  loc_0048DB95: mov var_4, 00000029h
  loc_0048DB9C: call [004012DCh] ; rtcErrObj
  loc_0048DBA2: push eax
  loc_0048DBA3: lea ecx, var_48
  loc_0048DBA6: push ecx
  loc_0048DBA7: call [004010FCh] ; __vbaObjSet
  loc_0048DBAD: mov var_108, eax
  loc_0048DBB3: mov var_80, 80020004h
  loc_0048DBBA: mov var_88, 0000000Ah
  loc_0048DBC4: mov var_70, 80020004h
  loc_0048DBCB: mov var_78, 0000000Ah
  loc_0048DBD2: mov var_60, 80020004h
  loc_0048DBD9: mov var_68, 0000000Ah
  loc_0048DBE0: mov var_50, 80020004h
  loc_0048DBE7: mov var_58, 0000000Ah
  loc_0048DBEE: call [004012DCh] ; rtcErrObj
  loc_0048DBF4: push eax
  loc_0048DBF5: lea edx, var_44
  loc_0048DBF8: push edx
  loc_0048DBF9: call [004010FCh] ; __vbaObjSet
  loc_0048DBFF: mov var_100, eax
  loc_0048DC05: lea eax, var_FC
  loc_0048DC0B: push eax
  loc_0048DC0C: mov ecx, var_100
  loc_0048DC12: mov edx, [ecx]
  loc_0048DC14: mov eax, var_100
  loc_0048DC1A: push eax
  loc_0048DC1B: call [edx+0000001Ch]
  loc_0048DC1E: fnclex
  loc_0048DC20: mov var_104, eax
  loc_0048DC26: cmp var_104, 00000000h
  loc_0048DC2D: jge 0048DC52h
  loc_0048DC2F: push 0000001Ch
  loc_0048DC31: push 004188D4h
  loc_0048DC36: mov ecx, var_100
  loc_0048DC3C: push ecx
  loc_0048DC3D: mov edx, var_104
  loc_0048DC43: push edx
  loc_0048DC44: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048DC4A: mov var_13C, eax
  loc_0048DC50: jmp 0048DC5Ch
  loc_0048DC52: mov var_13C, 00000000h
  loc_0048DC5C: lea eax, var_88
  loc_0048DC62: push eax
  loc_0048DC63: lea ecx, var_78
  loc_0048DC66: push ecx
  loc_0048DC67: lea edx, var_68
  loc_0048DC6A: push edx
  loc_0048DC6B: lea eax, var_58
  loc_0048DC6E: push eax
  loc_0048DC6F: mov ecx, var_FC
  loc_0048DC75: push ecx
  loc_0048DC76: mov edx, var_108
  loc_0048DC7C: mov eax, [edx]
  loc_0048DC7E: mov ecx, var_108
  loc_0048DC84: push ecx
  loc_0048DC85: call [eax+00000044h]
  loc_0048DC88: fnclex
  loc_0048DC8A: mov var_10C, eax
  loc_0048DC90: cmp var_10C, 00000000h
  loc_0048DC97: jge 0048DCBCh
  loc_0048DC99: push 00000044h
  loc_0048DC9B: push 004188D4h
  loc_0048DCA0: mov edx, var_108
  loc_0048DCA6: push edx
  loc_0048DCA7: mov eax, var_10C
  loc_0048DCAD: push eax
  loc_0048DCAE: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048DCB4: mov var_140, eax
  loc_0048DCBA: jmp 0048DCC6h
  loc_0048DCBC: mov var_140, 00000000h
  loc_0048DCC6: lea ecx, var_48
  loc_0048DCC9: push ecx
  loc_0048DCCA: lea edx, var_44
  loc_0048DCCD: push edx
  loc_0048DCCE: push 00000002h
  loc_0048DCD0: call [00401058h] ; __vbaFreeObjList
  loc_0048DCD6: add esp, 0000000Ch
  loc_0048DCD9: lea eax, var_88
  loc_0048DCDF: push eax
  loc_0048DCE0: lea ecx, var_78
  loc_0048DCE3: push ecx
  loc_0048DCE4: lea edx, var_68
  loc_0048DCE7: push edx
  loc_0048DCE8: lea eax, var_58
  loc_0048DCEB: push eax
  loc_0048DCEC: push 00000004h
  loc_0048DCEE: call [0040104Ch] ; __vbaFreeVarList
  loc_0048DCF4: add esp, 00000014h
  loc_0048DCF7: jmp 0048DD19h
  loc_0048DCF9: mov var_4, 0000002Bh
  loc_0048DD00: push FFFFFFFEh
  loc_0048DD02: call [0040107Ch] ; __vbaResume
  loc_0048DD08: jmp 0048DD19h
  loc_0048DD0A: mov var_4, 0000002Dh
  loc_0048DD11: push FFFFFFFFh
  loc_0048DD13: call [0040107Ch] ; __vbaResume
  loc_0048DD19: call [004010E0h] ; __vbaExitProc
  loc_0048DD1F: push 0048DD96h
  loc_0048DD24: jmp 0048DD8Ch
  loc_0048DD26: mov ecx, var_10
  loc_0048DD29: and ecx, 00000004h
  loc_0048DD2C: test ecx, ecx
  loc_0048DD2E: jz 0048DD39h
  loc_0048DD30: lea ecx, var_30
  loc_0048DD33: call [00401034h] ; __vbaFreeVar
  loc_0048DD39: lea edx, var_40
  loc_0048DD3C: push edx
  loc_0048DD3D: lea eax, var_3C
  loc_0048DD40: push eax
  loc_0048DD41: push 00000002h
  loc_0048DD43: call [004012C8h] ; __vbaFreeStrList
  loc_0048DD49: add esp, 0000000Ch
  loc_0048DD4C: lea ecx, var_48
  loc_0048DD4F: push ecx
  loc_0048DD50: lea edx, var_44
  loc_0048DD53: push edx
  loc_0048DD54: push 00000002h
  loc_0048DD56: call [00401058h] ; __vbaFreeObjList
  loc_0048DD5C: add esp, 0000000Ch
  loc_0048DD5F: lea eax, var_A8
  loc_0048DD65: push eax
  loc_0048DD66: lea ecx, var_98
  loc_0048DD6C: push ecx
  loc_0048DD6D: lea edx, var_88
  loc_0048DD73: push edx
  loc_0048DD74: lea eax, var_78
  loc_0048DD77: push eax
  loc_0048DD78: lea ecx, var_68
  loc_0048DD7B: push ecx
  loc_0048DD7C: lea edx, var_58
  loc_0048DD7F: push edx
  loc_0048DD80: push 00000006h
  loc_0048DD82: call [0040104Ch] ; __vbaFreeVarList
  loc_0048DD88: add esp, 0000001Ch
  loc_0048DD8B: ret
  loc_0048DD8C: lea ecx, var_38
  loc_0048DD8F: call [004013A8h] ; __vbaFreeStr
  loc_0048DD95: ret
  loc_0048DD96: mov eax, arg_8
  loc_0048DD99: mov ecx, var_30
  loc_0048DD9C: mov [eax], ecx
  loc_0048DD9E: mov edx, var_2C
  loc_0048DDA1: mov [eax+00000004h], edx
  loc_0048DDA4: mov ecx, var_28
  loc_0048DDA7: mov [eax+00000008h], ecx
  loc_0048DDAA: mov edx, var_24
  loc_0048DDAD: mov [eax+0000000Ch], edx
  loc_0048DDB0: mov eax, arg_8
  loc_0048DDB3: mov ecx, var_20
  loc_0048DDB6: mov fs:[00000000h], ecx
  loc_0048DDBD: pop edi
  loc_0048DDBE: pop esi
  loc_0048DDBF: pop ebx
  loc_0048DDC0: mov esp, ebp
  loc_0048DDC2: pop ebp
  loc_0048DDC3: retn 0004h
End Sub

Private Sub Proc_8_3_48DDD0() '48DDD0
  loc_0048DDD0: push ebp
  loc_0048DDD1: mov ebp, esp
  loc_0048DDD3: sub esp, 00000018h
  loc_0048DDD6: push 0040C696h ; __vbaExceptHandler
  loc_0048DDDB: mov eax, fs:[00000000h]
  loc_0048DDE1: push eax
  loc_0048DDE2: mov fs:[00000000h], esp
  loc_0048DDE9: mov eax, 00000244h
  loc_0048DDEE: call 0040C690h ; __vbaChkstk
  loc_0048DDF3: push ebx
  loc_0048DDF4: push esi
  loc_0048DDF5: push edi
  loc_0048DDF6: mov var_18, esp
  loc_0048DDF9: mov var_14, 00403790h ; "~"
  loc_0048DE00: mov var_10, 00000000h
  loc_0048DE07: mov var_C, 00000000h
  loc_0048DE0E: mov var_4, 00000001h
  loc_0048DE15: push 00000002h
  loc_0048DE17: push 0041CCB8h
  loc_0048DE1C: lea eax, var_40
  loc_0048DE1F: push eax
  loc_0048DE20: call [00401194h] ; __vbaAryConstruct2
  loc_0048DE26: push 00000002h
  loc_0048DE28: push 0041CCB8h
  loc_0048DE2D: lea ecx, var_5C
  loc_0048DE30: push ecx
  loc_0048DE31: call [00401194h] ; __vbaAryConstruct2
  loc_0048DE37: mov var_4, 00000002h
  loc_0048DE3E: push 00000001h
  loc_0048DE40: call [004010F8h] ; __vbaOnError
  loc_0048DE46: mov var_4, 00000006h
  loc_0048DE4D: mov var_AC, 00000002h
  loc_0048DE57: mov var_B4, 00000002h
  loc_0048DE61: mov edx, arg_C
  loc_0048DE64: mov var_13C, edx
  loc_0048DE6A: mov var_144, 00004008h
  loc_0048DE74: lea eax, var_B4
  loc_0048DE7A: push eax
  loc_0048DE7B: push 00000009h
  loc_0048DE7D: lea ecx, var_144
  loc_0048DE83: push ecx
  loc_0048DE84: lea edx, var_C4
  loc_0048DE8A: push edx
  loc_0048DE8B: call [00401164h] ; rtcMidCharVar
  loc_0048DE91: lea eax, var_C4
  loc_0048DE97: push eax
  loc_0048DE98: call [00401354h] ; __vbaI2ErrVar
  loc_0048DE9E: mov var_74, ax
  loc_0048DEA2: lea ecx, var_C4
  loc_0048DEA8: push ecx
  loc_0048DEA9: lea edx, var_C4
  loc_0048DEAF: push edx
  loc_0048DEB0: lea eax, var_B4
  loc_0048DEB6: push eax
  loc_0048DEB7: push 00000003h
  loc_0048DEB9: call [0040104Ch] ; __vbaFreeVarList
  loc_0048DEBF: add esp, 00000010h
  loc_0048DEC2: mov var_4, 00000008h
  loc_0048DEC9: mov var_AC, 00000002h
  loc_0048DED3: mov var_B4, 00000002h
  loc_0048DEDD: mov ecx, arg_C
  loc_0048DEE0: mov var_13C, ecx
  loc_0048DEE6: mov var_144, 00004008h
  loc_0048DEF0: lea edx, var_B4
  loc_0048DEF6: push edx
  loc_0048DEF7: push 0000000Bh
  loc_0048DEF9: lea eax, var_144
  loc_0048DEFF: push eax
  loc_0048DF00: lea ecx, var_C4
  loc_0048DF06: push ecx
  loc_0048DF07: call [00401164h] ; rtcMidCharVar
  loc_0048DF0D: lea edx, var_C4
  loc_0048DF13: push edx
  loc_0048DF14: call [00401354h] ; __vbaI2ErrVar
  loc_0048DF1A: mov var_64, ax
  loc_0048DF1E: lea eax, var_C4
  loc_0048DF24: push eax
  loc_0048DF25: lea ecx, var_C4
  loc_0048DF2B: push ecx
  loc_0048DF2C: lea edx, var_B4
  loc_0048DF32: push edx
  loc_0048DF33: push 00000003h
  loc_0048DF35: call [0040104Ch] ; __vbaFreeVarList
  loc_0048DF3B: add esp, 00000010h
  loc_0048DF3E: mov var_4, 0000000Bh
  loc_0048DF45: mov eax, arg_C
  loc_0048DF48: mov var_13C, eax
  loc_0048DF4E: mov var_144, 00004008h
  loc_0048DF58: push 00000004h
  loc_0048DF5A: lea ecx, var_144
  loc_0048DF60: push ecx
  loc_0048DF61: lea edx, var_B4
  loc_0048DF67: push edx
  loc_0048DF68: call [00401340h] ; rtcLeftCharVar
  loc_0048DF6E: lea eax, var_B4
  loc_0048DF74: push eax
  loc_0048DF75: call [00401354h] ; __vbaI2ErrVar
  loc_0048DF7B: mov var_70, ax
  loc_0048DF7F: lea ecx, var_B4
  loc_0048DF85: push ecx
  loc_0048DF86: lea edx, var_B4
  loc_0048DF8C: push edx
  loc_0048DF8D: push 00000002h
  loc_0048DF8F: call [0040104Ch] ; __vbaFreeVarList
  loc_0048DF95: add esp, 0000000Ch
  loc_0048DF98: mov var_4, 0000000Eh
  loc_0048DF9F: mov ax, var_74
  loc_0048DFA3: sub ax, 0009h
  loc_0048DFA7: jo 0048F49Dh
  loc_0048DFAD: mov var_AC, ax
  loc_0048DFB4: mov var_B4, 00000002h
  loc_0048DFBE: lea ecx, var_74
  loc_0048DFC1: mov var_14C, ecx
  loc_0048DFC7: mov var_154, 00004002h
  loc_0048DFD1: xor edx, edx
  loc_0048DFD3: cmp var_74, 000Ah
  loc_0048DFD8: setl dl
  loc_0048DFDB: neg edx
  loc_0048DFDD: mov var_13C, dx
  loc_0048DFE4: mov var_144, 0000000Bh
  loc_0048DFEE: lea eax, var_B4
  loc_0048DFF4: push eax
  loc_0048DFF5: lea ecx, var_154
  loc_0048DFFB: push ecx
  loc_0048DFFC: lea edx, var_144
  loc_0048E002: push edx
  loc_0048E003: lea eax, var_C4
  loc_0048E009: push eax
  loc_0048E00A: call [004012C0h] ; rtcImmediateIf
  loc_0048E010: lea ecx, var_C4
  loc_0048E016: push ecx
  loc_0048E017: call [0040127Ch] ; __vbaI2Var
  loc_0048E01D: mov var_94, ax
  loc_0048E024: lea edx, var_C4
  loc_0048E02A: push edx
  loc_0048E02B: lea eax, var_B4
  loc_0048E031: push eax
  loc_0048E032: lea ecx, var_144
  loc_0048E038: push ecx
  loc_0048E039: push 00000003h
  loc_0048E03B: call [0040104Ch] ; __vbaFreeVarList
  loc_0048E041: add esp, 00000010h
  loc_0048E044: mov var_4, 00000010h
  loc_0048E04B: mov edx, 00418F58h
  loc_0048E050: lea ecx, var_90
  loc_0048E056: call [004012B8h] ; __vbaStrCopy
  loc_0048E05C: mov var_4, 00000012h
  loc_0048E063: mov edx, arg_C
  loc_0048E066: mov eax, [edx]
  loc_0048E068: push eax
  loc_0048E069: call [0040103Ch] ; __vbaLenBstr
  loc_0048E06F: mov ecx, eax
  loc_0048E071: call [004011A8h] ; __vbaI2I4
  loc_0048E077: mov var_1F4, ax
  loc_0048E07E: mov var_1F0, 0001h
  loc_0048E087: mov var_68, 0001h
  loc_0048E08D: jmp 0048E0A4h
  loc_0048E08F: mov cx, var_68
  loc_0048E093: add cx, var_1F0
  loc_0048E09A: jo 0048F49Dh
  loc_0048E0A0: mov var_68, cx
  loc_0048E0A4: mov dx, var_68
  loc_0048E0A8: cmp dx, var_1F4
  loc_0048E0AF: jg 0048E20Dh
  loc_0048E0B5: mov var_4, 00000014h
  loc_0048E0BC: mov var_AC, 00000001h
  loc_0048E0C6: mov var_B4, 00000002h
  loc_0048E0D0: mov eax, arg_C
  loc_0048E0D3: mov var_13C, eax
  loc_0048E0D9: mov var_144, 00004008h
  loc_0048E0E3: lea ecx, var_B4
  loc_0048E0E9: push ecx
  loc_0048E0EA: movsx edx, var_68
  loc_0048E0EE: push edx
  loc_0048E0EF: lea eax, var_144
  loc_0048E0F5: push eax
  loc_0048E0F6: lea ecx, var_C4
  loc_0048E0FC: push ecx
  loc_0048E0FD: call [00401164h] ; rtcMidCharVar
  loc_0048E103: mov edx, var_90
  loc_0048E109: mov var_16C, edx
  loc_0048E10F: mov var_174, 00000008h
  loc_0048E119: lea eax, var_C4
  loc_0048E11F: push eax
  loc_0048E120: call [00401354h] ; __vbaI2ErrVar
  loc_0048E126: add ax, var_94
  loc_0048E12D: jo 0048F49Dh
  loc_0048E133: mov var_CC, ax
  loc_0048E13A: mov var_D4, 00000002h
  loc_0048E144: push 00000001h
  loc_0048E146: lea ecx, var_D4
  loc_0048E14C: push ecx
  loc_0048E14D: lea edx, var_E4
  loc_0048E153: push edx
  loc_0048E154: call [00401364h] ; rtcRightCharVar
  loc_0048E15A: lea eax, var_174
  loc_0048E160: push eax
  loc_0048E161: lea ecx, var_E4
  loc_0048E167: push ecx
  loc_0048E168: lea edx, var_F4
  loc_0048E16E: push edx
  loc_0048E16F: call [0040126Ch] ; __vbaVarCat
  loc_0048E175: push eax
  loc_0048E176: call [00401040h] ; __vbaStrVarMove
  loc_0048E17C: mov edx, eax
  loc_0048E17E: lea ecx, var_90
  loc_0048E184: call [00401358h] ; __vbaStrMove
  loc_0048E18A: lea eax, var_F4
  loc_0048E190: push eax
  loc_0048E191: lea ecx, var_E4
  loc_0048E197: push ecx
  loc_0048E198: lea edx, var_D4
  loc_0048E19E: push edx
  loc_0048E19F: lea eax, var_C4
  loc_0048E1A5: push eax
  loc_0048E1A6: lea ecx, var_C4
  loc_0048E1AC: push ecx
  loc_0048E1AD: lea edx, var_B4
  loc_0048E1B3: push edx
  loc_0048E1B4: push 00000006h
  loc_0048E1B6: call [0040104Ch] ; __vbaFreeVarList
  loc_0048E1BC: add esp, 0000001Ch
  loc_0048E1BF: mov var_4, 00000016h
  loc_0048E1C6: cmp var_94, 0009h
  loc_0048E1CE: jnz 0048E1E2h
  loc_0048E1D0: mov var_4, 00000018h
  loc_0048E1D7: mov var_94, 0001h
  loc_0048E1E0: jmp 0048E201h
  loc_0048E1E2: mov var_4, 0000001Ch
  loc_0048E1E9: mov ax, var_94
  loc_0048E1F0: add ax, 0001h
  loc_0048E1F4: jo 0048F49Dh
  loc_0048E1FA: mov var_94, ax
  loc_0048E201: mov var_4, 00000020h
  loc_0048E208: jmp 0048E08Fh
  loc_0048E20D: mov var_4, 00000022h
  loc_0048E214: mov edx, var_90
  loc_0048E21A: mov ecx, arg_C
  loc_0048E21D: call [004012B8h] ; __vbaStrCopy
  loc_0048E223: mov var_4, 00000024h
  loc_0048E22A: mov var_14C, 00418F58h
  loc_0048E234: mov var_154, 00000008h
  loc_0048E23E: lea edx, var_154
  loc_0048E244: lea ecx, var_B4
  loc_0048E24A: call [0040130Ch] ; __vbaVarDup
  loc_0048E250: mov ecx, arg_C
  loc_0048E253: mov var_13C, ecx
  loc_0048E259: mov var_144, 00004008h
  loc_0048E263: lea edx, var_B4
  loc_0048E269: push edx
  loc_0048E26A: lea eax, var_144
  loc_0048E270: push eax
  loc_0048E271: lea ecx, var_C4
  loc_0048E277: push ecx
  loc_0048E278: call 0048F850h
  loc_0048E27D: lea edx, var_C4
  loc_0048E283: push edx
  loc_0048E284: call [0040127Ch] ; __vbaI2Var
  loc_0048E28A: mov var_6C, ax
  loc_0048E28E: lea eax, var_C4
  loc_0048E294: push eax
  loc_0048E295: lea ecx, var_B4
  loc_0048E29B: push ecx
  loc_0048E29C: push 00000002h
  loc_0048E29E: call [0040104Ch] ; __vbaFreeVarList
  loc_0048E2A4: add esp, 0000000Ch
  loc_0048E2A7: mov var_4, 00000026h
  loc_0048E2AE: cmp var_6C, 0001h
  loc_0048E2B3: jnz 0048E2C2h
  loc_0048E2B5: mov var_4, 00000027h
  loc_0048E2BC: mov var_6C, 0002h
  loc_0048E2C2: mov var_4, 0000002Ch
  loc_0048E2C9: mov edx, arg_C
  loc_0048E2CC: mov eax, [edx]
  loc_0048E2CE: push eax
  loc_0048E2CF: call [0040103Ch] ; __vbaLenBstr
  loc_0048E2D5: mov ecx, eax
  loc_0048E2D7: call [004011A8h] ; __vbaI2I4
  loc_0048E2DD: mov var_1FC, ax
  loc_0048E2E4: mov var_1F8, 0001h
  loc_0048E2ED: mov var_68, 0001h
  loc_0048E2F3: jmp 0048E30Ah
  loc_0048E2F5: mov cx, var_68
  loc_0048E2F9: add cx, var_1F8
  loc_0048E300: jo 0048F49Dh
  loc_0048E306: mov var_68, cx
  loc_0048E30A: mov dx, var_68
  loc_0048E30E: cmp dx, var_1FC
  loc_0048E315: jg 0048E3F6h
  loc_0048E31B: mov var_4, 0000002Eh
  loc_0048E322: mov var_AC, 00000001h
  loc_0048E32C: mov var_B4, 00000002h
  loc_0048E336: mov eax, arg_C
  loc_0048E339: mov var_13C, eax
  loc_0048E33F: mov var_144, 00004008h
  loc_0048E349: lea ecx, var_B4
  loc_0048E34F: push ecx
  loc_0048E350: movsx edx, var_68
  loc_0048E354: push edx
  loc_0048E355: lea eax, var_144
  loc_0048E35B: push eax
  loc_0048E35C: lea ecx, var_C4
  loc_0048E362: push ecx
  loc_0048E363: call [00401164h] ; rtcMidCharVar
  loc_0048E369: movsx edx, var_68
  loc_0048E36D: sub edx, 00000001h
  loc_0048E370: mov var_1E0, edx
  loc_0048E376: cmp var_1E0, 00000014h
  loc_0048E37D: jae 0048E38Bh
  loc_0048E37F: mov var_228, 00000000h
  loc_0048E389: jmp 0048E397h
  loc_0048E38B: call [00401188h] ; __vbaGenerateBoundsError
  loc_0048E391: mov var_228, eax
  loc_0048E397: lea eax, var_C4
  loc_0048E39D: push eax
  loc_0048E39E: lea ecx, var_98
  loc_0048E3A4: push ecx
  loc_0048E3A5: call [00401268h] ; __vbaStrVarVal
  loc_0048E3AB: push eax
  loc_0048E3AC: call [004013B0h] ; rtcR8ValFromBstr
  loc_0048E3B2: call [0040131Ch] ; __vbaFpI2
  loc_0048E3B8: mov edx, var_1E0
  loc_0048E3BE: mov ecx, var_50
  loc_0048E3C1: mov [ecx+edx*2], ax
  loc_0048E3C5: lea ecx, var_98
  loc_0048E3CB: call [004013A8h] ; __vbaFreeStr
  loc_0048E3D1: lea edx, var_C4
  loc_0048E3D7: push edx
  loc_0048E3D8: lea eax, var_B4
  loc_0048E3DE: push eax
  loc_0048E3DF: push 00000002h
  loc_0048E3E1: call [0040104Ch] ; __vbaFreeVarList
  loc_0048E3E7: add esp, 0000000Ch
  loc_0048E3EA: mov var_4, 00000030h
  loc_0048E3F1: jmp 0048E2F5h
  loc_0048E3F6: mov var_4, 00000033h
  loc_0048E3FD: mov var_BC, 00000000h
  loc_0048E407: mov var_C4, 0000000Bh
  loc_0048E411: mov var_AC, FFFFFFFFh
  loc_0048E41B: mov var_B4, 0000000Bh
  loc_0048E425: movsx ecx, var_74
  loc_0048E429: mov var_22C, ecx
  loc_0048E42F: fild real4 ptr var_22C
  loc_0048E435: fstp real8 ptr var_234
  loc_0048E43B: fld real8 ptr var_234
  loc_0048E441: cmp [004DC000h], 00000000h
  loc_0048E448: jnz 0048E452h
  loc_0048E44A: fdiv st0, real8 ptr [00403A10h]
  loc_0048E450: jmp 0048E463h
  loc_0048E452: push [00403A14h]
  loc_0048E458: push [00403A10h]
  loc_0048E45E: call 0040C6B4h ; _adj_fdiv_m64
  loc_0048E463: fnstsw ax
  loc_0048E465: test al, 0Dh
  loc_0048E467: jnz 0048F498h
  loc_0048E46D: call [00401140h] ; __vbaFpR8
  loc_0048E473: fstp real8 ptr var_23C
  loc_0048E479: movsx edx, var_74
  loc_0048E47D: mov var_240, edx
  loc_0048E483: fild real4 ptr var_240
  loc_0048E489: fstp real8 ptr var_248
  loc_0048E48F: fld real8 ptr var_248
  loc_0048E495: cmp [004DC000h], 00000000h
  loc_0048E49C: jnz 0048E4A6h
  loc_0048E49E: fdiv st0, real8 ptr [00403A10h]
  loc_0048E4A4: jmp 0048E4B7h
  loc_0048E4A6: push [00403A14h]
  loc_0048E4AC: push [00403A10h]
  loc_0048E4B2: call 0040C6B4h ; _adj_fdiv_m64
  loc_0048E4B7: fnstsw ax
  loc_0048E4B9: test al, 0Dh
  loc_0048E4BB: jnz 0048F498h
  loc_0048E4C1: call [00401394h] ; __vbaFPInt
  loc_0048E4C7: call [00401140h] ; __vbaFpR8
  loc_0048E4CD: fcomp real8 ptr var_23C
  loc_0048E4D3: fnstsw ax
  loc_0048E4D5: test ah, 40h
  loc_0048E4D8: jz 0048E4E6h
  loc_0048E4DA: mov var_24C, 00000001h
  loc_0048E4E4: jmp 0048E4F0h
  loc_0048E4E6: mov var_24C, 00000000h
  loc_0048E4F0: mov eax, var_24C
  loc_0048E4F6: neg eax
  loc_0048E4F8: mov var_13C, ax
  loc_0048E4FF: mov var_144, 0000000Bh
  loc_0048E509: lea ecx, var_C4
  loc_0048E50F: push ecx
  loc_0048E510: lea edx, var_B4
  loc_0048E516: push edx
  loc_0048E517: lea eax, var_144
  loc_0048E51D: push eax
  loc_0048E51E: lea ecx, var_D4
  loc_0048E524: push ecx
  loc_0048E525: call [004012C0h] ; rtcImmediateIf
  loc_0048E52B: lea edx, var_D4
  loc_0048E531: push edx
  loc_0048E532: call [00401120h] ; __vbaBoolVar
  loc_0048E538: mov var_28, ax
  loc_0048E53C: lea eax, var_D4
  loc_0048E542: push eax
  loc_0048E543: lea ecx, var_C4
  loc_0048E549: push ecx
  loc_0048E54A: lea edx, var_B4
  loc_0048E550: push edx
  loc_0048E551: lea eax, var_144
  loc_0048E557: push eax
  loc_0048E558: push 00000004h
  loc_0048E55A: call [0040104Ch] ; __vbaFreeVarList
  loc_0048E560: add esp, 00000014h
  loc_0048E563: mov var_4, 00000036h
  loc_0048E56A: mov cx, var_6C
  loc_0048E56E: mov var_7C, cx
  loc_0048E572: mov var_4, 00000038h
  loc_0048E579: mov var_EC, 00000001h
  loc_0048E583: mov var_F4, 00000002h
  loc_0048E58D: mov edx, arg_C
  loc_0048E590: mov eax, [edx]
  loc_0048E592: push eax
  loc_0048E593: call [0040103Ch] ; __vbaLenBstr
  loc_0048E599: mov var_DC, eax
  loc_0048E59F: mov var_E4, 00000003h
  loc_0048E5A9: lea ecx, var_28
  loc_0048E5AC: mov var_16C, ecx
  loc_0048E5B2: mov var_174, 0000400Bh
  loc_0048E5BC: lea edx, var_F4
  loc_0048E5C2: push edx
  loc_0048E5C3: lea eax, var_E4
  loc_0048E5C9: push eax
  loc_0048E5CA: lea ecx, var_174
  loc_0048E5D0: push ecx
  loc_0048E5D1: lea edx, var_104
  loc_0048E5D7: push edx
  loc_0048E5D8: call [004012C0h] ; rtcImmediateIf
  loc_0048E5DE: lea eax, var_104
  loc_0048E5E4: push eax
  loc_0048E5E5: call [0040127Ch] ; __vbaI2Var
  loc_0048E5EB: mov var_204, ax
  loc_0048E5F2: mov var_11C, FFFFFFFFh
  loc_0048E5FC: mov var_124, 00000002h
  loc_0048E606: mov var_10C, 00000001h
  loc_0048E610: mov var_114, 00000002h
  loc_0048E61A: lea ecx, var_28
  loc_0048E61D: mov var_19C, ecx
  loc_0048E623: mov var_1A4, 0000400Bh
  loc_0048E62D: lea edx, var_124
  loc_0048E633: push edx
  loc_0048E634: lea eax, var_114
  loc_0048E63A: push eax
  loc_0048E63B: lea ecx, var_1A4
  loc_0048E641: push ecx
  loc_0048E642: lea edx, var_134
  loc_0048E648: push edx
  loc_0048E649: call [004012C0h] ; rtcImmediateIf
  loc_0048E64F: lea eax, var_134
  loc_0048E655: push eax
  loc_0048E656: call [0040127Ch] ; __vbaI2Var
  loc_0048E65C: mov var_200, ax
  loc_0048E663: mov ecx, arg_C
  loc_0048E666: mov edx, [ecx]
  loc_0048E668: push edx
  loc_0048E669: call [0040103Ch] ; __vbaLenBstr
  loc_0048E66F: mov var_BC, eax
  loc_0048E675: mov var_C4, 00000003h
  loc_0048E67F: mov var_AC, 00000001h
  loc_0048E689: mov var_B4, 00000002h
  loc_0048E693: lea eax, var_28
  loc_0048E696: mov var_13C, eax
  loc_0048E69C: mov var_144, 0000400Bh
  loc_0048E6A6: lea ecx, var_C4
  loc_0048E6AC: push ecx
  loc_0048E6AD: lea edx, var_B4
  loc_0048E6B3: push edx
  loc_0048E6B4: lea eax, var_144
  loc_0048E6BA: push eax
  loc_0048E6BB: lea ecx, var_D4
  loc_0048E6C1: push ecx
  loc_0048E6C2: call [004012C0h] ; rtcImmediateIf
  loc_0048E6C8: lea edx, var_D4
  loc_0048E6CE: push edx
  loc_0048E6CF: call [0040127Ch] ; __vbaI2Var
  loc_0048E6D5: mov var_68, ax
  loc_0048E6D9: lea eax, var_D4
  loc_0048E6DF: push eax
  loc_0048E6E0: lea ecx, var_104
  loc_0048E6E6: push ecx
  loc_0048E6E7: lea edx, var_134
  loc_0048E6ED: push edx
  loc_0048E6EE: lea eax, var_124
  loc_0048E6F4: push eax
  loc_0048E6F5: lea ecx, var_114
  loc_0048E6FB: push ecx
  loc_0048E6FC: lea edx, var_F4
  loc_0048E702: push edx
  loc_0048E703: lea eax, var_E4
  loc_0048E709: push eax
  loc_0048E70A: lea ecx, var_C4
  loc_0048E710: push ecx
  loc_0048E711: lea edx, var_B4
  loc_0048E717: push edx
  loc_0048E718: push 00000009h
  loc_0048E71A: call [0040104Ch] ; __vbaFreeVarList
  loc_0048E720: add esp, 00000028h
  loc_0048E723: jmp 0048E73Ah
  loc_0048E725: mov ax, var_68
  loc_0048E729: add ax, var_200
  loc_0048E730: jo 0048F49Dh
  loc_0048E736: mov var_68, ax
  loc_0048E73A: mov cx, var_200
  loc_0048E741: sar cx, 0Fh
  loc_0048E745: xor cx, var_68
  loc_0048E749: mov dx, var_200
  loc_0048E750: sar dx, 0Fh
  loc_0048E754: xor dx, var_204
  loc_0048E75B: cmp cx, dx
  loc_0048E75E: jg 0048E867h
  loc_0048E764: mov var_4, 0000003Ah
  loc_0048E76B: movsx eax, var_68
  loc_0048E76F: sub eax, 00000001h
  loc_0048E772: mov var_1E0, eax
  loc_0048E778: cmp var_1E0, 00000014h
  loc_0048E77F: jae 0048E78Dh
  loc_0048E781: mov var_250, 00000000h
  loc_0048E78B: jmp 0048E799h
  loc_0048E78D: call [00401188h] ; __vbaGenerateBoundsError
  loc_0048E793: mov var_250, eax
  loc_0048E799: mov ecx, var_1E0
  loc_0048E79F: mov edx, var_34
  loc_0048E7A2: mov ax, var_7C
  loc_0048E7A6: mov [edx+ecx*2], ax
  loc_0048E7AA: mov var_4, 0000003Ch
  loc_0048E7B1: mov var_BC, 00000002h
  loc_0048E7BB: mov var_C4, 00000002h
  loc_0048E7C5: mov cx, var_7C
  loc_0048E7C9: add cx, 0001h
  loc_0048E7CD: jo 0048F49Dh
  loc_0048E7D3: mov var_AC, cx
  loc_0048E7DA: mov var_B4, 00000002h
  loc_0048E7E4: xor edx, edx
  loc_0048E7E6: cmp var_7C, 0009h
  loc_0048E7EB: setl dl
  loc_0048E7EE: neg edx
  loc_0048E7F0: mov var_13C, dx
  loc_0048E7F7: mov var_144, 0000000Bh
  loc_0048E801: lea eax, var_C4
  loc_0048E807: push eax
  loc_0048E808: lea ecx, var_B4
  loc_0048E80E: push ecx
  loc_0048E80F: lea edx, var_144
  loc_0048E815: push edx
  loc_0048E816: lea eax, var_D4
  loc_0048E81C: push eax
  loc_0048E81D: call [004012C0h] ; rtcImmediateIf
  loc_0048E823: lea ecx, var_D4
  loc_0048E829: push ecx
  loc_0048E82A: call [0040127Ch] ; __vbaI2Var
  loc_0048E830: mov var_7C, ax
  loc_0048E834: lea edx, var_D4
  loc_0048E83A: push edx
  loc_0048E83B: lea eax, var_C4
  loc_0048E841: push eax
  loc_0048E842: lea ecx, var_B4
  loc_0048E848: push ecx
  loc_0048E849: lea edx, var_144
  loc_0048E84F: push edx
  loc_0048E850: push 00000004h
  loc_0048E852: call [0040104Ch] ; __vbaFreeVarList
  loc_0048E858: add esp, 00000014h
  loc_0048E85B: mov var_4, 0000003Eh
  loc_0048E862: jmp 0048E725h
  loc_0048E867: mov var_4, 00000041h
  loc_0048E86E: mov edx, 00418F58h
  loc_0048E873: lea ecx, var_78
  loc_0048E876: call [004012B8h] ; __vbaStrCopy
  loc_0048E87C: mov var_4, 00000043h
  loc_0048E883: mov eax, arg_C
  loc_0048E886: mov ecx, [eax]
  loc_0048E888: push ecx
  loc_0048E889: call [0040103Ch] ; __vbaLenBstr
  loc_0048E88F: mov ecx, eax
  loc_0048E891: call [004011A8h] ; __vbaI2I4
  loc_0048E897: mov var_20C, ax
  loc_0048E89E: mov var_208, 0001h
  loc_0048E8A7: mov var_68, 0001h
  loc_0048E8AD: jmp 0048E8C4h
  loc_0048E8AF: mov dx, var_68
  loc_0048E8B3: add dx, var_208
  loc_0048E8BA: jo 0048F49Dh
  loc_0048E8C0: mov var_68, dx
  loc_0048E8C4: mov ax, var_68
  loc_0048E8C8: cmp ax, var_20C
  loc_0048E8CF: jg 0048E9ECh
  loc_0048E8D5: mov var_4, 00000045h
  loc_0048E8DC: mov ecx, var_78
  loc_0048E8DF: mov var_14C, ecx
  loc_0048E8E5: mov var_154, 00000008h
  loc_0048E8EF: movsx edx, var_68
  loc_0048E8F3: sub edx, 00000001h
  loc_0048E8F6: mov var_1E0, edx
  loc_0048E8FC: cmp var_1E0, 00000014h
  loc_0048E903: jae 0048E911h
  loc_0048E905: mov var_254, 00000000h
  loc_0048E90F: jmp 0048E91Dh
  loc_0048E911: call [00401188h] ; __vbaGenerateBoundsError
  loc_0048E917: mov var_254, eax
  loc_0048E91D: movsx eax, var_68
  loc_0048E921: sub eax, 00000001h
  loc_0048E924: mov var_1E4, eax
  loc_0048E92A: cmp var_1E4, 00000014h
  loc_0048E931: jae 0048E93Fh
  loc_0048E933: mov var_258, 00000000h
  loc_0048E93D: jmp 0048E94Bh
  loc_0048E93F: call [00401188h] ; __vbaGenerateBoundsError
  loc_0048E945: mov var_258, eax
  loc_0048E94B: mov ecx, var_1E0
  loc_0048E951: mov edx, var_50
  loc_0048E954: mov eax, var_1E4
  loc_0048E95A: mov esi, var_34
  loc_0048E95D: mov cx, [edx+ecx*2]
  loc_0048E961: imul cx, [esi+eax*2]
  loc_0048E966: jo 0048F49Dh
  loc_0048E96C: mov var_AC, cx
  loc_0048E973: mov var_B4, 00000002h
  loc_0048E97D: push 00000001h
  loc_0048E97F: lea edx, var_B4
  loc_0048E985: push edx
  loc_0048E986: lea eax, var_C4
  loc_0048E98C: push eax
  loc_0048E98D: call [00401364h] ; rtcRightCharVar
  loc_0048E993: lea ecx, var_154
  loc_0048E999: push ecx
  loc_0048E99A: lea edx, var_C4
  loc_0048E9A0: push edx
  loc_0048E9A1: lea eax, var_D4
  loc_0048E9A7: push eax
  loc_0048E9A8: call [0040126Ch] ; __vbaVarCat
  loc_0048E9AE: push eax
  loc_0048E9AF: call [00401040h] ; __vbaStrVarMove
  loc_0048E9B5: mov edx, eax
  loc_0048E9B7: lea ecx, var_78
  loc_0048E9BA: call [00401358h] ; __vbaStrMove
  loc_0048E9C0: lea ecx, var_D4
  loc_0048E9C6: push ecx
  loc_0048E9C7: lea edx, var_C4
  loc_0048E9CD: push edx
  loc_0048E9CE: lea eax, var_B4
  loc_0048E9D4: push eax
  loc_0048E9D5: push 00000003h
  loc_0048E9D7: call [0040104Ch] ; __vbaFreeVarList
  loc_0048E9DD: add esp, 00000010h
  loc_0048E9E0: mov var_4, 00000047h
  loc_0048E9E7: jmp 0048E8AFh
  loc_0048E9EC: mov var_4, 0000004Ah
  loc_0048E9F3: mov var_AC, 00000001h
  loc_0048E9FD: mov var_B4, 00000002h
  loc_0048EA07: lea ecx, var_78
  loc_0048EA0A: mov var_13C, ecx
  loc_0048EA10: mov var_144, 00004008h
  loc_0048EA1A: lea edx, var_B4
  loc_0048EA20: push edx
  loc_0048EA21: push 00000001h
  loc_0048EA23: lea eax, var_144
  loc_0048EA29: push eax
  loc_0048EA2A: lea ecx, var_C4
  loc_0048EA30: push ecx
  loc_0048EA31: call [00401164h] ; rtcMidCharVar
  loc_0048EA37: lea edx, var_C4
  loc_0048EA3D: push edx
  loc_0048EA3E: lea eax, var_98
  loc_0048EA44: push eax
  loc_0048EA45: call [00401268h] ; __vbaStrVarVal
  loc_0048EA4B: push eax
  loc_0048EA4C: call [004013B0h] ; rtcR8ValFromBstr
  loc_0048EA52: fstp real8 ptr var_1D4
  loc_0048EA58: mov var_CC, 00000001h
  loc_0048EA62: mov var_D4, 00000002h
  loc_0048EA6C: lea ecx, var_78
  loc_0048EA6F: mov var_15C, ecx
  loc_0048EA75: mov var_164, 00004008h
  loc_0048EA7F: lea edx, var_D4
  loc_0048EA85: push edx
  loc_0048EA86: push 00000002h
  loc_0048EA88: lea eax, var_164
  loc_0048EA8E: push eax
  loc_0048EA8F: lea ecx, var_E4
  loc_0048EA95: push ecx
  loc_0048EA96: call [00401164h] ; rtcMidCharVar
  loc_0048EA9C: lea edx, var_E4
  loc_0048EAA2: push edx
  loc_0048EAA3: lea eax, var_9C
  loc_0048EAA9: push eax
  loc_0048EAAA: call [00401268h] ; __vbaStrVarVal
  loc_0048EAB0: push eax
  loc_0048EAB1: call [004013B0h] ; rtcR8ValFromBstr
  loc_0048EAB7: fstp real8 ptr var_1DC
  loc_0048EABD: fld real8 ptr var_1D4
  loc_0048EAC3: fadd st0, real8 ptr var_1DC
  loc_0048EAC9: fstp real8 ptr var_EC
  loc_0048EACF: fnstsw ax
  loc_0048EAD1: test al, 0Dh
  loc_0048EAD3: jnz 0048F498h
  loc_0048EAD9: mov var_F4, 00000005h
  loc_0048EAE3: push 00000001h
  loc_0048EAE5: lea ecx, var_F4
  loc_0048EAEB: push ecx
  loc_0048EAEC: lea edx, var_104
  loc_0048EAF2: push edx
  loc_0048EAF3: call [00401364h] ; rtcRightCharVar
  loc_0048EAF9: lea eax, var_104
  loc_0048EAFF: push eax
  loc_0048EB00: call [00401040h] ; __vbaStrVarMove
  loc_0048EB06: mov edx, eax
  loc_0048EB08: lea ecx, var_24
  loc_0048EB0B: call [00401358h] ; __vbaStrMove
  loc_0048EB11: lea ecx, var_9C
  loc_0048EB17: push ecx
  loc_0048EB18: lea edx, var_98
  loc_0048EB1E: push edx
  loc_0048EB1F: push 00000002h
  loc_0048EB21: call [004012C8h] ; __vbaFreeStrList
  loc_0048EB27: add esp, 0000000Ch
  loc_0048EB2A: lea eax, var_104
  loc_0048EB30: push eax
  loc_0048EB31: lea ecx, var_F4
  loc_0048EB37: push ecx
  loc_0048EB38: lea edx, var_E4
  loc_0048EB3E: push edx
  loc_0048EB3F: lea eax, var_D4
  loc_0048EB45: push eax
  loc_0048EB46: lea ecx, var_C4
  loc_0048EB4C: push ecx
  loc_0048EB4D: lea edx, var_B4
  loc_0048EB53: push edx
  loc_0048EB54: push 00000006h
  loc_0048EB56: call [0040104Ch] ; __vbaFreeVarList
  loc_0048EB5C: add esp, 0000001Ch
  loc_0048EB5F: mov var_4, 0000004Ch
  loc_0048EB66: mov var_AC, 00000001h
  loc_0048EB70: mov var_B4, 00000002h
  loc_0048EB7A: lea eax, var_78
  loc_0048EB7D: mov var_13C, eax
  loc_0048EB83: mov var_144, 00004008h
  loc_0048EB8D: lea ecx, var_B4
  loc_0048EB93: push ecx
  loc_0048EB94: push 00000003h
  loc_0048EB96: lea edx, var_144
  loc_0048EB9C: push edx
  loc_0048EB9D: lea eax, var_C4
  loc_0048EBA3: push eax
  loc_0048EBA4: call [00401164h] ; rtcMidCharVar
  loc_0048EBAA: lea ecx, var_C4
  loc_0048EBB0: push ecx
  loc_0048EBB1: lea edx, var_98
  loc_0048EBB7: push edx
  loc_0048EBB8: call [00401268h] ; __vbaStrVarVal
  loc_0048EBBE: push eax
  loc_0048EBBF: call [004013B0h] ; rtcR8ValFromBstr
  loc_0048EBC5: fstp real8 ptr var_1D4
  loc_0048EBCB: mov var_CC, 00000001h
  loc_0048EBD5: mov var_D4, 00000002h
  loc_0048EBDF: lea eax, var_78
  loc_0048EBE2: mov var_15C, eax
  loc_0048EBE8: mov var_164, 00004008h
  loc_0048EBF2: lea ecx, var_D4
  loc_0048EBF8: push ecx
  loc_0048EBF9: push 00000004h
  loc_0048EBFB: lea edx, var_164
  loc_0048EC01: push edx
  loc_0048EC02: lea eax, var_E4
  loc_0048EC08: push eax
  loc_0048EC09: call [00401164h] ; rtcMidCharVar
  loc_0048EC0F: lea ecx, var_E4
  loc_0048EC15: push ecx
  loc_0048EC16: lea edx, var_9C
  loc_0048EC1C: push edx
  loc_0048EC1D: call [00401268h] ; __vbaStrVarVal
  loc_0048EC23: push eax
  loc_0048EC24: call [004013B0h] ; rtcR8ValFromBstr
  loc_0048EC2A: fstp real8 ptr var_1DC
  loc_0048EC30: mov eax, var_24
  loc_0048EC33: mov var_18C, eax
  loc_0048EC39: mov var_194, 00000008h
  loc_0048EC43: fld real8 ptr var_1D4
  loc_0048EC49: fadd st0, real8 ptr var_1DC
  loc_0048EC4F: fstp real8 ptr var_EC
  loc_0048EC55: fnstsw ax
  loc_0048EC57: test al, 0Dh
  loc_0048EC59: jnz 0048F498h
  loc_0048EC5F: mov var_F4, 00000005h
  loc_0048EC69: push 00000001h
  loc_0048EC6B: lea ecx, var_F4
  loc_0048EC71: push ecx
  loc_0048EC72: lea edx, var_104
  loc_0048EC78: push edx
  loc_0048EC79: call [00401364h] ; rtcRightCharVar
  loc_0048EC7F: lea eax, var_194
  loc_0048EC85: push eax
  loc_0048EC86: lea ecx, var_104
  loc_0048EC8C: push ecx
  loc_0048EC8D: lea edx, var_114
  loc_0048EC93: push edx
  loc_0048EC94: call [0040126Ch] ; __vbaVarCat
  loc_0048EC9A: push eax
  loc_0048EC9B: call [00401040h] ; __vbaStrVarMove
  loc_0048ECA1: mov edx, eax
  loc_0048ECA3: lea ecx, var_24
  loc_0048ECA6: call [00401358h] ; __vbaStrMove
  loc_0048ECAC: lea eax, var_9C
  loc_0048ECB2: push eax
  loc_0048ECB3: lea ecx, var_98
  loc_0048ECB9: push ecx
  loc_0048ECBA: push 00000002h
  loc_0048ECBC: call [004012C8h] ; __vbaFreeStrList
  loc_0048ECC2: add esp, 0000000Ch
  loc_0048ECC5: lea edx, var_114
  loc_0048ECCB: push edx
  loc_0048ECCC: lea eax, var_104
  loc_0048ECD2: push eax
  loc_0048ECD3: lea ecx, var_F4
  loc_0048ECD9: push ecx
  loc_0048ECDA: lea edx, var_E4
  loc_0048ECE0: push edx
  loc_0048ECE1: lea eax, var_D4
  loc_0048ECE7: push eax
  loc_0048ECE8: lea ecx, var_C4
  loc_0048ECEE: push ecx
  loc_0048ECEF: lea edx, var_B4
  loc_0048ECF5: push edx
  loc_0048ECF6: push 00000007h
  loc_0048ECF8: call [0040104Ch] ; __vbaFreeVarList
  loc_0048ECFE: add esp, 00000020h
  loc_0048ED01: mov var_4, 0000004Eh
  loc_0048ED08: mov eax, var_24
  loc_0048ED0B: mov var_15C, eax
  loc_0048ED11: mov var_164, 00000008h
  loc_0048ED1B: mov var_AC, 00000004h
  loc_0048ED25: mov var_B4, 00000002h
  loc_0048ED2F: lea ecx, var_78
  loc_0048ED32: mov var_13C, ecx
  loc_0048ED38: mov var_144, 00004008h
  loc_0048ED42: lea edx, var_B4
  loc_0048ED48: push edx
  loc_0048ED49: push 00000005h
  loc_0048ED4B: lea eax, var_144
  loc_0048ED51: push eax
  loc_0048ED52: lea ecx, var_C4
  loc_0048ED58: push ecx
  loc_0048ED59: call [00401164h] ; rtcMidCharVar
  loc_0048ED5F: lea edx, var_164
  loc_0048ED65: push edx
  loc_0048ED66: lea eax, var_C4
  loc_0048ED6C: push eax
  loc_0048ED6D: lea ecx, var_D4
  loc_0048ED73: push ecx
  loc_0048ED74: call [0040126Ch] ; __vbaVarCat
  loc_0048ED7A: push eax
  loc_0048ED7B: call [00401040h] ; __vbaStrVarMove
  loc_0048ED81: mov edx, eax
  loc_0048ED83: lea ecx, var_24
  loc_0048ED86: call [00401358h] ; __vbaStrMove
  loc_0048ED8C: lea edx, var_D4
  loc_0048ED92: push edx
  loc_0048ED93: lea eax, var_C4
  loc_0048ED99: push eax
  loc_0048ED9A: lea ecx, var_B4
  loc_0048EDA0: push ecx
  loc_0048EDA1: push 00000003h
  loc_0048EDA3: call [0040104Ch] ; __vbaFreeVarList
  loc_0048EDA9: add esp, 00000010h
  loc_0048EDAC: mov var_4, 00000050h
  loc_0048EDB3: mov var_AC, 00000001h
  loc_0048EDBD: mov var_B4, 00000002h
  loc_0048EDC7: lea edx, var_78
  loc_0048EDCA: mov var_13C, edx
  loc_0048EDD0: mov var_144, 00004008h
  loc_0048EDDA: lea eax, var_B4
  loc_0048EDE0: push eax
  loc_0048EDE1: push 00000009h
  loc_0048EDE3: lea ecx, var_144
  loc_0048EDE9: push ecx
  loc_0048EDEA: lea edx, var_C4
  loc_0048EDF0: push edx
  loc_0048EDF1: call [00401164h] ; rtcMidCharVar
  loc_0048EDF7: lea eax, var_C4
  loc_0048EDFD: push eax
  loc_0048EDFE: lea ecx, var_98
  loc_0048EE04: push ecx
  loc_0048EE05: call [00401268h] ; __vbaStrVarVal
  loc_0048EE0B: push eax
  loc_0048EE0C: call [004013B0h] ; rtcR8ValFromBstr
  loc_0048EE12: fstp real8 ptr var_1D4
  loc_0048EE18: mov var_CC, 00000001h
  loc_0048EE22: mov var_D4, 00000002h
  loc_0048EE2C: lea edx, var_78
  loc_0048EE2F: mov var_15C, edx
  loc_0048EE35: mov var_164, 00004008h
  loc_0048EE3F: lea eax, var_D4
  loc_0048EE45: push eax
  loc_0048EE46: push 0000000Ah
  loc_0048EE48: lea ecx, var_164
  loc_0048EE4E: push ecx
  loc_0048EE4F: lea edx, var_E4
  loc_0048EE55: push edx
  loc_0048EE56: call [00401164h] ; rtcMidCharVar
  loc_0048EE5C: lea eax, var_E4
  loc_0048EE62: push eax
  loc_0048EE63: lea ecx, var_9C
  loc_0048EE69: push ecx
  loc_0048EE6A: call [00401268h] ; __vbaStrVarVal
  loc_0048EE70: push eax
  loc_0048EE71: call [004013B0h] ; rtcR8ValFromBstr
  loc_0048EE77: fstp real8 ptr var_1DC
  loc_0048EE7D: mov edx, var_24
  loc_0048EE80: mov var_18C, edx
  loc_0048EE86: mov var_194, 00000008h
  loc_0048EE90: fld real8 ptr var_1D4
  loc_0048EE96: fadd st0, real8 ptr var_1DC
  loc_0048EE9C: fstp real8 ptr var_EC
  loc_0048EEA2: fnstsw ax
  loc_0048EEA4: test al, 0Dh
  loc_0048EEA6: jnz 0048F498h
  loc_0048EEAC: mov var_F4, 00000005h
  loc_0048EEB6: push 00000001h
  loc_0048EEB8: lea eax, var_F4
  loc_0048EEBE: push eax
  loc_0048EEBF: lea ecx, var_104
  loc_0048EEC5: push ecx
  loc_0048EEC6: call [00401364h] ; rtcRightCharVar
  loc_0048EECC: lea edx, var_194
  loc_0048EED2: push edx
  loc_0048EED3: lea eax, var_104
  loc_0048EED9: push eax
  loc_0048EEDA: lea ecx, var_114
  loc_0048EEE0: push ecx
  loc_0048EEE1: call [0040126Ch] ; __vbaVarCat
  loc_0048EEE7: push eax
  loc_0048EEE8: call [00401040h] ; __vbaStrVarMove
  loc_0048EEEE: mov edx, eax
  loc_0048EEF0: lea ecx, var_24
  loc_0048EEF3: call [00401358h] ; __vbaStrMove
  loc_0048EEF9: lea edx, var_9C
  loc_0048EEFF: push edx
  loc_0048EF00: lea eax, var_98
  loc_0048EF06: push eax
  loc_0048EF07: push 00000002h
  loc_0048EF09: call [004012C8h] ; __vbaFreeStrList
  loc_0048EF0F: add esp, 0000000Ch
  loc_0048EF12: lea ecx, var_114
  loc_0048EF18: push ecx
  loc_0048EF19: lea edx, var_104
  loc_0048EF1F: push edx
  loc_0048EF20: lea eax, var_F4
  loc_0048EF26: push eax
  loc_0048EF27: lea ecx, var_E4
  loc_0048EF2D: push ecx
  loc_0048EF2E: lea edx, var_D4
  loc_0048EF34: push edx
  loc_0048EF35: lea eax, var_C4
  loc_0048EF3B: push eax
  loc_0048EF3C: lea ecx, var_B4
  loc_0048EF42: push ecx
  loc_0048EF43: push 00000007h
  loc_0048EF45: call [0040104Ch] ; __vbaFreeVarList
  loc_0048EF4B: add esp, 00000020h
  loc_0048EF4E: mov var_4, 00000052h
  loc_0048EF55: mov var_AC, 00000001h
  loc_0048EF5F: mov var_B4, 00000002h
  loc_0048EF69: lea edx, var_78
  loc_0048EF6C: mov var_13C, edx
  loc_0048EF72: mov var_144, 00004008h
  loc_0048EF7C: lea eax, var_B4
  loc_0048EF82: push eax
  loc_0048EF83: push 0000000Bh
  loc_0048EF85: lea ecx, var_144
  loc_0048EF8B: push ecx
  loc_0048EF8C: lea edx, var_C4
  loc_0048EF92: push edx
  loc_0048EF93: call [00401164h] ; rtcMidCharVar
  loc_0048EF99: lea eax, var_C4
  loc_0048EF9F: push eax
  loc_0048EFA0: lea ecx, var_98
  loc_0048EFA6: push ecx
  loc_0048EFA7: call [00401268h] ; __vbaStrVarVal
  loc_0048EFAD: push eax
  loc_0048EFAE: call [004013B0h] ; rtcR8ValFromBstr
  loc_0048EFB4: fstp real8 ptr var_1D4
  loc_0048EFBA: mov var_CC, 00000001h
  loc_0048EFC4: mov var_D4, 00000002h
  loc_0048EFCE: lea edx, var_78
  loc_0048EFD1: mov var_15C, edx
  loc_0048EFD7: mov var_164, 00004008h
  loc_0048EFE1: lea eax, var_D4
  loc_0048EFE7: push eax
  loc_0048EFE8: push 0000000Ch
  loc_0048EFEA: lea ecx, var_164
  loc_0048EFF0: push ecx
  loc_0048EFF1: lea edx, var_E4
  loc_0048EFF7: push edx
  loc_0048EFF8: call [00401164h] ; rtcMidCharVar
  loc_0048EFFE: lea eax, var_E4
  loc_0048F004: push eax
  loc_0048F005: lea ecx, var_9C
  loc_0048F00B: push ecx
  loc_0048F00C: call [00401268h] ; __vbaStrVarVal
  loc_0048F012: push eax
  loc_0048F013: call [004013B0h] ; rtcR8ValFromBstr
  loc_0048F019: fstp real8 ptr var_1DC
  loc_0048F01F: mov edx, var_24
  loc_0048F022: mov var_18C, edx
  loc_0048F028: mov var_194, 00000008h
  loc_0048F032: fld real8 ptr var_1D4
  loc_0048F038: fadd st0, real8 ptr var_1DC
  loc_0048F03E: fstp real8 ptr var_EC
  loc_0048F044: fnstsw ax
  loc_0048F046: test al, 0Dh
  loc_0048F048: jnz 0048F498h
  loc_0048F04E: mov var_F4, 00000005h
  loc_0048F058: push 00000001h
  loc_0048F05A: lea eax, var_F4
  loc_0048F060: push eax
  loc_0048F061: lea ecx, var_104
  loc_0048F067: push ecx
  loc_0048F068: call [00401364h] ; rtcRightCharVar
  loc_0048F06E: lea edx, var_194
  loc_0048F074: push edx
  loc_0048F075: lea eax, var_104
  loc_0048F07B: push eax
  loc_0048F07C: lea ecx, var_114
  loc_0048F082: push ecx
  loc_0048F083: call [0040126Ch] ; __vbaVarCat
  loc_0048F089: push eax
  loc_0048F08A: call [00401040h] ; __vbaStrVarMove
  loc_0048F090: mov edx, eax
  loc_0048F092: lea ecx, var_24
  loc_0048F095: call [00401358h] ; __vbaStrMove
  loc_0048F09B: lea edx, var_9C
  loc_0048F0A1: push edx
  loc_0048F0A2: lea eax, var_98
  loc_0048F0A8: push eax
  loc_0048F0A9: push 00000002h
  loc_0048F0AB: call [004012C8h] ; __vbaFreeStrList
  loc_0048F0B1: add esp, 0000000Ch
  loc_0048F0B4: lea ecx, var_114
  loc_0048F0BA: push ecx
  loc_0048F0BB: lea edx, var_104
  loc_0048F0C1: push edx
  loc_0048F0C2: lea eax, var_F4
  loc_0048F0C8: push eax
  loc_0048F0C9: lea ecx, var_E4
  loc_0048F0CF: push ecx
  loc_0048F0D0: lea edx, var_D4
  loc_0048F0D6: push edx
  loc_0048F0D7: lea eax, var_C4
  loc_0048F0DD: push eax
  loc_0048F0DE: lea ecx, var_B4
  loc_0048F0E4: push ecx
  loc_0048F0E5: push 00000007h
  loc_0048F0E7: call [0040104Ch] ; __vbaFreeVarList
  loc_0048F0ED: add esp, 00000020h
  loc_0048F0F0: mov var_4, 00000054h
  loc_0048F0F7: mov edx, var_24
  loc_0048F0FA: mov var_13C, edx
  loc_0048F100: mov var_144, 00000008h
  loc_0048F10A: lea edx, var_144
  loc_0048F110: lea ecx, var_8C
  loc_0048F116: call [00401330h] ; __vbaVarCopy
  loc_0048F11C: jmp 0048F36Ch
  loc_0048F121: mov var_4, 00000057h
  loc_0048F128: mov edx, 0041CC90h ; "GeraSenhaMetaNEW"
  loc_0048F12D: lea ecx, var_9C
  loc_0048F133: call [004012B8h] ; __vbaStrCopy
  loc_0048F139: mov edx, 004184D8h ; "basSenhaMes"
  loc_0048F13E: lea ecx, var_98
  loc_0048F144: call [004012B8h] ; __vbaStrCopy
  loc_0048F14A: lea eax, var_9C
  loc_0048F150: push eax
  loc_0048F151: lea ecx, var_98
  loc_0048F157: push ecx
  loc_0048F158: call 004D89D0h
  loc_0048F15D: mov var_210, eax
  loc_0048F163: lea edx, var_9C
  loc_0048F169: push edx
  loc_0048F16A: lea eax, var_98
  loc_0048F170: push eax
  loc_0048F171: push 00000002h
  loc_0048F173: call [004012C8h] ; __vbaFreeStrList
  loc_0048F179: add esp, 0000000Ch
  loc_0048F17C: mov ecx, var_210
  loc_0048F182: mov var_25C, ecx
  loc_0048F188: cmp var_25C, 00000003h
  loc_0048F18F: jz 0048F1B5h
  loc_0048F191: cmp var_25C, 00000004h
  loc_0048F198: jz 0048F34Ch
  loc_0048F19E: cmp var_25C, 00000005h
  loc_0048F1A5: jz 0048F35Dh
  loc_0048F1AB: jmp 0048F36Ch
  loc_0048F1B0: jmp 0048F36Ch
  loc_0048F1B5: mov var_4, 00000059h
  loc_0048F1BC: call [004012DCh] ; rtcErrObj
  loc_0048F1C2: push eax
  loc_0048F1C3: lea edx, var_A4
  loc_0048F1C9: push edx
  loc_0048F1CA: call [004010FCh] ; __vbaObjSet
  loc_0048F1D0: mov var_1E8, eax
  loc_0048F1D6: mov var_DC, 80020004h
  loc_0048F1E0: mov var_E4, 0000000Ah
  loc_0048F1EA: mov var_CC, 80020004h
  loc_0048F1F4: mov var_D4, 0000000Ah
  loc_0048F1FE: mov var_BC, 80020004h
  loc_0048F208: mov var_C4, 0000000Ah
  loc_0048F212: mov var_AC, 80020004h
  loc_0048F21C: mov var_B4, 0000000Ah
  loc_0048F226: call [004012DCh] ; rtcErrObj
  loc_0048F22C: push eax
  loc_0048F22D: lea eax, var_A0
  loc_0048F233: push eax
  loc_0048F234: call [004010FCh] ; __vbaObjSet
  loc_0048F23A: mov var_1E0, eax
  loc_0048F240: lea ecx, var_1C8
  loc_0048F246: push ecx
  loc_0048F247: mov edx, var_1E0
  loc_0048F24D: mov eax, [edx]
  loc_0048F24F: mov ecx, var_1E0
  loc_0048F255: push ecx
  loc_0048F256: call [eax+0000001Ch]
  loc_0048F259: fnclex
  loc_0048F25B: mov var_1E4, eax
  loc_0048F261: cmp var_1E4, 00000000h
  loc_0048F268: jge 0048F28Dh
  loc_0048F26A: push 0000001Ch
  loc_0048F26C: push 004188D4h
  loc_0048F271: mov edx, var_1E0
  loc_0048F277: push edx
  loc_0048F278: mov eax, var_1E4
  loc_0048F27E: push eax
  loc_0048F27F: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048F285: mov var_260, eax
  loc_0048F28B: jmp 0048F297h
  loc_0048F28D: mov var_260, 00000000h
  loc_0048F297: lea ecx, var_E4
  loc_0048F29D: push ecx
  loc_0048F29E: lea edx, var_D4
  loc_0048F2A4: push edx
  loc_0048F2A5: lea eax, var_C4
  loc_0048F2AB: push eax
  loc_0048F2AC: lea ecx, var_B4
  loc_0048F2B2: push ecx
  loc_0048F2B3: mov edx, var_1C8
  loc_0048F2B9: push edx
  loc_0048F2BA: mov eax, var_1E8
  loc_0048F2C0: mov ecx, [eax]
  loc_0048F2C2: mov edx, var_1E8
  loc_0048F2C8: push edx
  loc_0048F2C9: call [ecx+00000044h]
  loc_0048F2CC: fnclex
  loc_0048F2CE: mov var_1EC, eax
  loc_0048F2D4: cmp var_1EC, 00000000h
  loc_0048F2DB: jge 0048F300h
  loc_0048F2DD: push 00000044h
  loc_0048F2DF: push 004188D4h
  loc_0048F2E4: mov eax, var_1E8
  loc_0048F2EA: push eax
  loc_0048F2EB: mov ecx, var_1EC
  loc_0048F2F1: push ecx
  loc_0048F2F2: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048F2F8: mov var_264, eax
  loc_0048F2FE: jmp 0048F30Ah
  loc_0048F300: mov var_264, 00000000h
  loc_0048F30A: lea edx, var_A4
  loc_0048F310: push edx
  loc_0048F311: lea eax, var_A0
  loc_0048F317: push eax
  loc_0048F318: push 00000002h
  loc_0048F31A: call [00401058h] ; __vbaFreeObjList
  loc_0048F320: add esp, 0000000Ch
  loc_0048F323: lea ecx, var_E4
  loc_0048F329: push ecx
  loc_0048F32A: lea edx, var_D4
  loc_0048F330: push edx
  loc_0048F331: lea eax, var_C4
  loc_0048F337: push eax
  loc_0048F338: lea ecx, var_B4
  loc_0048F33E: push ecx
  loc_0048F33F: push 00000004h
  loc_0048F341: call [0040104Ch] ; __vbaFreeVarList
  loc_0048F347: add esp, 00000014h
  loc_0048F34A: jmp 0048F36Ch
  loc_0048F34C: mov var_4, 0000005Bh
  loc_0048F353: push FFFFFFFEh
  loc_0048F355: call [0040107Ch] ; __vbaResume
  loc_0048F35B: jmp 0048F36Ch
  loc_0048F35D: mov var_4, 0000005Dh
  loc_0048F364: push FFFFFFFFh
  loc_0048F366: call [0040107Ch] ; __vbaResume
  loc_0048F36C: call [004010E0h] ; __vbaExitProc
  loc_0048F372: fwait
  loc_0048F373: push 0048F45Fh
  loc_0048F378: jmp 0048F410h
  loc_0048F37D: mov edx, var_10
  loc_0048F380: and edx, 00000004h
  loc_0048F383: test edx, edx
  loc_0048F385: jz 0048F393h
  loc_0048F387: lea ecx, var_8C
  loc_0048F38D: call [00401034h] ; __vbaFreeVar
  loc_0048F393: lea eax, var_9C
  loc_0048F399: push eax
  loc_0048F39A: lea ecx, var_98
  loc_0048F3A0: push ecx
  loc_0048F3A1: push 00000002h
  loc_0048F3A3: call [004012C8h] ; __vbaFreeStrList
  loc_0048F3A9: add esp, 0000000Ch
  loc_0048F3AC: lea edx, var_A4
  loc_0048F3B2: push edx
  loc_0048F3B3: lea eax, var_A0
  loc_0048F3B9: push eax
  loc_0048F3BA: push 00000002h
  loc_0048F3BC: call [00401058h] ; __vbaFreeObjList
  loc_0048F3C2: add esp, 0000000Ch
  loc_0048F3C5: lea ecx, var_134
  loc_0048F3CB: push ecx
  loc_0048F3CC: lea edx, var_124
  loc_0048F3D2: push edx
  loc_0048F3D3: lea eax, var_114
  loc_0048F3D9: push eax
  loc_0048F3DA: lea ecx, var_104
  loc_0048F3E0: push ecx
  loc_0048F3E1: lea edx, var_F4
  loc_0048F3E7: push edx
  loc_0048F3E8: lea eax, var_E4
  loc_0048F3EE: push eax
  loc_0048F3EF: lea ecx, var_D4
  loc_0048F3F5: push ecx
  loc_0048F3F6: lea edx, var_C4
  loc_0048F3FC: push edx
  loc_0048F3FD: lea eax, var_B4
  loc_0048F403: push eax
  loc_0048F404: push 00000009h
  loc_0048F406: call [0040104Ch] ; __vbaFreeVarList
  loc_0048F40C: add esp, 00000028h
  loc_0048F40F: ret
  loc_0048F410: lea ecx, var_24
  loc_0048F413: call [004013A8h] ; __vbaFreeStr
  loc_0048F419: lea ecx, var_40
  loc_0048F41C: mov var_1C8, ecx
  loc_0048F422: lea edx, var_1C8
  loc_0048F428: push edx
  loc_0048F429: push 00000000h
  loc_0048F42B: call [004010C4h] ; __vbaAryDestruct
  loc_0048F431: lea eax, var_5C
  loc_0048F434: mov var_1CC, eax
  loc_0048F43A: lea ecx, var_1CC
  loc_0048F440: push ecx
  loc_0048F441: push 00000000h
  loc_0048F443: call [004010C4h] ; __vbaAryDestruct
  loc_0048F449: lea ecx, var_78
  loc_0048F44C: call [004013A8h] ; __vbaFreeStr
  loc_0048F452: lea ecx, var_90
  loc_0048F458: call [004013A8h] ; __vbaFreeStr
  loc_0048F45E: ret
  loc_0048F45F: mov edx, arg_8
  loc_0048F462: mov eax, var_8C
  loc_0048F468: mov [edx], eax
  loc_0048F46A: mov ecx, var_88
  loc_0048F470: mov [edx+00000004h], ecx
  loc_0048F473: mov eax, var_84
  loc_0048F479: mov [edx+00000008h], eax
  loc_0048F47C: mov ecx, var_80
  loc_0048F47F: mov [edx+0000000Ch], ecx
  loc_0048F482: mov eax, arg_8
  loc_0048F485: mov ecx, var_20
  loc_0048F488: mov fs:[00000000h], ecx
  loc_0048F48F: pop edi
  loc_0048F490: pop esi
  loc_0048F491: pop ebx
  loc_0048F492: mov esp, ebp
  loc_0048F494: pop ebp
  loc_0048F495: retn 0008h
End Sub

Private Sub Proc_8_4_48F4B0() '48F4B0
  loc_0048F4B0: push ebp
  loc_0048F4B1: mov ebp, esp
  loc_0048F4B3: sub esp, 00000018h
  loc_0048F4B6: push 0040C696h ; __vbaExceptHandler
  loc_0048F4BB: mov eax, fs:[00000000h]
  loc_0048F4C1: push eax
  loc_0048F4C2: mov fs:[00000000h], esp
  loc_0048F4C9: mov eax, 000000DCh
  loc_0048F4CE: call 0040C690h ; __vbaChkstk
  loc_0048F4D3: push ebx
  loc_0048F4D4: push esi
  loc_0048F4D5: push edi
  loc_0048F4D6: mov var_18, esp
  loc_0048F4D9: mov var_14, 00403A18h ; "|"
  loc_0048F4E0: mov var_10, 00000000h
  loc_0048F4E7: mov var_C, 00000000h
  loc_0048F4EE: mov var_4, 00000001h
  loc_0048F4F5: mov var_4, 00000002h
  loc_0048F4FC: push 00000001h
  loc_0048F4FE: call [004010F8h] ; __vbaOnError
  loc_0048F504: mov var_4, 00000004h
  loc_0048F50B: mov var_88, 0041CCE8h
  loc_0048F515: mov var_90, 00000008h
  loc_0048F51F: lea edx, var_90
  loc_0048F525: lea ecx, var_50
  loc_0048F528: call [0040130Ch] ; __vbaVarDup
  loc_0048F52E: lea eax, var_50
  loc_0048F531: push eax
  loc_0048F532: mov ecx, arg_10
  loc_0048F535: movsx edx, [ecx]
  loc_0048F538: push edx
  loc_0048F539: call [00401234h] ; rtcStringBstr
  loc_0048F53F: mov edx, eax
  loc_0048F541: lea ecx, var_34
  loc_0048F544: call [00401358h] ; __vbaStrMove
  loc_0048F54A: mov eax, var_34
  loc_0048F54D: mov var_F0, eax
  loc_0048F553: mov var_34, 00000000h
  loc_0048F55A: mov ecx, var_F0
  loc_0048F560: mov var_58, ecx
  loc_0048F563: mov var_60, 00000008h
  loc_0048F56A: push 00000001h
  loc_0048F56C: push 00000001h
  loc_0048F56E: lea edx, var_60
  loc_0048F571: push edx
  loc_0048F572: mov eax, arg_C
  loc_0048F575: push eax
  loc_0048F576: call [00401374h] ; rtcBstrFromFormatVar
  loc_0048F57C: mov var_68, eax
  loc_0048F57F: mov var_70, 00000008h
  loc_0048F586: lea edx, var_70
  loc_0048F589: lea ecx, var_30
  loc_0048F58C: call [00401028h] ; __vbaVarMove
  loc_0048F592: lea ecx, var_34
  loc_0048F595: call [004013A8h] ; __vbaFreeStr
  loc_0048F59B: lea ecx, var_60
  loc_0048F59E: push ecx
  loc_0048F59F: lea edx, var_50
  loc_0048F5A2: push edx
  loc_0048F5A3: push 00000002h
  loc_0048F5A5: call [0040104Ch] ; __vbaFreeVarList
  loc_0048F5AB: add esp, 0000000Ch
  loc_0048F5AE: jmp 0048F7B0h
  loc_0048F5B3: mov var_4, 00000007h
  loc_0048F5BA: mov edx, 0041CCD4h ; "StrZero"
  loc_0048F5BF: lea ecx, var_38
  loc_0048F5C2: call [004012B8h] ; __vbaStrCopy
  loc_0048F5C8: mov edx, 004184D8h ; "basSenhaMes"
  loc_0048F5CD: lea ecx, var_34
  loc_0048F5D0: call [004012B8h] ; __vbaStrCopy
  loc_0048F5D6: lea eax, var_38
  loc_0048F5D9: push eax
  loc_0048F5DA: lea ecx, var_34
  loc_0048F5DD: push ecx
  loc_0048F5DE: call 004D89D0h
  loc_0048F5E3: mov var_D8, eax
  loc_0048F5E9: lea edx, var_38
  loc_0048F5EC: push edx
  loc_0048F5ED: lea eax, var_34
  loc_0048F5F0: push eax
  loc_0048F5F1: push 00000002h
  loc_0048F5F3: call [004012C8h] ; __vbaFreeStrList
  loc_0048F5F9: add esp, 0000000Ch
  loc_0048F5FC: mov ecx, var_D8
  loc_0048F602: mov var_F4, ecx
  loc_0048F608: cmp var_F4, 00000003h
  loc_0048F60F: jz 0048F635h
  loc_0048F611: cmp var_F4, 00000004h
  loc_0048F618: jz 0048F790h
  loc_0048F61E: cmp var_F4, 00000005h
  loc_0048F625: jz 0048F7A1h
  loc_0048F62B: jmp 0048F7B0h
  loc_0048F630: jmp 0048F7B0h
  loc_0048F635: mov var_4, 00000009h
  loc_0048F63C: call [004012DCh] ; rtcErrObj
  loc_0048F642: push eax
  loc_0048F643: lea edx, var_40
  loc_0048F646: push edx
  loc_0048F647: call [004010FCh] ; __vbaObjSet
  loc_0048F64D: mov var_D0, eax
  loc_0048F653: mov var_78, 80020004h
  loc_0048F65A: mov var_80, 0000000Ah
  loc_0048F661: mov var_68, 80020004h
  loc_0048F668: mov var_70, 0000000Ah
  loc_0048F66F: mov var_58, 80020004h
  loc_0048F676: mov var_60, 0000000Ah
  loc_0048F67D: mov var_48, 80020004h
  loc_0048F684: mov var_50, 0000000Ah
  loc_0048F68B: call [004012DCh] ; rtcErrObj
  loc_0048F691: push eax
  loc_0048F692: lea eax, var_3C
  loc_0048F695: push eax
  loc_0048F696: call [004010FCh] ; __vbaObjSet
  loc_0048F69C: mov var_C8, eax
  loc_0048F6A2: lea ecx, var_C4
  loc_0048F6A8: push ecx
  loc_0048F6A9: mov edx, var_C8
  loc_0048F6AF: mov eax, [edx]
  loc_0048F6B1: mov ecx, var_C8
  loc_0048F6B7: push ecx
  loc_0048F6B8: call [eax+0000001Ch]
  loc_0048F6BB: fnclex
  loc_0048F6BD: mov var_CC, eax
  loc_0048F6C3: cmp var_CC, 00000000h
  loc_0048F6CA: jge 0048F6EFh
  loc_0048F6CC: push 0000001Ch
  loc_0048F6CE: push 004188D4h
  loc_0048F6D3: mov edx, var_C8
  loc_0048F6D9: push edx
  loc_0048F6DA: mov eax, var_CC
  loc_0048F6E0: push eax
  loc_0048F6E1: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048F6E7: mov var_F8, eax
  loc_0048F6ED: jmp 0048F6F9h
  loc_0048F6EF: mov var_F8, 00000000h
  loc_0048F6F9: lea ecx, var_80
  loc_0048F6FC: push ecx
  loc_0048F6FD: lea edx, var_70
  loc_0048F700: push edx
  loc_0048F701: lea eax, var_60
  loc_0048F704: push eax
  loc_0048F705: lea ecx, var_50
  loc_0048F708: push ecx
  loc_0048F709: mov edx, var_C4
  loc_0048F70F: push edx
  loc_0048F710: mov eax, var_D0
  loc_0048F716: mov ecx, [eax]
  loc_0048F718: mov edx, var_D0
  loc_0048F71E: push edx
  loc_0048F71F: call [ecx+00000044h]
  loc_0048F722: fnclex
  loc_0048F724: mov var_D4, eax
  loc_0048F72A: cmp var_D4, 00000000h
  loc_0048F731: jge 0048F756h
  loc_0048F733: push 00000044h
  loc_0048F735: push 004188D4h
  loc_0048F73A: mov eax, var_D0
  loc_0048F740: push eax
  loc_0048F741: mov ecx, var_D4
  loc_0048F747: push ecx
  loc_0048F748: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048F74E: mov var_FC, eax
  loc_0048F754: jmp 0048F760h
  loc_0048F756: mov var_FC, 00000000h
  loc_0048F760: lea edx, var_40
  loc_0048F763: push edx
  loc_0048F764: lea eax, var_3C
  loc_0048F767: push eax
  loc_0048F768: push 00000002h
  loc_0048F76A: call [00401058h] ; __vbaFreeObjList
  loc_0048F770: add esp, 0000000Ch
  loc_0048F773: lea ecx, var_80
  loc_0048F776: push ecx
  loc_0048F777: lea edx, var_70
  loc_0048F77A: push edx
  loc_0048F77B: lea eax, var_60
  loc_0048F77E: push eax
  loc_0048F77F: lea ecx, var_50
  loc_0048F782: push ecx
  loc_0048F783: push 00000004h
  loc_0048F785: call [0040104Ch] ; __vbaFreeVarList
  loc_0048F78B: add esp, 00000014h
  loc_0048F78E: jmp 0048F7B0h
  loc_0048F790: mov var_4, 0000000Bh
  loc_0048F797: push FFFFFFFEh
  loc_0048F799: call [0040107Ch] ; __vbaResume
  loc_0048F79F: jmp 0048F7B0h
  loc_0048F7A1: mov var_4, 0000000Dh
  loc_0048F7A8: push FFFFFFFFh
  loc_0048F7AA: call [0040107Ch] ; __vbaResume
  loc_0048F7B0: call [004010E0h] ; __vbaExitProc
  loc_0048F7B6: push 0048F813h
  loc_0048F7BB: jmp 0048F812h
  loc_0048F7BD: mov edx, var_10
  loc_0048F7C0: and edx, 00000004h
  loc_0048F7C3: test edx, edx
  loc_0048F7C5: jz 0048F7D0h
  loc_0048F7C7: lea ecx, var_30
  loc_0048F7CA: call [00401034h] ; __vbaFreeVar
  loc_0048F7D0: lea eax, var_38
  loc_0048F7D3: push eax
  loc_0048F7D4: lea ecx, var_34
  loc_0048F7D7: push ecx
  loc_0048F7D8: push 00000002h
  loc_0048F7DA: call [004012C8h] ; __vbaFreeStrList
  loc_0048F7E0: add esp, 0000000Ch
  loc_0048F7E3: lea edx, var_40
  loc_0048F7E6: push edx
  loc_0048F7E7: lea eax, var_3C
  loc_0048F7EA: push eax
  loc_0048F7EB: push 00000002h
  loc_0048F7ED: call [00401058h] ; __vbaFreeObjList
  loc_0048F7F3: add esp, 0000000Ch
  loc_0048F7F6: lea ecx, var_80
  loc_0048F7F9: push ecx
  loc_0048F7FA: lea edx, var_70
  loc_0048F7FD: push edx
  loc_0048F7FE: lea eax, var_60
  loc_0048F801: push eax
  loc_0048F802: lea ecx, var_50
  loc_0048F805: push ecx
  loc_0048F806: push 00000004h
  loc_0048F808: call [0040104Ch] ; __vbaFreeVarList
  loc_0048F80E: add esp, 00000014h
  loc_0048F811: ret
  loc_0048F812: ret
  loc_0048F813: mov edx, arg_8
  loc_0048F816: mov eax, var_30
  loc_0048F819: mov [edx], eax
  loc_0048F81B: mov ecx, var_2C
  loc_0048F81E: mov [edx+00000004h], ecx
  loc_0048F821: mov eax, var_28
  loc_0048F824: mov [edx+00000008h], eax
  loc_0048F827: mov ecx, var_24
  loc_0048F82A: mov [edx+0000000Ch], ecx
  loc_0048F82D: mov eax, arg_8
  loc_0048F830: mov ecx, var_20
  loc_0048F833: mov fs:[00000000h], ecx
  loc_0048F83A: pop edi
  loc_0048F83B: pop esi
  loc_0048F83C: pop ebx
  loc_0048F83D: mov esp, ebp
  loc_0048F83F: pop ebp
  loc_0048F840: retn 000Ch
End Sub

Private Sub Proc_8_5_48F850() '48F850
  loc_0048F850: push ebp
  loc_0048F851: mov ebp, esp
  loc_0048F853: sub esp, 00000018h
  loc_0048F856: push 0040C696h ; __vbaExceptHandler
  loc_0048F85B: mov eax, fs:[00000000h]
  loc_0048F861: push eax
  loc_0048F862: mov fs:[00000000h], esp
  loc_0048F869: mov eax, 00000100h
  loc_0048F86E: call 0040C690h ; __vbaChkstk
  loc_0048F873: push ebx
  loc_0048F874: push esi
  loc_0048F875: push edi
  loc_0048F876: mov var_18, esp
  loc_0048F879: mov var_14, 00403AB8h ; "|"
  loc_0048F880: mov var_10, 00000000h
  loc_0048F887: mov var_C, 00000000h
  loc_0048F88E: mov var_4, 00000001h
  loc_0048F895: mov var_4, 00000002h
  loc_0048F89C: push 00000001h
  loc_0048F89E: call [004010F8h] ; __vbaOnError
  loc_0048F8A4: mov var_4, 00000006h
  loc_0048F8AB: mov var_38, 0002h
  loc_0048F8B1: mov var_4, 00000008h
  loc_0048F8B8: mov var_24, 0000h
  loc_0048F8BE: mov var_4, 0000000Ah
  loc_0048F8C5: mov var_F0, 0001h
  loc_0048F8CE: mov var_EC, FFFFFFh
  loc_0048F8D7: mov edx, arg_C
  loc_0048F8DA: lea ecx, var_A4
  loc_0048F8E0: call [0040102Ch] ; __vbaVarVargNofree
  loc_0048F8E6: push eax
  loc_0048F8E7: lea eax, var_64
  loc_0048F8EA: push eax
  loc_0048F8EB: call [004010B4h] ; __vbaLenVar
  loc_0048F8F1: push eax
  loc_0048F8F2: call [0040127Ch] ; __vbaI2Var
  loc_0048F8F8: mov var_44, ax
  loc_0048F8FC: jmp 0048F913h
  loc_0048F8FE: mov cx, var_44
  loc_0048F902: add cx, var_EC
  loc_0048F909: jo 0048FE96h
  loc_0048F90F: mov var_44, cx
  loc_0048F913: mov dx, var_44
  loc_0048F917: cmp dx, var_F0
  loc_0048F91E: jl 0048FA6Fh
  loc_0048F924: mov var_4, 0000000Ch
  loc_0048F92B: mov var_5C, 00000001h
  loc_0048F932: mov var_64, 00000002h
  loc_0048F939: lea eax, var_64
  loc_0048F93C: push eax
  loc_0048F93D: movsx ecx, var_44
  loc_0048F941: push ecx
  loc_0048F942: mov edx, arg_C
  loc_0048F945: push edx
  loc_0048F946: lea eax, var_74
  loc_0048F949: push eax
  loc_0048F94A: call [00401164h] ; rtcMidCharVar
  loc_0048F950: lea ecx, var_74
  loc_0048F953: push ecx
  loc_0048F954: lea edx, var_48
  loc_0048F957: push edx
  loc_0048F958: call [00401268h] ; __vbaStrVarVal
  loc_0048F95E: push eax
  loc_0048F95F: call [004013B0h] ; rtcR8ValFromBstr
  loc_0048F965: movsx eax, var_38
  loc_0048F969: mov var_10C, eax
  loc_0048F96F: fild real4 ptr var_10C
  loc_0048F975: fstp real8 ptr var_114
  loc_0048F97B: fmul st0, real8 ptr var_114
  loc_0048F981: fnstsw ax
  loc_0048F983: test al, 0Dh
  loc_0048F985: jnz 0048FE91h
  loc_0048F98B: call [0040131Ch] ; __vbaFpI2
  loc_0048F991: mov var_40, ax
  loc_0048F995: lea ecx, var_48
  loc_0048F998: call [004013A8h] ; __vbaFreeStr
  loc_0048F99E: lea ecx, var_74
  loc_0048F9A1: push ecx
  loc_0048F9A2: lea edx, var_64
  loc_0048F9A5: push edx
  loc_0048F9A6: push 00000002h
  loc_0048F9A8: call [0040104Ch] ; __vbaFreeVarList
  loc_0048F9AE: add esp, 0000000Ch
  loc_0048F9B1: mov var_4, 0000000Eh
  loc_0048F9B8: mov ax, var_24
  loc_0048F9BC: add ax, var_40
  loc_0048F9C0: jo 0048FE96h
  loc_0048F9C6: mov var_24, ax
  loc_0048F9CA: mov var_4, 00000010h
  loc_0048F9D1: mov cx, var_38
  loc_0048F9D5: add cx, 0001h
  loc_0048F9D9: jo 0048FE96h
  loc_0048F9DF: mov var_6C, cx
  loc_0048F9E3: mov var_74, 00000002h
  loc_0048F9EA: mov var_5C, 00000002h
  loc_0048F9F1: mov var_64, 00000002h
  loc_0048F9F8: xor edx, edx
  loc_0048F9FA: cmp var_38, 0009h
  loc_0048F9FF: setz dl
  loc_0048FA02: neg edx
  loc_0048FA04: mov var_9C, dx
  loc_0048FA0B: mov var_A4, 0000000Bh
  loc_0048FA15: lea eax, var_74
  loc_0048FA18: push eax
  loc_0048FA19: lea ecx, var_64
  loc_0048FA1C: push ecx
  loc_0048FA1D: lea edx, var_A4
  loc_0048FA23: push edx
  loc_0048FA24: lea eax, var_84
  loc_0048FA2A: push eax
  loc_0048FA2B: call [004012C0h] ; rtcImmediateIf
  loc_0048FA31: lea ecx, var_84
  loc_0048FA37: push ecx
  loc_0048FA38: call [0040127Ch] ; __vbaI2Var
  loc_0048FA3E: mov var_38, ax
  loc_0048FA42: lea edx, var_84
  loc_0048FA48: push edx
  loc_0048FA49: lea eax, var_74
  loc_0048FA4C: push eax
  loc_0048FA4D: lea ecx, var_64
  loc_0048FA50: push ecx
  loc_0048FA51: lea edx, var_A4
  loc_0048FA57: push edx
  loc_0048FA58: push 00000004h
  loc_0048FA5A: call [0040104Ch] ; __vbaFreeVarList
  loc_0048FA60: add esp, 00000014h
  loc_0048FA63: mov var_4, 00000012h
  loc_0048FA6A: jmp 0048F8FEh
  loc_0048FA6F: mov var_4, 00000015h
  loc_0048FA76: mov ax, var_24
  loc_0048FA7A: cwd
  loc_0048FA7C: mov cx, 000Bh
  loc_0048FA80: idiv cx
  loc_0048FA83: mov var_3C, dx
  loc_0048FA87: mov var_4, 00000017h
  loc_0048FA8E: mov dx, 000Bh
  loc_0048FA92: sub dx, var_3C
  loc_0048FA96: jo 0048FE96h
  loc_0048FA9C: mov var_3C, dx
  loc_0048FAA0: mov var_4, 00000019h
  loc_0048FAA7: mov var_AC, 0041CD08h ; "#"
  loc_0048FAB1: mov var_B4, 00000008h
  loc_0048FABB: lea edx, var_B4
  loc_0048FAC1: lea ecx, var_64
  loc_0048FAC4: call [0040130Ch] ; __vbaVarDup
  loc_0048FACA: lea eax, var_3C
  loc_0048FACD: mov var_9C, eax
  loc_0048FAD3: mov var_A4, 00004002h
  loc_0048FADD: push 00000001h
  loc_0048FADF: push 00000001h
  loc_0048FAE1: lea ecx, var_64
  loc_0048FAE4: push ecx
  loc_0048FAE5: lea edx, var_A4
  loc_0048FAEB: push edx
  loc_0048FAEC: call [00401374h] ; rtcBstrFromFormatVar
  loc_0048FAF2: mov var_7C, eax
  loc_0048FAF5: mov var_84, 00000008h
  loc_0048FAFF: mov var_CC, 004185A8h
  loc_0048FB09: mov var_D4, 00000008h
  loc_0048FB13: lea edx, var_D4
  loc_0048FB19: lea ecx, var_74
  loc_0048FB1C: call [0040130Ch] ; __vbaVarDup
  loc_0048FB22: xor eax, eax
  loc_0048FB24: cmp var_3C, 0009h
  loc_0048FB29: setg al
  loc_0048FB2C: neg eax
  loc_0048FB2E: xor ecx, ecx
  loc_0048FB30: cmp var_3C, 0000h
  loc_0048FB35: setz cl
  loc_0048FB38: neg ecx
  loc_0048FB3A: or ax, cx
  loc_0048FB3D: xor edx, edx
  loc_0048FB3F: cmp var_3C, 0001h
  loc_0048FB44: setz dl
  loc_0048FB47: neg edx
  loc_0048FB49: or ax, dx
  loc_0048FB4C: mov var_BC, ax
  loc_0048FB53: mov var_C4, 0000000Bh
  loc_0048FB5D: lea eax, var_84
  loc_0048FB63: push eax
  loc_0048FB64: lea ecx, var_74
  loc_0048FB67: push ecx
  loc_0048FB68: lea edx, var_C4
  loc_0048FB6E: push edx
  loc_0048FB6F: lea eax, var_94
  loc_0048FB75: push eax
  loc_0048FB76: call [004012C0h] ; rtcImmediateIf
  loc_0048FB7C: lea ecx, var_94
  loc_0048FB82: push ecx
  loc_0048FB83: call [0040127Ch] ; __vbaI2Var
  loc_0048FB89: mov var_3C, ax
  loc_0048FB8D: lea edx, var_94
  loc_0048FB93: push edx
  loc_0048FB94: lea eax, var_84
  loc_0048FB9A: push eax
  loc_0048FB9B: lea ecx, var_74
  loc_0048FB9E: push ecx
  loc_0048FB9F: lea edx, var_C4
  loc_0048FBA5: push edx
  loc_0048FBA6: lea eax, var_64
  loc_0048FBA9: push eax
  loc_0048FBAA: push 00000005h
  loc_0048FBAC: call [0040104Ch] ; __vbaFreeVarList
  loc_0048FBB2: add esp, 00000018h
  loc_0048FBB5: mov var_4, 0000001Bh
  loc_0048FBBC: mov cx, var_3C
  loc_0048FBC0: mov var_9C, cx
  loc_0048FBC7: mov var_A4, 00000002h
  loc_0048FBD1: lea edx, var_A4
  loc_0048FBD7: lea ecx, var_34
  loc_0048FBDA: call [00401028h] ; __vbaVarMove
  loc_0048FBE0: jmp 0048FDF7h
  loc_0048FBE5: mov var_4, 0000001Eh
  loc_0048FBEC: mov edx, 0041CCF0h ; "Modulo11"
  loc_0048FBF1: lea ecx, var_4C
  loc_0048FBF4: call [004012B8h] ; __vbaStrCopy
  loc_0048FBFA: mov edx, 004184D8h ; "basSenhaMes"
  loc_0048FBFF: lea ecx, var_48
  loc_0048FC02: call [004012B8h] ; __vbaStrCopy
  loc_0048FC08: lea edx, var_4C
  loc_0048FC0B: push edx
  loc_0048FC0C: lea eax, var_48
  loc_0048FC0F: push eax
  loc_0048FC10: call 004D89D0h
  loc_0048FC15: mov var_F4, eax
  loc_0048FC1B: lea ecx, var_4C
  loc_0048FC1E: push ecx
  loc_0048FC1F: lea edx, var_48
  loc_0048FC22: push edx
  loc_0048FC23: push 00000002h
  loc_0048FC25: call [004012C8h] ; __vbaFreeStrList
  loc_0048FC2B: add esp, 0000000Ch
  loc_0048FC2E: mov eax, var_F4
  loc_0048FC34: mov var_118, eax
  loc_0048FC3A: cmp var_118, 00000003h
  loc_0048FC41: jz 0048FC67h
  loc_0048FC43: cmp var_118, 00000004h
  loc_0048FC4A: jz 0048FDD7h
  loc_0048FC50: cmp var_118, 00000005h
  loc_0048FC57: jz 0048FDE8h
  loc_0048FC5D: jmp 0048FDF7h
  loc_0048FC62: jmp 0048FDF7h
  loc_0048FC67: mov var_4, 00000020h
  loc_0048FC6E: call [004012DCh] ; rtcErrObj
  loc_0048FC74: push eax
  loc_0048FC75: lea ecx, var_54
  loc_0048FC78: push ecx
  loc_0048FC79: call [004010FCh] ; __vbaObjSet
  loc_0048FC7F: mov var_E4, eax
  loc_0048FC85: mov var_8C, 80020004h
  loc_0048FC8F: mov var_94, 0000000Ah
  loc_0048FC99: mov var_7C, 80020004h
  loc_0048FCA0: mov var_84, 0000000Ah
  loc_0048FCAA: mov var_6C, 80020004h
  loc_0048FCB1: mov var_74, 0000000Ah
  loc_0048FCB8: mov var_5C, 80020004h
  loc_0048FCBF: mov var_64, 0000000Ah
  loc_0048FCC6: call [004012DCh] ; rtcErrObj
  loc_0048FCCC: push eax
  loc_0048FCCD: lea edx, var_50
  loc_0048FCD0: push edx
  loc_0048FCD1: call [004010FCh] ; __vbaObjSet
  loc_0048FCD7: mov var_DC, eax
  loc_0048FCDD: lea eax, var_D8
  loc_0048FCE3: push eax
  loc_0048FCE4: mov ecx, var_DC
  loc_0048FCEA: mov edx, [ecx]
  loc_0048FCEC: mov eax, var_DC
  loc_0048FCF2: push eax
  loc_0048FCF3: call [edx+0000001Ch]
  loc_0048FCF6: fnclex
  loc_0048FCF8: mov var_E0, eax
  loc_0048FCFE: cmp var_E0, 00000000h
  loc_0048FD05: jge 0048FD2Ah
  loc_0048FD07: push 0000001Ch
  loc_0048FD09: push 004188D4h
  loc_0048FD0E: mov ecx, var_DC
  loc_0048FD14: push ecx
  loc_0048FD15: mov edx, var_E0
  loc_0048FD1B: push edx
  loc_0048FD1C: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048FD22: mov var_11C, eax
  loc_0048FD28: jmp 0048FD34h
  loc_0048FD2A: mov var_11C, 00000000h
  loc_0048FD34: lea eax, var_94
  loc_0048FD3A: push eax
  loc_0048FD3B: lea ecx, var_84
  loc_0048FD41: push ecx
  loc_0048FD42: lea edx, var_74
  loc_0048FD45: push edx
  loc_0048FD46: lea eax, var_64
  loc_0048FD49: push eax
  loc_0048FD4A: mov ecx, var_D8
  loc_0048FD50: push ecx
  loc_0048FD51: mov edx, var_E4
  loc_0048FD57: mov eax, [edx]
  loc_0048FD59: mov ecx, var_E4
  loc_0048FD5F: push ecx
  loc_0048FD60: call [eax+00000044h]
  loc_0048FD63: fnclex
  loc_0048FD65: mov var_E8, eax
  loc_0048FD6B: cmp var_E8, 00000000h
  loc_0048FD72: jge 0048FD97h
  loc_0048FD74: push 00000044h
  loc_0048FD76: push 004188D4h
  loc_0048FD7B: mov edx, var_E4
  loc_0048FD81: push edx
  loc_0048FD82: mov eax, var_E8
  loc_0048FD88: push eax
  loc_0048FD89: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048FD8F: mov var_120, eax
  loc_0048FD95: jmp 0048FDA1h
  loc_0048FD97: mov var_120, 00000000h
  loc_0048FDA1: lea ecx, var_54
  loc_0048FDA4: push ecx
  loc_0048FDA5: lea edx, var_50
  loc_0048FDA8: push edx
  loc_0048FDA9: push 00000002h
  loc_0048FDAB: call [00401058h] ; __vbaFreeObjList
  loc_0048FDB1: add esp, 0000000Ch
  loc_0048FDB4: lea eax, var_94
  loc_0048FDBA: push eax
  loc_0048FDBB: lea ecx, var_84
  loc_0048FDC1: push ecx
  loc_0048FDC2: lea edx, var_74
  loc_0048FDC5: push edx
  loc_0048FDC6: lea eax, var_64
  loc_0048FDC9: push eax
  loc_0048FDCA: push 00000004h
  loc_0048FDCC: call [0040104Ch] ; __vbaFreeVarList
  loc_0048FDD2: add esp, 00000014h
  loc_0048FDD5: jmp 0048FDF7h
  loc_0048FDD7: mov var_4, 00000022h
  loc_0048FDDE: push FFFFFFFEh
  loc_0048FDE0: call [0040107Ch] ; __vbaResume
  loc_0048FDE6: jmp 0048FDF7h
  loc_0048FDE8: mov var_4, 00000024h
  loc_0048FDEF: push FFFFFFFFh
  loc_0048FDF1: call [0040107Ch] ; __vbaResume
  loc_0048FDF7: call [004010E0h] ; __vbaExitProc
  loc_0048FDFD: fwait
  loc_0048FDFE: push 0048FE61h
  loc_0048FE03: jmp 0048FE60h
  loc_0048FE05: mov ecx, var_10
  loc_0048FE08: and ecx, 00000004h
  loc_0048FE0B: test ecx, ecx
  loc_0048FE0D: jz 0048FE18h
  loc_0048FE0F: lea ecx, var_34
  loc_0048FE12: call [00401034h] ; __vbaFreeVar
  loc_0048FE18: lea edx, var_4C
  loc_0048FE1B: push edx
  loc_0048FE1C: lea eax, var_48
  loc_0048FE1F: push eax
  loc_0048FE20: push 00000002h
  loc_0048FE22: call [004012C8h] ; __vbaFreeStrList
  loc_0048FE28: add esp, 0000000Ch
  loc_0048FE2B: lea ecx, var_54
  loc_0048FE2E: push ecx
  loc_0048FE2F: lea edx, var_50
  loc_0048FE32: push edx
  loc_0048FE33: push 00000002h
  loc_0048FE35: call [00401058h] ; __vbaFreeObjList
  loc_0048FE3B: add esp, 0000000Ch
  loc_0048FE3E: lea eax, var_94
  loc_0048FE44: push eax
  loc_0048FE45: lea ecx, var_84
  loc_0048FE4B: push ecx
  loc_0048FE4C: lea edx, var_74
  loc_0048FE4F: push edx
  loc_0048FE50: lea eax, var_64
  loc_0048FE53: push eax
  loc_0048FE54: push 00000004h
  loc_0048FE56: call [0040104Ch] ; __vbaFreeVarList
  loc_0048FE5C: add esp, 00000014h
  loc_0048FE5F: ret
  loc_0048FE60: ret
  loc_0048FE61: mov ecx, arg_8
  loc_0048FE64: mov edx, var_34
  loc_0048FE67: mov [ecx], edx
  loc_0048FE69: mov eax, var_30
  loc_0048FE6C: mov [ecx+00000004h], eax
  loc_0048FE6F: mov edx, var_2C
  loc_0048FE72: mov [ecx+00000008h], edx
  loc_0048FE75: mov eax, var_28
  loc_0048FE78: mov [ecx+0000000Ch], eax
  loc_0048FE7B: mov eax, arg_8
  loc_0048FE7E: mov ecx, var_20
  loc_0048FE81: mov fs:[00000000h], ecx
  loc_0048FE88: pop edi
  loc_0048FE89: pop esi
  loc_0048FE8A: pop ebx
  loc_0048FE8B: mov esp, ebp
  loc_0048FE8D: pop ebp
  loc_0048FE8E: retn 000Ch
End Sub

Private Sub Proc_8_6_48FEA0() '48FEA0
  loc_0048FEA0: push ebp
  loc_0048FEA1: mov ebp, esp
  loc_0048FEA3: sub esp, 00000018h
  loc_0048FEA6: push 0040C696h ; __vbaExceptHandler
  loc_0048FEAB: mov eax, fs:[00000000h]
  loc_0048FEB1: push eax
  loc_0048FEB2: mov fs:[00000000h], esp
  loc_0048FEB9: mov eax, 000000E0h
  loc_0048FEBE: call 0040C690h ; __vbaChkstk
  loc_0048FEC3: push ebx
  loc_0048FEC4: push esi
  loc_0048FEC5: push edi
  loc_0048FEC6: mov var_18, esp
  loc_0048FEC9: mov var_14, 00403BD8h ; "~"
  loc_0048FED0: mov var_10, 00000000h
  loc_0048FED7: mov var_C, 00000000h
  loc_0048FEDE: mov var_4, 00000001h
  loc_0048FEE5: mov var_4, 00000002h
  loc_0048FEEC: push 00000001h
  loc_0048FEEE: call [004010F8h] ; __vbaOnError
  loc_0048FEF4: mov var_4, 00000005h
  loc_0048FEFB: mov edx, 0041CD2Ch ; "766578846583"
  loc_0048FF00: lea ecx, var_24
  loc_0048FF03: call [004012B8h] ; __vbaStrCopy
  loc_0048FF09: mov var_4, 00000007h
  loc_0048FF10: mov eax, var_24
  loc_0048FF13: push eax
  loc_0048FF14: call [0040103Ch] ; __vbaLenBstr
  loc_0048FF1A: mov ecx, eax
  loc_0048FF1C: call [004011A8h] ; __vbaI2I4
  loc_0048FF22: mov var_DC, ax
  loc_0048FF29: mov var_D8, 0002h
  loc_0048FF32: mov var_28, 0001h
  loc_0048FF38: jmp 0048FF4Fh
  loc_0048FF3A: mov cx, var_28
  loc_0048FF3E: add cx, var_D8
  loc_0048FF45: jo 004902B6h
  loc_0048FF4B: mov var_28, cx
  loc_0048FF4F: mov dx, var_28
  loc_0048FF53: cmp dx, var_DC
  loc_0048FF5A: jg 00490018h
  loc_0048FF60: mov var_4, 00000009h
  loc_0048FF67: mov eax, var_30
  loc_0048FF6A: mov var_A8, eax
  loc_0048FF70: mov var_B0, 00000008h
  loc_0048FF7A: mov var_48, 00000002h
  loc_0048FF81: mov var_50, 00000002h
  loc_0048FF88: lea ecx, var_24
  loc_0048FF8B: mov var_88, ecx
  loc_0048FF91: mov var_90, 00004008h
  loc_0048FF9B: lea edx, var_50
  loc_0048FF9E: push edx
  loc_0048FF9F: movsx eax, var_28
  loc_0048FFA3: push eax
  loc_0048FFA4: lea ecx, var_90
  loc_0048FFAA: push ecx
  loc_0048FFAB: lea edx, var_60
  loc_0048FFAE: push edx
  loc_0048FFAF: call [00401164h] ; rtcMidCharVar
  loc_0048FFB5: lea eax, var_60
  loc_0048FFB8: push eax
  loc_0048FFB9: call [004012E8h] ; __vbaI4Var
  loc_0048FFBF: push eax
  loc_0048FFC0: lea ecx, var_70
  loc_0048FFC3: push ecx
  loc_0048FFC4: call [00401254h] ; rtcVarBstrFromAnsi
  loc_0048FFCA: lea edx, var_B0
  loc_0048FFD0: push edx
  loc_0048FFD1: lea eax, var_70
  loc_0048FFD4: push eax
  loc_0048FFD5: lea ecx, var_80
  loc_0048FFD8: push ecx
  loc_0048FFD9: call [0040126Ch] ; __vbaVarCat
  loc_0048FFDF: push eax
  loc_0048FFE0: call [00401040h] ; __vbaStrVarMove
  loc_0048FFE6: mov edx, eax
  loc_0048FFE8: lea ecx, var_30
  loc_0048FFEB: call [00401358h] ; __vbaStrMove
  loc_0048FFF1: lea edx, var_80
  loc_0048FFF4: push edx
  loc_0048FFF5: lea eax, var_70
  loc_0048FFF8: push eax
  loc_0048FFF9: lea ecx, var_60
  loc_0048FFFC: push ecx
  loc_0048FFFD: lea edx, var_50
  loc_00490000: push edx
  loc_00490001: push 00000004h
  loc_00490003: call [0040104Ch] ; __vbaFreeVarList
  loc_00490009: add esp, 00000014h
  loc_0049000C: mov var_4, 0000000Bh
  loc_00490013: jmp 0048FF3Ah
  loc_00490018: mov var_4, 0000000Dh
  loc_0049001F: mov edx, var_30
  loc_00490022: lea ecx, var_2C
  loc_00490025: call [004012B8h] ; __vbaStrCopy
  loc_0049002B: jmp 0049022Dh
  loc_00490030: mov var_4, 00000010h
  loc_00490037: mov edx, 0041CD10h ; "GetIdentKey"
  loc_0049003C: lea ecx, var_38
  loc_0049003F: call [004012B8h] ; __vbaStrCopy
  loc_00490045: mov edx, 004184D8h ; "basSenhaMes"
  loc_0049004A: lea ecx, var_34
  loc_0049004D: call [004012B8h] ; __vbaStrCopy
  loc_00490053: lea eax, var_38
  loc_00490056: push eax
  loc_00490057: lea ecx, var_34
  loc_0049005A: push ecx
  loc_0049005B: call 004D89D0h
  loc_00490060: mov var_E0, eax
  loc_00490066: lea edx, var_38
  loc_00490069: push edx
  loc_0049006A: lea eax, var_34
  loc_0049006D: push eax
  loc_0049006E: push 00000002h
  loc_00490070: call [004012C8h] ; __vbaFreeStrList
  loc_00490076: add esp, 0000000Ch
  loc_00490079: mov ecx, var_E0
  loc_0049007F: mov var_F8, ecx
  loc_00490085: cmp var_F8, 00000003h
  loc_0049008C: jz 004900B2h
  loc_0049008E: cmp var_F8, 00000004h
  loc_00490095: jz 0049020Dh
  loc_0049009B: cmp var_F8, 00000005h
  loc_004900A2: jz 0049021Eh
  loc_004900A8: jmp 0049022Dh
  loc_004900AD: jmp 0049022Dh
  loc_004900B2: mov var_4, 00000012h
  loc_004900B9: call [004012DCh] ; rtcErrObj
  loc_004900BF: push eax
  loc_004900C0: lea edx, var_40
  loc_004900C3: push edx
  loc_004900C4: call [004010FCh] ; __vbaObjSet
  loc_004900CA: mov var_D0, eax
  loc_004900D0: mov var_78, 80020004h
  loc_004900D7: mov var_80, 0000000Ah
  loc_004900DE: mov var_68, 80020004h
  loc_004900E5: mov var_70, 0000000Ah
  loc_004900EC: mov var_58, 80020004h
  loc_004900F3: mov var_60, 0000000Ah
  loc_004900FA: mov var_48, 80020004h
  loc_00490101: mov var_50, 0000000Ah
  loc_00490108: call [004012DCh] ; rtcErrObj
  loc_0049010E: push eax
  loc_0049010F: lea eax, var_3C
  loc_00490112: push eax
  loc_00490113: call [004010FCh] ; __vbaObjSet
  loc_00490119: mov var_C8, eax
  loc_0049011F: lea ecx, var_C4
  loc_00490125: push ecx
  loc_00490126: mov edx, var_C8
  loc_0049012C: mov eax, [edx]
  loc_0049012E: mov ecx, var_C8
  loc_00490134: push ecx
  loc_00490135: call [eax+0000001Ch]
  loc_00490138: fnclex
  loc_0049013A: mov var_CC, eax
  loc_00490140: cmp var_CC, 00000000h
  loc_00490147: jge 0049016Ch
  loc_00490149: push 0000001Ch
  loc_0049014B: push 004188D4h
  loc_00490150: mov edx, var_C8
  loc_00490156: push edx
  loc_00490157: mov eax, var_CC
  loc_0049015D: push eax
  loc_0049015E: call [004010A8h] ; __vbaHresultCheckObj
  loc_00490164: mov var_FC, eax
  loc_0049016A: jmp 00490176h
  loc_0049016C: mov var_FC, 00000000h
  loc_00490176: lea ecx, var_80
  loc_00490179: push ecx
  loc_0049017A: lea edx, var_70
  loc_0049017D: push edx
  loc_0049017E: lea eax, var_60
  loc_00490181: push eax
  loc_00490182: lea ecx, var_50
  loc_00490185: push ecx
  loc_00490186: mov edx, var_C4
  loc_0049018C: push edx
  loc_0049018D: mov eax, var_D0
  loc_00490193: mov ecx, [eax]
  loc_00490195: mov edx, var_D0
  loc_0049019B: push edx
  loc_0049019C: call [ecx+00000044h]
  loc_0049019F: fnclex
  loc_004901A1: mov var_D4, eax
  loc_004901A7: cmp var_D4, 00000000h
  loc_004901AE: jge 004901D3h
  loc_004901B0: push 00000044h
  loc_004901B2: push 004188D4h
  loc_004901B7: mov eax, var_D0
  loc_004901BD: push eax
  loc_004901BE: mov ecx, var_D4
  loc_004901C4: push ecx
  loc_004901C5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004901CB: mov var_100, eax
  loc_004901D1: jmp 004901DDh
  loc_004901D3: mov var_100, 00000000h
  loc_004901DD: lea edx, var_40
  loc_004901E0: push edx
  loc_004901E1: lea eax, var_3C
  loc_004901E4: push eax
  loc_004901E5: push 00000002h
  loc_004901E7: call [00401058h] ; __vbaFreeObjList
  loc_004901ED: add esp, 0000000Ch
  loc_004901F0: lea ecx, var_80
  loc_004901F3: push ecx
  loc_004901F4: lea edx, var_70
  loc_004901F7: push edx
  loc_004901F8: lea eax, var_60
  loc_004901FB: push eax
  loc_004901FC: lea ecx, var_50
  loc_004901FF: push ecx
  loc_00490200: push 00000004h
  loc_00490202: call [0040104Ch] ; __vbaFreeVarList
  loc_00490208: add esp, 00000014h
  loc_0049020B: jmp 0049022Dh
  loc_0049020D: mov var_4, 00000014h
  loc_00490214: push FFFFFFFEh
  loc_00490216: call [0040107Ch] ; __vbaResume
  loc_0049021C: jmp 0049022Dh
  loc_0049021E: mov var_4, 00000016h
  loc_00490225: push FFFFFFFFh
  loc_00490227: call [0040107Ch] ; __vbaResume
  loc_0049022D: call [004010E0h] ; __vbaExitProc
  loc_00490233: push 004902A2h
  loc_00490238: jmp 0049028Fh
  loc_0049023A: mov edx, var_10
  loc_0049023D: and edx, 00000004h
  loc_00490240: test edx, edx
  loc_00490242: jz 0049024Dh
  loc_00490244: lea ecx, var_2C
  loc_00490247: call [004013A8h] ; __vbaFreeStr
  loc_0049024D: lea eax, var_38
  loc_00490250: push eax
  loc_00490251: lea ecx, var_34
  loc_00490254: push ecx
  loc_00490255: push 00000002h
  loc_00490257: call [004012C8h] ; __vbaFreeStrList
  loc_0049025D: add esp, 0000000Ch
  loc_00490260: lea edx, var_40
  loc_00490263: push edx
  loc_00490264: lea eax, var_3C
  loc_00490267: push eax
  loc_00490268: push 00000002h
  loc_0049026A: call [00401058h] ; __vbaFreeObjList
  loc_00490270: add esp, 0000000Ch
  loc_00490273: lea ecx, var_80
  loc_00490276: push ecx
  loc_00490277: lea edx, var_70
  loc_0049027A: push edx
  loc_0049027B: lea eax, var_60
  loc_0049027E: push eax
  loc_0049027F: lea ecx, var_50
  loc_00490282: push ecx
  loc_00490283: push 00000004h
  loc_00490285: call [0040104Ch] ; __vbaFreeVarList
  loc_0049028B: add esp, 00000014h
  loc_0049028E: ret
  loc_0049028F: lea ecx, var_24
  loc_00490292: call [004013A8h] ; __vbaFreeStr
  loc_00490298: lea ecx, var_30
  loc_0049029B: call [004013A8h] ; __vbaFreeStr
  loc_004902A1: ret
  loc_004902A2: mov eax, var_2C
  loc_004902A5: mov ecx, var_20
  loc_004902A8: mov fs:[00000000h], ecx
  loc_004902AF: pop edi
  loc_004902B0: pop esi
  loc_004902B1: pop ebx
  loc_004902B2: mov esp, ebp
  loc_004902B4: pop ebp
  loc_004902B5: ret
End Sub
