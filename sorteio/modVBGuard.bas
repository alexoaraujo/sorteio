
Private Sub Proc_16_0_4D89D0(arg_C) '4D89D0
  Dim var_130 As Variant
  Dim var_138 As Err
  Dim var_140 As Global
  loc_004D8A1C: var_8004 = Err
  loc_004D8A30: var_130 = Err
  loc_004D8A4C: var_12C = Err.Number
  loc_004D8A51: var_134 = var_12C
  loc_004D8A8D: var_8008 = Err
  loc_004D8AA1: var_138 = Err
  loc_004D8ABA: var_3C = Err.Description
  loc_004D8ABF: var_13C = var_3C
  loc_004D8B32: var_140 = var_16C
  loc_004D8B4E: var_94 = Global.App
  loc_004D8B53: var_144 = var_94
  loc_004D8BAE: var_58 = var_94.EXEName
  loc_004D8BB3: var_14C = var_58
  loc_004D8C96: var_802C = "Número do Erro      : " & CStr(var_12C) & vbCrLf & "Descrição           : " & var_3C & vbCrLf & "Controle interno    : " & global_004185A8
  loc_004D8D7D: var_8054 = var_802C & vbCrLf & "Aplicação/Rotina    : " & var_58 & "/" & Me & vbCrLf & "Nome do Procedimento: " & arg_C & vbCrLf & "Numero da Linha     : "
  loc_004D8D88: var_7C = var_8054
  loc_004D8D8F: call Erl(var_7C, 0, 0, 0)
  loc_004D8DA1: var_80 = CStr(Erl(var_7C, 0, 0, 0))
  loc_004D8E26: var_2C =  & var_80 & vbCrLf & "Data e hora         : " & Now
  loc_004D8EE2: On Error Resume Next
  loc_004D8F55: On Error GoTo 0
  loc_004D8F82: var_807C = var_2C & vbCrLf & "Usuário do sistema  : " & global_004DC0C0 & vbCrLf & "Usuário do sistema  : " & global_004DC0C0 & vbCrLf & "Nome do Computador  : "
  loc_004D9093: var_130 = var_178
  loc_004D90AF: ReDim var_C8(0 To 5)
  loc_004D90EB: var_C8 = global_00418F58
  loc_004D9127: var_C8 = global_00418F58
  loc_004D9163: var_C8 = "Claudio Nunes"
  loc_004D919F: var_C8 = "META SISTEMAS & ASSESSORIA"
  loc_004D91DB: var_C8 = "622961962119"
  loc_004D922B: var_A4 = Array("2798214")
  loc_004D925E: var_134 = .VTable_000006F8
  loc_004D92E7: var_130 = var_180
  loc_004D92F3: var_30 =  & Proc_16_2_4D96F0("MODULO",  & Proc_16_1_4D9580(var_807C, 0, -1) & vbCrLf & "Código do Módulo    : ")
  loc_004D9314: var_134 = .VTable_000006FC
  loc_004D939A: var_130 = var_188
  loc_004D943D: var_134 = frmVBGuard.Show 1, var_D4
  loc_004D9489: var_28 = global_004DC024
  loc_004D9491: GoTo loc_004D9553
  loc_004D9552: Exit Sub
  loc_004D9553: ' Referenced from: 004D9491
End Sub

Private Sub Proc_16_1_4D9580
  loc_004D95F8: var_18 = String(255, Chr$(0))
  loc_004D9627: var_8010 = GetComputerName(var_18, &HFF)
  loc_004D963A: var_8018 = var_20
  loc_004D9687: var_1C = Left$(var_18, InStr(1, var_18, Chr$(0), 0)(-1))
  loc_004D9692: GoTo loc_004D96C0
  loc_004D9698: If var_4 Then
  loc_004D96A3: End If
  loc_004D96BF: Exit Sub
  loc_004D96C0: ' Referenced from: 004D9692
End Sub

Private Sub Proc_16_2_4D96F0
  loc_004D97FB: If (Global.App.LegalCopyright = global_00418F58) Then
  loc_004D98A8:   var_3C = Split(Global.App.LegalCopyright, global_0041B904, -1, 0)
  loc_004D98EC:   var_801C = var_3C
  loc_004D98FB:   var_8024 = LBound(1)
  loc_004D9909:   var_18 = var_8024
  loc_004D9913:   If var_8024 <= UBound(var_3C) Then
  loc_004D9936:     var_90 = var_18
  loc_004D99A6:     var_2C = Split(CStr(var_3C(var_18)), global_004230DC, -1, 0)
  loc_004D99F8:     var_58 = var_2C(var_90)
  loc_004D9A58:     If (Ucase(var_2C(var_90)) = Ucase(var_B0)) Then
  loc_004D9A96:       var_58 = var_2C(1)
  loc_004D9AAB:       var_1C = var_2C(1)
  loc_004D9ABA:     End If
  loc_004D9ACF:     var_18 = 1+var_18
  loc_004D9AD2:     GoTo loc_004D990C
  loc_004D9AD7:   End If
  loc_004D9AD7: End If
  loc_004D9ADC: GoTo loc_004D9B28
  loc_004D9AE2: If var_4 Then
  loc_004D9AED: End If
  loc_004D9B27: Exit Sub
  loc_004D9B28: ' Referenced from: 004D9ADC
End Sub
