VERSION 5.00
Object = "{00000000-0000-0000-0000-000000000000}##0"; "ssa3d30.ocx"
Begin VB.Form frmConfigGeralRodada
  Caption = "Configuração Padrão da Rodada"
  ScaleMode = 1
  AutoRedraw = False
  FontTransparent = True
  'Icon = n/a
  LinkTopic = "Form1"
  ControlBox = 0   'False
  ClipControls = 0   'False
  ClientLeft = 60
  ClientTop = 345
  ClientWidth = 7605
  ClientHeight = 4290
  StartUpPosition = 2 'CenterScreen
  Begin Threed.SSPanel SSPanel1
    Left = 0
    Top = 0
    Width = 8295
    Height = 5400
    Tag = "F=0"
    TabIndex = 13
    OleObjectBlob = "frmConfigGeralRodada.frx":0000
    Begin Threed.SSPanel pnlVlCartela
      Left = 120
      Top = 120
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 14
      OleObjectBlob = "frmConfigGeralRodada.frx":0066
      Begin TDBNumber6Ctl.TDBNumber txtVl_Cartela
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 0
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":00CC
      End
      Begin VB.Label lblVl_Cartela
        Caption = "Valor da Cartela:"
        Left = 120
        Top = 150
        Width = 1935
        Height = 315
        TabIndex = 15
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin Threed.SSPanel pnlVlSerie
      Left = 120
      Top = 840
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 16
      OleObjectBlob = "frmConfigGeralRodada.frx":033A
      Begin TDBNumber6Ctl.TDBNumber txtVl_Serie
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 1
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":03A0
      End
      Begin VB.Label lblVl_Serie
        Caption = "Valor da Série:"
        Left = 120
        Top = 150
        Width = 1935
        Height = 315
        TabIndex = 17
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin Threed.SSPanel pnlVlLinha
      Left = 120
      Top = 1560
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 18
      OleObjectBlob = "frmConfigGeralRodada.frx":060E
      Begin TDBNumber6Ctl.TDBNumber txtVl_Linha
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 2
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":0674
      End
      Begin VB.Label lblVl_Linha
        Caption = "Valor da Linha:"
        Left = 120
        Top = 150
        Width = 1935
        Height = 195
        TabIndex = 19
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin Threed.SSPanel pnlVlBingo
      Left = 120
      Top = 2280
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 20
      OleObjectBlob = "frmConfigGeralRodada.frx":08E2
      Begin TDBNumber6Ctl.TDBNumber txtVl_Bingo
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 3
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":0948
      End
      Begin VB.Label lblVl_Bingo
        Caption = "Valor do Bingo:"
        Left = 240
        Top = 150
        Width = 1815
        Height = 300
        TabIndex = 21
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin Threed.SSPanel pnlVlAcumulado
      Left = 3840
      Top = 120
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 22
      OleObjectBlob = "frmConfigGeralRodada.frx":0BB6
      Begin TDBNumber6Ctl.TDBNumber txtVl_Acumulado
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 6
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":0C1C
      End
      Begin VB.Label lblVl_Acumulado
        Caption = "Valor do Acumulado:"
        Left = 120
        Top = 150
        Width = 1935
        Height = 195
        TabIndex = 23
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin Threed.SSPanel pnlVlSuperBingo
      Left = 3840
      Top = 840
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 24
      OleObjectBlob = "frmConfigGeralRodada.frx":0E8A
      Begin TDBNumber6Ctl.TDBNumber txtVl_SuperBingo
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 7
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":0EF0
      End
      Begin VB.Label lblVl_SuperBingo
        Caption = "Valor do Super Bingo:"
        Left = 120
        Top = 150
        Width = 1935
        Height = 300
        TabIndex = 25
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin Threed.SSPanel pnlQtBolaMaxima
      Left = 3840
      Top = 1560
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 26
      OleObjectBlob = "frmConfigGeralRodada.frx":115E
      Begin TDBNumber6Ctl.TDBNumber txtQt_BolaMaxima
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 8
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":11C4
      End
      Begin VB.Label lblQt_BolaMaxima
        Caption = "Qtde p/ Bola Máxima:"
        Left = 120
        Top = 150
        Width = 1935
        Height = 255
        TabIndex = 27
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin Threed.SSPanel pnlTipoSerie
      Left = 3840
      Top = 2280
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 28
      OleObjectBlob = "frmConfigGeralRodada.frx":1432
      Begin SSDataWidgets_B_OLEDB.SSOleDBCombo cboTipoSerie
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        Tag = "SSOleDBCombo"
        TabIndex = 9
        OleObjectBlob = "frmConfigGeralRodada.frx":1498
      End
      Begin VB.Label lblTipoSerie
        Caption = "Tipo da Série p/ Rodada:"
        Left = 0
        Top = 165
        Width = 2055
        Height = 255
        TabIndex = 29
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin Threed.SSCommand cmdFechar
      Left = 6345
      Top = 3720
      Width = 1185
      Height = 420
      Tag = "F=0"
      TabIndex = 12
      OleObjectBlob = "frmConfigGeralRodada.frx":1659
    End
    Begin Threed.SSCommand cmdAtualizar
      Left = 5040
      Top = 3720
      Width = 1185
      Height = 420
      Tag = "F=0"
      TabIndex = 11
      OleObjectBlob = "frmConfigGeralRodada.frx":16BF
    End
    Begin Threed.SSPanel pnlQt_CartJogador
      Left = 3840
      Top = 3000
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 30
      OleObjectBlob = "frmConfigGeralRodada.frx":1728
      Begin TDBNumber6Ctl.TDBNumber txtQt_CartJogador
        Left = 2160
        Top = 120
        Width = 1455
        Height = 315
        TabIndex = 10
        Verb = 14416
        ObjectVerbs = "frmConfigGeralRodada.frx":178E
      End
      Begin VB.Label lblQt_CartJogador
        Caption = "Qtde Cartelas Jogador:"
        Left = 0
        Top = 165
        Width = 2055
        Height = 300
        TabIndex = 31
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin Threed.SSPanel SSPanel2
      Left = 120
      Top = 3000
      Width = 3690
      Height = 555
      Tag = "F=0"
      TabIndex = 32
      OleObjectBlob = "frmConfigGeralRodada.frx":19FC
      Begin SSDataWidgets_B_OLEDB.SSOleDBCombo cboTipoRodada
        Left = 1560
        Top = 120
        Width = 2055
        Height = 315
        Tag = "SSDBCombo"
        TabIndex = 4
        OleObjectBlob = "frmConfigGeralRodada.frx":1A62
      End
      Begin VB.Label Label1
        Caption = "Tipo da Rodada"
        Left = 120
        Top = 150
        Width = 1335
        Height = 300
        TabIndex = 33
        Alignment = 1 'Right Justify
        BackStyle = 0 'Transparent
        BeginProperty Font
          Name = "Arial"
          Size = 9
          Charset = 0
          Weight = 700
          Underline = 0 'False
          Italic = 0 'False
          Strikethrough = 0 'False
        EndProperty
      End
    End
    Begin Threed.SSCheck chkHabilitarPreVenda
      Left = 0
      Top = 3600
      Width = 2295
      Height = 255
      TabIndex = 5
      OleObjectBlob = "frmConfigGeralRodada.frx":1C5D
    End
    Begin TDBTime6Ctl.TDBTime txtHr_ProxTurno
      Left = 1800
      Top = 3840
      Width = 1095
      Height = 285
      TabIndex = 34
      OleObjectBlob = "frmConfigGeralRodada.frx":1CDD
    End
    Begin TDBDate6Ctl.TDBDate txtDt_ProxTurno
      Left = 120
      Top = 3840
      Width = 1620
      Height = 285
      TabIndex = 35
      OleObjectBlob = "frmConfigGeralRodada.frx":1EB5
    End
  End
End

Attribute VB_Name = "frmConfigGeralRodada"


Private Sub Form_Activate() '47D770
  loc_0047D770: push ebp
  loc_0047D771: mov ebp, esp
  loc_0047D773: sub esp, 00000018h
  loc_0047D776: push 0040C696h ; __vbaExceptHandler
  loc_0047D77B: mov eax, fs:[00000000h]
  loc_0047D781: push eax
  loc_0047D782: mov fs:[00000000h], esp
  loc_0047D789: mov eax, 000001ACh
  loc_0047D78E: call 0040C690h ; __vbaChkstk
  loc_0047D793: push ebx
  loc_0047D794: push esi
  loc_0047D795: push edi
  loc_0047D796: mov var_18, esp
  loc_0047D799: mov var_14, 00401A28h
  loc_0047D7A0: mov eax, arg_8
  loc_0047D7A3: and eax, 00000001h
  loc_0047D7A6: mov var_10, eax
  loc_0047D7A9: mov ecx, arg_8
  loc_0047D7AC: and ecx, FFFFFFFEh
  loc_0047D7AF: mov arg_8, ecx
  loc_0047D7B2: mov var_C, 00000000h
  loc_0047D7B9: mov edx, arg_8
  loc_0047D7BC: mov eax, [edx]
  loc_0047D7BE: mov ecx, arg_8
  loc_0047D7C1: push ecx
  loc_0047D7C2: call [eax+00000004h]
  loc_0047D7C5: mov var_4, 00000001h
  loc_0047D7CC: mov var_4, 00000002h
  loc_0047D7D3: push 00000001h
  loc_0047D7D5: call [004010F8h] ; __vbaOnError
  loc_0047D7DB: mov var_4, 00000004h
  loc_0047D7E2: push 00418928h
  loc_0047D7E7: mov edx, arg_8
  loc_0047D7EA: push edx
  loc_0047D7EB: call [0040135Ch] ; __vbaCastObj
  loc_0047D7F1: push eax
  loc_0047D7F2: lea eax, var_2C
  loc_0047D7F5: push eax
  loc_0047D7F6: call [004010FCh] ; __vbaObjSet
  loc_0047D7FC: lea ecx, var_2C
  loc_0047D7FF: push ecx
  loc_0047D800: call 00481A90h
  loc_0047D805: lea ecx, var_2C
  loc_0047D808: call [004013ACh] ; __vbaFreeObj
  loc_0047D80E: mov var_4, 00000006h
  loc_0047D815: mov var_B8, 0000h
  loc_0047D81E: lea edx, var_B8
  loc_0047D824: push edx
  loc_0047D825: mov eax, arg_8
  loc_0047D828: mov ecx, [eax]
  loc_0047D82A: mov edx, arg_8
  loc_0047D82D: push edx
  loc_0047D82E: call [ecx+00000708h]
  loc_0047D834: mov var_4, 00000008h
  loc_0047D83B: cmp [004DC064h], 00000000h
  loc_0047D842: jnz 0047D860h
  loc_0047D844: push 004DC064h
  loc_0047D849: push 0040EDDCh
  loc_0047D84E: call [0040129Ch] ; __vbaNew2
  loc_0047D854: mov var_12C, 004DC064h
  loc_0047D85E: jmp 0047D86Ah
  loc_0047D860: mov var_12C, 004DC064h
  loc_0047D86A: push 00419CBCh
  loc_0047D86F: push 00000000h
  loc_0047D871: push 00000558h
  loc_0047D876: mov eax, var_12C
  loc_0047D87C: mov ecx, [eax]
  loc_0047D87E: push ecx
  loc_0047D87F: lea edx, var_44
  loc_0047D882: push edx
  loc_0047D883: call [004011D4h] ; __vbaLateIdCallLd
  loc_0047D889: add esp, 00000010h
  loc_0047D88C: push eax
  loc_0047D88D: call [004011C4h] ; __vbaCastObjVar
  loc_0047D893: push eax
  loc_0047D894: lea eax, var_DC
  loc_0047D89A: push eax
  loc_0047D89B: call [004010FCh] ; __vbaObjSet
  loc_0047D8A1: lea ecx, var_44
  loc_0047D8A4: call [00401034h] ; __vbaFreeVar
  loc_0047D8AA: mov var_4, 0000000Ah
  loc_0047D8B1: lea ecx, var_C0
  loc_0047D8B7: push ecx
  loc_0047D8B8: mov edx, var_DC
  loc_0047D8BE: mov eax, [edx]
  loc_0047D8C0: mov ecx, var_DC
  loc_0047D8C6: push ecx
  loc_0047D8C7: call [eax+000000DCh]
  loc_0047D8CD: fnclex
  loc_0047D8CF: mov var_C4, eax
  loc_0047D8D5: cmp var_C4, 00000000h
  loc_0047D8DC: jge 0047D904h
  loc_0047D8DE: push 000000DCh
  loc_0047D8E3: push 00419CCCh
  loc_0047D8E8: mov edx, var_DC
  loc_0047D8EE: push edx
  loc_0047D8EF: mov eax, var_C4
  loc_0047D8F5: push eax
  loc_0047D8F6: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047D8FC: mov var_130, eax
  loc_0047D902: jmp 0047D90Eh
  loc_0047D904: mov var_130, 00000000h
  loc_0047D90E: cmp var_C0, 00000000h
  loc_0047D915: jz 0047D974h
  loc_0047D917: mov var_4, 0000000Bh
  loc_0047D91E: mov ecx, var_DC
  loc_0047D924: mov edx, [ecx]
  loc_0047D926: mov eax, var_DC
  loc_0047D92C: push eax
  loc_0047D92D: call [edx+00000080h]
  loc_0047D933: fnclex
  loc_0047D935: mov var_C4, eax
  loc_0047D93B: cmp var_C4, 00000000h
  loc_0047D942: jge 0047D96Ah
  loc_0047D944: push 00000080h
  loc_0047D949: push 00419CCCh
  loc_0047D94E: mov ecx, var_DC
  loc_0047D954: push ecx
  loc_0047D955: mov edx, var_C4
  loc_0047D95B: push edx
  loc_0047D95C: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047D962: mov var_134, eax
  loc_0047D968: jmp 0047D974h
  loc_0047D96A: mov var_134, 00000000h
  loc_0047D974: mov var_4, 0000000Eh
  loc_0047D97B: cmp [004DC064h], 00000000h
  loc_0047D982: jnz 0047D9A0h
  loc_0047D984: push 004DC064h
  loc_0047D989: push 0040EDDCh
  loc_0047D98E: call [0040129Ch] ; __vbaNew2
  loc_0047D994: mov var_138, 004DC064h
  loc_0047D99E: jmp 0047D9AAh
  loc_0047D9A0: mov var_138, 004DC064h
  loc_0047D9AA: push 00000000h
  loc_0047D9AC: push 000004ACh
  loc_0047D9B1: mov eax, var_138
  loc_0047D9B7: mov ecx, [eax]
  loc_0047D9B9: push ecx
  loc_0047D9BA: call [00401044h] ; __vbaLateIdCall
  loc_0047D9C0: add esp, 0000000Ch
  loc_0047D9C3: mov var_4, 00000010h
  loc_0047D9CA: lea edx, var_B8
  loc_0047D9D0: push edx
  loc_0047D9D1: mov eax, var_DC
  loc_0047D9D7: mov ecx, [eax]
  loc_0047D9D9: mov edx, var_DC
  loc_0047D9DF: push edx
  loc_0047D9E0: call [ecx+00000034h]
  loc_0047D9E3: fnclex
  loc_0047D9E5: mov var_C4, eax
  loc_0047D9EB: cmp var_C4, 00000000h
  loc_0047D9F2: jge 0047DA17h
  loc_0047D9F4: push 00000034h
  loc_0047D9F6: push 00419CCCh
  loc_0047D9FB: mov eax, var_DC
  loc_0047DA01: push eax
  loc_0047DA02: mov ecx, var_C4
  loc_0047DA08: push ecx
  loc_0047DA09: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047DA0F: mov var_13C, eax
  loc_0047DA15: jmp 0047DA21h
  loc_0047DA17: mov var_13C, 00000000h
  loc_0047DA21: lea edx, var_BC
  loc_0047DA27: push edx
  loc_0047DA28: mov eax, var_DC
  loc_0047DA2E: mov ecx, [eax]
  loc_0047DA30: mov edx, var_DC
  loc_0047DA36: push edx
  loc_0047DA37: call [ecx+00000050h]
  loc_0047DA3A: fnclex
  loc_0047DA3C: mov var_C8, eax
  loc_0047DA42: cmp var_C8, 00000000h
  loc_0047DA49: jge 0047DA6Eh
  loc_0047DA4B: push 00000050h
  loc_0047DA4D: push 00419CCCh
  loc_0047DA52: mov eax, var_DC
  loc_0047DA58: push eax
  loc_0047DA59: mov ecx, var_C8
  loc_0047DA5F: push ecx
  loc_0047DA60: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047DA66: mov var_140, eax
  loc_0047DA6C: jmp 0047DA78h
  loc_0047DA6E: mov var_140, 00000000h
  loc_0047DA78: movsx edx, var_B8
  loc_0047DA7F: neg edx
  loc_0047DA81: sbb edx, edx
  loc_0047DA83: inc edx
  loc_0047DA84: movsx eax, var_BC
  loc_0047DA8B: neg eax
  loc_0047DA8D: sbb eax, eax
  loc_0047DA8F: inc eax
  loc_0047DA90: or edx, eax
  loc_0047DA92: test edx, edx
  loc_0047DA94: jnz 0047DB52h
  loc_0047DA9A: mov var_4, 00000012h
  loc_0047DAA1: call [00401270h] ; rtcBeep
  loc_0047DAA7: mov var_4, 00000014h
  loc_0047DAAE: call [00401270h] ; rtcBeep
  loc_0047DAB4: mov var_4, 00000016h
  loc_0047DABB: mov var_6C, 80020004h
  loc_0047DAC2: mov var_74, 0000000Ah
  loc_0047DAC9: mov var_5C, 80020004h
  loc_0047DAD0: mov var_64, 0000000Ah
  loc_0047DAD7: mov var_8C, 00419D54h ; "CONFIG. RODADA ATUAL"
  loc_0047DAE1: mov var_94, 00000008h
  loc_0047DAEB: lea edx, var_94
  loc_0047DAF1: lea ecx, var_54
  loc_0047DAF4: call [0040130Ch] ; __vbaVarDup
  loc_0047DAFA: mov var_7C, 00419D14h ; "Configuração Inexistente !!!"
  loc_0047DB01: mov var_84, 00000008h
  loc_0047DB0B: lea edx, var_84
  loc_0047DB11: lea ecx, var_44
  loc_0047DB14: call [0040130Ch] ; __vbaVarDup
  loc_0047DB1A: lea ecx, var_74
  loc_0047DB1D: push ecx
  loc_0047DB1E: lea edx, var_64
  loc_0047DB21: push edx
  loc_0047DB22: lea eax, var_54
  loc_0047DB25: push eax
  loc_0047DB26: push 00000040h
  loc_0047DB28: lea ecx, var_44
  loc_0047DB2B: push ecx
  loc_0047DB2C: call [004010F4h] ; rtcMsgBox
  loc_0047DB32: lea edx, var_74
  loc_0047DB35: push edx
  loc_0047DB36: lea eax, var_64
  loc_0047DB39: push eax
  loc_0047DB3A: lea ecx, var_54
  loc_0047DB3D: push ecx
  loc_0047DB3E: lea edx, var_44
  loc_0047DB41: push edx
  loc_0047DB42: push 00000004h
  loc_0047DB44: call [0040104Ch] ; __vbaFreeVarList
  loc_0047DB4A: add esp, 00000014h
  loc_0047DB4D: jmp 0047F941h
  loc_0047DB52: mov var_4, 0000001Ch
  loc_0047DB59: lea eax, var_2C
  loc_0047DB5C: push eax
  loc_0047DB5D: mov ecx, var_DC
  loc_0047DB63: mov edx, [ecx]
  loc_0047DB65: mov eax, var_DC
  loc_0047DB6B: push eax
  loc_0047DB6C: call [edx+00000054h]
  loc_0047DB6F: fnclex
  loc_0047DB71: mov var_C4, eax
  loc_0047DB77: cmp var_C4, 00000000h
  loc_0047DB7E: jge 0047DBA3h
  loc_0047DB80: push 00000054h
  loc_0047DB82: push 00419CCCh
  loc_0047DB87: mov ecx, var_DC
  loc_0047DB8D: push ecx
  loc_0047DB8E: mov edx, var_C4
  loc_0047DB94: push edx
  loc_0047DB95: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047DB9B: mov var_144, eax
  loc_0047DBA1: jmp 0047DBADh
  loc_0047DBA3: mov var_144, 00000000h
  loc_0047DBAD: mov eax, var_2C
  loc_0047DBB0: mov var_C8, eax
  loc_0047DBB6: mov var_7C, 00419D84h ; "Vl_Cartela"
  loc_0047DBBD: mov var_84, 00000008h
  loc_0047DBC7: lea ecx, var_30
  loc_0047DBCA: push ecx
  loc_0047DBCB: mov eax, 00000010h
  loc_0047DBD0: call 0040C690h ; __vbaChkstk
  loc_0047DBD5: mov edx, esp
  loc_0047DBD7: mov eax, var_84
  loc_0047DBDD: mov [edx], eax
  loc_0047DBDF: mov ecx, var_80
  loc_0047DBE2: mov [edx+00000004h], ecx
  loc_0047DBE5: mov eax, var_7C
  loc_0047DBE8: mov [edx+00000008h], eax
  loc_0047DBEB: mov ecx, var_78
  loc_0047DBEE: mov [edx+0000000Ch], ecx
  loc_0047DBF1: mov edx, var_C8
  loc_0047DBF7: mov eax, [edx]
  loc_0047DBF9: mov ecx, var_C8
  loc_0047DBFF: push ecx
  loc_0047DC00: call [eax+00000028h]
  loc_0047DC03: fnclex
  loc_0047DC05: mov var_CC, eax
  loc_0047DC0B: cmp var_CC, 00000000h
  loc_0047DC12: jge 0047DC37h
  loc_0047DC14: push 00000028h
  loc_0047DC16: push 00419D9Ch
  loc_0047DC1B: mov edx, var_C8
  loc_0047DC21: push edx
  loc_0047DC22: mov eax, var_CC
  loc_0047DC28: push eax
  loc_0047DC29: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047DC2F: mov var_148, eax
  loc_0047DC35: jmp 0047DC41h
  loc_0047DC37: mov var_148, 00000000h
  loc_0047DC41: mov var_8C, 00419DB0h ; "#0.00"
  loc_0047DC4B: mov var_94, 00000008h
  loc_0047DC55: lea edx, var_94
  loc_0047DC5B: lea ecx, var_54
  loc_0047DC5E: call [0040130Ch] ; __vbaVarDup
  loc_0047DC64: mov ecx, var_30
  loc_0047DC67: mov var_F8, ecx
  loc_0047DC6D: mov var_30, 00000000h
  loc_0047DC74: mov edx, var_F8
  loc_0047DC7A: mov var_3C, edx
  loc_0047DC7D: mov var_44, 00000009h
  loc_0047DC84: push 00000001h
  loc_0047DC86: push 00000001h
  loc_0047DC88: lea eax, var_54
  loc_0047DC8B: push eax
  loc_0047DC8C: lea ecx, var_44
  loc_0047DC8F: push ecx
  loc_0047DC90: lea edx, var_64
  loc_0047DC93: push edx
  loc_0047DC94: call [00401094h] ; rtcVarFromFormatVar
  loc_0047DC9A: lea eax, var_64
  loc_0047DC9D: push eax
  loc_0047DC9E: call [00401040h] ; __vbaStrVarMove
  loc_0047DCA4: mov var_6C, eax
  loc_0047DCA7: mov var_74, 00000008h
  loc_0047DCAE: mov eax, 00000010h
  loc_0047DCB3: call 0040C690h ; __vbaChkstk
  loc_0047DCB8: mov ecx, esp
  loc_0047DCBA: mov edx, var_74
  loc_0047DCBD: mov [ecx], edx
  loc_0047DCBF: mov eax, var_70
  loc_0047DCC2: mov [ecx+00000004h], eax
  loc_0047DCC5: mov edx, var_6C
  loc_0047DCC8: mov [ecx+00000008h], edx
  loc_0047DCCB: mov eax, var_68
  loc_0047DCCE: mov [ecx+0000000Ch], eax
  loc_0047DCD1: push 00000044h
  loc_0047DCD3: mov ecx, arg_8
  loc_0047DCD6: mov edx, [ecx]
  loc_0047DCD8: mov eax, arg_8
  loc_0047DCDB: push eax
  loc_0047DCDC: call [edx+0000032Ch]
  loc_0047DCE2: push eax
  loc_0047DCE3: lea ecx, var_34
  loc_0047DCE6: push ecx
  loc_0047DCE7: call [004010FCh] ; __vbaObjSet
  loc_0047DCED: push eax
  loc_0047DCEE: call [0040137Ch] ; __vbaLateIdSt
  loc_0047DCF4: lea edx, var_34
  loc_0047DCF7: push edx
  loc_0047DCF8: lea eax, var_2C
  loc_0047DCFB: push eax
  loc_0047DCFC: push 00000002h
  loc_0047DCFE: call [00401058h] ; __vbaFreeObjList
  loc_0047DD04: add esp, 0000000Ch
  loc_0047DD07: lea ecx, var_74
  loc_0047DD0A: push ecx
  loc_0047DD0B: lea edx, var_64
  loc_0047DD0E: push edx
  loc_0047DD0F: lea eax, var_54
  loc_0047DD12: push eax
  loc_0047DD13: lea ecx, var_44
  loc_0047DD16: push ecx
  loc_0047DD17: push 00000004h
  loc_0047DD19: call [0040104Ch] ; __vbaFreeVarList
  loc_0047DD1F: add esp, 00000014h
  loc_0047DD22: mov var_4, 0000001Eh
  loc_0047DD29: lea edx, var_2C
  loc_0047DD2C: push edx
  loc_0047DD2D: mov eax, var_DC
  loc_0047DD33: mov ecx, [eax]
  loc_0047DD35: mov edx, var_DC
  loc_0047DD3B: push edx
  loc_0047DD3C: call [ecx+00000054h]
  loc_0047DD3F: fnclex
  loc_0047DD41: mov var_C4, eax
  loc_0047DD47: cmp var_C4, 00000000h
  loc_0047DD4E: jge 0047DD73h
  loc_0047DD50: push 00000054h
  loc_0047DD52: push 00419CCCh
  loc_0047DD57: mov eax, var_DC
  loc_0047DD5D: push eax
  loc_0047DD5E: mov ecx, var_C4
  loc_0047DD64: push ecx
  loc_0047DD65: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047DD6B: mov var_14C, eax
  loc_0047DD71: jmp 0047DD7Dh
  loc_0047DD73: mov var_14C, 00000000h
  loc_0047DD7D: mov edx, var_2C
  loc_0047DD80: mov var_C8, edx
  loc_0047DD86: mov var_7C, 00419DC0h ; "Vl_Serie"
  loc_0047DD8D: mov var_84, 00000008h
  loc_0047DD97: lea eax, var_30
  loc_0047DD9A: push eax
  loc_0047DD9B: mov eax, 00000010h
  loc_0047DDA0: call 0040C690h ; __vbaChkstk
  loc_0047DDA5: mov ecx, esp
  loc_0047DDA7: mov edx, var_84
  loc_0047DDAD: mov [ecx], edx
  loc_0047DDAF: mov eax, var_80
  loc_0047DDB2: mov [ecx+00000004h], eax
  loc_0047DDB5: mov edx, var_7C
  loc_0047DDB8: mov [ecx+00000008h], edx
  loc_0047DDBB: mov eax, var_78
  loc_0047DDBE: mov [ecx+0000000Ch], eax
  loc_0047DDC1: mov ecx, var_C8
  loc_0047DDC7: mov edx, [ecx]
  loc_0047DDC9: mov eax, var_C8
  loc_0047DDCF: push eax
  loc_0047DDD0: call [edx+00000028h]
  loc_0047DDD3: fnclex
  loc_0047DDD5: mov var_CC, eax
  loc_0047DDDB: cmp var_CC, 00000000h
  loc_0047DDE2: jge 0047DE07h
  loc_0047DDE4: push 00000028h
  loc_0047DDE6: push 00419D9Ch
  loc_0047DDEB: mov ecx, var_C8
  loc_0047DDF1: push ecx
  loc_0047DDF2: mov edx, var_CC
  loc_0047DDF8: push edx
  loc_0047DDF9: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047DDFF: mov var_150, eax
  loc_0047DE05: jmp 0047DE11h
  loc_0047DE07: mov var_150, 00000000h
  loc_0047DE11: mov var_8C, 00419DB0h ; "#0.00"
  loc_0047DE1B: mov var_94, 00000008h
  loc_0047DE25: lea edx, var_94
  loc_0047DE2B: lea ecx, var_54
  loc_0047DE2E: call [0040130Ch] ; __vbaVarDup
  loc_0047DE34: mov eax, var_30
  loc_0047DE37: mov var_FC, eax
  loc_0047DE3D: mov var_30, 00000000h
  loc_0047DE44: mov ecx, var_FC
  loc_0047DE4A: mov var_3C, ecx
  loc_0047DE4D: mov var_44, 00000009h
  loc_0047DE54: push 00000001h
  loc_0047DE56: push 00000001h
  loc_0047DE58: lea edx, var_54
  loc_0047DE5B: push edx
  loc_0047DE5C: lea eax, var_44
  loc_0047DE5F: push eax
  loc_0047DE60: lea ecx, var_64
  loc_0047DE63: push ecx
  loc_0047DE64: call [00401094h] ; rtcVarFromFormatVar
  loc_0047DE6A: lea edx, var_64
  loc_0047DE6D: push edx
  loc_0047DE6E: call [00401040h] ; __vbaStrVarMove
  loc_0047DE74: mov var_6C, eax
  loc_0047DE77: mov var_74, 00000008h
  loc_0047DE7E: mov eax, 00000010h
  loc_0047DE83: call 0040C690h ; __vbaChkstk
  loc_0047DE88: mov eax, esp
  loc_0047DE8A: mov ecx, var_74
  loc_0047DE8D: mov [eax], ecx
  loc_0047DE8F: mov edx, var_70
  loc_0047DE92: mov [eax+00000004h], edx
  loc_0047DE95: mov ecx, var_6C
  loc_0047DE98: mov [eax+00000008h], ecx
  loc_0047DE9B: mov edx, var_68
  loc_0047DE9E: mov [eax+0000000Ch], edx
  loc_0047DEA1: push 00000044h
  loc_0047DEA3: mov eax, arg_8
  loc_0047DEA6: mov ecx, [eax]
  loc_0047DEA8: mov edx, arg_8
  loc_0047DEAB: push edx
  loc_0047DEAC: call [ecx+00000334h]
  loc_0047DEB2: push eax
  loc_0047DEB3: lea eax, var_34
  loc_0047DEB6: push eax
  loc_0047DEB7: call [004010FCh] ; __vbaObjSet
  loc_0047DEBD: push eax
  loc_0047DEBE: call [0040137Ch] ; __vbaLateIdSt
  loc_0047DEC4: lea ecx, var_34
  loc_0047DEC7: push ecx
  loc_0047DEC8: lea edx, var_2C
  loc_0047DECB: push edx
  loc_0047DECC: push 00000002h
  loc_0047DECE: call [00401058h] ; __vbaFreeObjList
  loc_0047DED4: add esp, 0000000Ch
  loc_0047DED7: lea eax, var_74
  loc_0047DEDA: push eax
  loc_0047DEDB: lea ecx, var_64
  loc_0047DEDE: push ecx
  loc_0047DEDF: lea edx, var_54
  loc_0047DEE2: push edx
  loc_0047DEE3: lea eax, var_44
  loc_0047DEE6: push eax
  loc_0047DEE7: push 00000004h
  loc_0047DEE9: call [0040104Ch] ; __vbaFreeVarList
  loc_0047DEEF: add esp, 00000014h
  loc_0047DEF2: mov var_4, 00000020h
  loc_0047DEF9: lea ecx, var_2C
  loc_0047DEFC: push ecx
  loc_0047DEFD: mov edx, var_DC
  loc_0047DF03: mov eax, [edx]
  loc_0047DF05: mov ecx, var_DC
  loc_0047DF0B: push ecx
  loc_0047DF0C: call [eax+00000054h]
  loc_0047DF0F: fnclex
  loc_0047DF11: mov var_C4, eax
  loc_0047DF17: cmp var_C4, 00000000h
  loc_0047DF1E: jge 0047DF43h
  loc_0047DF20: push 00000054h
  loc_0047DF22: push 00419CCCh
  loc_0047DF27: mov edx, var_DC
  loc_0047DF2D: push edx
  loc_0047DF2E: mov eax, var_C4
  loc_0047DF34: push eax
  loc_0047DF35: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047DF3B: mov var_154, eax
  loc_0047DF41: jmp 0047DF4Dh
  loc_0047DF43: mov var_154, 00000000h
  loc_0047DF4D: mov ecx, var_2C
  loc_0047DF50: mov var_C8, ecx
  loc_0047DF56: mov var_7C, 00419DD8h ; "TipoRodada"
  loc_0047DF5D: mov var_84, 00000008h
  loc_0047DF67: lea edx, var_30
  loc_0047DF6A: push edx
  loc_0047DF6B: mov eax, 00000010h
  loc_0047DF70: call 0040C690h ; __vbaChkstk
  loc_0047DF75: mov eax, esp
  loc_0047DF77: mov ecx, var_84
  loc_0047DF7D: mov [eax], ecx
  loc_0047DF7F: mov edx, var_80
  loc_0047DF82: mov [eax+00000004h], edx
  loc_0047DF85: mov ecx, var_7C
  loc_0047DF88: mov [eax+00000008h], ecx
  loc_0047DF8B: mov edx, var_78
  loc_0047DF8E: mov [eax+0000000Ch], edx
  loc_0047DF91: mov eax, var_C8
  loc_0047DF97: mov ecx, [eax]
  loc_0047DF99: mov edx, var_C8
  loc_0047DF9F: push edx
  loc_0047DFA0: call [ecx+00000028h]
  loc_0047DFA3: fnclex
  loc_0047DFA5: mov var_CC, eax
  loc_0047DFAB: cmp var_CC, 00000000h
  loc_0047DFB2: jge 0047DFD7h
  loc_0047DFB4: push 00000028h
  loc_0047DFB6: push 00419D9Ch
  loc_0047DFBB: mov eax, var_C8
  loc_0047DFC1: push eax
  loc_0047DFC2: mov ecx, var_CC
  loc_0047DFC8: push ecx
  loc_0047DFC9: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047DFCF: mov var_158, eax
  loc_0047DFD5: jmp 0047DFE1h
  loc_0047DFD7: mov var_158, 00000000h
  loc_0047DFE1: mov edx, var_30
  loc_0047DFE4: mov var_100, edx
  loc_0047DFEA: mov var_30, 00000000h
  loc_0047DFF1: mov eax, var_100
  loc_0047DFF7: mov var_3C, eax
  loc_0047DFFA: mov var_44, 00000009h
  loc_0047E001: mov eax, 00000010h
  loc_0047E006: call 0040C690h ; __vbaChkstk
  loc_0047E00B: mov ecx, esp
  loc_0047E00D: mov edx, var_44
  loc_0047E010: mov [ecx], edx
  loc_0047E012: mov eax, var_40
  loc_0047E015: mov [ecx+00000004h], eax
  loc_0047E018: mov edx, var_3C
  loc_0047E01B: mov [ecx+00000008h], edx
  loc_0047E01E: mov eax, var_38
  loc_0047E021: mov [ecx+0000000Ch], eax
  loc_0047E024: push 0000002Eh
  loc_0047E026: mov ecx, arg_8
  loc_0047E029: mov edx, [ecx]
  loc_0047E02B: mov eax, arg_8
  loc_0047E02E: push eax
  loc_0047E02F: call [edx+0000037Ch]
  loc_0047E035: push eax
  loc_0047E036: lea ecx, var_34
  loc_0047E039: push ecx
  loc_0047E03A: call [004010FCh] ; __vbaObjSet
  loc_0047E040: push eax
  loc_0047E041: call [0040137Ch] ; __vbaLateIdSt
  loc_0047E047: lea edx, var_34
  loc_0047E04A: push edx
  loc_0047E04B: lea eax, var_2C
  loc_0047E04E: push eax
  loc_0047E04F: push 00000002h
  loc_0047E051: call [00401058h] ; __vbaFreeObjList
  loc_0047E057: add esp, 0000000Ch
  loc_0047E05A: lea ecx, var_44
  loc_0047E05D: call [00401034h] ; __vbaFreeVar
  loc_0047E063: mov var_4, 00000022h
  loc_0047E06A: lea ecx, var_2C
  loc_0047E06D: push ecx
  loc_0047E06E: mov edx, var_DC
  loc_0047E074: mov eax, [edx]
  loc_0047E076: mov ecx, var_DC
  loc_0047E07C: push ecx
  loc_0047E07D: call [eax+00000054h]
  loc_0047E080: fnclex
  loc_0047E082: mov var_C4, eax
  loc_0047E088: cmp var_C4, 00000000h
  loc_0047E08F: jge 0047E0B4h
  loc_0047E091: push 00000054h
  loc_0047E093: push 00419CCCh
  loc_0047E098: mov edx, var_DC
  loc_0047E09E: push edx
  loc_0047E09F: mov eax, var_C4
  loc_0047E0A5: push eax
  loc_0047E0A6: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047E0AC: mov var_15C, eax
  loc_0047E0B2: jmp 0047E0BEh
  loc_0047E0B4: mov var_15C, 00000000h
  loc_0047E0BE: mov ecx, var_2C
  loc_0047E0C1: mov var_C8, ecx
  loc_0047E0C7: mov var_7C, 00419DF4h ; "Vl_Linha"
  loc_0047E0CE: mov var_84, 00000008h
  loc_0047E0D8: lea edx, var_30
  loc_0047E0DB: push edx
  loc_0047E0DC: mov eax, 00000010h
  loc_0047E0E1: call 0040C690h ; __vbaChkstk
  loc_0047E0E6: mov eax, esp
  loc_0047E0E8: mov ecx, var_84
  loc_0047E0EE: mov [eax], ecx
  loc_0047E0F0: mov edx, var_80
  loc_0047E0F3: mov [eax+00000004h], edx
  loc_0047E0F6: mov ecx, var_7C
  loc_0047E0F9: mov [eax+00000008h], ecx
  loc_0047E0FC: mov edx, var_78
  loc_0047E0FF: mov [eax+0000000Ch], edx
  loc_0047E102: mov eax, var_C8
  loc_0047E108: mov ecx, [eax]
  loc_0047E10A: mov edx, var_C8
  loc_0047E110: push edx
  loc_0047E111: call [ecx+00000028h]
  loc_0047E114: fnclex
  loc_0047E116: mov var_CC, eax
  loc_0047E11C: cmp var_CC, 00000000h
  loc_0047E123: jge 0047E148h
  loc_0047E125: push 00000028h
  loc_0047E127: push 00419D9Ch
  loc_0047E12C: mov eax, var_C8
  loc_0047E132: push eax
  loc_0047E133: mov ecx, var_CC
  loc_0047E139: push ecx
  loc_0047E13A: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047E140: mov var_160, eax
  loc_0047E146: jmp 0047E152h
  loc_0047E148: mov var_160, 00000000h
  loc_0047E152: mov var_8C, 00419DB0h ; "#0.00"
  loc_0047E15C: mov var_94, 00000008h
  loc_0047E166: lea edx, var_94
  loc_0047E16C: lea ecx, var_54
  loc_0047E16F: call [0040130Ch] ; __vbaVarDup
  loc_0047E175: mov edx, var_30
  loc_0047E178: mov var_104, edx
  loc_0047E17E: mov var_30, 00000000h
  loc_0047E185: mov eax, var_104
  loc_0047E18B: mov var_3C, eax
  loc_0047E18E: mov var_44, 00000009h
  loc_0047E195: push 00000001h
  loc_0047E197: push 00000001h
  loc_0047E199: lea ecx, var_54
  loc_0047E19C: push ecx
  loc_0047E19D: lea edx, var_44
  loc_0047E1A0: push edx
  loc_0047E1A1: lea eax, var_64
  loc_0047E1A4: push eax
  loc_0047E1A5: call [00401094h] ; rtcVarFromFormatVar
  loc_0047E1AB: lea ecx, var_64
  loc_0047E1AE: push ecx
  loc_0047E1AF: call [00401040h] ; __vbaStrVarMove
  loc_0047E1B5: mov var_6C, eax
  loc_0047E1B8: mov var_74, 00000008h
  loc_0047E1BF: mov eax, 00000010h
  loc_0047E1C4: call 0040C690h ; __vbaChkstk
  loc_0047E1C9: mov edx, esp
  loc_0047E1CB: mov eax, var_74
  loc_0047E1CE: mov [edx], eax
  loc_0047E1D0: mov ecx, var_70
  loc_0047E1D3: mov [edx+00000004h], ecx
  loc_0047E1D6: mov eax, var_6C
  loc_0047E1D9: mov [edx+00000008h], eax
  loc_0047E1DC: mov ecx, var_68
  loc_0047E1DF: mov [edx+0000000Ch], ecx
  loc_0047E1E2: push 00000044h
  loc_0047E1E4: mov edx, arg_8
  loc_0047E1E7: mov eax, [edx]
  loc_0047E1E9: mov ecx, arg_8
  loc_0047E1EC: push ecx
  loc_0047E1ED: call [eax+0000033Ch]
  loc_0047E1F3: push eax
  loc_0047E1F4: lea edx, var_34
  loc_0047E1F7: push edx
  loc_0047E1F8: call [004010FCh] ; __vbaObjSet
  loc_0047E1FE: push eax
  loc_0047E1FF: call [0040137Ch] ; __vbaLateIdSt
  loc_0047E205: lea eax, var_34
  loc_0047E208: push eax
  loc_0047E209: lea ecx, var_2C
  loc_0047E20C: push ecx
  loc_0047E20D: push 00000002h
  loc_0047E20F: call [00401058h] ; __vbaFreeObjList
  loc_0047E215: add esp, 0000000Ch
  loc_0047E218: lea edx, var_74
  loc_0047E21B: push edx
  loc_0047E21C: lea eax, var_64
  loc_0047E21F: push eax
  loc_0047E220: lea ecx, var_54
  loc_0047E223: push ecx
  loc_0047E224: lea edx, var_44
  loc_0047E227: push edx
  loc_0047E228: push 00000004h
  loc_0047E22A: call [0040104Ch] ; __vbaFreeVarList
  loc_0047E230: add esp, 00000014h
  loc_0047E233: mov var_4, 00000024h
  loc_0047E23A: lea eax, var_2C
  loc_0047E23D: push eax
  loc_0047E23E: mov ecx, var_DC
  loc_0047E244: mov edx, [ecx]
  loc_0047E246: mov eax, var_DC
  loc_0047E24C: push eax
  loc_0047E24D: call [edx+00000054h]
  loc_0047E250: fnclex
  loc_0047E252: mov var_C4, eax
  loc_0047E258: cmp var_C4, 00000000h
  loc_0047E25F: jge 0047E284h
  loc_0047E261: push 00000054h
  loc_0047E263: push 00419CCCh
  loc_0047E268: mov ecx, var_DC
  loc_0047E26E: push ecx
  loc_0047E26F: mov edx, var_C4
  loc_0047E275: push edx
  loc_0047E276: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047E27C: mov var_164, eax
  loc_0047E282: jmp 0047E28Eh
  loc_0047E284: mov var_164, 00000000h
  loc_0047E28E: mov eax, var_2C
  loc_0047E291: mov var_C8, eax
  loc_0047E297: mov var_7C, 00419E0Ch ; "Vl_Bingo"
  loc_0047E29E: mov var_84, 00000008h
  loc_0047E2A8: lea ecx, var_30
  loc_0047E2AB: push ecx
  loc_0047E2AC: mov eax, 00000010h
  loc_0047E2B1: call 0040C690h ; __vbaChkstk
  loc_0047E2B6: mov edx, esp
  loc_0047E2B8: mov eax, var_84
  loc_0047E2BE: mov [edx], eax
  loc_0047E2C0: mov ecx, var_80
  loc_0047E2C3: mov [edx+00000004h], ecx
  loc_0047E2C6: mov eax, var_7C
  loc_0047E2C9: mov [edx+00000008h], eax
  loc_0047E2CC: mov ecx, var_78
  loc_0047E2CF: mov [edx+0000000Ch], ecx
  loc_0047E2D2: mov edx, var_C8
  loc_0047E2D8: mov eax, [edx]
  loc_0047E2DA: mov ecx, var_C8
  loc_0047E2E0: push ecx
  loc_0047E2E1: call [eax+00000028h]
  loc_0047E2E4: fnclex
  loc_0047E2E6: mov var_CC, eax
  loc_0047E2EC: cmp var_CC, 00000000h
  loc_0047E2F3: jge 0047E318h
  loc_0047E2F5: push 00000028h
  loc_0047E2F7: push 00419D9Ch
  loc_0047E2FC: mov edx, var_C8
  loc_0047E302: push edx
  loc_0047E303: mov eax, var_CC
  loc_0047E309: push eax
  loc_0047E30A: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047E310: mov var_168, eax
  loc_0047E316: jmp 0047E322h
  loc_0047E318: mov var_168, 00000000h
  loc_0047E322: mov var_8C, 00419DB0h ; "#0.00"
  loc_0047E32C: mov var_94, 00000008h
  loc_0047E336: lea edx, var_94
  loc_0047E33C: lea ecx, var_54
  loc_0047E33F: call [0040130Ch] ; __vbaVarDup
  loc_0047E345: mov ecx, var_30
  loc_0047E348: mov var_108, ecx
  loc_0047E34E: mov var_30, 00000000h
  loc_0047E355: mov edx, var_108
  loc_0047E35B: mov var_3C, edx
  loc_0047E35E: mov var_44, 00000009h
  loc_0047E365: push 00000001h
  loc_0047E367: push 00000001h
  loc_0047E369: lea eax, var_54
  loc_0047E36C: push eax
  loc_0047E36D: lea ecx, var_44
  loc_0047E370: push ecx
  loc_0047E371: lea edx, var_64
  loc_0047E374: push edx
  loc_0047E375: call [00401094h] ; rtcVarFromFormatVar
  loc_0047E37B: lea eax, var_64
  loc_0047E37E: push eax
  loc_0047E37F: call [00401040h] ; __vbaStrVarMove
  loc_0047E385: mov var_6C, eax
  loc_0047E388: mov var_74, 00000008h
  loc_0047E38F: mov eax, 00000010h
  loc_0047E394: call 0040C690h ; __vbaChkstk
  loc_0047E399: mov ecx, esp
  loc_0047E39B: mov edx, var_74
  loc_0047E39E: mov [ecx], edx
  loc_0047E3A0: mov eax, var_70
  loc_0047E3A3: mov [ecx+00000004h], eax
  loc_0047E3A6: mov edx, var_6C
  loc_0047E3A9: mov [ecx+00000008h], edx
  loc_0047E3AC: mov eax, var_68
  loc_0047E3AF: mov [ecx+0000000Ch], eax
  loc_0047E3B2: push 00000044h
  loc_0047E3B4: mov ecx, arg_8
  loc_0047E3B7: mov edx, [ecx]
  loc_0047E3B9: mov eax, arg_8
  loc_0047E3BC: push eax
  loc_0047E3BD: call [edx+00000344h]
  loc_0047E3C3: push eax
  loc_0047E3C4: lea ecx, var_34
  loc_0047E3C7: push ecx
  loc_0047E3C8: call [004010FCh] ; __vbaObjSet
  loc_0047E3CE: push eax
  loc_0047E3CF: call [0040137Ch] ; __vbaLateIdSt
  loc_0047E3D5: lea edx, var_34
  loc_0047E3D8: push edx
  loc_0047E3D9: lea eax, var_2C
  loc_0047E3DC: push eax
  loc_0047E3DD: push 00000002h
  loc_0047E3DF: call [00401058h] ; __vbaFreeObjList
  loc_0047E3E5: add esp, 0000000Ch
  loc_0047E3E8: lea ecx, var_74
  loc_0047E3EB: push ecx
  loc_0047E3EC: lea edx, var_64
  loc_0047E3EF: push edx
  loc_0047E3F0: lea eax, var_54
  loc_0047E3F3: push eax
  loc_0047E3F4: lea ecx, var_44
  loc_0047E3F7: push ecx
  loc_0047E3F8: push 00000004h
  loc_0047E3FA: call [0040104Ch] ; __vbaFreeVarList
  loc_0047E400: add esp, 00000014h
  loc_0047E403: mov var_4, 00000026h
  loc_0047E40A: lea edx, var_2C
  loc_0047E40D: push edx
  loc_0047E40E: mov eax, var_DC
  loc_0047E414: mov ecx, [eax]
  loc_0047E416: mov edx, var_DC
  loc_0047E41C: push edx
  loc_0047E41D: call [ecx+00000054h]
  loc_0047E420: fnclex
  loc_0047E422: mov var_C4, eax
  loc_0047E428: cmp var_C4, 00000000h
  loc_0047E42F: jge 0047E454h
  loc_0047E431: push 00000054h
  loc_0047E433: push 00419CCCh
  loc_0047E438: mov eax, var_DC
  loc_0047E43E: push eax
  loc_0047E43F: mov ecx, var_C4
  loc_0047E445: push ecx
  loc_0047E446: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047E44C: mov var_16C, eax
  loc_0047E452: jmp 0047E45Eh
  loc_0047E454: mov var_16C, 00000000h
  loc_0047E45E: mov edx, var_2C
  loc_0047E461: mov var_C8, edx
  loc_0047E467: mov var_7C, 00419E24h ; "Vl_Acumulado"
  loc_0047E46E: mov var_84, 00000008h
  loc_0047E478: lea eax, var_30
  loc_0047E47B: push eax
  loc_0047E47C: mov eax, 00000010h
  loc_0047E481: call 0040C690h ; __vbaChkstk
  loc_0047E486: mov ecx, esp
  loc_0047E488: mov edx, var_84
  loc_0047E48E: mov [ecx], edx
  loc_0047E490: mov eax, var_80
  loc_0047E493: mov [ecx+00000004h], eax
  loc_0047E496: mov edx, var_7C
  loc_0047E499: mov [ecx+00000008h], edx
  loc_0047E49C: mov eax, var_78
  loc_0047E49F: mov [ecx+0000000Ch], eax
  loc_0047E4A2: mov ecx, var_C8
  loc_0047E4A8: mov edx, [ecx]
  loc_0047E4AA: mov eax, var_C8
  loc_0047E4B0: push eax
  loc_0047E4B1: call [edx+00000028h]
  loc_0047E4B4: fnclex
  loc_0047E4B6: mov var_CC, eax
  loc_0047E4BC: cmp var_CC, 00000000h
  loc_0047E4C3: jge 0047E4E8h
  loc_0047E4C5: push 00000028h
  loc_0047E4C7: push 00419D9Ch
  loc_0047E4CC: mov ecx, var_C8
  loc_0047E4D2: push ecx
  loc_0047E4D3: mov edx, var_CC
  loc_0047E4D9: push edx
  loc_0047E4DA: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047E4E0: mov var_170, eax
  loc_0047E4E6: jmp 0047E4F2h
  loc_0047E4E8: mov var_170, 00000000h
  loc_0047E4F2: mov var_8C, 00419DB0h ; "#0.00"
  loc_0047E4FC: mov var_94, 00000008h
  loc_0047E506: lea edx, var_94
  loc_0047E50C: lea ecx, var_54
  loc_0047E50F: call [0040130Ch] ; __vbaVarDup
  loc_0047E515: mov eax, var_30
  loc_0047E518: mov var_10C, eax
  loc_0047E51E: mov var_30, 00000000h
  loc_0047E525: mov ecx, var_10C
  loc_0047E52B: mov var_3C, ecx
  loc_0047E52E: mov var_44, 00000009h
  loc_0047E535: push 00000001h
  loc_0047E537: push 00000001h
  loc_0047E539: lea edx, var_54
  loc_0047E53C: push edx
  loc_0047E53D: lea eax, var_44
  loc_0047E540: push eax
  loc_0047E541: lea ecx, var_64
  loc_0047E544: push ecx
  loc_0047E545: call [00401094h] ; rtcVarFromFormatVar
  loc_0047E54B: lea edx, var_64
  loc_0047E54E: push edx
  loc_0047E54F: call [00401040h] ; __vbaStrVarMove
  loc_0047E555: mov var_6C, eax
  loc_0047E558: mov var_74, 00000008h
  loc_0047E55F: mov eax, 00000010h
  loc_0047E564: call 0040C690h ; __vbaChkstk
  loc_0047E569: mov eax, esp
  loc_0047E56B: mov ecx, var_74
  loc_0047E56E: mov [eax], ecx
  loc_0047E570: mov edx, var_70
  loc_0047E573: mov [eax+00000004h], edx
  loc_0047E576: mov ecx, var_6C
  loc_0047E579: mov [eax+00000008h], ecx
  loc_0047E57C: mov edx, var_68
  loc_0047E57F: mov [eax+0000000Ch], edx
  loc_0047E582: push 00000044h
  loc_0047E584: mov eax, arg_8
  loc_0047E587: mov ecx, [eax]
  loc_0047E589: mov edx, arg_8
  loc_0047E58C: push edx
  loc_0047E58D: call [ecx+0000034Ch]
  loc_0047E593: push eax
  loc_0047E594: lea eax, var_34
  loc_0047E597: push eax
  loc_0047E598: call [004010FCh] ; __vbaObjSet
  loc_0047E59E: push eax
  loc_0047E59F: call [0040137Ch] ; __vbaLateIdSt
  loc_0047E5A5: lea ecx, var_34
  loc_0047E5A8: push ecx
  loc_0047E5A9: lea edx, var_2C
  loc_0047E5AC: push edx
  loc_0047E5AD: push 00000002h
  loc_0047E5AF: call [00401058h] ; __vbaFreeObjList
  loc_0047E5B5: add esp, 0000000Ch
  loc_0047E5B8: lea eax, var_74
  loc_0047E5BB: push eax
  loc_0047E5BC: lea ecx, var_64
  loc_0047E5BF: push ecx
  loc_0047E5C0: lea edx, var_54
  loc_0047E5C3: push edx
  loc_0047E5C4: lea eax, var_44
  loc_0047E5C7: push eax
  loc_0047E5C8: push 00000004h
  loc_0047E5CA: call [0040104Ch] ; __vbaFreeVarList
  loc_0047E5D0: add esp, 00000014h
  loc_0047E5D3: mov var_4, 00000028h
  loc_0047E5DA: lea ecx, var_2C
  loc_0047E5DD: push ecx
  loc_0047E5DE: mov edx, var_DC
  loc_0047E5E4: mov eax, [edx]
  loc_0047E5E6: mov ecx, var_DC
  loc_0047E5EC: push ecx
  loc_0047E5ED: call [eax+00000054h]
  loc_0047E5F0: fnclex
  loc_0047E5F2: mov var_C4, eax
  loc_0047E5F8: cmp var_C4, 00000000h
  loc_0047E5FF: jge 0047E624h
  loc_0047E601: push 00000054h
  loc_0047E603: push 00419CCCh
  loc_0047E608: mov edx, var_DC
  loc_0047E60E: push edx
  loc_0047E60F: mov eax, var_C4
  loc_0047E615: push eax
  loc_0047E616: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047E61C: mov var_174, eax
  loc_0047E622: jmp 0047E62Eh
  loc_0047E624: mov var_174, 00000000h
  loc_0047E62E: mov ecx, var_2C
  loc_0047E631: mov var_C8, ecx
  loc_0047E637: mov var_7C, 00419E44h ; "Vl_SuperBingo"
  loc_0047E63E: mov var_84, 00000008h
  loc_0047E648: lea edx, var_30
  loc_0047E64B: push edx
  loc_0047E64C: mov eax, 00000010h
  loc_0047E651: call 0040C690h ; __vbaChkstk
  loc_0047E656: mov eax, esp
  loc_0047E658: mov ecx, var_84
  loc_0047E65E: mov [eax], ecx
  loc_0047E660: mov edx, var_80
  loc_0047E663: mov [eax+00000004h], edx
  loc_0047E666: mov ecx, var_7C
  loc_0047E669: mov [eax+00000008h], ecx
  loc_0047E66C: mov edx, var_78
  loc_0047E66F: mov [eax+0000000Ch], edx
  loc_0047E672: mov eax, var_C8
  loc_0047E678: mov ecx, [eax]
  loc_0047E67A: mov edx, var_C8
  loc_0047E680: push edx
  loc_0047E681: call [ecx+00000028h]
  loc_0047E684: fnclex
  loc_0047E686: mov var_CC, eax
  loc_0047E68C: cmp var_CC, 00000000h
  loc_0047E693: jge 0047E6B8h
  loc_0047E695: push 00000028h
  loc_0047E697: push 00419D9Ch
  loc_0047E69C: mov eax, var_C8
  loc_0047E6A2: push eax
  loc_0047E6A3: mov ecx, var_CC
  loc_0047E6A9: push ecx
  loc_0047E6AA: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047E6B0: mov var_178, eax
  loc_0047E6B6: jmp 0047E6C2h
  loc_0047E6B8: mov var_178, 00000000h
  loc_0047E6C2: mov var_8C, 00419DB0h ; "#0.00"
  loc_0047E6CC: mov var_94, 00000008h
  loc_0047E6D6: lea edx, var_94
  loc_0047E6DC: lea ecx, var_54
  loc_0047E6DF: call [0040130Ch] ; __vbaVarDup
  loc_0047E6E5: mov edx, var_30
  loc_0047E6E8: mov var_110, edx
  loc_0047E6EE: mov var_30, 00000000h
  loc_0047E6F5: mov eax, var_110
  loc_0047E6FB: mov var_3C, eax
  loc_0047E6FE: mov var_44, 00000009h
  loc_0047E705: push 00000001h
  loc_0047E707: push 00000001h
  loc_0047E709: lea ecx, var_54
  loc_0047E70C: push ecx
  loc_0047E70D: lea edx, var_44
  loc_0047E710: push edx
  loc_0047E711: lea eax, var_64
  loc_0047E714: push eax
  loc_0047E715: call [00401094h] ; rtcVarFromFormatVar
  loc_0047E71B: lea ecx, var_64
  loc_0047E71E: push ecx
  loc_0047E71F: call [00401040h] ; __vbaStrVarMove
  loc_0047E725: mov var_6C, eax
  loc_0047E728: mov var_74, 00000008h
  loc_0047E72F: mov eax, 00000010h
  loc_0047E734: call 0040C690h ; __vbaChkstk
  loc_0047E739: mov edx, esp
  loc_0047E73B: mov eax, var_74
  loc_0047E73E: mov [edx], eax
  loc_0047E740: mov ecx, var_70
  loc_0047E743: mov [edx+00000004h], ecx
  loc_0047E746: mov eax, var_6C
  loc_0047E749: mov [edx+00000008h], eax
  loc_0047E74C: mov ecx, var_68
  loc_0047E74F: mov [edx+0000000Ch], ecx
  loc_0047E752: push 00000044h
  loc_0047E754: mov edx, arg_8
  loc_0047E757: mov eax, [edx]
  loc_0047E759: mov ecx, arg_8
  loc_0047E75C: push ecx
  loc_0047E75D: call [eax+00000354h]
  loc_0047E763: push eax
  loc_0047E764: lea edx, var_34
  loc_0047E767: push edx
  loc_0047E768: call [004010FCh] ; __vbaObjSet
  loc_0047E76E: push eax
  loc_0047E76F: call [0040137Ch] ; __vbaLateIdSt
  loc_0047E775: lea eax, var_34
  loc_0047E778: push eax
  loc_0047E779: lea ecx, var_2C
  loc_0047E77C: push ecx
  loc_0047E77D: push 00000002h
  loc_0047E77F: call [00401058h] ; __vbaFreeObjList
  loc_0047E785: add esp, 0000000Ch
  loc_0047E788: lea edx, var_74
  loc_0047E78B: push edx
  loc_0047E78C: lea eax, var_64
  loc_0047E78F: push eax
  loc_0047E790: lea ecx, var_54
  loc_0047E793: push ecx
  loc_0047E794: lea edx, var_44
  loc_0047E797: push edx
  loc_0047E798: push 00000004h
  loc_0047E79A: call [0040104Ch] ; __vbaFreeVarList
  loc_0047E7A0: add esp, 00000014h
  loc_0047E7A3: mov var_4, 0000002Ah
  loc_0047E7AA: lea eax, var_2C
  loc_0047E7AD: push eax
  loc_0047E7AE: mov ecx, var_DC
  loc_0047E7B4: mov edx, [ecx]
  loc_0047E7B6: mov eax, var_DC
  loc_0047E7BC: push eax
  loc_0047E7BD: call [edx+00000054h]
  loc_0047E7C0: fnclex
  loc_0047E7C2: mov var_C4, eax
  loc_0047E7C8: cmp var_C4, 00000000h
  loc_0047E7CF: jge 0047E7F4h
  loc_0047E7D1: push 00000054h
  loc_0047E7D3: push 00419CCCh
  loc_0047E7D8: mov ecx, var_DC
  loc_0047E7DE: push ecx
  loc_0047E7DF: mov edx, var_C4
  loc_0047E7E5: push edx
  loc_0047E7E6: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047E7EC: mov var_17C, eax
  loc_0047E7F2: jmp 0047E7FEh
  loc_0047E7F4: mov var_17C, 00000000h
  loc_0047E7FE: mov eax, var_2C
  loc_0047E801: mov var_C8, eax
  loc_0047E807: mov var_7C, 00419E64h ; "Qt_BolaMaxima"
  loc_0047E80E: mov var_84, 00000008h
  loc_0047E818: lea ecx, var_30
  loc_0047E81B: push ecx
  loc_0047E81C: mov eax, 00000010h
  loc_0047E821: call 0040C690h ; __vbaChkstk
  loc_0047E826: mov edx, esp
  loc_0047E828: mov eax, var_84
  loc_0047E82E: mov [edx], eax
  loc_0047E830: mov ecx, var_80
  loc_0047E833: mov [edx+00000004h], ecx
  loc_0047E836: mov eax, var_7C
  loc_0047E839: mov [edx+00000008h], eax
  loc_0047E83C: mov ecx, var_78
  loc_0047E83F: mov [edx+0000000Ch], ecx
  loc_0047E842: mov edx, var_C8
  loc_0047E848: mov eax, [edx]
  loc_0047E84A: mov ecx, var_C8
  loc_0047E850: push ecx
  loc_0047E851: call [eax+00000028h]
  loc_0047E854: fnclex
  loc_0047E856: mov var_CC, eax
  loc_0047E85C: cmp var_CC, 00000000h
  loc_0047E863: jge 0047E888h
  loc_0047E865: push 00000028h
  loc_0047E867: push 00419D9Ch
  loc_0047E86C: mov edx, var_C8
  loc_0047E872: push edx
  loc_0047E873: mov eax, var_CC
  loc_0047E879: push eax
  loc_0047E87A: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047E880: mov var_180, eax
  loc_0047E886: jmp 0047E892h
  loc_0047E888: mov var_180, 00000000h
  loc_0047E892: mov var_8C, 00419E84h ; "#0"
  loc_0047E89C: mov var_94, 00000008h
  loc_0047E8A6: lea edx, var_94
  loc_0047E8AC: lea ecx, var_54
  loc_0047E8AF: call [0040130Ch] ; __vbaVarDup
  loc_0047E8B5: mov ecx, var_30
  loc_0047E8B8: mov var_114, ecx
  loc_0047E8BE: mov var_30, 00000000h
  loc_0047E8C5: mov edx, var_114
  loc_0047E8CB: mov var_3C, edx
  loc_0047E8CE: mov var_44, 00000009h
  loc_0047E8D5: push 00000001h
  loc_0047E8D7: push 00000001h
  loc_0047E8D9: lea eax, var_54
  loc_0047E8DC: push eax
  loc_0047E8DD: lea ecx, var_44
  loc_0047E8E0: push ecx
  loc_0047E8E1: lea edx, var_64
  loc_0047E8E4: push edx
  loc_0047E8E5: call [00401094h] ; rtcVarFromFormatVar
  loc_0047E8EB: mov eax, 00000010h
  loc_0047E8F0: call 0040C690h ; __vbaChkstk
  loc_0047E8F5: mov eax, esp
  loc_0047E8F7: mov ecx, var_64
  loc_0047E8FA: mov [eax], ecx
  loc_0047E8FC: mov edx, var_60
  loc_0047E8FF: mov [eax+00000004h], edx
  loc_0047E902: mov ecx, var_5C
  loc_0047E905: mov [eax+00000008h], ecx
  loc_0047E908: mov edx, var_58
  loc_0047E90B: mov [eax+0000000Ch], edx
  loc_0047E90E: push 00000000h
  loc_0047E910: mov eax, arg_8
  loc_0047E913: mov ecx, [eax]
  loc_0047E915: mov edx, arg_8
  loc_0047E918: push edx
  loc_0047E919: call [ecx+0000035Ch]
  loc_0047E91F: push eax
  loc_0047E920: lea eax, var_34
  loc_0047E923: push eax
  loc_0047E924: call [004010FCh] ; __vbaObjSet
  loc_0047E92A: push eax
  loc_0047E92B: call [0040137Ch] ; __vbaLateIdSt
  loc_0047E931: lea ecx, var_34
  loc_0047E934: push ecx
  loc_0047E935: lea edx, var_2C
  loc_0047E938: push edx
  loc_0047E939: push 00000002h
  loc_0047E93B: call [00401058h] ; __vbaFreeObjList
  loc_0047E941: add esp, 0000000Ch
  loc_0047E944: lea eax, var_64
  loc_0047E947: push eax
  loc_0047E948: lea ecx, var_54
  loc_0047E94B: push ecx
  loc_0047E94C: lea edx, var_44
  loc_0047E94F: push edx
  loc_0047E950: push 00000003h
  loc_0047E952: call [0040104Ch] ; __vbaFreeVarList
  loc_0047E958: add esp, 00000010h
  loc_0047E95B: mov var_4, 0000002Ch
  loc_0047E962: lea eax, var_2C
  loc_0047E965: push eax
  loc_0047E966: mov ecx, var_DC
  loc_0047E96C: mov edx, [ecx]
  loc_0047E96E: mov eax, var_DC
  loc_0047E974: push eax
  loc_0047E975: call [edx+00000054h]
  loc_0047E978: fnclex
  loc_0047E97A: mov var_C4, eax
  loc_0047E980: cmp var_C4, 00000000h
  loc_0047E987: jge 0047E9ACh
  loc_0047E989: push 00000054h
  loc_0047E98B: push 00419CCCh
  loc_0047E990: mov ecx, var_DC
  loc_0047E996: push ecx
  loc_0047E997: mov edx, var_C4
  loc_0047E99D: push edx
  loc_0047E99E: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047E9A4: mov var_184, eax
  loc_0047E9AA: jmp 0047E9B6h
  loc_0047E9AC: mov var_184, 00000000h
  loc_0047E9B6: mov eax, var_2C
  loc_0047E9B9: mov var_C8, eax
  loc_0047E9BF: mov var_7C, 00419E90h ; "Qt_CartJogador"
  loc_0047E9C6: mov var_84, 00000008h
  loc_0047E9D0: lea ecx, var_30
  loc_0047E9D3: push ecx
  loc_0047E9D4: mov eax, 00000010h
  loc_0047E9D9: call 0040C690h ; __vbaChkstk
  loc_0047E9DE: mov edx, esp
  loc_0047E9E0: mov eax, var_84
  loc_0047E9E6: mov [edx], eax
  loc_0047E9E8: mov ecx, var_80
  loc_0047E9EB: mov [edx+00000004h], ecx
  loc_0047E9EE: mov eax, var_7C
  loc_0047E9F1: mov [edx+00000008h], eax
  loc_0047E9F4: mov ecx, var_78
  loc_0047E9F7: mov [edx+0000000Ch], ecx
  loc_0047E9FA: mov edx, var_C8
  loc_0047EA00: mov eax, [edx]
  loc_0047EA02: mov ecx, var_C8
  loc_0047EA08: push ecx
  loc_0047EA09: call [eax+00000028h]
  loc_0047EA0C: fnclex
  loc_0047EA0E: mov var_CC, eax
  loc_0047EA14: cmp var_CC, 00000000h
  loc_0047EA1B: jge 0047EA40h
  loc_0047EA1D: push 00000028h
  loc_0047EA1F: push 00419D9Ch
  loc_0047EA24: mov edx, var_C8
  loc_0047EA2A: push edx
  loc_0047EA2B: mov eax, var_CC
  loc_0047EA31: push eax
  loc_0047EA32: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047EA38: mov var_188, eax
  loc_0047EA3E: jmp 0047EA4Ah
  loc_0047EA40: mov var_188, 00000000h
  loc_0047EA4A: mov var_8C, 00419E84h ; "#0"
  loc_0047EA54: mov var_94, 00000008h
  loc_0047EA5E: lea edx, var_94
  loc_0047EA64: lea ecx, var_54
  loc_0047EA67: call [0040130Ch] ; __vbaVarDup
  loc_0047EA6D: mov ecx, var_30
  loc_0047EA70: mov var_118, ecx
  loc_0047EA76: mov var_30, 00000000h
  loc_0047EA7D: mov edx, var_118
  loc_0047EA83: mov var_3C, edx
  loc_0047EA86: mov var_44, 00000009h
  loc_0047EA8D: push 00000001h
  loc_0047EA8F: push 00000001h
  loc_0047EA91: lea eax, var_54
  loc_0047EA94: push eax
  loc_0047EA95: lea ecx, var_44
  loc_0047EA98: push ecx
  loc_0047EA99: lea edx, var_64
  loc_0047EA9C: push edx
  loc_0047EA9D: call [00401094h] ; rtcVarFromFormatVar
  loc_0047EAA3: lea eax, var_64
  loc_0047EAA6: push eax
  loc_0047EAA7: call [00401040h] ; __vbaStrVarMove
  loc_0047EAAD: mov var_6C, eax
  loc_0047EAB0: mov var_74, 00000008h
  loc_0047EAB7: mov eax, 00000010h
  loc_0047EABC: call 0040C690h ; __vbaChkstk
  loc_0047EAC1: mov ecx, esp
  loc_0047EAC3: mov edx, var_74
  loc_0047EAC6: mov [ecx], edx
  loc_0047EAC8: mov eax, var_70
  loc_0047EACB: mov [ecx+00000004h], eax
  loc_0047EACE: mov edx, var_6C
  loc_0047EAD1: mov [ecx+00000008h], edx
  loc_0047EAD4: mov eax, var_68
  loc_0047EAD7: mov [ecx+0000000Ch], eax
  loc_0047EADA: push 00000044h
  loc_0047EADC: mov ecx, arg_8
  loc_0047EADF: mov edx, [ecx]
  loc_0047EAE1: mov eax, arg_8
  loc_0047EAE4: push eax
  loc_0047EAE5: call [edx+00000374h]
  loc_0047EAEB: push eax
  loc_0047EAEC: lea ecx, var_34
  loc_0047EAEF: push ecx
  loc_0047EAF0: call [004010FCh] ; __vbaObjSet
  loc_0047EAF6: push eax
  loc_0047EAF7: call [0040137Ch] ; __vbaLateIdSt
  loc_0047EAFD: lea edx, var_34
  loc_0047EB00: push edx
  loc_0047EB01: lea eax, var_2C
  loc_0047EB04: push eax
  loc_0047EB05: push 00000002h
  loc_0047EB07: call [00401058h] ; __vbaFreeObjList
  loc_0047EB0D: add esp, 0000000Ch
  loc_0047EB10: lea ecx, var_74
  loc_0047EB13: push ecx
  loc_0047EB14: lea edx, var_64
  loc_0047EB17: push edx
  loc_0047EB18: lea eax, var_54
  loc_0047EB1B: push eax
  loc_0047EB1C: lea ecx, var_44
  loc_0047EB1F: push ecx
  loc_0047EB20: push 00000004h
  loc_0047EB22: call [0040104Ch] ; __vbaFreeVarList
  loc_0047EB28: add esp, 00000014h
  loc_0047EB2B: mov var_4, 0000002Eh
  loc_0047EB32: lea edx, var_2C
  loc_0047EB35: push edx
  loc_0047EB36: mov eax, var_DC
  loc_0047EB3C: mov ecx, [eax]
  loc_0047EB3E: mov edx, var_DC
  loc_0047EB44: push edx
  loc_0047EB45: call [ecx+00000054h]
  loc_0047EB48: fnclex
  loc_0047EB4A: mov var_C4, eax
  loc_0047EB50: cmp var_C4, 00000000h
  loc_0047EB57: jge 0047EB7Ch
  loc_0047EB59: push 00000054h
  loc_0047EB5B: push 00419CCCh
  loc_0047EB60: mov eax, var_DC
  loc_0047EB66: push eax
  loc_0047EB67: mov ecx, var_C4
  loc_0047EB6D: push ecx
  loc_0047EB6E: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047EB74: mov var_18C, eax
  loc_0047EB7A: jmp 0047EB86h
  loc_0047EB7C: mov var_18C, 00000000h
  loc_0047EB86: mov edx, var_2C
  loc_0047EB89: mov var_C8, edx
  loc_0047EB8F: mov var_7C, 00419EB4h ; "TipoSerie"
  loc_0047EB96: mov var_84, 00000008h
  loc_0047EBA0: lea eax, var_30
  loc_0047EBA3: push eax
  loc_0047EBA4: mov eax, 00000010h
  loc_0047EBA9: call 0040C690h ; __vbaChkstk
  loc_0047EBAE: mov ecx, esp
  loc_0047EBB0: mov edx, var_84
  loc_0047EBB6: mov [ecx], edx
  loc_0047EBB8: mov eax, var_80
  loc_0047EBBB: mov [ecx+00000004h], eax
  loc_0047EBBE: mov edx, var_7C
  loc_0047EBC1: mov [ecx+00000008h], edx
  loc_0047EBC4: mov eax, var_78
  loc_0047EBC7: mov [ecx+0000000Ch], eax
  loc_0047EBCA: mov ecx, var_C8
  loc_0047EBD0: mov edx, [ecx]
  loc_0047EBD2: mov eax, var_C8
  loc_0047EBD8: push eax
  loc_0047EBD9: call [edx+00000028h]
  loc_0047EBDC: fnclex
  loc_0047EBDE: mov var_CC, eax
  loc_0047EBE4: cmp var_CC, 00000000h
  loc_0047EBEB: jge 0047EC10h
  loc_0047EBED: push 00000028h
  loc_0047EBEF: push 00419D9Ch
  loc_0047EBF4: mov ecx, var_C8
  loc_0047EBFA: push ecx
  loc_0047EBFB: mov edx, var_CC
  loc_0047EC01: push edx
  loc_0047EC02: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047EC08: mov var_190, eax
  loc_0047EC0E: jmp 0047EC1Ah
  loc_0047EC10: mov var_190, 00000000h
  loc_0047EC1A: mov eax, var_30
  loc_0047EC1D: mov var_D0, eax
  loc_0047EC23: lea ecx, var_44
  loc_0047EC26: push ecx
  loc_0047EC27: mov edx, var_D0
  loc_0047EC2D: mov eax, [edx]
  loc_0047EC2F: mov ecx, var_D0
  loc_0047EC35: push ecx
  loc_0047EC36: call [eax+00000034h]
  loc_0047EC39: fnclex
  loc_0047EC3B: mov var_D4, eax
  loc_0047EC41: cmp var_D4, 00000000h
  loc_0047EC48: jge 0047EC6Dh
  loc_0047EC4A: push 00000034h
  loc_0047EC4C: push 00419CDCh
  loc_0047EC51: mov edx, var_D0
  loc_0047EC57: push edx
  loc_0047EC58: mov eax, var_D4
  loc_0047EC5E: push eax
  loc_0047EC5F: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047EC65: mov var_194, eax
  loc_0047EC6B: jmp 0047EC77h
  loc_0047EC6D: mov var_194, 00000000h
  loc_0047EC77: mov var_8C, 004185A8h
  loc_0047EC81: mov var_94, 00008008h
  loc_0047EC8B: lea ecx, var_44
  loc_0047EC8E: push ecx
  loc_0047EC8F: lea edx, var_94
  loc_0047EC95: push edx
  loc_0047EC96: call [00401198h] ; __vbaVarTstEq
  loc_0047EC9C: mov var_D8, ax
  loc_0047ECA3: lea eax, var_30
  loc_0047ECA6: push eax
  loc_0047ECA7: lea ecx, var_2C
  loc_0047ECAA: push ecx
  loc_0047ECAB: push 00000002h
  loc_0047ECAD: call [00401058h] ; __vbaFreeObjList
  loc_0047ECB3: add esp, 0000000Ch
  loc_0047ECB6: lea ecx, var_44
  loc_0047ECB9: call [00401034h] ; __vbaFreeVar
  loc_0047ECBF: movsx edx, var_D8
  loc_0047ECC6: test edx, edx
  loc_0047ECC8: jz 0047EE63h
  loc_0047ECCE: mov var_4, 00000030h
  loc_0047ECD5: mov var_9C, 004185A8h
  loc_0047ECDF: mov var_A4, 00000008h
  loc_0047ECE9: mov var_7C, 00000000h
  loc_0047ECF0: mov var_84, 00000002h
  loc_0047ECFA: mov eax, 00000010h
  loc_0047ECFF: call 0040C690h ; __vbaChkstk
  loc_0047ED04: mov eax, esp
  loc_0047ED06: mov ecx, var_A4
  loc_0047ED0C: mov [eax], ecx
  loc_0047ED0E: mov edx, var_A0
  loc_0047ED14: mov [eax+00000004h], edx
  loc_0047ED17: mov ecx, var_9C
  loc_0047ED1D: mov [eax+00000008h], ecx
  loc_0047ED20: mov edx, var_98
  loc_0047ED26: mov [eax+0000000Ch], edx
  loc_0047ED29: push 00000010h
  loc_0047ED2B: push 004194E8h
  loc_0047ED30: mov eax, 00000010h
  loc_0047ED35: call 0040C690h ; __vbaChkstk
  loc_0047ED3A: mov eax, esp
  loc_0047ED3C: mov ecx, var_84
  loc_0047ED42: mov [eax], ecx
  loc_0047ED44: mov edx, var_80
  loc_0047ED47: mov [eax+00000004h], edx
  loc_0047ED4A: mov ecx, var_7C
  loc_0047ED4D: mov [eax+00000008h], ecx
  loc_0047ED50: mov edx, var_78
  loc_0047ED53: mov [eax+0000000Ch], edx
  loc_0047ED56: push 00000001h
  loc_0047ED58: push 00000000h
  loc_0047ED5A: push 004194D8h
  loc_0047ED5F: push 00000000h
  loc_0047ED61: push 000003E9h
  loc_0047ED66: mov eax, arg_8
  loc_0047ED69: mov ecx, [eax]
  loc_0047ED6B: mov edx, arg_8
  loc_0047ED6E: push edx
  loc_0047ED6F: call [ecx+00000364h]
  loc_0047ED75: push eax
  loc_0047ED76: lea eax, var_2C
  loc_0047ED79: push eax
  loc_0047ED7A: call [004010FCh] ; __vbaObjSet
  loc_0047ED80: push eax
  loc_0047ED81: lea ecx, var_44
  loc_0047ED84: push ecx
  loc_0047ED85: call [004011D4h] ; __vbaLateIdCallLd
  loc_0047ED8B: add esp, 00000010h
  loc_0047ED8E: push eax
  loc_0047ED8F: call [004011C4h] ; __vbaCastObjVar
  loc_0047ED95: push eax
  loc_0047ED96: lea edx, var_30
  loc_0047ED99: push edx
  loc_0047ED9A: call [004010FCh] ; __vbaObjSet
  loc_0047EDA0: push eax
  loc_0047EDA1: lea eax, var_54
  loc_0047EDA4: push eax
  loc_0047EDA5: call [004011D4h] ; __vbaLateIdCallLd
  loc_0047EDAB: add esp, 00000020h
  loc_0047EDAE: push eax
  loc_0047EDAF: call [004011C4h] ; __vbaCastObjVar
  loc_0047EDB5: push eax
  loc_0047EDB6: lea ecx, var_34
  loc_0047EDB9: push ecx
  loc_0047EDBA: call [004010FCh] ; __vbaObjSet
  loc_0047EDC0: push eax
  loc_0047EDC1: call [0040137Ch] ; __vbaLateIdSt
  loc_0047EDC7: lea edx, var_34
  loc_0047EDCA: push edx
  loc_0047EDCB: lea eax, var_30
  loc_0047EDCE: push eax
  loc_0047EDCF: lea ecx, var_2C
  loc_0047EDD2: push ecx
  loc_0047EDD3: push 00000003h
  loc_0047EDD5: call [00401058h] ; __vbaFreeObjList
  loc_0047EDDB: add esp, 00000010h
  loc_0047EDDE: lea edx, var_54
  loc_0047EDE1: push edx
  loc_0047EDE2: lea eax, var_44
  loc_0047EDE5: push eax
  loc_0047EDE6: push 00000002h
  loc_0047EDE8: call [0040104Ch] ; __vbaFreeVarList
  loc_0047EDEE: add esp, 0000000Ch
  loc_0047EDF1: mov var_4, 00000032h
  loc_0047EDF8: mov var_7C, 00419CF0h ; "12000 cartelas"
  loc_0047EDFF: mov var_84, 00000008h
  loc_0047EE09: mov eax, 00000010h
  loc_0047EE0E: call 0040C690h ; __vbaChkstk
  loc_0047EE13: mov ecx, esp
  loc_0047EE15: mov edx, var_84
  loc_0047EE1B: mov [ecx], edx
  loc_0047EE1D: mov eax, var_80
  loc_0047EE20: mov [ecx+00000004h], eax
  loc_0047EE23: mov edx, var_7C
  loc_0047EE26: mov [ecx+00000008h], edx
  loc_0047EE29: mov eax, var_78
  loc_0047EE2C: mov [ecx+0000000Ch], eax
  loc_0047EE2F: push FFFFFDFBh
  loc_0047EE34: mov ecx, arg_8
  loc_0047EE37: mov edx, [ecx]
  loc_0047EE39: mov eax, arg_8
  loc_0047EE3C: push eax
  loc_0047EE3D: call [edx+00000364h]
  loc_0047EE43: push eax
  loc_0047EE44: lea ecx, var_2C
  loc_0047EE47: push ecx
  loc_0047EE48: call [004010FCh] ; __vbaObjSet
  loc_0047EE4E: push eax
  loc_0047EE4F: call [0040137Ch] ; __vbaLateIdSt
  loc_0047EE55: lea ecx, var_2C
  loc_0047EE58: call [004013ACh] ; __vbaFreeObj
  loc_0047EE5E: jmp 0047F205h
  loc_0047EE63: mov var_4, 00000034h
  loc_0047EE6A: lea edx, var_2C
  loc_0047EE6D: push edx
  loc_0047EE6E: mov eax, var_DC
  loc_0047EE74: mov ecx, [eax]
  loc_0047EE76: mov edx, var_DC
  loc_0047EE7C: push edx
  loc_0047EE7D: call [ecx+00000054h]
  loc_0047EE80: fnclex
  loc_0047EE82: mov var_C4, eax
  loc_0047EE88: cmp var_C4, 00000000h
  loc_0047EE8F: jge 0047EEB4h
  loc_0047EE91: push 00000054h
  loc_0047EE93: push 00419CCCh
  loc_0047EE98: mov eax, var_DC
  loc_0047EE9E: push eax
  loc_0047EE9F: mov ecx, var_C4
  loc_0047EEA5: push ecx
  loc_0047EEA6: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047EEAC: mov var_198, eax
  loc_0047EEB2: jmp 0047EEBEh
  loc_0047EEB4: mov var_198, 00000000h
  loc_0047EEBE: mov edx, var_2C
  loc_0047EEC1: mov var_C8, edx
  loc_0047EEC7: mov var_7C, 00419EB4h ; "TipoSerie"
  loc_0047EECE: mov var_84, 00000008h
  loc_0047EED8: lea eax, var_30
  loc_0047EEDB: push eax
  loc_0047EEDC: mov eax, 00000010h
  loc_0047EEE1: call 0040C690h ; __vbaChkstk
  loc_0047EEE6: mov ecx, esp
  loc_0047EEE8: mov edx, var_84
  loc_0047EEEE: mov [ecx], edx
  loc_0047EEF0: mov eax, var_80
  loc_0047EEF3: mov [ecx+00000004h], eax
  loc_0047EEF6: mov edx, var_7C
  loc_0047EEF9: mov [ecx+00000008h], edx
  loc_0047EEFC: mov eax, var_78
  loc_0047EEFF: mov [ecx+0000000Ch], eax
  loc_0047EF02: mov ecx, var_C8
  loc_0047EF08: mov edx, [ecx]
  loc_0047EF0A: mov eax, var_C8
  loc_0047EF10: push eax
  loc_0047EF11: call [edx+00000028h]
  loc_0047EF14: fnclex
  loc_0047EF16: mov var_CC, eax
  loc_0047EF1C: cmp var_CC, 00000000h
  loc_0047EF23: jge 0047EF48h
  loc_0047EF25: push 00000028h
  loc_0047EF27: push 00419D9Ch
  loc_0047EF2C: mov ecx, var_C8
  loc_0047EF32: push ecx
  loc_0047EF33: mov edx, var_CC
  loc_0047EF39: push edx
  loc_0047EF3A: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047EF40: mov var_19C, eax
  loc_0047EF46: jmp 0047EF52h
  loc_0047EF48: mov var_19C, 00000000h
  loc_0047EF52: mov eax, var_30
  loc_0047EF55: mov var_D0, eax
  loc_0047EF5B: lea ecx, var_44
  loc_0047EF5E: push ecx
  loc_0047EF5F: mov edx, var_D0
  loc_0047EF65: mov eax, [edx]
  loc_0047EF67: mov ecx, var_D0
  loc_0047EF6D: push ecx
  loc_0047EF6E: call [eax+00000034h]
  loc_0047EF71: fnclex
  loc_0047EF73: mov var_D4, eax
  loc_0047EF79: cmp var_D4, 00000000h
  loc_0047EF80: jge 0047EFA5h
  loc_0047EF82: push 00000034h
  loc_0047EF84: push 00419CDCh
  loc_0047EF89: mov edx, var_D0
  loc_0047EF8F: push edx
  loc_0047EF90: mov eax, var_D4
  loc_0047EF96: push eax
  loc_0047EF97: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047EF9D: mov var_1A0, eax
  loc_0047EFA3: jmp 0047EFAFh
  loc_0047EFA5: mov var_1A0, 00000000h
  loc_0047EFAF: mov var_8C, 00419ECCh
  loc_0047EFB9: mov var_94, 00008008h
  loc_0047EFC3: lea ecx, var_44
  loc_0047EFC6: push ecx
  loc_0047EFC7: lea edx, var_94
  loc_0047EFCD: push edx
  loc_0047EFCE: call [00401198h] ; __vbaVarTstEq
  loc_0047EFD4: mov var_D8, ax
  loc_0047EFDB: lea eax, var_30
  loc_0047EFDE: push eax
  loc_0047EFDF: lea ecx, var_2C
  loc_0047EFE2: push ecx
  loc_0047EFE3: push 00000002h
  loc_0047EFE5: call [00401058h] ; __vbaFreeObjList
  loc_0047EFEB: add esp, 0000000Ch
  loc_0047EFEE: lea ecx, var_44
  loc_0047EFF1: call [00401034h] ; __vbaFreeVar
  loc_0047EFF7: movsx edx, var_D8
  loc_0047EFFE: test edx, edx
  loc_0047F000: jz 0047F198h
  loc_0047F006: mov var_4, 00000036h
  loc_0047F00D: mov var_9C, 00419ECCh
  loc_0047F017: mov var_A4, 00000008h
  loc_0047F021: mov var_7C, 00000000h
  loc_0047F028: mov var_84, 00000002h
  loc_0047F032: mov eax, 00000010h
  loc_0047F037: call 0040C690h ; __vbaChkstk
  loc_0047F03C: mov eax, esp
  loc_0047F03E: mov ecx, var_A4
  loc_0047F044: mov [eax], ecx
  loc_0047F046: mov edx, var_A0
  loc_0047F04C: mov [eax+00000004h], edx
  loc_0047F04F: mov ecx, var_9C
  loc_0047F055: mov [eax+00000008h], ecx
  loc_0047F058: mov edx, var_98
  loc_0047F05E: mov [eax+0000000Ch], edx
  loc_0047F061: push 00000010h
  loc_0047F063: push 004194E8h
  loc_0047F068: mov eax, 00000010h
  loc_0047F06D: call 0040C690h ; __vbaChkstk
  loc_0047F072: mov eax, esp
  loc_0047F074: mov ecx, var_84
  loc_0047F07A: mov [eax], ecx
  loc_0047F07C: mov edx, var_80
  loc_0047F07F: mov [eax+00000004h], edx
  loc_0047F082: mov ecx, var_7C
  loc_0047F085: mov [eax+00000008h], ecx
  loc_0047F088: mov edx, var_78
  loc_0047F08B: mov [eax+0000000Ch], edx
  loc_0047F08E: push 00000001h
  loc_0047F090: push 00000000h
  loc_0047F092: push 004194D8h
  loc_0047F097: push 00000000h
  loc_0047F099: push 000003E9h
  loc_0047F09E: mov eax, arg_8
  loc_0047F0A1: mov ecx, [eax]
  loc_0047F0A3: mov edx, arg_8
  loc_0047F0A6: push edx
  loc_0047F0A7: call [ecx+00000364h]
  loc_0047F0AD: push eax
  loc_0047F0AE: lea eax, var_2C
  loc_0047F0B1: push eax
  loc_0047F0B2: call [004010FCh] ; __vbaObjSet
  loc_0047F0B8: push eax
  loc_0047F0B9: lea ecx, var_44
  loc_0047F0BC: push ecx
  loc_0047F0BD: call [004011D4h] ; __vbaLateIdCallLd
  loc_0047F0C3: add esp, 00000010h
  loc_0047F0C6: push eax
  loc_0047F0C7: call [004011C4h] ; __vbaCastObjVar
  loc_0047F0CD: push eax
  loc_0047F0CE: lea edx, var_30
  loc_0047F0D1: push edx
  loc_0047F0D2: call [004010FCh] ; __vbaObjSet
  loc_0047F0D8: push eax
  loc_0047F0D9: lea eax, var_54
  loc_0047F0DC: push eax
  loc_0047F0DD: call [004011D4h] ; __vbaLateIdCallLd
  loc_0047F0E3: add esp, 00000020h
  loc_0047F0E6: push eax
  loc_0047F0E7: call [004011C4h] ; __vbaCastObjVar
  loc_0047F0ED: push eax
  loc_0047F0EE: lea ecx, var_34
  loc_0047F0F1: push ecx
  loc_0047F0F2: call [004010FCh] ; __vbaObjSet
  loc_0047F0F8: push eax
  loc_0047F0F9: call [0040137Ch] ; __vbaLateIdSt
  loc_0047F0FF: lea edx, var_34
  loc_0047F102: push edx
  loc_0047F103: lea eax, var_30
  loc_0047F106: push eax
  loc_0047F107: lea ecx, var_2C
  loc_0047F10A: push ecx
  loc_0047F10B: push 00000003h
  loc_0047F10D: call [00401058h] ; __vbaFreeObjList
  loc_0047F113: add esp, 00000010h
  loc_0047F116: lea edx, var_54
  loc_0047F119: push edx
  loc_0047F11A: lea eax, var_44
  loc_0047F11D: push eax
  loc_0047F11E: push 00000002h
  loc_0047F120: call [0040104Ch] ; __vbaFreeVarList
  loc_0047F126: add esp, 0000000Ch
  loc_0047F129: mov var_4, 00000038h
  loc_0047F130: mov var_7C, 00419ED4h ; "24000 cartelas"
  loc_0047F137: mov var_84, 00000008h
  loc_0047F141: mov eax, 00000010h
  loc_0047F146: call 0040C690h ; __vbaChkstk
  loc_0047F14B: mov ecx, esp
  loc_0047F14D: mov edx, var_84
  loc_0047F153: mov [ecx], edx
  loc_0047F155: mov eax, var_80
  loc_0047F158: mov [ecx+00000004h], eax
  loc_0047F15B: mov edx, var_7C
  loc_0047F15E: mov [ecx+00000008h], edx
  loc_0047F161: mov eax, var_78
  loc_0047F164: mov [ecx+0000000Ch], eax
  loc_0047F167: push FFFFFDFBh
  loc_0047F16C: mov ecx, arg_8
  loc_0047F16F: mov edx, [ecx]
  loc_0047F171: mov eax, arg_8
  loc_0047F174: push eax
  loc_0047F175: call [edx+00000364h]
  loc_0047F17B: push eax
  loc_0047F17C: lea ecx, var_2C
  loc_0047F17F: push ecx
  loc_0047F180: call [004010FCh] ; __vbaObjSet
  loc_0047F186: push eax
  loc_0047F187: call [0040137Ch] ; __vbaLateIdSt
  loc_0047F18D: lea ecx, var_2C
  loc_0047F190: call [004013ACh] ; __vbaFreeObj
  loc_0047F196: jmp 0047F205h
  loc_0047F198: mov var_4, 0000003Ch
  loc_0047F19F: mov var_7C, 00418F58h
  loc_0047F1A6: mov var_84, 00000008h
  loc_0047F1B0: mov eax, 00000010h
  loc_0047F1B5: call 0040C690h ; __vbaChkstk
  loc_0047F1BA: mov edx, esp
  loc_0047F1BC: mov eax, var_84
  loc_0047F1C2: mov [edx], eax
  loc_0047F1C4: mov ecx, var_80
  loc_0047F1C7: mov [edx+00000004h], ecx
  loc_0047F1CA: mov eax, var_7C
  loc_0047F1CD: mov [edx+00000008h], eax
  loc_0047F1D0: mov ecx, var_78
  loc_0047F1D3: mov [edx+0000000Ch], ecx
  loc_0047F1D6: push FFFFFDFBh
  loc_0047F1DB: mov edx, arg_8
  loc_0047F1DE: mov eax, [edx]
  loc_0047F1E0: mov ecx, arg_8
  loc_0047F1E3: push ecx
  loc_0047F1E4: call [eax+00000364h]
  loc_0047F1EA: push eax
  loc_0047F1EB: lea edx, var_2C
  loc_0047F1EE: push edx
  loc_0047F1EF: call [004010FCh] ; __vbaObjSet
  loc_0047F1F5: push eax
  loc_0047F1F6: call [0040137Ch] ; __vbaLateIdSt
  loc_0047F1FC: lea ecx, var_2C
  loc_0047F1FF: call [004013ACh] ; __vbaFreeObj
  loc_0047F205: mov var_4, 00000040h
  loc_0047F20C: lea eax, var_2C
  loc_0047F20F: push eax
  loc_0047F210: mov ecx, var_DC
  loc_0047F216: mov edx, [ecx]
  loc_0047F218: mov eax, var_DC
  loc_0047F21E: push eax
  loc_0047F21F: call [edx+00000054h]
  loc_0047F222: fnclex
  loc_0047F224: mov var_C4, eax
  loc_0047F22A: cmp var_C4, 00000000h
  loc_0047F231: jge 0047F256h
  loc_0047F233: push 00000054h
  loc_0047F235: push 00419CCCh
  loc_0047F23A: mov ecx, var_DC
  loc_0047F240: push ecx
  loc_0047F241: mov edx, var_C4
  loc_0047F247: push edx
  loc_0047F248: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047F24E: mov var_1A4, eax
  loc_0047F254: jmp 0047F260h
  loc_0047F256: mov var_1A4, 00000000h
  loc_0047F260: mov eax, var_2C
  loc_0047F263: mov var_C8, eax
  loc_0047F269: mov var_7C, 00419EF8h ; "Fl_HabilitarPreVenda"
  loc_0047F270: mov var_84, 00000008h
  loc_0047F27A: lea ecx, var_30
  loc_0047F27D: push ecx
  loc_0047F27E: mov eax, 00000010h
  loc_0047F283: call 0040C690h ; __vbaChkstk
  loc_0047F288: mov edx, esp
  loc_0047F28A: mov eax, var_84
  loc_0047F290: mov [edx], eax
  loc_0047F292: mov ecx, var_80
  loc_0047F295: mov [edx+00000004h], ecx
  loc_0047F298: mov eax, var_7C
  loc_0047F29B: mov [edx+00000008h], eax
  loc_0047F29E: mov ecx, var_78
  loc_0047F2A1: mov [edx+0000000Ch], ecx
  loc_0047F2A4: mov edx, var_C8
  loc_0047F2AA: mov eax, [edx]
  loc_0047F2AC: mov ecx, var_C8
  loc_0047F2B2: push ecx
  loc_0047F2B3: call [eax+00000028h]
  loc_0047F2B6: fnclex
  loc_0047F2B8: mov var_CC, eax
  loc_0047F2BE: cmp var_CC, 00000000h
  loc_0047F2C5: jge 0047F2EAh
  loc_0047F2C7: push 00000028h
  loc_0047F2C9: push 00419D9Ch
  loc_0047F2CE: mov edx, var_C8
  loc_0047F2D4: push edx
  loc_0047F2D5: mov eax, var_CC
  loc_0047F2DB: push eax
  loc_0047F2DC: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047F2E2: mov var_1A8, eax
  loc_0047F2E8: jmp 0047F2F4h
  loc_0047F2EA: mov var_1A8, 00000000h
  loc_0047F2F4: mov ecx, var_30
  loc_0047F2F7: mov var_11C, ecx
  loc_0047F2FD: mov var_30, 00000000h
  loc_0047F304: mov edx, var_11C
  loc_0047F30A: mov var_3C, edx
  loc_0047F30D: mov var_44, 00000009h
  loc_0047F314: mov eax, 00000010h
  loc_0047F319: call 0040C690h ; __vbaChkstk
  loc_0047F31E: mov eax, esp
  loc_0047F320: mov ecx, var_44
  loc_0047F323: mov [eax], ecx
  loc_0047F325: mov edx, var_40
  loc_0047F328: mov [eax+00000004h], edx
  loc_0047F32B: mov ecx, var_3C
  loc_0047F32E: mov [eax+00000008h], ecx
  loc_0047F331: mov edx, var_38
  loc_0047F334: mov [eax+0000000Ch], edx
  loc_0047F337: push 0000002Fh
  loc_0047F339: mov eax, arg_8
  loc_0047F33C: mov ecx, [eax]
  loc_0047F33E: mov edx, arg_8
  loc_0047F341: push edx
  loc_0047F342: call [ecx+00000380h]
  loc_0047F348: push eax
  loc_0047F349: lea eax, var_34
  loc_0047F34C: push eax
  loc_0047F34D: call [004010FCh] ; __vbaObjSet
  loc_0047F353: push eax
  loc_0047F354: call [0040137Ch] ; __vbaLateIdSt
  loc_0047F35A: lea ecx, var_34
  loc_0047F35D: push ecx
  loc_0047F35E: lea edx, var_2C
  loc_0047F361: push edx
  loc_0047F362: push 00000002h
  loc_0047F364: call [00401058h] ; __vbaFreeObjList
  loc_0047F36A: add esp, 0000000Ch
  loc_0047F36D: lea ecx, var_44
  loc_0047F370: call [00401034h] ; __vbaFreeVar
  loc_0047F376: mov var_4, 00000042h
  loc_0047F37D: lea eax, var_2C
  loc_0047F380: push eax
  loc_0047F381: mov ecx, var_DC
  loc_0047F387: mov edx, [ecx]
  loc_0047F389: mov eax, var_DC
  loc_0047F38F: push eax
  loc_0047F390: call [edx+00000054h]
  loc_0047F393: fnclex
  loc_0047F395: mov var_C4, eax
  loc_0047F39B: cmp var_C4, 00000000h
  loc_0047F3A2: jge 0047F3C7h
  loc_0047F3A4: push 00000054h
  loc_0047F3A6: push 00419CCCh
  loc_0047F3AB: mov ecx, var_DC
  loc_0047F3B1: push ecx
  loc_0047F3B2: mov edx, var_C4
  loc_0047F3B8: push edx
  loc_0047F3B9: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047F3BF: mov var_1AC, eax
  loc_0047F3C5: jmp 0047F3D1h
  loc_0047F3C7: mov var_1AC, 00000000h
  loc_0047F3D1: mov eax, var_2C
  loc_0047F3D4: mov var_C8, eax
  loc_0047F3DA: mov var_7C, 00419F28h ; "Dt_ProxTurno"
  loc_0047F3E1: mov var_84, 00000008h
  loc_0047F3EB: lea ecx, var_30
  loc_0047F3EE: push ecx
  loc_0047F3EF: mov eax, 00000010h
  loc_0047F3F4: call 0040C690h ; __vbaChkstk
  loc_0047F3F9: mov edx, esp
  loc_0047F3FB: mov eax, var_84
  loc_0047F401: mov [edx], eax
  loc_0047F403: mov ecx, var_80
  loc_0047F406: mov [edx+00000004h], ecx
  loc_0047F409: mov eax, var_7C
  loc_0047F40C: mov [edx+00000008h], eax
  loc_0047F40F: mov ecx, var_78
  loc_0047F412: mov [edx+0000000Ch], ecx
  loc_0047F415: mov edx, var_C8
  loc_0047F41B: mov eax, [edx]
  loc_0047F41D: mov ecx, var_C8
  loc_0047F423: push ecx
  loc_0047F424: call [eax+00000028h]
  loc_0047F427: fnclex
  loc_0047F429: mov var_CC, eax
  loc_0047F42F: cmp var_CC, 00000000h
  loc_0047F436: jge 0047F45Bh
  loc_0047F438: push 00000028h
  loc_0047F43A: push 00419D9Ch
  loc_0047F43F: mov edx, var_C8
  loc_0047F445: push edx
  loc_0047F446: mov eax, var_CC
  loc_0047F44C: push eax
  loc_0047F44D: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047F453: mov var_1B0, eax
  loc_0047F459: jmp 0047F465h
  loc_0047F45B: mov var_1B0, 00000000h
  loc_0047F465: mov ecx, var_30
  loc_0047F468: mov var_120, ecx
  loc_0047F46E: mov var_30, 00000000h
  loc_0047F475: mov edx, var_120
  loc_0047F47B: mov var_3C, edx
  loc_0047F47E: mov var_44, 00000009h
  loc_0047F485: lea eax, var_44
  loc_0047F488: push eax
  loc_0047F489: call [004011A0h] ; rtcIsNull
  loc_0047F48F: not ax
  loc_0047F492: mov var_D0, ax
  loc_0047F499: lea ecx, var_2C
  loc_0047F49C: call [004013ACh] ; __vbaFreeObj
  loc_0047F4A2: lea ecx, var_44
  loc_0047F4A5: call [00401034h] ; __vbaFreeVar
  loc_0047F4AB: movsx ecx, var_D0
  loc_0047F4B2: test ecx, ecx
  loc_0047F4B4: jz 0047F7A1h
  loc_0047F4BA: mov var_4, 00000044h
  loc_0047F4C1: lea edx, var_2C
  loc_0047F4C4: push edx
  loc_0047F4C5: mov eax, var_DC
  loc_0047F4CB: mov ecx, [eax]
  loc_0047F4CD: mov edx, var_DC
  loc_0047F4D3: push edx
  loc_0047F4D4: call [ecx+00000054h]
  loc_0047F4D7: fnclex
  loc_0047F4D9: mov var_C4, eax
  loc_0047F4DF: cmp var_C4, 00000000h
  loc_0047F4E6: jge 0047F50Bh
  loc_0047F4E8: push 00000054h
  loc_0047F4EA: push 00419CCCh
  loc_0047F4EF: mov eax, var_DC
  loc_0047F4F5: push eax
  loc_0047F4F6: mov ecx, var_C4
  loc_0047F4FC: push ecx
  loc_0047F4FD: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047F503: mov var_1B4, eax
  loc_0047F509: jmp 0047F515h
  loc_0047F50B: mov var_1B4, 00000000h
  loc_0047F515: mov edx, var_2C
  loc_0047F518: mov var_C8, edx
  loc_0047F51E: mov var_7C, 00419F28h ; "Dt_ProxTurno"
  loc_0047F525: mov var_84, 00000008h
  loc_0047F52F: lea eax, var_30
  loc_0047F532: push eax
  loc_0047F533: mov eax, 00000010h
  loc_0047F538: call 0040C690h ; __vbaChkstk
  loc_0047F53D: mov ecx, esp
  loc_0047F53F: mov edx, var_84
  loc_0047F545: mov [ecx], edx
  loc_0047F547: mov eax, var_80
  loc_0047F54A: mov [ecx+00000004h], eax
  loc_0047F54D: mov edx, var_7C
  loc_0047F550: mov [ecx+00000008h], edx
  loc_0047F553: mov eax, var_78
  loc_0047F556: mov [ecx+0000000Ch], eax
  loc_0047F559: mov ecx, var_C8
  loc_0047F55F: mov edx, [ecx]
  loc_0047F561: mov eax, var_C8
  loc_0047F567: push eax
  loc_0047F568: call [edx+00000028h]
  loc_0047F56B: fnclex
  loc_0047F56D: mov var_CC, eax
  loc_0047F573: cmp var_CC, 00000000h
  loc_0047F57A: jge 0047F59Fh
  loc_0047F57C: push 00000028h
  loc_0047F57E: push 00419D9Ch
  loc_0047F583: mov ecx, var_C8
  loc_0047F589: push ecx
  loc_0047F58A: mov edx, var_CC
  loc_0047F590: push edx
  loc_0047F591: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047F597: mov var_1B8, eax
  loc_0047F59D: jmp 0047F5A9h
  loc_0047F59F: mov var_1B8, 00000000h
  loc_0047F5A9: mov eax, var_30
  loc_0047F5AC: mov var_124, eax
  loc_0047F5B2: mov var_30, 00000000h
  loc_0047F5B9: mov ecx, var_124
  loc_0047F5BF: mov var_3C, ecx
  loc_0047F5C2: mov var_44, 00000009h
  loc_0047F5C9: mov eax, 00000010h
  loc_0047F5CE: call 0040C690h ; __vbaChkstk
  loc_0047F5D3: mov edx, esp
  loc_0047F5D5: mov eax, var_44
  loc_0047F5D8: mov [edx], eax
  loc_0047F5DA: mov ecx, var_40
  loc_0047F5DD: mov [edx+00000004h], ecx
  loc_0047F5E0: mov eax, var_3C
  loc_0047F5E3: mov [edx+00000008h], eax
  loc_0047F5E6: mov ecx, var_38
  loc_0047F5E9: mov [edx+0000000Ch], ecx
  loc_0047F5EC: push 00000000h
  loc_0047F5EE: mov edx, arg_8
  loc_0047F5F1: mov eax, [edx]
  loc_0047F5F3: mov ecx, arg_8
  loc_0047F5F6: push ecx
  loc_0047F5F7: call [eax+00000388h]
  loc_0047F5FD: push eax
  loc_0047F5FE: lea edx, var_34
  loc_0047F601: push edx
  loc_0047F602: call [004010FCh] ; __vbaObjSet
  loc_0047F608: push eax
  loc_0047F609: call [0040137Ch] ; __vbaLateIdSt
  loc_0047F60F: lea eax, var_34
  loc_0047F612: push eax
  loc_0047F613: lea ecx, var_2C
  loc_0047F616: push ecx
  loc_0047F617: push 00000002h
  loc_0047F619: call [00401058h] ; __vbaFreeObjList
  loc_0047F61F: add esp, 0000000Ch
  loc_0047F622: lea ecx, var_44
  loc_0047F625: call [00401034h] ; __vbaFreeVar
  loc_0047F62B: mov var_4, 00000046h
  loc_0047F632: lea edx, var_2C
  loc_0047F635: push edx
  loc_0047F636: mov eax, var_DC
  loc_0047F63C: mov ecx, [eax]
  loc_0047F63E: mov edx, var_DC
  loc_0047F644: push edx
  loc_0047F645: call [ecx+00000054h]
  loc_0047F648: fnclex
  loc_0047F64A: mov var_C4, eax
  loc_0047F650: cmp var_C4, 00000000h
  loc_0047F657: jge 0047F67Ch
  loc_0047F659: push 00000054h
  loc_0047F65B: push 00419CCCh
  loc_0047F660: mov eax, var_DC
  loc_0047F666: push eax
  loc_0047F667: mov ecx, var_C4
  loc_0047F66D: push ecx
  loc_0047F66E: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047F674: mov var_1BC, eax
  loc_0047F67A: jmp 0047F686h
  loc_0047F67C: mov var_1BC, 00000000h
  loc_0047F686: mov edx, var_2C
  loc_0047F689: mov var_C8, edx
  loc_0047F68F: mov var_7C, 00419F28h ; "Dt_ProxTurno"
  loc_0047F696: mov var_84, 00000008h
  loc_0047F6A0: lea eax, var_30
  loc_0047F6A3: push eax
  loc_0047F6A4: mov eax, 00000010h
  loc_0047F6A9: call 0040C690h ; __vbaChkstk
  loc_0047F6AE: mov ecx, esp
  loc_0047F6B0: mov edx, var_84
  loc_0047F6B6: mov [ecx], edx
  loc_0047F6B8: mov eax, var_80
  loc_0047F6BB: mov [ecx+00000004h], eax
  loc_0047F6BE: mov edx, var_7C
  loc_0047F6C1: mov [ecx+00000008h], edx
  loc_0047F6C4: mov eax, var_78
  loc_0047F6C7: mov [ecx+0000000Ch], eax
  loc_0047F6CA: mov ecx, var_C8
  loc_0047F6D0: mov edx, [ecx]
  loc_0047F6D2: mov eax, var_C8
  loc_0047F6D8: push eax
  loc_0047F6D9: call [edx+00000028h]
  loc_0047F6DC: fnclex
  loc_0047F6DE: mov var_CC, eax
  loc_0047F6E4: cmp var_CC, 00000000h
  loc_0047F6EB: jge 0047F710h
  loc_0047F6ED: push 00000028h
  loc_0047F6EF: push 00419D9Ch
  loc_0047F6F4: mov ecx, var_C8
  loc_0047F6FA: push ecx
  loc_0047F6FB: mov edx, var_CC
  loc_0047F701: push edx
  loc_0047F702: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047F708: mov var_1C0, eax
  loc_0047F70E: jmp 0047F71Ah
  loc_0047F710: mov var_1C0, 00000000h
  loc_0047F71A: mov eax, var_30
  loc_0047F71D: mov var_128, eax
  loc_0047F723: mov var_30, 00000000h
  loc_0047F72A: mov ecx, var_128
  loc_0047F730: mov var_3C, ecx
  loc_0047F733: mov var_44, 00000009h
  loc_0047F73A: mov eax, 00000010h
  loc_0047F73F: call 0040C690h ; __vbaChkstk
  loc_0047F744: mov edx, esp
  loc_0047F746: mov eax, var_44
  loc_0047F749: mov [edx], eax
  loc_0047F74B: mov ecx, var_40
  loc_0047F74E: mov [edx+00000004h], ecx
  loc_0047F751: mov eax, var_3C
  loc_0047F754: mov [edx+00000008h], eax
  loc_0047F757: mov ecx, var_38
  loc_0047F75A: mov [edx+0000000Ch], ecx
  loc_0047F75D: push 00000000h
  loc_0047F75F: mov edx, arg_8
  loc_0047F762: mov eax, [edx]
  loc_0047F764: mov ecx, arg_8
  loc_0047F767: push ecx
  loc_0047F768: call [eax+00000384h]
  loc_0047F76E: push eax
  loc_0047F76F: lea edx, var_34
  loc_0047F772: push edx
  loc_0047F773: call [004010FCh] ; __vbaObjSet
  loc_0047F779: push eax
  loc_0047F77A: call [0040137Ch] ; __vbaLateIdSt
  loc_0047F780: lea eax, var_34
  loc_0047F783: push eax
  loc_0047F784: lea ecx, var_2C
  loc_0047F787: push ecx
  loc_0047F788: push 00000002h
  loc_0047F78A: call [00401058h] ; __vbaFreeObjList
  loc_0047F790: add esp, 0000000Ch
  loc_0047F793: lea ecx, var_44
  loc_0047F796: call [00401034h] ; __vbaFreeVar
  loc_0047F79C: jmp 0047F867h
  loc_0047F7A1: mov var_4, 0000004Ah
  loc_0047F7A8: mov var_84, 00000001h
  loc_0047F7B2: mov eax, 00000010h
  loc_0047F7B7: call 0040C690h ; __vbaChkstk
  loc_0047F7BC: mov edx, esp
  loc_0047F7BE: mov eax, var_84
  loc_0047F7C4: mov [edx], eax
  loc_0047F7C6: mov ecx, var_80
  loc_0047F7C9: mov [edx+00000004h], ecx
  loc_0047F7CC: mov eax, var_7C
  loc_0047F7CF: mov [edx+00000008h], eax
  loc_0047F7D2: mov ecx, var_78
  loc_0047F7D5: mov [edx+0000000Ch], ecx
  loc_0047F7D8: push 00000000h
  loc_0047F7DA: mov edx, arg_8
  loc_0047F7DD: mov eax, [edx]
  loc_0047F7DF: mov ecx, arg_8
  loc_0047F7E2: push ecx
  loc_0047F7E3: call [eax+00000388h]
  loc_0047F7E9: push eax
  loc_0047F7EA: lea edx, var_2C
  loc_0047F7ED: push edx
  loc_0047F7EE: call [004010FCh] ; __vbaObjSet
  loc_0047F7F4: push eax
  loc_0047F7F5: call [0040137Ch] ; __vbaLateIdSt
  loc_0047F7FB: lea ecx, var_2C
  loc_0047F7FE: call [004013ACh] ; __vbaFreeObj
  loc_0047F804: mov var_4, 0000004Ch
  loc_0047F80B: mov var_84, 00000001h
  loc_0047F815: mov eax, 00000010h
  loc_0047F81A: call 0040C690h ; __vbaChkstk
  loc_0047F81F: mov eax, esp
  loc_0047F821: mov ecx, var_84
  loc_0047F827: mov [eax], ecx
  loc_0047F829: mov edx, var_80
  loc_0047F82C: mov [eax+00000004h], edx
  loc_0047F82F: mov ecx, var_7C
  loc_0047F832: mov [eax+00000008h], ecx
  loc_0047F835: mov edx, var_78
  loc_0047F838: mov [eax+0000000Ch], edx
  loc_0047F83B: push 00000000h
  loc_0047F83D: mov eax, arg_8
  loc_0047F840: mov ecx, [eax]
  loc_0047F842: mov edx, arg_8
  loc_0047F845: push edx
  loc_0047F846: call [ecx+00000384h]
  loc_0047F84C: push eax
  loc_0047F84D: lea eax, var_2C
  loc_0047F850: push eax
  loc_0047F851: call [004010FCh] ; __vbaObjSet
  loc_0047F857: push eax
  loc_0047F858: call [0040137Ch] ; __vbaLateIdSt
  loc_0047F85E: lea ecx, var_2C
  loc_0047F861: call [004013ACh] ; __vbaFreeObj
  loc_0047F867: mov var_4, 00000050h
  loc_0047F86E: push 00000000h
  loc_0047F870: lea ecx, var_DC
  loc_0047F876: push ecx
  loc_0047F877: call [00401108h] ; __vbaObjSetAddref
  loc_0047F87D: mov var_4, 00000052h
  loc_0047F884: mov var_B8, FFFFFFh
  loc_0047F88D: lea edx, var_B8
  loc_0047F893: push edx
  loc_0047F894: mov eax, arg_8
  loc_0047F897: mov ecx, [eax]
  loc_0047F899: mov edx, arg_8
  loc_0047F89C: push edx
  loc_0047F89D: call [ecx+00000708h]
  loc_0047F8A3: mov var_4, 00000054h
  loc_0047F8AA: push 00000000h
  loc_0047F8AC: push 8001000Dh
  loc_0047F8B1: mov eax, arg_8
  loc_0047F8B4: mov ecx, [eax]
  loc_0047F8B6: mov edx, arg_8
  loc_0047F8B9: push edx
  loc_0047F8BA: call [ecx+0000032Ch]
  loc_0047F8C0: push eax
  loc_0047F8C1: lea eax, var_2C
  loc_0047F8C4: push eax
  loc_0047F8C5: call [004010FCh] ; __vbaObjSet
  loc_0047F8CB: push eax
  loc_0047F8CC: lea ecx, var_44
  loc_0047F8CF: push ecx
  loc_0047F8D0: call [004011D4h] ; __vbaLateIdCallLd
  loc_0047F8D6: add esp, 00000010h
  loc_0047F8D9: push eax
  loc_0047F8DA: call [00401120h] ; __vbaBoolVar
  loc_0047F8E0: mov var_C4, ax
  loc_0047F8E7: lea ecx, var_2C
  loc_0047F8EA: call [004013ACh] ; __vbaFreeObj
  loc_0047F8F0: lea ecx, var_44
  loc_0047F8F3: call [00401034h] ; __vbaFreeVar
  loc_0047F8F9: movsx edx, var_C4
  loc_0047F900: test edx, edx
  loc_0047F902: jz 0047F93Fh
  loc_0047F904: mov var_4, 00000055h
  loc_0047F90B: push 00000000h
  loc_0047F90D: push 80011000h
  loc_0047F912: mov eax, arg_8
  loc_0047F915: mov ecx, [eax]
  loc_0047F917: mov edx, arg_8
  loc_0047F91A: push edx
  loc_0047F91B: call [ecx+0000032Ch]
  loc_0047F921: push eax
  loc_0047F922: lea eax, var_2C
  loc_0047F925: push eax
  loc_0047F926: call [004010FCh] ; __vbaObjSet
  loc_0047F92C: push eax
  loc_0047F92D: call [00401044h] ; __vbaLateIdCall
  loc_0047F933: add esp, 0000000Ch
  loc_0047F936: lea ecx, var_2C
  loc_0047F939: call [004013ACh] ; __vbaFreeObj
  loc_0047F93F: jmp 0047F97Ch
  loc_0047F941: mov var_4, 0000005Ch
  loc_0047F948: push 00000000h
  loc_0047F94A: push 80011000h
  loc_0047F94F: mov ecx, arg_8
  loc_0047F952: mov edx, [ecx]
  loc_0047F954: mov eax, arg_8
  loc_0047F957: push eax
  loc_0047F958: call [edx+00000368h]
  loc_0047F95E: push eax
  loc_0047F95F: lea ecx, var_2C
  loc_0047F962: push ecx
  loc_0047F963: call [004010FCh] ; __vbaObjSet
  loc_0047F969: push eax
  loc_0047F96A: call [00401044h] ; __vbaLateIdCall
  loc_0047F970: add esp, 0000000Ch
  loc_0047F973: lea ecx, var_2C
  loc_0047F976: call [004013ACh] ; __vbaFreeObj
  loc_0047F97C: jmp 0047FB7Eh
  loc_0047F981: mov var_4, 00000061h
  loc_0047F988: mov edx, 00419CA0h ; "Form_Activate"
  loc_0047F98D: lea ecx, var_28
  loc_0047F990: call [004012B8h] ; __vbaStrCopy
  loc_0047F996: mov edx, 004183F8h ; "frmConfigGeralRodada"
  loc_0047F99B: lea ecx, var_24
  loc_0047F99E: call [004012B8h] ; __vbaStrCopy
  loc_0047F9A4: lea edx, var_28
  loc_0047F9A7: push edx
  loc_0047F9A8: lea eax, var_24
  loc_0047F9AB: push eax
  loc_0047F9AC: call 004D89D0h
  loc_0047F9B1: mov var_E0, eax
  loc_0047F9B7: lea ecx, var_28
  loc_0047F9BA: push ecx
  loc_0047F9BB: lea edx, var_24
  loc_0047F9BE: push edx
  loc_0047F9BF: push 00000002h
  loc_0047F9C1: call [004012C8h] ; __vbaFreeStrList
  loc_0047F9C7: add esp, 0000000Ch
  loc_0047F9CA: mov eax, var_E0
  loc_0047F9D0: mov var_1C4, eax
  loc_0047F9D6: cmp var_1C4, 00000003h
  loc_0047F9DD: jz 0047FA03h
  loc_0047F9DF: cmp var_1C4, 00000004h
  loc_0047F9E6: jz 0047FB5Eh
  loc_0047F9EC: cmp var_1C4, 00000005h
  loc_0047F9F3: jz 0047FB6Fh
  loc_0047F9F9: jmp 0047FB7Eh
  loc_0047F9FE: jmp 0047FB7Eh
  loc_0047FA03: mov var_4, 00000063h
  loc_0047FA0A: call [004012DCh] ; rtcErrObj
  loc_0047FA10: push eax
  loc_0047FA11: lea ecx, var_30
  loc_0047FA14: push ecx
  loc_0047FA15: call [004010FCh] ; __vbaObjSet
  loc_0047FA1B: mov var_CC, eax
  loc_0047FA21: mov var_6C, 80020004h
  loc_0047FA28: mov var_74, 0000000Ah
  loc_0047FA2F: mov var_5C, 80020004h
  loc_0047FA36: mov var_64, 0000000Ah
  loc_0047FA3D: mov var_4C, 80020004h
  loc_0047FA44: mov var_54, 0000000Ah
  loc_0047FA4B: mov var_3C, 80020004h
  loc_0047FA52: mov var_44, 0000000Ah
  loc_0047FA59: call [004012DCh] ; rtcErrObj
  loc_0047FA5F: push eax
  loc_0047FA60: lea edx, var_2C
  loc_0047FA63: push edx
  loc_0047FA64: call [004010FCh] ; __vbaObjSet
  loc_0047FA6A: mov var_C4, eax
  loc_0047FA70: lea eax, var_C0
  loc_0047FA76: push eax
  loc_0047FA77: mov ecx, var_C4
  loc_0047FA7D: mov edx, [ecx]
  loc_0047FA7F: mov eax, var_C4
  loc_0047FA85: push eax
  loc_0047FA86: call [edx+0000001Ch]
  loc_0047FA89: fnclex
  loc_0047FA8B: mov var_C8, eax
  loc_0047FA91: cmp var_C8, 00000000h
  loc_0047FA98: jge 0047FABDh
  loc_0047FA9A: push 0000001Ch
  loc_0047FA9C: push 004188D4h
  loc_0047FAA1: mov ecx, var_C4
  loc_0047FAA7: push ecx
  loc_0047FAA8: mov edx, var_C8
  loc_0047FAAE: push edx
  loc_0047FAAF: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047FAB5: mov var_1C8, eax
  loc_0047FABB: jmp 0047FAC7h
  loc_0047FABD: mov var_1C8, 00000000h
  loc_0047FAC7: lea eax, var_74
  loc_0047FACA: push eax
  loc_0047FACB: lea ecx, var_64
  loc_0047FACE: push ecx
  loc_0047FACF: lea edx, var_54
  loc_0047FAD2: push edx
  loc_0047FAD3: lea eax, var_44
  loc_0047FAD6: push eax
  loc_0047FAD7: mov ecx, var_C0
  loc_0047FADD: push ecx
  loc_0047FADE: mov edx, var_CC
  loc_0047FAE4: mov eax, [edx]
  loc_0047FAE6: mov ecx, var_CC
  loc_0047FAEC: push ecx
  loc_0047FAED: call [eax+00000044h]
  loc_0047FAF0: fnclex
  loc_0047FAF2: mov var_D0, eax
  loc_0047FAF8: cmp var_D0, 00000000h
  loc_0047FAFF: jge 0047FB24h
  loc_0047FB01: push 00000044h
  loc_0047FB03: push 004188D4h
  loc_0047FB08: mov edx, var_CC
  loc_0047FB0E: push edx
  loc_0047FB0F: mov eax, var_D0
  loc_0047FB15: push eax
  loc_0047FB16: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047FB1C: mov var_1CC, eax
  loc_0047FB22: jmp 0047FB2Eh
  loc_0047FB24: mov var_1CC, 00000000h
  loc_0047FB2E: lea ecx, var_30
  loc_0047FB31: push ecx
  loc_0047FB32: lea edx, var_2C
  loc_0047FB35: push edx
  loc_0047FB36: push 00000002h
  loc_0047FB38: call [00401058h] ; __vbaFreeObjList
  loc_0047FB3E: add esp, 0000000Ch
  loc_0047FB41: lea eax, var_74
  loc_0047FB44: push eax
  loc_0047FB45: lea ecx, var_64
  loc_0047FB48: push ecx
  loc_0047FB49: lea edx, var_54
  loc_0047FB4C: push edx
  loc_0047FB4D: lea eax, var_44
  loc_0047FB50: push eax
  loc_0047FB51: push 00000004h
  loc_0047FB53: call [0040104Ch] ; __vbaFreeVarList
  loc_0047FB59: add esp, 00000014h
  loc_0047FB5C: jmp 0047FB7Eh
  loc_0047FB5E: mov var_4, 00000065h
  loc_0047FB65: push FFFFFFFEh
  loc_0047FB67: call [0040107Ch] ; __vbaResume
  loc_0047FB6D: jmp 0047FB7Eh
  loc_0047FB6F: mov var_4, 00000067h
  loc_0047FB76: push FFFFFFFFh
  loc_0047FB78: call [0040107Ch] ; __vbaResume
  loc_0047FB7E: call [004010E0h] ; __vbaExitProc
  loc_0047FB84: push 0047FBDEh
  loc_0047FB89: jmp 0047FBD1h
  loc_0047FB8B: lea ecx, var_28
  loc_0047FB8E: push ecx
  loc_0047FB8F: lea edx, var_24
  loc_0047FB92: push edx
  loc_0047FB93: push 00000002h
  loc_0047FB95: call [004012C8h] ; __vbaFreeStrList
  loc_0047FB9B: add esp, 0000000Ch
  loc_0047FB9E: lea eax, var_34
  loc_0047FBA1: push eax
  loc_0047FBA2: lea ecx, var_30
  loc_0047FBA5: push ecx
  loc_0047FBA6: lea edx, var_2C
  loc_0047FBA9: push edx
  loc_0047FBAA: push 00000003h
  loc_0047FBAC: call [00401058h] ; __vbaFreeObjList
  loc_0047FBB2: add esp, 00000010h
  loc_0047FBB5: lea eax, var_74
  loc_0047FBB8: push eax
  loc_0047FBB9: lea ecx, var_64
  loc_0047FBBC: push ecx
  loc_0047FBBD: lea edx, var_54
  loc_0047FBC0: push edx
  loc_0047FBC1: lea eax, var_44
  loc_0047FBC4: push eax
  loc_0047FBC5: push 00000004h
  loc_0047FBC7: call [0040104Ch] ; __vbaFreeVarList
  loc_0047FBCD: add esp, 00000014h
  loc_0047FBD0: ret
  loc_0047FBD1: lea ecx, var_DC
  loc_0047FBD7: call [004013ACh] ; __vbaFreeObj
  loc_0047FBDD: ret
  loc_0047FBDE: mov ecx, arg_8
  loc_0047FBE1: mov edx, [ecx]
  loc_0047FBE3: mov eax, arg_8
  loc_0047FBE6: push eax
  loc_0047FBE7: call [edx+00000008h]
  loc_0047FBEA: mov eax, var_10
  loc_0047FBED: mov ecx, var_20
  loc_0047FBF0: mov fs:[00000000h], ecx
  loc_0047FBF7: pop edi
  loc_0047FBF8: pop esi
  loc_0047FBF9: pop ebx
  loc_0047FBFA: mov esp, ebp
  loc_0047FBFC: pop ebp
  loc_0047FBFD: retn 0004h
End Sub

Private Sub txtVl_Linha_UnknownEvent_11 '481000
  loc_00481000: push ebp
  loc_00481001: mov ebp, esp
  loc_00481003: sub esp, 00000018h
  loc_00481006: push 0040C696h ; __vbaExceptHandler
  loc_0048100B: mov eax, fs:[00000000h]
  loc_00481011: push eax
  loc_00481012: mov fs:[00000000h], esp
  loc_00481019: mov eax, 000000CCh
  loc_0048101E: call 0040C690h ; __vbaChkstk
  loc_00481023: push ebx
  loc_00481024: push esi
  loc_00481025: push edi
  loc_00481026: mov var_18, esp
  loc_00481029: mov var_14, 00402028h
  loc_00481030: mov eax, arg_8
  loc_00481033: and eax, 00000001h
  loc_00481036: mov var_10, eax
  loc_00481039: mov ecx, arg_8
  loc_0048103C: and ecx, FFFFFFFEh
  loc_0048103F: mov arg_8, ecx
  loc_00481042: mov var_C, 00000000h
  loc_00481049: mov edx, arg_8
  loc_0048104C: mov eax, [edx]
  loc_0048104E: mov ecx, arg_8
  loc_00481051: push ecx
  loc_00481052: call [eax+00000004h]
  loc_00481055: mov var_4, 00000001h
  loc_0048105C: mov var_4, 00000002h
  loc_00481063: push 00000001h
  loc_00481065: call [004010F8h] ; __vbaOnError
  loc_0048106B: mov var_4, 00000004h
  loc_00481072: mov edx, arg_C
  loc_00481075: push edx
  loc_00481076: mov eax, arg_8
  loc_00481079: mov ecx, [eax]
  loc_0048107B: mov edx, arg_8
  loc_0048107E: push edx
  loc_0048107F: call [ecx+00000714h]
  loc_00481085: mov var_B8, eax
  loc_0048108B: cmp var_B8, 00000000h
  loc_00481092: jge 004810B7h
  loc_00481094: push 00000714h
  loc_00481099: push 00418A04h ; "âym5µ‰@N¦A8Y|lÝÙ"
  loc_0048109E: mov eax, arg_8
  loc_004810A1: push eax
  loc_004810A2: mov ecx, var_B8
  loc_004810A8: push ecx
  loc_004810A9: call [004010A8h] ; __vbaHresultCheckObj
  loc_004810AF: mov var_E0, eax
  loc_004810B5: jmp 004810C1h
  loc_004810B7: mov var_E0, 00000000h
  loc_004810C1: jmp 004812C3h
  loc_004810C6: mov var_4, 00000007h
  loc_004810CD: mov edx, 0041A01Ch ; "txtVl_Linha_KeyPress"
  loc_004810D2: lea ecx, var_28
  loc_004810D5: call [004012B8h] ; __vbaStrCopy
  loc_004810DB: mov edx, 004183F8h ; "frmConfigGeralRodada"
  loc_004810E0: lea ecx, var_24
  loc_004810E3: call [004012B8h] ; __vbaStrCopy
  loc_004810E9: lea edx, var_28
  loc_004810EC: push edx
  loc_004810ED: lea eax, var_24
  loc_004810F0: push eax
  loc_004810F1: call 004D89D0h
  loc_004810F6: mov var_C8, eax
  loc_004810FC: lea ecx, var_28
  loc_004810FF: push ecx
  loc_00481100: lea edx, var_24
  loc_00481103: push edx
  loc_00481104: push 00000002h
  loc_00481106: call [004012C8h] ; __vbaFreeStrList
  loc_0048110C: add esp, 0000000Ch
  loc_0048110F: mov eax, var_C8
  loc_00481115: mov var_E4, eax
  loc_0048111B: cmp var_E4, 00000003h
  loc_00481122: jz 00481148h
  loc_00481124: cmp var_E4, 00000004h
  loc_0048112B: jz 004812A3h
  loc_00481131: cmp var_E4, 00000005h
  loc_00481138: jz 004812B4h
  loc_0048113E: jmp 004812C3h
  loc_00481143: jmp 004812C3h
  loc_00481148: mov var_4, 00000009h
  loc_0048114F: call [004012DCh] ; rtcErrObj
  loc_00481155: push eax
  loc_00481156: lea ecx, var_30
  loc_00481159: push ecx
  loc_0048115A: call [004010FCh] ; __vbaObjSet
  loc_00481160: mov var_C0, eax
  loc_00481166: mov var_68, 80020004h
  loc_0048116D: mov var_70, 0000000Ah
  loc_00481174: mov var_58, 80020004h
  loc_0048117B: mov var_60, 0000000Ah
  loc_00481182: mov var_48, 80020004h
  loc_00481189: mov var_50, 0000000Ah
  loc_00481190: mov var_38, 80020004h
  loc_00481197: mov var_40, 0000000Ah
  loc_0048119E: call [004012DCh] ; rtcErrObj
  loc_004811A4: push eax
  loc_004811A5: lea edx, var_2C
  loc_004811A8: push edx
  loc_004811A9: call [004010FCh] ; __vbaObjSet
  loc_004811AF: mov var_B8, eax
  loc_004811B5: lea eax, var_B4
  loc_004811BB: push eax
  loc_004811BC: mov ecx, var_B8
  loc_004811C2: mov edx, [ecx]
  loc_004811C4: mov eax, var_B8
  loc_004811CA: push eax
  loc_004811CB: call [edx+0000001Ch]
  loc_004811CE: fnclex
  loc_004811D0: mov var_BC, eax
  loc_004811D6: cmp var_BC, 00000000h
  loc_004811DD: jge 00481202h
  loc_004811DF: push 0000001Ch
  loc_004811E1: push 004188D4h
  loc_004811E6: mov ecx, var_B8
  loc_004811EC: push ecx
  loc_004811ED: mov edx, var_BC
  loc_004811F3: push edx
  loc_004811F4: call [004010A8h] ; __vbaHresultCheckObj
  loc_004811FA: mov var_E8, eax
  loc_00481200: jmp 0048120Ch
  loc_00481202: mov var_E8, 00000000h
  loc_0048120C: lea eax, var_70
  loc_0048120F: push eax
  loc_00481210: lea ecx, var_60
  loc_00481213: push ecx
  loc_00481214: lea edx, var_50
  loc_00481217: push edx
  loc_00481218: lea eax, var_40
  loc_0048121B: push eax
  loc_0048121C: mov ecx, var_B4
  loc_00481222: push ecx
  loc_00481223: mov edx, var_C0
  loc_00481229: mov eax, [edx]
  loc_0048122B: mov ecx, var_C0
  loc_00481231: push ecx
  loc_00481232: call [eax+00000044h]
  loc_00481235: fnclex
  loc_00481237: mov var_C4, eax
  loc_0048123D: cmp var_C4, 00000000h
  loc_00481244: jge 00481269h
  loc_00481246: push 00000044h
  loc_00481248: push 004188D4h
  loc_0048124D: mov edx, var_C0
  loc_00481253: push edx
  loc_00481254: mov eax, var_C4
  loc_0048125A: push eax
  loc_0048125B: call [004010A8h] ; __vbaHresultCheckObj
  loc_00481261: mov var_EC, eax
  loc_00481267: jmp 00481273h
  loc_00481269: mov var_EC, 00000000h
  loc_00481273: lea ecx, var_30
  loc_00481276: push ecx
  loc_00481277: lea edx, var_2C
  loc_0048127A: push edx
  loc_0048127B: push 00000002h
  loc_0048127D: call [00401058h] ; __vbaFreeObjList
  loc_00481283: add esp, 0000000Ch
  loc_00481286: lea eax, var_70
  loc_00481289: push eax
  loc_0048128A: lea ecx, var_60
  loc_0048128D: push ecx
  loc_0048128E: lea edx, var_50
  loc_00481291: push edx
  loc_00481292: lea eax, var_40
  loc_00481295: push eax
  loc_00481296: push 00000004h
  loc_00481298: call [0040104Ch] ; __vbaFreeVarList
  loc_0048129E: add esp, 00000014h
  loc_004812A1: jmp 004812C3h
  loc_004812A3: mov var_4, 0000000Bh
  loc_004812AA: push FFFFFFFEh
  loc_004812AC: call [0040107Ch] ; __vbaResume
  loc_004812B2: jmp 004812C3h
  loc_004812B4: mov var_4, 0000000Dh
  loc_004812BB: push FFFFFFFFh
  loc_004812BD: call [0040107Ch] ; __vbaResume
  loc_004812C3: call [004010E0h] ; __vbaExitProc
  loc_004812C9: push 00481313h
  loc_004812CE: jmp 00481312h
  loc_004812D0: lea ecx, var_28
  loc_004812D3: push ecx
  loc_004812D4: lea edx, var_24
  loc_004812D7: push edx
  loc_004812D8: push 00000002h
  loc_004812DA: call [004012C8h] ; __vbaFreeStrList
  loc_004812E0: add esp, 0000000Ch
  loc_004812E3: lea eax, var_30
  loc_004812E6: push eax
  loc_004812E7: lea ecx, var_2C
  loc_004812EA: push ecx
  loc_004812EB: push 00000002h
  loc_004812ED: call [00401058h] ; __vbaFreeObjList
  loc_004812F3: add esp, 0000000Ch
  loc_004812F6: lea edx, var_70
  loc_004812F9: push edx
  loc_004812FA: lea eax, var_60
  loc_004812FD: push eax
  loc_004812FE: lea ecx, var_50
  loc_00481301: push ecx
  loc_00481302: lea edx, var_40
  loc_00481305: push edx
  loc_00481306: push 00000004h
  loc_00481308: call [0040104Ch] ; __vbaFreeVarList
  loc_0048130E: add esp, 00000014h
  loc_00481311: ret
  loc_00481312: ret
  loc_00481313: mov eax, arg_8
  loc_00481316: mov ecx, [eax]
  loc_00481318: mov edx, arg_8
  loc_0048131B: push edx
  loc_0048131C: call [ecx+00000008h]
  loc_0048131F: mov eax, var_10
  loc_00481322: mov ecx, var_20
  loc_00481325: mov fs:[00000000h], ecx
  loc_0048132C: pop edi
  loc_0048132D: pop esi
  loc_0048132E: pop ebx
  loc_0048132F: mov esp, ebp
  loc_00481331: pop ebp
  loc_00481332: retn 0008h
End Sub

Private Sub txtVl_Serie_UnknownEvent_11 '481340
  loc_00481340: push ebp
  loc_00481341: mov ebp, esp
  loc_00481343: sub esp, 00000018h
  loc_00481346: push 0040C696h ; __vbaExceptHandler
  loc_0048134B: mov eax, fs:[00000000h]
  loc_00481351: push eax
  loc_00481352: mov fs:[00000000h], esp
  loc_00481359: mov eax, 000000CCh
  loc_0048135E: call 0040C690h ; __vbaChkstk
  loc_00481363: push ebx
  loc_00481364: push esi
  loc_00481365: push edi
  loc_00481366: mov var_18, esp
  loc_00481369: mov var_14, 004020C8h
  loc_00481370: mov eax, arg_8
  loc_00481373: and eax, 00000001h
  loc_00481376: mov var_10, eax
  loc_00481379: mov ecx, arg_8
  loc_0048137C: and ecx, FFFFFFFEh
  loc_0048137F: mov arg_8, ecx
  loc_00481382: mov var_C, 00000000h
  loc_00481389: mov edx, arg_8
  loc_0048138C: mov eax, [edx]
  loc_0048138E: mov ecx, arg_8
  loc_00481391: push ecx
  loc_00481392: call [eax+00000004h]
  loc_00481395: mov var_4, 00000001h
  loc_0048139C: mov var_4, 00000002h
  loc_004813A3: push 00000001h
  loc_004813A5: call [004010F8h] ; __vbaOnError
  loc_004813AB: mov var_4, 00000004h
  loc_004813B2: mov edx, arg_C
  loc_004813B5: push edx
  loc_004813B6: mov eax, arg_8
  loc_004813B9: mov ecx, [eax]
  loc_004813BB: mov edx, arg_8
  loc_004813BE: push edx
  loc_004813BF: call [ecx+00000714h]
  loc_004813C5: mov var_B8, eax
  loc_004813CB: cmp var_B8, 00000000h
  loc_004813D2: jge 004813F7h
  loc_004813D4: push 00000714h
  loc_004813D9: push 00418A04h ; "âym5µ‰@N¦A8Y|lÝÙ"
  loc_004813DE: mov eax, arg_8
  loc_004813E1: push eax
  loc_004813E2: mov ecx, var_B8
  loc_004813E8: push ecx
  loc_004813E9: call [004010A8h] ; __vbaHresultCheckObj
  loc_004813EF: mov var_E0, eax
  loc_004813F5: jmp 00481401h
  loc_004813F7: mov var_E0, 00000000h
  loc_00481401: jmp 00481603h
  loc_00481406: mov var_4, 00000007h
  loc_0048140D: mov edx, 0041A04Ch ; "txtVl_Serie_KeyPress"
  loc_00481412: lea ecx, var_28
  loc_00481415: call [004012B8h] ; __vbaStrCopy
  loc_0048141B: mov edx, 004183F8h ; "frmConfigGeralRodada"
  loc_00481420: lea ecx, var_24
  loc_00481423: call [004012B8h] ; __vbaStrCopy
  loc_00481429: lea edx, var_28
  loc_0048142C: push edx
  loc_0048142D: lea eax, var_24
  loc_00481430: push eax
  loc_00481431: call 004D89D0h
  loc_00481436: mov var_C8, eax
  loc_0048143C: lea ecx, var_28
  loc_0048143F: push ecx
  loc_00481440: lea edx, var_24
  loc_00481443: push edx
  loc_00481444: push 00000002h
  loc_00481446: call [004012C8h] ; __vbaFreeStrList
  loc_0048144C: add esp, 0000000Ch
  loc_0048144F: mov eax, var_C8
  loc_00481455: mov var_E4, eax
  loc_0048145B: cmp var_E4, 00000003h
  loc_00481462: jz 00481488h
  loc_00481464: cmp var_E4, 00000004h
  loc_0048146B: jz 004815E3h
  loc_00481471: cmp var_E4, 00000005h
  loc_00481478: jz 004815F4h
  loc_0048147E: jmp 00481603h
  loc_00481483: jmp 00481603h
  loc_00481488: mov var_4, 00000009h
  loc_0048148F: call [004012DCh] ; rtcErrObj
  loc_00481495: push eax
  loc_00481496: lea ecx, var_30
  loc_00481499: push ecx
  loc_0048149A: call [004010FCh] ; __vbaObjSet
  loc_004814A0: mov var_C0, eax
  loc_004814A6: mov var_68, 80020004h
  loc_004814AD: mov var_70, 0000000Ah
  loc_004814B4: mov var_58, 80020004h
  loc_004814BB: mov var_60, 0000000Ah
  loc_004814C2: mov var_48, 80020004h
  loc_004814C9: mov var_50, 0000000Ah
  loc_004814D0: mov var_38, 80020004h
  loc_004814D7: mov var_40, 0000000Ah
  loc_004814DE: call [004012DCh] ; rtcErrObj
  loc_004814E4: push eax
  loc_004814E5: lea edx, var_2C
  loc_004814E8: push edx
  loc_004814E9: call [004010FCh] ; __vbaObjSet
  loc_004814EF: mov var_B8, eax
  loc_004814F5: lea eax, var_B4
  loc_004814FB: push eax
  loc_004814FC: mov ecx, var_B8
  loc_00481502: mov edx, [ecx]
  loc_00481504: mov eax, var_B8
  loc_0048150A: push eax
  loc_0048150B: call [edx+0000001Ch]
  loc_0048150E: fnclex
  loc_00481510: mov var_BC, eax
  loc_00481516: cmp var_BC, 00000000h
  loc_0048151D: jge 00481542h
  loc_0048151F: push 0000001Ch
  loc_00481521: push 004188D4h
  loc_00481526: mov ecx, var_B8
  loc_0048152C: push ecx
  loc_0048152D: mov edx, var_BC
  loc_00481533: push edx
  loc_00481534: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048153A: mov var_E8, eax
  loc_00481540: jmp 0048154Ch
  loc_00481542: mov var_E8, 00000000h
  loc_0048154C: lea eax, var_70
  loc_0048154F: push eax
  loc_00481550: lea ecx, var_60
  loc_00481553: push ecx
  loc_00481554: lea edx, var_50
  loc_00481557: push edx
  loc_00481558: lea eax, var_40
  loc_0048155B: push eax
  loc_0048155C: mov ecx, var_B4
  loc_00481562: push ecx
  loc_00481563: mov edx, var_C0
  loc_00481569: mov eax, [edx]
  loc_0048156B: mov ecx, var_C0
  loc_00481571: push ecx
  loc_00481572: call [eax+00000044h]
  loc_00481575: fnclex
  loc_00481577: mov var_C4, eax
  loc_0048157D: cmp var_C4, 00000000h
  loc_00481584: jge 004815A9h
  loc_00481586: push 00000044h
  loc_00481588: push 004188D4h
  loc_0048158D: mov edx, var_C0
  loc_00481593: push edx
  loc_00481594: mov eax, var_C4
  loc_0048159A: push eax
  loc_0048159B: call [004010A8h] ; __vbaHresultCheckObj
  loc_004815A1: mov var_EC, eax
  loc_004815A7: jmp 004815B3h
  loc_004815A9: mov var_EC, 00000000h
  loc_004815B3: lea ecx, var_30
  loc_004815B6: push ecx
  loc_004815B7: lea edx, var_2C
  loc_004815BA: push edx
  loc_004815BB: push 00000002h
  loc_004815BD: call [00401058h] ; __vbaFreeObjList
  loc_004815C3: add esp, 0000000Ch
  loc_004815C6: lea eax, var_70
  loc_004815C9: push eax
  loc_004815CA: lea ecx, var_60
  loc_004815CD: push ecx
  loc_004815CE: lea edx, var_50
  loc_004815D1: push edx
  loc_004815D2: lea eax, var_40
  loc_004815D5: push eax
  loc_004815D6: push 00000004h
  loc_004815D8: call [0040104Ch] ; __vbaFreeVarList
  loc_004815DE: add esp, 00000014h
  loc_004815E1: jmp 00481603h
  loc_004815E3: mov var_4, 0000000Bh
  loc_004815EA: push FFFFFFFEh
  loc_004815EC: call [0040107Ch] ; __vbaResume
  loc_004815F2: jmp 00481603h
  loc_004815F4: mov var_4, 0000000Dh
  loc_004815FB: push FFFFFFFFh
  loc_004815FD: call [0040107Ch] ; __vbaResume
  loc_00481603: call [004010E0h] ; __vbaExitProc
  loc_00481609: push 00481653h
  loc_0048160E: jmp 00481652h
  loc_00481610: lea ecx, var_28
  loc_00481613: push ecx
  loc_00481614: lea edx, var_24
  loc_00481617: push edx
  loc_00481618: push 00000002h
  loc_0048161A: call [004012C8h] ; __vbaFreeStrList
  loc_00481620: add esp, 0000000Ch
  loc_00481623: lea eax, var_30
  loc_00481626: push eax
  loc_00481627: lea ecx, var_2C
  loc_0048162A: push ecx
  loc_0048162B: push 00000002h
  loc_0048162D: call [00401058h] ; __vbaFreeObjList
  loc_00481633: add esp, 0000000Ch
  loc_00481636: lea edx, var_70
  loc_00481639: push edx
  loc_0048163A: lea eax, var_60
  loc_0048163D: push eax
  loc_0048163E: lea ecx, var_50
  loc_00481641: push ecx
  loc_00481642: lea edx, var_40
  loc_00481645: push edx
  loc_00481646: push 00000004h
  loc_00481648: call [0040104Ch] ; __vbaFreeVarList
  loc_0048164E: add esp, 00000014h
  loc_00481651: ret
  loc_00481652: ret
  loc_00481653: mov eax, arg_8
  loc_00481656: mov ecx, [eax]
  loc_00481658: mov edx, arg_8
  loc_0048165B: push edx
  loc_0048165C: call [ecx+00000008h]
  loc_0048165F: mov eax, var_10
  loc_00481662: mov ecx, var_20
  loc_00481665: mov fs:[00000000h], ecx
  loc_0048166C: pop edi
  loc_0048166D: pop esi
  loc_0048166E: pop ebx
  loc_0048166F: mov esp, ebp
  loc_00481671: pop ebp
  loc_00481672: retn 0008h
End Sub

Private Sub cboTipoRodada_UnknownEvent_10 '47B960
  loc_0047B960: push ebp
  loc_0047B961: mov ebp, esp
  loc_0047B963: sub esp, 00000018h
  loc_0047B966: push 0040C696h ; __vbaExceptHandler
  loc_0047B96B: mov eax, fs:[00000000h]
  loc_0047B971: push eax
  loc_0047B972: mov fs:[00000000h], esp
  loc_0047B979: mov eax, 000000C8h
  loc_0047B97E: call 0040C690h ; __vbaChkstk
  loc_0047B983: push ebx
  loc_0047B984: push esi
  loc_0047B985: push edi
  loc_0047B986: mov var_18, esp
  loc_0047B989: mov var_14, 004016C8h
  loc_0047B990: mov eax, arg_8
  loc_0047B993: and eax, 00000001h
  loc_0047B996: mov var_10, eax
  loc_0047B999: mov ecx, arg_8
  loc_0047B99C: and ecx, FFFFFFFEh
  loc_0047B99F: mov arg_8, ecx
  loc_0047B9A2: mov var_C, 00000000h
  loc_0047B9A9: mov edx, arg_8
  loc_0047B9AC: mov eax, [edx]
  loc_0047B9AE: mov ecx, arg_8
  loc_0047B9B1: push ecx
  loc_0047B9B2: call [eax+00000004h]
  loc_0047B9B5: mov var_4, 00000001h
  loc_0047B9BC: mov var_4, 00000002h
  loc_0047B9C3: push 00000001h
  loc_0047B9C5: call [004010F8h] ; __vbaOnError
  loc_0047B9CB: mov var_4, 00000004h
  loc_0047B9D2: mov var_78, FFFFFFFFh
  loc_0047B9D9: mov var_80, 0000000Bh
  loc_0047B9E0: mov eax, 00000010h
  loc_0047B9E5: call 0040C690h ; __vbaChkstk
  loc_0047B9EA: mov edx, esp
  loc_0047B9EC: mov eax, var_80
  loc_0047B9EF: mov [edx], eax
  loc_0047B9F1: mov ecx, var_7C
  loc_0047B9F4: mov [edx+00000004h], ecx
  loc_0047B9F7: mov eax, var_78
  loc_0047B9FA: mov [edx+00000008h], eax
  loc_0047B9FD: mov ecx, var_74
  loc_0047BA00: mov [edx+0000000Ch], ecx
  loc_0047BA03: push 0000000Fh
  loc_0047BA05: mov edx, arg_8
  loc_0047BA08: mov eax, [edx]
  loc_0047BA0A: mov ecx, arg_8
  loc_0047BA0D: push ecx
  loc_0047BA0E: call [eax+0000037Ch]
  loc_0047BA14: push eax
  loc_0047BA15: lea edx, var_2C
  loc_0047BA18: push edx
  loc_0047BA19: call [004010FCh] ; __vbaObjSet
  loc_0047BA1F: push eax
  loc_0047BA20: call [0040137Ch] ; __vbaLateIdSt
  loc_0047BA26: lea ecx, var_2C
  loc_0047BA29: call [004013ACh] ; __vbaFreeObj
  loc_0047BA2F: jmp 0047BC31h
  loc_0047BA34: mov var_4, 00000007h
  loc_0047BA3B: mov edx, 00419314h ; "cboTipoRodada_KeyPress"
  loc_0047BA40: lea ecx, var_28
  loc_0047BA43: call [004012B8h] ; __vbaStrCopy
  loc_0047BA49: mov edx, 004183F8h ; "frmConfigGeralRodada"
  loc_0047BA4E: lea ecx, var_24
  loc_0047BA51: call [004012B8h] ; __vbaStrCopy
  loc_0047BA57: lea eax, var_28
  loc_0047BA5A: push eax
  loc_0047BA5B: lea ecx, var_24
  loc_0047BA5E: push ecx
  loc_0047BA5F: call 004D89D0h
  loc_0047BA64: mov var_C8, eax
  loc_0047BA6A: lea edx, var_28
  loc_0047BA6D: push edx
  loc_0047BA6E: lea eax, var_24
  loc_0047BA71: push eax
  loc_0047BA72: push 00000002h
  loc_0047BA74: call [004012C8h] ; __vbaFreeStrList
  loc_0047BA7A: add esp, 0000000Ch
  loc_0047BA7D: mov ecx, var_C8
  loc_0047BA83: mov var_E0, ecx
  loc_0047BA89: cmp var_E0, 00000003h
  loc_0047BA90: jz 0047BAB6h
  loc_0047BA92: cmp var_E0, 00000004h
  loc_0047BA99: jz 0047BC11h
  loc_0047BA9F: cmp var_E0, 00000005h
  loc_0047BAA6: jz 0047BC22h
  loc_0047BAAC: jmp 0047BC31h
  loc_0047BAB1: jmp 0047BC31h
  loc_0047BAB6: mov var_4, 00000009h
  loc_0047BABD: call [004012DCh] ; rtcErrObj
  loc_0047BAC3: push eax
  loc_0047BAC4: lea edx, var_30
  loc_0047BAC7: push edx
  loc_0047BAC8: call [004010FCh] ; __vbaObjSet
  loc_0047BACE: mov var_C0, eax
  loc_0047BAD4: mov var_68, 80020004h
  loc_0047BADB: mov var_70, 0000000Ah
  loc_0047BAE2: mov var_58, 80020004h
  loc_0047BAE9: mov var_60, 0000000Ah
  loc_0047BAF0: mov var_48, 80020004h
  loc_0047BAF7: mov var_50, 0000000Ah
  loc_0047BAFE: mov var_38, 80020004h
  loc_0047BB05: mov var_40, 0000000Ah
  loc_0047BB0C: call [004012DCh] ; rtcErrObj
  loc_0047BB12: push eax
  loc_0047BB13: lea eax, var_2C
  loc_0047BB16: push eax
  loc_0047BB17: call [004010FCh] ; __vbaObjSet
  loc_0047BB1D: mov var_B8, eax
  loc_0047BB23: lea ecx, var_B4
  loc_0047BB29: push ecx
  loc_0047BB2A: mov edx, var_B8
  loc_0047BB30: mov eax, [edx]
  loc_0047BB32: mov ecx, var_B8
  loc_0047BB38: push ecx
  loc_0047BB39: call [eax+0000001Ch]
  loc_0047BB3C: fnclex
  loc_0047BB3E: mov var_BC, eax
  loc_0047BB44: cmp var_BC, 00000000h
  loc_0047BB4B: jge 0047BB70h
  loc_0047BB4D: push 0000001Ch
  loc_0047BB4F: push 004188D4h
  loc_0047BB54: mov edx, var_B8
  loc_0047BB5A: push edx
  loc_0047BB5B: mov eax, var_BC
  loc_0047BB61: push eax
  loc_0047BB62: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047BB68: mov var_E4, eax
  loc_0047BB6E: jmp 0047BB7Ah
  loc_0047BB70: mov var_E4, 00000000h
  loc_0047BB7A: lea ecx, var_70
  loc_0047BB7D: push ecx
  loc_0047BB7E: lea edx, var_60
  loc_0047BB81: push edx
  loc_0047BB82: lea eax, var_50
  loc_0047BB85: push eax
  loc_0047BB86: lea ecx, var_40
  loc_0047BB89: push ecx
  loc_0047BB8A: mov edx, var_B4
  loc_0047BB90: push edx
  loc_0047BB91: mov eax, var_C0
  loc_0047BB97: mov ecx, [eax]
  loc_0047BB99: mov edx, var_C0
  loc_0047BB9F: push edx
  loc_0047BBA0: call [ecx+00000044h]
  loc_0047BBA3: fnclex
  loc_0047BBA5: mov var_C4, eax
  loc_0047BBAB: cmp var_C4, 00000000h
  loc_0047BBB2: jge 0047BBD7h
  loc_0047BBB4: push 00000044h
  loc_0047BBB6: push 004188D4h
  loc_0047BBBB: mov eax, var_C0
  loc_0047BBC1: push eax
  loc_0047BBC2: mov ecx, var_C4
  loc_0047BBC8: push ecx
  loc_0047BBC9: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047BBCF: mov var_E8, eax
  loc_0047BBD5: jmp 0047BBE1h
  loc_0047BBD7: mov var_E8, 00000000h
  loc_0047BBE1: lea edx, var_30
  loc_0047BBE4: push edx
  loc_0047BBE5: lea eax, var_2C
  loc_0047BBE8: push eax
  loc_0047BBE9: push 00000002h
  loc_0047BBEB: call [00401058h] ; __vbaFreeObjList
  loc_0047BBF1: add esp, 0000000Ch
  loc_0047BBF4: lea ecx, var_70
  loc_0047BBF7: push ecx
  loc_0047BBF8: lea edx, var_60
  loc_0047BBFB: push edx
  loc_0047BBFC: lea eax, var_50
  loc_0047BBFF: push eax
  loc_0047BC00: lea ecx, var_40
  loc_0047BC03: push ecx
  loc_0047BC04: push 00000004h
  loc_0047BC06: call [0040104Ch] ; __vbaFreeVarList
  loc_0047BC0C: add esp, 00000014h
  loc_0047BC0F: jmp 0047BC31h
  loc_0047BC11: mov var_4, 0000000Bh
  loc_0047BC18: push FFFFFFFEh
  loc_0047BC1A: call [0040107Ch] ; __vbaResume
  loc_0047BC20: jmp 0047BC31h
  loc_0047BC22: mov var_4, 0000000Dh
  loc_0047BC29: push FFFFFFFFh
  loc_0047BC2B: call [0040107Ch] ; __vbaResume
  loc_0047BC31: call [004010E0h] ; __vbaExitProc
  loc_0047BC37: push 0047BC81h
  loc_0047BC3C: jmp 0047BC80h
  loc_0047BC3E: lea edx, var_28
  loc_0047BC41: push edx
  loc_0047BC42: lea eax, var_24
  loc_0047BC45: push eax
  loc_0047BC46: push 00000002h
  loc_0047BC48: call [004012C8h] ; __vbaFreeStrList
  loc_0047BC4E: add esp, 0000000Ch
  loc_0047BC51: lea ecx, var_30
  loc_0047BC54: push ecx
  loc_0047BC55: lea edx, var_2C
  loc_0047BC58: push edx
  loc_0047BC59: push 00000002h
  loc_0047BC5B: call [00401058h] ; __vbaFreeObjList
  loc_0047BC61: add esp, 0000000Ch
  loc_0047BC64: lea eax, var_70
  loc_0047BC67: push eax
  loc_0047BC68: lea ecx, var_60
  loc_0047BC6B: push ecx
  loc_0047BC6C: lea edx, var_50
  loc_0047BC6F: push edx
  loc_0047BC70: lea eax, var_40
  loc_0047BC73: push eax
  loc_0047BC74: push 00000004h
  loc_0047BC76: call [0040104Ch] ; __vbaFreeVarList
  loc_0047BC7C: add esp, 00000014h
  loc_0047BC7F: ret
  loc_0047BC80: ret
  loc_0047BC81: mov ecx, arg_8
  loc_0047BC84: mov edx, [ecx]
  loc_0047BC86: mov eax, arg_8
  loc_0047BC89: push eax
  loc_0047BC8A: call [edx+00000008h]
  loc_0047BC8D: mov eax, var_10
  loc_0047BC90: mov ecx, var_20
  loc_0047BC93: mov fs:[00000000h], ecx
  loc_0047BC9A: pop edi
  loc_0047BC9B: pop esi
  loc_0047BC9C: pop ebx
  loc_0047BC9D: mov esp, ebp
  loc_0047BC9F: pop ebp
  loc_0047BCA0: retn 0008h
End Sub

Private Sub cmdAtualizar_UnknownEvent_9 '47BCB0
  loc_0047BCB0: push ebp
  loc_0047BCB1: mov ebp, esp
  loc_0047BCB3: sub esp, 00000018h
  loc_0047BCB6: push 0040C696h ; __vbaExceptHandler
  loc_0047BCBB: mov eax, fs:[00000000h]
  loc_0047BCC1: push eax
  loc_0047BCC2: mov fs:[00000000h], esp
  loc_0047BCC9: mov eax, 0000017Ch
  loc_0047BCCE: call 0040C690h ; __vbaChkstk
  loc_0047BCD3: push ebx
  loc_0047BCD4: push esi
  loc_0047BCD5: push edi
  loc_0047BCD6: mov var_18, esp
  loc_0047BCD9: mov var_14, 00401768h
  loc_0047BCE0: mov eax, arg_8
  loc_0047BCE3: and eax, 00000001h
  loc_0047BCE6: mov var_10, eax
  loc_0047BCE9: mov ecx, arg_8
  loc_0047BCEC: and ecx, FFFFFFFEh
  loc_0047BCEF: mov arg_8, ecx
  loc_0047BCF2: mov var_C, 00000000h
  loc_0047BCF9: mov edx, arg_8
  loc_0047BCFC: mov eax, [edx]
  loc_0047BCFE: mov ecx, arg_8
  loc_0047BD01: push ecx
  loc_0047BD02: call [eax+00000004h]
  loc_0047BD05: mov var_4, 00000001h
  loc_0047BD0C: mov var_4, 00000002h
  loc_0047BD13: push 00000001h
  loc_0047BD15: call [004010F8h] ; __vbaOnError
  loc_0047BD1B: mov var_4, 00000004h
  loc_0047BD22: mov var_104, 00000000h
  loc_0047BD2C: mov var_10C, 0000000Bh
  loc_0047BD36: mov eax, 00000010h
  loc_0047BD3B: call 0040C690h ; __vbaChkstk
  loc_0047BD40: mov edx, esp
  loc_0047BD42: mov eax, var_10C
  loc_0047BD48: mov [edx], eax
  loc_0047BD4A: mov ecx, var_108
  loc_0047BD50: mov [edx+00000004h], ecx
  loc_0047BD53: mov eax, var_104
  loc_0047BD59: mov [edx+00000008h], eax
  loc_0047BD5C: mov ecx, var_100
  loc_0047BD62: mov [edx+0000000Ch], ecx
  loc_0047BD65: push 8001000Dh
  loc_0047BD6A: mov edx, arg_8
  loc_0047BD6D: mov eax, [edx]
  loc_0047BD6F: mov ecx, arg_8
  loc_0047BD72: push ecx
  loc_0047BD73: call [eax+0000036Ch]
  loc_0047BD79: push eax
  loc_0047BD7A: lea edx, var_34
  loc_0047BD7D: push edx
  loc_0047BD7E: call [004010FCh] ; __vbaObjSet
  loc_0047BD84: push eax
  loc_0047BD85: call [0040137Ch] ; __vbaLateIdSt
  loc_0047BD8B: lea ecx, var_34
  loc_0047BD8E: call [004013ACh] ; __vbaFreeObj
  loc_0047BD94: mov var_4, 00000006h
  loc_0047BD9B: mov var_104, 00000000h
  loc_0047BDA5: mov var_10C, 0000000Bh
  loc_0047BDAF: mov eax, 00000010h
  loc_0047BDB4: call 0040C690h ; __vbaChkstk
  loc_0047BDB9: mov eax, esp
  loc_0047BDBB: mov ecx, var_10C
  loc_0047BDC1: mov [eax], ecx
  loc_0047BDC3: mov edx, var_108
  loc_0047BDC9: mov [eax+00000004h], edx
  loc_0047BDCC: mov ecx, var_104
  loc_0047BDD2: mov [eax+00000008h], ecx
  loc_0047BDD5: mov edx, var_100
  loc_0047BDDB: mov [eax+0000000Ch], edx
  loc_0047BDDE: push 8001000Dh
  loc_0047BDE3: mov eax, arg_8
  loc_0047BDE6: mov ecx, [eax]
  loc_0047BDE8: mov edx, arg_8
  loc_0047BDEB: push edx
  loc_0047BDEC: call [ecx+00000368h]
  loc_0047BDF2: push eax
  loc_0047BDF3: lea eax, var_34
  loc_0047BDF6: push eax
  loc_0047BDF7: call [004010FCh] ; __vbaObjSet
  loc_0047BDFD: push eax
  loc_0047BDFE: call [0040137Ch] ; __vbaLateIdSt
  loc_0047BE04: lea ecx, var_34
  loc_0047BE07: call [004013ACh] ; __vbaFreeObj
  loc_0047BE0D: mov var_4, 00000008h
  loc_0047BE14: mov var_140, 0000h
  loc_0047BE1D: lea ecx, var_140
  loc_0047BE23: push ecx
  loc_0047BE24: mov edx, arg_8
  loc_0047BE27: mov eax, [edx]
  loc_0047BE29: mov ecx, arg_8
  loc_0047BE2C: push ecx
  loc_0047BE2D: call [eax+00000708h]
  loc_0047BE33: mov var_4, 0000000Ah
  loc_0047BE3A: push 00000000h
  loc_0047BE3C: push 00000000h
  loc_0047BE3E: mov edx, arg_8
  loc_0047BE41: mov eax, [edx]
  loc_0047BE43: mov ecx, arg_8
  loc_0047BE46: push ecx
  loc_0047BE47: call [eax+0000032Ch]
  loc_0047BE4D: push eax
  loc_0047BE4E: lea edx, var_34
  loc_0047BE51: push edx
  loc_0047BE52: call [004010FCh] ; __vbaObjSet
  loc_0047BE58: push eax
  loc_0047BE59: lea eax, var_4C
  loc_0047BE5C: push eax
  loc_0047BE5D: call [004011D4h] ; __vbaLateIdCallLd
  loc_0047BE63: add esp, 00000010h
  loc_0047BE66: push 00419374h ; "Update Rodada_Config  Set Vl_Cartela = "
  loc_0047BE6B: push 00000000h
  loc_0047BE6D: push FFFFFFFFh
  loc_0047BE6F: push 00000001h
  loc_0047BE71: push 004193D0h ; "."
  loc_0047BE76: push 004193C8h
  loc_0047BE7B: lea ecx, var_4C
  loc_0047BE7E: push ecx
  loc_0047BE7F: lea edx, var_24
  loc_0047BE82: push edx
  loc_0047BE83: call [00401268h] ; __vbaStrVarVal
  loc_0047BE89: push eax
  loc_0047BE8A: call [00401230h] ; rtcReplace
  loc_0047BE90: mov edx, eax
  loc_0047BE92: lea ecx, var_28
  loc_0047BE95: call [00401358h] ; __vbaStrMove
  loc_0047BE9B: push eax
  loc_0047BE9C: call [00401084h] ; __vbaStrCat
  loc_0047BEA2: mov edx, eax
  loc_0047BEA4: lea ecx, var_2C
  loc_0047BEA7: call [00401358h] ; __vbaStrMove
  loc_0047BEAD: push eax
  loc_0047BEAE: push 004193D8h ; ", "
  loc_0047BEB3: call [00401084h] ; __vbaStrCat
  loc_0047BEB9: mov edx, eax
  loc_0047BEBB: mov ecx, 004DC094h
  loc_0047BEC0: call [00401358h] ; __vbaStrMove
  loc_0047BEC6: lea eax, var_2C
  loc_0047BEC9: push eax
  loc_0047BECA: lea ecx, var_28
  loc_0047BECD: push ecx
  loc_0047BECE: lea edx, var_24
  loc_0047BED1: push edx
  loc_0047BED2: push 00000003h
  loc_0047BED4: call [004012C8h] ; __vbaFreeStrList
  loc_0047BEDA: add esp, 00000010h
  loc_0047BEDD: lea ecx, var_34
  loc_0047BEE0: call [004013ACh] ; __vbaFreeObj
  loc_0047BEE6: lea ecx, var_4C
  loc_0047BEE9: call [00401034h] ; __vbaFreeVar
  loc_0047BEEF: mov var_4, 0000000Ch
  loc_0047BEF6: push 00000000h
  loc_0047BEF8: push 00000000h
  loc_0047BEFA: mov eax, arg_8
  loc_0047BEFD: mov ecx, [eax]
  loc_0047BEFF: mov edx, arg_8
  loc_0047BF02: push edx
  loc_0047BF03: call [ecx+00000334h]
  loc_0047BF09: push eax
  loc_0047BF0A: lea eax, var_34
  loc_0047BF0D: push eax
  loc_0047BF0E: call [004010FCh] ; __vbaObjSet
  loc_0047BF14: push eax
  loc_0047BF15: lea ecx, var_4C
  loc_0047BF18: push ecx
  loc_0047BF19: call [004011D4h] ; __vbaLateIdCallLd
  loc_0047BF1F: add esp, 00000010h
  loc_0047BF22: mov edx, [004DC094h]
  loc_0047BF28: push edx
  loc_0047BF29: push 004193E4h ; "Vl_Serie = "
  loc_0047BF2E: call [00401084h] ; __vbaStrCat
  loc_0047BF34: mov edx, eax
  loc_0047BF36: lea ecx, var_28
  loc_0047BF39: call [00401358h] ; __vbaStrMove
  loc_0047BF3F: push eax
  loc_0047BF40: push 00000000h
  loc_0047BF42: push FFFFFFFFh
  loc_0047BF44: push 00000001h
  loc_0047BF46: push 004193D0h ; "."
  loc_0047BF4B: push 004193C8h
  loc_0047BF50: lea eax, var_4C
  loc_0047BF53: push eax
  loc_0047BF54: lea ecx, var_24
  loc_0047BF57: push ecx
  loc_0047BF58: call [00401268h] ; __vbaStrVarVal
  loc_0047BF5E: push eax
  loc_0047BF5F: call [00401230h] ; rtcReplace
  loc_0047BF65: mov edx, eax
  loc_0047BF67: lea ecx, var_2C
  loc_0047BF6A: call [00401358h] ; __vbaStrMove
  loc_0047BF70: push eax
  loc_0047BF71: call [00401084h] ; __vbaStrCat
  loc_0047BF77: mov edx, eax
  loc_0047BF79: lea ecx, var_30
  loc_0047BF7C: call [00401358h] ; __vbaStrMove
  loc_0047BF82: push eax
  loc_0047BF83: push 004193D8h ; ", "
  loc_0047BF88: call [00401084h] ; __vbaStrCat
  loc_0047BF8E: mov edx, eax
  loc_0047BF90: mov ecx, 004DC094h
  loc_0047BF95: call [00401358h] ; __vbaStrMove
  loc_0047BF9B: lea edx, var_30
  loc_0047BF9E: push edx
  loc_0047BF9F: lea eax, var_2C
  loc_0047BFA2: push eax
  loc_0047BFA3: lea ecx, var_28
  loc_0047BFA6: push ecx
  loc_0047BFA7: lea edx, var_24
  loc_0047BFAA: push edx
  loc_0047BFAB: push 00000004h
  loc_0047BFAD: call [004012C8h] ; __vbaFreeStrList
  loc_0047BFB3: add esp, 00000014h
  loc_0047BFB6: lea ecx, var_34
  loc_0047BFB9: call [004013ACh] ; __vbaFreeObj
  loc_0047BFBF: lea ecx, var_4C
  loc_0047BFC2: call [00401034h] ; __vbaFreeVar
  loc_0047BFC8: mov var_4, 0000000Eh
  loc_0047BFCF: push 00000000h
  loc_0047BFD1: push 00000000h
  loc_0047BFD3: mov eax, arg_8
  loc_0047BFD6: mov ecx, [eax]
  loc_0047BFD8: mov edx, arg_8
  loc_0047BFDB: push edx
  loc_0047BFDC: call [ecx+0000033Ch]
  loc_0047BFE2: push eax
  loc_0047BFE3: lea eax, var_34
  loc_0047BFE6: push eax
  loc_0047BFE7: call [004010FCh] ; __vbaObjSet
  loc_0047BFED: push eax
  loc_0047BFEE: lea ecx, var_4C
  loc_0047BFF1: push ecx
  loc_0047BFF2: call [004011D4h] ; __vbaLateIdCallLd
  loc_0047BFF8: add esp, 00000010h
  loc_0047BFFB: mov edx, [004DC094h]
  loc_0047C001: push edx
  loc_0047C002: push 00419400h ; "Vl_Linha = "
  loc_0047C007: call [00401084h] ; __vbaStrCat
  loc_0047C00D: mov edx, eax
  loc_0047C00F: lea ecx, var_28
  loc_0047C012: call [00401358h] ; __vbaStrMove
  loc_0047C018: push eax
  loc_0047C019: push 00000000h
  loc_0047C01B: push FFFFFFFFh
  loc_0047C01D: push 00000001h
  loc_0047C01F: push 004193D0h ; "."
  loc_0047C024: push 004193C8h
  loc_0047C029: lea eax, var_4C
  loc_0047C02C: push eax
  loc_0047C02D: lea ecx, var_24
  loc_0047C030: push ecx
  loc_0047C031: call [00401268h] ; __vbaStrVarVal
  loc_0047C037: push eax
  loc_0047C038: call [00401230h] ; rtcReplace
  loc_0047C03E: mov edx, eax
  loc_0047C040: lea ecx, var_2C
  loc_0047C043: call [00401358h] ; __vbaStrMove
  loc_0047C049: push eax
  loc_0047C04A: call [00401084h] ; __vbaStrCat
  loc_0047C050: mov edx, eax
  loc_0047C052: lea ecx, var_30
  loc_0047C055: call [00401358h] ; __vbaStrMove
  loc_0047C05B: push eax
  loc_0047C05C: push 004193D8h ; ", "
  loc_0047C061: call [00401084h] ; __vbaStrCat
  loc_0047C067: mov edx, eax
  loc_0047C069: mov ecx, 004DC094h
  loc_0047C06E: call [00401358h] ; __vbaStrMove
  loc_0047C074: lea edx, var_30
  loc_0047C077: push edx
  loc_0047C078: lea eax, var_2C
  loc_0047C07B: push eax
  loc_0047C07C: lea ecx, var_28
  loc_0047C07F: push ecx
  loc_0047C080: lea edx, var_24
  loc_0047C083: push edx
  loc_0047C084: push 00000004h
  loc_0047C086: call [004012C8h] ; __vbaFreeStrList
  loc_0047C08C: add esp, 00000014h
  loc_0047C08F: lea ecx, var_34
  loc_0047C092: call [004013ACh] ; __vbaFreeObj
  loc_0047C098: lea ecx, var_4C
  loc_0047C09B: call [00401034h] ; __vbaFreeVar
  loc_0047C0A1: mov var_4, 00000010h
  loc_0047C0A8: push 00000000h
  loc_0047C0AA: push 00000000h
  loc_0047C0AC: mov eax, arg_8
  loc_0047C0AF: mov ecx, [eax]
  loc_0047C0B1: mov edx, arg_8
  loc_0047C0B4: push edx
  loc_0047C0B5: call [ecx+00000344h]
  loc_0047C0BB: push eax
  loc_0047C0BC: lea eax, var_34
  loc_0047C0BF: push eax
  loc_0047C0C0: call [004010FCh] ; __vbaObjSet
  loc_0047C0C6: push eax
  loc_0047C0C7: lea ecx, var_4C
  loc_0047C0CA: push ecx
  loc_0047C0CB: call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C0D1: add esp, 00000010h
  loc_0047C0D4: mov edx, [004DC094h]
  loc_0047C0DA: push edx
  loc_0047C0DB: push 0041941Ch ; "Vl_Bingo = "
  loc_0047C0E0: call [00401084h] ; __vbaStrCat
  loc_0047C0E6: mov edx, eax
  loc_0047C0E8: lea ecx, var_28
  loc_0047C0EB: call [00401358h] ; __vbaStrMove
  loc_0047C0F1: push eax
  loc_0047C0F2: push 00000000h
  loc_0047C0F4: push FFFFFFFFh
  loc_0047C0F6: push 00000001h
  loc_0047C0F8: push 004193D0h ; "."
  loc_0047C0FD: push 004193C8h
  loc_0047C102: lea eax, var_4C
  loc_0047C105: push eax
  loc_0047C106: lea ecx, var_24
  loc_0047C109: push ecx
  loc_0047C10A: call [00401268h] ; __vbaStrVarVal
  loc_0047C110: push eax
  loc_0047C111: call [00401230h] ; rtcReplace
  loc_0047C117: mov edx, eax
  loc_0047C119: lea ecx, var_2C
  loc_0047C11C: call [00401358h] ; __vbaStrMove
  loc_0047C122: push eax
  loc_0047C123: call [00401084h] ; __vbaStrCat
  loc_0047C129: mov edx, eax
  loc_0047C12B: lea ecx, var_30
  loc_0047C12E: call [00401358h] ; __vbaStrMove
  loc_0047C134: push eax
  loc_0047C135: push 004193D8h ; ", "
  loc_0047C13A: call [00401084h] ; __vbaStrCat
  loc_0047C140: mov edx, eax
  loc_0047C142: mov ecx, 004DC094h
  loc_0047C147: call [00401358h] ; __vbaStrMove
  loc_0047C14D: lea edx, var_30
  loc_0047C150: push edx
  loc_0047C151: lea eax, var_2C
  loc_0047C154: push eax
  loc_0047C155: lea ecx, var_28
  loc_0047C158: push ecx
  loc_0047C159: lea edx, var_24
  loc_0047C15C: push edx
  loc_0047C15D: push 00000004h
  loc_0047C15F: call [004012C8h] ; __vbaFreeStrList
  loc_0047C165: add esp, 00000014h
  loc_0047C168: lea ecx, var_34
  loc_0047C16B: call [004013ACh] ; __vbaFreeObj
  loc_0047C171: lea ecx, var_4C
  loc_0047C174: call [00401034h] ; __vbaFreeVar
  loc_0047C17A: mov var_4, 00000012h
  loc_0047C181: push 00000000h
  loc_0047C183: push 00000000h
  loc_0047C185: mov eax, arg_8
  loc_0047C188: mov ecx, [eax]
  loc_0047C18A: mov edx, arg_8
  loc_0047C18D: push edx
  loc_0047C18E: call [ecx+0000034Ch]
  loc_0047C194: push eax
  loc_0047C195: lea eax, var_34
  loc_0047C198: push eax
  loc_0047C199: call [004010FCh] ; __vbaObjSet
  loc_0047C19F: push eax
  loc_0047C1A0: lea ecx, var_4C
  loc_0047C1A3: push ecx
  loc_0047C1A4: call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C1AA: add esp, 00000010h
  loc_0047C1AD: mov edx, [004DC094h]
  loc_0047C1B3: push edx
  loc_0047C1B4: push 00419438h ; "Vl_Acumulado = "
  loc_0047C1B9: call [00401084h] ; __vbaStrCat
  loc_0047C1BF: mov edx, eax
  loc_0047C1C1: lea ecx, var_28
  loc_0047C1C4: call [00401358h] ; __vbaStrMove
  loc_0047C1CA: push eax
  loc_0047C1CB: push 00000000h
  loc_0047C1CD: push FFFFFFFFh
  loc_0047C1CF: push 00000001h
  loc_0047C1D1: push 004193D0h ; "."
  loc_0047C1D6: push 004193C8h
  loc_0047C1DB: lea eax, var_4C
  loc_0047C1DE: push eax
  loc_0047C1DF: lea ecx, var_24
  loc_0047C1E2: push ecx
  loc_0047C1E3: call [00401268h] ; __vbaStrVarVal
  loc_0047C1E9: push eax
  loc_0047C1EA: call [00401230h] ; rtcReplace
  loc_0047C1F0: mov edx, eax
  loc_0047C1F2: lea ecx, var_2C
  loc_0047C1F5: call [00401358h] ; __vbaStrMove
  loc_0047C1FB: push eax
  loc_0047C1FC: call [00401084h] ; __vbaStrCat
  loc_0047C202: mov edx, eax
  loc_0047C204: lea ecx, var_30
  loc_0047C207: call [00401358h] ; __vbaStrMove
  loc_0047C20D: push eax
  loc_0047C20E: push 004193D8h ; ", "
  loc_0047C213: call [00401084h] ; __vbaStrCat
  loc_0047C219: mov edx, eax
  loc_0047C21B: mov ecx, 004DC094h
  loc_0047C220: call [00401358h] ; __vbaStrMove
  loc_0047C226: lea edx, var_30
  loc_0047C229: push edx
  loc_0047C22A: lea eax, var_2C
  loc_0047C22D: push eax
  loc_0047C22E: lea ecx, var_28
  loc_0047C231: push ecx
  loc_0047C232: lea edx, var_24
  loc_0047C235: push edx
  loc_0047C236: push 00000004h
  loc_0047C238: call [004012C8h] ; __vbaFreeStrList
  loc_0047C23E: add esp, 00000014h
  loc_0047C241: lea ecx, var_34
  loc_0047C244: call [004013ACh] ; __vbaFreeObj
  loc_0047C24A: lea ecx, var_4C
  loc_0047C24D: call [00401034h] ; __vbaFreeVar
  loc_0047C253: mov var_4, 00000014h
  loc_0047C25A: push 00000000h
  loc_0047C25C: push 00000000h
  loc_0047C25E: mov eax, arg_8
  loc_0047C261: mov ecx, [eax]
  loc_0047C263: mov edx, arg_8
  loc_0047C266: push edx
  loc_0047C267: call [ecx+00000354h]
  loc_0047C26D: push eax
  loc_0047C26E: lea eax, var_34
  loc_0047C271: push eax
  loc_0047C272: call [004010FCh] ; __vbaObjSet
  loc_0047C278: push eax
  loc_0047C279: lea ecx, var_4C
  loc_0047C27C: push ecx
  loc_0047C27D: call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C283: add esp, 00000010h
  loc_0047C286: mov edx, [004DC094h]
  loc_0047C28C: push edx
  loc_0047C28D: push 0041945Ch ; "Vl_SuperBingo = "
  loc_0047C292: call [00401084h] ; __vbaStrCat
  loc_0047C298: mov edx, eax
  loc_0047C29A: lea ecx, var_28
  loc_0047C29D: call [00401358h] ; __vbaStrMove
  loc_0047C2A3: push eax
  loc_0047C2A4: push 00000000h
  loc_0047C2A6: push FFFFFFFFh
  loc_0047C2A8: push 00000001h
  loc_0047C2AA: push 004193D0h ; "."
  loc_0047C2AF: push 004193C8h
  loc_0047C2B4: lea eax, var_4C
  loc_0047C2B7: push eax
  loc_0047C2B8: lea ecx, var_24
  loc_0047C2BB: push ecx
  loc_0047C2BC: call [00401268h] ; __vbaStrVarVal
  loc_0047C2C2: push eax
  loc_0047C2C3: call [00401230h] ; rtcReplace
  loc_0047C2C9: mov edx, eax
  loc_0047C2CB: lea ecx, var_2C
  loc_0047C2CE: call [00401358h] ; __vbaStrMove
  loc_0047C2D4: push eax
  loc_0047C2D5: call [00401084h] ; __vbaStrCat
  loc_0047C2DB: mov edx, eax
  loc_0047C2DD: lea ecx, var_30
  loc_0047C2E0: call [00401358h] ; __vbaStrMove
  loc_0047C2E6: push eax
  loc_0047C2E7: push 004193D8h ; ", "
  loc_0047C2EC: call [00401084h] ; __vbaStrCat
  loc_0047C2F2: mov edx, eax
  loc_0047C2F4: mov ecx, 004DC094h
  loc_0047C2F9: call [00401358h] ; __vbaStrMove
  loc_0047C2FF: lea edx, var_30
  loc_0047C302: push edx
  loc_0047C303: lea eax, var_2C
  loc_0047C306: push eax
  loc_0047C307: lea ecx, var_28
  loc_0047C30A: push ecx
  loc_0047C30B: lea edx, var_24
  loc_0047C30E: push edx
  loc_0047C30F: push 00000004h
  loc_0047C311: call [004012C8h] ; __vbaFreeStrList
  loc_0047C317: add esp, 00000014h
  loc_0047C31A: lea ecx, var_34
  loc_0047C31D: call [004013ACh] ; __vbaFreeObj
  loc_0047C323: lea ecx, var_4C
  loc_0047C326: call [00401034h] ; __vbaFreeVar
  loc_0047C32C: mov var_4, 00000016h
  loc_0047C333: mov eax, [004DC094h]
  loc_0047C338: push eax
  loc_0047C339: push 00419484h ; "Qt_BolaMaxima = "
  loc_0047C33E: call [00401084h] ; __vbaStrCat
  loc_0047C344: mov edx, eax
  loc_0047C346: lea ecx, var_24
  loc_0047C349: call [00401358h] ; __vbaStrMove
  loc_0047C34F: push eax
  loc_0047C350: push 00000000h
  loc_0047C352: push 00000044h
  loc_0047C354: mov ecx, arg_8
  loc_0047C357: mov edx, [ecx]
  loc_0047C359: mov eax, arg_8
  loc_0047C35C: push eax
  loc_0047C35D: call [edx+0000035Ch]
  loc_0047C363: push eax
  loc_0047C364: lea ecx, var_34
  loc_0047C367: push ecx
  loc_0047C368: call [004010FCh] ; __vbaObjSet
  loc_0047C36E: push eax
  loc_0047C36F: lea edx, var_4C
  loc_0047C372: push edx
  loc_0047C373: call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C379: add esp, 00000010h
  loc_0047C37C: push eax
  loc_0047C37D: call [00401040h] ; __vbaStrVarMove
  loc_0047C383: mov edx, eax
  loc_0047C385: lea ecx, var_28
  loc_0047C388: call [00401358h] ; __vbaStrMove
  loc_0047C38E: push eax
  loc_0047C38F: call [00401084h] ; __vbaStrCat
  loc_0047C395: mov edx, eax
  loc_0047C397: lea ecx, var_2C
  loc_0047C39A: call [00401358h] ; __vbaStrMove
  loc_0047C3A0: push eax
  loc_0047C3A1: push 004193D8h ; ", "
  loc_0047C3A6: call [00401084h] ; __vbaStrCat
  loc_0047C3AC: mov edx, eax
  loc_0047C3AE: mov ecx, 004DC094h
  loc_0047C3B3: call [00401358h] ; __vbaStrMove
  loc_0047C3B9: lea eax, var_2C
  loc_0047C3BC: push eax
  loc_0047C3BD: lea ecx, var_28
  loc_0047C3C0: push ecx
  loc_0047C3C1: lea edx, var_24
  loc_0047C3C4: push edx
  loc_0047C3C5: push 00000003h
  loc_0047C3C7: call [004012C8h] ; __vbaFreeStrList
  loc_0047C3CD: add esp, 00000010h
  loc_0047C3D0: lea ecx, var_34
  loc_0047C3D3: call [004013ACh] ; __vbaFreeObj
  loc_0047C3D9: lea ecx, var_4C
  loc_0047C3DC: call [00401034h] ; __vbaFreeVar
  loc_0047C3E2: mov var_4, 00000018h
  loc_0047C3E9: mov eax, [004DC094h]
  loc_0047C3EE: push eax
  loc_0047C3EF: push 004194BCh ; "TipoSerie = "
  loc_0047C3F4: call [00401084h] ; __vbaStrCat
  loc_0047C3FA: mov var_64, eax
  loc_0047C3FD: mov var_6C, 00000008h
  loc_0047C404: mov var_104, 00000000h
  loc_0047C40E: mov var_10C, 00000002h
  loc_0047C418: mov var_124, 004193D8h ; ", "
  loc_0047C422: mov var_12C, 00000008h
  loc_0047C42C: lea ecx, var_6C
  loc_0047C42F: push ecx
  loc_0047C430: push 00000000h
  loc_0047C432: push 00000010h
  loc_0047C434: push 004194E8h
  loc_0047C439: mov eax, 00000010h
  loc_0047C43E: call 0040C690h ; __vbaChkstk
  loc_0047C443: mov edx, esp
  loc_0047C445: mov eax, var_10C
  loc_0047C44B: mov [edx], eax
  loc_0047C44D: mov ecx, var_108
  loc_0047C453: mov [edx+00000004h], ecx
  loc_0047C456: mov eax, var_104
  loc_0047C45C: mov [edx+00000008h], eax
  loc_0047C45F: mov ecx, var_100
  loc_0047C465: mov [edx+0000000Ch], ecx
  loc_0047C468: push 00000001h
  loc_0047C46A: push 00000000h
  loc_0047C46C: push 004194D8h
  loc_0047C471: push 00000000h
  loc_0047C473: push 000003E9h
  loc_0047C478: mov edx, arg_8
  loc_0047C47B: mov eax, [edx]
  loc_0047C47D: mov ecx, arg_8
  loc_0047C480: push ecx
  loc_0047C481: call [eax+00000364h]
  loc_0047C487: push eax
  loc_0047C488: lea edx, var_34
  loc_0047C48B: push edx
  loc_0047C48C: call [004010FCh] ; __vbaObjSet
  loc_0047C492: push eax
  loc_0047C493: lea eax, var_4C
  loc_0047C496: push eax
  loc_0047C497: call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C49D: add esp, 00000010h
  loc_0047C4A0: push eax
  loc_0047C4A1: call [004011C4h] ; __vbaCastObjVar
  loc_0047C4A7: push eax
  loc_0047C4A8: lea ecx, var_38
  loc_0047C4AB: push ecx
  loc_0047C4AC: call [004010FCh] ; __vbaObjSet
  loc_0047C4B2: push eax
  loc_0047C4B3: lea edx, var_5C
  loc_0047C4B6: push edx
  loc_0047C4B7: call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C4BD: add esp, 00000020h
  loc_0047C4C0: push eax
  loc_0047C4C1: call [004011C4h] ; __vbaCastObjVar
  loc_0047C4C7: push eax
  loc_0047C4C8: lea eax, var_3C
  loc_0047C4CB: push eax
  loc_0047C4CC: call [004010FCh] ; __vbaObjSet
  loc_0047C4D2: push eax
  loc_0047C4D3: lea ecx, var_7C
  loc_0047C4D6: push ecx
  loc_0047C4D7: call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C4DD: add esp, 00000010h
  loc_0047C4E0: push eax
  loc_0047C4E1: lea edx, var_8C
  loc_0047C4E7: push edx
  loc_0047C4E8: call [0040126Ch] ; __vbaVarCat
  loc_0047C4EE: push eax
  loc_0047C4EF: lea eax, var_12C
  loc_0047C4F5: push eax
  loc_0047C4F6: lea ecx, var_9C
  loc_0047C4FC: push ecx
  loc_0047C4FD: call [0040126Ch] ; __vbaVarCat
  loc_0047C503: push eax
  loc_0047C504: call [00401040h] ; __vbaStrVarMove
  loc_0047C50A: mov edx, eax
  loc_0047C50C: mov ecx, 004DC094h
  loc_0047C511: call [00401358h] ; __vbaStrMove
  loc_0047C517: lea edx, var_3C
  loc_0047C51A: push edx
  loc_0047C51B: lea eax, var_38
  loc_0047C51E: push eax
  loc_0047C51F: lea ecx, var_34
  loc_0047C522: push ecx
  loc_0047C523: push 00000003h
  loc_0047C525: call [00401058h] ; __vbaFreeObjList
  loc_0047C52B: add esp, 00000010h
  loc_0047C52E: lea edx, var_9C
  loc_0047C534: push edx
  loc_0047C535: lea eax, var_8C
  loc_0047C53B: push eax
  loc_0047C53C: lea ecx, var_7C
  loc_0047C53F: push ecx
  loc_0047C540: lea edx, var_6C
  loc_0047C543: push edx
  loc_0047C544: lea eax, var_5C
  loc_0047C547: push eax
  loc_0047C548: lea ecx, var_4C
  loc_0047C54B: push ecx
  loc_0047C54C: push 00000006h
  loc_0047C54E: call [0040104Ch] ; __vbaFreeVarList
  loc_0047C554: add esp, 0000001Ch
  loc_0047C557: mov var_4, 0000001Ah
  loc_0047C55E: mov edx, [004DC094h]
  loc_0047C564: push edx
  loc_0047C565: push 004194FCh ; "Qt_CartJogador = "
  loc_0047C56A: call [00401084h] ; __vbaStrCat
  loc_0047C570: mov var_44, eax
  loc_0047C573: mov var_4C, 00000008h
  loc_0047C57A: mov var_104, 004193D8h ; ", "
  loc_0047C584: mov var_10C, 00000008h
  loc_0047C58E: lea eax, var_4C
  loc_0047C591: push eax
  loc_0047C592: push 00000000h
  loc_0047C594: push 00000000h
  loc_0047C596: mov ecx, arg_8
  loc_0047C599: mov edx, [ecx]
  loc_0047C59B: mov eax, arg_8
  loc_0047C59E: push eax
  loc_0047C59F: call [edx+00000374h]
  loc_0047C5A5: push eax
  loc_0047C5A6: lea ecx, var_34
  loc_0047C5A9: push ecx
  loc_0047C5AA: call [004010FCh] ; __vbaObjSet
  loc_0047C5B0: push eax
  loc_0047C5B1: lea edx, var_5C
  loc_0047C5B4: push edx
  loc_0047C5B5: call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C5BB: add esp, 00000010h
  loc_0047C5BE: push eax
  loc_0047C5BF: lea eax, var_6C
  loc_0047C5C2: push eax
  loc_0047C5C3: call [0040126Ch] ; __vbaVarCat
  loc_0047C5C9: push eax
  loc_0047C5CA: lea ecx, var_10C
  loc_0047C5D0: push ecx
  loc_0047C5D1: lea edx, var_7C
  loc_0047C5D4: push edx
  loc_0047C5D5: call [0040126Ch] ; __vbaVarCat
  loc_0047C5DB: push eax
  loc_0047C5DC: call [00401040h] ; __vbaStrVarMove
  loc_0047C5E2: mov edx, eax
  loc_0047C5E4: mov ecx, 004DC094h
  loc_0047C5E9: call [00401358h] ; __vbaStrMove
  loc_0047C5EF: lea ecx, var_34
  loc_0047C5F2: call [004013ACh] ; __vbaFreeObj
  loc_0047C5F8: lea eax, var_7C
  loc_0047C5FB: push eax
  loc_0047C5FC: lea ecx, var_6C
  loc_0047C5FF: push ecx
  loc_0047C600: lea edx, var_5C
  loc_0047C603: push edx
  loc_0047C604: lea eax, var_4C
  loc_0047C607: push eax
  loc_0047C608: push 00000004h
  loc_0047C60A: call [0040104Ch] ; __vbaFreeVarList
  loc_0047C610: add esp, 00000014h
  loc_0047C613: mov var_4, 0000001Ch
  loc_0047C61A: push 00000000h
  loc_0047C61C: push 0000002Eh
  loc_0047C61E: mov ecx, arg_8
  loc_0047C621: mov edx, [ecx]
  loc_0047C623: mov eax, arg_8
  loc_0047C626: push eax
  loc_0047C627: call [edx+0000037Ch]
  loc_0047C62D: push eax
  loc_0047C62E: lea ecx, var_34
  loc_0047C631: push ecx
  loc_0047C632: call [004010FCh] ; __vbaObjSet
  loc_0047C638: push eax
  loc_0047C639: lea edx, var_4C
  loc_0047C63C: push edx
  loc_0047C63D: call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C643: add esp, 00000010h
  loc_0047C646: mov eax, [004DC094h]
  loc_0047C64B: push eax
  loc_0047C64C: push 00419524h ; "Fl_ValorPremioFixo = "
  loc_0047C651: call [00401084h] ; __vbaStrCat
  loc_0047C657: mov var_A4, eax
  loc_0047C65D: mov var_AC, 00000008h
  loc_0047C667: mov var_84, 00000000h
  loc_0047C671: mov var_8C, 00000002h
  loc_0047C67B: mov var_74, FFFFFFFFh
  loc_0047C682: mov var_7C, 00000002h
  loc_0047C689: mov var_104, 00000001h
  loc_0047C693: mov var_10C, 00008003h
  loc_0047C69D: lea ecx, var_4C
  loc_0047C6A0: push ecx
  loc_0047C6A1: lea edx, var_10C
  loc_0047C6A7: push edx
  loc_0047C6A8: lea eax, var_5C
  loc_0047C6AB: push eax
  loc_0047C6AC: call [004012F0h] ; __vbaVarCmpEq
  loc_0047C6B2: mov edx, eax
  loc_0047C6B4: lea ecx, var_6C
  loc_0047C6B7: call [00401028h] ; __vbaVarMove
  loc_0047C6BD: lea ecx, var_8C
  loc_0047C6C3: push ecx
  loc_0047C6C4: lea edx, var_7C
  loc_0047C6C7: push edx
  loc_0047C6C8: lea eax, var_6C
  loc_0047C6CB: push eax
  loc_0047C6CC: lea ecx, var_9C
  loc_0047C6D2: push ecx
  loc_0047C6D3: call [004012C0h] ; rtcImmediateIf
  loc_0047C6D9: mov var_134, 004193D8h ; ", "
  loc_0047C6E3: mov var_13C, 00000008h
  loc_0047C6ED: lea edx, var_AC
  loc_0047C6F3: push edx
  loc_0047C6F4: lea eax, var_9C
  loc_0047C6FA: push eax
  loc_0047C6FB: lea ecx, var_BC
  loc_0047C701: push ecx
  loc_0047C702: call [0040126Ch] ; __vbaVarCat
  loc_0047C708: push eax
  loc_0047C709: lea edx, var_13C
  loc_0047C70F: push edx
  loc_0047C710: lea eax, var_CC
  loc_0047C716: push eax
  loc_0047C717: call [0040126Ch] ; __vbaVarCat
  loc_0047C71D: push eax
  loc_0047C71E: call [00401040h] ; __vbaStrVarMove
  loc_0047C724: mov edx, eax
  loc_0047C726: mov ecx, 004DC094h
  loc_0047C72B: call [00401358h] ; __vbaStrMove
  loc_0047C731: lea ecx, var_34
  loc_0047C734: call [004013ACh] ; __vbaFreeObj
  loc_0047C73A: lea ecx, var_CC
  loc_0047C740: push ecx
  loc_0047C741: lea edx, var_BC
  loc_0047C747: push edx
  loc_0047C748: lea eax, var_9C
  loc_0047C74E: push eax
  loc_0047C74F: lea ecx, var_AC
  loc_0047C755: push ecx
  loc_0047C756: lea edx, var_8C
  loc_0047C75C: push edx
  loc_0047C75D: lea eax, var_7C
  loc_0047C760: push eax
  loc_0047C761: lea ecx, var_6C
  loc_0047C764: push ecx
  loc_0047C765: lea edx, var_4C
  loc_0047C768: push edx
  loc_0047C769: push 00000008h
  loc_0047C76B: call [0040104Ch] ; __vbaFreeVarList
  loc_0047C771: add esp, 00000024h
  loc_0047C774: mov var_4, 0000001Eh
  loc_0047C77B: mov eax, [004DC094h]
  loc_0047C780: push eax
  loc_0047C781: push 00419554h ; "TipoRodada = "
  loc_0047C786: call [00401084h] ; __vbaStrCat
  loc_0047C78C: mov var_44, eax
  loc_0047C78F: mov var_4C, 00000008h
  loc_0047C796: mov var_104, 004193D8h ; ", "
  loc_0047C7A0: mov var_10C, 00000008h
  loc_0047C7AA: lea ecx, var_4C
  loc_0047C7AD: push ecx
  loc_0047C7AE: push 00000000h
  loc_0047C7B0: push 0000002Eh
  loc_0047C7B2: mov edx, arg_8
  loc_0047C7B5: mov eax, [edx]
  loc_0047C7B7: mov ecx, arg_8
  loc_0047C7BA: push ecx
  loc_0047C7BB: call [eax+0000037Ch]
  loc_0047C7C1: push eax
  loc_0047C7C2: lea edx, var_34
  loc_0047C7C5: push edx
  loc_0047C7C6: call [004010FCh] ; __vbaObjSet
  loc_0047C7CC: push eax
  loc_0047C7CD: lea eax, var_5C
  loc_0047C7D0: push eax
  loc_0047C7D1: call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C7D7: add esp, 00000010h
  loc_0047C7DA: push eax
  loc_0047C7DB: lea ecx, var_6C
  loc_0047C7DE: push ecx
  loc_0047C7DF: call [0040126Ch] ; __vbaVarCat
  loc_0047C7E5: push eax
  loc_0047C7E6: lea edx, var_10C
  loc_0047C7EC: push edx
  loc_0047C7ED: lea eax, var_7C
  loc_0047C7F0: push eax
  loc_0047C7F1: call [0040126Ch] ; __vbaVarCat
  loc_0047C7F7: push eax
  loc_0047C7F8: call [00401040h] ; __vbaStrVarMove
  loc_0047C7FE: mov edx, eax
  loc_0047C800: mov ecx, 004DC094h
  loc_0047C805: call [00401358h] ; __vbaStrMove
  loc_0047C80B: lea ecx, var_34
  loc_0047C80E: call [004013ACh] ; __vbaFreeObj
  loc_0047C814: lea ecx, var_7C
  loc_0047C817: push ecx
  loc_0047C818: lea edx, var_6C
  loc_0047C81B: push edx
  loc_0047C81C: lea eax, var_5C
  loc_0047C81F: push eax
  loc_0047C820: lea ecx, var_4C
  loc_0047C823: push ecx
  loc_0047C824: push 00000004h
  loc_0047C826: call [0040104Ch] ; __vbaFreeVarList
  loc_0047C82C: add esp, 00000014h
  loc_0047C82F: mov var_4, 00000020h
  loc_0047C836: mov edx, [004DC094h]
  loc_0047C83C: push edx
  loc_0047C83D: push 00419574h ; "Fl_HabilitarPreVenda = "
  loc_0047C842: call [00401084h] ; __vbaStrCat
  loc_0047C848: mov edx, eax
  loc_0047C84A: lea ecx, var_24
  loc_0047C84D: call [00401358h] ; __vbaStrMove
  loc_0047C853: push eax
  loc_0047C854: push 00000000h
  loc_0047C856: push 0000002Fh
  loc_0047C858: mov eax, arg_8
  loc_0047C85B: mov ecx, [eax]
  loc_0047C85D: mov edx, arg_8
  loc_0047C860: push edx
  loc_0047C861: call [ecx+00000380h]
  loc_0047C867: push eax
  loc_0047C868: lea eax, var_34
  loc_0047C86B: push eax
  loc_0047C86C: call [004010FCh] ; __vbaObjSet
  loc_0047C872: push eax
  loc_0047C873: lea ecx, var_4C
  loc_0047C876: push ecx
  loc_0047C877: call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C87D: add esp, 00000010h
  loc_0047C880: push eax
  loc_0047C881: call [004012E8h] ; __vbaI4Var
  loc_0047C887: push eax
  loc_0047C888: call [00401024h] ; __vbaStrI4
  loc_0047C88E: mov edx, eax
  loc_0047C890: lea ecx, var_28
  loc_0047C893: call [00401358h] ; __vbaStrMove
  loc_0047C899: push eax
  loc_0047C89A: call [00401084h] ; __vbaStrCat
  loc_0047C8A0: mov edx, eax
  loc_0047C8A2: lea ecx, var_2C
  loc_0047C8A5: call [00401358h] ; __vbaStrMove
  loc_0047C8AB: push eax
  loc_0047C8AC: push 004193D8h ; ", "
  loc_0047C8B1: call [00401084h] ; __vbaStrCat
  loc_0047C8B7: mov edx, eax
  loc_0047C8B9: mov ecx, 004DC094h
  loc_0047C8BE: call [00401358h] ; __vbaStrMove
  loc_0047C8C4: lea edx, var_2C
  loc_0047C8C7: push edx
  loc_0047C8C8: lea eax, var_28
  loc_0047C8CB: push eax
  loc_0047C8CC: lea ecx, var_24
  loc_0047C8CF: push ecx
  loc_0047C8D0: push 00000003h
  loc_0047C8D2: call [004012C8h] ; __vbaFreeStrList
  loc_0047C8D8: add esp, 00000010h
  loc_0047C8DB: lea ecx, var_34
  loc_0047C8DE: call [004013ACh] ; __vbaFreeObj
  loc_0047C8E4: lea ecx, var_4C
  loc_0047C8E7: call [00401034h] ; __vbaFreeVar
  loc_0047C8ED: mov var_4, 00000022h
  loc_0047C8F4: push 00000000h
  loc_0047C8F6: push 00000000h
  loc_0047C8F8: mov edx, arg_8
  loc_0047C8FB: mov eax, [edx]
  loc_0047C8FD: mov ecx, arg_8
  loc_0047C900: push ecx
  loc_0047C901: call [eax+00000388h]
  loc_0047C907: push eax
  loc_0047C908: lea edx, var_34
  loc_0047C90B: push edx
  loc_0047C90C: call [004010FCh] ; __vbaObjSet
  loc_0047C912: push eax
  loc_0047C913: lea eax, var_4C
  loc_0047C916: push eax
  loc_0047C917: call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C91D: add esp, 00000010h
  loc_0047C920: push eax
  loc_0047C921: call [004011A0h] ; rtcIsNull
  loc_0047C927: mov var_14C, ax
  loc_0047C92E: lea ecx, var_34
  loc_0047C931: call [004013ACh] ; __vbaFreeObj
  loc_0047C937: lea ecx, var_4C
  loc_0047C93A: call [00401034h] ; __vbaFreeVar
  loc_0047C940: movsx ecx, var_14C
  loc_0047C947: test ecx, ecx
  loc_0047C949: jz 0047C976h
  loc_0047C94B: mov var_4, 00000024h
  loc_0047C952: mov edx, [004DC094h]
  loc_0047C958: push edx
  loc_0047C959: push 004195A8h ; "Dt_ProxTurno = Null "
  loc_0047C95E: call [00401084h] ; __vbaStrCat
  loc_0047C964: mov edx, eax
  loc_0047C966: mov ecx, 004DC094h
  loc_0047C96B: call [00401358h] ; __vbaStrMove
  loc_0047C971: jmp 0047CB8Dh
  loc_0047C976: mov var_4, 00000028h
  loc_0047C97D: push 00000000h
  loc_0047C97F: push 00000000h
  loc_0047C981: mov eax, arg_8
  loc_0047C984: mov ecx, [eax]
  loc_0047C986: mov edx, arg_8
  loc_0047C989: push edx
  loc_0047C98A: call [ecx+00000388h]
  loc_0047C990: push eax
  loc_0047C991: lea eax, var_34
  loc_0047C994: push eax
  loc_0047C995: call [004010FCh] ; __vbaObjSet
  loc_0047C99B: push eax
  loc_0047C99C: lea ecx, var_4C
  loc_0047C99F: push ecx
  loc_0047C9A0: call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C9A6: add esp, 00000010h
  loc_0047C9A9: push 00000000h
  loc_0047C9AB: push 00000000h
  loc_0047C9AD: mov edx, arg_8
  loc_0047C9B0: mov eax, [edx]
  loc_0047C9B2: mov ecx, arg_8
  loc_0047C9B5: push ecx
  loc_0047C9B6: call [eax+00000384h]
  loc_0047C9BC: push eax
  loc_0047C9BD: lea edx, var_38
  loc_0047C9C0: push edx
  loc_0047C9C1: call [004010FCh] ; __vbaObjSet
  loc_0047C9C7: push eax
  loc_0047C9C8: lea eax, var_8C
  loc_0047C9CE: push eax
  loc_0047C9CF: call [004011D4h] ; __vbaLateIdCallLd
  loc_0047C9D5: add esp, 00000010h
  loc_0047C9D8: mov ecx, [004DC094h]
  loc_0047C9DE: push ecx
  loc_0047C9DF: push 004195D8h ; "Dt_ProxTurno = '"
  loc_0047C9E4: call [00401084h] ; __vbaStrCat
  loc_0047C9EA: mov var_D4, eax
  loc_0047C9F0: mov var_DC, 00000008h
  loc_0047C9FA: mov var_104, 00419600h ; "dd/mm/yyyy"
  loc_0047CA04: mov var_10C, 00000008h
  loc_0047CA0E: lea edx, var_10C
  loc_0047CA14: lea ecx, var_5C
  loc_0047CA17: call [0040130Ch] ; __vbaVarDup
  loc_0047CA1D: push 00000001h
  loc_0047CA1F: push 00000001h
  loc_0047CA21: lea edx, var_5C
  loc_0047CA24: push edx
  loc_0047CA25: lea eax, var_4C
  loc_0047CA28: push eax
  loc_0047CA29: lea ecx, var_6C
  loc_0047CA2C: push ecx
  loc_0047CA2D: call [00401094h] ; rtcVarFromFormatVar
  loc_0047CA33: mov var_114, 0041961Ch
  loc_0047CA3D: mov var_11C, 00000008h
  loc_0047CA47: mov var_124, 00419624h ; "hh:mm:ss"
  loc_0047CA51: mov var_12C, 00000008h
  loc_0047CA5B: lea edx, var_12C
  loc_0047CA61: lea ecx, var_9C
  loc_0047CA67: call [0040130Ch] ; __vbaVarDup
  loc_0047CA6D: push 00000001h
  loc_0047CA6F: push 00000001h
  loc_0047CA71: lea edx, var_9C
  loc_0047CA77: push edx
  loc_0047CA78: lea eax, var_8C
  loc_0047CA7E: push eax
  loc_0047CA7F: lea ecx, var_AC
  loc_0047CA85: push ecx
  loc_0047CA86: call [00401094h] ; rtcVarFromFormatVar
  loc_0047CA8C: lea edx, var_6C
  loc_0047CA8F: push edx
  loc_0047CA90: lea eax, var_11C
  loc_0047CA96: push eax
  loc_0047CA97: lea ecx, var_7C
  loc_0047CA9A: push ecx
  loc_0047CA9B: call [0040126Ch] ; __vbaVarCat
  loc_0047CAA1: push eax
  loc_0047CAA2: lea edx, var_AC
  loc_0047CAA8: push edx
  loc_0047CAA9: lea eax, var_BC
  loc_0047CAAF: push eax
  loc_0047CAB0: call [0040126Ch] ; __vbaVarCat
  loc_0047CAB6: push eax
  loc_0047CAB7: call [00401278h] ; __vbaDateVar
  loc_0047CABD: sub esp, 00000008h
  loc_0047CAC0: fstp real8 ptr [esp]
  loc_0047CAC3: lea ecx, var_CC
  loc_0047CAC9: push ecx
  loc_0047CACA: call 004833F0h
  loc_0047CACF: mov var_134, 0041963Ch ; "' "
  loc_0047CAD9: mov var_13C, 00000008h
  loc_0047CAE3: lea edx, var_DC
  loc_0047CAE9: push edx
  loc_0047CAEA: lea eax, var_CC
  loc_0047CAF0: push eax
  loc_0047CAF1: lea ecx, var_EC
  loc_0047CAF7: push ecx
  loc_0047CAF8: call [0040126Ch] ; __vbaVarCat
  loc_0047CAFE: push eax
  loc_0047CAFF: lea edx, var_13C
  loc_0047CB05: push edx
  loc_0047CB06: lea eax, var_FC
  loc_0047CB0C: push eax
  loc_0047CB0D: call [0040126Ch] ; __vbaVarCat
  loc_0047CB13: push eax
  loc_0047CB14: call [00401040h] ; __vbaStrVarMove
  loc_0047CB1A: mov edx, eax
  loc_0047CB1C: mov ecx, 004DC094h
  loc_0047CB21: call [00401358h] ; __vbaStrMove
  loc_0047CB27: lea ecx, var_38
  loc_0047CB2A: push ecx
  loc_0047CB2B: lea edx, var_34
  loc_0047CB2E: push edx
  loc_0047CB2F: push 00000002h
  loc_0047CB31: call [00401058h] ; __vbaFreeObjList
  loc_0047CB37: add esp, 0000000Ch
  loc_0047CB3A: lea eax, var_FC
  loc_0047CB40: push eax
  loc_0047CB41: lea ecx, var_EC
  loc_0047CB47: push ecx
  loc_0047CB48: lea edx, var_CC
  loc_0047CB4E: push edx
  loc_0047CB4F: lea eax, var_DC
  loc_0047CB55: push eax
  loc_0047CB56: lea ecx, var_BC
  loc_0047CB5C: push ecx
  loc_0047CB5D: lea edx, var_AC
  loc_0047CB63: push edx
  loc_0047CB64: lea eax, var_7C
  loc_0047CB67: push eax
  loc_0047CB68: lea ecx, var_9C
  loc_0047CB6E: push ecx
  loc_0047CB6F: lea edx, var_8C
  loc_0047CB75: push edx
  loc_0047CB76: lea eax, var_6C
  loc_0047CB79: push eax
  loc_0047CB7A: lea ecx, var_5C
  loc_0047CB7D: push ecx
  loc_0047CB7E: lea edx, var_4C
  loc_0047CB81: push edx
  loc_0047CB82: push 0000000Ch
  loc_0047CB84: call [0040104Ch] ; __vbaFreeVarList
  loc_0047CB8A: add esp, 00000034h
  loc_0047CB8D: mov var_4, 0000002Ch
  loc_0047CB94: cmp [004DC0A8h], 00000000h
  loc_0047CB9B: jnz 0047CBB9h
  loc_0047CB9D: push 004DC0A8h
  loc_0047CBA2: push 00419654h
  loc_0047CBA7: call [0040129Ch] ; __vbaNew2
  loc_0047CBAD: mov var_174, 004DC0A8h
  loc_0047CBB7: jmp 0047CBC3h
  loc_0047CBB9: mov var_174, 004DC0A8h
  loc_0047CBC3: mov eax, var_174
  loc_0047CBC9: mov ecx, [eax]
  loc_0047CBCB: mov var_14C, ecx
  loc_0047CBD1: mov var_44, 80020004h
  loc_0047CBD8: mov var_4C, 0000000Ah
  loc_0047CBDF: lea ecx, var_4C
  loc_0047CBE2: call [00401310h] ; __vbaFreeVarg
  loc_0047CBE8: lea edx, var_34
  loc_0047CBEB: push edx
  loc_0047CBEC: push FFFFFFFFh
  loc_0047CBEE: lea eax, var_4C
  loc_0047CBF1: push eax
  loc_0047CBF2: mov ecx, [004DC094h]
  loc_0047CBF8: push ecx
  loc_0047CBF9: mov edx, var_14C
  loc_0047CBFF: mov eax, [edx]
  loc_0047CC01: mov ecx, var_14C
  loc_0047CC07: push ecx
  loc_0047CC08: call [eax+00000040h]
  loc_0047CC0B: fnclex
  loc_0047CC0D: mov var_150, eax
  loc_0047CC13: cmp var_150, 00000000h
  loc_0047CC1A: jge 0047CC3Fh
  loc_0047CC1C: push 00000040h
  loc_0047CC1E: push 00418F44h
  loc_0047CC23: mov edx, var_14C
  loc_0047CC29: push edx
  loc_0047CC2A: mov eax, var_150
  loc_0047CC30: push eax
  loc_0047CC31: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047CC37: mov var_178, eax
  loc_0047CC3D: jmp 0047CC49h
  loc_0047CC3F: mov var_178, 00000000h
  loc_0047CC49: lea ecx, var_34
  loc_0047CC4C: call [004013ACh] ; __vbaFreeObj
  loc_0047CC52: lea ecx, var_4C
  loc_0047CC55: call [00401034h] ; __vbaFreeVar
  loc_0047CC5B: mov var_4, 0000002Eh
  loc_0047CC62: call [00401270h] ; rtcBeep
  loc_0047CC68: mov var_4, 00000030h
  loc_0047CC6F: call [00401270h] ; rtcBeep
  loc_0047CC75: mov var_4, 00000032h
  loc_0047CC7C: mov var_74, 80020004h
  loc_0047CC83: mov var_7C, 0000000Ah
  loc_0047CC8A: mov var_64, 80020004h
  loc_0047CC91: mov var_6C, 0000000Ah
  loc_0047CC98: mov var_114, 004196ACh ; "CONFIGURAÇÃO DA RODADA"
  loc_0047CCA2: mov var_11C, 00000008h
  loc_0047CCAC: lea edx, var_11C
  loc_0047CCB2: lea ecx, var_5C
  loc_0047CCB5: call [0040130Ch] ; __vbaVarDup
  loc_0047CCBB: mov var_104, 00419674h ; "Configuração atualizada !"
  loc_0047CCC5: mov var_10C, 00000008h
  loc_0047CCCF: lea edx, var_10C
  loc_0047CCD5: lea ecx, var_4C
  loc_0047CCD8: call [0040130Ch] ; __vbaVarDup
  loc_0047CCDE: lea ecx, var_7C
  loc_0047CCE1: push ecx
  loc_0047CCE2: lea edx, var_6C
  loc_0047CCE5: push edx
  loc_0047CCE6: lea eax, var_5C
  loc_0047CCE9: push eax
  loc_0047CCEA: push 00000040h
  loc_0047CCEC: lea ecx, var_4C
  loc_0047CCEF: push ecx
  loc_0047CCF0: call [004010F4h] ; rtcMsgBox
  loc_0047CCF6: lea edx, var_7C
  loc_0047CCF9: push edx
  loc_0047CCFA: lea eax, var_6C
  loc_0047CCFD: push eax
  loc_0047CCFE: lea ecx, var_5C
  loc_0047CD01: push ecx
  loc_0047CD02: lea edx, var_4C
  loc_0047CD05: push edx
  loc_0047CD06: push 00000004h
  loc_0047CD08: call [0040104Ch] ; __vbaFreeVarList
  loc_0047CD0E: add esp, 00000014h
  loc_0047CD11: mov var_4, 00000034h
  loc_0047CD18: cmp [004DC0FCh], 00000000h
  loc_0047CD1F: jnz 0047CD3Dh
  loc_0047CD21: push 004DC0FCh
  loc_0047CD26: push 004151B0h
  loc_0047CD2B: call [0040129Ch] ; __vbaNew2
  loc_0047CD31: mov var_17C, 004DC0FCh
  loc_0047CD3B: jmp 0047CD47h
  loc_0047CD3D: mov var_17C, 004DC0FCh
  loc_0047CD47: mov eax, var_17C
  loc_0047CD4D: mov ecx, [eax]
  loc_0047CD4F: mov var_14C, ecx
  loc_0047CD55: lea edx, var_140
  loc_0047CD5B: push edx
  loc_0047CD5C: mov eax, var_14C
  loc_0047CD62: mov ecx, [eax]
  loc_0047CD64: mov edx, var_14C
  loc_0047CD6A: push edx
  loc_0047CD6B: call [ecx+00000700h]
  loc_0047CD71: fnclex
  loc_0047CD73: mov var_150, eax
  loc_0047CD79: cmp var_150, 00000000h
  loc_0047CD80: jge 0047CDA8h
  loc_0047CD82: push 00000700h
  loc_0047CD87: push 0041970Ch
  loc_0047CD8C: mov eax, var_14C
  loc_0047CD92: push eax
  loc_0047CD93: mov ecx, var_150
  loc_0047CD99: push ecx
  loc_0047CD9A: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047CDA0: mov var_180, eax
  loc_0047CDA6: jmp 0047CDB2h
  loc_0047CDA8: mov var_180, 00000000h
  loc_0047CDB2: cmp [004DC0FCh], 00000000h
  loc_0047CDB9: jnz 0047CDD7h
  loc_0047CDBB: push 004DC0FCh
  loc_0047CDC0: push 004151B0h
  loc_0047CDC5: call [0040129Ch] ; __vbaNew2
  loc_0047CDCB: mov var_184, 004DC0FCh
  loc_0047CDD5: jmp 0047CDE1h
  loc_0047CDD7: mov var_184, 004DC0FCh
  loc_0047CDE1: mov edx, var_184
  loc_0047CDE7: mov eax, [edx]
  loc_0047CDE9: mov var_154, eax
  loc_0047CDEF: lea ecx, var_144
  loc_0047CDF5: push ecx
  loc_0047CDF6: mov edx, var_154
  loc_0047CDFC: mov eax, [edx]
  loc_0047CDFE: mov ecx, var_154
  loc_0047CE04: push ecx
  loc_0047CE05: call [eax+00000708h]
  loc_0047CE0B: fnclex
  loc_0047CE0D: mov var_158, eax
  loc_0047CE13: cmp var_158, 00000000h
  loc_0047CE1A: jge 0047CE42h
  loc_0047CE1C: push 00000708h
  loc_0047CE21: push 0041970Ch
  loc_0047CE26: mov edx, var_154
  loc_0047CE2C: push edx
  loc_0047CE2D: mov eax, var_158
  loc_0047CE33: push eax
  loc_0047CE34: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047CE3A: mov var_188, eax
  loc_0047CE40: jmp 0047CE4Ch
  loc_0047CE42: mov var_188, 00000000h
  loc_0047CE4C: movsx ecx, var_140
  loc_0047CE53: neg ecx
  loc_0047CE55: sbb ecx, ecx
  loc_0047CE57: inc ecx
  loc_0047CE58: movsx edx, var_144
  loc_0047CE5F: neg edx
  loc_0047CE61: sbb edx, edx
  loc_0047CE63: neg edx
  loc_0047CE65: or ecx, edx
  loc_0047CE67: test ecx, ecx
  loc_0047CE69: jnz 0047CFC8h
  loc_0047CE6F: mov var_4, 00000036h
  loc_0047CE76: mov var_74, 80020004h
  loc_0047CE7D: mov var_7C, 0000000Ah
  loc_0047CE84: mov var_64, 80020004h
  loc_0047CE8B: mov var_6C, 0000000Ah
  loc_0047CE92: mov var_114, 00419C08h ; "Alterar Configuração da Rodada"
  loc_0047CE9C: mov var_11C, 00000008h
  loc_0047CEA6: lea edx, var_11C
  loc_0047CEAC: lea ecx, var_5C
  loc_0047CEAF: call [0040130Ch] ; __vbaVarDup
  loc_0047CEB5: mov var_104, 00419B98h ; "Alterar Configuração para a Rodada que está em Venda"
  loc_0047CEBF: mov var_10C, 00000008h
  loc_0047CEC9: lea edx, var_10C
  loc_0047CECF: lea ecx, var_4C
  loc_0047CED2: call [0040130Ch] ; __vbaVarDup
  loc_0047CED8: lea eax, var_7C
  loc_0047CEDB: push eax
  loc_0047CEDC: lea ecx, var_6C
  loc_0047CEDF: push ecx
  loc_0047CEE0: lea edx, var_5C
  loc_0047CEE3: push edx
  loc_0047CEE4: push 00000124h
  loc_0047CEE9: lea eax, var_4C
  loc_0047CEEC: push eax
  loc_0047CEED: call [004010F4h] ; rtcMsgBox
  loc_0047CEF3: xor ecx, ecx
  loc_0047CEF5: cmp eax, 00000006h
  loc_0047CEF8: setz cl
  loc_0047CEFB: neg ecx
  loc_0047CEFD: mov var_14C, cx
  loc_0047CF04: lea edx, var_7C
  loc_0047CF07: push edx
  loc_0047CF08: lea eax, var_6C
  loc_0047CF0B: push eax
  loc_0047CF0C: lea ecx, var_5C
  loc_0047CF0F: push ecx
  loc_0047CF10: lea edx, var_4C
  loc_0047CF13: push edx
  loc_0047CF14: push 00000004h
  loc_0047CF16: call [0040104Ch] ; __vbaFreeVarList
  loc_0047CF1C: add esp, 00000014h
  loc_0047CF1F: movsx eax, var_14C
  loc_0047CF26: test eax, eax
  loc_0047CF28: jz 0047CFC8h
  loc_0047CF2E: mov var_4, 00000038h
  loc_0047CF35: cmp [004DC0FCh], 00000000h
  loc_0047CF3C: jnz 0047CF5Ah
  loc_0047CF3E: push 004DC0FCh
  loc_0047CF43: push 004151B0h
  loc_0047CF48: call [0040129Ch] ; __vbaNew2
  loc_0047CF4E: mov var_18C, 004DC0FCh
  loc_0047CF58: jmp 0047CF64h
  loc_0047CF5A: mov var_18C, 004DC0FCh
  loc_0047CF64: mov ecx, var_18C
  loc_0047CF6A: mov edx, [ecx]
  loc_0047CF6C: mov var_14C, edx
  loc_0047CF72: mov eax, var_14C
  loc_0047CF78: mov ecx, [eax]
  loc_0047CF7A: mov edx, var_14C
  loc_0047CF80: push edx
  loc_0047CF81: call [ecx+00000714h]
  loc_0047CF87: fnclex
  loc_0047CF89: mov var_150, eax
  loc_0047CF8F: cmp var_150, 00000000h
  loc_0047CF96: jge 0047CFBEh
  loc_0047CF98: push 00000714h
  loc_0047CF9D: push 0041970Ch
  loc_0047CFA2: mov eax, var_14C
  loc_0047CFA8: push eax
  loc_0047CFA9: mov ecx, var_150
  loc_0047CFAF: push ecx
  loc_0047CFB0: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047CFB6: mov var_190, eax
  loc_0047CFBC: jmp 0047CFC8h
  loc_0047CFBE: mov var_190, 00000000h
  loc_0047CFC8: mov var_4, 0000003Eh
  loc_0047CFCF: mov var_140, FFFFFFh
  loc_0047CFD8: lea edx, var_140
  loc_0047CFDE: push edx
  loc_0047CFDF: mov eax, arg_8
  loc_0047CFE2: mov ecx, [eax]
  loc_0047CFE4: mov edx, arg_8
  loc_0047CFE7: push edx
  loc_0047CFE8: call [ecx+00000708h]
  loc_0047CFEE: mov var_4, 00000040h
  loc_0047CFF5: mov var_104, FFFFFFFFh
  loc_0047CFFF: mov var_10C, 0000000Bh
  loc_0047D009: mov eax, 00000010h
  loc_0047D00E: call 0040C690h ; __vbaChkstk
  loc_0047D013: mov eax, esp
  loc_0047D015: mov ecx, var_10C
  loc_0047D01B: mov [eax], ecx
  loc_0047D01D: mov edx, var_108
  loc_0047D023: mov [eax+00000004h], edx
  loc_0047D026: mov ecx, var_104
  loc_0047D02C: mov [eax+00000008h], ecx
  loc_0047D02F: mov edx, var_100
  loc_0047D035: mov [eax+0000000Ch], edx
  loc_0047D038: push 8001000Dh
  loc_0047D03D: mov eax, arg_8
  loc_0047D040: mov ecx, [eax]
  loc_0047D042: mov edx, arg_8
  loc_0047D045: push edx
  loc_0047D046: call [ecx+0000036Ch]
  loc_0047D04C: push eax
  loc_0047D04D: lea eax, var_34
  loc_0047D050: push eax
  loc_0047D051: call [004010FCh] ; __vbaObjSet
  loc_0047D057: push eax
  loc_0047D058: call [0040137Ch] ; __vbaLateIdSt
  loc_0047D05E: lea ecx, var_34
  loc_0047D061: call [004013ACh] ; __vbaFreeObj
  loc_0047D067: mov var_4, 00000042h
  loc_0047D06E: mov var_104, FFFFFFFFh
  loc_0047D078: mov var_10C, 0000000Bh
  loc_0047D082: mov eax, 00000010h
  loc_0047D087: call 0040C690h ; __vbaChkstk
  loc_0047D08C: mov ecx, esp
  loc_0047D08E: mov edx, var_10C
  loc_0047D094: mov [ecx], edx
  loc_0047D096: mov eax, var_108
  loc_0047D09C: mov [ecx+00000004h], eax
  loc_0047D09F: mov edx, var_104
  loc_0047D0A5: mov [ecx+00000008h], edx
  loc_0047D0A8: mov eax, var_100
  loc_0047D0AE: mov [ecx+0000000Ch], eax
  loc_0047D0B1: push 8001000Dh
  loc_0047D0B6: mov ecx, arg_8
  loc_0047D0B9: mov edx, [ecx]
  loc_0047D0BB: mov eax, arg_8
  loc_0047D0BE: push eax
  loc_0047D0BF: call [edx+00000368h]
  loc_0047D0C5: push eax
  loc_0047D0C6: lea ecx, var_34
  loc_0047D0C9: push ecx
  loc_0047D0CA: call [004010FCh] ; __vbaObjSet
  loc_0047D0D0: push eax
  loc_0047D0D1: call [0040137Ch] ; __vbaLateIdSt
  loc_0047D0D7: lea ecx, var_34
  loc_0047D0DA: call [004013ACh] ; __vbaFreeObj
  loc_0047D0E0: mov var_4, 00000044h
  loc_0047D0E7: push 00000000h
  loc_0047D0E9: push 80011000h
  loc_0047D0EE: mov edx, arg_8
  loc_0047D0F1: mov eax, [edx]
  loc_0047D0F3: mov ecx, arg_8
  loc_0047D0F6: push ecx
  loc_0047D0F7: call [eax+00000368h]
  loc_0047D0FD: push eax
  loc_0047D0FE: lea edx, var_34
  loc_0047D101: push edx
  loc_0047D102: call [004010FCh] ; __vbaObjSet
  loc_0047D108: push eax
  loc_0047D109: call [00401044h] ; __vbaLateIdCall
  loc_0047D10F: add esp, 0000000Ch
  loc_0047D112: lea ecx, var_34
  loc_0047D115: call [004013ACh] ; __vbaFreeObj
  loc_0047D11B: jmp 0047D31Dh
  loc_0047D120: mov var_4, 00000047h
  loc_0047D127: mov edx, 00419348h ; "cmdAtualizar_Click"
  loc_0047D12C: lea ecx, var_28
  loc_0047D12F: call [004012B8h] ; __vbaStrCopy
  loc_0047D135: mov edx, 004183F8h ; "frmConfigGeralRodada"
  loc_0047D13A: lea ecx, var_24
  loc_0047D13D: call [004012B8h] ; __vbaStrCopy
  loc_0047D143: lea eax, var_28
  loc_0047D146: push eax
  loc_0047D147: lea ecx, var_24
  loc_0047D14A: push ecx
  loc_0047D14B: call 004D89D0h
  loc_0047D150: mov var_15C, eax
  loc_0047D156: lea edx, var_28
  loc_0047D159: push edx
  loc_0047D15A: lea eax, var_24
  loc_0047D15D: push eax
  loc_0047D15E: push 00000002h
  loc_0047D160: call [004012C8h] ; __vbaFreeStrList
  loc_0047D166: add esp, 0000000Ch
  loc_0047D169: mov ecx, var_15C
  loc_0047D16F: mov var_194, ecx
  loc_0047D175: cmp var_194, 00000003h
  loc_0047D17C: jz 0047D1A2h
  loc_0047D17E: cmp var_194, 00000004h
  loc_0047D185: jz 0047D2FDh
  loc_0047D18B: cmp var_194, 00000005h
  loc_0047D192: jz 0047D30Eh
  loc_0047D198: jmp 0047D31Dh
  loc_0047D19D: jmp 0047D31Dh
  loc_0047D1A2: mov var_4, 00000049h
  loc_0047D1A9: call [004012DCh] ; rtcErrObj
  loc_0047D1AF: push eax
  loc_0047D1B0: lea edx, var_38
  loc_0047D1B3: push edx
  loc_0047D1B4: call [004010FCh] ; __vbaObjSet
  loc_0047D1BA: mov var_154, eax
  loc_0047D1C0: mov var_74, 80020004h
  loc_0047D1C7: mov var_7C, 0000000Ah
  loc_0047D1CE: mov var_64, 80020004h
  loc_0047D1D5: mov var_6C, 0000000Ah
  loc_0047D1DC: mov var_54, 80020004h
  loc_0047D1E3: mov var_5C, 0000000Ah
  loc_0047D1EA: mov var_44, 80020004h
  loc_0047D1F1: mov var_4C, 0000000Ah
  loc_0047D1F8: call [004012DCh] ; rtcErrObj
  loc_0047D1FE: push eax
  loc_0047D1FF: lea eax, var_34
  loc_0047D202: push eax
  loc_0047D203: call [004010FCh] ; __vbaObjSet
  loc_0047D209: mov var_14C, eax
  loc_0047D20F: lea ecx, var_148
  loc_0047D215: push ecx
  loc_0047D216: mov edx, var_14C
  loc_0047D21C: mov eax, [edx]
  loc_0047D21E: mov ecx, var_14C
  loc_0047D224: push ecx
  loc_0047D225: call [eax+0000001Ch]
  loc_0047D228: fnclex
  loc_0047D22A: mov var_150, eax
  loc_0047D230: cmp var_150, 00000000h
  loc_0047D237: jge 0047D25Ch
  loc_0047D239: push 0000001Ch
  loc_0047D23B: push 004188D4h
  loc_0047D240: mov edx, var_14C
  loc_0047D246: push edx
  loc_0047D247: mov eax, var_150
  loc_0047D24D: push eax
  loc_0047D24E: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047D254: mov var_198, eax
  loc_0047D25A: jmp 0047D266h
  loc_0047D25C: mov var_198, 00000000h
  loc_0047D266: lea ecx, var_7C
  loc_0047D269: push ecx
  loc_0047D26A: lea edx, var_6C
  loc_0047D26D: push edx
  loc_0047D26E: lea eax, var_5C
  loc_0047D271: push eax
  loc_0047D272: lea ecx, var_4C
  loc_0047D275: push ecx
  loc_0047D276: mov edx, var_148
  loc_0047D27C: push edx
  loc_0047D27D: mov eax, var_154
  loc_0047D283: mov ecx, [eax]
  loc_0047D285: mov edx, var_154
  loc_0047D28B: push edx
  loc_0047D28C: call [ecx+00000044h]
  loc_0047D28F: fnclex
  loc_0047D291: mov var_158, eax
  loc_0047D297: cmp var_158, 00000000h
  loc_0047D29E: jge 0047D2C3h
  loc_0047D2A0: push 00000044h
  loc_0047D2A2: push 004188D4h
  loc_0047D2A7: mov eax, var_154
  loc_0047D2AD: push eax
  loc_0047D2AE: mov ecx, var_158
  loc_0047D2B4: push ecx
  loc_0047D2B5: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047D2BB: mov var_19C, eax
  loc_0047D2C1: jmp 0047D2CDh
  loc_0047D2C3: mov var_19C, 00000000h
  loc_0047D2CD: lea edx, var_38
  loc_0047D2D0: push edx
  loc_0047D2D1: lea eax, var_34
  loc_0047D2D4: push eax
  loc_0047D2D5: push 00000002h
  loc_0047D2D7: call [00401058h] ; __vbaFreeObjList
  loc_0047D2DD: add esp, 0000000Ch
  loc_0047D2E0: lea ecx, var_7C
  loc_0047D2E3: push ecx
  loc_0047D2E4: lea edx, var_6C
  loc_0047D2E7: push edx
  loc_0047D2E8: lea eax, var_5C
  loc_0047D2EB: push eax
  loc_0047D2EC: lea ecx, var_4C
  loc_0047D2EF: push ecx
  loc_0047D2F0: push 00000004h
  loc_0047D2F2: call [0040104Ch] ; __vbaFreeVarList
  loc_0047D2F8: add esp, 00000014h
  loc_0047D2FB: jmp 0047D31Dh
  loc_0047D2FD: mov var_4, 0000004Bh
  loc_0047D304: push FFFFFFFEh
  loc_0047D306: call [0040107Ch] ; __vbaResume
  loc_0047D30C: jmp 0047D31Dh
  loc_0047D30E: mov var_4, 0000004Dh
  loc_0047D315: push FFFFFFFFh
  loc_0047D317: call [0040107Ch] ; __vbaResume
  loc_0047D31D: call [004010E0h] ; __vbaExitProc
  loc_0047D323: fwait
  loc_0047D324: push 0047D3B5h
  loc_0047D329: jmp 0047D3B4h
  loc_0047D32E: lea edx, var_30
  loc_0047D331: push edx
  loc_0047D332: lea eax, var_2C
  loc_0047D335: push eax
  loc_0047D336: lea ecx, var_28
  loc_0047D339: push ecx
  loc_0047D33A: lea edx, var_24
  loc_0047D33D: push edx
  loc_0047D33E: push 00000004h
  loc_0047D340: call [004012C8h] ; __vbaFreeStrList
  loc_0047D346: add esp, 00000014h
  loc_0047D349: lea eax, var_3C
  loc_0047D34C: push eax
  loc_0047D34D: lea ecx, var_38
  loc_0047D350: push ecx
  loc_0047D351: lea edx, var_34
  loc_0047D354: push edx
  loc_0047D355: push 00000003h
  loc_0047D357: call [00401058h] ; __vbaFreeObjList
  loc_0047D35D: add esp, 00000010h
  loc_0047D360: lea eax, var_FC
  loc_0047D366: push eax
  loc_0047D367: lea ecx, var_EC
  loc_0047D36D: push ecx
  loc_0047D36E: lea edx, var_DC
  loc_0047D374: push edx
  loc_0047D375: lea eax, var_CC
  loc_0047D37B: push eax
  loc_0047D37C: lea ecx, var_BC
  loc_0047D382: push ecx
  loc_0047D383: lea edx, var_AC
  loc_0047D389: push edx
  loc_0047D38A: lea eax, var_9C
  loc_0047D390: push eax
  loc_0047D391: lea ecx, var_8C
  loc_0047D397: push ecx
  loc_0047D398: lea edx, var_7C
  loc_0047D39B: push edx
  loc_0047D39C: lea eax, var_6C
  loc_0047D39F: push eax
  loc_0047D3A0: lea ecx, var_5C
  loc_0047D3A3: push ecx
  loc_0047D3A4: lea edx, var_4C
  loc_0047D3A7: push edx
  loc_0047D3A8: push 0000000Ch
  loc_0047D3AA: call [0040104Ch] ; __vbaFreeVarList
  loc_0047D3B0: add esp, 00000034h
  loc_0047D3B3: ret
  loc_0047D3B4: ret
  loc_0047D3B5: mov eax, arg_8
  loc_0047D3B8: mov ecx, [eax]
  loc_0047D3BA: mov edx, arg_8
  loc_0047D3BD: push edx
  loc_0047D3BE: call [ecx+00000008h]
  loc_0047D3C1: mov eax, var_10
  loc_0047D3C4: mov ecx, var_20
  loc_0047D3C7: mov fs:[00000000h], ecx
  loc_0047D3CE: pop edi
  loc_0047D3CF: pop esi
  loc_0047D3D0: pop ebx
  loc_0047D3D1: mov esp, ebp
  loc_0047D3D3: pop ebp
  loc_0047D3D4: retn 0004h
End Sub

Private Sub cmdFechar_UnknownEvent_9 '47D3E0
  loc_0047D3E0: push ebp
  loc_0047D3E1: mov ebp, esp
  loc_0047D3E3: sub esp, 00000018h
  loc_0047D3E6: push 0040C696h ; __vbaExceptHandler
  loc_0047D3EB: mov eax, fs:[00000000h]
  loc_0047D3F1: push eax
  loc_0047D3F2: mov fs:[00000000h], esp
  loc_0047D3F9: mov eax, 000000D0h
  loc_0047D3FE: call 0040C690h ; __vbaChkstk
  loc_0047D403: push ebx
  loc_0047D404: push esi
  loc_0047D405: push edi
  loc_0047D406: mov var_18, esp
  loc_0047D409: mov var_14, 00401988h
  loc_0047D410: mov eax, arg_8
  loc_0047D413: and eax, 00000001h
  loc_0047D416: mov var_10, eax
  loc_0047D419: mov ecx, arg_8
  loc_0047D41C: and ecx, FFFFFFFEh
  loc_0047D41F: mov arg_8, ecx
  loc_0047D422: mov var_C, 00000000h
  loc_0047D429: mov edx, arg_8
  loc_0047D42C: mov eax, [edx]
  loc_0047D42E: mov ecx, arg_8
  loc_0047D431: push ecx
  loc_0047D432: call [eax+00000004h]
  loc_0047D435: mov var_4, 00000001h
  loc_0047D43C: mov var_4, 00000002h
  loc_0047D443: push 00000001h
  loc_0047D445: call [004010F8h] ; __vbaOnError
  loc_0047D44B: mov var_4, 00000004h
  loc_0047D452: cmp [004DCB20h], 00000000h
  loc_0047D459: jnz 0047D477h
  loc_0047D45B: push 004DCB20h
  loc_0047D460: push 00419C8Ch
  loc_0047D465: call [0040129Ch] ; __vbaNew2
  loc_0047D46B: mov var_E0, 004DCB20h
  loc_0047D475: jmp 0047D481h
  loc_0047D477: mov var_E0, 004DCB20h
  loc_0047D481: mov edx, var_E0
  loc_0047D487: mov eax, [edx]
  loc_0047D489: mov var_B8, eax
  loc_0047D48F: mov ecx, arg_8
  loc_0047D492: push ecx
  loc_0047D493: lea edx, var_2C
  loc_0047D496: push edx
  loc_0047D497: call [00401108h] ; __vbaObjSetAddref
  loc_0047D49D: push eax
  loc_0047D49E: mov eax, var_B8
  loc_0047D4A4: mov ecx, [eax]
  loc_0047D4A6: mov edx, var_B8
  loc_0047D4AC: push edx
  loc_0047D4AD: call [ecx+00000010h]
  loc_0047D4B0: fnclex
  loc_0047D4B2: mov var_BC, eax
  loc_0047D4B8: cmp var_BC, 00000000h
  loc_0047D4BF: jge 0047D4E4h
  loc_0047D4C1: push 00000010h
  loc_0047D4C3: push 00419C7Ch
  loc_0047D4C8: mov eax, var_B8
  loc_0047D4CE: push eax
  loc_0047D4CF: mov ecx, var_BC
  loc_0047D4D5: push ecx
  loc_0047D4D6: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047D4DC: mov var_E4, eax
  loc_0047D4E2: jmp 0047D4EEh
  loc_0047D4E4: mov var_E4, 00000000h
  loc_0047D4EE: lea ecx, var_2C
  loc_0047D4F1: call [004013ACh] ; __vbaFreeObj
  loc_0047D4F7: jmp 0047D6F9h
  loc_0047D4FC: mov var_4, 00000007h
  loc_0047D503: mov edx, 00419C4Ch ; "cmdFechar_Click"
  loc_0047D508: lea ecx, var_28
  loc_0047D50B: call [004012B8h] ; __vbaStrCopy
  loc_0047D511: mov edx, 004183F8h ; "frmConfigGeralRodada"
  loc_0047D516: lea ecx, var_24
  loc_0047D519: call [004012B8h] ; __vbaStrCopy
  loc_0047D51F: lea edx, var_28
  loc_0047D522: push edx
  loc_0047D523: lea eax, var_24
  loc_0047D526: push eax
  loc_0047D527: call 004D89D0h
  loc_0047D52C: mov var_C8, eax
  loc_0047D532: lea ecx, var_28
  loc_0047D535: push ecx
  loc_0047D536: lea edx, var_24
  loc_0047D539: push edx
  loc_0047D53A: push 00000002h
  loc_0047D53C: call [004012C8h] ; __vbaFreeStrList
  loc_0047D542: add esp, 0000000Ch
  loc_0047D545: mov eax, var_C8
  loc_0047D54B: mov var_E8, eax
  loc_0047D551: cmp var_E8, 00000003h
  loc_0047D558: jz 0047D57Eh
  loc_0047D55A: cmp var_E8, 00000004h
  loc_0047D561: jz 0047D6D9h
  loc_0047D567: cmp var_E8, 00000005h
  loc_0047D56E: jz 0047D6EAh
  loc_0047D574: jmp 0047D6F9h
  loc_0047D579: jmp 0047D6F9h
  loc_0047D57E: mov var_4, 00000009h
  loc_0047D585: call [004012DCh] ; rtcErrObj
  loc_0047D58B: push eax
  loc_0047D58C: lea ecx, var_30
  loc_0047D58F: push ecx
  loc_0047D590: call [004010FCh] ; __vbaObjSet
  loc_0047D596: mov var_C0, eax
  loc_0047D59C: mov var_68, 80020004h
  loc_0047D5A3: mov var_70, 0000000Ah
  loc_0047D5AA: mov var_58, 80020004h
  loc_0047D5B1: mov var_60, 0000000Ah
  loc_0047D5B8: mov var_48, 80020004h
  loc_0047D5BF: mov var_50, 0000000Ah
  loc_0047D5C6: mov var_38, 80020004h
  loc_0047D5CD: mov var_40, 0000000Ah
  loc_0047D5D4: call [004012DCh] ; rtcErrObj
  loc_0047D5DA: push eax
  loc_0047D5DB: lea edx, var_2C
  loc_0047D5DE: push edx
  loc_0047D5DF: call [004010FCh] ; __vbaObjSet
  loc_0047D5E5: mov var_B8, eax
  loc_0047D5EB: lea eax, var_B4
  loc_0047D5F1: push eax
  loc_0047D5F2: mov ecx, var_B8
  loc_0047D5F8: mov edx, [ecx]
  loc_0047D5FA: mov eax, var_B8
  loc_0047D600: push eax
  loc_0047D601: call [edx+0000001Ch]
  loc_0047D604: fnclex
  loc_0047D606: mov var_BC, eax
  loc_0047D60C: cmp var_BC, 00000000h
  loc_0047D613: jge 0047D638h
  loc_0047D615: push 0000001Ch
  loc_0047D617: push 004188D4h
  loc_0047D61C: mov ecx, var_B8
  loc_0047D622: push ecx
  loc_0047D623: mov edx, var_BC
  loc_0047D629: push edx
  loc_0047D62A: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047D630: mov var_EC, eax
  loc_0047D636: jmp 0047D642h
  loc_0047D638: mov var_EC, 00000000h
  loc_0047D642: lea eax, var_70
  loc_0047D645: push eax
  loc_0047D646: lea ecx, var_60
  loc_0047D649: push ecx
  loc_0047D64A: lea edx, var_50
  loc_0047D64D: push edx
  loc_0047D64E: lea eax, var_40
  loc_0047D651: push eax
  loc_0047D652: mov ecx, var_B4
  loc_0047D658: push ecx
  loc_0047D659: mov edx, var_C0
  loc_0047D65F: mov eax, [edx]
  loc_0047D661: mov ecx, var_C0
  loc_0047D667: push ecx
  loc_0047D668: call [eax+00000044h]
  loc_0047D66B: fnclex
  loc_0047D66D: mov var_C4, eax
  loc_0047D673: cmp var_C4, 00000000h
  loc_0047D67A: jge 0047D69Fh
  loc_0047D67C: push 00000044h
  loc_0047D67E: push 004188D4h
  loc_0047D683: mov edx, var_C0
  loc_0047D689: push edx
  loc_0047D68A: mov eax, var_C4
  loc_0047D690: push eax
  loc_0047D691: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047D697: mov var_F0, eax
  loc_0047D69D: jmp 0047D6A9h
  loc_0047D69F: mov var_F0, 00000000h
  loc_0047D6A9: lea ecx, var_30
  loc_0047D6AC: push ecx
  loc_0047D6AD: lea edx, var_2C
  loc_0047D6B0: push edx
  loc_0047D6B1: push 00000002h
  loc_0047D6B3: call [00401058h] ; __vbaFreeObjList
  loc_0047D6B9: add esp, 0000000Ch
  loc_0047D6BC: lea eax, var_70
  loc_0047D6BF: push eax
  loc_0047D6C0: lea ecx, var_60
  loc_0047D6C3: push ecx
  loc_0047D6C4: lea edx, var_50
  loc_0047D6C7: push edx
  loc_0047D6C8: lea eax, var_40
  loc_0047D6CB: push eax
  loc_0047D6CC: push 00000004h
  loc_0047D6CE: call [0040104Ch] ; __vbaFreeVarList
  loc_0047D6D4: add esp, 00000014h
  loc_0047D6D7: jmp 0047D6F9h
  loc_0047D6D9: mov var_4, 0000000Bh
  loc_0047D6E0: push FFFFFFFEh
  loc_0047D6E2: call [0040107Ch] ; __vbaResume
  loc_0047D6E8: jmp 0047D6F9h
  loc_0047D6EA: mov var_4, 0000000Dh
  loc_0047D6F1: push FFFFFFFFh
  loc_0047D6F3: call [0040107Ch] ; __vbaResume
  loc_0047D6F9: call [004010E0h] ; __vbaExitProc
  loc_0047D6FF: push 0047D749h
  loc_0047D704: jmp 0047D748h
  loc_0047D706: lea ecx, var_28
  loc_0047D709: push ecx
  loc_0047D70A: lea edx, var_24
  loc_0047D70D: push edx
  loc_0047D70E: push 00000002h
  loc_0047D710: call [004012C8h] ; __vbaFreeStrList
  loc_0047D716: add esp, 0000000Ch
  loc_0047D719: lea eax, var_30
  loc_0047D71C: push eax
  loc_0047D71D: lea ecx, var_2C
  loc_0047D720: push ecx
  loc_0047D721: push 00000002h
  loc_0047D723: call [00401058h] ; __vbaFreeObjList
  loc_0047D729: add esp, 0000000Ch
  loc_0047D72C: lea edx, var_70
  loc_0047D72F: push edx
  loc_0047D730: lea eax, var_60
  loc_0047D733: push eax
  loc_0047D734: lea ecx, var_50
  loc_0047D737: push ecx
  loc_0047D738: lea edx, var_40
  loc_0047D73B: push edx
  loc_0047D73C: push 00000004h
  loc_0047D73E: call [0040104Ch] ; __vbaFreeVarList
  loc_0047D744: add esp, 00000014h
  loc_0047D747: ret
  loc_0047D748: ret
  loc_0047D749: mov eax, arg_8
  loc_0047D74C: mov ecx, [eax]
  loc_0047D74E: mov edx, arg_8
  loc_0047D751: push edx
  loc_0047D752: call [ecx+00000008h]
  loc_0047D755: mov eax, var_10
  loc_0047D758: mov ecx, var_20
  loc_0047D75B: mov fs:[00000000h], ecx
  loc_0047D762: pop edi
  loc_0047D763: pop esi
  loc_0047D764: pop ebx
  loc_0047D765: mov esp, ebp
  loc_0047D767: pop ebp
  loc_0047D768: retn 0004h
End Sub

Private Sub txtVl_Cartela_UnknownEvent_11 '480CE0
  loc_00480CE0: push ebp
  loc_00480CE1: mov ebp, esp
  loc_00480CE3: sub esp, 00000018h
  loc_00480CE6: push 0040C696h ; __vbaExceptHandler
  loc_00480CEB: mov eax, fs:[00000000h]
  loc_00480CF1: push eax
  loc_00480CF2: mov fs:[00000000h], esp
  loc_00480CF9: mov eax, 000000C8h
  loc_00480CFE: call 0040C690h ; __vbaChkstk
  loc_00480D03: push ebx
  loc_00480D04: push esi
  loc_00480D05: push edi
  loc_00480D06: mov var_18, esp
  loc_00480D09: mov var_14, 00401F70h
  loc_00480D10: mov eax, arg_8
  loc_00480D13: and eax, 00000001h
  loc_00480D16: mov var_10, eax
  loc_00480D19: mov ecx, arg_8
  loc_00480D1C: and ecx, FFFFFFFEh
  loc_00480D1F: mov arg_8, ecx
  loc_00480D22: mov var_C, 00000000h
  loc_00480D29: mov edx, arg_8
  loc_00480D2C: mov eax, [edx]
  loc_00480D2E: mov ecx, arg_8
  loc_00480D31: push ecx
  loc_00480D32: call [eax+00000004h]
  loc_00480D35: mov var_4, 00000001h
  loc_00480D3C: mov var_4, 00000002h
  loc_00480D43: push 00000001h
  loc_00480D45: call [004010F8h] ; __vbaOnError
  loc_00480D4B: mov var_4, 00000004h
  loc_00480D52: push 004193D0h ; "."
  loc_00480D57: call [0040105Ch] ; rtcAnsiValueBstr
  loc_00480D5D: mov edx, arg_C
  loc_00480D60: cmp [edx], ax
  loc_00480D63: jnz 00480D7Dh
  loc_00480D65: mov var_4, 00000006h
  loc_00480D6C: push 004193C8h
  loc_00480D71: call [0040105Ch] ; rtcAnsiValueBstr
  loc_00480D77: mov ecx, arg_C
  loc_00480D7A: mov [ecx], ax
  loc_00480D7D: jmp 00480F7Fh
  loc_00480D82: mov var_4, 0000000Bh
  loc_00480D89: mov edx, 00419FE8h ; "txtVl_Cartela_KeyPress"
  loc_00480D8E: lea ecx, var_28
  loc_00480D91: call [004012B8h] ; __vbaStrCopy
  loc_00480D97: mov edx, 004183F8h ; "frmConfigGeralRodada"
  loc_00480D9C: lea ecx, var_24
  loc_00480D9F: call [004012B8h] ; __vbaStrCopy
  loc_00480DA5: lea edx, var_28
  loc_00480DA8: push edx
  loc_00480DA9: lea eax, var_24
  loc_00480DAC: push eax
  loc_00480DAD: call 004D89D0h
  loc_00480DB2: mov var_C8, eax
  loc_00480DB8: lea ecx, var_28
  loc_00480DBB: push ecx
  loc_00480DBC: lea edx, var_24
  loc_00480DBF: push edx
  loc_00480DC0: push 00000002h
  loc_00480DC2: call [004012C8h] ; __vbaFreeStrList
  loc_00480DC8: add esp, 0000000Ch
  loc_00480DCB: mov eax, var_C8
  loc_00480DD1: mov var_E0, eax
  loc_00480DD7: cmp var_E0, 00000003h
  loc_00480DDE: jz 00480E04h
  loc_00480DE0: cmp var_E0, 00000004h
  loc_00480DE7: jz 00480F5Fh
  loc_00480DED: cmp var_E0, 00000005h
  loc_00480DF4: jz 00480F70h
  loc_00480DFA: jmp 00480F7Fh
  loc_00480DFF: jmp 00480F7Fh
  loc_00480E04: mov var_4, 0000000Dh
  loc_00480E0B: call [004012DCh] ; rtcErrObj
  loc_00480E11: push eax
  loc_00480E12: lea ecx, var_30
  loc_00480E15: push ecx
  loc_00480E16: call [004010FCh] ; __vbaObjSet
  loc_00480E1C: mov var_C0, eax
  loc_00480E22: mov var_68, 80020004h
  loc_00480E29: mov var_70, 0000000Ah
  loc_00480E30: mov var_58, 80020004h
  loc_00480E37: mov var_60, 0000000Ah
  loc_00480E3E: mov var_48, 80020004h
  loc_00480E45: mov var_50, 0000000Ah
  loc_00480E4C: mov var_38, 80020004h
  loc_00480E53: mov var_40, 0000000Ah
  loc_00480E5A: call [004012DCh] ; rtcErrObj
  loc_00480E60: push eax
  loc_00480E61: lea edx, var_2C
  loc_00480E64: push edx
  loc_00480E65: call [004010FCh] ; __vbaObjSet
  loc_00480E6B: mov var_B8, eax
  loc_00480E71: lea eax, var_B4
  loc_00480E77: push eax
  loc_00480E78: mov ecx, var_B8
  loc_00480E7E: mov edx, [ecx]
  loc_00480E80: mov eax, var_B8
  loc_00480E86: push eax
  loc_00480E87: call [edx+0000001Ch]
  loc_00480E8A: fnclex
  loc_00480E8C: mov var_BC, eax
  loc_00480E92: cmp var_BC, 00000000h
  loc_00480E99: jge 00480EBEh
  loc_00480E9B: push 0000001Ch
  loc_00480E9D: push 004188D4h
  loc_00480EA2: mov ecx, var_B8
  loc_00480EA8: push ecx
  loc_00480EA9: mov edx, var_BC
  loc_00480EAF: push edx
  loc_00480EB0: call [004010A8h] ; __vbaHresultCheckObj
  loc_00480EB6: mov var_E4, eax
  loc_00480EBC: jmp 00480EC8h
  loc_00480EBE: mov var_E4, 00000000h
  loc_00480EC8: lea eax, var_70
  loc_00480ECB: push eax
  loc_00480ECC: lea ecx, var_60
  loc_00480ECF: push ecx
  loc_00480ED0: lea edx, var_50
  loc_00480ED3: push edx
  loc_00480ED4: lea eax, var_40
  loc_00480ED7: push eax
  loc_00480ED8: mov ecx, var_B4
  loc_00480EDE: push ecx
  loc_00480EDF: mov edx, var_C0
  loc_00480EE5: mov eax, [edx]
  loc_00480EE7: mov ecx, var_C0
  loc_00480EED: push ecx
  loc_00480EEE: call [eax+00000044h]
  loc_00480EF1: fnclex
  loc_00480EF3: mov var_C4, eax
  loc_00480EF9: cmp var_C4, 00000000h
  loc_00480F00: jge 00480F25h
  loc_00480F02: push 00000044h
  loc_00480F04: push 004188D4h
  loc_00480F09: mov edx, var_C0
  loc_00480F0F: push edx
  loc_00480F10: mov eax, var_C4
  loc_00480F16: push eax
  loc_00480F17: call [004010A8h] ; __vbaHresultCheckObj
  loc_00480F1D: mov var_E8, eax
  loc_00480F23: jmp 00480F2Fh
  loc_00480F25: mov var_E8, 00000000h
  loc_00480F2F: lea ecx, var_30
  loc_00480F32: push ecx
  loc_00480F33: lea edx, var_2C
  loc_00480F36: push edx
  loc_00480F37: push 00000002h
  loc_00480F39: call [00401058h] ; __vbaFreeObjList
  loc_00480F3F: add esp, 0000000Ch
  loc_00480F42: lea eax, var_70
  loc_00480F45: push eax
  loc_00480F46: lea ecx, var_60
  loc_00480F49: push ecx
  loc_00480F4A: lea edx, var_50
  loc_00480F4D: push edx
  loc_00480F4E: lea eax, var_40
  loc_00480F51: push eax
  loc_00480F52: push 00000004h
  loc_00480F54: call [0040104Ch] ; __vbaFreeVarList
  loc_00480F5A: add esp, 00000014h
  loc_00480F5D: jmp 00480F7Fh
  loc_00480F5F: mov var_4, 0000000Fh
  loc_00480F66: push FFFFFFFEh
  loc_00480F68: call [0040107Ch] ; __vbaResume
  loc_00480F6E: jmp 00480F7Fh
  loc_00480F70: mov var_4, 00000011h
  loc_00480F77: push FFFFFFFFh
  loc_00480F79: call [0040107Ch] ; __vbaResume
  loc_00480F7F: call [004010E0h] ; __vbaExitProc
  loc_00480F85: push 00480FCFh
  loc_00480F8A: jmp 00480FCEh
  loc_00480F8C: lea ecx, var_28
  loc_00480F8F: push ecx
  loc_00480F90: lea edx, var_24
  loc_00480F93: push edx
  loc_00480F94: push 00000002h
  loc_00480F96: call [004012C8h] ; __vbaFreeStrList
  loc_00480F9C: add esp, 0000000Ch
  loc_00480F9F: lea eax, var_30
  loc_00480FA2: push eax
  loc_00480FA3: lea ecx, var_2C
  loc_00480FA6: push ecx
  loc_00480FA7: push 00000002h
  loc_00480FA9: call [00401058h] ; __vbaFreeObjList
  loc_00480FAF: add esp, 0000000Ch
  loc_00480FB2: lea edx, var_70
  loc_00480FB5: push edx
  loc_00480FB6: lea eax, var_60
  loc_00480FB9: push eax
  loc_00480FBA: lea ecx, var_50
  loc_00480FBD: push ecx
  loc_00480FBE: lea edx, var_40
  loc_00480FC1: push edx
  loc_00480FC2: push 00000004h
  loc_00480FC4: call [0040104Ch] ; __vbaFreeVarList
  loc_00480FCA: add esp, 00000014h
  loc_00480FCD: ret
  loc_00480FCE: ret
  loc_00480FCF: mov eax, arg_8
  loc_00480FD2: mov ecx, [eax]
  loc_00480FD4: mov edx, arg_8
  loc_00480FD7: push edx
  loc_00480FD8: call [ecx+00000008h]
  loc_00480FDB: mov eax, var_10
  loc_00480FDE: mov ecx, var_20
  loc_00480FE1: mov fs:[00000000h], ecx
  loc_00480FE8: pop edi
  loc_00480FE9: pop esi
  loc_00480FEA: pop ebx
  loc_00480FEB: mov esp, ebp
  loc_00480FED: pop ebp
  loc_00480FEE: retn 0008h
End Sub

Private Sub txtVl_Bingo_UnknownEvent_11 '4809A0
  loc_004809A0: push ebp
  loc_004809A1: mov ebp, esp
  loc_004809A3: sub esp, 00000018h
  loc_004809A6: push 0040C696h ; __vbaExceptHandler
  loc_004809AB: mov eax, fs:[00000000h]
  loc_004809B1: push eax
  loc_004809B2: mov fs:[00000000h], esp
  loc_004809B9: mov eax, 000000CCh
  loc_004809BE: call 0040C690h ; __vbaChkstk
  loc_004809C3: push ebx
  loc_004809C4: push esi
  loc_004809C5: push edi
  loc_004809C6: mov var_18, esp
  loc_004809C9: mov var_14, 00401ED0h
  loc_004809D0: mov eax, arg_8
  loc_004809D3: and eax, 00000001h
  loc_004809D6: mov var_10, eax
  loc_004809D9: mov ecx, arg_8
  loc_004809DC: and ecx, FFFFFFFEh
  loc_004809DF: mov arg_8, ecx
  loc_004809E2: mov var_C, 00000000h
  loc_004809E9: mov edx, arg_8
  loc_004809EC: mov eax, [edx]
  loc_004809EE: mov ecx, arg_8
  loc_004809F1: push ecx
  loc_004809F2: call [eax+00000004h]
  loc_004809F5: mov var_4, 00000001h
  loc_004809FC: mov var_4, 00000002h
  loc_00480A03: push 00000001h
  loc_00480A05: call [004010F8h] ; __vbaOnError
  loc_00480A0B: mov var_4, 00000004h
  loc_00480A12: mov edx, arg_C
  loc_00480A15: push edx
  loc_00480A16: mov eax, arg_8
  loc_00480A19: mov ecx, [eax]
  loc_00480A1B: mov edx, arg_8
  loc_00480A1E: push edx
  loc_00480A1F: call [ecx+00000714h]
  loc_00480A25: mov var_B8, eax
  loc_00480A2B: cmp var_B8, 00000000h
  loc_00480A32: jge 00480A57h
  loc_00480A34: push 00000714h
  loc_00480A39: push 00418A04h ; "âym5µ‰@N¦A8Y|lÝÙ"
  loc_00480A3E: mov eax, arg_8
  loc_00480A41: push eax
  loc_00480A42: mov ecx, var_B8
  loc_00480A48: push ecx
  loc_00480A49: call [004010A8h] ; __vbaHresultCheckObj
  loc_00480A4F: mov var_E0, eax
  loc_00480A55: jmp 00480A61h
  loc_00480A57: mov var_E0, 00000000h
  loc_00480A61: jmp 00480C63h
  loc_00480A66: mov var_4, 00000007h
  loc_00480A6D: mov edx, 00419FB8h ; "txtVl_Bingo_KeyPress"
  loc_00480A72: lea ecx, var_28
  loc_00480A75: call [004012B8h] ; __vbaStrCopy
  loc_00480A7B: mov edx, 004183F8h ; "frmConfigGeralRodada"
  loc_00480A80: lea ecx, var_24
  loc_00480A83: call [004012B8h] ; __vbaStrCopy
  loc_00480A89: lea edx, var_28
  loc_00480A8C: push edx
  loc_00480A8D: lea eax, var_24
  loc_00480A90: push eax
  loc_00480A91: call 004D89D0h
  loc_00480A96: mov var_C8, eax
  loc_00480A9C: lea ecx, var_28
  loc_00480A9F: push ecx
  loc_00480AA0: lea edx, var_24
  loc_00480AA3: push edx
  loc_00480AA4: push 00000002h
  loc_00480AA6: call [004012C8h] ; __vbaFreeStrList
  loc_00480AAC: add esp, 0000000Ch
  loc_00480AAF: mov eax, var_C8
  loc_00480AB5: mov var_E4, eax
  loc_00480ABB: cmp var_E4, 00000003h
  loc_00480AC2: jz 00480AE8h
  loc_00480AC4: cmp var_E4, 00000004h
  loc_00480ACB: jz 00480C43h
  loc_00480AD1: cmp var_E4, 00000005h
  loc_00480AD8: jz 00480C54h
  loc_00480ADE: jmp 00480C63h
  loc_00480AE3: jmp 00480C63h
  loc_00480AE8: mov var_4, 00000009h
  loc_00480AEF: call [004012DCh] ; rtcErrObj
  loc_00480AF5: push eax
  loc_00480AF6: lea ecx, var_30
  loc_00480AF9: push ecx
  loc_00480AFA: call [004010FCh] ; __vbaObjSet
  loc_00480B00: mov var_C0, eax
  loc_00480B06: mov var_68, 80020004h
  loc_00480B0D: mov var_70, 0000000Ah
  loc_00480B14: mov var_58, 80020004h
  loc_00480B1B: mov var_60, 0000000Ah
  loc_00480B22: mov var_48, 80020004h
  loc_00480B29: mov var_50, 0000000Ah
  loc_00480B30: mov var_38, 80020004h
  loc_00480B37: mov var_40, 0000000Ah
  loc_00480B3E: call [004012DCh] ; rtcErrObj
  loc_00480B44: push eax
  loc_00480B45: lea edx, var_2C
  loc_00480B48: push edx
  loc_00480B49: call [004010FCh] ; __vbaObjSet
  loc_00480B4F: mov var_B8, eax
  loc_00480B55: lea eax, var_B4
  loc_00480B5B: push eax
  loc_00480B5C: mov ecx, var_B8
  loc_00480B62: mov edx, [ecx]
  loc_00480B64: mov eax, var_B8
  loc_00480B6A: push eax
  loc_00480B6B: call [edx+0000001Ch]
  loc_00480B6E: fnclex
  loc_00480B70: mov var_BC, eax
  loc_00480B76: cmp var_BC, 00000000h
  loc_00480B7D: jge 00480BA2h
  loc_00480B7F: push 0000001Ch
  loc_00480B81: push 004188D4h
  loc_00480B86: mov ecx, var_B8
  loc_00480B8C: push ecx
  loc_00480B8D: mov edx, var_BC
  loc_00480B93: push edx
  loc_00480B94: call [004010A8h] ; __vbaHresultCheckObj
  loc_00480B9A: mov var_E8, eax
  loc_00480BA0: jmp 00480BACh
  loc_00480BA2: mov var_E8, 00000000h
  loc_00480BAC: lea eax, var_70
  loc_00480BAF: push eax
  loc_00480BB0: lea ecx, var_60
  loc_00480BB3: push ecx
  loc_00480BB4: lea edx, var_50
  loc_00480BB7: push edx
  loc_00480BB8: lea eax, var_40
  loc_00480BBB: push eax
  loc_00480BBC: mov ecx, var_B4
  loc_00480BC2: push ecx
  loc_00480BC3: mov edx, var_C0
  loc_00480BC9: mov eax, [edx]
  loc_00480BCB: mov ecx, var_C0
  loc_00480BD1: push ecx
  loc_00480BD2: call [eax+00000044h]
  loc_00480BD5: fnclex
  loc_00480BD7: mov var_C4, eax
  loc_00480BDD: cmp var_C4, 00000000h
  loc_00480BE4: jge 00480C09h
  loc_00480BE6: push 00000044h
  loc_00480BE8: push 004188D4h
  loc_00480BED: mov edx, var_C0
  loc_00480BF3: push edx
  loc_00480BF4: mov eax, var_C4
  loc_00480BFA: push eax
  loc_00480BFB: call [004010A8h] ; __vbaHresultCheckObj
  loc_00480C01: mov var_EC, eax
  loc_00480C07: jmp 00480C13h
  loc_00480C09: mov var_EC, 00000000h
  loc_00480C13: lea ecx, var_30
  loc_00480C16: push ecx
  loc_00480C17: lea edx, var_2C
  loc_00480C1A: push edx
  loc_00480C1B: push 00000002h
  loc_00480C1D: call [00401058h] ; __vbaFreeObjList
  loc_00480C23: add esp, 0000000Ch
  loc_00480C26: lea eax, var_70
  loc_00480C29: push eax
  loc_00480C2A: lea ecx, var_60
  loc_00480C2D: push ecx
  loc_00480C2E: lea edx, var_50
  loc_00480C31: push edx
  loc_00480C32: lea eax, var_40
  loc_00480C35: push eax
  loc_00480C36: push 00000004h
  loc_00480C38: call [0040104Ch] ; __vbaFreeVarList
  loc_00480C3E: add esp, 00000014h
  loc_00480C41: jmp 00480C63h
  loc_00480C43: mov var_4, 0000000Bh
  loc_00480C4A: push FFFFFFFEh
  loc_00480C4C: call [0040107Ch] ; __vbaResume
  loc_00480C52: jmp 00480C63h
  loc_00480C54: mov var_4, 0000000Dh
  loc_00480C5B: push FFFFFFFFh
  loc_00480C5D: call [0040107Ch] ; __vbaResume
  loc_00480C63: call [004010E0h] ; __vbaExitProc
  loc_00480C69: push 00480CB3h
  loc_00480C6E: jmp 00480CB2h
  loc_00480C70: lea ecx, var_28
  loc_00480C73: push ecx
  loc_00480C74: lea edx, var_24
  loc_00480C77: push edx
  loc_00480C78: push 00000002h
  loc_00480C7A: call [004012C8h] ; __vbaFreeStrList
  loc_00480C80: add esp, 0000000Ch
  loc_00480C83: lea eax, var_30
  loc_00480C86: push eax
  loc_00480C87: lea ecx, var_2C
  loc_00480C8A: push ecx
  loc_00480C8B: push 00000002h
  loc_00480C8D: call [00401058h] ; __vbaFreeObjList
  loc_00480C93: add esp, 0000000Ch
  loc_00480C96: lea edx, var_70
  loc_00480C99: push edx
  loc_00480C9A: lea eax, var_60
  loc_00480C9D: push eax
  loc_00480C9E: lea ecx, var_50
  loc_00480CA1: push ecx
  loc_00480CA2: lea edx, var_40
  loc_00480CA5: push edx
  loc_00480CA6: push 00000004h
  loc_00480CA8: call [0040104Ch] ; __vbaFreeVarList
  loc_00480CAE: add esp, 00000014h
  loc_00480CB1: ret
  loc_00480CB2: ret
  loc_00480CB3: mov eax, arg_8
  loc_00480CB6: mov ecx, [eax]
  loc_00480CB8: mov edx, arg_8
  loc_00480CBB: push edx
  loc_00480CBC: call [ecx+00000008h]
  loc_00480CBF: mov eax, var_10
  loc_00480CC2: mov ecx, var_20
  loc_00480CC5: mov fs:[00000000h], ecx
  loc_00480CCC: pop edi
  loc_00480CCD: pop esi
  loc_00480CCE: pop ebx
  loc_00480CCF: mov esp, ebp
  loc_00480CD1: pop ebp
  loc_00480CD2: retn 0008h
End Sub

Private Sub txtVl_Acumulado_UnknownEvent_11 '480660
  loc_00480660: push ebp
  loc_00480661: mov ebp, esp
  loc_00480663: sub esp, 00000018h
  loc_00480666: push 0040C696h ; __vbaExceptHandler
  loc_0048066B: mov eax, fs:[00000000h]
  loc_00480671: push eax
  loc_00480672: mov fs:[00000000h], esp
  loc_00480679: mov eax, 000000CCh
  loc_0048067E: call 0040C690h ; __vbaChkstk
  loc_00480683: push ebx
  loc_00480684: push esi
  loc_00480685: push edi
  loc_00480686: mov var_18, esp
  loc_00480689: mov var_14, 00401E30h
  loc_00480690: mov eax, arg_8
  loc_00480693: and eax, 00000001h
  loc_00480696: mov var_10, eax
  loc_00480699: mov ecx, arg_8
  loc_0048069C: and ecx, FFFFFFFEh
  loc_0048069F: mov arg_8, ecx
  loc_004806A2: mov var_C, 00000000h
  loc_004806A9: mov edx, arg_8
  loc_004806AC: mov eax, [edx]
  loc_004806AE: mov ecx, arg_8
  loc_004806B1: push ecx
  loc_004806B2: call [eax+00000004h]
  loc_004806B5: mov var_4, 00000001h
  loc_004806BC: mov var_4, 00000002h
  loc_004806C3: push 00000001h
  loc_004806C5: call [004010F8h] ; __vbaOnError
  loc_004806CB: mov var_4, 00000004h
  loc_004806D2: mov edx, arg_C
  loc_004806D5: push edx
  loc_004806D6: mov eax, arg_8
  loc_004806D9: mov ecx, [eax]
  loc_004806DB: mov edx, arg_8
  loc_004806DE: push edx
  loc_004806DF: call [ecx+00000714h]
  loc_004806E5: mov var_B8, eax
  loc_004806EB: cmp var_B8, 00000000h
  loc_004806F2: jge 00480717h
  loc_004806F4: push 00000714h
  loc_004806F9: push 00418A04h ; "âym5µ‰@N¦A8Y|lÝÙ"
  loc_004806FE: mov eax, arg_8
  loc_00480701: push eax
  loc_00480702: mov ecx, var_B8
  loc_00480708: push ecx
  loc_00480709: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048070F: mov var_E0, eax
  loc_00480715: jmp 00480721h
  loc_00480717: mov var_E0, 00000000h
  loc_00480721: jmp 00480923h
  loc_00480726: mov var_4, 00000007h
  loc_0048072D: mov edx, 00419F80h ; "txtVl_Acumulado_KeyPress"
  loc_00480732: lea ecx, var_28
  loc_00480735: call [004012B8h] ; __vbaStrCopy
  loc_0048073B: mov edx, 004183F8h ; "frmConfigGeralRodada"
  loc_00480740: lea ecx, var_24
  loc_00480743: call [004012B8h] ; __vbaStrCopy
  loc_00480749: lea edx, var_28
  loc_0048074C: push edx
  loc_0048074D: lea eax, var_24
  loc_00480750: push eax
  loc_00480751: call 004D89D0h
  loc_00480756: mov var_C8, eax
  loc_0048075C: lea ecx, var_28
  loc_0048075F: push ecx
  loc_00480760: lea edx, var_24
  loc_00480763: push edx
  loc_00480764: push 00000002h
  loc_00480766: call [004012C8h] ; __vbaFreeStrList
  loc_0048076C: add esp, 0000000Ch
  loc_0048076F: mov eax, var_C8
  loc_00480775: mov var_E4, eax
  loc_0048077B: cmp var_E4, 00000003h
  loc_00480782: jz 004807A8h
  loc_00480784: cmp var_E4, 00000004h
  loc_0048078B: jz 00480903h
  loc_00480791: cmp var_E4, 00000005h
  loc_00480798: jz 00480914h
  loc_0048079E: jmp 00480923h
  loc_004807A3: jmp 00480923h
  loc_004807A8: mov var_4, 00000009h
  loc_004807AF: call [004012DCh] ; rtcErrObj
  loc_004807B5: push eax
  loc_004807B6: lea ecx, var_30
  loc_004807B9: push ecx
  loc_004807BA: call [004010FCh] ; __vbaObjSet
  loc_004807C0: mov var_C0, eax
  loc_004807C6: mov var_68, 80020004h
  loc_004807CD: mov var_70, 0000000Ah
  loc_004807D4: mov var_58, 80020004h
  loc_004807DB: mov var_60, 0000000Ah
  loc_004807E2: mov var_48, 80020004h
  loc_004807E9: mov var_50, 0000000Ah
  loc_004807F0: mov var_38, 80020004h
  loc_004807F7: mov var_40, 0000000Ah
  loc_004807FE: call [004012DCh] ; rtcErrObj
  loc_00480804: push eax
  loc_00480805: lea edx, var_2C
  loc_00480808: push edx
  loc_00480809: call [004010FCh] ; __vbaObjSet
  loc_0048080F: mov var_B8, eax
  loc_00480815: lea eax, var_B4
  loc_0048081B: push eax
  loc_0048081C: mov ecx, var_B8
  loc_00480822: mov edx, [ecx]
  loc_00480824: mov eax, var_B8
  loc_0048082A: push eax
  loc_0048082B: call [edx+0000001Ch]
  loc_0048082E: fnclex
  loc_00480830: mov var_BC, eax
  loc_00480836: cmp var_BC, 00000000h
  loc_0048083D: jge 00480862h
  loc_0048083F: push 0000001Ch
  loc_00480841: push 004188D4h
  loc_00480846: mov ecx, var_B8
  loc_0048084C: push ecx
  loc_0048084D: mov edx, var_BC
  loc_00480853: push edx
  loc_00480854: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048085A: mov var_E8, eax
  loc_00480860: jmp 0048086Ch
  loc_00480862: mov var_E8, 00000000h
  loc_0048086C: lea eax, var_70
  loc_0048086F: push eax
  loc_00480870: lea ecx, var_60
  loc_00480873: push ecx
  loc_00480874: lea edx, var_50
  loc_00480877: push edx
  loc_00480878: lea eax, var_40
  loc_0048087B: push eax
  loc_0048087C: mov ecx, var_B4
  loc_00480882: push ecx
  loc_00480883: mov edx, var_C0
  loc_00480889: mov eax, [edx]
  loc_0048088B: mov ecx, var_C0
  loc_00480891: push ecx
  loc_00480892: call [eax+00000044h]
  loc_00480895: fnclex
  loc_00480897: mov var_C4, eax
  loc_0048089D: cmp var_C4, 00000000h
  loc_004808A4: jge 004808C9h
  loc_004808A6: push 00000044h
  loc_004808A8: push 004188D4h
  loc_004808AD: mov edx, var_C0
  loc_004808B3: push edx
  loc_004808B4: mov eax, var_C4
  loc_004808BA: push eax
  loc_004808BB: call [004010A8h] ; __vbaHresultCheckObj
  loc_004808C1: mov var_EC, eax
  loc_004808C7: jmp 004808D3h
  loc_004808C9: mov var_EC, 00000000h
  loc_004808D3: lea ecx, var_30
  loc_004808D6: push ecx
  loc_004808D7: lea edx, var_2C
  loc_004808DA: push edx
  loc_004808DB: push 00000002h
  loc_004808DD: call [00401058h] ; __vbaFreeObjList
  loc_004808E3: add esp, 0000000Ch
  loc_004808E6: lea eax, var_70
  loc_004808E9: push eax
  loc_004808EA: lea ecx, var_60
  loc_004808ED: push ecx
  loc_004808EE: lea edx, var_50
  loc_004808F1: push edx
  loc_004808F2: lea eax, var_40
  loc_004808F5: push eax
  loc_004808F6: push 00000004h
  loc_004808F8: call [0040104Ch] ; __vbaFreeVarList
  loc_004808FE: add esp, 00000014h
  loc_00480901: jmp 00480923h
  loc_00480903: mov var_4, 0000000Bh
  loc_0048090A: push FFFFFFFEh
  loc_0048090C: call [0040107Ch] ; __vbaResume
  loc_00480912: jmp 00480923h
  loc_00480914: mov var_4, 0000000Dh
  loc_0048091B: push FFFFFFFFh
  loc_0048091D: call [0040107Ch] ; __vbaResume
  loc_00480923: call [004010E0h] ; __vbaExitProc
  loc_00480929: push 00480973h
  loc_0048092E: jmp 00480972h
  loc_00480930: lea ecx, var_28
  loc_00480933: push ecx
  loc_00480934: lea edx, var_24
  loc_00480937: push edx
  loc_00480938: push 00000002h
  loc_0048093A: call [004012C8h] ; __vbaFreeStrList
  loc_00480940: add esp, 0000000Ch
  loc_00480943: lea eax, var_30
  loc_00480946: push eax
  loc_00480947: lea ecx, var_2C
  loc_0048094A: push ecx
  loc_0048094B: push 00000002h
  loc_0048094D: call [00401058h] ; __vbaFreeObjList
  loc_00480953: add esp, 0000000Ch
  loc_00480956: lea edx, var_70
  loc_00480959: push edx
  loc_0048095A: lea eax, var_60
  loc_0048095D: push eax
  loc_0048095E: lea ecx, var_50
  loc_00480961: push ecx
  loc_00480962: lea edx, var_40
  loc_00480965: push edx
  loc_00480966: push 00000004h
  loc_00480968: call [0040104Ch] ; __vbaFreeVarList
  loc_0048096E: add esp, 00000014h
  loc_00480971: ret
  loc_00480972: ret
  loc_00480973: mov eax, arg_8
  loc_00480976: mov ecx, [eax]
  loc_00480978: mov edx, arg_8
  loc_0048097B: push edx
  loc_0048097C: call [ecx+00000008h]
  loc_0048097F: mov eax, var_10
  loc_00480982: mov ecx, var_20
  loc_00480985: mov fs:[00000000h], ecx
  loc_0048098C: pop edi
  loc_0048098D: pop esi
  loc_0048098E: pop ebx
  loc_0048098F: mov esp, ebp
  loc_00480991: pop ebp
  loc_00480992: retn 0008h
End Sub

Private Sub txtVl_SuperBingo_UnknownEvent_11 '481680
  loc_00481680: push ebp
  loc_00481681: mov ebp, esp
  loc_00481683: sub esp, 00000018h
  loc_00481686: push 0040C696h ; __vbaExceptHandler
  loc_0048168B: mov eax, fs:[00000000h]
  loc_00481691: push eax
  loc_00481692: mov fs:[00000000h], esp
  loc_00481699: mov eax, 000000CCh
  loc_0048169E: call 0040C690h ; __vbaChkstk
  loc_004816A3: push ebx
  loc_004816A4: push esi
  loc_004816A5: push edi
  loc_004816A6: mov var_18, esp
  loc_004816A9: mov var_14, 00402168h
  loc_004816B0: mov eax, arg_8
  loc_004816B3: and eax, 00000001h
  loc_004816B6: mov var_10, eax
  loc_004816B9: mov ecx, arg_8
  loc_004816BC: and ecx, FFFFFFFEh
  loc_004816BF: mov arg_8, ecx
  loc_004816C2: mov var_C, 00000000h
  loc_004816C9: mov edx, arg_8
  loc_004816CC: mov eax, [edx]
  loc_004816CE: mov ecx, arg_8
  loc_004816D1: push ecx
  loc_004816D2: call [eax+00000004h]
  loc_004816D5: mov var_4, 00000001h
  loc_004816DC: mov var_4, 00000002h
  loc_004816E3: push 00000001h
  loc_004816E5: call [004010F8h] ; __vbaOnError
  loc_004816EB: mov var_4, 00000004h
  loc_004816F2: mov edx, arg_C
  loc_004816F5: push edx
  loc_004816F6: mov eax, arg_8
  loc_004816F9: mov ecx, [eax]
  loc_004816FB: mov edx, arg_8
  loc_004816FE: push edx
  loc_004816FF: call [ecx+00000714h]
  loc_00481705: mov var_B8, eax
  loc_0048170B: cmp var_B8, 00000000h
  loc_00481712: jge 00481737h
  loc_00481714: push 00000714h
  loc_00481719: push 00418A04h ; "âym5µ‰@N¦A8Y|lÝÙ"
  loc_0048171E: mov eax, arg_8
  loc_00481721: push eax
  loc_00481722: mov ecx, var_B8
  loc_00481728: push ecx
  loc_00481729: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048172F: mov var_E0, eax
  loc_00481735: jmp 00481741h
  loc_00481737: mov var_E0, 00000000h
  loc_00481741: jmp 00481943h
  loc_00481746: mov var_4, 00000007h
  loc_0048174D: mov edx, 0041A098h ; "txtVl_SuperBingo_KeyPress"
  loc_00481752: lea ecx, var_28
  loc_00481755: call [004012B8h] ; __vbaStrCopy
  loc_0048175B: mov edx, 004183F8h ; "frmConfigGeralRodada"
  loc_00481760: lea ecx, var_24
  loc_00481763: call [004012B8h] ; __vbaStrCopy
  loc_00481769: lea edx, var_28
  loc_0048176C: push edx
  loc_0048176D: lea eax, var_24
  loc_00481770: push eax
  loc_00481771: call 004D89D0h
  loc_00481776: mov var_C8, eax
  loc_0048177C: lea ecx, var_28
  loc_0048177F: push ecx
  loc_00481780: lea edx, var_24
  loc_00481783: push edx
  loc_00481784: push 00000002h
  loc_00481786: call [004012C8h] ; __vbaFreeStrList
  loc_0048178C: add esp, 0000000Ch
  loc_0048178F: mov eax, var_C8
  loc_00481795: mov var_E4, eax
  loc_0048179B: cmp var_E4, 00000003h
  loc_004817A2: jz 004817C8h
  loc_004817A4: cmp var_E4, 00000004h
  loc_004817AB: jz 00481923h
  loc_004817B1: cmp var_E4, 00000005h
  loc_004817B8: jz 00481934h
  loc_004817BE: jmp 00481943h
  loc_004817C3: jmp 00481943h
  loc_004817C8: mov var_4, 00000009h
  loc_004817CF: call [004012DCh] ; rtcErrObj
  loc_004817D5: push eax
  loc_004817D6: lea ecx, var_30
  loc_004817D9: push ecx
  loc_004817DA: call [004010FCh] ; __vbaObjSet
  loc_004817E0: mov var_C0, eax
  loc_004817E6: mov var_68, 80020004h
  loc_004817ED: mov var_70, 0000000Ah
  loc_004817F4: mov var_58, 80020004h
  loc_004817FB: mov var_60, 0000000Ah
  loc_00481802: mov var_48, 80020004h
  loc_00481809: mov var_50, 0000000Ah
  loc_00481810: mov var_38, 80020004h
  loc_00481817: mov var_40, 0000000Ah
  loc_0048181E: call [004012DCh] ; rtcErrObj
  loc_00481824: push eax
  loc_00481825: lea edx, var_2C
  loc_00481828: push edx
  loc_00481829: call [004010FCh] ; __vbaObjSet
  loc_0048182F: mov var_B8, eax
  loc_00481835: lea eax, var_B4
  loc_0048183B: push eax
  loc_0048183C: mov ecx, var_B8
  loc_00481842: mov edx, [ecx]
  loc_00481844: mov eax, var_B8
  loc_0048184A: push eax
  loc_0048184B: call [edx+0000001Ch]
  loc_0048184E: fnclex
  loc_00481850: mov var_BC, eax
  loc_00481856: cmp var_BC, 00000000h
  loc_0048185D: jge 00481882h
  loc_0048185F: push 0000001Ch
  loc_00481861: push 004188D4h
  loc_00481866: mov ecx, var_B8
  loc_0048186C: push ecx
  loc_0048186D: mov edx, var_BC
  loc_00481873: push edx
  loc_00481874: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048187A: mov var_E8, eax
  loc_00481880: jmp 0048188Ch
  loc_00481882: mov var_E8, 00000000h
  loc_0048188C: lea eax, var_70
  loc_0048188F: push eax
  loc_00481890: lea ecx, var_60
  loc_00481893: push ecx
  loc_00481894: lea edx, var_50
  loc_00481897: push edx
  loc_00481898: lea eax, var_40
  loc_0048189B: push eax
  loc_0048189C: mov ecx, var_B4
  loc_004818A2: push ecx
  loc_004818A3: mov edx, var_C0
  loc_004818A9: mov eax, [edx]
  loc_004818AB: mov ecx, var_C0
  loc_004818B1: push ecx
  loc_004818B2: call [eax+00000044h]
  loc_004818B5: fnclex
  loc_004818B7: mov var_C4, eax
  loc_004818BD: cmp var_C4, 00000000h
  loc_004818C4: jge 004818E9h
  loc_004818C6: push 00000044h
  loc_004818C8: push 004188D4h
  loc_004818CD: mov edx, var_C0
  loc_004818D3: push edx
  loc_004818D4: mov eax, var_C4
  loc_004818DA: push eax
  loc_004818DB: call [004010A8h] ; __vbaHresultCheckObj
  loc_004818E1: mov var_EC, eax
  loc_004818E7: jmp 004818F3h
  loc_004818E9: mov var_EC, 00000000h
  loc_004818F3: lea ecx, var_30
  loc_004818F6: push ecx
  loc_004818F7: lea edx, var_2C
  loc_004818FA: push edx
  loc_004818FB: push 00000002h
  loc_004818FD: call [00401058h] ; __vbaFreeObjList
  loc_00481903: add esp, 0000000Ch
  loc_00481906: lea eax, var_70
  loc_00481909: push eax
  loc_0048190A: lea ecx, var_60
  loc_0048190D: push ecx
  loc_0048190E: lea edx, var_50
  loc_00481911: push edx
  loc_00481912: lea eax, var_40
  loc_00481915: push eax
  loc_00481916: push 00000004h
  loc_00481918: call [0040104Ch] ; __vbaFreeVarList
  loc_0048191E: add esp, 00000014h
  loc_00481921: jmp 00481943h
  loc_00481923: mov var_4, 0000000Bh
  loc_0048192A: push FFFFFFFEh
  loc_0048192C: call [0040107Ch] ; __vbaResume
  loc_00481932: jmp 00481943h
  loc_00481934: mov var_4, 0000000Dh
  loc_0048193B: push FFFFFFFFh
  loc_0048193D: call [0040107Ch] ; __vbaResume
  loc_00481943: call [004010E0h] ; __vbaExitProc
  loc_00481949: push 00481993h
  loc_0048194E: jmp 00481992h
  loc_00481950: lea ecx, var_28
  loc_00481953: push ecx
  loc_00481954: lea edx, var_24
  loc_00481957: push edx
  loc_00481958: push 00000002h
  loc_0048195A: call [004012C8h] ; __vbaFreeStrList
  loc_00481960: add esp, 0000000Ch
  loc_00481963: lea eax, var_30
  loc_00481966: push eax
  loc_00481967: lea ecx, var_2C
  loc_0048196A: push ecx
  loc_0048196B: push 00000002h
  loc_0048196D: call [00401058h] ; __vbaFreeObjList
  loc_00481973: add esp, 0000000Ch
  loc_00481976: lea edx, var_70
  loc_00481979: push edx
  loc_0048197A: lea eax, var_60
  loc_0048197D: push eax
  loc_0048197E: lea ecx, var_50
  loc_00481981: push ecx
  loc_00481982: lea edx, var_40
  loc_00481985: push edx
  loc_00481986: push 00000004h
  loc_00481988: call [0040104Ch] ; __vbaFreeVarList
  loc_0048198E: add esp, 00000014h
  loc_00481991: ret
  loc_00481992: ret
  loc_00481993: mov eax, arg_8
  loc_00481996: mov ecx, [eax]
  loc_00481998: mov edx, arg_8
  loc_0048199B: push edx
  loc_0048199C: call [ecx+00000008h]
  loc_0048199F: mov eax, var_10
  loc_004819A2: mov ecx, var_20
  loc_004819A5: mov fs:[00000000h], ecx
  loc_004819AC: pop edi
  loc_004819AD: pop esi
  loc_004819AE: pop ebx
  loc_004819AF: mov esp, ebp
  loc_004819B1: pop ebp
  loc_004819B2: retn 0008h
End Sub

Private Sub Proc_2_10_47FC00() '47FC00
  loc_0047FC00: push ebp
  loc_0047FC01: mov ebp, esp
  loc_0047FC03: sub esp, 00000018h
  loc_0047FC06: push 0040C696h ; __vbaExceptHandler
  loc_0047FC0B: mov eax, fs:[00000000h]
  loc_0047FC11: push eax
  loc_0047FC12: mov fs:[00000000h], esp
  loc_0047FC19: mov eax, 000000E8h
  loc_0047FC1E: call 0040C690h ; __vbaChkstk
  loc_0047FC23: push ebx
  loc_0047FC24: push esi
  loc_0047FC25: push edi
  loc_0047FC26: mov var_18, esp
  loc_0047FC29: mov var_14, 00401CE0h
  loc_0047FC30: mov var_10, 00000000h
  loc_0047FC37: mov var_C, 00000000h
  loc_0047FC3E: mov var_4, 00000001h
  loc_0047FC45: mov var_4, 00000002h
  loc_0047FC4C: push 00000001h
  loc_0047FC4E: call [004010F8h] ; __vbaOnError
  loc_0047FC54: mov var_4, 00000004h
  loc_0047FC5B: mov eax, arg_8
  loc_0047FC5E: mov ecx, [eax]
  loc_0047FC60: mov edx, arg_8
  loc_0047FC63: push edx
  loc_0047FC64: call [ecx+000002FCh]
  loc_0047FC6A: push eax
  loc_0047FC6B: lea eax, var_2C
  loc_0047FC6E: push eax
  loc_0047FC6F: call [004010FCh] ; __vbaObjSet
  loc_0047FC75: mov var_B8, eax
  loc_0047FC7B: mov ecx, arg_C
  loc_0047FC7E: mov dx, [ecx]
  loc_0047FC81: push edx
  loc_0047FC82: mov eax, var_B8
  loc_0047FC88: mov ecx, [eax]
  loc_0047FC8A: mov edx, var_B8
  loc_0047FC90: push edx
  loc_0047FC91: call [ecx+00000094h]
  loc_0047FC97: fnclex
  loc_0047FC99: mov var_BC, eax
  loc_0047FC9F: cmp var_BC, 00000000h
  loc_0047FCA6: jge 0047FCCEh
  loc_0047FCA8: push 00000094h
  loc_0047FCAD: push 00419F6Ch
  loc_0047FCB2: mov eax, var_B8
  loc_0047FCB8: push eax
  loc_0047FCB9: mov ecx, var_BC
  loc_0047FCBF: push ecx
  loc_0047FCC0: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047FCC6: mov var_E0, eax
  loc_0047FCCC: jmp 0047FCD8h
  loc_0047FCCE: mov var_E0, 00000000h
  loc_0047FCD8: lea ecx, var_2C
  loc_0047FCDB: call [004013ACh] ; __vbaFreeObj
  loc_0047FCE1: mov var_4, 00000006h
  loc_0047FCE8: mov edx, arg_C
  loc_0047FCEB: mov var_78, edx
  loc_0047FCEE: mov var_80, 0000400Bh
  loc_0047FCF5: mov eax, 00000010h
  loc_0047FCFA: call 0040C690h ; __vbaChkstk
  loc_0047FCFF: mov eax, esp
  loc_0047FD01: mov ecx, var_80
  loc_0047FD04: mov [eax], ecx
  loc_0047FD06: mov edx, var_7C
  loc_0047FD09: mov [eax+00000004h], edx
  loc_0047FD0C: mov ecx, var_78
  loc_0047FD0F: mov [eax+00000008h], ecx
  loc_0047FD12: mov edx, var_74
  loc_0047FD15: mov [eax+0000000Ch], edx
  loc_0047FD18: push 8001000Dh
  loc_0047FD1D: mov eax, arg_8
  loc_0047FD20: mov ecx, [eax]
  loc_0047FD22: mov edx, arg_8
  loc_0047FD25: push edx
  loc_0047FD26: call [ecx+0000032Ch]
  loc_0047FD2C: push eax
  loc_0047FD2D: lea eax, var_2C
  loc_0047FD30: push eax
  loc_0047FD31: call [004010FCh] ; __vbaObjSet
  loc_0047FD37: push eax
  loc_0047FD38: call [0040137Ch] ; __vbaLateIdSt
  loc_0047FD3E: lea ecx, var_2C
  loc_0047FD41: call [004013ACh] ; __vbaFreeObj
  loc_0047FD47: mov var_4, 00000008h
  loc_0047FD4E: mov ecx, arg_8
  loc_0047FD51: mov edx, [ecx]
  loc_0047FD53: mov eax, arg_8
  loc_0047FD56: push eax
  loc_0047FD57: call [edx+00000300h]
  loc_0047FD5D: push eax
  loc_0047FD5E: lea ecx, var_2C
  loc_0047FD61: push ecx
  loc_0047FD62: call [004010FCh] ; __vbaObjSet
  loc_0047FD68: mov var_B8, eax
  loc_0047FD6E: mov edx, arg_C
  loc_0047FD71: mov ax, [edx]
  loc_0047FD74: push eax
  loc_0047FD75: mov ecx, var_B8
  loc_0047FD7B: mov edx, [ecx]
  loc_0047FD7D: mov eax, var_B8
  loc_0047FD83: push eax
  loc_0047FD84: call [edx+00000094h]
  loc_0047FD8A: fnclex
  loc_0047FD8C: mov var_BC, eax
  loc_0047FD92: cmp var_BC, 00000000h
  loc_0047FD99: jge 0047FDC1h
  loc_0047FD9B: push 00000094h
  loc_0047FDA0: push 00419F6Ch
  loc_0047FDA5: mov ecx, var_B8
  loc_0047FDAB: push ecx
  loc_0047FDAC: mov edx, var_BC
  loc_0047FDB2: push edx
  loc_0047FDB3: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047FDB9: mov var_E4, eax
  loc_0047FDBF: jmp 0047FDCBh
  loc_0047FDC1: mov var_E4, 00000000h
  loc_0047FDCB: lea ecx, var_2C
  loc_0047FDCE: call [004013ACh] ; __vbaFreeObj
  loc_0047FDD4: mov var_4, 0000000Ah
  loc_0047FDDB: mov eax, arg_C
  loc_0047FDDE: mov var_78, eax
  loc_0047FDE1: mov var_80, 0000400Bh
  loc_0047FDE8: mov eax, 00000010h
  loc_0047FDED: call 0040C690h ; __vbaChkstk
  loc_0047FDF2: mov ecx, esp
  loc_0047FDF4: mov edx, var_80
  loc_0047FDF7: mov [ecx], edx
  loc_0047FDF9: mov eax, var_7C
  loc_0047FDFC: mov [ecx+00000004h], eax
  loc_0047FDFF: mov edx, var_78
  loc_0047FE02: mov [ecx+00000008h], edx
  loc_0047FE05: mov eax, var_74
  loc_0047FE08: mov [ecx+0000000Ch], eax
  loc_0047FE0B: push 8001000Dh
  loc_0047FE10: mov ecx, arg_8
  loc_0047FE13: mov edx, [ecx]
  loc_0047FE15: mov eax, arg_8
  loc_0047FE18: push eax
  loc_0047FE19: call [edx+00000334h]
  loc_0047FE1F: push eax
  loc_0047FE20: lea ecx, var_2C
  loc_0047FE23: push ecx
  loc_0047FE24: call [004010FCh] ; __vbaObjSet
  loc_0047FE2A: push eax
  loc_0047FE2B: call [0040137Ch] ; __vbaLateIdSt
  loc_0047FE31: lea ecx, var_2C
  loc_0047FE34: call [004013ACh] ; __vbaFreeObj
  loc_0047FE3A: mov var_4, 0000000Ch
  loc_0047FE41: mov edx, arg_8
  loc_0047FE44: mov eax, [edx]
  loc_0047FE46: mov ecx, arg_8
  loc_0047FE49: push ecx
  loc_0047FE4A: call [eax+00000304h]
  loc_0047FE50: push eax
  loc_0047FE51: lea edx, var_2C
  loc_0047FE54: push edx
  loc_0047FE55: call [004010FCh] ; __vbaObjSet
  loc_0047FE5B: mov var_B8, eax
  loc_0047FE61: mov eax, arg_C
  loc_0047FE64: mov cx, [eax]
  loc_0047FE67: push ecx
  loc_0047FE68: mov edx, var_B8
  loc_0047FE6E: mov eax, [edx]
  loc_0047FE70: mov ecx, var_B8
  loc_0047FE76: push ecx
  loc_0047FE77: call [eax+00000094h]
  loc_0047FE7D: fnclex
  loc_0047FE7F: mov var_BC, eax
  loc_0047FE85: cmp var_BC, 00000000h
  loc_0047FE8C: jge 0047FEB4h
  loc_0047FE8E: push 00000094h
  loc_0047FE93: push 00419F6Ch
  loc_0047FE98: mov edx, var_B8
  loc_0047FE9E: push edx
  loc_0047FE9F: mov eax, var_BC
  loc_0047FEA5: push eax
  loc_0047FEA6: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047FEAC: mov var_E8, eax
  loc_0047FEB2: jmp 0047FEBEh
  loc_0047FEB4: mov var_E8, 00000000h
  loc_0047FEBE: lea ecx, var_2C
  loc_0047FEC1: call [004013ACh] ; __vbaFreeObj
  loc_0047FEC7: mov var_4, 0000000Eh
  loc_0047FECE: mov ecx, arg_C
  loc_0047FED1: mov var_78, ecx
  loc_0047FED4: mov var_80, 0000400Bh
  loc_0047FEDB: mov eax, 00000010h
  loc_0047FEE0: call 0040C690h ; __vbaChkstk
  loc_0047FEE5: mov edx, esp
  loc_0047FEE7: mov eax, var_80
  loc_0047FEEA: mov [edx], eax
  loc_0047FEEC: mov ecx, var_7C
  loc_0047FEEF: mov [edx+00000004h], ecx
  loc_0047FEF2: mov eax, var_78
  loc_0047FEF5: mov [edx+00000008h], eax
  loc_0047FEF8: mov ecx, var_74
  loc_0047FEFB: mov [edx+0000000Ch], ecx
  loc_0047FEFE: push 8001000Dh
  loc_0047FF03: mov edx, arg_8
  loc_0047FF06: mov eax, [edx]
  loc_0047FF08: mov ecx, arg_8
  loc_0047FF0B: push ecx
  loc_0047FF0C: call [eax+0000033Ch]
  loc_0047FF12: push eax
  loc_0047FF13: lea edx, var_2C
  loc_0047FF16: push edx
  loc_0047FF17: call [004010FCh] ; __vbaObjSet
  loc_0047FF1D: push eax
  loc_0047FF1E: call [0040137Ch] ; __vbaLateIdSt
  loc_0047FF24: lea ecx, var_2C
  loc_0047FF27: call [004013ACh] ; __vbaFreeObj
  loc_0047FF2D: mov var_4, 00000010h
  loc_0047FF34: mov eax, arg_8
  loc_0047FF37: mov ecx, [eax]
  loc_0047FF39: mov edx, arg_8
  loc_0047FF3C: push edx
  loc_0047FF3D: call [ecx+00000308h]
  loc_0047FF43: push eax
  loc_0047FF44: lea eax, var_2C
  loc_0047FF47: push eax
  loc_0047FF48: call [004010FCh] ; __vbaObjSet
  loc_0047FF4E: mov var_B8, eax
  loc_0047FF54: mov ecx, arg_C
  loc_0047FF57: mov dx, [ecx]
  loc_0047FF5A: push edx
  loc_0047FF5B: mov eax, var_B8
  loc_0047FF61: mov ecx, [eax]
  loc_0047FF63: mov edx, var_B8
  loc_0047FF69: push edx
  loc_0047FF6A: call [ecx+00000094h]
  loc_0047FF70: fnclex
  loc_0047FF72: mov var_BC, eax
  loc_0047FF78: cmp var_BC, 00000000h
  loc_0047FF7F: jge 0047FFA7h
  loc_0047FF81: push 00000094h
  loc_0047FF86: push 00419F6Ch
  loc_0047FF8B: mov eax, var_B8
  loc_0047FF91: push eax
  loc_0047FF92: mov ecx, var_BC
  loc_0047FF98: push ecx
  loc_0047FF99: call [004010A8h] ; __vbaHresultCheckObj
  loc_0047FF9F: mov var_EC, eax
  loc_0047FFA5: jmp 0047FFB1h
  loc_0047FFA7: mov var_EC, 00000000h
  loc_0047FFB1: lea ecx, var_2C
  loc_0047FFB4: call [004013ACh] ; __vbaFreeObj
  loc_0047FFBA: mov var_4, 00000012h
  loc_0047FFC1: mov edx, arg_C
  loc_0047FFC4: mov var_78, edx
  loc_0047FFC7: mov var_80, 0000400Bh
  loc_0047FFCE: mov eax, 00000010h
  loc_0047FFD3: call 0040C690h ; __vbaChkstk
  loc_0047FFD8: mov eax, esp
  loc_0047FFDA: mov ecx, var_80
  loc_0047FFDD: mov [eax], ecx
  loc_0047FFDF: mov edx, var_7C
  loc_0047FFE2: mov [eax+00000004h], edx
  loc_0047FFE5: mov ecx, var_78
  loc_0047FFE8: mov [eax+00000008h], ecx
  loc_0047FFEB: mov edx, var_74
  loc_0047FFEE: mov [eax+0000000Ch], edx
  loc_0047FFF1: push 8001000Dh
  loc_0047FFF6: mov eax, arg_8
  loc_0047FFF9: mov ecx, [eax]
  loc_0047FFFB: mov edx, arg_8
  loc_0047FFFE: push edx
  loc_0047FFFF: call [ecx+00000344h]
  loc_00480005: push eax
  loc_00480006: lea eax, var_2C
  loc_00480009: push eax
  loc_0048000A: call [004010FCh] ; __vbaObjSet
  loc_00480010: push eax
  loc_00480011: call [0040137Ch] ; __vbaLateIdSt
  loc_00480017: lea ecx, var_2C
  loc_0048001A: call [004013ACh] ; __vbaFreeObj
  loc_00480020: mov var_4, 00000014h
  loc_00480027: mov ecx, arg_8
  loc_0048002A: mov edx, [ecx]
  loc_0048002C: mov eax, arg_8
  loc_0048002F: push eax
  loc_00480030: call [edx+0000030Ch]
  loc_00480036: push eax
  loc_00480037: lea ecx, var_2C
  loc_0048003A: push ecx
  loc_0048003B: call [004010FCh] ; __vbaObjSet
  loc_00480041: mov var_B8, eax
  loc_00480047: mov edx, arg_C
  loc_0048004A: mov ax, [edx]
  loc_0048004D: push eax
  loc_0048004E: mov ecx, var_B8
  loc_00480054: mov edx, [ecx]
  loc_00480056: mov eax, var_B8
  loc_0048005C: push eax
  loc_0048005D: call [edx+00000094h]
  loc_00480063: fnclex
  loc_00480065: mov var_BC, eax
  loc_0048006B: cmp var_BC, 00000000h
  loc_00480072: jge 0048009Ah
  loc_00480074: push 00000094h
  loc_00480079: push 00419F6Ch
  loc_0048007E: mov ecx, var_B8
  loc_00480084: push ecx
  loc_00480085: mov edx, var_BC
  loc_0048008B: push edx
  loc_0048008C: call [004010A8h] ; __vbaHresultCheckObj
  loc_00480092: mov var_F0, eax
  loc_00480098: jmp 004800A4h
  loc_0048009A: mov var_F0, 00000000h
  loc_004800A4: lea ecx, var_2C
  loc_004800A7: call [004013ACh] ; __vbaFreeObj
  loc_004800AD: mov var_4, 00000016h
  loc_004800B4: mov eax, arg_C
  loc_004800B7: mov var_78, eax
  loc_004800BA: mov var_80, 0000400Bh
  loc_004800C1: mov eax, 00000010h
  loc_004800C6: call 0040C690h ; __vbaChkstk
  loc_004800CB: mov ecx, esp
  loc_004800CD: mov edx, var_80
  loc_004800D0: mov [ecx], edx
  loc_004800D2: mov eax, var_7C
  loc_004800D5: mov [ecx+00000004h], eax
  loc_004800D8: mov edx, var_78
  loc_004800DB: mov [ecx+00000008h], edx
  loc_004800DE: mov eax, var_74
  loc_004800E1: mov [ecx+0000000Ch], eax
  loc_004800E4: push 8001000Dh
  loc_004800E9: mov ecx, arg_8
  loc_004800EC: mov edx, [ecx]
  loc_004800EE: mov eax, arg_8
  loc_004800F1: push eax
  loc_004800F2: call [edx+0000034Ch]
  loc_004800F8: push eax
  loc_004800F9: lea ecx, var_2C
  loc_004800FC: push ecx
  loc_004800FD: call [004010FCh] ; __vbaObjSet
  loc_00480103: push eax
  loc_00480104: call [0040137Ch] ; __vbaLateIdSt
  loc_0048010A: lea ecx, var_2C
  loc_0048010D: call [004013ACh] ; __vbaFreeObj
  loc_00480113: mov var_4, 00000018h
  loc_0048011A: mov edx, arg_8
  loc_0048011D: mov eax, [edx]
  loc_0048011F: mov ecx, arg_8
  loc_00480122: push ecx
  loc_00480123: call [eax+00000310h]
  loc_00480129: push eax
  loc_0048012A: lea edx, var_2C
  loc_0048012D: push edx
  loc_0048012E: call [004010FCh] ; __vbaObjSet
  loc_00480134: mov var_B8, eax
  loc_0048013A: mov eax, arg_C
  loc_0048013D: mov cx, [eax]
  loc_00480140: push ecx
  loc_00480141: mov edx, var_B8
  loc_00480147: mov eax, [edx]
  loc_00480149: mov ecx, var_B8
  loc_0048014F: push ecx
  loc_00480150: call [eax+00000094h]
  loc_00480156: fnclex
  loc_00480158: mov var_BC, eax
  loc_0048015E: cmp var_BC, 00000000h
  loc_00480165: jge 0048018Dh
  loc_00480167: push 00000094h
  loc_0048016C: push 00419F6Ch
  loc_00480171: mov edx, var_B8
  loc_00480177: push edx
  loc_00480178: mov eax, var_BC
  loc_0048017E: push eax
  loc_0048017F: call [004010A8h] ; __vbaHresultCheckObj
  loc_00480185: mov var_F4, eax
  loc_0048018B: jmp 00480197h
  loc_0048018D: mov var_F4, 00000000h
  loc_00480197: lea ecx, var_2C
  loc_0048019A: call [004013ACh] ; __vbaFreeObj
  loc_004801A0: mov var_4, 0000001Ah
  loc_004801A7: mov ecx, arg_C
  loc_004801AA: mov var_78, ecx
  loc_004801AD: mov var_80, 0000400Bh
  loc_004801B4: mov eax, 00000010h
  loc_004801B9: call 0040C690h ; __vbaChkstk
  loc_004801BE: mov edx, esp
  loc_004801C0: mov eax, var_80
  loc_004801C3: mov [edx], eax
  loc_004801C5: mov ecx, var_7C
  loc_004801C8: mov [edx+00000004h], ecx
  loc_004801CB: mov eax, var_78
  loc_004801CE: mov [edx+00000008h], eax
  loc_004801D1: mov ecx, var_74
  loc_004801D4: mov [edx+0000000Ch], ecx
  loc_004801D7: push 8001000Dh
  loc_004801DC: mov edx, arg_8
  loc_004801DF: mov eax, [edx]
  loc_004801E1: mov ecx, arg_8
  loc_004801E4: push ecx
  loc_004801E5: call [eax+00000354h]
  loc_004801EB: push eax
  loc_004801EC: lea edx, var_2C
  loc_004801EF: push edx
  loc_004801F0: call [004010FCh] ; __vbaObjSet
  loc_004801F6: push eax
  loc_004801F7: call [0040137Ch] ; __vbaLateIdSt
  loc_004801FD: lea ecx, var_2C
  loc_00480200: call [004013ACh] ; __vbaFreeObj
  loc_00480206: mov var_4, 0000001Ch
  loc_0048020D: mov eax, arg_8
  loc_00480210: mov ecx, [eax]
  loc_00480212: mov edx, arg_8
  loc_00480215: push edx
  loc_00480216: call [ecx+00000314h]
  loc_0048021C: push eax
  loc_0048021D: lea eax, var_2C
  loc_00480220: push eax
  loc_00480221: call [004010FCh] ; __vbaObjSet
  loc_00480227: mov var_B8, eax
  loc_0048022D: mov ecx, arg_C
  loc_00480230: mov dx, [ecx]
  loc_00480233: push edx
  loc_00480234: mov eax, var_B8
  loc_0048023A: mov ecx, [eax]
  loc_0048023C: mov edx, var_B8
  loc_00480242: push edx
  loc_00480243: call [ecx+00000094h]
  loc_00480249: fnclex
  loc_0048024B: mov var_BC, eax
  loc_00480251: cmp var_BC, 00000000h
  loc_00480258: jge 00480280h
  loc_0048025A: push 00000094h
  loc_0048025F: push 00419F6Ch
  loc_00480264: mov eax, var_B8
  loc_0048026A: push eax
  loc_0048026B: mov ecx, var_BC
  loc_00480271: push ecx
  loc_00480272: call [004010A8h] ; __vbaHresultCheckObj
  loc_00480278: mov var_F8, eax
  loc_0048027E: jmp 0048028Ah
  loc_00480280: mov var_F8, 00000000h
  loc_0048028A: lea ecx, var_2C
  loc_0048028D: call [004013ACh] ; __vbaFreeObj
  loc_00480293: mov var_4, 0000001Eh
  loc_0048029A: mov edx, arg_C
  loc_0048029D: mov var_78, edx
  loc_004802A0: mov var_80, 0000400Bh
  loc_004802A7: mov eax, 00000010h
  loc_004802AC: call 0040C690h ; __vbaChkstk
  loc_004802B1: mov eax, esp
  loc_004802B3: mov ecx, var_80
  loc_004802B6: mov [eax], ecx
  loc_004802B8: mov edx, var_7C
  loc_004802BB: mov [eax+00000004h], edx
  loc_004802BE: mov ecx, var_78
  loc_004802C1: mov [eax+00000008h], ecx
  loc_004802C4: mov edx, var_74
  loc_004802C7: mov [eax+0000000Ch], edx
  loc_004802CA: push 8001000Dh
  loc_004802CF: mov eax, arg_8
  loc_004802D2: mov ecx, [eax]
  loc_004802D4: mov edx, arg_8
  loc_004802D7: push edx
  loc_004802D8: call [ecx+0000035Ch]
  loc_004802DE: push eax
  loc_004802DF: lea eax, var_2C
  loc_004802E2: push eax
  loc_004802E3: call [004010FCh] ; __vbaObjSet
  loc_004802E9: push eax
  loc_004802EA: call [0040137Ch] ; __vbaLateIdSt
  loc_004802F0: lea ecx, var_2C
  loc_004802F3: call [004013ACh] ; __vbaFreeObj
  loc_004802F9: mov var_4, 00000020h
  loc_00480300: mov ecx, arg_8
  loc_00480303: mov edx, [ecx]
  loc_00480305: mov eax, arg_8
  loc_00480308: push eax
  loc_00480309: call [edx+00000318h]
  loc_0048030F: push eax
  loc_00480310: lea ecx, var_2C
  loc_00480313: push ecx
  loc_00480314: call [004010FCh] ; __vbaObjSet
  loc_0048031A: mov var_B8, eax
  loc_00480320: mov edx, arg_C
  loc_00480323: mov ax, [edx]
  loc_00480326: push eax
  loc_00480327: mov ecx, var_B8
  loc_0048032D: mov edx, [ecx]
  loc_0048032F: mov eax, var_B8
  loc_00480335: push eax
  loc_00480336: call [edx+00000094h]
  loc_0048033C: fnclex
  loc_0048033E: mov var_BC, eax
  loc_00480344: cmp var_BC, 00000000h
  loc_0048034B: jge 00480373h
  loc_0048034D: push 00000094h
  loc_00480352: push 00419F6Ch
  loc_00480357: mov ecx, var_B8
  loc_0048035D: push ecx
  loc_0048035E: mov edx, var_BC
  loc_00480364: push edx
  loc_00480365: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048036B: mov var_FC, eax
  loc_00480371: jmp 0048037Dh
  loc_00480373: mov var_FC, 00000000h
  loc_0048037D: lea ecx, var_2C
  loc_00480380: call [004013ACh] ; __vbaFreeObj
  loc_00480386: mov var_4, 00000022h
  loc_0048038D: mov eax, arg_C
  loc_00480390: mov var_78, eax
  loc_00480393: mov var_80, 0000400Bh
  loc_0048039A: mov eax, 00000010h
  loc_0048039F: call 0040C690h ; __vbaChkstk
  loc_004803A4: mov ecx, esp
  loc_004803A6: mov edx, var_80
  loc_004803A9: mov [ecx], edx
  loc_004803AB: mov eax, var_7C
  loc_004803AE: mov [ecx+00000004h], eax
  loc_004803B1: mov edx, var_78
  loc_004803B4: mov [ecx+00000008h], edx
  loc_004803B7: mov eax, var_74
  loc_004803BA: mov [ecx+0000000Ch], eax
  loc_004803BD: push 8001000Dh
  loc_004803C2: mov ecx, arg_8
  loc_004803C5: mov edx, [ecx]
  loc_004803C7: mov eax, arg_8
  loc_004803CA: push eax
  loc_004803CB: call [edx+00000364h]
  loc_004803D1: push eax
  loc_004803D2: lea ecx, var_2C
  loc_004803D5: push ecx
  loc_004803D6: call [004010FCh] ; __vbaObjSet
  loc_004803DC: push eax
  loc_004803DD: call [0040137Ch] ; __vbaLateIdSt
  loc_004803E3: lea ecx, var_2C
  loc_004803E6: call [004013ACh] ; __vbaFreeObj
  loc_004803EC: jmp 004805EEh
  loc_004803F1: mov var_4, 00000025h
  loc_004803F8: mov edx, 00419F48h ; "HabilitaControles"
  loc_004803FD: lea ecx, var_28
  loc_00480400: call [004012B8h] ; __vbaStrCopy
  loc_00480406: mov edx, 004183F8h ; "frmConfigGeralRodada"
  loc_0048040B: lea ecx, var_24
  loc_0048040E: call [004012B8h] ; __vbaStrCopy
  loc_00480414: lea edx, var_28
  loc_00480417: push edx
  loc_00480418: lea eax, var_24
  loc_0048041B: push eax
  loc_0048041C: call 004D89D0h
  loc_00480421: mov var_C8, eax
  loc_00480427: lea ecx, var_28
  loc_0048042A: push ecx
  loc_0048042B: lea edx, var_24
  loc_0048042E: push edx
  loc_0048042F: push 00000002h
  loc_00480431: call [004012C8h] ; __vbaFreeStrList
  loc_00480437: add esp, 0000000Ch
  loc_0048043A: mov eax, var_C8
  loc_00480440: mov var_100, eax
  loc_00480446: cmp var_100, 00000003h
  loc_0048044D: jz 00480473h
  loc_0048044F: cmp var_100, 00000004h
  loc_00480456: jz 004805CEh
  loc_0048045C: cmp var_100, 00000005h
  loc_00480463: jz 004805DFh
  loc_00480469: jmp 004805EEh
  loc_0048046E: jmp 004805EEh
  loc_00480473: mov var_4, 00000027h
  loc_0048047A: call [004012DCh] ; rtcErrObj
  loc_00480480: push eax
  loc_00480481: lea ecx, var_30
  loc_00480484: push ecx
  loc_00480485: call [004010FCh] ; __vbaObjSet
  loc_0048048B: mov var_C0, eax
  loc_00480491: mov var_68, 80020004h
  loc_00480498: mov var_70, 0000000Ah
  loc_0048049F: mov var_58, 80020004h
  loc_004804A6: mov var_60, 0000000Ah
  loc_004804AD: mov var_48, 80020004h
  loc_004804B4: mov var_50, 0000000Ah
  loc_004804BB: mov var_38, 80020004h
  loc_004804C2: mov var_40, 0000000Ah
  loc_004804C9: call [004012DCh] ; rtcErrObj
  loc_004804CF: push eax
  loc_004804D0: lea edx, var_2C
  loc_004804D3: push edx
  loc_004804D4: call [004010FCh] ; __vbaObjSet
  loc_004804DA: mov var_B8, eax
  loc_004804E0: lea eax, var_B4
  loc_004804E6: push eax
  loc_004804E7: mov ecx, var_B8
  loc_004804ED: mov edx, [ecx]
  loc_004804EF: mov eax, var_B8
  loc_004804F5: push eax
  loc_004804F6: call [edx+0000001Ch]
  loc_004804F9: fnclex
  loc_004804FB: mov var_BC, eax
  loc_00480501: cmp var_BC, 00000000h
  loc_00480508: jge 0048052Dh
  loc_0048050A: push 0000001Ch
  loc_0048050C: push 004188D4h
  loc_00480511: mov ecx, var_B8
  loc_00480517: push ecx
  loc_00480518: mov edx, var_BC
  loc_0048051E: push edx
  loc_0048051F: call [004010A8h] ; __vbaHresultCheckObj
  loc_00480525: mov var_104, eax
  loc_0048052B: jmp 00480537h
  loc_0048052D: mov var_104, 00000000h
  loc_00480537: lea eax, var_70
  loc_0048053A: push eax
  loc_0048053B: lea ecx, var_60
  loc_0048053E: push ecx
  loc_0048053F: lea edx, var_50
  loc_00480542: push edx
  loc_00480543: lea eax, var_40
  loc_00480546: push eax
  loc_00480547: mov ecx, var_B4
  loc_0048054D: push ecx
  loc_0048054E: mov edx, var_C0
  loc_00480554: mov eax, [edx]
  loc_00480556: mov ecx, var_C0
  loc_0048055C: push ecx
  loc_0048055D: call [eax+00000044h]
  loc_00480560: fnclex
  loc_00480562: mov var_C4, eax
  loc_00480568: cmp var_C4, 00000000h
  loc_0048056F: jge 00480594h
  loc_00480571: push 00000044h
  loc_00480573: push 004188D4h
  loc_00480578: mov edx, var_C0
  loc_0048057E: push edx
  loc_0048057F: mov eax, var_C4
  loc_00480585: push eax
  loc_00480586: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048058C: mov var_108, eax
  loc_00480592: jmp 0048059Eh
  loc_00480594: mov var_108, 00000000h
  loc_0048059E: lea ecx, var_30
  loc_004805A1: push ecx
  loc_004805A2: lea edx, var_2C
  loc_004805A5: push edx
  loc_004805A6: push 00000002h
  loc_004805A8: call [00401058h] ; __vbaFreeObjList
  loc_004805AE: add esp, 0000000Ch
  loc_004805B1: lea eax, var_70
  loc_004805B4: push eax
  loc_004805B5: lea ecx, var_60
  loc_004805B8: push ecx
  loc_004805B9: lea edx, var_50
  loc_004805BC: push edx
  loc_004805BD: lea eax, var_40
  loc_004805C0: push eax
  loc_004805C1: push 00000004h
  loc_004805C3: call [0040104Ch] ; __vbaFreeVarList
  loc_004805C9: add esp, 00000014h
  loc_004805CC: jmp 004805EEh
  loc_004805CE: mov var_4, 00000029h
  loc_004805D5: push FFFFFFFEh
  loc_004805D7: call [0040107Ch] ; __vbaResume
  loc_004805DD: jmp 004805EEh
  loc_004805DF: mov var_4, 0000002Bh
  loc_004805E6: push FFFFFFFFh
  loc_004805E8: call [0040107Ch] ; __vbaResume
  loc_004805EE: call [004010E0h] ; __vbaExitProc
  loc_004805F4: push 0048063Eh
  loc_004805F9: jmp 0048063Dh
  loc_004805FB: lea ecx, var_28
  loc_004805FE: push ecx
  loc_004805FF: lea edx, var_24
  loc_00480602: push edx
  loc_00480603: push 00000002h
  loc_00480605: call [004012C8h] ; __vbaFreeStrList
  loc_0048060B: add esp, 0000000Ch
  loc_0048060E: lea eax, var_30
  loc_00480611: push eax
  loc_00480612: lea ecx, var_2C
  loc_00480615: push ecx
  loc_00480616: push 00000002h
  loc_00480618: call [00401058h] ; __vbaFreeObjList
  loc_0048061E: add esp, 0000000Ch
  loc_00480621: lea edx, var_70
  loc_00480624: push edx
  loc_00480625: lea eax, var_60
  loc_00480628: push eax
  loc_00480629: lea ecx, var_50
  loc_0048062C: push ecx
  loc_0048062D: lea edx, var_40
  loc_00480630: push edx
  loc_00480631: push 00000004h
  loc_00480633: call [0040104Ch] ; __vbaFreeVarList
  loc_00480639: add esp, 00000014h
  loc_0048063C: ret
  loc_0048063D: ret
  loc_0048063E: xor eax, eax
  loc_00480640: mov ecx, var_20
  loc_00480643: mov fs:[00000000h], ecx
  loc_0048064A: pop edi
  loc_0048064B: pop esi
  loc_0048064C: pop ebx
  loc_0048064D: mov esp, ebp
  loc_0048064F: pop ebp
  loc_00480650: retn 0008h
End Sub

Private Sub Proc_2_11_4819C0() '4819C0
  loc_004819C0: push ebp
  loc_004819C1: mov ebp, esp
  loc_004819C3: sub esp, 00000008h
  loc_004819C6: push 0040C696h ; __vbaExceptHandler
  loc_004819CB: mov eax, fs:[00000000h]
  loc_004819D1: push eax
  loc_004819D2: mov fs:[00000000h], esp
  loc_004819D9: sub esp, 00000028h
  loc_004819DC: push ebx
  loc_004819DD: push esi
  loc_004819DE: push edi
  loc_004819DF: mov var_8, esp
  loc_004819E2: mov var_4, 00402208h
  loc_004819E9: xor esi, esi
  loc_004819EB: lea eax, var_24
  loc_004819EE: push esi
  loc_004819EF: push esi
  loc_004819F0: push 00000001h
  loc_004819F2: push esi
  loc_004819F3: push eax
  loc_004819F4: push 00000010h
  loc_004819F6: push 00000880h
  loc_004819FB: mov var_20, esi
  loc_004819FE: mov var_24, esi
  loc_00481A01: mov var_34, esi
  loc_00481A04: call [004011E0h] ; __vbaRedim
  loc_00481A0A: mov eax, var_24
  loc_00481A0D: mov var_2C, 00418F60h ; "Empty"
  loc_00481A14: mov var_34, 00000008h
  loc_00481A1B: add esp, 0000001Ch
  loc_00481A1E: mov ecx, [eax+00000014h]
  loc_00481A21: lea edx, var_34
  loc_00481A24: shl ecx, 04h
  loc_00481A27: mov edi, ecx
  loc_00481A29: mov ecx, [eax+0000000Ch]
  loc_00481A2C: sub ecx, edi
  loc_00481A2E: call [00401330h] ; __vbaVarCopy
  loc_00481A34: lea edx, var_24
  loc_00481A37: lea eax, var_20
  loc_00481A3A: push edx
  loc_00481A3B: push eax
  loc_00481A3C: call [004011F8h] ; rtcArray
  loc_00481A42: lea ecx, var_24
  loc_00481A45: push ecx
  loc_00481A46: push esi
  loc_00481A47: call [00401154h] ; __vbaErase
  loc_00481A4D: lea edx, var_20
  loc_00481A50: mov ecx, 004DC038h
  loc_00481A55: call [00401028h] ; __vbaVarMove
  loc_00481A5B: push 00481A79h
  loc_00481A60: jmp 00481A78h
  loc_00481A62: lea ecx, var_20
  loc_00481A65: call [00401034h] ; __vbaFreeVar
  loc_00481A6B: lea edx, var_24
  loc_00481A6E: push edx
  loc_00481A6F: push 00000000h
  loc_00481A71: call [004010C4h] ; __vbaAryDestruct
  loc_00481A77: ret
  loc_00481A78: ret
  loc_00481A79: mov ecx, var_10
  loc_00481A7C: pop edi
  loc_00481A7D: pop esi
  loc_00481A7E: xor eax, eax
  loc_00481A80: mov fs:[00000000h], ecx
  loc_00481A87: pop ebx
  loc_00481A88: mov esp, ebp
  loc_00481A8A: pop ebp
  loc_00481A8B: retn 0004h
End Sub
