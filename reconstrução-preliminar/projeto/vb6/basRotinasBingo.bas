
Private Sub Proc_5_0_485DD0() '485DD0
  loc_00485DD0: push ebp
  loc_00485DD1: mov ebp, esp
  loc_00485DD3: sub esp, 00000018h
  loc_00485DD6: push 0040C696h ; __vbaExceptHandler
  loc_00485DDB: mov eax, fs:[00000000h]
  loc_00485DE1: push eax
  loc_00485DE2: mov fs:[00000000h], esp
  loc_00485DE9: mov eax, 00000104h
  loc_00485DEE: call 0040C690h ; __vbaChkstk
  loc_00485DF3: push ebx
  loc_00485DF4: push esi
  loc_00485DF5: push edi
  loc_00485DF6: mov var_18, esp
  loc_00485DF9: mov var_14, 00402828h
  loc_00485E00: mov var_10, 00000000h
  loc_00485E07: mov var_C, 00000000h
  loc_00485E0E: mov var_4, 00000001h
  loc_00485E15: mov var_4, 00000002h
  loc_00485E1C: push 00000001h
  loc_00485E1E: call [004010F8h] ; __vbaOnError
  loc_00485E24: mov var_4, 00000004h
  loc_00485E2B: push 0041BBF4h
  loc_00485E30: call [004011ECh] ; __vbaNew
  loc_00485E36: push eax
  loc_00485E37: push 004DC0D4h
  loc_00485E3C: call [004010FCh] ; __vbaObjSet
  loc_00485E42: mov var_4, 00000006h
  loc_00485E49: mov var_B4, 004DC0C4h
  loc_00485E53: mov var_BC, 00004008h
  loc_00485E5D: lea eax, var_BC
  loc_00485E63: push eax
  loc_00485E64: lea ecx, var_5C
  loc_00485E67: push ecx
  loc_00485E68: call [0040111Ch] ; rtcTrimVar
  loc_00485E6E: mov var_C4, 00418F58h
  loc_00485E78: mov var_CC, 00008008h
  loc_00485E82: lea edx, var_5C
  loc_00485E85: push edx
  loc_00485E86: lea eax, var_CC
  loc_00485E8C: push eax
  loc_00485E8D: call [00401198h] ; __vbaVarTstEq
  loc_00485E93: mov var_F4, ax
  loc_00485E9A: lea ecx, var_5C
  loc_00485E9D: call [00401034h] ; __vbaFreeVar
  loc_00485EA3: movsx ecx, var_F4
  loc_00485EAA: test ecx, ecx
  loc_00485EAC: jz 00485EC5h
  loc_00485EAE: mov var_4, 00000007h
  loc_00485EB5: mov edx, 0041BC08h ; "LOTO"
  loc_00485EBA: mov ecx, 004DC0C4h
  loc_00485EBF: call [004012B8h] ; __vbaStrCopy
  loc_00485EC5: mov var_4, 0000000Ah
  loc_00485ECC: mov var_B4, 0041BC40h ; "LotoGames"
  loc_00485ED6: mov var_BC, 00000008h
  loc_00485EE0: mov eax, 00000010h
  loc_00485EE5: call 0040C690h ; __vbaChkstk
  loc_00485EEA: mov edx, esp
  loc_00485EEC: mov eax, var_BC
  loc_00485EF2: mov [edx], eax
  loc_00485EF4: mov ecx, var_B8
  loc_00485EFA: mov [edx+00000004h], ecx
  loc_00485EFD: mov eax, var_B4
  loc_00485F03: mov [edx+00000008h], eax
  loc_00485F06: mov ecx, var_B0
  loc_00485F0C: mov [edx+0000000Ch], ecx
  loc_00485F0F: push 0041BC28h ; "FromName"
  loc_00485F14: push 0041BC18h ; "EMail"
  loc_00485F19: mov edx, [004DC0C4h]
  loc_00485F1F: push edx
  loc_00485F20: call [004012ECh] ; rtcGetSetting
  loc_00485F26: mov edx, eax
  loc_00485F28: mov ecx, 004DC0C8h
  loc_00485F2D: call [00401358h] ; __vbaStrMove
  loc_00485F33: mov var_4, 0000000Ch
  loc_00485F3A: mov var_B4, 0041BC74h ; "suporte@lotogames.com.br"
  loc_00485F44: mov var_BC, 00000008h
  loc_00485F4E: mov eax, 00000010h
  loc_00485F53: call 0040C690h ; __vbaChkstk
  loc_00485F58: mov eax, esp
  loc_00485F5A: mov ecx, var_BC
  loc_00485F60: mov [eax], ecx
  loc_00485F62: mov edx, var_B8
  loc_00485F68: mov [eax+00000004h], edx
  loc_00485F6B: mov ecx, var_B4
  loc_00485F71: mov [eax+00000008h], ecx
  loc_00485F74: mov edx, var_B0
  loc_00485F7A: mov [eax+0000000Ch], edx
  loc_00485F7D: push 0041BC58h ; "FromAddress"
  loc_00485F82: push 0041BC18h ; "EMail"
  loc_00485F87: mov eax, [004DC0C4h]
  loc_00485F8C: push eax
  loc_00485F8D: call [004012ECh] ; rtcGetSetting
  loc_00485F93: mov edx, eax
  loc_00485F95: mov ecx, 004DC0CCh
  loc_00485F9A: call [00401358h] ; __vbaStrMove
  loc_00485FA0: mov var_4, 0000000Eh
  loc_00485FA7: mov var_B4, 0041BCC8h ; "192.168.0.1"
  loc_00485FB1: mov var_BC, 00000008h
  loc_00485FBB: mov eax, 00000010h
  loc_00485FC0: call 0040C690h ; __vbaChkstk
  loc_00485FC5: mov ecx, esp
  loc_00485FC7: mov edx, var_BC
  loc_00485FCD: mov [ecx], edx
  loc_00485FCF: mov eax, var_B8
  loc_00485FD5: mov [ecx+00000004h], eax
  loc_00485FD8: mov edx, var_B4
  loc_00485FDE: mov [ecx+00000008h], edx
  loc_00485FE1: mov eax, var_B0
  loc_00485FE7: mov [ecx+0000000Ch], eax
  loc_00485FEA: push 0041BCACh ; "RemoteHost"
  loc_00485FEF: push 0041BC18h ; "EMail"
  loc_00485FF4: mov ecx, [004DC0C4h]
  loc_00485FFA: push ecx
  loc_00485FFB: call [004012ECh] ; rtcGetSetting
  loc_00486001: mov edx, eax
  loc_00486003: mov ecx, 004DC0D0h
  loc_00486008: call [00401358h] ; __vbaStrMove
  loc_0048600E: mov var_4, 00000010h
  loc_00486015: mov edx, [004DC0C8h]
  loc_0048601B: push edx
  loc_0048601C: push 0041BC28h ; "FromName"
  loc_00486021: push 0041BCE4h ; "Email"
  loc_00486026: mov eax, [004DC0C4h]
  loc_0048602B: push eax
  loc_0048602C: call [00401010h] ; rtcSaveSetting
  loc_00486032: mov var_4, 00000012h
  loc_00486039: mov ecx, [004DC0CCh]
  loc_0048603F: push ecx
  loc_00486040: push 0041BC58h ; "FromAddress"
  loc_00486045: push 0041BCE4h ; "Email"
  loc_0048604A: mov edx, [004DC0C4h]
  loc_00486050: push edx
  loc_00486051: call [00401010h] ; rtcSaveSetting
  loc_00486057: mov var_4, 00000014h
  loc_0048605E: mov eax, [004DC0D0h]
  loc_00486063: push eax
  loc_00486064: push 0041BCACh ; "RemoteHost"
  loc_00486069: push 0041BCE4h ; "Email"
  loc_0048606E: mov ecx, [004DC0C4h]
  loc_00486074: push ecx
  loc_00486075: call [00401010h] ; rtcSaveSetting
  loc_0048607B: mov var_4, 00000017h
  loc_00486082: mov var_B4, 00418F58h
  loc_0048608C: mov var_BC, 00000008h
  loc_00486096: mov eax, 00000010h
  loc_0048609B: call 0040C690h ; __vbaChkstk
  loc_004860A0: mov edx, esp
  loc_004860A2: mov eax, var_BC
  loc_004860A8: mov [edx], eax
  loc_004860AA: mov ecx, var_B8
  loc_004860B0: mov [edx+00000004h], ecx
  loc_004860B3: mov eax, var_B4
  loc_004860B9: mov [edx+00000008h], eax
  loc_004860BC: mov ecx, var_B0
  loc_004860C2: mov [edx+0000000Ch], ecx
  loc_004860C5: push 0041B6A4h ; "User"
  loc_004860CA: push 0041B690h ; "Conexao"
  loc_004860CF: mov edx, [004DC0C4h]
  loc_004860D5: push edx
  loc_004860D6: call [004012ECh] ; rtcGetSetting
  loc_004860DC: mov edx, eax
  loc_004860DE: mov ecx, 004DC0B8h
  loc_004860E3: call [00401358h] ; __vbaStrMove
  loc_004860E9: mov var_4, 00000019h
  loc_004860F0: mov var_B4, 00418F58h
  loc_004860FA: mov var_BC, 00000008h
  loc_00486104: mov eax, 00000010h
  loc_00486109: call 0040C690h ; __vbaChkstk
  loc_0048610E: mov eax, esp
  loc_00486110: mov ecx, var_BC
  loc_00486116: mov [eax], ecx
  loc_00486118: mov edx, var_B8
  loc_0048611E: mov [eax+00000004h], edx
  loc_00486121: mov ecx, var_B4
  loc_00486127: mov [eax+00000008h], ecx
  loc_0048612A: mov edx, var_B0
  loc_00486130: mov [eax+0000000Ch], edx
  loc_00486133: push 00418F30h ; "Password"
  loc_00486138: push 0041B690h ; "Conexao"
  loc_0048613D: mov eax, [004DC0C4h]
  loc_00486142: push eax
  loc_00486143: call [004012ECh] ; rtcGetSetting
  loc_00486149: mov edx, eax
  loc_0048614B: mov ecx, 004DC0BCh
  loc_00486150: call [00401358h] ; __vbaStrMove
  loc_00486156: mov var_4, 0000001Bh
  loc_0048615D: mov ecx, [004DC0B8h]
  loc_00486163: push ecx
  loc_00486164: call [0040103Ch] ; __vbaLenBstr
  loc_0048616A: test eax, eax
  loc_0048616C: jnz 00486285h
  loc_00486172: mov var_4, 0000001Dh
  loc_00486179: mov var_B4, 80020004h
  loc_00486183: mov var_BC, 0000000Ah
  loc_0048618D: push 00000000h
  loc_0048618F: push 00000000h
  loc_00486191: mov eax, 00000010h
  loc_00486196: call 0040C690h ; __vbaChkstk
  loc_0048619B: mov edx, esp
  loc_0048619D: mov eax, var_BC
  loc_004861A3: mov [edx], eax
  loc_004861A5: mov ecx, var_B8
  loc_004861AB: mov [edx+00000004h], ecx
  loc_004861AE: mov eax, var_B4
  loc_004861B4: mov [edx+00000008h], eax
  loc_004861B7: mov ecx, var_B0
  loc_004861BD: mov [edx+0000000Ch], ecx
  loc_004861C0: push 0041B6B4h ; "sa"
  loc_004861C5: call 004AE070h
  loc_004861CA: mov edx, eax
  loc_004861CC: mov ecx, 004DC0B8h
  loc_004861D1: call [00401358h] ; __vbaStrMove
  loc_004861D7: mov var_4, 0000001Fh
  loc_004861DE: mov var_B4, 80020004h
  loc_004861E8: mov var_BC, 0000000Ah
  loc_004861F2: push 00000000h
  loc_004861F4: push 00000000h
  loc_004861F6: mov eax, 00000010h
  loc_004861FB: call 0040C690h ; __vbaChkstk
  loc_00486200: mov edx, esp
  loc_00486202: mov eax, var_BC
  loc_00486208: mov [edx], eax
  loc_0048620A: mov ecx, var_B8
  loc_00486210: mov [edx+00000004h], ecx
  loc_00486213: mov eax, var_B4
  loc_00486219: mov [edx+00000008h], eax
  loc_0048621C: mov ecx, var_B0
  loc_00486222: mov [edx+0000000Ch], ecx
  loc_00486225: push 0041BCF4h ; "meta23408651"
  loc_0048622A: call 004AE070h
  loc_0048622F: mov edx, eax
  loc_00486231: mov ecx, 004DC0BCh
  loc_00486236: call [00401358h] ; __vbaStrMove
  loc_0048623C: mov var_4, 00000021h
  loc_00486243: mov edx, [004DC0B8h]
  loc_00486249: push edx
  loc_0048624A: push 0041B6A4h ; "User"
  loc_0048624F: push 0041B690h ; "Conexao"
  loc_00486254: mov eax, [004DC0C4h]
  loc_00486259: push eax
  loc_0048625A: call [00401010h] ; rtcSaveSetting
  loc_00486260: mov var_4, 00000023h
  loc_00486267: mov ecx, [004DC0BCh]
  loc_0048626D: push ecx
  loc_0048626E: push 00418F30h ; "Password"
  loc_00486273: push 0041B690h ; "Conexao"
  loc_00486278: mov edx, [004DC0C4h]
  loc_0048627E: push edx
  loc_0048627F: call [00401010h] ; rtcSaveSetting
  loc_00486285: mov var_4, 00000027h
  loc_0048628C: mov var_B4, 00418F58h
  loc_00486296: mov var_BC, 00000008h
  loc_004862A0: mov eax, 00000010h
  loc_004862A5: call 0040C690h ; __vbaChkstk
  loc_004862AA: mov eax, esp
  loc_004862AC: mov ecx, var_BC
  loc_004862B2: mov [eax], ecx
  loc_004862B4: mov edx, var_B8
  loc_004862BA: mov [eax+00000004h], edx
  loc_004862BD: mov ecx, var_B4
  loc_004862C3: mov [eax+00000008h], ecx
  loc_004862C6: mov edx, var_B0
  loc_004862CC: mov [eax+0000000Ch], edx
  loc_004862CF: push 0041B6C0h ; "Nm_Server"
  loc_004862D4: push 0041B690h ; "Conexao"
  loc_004862D9: mov eax, [004DC0C4h]
  loc_004862DE: push eax
  loc_004862DF: call [004012ECh] ; rtcGetSetting
  loc_004862E5: mov edx, eax
  loc_004862E7: mov ecx, 004DC0B0h
  loc_004862EC: call [00401358h] ; __vbaStrMove
  loc_004862F2: mov var_4, 00000029h
  loc_004862F9: mov ecx, [004DC0B0h]
  loc_004862FF: push ecx
  loc_00486300: call [0040103Ch] ; __vbaLenBstr
  loc_00486306: test eax, eax
  loc_00486308: jnz 00486345h
  loc_0048630A: mov var_4, 0000002Bh
  loc_00486311: mov edx, 0041B8ECh ; "sqlBINGO"
  loc_00486316: mov ecx, 004DC0B0h
  loc_0048631B: call [004012B8h] ; __vbaStrCopy
  loc_00486321: mov var_4, 0000002Dh
  loc_00486328: mov edx, [004DC0B0h]
  loc_0048632E: push edx
  loc_0048632F: push 0041B6C0h ; "Nm_Server"
  loc_00486334: push 0041B690h ; "Conexao"
  loc_00486339: mov eax, [004DC0C4h]
  loc_0048633E: push eax
  loc_0048633F: call [00401010h] ; rtcSaveSetting
  loc_00486345: mov var_4, 00000031h
  loc_0048634C: mov var_B4, 00418F58h
  loc_00486356: mov var_BC, 00000008h
  loc_00486360: mov eax, 00000010h
  loc_00486365: call 0040C690h ; __vbaChkstk
  loc_0048636A: mov ecx, esp
  loc_0048636C: mov edx, var_BC
  loc_00486372: mov [ecx], edx
  loc_00486374: mov eax, var_B8
  loc_0048637A: mov [ecx+00000004h], eax
  loc_0048637D: mov edx, var_B4
  loc_00486383: mov [ecx+00000008h], edx
  loc_00486386: mov eax, var_B0
  loc_0048638C: mov [ecx+0000000Ch], eax
  loc_0048638F: push 0041B6ECh ; "Nm_Database"
  loc_00486394: push 0041B690h ; "Conexao"
  loc_00486399: mov ecx, [004DC0C4h]
  loc_0048639F: push ecx
  loc_004863A0: call [004012ECh] ; rtcGetSetting
  loc_004863A6: mov edx, eax
  loc_004863A8: mov ecx, 004DC0B4h
  loc_004863AD: call [00401358h] ; __vbaStrMove
  loc_004863B3: mov var_4, 00000033h
  loc_004863BA: mov edx, [004DC0B4h]
  loc_004863C0: push edx
  loc_004863C1: call [0040103Ch] ; __vbaLenBstr
  loc_004863C7: test eax, eax
  loc_004863C9: jnz 00486406h
  loc_004863CB: mov var_4, 00000035h
  loc_004863D2: mov edx, 0041BA10h ; "dbBINGO"
  loc_004863D7: mov ecx, 004DC0B4h
  loc_004863DC: call [004012B8h] ; __vbaStrCopy
  loc_004863E2: mov var_4, 00000037h
  loc_004863E9: mov eax, [004DC0B4h]
  loc_004863EE: push eax
  loc_004863EF: push 0041B6ECh ; "Nm_Database"
  loc_004863F4: push 0041B690h ; "Conexao"
  loc_004863F9: mov ecx, [004DC0C4h]
  loc_004863FF: push ecx
  loc_00486400: call [00401010h] ; rtcSaveSetting
  loc_00486406: mov var_4, 0000003Bh
  loc_0048640D: mov var_B4, 00418F58h
  loc_00486417: mov var_BC, 00000008h
  loc_00486421: mov eax, 00000010h
  loc_00486426: call 0040C690h ; __vbaChkstk
  loc_0048642B: mov edx, esp
  loc_0048642D: mov eax, var_BC
  loc_00486433: mov [edx], eax
  loc_00486435: mov ecx, var_B8
  loc_0048643B: mov [edx+00000004h], ecx
  loc_0048643E: mov eax, var_B4
  loc_00486444: mov [edx+00000008h], eax
  loc_00486447: mov ecx, var_B0
  loc_0048644D: mov [edx+0000000Ch], ecx
  loc_00486450: push 0041B71Ch ; "StrConexao"
  loc_00486455: push 0041B690h ; "Conexao"
  loc_0048645A: mov edx, [004DC0C4h]
  loc_00486460: push edx
  loc_00486461: call [004012ECh] ; rtcGetSetting
  loc_00486467: mov edx, eax
  loc_00486469: mov ecx, 004DC0ACh
  loc_0048646E: call [00401358h] ; __vbaStrMove
  loc_00486474: mov var_4, 0000003Dh
  loc_0048647B: mov eax, [004DC0ACh]
  loc_00486480: push eax
  loc_00486481: call [0040103Ch] ; __vbaLenBstr
  loc_00486487: test eax, eax
  loc_00486489: jnz 0048673Bh
  loc_0048648F: mov var_4, 0000003Fh
  loc_00486496: push 0041B738h ; "driver={SQL SERVER};server="
  loc_0048649B: mov ecx, [004DC0B0h]
  loc_004864A1: push ecx
  loc_004864A2: call [00401084h] ; __vbaStrCat
  loc_004864A8: mov edx, eax
  loc_004864AA: lea ecx, var_28
  loc_004864AD: call [00401358h] ; __vbaStrMove
  loc_004864B3: push eax
  loc_004864B4: push 0041B774h ; ";UID="
  loc_004864B9: call [00401084h] ; __vbaStrCat
  loc_004864BF: mov edx, eax
  loc_004864C1: lea ecx, var_2C
  loc_004864C4: call [00401358h] ; __vbaStrMove
  loc_004864CA: push eax
  loc_004864CB: mov edx, [004DC0B8h]
  loc_004864D1: push edx
  loc_004864D2: call [00401084h] ; __vbaStrCat
  loc_004864D8: mov edx, eax
  loc_004864DA: lea ecx, var_30
  loc_004864DD: call [00401358h] ; __vbaStrMove
  loc_004864E3: push eax
  loc_004864E4: push 0041B784h ; ";PWD="
  loc_004864E9: call [00401084h] ; __vbaStrCat
  loc_004864EF: mov edx, eax
  loc_004864F1: lea ecx, var_34
  loc_004864F4: call [00401358h] ; __vbaStrMove
  loc_004864FA: push eax
  loc_004864FB: mov eax, [004DC0BCh]
  loc_00486500: push eax
  loc_00486501: call [00401084h] ; __vbaStrCat
  loc_00486507: mov edx, eax
  loc_00486509: lea ecx, var_38
  loc_0048650C: call [00401358h] ; __vbaStrMove
  loc_00486512: push eax
  loc_00486513: push 0041B794h ; ";database="
  loc_00486518: call [00401084h] ; __vbaStrCat
  loc_0048651E: mov edx, eax
  loc_00486520: lea ecx, var_3C
  loc_00486523: call [00401358h] ; __vbaStrMove
  loc_00486529: push eax
  loc_0048652A: mov ecx, [004DC0B4h]
  loc_00486530: push ecx
  loc_00486531: call [00401084h] ; __vbaStrCat
  loc_00486537: mov edx, eax
  loc_00486539: lea ecx, var_40
  loc_0048653C: call [00401358h] ; __vbaStrMove
  loc_00486542: push eax
  loc_00486543: push 0041B904h
  loc_00486548: call [00401084h] ; __vbaStrCat
  loc_0048654E: mov edx, eax
  loc_00486550: mov ecx, 004DC0ACh
  loc_00486555: call [00401358h] ; __vbaStrMove
  loc_0048655B: lea edx, var_40
  loc_0048655E: push edx
  loc_0048655F: lea eax, var_3C
  loc_00486562: push eax
  loc_00486563: lea ecx, var_38
  loc_00486566: push ecx
  loc_00486567: lea edx, var_34
  loc_0048656A: push edx
  loc_0048656B: lea eax, var_30
  loc_0048656E: push eax
  loc_0048656F: lea ecx, var_2C
  loc_00486572: push ecx
  loc_00486573: lea edx, var_28
  loc_00486576: push edx
  loc_00486577: push 00000007h
  loc_00486579: call [004012C8h] ; __vbaFreeStrList
  loc_0048657F: add esp, 00000020h
  loc_00486582: mov var_4, 00000041h
  loc_00486589: mov eax, [004DC0ACh]
  loc_0048658E: push eax
  loc_0048658F: push 0041B71Ch ; "StrConexao"
  loc_00486594: push 0041B690h ; "Conexao"
  loc_00486599: mov ecx, [004DC0C4h]
  loc_0048659F: push ecx
  loc_004865A0: call [00401010h] ; rtcSaveSetting
  loc_004865A6: mov var_4, 00000043h
  loc_004865AD: mov var_B4, 80020004h
  loc_004865B7: mov var_BC, 0000000Ah
  loc_004865C1: mov var_C4, 80020004h
  loc_004865CB: mov var_CC, 0000000Ah
  loc_004865D5: push 0041B738h ; "driver={SQL SERVER};server="
  loc_004865DA: mov edx, [004DC0B0h]
  loc_004865E0: push edx
  loc_004865E1: call [00401084h] ; __vbaStrCat
  loc_004865E7: mov edx, eax
  loc_004865E9: lea ecx, var_28
  loc_004865EC: call [00401358h] ; __vbaStrMove
  loc_004865F2: push eax
  loc_004865F3: push 0041B774h ; ";UID="
  loc_004865F8: call [00401084h] ; __vbaStrCat
  loc_004865FE: mov edx, eax
  loc_00486600: lea ecx, var_2C
  loc_00486603: call [00401358h] ; __vbaStrMove
  loc_00486609: push eax
  loc_0048660A: push 00000000h
  loc_0048660C: push 00000000h
  loc_0048660E: mov eax, 00000010h
  loc_00486613: call 0040C690h ; __vbaChkstk
  loc_00486618: mov eax, esp
  loc_0048661A: mov ecx, var_BC
  loc_00486620: mov [eax], ecx
  loc_00486622: mov edx, var_B8
  loc_00486628: mov [eax+00000004h], edx
  loc_0048662B: mov ecx, var_B4
  loc_00486631: mov [eax+00000008h], ecx
  loc_00486634: mov edx, var_B0
  loc_0048663A: mov [eax+0000000Ch], edx
  loc_0048663D: mov eax, [004DC0B8h]
  loc_00486642: push eax
  loc_00486643: call 004AE070h
  loc_00486648: mov edx, eax
  loc_0048664A: lea ecx, var_30
  loc_0048664D: call [00401358h] ; __vbaStrMove
  loc_00486653: push eax
  loc_00486654: call [00401084h] ; __vbaStrCat
  loc_0048665A: mov edx, eax
  loc_0048665C: lea ecx, var_34
  loc_0048665F: call [00401358h] ; __vbaStrMove
  loc_00486665: push eax
  loc_00486666: push 0041B784h ; ";PWD="
  loc_0048666B: call [00401084h] ; __vbaStrCat
  loc_00486671: mov edx, eax
  loc_00486673: lea ecx, var_38
  loc_00486676: call [00401358h] ; __vbaStrMove
  loc_0048667C: push eax
  loc_0048667D: push 00000000h
  loc_0048667F: push 00000000h
  loc_00486681: mov eax, 00000010h
  loc_00486686: call 0040C690h ; __vbaChkstk
  loc_0048668B: mov ecx, esp
  loc_0048668D: mov edx, var_CC
  loc_00486693: mov [ecx], edx
  loc_00486695: mov eax, var_C8
  loc_0048669B: mov [ecx+00000004h], eax
  loc_0048669E: mov edx, var_C4
  loc_004866A4: mov [ecx+00000008h], edx
  loc_004866A7: mov eax, var_C0
  loc_004866AD: mov [ecx+0000000Ch], eax
  loc_004866B0: mov ecx, [004DC0BCh]
  loc_004866B6: push ecx
  loc_004866B7: call 004AE070h
  loc_004866BC: mov edx, eax
  loc_004866BE: lea ecx, var_3C
  loc_004866C1: call [00401358h] ; __vbaStrMove
  loc_004866C7: push eax
  loc_004866C8: call [00401084h] ; __vbaStrCat
  loc_004866CE: mov edx, eax
  loc_004866D0: lea ecx, var_40
  loc_004866D3: call [00401358h] ; __vbaStrMove
  loc_004866D9: push eax
  loc_004866DA: push 0041B794h ; ";database="
  loc_004866DF: call [00401084h] ; __vbaStrCat
  loc_004866E5: mov edx, eax
  loc_004866E7: lea ecx, var_44
  loc_004866EA: call [00401358h] ; __vbaStrMove
  loc_004866F0: push eax
  loc_004866F1: mov edx, [004DC0B4h]
  loc_004866F7: push edx
  loc_004866F8: call [00401084h] ; __vbaStrCat
  loc_004866FE: mov edx, eax
  loc_00486700: mov ecx, 004DC0ACh
  loc_00486705: call [00401358h] ; __vbaStrMove
  loc_0048670B: lea eax, var_44
  loc_0048670E: push eax
  loc_0048670F: lea ecx, var_40
  loc_00486712: push ecx
  loc_00486713: lea edx, var_3C
  loc_00486716: push edx
  loc_00486717: lea eax, var_38
  loc_0048671A: push eax
  loc_0048671B: lea ecx, var_34
  loc_0048671E: push ecx
  loc_0048671F: lea edx, var_30
  loc_00486722: push edx
  loc_00486723: lea eax, var_2C
  loc_00486726: push eax
  loc_00486727: lea ecx, var_28
  loc_0048672A: push ecx
  loc_0048672B: push 00000008h
  loc_0048672D: call [004012C8h] ; __vbaFreeStrList
  loc_00486733: add esp, 00000024h
  loc_00486736: jmp 00486B30h
  loc_0048673B: mov var_4, 00000047h
  loc_00486742: mov var_B4, 004DC0ACh
  loc_0048674C: mov var_BC, 00004008h
  loc_00486756: lea edx, var_BC
  loc_0048675C: push edx
  loc_0048675D: lea eax, var_5C
  loc_00486760: push eax
  loc_00486761: call [00401184h] ; rtcUpperCaseVar
  loc_00486767: mov var_C4, 004DC0B8h
  loc_00486771: mov var_CC, 00004008h
  loc_0048677B: lea ecx, var_CC
  loc_00486781: push ecx
  loc_00486782: lea edx, var_6C
  loc_00486785: push edx
  loc_00486786: call [00401184h] ; rtcUpperCaseVar
  loc_0048678C: push 00000001h
  loc_0048678E: lea eax, var_5C
  loc_00486791: push eax
  loc_00486792: lea ecx, var_6C
  loc_00486795: push ecx
  loc_00486796: push 00000000h
  loc_00486798: lea edx, var_7C
  loc_0048679B: push edx
  loc_0048679C: call [00401260h] ; __vbaInStrVar
  loc_004867A2: push eax
  loc_004867A3: call [0040127Ch] ; __vbaI2Var
  loc_004867A9: mov var_24, ax
  loc_004867AD: lea eax, var_7C
  loc_004867B0: push eax
  loc_004867B1: lea ecx, var_5C
  loc_004867B4: push ecx
  loc_004867B5: lea edx, var_6C
  loc_004867B8: push edx
  loc_004867B9: push 00000003h
  loc_004867BB: call [0040104Ch] ; __vbaFreeVarList
  loc_004867C1: add esp, 00000010h
  loc_004867C4: mov var_4, 00000049h
  loc_004867CB: movsx eax, var_24
  loc_004867CF: test eax, eax
  loc_004867D1: jz 00486936h
  loc_004867D7: mov var_4, 0000004Bh
  loc_004867DE: mov var_B4, 004DC0ACh
  loc_004867E8: mov var_BC, 00004008h
  loc_004867F2: mov cx, var_24
  loc_004867F6: sub cx, 0001h
  loc_004867FA: jo 00486E96h
  loc_00486800: movsx edx, cx
  loc_00486803: push edx
  loc_00486804: lea eax, var_BC
  loc_0048680A: push eax
  loc_0048680B: lea ecx, var_5C
  loc_0048680E: push ecx
  loc_0048680F: call [00401340h] ; rtcLeftCharVar
  loc_00486815: mov var_C4, 80020004h
  loc_0048681F: mov var_CC, 0000000Ah
  loc_00486829: push 00000000h
  loc_0048682B: push 00000000h
  loc_0048682D: mov eax, 00000010h
  loc_00486832: call 0040C690h ; __vbaChkstk
  loc_00486837: mov edx, esp
  loc_00486839: mov eax, var_CC
  loc_0048683F: mov [edx], eax
  loc_00486841: mov ecx, var_C8
  loc_00486847: mov [edx+00000004h], ecx
  loc_0048684A: mov eax, var_C4
  loc_00486850: mov [edx+00000008h], eax
  loc_00486853: mov ecx, var_C0
  loc_00486859: mov [edx+0000000Ch], ecx
  loc_0048685C: mov edx, [004DC0B8h]
  loc_00486862: push edx
  loc_00486863: call 004AE070h
  loc_00486868: mov var_64, eax
  loc_0048686B: mov var_6C, 00000008h
  loc_00486872: mov var_84, 80020004h
  loc_0048687C: mov var_8C, 0000000Ah
  loc_00486886: mov var_D4, 004DC0ACh
  loc_00486890: mov var_DC, 00004008h
  loc_0048689A: lea eax, var_8C
  loc_004868A0: push eax
  loc_004868A1: movsx esi, var_24
  loc_004868A5: mov ecx, [004DC0B8h]
  loc_004868AB: push ecx
  loc_004868AC: call [0040103Ch] ; __vbaLenBstr
  loc_004868B2: add esi, eax
  loc_004868B4: jo 00486E96h
  loc_004868BA: push esi
  loc_004868BB: lea edx, var_DC
  loc_004868C1: push edx
  loc_004868C2: lea eax, var_9C
  loc_004868C8: push eax
  loc_004868C9: call [00401164h] ; rtcMidCharVar
  loc_004868CF: lea ecx, var_5C
  loc_004868D2: push ecx
  loc_004868D3: lea edx, var_6C
  loc_004868D6: push edx
  loc_004868D7: lea eax, var_7C
  loc_004868DA: push eax
  loc_004868DB: call [0040126Ch] ; __vbaVarCat
  loc_004868E1: push eax
  loc_004868E2: lea ecx, var_9C
  loc_004868E8: push ecx
  loc_004868E9: lea edx, var_AC
  loc_004868EF: push edx
  loc_004868F0: call [0040126Ch] ; __vbaVarCat
  loc_004868F6: push eax
  loc_004868F7: call [00401040h] ; __vbaStrVarMove
  loc_004868FD: mov edx, eax
  loc_004868FF: mov ecx, 004DC0ACh
  loc_00486904: call [00401358h] ; __vbaStrMove
  loc_0048690A: lea eax, var_AC
  loc_00486910: push eax
  loc_00486911: lea ecx, var_9C
  loc_00486917: push ecx
  loc_00486918: lea edx, var_7C
  loc_0048691B: push edx
  loc_0048691C: lea eax, var_8C
  loc_00486922: push eax
  loc_00486923: lea ecx, var_6C
  loc_00486926: push ecx
  loc_00486927: lea edx, var_5C
  loc_0048692A: push edx
  loc_0048692B: push 00000006h
  loc_0048692D: call [0040104Ch] ; __vbaFreeVarList
  loc_00486933: add esp, 0000001Ch
  loc_00486936: mov var_4, 0000004Fh
  loc_0048693D: mov var_B4, 004DC0ACh
  loc_00486947: mov var_BC, 00004008h
  loc_00486951: lea eax, var_BC
  loc_00486957: push eax
  loc_00486958: lea ecx, var_5C
  loc_0048695B: push ecx
  loc_0048695C: call [00401184h] ; rtcUpperCaseVar
  loc_00486962: mov var_C4, 004DC0BCh
  loc_0048696C: mov var_CC, 00004008h
  loc_00486976: lea edx, var_CC
  loc_0048697C: push edx
  loc_0048697D: lea eax, var_6C
  loc_00486980: push eax
  loc_00486981: call [00401184h] ; rtcUpperCaseVar
  loc_00486987: push 00000001h
  loc_00486989: lea ecx, var_5C
  loc_0048698C: push ecx
  loc_0048698D: lea edx, var_6C
  loc_00486990: push edx
  loc_00486991: push 00000000h
  loc_00486993: lea eax, var_7C
  loc_00486996: push eax
  loc_00486997: call [00401260h] ; __vbaInStrVar
  loc_0048699D: push eax
  loc_0048699E: call [0040127Ch] ; __vbaI2Var
  loc_004869A4: mov var_24, ax
  loc_004869A8: lea ecx, var_7C
  loc_004869AB: push ecx
  loc_004869AC: lea edx, var_5C
  loc_004869AF: push edx
  loc_004869B0: lea eax, var_6C
  loc_004869B3: push eax
  loc_004869B4: push 00000003h
  loc_004869B6: call [0040104Ch] ; __vbaFreeVarList
  loc_004869BC: add esp, 00000010h
  loc_004869BF: mov var_4, 00000051h
  loc_004869C6: movsx ecx, var_24
  loc_004869CA: test ecx, ecx
  loc_004869CC: jz 00486B30h
  loc_004869D2: mov var_4, 00000053h
  loc_004869D9: mov var_B4, 004DC0ACh
  loc_004869E3: mov var_BC, 00004008h
  loc_004869ED: mov dx, var_24
  loc_004869F1: sub dx, 0001h
  loc_004869F5: jo 00486E96h
  loc_004869FB: movsx eax, dx
  loc_004869FE: push eax
  loc_004869FF: lea ecx, var_BC
  loc_00486A05: push ecx
  loc_00486A06: lea edx, var_5C
  loc_00486A09: push edx
  loc_00486A0A: call [00401340h] ; rtcLeftCharVar
  loc_00486A10: mov var_C4, 80020004h
  loc_00486A1A: mov var_CC, 0000000Ah
  loc_00486A24: push 00000000h
  loc_00486A26: push 00000000h
  loc_00486A28: mov eax, 00000010h
  loc_00486A2D: call 0040C690h ; __vbaChkstk
  loc_00486A32: mov eax, esp
  loc_00486A34: mov ecx, var_CC
  loc_00486A3A: mov [eax], ecx
  loc_00486A3C: mov edx, var_C8
  loc_00486A42: mov [eax+00000004h], edx
  loc_00486A45: mov ecx, var_C4
  loc_00486A4B: mov [eax+00000008h], ecx
  loc_00486A4E: mov edx, var_C0
  loc_00486A54: mov [eax+0000000Ch], edx
  loc_00486A57: mov eax, [004DC0BCh]
  loc_00486A5C: push eax
  loc_00486A5D: call 004AE070h
  loc_00486A62: mov var_64, eax
  loc_00486A65: mov var_6C, 00000008h
  loc_00486A6C: mov var_84, 80020004h
  loc_00486A76: mov var_8C, 0000000Ah
  loc_00486A80: mov var_D4, 004DC0ACh
  loc_00486A8A: mov var_DC, 00004008h
  loc_00486A94: lea ecx, var_8C
  loc_00486A9A: push ecx
  loc_00486A9B: movsx esi, var_24
  loc_00486A9F: mov edx, [004DC0BCh]
  loc_00486AA5: push edx
  loc_00486AA6: call [0040103Ch] ; __vbaLenBstr
  loc_00486AAC: add esi, eax
  loc_00486AAE: jo 00486E96h
  loc_00486AB4: push esi
  loc_00486AB5: lea eax, var_DC
  loc_00486ABB: push eax
  loc_00486ABC: lea ecx, var_9C
  loc_00486AC2: push ecx
  loc_00486AC3: call [00401164h] ; rtcMidCharVar
  loc_00486AC9: lea edx, var_5C
  loc_00486ACC: push edx
  loc_00486ACD: lea eax, var_6C
  loc_00486AD0: push eax
  loc_00486AD1: lea ecx, var_7C
  loc_00486AD4: push ecx
  loc_00486AD5: call [0040126Ch] ; __vbaVarCat
  loc_00486ADB: push eax
  loc_00486ADC: lea edx, var_9C
  loc_00486AE2: push edx
  loc_00486AE3: lea eax, var_AC
  loc_00486AE9: push eax
  loc_00486AEA: call [0040126Ch] ; __vbaVarCat
  loc_00486AF0: push eax
  loc_00486AF1: call [00401040h] ; __vbaStrVarMove
  loc_00486AF7: mov edx, eax
  loc_00486AF9: mov ecx, 004DC0ACh
  loc_00486AFE: call [00401358h] ; __vbaStrMove
  loc_00486B04: lea ecx, var_AC
  loc_00486B0A: push ecx
  loc_00486B0B: lea edx, var_9C
  loc_00486B11: push edx
  loc_00486B12: lea eax, var_7C
  loc_00486B15: push eax
  loc_00486B16: lea ecx, var_8C
  loc_00486B1C: push ecx
  loc_00486B1D: lea edx, var_6C
  loc_00486B20: push edx
  loc_00486B21: lea eax, var_5C
  loc_00486B24: push eax
  loc_00486B25: push 00000006h
  loc_00486B27: call [0040104Ch] ; __vbaFreeVarList
  loc_00486B2D: add esp, 0000001Ch
  loc_00486B30: mov var_4, 00000059h
  loc_00486B37: mov var_B4, 80020004h
  loc_00486B41: mov var_BC, 0000000Ah
  loc_00486B4B: push 00000000h
  loc_00486B4D: push 00000000h
  loc_00486B4F: mov eax, 00000010h
  loc_00486B54: call 0040C690h ; __vbaChkstk
  loc_00486B59: mov ecx, esp
  loc_00486B5B: mov edx, var_BC
  loc_00486B61: mov [ecx], edx
  loc_00486B63: mov eax, var_B8
  loc_00486B69: mov [ecx+00000004h], eax
  loc_00486B6C: mov edx, var_B4
  loc_00486B72: mov [ecx+00000008h], edx
  loc_00486B75: mov eax, var_B0
  loc_00486B7B: mov [ecx+0000000Ch], eax
  loc_00486B7E: mov ecx, [004DC0B8h]
  loc_00486B84: push ecx
  loc_00486B85: call 004AE070h
  loc_00486B8A: mov edx, eax
  loc_00486B8C: mov ecx, 004DC0B8h
  loc_00486B91: call [00401358h] ; __vbaStrMove
  loc_00486B97: mov var_4, 0000005Bh
  loc_00486B9E: mov var_B4, 80020004h
  loc_00486BA8: mov var_BC, 0000000Ah
  loc_00486BB2: push 00000000h
  loc_00486BB4: push 00000000h
  loc_00486BB6: mov eax, 00000010h
  loc_00486BBB: call 0040C690h ; __vbaChkstk
  loc_00486BC0: mov edx, esp
  loc_00486BC2: mov eax, var_BC
  loc_00486BC8: mov [edx], eax
  loc_00486BCA: mov ecx, var_B8
  loc_00486BD0: mov [edx+00000004h], ecx
  loc_00486BD3: mov eax, var_B4
  loc_00486BD9: mov [edx+00000008h], eax
  loc_00486BDC: mov ecx, var_B0
  loc_00486BE2: mov [edx+0000000Ch], ecx
  loc_00486BE5: mov edx, [004DC0BCh]
  loc_00486BEB: push edx
  loc_00486BEC: call 004AE070h
  loc_00486BF1: mov edx, eax
  loc_00486BF3: mov ecx, 004DC0BCh
  loc_00486BF8: call [00401358h] ; __vbaStrMove
  loc_00486BFE: jmp 00486E0Ch
  loc_00486C03: mov var_4, 0000005Eh
  loc_00486C0A: mov edx, 0041BBB8h ; "IniVarConexao"
  loc_00486C0F: lea ecx, var_2C
  loc_00486C12: call [004012B8h] ; __vbaStrCopy
  loc_00486C18: mov edx, 0041845Ch ; "basRotinasBingo"
  loc_00486C1D: lea ecx, var_28
  loc_00486C20: call [004012B8h] ; __vbaStrCopy
  loc_00486C26: lea eax, var_2C
  loc_00486C29: push eax
  loc_00486C2A: lea ecx, var_28
  loc_00486C2D: push ecx
  loc_00486C2E: call 004D89D0h
  loc_00486C33: mov var_104, eax
  loc_00486C39: lea edx, var_2C
  loc_00486C3C: push edx
  loc_00486C3D: lea eax, var_28
  loc_00486C40: push eax
  loc_00486C41: push 00000002h
  loc_00486C43: call [004012C8h] ; __vbaFreeStrList
  loc_00486C49: add esp, 0000000Ch
  loc_00486C4C: mov ecx, var_104
  loc_00486C52: mov var_11C, ecx
  loc_00486C58: cmp var_11C, 00000003h
  loc_00486C5F: jz 00486C85h
  loc_00486C61: cmp var_11C, 00000004h
  loc_00486C68: jz 00486DECh
  loc_00486C6E: cmp var_11C, 00000005h
  loc_00486C75: jz 00486DFDh
  loc_00486C7B: jmp 00486E0Ch
  loc_00486C80: jmp 00486E0Ch
  loc_00486C85: mov var_4, 00000060h
  loc_00486C8C: call [004012DCh] ; rtcErrObj
  loc_00486C92: push eax
  loc_00486C93: lea edx, var_4C
  loc_00486C96: push edx
  loc_00486C97: call [004010FCh] ; __vbaObjSet
  loc_00486C9D: mov var_FC, eax
  loc_00486CA3: mov var_84, 80020004h
  loc_00486CAD: mov var_8C, 0000000Ah
  loc_00486CB7: mov var_74, 80020004h
  loc_00486CBE: mov var_7C, 0000000Ah
  loc_00486CC5: mov var_64, 80020004h
  loc_00486CCC: mov var_6C, 0000000Ah
  loc_00486CD3: mov var_54, 80020004h
  loc_00486CDA: mov var_5C, 0000000Ah
  loc_00486CE1: call [004012DCh] ; rtcErrObj
  loc_00486CE7: push eax
  loc_00486CE8: lea eax, var_48
  loc_00486CEB: push eax
  loc_00486CEC: call [004010FCh] ; __vbaObjSet
  loc_00486CF2: mov var_F4, eax
  loc_00486CF8: lea ecx, var_F0
  loc_00486CFE: push ecx
  loc_00486CFF: mov edx, var_F4
  loc_00486D05: mov eax, [edx]
  loc_00486D07: mov ecx, var_F4
  loc_00486D0D: push ecx
  loc_00486D0E: call [eax+0000001Ch]
  loc_00486D11: fnclex
  loc_00486D13: mov var_F8, eax
  loc_00486D19: cmp var_F8, 00000000h
  loc_00486D20: jge 00486D45h
  loc_00486D22: push 0000001Ch
  loc_00486D24: push 004188D4h
  loc_00486D29: mov edx, var_F4
  loc_00486D2F: push edx
  loc_00486D30: mov eax, var_F8
  loc_00486D36: push eax
  loc_00486D37: call [004010A8h] ; __vbaHresultCheckObj
  loc_00486D3D: mov var_120, eax
  loc_00486D43: jmp 00486D4Fh
  loc_00486D45: mov var_120, 00000000h
  loc_00486D4F: lea ecx, var_8C
  loc_00486D55: push ecx
  loc_00486D56: lea edx, var_7C
  loc_00486D59: push edx
  loc_00486D5A: lea eax, var_6C
  loc_00486D5D: push eax
  loc_00486D5E: lea ecx, var_5C
  loc_00486D61: push ecx
  loc_00486D62: mov edx, var_F0
  loc_00486D68: push edx
  loc_00486D69: mov eax, var_FC
  loc_00486D6F: mov ecx, [eax]
  loc_00486D71: mov edx, var_FC
  loc_00486D77: push edx
  loc_00486D78: call [ecx+00000044h]
  loc_00486D7B: fnclex
  loc_00486D7D: mov var_100, eax
  loc_00486D83: cmp var_100, 00000000h
  loc_00486D8A: jge 00486DAFh
  loc_00486D8C: push 00000044h
  loc_00486D8E: push 004188D4h
  loc_00486D93: mov eax, var_FC
  loc_00486D99: push eax
  loc_00486D9A: mov ecx, var_100
  loc_00486DA0: push ecx
  loc_00486DA1: call [004010A8h] ; __vbaHresultCheckObj
  loc_00486DA7: mov var_124, eax
  loc_00486DAD: jmp 00486DB9h
  loc_00486DAF: mov var_124, 00000000h
  loc_00486DB9: lea edx, var_4C
  loc_00486DBC: push edx
  loc_00486DBD: lea eax, var_48
  loc_00486DC0: push eax
  loc_00486DC1: push 00000002h
  loc_00486DC3: call [00401058h] ; __vbaFreeObjList
  loc_00486DC9: add esp, 0000000Ch
  loc_00486DCC: lea ecx, var_8C
  loc_00486DD2: push ecx
  loc_00486DD3: lea edx, var_7C
  loc_00486DD6: push edx
  loc_00486DD7: lea eax, var_6C
  loc_00486DDA: push eax
  loc_00486DDB: lea ecx, var_5C
  loc_00486DDE: push ecx
  loc_00486DDF: push 00000004h
  loc_00486DE1: call [0040104Ch] ; __vbaFreeVarList
  loc_00486DE7: add esp, 00000014h
  loc_00486DEA: jmp 00486E0Ch
  loc_00486DEC: mov var_4, 00000062h
  loc_00486DF3: push FFFFFFFEh
  loc_00486DF5: call [0040107Ch] ; __vbaResume
  loc_00486DFB: jmp 00486E0Ch
  loc_00486DFD: mov var_4, 00000064h
  loc_00486E04: push FFFFFFFFh
  loc_00486E06: call [0040107Ch] ; __vbaResume
  loc_00486E0C: call [004010E0h] ; __vbaExitProc
  loc_00486E12: push 00486E85h
  loc_00486E17: jmp 00486E84h
  loc_00486E19: lea edx, var_44
  loc_00486E1C: push edx
  loc_00486E1D: lea eax, var_40
  loc_00486E20: push eax
  loc_00486E21: lea ecx, var_3C
  loc_00486E24: push ecx
  loc_00486E25: lea edx, var_38
  loc_00486E28: push edx
  loc_00486E29: lea eax, var_34
  loc_00486E2C: push eax
  loc_00486E2D: lea ecx, var_30
  loc_00486E30: push ecx
  loc_00486E31: lea edx, var_2C
  loc_00486E34: push edx
  loc_00486E35: lea eax, var_28
  loc_00486E38: push eax
  loc_00486E39: push 00000008h
  loc_00486E3B: call [004012C8h] ; __vbaFreeStrList
  loc_00486E41: add esp, 00000024h
  loc_00486E44: lea ecx, var_4C
  loc_00486E47: push ecx
  loc_00486E48: lea edx, var_48
  loc_00486E4B: push edx
  loc_00486E4C: push 00000002h
  loc_00486E4E: call [00401058h] ; __vbaFreeObjList
  loc_00486E54: add esp, 0000000Ch
  loc_00486E57: lea eax, var_AC
  loc_00486E5D: push eax
  loc_00486E5E: lea ecx, var_9C
  loc_00486E64: push ecx
  loc_00486E65: lea edx, var_8C
  loc_00486E6B: push edx
  loc_00486E6C: lea eax, var_7C
  loc_00486E6F: push eax
  loc_00486E70: lea ecx, var_6C
  loc_00486E73: push ecx
  loc_00486E74: lea edx, var_5C
  loc_00486E77: push edx
  loc_00486E78: push 00000006h
  loc_00486E7A: call [0040104Ch] ; __vbaFreeVarList
  loc_00486E80: add esp, 0000001Ch
  loc_00486E83: ret
  loc_00486E84: ret
  loc_00486E85: mov ecx, var_20
  loc_00486E88: mov fs:[00000000h], ecx
  loc_00486E8F: pop edi
  loc_00486E90: pop esi
  loc_00486E91: pop ebx
  loc_00486E92: mov esp, ebp
  loc_00486E94: pop ebp
  loc_00486E95: ret
