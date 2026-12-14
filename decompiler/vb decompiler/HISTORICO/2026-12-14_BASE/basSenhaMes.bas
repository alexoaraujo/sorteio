
Public Sub Proc_8_0_489B40
  loc_00489B69: var_14 = &H403218
  loc_00489B70: var_10 = 0
  loc_00489B77: var_C = 0
  loc_00489B7E: var_4 = 1
  loc_00489B85: var_4 = 2
  loc_00489B8E: On Error Resume Next
  loc_00489B94: var_4 = 4
  loc_00489BA1: var_4 = 6
  loc_00489BA8: Proc_0048FEA0(On Error Resume Next, edx, ecx)
  loc_00489BB4: ecx = Proc_0048FEA0(On Error Resume Next, edx, ecx)
  loc_00489BBA: var_4 = 8
  loc_00489BD7: var_34 = 4296536 & 4DC184h
  loc_00489BE8: eax = Len(var_34) + 1
  loc_00489BEB: var_17C = Len(var_34) + 1
  loc_00489C04: If Len(var_34) + 1 = 0 Then GoTo loc_00489C1D
  loc_00489C06: var_4 = 9
  loc_00489C17: ecx = "_TabCod"
  loc_00489C1D: var_4 = 13
  loc_00489C29: call __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_00489C34: Set var_30 = __vbaNew(0041A6ECh, 00000001h, edi, esi, ebx)
  loc_00489C3A: var_4 = 15
  loc_00489C72: var_1D0 = &H4DC0A8
  loc_00489C7C: GoTo loc_00489C88
  loc_00489C7E: var_1D0 = &H4DC0A8
  loc_00489C88: 
  loc_00489C90: var_114 = &H4DC0A8
  loc_00489C96: var_11C = 9
  loc_00489CDE: Unknown_VTable_Call[edx+2Ch]
  loc_00489CF0: If Len(var_34) + 1 >= 0 Then GoTo loc_00489D15
  loc_00489D13: GoTo loc_00489D1F
  loc_00489D15: var_1D4 = 0
  loc_00489D1F: var_4 = &H13
  loc_00489D37: Unknown_VTable_Call[ecx+000000F0h]
  loc_00489D4C: If Len(var_34) + 1 >= 0 Then GoTo loc_00489D74
  loc_00489D6C: var_1D8 = var_30
  loc_00489D72: GoTo loc_00489D7E
  loc_00489D74: var_1D8 = 0
  loc_00489D7E: var_4 = &H15
  loc_00489D96: Unknown_VTable_Call[eax+4Ch]
  loc_00489DA8: If Len(var_34) + 1 >= 0 Then GoTo loc_00489DCD
  loc_00489DC5: var_1DC = Len(var_34) + 1
  loc_00489DCB: GoTo loc_00489DD7
  loc_00489DCD: var_1DC = 0
  loc_00489DD7: var_4 = &H17
  loc_00489DEF: Unknown_VTable_Call[edx+5Ch]
  loc_00489E01: If Len(var_34) + 1 >= 0 Then GoTo loc_00489E26
  loc_00489E24: GoTo loc_00489E30
  loc_00489E26: var_1E0 = 0
  loc_00489E30: var_4 = &H19
  loc_00489E37: var_114 = 80020004h
  loc_00489E41: var_11C = 10
  loc_00489E61: var_34 = "SELECT * FROM" & 4DC184h
  loc_00489E73: var_64 = var_34 & "WHERE Chave = 'Cd_Meta'"
  loc_00489E76: var_6C = 8
  loc_00489EE4: Unknown_VTable_Call[edx+000000A0h]
  loc_00489EF9: If Len(var_34) + 1 >= 0 Then GoTo loc_00489F21
  loc_00489F1F: GoTo loc_00489F2B
  loc_00489F21: var_1E4 = 0
  loc_00489F2B: 
  loc_00489F3D: var_4 = &H1B
  loc_00489F4D: Set var_198 = 0
  loc_00489F53: var_4 = &H1E
  loc_00489F65: Set var_19C = var_30
  loc_00489F6B: var_4 = &H20
  loc_00489F88: Unknown_VTable_Call[edx+34h]
  loc_00489F9A: If Len(var_34) + 1 >= 0 Then GoTo loc_00489FBF
  loc_00489FBD: GoTo loc_00489FC9
  loc_00489FBF: var_1E8 = 0
  loc_00489FC9: 
  loc_00489FDF: Unknown_VTable_Call[edx+50h]
  loc_00489FF1: If var_180 >= 0 Then GoTo loc_0048A016
  loc_0048A014: GoTo loc_0048A020
  loc_0048A016: var_1EC = 0
  loc_0048A020: 
  loc_0048A02B: eax = word ptr var_170 + 1
  loc_0048A037: ecx = word ptr var_174 + 1
  loc_0048A038: eax = word ptr var_170 + 1 Or word ptr var_174 + 1
  loc_0048A03C: If word ptr var_170 + 1 Or word ptr var_174 + 1 <> 0 Then GoTo loc_0048A21C
  loc_0048A042: var_4 = &H22
  loc_0048A049: var_124 = 80020004h
  loc_0048A053: var_12C = 10
  loc_0048A05D: var_114 = 80020004h
  loc_0048A067: var_11C = 10
  loc_0048A0DE: Unknown_VTable_Call[eax+78h]
  loc_0048A0F0: If Len(var_34) + 1 >= 0 Then GoTo loc_0048A115
  loc_0048A10D: var_1F0 = Len(var_34) + 1
  loc_0048A113: GoTo loc_0048A11F
  loc_0048A115: var_1F0 = 0
  loc_0048A11F: var_4 = &H24
  loc_0048A126: var_124 = "Cd_Meta"
  loc_0048A130: var_12C = 8
  loc_0048A13A: var_114 = "Chave"
  loc_0048A144: var_11C = 8
  loc_0048A1BB: Unknown_VTable_Call[edx+00000100h]
  loc_0048A1D0: If Len(var_34) + 1 >= 0 Then GoTo loc_0048A1F8
  loc_0048A1F6: GoTo loc_0048A202
  loc_0048A1F8: var_1F4 = 0
  loc_0048A202: var_4 = &H26
  loc_0048A20E: var_2C = arg_10
  loc_0048A214: var_28 = eax+04h
  loc_0048A217: GoTo loc_0048A739
  loc_0048A21C: var_4 = &H2A
  loc_0048A236: Unknown_VTable_Call[edx+54h]
  loc_0048A248: If Len(var_34) + 1 >= 0 Then GoTo loc_0048A26D
  loc_0048A26B: GoTo loc_0048A277
  loc_0048A26D: var_1F8 = 0
  loc_0048A277: 
  loc_0048A27A: var_180 = var_50
  loc_0048A280: var_114 = "ULTIMO"
  loc_0048A28A: var_11C = 8
  loc_0048A2D6: Unknown_VTable_Call[eax+28h]
  loc_0048A2E8: If var_184 >= 0 Then GoTo loc_0048A30D
  loc_0048A305: var_1FC = var_184
  loc_0048A30B: GoTo loc_0048A317
  loc_0048A30D: var_1FC = 0
  loc_0048A317: 
  loc_0048A31A: var_1B8 = var_54
  loc_0048A320: var_54 = 0
  loc_0048A330: var_6C = 9
  loc_0048A344: var_188 = Not (IsNull(8))
  loc_0048A366: If Not (IsNull(8)) = 0 Then GoTo loc_0048A739
  loc_0048A36C: var_4 = &H2B
  loc_0048A386: Unknown_VTable_Call[ecx+54h]
  loc_0048A398: If Len(var_34) + 1 >= 0 Then GoTo loc_0048A3BD
  loc_0048A3B5: var_200 = var_19C
  loc_0048A3BB: GoTo loc_0048A3C7
  loc_0048A3BD: var_200 = 0
  loc_0048A3C7: 
  loc_0048A3CA: var_180 = var_50
  loc_0048A3D0: var_114 = "ULTIMO"
  loc_0048A3DA: var_11C = 8
  loc_0048A426: Unknown_VTable_Call[edx+28h]
  loc_0048A438: If var_184 >= 0 Then GoTo loc_0048A45D
  loc_0048A45B: GoTo loc_0048A467
  loc_0048A45D: var_204 = 0
  loc_0048A467: var_74 = 2
  loc_0048A46E: var_7C = 2
  loc_0048A47E: var_54 = 0
  loc_0048A48B: var_64 = var_1BC
  loc_0048A48E: var_6C = 9
  loc_0048A4A6: var_8C = Mid$(8, 9, 2)
  loc_0048A4BF: Unknown_VTable_Call[ecx+54h]
  loc_0048A4D1: If Not (IsNull(8)) >= 0 Then GoTo loc_0048A4F6
  loc_0048A4EE: var_208 = var_19C
  loc_0048A4F4: GoTo loc_0048A500
  loc_0048A4F6: var_208 = 0
  loc_0048A500: 
  loc_0048A503: var_18C = var_58
  loc_0048A509: var_144 = "ULTIMO"
  loc_0048A513: var_14C = 8
  loc_0048A55F: Unknown_VTable_Call[edx+28h]
  loc_0048A571: If var_190 >= 0 Then GoTo loc_0048A596
  loc_0048A594: GoTo loc_0048A5A0
  loc_0048A596: var_20C = 0
  loc_0048A5A0: var_A4 = 2
  loc_0048A5AA: var_AC = 2
  loc_0048A5B7: var_1C0 = var_5C
  loc_0048A5BD: var_5C = 0
  loc_0048A5D0: var_9C = 9
  loc_0048A5F1: var_BC = Mid$(9, 11, 2)
  loc_0048A5F7: var_134 = &H4DC18C
  loc_0048A601: var_13C = &H4008
  loc_0048A612: var_BC = var_8C
  loc_0048A61D: var_34 = var_BC
  loc_0048A623: var_164 = &H4DC18C
  loc_0048A62D: var_16C = &H4008
  loc_0048A63E: ecx =
  loc_0048A649: var_40 = var_BC
  loc_0048A65F: Proc_0048D1E0(var_40, var_34, &H4008)
  loc_0048A6A4: Proc_0048D1E0(&H4008, edx, var_40)
  loc_0048A6C7: call __vbaDateStr(var_40 & Proc_0048D1E0(&H4008, edx, var_40), &H4008, var_34 & Proc_0048D1E0(var_40, var_34, &H4008) & 4311940, &H4008, "01/", var_BC, var_8C, var_58, var_58)
  loc_0048A6CD: fstp real8 ptr var_2C
  loc_0048A739: var_4 = &H30
  loc_0048A743: var_114 = arg_10
  loc_0048A749: var_11C = &H4007
  loc_0048A75E: 8 = Month(9)
  loc_0048A767: var_124 = arg_10
  loc_0048A76D: var_12C = &H4007
  loc_0048A785: 2 = Year(10)
  loc_0048A79B: var_BC = Right(2, 2)
  loc_0048A7B9: var_8C = 8
  loc_0048A7DB: Proc_0048F4B0(8, var_170, 2)
  loc_0048A7FE: Proc_0048F4B0(var_BC, var_174, var_CC)
  loc_0048A815: 9 = 8 & ""
  loc_0048A831: ecx = var_CC
  loc_0048A83E: ecx = 2 & ""
  loc_0048A881: var_4 = &H32
  loc_0048A89B: Unknown_VTable_Call[edx+54h]
  loc_0048A8AD: If Len(var_34) + 1 >= 0 Then GoTo loc_0048A8D2
  loc_0048A8D0: GoTo loc_0048A8DC
  loc_0048A8D2: var_210 = 0
  loc_0048A8DC: 
  loc_0048A8DF: var_180 = var_50
  loc_0048A8E5: var_114 = "ULTIMO"
  loc_0048A8EF: var_11C = 8
  loc_0048A93B: Unknown_VTable_Call[eax+28h]
  loc_0048A94D: If var_184 >= 0 Then GoTo loc_0048A972
  loc_0048A96A: var_214 = var_184
  loc_0048A970: GoTo loc_0048A97C
  loc_0048A972: var_214 = 0
  loc_0048A97C: 
  loc_0048A985: var_54 = 0
  loc_0048A992: var_64 = var_1C4
  loc_0048A995: var_6C = 9
  loc_0048A9A6: var_188 = IsNull(8)
  loc_0048A9C8: If Not (IsNull(8)) = 0 Then GoTo loc_0048B45F
  loc_0048A9CE: var_4 = &H34
  loc_0048A9D9: Proc_0048D730(IsNull(8), 8, Not (IsNull(8)))
  loc_0048A9E7: var_4 = &H36
  loc_0048A9EE: var_114 = &H4DC18C
  loc_0048A9F8: var_11C = &H4008
  loc_0048AA0D: Proc_0048D1E0(9, edx, Me)
  loc_0048AA12: var_64 = Proc_0048D1E0(9, edx, Me)
  loc_0048AA15: var_6C = 8
  loc_0048AA1C: var_124 = "ULTIMO"
  loc_0048AA26: var_12C = 8
  loc_0048AA91: Unknown_VTable_Call[eax+00000100h]
  loc_0048AAA6: If Len(var_34) + 1 >= 0 Then GoTo loc_0048AACE
  loc_0048AAC6: var_218 = Len(var_34) + 1
  loc_0048AACC: GoTo loc_0048AAD8
  loc_0048AACE: var_218 = 0
  loc_0048AAD8: 
  loc_0048AAE1: var_4 = &H38
  loc_0048AAFB: Unknown_VTable_Call[eax+54h]
  loc_0048AB0D: If Len(var_34) + 1 >= 0 Then GoTo loc_0048AB32
  loc_0048AB2A: var_21C = Len(var_34) + 1
  loc_0048AB30: GoTo loc_0048AB3C
  loc_0048AB32: var_21C = 0
  loc_0048AB3C: 
  loc_0048AB45: var_114 = "ULTIMO"
  loc_0048AB4F: var_11C = 8
  loc_0048AB9B: Unknown_VTable_Call[ecx+28h]
  loc_0048ABAD: If var_184 >= 0 Then GoTo loc_0048ABD2
  loc_0048ABCA: var_220 = var_50
  loc_0048ABD0: GoTo loc_0048ABDC
  loc_0048ABD2: var_220 = 0
  loc_0048ABDC: 
  loc_0048ABF8: Unknown_VTable_Call[edx+34h]
  loc_0048AC0A: If var_58 >= 0 Then GoTo loc_0048AC2F
  loc_0048AC2D: GoTo loc_0048AC39
  loc_0048AC2F: var_224 = 0
  loc_0048AC39: var_124 = &H4DC18C
  loc_0048AC43: var_12C = &H4008
  loc_0048AC58: Proc_0048D1E0(10, var_58, arg_C)
  loc_0048AC5D: var_74 = Proc_0048D1E0(10, var_58, arg_C)
  loc_0048AC60: var_7C = 8
  loc_0048AC67: var_134 = "ULTIMO"
  loc_0048AC71: var_13C = 8
  loc_0048AC8A: 8 = 8 & "ULTIMO"
  loc_0048ACF2: Unknown_VTable_Call[ecx+00000100h]
  loc_0048AD07: If var_190 >= 0 Then GoTo loc_0048AD2F
  loc_0048AD27: var_228 = var_19C
  loc_0048AD2D: GoTo loc_0048AD39
  loc_0048AD2F: var_228 = 0
  loc_0048AD39: 
  loc_0048AD66: var_4 = &H3A
  loc_0048AD70: var_124 = arg_10
  loc_0048AD76: var_12C = &H4007
  loc_0048AD8B: 8 = Month(10)
  loc_0048ADA9: Proc_0048F4B0(2, 8, var_170)
  loc_0048ADC1: Unknown_VTable_Call[eax+54h]
  loc_0048ADD3: If Len(var_34) + 1 >= 0 Then GoTo loc_0048ADF8
  loc_0048ADF0: var_22C = Len(var_34) + 1
  loc_0048ADF6: GoTo loc_0048AE02
  loc_0048ADF8: var_22C = 0
  loc_0048AE02: 
  loc_0048AE0B: var_114 = "ULTIMO"
  loc_0048AE15: var_11C = 8
  loc_0048AE61: Unknown_VTable_Call[ecx+28h]
  loc_0048AE73: If var_184 >= 0 Then GoTo loc_0048AE98
  loc_0048AE90: var_230 = var_50
  loc_0048AE96: GoTo loc_0048AEA2
  loc_0048AE98: var_230 = 0
  loc_0048AEA2: 
  loc_0048AEC1: Unknown_VTable_Call[edx+34h]
  loc_0048AED3: If var_58 >= 0 Then GoTo loc_0048AEF8
  loc_0048AEF6: GoTo loc_0048AF02
  loc_0048AEF8: var_234 = 0
  loc_0048AF02: var_134 = &H4DC18C
  loc_0048AF0C: var_13C = &H4008
  loc_0048AF1A: ecx = var_58
  loc_0048AF25: var_34 = 2
  loc_0048AF36: Proc_0048D1E0(var_34, var_34, &H4008)
  loc_0048AF3B: var_94 = Proc_0048D1E0(var_34, var_34, &H4008)
  loc_0048AF41: var_9C = 8
  loc_0048AF4B: var_144 = "ULTIMO"
  loc_0048AF55: var_14C = 8
  loc_0048AF74: 2 = 8 & "ULTIMO"
  loc_0048AFDC: Unknown_VTable_Call[eax+00000100h]
  loc_0048AFF1: If var_190 >= 0 Then GoTo loc_0048B019
  loc_0048B011: var_238 = var_190
  loc_0048B017: GoTo loc_0048B023
  loc_0048B019: var_238 = 0
  loc_0048B023: 
  loc_0048B067: var_4 = &H3C
  loc_0048B071: var_124 = arg_10
  loc_0048B077: var_12C = &H4007
  loc_0048B08E: 8 = Right(10, 2)
  loc_0048B0AC: Proc_0048F4B0(8, var_170, 2)
  loc_0048B0C4: Unknown_VTable_Call[ecx+54h]
  loc_0048B0D6: If Len(var_34) + 1 >= 0 Then GoTo loc_0048B0FB
  loc_0048B0F3: var_23C = var_19C
  loc_0048B0F9: GoTo loc_0048B105
  loc_0048B0FB: var_23C = 0
  loc_0048B105: 
  loc_0048B108: var_180 = var_50
  loc_0048B10E: var_114 = "ULTIMO"
  loc_0048B118: var_11C = 8
  loc_0048B164: Unknown_VTable_Call[edx+28h]
  loc_0048B176: If var_184 >= 0 Then GoTo loc_0048B19B
  loc_0048B199: GoTo loc_0048B1A5
  loc_0048B19B: var_240 = 0
  loc_0048B1A5: 
  loc_0048B1C4: Unknown_VTable_Call[eax+34h]
  loc_0048B1D6: If var_58 >= 0 Then GoTo loc_0048B1FB
  loc_0048B1F3: var_244 = var_58
  loc_0048B1F9: GoTo loc_0048B205
  loc_0048B1FB: var_244 = 0
  loc_0048B205: var_134 = &H4DC18C
  loc_0048B20F: var_13C = &H4008
  loc_0048B21D: ecx = Not (IsNull(8))
  loc_0048B228: var_34 = var_58
  loc_0048B239: Proc_0048D1E0(var_34, &H4008, ecx)
  loc_0048B23E: var_94 = Proc_0048D1E0(var_34, &H4008, ecx)
  loc_0048B244: var_9C = 8
  loc_0048B24E: var_144 = "ULTIMO"
  loc_0048B258: var_14C = 8
  loc_0048B277: 2 = 8 & "ULTIMO"
  loc_0048B2DF: Unknown_VTable_Call[eax+00000100h]
  loc_0048B2F4: If var_190 >= 0 Then GoTo loc_0048B31C
  loc_0048B314: var_248 = var_190
  loc_0048B31A: GoTo loc_0048B326
  loc_0048B31C: var_248 = 0
  loc_0048B326: 
  loc_0048B36A: var_4 = &H3E
  loc_0048B371: var_124 = 80020004h
  loc_0048B37B: var_12C = 10
  loc_0048B385: var_114 = 80020004h
  loc_0048B38F: var_11C = 10
  loc_0048B406: Unknown_VTable_Call[eax+000000ACh]
  loc_0048B41B: If Len(var_34) + 1 >= 0 Then GoTo loc_0048B443
  loc_0048B43B: var_24C = Len(var_34) + 1
  loc_0048B441: GoTo loc_0048B44D
  loc_0048B443: var_24C = 0
  loc_0048B44D: var_4 = &H40
  loc_0048B45A: GoTo loc_0048CEC7
  loc_0048B45F: var_4 = &H42
  loc_0048B479: Unknown_VTable_Call[eax+54h]
  loc_0048B48B: If Len(var_34) + 1 >= 0 Then GoTo loc_0048B4B0
  loc_0048B4A8: var_250 = Len(var_34) + 1
  loc_0048B4AE: GoTo loc_0048B4BA
  loc_0048B4B0: var_250 = 0
  loc_0048B4BA: 
  loc_0048B4C3: var_114 = "ULTIMO"
  loc_0048B4CD: var_11C = 8
  loc_0048B519: Unknown_VTable_Call[ecx+28h]
  loc_0048B52B: If var_184 >= 0 Then GoTo loc_0048B550
  loc_0048B548: var_254 = var_50
  loc_0048B54E: GoTo loc_0048B55A
  loc_0048B550: var_254 = 0
  loc_0048B55A: 
  loc_0048B563: var_54 = 0
  loc_0048B570: var_64 = var_1C8
  loc_0048B573: var_6C = 9
  loc_0048B584: 2 = Left(8, 4)
  loc_0048B59D: Unknown_VTable_Call[edx+54h]
  loc_0048B5AF: If Not (IsNull(8)) >= 0 Then GoTo loc_0048B5D4
  loc_0048B5D2: GoTo loc_0048B5DE
  loc_0048B5D4: var_258 = 0
  loc_0048B5DE: 
  loc_0048B5E1: var_18C = var_58
  loc_0048B5E7: var_134 = "ULTIMO"
  loc_0048B5F1: var_13C = 8
  loc_0048B63D: Unknown_VTable_Call[eax+28h]
  loc_0048B64F: If var_190 >= 0 Then GoTo loc_0048B674
  loc_0048B66C: var_25C = var_190
  loc_0048B672: GoTo loc_0048B67E
  loc_0048B674: var_25C = 0
  loc_0048B67E: var_94 = 4
  loc_0048B688: var_9C = 2
  loc_0048B69B: var_5C = 0
  loc_0048B6A8: var_84 = var_1CC
  loc_0048B6AE: var_8C = 9
  loc_0048B6CF: 2 = Mid$(8, 5, 9)
  loc_0048B6D5: var_124 = &H4DC18C
  loc_0048B6DF: var_12C = &H4008
  loc_0048B6ED: ecx = 2
  loc_0048B6F8: var_34 = 2
  loc_0048B6FE: var_154 = &H4DC18C
  loc_0048B708: var_15C = &H4008
  loc_0048B719: ecx =
  loc_0048B724: var_3C = var_34
  loc_0048B73B: Proc_0048D1E0(edx, var_34, 10)
  loc_0048B745: var_38 = Proc_0048D1E0(edx, var_34, 10)
  loc_0048B76D: Proc_0048D1E0(var_3C, &H4008, eax)
  loc_0048B777: var_40 = Proc_0048D1E0(var_3C, &H4008, eax)
  loc_0048B78C: si = (var_34 = var_38) Or (var_3C = var_40)
  loc_0048B78F: var_194 = (var_34 = var_38) Or (var_3C = var_40)
  loc_0048B7F5: If (var_34 = var_38) Or (var_3C = var_40) = 0 Then GoTo loc_0048C28C
  loc_0048B806: Proc_0048D730((var_34 = var_38) Or (var_3C = var_40), 8, 8)
  loc_0048B814: var_4 = &H46
  loc_0048B81B: var_114 = &H4DC18C
  loc_0048B825: var_11C = &H4008
  loc_0048B83A: Proc_0048D1E0(Me, 9, 8)
  loc_0048B83F: var_64 = Proc_0048D1E0(Me, 9, 8)
  loc_0048B842: var_6C = 8
  loc_0048B849: var_124 = "ULTIMO"
  loc_0048B853: var_12C = 8
  loc_0048B8BE: Unknown_VTable_Call[edx+00000100h]
  loc_0048B8D3: If Len(var_34) + 1 >= 0 Then GoTo loc_0048B8FB
  loc_0048B8F9: GoTo loc_0048B905
  loc_0048B8FB: var_260 = 0
  loc_0048B905: 
  loc_0048B90E: var_4 = &H48
  loc_0048B928: Unknown_VTable_Call[edx+54h]
  loc_0048B93A: If Len(var_34) + 1 >= 0 Then GoTo loc_0048B95F
  loc_0048B95D: GoTo loc_0048B969
  loc_0048B95F: var_264 = 0
  loc_0048B969: 
  loc_0048B96C: var_180 = var_50
  loc_0048B972: var_114 = "ULTIMO"
  loc_0048B97C: var_11C = 8
  loc_0048B9C8: Unknown_VTable_Call[eax+28h]
  loc_0048B9DA: If var_184 >= 0 Then GoTo loc_0048B9FF
  loc_0048B9F7: var_268 = var_184
  loc_0048B9FD: GoTo loc_0048BA09
  loc_0048B9FF: var_268 = 0
  loc_0048BA09: 
  loc_0048BA25: Unknown_VTable_Call[ecx+34h]
  loc_0048BA37: If var_58 >= 0 Then GoTo loc_0048BA5C
  loc_0048BA54: var_26C = Not (IsNull(8))
  loc_0048BA5A: GoTo loc_0048BA66
  loc_0048BA5C: var_26C = 0
  loc_0048BA66: var_124 = &H4DC18C
  loc_0048BA70: var_12C = &H4008
  loc_0048BA85: Proc_0048D1E0(arg_C, 10, var_58)
  loc_0048BA8A: var_74 = Proc_0048D1E0(arg_C, 10, var_58)
  loc_0048BA8D: var_7C = 8
  loc_0048BA94: var_134 = "ULTIMO"
  loc_0048BA9E: var_13C = 8
  loc_0048BAB7: 8 = 8 & "ULTIMO"
  loc_0048BB1F: Unknown_VTable_Call[eax+00000100h]
  loc_0048BB34: If var_190 >= 0 Then GoTo loc_0048BB5C
  loc_0048BB54: var_270 = var_190
  loc_0048BB5A: GoTo loc_0048BB66
  loc_0048BB5C: var_270 = 0
  loc_0048BB66: 
  loc_0048BB93: var_4 = &H4A
  loc_0048BB9D: var_124 = arg_10
  loc_0048BBA3: var_12C = &H4007
  loc_0048BBB8: 8 = Month(10)
  loc_0048BBD6: Proc_0048F4B0(var_170, 2, 8)
  loc_0048BBEE: Unknown_VTable_Call[edx+54h]
  loc_0048BC00: If Len(var_34) + 1 >= 0 Then GoTo loc_0048BC25
  loc_0048BC23: GoTo loc_0048BC2F
  loc_0048BC25: var_274 = 0
  loc_0048BC2F: 
  loc_0048BC32: var_180 = var_50
  loc_0048BC38: var_114 = "ULTIMO"
  loc_0048BC42: var_11C = 8
  loc_0048BC8E: Unknown_VTable_Call[eax+28h]
  loc_0048BCA0: If var_184 >= 0 Then GoTo loc_0048BCC5
  loc_0048BCBD: var_278 = var_184
  loc_0048BCC3: GoTo loc_0048BCCF
  loc_0048BCC5: var_278 = 0
  loc_0048BCCF: 
  loc_0048BCEE: Unknown_VTable_Call[ecx+34h]
  loc_0048BD00: If var_58 >= 0 Then GoTo loc_0048BD25
  loc_0048BD1D: var_27C = Not (IsNull(8))
  loc_0048BD23: GoTo loc_0048BD2F
  loc_0048BD25: var_27C = 0
  loc_0048BD2F: var_134 = &H4DC18C
  loc_0048BD39: var_13C = &H4008
  loc_0048BD47: var_58 = 2
  loc_0048BD52: var_34 = var_58
  loc_0048BD63: Proc_0048D1E0(&H4008, edx, var_34)
  loc_0048BD68: var_94 = Proc_0048D1E0(&H4008, edx, var_34)
  loc_0048BD6E: var_9C = 8
  loc_0048BD78: var_144 = "ULTIMO"
  loc_0048BD82: var_14C = 8
  loc_0048BDA1: 2 = 8 & "ULTIMO"
  loc_0048BE09: Unknown_VTable_Call[ecx+00000100h]
  loc_0048BE1E: If var_190 >= 0 Then GoTo loc_0048BE46
  loc_0048BE3E: var_280 = var_19C
  loc_0048BE44: GoTo loc_0048BE50
  loc_0048BE46: var_280 = 0
  loc_0048BE50: 
  loc_0048BE94: var_4 = &H4C
  loc_0048BE9E: var_124 = arg_10
  loc_0048BEA4: var_12C = &H4007
  loc_0048BEBB: 8 = Right(10, 2)
  loc_0048BED9: Proc_0048F4B0(var_170, 2, 8)
  loc_0048BEF1: Unknown_VTable_Call[edx+54h]
  loc_0048BF03: If Len(var_34) + 1 >= 0 Then GoTo loc_0048BF28
  loc_0048BF26: GoTo loc_0048BF32
  loc_0048BF28: var_284 = 0
  loc_0048BF32: 
  loc_0048BF35: var_180 = var_50
  loc_0048BF3B: var_114 = "ULTIMO"
  loc_0048BF45: var_11C = 8
  loc_0048BF91: Unknown_VTable_Call[eax+28h]
  loc_0048BFA3: If var_184 >= 0 Then GoTo loc_0048BFC8
  loc_0048BFC0: var_288 = var_184
  loc_0048BFC6: GoTo loc_0048BFD2
  loc_0048BFC8: var_288 = 0
  loc_0048BFD2: 
  loc_0048BFF1: Unknown_VTable_Call[ecx+34h]
  loc_0048C003: If var_58 >= 0 Then GoTo loc_0048C028
  loc_0048C020: var_28C = Not (IsNull(8))
  loc_0048C026: GoTo loc_0048C032
  loc_0048C028: var_28C = 0
  loc_0048C032: var_134 = &H4DC18C
  loc_0048C03C: var_13C = &H4008
  loc_0048C04A: var_58 = 2
  loc_0048C055: var_34 = var_58
  loc_0048C066: Proc_0048D1E0(&H4008, edx, var_34)
  loc_0048C06B: var_94 = Proc_0048D1E0(&H4008, edx, var_34)
  loc_0048C071: var_9C = 8
  loc_0048C07B: var_144 = "ULTIMO"
  loc_0048C085: var_14C = 8
  loc_0048C0A4: 2 = 8 & "ULTIMO"
  loc_0048C10C: Unknown_VTable_Call[ecx+00000100h]
  loc_0048C121: If var_190 >= 0 Then GoTo loc_0048C149
  loc_0048C141: var_290 = var_19C
  loc_0048C147: GoTo loc_0048C153
  loc_0048C149: var_290 = 0
  loc_0048C153: 
  loc_0048C197: var_4 = &H4E
  loc_0048C19E: var_124 = 80020004h
  loc_0048C1A8: var_12C = 10
  loc_0048C1B2: var_114 = 80020004h
  loc_0048C1BC: var_11C = 10
  loc_0048C233: Unknown_VTable_Call[ecx+000000ACh]
  loc_0048C248: If Len(var_34) + 1 >= 0 Then GoTo loc_0048C270
  loc_0048C268: var_294 = var_19C
  loc_0048C26E: GoTo loc_0048C27A
  loc_0048C270: var_294 = 0
  loc_0048C27A: var_4 = &H50
  loc_0048C287: GoTo loc_0048CEC7
  loc_0048C28C: var_4 = &H52
  loc_0048C296: var_114 = arg_10
  loc_0048C29C: var_11C = &H4007
  loc_0048C2B1: 8 = Month(9)
  loc_0048C2BA: var_124 = arg_10
  loc_0048C2C0: var_12C = &H4007
  loc_0048C2D5: 2 = Month(10)
  loc_0048C2DE: var_134 = arg_10
  loc_0048C2E4: var_13C = &H4007
  loc_0048C2FC: 9 = Year(&H4008)
  loc_0048C305: var_144 = arg_10
  loc_0048C30B: var_14C = &H4007
  loc_0048C323: 2 = Year(8)
  loc_0048C32C: var_154 = arg_10
  loc_0048C332: var_15C = &H4007
  loc_0048C34A: var_DC = Year(&H4008)
  loc_0048C353: var_164 = arg_10
  loc_0048C359: var_16C = &H4007
  loc_0048C371: var_EC = Year(&H4008)
  loc_0048C386: call __vbaVarCmpGt(8, 2, 8, 00419CCCh, 000000ACh, var_19C, 2, var_19C, 00419CCCh)
  loc_0048C3A2: call __vbaVarCmpGe(var_BC, 2, 9, __vbaVarCmpGt(8, 2, 8, 00419CCCh, 000000ACh, var_19C, 2, var_19C, 00419CCCh))
  loc_0048C3B0: Var_Ret_1 = %StkVar3 And __vbaVarCmpGe(var_BC, 2, 9, __vbaVarCmpGt(8, 2, 8, 00419CCCh, 000000ACh, var_19C, 2, var_19C, 00419CCCh))
  loc_0048C3CC: call __vbaVarCmpGt(var_FC, var_EC, var_DC, Var_Ret_1)
  loc_0048C3DA: call Or(var_10C, __vbaVarCmpGt(var_FC, var_EC, var_DC, Var_Ret_1))
  loc_0048C3E7: var_17C = CBool(Or(var_10C, __vbaVarCmpGt(var_FC, var_EC, var_DC, Var_Ret_1)))
  loc_0048C426: If Len(var_34) + 1 = 0 Then GoTo loc_0048CEBA
  loc_0048C42C: var_4 = &H54
  loc_0048C437: Proc_0048D730(8, 8, Len(var_34) + 1)
  loc_0048C445: var_4 = &H56
  loc_0048C44C: var_114 = &H4DC18C
  loc_0048C456: var_11C = &H4008
  loc_0048C46B: Proc_0048D1E0(9, edx, Me)
  loc_0048C470: var_64 = Proc_0048D1E0(9, edx, Me)
  loc_0048C473: var_6C = 8
  loc_0048C47A: var_124 = "ULTIMO"
  loc_0048C484: var_12C = 8
  loc_0048C4EF: Unknown_VTable_Call[eax+00000100h]
  loc_0048C504: If Len(var_34) + 1 >= 0 Then GoTo loc_0048C52C
  loc_0048C524: var_298 = Len(var_34) + 1
  loc_0048C52A: GoTo loc_0048C536
  loc_0048C52C: var_298 = 0
  loc_0048C536: 
  loc_0048C53F: var_4 = &H58
  loc_0048C559: Unknown_VTable_Call[eax+54h]
  loc_0048C56B: If Len(var_34) + 1 >= 0 Then GoTo loc_0048C590
  loc_0048C588: var_29C = Len(var_34) + 1
  loc_0048C58E: GoTo loc_0048C59A
  loc_0048C590: var_29C = 0
  loc_0048C59A: 
  loc_0048C5A3: var_114 = "ULTIMO"
  loc_0048C5AD: var_11C = 8
  loc_0048C5F9: Unknown_VTable_Call[ecx+28h]
  loc_0048C60B: If var_184 >= 0 Then GoTo loc_0048C630
  loc_0048C628: var_2A0 = var_50
  loc_0048C62E: GoTo loc_0048C63A
  loc_0048C630: var_2A0 = 0
  loc_0048C63A: 
  loc_0048C656: Unknown_VTable_Call[edx+34h]
  loc_0048C668: If var_58 >= 0 Then GoTo loc_0048C68D
  loc_0048C68B: GoTo loc_0048C697
  loc_0048C68D: var_2A4 = 0
  loc_0048C697: var_124 = &H4DC18C
  loc_0048C6A1: var_12C = &H4008
  loc_0048C6B6: Proc_0048D1E0(10, var_58, arg_C)
  loc_0048C6BB: var_74 = Proc_0048D1E0(10, var_58, arg_C)
  loc_0048C6BE: var_7C = 8
  loc_0048C6C5: var_134 = "ULTIMO"
  loc_0048C6CF: var_13C = 8
  loc_0048C6E8: 8 = 8 & "ULTIMO"
  loc_0048C750: Unknown_VTable_Call[ecx+00000100h]
  loc_0048C765: If var_190 >= 0 Then GoTo loc_0048C78D
  loc_0048C785: var_2A8 = var_19C
  loc_0048C78B: GoTo loc_0048C797
  loc_0048C78D: var_2A8 = 0
  loc_0048C797: 
  loc_0048C7C4: var_4 = &H5A
  loc_0048C7CE: var_124 = arg_10
  loc_0048C7D4: var_12C = &H4007
  loc_0048C7E9: 8 = Month(10)
  loc_0048C807: Proc_0048F4B0(2, 8, var_170)
  loc_0048C81F: Unknown_VTable_Call[eax+54h]
  loc_0048C831: If Len(var_34) + 1 >= 0 Then GoTo loc_0048C856
  loc_0048C84E: var_2AC = Len(var_34) + 1
  loc_0048C854: GoTo loc_0048C860
  loc_0048C856: var_2AC = 0
  loc_0048C860: 
  loc_0048C869: var_114 = "ULTIMO"
  loc_0048C873: var_11C = 8
  loc_0048C8BF: Unknown_VTable_Call[ecx+28h]
  loc_0048C8D1: If var_184 >= 0 Then GoTo loc_0048C8F6
  loc_0048C8EE: var_2B0 = var_50
  loc_0048C8F4: GoTo loc_0048C900
  loc_0048C8F6: var_2B0 = 0
  loc_0048C900: 
  loc_0048C91F: Unknown_VTable_Call[edx+34h]
  loc_0048C931: If var_58 >= 0 Then GoTo loc_0048C956
  loc_0048C954: GoTo loc_0048C960
  loc_0048C956: var_2B4 = 0
  loc_0048C960: var_134 = &H4DC18C
  loc_0048C96A: var_13C = &H4008
  loc_0048C978: ecx = var_58
  loc_0048C983: var_34 = 2
  loc_0048C994: Proc_0048D1E0(var_34, var_34, &H4008)
  loc_0048C999: var_94 = Proc_0048D1E0(var_34, var_34, &H4008)
  loc_0048C99F: var_9C = 8
  loc_0048C9A9: var_144 = "ULTIMO"
  loc_0048C9B3: var_14C = 8
  loc_0048C9D2: 2 = 8 & "ULTIMO"
  loc_0048CA3A: Unknown_VTable_Call[eax+00000100h]
  loc_0048CA4F: If var_190 >= 0 Then GoTo loc_0048CA77
  loc_0048CA6F: var_2B8 = var_190
  loc_0048CA75: GoTo loc_0048CA81
  loc_0048CA77: var_2B8 = 0
  loc_0048CA81: 
  loc_0048CAC5: var_4 = &H5C
  loc_0048CACF: var_124 = arg_10
  loc_0048CAD5: var_12C = &H4007
  loc_0048CAEC: 8 = Right(10, 2)
  loc_0048CB0A: Proc_0048F4B0(8, var_170, 2)
  loc_0048CB22: Unknown_VTable_Call[ecx+54h]
  loc_0048CB34: If Len(var_34) + 1 >= 0 Then GoTo loc_0048CB59
  loc_0048CB51: var_2BC = var_19C
  loc_0048CB57: GoTo loc_0048CB63
  loc_0048CB59: var_2BC = 0
  loc_0048CB63: 
  loc_0048CB66: var_180 = var_50
  loc_0048CB6C: var_114 = "ULTIMO"
  loc_0048CB76: var_11C = 8
  loc_0048CBC2: Unknown_VTable_Call[edx+28h]
  loc_0048CBD4: If var_184 >= 0 Then GoTo loc_0048CBF9
  loc_0048CBF7: GoTo loc_0048CC03
  loc_0048CBF9: var_2C0 = 0
  loc_0048CC03: 
  loc_0048CC22: Unknown_VTable_Call[eax+34h]
  loc_0048CC34: If var_58 >= 0 Then GoTo loc_0048CC59
  loc_0048CC51: var_2C4 = var_58
  loc_0048CC57: GoTo loc_0048CC63
  loc_0048CC59: var_2C4 = 0
  loc_0048CC63: var_134 = &H4DC18C
  loc_0048CC6D: var_13C = &H4008
  loc_0048CC7B: ecx = Not (IsNull(8))
  loc_0048CC86: var_34 = var_58
  loc_0048CC97: Proc_0048D1E0(var_34, &H4008, ecx)
  loc_0048CC9C: var_94 = Proc_0048D1E0(var_34, &H4008, ecx)
  loc_0048CCA2: var_9C = 8
  loc_0048CCAC: var_144 = "ULTIMO"
  loc_0048CCB6: var_14C = 8
  loc_0048CCD5: 2 = 8 & "ULTIMO"
  loc_0048CD3D: Unknown_VTable_Call[eax+00000100h]
  loc_0048CD52: If var_190 >= 0 Then GoTo loc_0048CD7A
  loc_0048CD72: var_2C8 = var_190
  loc_0048CD78: GoTo loc_0048CD84
  loc_0048CD7A: var_2C8 = 0
  loc_0048CD84: 
  loc_0048CDC8: var_4 = &H5E
  loc_0048CDCF: var_124 = 80020004h
  loc_0048CDD9: var_12C = 10
  loc_0048CDE3: var_114 = 80020004h
  loc_0048CDED: var_11C = 10
  loc_0048CE64: Unknown_VTable_Call[eax+000000ACh]
  loc_0048CE79: If Len(var_34) + 1 >= 0 Then GoTo loc_0048CEA1
  loc_0048CE99: var_2CC = Len(var_34) + 1
  loc_0048CE9F: GoTo loc_0048CEAB
  loc_0048CEA1: var_2CC = 0
  loc_0048CEAB: var_4 = &H60
  loc_0048CEB8: GoTo loc_0048CEC7
  loc_0048CEBA: var_4 = &H64
  loc_0048CEC7: var_4 = &H68
  loc_0048CED7: Set var_19C = 0
  loc_0048CEDD: GoTo loc_0048D0F7
  loc_0048CEE2: var_4 = &H6B
  loc_0048CEF1: var_38 = "SenhaMes"
  loc_0048CEFF: var_34 = "basSenhaMes"
  loc_0048CF0D: Proc_004D89D0(var_34, var_38, ecx)
  loc_0048CF12: var_1A0 = Proc_004D89D0(var_34, var_38, ecx)
  loc_0048CF31: var_2D0 = Proc_004D89D0(var_34, var_38, ecx)
  loc_0048CF3E: If Proc_004D89D0(var_34, var_38, ecx) = 0 Then GoTo loc_0048CF64
  loc_0048CF47: If Proc_004D89D0(var_34, var_38, ecx) = 0 Then GoTo loc_0048D0D7
  loc_0048CF54: If Proc_004D89D0(var_34, var_38, ecx) = 0 Then GoTo loc_0048D0E8
  loc_0048CF6B: call Err(00419CCCh, 000000ACh, var_19C, 2)
  loc_0048CF76: Set 0 = Err(00419CCCh, 000000ACh, var_19C, 2)
  loc_0048CF82: var_94 = 80020004h
  loc_0048CF8C: var_9C = 10
  loc_0048CF96: var_84 = 80020004h
  loc_0048CFA0: var_8C = 10
  loc_0048CFAA: var_74 = 80020004h
  loc_0048CFB1: var_7C = 10
  loc_0048CFB8: var_64 = 80020004h
  loc_0048CFBF: var_6C = 10
  loc_0048CFC6: call Err
  loc_0048CFD7: var_17C = Err
  loc_0048CFF3: Unknown_VTable_Call[edx+1Ch]
  loc_0048D005: If var_180 >= 0 Then GoTo loc_0048D02A
  loc_0048D028: GoTo loc_0048D034
  loc_0048D02A: var_2D4 = 0
  loc_0048D034: 
  loc_0048D060: Unknown_VTable_Call[eax+44h]
  loc_0048D072: If Not (IsNull(8)) >= 0 Then GoTo loc_0048D097
  loc_0048D08F: var_2D8 = Not (IsNull(8))
  loc_0048D095: GoTo loc_0048D0A1
  loc_0048D097: var_2D8 = 0
  loc_0048D0A1: 
  loc_0048D0D5: GoTo loc_0048D0F7
  loc_0048D0D7: var_4 = &H6F
  loc_0048D0E0: Resume
  loc_0048D0E6: GoTo loc_0048D0F7
  loc_0048D0F1: Resume
  loc_0048D0F7: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 9, Err(00419CCCh, 000000ACh, var_19C, 2), 004188D4h, 00000044h, Err(00419CCCh, 000000ACh, var_19C, 2), Err(00419CCCh, 000000ACh, var_19C, 2), 004188D4h)
  loc_0048D103: GoTo loc_0048D19D
  loc_0048D19C: Exit Sub
  loc_0048D19D: 
