
Private Sub Proc_5_0_485DD0
  Dim global_004DC0D4 As CreateObject(global_0041BBF4)
  Dim var_F4 As Err
  loc_00485E1E: On Error GoTo loc_00486C03
  loc_00485E30: var_8004 = CreateObject(global_0041BBF4)
  loc_00485E3C: Set global_004DC0D4 = CreateObject(global_0041BBF4)
  loc_00485EAC: If (Trim(global_004DC0C4) = global_00418F58) Then
  loc_00485EBF:   global_004DC0C4 = "LOTO"
  loc_00485EC5: End If
  loc_0048602C: SaveSetting(global_004DC0C4, "Email", "FromName", GetSetting(global_004DC0C4, "EMail", "FromName", "LotoGames"))
  loc_00486051: SaveSetting(global_004DC0C4, "Email", "FromAddress", GetSetting(global_004DC0C4, "EMail", "FromAddress", "suporte@lotogames.com.br"))
  loc_00486075: SaveSetting(global_004DC0C4, "Email", "RemoteHost", GetSetting(global_004DC0C4, "EMail", "RemoteHost", "192.168.0.1"))
  loc_00486150: global_004DC0BC = GetSetting(global_004DC0C4, "Conexao", "Password", global_00418F58)
  loc_00486164: var_8020 = Len(GetSetting(global_004DC0C4, "Conexao", "User", global_00418F58))
  loc_0048616C: If var_8020 = 0 Then
  loc_004861D1:   global_004DC0B8 = Proc_11_18_4AE070("sa")
  loc_00486236:   global_004DC0BC = Proc_11_18_4AE070("meta23408651")
  loc_0048625A:   SaveSetting(global_004DC0C4, "Conexao", "User", global_004DC0B8)
  loc_0048627F:   SaveSetting(global_004DC0C4, "Conexao", "Password", global_004DC0BC)
  loc_00486285: End If
  loc_00486300: var_8030 = Len(GetSetting(global_004DC0C4, "Conexao", "Nm_Server", global_00418F58))
  loc_00486308: If var_8030 = 0 Then
  loc_0048631B:   global_004DC0B0 = "sqlBINGO"
  loc_0048633F:   SaveSetting(global_004DC0C4, "Conexao", "Nm_Server", global_004DC0B0)
  loc_00486345: End If
  loc_004863C1: var_8038 = Len(GetSetting(global_004DC0C4, "Conexao", "Nm_Database", global_00418F58))
  loc_004863C9: If var_8038 = 0 Then
  loc_004863DC:   global_004DC0B4 = "dbBINGO"
  loc_00486400:   SaveSetting(global_004DC0C4, "Conexao", "Nm_Database", global_004DC0B4)
  loc_00486406: End If
  loc_00486481: var_8040 = Len(GetSetting(global_004DC0C4, "Conexao", "StrConexao", global_00418F58))
  loc_00486489: If var_8040 = 0 Then
  loc_00486531:   var_805C = "driver={SQL SERVER};server=" & global_004DC0B0 & ";UID=" & global_004DC0B8 & ";PWD=" & global_004DC0BC & ";database=" & global_004DC0B4
  loc_004865A0:   SaveSetting(global_004DC0C4, "Conexao", "StrConexao", var_805C & global_0041B904)
  loc_00486603:   var_2C = "driver={SQL SERVER};server=" & global_004DC0B0 & ";UID="
  loc_00486676:   var_38 = 10 & Proc_11_18_4AE070(global_004DC0B8) & ";PWD="
  loc_00486705:   global_004DC0AC = 10 & Proc_11_18_4AE070(global_004DC0BC) & ";database=" & global_004DC0B4
  loc_0048673B: Else
  loc_004867A9:   var_24 = CInt(InStr(1, Ucase(global_004DC0AC), Ucase(global_004DC0B8), 0))
  loc_004867D1:   If var_24 Then
  loc_004868AC:     var_8090 = Len(global_004DC0B8)
  loc_004868F0:     var_AC = Left(global_004DC0AC, (var_24 + var_8090 + var_8090 - 1)) & Proc_11_18_4AE070(global_004DC0B8) & Mid(global_004DC0AC, var_24+var_8090, 10)
  loc_00486904:     global_004DC0AC = var_AC
  loc_00486936:   End If
  loc_004869A4:   var_24 = CInt(InStr(1, Ucase(global_004DC0AC), Ucase(global_004DC0BC), 0))
  loc_004869CC:   If CInt(InStr(1, Ucase(global_004DC0AC), Ucase(global_004DC0BC), 0)) Then
  loc_00486AA6:     var_80A0 = Len(global_004DC0BC)
  loc_00486AD5:     var_7C = Left(global_004DC0AC, (CInt(InStr(1, Ucase(global_004DC0AC), Ucase(global_004DC0BC), 0)) - 1)) & Proc_11_18_4AE070(global_004DC0BC)
  loc_00486AFE:     global_004DC0AC = var_7C & Mid(global_004DC0AC, var_24+var_80A0, 10)
  loc_00486B30:   End If
  loc_00486B30: End If
  loc_00486B91: global_004DC0B8 = Proc_11_18_4AE070(global_004DC0B8)
  loc_00486BF8: global_004DC0BC = Proc_11_18_4AE070(global_004DC0BC)
  loc_00486BFE: GoTo loc_00486E0C
  loc_00486C03: ' Referenced from: 00485E1E
  loc_00486C12: var_2C = "IniVarConexao"
  loc_00486C5F: If Proc_16_0_4D89D0("basRotinasBingo") <> 3 Then
  loc_00486C68:   If var_11C = 4 Then GoTo loc_00486DEC
  loc_00486C75:   If var_11C = 5 Then GoTo loc_00486DFD
  loc_00486C7B:   GoTo loc_00486E0C
  loc_00486C85: Else
  loc_00486C8C:   var_80B4 = Err
  loc_00486CE1:   var_80B8 = Err
  loc_00486CF2:   var_F4 = Err
  loc_00486D0E:   var_F0 = Err.Number
  loc_00486D13:   var_F8 = var_F0
  loc_00486D78:   Err = var_F0
  loc_00486D7D:   var_100 = Err
  loc_00486DEA:   GoTo loc_00486E0C
  loc_00486DF5:   var_80BC = Resume(-2)
  loc_00486DFB:   GoTo loc_00486E0C
  loc_00486E06:   var_80C0 = Resume(-1)
  loc_00486E0C: End If
  loc_00486E0C: ' Referenced from: 00486DEA
  loc_00486E0C: ' Referenced from: 00486DFB
  loc_00486E0C: Exit Sub
  loc_00486E17: GoTo loc_00486E84
  loc_00486E83: Exit Sub
  loc_00486E84: ' Referenced from: 00486E17
