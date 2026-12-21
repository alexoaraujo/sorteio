
Private Sub Proc_8_0_489B40(arg_C, arg_10) '489B40
  Dim var_30 As CreateObject(global_0041A6EC)
  Dim var_198 As Variant
  Dim var_19C As Me
  Dim var_180 As Me
  Dim var_18C As Me
  Dim var_54 As Err
  Dim var_50 As Err
  Dim var_17C As Err
  Dim var_184 As Me
  loc_00489B8E: On Error GoTo loc_0048CEE2
  loc_00489BB4: global_004DC18C = Proc_8_6_48FEA0(1, 0, 0)
  loc_00489C04: If Len(global_00418F58 & global_004DC184) + 1 Then
  loc_00489C17:   global_004DC184 = "_TabCod"
  loc_00489C1D: End If
  loc_00489C29: var_8010 = CreateObject(global_0041A6EC)
  loc_00489C34: Set var_30 = CreateObject(global_0041A6EC)
  loc_00489C4C: Set var_198 = var_30
  loc_00489C90: var_114 = var_1D0
  loc_00489CDE: Connection.CommandTimeout = 9
  loc_00489CE3: var_17C = var_198
  loc_00489D37: 2 = Connection.ScaleLeft
  loc_00489D3F: var_17C = var_198
  loc_00489D96: var_198.UnkVCall_0000004Ch
  loc_00489D9B: var_17C = var_198.UnkVCall_0000004Ch
  loc_00489DEF: var_198.UnkVCall_0000005Ch
  loc_00489DF4: var_17C = var_198.UnkVCall_0000005Ch
  loc_00489E73: var_64 = "SELECT * FROM " & global_004DC184 & " WHERE Chave = 'Cd_Meta'"
  loc_00489EEC: var_17C = Connection.MousePointer
  loc_00489F65: Set var_19C = var_30
  loc_00489F8D: var_17C = SaveProp
  loc_00489FDF: var_174 = Connection.Caption
  loc_00489FE4: var_180 = var_174
  loc_0048A03C: If var_174 + 1 = 0 Then
  loc_0048A0E3:   var_17C = Connection.Top
  loc_0048A126:   var_124 = "Cd_Meta"
  loc_0048A13A:   var_114 = "Chave"
  loc_0048A1C3:   var_17C = Connection.ScaleWidth
  loc_0048A20E:   var_2C = arg_10
  loc_0048A214:   var_28 = arg_10(4)
  loc_0048A21C: Else
  loc_0048A236:   Connection.Caption = var_50
  loc_0048A23B:   var_17C = var_19C
  loc_0048A280:   var_114 = "ULTIMO"
  loc_0048A2D6:   Connection.var_11C = Forms
  loc_0048A2DB:   var_184 = var_50
  loc_0048A366:   If Not (IsNull(0)) Then
  loc_0048A386:     Connection.Caption = var_50
  loc_0048A38B:     var_17C = var_19C
  loc_0048A3D0:     var_114 = "ULTIMO"
  loc_0048A426:     Connection.var_11C = Forms
  loc_0048A42B:     var_184 = var_50
  loc_0048A4BF:     Connection.Caption = var_58
  loc_0048A4C4:     var_188 = var_19C
  loc_0048A509:     var_144 = "ULTIMO"
  loc_0048A55F:     Connection.var_14C = Forms
  loc_0048A564:     var_190 = var_58
  loc_0048A692:     var_44 = global_004DC18C & Proc_8_1_48D1E0(Mid(0, 9, 2)) & "/"
  loc_0048A6CD:     var_2C = CDate(global_004DC18C & Proc_8_1_48D1E0(Mid(var_5C, 11, 2)))
  loc_0048A739:   End If
  loc_0048A739: End If
  loc_0048A743: var_114 = arg_10
  loc_0048A767: var_124 = arg_10
  loc_0048A7DB: var_8040 = Proc_8_4_48F4B0(2, Month(arg_10))
  loc_0048A7FE: var_8044 = Proc_8_4_48F4B0(var_CC, Right(Year(arg_10), 2))
  loc_0048A83E: global_004DC188 = Me & arg_C & 2 & var_CC
  loc_0048A89B: Connection.Caption = var_50
  loc_0048A8A0: var_17C = var_19C
  loc_0048A93B: Connection.var_11C = Forms
  loc_0048A940: var_184 = var_50
  loc_0048A9C8: If IsNull(var_54) Then
  loc_0048A9D9:   var_8050 = Proc_8_2_48D730(9, var_118, "ULTIMO")
  loc_0048A9EE:   var_114 = global_004DC18C
  loc_0048AA1C:   var_124 = "ULTIMO"
  loc_0048AA99:   var_17C = Connection.ScaleWidth
  loc_0048AAFB:   Connection.Caption = var_50
  loc_0048AB00:   var_17C = var_19C
  loc_0048AB45:   var_114 = "ULTIMO"
  loc_0048AB9B:   Connection.var_11C = Forms
  loc_0048ABA0:   var_184 = var_50
  loc_0048ABDF:   var_188 = var_54
  loc_0048ABFD:   var_18C = SaveProp
  loc_0048AC5D:   var_74 = Proc_8_1_48D1E0(arg_C)
  loc_0048AC67:   var_134 = "ULTIMO"
  loc_0048AC8A:   var_8C = Proc_8_1_48D1E0(Me) & var_74
  loc_0048ACFA:   var_190 = Connection.ScaleWidth
  loc_0048AD70:   var_124 = arg_10
  loc_0048ADA9:   var_805C = Proc_8_4_48F4B0(var_74, Month(arg_10))
  loc_0048ADC1:   Connection.Caption = var_50
  loc_0048ADC6:   var_17C = var_19C
  loc_0048AE0B:   var_114 = "ULTIMO"
  loc_0048AE61:   Connection.var_11C = Forms
  loc_0048AE66:   var_184 = var_50
  loc_0048AEA5:   var_188 = var_54
  loc_0048AEC6:   var_18C = SaveProp
  loc_0048AF4B:   var_144 = "ULTIMO"
  loc_0048AF74:   var_AC = var_8C & Proc_8_1_48D1E0(var_7C)
  loc_0048AFE4:   var_190 = Connection.ScaleWidth
  loc_0048B071:   var_124 = arg_10
  loc_0048B0AC:   var_8068 = Proc_8_4_48F4B0(var_74, Right(arg_10, 2))
  loc_0048B0C4:   Connection.Caption = var_50
  loc_0048B0C9:   var_17C = var_19C
  loc_0048B10E:   var_114 = "ULTIMO"
  loc_0048B164:   Connection.var_11C = Forms
  loc_0048B169:   var_184 = var_50
  loc_0048B1A8:   var_188 = var_54
  loc_0048B1C9:   var_18C = SaveProp
  loc_0048B24E:   var_144 = "ULTIMO"
  loc_0048B277:   var_AC = var_8C & Proc_8_1_48D1E0(var_7C)
  loc_0048B2E7:   var_190 = Connection.ScaleWidth
  loc_0048B406:   Connection.FontName = 10
  loc_0048B40E:   var_17C = var_19C
  loc_0048B45F: Else
  loc_0048B479:   Connection.Caption = var_50
  loc_0048B47E:   var_17C = var_19C
  loc_0048B4C3:   var_114 = "ULTIMO"
  loc_0048B519:   Connection.var_11C = Forms
  loc_0048B51E:   var_184 = var_50
  loc_0048B59D:   Connection.Caption = var_58
  loc_0048B5A2:   var_188 = var_19C
  loc_0048B5E7:   var_134 = "ULTIMO"
  loc_0048B63D:   Connection.var_13C = Forms
  loc_0048B642:   var_190 = var_58
  loc_0048B6D5:   var_124 = global_004DC18C
  loc_0048B745:   var_38 = Proc_8_1_48D1E0(Left(var_54, 4))
  loc_0048B74C:   var_8080 = (var_124 = var_38)
  loc_0048B7F5:   If ((var_124 = var_38) Or (global_004DC18C = Proc_8_1_48D1E0(Mid(var_5C, 5, 4)))) Then
  loc_0048B806:     var_808C = Proc_8_2_48D730(9, arg_C, Me)
  loc_0048B81B:     var_114 = global_004DC18C
  loc_0048B849:     var_124 = "ULTIMO"
  loc_0048B8C6:     var_17C = Connection.ScaleWidth
  loc_0048B928:     Connection.Caption = var_50
  loc_0048B92D:     var_17C = var_19C
  loc_0048B972:     var_114 = "ULTIMO"
  loc_0048B9C8:     Connection.var_11C = Forms
  loc_0048B9CD:     var_184 = var_50
  loc_0048BA0C:     var_188 = var_54
  loc_0048BA2A:     var_18C = SaveProp
  loc_0048BA8A:     var_74 = Proc_8_1_48D1E0(arg_C)
  loc_0048BA94:     var_134 = "ULTIMO"
  loc_0048BAB7:     var_8C = Proc_8_1_48D1E0(Me) & var_74
  loc_0048BB27:     var_190 = Connection.ScaleWidth
  loc_0048BB9D:     var_124 = arg_10
  loc_0048BBD6:     var_8098 = Proc_8_4_48F4B0(var_74, Month(arg_10))
  loc_0048BBEE:     Connection.Caption = var_50
  loc_0048BBF3:     var_17C = var_19C
  loc_0048BC38:     var_114 = "ULTIMO"
  loc_0048BC8E:     Connection.var_11C = Forms
  loc_0048BC93:     var_184 = var_50
  loc_0048BCD2:     var_188 = var_54
  loc_0048BCF3:     var_18C = SaveProp
  loc_0048BD78:     var_144 = "ULTIMO"
  loc_0048BDA1:     var_AC = var_8C & Proc_8_1_48D1E0(var_7C)
  loc_0048BE11:     var_190 = Connection.ScaleWidth
  loc_0048BE9E:     var_124 = arg_10
  loc_0048BED9:     var_80A4 = Proc_8_4_48F4B0(var_74, Right(arg_10, 2))
  loc_0048BEF1:     Connection.Caption = var_50
  loc_0048BEF6:     var_17C = var_19C
  loc_0048BF3B:     var_114 = "ULTIMO"
  loc_0048BF91:     Connection.var_11C = Forms
  loc_0048BF96:     var_184 = var_50
  loc_0048BFD5:     var_188 = var_54
  loc_0048BFF6:     var_18C = SaveProp
  loc_0048C07B:     var_144 = "ULTIMO"
  loc_0048C0A4:     var_AC = var_8C & Proc_8_1_48D1E0(var_7C)
  loc_0048C114:     var_190 = Connection.ScaleWidth
  loc_0048C233:     Connection.FontName = 10
  loc_0048C23B:     var_17C = var_19C
  loc_0048C28C:   Else
  loc_0048C2B1:     var_6C = Month(arg_10)
  loc_0048C2BA:     var_124 = var_2C
  loc_0048C2DE:     var_134 = arg_10
  loc_0048C305:     var_144 = var_2C
  loc_0048C32C:     var_154 = arg_10
  loc_0048C353:     var_164 = var_2C
  loc_0048C426:     If CBool((var_6C > Month(var_2C)) And (Year(arg_10) >= Year(var_2C)) Or (Year(arg_10) > Year(var_2C))) Then
  loc_0048C437:       var_80C4 = Proc_8_2_48D730(var_6C, var_118, arg_10)
  loc_0048C44C:       var_114 = global_004DC18C
  loc_0048C47A:       var_124 = "ULTIMO"
  loc_0048C4F7:       var_17C = Connection.ScaleWidth
  loc_0048C559:       Connection.Caption = var_50
  loc_0048C55E:       var_17C = var_19C
  loc_0048C5A3:       var_114 = "ULTIMO"
  loc_0048C5F9:       Connection.var_11C = Forms
  loc_0048C5FE:       var_184 = var_50
  loc_0048C63D:       var_188 = var_54
  loc_0048C65B:       var_18C = SaveProp
  loc_0048C6BB:       var_74 = Proc_8_1_48D1E0(arg_C)
  loc_0048C6C5:       var_134 = "ULTIMO"
  loc_0048C6E8:       var_8C = Proc_8_1_48D1E0(Me) & var_74
  loc_0048C758:       var_190 = Connection.ScaleWidth
  loc_0048C7CE:       var_124 = arg_10
  loc_0048C807:       var_80D0 = Proc_8_4_48F4B0(var_74, Month(arg_10))
  loc_0048C81F:       Connection.Caption = var_50
  loc_0048C824:       var_17C = var_19C
  loc_0048C869:       var_114 = "ULTIMO"
  loc_0048C8BF:       Connection.var_11C = Forms
  loc_0048C8C4:       var_184 = var_50
  loc_0048C903:       var_188 = var_54
  loc_0048C924:       var_18C = SaveProp
  loc_0048C9A9:       var_144 = "ULTIMO"
  loc_0048C9D2:       var_AC = var_8C & Proc_8_1_48D1E0(var_7C)
  loc_0048CA42:       var_190 = Connection.ScaleWidth
  loc_0048CACF:       var_124 = arg_10
  loc_0048CB0A:       var_80DC = Proc_8_4_48F4B0(var_74, Right(arg_10, 2))
  loc_0048CB22:       Connection.Caption = var_50
  loc_0048CB27:       var_17C = var_19C
  loc_0048CB6C:       var_114 = "ULTIMO"
  loc_0048CBC2:       Connection.var_11C = Forms
  loc_0048CBC7:       var_184 = var_50
  loc_0048CC06:       var_188 = var_54
  loc_0048CC27:       var_18C = SaveProp
  loc_0048CCAC:       var_144 = "ULTIMO"
  loc_0048CCD5:       var_AC = var_8C & Proc_8_1_48D1E0(var_7C)
  loc_0048CD45:       var_190 = Connection.ScaleWidth
  loc_0048CE64:       Connection.FontName = 10
  loc_0048CE6C:       var_17C = var_19C
  loc_0048CEBA:     Else
  loc_0048CEC7:     End If
  loc_0048CEC7:   End If
  loc_0048CEC7: End If
  loc_0048CEDD: GoTo loc_0048D0F7
  loc_0048CEE2: ' Referenced from: 00489B8E
  loc_0048CEF1: var_38 = "SenhaMes"
  loc_0048CF3E: If Proc_16_0_4D89D0("basSenhaMes") <> 3 Then
  loc_0048CF47:   If var_2D0 = 4 Then GoTo loc_0048D0D7
  loc_0048CF54:   If var_2D0 = 5 Then GoTo loc_0048D0E8
  loc_0048CF5A:   GoTo loc_0048D0F7
  loc_0048CF64: Else
  loc_0048CF6B:   var_80EC = Err
  loc_0048CFC6:   var_80F0 = Err
  loc_0048CFD7:   var_17C = Err
  loc_0048CFF3:   var_178 = Err.Number
  loc_0048CFF8:   var_180 = var_178
  loc_0048D060:   Err = var_178
  loc_0048D065:   var_188 = Err
  loc_0048D0D5:   GoTo loc_0048D0F7
  loc_0048D0E0:   var_80F4 = Resume(-2)
  loc_0048D0E6:   GoTo loc_0048D0F7
  loc_0048D0F1:   var_80F8 = Resume(-1)
  loc_0048D0F7: End If
  loc_0048D0F7: ' Referenced from: 0048D0D5
  loc_0048D0F7: ' Referenced from: 0048D0E6
  loc_0048D0F7: Exit Sub
  loc_0048D103: GoTo loc_0048D19D
  loc_0048D19C: Exit Sub
  loc_0048D19D: ' Referenced from: 0048D103
