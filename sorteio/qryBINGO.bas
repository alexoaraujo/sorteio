
Private Sub Proc_11_0_49EF10(arg_C, arg_10, arg_14, arg_18, arg_1C, arg_20) '49EF10
  Dim var_2C As Variant
  Dim var_D0 As Command
  Dim var_34 As 0
  Dim var_C4 As Me
  Dim var_D4 As Me
  Dim var_C8 As Me
  Dim var_30 As Err
  Dim var_BC As Err
  loc_0049EF5E: On Error GoTo loc_004A0F5E
  loc_0049EF80: If global_004DC138(0) Then
  loc_0049EF92:   var_8008 = CreateObject(global_0041C3E0)
  loc_0049EF9D:   Set var_2C = CreateObject(global_0041C3E0)
  loc_0049EFAB:   Set global_004DC138 = var_2C
  loc_0049EFD1:   Set var_D0 = CreateObject(global_0041C3E0)
  loc_0049F015:   var_7C = var_10C
  loc_0049F057:   Command.ActiveConnection = var_7C
  loc_0049F05C:   var_BC = var_D0
  loc_0049F0B0:   Command.CommandType = var_7C
  loc_0049F0B5:   var_BC = var_D0
  loc_0049F10C:   Command.CommandText = "sp_SORTEIO"
  loc_0049F111:   var_BC = var_D0
  loc_0049F167:   var_30 = Command.Parameters
  loc_0049F16C:   var_C0 = var_30
  loc_0049F1B6:   var_7C = Me
  loc_0049F20C:   var_BC = Command.CreateParameter "ID_Rodada", 3, 1
  loc_0049F24B:   var_F0 = var_2C
  loc_0049F279:   var_34.var_34 = Forms
  loc_0049F27E:   var_C8 = var_30
  loc_0049F2E7:   var_30 = Command.Parameters
  loc_0049F2EC:   var_C0 = var_30
  loc_0049F336:   var_7C = arg_C
  loc_0049F38C:   var_BC = Command.CreateParameter "BolaSorteada", 17, 1
  loc_0049F3F9:   var_34.var_34 = Forms
  loc_0049F3FE:   var_C8 = var_30
  loc_0049F467:   var_30 = Command.Parameters
  loc_0049F46C:   var_C0 = var_30
  loc_0049F4B7:   var_7C = arg_10
  loc_0049F50E:   var_BC = Command.CreateParameter "Fl_Cancelar", 3, 1
  loc_0049F57B:   var_34.var_34 = Forms
  loc_0049F580:   var_C8 = var_30
  loc_0049F5F5:   var_30 = Command.Parameters
  loc_0049F5FA:   var_C0 = var_30
  loc_0049F645:   var_7C = arg_14
  loc_0049F69C:   var_BC = Command.CreateParameter "Cd_Jogada", 3, 2
  loc_0049F709:   var_34.var_34 = Forms
  loc_0049F70E:   var_C8 = var_30
  loc_0049F777:   var_30 = Command.Parameters
  loc_0049F77C:   var_C0 = var_30
  loc_0049F7C7:   var_7C = arg_18
  loc_0049F81E:   var_BC = Command.CreateParameter "Qt_JogadoresParaBater", 3, 2
  loc_0049F88B:   var_34.var_34 = Forms
  loc_0049F890:   var_C8 = var_30
  loc_0049F8F9:   var_30 = Command.Parameters
  loc_0049F8FE:   var_C0 = var_30
  loc_0049F948:   var_7C = arg_1C
  loc_0049F9A4:   var_BC = Command.CreateParameter "Cartela", 200, 2
  loc_0049FA11:   var_34.var_34 = Forms
  loc_0049FA16:   var_C8 = var_30
  loc_0049FA7F:   var_30 = Command.Parameters
  loc_0049FA84:   var_C0 = var_30
  loc_0049FACF:   var_7C = arg_20
  loc_0049FB26:   var_BC = Command.CreateParameter "FimRodada", 3, 2
  loc_0049FB93:   var_34.var_34 = Forms
  loc_0049FB98:   var_C8 = var_30
  loc_0049FC0B:   Command.Prepared = 11
  loc_0049FC10:   var_BC = var_D0
  loc_0049FC9A:   var_BC = Command.Execute 10, 10, -1
  loc_0049FD0D: Else
  loc_0049FD43:   var_2C = var_D4.UnkVCall_0000004Ch
  loc_0049FD48:   var_BC = var_2C
  loc_0049FD87:   var_C0 = var_2C
  loc_0049FD8D:   var_7C = "ID_Rodada"
  loc_0049FDDC:   var_C4 = LoadProp
  loc_0049FE1B:   var_C8 = var_30
  loc_0049FE26:   var_8C = Me
  loc_0049FE79:   var_CC = GetPropHsz
  loc_0049FEE2:   var_2C = var_D4.UnkVCall_0000004Ch
  loc_0049FEE7:   var_BC = var_2C
  loc_0049FF26:   var_C0 = var_2C
  loc_0049FF2C:   var_7C = "BolaSorteada"
  loc_0049FF7B:   var_C4 = LoadProp
  loc_0049FFBA:   var_C8 = var_30
  loc_0049FFC5:   var_8C = arg_C
  loc_004A0018:   var_CC = GetPropHsz
  loc_004A0081:   var_2C = var_D4.UnkVCall_0000004Ch
  loc_004A0086:   var_BC = var_2C
  loc_004A00C5:   var_C0 = var_2C
  loc_004A00CB:   var_7C = "Fl_Cancelar"
  loc_004A011A:   var_C4 = LoadProp
  loc_004A0159:   var_C8 = var_30
  loc_004A0165:   var_8C = arg_10
  loc_004A01B9:   var_CC = GetPropHsz
  loc_004A022E:   var_2C = var_D4.UnkVCall_0000004Ch
  loc_004A0233:   var_BC = var_2C
  loc_004A0272:   var_C0 = var_2C
  loc_004A0278:   var_7C = "Cd_Jogada"
  loc_004A02C7:   var_C4 = LoadProp
  loc_004A0306:   var_C8 = var_30
  loc_004A0312:   var_8C = arg_14
  loc_004A0366:   var_CC = GetPropHsz
  loc_004A03CF:   var_2C = var_D4.UnkVCall_0000004Ch
  loc_004A03D4:   var_BC = var_2C
  loc_004A0413:   var_C0 = var_2C
  loc_004A0419:   var_7C = "Qt_JogadoresParaBater"
  loc_004A0468:   var_C4 = LoadProp
  loc_004A04A7:   var_C8 = var_30
  loc_004A04B3:   var_8C = arg_18
  loc_004A0507:   var_CC = GetPropHsz
  loc_004A0570:   var_2C = var_D4.UnkVCall_0000004Ch
  loc_004A0575:   var_BC = var_2C
  loc_004A05B4:   var_C0 = var_2C
  loc_004A05BA:   var_7C = "Cartela"
  loc_004A0609:   var_C4 = LoadProp
  loc_004A0648:   var_C8 = var_30
  loc_004A0653:   var_8C = arg_1C
  loc_004A06A6:   var_CC = GetPropHsz
  loc_004A070F:   var_2C = var_D4.UnkVCall_0000004Ch
  loc_004A0714:   var_BC = var_2C
  loc_004A0753:   var_C0 = var_2C
  loc_004A0759:   var_7C = "FimRodada"
  loc_004A07A8:   var_C4 = LoadProp
  loc_004A07E7:   var_C8 = var_30
  loc_004A07F3:   var_8C = arg_20
  loc_004A0847:   var_CC = GetPropHsz
  loc_004A08EB:   Command = 10
  loc_004A08F0:   var_BC = var_D4
  loc_004A095E: End If
  loc_004A097C: var_2C = global_004DC138.UnkVCall_0000004Ch
  loc_004A0981: var_BC = var_2C
  loc_004A09C8: var_7C = "Cd_Jogada"
  loc_004A0A17: var_C4 = var_2C.UnkVCall_00000030h
  loc_004A0A6F: global_004DC138.UnkVCall_0000004Ch.var_44 = Forms
  loc_004A0A74: var_CC = var_30
  loc_004A0AB4: var_8030 = CInt(10)
  loc_004A0AF9: var_2C = global_004DC138.UnkVCall_0000004Ch
  loc_004A0AFE: var_BC = var_2C
  loc_004A0B44: var_7C = "Qt_JogadoresParaBater"
  loc_004A0B93: var_C4 = var_2C.UnkVCall_00000030h
  loc_004A0BEB: global_004DC138.UnkVCall_0000004Ch.var_44 = Forms
  loc_004A0BF0: var_CC = var_30
  loc_004A0C30: var_8034 = CInt(10)
  loc_004A0C76: var_2C = global_004DC138.UnkVCall_0000004Ch
  loc_004A0C7B: var_BC = var_2C
  loc_004A0CC2: var_7C = "Cartela"
  loc_004A0D11: var_C4 = var_2C.UnkVCall_00000030h
  loc_004A0D69: global_004DC138.UnkVCall_0000004Ch.var_44 = Forms
  loc_004A0D6E: var_CC = var_30
  loc_004A0DB9: arg_1C = 10
  loc_004A0DF9: var_2C = global_004DC138.UnkVCall_0000004Ch
  loc_004A0DFE: var_BC = var_2C
  loc_004A0E45: var_7C = "FimRodada"
  loc_004A0E94: var_C4 = var_2C.UnkVCall_00000030h
  loc_004A0EEC: global_004DC138.UnkVCall_0000004Ch.var_44 = Forms
  loc_004A0EF1: var_CC = var_30
  loc_004A0F31: var_803C = CBool(10)
  loc_004A0F59: GoTo loc_004A115B
  loc_004A0F5E: ' Referenced from: 0049EF5E
  loc_004A0F6D: var_28 = "sp_SORTEIO"
  loc_004A0FBA: If Proc_16_0_4D89D0("qryBINGO") <> 3 Then
  loc_004A0FC3:   If var_200 = 4 Then GoTo loc_004A113B
  loc_004A0FD0:   If var_200 = 5 Then GoTo loc_004A114C
  loc_004A0FD6:   GoTo loc_004A115B
  loc_004A0FE0: Else
  loc_004A0FE7:   var_8044 = Err
  loc_004A1036:   var_8048 = Err
  loc_004A1047:   var_BC = Err
  loc_004A1063:   var_B8 = Err.Number
  loc_004A1068:   var_C0 = var_B8
  loc_004A10CA:   Err = var_B8
  loc_004A10CF:   var_C8 = Err
  loc_004A1139:   GoTo loc_004A115B
  loc_004A1144:   var_804C = Resume(-2)
  loc_004A114A:   GoTo loc_004A115B
  loc_004A1155:   var_8050 = Resume(-1)
  loc_004A115B: End If
  loc_004A115B: ' Referenced from: 004A1139
  loc_004A115B: ' Referenced from: 004A114A
  loc_004A115B: Exit Sub
  loc_004A1166: GoTo loc_004A11AE
  loc_004A11AD: Exit Sub
  loc_004A11AE: ' Referenced from: 004A1166
End Sub

Private Sub Proc_11_1_4A11E0(arg_C) '4A11E0
  Dim var_2C As Variant
  Dim var_34 As 0
  Dim var_C4 As Me
  Dim var_D4 As Me
  Dim var_30 As Err
  Dim var_BC As Err
  loc_004A122E: On Error GoTo loc_004A1B60
  loc_004A1251: If global_004DC138(8)(0) Then
  loc_004A1263:   var_8008 = CreateObject(global_0041C3E0)
  loc_004A126E:   Set var_2C = CreateObject(global_0041C3E0)
  loc_004A127F:   Set global_004DC138(8) = var_2C
  loc_004A12A6:   Set var_D0 = CreateObject(global_0041C3E0)
  loc_004A12EA:   var_7C = var_F8
  loc_004A1331:   var_BC = var_D0.UnkVCall_00000028h
  loc_004A1385:   var_D0.UnkVCall_00000050h
  loc_004A138A:   var_BC = var_D0.UnkVCall_00000050h
  loc_004A13E1:   var_D0.UnkVCall_00000030h
  loc_004A13E6:   var_BC = var_D0.UnkVCall_00000030h
  loc_004A143C:   var_30 = var_D0.UnkVCall_0000004Ch
  loc_004A1441:   var_C0 = var_30
  loc_004A14DB:   var_D0.UnkVCall_00000048h
  loc_004A14E0:   var_BC = var_D0.UnkVCall_00000048h
  loc_004A151F:   var_F0 = var_2C
  loc_004A154D:   var_34.var_34 = Forms
  loc_004A1552:   var_C8 = var_30
  loc_004A15BB:   var_30 = var_D0.UnkVCall_0000004Ch
  loc_004A15C0:   var_C0 = var_30
  loc_004A165D:   var_D0.UnkVCall_00000048h
  loc_004A1662:   var_BC = var_D0.UnkVCall_00000048h
  loc_004A16CF:   var_34.var_34 = Forms
  loc_004A16D4:   var_C8 = var_30
  loc_004A1739: End If
  loc_004A1770: var_2C = var_D4.UnkVCall_0000004Ch
  loc_004A1775: var_BC = var_2C
  loc_004A17B4: var_C0 = var_2C
  loc_004A17BA: var_7C = "Cd_Rodada"
  loc_004A1809: var_C4 = LoadProp
  loc_004A1848: var_C8 = var_30
  loc_004A1854: var_8C = Me
  loc_004A18A8: var_CC = GetPropHsz
  loc_004A1911: var_2C = var_D4.UnkVCall_0000004Ch
  loc_004A1916: var_BC = var_2C
  loc_004A1955: var_C0 = var_2C
  loc_004A195B: var_7C = "Dt_IniSorteio"
  loc_004A19AA: var_C4 = LoadProp
  loc_004A19E9: var_C8 = var_30
  loc_004A19F4: var_8C = arg_C
  loc_004A19FD: var_88 = arg_C(4)
  loc_004A1A50: var_CC = GetPropHsz
  loc_004A1B5B: GoTo loc_004A1D5D
  loc_004A1B60: ' Referenced from: 004A122E
  loc_004A1B6F: var_28 = "sp_NovaRodada"
  loc_004A1BBC: If Proc_16_0_4D89D0("qryBINGO") <> 3 Then
  loc_004A1BC5:   If var_13C = 4 Then GoTo loc_004A1D3D
  loc_004A1BD2:   If var_13C = 5 Then GoTo loc_004A1D4E
  loc_004A1BD8:   GoTo loc_004A1D5D
  loc_004A1BE2: Else
  loc_004A1BE9:   var_8014 = Err
  loc_004A1C38:   var_8018 = Err
  loc_004A1C49:   var_BC = Err
  loc_004A1C65:   var_B8 = Err.Number
  loc_004A1C6A:   var_C0 = var_B8
  loc_004A1CCC:   Err = var_B8
  loc_004A1CD1:   var_C8 = Err
  loc_004A1D3B:   GoTo loc_004A1D5D
  loc_004A1D46:   var_801C = Resume(-2)
  loc_004A1D4C:   GoTo loc_004A1D5D
  loc_004A1D57:   var_8020 = Resume(-1)
  loc_004A1D5D: End If
  loc_004A1D5D: ' Referenced from: 004A1D3B
  loc_004A1D5D: ' Referenced from: 004A1D4C
  loc_004A1D5D: Exit Sub
  loc_004A1D69: GoTo loc_004A1DB1
  loc_004A1DB0: Exit Sub
  loc_004A1DB1: ' Referenced from: 004A1D69