End Sub

Private Sub Proc_5_1_486EA0
  Dim var_BC As Err
  loc_00486EEE: On Error GoTo loc_0048703D
  loc_00486F01: var_CC = Me
  loc_00486F21: If var_CC = CInt(10) Then
  loc_00486F32:   var_24 = "Quina"
  loc_00486F3D: Else
  loc_00486F56:   If var_CC = CInt(11) Then
  loc_00486F67:     var_24 = "Loto"
  loc_00486F72:   Else
  loc_00486F8B:     If var_CC = CInt(254) Then
  loc_00486F9C:       var_24 = "Cancel."
  loc_00486FA7:     Else
  loc_00486FC0:       If var_CC = CInt(1) Then
  loc_00486FD1:         var_24 = "Em Venda"
  loc_00486FD9:       Else
  loc_00486FF2:         If var_CC = CInt(255) Then
  loc_00487003:           var_24 = "Encerrada"
  loc_0048700B:         Else
  loc_00487021:           If var_CC = ecx Then
  loc_00487032:             var_24 = "Proces. Pré-Venda"
  loc_00487038:           End If
  loc_00487038:         End If
  loc_00487038:       End If
  loc_00487038:     End If
  loc_00487038:   End If
  loc_00487038: End If
  loc_00487038: GoTo loc_0048723A
  loc_0048703D: ' Referenced from: 00486EEE
  loc_0048704C: var_2C = "DescJogada"
  loc_00487099: If Proc_16_0_4D89D0("basRotinasBingo") <> 3 Then
  loc_004870A2:   If var_E8 = 4 Then GoTo loc_0048721A
  loc_004870AF:   If var_E8 = 5 Then GoTo loc_0048722B
  loc_004870B5:   GoTo loc_0048723A
  loc_004870BF: Else
  loc_004870C6:   var_8020 = Err
  loc_00487115:   var_8024 = Err
  loc_00487126:   var_BC = Err
  loc_00487142:   var_B8 = Err.Number
  loc_00487147:   var_C0 = var_B8
  loc_004871A9:   Err = var_B8
  loc_004871AE:   var_C8 = Err
  loc_00487218:   GoTo loc_0048723A
  loc_00487223:   var_8028 = Resume(-2)
  loc_00487229:   GoTo loc_0048723A
  loc_00487234:   var_802C = Resume(-1)
  loc_0048723A: End If
  loc_0048723A: ' Referenced from: 00487218
  loc_0048723A: ' Referenced from: 00487229
  loc_0048723A: Exit Sub
  loc_00487245: GoTo loc_0048729C
  loc_0048724F: If (0 And 4) Then
  loc_0048725A: End If
  loc_0048729B: Exit Sub
  loc_0048729C: ' Referenced from: 00487245