End Sub

Private Sub Proc_5_1_486EA0() '486EA0
  loc_00486EA0: push ebp
  loc_00486EA1: mov ebp, esp
  loc_00486EA3: sub esp, 00000018h
  loc_00486EA6: push 0040C696h ; __vbaExceptHandler
  loc_00486EAB: mov eax, fs:[00000000h]
  loc_00486EB1: push eax
  loc_00486EB2: mov fs:[00000000h], esp
  loc_00486EB9: mov eax, 000000D0h
  loc_00486EBE: call 0040C690h ; __vbaChkstk
  loc_00486EC3: push ebx
  loc_00486EC4: push esi
  loc_00486EC5: push edi
  loc_00486EC6: mov var_18, esp
  loc_00486EC9: mov var_14, 00402AC8h ; "|"
  loc_00486ED0: mov var_10, 00000000h
  loc_00486ED7: mov var_C, 00000000h
  loc_00486EDE: mov var_4, 00000001h
  loc_00486EE5: mov var_4, 00000002h
  loc_00486EEC: push 00000001h
  loc_00486EEE: call [004010F8h] ; __vbaOnError
  loc_00486EF4: mov var_4, 00000004h
  loc_00486EFB: mov eax, arg_8
  loc_00486EFE: mov cx, [eax]
  loc_00486F01: mov var_CC, cx
  loc_00486F08: mov var_4, 00000005h
  loc_00486F0F: mov ecx, 0000000Ah
  loc_00486F14: call [004011A8h] ; __vbaI2I4
  loc_00486F1A: cmp var_CC, ax
  loc_00486F21: jnz 00486F3Dh
  loc_00486F23: mov var_4, 00000007h
  loc_00486F2A: mov edx, 0041BEA0h ; "Quina"
  loc_00486F2F: lea ecx, var_24
  loc_00486F32: call [004012B8h] ; __vbaStrCopy
  loc_00486F38: jmp 00487038h
  loc_00486F3D: mov var_4, 00000008h
  loc_00486F44: mov ecx, 0000000Bh
  loc_00486F49: call [004011A8h] ; __vbaI2I4
  loc_00486F4F: cmp var_CC, ax
  loc_00486F56: jnz 00486F72h
  loc_00486F58: mov var_4, 0000000Ah
  loc_00486F5F: mov edx, 0041BEB0h ; "Loto"
  loc_00486F64: lea ecx, var_24
  loc_00486F67: call [004012B8h] ; __vbaStrCopy
  loc_00486F6D: jmp 00487038h
  loc_00486F72: mov var_4, 0000000Bh
  loc_00486F79: mov ecx, 000000FEh
  loc_00486F7E: call [004011A8h] ; __vbaI2I4
  loc_00486F84: cmp var_CC, ax
  loc_00486F8B: jnz 00486FA7h
  loc_00486F8D: mov var_4, 0000000Dh
  loc_00486F94: mov edx, 0041BEC0h ; "Cancel."
  loc_00486F99: lea ecx, var_24
  loc_00486F9C: call [004012B8h] ; __vbaStrCopy
  loc_00486FA2: jmp 00487038h
  loc_00486FA7: mov var_4, 0000000Eh
  loc_00486FAE: mov ecx, 00000001h
  loc_00486FB3: call [004011A8h] ; __vbaI2I4
  loc_00486FB9: cmp var_CC, ax
  loc_00486FC0: jnz 00486FD9h
  loc_00486FC2: mov var_4, 00000010h
  loc_00486FC9: mov edx, 0041B7E4h ; "Em Venda"
  loc_00486FCE: lea ecx, var_24
  loc_00486FD1: call [004012B8h] ; __vbaStrCopy
  loc_00486FD7: jmp 00487038h
  loc_00486FD9: mov var_4, 00000011h
  loc_00486FE0: mov ecx, 000000FFh
  loc_00486FE5: call [004011A8h] ; __vbaI2I4
  loc_00486FEB: cmp var_CC, ax
  loc_00486FF2: jnz 0048700Bh
  loc_00486FF4: mov var_4, 00000013h
  loc_00486FFB: mov edx, 0041BED4h ; "Encerrada"
  loc_00487000: lea ecx, var_24
  loc_00487003: call [004012B8h] ; __vbaStrCopy
  loc_00487009: jmp 00487038h
  loc_0048700B: mov var_4, 00000014h
  loc_00487012: xor ecx, ecx
  loc_00487014: call [004011A8h] ; __vbaI2I4
  loc_0048701A: cmp var_CC, ax
  loc_00487021: jnz 00487038h
  loc_00487023: mov var_4, 00000016h
  loc_0048702A: mov edx, 0041BEECh ; "Proces. Pré-Venda"
  loc_0048702F: lea ecx, var_24
  loc_00487032: call [004012B8h] ; __vbaStrCopy
  loc_00487038: jmp 0048723Ah
  loc_0048703D: mov var_4, 0000001Ah
  loc_00487044: mov edx, 0041BE84h ; "DescJogada"
  loc_00487049: lea ecx, var_2C
  loc_0048704C: call [004012B8h] ; __vbaStrCopy
  loc_00487052: mov edx, 0041845Ch ; "basRotinasBingo"
  loc_00487057: lea ecx, var_28
  loc_0048705A: call [004012B8h] ; __vbaStrCopy
  loc_00487060: lea edx, var_2C
  loc_00487063: push edx
  loc_00487064: lea eax, var_28
  loc_00487067: push eax
  loc_00487068: call 004D89D0h
  loc_0048706D: mov var_D0, eax
  loc_00487073: lea ecx, var_2C
  loc_00487076: push ecx
  loc_00487077: lea edx, var_28
  loc_0048707A: push edx
  loc_0048707B: push 00000002h
  loc_0048707D: call [004012C8h] ; __vbaFreeStrList
  loc_00487083: add esp, 0000000Ch
  loc_00487086: mov eax, var_D0
  loc_0048708C: mov var_E8, eax
  loc_00487092: cmp var_E8, 00000003h
  loc_00487099: jz 004870BFh
  loc_0048709B: cmp var_E8, 00000004h
  loc_004870A2: jz 0048721Ah
  loc_004870A8: cmp var_E8, 00000005h
  loc_004870AF: jz 0048722Bh
  loc_004870B5: jmp 0048723Ah
  loc_004870BA: jmp 0048723Ah
  loc_004870BF: mov var_4, 0000001Ch
  loc_004870C6: call [004012DCh] ; rtcErrObj
  loc_004870CC: push eax
  loc_004870CD: lea ecx, var_34
  loc_004870D0: push ecx
  loc_004870D1: call [004010FCh] ; __vbaObjSet
  loc_004870D7: mov var_C4, eax
  loc_004870DD: mov var_6C, 80020004h
  loc_004870E4: mov var_74, 0000000Ah
  loc_004870EB: mov var_5C, 80020004h
  loc_004870F2: mov var_64, 0000000Ah
  loc_004870F9: mov var_4C, 80020004h
  loc_00487100: mov var_54, 0000000Ah
  loc_00487107: mov var_3C, 80020004h
  loc_0048710E: mov var_44, 0000000Ah
  loc_00487115: call [004012DCh] ; rtcErrObj
  loc_0048711B: push eax
  loc_0048711C: lea edx, var_30
  loc_0048711F: push edx
  loc_00487120: call [004010FCh] ; __vbaObjSet
  loc_00487126: mov var_BC, eax
  loc_0048712C: lea eax, var_B8
  loc_00487132: push eax
  loc_00487133: mov ecx, var_BC
  loc_00487139: mov edx, [ecx]
  loc_0048713B: mov eax, var_BC
  loc_00487141: push eax
  loc_00487142: call [edx+0000001Ch]
  loc_00487145: fnclex
  loc_00487147: mov var_C0, eax
  loc_0048714D: cmp var_C0, 00000000h
  loc_00487154: jge 00487179h
  loc_00487156: push 0000001Ch
  loc_00487158: push 004188D4h
  loc_0048715D: mov ecx, var_BC
  loc_00487163: push ecx
  loc_00487164: mov edx, var_C0
  loc_0048716A: push edx
  loc_0048716B: call [004010A8h] ; __vbaHresultCheckObj
  loc_00487171: mov var_EC, eax
  loc_00487177: jmp 00487183h
  loc_00487179: mov var_EC, 00000000h
  loc_00487183: lea eax, var_74
  loc_00487186: push eax
  loc_00487187: lea ecx, var_64
  loc_0048718A: push ecx
  loc_0048718B: lea edx, var_54
  loc_0048718E: push edx
  loc_0048718F: lea eax, var_44
  loc_00487192: push eax
  loc_00487193: mov ecx, var_B8
  loc_00487199: push ecx
  loc_0048719A: mov edx, var_C4
  loc_004871A0: mov eax, [edx]
  loc_004871A2: mov ecx, var_C4
  loc_004871A8: push ecx
  loc_004871A9: call [eax+00000044h]
  loc_004871AC: fnclex
  loc_004871AE: mov var_C8, eax
  loc_004871B4: cmp var_C8, 00000000h
  loc_004871BB: jge 004871E0h
  loc_004871BD: push 00000044h
  loc_004871BF: push 004188D4h
  loc_004871C4: mov edx, var_C4
  loc_004871CA: push edx
  loc_004871CB: mov eax, var_C8
  loc_004871D1: push eax
  loc_004871D2: call [004010A8h] ; __vbaHresultCheckObj
  loc_004871D8: mov var_F0, eax
  loc_004871DE: jmp 004871EAh
  loc_004871E0: mov var_F0, 00000000h
  loc_004871EA: lea ecx, var_34
  loc_004871ED: push ecx
  loc_004871EE: lea edx, var_30
  loc_004871F1: push edx
  loc_004871F2: push 00000002h
  loc_004871F4: call [00401058h] ; __vbaFreeObjList
  loc_004871FA: add esp, 0000000Ch
  loc_004871FD: lea eax, var_74
  loc_00487200: push eax
  loc_00487201: lea ecx, var_64
  loc_00487204: push ecx
  loc_00487205: lea edx, var_54
  loc_00487208: push edx
  loc_00487209: lea eax, var_44
  loc_0048720C: push eax
  loc_0048720D: push 00000004h
  loc_0048720F: call [0040104Ch] ; __vbaFreeVarList
  loc_00487215: add esp, 00000014h
  loc_00487218: jmp 0048723Ah
  loc_0048721A: mov var_4, 0000001Eh
  loc_00487221: push FFFFFFFEh
  loc_00487223: call [0040107Ch] ; __vbaResume
  loc_00487229: jmp 0048723Ah
  loc_0048722B: mov var_4, 00000020h
  loc_00487232: push FFFFFFFFh
  loc_00487234: call [0040107Ch] ; __vbaResume
  loc_0048723A: call [004010E0h] ; __vbaExitProc
  loc_00487240: push 0048729Dh
  loc_00487245: jmp 0048729Ch
  loc_00487247: mov ecx, var_10
  loc_0048724A: and ecx, 00000004h
  loc_0048724D: test ecx, ecx
  loc_0048724F: jz 0048725Ah
  loc_00487251: lea ecx, var_24
  loc_00487254: call [004013A8h] ; __vbaFreeStr
  loc_0048725A: lea edx, var_2C
  loc_0048725D: push edx
  loc_0048725E: lea eax, var_28
  loc_00487261: push eax
  loc_00487262: push 00000002h
  loc_00487264: call [004012C8h] ; __vbaFreeStrList
  loc_0048726A: add esp, 0000000Ch
  loc_0048726D: lea ecx, var_34
  loc_00487270: push ecx
  loc_00487271: lea edx, var_30
  loc_00487274: push edx
  loc_00487275: push 00000002h
  loc_00487277: call [00401058h] ; __vbaFreeObjList
  loc_0048727D: add esp, 0000000Ch
  loc_00487280: lea eax, var_74
  loc_00487283: push eax
  loc_00487284: lea ecx, var_64
  loc_00487287: push ecx
  loc_00487288: lea edx, var_54
  loc_0048728B: push edx
  loc_0048728C: lea eax, var_44
  loc_0048728F: push eax
  loc_00487290: push 00000004h
  loc_00487292: call [0040104Ch] ; __vbaFreeVarList
  loc_00487298: add esp, 00000014h
  loc_0048729B: ret
  loc_0048729C: ret
  loc_0048729D: mov eax, var_24
  loc_004872A0: mov ecx, var_20
  loc_004872A3: mov fs:[00000000h], ecx
  loc_004872AA: pop edi
  loc_004872AB: pop esi
  loc_004872AC: pop ebx
  loc_004872AD: mov esp, ebp
  loc_004872AF: pop ebp
  loc_004872B0: retn 0004h