End Sub

Private Sub Proc_8_1_48D1E0(arg_C) '48D1E0
  Dim var_CC As Err
  loc_0048D22E: On Error GoTo loc_0048D494
  loc_0048D26C: If IsMissing(arg_C) Then
  loc_0048D292:   arg_C = "CCLSW"
  loc_0048D298: End If
  loc_0048D2B3: var_E0 = Len(Me)
  loc_0048D2C9: GoTo loc_0048D2E0
  loc_0048D2CF: var_28 = var_28 + var_DC
  loc_0048D2DC: var_28 = var_28+var_DC
  loc_0048D2E0: ' Referenced from: 0048D2C9
  loc_0048D2EB: If var_28 <= var_E0 Then
  loc_0048D387:   var_801C = Asc(Mid$(CStr(arg_C), vbNull, 1))
  loc_0048D3C2:   var_24 = var_24 + Chr(Asc(Mid$(Me, var_28, 1)) xor eax)
  loc_0048D408:   var_9C = var_30
  loc_0048D446:   If (var_30 = Len(arg_C)) Then
  loc_0048D457:   Else
  loc_0048D46C:     var_30 = var_30(1)
  loc_0048D470:   End If
  loc_0048D477:   GoTo loc_0048D2CB
  loc_0048D47C: End If
  loc_0048D489: var_2C = var_24
  loc_0048D48F: GoTo loc_0048D69A
  loc_0048D494: ' Referenced from: 0048D22E
  loc_0048D4A3: var_38 = "CRIPTO"
  loc_0048D4F0: If Proc_16_0_4D89D0("basSenhaMes") <> 3 Then
  loc_0048D4F9:   If var_FC = 4 Then GoTo loc_0048D67A
  loc_0048D506:   If var_FC = 5 Then GoTo loc_0048D68B
  loc_0048D50C:   GoTo loc_0048D69A
  loc_0048D516: Else
  loc_0048D51D:   var_8030 = Err
  loc_0048D56F:   var_8034 = Err
  loc_0048D580:   var_CC = Err
  loc_0048D59C:   var_C8 = Err.Number
  loc_0048D5A1:   var_D0 = var_C8
  loc_0048D606:   Err = var_C8
  loc_0048D60B:   var_D8 = Err
  loc_0048D678:   GoTo loc_0048D69A
  loc_0048D683:   var_8038 = Resume(-2)
  loc_0048D689:   GoTo loc_0048D69A
  loc_0048D694:   var_803C = Resume(-1)
  loc_0048D69A: End If
  loc_0048D69A: ' Referenced from: 0048D678
  loc_0048D69A: ' Referenced from: 0048D689
  loc_0048D69A: Exit Sub
  loc_0048D6A5: GoTo loc_0048D703
  loc_0048D6AF: If (0 And 4) Then
  loc_0048D6BA: End If
  loc_0048D702: Exit Sub
  loc_0048D703: ' Referenced from: 0048D6A5