End Sub

Private Sub Proc_11_2_4A1DE0
  Dim var_34 As Variant
  Dim var_38 As Err
  Dim var_C0 As Err
  Dim var_C8 As Me
  loc_004A1E2E: On Error GoTo loc_004A2364
  loc_004A1E51: If global_004DC138(36)(0) Then
  loc_004A1E63:   var_8008 = CreateObject(global_0041A6EC)
  loc_004A1E7F:   Set global_004DC138(36) = CreateObject(global_0041A6EC)
  loc_004A1EA6:   Set var_D4 = CreateObject(global_0041A6EC)
  loc_004A1EEA:   var_80 = var_F0
  loc_004A1F34:   var_C0 = var_D4.UnkVCall_0000002Ch
  loc_004A1F88:   var_D4.UnkVCall_000000F0h
  loc_004A1F90:   var_C0 = var_D4.UnkVCall_000000F0h
  loc_004A1FE7:   var_D4.UnkVCall_0000004Ch
  loc_004A1FEC:   var_C0 = var_D4.UnkVCall_0000004Ch
  loc_004A2040:   var_D4.UnkVCall_0000005Ch
  loc_004A2045:   var_C0 = var_D4.UnkVCall_0000005Ch
  loc_004A209C:   var_80 = "Select getDate() as Dt_Atual"
  loc_004A2122:   var_C0 = var_D4.UnkVCall_000000A0h
  loc_004A2179: Else
  loc_004A2196:   global_004DC138(36).UnkVCall_000000A4h
  loc_004A219E:   var_C0 = global_004DC138(36).UnkVCall_000000A4h
  loc_004A21DF: End If
  loc_004A21FE: var_34 = global_004DC138(36).UnkVCall_00000054h
  loc_004A2203: var_C0 = var_34
  loc_004A224B: var_80 = "Dt_Atual"
  loc_004A229D: var_C8 = var_34.UnkVCall_00000028h
  loc_004A22DC: var_CC = var_38
  loc_004A22FA: var_D0 = SaveProp
  loc_004A2340: var_28 = var_48
  loc_004A235F: GoTo loc_004A2561
  loc_004A2364: ' Referenced from: 004A1E2E
  loc_004A2373: var_30 = "Dt_Servidor"
  loc_004A23C0: If Proc_16_0_4D89D0("qryBINGO") <> 3 Then
  loc_004A23C9:   If var_118 = 4 Then GoTo loc_004A2541
  loc_004A23D6:   If var_118 = 5 Then GoTo loc_004A2552
  loc_004A23DC:   GoTo loc_004A2561
  loc_004A23E6: Else
  loc_004A23ED:   var_8014 = Err
  loc_004A243C:   var_8018 = Err
  loc_004A244D:   var_C0 = Err
  loc_004A2469:   var_BC = Err.Number
  loc_004A246E:   var_C4 = var_BC
  loc_004A24D0:   Err = var_BC
  loc_004A24D5:   var_CC = Err
  loc_004A253F:   GoTo loc_004A2561
  loc_004A254A:   var_801C = Resume(-2)
  loc_004A2550:   GoTo loc_004A2561
  loc_004A255B:   var_8020 = Resume(-1)
  loc_004A2561: End If
  loc_004A2561: ' Referenced from: 004A253F
  loc_004A2561: ' Referenced from: 004A2550
  loc_004A2561: Exit Sub
  loc_004A256D: GoTo loc_004A25B1
  loc_004A25B0: Exit Sub
  loc_004A25B1: ' Referenced from: 004A256D
End Sub

Private Sub Proc_11_3_4A25E0
  Dim var_30 As Variant
  Dim var_38 As 0
  Dim var_C8 As Me
  Dim var_24 As Recordset()
  Dim var_34 As Err
  Dim var_C0 As Err
  loc_004A262E: On Error GoTo loc_004A2F92
  loc_004A2651: If global_004DC138(48)(0) Then
  loc_004A2663:   var_8008 = CreateObject(global_0041C3E0)
  loc_004A266E:   Set var_30 = CreateObject(global_0041C3E0)
  loc_004A267F:   Set global_004DC138(44) = var_30
  loc_004A26A6:   Set var_D4 = CreateObject(global_0041C3E0)
  loc_004A2734:   var_C0 = var_D4.UnkVCall_00000028h
  loc_004A2788:   var_D4.UnkVCall_00000050h
  loc_004A278D:   var_C0 = var_D4.UnkVCall_00000050h
  loc_004A27E5:   var_28 = "Select Rodadas_Pausadas.*, Usuarios.Apelido as UsuPausa " & "From Rodadas_Pausadas left join Usuarios on Usuarios.Cd_Usuario = Rodadas_Pausadas.Cd_UsuPausa Where ID_Rodada = ?"
  loc_004A2800:   var_C0 = var_D4.UnkVCall_00000030h
  loc_004A285F:   var_34 = var_D4.UnkVCall_0000004Ch
  loc_004A2864:   var_C4 = var_34
  loc_004A28B6:   var_88 = Me
  loc_004A28FA:   var_D4.UnkVCall_00000048h
  loc_004A28FF:   var_C0 = var_D4.UnkVCall_00000048h
  loc_004A293E:   var_F4 = var_30
  loc_004A296C:   var_38.var_38 = Forms
  loc_004A2971:   var_CC = var_34
  loc_004A29E2:   var_8010 = CreateObject(global_0041A6EC)
  loc_004A29FE:   Set global_004DC138(48) = CreateObject(global_0041A6EC)
  loc_004A2A25:   Set var_D8 = CreateObject(global_0041A6EC)
  loc_004A2A69:   var_80 = var_114
  loc_004A2AB3:   var_C0 = var_D8.UnkVCall_0000002Ch
  loc_004A2B07:   var_D8.UnkVCall_000000F0h
  loc_004A2B0F:   var_C0 = var_D8.UnkVCall_000000F0h
  loc_004A2B66:   var_D8.UnkVCall_0000004Ch
  loc_004A2B6B:   var_C0 = var_D8.UnkVCall_0000004Ch
  loc_004A2BBF:   var_D8.UnkVCall_0000005Ch
  loc_004A2BC4:   var_C0 = var_D8.UnkVCall_0000005Ch
  loc_004A2C23:   var_80 = global_004DC138(44)
  loc_004A2CA5:   var_C0 = var_D8.UnkVCall_000000A0h
  loc_004A2CFF: Else
  loc_004A2D1E:   var_30 = global_004DC138(44).UnkVCall_0000004Ch
  loc_004A2D23:   var_C0 = var_30
  loc_004A2D6A:   var_80 = "ID_Rodada"
  loc_004A2DBC:   var_C8 = var_30.UnkVCall_00000030h
  loc_004A2DFB:   var_CC = var_34
  loc_004A2E0A:   var_98 = Me
  loc_004A2E48:   var_D0 = GetPropHsz
  loc_004A2EB4:   global_004DC138(48).UnkVCall_000000A4h
  loc_004A2EBC:   var_C0 = global_004DC138(48).UnkVCall_000000A4h
  loc_004A2EFE: End If
  loc_004A2F20: global_004DC138(48).UnkVCall_0000013Ch
  loc_004A2F28: var_C0 = global_004DC138(48).UnkVCall_0000013Ch
  loc_004A2F7E: Set var_24 = Recordset()
  loc_004A2F8D: GoTo loc_004A318F
  loc_004A2F92: ' Referenced from: 004A262E
  loc_004A2FA1: var_2C = "rsPausa"
  loc_004A2FEE: If Proc_16_0_4D89D0("qryBINGO") <> 3 Then
  loc_004A2FF7:   If var_140 = 4 Then GoTo loc_004A316F
  loc_004A3004:   If var_140 = 5 Then GoTo loc_004A3180
  loc_004A300A:   GoTo loc_004A318F
  loc_004A3014: Else
  loc_004A301B:   var_801C = Err
  loc_004A306A:   var_8020 = Err
  loc_004A307B:   var_C0 = Err
  loc_004A3097:   var_BC = Err.Number
  loc_004A309C:   var_C4 = var_BC
  loc_004A30FE:   Err = var_BC
  loc_004A3103:   var_CC = Err
  loc_004A316D:   GoTo loc_004A318F
  loc_004A3178:   var_8024 = Resume(-2)
  loc_004A317E:   GoTo loc_004A318F
  loc_004A3189:   var_8028 = Resume(-1)
  loc_004A318F: End If
  loc_004A318F: ' Referenced from: 004A316D
  loc_004A318F: ' Referenced from: 004A317E
  loc_004A318F: Exit Sub
  loc_004A319A: GoTo loc_004A31F5
  loc_004A31A4: If (0 And 4) Then
  loc_004A31AF: End If
  loc_004A31F4: Exit Sub
  loc_004A31F5: ' Referenced from: 004A319A
End Sub

Private Sub Proc_11_4_4A3230(arg_C) '4A3230
  Dim var_2C As Variant
  Dim var_34 As 0
  Dim var_C4 As Me
  Dim var_D4 As Me
  Dim var_30 As Err
  Dim var_BC As Err
  loc_004A327E: On Error GoTo loc_004A3C62
  loc_004A32A1: If global_004DC138(52)(0) Then
  loc_004A32B3:   var_8008 = CreateObject(global_0041C3E0)
  loc_004A32BE:   Set var_2C = CreateObject(global_0041C3E0)
  loc_004A32CF:   Set global_004DC138(52) = var_2C
  loc_004A32F6:   Set var_D0 = CreateObject(global_0041C3E0)
  loc_004A333A:   var_7C = var_F8
  loc_004A3381:   var_BC = var_D0.UnkVCall_00000028h
  loc_004A33D5:   var_D0.UnkVCall_00000050h
  loc_004A33DA:   var_BC = var_D0.UnkVCall_00000050h
  loc_004A3431:   var_D0.UnkVCall_00000030h
  loc_004A3436:   var_BC = var_D0.UnkVCall_00000030h
  loc_004A348C:   var_30 = var_D0.UnkVCall_0000004Ch
  loc_004A3491:   var_C0 = var_30
  loc_004A34DC:   var_7C = arg_C
  loc_004A352E:   var_D0.UnkVCall_00000048h
  loc_004A3533:   var_BC = var_D0.UnkVCall_00000048h
  loc_004A3572:   var_F0 = var_2C
  loc_004A35A0:   var_34.var_34 = Forms
  loc_004A35A5:   var_C8 = var_30
  loc_004A360E:   var_30 = var_D0.UnkVCall_0000004Ch
  loc_004A3613:   var_C0 = var_30
  loc_004A365D:   var_7C = Me
  loc_004A3663:   var_78 = global_4
  loc_004A36B4:   var_D0.UnkVCall_00000048h
  loc_004A36B9:   var_BC = var_D0.UnkVCall_00000048h
  loc_004A3726:   var_34.var_34 = Forms
  loc_004A372B:   var_C8 = var_30
  loc_004A37C8:   var_BC = var_D0.UnkVCall_00000044h
  loc_004A383B: Else
  loc_004A3872:   var_2C = var_D4.UnkVCall_0000004Ch
  loc_004A3877:   var_BC = var_2C
  loc_004A38B6:   var_C0 = var_2C
  loc_004A38BC:   var_7C = "Data"
  loc_004A390B:   var_C4 = LoadProp
  loc_004A394A:   var_C8 = var_30
  loc_004A3955:   var_8C = Me
  loc_004A395E:   var_88 = global_4
  loc_004A39B1:   var_CC = GetPropHsz
  loc_004A3A1A:   var_2C = var_D4.UnkVCall_0000004Ch
  loc_004A3A1F:   var_BC = var_2C
  loc_004A3A5E:   var_C0 = var_2C
  loc_004A3A64:   var_7C = "Situacao"
  loc_004A3AB3:   var_C4 = LoadProp
  loc_004A3AF2:   var_C8 = var_30
  loc_004A3AFE:   var_8C = arg_C
  loc_004A3B52:   var_CC = GetPropHsz
  loc_004A3C5D: End If
  loc_004A3C5D: GoTo loc_004A3E5F
  loc_004A3C62: ' Referenced from: 004A327E
  loc_004A3C71: var_28 = "sp_AtualizaSituacaoProgramacao"
  loc_004A3CBE: If Proc_16_0_4D89D0("qryBINGO") <> 3 Then
  loc_004A3CC7:   If var_140 = 4 Then GoTo loc_004A3E3F
  loc_004A3CD4:   If var_140 = 5 Then GoTo loc_004A3E50
  loc_004A3CDA:   GoTo loc_004A3E5F
  loc_004A3CE4: Else
  loc_004A3CEB:   var_8014 = Err
  loc_004A3D3A:   var_8018 = Err
  loc_004A3D4B:   var_BC = Err
  loc_004A3D67:   var_B8 = Err.Number
  loc_004A3D6C:   var_C0 = var_B8
  loc_004A3DCE:   Err = var_B8
  loc_004A3DD3:   var_C8 = Err
  loc_004A3E3D:   GoTo loc_004A3E5F
  loc_004A3E48:   var_801C = Resume(-2)
  loc_004A3E4E:   GoTo loc_004A3E5F
  loc_004A3E59:   var_8020 = Resume(-1)
  loc_004A3E5F: End If
  loc_004A3E5F: ' Referenced from: 004A3E3D
  loc_004A3E5F: ' Referenced from: 004A3E4E
  loc_004A3E5F: Exit Sub
  loc_004A3E6B: GoTo loc_004A3EB3
  loc_004A3EB2: Exit Sub
  loc_004A3EB3: ' Referenced from: 004A3E6B