End Sub

Private Sub Proc_5_2_4872C0() '4872C0
  loc_004872C0: push ebp
  loc_004872C1: mov ebp, esp
  loc_004872C3: sub esp, 00000018h
  loc_004872C6: push 0040C696h ; __vbaExceptHandler
  loc_004872CB: mov eax, fs:[00000000h]
  loc_004872D1: push eax
  loc_004872D2: mov fs:[00000000h], esp
  loc_004872D9: mov eax, 000000D4h
  loc_004872DE: call 0040C690h ; __vbaChkstk
  loc_004872E3: push ebx
  loc_004872E4: push esi
  loc_004872E5: push edi
  loc_004872E6: mov var_18, esp
  loc_004872E9: mov var_14, 00402BD0h ; "|"
  loc_004872F0: mov var_10, 00000000h
  loc_004872F7: mov var_C, 00000000h
  loc_004872FE: mov var_4, 00000001h
  loc_00487305: mov var_4, 00000002h
  loc_0048730C: push 00000001h
  loc_0048730E: call [004010F8h] ; __vbaOnError
  loc_00487314: mov var_4, 00000004h
  loc_0048731B: mov eax, arg_8
  loc_0048731E: mov ecx, [eax]
  loc_00487320: mov var_CC, ecx
  loc_00487326: mov edx, var_CC
  loc_0048732C: mov var_E8, edx
  loc_00487332: cmp var_E8, 00000004h
  loc_00487339: ja 004873BFh
  loc_0048733F: mov eax, var_E8
  loc_00487345: jmp [eax*4+0048763Ah]
  loc_0048734C: jmp 004873BFh
  loc_0048734E: mov var_4, 00000007h
  loc_00487355: mov edx, 0041BF38h ; "Teste"
  loc_0048735A: lea ecx, var_24
  loc_0048735D: call [004012B8h] ; __vbaStrCopy
  loc_00487363: jmp 004873BFh
  loc_00487365: mov var_4, 0000000Ah
  loc_0048736C: mov edx, 0041BF48h ; "Especial"
  loc_00487371: lea ecx, var_24
  loc_00487374: call [004012B8h] ; __vbaStrCopy
  loc_0048737A: jmp 004873BFh
  loc_0048737C: mov var_4, 0000000Dh
  loc_00487383: mov edx, 0041BF60h ; "Padrão"
  loc_00487388: lea ecx, var_24
  loc_0048738B: call [004012B8h] ; __vbaStrCopy
  loc_00487391: jmp 004873BFh
  loc_00487393: mov var_4, 00000010h
  loc_0048739A: mov edx, 0041BF74h ; "Prêmio Garantido"
  loc_0048739F: lea ecx, var_24
  loc_004873A2: call [004012B8h] ; __vbaStrCopy
  loc_004873A8: jmp 004873BFh
  loc_004873AA: mov var_4, 00000013h
  loc_004873B1: mov edx, 0041BF9Ch ; "Especial (Prêmio Garantido)"
  loc_004873B6: lea ecx, var_24
  loc_004873B9: call [004012B8h] ; __vbaStrCopy
  loc_004873BF: jmp 004875C1h
  loc_004873C4: mov var_4, 00000017h
  loc_004873CB: mov edx, 0041BF14h ; "DescTipoRodada"
  loc_004873D0: lea ecx, var_2C
  loc_004873D3: call [004012B8h] ; __vbaStrCopy
  loc_004873D9: mov edx, 0041845Ch ; "basRotinasBingo"
  loc_004873DE: lea ecx, var_28
  loc_004873E1: call [004012B8h] ; __vbaStrCopy
  loc_004873E7: lea ecx, var_2C
  loc_004873EA: push ecx
  loc_004873EB: lea edx, var_28
  loc_004873EE: push edx
  loc_004873EF: call 004D89D0h
  loc_004873F4: mov var_D0, eax
  loc_004873FA: lea eax, var_2C
  loc_004873FD: push eax
  loc_004873FE: lea ecx, var_28
  loc_00487401: push ecx
  loc_00487402: push 00000002h
  loc_00487404: call [004012C8h] ; __vbaFreeStrList
  loc_0048740A: add esp, 0000000Ch
  loc_0048740D: mov edx, var_D0
  loc_00487413: mov var_EC, edx
  loc_00487419: cmp var_EC, 00000003h
  loc_00487420: jz 00487446h
  loc_00487422: cmp var_EC, 00000004h
  loc_00487429: jz 004875A1h
  loc_0048742F: cmp var_EC, 00000005h
  loc_00487436: jz 004875B2h
  loc_0048743C: jmp 004875C1h
  loc_00487441: jmp 004875C1h
  loc_00487446: mov var_4, 00000019h
  loc_0048744D: call [004012DCh] ; rtcErrObj
  loc_00487453: push eax
  loc_00487454: lea eax, var_34
  loc_00487457: push eax
  loc_00487458: call [004010FCh] ; __vbaObjSet
  loc_0048745E: mov var_C4, eax
  loc_00487464: mov var_6C, 80020004h
  loc_0048746B: mov var_74, 0000000Ah
  loc_00487472: mov var_5C, 80020004h
  loc_00487479: mov var_64, 0000000Ah
  loc_00487480: mov var_4C, 80020004h
  loc_00487487: mov var_54, 0000000Ah
  loc_0048748E: mov var_3C, 80020004h
  loc_00487495: mov var_44, 0000000Ah
  loc_0048749C: call [004012DCh] ; rtcErrObj
  loc_004874A2: push eax
  loc_004874A3: lea ecx, var_30
  loc_004874A6: push ecx
  loc_004874A7: call [004010FCh] ; __vbaObjSet
  loc_004874AD: mov var_BC, eax
  loc_004874B3: lea edx, var_B8
  loc_004874B9: push edx
  loc_004874BA: mov eax, var_BC
  loc_004874C0: mov ecx, [eax]
  loc_004874C2: mov edx, var_BC
  loc_004874C8: push edx
  loc_004874C9: call [ecx+0000001Ch]
  loc_004874CC: fnclex
  loc_004874CE: mov var_C0, eax
  loc_004874D4: cmp var_C0, 00000000h
  loc_004874DB: jge 00487500h
  loc_004874DD: push 0000001Ch
  loc_004874DF: push 004188D4h
  loc_004874E4: mov eax, var_BC
  loc_004874EA: push eax
  loc_004874EB: mov ecx, var_C0
  loc_004874F1: push ecx
  loc_004874F2: call [004010A8h] ; __vbaHresultCheckObj
  loc_004874F8: mov var_F0, eax
  loc_004874FE: jmp 0048750Ah
  loc_00487500: mov var_F0, 00000000h
  loc_0048750A: lea edx, var_74
  loc_0048750D: push edx
  loc_0048750E: lea eax, var_64
  loc_00487511: push eax
  loc_00487512: lea ecx, var_54
  loc_00487515: push ecx
  loc_00487516: lea edx, var_44
  loc_00487519: push edx
  loc_0048751A: mov eax, var_B8
  loc_00487520: push eax
  loc_00487521: mov ecx, var_C4
  loc_00487527: mov edx, [ecx]
  loc_00487529: mov eax, var_C4
  loc_0048752F: push eax
  loc_00487530: call [edx+00000044h]
  loc_00487533: fnclex
  loc_00487535: mov var_C8, eax
  loc_0048753B: cmp var_C8, 00000000h
  loc_00487542: jge 00487567h
  loc_00487544: push 00000044h
  loc_00487546: push 004188D4h
  loc_0048754B: mov ecx, var_C4
  loc_00487551: push ecx
  loc_00487552: mov edx, var_C8
  loc_00487558: push edx
  loc_00487559: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048755F: mov var_F4, eax
  loc_00487565: jmp 00487571h
  loc_00487567: mov var_F4, 00000000h
  loc_00487571: lea eax, var_34
  loc_00487574: push eax
  loc_00487575: lea ecx, var_30
  loc_00487578: push ecx
  loc_00487579: push 00000002h
  loc_0048757B: call [00401058h] ; __vbaFreeObjList
  loc_00487581: add esp, 0000000Ch
  loc_00487584: lea edx, var_74
  loc_00487587: push edx
  loc_00487588: lea eax, var_64
  loc_0048758B: push eax
  loc_0048758C: lea ecx, var_54
  loc_0048758F: push ecx
  loc_00487590: lea edx, var_44
  loc_00487593: push edx
  loc_00487594: push 00000004h
  loc_00487596: call [0040104Ch] ; __vbaFreeVarList
  loc_0048759C: add esp, 00000014h
  loc_0048759F: jmp 004875C1h
  loc_004875A1: mov var_4, 0000001Bh
  loc_004875A8: push FFFFFFFEh
  loc_004875AA: call [0040107Ch] ; __vbaResume
  loc_004875B0: jmp 004875C1h
  loc_004875B2: mov var_4, 0000001Dh
  loc_004875B9: push FFFFFFFFh
  loc_004875BB: call [0040107Ch] ; __vbaResume
  loc_004875C1: call [004010E0h] ; __vbaExitProc
  loc_004875C7: push 00487624h
  loc_004875CC: jmp 00487623h
  loc_004875CE: mov eax, var_10
  loc_004875D1: and eax, 00000004h
  loc_004875D4: test eax, eax
  loc_004875D6: jz 004875E1h
  loc_004875D8: lea ecx, var_24
  loc_004875DB: call [004013A8h] ; __vbaFreeStr
  loc_004875E1: lea ecx, var_2C
  loc_004875E4: push ecx
  loc_004875E5: lea edx, var_28
  loc_004875E8: push edx
  loc_004875E9: push 00000002h
  loc_004875EB: call [004012C8h] ; __vbaFreeStrList
  loc_004875F1: add esp, 0000000Ch
  loc_004875F4: lea eax, var_34
  loc_004875F7: push eax
  loc_004875F8: lea ecx, var_30
  loc_004875FB: push ecx
  loc_004875FC: push 00000002h
  loc_004875FE: call [00401058h] ; __vbaFreeObjList
  loc_00487604: add esp, 0000000Ch
  loc_00487607: lea edx, var_74
  loc_0048760A: push edx
  loc_0048760B: lea eax, var_64
  loc_0048760E: push eax
  loc_0048760F: lea ecx, var_54
  loc_00487612: push ecx
  loc_00487613: lea edx, var_44
  loc_00487616: push edx
  loc_00487617: push 00000004h
  loc_00487619: call [0040104Ch] ; __vbaFreeVarList
  loc_0048761F: add esp, 00000014h
  loc_00487622: ret
  loc_00487623: ret
  loc_00487624: mov eax, var_24
  loc_00487627: mov ecx, var_20
  loc_0048762A: mov fs:[00000000h], ecx
  loc_00487631: pop edi
  loc_00487632: pop esi
  loc_00487633: pop ebx
  loc_00487634: mov esp, ebp
  loc_00487636: pop ebp
  loc_00487637: retn 0004h