End Sub

Private Sub Proc_8_2_48D730
  Dim var_100 As Variant
  loc_0048D77E: On Error GoTo loc_0048DB13
  loc_0048D794: var_8004 = Proc_8_3_48DDD0(var_58)
  loc_0048D7D0: If 1 <= 3 Then
  loc_0048D82B:   var_100 = var_128
  loc_0048D84D:   var_104 = .VTable_000006FC
  loc_0048D8CA:   var_100 = var_130
  loc_0048D96D:   var_104 = frmSenhaMes.Show 1, var_B4
  loc_0048D9BE:   var_8018 = (global_004DC180 = var_58)
  loc_0048D9C6:   If var_8018 = 0 Then
  loc_0048D9C8:     GoTo loc_0048D9E8
  loc_0048D9CA:   End If
  loc_0048D9DF:   var_34 = var_34(1)
  loc_0048D9E3:   GoTo loc_0048D7C4
  loc_0048D9E8: End If
  loc_0048D9E8: ' Referenced from: 0048D9C8
  loc_0048D9F4: If var_34 > 3 Then
  loc_0048DA01:   Beep
  loc_0048DACF:   MsgBox("Senha INCORRETA." & Chr(13) & "Não será possível acessar o Sistema", 48, "Senha do Mês", 10, 10)
  loc_0048DB08:   End
  loc_0048DB0E: End If
  loc_0048DB0E: GoTo loc_0048DD19
  loc_0048DB13: ' Referenced from: 0048D77E
  loc_0048DB22: var_40 = "PedeSenha"
  loc_0048DB6F: If Proc_16_0_4D89D0("basSenhaMes") <> 3 Then
  loc_0048DB78:   If var_138 = 4 Then GoTo loc_0048DCF9
  loc_0048DB85:   If var_138 = 5 Then GoTo loc_0048DD0A
  loc_0048DB8B:   GoTo loc_0048DD19
  loc_0048DB95: Else
  loc_0048DB9C:   var_8020 = Err
  loc_0048DBEE:   var_8024 = Err
  loc_0048DBFF:   var_100 = Err
  loc_0048DC1B:   var_FC = Err.Number
  loc_0048DC20:   var_104 = var_FC
  loc_0048DC85:   Err = var_FC
  loc_0048DC8A:   var_10C = Err
  loc_0048DCF7:   GoTo loc_0048DD19
  loc_0048DD02:   var_8028 = Resume(-2)
  loc_0048DD08:   GoTo loc_0048DD19
  loc_0048DD13:   var_802C = Resume(-1)
  loc_0048DD19: End If
  loc_0048DD19: ' Referenced from: 0048DCF7
  loc_0048DD19: ' Referenced from: 0048DD08
  loc_0048DD19: Exit Sub
  loc_0048DD24: GoTo loc_0048DD8C
  loc_0048DD2E: If (0 And 4) Then
  loc_0048DD39: End If
  loc_0048DD8B: Exit Sub
  loc_0048DD8C: ' Referenced from: 0048DD24