End Sub

Private Sub Proc_11_5_4A3EE0
  Dim var_2C As Variant
  Dim var_34 As 0
  Dim var_C4 As Me
  Dim var_30 As Err
  Dim var_BC As Err
  loc_004A3F2E: On Error GoTo loc_004A45E1
  loc_004A3F51: If global_004DC138(56)(0) Then
  loc_004A3F63:   var_8008 = CreateObject(global_0041C3E0)
  loc_004A3F6E:   Set var_2C = CreateObject(global_0041C3E0)
  loc_004A3F7F:   Set global_004DC138(56) = var_2C
  loc_004A3FA6:   Set var_D0 = CreateObject(global_0041C3E0)
  loc_004A3FEA:   var_7C = var_F4
  loc_004A4031:   var_BC = var_D0.UnkVCall_00000028h
  loc_004A4085:   var_D0.UnkVCall_00000050h
  loc_004A408A:   var_BC = var_D0.UnkVCall_00000050h
  loc_004A40E1:   var_D0.UnkVCall_00000030h
  loc_004A40E6:   var_BC = var_D0.UnkVCall_00000030h
  loc_004A413C:   var_30 = var_D0.UnkVCall_0000004Ch
  loc_004A4141:   var_C0 = var_30
  loc_004A418B:   var_7C = Me
  loc_004A41DC:   var_D0.UnkVCall_00000048h
  loc_004A41E1:   var_BC = var_D0.UnkVCall_00000048h
  loc_004A4220:   var_F0 = var_2C
  loc_004A424E:   var_34.var_34 = Forms
  loc_004A4253:   var_C8 = var_30
  loc_004A42F0:   var_BC = var_D0.UnkVCall_00000044h
  loc_004A4363: Else
  loc_004A439B:   var_2C = 0.UnkVCall_0000004Ch
  loc_004A43A0:   var_BC = var_2C
  loc_004A43DF:   var_C0 = var_2C
  loc_004A43E5:   var_7C = "ID_Rodada"
  loc_004A4434:   var_C4 = LoadProp
  loc_004A4473:   var_C8 = var_30
  loc_004A447E:   var_8C = Me
  loc_004A44D1:   var_CC = GetPropHsz
  loc_004A45DC: End If
  loc_004A45DC: GoTo loc_004A47DE
  loc_004A45E1: ' Referenced from: 004A3F2E
  loc_004A45F0: var_28 = "sp_FinalizaRodada"
  loc_004A463D: If Proc_16_0_4D89D0("qryBINGO") <> 3 Then
  loc_004A4646:   If var_124 = 4 Then GoTo loc_004A47BE
  loc_004A4653:   If var_124 = 5 Then GoTo loc_004A47CF
  loc_004A4659:   GoTo loc_004A47DE
  loc_004A4663: Else
  loc_004A466A:   var_8014 = Err
  loc_004A46B9:   var_8018 = Err
  loc_004A46CA:   var_BC = Err
  loc_004A46E6:   var_B8 = Err.Number
  loc_004A46EB:   var_C0 = var_B8
  loc_004A474D:   Err = var_B8
  loc_004A4752:   var_C8 = Err
  loc_004A47BC:   GoTo loc_004A47DE
  loc_004A47C7:   var_801C = Resume(-2)
  loc_004A47CD:   GoTo loc_004A47DE
  loc_004A47D8:   var_8020 = Resume(-1)
  loc_004A47DE: End If
  loc_004A47DE: ' Referenced from: 004A47BC
  loc_004A47DE: ' Referenced from: 004A47CD
  loc_004A47DE: Exit Sub
  loc_004A47E9: GoTo loc_004A4831
  loc_004A4830: Exit Sub
  loc_004A4831: ' Referenced from: 004A47E9
End Sub

Private Sub Proc_11_6_4A4860(arg_C, arg_10, arg_14) '4A4860
  Dim var_3C As Variant
  Dim var_44 As 0
  Dim var_D4 As Me
  Dim var_E4 As Me
  Dim var_D8 As Me
  Dim var_D0 As Me
  Dim var_40 As Err
  Dim var_CC As Err
  loc_004A48AE: On Error GoTo loc_004A5AAC
  loc_004A48D1: If global_004DC138(60)(0) Then
  loc_004A48E3:   var_8008 = CreateObject(global_0041C3E0)
  loc_004A48EE:   Set var_3C = CreateObject(global_0041C3E0)
  loc_004A48FF:   Set global_004DC138(60) = var_3C
  loc_004A4926:   Set var_E0 = CreateObject(global_0041C3E0)
  loc_004A496A:   var_8C = var_10C
  loc_004A49BD:   var_CC = var_E0.UnkVCall_00000028h
  loc_004A4A11:   var_E0.UnkVCall_00000050h
  loc_004A4A16:   var_CC = var_E0.UnkVCall_00000050h
  loc_004A4A6D:   var_E0.UnkVCall_00000030h
  loc_004A4A72:   var_CC = var_E0.UnkVCall_00000030h
  loc_004A4AC8:   var_40 = var_E0.UnkVCall_0000004Ch
  loc_004A4ACD:   var_D0 = var_40
  loc_004A4B17:   var_8C = arg_C
  loc_004A4B20:   var_88 = arg_C(4)
  loc_004A4B7D:   var_E0.UnkVCall_00000048h
  loc_004A4B82:   var_CC = var_E0.UnkVCall_00000048h
  loc_004A4BC1:   var_100 = var_3C
  loc_004A4BEF:   var_44.var_44 = Forms
  loc_004A4BF4:   var_D8 = var_40
  loc_004A4C5D:   var_40 = var_E0.UnkVCall_0000004Ch
  loc_004A4C62:   var_D0 = var_40
  loc_004A4CAC:   var_8C = arg_10
  loc_004A4D09:   var_E0.UnkVCall_00000048h
  loc_004A4D0E:   var_CC = var_E0.UnkVCall_00000048h
  loc_004A4D7B:   var_44.var_44 = Forms
  loc_004A4D80:   var_D8 = var_40
  loc_004A4DE9:   var_40 = var_E0.UnkVCall_0000004Ch
  loc_004A4DEE:   var_D0 = var_40
  loc_004A4E39:   var_8C = arg_14
  loc_004A4E97:   var_E0.UnkVCall_00000048h
  loc_004A4E9C:   var_CC = var_E0.UnkVCall_00000048h
  loc_004A4F09:   var_44.var_44 = Forms
  loc_004A4F0E:   var_D8 = var_40
  loc_004A4FAB:   var_CC = var_E0.UnkVCall_00000044h
  loc_004A501E: Else
  loc_004A5056:   var_3C = var_E4.UnkVCall_0000004Ch
  loc_004A505B:   var_CC = var_3C
  loc_004A509A:   var_D0 = var_3C
  loc_004A50A0:   var_8C = "Data"
  loc_004A50FB:   var_D4 = LoadProp
  loc_004A513A:   var_D8 = var_40
  loc_004A5145:   var_9C = arg_C
  loc_004A514E:   var_98 = arg_C(4)
  loc_004A51A1:   var_DC = GetPropHsz
  loc_004A520A:   var_3C = var_E4.UnkVCall_0000004Ch
  loc_004A520F:   var_CC = var_3C
  loc_004A524E:   var_D0 = var_3C
  loc_004A5254:   var_8C = "Id_Programacao"
  loc_004A52AF:   var_D4 = LoadProp
  loc_004A52EE:   var_D8 = var_40
  loc_004A52F9:   var_9C = arg_10
  loc_004A534C:   var_DC = GetPropHsz
  loc_004A53B5:   var_3C = var_E4.UnkVCall_0000004Ch
  loc_004A53BA:   var_CC = var_3C
  loc_004A53F9:   var_D0 = var_3C
  loc_004A53FF:   var_8C = "Cd_Rodada"
  loc_004A545A:   var_D4 = LoadProp
  loc_004A5499:   var_D8 = var_40
  loc_004A54A5:   var_9C = arg_14
  loc_004A54F9:   var_DC = GetPropHsz
  loc_004A5591:   global_004DC138 = 10
  loc_004A5596:   var_CC = global_004DC138
  loc_004A5604: End If
  loc_004A5624: global_004DC138.Reset.UnkVCall_0000004Ch
  loc_004A5629: var_CC = global_004DC138.Reset.UnkVCall_0000004Ch
  loc_004A566B: var_D0 = var_3C
  loc_004A5671: var_8C = "Data"
  loc_004A56CC: var_D4 = LoadProp
  loc_004A5724: global_004DC138.var_54 = Forms
  loc_004A5729: var_DC = var_40
  loc_004A57B4: var_CC = global_004DC138.Reset.UnkVCall_0000004Ch
  loc_004A57F5: var_D0 = var_3C
  loc_004A57FB: var_8C = "ID_Programacao"
  loc_004A5856: var_D4 = LoadProp
  loc_004A58AE: global_004DC138.var_54 = Forms
  loc_004A58B3: var_DC = var_40
  loc_004A58F3: var_8010 = CLng(10)
  loc_004A593F: var_CC = global_004DC138.Reset.UnkVCall_0000004Ch
  loc_004A5981: var_D0 = var_3C
  loc_004A5987: var_8C = "Cd_Rodada"
  loc_004A59E2: var_D4 = LoadProp
  loc_004A5A3A: global_004DC138.var_54 = Forms
  loc_004A5A3F: var_DC = var_40
  loc_004A5A7F: var_8014 = CInt(10)
  loc_004A5AA7: GoTo loc_004A5CB2
  loc_004A5AAC: ' Referenced from: 004A48AE
  loc_004A5ABB: var_38 = "sp_AtuInfoRodada_Config"
  loc_004A5B08: If Proc_16_0_4D89D0("qryBINGO") <> 3 Then
  loc_004A5B11:   If var_190 = 4 Then GoTo loc_004A5C92
  loc_004A5B1E:   If var_190 = 5 Then GoTo loc_004A5CA3
  loc_004A5B24:   GoTo loc_004A5CB2
  loc_004A5B2E: Else
  loc_004A5B35:   var_801C = Err
  loc_004A5B87:   var_8020 = Err
  loc_004A5B98:   var_CC = Err
  loc_004A5BB4:   var_C8 = Err.Number
  loc_004A5BB9:   var_D0 = var_C8
  loc_004A5C1E:   Err = var_C8
  loc_004A5C23:   var_D8 = Err
  loc_004A5C90:   GoTo loc_004A5CB2
  loc_004A5C9B:   var_8024 = Resume(-2)
  loc_004A5CA1:   GoTo loc_004A5CB2
  loc_004A5CAC:   var_8028 = Resume(-1)
  loc_004A5CB2: End If
  loc_004A5CB2: ' Referenced from: 004A5C90
  loc_004A5CB2: ' Referenced from: 004A5CA1
  loc_004A5CB2: Exit Sub
  loc_004A5CBE: GoTo loc_004A5D1C
  loc_004A5CC8: If (0 And 4) Then
  loc_004A5CD3: End If
  loc_004A5D1B: Exit Sub
  loc_004A5D1C: ' Referenced from: 004A5CBE
End Sub

