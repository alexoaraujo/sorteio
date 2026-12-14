
Public Sub Proc_16_0_4D89D0
  Dim var_8C As Me
  Dim var_90 As Me
  Dim var_94 As Me
  loc_004D89F9: var_14 = &H40C598
  loc_004D8A00: var_10 = 0
  loc_004D8A07: var_C = 0
  loc_004D8A0E: var_4 = 1
  loc_004D8A15: var_4 = 2
  loc_004D8A1C: call Err(edi, esi, ebx)
  loc_004D8A2A: Set var_8C = Err(edi, esi, ebx)
  loc_004D8A30: var_130 = var_8C
  loc_004D8A4C: var_8C.%x3 = PropBag.ReadProperty(var_12C, %x2)
  loc_004D8A51: var_134 = var_8C.%x3
  loc_004D8A5E: If var_8C.%x3 >= 0 Then GoTo loc_004D8A83
  loc_004D8A7B: var_164 = var_8C.%x3
  loc_004D8A81: GoTo loc_004D8A8D
  loc_004D8A83: var_164 = 0
  loc_004D8A8D: call Err(var_8C, 004188D4h, 0000001Ch)
  loc_004D8A9B: Set var_90 = Err(var_8C, 004188D4h, 0000001Ch)
  loc_004D8AA1: var_138 = var_90
  loc_004D8ABA: call Me.GetPropHsz(var_3C)
  loc_004D8ABF: var_13C = Me.GetPropHsz(var_3C)
  loc_004D8ACC: If Me.GetPropHsz(var_3C) >= 0 Then GoTo loc_004D8AF1
  loc_004D8AE9: var_168 = var_90
  loc_004D8AEF: GoTo loc_004D8AFB
  loc_004D8AF1: var_168 = 0
  loc_004D8B14: var_16C = &H4DCB20
  loc_004D8B1E: GoTo loc_004D8B2A
  loc_004D8B20: var_16C = &H4DCB20
  loc_004D8B2A: 
  loc_004D8B32: var_140 = &H4DCB20
  loc_004D8B4E: var_94 = Global.App
  loc_004D8B53: var_144 = var_94
  loc_004D8B60: If var_94 >= 0 Then GoTo loc_004D8B85
  loc_004D8B7D: var_170 = var_94
  loc_004D8B83: GoTo loc_004D8B8F
  loc_004D8B85: var_170 = 0
  loc_004D8B8F: 
  loc_004D8B95: var_148 = var_94
  loc_004D8BAE: var_58 = Me.hWnd
  loc_004D8BB3: var_14C = var_58
  loc_004D8BC0: If var_58 >= 0 Then GoTo loc_004D8BE5
  loc_004D8BDD: var_174 = var_94
  loc_004D8BE3: GoTo loc_004D8BEF
  loc_004D8BE5: var_174 = 0
  loc_004D8BEF: 
  loc_004D8BFB: call __vbaStrI4(var_12C, "Número do Erro      :", var_94, 0041A7A0h, 00000058h, &H4DCB20, 00419C7Ch, 00000014h, 004188D4h)
  loc_004D8C18: var_34 = %StkVar2 & __vbaStrI4(var_12C, "Número do Erro      :", var_94, 0041A7A0h, 00000058h, &H4DCB20, 00419C7Ch, 00000014h, 004188D4h)
  loc_004D8CCF: var_5C = var_34 & "vbCrLf" & "Descrição           :" & var_3C & "vbCrLf" & "Controle interno    :" & 4294056 & "vbCrLf" & "Aplicação/Rotina    :"
  loc_004D8D88: var_7C = var_5C & var_58 & 4311940 & Me & "vbCrLf" & "Nome do Procedimento:" & arg_C & "vbCrLf" & "Numero da Linha     :"
  loc_004D8D8F: call Erl(var_7C)
  loc_004D8D96: call __vbaStrI4(Erl(var_7C))
  loc_004D8DD0: var_88 = %StkVar2 & __vbaStrI4(Erl(var_7C)) & "vbCrLf"
  loc_004D8DE2: var_AC = var_88 & "Data e hora         :"
  loc_004D8DE8: var_B4 = 8
  loc_004D8E1B: ecx = Now
  loc_004D8E26: var_2C = 8 & var_88 & "Data e hora         :"
  loc_004D8ED9: var_4 = 3
  loc_004D8EE2: On Error Resume Next
  loc_004D8EE8: var_4 = 4
  loc_004D8F33: var_2C = var_2C & "vbCrLf" & "Usuário do sistema  :" & 5095616
  loc_004D8F4C: var_4 = 5
  loc_004D8F55: On Error Resume Next
  loc_004D8F5B: var_4 = 6
  loc_004D8F8D: var_34 = var_2C & "vbCrLf" & "Nome do Computador  :"
  loc_004D8F94: Proc_004D9580(var_34, edx, ecx)
  loc_004D8FCD: var_4 = 7
  loc_004D8FDC: var_34 = "MODULO"
  loc_004D900D: var_38 = var_34 & Proc_004D9580(var_34, edx, ecx) & "vbCrLf" & "Código do Módulo    :"
  loc_004D9018: Proc_004D96F0(var_34, edx, ecx)
  loc_004D9075: var_178 = &H4DC298
  loc_004D907F: GoTo loc_004D908B
  loc_004D9081: var_178 = &H4DC298
  loc_004D908B: 
  loc_004D9093: var_130 = &H4DC298
  loc_004D90AF: ReDim var_C8(0 To 5)
  loc_004D90B8: var_D0 = &H418F58
  loc_004D90C2: var_D8 = 8
  loc_004D90DA: ecx = ecx - eax+14h
  loc_004D90DD: shl ecx, 04h
  loc_004D90E9: ecx-eax+14h = ecx-eax+14h + frmVBGuard.GetTypeInfoCount
  loc_004D90EB: ecx = 8
  loc_004D90F1: var_E0 = &H418F58
  loc_004D90FB: var_E8 = 8
  loc_004D9116: 00000001h = 00000001h - ecx+14h
  loc_004D9119: shl eax, 04h
  loc_004D9125: Me.GetTypeInfoCount = Me.GetTypeInfoCount + 00000001h
  loc_004D9127: ecx = 8
  loc_004D912D: var_F0 = "Claudio Nunes"
  loc_004D9137: var_F8 = 8
  loc_004D9152: 00000002h = 00000002h - eax+14h
  loc_004D9155: shl ecx, 04h
  loc_004D9161: 00000002h = 00000002h + Me.GetTypeInfoCount
  loc_004D9163: ecx = 8
  loc_004D9169: var_100 = "META SISTEMAS & ASSESSORIA"
  loc_004D9173: var_108 = 8
  loc_004D918E: 00000003h = 00000003h - ecx+14h
  loc_004D9191: shl eax, 04h
  loc_004D919D: Me.GetTypeInfoCount = Me.GetTypeInfoCount + 00000003h
  loc_004D919F: ecx = 8
  loc_004D91A5: var_110 = "622961962119"
  loc_004D91AF: var_118 = 8
  loc_004D91CA: 00000004h = 00000004h - eax+14h
  loc_004D91CD: shl ecx, 04h
  loc_004D91D9: 00000004h = 00000004h + Me.GetTypeInfoCount
  loc_004D91DB: ecx = 8
  loc_004D91E1: var_120 = "2798214"
  loc_004D91EB: var_128 = 8
  loc_004D9206: 00000005h = 00000005h - ecx+14h
  loc_004D9209: shl eax, 04h
  loc_004D9215: Me.GetTypeInfoCount = Me.GetTypeInfoCount + 00000005h
  loc_004D9217: ecx = 8
  loc_004D922B: var_A4 = Array(var_C8)
  loc_004D923A: call Erase(00000000h, var_C8, FFFFFFFFh, FFFFFFFFh, FFFFFFFFh)
  loc_004D9256: Unknown_VTable_Call[ecx+000006F8h]
  loc_004D926B: If var_8C.%x3 >= 0 Then GoTo loc_004D9293
  loc_004D928B: var_17C = var_8C
  loc_004D9291: GoTo loc_004D929D
  loc_004D9293: var_17C = 0
  loc_004D929D: 
  loc_004D92C9: var_180 = &H4DC298
  loc_004D92D3: GoTo loc_004D92DF
  loc_004D92D5: var_180 = &H4DC298
  loc_004D92DF: 
  loc_004D92E7: var_130 = &H4DC298
  loc_004D92F3: var_30 = var_34 & Proc_004D96F0(var_34, edx, ecx)
  loc_004D930C: call modVBGuard.VTable_000006FC(var_8C, var_30, 00422BACh, 000006F8h, var_8C, var_A4)
  loc_004D9314: var_134 = modVBGuard.VTable_000006FC(var_8C, var_30, 00422BACh, 000006F8h, var_8C, var_A4)
  loc_004D9321: If var_8C.%x3 >= 0 Then GoTo loc_004D9349
  loc_004D9341: var_184 = var_8C.%x3
  loc_004D9347: GoTo loc_004D9353
  loc_004D9349: var_184 = 0
  loc_004D9353: 
  loc_004D937C: var_188 = &H4DC298
  loc_004D9386: GoTo loc_004D9392
  loc_004D9388: var_188 = &H4DC298
  loc_004D9392: 
  loc_004D939A: var_130 = &H4DC298
  loc_004D93A0: var_E0 = 80020004h
  loc_004D93AA: var_E8 = 10
  loc_004D93B4: var_D0 = 1
  loc_004D93BE: var_D8 = 2
  loc_004D9435: frmVBGuard.Show 4336556, 1788
  loc_004D944A: If var_8C.%x3 >= 0 Then GoTo loc_004D9472
  loc_004D946A: var_18C = var_8C
  loc_004D9470: GoTo loc_004D947C
  loc_004D9472: var_18C = 0
  loc_004D9489: var_28 = &H4DC024
  loc_004D9491: GoTo loc_004D9553
  loc_004D9552: Exit Sub
  loc_004D9553: 