End Sub

Private Sub Proc_8_3_48DDD0(arg_C) '48DDD0
  Dim var_1E0 As Err
  loc_0048DE20: Dim var_40(19) As Integer
  loc_0048DE31: Dim var_5C(19) As Integer
  loc_0048DE40: On Error GoTo loc_0048F121
  loc_0048DE9E: var_74 = CInt(Mid(arg_C, 9, 2))
  loc_0048DF1A: var_64 = CInt(Mid(arg_C, 11, 2))
  loc_0048DF7B: var_70 = CInt(Left(arg_C, 4))
  loc_0048DFAD: var_AC = (var_74 - 9)
  loc_0048DFC1: var_14C = var_74
  loc_0048DFDD: var_13C = (var_74 < 10)
  loc_0048E01D: var_94 = CInt(IIf((var_74 < 10), var_74, (var_74 - 9)))
  loc_0048E077: var_1F4 = Len(arg_C)
  loc_0048E08D: GoTo loc_0048E0A4
  loc_0048E093: var_68 = var_68 + var_1F0
  loc_0048E0A0: var_68 = var_68+var_1F0
  loc_0048E0A4: ' Referenced from: 0048E08D
  loc_0048E0AF: If var_68 <= var_1F4 Then
  loc_0048E0FD:   var_C4 = Mid(arg_C, var_68, 1)
  loc_0048E120:   var_801C = CInt(var_C4)
  loc_0048E126:   var_801C = var_801C + var_94
  loc_0048E133:   var_CC = var_801C+var_94
  loc_0048E184:   var_90 = var_90 & Right(var_801C+var_94, 1)
  loc_0048E1CE:   If var_94 = 9 Then
  loc_0048E1E2:   Else
  loc_0048E1FA:     var_94 = var_94(1)
  loc_0048E201:   End If
  loc_0048E208:   GoTo loc_0048E08F
  loc_0048E20D: End If
  loc_0048E21D: arg_C = var_90
  loc_0048E24A: var_B4 = global_00418F58
  loc_0048E253: var_13C = arg_C
  loc_0048E278: var_8024 = Proc_8_5_48F850(var_C4)
  loc_0048E28A: var_6C = CInt(var_C4)
  loc_0048E2B3: If var_6C = 1 Then
  loc_0048E2C2: End If
  loc_0048E2DD: var_1FC = Len(arg_C)
  loc_0048E2F3: GoTo loc_0048E30A
  loc_0048E2F9: var_68 = var_68 + var_1F8
  loc_0048E306: var_68 = var_68+var_1F8
  loc_0048E30A: ' Referenced from: 0048E2F3
  loc_0048E315: If var_68 <= var_1FC Then
  loc_0048E363:   var_C4 = Mid(arg_C, var_68, 1)
  loc_0048E370:   var_1E0 = var_68(-1)
  loc_0048E37D:   If var_1E0 < 20 Then
  loc_0048E38B:   Else
  loc_0048E391:     var_228 = Err.Raise
  loc_0048E397:   End If
  loc_0048E3C1:   var_50(var_1E0*2) = CInt(Val(CStr(var_C4)))
  loc_0048E3F1:   GoTo loc_0048E2F5
  loc_0048E3F6: End If
  loc_0048E435: var_234 = var_74
  loc_0048E448: If global_004DC000 = 0 Then
  loc_0048E452: Else
  loc_0048E463: End If
  loc_0048E473: var_23C = CDbl((var_234 / 2))
  loc_0048E489: var_248 = var_74
  loc_0048E49C: If global_004DC000 = 0 Then
  loc_0048E4A6: Else
  loc_0048E4B7: End If
  loc_0048E4C7: var_8040 = CDbl(Int((var_248 / 2)))
  loc_0048E4E4: GoTo loc_0048E4F0
  loc_0048E4F8: var_13C = var_24C
  loc_0048E538: var_28 = CBool(IIf(var_24C, True, 0))
  loc_0048E56E: var_7C = var_6C
  loc_0048E5AC: var_16C = var_28
  loc_0048E61D: var_19C = var_28
  loc_0048E65C: var_200 = CInt(IIf(var_28, 1, -1))
  loc_0048E696: var_13C = var_28
  loc_0048E6D5: var_68 = CInt(IIf(var_28, 1, Len(arg_C)))
  loc_0048E723: GoTo loc_0048E73A
  loc_0048E729: var_68 = var_68 + var_200
  loc_0048E736: var_68 = var_68+var_200
  loc_0048E75E: If var_200 xor var_68 <= var_200 xor CInt(IIf(var_28, Len(arg_C), 1)) Then
  loc_0048E772:   var_1E0 = var_68(-1)
  loc_0048E77F:   If var_1E0 < 20 Then
  loc_0048E78D:   Else
  loc_0048E793:     var_250 = Err.Raise
  loc_0048E799:   End If
  loc_0048E7A6:   var_34(var_1E0*2) = var_7C
  loc_0048E7D3:   var_AC = var_7C(1)
  loc_0048E7F0:   var_13C = (var_7C < 9)
  loc_0048E830:   var_7C = CInt(IIf((var_7C < 9), var_7C(1), 2))
  loc_0048E862:   GoTo loc_0048E725
  loc_0048E867: End If
  loc_0048E897: var_20C = Len(arg_C)
  loc_0048E8AD: GoTo loc_0048E8C4
  loc_0048E8B3: var_68 = var_68 + var_208
  loc_0048E8C0: var_68 = var_68+var_208
  loc_0048E8C4: ' Referenced from: 0048E8AD
  loc_0048E8CF: If var_68 <= var_20C Then
  loc_0048E8DF:   var_14C = var_78
  loc_0048E8F6:   var_1E0 = var_68(-1)
  loc_0048E903:   If var_1E0 < 20 Then
  loc_0048E911:   Else
  loc_0048E917:     var_254 = Err.Raise
  loc_0048E91D:   End If
  loc_0048E931:   If var_68(-1) < 20 Then
  loc_0048E93F:   Else
  loc_0048E945:     var_258 = Err.Raise
  loc_0048E94B:   End If
  loc_0048E96C:   var_AC = var_50(var_1E0*2)*esi+eax*2
  loc_0048E9BA:   var_78 = var_14C & Right(var_50(var_1E0*2)*esi+eax*2, 1)
  loc_0048E9E7:   GoTo loc_0048E8AF
  loc_0048E9EC: End If
  loc_0048EC94: var_114 = Right((Val(CStr(Mid(var_78, 1, 1))) + Val(CStr(Mid(var_78, 2, 1)))), 1) & Right((Val(CStr(Mid(var_78, 3, 1))) + Val(CStr(Mid(var_78, 4, 1)))), 1)
  loc_0048F022: var_18C = var_114 & Mid(var_78, 5, 4) & Right((Val(CStr(Mid(var_78, 9, 1))) + Val(CStr(Mid(var_78, 10, 1)))), 1) & Mid(var_78, 5, 4) & Right((Val(CStr(Mid(var_78, 9, 1))) + Val(CStr(Mid(var_78, 10, 1)))), 1)
  loc_0048F116: var_8C = var_18C & Right((Val(CStr(Mid(var_78, 11, 1))) + Val(CStr(Mid(var_78, 12, 1)))), 1)
  loc_0048F11C: GoTo loc_0048F36C
  loc_0048F121: ' Referenced from: 0048DE40
  loc_0048F133: var_9C = "GeraSenhaMetaNEW"
  loc_0048F18F: If Proc_16_0_4D89D0("basSenhaMes") <> 3 Then
  loc_0048F198:   If var_25C = 4 Then GoTo loc_0048F34C
  loc_0048F1A5:   If var_25C = 5 Then GoTo loc_0048F35D
  loc_0048F1AB:   GoTo loc_0048F36C
  loc_0048F1B5: Else
  loc_0048F1BC:   var_8090 = Err
  loc_0048F226:   var_8094 = Err
  loc_0048F23A:   var_1E0 = Err
  loc_0048F256:   var_1C8 = Err.Number
  loc_0048F25B:   var_1E4 = var_1C8
  loc_0048F2C9:   Err = var_1C8
  loc_0048F2CE:   var_1EC = Err
  loc_0048F34A:   GoTo loc_0048F36C
  loc_0048F355:   var_8098 = Resume(-2)
  loc_0048F35B:   GoTo loc_0048F36C
  loc_0048F366:   var_809C = Resume(-1)
  loc_0048F36C: End If
  loc_0048F36C: ' Referenced from: 0048F34A
  loc_0048F36C: ' Referenced from: 0048F35B
  loc_0048F36C: Exit Sub
  loc_0048F378: GoTo loc_0048F410
  loc_0048F385: If (0 And 4) Then
  loc_0048F393: End If
  loc_0048F40F: Exit Sub
  loc_0048F410: ' Referenced from: 0048F378