End Sub

Public Sub Proc_8_1_48D1E0
  Dim var_40 As Me
  Dim var_44 As Me
  loc_0048D209: var_14 = &H403510
  loc_0048D210: var_10 = 0
  loc_0048D217: var_C = 0
  loc_0048D21E: var_4 = 1
  loc_0048D225: var_4 = 2
  loc_0048D22E: On Error Resume Next
  loc_0048D234: var_4 = 6
  loc_0048D249: var_4 = 8
  loc_0048D256: var_4 = 10
  loc_0048D26C: If IsMissing(arg_C) = 0 Then GoTo loc_0048D298
  loc_0048D26E: var_4 = 11
  loc_0048D275: var_8C = "CCLSW"
  loc_0048D27F: var_94 = 8
  loc_0048D292: call __vbaVargVarCopy(00000001h, edi, esi, ebx)
  loc_0048D298: var_4 = 14
  loc_0048D2AD: Var_Ret_1 = Len(Me)
  loc_0048D2B3: var_E0 = Var_Ret_1
  loc_0048D2C9: GoTo loc_0048D2E0
  loc_0048D2CB: 
  loc_0048D2CF: var_28 = var_28 + var_DC
  loc_0048D2DC: var_28 = var_28
  loc_0048D2E0: 
  loc_0048D2EB: If var_28+var_DC > 0 Then GoTo loc_0048D47C
  loc_0048D2FB: var_BC = 00418F58h
  loc_0048D301: var_C4 = 8
  loc_0048D30B: var_4C = 1
  loc_0048D312: var_54 = 2
  loc_0048D319: var_5C = 1
  loc_0048D320: var_64 = 2
  loc_0048D363: call __vbaVarVargNofree(word ptr var_30, 2)
  loc_0048D380: var_3C = Mid$(CStr(__vbaVarVargNofree(word ptr var_30, 2)), %StkVar2, %StkVar3)
  loc_0048D398: var_74 = Chr(Asc(Mid$(Me, var_28+var_DC, 2)) xor eax)
  loc_0048D3B0: Var_Ret_2 = 8 + var_74
  loc_0048D3B7: ecx = var_74
  loc_0048D3FD: var_4 = &H12
  loc_0048D408: var_9C = var_30
  loc_0048D40F: var_A4 = &H8002
  loc_0048D429: call __vbaVarVargNofree(&H8002, var_84, Var_Ret_2)
  loc_0048D434: 2 = Len(__vbaVarVargNofree(&H8002, var_84, Var_Ret_2))
  loc_0048D43B: Var_Ret_3 = (%StkVar2 = __vbaVarVargNofree(&H8002, var_84, Var_Ret_2))
  loc_0048D446: If Var_Ret_3 = 0 Then GoTo loc_0048D457
  loc_0048D448: var_4 = &H13
  loc_0048D455: GoTo loc_0048D470
  loc_0048D457: var_4 = &H15
  loc_0048D462: var_30 = var_30 + 0001h
  loc_0048D46C: var_30 = var_30
  loc_0048D470: var_4 = &H18
  loc_0048D477: GoTo loc_0048D2CB
  loc_0048D47C: var_4 = &H1A
  loc_0048D489: var_2C = Var_Ret_2
  loc_0048D48F: GoTo loc_0048D69A
  loc_0048D494: var_4 = &H1D
  loc_0048D4A3: var_38 = "CRIPTO"
  loc_0048D4B1: var_34 = "basSenhaMes"
  loc_0048D4BF: Proc_004D89D0(var_34, var_34, var_38)
  loc_0048D4C4: var_E4 = Proc_004D89D0(var_34, var_34, var_38)
  loc_0048D4E3: var_FC = Proc_004D89D0(var_34, var_34, var_38)
  loc_0048D4F0: If Proc_004D89D0(var_34, var_34, var_38) = 0 Then GoTo loc_0048D516
  loc_0048D4F9: If Proc_004D89D0(var_34, var_34, var_38) = 0 Then GoTo loc_0048D67A
  loc_0048D506: If Proc_004D89D0(var_34, var_34, var_38) = 0 Then GoTo loc_0048D68B
  loc_0048D51D: call Err
  loc_0048D528: Set var_44 = Err
  loc_0048D52E: var_D4 = var_44
  loc_0048D534: var_7C = 80020004h
  loc_0048D53B: var_84 = 10
  loc_0048D545: var_6C = 80020004h
  loc_0048D54C: var_74 = 10
  loc_0048D553: var_5C = 80020004h
  loc_0048D55A: var_64 = 10
  loc_0048D561: var_4C = 80020004h
  loc_0048D568: var_54 = 10
  loc_0048D56F: call Err
  loc_0048D57A: Set var_40 = Err
  loc_0048D580: var_CC = var_40
  loc_0048D59C: var_40.%x3 = PropBag.ReadProperty(var_C8, %x2)
  loc_0048D5A1: var_D0 = var_40.%x3
  loc_0048D5AE: If var_40.%x3 >= 0 Then GoTo loc_0048D5D3
  loc_0048D5CB: var_100 = var_40
  loc_0048D5D1: GoTo loc_0048D5DD
  loc_0048D5D3: var_100 = 0
  loc_0048D5DD: 
  loc_0048D606: Me = var_C8
  loc_0048D60B: var_D8 = var_44
  loc_0048D618: If var_44 >= 0 Then GoTo loc_0048D63D
  loc_0048D635: var_104 = var_44
  loc_0048D63B: GoTo loc_0048D647
  loc_0048D63D: var_104 = 0
  loc_0048D647: 
  loc_0048D678: GoTo loc_0048D69A
  loc_0048D67A: var_4 = &H21
  loc_0048D683: Resume
  loc_0048D689: GoTo loc_0048D69A
  loc_0048D694: Resume
  loc_0048D69A: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_44, 004188D4h, 00000044h, 2, var_44, 004188D4h)
  loc_0048D6A5: GoTo loc_0048D703
  loc_0048D6AA: eax = 0 And 00000004h
  loc_0048D702: Exit Sub
  loc_0048D703: 
  loc_0048D70C: Exit Sub