Private Sub Proc_11_7_4A5D70(arg_C, arg_10, arg_14, arg_18) '4A5D70
  Dim var_3C As Variant
  Dim var_44 As 0
  Dim var_D4 As Me
  Dim var_E4 As Me
  Dim var_40 As Err
  Dim var_CC As Err
  loc_004A5DBE: On Error GoTo loc_004A6ED6
  loc_004A5DE1: If global_004DC138(64)(0) Then
  loc_004A5DF3:   var_8008 = CreateObject(global_0041C3E0)
  loc_004A5DFE:   Set var_3C = CreateObject(global_0041C3E0)
  loc_004A5E0F:   Set global_004DC138(64) = var_3C
  loc_004A5E36:   Set var_E0 = CreateObject(global_0041C3E0)
  loc_004A5E7A:   var_8C = var_110
  loc_004A5ECD:   var_CC = var_E0.UnkVCall_00000028h
  loc_004A5F21:   var_E0.UnkVCall_00000050h
  loc_004A5F26:   var_CC = var_E0.UnkVCall_00000050h
  loc_004A5F7D:   var_E0.UnkVCall_00000030h
  loc_004A5F82:   var_CC = var_E0.UnkVCall_00000030h
  loc_004A5FD8:   var_40 = var_E0.UnkVCall_0000004Ch
  loc_004A5FDD:   var_D0 = var_40
  loc_004A6027:   var_8C = arg_C
  loc_004A6084:   var_E0.UnkVCall_00000048h
  loc_004A6089:   var_CC = var_E0.UnkVCall_00000048h
  loc_004A60C8:   var_100 = var_3C
  loc_004A60F6:   var_44.var_44 = Forms
  loc_004A60FB:   var_D8 = var_40
  loc_004A6164:   var_40 = var_E0.UnkVCall_0000004Ch
  loc_004A6169:   var_D0 = var_40
  loc_004A61B4:   var_8C = arg_10
  loc_004A6212:   var_E0.UnkVCall_00000048h
  loc_004A6217:   var_CC = var_E0.UnkVCall_00000048h
  loc_004A6284:   var_44.var_44 = Forms
  loc_004A6289:   var_D8 = var_40
  loc_004A62F2:   var_40 = var_E0.UnkVCall_0000004Ch
  loc_004A62F7:   var_D0 = var_40
  loc_004A6342:   var_8C = arg_14
  loc_004A63A0:   var_E0.UnkVCall_00000048h
  loc_004A63A5:   var_CC = var_E0.UnkVCall_00000048h
  loc_004A6412:   var_44.var_44 = Forms
  loc_004A6417:   var_D8 = var_40
  loc_004A648C:   var_40 = var_E0.UnkVCall_0000004Ch
  loc_004A6491:   var_D0 = var_40
  loc_004A64DC:   var_8C = arg_18
  loc_004A653A:   var_E0.UnkVCall_00000048h
  loc_004A653F:   var_CC = var_E0.UnkVCall_00000048h
  loc_004A65AC:   var_44.var_44 = Forms
  loc_004A65B1:   var_D8 = var_40
  loc_004A665A:   var_CC = var_E0.UnkVCall_00000044h
  loc_004A66CD: Else
  loc_004A6705:   var_3C = var_E4.UnkVCall_0000004Ch
  loc_004A670A:   var_CC = var_3C
  loc_004A6749:   var_D0 = var_3C
  loc_004A674F:   var_8C = "Cd_Jogador"
  loc_004A67AA:   var_D4 = LoadProp
  loc_004A67E9:   var_D8 = var_40
  loc_004A67F4:   var_9C = arg_C
  loc_004A6847:   var_DC = GetPropHsz
  loc_004A68B0:   var_3C = var_E4.UnkVCall_0000004Ch
  loc_004A68B5:   var_CC = var_3C
  loc_004A68F4:   var_D0 = var_3C
  loc_004A68FA:   var_8C = "Qt"
  loc_004A6955:   var_D4 = LoadProp
  loc_004A6994:   var_D8 = var_40
  loc_004A69A0:   var_9C = arg_10
  loc_004A69F4:   var_DC = GetPropHsz
  loc_004A6A5D:   var_3C = var_E4.UnkVCall_0000004Ch
  loc_004A6A62:   var_CC = var_3C
  loc_004A6AA1:   var_D0 = var_3C
  loc_004A6AA7:   var_BC = "Fl_VendaAntecipada"
  loc_004A6B02:   var_D4 = LoadProp
  loc_004A6B41:   var_D8 = var_40
  loc_004A6B66:   var_8C = arg_14
  loc_004A6B89:   var_74 = IIf(arg_14, -1, 0)
  loc_004A6BC6:   var_DC = GetPropHsz
  loc_004A6C46:   var_3C = var_E4.UnkVCall_0000004Ch
  loc_004A6C4B:   var_CC = var_3C
  loc_004A6C8A:   var_D0 = var_3C
  loc_004A6C90:   var_BC = "Fl_ProcessandoPreReserva"
  loc_004A6CEB:   var_D4 = LoadProp
  loc_004A6D2A:   var_D8 = var_40
  loc_004A6D4F:   var_8C = arg_18
  loc_004A6D72:   var_74 = IIf(arg_18, -1, 0)
  loc_004A6DAF:   var_DC = GetPropHsz
  loc_004A6ED1: End If
  loc_004A6ED1: GoTo loc_004A70DC
  loc_004A6ED6: ' Referenced from: 004A5DBE
  loc_004A6EE5: var_38 = "sp_CompraCartelas"
  loc_004A6F32: If Proc_16_0_4D89D0("qryBINGO") <> 3 Then
  loc_004A6F3B:   If var_188 = 4 Then GoTo loc_004A70BC
  loc_004A6F48:   If var_188 = 5 Then GoTo loc_004A70CD
  loc_004A6F4E:   GoTo loc_004A70DC
  loc_004A6F58: Else
  loc_004A6F5F:   var_8014 = Err
  loc_004A6FB1:   var_8018 = Err
  loc_004A6FC2:   var_CC = Err
  loc_004A6FDE:   var_C8 = Err.Number
  loc_004A6FE3:   var_D0 = var_C8
  loc_004A7048:   Err = var_C8
  loc_004A704D:   var_D8 = Err
  loc_004A70BA:   GoTo loc_004A70DC
  loc_004A70C5:   var_801C = Resume(-2)
  loc_004A70CB:   GoTo loc_004A70DC
  loc_004A70D6:   var_8020 = Resume(-1)
  loc_004A70DC: End If
  loc_004A70DC: ' Referenced from: 004A70BA
  loc_004A70DC: ' Referenced from: 004A70CB
  loc_004A70DC: Exit Sub
  loc_004A70E7: GoTo loc_004A7145
  loc_004A70F1: If (0 And 4) Then
  loc_004A70FC: End If
  loc_004A7144: Exit Sub
  loc_004A7145: ' Referenced from: 004A70E7
End Sub

Private Sub Proc_11_8_4A7190(arg_C) '4A7190
  Dim var_D4 As Err
  loc_004A71DE: On Error GoTo loc_004A78E8
  loc_004A7201: If global_004DC138(84)(0) Then
  loc_004A7213:   var_8008 = CreateObject(global_0041C3E0)
  loc_004A722F:   Set global_004DC138(80) = CreateObject(global_0041C3E0)
  loc_004A7256:   Set var_E4 = CreateObject(global_0041C3E0)
  loc_004A729A:   var_94 = var_104
  loc_004A72ED:   var_D4 = var_E4.UnkVCall_00000028h
  loc_004A7341:   var_E4.UnkVCall_00000050h
  loc_004A7346:   var_D4 = var_E4.UnkVCall_00000050h
  loc_004A7393:   var_8010 = "Select Top 8 ID_Programacao, Convert(varchar(10), Data, 103) + ' ' + Convert(varchar(5), Data, 114) as Dt, " & "TpRodada.Descricao As TipoRodada, Cd_Rodada, Vl_Linha, Vl_Bingo, Fl_HabilitarPreVenda, Fl_HabilitarVendaAntecipada, "
  loc_004A73CC:   var_30 = var_8010 & "Situacao, StProgramacao.Descricao as DescSituacao " & "From Programacao Prog left join DescTipoRodada TpRodada on TpRodada.Cd_TipoRodada = TipoRodada "
  loc_004A73EF:   var_8018 = var_30 & "left join DescSituacaoProgramacao StProgramacao on StProgramacao.Cd_SituacaoProgramacao = Situacao " & "Where Data > getDate() and Situacao <> "
  loc_004A7437:   var_44 = var_8018 & CStr(2) & " Order BY Data "
  loc_004A7452:   var_D4 = var_E4.UnkVCall_00000030h
  loc_004A74D1:   var_E4.UnkVCall_00000040h
  loc_004A74D6:   var_D4 = var_E4.UnkVCall_00000040h
  loc_004A7534:   var_8028 = CreateObject(global_0041A6EC)
  loc_004A7550:   Set global_004DC138(84) = CreateObject(global_0041A6EC)
  loc_004A7577:   Set var_E8 = CreateObject(global_0041A6EC)
  loc_004A75BB:   var_94 = var_118
  loc_004A760E:   var_D4 = var_E8.UnkVCall_0000002Ch
  loc_004A7662:   var_E8.UnkVCall_000000F0h
  loc_004A766A:   var_D4 = var_E8.UnkVCall_000000F0h
  loc_004A76C1:   var_E8.UnkVCall_0000004Ch
  loc_004A76C6:   var_D4 = var_E8.UnkVCall_0000004Ch
  loc_004A771A:   var_E8.UnkVCall_0000005Ch
  loc_004A771F:   var_D4 = var_E8.UnkVCall_0000005Ch
  loc_004A777E:   var_94 = global_004DC138(80)
  loc_004A7809:   var_D4 = var_E8.UnkVCall_000000A0h
  loc_004A7860: Else
  loc_004A787E:   global_004DC138(84).UnkVCall_000000A4h
  loc_004A7886:   var_D4 = global_004DC138(84).UnkVCall_000000A4h
  loc_004A78C8: End If
  loc_004A78DD: Set var_24 = CreateObject(global_0041A6EC)
  loc_004A78E3: GoTo loc_004A7AF1
  loc_004A78E8: ' Referenced from: 004A71DE
  loc_004A78F7: var_2C = "rsAcompProgramacao"
  loc_004A7944: If Proc_16_0_4D89D0("qryBINGO") <> 3 Then
  loc_004A794D:   If var_134 = 4 Then GoTo loc_004A7AD1
  loc_004A795A:   If var_134 = 5 Then GoTo loc_004A7AE2
  loc_004A7960:   GoTo loc_004A7AF1
  loc_004A796A: Else
  loc_004A7971:   var_8034 = Err
  loc_004A79C6:   var_8038 = Err
  loc_004A79D7:   var_D4 = Err
  loc_004A79F3:   var_D0 = Err.Number
  loc_004A79F8:   var_D8 = var_D0
  loc_004A7A5D:   Err = var_D0
  loc_004A7A62:   var_E0 = Err
  loc_004A7ACF:   GoTo loc_004A7AF1
  loc_004A7ADA:   var_803C = Resume(-2)
  loc_004A7AE0:   GoTo loc_004A7AF1
  loc_004A7AEB:   var_8040 = Resume(-1)
  loc_004A7AF1: End If
  loc_004A7AF1: ' Referenced from: 004A7ACF
  loc_004A7AF1: ' Referenced from: 004A7AE0
  loc_004A7AF1: Exit Sub
  loc_004A7AFC: GoTo loc_004A7B6E
  loc_004A7B06: If (0 And 4) Then
  loc_004A7B11: End If
  loc_004A7B6D: Exit Sub
  loc_004A7B6E: ' Referenced from: 004A7AFC
End Sub