End Sub

Private Sub Proc_8_4_48F4B0(arg_C, arg_10) '48F4B0
  Dim var_C8 As Err
  loc_0048F4FE: On Error GoTo loc_0048F5B3
  loc_0048F58C: var_30 = Format$(arg_C, String$(arg_10, global_0041CCE8))
  loc_0048F5AE: GoTo loc_0048F7B0
  loc_0048F5B3: ' Referenced from: 0048F4FE
  loc_0048F5C2: var_38 = "StrZero"
  loc_0048F60F: If Proc_16_0_4D89D0("basSenhaMes") <> 3 Then
  loc_0048F618:   If var_F4 = 4 Then GoTo loc_0048F790
  loc_0048F625:   If var_F4 = 5 Then GoTo loc_0048F7A1
  loc_0048F62B:   GoTo loc_0048F7B0
  loc_0048F635: Else
  loc_0048F63C:   var_8010 = Err
  loc_0048F68B:   var_8014 = Err
  loc_0048F69C:   var_C8 = Err
  loc_0048F6B8:   var_C4 = Err.Number
  loc_0048F6BD:   var_CC = var_C4
  loc_0048F71F:   Err = var_C4
  loc_0048F724:   var_D4 = Err
  loc_0048F78E:   GoTo loc_0048F7B0
  loc_0048F799:   var_8018 = Resume(-2)
  loc_0048F79F:   GoTo loc_0048F7B0
  loc_0048F7AA:   var_801C = Resume(-1)
  loc_0048F7B0: End If
  loc_0048F7B0: ' Referenced from: 0048F78E
  loc_0048F7B0: ' Referenced from: 0048F79F
  loc_0048F7B0: Exit Sub
  loc_0048F7BB: GoTo loc_0048F812
  loc_0048F7C5: If (0 And 4) Then
  loc_0048F7D0: End If
  loc_0048F811: Exit Sub
  loc_0048F812: ' Referenced from: 0048F7BB