End Sub

Public Sub Proc_8_2_48D730
  Dim var_48 As Me
  loc_0048D759: var_14 = &H403630
  loc_0048D760: var_10 = 0
  loc_0048D767: var_C = 0
  loc_0048D76E: var_4 = 1
  loc_0048D775: var_4 = 2
  loc_0048D77E: On Error Resume Next
  loc_0048D784: var_4 = 5
  loc_0048D794: Proc_0048DDD0(var_58, edx, ecx)
  loc_0048D79D: var_58 = 0
  loc_0048D7B7: var_4 = 8
  loc_0048D7C4: var_4 = 10
  loc_0048D7D0: If word ptr var_34 > 0 Then GoTo loc_0048D9E8
  loc_0048D7D6: var_4 = 12
  loc_0048D7E7: ecx = 00418F58h
  loc_0048D80D: var_128 = &H4DC19C
  loc_0048D817: GoTo loc_0048D823
  loc_0048D819: var_128 = &H4DC19C
  loc_0048D823: 
  loc_0048D82B: var_100 = &H4DC19C
  loc_0048D845: call basSenhaMes.VTable_000006FC(&H4DC19C, var_34, var_58, 004DC188h, 00000001h, edi, esi, ebx, ebx)
  loc_0048D84D: var_104 = basSenhaMes.VTable_000006FC(&H4DC19C, var_34, var_58, 004DC188h, 00000001h, edi, esi, ebx, ebx)
  loc_0048D85A: If basSenhaMes.VTable_000006FC(&H4DC19C, var_34, var_58, 004DC188h, 00000001h, edi, esi, ebx, ebx) >= 0 Then GoTo loc_0048D882
  loc_0048D87A: var_12C = basSenhaMes.VTable_000006FC(&H4DC19C, var_34, var_58, 004DC188h, 00000001h, edi, esi, ebx, ebx)
  loc_0048D880: GoTo loc_0048D88C
  loc_0048D882: var_12C = 0
  loc_0048D8AC: var_130 = &H4DC19C
  loc_0048D8B6: GoTo loc_0048D8C2
  loc_0048D8B8: var_130 = &H4DC19C
  loc_0048D8C2: 
  loc_0048D8CA: var_100 = &H4DC19C
  loc_0048D8D0: var_C0 = 80020004h
  loc_0048D8DA: var_C8 = 10
  loc_0048D8E4: var_B0 = 1
  loc_0048D8EE: var_B8 = 2
  loc_0048D965: frmSenhaMes.Show 4312000, 1788
  loc_0048D97A: If basSenhaMes.VTable_000006FC(&H4DC19C, var_34, var_58, 004DC188h, 00000001h, edi, esi, ebx, ebx) >= 0 Then GoTo loc_0048D9A2
  loc_0048D9A0: GoTo loc_0048D9AC
  loc_0048D9A2: var_134 = 0
  loc_0048D9AC: var_4 = &H12
  loc_0048D9C6: If (5095808 <> var_58) <> 0 Then GoTo loc_0048D9CA
  loc_0048D9C8: GoTo loc_0048D9E8
  loc_0048D9CA: var_4 = &H18
  loc_0048D9D5: var_34 = var_34 + 0001h
  loc_0048D9DF: var_34 = var_34
  loc_0048D9E3: GoTo loc_0048D7C4
  loc_0048D9E8: var_4 = &H1C
  loc_0048D9F4: If var_34+0001h <= 0 Then GoTo loc_0048DB0E
  loc_0048D9FA: var_4 = &H1E
  loc_0048DA01: call Beep(0041BD10h, 000002B0h)
  loc_0048DA07: var_4 = &H20
  loc_0048DA14: var_58 = Chr(13)
  loc_0048DA1A: var_A0 = 80020004h
  loc_0048DA24: var_A8 = 10
  loc_0048DA2E: var_90 = 80020004h
  loc_0048DA38: var_98 = 10
  loc_0048DA42: var_D0 = "Senha do Mês"
  loc_0048DA4C: var_D8 = 8
  loc_0048DA68: var_B0 = "Senha INCORRETA."
  loc_0048DA72: var_B8 = 8
  loc_0048DA7C: var_C0 = "Não será possível acessar o Sistema"
  loc_0048DA86: var_C8 = 8
  loc_0048DACF: MsgBox 2 & "Não será possível acessar o Sistema" & "Não será possível acessar o Sistema", 48, 8, 10, 10
  loc_0048DB01: var_4 = &H22
  loc_0048DB08: End
  loc_0048DB0E: GoTo loc_0048DD19
  loc_0048DB13: var_4 = &H27
  loc_0048DB22: var_40 = "PedeSenha"
  loc_0048DB30: var_3C = "basSenhaMes"
  loc_0048DB3E: Proc_004D89D0(var_3C, var_40, ecx)
  loc_0048DB43: var_110 = Proc_004D89D0(var_3C, var_40, ecx)
  loc_0048DB62: var_138 = Proc_004D89D0(var_3C, var_40, ecx)
  loc_0048DB6F: If Proc_004D89D0(var_3C, var_40, ecx) = 0 Then GoTo loc_0048DB95
  loc_0048DB78: If Proc_004D89D0(var_3C, var_40, ecx) = 0 Then GoTo loc_0048DCF9
  loc_0048DB85: If Proc_004D89D0(var_3C, var_40, ecx) = 0 Then GoTo loc_0048DD0A
  loc_0048DB9C: call Err(10)
  loc_0048DBA7: Set var_48 = Err(10)
  loc_0048DBAD: var_108 = var_48
  loc_0048DBB3: var_80 = 80020004h
  loc_0048DBBA: var_88 = 10
  loc_0048DBC4: var_70 = 80020004h
  loc_0048DBCB: var_78 = 10
  loc_0048DBD2: var_60 = 80020004h
  loc_0048DBD9: var_68 = 10
  loc_0048DBE0: var_50 = 80020004h
  loc_0048DBEE: call Err
  loc_0048DBFF: var_100 = Err
  loc_0048DC1B: Me.%x3 = PropBag.ReadProperty(var_FC, %x2)
  loc_0048DC2D: If basSenhaMes.VTable_000006FC(&H4DC19C, var_34, 10, 004DC188h, 00000001h, edi, esi, ebx, ebx) >= 0 Then GoTo loc_0048DC52
  loc_0048DC50: GoTo loc_0048DC5C
  loc_0048DC52: var_13C = 0
  loc_0048DC5C: 
  loc_0048DC85: Me = var_FC
  loc_0048DC8A: var_10C = var_48
  loc_0048DC97: If var_48 >= 0 Then GoTo loc_0048DCBC
  loc_0048DCB4: var_140 = var_48
  loc_0048DCBA: GoTo loc_0048DCC6
  loc_0048DCBC: var_140 = 0
  loc_0048DCC6: 
  loc_0048DCF7: GoTo loc_0048DD19
  loc_0048DCF9: var_4 = &H2B
  loc_0048DD02: Resume
  loc_0048DD08: GoTo loc_0048DD19
  loc_0048DD13: Resume
  loc_0048DD19: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_48, 004188D4h, 00000044h, 10, var_48, 004188D4h)
  loc_0048DD24: GoTo loc_0048DD8C
  loc_0048DD29: ecx = 0 And 00000004h
  loc_0048DD8B: Exit Sub
  loc_0048DD8C: 
  loc_0048DD95: Exit Sub