End Sub

Public Sub Proc_16_1_4D9580
  loc_004D95A2: var_8 = &H40C5E8
  loc_004D95C6: var_28 = Chr$(0)
  loc_004D95D6: var_30 = 8
  loc_004D95DD: var_40 = String(255, Chr$(0))
  loc_004D95E7: var_40 = var_40
  loc_004D95F8: var_18 = var_40
  loc_004D9620: Var_Ret_1 = var_18
  loc_004D9627: GetComputerName(Var_Ret_1, &HFF)
  loc_004D962C: GetLastError
  loc_004D963A: Var_Ret_2 = var_20
  loc_004D9657: var_20 = Chr$(0)
  loc_004D965B: call InStr(edi, var_20, var_18, 00000001h, var_40, var_40, edi, %ecx = %edx, @Chr$(%StkVar1))
  loc_004D9664: InStr(edi, var_20, var_18, 00000001h, var_40, var_40, edi, %ecx = %edx, @Chr$(%StkVar1)) = InStr(edi, var_20, var_18, 00000001h, var_40, var_40, edi, %ecx = %edx, @Chr$(%StkVar1)) - 00000001h
  loc_004D9687: var_1C = Left$(var_18, InStr(edi, var_20, var_18, 00000001h, var_40, var_40, edi, ecx = var_18, @Chr$(%StkVar1)))
  loc_004D9692: GoTo loc_004D96C0
  loc_004D96BF: Exit Sub
  loc_004D96C0: 
  loc_004D96C9: Exit Sub
  loc_004D96DD: Exit Sub