Private Sub Proc_11_9_4A7BA0(arg_C) '4A7BA0
  Dim var_30 As Variant
  Dim var_38 As 0
  Dim var_D0 As Me
  Dim var_34 As Err
  Dim var_C8 As Err
  loc_004A7BEE: On Error GoTo loc_004A898C
  loc_004A7C11: If global_004DC138(92)(0) Then
  loc_004A7C23:   var_8008 = CreateObject(global_0041C3E0)
  loc_004A7C2E:   Set var_30 = CreateObject(global_0041C3E0)
  loc_004A7C3F:   Set global_004DC138(88) = var_30
  loc_004A7C66:   Set var_E0 = CreateObject(global_0041C3E0)
  loc_004A7CAA:   var_84 = var_10C
  loc_004A7CFA:   var_C8 = var_E0.UnkVCall_00000028h
  loc_004A7D4E:   var_E0.UnkVCall_00000050h
  loc_004A7D53:   var_C8 = var_E0.UnkVCall_00000050h
  loc_004A7DAA:   var_E0.UnkVCall_00000030h
  loc_004A7DAF:   var_C8 = var_E0.UnkVCall_00000030h
  loc_004A7E05:   var_34 = var_E0.UnkVCall_0000004Ch
  loc_004A7E0A:   var_CC = var_34
  loc_004A7E54:   var_84 = Me
  loc_004A7EAE:   var_E0.UnkVCall_00000048h
  loc_004A7EB3:   var_C8 = var_E0.UnkVCall_00000048h
  loc_004A7EF2:   var_100 = var_30
  loc_004A7F20:   var_38.var_38 = Forms
  loc_004A7F25:   var_D4 = var_34
  loc_004A7F8C:   var_E0.UnkVCall_00000040h
  loc_004A7F91:   var_C8 = var_E0.UnkVCall_00000040h
  loc_004A7FEF:   var_8010 = CreateObject(global_0041A6EC)
  loc_004A800A:   Set global_004DC138(92) = CreateObject(global_0041A6EC)
  loc_004A8031:   Set var_E4 = CreateObject(global_0041A6EC)
  loc_004A8075:   var_84 = var_12C
  loc_004A80C5:   var_C8 = var_E4.UnkVCall_0000002Ch
  loc_004A8119:   var_E4.UnkVCall_000000F0h
  loc_004A8121:   var_C8 = var_E4.UnkVCall_000000F0h
  loc_004A8178:   var_E4.UnkVCall_0000004Ch
  loc_004A817D:   var_C8 = var_E4.UnkVCall_0000004Ch
  loc_004A81D1:   var_E4.UnkVCall_0000005Ch
  loc_004A81D6:   var_C8 = var_E4.UnkVCall_0000005Ch
  loc_004A8236:   var_84 = global_004DC138(88)
  loc_004A82BE:   var_C8 = var_E4.UnkVCall_000000A0h
  loc_004A8318: Else
  loc_004A8338:   var_30 = global_004DC138(88).UnkVCall_0000004Ch
  loc_004A833D:   var_C8 = var_30
  loc_004A8385:   var_84 = "ID_Rodada"
  loc_004A83DD:   var_D0 = var_30.UnkVCall_00000030h
  loc_004A841C:   var_D4 = var_34
  loc_004A8427:   var_94 = Me
  loc_004A847A:   var_D8 = GetPropHsz
  loc_004A84E6:   global_004DC138(92).UnkVCall_000000A4h
  loc_004A84EE:   var_C8 = global_004DC138(92).UnkVCall_000000A4h
  loc_004A8530: End If
  loc_004A8550: var_30 = global_004DC138(92).UnkVCall_00000054h
  loc_004A8555: var_C8 = var_30
  loc_004A859D: var_84 = "Dt"
  loc_004A85F5: var_D0 = var_30.UnkVCall_00000028h
  loc_004A8634: var_D4 = var_34
  loc_004A8652: var_D8 = SaveProp
  loc_004A86D8: var_30 = global_004DC138(92).UnkVCall_00000054h
  loc_004A86DD: var_C8 = var_30
  loc_004A8724: var_84 = "StatusRodada"
  loc_004A877C: var_D0 = var_30.UnkVCall_00000028h
  loc_004A87E2: var_C0 = IsNull(var_34)
  loc_004A8802: var_38 = global_004DC138(92).UnkVCall_00000054h
  loc_004A8807: var_D4 = var_38
  loc_004A884F: var_94 = "StatusRodada"
  loc_004A88AA: var_DC = var_38.UnkVCall_00000028h
  loc_004A891B: var_A4 = var_C0
  loc_004A894F: var_24 = CLng(IIf(var_C0, -1, var_3C))
  loc_004A8987: GoTo loc_004A8B89
  loc_004A898C: ' Referenced from: 004A7BEE
  loc_004A899B: var_2C = "VerStatusRodada"
  loc_004A89E8: If Proc_16_0_4D89D0("qryBINGO") <> 3 Then
  loc_004A89F1:   If var_170 = 4 Then GoTo loc_004A8B69
  loc_004A89FE:   If var_170 = 5 Then GoTo loc_004A8B7A
  loc_004A8A04:   GoTo loc_004A8B89
  loc_004A8A0E: Else
  loc_004A8A15:   var_8024 = Err
  loc_004A8A64:   var_8028 = Err
  loc_004A8A75:   var_C8 = Err
  loc_004A8A91:   var_C4 = Err.Number
  loc_004A8A96:   var_CC = var_C4
  loc_004A8AF8:   Err = var_C4
  loc_004A8AFD:   var_D4 = Err
  loc_004A8B67:   GoTo loc_004A8B89
  loc_004A8B72:   var_802C = Resume(-2)
  loc_004A8B78:   GoTo loc_004A8B89
  loc_004A8B83:   var_8030 = Resume(-1)
  loc_004A8B89: End If
  loc_004A8B89: ' Referenced from: 004A8B67
  loc_004A8B89: ' Referenced from: 004A8B78
  loc_004A8B89: Exit Sub
  loc_004A8B95: GoTo loc_004A8BE1
  loc_004A8BE0: Exit Sub
  loc_004A8BE1: ' Referenced from: 004A8B95
End Sub

Private Sub Proc_11_10_4A8C20(arg_C, arg_10) '4A8C20
  Dim var_BC As Err
  loc_004A8C6E: On Error GoTo loc_004A9296
  loc_004A8C91: If global_004DC138(100)(0) Then
  loc_004A8CA3:   var_8008 = CreateObject(global_0041C3E0)
  loc_004A8CBF:   Set global_004DC138(96) = CreateObject(global_0041C3E0)
  loc_004A8CE6:   Set var_CC = CreateObject(global_0041C3E0)
  loc_004A8D2A:   var_7C = var_EC
  loc_004A8D71:   var_BC = var_CC.UnkVCall_00000028h
  loc_004A8DC5:   var_CC.UnkVCall_00000050h
  loc_004A8DCA:   var_BC = var_CC.UnkVCall_00000050h
  loc_004A8E22:   var_28 = "Select Count(Distinct Cd_Jogador) as Qt From Cartelas " & "Where Not Cd_Jogador is Null"
  loc_004A8E3D:   var_BC = var_CC.UnkVCall_00000030h
  loc_004A8E9A:   var_CC.UnkVCall_00000040h
  loc_004A8E9F:   var_BC = var_CC.UnkVCall_00000040h
  loc_004A8EFD:   var_8014 = CreateObject(global_0041A6EC)
  loc_004A8F19:   Set global_004DC138(100) = CreateObject(global_0041A6EC)
  loc_004A8F3F:   Set var_D0 = CreateObject(global_0041A6EC)
  loc_004A8F83:   var_7C = var_100
  loc_004A8FCA:   var_BC = var_D0.UnkVCall_0000002Ch
  loc_004A901E:   var_D0.UnkVCall_000000F0h
  loc_004A9026:   var_BC = var_D0.UnkVCall_000000F0h
  loc_004A907D:   var_D0.UnkVCall_0000004Ch
  loc_004A9082:   var_BC = var_D0.UnkVCall_0000004Ch
  loc_004A90D6:   var_D0.UnkVCall_0000005Ch
  loc_004A90DB:   var_BC = var_D0.UnkVCall_0000005Ch
  loc_004A913B:   var_7C = global_004DC138(96)
  loc_004A91BA:   var_BC = var_D0.UnkVCall_000000A0h
  loc_004A9211: Else
  loc_004A922E:   global_004DC138(100).UnkVCall_000000A4h
  loc_004A9236:   var_BC = global_004DC138(100).UnkVCall_000000A4h
  loc_004A9277: End If
  loc_004A928B: Set var_24 = CreateObject(global_0041A6EC)
  loc_004A9291: GoTo loc_004A9493
  loc_004A9296: ' Referenced from: 004A8C6E
  loc_004A92A5: var_2C = "rsQtJogadorRodada"
  loc_004A92F2: If Proc_16_0_4D89D0("qryBINGO") <> 3 Then
  loc_004A92FB:   If var_11C = 4 Then GoTo loc_004A9473
  loc_004A9308:   If var_11C = 5 Then GoTo loc_004A9484
  loc_004A930E:   GoTo loc_004A9493
  loc_004A9318: Else
  loc_004A931F:   var_8020 = Err
  loc_004A936E:   var_8024 = Err
  loc_004A937F:   var_BC = Err
  loc_004A939B:   var_B8 = Err.Number
  loc_004A93A0:   var_C0 = var_B8
  loc_004A9402:   Err = var_B8
  loc_004A9407:   var_C8 = Err
  loc_004A9471:   GoTo loc_004A9493
  loc_004A947C:   var_8028 = Resume(-2)
  loc_004A9482:   GoTo loc_004A9493
  loc_004A948D:   var_802C = Resume(-1)
  loc_004A9493: End If
  loc_004A9493: ' Referenced from: 004A9471
  loc_004A9493: ' Referenced from: 004A9482
  loc_004A9493: Exit Sub
  loc_004A949E: GoTo loc_004A94F5
  loc_004A94A8: If (0 And 4) Then
  loc_004A94B3: End If
  loc_004A94F4: Exit Sub
  loc_004A94F5: ' Referenced from: 004A949E
End Sub

Private Sub Proc_11_11_4A9530(arg_C, arg_10) '4A9530
  Dim var_2C As Variant
  Dim var_34 As 0
  Dim var_C4 As Me
  Dim var_D4 As Me
  Dim var_30 As Err
  Dim var_BC As Err
  loc_004A957E: On Error GoTo loc_004AA2E8
  loc_004A95A1: If global_004DC138(104)(0) Then
  loc_004A95B3:   var_8008 = CreateObject(global_0041C3E0)
  loc_004A95BE:   Set var_2C = CreateObject(global_0041C3E0)
  loc_004A95CF:   Set global_004DC138(104) = var_2C
  loc_004A95F6:   Set var_D0 = CreateObject(global_0041C3E0)
  loc_004A963A:   var_7C = var_FC
  loc_004A9681:   var_BC = var_D0.UnkVCall_00000028h
  loc_004A96D5:   var_D0.UnkVCall_00000050h
  loc_004A96DA:   var_BC = var_D0.UnkVCall_00000050h
  loc_004A9736:   var_BC = var_D0.UnkVCall_00000030h
  loc_004A978C:   var_30 = var_D0.UnkVCall_0000004Ch
  loc_004A9791:   var_C0 = var_30
  loc_004A97DC:   var_7C = Me
  loc_004A982E:   var_D0.UnkVCall_00000048h
  loc_004A9833:   var_BC = var_D0.UnkVCall_00000048h
  loc_004A9872:   var_F0 = var_2C
  loc_004A98A0:   var_34.var_34 = Forms
  loc_004A98A5:   var_C8 = var_30
  loc_004A990E:   var_30 = var_D0.UnkVCall_0000004Ch
  loc_004A9913:   var_C0 = var_30
  loc_004A995E:   var_7C = arg_C
  loc_004A99B0:   var_D0.UnkVCall_00000048h
  loc_004A99B5:   var_BC = var_D0.UnkVCall_00000048h
  loc_004A9A22:   var_34.var_34 = Forms
  loc_004A9A27:   var_C8 = var_30
  loc_004A9A9C:   var_30 = var_D0.UnkVCall_0000004Ch
  loc_004A9AA1:   var_C0 = var_30
  loc_004A9AEB:   var_7C = arg_10
  loc_004A9B3C:   var_D0.UnkVCall_00000048h
  loc_004A9B41:   var_BC = var_D0.UnkVCall_00000048h
  loc_004A9BAE:   var_34.var_34 = Forms
  loc_004A9BB3:   var_C8 = var_30
  loc_004A9C1A:   var_D0.UnkVCall_00000040h
  loc_004A9C1F:   var_BC = var_D0.UnkVCall_00000040h
  loc_004A9CA9:   var_BC = var_D0.UnkVCall_00000044h
  loc_004A9D1C: Else
  loc_004A9D54:   var_2C = var_D4.UnkVCall_0000004Ch
  loc_004A9D59:   var_BC = var_2C
  loc_004A9D98:   var_C0 = var_2C
  loc_004A9D9E:   var_7C = "StatusRodada"
  loc_004A9DED:   var_C4 = LoadProp
  loc_004A9E2C:   var_C8 = var_30
  loc_004A9E38:   var_8C = Me
  loc_004A9E8C:   var_CC = GetPropHsz
  loc_004A9EF5:   var_2C = var_D4.UnkVCall_0000004Ch
  loc_004A9EFA:   var_BC = var_2C
  loc_004A9F39:   var_C0 = var_2C
  loc_004A9F3F:   var_7C = "Fl_Interrompida"
  loc_004A9F8E:   var_C4 = LoadProp
  loc_004A9FCD:   var_C8 = var_30
  loc_004A9FD9:   var_8C = arg_C
  loc_004AA02D:   var_CC = GetPropHsz
  loc_004AA0A2:   var_2C = var_D4.UnkVCall_0000004Ch
  loc_004AA0A7:   var_BC = var_2C
  loc_004AA0E6:   var_C0 = var_2C
  loc_004AA0EC:   var_7C = "ID_Rodada"
  loc_004AA13B:   var_C4 = LoadProp
  loc_004AA17A:   var_C8 = var_30
  loc_004AA185:   var_8C = arg_10
  loc_004AA1D8:   var_CC = GetPropHsz
  loc_004AA2E3: End If
  loc_004AA2E3: GoTo loc_004AA4E5
  loc_004AA2E8: ' Referenced from: 004A957E
  loc_004AA2F7: var_28 = "sp_AtuStatusRodada"
  loc_004AA344: If Proc_16_0_4D89D0("qryBINGO") <> 3 Then
  loc_004AA34D:   If var_160 = 4 Then GoTo loc_004AA4C5
  loc_004AA35A:   If var_160 = 5 Then GoTo loc_004AA4D6
  loc_004AA360:   GoTo loc_004AA4E5
  loc_004AA36A: Else
  loc_004AA371:   var_8014 = Err
  loc_004AA3C0:   var_8018 = Err
  loc_004AA3D1:   var_BC = Err
  loc_004AA3ED:   var_B8 = Err.Number
  loc_004AA3F2:   var_C0 = var_B8
  loc_004AA454:   Err = var_B8
  loc_004AA459:   var_C8 = Err
  loc_004AA4C3:   GoTo loc_004AA4E5
  loc_004AA4CE:   var_801C = Resume(-2)
  loc_004AA4D4:   GoTo loc_004AA4E5
  loc_004AA4DF:   var_8020 = Resume(-1)
  loc_004AA4E5: End If
  loc_004AA4E5: ' Referenced from: 004AA4C3
  loc_004AA4E5: ' Referenced from: 004AA4D4
  loc_004AA4E5: Exit Sub
  loc_004AA4F0: GoTo loc_004AA538
  loc_004AA537: Exit Sub
  loc_004AA538: ' Referenced from: 004AA4F0
End Sub