End Sub

Public Sub Proc_8_3_48DDD0
  Dim var_C4 As Me
  Dim var_E4 As Me
  Dim var_68+var_1F0+var_1F8-00000001h+var_134-00000001h+var_208-00000001h-00000001h As Me
  Dim var_A4 As Me
  loc_0048DDF9: var_14 = &H403790
  loc_0048DE00: var_10 = 0
  loc_0048DE07: var_C = 0
  loc_0048DE20: Dim var_40(19) As Integer
  loc_0048DE31: Dim var_5C(19) As Integer
  loc_0048DE37: var_4 = 2
  loc_0048DE40: On Error Resume Next
  loc_0048DE46: var_4 = 6
  loc_0048DE4D: var_AC = 2
  loc_0048DE57: var_B4 = 2
  loc_0048DE64: var_13C = arg_C
  loc_0048DE6A: var_144 = &H4008
  loc_0048DE98: Var_Ret_1 = CInt(Mid$(&H4008, 9, 2))
  loc_0048DE9E: var_74 = Var_Ret_1
  loc_0048DEC2: var_4 = 8
  loc_0048DEC9: var_AC = 2
  loc_0048DED3: var_B4 = 2
  loc_0048DEE0: var_13C = arg_C
  loc_0048DEE6: var_144 = &H4008
  loc_0048DF14: Var_Ret_2 = CInt(Mid$(&H4008, 11, 2))
  loc_0048DF1A: var_64 = Var_Ret_2
  loc_0048DF3E: var_4 = 11
  loc_0048DF48: var_13C = arg_C
  loc_0048DF4E: var_144 = &H4008
  loc_0048DF68: 2 = Left(&H4008, 4)
  loc_0048DF75: Var_Ret_3 = CInt(2)
  loc_0048DF7B: var_70 = Var_Ret_3
  loc_0048DF98: var_4 = 14
  loc_0048DFA3: Var_Ret_1 = Var_Ret_1 - 0009h
  loc_0048DFAD: var_AC = Var_Ret_1
  loc_0048DFB4: var_B4 = 2
  loc_0048DFC1: var_14C = Var_Ret_1
  loc_0048DFC7: var_154 = &H4002
  loc_0048DFD8: setl dl
  loc_0048DFE4: var_144 = 11
  loc_0048E00A: var_C4 = IIf(&H4008, &H4002, 2)
  loc_0048E01D: var_94 = CInt(2)
  loc_0048E044: var_4 = 16
  loc_0048E05C: var_4 = &H12
  loc_0048E071: Var_Ret_4 = Len(arg_C)
  loc_0048E077: var_1F4 = Var_Ret_4
  loc_0048E08D: GoTo loc_0048E0A4
  loc_0048E08F: 
  loc_0048E093: var_68 = var_68 + var_1F0
  loc_0048E0A0: var_68 = var_68
  loc_0048E0A4: 
  loc_0048E0AF: If var_68+var_1F0 > 0 Then GoTo loc_0048E20D
  loc_0048E0B5: var_4 = &H14
  loc_0048E0BC: var_AC = 1
  loc_0048E0C6: var_B4 = 2
  loc_0048E0D3: var_13C = arg_C
  loc_0048E0D9: var_144 = &H4008
  loc_0048E0FD: var_C4 = Mid$(&H4008, var_68+var_1F0, 2)
  loc_0048E109: var_16C = 00418F58h
  loc_0048E10F: var_174 = 8
  loc_0048E120: Var_Ret_5 = CInt(Mid$(&H4008, var_68+var_1F0, 2))
  loc_0048E126: Var_Ret_5 = Var_Ret_5 + Mid$(&H4008, var_68+var_1F0, 2)
  loc_0048E133: var_CC = Var_Ret_5
  loc_0048E13A: var_D4 = 2
  loc_0048E154: var_E4 = Right(2, 1)
  loc_0048E16F: var_F4 = 8 & Var_Ret_5
  loc_0048E176: var_E4 = var_F4
  loc_0048E1BF: var_4 = &H16
  loc_0048E1CE: If Mid$(&H4008, var_68+var_1F0, 2) <> 0 Then GoTo loc_0048E1E2
  loc_0048E1D0: var_4 = &H18
  loc_0048E1E0: GoTo loc_0048E201
  loc_0048E1E2: var_4 = &H1C
  loc_0048E1FA: var_94 = var_C4 + 0001h
  loc_0048E201: var_4 = &H20
  loc_0048E208: GoTo loc_0048E08F
  loc_0048E20D: var_4 = &H22
  loc_0048E21D: ecx = var_E4
  loc_0048E223: var_4 = &H24
  loc_0048E22A: var_14C = &H418F58
  loc_0048E234: var_154 = 8
  loc_0048E24A: ecx = &H4002
  loc_0048E253: var_13C = arg_C
  loc_0048E259: var_144 = &H4008
  loc_0048E278: Proc_0048F850(&H4008, 2, &H4008.QueryInterface)
  loc_0048E284: Me.QueryInterface = CInt(2)
  loc_0048E28A: var_6C = Proc_0048F850(&H4008, 2, &H4008.QueryInterface)
  loc_0048E2A7: var_4 = &H26
  loc_0048E2B3: If Proc_0048F850(&H4008, 2, &H4008.QueryInterface) <> 0 Then GoTo loc_0048E2C2
  loc_0048E2B5: var_4 = &H27
  loc_0048E2C2: var_4 = &H2C
  loc_0048E2D7: Var_Ret_6 = Len(arg_C)
  loc_0048E2DD: var_1FC = Var_Ret_6
  loc_0048E2F3: GoTo loc_0048E30A
  loc_0048E2F5: 
  loc_0048E2F9: var_68+var_1F0 = var_68+var_1F0 + var_1F8
  loc_0048E306: var_68 = var_68+var_1F0
  loc_0048E30A: 
  loc_0048E315: If var_68+var_1F0+var_1F8 > 0 Then GoTo loc_0048E3F6
  loc_0048E31B: var_4 = &H2E
  loc_0048E322: var_AC = 1
  loc_0048E32C: var_B4 = 2
  loc_0048E339: var_13C = arg_C
  loc_0048E33F: var_144 = &H4008
  loc_0048E363: Me.QueryInterface = Mid$(var_68+var_1F0+var_1F8, 2, vbEmpty)
  loc_0048E36D: var_68+var_1F0+var_1F8 = var_68+var_1F0+var_1F8 - 00000001h
  loc_0048E370: var_1E0 = var_68+var_1F0+var_1F8
  loc_0048E37D: If  Then GoTo loc_0048E38B
  loc_0048E37F: var_228 = 0
  loc_0048E389: GoTo loc_0048E397
  loc_0048E38B: Err.Raise
  loc_0048E397: 
  loc_0048E3A5: var_98 = CStr(Me.QueryInterface)
  loc_0048E3EA: var_4 = &H30
  loc_0048E3F1: GoTo loc_0048E2F5
  loc_0048E3F6: var_4 = &H33
  loc_0048E3FD: var_BC = 0
  loc_0048E407: var_C4 = 11
  loc_0048E411: var_AC = FFFFFFFFh
  loc_0048E41B: var_B4 = 11
  loc_0048E448: If var_4DC000 <> 0 Then GoTo loc_0048E452
  loc_0048E46D: Var_Ret_7 = CDbl((Var_Ret_1 / 2))
  loc_0048E473: fstp real8 ptr var_23C
  loc_0048E47D: var_240 = Var_Ret_1
  loc_0048E489: fstp real8 ptr var_248
  loc_0048E49C: If var_4DC000 <> 0 Then GoTo loc_0048E4A6
  loc_0048E4C1: call __vbaFPInt(var_403A10, var_403A14, var_403A14, var_E4, var_F4, var_F4, var_F4, var_F4, var_F4)
  loc_0048E4CD: fcomp real8 ptr var_23C
  loc_0048E4D8: If Err.Number = 0 Then GoTo loc_0048E4E6
  loc_0048E4DA: var_24C = 1
  loc_0048E4E4: GoTo loc_0048E4F0
  loc_0048E4E6: var_24C = 0
  loc_0048E4F0: 
  loc_0048E4FF: var_144 = 11
  loc_0048E525: 2 = IIf(&H4008, 2, Me.QueryInterface)
  loc_0048E532: Var_Ret_8 = 2
  loc_0048E538: var_28 = Var_Ret_8
  loc_0048E563: var_4 = &H36
  loc_0048E56E: var_7C = Proc_0048F850(&H4008, 2, &H4008.QueryInterface)
  loc_0048E572: var_4 = &H38
  loc_0048E579: var_EC = 1
  loc_0048E583: var_F4 = 2
  loc_0048E599: var_DC = Len(arg_C)
  loc_0048E59F: var_E4 = 3
  loc_0048E5AC: var_16C = Var_Ret_8
  loc_0048E5B2: var_174 = &H400B
  loc_0048E5D8: var_104 = IIf(8, 3, 2)
  loc_0048E5EB: var_204 = CInt(2)
  loc_0048E5F2: var_11C = FFFFFFFFh
  loc_0048E5FC: var_124 = 2
  loc_0048E606: var_10C = 1
  loc_0048E610: var_114 = 2
  loc_0048E61D: var_19C = Var_Ret_8
  loc_0048E623: var_1A4 = &H400B
  loc_0048E649: var_134 = IIf(&H400B, 2, 2)
  loc_0048E656: var_134 = CInt(%StkVar2)
  loc_0048E65C: var_200 = var_134
  loc_0048E66F: var_BC = Len(arg_C)
  loc_0048E675: var_C4 = 3
  loc_0048E67F: var_AC = 1
  loc_0048E689: var_B4 = 2
  loc_0048E696: var_13C = Var_Ret_8
  loc_0048E69C: var_144 = &H400B
  loc_0048E6C2: 2 = IIf(&H4008, 2, Me.QueryInterface)
  loc_0048E6CF: 2 = CInt(%StkVar2)
  loc_0048E723: GoTo loc_0048E73A
  loc_0048E725: 
  loc_0048E729: var_68+var_1F0+var_1F8-00000001h = var_68+var_1F0+var_1F8-00000001h + var_134
  loc_0048E736: var_68 = var_68+var_1F0+var_1F8-00000001h
  loc_0048E73A: 
  loc_0048E741: sar cx, 0Fh
  loc_0048E750: sar dx, 0Fh
  loc_0048E75E: If var_134 xor var_68 > 0 Then GoTo loc_0048E867
  loc_0048E764: var_4 = &H3A
  loc_0048E76F: var_68+var_1F0+var_1F8-00000001h+var_134 = var_68+var_1F0+var_1F8-00000001h+var_134 - 00000001h
  loc_0048E772: var_1E0 = var_68+var_1F0+var_1F8-00000001h+var_134
  loc_0048E77F: If  Then GoTo loc_0048E78D
  loc_0048E781: var_250 = 0
  loc_0048E78B: GoTo loc_0048E799
  loc_0048E78D: Err.Raise
  loc_0048E799: 
  loc_0048E7AA: var_4 = &H3C
  loc_0048E7B1: var_BC = 2
  loc_0048E7BB: var_C4 = 2
  loc_0048E7C9: Proc_0048F850(&H4008, 2, &H4008.QueryInterface) = Proc_0048F850(&H4008, 2, &H4008.QueryInterface) + 0001h
  loc_0048E7D3: var_AC = Proc_0048F850(&H4008, 2, &H4008.QueryInterface)
  loc_0048E7DA: var_B4 = 2
  loc_0048E7EB: setl dl
  loc_0048E7F7: var_144 = 11
  loc_0048E81D: 2 = IIf(&H4008, 2, Me.QueryInterface)
  loc_0048E82A: 2 = CInt(2)
  loc_0048E85B: var_4 = &H3E
  loc_0048E862: GoTo loc_0048E725
  loc_0048E867: var_4 = &H41
  loc_0048E87C: var_4 = &H43
  loc_0048E891: Var_Ret_9 = Len(arg_C)
  loc_0048E897: var_20C = Var_Ret_9
  loc_0048E8AD: GoTo loc_0048E8C4
  loc_0048E8AF: 
  loc_0048E8B3: var_68+var_1F0+var_1F8-00000001h+var_134-00000001h = var_68+var_1F0+var_1F8-00000001h+var_134-00000001h + var_208
  loc_0048E8C0: var_68 = var_68+var_1F0+var_1F8-00000001h+var_134-00000001h
  loc_0048E8C4: 
  loc_0048E8CF: If var_68+var_1F0+var_1F8-00000001h+var_134-00000001h+var_208 > 0 Then GoTo loc_0048E9EC
  loc_0048E8D5: var_4 = &H45
  loc_0048E8DF: var_14C = 00418F58h
  loc_0048E8E5: var_154 = 8
  loc_0048E8F3: var_68+var_1F0+var_1F8-00000001h+var_134-00000001h+var_208 = var_68+var_1F0+var_1F8-00000001h+var_134-00000001h+var_208 - 00000001h
  loc_0048E8F6: var_1E0 = var_68+var_1F0+var_1F8-00000001h+var_134-00000001h+var_208
  loc_0048E903: If  Then GoTo loc_0048E911
  loc_0048E905: var_254 = 0
  loc_0048E90F: GoTo loc_0048E91D
  loc_0048E911: Err.Raise
  loc_0048E91D: 
  loc_0048E921: var_68+var_1F0+var_1F8-00000001h+var_134-00000001h+var_208-00000001h = var_68+var_1F0+var_1F8-00000001h+var_134-00000001h+var_208-00000001h - 00000001h
  loc_0048E924: var_1E4 = var_68+var_1F0+var_1F8-00000001h+var_134-00000001h+var_208-00000001h
  loc_0048E931: If  Then GoTo loc_0048E93F
  loc_0048E933: var_258 = 0
  loc_0048E93D: GoTo loc_0048E94B
  loc_0048E93F: Err.Raise
  loc_0048E94B: 
  loc_0048E961: edx+ecx*2 = edx+ecx*2 * esi+eax*2
  loc_0048E973: var_B4 = 2
  loc_0048E98D: Me.QueryInterface = Right(1, 2)
  loc_0048E9A8: 2 = 2 & ""
  loc_0048E9AF: ecx = Me.QueryInterface
  loc_0048E9BA: var_78 = 2
  loc_0048E9E0: var_4 = &H47
  loc_0048E9E7: GoTo loc_0048E8AF
  loc_0048E9EC: var_4 = &H4A
  loc_0048E9F3: var_AC = 1
  loc_0048E9FD: var_B4 = 2
  loc_0048EA0A: var_13C = var_78
  loc_0048EA10: var_144 = &H4008
  loc_0048EA31: Me.QueryInterface = Mid$(1, 2, 2)
  loc_0048EA45: var_98 = CStr(Me.QueryInterface)
  loc_0048EA52: fstp real8 ptr var_1D4
  loc_0048EA58: var_CC = 1
  loc_0048EA62: var_D4 = 2
  loc_0048EA6F: var_15C = var_78
  loc_0048EA75: var_164 = &H4008
  loc_0048EA96: 3 = Mid$(&H4008, 2, 2)
  loc_0048EAAA: var_9C = CStr(3)
  loc_0048EAB7: fstp real8 ptr var_1DC
  loc_0048EAC9: fstp real8 ptr var_EC
  loc_0048EAD9: var_F4 = 5
  loc_0048EAF3: var_104 = Right(2, 1)
  loc_0048EB00: ecx = var_104
  loc_0048EB0B: ecx = var_104
  loc_0048EB5F: var_4 = &H4C
  loc_0048EB66: var_AC = 1
  loc_0048EB70: var_B4 = 2
  loc_0048EB7D: var_13C = var_78
  loc_0048EB83: var_144 = &H4008
  loc_0048EBA4: Me.QueryInterface = Mid$(3, 2, var_104)
  loc_0048EBB8: var_98 = CStr(Me.QueryInterface)
  loc_0048EBC5: fstp real8 ptr var_1D4
  loc_0048EBCB: var_CC = 1
  loc_0048EBD5: var_D4 = 2
  loc_0048EBE2: var_15C = var_78
  loc_0048EBE8: var_164 = &H4008
  loc_0048EC09: 3 = Mid$(&H4008, 4, 2)
  loc_0048EC1D: var_9C = CStr(3)
  loc_0048EC2A: fstp real8 ptr var_1DC
  loc_0048EC39: var_194 = 8
  loc_0048EC4F: fstp real8 ptr var_EC
  loc_0048EC5F: var_F4 = 5
  loc_0048EC79: var_104 = Right(2, 1)
  loc_0048EC94: 2 = 8 & 8
  loc_0048ECA6: ecx = 2
  loc_0048ED01: var_4 = &H4E
  loc_0048ED11: var_164 = 8
  loc_0048ED1B: var_AC = 4
  loc_0048ED25: var_B4 = 2
  loc_0048ED32: var_13C = var_78
  loc_0048ED38: var_144 = &H4008
  loc_0048ED59: Me.QueryInterface = Mid$(5, 2, 8)
  loc_0048ED74: 2 = 2 & var_78
  loc_0048ED7B: ecx = &H4008
  loc_0048ED86: ecx = Me.QueryInterface
  loc_0048EDAC: var_4 = &H50
  loc_0048EDB3: var_AC = 1
  loc_0048EDBD: var_B4 = 2
  loc_0048EDCA: var_13C = var_78
  loc_0048EDD0: var_144 = &H4008
  loc_0048EDF1: Me.QueryInterface = Mid$(9, 2, Me.QueryInterface)
  loc_0048EE05: var_98 = CStr(Me.QueryInterface)
  loc_0048EE12: fstp real8 ptr var_1D4
  loc_0048EE18: var_CC = 1
  loc_0048EE22: var_D4 = 2
  loc_0048EE2F: var_15C = var_78
  loc_0048EE35: var_164 = &H4008
  loc_0048EE56: 3 = Mid$(&H4008, 10, 2)
  loc_0048EE6A: var_9C = CStr(3)
  loc_0048EE77: fstp real8 ptr var_1DC
  loc_0048EE86: var_194 = 8
  loc_0048EE9C: fstp real8 ptr var_EC
  loc_0048EEAC: var_F4 = 5
  loc_0048EEC6: var_104 = Right(2, 1)
  loc_0048EEE1: 2 = 8 & 8
  loc_0048EEE8: ecx = 8
  loc_0048EEF3: ecx = var_104
  loc_0048EF4E: var_4 = &H52
  loc_0048EF55: var_AC = 1
  loc_0048EF5F: var_B4 = 2
  loc_0048EF6C: var_13C = var_78
  loc_0048EF72: var_144 = &H4008
  loc_0048EF93: Me.QueryInterface = Mid$(11, 2, var_104)
  loc_0048EFA7: var_98 = CStr(Me.QueryInterface)
  loc_0048EFB4: fstp real8 ptr var_1D4
  loc_0048EFBA: var_CC = 1
  loc_0048EFC4: var_D4 = 2
  loc_0048EFD1: var_15C = var_78
  loc_0048EFD7: var_164 = &H4008
  loc_0048EFF8: 3 = Mid$(&H4008, 12, 2)
  loc_0048F00C: var_9C = CStr(3)
  loc_0048F019: fstp real8 ptr var_1DC
  loc_0048F028: var_194 = 8
  loc_0048F03E: fstp real8 ptr var_EC
  loc_0048F04E: var_F4 = 5
  loc_0048F083: 2 = 8 & 8
  loc_0048F08A: ecx = 8
  loc_0048F095: ecx = Right(2, 1)
  loc_0048F0F0: var_4 = &H54
  loc_0048F100: var_144 = 8
  loc_0048F116: var_8C = &H4008
  loc_0048F11C: GoTo loc_0048F36C
  loc_0048F121: var_4 = &H57
  loc_0048F133: var_9C = "GeraSenhaMetaNEW"
  loc_0048F144: var_98 = "basSenhaMes"
  loc_0048F158: Proc_004D89D0(var_9C, edx, var_98)
  loc_0048F15D: var_210 = Proc_004D89D0(var_9C, edx, var_98)
  loc_0048F182: var_25C = Proc_004D89D0(var_9C, edx, var_98)
  loc_0048F18F: If Proc_004D89D0(var_9C, edx, var_98) = 0 Then GoTo loc_0048F1B5
  loc_0048F198: If Proc_004D89D0(var_9C, edx, var_98) = 0 Then GoTo loc_0048F34C
  loc_0048F1A5: If Proc_004D89D0(var_9C, edx, var_98) = 0 Then GoTo loc_0048F35D
  loc_0048F1BC: call Err(Me.QueryInterface, Me.QueryInterface, 3, 2)
  loc_0048F1CA: Set var_A4 = Err(Me.QueryInterface, Me.QueryInterface, 3, 2)
  loc_0048F1D0: var_1E8 = var_A4
  loc_0048F1D6: var_DC = 80020004h
  loc_0048F1E0: var_E4 = 10
  loc_0048F1EA: var_CC = 80020004h
  loc_0048F1F4: var_D4 = 10
  loc_0048F1FE: var_BC = 80020004h
  loc_0048F208: var_C4 = 10
  loc_0048F212: var_AC = 80020004h
  loc_0048F21C: var_B4 = 10
  loc_0048F226: call Err
  loc_0048F23A: var_1E0 = Err
  loc_0048F256: Me.%x3 = PropBag.ReadProperty(var_1C8, %x2)
  loc_0048F25B: var_1E4 = var_68+var_1F0+var_1F8-00000001h+var_134-00000001h+var_208-00000001h-00000001h
  loc_0048F268: If  Then GoTo loc_0048F28D
  loc_0048F285: var_260 = var_68+var_1F0+var_1F8-00000001h+var_134-00000001h+var_208-00000001h-00000001h
  loc_0048F28B: GoTo loc_0048F297
  loc_0048F28D: var_260 = 0
  loc_0048F297: 
  loc_0048F2C9: Me = var_1C8
  loc_0048F2CE: var_1EC = var_A4
  loc_0048F2DB: If var_A4 >= 0 Then GoTo loc_0048F300
  loc_0048F2F8: var_264 = var_A4
  loc_0048F2FE: GoTo loc_0048F30A
  loc_0048F300: var_264 = 0
  loc_0048F30A: 
  loc_0048F34A: GoTo loc_0048F36C
  loc_0048F34C: var_4 = &H5B
  loc_0048F355: Resume
  loc_0048F35B: GoTo loc_0048F36C
  loc_0048F35D: var_4 = &H5D
  loc_0048F366: Resume
  loc_0048F36C: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 004188D4h, 00000044h, 2, Me.QueryInterface, 004188D4h, 00000044h, 2)
  loc_0048F378: GoTo loc_0048F410
  loc_0048F380: edx = 0 And 00000004h
  loc_0048F40F: Exit Sub
  loc_0048F410: 
  loc_0048F41C: var_1C8 = var_40
  loc_0048F434: var_1CC = var_5C
  loc_0048F45E: Exit Sub
