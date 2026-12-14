
Public Sub Proc_5_0_485DD0
  loc_00485DF9: var_14 = &H402828
  loc_00485E00: var_10 = 0
  loc_00485E07: var_C = 0
  loc_00485E0E: var_4 = 1
  loc_00485E15: var_4 = 2
  loc_00485E1E: On Error Resume Next
  loc_00485E24: var_4 = 4
  loc_00485E30: call __vbaNew(0041BBF4h, 00000001h, edi, esi, ebx)
  loc_00485E3C: Set 5095636 = __vbaNew(0041BBF4h, 00000001h, edi, esi, ebx)
  loc_00485E42: var_4 = 6
  loc_00485E49: var_B4 = &H4DC0C4
  loc_00485E53: var_BC = &H4008
  loc_00485E6E: var_C4 = &H418F58
  loc_00485E78: var_CC = &H8008
  loc_00485E8D: Var_Ret_1 = (Trim(&H4008) = &H8008)
  loc_00485E93: var_F4 = Var_Ret_1
  loc_00485EAC: If Var_Ret_1 = 0 Then GoTo loc_00485EC5
  loc_00485EAE: var_4 = 7
  loc_00485EBF: ecx = "LOTO"
  loc_00485EC5: var_4 = 10
  loc_00485ECC: var_B4 = "LotoGames"
  loc_00485ED6: var_BC = 8
  loc_00485F2D: ecx = GetSetting(5095620,"EMail","FromName",%StkVar4)
  loc_00485F33: var_4 = 12
  loc_00485F3A: var_B4 = "suporte@lotogames.com.br"
  loc_00485F44: var_BC = 8
  loc_00485F9A: ecx = GetSetting(4DC0C4h,"EMail","FromAddress",%StkVar4)
  loc_00485FA0: var_4 = 14
  loc_00485FA7: var_B4 = "192.168.0.1"
  loc_00485FB1: var_BC = 8
  loc_00486008: ecx = GetSetting(5095620,"EMail","RemoteHost",%StkVar4)
  loc_0048600E: var_4 = 16
  loc_0048602C: SaveSetting(4DC0C4h,"Email","FromName",5095624)
  loc_00486032: var_4 = &H12
  loc_00486051: SaveSetting(5095620,"Email","FromAddress",5095628)
  loc_00486057: var_4 = &H14
  loc_00486075: SaveSetting(5095620,"Email","RemoteHost",4DC0D0h)
  loc_0048607B: var_4 = &H17
  loc_00486082: var_B4 = &H418F58
  loc_0048608C: var_BC = 8
  loc_004860E3: ecx = GetSetting(5095620,"Conexao","User",%StkVar4)
  loc_004860E9: var_4 = &H19
  loc_004860F0: var_B4 = &H418F58
  loc_004860FA: var_BC = 8
  loc_00486150: ecx = GetSetting(4DC0C4h,"Conexao","Password",%StkVar4)
  loc_00486156: var_4 = &H1B
  loc_0048616C: If Len(5095608) <> 0 Then GoTo loc_00486285
  loc_00486172: var_4 = &H1D
  loc_00486179: var_B4 = 80020004h
  loc_00486183: var_BC = 10
  loc_004861C5: Proc_004AE070(&H4DC0C4, &H4008, var_B0)
  loc_004861D1: ecx = Proc_004AE070(&H4DC0C4, &H4008, var_B0)
  loc_004861D7: var_4 = &H1F
  loc_004861DE: var_B4 = 80020004h
  loc_004861E8: var_BC = 10
  loc_0048622A: Proc_004AE070(&H4DC0C4, &H4008, var_B0)
  loc_00486236: ecx = Proc_004AE070(&H4DC0C4, &H4008, var_B0)
  loc_0048623C: var_4 = &H21
  loc_0048625A: SaveSetting(4DC0C4h,"Conexao","User",5095608)
  loc_00486260: var_4 = &H23
  loc_0048627F: SaveSetting(5095620,"Conexao","Password",5095612)
  loc_00486285: var_4 = &H27
  loc_0048628C: var_B4 = &H418F58
  loc_00486296: var_BC = 8
  loc_004862EC: ecx = GetSetting(4DC0C4h,"Conexao","Nm_Server","meta23408651")
  loc_004862F2: var_4 = &H29
  loc_00486308: If Len(5095600) <> 0 Then GoTo loc_00486345
  loc_0048630A: var_4 = &H2B
  loc_0048631B: ecx = "sqlBINGO"
  loc_00486321: var_4 = &H2D
  loc_0048633F: SaveSetting(4DC0C4h,"Conexao","Nm_Server",5095600)
  loc_00486345: var_4 = &H31
  loc_0048634C: var_B4 = &H418F58
  loc_00486356: var_BC = 8
  loc_004863AD: ecx = GetSetting(5095620,"Conexao","Nm_Database",0)
  loc_004863B3: var_4 = &H33
  loc_004863C9: If Len(5095604) <> 0 Then GoTo loc_00486406
  loc_004863CB: var_4 = &H35
  loc_004863DC: ecx = "dbBINGO"
  loc_004863E2: var_4 = &H37
  loc_00486400: SaveSetting(5095620,"Conexao","Nm_Database",4DC0B4h)
  loc_00486406: var_4 = &H3B
  loc_0048640D: var_B4 = &H418F58
  loc_00486417: var_BC = 8
  loc_0048646E: ecx = GetSetting(5095620,"Conexao","StrConexao",0)
  loc_00486474: var_4 = &H3D
  loc_00486489: If Len(4DC0ACh) <> 0 Then GoTo loc_0048673B
  loc_0048648F: var_4 = &H3F
  loc_00486555: ecx = "driver={SQL SERVER};server=" & 5095600 & ";UID=" & 5095608 & ";PWD=" & 4DC0BCh & ";database=" & 5095604 & 4307204
  loc_00486582: var_4 = &H41
  loc_004865A0: SaveSetting(5095620,"Conexao","StrConexao",4DC0ACh)
  loc_004865A6: var_4 = &H43
  loc_004865AD: var_B4 = 80020004h
  loc_004865B7: var_BC = 10
  loc_004865C1: var_C4 = 80020004h
  loc_004865CB: var_CC = 10
  loc_00486603: var_2C = "driver={SQL SERVER};server=" & 5095600 & ";UID="
  loc_00486643: Proc_004AE070(4DC0B8h, var_B0, &H4DC0C4)
  loc_00486676: var_38 = 4DC0B8h & Proc_004AE070(4DC0B8h, var_B0, &H4DC0C4) & ";PWD="
  loc_004866B7: Proc_004AE070(var_C0, &H418F58, 004DC0BCh)
  loc_00486705: ecx = 5095612 & Proc_004AE070(var_C0, &H418F58, 004DC0BCh) & ";database=" & 5095604
  loc_00486736: GoTo loc_00486B30
  loc_0048673B: var_4 = &H47
  loc_00486742: var_B4 = &H4DC0AC
  loc_0048674C: var_BC = &H4008
  loc_00486761: var_5C = Ucase(&H4008)
  loc_00486767: var_C4 = &H4DC0B8
  loc_00486771: var_CC = &H4008
  loc_00486786: var_6C = Ucase(&H8008)
  loc_0048679C: call InStr(var_7C, 00000000h, var_6C, var_5C, 00000001h)
  loc_004867A3: InStr(var_7C, 00000000h, var_6C, var_5C, 00000001h) = CInt(%StkVar2)
  loc_004867A9: var_24 = InStr(var_7C, 00000000h, var_6C, var_5C, 00000001h)
  loc_004867C4: var_4 = &H49
  loc_004867D1: If InStr(var_7C, 00000000h, var_6C, var_5C, 00000001h) = 0 Then GoTo loc_00486936
  loc_004867D7: var_4 = &H4B
  loc_004867DE: var_B4 = &H4DC0AC
  loc_004867E8: var_BC = &H4008
  loc_004867F6: InStr(var_7C, 00000000h, var_6C, var_5C, 00000001h) = InStr(var_7C, 00000000h, var_6C, var_5C, 00000001h) - 0001h
  loc_0048680F: var_5C = Left(&H4008, InStr(var_7C, 00000000h, var_6C, var_5C, 00000001h))
  loc_00486815: var_C4 = 80020004h
  loc_0048681F: var_CC = 10
  loc_00486863: Proc_004AE070(&H418F58, 004DC0B8h, var_C0)
  loc_00486868: var_64 = Proc_004AE070(&H418F58, 004DC0B8h, var_C0)
  loc_0048686B: var_6C = 8
  loc_00486872: var_84 = 80020004h
  loc_0048687C: var_8C = 10
  loc_00486886: var_D4 = &H4DC0AC
  loc_00486890: var_DC = &H4008
  loc_004868B2: InStr(var_7C, 00000000h, var_6C, var_5C, 00000001h) = InStr(var_7C, 00000000h, var_6C, var_5C, 00000001h) + Len(5095608)
  loc_004868C9: var_9C = Mid$(&H4008, InStr(var_7C, 00000000h, var_6C, var_5C, 00000001h), 10)
  loc_004868DB: var_7C = var_5C & &H4DC0AC
  loc_004868F0: var_AC = var_7C & &H4DC0AC
  loc_00486904: ecx = var_AC
  loc_00486936: var_4 = &H4F
  loc_0048693D: var_B4 = &H4DC0AC
  loc_00486947: var_BC = &H4008
  loc_0048695C: var_5C = Ucase(&H4008)
  loc_00486962: var_C4 = &H4DC0BC
  loc_0048696C: var_CC = &H4008
  loc_00486981: 8 = Ucase(&H8008)
  loc_00486997: call InStr(var_7C, 00000000h, 8, var_5C, 00000001h, var_AC, var_AC, 004DC0B8h, 10)
  loc_0048699E: InStr(var_7C, 00000000h, 8, var_5C, 00000001h, var_AC, var_AC, 004DC0B8h, 10) = CInt(%StkVar2)
  loc_004869A4: var_24 = InStr(var_7C, 00000000h, 8, var_5C, 00000001h, var_AC, var_AC, 004DC0B8h, 10)
  loc_004869BF: var_4 = &H51
  loc_004869CC: If InStr(var_7C, 00000000h, var_6C, var_5C, 00000001h) = 0 Then GoTo loc_00486B30
  loc_004869D2: var_4 = &H53
  loc_004869D9: var_B4 = &H4DC0AC
  loc_004869E3: var_BC = &H4008
  loc_004869F1: InStr(var_7C, 00000000h, var_6C, var_5C, 00000001h) = InStr(var_7C, 00000000h, var_6C, var_5C, 00000001h) - 0001h
  loc_00486A0A: var_5C = Left(&H4008, InStr(var_7C, 00000000h, var_6C, var_5C, 00000001h))
  loc_00486A10: var_C4 = 80020004h
  loc_00486A1A: var_CC = 10
  loc_00486A5D: Proc_004AE070(4DC0BCh, var_C0, &H418F58)
  loc_00486A62: var_64 = Proc_004AE070(4DC0BCh, var_C0, &H418F58)
  loc_00486A65: var_6C = 8
  loc_00486A6C: var_84 = 80020004h
  loc_00486A76: var_8C = 10
  loc_00486A80: var_D4 = &H4DC0AC
  loc_00486A8A: var_DC = &H4008
  loc_00486AAC: InStr(var_7C, 00000000h, var_6C, var_5C, 00000001h) = InStr(var_7C, 00000000h, var_6C, var_5C, 00000001h) + Len(5095612)
  loc_00486AEA: var_AC = var_5C & &H4DC0AC & &H4DC0AC
  loc_00486AFE: ecx = Mid$(&H4008, InStr(var_7C, 00000000h, var_6C, var_5C, 00000001h), 10)
  loc_00486B30: var_4 = &H59
  loc_00486B37: var_B4 = 80020004h
  loc_00486B41: var_BC = 10
  loc_00486B85: Proc_004AE070(var_B0, &H4DC0C4, 004DC0B8h)
  loc_00486B91: ecx = Proc_004AE070(var_B0, &H4DC0C4, 004DC0B8h)
  loc_00486B97: var_4 = &H5B
  loc_00486B9E: var_B4 = 80020004h
  loc_00486BA8: var_BC = 10
  loc_00486BEC: Proc_004AE070(&H4DC0C4, 004DC0BCh, var_B0)
  loc_00486BF8: ecx = Proc_004AE070(&H4DC0C4, 004DC0BCh, var_B0)
  loc_00486BFE: GoTo loc_00486E0C
  loc_00486C03: var_4 = &H5E
  loc_00486C12: var_2C = "IniVarConexao"
  loc_00486C20: var_28 = "basRotinasBingo"
  loc_00486C2E: Proc_004D89D0(var_2C, edx, var_28)
  loc_00486C33: var_104 = Proc_004D89D0(var_2C, edx, var_28)
  loc_00486C52: var_11C = Proc_004D89D0(var_2C, edx, var_28)
  loc_00486C5F: If Proc_004D89D0(var_2C, edx, var_28) = 0 Then GoTo loc_00486C85
  loc_00486C68: If Proc_004D89D0(var_2C, edx, var_28) = 0 Then GoTo loc_00486DEC
  loc_00486C75: If Proc_004D89D0(var_2C, edx, var_28) = 0 Then GoTo loc_00486DFD
  loc_00486C8C: call Err(004DC0BCh, 00000000h, 00000000h, 004DC0B8h)
  loc_00486C97: Set var_4C = Err(004DC0BCh, 00000000h, 00000000h, 004DC0B8h)
  loc_00486C9D: var_FC = var_4C
  loc_00486CA3: var_84 = 80020004h
  loc_00486CAD: var_8C = 10
  loc_00486CB7: var_74 = 80020004h
  loc_00486CBE: var_7C = 10
  loc_00486CC5: var_64 = 80020004h
  loc_00486CCC: var_6C = 10
  loc_00486CD3: var_54 = 80020004h
  loc_00486CDA: var_5C = 10
  loc_00486CE1: call Err
  loc_00486CF2: var_F4 = Err
  loc_00486D0E: Unknown_VTable_Call[eax+1Ch]
  loc_00486D20: If var_F8 >= 0 Then GoTo loc_00486D45
  loc_00486D3D: var_120 = var_F8
  loc_00486D43: GoTo loc_00486D4F
  loc_00486D45: var_120 = 0
  loc_00486D4F: 
  loc_00486D78: Unknown_VTable_Call[ecx+44h]
  loc_00486D8A: If var_100 >= 0 Then GoTo loc_00486DAF
  loc_00486DA7: var_124 = var_4C
  loc_00486DAD: GoTo loc_00486DB9
  loc_00486DAF: var_124 = 0
  loc_00486DB9: 
  loc_00486DEA: GoTo loc_00486E0C
  loc_00486DEC: var_4 = &H62
  loc_00486DF5: Resume
  loc_00486DFB: GoTo loc_00486E0C
  loc_00486DFD: var_4 = &H64
  loc_00486E06: Resume
  loc_00486E0C: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_4C, 004188D4h, 00000044h, var_4C, var_4C, 004188D4h)
  loc_00486E17: GoTo loc_00486E84
  loc_00486E83: Exit Sub
  loc_00486E84: Exit Sub
  loc_00486E95: Exit Sub
