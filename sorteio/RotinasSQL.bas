
Private Sub Proc_3_0_481A90
  Dim var_110 As Variant
  Dim var_120 As 0
  Dim var_34 As Variant
  Dim var_38 As Err
  loc_00481ADE: On Error GoTo loc_0048311F
  loc_00481AED: On Error Resume Next
  loc_00481B18: var_34 = Me.Controls
  loc_00481B20: var_114 = var_34
  loc_00481B62: var_150 = var_34
  loc_00481B94: For Each var_24 In GUID(global_0041A20C)
  loc_00481B9A:   var_14C = True
  loc_00481BA0:   GoTo loc_004830FE
  loc_00481C45:   If (InStr(1, Ucase(var_24.Tag), "ISGDATA", 1) > 0) Then
  loc_00481C9F:     var_24.ConnectionOptions = global_004DC0AC
  loc_00481D10:     var_24.Refresh
  loc_00481D19:     GoTo loc_004830DB
  loc_00481D1E:   End If
  loc_00481DD4:   var_68 = InStr(1, Ucase(var_24.Tag), "TRUEDBGRID", 1)
  loc_00481DE6:   call __vbaVarTextCmpGt(var_78, var_E8, var_68, var_120, FFFFFFFFh, 00000001h, 0, 0, 0)
  loc_00481E06:   var_A8 = InStr(1, Ucase(var_24.Tag), "TDBGRID", 1)
  loc_00481E1B:   call __vbaVarTextCmpGt(var_B8, var_108, var_A8, __vbaVarTextCmpGt(var_78, var_E8, var_68, var_120, FFFFFFFFh, 00000001h, 0, 0, 0), 0)
  loc_00481E29:   var_C8 =  Or __vbaVarTextCmpGt(var_B8, var_108, var_A8, __vbaVarTextCmpGt(var_78, var_E8, var_68, var_120, FFFFFFFFh, 00000001h, 0, 0, 0), 0)
  loc_00481E72:   If CBool(var_C8) Then
  loc_00481E8A:     Set var_128 = var_24
  loc_00481F7C:     GoTo loc_004830DB
  loc_00481F81:   End If
  loc_00481F9C:   If TypeOf var_24 Is global_0041A1C0 Then
  loc_00481FDF:     var_110 = (var_24.Tag = global_004185A8)
  loc_00481FEF:     GoTo loc_004830DB
  loc_00481FF4:   End If
  loc_0048200F:   If TypeOf var_24 Is "=ô”DýOIM†à?êò3__vbaVarCmpEq" Then
  loc_004821AE:     If (InStr(1, var_24.Tag, "F=0", 1) > 0) Then
  loc_00482225:       var_24.StyleSets.Add("Fundo0")
  loc_004822AA:       var_38 = frmFundo.picFundo0.Picture
  loc_004822AF:       var_114 = var_38
  loc_0048238F:       var_24.StyleSets("Fundo0").Picture = var_38
  loc_00482499:       Set var_12C = var_24.Columns
  loc_004824B0:       For Each var_28 In GUID(global_004194E8)
  loc_004824B6:         var_158 = True
  loc_004824C5:         GoTo loc_00482540
  loc_00482517:         var_28.DispID_0022 = "Fundo0"
  loc_00482534:       Next var_28
  loc_0048253A:       var_158 = Next var_28
  loc_00482540:       ' Referenced from: 004824C5
  loc_00482547:       If var_158 Then GoTo loc_004824C7
  loc_0048254D:       GoTo loc_004825D7
  loc_00482552:     End If
  loc_004825BD:     var_110 = (InStr(1, var_24.Tag, "F=1", 1) > 0)
  loc_004825D7:     ' Referenced from: 0048254D
  loc_004825DC:   Else
  loc_004825F7:     If TypeOf var_24 Is global_0041A434 Then
  loc_004826B4:     Else
  loc_004826CF:       If TypeOf var_24 Is global_0041A444 Then
  loc_0048278C:       Else
  loc_0048279C:         var_8034 = TypeOf var_24 Is global_0041A454
  loc_004827C5:         If TypeOf var_24 Is global_0041A464 + 1 = 0 Then
  loc_00482859:           If (InStr(1, var_24.Tag, "F=0", 1) > 0) Then
  loc_004828D2:             var_38 = frmFundo.picFundo0.Picture
  loc_004828D7:             var_114 = var_38
  loc_0048295F:             var_24.PictureBackground = var_38
  loc_0048297C:           Else
  loc_00482A0A:             If (InStr(1, var_24.Tag, "F=1", 1) > 0) Then
  loc_00482A83:               var_38 = frmFundo.picFundo1.Picture
  loc_00482A88:               var_114 = var_38
  loc_00482B10:               var_24.PictureBackground = var_38
  loc_00482B28:             End If
  loc_00482B28:           End If
  loc_00482B2D:         Else
  loc_00482B48:           If TypeOf var_24 Is global_0041A498 Then
  loc_00482BDC:             If (InStr(1, var_24.Tag, "F=0", 1) > 0) Then
  loc_00482C55:               var_38 = frmFundo.picFundo0.Picture
  loc_00482C5A:               var_114 = var_38
  loc_00482D6D:               var_38 = frmFundo.picFundo0.Picture
  loc_00482D72:               var_114 = var_38
  loc_00482DFA:               var_24.PictureDisabled = var_38
  loc_00482E17:             Else
  loc_00482EA5:               If (InStr(1, var_24.Tag, "F=1", 1) > 0) Then
  loc_00482F1E:                 var_38 = frmFundo.picFundo1.Picture
  loc_00482F23:                 var_114 = var_38
  loc_00483036:                 var_38 = frmFundo.picFundo1.Picture
  loc_0048303B:                 var_114 = var_38
  loc_004830C3:                 var_24.PictureDisabled = var_38
  loc_004830DB:               End If
  loc_004830DB:             End If
  loc_004830DB:           End If
  loc_004830DB:         End If
  loc_004830DB:       End If
  loc_004830DB:     End If
  loc_004830DB:   End If
  loc_004830F2: Next var_24
  loc_004830F8: var_14C = Next var_24
  loc_004830FE: ' Referenced from: 00481BA0
  loc_00483105: If var_14C Then GoTo loc_00481BA5
  loc_00483114: On Error GoTo loc_0048311F
  loc_0048311A: GoTo loc_0048331C
  loc_0048311F: ' Referenced from: 00481ADE
  loc_0048312E: var_30 = "ConfiguraFormSQL"
  loc_0048317B: If Proc_16_0_4D89D0("RotinasSQL") <> 3 Then
  loc_00483184:   If var_1B0 = 4 Then GoTo loc_004832FC
  loc_00483191:   If var_1B0 = 5 Then GoTo loc_0048330D
  loc_00483197:   GoTo loc_0048331C
  loc_004831A1: Else
  loc_004831A8:   var_806C = Err
  loc_004831F7:   var_8070 = Err
  loc_00483208:   var_110 = Err
  loc_00483224:   var_10C = Err.Number
  loc_00483229:   var_114 = var_10C
  loc_0048328B:   Err = var_10C
  loc_00483290:   var_11C = Err
  loc_004832FA:   GoTo loc_0048331C
  loc_00483305:   var_8074 = Resume(-2)
  loc_0048330B:   GoTo loc_0048331C
  loc_00483316:   var_8078 = Resume(-1)
  loc_0048331C: End If
  loc_0048331C: ' Referenced from: 004832FA
  loc_0048331C: ' Referenced from: 0048330B
  loc_0048331C: Exit Sub
  loc_00483327: GoTo loc_0048338E
  loc_0048338D: Exit Sub
  loc_0048338E: ' Referenced from: 00483327