End Sub

Public Sub Proc_8_4_48F4B0
  Dim var_3C As Me
  Dim var_40 As Me
  loc_0048F4D9: var_14 = &H403A18
  loc_0048F4E0: var_10 = 0
  loc_0048F4E7: var_C = 0
  loc_0048F4EE: var_4 = 1
  loc_0048F4F5: var_4 = 2
  loc_0048F4FE: On Error Resume Next
  loc_0048F504: var_4 = 4
  loc_0048F50B: var_88 = &H41CCE8
  loc_0048F515: var_90 = 8
  loc_0048F54D: var_F0 = String$(word ptr [ecx], 8)
  loc_0048F553: var_34 = 0
  loc_0048F563: var_60 = 8
  loc_0048F57C: var_68 = Format$(arg_C, 8)
  loc_0048F57F: var_70 = 8
  loc_0048F58C: var_30 = 8
  loc_0048F5AE: GoTo loc_0048F7B0
  loc_0048F5B3: var_4 = 7
  loc_0048F5C2: var_38 = "StrZero"
  loc_0048F5D0: ecx = "basSenhaMes"
  loc_0048F5DE: Proc_004D89D0(var_38, edx, 0)
  loc_0048F5E3: var_D8 = Proc_004D89D0(var_38, edx, 0)
  loc_0048F602: var_F4 = Proc_004D89D0(var_38, edx, 0)
  loc_0048F60F: If Proc_004D89D0(var_38, edx, 0) = 0 Then GoTo loc_0048F635
  loc_0048F618: If Proc_004D89D0(var_38, edx, 0) = 0 Then GoTo loc_0048F790
  loc_0048F625: If Proc_004D89D0(var_38, edx, 0) = 0 Then GoTo loc_0048F7A1
  loc_0048F63C: call Err(0, var_38, 8, 00000001h, 00000001h, 00000001h)
  loc_0048F647: Set var_40 = Err(0, var_38, 8, 00000001h, 00000001h, 00000001h)
  loc_0048F64D: var_D0 = var_40
  loc_0048F653: var_78 = 80020004h
  loc_0048F65A: var_80 = 10
  loc_0048F661: var_68 = 80020004h
  loc_0048F668: var_70 = 10
  loc_0048F66F: var_58 = 80020004h
  loc_0048F676: var_60 = 10
  loc_0048F67D: var_48 = 80020004h
  loc_0048F684: var_50 = 10
  loc_0048F68B: call Err
  loc_0048F696: Set var_3C = Err
  loc_0048F69C: var_C8 = var_3C
  loc_0048F6B8: var_3C.%x3 = PropBag.ReadProperty(var_C4, %x2)
  loc_0048F6BD: var_CC = var_3C.%x3
  loc_0048F6CA: If var_3C.%x3 >= 0 Then GoTo loc_0048F6EF
  loc_0048F6E7: var_F8 = var_3C.%x3
  loc_0048F6ED: GoTo loc_0048F6F9
  loc_0048F6EF: var_F8 = 0
  loc_0048F6F9: 
  loc_0048F71F: Me = var_C4
  loc_0048F724: var_D4 = var_40
  loc_0048F731: If var_40 >= 0 Then GoTo loc_0048F756
  loc_0048F74E: var_FC = var_40
  loc_0048F754: GoTo loc_0048F760
  loc_0048F756: var_FC = 0
  loc_0048F760: 
  loc_0048F78E: GoTo loc_0048F7B0
  loc_0048F790: var_4 = 11
  loc_0048F799: Resume
  loc_0048F79F: GoTo loc_0048F7B0
  loc_0048F7AA: Resume
  loc_0048F7B0: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_40, 004188D4h, 00000044h, 10, var_40, 004188D4h)
  loc_0048F7BB: GoTo loc_0048F812
  loc_0048F7C0: edx = 0 And 00000004h
  loc_0048F811: Exit Sub
  loc_0048F812: Exit Sub