End Sub

Public Sub Proc_5_1_486EA0
  Dim var_30 As Me
  Dim var_34 As Me
  loc_00486EC9: var_14 = &H402AC8
  loc_00486ED0: var_10 = 0
  loc_00486ED7: var_C = 0
  loc_00486EDE: var_4 = 1
  loc_00486EE5: var_4 = 2
  loc_00486EEE: On Error Resume Next
  loc_00486EF4: var_4 = 4
  loc_00486F08: var_4 = 5
  loc_00486F14: Var_Ret_1 = 0000000Ah
  loc_00486F21: If Me <> 0 Then GoTo loc_00486F3D
  loc_00486F23: var_4 = 7
  loc_00486F32: var_24 = "Quina"
  loc_00486F38: GoTo loc_00487038
  loc_00486F3D: var_4 = 8
  loc_00486F49: Var_Ret_2 = 0000000Bh
  loc_00486F56: If Me <> 0 Then GoTo loc_00486F72
  loc_00486F58: var_4 = 10
  loc_00486F67: var_24 = "Loto"
  loc_00486F6D: GoTo loc_00487038
  loc_00486F72: var_4 = 11
  loc_00486F7E: Var_Ret_3 = 000000FEh
  loc_00486F8B: If Me <> 0 Then GoTo loc_00486FA7
  loc_00486F8D: var_4 = 13
  loc_00486F9C: var_24 = "Cancel."
  loc_00486FA2: GoTo loc_00487038
  loc_00486FA7: var_4 = 14
  loc_00486FB3: Var_Ret_4 = 00000001h
  loc_00486FC0: If Me <> 0 Then GoTo loc_00486FD9
  loc_00486FC2: var_4 = 16
  loc_00486FD1: var_24 = "Em Venda"
  loc_00486FD7: GoTo loc_00487038
  loc_00486FD9: var_4 = &H11
  loc_00486FE5: Var_Ret_5 = 000000FFh
  loc_00486FF2: If Me <> 0 Then GoTo loc_0048700B
  loc_00486FF4: var_4 = &H13
  loc_00487003: var_24 = "Encerrada"
  loc_00487009: GoTo loc_00487038
  loc_0048700B: var_4 = &H14
  loc_00487014: Var_Ret_6 = ecx
  loc_00487021: If Me <> 0 Then GoTo loc_00487038
  loc_00487023: var_4 = &H16
  loc_00487032: var_24 = "Proces. Pré-Venda"
  loc_00487038: GoTo loc_0048723A
  loc_0048703D: var_4 = &H1A
  loc_0048704C: var_2C = "DescJogada"
  loc_0048705A: var_28 = "basRotinasBingo"
  loc_00487068: Proc_004D89D0(var_28, var_2C, ecx)
  loc_0048706D: var_D0 = Proc_004D89D0(var_28, var_2C, ecx)
  loc_0048708C: var_E8 = Proc_004D89D0(var_28, var_2C, ecx)
  loc_00487099: If Proc_004D89D0(var_28, var_2C, ecx) = 0 Then GoTo loc_004870BF
  loc_004870A2: If Proc_004D89D0(var_28, var_2C, ecx) = 0 Then GoTo loc_0048721A
  loc_004870AF: If Proc_004D89D0(var_28, var_2C, ecx) = 0 Then GoTo loc_0048722B
  loc_004870C6: call Err(00000001h, edi, esi, ebx)
  loc_004870D1: Set var_34 = Err(00000001h, edi, esi, ebx)
  loc_004870D7: var_C4 = var_34
  loc_004870DD: var_6C = 80020004h
  loc_004870E4: var_74 = 10
  loc_004870EB: var_5C = 80020004h
  loc_004870F2: var_64 = 10
  loc_004870F9: var_4C = 80020004h
  loc_00487100: var_54 = 10
  loc_00487107: var_3C = 80020004h
  loc_0048710E: var_44 = 10
  loc_00487115: call Err
  loc_00487120: Set var_30 = Err
  loc_00487126: var_BC = var_30
  loc_00487142: var_30.%x3 = PropBag.ReadProperty(var_B8, %x2)
  loc_00487147: var_C0 = var_30.%x3
  loc_00487154: If var_30.%x3 >= 0 Then GoTo loc_00487179
  loc_00487171: var_EC = var_30.%x3
  loc_00487177: GoTo loc_00487183
  loc_00487179: var_EC = 0
  loc_00487183: 
  loc_004871A9: Me = var_B8
  loc_004871AE: var_C8 = var_34
  loc_004871BB: If var_34 >= 0 Then GoTo loc_004871E0
  loc_004871D8: var_F0 = var_34
  loc_004871DE: GoTo loc_004871EA
  loc_004871E0: var_F0 = 0
  loc_004871EA: 
  loc_00487218: GoTo loc_0048723A
  loc_0048721A: var_4 = &H1E
  loc_00487223: Resume
  loc_00487229: GoTo loc_0048723A
  loc_0048722B: var_4 = &H20
  loc_00487234: Resume
  loc_0048723A: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_34, 004188D4h, 00000044h, 10, var_34, 004188D4h)
  loc_00487245: GoTo loc_0048729C
  loc_0048724A: ecx = 0 And 00000004h
  loc_0048729B: Exit Sub
  loc_0048729C: 