End Sub

Private Sub Proc_5_3_487650() '487650
  loc_00487650: push ebp
  loc_00487651: mov ebp, esp
  loc_00487653: sub esp, 00000018h
  loc_00487656: push 0040C696h ; __vbaExceptHandler
  loc_0048765B: mov eax, fs:[00000000h]
  loc_00487661: push eax
  loc_00487662: mov fs:[00000000h], esp
  loc_00487669: mov eax, 000000F4h
  loc_0048766E: call 0040C690h ; __vbaChkstk
  loc_00487673: push ebx
  loc_00487674: push esi
  loc_00487675: push edi
  loc_00487676: mov var_18, esp
  loc_00487679: mov var_14, 00402CD0h
  loc_00487680: mov var_10, 00000000h
  loc_00487687: mov var_C, 00000000h
  loc_0048768E: mov var_4, 00000001h
  loc_00487695: mov var_4, 00000002h
  loc_0048769C: push 00000001h
  loc_0048769E: call [004010F8h] ; __vbaOnError
  loc_004876A4: mov var_4, 00000005h
  loc_004876AB: mov eax, arg_8
  loc_004876AE: mov var_80, eax
  loc_004876B1: mov var_88, 00004003h
  loc_004876BB: lea ecx, var_88
  loc_004876C1: push ecx
  loc_004876C2: call 004A25E0h
  loc_004876C7: push eax
  loc_004876C8: lea edx, var_24
  loc_004876CB: push edx
  loc_004876CC: call [004010FCh] ; __vbaObjSet
  loc_004876D2: mov var_4, 00000007h
  loc_004876D9: lea eax, var_BC
  loc_004876DF: push eax
  loc_004876E0: mov ecx, var_24
  loc_004876E3: mov edx, [ecx]
  loc_004876E5: mov eax, var_24
  loc_004876E8: push eax
  loc_004876E9: call [edx+00000050h]
  loc_004876EC: fnclex
  loc_004876EE: mov var_C4, eax
  loc_004876F4: cmp var_C4, 00000000h
  loc_004876FB: jge 0048771Dh
  loc_004876FD: push 00000050h
  loc_004876FF: push 00419CCCh
  loc_00487704: mov ecx, var_24
  loc_00487707: push ecx
  loc_00487708: mov edx, var_C4
  loc_0048770E: push edx
  loc_0048770F: call [004010A8h] ; __vbaHresultCheckObj
  loc_00487715: mov var_F0, eax
  loc_0048771B: jmp 00487727h
  loc_0048771D: mov var_F0, 00000000h
  loc_00487727: movsx eax, var_BC
  loc_0048772E: test eax, eax
  loc_00487730: jz 00487744h
  loc_00487732: mov var_4, 00000009h
  loc_00487739: mov var_28, 0000h
  loc_0048773F: jmp 00487A39h
  loc_00487744: mov var_4, 0000000Dh
  loc_0048774B: mov var_28, FFFFFFh
  loc_00487751: mov var_4, 0000000Fh
  loc_00487758: lea ecx, var_34
  loc_0048775B: push ecx
  loc_0048775C: mov edx, var_24
  loc_0048775F: mov eax, [edx]
  loc_00487761: mov ecx, var_24
  loc_00487764: push ecx
  loc_00487765: call [eax+00000054h]
  loc_00487768: fnclex
  loc_0048776A: mov var_C4, eax
  loc_00487770: cmp var_C4, 00000000h
  loc_00487777: jge 00487799h
  loc_00487779: push 00000054h
  loc_0048777B: push 00419CCCh
  loc_00487780: mov edx, var_24
  loc_00487783: push edx
  loc_00487784: mov eax, var_C4
  loc_0048778A: push eax
  loc_0048778B: call [004010A8h] ; __vbaHresultCheckObj
  loc_00487791: mov var_F4, eax
  loc_00487797: jmp 004877A3h
  loc_00487799: mov var_F4, 00000000h
  loc_004877A3: mov ecx, var_34
  loc_004877A6: mov var_C8, ecx
  loc_004877AC: mov var_80, 0041C28Ch ; "UsuPausa"
  loc_004877B3: mov var_88, 00000008h
  loc_004877BD: lea edx, var_38
  loc_004877C0: push edx
  loc_004877C1: mov eax, 00000010h
  loc_004877C6: call 0040C690h ; __vbaChkstk
  loc_004877CB: mov eax, esp
  loc_004877CD: mov ecx, var_88
  loc_004877D3: mov [eax], ecx
  loc_004877D5: mov edx, var_84
  loc_004877DB: mov [eax+00000004h], edx
  loc_004877DE: mov ecx, var_80
  loc_004877E1: mov [eax+00000008h], ecx
  loc_004877E4: mov edx, var_7C
  loc_004877E7: mov [eax+0000000Ch], edx
  loc_004877EA: mov eax, var_C8
  loc_004877F0: mov ecx, [eax]
  loc_004877F2: mov edx, var_C8
  loc_004877F8: push edx
  loc_004877F9: call [ecx+00000028h]
  loc_004877FC: fnclex
  loc_004877FE: mov var_CC, eax
  loc_00487804: cmp var_CC, 00000000h
  loc_0048780B: jge 00487830h
  loc_0048780D: push 00000028h
  loc_0048780F: push 00419D9Ch
  loc_00487814: mov eax, var_C8
  loc_0048781A: push eax
  loc_0048781B: mov ecx, var_CC
  loc_00487821: push ecx
  loc_00487822: call [004010A8h] ; __vbaHresultCheckObj
  loc_00487828: mov var_F8, eax
  loc_0048782E: jmp 0048783Ah
  loc_00487830: mov var_F8, 00000000h
  loc_0048783A: mov edx, var_38
  loc_0048783D: mov var_D0, edx
  loc_00487843: lea eax, var_48
  loc_00487846: push eax
  loc_00487847: mov ecx, var_D0
  loc_0048784D: mov edx, [ecx]
  loc_0048784F: mov eax, var_D0
  loc_00487855: push eax
  loc_00487856: call [edx+00000034h]
  loc_00487859: fnclex
  loc_0048785B: mov var_D4, eax
  loc_00487861: cmp var_D4, 00000000h
  loc_00487868: jge 0048788Dh
  loc_0048786A: push 00000034h
  loc_0048786C: push 00419CDCh
  loc_00487871: mov ecx, var_D0
  loc_00487877: push ecx
  loc_00487878: mov edx, var_D4
  loc_0048787E: push edx
  loc_0048787F: call [004010A8h] ; __vbaHresultCheckObj
  loc_00487885: mov var_FC, eax
  loc_0048788B: jmp 00487897h
  loc_0048788D: mov var_FC, 00000000h
  loc_00487897: lea eax, var_48
  loc_0048789A: push eax
  loc_0048789B: call [00401040h] ; __vbaStrVarMove
  loc_004878A1: mov edx, eax
  loc_004878A3: mov ecx, arg_C
  loc_004878A6: call [00401358h] ; __vbaStrMove
  loc_004878AC: lea ecx, var_38
  loc_004878AF: push ecx
  loc_004878B0: lea edx, var_34
  loc_004878B3: push edx
  loc_004878B4: push 00000002h
  loc_004878B6: call [00401058h] ; __vbaFreeObjList
  loc_004878BC: add esp, 0000000Ch
  loc_004878BF: lea ecx, var_48
  loc_004878C2: call [00401034h] ; __vbaFreeVar
  loc_004878C8: mov var_4, 00000011h
  loc_004878CF: lea eax, var_34
  loc_004878D2: push eax
  loc_004878D3: mov ecx, var_24
  loc_004878D6: mov edx, [ecx]
  loc_004878D8: mov eax, var_24
  loc_004878DB: push eax
  loc_004878DC: call [edx+00000054h]
  loc_004878DF: fnclex
  loc_004878E1: mov var_C4, eax
  loc_004878E7: cmp var_C4, 00000000h
  loc_004878EE: jge 00487910h
  loc_004878F0: push 00000054h
  loc_004878F2: push 00419CCCh
  loc_004878F7: mov ecx, var_24
  loc_004878FA: push ecx
  loc_004878FB: mov edx, var_C4
  loc_00487901: push edx
  loc_00487902: call [004010A8h] ; __vbaHresultCheckObj
  loc_00487908: mov var_100, eax
  loc_0048790E: jmp 0048791Ah
  loc_00487910: mov var_100, 00000000h
  loc_0048791A: mov eax, var_34
  loc_0048791D: mov var_C8, eax
  loc_00487923: mov var_80, 0041C2A4h ; "Dt_Pausa"
  loc_0048792A: mov var_88, 00000008h
  loc_00487934: lea ecx, var_38
  loc_00487937: push ecx
  loc_00487938: mov eax, 00000010h
  loc_0048793D: call 0040C690h ; __vbaChkstk
  loc_00487942: mov edx, esp
  loc_00487944: mov eax, var_88
  loc_0048794A: mov [edx], eax
  loc_0048794C: mov ecx, var_84
  loc_00487952: mov [edx+00000004h], ecx
  loc_00487955: mov eax, var_80
  loc_00487958: mov [edx+00000008h], eax
  loc_0048795B: mov ecx, var_7C
  loc_0048795E: mov [edx+0000000Ch], ecx
  loc_00487961: mov edx, var_C8
  loc_00487967: mov eax, [edx]
  loc_00487969: mov ecx, var_C8
  loc_0048796F: push ecx
  loc_00487970: call [eax+00000028h]
  loc_00487973: fnclex
  loc_00487975: mov var_CC, eax
  loc_0048797B: cmp var_CC, 00000000h
  loc_00487982: jge 004879A7h
  loc_00487984: push 00000028h
  loc_00487986: push 00419D9Ch
  loc_0048798B: mov edx, var_C8
  loc_00487991: push edx
  loc_00487992: mov eax, var_CC
  loc_00487998: push eax
  loc_00487999: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048799F: mov var_104, eax
  loc_004879A5: jmp 004879B1h
  loc_004879A7: mov var_104, 00000000h
  loc_004879B1: mov ecx, var_38
  loc_004879B4: mov var_D0, ecx
  loc_004879BA: lea edx, var_48
  loc_004879BD: push edx
  loc_004879BE: mov eax, var_D0
  loc_004879C4: mov ecx, [eax]
  loc_004879C6: mov edx, var_D0
  loc_004879CC: push edx
  loc_004879CD: call [ecx+00000034h]
  loc_004879D0: fnclex
  loc_004879D2: mov var_D4, eax
  loc_004879D8: cmp var_D4, 00000000h
  loc_004879DF: jge 00487A04h
  loc_004879E1: push 00000034h
  loc_004879E3: push 00419CDCh
  loc_004879E8: mov eax, var_D0
  loc_004879EE: push eax
  loc_004879EF: mov ecx, var_D4
  loc_004879F5: push ecx
  loc_004879F6: call [004010A8h] ; __vbaHresultCheckObj
  loc_004879FC: mov var_108, eax
  loc_00487A02: jmp 00487A0Eh
  loc_00487A04: mov var_108, 00000000h
  loc_00487A0E: lea edx, var_48
  loc_00487A11: push edx
  loc_00487A12: call [00401278h] ; __vbaDateVar
  loc_00487A18: mov eax, arg_10
  loc_00487A1B: fstp real8 ptr [eax]
  loc_00487A1D: lea ecx, var_38
  loc_00487A20: push ecx
  loc_00487A21: lea edx, var_34
  loc_00487A24: push edx
  loc_00487A25: push 00000002h
  loc_00487A27: call [00401058h] ; __vbaFreeObjList
  loc_00487A2D: add esp, 0000000Ch
  loc_00487A30: lea ecx, var_48
  loc_00487A33: call [00401034h] ; __vbaFreeVar
  loc_00487A39: jmp 00487C3Bh
  loc_00487A3E: mov var_4, 00000016h
  loc_00487A45: mov edx, 0041C25Ch ; "RodadaEmPausa"
  loc_00487A4A: lea ecx, var_30
  loc_00487A4D: call [004012B8h] ; __vbaStrCopy
  loc_00487A53: mov edx, 0041845Ch ; "basRotinasBingo"
  loc_00487A58: lea ecx, var_2C
  loc_00487A5B: call [004012B8h] ; __vbaStrCopy
  loc_00487A61: lea eax, var_30
  loc_00487A64: push eax
  loc_00487A65: lea ecx, var_2C
  loc_00487A68: push ecx
  loc_00487A69: call 004D89D0h
  loc_00487A6E: mov var_D8, eax
  loc_00487A74: lea edx, var_30
  loc_00487A77: push edx
  loc_00487A78: lea eax, var_2C
  loc_00487A7B: push eax
  loc_00487A7C: push 00000002h
  loc_00487A7E: call [004012C8h] ; __vbaFreeStrList
  loc_00487A84: add esp, 0000000Ch
  loc_00487A87: mov ecx, var_D8
  loc_00487A8D: mov var_10C, ecx
  loc_00487A93: cmp var_10C, 00000003h
  loc_00487A9A: jz 00487AC0h
  loc_00487A9C: cmp var_10C, 00000004h
  loc_00487AA3: jz 00487C1Bh
  loc_00487AA9: cmp var_10C, 00000005h
  loc_00487AB0: jz 00487C2Ch
  loc_00487AB6: jmp 00487C3Bh
  loc_00487ABB: jmp 00487C3Bh
  loc_00487AC0: mov var_4, 00000018h
  loc_00487AC7: call [004012DCh] ; rtcErrObj
  loc_00487ACD: push eax
  loc_00487ACE: lea edx, var_38
  loc_00487AD1: push edx
  loc_00487AD2: call [004010FCh] ; __vbaObjSet
  loc_00487AD8: mov var_CC, eax
  loc_00487ADE: mov var_70, 80020004h
  loc_00487AE5: mov var_78, 0000000Ah
  loc_00487AEC: mov var_60, 80020004h
  loc_00487AF3: mov var_68, 0000000Ah
  loc_00487AFA: mov var_50, 80020004h
  loc_00487B01: mov var_58, 0000000Ah
  loc_00487B08: mov var_40, 80020004h
  loc_00487B0F: mov var_48, 0000000Ah
  loc_00487B16: call [004012DCh] ; rtcErrObj
  loc_00487B1C: push eax
  loc_00487B1D: lea eax, var_34
  loc_00487B20: push eax
  loc_00487B21: call [004010FCh] ; __vbaObjSet
  loc_00487B27: mov var_C4, eax
  loc_00487B2D: lea ecx, var_C0
  loc_00487B33: push ecx
  loc_00487B34: mov edx, var_C4
  loc_00487B3A: mov eax, [edx]
  loc_00487B3C: mov ecx, var_C4
  loc_00487B42: push ecx
  loc_00487B43: call [eax+0000001Ch]
  loc_00487B46: fnclex
  loc_00487B48: mov var_C8, eax
  loc_00487B4E: cmp var_C8, 00000000h
  loc_00487B55: jge 00487B7Ah
  loc_00487B57: push 0000001Ch
  loc_00487B59: push 004188D4h
  loc_00487B5E: mov edx, var_C4
  loc_00487B64: push edx
  loc_00487B65: mov eax, var_C8
  loc_00487B6B: push eax
  loc_00487B6C: call [004010A8h] ; __vbaHresultCheckObj
  loc_00487B72: mov var_110, eax
  loc_00487B78: jmp 00487B84h
  loc_00487B7A: mov var_110, 00000000h
  loc_00487B84: lea ecx, var_78
  loc_00487B87: push ecx
  loc_00487B88: lea edx, var_68
  loc_00487B8B: push edx
  loc_00487B8C: lea eax, var_58
  loc_00487B8F: push eax
  loc_00487B90: lea ecx, var_48
  loc_00487B93: push ecx
  loc_00487B94: mov edx, var_C0
  loc_00487B9A: push edx
  loc_00487B9B: mov eax, var_CC
  loc_00487BA1: mov ecx, [eax]
  loc_00487BA3: mov edx, var_CC
  loc_00487BA9: push edx
  loc_00487BAA: call [ecx+00000044h]
  loc_00487BAD: fnclex
  loc_00487BAF: mov var_D0, eax
  loc_00487BB5: cmp var_D0, 00000000h
  loc_00487BBC: jge 00487BE1h
  loc_00487BBE: push 00000044h
  loc_00487BC0: push 004188D4h
  loc_00487BC5: mov eax, var_CC
  loc_00487BCB: push eax
  loc_00487BCC: mov ecx, var_D0
  loc_00487BD2: push ecx
  loc_00487BD3: call [004010A8h] ; __vbaHresultCheckObj
  loc_00487BD9: mov var_114, eax
  loc_00487BDF: jmp 00487BEBh
  loc_00487BE1: mov var_114, 00000000h
  loc_00487BEB: lea edx, var_38
  loc_00487BEE: push edx
  loc_00487BEF: lea eax, var_34
  loc_00487BF2: push eax
  loc_00487BF3: push 00000002h
  loc_00487BF5: call [00401058h] ; __vbaFreeObjList
  loc_00487BFB: add esp, 0000000Ch
  loc_00487BFE: lea ecx, var_78
  loc_00487C01: push ecx
  loc_00487C02: lea edx, var_68
  loc_00487C05: push edx
  loc_00487C06: lea eax, var_58
  loc_00487C09: push eax
  loc_00487C0A: lea ecx, var_48
  loc_00487C0D: push ecx
  loc_00487C0E: push 00000004h
  loc_00487C10: call [0040104Ch] ; __vbaFreeVarList
  loc_00487C16: add esp, 00000014h
  loc_00487C19: jmp 00487C3Bh
  loc_00487C1B: mov var_4, 0000001Ah
  loc_00487C22: push FFFFFFFEh
  loc_00487C24: call [0040107Ch] ; __vbaResume
  loc_00487C2A: jmp 00487C3Bh
  loc_00487C2C: mov var_4, 0000001Ch
  loc_00487C33: push FFFFFFFFh
  loc_00487C35: call [0040107Ch] ; __vbaResume
  loc_00487C3B: call [004010E0h] ; __vbaExitProc
  loc_00487C41: fwait
  loc_00487C42: push 00487C95h
  loc_00487C47: jmp 00487C8Bh
  loc_00487C49: lea edx, var_30
  loc_00487C4C: push edx
  loc_00487C4D: lea eax, var_2C
  loc_00487C50: push eax
  loc_00487C51: push 00000002h
  loc_00487C53: call [004012C8h] ; __vbaFreeStrList
  loc_00487C59: add esp, 0000000Ch
  loc_00487C5C: lea ecx, var_38
  loc_00487C5F: push ecx
  loc_00487C60: lea edx, var_34
  loc_00487C63: push edx
  loc_00487C64: push 00000002h
  loc_00487C66: call [00401058h] ; __vbaFreeObjList
  loc_00487C6C: add esp, 0000000Ch
  loc_00487C6F: lea eax, var_78
  loc_00487C72: push eax
  loc_00487C73: lea ecx, var_68
  loc_00487C76: push ecx
  loc_00487C77: lea edx, var_58
  loc_00487C7A: push edx
  loc_00487C7B: lea eax, var_48
  loc_00487C7E: push eax
  loc_00487C7F: push 00000004h
  loc_00487C81: call [0040104Ch] ; __vbaFreeVarList
  loc_00487C87: add esp, 00000014h
  loc_00487C8A: ret
  loc_00487C8B: lea ecx, var_24
  loc_00487C8E: call [004013ACh] ; __vbaFreeObj
  loc_00487C94: ret
  loc_00487C95: mov ax, var_28
  loc_00487C99: mov ecx, var_20
  loc_00487C9C: mov fs:[00000000h], ecx
  loc_00487CA3: pop edi
  loc_00487CA4: pop esi
  loc_00487CA5: pop ebx
  loc_00487CA6: mov esp, ebp
  loc_00487CA8: pop ebp
  loc_00487CA9: retn 000Ch
End Sub