End Sub

Public Sub Proc_8_5_48F850
  Dim var_50 As Me
  Dim var_54 As Me
  loc_0048F879: var_14 = &H403AB8
  loc_0048F880: var_10 = 0
  loc_0048F887: var_C = 0
  loc_0048F88E: var_4 = 1
  loc_0048F895: var_4 = 2
  loc_0048F89E: On Error Resume Next
  loc_0048F8A4: var_4 = 6
  loc_0048F8B1: var_4 = 8
  loc_0048F8BE: var_4 = 10
  loc_0048F8E0: call __vbaVarVargNofree(00000001h, edi, esi, ebx)
  loc_0048F8EB: var_64 = Len(__vbaVarVargNofree(00000001h, edi, esi, ebx))
  loc_0048F8F2: var_64 = CInt(%StkVar2)
  loc_0048F8F8: var_44 = var_64
  loc_0048F8FC: GoTo loc_0048F913
  loc_0048F8FE: 
  loc_0048F902: var_64 = var_64 + var_EC
  loc_0048F90F: var_44 = var_64
  loc_0048F913: 
  loc_0048F91E: If var_64+var_EC < 0 Then GoTo loc_0048FA6F
  loc_0048F924: var_4 = 12
  loc_0048F92B: var_5C = 1
  loc_0048F958: var_48 = CStr(Mid$(arg_C, var_64+var_EC, var_64+var_EC))
  loc_0048F975: var_114 = var_10C
  loc_0048F9BC: var_24 = var_24 + var_40
  loc_0048F9C6: var_24 = var_24
  loc_0048F9CA: var_4 = 16
  loc_0048F9DF: var_6C = var_38 + 0001h
  loc_0048F9E3: var_74 = 2
  loc_0048F9EA: var_5C = 2
  loc_0048F9F1: var_64 = 2
  loc_0048F9FF: setz dl
  loc_0048FA0B: var_A4 = 11
  loc_0048FA2B: var_84 = IIf(11, var_64+var_EC, 2)
  loc_0048FA3E: var_38 = CInt(0)
  loc_0048FA63: var_4 = &H12
  loc_0048FA6A: GoTo loc_0048F8FE
  loc_0048FA6F: var_4 = &H15
  loc_0048FA80: idiv cx
  loc_0048FA87: var_4 = &H17
  loc_0048FA92: 000Bh = 000Bh - var_3C
  loc_0048FAA0: var_4 = &H19
  loc_0048FAA7: var_AC = &H41CD08
  loc_0048FAB1: var_B4 = 8
  loc_0048FAC4: var_64+var_EC = 8
  loc_0048FACD: var_9C = 11
  loc_0048FAD3: var_A4 = &H4002
  loc_0048FAF2: var_7C = Format$(11, var_64+var_EC)
  loc_0048FAF5: var_84 = 8
  loc_0048FAFF: var_CC = &H4185A8
  loc_0048FB09: var_D4 = 8
  loc_0048FB1C: ecx = 8
  loc_0048FB29: setnle al
  loc_0048FB35: setz cl
  loc_0048FB3A: ax = ax Or cx
  loc_0048FB44: setz dl
  loc_0048FB49: ax = ax Or cx Or dx
  loc_0048FB53: var_C4 = 11
  loc_0048FB76: var_94 = IIf(11, 2, 8)
  loc_0048FBB5: var_4 = &H1B
  loc_0048FBC0: var_9C = CInt(1)
  loc_0048FBC7: var_A4 = 2
  loc_0048FBDA: var_34 = 11
  loc_0048FBE0: GoTo loc_0048FDF7
  loc_0048FBE5: var_4 = &H1E
  loc_0048FBF4: var_4C = "Modulo11"
  loc_0048FC02: var_48 = "basSenhaMes"
  loc_0048FC10: Proc_004D89D0(var_48, var_4C, ecx)
  loc_0048FC15: var_F4 = Proc_004D89D0(var_48, var_4C, ecx)
  loc_0048FC34: var_118 = Proc_004D89D0(var_48, var_4C, ecx)
  loc_0048FC41: If Proc_004D89D0(var_48, var_4C, ecx) = 0 Then GoTo loc_0048FC67
  loc_0048FC4A: If Proc_004D89D0(var_48, var_4C, ecx) = 0 Then GoTo loc_0048FDD7
  loc_0048FC57: If Proc_004D89D0(var_48, var_4C, ecx) = 0 Then GoTo loc_0048FDE8
  loc_0048FC6E: call Err(00000001h)
  loc_0048FC79: Set var_54 = Err(00000001h)
  loc_0048FC7F: var_E4 = var_54
  loc_0048FC85: var_8C = 80020004h
  loc_0048FC8F: var_94 = 10
  loc_0048FC99: var_7C = 80020004h
  loc_0048FCA0: var_84 = 10
  loc_0048FCAA: var_6C = 80020004h
  loc_0048FCB1: var_74 = 10
  loc_0048FCB8: var_5C = 80020004h
  loc_0048FCC6: call Err
  loc_0048FCD1: Set var_50 = Err
  loc_0048FCD7: var_DC = var_50
  loc_0048FCF3: var_50.%x3 = PropBag.ReadProperty(var_D8, %x2)
  loc_0048FCF8: var_E0 = var_50.%x3
  loc_0048FD05: If var_50.%x3 >= 0 Then GoTo loc_0048FD2A
  loc_0048FD22: var_11C = var_50.%x3
  loc_0048FD28: GoTo loc_0048FD34
  loc_0048FD2A: var_11C = 0
  loc_0048FD34: 
  loc_0048FD60: Me = var_D8
  loc_0048FD65: var_E8 = var_54
  loc_0048FD72: If var_54 >= 0 Then GoTo loc_0048FD97
  loc_0048FD8F: var_120 = var_54
  loc_0048FD95: GoTo loc_0048FDA1
  loc_0048FD97: var_120 = 0
  loc_0048FDA1: 
  loc_0048FDD5: GoTo loc_0048FDF7
  loc_0048FDD7: var_4 = &H22
  loc_0048FDE0: Resume
  loc_0048FDE6: GoTo loc_0048FDF7
  loc_0048FDE8: var_4 = &H24
  loc_0048FDF1: Resume
  loc_0048FDF7: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_54, 004188D4h, 00000044h, var_64+var_EC, var_54, 004188D4h)
  loc_0048FE03: GoTo loc_0048FE60
  loc_0048FE08: ecx = 0 And 00000004h
  loc_0048FE5F: Exit Sub
  loc_0048FE60: Exit Sub