End Sub

Private Sub Proc_5_2_4872C0
  Dim var_BC As Err
  loc_0048730E: On Error GoTo loc_004873C4
  loc_0048732C: var_E8 = Me
  loc_00487345: Select Case Me
  loc_0048734C:   Case Else
  loc_0048734C:     GoTo loc_004873BF
  loc_0048734E:   Case 0
  loc_0048735D:     var_24 = "Teste"
  loc_00487363:     GoTo loc_004873BF
  loc_00487365:   Case 1
  loc_00487374:     var_24 = "Especial"
  loc_0048737A:     GoTo loc_004873BF
  loc_0048737C:   Case 2
  loc_0048738B:     var_24 = "Padrão"
  loc_00487391:     GoTo loc_004873BF
  loc_00487393:   Case 3
  loc_004873A2:     var_24 = "Prêmio Garantido"
  loc_004873A8:     GoTo loc_004873BF
  loc_004873AA:   Case 4
  loc_004873B9:     var_24 = "Especial (Prêmio Garantido)"
  loc_004873BF: End Select
  loc_004873BF: ' Referenced from: 0048734C
  loc_004873BF: ' Referenced from: 00487363
  loc_004873BF: ' Referenced from: 0048737A
  loc_004873BF: ' Referenced from: 00487391
  loc_004873BF: ' Referenced from: 004873A8
  loc_004873BF: GoTo loc_004875C1
  loc_004873C4: ' Referenced from: 0048730E
  loc_004873D3: var_2C = "DescTipoRodada"
  loc_00487420: If Proc_16_0_4D89D0("basRotinasBingo") <> 3 Then
  loc_00487429:   If var_EC = 4 Then GoTo loc_004875A1
  loc_00487436:   If var_EC = 5 Then GoTo loc_004875B2
  loc_0048743C:   GoTo loc_004875C1
  loc_00487446: Else
  loc_0048744D:   var_8008 = Err
  loc_0048749C:   var_800C = Err
  loc_004874AD:   var_BC = Err
  loc_004874C9:   var_B8 = Err.Number
  loc_004874CE:   var_C0 = var_B8
  loc_00487530:   Err = var_B8
  loc_00487535:   var_C8 = Err
  loc_0048759F:   GoTo loc_004875C1
  loc_004875AA:   var_8010 = Resume(-2)
  loc_004875B0:   GoTo loc_004875C1
  loc_004875BB:   var_8014 = Resume(-1)
  loc_004875C1: End If
  loc_004875C1: ' Referenced from: 0048759F
  loc_004875C1: ' Referenced from: 004875B0
  loc_004875C1: Exit Sub
  loc_004875CC: GoTo loc_00487623
  loc_004875D6: If (0 And 4) Then
  loc_004875E1: End If
  loc_00487622: Exit Sub
  loc_00487623: ' Referenced from: 004875CC
