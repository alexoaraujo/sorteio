
Public Sub Proc_13_0_4A1DE0
  loc_004A1E09: var_14 = &H405890
  loc_004A1E10: var_10 = 0
  loc_004A1E17: var_C = 0
  loc_004A1E1E: var_4 = 1
  loc_004A1E25: var_4 = 2
  loc_004A1E2E: On Error Resume Next
  loc_004A1E34: var_4 = 5
  loc_004A1E46: call __vbaObjIs(00000000h.SetPropA, 00000001h, edi, esi, ebx)
  loc_004A1E51: If __vbaObjIs(00000000h.SetPropA, 00000001h, edi, esi, ebx) = 0 Then GoTo loc_004A2179
  loc_004A1E57: var_4 = 7
  loc_004A1E63: call __vbaNew(0041A6ECh)
  loc_004A1E6E: Set var_34 = __vbaNew(0041A6ECh)
  loc_004A1E7B: 004DC138h = 004DC138h + 00000024h
  loc_004A1E7F: Set 5095736 = var_34
  loc_004A1E8E: var_4 = 9
  loc_004A1EA6: Set var_D4 = edx+24h
  loc_004A1ECC: var_F0 = &H4DC0A8
  loc_004A1ED6: GoTo loc_004A1EE2
  loc_004A1ED8: var_F0 = &H4DC0A8
  loc_004A1EE2: 
  loc_004A1EEA: var_80 = &H4DC0A8
  loc_004A1EED: var_88 = 9
  loc_004A1F2F: Unknown_VTable_Call[edx+2Ch]
  loc_004A1F41: If var_C0 >= 0 Then GoTo loc_004A1F66
  loc_004A1F64: GoTo loc_004A1F70
  loc_004A1F66: var_F4 = 0
  loc_004A1F70: var_4 = 13
  loc_004A1F88: Unknown_VTable_Call[ecx+000000F0h]
  loc_004A1F9D: If var_C0 >= 0 Then GoTo loc_004A1FC5
  loc_004A1FBD: var_F8 = var_D4
  loc_004A1FC3: GoTo loc_004A1FCF
  loc_004A1FC5: var_F8 = 0
  loc_004A1FCF: var_4 = 15
  loc_004A1FE7: Unknown_VTable_Call[eax+4Ch]
  loc_004A1FF9: If var_C0 >= 0 Then GoTo loc_004A201E
  loc_004A2016: var_FC = var_C0
  loc_004A201C: GoTo loc_004A2028
  loc_004A201E: var_FC = 0
  loc_004A2028: var_4 = &H11
  loc_004A2040: Unknown_VTable_Call[edx+5Ch]
  loc_004A2052: If var_C0 >= 0 Then GoTo loc_004A2077
  loc_004A2075: GoTo loc_004A2081
  loc_004A2077: var_100 = 0
  loc_004A2081: var_4 = &H13
  loc_004A2088: var_90 = 80020004h
  loc_004A2092: var_98 = 10
  loc_004A209C: var_80 = "Select getDate() as Dt_Atual"
  loc_004A20A3: var_88 = 8
  loc_004A211A: Unknown_VTable_Call[ecx+000000A0h]
  loc_004A212F: If var_C0 >= 0 Then GoTo loc_004A2157
  loc_004A214F: var_104 = var_D4
  loc_004A2155: GoTo loc_004A2161
  loc_004A2157: var_104 = 0
  loc_004A2161: var_4 = &H15
  loc_004A2171: Set var_D4 = 0
  loc_004A2177: GoTo loc_004A21DF
  loc_004A2179: var_4 = &H19
  loc_004A2196: Unknown_VTable_Call[edx+000000A4h]
  loc_004A21AB: If var_C0 >= 0 Then GoTo loc_004A21D5
  loc_004A21CD: var_108 = 4DC138h
  loc_004A21D3: GoTo loc_004A21DF
  loc_004A21D5: var_108 = 0
  loc_004A21FE: Unknown_VTable_Call[eax+54h]
  loc_004A2210: If var_C0 >= 0 Then GoTo loc_004A2238
  loc_004A2230: var_10C = var_C0
  loc_004A2236: GoTo loc_004A2242
  loc_004A2238: var_10C = 0
  loc_004A2242: 
  loc_004A2245: var_C4 = var_34
  loc_004A224B: var_80 = "Dt_Atual"
  loc_004A2252: var_88 = 8
  loc_004A2298: Unknown_VTable_Call[ecx+28h]
  loc_004A22AA: If var_C8 >= 0 Then GoTo loc_004A22CF
  loc_004A22C7: var_110 = var_34
  loc_004A22CD: GoTo loc_004A22D9
  loc_004A22CF: var_110 = 0
  loc_004A22D9: 
  loc_004A22DC: var_CC = var_38
  loc_004A22F5: Unknown_VTable_Call[edx+34h]
  loc_004A2307: If var_D0 >= 0 Then GoTo loc_004A232C
  loc_004A232A: GoTo loc_004A2336
  loc_004A232C: var_114 = 0
  loc_004A2336: 
  loc_004A233A: call __vbaDateVar(var_48, var_38, 00419CDCh, 00000034h, var_38, var_48, var_34, 00419D9Ch, 00000028h)
  loc_004A2340: fstp real8 ptr var_28
  loc_004A235F: GoTo loc_004A2561
  loc_004A2364: var_4 = &H20
  loc_004A2373: var_30 = "Dt_Servidor"
  loc_004A2381: var_2C = "qryBINGO"
  loc_004A238F: Proc_004D89D0(var_30, edx, var_2C)
  loc_004A2394: var_D8 = Proc_004D89D0(var_30, edx, var_2C)
  loc_004A23B3: var_118 = Proc_004D89D0(var_30, edx, var_2C)
  loc_004A23C0: If Proc_004D89D0(var_30, edx, var_2C) = 0 Then GoTo loc_004A23E6
  loc_004A23C9: If Proc_004D89D0(var_30, edx, var_2C) = 0 Then GoTo loc_004A2541
  loc_004A23D6: If Proc_004D89D0(var_30, edx, var_2C) = 0 Then GoTo loc_004A2552
  loc_004A23ED: call Err
  loc_004A23F8: Set var_38 = Err
  loc_004A23FE: var_C8 = var_38
  loc_004A2404: var_70 = 80020004h
  loc_004A240B: var_78 = 10
  loc_004A2412: var_60 = 80020004h
  loc_004A2419: var_68 = 10
  loc_004A2420: var_50 = 80020004h
  loc_004A2427: var_58 = 10
  loc_004A242E: var_40 = 80020004h
  loc_004A2435: var_48 = 10
  loc_004A243C: call Err
  loc_004A2447: Set var_34 = Err
  loc_004A244D: var_C0 = var_34
  loc_004A2469: Unknown_VTable_Call[eax+1Ch]
  loc_004A247B: If var_34 >= 0 Then GoTo loc_004A24A0
  loc_004A2498: var_11C = var_34
  loc_004A249E: GoTo loc_004A24AA
  loc_004A24A0: var_11C = 0
  loc_004A24AA: 
  loc_004A24D0: Unknown_VTable_Call[ecx+44h]
  loc_004A24E2: If var_38 >= 0 Then GoTo loc_004A2507
  loc_004A24FF: var_120 = var_C8
  loc_004A2505: GoTo loc_004A2511
  loc_004A2507: var_120 = 0
  loc_004A2511: 
  loc_004A253F: GoTo loc_004A2561
  loc_004A2541: var_4 = &H24
  loc_004A254A: Resume
  loc_004A2550: GoTo loc_004A2561
  loc_004A2552: var_4 = &H26
  loc_004A255B: Resume
  loc_004A2561: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_C8, 004188D4h, 00000044h, var_C8, var_C8, 004188D4h)
  loc_004A256D: GoTo loc_004A25B1
  loc_004A25B0: Exit Sub
  loc_004A25B1: 
End Sub