End Sub

Private Sub Proc_3_1_4833F0(arg_C) '4833F0
  Dim var_C8 As Err
  loc_0048343E: On Error GoTo loc_004835EB
  loc_00483471: var_88 = arg_C
  loc_004834AF: var_8004 = CDbl(Val(CStr(Format(arg_C, "hhmmss"))))
  loc_004834CC: GoTo loc_004834D8
  loc_0048350C: If 0 Then
  loc_0048353B:   var_88 = arg_C
  loc_0048356A:   var_30 = Format(arg_C, "mm/dd/yyyy hh:mm:ss")
  loc_0048357B: Else
  loc_004835A8:   var_88 = arg_C
  loc_004835D7:   var_30 = Format(arg_C, "mm/dd/yyyy")
  loc_004835E6: End If
  loc_004835E6: GoTo loc_004837E8
  loc_004835EB: ' Referenced from: 0048343E
  loc_004835FA: var_38 = "FormataData"
  loc_00483647: If Proc_16_0_4D89D0("RotinasSQL") <> 3 Then
  loc_00483650:   If var_F4 = 4 Then GoTo loc_004837C8
  loc_0048365D:   If var_F4 = 5 Then GoTo loc_004837D9
  loc_00483663:   GoTo loc_004837E8
  loc_0048366D: Else
  loc_00483674:   var_800C = Err
  loc_004836C3:   var_8010 = Err
  loc_004836D4:   var_C8 = Err
  loc_004836F0:   var_C4 = Err.Number
  loc_004836F5:   var_CC = var_C4
  loc_00483757:   Err = var_C4
  loc_0048375C:   var_D4 = Err
  loc_004837C6:   GoTo loc_004837E8
  loc_004837D1:   var_8014 = Resume(-2)
  loc_004837D7:   GoTo loc_004837E8
  loc_004837E2:   var_8018 = Resume(-1)
  loc_004837E8: End If
  loc_004837E8: ' Referenced from: 004837C6
  loc_004837E8: ' Referenced from: 004837D7
  loc_004837E8: Exit Sub
  loc_004837F4: GoTo loc_0048384B
  loc_004837FE: If (0 And 4) Then
  loc_00483809: End If
  loc_0048384A: Exit Sub
  loc_0048384B: ' Referenced from: 004837F4