Private Sub Proc_11_12_4AA570
  Dim var_2C As Variant
  Dim var_34 As 0
  Dim var_C4 As Me
  Dim var_30 As Err
  Dim var_BC As Err
  loc_004AA5BE: On Error GoTo loc_004AACC9
  loc_004AA5E1: If global_004DC138(108)(0) Then
  loc_004AA5F3:   var_8008 = CreateObject(global_0041C3E0)
  loc_004AA5FE:   Set var_2C = CreateObject(global_0041C3E0)
  loc_004AA60F:   Set global_004DC138(108) = var_2C
  loc_004AA636:   Set var_D0 = CreateObject(global_0041C3E0)
  loc_004AA67A:   var_7C = var_F4
  loc_004AA6C1:   var_BC = var_D0.UnkVCall_00000028h
  loc_004AA715:   var_D0.UnkVCall_00000050h
  loc_004AA71A:   var_BC = var_D0.UnkVCall_00000050h
  loc_004AA771:   var_D0.UnkVCall_00000030h
  loc_004AA776:   var_BC = var_D0.UnkVCall_00000030h
  loc_004AA7CC:   var_30 = var_D0.UnkVCall_0000004Ch
  loc_004AA7D1:   var_C0 = var_30
  loc_004AA81B:   var_7C = Me
  loc_004AA86C:   var_D0.UnkVCall_00000048h
  loc_004AA871:   var_BC = var_D0.UnkVCall_00000048h
  loc_004AA8B0:   var_F0 = var_2C
  loc_004AA8DE:   var_34.var_34 = Forms
  loc_004AA8E3:   var_C8 = var_30
  loc_004AA94A:   var_D0.UnkVCall_00000040h
  loc_004AA94F:   var_BC = var_D0.UnkVCall_00000040h
  loc_004AA9D9:   var_BC = var_D0.UnkVCall_00000044h
  loc_004AAA4C: Else
  loc_004AAA83:   var_2C = 0.UnkVCall_0000004Ch
  loc_004AAA88:   var_BC = var_2C
  loc_004AAAC7:   var_C0 = var_2C
  loc_004AAACD:   var_7C = "ID_Rodada"
  loc_004AAB1C:   var_C4 = LoadProp
  loc_004AAB5B:   var_C8 = var_30
  loc_004AAB66:   var_8C = Me
  loc_004AABB9:   var_CC = GetPropHsz
  loc_004AACC4: End If
  loc_004AACC4: GoTo loc_004AAEC6
  loc_004AACC9: ' Referenced from: 004AA5BE
  loc_004AACD8: var_28 = "sp_InterrompeRodada"
  loc_004AAD25: If Proc_16_0_4D89D0("qryBINGO") <> 3 Then
  loc_004AAD2E:   If var_128 = 4 Then GoTo loc_004AAEA6
  loc_004AAD3B:   If var_128 = 5 Then GoTo loc_004AAEB7
  loc_004AAD41:   GoTo loc_004AAEC6
  loc_004AAD4B: Else
  loc_004AAD52:   var_8014 = Err
  loc_004AADA1:   var_8018 = Err
  loc_004AADB2:   var_BC = Err
  loc_004AADCE:   var_B8 = Err.Number
  loc_004AADD3:   var_C0 = var_B8
  loc_004AAE35:   Err = var_B8
  loc_004AAE3A:   var_C8 = Err
  loc_004AAEA4:   GoTo loc_004AAEC6
  loc_004AAEAF:   var_801C = Resume(-2)
  loc_004AAEB5:   GoTo loc_004AAEC6
  loc_004AAEC0:   var_8020 = Resume(-1)
  loc_004AAEC6: End If
  loc_004AAEC6: ' Referenced from: 004AAEA4
  loc_004AAEC6: ' Referenced from: 004AAEB5
  loc_004AAEC6: Exit Sub
  loc_004AAED1: GoTo loc_004AAF19
  loc_004AAF18: Exit Sub
  loc_004AAF19: ' Referenced from: 004AAED1
End Sub

Private Sub Proc_11_13_4AAF50
  Dim var_2C As Variant
  Dim var_34 As 0
  Dim var_C4 As Me
  Dim var_30 As Err
  Dim var_BC As Err
  loc_004AAF9E: On Error GoTo loc_004AB6A9
  loc_004AAFC1: If global_004DC138(112)(0) Then
  loc_004AAFD3:   var_8008 = CreateObject(global_0041C3E0)
  loc_004AAFDE:   Set var_2C = CreateObject(global_0041C3E0)
  loc_004AAFEF:   Set global_004DC138(112) = var_2C
  loc_004AB016:   Set var_D0 = CreateObject(global_0041C3E0)
  loc_004AB05A:   var_7C = var_F4
  loc_004AB0A1:   var_BC = var_D0.UnkVCall_00000028h
  loc_004AB0F5:   var_D0.UnkVCall_00000050h
  loc_004AB0FA:   var_BC = var_D0.UnkVCall_00000050h
  loc_004AB151:   var_D0.UnkVCall_00000030h
  loc_004AB156:   var_BC = var_D0.UnkVCall_00000030h
  loc_004AB1AC:   var_30 = var_D0.UnkVCall_0000004Ch
  loc_004AB1B1:   var_C0 = var_30
  loc_004AB1FB:   var_7C = Me
  loc_004AB24C:   var_D0.UnkVCall_00000048h
  loc_004AB251:   var_BC = var_D0.UnkVCall_00000048h
  loc_004AB290:   var_F0 = var_2C
  loc_004AB2BE:   var_34.var_34 = Forms
  loc_004AB2C3:   var_C8 = var_30
  loc_004AB32A:   var_D0.UnkVCall_00000040h
  loc_004AB32F:   var_BC = var_D0.UnkVCall_00000040h
  loc_004AB3B9:   var_BC = var_D0.UnkVCall_00000044h
  loc_004AB42C: Else
  loc_004AB463:   var_2C = 0.UnkVCall_0000004Ch
  loc_004AB468:   var_BC = var_2C
  loc_004AB4A7:   var_C0 = var_2C
  loc_004AB4AD:   var_7C = "ID_Rodada"
  loc_004AB4FC:   var_C4 = LoadProp
  loc_004AB53B:   var_C8 = var_30
  loc_004AB546:   var_8C = Me
  loc_004AB599:   var_CC = GetPropHsz
  loc_004AB6A4: End If
  loc_004AB6A4: GoTo loc_004AB8A6
  loc_004AB6A9: ' Referenced from: 004AAF9E
  loc_004AB6B8: var_28 = "sp_RestartaVendaRodada"
  loc_004AB705: If Proc_16_0_4D89D0("qryBINGO") <> 3 Then
  loc_004AB70E:   If var_128 = 4 Then GoTo loc_004AB886
  loc_004AB71B:   If var_128 = 5 Then GoTo loc_004AB897
  loc_004AB721:   GoTo loc_004AB8A6
  loc_004AB72B: Else
  loc_004AB732:   var_8014 = Err
  loc_004AB781:   var_8018 = Err
  loc_004AB792:   var_BC = Err
  loc_004AB7AE:   var_B8 = Err.Number
  loc_004AB7B3:   var_C0 = var_B8
  loc_004AB815:   Err = var_B8
  loc_004AB81A:   var_C8 = Err
  loc_004AB884:   GoTo loc_004AB8A6
  loc_004AB88F:   var_801C = Resume(-2)
  loc_004AB895:   GoTo loc_004AB8A6
  loc_004AB8A0:   var_8020 = Resume(-1)
  loc_004AB8A6: End If
  loc_004AB8A6: ' Referenced from: 004AB884
  loc_004AB8A6: ' Referenced from: 004AB895
  loc_004AB8A6: Exit Sub
  loc_004AB8B1: GoTo loc_004AB8F9
  loc_004AB8F8: Exit Sub
  loc_004AB8F9: ' Referenced from: 004AB8B1
End Sub

Private Sub Proc_11_14_4AB930
  Dim var_2C As Variant
  Dim var_34 As 0
  Dim var_C4 As Me
  Dim var_30 As Err
  Dim var_BC As Err
  loc_004AB97E: On Error GoTo loc_004AC089
  loc_004AB9A1: If global_004DC138(116)(0) Then
  loc_004AB9B3:   var_8008 = CreateObject(global_0041C3E0)
  loc_004AB9BE:   Set var_2C = CreateObject(global_0041C3E0)
  loc_004AB9CF:   Set global_004DC138(116) = var_2C
  loc_004AB9F6:   Set var_D0 = CreateObject(global_0041C3E0)
  loc_004ABA3A:   var_7C = var_F4
  loc_004ABA81:   var_BC = var_D0.UnkVCall_00000028h
  loc_004ABAD5:   var_D0.UnkVCall_00000050h
  loc_004ABADA:   var_BC = var_D0.UnkVCall_00000050h
  loc_004ABB31:   var_D0.UnkVCall_00000030h
  loc_004ABB36:   var_BC = var_D0.UnkVCall_00000030h
  loc_004ABB8C:   var_30 = var_D0.UnkVCall_0000004Ch
  loc_004ABB91:   var_C0 = var_30
  loc_004ABBDB:   var_7C = Me
  loc_004ABC2C:   var_D0.UnkVCall_00000048h
  loc_004ABC31:   var_BC = var_D0.UnkVCall_00000048h
  loc_004ABC70:   var_F0 = var_2C
  loc_004ABC9E:   var_34.var_34 = Forms
  loc_004ABCA3:   var_C8 = var_30
  loc_004ABD0A:   var_D0.UnkVCall_00000040h
  loc_004ABD0F:   var_BC = var_D0.UnkVCall_00000040h
  loc_004ABD99:   var_BC = var_D0.UnkVCall_00000044h
  loc_004ABE0C: Else
  loc_004ABE43:   var_2C = 0.UnkVCall_0000004Ch
  loc_004ABE48:   var_BC = var_2C
  loc_004ABE87:   var_C0 = var_2C
  loc_004ABE8D:   var_7C = "ID_Rodada"
  loc_004ABEDC:   var_C4 = LoadProp
  loc_004ABF1B:   var_C8 = var_30
  loc_004ABF26:   var_8C = Me
  loc_004ABF79:   var_CC = GetPropHsz
  loc_004AC084: End If
  loc_004AC084: GoTo loc_004AC286
  loc_004AC089: ' Referenced from: 004AB97E
  loc_004AC098: var_28 = "sp_AtuTempoRodada"
  loc_004AC0E5: If Proc_16_0_4D89D0("qryBINGO") <> 3 Then
  loc_004AC0EE:   If var_128 = 4 Then GoTo loc_004AC266
  loc_004AC0FB:   If var_128 = 5 Then GoTo loc_004AC277
  loc_004AC101:   GoTo loc_004AC286
  loc_004AC10B: Else
  loc_004AC112:   var_8014 = Err
  loc_004AC161:   var_8018 = Err
  loc_004AC172:   var_BC = Err
  loc_004AC18E:   var_B8 = Err.Number
  loc_004AC193:   var_C0 = var_B8
  loc_004AC1F5:   Err = var_B8
  loc_004AC1FA:   var_C8 = Err
  loc_004AC264:   GoTo loc_004AC286
  loc_004AC26F:   var_801C = Resume(-2)
  loc_004AC275:   GoTo loc_004AC286
  loc_004AC280:   var_8020 = Resume(-1)
  loc_004AC286: End If
  loc_004AC286: ' Referenced from: 004AC264
  loc_004AC286: ' Referenced from: 004AC275
  loc_004AC286: Exit Sub
  loc_004AC291: GoTo loc_004AC2D9
  loc_004AC2D8: Exit Sub
  loc_004AC2D9: ' Referenced from: 004AC291
End Sub