End Sub

Private Sub Proc_5_3_487650(arg_C, arg_10) '487650
  Dim var_24 As Variant
  Dim var_C8 As Me
  Dim var_38 As Err
  Dim var_34 As Err
  Dim var_C4 As Err
  Dim var_CC As Me
  loc_0048769E: On Error GoTo loc_00487A3E
  loc_004876C2: var_8004 = Proc_11_3_4A25E0(var_88, 1, 0)
  loc_004876CC: Set var_24 = Proc_11_3_4A25E0(var_88, 1, 0)
  loc_004876E9: var_BC = var_24.Caption
  loc_004876EE: var_C4 = var_BC
  loc_00487730: If var_BC Then
  loc_00487744: Else
  loc_00487765:   var_24.Caption = var_34
  loc_0048776A:   var_C4 = var_24
  loc_004877AC:   var_80 = "UsuPausa"
  loc_004877F9:   var_24.var_88 = Forms
  loc_004877FE:   var_CC = var_34
  loc_0048783D:   var_D0 = var_38
  loc_0048785B:   var_D4 = SaveProp
  loc_004878A6:   arg_C = var_48
  loc_004878DC:   var_24.Caption = var_34
  loc_004878E1:   var_C4 = var_24
  loc_00487923:   var_80 = "Dt_Pausa"
  loc_00487970:   var_24.var_88 = Forms
  loc_00487975:   var_CC = var_34
  loc_004879B4:   var_D0 = var_38
  loc_004879D2:   var_D4 = SaveProp
  loc_00487A39: End If
  loc_00487A39: GoTo loc_00487C3B
  loc_00487A3E: ' Referenced from: 0048769E
  loc_00487A4D: var_30 = "RodadaEmPausa"
  loc_00487A9A: If Proc_16_0_4D89D0("basRotinasBingo") <> 3 Then
  loc_00487AA3:   If var_10C = 4 Then GoTo loc_00487C1B
  loc_00487AB0:   If var_10C = 5 Then GoTo loc_00487C2C
  loc_00487AB6:   GoTo loc_00487C3B
  loc_00487AC0: Else
  loc_00487AC7:   var_8010 = Err
  loc_00487B16:   var_8014 = Err
  loc_00487B27:   var_C4 = Err
  loc_00487B43:   var_C0 = Err.Number
  loc_00487B48:   var_C8 = var_C0
  loc_00487BAA:   Err = var_C0
  loc_00487BAF:   var_D0 = Err
  loc_00487C19:   GoTo loc_00487C3B
  loc_00487C24:   var_8018 = Resume(-2)
  loc_00487C2A:   GoTo loc_00487C3B
  loc_00487C35:   var_801C = Resume(-1)
  loc_00487C3B: End If
  loc_00487C3B: ' Referenced from: 00487C19
  loc_00487C3B: ' Referenced from: 00487C2A
  loc_00487C3B: Exit Sub
  loc_00487C47: GoTo loc_00487C8B
  loc_00487C8A: Exit Sub
  loc_00487C8B: ' Referenced from: 00487C47
End Sub