End Sub

Private Sub Proc_8_5_48F850(arg_C) '48F850
  Dim var_DC As Err
  loc_0048F89E: On Error GoTo loc_0048FBE5
  loc_0048F8F8: var_44 = CInt(Len(arg_C))
  loc_0048F8FC: GoTo loc_0048F913
  loc_0048F902: var_44 = var_44 + var_EC
  loc_0048F90F: var_44 = var_44+var_EC
  loc_0048F913: ' Referenced from: 0048F8FC
  loc_0048F91E: If var_44 >= var_F0 Then
  loc_0048F991:   var_40 = CInt((Val(CStr(Mid(arg_C, var_44, 1))) * var_38))
  loc_0048F9BC:   var_24 = var_24 + var_40
  loc_0048F9C6:   var_24 = var_24+var_40
  loc_0048F9DF:   var_6C = var_38(1)
  loc_0048FA04:   var_9C = (var_38 = 9)
  loc_0048FA3E:   var_38 = CInt(IIf((var_38 = 9), 2, var_38(1)))
  loc_0048FA6A:   GoTo loc_0048F8FE
  loc_0048FA6F: End If
  loc_0048FA7A: cwd
  loc_0048FA83: var_3C = var_24 Mod 0000000Bh
  loc_0048FA9C: var_3C = (edx - var_3C)
  loc_0048FACD: var_9C = var_3C
  loc_0048FB4C: var_BC = (((var_3C > 9) Or (var_3C = 0)) Or (var_3C = 1))
  loc_0048FB89: var_3C = CInt(IIf((((var_3C > 9) Or (var_3C = 0)) Or (var_3C = 1)), global_004185A8, Format$(var_3C, "#")))
  loc_0048FBC0: var_9C = var_3C
  loc_0048FBDA: var_34 = var_3C
  loc_0048FBE0: GoTo loc_0048FDF7
  loc_0048FBE5: ' Referenced from: 0048F89E
  loc_0048FBF4: var_4C = "Modulo11"
  loc_0048FC41: If Proc_16_0_4D89D0("basSenhaMes") <> 3 Then
  loc_0048FC4A:   If var_118 = 4 Then GoTo loc_0048FDD7
  loc_0048FC57:   If var_118 = 5 Then GoTo loc_0048FDE8
  loc_0048FC5D:   GoTo loc_0048FDF7
  loc_0048FC67: Else
  loc_0048FC6E:   var_801C = Err
  loc_0048FCC6:   var_8020 = Err
  loc_0048FCD7:   var_DC = Err
  loc_0048FCF3:   var_D8 = Err.Number
  loc_0048FCF8:   var_E0 = var_D8
  loc_0048FD60:   Err = var_D8
  loc_0048FD65:   var_E8 = Err
  loc_0048FDD5:   GoTo loc_0048FDF7
  loc_0048FDE0:   var_8024 = Resume(-2)
  loc_0048FDE6:   GoTo loc_0048FDF7
  loc_0048FDF1:   var_8028 = Resume(-1)
  loc_0048FDF7: End If
  loc_0048FDF7: ' Referenced from: 0048FDD5
  loc_0048FDF7: ' Referenced from: 0048FDE6
  loc_0048FDF7: Exit Sub
  loc_0048FE03: GoTo loc_0048FE60
  loc_0048FE0D: If (0 And 4) Then
  loc_0048FE18: End If
  loc_0048FE5F: Exit Sub
  loc_0048FE60: ' Referenced from: 0048FE03