End Sub

Public Sub Proc_16_2_4D96F0
  Dim var_48 As Me
  loc_004D9715: var_8 = &H40C5F8
  loc_004D975C: var_1C = 00418F58h
  loc_004D97AB: var_44 = Me.CurrentY
  loc_004D97FB: If (var_44 = 4296536) = 0 Then GoTo loc_004D9AD7
  loc_004D9827: var_48 = Global.App
  loc_004D984B: var_44 = Me.CurrentY
  loc_004D9872: var_90 = &H41B904
  loc_004D987C: var_98 = 8
  loc_004D9886: var_58 = &H41B904
  loc_004D98A8: var_3C = Split(var_44, var_58, -1, 0)
  loc_004D98CB: call __vbaRefVarAry(var_3C, var_44, var_48, 0041A7A0h, 000000E8h, 000000E8h, 000000E8h, 000000E8h, 000000E8h)
  loc_004D98D2: call UBound(00000001h, eax)
  loc_004D98E0: Var_Ret_1 = UBound(00000001h, eax)
  loc_004D98E5: var_D4 = Var_Ret_1
  loc_004D98EC: call __vbaRefVarAry(var_3C)
  loc_004D98FB: Var_Ret_2 = LBound(1)
  loc_004D9909: var_18 = Var_Ret_2
  loc_004D9913: If Var_Ret_2 > 0 Then GoTo loc_004D9AD7
  loc_004D9923: var_98 = &H4002
  loc_004D9936: var_90 = var_18
  loc_004D9953: call __vbaVarIndexLoad(var_58, var_3C, 00000001h, var_8C)
  loc_004D9965: var_A0 = &H4230DC
  loc_004D996F: var_A8 = 8
  loc_004D9979: var_68 = &H4230DC
  loc_004D99A6: var_2C = Split(CStr(var_58), var_68, -1, 0)
  loc_004D99C5: var_98 = 2
  loc_004D99F8: call __vbaVarIndexLoadRefLock(var_58, var_2C, var_40, 00000001h, 00000002h, 00000002h, var_58, var_68)
  loc_004D9A06: var_68 = Ucase(__vbaVarIndexLoadRefLock(var_58, var_2C, var_40, 00000001h, 00000002h, 00000002h, var_58, var_68))
  loc_004D9A21: var_B8 = &H4008
  loc_004D9A30: var_78 = Ucase(Me)
  loc_004D9A3A: Var_Ret_3 = (var_68 = var_78)
  loc_004D9A58: If Var_Ret_3 = 0 Then GoTo loc_004D9ABA
  loc_004D9A64: var_98 = 2
  loc_004D9A79: var_90 = 1
  loc_004D9A96: call __vbaVarIndexLoad(var_58, var_2C, 00000001h, 00000003h, var_58, var_68, var_78, var_40)
  loc_004D9AAB: var_1C = var_58
  loc_004D9ABA: 
  loc_004D9AC5: 00000001h = 00000001h + var_18
  loc_004D9ACF: var_18 = 1
  loc_004D9AD2: GoTo loc_004D990C
  loc_004D9AD7: 
  loc_004D9ADC: GoTo loc_004D9B28
  loc_004D9B27: Exit Sub
  loc_004D9B28: 
  loc_004D9B38: Exit Sub
End Sub