Private Sub Proc_11_15_4AC310(arg_C, arg_10) '4AC310
  Dim var_BC As Err
  loc_004AC35E: On Error GoTo loc_004AC9AA
  loc_004AC381: If global_004DC138(124)(0) Then
  loc_004AC393:   var_8008 = CreateObject(global_0041C3E0)
  loc_004AC3AF:   Set global_004DC138(120) = CreateObject(global_0041C3E0)
  loc_004AC3D6:   Set var_CC = CreateObject(global_0041C3E0)
  loc_004AC41A:   var_7C = var_EC
  loc_004AC461:   var_BC = var_CC.UnkVCall_00000028h
  loc_004AC4B5:   var_CC.UnkVCall_00000050h
  loc_004AC4BA:   var_BC = var_CC.UnkVCall_00000050h
  loc_004AC507:   var_8010 = "Select Top 1 ID_Rodada, Cd_Rodada, Dt_IniRodada, TipoRodada, " & " StatusRodada, Vl_Linha, Vl_Bingo, Tempo_Ini_Rodada, Tempo_Fim_Venda "
  loc_004AC529:   var_2C = var_8010 & "From Rodadas Order By ID_Rodada Desc"
  loc_004AC544:   var_BC = var_CC.UnkVCall_00000030h
  loc_004AC5AB:   var_CC.UnkVCall_00000040h
  loc_004AC5B0:   var_BC = var_CC.UnkVCall_00000040h
  loc_004AC60E:   var_8018 = CreateObject(global_0041A6EC)
  loc_004AC62A:   Set global_004DC138(124) = CreateObject(global_0041A6EC)
  loc_004AC651:   Set var_D0 = CreateObject(global_0041A6EC)
  loc_004AC695:   var_7C = var_100
  loc_004AC6DC:   var_BC = var_D0.UnkVCall_0000002Ch
  loc_004AC730:   var_D0.UnkVCall_000000F0h
  loc_004AC738:   var_BC = var_D0.UnkVCall_000000F0h
  loc_004AC78F:   var_D0.UnkVCall_0000004Ch
  loc_004AC794:   var_BC = var_D0.UnkVCall_0000004Ch
  loc_004AC7E8:   var_D0.UnkVCall_0000005Ch
  loc_004AC7ED:   var_BC = var_D0.UnkVCall_0000005Ch
  loc_004AC84C:   var_7C = global_004DC138(120)
  loc_004AC8CB:   var_BC = var_D0.UnkVCall_000000A0h
  loc_004AC922: Else
  loc_004AC940:   global_004DC138(124).UnkVCall_000000A4h
  loc_004AC948:   var_BC = global_004DC138(124).UnkVCall_000000A4h
  loc_004AC98A: End If
  loc_004AC99F: Set var_24 = CreateObject(global_0041A6EC)
  loc_004AC9A5: GoTo loc_004ACBA7
  loc_004AC9AA: ' Referenced from: 004AC35E
  loc_004AC9B9: var_2C = "rsInfoRodadaAtual"
  loc_004ACA06: If Proc_16_0_4D89D0("qryBINGO") <> 3 Then
  loc_004ACA0F:   If var_11C = 4 Then GoTo loc_004ACB87
  loc_004ACA1C:   If var_11C = 5 Then GoTo loc_004ACB98
  loc_004ACA22:   GoTo loc_004ACBA7
  loc_004ACA2C: Else
  loc_004ACA33:   var_8024 = Err
  loc_004ACA82:   var_8028 = Err
  loc_004ACA93:   var_BC = Err
  loc_004ACAAF:   var_B8 = Err.Number
  loc_004ACAB4:   var_C0 = var_B8
  loc_004ACB16:   Err = var_B8
  loc_004ACB1B:   var_C8 = Err
  loc_004ACB85:   GoTo loc_004ACBA7
  loc_004ACB90:   var_802C = Resume(-2)
  loc_004ACB96:   GoTo loc_004ACBA7
  loc_004ACBA1:   var_8030 = Resume(-1)
  loc_004ACBA7: End If
  loc_004ACBA7: ' Referenced from: 004ACB85
  loc_004ACBA7: ' Referenced from: 004ACB96
  loc_004ACBA7: Exit Sub
  loc_004ACBB2: GoTo loc_004ACC09
  loc_004ACBBC: If (0 And 4) Then
  loc_004ACBC7: End If
  loc_004ACC08: Exit Sub
  loc_004ACC09: ' Referenced from: 004ACBB2
End Sub

Private Sub Proc_11_16_4ACC40(arg_C, arg_10) '4ACC40
  Dim var_D4 As Connection
  Dim var_24 As Variant
  Dim var_D8 As Variant
  Dim var_C4 As Me
  Dim var_C0 As Variant
  Dim var_34 As Err
  Dim var_30 As Err
  Dim var_C8 As Me
  loc_004ACC8E: On Error GoTo loc_004ADA85
  loc_004ACC9B: global_004DC27C = &HFFFFFF
  loc_004ACCEA: Set var_D4 = var_F4
  loc_004ACCF7: var_8008 = Proc_5_0_485DD0(1, 0, 0)
  loc_004ACD17: Connection.Provider = "SQLOLEDB"
  loc_004ACD1F: var_C0 = var_D4
  loc_004ACD7B: Connection.ConnectionString = global_004DC0AC
  loc_004ACD80: var_C0 = var_D4
  loc_004ACDE8: var_C0 = Connection.Open global_00418F58, global_00418F58, global_00418F58, -1
  loc_004ACE49: var_C0 = Connection.State
  loc_004ACE8F: If var_BC = 0 Then
  loc_004ACE9C:   Beep
  loc_004ACF1A:   MsgBox("Falha ao tentar acesso aos dados.", 64, "Sorteio Randômico", 10, 10)
  loc_004ACF42:   End
  loc_004ACF48: End If
  loc_004ACF6A: global_004DC284 = Proc_11_2_4A1DE0(0, fs:[00000000h], )
  loc_004ACF7C: var_8014 = CreateObject(global_0041A6EC)
  loc_004ACF87: Set var_24 = CreateObject(global_0041A6EC)
  loc_004ACF9F: Set var_D8 = var_24
  loc_004ACFE3: var_7C = var_108
  loc_004AD025: Connection.CommandTimeout = 9
  loc_004AD02A: var_C0 = var_D8
  loc_004AD07E: 2 = Connection.ScaleLeft
  loc_004AD086: var_C0 = var_D8
  loc_004AD0DD: var_D8.UnkVCall_0000004Ch
  loc_004AD0E2: var_C0 = var_D8.UnkVCall_0000004Ch
  loc_004AD136: var_D8.UnkVCall_0000005Ch
  loc_004AD13B: var_C0 = var_D8.UnkVCall_0000005Ch
  loc_004AD192: "Select * From CadFranquia Where Fl_Ativo =-1 Order By Cd_Franquia" = Connection.Left
  loc_004AD197: var_C0 = var_D8
  loc_004AD271: var_C0 = Connection.MousePointer
  loc_004AD2DD: var_B8 = Connection.Caption
  loc_004AD2E2: var_C0 = var_B8
  loc_004AD324: If var_B8 Then
  loc_004AD331:   Beep
  loc_004AD3AF:   MsgBox("Parâmetros da Franquia não encontrados.", 48, "BINGONET", 10, 10)
  loc_004AD3D0:   GoTo loc_004ADA80
  loc_004AD3DA: Else
  loc_004AD3F1:   var_BC = Connection.ForeColor
  loc_004AD3F6:   var_C0 = var_BC
  loc_004AD436:   If var_BC > 1 Then
  loc_004AD48C:     Connection.ScaleHeight = "Fl_Matriz = -1"
  loc_004AD494:     var_C0 = var_24
  loc_004AD4E7:     var_B8 = Connection.Caption
  loc_004AD4EC:     var_C0 = var_B8
  loc_004AD52E:     If var_B8 Then
  loc_004AD53B:       Beep
  loc_004AD5A1:       var_44 = "Parâmetros da Franqueadora não encontrados."
  loc_004AD5B9:       MsgBox(var_44, 48, "BINGONET", 10, 10)
  loc_004AD5DF:     Else
  loc_004AD5DF:     End If
  loc_004AD5F3:     Connection.Caption = var_30
  loc_004AD5F8:     var_C0 = var_24
  loc_004AD63A:     var_7C = "Cd_Franquia"
  loc_004AD684:     Connection.var_84 = Forms
  loc_004AD689:     var_C8 = var_30
  loc_004AD6C8:     var_CC = var_34
  loc_004AD6E6:     var_D0 = SaveProp
  loc_004AD780:     var_8020 = Proc_11_17_4ADD10(var_44, CLng(var_44))
  loc_004AD7B5:     var_8028 = Proc_8_0_489B40(var_44, "0107")
  loc_004AD7D6:   End If
  loc_004AD7EE:   var_C0 = Connection.Width
  loc_004AD843:   Set var_24 = Recordset()
  loc_004AD858:   var_2C = "SORTEIO"
  loc_004AD874:   var_802C = Proc_3_2_483880("BINGO")
  loc_004AD8CA:   var_C0 = var_144
  loc_004AD927:   var_C4 = Global.Load var_148
  loc_004AD9AA:   var_C0 = var_150
  loc_004ADA41:   var_C4 = frmSorteioRandomico.Show 10, var_80
  loc_004ADA80: End If
  loc_004ADA80: GoTo loc_004ADC82
  loc_004ADA85: ' Referenced from: 004ACC8E
  loc_004ADA94: var_2C = "Main"
  loc_004ADAE1: If Proc_16_0_4D89D0("basSORTEIO") <> 3 Then
  loc_004ADAEA:   If var_158 = 4 Then GoTo loc_004ADC62
  loc_004ADAF7:   If var_158 = 5 Then GoTo loc_004ADC73
  loc_004ADAFD:   GoTo loc_004ADC82
  loc_004ADB07: Else
  loc_004ADB0E:   var_8048 = Err
  loc_004ADB5D:   var_804C = Err
  loc_004ADB6E:   var_C0 = Err
  loc_004ADB8A:   var_BC = Err.Number
  loc_004ADB8F:   var_C4 = var_BC
  loc_004ADBF1:   Err = var_BC
  loc_004ADBF6:   var_CC = Err
  loc_004ADC60:   GoTo loc_004ADC82
  loc_004ADC6B:   var_8050 = Resume(-2)
  loc_004ADC71:   GoTo loc_004ADC82
  loc_004ADC7C:   var_8054 = Resume(-1)
  loc_004ADC82: End If
  loc_004ADC82: ' Referenced from: 004ADC60
  loc_004ADC82: ' Referenced from: 004ADC71
  loc_004ADC82: Exit Sub
  loc_004ADC8E: GoTo loc_004ADCD2
  loc_004ADCD1: Exit Sub
  loc_004ADCD2: ' Referenced from: 004ADC8E
End Sub

Private Sub Proc_11_17_4ADD10(arg_C, arg_10) '4ADD10
  Dim var_C8 As Err
  loc_004ADD5E: On Error GoTo loc_004ADDDD
  loc_004ADDBF: var_30 = Format(arg_C, String(arg_10, global_0041CCE8))
  loc_004ADDD8: GoTo loc_004ADFDA
  loc_004ADDDD: ' Referenced from: 004ADD5E
  loc_004ADDEC: var_38 = "StrZero"
  loc_004ADE39: If Proc_16_0_4D89D0("Rotinas") <> 3 Then
  loc_004ADE42:   If var_F0 = 4 Then GoTo loc_004ADFBA
  loc_004ADE4F:   If var_F0 = 5 Then GoTo loc_004ADFCB
  loc_004ADE55:   GoTo loc_004ADFDA
  loc_004ADE5F: Else
  loc_004ADE66:   var_8008 = Err
  loc_004ADEB5:   var_800C = Err
  loc_004ADEC6:   var_C8 = Err
  loc_004ADEE2:   var_C4 = Err.Number
  loc_004ADEE7:   var_CC = var_C4
  loc_004ADF49:   Err = var_C4
  loc_004ADF4E:   var_D4 = Err
  loc_004ADFB8:   GoTo loc_004ADFDA
  loc_004ADFC3:   var_8010 = Resume(-2)
  loc_004ADFC9:   GoTo loc_004ADFDA
  loc_004ADFD4:   var_8014 = Resume(-1)
  loc_004ADFDA: End If
  loc_004ADFDA: ' Referenced from: 004ADFB8
  loc_004ADFDA: ' Referenced from: 004ADFC9
  loc_004ADFDA: Exit Sub
  loc_004ADFE5: GoTo loc_004AE03C
  loc_004ADFEF: If (0 And 4) Then
  loc_004ADFFA: End If
  loc_004AE03B: Exit Sub
  loc_004AE03C: ' Referenced from: 004ADFE5
End Sub

Private Sub Proc_11_18_4AE070(arg_C) '4AE070
  Dim var_FC As Err
  loc_004AE0BB: var_48 = Me
  loc_004AE0C7: var_40 = arg_C
  loc_004AE0D6: On Error GoTo loc_004AE6BF
  loc_004AE0E9: If arg_1C Then
  loc_004AE11D:   var_110 = Len(var_48)
  loc_004AE133:   GoTo loc_004AE14A
  loc_004AE139:   var_44 = var_44 + var_10C
  loc_004AE146:   var_44 = var_44+var_10C
  loc_004AE14A:   ' Referenced from: 004AE133
  loc_004AE155:   If var_44 <= var_110 Then
  loc_004AE197:     var_80 = Mid(var_48, var_44, 2)
  loc_004AE1D1:     var_A0 = CDec("&h" + var_80)
  loc_004AE1D7:     var_FC = var_A0
  loc_004AE248:     var_28 = var_28 & CStr(Chr(CLng(var_A0)))
  loc_004AE28D:     GoTo loc_004AE135
  loc_004AE292:   End If
  loc_004AE29F:   var_48 = var_28
  loc_004AE2A5: End If
  loc_004AE2DD: If IsMissing(var_40) Then
  loc_004AE303:   var_40 = "CCLSW"
  loc_004AE309: End If
  loc_004AE322: var_118 = Len(var_48)
  loc_004AE338: GoTo loc_004AE34F
  loc_004AE33E: var_2C = var_2C + var_114
  loc_004AE34B: var_2C = var_2C+var_114
  loc_004AE34F: ' Referenced from: 004AE338
  loc_004AE35A: If var_2C <= var_118 Then
  loc_004AE3E8:   var_8034 = Asc(Mid$(CStr(var_40), vbNull, 1))
  loc_004AE429:   var_24 = var_24 + Chr(Asc(Mid$(var_48, var_2C, 1)) xor eax)
  loc_004AE472:   var_B8 = var_4C
  loc_004AE4A4:   If (var_4C = Len(var_40)) Then
  loc_004AE4B5:   Else
  loc_004AE4CA:     var_4C = var_4C(1)
  loc_004AE4CE:   End If
  loc_004AE4D5:   GoTo loc_004AE33A
  loc_004AE4DA: End If
  loc_004AE4E7: If arg_20 Then
  loc_004AE51B:   var_120 = Len(var_24)
  loc_004AE531:   GoTo loc_004AE548
  loc_004AE537:   var_44 = var_44 + var_11C
  loc_004AE544:   var_44 = var_44+var_11C
  loc_004AE548:   ' Referenced from: 004AE531
  loc_004AE553:   If var_44 <= var_120 Then
  loc_004AE595:     var_80 = Mid(var_24, var_44, 1)
  loc_004AE5AA:     var_804C = Asc(CStr(var_80))
  loc_004AE5B0:     var_88 = var_804C
  loc_004AE63C:     var_28 = 10 & Proc_11_20_4AF690(CStr(Hex(var_804C)), 2)
  loc_004AE68F:     GoTo loc_004AE533
  loc_004AE694:   End If
  loc_004AE6A1:   var_24 = var_28
  loc_004AE6A7: End If
  loc_004AE6B4: var_30 = var_24
  loc_004AE6BA: GoTo loc_004AE8D4
  loc_004AE6BF: ' Referenced from: 004AE0D6
  loc_004AE6CE: var_54 = "CRIPTO"
  loc_004AE71B: If Proc_16_0_4D89D0("Rotinas") <> 3 Then
  loc_004AE724:   If var_140 = 4 Then GoTo loc_004AE8B4
  loc_004AE731:   If var_140 = 5 Then GoTo loc_004AE8C5
  loc_004AE737:   GoTo loc_004AE8D4
  loc_004AE741: Else
  loc_004AE748:   var_8060 = Err
  loc_004AE7A3:   var_8064 = Err
  loc_004AE7B4:   var_FC = Err
  loc_004AE7D0:   var_F8 = Err.Number
  loc_004AE7D5:   var_100 = var_F8
  loc_004AE83D:   Err = var_F8
  loc_004AE842:   var_108 = Err
  loc_004AE8B2:   GoTo loc_004AE8D4
  loc_004AE8BD:   var_8068 = Resume(-2)
  loc_004AE8C3:   GoTo loc_004AE8D4
  loc_004AE8CE:   var_806C = Resume(-1)
  loc_004AE8D4: End If
  loc_004AE8D4: ' Referenced from: 004AE8B2
  loc_004AE8D4: ' Referenced from: 004AE8C3
  loc_004AE8D4: Exit Sub
  loc_004AE8DF: GoTo loc_004AE947
  loc_004AE8E9: If (0 And 4) Then
  loc_004AE8F4: End If
  loc_004AE946: Exit Sub
  loc_004AE947: ' Referenced from: 004AE8DF