End Sub

Public Sub Proc_5_2_4872C0
  Dim var_30 As Me
  Dim var_34 As Me
  loc_004872E9: var_14 = &H402BD0
  loc_004872F0: var_10 = 0
  loc_004872F7: var_C = 0
  loc_004872FE: var_4 = 1
  loc_00487305: var_4 = 2
  loc_0048730E: On Error Resume Next
  loc_00487314: var_4 = 4
  loc_00487339: If Me > 0 Then GoTo loc_004873BF
  loc_00487345: GoTo loc_[eax*4+0048763Ah]
  loc_0048734C: GoTo loc_004873BF
  loc_0048734E: var_4 = 7
  loc_0048735D: var_24 = "Teste"
  loc_00487363: GoTo loc_004873BF
  loc_00487365: var_4 = 10
  loc_00487374: var_24 = "Especial"
  loc_0048737A: GoTo loc_004873BF
  loc_0048737C: var_4 = 13
  loc_0048738B: var_24 = "Padrão"
  loc_00487391: GoTo loc_004873BF
  loc_00487393: var_4 = 16
  loc_004873A2: var_24 = "Prêmio Garantido"
  loc_004873A8: GoTo loc_004873BF
  loc_004873AA: var_4 = &H13
  loc_004873B9: var_24 = "Especial (Prêmio Garantido)"
  loc_004873BF: GoTo loc_004875C1
  loc_004873C4: var_4 = &H17
  loc_004873D3: var_2C = "DescTipoRodada"
  loc_004873E1: var_28 = "basRotinasBingo"
  loc_004873EF: Proc_004D89D0(var_28, var_28, var_2C)
  loc_004873F4: var_D0 = Proc_004D89D0(var_28, var_28, var_2C)
  loc_00487413: var_EC = Proc_004D89D0(var_28, var_28, var_2C)
  loc_00487420: If Proc_004D89D0(var_28, var_28, var_2C) = 0 Then GoTo loc_00487446
  loc_00487429: If Proc_004D89D0(var_28, var_28, var_2C) = 0 Then GoTo loc_004875A1
  loc_00487436: If Proc_004D89D0(var_28, var_28, var_2C) = 0 Then GoTo loc_004875B2
  loc_0048744D: call Err
  loc_00487458: Set var_34 = Err
  loc_0048745E: var_C4 = var_34
  loc_00487464: var_6C = 80020004h
  loc_0048746B: var_74 = 10
  loc_00487472: var_5C = 80020004h
  loc_00487479: var_64 = 10
  loc_00487480: var_4C = 80020004h
  loc_00487487: var_54 = 10
  loc_0048748E: var_3C = 80020004h
  loc_00487495: var_44 = 10
  loc_0048749C: call Err
  loc_004874A7: Set var_30 = Err
  loc_004874AD: var_BC = var_30
  loc_004874C9: var_30.%x3 = PropBag.ReadProperty(var_B8, %x2)
  loc_004874CE: var_C0 = var_30.%x3
  loc_004874DB: If var_30.%x3 >= 0 Then GoTo loc_00487500
  loc_004874F8: var_F0 = var_30
  loc_004874FE: GoTo loc_0048750A
  loc_00487500: var_F0 = 0
  loc_0048750A: 
  loc_00487530: Me = var_B8
  loc_00487535: var_C8 = var_34
  loc_00487542: If var_34 >= 0 Then GoTo loc_00487567
  loc_0048755F: var_F4 = var_34
  loc_00487565: GoTo loc_00487571
  loc_00487567: var_F4 = 0
  loc_00487571: 
  loc_0048759F: GoTo loc_004875C1
  loc_004875A1: var_4 = &H1B
  loc_004875AA: Resume
  loc_004875B0: GoTo loc_004875C1
  loc_004875B2: var_4 = &H1D
  loc_004875BB: Resume
  loc_004875C1: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_34, 004188D4h, 00000044h, 10, var_34, 004188D4h)
  loc_004875CC: GoTo loc_00487623
  loc_004875D1: eax = 0 And 00000004h
  loc_00487622: Exit Sub
  loc_00487623: 
