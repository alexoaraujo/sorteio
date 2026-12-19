
Private Sub Proc_1_0_40B5D0(arg_C) '40B5D0
  Dim var_130 As Variant
  Dim var_138 As Err
  Dim var_140 As Global
  loc_0040B61C: var_8004 = Err
  loc_0040B630: var_130 = Err
  loc_0040B64C: var_12C = Err.Number
  loc_0040B651: var_134 = var_12C
  loc_0040B68D: var_8008 = Err
  loc_0040B6A1: var_138 = Err
  loc_0040B6BA: var_3C = Err.Description
  loc_0040B6BF: var_13C = var_3C
  loc_0040B732: var_140 = var_16C
  loc_0040B74E: var_94 = Global.App
  loc_0040B753: var_144 = var_94
  loc_0040B7AE: var_58 = var_94.EXEName
  loc_0040B7B3: var_14C = var_58
  loc_0040B896: var_802C = "Número do Erro      : " & CStr(var_12C) & vbCrLf & "Descrição           : " & var_3C & vbCrLf & "Controle interno    : " & global_00403E44
  loc_0040B97D: var_8054 = var_802C & vbCrLf & "Aplicação/Rotina    : " & var_58 & "/" & Me & vbCrLf & "Nome do Procedimento: " & arg_C & vbCrLf & "Numero da Linha     : "
  loc_0040B988: var_7C = var_8054
  loc_0040B98F: call Erl(var_7C, 0, 0, 0)
  loc_0040B9A1: var_80 = CStr(Erl(var_7C, 0, 0, 0))
  loc_0040BA26: var_2C =  & var_80 & vbCrLf & "Data e hora         : " & Now
  loc_0040BAE2: On Error Resume Next
  loc_0040BB32: On Error GoTo 0
  loc_0040BB71: var_807C = Proc_1_1_40C150(var_2C & vbCrLf & "Usuário do sistema  : " & vbCrLf & "Usuário do sistema  : " & vbCrLf & "Usuário do sistema  : " & vbCrLf & "Nome do Computador  : ", 0, -1)
  loc_0040BC70: var_130 = var_178
  loc_0040BC8C: ReDim var_C8(0 To 5)
  loc_0040BCC8: var_C8 = global_004046B8
  loc_0040BD04: var_C8 = global_004046B8
  loc_0040BD40: var_C8 = "Claudio Nunes"
  loc_0040BD7C: var_C8 = "META SISTEMAS & ASSESSORIA"
  loc_0040BDB8: var_C8 = "622961962119"
  loc_0040BE08: var_A4 = Array("2798214")
  loc_0040BE3B: var_134 = .VTable_000006F8
  loc_0040BEC4: var_130 = var_180
  loc_0040BED0: var_30 =  & Proc_1_2_40C2C0("MODULO",  & var_807C & vbCrLf & "Código do Módulo    : ")
  loc_0040BEF1: var_134 = .VTable_000006FC
  loc_0040BF77: var_130 = var_188
  loc_0040C01A: var_134 = frmVBGuard.Show 1, var_D4
  loc_0040C066: var_28 = global_0040E024
  loc_0040C06E: GoTo loc_0040C130
  loc_0040C12F: Exit Sub
  loc_0040C130: ' Referenced from: 0040C06E
End Sub

Private Sub Proc_1_1_40C150
  loc_0040C1C8: var_18 = String(255, Chr$(0))
  loc_0040C1F7: var_8010 = GetComputerName(var_18, &HFF)
  loc_0040C20A: var_8018 = var_20
  loc_0040C257: var_1C = Left$(var_18, InStr(1, var_18, Chr$(0), 0)(-1))
  loc_0040C262: GoTo loc_0040C290
  loc_0040C268: If var_4 Then
  loc_0040C273: End If
  loc_0040C28F: Exit Sub
  loc_0040C290: ' Referenced from: 0040C262
End Sub

Private Sub Proc_1_2_40C2C0
  loc_0040C3CB: If (Global.App.LegalCopyright = global_004046B8) Then
  loc_0040C478:   var_3C = Split(Global.App.LegalCopyright, global_004041C0, -1, 0)
  loc_0040C4BC:   var_801C = var_3C
  loc_0040C4CB:   var_8024 = LBound(1)
  loc_0040C4D9:   var_18 = var_8024
  loc_0040C4E3:   If var_8024 <= UBound(var_3C) Then
  loc_0040C506:     var_90 = var_18
  loc_0040C576:     var_2C = Split(CStr(var_3C(var_18)), global_0040524C, -1, 0)
  loc_0040C5C8:     var_58 = var_2C(var_90)
  loc_0040C628:     If (Ucase(var_2C(var_90)) = Ucase(var_B0)) Then
  loc_0040C666:       var_58 = var_2C(1)
  loc_0040C67B:       var_1C = var_2C(1)
  loc_0040C68A:     End If
  loc_0040C69F:     var_18 = 1+var_18
  loc_0040C6A2:     GoTo loc_0040C4DC
  loc_0040C6A7:   End If
  loc_0040C6A7: End If
  loc_0040C6AC: GoTo loc_0040C6F8
  loc_0040C6B2: If var_4 Then
  loc_0040C6BD: End If
  loc_0040C6F7: Exit Sub
  loc_0040C6F8: ' Referenced from: 0040C6AC
End Sub