End Sub

Private Sub Proc_11_19_4AE990
  Dim var_128 As Err
  loc_004AE9DE: On Error GoTo loc_004AF3AE
  loc_004AEA16: var_13C = UBound(Me)
  loc_004AEA3C: var_30 = LBound(1)
  loc_004AEA40: GoTo loc_004AEA57
  loc_004AEA46: var_30 = var_30 + var_138
  loc_004AEA53: var_30 = var_30+var_138
  loc_004AEA57: ' Referenced from: 004AEA40
  loc_004AEA62: If var_30 <= var_13C Then
  loc_004AEA83:   If Me Then
  loc_004AEA8C:     If var_38 = 1 Then
  loc_004AEA98:       var_128 = (var_30 - Me(20))
  loc_004AEAAA:       If var_128 < 0 Then
  loc_004AEAB8:       Else
  loc_004AEABE:         var_15C = Err.Raise
  loc_004AEAC4:       End If
  loc_004AEACD:       var_160 = var_128
  loc_004AEAD5:     Else
  loc_004AEAD5:     End If
  loc_004AEADB:     var_160 = Err.Raise
  loc_004AEAE1:   End If
  loc_004AEAE7:   var_38(12) = Me(12) + var_160
  loc_004AEB25:   var_140 = VarType(Me(12)+var_160)
  loc_004AEB45:   If var_140 = CInt(8) Then
  loc_004AEB58:     If Me Then
  loc_004AEB63:       If Me = 1 Then
  loc_004AEB71:         var_128 = (var_30 - edx+00000014h)
  loc_004AEB85:         If var_128 < 0 Then
  loc_004AEB93:         Else
  loc_004AEB99:           var_164 = Err.Raise
  loc_004AEB9F:         End If
  loc_004AEBA8:         var_168 = var_128
  loc_004AEBB0:       Else
  loc_004AEBB0:       End If
  loc_004AEBB6:       var_168 = Err.Raise
  loc_004AEBBC:     End If
  loc_004AEBD8:     edx+0000000Ch = edx+0000000Ch + var_168
  loc_004AEC08:     If (Len(edx+0000000Ch+var_168) > 0) Then
  loc_004AEC1B:       If Me Then
  loc_004AEC26:         If Me = 1 Then
  loc_004AEC34:           var_128 = (var_30 - edx+00000014h)
  loc_004AEC48:           If var_128 < 0 Then
  loc_004AEC56:           Else
  loc_004AEC5C:             var_16C = Err.Raise
  loc_004AEC62:           End If
  loc_004AEC6B:           var_170 = var_128
  loc_004AEC73:         Else
  loc_004AEC73:         End If
  loc_004AEC79:         var_170 = Err.Raise
  loc_004AEC7F:       End If
  loc_004AECB2:       eax+0000000Ch = eax+0000000Ch + var_170
  loc_004AED04:       var_34 = var_34 & ",'" & Replace(CStr(eax+0000000Ch+var_170), "'", "''", 1, -1, 1) & "'"
  loc_004AED27:     Else
  loc_004AED42:       var_34 = var_34 & ",Null"
  loc_004AED48:     End If
  loc_004AED4D:   Else
  loc_004AED66:     If var_140 = CInt(7) Then
  loc_004AED90:       var_60 = "HH:MM:SS"
  loc_004AEDAA:       If Me Then
  loc_004AEDB3:         If var_38 = 1 Then
  loc_004AEDBF:           var_128 = (var_30 - Me(20))
  loc_004AEDD1:           If var_128 < 0 Then
  loc_004AEDDF:           Else
  loc_004AEDE5:             var_174 = Err.Raise
  loc_004AEDEB:           End If
  loc_004AEDF4:           var_178 = var_128
  loc_004AEDFC:         Else
  loc_004AEDFC:         End If
  loc_004AEE02:         var_178 = Err.Raise
  loc_004AEE08:       End If
  loc_004AEE16:       var_38(12) = Me(12) + var_178
  loc_004AEE46:       var_28 = Format(Me(12)+var_178, var_60)
  loc_004AEE75:       var_78 = var_34 & ",'"
  loc_004AEE9C:       var_60 = "yyyy-mm-dd"
  loc_004AEEB6:       If Me Then
  loc_004AEEBF:         If var_38 = 1 Then
  loc_004AEECB:           var_128 = (var_30 - Me(20))
  loc_004AEEDD:           If var_128 < 0 Then
  loc_004AEEEB:           Else
  loc_004AEEF1:             var_17C = Err.Raise
  loc_004AEEF7:           End If
  loc_004AEF00:           var_180 = var_128
  loc_004AEF08:         Else
  loc_004AEF08:         End If
  loc_004AEF0E:         var_180 = Err.Raise
  loc_004AEF14:       End If
  loc_004AEF22:       var_38(12) = Me(12) + var_180
  loc_004AEF91:       var_807C = (var_28 = "00:00:00")
  loc_004AEF9F:       var_F8 = var_807C
  loc_004AF031:       var_34 = var_78 & Format(Me(12)+var_180, var_60) & IIf(var_807C, global_0041961C & var_28, global_00418F58) & "'"
  loc_004AF084:     Else
  loc_004AF09D:       If var_140 <> CInt(6) Then
  loc_004AF0B1:         If var_140 <> CInt(4) Then
  loc_004AF0C5:           If var_140 <> CInt(5) Then
  loc_004AF0D9:             If var_140 <> CInt(14) Then GoTo loc_004AF20A
  loc_004AF0DF:           End If
  loc_004AF0DF:         End If
  loc_004AF0DF:       End If
  loc_004AF0EC:       If Me Then
  loc_004AF0F7:         If Me = 1 Then
  loc_004AF105:           var_128 = (var_30 - edx+00000014h)
  loc_004AF119:           If var_128 < 0 Then
  loc_004AF127:           Else
  loc_004AF12D:             var_184 = Err.Raise
  loc_004AF133:           End If
  loc_004AF13C:           var_188 = var_128
  loc_004AF144:         Else
  loc_004AF144:         End If
  loc_004AF14A:         var_188 = Err.Raise
  loc_004AF150:       End If
  loc_004AF188:       eax+0000000Ch = eax+0000000Ch + var_188
  loc_004AF1D9:       var_80B0 = var_34 & global_004193C8 & Replace(global_00418F58 & CStr(CCur(eax+0000000Ch+var_188)), global_004193C8, ".", 1, -1, 1)
  loc_004AF205:       GoTo loc_004AF323
  loc_004AF223:       If var_140 = CInt(1) Then
  loc_004AF240:         var_34 = var_80B0 & ",Null"
  loc_004AF24B:       Else
  loc_004AF261:         var_58 = var_34 & global_004193C8
  loc_004AF271:         If Me Then
  loc_004AF27C:           If Me = 1 Then
  loc_004AF28A:             var_128 = (var_30 - eax+00000014h)
  loc_004AF29E:             If var_128 < 0 Then
  loc_004AF2AC:             Else
  loc_004AF2B2:               var_18C = Err.Raise
  loc_004AF2B8:             End If
  loc_004AF2C1:             var_190 = var_128
  loc_004AF2C9:           Else
  loc_004AF2C9:           End If
  loc_004AF2CF:           var_190 = Err.Raise
  loc_004AF2D5:         End If
  loc_004AF2E1:         ecx+0000000Ch = ecx+0000000Ch + var_190
  loc_004AF30A:         var_34 = var_58 & ecx+0000000Ch+var_190
  loc_004AF323:       End If
  loc_004AF323:     End If
  loc_004AF323:   End If
  loc_004AF32A:   GoTo loc_004AEA42
  loc_004AF32F: End If
  loc_004AF3A3: var_24 = Mid(var_34, 2, 10)
  loc_004AF3A9: GoTo loc_004AF5B7
  loc_004AF3AE: ' Referenced from: 004AE9DE
  loc_004AF3BD: var_40 = "fSQL"
  loc_004AF40A: If Proc_16_0_4D89D0("Rotinas") <> 3 Then
  loc_004AF413:   If var_194 = 4 Then GoTo loc_004AF597
  loc_004AF420:   If var_194 = 5 Then GoTo loc_004AF5A8
  loc_004AF426:   GoTo loc_004AF5B7
  loc_004AF430: Else
  loc_004AF437:   var_80D4 = Err
  loc_004AF48C:   var_80D8 = Err
  loc_004AF49D:   var_128 = Err
  loc_004AF4B9:   var_124 = Err.Number
  loc_004AF4BE:   var_12C = var_124
  loc_004AF523:   Err = var_124
  loc_004AF528:   var_134 = Err
  loc_004AF595:   GoTo loc_004AF5B7
  loc_004AF5A0:   var_80DC = Resume(-2)
  loc_004AF5A6:   GoTo loc_004AF5B7
  loc_004AF5B1:   var_80E0 = Resume(-1)
  loc_004AF5B7: End If
  loc_004AF5B7: ' Referenced from: 004AF595
  loc_004AF5B7: ' Referenced from: 004AF5A6
  loc_004AF5B7: Exit Sub
  loc_004AF5C2: GoTo loc_004AF654
  loc_004AF5CF: If (0 And 4) Then
  loc_004AF5DA: End If
  loc_004AF653: Exit Sub
  loc_004AF654: ' Referenced from: 004AF5C2
End Sub

Private Sub Proc_11_20_4AF690(arg_C, arg_10) '4AF690
  Dim var_EC As Err
  loc_004AF6DE: On Error GoTo loc_004AF98C
  loc_004AF6FA: If IsMissing(arg_10) Then
  loc_004AF720:   arg_10 = 0
  loc_004AF726: End If
  loc_004AF748: If CBool(arg_10) Then
  loc_004AF79D:   var_DC = global_0041CCE8
  loc_004AF7C9:   var_CC = arg_C
  loc_004AF83A:   var_24 = Trim(var_AC) & String(CLng(arg_C - Len(Trim(var_BC))), var_DC)
  loc_004AF86D: Else
  loc_004AF8C1:   var_BC = arg_C
  loc_004AF959:   var_24 = String(CLng(arg_C - Len(Trim(var_AC))), global_0041CCE8) & Trim(var_DC)
  loc_004AF987: End If
  loc_004AF987: GoTo loc_004AFB89
  loc_004AF98C: ' Referenced from: 004AF6DE
  loc_004AF99B: var_2C = "padZero"
  loc_004AF9E8: If Proc_16_0_4D89D0("Rotinas") <> 3 Then
  loc_004AF9F1:   If var_114 = 4 Then GoTo loc_004AFB69
  loc_004AF9FE:   If var_114 = 5 Then GoTo loc_004AFB7A
  loc_004AFA04:   GoTo loc_004AFB89
  loc_004AFA0E: Else
  loc_004AFA15:   var_8020 = Err
  loc_004AFA64:   var_8024 = Err
  loc_004AFA75:   var_EC = Err
  loc_004AFA91:   var_E8 = Err.Number
  loc_004AFA96:   var_F0 = var_E8
  loc_004AFAF8:   Err = var_E8
  loc_004AFAFD:   var_F8 = Err
  loc_004AFB67:   GoTo loc_004AFB89
  loc_004AFB72:   var_8028 = Resume(-2)
  loc_004AFB78:   GoTo loc_004AFB89
  loc_004AFB83:   var_802C = Resume(-1)
  loc_004AFB89: End If
  loc_004AFB89: ' Referenced from: 004AFB67
  loc_004AFB89: ' Referenced from: 004AFB78
  loc_004AFB89: Exit Sub
  loc_004AFB94: GoTo loc_004AFC00
  loc_004AFB9E: If (0 And 4) Then
  loc_004AFBA9: End If
  loc_004AFBFF: Exit Sub
  loc_004AFC00: ' Referenced from: 004AFB94
End Sub