End Sub

Private Sub Proc_8_6_48FEA0
  Dim var_C8 As Err
  loc_0048FEEE: On Error GoTo loc_00490030
  loc_0048FF03: var_24 = "766578846583"
  loc_0048FF22: var_DC = Len(var_24)
  loc_0048FF38: GoTo loc_0048FF4F
  loc_0048FF3E: var_28 = var_28 + var_D8
  loc_0048FF4B: var_28 = var_28+var_D8
  loc_0048FF4F: ' Referenced from: 0048FF38
  loc_0048FF5A: If var_28 <= var_DC Then
  loc_0048FFD9:   var_80 = var_30 & Chr(CLng(Mid(var_24, var_28, 2)))
  loc_0048FFEB:   var_30 = var_80
  loc_00490013:   GoTo loc_0048FF3A
  loc_00490018: End If
  loc_00490025: var_2C = var_30
  loc_0049002B: GoTo loc_0049022D
  loc_00490030: ' Referenced from: 0048FEEE
  loc_0049003F: var_38 = "GetIdentKey"
  loc_0049008C: If Proc_16_0_4D89D0("basSenhaMes") <> 3 Then
  loc_00490095:   If var_F8 = 4 Then GoTo loc_0049020D
  loc_004900A2:   If var_F8 = 5 Then GoTo loc_0049021E
  loc_004900A8:   GoTo loc_0049022D
  loc_004900B2: Else
  loc_004900B9:   var_8018 = Err
  loc_00490108:   var_801C = Err
  loc_00490119:   var_C8 = Err
  loc_00490135:   var_C4 = Err.Number
  loc_0049013A:   var_CC = var_C4
  loc_0049019C:   Err = var_C4
  loc_004901A1:   var_D4 = Err
  loc_0049020B:   GoTo loc_0049022D
  loc_00490216:   var_8020 = Resume(-2)
  loc_0049021C:   GoTo loc_0049022D
  loc_00490227:   var_8024 = Resume(-1)
  loc_0049022D: End If
  loc_0049022D: ' Referenced from: 0049020B
  loc_0049022D: ' Referenced from: 0049021C
  loc_0049022D: Exit Sub
  loc_00490238: GoTo loc_0049028F
  loc_00490242: If (0 And 4) Then
  loc_0049024D: End If
  loc_0049028E: Exit Sub
  loc_0049028F: ' Referenced from: 00490238
End Sub