End Sub

Private Sub Proc_3_2_483880(arg_C) '483880
  Dim var_2F0 As Recordset
  Dim var_288 As Me
  Dim var_2B0 As Me
  Dim var_284 As Variant
  Dim var_28C As Variant
  Dim var_294 As Global
  Dim var_2A4 As Global
  Dim var_2AC As App
  Dim var_2B8 As Me
  Dim var_64 As Err
  Dim var_60 As Err
  loc_004838CE: On Error GoTo loc_0048596E
  loc_004838DD: On Error GoTo loc_0048576C
  loc_0048397B: If (GetSetting("META.INI", Me, "Cliente", global_00418F58) = "META_SISTEMAS") Then
  loc_004839C1:   Set var_2F0 = var_30C
  loc_00483A05:   var_1D8 = var_310
  loc_00483A58:   var_284 = Recordset.ActiveConnection
  loc_00483AD7:   var_88 = "Select * From Versao Where Modulo = '" & arg_C & "'"
  loc_00483B62:   var_284 = Recordset.Open var_88, var_8C, var_88
  loc_00483BD8:   var_284 = Recordset.BOF
  loc_00483C2A:   var_278 = Recordset.EOF
  loc_00483C2F:   var_288 = var_278
  loc_00483C87:   If var_278 + 1 Then
  loc_00483CA7:     var_60 = Recordset.Fields
  loc_00483CAC:     var_284 = var_60
  loc_00483CF1:     var_1D8 = "VersaoMaior"
  loc_00483D47:     Recordset.var_1E0 = Forms
  loc_00483D4C:     var_28C = var_60
  loc_00483D8B:     var_290 = var_64
  loc_00483DAC:     var_294 = SaveProp
  loc_00483E0F:     var_68 = Recordset.Fields
  loc_00483E14:     var_298 = var_68
  loc_00483E59:     var_1F8 = "VersaoMenor"
  loc_00483EAF:     Recordset.var_200 = Forms
  loc_00483EB4:     var_2A0 = var_68
  loc_00483EF3:     var_2A4 = var_6C
  loc_00483F14:     var_2A8 = SaveProp
  loc_00483F77:     var_70 = Recordset.Fields
  loc_00483F7C:     var_2AC = var_70
  loc_00483FC1:     var_218 = "Revisao"
  loc_00484017:     Recordset.var_220 = Forms
  loc_0048401C:     var_2B4 = var_70
  loc_0048405B:     var_2B8 = var_74
  loc_0048407C:     var_2BC = SaveProp
  loc_004840F7:     var_D0 = var_88 & var_1E8 & var_B0 & var_208
  loc_0048411E:     var_28 = var_D0 & var_E0
  loc_004841C1:     var_284 = var_348
  loc_004841DA:     var_60 = Global.App
  loc_004841DF:     var_288 = var_60
  loc_0048423A:     var_274 = var_60.Major
  loc_00484242:     var_290 = var_274
  loc_004842B8:     var_294 = var_354
  loc_004842D1:     var_64 = Global.App
  loc_004842D6:     var_298 = var_64
  loc_00484331:     var_278 = var_64.Minor
  loc_00484339:     var_2A0 = var_278
  loc_004843AF:     var_2A4 = var_360
  loc_004843C8:     var_68 = Global.App
  loc_004843CD:     var_2A8 = var_68
  loc_00484428:     var_27C = var_68.Revision
  loc_00484430:     var_2B0 = var_27C
  loc_00484482:     var_38 = CStr(var_274)
  loc_00484508:     var_34 = var_38 & "." & CStr(var_278) & "." & CStr(var_27C)
  loc_0048455F:     If (var_34 = var_28) Then
  loc_0048456C:       Beep
  loc_004845B0:       var_284 = var_36C
  loc_004845C9:       var_60 = Global.App
  loc_004845CE:       var_288 = var_60
  loc_00484629:       var_274 = var_60.Major
  loc_00484631:       var_290 = var_274
  loc_004846A7:       var_294 = var_378
  loc_004846C0:       var_64 = Global.App
  loc_004846C5:       var_298 = var_64
  loc_00484720:       var_278 = var_64.Minor
  loc_00484728:       var_2A0 = var_278
  loc_0048479E:       var_2A4 = var_384
  loc_004847B7:       var_68 = Global.App
  loc_004847BC:       var_2A8 = var_68
  loc_00484817:       var_27C = var_68.Revision
  loc_0048481F:       var_2B0 = var_27C
  loc_00484880:       var_6C = Recordset.Fields
  loc_00484885:       var_2B4 = var_6C
  loc_004848CA:       var_1E8 = "VersaoMaior"
  loc_00484920:       Recordset.var_1F0 = Forms
  loc_00484925:       var_2BC = var_6C
  loc_00484964:       var_2C0 = var_70
  loc_00484985:       var_2C4 = SaveProp
  loc_004849D4:       var_74 = Recordset.Fields
  loc_004849D9:       var_2C8 = var_74
  loc_00484A1E:       var_208 = "VersaoMenor"
  loc_00484A74:       Recordset.var_210 = Forms
  loc_00484A79:       var_2D0 = var_74
  loc_00484AB8:       var_2D4 = var_78
  loc_00484AD9:       var_2D8 = SaveProp
  loc_00484B28:       var_7C = Recordset.Fields
  loc_00484B2D:       var_2DC = var_7C
  loc_00484B72:       var_228 = "Revisao"
  loc_00484BC8:       Recordset.var_230 = Forms
  loc_00484BCD:       var_2E4 = var_7C
  loc_00484C0C:       var_2E8 = var_80
  loc_00484C2D:       var_2EC = SaveProp
  loc_00484E61:       var_B0 = "A versão atual do " & arg_C & " (" & CStr(var_274) & "." & CStr(var_278) & "." & CStr(var_27C) & global_0041A7EC & Chr(13)
  loc_00484EA0:       var_F0 = var_B0 & "está diferente da última versão enviada (" & var_D0 & "."
  loc_00484F3A:       MsgBox(var_F0 & var_100 & "." & var_130 & ")." & Chr(13) & Chr(13) & "Informe o administrador de Sistemas.", 48, "Controle de Versão - " & arg_C, 10, 10)
  loc_004850C1:       var_8090 = Proc_11_17_4ADD10(var_B0, Mid(var_34, 1, InStr(1, var_34, ".", 1)(-1)))
  loc_0048514C:       var_2C = var_B0 & Mid(var_34, InStr(1, var_34, ".", 1)(1), var_C0)
  loc_004851E4:       var_B0 = Mid(var_2C, 4, InStr(1, var_2C, ".", 1)(-4))
  loc_00485280:       var_80A8 = Proc_11_17_4ADD10(var_C0, var_B0)
  loc_004852A3:       var_80AC = Proc_11_17_4ADD10(var_F0, Right(var_2C, (Len(var_2C) - InStr(1, var_2C, ".", 1))))
  loc_004853AE:       var_80B8 = Proc_11_17_4ADD10(var_B0, Mid(var_28, 1, InStr(1, var_28, ".", 1)(-1)))
  loc_00485439:       var_30 = var_B0 & Mid(var_28, InStr(1, var_28, ".", 1)(1), var_C0)
  loc_0048556D:       var_80D0 = Proc_11_17_4ADD10(var_C0, Mid(var_30, 4, InStr(1, var_30, ".", 1)(-4)))
  loc_00485590:       var_80D4 = Proc_11_17_4ADD10(var_F0, Right(var_30, (Len(var_30) - InStr(1, var_30, ".", 1))))
  loc_00485631:       If (Left(var_2C, 3) & var_C0 & var_F0 = Left(var_30, 3) & var_C0 & var_F0) < 0 Then
  loc_004856BD:         MsgBox("NÃO será possível acessar o Módulo", 48, arg_C, 10, 10)
  loc_004856EA:         End
  loc_004856F0:       End If
  loc_004856F0:     End If
  loc_004856F2:   Else
  loc_004856F4:   Else
  loc_00485712:     var_284 = Recordset.Close
  loc_00485767:   End If
  loc_0048576C: Else
  loc_00485773:   Beep
  loc_004858E8:   MsgBox("Erro Interno !!!" & Chr(13) & "Controle de Versão - " & arg_C & Chr(13) & Chr(13) & "Informe a Meta Sistemas", 48, "Controle de Versão", 10, 10)
  loc_00485954:   End
  loc_0048595A: End If
  loc_00485963: On Error GoTo loc_0048596E
  loc_00485969: GoTo loc_00485B9B
  loc_0048596E: ' Referenced from: 004838CE
  loc_0048597D: var_3C = "VersaoModulo"
  loc_004859CA: If Proc_16_0_4D89D0("RotinasSQL") <> 3 Then
  loc_004859D3:   If var_3B8 = 4 Then GoTo loc_00485B7B
  loc_004859E0:   If var_3B8 = 5 Then GoTo loc_00485B8C
  loc_004859E6:   GoTo loc_00485B9B
  loc_004859F0: Else
  loc_004859F7:   var_80E8 = Err
  loc_00485A5E:   var_80EC = Err
  loc_00485A6F:   var_284 = Err
  loc_00485A8B:   var_280 = Err.Number
  loc_00485A90:   var_288 = var_280
  loc_00485AFE:   Err = var_280
  loc_00485B03:   var_290 = Err
  loc_00485B79:   GoTo loc_00485B9B
  loc_00485B84:   var_80F0 = Resume(-2)
  loc_00485B8A:   GoTo loc_00485B9B
  loc_00485B95:   var_80F4 = Resume(-1)
  loc_00485B9B: End If
  loc_00485B9B: ' Referenced from: 00485B79
  loc_00485B9B: ' Referenced from: 00485B8A
  loc_00485B9B: Exit Sub
  loc_00485BA6: GoTo loc_00485CAC
  loc_00485CAB: Exit Sub
  loc_00485CAC: ' Referenced from: 00485BA6
End Sub