End Sub

Public Sub Proc_8_6_48FEA0
  Dim var_3C As Me
  Dim var_40 As Me
  loc_0048FEC9: var_14 = &H403BD8
  loc_0048FED0: var_10 = 0
  loc_0048FED7: var_C = 0
  loc_0048FEDE: var_4 = 1
  loc_0048FEE5: var_4 = 2
  loc_0048FEEE: On Error Resume Next
  loc_0048FEF4: var_4 = 5
  loc_0048FF03: var_24 = "766578846583"
  loc_0048FF09: var_4 = 7
  loc_0048FF1C: Var_Ret_1 = Len(var_24)
  loc_0048FF22: var_DC = Var_Ret_1
  loc_0048FF38: GoTo loc_0048FF4F
  loc_0048FF3A: 
  loc_0048FF3E: var_28 = var_28 + var_D8
  loc_0048FF4B: var_28 = var_28
  loc_0048FF4F: 
  loc_0048FF5A: If var_28+var_D8 > 0 Then GoTo loc_00490018
  loc_0048FF6A: var_A8 = var_30
  loc_0048FF70: var_B0 = 8
  loc_0048FF7A: var_48 = 2
  loc_0048FF81: var_50 = 2
  loc_0048FF8B: var_88 = var_24
  loc_0048FF91: var_90 = &H4008
  loc_0048FFB9: Var_Ret_2 = CLng(Mid$(&H4008, var_28+var_D8, 2))
  loc_0048FFC4: var_70 = Chr(Var_Ret_2)
  loc_0048FFD9: var_80 = 8 & var_24
  loc_0048FFE0: var_80 = 8
  loc_0049000C: var_4 = 11
  loc_00490013: GoTo loc_0048FF3A
  loc_00490018: var_4 = 13
  loc_00490025: var_2C = var_80
  loc_0049002B: GoTo loc_0049022D
  loc_00490030: var_4 = 16
  loc_0049003F: var_38 = "GetIdentKey"
  loc_0049004D: var_34 = "basSenhaMes"
  loc_0049005B: Proc_004D89D0(var_38, edx, var_34)
  loc_00490060: var_E0 = Proc_004D89D0(var_38, edx, var_34)
  loc_0049007F: var_F8 = Proc_004D89D0(var_38, edx, var_34)
  loc_0049008C: If Proc_004D89D0(var_38, edx, var_34) = 0 Then GoTo loc_004900B2
  loc_00490095: If Proc_004D89D0(var_38, edx, var_34) = 0 Then GoTo loc_0049020D
  loc_004900A2: If Proc_004D89D0(var_38, edx, var_34) = 0 Then GoTo loc_0049021E
  loc_004900B9: call Err(00000001h, edi, esi, var_80)
  loc_004900C4: Set var_40 = Err(00000001h, edi, esi, var_80)
  loc_004900CA: var_D0 = var_40
  loc_004900D0: var_78 = 80020004h
  loc_004900D7: var_80 = 10
  loc_004900DE: var_68 = 80020004h
  loc_004900E5: var_70 = 10
  loc_004900EC: var_58 = 80020004h
  loc_004900F3: var_60 = 10
  loc_004900FA: var_48 = 80020004h
  loc_00490101: var_50 = 10
  loc_00490108: call Err
  loc_00490113: Set var_3C = Err
  loc_00490119: var_C8 = var_3C
  loc_00490135: var_3C.%x3 = PropBag.ReadProperty(var_C4, %x2)
  loc_0049013A: var_CC = var_3C.%x3
  loc_00490147: If var_3C.%x3 >= 0 Then GoTo loc_0049016C
  loc_00490164: var_FC = var_3C.%x3
  loc_0049016A: GoTo loc_00490176
  loc_0049016C: var_FC = 0
  loc_00490176: 
  loc_0049019C: Me = var_C4
  loc_004901A1: var_D4 = var_40
  loc_004901AE: If var_40 >= 0 Then GoTo loc_004901D3
  loc_004901CB: var_100 = var_40
  loc_004901D1: GoTo loc_004901DD
  loc_004901D3: var_100 = 0
  loc_004901DD: 
  loc_0049020B: GoTo loc_0049022D
  loc_0049020D: var_4 = &H14
  loc_00490216: Resume
  loc_0049021C: GoTo loc_0049022D
  loc_00490227: Resume
  loc_0049022D: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_40, 004188D4h, 00000044h, 2, var_40, 004188D4h)
  loc_00490238: GoTo loc_0049028F
  loc_0049023D: edx = 0 And 00000004h
  loc_0049028E: Exit Sub
  loc_0049028F: 
  loc_004902A1: Exit Sub
  loc_004902B5: Exit Sub
End Sub