End Sub

Public Sub Proc_5_3_487650
  Dim var_24 As Me
  Dim var_34 As Me
  Dim var_38 As Me
  Dim var_BC As Me
  loc_00487679: var_14 = &H402CD0
  loc_00487680: var_10 = 0
  loc_00487687: var_C = 0
  loc_0048768E: var_4 = 1
  loc_00487695: var_4 = 2
  loc_0048769E: On Error Resume Next
  loc_004876A4: var_4 = 5
  loc_004876B1: var_88 = &H4003
  loc_004876C2: Proc_004A25E0(Me, edx, &H4003)
  loc_004876CC: Set var_24 = Proc_004A25E0(Me, edx, &H4003)
  loc_004876D2: var_4 = 7
  loc_004876E9: var_BC = var_24.Caption
  loc_004876EE: var_C4 = var_BC
  loc_004876FB: If var_BC >= 0 Then GoTo loc_0048771D
  loc_00487715: var_F0 = var_BC
  loc_0048771B: GoTo loc_00487727
  loc_0048771D: var_F0 = 0
  loc_00487727: 
  loc_00487730: If word ptr var_BC = 0 Then GoTo loc_00487744
  loc_00487732: var_4 = 9
  loc_0048773F: GoTo loc_00487A39
  loc_00487744: var_4 = 13
  loc_00487751: var_4 = 15
  loc_00487765: Me.Caption = var_34
  loc_0048776A: var_C4 = var_24
  loc_00487777: If var_BC >= 0 Then GoTo loc_00487799
  loc_00487791: var_F4 = var_BC
  loc_00487797: GoTo loc_004877A3
  loc_00487799: var_F4 = 0
  loc_004877A3: 
  loc_004877A6: var_C8 = var_34
  loc_004877AC: var_80 = "UsuPausa"
  loc_004877B3: var_88 = 8
  loc_004877F9: Me.var_38 = Forms
  loc_004877FE: var_CC = var_34
  loc_0048780B: If var_34 >= 0 Then GoTo loc_00487830
  loc_00487828: var_F8 = var_34
  loc_0048782E: GoTo loc_0048783A
  loc_00487830: var_F8 = 0
  loc_0048783A: 
  loc_0048783D: var_D0 = var_38
  loc_00487856: call Me.SaveProp(var_48, var_34, 00419D9Ch, 00000028h, var_24, 00419CCCh, 00000054h, 00419CCCh)
  loc_0048785B: var_D4 = Me.SaveProp(var_48, var_34, 00419D9Ch, 00000028h, var_24, 00419CCCh, 00000054h, 00419CCCh)
  loc_00487868: If Me.SaveProp(var_48, var_34, 00419D9Ch, 00000028h, var_24, 00419CCCh, 00000054h, 00419CCCh) >= 0 Then GoTo loc_0048788D
  loc_00487885: var_FC = Me.SaveProp(var_48, var_34, 00419D9Ch, 00000028h, var_24, 00419CCCh, 00000054h, 00419CCCh)
  loc_0048788B: GoTo loc_00487897
  loc_0048788D: var_FC = 0
  loc_00487897: 
  loc_004878A6: ecx = Me.SaveProp(var_48, var_34, 00419D9Ch, 00000028h, var_24, 00419CCCh, 00000054h, 00419CCCh)
  loc_004878C8: var_4 = &H11
  loc_004878DC: Me.Caption = var_34
  loc_004878E1: var_C4 = var_24
  loc_004878EE: If var_BC >= 0 Then GoTo loc_00487910
  loc_00487908: var_100 = var_24
  loc_0048790E: GoTo loc_0048791A
  loc_00487910: var_100 = 0
  loc_0048791A: 
  loc_0048791D: var_C8 = var_34
  loc_00487923: var_80 = "Dt_Pausa"
  loc_0048792A: var_88 = 8
  loc_00487970: Me.var_38 = Forms
  loc_00487975: var_CC = var_34
  loc_00487982: If var_34 >= 0 Then GoTo loc_004879A7
  loc_0048799F: var_104 = var_34
  loc_004879A5: GoTo loc_004879B1
  loc_004879A7: var_104 = 0
  loc_004879B1: 
  loc_004879B4: var_D0 = Me.SaveProp(var_48, var_34, 00419D9Ch, 00000028h, var_24, 00419CCCh, 00000054h, 00419CCCh)
  loc_004879CD: call Me.SaveProp(var_48, var_34, 00419D9Ch, 00000028h, var_24, 00419CCCh, 00000054h, var_48)
  loc_004879D2: var_D4 = Me.SaveProp(var_48, var_34, 00419D9Ch, 00000028h, var_24, 00419CCCh, 00000054h, var_48)
  loc_004879DF: If Me.SaveProp(var_48, var_34, 00419D9Ch, 00000028h, var_24, 00419CCCh, 00000054h, 00419CCCh) >= 0 Then GoTo loc_00487A04
  loc_004879FC: var_108 = Me.SaveProp(var_48, var_34, 00419D9Ch, 00000028h, var_24, 00419CCCh, 00000054h, 00419CCCh)
  loc_00487A02: GoTo loc_00487A0E
  loc_00487A04: var_108 = 0
  loc_00487A0E: 
  loc_00487A12: call __vbaDateVar(var_48, Me.SaveProp(var_48, var_34, 00419D9Ch, 00000028h, var_24, 00419CCCh, 00000054h, 00419CCCh), 00419CDCh, 00000034h)
  loc_00487A39: GoTo loc_00487C3B
  loc_00487A3E: var_4 = &H16
  loc_00487A4D: var_30 = "RodadaEmPausa"
  loc_00487A5B: var_2C = "basRotinasBingo"
  loc_00487A69: Proc_004D89D0(var_30, edx, var_2C)
  loc_00487A6E: var_D8 = Proc_004D89D0(var_30, edx, var_2C)
  loc_00487A8D: var_10C = Proc_004D89D0(var_30, edx, var_2C)
  loc_00487A9A: If Proc_004D89D0(var_30, edx, var_2C) = 0 Then GoTo loc_00487AC0
  loc_00487AA3: If Proc_004D89D0(var_30, edx, var_2C) = 0 Then GoTo loc_00487C1B
  loc_00487AB0: If Proc_004D89D0(var_30, edx, var_2C) = 0 Then GoTo loc_00487C2C
  loc_00487AC7: call Err
  loc_00487AD2: Set var_38 = Err
  loc_00487AD8: var_CC = var_38
  loc_00487ADE: var_70 = 80020004h
  loc_00487AE5: var_78 = 10
  loc_00487AEC: var_60 = 80020004h
  loc_00487AF3: var_68 = 10
  loc_00487AFA: var_50 = 80020004h
  loc_00487B01: var_58 = 10
  loc_00487B08: var_40 = 80020004h
  loc_00487B0F: var_48 = 10
  loc_00487B16: call Err
  loc_00487B21: Set var_34 = Err
  loc_00487B27: var_C4 = var_34
  loc_00487B43: Me.%x3 = PropBag.ReadProperty(var_C0, %x2)
  loc_00487B48: var_C8 = var_BC
  loc_00487B55: If var_34 >= 0 Then GoTo loc_00487B7A
  loc_00487B72: var_110 = var_34
  loc_00487B78: GoTo loc_00487B84
  loc_00487B7A: var_110 = 0
  loc_00487B84: 
  loc_00487BAA: Me = var_C0
  loc_00487BAF: var_D0 = var_34
  loc_00487BBC: If var_38 >= 0 Then GoTo loc_00487BE1
  loc_00487BD9: var_114 = var_34
  loc_00487BDF: GoTo loc_00487BEB
  loc_00487BE1: var_114 = 0
  loc_00487BEB: 
  loc_00487C19: GoTo loc_00487C3B
  loc_00487C1B: var_4 = &H1A
  loc_00487C24: Resume
  loc_00487C2A: GoTo loc_00487C3B
  loc_00487C2C: var_4 = &H1C
  loc_00487C35: Resume
  loc_00487C3B: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_34, 004188D4h, 00000044h, 10, var_34, 004188D4h)
  loc_00487C47: GoTo loc_00487C8B
  loc_00487C8A: Exit Sub
  loc_00487C8B: 
End Sub

