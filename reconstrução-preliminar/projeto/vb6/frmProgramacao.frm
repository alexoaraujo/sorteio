VERSION 5.00
Object = "{00000000-0000-0000-0000-000000000000}##0"; "ssa3d30.ocx"
Begin VB.Form frmProgramacao
  Caption = "Programação Diária das Rodadas"
  ScaleMode = 1
  AutoRedraw = False
  FontTransparent = True
  'Icon = n/a
  LinkTopic = "Form1"
  ControlBox = 0   'False
  ClipControls = 0   'False
  ClientLeft = 60
  ClientTop = 345
  ClientWidth = 6615
  ClientHeight = 5745
  StartUpPosition = 2 'CenterScreen
  Begin Threed.SSPanel SSPanel1
    Left = 0
    Top = 0
    Width = 6615
    Height = 5775
    Tag = "F=0"
    TabIndex = 5
    OleObjectBlob = "frmProgramacao.frx":0000
    Begin TDBDate6Ctl.TDBDate txtDataInicio
      Left = 120
      Top = 240
      Width = 1305
      Height = 300
      TabIndex = 0
      OleObjectBlob = "frmProgramacao.frx":0066
    End
    Begin Threed.SSCommand cmdVisualizar
      Left = 5520
      Top = 75
      Width = 1095
      Height = 450
      TabIndex = 4
      OleObjectBlob = "frmProgramacao.frx":0388
    End
    Begin TDBTime6Ctl.TDBTime txtHoraInicio
      Left = 1440
      Top = 240
      Width = 1095
      Height = 300
      TabIndex = 1
      OleObjectBlob = "frmProgramacao.frx":03FB
    End
    Begin TDBTime6Ctl.TDBTime txtHoraFim
      Left = 4200
      Top = 240
      Width = 1095
      Height = 300
      TabIndex = 3
      OleObjectBlob = "frmProgramacao.frx":05D3
    End
    Begin TDBNumber6Ctl.TDBNumber txtVl_Cartela
      Left = 1440
      Top = 720
      Width = 1620
      Height = 315
      TabIndex = 9
      Verb = 14416
      ObjectVerbs = "frmProgramacao.frx":07AB
    End
    Begin TDBNumber6Ctl.TDBNumber txtQt_BolaMaxima
      Left = 4800
      Top = 720
      Width = 1620
      Height = 315
      TabIndex = 13
      Verb = 14416
      ObjectVerbs = "frmProgramacao.frx":0A19
    End
    Begin TDBNumber6Ctl.TDBNumber txtVl_Serie
      Left = 1440
      Top = 1080
      Width = 1620
      Height = 315
      TabIndex = 10
      Verb = 14416
      ObjectVerbs = "frmProgramacao.frx":0C87
    End
    Begin TDBNumber6Ctl.TDBNumber txtVl_Linha
      Left = 1440
      Top = 1440
      Width = 1620
      Height = 315
      TabIndex = 11
      Verb = 14416
      ObjectVerbs = "frmProgramacao.frx":0EF5
    End
    Begin SSDataWidgets_B_OLEDB.SSOleDBCombo cboTipoRodada
      Left = 4800
      Top = 1080
      Width = 1620
      Height = 315
      Tag = "SSDBCombo"
      TabIndex = 14
      OleObjectBlob = "frmProgramacao.frx":1163
    End
    Begin SSDataWidgets_B_OLEDB.SSOleDBCombo cboTipoSerie
      Left = 4800
      Top = 1440
      Width = 1620
      Height = 315
      Tag = "SSOleDBCombo"
      TabIndex = 15
      OleObjectBlob = "frmProgramacao.frx":1344
    End
    Begin TDBNumber6Ctl.TDBNumber txtVl_Bingo
      Left = 1440
      Top = 1800
      Width = 1620
      Height = 315
      TabIndex = 12
      Verb = 14416
      ObjectVerbs = "frmProgramacao.frx":1505
    End
    Begin TDBNumber6Ctl.TDBNumber txtQt_CartJogador
      Left = 4800
      Top = 1800
      Width = 1620
      Height = 315
      TabIndex = 16
      Verb = 14416
      ObjectVerbs = "frmProgramacao.frx":1773
    End
    Begin Threed.SSCommand cmdProcessar
      Left = 5640
      Top = 2520
      Width = 975
      Height = 375
      TabIndex = 17
      OleObjectBlob = "frmProgramacao.frx":19E1
    End
    Begin TDBNumber6Ctl.TDBNumber txtIntervalo
      Left = 4800
      Top = 2250
      Width = 735
      Height = 300
      TabIndex = 18
      OleObjectBlob = "frmProgramacao.frx":1A62
    End
    Begin TDBTime6Ctl.TDBTime txtHr_Inicio
      Left = 2280
      Top = 2280
      Width = 1095
      Height = 300
      TabIndex = 19
      OleObjectBlob = "frmProgramacao.frx":1C5C
    End
    Begin TDBTime6Ctl.TDBTime txtHr_Fim
      Left = 2280
      Top = 2640
      Width = 1095
      Height = 300
      TabIndex = 20
      OleObjectBlob = "frmProgramacao.frx":1E34
    End
    Begin TrueOleDBGrid60.TDBGrid grd
      Left = 0
      Top = 3000
      Width = 6615
      Height = 2175
      Tag = "TDBGrid"
      TabIndex = 32
      OleObjectBlob = "frmProgramacao.frx":200C
    End
    Begin Threed.SSCommand cmdFechar
      Left = 6120
      Top = 5280
      Width = 450
      Height = 375
      TabIndex = 33
      OleObjectBlob = "frmProgramacao.frx":7B9C
    End
    Begin Threed.SSCommand cmdAtualizar
      Left = 5640
      Top = 5280
      Width = 450
      Height = 375
      TabIndex = 34
      OleObjectBlob = "frmProgramacao.frx":7F19
    End
    Begin TDBDate6Ctl.TDBDate txtDataFim
      Left = 2880
      Top = 240
      Width = 1305
      Height = 300
      TabIndex = 2
      OleObjectBlob = "frmProgramacao.frx":859C
    End
    Begin TDBDate6Ctl.TDBDate txtDt_Inicio
      Left = 960
      Top = 2280
      Width = 1305
      Height = 300
      TabIndex = 37
      OleObjectBlob = "frmProgramacao.frx":88BE
    End
    Begin TDBDate6Ctl.TDBDate txtDt_Fim
      Left = 960
      Top = 2640
      Width = 1305
      Height = 300
      TabIndex = 38
      OleObjectBlob = "frmProgramacao.frx":8BE0
    End
    Begin Threed.SSCommand cmdChecaInconsistencia
      Left = 2160
      Top = 5415
      Width = 2415
      Height = 255
      TabIndex = 39
      OleObjectBlob = "frmProgramacao.frx":8F02
    End
    Begin Threed.SSCommand cmdApagar
      Left = 120
      Top = 5280
      Width = 450
      Height = 375
      TabIndex = 40
      OleObjectBlob = "frmProgramacao.frx":8F90
      ToolTipText = "Apagar a programação do período selecionado"
    End
    Begin VB.Label lblQtInconsistencias
      Caption = "Há XXX Inconsistências"
      ForeColor = &H80&
      Left = 600
      Top = 5280
      Width = 1455
      Height = 375
      TabIndex = 41
      Alignment = 2 'Center
      BackStyle = 0 'Transparent
      BeginProperty Font
        Name = "MS Sans Serif"
        Size = 8,25
        Charset = 0
        Weight = 700
        Underline = 0 'False
        Italic = 0 'False
        Strikethrough = 0 'False
      EndProperty
    End
    Begin VB.Line Line1
      X1 = 0
      Y1 = 600
      X2 = 6600
      Y2 = 600
      BorderWidth = 2
    End
    Begin VB.Label Label15
      Caption = "a"
      Left = 2520
      Top = 270
      Width = 375
      Height = 255
      Visible = 0   'False
      TabIndex = 36
      Alignment = 2 'Center
      BackStyle = 0 'Transparent
      BeginProperty Font
        Name = "MS Sans Serif"
        Size = 8,25
        Charset = 0
        Weight = 700
        Underline = 0 'False
        Italic = 0 'False
        Strikethrough = 0 'False
      EndProperty
    End
    Begin VB.Label lblQt_Rodada
      Caption = "X Rodadas"
      ForeColor = &HC00000&
      Left = 2160
      Top = 5205
      Width = 2415
      Height = 255
      TabIndex = 35
      Alignment = 2 'Center
      BackStyle = 0 'Transparent
      BeginProperty Font
        Name = "MS Sans Serif"
        Size = 8,25
        Charset = 0
        Weight = 700
        Underline = 0 'False
        Italic = 0 'False
        Strikethrough = 0 'False
      EndProperty
    End
    Begin VB.Line Line2
      X1 = 120
      Y1 = 2160
      X2 = 6420
      Y2 = 2160
    End
    Begin VB.Label Label5
      Caption = "Valor da Cartela"
      Left = 120
      Top = 720
      Width = 1215
      Height = 255
      TabIndex = 31
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label11
      Caption = "Qt. Bola Máxima"
      Left = 3480
      Top = 720
      Width = 1215
      Height = 255
      TabIndex = 30
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label6
      Caption = "Valor da Série"
      Left = 120
      Top = 1080
      Width = 1095
      Height = 255
      TabIndex = 29
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label7
      Caption = "Valor da Linha"
      Left = 120
      Top = 1440
      Width = 1095
      Height = 255
      TabIndex = 28
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label4
      Caption = "Tipo da Rodada"
      Left = 3480
      Top = 1080
      Width = 1215
      Height = 255
      TabIndex = 27
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label12
      Caption = "Tipo da Série"
      Left = 3480
      Top = 1440
      Width = 1215
      Height = 255
      TabIndex = 26
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label8
      Caption = "Valor do Bingo"
      Left = 120
      Top = 1800
      Width = 1095
      Height = 255
      TabIndex = 25
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label13
      Caption = "Qt. Cart. Jogador"
      Left = 3480
      Top = 1800
      Width = 1215
      Height = 255
      TabIndex = 24
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label2
      Caption = "Hora Inicial"
      Left = 120
      Top = 2320
      Width = 855
      Height = 255
      TabIndex = 23
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label3
      Caption = "Intervalo  a  cada                    minutos"
      Left = 3480
      Top = 2280
      Width = 3015
      Height = 255
      TabIndex = 22
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label9
      Caption = "Hora Final"
      Left = 120
      Top = 2700
      Width = 855
      Height = 255
      TabIndex = 21
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label14
      Caption = "Hora Inicial"
      Left = 2040
      Top = 0
      Width = 855
      Height = 255
      Visible = 0   'False
      TabIndex = 8
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label10
      Caption = "Hora Final"
      Left = 3000
      Top = 30
      Width = 855
      Height = 255
      Visible = 0   'False
      TabIndex = 7
      BackStyle = 0 'Transparent
    End
    Begin VB.Label Label1
      Caption = "Programação de"
      Left = 120
      Top = 30
      Width = 1215
      Height = 255
      TabIndex = 6
      BackStyle = 0 'Transparent
    End
  End
End

Attribute VB_Name = "frmProgramacao"


Private Sub txtVl_Serie_UnknownEvent_11 '49B7D0
  loc_0049B7D0: push ebp
  loc_0049B7D1: mov ebp, esp
  loc_0049B7D3: sub esp, 00000018h
  loc_0049B7D6: push 0040C696h ; __vbaExceptHandler
  loc_0049B7DB: mov eax, fs:[00000000h]
  loc_0049B7E1: push eax
  loc_0049B7E2: mov fs:[00000000h], esp
  loc_0049B7E9: mov eax, 000000CCh
  loc_0049B7EE: call 0040C690h ; __vbaChkstk
  loc_0049B7F3: push ebx
  loc_0049B7F4: push esi
  loc_0049B7F5: push edi
  loc_0049B7F6: mov var_18, esp
  loc_0049B7F9: mov var_14, 00405008h
  loc_0049B800: mov eax, arg_8
  loc_0049B803: and eax, 00000001h
  loc_0049B806: mov var_10, eax
  loc_0049B809: mov ecx, arg_8
  loc_0049B80C: and ecx, FFFFFFFEh
  loc_0049B80F: mov arg_8, ecx
  loc_0049B812: mov var_C, 00000000h
  loc_0049B819: mov edx, arg_8
  loc_0049B81C: mov eax, [edx]
  loc_0049B81E: mov ecx, arg_8
  loc_0049B821: push ecx
  loc_0049B822: call [eax+00000004h]
  loc_0049B825: mov var_4, 00000001h
  loc_0049B82C: mov var_4, 00000002h
  loc_0049B833: push 00000001h
  loc_0049B835: call [004010F8h] ; __vbaOnError
  loc_0049B83B: mov var_4, 00000004h
  loc_0049B842: mov edx, arg_C
  loc_0049B845: push edx
  loc_0049B846: mov eax, arg_8
  loc_0049B849: mov ecx, [eax]
  loc_0049B84B: mov edx, arg_8
  loc_0049B84E: push edx
  loc_0049B84F: call [ecx+0000072Ch]
  loc_0049B855: mov var_B8, eax
  loc_0049B85B: cmp var_B8, 00000000h
  loc_0049B862: jge 0049B887h
  loc_0049B864: push 0000072Ch
  loc_0049B869: push 0041CE4Ch
  loc_0049B86E: mov eax, arg_8
  loc_0049B871: push eax
  loc_0049B872: mov ecx, var_B8
  loc_0049B878: push ecx
  loc_0049B879: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049B87F: mov var_E0, eax
  loc_0049B885: jmp 0049B891h
  loc_0049B887: mov var_E0, 00000000h
  loc_0049B891: jmp 0049BA93h
  loc_0049B896: mov var_4, 00000007h
  loc_0049B89D: mov edx, 0041A04Ch ; "txtVl_Serie_KeyPress"
  loc_0049B8A2: lea ecx, var_28
  loc_0049B8A5: call [004012B8h] ; __vbaStrCopy
  loc_0049B8AB: mov edx, 00418510h ; "frmProgramacao"
  loc_0049B8B0: lea ecx, var_24
  loc_0049B8B3: call [004012B8h] ; __vbaStrCopy
  loc_0049B8B9: lea edx, var_28
  loc_0049B8BC: push edx
  loc_0049B8BD: lea eax, var_24
  loc_0049B8C0: push eax
  loc_0049B8C1: call 004D89D0h
  loc_0049B8C6: mov var_C8, eax
  loc_0049B8CC: lea ecx, var_28
  loc_0049B8CF: push ecx
  loc_0049B8D0: lea edx, var_24
  loc_0049B8D3: push edx
  loc_0049B8D4: push 00000002h
  loc_0049B8D6: call [004012C8h] ; __vbaFreeStrList
  loc_0049B8DC: add esp, 0000000Ch
  loc_0049B8DF: mov eax, var_C8
  loc_0049B8E5: mov var_E4, eax
  loc_0049B8EB: cmp var_E4, 00000003h
  loc_0049B8F2: jz 0049B918h
  loc_0049B8F4: cmp var_E4, 00000004h
  loc_0049B8FB: jz 0049BA73h
  loc_0049B901: cmp var_E4, 00000005h
  loc_0049B908: jz 0049BA84h
  loc_0049B90E: jmp 0049BA93h
  loc_0049B913: jmp 0049BA93h
  loc_0049B918: mov var_4, 00000009h
  loc_0049B91F: call [004012DCh] ; rtcErrObj
  loc_0049B925: push eax
  loc_0049B926: lea ecx, var_30
  loc_0049B929: push ecx
  loc_0049B92A: call [004010FCh] ; __vbaObjSet
  loc_0049B930: mov var_C0, eax
  loc_0049B936: mov var_68, 80020004h
  loc_0049B93D: mov var_70, 0000000Ah
  loc_0049B944: mov var_58, 80020004h
  loc_0049B94B: mov var_60, 0000000Ah
  loc_0049B952: mov var_48, 80020004h
  loc_0049B959: mov var_50, 0000000Ah
  loc_0049B960: mov var_38, 80020004h
  loc_0049B967: mov var_40, 0000000Ah
  loc_0049B96E: call [004012DCh] ; rtcErrObj
  loc_0049B974: push eax
  loc_0049B975: lea edx, var_2C
  loc_0049B978: push edx
  loc_0049B979: call [004010FCh] ; __vbaObjSet
  loc_0049B97F: mov var_B8, eax
  loc_0049B985: lea eax, var_B4
  loc_0049B98B: push eax
  loc_0049B98C: mov ecx, var_B8
  loc_0049B992: mov edx, [ecx]
  loc_0049B994: mov eax, var_B8
  loc_0049B99A: push eax
  loc_0049B99B: call [edx+0000001Ch]
  loc_0049B99E: fnclex
  loc_0049B9A0: mov var_BC, eax
  loc_0049B9A6: cmp var_BC, 00000000h
  loc_0049B9AD: jge 0049B9D2h
  loc_0049B9AF: push 0000001Ch
  loc_0049B9B1: push 004188D4h
  loc_0049B9B6: mov ecx, var_B8
  loc_0049B9BC: push ecx
  loc_0049B9BD: mov edx, var_BC
  loc_0049B9C3: push edx
  loc_0049B9C4: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049B9CA: mov var_E8, eax
  loc_0049B9D0: jmp 0049B9DCh
  loc_0049B9D2: mov var_E8, 00000000h
  loc_0049B9DC: lea eax, var_70
  loc_0049B9DF: push eax
  loc_0049B9E0: lea ecx, var_60
  loc_0049B9E3: push ecx
  loc_0049B9E4: lea edx, var_50
  loc_0049B9E7: push edx
  loc_0049B9E8: lea eax, var_40
  loc_0049B9EB: push eax
  loc_0049B9EC: mov ecx, var_B4
  loc_0049B9F2: push ecx
  loc_0049B9F3: mov edx, var_C0
  loc_0049B9F9: mov eax, [edx]
  loc_0049B9FB: mov ecx, var_C0
  loc_0049BA01: push ecx
  loc_0049BA02: call [eax+00000044h]
  loc_0049BA05: fnclex
  loc_0049BA07: mov var_C4, eax
  loc_0049BA0D: cmp var_C4, 00000000h
  loc_0049BA14: jge 0049BA39h
  loc_0049BA16: push 00000044h
  loc_0049BA18: push 004188D4h
  loc_0049BA1D: mov edx, var_C0
  loc_0049BA23: push edx
  loc_0049BA24: mov eax, var_C4
  loc_0049BA2A: push eax
  loc_0049BA2B: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049BA31: mov var_EC, eax
  loc_0049BA37: jmp 0049BA43h
  loc_0049BA39: mov var_EC, 00000000h
  loc_0049BA43: lea ecx, var_30
  loc_0049BA46: push ecx
  loc_0049BA47: lea edx, var_2C
  loc_0049BA4A: push edx
  loc_0049BA4B: push 00000002h
  loc_0049BA4D: call [00401058h] ; __vbaFreeObjList
  loc_0049BA53: add esp, 0000000Ch
  loc_0049BA56: lea eax, var_70
  loc_0049BA59: push eax
  loc_0049BA5A: lea ecx, var_60
  loc_0049BA5D: push ecx
  loc_0049BA5E: lea edx, var_50
  loc_0049BA61: push edx
  loc_0049BA62: lea eax, var_40
  loc_0049BA65: push eax
  loc_0049BA66: push 00000004h
  loc_0049BA68: call [0040104Ch] ; __vbaFreeVarList
  loc_0049BA6E: add esp, 00000014h
  loc_0049BA71: jmp 0049BA93h
  loc_0049BA73: mov var_4, 0000000Bh
  loc_0049BA7A: push FFFFFFFEh
  loc_0049BA7C: call [0040107Ch] ; __vbaResume
  loc_0049BA82: jmp 0049BA93h
  loc_0049BA84: mov var_4, 0000000Dh
  loc_0049BA8B: push FFFFFFFFh
  loc_0049BA8D: call [0040107Ch] ; __vbaResume
  loc_0049BA93: call [004010E0h] ; __vbaExitProc
  loc_0049BA99: push 0049BAE3h
  loc_0049BA9E: jmp 0049BAE2h
  loc_0049BAA0: lea ecx, var_28
  loc_0049BAA3: push ecx
  loc_0049BAA4: lea edx, var_24
  loc_0049BAA7: push edx
  loc_0049BAA8: push 00000002h
  loc_0049BAAA: call [004012C8h] ; __vbaFreeStrList
  loc_0049BAB0: add esp, 0000000Ch
  loc_0049BAB3: lea eax, var_30
  loc_0049BAB6: push eax
  loc_0049BAB7: lea ecx, var_2C
  loc_0049BABA: push ecx
  loc_0049BABB: push 00000002h
  loc_0049BABD: call [00401058h] ; __vbaFreeObjList
  loc_0049BAC3: add esp, 0000000Ch
  loc_0049BAC6: lea edx, var_70
  loc_0049BAC9: push edx
  loc_0049BACA: lea eax, var_60
  loc_0049BACD: push eax
  loc_0049BACE: lea ecx, var_50
  loc_0049BAD1: push ecx
  loc_0049BAD2: lea edx, var_40
  loc_0049BAD5: push edx
  loc_0049BAD6: push 00000004h
  loc_0049BAD8: call [0040104Ch] ; __vbaFreeVarList
  loc_0049BADE: add esp, 00000014h
  loc_0049BAE1: ret
  loc_0049BAE2: ret
  loc_0049BAE3: mov eax, arg_8
  loc_0049BAE6: mov ecx, [eax]
  loc_0049BAE8: mov edx, arg_8
  loc_0049BAEB: push edx
  loc_0049BAEC: call [ecx+00000008h]
  loc_0049BAEF: mov eax, var_10
  loc_0049BAF2: mov ecx, var_20
  loc_0049BAF5: mov fs:[00000000h], ecx
  loc_0049BAFC: pop edi
  loc_0049BAFD: pop esi
  loc_0049BAFE: pop ebx
  loc_0049BAFF: mov esp, ebp
  loc_0049BB01: pop ebp
  loc_0049BB02: retn 0008h
End Sub

Private Sub txtVl_Linha_UnknownEvent_11 '49B490
  loc_0049B490: push ebp
  loc_0049B491: mov ebp, esp
  loc_0049B493: sub esp, 00000018h
  loc_0049B496: push 0040C696h ; __vbaExceptHandler
  loc_0049B49B: mov eax, fs:[00000000h]
  loc_0049B4A1: push eax
  loc_0049B4A2: mov fs:[00000000h], esp
  loc_0049B4A9: mov eax, 000000CCh
  loc_0049B4AE: call 0040C690h ; __vbaChkstk
  loc_0049B4B3: push ebx
  loc_0049B4B4: push esi
  loc_0049B4B5: push edi
  loc_0049B4B6: mov var_18, esp
  loc_0049B4B9: mov var_14, 00404F68h
  loc_0049B4C0: mov eax, arg_8
  loc_0049B4C3: and eax, 00000001h
  loc_0049B4C6: mov var_10, eax
  loc_0049B4C9: mov ecx, arg_8
  loc_0049B4CC: and ecx, FFFFFFFEh
  loc_0049B4CF: mov arg_8, ecx
  loc_0049B4D2: mov var_C, 00000000h
  loc_0049B4D9: mov edx, arg_8
  loc_0049B4DC: mov eax, [edx]
  loc_0049B4DE: mov ecx, arg_8
  loc_0049B4E1: push ecx
  loc_0049B4E2: call [eax+00000004h]
  loc_0049B4E5: mov var_4, 00000001h
  loc_0049B4EC: mov var_4, 00000002h
  loc_0049B4F3: push 00000001h
  loc_0049B4F5: call [004010F8h] ; __vbaOnError
  loc_0049B4FB: mov var_4, 00000004h
  loc_0049B502: mov edx, arg_C
  loc_0049B505: push edx
  loc_0049B506: mov eax, arg_8
  loc_0049B509: mov ecx, [eax]
  loc_0049B50B: mov edx, arg_8
  loc_0049B50E: push edx
  loc_0049B50F: call [ecx+0000072Ch]
  loc_0049B515: mov var_B8, eax
  loc_0049B51B: cmp var_B8, 00000000h
  loc_0049B522: jge 0049B547h
  loc_0049B524: push 0000072Ch
  loc_0049B529: push 0041CE4Ch
  loc_0049B52E: mov eax, arg_8
  loc_0049B531: push eax
  loc_0049B532: mov ecx, var_B8
  loc_0049B538: push ecx
  loc_0049B539: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049B53F: mov var_E0, eax
  loc_0049B545: jmp 0049B551h
  loc_0049B547: mov var_E0, 00000000h
  loc_0049B551: jmp 0049B753h
  loc_0049B556: mov var_4, 00000007h
  loc_0049B55D: mov edx, 0041A01Ch ; "txtVl_Linha_KeyPress"
  loc_0049B562: lea ecx, var_28
  loc_0049B565: call [004012B8h] ; __vbaStrCopy
  loc_0049B56B: mov edx, 00418510h ; "frmProgramacao"
  loc_0049B570: lea ecx, var_24
  loc_0049B573: call [004012B8h] ; __vbaStrCopy
  loc_0049B579: lea edx, var_28
  loc_0049B57C: push edx
  loc_0049B57D: lea eax, var_24
  loc_0049B580: push eax
  loc_0049B581: call 004D89D0h
  loc_0049B586: mov var_C8, eax
  loc_0049B58C: lea ecx, var_28
  loc_0049B58F: push ecx
  loc_0049B590: lea edx, var_24
  loc_0049B593: push edx
  loc_0049B594: push 00000002h
  loc_0049B596: call [004012C8h] ; __vbaFreeStrList
  loc_0049B59C: add esp, 0000000Ch
  loc_0049B59F: mov eax, var_C8
  loc_0049B5A5: mov var_E4, eax
  loc_0049B5AB: cmp var_E4, 00000003h
  loc_0049B5B2: jz 0049B5D8h
  loc_0049B5B4: cmp var_E4, 00000004h
  loc_0049B5BB: jz 0049B733h
  loc_0049B5C1: cmp var_E4, 00000005h
  loc_0049B5C8: jz 0049B744h
  loc_0049B5CE: jmp 0049B753h
  loc_0049B5D3: jmp 0049B753h
  loc_0049B5D8: mov var_4, 00000009h
  loc_0049B5DF: call [004012DCh] ; rtcErrObj
  loc_0049B5E5: push eax
  loc_0049B5E6: lea ecx, var_30
  loc_0049B5E9: push ecx
  loc_0049B5EA: call [004010FCh] ; __vbaObjSet
  loc_0049B5F0: mov var_C0, eax
  loc_0049B5F6: mov var_68, 80020004h
  loc_0049B5FD: mov var_70, 0000000Ah
  loc_0049B604: mov var_58, 80020004h
  loc_0049B60B: mov var_60, 0000000Ah
  loc_0049B612: mov var_48, 80020004h
  loc_0049B619: mov var_50, 0000000Ah
  loc_0049B620: mov var_38, 80020004h
  loc_0049B627: mov var_40, 0000000Ah
  loc_0049B62E: call [004012DCh] ; rtcErrObj
  loc_0049B634: push eax
  loc_0049B635: lea edx, var_2C
  loc_0049B638: push edx
  loc_0049B639: call [004010FCh] ; __vbaObjSet
  loc_0049B63F: mov var_B8, eax
  loc_0049B645: lea eax, var_B4
  loc_0049B64B: push eax
  loc_0049B64C: mov ecx, var_B8
  loc_0049B652: mov edx, [ecx]
  loc_0049B654: mov eax, var_B8
  loc_0049B65A: push eax
  loc_0049B65B: call [edx+0000001Ch]
  loc_0049B65E: fnclex
  loc_0049B660: mov var_BC, eax
  loc_0049B666: cmp var_BC, 00000000h
  loc_0049B66D: jge 0049B692h
  loc_0049B66F: push 0000001Ch
  loc_0049B671: push 004188D4h
  loc_0049B676: mov ecx, var_B8
  loc_0049B67C: push ecx
  loc_0049B67D: mov edx, var_BC
  loc_0049B683: push edx
  loc_0049B684: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049B68A: mov var_E8, eax
  loc_0049B690: jmp 0049B69Ch
  loc_0049B692: mov var_E8, 00000000h
  loc_0049B69C: lea eax, var_70
  loc_0049B69F: push eax
  loc_0049B6A0: lea ecx, var_60
  loc_0049B6A3: push ecx
  loc_0049B6A4: lea edx, var_50
  loc_0049B6A7: push edx
  loc_0049B6A8: lea eax, var_40
  loc_0049B6AB: push eax
  loc_0049B6AC: mov ecx, var_B4
  loc_0049B6B2: push ecx
  loc_0049B6B3: mov edx, var_C0
  loc_0049B6B9: mov eax, [edx]
  loc_0049B6BB: mov ecx, var_C0
  loc_0049B6C1: push ecx
  loc_0049B6C2: call [eax+00000044h]
  loc_0049B6C5: fnclex
  loc_0049B6C7: mov var_C4, eax
  loc_0049B6CD: cmp var_C4, 00000000h
  loc_0049B6D4: jge 0049B6F9h
  loc_0049B6D6: push 00000044h
  loc_0049B6D8: push 004188D4h
  loc_0049B6DD: mov edx, var_C0
  loc_0049B6E3: push edx
  loc_0049B6E4: mov eax, var_C4
  loc_0049B6EA: push eax
  loc_0049B6EB: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049B6F1: mov var_EC, eax
  loc_0049B6F7: jmp 0049B703h
  loc_0049B6F9: mov var_EC, 00000000h
  loc_0049B703: lea ecx, var_30
  loc_0049B706: push ecx
  loc_0049B707: lea edx, var_2C
  loc_0049B70A: push edx
  loc_0049B70B: push 00000002h
  loc_0049B70D: call [00401058h] ; __vbaFreeObjList
  loc_0049B713: add esp, 0000000Ch
  loc_0049B716: lea eax, var_70
  loc_0049B719: push eax
  loc_0049B71A: lea ecx, var_60
  loc_0049B71D: push ecx
  loc_0049B71E: lea edx, var_50
  loc_0049B721: push edx
  loc_0049B722: lea eax, var_40
  loc_0049B725: push eax
  loc_0049B726: push 00000004h
  loc_0049B728: call [0040104Ch] ; __vbaFreeVarList
  loc_0049B72E: add esp, 00000014h
  loc_0049B731: jmp 0049B753h
  loc_0049B733: mov var_4, 0000000Bh
  loc_0049B73A: push FFFFFFFEh
  loc_0049B73C: call [0040107Ch] ; __vbaResume
  loc_0049B742: jmp 0049B753h
  loc_0049B744: mov var_4, 0000000Dh
  loc_0049B74B: push FFFFFFFFh
  loc_0049B74D: call [0040107Ch] ; __vbaResume
  loc_0049B753: call [004010E0h] ; __vbaExitProc
  loc_0049B759: push 0049B7A3h
  loc_0049B75E: jmp 0049B7A2h
  loc_0049B760: lea ecx, var_28
  loc_0049B763: push ecx
  loc_0049B764: lea edx, var_24
  loc_0049B767: push edx
  loc_0049B768: push 00000002h
  loc_0049B76A: call [004012C8h] ; __vbaFreeStrList
  loc_0049B770: add esp, 0000000Ch
  loc_0049B773: lea eax, var_30
  loc_0049B776: push eax
  loc_0049B777: lea ecx, var_2C
  loc_0049B77A: push ecx
  loc_0049B77B: push 00000002h
  loc_0049B77D: call [00401058h] ; __vbaFreeObjList
  loc_0049B783: add esp, 0000000Ch
  loc_0049B786: lea edx, var_70
  loc_0049B789: push edx
  loc_0049B78A: lea eax, var_60
  loc_0049B78D: push eax
  loc_0049B78E: lea ecx, var_50
  loc_0049B791: push ecx
  loc_0049B792: lea edx, var_40
  loc_0049B795: push edx
  loc_0049B796: push 00000004h
  loc_0049B798: call [0040104Ch] ; __vbaFreeVarList
  loc_0049B79E: add esp, 00000014h
  loc_0049B7A1: ret
  loc_0049B7A2: ret
  loc_0049B7A3: mov eax, arg_8
  loc_0049B7A6: mov ecx, [eax]
  loc_0049B7A8: mov edx, arg_8
  loc_0049B7AB: push edx
  loc_0049B7AC: call [ecx+00000008h]
  loc_0049B7AF: mov eax, var_10
  loc_0049B7B2: mov ecx, var_20
  loc_0049B7B5: mov fs:[00000000h], ecx
  loc_0049B7BC: pop edi
  loc_0049B7BD: pop esi
  loc_0049B7BE: pop ebx
  loc_0049B7BF: mov esp, ebp
  loc_0049B7C1: pop ebp
  loc_0049B7C2: retn 0008h
End Sub

Private Sub cmdApagar_UnknownEvent_9 '490F00
  loc_00490F00: push ebp
  loc_00490F01: mov ebp, esp
  loc_00490F03: sub esp, 00000018h
  loc_00490F06: push 0040C696h ; __vbaExceptHandler
  loc_00490F0B: mov eax, fs:[00000000h]
  loc_00490F11: push eax
  loc_00490F12: mov fs:[00000000h], esp
  loc_00490F19: mov eax, 000000DCh
  loc_00490F1E: call 0040C690h ; __vbaChkstk
  loc_00490F23: push ebx
  loc_00490F24: push esi
  loc_00490F25: push edi
  loc_00490F26: mov var_18, esp
  loc_00490F29: mov var_14, 00403EB8h
  loc_00490F30: mov eax, arg_8
  loc_00490F33: and eax, 00000001h
  loc_00490F36: mov var_10, eax
  loc_00490F39: mov ecx, arg_8
  loc_00490F3C: and ecx, FFFFFFFEh
  loc_00490F3F: mov arg_8, ecx
  loc_00490F42: mov var_C, 00000000h
  loc_00490F49: mov edx, arg_8
  loc_00490F4C: mov eax, [edx]
  loc_00490F4E: mov ecx, arg_8
  loc_00490F51: push ecx
  loc_00490F52: call [eax+00000004h]
  loc_00490F55: mov var_4, 00000001h
  loc_00490F5C: mov var_4, 00000002h
  loc_00490F63: push 00000001h
  loc_00490F65: call [004010F8h] ; __vbaOnError
  loc_00490F6B: mov var_4, 00000004h
  loc_00490F72: call [00401270h] ; rtcBeep
  loc_00490F78: mov var_4, 00000006h
  loc_00490F7F: mov var_68, 80020004h
  loc_00490F86: mov var_70, 0000000Ah
  loc_00490F8D: mov var_58, 80020004h
  loc_00490F94: mov var_60, 0000000Ah
  loc_00490F9B: mov var_88, 0041CFE8h ; "Programação Diária"
  loc_00490FA5: mov var_90, 00000008h
  loc_00490FAF: lea edx, var_90
  loc_00490FB5: lea ecx, var_50
  loc_00490FB8: call [0040130Ch] ; __vbaVarDup
  loc_00490FBE: mov var_78, 0041CF9Ch ; "Confirma exclusão da programação ?"
  loc_00490FC5: mov var_80, 00000008h
  loc_00490FCC: lea edx, var_80
  loc_00490FCF: lea ecx, var_40
  loc_00490FD2: call [0040130Ch] ; __vbaVarDup
  loc_00490FD8: lea edx, var_70
  loc_00490FDB: push edx
  loc_00490FDC: lea eax, var_60
  loc_00490FDF: push eax
  loc_00490FE0: lea ecx, var_50
  loc_00490FE3: push ecx
  loc_00490FE4: push 00000124h
  loc_00490FE9: lea edx, var_40
  loc_00490FEC: push edx
  loc_00490FED: call [004010F4h] ; rtcMsgBox
  loc_00490FF3: xor ecx, ecx
  loc_00490FF5: cmp eax, 00000006h
  loc_00490FF8: setz cl
  loc_00490FFB: neg ecx
  loc_00490FFD: mov var_C8, cx
  loc_00491004: lea edx, var_70
  loc_00491007: push edx
  loc_00491008: lea eax, var_60
  loc_0049100B: push eax
  loc_0049100C: lea ecx, var_50
  loc_0049100F: push ecx
  loc_00491010: lea edx, var_40
  loc_00491013: push edx
  loc_00491014: push 00000004h
  loc_00491016: call [0040104Ch] ; __vbaFreeVarList
  loc_0049101C: add esp, 00000014h
  loc_0049101F: movsx eax, var_C8
  loc_00491026: test eax, eax
  loc_00491028: jz 00491172h
  loc_0049102E: mov var_4, 00000008h
  loc_00491035: mov var_90, 00000000h
  loc_0049103F: lea ecx, var_90
  loc_00491045: push ecx
  loc_00491046: call [00401278h] ; __vbaDateVar
  loc_0049104C: fstp real8 ptr var_C4
  loc_00491052: mov var_80, 00000000h
  loc_00491059: lea edx, var_80
  loc_0049105C: push edx
  loc_0049105D: call [00401278h] ; __vbaDateVar
  loc_00491063: fstp real8 ptr var_BC
  loc_00491069: lea eax, var_C4
  loc_0049106F: push eax
  loc_00491070: lea ecx, var_BC
  loc_00491076: push ecx
  loc_00491077: mov edx, arg_8
  loc_0049107A: mov eax, [edx]
  loc_0049107C: mov ecx, arg_8
  loc_0049107F: push ecx
  loc_00491080: call [eax+00000738h]
  loc_00491086: mov var_4, 0000000Ah
  loc_0049108D: mov edx, arg_8
  loc_00491090: mov eax, [edx]
  loc_00491092: mov ecx, arg_8
  loc_00491095: push ecx
  loc_00491096: call [eax+000002FCh]
  loc_0049109C: push eax
  loc_0049109D: lea edx, var_2C
  loc_004910A0: push edx
  loc_004910A1: call [004010FCh] ; __vbaObjSet
  loc_004910A7: mov var_C8, eax
  loc_004910AD: push 00418F58h
  loc_004910B2: mov eax, var_C8
  loc_004910B8: mov ecx, [eax]
  loc_004910BA: mov edx, var_C8
  loc_004910C0: push edx
  loc_004910C1: call [ecx+00000054h]
  loc_004910C4: fnclex
  loc_004910C6: mov var_CC, eax
  loc_004910CC: cmp var_CC, 00000000h
  loc_004910D3: jge 004910F8h
  loc_004910D5: push 00000054h
  loc_004910D7: push 00419F6Ch
  loc_004910DC: mov eax, var_C8
  loc_004910E2: push eax
  loc_004910E3: mov ecx, var_CC
  loc_004910E9: push ecx
  loc_004910EA: call [004010A8h] ; __vbaHresultCheckObj
  loc_004910F0: mov var_F0, eax
  loc_004910F6: jmp 00491102h
  loc_004910F8: mov var_F0, 00000000h
  loc_00491102: lea ecx, var_2C
  loc_00491105: call [004013ACh] ; __vbaFreeObj
  loc_0049110B: mov var_4, 0000000Ch
  loc_00491112: mov var_78, FFFFFFFFh
  loc_00491119: mov var_80, 0000000Bh
  loc_00491120: mov eax, 00000010h
  loc_00491125: call 0040C690h ; __vbaChkstk
  loc_0049112A: mov edx, esp
  loc_0049112C: mov eax, var_80
  loc_0049112F: mov [edx], eax
  loc_00491131: mov ecx, var_7C
  loc_00491134: mov [edx+00000004h], ecx
  loc_00491137: mov eax, var_78
  loc_0049113A: mov [edx+00000008h], eax
  loc_0049113D: mov ecx, var_74
  loc_00491140: mov [edx+0000000Ch], ecx
  loc_00491143: push 8001000Dh
  loc_00491148: mov edx, arg_8
  loc_0049114B: mov eax, [edx]
  loc_0049114D: mov ecx, arg_8
  loc_00491150: push ecx
  loc_00491151: call [eax+00000394h]
  loc_00491157: push eax
  loc_00491158: lea edx, var_2C
  loc_0049115B: push edx
  loc_0049115C: call [004010FCh] ; __vbaObjSet
  loc_00491162: push eax
  loc_00491163: call [0040137Ch] ; __vbaLateIdSt
  loc_00491169: lea ecx, var_2C
  loc_0049116C: call [004013ACh] ; __vbaFreeObj
  loc_00491172: jmp 00491374h
  loc_00491177: mov var_4, 00000011h
  loc_0049117E: mov edx, 0041CF78h ; "cmdApagar_Click"
  loc_00491183: lea ecx, var_28
  loc_00491186: call [004012B8h] ; __vbaStrCopy
  loc_0049118C: mov edx, 00418510h ; "frmProgramacao"
  loc_00491191: lea ecx, var_24
  loc_00491194: call [004012B8h] ; __vbaStrCopy
  loc_0049119A: lea eax, var_28
  loc_0049119D: push eax
  loc_0049119E: lea ecx, var_24
  loc_004911A1: push ecx
  loc_004911A2: call 004D89D0h
  loc_004911A7: mov var_D8, eax
  loc_004911AD: lea edx, var_28
  loc_004911B0: push edx
  loc_004911B1: lea eax, var_24
  loc_004911B4: push eax
  loc_004911B5: push 00000002h
  loc_004911B7: call [004012C8h] ; __vbaFreeStrList
  loc_004911BD: add esp, 0000000Ch
  loc_004911C0: mov ecx, var_D8
  loc_004911C6: mov var_F4, ecx
  loc_004911CC: cmp var_F4, 00000003h
  loc_004911D3: jz 004911F9h
  loc_004911D5: cmp var_F4, 00000004h
  loc_004911DC: jz 00491354h
  loc_004911E2: cmp var_F4, 00000005h
  loc_004911E9: jz 00491365h
  loc_004911EF: jmp 00491374h
  loc_004911F4: jmp 00491374h
  loc_004911F9: mov var_4, 00000013h
  loc_00491200: call [004012DCh] ; rtcErrObj
  loc_00491206: push eax
  loc_00491207: lea edx, var_30
  loc_0049120A: push edx
  loc_0049120B: call [004010FCh] ; __vbaObjSet
  loc_00491211: mov var_D0, eax
  loc_00491217: mov var_68, 80020004h
  loc_0049121E: mov var_70, 0000000Ah
  loc_00491225: mov var_58, 80020004h
  loc_0049122C: mov var_60, 0000000Ah
  loc_00491233: mov var_48, 80020004h
  loc_0049123A: mov var_50, 0000000Ah
  loc_00491241: mov var_38, 80020004h
  loc_00491248: mov var_40, 0000000Ah
  loc_0049124F: call [004012DCh] ; rtcErrObj
  loc_00491255: push eax
  loc_00491256: lea eax, var_2C
  loc_00491259: push eax
  loc_0049125A: call [004010FCh] ; __vbaObjSet
  loc_00491260: mov var_C8, eax
  loc_00491266: lea ecx, var_B4
  loc_0049126C: push ecx
  loc_0049126D: mov edx, var_C8
  loc_00491273: mov eax, [edx]
  loc_00491275: mov ecx, var_C8
  loc_0049127B: push ecx
  loc_0049127C: call [eax+0000001Ch]
  loc_0049127F: fnclex
  loc_00491281: mov var_CC, eax
  loc_00491287: cmp var_CC, 00000000h
  loc_0049128E: jge 004912B3h
  loc_00491290: push 0000001Ch
  loc_00491292: push 004188D4h
  loc_00491297: mov edx, var_C8
  loc_0049129D: push edx
  loc_0049129E: mov eax, var_CC
  loc_004912A4: push eax
  loc_004912A5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004912AB: mov var_F8, eax
  loc_004912B1: jmp 004912BDh
  loc_004912B3: mov var_F8, 00000000h
  loc_004912BD: lea ecx, var_70
  loc_004912C0: push ecx
  loc_004912C1: lea edx, var_60
  loc_004912C4: push edx
  loc_004912C5: lea eax, var_50
  loc_004912C8: push eax
  loc_004912C9: lea ecx, var_40
  loc_004912CC: push ecx
  loc_004912CD: mov edx, var_B4
  loc_004912D3: push edx
  loc_004912D4: mov eax, var_D0
  loc_004912DA: mov ecx, [eax]
  loc_004912DC: mov edx, var_D0
  loc_004912E2: push edx
  loc_004912E3: call [ecx+00000044h]
  loc_004912E6: fnclex
  loc_004912E8: mov var_D4, eax
  loc_004912EE: cmp var_D4, 00000000h
  loc_004912F5: jge 0049131Ah
  loc_004912F7: push 00000044h
  loc_004912F9: push 004188D4h
  loc_004912FE: mov eax, var_D0
  loc_00491304: push eax
  loc_00491305: mov ecx, var_D4
  loc_0049130B: push ecx
  loc_0049130C: call [004010A8h] ; __vbaHresultCheckObj
  loc_00491312: mov var_FC, eax
  loc_00491318: jmp 00491324h
  loc_0049131A: mov var_FC, 00000000h
  loc_00491324: lea edx, var_30
  loc_00491327: push edx
  loc_00491328: lea eax, var_2C
  loc_0049132B: push eax
  loc_0049132C: push 00000002h
  loc_0049132E: call [00401058h] ; __vbaFreeObjList
  loc_00491334: add esp, 0000000Ch
  loc_00491337: lea ecx, var_70
  loc_0049133A: push ecx
  loc_0049133B: lea edx, var_60
  loc_0049133E: push edx
  loc_0049133F: lea eax, var_50
  loc_00491342: push eax
  loc_00491343: lea ecx, var_40
  loc_00491346: push ecx
  loc_00491347: push 00000004h
  loc_00491349: call [0040104Ch] ; __vbaFreeVarList
  loc_0049134F: add esp, 00000014h
  loc_00491352: jmp 00491374h
  loc_00491354: mov var_4, 00000015h
  loc_0049135B: push FFFFFFFEh
  loc_0049135D: call [0040107Ch] ; __vbaResume
  loc_00491363: jmp 00491374h
  loc_00491365: mov var_4, 00000017h
  loc_0049136C: push FFFFFFFFh
  loc_0049136E: call [0040107Ch] ; __vbaResume
  loc_00491374: call [004010E0h] ; __vbaExitProc
  loc_0049137A: fwait
  loc_0049137B: push 004913C5h
  loc_00491380: jmp 004913C4h
  loc_00491382: lea edx, var_28
  loc_00491385: push edx
  loc_00491386: lea eax, var_24
  loc_00491389: push eax
  loc_0049138A: push 00000002h
  loc_0049138C: call [004012C8h] ; __vbaFreeStrList
  loc_00491392: add esp, 0000000Ch
  loc_00491395: lea ecx, var_30
  loc_00491398: push ecx
  loc_00491399: lea edx, var_2C
  loc_0049139C: push edx
  loc_0049139D: push 00000002h
  loc_0049139F: call [00401058h] ; __vbaFreeObjList
  loc_004913A5: add esp, 0000000Ch
  loc_004913A8: lea eax, var_70
  loc_004913AB: push eax
  loc_004913AC: lea ecx, var_60
  loc_004913AF: push ecx
  loc_004913B0: lea edx, var_50
  loc_004913B3: push edx
  loc_004913B4: lea eax, var_40
  loc_004913B7: push eax
  loc_004913B8: push 00000004h
  loc_004913BA: call [0040104Ch] ; __vbaFreeVarList
  loc_004913C0: add esp, 00000014h
  loc_004913C3: ret
  loc_004913C4: ret
  loc_004913C5: mov ecx, arg_8
  loc_004913C8: mov edx, [ecx]
  loc_004913CA: mov eax, arg_8
  loc_004913CD: push eax
  loc_004913CE: call [edx+00000008h]
  loc_004913D1: mov eax, var_10
  loc_004913D4: mov ecx, var_20
  loc_004913D7: mov fs:[00000000h], ecx
  loc_004913DE: pop edi
  loc_004913DF: pop esi
  loc_004913E0: pop ebx
  loc_004913E1: mov esp, ebp
  loc_004913E3: pop ebp
  loc_004913E4: retn 0004h
End Sub

Private Sub cmdProcessar_UnknownEvent_9 '494DD0
  loc_00494DD0: push ebp
  loc_00494DD1: mov ebp, esp
  loc_00494DD3: sub esp, 00000018h
  loc_00494DD6: push 0040C696h ; __vbaExceptHandler
  loc_00494DDB: mov eax, fs:[00000000h]
  loc_00494DE1: push eax
  loc_00494DE2: mov fs:[00000000h], esp
  loc_00494DE9: mov eax, 00000170h
  loc_00494DEE: call 0040C690h ; __vbaChkstk
  loc_00494DF3: push ebx
  loc_00494DF4: push esi
  loc_00494DF5: push edi
  loc_00494DF6: mov var_18, esp
  loc_00494DF9: mov var_14, 00404408h
  loc_00494E00: mov eax, arg_8
  loc_00494E03: and eax, 00000001h
  loc_00494E06: mov var_10, eax
  loc_00494E09: mov ecx, arg_8
  loc_00494E0C: and ecx, FFFFFFFEh
  loc_00494E0F: mov arg_8, ecx
  loc_00494E12: mov var_C, 00000000h
  loc_00494E19: mov edx, arg_8
  loc_00494E1C: mov eax, [edx]
  loc_00494E1E: mov ecx, arg_8
  loc_00494E21: push ecx
  loc_00494E22: call [eax+00000004h]
  loc_00494E25: mov var_4, 00000001h
  loc_00494E2C: mov var_4, 00000002h
  loc_00494E33: push 00000001h
  loc_00494E35: call [004010F8h] ; __vbaOnError
  loc_00494E3B: mov var_4, 00000005h
  loc_00494E42: mov var_C4, 0041961Ch
  loc_00494E4C: mov var_CC, 00000008h
  loc_00494E56: push 00000000h
  loc_00494E58: push 00000000h
  loc_00494E5A: mov edx, arg_8
  loc_00494E5D: mov eax, [edx]
  loc_00494E5F: mov ecx, arg_8
  loc_00494E62: push ecx
  loc_00494E63: call [eax+0000039Ch]
  loc_00494E69: push eax
  loc_00494E6A: lea edx, var_44
  loc_00494E6D: push edx
  loc_00494E6E: call [004010FCh] ; __vbaObjSet
  loc_00494E74: push eax
  loc_00494E75: lea eax, var_58
  loc_00494E78: push eax
  loc_00494E79: call [004011D4h] ; __vbaLateIdCallLd
  loc_00494E7F: add esp, 00000010h
  loc_00494E82: push eax
  loc_00494E83: lea ecx, var_CC
  loc_00494E89: push ecx
  loc_00494E8A: lea edx, var_68
  loc_00494E8D: push edx
  loc_00494E8E: call [0040126Ch] ; __vbaVarCat
  loc_00494E94: push eax
  loc_00494E95: push 00000000h
  loc_00494E97: push 00000000h
  loc_00494E99: mov eax, arg_8
  loc_00494E9C: mov ecx, [eax]
  loc_00494E9E: mov edx, arg_8
  loc_00494EA1: push edx
  loc_00494EA2: call [ecx+00000384h]
  loc_00494EA8: push eax
  loc_00494EA9: lea eax, var_48
  loc_00494EAC: push eax
  loc_00494EAD: call [004010FCh] ; __vbaObjSet
  loc_00494EB3: push eax
  loc_00494EB4: lea ecx, var_78
  loc_00494EB7: push ecx
  loc_00494EB8: call [004011D4h] ; __vbaLateIdCallLd
  loc_00494EBE: add esp, 00000010h
  loc_00494EC1: push eax
  loc_00494EC2: lea edx, var_88
  loc_00494EC8: push edx
  loc_00494EC9: call [0040126Ch] ; __vbaVarCat
  loc_00494ECF: push eax
  loc_00494ED0: call [00401278h] ; __vbaDateVar
  loc_00494ED6: fstp real8 ptr var_30
  loc_00494ED9: lea eax, var_48
  loc_00494EDC: push eax
  loc_00494EDD: lea ecx, var_44
  loc_00494EE0: push ecx
  loc_00494EE1: push 00000002h
  loc_00494EE3: call [00401058h] ; __vbaFreeObjList
  loc_00494EE9: add esp, 0000000Ch
  loc_00494EEC: lea edx, var_88
  loc_00494EF2: push edx
  loc_00494EF3: lea eax, var_78
  loc_00494EF6: push eax
  loc_00494EF7: lea ecx, var_68
  loc_00494EFA: push ecx
  loc_00494EFB: lea edx, var_58
  loc_00494EFE: push edx
  loc_00494EFF: push 00000004h
  loc_00494F01: call [0040104Ch] ; __vbaFreeVarList
  loc_00494F07: add esp, 00000014h
  loc_00494F0A: mov var_4, 00000007h
  loc_00494F11: mov var_C4, 0041961Ch
  loc_00494F1B: mov var_CC, 00000008h
  loc_00494F25: push 00000000h
  loc_00494F27: push 00000000h
  loc_00494F29: mov eax, arg_8
  loc_00494F2C: mov ecx, [eax]
  loc_00494F2E: mov edx, arg_8
  loc_00494F31: push edx
  loc_00494F32: call [ecx+000003A0h]
  loc_00494F38: push eax
  loc_00494F39: lea eax, var_44
  loc_00494F3C: push eax
  loc_00494F3D: call [004010FCh] ; __vbaObjSet
  loc_00494F43: push eax
  loc_00494F44: lea ecx, var_58
  loc_00494F47: push ecx
  loc_00494F48: call [004011D4h] ; __vbaLateIdCallLd
  loc_00494F4E: add esp, 00000010h
  loc_00494F51: push eax
  loc_00494F52: lea edx, var_CC
  loc_00494F58: push edx
  loc_00494F59: lea eax, var_68
  loc_00494F5C: push eax
  loc_00494F5D: call [0040126Ch] ; __vbaVarCat
  loc_00494F63: push eax
  loc_00494F64: push 00000000h
  loc_00494F66: push 00000000h
  loc_00494F68: mov ecx, arg_8
  loc_00494F6B: mov edx, [ecx]
  loc_00494F6D: mov eax, arg_8
  loc_00494F70: push eax
  loc_00494F71: call [edx+00000388h]
  loc_00494F77: push eax
  loc_00494F78: lea ecx, var_48
  loc_00494F7B: push ecx
  loc_00494F7C: call [004010FCh] ; __vbaObjSet
  loc_00494F82: push eax
  loc_00494F83: lea edx, var_78
  loc_00494F86: push edx
  loc_00494F87: call [004011D4h] ; __vbaLateIdCallLd
  loc_00494F8D: add esp, 00000010h
  loc_00494F90: push eax
  loc_00494F91: lea eax, var_88
  loc_00494F97: push eax
  loc_00494F98: call [0040126Ch] ; __vbaVarCat
  loc_00494F9E: push eax
  loc_00494F9F: call [00401278h] ; __vbaDateVar
  loc_00494FA5: fstp real8 ptr var_28
  loc_00494FA8: lea ecx, var_48
  loc_00494FAB: push ecx
  loc_00494FAC: lea edx, var_44
  loc_00494FAF: push edx
  loc_00494FB0: push 00000002h
  loc_00494FB2: call [00401058h] ; __vbaFreeObjList
  loc_00494FB8: add esp, 0000000Ch
  loc_00494FBB: lea eax, var_88
  loc_00494FC1: push eax
  loc_00494FC2: lea ecx, var_78
  loc_00494FC5: push ecx
  loc_00494FC6: lea edx, var_68
  loc_00494FC9: push edx
  loc_00494FCA: lea eax, var_58
  loc_00494FCD: push eax
  loc_00494FCE: push 00000004h
  loc_00494FD0: call [0040104Ch] ; __vbaFreeVarList
  loc_00494FD6: add esp, 00000014h
  loc_00494FD9: mov var_4, 00000009h
  loc_00494FE0: mov var_50, 00000000h
  loc_00494FE7: mov var_58, 00000009h
  loc_00494FEE: mov eax, 00000010h
  loc_00494FF3: call 0040C690h ; __vbaChkstk
  loc_00494FF8: mov ecx, esp
  loc_00494FFA: mov edx, var_58
  loc_00494FFD: mov [ecx], edx
  loc_00494FFF: mov eax, var_54
  loc_00495002: mov [ecx+00000004h], eax
  loc_00495005: mov edx, var_50
  loc_00495008: mov [ecx+00000008h], edx
  loc_0049500B: mov eax, var_4C
  loc_0049500E: mov [ecx+0000000Ch], eax
  loc_00495011: push 00000000h
  loc_00495013: push 00000009h
  loc_00495015: mov ecx, arg_8
  loc_00495018: mov edx, [ecx]
  loc_0049501A: mov eax, arg_8
  loc_0049501D: push eax
  loc_0049501E: call [edx+0000038Ch]
  loc_00495024: push eax
  loc_00495025: lea ecx, var_44
  loc_00495028: push ecx
  loc_00495029: call [004010FCh] ; __vbaObjSet
  loc_0049502F: push eax
  loc_00495030: call [0040124Ch] ; __vbaLateIdStAd
  loc_00495036: add esp, 0000001Ch
  loc_00495039: lea ecx, var_44
  loc_0049503C: call [004013ACh] ; __vbaFreeObj
  loc_00495042: lea ecx, var_58
  loc_00495045: call [00401034h] ; __vbaFreeVar
  loc_0049504B: mov var_4, 0000000Ch
  loc_00495052: mov edx, var_30
  loc_00495055: mov var_38, edx
  loc_00495058: mov eax, var_2C
  loc_0049505B: mov var_34, eax
  loc_0049505E: mov var_4, 0000000Eh
  loc_00495065: mov var_C4, 00000000h
  loc_0049506F: mov var_CC, 00008003h
  loc_00495079: mov var_D4, 00000000h
  loc_00495083: mov var_DC, 00008002h
  loc_0049508D: push 00000000h
  loc_0049508F: push 0000002Eh
  loc_00495091: mov ecx, arg_8
  loc_00495094: mov edx, [ecx]
  loc_00495096: mov eax, arg_8
  loc_00495099: push eax
  loc_0049509A: call [edx+0000036Ch]
  loc_004950A0: push eax
  loc_004950A1: lea ecx, var_44
  loc_004950A4: push ecx
  loc_004950A5: call [004010FCh] ; __vbaObjSet
  loc_004950AB: push eax
  loc_004950AC: lea edx, var_58
  loc_004950AF: push edx
  loc_004950B0: call [004011D4h] ; __vbaLateIdCallLd
  loc_004950B6: add esp, 00000010h
  loc_004950B9: push eax
  loc_004950BA: lea eax, var_CC
  loc_004950C0: push eax
  loc_004950C1: lea ecx, var_68
  loc_004950C4: push ecx
  loc_004950C5: call [00401080h] ; __vbaVarCmpNe
  loc_004950CB: push eax
  loc_004950CC: push 00000000h
  loc_004950CE: push 00000000h
  loc_004950D0: mov edx, arg_8
  loc_004950D3: mov eax, [edx]
  loc_004950D5: mov ecx, arg_8
  loc_004950D8: push ecx
  loc_004950D9: call [eax+0000035Ch]
  loc_004950DF: push eax
  loc_004950E0: lea edx, var_48
  loc_004950E3: push edx
  loc_004950E4: call [004010FCh] ; __vbaObjSet
  loc_004950EA: push eax
  loc_004950EB: lea eax, var_78
  loc_004950EE: push eax
  loc_004950EF: call [004011D4h] ; __vbaLateIdCallLd
  loc_004950F5: add esp, 00000010h
  loc_004950F8: push eax
  loc_004950F9: lea ecx, var_DC
  loc_004950FF: push ecx
  loc_00495100: lea edx, var_88
  loc_00495106: push edx
  loc_00495107: call [004012F0h] ; __vbaVarCmpEq
  loc_0049510D: push eax
  loc_0049510E: lea eax, var_98
  loc_00495114: push eax
  loc_00495115: call [00401204h] ; __vbaVarAnd
  loc_0049511B: push eax
  loc_0049511C: call [0040113Ch] ; __vbaBoolVarNull
  loc_00495122: mov var_118, ax
  loc_00495129: lea ecx, var_48
  loc_0049512C: push ecx
  loc_0049512D: lea edx, var_44
  loc_00495130: push edx
  loc_00495131: push 00000002h
  loc_00495133: call [00401058h] ; __vbaFreeObjList
  loc_00495139: add esp, 0000000Ch
  loc_0049513C: lea eax, var_78
  loc_0049513F: push eax
  loc_00495140: lea ecx, var_58
  loc_00495143: push ecx
  loc_00495144: push 00000002h
  loc_00495146: call [0040104Ch] ; __vbaFreeVarList
  loc_0049514C: add esp, 0000000Ch
  loc_0049514F: movsx edx, var_118
  loc_00495156: test edx, edx
  loc_00495158: jz 0049526Fh
  loc_0049515E: mov var_4, 00000010h
  loc_00495165: call [00401270h] ; rtcBeep
  loc_0049516B: mov var_4, 00000012h
  loc_00495172: mov var_80, 80020004h
  loc_00495179: mov var_88, 0000000Ah
  loc_00495183: mov var_70, 80020004h
  loc_0049518A: mov var_78, 0000000Ah
  loc_00495191: mov var_D4, 0041CFE8h ; "Programação Diária"
  loc_0049519B: mov var_DC, 00000008h
  loc_004951A5: lea edx, var_DC
  loc_004951AB: lea ecx, var_68
  loc_004951AE: call [0040130Ch] ; __vbaVarDup
  loc_004951B4: mov var_C4, 0041D22Ch ; "Gerar programação com o Valor da Cartela ZERADO ?"
  loc_004951BE: mov var_CC, 00000008h
  loc_004951C8: lea edx, var_CC
  loc_004951CE: lea ecx, var_58
  loc_004951D1: call [0040130Ch] ; __vbaVarDup
  loc_004951D7: lea eax, var_88
  loc_004951DD: push eax
  loc_004951DE: lea ecx, var_78
  loc_004951E1: push ecx
  loc_004951E2: lea edx, var_68
  loc_004951E5: push edx
  loc_004951E6: push 00000134h
  loc_004951EB: lea eax, var_58
  loc_004951EE: push eax
  loc_004951EF: call [004010F4h] ; rtcMsgBox
  loc_004951F5: xor ecx, ecx
  loc_004951F7: cmp eax, 00000007h
  loc_004951FA: setz cl
  loc_004951FD: neg ecx
  loc_004951FF: mov var_118, cx
  loc_00495206: lea edx, var_88
  loc_0049520C: push edx
  loc_0049520D: lea eax, var_78
  loc_00495210: push eax
  loc_00495211: lea ecx, var_68
  loc_00495214: push ecx
  loc_00495215: lea edx, var_58
  loc_00495218: push edx
  loc_00495219: push 00000004h
  loc_0049521B: call [0040104Ch] ; __vbaFreeVarList
  loc_00495221: add esp, 00000014h
  loc_00495224: movsx eax, var_118
  loc_0049522B: test eax, eax
  loc_0049522D: jz 0049526Fh
  loc_0049522F: mov var_4, 00000014h
  loc_00495236: push 00000000h
  loc_00495238: push 80011000h
  loc_0049523D: mov ecx, arg_8
  loc_00495240: mov edx, [ecx]
  loc_00495242: mov eax, arg_8
  loc_00495245: push eax
  loc_00495246: call [edx+0000035Ch]
  loc_0049524C: push eax
  loc_0049524D: lea ecx, var_44
  loc_00495250: push ecx
  loc_00495251: call [004010FCh] ; __vbaObjSet
  loc_00495257: push eax
  loc_00495258: call [00401044h] ; __vbaLateIdCall
  loc_0049525E: add esp, 0000000Ch
  loc_00495261: lea ecx, var_44
  loc_00495264: call [004013ACh] ; __vbaFreeObj
  loc_0049526A: jmp 004965A5h
  loc_0049526F: mov var_4, 0000001Ch
  loc_00495276: fld real8 ptr var_38
  loc_00495279: fcomp real8 ptr var_28
  loc_0049527C: fnstsw ax
  loc_0049527E: test ah, 41h
  loc_00495281: jz 00496374h
  loc_00495287: mov var_4, 0000001Eh
  loc_0049528E: push 00000000h
  loc_00495290: push 00000000h
  loc_00495292: push 00000001h
  loc_00495294: push 00000000h
  loc_00495296: lea edx, var_BC
  loc_0049529C: push edx
  loc_0049529D: push 00000010h
  loc_0049529F: push 00000880h
  loc_004952A4: call [004011E0h] ; __vbaRedim
  loc_004952AA: add esp, 0000001Ch
  loc_004952AD: lea eax, var_38
  loc_004952B0: mov var_C4, eax
  loc_004952B6: mov var_CC, 00004007h
  loc_004952C0: lea edx, var_CC
  loc_004952C6: mov ecx, var_BC
  loc_004952CC: xor eax, eax
  loc_004952CE: sub eax, [ecx+00000014h]
  loc_004952D1: shl eax, 04h
  loc_004952D4: mov ecx, var_BC
  loc_004952DA: mov ecx, [ecx+0000000Ch]
  loc_004952DD: add ecx, eax
  loc_004952DF: call [00401168h] ; __vbaVarZero
  loc_004952E5: lea edx, var_BC
  loc_004952EB: push edx
  loc_004952EC: call 004AE990h
  loc_004952F1: mov edx, eax
  loc_004952F3: lea ecx, var_3C
  loc_004952F6: call [00401358h] ; __vbaStrMove
  loc_004952FC: lea eax, var_BC
  loc_00495302: push eax
  loc_00495303: push 00000000h
  loc_00495305: call [00401154h] ; __vbaErase
  loc_0049530B: push 0041D294h ; "Data = "
  loc_00495310: mov ecx, var_3C
  loc_00495313: push ecx
  loc_00495314: call [00401084h] ; __vbaStrCat
  loc_0049531A: mov var_50, eax
  loc_0049531D: mov var_58, 00000008h
  loc_00495324: mov eax, 00000010h
  loc_00495329: call 0040C690h ; __vbaChkstk
  loc_0049532E: mov edx, esp
  loc_00495330: mov eax, var_58
  loc_00495333: mov [edx], eax
  loc_00495335: mov ecx, var_54
  loc_00495338: mov [edx+00000004h], ecx
  loc_0049533B: mov eax, var_50
  loc_0049533E: mov [edx+00000008h], eax
  loc_00495341: mov ecx, var_4C
  loc_00495344: mov [edx+0000000Ch], ecx
  loc_00495347: mov edx, arg_8
  loc_0049534A: mov eax, [edx+00000034h]
  loc_0049534D: mov ecx, arg_8
  loc_00495350: mov edx, [ecx+00000034h]
  loc_00495353: mov ecx, [edx]
  loc_00495355: push eax
  loc_00495356: call [ecx+000000C0h]
  loc_0049535C: fnclex
  loc_0049535E: mov var_118, eax
  loc_00495364: cmp var_118, 00000000h
  loc_0049536B: jge 00495393h
  loc_0049536D: push 000000C0h
  loc_00495372: push 00419CCCh
  loc_00495377: mov edx, arg_8
  loc_0049537A: mov eax, [edx+00000034h]
  loc_0049537D: push eax
  loc_0049537E: mov ecx, var_118
  loc_00495384: push ecx
  loc_00495385: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049538B: mov var_140, eax
  loc_00495391: jmp 0049539Dh
  loc_00495393: mov var_140, 00000000h
  loc_0049539D: lea ecx, var_3C
  loc_004953A0: call [004013A8h] ; __vbaFreeStr
  loc_004953A6: lea ecx, var_58
  loc_004953A9: call [00401034h] ; __vbaFreeVar
  loc_004953AF: mov var_4, 00000020h
  loc_004953B6: lea edx, var_110
  loc_004953BC: push edx
  loc_004953BD: mov eax, arg_8
  loc_004953C0: mov ecx, [eax+00000034h]
  loc_004953C3: mov edx, arg_8
  loc_004953C6: mov eax, [edx+00000034h]
  loc_004953C9: mov edx, [eax]
  loc_004953CB: push ecx
  loc_004953CC: call [edx+00000050h]
  loc_004953CF: fnclex
  loc_004953D1: mov var_118, eax
  loc_004953D7: cmp var_118, 00000000h
  loc_004953DE: jge 00495403h
  loc_004953E0: push 00000050h
  loc_004953E2: push 00419CCCh
  loc_004953E7: mov eax, arg_8
  loc_004953EA: mov ecx, [eax+00000034h]
  loc_004953ED: push ecx
  loc_004953EE: mov edx, var_118
  loc_004953F4: push edx
  loc_004953F5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004953FB: mov var_144, eax
  loc_00495401: jmp 0049540Dh
  loc_00495403: mov var_144, 00000000h
  loc_0049540D: movsx eax, var_110
  loc_00495414: test eax, eax
  loc_00495416: jz 00495729h
  loc_0049541C: mov var_4, 00000022h
  loc_00495423: mov var_D4, 80020004h
  loc_0049542D: mov var_DC, 0000000Ah
  loc_00495437: mov var_C4, 80020004h
  loc_00495441: mov var_CC, 0000000Ah
  loc_0049544B: mov eax, 00000010h
  loc_00495450: call 0040C690h ; __vbaChkstk
  loc_00495455: mov ecx, esp
  loc_00495457: mov edx, var_DC
  loc_0049545D: mov [ecx], edx
  loc_0049545F: mov eax, var_D8
  loc_00495465: mov [ecx+00000004h], eax
  loc_00495468: mov edx, var_D4
  loc_0049546E: mov [ecx+00000008h], edx
  loc_00495471: mov eax, var_D0
  loc_00495477: mov [ecx+0000000Ch], eax
  loc_0049547A: mov eax, 00000010h
  loc_0049547F: call 0040C690h ; __vbaChkstk
  loc_00495484: mov ecx, esp
  loc_00495486: mov edx, var_CC
  loc_0049548C: mov [ecx], edx
  loc_0049548E: mov eax, var_C8
  loc_00495494: mov [ecx+00000004h], eax
  loc_00495497: mov edx, var_C4
  loc_0049549D: mov [ecx+00000008h], edx
  loc_004954A0: mov eax, var_C0
  loc_004954A6: mov [ecx+0000000Ch], eax
  loc_004954A9: mov ecx, arg_8
  loc_004954AC: mov edx, [ecx+00000034h]
  loc_004954AF: mov eax, arg_8
  loc_004954B2: mov ecx, [eax+00000034h]
  loc_004954B5: mov eax, [ecx]
  loc_004954B7: push edx
  loc_004954B8: call [eax+00000078h]
  loc_004954BB: fnclex
  loc_004954BD: mov var_118, eax
  loc_004954C3: cmp var_118, 00000000h
  loc_004954CA: jge 004954EFh
  loc_004954CC: push 00000078h
  loc_004954CE: push 00419CCCh
  loc_004954D3: mov ecx, arg_8
  loc_004954D6: mov edx, [ecx+00000034h]
  loc_004954D9: push edx
  loc_004954DA: mov eax, var_118
  loc_004954E0: push eax
  loc_004954E1: call [004010A8h] ; __vbaHresultCheckObj
  loc_004954E7: mov var_148, eax
  loc_004954ED: jmp 004954F9h
  loc_004954EF: mov var_148, 00000000h
  loc_004954F9: mov var_4, 00000024h
  loc_00495500: mov ecx, arg_8
  loc_00495503: mov dx, [ecx+0000003Ah]
  loc_00495507: add dx, 0001h
  loc_0049550B: jo 0049684Ah
  loc_00495511: mov eax, arg_8
  loc_00495514: mov [eax+0000003Ah], dx
  loc_00495518: mov var_4, 00000026h
  loc_0049551F: mov ecx, arg_8
  loc_00495522: mov edx, [ecx]
  loc_00495524: mov eax, arg_8
  loc_00495527: push eax
  loc_00495528: call [edx+00000308h]
  loc_0049552E: push eax
  loc_0049552F: lea ecx, var_44
  loc_00495532: push ecx
  loc_00495533: call [004010FCh] ; __vbaObjSet
  loc_00495539: mov var_118, eax
  loc_0049553F: mov edx, arg_8
  loc_00495542: mov ax, [edx+0000003Ah]
  loc_00495546: push eax
  loc_00495547: call [0040100Ch] ; __vbaStrI2
  loc_0049554D: mov edx, eax
  loc_0049554F: lea ecx, var_3C
  loc_00495552: call [00401358h] ; __vbaStrMove
  loc_00495558: push eax
  loc_00495559: push 0041D2A8h ; " Rodada"
  loc_0049555E: call [00401084h] ; __vbaStrCat
  loc_00495564: mov var_80, eax
  loc_00495567: mov var_88, 00000008h
  loc_00495571: mov var_E4, 00418F58h
  loc_0049557B: mov var_EC, 00000008h
  loc_00495585: lea edx, var_EC
  loc_0049558B: lea ecx, var_68
  loc_0049558E: call [0040130Ch] ; __vbaVarDup
  loc_00495594: mov var_D4, 0041893Ch ; "s"
  loc_0049559E: mov var_DC, 00000008h
  loc_004955A8: lea edx, var_DC
  loc_004955AE: lea ecx, var_58
  loc_004955B1: call [0040130Ch] ; __vbaVarDup
  loc_004955B7: mov ecx, arg_8
  loc_004955BA: xor edx, edx
  loc_004955BC: cmp [ecx+0000003Ah], 0001h
  loc_004955C1: setg dl
  loc_004955C4: neg edx
  loc_004955C6: mov var_C4, dx
  loc_004955CD: mov var_CC, 0000000Bh
  loc_004955D7: lea eax, var_68
  loc_004955DA: push eax
  loc_004955DB: lea ecx, var_58
  loc_004955DE: push ecx
  loc_004955DF: lea edx, var_CC
  loc_004955E5: push edx
  loc_004955E6: lea eax, var_78
  loc_004955E9: push eax
  loc_004955EA: call [004012C0h] ; rtcImmediateIf
  loc_004955F0: mov var_104, 00418F58h
  loc_004955FA: mov var_10C, 00000008h
  loc_00495604: lea edx, var_10C
  loc_0049560A: lea ecx, var_A8
  loc_00495610: call [0040130Ch] ; __vbaVarDup
  loc_00495616: mov ecx, arg_8
  loc_00495619: xor edx, edx
  loc_0049561B: cmp [ecx+0000003Ah], 0000h
  loc_00495620: setz dl
  loc_00495623: neg edx
  loc_00495625: mov var_F4, dx
  loc_0049562C: mov var_FC, 0000000Bh
  loc_00495636: lea eax, var_88
  loc_0049563C: push eax
  loc_0049563D: lea ecx, var_78
  loc_00495640: push ecx
  loc_00495641: lea edx, var_98
  loc_00495647: push edx
  loc_00495648: call [0040126Ch] ; __vbaVarCat
  loc_0049564E: push eax
  loc_0049564F: lea eax, var_A8
  loc_00495655: push eax
  loc_00495656: lea ecx, var_FC
  loc_0049565C: push ecx
  loc_0049565D: lea edx, var_B8
  loc_00495663: push edx
  loc_00495664: call [004012C0h] ; rtcImmediateIf
  loc_0049566A: lea eax, var_B8
  loc_00495670: push eax
  loc_00495671: lea ecx, var_40
  loc_00495674: push ecx
  loc_00495675: call [00401268h] ; __vbaStrVarVal
  loc_0049567B: push eax
  loc_0049567C: mov edx, var_118
  loc_00495682: mov eax, [edx]
  loc_00495684: mov ecx, var_118
  loc_0049568A: push ecx
  loc_0049568B: call [eax+00000054h]
  loc_0049568E: fnclex
  loc_00495690: mov var_11C, eax
  loc_00495696: cmp var_11C, 00000000h
  loc_0049569D: jge 004956C2h
  loc_0049569F: push 00000054h
  loc_004956A1: push 00419F6Ch
  loc_004956A6: mov edx, var_118
  loc_004956AC: push edx
  loc_004956AD: mov eax, var_11C
  loc_004956B3: push eax
  loc_004956B4: call [004010A8h] ; __vbaHresultCheckObj
  loc_004956BA: mov var_14C, eax
  loc_004956C0: jmp 004956CCh
  loc_004956C2: mov var_14C, 00000000h
  loc_004956CC: lea ecx, var_40
  loc_004956CF: push ecx
  loc_004956D0: lea edx, var_3C
  loc_004956D3: push edx
  loc_004956D4: push 00000002h
  loc_004956D6: call [004012C8h] ; __vbaFreeStrList
  loc_004956DC: add esp, 0000000Ch
  loc_004956DF: lea ecx, var_44
  loc_004956E2: call [004013ACh] ; __vbaFreeObj
  loc_004956E8: lea eax, var_B8
  loc_004956EE: push eax
  loc_004956EF: lea ecx, var_98
  loc_004956F5: push ecx
  loc_004956F6: lea edx, var_A8
  loc_004956FC: push edx
  loc_004956FD: lea eax, var_FC
  loc_00495703: push eax
  loc_00495704: lea ecx, var_78
  loc_00495707: push ecx
  loc_00495708: lea edx, var_88
  loc_0049570E: push edx
  loc_0049570F: lea eax, var_68
  loc_00495712: push eax
  loc_00495713: lea ecx, var_58
  loc_00495716: push ecx
  loc_00495717: lea edx, var_CC
  loc_0049571D: push edx
  loc_0049571E: push 00000009h
  loc_00495720: call [0040104Ch] ; __vbaFreeVarList
  loc_00495726: add esp, 00000028h
  loc_00495729: mov var_4, 0000002Ah
  loc_00495730: mov eax, var_38
  loc_00495733: mov var_D4, eax
  loc_00495739: mov ecx, var_34
  loc_0049573C: mov var_D0, ecx
  loc_00495742: mov var_DC, 00000007h
  loc_0049574C: mov var_C4, 0041D0ECh ; "data"
  loc_00495756: mov var_CC, 00000008h
  loc_00495760: mov eax, 00000010h
  loc_00495765: call 0040C690h ; __vbaChkstk
  loc_0049576A: mov edx, esp
  loc_0049576C: mov eax, var_DC
  loc_00495772: mov [edx], eax
  loc_00495774: mov ecx, var_D8
  loc_0049577A: mov [edx+00000004h], ecx
  loc_0049577D: mov eax, var_D4
  loc_00495783: mov [edx+00000008h], eax
  loc_00495786: mov ecx, var_D0
  loc_0049578C: mov [edx+0000000Ch], ecx
  loc_0049578F: mov eax, 00000010h
  loc_00495794: call 0040C690h ; __vbaChkstk
  loc_00495799: mov edx, esp
  loc_0049579B: mov eax, var_CC
  loc_004957A1: mov [edx], eax
  loc_004957A3: mov ecx, var_C8
  loc_004957A9: mov [edx+00000004h], ecx
  loc_004957AC: mov eax, var_C4
  loc_004957B2: mov [edx+00000008h], eax
  loc_004957B5: mov ecx, var_C0
  loc_004957BB: mov [edx+0000000Ch], ecx
  loc_004957BE: mov edx, arg_8
  loc_004957C1: mov eax, [edx+00000034h]
  loc_004957C4: mov ecx, arg_8
  loc_004957C7: mov edx, [ecx+00000034h]
  loc_004957CA: mov ecx, [edx]
  loc_004957CC: push eax
  loc_004957CD: call [ecx+00000100h]
  loc_004957D3: fnclex
  loc_004957D5: mov var_118, eax
  loc_004957DB: cmp var_118, 00000000h
  loc_004957E2: jge 0049580Ah
  loc_004957E4: push 00000100h
  loc_004957E9: push 00419CCCh
  loc_004957EE: mov edx, arg_8
  loc_004957F1: mov eax, [edx+00000034h]
  loc_004957F4: push eax
  loc_004957F5: mov ecx, var_118
  loc_004957FB: push ecx
  loc_004957FC: call [004010A8h] ; __vbaHresultCheckObj
  loc_00495802: mov var_150, eax
  loc_00495808: jmp 00495814h
  loc_0049580A: mov var_150, 00000000h
  loc_00495814: mov var_4, 0000002Ch
  loc_0049581B: mov var_C4, 00419D84h ; "Vl_Cartela"
  loc_00495825: mov var_CC, 00000008h
  loc_0049582F: push 00000000h
  loc_00495831: push 00000000h
  loc_00495833: mov edx, arg_8
  loc_00495836: mov eax, [edx]
  loc_00495838: mov ecx, arg_8
  loc_0049583B: push ecx
  loc_0049583C: call [eax+0000035Ch]
  loc_00495842: push eax
  loc_00495843: lea edx, var_44
  loc_00495846: push edx
  loc_00495847: call [004010FCh] ; __vbaObjSet
  loc_0049584D: push eax
  loc_0049584E: lea eax, var_58
  loc_00495851: push eax
  loc_00495852: call [004011D4h] ; __vbaLateIdCallLd
  loc_00495858: add esp, 00000010h
  loc_0049585B: mov ecx, eax
  loc_0049585D: mov eax, 00000010h
  loc_00495862: call 0040C690h ; __vbaChkstk
  loc_00495867: mov edx, esp
  loc_00495869: mov eax, [ecx]
  loc_0049586B: mov [edx], eax
  loc_0049586D: mov eax, [ecx+00000004h]
  loc_00495870: mov [edx+00000004h], eax
  loc_00495873: mov eax, [ecx+00000008h]
  loc_00495876: mov [edx+00000008h], eax
  loc_00495879: mov ecx, [ecx+0000000Ch]
  loc_0049587C: mov [edx+0000000Ch], ecx
  loc_0049587F: mov eax, 00000010h
  loc_00495884: call 0040C690h ; __vbaChkstk
  loc_00495889: mov edx, esp
  loc_0049588B: mov eax, var_CC
  loc_00495891: mov [edx], eax
  loc_00495893: mov ecx, var_C8
  loc_00495899: mov [edx+00000004h], ecx
  loc_0049589C: mov eax, var_C4
  loc_004958A2: mov [edx+00000008h], eax
  loc_004958A5: mov ecx, var_C0
  loc_004958AB: mov [edx+0000000Ch], ecx
  loc_004958AE: mov edx, arg_8
  loc_004958B1: mov eax, [edx+00000034h]
  loc_004958B4: mov ecx, arg_8
  loc_004958B7: mov edx, [ecx+00000034h]
  loc_004958BA: mov ecx, [edx]
  loc_004958BC: push eax
  loc_004958BD: call [ecx+00000100h]
  loc_004958C3: fnclex
  loc_004958C5: mov var_118, eax
  loc_004958CB: cmp var_118, 00000000h
  loc_004958D2: jge 004958FAh
  loc_004958D4: push 00000100h
  loc_004958D9: push 00419CCCh
  loc_004958DE: mov edx, arg_8
  loc_004958E1: mov eax, [edx+00000034h]
  loc_004958E4: push eax
  loc_004958E5: mov ecx, var_118
  loc_004958EB: push ecx
  loc_004958EC: call [004010A8h] ; __vbaHresultCheckObj
  loc_004958F2: mov var_154, eax
  loc_004958F8: jmp 00495904h
  loc_004958FA: mov var_154, 00000000h
  loc_00495904: lea ecx, var_44
  loc_00495907: call [004013ACh] ; __vbaFreeObj
  loc_0049590D: lea ecx, var_58
  loc_00495910: call [00401034h] ; __vbaFreeVar
  loc_00495916: mov var_4, 0000002Eh
  loc_0049591D: mov var_C4, 00419DC0h ; "Vl_Serie"
  loc_00495927: mov var_CC, 00000008h
  loc_00495931: push 00000000h
  loc_00495933: push 00000000h
  loc_00495935: mov edx, arg_8
  loc_00495938: mov eax, [edx]
  loc_0049593A: mov ecx, arg_8
  loc_0049593D: push ecx
  loc_0049593E: call [eax+00000364h]
  loc_00495944: push eax
  loc_00495945: lea edx, var_44
  loc_00495948: push edx
  loc_00495949: call [004010FCh] ; __vbaObjSet
  loc_0049594F: push eax
  loc_00495950: lea eax, var_58
  loc_00495953: push eax
  loc_00495954: call [004011D4h] ; __vbaLateIdCallLd
  loc_0049595A: add esp, 00000010h
  loc_0049595D: mov ecx, eax
  loc_0049595F: mov eax, 00000010h
  loc_00495964: call 0040C690h ; __vbaChkstk
  loc_00495969: mov edx, esp
  loc_0049596B: mov eax, [ecx]
  loc_0049596D: mov [edx], eax
  loc_0049596F: mov eax, [ecx+00000004h]
  loc_00495972: mov [edx+00000004h], eax
  loc_00495975: mov eax, [ecx+00000008h]
  loc_00495978: mov [edx+00000008h], eax
  loc_0049597B: mov ecx, [ecx+0000000Ch]
  loc_0049597E: mov [edx+0000000Ch], ecx
  loc_00495981: mov eax, 00000010h
  loc_00495986: call 0040C690h ; __vbaChkstk
  loc_0049598B: mov edx, esp
  loc_0049598D: mov eax, var_CC
  loc_00495993: mov [edx], eax
  loc_00495995: mov ecx, var_C8
  loc_0049599B: mov [edx+00000004h], ecx
  loc_0049599E: mov eax, var_C4
  loc_004959A4: mov [edx+00000008h], eax
  loc_004959A7: mov ecx, var_C0
  loc_004959AD: mov [edx+0000000Ch], ecx
  loc_004959B0: mov edx, arg_8
  loc_004959B3: mov eax, [edx+00000034h]
  loc_004959B6: mov ecx, arg_8
  loc_004959B9: mov edx, [ecx+00000034h]
  loc_004959BC: mov ecx, [edx]
  loc_004959BE: push eax
  loc_004959BF: call [ecx+00000100h]
  loc_004959C5: fnclex
  loc_004959C7: mov var_118, eax
  loc_004959CD: cmp var_118, 00000000h
  loc_004959D4: jge 004959FCh
  loc_004959D6: push 00000100h
  loc_004959DB: push 00419CCCh
  loc_004959E0: mov edx, arg_8
  loc_004959E3: mov eax, [edx+00000034h]
  loc_004959E6: push eax
  loc_004959E7: mov ecx, var_118
  loc_004959ED: push ecx
  loc_004959EE: call [004010A8h] ; __vbaHresultCheckObj
  loc_004959F4: mov var_158, eax
  loc_004959FA: jmp 00495A06h
  loc_004959FC: mov var_158, 00000000h
  loc_00495A06: lea ecx, var_44
  loc_00495A09: call [004013ACh] ; __vbaFreeObj
  loc_00495A0F: lea ecx, var_58
  loc_00495A12: call [00401034h] ; __vbaFreeVar
  loc_00495A18: mov var_4, 00000030h
  loc_00495A1F: mov var_C4, 00419DF4h ; "Vl_Linha"
  loc_00495A29: mov var_CC, 00000008h
  loc_00495A33: push 00000000h
  loc_00495A35: push 00000000h
  loc_00495A37: mov edx, arg_8
  loc_00495A3A: mov eax, [edx]
  loc_00495A3C: mov ecx, arg_8
  loc_00495A3F: push ecx
  loc_00495A40: call [eax+00000368h]
  loc_00495A46: push eax
  loc_00495A47: lea edx, var_44
  loc_00495A4A: push edx
  loc_00495A4B: call [004010FCh] ; __vbaObjSet
  loc_00495A51: push eax
  loc_00495A52: lea eax, var_58
  loc_00495A55: push eax
  loc_00495A56: call [004011D4h] ; __vbaLateIdCallLd
  loc_00495A5C: add esp, 00000010h
  loc_00495A5F: mov ecx, eax
  loc_00495A61: mov eax, 00000010h
  loc_00495A66: call 0040C690h ; __vbaChkstk
  loc_00495A6B: mov edx, esp
  loc_00495A6D: mov eax, [ecx]
  loc_00495A6F: mov [edx], eax
  loc_00495A71: mov eax, [ecx+00000004h]
  loc_00495A74: mov [edx+00000004h], eax
  loc_00495A77: mov eax, [ecx+00000008h]
  loc_00495A7A: mov [edx+00000008h], eax
  loc_00495A7D: mov ecx, [ecx+0000000Ch]
  loc_00495A80: mov [edx+0000000Ch], ecx
  loc_00495A83: mov eax, 00000010h
  loc_00495A88: call 0040C690h ; __vbaChkstk
  loc_00495A8D: mov edx, esp
  loc_00495A8F: mov eax, var_CC
  loc_00495A95: mov [edx], eax
  loc_00495A97: mov ecx, var_C8
  loc_00495A9D: mov [edx+00000004h], ecx
  loc_00495AA0: mov eax, var_C4
  loc_00495AA6: mov [edx+00000008h], eax
  loc_00495AA9: mov ecx, var_C0
  loc_00495AAF: mov [edx+0000000Ch], ecx
  loc_00495AB2: mov edx, arg_8
  loc_00495AB5: mov eax, [edx+00000034h]
  loc_00495AB8: mov ecx, arg_8
  loc_00495ABB: mov edx, [ecx+00000034h]
  loc_00495ABE: mov ecx, [edx]
  loc_00495AC0: push eax
  loc_00495AC1: call [ecx+00000100h]
  loc_00495AC7: fnclex
  loc_00495AC9: mov var_118, eax
  loc_00495ACF: cmp var_118, 00000000h
  loc_00495AD6: jge 00495AFEh
  loc_00495AD8: push 00000100h
  loc_00495ADD: push 00419CCCh
  loc_00495AE2: mov edx, arg_8
  loc_00495AE5: mov eax, [edx+00000034h]
  loc_00495AE8: push eax
  loc_00495AE9: mov ecx, var_118
  loc_00495AEF: push ecx
  loc_00495AF0: call [004010A8h] ; __vbaHresultCheckObj
  loc_00495AF6: mov var_15C, eax
  loc_00495AFC: jmp 00495B08h
  loc_00495AFE: mov var_15C, 00000000h
  loc_00495B08: lea ecx, var_44
  loc_00495B0B: call [004013ACh] ; __vbaFreeObj
  loc_00495B11: lea ecx, var_58
  loc_00495B14: call [00401034h] ; __vbaFreeVar
  loc_00495B1A: mov var_4, 00000032h
  loc_00495B21: mov var_C4, 00419E0Ch ; "Vl_Bingo"
  loc_00495B2B: mov var_CC, 00000008h
  loc_00495B35: push 00000000h
  loc_00495B37: push 00000000h
  loc_00495B39: mov edx, arg_8
  loc_00495B3C: mov eax, [edx]
  loc_00495B3E: mov ecx, arg_8
  loc_00495B41: push ecx
  loc_00495B42: call [eax+00000374h]
  loc_00495B48: push eax
  loc_00495B49: lea edx, var_44
  loc_00495B4C: push edx
  loc_00495B4D: call [004010FCh] ; __vbaObjSet
  loc_00495B53: push eax
  loc_00495B54: lea eax, var_58
  loc_00495B57: push eax
  loc_00495B58: call [004011D4h] ; __vbaLateIdCallLd
  loc_00495B5E: add esp, 00000010h
  loc_00495B61: mov ecx, eax
  loc_00495B63: mov eax, 00000010h
  loc_00495B68: call 0040C690h ; __vbaChkstk
  loc_00495B6D: mov edx, esp
  loc_00495B6F: mov eax, [ecx]
  loc_00495B71: mov [edx], eax
  loc_00495B73: mov eax, [ecx+00000004h]
  loc_00495B76: mov [edx+00000004h], eax
  loc_00495B79: mov eax, [ecx+00000008h]
  loc_00495B7C: mov [edx+00000008h], eax
  loc_00495B7F: mov ecx, [ecx+0000000Ch]
  loc_00495B82: mov [edx+0000000Ch], ecx
  loc_00495B85: mov eax, 00000010h
  loc_00495B8A: call 0040C690h ; __vbaChkstk
  loc_00495B8F: mov edx, esp
  loc_00495B91: mov eax, var_CC
  loc_00495B97: mov [edx], eax
  loc_00495B99: mov ecx, var_C8
  loc_00495B9F: mov [edx+00000004h], ecx
  loc_00495BA2: mov eax, var_C4
  loc_00495BA8: mov [edx+00000008h], eax
  loc_00495BAB: mov ecx, var_C0
  loc_00495BB1: mov [edx+0000000Ch], ecx
  loc_00495BB4: mov edx, arg_8
  loc_00495BB7: mov eax, [edx+00000034h]
  loc_00495BBA: mov ecx, arg_8
  loc_00495BBD: mov edx, [ecx+00000034h]
  loc_00495BC0: mov ecx, [edx]
  loc_00495BC2: push eax
  loc_00495BC3: call [ecx+00000100h]
  loc_00495BC9: fnclex
  loc_00495BCB: mov var_118, eax
  loc_00495BD1: cmp var_118, 00000000h
  loc_00495BD8: jge 00495C00h
  loc_00495BDA: push 00000100h
  loc_00495BDF: push 00419CCCh
  loc_00495BE4: mov edx, arg_8
  loc_00495BE7: mov eax, [edx+00000034h]
  loc_00495BEA: push eax
  loc_00495BEB: mov ecx, var_118
  loc_00495BF1: push ecx
  loc_00495BF2: call [004010A8h] ; __vbaHresultCheckObj
  loc_00495BF8: mov var_160, eax
  loc_00495BFE: jmp 00495C0Ah
  loc_00495C00: mov var_160, 00000000h
  loc_00495C0A: lea ecx, var_44
  loc_00495C0D: call [004013ACh] ; __vbaFreeObj
  loc_00495C13: lea ecx, var_58
  loc_00495C16: call [00401034h] ; __vbaFreeVar
  loc_00495C1C: mov var_4, 00000034h
  loc_00495C23: mov var_C4, 00419E64h ; "Qt_BolaMaxima"
  loc_00495C2D: mov var_CC, 00000008h
  loc_00495C37: push 00000000h
  loc_00495C39: push 00000000h
  loc_00495C3B: mov edx, arg_8
  loc_00495C3E: mov eax, [edx]
  loc_00495C40: mov ecx, arg_8
  loc_00495C43: push ecx
  loc_00495C44: call [eax+00000360h]
  loc_00495C4A: push eax
  loc_00495C4B: lea edx, var_44
  loc_00495C4E: push edx
  loc_00495C4F: call [004010FCh] ; __vbaObjSet
  loc_00495C55: push eax
  loc_00495C56: lea eax, var_58
  loc_00495C59: push eax
  loc_00495C5A: call [004011D4h] ; __vbaLateIdCallLd
  loc_00495C60: add esp, 00000010h
  loc_00495C63: mov ecx, eax
  loc_00495C65: mov eax, 00000010h
  loc_00495C6A: call 0040C690h ; __vbaChkstk
  loc_00495C6F: mov edx, esp
  loc_00495C71: mov eax, [ecx]
  loc_00495C73: mov [edx], eax
  loc_00495C75: mov eax, [ecx+00000004h]
  loc_00495C78: mov [edx+00000004h], eax
  loc_00495C7B: mov eax, [ecx+00000008h]
  loc_00495C7E: mov [edx+00000008h], eax
  loc_00495C81: mov ecx, [ecx+0000000Ch]
  loc_00495C84: mov [edx+0000000Ch], ecx
  loc_00495C87: mov eax, 00000010h
  loc_00495C8C: call 0040C690h ; __vbaChkstk
  loc_00495C91: mov edx, esp
  loc_00495C93: mov eax, var_CC
  loc_00495C99: mov [edx], eax
  loc_00495C9B: mov ecx, var_C8
  loc_00495CA1: mov [edx+00000004h], ecx
  loc_00495CA4: mov eax, var_C4
  loc_00495CAA: mov [edx+00000008h], eax
  loc_00495CAD: mov ecx, var_C0
  loc_00495CB3: mov [edx+0000000Ch], ecx
  loc_00495CB6: mov edx, arg_8
  loc_00495CB9: mov eax, [edx+00000034h]
  loc_00495CBC: mov ecx, arg_8
  loc_00495CBF: mov edx, [ecx+00000034h]
  loc_00495CC2: mov ecx, [edx]
  loc_00495CC4: push eax
  loc_00495CC5: call [ecx+00000100h]
  loc_00495CCB: fnclex
  loc_00495CCD: mov var_118, eax
  loc_00495CD3: cmp var_118, 00000000h
  loc_00495CDA: jge 00495D02h
  loc_00495CDC: push 00000100h
  loc_00495CE1: push 00419CCCh
  loc_00495CE6: mov edx, arg_8
  loc_00495CE9: mov eax, [edx+00000034h]
  loc_00495CEC: push eax
  loc_00495CED: mov ecx, var_118
  loc_00495CF3: push ecx
  loc_00495CF4: call [004010A8h] ; __vbaHresultCheckObj
  loc_00495CFA: mov var_164, eax
  loc_00495D00: jmp 00495D0Ch
  loc_00495D02: mov var_164, 00000000h
  loc_00495D0C: lea ecx, var_44
  loc_00495D0F: call [004013ACh] ; __vbaFreeObj
  loc_00495D15: lea ecx, var_58
  loc_00495D18: call [00401034h] ; __vbaFreeVar
  loc_00495D1E: mov var_4, 00000036h
  loc_00495D25: mov var_C4, 00419EB4h ; "TipoSerie"
  loc_00495D2F: mov var_CC, 00000008h
  loc_00495D39: push 00000000h
  loc_00495D3B: push 0000002Eh
  loc_00495D3D: mov edx, arg_8
  loc_00495D40: mov eax, [edx]
  loc_00495D42: mov ecx, arg_8
  loc_00495D45: push ecx
  loc_00495D46: call [eax+00000370h]
  loc_00495D4C: push eax
  loc_00495D4D: lea edx, var_44
  loc_00495D50: push edx
  loc_00495D51: call [004010FCh] ; __vbaObjSet
  loc_00495D57: push eax
  loc_00495D58: lea eax, var_58
  loc_00495D5B: push eax
  loc_00495D5C: call [004011D4h] ; __vbaLateIdCallLd
  loc_00495D62: add esp, 00000010h
  loc_00495D65: mov ecx, eax
  loc_00495D67: mov eax, 00000010h
  loc_00495D6C: call 0040C690h ; __vbaChkstk
  loc_00495D71: mov edx, esp
  loc_00495D73: mov eax, [ecx]
  loc_00495D75: mov [edx], eax
  loc_00495D77: mov eax, [ecx+00000004h]
  loc_00495D7A: mov [edx+00000004h], eax
  loc_00495D7D: mov eax, [ecx+00000008h]
  loc_00495D80: mov [edx+00000008h], eax
  loc_00495D83: mov ecx, [ecx+0000000Ch]
  loc_00495D86: mov [edx+0000000Ch], ecx
  loc_00495D89: mov eax, 00000010h
  loc_00495D8E: call 0040C690h ; __vbaChkstk
  loc_00495D93: mov edx, esp
  loc_00495D95: mov eax, var_CC
  loc_00495D9B: mov [edx], eax
  loc_00495D9D: mov ecx, var_C8
  loc_00495DA3: mov [edx+00000004h], ecx
  loc_00495DA6: mov eax, var_C4
  loc_00495DAC: mov [edx+00000008h], eax
  loc_00495DAF: mov ecx, var_C0
  loc_00495DB5: mov [edx+0000000Ch], ecx
  loc_00495DB8: mov edx, arg_8
  loc_00495DBB: mov eax, [edx+00000034h]
  loc_00495DBE: mov ecx, arg_8
  loc_00495DC1: mov edx, [ecx+00000034h]
  loc_00495DC4: mov ecx, [edx]
  loc_00495DC6: push eax
  loc_00495DC7: call [ecx+00000100h]
  loc_00495DCD: fnclex
  loc_00495DCF: mov var_118, eax
  loc_00495DD5: cmp var_118, 00000000h
  loc_00495DDC: jge 00495E04h
  loc_00495DDE: push 00000100h
  loc_00495DE3: push 00419CCCh
  loc_00495DE8: mov edx, arg_8
  loc_00495DEB: mov eax, [edx+00000034h]
  loc_00495DEE: push eax
  loc_00495DEF: mov ecx, var_118
  loc_00495DF5: push ecx
  loc_00495DF6: call [004010A8h] ; __vbaHresultCheckObj
  loc_00495DFC: mov var_168, eax
  loc_00495E02: jmp 00495E0Eh
  loc_00495E04: mov var_168, 00000000h
  loc_00495E0E: lea ecx, var_44
  loc_00495E11: call [004013ACh] ; __vbaFreeObj
  loc_00495E17: lea ecx, var_58
  loc_00495E1A: call [00401034h] ; __vbaFreeVar
  loc_00495E20: mov var_4, 00000038h
  loc_00495E27: mov var_C4, 00419E90h ; "Qt_CartJogador"
  loc_00495E31: mov var_CC, 00000008h
  loc_00495E3B: push 00000000h
  loc_00495E3D: push 00000000h
  loc_00495E3F: mov edx, arg_8
  loc_00495E42: mov eax, [edx]
  loc_00495E44: mov ecx, arg_8
  loc_00495E47: push ecx
  loc_00495E48: call [eax+00000378h]
  loc_00495E4E: push eax
  loc_00495E4F: lea edx, var_44
  loc_00495E52: push edx
  loc_00495E53: call [004010FCh] ; __vbaObjSet
  loc_00495E59: push eax
  loc_00495E5A: lea eax, var_58
  loc_00495E5D: push eax
  loc_00495E5E: call [004011D4h] ; __vbaLateIdCallLd
  loc_00495E64: add esp, 00000010h
  loc_00495E67: mov ecx, eax
  loc_00495E69: mov eax, 00000010h
  loc_00495E6E: call 0040C690h ; __vbaChkstk
  loc_00495E73: mov edx, esp
  loc_00495E75: mov eax, [ecx]
  loc_00495E77: mov [edx], eax
  loc_00495E79: mov eax, [ecx+00000004h]
  loc_00495E7C: mov [edx+00000004h], eax
  loc_00495E7F: mov eax, [ecx+00000008h]
  loc_00495E82: mov [edx+00000008h], eax
  loc_00495E85: mov ecx, [ecx+0000000Ch]
  loc_00495E88: mov [edx+0000000Ch], ecx
  loc_00495E8B: mov eax, 00000010h
  loc_00495E90: call 0040C690h ; __vbaChkstk
  loc_00495E95: mov edx, esp
  loc_00495E97: mov eax, var_CC
  loc_00495E9D: mov [edx], eax
  loc_00495E9F: mov ecx, var_C8
  loc_00495EA5: mov [edx+00000004h], ecx
  loc_00495EA8: mov eax, var_C4
  loc_00495EAE: mov [edx+00000008h], eax
  loc_00495EB1: mov ecx, var_C0
  loc_00495EB7: mov [edx+0000000Ch], ecx
  loc_00495EBA: mov edx, arg_8
  loc_00495EBD: mov eax, [edx+00000034h]
  loc_00495EC0: mov ecx, arg_8
  loc_00495EC3: mov edx, [ecx+00000034h]
  loc_00495EC6: mov ecx, [edx]
  loc_00495EC8: push eax
  loc_00495EC9: call [ecx+00000100h]
  loc_00495ECF: fnclex
  loc_00495ED1: mov var_118, eax
  loc_00495ED7: cmp var_118, 00000000h
  loc_00495EDE: jge 00495F06h
  loc_00495EE0: push 00000100h
  loc_00495EE5: push 00419CCCh
  loc_00495EEA: mov edx, arg_8
  loc_00495EED: mov eax, [edx+00000034h]
  loc_00495EF0: push eax
  loc_00495EF1: mov ecx, var_118
  loc_00495EF7: push ecx
  loc_00495EF8: call [004010A8h] ; __vbaHresultCheckObj
  loc_00495EFE: mov var_16C, eax
  loc_00495F04: jmp 00495F10h
  loc_00495F06: mov var_16C, 00000000h
  loc_00495F10: lea ecx, var_44
  loc_00495F13: call [004013ACh] ; __vbaFreeObj
  loc_00495F19: lea ecx, var_58
  loc_00495F1C: call [00401034h] ; __vbaFreeVar
  loc_00495F22: mov var_4, 0000003Ah
  loc_00495F29: mov var_C4, 00419DD8h ; "TipoRodada"
  loc_00495F33: mov var_CC, 00000008h
  loc_00495F3D: push 00000000h
  loc_00495F3F: push 0000002Eh
  loc_00495F41: mov edx, arg_8
  loc_00495F44: mov eax, [edx]
  loc_00495F46: mov ecx, arg_8
  loc_00495F49: push ecx
  loc_00495F4A: call [eax+0000036Ch]
  loc_00495F50: push eax
  loc_00495F51: lea edx, var_44
  loc_00495F54: push edx
  loc_00495F55: call [004010FCh] ; __vbaObjSet
  loc_00495F5B: push eax
  loc_00495F5C: lea eax, var_58
  loc_00495F5F: push eax
  loc_00495F60: call [004011D4h] ; __vbaLateIdCallLd
  loc_00495F66: add esp, 00000010h
  loc_00495F69: mov ecx, eax
  loc_00495F6B: mov eax, 00000010h
  loc_00495F70: call 0040C690h ; __vbaChkstk
  loc_00495F75: mov edx, esp
  loc_00495F77: mov eax, [ecx]
  loc_00495F79: mov [edx], eax
  loc_00495F7B: mov eax, [ecx+00000004h]
  loc_00495F7E: mov [edx+00000004h], eax
  loc_00495F81: mov eax, [ecx+00000008h]
  loc_00495F84: mov [edx+00000008h], eax
  loc_00495F87: mov ecx, [ecx+0000000Ch]
  loc_00495F8A: mov [edx+0000000Ch], ecx
  loc_00495F8D: mov eax, 00000010h
  loc_00495F92: call 0040C690h ; __vbaChkstk
  loc_00495F97: mov edx, esp
  loc_00495F99: mov eax, var_CC
  loc_00495F9F: mov [edx], eax
  loc_00495FA1: mov ecx, var_C8
  loc_00495FA7: mov [edx+00000004h], ecx
  loc_00495FAA: mov eax, var_C4
  loc_00495FB0: mov [edx+00000008h], eax
  loc_00495FB3: mov ecx, var_C0
  loc_00495FB9: mov [edx+0000000Ch], ecx
  loc_00495FBC: mov edx, arg_8
  loc_00495FBF: mov eax, [edx+00000034h]
  loc_00495FC2: mov ecx, arg_8
  loc_00495FC5: mov edx, [ecx+00000034h]
  loc_00495FC8: mov ecx, [edx]
  loc_00495FCA: push eax
  loc_00495FCB: call [ecx+00000100h]
  loc_00495FD1: fnclex
  loc_00495FD3: mov var_118, eax
  loc_00495FD9: cmp var_118, 00000000h
  loc_00495FE0: jge 00496008h
  loc_00495FE2: push 00000100h
  loc_00495FE7: push 00419CCCh
  loc_00495FEC: mov edx, arg_8
  loc_00495FEF: mov eax, [edx+00000034h]
  loc_00495FF2: push eax
  loc_00495FF3: mov ecx, var_118
  loc_00495FF9: push ecx
  loc_00495FFA: call [004010A8h] ; __vbaHresultCheckObj
  loc_00496000: mov var_170, eax
  loc_00496006: jmp 00496012h
  loc_00496008: mov var_170, 00000000h
  loc_00496012: lea ecx, var_44
  loc_00496015: call [004013ACh] ; __vbaFreeObj
  loc_0049601B: lea ecx, var_58
  loc_0049601E: call [00401034h] ; __vbaFreeVar
  loc_00496024: mov var_4, 0000003Ch
  loc_0049602B: mov var_D4, FFFFFFFFh
  loc_00496035: mov var_DC, 0000000Bh
  loc_0049603F: mov var_C4, 00419EF8h ; "Fl_HabilitarPreVenda"
  loc_00496049: mov var_CC, 00000008h
  loc_00496053: mov eax, 00000010h
  loc_00496058: call 0040C690h ; __vbaChkstk
  loc_0049605D: mov edx, esp
  loc_0049605F: mov eax, var_DC
  loc_00496065: mov [edx], eax
  loc_00496067: mov ecx, var_D8
  loc_0049606D: mov [edx+00000004h], ecx
  loc_00496070: mov eax, var_D4
  loc_00496076: mov [edx+00000008h], eax
  loc_00496079: mov ecx, var_D0
  loc_0049607F: mov [edx+0000000Ch], ecx
  loc_00496082: mov eax, 00000010h
  loc_00496087: call 0040C690h ; __vbaChkstk
  loc_0049608C: mov edx, esp
  loc_0049608E: mov eax, var_CC
  loc_00496094: mov [edx], eax
  loc_00496096: mov ecx, var_C8
  loc_0049609C: mov [edx+00000004h], ecx
  loc_0049609F: mov eax, var_C4
  loc_004960A5: mov [edx+00000008h], eax
  loc_004960A8: mov ecx, var_C0
  loc_004960AE: mov [edx+0000000Ch], ecx
  loc_004960B1: mov edx, arg_8
  loc_004960B4: mov eax, [edx+00000034h]
  loc_004960B7: mov ecx, arg_8
  loc_004960BA: mov edx, [ecx+00000034h]
  loc_004960BD: mov ecx, [edx]
  loc_004960BF: push eax
  loc_004960C0: call [ecx+00000100h]
  loc_004960C6: fnclex
  loc_004960C8: mov var_118, eax
  loc_004960CE: cmp var_118, 00000000h
  loc_004960D5: jge 004960FDh
  loc_004960D7: push 00000100h
  loc_004960DC: push 00419CCCh
  loc_004960E1: mov edx, arg_8
  loc_004960E4: mov eax, [edx+00000034h]
  loc_004960E7: push eax
  loc_004960E8: mov ecx, var_118
  loc_004960EE: push ecx
  loc_004960EF: call [004010A8h] ; __vbaHresultCheckObj
  loc_004960F5: mov var_174, eax
  loc_004960FB: jmp 00496107h
  loc_004960FD: mov var_174, 00000000h
  loc_00496107: mov var_4, 0000003Eh
  loc_0049610E: mov var_D4, 00000000h
  loc_00496118: mov var_DC, 00000002h
  loc_00496122: mov var_C4, 0041D0FCh ; "Situacao"
  loc_0049612C: mov var_CC, 00000008h
  loc_00496136: mov eax, 00000010h
  loc_0049613B: call 0040C690h ; __vbaChkstk
  loc_00496140: mov edx, esp
  loc_00496142: mov eax, var_DC
  loc_00496148: mov [edx], eax
  loc_0049614A: mov ecx, var_D8
  loc_00496150: mov [edx+00000004h], ecx
  loc_00496153: mov eax, var_D4
  loc_00496159: mov [edx+00000008h], eax
  loc_0049615C: mov ecx, var_D0
  loc_00496162: mov [edx+0000000Ch], ecx
  loc_00496165: mov eax, 00000010h
  loc_0049616A: call 0040C690h ; __vbaChkstk
  loc_0049616F: mov edx, esp
  loc_00496171: mov eax, var_CC
  loc_00496177: mov [edx], eax
  loc_00496179: mov ecx, var_C8
  loc_0049617F: mov [edx+00000004h], ecx
  loc_00496182: mov eax, var_C4
  loc_00496188: mov [edx+00000008h], eax
  loc_0049618B: mov ecx, var_C0
  loc_00496191: mov [edx+0000000Ch], ecx
  loc_00496194: mov edx, arg_8
  loc_00496197: mov eax, [edx+00000034h]
  loc_0049619A: mov ecx, arg_8
  loc_0049619D: mov edx, [ecx+00000034h]
  loc_004961A0: mov ecx, [edx]
  loc_004961A2: push eax
  loc_004961A3: call [ecx+00000100h]
  loc_004961A9: fnclex
  loc_004961AB: mov var_118, eax
  loc_004961B1: cmp var_118, 00000000h
  loc_004961B8: jge 004961E0h
  loc_004961BA: push 00000100h
  loc_004961BF: push 00419CCCh
  loc_004961C4: mov edx, arg_8
  loc_004961C7: mov eax, [edx+00000034h]
  loc_004961CA: push eax
  loc_004961CB: mov ecx, var_118
  loc_004961D1: push ecx
  loc_004961D2: call [004010A8h] ; __vbaHresultCheckObj
  loc_004961D8: mov var_178, eax
  loc_004961DE: jmp 004961EAh
  loc_004961E0: mov var_178, 00000000h
  loc_004961EA: mov var_4, 00000040h
  loc_004961F1: mov var_D4, 80020004h
  loc_004961FB: mov var_DC, 0000000Ah
  loc_00496205: mov var_C4, 80020004h
  loc_0049620F: mov var_CC, 0000000Ah
  loc_00496219: mov eax, 00000010h
  loc_0049621E: call 0040C690h ; __vbaChkstk
  loc_00496223: mov edx, esp
  loc_00496225: mov eax, var_DC
  loc_0049622B: mov [edx], eax
  loc_0049622D: mov ecx, var_D8
  loc_00496233: mov [edx+00000004h], ecx
  loc_00496236: mov eax, var_D4
  loc_0049623C: mov [edx+00000008h], eax
  loc_0049623F: mov ecx, var_D0
  loc_00496245: mov [edx+0000000Ch], ecx
  loc_00496248: mov eax, 00000010h
  loc_0049624D: call 0040C690h ; __vbaChkstk
  loc_00496252: mov edx, esp
  loc_00496254: mov eax, var_CC
  loc_0049625A: mov [edx], eax
  loc_0049625C: mov ecx, var_C8
  loc_00496262: mov [edx+00000004h], ecx
  loc_00496265: mov eax, var_C4
  loc_0049626B: mov [edx+00000008h], eax
  loc_0049626E: mov ecx, var_C0
  loc_00496274: mov [edx+0000000Ch], ecx
  loc_00496277: mov edx, arg_8
  loc_0049627A: mov eax, [edx+00000034h]
  loc_0049627D: mov ecx, arg_8
  loc_00496280: mov edx, [ecx+00000034h]
  loc_00496283: mov ecx, [edx]
  loc_00496285: push eax
  loc_00496286: call [ecx+000000ACh]
  loc_0049628C: fnclex
  loc_0049628E: mov var_118, eax
  loc_00496294: cmp var_118, 00000000h
  loc_0049629B: jge 004962C3h
  loc_0049629D: push 000000ACh
  loc_004962A2: push 00419CCCh
  loc_004962A7: mov edx, arg_8
  loc_004962AA: mov eax, [edx+00000034h]
  loc_004962AD: push eax
  loc_004962AE: mov ecx, var_118
  loc_004962B4: push ecx
  loc_004962B5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004962BB: mov var_17C, eax
  loc_004962C1: jmp 004962CDh
  loc_004962C3: mov var_17C, 00000000h
  loc_004962CD: mov var_4, 00000042h
  loc_004962D4: call [00401110h] ; rtcDoEvents
  loc_004962DA: mov var_4, 00000044h
  loc_004962E1: push 00000000h
  loc_004962E3: push 00000000h
  loc_004962E5: mov edx, arg_8
  loc_004962E8: mov eax, [edx]
  loc_004962EA: mov ecx, arg_8
  loc_004962ED: push ecx
  loc_004962EE: call [eax+00000380h]
  loc_004962F4: push eax
  loc_004962F5: lea edx, var_44
  loc_004962F8: push edx
  loc_004962F9: call [004010FCh] ; __vbaObjSet
  loc_004962FF: push eax
  loc_00496300: lea eax, var_58
  loc_00496303: push eax
  loc_00496304: call [004011D4h] ; __vbaLateIdCallLd
  loc_0049630A: add esp, 00000010h
  loc_0049630D: lea ecx, var_38
  loc_00496310: mov var_C4, ecx
  loc_00496316: mov var_CC, 00004007h
  loc_00496320: lea edx, var_CC
  loc_00496326: push edx
  loc_00496327: lea eax, var_58
  loc_0049632A: push eax
  loc_0049632B: call [004012D4h] ; __vbaR8Var
  loc_00496331: sub esp, 00000008h
  loc_00496334: fstp real8 ptr [esp]
  loc_00496337: push 0041D2BCh ; "n"
  loc_0049633C: lea ecx, var_68
  loc_0049633F: push ecx
  loc_00496340: call [004010A0h] ; rtcDateAdd
  loc_00496346: lea edx, var_68
  loc_00496349: push edx
  loc_0049634A: call [00401278h] ; __vbaDateVar
  loc_00496350: fstp real8 ptr var_38
  loc_00496353: lea ecx, var_44
  loc_00496356: call [004013ACh] ; __vbaFreeObj
  loc_0049635C: lea eax, var_68
  loc_0049635F: push eax
  loc_00496360: lea ecx, var_58
  loc_00496363: push ecx
  loc_00496364: push 00000002h
  loc_00496366: call [0040104Ch] ; __vbaFreeVarList
  loc_0049636C: add esp, 0000000Ch
  loc_0049636F: jmp 0049526Fh
  loc_00496374: mov var_4, 00000048h
  loc_0049637B: mov var_C4, 00000000h
  loc_00496385: mov var_CC, 00000003h
  loc_0049638F: mov eax, 00000010h
  loc_00496394: call 0040C690h ; __vbaChkstk
  loc_00496399: mov edx, esp
  loc_0049639B: mov eax, var_CC
  loc_004963A1: mov [edx], eax
  loc_004963A3: mov ecx, var_C8
  loc_004963A9: mov [edx+00000004h], ecx
  loc_004963AC: mov eax, var_C4
  loc_004963B2: mov [edx+00000008h], eax
  loc_004963B5: mov ecx, var_C0
  loc_004963BB: mov [edx+0000000Ch], ecx
  loc_004963BE: mov edx, arg_8
  loc_004963C1: mov eax, [edx+00000034h]
  loc_004963C4: mov ecx, arg_8
  loc_004963C7: mov edx, [ecx+00000034h]
  loc_004963CA: mov ecx, [edx]
  loc_004963CC: push eax
  loc_004963CD: call [ecx+000000C0h]
  loc_004963D3: fnclex
  loc_004963D5: mov var_118, eax
  loc_004963DB: cmp var_118, 00000000h
  loc_004963E2: jge 0049640Ah
  loc_004963E4: push 000000C0h
  loc_004963E9: push 00419CCCh
  loc_004963EE: mov edx, arg_8
  loc_004963F1: mov eax, [edx+00000034h]
  loc_004963F4: push eax
  loc_004963F5: mov ecx, var_118
  loc_004963FB: push ecx
  loc_004963FC: call [004010A8h] ; __vbaHresultCheckObj
  loc_00496402: mov var_180, eax
  loc_00496408: jmp 00496414h
  loc_0049640A: mov var_180, 00000000h
  loc_00496414: mov var_4, 0000004Ah
  loc_0049641B: push 0041C864h ; "Data"
  loc_00496420: mov edx, arg_8
  loc_00496423: mov eax, [edx+00000034h]
  loc_00496426: mov ecx, arg_8
  loc_00496429: mov edx, [ecx+00000034h]
  loc_0049642C: mov ecx, [edx]
  loc_0049642E: push eax
  loc_0049642F: call [ecx+000000D4h]
  loc_00496435: fnclex
  loc_00496437: mov var_118, eax
  loc_0049643D: cmp var_118, 00000000h
  loc_00496444: jge 0049646Ch
  loc_00496446: push 000000D4h
  loc_0049644B: push 00419CCCh
  loc_00496450: mov edx, arg_8
  loc_00496453: mov eax, [edx+00000034h]
  loc_00496456: push eax
  loc_00496457: mov ecx, var_118
  loc_0049645D: push ecx
  loc_0049645E: call [004010A8h] ; __vbaHresultCheckObj
  loc_00496464: mov var_184, eax
  loc_0049646A: jmp 00496476h
  loc_0049646C: mov var_184, 00000000h
  loc_00496476: mov var_4, 0000004Ch
  loc_0049647D: mov edx, arg_8
  loc_00496480: mov eax, [edx+00000034h]
  loc_00496483: mov var_C4, eax
  loc_00496489: mov var_CC, 00000009h
  loc_00496493: mov eax, 00000010h
  loc_00496498: call 0040C690h ; __vbaChkstk
  loc_0049649D: mov ecx, esp
  loc_0049649F: mov edx, var_CC
  loc_004964A5: mov [ecx], edx
  loc_004964A7: mov eax, var_C8
  loc_004964AD: mov [ecx+00000004h], eax
  loc_004964B0: mov edx, var_C4
  loc_004964B6: mov [ecx+00000008h], edx
  loc_004964B9: mov eax, var_C0
  loc_004964BF: mov [ecx+0000000Ch], eax
  loc_004964C2: push 00000000h
  loc_004964C4: push 00000009h
  loc_004964C6: mov ecx, arg_8
  loc_004964C9: mov edx, [ecx]
  loc_004964CB: mov eax, arg_8
  loc_004964CE: push eax
  loc_004964CF: call [edx+0000038Ch]
  loc_004964D5: push eax
  loc_004964D6: lea ecx, var_44
  loc_004964D9: push ecx
  loc_004964DA: call [004010FCh] ; __vbaObjSet
  loc_004964E0: push eax
  loc_004964E1: call [0040124Ch] ; __vbaLateIdStAd
  loc_004964E7: add esp, 0000001Ch
  loc_004964EA: lea ecx, var_44
  loc_004964ED: call [004013ACh] ; __vbaFreeObj
  loc_004964F3: mov var_4, 0000004Eh
  loc_004964FA: call [00401270h] ; rtcBeep
  loc_00496500: mov var_4, 00000050h
  loc_00496507: mov var_80, 80020004h
  loc_0049650E: mov var_88, 0000000Ah
  loc_00496518: mov var_70, 80020004h
  loc_0049651F: mov var_78, 0000000Ah
  loc_00496526: mov var_D4, 0041CFE8h ; "Programação Diária"
  loc_00496530: mov var_DC, 00000008h
  loc_0049653A: lea edx, var_DC
  loc_00496540: lea ecx, var_68
  loc_00496543: call [0040130Ch] ; __vbaVarDup
  loc_00496549: mov var_C4, 0041D2DCh ; "Processo Concluído !!!"
  loc_00496553: mov var_CC, 00000008h
  loc_0049655D: lea edx, var_CC
  loc_00496563: lea ecx, var_58
  loc_00496566: call [0040130Ch] ; __vbaVarDup
  loc_0049656C: lea edx, var_88
  loc_00496572: push edx
  loc_00496573: lea eax, var_78
  loc_00496576: push eax
  loc_00496577: lea ecx, var_68
  loc_0049657A: push ecx
  loc_0049657B: push 00000040h
  loc_0049657D: lea edx, var_58
  loc_00496580: push edx
  loc_00496581: call [004010F4h] ; rtcMsgBox
  loc_00496587: lea eax, var_88
  loc_0049658D: push eax
  loc_0049658E: lea ecx, var_78
  loc_00496591: push ecx
  loc_00496592: lea edx, var_68
  loc_00496595: push edx
  loc_00496596: lea eax, var_58
  loc_00496599: push eax
  loc_0049659A: push 00000004h
  loc_0049659C: call [0040104Ch] ; __vbaFreeVarList
  loc_004965A2: add esp, 00000014h
  loc_004965A5: jmp 004967B0h
  loc_004965AA: mov var_4, 00000055h
  loc_004965B1: mov edx, 0041D200h ; "cmdProcessar_Click"
  loc_004965B6: lea ecx, var_40
  loc_004965B9: call [004012B8h] ; __vbaStrCopy
  loc_004965BF: mov edx, 00418510h ; "frmProgramacao"
  loc_004965C4: lea ecx, var_3C
  loc_004965C7: call [004012B8h] ; __vbaStrCopy
  loc_004965CD: lea ecx, var_40
  loc_004965D0: push ecx
  loc_004965D1: lea edx, var_3C
  loc_004965D4: push edx
  loc_004965D5: call 004D89D0h
  loc_004965DA: mov var_128, eax
  loc_004965E0: lea eax, var_40
  loc_004965E3: push eax
  loc_004965E4: lea ecx, var_3C
  loc_004965E7: push ecx
  loc_004965E8: push 00000002h
  loc_004965EA: call [004012C8h] ; __vbaFreeStrList
  loc_004965F0: add esp, 0000000Ch
  loc_004965F3: mov edx, var_128
  loc_004965F9: mov var_188, edx
  loc_004965FF: cmp var_188, 00000003h
  loc_00496606: jz 0049662Ch
  loc_00496608: cmp var_188, 00000004h
  loc_0049660F: jz 00496790h
  loc_00496615: cmp var_188, 00000005h
  loc_0049661C: jz 004967A1h
  loc_00496622: jmp 004967B0h
  loc_00496627: jmp 004967B0h
  loc_0049662C: mov var_4, 00000057h
  loc_00496633: call [004012DCh] ; rtcErrObj
  loc_00496639: push eax
  loc_0049663A: lea eax, var_48
  loc_0049663D: push eax
  loc_0049663E: call [004010FCh] ; __vbaObjSet
  loc_00496644: mov var_120, eax
  loc_0049664A: mov var_80, 80020004h
  loc_00496651: mov var_88, 0000000Ah
  loc_0049665B: mov var_70, 80020004h
  loc_00496662: mov var_78, 0000000Ah
  loc_00496669: mov var_60, 80020004h
  loc_00496670: mov var_68, 0000000Ah
  loc_00496677: mov var_50, 80020004h
  loc_0049667E: mov var_58, 0000000Ah
  loc_00496685: call [004012DCh] ; rtcErrObj
  loc_0049668B: push eax
  loc_0049668C: lea ecx, var_44
  loc_0049668F: push ecx
  loc_00496690: call [004010FCh] ; __vbaObjSet
  loc_00496696: mov var_118, eax
  loc_0049669C: lea edx, var_114
  loc_004966A2: push edx
  loc_004966A3: mov eax, var_118
  loc_004966A9: mov ecx, [eax]
  loc_004966AB: mov edx, var_118
  loc_004966B1: push edx
  loc_004966B2: call [ecx+0000001Ch]
  loc_004966B5: fnclex
  loc_004966B7: mov var_11C, eax
  loc_004966BD: cmp var_11C, 00000000h
  loc_004966C4: jge 004966E9h
  loc_004966C6: push 0000001Ch
  loc_004966C8: push 004188D4h
  loc_004966CD: mov eax, var_118
  loc_004966D3: push eax
  loc_004966D4: mov ecx, var_11C
  loc_004966DA: push ecx
  loc_004966DB: call [004010A8h] ; __vbaHresultCheckObj
  loc_004966E1: mov var_18C, eax
  loc_004966E7: jmp 004966F3h
  loc_004966E9: mov var_18C, 00000000h
  loc_004966F3: lea edx, var_88
  loc_004966F9: push edx
  loc_004966FA: lea eax, var_78
  loc_004966FD: push eax
  loc_004966FE: lea ecx, var_68
  loc_00496701: push ecx
  loc_00496702: lea edx, var_58
  loc_00496705: push edx
  loc_00496706: mov eax, var_114
  loc_0049670C: push eax
  loc_0049670D: mov ecx, var_120
  loc_00496713: mov edx, [ecx]
  loc_00496715: mov eax, var_120
  loc_0049671B: push eax
  loc_0049671C: call [edx+00000044h]
  loc_0049671F: fnclex
  loc_00496721: mov var_124, eax
  loc_00496727: cmp var_124, 00000000h
  loc_0049672E: jge 00496753h
  loc_00496730: push 00000044h
  loc_00496732: push 004188D4h
  loc_00496737: mov ecx, var_120
  loc_0049673D: push ecx
  loc_0049673E: mov edx, var_124
  loc_00496744: push edx
  loc_00496745: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049674B: mov var_190, eax
  loc_00496751: jmp 0049675Dh
  loc_00496753: mov var_190, 00000000h
  loc_0049675D: lea eax, var_48
  loc_00496760: push eax
  loc_00496761: lea ecx, var_44
  loc_00496764: push ecx
  loc_00496765: push 00000002h
  loc_00496767: call [00401058h] ; __vbaFreeObjList
  loc_0049676D: add esp, 0000000Ch
  loc_00496770: lea edx, var_88
  loc_00496776: push edx
  loc_00496777: lea eax, var_78
  loc_0049677A: push eax
  loc_0049677B: lea ecx, var_68
  loc_0049677E: push ecx
  loc_0049677F: lea edx, var_58
  loc_00496782: push edx
  loc_00496783: push 00000004h
  loc_00496785: call [0040104Ch] ; __vbaFreeVarList
  loc_0049678B: add esp, 00000014h
  loc_0049678E: jmp 004967B0h
  loc_00496790: mov var_4, 00000059h
  loc_00496797: push FFFFFFFEh
  loc_00496799: call [0040107Ch] ; __vbaResume
  loc_0049679F: jmp 004967B0h
  loc_004967A1: mov var_4, 0000005Bh
  loc_004967A8: push FFFFFFFFh
  loc_004967AA: call [0040107Ch] ; __vbaResume
  loc_004967B0: call [004010E0h] ; __vbaExitProc
  loc_004967B6: fwait
  loc_004967B7: push 00496828h
  loc_004967BC: jmp 00496827h
  loc_004967BE: lea eax, var_40
  loc_004967C1: push eax
  loc_004967C2: lea ecx, var_3C
  loc_004967C5: push ecx
  loc_004967C6: push 00000002h
  loc_004967C8: call [004012C8h] ; __vbaFreeStrList
  loc_004967CE: add esp, 0000000Ch
  loc_004967D1: lea edx, var_48
  loc_004967D4: push edx
  loc_004967D5: lea eax, var_44
  loc_004967D8: push eax
  loc_004967D9: push 00000002h
  loc_004967DB: call [00401058h] ; __vbaFreeObjList
  loc_004967E1: add esp, 0000000Ch
  loc_004967E4: lea ecx, var_B8
  loc_004967EA: push ecx
  loc_004967EB: lea edx, var_A8
  loc_004967F1: push edx
  loc_004967F2: lea eax, var_98
  loc_004967F8: push eax
  loc_004967F9: lea ecx, var_88
  loc_004967FF: push ecx
  loc_00496800: lea edx, var_78
  loc_00496803: push edx
  loc_00496804: lea eax, var_68
  loc_00496807: push eax
  loc_00496808: lea ecx, var_58
  loc_0049680B: push ecx
  loc_0049680C: push 00000007h
  loc_0049680E: call [0040104Ch] ; __vbaFreeVarList
  loc_00496814: add esp, 00000020h
  loc_00496817: lea edx, var_BC
  loc_0049681D: push edx
  loc_0049681E: push 00000000h
  loc_00496820: call [004010C4h] ; __vbaAryDestruct
  loc_00496826: ret
  loc_00496827: ret
  loc_00496828: mov eax, arg_8
  loc_0049682B: mov ecx, [eax]
  loc_0049682D: mov edx, arg_8
  loc_00496830: push edx
  loc_00496831: call [ecx+00000008h]
  loc_00496834: mov eax, var_10
  loc_00496837: mov ecx, var_20
  loc_0049683A: mov fs:[00000000h], ecx
  loc_00496841: pop edi
  loc_00496842: pop esi
  loc_00496843: pop ebx
  loc_00496844: mov esp, ebp
  loc_00496846: pop ebp
  loc_00496847: retn 0004h
End Sub

Private Sub cmdChecaInconsistencia_UnknownEvent_9 '493D60
  loc_00493D60: push ebp
  loc_00493D61: mov ebp, esp
  loc_00493D63: sub esp, 00000018h
  loc_00493D66: push 0040C696h ; __vbaExceptHandler
  loc_00493D6B: mov eax, fs:[00000000h]
  loc_00493D71: push eax
  loc_00493D72: mov fs:[00000000h], esp
  loc_00493D79: mov eax, 000000FCh
  loc_00493D7E: call 0040C690h ; __vbaChkstk
  loc_00493D83: push ebx
  loc_00493D84: push esi
  loc_00493D85: push edi
  loc_00493D86: mov var_18, esp
  loc_00493D89: mov var_14, 00404170h
  loc_00493D90: mov eax, arg_8
  loc_00493D93: and eax, 00000001h
  loc_00493D96: mov var_10, eax
  loc_00493D99: mov ecx, arg_8
  loc_00493D9C: and ecx, FFFFFFFEh
  loc_00493D9F: mov arg_8, ecx
  loc_00493DA2: mov var_C, 00000000h
  loc_00493DA9: mov edx, arg_8
  loc_00493DAC: mov eax, [edx]
  loc_00493DAE: mov ecx, arg_8
  loc_00493DB1: push ecx
  loc_00493DB2: call [eax+00000004h]
  loc_00493DB5: mov var_4, 00000001h
  loc_00493DBC: mov var_4, 00000002h
  loc_00493DC3: push 00000001h
  loc_00493DC5: call [004010F8h] ; __vbaOnError
  loc_00493DCB: mov var_4, 00000005h
  loc_00493DD2: mov var_28, 0007h
  loc_00493DD8: mov var_4, 00000008h
  loc_00493DDF: mov var_9C, 00000000h
  loc_00493DE9: lea edx, var_9C
  loc_00493DEF: push edx
  loc_00493DF0: call [00401278h] ; __vbaDateVar
  loc_00493DF6: fstp real8 ptr var_30
  loc_00493DF9: mov var_4, 0000000Ch
  loc_00493E00: mov var_34, 0000h
  loc_00493E06: mov var_4, 0000000Eh
  loc_00493E0D: push 00000000h
  loc_00493E0F: push 0000006Bh
  loc_00493E11: mov eax, arg_8
  loc_00493E14: mov ecx, [eax]
  loc_00493E16: mov edx, arg_8
  loc_00493E19: push edx
  loc_00493E1A: call [ecx+0000038Ch]
  loc_00493E20: push eax
  loc_00493E21: lea eax, var_44
  loc_00493E24: push eax
  loc_00493E25: call [004010FCh] ; __vbaObjSet
  loc_00493E2B: push eax
  loc_00493E2C: lea ecx, var_5C
  loc_00493E2F: push ecx
  loc_00493E30: call [004011D4h] ; __vbaLateIdCallLd
  loc_00493E36: add esp, 00000010h
  loc_00493E39: push eax
  loc_00493E3A: call [00401120h] ; __vbaBoolVar
  loc_00493E40: mov si, ax
  loc_00493E43: push 00000000h
  loc_00493E45: push 0000006Ch
  loc_00493E47: mov edx, arg_8
  loc_00493E4A: mov eax, [edx]
  loc_00493E4C: mov ecx, arg_8
  loc_00493E4F: push ecx
  loc_00493E50: call [eax+0000038Ch]
  loc_00493E56: push eax
  loc_00493E57: lea edx, var_48
  loc_00493E5A: push edx
  loc_00493E5B: call [004010FCh] ; __vbaObjSet
  loc_00493E61: push eax
  loc_00493E62: lea eax, var_6C
  loc_00493E65: push eax
  loc_00493E66: call [004011D4h] ; __vbaLateIdCallLd
  loc_00493E6C: add esp, 00000010h
  loc_00493E6F: push eax
  loc_00493E70: call [00401120h] ; __vbaBoolVar
  loc_00493E76: and si, ax
  loc_00493E79: not si
  loc_00493E7C: mov var_D4, si
  loc_00493E83: lea ecx, var_48
  loc_00493E86: push ecx
  loc_00493E87: lea edx, var_44
  loc_00493E8A: push edx
  loc_00493E8B: push 00000002h
  loc_00493E8D: call [00401058h] ; __vbaFreeObjList
  loc_00493E93: add esp, 0000000Ch
  loc_00493E96: lea eax, var_6C
  loc_00493E99: push eax
  loc_00493E9A: lea ecx, var_5C
  loc_00493E9D: push ecx
  loc_00493E9E: push 00000002h
  loc_00493EA0: call [0040104Ch] ; __vbaFreeVarList
  loc_00493EA6: add esp, 0000000Ch
  loc_00493EA9: movsx edx, var_D4
  loc_00493EB0: test edx, edx
  loc_00493EB2: jz 00493EECh
  loc_00493EB4: mov var_4, 0000000Fh
  loc_00493EBB: push 00000000h
  loc_00493EBD: push 00000067h
  loc_00493EBF: mov eax, arg_8
  loc_00493EC2: mov ecx, [eax]
  loc_00493EC4: mov edx, arg_8
  loc_00493EC7: push edx
  loc_00493EC8: call [ecx+0000038Ch]
  loc_00493ECE: push eax
  loc_00493ECF: lea eax, var_44
  loc_00493ED2: push eax
  loc_00493ED3: call [004010FCh] ; __vbaObjSet
  loc_00493ED9: push eax
  loc_00493EDA: call [00401044h] ; __vbaLateIdCall
  loc_00493EE0: add esp, 0000000Ch
  loc_00493EE3: lea ecx, var_44
  loc_00493EE6: call [004013ACh] ; __vbaFreeObj
  loc_00493EEC: mov var_4, 00000012h
  loc_00493EF3: mov ecx, arg_8
  loc_00493EF6: mov edx, [ecx]
  loc_00493EF8: mov eax, arg_8
  loc_00493EFB: push eax
  loc_00493EFC: call [edx+0000038Ch]
  loc_00493F02: push eax
  loc_00493F03: lea ecx, var_E4
  loc_00493F09: push ecx
  loc_00493F0A: call [004010FCh] ; __vbaObjSet
  loc_00493F10: mov var_4, 00000014h
  loc_00493F17: push 00000000h
  loc_00493F19: push 0000006Ch
  loc_00493F1B: mov edx, var_E4
  loc_00493F21: push edx
  loc_00493F22: lea eax, var_5C
  loc_00493F25: push eax
  loc_00493F26: call [004011D4h] ; __vbaLateIdCallLd
  loc_00493F2C: add esp, 00000010h
  loc_00493F2F: push eax
  loc_00493F30: call [00401120h] ; __vbaBoolVar
  loc_00493F36: not ax
  loc_00493F39: mov var_D4, ax
  loc_00493F40: lea ecx, var_5C
  loc_00493F43: call [00401034h] ; __vbaFreeVar
  loc_00493F49: movsx ecx, var_D4
  loc_00493F50: test ecx, ecx
  loc_00493F52: jz 004944C1h
  loc_00493F58: mov var_4, 00000016h
  loc_00493F5F: push 0041D190h ; "00:00:00"
  loc_00493F64: call [00401238h] ; __vbaDateStr
  loc_00493F6A: fcomp real8 ptr var_30
  loc_00493F6D: fnstsw ax
  loc_00493F6F: test ah, 40h
  loc_00493F72: jnz 004943A1h
  loc_00493F78: mov var_4, 00000019h
  loc_00493F7F: mov var_94, 0041C864h ; "Data"
  loc_00493F89: mov var_9C, 00000008h
  loc_00493F93: push 00000000h
  loc_00493F95: push 00000015h
  loc_00493F97: push 0041C588h
  loc_00493F9C: mov eax, 00000010h
  loc_00493FA1: call 0040C690h ; __vbaChkstk
  loc_00493FA6: mov edx, esp
  loc_00493FA8: mov eax, var_9C
  loc_00493FAE: mov [edx], eax
  loc_00493FB0: mov ecx, var_98
  loc_00493FB6: mov [edx+00000004h], ecx
  loc_00493FB9: mov eax, var_94
  loc_00493FBF: mov [edx+00000008h], eax
  loc_00493FC2: mov ecx, var_90
  loc_00493FC8: mov [edx+0000000Ch], ecx
  loc_00493FCB: push 00000001h
  loc_00493FCD: push 00000000h
  loc_00493FCF: push 0041C6D8h
  loc_00493FD4: push 00000000h
  loc_00493FD6: push 00000008h
  loc_00493FD8: mov edx, arg_8
  loc_00493FDB: mov eax, [edx]
  loc_00493FDD: mov ecx, arg_8
  loc_00493FE0: push ecx
  loc_00493FE1: call [eax+0000038Ch]
  loc_00493FE7: push eax
  loc_00493FE8: lea edx, var_44
  loc_00493FEB: push edx
  loc_00493FEC: call [004010FCh] ; __vbaObjSet
  loc_00493FF2: push eax
  loc_00493FF3: lea eax, var_5C
  loc_00493FF6: push eax
  loc_00493FF7: call [004011D4h] ; __vbaLateIdCallLd
  loc_00493FFD: add esp, 00000010h
  loc_00494000: push eax
  loc_00494001: call [004011C4h] ; __vbaCastObjVar
  loc_00494007: push eax
  loc_00494008: lea ecx, var_48
  loc_0049400B: push ecx
  loc_0049400C: call [004010FCh] ; __vbaObjSet
  loc_00494012: push eax
  loc_00494013: lea edx, var_6C
  loc_00494016: push edx
  loc_00494017: call [004011D4h] ; __vbaLateIdCallLd
  loc_0049401D: add esp, 00000020h
  loc_00494020: push eax
  loc_00494021: call [004011C4h] ; __vbaCastObjVar
  loc_00494027: push eax
  loc_00494028: lea eax, var_4C
  loc_0049402B: push eax
  loc_0049402C: call [004010FCh] ; __vbaObjSet
  loc_00494032: push eax
  loc_00494033: lea ecx, var_7C
  loc_00494036: push ecx
  loc_00494037: call [004011D4h] ; __vbaLateIdCallLd
  loc_0049403D: add esp, 00000010h
  loc_00494040: lea edx, var_30
  loc_00494043: mov var_B4, edx
  loc_00494049: mov var_BC, 00004007h
  loc_00494053: push 00000001h
  loc_00494055: push 00000001h
  loc_00494057: lea eax, var_7C
  loc_0049405A: push eax
  loc_0049405B: lea ecx, var_BC
  loc_00494061: push ecx
  loc_00494062: push 0041893Ch ; "s"
  loc_00494067: lea edx, var_8C
  loc_0049406D: push edx
  loc_0049406E: call [004010A4h] ; rtcDateDiff
  loc_00494074: lea eax, var_8C
  loc_0049407A: push eax
  loc_0049407B: call [004012E8h] ; __vbaI4Var
  loc_00494081: mov var_24, eax
  loc_00494084: lea ecx, var_4C
  loc_00494087: push ecx
  loc_00494088: lea edx, var_48
  loc_0049408B: push edx
  loc_0049408C: lea eax, var_44
  loc_0049408F: push eax
  loc_00494090: push 00000003h
  loc_00494092: call [00401058h] ; __vbaFreeObjList
  loc_00494098: add esp, 00000010h
  loc_0049409B: lea ecx, var_8C
  loc_004940A1: push ecx
  loc_004940A2: lea edx, var_7C
  loc_004940A5: push edx
  loc_004940A6: lea eax, var_6C
  loc_004940A9: push eax
  loc_004940AA: lea ecx, var_5C
  loc_004940AD: push ecx
  loc_004940AE: push 00000004h
  loc_004940B0: call [0040104Ch] ; __vbaFreeVarList
  loc_004940B6: add esp, 00000014h
  loc_004940B9: mov var_4, 0000001Bh
  loc_004940C0: mov dx, var_28
  loc_004940C4: imul dx, dx, 003Ch
  loc_004940C8: jo 00494A33h
  loc_004940CE: movsx eax, dx
  loc_004940D1: cmp var_24, eax
  loc_004940D4: jge 004941DBh
  loc_004940DA: mov var_4, 0000001Dh
  loc_004940E1: mov var_A4, FFFFFFFFh
  loc_004940EB: mov var_AC, 00000002h
  loc_004940F5: mov var_94, 0041D1A8h ; "Fl_Inconsistente"
  loc_004940FF: mov var_9C, 00000008h
  loc_00494109: mov eax, 00000010h
  loc_0049410E: call 0040C690h ; __vbaChkstk
  loc_00494113: mov ecx, esp
  loc_00494115: mov edx, var_AC
  loc_0049411B: mov [ecx], edx
  loc_0049411D: mov eax, var_A8
  loc_00494123: mov [ecx+00000004h], eax
  loc_00494126: mov edx, var_A4
  loc_0049412C: mov [ecx+00000008h], edx
  loc_0049412F: mov eax, var_A0
  loc_00494135: mov [ecx+0000000Ch], eax
  loc_00494138: mov eax, 00000010h
  loc_0049413D: call 0040C690h ; __vbaChkstk
  loc_00494142: mov ecx, esp
  loc_00494144: mov edx, var_9C
  loc_0049414A: mov [ecx], edx
  loc_0049414C: mov eax, var_98
  loc_00494152: mov [ecx+00000004h], eax
  loc_00494155: mov edx, var_94
  loc_0049415B: mov [ecx+00000008h], edx
  loc_0049415E: mov eax, var_90
  loc_00494164: mov [ecx+0000000Ch], eax
  loc_00494167: mov ecx, arg_8
  loc_0049416A: mov edx, [ecx+00000034h]
  loc_0049416D: mov eax, arg_8
  loc_00494170: mov ecx, [eax+00000034h]
  loc_00494173: mov eax, [ecx]
  loc_00494175: push edx
  loc_00494176: call [eax+00000100h]
  loc_0049417C: fnclex
  loc_0049417E: mov var_D4, eax
  loc_00494184: cmp var_D4, 00000000h
  loc_0049418B: jge 004941B3h
  loc_0049418D: push 00000100h
  loc_00494192: push 00419CCCh
  loc_00494197: mov ecx, arg_8
  loc_0049419A: mov edx, [ecx+00000034h]
  loc_0049419D: push edx
  loc_0049419E: mov eax, var_D4
  loc_004941A4: push eax
  loc_004941A5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004941AB: mov var_100, eax
  loc_004941B1: jmp 004941BDh
  loc_004941B3: mov var_100, 00000000h
  loc_004941BD: mov var_4, 0000001Fh
  loc_004941C4: mov cx, var_34
  loc_004941C8: add cx, 0001h
  loc_004941CC: jo 00494A33h
  loc_004941D2: mov var_34, cx
  loc_004941D6: jmp 004942BEh
  loc_004941DB: mov var_4, 00000023h
  loc_004941E2: mov var_A4, 00000000h
  loc_004941EC: mov var_AC, 00000002h
  loc_004941F6: mov var_94, 0041D1A8h ; "Fl_Inconsistente"
  loc_00494200: mov var_9C, 00000008h
  loc_0049420A: mov eax, 00000010h
  loc_0049420F: call 0040C690h ; __vbaChkstk
  loc_00494214: mov edx, esp
  loc_00494216: mov eax, var_AC
  loc_0049421C: mov [edx], eax
  loc_0049421E: mov ecx, var_A8
  loc_00494224: mov [edx+00000004h], ecx
  loc_00494227: mov eax, var_A4
  loc_0049422D: mov [edx+00000008h], eax
  loc_00494230: mov ecx, var_A0
  loc_00494236: mov [edx+0000000Ch], ecx
  loc_00494239: mov eax, 00000010h
  loc_0049423E: call 0040C690h ; __vbaChkstk
  loc_00494243: mov edx, esp
  loc_00494245: mov eax, var_9C
  loc_0049424B: mov [edx], eax
  loc_0049424D: mov ecx, var_98
  loc_00494253: mov [edx+00000004h], ecx
  loc_00494256: mov eax, var_94
  loc_0049425C: mov [edx+00000008h], eax
  loc_0049425F: mov ecx, var_90
  loc_00494265: mov [edx+0000000Ch], ecx
  loc_00494268: mov edx, arg_8
  loc_0049426B: mov eax, [edx+00000034h]
  loc_0049426E: mov ecx, arg_8
  loc_00494271: mov edx, [ecx+00000034h]
  loc_00494274: mov ecx, [edx]
  loc_00494276: push eax
  loc_00494277: call [ecx+00000100h]
  loc_0049427D: fnclex
  loc_0049427F: mov var_D4, eax
  loc_00494285: cmp var_D4, 00000000h
  loc_0049428C: jge 004942B4h
  loc_0049428E: push 00000100h
  loc_00494293: push 00419CCCh
  loc_00494298: mov edx, arg_8
  loc_0049429B: mov eax, [edx+00000034h]
  loc_0049429E: push eax
  loc_0049429F: mov ecx, var_D4
  loc_004942A5: push ecx
  loc_004942A6: call [004010A8h] ; __vbaHresultCheckObj
  loc_004942AC: mov var_104, eax
  loc_004942B2: jmp 004942BEh
  loc_004942B4: mov var_104, 00000000h
  loc_004942BE: mov var_4, 00000027h
  loc_004942C5: mov var_A4, 80020004h
  loc_004942CF: mov var_AC, 0000000Ah
  loc_004942D9: mov var_94, 80020004h
  loc_004942E3: mov var_9C, 0000000Ah
  loc_004942ED: mov eax, 00000010h
  loc_004942F2: call 0040C690h ; __vbaChkstk
  loc_004942F7: mov edx, esp
  loc_004942F9: mov eax, var_AC
  loc_004942FF: mov [edx], eax
  loc_00494301: mov ecx, var_A8
  loc_00494307: mov [edx+00000004h], ecx
  loc_0049430A: mov eax, var_A4
  loc_00494310: mov [edx+00000008h], eax
  loc_00494313: mov ecx, var_A0
  loc_00494319: mov [edx+0000000Ch], ecx
  loc_0049431C: mov eax, 00000010h
  loc_00494321: call 0040C690h ; __vbaChkstk
  loc_00494326: mov edx, esp
  loc_00494328: mov eax, var_9C
  loc_0049432E: mov [edx], eax
  loc_00494330: mov ecx, var_98
  loc_00494336: mov [edx+00000004h], ecx
  loc_00494339: mov eax, var_94
  loc_0049433F: mov [edx+00000008h], eax
  loc_00494342: mov ecx, var_90
  loc_00494348: mov [edx+0000000Ch], ecx
  loc_0049434B: mov edx, arg_8
  loc_0049434E: mov eax, [edx+00000034h]
  loc_00494351: mov ecx, arg_8
  loc_00494354: mov edx, [ecx+00000034h]
  loc_00494357: mov ecx, [edx]
  loc_00494359: push eax
  loc_0049435A: call [ecx+000000ACh]
  loc_00494360: fnclex
  loc_00494362: mov var_D4, eax
  loc_00494368: cmp var_D4, 00000000h
  loc_0049436F: jge 00494397h
  loc_00494371: push 000000ACh
  loc_00494376: push 00419CCCh
  loc_0049437B: mov edx, arg_8
  loc_0049437E: mov eax, [edx+00000034h]
  loc_00494381: push eax
  loc_00494382: mov ecx, var_D4
  loc_00494388: push ecx
  loc_00494389: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049438F: mov var_108, eax
  loc_00494395: jmp 004943A1h
  loc_00494397: mov var_108, 00000000h
  loc_004943A1: mov var_4, 0000002Bh
  loc_004943A8: mov var_94, 0041C864h ; "Data"
  loc_004943B2: mov var_9C, 00000008h
  loc_004943BC: push 00000000h
  loc_004943BE: push 00000015h
  loc_004943C0: push 0041C588h
  loc_004943C5: mov eax, 00000010h
  loc_004943CA: call 0040C690h ; __vbaChkstk
  loc_004943CF: mov edx, esp
  loc_004943D1: mov eax, var_9C
  loc_004943D7: mov [edx], eax
  loc_004943D9: mov ecx, var_98
  loc_004943DF: mov [edx+00000004h], ecx
  loc_004943E2: mov eax, var_94
  loc_004943E8: mov [edx+00000008h], eax
  loc_004943EB: mov ecx, var_90
  loc_004943F1: mov [edx+0000000Ch], ecx
  loc_004943F4: push 00000001h
  loc_004943F6: push 00000000h
  loc_004943F8: push 0041C6D8h
  loc_004943FD: push 00000000h
  loc_004943FF: push 00000008h
  loc_00494401: mov edx, arg_8
  loc_00494404: mov eax, [edx]
  loc_00494406: mov ecx, arg_8
  loc_00494409: push ecx
  loc_0049440A: call [eax+0000038Ch]
  loc_00494410: push eax
  loc_00494411: lea edx, var_44
  loc_00494414: push edx
  loc_00494415: call [004010FCh] ; __vbaObjSet
  loc_0049441B: push eax
  loc_0049441C: lea eax, var_5C
  loc_0049441F: push eax
  loc_00494420: call [004011D4h] ; __vbaLateIdCallLd
  loc_00494426: add esp, 00000010h
  loc_00494429: push eax
  loc_0049442A: call [004011C4h] ; __vbaCastObjVar
  loc_00494430: push eax
  loc_00494431: lea ecx, var_48
  loc_00494434: push ecx
  loc_00494435: call [004010FCh] ; __vbaObjSet
  loc_0049443B: push eax
  loc_0049443C: lea edx, var_6C
  loc_0049443F: push edx
  loc_00494440: call [004011D4h] ; __vbaLateIdCallLd
  loc_00494446: add esp, 00000020h
  loc_00494449: push eax
  loc_0049444A: call [004011C4h] ; __vbaCastObjVar
  loc_00494450: push eax
  loc_00494451: lea eax, var_4C
  loc_00494454: push eax
  loc_00494455: call [004010FCh] ; __vbaObjSet
  loc_0049445B: push eax
  loc_0049445C: lea ecx, var_7C
  loc_0049445F: push ecx
  loc_00494460: call [004011D4h] ; __vbaLateIdCallLd
  loc_00494466: add esp, 00000010h
  loc_00494469: push eax
  loc_0049446A: call [00401278h] ; __vbaDateVar
  loc_00494470: fstp real8 ptr var_30
  loc_00494473: lea edx, var_4C
  loc_00494476: push edx
  loc_00494477: lea eax, var_48
  loc_0049447A: push eax
  loc_0049447B: lea ecx, var_44
  loc_0049447E: push ecx
  loc_0049447F: push 00000003h
  loc_00494481: call [00401058h] ; __vbaFreeObjList
  loc_00494487: add esp, 00000010h
  loc_0049448A: lea edx, var_7C
  loc_0049448D: push edx
  loc_0049448E: lea eax, var_6C
  loc_00494491: push eax
  loc_00494492: lea ecx, var_5C
  loc_00494495: push ecx
  loc_00494496: push 00000003h
  loc_00494498: call [0040104Ch] ; __vbaFreeVarList
  loc_0049449E: add esp, 00000010h
  loc_004944A1: mov var_4, 0000002Dh
  loc_004944A8: push 00000000h
  loc_004944AA: push 00000069h
  loc_004944AC: mov edx, var_E4
  loc_004944B2: push edx
  loc_004944B3: call [00401044h] ; __vbaLateIdCall
  loc_004944B9: add esp, 0000000Ch
  loc_004944BC: jmp 00493F10h
  loc_004944C1: mov var_4, 00000031h
  loc_004944C8: push 00000000h
  loc_004944CA: lea eax, var_E4
  loc_004944D0: push eax
  loc_004944D1: call [00401108h] ; __vbaObjSetAddref
  loc_004944D7: mov var_4, 00000033h
  loc_004944DE: movsx ecx, var_34
  loc_004944E2: test ecx, ecx
  loc_004944E4: jnz 004945EDh
  loc_004944EA: mov var_4, 00000035h
  loc_004944F1: mov edx, arg_8
  loc_004944F4: mov eax, [edx]
  loc_004944F6: mov ecx, arg_8
  loc_004944F9: push ecx
  loc_004944FA: call [eax+000002FCh]
  loc_00494500: push eax
  loc_00494501: lea edx, var_44
  loc_00494504: push edx
  loc_00494505: call [004010FCh] ; __vbaObjSet
  loc_0049450B: mov var_D4, eax
  loc_00494511: push 00418F58h
  loc_00494516: mov eax, var_D4
  loc_0049451C: mov ecx, [eax]
  loc_0049451E: mov edx, var_D4
  loc_00494524: push edx
  loc_00494525: call [ecx+00000054h]
  loc_00494528: fnclex
  loc_0049452A: mov var_D8, eax
  loc_00494530: cmp var_D8, 00000000h
  loc_00494537: jge 0049455Ch
  loc_00494539: push 00000054h
  loc_0049453B: push 00419F6Ch
  loc_00494540: mov eax, var_D4
  loc_00494546: push eax
  loc_00494547: mov ecx, var_D8
  loc_0049454D: push ecx
  loc_0049454E: call [004010A8h] ; __vbaHresultCheckObj
  loc_00494554: mov var_10C, eax
  loc_0049455A: jmp 00494566h
  loc_0049455C: mov var_10C, 00000000h
  loc_00494566: lea ecx, var_44
  loc_00494569: call [004013ACh] ; __vbaFreeObj
  loc_0049456F: mov var_4, 00000037h
  loc_00494576: mov var_94, FFFFFFFFh
  loc_00494580: mov var_9C, 0000000Bh
  loc_0049458A: mov eax, 00000010h
  loc_0049458F: call 0040C690h ; __vbaChkstk
  loc_00494594: mov edx, esp
  loc_00494596: mov eax, var_9C
  loc_0049459C: mov [edx], eax
  loc_0049459E: mov ecx, var_98
  loc_004945A4: mov [edx+00000004h], ecx
  loc_004945A7: mov eax, var_94
  loc_004945AD: mov [edx+00000008h], eax
  loc_004945B0: mov ecx, var_90
  loc_004945B6: mov [edx+0000000Ch], ecx
  loc_004945B9: push 8001000Dh
  loc_004945BE: mov edx, arg_8
  loc_004945C1: mov eax, [edx]
  loc_004945C3: mov ecx, arg_8
  loc_004945C6: push ecx
  loc_004945C7: call [eax+00000394h]
  loc_004945CD: push eax
  loc_004945CE: lea edx, var_44
  loc_004945D1: push edx
  loc_004945D2: call [004010FCh] ; __vbaObjSet
  loc_004945D8: push eax
  loc_004945D9: call [0040137Ch] ; __vbaLateIdSt
  loc_004945DF: lea ecx, var_44
  loc_004945E2: call [004013ACh] ; __vbaFreeObj
  loc_004945E8: jmp 00494796h
  loc_004945ED: mov var_4, 0000003Bh
  loc_004945F4: mov eax, arg_8
  loc_004945F7: mov ecx, [eax]
  loc_004945F9: mov edx, arg_8
  loc_004945FC: push edx
  loc_004945FD: call [ecx+000002FCh]
  loc_00494603: push eax
  loc_00494604: lea eax, var_44
  loc_00494607: push eax
  loc_00494608: call [004010FCh] ; __vbaObjSet
  loc_0049460E: mov var_D4, eax
  loc_00494614: push 0041D1D0h ; "Há "
  loc_00494619: mov cx, var_34
  loc_0049461D: push ecx
  loc_0049461E: call [0040100Ch] ; __vbaStrI2
  loc_00494624: mov edx, eax
  loc_00494626: lea ecx, var_3C
  loc_00494629: call [00401358h] ; __vbaStrMove
  loc_0049462F: push eax
  loc_00494630: call [00401084h] ; __vbaStrCat
  loc_00494636: mov var_64, eax
  loc_00494639: mov var_6C, 00000008h
  loc_00494640: push 0000000Dh
  loc_00494642: lea edx, var_5C
  loc_00494645: push edx
  loc_00494646: call [00401254h] ; rtcVarBstrFromAnsi
  loc_0049464C: mov var_94, 0041D1DCh ; "Inconsistências"
  loc_00494656: mov var_9C, 00000008h
  loc_00494660: lea eax, var_6C
  loc_00494663: push eax
  loc_00494664: lea ecx, var_5C
  loc_00494667: push ecx
  loc_00494668: lea edx, var_7C
  loc_0049466B: push edx
  loc_0049466C: call [0040126Ch] ; __vbaVarCat
  loc_00494672: push eax
  loc_00494673: lea eax, var_9C
  loc_00494679: push eax
  loc_0049467A: lea ecx, var_8C
  loc_00494680: push ecx
  loc_00494681: call [0040126Ch] ; __vbaVarCat
  loc_00494687: push eax
  loc_00494688: lea edx, var_40
  loc_0049468B: push edx
  loc_0049468C: call [00401268h] ; __vbaStrVarVal
  loc_00494692: push eax
  loc_00494693: mov eax, var_D4
  loc_00494699: mov ecx, [eax]
  loc_0049469B: mov edx, var_D4
  loc_004946A1: push edx
  loc_004946A2: call [ecx+00000054h]
  loc_004946A5: fnclex
  loc_004946A7: mov var_D8, eax
  loc_004946AD: cmp var_D8, 00000000h
  loc_004946B4: jge 004946D9h
  loc_004946B6: push 00000054h
  loc_004946B8: push 00419F6Ch
  loc_004946BD: mov eax, var_D4
  loc_004946C3: push eax
  loc_004946C4: mov ecx, var_D8
  loc_004946CA: push ecx
  loc_004946CB: call [004010A8h] ; __vbaHresultCheckObj
  loc_004946D1: mov var_110, eax
  loc_004946D7: jmp 004946E3h
  loc_004946D9: mov var_110, 00000000h
  loc_004946E3: lea edx, var_40
  loc_004946E6: push edx
  loc_004946E7: lea eax, var_3C
  loc_004946EA: push eax
  loc_004946EB: push 00000002h
  loc_004946ED: call [004012C8h] ; __vbaFreeStrList
  loc_004946F3: add esp, 0000000Ch
  loc_004946F6: lea ecx, var_44
  loc_004946F9: call [004013ACh] ; __vbaFreeObj
  loc_004946FF: lea ecx, var_8C
  loc_00494705: push ecx
  loc_00494706: lea edx, var_7C
  loc_00494709: push edx
  loc_0049470A: lea eax, var_5C
  loc_0049470D: push eax
  loc_0049470E: lea ecx, var_6C
  loc_00494711: push ecx
  loc_00494712: push 00000004h
  loc_00494714: call [0040104Ch] ; __vbaFreeVarList
  loc_0049471A: add esp, 00000014h
  loc_0049471D: mov var_4, 0000003Dh
  loc_00494724: mov var_94, 00000000h
  loc_0049472E: mov var_9C, 0000000Bh
  loc_00494738: mov eax, 00000010h
  loc_0049473D: call 0040C690h ; __vbaChkstk
  loc_00494742: mov edx, esp
  loc_00494744: mov eax, var_9C
  loc_0049474A: mov [edx], eax
  loc_0049474C: mov ecx, var_98
  loc_00494752: mov [edx+00000004h], ecx
  loc_00494755: mov eax, var_94
  loc_0049475B: mov [edx+00000008h], eax
  loc_0049475E: mov ecx, var_90
  loc_00494764: mov [edx+0000000Ch], ecx
  loc_00494767: push 8001000Dh
  loc_0049476C: mov edx, arg_8
  loc_0049476F: mov eax, [edx]
  loc_00494771: mov ecx, arg_8
  loc_00494774: push ecx
  loc_00494775: call [eax+00000394h]
  loc_0049477B: push eax
  loc_0049477C: lea edx, var_44
  loc_0049477F: push edx
  loc_00494780: call [004010FCh] ; __vbaObjSet
  loc_00494786: push eax
  loc_00494787: call [0040137Ch] ; __vbaLateIdSt
  loc_0049478D: lea ecx, var_44
  loc_00494790: call [004013ACh] ; __vbaFreeObj
  loc_00494796: jmp 004949A4h
  loc_0049479B: mov var_4, 00000042h
  loc_004947A2: mov edx, 0041D150h ; "cmdChecaInconsistencia_Click"
  loc_004947A7: lea ecx, var_40
  loc_004947AA: call [004012B8h] ; __vbaStrCopy
  loc_004947B0: mov edx, 00418510h ; "frmProgramacao"
  loc_004947B5: lea ecx, var_3C
  loc_004947B8: call [004012B8h] ; __vbaStrCopy
  loc_004947BE: lea eax, var_40
  loc_004947C1: push eax
  loc_004947C2: lea ecx, var_3C
  loc_004947C5: push ecx
  loc_004947C6: call 004D89D0h
  loc_004947CB: mov var_E8, eax
  loc_004947D1: lea edx, var_40
  loc_004947D4: push edx
  loc_004947D5: lea eax, var_3C
  loc_004947D8: push eax
  loc_004947D9: push 00000002h
  loc_004947DB: call [004012C8h] ; __vbaFreeStrList
  loc_004947E1: add esp, 0000000Ch
  loc_004947E4: mov ecx, var_E8
  loc_004947EA: mov var_114, ecx
  loc_004947F0: cmp var_114, 00000003h
  loc_004947F7: jz 0049481Dh
  loc_004947F9: cmp var_114, 00000004h
  loc_00494800: jz 00494984h
  loc_00494806: cmp var_114, 00000005h
  loc_0049480D: jz 00494995h
  loc_00494813: jmp 004949A4h
  loc_00494818: jmp 004949A4h
  loc_0049481D: mov var_4, 00000044h
  loc_00494824: call [004012DCh] ; rtcErrObj
  loc_0049482A: push eax
  loc_0049482B: lea edx, var_48
  loc_0049482E: push edx
  loc_0049482F: call [004010FCh] ; __vbaObjSet
  loc_00494835: mov var_DC, eax
  loc_0049483B: mov var_84, 80020004h
  loc_00494845: mov var_8C, 0000000Ah
  loc_0049484F: mov var_74, 80020004h
  loc_00494856: mov var_7C, 0000000Ah
  loc_0049485D: mov var_64, 80020004h
  loc_00494864: mov var_6C, 0000000Ah
  loc_0049486B: mov var_54, 80020004h
  loc_00494872: mov var_5C, 0000000Ah
  loc_00494879: call [004012DCh] ; rtcErrObj
  loc_0049487F: push eax
  loc_00494880: lea eax, var_44
  loc_00494883: push eax
  loc_00494884: call [004010FCh] ; __vbaObjSet
  loc_0049488A: mov var_D4, eax
  loc_00494890: lea ecx, var_D0
  loc_00494896: push ecx
  loc_00494897: mov edx, var_D4
  loc_0049489D: mov eax, [edx]
  loc_0049489F: mov ecx, var_D4
  loc_004948A5: push ecx
  loc_004948A6: call [eax+0000001Ch]
  loc_004948A9: fnclex
  loc_004948AB: mov var_D8, eax
  loc_004948B1: cmp var_D8, 00000000h
  loc_004948B8: jge 004948DDh
  loc_004948BA: push 0000001Ch
  loc_004948BC: push 004188D4h
  loc_004948C1: mov edx, var_D4
  loc_004948C7: push edx
  loc_004948C8: mov eax, var_D8
  loc_004948CE: push eax
  loc_004948CF: call [004010A8h] ; __vbaHresultCheckObj
  loc_004948D5: mov var_118, eax
  loc_004948DB: jmp 004948E7h
  loc_004948DD: mov var_118, 00000000h
  loc_004948E7: lea ecx, var_8C
  loc_004948ED: push ecx
  loc_004948EE: lea edx, var_7C
  loc_004948F1: push edx
  loc_004948F2: lea eax, var_6C
  loc_004948F5: push eax
  loc_004948F6: lea ecx, var_5C
  loc_004948F9: push ecx
  loc_004948FA: mov edx, var_D0
  loc_00494900: push edx
  loc_00494901: mov eax, var_DC
  loc_00494907: mov ecx, [eax]
  loc_00494909: mov edx, var_DC
  loc_0049490F: push edx
  loc_00494910: call [ecx+00000044h]
  loc_00494913: fnclex
  loc_00494915: mov var_E0, eax
  loc_0049491B: cmp var_E0, 00000000h
  loc_00494922: jge 00494947h
  loc_00494924: push 00000044h
  loc_00494926: push 004188D4h
  loc_0049492B: mov eax, var_DC
  loc_00494931: push eax
  loc_00494932: mov ecx, var_E0
  loc_00494938: push ecx
  loc_00494939: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049493F: mov var_11C, eax
  loc_00494945: jmp 00494951h
  loc_00494947: mov var_11C, 00000000h
  loc_00494951: lea edx, var_48
  loc_00494954: push edx
  loc_00494955: lea eax, var_44
  loc_00494958: push eax
  loc_00494959: push 00000002h
  loc_0049495B: call [00401058h] ; __vbaFreeObjList
  loc_00494961: add esp, 0000000Ch
  loc_00494964: lea ecx, var_8C
  loc_0049496A: push ecx
  loc_0049496B: lea edx, var_7C
  loc_0049496E: push edx
  loc_0049496F: lea eax, var_6C
  loc_00494972: push eax
  loc_00494973: lea ecx, var_5C
  loc_00494976: push ecx
  loc_00494977: push 00000004h
  loc_00494979: call [0040104Ch] ; __vbaFreeVarList
  loc_0049497F: add esp, 00000014h
  loc_00494982: jmp 004949A4h
  loc_00494984: mov var_4, 00000046h
  loc_0049498B: push FFFFFFFEh
  loc_0049498D: call [0040107Ch] ; __vbaResume
  loc_00494993: jmp 004949A4h
  loc_00494995: mov var_4, 00000048h
  loc_0049499C: push FFFFFFFFh
  loc_0049499E: call [0040107Ch] ; __vbaResume
  loc_004949A4: call [004010E0h] ; __vbaExitProc
  loc_004949AA: fwait
  loc_004949AB: push 00494A11h
  loc_004949B0: jmp 004949FBh
  loc_004949B2: lea edx, var_40
  loc_004949B5: push edx
  loc_004949B6: lea eax, var_3C
  loc_004949B9: push eax
  loc_004949BA: push 00000002h
  loc_004949BC: call [004012C8h] ; __vbaFreeStrList
  loc_004949C2: add esp, 0000000Ch
  loc_004949C5: lea ecx, var_4C
  loc_004949C8: push ecx
  loc_004949C9: lea edx, var_48
  loc_004949CC: push edx
  loc_004949CD: lea eax, var_44
  loc_004949D0: push eax
  loc_004949D1: push 00000003h
  loc_004949D3: call [00401058h] ; __vbaFreeObjList
  loc_004949D9: add esp, 00000010h
  loc_004949DC: lea ecx, var_8C
  loc_004949E2: push ecx
  loc_004949E3: lea edx, var_7C
  loc_004949E6: push edx
  loc_004949E7: lea eax, var_6C
  loc_004949EA: push eax
  loc_004949EB: lea ecx, var_5C
  loc_004949EE: push ecx
  loc_004949EF: push 00000004h
  loc_004949F1: call [0040104Ch] ; __vbaFreeVarList
  loc_004949F7: add esp, 00000014h
  loc_004949FA: ret
  loc_004949FB: lea ecx, var_E4
  loc_00494A01: call [004013ACh] ; __vbaFreeObj
  loc_00494A07: lea ecx, var_38
  loc_00494A0A: call [004013ACh] ; __vbaFreeObj
  loc_00494A10: ret
  loc_00494A11: mov edx, arg_8
  loc_00494A14: mov eax, [edx]
  loc_00494A16: mov ecx, arg_8
  loc_00494A19: push ecx
  loc_00494A1A: call [eax+00000008h]
  loc_00494A1D: mov eax, var_10
  loc_00494A20: mov ecx, var_20
  loc_00494A23: mov fs:[00000000h], ecx
  loc_00494A2A: pop edi
  loc_00494A2B: pop esi
  loc_00494A2C: pop ebx
  loc_00494A2D: mov esp, ebp
  loc_00494A2F: pop ebp
  loc_00494A30: retn 0004h
End Sub

Private Sub txtQt_BolaMaxima_UnknownEvent_1 '49A830
  loc_0049A830: push ebp
  loc_0049A831: mov ebp, esp
  loc_0049A833: sub esp, 00000018h
  loc_0049A836: push 0040C696h ; __vbaExceptHandler
  loc_0049A83B: mov eax, fs:[00000000h]
  loc_0049A841: push eax
  loc_0049A842: mov fs:[00000000h], esp
  loc_0049A849: mov eax, 000000D4h
  loc_0049A84E: call 0040C690h ; __vbaChkstk
  loc_0049A853: push ebx
  loc_0049A854: push esi
  loc_0049A855: push edi
  loc_0049A856: mov var_18, esp
  loc_0049A859: mov var_14, 00404CD0h
  loc_0049A860: mov eax, arg_8
  loc_0049A863: and eax, 00000001h
  loc_0049A866: mov var_10, eax
  loc_0049A869: mov ecx, arg_8
  loc_0049A86C: and ecx, FFFFFFFEh
  loc_0049A86F: mov arg_8, ecx
  loc_0049A872: mov var_C, 00000000h
  loc_0049A879: mov edx, arg_8
  loc_0049A87C: mov eax, [edx]
  loc_0049A87E: mov ecx, arg_8
  loc_0049A881: push ecx
  loc_0049A882: call [eax+00000004h]
  loc_0049A885: mov var_4, 00000001h
  loc_0049A88C: mov var_4, 00000002h
  loc_0049A893: push 00000001h
  loc_0049A895: call [004010F8h] ; __vbaOnError
  loc_0049A89B: mov var_4, 00000005h
  loc_0049A8A2: mov var_24, 0000h
  loc_0049A8A8: mov var_4, 00000007h
  loc_0049A8AF: push 00000000h
  loc_0049A8B1: push 00000044h
  loc_0049A8B3: mov edx, arg_8
  loc_0049A8B6: mov eax, [edx]
  loc_0049A8B8: mov ecx, arg_8
  loc_0049A8BB: push ecx
  loc_0049A8BC: call [eax+00000360h]
  loc_0049A8C2: push eax
  loc_0049A8C3: lea edx, var_30
  loc_0049A8C6: push edx
  loc_0049A8C7: call [004010FCh] ; __vbaObjSet
  loc_0049A8CD: push eax
  loc_0049A8CE: lea eax, var_44
  loc_0049A8D1: push eax
  loc_0049A8D2: call [004011D4h] ; __vbaLateIdCallLd
  loc_0049A8D8: add esp, 00000010h
  loc_0049A8DB: push eax
  loc_0049A8DC: call [00401040h] ; __vbaStrVarMove
  loc_0049A8E2: mov edx, eax
  loc_0049A8E4: lea ecx, var_28
  loc_0049A8E7: call [00401358h] ; __vbaStrMove
  loc_0049A8ED: push eax
  loc_0049A8EE: call [004013B0h] ; rtcR8ValFromBstr
  loc_0049A8F4: call [00401140h] ; __vbaFpR8
  loc_0049A8FA: fcomp real8 ptr [00404E08h]
  loc_0049A900: fnstsw ax
  loc_0049A902: test ah, 01h
  loc_0049A905: jz 0049A913h
  loc_0049A907: mov var_E4, 00000001h
  loc_0049A911: jmp 0049A91Dh
  loc_0049A913: mov var_E4, 00000000h
  loc_0049A91D: mov ecx, var_E4
  loc_0049A923: neg ecx
  loc_0049A925: mov var_BC, cx
  loc_0049A92C: lea ecx, var_28
  loc_0049A92F: call [004013A8h] ; __vbaFreeStr
  loc_0049A935: lea ecx, var_30
  loc_0049A938: call [004013ACh] ; __vbaFreeObj
  loc_0049A93E: lea ecx, var_44
  loc_0049A941: call [00401034h] ; __vbaFreeVar
  loc_0049A947: movsx edx, var_BC
  loc_0049A94E: test edx, edx
  loc_0049A950: jz 0049AA09h
  loc_0049A956: mov var_4, 00000009h
  loc_0049A95D: mov var_24, FFFFFFh
  loc_0049A963: mov var_4, 0000000Bh
  loc_0049A96A: call [00401270h] ; rtcBeep
  loc_0049A970: mov var_4, 0000000Dh
  loc_0049A977: mov var_6C, 80020004h
  loc_0049A97E: mov var_74, 0000000Ah
  loc_0049A985: mov var_5C, 80020004h
  loc_0049A98C: mov var_64, 0000000Ah
  loc_0049A993: mov var_8C, 0041CFE8h ; "Programação Diária"
  loc_0049A99D: mov var_94, 00000008h
  loc_0049A9A7: lea edx, var_94
  loc_0049A9AD: lea ecx, var_54
  loc_0049A9B0: call [0040130Ch] ; __vbaVarDup
  loc_0049A9B6: mov var_7C, 0041D704h ; "A Qt. de Bola Máxima não pode ser inferior a 15."
  loc_0049A9BD: mov var_84, 00000008h
  loc_0049A9C7: lea edx, var_84
  loc_0049A9CD: lea ecx, var_44
  loc_0049A9D0: call [0040130Ch] ; __vbaVarDup
  loc_0049A9D6: lea eax, var_74
  loc_0049A9D9: push eax
  loc_0049A9DA: lea ecx, var_64
  loc_0049A9DD: push ecx
  loc_0049A9DE: lea edx, var_54
  loc_0049A9E1: push edx
  loc_0049A9E2: push 00000030h
  loc_0049A9E4: lea eax, var_44
  loc_0049A9E7: push eax
  loc_0049A9E8: call [004010F4h] ; rtcMsgBox
  loc_0049A9EE: lea ecx, var_74
  loc_0049A9F1: push ecx
  loc_0049A9F2: lea edx, var_64
  loc_0049A9F5: push edx
  loc_0049A9F6: lea eax, var_54
  loc_0049A9F9: push eax
  loc_0049A9FA: lea ecx, var_44
  loc_0049A9FD: push ecx
  loc_0049A9FE: push 00000004h
  loc_0049AA00: call [0040104Ch] ; __vbaFreeVarList
  loc_0049AA06: add esp, 00000014h
  loc_0049AA09: mov var_4, 00000011h
  loc_0049AA10: push 00000000h
  loc_0049AA12: push 00000044h
  loc_0049AA14: mov edx, arg_8
  loc_0049AA17: mov eax, [edx]
  loc_0049AA19: mov ecx, arg_8
  loc_0049AA1C: push ecx
  loc_0049AA1D: call [eax+00000360h]
  loc_0049AA23: push eax
  loc_0049AA24: lea edx, var_30
  loc_0049AA27: push edx
  loc_0049AA28: call [004010FCh] ; __vbaObjSet
  loc_0049AA2E: push eax
  loc_0049AA2F: lea eax, var_44
  loc_0049AA32: push eax
  loc_0049AA33: call [004011D4h] ; __vbaLateIdCallLd
  loc_0049AA39: add esp, 00000010h
  loc_0049AA3C: push eax
  loc_0049AA3D: call [00401040h] ; __vbaStrVarMove
  loc_0049AA43: mov edx, eax
  loc_0049AA45: lea ecx, var_28
  loc_0049AA48: call [00401358h] ; __vbaStrMove
  loc_0049AA4E: push eax
  loc_0049AA4F: call [004013B0h] ; rtcR8ValFromBstr
  loc_0049AA55: call [00401140h] ; __vbaFpR8
  loc_0049AA5B: fcomp real8 ptr [00404E00h]
  loc_0049AA61: fnstsw ax
  loc_0049AA63: test ah, 41h
  loc_0049AA66: jnz 0049AA74h
  loc_0049AA68: mov var_E8, 00000001h
  loc_0049AA72: jmp 0049AA7Eh
  loc_0049AA74: mov var_E8, 00000000h
  loc_0049AA7E: mov ecx, var_E8
  loc_0049AA84: neg ecx
  loc_0049AA86: mov var_BC, cx
  loc_0049AA8D: lea ecx, var_28
  loc_0049AA90: call [004013A8h] ; __vbaFreeStr
  loc_0049AA96: lea ecx, var_30
  loc_0049AA99: call [004013ACh] ; __vbaFreeObj
  loc_0049AA9F: lea ecx, var_44
  loc_0049AAA2: call [00401034h] ; __vbaFreeVar
  loc_0049AAA8: movsx edx, var_BC
  loc_0049AAAF: test edx, edx
  loc_0049AAB1: jz 0049AB6Ah
  loc_0049AAB7: mov var_4, 00000013h
  loc_0049AABE: mov var_24, FFFFFFh
  loc_0049AAC4: mov var_4, 00000015h
  loc_0049AACB: call [00401270h] ; rtcBeep
  loc_0049AAD1: mov var_4, 00000017h
  loc_0049AAD8: mov var_6C, 80020004h
  loc_0049AADF: mov var_74, 0000000Ah
  loc_0049AAE6: mov var_5C, 80020004h
  loc_0049AAED: mov var_64, 0000000Ah
  loc_0049AAF4: mov var_8C, 0041CFE8h ; "Programação Diária"
  loc_0049AAFE: mov var_94, 00000008h
  loc_0049AB08: lea edx, var_94
  loc_0049AB0E: lea ecx, var_54
  loc_0049AB11: call [0040130Ch] ; __vbaVarDup
  loc_0049AB17: mov var_7C, 0041D76Ch ; "A Qt. de Bola Máxima não pode ser superior a 90."
  loc_0049AB1E: mov var_84, 00000008h
  loc_0049AB28: lea edx, var_84
  loc_0049AB2E: lea ecx, var_44
  loc_0049AB31: call [0040130Ch] ; __vbaVarDup
  loc_0049AB37: lea eax, var_74
  loc_0049AB3A: push eax
  loc_0049AB3B: lea ecx, var_64
  loc_0049AB3E: push ecx
  loc_0049AB3F: lea edx, var_54
  loc_0049AB42: push edx
  loc_0049AB43: push 00000030h
  loc_0049AB45: lea eax, var_44
  loc_0049AB48: push eax
  loc_0049AB49: call [004010F4h] ; rtcMsgBox
  loc_0049AB4F: lea ecx, var_74
  loc_0049AB52: push ecx
  loc_0049AB53: lea edx, var_64
  loc_0049AB56: push edx
  loc_0049AB57: lea eax, var_54
  loc_0049AB5A: push eax
  loc_0049AB5B: lea ecx, var_44
  loc_0049AB5E: push ecx
  loc_0049AB5F: push 00000004h
  loc_0049AB61: call [0040104Ch] ; __vbaFreeVarList
  loc_0049AB67: add esp, 00000014h
  loc_0049AB6A: mov var_4, 0000001Bh
  loc_0049AB71: movsx edx, var_24
  loc_0049AB75: test edx, edx
  loc_0049AB77: jz 0049ABB4h
  loc_0049AB79: mov var_4, 0000001Ch
  loc_0049AB80: push 00000000h
  loc_0049AB82: push 80011000h
  loc_0049AB87: mov eax, arg_8
  loc_0049AB8A: mov ecx, [eax]
  loc_0049AB8C: mov edx, arg_8
  loc_0049AB8F: push edx
  loc_0049AB90: call [ecx+00000360h]
  loc_0049AB96: push eax
  loc_0049AB97: lea eax, var_30
  loc_0049AB9A: push eax
  loc_0049AB9B: call [004010FCh] ; __vbaObjSet
  loc_0049ABA1: push eax
  loc_0049ABA2: call [00401044h] ; __vbaLateIdCall
  loc_0049ABA8: add esp, 0000000Ch
  loc_0049ABAB: lea ecx, var_30
  loc_0049ABAE: call [004013ACh] ; __vbaFreeObj
  loc_0049ABB4: jmp 0049ADB6h
  loc_0049ABB9: mov var_4, 00000020h
  loc_0049ABC0: mov edx, 0041D6C8h ; "txtQt_BolaMaxima_LostFocus"
  loc_0049ABC5: lea ecx, var_2C
  loc_0049ABC8: call [004012B8h] ; __vbaStrCopy
  loc_0049ABCE: mov edx, 00418510h ; "frmProgramacao"
  loc_0049ABD3: lea ecx, var_28
  loc_0049ABD6: call [004012B8h] ; __vbaStrCopy
  loc_0049ABDC: lea ecx, var_2C
  loc_0049ABDF: push ecx
  loc_0049ABE0: lea edx, var_28
  loc_0049ABE3: push edx
  loc_0049ABE4: call 004D89D0h
  loc_0049ABE9: mov var_CC, eax
  loc_0049ABEF: lea eax, var_2C
  loc_0049ABF2: push eax
  loc_0049ABF3: lea ecx, var_28
  loc_0049ABF6: push ecx
  loc_0049ABF7: push 00000002h
  loc_0049ABF9: call [004012C8h] ; __vbaFreeStrList
  loc_0049ABFF: add esp, 0000000Ch
  loc_0049AC02: mov edx, var_CC
  loc_0049AC08: mov var_EC, edx
  loc_0049AC0E: cmp var_EC, 00000003h
  loc_0049AC15: jz 0049AC3Bh
  loc_0049AC17: cmp var_EC, 00000004h
  loc_0049AC1E: jz 0049AD96h
  loc_0049AC24: cmp var_EC, 00000005h
  loc_0049AC2B: jz 0049ADA7h
  loc_0049AC31: jmp 0049ADB6h
  loc_0049AC36: jmp 0049ADB6h
  loc_0049AC3B: mov var_4, 00000022h
  loc_0049AC42: call [004012DCh] ; rtcErrObj
  loc_0049AC48: push eax
  loc_0049AC49: lea eax, var_34
  loc_0049AC4C: push eax
  loc_0049AC4D: call [004010FCh] ; __vbaObjSet
  loc_0049AC53: mov var_C4, eax
  loc_0049AC59: mov var_6C, 80020004h
  loc_0049AC60: mov var_74, 0000000Ah
  loc_0049AC67: mov var_5C, 80020004h
  loc_0049AC6E: mov var_64, 0000000Ah
  loc_0049AC75: mov var_4C, 80020004h
  loc_0049AC7C: mov var_54, 0000000Ah
  loc_0049AC83: mov var_3C, 80020004h
  loc_0049AC8A: mov var_44, 0000000Ah
  loc_0049AC91: call [004012DCh] ; rtcErrObj
  loc_0049AC97: push eax
  loc_0049AC98: lea ecx, var_30
  loc_0049AC9B: push ecx
  loc_0049AC9C: call [004010FCh] ; __vbaObjSet
  loc_0049ACA2: mov var_BC, eax
  loc_0049ACA8: lea edx, var_B8
  loc_0049ACAE: push edx
  loc_0049ACAF: mov eax, var_BC
  loc_0049ACB5: mov ecx, [eax]
  loc_0049ACB7: mov edx, var_BC
  loc_0049ACBD: push edx
  loc_0049ACBE: call [ecx+0000001Ch]
  loc_0049ACC1: fnclex
  loc_0049ACC3: mov var_C0, eax
  loc_0049ACC9: cmp var_C0, 00000000h
  loc_0049ACD0: jge 0049ACF5h
  loc_0049ACD2: push 0000001Ch
  loc_0049ACD4: push 004188D4h
  loc_0049ACD9: mov eax, var_BC
  loc_0049ACDF: push eax
  loc_0049ACE0: mov ecx, var_C0
  loc_0049ACE6: push ecx
  loc_0049ACE7: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049ACED: mov var_F0, eax
  loc_0049ACF3: jmp 0049ACFFh
  loc_0049ACF5: mov var_F0, 00000000h
  loc_0049ACFF: lea edx, var_74
  loc_0049AD02: push edx
  loc_0049AD03: lea eax, var_64
  loc_0049AD06: push eax
  loc_0049AD07: lea ecx, var_54
  loc_0049AD0A: push ecx
  loc_0049AD0B: lea edx, var_44
  loc_0049AD0E: push edx
  loc_0049AD0F: mov eax, var_B8
  loc_0049AD15: push eax
  loc_0049AD16: mov ecx, var_C4
  loc_0049AD1C: mov edx, [ecx]
  loc_0049AD1E: mov eax, var_C4
  loc_0049AD24: push eax
  loc_0049AD25: call [edx+00000044h]
  loc_0049AD28: fnclex
  loc_0049AD2A: mov var_C8, eax
  loc_0049AD30: cmp var_C8, 00000000h
  loc_0049AD37: jge 0049AD5Ch
  loc_0049AD39: push 00000044h
  loc_0049AD3B: push 004188D4h
  loc_0049AD40: mov ecx, var_C4
  loc_0049AD46: push ecx
  loc_0049AD47: mov edx, var_C8
  loc_0049AD4D: push edx
  loc_0049AD4E: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049AD54: mov var_F4, eax
  loc_0049AD5A: jmp 0049AD66h
  loc_0049AD5C: mov var_F4, 00000000h
  loc_0049AD66: lea eax, var_34
  loc_0049AD69: push eax
  loc_0049AD6A: lea ecx, var_30
  loc_0049AD6D: push ecx
  loc_0049AD6E: push 00000002h
  loc_0049AD70: call [00401058h] ; __vbaFreeObjList
  loc_0049AD76: add esp, 0000000Ch
  loc_0049AD79: lea edx, var_74
  loc_0049AD7C: push edx
  loc_0049AD7D: lea eax, var_64
  loc_0049AD80: push eax
  loc_0049AD81: lea ecx, var_54
  loc_0049AD84: push ecx
  loc_0049AD85: lea edx, var_44
  loc_0049AD88: push edx
  loc_0049AD89: push 00000004h
  loc_0049AD8B: call [0040104Ch] ; __vbaFreeVarList
  loc_0049AD91: add esp, 00000014h
  loc_0049AD94: jmp 0049ADB6h
  loc_0049AD96: mov var_4, 00000024h
  loc_0049AD9D: push FFFFFFFEh
  loc_0049AD9F: call [0040107Ch] ; __vbaResume
  loc_0049ADA5: jmp 0049ADB6h
  loc_0049ADA7: mov var_4, 00000026h
  loc_0049ADAE: push FFFFFFFFh
  loc_0049ADB0: call [0040107Ch] ; __vbaResume
  loc_0049ADB6: call [004010E0h] ; __vbaExitProc
  loc_0049ADBC: fwait
  loc_0049ADBD: push 0049AE07h
  loc_0049ADC2: jmp 0049AE06h
  loc_0049ADC4: lea eax, var_2C
  loc_0049ADC7: push eax
  loc_0049ADC8: lea ecx, var_28
  loc_0049ADCB: push ecx
  loc_0049ADCC: push 00000002h
  loc_0049ADCE: call [004012C8h] ; __vbaFreeStrList
  loc_0049ADD4: add esp, 0000000Ch
  loc_0049ADD7: lea edx, var_34
  loc_0049ADDA: push edx
  loc_0049ADDB: lea eax, var_30
  loc_0049ADDE: push eax
  loc_0049ADDF: push 00000002h
  loc_0049ADE1: call [00401058h] ; __vbaFreeObjList
  loc_0049ADE7: add esp, 0000000Ch
  loc_0049ADEA: lea ecx, var_74
  loc_0049ADED: push ecx
  loc_0049ADEE: lea edx, var_64
  loc_0049ADF1: push edx
  loc_0049ADF2: lea eax, var_54
  loc_0049ADF5: push eax
  loc_0049ADF6: lea ecx, var_44
  loc_0049ADF9: push ecx
  loc_0049ADFA: push 00000004h
  loc_0049ADFC: call [0040104Ch] ; __vbaFreeVarList
  loc_0049AE02: add esp, 00000014h
  loc_0049AE05: ret
  loc_0049AE06: ret
  loc_0049AE07: mov edx, arg_8
  loc_0049AE0A: mov eax, [edx]
  loc_0049AE0C: mov ecx, arg_8
  loc_0049AE0F: push ecx
  loc_0049AE10: call [eax+00000008h]
  loc_0049AE13: mov eax, var_10
  loc_0049AE16: mov ecx, var_20
  loc_0049AE19: mov fs:[00000000h], ecx
  loc_0049AE20: pop edi
  loc_0049AE21: pop esi
  loc_0049AE22: pop ebx
  loc_0049AE23: mov esp, ebp
  loc_0049AE25: pop ebp
  loc_0049AE26: retn 0004h
End Sub

Private Sub Form_Load() '4975C0
  loc_004975C0: push ebp
  loc_004975C1: mov ebp, esp
  loc_004975C3: sub esp, 00000018h
  loc_004975C6: push 0040C696h ; __vbaExceptHandler
  loc_004975CB: mov eax, fs:[00000000h]
  loc_004975D1: push eax
  loc_004975D2: mov fs:[00000000h], esp
  loc_004975D9: mov eax, 000001ACh
  loc_004975DE: call 0040C690h ; __vbaChkstk
  loc_004975E3: push ebx
  loc_004975E4: push esi
  loc_004975E5: push edi
  loc_004975E6: mov var_18, esp
  loc_004975E9: mov var_14, 00404810h
  loc_004975F0: mov eax, arg_8
  loc_004975F3: and eax, 00000001h
  loc_004975F6: mov var_10, eax
  loc_004975F9: mov ecx, arg_8
  loc_004975FC: and ecx, FFFFFFFEh
  loc_004975FF: mov arg_8, ecx
  loc_00497602: mov var_C, 00000000h
  loc_00497609: mov edx, arg_8
  loc_0049760C: mov eax, [edx]
  loc_0049760E: mov ecx, arg_8
  loc_00497611: push ecx
  loc_00497612: call [eax+00000004h]
  loc_00497615: mov var_4, 00000001h
  loc_0049761C: mov var_4, 00000002h
  loc_00497623: push 00000001h
  loc_00497625: call [004010F8h] ; __vbaOnError
  loc_0049762B: mov var_4, 00000004h
  loc_00497632: push 00418928h
  loc_00497637: mov edx, arg_8
  loc_0049763A: push edx
  loc_0049763B: call [0040135Ch] ; __vbaCastObj
  loc_00497641: push eax
  loc_00497642: lea eax, var_30
  loc_00497645: push eax
  loc_00497646: call [004010FCh] ; __vbaObjSet
  loc_0049764C: lea ecx, var_30
  loc_0049764F: push ecx
  loc_00497650: call 00481A90h
  loc_00497655: lea ecx, var_30
  loc_00497658: call [004013ACh] ; __vbaFreeObj
  loc_0049765E: mov var_4, 00000006h
  loc_00497665: mov edx, arg_8
  loc_00497668: mov [edx+00000038h], FFFFFFh
  loc_0049766E: mov var_4, 00000008h
  loc_00497675: mov var_80, 00418F58h
  loc_0049767C: mov var_88, 00000008h
  loc_00497686: mov eax, 00000010h
  loc_0049768B: call 0040C690h ; __vbaChkstk
  loc_00497690: mov eax, esp
  loc_00497692: mov ecx, var_88
  loc_00497698: mov [eax], ecx
  loc_0049769A: mov edx, var_84
  loc_004976A0: mov [eax+00000004h], edx
  loc_004976A3: mov ecx, var_80
  loc_004976A6: mov [eax+00000008h], ecx
  loc_004976A9: mov edx, var_7C
  loc_004976AC: mov [eax+0000000Ch], edx
  loc_004976AF: push 0041D3BCh ; "Dt_Inicio"
  loc_004976B4: push 0041D3A0h ; "ProgDiaria"
  loc_004976B9: push 0041D390h ; "BINGO"
  loc_004976BE: call [004012ECh] ; rtcGetSetting
  loc_004976C4: mov edx, eax
  loc_004976C6: lea ecx, var_24
  loc_004976C9: call [00401358h] ; __vbaStrMove
  loc_004976CF: push eax
  loc_004976D0: push 00418F58h
  loc_004976D5: call [0040118Ch] ; __vbaStrCmp
  loc_004976DB: neg eax
  loc_004976DD: sbb eax, eax
  loc_004976DF: neg eax
  loc_004976E1: neg eax
  loc_004976E3: mov var_D0, ax
  loc_004976EA: lea ecx, var_24
  loc_004976ED: call [004013A8h] ; __vbaFreeStr
  loc_004976F3: movsx eax, var_D0
  loc_004976FA: test eax, eax
  loc_004976FC: jz 004979FFh
  loc_00497702: mov var_4, 0000000Ah
  loc_00497709: lea ecx, var_48
  loc_0049770C: push ecx
  loc_0049770D: call [004012F8h] ; rtcGetDateVar
  loc_00497713: mov eax, 00000010h
  loc_00497718: call 0040C690h ; __vbaChkstk
  loc_0049771D: mov edx, esp
  loc_0049771F: mov eax, var_48
  loc_00497722: mov [edx], eax
  loc_00497724: mov ecx, var_44
  loc_00497727: mov [edx+00000004h], ecx
  loc_0049772A: mov eax, var_40
  loc_0049772D: mov [edx+00000008h], eax
  loc_00497730: mov ecx, var_3C
  loc_00497733: mov [edx+0000000Ch], ecx
  loc_00497736: push 0041D3BCh ; "Dt_Inicio"
  loc_0049773B: push 0041D3A0h ; "ProgDiaria"
  loc_00497740: push 0041D390h ; "BINGO"
  loc_00497745: call [004012ECh] ; rtcGetSetting
  loc_0049774B: mov var_50, eax
  loc_0049774E: mov var_58, 00000008h
  loc_00497755: mov eax, 00000010h
  loc_0049775A: call 0040C690h ; __vbaChkstk
  loc_0049775F: mov edx, esp
  loc_00497761: mov eax, var_58
  loc_00497764: mov [edx], eax
  loc_00497766: mov ecx, var_54
  loc_00497769: mov [edx+00000004h], ecx
  loc_0049776C: mov eax, var_50
  loc_0049776F: mov [edx+00000008h], eax
  loc_00497772: mov ecx, var_4C
  loc_00497775: mov [edx+0000000Ch], ecx
  loc_00497778: push 00000000h
  loc_0049777A: mov edx, arg_8
  loc_0049777D: mov eax, [edx]
  loc_0049777F: mov ecx, arg_8
  loc_00497782: push ecx
  loc_00497783: call [eax+0000034Ch]
  loc_00497789: push eax
  loc_0049778A: lea edx, var_30
  loc_0049778D: push edx
  loc_0049778E: call [004010FCh] ; __vbaObjSet
  loc_00497794: push eax
  loc_00497795: call [0040137Ch] ; __vbaLateIdSt
  loc_0049779B: lea ecx, var_30
  loc_0049779E: call [004013ACh] ; __vbaFreeObj
  loc_004977A4: lea eax, var_58
  loc_004977A7: push eax
  loc_004977A8: lea ecx, var_48
  loc_004977AB: push ecx
  loc_004977AC: push 00000002h
  loc_004977AE: call [0040104Ch] ; __vbaFreeVarList
  loc_004977B4: add esp, 0000000Ch
  loc_004977B7: mov var_4, 0000000Ch
  loc_004977BE: mov var_80, 0041D444h ; "15:00:00"
  loc_004977C5: mov var_88, 00000008h
  loc_004977CF: mov eax, 00000010h
  loc_004977D4: call 0040C690h ; __vbaChkstk
  loc_004977D9: mov edx, esp
  loc_004977DB: mov eax, var_88
  loc_004977E1: mov [edx], eax
  loc_004977E3: mov ecx, var_84
  loc_004977E9: mov [edx+00000004h], ecx
  loc_004977EC: mov eax, var_80
  loc_004977EF: mov [edx+00000008h], eax
  loc_004977F2: mov ecx, var_7C
  loc_004977F5: mov [edx+0000000Ch], ecx
  loc_004977F8: push 0041D3D4h ; "Hr_Inicio"
  loc_004977FD: push 0041D3A0h ; "ProgDiaria"
  loc_00497802: push 0041D390h ; "BINGO"
  loc_00497807: call [004012ECh] ; rtcGetSetting
  loc_0049780D: mov var_40, eax
  loc_00497810: mov var_48, 00000008h
  loc_00497817: mov eax, 00000010h
  loc_0049781C: call 0040C690h ; __vbaChkstk
  loc_00497821: mov edx, esp
  loc_00497823: mov eax, var_48
  loc_00497826: mov [edx], eax
  loc_00497828: mov ecx, var_44
  loc_0049782B: mov [edx+00000004h], ecx
  loc_0049782E: mov eax, var_40
  loc_00497831: mov [edx+00000008h], eax
  loc_00497834: mov ecx, var_3C
  loc_00497837: mov [edx+0000000Ch], ecx
  loc_0049783A: push 00000000h
  loc_0049783C: mov edx, arg_8
  loc_0049783F: mov eax, [edx]
  loc_00497841: mov ecx, arg_8
  loc_00497844: push ecx
  loc_00497845: call [eax+00000354h]
  loc_0049784B: push eax
  loc_0049784C: lea edx, var_30
  loc_0049784F: push edx
  loc_00497850: call [004010FCh] ; __vbaObjSet
  loc_00497856: push eax
  loc_00497857: call [0040137Ch] ; __vbaLateIdSt
  loc_0049785D: lea ecx, var_30
  loc_00497860: call [004013ACh] ; __vbaFreeObj
  loc_00497866: lea ecx, var_48
  loc_00497869: call [00401034h] ; __vbaFreeVar
  loc_0049786F: mov var_4, 0000000Eh
  loc_00497876: lea eax, var_48
  loc_00497879: push eax
  loc_0049787A: call [004012F8h] ; rtcGetDateVar
  loc_00497880: lea ecx, var_48
  loc_00497883: push ecx
  loc_00497884: push 3FF00000h
  loc_00497889: push 00000000h
  loc_0049788B: push 0041AC14h ; "d"
  loc_00497890: lea edx, var_58
  loc_00497893: push edx
  loc_00497894: call [004010A0h] ; rtcDateAdd
  loc_0049789A: mov eax, 00000010h
  loc_0049789F: call 0040C690h ; __vbaChkstk
  loc_004978A4: mov eax, esp
  loc_004978A6: mov ecx, var_58
  loc_004978A9: mov [eax], ecx
  loc_004978AB: mov edx, var_54
  loc_004978AE: mov [eax+00000004h], edx
  loc_004978B1: mov ecx, var_50
  loc_004978B4: mov [eax+00000008h], ecx
  loc_004978B7: mov edx, var_4C
  loc_004978BA: mov [eax+0000000Ch], edx
  loc_004978BD: push 0041D3ECh ; "Dt_Fim"
  loc_004978C2: push 0041D3A0h ; "ProgDiaria"
  loc_004978C7: push 0041D390h ; "BINGO"
  loc_004978CC: call [004012ECh] ; rtcGetSetting
  loc_004978D2: mov var_60, eax
  loc_004978D5: mov var_68, 00000008h
  loc_004978DC: mov eax, 00000010h
  loc_004978E1: call 0040C690h ; __vbaChkstk
  loc_004978E6: mov eax, esp
  loc_004978E8: mov ecx, var_68
  loc_004978EB: mov [eax], ecx
  loc_004978ED: mov edx, var_64
  loc_004978F0: mov [eax+00000004h], edx
  loc_004978F3: mov ecx, var_60
  loc_004978F6: mov [eax+00000008h], ecx
  loc_004978F9: mov edx, var_5C
  loc_004978FC: mov [eax+0000000Ch], edx
  loc_004978FF: push 00000000h
  loc_00497901: mov eax, arg_8
  loc_00497904: mov ecx, [eax]
  loc_00497906: mov edx, arg_8
  loc_00497909: push edx
  loc_0049790A: call [ecx+00000398h]
  loc_00497910: push eax
  loc_00497911: lea eax, var_30
  loc_00497914: push eax
  loc_00497915: call [004010FCh] ; __vbaObjSet
  loc_0049791B: push eax
  loc_0049791C: call [0040137Ch] ; __vbaLateIdSt
  loc_00497922: lea ecx, var_30
  loc_00497925: call [004013ACh] ; __vbaFreeObj
  loc_0049792B: lea ecx, var_68
  loc_0049792E: push ecx
  loc_0049792F: lea edx, var_58
  loc_00497932: push edx
  loc_00497933: lea eax, var_48
  loc_00497936: push eax
  loc_00497937: push 00000003h
  loc_00497939: call [0040104Ch] ; __vbaFreeVarList
  loc_0049793F: add esp, 00000010h
  loc_00497942: mov var_4, 00000010h
  loc_00497949: mov var_80, 0041D45Ch ; "01:00:00"
  loc_00497950: mov var_88, 00000008h
  loc_0049795A: mov eax, 00000010h
  loc_0049795F: call 0040C690h ; __vbaChkstk
  loc_00497964: mov ecx, esp
  loc_00497966: mov edx, var_88
  loc_0049796C: mov [ecx], edx
  loc_0049796E: mov eax, var_84
  loc_00497974: mov [ecx+00000004h], eax
  loc_00497977: mov edx, var_80
  loc_0049797A: mov [ecx+00000008h], edx
  loc_0049797D: mov eax, var_7C
  loc_00497980: mov [ecx+0000000Ch], eax
  loc_00497983: push 0041D400h ; "Hr_Fim"
  loc_00497988: push 0041D3A0h ; "ProgDiaria"
  loc_0049798D: push 0041D390h ; "BINGO"
  loc_00497992: call [004012ECh] ; rtcGetSetting
  loc_00497998: mov var_40, eax
  loc_0049799B: mov var_48, 00000008h
  loc_004979A2: mov eax, 00000010h
  loc_004979A7: call 0040C690h ; __vbaChkstk
  loc_004979AC: mov ecx, esp
  loc_004979AE: mov edx, var_48
  loc_004979B1: mov [ecx], edx
  loc_004979B3: mov eax, var_44
  loc_004979B6: mov [ecx+00000004h], eax
  loc_004979B9: mov edx, var_40
  loc_004979BC: mov [ecx+00000008h], edx
  loc_004979BF: mov eax, var_3C
  loc_004979C2: mov [ecx+0000000Ch], eax
  loc_004979C5: push 00000000h
  loc_004979C7: mov ecx, arg_8
  loc_004979CA: mov edx, [ecx]
  loc_004979CC: mov eax, arg_8
  loc_004979CF: push eax
  loc_004979D0: call [edx+00000358h]
  loc_004979D6: push eax
  loc_004979D7: lea ecx, var_30
  loc_004979DA: push ecx
  loc_004979DB: call [004010FCh] ; __vbaObjSet
  loc_004979E1: push eax
  loc_004979E2: call [0040137Ch] ; __vbaLateIdSt
  loc_004979E8: lea ecx, var_30
  loc_004979EB: call [004013ACh] ; __vbaFreeObj
  loc_004979F1: lea ecx, var_48
  loc_004979F4: call [00401034h] ; __vbaFreeVar
  loc_004979FA: jmp 00497BCFh
  loc_004979FF: mov var_4, 00000014h
  loc_00497A06: lea edx, var_48
  loc_00497A09: push edx
  loc_00497A0A: call [004012F8h] ; rtcGetDateVar
  loc_00497A10: mov eax, 00000010h
  loc_00497A15: call 0040C690h ; __vbaChkstk
  loc_00497A1A: mov eax, esp
  loc_00497A1C: mov ecx, var_48
  loc_00497A1F: mov [eax], ecx
  loc_00497A21: mov edx, var_44
  loc_00497A24: mov [eax+00000004h], edx
  loc_00497A27: mov ecx, var_40
  loc_00497A2A: mov [eax+00000008h], ecx
  loc_00497A2D: mov edx, var_3C
  loc_00497A30: mov [eax+0000000Ch], edx
  loc_00497A33: push 00000000h
  loc_00497A35: mov eax, arg_8
  loc_00497A38: mov ecx, [eax]
  loc_00497A3A: mov edx, arg_8
  loc_00497A3D: push edx
  loc_00497A3E: call [ecx+0000034Ch]
  loc_00497A44: push eax
  loc_00497A45: lea eax, var_30
  loc_00497A48: push eax
  loc_00497A49: call [004010FCh] ; __vbaObjSet
  loc_00497A4F: push eax
  loc_00497A50: call [0040137Ch] ; __vbaLateIdSt
  loc_00497A56: lea ecx, var_30
  loc_00497A59: call [004013ACh] ; __vbaFreeObj
  loc_00497A5F: lea ecx, var_48
  loc_00497A62: call [00401034h] ; __vbaFreeVar
  loc_00497A68: mov var_4, 00000016h
  loc_00497A6F: mov var_80, 0041D444h ; "15:00:00"
  loc_00497A76: mov var_88, 00000008h
  loc_00497A80: mov eax, 00000010h
  loc_00497A85: call 0040C690h ; __vbaChkstk
  loc_00497A8A: mov ecx, esp
  loc_00497A8C: mov edx, var_88
  loc_00497A92: mov [ecx], edx
  loc_00497A94: mov eax, var_84
  loc_00497A9A: mov [ecx+00000004h], eax
  loc_00497A9D: mov edx, var_80
  loc_00497AA0: mov [ecx+00000008h], edx
  loc_00497AA3: mov eax, var_7C
  loc_00497AA6: mov [ecx+0000000Ch], eax
  loc_00497AA9: push 00000000h
  loc_00497AAB: mov ecx, arg_8
  loc_00497AAE: mov edx, [ecx]
  loc_00497AB0: mov eax, arg_8
  loc_00497AB3: push eax
  loc_00497AB4: call [edx+00000354h]
  loc_00497ABA: push eax
  loc_00497ABB: lea ecx, var_30
  loc_00497ABE: push ecx
  loc_00497ABF: call [004010FCh] ; __vbaObjSet
  loc_00497AC5: push eax
  loc_00497AC6: call [0040137Ch] ; __vbaLateIdSt
  loc_00497ACC: lea ecx, var_30
  loc_00497ACF: call [004013ACh] ; __vbaFreeObj
  loc_00497AD5: mov var_4, 00000018h
  loc_00497ADC: lea edx, var_48
  loc_00497ADF: push edx
  loc_00497AE0: call [004012F8h] ; rtcGetDateVar
  loc_00497AE6: lea eax, var_48
  loc_00497AE9: push eax
  loc_00497AEA: push 3FF00000h
  loc_00497AEF: push 00000000h
  loc_00497AF1: push 0041AC14h ; "d"
  loc_00497AF6: lea ecx, var_58
  loc_00497AF9: push ecx
  loc_00497AFA: call [004010A0h] ; rtcDateAdd
  loc_00497B00: mov eax, 00000010h
  loc_00497B05: call 0040C690h ; __vbaChkstk
  loc_00497B0A: mov edx, esp
  loc_00497B0C: mov eax, var_58
  loc_00497B0F: mov [edx], eax
  loc_00497B11: mov ecx, var_54
  loc_00497B14: mov [edx+00000004h], ecx
  loc_00497B17: mov eax, var_50
  loc_00497B1A: mov [edx+00000008h], eax
  loc_00497B1D: mov ecx, var_4C
  loc_00497B20: mov [edx+0000000Ch], ecx
  loc_00497B23: push 00000000h
  loc_00497B25: mov edx, arg_8
  loc_00497B28: mov eax, [edx]
  loc_00497B2A: mov ecx, arg_8
  loc_00497B2D: push ecx
  loc_00497B2E: call [eax+00000398h]
  loc_00497B34: push eax
  loc_00497B35: lea edx, var_30
  loc_00497B38: push edx
  loc_00497B39: call [004010FCh] ; __vbaObjSet
  loc_00497B3F: push eax
  loc_00497B40: call [0040137Ch] ; __vbaLateIdSt
  loc_00497B46: lea ecx, var_30
  loc_00497B49: call [004013ACh] ; __vbaFreeObj
  loc_00497B4F: lea eax, var_58
  loc_00497B52: push eax
  loc_00497B53: lea ecx, var_48
  loc_00497B56: push ecx
  loc_00497B57: push 00000002h
  loc_00497B59: call [0040104Ch] ; __vbaFreeVarList
  loc_00497B5F: add esp, 0000000Ch
  loc_00497B62: mov var_4, 0000001Ah
  loc_00497B69: mov var_80, 0041D45Ch ; "01:00:00"
  loc_00497B70: mov var_88, 00000008h
  loc_00497B7A: mov eax, 00000010h
  loc_00497B7F: call 0040C690h ; __vbaChkstk
  loc_00497B84: mov edx, esp
  loc_00497B86: mov eax, var_88
  loc_00497B8C: mov [edx], eax
  loc_00497B8E: mov ecx, var_84
  loc_00497B94: mov [edx+00000004h], ecx
  loc_00497B97: mov eax, var_80
  loc_00497B9A: mov [edx+00000008h], eax
  loc_00497B9D: mov ecx, var_7C
  loc_00497BA0: mov [edx+0000000Ch], ecx
  loc_00497BA3: push 00000000h
  loc_00497BA5: mov edx, arg_8
  loc_00497BA8: mov eax, [edx]
  loc_00497BAA: mov ecx, arg_8
  loc_00497BAD: push ecx
  loc_00497BAE: call [eax+00000358h]
  loc_00497BB4: push eax
  loc_00497BB5: lea edx, var_30
  loc_00497BB8: push edx
  loc_00497BB9: call [004010FCh] ; __vbaObjSet
  loc_00497BBF: push eax
  loc_00497BC0: call [0040137Ch] ; __vbaLateIdSt
  loc_00497BC6: lea ecx, var_30
  loc_00497BC9: call [004013ACh] ; __vbaFreeObj
  loc_00497BCF: mov var_4, 0000001Eh
  loc_00497BD6: mov var_80, 00000000h
  loc_00497BDD: mov var_7C, 3FE00000h
  loc_00497BE4: mov var_88, 00000005h
  loc_00497BEE: mov eax, 00000010h
  loc_00497BF3: call 0040C690h ; __vbaChkstk
  loc_00497BF8: mov eax, esp
  loc_00497BFA: mov ecx, var_88
  loc_00497C00: mov [eax], ecx
  loc_00497C02: mov edx, var_84
  loc_00497C08: mov [eax+00000004h], edx
  loc_00497C0B: mov ecx, var_80
  loc_00497C0E: mov [eax+00000008h], ecx
  loc_00497C11: mov edx, var_7C
  loc_00497C14: mov [eax+0000000Ch], edx
  loc_00497C17: push 00419D84h ; "Vl_Cartela"
  loc_00497C1C: push 0041D3A0h ; "ProgDiaria"
  loc_00497C21: push 0041D390h ; "BINGO"
  loc_00497C26: call [004012ECh] ; rtcGetSetting
  loc_00497C2C: mov var_40, eax
  loc_00497C2F: mov var_48, 00000008h
  loc_00497C36: mov eax, 00000010h
  loc_00497C3B: call 0040C690h ; __vbaChkstk
  loc_00497C40: mov eax, esp
  loc_00497C42: mov ecx, var_48
  loc_00497C45: mov [eax], ecx
  loc_00497C47: mov edx, var_44
  loc_00497C4A: mov [eax+00000004h], edx
  loc_00497C4D: mov ecx, var_40
  loc_00497C50: mov [eax+00000008h], ecx
  loc_00497C53: mov edx, var_3C
  loc_00497C56: mov [eax+0000000Ch], edx
  loc_00497C59: push 00000000h
  loc_00497C5B: mov eax, arg_8
  loc_00497C5E: mov ecx, [eax]
  loc_00497C60: mov edx, arg_8
  loc_00497C63: push edx
  loc_00497C64: call [ecx+0000035Ch]
  loc_00497C6A: push eax
  loc_00497C6B: lea eax, var_30
  loc_00497C6E: push eax
  loc_00497C6F: call [004010FCh] ; __vbaObjSet
  loc_00497C75: push eax
  loc_00497C76: call [0040137Ch] ; __vbaLateIdSt
  loc_00497C7C: lea ecx, var_30
  loc_00497C7F: call [004013ACh] ; __vbaFreeObj
  loc_00497C85: lea ecx, var_48
  loc_00497C88: call [00401034h] ; __vbaFreeVar
  loc_00497C8E: mov var_4, 00000020h
  loc_00497C95: mov var_80, 00000003h
  loc_00497C9C: mov var_88, 00000002h
  loc_00497CA6: mov eax, 00000010h
  loc_00497CAB: call 0040C690h ; __vbaChkstk
  loc_00497CB0: mov ecx, esp
  loc_00497CB2: mov edx, var_88
  loc_00497CB8: mov [ecx], edx
  loc_00497CBA: mov eax, var_84
  loc_00497CC0: mov [ecx+00000004h], eax
  loc_00497CC3: mov edx, var_80
  loc_00497CC6: mov [ecx+00000008h], edx
  loc_00497CC9: mov eax, var_7C
  loc_00497CCC: mov [ecx+0000000Ch], eax
  loc_00497CCF: push 00419DC0h ; "Vl_Serie"
  loc_00497CD4: push 0041D3A0h ; "ProgDiaria"
  loc_00497CD9: push 0041D390h ; "BINGO"
  loc_00497CDE: call [004012ECh] ; rtcGetSetting
  loc_00497CE4: mov var_40, eax
  loc_00497CE7: mov var_48, 00000008h
  loc_00497CEE: mov eax, 00000010h
  loc_00497CF3: call 0040C690h ; __vbaChkstk
  loc_00497CF8: mov ecx, esp
  loc_00497CFA: mov edx, var_48
  loc_00497CFD: mov [ecx], edx
  loc_00497CFF: mov eax, var_44
  loc_00497D02: mov [ecx+00000004h], eax
  loc_00497D05: mov edx, var_40
  loc_00497D08: mov [ecx+00000008h], edx
  loc_00497D0B: mov eax, var_3C
  loc_00497D0E: mov [ecx+0000000Ch], eax
  loc_00497D11: push 00000000h
  loc_00497D13: mov ecx, arg_8
  loc_00497D16: mov edx, [ecx]
  loc_00497D18: mov eax, arg_8
  loc_00497D1B: push eax
  loc_00497D1C: call [edx+00000364h]
  loc_00497D22: push eax
  loc_00497D23: lea ecx, var_30
  loc_00497D26: push ecx
  loc_00497D27: call [004010FCh] ; __vbaObjSet
  loc_00497D2D: push eax
  loc_00497D2E: call [0040137Ch] ; __vbaLateIdSt
  loc_00497D34: lea ecx, var_30
  loc_00497D37: call [004013ACh] ; __vbaFreeObj
  loc_00497D3D: lea ecx, var_48
  loc_00497D40: call [00401034h] ; __vbaFreeVar
  loc_00497D46: mov var_4, 00000022h
  loc_00497D4D: mov var_80, 00000000h
  loc_00497D54: mov var_88, 00000002h
  loc_00497D5E: mov eax, 00000010h
  loc_00497D63: call 0040C690h ; __vbaChkstk
  loc_00497D68: mov edx, esp
  loc_00497D6A: mov eax, var_88
  loc_00497D70: mov [edx], eax
  loc_00497D72: mov ecx, var_84
  loc_00497D78: mov [edx+00000004h], ecx
  loc_00497D7B: mov eax, var_80
  loc_00497D7E: mov [edx+00000008h], eax
  loc_00497D81: mov ecx, var_7C
  loc_00497D84: mov [edx+0000000Ch], ecx
  loc_00497D87: push 00419DF4h ; "Vl_Linha"
  loc_00497D8C: push 0041D3A0h ; "ProgDiaria"
  loc_00497D91: push 0041D390h ; "BINGO"
  loc_00497D96: call [004012ECh] ; rtcGetSetting
  loc_00497D9C: mov var_40, eax
  loc_00497D9F: mov var_48, 00000008h
  loc_00497DA6: mov eax, 00000010h
  loc_00497DAB: call 0040C690h ; __vbaChkstk
  loc_00497DB0: mov edx, esp
  loc_00497DB2: mov eax, var_48
  loc_00497DB5: mov [edx], eax
  loc_00497DB7: mov ecx, var_44
  loc_00497DBA: mov [edx+00000004h], ecx
  loc_00497DBD: mov eax, var_40
  loc_00497DC0: mov [edx+00000008h], eax
  loc_00497DC3: mov ecx, var_3C
  loc_00497DC6: mov [edx+0000000Ch], ecx
  loc_00497DC9: push 00000000h
  loc_00497DCB: mov edx, arg_8
  loc_00497DCE: mov eax, [edx]
  loc_00497DD0: mov ecx, arg_8
  loc_00497DD3: push ecx
  loc_00497DD4: call [eax+00000368h]
  loc_00497DDA: push eax
  loc_00497DDB: lea edx, var_30
  loc_00497DDE: push edx
  loc_00497DDF: call [004010FCh] ; __vbaObjSet
  loc_00497DE5: push eax
  loc_00497DE6: call [0040137Ch] ; __vbaLateIdSt
  loc_00497DEC: lea ecx, var_30
  loc_00497DEF: call [004013ACh] ; __vbaFreeObj
  loc_00497DF5: lea ecx, var_48
  loc_00497DF8: call [00401034h] ; __vbaFreeVar
  loc_00497DFE: mov var_4, 00000024h
  loc_00497E05: mov var_80, 00000000h
  loc_00497E0C: mov var_88, 00000002h
  loc_00497E16: mov eax, 00000010h
  loc_00497E1B: call 0040C690h ; __vbaChkstk
  loc_00497E20: mov eax, esp
  loc_00497E22: mov ecx, var_88
  loc_00497E28: mov [eax], ecx
  loc_00497E2A: mov edx, var_84
  loc_00497E30: mov [eax+00000004h], edx
  loc_00497E33: mov ecx, var_80
  loc_00497E36: mov [eax+00000008h], ecx
  loc_00497E39: mov edx, var_7C
  loc_00497E3C: mov [eax+0000000Ch], edx
  loc_00497E3F: push 00419E0Ch ; "Vl_Bingo"
  loc_00497E44: push 0041D3A0h ; "ProgDiaria"
  loc_00497E49: push 0041D390h ; "BINGO"
  loc_00497E4E: call [004012ECh] ; rtcGetSetting
  loc_00497E54: mov var_40, eax
  loc_00497E57: mov var_48, 00000008h
  loc_00497E5E: mov eax, 00000010h
  loc_00497E63: call 0040C690h ; __vbaChkstk
  loc_00497E68: mov eax, esp
  loc_00497E6A: mov ecx, var_48
  loc_00497E6D: mov [eax], ecx
  loc_00497E6F: mov edx, var_44
  loc_00497E72: mov [eax+00000004h], edx
  loc_00497E75: mov ecx, var_40
  loc_00497E78: mov [eax+00000008h], ecx
  loc_00497E7B: mov edx, var_3C
  loc_00497E7E: mov [eax+0000000Ch], edx
  loc_00497E81: push 00000000h
  loc_00497E83: mov eax, arg_8
  loc_00497E86: mov ecx, [eax]
  loc_00497E88: mov edx, arg_8
  loc_00497E8B: push edx
  loc_00497E8C: call [ecx+00000374h]
  loc_00497E92: push eax
  loc_00497E93: lea eax, var_30
  loc_00497E96: push eax
  loc_00497E97: call [004010FCh] ; __vbaObjSet
  loc_00497E9D: push eax
  loc_00497E9E: call [0040137Ch] ; __vbaLateIdSt
  loc_00497EA4: lea ecx, var_30
  loc_00497EA7: call [004013ACh] ; __vbaFreeObj
  loc_00497EAD: lea ecx, var_48
  loc_00497EB0: call [00401034h] ; __vbaFreeVar
  loc_00497EB6: mov var_4, 00000026h
  loc_00497EBD: mov var_80, 00000028h
  loc_00497EC4: mov var_88, 00000002h
  loc_00497ECE: mov eax, 00000010h
  loc_00497ED3: call 0040C690h ; __vbaChkstk
  loc_00497ED8: mov ecx, esp
  loc_00497EDA: mov edx, var_88
  loc_00497EE0: mov [ecx], edx
  loc_00497EE2: mov eax, var_84
  loc_00497EE8: mov [ecx+00000004h], eax
  loc_00497EEB: mov edx, var_80
  loc_00497EEE: mov [ecx+00000008h], edx
  loc_00497EF1: mov eax, var_7C
  loc_00497EF4: mov [ecx+0000000Ch], eax
  loc_00497EF7: push 0041D474h ; "BolaMaxima"
  loc_00497EFC: push 0041D3A0h ; "ProgDiaria"
  loc_00497F01: push 0041D390h ; "BINGO"
  loc_00497F06: call [004012ECh] ; rtcGetSetting
  loc_00497F0C: mov var_40, eax
  loc_00497F0F: mov var_48, 00000008h
  loc_00497F16: mov eax, 00000010h
  loc_00497F1B: call 0040C690h ; __vbaChkstk
  loc_00497F20: mov ecx, esp
  loc_00497F22: mov edx, var_48
  loc_00497F25: mov [ecx], edx
  loc_00497F27: mov eax, var_44
  loc_00497F2A: mov [ecx+00000004h], eax
  loc_00497F2D: mov edx, var_40
  loc_00497F30: mov [ecx+00000008h], edx
  loc_00497F33: mov eax, var_3C
  loc_00497F36: mov [ecx+0000000Ch], eax
  loc_00497F39: push 00000000h
  loc_00497F3B: mov ecx, arg_8
  loc_00497F3E: mov edx, [ecx]
  loc_00497F40: mov eax, arg_8
  loc_00497F43: push eax
  loc_00497F44: call [edx+00000360h]
  loc_00497F4A: push eax
  loc_00497F4B: lea ecx, var_30
  loc_00497F4E: push ecx
  loc_00497F4F: call [004010FCh] ; __vbaObjSet
  loc_00497F55: push eax
  loc_00497F56: call [0040137Ch] ; __vbaLateIdSt
  loc_00497F5C: lea ecx, var_30
  loc_00497F5F: call [004013ACh] ; __vbaFreeObj
  loc_00497F65: lea ecx, var_48
  loc_00497F68: call [00401034h] ; __vbaFreeVar
  loc_00497F6E: mov var_4, 00000028h
  loc_00497F75: mov var_80, 00000002h
  loc_00497F7C: mov var_88, 00000003h
  loc_00497F86: mov eax, 00000010h
  loc_00497F8B: call 0040C690h ; __vbaChkstk
  loc_00497F90: mov edx, esp
  loc_00497F92: mov eax, var_88
  loc_00497F98: mov [edx], eax
  loc_00497F9A: mov ecx, var_84
  loc_00497FA0: mov [edx+00000004h], ecx
  loc_00497FA3: mov eax, var_80
  loc_00497FA6: mov [edx+00000008h], eax
  loc_00497FA9: mov ecx, var_7C
  loc_00497FAC: mov [edx+0000000Ch], ecx
  loc_00497FAF: push 00419DD8h ; "TipoRodada"
  loc_00497FB4: push 0041D3A0h ; "ProgDiaria"
  loc_00497FB9: push 0041D390h ; "BINGO"
  loc_00497FBE: call [004012ECh] ; rtcGetSetting
  loc_00497FC4: mov var_40, eax
  loc_00497FC7: mov var_48, 00000008h
  loc_00497FCE: mov eax, 00000010h
  loc_00497FD3: call 0040C690h ; __vbaChkstk
  loc_00497FD8: mov edx, esp
  loc_00497FDA: mov eax, var_48
  loc_00497FDD: mov [edx], eax
  loc_00497FDF: mov ecx, var_44
  loc_00497FE2: mov [edx+00000004h], ecx
  loc_00497FE5: mov eax, var_40
  loc_00497FE8: mov [edx+00000008h], eax
  loc_00497FEB: mov ecx, var_3C
  loc_00497FEE: mov [edx+0000000Ch], ecx
  loc_00497FF1: push 0000002Eh
  loc_00497FF3: mov edx, arg_8
  loc_00497FF6: mov eax, [edx]
  loc_00497FF8: mov ecx, arg_8
  loc_00497FFB: push ecx
  loc_00497FFC: call [eax+0000036Ch]
  loc_00498002: push eax
  loc_00498003: lea edx, var_30
  loc_00498006: push edx
  loc_00498007: call [004010FCh] ; __vbaObjSet
  loc_0049800D: push eax
  loc_0049800E: call [0040137Ch] ; __vbaLateIdSt
  loc_00498014: lea ecx, var_30
  loc_00498017: call [004013ACh] ; __vbaFreeObj
  loc_0049801D: lea ecx, var_48
  loc_00498020: call [00401034h] ; __vbaFreeVar
  loc_00498026: mov var_4, 0000002Ah
  loc_0049802D: mov var_80, 00000002h
  loc_00498034: mov var_88, 00000002h
  loc_0049803E: mov eax, 00000010h
  loc_00498043: call 0040C690h ; __vbaChkstk
  loc_00498048: mov eax, esp
  loc_0049804A: mov ecx, var_88
  loc_00498050: mov [eax], ecx
  loc_00498052: mov edx, var_84
  loc_00498058: mov [eax+00000004h], edx
  loc_0049805B: mov ecx, var_80
  loc_0049805E: mov [eax+00000008h], ecx
  loc_00498061: mov edx, var_7C
  loc_00498064: mov [eax+0000000Ch], edx
  loc_00498067: push 00419EB4h ; "TipoSerie"
  loc_0049806C: push 0041D3A0h ; "ProgDiaria"
  loc_00498071: push 0041D390h ; "BINGO"
  loc_00498076: call [004012ECh] ; rtcGetSetting
  loc_0049807C: mov var_40, eax
  loc_0049807F: mov var_48, 00000008h
  loc_00498086: mov eax, 00000010h
  loc_0049808B: call 0040C690h ; __vbaChkstk
  loc_00498090: mov eax, esp
  loc_00498092: mov ecx, var_48
  loc_00498095: mov [eax], ecx
  loc_00498097: mov edx, var_44
  loc_0049809A: mov [eax+00000004h], edx
  loc_0049809D: mov ecx, var_40
  loc_004980A0: mov [eax+00000008h], ecx
  loc_004980A3: mov edx, var_3C
  loc_004980A6: mov [eax+0000000Ch], edx
  loc_004980A9: push 0000002Eh
  loc_004980AB: mov eax, arg_8
  loc_004980AE: mov ecx, [eax]
  loc_004980B0: mov edx, arg_8
  loc_004980B3: push edx
  loc_004980B4: call [ecx+00000370h]
  loc_004980BA: push eax
  loc_004980BB: lea eax, var_30
  loc_004980BE: push eax
  loc_004980BF: call [004010FCh] ; __vbaObjSet
  loc_004980C5: push eax
  loc_004980C6: call [0040137Ch] ; __vbaLateIdSt
  loc_004980CC: lea ecx, var_30
  loc_004980CF: call [004013ACh] ; __vbaFreeObj
  loc_004980D5: lea ecx, var_48
  loc_004980D8: call [00401034h] ; __vbaFreeVar
  loc_004980DE: mov var_4, 0000002Ch
  loc_004980E5: mov var_80, 0000000Ch
  loc_004980EC: mov var_88, 00000002h
  loc_004980F6: mov eax, 00000010h
  loc_004980FB: call 0040C690h ; __vbaChkstk
  loc_00498100: mov ecx, esp
  loc_00498102: mov edx, var_88
  loc_00498108: mov [ecx], edx
  loc_0049810A: mov eax, var_84
  loc_00498110: mov [ecx+00000004h], eax
  loc_00498113: mov edx, var_80
  loc_00498116: mov [ecx+00000008h], edx
  loc_00498119: mov eax, var_7C
  loc_0049811C: mov [ecx+0000000Ch], eax
  loc_0049811F: push 00419E90h ; "Qt_CartJogador"
  loc_00498124: push 0041D3A0h ; "ProgDiaria"
  loc_00498129: push 0041D390h ; "BINGO"
  loc_0049812E: call [004012ECh] ; rtcGetSetting
  loc_00498134: mov var_40, eax
  loc_00498137: mov var_48, 00000008h
  loc_0049813E: mov eax, 00000010h
  loc_00498143: call 0040C690h ; __vbaChkstk
  loc_00498148: mov ecx, esp
  loc_0049814A: mov edx, var_48
  loc_0049814D: mov [ecx], edx
  loc_0049814F: mov eax, var_44
  loc_00498152: mov [ecx+00000004h], eax
  loc_00498155: mov edx, var_40
  loc_00498158: mov [ecx+00000008h], edx
  loc_0049815B: mov eax, var_3C
  loc_0049815E: mov [ecx+0000000Ch], eax
  loc_00498161: push 00000000h
  loc_00498163: mov ecx, arg_8
  loc_00498166: mov edx, [ecx]
  loc_00498168: mov eax, arg_8
  loc_0049816B: push eax
  loc_0049816C: call [edx+00000378h]
  loc_00498172: push eax
  loc_00498173: lea ecx, var_30
  loc_00498176: push ecx
  loc_00498177: call [004010FCh] ; __vbaObjSet
  loc_0049817D: push eax
  loc_0049817E: call [0040137Ch] ; __vbaLateIdSt
  loc_00498184: lea ecx, var_30
  loc_00498187: call [004013ACh] ; __vbaFreeObj
  loc_0049818D: lea ecx, var_48
  loc_00498190: call [00401034h] ; __vbaFreeVar
  loc_00498196: mov var_4, 0000002Eh
  loc_0049819D: mov edx, arg_8
  loc_004981A0: mov [edx+0000003Ah], 0000h
  loc_004981A6: mov var_4, 00000030h
  loc_004981AD: mov eax, arg_8
  loc_004981B0: mov ecx, [eax]
  loc_004981B2: mov edx, arg_8
  loc_004981B5: push edx
  loc_004981B6: call [ecx+00000308h]
  loc_004981BC: push eax
  loc_004981BD: lea eax, var_30
  loc_004981C0: push eax
  loc_004981C1: call [004010FCh] ; __vbaObjSet
  loc_004981C7: mov var_D0, eax
  loc_004981CD: push 00418F58h
  loc_004981D2: mov ecx, var_D0
  loc_004981D8: mov edx, [ecx]
  loc_004981DA: mov eax, var_D0
  loc_004981E0: push eax
  loc_004981E1: call [edx+00000054h]
  loc_004981E4: fnclex
  loc_004981E6: mov var_D4, eax
  loc_004981EC: cmp var_D4, 00000000h
  loc_004981F3: jge 00498218h
  loc_004981F5: push 00000054h
  loc_004981F7: push 00419F6Ch
  loc_004981FC: mov ecx, var_D0
  loc_00498202: push ecx
  loc_00498203: mov edx, var_D4
  loc_00498209: push edx
  loc_0049820A: call [004010A8h] ; __vbaHresultCheckObj
  loc_00498210: mov var_128, eax
  loc_00498216: jmp 00498222h
  loc_00498218: mov var_128, 00000000h
  loc_00498222: lea ecx, var_30
  loc_00498225: call [004013ACh] ; __vbaFreeObj
  loc_0049822B: mov var_4, 00000032h
  loc_00498232: mov var_98, 00000000h
  loc_0049823C: lea eax, var_98
  loc_00498242: push eax
  loc_00498243: call [00401278h] ; __vbaDateVar
  loc_00498249: fstp real8 ptr var_CC
  loc_0049824F: mov var_88, 00000000h
  loc_00498259: lea ecx, var_88
  loc_0049825F: push ecx
  loc_00498260: call [00401278h] ; __vbaDateVar
  loc_00498266: fstp real8 ptr var_C4
  loc_0049826C: lea edx, var_CC
  loc_00498272: push edx
  loc_00498273: lea eax, var_C4
  loc_00498279: push eax
  loc_0049827A: mov ecx, arg_8
  loc_0049827D: mov edx, [ecx]
  loc_0049827F: mov eax, arg_8
  loc_00498282: push eax
  loc_00498283: call [edx+00000738h]
  loc_00498289: mov var_4, 00000034h
  loc_00498290: mov ecx, arg_8
  loc_00498293: mov edx, [ecx]
  loc_00498295: mov eax, arg_8
  loc_00498298: push eax
  loc_00498299: call [edx+000002FCh]
  loc_0049829F: push eax
  loc_004982A0: lea ecx, var_30
  loc_004982A3: push ecx
  loc_004982A4: call [004010FCh] ; __vbaObjSet
  loc_004982AA: mov var_D0, eax
  loc_004982B0: push 00418F58h
  loc_004982B5: mov edx, var_D0
  loc_004982BB: mov eax, [edx]
  loc_004982BD: mov ecx, var_D0
  loc_004982C3: push ecx
  loc_004982C4: call [eax+00000054h]
  loc_004982C7: fnclex
  loc_004982C9: mov var_D4, eax
  loc_004982CF: cmp var_D4, 00000000h
  loc_004982D6: jge 004982FBh
  loc_004982D8: push 00000054h
  loc_004982DA: push 00419F6Ch
  loc_004982DF: mov edx, var_D0
  loc_004982E5: push edx
  loc_004982E6: mov eax, var_D4
  loc_004982EC: push eax
  loc_004982ED: call [004010A8h] ; __vbaHresultCheckObj
  loc_004982F3: mov var_12C, eax
  loc_004982F9: jmp 00498305h
  loc_004982FB: mov var_12C, 00000000h
  loc_00498305: lea ecx, var_30
  loc_00498308: call [004013ACh] ; __vbaFreeObj
  loc_0049830E: mov var_4, 00000036h
  loc_00498315: push 0041C3E0h
  loc_0049831A: call [004011ECh] ; __vbaNew
  loc_00498320: push eax
  loc_00498321: lea ecx, var_30
  loc_00498324: push ecx
  loc_00498325: call [004010FCh] ; __vbaObjSet
  loc_0049832B: push eax
  loc_0049832C: mov edx, arg_8
  loc_0049832F: add edx, 0000003Ch
  loc_00498332: push edx
  loc_00498333: call [00401108h] ; __vbaObjSetAddref
  loc_00498339: lea ecx, var_30
  loc_0049833C: call [004013ACh] ; __vbaFreeObj
  loc_00498342: mov var_4, 00000038h
  loc_00498349: mov eax, arg_8
  loc_0049834C: mov ecx, [eax+0000003Ch]
  loc_0049834F: push ecx
  loc_00498350: lea edx, var_E0
  loc_00498356: push edx
  loc_00498357: call [00401108h] ; __vbaObjSetAddref
  loc_0049835D: mov var_4, 0000003Ah
  loc_00498364: cmp [004DC0A8h], 00000000h
  loc_0049836B: jnz 00498389h
  loc_0049836D: push 004DC0A8h
  loc_00498372: push 00419654h
  loc_00498377: call [0040129Ch] ; __vbaNew2
  loc_0049837D: mov var_130, 004DC0A8h
  loc_00498387: jmp 00498393h
  loc_00498389: mov var_130, 004DC0A8h
  loc_00498393: mov eax, var_130
  loc_00498399: mov ecx, [eax]
  loc_0049839B: mov var_80, ecx
  loc_0049839E: mov var_88, 00000009h
  loc_004983A8: mov eax, 00000010h
  loc_004983AD: call 0040C690h ; __vbaChkstk
  loc_004983B2: mov edx, esp
  loc_004983B4: mov eax, var_88
  loc_004983BA: mov [edx], eax
  loc_004983BC: mov ecx, var_84
  loc_004983C2: mov [edx+00000004h], ecx
  loc_004983C5: mov eax, var_80
  loc_004983C8: mov [edx+00000008h], eax
  loc_004983CB: mov ecx, var_7C
  loc_004983CE: mov [edx+0000000Ch], ecx
  loc_004983D1: mov edx, var_E0
  loc_004983D7: mov eax, [edx]
  loc_004983D9: mov ecx, var_E0
  loc_004983DF: push ecx
  loc_004983E0: call [eax+00000028h]
  loc_004983E3: fnclex
  loc_004983E5: mov var_D0, eax
  loc_004983EB: cmp var_D0, 00000000h
  loc_004983F2: jge 00498417h
  loc_004983F4: push 00000028h
  loc_004983F6: push 0041C3F0h
  loc_004983FB: mov edx, var_E0
  loc_00498401: push edx
  loc_00498402: mov eax, var_D0
  loc_00498408: push eax
  loc_00498409: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049840F: mov var_134, eax
  loc_00498415: jmp 00498421h
  loc_00498417: mov var_134, 00000000h
  loc_00498421: mov var_4, 0000003Ch
  loc_00498428: push 00000001h
  loc_0049842A: mov ecx, var_E0
  loc_00498430: mov edx, [ecx]
  loc_00498432: mov eax, var_E0
  loc_00498438: push eax
  loc_00498439: call [edx+00000050h]
  loc_0049843C: fnclex
  loc_0049843E: mov var_D0, eax
  loc_00498444: cmp var_D0, 00000000h
  loc_0049844B: jge 00498470h
  loc_0049844D: push 00000050h
  loc_0049844F: push 0041C3F0h
  loc_00498454: mov ecx, var_E0
  loc_0049845A: push ecx
  loc_0049845B: mov edx, var_D0
  loc_00498461: push edx
  loc_00498462: call [004010A8h] ; __vbaHresultCheckObj
  loc_00498468: mov var_138, eax
  loc_0049846E: jmp 0049847Ah
  loc_00498470: mov var_138, 00000000h
  loc_0049847A: mov var_4, 0000003Eh
  loc_00498481: push 0041D49Ch ; "INSERT INTO Programacao (Data, Vl_Cartela, Vl_Serie, "
  loc_00498486: push 0041D50Ch ; "Vl_Linha, Vl_Bingo, Qt_BolaMaxima, TipoSerie, Qt_CartJogador, "
  loc_0049848B: call [00401084h] ; __vbaStrCat
  loc_00498491: mov edx, eax
  loc_00498493: lea ecx, var_24
  loc_00498496: call [00401358h] ; __vbaStrMove
  loc_0049849C: push eax
  loc_0049849D: push 0041D590h ; "TipoRodada, Fl_habilitarPreVenda, Situacao) "
  loc_004984A2: call [00401084h] ; __vbaStrCat
  loc_004984A8: mov edx, eax
  loc_004984AA: lea ecx, var_28
  loc_004984AD: call [00401358h] ; __vbaStrMove
  loc_004984B3: push eax
  loc_004984B4: push 0041D5F0h
  loc_004984B9: call [00401084h] ; __vbaStrCat
  loc_004984BF: mov edx, eax
  loc_004984C1: lea ecx, var_2C
  loc_004984C4: call [00401358h] ; __vbaStrMove
  loc_004984CA: push eax
  loc_004984CB: mov eax, var_E0
  loc_004984D1: mov ecx, [eax]
  loc_004984D3: mov edx, var_E0
  loc_004984D9: push edx
  loc_004984DA: call [ecx+00000030h]
  loc_004984DD: fnclex
  loc_004984DF: mov var_D0, eax
  loc_004984E5: cmp var_D0, 00000000h
  loc_004984EC: jge 00498511h
  loc_004984EE: push 00000030h
  loc_004984F0: push 0041C3F0h
  loc_004984F5: mov eax, var_E0
  loc_004984FB: push eax
  loc_004984FC: mov ecx, var_D0
  loc_00498502: push ecx
  loc_00498503: call [004010A8h] ; __vbaHresultCheckObj
  loc_00498509: mov var_13C, eax
  loc_0049850F: jmp 0049851Bh
  loc_00498511: mov var_13C, 00000000h
  loc_0049851B: lea edx, var_2C
  loc_0049851E: push edx
  loc_0049851F: lea eax, var_28
  loc_00498522: push eax
  loc_00498523: lea ecx, var_24
  loc_00498526: push ecx
  loc_00498527: push 00000003h
  loc_00498529: call [004012C8h] ; __vbaFreeStrList
  loc_0049852F: add esp, 00000010h
  loc_00498532: mov var_4, 00000040h
  loc_00498539: lea edx, var_34
  loc_0049853C: push edx
  loc_0049853D: mov eax, var_E0
  loc_00498543: mov ecx, [eax]
  loc_00498545: mov edx, var_E0
  loc_0049854B: push edx
  loc_0049854C: call [ecx+0000004Ch]
  loc_0049854F: fnclex
  loc_00498551: mov var_D4, eax
  loc_00498557: cmp var_D4, 00000000h
  loc_0049855E: jge 00498583h
  loc_00498560: push 0000004Ch
  loc_00498562: push 0041C3F0h
  loc_00498567: mov eax, var_E0
  loc_0049856D: push eax
  loc_0049856E: mov ecx, var_D4
  loc_00498574: push ecx
  loc_00498575: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049857B: mov var_140, eax
  loc_00498581: jmp 0049858Dh
  loc_00498583: mov var_140, 00000000h
  loc_0049858D: mov edx, var_34
  loc_00498590: mov var_D8, edx
  loc_00498596: mov var_80, 80020004h
  loc_0049859D: mov var_88, 0000000Ah
  loc_004985A7: lea eax, var_30
  loc_004985AA: push eax
  loc_004985AB: mov eax, 00000010h
  loc_004985B0: call 0040C690h ; __vbaChkstk
  loc_004985B5: mov ecx, esp
  loc_004985B7: mov edx, var_88
  loc_004985BD: mov [ecx], edx
  loc_004985BF: mov eax, var_84
  loc_004985C5: mov [ecx+00000004h], eax
  loc_004985C8: mov edx, var_80
  loc_004985CB: mov [ecx+00000008h], edx
  loc_004985CE: mov eax, var_7C
  loc_004985D1: mov [ecx+0000000Ch], eax
  loc_004985D4: push 00000000h
  loc_004985D6: push 00000001h
  loc_004985D8: push 00000007h
  loc_004985DA: push 0041C864h ; "Data"
  loc_004985DF: mov ecx, var_E0
  loc_004985E5: mov edx, [ecx]
  loc_004985E7: mov eax, var_E0
  loc_004985ED: push eax
  loc_004985EE: call [edx+00000048h]
  loc_004985F1: fnclex
  loc_004985F3: mov var_D0, eax
  loc_004985F9: cmp var_D0, 00000000h
  loc_00498600: jge 00498625h
  loc_00498602: push 00000048h
  loc_00498604: push 0041C3F0h
  loc_00498609: mov ecx, var_E0
  loc_0049860F: push ecx
  loc_00498610: mov edx, var_D0
  loc_00498616: push edx
  loc_00498617: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049861D: mov var_144, eax
  loc_00498623: jmp 0049862Fh
  loc_00498625: mov var_144, 00000000h
  loc_0049862F: mov eax, var_30
  loc_00498632: mov var_FC, eax
  loc_00498638: mov var_30, 00000000h
  loc_0049863F: mov ecx, var_FC
  loc_00498645: push ecx
  loc_00498646: lea edx, var_38
  loc_00498649: push edx
  loc_0049864A: call [004010FCh] ; __vbaObjSet
  loc_00498650: push eax
  loc_00498651: mov eax, var_D8
  loc_00498657: mov ecx, [eax]
  loc_00498659: mov edx, var_D8
  loc_0049865F: push edx
  loc_00498660: call [ecx+00000028h]
  loc_00498663: fnclex
  loc_00498665: mov var_DC, eax
  loc_0049866B: cmp var_DC, 00000000h
  loc_00498672: jge 00498697h
  loc_00498674: push 00000028h
  loc_00498676: push 0041C510h
  loc_0049867B: mov eax, var_D8
  loc_00498681: push eax
  loc_00498682: mov ecx, var_DC
  loc_00498688: push ecx
  loc_00498689: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049868F: mov var_148, eax
  loc_00498695: jmp 004986A1h
  loc_00498697: mov var_148, 00000000h
  loc_004986A1: lea edx, var_34
  loc_004986A4: push edx
  loc_004986A5: lea eax, var_38
  loc_004986A8: push eax
  loc_004986A9: push 00000002h
  loc_004986AB: call [00401058h] ; __vbaFreeObjList
  loc_004986B1: add esp, 0000000Ch
  loc_004986B4: mov var_4, 00000042h
  loc_004986BB: lea ecx, var_34
  loc_004986BE: push ecx
  loc_004986BF: mov edx, var_E0
  loc_004986C5: mov eax, [edx]
  loc_004986C7: mov ecx, var_E0
  loc_004986CD: push ecx
  loc_004986CE: call [eax+0000004Ch]
  loc_004986D1: fnclex
  loc_004986D3: mov var_D4, eax
  loc_004986D9: cmp var_D4, 00000000h
  loc_004986E0: jge 00498705h
  loc_004986E2: push 0000004Ch
  loc_004986E4: push 0041C3F0h
  loc_004986E9: mov edx, var_E0
  loc_004986EF: push edx
  loc_004986F0: mov eax, var_D4
  loc_004986F6: push eax
  loc_004986F7: call [004010A8h] ; __vbaHresultCheckObj
  loc_004986FD: mov var_14C, eax
  loc_00498703: jmp 0049870Fh
  loc_00498705: mov var_14C, 00000000h
  loc_0049870F: mov ecx, var_34
  loc_00498712: mov var_D8, ecx
  loc_00498718: mov var_80, 80020004h
  loc_0049871F: mov var_88, 0000000Ah
  loc_00498729: lea edx, var_30
  loc_0049872C: push edx
  loc_0049872D: mov eax, 00000010h
  loc_00498732: call 0040C690h ; __vbaChkstk
  loc_00498737: mov eax, esp
  loc_00498739: mov ecx, var_88
  loc_0049873F: mov [eax], ecx
  loc_00498741: mov edx, var_84
  loc_00498747: mov [eax+00000004h], edx
  loc_0049874A: mov ecx, var_80
  loc_0049874D: mov [eax+00000008h], ecx
  loc_00498750: mov edx, var_7C
  loc_00498753: mov [eax+0000000Ch], edx
  loc_00498756: push 00000000h
  loc_00498758: push 00000001h
  loc_0049875A: push 00000006h
  loc_0049875C: push 00419D84h ; "Vl_Cartela"
  loc_00498761: mov eax, var_E0
  loc_00498767: mov ecx, [eax]
  loc_00498769: mov edx, var_E0
  loc_0049876F: push edx
  loc_00498770: call [ecx+00000048h]
  loc_00498773: fnclex
  loc_00498775: mov var_D0, eax
  loc_0049877B: cmp var_D0, 00000000h
  loc_00498782: jge 004987A7h
  loc_00498784: push 00000048h
  loc_00498786: push 0041C3F0h
  loc_0049878B: mov eax, var_E0
  loc_00498791: push eax
  loc_00498792: mov ecx, var_D0
  loc_00498798: push ecx
  loc_00498799: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049879F: mov var_150, eax
  loc_004987A5: jmp 004987B1h
  loc_004987A7: mov var_150, 00000000h
  loc_004987B1: mov edx, var_30
  loc_004987B4: mov var_100, edx
  loc_004987BA: mov var_30, 00000000h
  loc_004987C1: mov eax, var_100
  loc_004987C7: push eax
  loc_004987C8: lea ecx, var_38
  loc_004987CB: push ecx
  loc_004987CC: call [004010FCh] ; __vbaObjSet
  loc_004987D2: push eax
  loc_004987D3: mov edx, var_D8
  loc_004987D9: mov eax, [edx]
  loc_004987DB: mov ecx, var_D8
  loc_004987E1: push ecx
  loc_004987E2: call [eax+00000028h]
  loc_004987E5: fnclex
  loc_004987E7: mov var_DC, eax
  loc_004987ED: cmp var_DC, 00000000h
  loc_004987F4: jge 00498819h
  loc_004987F6: push 00000028h
  loc_004987F8: push 0041C510h
  loc_004987FD: mov edx, var_D8
  loc_00498803: push edx
  loc_00498804: mov eax, var_DC
  loc_0049880A: push eax
  loc_0049880B: call [004010A8h] ; __vbaHresultCheckObj
  loc_00498811: mov var_154, eax
  loc_00498817: jmp 00498823h
  loc_00498819: mov var_154, 00000000h
  loc_00498823: lea ecx, var_34
  loc_00498826: push ecx
  loc_00498827: lea edx, var_38
  loc_0049882A: push edx
  loc_0049882B: push 00000002h
  loc_0049882D: call [00401058h] ; __vbaFreeObjList
  loc_00498833: add esp, 0000000Ch
  loc_00498836: mov var_4, 00000044h
  loc_0049883D: lea eax, var_34
  loc_00498840: push eax
  loc_00498841: mov ecx, var_E0
  loc_00498847: mov edx, [ecx]
  loc_00498849: mov eax, var_E0
  loc_0049884F: push eax
  loc_00498850: call [edx+0000004Ch]
  loc_00498853: fnclex
  loc_00498855: mov var_D4, eax
  loc_0049885B: cmp var_D4, 00000000h
  loc_00498862: jge 00498887h
  loc_00498864: push 0000004Ch
  loc_00498866: push 0041C3F0h
  loc_0049886B: mov ecx, var_E0
  loc_00498871: push ecx
  loc_00498872: mov edx, var_D4
  loc_00498878: push edx
  loc_00498879: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049887F: mov var_158, eax
  loc_00498885: jmp 00498891h
  loc_00498887: mov var_158, 00000000h
  loc_00498891: mov eax, var_34
  loc_00498894: mov var_D8, eax
  loc_0049889A: mov var_80, 80020004h
  loc_004988A1: mov var_88, 0000000Ah
  loc_004988AB: lea ecx, var_30
  loc_004988AE: push ecx
  loc_004988AF: mov eax, 00000010h
  loc_004988B4: call 0040C690h ; __vbaChkstk
  loc_004988B9: mov edx, esp
  loc_004988BB: mov eax, var_88
  loc_004988C1: mov [edx], eax
  loc_004988C3: mov ecx, var_84
  loc_004988C9: mov [edx+00000004h], ecx
  loc_004988CC: mov eax, var_80
  loc_004988CF: mov [edx+00000008h], eax
  loc_004988D2: mov ecx, var_7C
  loc_004988D5: mov [edx+0000000Ch], ecx
  loc_004988D8: push 00000000h
  loc_004988DA: push 00000001h
  loc_004988DC: push 00000006h
  loc_004988DE: push 00419DC0h ; "Vl_Serie"
  loc_004988E3: mov edx, var_E0
  loc_004988E9: mov eax, [edx]
  loc_004988EB: mov ecx, var_E0
  loc_004988F1: push ecx
  loc_004988F2: call [eax+00000048h]
  loc_004988F5: fnclex
  loc_004988F7: mov var_D0, eax
  loc_004988FD: cmp var_D0, 00000000h
  loc_00498904: jge 00498929h
  loc_00498906: push 00000048h
  loc_00498908: push 0041C3F0h
  loc_0049890D: mov edx, var_E0
  loc_00498913: push edx
  loc_00498914: mov eax, var_D0
  loc_0049891A: push eax
  loc_0049891B: call [004010A8h] ; __vbaHresultCheckObj
  loc_00498921: mov var_15C, eax
  loc_00498927: jmp 00498933h
  loc_00498929: mov var_15C, 00000000h
  loc_00498933: mov ecx, var_30
  loc_00498936: mov var_104, ecx
  loc_0049893C: mov var_30, 00000000h
  loc_00498943: mov edx, var_104
  loc_00498949: push edx
  loc_0049894A: lea eax, var_38
  loc_0049894D: push eax
  loc_0049894E: call [004010FCh] ; __vbaObjSet
  loc_00498954: push eax
  loc_00498955: mov ecx, var_D8
  loc_0049895B: mov edx, [ecx]
  loc_0049895D: mov eax, var_D8
  loc_00498963: push eax
  loc_00498964: call [edx+00000028h]
  loc_00498967: fnclex
  loc_00498969: mov var_DC, eax
  loc_0049896F: cmp var_DC, 00000000h
  loc_00498976: jge 0049899Bh
  loc_00498978: push 00000028h
  loc_0049897A: push 0041C510h
  loc_0049897F: mov ecx, var_D8
  loc_00498985: push ecx
  loc_00498986: mov edx, var_DC
  loc_0049898C: push edx
  loc_0049898D: call [004010A8h] ; __vbaHresultCheckObj
  loc_00498993: mov var_160, eax
  loc_00498999: jmp 004989A5h
  loc_0049899B: mov var_160, 00000000h
  loc_004989A5: lea eax, var_34
  loc_004989A8: push eax
  loc_004989A9: lea ecx, var_38
  loc_004989AC: push ecx
  loc_004989AD: push 00000002h
  loc_004989AF: call [00401058h] ; __vbaFreeObjList
  loc_004989B5: add esp, 0000000Ch
  loc_004989B8: mov var_4, 00000046h
  loc_004989BF: lea edx, var_34
  loc_004989C2: push edx
  loc_004989C3: mov eax, var_E0
  loc_004989C9: mov ecx, [eax]
  loc_004989CB: mov edx, var_E0
  loc_004989D1: push edx
  loc_004989D2: call [ecx+0000004Ch]
  loc_004989D5: fnclex
  loc_004989D7: mov var_D4, eax
  loc_004989DD: cmp var_D4, 00000000h
  loc_004989E4: jge 00498A09h
  loc_004989E6: push 0000004Ch
  loc_004989E8: push 0041C3F0h
  loc_004989ED: mov eax, var_E0
  loc_004989F3: push eax
  loc_004989F4: mov ecx, var_D4
  loc_004989FA: push ecx
  loc_004989FB: call [004010A8h] ; __vbaHresultCheckObj
  loc_00498A01: mov var_164, eax
  loc_00498A07: jmp 00498A13h
  loc_00498A09: mov var_164, 00000000h
  loc_00498A13: mov edx, var_34
  loc_00498A16: mov var_D8, edx
  loc_00498A1C: mov var_80, 80020004h
  loc_00498A23: mov var_88, 0000000Ah
  loc_00498A2D: lea eax, var_30
  loc_00498A30: push eax
  loc_00498A31: mov eax, 00000010h
  loc_00498A36: call 0040C690h ; __vbaChkstk
  loc_00498A3B: mov ecx, esp
  loc_00498A3D: mov edx, var_88
  loc_00498A43: mov [ecx], edx
  loc_00498A45: mov eax, var_84
  loc_00498A4B: mov [ecx+00000004h], eax
  loc_00498A4E: mov edx, var_80
  loc_00498A51: mov [ecx+00000008h], edx
  loc_00498A54: mov eax, var_7C
  loc_00498A57: mov [ecx+0000000Ch], eax
  loc_00498A5A: push 00000000h
  loc_00498A5C: push 00000001h
  loc_00498A5E: push 00000006h
  loc_00498A60: push 00419DF4h ; "Vl_Linha"
  loc_00498A65: mov ecx, var_E0
  loc_00498A6B: mov edx, [ecx]
  loc_00498A6D: mov eax, var_E0
  loc_00498A73: push eax
  loc_00498A74: call [edx+00000048h]
  loc_00498A77: fnclex
  loc_00498A79: mov var_D0, eax
  loc_00498A7F: cmp var_D0, 00000000h
  loc_00498A86: jge 00498AABh
  loc_00498A88: push 00000048h
  loc_00498A8A: push 0041C3F0h
  loc_00498A8F: mov ecx, var_E0
  loc_00498A95: push ecx
  loc_00498A96: mov edx, var_D0
  loc_00498A9C: push edx
  loc_00498A9D: call [004010A8h] ; __vbaHresultCheckObj
  loc_00498AA3: mov var_168, eax
  loc_00498AA9: jmp 00498AB5h
  loc_00498AAB: mov var_168, 00000000h
  loc_00498AB5: mov eax, var_30
  loc_00498AB8: mov var_108, eax
  loc_00498ABE: mov var_30, 00000000h
  loc_00498AC5: mov ecx, var_108
  loc_00498ACB: push ecx
  loc_00498ACC: lea edx, var_38
  loc_00498ACF: push edx
  loc_00498AD0: call [004010FCh] ; __vbaObjSet
  loc_00498AD6: push eax
  loc_00498AD7: mov eax, var_D8
  loc_00498ADD: mov ecx, [eax]
  loc_00498ADF: mov edx, var_D8
  loc_00498AE5: push edx
  loc_00498AE6: call [ecx+00000028h]
  loc_00498AE9: fnclex
  loc_00498AEB: mov var_DC, eax
  loc_00498AF1: cmp var_DC, 00000000h
  loc_00498AF8: jge 00498B1Dh
  loc_00498AFA: push 00000028h
  loc_00498AFC: push 0041C510h
  loc_00498B01: mov eax, var_D8
  loc_00498B07: push eax
  loc_00498B08: mov ecx, var_DC
  loc_00498B0E: push ecx
  loc_00498B0F: call [004010A8h] ; __vbaHresultCheckObj
  loc_00498B15: mov var_16C, eax
  loc_00498B1B: jmp 00498B27h
  loc_00498B1D: mov var_16C, 00000000h
  loc_00498B27: lea edx, var_34
  loc_00498B2A: push edx
  loc_00498B2B: lea eax, var_38
  loc_00498B2E: push eax
  loc_00498B2F: push 00000002h
  loc_00498B31: call [00401058h] ; __vbaFreeObjList
  loc_00498B37: add esp, 0000000Ch
  loc_00498B3A: mov var_4, 00000048h
  loc_00498B41: lea ecx, var_34
  loc_00498B44: push ecx
  loc_00498B45: mov edx, var_E0
  loc_00498B4B: mov eax, [edx]
  loc_00498B4D: mov ecx, var_E0
  loc_00498B53: push ecx
  loc_00498B54: call [eax+0000004Ch]
  loc_00498B57: fnclex
  loc_00498B59: mov var_D4, eax
  loc_00498B5F: cmp var_D4, 00000000h
  loc_00498B66: jge 00498B8Bh
  loc_00498B68: push 0000004Ch
  loc_00498B6A: push 0041C3F0h
  loc_00498B6F: mov edx, var_E0
  loc_00498B75: push edx
  loc_00498B76: mov eax, var_D4
  loc_00498B7C: push eax
  loc_00498B7D: call [004010A8h] ; __vbaHresultCheckObj
  loc_00498B83: mov var_170, eax
  loc_00498B89: jmp 00498B95h
  loc_00498B8B: mov var_170, 00000000h
  loc_00498B95: mov ecx, var_34
  loc_00498B98: mov var_D8, ecx
  loc_00498B9E: mov var_80, 80020004h
  loc_00498BA5: mov var_88, 0000000Ah
  loc_00498BAF: lea edx, var_30
  loc_00498BB2: push edx
  loc_00498BB3: mov eax, 00000010h
  loc_00498BB8: call 0040C690h ; __vbaChkstk
  loc_00498BBD: mov eax, esp
  loc_00498BBF: mov ecx, var_88
  loc_00498BC5: mov [eax], ecx
  loc_00498BC7: mov edx, var_84
  loc_00498BCD: mov [eax+00000004h], edx
  loc_00498BD0: mov ecx, var_80
  loc_00498BD3: mov [eax+00000008h], ecx
  loc_00498BD6: mov edx, var_7C
  loc_00498BD9: mov [eax+0000000Ch], edx
  loc_00498BDC: push 00000000h
  loc_00498BDE: push 00000001h
  loc_00498BE0: push 00000006h
  loc_00498BE2: push 00419E0Ch ; "Vl_Bingo"
  loc_00498BE7: mov eax, var_E0
  loc_00498BED: mov ecx, [eax]
  loc_00498BEF: mov edx, var_E0
  loc_00498BF5: push edx
  loc_00498BF6: call [ecx+00000048h]
  loc_00498BF9: fnclex
  loc_00498BFB: mov var_D0, eax
  loc_00498C01: cmp var_D0, 00000000h
  loc_00498C08: jge 00498C2Dh
  loc_00498C0A: push 00000048h
  loc_00498C0C: push 0041C3F0h
  loc_00498C11: mov eax, var_E0
  loc_00498C17: push eax
  loc_00498C18: mov ecx, var_D0
  loc_00498C1E: push ecx
  loc_00498C1F: call [004010A8h] ; __vbaHresultCheckObj
  loc_00498C25: mov var_174, eax
  loc_00498C2B: jmp 00498C37h
  loc_00498C2D: mov var_174, 00000000h
  loc_00498C37: mov edx, var_30
  loc_00498C3A: mov var_10C, edx
  loc_00498C40: mov var_30, 00000000h
  loc_00498C47: mov eax, var_10C
  loc_00498C4D: push eax
  loc_00498C4E: lea ecx, var_38
  loc_00498C51: push ecx
  loc_00498C52: call [004010FCh] ; __vbaObjSet
  loc_00498C58: push eax
  loc_00498C59: mov edx, var_D8
  loc_00498C5F: mov eax, [edx]
  loc_00498C61: mov ecx, var_D8
  loc_00498C67: push ecx
  loc_00498C68: call [eax+00000028h]
  loc_00498C6B: fnclex
  loc_00498C6D: mov var_DC, eax
  loc_00498C73: cmp var_DC, 00000000h
  loc_00498C7A: jge 00498C9Fh
  loc_00498C7C: push 00000028h
  loc_00498C7E: push 0041C510h
  loc_00498C83: mov edx, var_D8
  loc_00498C89: push edx
  loc_00498C8A: mov eax, var_DC
  loc_00498C90: push eax
  loc_00498C91: call [004010A8h] ; __vbaHresultCheckObj
  loc_00498C97: mov var_178, eax
  loc_00498C9D: jmp 00498CA9h
  loc_00498C9F: mov var_178, 00000000h
  loc_00498CA9: lea ecx, var_34
  loc_00498CAC: push ecx
  loc_00498CAD: lea edx, var_38
  loc_00498CB0: push edx
  loc_00498CB1: push 00000002h
  loc_00498CB3: call [00401058h] ; __vbaFreeObjList
  loc_00498CB9: add esp, 0000000Ch
  loc_00498CBC: mov var_4, 0000004Ah
  loc_00498CC3: lea eax, var_34
  loc_00498CC6: push eax
  loc_00498CC7: mov ecx, var_E0
  loc_00498CCD: mov edx, [ecx]
  loc_00498CCF: mov eax, var_E0
  loc_00498CD5: push eax
  loc_00498CD6: call [edx+0000004Ch]
  loc_00498CD9: fnclex
  loc_00498CDB: mov var_D4, eax
  loc_00498CE1: cmp var_D4, 00000000h
  loc_00498CE8: jge 00498D0Dh
  loc_00498CEA: push 0000004Ch
  loc_00498CEC: push 0041C3F0h
  loc_00498CF1: mov ecx, var_E0
  loc_00498CF7: push ecx
  loc_00498CF8: mov edx, var_D4
  loc_00498CFE: push edx
  loc_00498CFF: call [004010A8h] ; __vbaHresultCheckObj
  loc_00498D05: mov var_17C, eax
  loc_00498D0B: jmp 00498D17h
  loc_00498D0D: mov var_17C, 00000000h
  loc_00498D17: mov eax, var_34
  loc_00498D1A: mov var_D8, eax
  loc_00498D20: mov var_80, 80020004h
  loc_00498D27: mov var_88, 0000000Ah
  loc_00498D31: lea ecx, var_30
  loc_00498D34: push ecx
  loc_00498D35: mov eax, 00000010h
  loc_00498D3A: call 0040C690h ; __vbaChkstk
  loc_00498D3F: mov edx, esp
  loc_00498D41: mov eax, var_88
  loc_00498D47: mov [edx], eax
  loc_00498D49: mov ecx, var_84
  loc_00498D4F: mov [edx+00000004h], ecx
  loc_00498D52: mov eax, var_80
  loc_00498D55: mov [edx+00000008h], eax
  loc_00498D58: mov ecx, var_7C
  loc_00498D5B: mov [edx+0000000Ch], ecx
  loc_00498D5E: push 00000000h
  loc_00498D60: push 00000001h
  loc_00498D62: push 00000002h
  loc_00498D64: push 00419E64h ; "Qt_BolaMaxima"
  loc_00498D69: mov edx, var_E0
  loc_00498D6F: mov eax, [edx]
  loc_00498D71: mov ecx, var_E0
  loc_00498D77: push ecx
  loc_00498D78: call [eax+00000048h]
  loc_00498D7B: fnclex
  loc_00498D7D: mov var_D0, eax
  loc_00498D83: cmp var_D0, 00000000h
  loc_00498D8A: jge 00498DAFh
  loc_00498D8C: push 00000048h
  loc_00498D8E: push 0041C3F0h
  loc_00498D93: mov edx, var_E0
  loc_00498D99: push edx
  loc_00498D9A: mov eax, var_D0
  loc_00498DA0: push eax
  loc_00498DA1: call [004010A8h] ; __vbaHresultCheckObj
  loc_00498DA7: mov var_180, eax
  loc_00498DAD: jmp 00498DB9h
  loc_00498DAF: mov var_180, 00000000h
  loc_00498DB9: mov ecx, var_30
  loc_00498DBC: mov var_110, ecx
  loc_00498DC2: mov var_30, 00000000h
  loc_00498DC9: mov edx, var_110
  loc_00498DCF: push edx
  loc_00498DD0: lea eax, var_38
  loc_00498DD3: push eax
  loc_00498DD4: call [004010FCh] ; __vbaObjSet
  loc_00498DDA: push eax
  loc_00498DDB: mov ecx, var_D8
  loc_00498DE1: mov edx, [ecx]
  loc_00498DE3: mov eax, var_D8
  loc_00498DE9: push eax
  loc_00498DEA: call [edx+00000028h]
  loc_00498DED: fnclex
  loc_00498DEF: mov var_DC, eax
  loc_00498DF5: cmp var_DC, 00000000h
  loc_00498DFC: jge 00498E21h
  loc_00498DFE: push 00000028h
  loc_00498E00: push 0041C510h
  loc_00498E05: mov ecx, var_D8
  loc_00498E0B: push ecx
  loc_00498E0C: mov edx, var_DC
  loc_00498E12: push edx
  loc_00498E13: call [004010A8h] ; __vbaHresultCheckObj
  loc_00498E19: mov var_184, eax
  loc_00498E1F: jmp 00498E2Bh
  loc_00498E21: mov var_184, 00000000h
  loc_00498E2B: lea eax, var_34
  loc_00498E2E: push eax
  loc_00498E2F: lea ecx, var_38
  loc_00498E32: push ecx
  loc_00498E33: push 00000002h
  loc_00498E35: call [00401058h] ; __vbaFreeObjList
  loc_00498E3B: add esp, 0000000Ch
  loc_00498E3E: mov var_4, 0000004Ch
  loc_00498E45: lea edx, var_34
  loc_00498E48: push edx
  loc_00498E49: mov eax, var_E0
  loc_00498E4F: mov ecx, [eax]
  loc_00498E51: mov edx, var_E0
  loc_00498E57: push edx
  loc_00498E58: call [ecx+0000004Ch]
  loc_00498E5B: fnclex
  loc_00498E5D: mov var_D4, eax
  loc_00498E63: cmp var_D4, 00000000h
  loc_00498E6A: jge 00498E8Fh
  loc_00498E6C: push 0000004Ch
  loc_00498E6E: push 0041C3F0h
  loc_00498E73: mov eax, var_E0
  loc_00498E79: push eax
  loc_00498E7A: mov ecx, var_D4
  loc_00498E80: push ecx
  loc_00498E81: call [004010A8h] ; __vbaHresultCheckObj
  loc_00498E87: mov var_188, eax
  loc_00498E8D: jmp 00498E99h
  loc_00498E8F: mov var_188, 00000000h
  loc_00498E99: mov edx, var_34
  loc_00498E9C: mov var_D8, edx
  loc_00498EA2: mov var_80, 80020004h
  loc_00498EA9: mov var_88, 0000000Ah
  loc_00498EB3: lea eax, var_30
  loc_00498EB6: push eax
  loc_00498EB7: mov eax, 00000010h
  loc_00498EBC: call 0040C690h ; __vbaChkstk
  loc_00498EC1: mov ecx, esp
  loc_00498EC3: mov edx, var_88
  loc_00498EC9: mov [ecx], edx
  loc_00498ECB: mov eax, var_84
  loc_00498ED1: mov [ecx+00000004h], eax
  loc_00498ED4: mov edx, var_80
  loc_00498ED7: mov [ecx+00000008h], edx
  loc_00498EDA: mov eax, var_7C
  loc_00498EDD: mov [ecx+0000000Ch], eax
  loc_00498EE0: push 00000000h
  loc_00498EE2: push 00000001h
  loc_00498EE4: push 00000010h
  loc_00498EE6: push 00419EB4h ; "TipoSerie"
  loc_00498EEB: mov ecx, var_E0
  loc_00498EF1: mov edx, [ecx]
  loc_00498EF3: mov eax, var_E0
  loc_00498EF9: push eax
  loc_00498EFA: call [edx+00000048h]
  loc_00498EFD: fnclex
  loc_00498EFF: mov var_D0, eax
  loc_00498F05: cmp var_D0, 00000000h
  loc_00498F0C: jge 00498F31h
  loc_00498F0E: push 00000048h
  loc_00498F10: push 0041C3F0h
  loc_00498F15: mov ecx, var_E0
  loc_00498F1B: push ecx
  loc_00498F1C: mov edx, var_D0
  loc_00498F22: push edx
  loc_00498F23: call [004010A8h] ; __vbaHresultCheckObj
  loc_00498F29: mov var_18C, eax
  loc_00498F2F: jmp 00498F3Bh
  loc_00498F31: mov var_18C, 00000000h
  loc_00498F3B: mov eax, var_30
  loc_00498F3E: mov var_114, eax
  loc_00498F44: mov var_30, 00000000h
  loc_00498F4B: mov ecx, var_114
  loc_00498F51: push ecx
  loc_00498F52: lea edx, var_38
  loc_00498F55: push edx
  loc_00498F56: call [004010FCh] ; __vbaObjSet
  loc_00498F5C: push eax
  loc_00498F5D: mov eax, var_D8
  loc_00498F63: mov ecx, [eax]
  loc_00498F65: mov edx, var_D8
  loc_00498F6B: push edx
  loc_00498F6C: call [ecx+00000028h]
  loc_00498F6F: fnclex
  loc_00498F71: mov var_DC, eax
  loc_00498F77: cmp var_DC, 00000000h
  loc_00498F7E: jge 00498FA3h
  loc_00498F80: push 00000028h
  loc_00498F82: push 0041C510h
  loc_00498F87: mov eax, var_D8
  loc_00498F8D: push eax
  loc_00498F8E: mov ecx, var_DC
  loc_00498F94: push ecx
  loc_00498F95: call [004010A8h] ; __vbaHresultCheckObj
  loc_00498F9B: mov var_190, eax
  loc_00498FA1: jmp 00498FADh
  loc_00498FA3: mov var_190, 00000000h
  loc_00498FAD: lea edx, var_34
  loc_00498FB0: push edx
  loc_00498FB1: lea eax, var_38
  loc_00498FB4: push eax
  loc_00498FB5: push 00000002h
  loc_00498FB7: call [00401058h] ; __vbaFreeObjList
  loc_00498FBD: add esp, 0000000Ch
  loc_00498FC0: mov var_4, 0000004Eh
  loc_00498FC7: lea ecx, var_34
  loc_00498FCA: push ecx
  loc_00498FCB: mov edx, var_E0
  loc_00498FD1: mov eax, [edx]
  loc_00498FD3: mov ecx, var_E0
  loc_00498FD9: push ecx
  loc_00498FDA: call [eax+0000004Ch]
  loc_00498FDD: fnclex
  loc_00498FDF: mov var_D4, eax
  loc_00498FE5: cmp var_D4, 00000000h
  loc_00498FEC: jge 00499011h
  loc_00498FEE: push 0000004Ch
  loc_00498FF0: push 0041C3F0h
  loc_00498FF5: mov edx, var_E0
  loc_00498FFB: push edx
  loc_00498FFC: mov eax, var_D4
  loc_00499002: push eax
  loc_00499003: call [004010A8h] ; __vbaHresultCheckObj
  loc_00499009: mov var_194, eax
  loc_0049900F: jmp 0049901Bh
  loc_00499011: mov var_194, 00000000h
  loc_0049901B: mov ecx, var_34
  loc_0049901E: mov var_D8, ecx
  loc_00499024: mov var_80, 80020004h
  loc_0049902B: mov var_88, 0000000Ah
  loc_00499035: lea edx, var_30
  loc_00499038: push edx
  loc_00499039: mov eax, 00000010h
  loc_0049903E: call 0040C690h ; __vbaChkstk
  loc_00499043: mov eax, esp
  loc_00499045: mov ecx, var_88
  loc_0049904B: mov [eax], ecx
  loc_0049904D: mov edx, var_84
  loc_00499053: mov [eax+00000004h], edx
  loc_00499056: mov ecx, var_80
  loc_00499059: mov [eax+00000008h], ecx
  loc_0049905C: mov edx, var_7C
  loc_0049905F: mov [eax+0000000Ch], edx
  loc_00499062: push 00000004h
  loc_00499064: push 00000001h
  loc_00499066: push 00000003h
  loc_00499068: push 00419E90h ; "Qt_CartJogador"
  loc_0049906D: mov eax, var_E0
  loc_00499073: mov ecx, [eax]
  loc_00499075: mov edx, var_E0
  loc_0049907B: push edx
  loc_0049907C: call [ecx+00000048h]
  loc_0049907F: fnclex
  loc_00499081: mov var_D0, eax
  loc_00499087: cmp var_D0, 00000000h
  loc_0049908E: jge 004990B3h
  loc_00499090: push 00000048h
  loc_00499092: push 0041C3F0h
  loc_00499097: mov eax, var_E0
  loc_0049909D: push eax
  loc_0049909E: mov ecx, var_D0
  loc_004990A4: push ecx
  loc_004990A5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004990AB: mov var_198, eax
  loc_004990B1: jmp 004990BDh
  loc_004990B3: mov var_198, 00000000h
  loc_004990BD: mov edx, var_30
  loc_004990C0: mov var_118, edx
  loc_004990C6: mov var_30, 00000000h
  loc_004990CD: mov eax, var_118
  loc_004990D3: push eax
  loc_004990D4: lea ecx, var_38
  loc_004990D7: push ecx
  loc_004990D8: call [004010FCh] ; __vbaObjSet
  loc_004990DE: push eax
  loc_004990DF: mov edx, var_D8
  loc_004990E5: mov eax, [edx]
  loc_004990E7: mov ecx, var_D8
  loc_004990ED: push ecx
  loc_004990EE: call [eax+00000028h]
  loc_004990F1: fnclex
  loc_004990F3: mov var_DC, eax
  loc_004990F9: cmp var_DC, 00000000h
  loc_00499100: jge 00499125h
  loc_00499102: push 00000028h
  loc_00499104: push 0041C510h
  loc_00499109: mov edx, var_D8
  loc_0049910F: push edx
  loc_00499110: mov eax, var_DC
  loc_00499116: push eax
  loc_00499117: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049911D: mov var_19C, eax
  loc_00499123: jmp 0049912Fh
  loc_00499125: mov var_19C, 00000000h
  loc_0049912F: lea ecx, var_34
  loc_00499132: push ecx
  loc_00499133: lea edx, var_38
  loc_00499136: push edx
  loc_00499137: push 00000002h
  loc_00499139: call [00401058h] ; __vbaFreeObjList
  loc_0049913F: add esp, 0000000Ch
  loc_00499142: mov var_4, 00000050h
  loc_00499149: lea eax, var_34
  loc_0049914C: push eax
  loc_0049914D: mov ecx, var_E0
  loc_00499153: mov edx, [ecx]
  loc_00499155: mov eax, var_E0
  loc_0049915B: push eax
  loc_0049915C: call [edx+0000004Ch]
  loc_0049915F: fnclex
  loc_00499161: mov var_D4, eax
  loc_00499167: cmp var_D4, 00000000h
  loc_0049916E: jge 00499193h
  loc_00499170: push 0000004Ch
  loc_00499172: push 0041C3F0h
  loc_00499177: mov ecx, var_E0
  loc_0049917D: push ecx
  loc_0049917E: mov edx, var_D4
  loc_00499184: push edx
  loc_00499185: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049918B: mov var_1A0, eax
  loc_00499191: jmp 0049919Dh
  loc_00499193: mov var_1A0, 00000000h
  loc_0049919D: mov eax, var_34
  loc_004991A0: mov var_D8, eax
  loc_004991A6: mov var_80, 80020004h
  loc_004991AD: mov var_88, 0000000Ah
  loc_004991B7: lea ecx, var_30
  loc_004991BA: push ecx
  loc_004991BB: mov eax, 00000010h
  loc_004991C0: call 0040C690h ; __vbaChkstk
  loc_004991C5: mov edx, esp
  loc_004991C7: mov eax, var_88
  loc_004991CD: mov [edx], eax
  loc_004991CF: mov ecx, var_84
  loc_004991D5: mov [edx+00000004h], ecx
  loc_004991D8: mov eax, var_80
  loc_004991DB: mov [edx+00000008h], eax
  loc_004991DE: mov ecx, var_7C
  loc_004991E1: mov [edx+0000000Ch], ecx
  loc_004991E4: push 00000000h
  loc_004991E6: push 00000001h
  loc_004991E8: push 00000010h
  loc_004991EA: push 00419DD8h ; "TipoRodada"
  loc_004991EF: mov edx, var_E0
  loc_004991F5: mov eax, [edx]
  loc_004991F7: mov ecx, var_E0
  loc_004991FD: push ecx
  loc_004991FE: call [eax+00000048h]
  loc_00499201: fnclex
  loc_00499203: mov var_D0, eax
  loc_00499209: cmp var_D0, 00000000h
  loc_00499210: jge 00499235h
  loc_00499212: push 00000048h
  loc_00499214: push 0041C3F0h
  loc_00499219: mov edx, var_E0
  loc_0049921F: push edx
  loc_00499220: mov eax, var_D0
  loc_00499226: push eax
  loc_00499227: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049922D: mov var_1A4, eax
  loc_00499233: jmp 0049923Fh
  loc_00499235: mov var_1A4, 00000000h
  loc_0049923F: mov ecx, var_30
  loc_00499242: mov var_11C, ecx
  loc_00499248: mov var_30, 00000000h
  loc_0049924F: mov edx, var_11C
  loc_00499255: push edx
  loc_00499256: lea eax, var_38
  loc_00499259: push eax
  loc_0049925A: call [004010FCh] ; __vbaObjSet
  loc_00499260: push eax
  loc_00499261: mov ecx, var_D8
  loc_00499267: mov edx, [ecx]
  loc_00499269: mov eax, var_D8
  loc_0049926F: push eax
  loc_00499270: call [edx+00000028h]
  loc_00499273: fnclex
  loc_00499275: mov var_DC, eax
  loc_0049927B: cmp var_DC, 00000000h
  loc_00499282: jge 004992A7h
  loc_00499284: push 00000028h
  loc_00499286: push 0041C510h
  loc_0049928B: mov ecx, var_D8
  loc_00499291: push ecx
  loc_00499292: mov edx, var_DC
  loc_00499298: push edx
  loc_00499299: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049929F: mov var_1A8, eax
  loc_004992A5: jmp 004992B1h
  loc_004992A7: mov var_1A8, 00000000h
  loc_004992B1: lea eax, var_34
  loc_004992B4: push eax
  loc_004992B5: lea ecx, var_38
  loc_004992B8: push ecx
  loc_004992B9: push 00000002h
  loc_004992BB: call [00401058h] ; __vbaFreeObjList
  loc_004992C1: add esp, 0000000Ch
  loc_004992C4: mov var_4, 00000052h
  loc_004992CB: lea edx, var_34
  loc_004992CE: push edx
  loc_004992CF: mov eax, var_E0
  loc_004992D5: mov ecx, [eax]
  loc_004992D7: mov edx, var_E0
  loc_004992DD: push edx
  loc_004992DE: call [ecx+0000004Ch]
  loc_004992E1: fnclex
  loc_004992E3: mov var_D4, eax
  loc_004992E9: cmp var_D4, 00000000h
  loc_004992F0: jge 00499315h
  loc_004992F2: push 0000004Ch
  loc_004992F4: push 0041C3F0h
  loc_004992F9: mov eax, var_E0
  loc_004992FF: push eax
  loc_00499300: mov ecx, var_D4
  loc_00499306: push ecx
  loc_00499307: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049930D: mov var_1AC, eax
  loc_00499313: jmp 0049931Fh
  loc_00499315: mov var_1AC, 00000000h
  loc_0049931F: mov edx, var_34
  loc_00499322: mov var_D8, edx
  loc_00499328: mov var_80, 80020004h
  loc_0049932F: mov var_88, 0000000Ah
  loc_00499339: lea eax, var_30
  loc_0049933C: push eax
  loc_0049933D: mov eax, 00000010h
  loc_00499342: call 0040C690h ; __vbaChkstk
  loc_00499347: mov ecx, esp
  loc_00499349: mov edx, var_88
  loc_0049934F: mov [ecx], edx
  loc_00499351: mov eax, var_84
  loc_00499357: mov [ecx+00000004h], eax
  loc_0049935A: mov edx, var_80
  loc_0049935D: mov [ecx+00000008h], edx
  loc_00499360: mov eax, var_7C
  loc_00499363: mov [ecx+0000000Ch], eax
  loc_00499366: push 00000000h
  loc_00499368: push 00000001h
  loc_0049936A: push 00000002h
  loc_0049936C: push 00419EF8h ; "Fl_HabilitarPreVenda"
  loc_00499371: mov ecx, var_E0
  loc_00499377: mov edx, [ecx]
  loc_00499379: mov eax, var_E0
  loc_0049937F: push eax
  loc_00499380: call [edx+00000048h]
  loc_00499383: fnclex
  loc_00499385: mov var_D0, eax
  loc_0049938B: cmp var_D0, 00000000h
  loc_00499392: jge 004993B7h
  loc_00499394: push 00000048h
  loc_00499396: push 0041C3F0h
  loc_0049939B: mov ecx, var_E0
  loc_004993A1: push ecx
  loc_004993A2: mov edx, var_D0
  loc_004993A8: push edx
  loc_004993A9: call [004010A8h] ; __vbaHresultCheckObj
  loc_004993AF: mov var_1B0, eax
  loc_004993B5: jmp 004993C1h
  loc_004993B7: mov var_1B0, 00000000h
  loc_004993C1: mov eax, var_30
  loc_004993C4: mov var_120, eax
  loc_004993CA: mov var_30, 00000000h
  loc_004993D1: mov ecx, var_120
  loc_004993D7: push ecx
  loc_004993D8: lea edx, var_38
  loc_004993DB: push edx
  loc_004993DC: call [004010FCh] ; __vbaObjSet
  loc_004993E2: push eax
  loc_004993E3: mov eax, var_D8
  loc_004993E9: mov ecx, [eax]
  loc_004993EB: mov edx, var_D8
  loc_004993F1: push edx
  loc_004993F2: call [ecx+00000028h]
  loc_004993F5: fnclex
  loc_004993F7: mov var_DC, eax
  loc_004993FD: cmp var_DC, 00000000h
  loc_00499404: jge 00499429h
  loc_00499406: push 00000028h
  loc_00499408: push 0041C510h
  loc_0049940D: mov eax, var_D8
  loc_00499413: push eax
  loc_00499414: mov ecx, var_DC
  loc_0049941A: push ecx
  loc_0049941B: call [004010A8h] ; __vbaHresultCheckObj
  loc_00499421: mov var_1B4, eax
  loc_00499427: jmp 00499433h
  loc_00499429: mov var_1B4, 00000000h
  loc_00499433: lea edx, var_34
  loc_00499436: push edx
  loc_00499437: lea eax, var_38
  loc_0049943A: push eax
  loc_0049943B: push 00000002h
  loc_0049943D: call [00401058h] ; __vbaFreeObjList
  loc_00499443: add esp, 0000000Ch
  loc_00499446: mov var_4, 00000054h
  loc_0049944D: lea ecx, var_34
  loc_00499450: push ecx
  loc_00499451: mov edx, var_E0
  loc_00499457: mov eax, [edx]
  loc_00499459: mov ecx, var_E0
  loc_0049945F: push ecx
  loc_00499460: call [eax+0000004Ch]
  loc_00499463: fnclex
  loc_00499465: mov var_D4, eax
  loc_0049946B: cmp var_D4, 00000000h
  loc_00499472: jge 00499497h
  loc_00499474: push 0000004Ch
  loc_00499476: push 0041C3F0h
  loc_0049947B: mov edx, var_E0
  loc_00499481: push edx
  loc_00499482: mov eax, var_D4
  loc_00499488: push eax
  loc_00499489: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049948F: mov var_1B8, eax
  loc_00499495: jmp 004994A1h
  loc_00499497: mov var_1B8, 00000000h
  loc_004994A1: mov ecx, var_34
  loc_004994A4: mov var_D8, ecx
  loc_004994AA: mov var_80, 80020004h
  loc_004994B1: mov var_88, 0000000Ah
  loc_004994BB: lea edx, var_30
  loc_004994BE: push edx
  loc_004994BF: mov eax, 00000010h
  loc_004994C4: call 0040C690h ; __vbaChkstk
  loc_004994C9: mov eax, esp
  loc_004994CB: mov ecx, var_88
  loc_004994D1: mov [eax], ecx
  loc_004994D3: mov edx, var_84
  loc_004994D9: mov [eax+00000004h], edx
  loc_004994DC: mov ecx, var_80
  loc_004994DF: mov [eax+00000008h], ecx
  loc_004994E2: mov edx, var_7C
  loc_004994E5: mov [eax+0000000Ch], edx
  loc_004994E8: push 00000000h
  loc_004994EA: push 00000001h
  loc_004994EC: push 00000010h
  loc_004994EE: push 0041D0FCh ; "Situacao"
  loc_004994F3: mov eax, var_E0
  loc_004994F9: mov ecx, [eax]
  loc_004994FB: mov edx, var_E0
  loc_00499501: push edx
  loc_00499502: call [ecx+00000048h]
  loc_00499505: fnclex
  loc_00499507: mov var_D0, eax
  loc_0049950D: cmp var_D0, 00000000h
  loc_00499514: jge 00499539h
  loc_00499516: push 00000048h
  loc_00499518: push 0041C3F0h
  loc_0049951D: mov eax, var_E0
  loc_00499523: push eax
  loc_00499524: mov ecx, var_D0
  loc_0049952A: push ecx
  loc_0049952B: call [004010A8h] ; __vbaHresultCheckObj
  loc_00499531: mov var_1BC, eax
  loc_00499537: jmp 00499543h
  loc_00499539: mov var_1BC, 00000000h
  loc_00499543: mov edx, var_30
  loc_00499546: mov var_124, edx
  loc_0049954C: mov var_30, 00000000h
  loc_00499553: mov eax, var_124
  loc_00499559: push eax
  loc_0049955A: lea ecx, var_38
  loc_0049955D: push ecx
  loc_0049955E: call [004010FCh] ; __vbaObjSet
  loc_00499564: push eax
  loc_00499565: mov edx, var_D8
  loc_0049956B: mov eax, [edx]
  loc_0049956D: mov ecx, var_D8
  loc_00499573: push ecx
  loc_00499574: call [eax+00000028h]
  loc_00499577: fnclex
  loc_00499579: mov var_DC, eax
  loc_0049957F: cmp var_DC, 00000000h
  loc_00499586: jge 004995ABh
  loc_00499588: push 00000028h
  loc_0049958A: push 0041C510h
  loc_0049958F: mov edx, var_D8
  loc_00499595: push edx
  loc_00499596: mov eax, var_DC
  loc_0049959C: push eax
  loc_0049959D: call [004010A8h] ; __vbaHresultCheckObj
  loc_004995A3: mov var_1C0, eax
  loc_004995A9: jmp 004995B5h
  loc_004995AB: mov var_1C0, 00000000h
  loc_004995B5: lea ecx, var_34
  loc_004995B8: push ecx
  loc_004995B9: lea edx, var_38
  loc_004995BC: push edx
  loc_004995BD: push 00000002h
  loc_004995BF: call [00401058h] ; __vbaFreeObjList
  loc_004995C5: add esp, 0000000Ch
  loc_004995C8: mov var_4, 00000056h
  loc_004995CF: push 00000000h
  loc_004995D1: lea eax, var_E0
  loc_004995D7: push eax
  loc_004995D8: call [00401108h] ; __vbaObjSetAddref
  loc_004995DE: jmp 004997E0h
  loc_004995E3: mov var_4, 00000059h
  loc_004995EA: mov edx, 00418908h ; "Form_Load"
  loc_004995EF: lea ecx, var_28
  loc_004995F2: call [004012B8h] ; __vbaStrCopy
  loc_004995F8: mov edx, 00418510h ; "frmProgramacao"
  loc_004995FD: lea ecx, var_24
  loc_00499600: call [004012B8h] ; __vbaStrCopy
  loc_00499606: lea ecx, var_28
  loc_00499609: push ecx
  loc_0049960A: lea edx, var_24
  loc_0049960D: push edx
  loc_0049960E: call 004D89D0h
  loc_00499613: mov var_E4, eax
  loc_00499619: lea eax, var_28
  loc_0049961C: push eax
  loc_0049961D: lea ecx, var_24
  loc_00499620: push ecx
  loc_00499621: push 00000002h
  loc_00499623: call [004012C8h] ; __vbaFreeStrList
  loc_00499629: add esp, 0000000Ch
  loc_0049962C: mov edx, var_E4
  loc_00499632: mov var_1C4, edx
  loc_00499638: cmp var_1C4, 00000003h
  loc_0049963F: jz 00499665h
  loc_00499641: cmp var_1C4, 00000004h
  loc_00499648: jz 004997C0h
  loc_0049964E: cmp var_1C4, 00000005h
  loc_00499655: jz 004997D1h
  loc_0049965B: jmp 004997E0h
  loc_00499660: jmp 004997E0h
  loc_00499665: mov var_4, 0000005Bh
  loc_0049966C: call [004012DCh] ; rtcErrObj
  loc_00499672: push eax
  loc_00499673: lea eax, var_34
  loc_00499676: push eax
  loc_00499677: call [004010FCh] ; __vbaObjSet
  loc_0049967D: mov var_D8, eax
  loc_00499683: mov var_70, 80020004h
  loc_0049968A: mov var_78, 0000000Ah
  loc_00499691: mov var_60, 80020004h
  loc_00499698: mov var_68, 0000000Ah
  loc_0049969F: mov var_50, 80020004h
  loc_004996A6: mov var_58, 0000000Ah
  loc_004996AD: mov var_40, 80020004h
  loc_004996B4: mov var_48, 0000000Ah
  loc_004996BB: call [004012DCh] ; rtcErrObj
  loc_004996C1: push eax
  loc_004996C2: lea ecx, var_30
  loc_004996C5: push ecx
  loc_004996C6: call [004010FCh] ; __vbaObjSet
  loc_004996CC: mov var_D0, eax
  loc_004996D2: lea edx, var_BC
  loc_004996D8: push edx
  loc_004996D9: mov eax, var_D0
  loc_004996DF: mov ecx, [eax]
  loc_004996E1: mov edx, var_D0
  loc_004996E7: push edx
  loc_004996E8: call [ecx+0000001Ch]
  loc_004996EB: fnclex
  loc_004996ED: mov var_D4, eax
  loc_004996F3: cmp var_D4, 00000000h
  loc_004996FA: jge 0049971Fh
  loc_004996FC: push 0000001Ch
  loc_004996FE: push 004188D4h
  loc_00499703: mov eax, var_D0
  loc_00499709: push eax
  loc_0049970A: mov ecx, var_D4
  loc_00499710: push ecx
  loc_00499711: call [004010A8h] ; __vbaHresultCheckObj
  loc_00499717: mov var_1C8, eax
  loc_0049971D: jmp 00499729h
  loc_0049971F: mov var_1C8, 00000000h
  loc_00499729: lea edx, var_78
  loc_0049972C: push edx
  loc_0049972D: lea eax, var_68
  loc_00499730: push eax
  loc_00499731: lea ecx, var_58
  loc_00499734: push ecx
  loc_00499735: lea edx, var_48
  loc_00499738: push edx
  loc_00499739: mov eax, var_BC
  loc_0049973F: push eax
  loc_00499740: mov ecx, var_D8
  loc_00499746: mov edx, [ecx]
  loc_00499748: mov eax, var_D8
  loc_0049974E: push eax
  loc_0049974F: call [edx+00000044h]
  loc_00499752: fnclex
  loc_00499754: mov var_DC, eax
  loc_0049975A: cmp var_DC, 00000000h
  loc_00499761: jge 00499786h
  loc_00499763: push 00000044h
  loc_00499765: push 004188D4h
  loc_0049976A: mov ecx, var_D8
  loc_00499770: push ecx
  loc_00499771: mov edx, var_DC
  loc_00499777: push edx
  loc_00499778: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049977E: mov var_1CC, eax
  loc_00499784: jmp 00499790h
  loc_00499786: mov var_1CC, 00000000h
  loc_00499790: lea eax, var_34
  loc_00499793: push eax
  loc_00499794: lea ecx, var_30
  loc_00499797: push ecx
  loc_00499798: push 00000002h
  loc_0049979A: call [00401058h] ; __vbaFreeObjList
  loc_004997A0: add esp, 0000000Ch
  loc_004997A3: lea edx, var_78
  loc_004997A6: push edx
  loc_004997A7: lea eax, var_68
  loc_004997AA: push eax
  loc_004997AB: lea ecx, var_58
  loc_004997AE: push ecx
  loc_004997AF: lea edx, var_48
  loc_004997B2: push edx
  loc_004997B3: push 00000004h
  loc_004997B5: call [0040104Ch] ; __vbaFreeVarList
  loc_004997BB: add esp, 00000014h
  loc_004997BE: jmp 004997E0h
  loc_004997C0: mov var_4, 0000005Dh
  loc_004997C7: push FFFFFFFEh
  loc_004997C9: call [0040107Ch] ; __vbaResume
  loc_004997CF: jmp 004997E0h
  loc_004997D1: mov var_4, 0000005Fh
  loc_004997D8: push FFFFFFFFh
  loc_004997DA: call [0040107Ch] ; __vbaResume
  loc_004997E0: call [004010E0h] ; __vbaExitProc
  loc_004997E6: fwait
  loc_004997E7: push 00499845h
  loc_004997EC: jmp 00499838h
  loc_004997EE: lea eax, var_2C
  loc_004997F1: push eax
  loc_004997F2: lea ecx, var_28
  loc_004997F5: push ecx
  loc_004997F6: lea edx, var_24
  loc_004997F9: push edx
  loc_004997FA: push 00000003h
  loc_004997FC: call [004012C8h] ; __vbaFreeStrList
  loc_00499802: add esp, 00000010h
  loc_00499805: lea eax, var_38
  loc_00499808: push eax
  loc_00499809: lea ecx, var_34
  loc_0049980C: push ecx
  loc_0049980D: lea edx, var_30
  loc_00499810: push edx
  loc_00499811: push 00000003h
  loc_00499813: call [00401058h] ; __vbaFreeObjList
  loc_00499819: add esp, 00000010h
  loc_0049981C: lea eax, var_78
  loc_0049981F: push eax
  loc_00499820: lea ecx, var_68
  loc_00499823: push ecx
  loc_00499824: lea edx, var_58
  loc_00499827: push edx
  loc_00499828: lea eax, var_48
  loc_0049982B: push eax
  loc_0049982C: push 00000004h
  loc_0049982E: call [0040104Ch] ; __vbaFreeVarList
  loc_00499834: add esp, 00000014h
  loc_00499837: ret
  loc_00499838: lea ecx, var_E0
  loc_0049983E: call [004013ACh] ; __vbaFreeObj
  loc_00499844: ret
  loc_00499845: mov ecx, arg_8
  loc_00499848: mov edx, [ecx]
  loc_0049984A: mov eax, arg_8
  loc_0049984D: push eax
  loc_0049984E: call [edx+00000008h]
  loc_00499851: mov eax, var_10
  loc_00499854: mov ecx, var_20
  loc_00499857: mov fs:[00000000h], ecx
  loc_0049985E: pop edi
  loc_0049985F: pop esi
  loc_00499860: pop ebx
  loc_00499861: mov esp, ebp
  loc_00499863: pop ebp
  loc_00499864: retn 0004h
End Sub

Private Sub Form_Unload(Cancel As Integer) '499870
  loc_00499870: push ebp
  loc_00499871: mov ebp, esp
  loc_00499873: sub esp, 00000018h
  loc_00499876: push 0040C696h ; __vbaExceptHandler
  loc_0049987B: mov eax, fs:[00000000h]
  loc_00499881: push eax
  loc_00499882: mov fs:[00000000h], esp
  loc_00499889: mov eax, 000000C8h
  loc_0049988E: call 0040C690h ; __vbaChkstk
  loc_00499893: push ebx
  loc_00499894: push esi
  loc_00499895: push edi
  loc_00499896: mov var_18, esp
  loc_00499899: mov var_14, 00404A98h
  loc_004998A0: mov eax, arg_8
  loc_004998A3: and eax, 00000001h
  loc_004998A6: mov var_10, eax
  loc_004998A9: mov ecx, arg_8
  loc_004998AC: and ecx, FFFFFFFEh
  loc_004998AF: mov arg_8, ecx
  loc_004998B2: mov var_C, 00000000h
  loc_004998B9: mov edx, arg_8
  loc_004998BC: mov eax, [edx]
  loc_004998BE: mov ecx, arg_8
  loc_004998C1: push ecx
  loc_004998C2: call [eax+00000004h]
  loc_004998C5: mov var_4, 00000001h
  loc_004998CC: mov var_4, 00000002h
  loc_004998D3: push 00000001h
  loc_004998D5: call [004010F8h] ; __vbaOnError
  loc_004998DB: mov var_4, 00000004h
  loc_004998E2: push 00000000h
  loc_004998E4: push 00000000h
  loc_004998E6: mov edx, arg_8
  loc_004998E9: mov eax, [edx]
  loc_004998EB: mov ecx, arg_8
  loc_004998EE: push ecx
  loc_004998EF: call [eax+0000035Ch]
  loc_004998F5: push eax
  loc_004998F6: lea edx, var_2C
  loc_004998F9: push edx
  loc_004998FA: call [004010FCh] ; __vbaObjSet
  loc_00499900: push eax
  loc_00499901: lea eax, var_40
  loc_00499904: push eax
  loc_00499905: call [004011D4h] ; __vbaLateIdCallLd
  loc_0049990B: add esp, 00000010h
  loc_0049990E: push eax
  loc_0049990F: lea ecx, var_24
  loc_00499912: push ecx
  loc_00499913: call [00401268h] ; __vbaStrVarVal
  loc_00499919: push eax
  loc_0049991A: push 00419D84h ; "Vl_Cartela"
  loc_0049991F: push 0041D3A0h ; "ProgDiaria"
  loc_00499924: push 0041D390h ; "BINGO"
  loc_00499929: call [00401010h] ; rtcSaveSetting
  loc_0049992F: lea ecx, var_24
  loc_00499932: call [004013A8h] ; __vbaFreeStr
  loc_00499938: lea ecx, var_2C
  loc_0049993B: call [004013ACh] ; __vbaFreeObj
  loc_00499941: lea ecx, var_40
  loc_00499944: call [00401034h] ; __vbaFreeVar
  loc_0049994A: mov var_4, 00000006h
  loc_00499951: push 00000000h
  loc_00499953: push 00000000h
  loc_00499955: mov edx, arg_8
  loc_00499958: mov eax, [edx]
  loc_0049995A: mov ecx, arg_8
  loc_0049995D: push ecx
  loc_0049995E: call [eax+00000364h]
  loc_00499964: push eax
  loc_00499965: lea edx, var_2C
  loc_00499968: push edx
  loc_00499969: call [004010FCh] ; __vbaObjSet
  loc_0049996F: push eax
  loc_00499970: lea eax, var_40
  loc_00499973: push eax
  loc_00499974: call [004011D4h] ; __vbaLateIdCallLd
  loc_0049997A: add esp, 00000010h
  loc_0049997D: push eax
  loc_0049997E: lea ecx, var_24
  loc_00499981: push ecx
  loc_00499982: call [00401268h] ; __vbaStrVarVal
  loc_00499988: push eax
  loc_00499989: push 00419DC0h ; "Vl_Serie"
  loc_0049998E: push 0041D3A0h ; "ProgDiaria"
  loc_00499993: push 0041D390h ; "BINGO"
  loc_00499998: call [00401010h] ; rtcSaveSetting
  loc_0049999E: lea ecx, var_24
  loc_004999A1: call [004013A8h] ; __vbaFreeStr
  loc_004999A7: lea ecx, var_2C
  loc_004999AA: call [004013ACh] ; __vbaFreeObj
  loc_004999B0: lea ecx, var_40
  loc_004999B3: call [00401034h] ; __vbaFreeVar
  loc_004999B9: mov var_4, 00000008h
  loc_004999C0: push 00000000h
  loc_004999C2: push 00000000h
  loc_004999C4: mov edx, arg_8
  loc_004999C7: mov eax, [edx]
  loc_004999C9: mov ecx, arg_8
  loc_004999CC: push ecx
  loc_004999CD: call [eax+00000368h]
  loc_004999D3: push eax
  loc_004999D4: lea edx, var_2C
  loc_004999D7: push edx
  loc_004999D8: call [004010FCh] ; __vbaObjSet
  loc_004999DE: push eax
  loc_004999DF: lea eax, var_40
  loc_004999E2: push eax
  loc_004999E3: call [004011D4h] ; __vbaLateIdCallLd
  loc_004999E9: add esp, 00000010h
  loc_004999EC: push eax
  loc_004999ED: lea ecx, var_24
  loc_004999F0: push ecx
  loc_004999F1: call [00401268h] ; __vbaStrVarVal
  loc_004999F7: push eax
  loc_004999F8: push 00419DF4h ; "Vl_Linha"
  loc_004999FD: push 0041D3A0h ; "ProgDiaria"
  loc_00499A02: push 0041D390h ; "BINGO"
  loc_00499A07: call [00401010h] ; rtcSaveSetting
  loc_00499A0D: lea ecx, var_24
  loc_00499A10: call [004013A8h] ; __vbaFreeStr
  loc_00499A16: lea ecx, var_2C
  loc_00499A19: call [004013ACh] ; __vbaFreeObj
  loc_00499A1F: lea ecx, var_40
  loc_00499A22: call [00401034h] ; __vbaFreeVar
  loc_00499A28: mov var_4, 0000000Ah
  loc_00499A2F: push 00000000h
  loc_00499A31: push 00000000h
  loc_00499A33: mov edx, arg_8
  loc_00499A36: mov eax, [edx]
  loc_00499A38: mov ecx, arg_8
  loc_00499A3B: push ecx
  loc_00499A3C: call [eax+00000374h]
  loc_00499A42: push eax
  loc_00499A43: lea edx, var_2C
  loc_00499A46: push edx
  loc_00499A47: call [004010FCh] ; __vbaObjSet
  loc_00499A4D: push eax
  loc_00499A4E: lea eax, var_40
  loc_00499A51: push eax
  loc_00499A52: call [004011D4h] ; __vbaLateIdCallLd
  loc_00499A58: add esp, 00000010h
  loc_00499A5B: push eax
  loc_00499A5C: lea ecx, var_24
  loc_00499A5F: push ecx
  loc_00499A60: call [00401268h] ; __vbaStrVarVal
  loc_00499A66: push eax
  loc_00499A67: push 00419E0Ch ; "Vl_Bingo"
  loc_00499A6C: push 0041D3A0h ; "ProgDiaria"
  loc_00499A71: push 0041D390h ; "BINGO"
  loc_00499A76: call [00401010h] ; rtcSaveSetting
  loc_00499A7C: lea ecx, var_24
  loc_00499A7F: call [004013A8h] ; __vbaFreeStr
  loc_00499A85: lea ecx, var_2C
  loc_00499A88: call [004013ACh] ; __vbaFreeObj
  loc_00499A8E: lea ecx, var_40
  loc_00499A91: call [00401034h] ; __vbaFreeVar
  loc_00499A97: mov var_4, 0000000Ch
  loc_00499A9E: push 00000000h
  loc_00499AA0: push 00000000h
  loc_00499AA2: mov edx, arg_8
  loc_00499AA5: mov eax, [edx]
  loc_00499AA7: mov ecx, arg_8
  loc_00499AAA: push ecx
  loc_00499AAB: call [eax+00000360h]
  loc_00499AB1: push eax
  loc_00499AB2: lea edx, var_2C
  loc_00499AB5: push edx
  loc_00499AB6: call [004010FCh] ; __vbaObjSet
  loc_00499ABC: push eax
  loc_00499ABD: lea eax, var_40
  loc_00499AC0: push eax
  loc_00499AC1: call [004011D4h] ; __vbaLateIdCallLd
  loc_00499AC7: add esp, 00000010h
  loc_00499ACA: push eax
  loc_00499ACB: lea ecx, var_24
  loc_00499ACE: push ecx
  loc_00499ACF: call [00401268h] ; __vbaStrVarVal
  loc_00499AD5: push eax
  loc_00499AD6: push 0041D474h ; "BolaMaxima"
  loc_00499ADB: push 0041D3A0h ; "ProgDiaria"
  loc_00499AE0: push 0041D390h ; "BINGO"
  loc_00499AE5: call [00401010h] ; rtcSaveSetting
  loc_00499AEB: lea ecx, var_24
  loc_00499AEE: call [004013A8h] ; __vbaFreeStr
  loc_00499AF4: lea ecx, var_2C
  loc_00499AF7: call [004013ACh] ; __vbaFreeObj
  loc_00499AFD: lea ecx, var_40
  loc_00499B00: call [00401034h] ; __vbaFreeVar
  loc_00499B06: mov var_4, 0000000Eh
  loc_00499B0D: push 00000000h
  loc_00499B0F: push 0000002Eh
  loc_00499B11: mov edx, arg_8
  loc_00499B14: mov eax, [edx]
  loc_00499B16: mov ecx, arg_8
  loc_00499B19: push ecx
  loc_00499B1A: call [eax+0000036Ch]
  loc_00499B20: push eax
  loc_00499B21: lea edx, var_2C
  loc_00499B24: push edx
  loc_00499B25: call [004010FCh] ; __vbaObjSet
  loc_00499B2B: push eax
  loc_00499B2C: lea eax, var_40
  loc_00499B2F: push eax
  loc_00499B30: call [004011D4h] ; __vbaLateIdCallLd
  loc_00499B36: add esp, 00000010h
  loc_00499B39: push eax
  loc_00499B3A: lea ecx, var_24
  loc_00499B3D: push ecx
  loc_00499B3E: call [00401268h] ; __vbaStrVarVal
  loc_00499B44: push eax
  loc_00499B45: push 00419DD8h ; "TipoRodada"
  loc_00499B4A: push 0041D3A0h ; "ProgDiaria"
  loc_00499B4F: push 0041D390h ; "BINGO"
  loc_00499B54: call [00401010h] ; rtcSaveSetting
  loc_00499B5A: lea ecx, var_24
  loc_00499B5D: call [004013A8h] ; __vbaFreeStr
  loc_00499B63: lea ecx, var_2C
  loc_00499B66: call [004013ACh] ; __vbaFreeObj
  loc_00499B6C: lea ecx, var_40
  loc_00499B6F: call [00401034h] ; __vbaFreeVar
  loc_00499B75: mov var_4, 00000010h
  loc_00499B7C: push 00000000h
  loc_00499B7E: push 0000002Eh
  loc_00499B80: mov edx, arg_8
  loc_00499B83: mov eax, [edx]
  loc_00499B85: mov ecx, arg_8
  loc_00499B88: push ecx
  loc_00499B89: call [eax+00000370h]
  loc_00499B8F: push eax
  loc_00499B90: lea edx, var_2C
  loc_00499B93: push edx
  loc_00499B94: call [004010FCh] ; __vbaObjSet
  loc_00499B9A: push eax
  loc_00499B9B: lea eax, var_40
  loc_00499B9E: push eax
  loc_00499B9F: call [004011D4h] ; __vbaLateIdCallLd
  loc_00499BA5: add esp, 00000010h
  loc_00499BA8: push eax
  loc_00499BA9: lea ecx, var_24
  loc_00499BAC: push ecx
  loc_00499BAD: call [00401268h] ; __vbaStrVarVal
  loc_00499BB3: push eax
  loc_00499BB4: push 00419EB4h ; "TipoSerie"
  loc_00499BB9: push 0041D3A0h ; "ProgDiaria"
  loc_00499BBE: push 0041D390h ; "BINGO"
  loc_00499BC3: call [00401010h] ; rtcSaveSetting
  loc_00499BC9: lea ecx, var_24
  loc_00499BCC: call [004013A8h] ; __vbaFreeStr
  loc_00499BD2: lea ecx, var_2C
  loc_00499BD5: call [004013ACh] ; __vbaFreeObj
  loc_00499BDB: lea ecx, var_40
  loc_00499BDE: call [00401034h] ; __vbaFreeVar
  loc_00499BE4: mov var_4, 00000012h
  loc_00499BEB: push 00000000h
  loc_00499BED: push 00000000h
  loc_00499BEF: mov edx, arg_8
  loc_00499BF2: mov eax, [edx]
  loc_00499BF4: mov ecx, arg_8
  loc_00499BF7: push ecx
  loc_00499BF8: call [eax+00000378h]
  loc_00499BFE: push eax
  loc_00499BFF: lea edx, var_2C
  loc_00499C02: push edx
  loc_00499C03: call [004010FCh] ; __vbaObjSet
  loc_00499C09: push eax
  loc_00499C0A: lea eax, var_40
  loc_00499C0D: push eax
  loc_00499C0E: call [004011D4h] ; __vbaLateIdCallLd
  loc_00499C14: add esp, 00000010h
  loc_00499C17: push eax
  loc_00499C18: lea ecx, var_24
  loc_00499C1B: push ecx
  loc_00499C1C: call [00401268h] ; __vbaStrVarVal
  loc_00499C22: push eax
  loc_00499C23: push 00419E90h ; "Qt_CartJogador"
  loc_00499C28: push 0041D3A0h ; "ProgDiaria"
  loc_00499C2D: push 0041D390h ; "BINGO"
  loc_00499C32: call [00401010h] ; rtcSaveSetting
  loc_00499C38: lea ecx, var_24
  loc_00499C3B: call [004013A8h] ; __vbaFreeStr
  loc_00499C41: lea ecx, var_2C
  loc_00499C44: call [004013ACh] ; __vbaFreeObj
  loc_00499C4A: lea ecx, var_40
  loc_00499C4D: call [00401034h] ; __vbaFreeVar
  loc_00499C53: jmp 00499E55h
  loc_00499C58: mov var_4, 00000015h
  loc_00499C5F: mov edx, 0041D648h ; "Form_Unload"
  loc_00499C64: lea ecx, var_28
  loc_00499C67: call [004012B8h] ; __vbaStrCopy
  loc_00499C6D: mov edx, 00418510h ; "frmProgramacao"
  loc_00499C72: lea ecx, var_24
  loc_00499C75: call [004012B8h] ; __vbaStrCopy
  loc_00499C7B: lea edx, var_28
  loc_00499C7E: push edx
  loc_00499C7F: lea eax, var_24
  loc_00499C82: push eax
  loc_00499C83: call 004D89D0h
  loc_00499C88: mov var_C8, eax
  loc_00499C8E: lea ecx, var_28
  loc_00499C91: push ecx
  loc_00499C92: lea edx, var_24
  loc_00499C95: push edx
  loc_00499C96: push 00000002h
  loc_00499C98: call [004012C8h] ; __vbaFreeStrList
  loc_00499C9E: add esp, 0000000Ch
  loc_00499CA1: mov eax, var_C8
  loc_00499CA7: mov var_E0, eax
  loc_00499CAD: cmp var_E0, 00000003h
  loc_00499CB4: jz 00499CDAh
  loc_00499CB6: cmp var_E0, 00000004h
  loc_00499CBD: jz 00499E35h
  loc_00499CC3: cmp var_E0, 00000005h
  loc_00499CCA: jz 00499E46h
  loc_00499CD0: jmp 00499E55h
  loc_00499CD5: jmp 00499E55h
  loc_00499CDA: mov var_4, 00000017h
  loc_00499CE1: call [004012DCh] ; rtcErrObj
  loc_00499CE7: push eax
  loc_00499CE8: lea ecx, var_30
  loc_00499CEB: push ecx
  loc_00499CEC: call [004010FCh] ; __vbaObjSet
  loc_00499CF2: mov var_C0, eax
  loc_00499CF8: mov var_68, 80020004h
  loc_00499CFF: mov var_70, 0000000Ah
  loc_00499D06: mov var_58, 80020004h
  loc_00499D0D: mov var_60, 0000000Ah
  loc_00499D14: mov var_48, 80020004h
  loc_00499D1B: mov var_50, 0000000Ah
  loc_00499D22: mov var_38, 80020004h
  loc_00499D29: mov var_40, 0000000Ah
  loc_00499D30: call [004012DCh] ; rtcErrObj
  loc_00499D36: push eax
  loc_00499D37: lea edx, var_2C
  loc_00499D3A: push edx
  loc_00499D3B: call [004010FCh] ; __vbaObjSet
  loc_00499D41: mov var_B8, eax
  loc_00499D47: lea eax, var_B4
  loc_00499D4D: push eax
  loc_00499D4E: mov ecx, var_B8
  loc_00499D54: mov edx, [ecx]
  loc_00499D56: mov eax, var_B8
  loc_00499D5C: push eax
  loc_00499D5D: call [edx+0000001Ch]
  loc_00499D60: fnclex
  loc_00499D62: mov var_BC, eax
  loc_00499D68: cmp var_BC, 00000000h
  loc_00499D6F: jge 00499D94h
  loc_00499D71: push 0000001Ch
  loc_00499D73: push 004188D4h
  loc_00499D78: mov ecx, var_B8
  loc_00499D7E: push ecx
  loc_00499D7F: mov edx, var_BC
  loc_00499D85: push edx
  loc_00499D86: call [004010A8h] ; __vbaHresultCheckObj
  loc_00499D8C: mov var_E4, eax
  loc_00499D92: jmp 00499D9Eh
  loc_00499D94: mov var_E4, 00000000h
  loc_00499D9E: lea eax, var_70
  loc_00499DA1: push eax
  loc_00499DA2: lea ecx, var_60
  loc_00499DA5: push ecx
  loc_00499DA6: lea edx, var_50
  loc_00499DA9: push edx
  loc_00499DAA: lea eax, var_40
  loc_00499DAD: push eax
  loc_00499DAE: mov ecx, var_B4
  loc_00499DB4: push ecx
  loc_00499DB5: mov edx, var_C0
  loc_00499DBB: mov eax, [edx]
  loc_00499DBD: mov ecx, var_C0
  loc_00499DC3: push ecx
  loc_00499DC4: call [eax+00000044h]
  loc_00499DC7: fnclex
  loc_00499DC9: mov var_C4, eax
  loc_00499DCF: cmp var_C4, 00000000h
  loc_00499DD6: jge 00499DFBh
  loc_00499DD8: push 00000044h
  loc_00499DDA: push 004188D4h
  loc_00499DDF: mov edx, var_C0
  loc_00499DE5: push edx
  loc_00499DE6: mov eax, var_C4
  loc_00499DEC: push eax
  loc_00499DED: call [004010A8h] ; __vbaHresultCheckObj
  loc_00499DF3: mov var_E8, eax
  loc_00499DF9: jmp 00499E05h
  loc_00499DFB: mov var_E8, 00000000h
  loc_00499E05: lea ecx, var_30
  loc_00499E08: push ecx
  loc_00499E09: lea edx, var_2C
  loc_00499E0C: push edx
  loc_00499E0D: push 00000002h
  loc_00499E0F: call [00401058h] ; __vbaFreeObjList
  loc_00499E15: add esp, 0000000Ch
  loc_00499E18: lea eax, var_70
  loc_00499E1B: push eax
  loc_00499E1C: lea ecx, var_60
  loc_00499E1F: push ecx
  loc_00499E20: lea edx, var_50
  loc_00499E23: push edx
  loc_00499E24: lea eax, var_40
  loc_00499E27: push eax
  loc_00499E28: push 00000004h
  loc_00499E2A: call [0040104Ch] ; __vbaFreeVarList
  loc_00499E30: add esp, 00000014h
  loc_00499E33: jmp 00499E55h
  loc_00499E35: mov var_4, 00000019h
  loc_00499E3C: push FFFFFFFEh
  loc_00499E3E: call [0040107Ch] ; __vbaResume
  loc_00499E44: jmp 00499E55h
  loc_00499E46: mov var_4, 0000001Bh
  loc_00499E4D: push FFFFFFFFh
  loc_00499E4F: call [0040107Ch] ; __vbaResume
  loc_00499E55: call [004010E0h] ; __vbaExitProc
  loc_00499E5B: push 00499EA5h
  loc_00499E60: jmp 00499EA4h
  loc_00499E62: lea ecx, var_28
  loc_00499E65: push ecx
  loc_00499E66: lea edx, var_24
  loc_00499E69: push edx
  loc_00499E6A: push 00000002h
  loc_00499E6C: call [004012C8h] ; __vbaFreeStrList
  loc_00499E72: add esp, 0000000Ch
  loc_00499E75: lea eax, var_30
  loc_00499E78: push eax
  loc_00499E79: lea ecx, var_2C
  loc_00499E7C: push ecx
  loc_00499E7D: push 00000002h
  loc_00499E7F: call [00401058h] ; __vbaFreeObjList
  loc_00499E85: add esp, 0000000Ch
  loc_00499E88: lea edx, var_70
  loc_00499E8B: push edx
  loc_00499E8C: lea eax, var_60
  loc_00499E8F: push eax
  loc_00499E90: lea ecx, var_50
  loc_00499E93: push ecx
  loc_00499E94: lea edx, var_40
  loc_00499E97: push edx
  loc_00499E98: push 00000004h
  loc_00499E9A: call [0040104Ch] ; __vbaFreeVarList
  loc_00499EA0: add esp, 00000014h
  loc_00499EA3: ret
  loc_00499EA4: ret
  loc_00499EA5: mov eax, arg_8
  loc_00499EA8: mov ecx, [eax]
  loc_00499EAA: mov edx, arg_8
  loc_00499EAD: push edx
  loc_00499EAE: call [ecx+00000008h]
  loc_00499EB1: mov eax, var_10
  loc_00499EB4: mov ecx, var_20
  loc_00499EB7: mov fs:[00000000h], ecx
  loc_00499EBE: pop edi
  loc_00499EBF: pop esi
  loc_00499EC0: pop ebx
  loc_00499EC1: mov esp, ebp
  loc_00499EC3: pop ebp
  loc_00499EC4: retn 0008h
End Sub

Private Sub txtVl_Bingo_UnknownEvent_11 '49AE30
  loc_0049AE30: push ebp
  loc_0049AE31: mov ebp, esp
  loc_0049AE33: sub esp, 00000018h
  loc_0049AE36: push 0040C696h ; __vbaExceptHandler
  loc_0049AE3B: mov eax, fs:[00000000h]
  loc_0049AE41: push eax
  loc_0049AE42: mov fs:[00000000h], esp
  loc_0049AE49: mov eax, 000000CCh
  loc_0049AE4E: call 0040C690h ; __vbaChkstk
  loc_0049AE53: push ebx
  loc_0049AE54: push esi
  loc_0049AE55: push edi
  loc_0049AE56: mov var_18, esp
  loc_0049AE59: mov var_14, 00404E10h
  loc_0049AE60: mov eax, arg_8
  loc_0049AE63: and eax, 00000001h
  loc_0049AE66: mov var_10, eax
  loc_0049AE69: mov ecx, arg_8
  loc_0049AE6C: and ecx, FFFFFFFEh
  loc_0049AE6F: mov arg_8, ecx
  loc_0049AE72: mov var_C, 00000000h
  loc_0049AE79: mov edx, arg_8
  loc_0049AE7C: mov eax, [edx]
  loc_0049AE7E: mov ecx, arg_8
  loc_0049AE81: push ecx
  loc_0049AE82: call [eax+00000004h]
  loc_0049AE85: mov var_4, 00000001h
  loc_0049AE8C: mov var_4, 00000002h
  loc_0049AE93: push 00000001h
  loc_0049AE95: call [004010F8h] ; __vbaOnError
  loc_0049AE9B: mov var_4, 00000004h
  loc_0049AEA2: mov edx, arg_C
  loc_0049AEA5: push edx
  loc_0049AEA6: mov eax, arg_8
  loc_0049AEA9: mov ecx, [eax]
  loc_0049AEAB: mov edx, arg_8
  loc_0049AEAE: push edx
  loc_0049AEAF: call [ecx+0000072Ch]
  loc_0049AEB5: mov var_B8, eax
  loc_0049AEBB: cmp var_B8, 00000000h
  loc_0049AEC2: jge 0049AEE7h
  loc_0049AEC4: push 0000072Ch
  loc_0049AEC9: push 0041CE4Ch
  loc_0049AECE: mov eax, arg_8
  loc_0049AED1: push eax
  loc_0049AED2: mov ecx, var_B8
  loc_0049AED8: push ecx
  loc_0049AED9: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049AEDF: mov var_E0, eax
  loc_0049AEE5: jmp 0049AEF1h
  loc_0049AEE7: mov var_E0, 00000000h
  loc_0049AEF1: jmp 0049B0F3h
  loc_0049AEF6: mov var_4, 00000007h
  loc_0049AEFD: mov edx, 00419FB8h ; "txtVl_Bingo_KeyPress"
  loc_0049AF02: lea ecx, var_28
  loc_0049AF05: call [004012B8h] ; __vbaStrCopy
  loc_0049AF0B: mov edx, 00418510h ; "frmProgramacao"
  loc_0049AF10: lea ecx, var_24
  loc_0049AF13: call [004012B8h] ; __vbaStrCopy
  loc_0049AF19: lea edx, var_28
  loc_0049AF1C: push edx
  loc_0049AF1D: lea eax, var_24
  loc_0049AF20: push eax
  loc_0049AF21: call 004D89D0h
  loc_0049AF26: mov var_C8, eax
  loc_0049AF2C: lea ecx, var_28
  loc_0049AF2F: push ecx
  loc_0049AF30: lea edx, var_24
  loc_0049AF33: push edx
  loc_0049AF34: push 00000002h
  loc_0049AF36: call [004012C8h] ; __vbaFreeStrList
  loc_0049AF3C: add esp, 0000000Ch
  loc_0049AF3F: mov eax, var_C8
  loc_0049AF45: mov var_E4, eax
  loc_0049AF4B: cmp var_E4, 00000003h
  loc_0049AF52: jz 0049AF78h
  loc_0049AF54: cmp var_E4, 00000004h
  loc_0049AF5B: jz 0049B0D3h
  loc_0049AF61: cmp var_E4, 00000005h
  loc_0049AF68: jz 0049B0E4h
  loc_0049AF6E: jmp 0049B0F3h
  loc_0049AF73: jmp 0049B0F3h
  loc_0049AF78: mov var_4, 00000009h
  loc_0049AF7F: call [004012DCh] ; rtcErrObj
  loc_0049AF85: push eax
  loc_0049AF86: lea ecx, var_30
  loc_0049AF89: push ecx
  loc_0049AF8A: call [004010FCh] ; __vbaObjSet
  loc_0049AF90: mov var_C0, eax
  loc_0049AF96: mov var_68, 80020004h
  loc_0049AF9D: mov var_70, 0000000Ah
  loc_0049AFA4: mov var_58, 80020004h
  loc_0049AFAB: mov var_60, 0000000Ah
  loc_0049AFB2: mov var_48, 80020004h
  loc_0049AFB9: mov var_50, 0000000Ah
  loc_0049AFC0: mov var_38, 80020004h
  loc_0049AFC7: mov var_40, 0000000Ah
  loc_0049AFCE: call [004012DCh] ; rtcErrObj
  loc_0049AFD4: push eax
  loc_0049AFD5: lea edx, var_2C
  loc_0049AFD8: push edx
  loc_0049AFD9: call [004010FCh] ; __vbaObjSet
  loc_0049AFDF: mov var_B8, eax
  loc_0049AFE5: lea eax, var_B4
  loc_0049AFEB: push eax
  loc_0049AFEC: mov ecx, var_B8
  loc_0049AFF2: mov edx, [ecx]
  loc_0049AFF4: mov eax, var_B8
  loc_0049AFFA: push eax
  loc_0049AFFB: call [edx+0000001Ch]
  loc_0049AFFE: fnclex
  loc_0049B000: mov var_BC, eax
  loc_0049B006: cmp var_BC, 00000000h
  loc_0049B00D: jge 0049B032h
  loc_0049B00F: push 0000001Ch
  loc_0049B011: push 004188D4h
  loc_0049B016: mov ecx, var_B8
  loc_0049B01C: push ecx
  loc_0049B01D: mov edx, var_BC
  loc_0049B023: push edx
  loc_0049B024: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049B02A: mov var_E8, eax
  loc_0049B030: jmp 0049B03Ch
  loc_0049B032: mov var_E8, 00000000h
  loc_0049B03C: lea eax, var_70
  loc_0049B03F: push eax
  loc_0049B040: lea ecx, var_60
  loc_0049B043: push ecx
  loc_0049B044: lea edx, var_50
  loc_0049B047: push edx
  loc_0049B048: lea eax, var_40
  loc_0049B04B: push eax
  loc_0049B04C: mov ecx, var_B4
  loc_0049B052: push ecx
  loc_0049B053: mov edx, var_C0
  loc_0049B059: mov eax, [edx]
  loc_0049B05B: mov ecx, var_C0
  loc_0049B061: push ecx
  loc_0049B062: call [eax+00000044h]
  loc_0049B065: fnclex
  loc_0049B067: mov var_C4, eax
  loc_0049B06D: cmp var_C4, 00000000h
  loc_0049B074: jge 0049B099h
  loc_0049B076: push 00000044h
  loc_0049B078: push 004188D4h
  loc_0049B07D: mov edx, var_C0
  loc_0049B083: push edx
  loc_0049B084: mov eax, var_C4
  loc_0049B08A: push eax
  loc_0049B08B: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049B091: mov var_EC, eax
  loc_0049B097: jmp 0049B0A3h
  loc_0049B099: mov var_EC, 00000000h
  loc_0049B0A3: lea ecx, var_30
  loc_0049B0A6: push ecx
  loc_0049B0A7: lea edx, var_2C
  loc_0049B0AA: push edx
  loc_0049B0AB: push 00000002h
  loc_0049B0AD: call [00401058h] ; __vbaFreeObjList
  loc_0049B0B3: add esp, 0000000Ch
  loc_0049B0B6: lea eax, var_70
  loc_0049B0B9: push eax
  loc_0049B0BA: lea ecx, var_60
  loc_0049B0BD: push ecx
  loc_0049B0BE: lea edx, var_50
  loc_0049B0C1: push edx
  loc_0049B0C2: lea eax, var_40
  loc_0049B0C5: push eax
  loc_0049B0C6: push 00000004h
  loc_0049B0C8: call [0040104Ch] ; __vbaFreeVarList
  loc_0049B0CE: add esp, 00000014h
  loc_0049B0D1: jmp 0049B0F3h
  loc_0049B0D3: mov var_4, 0000000Bh
  loc_0049B0DA: push FFFFFFFEh
  loc_0049B0DC: call [0040107Ch] ; __vbaResume
  loc_0049B0E2: jmp 0049B0F3h
  loc_0049B0E4: mov var_4, 0000000Dh
  loc_0049B0EB: push FFFFFFFFh
  loc_0049B0ED: call [0040107Ch] ; __vbaResume
  loc_0049B0F3: call [004010E0h] ; __vbaExitProc
  loc_0049B0F9: push 0049B143h
  loc_0049B0FE: jmp 0049B142h
  loc_0049B100: lea ecx, var_28
  loc_0049B103: push ecx
  loc_0049B104: lea edx, var_24
  loc_0049B107: push edx
  loc_0049B108: push 00000002h
  loc_0049B10A: call [004012C8h] ; __vbaFreeStrList
  loc_0049B110: add esp, 0000000Ch
  loc_0049B113: lea eax, var_30
  loc_0049B116: push eax
  loc_0049B117: lea ecx, var_2C
  loc_0049B11A: push ecx
  loc_0049B11B: push 00000002h
  loc_0049B11D: call [00401058h] ; __vbaFreeObjList
  loc_0049B123: add esp, 0000000Ch
  loc_0049B126: lea edx, var_70
  loc_0049B129: push edx
  loc_0049B12A: lea eax, var_60
  loc_0049B12D: push eax
  loc_0049B12E: lea ecx, var_50
  loc_0049B131: push ecx
  loc_0049B132: lea edx, var_40
  loc_0049B135: push edx
  loc_0049B136: push 00000004h
  loc_0049B138: call [0040104Ch] ; __vbaFreeVarList
  loc_0049B13E: add esp, 00000014h
  loc_0049B141: ret
  loc_0049B142: ret
  loc_0049B143: mov eax, arg_8
  loc_0049B146: mov ecx, [eax]
  loc_0049B148: mov edx, arg_8
  loc_0049B14B: push edx
  loc_0049B14C: call [ecx+00000008h]
  loc_0049B14F: mov eax, var_10
  loc_0049B152: mov ecx, var_20
  loc_0049B155: mov fs:[00000000h], ecx
  loc_0049B15C: pop edi
  loc_0049B15D: pop esi
  loc_0049B15E: pop ebx
  loc_0049B15F: mov esp, ebp
  loc_0049B161: pop ebp
  loc_0049B162: retn 0008h
End Sub

Private Sub grd_UnknownEvent_C '499ED0
  loc_00499ED0: push ebp
  loc_00499ED1: mov ebp, esp
  loc_00499ED3: sub esp, 00000018h
  loc_00499ED6: push 0040C696h ; __vbaExceptHandler
  loc_00499EDB: mov eax, fs:[00000000h]
  loc_00499EE1: push eax
  loc_00499EE2: mov fs:[00000000h], esp
  loc_00499EE9: mov eax, 0000010Ch
  loc_00499EEE: call 0040C690h ; __vbaChkstk
  loc_00499EF3: push ebx
  loc_00499EF4: push esi
  loc_00499EF5: push edi
  loc_00499EF6: mov var_18, esp
  loc_00499EF9: mov var_14, 00404B88h
  loc_00499F00: mov eax, arg_8
  loc_00499F03: and eax, 00000001h
  loc_00499F06: mov var_10, eax
  loc_00499F09: mov ecx, arg_8
  loc_00499F0C: and ecx, FFFFFFFEh
  loc_00499F0F: mov arg_8, ecx
  loc_00499F12: mov var_C, 00000000h
  loc_00499F19: mov edx, arg_8
  loc_00499F1C: mov eax, [edx]
  loc_00499F1E: mov ecx, arg_8
  loc_00499F21: push ecx
  loc_00499F22: call [eax+00000004h]
  loc_00499F25: mov var_4, 00000001h
  loc_00499F2C: mov var_4, 00000002h
  loc_00499F33: push 00000001h
  loc_00499F35: call [004010F8h] ; __vbaOnError
  loc_00499F3B: mov var_4, 00000004h
  loc_00499F42: mov edx, arg_8
  loc_00499F45: mov ax, [edx+0000003Ah]
  loc_00499F49: sub ax, 0001h
  loc_00499F4D: jo 0049A3E2h
  loc_00499F53: mov ecx, arg_8
  loc_00499F56: mov [ecx+0000003Ah], ax
  loc_00499F5A: mov var_4, 00000006h
  loc_00499F61: mov edx, arg_8
  loc_00499F64: mov eax, [edx]
  loc_00499F66: mov ecx, arg_8
  loc_00499F69: push ecx
  loc_00499F6A: call [eax+00000308h]
  loc_00499F70: push eax
  loc_00499F71: lea edx, var_2C
  loc_00499F74: push edx
  loc_00499F75: call [004010FCh] ; __vbaObjSet
  loc_00499F7B: mov var_F8, eax
  loc_00499F81: mov eax, arg_8
  loc_00499F84: mov cx, [eax+0000003Ah]
  loc_00499F88: push ecx
  loc_00499F89: call [0040100Ch] ; __vbaStrI2
  loc_00499F8F: mov edx, eax
  loc_00499F91: lea ecx, var_24
  loc_00499F94: call [00401358h] ; __vbaStrMove
  loc_00499F9A: push eax
  loc_00499F9B: push 0041D2A8h ; " Rodada"
  loc_00499FA0: call [00401084h] ; __vbaStrCat
  loc_00499FA6: mov var_68, eax
  loc_00499FA9: mov var_70, 00000008h
  loc_00499FB0: mov var_C8, 00418F58h
  loc_00499FBA: mov var_D0, 00000008h
  loc_00499FC4: lea edx, var_D0
  loc_00499FCA: lea ecx, var_50
  loc_00499FCD: call [0040130Ch] ; __vbaVarDup
  loc_00499FD3: mov var_B8, 0041893Ch ; "s"
  loc_00499FDD: mov var_C0, 00000008h
  loc_00499FE7: lea edx, var_C0
  loc_00499FED: lea ecx, var_40
  loc_00499FF0: call [0040130Ch] ; __vbaVarDup
  loc_00499FF6: mov edx, arg_8
  loc_00499FF9: xor eax, eax
  loc_00499FFB: cmp [edx+0000003Ah], 0001h
  loc_0049A000: setg al
  loc_0049A003: neg eax
  loc_0049A005: mov var_A8, ax
  loc_0049A00C: mov var_B0, 0000000Bh
  loc_0049A016: lea ecx, var_50
  loc_0049A019: push ecx
  loc_0049A01A: lea edx, var_40
  loc_0049A01D: push edx
  loc_0049A01E: lea eax, var_B0
  loc_0049A024: push eax
  loc_0049A025: lea ecx, var_60
  loc_0049A028: push ecx
  loc_0049A029: call [004012C0h] ; rtcImmediateIf
  loc_0049A02F: mov var_E8, 00418F58h
  loc_0049A039: mov var_F0, 00000008h
  loc_0049A043: lea edx, var_F0
  loc_0049A049: lea ecx, var_90
  loc_0049A04F: call [0040130Ch] ; __vbaVarDup
  loc_0049A055: mov edx, arg_8
  loc_0049A058: xor eax, eax
  loc_0049A05A: cmp [edx+0000003Ah], 0000h
  loc_0049A05F: setz al
  loc_0049A062: neg eax
  loc_0049A064: mov var_D8, ax
  loc_0049A06B: mov var_E0, 0000000Bh
  loc_0049A075: lea ecx, var_70
  loc_0049A078: push ecx
  loc_0049A079: lea edx, var_60
  loc_0049A07C: push edx
  loc_0049A07D: lea eax, var_80
  loc_0049A080: push eax
  loc_0049A081: call [0040126Ch] ; __vbaVarCat
  loc_0049A087: push eax
  loc_0049A088: lea ecx, var_90
  loc_0049A08E: push ecx
  loc_0049A08F: lea edx, var_E0
  loc_0049A095: push edx
  loc_0049A096: lea eax, var_A0
  loc_0049A09C: push eax
  loc_0049A09D: call [004012C0h] ; rtcImmediateIf
  loc_0049A0A3: lea ecx, var_A0
  loc_0049A0A9: push ecx
  loc_0049A0AA: lea edx, var_28
  loc_0049A0AD: push edx
  loc_0049A0AE: call [00401268h] ; __vbaStrVarVal
  loc_0049A0B4: push eax
  loc_0049A0B5: mov eax, var_F8
  loc_0049A0BB: mov ecx, [eax]
  loc_0049A0BD: mov edx, var_F8
  loc_0049A0C3: push edx
  loc_0049A0C4: call [ecx+00000054h]
  loc_0049A0C7: fnclex
  loc_0049A0C9: mov var_FC, eax
  loc_0049A0CF: cmp var_FC, 00000000h
  loc_0049A0D6: jge 0049A0FBh
  loc_0049A0D8: push 00000054h
  loc_0049A0DA: push 00419F6Ch
  loc_0049A0DF: mov eax, var_F8
  loc_0049A0E5: push eax
  loc_0049A0E6: mov ecx, var_FC
  loc_0049A0EC: push ecx
  loc_0049A0ED: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049A0F3: mov var_120, eax
  loc_0049A0F9: jmp 0049A105h
  loc_0049A0FB: mov var_120, 00000000h
  loc_0049A105: lea edx, var_28
  loc_0049A108: push edx
  loc_0049A109: lea eax, var_24
  loc_0049A10C: push eax
  loc_0049A10D: push 00000002h
  loc_0049A10F: call [004012C8h] ; __vbaFreeStrList
  loc_0049A115: add esp, 0000000Ch
  loc_0049A118: lea ecx, var_2C
  loc_0049A11B: call [004013ACh] ; __vbaFreeObj
  loc_0049A121: lea ecx, var_A0
  loc_0049A127: push ecx
  loc_0049A128: lea edx, var_80
  loc_0049A12B: push edx
  loc_0049A12C: lea eax, var_90
  loc_0049A132: push eax
  loc_0049A133: lea ecx, var_E0
  loc_0049A139: push ecx
  loc_0049A13A: lea edx, var_60
  loc_0049A13D: push edx
  loc_0049A13E: lea eax, var_70
  loc_0049A141: push eax
  loc_0049A142: lea ecx, var_50
  loc_0049A145: push ecx
  loc_0049A146: lea edx, var_40
  loc_0049A149: push edx
  loc_0049A14A: lea eax, var_B0
  loc_0049A150: push eax
  loc_0049A151: push 00000009h
  loc_0049A153: call [0040104Ch] ; __vbaFreeVarList
  loc_0049A159: add esp, 00000028h
  loc_0049A15C: jmp 0049A35Eh
  loc_0049A161: mov var_4, 00000009h
  loc_0049A168: mov edx, 0041D684h ; "grd_AfterDelete"
  loc_0049A16D: lea ecx, var_28
  loc_0049A170: call [004012B8h] ; __vbaStrCopy
  loc_0049A176: mov edx, 00418510h ; "frmProgramacao"
  loc_0049A17B: lea ecx, var_24
  loc_0049A17E: call [004012B8h] ; __vbaStrCopy
  loc_0049A184: lea ecx, var_28
  loc_0049A187: push ecx
  loc_0049A188: lea edx, var_24
  loc_0049A18B: push edx
  loc_0049A18C: call 004D89D0h
  loc_0049A191: mov var_108, eax
  loc_0049A197: lea eax, var_28
  loc_0049A19A: push eax
  loc_0049A19B: lea ecx, var_24
  loc_0049A19E: push ecx
  loc_0049A19F: push 00000002h
  loc_0049A1A1: call [004012C8h] ; __vbaFreeStrList
  loc_0049A1A7: add esp, 0000000Ch
  loc_0049A1AA: mov edx, var_108
  loc_0049A1B0: mov var_124, edx
  loc_0049A1B6: cmp var_124, 00000003h
  loc_0049A1BD: jz 0049A1E3h
  loc_0049A1BF: cmp var_124, 00000004h
  loc_0049A1C6: jz 0049A33Eh
  loc_0049A1CC: cmp var_124, 00000005h
  loc_0049A1D3: jz 0049A34Fh
  loc_0049A1D9: jmp 0049A35Eh
  loc_0049A1DE: jmp 0049A35Eh
  loc_0049A1E3: mov var_4, 0000000Bh
  loc_0049A1EA: call [004012DCh] ; rtcErrObj
  loc_0049A1F0: push eax
  loc_0049A1F1: lea eax, var_30
  loc_0049A1F4: push eax
  loc_0049A1F5: call [004010FCh] ; __vbaObjSet
  loc_0049A1FB: mov var_100, eax
  loc_0049A201: mov var_68, 80020004h
  loc_0049A208: mov var_70, 0000000Ah
  loc_0049A20F: mov var_58, 80020004h
  loc_0049A216: mov var_60, 0000000Ah
  loc_0049A21D: mov var_48, 80020004h
  loc_0049A224: mov var_50, 0000000Ah
  loc_0049A22B: mov var_38, 80020004h
  loc_0049A232: mov var_40, 0000000Ah
  loc_0049A239: call [004012DCh] ; rtcErrObj
  loc_0049A23F: push eax
  loc_0049A240: lea ecx, var_2C
  loc_0049A243: push ecx
  loc_0049A244: call [004010FCh] ; __vbaObjSet
  loc_0049A24A: mov var_F8, eax
  loc_0049A250: lea edx, var_F4
  loc_0049A256: push edx
  loc_0049A257: mov eax, var_F8
  loc_0049A25D: mov ecx, [eax]
  loc_0049A25F: mov edx, var_F8
  loc_0049A265: push edx
  loc_0049A266: call [ecx+0000001Ch]
  loc_0049A269: fnclex
  loc_0049A26B: mov var_FC, eax
  loc_0049A271: cmp var_FC, 00000000h
  loc_0049A278: jge 0049A29Dh
  loc_0049A27A: push 0000001Ch
  loc_0049A27C: push 004188D4h
  loc_0049A281: mov eax, var_F8
  loc_0049A287: push eax
  loc_0049A288: mov ecx, var_FC
  loc_0049A28E: push ecx
  loc_0049A28F: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049A295: mov var_128, eax
  loc_0049A29B: jmp 0049A2A7h
  loc_0049A29D: mov var_128, 00000000h
  loc_0049A2A7: lea edx, var_70
  loc_0049A2AA: push edx
  loc_0049A2AB: lea eax, var_60
  loc_0049A2AE: push eax
  loc_0049A2AF: lea ecx, var_50
  loc_0049A2B2: push ecx
  loc_0049A2B3: lea edx, var_40
  loc_0049A2B6: push edx
  loc_0049A2B7: mov eax, var_F4
  loc_0049A2BD: push eax
  loc_0049A2BE: mov ecx, var_100
  loc_0049A2C4: mov edx, [ecx]
  loc_0049A2C6: mov eax, var_100
  loc_0049A2CC: push eax
  loc_0049A2CD: call [edx+00000044h]
  loc_0049A2D0: fnclex
  loc_0049A2D2: mov var_104, eax
  loc_0049A2D8: cmp var_104, 00000000h
  loc_0049A2DF: jge 0049A304h
  loc_0049A2E1: push 00000044h
  loc_0049A2E3: push 004188D4h
  loc_0049A2E8: mov ecx, var_100
  loc_0049A2EE: push ecx
  loc_0049A2EF: mov edx, var_104
  loc_0049A2F5: push edx
  loc_0049A2F6: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049A2FC: mov var_12C, eax
  loc_0049A302: jmp 0049A30Eh
  loc_0049A304: mov var_12C, 00000000h
  loc_0049A30E: lea eax, var_30
  loc_0049A311: push eax
  loc_0049A312: lea ecx, var_2C
  loc_0049A315: push ecx
  loc_0049A316: push 00000002h
  loc_0049A318: call [00401058h] ; __vbaFreeObjList
  loc_0049A31E: add esp, 0000000Ch
  loc_0049A321: lea edx, var_70
  loc_0049A324: push edx
  loc_0049A325: lea eax, var_60
  loc_0049A328: push eax
  loc_0049A329: lea ecx, var_50
  loc_0049A32C: push ecx
  loc_0049A32D: lea edx, var_40
  loc_0049A330: push edx
  loc_0049A331: push 00000004h
  loc_0049A333: call [0040104Ch] ; __vbaFreeVarList
  loc_0049A339: add esp, 00000014h
  loc_0049A33C: jmp 0049A35Eh
  loc_0049A33E: mov var_4, 0000000Dh
  loc_0049A345: push FFFFFFFEh
  loc_0049A347: call [0040107Ch] ; __vbaResume
  loc_0049A34D: jmp 0049A35Eh
  loc_0049A34F: mov var_4, 0000000Fh
  loc_0049A356: push FFFFFFFFh
  loc_0049A358: call [0040107Ch] ; __vbaResume
  loc_0049A35E: call [004010E0h] ; __vbaExitProc
  loc_0049A364: push 0049A3C0h
  loc_0049A369: jmp 0049A3BFh
  loc_0049A36B: lea eax, var_28
  loc_0049A36E: push eax
  loc_0049A36F: lea ecx, var_24
  loc_0049A372: push ecx
  loc_0049A373: push 00000002h
  loc_0049A375: call [004012C8h] ; __vbaFreeStrList
  loc_0049A37B: add esp, 0000000Ch
  loc_0049A37E: lea edx, var_30
  loc_0049A381: push edx
  loc_0049A382: lea eax, var_2C
  loc_0049A385: push eax
  loc_0049A386: push 00000002h
  loc_0049A388: call [00401058h] ; __vbaFreeObjList
  loc_0049A38E: add esp, 0000000Ch
  loc_0049A391: lea ecx, var_A0
  loc_0049A397: push ecx
  loc_0049A398: lea edx, var_90
  loc_0049A39E: push edx
  loc_0049A39F: lea eax, var_80
  loc_0049A3A2: push eax
  loc_0049A3A3: lea ecx, var_70
  loc_0049A3A6: push ecx
  loc_0049A3A7: lea edx, var_60
  loc_0049A3AA: push edx
  loc_0049A3AB: lea eax, var_50
  loc_0049A3AE: push eax
  loc_0049A3AF: lea ecx, var_40
  loc_0049A3B2: push ecx
  loc_0049A3B3: push 00000007h
  loc_0049A3B5: call [0040104Ch] ; __vbaFreeVarList
  loc_0049A3BB: add esp, 00000020h
  loc_0049A3BE: ret
  loc_0049A3BF: ret
  loc_0049A3C0: mov edx, arg_8
  loc_0049A3C3: mov eax, [edx]
  loc_0049A3C5: mov ecx, arg_8
  loc_0049A3C8: push ecx
  loc_0049A3C9: call [eax+00000008h]
  loc_0049A3CC: mov eax, var_10
  loc_0049A3CF: mov ecx, var_20
  loc_0049A3D2: mov fs:[00000000h], ecx
  loc_0049A3D9: pop edi
  loc_0049A3DA: pop esi
  loc_0049A3DB: pop ebx
  loc_0049A3DC: mov esp, ebp
  loc_0049A3DE: pop ebp
  loc_0049A3DF: retn 0004h
End Sub

Private Sub grd_UnknownEvent_14 '49A3F0
  loc_0049A3F0: push ebp
  loc_0049A3F1: mov ebp, esp
  loc_0049A3F3: sub esp, 00000018h
  loc_0049A3F6: push 0040C696h ; __vbaExceptHandler
  loc_0049A3FB: mov eax, fs:[00000000h]
  loc_0049A401: push eax
  loc_0049A402: mov fs:[00000000h], esp
  loc_0049A409: mov eax, 000000D0h
  loc_0049A40E: call 0040C690h ; __vbaChkstk
  loc_0049A413: push ebx
  loc_0049A414: push esi
  loc_0049A415: push edi
  loc_0049A416: mov var_18, esp
  loc_0049A419: mov var_14, 00404C30h
  loc_0049A420: mov eax, arg_8
  loc_0049A423: and eax, 00000001h
  loc_0049A426: mov var_10, eax
  loc_0049A429: mov ecx, arg_8
  loc_0049A42C: and ecx, FFFFFFFEh
  loc_0049A42F: mov arg_8, ecx
  loc_0049A432: mov var_C, 00000000h
  loc_0049A439: mov edx, arg_8
  loc_0049A43C: mov eax, [edx]
  loc_0049A43E: mov ecx, arg_8
  loc_0049A441: push ecx
  loc_0049A442: call [eax+00000004h]
  loc_0049A445: mov var_4, 00000001h
  loc_0049A44C: mov var_4, 00000002h
  loc_0049A453: push 00000001h
  loc_0049A455: call [004010F8h] ; __vbaOnError
  loc_0049A45B: mov var_4, 00000004h
  loc_0049A462: mov dx, arg_C
  loc_0049A466: mov var_7C, dx
  loc_0049A46A: mov var_84, 00000002h
  loc_0049A474: push 00000000h
  loc_0049A476: push 00000008h
  loc_0049A478: push 0041C588h
  loc_0049A47D: mov eax, 00000010h
  loc_0049A482: call 0040C690h ; __vbaChkstk
  loc_0049A487: mov eax, esp
  loc_0049A489: mov ecx, var_84
  loc_0049A48F: mov [eax], ecx
  loc_0049A491: mov edx, var_80
  loc_0049A494: mov [eax+00000004h], edx
  loc_0049A497: mov ecx, var_7C
  loc_0049A49A: mov [eax+00000008h], ecx
  loc_0049A49D: mov edx, var_78
  loc_0049A4A0: mov [eax+0000000Ch], edx
  loc_0049A4A3: push 00000001h
  loc_0049A4A5: push 00000000h
  loc_0049A4A7: push 0041C6D8h
  loc_0049A4AC: push 00000000h
  loc_0049A4AE: push 00000008h
  loc_0049A4B0: mov eax, arg_8
  loc_0049A4B3: mov ecx, [eax]
  loc_0049A4B5: mov edx, arg_8
  loc_0049A4B8: push edx
  loc_0049A4B9: call [ecx+0000038Ch]
  loc_0049A4BF: push eax
  loc_0049A4C0: lea eax, var_2C
  loc_0049A4C3: push eax
  loc_0049A4C4: call [004010FCh] ; __vbaObjSet
  loc_0049A4CA: push eax
  loc_0049A4CB: lea ecx, var_44
  loc_0049A4CE: push ecx
  loc_0049A4CF: call [004011D4h] ; __vbaLateIdCallLd
  loc_0049A4D5: add esp, 00000010h
  loc_0049A4D8: push eax
  loc_0049A4D9: call [004011C4h] ; __vbaCastObjVar
  loc_0049A4DF: push eax
  loc_0049A4E0: lea edx, var_30
  loc_0049A4E3: push edx
  loc_0049A4E4: call [004010FCh] ; __vbaObjSet
  loc_0049A4EA: push eax
  loc_0049A4EB: lea eax, var_54
  loc_0049A4EE: push eax
  loc_0049A4EF: call [004011D4h] ; __vbaLateIdCallLd
  loc_0049A4F5: add esp, 00000020h
  loc_0049A4F8: push eax
  loc_0049A4F9: call [004011C4h] ; __vbaCastObjVar
  loc_0049A4FF: push eax
  loc_0049A500: lea ecx, var_34
  loc_0049A503: push ecx
  loc_0049A504: call [004010FCh] ; __vbaObjSet
  loc_0049A50A: push eax
  loc_0049A50B: lea edx, var_64
  loc_0049A50E: push edx
  loc_0049A50F: call [004011D4h] ; __vbaLateIdCallLd
  loc_0049A515: add esp, 00000010h
  loc_0049A518: push eax
  loc_0049A519: call [00401040h] ; __vbaStrVarMove
  loc_0049A51F: mov edx, eax
  loc_0049A521: lea ecx, var_24
  loc_0049A524: call [00401358h] ; __vbaStrMove
  loc_0049A52A: push eax
  loc_0049A52B: mov eax, arg_8
  loc_0049A52E: mov ecx, [eax+00000034h]
  loc_0049A531: mov edx, arg_8
  loc_0049A534: mov eax, [edx+00000034h]
  loc_0049A537: mov edx, [eax]
  loc_0049A539: push ecx
  loc_0049A53A: call [edx+000000D4h]
  loc_0049A540: fnclex
  loc_0049A542: mov var_BC, eax
  loc_0049A548: cmp var_BC, 00000000h
  loc_0049A54F: jge 0049A577h
  loc_0049A551: push 000000D4h
  loc_0049A556: push 00419CCCh
  loc_0049A55B: mov eax, arg_8
  loc_0049A55E: mov ecx, [eax+00000034h]
  loc_0049A561: push ecx
  loc_0049A562: mov edx, var_BC
  loc_0049A568: push edx
  loc_0049A569: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049A56F: mov var_E4, eax
  loc_0049A575: jmp 0049A581h
  loc_0049A577: mov var_E4, 00000000h
  loc_0049A581: lea ecx, var_24
  loc_0049A584: call [004013A8h] ; __vbaFreeStr
  loc_0049A58A: lea eax, var_34
  loc_0049A58D: push eax
  loc_0049A58E: lea ecx, var_30
  loc_0049A591: push ecx
  loc_0049A592: lea edx, var_2C
  loc_0049A595: push edx
  loc_0049A596: push 00000003h
  loc_0049A598: call [00401058h] ; __vbaFreeObjList
  loc_0049A59E: add esp, 00000010h
  loc_0049A5A1: lea eax, var_64
  loc_0049A5A4: push eax
  loc_0049A5A5: lea ecx, var_54
  loc_0049A5A8: push ecx
  loc_0049A5A9: lea edx, var_44
  loc_0049A5AC: push edx
  loc_0049A5AD: push 00000003h
  loc_0049A5AF: call [0040104Ch] ; __vbaFreeVarList
  loc_0049A5B5: add esp, 00000010h
  loc_0049A5B8: jmp 0049A7BAh
  loc_0049A5BD: mov var_4, 00000007h
  loc_0049A5C4: mov edx, 0041D6A8h ; "grd_HeadClick"
  loc_0049A5C9: lea ecx, var_28
  loc_0049A5CC: call [004012B8h] ; __vbaStrCopy
  loc_0049A5D2: mov edx, 00418510h ; "frmProgramacao"
  loc_0049A5D7: lea ecx, var_24
  loc_0049A5DA: call [004012B8h] ; __vbaStrCopy
  loc_0049A5E0: lea eax, var_28
  loc_0049A5E3: push eax
  loc_0049A5E4: lea ecx, var_24
  loc_0049A5E7: push ecx
  loc_0049A5E8: call 004D89D0h
  loc_0049A5ED: mov var_CC, eax
  loc_0049A5F3: lea edx, var_28
  loc_0049A5F6: push edx
  loc_0049A5F7: lea eax, var_24
  loc_0049A5FA: push eax
  loc_0049A5FB: push 00000002h
  loc_0049A5FD: call [004012C8h] ; __vbaFreeStrList
  loc_0049A603: add esp, 0000000Ch
  loc_0049A606: mov ecx, var_CC
  loc_0049A60C: mov var_E8, ecx
  loc_0049A612: cmp var_E8, 00000003h
  loc_0049A619: jz 0049A63Fh
  loc_0049A61B: cmp var_E8, 00000004h
  loc_0049A622: jz 0049A79Ah
  loc_0049A628: cmp var_E8, 00000005h
  loc_0049A62F: jz 0049A7ABh
  loc_0049A635: jmp 0049A7BAh
  loc_0049A63A: jmp 0049A7BAh
  loc_0049A63F: mov var_4, 00000009h
  loc_0049A646: call [004012DCh] ; rtcErrObj
  loc_0049A64C: push eax
  loc_0049A64D: lea edx, var_30
  loc_0049A650: push edx
  loc_0049A651: call [004010FCh] ; __vbaObjSet
  loc_0049A657: mov var_C4, eax
  loc_0049A65D: mov var_6C, 80020004h
  loc_0049A664: mov var_74, 0000000Ah
  loc_0049A66B: mov var_5C, 80020004h
  loc_0049A672: mov var_64, 0000000Ah
  loc_0049A679: mov var_4C, 80020004h
  loc_0049A680: mov var_54, 0000000Ah
  loc_0049A687: mov var_3C, 80020004h
  loc_0049A68E: mov var_44, 0000000Ah
  loc_0049A695: call [004012DCh] ; rtcErrObj
  loc_0049A69B: push eax
  loc_0049A69C: lea eax, var_2C
  loc_0049A69F: push eax
  loc_0049A6A0: call [004010FCh] ; __vbaObjSet
  loc_0049A6A6: mov var_BC, eax
  loc_0049A6AC: lea ecx, var_B8
  loc_0049A6B2: push ecx
  loc_0049A6B3: mov edx, var_BC
  loc_0049A6B9: mov eax, [edx]
  loc_0049A6BB: mov ecx, var_BC
  loc_0049A6C1: push ecx
  loc_0049A6C2: call [eax+0000001Ch]
  loc_0049A6C5: fnclex
  loc_0049A6C7: mov var_C0, eax
  loc_0049A6CD: cmp var_C0, 00000000h
  loc_0049A6D4: jge 0049A6F9h
  loc_0049A6D6: push 0000001Ch
  loc_0049A6D8: push 004188D4h
  loc_0049A6DD: mov edx, var_BC
  loc_0049A6E3: push edx
  loc_0049A6E4: mov eax, var_C0
  loc_0049A6EA: push eax
  loc_0049A6EB: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049A6F1: mov var_EC, eax
  loc_0049A6F7: jmp 0049A703h
  loc_0049A6F9: mov var_EC, 00000000h
  loc_0049A703: lea ecx, var_74
  loc_0049A706: push ecx
  loc_0049A707: lea edx, var_64
  loc_0049A70A: push edx
  loc_0049A70B: lea eax, var_54
  loc_0049A70E: push eax
  loc_0049A70F: lea ecx, var_44
  loc_0049A712: push ecx
  loc_0049A713: mov edx, var_B8
  loc_0049A719: push edx
  loc_0049A71A: mov eax, var_C4
  loc_0049A720: mov ecx, [eax]
  loc_0049A722: mov edx, var_C4
  loc_0049A728: push edx
  loc_0049A729: call [ecx+00000044h]
  loc_0049A72C: fnclex
  loc_0049A72E: mov var_C8, eax
  loc_0049A734: cmp var_C8, 00000000h
  loc_0049A73B: jge 0049A760h
  loc_0049A73D: push 00000044h
  loc_0049A73F: push 004188D4h
  loc_0049A744: mov eax, var_C4
  loc_0049A74A: push eax
  loc_0049A74B: mov ecx, var_C8
  loc_0049A751: push ecx
  loc_0049A752: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049A758: mov var_F0, eax
  loc_0049A75E: jmp 0049A76Ah
  loc_0049A760: mov var_F0, 00000000h
  loc_0049A76A: lea edx, var_30
  loc_0049A76D: push edx
  loc_0049A76E: lea eax, var_2C
  loc_0049A771: push eax
  loc_0049A772: push 00000002h
  loc_0049A774: call [00401058h] ; __vbaFreeObjList
  loc_0049A77A: add esp, 0000000Ch
  loc_0049A77D: lea ecx, var_74
  loc_0049A780: push ecx
  loc_0049A781: lea edx, var_64
  loc_0049A784: push edx
  loc_0049A785: lea eax, var_54
  loc_0049A788: push eax
  loc_0049A789: lea ecx, var_44
  loc_0049A78C: push ecx
  loc_0049A78D: push 00000004h
  loc_0049A78F: call [0040104Ch] ; __vbaFreeVarList
  loc_0049A795: add esp, 00000014h
  loc_0049A798: jmp 0049A7BAh
  loc_0049A79A: mov var_4, 0000000Bh
  loc_0049A7A1: push FFFFFFFEh
  loc_0049A7A3: call [0040107Ch] ; __vbaResume
  loc_0049A7A9: jmp 0049A7BAh
  loc_0049A7AB: mov var_4, 0000000Dh
  loc_0049A7B2: push FFFFFFFFh
  loc_0049A7B4: call [0040107Ch] ; __vbaResume
  loc_0049A7BA: call [004010E0h] ; __vbaExitProc
  loc_0049A7C0: push 0049A80Eh
  loc_0049A7C5: jmp 0049A80Dh
  loc_0049A7C7: lea edx, var_28
  loc_0049A7CA: push edx
  loc_0049A7CB: lea eax, var_24
  loc_0049A7CE: push eax
  loc_0049A7CF: push 00000002h
  loc_0049A7D1: call [004012C8h] ; __vbaFreeStrList
  loc_0049A7D7: add esp, 0000000Ch
  loc_0049A7DA: lea ecx, var_34
  loc_0049A7DD: push ecx
  loc_0049A7DE: lea edx, var_30
  loc_0049A7E1: push edx
  loc_0049A7E2: lea eax, var_2C
  loc_0049A7E5: push eax
  loc_0049A7E6: push 00000003h
  loc_0049A7E8: call [00401058h] ; __vbaFreeObjList
  loc_0049A7EE: add esp, 00000010h
  loc_0049A7F1: lea ecx, var_74
  loc_0049A7F4: push ecx
  loc_0049A7F5: lea edx, var_64
  loc_0049A7F8: push edx
  loc_0049A7F9: lea eax, var_54
  loc_0049A7FC: push eax
  loc_0049A7FD: lea ecx, var_44
  loc_0049A800: push ecx
  loc_0049A801: push 00000004h
  loc_0049A803: call [0040104Ch] ; __vbaFreeVarList
  loc_0049A809: add esp, 00000014h
  loc_0049A80C: ret
  loc_0049A80D: ret
  loc_0049A80E: mov edx, arg_8
  loc_0049A811: mov eax, [edx]
  loc_0049A813: mov ecx, arg_8
  loc_0049A816: push ecx
  loc_0049A817: call [eax+00000008h]
  loc_0049A81A: mov eax, var_10
  loc_0049A81D: mov ecx, var_20
  loc_0049A820: mov fs:[00000000h], ecx
  loc_0049A827: pop edi
  loc_0049A828: pop esi
  loc_0049A829: pop ebx
  loc_0049A82A: mov esp, ebp
  loc_0049A82C: pop ebp
  loc_0049A82D: retn 0008h
End Sub

Private Sub txtVl_Cartela_UnknownEvent_11 '49B170
  loc_0049B170: push ebp
  loc_0049B171: mov ebp, esp
  loc_0049B173: sub esp, 00000018h
  loc_0049B176: push 0040C696h ; __vbaExceptHandler
  loc_0049B17B: mov eax, fs:[00000000h]
  loc_0049B181: push eax
  loc_0049B182: mov fs:[00000000h], esp
  loc_0049B189: mov eax, 000000C8h
  loc_0049B18E: call 0040C690h ; __vbaChkstk
  loc_0049B193: push ebx
  loc_0049B194: push esi
  loc_0049B195: push edi
  loc_0049B196: mov var_18, esp
  loc_0049B199: mov var_14, 00404EB0h
  loc_0049B1A0: mov eax, arg_8
  loc_0049B1A3: and eax, 00000001h
  loc_0049B1A6: mov var_10, eax
  loc_0049B1A9: mov ecx, arg_8
  loc_0049B1AC: and ecx, FFFFFFFEh
  loc_0049B1AF: mov arg_8, ecx
  loc_0049B1B2: mov var_C, 00000000h
  loc_0049B1B9: mov edx, arg_8
  loc_0049B1BC: mov eax, [edx]
  loc_0049B1BE: mov ecx, arg_8
  loc_0049B1C1: push ecx
  loc_0049B1C2: call [eax+00000004h]
  loc_0049B1C5: mov var_4, 00000001h
  loc_0049B1CC: mov var_4, 00000002h
  loc_0049B1D3: push 00000001h
  loc_0049B1D5: call [004010F8h] ; __vbaOnError
  loc_0049B1DB: mov var_4, 00000004h
  loc_0049B1E2: push 004193D0h ; "."
  loc_0049B1E7: call [0040105Ch] ; rtcAnsiValueBstr
  loc_0049B1ED: mov edx, arg_C
  loc_0049B1F0: cmp [edx], ax
  loc_0049B1F3: jnz 0049B20Dh
  loc_0049B1F5: mov var_4, 00000006h
  loc_0049B1FC: push 004193C8h
  loc_0049B201: call [0040105Ch] ; rtcAnsiValueBstr
  loc_0049B207: mov ecx, arg_C
  loc_0049B20A: mov [ecx], ax
  loc_0049B20D: jmp 0049B40Fh
  loc_0049B212: mov var_4, 0000000Bh
  loc_0049B219: mov edx, 00419FE8h ; "txtVl_Cartela_KeyPress"
  loc_0049B21E: lea ecx, var_28
  loc_0049B221: call [004012B8h] ; __vbaStrCopy
  loc_0049B227: mov edx, 00418510h ; "frmProgramacao"
  loc_0049B22C: lea ecx, var_24
  loc_0049B22F: call [004012B8h] ; __vbaStrCopy
  loc_0049B235: lea edx, var_28
  loc_0049B238: push edx
  loc_0049B239: lea eax, var_24
  loc_0049B23C: push eax
  loc_0049B23D: call 004D89D0h
  loc_0049B242: mov var_C8, eax
  loc_0049B248: lea ecx, var_28
  loc_0049B24B: push ecx
  loc_0049B24C: lea edx, var_24
  loc_0049B24F: push edx
  loc_0049B250: push 00000002h
  loc_0049B252: call [004012C8h] ; __vbaFreeStrList
  loc_0049B258: add esp, 0000000Ch
  loc_0049B25B: mov eax, var_C8
  loc_0049B261: mov var_E0, eax
  loc_0049B267: cmp var_E0, 00000003h
  loc_0049B26E: jz 0049B294h
  loc_0049B270: cmp var_E0, 00000004h
  loc_0049B277: jz 0049B3EFh
  loc_0049B27D: cmp var_E0, 00000005h
  loc_0049B284: jz 0049B400h
  loc_0049B28A: jmp 0049B40Fh
  loc_0049B28F: jmp 0049B40Fh
  loc_0049B294: mov var_4, 0000000Dh
  loc_0049B29B: call [004012DCh] ; rtcErrObj
  loc_0049B2A1: push eax
  loc_0049B2A2: lea ecx, var_30
  loc_0049B2A5: push ecx
  loc_0049B2A6: call [004010FCh] ; __vbaObjSet
  loc_0049B2AC: mov var_C0, eax
  loc_0049B2B2: mov var_68, 80020004h
  loc_0049B2B9: mov var_70, 0000000Ah
  loc_0049B2C0: mov var_58, 80020004h
  loc_0049B2C7: mov var_60, 0000000Ah
  loc_0049B2CE: mov var_48, 80020004h
  loc_0049B2D5: mov var_50, 0000000Ah
  loc_0049B2DC: mov var_38, 80020004h
  loc_0049B2E3: mov var_40, 0000000Ah
  loc_0049B2EA: call [004012DCh] ; rtcErrObj
  loc_0049B2F0: push eax
  loc_0049B2F1: lea edx, var_2C
  loc_0049B2F4: push edx
  loc_0049B2F5: call [004010FCh] ; __vbaObjSet
  loc_0049B2FB: mov var_B8, eax
  loc_0049B301: lea eax, var_B4
  loc_0049B307: push eax
  loc_0049B308: mov ecx, var_B8
  loc_0049B30E: mov edx, [ecx]
  loc_0049B310: mov eax, var_B8
  loc_0049B316: push eax
  loc_0049B317: call [edx+0000001Ch]
  loc_0049B31A: fnclex
  loc_0049B31C: mov var_BC, eax
  loc_0049B322: cmp var_BC, 00000000h
  loc_0049B329: jge 0049B34Eh
  loc_0049B32B: push 0000001Ch
  loc_0049B32D: push 004188D4h
  loc_0049B332: mov ecx, var_B8
  loc_0049B338: push ecx
  loc_0049B339: mov edx, var_BC
  loc_0049B33F: push edx
  loc_0049B340: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049B346: mov var_E4, eax
  loc_0049B34C: jmp 0049B358h
  loc_0049B34E: mov var_E4, 00000000h
  loc_0049B358: lea eax, var_70
  loc_0049B35B: push eax
  loc_0049B35C: lea ecx, var_60
  loc_0049B35F: push ecx
  loc_0049B360: lea edx, var_50
  loc_0049B363: push edx
  loc_0049B364: lea eax, var_40
  loc_0049B367: push eax
  loc_0049B368: mov ecx, var_B4
  loc_0049B36E: push ecx
  loc_0049B36F: mov edx, var_C0
  loc_0049B375: mov eax, [edx]
  loc_0049B377: mov ecx, var_C0
  loc_0049B37D: push ecx
  loc_0049B37E: call [eax+00000044h]
  loc_0049B381: fnclex
  loc_0049B383: mov var_C4, eax
  loc_0049B389: cmp var_C4, 00000000h
  loc_0049B390: jge 0049B3B5h
  loc_0049B392: push 00000044h
  loc_0049B394: push 004188D4h
  loc_0049B399: mov edx, var_C0
  loc_0049B39F: push edx
  loc_0049B3A0: mov eax, var_C4
  loc_0049B3A6: push eax
  loc_0049B3A7: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049B3AD: mov var_E8, eax
  loc_0049B3B3: jmp 0049B3BFh
  loc_0049B3B5: mov var_E8, 00000000h
  loc_0049B3BF: lea ecx, var_30
  loc_0049B3C2: push ecx
  loc_0049B3C3: lea edx, var_2C
  loc_0049B3C6: push edx
  loc_0049B3C7: push 00000002h
  loc_0049B3C9: call [00401058h] ; __vbaFreeObjList
  loc_0049B3CF: add esp, 0000000Ch
  loc_0049B3D2: lea eax, var_70
  loc_0049B3D5: push eax
  loc_0049B3D6: lea ecx, var_60
  loc_0049B3D9: push ecx
  loc_0049B3DA: lea edx, var_50
  loc_0049B3DD: push edx
  loc_0049B3DE: lea eax, var_40
  loc_0049B3E1: push eax
  loc_0049B3E2: push 00000004h
  loc_0049B3E4: call [0040104Ch] ; __vbaFreeVarList
  loc_0049B3EA: add esp, 00000014h
  loc_0049B3ED: jmp 0049B40Fh
  loc_0049B3EF: mov var_4, 0000000Fh
  loc_0049B3F6: push FFFFFFFEh
  loc_0049B3F8: call [0040107Ch] ; __vbaResume
  loc_0049B3FE: jmp 0049B40Fh
  loc_0049B400: mov var_4, 00000011h
  loc_0049B407: push FFFFFFFFh
  loc_0049B409: call [0040107Ch] ; __vbaResume
  loc_0049B40F: call [004010E0h] ; __vbaExitProc
  loc_0049B415: push 0049B45Fh
  loc_0049B41A: jmp 0049B45Eh
  loc_0049B41C: lea ecx, var_28
  loc_0049B41F: push ecx
  loc_0049B420: lea edx, var_24
  loc_0049B423: push edx
  loc_0049B424: push 00000002h
  loc_0049B426: call [004012C8h] ; __vbaFreeStrList
  loc_0049B42C: add esp, 0000000Ch
  loc_0049B42F: lea eax, var_30
  loc_0049B432: push eax
  loc_0049B433: lea ecx, var_2C
  loc_0049B436: push ecx
  loc_0049B437: push 00000002h
  loc_0049B439: call [00401058h] ; __vbaFreeObjList
  loc_0049B43F: add esp, 0000000Ch
  loc_0049B442: lea edx, var_70
  loc_0049B445: push edx
  loc_0049B446: lea eax, var_60
  loc_0049B449: push eax
  loc_0049B44A: lea ecx, var_50
  loc_0049B44D: push ecx
  loc_0049B44E: lea edx, var_40
  loc_0049B451: push edx
  loc_0049B452: push 00000004h
  loc_0049B454: call [0040104Ch] ; __vbaFreeVarList
  loc_0049B45A: add esp, 00000014h
  loc_0049B45D: ret
  loc_0049B45E: ret
  loc_0049B45F: mov eax, arg_8
  loc_0049B462: mov ecx, [eax]
  loc_0049B464: mov edx, arg_8
  loc_0049B467: push edx
  loc_0049B468: call [ecx+00000008h]
  loc_0049B46B: mov eax, var_10
  loc_0049B46E: mov ecx, var_20
  loc_0049B471: mov fs:[00000000h], ecx
  loc_0049B478: pop edi
  loc_0049B479: pop esi
  loc_0049B47A: pop ebx
  loc_0049B47B: mov esp, ebp
  loc_0049B47D: pop ebp
  loc_0049B47E: retn 0008h
End Sub

Private Sub cmdVisualizar_UnknownEvent_9 '496850
  loc_00496850: push ebp
  loc_00496851: mov ebp, esp
  loc_00496853: sub esp, 00000018h
  loc_00496856: push 0040C696h ; __vbaExceptHandler
  loc_0049685B: mov eax, fs:[00000000h]
  loc_00496861: push eax
  loc_00496862: mov fs:[00000000h], esp
  loc_00496869: mov eax, 000001C8h
  loc_0049686E: call 0040C690h ; __vbaChkstk
  loc_00496873: push ebx
  loc_00496874: push esi
  loc_00496875: push edi
  loc_00496876: mov var_18, esp
  loc_00496879: mov var_14, 00404678h
  loc_00496880: mov eax, arg_8
  loc_00496883: and eax, 00000001h
  loc_00496886: mov var_10, eax
  loc_00496889: mov ecx, arg_8
  loc_0049688C: and ecx, FFFFFFFEh
  loc_0049688F: mov arg_8, ecx
  loc_00496892: mov var_C, 00000000h
  loc_00496899: mov edx, arg_8
  loc_0049689C: mov eax, [edx]
  loc_0049689E: mov ecx, arg_8
  loc_004968A1: push ecx
  loc_004968A2: call [eax+00000004h]
  loc_004968A5: mov var_4, 00000001h
  loc_004968AC: mov var_4, 00000002h
  loc_004968B3: push 00000001h
  loc_004968B5: call [004010F8h] ; __vbaOnError
  loc_004968BB: mov var_4, 00000004h
  loc_004968C2: mov edx, arg_8
  loc_004968C5: movsx eax, [edx+00000038h]
  loc_004968C9: test eax, eax
  loc_004968CB: jz 00497105h
  loc_004968D1: mov var_4, 00000006h
  loc_004968D8: push 00000000h
  loc_004968DA: push 00000000h
  loc_004968DC: mov ecx, arg_8
  loc_004968DF: mov edx, [ecx]
  loc_004968E1: mov eax, arg_8
  loc_004968E4: push eax
  loc_004968E5: call [edx+0000034Ch]
  loc_004968EB: push eax
  loc_004968EC: lea ecx, var_2C
  loc_004968EF: push ecx
  loc_004968F0: call [004010FCh] ; __vbaObjSet
  loc_004968F6: push eax
  loc_004968F7: lea edx, var_48
  loc_004968FA: push edx
  loc_004968FB: call [004011D4h] ; __vbaLateIdCallLd
  loc_00496901: add esp, 00000010h
  loc_00496904: mov var_140, 0041D33Ch ; "DD/MM/YYYY"
  loc_0049690E: mov var_148, 00000008h
  loc_00496918: lea edx, var_148
  loc_0049691E: lea ecx, var_58
  loc_00496921: call [0040130Ch] ; __vbaVarDup
  loc_00496927: push 00000001h
  loc_00496929: push 00000001h
  loc_0049692B: lea eax, var_58
  loc_0049692E: push eax
  loc_0049692F: lea ecx, var_48
  loc_00496932: push ecx
  loc_00496933: lea edx, var_68
  loc_00496936: push edx
  loc_00496937: call [00401094h] ; rtcVarFromFormatVar
  loc_0049693D: push 00000000h
  loc_0049693F: push 00000000h
  loc_00496941: mov eax, arg_8
  loc_00496944: mov ecx, [eax]
  loc_00496946: mov edx, arg_8
  loc_00496949: push edx
  loc_0049694A: call [ecx+00000354h]
  loc_00496950: push eax
  loc_00496951: lea eax, var_30
  loc_00496954: push eax
  loc_00496955: call [004010FCh] ; __vbaObjSet
  loc_0049695B: push eax
  loc_0049695C: lea ecx, var_88
  loc_00496962: push ecx
  loc_00496963: call [004011D4h] ; __vbaLateIdCallLd
  loc_00496969: add esp, 00000010h
  loc_0049696C: mov var_160, 0041D358h ; "HH:MM:SS"
  loc_00496976: mov var_168, 00000008h
  loc_00496980: lea edx, var_168
  loc_00496986: lea ecx, var_98
  loc_0049698C: call [0040130Ch] ; __vbaVarDup
  loc_00496992: push 00000001h
  loc_00496994: push 00000001h
  loc_00496996: lea edx, var_98
  loc_0049699C: push edx
  loc_0049699D: lea eax, var_88
  loc_004969A3: push eax
  loc_004969A4: lea ecx, var_A8
  loc_004969AA: push ecx
  loc_004969AB: call [00401094h] ; rtcVarFromFormatVar
  loc_004969B1: push 00000000h
  loc_004969B3: push 00000000h
  loc_004969B5: mov edx, arg_8
  loc_004969B8: mov eax, [edx]
  loc_004969BA: mov ecx, arg_8
  loc_004969BD: push ecx
  loc_004969BE: call [eax+00000398h]
  loc_004969C4: push eax
  loc_004969C5: lea edx, var_34
  loc_004969C8: push edx
  loc_004969C9: call [004010FCh] ; __vbaObjSet
  loc_004969CF: push eax
  loc_004969D0: lea eax, var_C8
  loc_004969D6: push eax
  loc_004969D7: call [004011D4h] ; __vbaLateIdCallLd
  loc_004969DD: add esp, 00000010h
  loc_004969E0: mov var_170, 0041D33Ch ; "DD/MM/YYYY"
  loc_004969EA: mov var_178, 00000008h
  loc_004969F4: lea edx, var_178
  loc_004969FA: lea ecx, var_D8
  loc_00496A00: call [0040130Ch] ; __vbaVarDup
  loc_00496A06: push 00000001h
  loc_00496A08: push 00000001h
  loc_00496A0A: lea ecx, var_D8
  loc_00496A10: push ecx
  loc_00496A11: lea edx, var_C8
  loc_00496A17: push edx
  loc_00496A18: lea eax, var_E8
  loc_00496A1E: push eax
  loc_00496A1F: call [00401094h] ; rtcVarFromFormatVar
  loc_00496A25: push 00000000h
  loc_00496A27: push 00000000h
  loc_00496A29: mov ecx, arg_8
  loc_00496A2C: mov edx, [ecx]
  loc_00496A2E: mov eax, arg_8
  loc_00496A31: push eax
  loc_00496A32: call [edx+00000358h]
  loc_00496A38: push eax
  loc_00496A39: lea ecx, var_38
  loc_00496A3C: push ecx
  loc_00496A3D: call [004010FCh] ; __vbaObjSet
  loc_00496A43: push eax
  loc_00496A44: lea edx, var_108
  loc_00496A4A: push edx
  loc_00496A4B: call [004011D4h] ; __vbaLateIdCallLd
  loc_00496A51: add esp, 00000010h
  loc_00496A54: mov var_190, 0041D358h ; "HH:MM:SS"
  loc_00496A5E: mov var_198, 00000008h
  loc_00496A68: lea edx, var_198
  loc_00496A6E: lea ecx, var_118
  loc_00496A74: call [0040130Ch] ; __vbaVarDup
  loc_00496A7A: push 00000001h
  loc_00496A7C: push 00000001h
  loc_00496A7E: lea eax, var_118
  loc_00496A84: push eax
  loc_00496A85: lea ecx, var_108
  loc_00496A8B: push ecx
  loc_00496A8C: lea edx, var_128
  loc_00496A92: push edx
  loc_00496A93: call [00401094h] ; rtcVarFromFormatVar
  loc_00496A99: mov var_180, 0041961Ch
  loc_00496AA3: mov var_188, 00000008h
  loc_00496AAD: lea eax, var_E8
  loc_00496AB3: push eax
  loc_00496AB4: lea ecx, var_188
  loc_00496ABA: push ecx
  loc_00496ABB: lea edx, var_F8
  loc_00496AC1: push edx
  loc_00496AC2: call [0040126Ch] ; __vbaVarCat
  loc_00496AC8: push eax
  loc_00496AC9: lea eax, var_128
  loc_00496ACF: push eax
  loc_00496AD0: lea ecx, var_138
  loc_00496AD6: push ecx
  loc_00496AD7: call [0040126Ch] ; __vbaVarCat
  loc_00496ADD: push eax
  loc_00496ADE: call [00401278h] ; __vbaDateVar
  loc_00496AE4: sub esp, 00000008h
  loc_00496AE7: fstp real8 ptr [esp]
  loc_00496AEA: call [0040119Ch] ; __vbaDateR8
  loc_00496AF0: fstp real8 ptr var_1B0
  loc_00496AF6: mov var_150, 0041961Ch
  loc_00496B00: mov var_158, 00000008h
  loc_00496B0A: lea edx, var_68
  loc_00496B0D: push edx
  loc_00496B0E: lea eax, var_158
  loc_00496B14: push eax
  loc_00496B15: lea ecx, var_78
  loc_00496B18: push ecx
  loc_00496B19: call [0040126Ch] ; __vbaVarCat
  loc_00496B1F: push eax
  loc_00496B20: lea edx, var_A8
  loc_00496B26: push edx
  loc_00496B27: lea eax, var_B8
  loc_00496B2D: push eax
  loc_00496B2E: call [0040126Ch] ; __vbaVarCat
  loc_00496B34: push eax
  loc_00496B35: call [00401278h] ; __vbaDateVar
  loc_00496B3B: sub esp, 00000008h
  loc_00496B3E: fstp real8 ptr [esp]
  loc_00496B41: call [0040119Ch] ; __vbaDateR8
  loc_00496B47: fstp real8 ptr var_1A8
  loc_00496B4D: lea ecx, var_1B0
  loc_00496B53: push ecx
  loc_00496B54: lea edx, var_1A8
  loc_00496B5A: push edx
  loc_00496B5B: mov eax, arg_8
  loc_00496B5E: mov ecx, [eax]
  loc_00496B60: mov edx, arg_8
  loc_00496B63: push edx
  loc_00496B64: call [ecx+00000738h]
  loc_00496B6A: lea eax, var_38
  loc_00496B6D: push eax
  loc_00496B6E: lea ecx, var_34
  loc_00496B71: push ecx
  loc_00496B72: lea edx, var_30
  loc_00496B75: push edx
  loc_00496B76: lea eax, var_2C
  loc_00496B79: push eax
  loc_00496B7A: push 00000004h
  loc_00496B7C: call [00401058h] ; __vbaFreeObjList
  loc_00496B82: add esp, 00000014h
  loc_00496B85: lea ecx, var_138
  loc_00496B8B: push ecx
  loc_00496B8C: lea edx, var_138
  loc_00496B92: push edx
  loc_00496B93: lea eax, var_128
  loc_00496B99: push eax
  loc_00496B9A: lea ecx, var_F8
  loc_00496BA0: push ecx
  loc_00496BA1: lea edx, var_118
  loc_00496BA7: push edx
  loc_00496BA8: lea eax, var_108
  loc_00496BAE: push eax
  loc_00496BAF: lea ecx, var_E8
  loc_00496BB5: push ecx
  loc_00496BB6: lea edx, var_D8
  loc_00496BBC: push edx
  loc_00496BBD: lea eax, var_C8
  loc_00496BC3: push eax
  loc_00496BC4: lea ecx, var_B8
  loc_00496BCA: push ecx
  loc_00496BCB: lea edx, var_B8
  loc_00496BD1: push edx
  loc_00496BD2: lea eax, var_A8
  loc_00496BD8: push eax
  loc_00496BD9: lea ecx, var_78
  loc_00496BDC: push ecx
  loc_00496BDD: lea edx, var_98
  loc_00496BE3: push edx
  loc_00496BE4: lea eax, var_88
  loc_00496BEA: push eax
  loc_00496BEB: lea ecx, var_68
  loc_00496BEE: push ecx
  loc_00496BEF: lea edx, var_58
  loc_00496BF2: push edx
  loc_00496BF3: lea eax, var_48
  loc_00496BF6: push eax
  loc_00496BF7: push 00000012h
  loc_00496BF9: call [0040104Ch] ; __vbaFreeVarList
  loc_00496BFF: add esp, 0000004Ch
  loc_00496C02: mov var_4, 00000008h
  loc_00496C09: mov var_19C, FFFFFFh
  loc_00496C12: lea ecx, var_19C
  loc_00496C18: push ecx
  loc_00496C19: mov edx, arg_8
  loc_00496C1C: mov eax, [edx]
  loc_00496C1E: mov ecx, arg_8
  loc_00496C21: push ecx
  loc_00496C22: call [eax+0000073Ch]
  loc_00496C28: mov var_4, 0000000Ah
  loc_00496C2F: mov var_140, 0041D370h ; "&Nova Seleção"
  loc_00496C39: mov var_148, 00000008h
  loc_00496C43: mov eax, 00000010h
  loc_00496C48: call 0040C690h ; __vbaChkstk
  loc_00496C4D: mov edx, esp
  loc_00496C4F: mov eax, var_148
  loc_00496C55: mov [edx], eax
  loc_00496C57: mov ecx, var_144
  loc_00496C5D: mov [edx+00000004h], ecx
  loc_00496C60: mov eax, var_140
  loc_00496C66: mov [edx+00000008h], eax
  loc_00496C69: mov ecx, var_13C
  loc_00496C6F: mov [edx+0000000Ch], ecx
  loc_00496C72: push FFFFFDFAh
  loc_00496C77: mov edx, arg_8
  loc_00496C7A: mov eax, [edx]
  loc_00496C7C: mov ecx, arg_8
  loc_00496C7F: push ecx
  loc_00496C80: call [eax+00000350h]
  loc_00496C86: push eax
  loc_00496C87: lea edx, var_2C
  loc_00496C8A: push edx
  loc_00496C8B: call [004010FCh] ; __vbaObjSet
  loc_00496C91: push eax
  loc_00496C92: call [0040137Ch] ; __vbaLateIdSt
  loc_00496C98: lea ecx, var_2C
  loc_00496C9B: call [004013ACh] ; __vbaFreeObj
  loc_00496CA1: mov var_4, 0000000Ch
  loc_00496CA8: mov eax, arg_8
  loc_00496CAB: mov [eax+00000038h], 0000h
  loc_00496CB1: mov var_4, 0000000Eh
  loc_00496CB8: push 00000000h
  loc_00496CBA: push 00000000h
  loc_00496CBC: mov ecx, arg_8
  loc_00496CBF: mov edx, [ecx]
  loc_00496CC1: mov eax, arg_8
  loc_00496CC4: push eax
  loc_00496CC5: call [edx+0000034Ch]
  loc_00496CCB: push eax
  loc_00496CCC: lea ecx, var_2C
  loc_00496CCF: push ecx
  loc_00496CD0: call [004010FCh] ; __vbaObjSet
  loc_00496CD6: push eax
  loc_00496CD7: lea edx, var_48
  loc_00496CDA: push edx
  loc_00496CDB: call [004011D4h] ; __vbaLateIdCallLd
  loc_00496CE1: add esp, 00000010h
  loc_00496CE4: mov ecx, eax
  loc_00496CE6: mov eax, 00000010h
  loc_00496CEB: call 0040C690h ; __vbaChkstk
  loc_00496CF0: mov edx, esp
  loc_00496CF2: mov eax, [ecx]
  loc_00496CF4: mov [edx], eax
  loc_00496CF6: mov eax, [ecx+00000004h]
  loc_00496CF9: mov [edx+00000004h], eax
  loc_00496CFC: mov eax, [ecx+00000008h]
  loc_00496CFF: mov [edx+00000008h], eax
  loc_00496D02: mov ecx, [ecx+0000000Ch]
  loc_00496D05: mov [edx+0000000Ch], ecx
  loc_00496D08: push 00000000h
  loc_00496D0A: mov edx, arg_8
  loc_00496D0D: mov eax, [edx]
  loc_00496D0F: mov ecx, arg_8
  loc_00496D12: push ecx
  loc_00496D13: call [eax+0000039Ch]
  loc_00496D19: push eax
  loc_00496D1A: lea edx, var_30
  loc_00496D1D: push edx
  loc_00496D1E: call [004010FCh] ; __vbaObjSet
  loc_00496D24: push eax
  loc_00496D25: call [0040137Ch] ; __vbaLateIdSt
  loc_00496D2B: lea eax, var_30
  loc_00496D2E: push eax
  loc_00496D2F: lea ecx, var_2C
  loc_00496D32: push ecx
  loc_00496D33: push 00000002h
  loc_00496D35: call [00401058h] ; __vbaFreeObjList
  loc_00496D3B: add esp, 0000000Ch
  loc_00496D3E: lea ecx, var_48
  loc_00496D41: call [00401034h] ; __vbaFreeVar
  loc_00496D47: mov var_4, 00000010h
  loc_00496D4E: push 00000000h
  loc_00496D50: push 00000000h
  loc_00496D52: mov edx, arg_8
  loc_00496D55: mov eax, [edx]
  loc_00496D57: mov ecx, arg_8
  loc_00496D5A: push ecx
  loc_00496D5B: call [eax+00000354h]
  loc_00496D61: push eax
  loc_00496D62: lea edx, var_2C
  loc_00496D65: push edx
  loc_00496D66: call [004010FCh] ; __vbaObjSet
  loc_00496D6C: push eax
  loc_00496D6D: lea eax, var_48
  loc_00496D70: push eax
  loc_00496D71: call [004011D4h] ; __vbaLateIdCallLd
  loc_00496D77: add esp, 00000010h
  loc_00496D7A: mov ecx, eax
  loc_00496D7C: mov eax, 00000010h
  loc_00496D81: call 0040C690h ; __vbaChkstk
  loc_00496D86: mov edx, esp
  loc_00496D88: mov eax, [ecx]
  loc_00496D8A: mov [edx], eax
  loc_00496D8C: mov eax, [ecx+00000004h]
  loc_00496D8F: mov [edx+00000004h], eax
  loc_00496D92: mov eax, [ecx+00000008h]
  loc_00496D95: mov [edx+00000008h], eax
  loc_00496D98: mov ecx, [ecx+0000000Ch]
  loc_00496D9B: mov [edx+0000000Ch], ecx
  loc_00496D9E: push 00000000h
  loc_00496DA0: mov edx, arg_8
  loc_00496DA3: mov eax, [edx]
  loc_00496DA5: mov ecx, arg_8
  loc_00496DA8: push ecx
  loc_00496DA9: call [eax+00000384h]
  loc_00496DAF: push eax
  loc_00496DB0: lea edx, var_30
  loc_00496DB3: push edx
  loc_00496DB4: call [004010FCh] ; __vbaObjSet
  loc_00496DBA: push eax
  loc_00496DBB: call [0040137Ch] ; __vbaLateIdSt
  loc_00496DC1: lea eax, var_30
  loc_00496DC4: push eax
  loc_00496DC5: lea ecx, var_2C
  loc_00496DC8: push ecx
  loc_00496DC9: push 00000002h
  loc_00496DCB: call [00401058h] ; __vbaFreeObjList
  loc_00496DD1: add esp, 0000000Ch
  loc_00496DD4: lea ecx, var_48
  loc_00496DD7: call [00401034h] ; __vbaFreeVar
  loc_00496DDD: mov var_4, 00000012h
  loc_00496DE4: push 00000000h
  loc_00496DE6: push 00000000h
  loc_00496DE8: mov edx, arg_8
  loc_00496DEB: mov eax, [edx]
  loc_00496DED: mov ecx, arg_8
  loc_00496DF0: push ecx
  loc_00496DF1: call [eax+00000398h]
  loc_00496DF7: push eax
  loc_00496DF8: lea edx, var_2C
  loc_00496DFB: push edx
  loc_00496DFC: call [004010FCh] ; __vbaObjSet
  loc_00496E02: push eax
  loc_00496E03: lea eax, var_48
  loc_00496E06: push eax
  loc_00496E07: call [004011D4h] ; __vbaLateIdCallLd
  loc_00496E0D: add esp, 00000010h
  loc_00496E10: mov ecx, eax
  loc_00496E12: mov eax, 00000010h
  loc_00496E17: call 0040C690h ; __vbaChkstk
  loc_00496E1C: mov edx, esp
  loc_00496E1E: mov eax, [ecx]
  loc_00496E20: mov [edx], eax
  loc_00496E22: mov eax, [ecx+00000004h]
  loc_00496E25: mov [edx+00000004h], eax
  loc_00496E28: mov eax, [ecx+00000008h]
  loc_00496E2B: mov [edx+00000008h], eax
  loc_00496E2E: mov ecx, [ecx+0000000Ch]
  loc_00496E31: mov [edx+0000000Ch], ecx
  loc_00496E34: push 00000000h
  loc_00496E36: mov edx, arg_8
  loc_00496E39: mov eax, [edx]
  loc_00496E3B: mov ecx, arg_8
  loc_00496E3E: push ecx
  loc_00496E3F: call [eax+000003A0h]
  loc_00496E45: push eax
  loc_00496E46: lea edx, var_30
  loc_00496E49: push edx
  loc_00496E4A: call [004010FCh] ; __vbaObjSet
  loc_00496E50: push eax
  loc_00496E51: call [0040137Ch] ; __vbaLateIdSt
  loc_00496E57: lea eax, var_30
  loc_00496E5A: push eax
  loc_00496E5B: lea ecx, var_2C
  loc_00496E5E: push ecx
  loc_00496E5F: push 00000002h
  loc_00496E61: call [00401058h] ; __vbaFreeObjList
  loc_00496E67: add esp, 0000000Ch
  loc_00496E6A: lea ecx, var_48
  loc_00496E6D: call [00401034h] ; __vbaFreeVar
  loc_00496E73: mov var_4, 00000014h
  loc_00496E7A: push 00000000h
  loc_00496E7C: push 00000000h
  loc_00496E7E: mov edx, arg_8
  loc_00496E81: mov eax, [edx]
  loc_00496E83: mov ecx, arg_8
  loc_00496E86: push ecx
  loc_00496E87: call [eax+00000358h]
  loc_00496E8D: push eax
  loc_00496E8E: lea edx, var_2C
  loc_00496E91: push edx
  loc_00496E92: call [004010FCh] ; __vbaObjSet
  loc_00496E98: push eax
  loc_00496E99: lea eax, var_48
  loc_00496E9C: push eax
  loc_00496E9D: call [004011D4h] ; __vbaLateIdCallLd
  loc_00496EA3: add esp, 00000010h
  loc_00496EA6: mov ecx, eax
  loc_00496EA8: mov eax, 00000010h
  loc_00496EAD: call 0040C690h ; __vbaChkstk
  loc_00496EB2: mov edx, esp
  loc_00496EB4: mov eax, [ecx]
  loc_00496EB6: mov [edx], eax
  loc_00496EB8: mov eax, [ecx+00000004h]
  loc_00496EBB: mov [edx+00000004h], eax
  loc_00496EBE: mov eax, [ecx+00000008h]
  loc_00496EC1: mov [edx+00000008h], eax
  loc_00496EC4: mov ecx, [ecx+0000000Ch]
  loc_00496EC7: mov [edx+0000000Ch], ecx
  loc_00496ECA: push 00000000h
  loc_00496ECC: mov edx, arg_8
  loc_00496ECF: mov eax, [edx]
  loc_00496ED1: mov ecx, arg_8
  loc_00496ED4: push ecx
  loc_00496ED5: call [eax+00000388h]
  loc_00496EDB: push eax
  loc_00496EDC: lea edx, var_30
  loc_00496EDF: push edx
  loc_00496EE0: call [004010FCh] ; __vbaObjSet
  loc_00496EE6: push eax
  loc_00496EE7: call [0040137Ch] ; __vbaLateIdSt
  loc_00496EED: lea eax, var_30
  loc_00496EF0: push eax
  loc_00496EF1: lea ecx, var_2C
  loc_00496EF4: push ecx
  loc_00496EF5: push 00000002h
  loc_00496EF7: call [00401058h] ; __vbaFreeObjList
  loc_00496EFD: add esp, 0000000Ch
  loc_00496F00: lea ecx, var_48
  loc_00496F03: call [00401034h] ; __vbaFreeVar
  loc_00496F09: mov var_4, 00000016h
  loc_00496F10: push 00000000h
  loc_00496F12: push 80011000h
  loc_00496F17: mov edx, arg_8
  loc_00496F1A: mov eax, [edx]
  loc_00496F1C: mov ecx, arg_8
  loc_00496F1F: push ecx
  loc_00496F20: call [eax+0000035Ch]
  loc_00496F26: push eax
  loc_00496F27: lea edx, var_2C
  loc_00496F2A: push edx
  loc_00496F2B: call [004010FCh] ; __vbaObjSet
  loc_00496F31: push eax
  loc_00496F32: call [00401044h] ; __vbaLateIdCall
  loc_00496F38: add esp, 0000000Ch
  loc_00496F3B: lea ecx, var_2C
  loc_00496F3E: call [004013ACh] ; __vbaFreeObj
  loc_00496F44: mov var_4, 00000018h
  loc_00496F4B: push 00000000h
  loc_00496F4D: push 00000000h
  loc_00496F4F: mov eax, arg_8
  loc_00496F52: mov ecx, [eax]
  loc_00496F54: mov edx, arg_8
  loc_00496F57: push edx
  loc_00496F58: call [ecx+0000034Ch]
  loc_00496F5E: push eax
  loc_00496F5F: lea eax, var_2C
  loc_00496F62: push eax
  loc_00496F63: call [004010FCh] ; __vbaObjSet
  loc_00496F69: push eax
  loc_00496F6A: lea ecx, var_48
  loc_00496F6D: push ecx
  loc_00496F6E: call [004011D4h] ; __vbaLateIdCallLd
  loc_00496F74: add esp, 00000010h
  loc_00496F77: push eax
  loc_00496F78: lea edx, var_24
  loc_00496F7B: push edx
  loc_00496F7C: call [00401268h] ; __vbaStrVarVal
  loc_00496F82: push eax
  loc_00496F83: push 0041D3BCh ; "Dt_Inicio"
  loc_00496F88: push 0041D3A0h ; "ProgDiaria"
  loc_00496F8D: push 0041D390h ; "BINGO"
  loc_00496F92: call [00401010h] ; rtcSaveSetting
  loc_00496F98: lea ecx, var_24
  loc_00496F9B: call [004013A8h] ; __vbaFreeStr
  loc_00496FA1: lea ecx, var_2C
  loc_00496FA4: call [004013ACh] ; __vbaFreeObj
  loc_00496FAA: lea ecx, var_48
  loc_00496FAD: call [00401034h] ; __vbaFreeVar
  loc_00496FB3: mov var_4, 0000001Ah
  loc_00496FBA: push 00000000h
  loc_00496FBC: push 00000000h
  loc_00496FBE: mov eax, arg_8
  loc_00496FC1: mov ecx, [eax]
  loc_00496FC3: mov edx, arg_8
  loc_00496FC6: push edx
  loc_00496FC7: call [ecx+00000354h]
  loc_00496FCD: push eax
  loc_00496FCE: lea eax, var_2C
  loc_00496FD1: push eax
  loc_00496FD2: call [004010FCh] ; __vbaObjSet
  loc_00496FD8: push eax
  loc_00496FD9: lea ecx, var_48
  loc_00496FDC: push ecx
  loc_00496FDD: call [004011D4h] ; __vbaLateIdCallLd
  loc_00496FE3: add esp, 00000010h
  loc_00496FE6: push eax
  loc_00496FE7: lea edx, var_24
  loc_00496FEA: push edx
  loc_00496FEB: call [00401268h] ; __vbaStrVarVal
  loc_00496FF1: push eax
  loc_00496FF2: push 0041D3D4h ; "Hr_Inicio"
  loc_00496FF7: push 0041D3A0h ; "ProgDiaria"
  loc_00496FFC: push 0041D390h ; "BINGO"
  loc_00497001: call [00401010h] ; rtcSaveSetting
  loc_00497007: lea ecx, var_24
  loc_0049700A: call [004013A8h] ; __vbaFreeStr
  loc_00497010: lea ecx, var_2C
  loc_00497013: call [004013ACh] ; __vbaFreeObj
  loc_00497019: lea ecx, var_48
  loc_0049701C: call [00401034h] ; __vbaFreeVar
  loc_00497022: mov var_4, 0000001Ch
  loc_00497029: push 00000000h
  loc_0049702B: push 00000000h
  loc_0049702D: mov eax, arg_8
  loc_00497030: mov ecx, [eax]
  loc_00497032: mov edx, arg_8
  loc_00497035: push edx
  loc_00497036: call [ecx+00000398h]
  loc_0049703C: push eax
  loc_0049703D: lea eax, var_2C
  loc_00497040: push eax
  loc_00497041: call [004010FCh] ; __vbaObjSet
  loc_00497047: push eax
  loc_00497048: lea ecx, var_48
  loc_0049704B: push ecx
  loc_0049704C: call [004011D4h] ; __vbaLateIdCallLd
  loc_00497052: add esp, 00000010h
  loc_00497055: push eax
  loc_00497056: lea edx, var_24
  loc_00497059: push edx
  loc_0049705A: call [00401268h] ; __vbaStrVarVal
  loc_00497060: push eax
  loc_00497061: push 0041D3ECh ; "Dt_Fim"
  loc_00497066: push 0041D3A0h ; "ProgDiaria"
  loc_0049706B: push 0041D390h ; "BINGO"
  loc_00497070: call [00401010h] ; rtcSaveSetting
  loc_00497076: lea ecx, var_24
  loc_00497079: call [004013A8h] ; __vbaFreeStr
  loc_0049707F: lea ecx, var_2C
  loc_00497082: call [004013ACh] ; __vbaFreeObj
  loc_00497088: lea ecx, var_48
  loc_0049708B: call [00401034h] ; __vbaFreeVar
  loc_00497091: mov var_4, 0000001Eh
  loc_00497098: push 00000000h
  loc_0049709A: push 00000000h
  loc_0049709C: mov eax, arg_8
  loc_0049709F: mov ecx, [eax]
  loc_004970A1: mov edx, arg_8
  loc_004970A4: push edx
  loc_004970A5: call [ecx+00000358h]
  loc_004970AB: push eax
  loc_004970AC: lea eax, var_2C
  loc_004970AF: push eax
  loc_004970B0: call [004010FCh] ; __vbaObjSet
  loc_004970B6: push eax
  loc_004970B7: lea ecx, var_48
  loc_004970BA: push ecx
  loc_004970BB: call [004011D4h] ; __vbaLateIdCallLd
  loc_004970C1: add esp, 00000010h
  loc_004970C4: push eax
  loc_004970C5: lea edx, var_24
  loc_004970C8: push edx
  loc_004970C9: call [00401268h] ; __vbaStrVarVal
  loc_004970CF: push eax
  loc_004970D0: push 0041D400h ; "Hr_Fim"
  loc_004970D5: push 0041D3A0h ; "ProgDiaria"
  loc_004970DA: push 0041D390h ; "BINGO"
  loc_004970DF: call [00401010h] ; rtcSaveSetting
  loc_004970E5: lea ecx, var_24
  loc_004970E8: call [004013A8h] ; __vbaFreeStr
  loc_004970EE: lea ecx, var_2C
  loc_004970F1: call [004013ACh] ; __vbaFreeObj
  loc_004970F7: lea ecx, var_48
  loc_004970FA: call [00401034h] ; __vbaFreeVar
  loc_00497100: jmp 004972E6h
  loc_00497105: mov var_4, 00000022h
  loc_0049710C: mov var_40, 00000000h
  loc_00497113: mov var_48, 00000009h
  loc_0049711A: mov eax, 00000010h
  loc_0049711F: call 0040C690h ; __vbaChkstk
  loc_00497124: mov eax, esp
  loc_00497126: mov ecx, var_48
  loc_00497129: mov [eax], ecx
  loc_0049712B: mov edx, var_44
  loc_0049712E: mov [eax+00000004h], edx
  loc_00497131: mov ecx, var_40
  loc_00497134: mov [eax+00000008h], ecx
  loc_00497137: mov edx, var_3C
  loc_0049713A: mov [eax+0000000Ch], edx
  loc_0049713D: push 00000000h
  loc_0049713F: push 00000009h
  loc_00497141: mov eax, arg_8
  loc_00497144: mov ecx, [eax]
  loc_00497146: mov edx, arg_8
  loc_00497149: push edx
  loc_0049714A: call [ecx+0000038Ch]
  loc_00497150: push eax
  loc_00497151: lea eax, var_2C
  loc_00497154: push eax
  loc_00497155: call [004010FCh] ; __vbaObjSet
  loc_0049715B: push eax
  loc_0049715C: call [0040124Ch] ; __vbaLateIdStAd
  loc_00497162: add esp, 0000001Ch
  loc_00497165: lea ecx, var_2C
  loc_00497168: call [004013ACh] ; __vbaFreeObj
  loc_0049716E: lea ecx, var_48
  loc_00497171: call [00401034h] ; __vbaFreeVar
  loc_00497177: mov var_4, 00000024h
  loc_0049717E: mov var_19C, 0000h
  loc_00497187: lea ecx, var_19C
  loc_0049718D: push ecx
  loc_0049718E: mov edx, arg_8
  loc_00497191: mov eax, [edx]
  loc_00497193: mov ecx, arg_8
  loc_00497196: push ecx
  loc_00497197: call [eax+0000073Ch]
  loc_0049719D: mov var_4, 00000026h
  loc_004971A4: mov var_140, 0041D414h ; "Definir &Programação"
  loc_004971AE: mov var_148, 00000008h
  loc_004971B8: mov eax, 00000010h
  loc_004971BD: call 0040C690h ; __vbaChkstk
  loc_004971C2: mov edx, esp
  loc_004971C4: mov eax, var_148
  loc_004971CA: mov [edx], eax
  loc_004971CC: mov ecx, var_144
  loc_004971D2: mov [edx+00000004h], ecx
  loc_004971D5: mov eax, var_140
  loc_004971DB: mov [edx+00000008h], eax
  loc_004971DE: mov ecx, var_13C
  loc_004971E4: mov [edx+0000000Ch], ecx
  loc_004971E7: push FFFFFDFAh
  loc_004971EC: mov edx, arg_8
  loc_004971EF: mov eax, [edx]
  loc_004971F1: mov ecx, arg_8
  loc_004971F4: push ecx
  loc_004971F5: call [eax+00000350h]
  loc_004971FB: push eax
  loc_004971FC: lea edx, var_2C
  loc_004971FF: push edx
  loc_00497200: call [004010FCh] ; __vbaObjSet
  loc_00497206: push eax
  loc_00497207: call [0040137Ch] ; __vbaLateIdSt
  loc_0049720D: lea ecx, var_2C
  loc_00497210: call [004013ACh] ; __vbaFreeObj
  loc_00497216: mov var_4, 00000028h
  loc_0049721D: mov eax, arg_8
  loc_00497220: mov ecx, [eax]
  loc_00497222: mov edx, arg_8
  loc_00497225: push edx
  loc_00497226: call [ecx+00000308h]
  loc_0049722C: push eax
  loc_0049722D: lea eax, var_2C
  loc_00497230: push eax
  loc_00497231: call [004010FCh] ; __vbaObjSet
  loc_00497237: mov var_1B4, eax
  loc_0049723D: push 00418F58h
  loc_00497242: mov ecx, var_1B4
  loc_00497248: mov edx, [ecx]
  loc_0049724A: mov eax, var_1B4
  loc_00497250: push eax
  loc_00497251: call [edx+00000054h]
  loc_00497254: fnclex
  loc_00497256: mov var_1B8, eax
  loc_0049725C: cmp var_1B8, 00000000h
  loc_00497263: jge 00497288h
  loc_00497265: push 00000054h
  loc_00497267: push 00419F6Ch
  loc_0049726C: mov ecx, var_1B4
  loc_00497272: push ecx
  loc_00497273: mov edx, var_1B8
  loc_00497279: push edx
  loc_0049727A: call [004010A8h] ; __vbaHresultCheckObj
  loc_00497280: mov var_1DC, eax
  loc_00497286: jmp 00497292h
  loc_00497288: mov var_1DC, 00000000h
  loc_00497292: lea ecx, var_2C
  loc_00497295: call [004013ACh] ; __vbaFreeObj
  loc_0049729B: mov var_4, 0000002Ah
  loc_004972A2: mov eax, arg_8
  loc_004972A5: mov [eax+00000038h], FFFFFFh
  loc_004972AB: mov var_4, 0000002Ch
  loc_004972B2: push 00000000h
  loc_004972B4: push 80011000h
  loc_004972B9: mov ecx, arg_8
  loc_004972BC: mov edx, [ecx]
  loc_004972BE: mov eax, arg_8
  loc_004972C1: push eax
  loc_004972C2: call [edx+0000034Ch]
  loc_004972C8: push eax
  loc_004972C9: lea ecx, var_2C
  loc_004972CC: push ecx
  loc_004972CD: call [004010FCh] ; __vbaObjSet
  loc_004972D3: push eax
  loc_004972D4: call [00401044h] ; __vbaLateIdCall
  loc_004972DA: add esp, 0000000Ch
  loc_004972DD: lea ecx, var_2C
  loc_004972E0: call [004013ACh] ; __vbaFreeObj
  loc_004972E6: jmp 004974E8h
  loc_004972EB: mov var_4, 00000031h
  loc_004972F2: mov edx, 0041D310h ; "cmdVisualizar_Click"
  loc_004972F7: lea ecx, var_28
  loc_004972FA: call [004012B8h] ; __vbaStrCopy
  loc_00497300: mov edx, 00418510h ; "frmProgramacao"
  loc_00497305: lea ecx, var_24
  loc_00497308: call [004012B8h] ; __vbaStrCopy
  loc_0049730E: lea edx, var_28
  loc_00497311: push edx
  loc_00497312: lea eax, var_24
  loc_00497315: push eax
  loc_00497316: call 004D89D0h
  loc_0049731B: mov var_1C4, eax
  loc_00497321: lea ecx, var_28
  loc_00497324: push ecx
  loc_00497325: lea edx, var_24
  loc_00497328: push edx
  loc_00497329: push 00000002h
  loc_0049732B: call [004012C8h] ; __vbaFreeStrList
  loc_00497331: add esp, 0000000Ch
  loc_00497334: mov eax, var_1C4
  loc_0049733A: mov var_1E0, eax
  loc_00497340: cmp var_1E0, 00000003h
  loc_00497347: jz 0049736Dh
  loc_00497349: cmp var_1E0, 00000004h
  loc_00497350: jz 004974C8h
  loc_00497356: cmp var_1E0, 00000005h
  loc_0049735D: jz 004974D9h
  loc_00497363: jmp 004974E8h
  loc_00497368: jmp 004974E8h
  loc_0049736D: mov var_4, 00000033h
  loc_00497374: call [004012DCh] ; rtcErrObj
  loc_0049737A: push eax
  loc_0049737B: lea ecx, var_30
  loc_0049737E: push ecx
  loc_0049737F: call [004010FCh] ; __vbaObjSet
  loc_00497385: mov var_1BC, eax
  loc_0049738B: mov var_70, 80020004h
  loc_00497392: mov var_78, 0000000Ah
  loc_00497399: mov var_60, 80020004h
  loc_004973A0: mov var_68, 0000000Ah
  loc_004973A7: mov var_50, 80020004h
  loc_004973AE: mov var_58, 0000000Ah
  loc_004973B5: mov var_40, 80020004h
  loc_004973BC: mov var_48, 0000000Ah
  loc_004973C3: call [004012DCh] ; rtcErrObj
  loc_004973C9: push eax
  loc_004973CA: lea edx, var_2C
  loc_004973CD: push edx
  loc_004973CE: call [004010FCh] ; __vbaObjSet
  loc_004973D4: mov var_1B4, eax
  loc_004973DA: lea eax, var_1A0
  loc_004973E0: push eax
  loc_004973E1: mov ecx, var_1B4
  loc_004973E7: mov edx, [ecx]
  loc_004973E9: mov eax, var_1B4
  loc_004973EF: push eax
  loc_004973F0: call [edx+0000001Ch]
  loc_004973F3: fnclex
  loc_004973F5: mov var_1B8, eax
  loc_004973FB: cmp var_1B8, 00000000h
  loc_00497402: jge 00497427h
  loc_00497404: push 0000001Ch
  loc_00497406: push 004188D4h
  loc_0049740B: mov ecx, var_1B4
  loc_00497411: push ecx
  loc_00497412: mov edx, var_1B8
  loc_00497418: push edx
  loc_00497419: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049741F: mov var_1E4, eax
  loc_00497425: jmp 00497431h
  loc_00497427: mov var_1E4, 00000000h
  loc_00497431: lea eax, var_78
  loc_00497434: push eax
  loc_00497435: lea ecx, var_68
  loc_00497438: push ecx
  loc_00497439: lea edx, var_58
  loc_0049743C: push edx
  loc_0049743D: lea eax, var_48
  loc_00497440: push eax
  loc_00497441: mov ecx, var_1A0
  loc_00497447: push ecx
  loc_00497448: mov edx, var_1BC
  loc_0049744E: mov eax, [edx]
  loc_00497450: mov ecx, var_1BC
  loc_00497456: push ecx
  loc_00497457: call [eax+00000044h]
  loc_0049745A: fnclex
  loc_0049745C: mov var_1C0, eax
  loc_00497462: cmp var_1C0, 00000000h
  loc_00497469: jge 0049748Eh
  loc_0049746B: push 00000044h
  loc_0049746D: push 004188D4h
  loc_00497472: mov edx, var_1BC
  loc_00497478: push edx
  loc_00497479: mov eax, var_1C0
  loc_0049747F: push eax
  loc_00497480: call [004010A8h] ; __vbaHresultCheckObj
  loc_00497486: mov var_1E8, eax
  loc_0049748C: jmp 00497498h
  loc_0049748E: mov var_1E8, 00000000h
  loc_00497498: lea ecx, var_30
  loc_0049749B: push ecx
  loc_0049749C: lea edx, var_2C
  loc_0049749F: push edx
  loc_004974A0: push 00000002h
  loc_004974A2: call [00401058h] ; __vbaFreeObjList
  loc_004974A8: add esp, 0000000Ch
  loc_004974AB: lea eax, var_78
  loc_004974AE: push eax
  loc_004974AF: lea ecx, var_68
  loc_004974B2: push ecx
  loc_004974B3: lea edx, var_58
  loc_004974B6: push edx
  loc_004974B7: lea eax, var_48
  loc_004974BA: push eax
  loc_004974BB: push 00000004h
  loc_004974BD: call [0040104Ch] ; __vbaFreeVarList
  loc_004974C3: add esp, 00000014h
  loc_004974C6: jmp 004974E8h
  loc_004974C8: mov var_4, 00000035h
  loc_004974CF: push FFFFFFFEh
  loc_004974D1: call [0040107Ch] ; __vbaResume
  loc_004974D7: jmp 004974E8h
  loc_004974D9: mov var_4, 00000037h
  loc_004974E0: push FFFFFFFFh
  loc_004974E2: call [0040107Ch] ; __vbaResume
  loc_004974E8: call [004010E0h] ; __vbaExitProc
  loc_004974EE: fwait
  loc_004974EF: push 00497598h
  loc_004974F4: jmp 00497597h
  loc_004974F9: lea ecx, var_28
  loc_004974FC: push ecx
  loc_004974FD: lea edx, var_24
  loc_00497500: push edx
  loc_00497501: push 00000002h
  loc_00497503: call [004012C8h] ; __vbaFreeStrList
  loc_00497509: add esp, 0000000Ch
  loc_0049750C: lea eax, var_38
  loc_0049750F: push eax
  loc_00497510: lea ecx, var_34
  loc_00497513: push ecx
  loc_00497514: lea edx, var_30
  loc_00497517: push edx
  loc_00497518: lea eax, var_2C
  loc_0049751B: push eax
  loc_0049751C: push 00000004h
  loc_0049751E: call [00401058h] ; __vbaFreeObjList
  loc_00497524: add esp, 00000014h
  loc_00497527: lea ecx, var_138
  loc_0049752D: push ecx
  loc_0049752E: lea edx, var_128
  loc_00497534: push edx
  loc_00497535: lea eax, var_118
  loc_0049753B: push eax
  loc_0049753C: lea ecx, var_108
  loc_00497542: push ecx
  loc_00497543: lea edx, var_F8
  loc_00497549: push edx
  loc_0049754A: lea eax, var_E8
  loc_00497550: push eax
  loc_00497551: lea ecx, var_D8
  loc_00497557: push ecx
  loc_00497558: lea edx, var_C8
  loc_0049755E: push edx
  loc_0049755F: lea eax, var_B8
  loc_00497565: push eax
  loc_00497566: lea ecx, var_A8
  loc_0049756C: push ecx
  loc_0049756D: lea edx, var_98
  loc_00497573: push edx
  loc_00497574: lea eax, var_88
  loc_0049757A: push eax
  loc_0049757B: lea ecx, var_78
  loc_0049757E: push ecx
  loc_0049757F: lea edx, var_68
  loc_00497582: push edx
  loc_00497583: lea eax, var_58
  loc_00497586: push eax
  loc_00497587: lea ecx, var_48
  loc_0049758A: push ecx
  loc_0049758B: push 00000010h
  loc_0049758D: call [0040104Ch] ; __vbaFreeVarList
  loc_00497593: add esp, 00000044h
  loc_00497596: ret
  loc_00497597: ret
  loc_00497598: mov edx, arg_8
  loc_0049759B: mov eax, [edx]
  loc_0049759D: mov ecx, arg_8
  loc_004975A0: push ecx
  loc_004975A1: call [eax+00000008h]
  loc_004975A4: mov eax, var_10
  loc_004975A7: mov ecx, var_20
  loc_004975AA: mov fs:[00000000h], ecx
  loc_004975B1: pop edi
  loc_004975B2: pop esi
  loc_004975B3: pop ebx
  loc_004975B4: mov esp, ebp
  loc_004975B6: pop ebp
  loc_004975B7: retn 0004h
End Sub

Private Sub cboTipoRodada_UnknownEvent_10 '490BB0
  loc_00490BB0: push ebp
  loc_00490BB1: mov ebp, esp
  loc_00490BB3: sub esp, 00000018h
  loc_00490BB6: push 0040C696h ; __vbaExceptHandler
  loc_00490BBB: mov eax, fs:[00000000h]
  loc_00490BC1: push eax
  loc_00490BC2: mov fs:[00000000h], esp
  loc_00490BC9: mov eax, 000000C8h
  loc_00490BCE: call 0040C690h ; __vbaChkstk
  loc_00490BD3: push ebx
  loc_00490BD4: push esi
  loc_00490BD5: push edi
  loc_00490BD6: mov var_18, esp
  loc_00490BD9: mov var_14, 00403E18h
  loc_00490BE0: mov eax, arg_8
  loc_00490BE3: and eax, 00000001h
  loc_00490BE6: mov var_10, eax
  loc_00490BE9: mov ecx, arg_8
  loc_00490BEC: and ecx, FFFFFFFEh
  loc_00490BEF: mov arg_8, ecx
  loc_00490BF2: mov var_C, 00000000h
  loc_00490BF9: mov edx, arg_8
  loc_00490BFC: mov eax, [edx]
  loc_00490BFE: mov ecx, arg_8
  loc_00490C01: push ecx
  loc_00490C02: call [eax+00000004h]
  loc_00490C05: mov var_4, 00000001h
  loc_00490C0C: mov var_4, 00000002h
  loc_00490C13: push 00000001h
  loc_00490C15: call [004010F8h] ; __vbaOnError
  loc_00490C1B: mov var_4, 00000004h
  loc_00490C22: mov var_78, FFFFFFFFh
  loc_00490C29: mov var_80, 0000000Bh
  loc_00490C30: mov eax, 00000010h
  loc_00490C35: call 0040C690h ; __vbaChkstk
  loc_00490C3A: mov edx, esp
  loc_00490C3C: mov eax, var_80
  loc_00490C3F: mov [edx], eax
  loc_00490C41: mov ecx, var_7C
  loc_00490C44: mov [edx+00000004h], ecx
  loc_00490C47: mov eax, var_78
  loc_00490C4A: mov [edx+00000008h], eax
  loc_00490C4D: mov ecx, var_74
  loc_00490C50: mov [edx+0000000Ch], ecx
  loc_00490C53: push 0000000Fh
  loc_00490C55: mov edx, arg_8
  loc_00490C58: mov eax, [edx]
  loc_00490C5A: mov ecx, arg_8
  loc_00490C5D: push ecx
  loc_00490C5E: call [eax+0000036Ch]
  loc_00490C64: push eax
  loc_00490C65: lea edx, var_2C
  loc_00490C68: push edx
  loc_00490C69: call [004010FCh] ; __vbaObjSet
  loc_00490C6F: push eax
  loc_00490C70: call [0040137Ch] ; __vbaLateIdSt
  loc_00490C76: lea ecx, var_2C
  loc_00490C79: call [004013ACh] ; __vbaFreeObj
  loc_00490C7F: jmp 00490E81h
  loc_00490C84: mov var_4, 00000007h
  loc_00490C8B: mov edx, 00419314h ; "cboTipoRodada_KeyPress"
  loc_00490C90: lea ecx, var_28
  loc_00490C93: call [004012B8h] ; __vbaStrCopy
  loc_00490C99: mov edx, 00418510h ; "frmProgramacao"
  loc_00490C9E: lea ecx, var_24
  loc_00490CA1: call [004012B8h] ; __vbaStrCopy
  loc_00490CA7: lea eax, var_28
  loc_00490CAA: push eax
  loc_00490CAB: lea ecx, var_24
  loc_00490CAE: push ecx
  loc_00490CAF: call 004D89D0h
  loc_00490CB4: mov var_C8, eax
  loc_00490CBA: lea edx, var_28
  loc_00490CBD: push edx
  loc_00490CBE: lea eax, var_24
  loc_00490CC1: push eax
  loc_00490CC2: push 00000002h
  loc_00490CC4: call [004012C8h] ; __vbaFreeStrList
  loc_00490CCA: add esp, 0000000Ch
  loc_00490CCD: mov ecx, var_C8
  loc_00490CD3: mov var_E0, ecx
  loc_00490CD9: cmp var_E0, 00000003h
  loc_00490CE0: jz 00490D06h
  loc_00490CE2: cmp var_E0, 00000004h
  loc_00490CE9: jz 00490E61h
  loc_00490CEF: cmp var_E0, 00000005h
  loc_00490CF6: jz 00490E72h
  loc_00490CFC: jmp 00490E81h
  loc_00490D01: jmp 00490E81h
  loc_00490D06: mov var_4, 00000009h
  loc_00490D0D: call [004012DCh] ; rtcErrObj
  loc_00490D13: push eax
  loc_00490D14: lea edx, var_30
  loc_00490D17: push edx
  loc_00490D18: call [004010FCh] ; __vbaObjSet
  loc_00490D1E: mov var_C0, eax
  loc_00490D24: mov var_68, 80020004h
  loc_00490D2B: mov var_70, 0000000Ah
  loc_00490D32: mov var_58, 80020004h
  loc_00490D39: mov var_60, 0000000Ah
  loc_00490D40: mov var_48, 80020004h
  loc_00490D47: mov var_50, 0000000Ah
  loc_00490D4E: mov var_38, 80020004h
  loc_00490D55: mov var_40, 0000000Ah
  loc_00490D5C: call [004012DCh] ; rtcErrObj
  loc_00490D62: push eax
  loc_00490D63: lea eax, var_2C
  loc_00490D66: push eax
  loc_00490D67: call [004010FCh] ; __vbaObjSet
  loc_00490D6D: mov var_B8, eax
  loc_00490D73: lea ecx, var_B4
  loc_00490D79: push ecx
  loc_00490D7A: mov edx, var_B8
  loc_00490D80: mov eax, [edx]
  loc_00490D82: mov ecx, var_B8
  loc_00490D88: push ecx
  loc_00490D89: call [eax+0000001Ch]
  loc_00490D8C: fnclex
  loc_00490D8E: mov var_BC, eax
  loc_00490D94: cmp var_BC, 00000000h
  loc_00490D9B: jge 00490DC0h
  loc_00490D9D: push 0000001Ch
  loc_00490D9F: push 004188D4h
  loc_00490DA4: mov edx, var_B8
  loc_00490DAA: push edx
  loc_00490DAB: mov eax, var_BC
  loc_00490DB1: push eax
  loc_00490DB2: call [004010A8h] ; __vbaHresultCheckObj
  loc_00490DB8: mov var_E4, eax
  loc_00490DBE: jmp 00490DCAh
  loc_00490DC0: mov var_E4, 00000000h
  loc_00490DCA: lea ecx, var_70
  loc_00490DCD: push ecx
  loc_00490DCE: lea edx, var_60
  loc_00490DD1: push edx
  loc_00490DD2: lea eax, var_50
  loc_00490DD5: push eax
  loc_00490DD6: lea ecx, var_40
  loc_00490DD9: push ecx
  loc_00490DDA: mov edx, var_B4
  loc_00490DE0: push edx
  loc_00490DE1: mov eax, var_C0
  loc_00490DE7: mov ecx, [eax]
  loc_00490DE9: mov edx, var_C0
  loc_00490DEF: push edx
  loc_00490DF0: call [ecx+00000044h]
  loc_00490DF3: fnclex
  loc_00490DF5: mov var_C4, eax
  loc_00490DFB: cmp var_C4, 00000000h
  loc_00490E02: jge 00490E27h
  loc_00490E04: push 00000044h
  loc_00490E06: push 004188D4h
  loc_00490E0B: mov eax, var_C0
  loc_00490E11: push eax
  loc_00490E12: mov ecx, var_C4
  loc_00490E18: push ecx
  loc_00490E19: call [004010A8h] ; __vbaHresultCheckObj
  loc_00490E1F: mov var_E8, eax
  loc_00490E25: jmp 00490E31h
  loc_00490E27: mov var_E8, 00000000h
  loc_00490E31: lea edx, var_30
  loc_00490E34: push edx
  loc_00490E35: lea eax, var_2C
  loc_00490E38: push eax
  loc_00490E39: push 00000002h
  loc_00490E3B: call [00401058h] ; __vbaFreeObjList
  loc_00490E41: add esp, 0000000Ch
  loc_00490E44: lea ecx, var_70
  loc_00490E47: push ecx
  loc_00490E48: lea edx, var_60
  loc_00490E4B: push edx
  loc_00490E4C: lea eax, var_50
  loc_00490E4F: push eax
  loc_00490E50: lea ecx, var_40
  loc_00490E53: push ecx
  loc_00490E54: push 00000004h
  loc_00490E56: call [0040104Ch] ; __vbaFreeVarList
  loc_00490E5C: add esp, 00000014h
  loc_00490E5F: jmp 00490E81h
  loc_00490E61: mov var_4, 0000000Bh
  loc_00490E68: push FFFFFFFEh
  loc_00490E6A: call [0040107Ch] ; __vbaResume
  loc_00490E70: jmp 00490E81h
  loc_00490E72: mov var_4, 0000000Dh
  loc_00490E79: push FFFFFFFFh
  loc_00490E7B: call [0040107Ch] ; __vbaResume
  loc_00490E81: call [004010E0h] ; __vbaExitProc
  loc_00490E87: push 00490ED1h
  loc_00490E8C: jmp 00490ED0h
  loc_00490E8E: lea edx, var_28
  loc_00490E91: push edx
  loc_00490E92: lea eax, var_24
  loc_00490E95: push eax
  loc_00490E96: push 00000002h
  loc_00490E98: call [004012C8h] ; __vbaFreeStrList
  loc_00490E9E: add esp, 0000000Ch
  loc_00490EA1: lea ecx, var_30
  loc_00490EA4: push ecx
  loc_00490EA5: lea edx, var_2C
  loc_00490EA8: push edx
  loc_00490EA9: push 00000002h
  loc_00490EAB: call [00401058h] ; __vbaFreeObjList
  loc_00490EB1: add esp, 0000000Ch
  loc_00490EB4: lea eax, var_70
  loc_00490EB7: push eax
  loc_00490EB8: lea ecx, var_60
  loc_00490EBB: push ecx
  loc_00490EBC: lea edx, var_50
  loc_00490EBF: push edx
  loc_00490EC0: lea eax, var_40
  loc_00490EC3: push eax
  loc_00490EC4: push 00000004h
  loc_00490EC6: call [0040104Ch] ; __vbaFreeVarList
  loc_00490ECC: add esp, 00000014h
  loc_00490ECF: ret
  loc_00490ED0: ret
  loc_00490ED1: mov ecx, arg_8
  loc_00490ED4: mov edx, [ecx]
  loc_00490ED6: mov eax, arg_8
  loc_00490ED9: push eax
  loc_00490EDA: call [edx+00000008h]
  loc_00490EDD: mov eax, var_10
  loc_00490EE0: mov ecx, var_20
  loc_00490EE3: mov fs:[00000000h], ecx
  loc_00490EEA: pop edi
  loc_00490EEB: pop esi
  loc_00490EEC: pop ebx
  loc_00490EED: mov esp, ebp
  loc_00490EEF: pop ebp
  loc_00490EF0: retn 0008h
End Sub

Private Sub cmdAtualizar_UnknownEvent_9 '4913F0
  loc_004913F0: push ebp
  loc_004913F1: mov ebp, esp
  loc_004913F3: sub esp, 00000018h
  loc_004913F6: push 0040C696h ; __vbaExceptHandler
  loc_004913FB: mov eax, fs:[00000000h]
  loc_00491401: push eax
  loc_00491402: mov fs:[00000000h], esp
  loc_00491409: mov eax, 000002FCh
  loc_0049140E: call 0040C690h ; __vbaChkstk
  loc_00491413: push ebx
  loc_00491414: push esi
  loc_00491415: push edi
  loc_00491416: mov var_18, esp
  loc_00491419: mov var_14, 00403F90h
  loc_00491420: mov eax, arg_8
  loc_00491423: and eax, 00000001h
  loc_00491426: mov var_10, eax
  loc_00491429: mov ecx, arg_8
  loc_0049142C: and ecx, FFFFFFFEh
  loc_0049142F: mov arg_8, ecx
  loc_00491432: mov var_C, 00000000h
  loc_00491439: mov edx, arg_8
  loc_0049143C: mov eax, [edx]
  loc_0049143E: mov ecx, arg_8
  loc_00491441: push ecx
  loc_00491442: call [eax+00000004h]
  loc_00491445: mov var_4, 00000001h
  loc_0049144C: mov var_4, 00000002h
  loc_00491453: push 00000001h
  loc_00491455: call [004010F8h] ; __vbaOnError
  loc_0049145B: mov var_4, 00000004h
  loc_00491462: call [00401270h] ; rtcBeep
  loc_00491468: mov var_4, 00000006h
  loc_0049146F: mov var_78, 80020004h
  loc_00491476: mov var_80, 0000000Ah
  loc_0049147D: mov var_68, 80020004h
  loc_00491484: mov var_70, 0000000Ah
  loc_0049148B: mov var_148, 0041CFE8h ; "Programação Diária"
  loc_00491495: mov var_150, 00000008h
  loc_0049149F: lea edx, var_150
  loc_004914A5: lea ecx, var_60
  loc_004914A8: call [0040130Ch] ; __vbaVarDup
  loc_004914AE: mov var_138, 0041D014h ; "Confirma Atualização da Programação ?"
  loc_004914B8: mov var_140, 00000008h
  loc_004914C2: lea edx, var_140
  loc_004914C8: lea ecx, var_50
  loc_004914CB: call [0040130Ch] ; __vbaVarDup
  loc_004914D1: lea edx, var_80
  loc_004914D4: push edx
  loc_004914D5: lea eax, var_70
  loc_004914D8: push eax
  loc_004914D9: lea ecx, var_60
  loc_004914DC: push ecx
  loc_004914DD: push 00000124h
  loc_004914E2: lea edx, var_50
  loc_004914E5: push edx
  loc_004914E6: call [004010F4h] ; rtcMsgBox
  loc_004914EC: xor ecx, ecx
  loc_004914EE: cmp eax, 00000006h
  loc_004914F1: setz cl
  loc_004914F4: neg ecx
  loc_004914F6: mov var_1A0, cx
  loc_004914FD: lea edx, var_80
  loc_00491500: push edx
  loc_00491501: lea eax, var_70
  loc_00491504: push eax
  loc_00491505: lea ecx, var_60
  loc_00491508: push ecx
  loc_00491509: lea edx, var_50
  loc_0049150C: push edx
  loc_0049150D: push 00000004h
  loc_0049150F: call [0040104Ch] ; __vbaFreeVarList
  loc_00491515: add esp, 00000014h
  loc_00491518: movsx eax, var_1A0
  loc_0049151F: test eax, eax
  loc_00491521: jz 00493A7Ah
  loc_00491527: mov var_4, 00000008h
  loc_0049152E: mov ecx, 0000000Bh
  loc_00491533: call [004011A8h] ; __vbaI2I4
  loc_00491539: push eax
  loc_0049153A: mov ecx, arg_8
  loc_0049153D: mov edx, [ecx]
  loc_0049153F: mov eax, arg_8
  loc_00491542: push eax
  loc_00491543: call [edx+000000A4h]
  loc_00491549: fnclex
  loc_0049154B: mov var_1A0, eax
  loc_00491551: cmp var_1A0, 00000000h
  loc_00491558: jge 0049157Dh
  loc_0049155A: push 000000A4h
  loc_0049155F: push 0041CE1Ch
  loc_00491564: mov ecx, arg_8
  loc_00491567: push ecx
  loc_00491568: mov edx, var_1A0
  loc_0049156E: push edx
  loc_0049156F: call [004010A8h] ; __vbaHresultCheckObj
  loc_00491575: mov var_20C, eax
  loc_0049157B: jmp 00491587h
  loc_0049157D: mov var_20C, 00000000h
  loc_00491587: mov var_4, 0000000Ah
  loc_0049158E: mov var_138, 0041961Ch
  loc_00491598: mov var_140, 00000008h
  loc_004915A2: push 00000000h
  loc_004915A4: push 00000000h
  loc_004915A6: mov eax, arg_8
  loc_004915A9: mov ecx, [eax]
  loc_004915AB: mov edx, arg_8
  loc_004915AE: push edx
  loc_004915AF: call [ecx+0000034Ch]
  loc_004915B5: push eax
  loc_004915B6: lea eax, var_30
  loc_004915B9: push eax
  loc_004915BA: call [004010FCh] ; __vbaObjSet
  loc_004915C0: push eax
  loc_004915C1: lea ecx, var_50
  loc_004915C4: push ecx
  loc_004915C5: call [004011D4h] ; __vbaLateIdCallLd
  loc_004915CB: add esp, 00000010h
  loc_004915CE: push eax
  loc_004915CF: lea edx, var_140
  loc_004915D5: push edx
  loc_004915D6: lea eax, var_60
  loc_004915D9: push eax
  loc_004915DA: call [0040126Ch] ; __vbaVarCat
  loc_004915E0: push eax
  loc_004915E1: push 00000000h
  loc_004915E3: push 00000000h
  loc_004915E5: mov ecx, arg_8
  loc_004915E8: mov edx, [ecx]
  loc_004915EA: mov eax, arg_8
  loc_004915ED: push eax
  loc_004915EE: call [edx+00000354h]
  loc_004915F4: push eax
  loc_004915F5: lea ecx, var_34
  loc_004915F8: push ecx
  loc_004915F9: call [004010FCh] ; __vbaObjSet
  loc_004915FF: push eax
  loc_00491600: lea edx, var_70
  loc_00491603: push edx
  loc_00491604: call [004011D4h] ; __vbaLateIdCallLd
  loc_0049160A: add esp, 00000010h
  loc_0049160D: push eax
  loc_0049160E: lea eax, var_80
  loc_00491611: push eax
  loc_00491612: call [0040126Ch] ; __vbaVarCat
  loc_00491618: push eax
  loc_00491619: call [00401278h] ; __vbaDateVar
  loc_0049161F: sub esp, 00000008h
  loc_00491622: fstp real8 ptr [esp]
  loc_00491625: lea ecx, var_90
  loc_0049162B: push ecx
  loc_0049162C: call 004833F0h
  loc_00491631: mov var_168, 0041961Ch
  loc_0049163B: mov var_170, 00000008h
  loc_00491645: push 00000000h
  loc_00491647: push 00000000h
  loc_00491649: mov edx, arg_8
  loc_0049164C: mov eax, [edx]
  loc_0049164E: mov ecx, arg_8
  loc_00491651: push ecx
  loc_00491652: call [eax+00000398h]
  loc_00491658: push eax
  loc_00491659: lea edx, var_38
  loc_0049165C: push edx
  loc_0049165D: call [004010FCh] ; __vbaObjSet
  loc_00491663: push eax
  loc_00491664: lea eax, var_C0
  loc_0049166A: push eax
  loc_0049166B: call [004011D4h] ; __vbaLateIdCallLd
  loc_00491671: add esp, 00000010h
  loc_00491674: push eax
  loc_00491675: lea ecx, var_170
  loc_0049167B: push ecx
  loc_0049167C: lea edx, var_D0
  loc_00491682: push edx
  loc_00491683: call [0040126Ch] ; __vbaVarCat
  loc_00491689: push eax
  loc_0049168A: push 00000000h
  loc_0049168C: push 00000000h
  loc_0049168E: mov eax, arg_8
  loc_00491691: mov ecx, [eax]
  loc_00491693: mov edx, arg_8
  loc_00491696: push edx
  loc_00491697: call [ecx+00000358h]
  loc_0049169D: push eax
  loc_0049169E: lea eax, var_3C
  loc_004916A1: push eax
  loc_004916A2: call [004010FCh] ; __vbaObjSet
  loc_004916A8: push eax
  loc_004916A9: lea ecx, var_E0
  loc_004916AF: push ecx
  loc_004916B0: call [004011D4h] ; __vbaLateIdCallLd
  loc_004916B6: add esp, 00000010h
  loc_004916B9: push eax
  loc_004916BA: lea edx, var_F0
  loc_004916C0: push edx
  loc_004916C1: call [0040126Ch] ; __vbaVarCat
  loc_004916C7: push eax
  loc_004916C8: call [00401278h] ; __vbaDateVar
  loc_004916CE: sub esp, 00000008h
  loc_004916D1: fstp real8 ptr [esp]
  loc_004916D4: lea eax, var_100
  loc_004916DA: push eax
  loc_004916DB: call 004833F0h
  loc_004916E0: cmp [004DC0A8h], 00000000h
  loc_004916E7: jnz 00491705h
  loc_004916E9: push 004DC0A8h
  loc_004916EE: push 00419654h
  loc_004916F3: call [0040129Ch] ; __vbaNew2
  loc_004916F9: mov var_210, 004DC0A8h
  loc_00491703: jmp 0049170Fh
  loc_00491705: mov var_210, 004DC0A8h
  loc_0049170F: mov ecx, var_210
  loc_00491715: mov edx, [ecx]
  loc_00491717: mov var_1A0, edx
  loc_0049171D: mov var_128, 80020004h
  loc_00491727: mov var_130, 0000000Ah
  loc_00491731: lea ecx, var_130
  loc_00491737: call [00401310h] ; __vbaFreeVarg
  loc_0049173D: mov var_148, 0041D064h ; "DELETE FROM Programacao Where Data >= '"
  loc_00491747: mov var_150, 00000008h
  loc_00491751: mov var_158, 0041D0B8h ; "' and Data <= '"
  loc_0049175B: mov var_160, 00000008h
  loc_00491765: mov var_178, 0041A750h ; "'"
  loc_0049176F: mov var_180, 00000008h
  loc_00491779: lea eax, var_40
  loc_0049177C: push eax
  loc_0049177D: push FFFFFFFFh
  loc_0049177F: lea ecx, var_130
  loc_00491785: push ecx
  loc_00491786: lea edx, var_150
  loc_0049178C: push edx
  loc_0049178D: lea eax, var_90
  loc_00491793: push eax
  loc_00491794: lea ecx, var_A0
  loc_0049179A: push ecx
  loc_0049179B: call [0040126Ch] ; __vbaVarCat
  loc_004917A1: push eax
  loc_004917A2: lea edx, var_160
  loc_004917A8: push edx
  loc_004917A9: lea eax, var_B0
  loc_004917AF: push eax
  loc_004917B0: call [0040126Ch] ; __vbaVarCat
  loc_004917B6: push eax
  loc_004917B7: lea ecx, var_100
  loc_004917BD: push ecx
  loc_004917BE: lea edx, var_110
  loc_004917C4: push edx
  loc_004917C5: call [0040126Ch] ; __vbaVarCat
  loc_004917CB: push eax
  loc_004917CC: lea eax, var_180
  loc_004917D2: push eax
  loc_004917D3: lea ecx, var_120
  loc_004917D9: push ecx
  loc_004917DA: call [0040126Ch] ; __vbaVarCat
  loc_004917E0: push eax
  loc_004917E1: lea edx, var_28
  loc_004917E4: push edx
  loc_004917E5: call [00401268h] ; __vbaStrVarVal
  loc_004917EB: push eax
  loc_004917EC: mov eax, var_1A0
  loc_004917F2: mov ecx, [eax]
  loc_004917F4: mov edx, var_1A0
  loc_004917FA: push edx
  loc_004917FB: call [ecx+00000040h]
  loc_004917FE: fnclex
  loc_00491800: mov var_1A4, eax
  loc_00491806: cmp var_1A4, 00000000h
  loc_0049180D: jge 00491832h
  loc_0049180F: push 00000040h
  loc_00491811: push 00418F44h
  loc_00491816: mov eax, var_1A0
  loc_0049181C: push eax
  loc_0049181D: mov ecx, var_1A4
  loc_00491823: push ecx
  loc_00491824: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049182A: mov var_214, eax
  loc_00491830: jmp 0049183Ch
  loc_00491832: mov var_214, 00000000h
  loc_0049183C: lea ecx, var_28
  loc_0049183F: call [004013A8h] ; __vbaFreeStr
  loc_00491845: lea edx, var_40
  loc_00491848: push edx
  loc_00491849: lea eax, var_3C
  loc_0049184C: push eax
  loc_0049184D: lea ecx, var_38
  loc_00491850: push ecx
  loc_00491851: lea edx, var_34
  loc_00491854: push edx
  loc_00491855: lea eax, var_30
  loc_00491858: push eax
  loc_00491859: push 00000005h
  loc_0049185B: call [00401058h] ; __vbaFreeObjList
  loc_00491861: add esp, 00000018h
  loc_00491864: lea ecx, var_130
  loc_0049186A: push ecx
  loc_0049186B: lea edx, var_120
  loc_00491871: push edx
  loc_00491872: lea eax, var_110
  loc_00491878: push eax
  loc_00491879: lea ecx, var_100
  loc_0049187F: push ecx
  loc_00491880: lea edx, var_B0
  loc_00491886: push edx
  loc_00491887: lea eax, var_F0
  loc_0049188D: push eax
  loc_0049188E: lea ecx, var_E0
  loc_00491894: push ecx
  loc_00491895: lea edx, var_D0
  loc_0049189B: push edx
  loc_0049189C: lea eax, var_C0
  loc_004918A2: push eax
  loc_004918A3: lea ecx, var_A0
  loc_004918A9: push ecx
  loc_004918AA: lea edx, var_90
  loc_004918B0: push edx
  loc_004918B1: lea eax, var_80
  loc_004918B4: push eax
  loc_004918B5: lea ecx, var_70
  loc_004918B8: push ecx
  loc_004918B9: lea edx, var_60
  loc_004918BC: push edx
  loc_004918BD: lea eax, var_50
  loc_004918C0: push eax
  loc_004918C1: push 0000000Fh
  loc_004918C3: call [0040104Ch] ; __vbaFreeVarList
  loc_004918C9: add esp, 00000040h
  loc_004918CC: mov var_4, 0000000Dh
  loc_004918D3: lea ecx, var_30
  loc_004918D6: push ecx
  loc_004918D7: push FFFFFFFFh
  loc_004918D9: mov edx, arg_8
  loc_004918DC: mov eax, [edx+00000034h]
  loc_004918DF: mov ecx, arg_8
  loc_004918E2: mov edx, [ecx+00000034h]
  loc_004918E5: mov ecx, [edx]
  loc_004918E7: push eax
  loc_004918E8: call [ecx+0000013Ch]
  loc_004918EE: fnclex
  loc_004918F0: mov var_1A0, eax
  loc_004918F6: cmp var_1A0, 00000000h
  loc_004918FD: jge 00491925h
  loc_004918FF: push 0000013Ch
  loc_00491904: push 0041D0D8h
  loc_00491909: mov edx, arg_8
  loc_0049190C: mov eax, [edx+00000034h]
  loc_0049190F: push eax
  loc_00491910: mov ecx, var_1A0
  loc_00491916: push ecx
  loc_00491917: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049191D: mov var_218, eax
  loc_00491923: jmp 0049192Fh
  loc_00491925: mov var_218, 00000000h
  loc_0049192F: mov edx, var_30
  loc_00491932: mov var_1DC, edx
  loc_00491938: mov var_30, 00000000h
  loc_0049193F: mov eax, var_1DC
  loc_00491945: push eax
  loc_00491946: lea ecx, var_1C0
  loc_0049194C: push ecx
  loc_0049194D: call [004010FCh] ; __vbaObjSet
  loc_00491953: mov var_4, 0000000Fh
  loc_0049195A: lea edx, var_194
  loc_00491960: push edx
  loc_00491961: mov eax, var_1C0
  loc_00491967: mov ecx, [eax]
  loc_00491969: mov edx, var_1C0
  loc_0049196F: push edx
  loc_00491970: call [ecx+00000034h]
  loc_00491973: fnclex
  loc_00491975: mov var_1A0, eax
  loc_0049197B: cmp var_1A0, 00000000h
  loc_00491982: jge 004919A7h
  loc_00491984: push 00000034h
  loc_00491986: push 00419CCCh
  loc_0049198B: mov eax, var_1C0
  loc_00491991: push eax
  loc_00491992: mov ecx, var_1A0
  loc_00491998: push ecx
  loc_00491999: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049199F: mov var_21C, eax
  loc_004919A5: jmp 004919B1h
  loc_004919A7: mov var_21C, 00000000h
  loc_004919B1: lea edx, var_198
  loc_004919B7: push edx
  loc_004919B8: mov eax, var_1C0
  loc_004919BE: mov ecx, [eax]
  loc_004919C0: mov edx, var_1C0
  loc_004919C6: push edx
  loc_004919C7: call [ecx+00000050h]
  loc_004919CA: fnclex
  loc_004919CC: mov var_1A4, eax
  loc_004919D2: cmp var_1A4, 00000000h
  loc_004919D9: jge 004919FEh
  loc_004919DB: push 00000050h
  loc_004919DD: push 00419CCCh
  loc_004919E2: mov eax, var_1C0
  loc_004919E8: push eax
  loc_004919E9: mov ecx, var_1A4
  loc_004919EF: push ecx
  loc_004919F0: call [004010A8h] ; __vbaHresultCheckObj
  loc_004919F6: mov var_220, eax
  loc_004919FC: jmp 00491A08h
  loc_004919FE: mov var_220, 00000000h
  loc_00491A08: movsx edx, var_194
  loc_00491A0F: neg edx
  loc_00491A11: sbb edx, edx
  loc_00491A13: inc edx
  loc_00491A14: movsx eax, var_198
  loc_00491A1B: neg eax
  loc_00491A1D: sbb eax, eax
  loc_00491A1F: inc eax
  loc_00491A20: or edx, eax
  loc_00491A22: test edx, edx
  loc_00491A24: jz 00491A83h
  loc_00491A26: mov var_4, 00000010h
  loc_00491A2D: mov ecx, var_1C0
  loc_00491A33: mov edx, [ecx]
  loc_00491A35: mov eax, var_1C0
  loc_00491A3B: push eax
  loc_00491A3C: call [edx+00000098h]
  loc_00491A42: fnclex
  loc_00491A44: mov var_1A0, eax
  loc_00491A4A: cmp var_1A0, 00000000h
  loc_00491A51: jge 00491A79h
  loc_00491A53: push 00000098h
  loc_00491A58: push 00419CCCh
  loc_00491A5D: mov ecx, var_1C0
  loc_00491A63: push ecx
  loc_00491A64: mov edx, var_1A0
  loc_00491A6A: push edx
  loc_00491A6B: call [004010A8h] ; __vbaHresultCheckObj
  loc_00491A71: mov var_224, eax
  loc_00491A77: jmp 00491A83h
  loc_00491A79: mov var_224, 00000000h
  loc_00491A83: mov var_4, 00000013h
  loc_00491A8A: lea eax, var_194
  loc_00491A90: push eax
  loc_00491A91: mov ecx, var_1C0
  loc_00491A97: mov edx, [ecx]
  loc_00491A99: mov eax, var_1C0
  loc_00491A9F: push eax
  loc_00491AA0: call [edx+00000050h]
  loc_00491AA3: fnclex
  loc_00491AA5: mov var_1A0, eax
  loc_00491AAB: cmp var_1A0, 00000000h
  loc_00491AB2: jge 00491AD7h
  loc_00491AB4: push 00000050h
  loc_00491AB6: push 00419CCCh
  loc_00491ABB: mov ecx, var_1C0
  loc_00491AC1: push ecx
  loc_00491AC2: mov edx, var_1A0
  loc_00491AC8: push edx
  loc_00491AC9: call [004010A8h] ; __vbaHresultCheckObj
  loc_00491ACF: mov var_228, eax
  loc_00491AD5: jmp 00491AE1h
  loc_00491AD7: mov var_228, 00000000h
  loc_00491AE1: movsx eax, var_194
  loc_00491AE8: test eax, eax
  loc_00491AEA: jnz 0049395Eh
  loc_00491AF0: mov var_4, 00000015h
  loc_00491AF7: lea ecx, var_38
  loc_00491AFA: push ecx
  loc_00491AFB: mov edx, arg_8
  loc_00491AFE: mov eax, [edx+0000003Ch]
  loc_00491B01: mov ecx, arg_8
  loc_00491B04: mov edx, [ecx+0000003Ch]
  loc_00491B07: mov ecx, [edx]
  loc_00491B09: push eax
  loc_00491B0A: call [ecx+0000004Ch]
  loc_00491B0D: fnclex
  loc_00491B0F: mov var_1AC, eax
  loc_00491B15: cmp var_1AC, 00000000h
  loc_00491B1C: jge 00491B41h
  loc_00491B1E: push 0000004Ch
  loc_00491B20: push 0041C3F0h
  loc_00491B25: mov edx, arg_8
  loc_00491B28: mov eax, [edx+0000003Ch]
  loc_00491B2B: push eax
  loc_00491B2C: mov ecx, var_1AC
  loc_00491B32: push ecx
  loc_00491B33: call [004010A8h] ; __vbaHresultCheckObj
  loc_00491B39: mov var_22C, eax
  loc_00491B3F: jmp 00491B4Bh
  loc_00491B41: mov var_22C, 00000000h
  loc_00491B4B: mov edx, var_38
  loc_00491B4E: mov var_1B0, edx
  loc_00491B54: mov var_148, 0041C864h ; "Data"
  loc_00491B5E: mov var_150, 00000008h
  loc_00491B68: lea eax, var_3C
  loc_00491B6B: push eax
  loc_00491B6C: mov eax, 00000010h
  loc_00491B71: call 0040C690h ; __vbaChkstk
  loc_00491B76: mov ecx, esp
  loc_00491B78: mov edx, var_150
  loc_00491B7E: mov [ecx], edx
  loc_00491B80: mov eax, var_14C
  loc_00491B86: mov [ecx+00000004h], eax
  loc_00491B89: mov edx, var_148
  loc_00491B8F: mov [ecx+00000008h], edx
  loc_00491B92: mov eax, var_144
  loc_00491B98: mov [ecx+0000000Ch], eax
  loc_00491B9B: mov ecx, var_1B0
  loc_00491BA1: mov edx, [ecx]
  loc_00491BA3: mov eax, var_1B0
  loc_00491BA9: push eax
  loc_00491BAA: call [edx+00000030h]
  loc_00491BAD: fnclex
  loc_00491BAF: mov var_1B4, eax
  loc_00491BB5: cmp var_1B4, 00000000h
  loc_00491BBC: jge 00491BE1h
  loc_00491BBE: push 00000030h
  loc_00491BC0: push 0041C520h
  loc_00491BC5: mov ecx, var_1B0
  loc_00491BCB: push ecx
  loc_00491BCC: mov edx, var_1B4
  loc_00491BD2: push edx
  loc_00491BD3: call [004010A8h] ; __vbaHresultCheckObj
  loc_00491BD9: mov var_230, eax
  loc_00491BDF: jmp 00491BEBh
  loc_00491BE1: mov var_230, 00000000h
  loc_00491BEB: mov eax, var_3C
  loc_00491BEE: mov var_1B8, eax
  loc_00491BF4: lea ecx, var_30
  loc_00491BF7: push ecx
  loc_00491BF8: mov edx, var_1C0
  loc_00491BFE: mov eax, [edx]
  loc_00491C00: mov ecx, var_1C0
  loc_00491C06: push ecx
  loc_00491C07: call [eax+00000054h]
  loc_00491C0A: fnclex
  loc_00491C0C: mov var_1A0, eax
  loc_00491C12: cmp var_1A0, 00000000h
  loc_00491C19: jge 00491C3Eh
  loc_00491C1B: push 00000054h
  loc_00491C1D: push 00419CCCh
  loc_00491C22: mov edx, var_1C0
  loc_00491C28: push edx
  loc_00491C29: mov eax, var_1A0
  loc_00491C2F: push eax
  loc_00491C30: call [004010A8h] ; __vbaHresultCheckObj
  loc_00491C36: mov var_234, eax
  loc_00491C3C: jmp 00491C48h
  loc_00491C3E: mov var_234, 00000000h
  loc_00491C48: mov ecx, var_30
  loc_00491C4B: mov var_1A4, ecx
  loc_00491C51: mov var_138, 0041D0ECh ; "data"
  loc_00491C5B: mov var_140, 00000008h
  loc_00491C65: lea edx, var_34
  loc_00491C68: push edx
  loc_00491C69: mov eax, 00000010h
  loc_00491C6E: call 0040C690h ; __vbaChkstk
  loc_00491C73: mov eax, esp
  loc_00491C75: mov ecx, var_140
  loc_00491C7B: mov [eax], ecx
  loc_00491C7D: mov edx, var_13C
  loc_00491C83: mov [eax+00000004h], edx
  loc_00491C86: mov ecx, var_138
  loc_00491C8C: mov [eax+00000008h], ecx
  loc_00491C8F: mov edx, var_134
  loc_00491C95: mov [eax+0000000Ch], edx
  loc_00491C98: mov eax, var_1A4
  loc_00491C9E: mov ecx, [eax]
  loc_00491CA0: mov edx, var_1A4
  loc_00491CA6: push edx
  loc_00491CA7: call [ecx+00000028h]
  loc_00491CAA: fnclex
  loc_00491CAC: mov var_1A8, eax
  loc_00491CB2: cmp var_1A8, 00000000h
  loc_00491CB9: jge 00491CDEh
  loc_00491CBB: push 00000028h
  loc_00491CBD: push 00419D9Ch
  loc_00491CC2: mov eax, var_1A4
  loc_00491CC8: push eax
  loc_00491CC9: mov ecx, var_1A8
  loc_00491CCF: push ecx
  loc_00491CD0: call [004010A8h] ; __vbaHresultCheckObj
  loc_00491CD6: mov var_238, eax
  loc_00491CDC: jmp 00491CE8h
  loc_00491CDE: mov var_238, 00000000h
  loc_00491CE8: mov edx, var_34
  loc_00491CEB: mov var_1E0, edx
  loc_00491CF1: mov var_34, 00000000h
  loc_00491CF8: mov eax, var_1E0
  loc_00491CFE: mov var_48, eax
  loc_00491D01: mov var_50, 00000009h
  loc_00491D08: mov eax, 00000010h
  loc_00491D0D: call 0040C690h ; __vbaChkstk
  loc_00491D12: mov ecx, esp
  loc_00491D14: mov edx, var_50
  loc_00491D17: mov [ecx], edx
  loc_00491D19: mov eax, var_4C
  loc_00491D1C: mov [ecx+00000004h], eax
  loc_00491D1F: mov edx, var_48
  loc_00491D22: mov [ecx+00000008h], edx
  loc_00491D25: mov eax, var_44
  loc_00491D28: mov [ecx+0000000Ch], eax
  loc_00491D2B: mov ecx, var_1B8
  loc_00491D31: mov edx, [ecx]
  loc_00491D33: mov eax, var_1B8
  loc_00491D39: push eax
  loc_00491D3A: call [edx+0000002Ch]
  loc_00491D3D: fnclex
  loc_00491D3F: mov var_1BC, eax
  loc_00491D45: cmp var_1BC, 00000000h
  loc_00491D4C: jge 00491D71h
  loc_00491D4E: push 0000002Ch
  loc_00491D50: push 0041C530h
  loc_00491D55: mov ecx, var_1B8
  loc_00491D5B: push ecx
  loc_00491D5C: mov edx, var_1BC
  loc_00491D62: push edx
  loc_00491D63: call [004010A8h] ; __vbaHresultCheckObj
  loc_00491D69: mov var_23C, eax
  loc_00491D6F: jmp 00491D7Bh
  loc_00491D71: mov var_23C, 00000000h
  loc_00491D7B: lea eax, var_3C
  loc_00491D7E: push eax
  loc_00491D7F: lea ecx, var_38
  loc_00491D82: push ecx
  loc_00491D83: lea edx, var_30
  loc_00491D86: push edx
  loc_00491D87: push 00000003h
  loc_00491D89: call [00401058h] ; __vbaFreeObjList
  loc_00491D8F: add esp, 00000010h
  loc_00491D92: lea ecx, var_50
  loc_00491D95: call [00401034h] ; __vbaFreeVar
  loc_00491D9B: mov var_4, 00000017h
  loc_00491DA2: lea eax, var_38
  loc_00491DA5: push eax
  loc_00491DA6: mov ecx, arg_8
  loc_00491DA9: mov edx, [ecx+0000003Ch]
  loc_00491DAC: mov eax, arg_8
  loc_00491DAF: mov ecx, [eax+0000003Ch]
  loc_00491DB2: mov eax, [ecx]
  loc_00491DB4: push edx
  loc_00491DB5: call [eax+0000004Ch]
  loc_00491DB8: fnclex
  loc_00491DBA: mov var_1AC, eax
  loc_00491DC0: cmp var_1AC, 00000000h
  loc_00491DC7: jge 00491DECh
  loc_00491DC9: push 0000004Ch
  loc_00491DCB: push 0041C3F0h
  loc_00491DD0: mov ecx, arg_8
  loc_00491DD3: mov edx, [ecx+0000003Ch]
  loc_00491DD6: push edx
  loc_00491DD7: mov eax, var_1AC
  loc_00491DDD: push eax
  loc_00491DDE: call [004010A8h] ; __vbaHresultCheckObj
  loc_00491DE4: mov var_240, eax
  loc_00491DEA: jmp 00491DF6h
  loc_00491DEC: mov var_240, 00000000h
  loc_00491DF6: mov ecx, var_38
  loc_00491DF9: mov var_1B0, ecx
  loc_00491DFF: mov var_148, 00419D84h ; "Vl_Cartela"
  loc_00491E09: mov var_150, 00000008h
  loc_00491E13: lea edx, var_3C
  loc_00491E16: push edx
  loc_00491E17: mov eax, 00000010h
  loc_00491E1C: call 0040C690h ; __vbaChkstk
  loc_00491E21: mov eax, esp
  loc_00491E23: mov ecx, var_150
  loc_00491E29: mov [eax], ecx
  loc_00491E2B: mov edx, var_14C
  loc_00491E31: mov [eax+00000004h], edx
  loc_00491E34: mov ecx, var_148
  loc_00491E3A: mov [eax+00000008h], ecx
  loc_00491E3D: mov edx, var_144
  loc_00491E43: mov [eax+0000000Ch], edx
  loc_00491E46: mov eax, var_1B0
  loc_00491E4C: mov ecx, [eax]
  loc_00491E4E: mov edx, var_1B0
  loc_00491E54: push edx
  loc_00491E55: call [ecx+00000030h]
  loc_00491E58: fnclex
  loc_00491E5A: mov var_1B4, eax
  loc_00491E60: cmp var_1B4, 00000000h
  loc_00491E67: jge 00491E8Ch
  loc_00491E69: push 00000030h
  loc_00491E6B: push 0041C520h
  loc_00491E70: mov eax, var_1B0
  loc_00491E76: push eax
  loc_00491E77: mov ecx, var_1B4
  loc_00491E7D: push ecx
  loc_00491E7E: call [004010A8h] ; __vbaHresultCheckObj
  loc_00491E84: mov var_244, eax
  loc_00491E8A: jmp 00491E96h
  loc_00491E8C: mov var_244, 00000000h
  loc_00491E96: mov edx, var_3C
  loc_00491E99: mov var_1B8, edx
  loc_00491E9F: lea eax, var_30
  loc_00491EA2: push eax
  loc_00491EA3: mov ecx, var_1C0
  loc_00491EA9: mov edx, [ecx]
  loc_00491EAB: mov eax, var_1C0
  loc_00491EB1: push eax
  loc_00491EB2: call [edx+00000054h]
  loc_00491EB5: fnclex
  loc_00491EB7: mov var_1A0, eax
  loc_00491EBD: cmp var_1A0, 00000000h
  loc_00491EC4: jge 00491EE9h
  loc_00491EC6: push 00000054h
  loc_00491EC8: push 00419CCCh
  loc_00491ECD: mov ecx, var_1C0
  loc_00491ED3: push ecx
  loc_00491ED4: mov edx, var_1A0
  loc_00491EDA: push edx
  loc_00491EDB: call [004010A8h] ; __vbaHresultCheckObj
  loc_00491EE1: mov var_248, eax
  loc_00491EE7: jmp 00491EF3h
  loc_00491EE9: mov var_248, 00000000h
  loc_00491EF3: mov eax, var_30
  loc_00491EF6: mov var_1A4, eax
  loc_00491EFC: mov var_138, 00419D84h ; "Vl_Cartela"
  loc_00491F06: mov var_140, 00000008h
  loc_00491F10: lea ecx, var_34
  loc_00491F13: push ecx
  loc_00491F14: mov eax, 00000010h
  loc_00491F19: call 0040C690h ; __vbaChkstk
  loc_00491F1E: mov edx, esp
  loc_00491F20: mov eax, var_140
  loc_00491F26: mov [edx], eax
  loc_00491F28: mov ecx, var_13C
  loc_00491F2E: mov [edx+00000004h], ecx
  loc_00491F31: mov eax, var_138
  loc_00491F37: mov [edx+00000008h], eax
  loc_00491F3A: mov ecx, var_134
  loc_00491F40: mov [edx+0000000Ch], ecx
  loc_00491F43: mov edx, var_1A4
  loc_00491F49: mov eax, [edx]
  loc_00491F4B: mov ecx, var_1A4
  loc_00491F51: push ecx
  loc_00491F52: call [eax+00000028h]
  loc_00491F55: fnclex
  loc_00491F57: mov var_1A8, eax
  loc_00491F5D: cmp var_1A8, 00000000h
  loc_00491F64: jge 00491F89h
  loc_00491F66: push 00000028h
  loc_00491F68: push 00419D9Ch
  loc_00491F6D: mov edx, var_1A4
  loc_00491F73: push edx
  loc_00491F74: mov eax, var_1A8
  loc_00491F7A: push eax
  loc_00491F7B: call [004010A8h] ; __vbaHresultCheckObj
  loc_00491F81: mov var_24C, eax
  loc_00491F87: jmp 00491F93h
  loc_00491F89: mov var_24C, 00000000h
  loc_00491F93: mov ecx, var_34
  loc_00491F96: mov var_1E4, ecx
  loc_00491F9C: mov var_34, 00000000h
  loc_00491FA3: mov edx, var_1E4
  loc_00491FA9: mov var_48, edx
  loc_00491FAC: mov var_50, 00000009h
  loc_00491FB3: mov eax, 00000010h
  loc_00491FB8: call 0040C690h ; __vbaChkstk
  loc_00491FBD: mov eax, esp
  loc_00491FBF: mov ecx, var_50
  loc_00491FC2: mov [eax], ecx
  loc_00491FC4: mov edx, var_4C
  loc_00491FC7: mov [eax+00000004h], edx
  loc_00491FCA: mov ecx, var_48
  loc_00491FCD: mov [eax+00000008h], ecx
  loc_00491FD0: mov edx, var_44
  loc_00491FD3: mov [eax+0000000Ch], edx
  loc_00491FD6: mov eax, var_1B8
  loc_00491FDC: mov ecx, [eax]
  loc_00491FDE: mov edx, var_1B8
  loc_00491FE4: push edx
  loc_00491FE5: call [ecx+0000002Ch]
  loc_00491FE8: fnclex
  loc_00491FEA: mov var_1BC, eax
  loc_00491FF0: cmp var_1BC, 00000000h
  loc_00491FF7: jge 0049201Ch
  loc_00491FF9: push 0000002Ch
  loc_00491FFB: push 0041C530h
  loc_00492000: mov eax, var_1B8
  loc_00492006: push eax
  loc_00492007: mov ecx, var_1BC
  loc_0049200D: push ecx
  loc_0049200E: call [004010A8h] ; __vbaHresultCheckObj
  loc_00492014: mov var_250, eax
  loc_0049201A: jmp 00492026h
  loc_0049201C: mov var_250, 00000000h
  loc_00492026: lea edx, var_3C
  loc_00492029: push edx
  loc_0049202A: lea eax, var_38
  loc_0049202D: push eax
  loc_0049202E: lea ecx, var_30
  loc_00492031: push ecx
  loc_00492032: push 00000003h
  loc_00492034: call [00401058h] ; __vbaFreeObjList
  loc_0049203A: add esp, 00000010h
  loc_0049203D: lea ecx, var_50
  loc_00492040: call [00401034h] ; __vbaFreeVar
  loc_00492046: mov var_4, 00000019h
  loc_0049204D: lea edx, var_38
  loc_00492050: push edx
  loc_00492051: mov eax, arg_8
  loc_00492054: mov ecx, [eax+0000003Ch]
  loc_00492057: mov edx, arg_8
  loc_0049205A: mov eax, [edx+0000003Ch]
  loc_0049205D: mov edx, [eax]
  loc_0049205F: push ecx
  loc_00492060: call [edx+0000004Ch]
  loc_00492063: fnclex
  loc_00492065: mov var_1AC, eax
  loc_0049206B: cmp var_1AC, 00000000h
  loc_00492072: jge 00492097h
  loc_00492074: push 0000004Ch
  loc_00492076: push 0041C3F0h
  loc_0049207B: mov eax, arg_8
  loc_0049207E: mov ecx, [eax+0000003Ch]
  loc_00492081: push ecx
  loc_00492082: mov edx, var_1AC
  loc_00492088: push edx
  loc_00492089: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049208F: mov var_254, eax
  loc_00492095: jmp 004920A1h
  loc_00492097: mov var_254, 00000000h
  loc_004920A1: mov eax, var_38
  loc_004920A4: mov var_1B0, eax
  loc_004920AA: mov var_148, 00419DC0h ; "Vl_Serie"
  loc_004920B4: mov var_150, 00000008h
  loc_004920BE: lea ecx, var_3C
  loc_004920C1: push ecx
  loc_004920C2: mov eax, 00000010h
  loc_004920C7: call 0040C690h ; __vbaChkstk
  loc_004920CC: mov edx, esp
  loc_004920CE: mov eax, var_150
  loc_004920D4: mov [edx], eax
  loc_004920D6: mov ecx, var_14C
  loc_004920DC: mov [edx+00000004h], ecx
  loc_004920DF: mov eax, var_148
  loc_004920E5: mov [edx+00000008h], eax
  loc_004920E8: mov ecx, var_144
  loc_004920EE: mov [edx+0000000Ch], ecx
  loc_004920F1: mov edx, var_1B0
  loc_004920F7: mov eax, [edx]
  loc_004920F9: mov ecx, var_1B0
  loc_004920FF: push ecx
  loc_00492100: call [eax+00000030h]
  loc_00492103: fnclex
  loc_00492105: mov var_1B4, eax
  loc_0049210B: cmp var_1B4, 00000000h
  loc_00492112: jge 00492137h
  loc_00492114: push 00000030h
  loc_00492116: push 0041C520h
  loc_0049211B: mov edx, var_1B0
  loc_00492121: push edx
  loc_00492122: mov eax, var_1B4
  loc_00492128: push eax
  loc_00492129: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049212F: mov var_258, eax
  loc_00492135: jmp 00492141h
  loc_00492137: mov var_258, 00000000h
  loc_00492141: mov ecx, var_3C
  loc_00492144: mov var_1B8, ecx
  loc_0049214A: lea edx, var_30
  loc_0049214D: push edx
  loc_0049214E: mov eax, var_1C0
  loc_00492154: mov ecx, [eax]
  loc_00492156: mov edx, var_1C0
  loc_0049215C: push edx
  loc_0049215D: call [ecx+00000054h]
  loc_00492160: fnclex
  loc_00492162: mov var_1A0, eax
  loc_00492168: cmp var_1A0, 00000000h
  loc_0049216F: jge 00492194h
  loc_00492171: push 00000054h
  loc_00492173: push 00419CCCh
  loc_00492178: mov eax, var_1C0
  loc_0049217E: push eax
  loc_0049217F: mov ecx, var_1A0
  loc_00492185: push ecx
  loc_00492186: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049218C: mov var_25C, eax
  loc_00492192: jmp 0049219Eh
  loc_00492194: mov var_25C, 00000000h
  loc_0049219E: mov edx, var_30
  loc_004921A1: mov var_1A4, edx
  loc_004921A7: mov var_138, 00419DC0h ; "Vl_Serie"
  loc_004921B1: mov var_140, 00000008h
  loc_004921BB: lea eax, var_34
  loc_004921BE: push eax
  loc_004921BF: mov eax, 00000010h
  loc_004921C4: call 0040C690h ; __vbaChkstk
  loc_004921C9: mov ecx, esp
  loc_004921CB: mov edx, var_140
  loc_004921D1: mov [ecx], edx
  loc_004921D3: mov eax, var_13C
  loc_004921D9: mov [ecx+00000004h], eax
  loc_004921DC: mov edx, var_138
  loc_004921E2: mov [ecx+00000008h], edx
  loc_004921E5: mov eax, var_134
  loc_004921EB: mov [ecx+0000000Ch], eax
  loc_004921EE: mov ecx, var_1A4
  loc_004921F4: mov edx, [ecx]
  loc_004921F6: mov eax, var_1A4
  loc_004921FC: push eax
  loc_004921FD: call [edx+00000028h]
  loc_00492200: fnclex
  loc_00492202: mov var_1A8, eax
  loc_00492208: cmp var_1A8, 00000000h
  loc_0049220F: jge 00492234h
  loc_00492211: push 00000028h
  loc_00492213: push 00419D9Ch
  loc_00492218: mov ecx, var_1A4
  loc_0049221E: push ecx
  loc_0049221F: mov edx, var_1A8
  loc_00492225: push edx
  loc_00492226: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049222C: mov var_260, eax
  loc_00492232: jmp 0049223Eh
  loc_00492234: mov var_260, 00000000h
  loc_0049223E: mov eax, var_34
  loc_00492241: mov var_1E8, eax
  loc_00492247: mov var_34, 00000000h
  loc_0049224E: mov ecx, var_1E8
  loc_00492254: mov var_48, ecx
  loc_00492257: mov var_50, 00000009h
  loc_0049225E: mov eax, 00000010h
  loc_00492263: call 0040C690h ; __vbaChkstk
  loc_00492268: mov edx, esp
  loc_0049226A: mov eax, var_50
  loc_0049226D: mov [edx], eax
  loc_0049226F: mov ecx, var_4C
  loc_00492272: mov [edx+00000004h], ecx
  loc_00492275: mov eax, var_48
  loc_00492278: mov [edx+00000008h], eax
  loc_0049227B: mov ecx, var_44
  loc_0049227E: mov [edx+0000000Ch], ecx
  loc_00492281: mov edx, var_1B8
  loc_00492287: mov eax, [edx]
  loc_00492289: mov ecx, var_1B8
  loc_0049228F: push ecx
  loc_00492290: call [eax+0000002Ch]
  loc_00492293: fnclex
  loc_00492295: mov var_1BC, eax
  loc_0049229B: cmp var_1BC, 00000000h
  loc_004922A2: jge 004922C7h
  loc_004922A4: push 0000002Ch
  loc_004922A6: push 0041C530h
  loc_004922AB: mov edx, var_1B8
  loc_004922B1: push edx
  loc_004922B2: mov eax, var_1BC
  loc_004922B8: push eax
  loc_004922B9: call [004010A8h] ; __vbaHresultCheckObj
  loc_004922BF: mov var_264, eax
  loc_004922C5: jmp 004922D1h
  loc_004922C7: mov var_264, 00000000h
  loc_004922D1: lea ecx, var_3C
  loc_004922D4: push ecx
  loc_004922D5: lea edx, var_38
  loc_004922D8: push edx
  loc_004922D9: lea eax, var_30
  loc_004922DC: push eax
  loc_004922DD: push 00000003h
  loc_004922DF: call [00401058h] ; __vbaFreeObjList
  loc_004922E5: add esp, 00000010h
  loc_004922E8: lea ecx, var_50
  loc_004922EB: call [00401034h] ; __vbaFreeVar
  loc_004922F1: mov var_4, 0000001Bh
  loc_004922F8: lea ecx, var_38
  loc_004922FB: push ecx
  loc_004922FC: mov edx, arg_8
  loc_004922FF: mov eax, [edx+0000003Ch]
  loc_00492302: mov ecx, arg_8
  loc_00492305: mov edx, [ecx+0000003Ch]
  loc_00492308: mov ecx, [edx]
  loc_0049230A: push eax
  loc_0049230B: call [ecx+0000004Ch]
  loc_0049230E: fnclex
  loc_00492310: mov var_1AC, eax
  loc_00492316: cmp var_1AC, 00000000h
  loc_0049231D: jge 00492342h
  loc_0049231F: push 0000004Ch
  loc_00492321: push 0041C3F0h
  loc_00492326: mov edx, arg_8
  loc_00492329: mov eax, [edx+0000003Ch]
  loc_0049232C: push eax
  loc_0049232D: mov ecx, var_1AC
  loc_00492333: push ecx
  loc_00492334: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049233A: mov var_268, eax
  loc_00492340: jmp 0049234Ch
  loc_00492342: mov var_268, 00000000h
  loc_0049234C: mov edx, var_38
  loc_0049234F: mov var_1B0, edx
  loc_00492355: mov var_148, 00419DF4h ; "Vl_Linha"
  loc_0049235F: mov var_150, 00000008h
  loc_00492369: lea eax, var_3C
  loc_0049236C: push eax
  loc_0049236D: mov eax, 00000010h
  loc_00492372: call 0040C690h ; __vbaChkstk
  loc_00492377: mov ecx, esp
  loc_00492379: mov edx, var_150
  loc_0049237F: mov [ecx], edx
  loc_00492381: mov eax, var_14C
  loc_00492387: mov [ecx+00000004h], eax
  loc_0049238A: mov edx, var_148
  loc_00492390: mov [ecx+00000008h], edx
  loc_00492393: mov eax, var_144
  loc_00492399: mov [ecx+0000000Ch], eax
  loc_0049239C: mov ecx, var_1B0
  loc_004923A2: mov edx, [ecx]
  loc_004923A4: mov eax, var_1B0
  loc_004923AA: push eax
  loc_004923AB: call [edx+00000030h]
  loc_004923AE: fnclex
  loc_004923B0: mov var_1B4, eax
  loc_004923B6: cmp var_1B4, 00000000h
  loc_004923BD: jge 004923E2h
  loc_004923BF: push 00000030h
  loc_004923C1: push 0041C520h
  loc_004923C6: mov ecx, var_1B0
  loc_004923CC: push ecx
  loc_004923CD: mov edx, var_1B4
  loc_004923D3: push edx
  loc_004923D4: call [004010A8h] ; __vbaHresultCheckObj
  loc_004923DA: mov var_26C, eax
  loc_004923E0: jmp 004923ECh
  loc_004923E2: mov var_26C, 00000000h
  loc_004923EC: mov eax, var_3C
  loc_004923EF: mov var_1B8, eax
  loc_004923F5: lea ecx, var_30
  loc_004923F8: push ecx
  loc_004923F9: mov edx, var_1C0
  loc_004923FF: mov eax, [edx]
  loc_00492401: mov ecx, var_1C0
  loc_00492407: push ecx
  loc_00492408: call [eax+00000054h]
  loc_0049240B: fnclex
  loc_0049240D: mov var_1A0, eax
  loc_00492413: cmp var_1A0, 00000000h
  loc_0049241A: jge 0049243Fh
  loc_0049241C: push 00000054h
  loc_0049241E: push 00419CCCh
  loc_00492423: mov edx, var_1C0
  loc_00492429: push edx
  loc_0049242A: mov eax, var_1A0
  loc_00492430: push eax
  loc_00492431: call [004010A8h] ; __vbaHresultCheckObj
  loc_00492437: mov var_270, eax
  loc_0049243D: jmp 00492449h
  loc_0049243F: mov var_270, 00000000h
  loc_00492449: mov ecx, var_30
  loc_0049244C: mov var_1A4, ecx
  loc_00492452: mov var_138, 00419DF4h ; "Vl_Linha"
  loc_0049245C: mov var_140, 00000008h
  loc_00492466: lea edx, var_34
  loc_00492469: push edx
  loc_0049246A: mov eax, 00000010h
  loc_0049246F: call 0040C690h ; __vbaChkstk
  loc_00492474: mov eax, esp
  loc_00492476: mov ecx, var_140
  loc_0049247C: mov [eax], ecx
  loc_0049247E: mov edx, var_13C
  loc_00492484: mov [eax+00000004h], edx
  loc_00492487: mov ecx, var_138
  loc_0049248D: mov [eax+00000008h], ecx
  loc_00492490: mov edx, var_134
  loc_00492496: mov [eax+0000000Ch], edx
  loc_00492499: mov eax, var_1A4
  loc_0049249F: mov ecx, [eax]
  loc_004924A1: mov edx, var_1A4
  loc_004924A7: push edx
  loc_004924A8: call [ecx+00000028h]
  loc_004924AB: fnclex
  loc_004924AD: mov var_1A8, eax
  loc_004924B3: cmp var_1A8, 00000000h
  loc_004924BA: jge 004924DFh
  loc_004924BC: push 00000028h
  loc_004924BE: push 00419D9Ch
  loc_004924C3: mov eax, var_1A4
  loc_004924C9: push eax
  loc_004924CA: mov ecx, var_1A8
  loc_004924D0: push ecx
  loc_004924D1: call [004010A8h] ; __vbaHresultCheckObj
  loc_004924D7: mov var_274, eax
  loc_004924DD: jmp 004924E9h
  loc_004924DF: mov var_274, 00000000h
  loc_004924E9: mov edx, var_34
  loc_004924EC: mov var_1EC, edx
  loc_004924F2: mov var_34, 00000000h
  loc_004924F9: mov eax, var_1EC
  loc_004924FF: mov var_48, eax
  loc_00492502: mov var_50, 00000009h
  loc_00492509: mov eax, 00000010h
  loc_0049250E: call 0040C690h ; __vbaChkstk
  loc_00492513: mov ecx, esp
  loc_00492515: mov edx, var_50
  loc_00492518: mov [ecx], edx
  loc_0049251A: mov eax, var_4C
  loc_0049251D: mov [ecx+00000004h], eax
  loc_00492520: mov edx, var_48
  loc_00492523: mov [ecx+00000008h], edx
  loc_00492526: mov eax, var_44
  loc_00492529: mov [ecx+0000000Ch], eax
  loc_0049252C: mov ecx, var_1B8
  loc_00492532: mov edx, [ecx]
  loc_00492534: mov eax, var_1B8
  loc_0049253A: push eax
  loc_0049253B: call [edx+0000002Ch]
  loc_0049253E: fnclex
  loc_00492540: mov var_1BC, eax
  loc_00492546: cmp var_1BC, 00000000h
  loc_0049254D: jge 00492572h
  loc_0049254F: push 0000002Ch
  loc_00492551: push 0041C530h
  loc_00492556: mov ecx, var_1B8
  loc_0049255C: push ecx
  loc_0049255D: mov edx, var_1BC
  loc_00492563: push edx
  loc_00492564: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049256A: mov var_278, eax
  loc_00492570: jmp 0049257Ch
  loc_00492572: mov var_278, 00000000h
  loc_0049257C: lea eax, var_3C
  loc_0049257F: push eax
  loc_00492580: lea ecx, var_38
  loc_00492583: push ecx
  loc_00492584: lea edx, var_30
  loc_00492587: push edx
  loc_00492588: push 00000003h
  loc_0049258A: call [00401058h] ; __vbaFreeObjList
  loc_00492590: add esp, 00000010h
  loc_00492593: lea ecx, var_50
  loc_00492596: call [00401034h] ; __vbaFreeVar
  loc_0049259C: mov var_4, 0000001Dh
  loc_004925A3: lea eax, var_38
  loc_004925A6: push eax
  loc_004925A7: mov ecx, arg_8
  loc_004925AA: mov edx, [ecx+0000003Ch]
  loc_004925AD: mov eax, arg_8
  loc_004925B0: mov ecx, [eax+0000003Ch]
  loc_004925B3: mov eax, [ecx]
  loc_004925B5: push edx
  loc_004925B6: call [eax+0000004Ch]
  loc_004925B9: fnclex
  loc_004925BB: mov var_1AC, eax
  loc_004925C1: cmp var_1AC, 00000000h
  loc_004925C8: jge 004925EDh
  loc_004925CA: push 0000004Ch
  loc_004925CC: push 0041C3F0h
  loc_004925D1: mov ecx, arg_8
  loc_004925D4: mov edx, [ecx+0000003Ch]
  loc_004925D7: push edx
  loc_004925D8: mov eax, var_1AC
  loc_004925DE: push eax
  loc_004925DF: call [004010A8h] ; __vbaHresultCheckObj
  loc_004925E5: mov var_27C, eax
  loc_004925EB: jmp 004925F7h
  loc_004925ED: mov var_27C, 00000000h
  loc_004925F7: mov ecx, var_38
  loc_004925FA: mov var_1B0, ecx
  loc_00492600: mov var_148, 00419E0Ch ; "Vl_Bingo"
  loc_0049260A: mov var_150, 00000008h
  loc_00492614: lea edx, var_3C
  loc_00492617: push edx
  loc_00492618: mov eax, 00000010h
  loc_0049261D: call 0040C690h ; __vbaChkstk
  loc_00492622: mov eax, esp
  loc_00492624: mov ecx, var_150
  loc_0049262A: mov [eax], ecx
  loc_0049262C: mov edx, var_14C
  loc_00492632: mov [eax+00000004h], edx
  loc_00492635: mov ecx, var_148
  loc_0049263B: mov [eax+00000008h], ecx
  loc_0049263E: mov edx, var_144
  loc_00492644: mov [eax+0000000Ch], edx
  loc_00492647: mov eax, var_1B0
  loc_0049264D: mov ecx, [eax]
  loc_0049264F: mov edx, var_1B0
  loc_00492655: push edx
  loc_00492656: call [ecx+00000030h]
  loc_00492659: fnclex
  loc_0049265B: mov var_1B4, eax
  loc_00492661: cmp var_1B4, 00000000h
  loc_00492668: jge 0049268Dh
  loc_0049266A: push 00000030h
  loc_0049266C: push 0041C520h
  loc_00492671: mov eax, var_1B0
  loc_00492677: push eax
  loc_00492678: mov ecx, var_1B4
  loc_0049267E: push ecx
  loc_0049267F: call [004010A8h] ; __vbaHresultCheckObj
  loc_00492685: mov var_280, eax
  loc_0049268B: jmp 00492697h
  loc_0049268D: mov var_280, 00000000h
  loc_00492697: mov edx, var_3C
  loc_0049269A: mov var_1B8, edx
  loc_004926A0: lea eax, var_30
  loc_004926A3: push eax
  loc_004926A4: mov ecx, var_1C0
  loc_004926AA: mov edx, [ecx]
  loc_004926AC: mov eax, var_1C0
  loc_004926B2: push eax
  loc_004926B3: call [edx+00000054h]
  loc_004926B6: fnclex
  loc_004926B8: mov var_1A0, eax
  loc_004926BE: cmp var_1A0, 00000000h
  loc_004926C5: jge 004926EAh
  loc_004926C7: push 00000054h
  loc_004926C9: push 00419CCCh
  loc_004926CE: mov ecx, var_1C0
  loc_004926D4: push ecx
  loc_004926D5: mov edx, var_1A0
  loc_004926DB: push edx
  loc_004926DC: call [004010A8h] ; __vbaHresultCheckObj
  loc_004926E2: mov var_284, eax
  loc_004926E8: jmp 004926F4h
  loc_004926EA: mov var_284, 00000000h
  loc_004926F4: mov eax, var_30
  loc_004926F7: mov var_1A4, eax
  loc_004926FD: mov var_138, 00419E0Ch ; "Vl_Bingo"
  loc_00492707: mov var_140, 00000008h
  loc_00492711: lea ecx, var_34
  loc_00492714: push ecx
  loc_00492715: mov eax, 00000010h
  loc_0049271A: call 0040C690h ; __vbaChkstk
  loc_0049271F: mov edx, esp
  loc_00492721: mov eax, var_140
  loc_00492727: mov [edx], eax
  loc_00492729: mov ecx, var_13C
  loc_0049272F: mov [edx+00000004h], ecx
  loc_00492732: mov eax, var_138
  loc_00492738: mov [edx+00000008h], eax
  loc_0049273B: mov ecx, var_134
  loc_00492741: mov [edx+0000000Ch], ecx
  loc_00492744: mov edx, var_1A4
  loc_0049274A: mov eax, [edx]
  loc_0049274C: mov ecx, var_1A4
  loc_00492752: push ecx
  loc_00492753: call [eax+00000028h]
  loc_00492756: fnclex
  loc_00492758: mov var_1A8, eax
  loc_0049275E: cmp var_1A8, 00000000h
  loc_00492765: jge 0049278Ah
  loc_00492767: push 00000028h
  loc_00492769: push 00419D9Ch
  loc_0049276E: mov edx, var_1A4
  loc_00492774: push edx
  loc_00492775: mov eax, var_1A8
  loc_0049277B: push eax
  loc_0049277C: call [004010A8h] ; __vbaHresultCheckObj
  loc_00492782: mov var_288, eax
  loc_00492788: jmp 00492794h
  loc_0049278A: mov var_288, 00000000h
  loc_00492794: mov ecx, var_34
  loc_00492797: mov var_1F0, ecx
  loc_0049279D: mov var_34, 00000000h
  loc_004927A4: mov edx, var_1F0
  loc_004927AA: mov var_48, edx
  loc_004927AD: mov var_50, 00000009h
  loc_004927B4: mov eax, 00000010h
  loc_004927B9: call 0040C690h ; __vbaChkstk
  loc_004927BE: mov eax, esp
  loc_004927C0: mov ecx, var_50
  loc_004927C3: mov [eax], ecx
  loc_004927C5: mov edx, var_4C
  loc_004927C8: mov [eax+00000004h], edx
  loc_004927CB: mov ecx, var_48
  loc_004927CE: mov [eax+00000008h], ecx
  loc_004927D1: mov edx, var_44
  loc_004927D4: mov [eax+0000000Ch], edx
  loc_004927D7: mov eax, var_1B8
  loc_004927DD: mov ecx, [eax]
  loc_004927DF: mov edx, var_1B8
  loc_004927E5: push edx
  loc_004927E6: call [ecx+0000002Ch]
  loc_004927E9: fnclex
  loc_004927EB: mov var_1BC, eax
  loc_004927F1: cmp var_1BC, 00000000h
  loc_004927F8: jge 0049281Dh
  loc_004927FA: push 0000002Ch
  loc_004927FC: push 0041C530h
  loc_00492801: mov eax, var_1B8
  loc_00492807: push eax
  loc_00492808: mov ecx, var_1BC
  loc_0049280E: push ecx
  loc_0049280F: call [004010A8h] ; __vbaHresultCheckObj
  loc_00492815: mov var_28C, eax
  loc_0049281B: jmp 00492827h
  loc_0049281D: mov var_28C, 00000000h
  loc_00492827: lea edx, var_3C
  loc_0049282A: push edx
  loc_0049282B: lea eax, var_38
  loc_0049282E: push eax
  loc_0049282F: lea ecx, var_30
  loc_00492832: push ecx
  loc_00492833: push 00000003h
  loc_00492835: call [00401058h] ; __vbaFreeObjList
  loc_0049283B: add esp, 00000010h
  loc_0049283E: lea ecx, var_50
  loc_00492841: call [00401034h] ; __vbaFreeVar
  loc_00492847: mov var_4, 0000001Fh
  loc_0049284E: lea edx, var_38
  loc_00492851: push edx
  loc_00492852: mov eax, arg_8
  loc_00492855: mov ecx, [eax+0000003Ch]
  loc_00492858: mov edx, arg_8
  loc_0049285B: mov eax, [edx+0000003Ch]
  loc_0049285E: mov edx, [eax]
  loc_00492860: push ecx
  loc_00492861: call [edx+0000004Ch]
  loc_00492864: fnclex
  loc_00492866: mov var_1AC, eax
  loc_0049286C: cmp var_1AC, 00000000h
  loc_00492873: jge 00492898h
  loc_00492875: push 0000004Ch
  loc_00492877: push 0041C3F0h
  loc_0049287C: mov eax, arg_8
  loc_0049287F: mov ecx, [eax+0000003Ch]
  loc_00492882: push ecx
  loc_00492883: mov edx, var_1AC
  loc_00492889: push edx
  loc_0049288A: call [004010A8h] ; __vbaHresultCheckObj
  loc_00492890: mov var_290, eax
  loc_00492896: jmp 004928A2h
  loc_00492898: mov var_290, 00000000h
  loc_004928A2: mov eax, var_38
  loc_004928A5: mov var_1B0, eax
  loc_004928AB: mov var_148, 00419E64h ; "Qt_BolaMaxima"
  loc_004928B5: mov var_150, 00000008h
  loc_004928BF: lea ecx, var_3C
  loc_004928C2: push ecx
  loc_004928C3: mov eax, 00000010h
  loc_004928C8: call 0040C690h ; __vbaChkstk
  loc_004928CD: mov edx, esp
  loc_004928CF: mov eax, var_150
  loc_004928D5: mov [edx], eax
  loc_004928D7: mov ecx, var_14C
  loc_004928DD: mov [edx+00000004h], ecx
  loc_004928E0: mov eax, var_148
  loc_004928E6: mov [edx+00000008h], eax
  loc_004928E9: mov ecx, var_144
  loc_004928EF: mov [edx+0000000Ch], ecx
  loc_004928F2: mov edx, var_1B0
  loc_004928F8: mov eax, [edx]
  loc_004928FA: mov ecx, var_1B0
  loc_00492900: push ecx
  loc_00492901: call [eax+00000030h]
  loc_00492904: fnclex
  loc_00492906: mov var_1B4, eax
  loc_0049290C: cmp var_1B4, 00000000h
  loc_00492913: jge 00492938h
  loc_00492915: push 00000030h
  loc_00492917: push 0041C520h
  loc_0049291C: mov edx, var_1B0
  loc_00492922: push edx
  loc_00492923: mov eax, var_1B4
  loc_00492929: push eax
  loc_0049292A: call [004010A8h] ; __vbaHresultCheckObj
  loc_00492930: mov var_294, eax
  loc_00492936: jmp 00492942h
  loc_00492938: mov var_294, 00000000h
  loc_00492942: mov ecx, var_3C
  loc_00492945: mov var_1B8, ecx
  loc_0049294B: lea edx, var_30
  loc_0049294E: push edx
  loc_0049294F: mov eax, var_1C0
  loc_00492955: mov ecx, [eax]
  loc_00492957: mov edx, var_1C0
  loc_0049295D: push edx
  loc_0049295E: call [ecx+00000054h]
  loc_00492961: fnclex
  loc_00492963: mov var_1A0, eax
  loc_00492969: cmp var_1A0, 00000000h
  loc_00492970: jge 00492995h
  loc_00492972: push 00000054h
  loc_00492974: push 00419CCCh
  loc_00492979: mov eax, var_1C0
  loc_0049297F: push eax
  loc_00492980: mov ecx, var_1A0
  loc_00492986: push ecx
  loc_00492987: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049298D: mov var_298, eax
  loc_00492993: jmp 0049299Fh
  loc_00492995: mov var_298, 00000000h
  loc_0049299F: mov edx, var_30
  loc_004929A2: mov var_1A4, edx
  loc_004929A8: mov var_138, 00419E64h ; "Qt_BolaMaxima"
  loc_004929B2: mov var_140, 00000008h
  loc_004929BC: lea eax, var_34
  loc_004929BF: push eax
  loc_004929C0: mov eax, 00000010h
  loc_004929C5: call 0040C690h ; __vbaChkstk
  loc_004929CA: mov ecx, esp
  loc_004929CC: mov edx, var_140
  loc_004929D2: mov [ecx], edx
  loc_004929D4: mov eax, var_13C
  loc_004929DA: mov [ecx+00000004h], eax
  loc_004929DD: mov edx, var_138
  loc_004929E3: mov [ecx+00000008h], edx
  loc_004929E6: mov eax, var_134
  loc_004929EC: mov [ecx+0000000Ch], eax
  loc_004929EF: mov ecx, var_1A4
  loc_004929F5: mov edx, [ecx]
  loc_004929F7: mov eax, var_1A4
  loc_004929FD: push eax
  loc_004929FE: call [edx+00000028h]
  loc_00492A01: fnclex
  loc_00492A03: mov var_1A8, eax
  loc_00492A09: cmp var_1A8, 00000000h
  loc_00492A10: jge 00492A35h
  loc_00492A12: push 00000028h
  loc_00492A14: push 00419D9Ch
  loc_00492A19: mov ecx, var_1A4
  loc_00492A1F: push ecx
  loc_00492A20: mov edx, var_1A8
  loc_00492A26: push edx
  loc_00492A27: call [004010A8h] ; __vbaHresultCheckObj
  loc_00492A2D: mov var_29C, eax
  loc_00492A33: jmp 00492A3Fh
  loc_00492A35: mov var_29C, 00000000h
  loc_00492A3F: mov eax, var_34
  loc_00492A42: mov var_1F4, eax
  loc_00492A48: mov var_34, 00000000h
  loc_00492A4F: mov ecx, var_1F4
  loc_00492A55: mov var_48, ecx
  loc_00492A58: mov var_50, 00000009h
  loc_00492A5F: mov eax, 00000010h
  loc_00492A64: call 0040C690h ; __vbaChkstk
  loc_00492A69: mov edx, esp
  loc_00492A6B: mov eax, var_50
  loc_00492A6E: mov [edx], eax
  loc_00492A70: mov ecx, var_4C
  loc_00492A73: mov [edx+00000004h], ecx
  loc_00492A76: mov eax, var_48
  loc_00492A79: mov [edx+00000008h], eax
  loc_00492A7C: mov ecx, var_44
  loc_00492A7F: mov [edx+0000000Ch], ecx
  loc_00492A82: mov edx, var_1B8
  loc_00492A88: mov eax, [edx]
  loc_00492A8A: mov ecx, var_1B8
  loc_00492A90: push ecx
  loc_00492A91: call [eax+0000002Ch]
  loc_00492A94: fnclex
  loc_00492A96: mov var_1BC, eax
  loc_00492A9C: cmp var_1BC, 00000000h
  loc_00492AA3: jge 00492AC8h
  loc_00492AA5: push 0000002Ch
  loc_00492AA7: push 0041C530h
  loc_00492AAC: mov edx, var_1B8
  loc_00492AB2: push edx
  loc_00492AB3: mov eax, var_1BC
  loc_00492AB9: push eax
  loc_00492ABA: call [004010A8h] ; __vbaHresultCheckObj
  loc_00492AC0: mov var_2A0, eax
  loc_00492AC6: jmp 00492AD2h
  loc_00492AC8: mov var_2A0, 00000000h
  loc_00492AD2: lea ecx, var_3C
  loc_00492AD5: push ecx
  loc_00492AD6: lea edx, var_38
  loc_00492AD9: push edx
  loc_00492ADA: lea eax, var_30
  loc_00492ADD: push eax
  loc_00492ADE: push 00000003h
  loc_00492AE0: call [00401058h] ; __vbaFreeObjList
  loc_00492AE6: add esp, 00000010h
  loc_00492AE9: lea ecx, var_50
  loc_00492AEC: call [00401034h] ; __vbaFreeVar
  loc_00492AF2: mov var_4, 00000021h
  loc_00492AF9: lea ecx, var_38
  loc_00492AFC: push ecx
  loc_00492AFD: mov edx, arg_8
  loc_00492B00: mov eax, [edx+0000003Ch]
  loc_00492B03: mov ecx, arg_8
  loc_00492B06: mov edx, [ecx+0000003Ch]
  loc_00492B09: mov ecx, [edx]
  loc_00492B0B: push eax
  loc_00492B0C: call [ecx+0000004Ch]
  loc_00492B0F: fnclex
  loc_00492B11: mov var_1AC, eax
  loc_00492B17: cmp var_1AC, 00000000h
  loc_00492B1E: jge 00492B43h
  loc_00492B20: push 0000004Ch
  loc_00492B22: push 0041C3F0h
  loc_00492B27: mov edx, arg_8
  loc_00492B2A: mov eax, [edx+0000003Ch]
  loc_00492B2D: push eax
  loc_00492B2E: mov ecx, var_1AC
  loc_00492B34: push ecx
  loc_00492B35: call [004010A8h] ; __vbaHresultCheckObj
  loc_00492B3B: mov var_2A4, eax
  loc_00492B41: jmp 00492B4Dh
  loc_00492B43: mov var_2A4, 00000000h
  loc_00492B4D: mov edx, var_38
  loc_00492B50: mov var_1B0, edx
  loc_00492B56: mov var_148, 00419EB4h ; "TipoSerie"
  loc_00492B60: mov var_150, 00000008h
  loc_00492B6A: lea eax, var_3C
  loc_00492B6D: push eax
  loc_00492B6E: mov eax, 00000010h
  loc_00492B73: call 0040C690h ; __vbaChkstk
  loc_00492B78: mov ecx, esp
  loc_00492B7A: mov edx, var_150
  loc_00492B80: mov [ecx], edx
  loc_00492B82: mov eax, var_14C
  loc_00492B88: mov [ecx+00000004h], eax
  loc_00492B8B: mov edx, var_148
  loc_00492B91: mov [ecx+00000008h], edx
  loc_00492B94: mov eax, var_144
  loc_00492B9A: mov [ecx+0000000Ch], eax
  loc_00492B9D: mov ecx, var_1B0
  loc_00492BA3: mov edx, [ecx]
  loc_00492BA5: mov eax, var_1B0
  loc_00492BAB: push eax
  loc_00492BAC: call [edx+00000030h]
  loc_00492BAF: fnclex
  loc_00492BB1: mov var_1B4, eax
  loc_00492BB7: cmp var_1B4, 00000000h
  loc_00492BBE: jge 00492BE3h
  loc_00492BC0: push 00000030h
  loc_00492BC2: push 0041C520h
  loc_00492BC7: mov ecx, var_1B0
  loc_00492BCD: push ecx
  loc_00492BCE: mov edx, var_1B4
  loc_00492BD4: push edx
  loc_00492BD5: call [004010A8h] ; __vbaHresultCheckObj
  loc_00492BDB: mov var_2A8, eax
  loc_00492BE1: jmp 00492BEDh
  loc_00492BE3: mov var_2A8, 00000000h
  loc_00492BED: mov eax, var_3C
  loc_00492BF0: mov var_1B8, eax
  loc_00492BF6: lea ecx, var_30
  loc_00492BF9: push ecx
  loc_00492BFA: mov edx, var_1C0
  loc_00492C00: mov eax, [edx]
  loc_00492C02: mov ecx, var_1C0
  loc_00492C08: push ecx
  loc_00492C09: call [eax+00000054h]
  loc_00492C0C: fnclex
  loc_00492C0E: mov var_1A0, eax
  loc_00492C14: cmp var_1A0, 00000000h
  loc_00492C1B: jge 00492C40h
  loc_00492C1D: push 00000054h
  loc_00492C1F: push 00419CCCh
  loc_00492C24: mov edx, var_1C0
  loc_00492C2A: push edx
  loc_00492C2B: mov eax, var_1A0
  loc_00492C31: push eax
  loc_00492C32: call [004010A8h] ; __vbaHresultCheckObj
  loc_00492C38: mov var_2AC, eax
  loc_00492C3E: jmp 00492C4Ah
  loc_00492C40: mov var_2AC, 00000000h
  loc_00492C4A: mov ecx, var_30
  loc_00492C4D: mov var_1A4, ecx
  loc_00492C53: mov var_138, 00419EB4h ; "TipoSerie"
  loc_00492C5D: mov var_140, 00000008h
  loc_00492C67: lea edx, var_34
  loc_00492C6A: push edx
  loc_00492C6B: mov eax, 00000010h
  loc_00492C70: call 0040C690h ; __vbaChkstk
  loc_00492C75: mov eax, esp
  loc_00492C77: mov ecx, var_140
  loc_00492C7D: mov [eax], ecx
  loc_00492C7F: mov edx, var_13C
  loc_00492C85: mov [eax+00000004h], edx
  loc_00492C88: mov ecx, var_138
  loc_00492C8E: mov [eax+00000008h], ecx
  loc_00492C91: mov edx, var_134
  loc_00492C97: mov [eax+0000000Ch], edx
  loc_00492C9A: mov eax, var_1A4
  loc_00492CA0: mov ecx, [eax]
  loc_00492CA2: mov edx, var_1A4
  loc_00492CA8: push edx
  loc_00492CA9: call [ecx+00000028h]
  loc_00492CAC: fnclex
  loc_00492CAE: mov var_1A8, eax
  loc_00492CB4: cmp var_1A8, 00000000h
  loc_00492CBB: jge 00492CE0h
  loc_00492CBD: push 00000028h
  loc_00492CBF: push 00419D9Ch
  loc_00492CC4: mov eax, var_1A4
  loc_00492CCA: push eax
  loc_00492CCB: mov ecx, var_1A8
  loc_00492CD1: push ecx
  loc_00492CD2: call [004010A8h] ; __vbaHresultCheckObj
  loc_00492CD8: mov var_2B0, eax
  loc_00492CDE: jmp 00492CEAh
  loc_00492CE0: mov var_2B0, 00000000h
  loc_00492CEA: mov edx, var_34
  loc_00492CED: mov var_1F8, edx
  loc_00492CF3: mov var_34, 00000000h
  loc_00492CFA: mov eax, var_1F8
  loc_00492D00: mov var_48, eax
  loc_00492D03: mov var_50, 00000009h
  loc_00492D0A: mov eax, 00000010h
  loc_00492D0F: call 0040C690h ; __vbaChkstk
  loc_00492D14: mov ecx, esp
  loc_00492D16: mov edx, var_50
  loc_00492D19: mov [ecx], edx
  loc_00492D1B: mov eax, var_4C
  loc_00492D1E: mov [ecx+00000004h], eax
  loc_00492D21: mov edx, var_48
  loc_00492D24: mov [ecx+00000008h], edx
  loc_00492D27: mov eax, var_44
  loc_00492D2A: mov [ecx+0000000Ch], eax
  loc_00492D2D: mov ecx, var_1B8
  loc_00492D33: mov edx, [ecx]
  loc_00492D35: mov eax, var_1B8
  loc_00492D3B: push eax
  loc_00492D3C: call [edx+0000002Ch]
  loc_00492D3F: fnclex
  loc_00492D41: mov var_1BC, eax
  loc_00492D47: cmp var_1BC, 00000000h
  loc_00492D4E: jge 00492D73h
  loc_00492D50: push 0000002Ch
  loc_00492D52: push 0041C530h
  loc_00492D57: mov ecx, var_1B8
  loc_00492D5D: push ecx
  loc_00492D5E: mov edx, var_1BC
  loc_00492D64: push edx
  loc_00492D65: call [004010A8h] ; __vbaHresultCheckObj
  loc_00492D6B: mov var_2B4, eax
  loc_00492D71: jmp 00492D7Dh
  loc_00492D73: mov var_2B4, 00000000h
  loc_00492D7D: lea eax, var_3C
  loc_00492D80: push eax
  loc_00492D81: lea ecx, var_38
  loc_00492D84: push ecx
  loc_00492D85: lea edx, var_30
  loc_00492D88: push edx
  loc_00492D89: push 00000003h
  loc_00492D8B: call [00401058h] ; __vbaFreeObjList
  loc_00492D91: add esp, 00000010h
  loc_00492D94: lea ecx, var_50
  loc_00492D97: call [00401034h] ; __vbaFreeVar
  loc_00492D9D: mov var_4, 00000023h
  loc_00492DA4: lea eax, var_38
  loc_00492DA7: push eax
  loc_00492DA8: mov ecx, arg_8
  loc_00492DAB: mov edx, [ecx+0000003Ch]
  loc_00492DAE: mov eax, arg_8
  loc_00492DB1: mov ecx, [eax+0000003Ch]
  loc_00492DB4: mov eax, [ecx]
  loc_00492DB6: push edx
  loc_00492DB7: call [eax+0000004Ch]
  loc_00492DBA: fnclex
  loc_00492DBC: mov var_1AC, eax
  loc_00492DC2: cmp var_1AC, 00000000h
  loc_00492DC9: jge 00492DEEh
  loc_00492DCB: push 0000004Ch
  loc_00492DCD: push 0041C3F0h
  loc_00492DD2: mov ecx, arg_8
  loc_00492DD5: mov edx, [ecx+0000003Ch]
  loc_00492DD8: push edx
  loc_00492DD9: mov eax, var_1AC
  loc_00492DDF: push eax
  loc_00492DE0: call [004010A8h] ; __vbaHresultCheckObj
  loc_00492DE6: mov var_2B8, eax
  loc_00492DEC: jmp 00492DF8h
  loc_00492DEE: mov var_2B8, 00000000h
  loc_00492DF8: mov ecx, var_38
  loc_00492DFB: mov var_1B0, ecx
  loc_00492E01: mov var_148, 00419E90h ; "Qt_CartJogador"
  loc_00492E0B: mov var_150, 00000008h
  loc_00492E15: lea edx, var_3C
  loc_00492E18: push edx
  loc_00492E19: mov eax, 00000010h
  loc_00492E1E: call 0040C690h ; __vbaChkstk
  loc_00492E23: mov eax, esp
  loc_00492E25: mov ecx, var_150
  loc_00492E2B: mov [eax], ecx
  loc_00492E2D: mov edx, var_14C
  loc_00492E33: mov [eax+00000004h], edx
  loc_00492E36: mov ecx, var_148
  loc_00492E3C: mov [eax+00000008h], ecx
  loc_00492E3F: mov edx, var_144
  loc_00492E45: mov [eax+0000000Ch], edx
  loc_00492E48: mov eax, var_1B0
  loc_00492E4E: mov ecx, [eax]
  loc_00492E50: mov edx, var_1B0
  loc_00492E56: push edx
  loc_00492E57: call [ecx+00000030h]
  loc_00492E5A: fnclex
  loc_00492E5C: mov var_1B4, eax
  loc_00492E62: cmp var_1B4, 00000000h
  loc_00492E69: jge 00492E8Eh
  loc_00492E6B: push 00000030h
  loc_00492E6D: push 0041C520h
  loc_00492E72: mov eax, var_1B0
  loc_00492E78: push eax
  loc_00492E79: mov ecx, var_1B4
  loc_00492E7F: push ecx
  loc_00492E80: call [004010A8h] ; __vbaHresultCheckObj
  loc_00492E86: mov var_2BC, eax
  loc_00492E8C: jmp 00492E98h
  loc_00492E8E: mov var_2BC, 00000000h
  loc_00492E98: mov edx, var_3C
  loc_00492E9B: mov var_1B8, edx
  loc_00492EA1: lea eax, var_30
  loc_00492EA4: push eax
  loc_00492EA5: mov ecx, var_1C0
  loc_00492EAB: mov edx, [ecx]
  loc_00492EAD: mov eax, var_1C0
  loc_00492EB3: push eax
  loc_00492EB4: call [edx+00000054h]
  loc_00492EB7: fnclex
  loc_00492EB9: mov var_1A0, eax
  loc_00492EBF: cmp var_1A0, 00000000h
  loc_00492EC6: jge 00492EEBh
  loc_00492EC8: push 00000054h
  loc_00492ECA: push 00419CCCh
  loc_00492ECF: mov ecx, var_1C0
  loc_00492ED5: push ecx
  loc_00492ED6: mov edx, var_1A0
  loc_00492EDC: push edx
  loc_00492EDD: call [004010A8h] ; __vbaHresultCheckObj
  loc_00492EE3: mov var_2C0, eax
  loc_00492EE9: jmp 00492EF5h
  loc_00492EEB: mov var_2C0, 00000000h
  loc_00492EF5: mov eax, var_30
  loc_00492EF8: mov var_1A4, eax
  loc_00492EFE: mov var_138, 00419E90h ; "Qt_CartJogador"
  loc_00492F08: mov var_140, 00000008h
  loc_00492F12: lea ecx, var_34
  loc_00492F15: push ecx
  loc_00492F16: mov eax, 00000010h
  loc_00492F1B: call 0040C690h ; __vbaChkstk
  loc_00492F20: mov edx, esp
  loc_00492F22: mov eax, var_140
  loc_00492F28: mov [edx], eax
  loc_00492F2A: mov ecx, var_13C
  loc_00492F30: mov [edx+00000004h], ecx
  loc_00492F33: mov eax, var_138
  loc_00492F39: mov [edx+00000008h], eax
  loc_00492F3C: mov ecx, var_134
  loc_00492F42: mov [edx+0000000Ch], ecx
  loc_00492F45: mov edx, var_1A4
  loc_00492F4B: mov eax, [edx]
  loc_00492F4D: mov ecx, var_1A4
  loc_00492F53: push ecx
  loc_00492F54: call [eax+00000028h]
  loc_00492F57: fnclex
  loc_00492F59: mov var_1A8, eax
  loc_00492F5F: cmp var_1A8, 00000000h
  loc_00492F66: jge 00492F8Bh
  loc_00492F68: push 00000028h
  loc_00492F6A: push 00419D9Ch
  loc_00492F6F: mov edx, var_1A4
  loc_00492F75: push edx
  loc_00492F76: mov eax, var_1A8
  loc_00492F7C: push eax
  loc_00492F7D: call [004010A8h] ; __vbaHresultCheckObj
  loc_00492F83: mov var_2C4, eax
  loc_00492F89: jmp 00492F95h
  loc_00492F8B: mov var_2C4, 00000000h
  loc_00492F95: mov ecx, var_34
  loc_00492F98: mov var_1FC, ecx
  loc_00492F9E: mov var_34, 00000000h
  loc_00492FA5: mov edx, var_1FC
  loc_00492FAB: mov var_48, edx
  loc_00492FAE: mov var_50, 00000009h
  loc_00492FB5: mov eax, 00000010h
  loc_00492FBA: call 0040C690h ; __vbaChkstk
  loc_00492FBF: mov eax, esp
  loc_00492FC1: mov ecx, var_50
  loc_00492FC4: mov [eax], ecx
  loc_00492FC6: mov edx, var_4C
  loc_00492FC9: mov [eax+00000004h], edx
  loc_00492FCC: mov ecx, var_48
  loc_00492FCF: mov [eax+00000008h], ecx
  loc_00492FD2: mov edx, var_44
  loc_00492FD5: mov [eax+0000000Ch], edx
  loc_00492FD8: mov eax, var_1B8
  loc_00492FDE: mov ecx, [eax]
  loc_00492FE0: mov edx, var_1B8
  loc_00492FE6: push edx
  loc_00492FE7: call [ecx+0000002Ch]
  loc_00492FEA: fnclex
  loc_00492FEC: mov var_1BC, eax
  loc_00492FF2: cmp var_1BC, 00000000h
  loc_00492FF9: jge 0049301Eh
  loc_00492FFB: push 0000002Ch
  loc_00492FFD: push 0041C530h
  loc_00493002: mov eax, var_1B8
  loc_00493008: push eax
  loc_00493009: mov ecx, var_1BC
  loc_0049300F: push ecx
  loc_00493010: call [004010A8h] ; __vbaHresultCheckObj
  loc_00493016: mov var_2C8, eax
  loc_0049301C: jmp 00493028h
  loc_0049301E: mov var_2C8, 00000000h
  loc_00493028: lea edx, var_3C
  loc_0049302B: push edx
  loc_0049302C: lea eax, var_38
  loc_0049302F: push eax
  loc_00493030: lea ecx, var_30
  loc_00493033: push ecx
  loc_00493034: push 00000003h
  loc_00493036: call [00401058h] ; __vbaFreeObjList
  loc_0049303C: add esp, 00000010h
  loc_0049303F: lea ecx, var_50
  loc_00493042: call [00401034h] ; __vbaFreeVar
  loc_00493048: mov var_4, 00000025h
  loc_0049304F: lea edx, var_38
  loc_00493052: push edx
  loc_00493053: mov eax, arg_8
  loc_00493056: mov ecx, [eax+0000003Ch]
  loc_00493059: mov edx, arg_8
  loc_0049305C: mov eax, [edx+0000003Ch]
  loc_0049305F: mov edx, [eax]
  loc_00493061: push ecx
  loc_00493062: call [edx+0000004Ch]
  loc_00493065: fnclex
  loc_00493067: mov var_1AC, eax
  loc_0049306D: cmp var_1AC, 00000000h
  loc_00493074: jge 00493099h
  loc_00493076: push 0000004Ch
  loc_00493078: push 0041C3F0h
  loc_0049307D: mov eax, arg_8
  loc_00493080: mov ecx, [eax+0000003Ch]
  loc_00493083: push ecx
  loc_00493084: mov edx, var_1AC
  loc_0049308A: push edx
  loc_0049308B: call [004010A8h] ; __vbaHresultCheckObj
  loc_00493091: mov var_2CC, eax
  loc_00493097: jmp 004930A3h
  loc_00493099: mov var_2CC, 00000000h
  loc_004930A3: mov eax, var_38
  loc_004930A6: mov var_1B0, eax
  loc_004930AC: mov var_148, 00419DD8h ; "TipoRodada"
  loc_004930B6: mov var_150, 00000008h
  loc_004930C0: lea ecx, var_3C
  loc_004930C3: push ecx
  loc_004930C4: mov eax, 00000010h
  loc_004930C9: call 0040C690h ; __vbaChkstk
  loc_004930CE: mov edx, esp
  loc_004930D0: mov eax, var_150
  loc_004930D6: mov [edx], eax
  loc_004930D8: mov ecx, var_14C
  loc_004930DE: mov [edx+00000004h], ecx
  loc_004930E1: mov eax, var_148
  loc_004930E7: mov [edx+00000008h], eax
  loc_004930EA: mov ecx, var_144
  loc_004930F0: mov [edx+0000000Ch], ecx
  loc_004930F3: mov edx, var_1B0
  loc_004930F9: mov eax, [edx]
  loc_004930FB: mov ecx, var_1B0
  loc_00493101: push ecx
  loc_00493102: call [eax+00000030h]
  loc_00493105: fnclex
  loc_00493107: mov var_1B4, eax
  loc_0049310D: cmp var_1B4, 00000000h
  loc_00493114: jge 00493139h
  loc_00493116: push 00000030h
  loc_00493118: push 0041C520h
  loc_0049311D: mov edx, var_1B0
  loc_00493123: push edx
  loc_00493124: mov eax, var_1B4
  loc_0049312A: push eax
  loc_0049312B: call [004010A8h] ; __vbaHresultCheckObj
  loc_00493131: mov var_2D0, eax
  loc_00493137: jmp 00493143h
  loc_00493139: mov var_2D0, 00000000h
  loc_00493143: mov ecx, var_3C
  loc_00493146: mov var_1B8, ecx
  loc_0049314C: lea edx, var_30
  loc_0049314F: push edx
  loc_00493150: mov eax, var_1C0
  loc_00493156: mov ecx, [eax]
  loc_00493158: mov edx, var_1C0
  loc_0049315E: push edx
  loc_0049315F: call [ecx+00000054h]
  loc_00493162: fnclex
  loc_00493164: mov var_1A0, eax
  loc_0049316A: cmp var_1A0, 00000000h
  loc_00493171: jge 00493196h
  loc_00493173: push 00000054h
  loc_00493175: push 00419CCCh
  loc_0049317A: mov eax, var_1C0
  loc_00493180: push eax
  loc_00493181: mov ecx, var_1A0
  loc_00493187: push ecx
  loc_00493188: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049318E: mov var_2D4, eax
  loc_00493194: jmp 004931A0h
  loc_00493196: mov var_2D4, 00000000h
  loc_004931A0: mov edx, var_30
  loc_004931A3: mov var_1A4, edx
  loc_004931A9: mov var_138, 00419DD8h ; "TipoRodada"
  loc_004931B3: mov var_140, 00000008h
  loc_004931BD: lea eax, var_34
  loc_004931C0: push eax
  loc_004931C1: mov eax, 00000010h
  loc_004931C6: call 0040C690h ; __vbaChkstk
  loc_004931CB: mov ecx, esp
  loc_004931CD: mov edx, var_140
  loc_004931D3: mov [ecx], edx
  loc_004931D5: mov eax, var_13C
  loc_004931DB: mov [ecx+00000004h], eax
  loc_004931DE: mov edx, var_138
  loc_004931E4: mov [ecx+00000008h], edx
  loc_004931E7: mov eax, var_134
  loc_004931ED: mov [ecx+0000000Ch], eax
  loc_004931F0: mov ecx, var_1A4
  loc_004931F6: mov edx, [ecx]
  loc_004931F8: mov eax, var_1A4
  loc_004931FE: push eax
  loc_004931FF: call [edx+00000028h]
  loc_00493202: fnclex
  loc_00493204: mov var_1A8, eax
  loc_0049320A: cmp var_1A8, 00000000h
  loc_00493211: jge 00493236h
  loc_00493213: push 00000028h
  loc_00493215: push 00419D9Ch
  loc_0049321A: mov ecx, var_1A4
  loc_00493220: push ecx
  loc_00493221: mov edx, var_1A8
  loc_00493227: push edx
  loc_00493228: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049322E: mov var_2D8, eax
  loc_00493234: jmp 00493240h
  loc_00493236: mov var_2D8, 00000000h
  loc_00493240: mov eax, var_34
  loc_00493243: mov var_200, eax
  loc_00493249: mov var_34, 00000000h
  loc_00493250: mov ecx, var_200
  loc_00493256: mov var_48, ecx
  loc_00493259: mov var_50, 00000009h
  loc_00493260: mov eax, 00000010h
  loc_00493265: call 0040C690h ; __vbaChkstk
  loc_0049326A: mov edx, esp
  loc_0049326C: mov eax, var_50
  loc_0049326F: mov [edx], eax
  loc_00493271: mov ecx, var_4C
  loc_00493274: mov [edx+00000004h], ecx
  loc_00493277: mov eax, var_48
  loc_0049327A: mov [edx+00000008h], eax
  loc_0049327D: mov ecx, var_44
  loc_00493280: mov [edx+0000000Ch], ecx
  loc_00493283: mov edx, var_1B8
  loc_00493289: mov eax, [edx]
  loc_0049328B: mov ecx, var_1B8
  loc_00493291: push ecx
  loc_00493292: call [eax+0000002Ch]
  loc_00493295: fnclex
  loc_00493297: mov var_1BC, eax
  loc_0049329D: cmp var_1BC, 00000000h
  loc_004932A4: jge 004932C9h
  loc_004932A6: push 0000002Ch
  loc_004932A8: push 0041C530h
  loc_004932AD: mov edx, var_1B8
  loc_004932B3: push edx
  loc_004932B4: mov eax, var_1BC
  loc_004932BA: push eax
  loc_004932BB: call [004010A8h] ; __vbaHresultCheckObj
  loc_004932C1: mov var_2DC, eax
  loc_004932C7: jmp 004932D3h
  loc_004932C9: mov var_2DC, 00000000h
  loc_004932D3: lea ecx, var_3C
  loc_004932D6: push ecx
  loc_004932D7: lea edx, var_38
  loc_004932DA: push edx
  loc_004932DB: lea eax, var_30
  loc_004932DE: push eax
  loc_004932DF: push 00000003h
  loc_004932E1: call [00401058h] ; __vbaFreeObjList
  loc_004932E7: add esp, 00000010h
  loc_004932EA: lea ecx, var_50
  loc_004932ED: call [00401034h] ; __vbaFreeVar
  loc_004932F3: mov var_4, 00000027h
  loc_004932FA: lea ecx, var_38
  loc_004932FD: push ecx
  loc_004932FE: mov edx, arg_8
  loc_00493301: mov eax, [edx+0000003Ch]
  loc_00493304: mov ecx, arg_8
  loc_00493307: mov edx, [ecx+0000003Ch]
  loc_0049330A: mov ecx, [edx]
  loc_0049330C: push eax
  loc_0049330D: call [ecx+0000004Ch]
  loc_00493310: fnclex
  loc_00493312: mov var_1AC, eax
  loc_00493318: cmp var_1AC, 00000000h
  loc_0049331F: jge 00493344h
  loc_00493321: push 0000004Ch
  loc_00493323: push 0041C3F0h
  loc_00493328: mov edx, arg_8
  loc_0049332B: mov eax, [edx+0000003Ch]
  loc_0049332E: push eax
  loc_0049332F: mov ecx, var_1AC
  loc_00493335: push ecx
  loc_00493336: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049333C: mov var_2E0, eax
  loc_00493342: jmp 0049334Eh
  loc_00493344: mov var_2E0, 00000000h
  loc_0049334E: mov edx, var_38
  loc_00493351: mov var_1B0, edx
  loc_00493357: mov var_148, 00419EF8h ; "Fl_HabilitarPreVenda"
  loc_00493361: mov var_150, 00000008h
  loc_0049336B: lea eax, var_3C
  loc_0049336E: push eax
  loc_0049336F: mov eax, 00000010h
  loc_00493374: call 0040C690h ; __vbaChkstk
  loc_00493379: mov ecx, esp
  loc_0049337B: mov edx, var_150
  loc_00493381: mov [ecx], edx
  loc_00493383: mov eax, var_14C
  loc_00493389: mov [ecx+00000004h], eax
  loc_0049338C: mov edx, var_148
  loc_00493392: mov [ecx+00000008h], edx
  loc_00493395: mov eax, var_144
  loc_0049339B: mov [ecx+0000000Ch], eax
  loc_0049339E: mov ecx, var_1B0
  loc_004933A4: mov edx, [ecx]
  loc_004933A6: mov eax, var_1B0
  loc_004933AC: push eax
  loc_004933AD: call [edx+00000030h]
  loc_004933B0: fnclex
  loc_004933B2: mov var_1B4, eax
  loc_004933B8: cmp var_1B4, 00000000h
  loc_004933BF: jge 004933E4h
  loc_004933C1: push 00000030h
  loc_004933C3: push 0041C520h
  loc_004933C8: mov ecx, var_1B0
  loc_004933CE: push ecx
  loc_004933CF: mov edx, var_1B4
  loc_004933D5: push edx
  loc_004933D6: call [004010A8h] ; __vbaHresultCheckObj
  loc_004933DC: mov var_2E4, eax
  loc_004933E2: jmp 004933EEh
  loc_004933E4: mov var_2E4, 00000000h
  loc_004933EE: mov eax, var_3C
  loc_004933F1: mov var_1B8, eax
  loc_004933F7: lea ecx, var_30
  loc_004933FA: push ecx
  loc_004933FB: mov edx, var_1C0
  loc_00493401: mov eax, [edx]
  loc_00493403: mov ecx, var_1C0
  loc_00493409: push ecx
  loc_0049340A: call [eax+00000054h]
  loc_0049340D: fnclex
  loc_0049340F: mov var_1A0, eax
  loc_00493415: cmp var_1A0, 00000000h
  loc_0049341C: jge 00493441h
  loc_0049341E: push 00000054h
  loc_00493420: push 00419CCCh
  loc_00493425: mov edx, var_1C0
  loc_0049342B: push edx
  loc_0049342C: mov eax, var_1A0
  loc_00493432: push eax
  loc_00493433: call [004010A8h] ; __vbaHresultCheckObj
  loc_00493439: mov var_2E8, eax
  loc_0049343F: jmp 0049344Bh
  loc_00493441: mov var_2E8, 00000000h
  loc_0049344B: mov ecx, var_30
  loc_0049344E: mov var_1A4, ecx
  loc_00493454: mov var_138, 00419EF8h ; "Fl_HabilitarPreVenda"
  loc_0049345E: mov var_140, 00000008h
  loc_00493468: lea edx, var_34
  loc_0049346B: push edx
  loc_0049346C: mov eax, 00000010h
  loc_00493471: call 0040C690h ; __vbaChkstk
  loc_00493476: mov eax, esp
  loc_00493478: mov ecx, var_140
  loc_0049347E: mov [eax], ecx
  loc_00493480: mov edx, var_13C
  loc_00493486: mov [eax+00000004h], edx
  loc_00493489: mov ecx, var_138
  loc_0049348F: mov [eax+00000008h], ecx
  loc_00493492: mov edx, var_134
  loc_00493498: mov [eax+0000000Ch], edx
  loc_0049349B: mov eax, var_1A4
  loc_004934A1: mov ecx, [eax]
  loc_004934A3: mov edx, var_1A4
  loc_004934A9: push edx
  loc_004934AA: call [ecx+00000028h]
  loc_004934AD: fnclex
  loc_004934AF: mov var_1A8, eax
  loc_004934B5: cmp var_1A8, 00000000h
  loc_004934BC: jge 004934E1h
  loc_004934BE: push 00000028h
  loc_004934C0: push 00419D9Ch
  loc_004934C5: mov eax, var_1A4
  loc_004934CB: push eax
  loc_004934CC: mov ecx, var_1A8
  loc_004934D2: push ecx
  loc_004934D3: call [004010A8h] ; __vbaHresultCheckObj
  loc_004934D9: mov var_2EC, eax
  loc_004934DF: jmp 004934EBh
  loc_004934E1: mov var_2EC, 00000000h
  loc_004934EB: mov edx, var_34
  loc_004934EE: mov var_204, edx
  loc_004934F4: mov var_34, 00000000h
  loc_004934FB: mov eax, var_204
  loc_00493501: mov var_48, eax
  loc_00493504: mov var_50, 00000009h
  loc_0049350B: mov eax, 00000010h
  loc_00493510: call 0040C690h ; __vbaChkstk
  loc_00493515: mov ecx, esp
  loc_00493517: mov edx, var_50
  loc_0049351A: mov [ecx], edx
  loc_0049351C: mov eax, var_4C
  loc_0049351F: mov [ecx+00000004h], eax
  loc_00493522: mov edx, var_48
  loc_00493525: mov [ecx+00000008h], edx
  loc_00493528: mov eax, var_44
  loc_0049352B: mov [ecx+0000000Ch], eax
  loc_0049352E: mov ecx, var_1B8
  loc_00493534: mov edx, [ecx]
  loc_00493536: mov eax, var_1B8
  loc_0049353C: push eax
  loc_0049353D: call [edx+0000002Ch]
  loc_00493540: fnclex
  loc_00493542: mov var_1BC, eax
  loc_00493548: cmp var_1BC, 00000000h
  loc_0049354F: jge 00493574h
  loc_00493551: push 0000002Ch
  loc_00493553: push 0041C530h
  loc_00493558: mov ecx, var_1B8
  loc_0049355E: push ecx
  loc_0049355F: mov edx, var_1BC
  loc_00493565: push edx
  loc_00493566: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049356C: mov var_2F0, eax
  loc_00493572: jmp 0049357Eh
  loc_00493574: mov var_2F0, 00000000h
  loc_0049357E: lea eax, var_3C
  loc_00493581: push eax
  loc_00493582: lea ecx, var_38
  loc_00493585: push ecx
  loc_00493586: lea edx, var_30
  loc_00493589: push edx
  loc_0049358A: push 00000003h
  loc_0049358C: call [00401058h] ; __vbaFreeObjList
  loc_00493592: add esp, 00000010h
  loc_00493595: lea ecx, var_50
  loc_00493598: call [00401034h] ; __vbaFreeVar
  loc_0049359E: mov var_4, 00000029h
  loc_004935A5: lea eax, var_38
  loc_004935A8: push eax
  loc_004935A9: mov ecx, arg_8
  loc_004935AC: mov edx, [ecx+0000003Ch]
  loc_004935AF: mov eax, arg_8
  loc_004935B2: mov ecx, [eax+0000003Ch]
  loc_004935B5: mov eax, [ecx]
  loc_004935B7: push edx
  loc_004935B8: call [eax+0000004Ch]
  loc_004935BB: fnclex
  loc_004935BD: mov var_1AC, eax
  loc_004935C3: cmp var_1AC, 00000000h
  loc_004935CA: jge 004935EFh
  loc_004935CC: push 0000004Ch
  loc_004935CE: push 0041C3F0h
  loc_004935D3: mov ecx, arg_8
  loc_004935D6: mov edx, [ecx+0000003Ch]
  loc_004935D9: push edx
  loc_004935DA: mov eax, var_1AC
  loc_004935E0: push eax
  loc_004935E1: call [004010A8h] ; __vbaHresultCheckObj
  loc_004935E7: mov var_2F4, eax
  loc_004935ED: jmp 004935F9h
  loc_004935EF: mov var_2F4, 00000000h
  loc_004935F9: mov ecx, var_38
  loc_004935FC: mov var_1B0, ecx
  loc_00493602: mov var_148, 0041D0FCh ; "Situacao"
  loc_0049360C: mov var_150, 00000008h
  loc_00493616: lea edx, var_3C
  loc_00493619: push edx
  loc_0049361A: mov eax, 00000010h
  loc_0049361F: call 0040C690h ; __vbaChkstk
  loc_00493624: mov eax, esp
  loc_00493626: mov ecx, var_150
  loc_0049362C: mov [eax], ecx
  loc_0049362E: mov edx, var_14C
  loc_00493634: mov [eax+00000004h], edx
  loc_00493637: mov ecx, var_148
  loc_0049363D: mov [eax+00000008h], ecx
  loc_00493640: mov edx, var_144
  loc_00493646: mov [eax+0000000Ch], edx
  loc_00493649: mov eax, var_1B0
  loc_0049364F: mov ecx, [eax]
  loc_00493651: mov edx, var_1B0
  loc_00493657: push edx
  loc_00493658: call [ecx+00000030h]
  loc_0049365B: fnclex
  loc_0049365D: mov var_1B4, eax
  loc_00493663: cmp var_1B4, 00000000h
  loc_0049366A: jge 0049368Fh
  loc_0049366C: push 00000030h
  loc_0049366E: push 0041C520h
  loc_00493673: mov eax, var_1B0
  loc_00493679: push eax
  loc_0049367A: mov ecx, var_1B4
  loc_00493680: push ecx
  loc_00493681: call [004010A8h] ; __vbaHresultCheckObj
  loc_00493687: mov var_2F8, eax
  loc_0049368D: jmp 00493699h
  loc_0049368F: mov var_2F8, 00000000h
  loc_00493699: mov edx, var_3C
  loc_0049369C: mov var_1B8, edx
  loc_004936A2: lea eax, var_30
  loc_004936A5: push eax
  loc_004936A6: mov ecx, var_1C0
  loc_004936AC: mov edx, [ecx]
  loc_004936AE: mov eax, var_1C0
  loc_004936B4: push eax
  loc_004936B5: call [edx+00000054h]
  loc_004936B8: fnclex
  loc_004936BA: mov var_1A0, eax
  loc_004936C0: cmp var_1A0, 00000000h
  loc_004936C7: jge 004936ECh
  loc_004936C9: push 00000054h
  loc_004936CB: push 00419CCCh
  loc_004936D0: mov ecx, var_1C0
  loc_004936D6: push ecx
  loc_004936D7: mov edx, var_1A0
  loc_004936DD: push edx
  loc_004936DE: call [004010A8h] ; __vbaHresultCheckObj
  loc_004936E4: mov var_2FC, eax
  loc_004936EA: jmp 004936F6h
  loc_004936EC: mov var_2FC, 00000000h
  loc_004936F6: mov eax, var_30
  loc_004936F9: mov var_1A4, eax
  loc_004936FF: mov var_138, 0041D0FCh ; "Situacao"
  loc_00493709: mov var_140, 00000008h
  loc_00493713: lea ecx, var_34
  loc_00493716: push ecx
  loc_00493717: mov eax, 00000010h
  loc_0049371C: call 0040C690h ; __vbaChkstk
  loc_00493721: mov edx, esp
  loc_00493723: mov eax, var_140
  loc_00493729: mov [edx], eax
  loc_0049372B: mov ecx, var_13C
  loc_00493731: mov [edx+00000004h], ecx
  loc_00493734: mov eax, var_138
  loc_0049373A: mov [edx+00000008h], eax
  loc_0049373D: mov ecx, var_134
  loc_00493743: mov [edx+0000000Ch], ecx
  loc_00493746: mov edx, var_1A4
  loc_0049374C: mov eax, [edx]
  loc_0049374E: mov ecx, var_1A4
  loc_00493754: push ecx
  loc_00493755: call [eax+00000028h]
  loc_00493758: fnclex
  loc_0049375A: mov var_1A8, eax
  loc_00493760: cmp var_1A8, 00000000h
  loc_00493767: jge 0049378Ch
  loc_00493769: push 00000028h
  loc_0049376B: push 00419D9Ch
  loc_00493770: mov edx, var_1A4
  loc_00493776: push edx
  loc_00493777: mov eax, var_1A8
  loc_0049377D: push eax
  loc_0049377E: call [004010A8h] ; __vbaHresultCheckObj
  loc_00493784: mov var_300, eax
  loc_0049378A: jmp 00493796h
  loc_0049378C: mov var_300, 00000000h
  loc_00493796: mov ecx, var_34
  loc_00493799: mov var_208, ecx
  loc_0049379F: mov var_34, 00000000h
  loc_004937A6: mov edx, var_208
  loc_004937AC: mov var_48, edx
  loc_004937AF: mov var_50, 00000009h
  loc_004937B6: mov eax, 00000010h
  loc_004937BB: call 0040C690h ; __vbaChkstk
  loc_004937C0: mov eax, esp
  loc_004937C2: mov ecx, var_50
  loc_004937C5: mov [eax], ecx
  loc_004937C7: mov edx, var_4C
  loc_004937CA: mov [eax+00000004h], edx
  loc_004937CD: mov ecx, var_48
  loc_004937D0: mov [eax+00000008h], ecx
  loc_004937D3: mov edx, var_44
  loc_004937D6: mov [eax+0000000Ch], edx
  loc_004937D9: mov eax, var_1B8
  loc_004937DF: mov ecx, [eax]
  loc_004937E1: mov edx, var_1B8
  loc_004937E7: push edx
  loc_004937E8: call [ecx+0000002Ch]
  loc_004937EB: fnclex
  loc_004937ED: mov var_1BC, eax
  loc_004937F3: cmp var_1BC, 00000000h
  loc_004937FA: jge 0049381Fh
  loc_004937FC: push 0000002Ch
  loc_004937FE: push 0041C530h
  loc_00493803: mov eax, var_1B8
  loc_00493809: push eax
  loc_0049380A: mov ecx, var_1BC
  loc_00493810: push ecx
  loc_00493811: call [004010A8h] ; __vbaHresultCheckObj
  loc_00493817: mov var_304, eax
  loc_0049381D: jmp 00493829h
  loc_0049381F: mov var_304, 00000000h
  loc_00493829: lea edx, var_3C
  loc_0049382C: push edx
  loc_0049382D: lea eax, var_38
  loc_00493830: push eax
  loc_00493831: lea ecx, var_30
  loc_00493834: push ecx
  loc_00493835: push 00000003h
  loc_00493837: call [00401058h] ; __vbaFreeObjList
  loc_0049383D: add esp, 00000010h
  loc_00493840: lea ecx, var_50
  loc_00493843: call [00401034h] ; __vbaFreeVar
  loc_00493849: mov var_4, 0000002Bh
  loc_00493850: mov var_58, 80020004h
  loc_00493857: mov var_60, 0000000Ah
  loc_0049385E: mov var_48, 80020004h
  loc_00493865: mov var_50, 0000000Ah
  loc_0049386C: lea ecx, var_50
  loc_0049386F: call [00401310h] ; __vbaFreeVarg
  loc_00493875: lea edx, var_30
  loc_00493878: push edx
  loc_00493879: push FFFFFFFFh
  loc_0049387B: lea eax, var_60
  loc_0049387E: push eax
  loc_0049387F: lea ecx, var_50
  loc_00493882: push ecx
  loc_00493883: mov edx, arg_8
  loc_00493886: mov eax, [edx+0000003Ch]
  loc_00493889: mov ecx, arg_8
  loc_0049388C: mov edx, [ecx+0000003Ch]
  loc_0049388F: mov ecx, [edx]
  loc_00493891: push eax
  loc_00493892: call [ecx+00000044h]
  loc_00493895: fnclex
  loc_00493897: mov var_1A0, eax
  loc_0049389D: cmp var_1A0, 00000000h
  loc_004938A4: jge 004938C9h
  loc_004938A6: push 00000044h
  loc_004938A8: push 0041C3F0h
  loc_004938AD: mov edx, arg_8
  loc_004938B0: mov eax, [edx+0000003Ch]
  loc_004938B3: push eax
  loc_004938B4: mov ecx, var_1A0
  loc_004938BA: push ecx
  loc_004938BB: call [004010A8h] ; __vbaHresultCheckObj
  loc_004938C1: mov var_308, eax
  loc_004938C7: jmp 004938D3h
  loc_004938C9: mov var_308, 00000000h
  loc_004938D3: lea ecx, var_30
  loc_004938D6: call [004013ACh] ; __vbaFreeObj
  loc_004938DC: lea edx, var_60
  loc_004938DF: push edx
  loc_004938E0: lea eax, var_50
  loc_004938E3: push eax
  loc_004938E4: push 00000002h
  loc_004938E6: call [0040104Ch] ; __vbaFreeVarList
  loc_004938EC: add esp, 0000000Ch
  loc_004938EF: mov var_4, 0000002Dh
  loc_004938F6: call [00401110h] ; rtcDoEvents
  loc_004938FC: mov var_4, 0000002Fh
  loc_00493903: mov ecx, var_1C0
  loc_00493909: mov edx, [ecx]
  loc_0049390B: mov eax, var_1C0
  loc_00493911: push eax
  loc_00493912: call [edx+00000090h]
  loc_00493918: fnclex
  loc_0049391A: mov var_1A0, eax
  loc_00493920: cmp var_1A0, 00000000h
  loc_00493927: jge 0049394Fh
  loc_00493929: push 00000090h
  loc_0049392E: push 00419CCCh
  loc_00493933: mov ecx, var_1C0
  loc_00493939: push ecx
  loc_0049393A: mov edx, var_1A0
  loc_00493940: push edx
  loc_00493941: call [004010A8h] ; __vbaHresultCheckObj
  loc_00493947: mov var_30C, eax
  loc_0049394D: jmp 00493959h
  loc_0049394F: mov var_30C, 00000000h
  loc_00493959: jmp 00491A83h
  loc_0049395E: mov var_4, 00000033h
  loc_00493965: push 00000000h
  loc_00493967: lea eax, var_1C0
  loc_0049396D: push eax
  loc_0049396E: call [00401108h] ; __vbaObjSetAddref
  loc_00493974: mov var_4, 00000035h
  loc_0049397B: xor ecx, ecx
  loc_0049397D: call [004011A8h] ; __vbaI2I4
  loc_00493983: push eax
  loc_00493984: mov ecx, arg_8
  loc_00493987: mov edx, [ecx]
  loc_00493989: mov eax, arg_8
  loc_0049398C: push eax
  loc_0049398D: call [edx+000000A4h]
  loc_00493993: fnclex
  loc_00493995: mov var_1A0, eax
  loc_0049399B: cmp var_1A0, 00000000h
  loc_004939A2: jge 004939C7h
  loc_004939A4: push 000000A4h
  loc_004939A9: push 0041CE1Ch
  loc_004939AE: mov ecx, arg_8
  loc_004939B1: push ecx
  loc_004939B2: mov edx, var_1A0
  loc_004939B8: push edx
  loc_004939B9: call [004010A8h] ; __vbaHresultCheckObj
  loc_004939BF: mov var_310, eax
  loc_004939C5: jmp 004939D1h
  loc_004939C7: mov var_310, 00000000h
  loc_004939D1: mov var_4, 00000037h
  loc_004939D8: call [00401270h] ; rtcBeep
  loc_004939DE: mov var_4, 00000039h
  loc_004939E5: mov var_78, 80020004h
  loc_004939EC: mov var_80, 0000000Ah
  loc_004939F3: mov var_68, 80020004h
  loc_004939FA: mov var_70, 0000000Ah
  loc_00493A01: mov var_148, 0041CFE8h ; "Programação Diária"
  loc_00493A0B: mov var_150, 00000008h
  loc_00493A15: lea edx, var_150
  loc_00493A1B: lea ecx, var_60
  loc_00493A1E: call [0040130Ch] ; __vbaVarDup
  loc_00493A24: mov var_138, 0041D114h ; "Atualizado com sucesso !!!"
  loc_00493A2E: mov var_140, 00000008h
  loc_00493A38: lea edx, var_140
  loc_00493A3E: lea ecx, var_50
  loc_00493A41: call [0040130Ch] ; __vbaVarDup
  loc_00493A47: lea eax, var_80
  loc_00493A4A: push eax
  loc_00493A4B: lea ecx, var_70
  loc_00493A4E: push ecx
  loc_00493A4F: lea edx, var_60
  loc_00493A52: push edx
  loc_00493A53: push 00000040h
  loc_00493A55: lea eax, var_50
  loc_00493A58: push eax
  loc_00493A59: call [004010F4h] ; rtcMsgBox
  loc_00493A5F: lea ecx, var_80
  loc_00493A62: push ecx
  loc_00493A63: lea edx, var_70
  loc_00493A66: push edx
  loc_00493A67: lea eax, var_60
  loc_00493A6A: push eax
  loc_00493A6B: lea ecx, var_50
  loc_00493A6E: push ecx
  loc_00493A6F: push 00000004h
  loc_00493A71: call [0040104Ch] ; __vbaFreeVarList
  loc_00493A77: add esp, 00000014h
  loc_00493A7A: jmp 00493C7Ch
  loc_00493A7F: mov var_4, 0000003Eh
  loc_00493A86: mov edx, 00419348h ; "cmdAtualizar_Click"
  loc_00493A8B: lea ecx, var_2C
  loc_00493A8E: call [004012B8h] ; __vbaStrCopy
  loc_00493A94: mov edx, 00418510h ; "frmProgramacao"
  loc_00493A99: lea ecx, var_28
  loc_00493A9C: call [004012B8h] ; __vbaStrCopy
  loc_00493AA2: lea edx, var_2C
  loc_00493AA5: push edx
  loc_00493AA6: lea eax, var_28
  loc_00493AA9: push eax
  loc_00493AAA: call 004D89D0h
  loc_00493AAF: mov var_1C4, eax
  loc_00493AB5: lea ecx, var_2C
  loc_00493AB8: push ecx
  loc_00493AB9: lea edx, var_28
  loc_00493ABC: push edx
  loc_00493ABD: push 00000002h
  loc_00493ABF: call [004012C8h] ; __vbaFreeStrList
  loc_00493AC5: add esp, 0000000Ch
  loc_00493AC8: mov eax, var_1C4
  loc_00493ACE: mov var_314, eax
  loc_00493AD4: cmp var_314, 00000003h
  loc_00493ADB: jz 00493B01h
  loc_00493ADD: cmp var_314, 00000004h
  loc_00493AE4: jz 00493C5Ch
  loc_00493AEA: cmp var_314, 00000005h
  loc_00493AF1: jz 00493C6Dh
  loc_00493AF7: jmp 00493C7Ch
  loc_00493AFC: jmp 00493C7Ch
  loc_00493B01: mov var_4, 00000040h
  loc_00493B08: call [004012DCh] ; rtcErrObj
  loc_00493B0E: push eax
  loc_00493B0F: lea ecx, var_34
  loc_00493B12: push ecx
  loc_00493B13: call [004010FCh] ; __vbaObjSet
  loc_00493B19: mov var_1A8, eax
  loc_00493B1F: mov var_78, 80020004h
  loc_00493B26: mov var_80, 0000000Ah
  loc_00493B2D: mov var_68, 80020004h
  loc_00493B34: mov var_70, 0000000Ah
  loc_00493B3B: mov var_58, 80020004h
  loc_00493B42: mov var_60, 0000000Ah
  loc_00493B49: mov var_48, 80020004h
  loc_00493B50: mov var_50, 0000000Ah
  loc_00493B57: call [004012DCh] ; rtcErrObj
  loc_00493B5D: push eax
  loc_00493B5E: lea edx, var_30
  loc_00493B61: push edx
  loc_00493B62: call [004010FCh] ; __vbaObjSet
  loc_00493B68: mov var_1A0, eax
  loc_00493B6E: lea eax, var_19C
  loc_00493B74: push eax
  loc_00493B75: mov ecx, var_1A0
  loc_00493B7B: mov edx, [ecx]
  loc_00493B7D: mov eax, var_1A0
  loc_00493B83: push eax
  loc_00493B84: call [edx+0000001Ch]
  loc_00493B87: fnclex
  loc_00493B89: mov var_1A4, eax
  loc_00493B8F: cmp var_1A4, 00000000h
  loc_00493B96: jge 00493BBBh
  loc_00493B98: push 0000001Ch
  loc_00493B9A: push 004188D4h
  loc_00493B9F: mov ecx, var_1A0
  loc_00493BA5: push ecx
  loc_00493BA6: mov edx, var_1A4
  loc_00493BAC: push edx
  loc_00493BAD: call [004010A8h] ; __vbaHresultCheckObj
  loc_00493BB3: mov var_318, eax
  loc_00493BB9: jmp 00493BC5h
  loc_00493BBB: mov var_318, 00000000h
  loc_00493BC5: lea eax, var_80
  loc_00493BC8: push eax
  loc_00493BC9: lea ecx, var_70
  loc_00493BCC: push ecx
  loc_00493BCD: lea edx, var_60
  loc_00493BD0: push edx
  loc_00493BD1: lea eax, var_50
  loc_00493BD4: push eax
  loc_00493BD5: mov ecx, var_19C
  loc_00493BDB: push ecx
  loc_00493BDC: mov edx, var_1A8
  loc_00493BE2: mov eax, [edx]
  loc_00493BE4: mov ecx, var_1A8
  loc_00493BEA: push ecx
  loc_00493BEB: call [eax+00000044h]
  loc_00493BEE: fnclex
  loc_00493BF0: mov var_1AC, eax
  loc_00493BF6: cmp var_1AC, 00000000h
  loc_00493BFD: jge 00493C22h
  loc_00493BFF: push 00000044h
  loc_00493C01: push 004188D4h
  loc_00493C06: mov edx, var_1A8
  loc_00493C0C: push edx
  loc_00493C0D: mov eax, var_1AC
  loc_00493C13: push eax
  loc_00493C14: call [004010A8h] ; __vbaHresultCheckObj
  loc_00493C1A: mov var_31C, eax
  loc_00493C20: jmp 00493C2Ch
  loc_00493C22: mov var_31C, 00000000h
  loc_00493C2C: lea ecx, var_34
  loc_00493C2F: push ecx
  loc_00493C30: lea edx, var_30
  loc_00493C33: push edx
  loc_00493C34: push 00000002h
  loc_00493C36: call [00401058h] ; __vbaFreeObjList
  loc_00493C3C: add esp, 0000000Ch
  loc_00493C3F: lea eax, var_80
  loc_00493C42: push eax
  loc_00493C43: lea ecx, var_70
  loc_00493C46: push ecx
  loc_00493C47: lea edx, var_60
  loc_00493C4A: push edx
  loc_00493C4B: lea eax, var_50
  loc_00493C4E: push eax
  loc_00493C4F: push 00000004h
  loc_00493C51: call [0040104Ch] ; __vbaFreeVarList
  loc_00493C57: add esp, 00000014h
  loc_00493C5A: jmp 00493C7Ch
  loc_00493C5C: mov var_4, 00000042h
  loc_00493C63: push FFFFFFFEh
  loc_00493C65: call [0040107Ch] ; __vbaResume
  loc_00493C6B: jmp 00493C7Ch
  loc_00493C6D: mov var_4, 00000044h
  loc_00493C74: push FFFFFFFFh
  loc_00493C76: call [0040107Ch] ; __vbaResume
  loc_00493C7C: call [004010E0h] ; __vbaExitProc
  loc_00493C82: fwait
  loc_00493C83: push 00493D3Eh
  loc_00493C88: jmp 00493D28h
  loc_00493C8D: lea ecx, var_2C
  loc_00493C90: push ecx
  loc_00493C91: lea edx, var_28
  loc_00493C94: push edx
  loc_00493C95: push 00000002h
  loc_00493C97: call [004012C8h] ; __vbaFreeStrList
  loc_00493C9D: add esp, 0000000Ch
  loc_00493CA0: lea eax, var_40
  loc_00493CA3: push eax
  loc_00493CA4: lea ecx, var_3C
  loc_00493CA7: push ecx
  loc_00493CA8: lea edx, var_38
  loc_00493CAB: push edx
  loc_00493CAC: lea eax, var_34
  loc_00493CAF: push eax
  loc_00493CB0: lea ecx, var_30
  loc_00493CB3: push ecx
  loc_00493CB4: push 00000005h
  loc_00493CB6: call [00401058h] ; __vbaFreeObjList
  loc_00493CBC: add esp, 00000018h
  loc_00493CBF: lea edx, var_130
  loc_00493CC5: push edx
  loc_00493CC6: lea eax, var_120
  loc_00493CCC: push eax
  loc_00493CCD: lea ecx, var_110
  loc_00493CD3: push ecx
  loc_00493CD4: lea edx, var_100
  loc_00493CDA: push edx
  loc_00493CDB: lea eax, var_F0
  loc_00493CE1: push eax
  loc_00493CE2: lea ecx, var_E0
  loc_00493CE8: push ecx
  loc_00493CE9: lea edx, var_D0
  loc_00493CEF: push edx
  loc_00493CF0: lea eax, var_C0
  loc_00493CF6: push eax
  loc_00493CF7: lea ecx, var_B0
  loc_00493CFD: push ecx
  loc_00493CFE: lea edx, var_A0
  loc_00493D04: push edx
  loc_00493D05: lea eax, var_90
  loc_00493D0B: push eax
  loc_00493D0C: lea ecx, var_80
  loc_00493D0F: push ecx
  loc_00493D10: lea edx, var_70
  loc_00493D13: push edx
  loc_00493D14: lea eax, var_60
  loc_00493D17: push eax
  loc_00493D18: lea ecx, var_50
  loc_00493D1B: push ecx
  loc_00493D1C: push 0000000Fh
  loc_00493D1E: call [0040104Ch] ; __vbaFreeVarList
  loc_00493D24: add esp, 00000040h
  loc_00493D27: ret
  loc_00493D28: lea ecx, var_1C0
  loc_00493D2E: call [004013ACh] ; __vbaFreeObj
  loc_00493D34: lea ecx, var_24
  loc_00493D37: call [004013A8h] ; __vbaFreeStr
  loc_00493D3D: ret
  loc_00493D3E: mov edx, arg_8
  loc_00493D41: mov eax, [edx]
  loc_00493D43: mov ecx, arg_8
  loc_00493D46: push ecx
  loc_00493D47: call [eax+00000008h]
  loc_00493D4A: mov eax, var_10
  loc_00493D4D: mov ecx, var_20
  loc_00493D50: mov fs:[00000000h], ecx
  loc_00493D57: pop edi
  loc_00493D58: pop esi
  loc_00493D59: pop ebx
  loc_00493D5A: mov esp, ebp
  loc_00493D5C: pop ebp
  loc_00493D5D: retn 0004h
End Sub

Private Sub cmdFechar_UnknownEvent_9 '494A40
  loc_00494A40: push ebp
  loc_00494A41: mov ebp, esp
  loc_00494A43: sub esp, 00000018h
  loc_00494A46: push 0040C696h ; __vbaExceptHandler
  loc_00494A4B: mov eax, fs:[00000000h]
  loc_00494A51: push eax
  loc_00494A52: mov fs:[00000000h], esp
  loc_00494A59: mov eax, 000000D0h
  loc_00494A5E: call 0040C690h ; __vbaChkstk
  loc_00494A63: push ebx
  loc_00494A64: push esi
  loc_00494A65: push edi
  loc_00494A66: mov var_18, esp
  loc_00494A69: mov var_14, 00404368h
  loc_00494A70: mov eax, arg_8
  loc_00494A73: and eax, 00000001h
  loc_00494A76: mov var_10, eax
  loc_00494A79: mov ecx, arg_8
  loc_00494A7C: and ecx, FFFFFFFEh
  loc_00494A7F: mov arg_8, ecx
  loc_00494A82: mov var_C, 00000000h
  loc_00494A89: mov edx, arg_8
  loc_00494A8C: mov eax, [edx]
  loc_00494A8E: mov ecx, arg_8
  loc_00494A91: push ecx
  loc_00494A92: call [eax+00000004h]
  loc_00494A95: mov var_4, 00000001h
  loc_00494A9C: mov var_4, 00000002h
  loc_00494AA3: push 00000001h
  loc_00494AA5: call [004010F8h] ; __vbaOnError
  loc_00494AAB: mov var_4, 00000004h
  loc_00494AB2: cmp [004DCB20h], 00000000h
  loc_00494AB9: jnz 00494AD7h
  loc_00494ABB: push 004DCB20h
  loc_00494AC0: push 00419C8Ch
  loc_00494AC5: call [0040129Ch] ; __vbaNew2
  loc_00494ACB: mov var_E0, 004DCB20h
  loc_00494AD5: jmp 00494AE1h
  loc_00494AD7: mov var_E0, 004DCB20h
  loc_00494AE1: mov edx, var_E0
  loc_00494AE7: mov eax, [edx]
  loc_00494AE9: mov var_B8, eax
  loc_00494AEF: mov ecx, arg_8
  loc_00494AF2: push ecx
  loc_00494AF3: lea edx, var_2C
  loc_00494AF6: push edx
  loc_00494AF7: call [00401108h] ; __vbaObjSetAddref
  loc_00494AFD: push eax
  loc_00494AFE: mov eax, var_B8
  loc_00494B04: mov ecx, [eax]
  loc_00494B06: mov edx, var_B8
  loc_00494B0C: push edx
  loc_00494B0D: call [ecx+00000010h]
  loc_00494B10: fnclex
  loc_00494B12: mov var_BC, eax
  loc_00494B18: cmp var_BC, 00000000h
  loc_00494B1F: jge 00494B44h
  loc_00494B21: push 00000010h
  loc_00494B23: push 00419C7Ch
  loc_00494B28: mov eax, var_B8
  loc_00494B2E: push eax
  loc_00494B2F: mov ecx, var_BC
  loc_00494B35: push ecx
  loc_00494B36: call [004010A8h] ; __vbaHresultCheckObj
  loc_00494B3C: mov var_E4, eax
  loc_00494B42: jmp 00494B4Eh
  loc_00494B44: mov var_E4, 00000000h
  loc_00494B4E: lea ecx, var_2C
  loc_00494B51: call [004013ACh] ; __vbaFreeObj
  loc_00494B57: jmp 00494D59h
  loc_00494B5C: mov var_4, 00000007h
  loc_00494B63: mov edx, 00419C4Ch ; "cmdFechar_Click"
  loc_00494B68: lea ecx, var_28
  loc_00494B6B: call [004012B8h] ; __vbaStrCopy
  loc_00494B71: mov edx, 00418510h ; "frmProgramacao"
  loc_00494B76: lea ecx, var_24
  loc_00494B79: call [004012B8h] ; __vbaStrCopy
  loc_00494B7F: lea edx, var_28
  loc_00494B82: push edx
  loc_00494B83: lea eax, var_24
  loc_00494B86: push eax
  loc_00494B87: call 004D89D0h
  loc_00494B8C: mov var_C8, eax
  loc_00494B92: lea ecx, var_28
  loc_00494B95: push ecx
  loc_00494B96: lea edx, var_24
  loc_00494B99: push edx
  loc_00494B9A: push 00000002h
  loc_00494B9C: call [004012C8h] ; __vbaFreeStrList
  loc_00494BA2: add esp, 0000000Ch
  loc_00494BA5: mov eax, var_C8
  loc_00494BAB: mov var_E8, eax
  loc_00494BB1: cmp var_E8, 00000003h
  loc_00494BB8: jz 00494BDEh
  loc_00494BBA: cmp var_E8, 00000004h
  loc_00494BC1: jz 00494D39h
  loc_00494BC7: cmp var_E8, 00000005h
  loc_00494BCE: jz 00494D4Ah
  loc_00494BD4: jmp 00494D59h
  loc_00494BD9: jmp 00494D59h
  loc_00494BDE: mov var_4, 00000009h
  loc_00494BE5: call [004012DCh] ; rtcErrObj
  loc_00494BEB: push eax
  loc_00494BEC: lea ecx, var_30
  loc_00494BEF: push ecx
  loc_00494BF0: call [004010FCh] ; __vbaObjSet
  loc_00494BF6: mov var_C0, eax
  loc_00494BFC: mov var_68, 80020004h
  loc_00494C03: mov var_70, 0000000Ah
  loc_00494C0A: mov var_58, 80020004h
  loc_00494C11: mov var_60, 0000000Ah
  loc_00494C18: mov var_48, 80020004h
  loc_00494C1F: mov var_50, 0000000Ah
  loc_00494C26: mov var_38, 80020004h
  loc_00494C2D: mov var_40, 0000000Ah
  loc_00494C34: call [004012DCh] ; rtcErrObj
  loc_00494C3A: push eax
  loc_00494C3B: lea edx, var_2C
  loc_00494C3E: push edx
  loc_00494C3F: call [004010FCh] ; __vbaObjSet
  loc_00494C45: mov var_B8, eax
  loc_00494C4B: lea eax, var_B4
  loc_00494C51: push eax
  loc_00494C52: mov ecx, var_B8
  loc_00494C58: mov edx, [ecx]
  loc_00494C5A: mov eax, var_B8
  loc_00494C60: push eax
  loc_00494C61: call [edx+0000001Ch]
  loc_00494C64: fnclex
  loc_00494C66: mov var_BC, eax
  loc_00494C6C: cmp var_BC, 00000000h
  loc_00494C73: jge 00494C98h
  loc_00494C75: push 0000001Ch
  loc_00494C77: push 004188D4h
  loc_00494C7C: mov ecx, var_B8
  loc_00494C82: push ecx
  loc_00494C83: mov edx, var_BC
  loc_00494C89: push edx
  loc_00494C8A: call [004010A8h] ; __vbaHresultCheckObj
  loc_00494C90: mov var_EC, eax
  loc_00494C96: jmp 00494CA2h
  loc_00494C98: mov var_EC, 00000000h
  loc_00494CA2: lea eax, var_70
  loc_00494CA5: push eax
  loc_00494CA6: lea ecx, var_60
  loc_00494CA9: push ecx
  loc_00494CAA: lea edx, var_50
  loc_00494CAD: push edx
  loc_00494CAE: lea eax, var_40
  loc_00494CB1: push eax
  loc_00494CB2: mov ecx, var_B4
  loc_00494CB8: push ecx
  loc_00494CB9: mov edx, var_C0
  loc_00494CBF: mov eax, [edx]
  loc_00494CC1: mov ecx, var_C0
  loc_00494CC7: push ecx
  loc_00494CC8: call [eax+00000044h]
  loc_00494CCB: fnclex
  loc_00494CCD: mov var_C4, eax
  loc_00494CD3: cmp var_C4, 00000000h
  loc_00494CDA: jge 00494CFFh
  loc_00494CDC: push 00000044h
  loc_00494CDE: push 004188D4h
  loc_00494CE3: mov edx, var_C0
  loc_00494CE9: push edx
  loc_00494CEA: mov eax, var_C4
  loc_00494CF0: push eax
  loc_00494CF1: call [004010A8h] ; __vbaHresultCheckObj
  loc_00494CF7: mov var_F0, eax
  loc_00494CFD: jmp 00494D09h
  loc_00494CFF: mov var_F0, 00000000h
  loc_00494D09: lea ecx, var_30
  loc_00494D0C: push ecx
  loc_00494D0D: lea edx, var_2C
  loc_00494D10: push edx
  loc_00494D11: push 00000002h
  loc_00494D13: call [00401058h] ; __vbaFreeObjList
  loc_00494D19: add esp, 0000000Ch
  loc_00494D1C: lea eax, var_70
  loc_00494D1F: push eax
  loc_00494D20: lea ecx, var_60
  loc_00494D23: push ecx
  loc_00494D24: lea edx, var_50
  loc_00494D27: push edx
  loc_00494D28: lea eax, var_40
  loc_00494D2B: push eax
  loc_00494D2C: push 00000004h
  loc_00494D2E: call [0040104Ch] ; __vbaFreeVarList
  loc_00494D34: add esp, 00000014h
  loc_00494D37: jmp 00494D59h
  loc_00494D39: mov var_4, 0000000Bh
  loc_00494D40: push FFFFFFFEh
  loc_00494D42: call [0040107Ch] ; __vbaResume
  loc_00494D48: jmp 00494D59h
  loc_00494D4A: mov var_4, 0000000Dh
  loc_00494D51: push FFFFFFFFh
  loc_00494D53: call [0040107Ch] ; __vbaResume
  loc_00494D59: call [004010E0h] ; __vbaExitProc
  loc_00494D5F: push 00494DA9h
  loc_00494D64: jmp 00494DA8h
  loc_00494D66: lea ecx, var_28
  loc_00494D69: push ecx
  loc_00494D6A: lea edx, var_24
  loc_00494D6D: push edx
  loc_00494D6E: push 00000002h
  loc_00494D70: call [004012C8h] ; __vbaFreeStrList
  loc_00494D76: add esp, 0000000Ch
  loc_00494D79: lea eax, var_30
  loc_00494D7C: push eax
  loc_00494D7D: lea ecx, var_2C
  loc_00494D80: push ecx
  loc_00494D81: push 00000002h
  loc_00494D83: call [00401058h] ; __vbaFreeObjList
  loc_00494D89: add esp, 0000000Ch
  loc_00494D8C: lea edx, var_70
  loc_00494D8F: push edx
  loc_00494D90: lea eax, var_60
  loc_00494D93: push eax
  loc_00494D94: lea ecx, var_50
  loc_00494D97: push ecx
  loc_00494D98: lea edx, var_40
  loc_00494D9B: push edx
  loc_00494D9C: push 00000004h
  loc_00494D9E: call [0040104Ch] ; __vbaFreeVarList
  loc_00494DA4: add esp, 00000014h
  loc_00494DA7: ret
  loc_00494DA8: ret
  loc_00494DA9: mov eax, arg_8
  loc_00494DAC: mov ecx, [eax]
  loc_00494DAE: mov edx, arg_8
  loc_00494DB1: push edx
  loc_00494DB2: call [ecx+00000008h]
  loc_00494DB5: mov eax, var_10
  loc_00494DB8: mov ecx, var_20
  loc_00494DBB: mov fs:[00000000h], ecx
  loc_00494DC2: pop edi
  loc_00494DC3: pop esi
  loc_00494DC4: pop ebx
  loc_00494DC5: mov esp, ebp
  loc_00494DC7: pop ebp
  loc_00494DC8: retn 0004h
End Sub

Private Sub Proc_10_16_49BB10() '49BB10
  loc_0049BB10: push ebp
  loc_0049BB11: mov ebp, esp
  loc_0049BB13: sub esp, 00000018h
  loc_0049BB16: push 0040C696h ; __vbaExceptHandler
  loc_0049BB1B: mov eax, fs:[00000000h]
  loc_0049BB21: push eax
  loc_0049BB22: mov fs:[00000000h], esp
  loc_0049BB29: mov eax, 000002A8h
  loc_0049BB2E: call 0040C690h ; __vbaChkstk
  loc_0049BB33: push ebx
  loc_0049BB34: push esi
  loc_0049BB35: push edi
  loc_0049BB36: mov var_18, esp
  loc_0049BB39: mov var_14, 004050A8h
  loc_0049BB40: mov var_10, 00000000h
  loc_0049BB47: mov var_C, 00000000h
  loc_0049BB4E: mov var_4, 00000001h
  loc_0049BB55: mov var_4, 00000002h
  loc_0049BB5C: push 00000001h
  loc_0049BB5E: call [004010F8h] ; __vbaOnError
  loc_0049BB64: mov var_4, 00000005h
  loc_0049BB6B: mov var_104, 00000000h
  loc_0049BB75: lea eax, var_104
  loc_0049BB7B: push eax
  loc_0049BB7C: call [00401278h] ; __vbaDateVar
  loc_0049BB82: fstp real8 ptr var_34
  loc_0049BB85: mov var_4, 00000008h
  loc_0049BB8C: push 0041A6ECh
  loc_0049BB91: call [004011ECh] ; __vbaNew
  loc_0049BB97: push eax
  loc_0049BB98: lea ecx, var_28
  loc_0049BB9B: push ecx
  loc_0049BB9C: call [004010FCh] ; __vbaObjSet
  loc_0049BBA2: mov var_4, 0000000Ah
  loc_0049BBA9: mov edx, var_28
  loc_0049BBAC: push edx
  loc_0049BBAD: lea eax, var_1B8
  loc_0049BBB3: push eax
  loc_0049BBB4: call [00401108h] ; __vbaObjSetAddref
  loc_0049BBBA: mov var_4, 0000000Ch
  loc_0049BBC1: cmp [004DC0A8h], 00000000h
  loc_0049BBC8: jnz 0049BBE6h
  loc_0049BBCA: push 004DC0A8h
  loc_0049BBCF: push 00419654h
  loc_0049BBD4: call [0040129Ch] ; __vbaNew2
  loc_0049BBDA: mov var_1E8, 004DC0A8h
  loc_0049BBE4: jmp 0049BBF0h
  loc_0049BBE6: mov var_1E8, 004DC0A8h
  loc_0049BBF0: mov ecx, var_1E8
  loc_0049BBF6: mov edx, [ecx]
  loc_0049BBF8: mov var_FC, edx
  loc_0049BBFE: mov var_104, 00000009h
  loc_0049BC08: mov eax, 00000010h
  loc_0049BC0D: call 0040C690h ; __vbaChkstk
  loc_0049BC12: mov eax, esp
  loc_0049BC14: mov ecx, var_104
  loc_0049BC1A: mov [eax], ecx
  loc_0049BC1C: mov edx, var_100
  loc_0049BC22: mov [eax+00000004h], edx
  loc_0049BC25: mov ecx, var_FC
  loc_0049BC2B: mov [eax+00000008h], ecx
  loc_0049BC2E: mov edx, var_F8
  loc_0049BC34: mov [eax+0000000Ch], edx
  loc_0049BC37: mov eax, var_1B8
  loc_0049BC3D: mov ecx, [eax]
  loc_0049BC3F: mov edx, var_1B8
  loc_0049BC45: push edx
  loc_0049BC46: call [ecx+0000002Ch]
  loc_0049BC49: fnclex
  loc_0049BC4B: mov var_15C, eax
  loc_0049BC51: cmp var_15C, 00000000h
  loc_0049BC58: jge 0049BC7Dh
  loc_0049BC5A: push 0000002Ch
  loc_0049BC5C: push 00419CCCh
  loc_0049BC61: mov eax, var_1B8
  loc_0049BC67: push eax
  loc_0049BC68: mov ecx, var_15C
  loc_0049BC6E: push ecx
  loc_0049BC6F: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049BC75: mov var_1EC, eax
  loc_0049BC7B: jmp 0049BC87h
  loc_0049BC7D: mov var_1EC, 00000000h
  loc_0049BC87: mov var_4, 0000000Eh
  loc_0049BC8E: push 00000003h
  loc_0049BC90: mov edx, var_1B8
  loc_0049BC96: mov eax, [edx]
  loc_0049BC98: mov ecx, var_1B8
  loc_0049BC9E: push ecx
  loc_0049BC9F: call [eax+000000F0h]
  loc_0049BCA5: fnclex
  loc_0049BCA7: mov var_15C, eax
  loc_0049BCAD: cmp var_15C, 00000000h
  loc_0049BCB4: jge 0049BCDCh
  loc_0049BCB6: push 000000F0h
  loc_0049BCBB: push 00419CCCh
  loc_0049BCC0: mov edx, var_1B8
  loc_0049BCC6: push edx
  loc_0049BCC7: mov eax, var_15C
  loc_0049BCCD: push eax
  loc_0049BCCE: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049BCD4: mov var_1F0, eax
  loc_0049BCDA: jmp 0049BCE6h
  loc_0049BCDC: mov var_1F0, 00000000h
  loc_0049BCE6: mov var_4, 00000010h
  loc_0049BCED: push 00000001h
  loc_0049BCEF: mov ecx, var_1B8
  loc_0049BCF5: mov edx, [ecx]
  loc_0049BCF7: mov eax, var_1B8
  loc_0049BCFD: push eax
  loc_0049BCFE: call [edx+0000004Ch]
  loc_0049BD01: fnclex
  loc_0049BD03: mov var_15C, eax
  loc_0049BD09: cmp var_15C, 00000000h
  loc_0049BD10: jge 0049BD35h
  loc_0049BD12: push 0000004Ch
  loc_0049BD14: push 00419CCCh
  loc_0049BD19: mov ecx, var_1B8
  loc_0049BD1F: push ecx
  loc_0049BD20: mov edx, var_15C
  loc_0049BD26: push edx
  loc_0049BD27: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049BD2D: mov var_1F4, eax
  loc_0049BD33: jmp 0049BD3Fh
  loc_0049BD35: mov var_1F4, 00000000h
  loc_0049BD3F: mov var_4, 00000012h
  loc_0049BD46: push 00000004h
  loc_0049BD48: mov eax, var_1B8
  loc_0049BD4E: mov ecx, [eax]
  loc_0049BD50: mov edx, var_1B8
  loc_0049BD56: push edx
  loc_0049BD57: call [ecx+0000005Ch]
  loc_0049BD5A: fnclex
  loc_0049BD5C: mov var_15C, eax
  loc_0049BD62: cmp var_15C, 00000000h
  loc_0049BD69: jge 0049BD8Eh
  loc_0049BD6B: push 0000005Ch
  loc_0049BD6D: push 00419CCCh
  loc_0049BD72: mov eax, var_1B8
  loc_0049BD78: push eax
  loc_0049BD79: mov ecx, var_15C
  loc_0049BD7F: push ecx
  loc_0049BD80: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049BD86: mov var_1F8, eax
  loc_0049BD8C: jmp 0049BD98h
  loc_0049BD8E: mov var_1F8, 00000000h
  loc_0049BD98: mov var_4, 00000014h
  loc_0049BD9F: mov edx, arg_C
  loc_0049BDA2: mov eax, [edx]
  loc_0049BDA4: mov var_10C, eax
  loc_0049BDAA: mov ecx, [edx+00000004h]
  loc_0049BDAD: mov var_108, ecx
  loc_0049BDB3: mov var_114, 00008007h
  loc_0049BDBD: mov var_104, 00000000h
  loc_0049BDC7: lea edx, var_114
  loc_0049BDCD: push edx
  loc_0049BDCE: lea eax, var_104
  loc_0049BDD4: push eax
  loc_0049BDD5: call [00401198h] ; __vbaVarTstEq
  loc_0049BDDB: movsx ecx, ax
  loc_0049BDDE: test ecx, ecx
  loc_0049BDE0: jz 0049BE43h
  loc_0049BDE2: mov var_4, 00000016h
  loc_0049BDE9: push 0041C90Ch ; "Select Top 0 * From Programacao"
  loc_0049BDEE: mov edx, var_1B8
  loc_0049BDF4: mov eax, [edx]
  loc_0049BDF6: mov ecx, var_1B8
  loc_0049BDFC: push ecx
  loc_0049BDFD: call [eax+00000070h]
  loc_0049BE00: fnclex
  loc_0049BE02: mov var_15C, eax
  loc_0049BE08: cmp var_15C, 00000000h
  loc_0049BE0F: jge 0049BE34h
  loc_0049BE11: push 00000070h
  loc_0049BE13: push 00419CCCh
  loc_0049BE18: mov edx, var_1B8
  loc_0049BE1E: push edx
  loc_0049BE1F: mov eax, var_15C
  loc_0049BE25: push eax
  loc_0049BE26: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049BE2C: mov var_1FC, eax
  loc_0049BE32: jmp 0049BE3Eh
  loc_0049BE34: mov var_1FC, 00000000h
  loc_0049BE3E: jmp 0049C067h
  loc_0049BE43: mov var_4, 0000001Ah
  loc_0049BE4A: push 00000000h
  loc_0049BE4C: push 00000000h
  loc_0049BE4E: push 00000001h
  loc_0049BE50: push 00000000h
  loc_0049BE52: lea ecx, var_F0
  loc_0049BE58: push ecx
  loc_0049BE59: push 00000010h
  loc_0049BE5B: push 00000880h
  loc_0049BE60: call [004011E0h] ; __vbaRedim
  loc_0049BE66: add esp, 0000001Ch
  loc_0049BE69: mov edx, arg_C
  loc_0049BE6C: mov var_FC, edx
  loc_0049BE72: mov var_104, 00004007h
  loc_0049BE7C: lea edx, var_104
  loc_0049BE82: mov eax, var_F0
  loc_0049BE88: xor ecx, ecx
  loc_0049BE8A: sub ecx, [eax+00000014h]
  loc_0049BE8D: shl ecx, 04h
  loc_0049BE90: mov eax, var_F0
  loc_0049BE96: mov eax, [eax+0000000Ch]
  loc_0049BE99: add ecx, eax
  loc_0049BE9B: call [00401168h] ; __vbaVarZero
  loc_0049BEA1: lea ecx, var_F0
  loc_0049BEA7: push ecx
  loc_0049BEA8: call 004AE990h
  loc_0049BEAD: mov edx, eax
  loc_0049BEAF: lea ecx, var_38
  loc_0049BEB2: call [00401358h] ; __vbaStrMove
  loc_0049BEB8: lea edx, var_F0
  loc_0049BEBE: push edx
  loc_0049BEBF: push 00000000h
  loc_0049BEC1: call [00401154h] ; __vbaErase
  loc_0049BEC7: push 00000000h
  loc_0049BEC9: push 00000000h
  loc_0049BECB: push 00000001h
  loc_0049BECD: push 00000000h
  loc_0049BECF: lea eax, var_F4
  loc_0049BED5: push eax
  loc_0049BED6: push 00000010h
  loc_0049BED8: push 00000880h
  loc_0049BEDD: call [004011E0h] ; __vbaRedim
  loc_0049BEE3: add esp, 0000001Ch
  loc_0049BEE6: mov ecx, arg_10
  loc_0049BEE9: mov var_10C, ecx
  loc_0049BEEF: mov var_114, 00004007h
  loc_0049BEF9: lea edx, var_114
  loc_0049BEFF: mov eax, var_F4
  loc_0049BF05: xor ecx, ecx
  loc_0049BF07: sub ecx, [eax+00000014h]
  loc_0049BF0A: shl ecx, 04h
  loc_0049BF0D: mov eax, var_F4
  loc_0049BF13: mov eax, [eax+0000000Ch]
  loc_0049BF16: add ecx, eax
  loc_0049BF18: call [00401168h] ; __vbaVarZero
  loc_0049BF1E: lea ecx, var_F4
  loc_0049BF24: push ecx
  loc_0049BF25: call 004AE990h
  loc_0049BF2A: mov edx, eax
  loc_0049BF2C: lea ecx, var_48
  loc_0049BF2F: call [00401358h] ; __vbaStrMove
  loc_0049BF35: lea edx, var_F4
  loc_0049BF3B: push edx
  loc_0049BF3C: push 00000000h
  loc_0049BF3E: call [00401154h] ; __vbaErase
  loc_0049BF44: push 0041C950h ; "Select * From Programacao "
  loc_0049BF49: push 0041C98Ch ; "Where Data >= "
  loc_0049BF4E: call [00401084h] ; __vbaStrCat
  loc_0049BF54: mov edx, eax
  loc_0049BF56: lea ecx, var_3C
  loc_0049BF59: call [00401358h] ; __vbaStrMove
  loc_0049BF5F: push eax
  loc_0049BF60: mov eax, var_38
  loc_0049BF63: push eax
  loc_0049BF64: call [00401084h] ; __vbaStrCat
  loc_0049BF6A: mov edx, eax
  loc_0049BF6C: lea ecx, var_40
  loc_0049BF6F: call [00401358h] ; __vbaStrMove
  loc_0049BF75: push eax
  loc_0049BF76: push 0041B4C8h ; " and "
  loc_0049BF7B: call [00401084h] ; __vbaStrCat
  loc_0049BF81: mov edx, eax
  loc_0049BF83: lea ecx, var_44
  loc_0049BF86: call [00401358h] ; __vbaStrMove
  loc_0049BF8C: push eax
  loc_0049BF8D: push 0041D7D4h ; "Data <= "
  loc_0049BF92: call [00401084h] ; __vbaStrCat
  loc_0049BF98: mov edx, eax
  loc_0049BF9A: lea ecx, var_4C
  loc_0049BF9D: call [00401358h] ; __vbaStrMove
  loc_0049BFA3: push eax
  loc_0049BFA4: mov ecx, var_48
  loc_0049BFA7: push ecx
  loc_0049BFA8: call [00401084h] ; __vbaStrCat
  loc_0049BFAE: mov edx, eax
  loc_0049BFB0: lea ecx, var_50
  loc_0049BFB3: call [00401358h] ; __vbaStrMove
  loc_0049BFB9: push eax
  loc_0049BFBA: push 0041961Ch
  loc_0049BFBF: call [00401084h] ; __vbaStrCat
  loc_0049BFC5: mov edx, eax
  loc_0049BFC7: lea ecx, var_54
  loc_0049BFCA: call [00401358h] ; __vbaStrMove
  loc_0049BFD0: push eax
  loc_0049BFD1: push 0041D7ECh ; "Order By Data"
  loc_0049BFD6: call [00401084h] ; __vbaStrCat
  loc_0049BFDC: mov edx, eax
  loc_0049BFDE: lea ecx, var_58
  loc_0049BFE1: call [00401358h] ; __vbaStrMove
  loc_0049BFE7: push eax
  loc_0049BFE8: mov edx, var_1B8
  loc_0049BFEE: mov eax, [edx]
  loc_0049BFF0: mov ecx, var_1B8
  loc_0049BFF6: push ecx
  loc_0049BFF7: call [eax+00000070h]
  loc_0049BFFA: fnclex
  loc_0049BFFC: mov var_15C, eax
  loc_0049C002: cmp var_15C, 00000000h
  loc_0049C009: jge 0049C02Eh
  loc_0049C00B: push 00000070h
  loc_0049C00D: push 00419CCCh
  loc_0049C012: mov edx, var_1B8
  loc_0049C018: push edx
  loc_0049C019: mov eax, var_15C
  loc_0049C01F: push eax
  loc_0049C020: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C026: mov var_200, eax
  loc_0049C02C: jmp 0049C038h
  loc_0049C02E: mov var_200, 00000000h
  loc_0049C038: lea ecx, var_58
  loc_0049C03B: push ecx
  loc_0049C03C: lea edx, var_54
  loc_0049C03F: push edx
  loc_0049C040: lea eax, var_50
  loc_0049C043: push eax
  loc_0049C044: lea ecx, var_48
  loc_0049C047: push ecx
  loc_0049C048: lea edx, var_4C
  loc_0049C04B: push edx
  loc_0049C04C: lea eax, var_44
  loc_0049C04F: push eax
  loc_0049C050: lea ecx, var_40
  loc_0049C053: push ecx
  loc_0049C054: lea edx, var_38
  loc_0049C057: push edx
  loc_0049C058: lea eax, var_3C
  loc_0049C05B: push eax
  loc_0049C05C: push 00000009h
  loc_0049C05E: call [004012C8h] ; __vbaFreeStrList
  loc_0049C064: add esp, 00000028h
  loc_0049C067: mov var_4, 0000001Eh
  loc_0049C06E: mov var_10C, 80020004h
  loc_0049C078: mov var_114, 0000000Ah
  loc_0049C082: mov var_FC, 80020004h
  loc_0049C08C: mov var_104, 0000000Ah
  loc_0049C096: push FFFFFFFFh
  loc_0049C098: push FFFFFFFFh
  loc_0049C09A: push FFFFFFFFh
  loc_0049C09C: mov eax, 00000010h
  loc_0049C0A1: call 0040C690h ; __vbaChkstk
  loc_0049C0A6: mov ecx, esp
  loc_0049C0A8: mov edx, var_114
  loc_0049C0AE: mov [ecx], edx
  loc_0049C0B0: mov eax, var_110
  loc_0049C0B6: mov [ecx+00000004h], eax
  loc_0049C0B9: mov edx, var_10C
  loc_0049C0BF: mov [ecx+00000008h], edx
  loc_0049C0C2: mov eax, var_108
  loc_0049C0C8: mov [ecx+0000000Ch], eax
  loc_0049C0CB: mov eax, 00000010h
  loc_0049C0D0: call 0040C690h ; __vbaChkstk
  loc_0049C0D5: mov ecx, esp
  loc_0049C0D7: mov edx, var_104
  loc_0049C0DD: mov [ecx], edx
  loc_0049C0DF: mov eax, var_100
  loc_0049C0E5: mov [ecx+00000004h], eax
  loc_0049C0E8: mov edx, var_FC
  loc_0049C0EE: mov [ecx+00000008h], edx
  loc_0049C0F1: mov eax, var_F8
  loc_0049C0F7: mov [ecx+0000000Ch], eax
  loc_0049C0FA: mov ecx, var_1B8
  loc_0049C100: mov edx, [ecx]
  loc_0049C102: mov eax, var_1B8
  loc_0049C108: push eax
  loc_0049C109: call [edx+000000A0h]
  loc_0049C10F: fnclex
  loc_0049C111: mov var_15C, eax
  loc_0049C117: cmp var_15C, 00000000h
  loc_0049C11E: jge 0049C146h
  loc_0049C120: push 000000A0h
  loc_0049C125: push 00419CCCh
  loc_0049C12A: mov ecx, var_1B8
  loc_0049C130: push ecx
  loc_0049C131: mov edx, var_15C
  loc_0049C137: push edx
  loc_0049C138: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C13E: mov var_204, eax
  loc_0049C144: jmp 0049C150h
  loc_0049C146: mov var_204, 00000000h
  loc_0049C150: mov var_4, 00000020h
  loc_0049C157: mov var_84, 00000000h
  loc_0049C161: mov var_8C, 00000009h
  loc_0049C16B: mov eax, 00000010h
  loc_0049C170: call 0040C690h ; __vbaChkstk
  loc_0049C175: mov eax, esp
  loc_0049C177: mov ecx, var_8C
  loc_0049C17D: mov [eax], ecx
  loc_0049C17F: mov edx, var_88
  loc_0049C185: mov [eax+00000004h], edx
  loc_0049C188: mov ecx, var_84
  loc_0049C18E: mov [eax+00000008h], ecx
  loc_0049C191: mov edx, var_80
  loc_0049C194: mov [eax+0000000Ch], edx
  loc_0049C197: mov eax, var_1B8
  loc_0049C19D: mov ecx, [eax]
  loc_0049C19F: mov edx, var_1B8
  loc_0049C1A5: push edx
  loc_0049C1A6: call [ecx+0000002Ch]
  loc_0049C1A9: fnclex
  loc_0049C1AB: mov var_15C, eax
  loc_0049C1B1: cmp var_15C, 00000000h
  loc_0049C1B8: jge 0049C1DDh
  loc_0049C1BA: push 0000002Ch
  loc_0049C1BC: push 00419CCCh
  loc_0049C1C1: mov eax, var_1B8
  loc_0049C1C7: push eax
  loc_0049C1C8: mov ecx, var_15C
  loc_0049C1CE: push ecx
  loc_0049C1CF: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C1D5: mov var_208, eax
  loc_0049C1DB: jmp 0049C1E7h
  loc_0049C1DD: mov var_208, 00000000h
  loc_0049C1E7: lea ecx, var_8C
  loc_0049C1ED: call [00401034h] ; __vbaFreeVar
  loc_0049C1F3: mov var_4, 00000022h
  loc_0049C1FA: push 0041A6ECh
  loc_0049C1FF: call [004011ECh] ; __vbaNew
  loc_0049C205: push eax
  loc_0049C206: lea edx, var_5C
  loc_0049C209: push edx
  loc_0049C20A: call [004010FCh] ; __vbaObjSet
  loc_0049C210: push eax
  loc_0049C211: mov eax, arg_8
  loc_0049C214: add eax, 00000034h
  loc_0049C217: push eax
  loc_0049C218: call [00401108h] ; __vbaObjSetAddref
  loc_0049C21E: lea ecx, var_5C
  loc_0049C221: call [004013ACh] ; __vbaFreeObj
  loc_0049C227: mov var_4, 00000025h
  loc_0049C22E: lea ecx, var_5C
  loc_0049C231: push ecx
  loc_0049C232: mov edx, var_1B8
  loc_0049C238: mov eax, [edx]
  loc_0049C23A: mov ecx, var_1B8
  loc_0049C240: push ecx
  loc_0049C241: call [eax+00000054h]
  loc_0049C244: fnclex
  loc_0049C246: mov var_15C, eax
  loc_0049C24C: cmp var_15C, 00000000h
  loc_0049C253: jge 0049C278h
  loc_0049C255: push 00000054h
  loc_0049C257: push 00419CCCh
  loc_0049C25C: mov edx, var_1B8
  loc_0049C262: push edx
  loc_0049C263: mov eax, var_15C
  loc_0049C269: push eax
  loc_0049C26A: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C270: mov var_20C, eax
  loc_0049C276: jmp 0049C282h
  loc_0049C278: mov var_20C, 00000000h
  loc_0049C282: mov ecx, var_5C
  loc_0049C285: mov var_160, ecx
  loc_0049C28B: lea edx, var_150
  loc_0049C291: push edx
  loc_0049C292: mov eax, var_160
  loc_0049C298: mov ecx, [eax]
  loc_0049C29A: mov edx, var_160
  loc_0049C2A0: push edx
  loc_0049C2A1: call [ecx+0000001Ch]
  loc_0049C2A4: fnclex
  loc_0049C2A6: mov var_164, eax
  loc_0049C2AC: cmp var_164, 00000000h
  loc_0049C2B3: jge 0049C2D8h
  loc_0049C2B5: push 0000001Ch
  loc_0049C2B7: push 0041D808h
  loc_0049C2BC: mov eax, var_160
  loc_0049C2C2: push eax
  loc_0049C2C3: mov ecx, var_164
  loc_0049C2C9: push ecx
  loc_0049C2CA: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C2D0: mov var_210, eax
  loc_0049C2D6: jmp 0049C2E2h
  loc_0049C2D8: mov var_210, 00000000h
  loc_0049C2E2: mov ecx, var_150
  loc_0049C2E8: sub ecx, 00000001h
  loc_0049C2EB: jo 0049E08Bh
  loc_0049C2F1: call [004011A8h] ; __vbaI2I4
  loc_0049C2F7: mov var_1C0, ax
  loc_0049C2FE: mov var_1BC, 0001h
  loc_0049C307: mov var_2C, 0000h
  loc_0049C30D: lea ecx, var_5C
  loc_0049C310: call [004013ACh] ; __vbaFreeObj
  loc_0049C316: jmp 0049C32Dh
  loc_0049C318: mov dx, var_2C
  loc_0049C31C: add dx, var_1BC
  loc_0049C323: jo 0049E08Bh
  loc_0049C329: mov var_2C, dx
  loc_0049C32D: mov ax, var_2C
  loc_0049C331: cmp ax, var_1C0
  loc_0049C338: jg 0049C9E3h
  loc_0049C33E: mov var_4, 00000027h
  loc_0049C345: lea ecx, var_5C
  loc_0049C348: push ecx
  loc_0049C349: mov edx, var_1B8
  loc_0049C34F: mov eax, [edx]
  loc_0049C351: mov ecx, var_1B8
  loc_0049C357: push ecx
  loc_0049C358: call [eax+00000054h]
  loc_0049C35B: fnclex
  loc_0049C35D: mov var_15C, eax
  loc_0049C363: cmp var_15C, 00000000h
  loc_0049C36A: jge 0049C38Fh
  loc_0049C36C: push 00000054h
  loc_0049C36E: push 00419CCCh
  loc_0049C373: mov edx, var_1B8
  loc_0049C379: push edx
  loc_0049C37A: mov eax, var_15C
  loc_0049C380: push eax
  loc_0049C381: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C387: mov var_214, eax
  loc_0049C38D: jmp 0049C399h
  loc_0049C38F: mov var_214, 00000000h
  loc_0049C399: mov ecx, var_5C
  loc_0049C39C: mov var_160, ecx
  loc_0049C3A2: mov dx, var_2C
  loc_0049C3A6: mov var_FC, dx
  loc_0049C3AD: mov var_104, 00000002h
  loc_0049C3B7: lea eax, var_60
  loc_0049C3BA: push eax
  loc_0049C3BB: mov eax, 00000010h
  loc_0049C3C0: call 0040C690h ; __vbaChkstk
  loc_0049C3C5: mov ecx, esp
  loc_0049C3C7: mov edx, var_104
  loc_0049C3CD: mov [ecx], edx
  loc_0049C3CF: mov eax, var_100
  loc_0049C3D5: mov [ecx+00000004h], eax
  loc_0049C3D8: mov edx, var_FC
  loc_0049C3DE: mov [ecx+00000008h], edx
  loc_0049C3E1: mov eax, var_F8
  loc_0049C3E7: mov [ecx+0000000Ch], eax
  loc_0049C3EA: mov ecx, var_160
  loc_0049C3F0: mov edx, [ecx]
  loc_0049C3F2: mov eax, var_160
  loc_0049C3F8: push eax
  loc_0049C3F9: call [edx+00000028h]
  loc_0049C3FC: fnclex
  loc_0049C3FE: mov var_164, eax
  loc_0049C404: cmp var_164, 00000000h
  loc_0049C40B: jge 0049C430h
  loc_0049C40D: push 00000028h
  loc_0049C40F: push 00419D9Ch
  loc_0049C414: mov ecx, var_160
  loc_0049C41A: push ecx
  loc_0049C41B: mov edx, var_164
  loc_0049C421: push edx
  loc_0049C422: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C428: mov var_218, eax
  loc_0049C42E: jmp 0049C43Ah
  loc_0049C430: mov var_218, 00000000h
  loc_0049C43A: mov eax, var_60
  loc_0049C43D: mov var_168, eax
  loc_0049C443: lea ecx, var_38
  loc_0049C446: push ecx
  loc_0049C447: mov edx, var_168
  loc_0049C44D: mov eax, [edx]
  loc_0049C44F: mov ecx, var_168
  loc_0049C455: push ecx
  loc_0049C456: call [eax+0000002Ch]
  loc_0049C459: fnclex
  loc_0049C45B: mov var_16C, eax
  loc_0049C461: cmp var_16C, 00000000h
  loc_0049C468: jge 0049C48Dh
  loc_0049C46A: push 0000002Ch
  loc_0049C46C: push 00419CDCh
  loc_0049C471: mov edx, var_168
  loc_0049C477: push edx
  loc_0049C478: mov eax, var_16C
  loc_0049C47E: push eax
  loc_0049C47F: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C485: mov var_21C, eax
  loc_0049C48B: jmp 0049C497h
  loc_0049C48D: mov var_21C, 00000000h
  loc_0049C497: lea ecx, var_64
  loc_0049C49A: push ecx
  loc_0049C49B: mov edx, var_1B8
  loc_0049C4A1: mov eax, [edx]
  loc_0049C4A3: mov ecx, var_1B8
  loc_0049C4A9: push ecx
  loc_0049C4AA: call [eax+00000054h]
  loc_0049C4AD: fnclex
  loc_0049C4AF: mov var_170, eax
  loc_0049C4B5: cmp var_170, 00000000h
  loc_0049C4BC: jge 0049C4E1h
  loc_0049C4BE: push 00000054h
  loc_0049C4C0: push 00419CCCh
  loc_0049C4C5: mov edx, var_1B8
  loc_0049C4CB: push edx
  loc_0049C4CC: mov eax, var_170
  loc_0049C4D2: push eax
  loc_0049C4D3: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C4D9: mov var_220, eax
  loc_0049C4DF: jmp 0049C4EBh
  loc_0049C4E1: mov var_220, 00000000h
  loc_0049C4EB: mov ecx, var_64
  loc_0049C4EE: mov var_174, ecx
  loc_0049C4F4: mov dx, var_2C
  loc_0049C4F8: mov var_10C, dx
  loc_0049C4FF: mov var_114, 00000002h
  loc_0049C509: lea eax, var_68
  loc_0049C50C: push eax
  loc_0049C50D: mov eax, 00000010h
  loc_0049C512: call 0040C690h ; __vbaChkstk
  loc_0049C517: mov ecx, esp
  loc_0049C519: mov edx, var_114
  loc_0049C51F: mov [ecx], edx
  loc_0049C521: mov eax, var_110
  loc_0049C527: mov [ecx+00000004h], eax
  loc_0049C52A: mov edx, var_10C
  loc_0049C530: mov [ecx+00000008h], edx
  loc_0049C533: mov eax, var_108
  loc_0049C539: mov [ecx+0000000Ch], eax
  loc_0049C53C: mov ecx, var_174
  loc_0049C542: mov edx, [ecx]
  loc_0049C544: mov eax, var_174
  loc_0049C54A: push eax
  loc_0049C54B: call [edx+00000028h]
  loc_0049C54E: fnclex
  loc_0049C550: mov var_178, eax
  loc_0049C556: cmp var_178, 00000000h
  loc_0049C55D: jge 0049C582h
  loc_0049C55F: push 00000028h
  loc_0049C561: push 00419D9Ch
  loc_0049C566: mov ecx, var_174
  loc_0049C56C: push ecx
  loc_0049C56D: mov edx, var_178
  loc_0049C573: push edx
  loc_0049C574: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C57A: mov var_224, eax
  loc_0049C580: jmp 0049C58Ch
  loc_0049C582: mov var_224, 00000000h
  loc_0049C58C: mov eax, var_68
  loc_0049C58F: mov var_17C, eax
  loc_0049C595: lea ecx, var_150
  loc_0049C59B: push ecx
  loc_0049C59C: mov edx, var_17C
  loc_0049C5A2: mov eax, [edx]
  loc_0049C5A4: mov ecx, var_17C
  loc_0049C5AA: push ecx
  loc_0049C5AB: call [eax+00000030h]
  loc_0049C5AE: fnclex
  loc_0049C5B0: mov var_180, eax
  loc_0049C5B6: cmp var_180, 00000000h
  loc_0049C5BD: jge 0049C5E2h
  loc_0049C5BF: push 00000030h
  loc_0049C5C1: push 00419CDCh
  loc_0049C5C6: mov edx, var_17C
  loc_0049C5CC: push edx
  loc_0049C5CD: mov eax, var_180
  loc_0049C5D3: push eax
  loc_0049C5D4: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C5DA: mov var_228, eax
  loc_0049C5E0: jmp 0049C5ECh
  loc_0049C5E2: mov var_228, 00000000h
  loc_0049C5EC: lea ecx, var_6C
  loc_0049C5EF: push ecx
  loc_0049C5F0: mov edx, var_1B8
  loc_0049C5F6: mov eax, [edx]
  loc_0049C5F8: mov ecx, var_1B8
  loc_0049C5FE: push ecx
  loc_0049C5FF: call [eax+00000054h]
  loc_0049C602: fnclex
  loc_0049C604: mov var_184, eax
  loc_0049C60A: cmp var_184, 00000000h
  loc_0049C611: jge 0049C636h
  loc_0049C613: push 00000054h
  loc_0049C615: push 00419CCCh
  loc_0049C61A: mov edx, var_1B8
  loc_0049C620: push edx
  loc_0049C621: mov eax, var_184
  loc_0049C627: push eax
  loc_0049C628: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C62E: mov var_22C, eax
  loc_0049C634: jmp 0049C640h
  loc_0049C636: mov var_22C, 00000000h
  loc_0049C640: mov ecx, var_6C
  loc_0049C643: mov var_188, ecx
  loc_0049C649: mov dx, var_2C
  loc_0049C64D: mov var_11C, dx
  loc_0049C654: mov var_124, 00000002h
  loc_0049C65E: lea eax, var_70
  loc_0049C661: push eax
  loc_0049C662: mov eax, 00000010h
  loc_0049C667: call 0040C690h ; __vbaChkstk
  loc_0049C66C: mov ecx, esp
  loc_0049C66E: mov edx, var_124
  loc_0049C674: mov [ecx], edx
  loc_0049C676: mov eax, var_120
  loc_0049C67C: mov [ecx+00000004h], eax
  loc_0049C67F: mov edx, var_11C
  loc_0049C685: mov [ecx+00000008h], edx
  loc_0049C688: mov eax, var_118
  loc_0049C68E: mov [ecx+0000000Ch], eax
  loc_0049C691: mov ecx, var_188
  loc_0049C697: mov edx, [ecx]
  loc_0049C699: mov eax, var_188
  loc_0049C69F: push eax
  loc_0049C6A0: call [edx+00000028h]
  loc_0049C6A3: fnclex
  loc_0049C6A5: mov var_18C, eax
  loc_0049C6AB: cmp var_18C, 00000000h
  loc_0049C6B2: jge 0049C6D7h
  loc_0049C6B4: push 00000028h
  loc_0049C6B6: push 00419D9Ch
  loc_0049C6BB: mov ecx, var_188
  loc_0049C6C1: push ecx
  loc_0049C6C2: mov edx, var_18C
  loc_0049C6C8: push edx
  loc_0049C6C9: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C6CF: mov var_230, eax
  loc_0049C6D5: jmp 0049C6E1h
  loc_0049C6D7: mov var_230, 00000000h
  loc_0049C6E1: mov eax, var_70
  loc_0049C6E4: mov var_190, eax
  loc_0049C6EA: lea ecx, var_154
  loc_0049C6F0: push ecx
  loc_0049C6F1: mov edx, var_190
  loc_0049C6F7: mov eax, [edx]
  loc_0049C6F9: mov ecx, var_190
  loc_0049C6FF: push ecx
  loc_0049C700: call [eax+00000028h]
  loc_0049C703: fnclex
  loc_0049C705: mov var_194, eax
  loc_0049C70B: cmp var_194, 00000000h
  loc_0049C712: jge 0049C737h
  loc_0049C714: push 00000028h
  loc_0049C716: push 00419CDCh
  loc_0049C71B: mov edx, var_190
  loc_0049C721: push edx
  loc_0049C722: mov eax, var_194
  loc_0049C728: push eax
  loc_0049C729: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C72F: mov var_234, eax
  loc_0049C735: jmp 0049C741h
  loc_0049C737: mov var_234, 00000000h
  loc_0049C741: lea ecx, var_74
  loc_0049C744: push ecx
  loc_0049C745: mov edx, var_1B8
  loc_0049C74B: mov eax, [edx]
  loc_0049C74D: mov ecx, var_1B8
  loc_0049C753: push ecx
  loc_0049C754: call [eax+00000054h]
  loc_0049C757: fnclex
  loc_0049C759: mov var_198, eax
  loc_0049C75F: cmp var_198, 00000000h
  loc_0049C766: jge 0049C78Bh
  loc_0049C768: push 00000054h
  loc_0049C76A: push 00419CCCh
  loc_0049C76F: mov edx, var_1B8
  loc_0049C775: push edx
  loc_0049C776: mov eax, var_198
  loc_0049C77C: push eax
  loc_0049C77D: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C783: mov var_238, eax
  loc_0049C789: jmp 0049C795h
  loc_0049C78B: mov var_238, 00000000h
  loc_0049C795: mov ecx, var_74
  loc_0049C798: mov var_19C, ecx
  loc_0049C79E: mov dx, var_2C
  loc_0049C7A2: mov var_12C, dx
  loc_0049C7A9: mov var_134, 00000002h
  loc_0049C7B3: lea eax, var_78
  loc_0049C7B6: push eax
  loc_0049C7B7: mov eax, 00000010h
  loc_0049C7BC: call 0040C690h ; __vbaChkstk
  loc_0049C7C1: mov ecx, esp
  loc_0049C7C3: mov edx, var_134
  loc_0049C7C9: mov [ecx], edx
  loc_0049C7CB: mov eax, var_130
  loc_0049C7D1: mov [ecx+00000004h], eax
  loc_0049C7D4: mov edx, var_12C
  loc_0049C7DA: mov [ecx+00000008h], edx
  loc_0049C7DD: mov eax, var_128
  loc_0049C7E3: mov [ecx+0000000Ch], eax
  loc_0049C7E6: mov ecx, var_19C
  loc_0049C7EC: mov edx, [ecx]
  loc_0049C7EE: mov eax, var_19C
  loc_0049C7F4: push eax
  loc_0049C7F5: call [edx+00000028h]
  loc_0049C7F8: fnclex
  loc_0049C7FA: mov var_1A0, eax
  loc_0049C800: cmp var_1A0, 00000000h
  loc_0049C807: jge 0049C82Ch
  loc_0049C809: push 00000028h
  loc_0049C80B: push 00419D9Ch
  loc_0049C810: mov ecx, var_19C
  loc_0049C816: push ecx
  loc_0049C817: mov edx, var_1A0
  loc_0049C81D: push edx
  loc_0049C81E: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C824: mov var_23C, eax
  loc_0049C82A: jmp 0049C836h
  loc_0049C82C: mov var_23C, 00000000h
  loc_0049C836: mov eax, var_78
  loc_0049C839: mov var_1A4, eax
  loc_0049C83F: lea ecx, var_158
  loc_0049C845: push ecx
  loc_0049C846: mov edx, var_1A4
  loc_0049C84C: mov eax, [edx]
  loc_0049C84E: mov ecx, var_1A4
  loc_0049C854: push ecx
  loc_0049C855: call [eax+00000024h]
  loc_0049C858: fnclex
  loc_0049C85A: mov var_1A8, eax
  loc_0049C860: cmp var_1A8, 00000000h
  loc_0049C867: jge 0049C88Ch
  loc_0049C869: push 00000024h
  loc_0049C86B: push 00419CDCh
  loc_0049C870: mov edx, var_1A4
  loc_0049C876: push edx
  loc_0049C877: mov eax, var_1A8
  loc_0049C87D: push eax
  loc_0049C87E: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C884: mov var_240, eax
  loc_0049C88A: jmp 0049C896h
  loc_0049C88C: mov var_240, 00000000h
  loc_0049C896: lea ecx, var_7C
  loc_0049C899: push ecx
  loc_0049C89A: mov edx, arg_8
  loc_0049C89D: mov eax, [edx+00000034h]
  loc_0049C8A0: mov ecx, arg_8
  loc_0049C8A3: mov edx, [ecx+00000034h]
  loc_0049C8A6: mov ecx, [edx]
  loc_0049C8A8: push eax
  loc_0049C8A9: call [ecx+00000054h]
  loc_0049C8AC: fnclex
  loc_0049C8AE: mov var_1AC, eax
  loc_0049C8B4: cmp var_1AC, 00000000h
  loc_0049C8BB: jge 0049C8E0h
  loc_0049C8BD: push 00000054h
  loc_0049C8BF: push 00419CCCh
  loc_0049C8C4: mov edx, arg_8
  loc_0049C8C7: mov eax, [edx+00000034h]
  loc_0049C8CA: push eax
  loc_0049C8CB: mov ecx, var_1AC
  loc_0049C8D1: push ecx
  loc_0049C8D2: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C8D8: mov var_244, eax
  loc_0049C8DE: jmp 0049C8EAh
  loc_0049C8E0: mov var_244, 00000000h
  loc_0049C8EA: mov edx, var_7C
  loc_0049C8ED: mov var_1B0, edx
  loc_0049C8F3: mov var_13C, 80020004h
  loc_0049C8FD: mov var_144, 0000000Ah
  loc_0049C907: mov eax, 00000010h
  loc_0049C90C: call 0040C690h ; __vbaChkstk
  loc_0049C911: mov eax, esp
  loc_0049C913: mov ecx, var_144
  loc_0049C919: mov [eax], ecx
  loc_0049C91B: mov edx, var_140
  loc_0049C921: mov [eax+00000004h], edx
  loc_0049C924: mov ecx, var_13C
  loc_0049C92A: mov [eax+00000008h], ecx
  loc_0049C92D: mov edx, var_138
  loc_0049C933: mov [eax+0000000Ch], edx
  loc_0049C936: mov eax, var_158
  loc_0049C93C: push eax
  loc_0049C93D: mov ecx, var_154
  loc_0049C943: push ecx
  loc_0049C944: mov edx, var_150
  loc_0049C94A: push edx
  loc_0049C94B: mov eax, var_38
  loc_0049C94E: push eax
  loc_0049C94F: mov ecx, var_1B0
  loc_0049C955: mov edx, [ecx]
  loc_0049C957: mov eax, var_1B0
  loc_0049C95D: push eax
  loc_0049C95E: call [edx+00000034h]
  loc_0049C961: fnclex
  loc_0049C963: mov var_1B4, eax
  loc_0049C969: cmp var_1B4, 00000000h
  loc_0049C970: jge 0049C995h
  loc_0049C972: push 00000034h
  loc_0049C974: push 0041D818h
  loc_0049C979: mov ecx, var_1B0
  loc_0049C97F: push ecx
  loc_0049C980: mov edx, var_1B4
  loc_0049C986: push edx
  loc_0049C987: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049C98D: mov var_248, eax
  loc_0049C993: jmp 0049C99Fh
  loc_0049C995: mov var_248, 00000000h
  loc_0049C99F: lea ecx, var_38
  loc_0049C9A2: call [004013A8h] ; __vbaFreeStr
  loc_0049C9A8: lea eax, var_7C
  loc_0049C9AB: push eax
  loc_0049C9AC: lea ecx, var_78
  loc_0049C9AF: push ecx
  loc_0049C9B0: lea edx, var_74
  loc_0049C9B3: push edx
  loc_0049C9B4: lea eax, var_70
  loc_0049C9B7: push eax
  loc_0049C9B8: lea ecx, var_6C
  loc_0049C9BB: push ecx
  loc_0049C9BC: lea edx, var_68
  loc_0049C9BF: push edx
  loc_0049C9C0: lea eax, var_64
  loc_0049C9C3: push eax
  loc_0049C9C4: lea ecx, var_60
  loc_0049C9C7: push ecx
  loc_0049C9C8: lea edx, var_5C
  loc_0049C9CB: push edx
  loc_0049C9CC: push 00000009h
  loc_0049C9CE: call [00401058h] ; __vbaFreeObjList
  loc_0049C9D4: add esp, 00000028h
  loc_0049C9D7: mov var_4, 00000029h
  loc_0049C9DE: jmp 0049C318h
  loc_0049C9E3: mov var_4, 0000002Bh
  loc_0049C9EA: lea eax, var_5C
  loc_0049C9ED: push eax
  loc_0049C9EE: mov ecx, arg_8
  loc_0049C9F1: mov edx, [ecx+00000034h]
  loc_0049C9F4: mov eax, arg_8
  loc_0049C9F7: mov ecx, [eax+00000034h]
  loc_0049C9FA: mov eax, [ecx]
  loc_0049C9FC: push edx
  loc_0049C9FD: call [eax+00000054h]
  loc_0049CA00: fnclex
  loc_0049CA02: mov var_15C, eax
  loc_0049CA08: cmp var_15C, 00000000h
  loc_0049CA0F: jge 0049CA34h
  loc_0049CA11: push 00000054h
  loc_0049CA13: push 00419CCCh
  loc_0049CA18: mov ecx, arg_8
  loc_0049CA1B: mov edx, [ecx+00000034h]
  loc_0049CA1E: push edx
  loc_0049CA1F: mov eax, var_15C
  loc_0049CA25: push eax
  loc_0049CA26: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049CA2C: mov var_24C, eax
  loc_0049CA32: jmp 0049CA3Eh
  loc_0049CA34: mov var_24C, 00000000h
  loc_0049CA3E: mov ecx, var_5C
  loc_0049CA41: mov var_160, ecx
  loc_0049CA47: mov var_FC, 80020004h
  loc_0049CA51: mov var_104, 0000000Ah
  loc_0049CA5B: mov eax, 00000010h
  loc_0049CA60: call 0040C690h ; __vbaChkstk
  loc_0049CA65: mov edx, esp
  loc_0049CA67: mov eax, var_104
  loc_0049CA6D: mov [edx], eax
  loc_0049CA6F: mov ecx, var_100
  loc_0049CA75: mov [edx+00000004h], ecx
  loc_0049CA78: mov eax, var_FC
  loc_0049CA7E: mov [edx+00000008h], eax
  loc_0049CA81: mov ecx, var_F8
  loc_0049CA87: mov [edx+0000000Ch], ecx
  loc_0049CA8A: push FFFFFFFFh
  loc_0049CA8C: push 00000000h
  loc_0049CA8E: push 0000000Bh
  loc_0049CA90: push 0041D1A8h ; "Fl_Inconsistente"
  loc_0049CA95: mov edx, var_160
  loc_0049CA9B: mov eax, [edx]
  loc_0049CA9D: mov ecx, var_160
  loc_0049CAA3: push ecx
  loc_0049CAA4: call [eax+00000034h]
  loc_0049CAA7: fnclex
  loc_0049CAA9: mov var_164, eax
  loc_0049CAAF: cmp var_164, 00000000h
  loc_0049CAB6: jge 0049CADBh
  loc_0049CAB8: push 00000034h
  loc_0049CABA: push 0041D818h
  loc_0049CABF: mov edx, var_160
  loc_0049CAC5: push edx
  loc_0049CAC6: mov eax, var_164
  loc_0049CACC: push eax
  loc_0049CACD: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049CAD3: mov var_250, eax
  loc_0049CAD9: jmp 0049CAE5h
  loc_0049CADB: mov var_250, 00000000h
  loc_0049CAE5: lea ecx, var_5C
  loc_0049CAE8: call [004013ACh] ; __vbaFreeObj
  loc_0049CAEE: mov var_4, 0000002Dh
  loc_0049CAF5: mov var_10C, 80020004h
  loc_0049CAFF: mov var_114, 0000000Ah
  loc_0049CB09: mov var_FC, 80020004h
  loc_0049CB13: mov var_104, 0000000Ah
  loc_0049CB1D: push FFFFFFFFh
  loc_0049CB1F: push 00000004h
  loc_0049CB21: push FFFFFFFFh
  loc_0049CB23: mov eax, 00000010h
  loc_0049CB28: call 0040C690h ; __vbaChkstk
  loc_0049CB2D: mov ecx, esp
  loc_0049CB2F: mov edx, var_114
  loc_0049CB35: mov [ecx], edx
  loc_0049CB37: mov eax, var_110
  loc_0049CB3D: mov [ecx+00000004h], eax
  loc_0049CB40: mov edx, var_10C
  loc_0049CB46: mov [ecx+00000008h], edx
  loc_0049CB49: mov eax, var_108
  loc_0049CB4F: mov [ecx+0000000Ch], eax
  loc_0049CB52: mov eax, 00000010h
  loc_0049CB57: call 0040C690h ; __vbaChkstk
  loc_0049CB5C: mov ecx, esp
  loc_0049CB5E: mov edx, var_104
  loc_0049CB64: mov [ecx], edx
  loc_0049CB66: mov eax, var_100
  loc_0049CB6C: mov [ecx+00000004h], eax
  loc_0049CB6F: mov edx, var_FC
  loc_0049CB75: mov [ecx+00000008h], edx
  loc_0049CB78: mov eax, var_F8
  loc_0049CB7E: mov [ecx+0000000Ch], eax
  loc_0049CB81: mov ecx, arg_8
  loc_0049CB84: mov edx, [ecx+00000034h]
  loc_0049CB87: mov eax, arg_8
  loc_0049CB8A: mov ecx, [eax+00000034h]
  loc_0049CB8D: mov eax, [ecx]
  loc_0049CB8F: push edx
  loc_0049CB90: call [eax+000000A0h]
  loc_0049CB96: fnclex
  loc_0049CB98: mov var_15C, eax
  loc_0049CB9E: cmp var_15C, 00000000h
  loc_0049CBA5: jge 0049CBCDh
  loc_0049CBA7: push 000000A0h
  loc_0049CBAC: push 00419CCCh
  loc_0049CBB1: mov ecx, arg_8
  loc_0049CBB4: mov edx, [ecx+00000034h]
  loc_0049CBB7: push edx
  loc_0049CBB8: mov eax, var_15C
  loc_0049CBBE: push eax
  loc_0049CBBF: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049CBC5: mov var_254, eax
  loc_0049CBCB: jmp 0049CBD7h
  loc_0049CBCD: mov var_254, 00000000h
  loc_0049CBD7: mov var_4, 0000002Fh
  loc_0049CBDE: lea ecx, var_148
  loc_0049CBE4: push ecx
  loc_0049CBE5: mov edx, var_1B8
  loc_0049CBEB: mov eax, [edx]
  loc_0049CBED: mov ecx, var_1B8
  loc_0049CBF3: push ecx
  loc_0049CBF4: call [eax+00000050h]
  loc_0049CBF7: fnclex
  loc_0049CBF9: mov var_15C, eax
  loc_0049CBFF: cmp var_15C, 00000000h
  loc_0049CC06: jge 0049CC2Bh
  loc_0049CC08: push 00000050h
  loc_0049CC0A: push 00419CCCh
  loc_0049CC0F: mov edx, var_1B8
  loc_0049CC15: push edx
  loc_0049CC16: mov eax, var_15C
  loc_0049CC1C: push eax
  loc_0049CC1D: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049CC23: mov var_258, eax
  loc_0049CC29: jmp 0049CC35h
  loc_0049CC2B: mov var_258, 00000000h
  loc_0049CC35: movsx ecx, var_148
  loc_0049CC3C: test ecx, ecx
  loc_0049CC3E: jnz 0049D88Eh
  loc_0049CC44: mov var_4, 00000031h
  loc_0049CC4B: mov var_10C, 80020004h
  loc_0049CC55: mov var_114, 0000000Ah
  loc_0049CC5F: mov var_FC, 80020004h
  loc_0049CC69: mov var_104, 0000000Ah
  loc_0049CC73: mov eax, 00000010h
  loc_0049CC78: call 0040C690h ; __vbaChkstk
  loc_0049CC7D: mov edx, esp
  loc_0049CC7F: mov eax, var_114
  loc_0049CC85: mov [edx], eax
  loc_0049CC87: mov ecx, var_110
  loc_0049CC8D: mov [edx+00000004h], ecx
  loc_0049CC90: mov eax, var_10C
  loc_0049CC96: mov [edx+00000008h], eax
  loc_0049CC99: mov ecx, var_108
  loc_0049CC9F: mov [edx+0000000Ch], ecx
  loc_0049CCA2: mov eax, 00000010h
  loc_0049CCA7: call 0040C690h ; __vbaChkstk
  loc_0049CCAC: mov edx, esp
  loc_0049CCAE: mov eax, var_104
  loc_0049CCB4: mov [edx], eax
  loc_0049CCB6: mov ecx, var_100
  loc_0049CCBC: mov [edx+00000004h], ecx
  loc_0049CCBF: mov eax, var_FC
  loc_0049CCC5: mov [edx+00000008h], eax
  loc_0049CCC8: mov ecx, var_F8
  loc_0049CCCE: mov [edx+0000000Ch], ecx
  loc_0049CCD1: mov edx, arg_8
  loc_0049CCD4: mov eax, [edx+00000034h]
  loc_0049CCD7: mov ecx, arg_8
  loc_0049CCDA: mov edx, [ecx+00000034h]
  loc_0049CCDD: mov ecx, [edx]
  loc_0049CCDF: push eax
  loc_0049CCE0: call [ecx+00000078h]
  loc_0049CCE3: fnclex
  loc_0049CCE5: mov var_15C, eax
  loc_0049CCEB: cmp var_15C, 00000000h
  loc_0049CCF2: jge 0049CD17h
  loc_0049CCF4: push 00000078h
  loc_0049CCF6: push 00419CCCh
  loc_0049CCFB: mov edx, arg_8
  loc_0049CCFE: mov eax, [edx+00000034h]
  loc_0049CD01: push eax
  loc_0049CD02: mov ecx, var_15C
  loc_0049CD08: push ecx
  loc_0049CD09: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049CD0F: mov var_25C, eax
  loc_0049CD15: jmp 0049CD21h
  loc_0049CD17: mov var_25C, 00000000h
  loc_0049CD21: mov var_4, 00000033h
  loc_0049CD28: lea edx, var_5C
  loc_0049CD2B: push edx
  loc_0049CD2C: mov eax, var_1B8
  loc_0049CD32: mov ecx, [eax]
  loc_0049CD34: mov edx, var_1B8
  loc_0049CD3A: push edx
  loc_0049CD3B: call [ecx+00000054h]
  loc_0049CD3E: fnclex
  loc_0049CD40: mov var_15C, eax
  loc_0049CD46: cmp var_15C, 00000000h
  loc_0049CD4D: jge 0049CD72h
  loc_0049CD4F: push 00000054h
  loc_0049CD51: push 00419CCCh
  loc_0049CD56: mov eax, var_1B8
  loc_0049CD5C: push eax
  loc_0049CD5D: mov ecx, var_15C
  loc_0049CD63: push ecx
  loc_0049CD64: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049CD6A: mov var_260, eax
  loc_0049CD70: jmp 0049CD7Ch
  loc_0049CD72: mov var_260, 00000000h
  loc_0049CD7C: mov edx, var_5C
  loc_0049CD7F: mov var_160, edx
  loc_0049CD85: lea eax, var_150
  loc_0049CD8B: push eax
  loc_0049CD8C: mov ecx, var_160
  loc_0049CD92: mov edx, [ecx]
  loc_0049CD94: mov eax, var_160
  loc_0049CD9A: push eax
  loc_0049CD9B: call [edx+0000001Ch]
  loc_0049CD9E: fnclex
  loc_0049CDA0: mov var_164, eax
  loc_0049CDA6: cmp var_164, 00000000h
  loc_0049CDAD: jge 0049CDD2h
  loc_0049CDAF: push 0000001Ch
  loc_0049CDB1: push 0041D808h
  loc_0049CDB6: mov ecx, var_160
  loc_0049CDBC: push ecx
  loc_0049CDBD: mov edx, var_164
  loc_0049CDC3: push edx
  loc_0049CDC4: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049CDCA: mov var_264, eax
  loc_0049CDD0: jmp 0049CDDCh
  loc_0049CDD2: mov var_264, 00000000h
  loc_0049CDDC: mov ecx, var_150
  loc_0049CDE2: sub ecx, 00000001h
  loc_0049CDE5: jo 0049E08Bh
  loc_0049CDEB: call [004011A8h] ; __vbaI2I4
  loc_0049CDF1: mov var_1C8, ax
  loc_0049CDF8: mov var_1C4, 0001h
  loc_0049CE01: mov var_2C, 0000h
  loc_0049CE07: lea ecx, var_5C
  loc_0049CE0A: call [004013ACh] ; __vbaFreeObj
  loc_0049CE10: jmp 0049CE27h
  loc_0049CE12: mov ax, var_2C
  loc_0049CE16: add ax, var_1C4
  loc_0049CE1D: jo 0049E08Bh
  loc_0049CE23: mov var_2C, ax
  loc_0049CE27: mov cx, var_2C
  loc_0049CE2B: cmp cx, var_1C8
  loc_0049CE32: jg 0049D141h
  loc_0049CE38: mov var_4, 00000035h
  loc_0049CE3F: lea edx, var_64
  loc_0049CE42: push edx
  loc_0049CE43: mov eax, arg_8
  loc_0049CE46: mov ecx, [eax+00000034h]
  loc_0049CE49: mov edx, arg_8
  loc_0049CE4C: mov eax, [edx+00000034h]
  loc_0049CE4F: mov edx, [eax]
  loc_0049CE51: push ecx
  loc_0049CE52: call [edx+00000054h]
  loc_0049CE55: fnclex
  loc_0049CE57: mov var_170, eax
  loc_0049CE5D: cmp var_170, 00000000h
  loc_0049CE64: jge 0049CE89h
  loc_0049CE66: push 00000054h
  loc_0049CE68: push 00419CCCh
  loc_0049CE6D: mov eax, arg_8
  loc_0049CE70: mov ecx, [eax+00000034h]
  loc_0049CE73: push ecx
  loc_0049CE74: mov edx, var_170
  loc_0049CE7A: push edx
  loc_0049CE7B: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049CE81: mov var_268, eax
  loc_0049CE87: jmp 0049CE93h
  loc_0049CE89: mov var_268, 00000000h
  loc_0049CE93: mov eax, var_64
  loc_0049CE96: mov var_174, eax
  loc_0049CE9C: mov cx, var_2C
  loc_0049CEA0: mov var_10C, cx
  loc_0049CEA7: mov var_114, 00000002h
  loc_0049CEB1: lea edx, var_68
  loc_0049CEB4: push edx
  loc_0049CEB5: mov eax, 00000010h
  loc_0049CEBA: call 0040C690h ; __vbaChkstk
  loc_0049CEBF: mov eax, esp
  loc_0049CEC1: mov ecx, var_114
  loc_0049CEC7: mov [eax], ecx
  loc_0049CEC9: mov edx, var_110
  loc_0049CECF: mov [eax+00000004h], edx
  loc_0049CED2: mov ecx, var_10C
  loc_0049CED8: mov [eax+00000008h], ecx
  loc_0049CEDB: mov edx, var_108
  loc_0049CEE1: mov [eax+0000000Ch], edx
  loc_0049CEE4: mov eax, var_174
  loc_0049CEEA: mov ecx, [eax]
  loc_0049CEEC: mov edx, var_174
  loc_0049CEF2: push edx
  loc_0049CEF3: call [ecx+00000028h]
  loc_0049CEF6: fnclex
  loc_0049CEF8: mov var_178, eax
  loc_0049CEFE: cmp var_178, 00000000h
  loc_0049CF05: jge 0049CF2Ah
  loc_0049CF07: push 00000028h
  loc_0049CF09: push 00419D9Ch
  loc_0049CF0E: mov eax, var_174
  loc_0049CF14: push eax
  loc_0049CF15: mov ecx, var_178
  loc_0049CF1B: push ecx
  loc_0049CF1C: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049CF22: mov var_26C, eax
  loc_0049CF28: jmp 0049CF34h
  loc_0049CF2A: mov var_26C, 00000000h
  loc_0049CF34: mov edx, var_68
  loc_0049CF37: mov var_17C, edx
  loc_0049CF3D: lea eax, var_5C
  loc_0049CF40: push eax
  loc_0049CF41: mov ecx, var_1B8
  loc_0049CF47: mov edx, [ecx]
  loc_0049CF49: mov eax, var_1B8
  loc_0049CF4F: push eax
  loc_0049CF50: call [edx+00000054h]
  loc_0049CF53: fnclex
  loc_0049CF55: mov var_15C, eax
  loc_0049CF5B: cmp var_15C, 00000000h
  loc_0049CF62: jge 0049CF87h
  loc_0049CF64: push 00000054h
  loc_0049CF66: push 00419CCCh
  loc_0049CF6B: mov ecx, var_1B8
  loc_0049CF71: push ecx
  loc_0049CF72: mov edx, var_15C
  loc_0049CF78: push edx
  loc_0049CF79: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049CF7F: mov var_270, eax
  loc_0049CF85: jmp 0049CF91h
  loc_0049CF87: mov var_270, 00000000h
  loc_0049CF91: mov eax, var_5C
  loc_0049CF94: mov var_160, eax
  loc_0049CF9A: mov cx, var_2C
  loc_0049CF9E: mov var_FC, cx
  loc_0049CFA5: mov var_104, 00000002h
  loc_0049CFAF: lea edx, var_60
  loc_0049CFB2: push edx
  loc_0049CFB3: mov eax, 00000010h
  loc_0049CFB8: call 0040C690h ; __vbaChkstk
  loc_0049CFBD: mov eax, esp
  loc_0049CFBF: mov ecx, var_104
  loc_0049CFC5: mov [eax], ecx
  loc_0049CFC7: mov edx, var_100
  loc_0049CFCD: mov [eax+00000004h], edx
  loc_0049CFD0: mov ecx, var_FC
  loc_0049CFD6: mov [eax+00000008h], ecx
  loc_0049CFD9: mov edx, var_F8
  loc_0049CFDF: mov [eax+0000000Ch], edx
  loc_0049CFE2: mov eax, var_160
  loc_0049CFE8: mov ecx, [eax]
  loc_0049CFEA: mov edx, var_160
  loc_0049CFF0: push edx
  loc_0049CFF1: call [ecx+00000028h]
  loc_0049CFF4: fnclex
  loc_0049CFF6: mov var_164, eax
  loc_0049CFFC: cmp var_164, 00000000h
  loc_0049D003: jge 0049D028h
  loc_0049D005: push 00000028h
  loc_0049D007: push 00419D9Ch
  loc_0049D00C: mov eax, var_160
  loc_0049D012: push eax
  loc_0049D013: mov ecx, var_164
  loc_0049D019: push ecx
  loc_0049D01A: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D020: mov var_274, eax
  loc_0049D026: jmp 0049D032h
  loc_0049D028: mov var_274, 00000000h
  loc_0049D032: mov edx, var_60
  loc_0049D035: mov var_168, edx
  loc_0049D03B: lea eax, var_8C
  loc_0049D041: push eax
  loc_0049D042: mov ecx, var_168
  loc_0049D048: mov edx, [ecx]
  loc_0049D04A: mov eax, var_168
  loc_0049D050: push eax
  loc_0049D051: call [edx+00000034h]
  loc_0049D054: fnclex
  loc_0049D056: mov var_16C, eax
  loc_0049D05C: cmp var_16C, 00000000h
  loc_0049D063: jge 0049D088h
  loc_0049D065: push 00000034h
  loc_0049D067: push 00419CDCh
  loc_0049D06C: mov ecx, var_168
  loc_0049D072: push ecx
  loc_0049D073: mov edx, var_16C
  loc_0049D079: push edx
  loc_0049D07A: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D080: mov var_278, eax
  loc_0049D086: jmp 0049D092h
  loc_0049D088: mov var_278, 00000000h
  loc_0049D092: mov eax, 00000010h
  loc_0049D097: call 0040C690h ; __vbaChkstk
  loc_0049D09C: mov eax, esp
  loc_0049D09E: mov ecx, var_8C
  loc_0049D0A4: mov [eax], ecx
  loc_0049D0A6: mov edx, var_88
  loc_0049D0AC: mov [eax+00000004h], edx
  loc_0049D0AF: mov ecx, var_84
  loc_0049D0B5: mov [eax+00000008h], ecx
  loc_0049D0B8: mov edx, var_80
  loc_0049D0BB: mov [eax+0000000Ch], edx
  loc_0049D0BE: mov eax, var_17C
  loc_0049D0C4: mov ecx, [eax]
  loc_0049D0C6: mov edx, var_17C
  loc_0049D0CC: push edx
  loc_0049D0CD: call [ecx+00000038h]
  loc_0049D0D0: fnclex
  loc_0049D0D2: mov var_180, eax
  loc_0049D0D8: cmp var_180, 00000000h
  loc_0049D0DF: jge 0049D104h
  loc_0049D0E1: push 00000038h
  loc_0049D0E3: push 00419CDCh
  loc_0049D0E8: mov eax, var_17C
  loc_0049D0EE: push eax
  loc_0049D0EF: mov ecx, var_180
  loc_0049D0F5: push ecx
  loc_0049D0F6: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D0FC: mov var_27C, eax
  loc_0049D102: jmp 0049D10Eh
  loc_0049D104: mov var_27C, 00000000h
  loc_0049D10E: lea edx, var_68
  loc_0049D111: push edx
  loc_0049D112: lea eax, var_64
  loc_0049D115: push eax
  loc_0049D116: lea ecx, var_60
  loc_0049D119: push ecx
  loc_0049D11A: lea edx, var_5C
  loc_0049D11D: push edx
  loc_0049D11E: push 00000004h
  loc_0049D120: call [00401058h] ; __vbaFreeObjList
  loc_0049D126: add esp, 00000014h
  loc_0049D129: lea ecx, var_8C
  loc_0049D12F: call [00401034h] ; __vbaFreeVar
  loc_0049D135: mov var_4, 00000037h
  loc_0049D13C: jmp 0049CE12h
  loc_0049D141: mov var_4, 00000039h
  loc_0049D148: push 0041D190h ; "00:00:00"
  loc_0049D14D: call [00401238h] ; __vbaDateStr
  loc_0049D153: fcomp real8 ptr var_34
  loc_0049D156: fnstsw ax
  loc_0049D158: test ah, 40h
  loc_0049D15B: jnz 0049D4CFh
  loc_0049D161: mov var_4, 0000003Ch
  loc_0049D168: lea eax, var_5C
  loc_0049D16B: push eax
  loc_0049D16C: mov ecx, var_1B8
  loc_0049D172: mov edx, [ecx]
  loc_0049D174: mov eax, var_1B8
  loc_0049D17A: push eax
  loc_0049D17B: call [edx+00000054h]
  loc_0049D17E: fnclex
  loc_0049D180: mov var_15C, eax
  loc_0049D186: cmp var_15C, 00000000h
  loc_0049D18D: jge 0049D1B2h
  loc_0049D18F: push 00000054h
  loc_0049D191: push 00419CCCh
  loc_0049D196: mov ecx, var_1B8
  loc_0049D19C: push ecx
  loc_0049D19D: mov edx, var_15C
  loc_0049D1A3: push edx
  loc_0049D1A4: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D1AA: mov var_280, eax
  loc_0049D1B0: jmp 0049D1BCh
  loc_0049D1B2: mov var_280, 00000000h
  loc_0049D1BC: mov eax, var_5C
  loc_0049D1BF: mov var_160, eax
  loc_0049D1C5: mov var_FC, 0041D0ECh ; "data"
  loc_0049D1CF: mov var_104, 00000008h
  loc_0049D1D9: lea ecx, var_60
  loc_0049D1DC: push ecx
  loc_0049D1DD: mov eax, 00000010h
  loc_0049D1E2: call 0040C690h ; __vbaChkstk
  loc_0049D1E7: mov edx, esp
  loc_0049D1E9: mov eax, var_104
  loc_0049D1EF: mov [edx], eax
  loc_0049D1F1: mov ecx, var_100
  loc_0049D1F7: mov [edx+00000004h], ecx
  loc_0049D1FA: mov eax, var_FC
  loc_0049D200: mov [edx+00000008h], eax
  loc_0049D203: mov ecx, var_F8
  loc_0049D209: mov [edx+0000000Ch], ecx
  loc_0049D20C: mov edx, var_160
  loc_0049D212: mov eax, [edx]
  loc_0049D214: mov ecx, var_160
  loc_0049D21A: push ecx
  loc_0049D21B: call [eax+00000028h]
  loc_0049D21E: fnclex
  loc_0049D220: mov var_164, eax
  loc_0049D226: cmp var_164, 00000000h
  loc_0049D22D: jge 0049D252h
  loc_0049D22F: push 00000028h
  loc_0049D231: push 00419D9Ch
  loc_0049D236: mov edx, var_160
  loc_0049D23C: push edx
  loc_0049D23D: mov eax, var_164
  loc_0049D243: push eax
  loc_0049D244: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D24A: mov var_284, eax
  loc_0049D250: jmp 0049D25Ch
  loc_0049D252: mov var_284, 00000000h
  loc_0049D25C: mov ecx, var_60
  loc_0049D25F: mov var_1E4, ecx
  loc_0049D265: mov var_60, 00000000h
  loc_0049D26C: mov edx, var_1E4
  loc_0049D272: mov var_84, edx
  loc_0049D278: mov var_8C, 00000009h
  loc_0049D282: lea eax, var_34
  loc_0049D285: mov var_10C, eax
  loc_0049D28B: mov var_114, 00004007h
  loc_0049D295: push 00000001h
  loc_0049D297: push 00000001h
  loc_0049D299: lea ecx, var_8C
  loc_0049D29F: push ecx
  loc_0049D2A0: lea edx, var_114
  loc_0049D2A6: push edx
  loc_0049D2A7: push 0041893Ch ; "s"
  loc_0049D2AC: lea eax, var_9C
  loc_0049D2B2: push eax
  loc_0049D2B3: call [004010A4h] ; rtcDateDiff
  loc_0049D2B9: lea ecx, var_9C
  loc_0049D2BF: push ecx
  loc_0049D2C0: call [004012E8h] ; __vbaI4Var
  loc_0049D2C6: mov var_24, eax
  loc_0049D2C9: lea ecx, var_5C
  loc_0049D2CC: call [004013ACh] ; __vbaFreeObj
  loc_0049D2D2: lea edx, var_9C
  loc_0049D2D8: push edx
  loc_0049D2D9: lea eax, var_8C
  loc_0049D2DF: push eax
  loc_0049D2E0: push 00000002h
  loc_0049D2E2: call [0040104Ch] ; __vbaFreeVarList
  loc_0049D2E8: add esp, 0000000Ch
  loc_0049D2EB: mov var_4, 0000003Eh
  loc_0049D2F2: cmp var_24, 000001A4h
  loc_0049D2F9: jge 0049D3E7h
  loc_0049D2FF: mov var_4, 00000040h
  loc_0049D306: mov var_10C, FFFFFFFFh
  loc_0049D310: mov var_114, 00000002h
  loc_0049D31A: mov var_FC, 0041D1A8h ; "Fl_Inconsistente"
  loc_0049D324: mov var_104, 00000008h
  loc_0049D32E: mov eax, 00000010h
  loc_0049D333: call 0040C690h ; __vbaChkstk
  loc_0049D338: mov ecx, esp
  loc_0049D33A: mov edx, var_114
  loc_0049D340: mov [ecx], edx
  loc_0049D342: mov eax, var_110
  loc_0049D348: mov [ecx+00000004h], eax
  loc_0049D34B: mov edx, var_10C
  loc_0049D351: mov [ecx+00000008h], edx
  loc_0049D354: mov eax, var_108
  loc_0049D35A: mov [ecx+0000000Ch], eax
  loc_0049D35D: mov eax, 00000010h
  loc_0049D362: call 0040C690h ; __vbaChkstk
  loc_0049D367: mov ecx, esp
  loc_0049D369: mov edx, var_104
  loc_0049D36F: mov [ecx], edx
  loc_0049D371: mov eax, var_100
  loc_0049D377: mov [ecx+00000004h], eax
  loc_0049D37A: mov edx, var_FC
  loc_0049D380: mov [ecx+00000008h], edx
  loc_0049D383: mov eax, var_F8
  loc_0049D389: mov [ecx+0000000Ch], eax
  loc_0049D38C: mov ecx, arg_8
  loc_0049D38F: mov edx, [ecx+00000034h]
  loc_0049D392: mov eax, arg_8
  loc_0049D395: mov ecx, [eax+00000034h]
  loc_0049D398: mov eax, [ecx]
  loc_0049D39A: push edx
  loc_0049D39B: call [eax+00000100h]
  loc_0049D3A1: fnclex
  loc_0049D3A3: mov var_15C, eax
  loc_0049D3A9: cmp var_15C, 00000000h
  loc_0049D3B0: jge 0049D3D8h
  loc_0049D3B2: push 00000100h
  loc_0049D3B7: push 00419CCCh
  loc_0049D3BC: mov ecx, arg_8
  loc_0049D3BF: mov edx, [ecx+00000034h]
  loc_0049D3C2: push edx
  loc_0049D3C3: mov eax, var_15C
  loc_0049D3C9: push eax
  loc_0049D3CA: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D3D0: mov var_288, eax
  loc_0049D3D6: jmp 0049D3E2h
  loc_0049D3D8: mov var_288, 00000000h
  loc_0049D3E2: jmp 0049D4CAh
  loc_0049D3E7: mov var_4, 00000044h
  loc_0049D3EE: mov var_10C, 00000000h
  loc_0049D3F8: mov var_114, 00000002h
  loc_0049D402: mov var_FC, 0041D1A8h ; "Fl_Inconsistente"
  loc_0049D40C: mov var_104, 00000008h
  loc_0049D416: mov eax, 00000010h
  loc_0049D41B: call 0040C690h ; __vbaChkstk
  loc_0049D420: mov ecx, esp
  loc_0049D422: mov edx, var_114
  loc_0049D428: mov [ecx], edx
  loc_0049D42A: mov eax, var_110
  loc_0049D430: mov [ecx+00000004h], eax
  loc_0049D433: mov edx, var_10C
  loc_0049D439: mov [ecx+00000008h], edx
  loc_0049D43C: mov eax, var_108
  loc_0049D442: mov [ecx+0000000Ch], eax
  loc_0049D445: mov eax, 00000010h
  loc_0049D44A: call 0040C690h ; __vbaChkstk
  loc_0049D44F: mov ecx, esp
  loc_0049D451: mov edx, var_104
  loc_0049D457: mov [ecx], edx
  loc_0049D459: mov eax, var_100
  loc_0049D45F: mov [ecx+00000004h], eax
  loc_0049D462: mov edx, var_FC
  loc_0049D468: mov [ecx+00000008h], edx
  loc_0049D46B: mov eax, var_F8
  loc_0049D471: mov [ecx+0000000Ch], eax
  loc_0049D474: mov ecx, arg_8
  loc_0049D477: mov edx, [ecx+00000034h]
  loc_0049D47A: mov eax, arg_8
  loc_0049D47D: mov ecx, [eax+00000034h]
  loc_0049D480: mov eax, [ecx]
  loc_0049D482: push edx
  loc_0049D483: call [eax+00000100h]
  loc_0049D489: fnclex
  loc_0049D48B: mov var_15C, eax
  loc_0049D491: cmp var_15C, 00000000h
  loc_0049D498: jge 0049D4C0h
  loc_0049D49A: push 00000100h
  loc_0049D49F: push 00419CCCh
  loc_0049D4A4: mov ecx, arg_8
  loc_0049D4A7: mov edx, [ecx+00000034h]
  loc_0049D4AA: push edx
  loc_0049D4AB: mov eax, var_15C
  loc_0049D4B1: push eax
  loc_0049D4B2: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D4B8: mov var_28C, eax
  loc_0049D4BE: jmp 0049D4CAh
  loc_0049D4C0: mov var_28C, 00000000h
  loc_0049D4CA: jmp 0049D5B2h
  loc_0049D4CF: mov var_4, 0000004Ah
  loc_0049D4D6: mov var_10C, 00000000h
  loc_0049D4E0: mov var_114, 00000002h
  loc_0049D4EA: mov var_FC, 0041D1A8h ; "Fl_Inconsistente"
  loc_0049D4F4: mov var_104, 00000008h
  loc_0049D4FE: mov eax, 00000010h
  loc_0049D503: call 0040C690h ; __vbaChkstk
  loc_0049D508: mov ecx, esp
  loc_0049D50A: mov edx, var_114
  loc_0049D510: mov [ecx], edx
  loc_0049D512: mov eax, var_110
  loc_0049D518: mov [ecx+00000004h], eax
  loc_0049D51B: mov edx, var_10C
  loc_0049D521: mov [ecx+00000008h], edx
  loc_0049D524: mov eax, var_108
  loc_0049D52A: mov [ecx+0000000Ch], eax
  loc_0049D52D: mov eax, 00000010h
  loc_0049D532: call 0040C690h ; __vbaChkstk
  loc_0049D537: mov ecx, esp
  loc_0049D539: mov edx, var_104
  loc_0049D53F: mov [ecx], edx
  loc_0049D541: mov eax, var_100
  loc_0049D547: mov [ecx+00000004h], eax
  loc_0049D54A: mov edx, var_FC
  loc_0049D550: mov [ecx+00000008h], edx
  loc_0049D553: mov eax, var_F8
  loc_0049D559: mov [ecx+0000000Ch], eax
  loc_0049D55C: mov ecx, arg_8
  loc_0049D55F: mov edx, [ecx+00000034h]
  loc_0049D562: mov eax, arg_8
  loc_0049D565: mov ecx, [eax+00000034h]
  loc_0049D568: mov eax, [ecx]
  loc_0049D56A: push edx
  loc_0049D56B: call [eax+00000100h]
  loc_0049D571: fnclex
  loc_0049D573: mov var_15C, eax
  loc_0049D579: cmp var_15C, 00000000h
  loc_0049D580: jge 0049D5A8h
  loc_0049D582: push 00000100h
  loc_0049D587: push 00419CCCh
  loc_0049D58C: mov ecx, arg_8
  loc_0049D58F: mov edx, [ecx+00000034h]
  loc_0049D592: push edx
  loc_0049D593: mov eax, var_15C
  loc_0049D599: push eax
  loc_0049D59A: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D5A0: mov var_290, eax
  loc_0049D5A6: jmp 0049D5B2h
  loc_0049D5A8: mov var_290, 00000000h
  loc_0049D5B2: mov var_4, 0000004Eh
  loc_0049D5B9: mov var_10C, 80020004h
  loc_0049D5C3: mov var_114, 0000000Ah
  loc_0049D5CD: mov var_FC, 80020004h
  loc_0049D5D7: mov var_104, 0000000Ah
  loc_0049D5E1: mov eax, 00000010h
  loc_0049D5E6: call 0040C690h ; __vbaChkstk
  loc_0049D5EB: mov ecx, esp
  loc_0049D5ED: mov edx, var_114
  loc_0049D5F3: mov [ecx], edx
  loc_0049D5F5: mov eax, var_110
  loc_0049D5FB: mov [ecx+00000004h], eax
  loc_0049D5FE: mov edx, var_10C
  loc_0049D604: mov [ecx+00000008h], edx
  loc_0049D607: mov eax, var_108
  loc_0049D60D: mov [ecx+0000000Ch], eax
  loc_0049D610: mov eax, 00000010h
  loc_0049D615: call 0040C690h ; __vbaChkstk
  loc_0049D61A: mov ecx, esp
  loc_0049D61C: mov edx, var_104
  loc_0049D622: mov [ecx], edx
  loc_0049D624: mov eax, var_100
  loc_0049D62A: mov [ecx+00000004h], eax
  loc_0049D62D: mov edx, var_FC
  loc_0049D633: mov [ecx+00000008h], edx
  loc_0049D636: mov eax, var_F8
  loc_0049D63C: mov [ecx+0000000Ch], eax
  loc_0049D63F: mov ecx, arg_8
  loc_0049D642: mov edx, [ecx+00000034h]
  loc_0049D645: mov eax, arg_8
  loc_0049D648: mov ecx, [eax+00000034h]
  loc_0049D64B: mov eax, [ecx]
  loc_0049D64D: push edx
  loc_0049D64E: call [eax+000000ACh]
  loc_0049D654: fnclex
  loc_0049D656: mov var_15C, eax
  loc_0049D65C: cmp var_15C, 00000000h
  loc_0049D663: jge 0049D68Bh
  loc_0049D665: push 000000ACh
  loc_0049D66A: push 00419CCCh
  loc_0049D66F: mov ecx, arg_8
  loc_0049D672: mov edx, [ecx+00000034h]
  loc_0049D675: push edx
  loc_0049D676: mov eax, var_15C
  loc_0049D67C: push eax
  loc_0049D67D: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D683: mov var_294, eax
  loc_0049D689: jmp 0049D695h
  loc_0049D68B: mov var_294, 00000000h
  loc_0049D695: mov var_4, 00000050h
  loc_0049D69C: lea ecx, var_5C
  loc_0049D69F: push ecx
  loc_0049D6A0: mov edx, var_1B8
  loc_0049D6A6: mov eax, [edx]
  loc_0049D6A8: mov ecx, var_1B8
  loc_0049D6AE: push ecx
  loc_0049D6AF: call [eax+00000054h]
  loc_0049D6B2: fnclex
  loc_0049D6B4: mov var_15C, eax
  loc_0049D6BA: cmp var_15C, 00000000h
  loc_0049D6C1: jge 0049D6E6h
  loc_0049D6C3: push 00000054h
  loc_0049D6C5: push 00419CCCh
  loc_0049D6CA: mov edx, var_1B8
  loc_0049D6D0: push edx
  loc_0049D6D1: mov eax, var_15C
  loc_0049D6D7: push eax
  loc_0049D6D8: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D6DE: mov var_298, eax
  loc_0049D6E4: jmp 0049D6F0h
  loc_0049D6E6: mov var_298, 00000000h
  loc_0049D6F0: mov ecx, var_5C
  loc_0049D6F3: mov var_160, ecx
  loc_0049D6F9: mov var_FC, 0041D0ECh ; "data"
  loc_0049D703: mov var_104, 00000008h
  loc_0049D70D: lea edx, var_60
  loc_0049D710: push edx
  loc_0049D711: mov eax, 00000010h
  loc_0049D716: call 0040C690h ; __vbaChkstk
  loc_0049D71B: mov eax, esp
  loc_0049D71D: mov ecx, var_104
  loc_0049D723: mov [eax], ecx
  loc_0049D725: mov edx, var_100
  loc_0049D72B: mov [eax+00000004h], edx
  loc_0049D72E: mov ecx, var_FC
  loc_0049D734: mov [eax+00000008h], ecx
  loc_0049D737: mov edx, var_F8
  loc_0049D73D: mov [eax+0000000Ch], edx
  loc_0049D740: mov eax, var_160
  loc_0049D746: mov ecx, [eax]
  loc_0049D748: mov edx, var_160
  loc_0049D74E: push edx
  loc_0049D74F: call [ecx+00000028h]
  loc_0049D752: fnclex
  loc_0049D754: mov var_164, eax
  loc_0049D75A: cmp var_164, 00000000h
  loc_0049D761: jge 0049D786h
  loc_0049D763: push 00000028h
  loc_0049D765: push 00419D9Ch
  loc_0049D76A: mov eax, var_160
  loc_0049D770: push eax
  loc_0049D771: mov ecx, var_164
  loc_0049D777: push ecx
  loc_0049D778: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D77E: mov var_29C, eax
  loc_0049D784: jmp 0049D790h
  loc_0049D786: mov var_29C, 00000000h
  loc_0049D790: mov edx, var_60
  loc_0049D793: mov var_168, edx
  loc_0049D799: lea eax, var_8C
  loc_0049D79F: push eax
  loc_0049D7A0: mov ecx, var_168
  loc_0049D7A6: mov edx, [ecx]
  loc_0049D7A8: mov eax, var_168
  loc_0049D7AE: push eax
  loc_0049D7AF: call [edx+00000034h]
  loc_0049D7B2: fnclex
  loc_0049D7B4: mov var_16C, eax
  loc_0049D7BA: cmp var_16C, 00000000h
  loc_0049D7C1: jge 0049D7E6h
  loc_0049D7C3: push 00000034h
  loc_0049D7C5: push 00419CDCh
  loc_0049D7CA: mov ecx, var_168
  loc_0049D7D0: push ecx
  loc_0049D7D1: mov edx, var_16C
  loc_0049D7D7: push edx
  loc_0049D7D8: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D7DE: mov var_2A0, eax
  loc_0049D7E4: jmp 0049D7F0h
  loc_0049D7E6: mov var_2A0, 00000000h
  loc_0049D7F0: lea eax, var_8C
  loc_0049D7F6: push eax
  loc_0049D7F7: call [00401278h] ; __vbaDateVar
  loc_0049D7FD: fstp real8 ptr var_34
  loc_0049D800: lea ecx, var_60
  loc_0049D803: push ecx
  loc_0049D804: lea edx, var_5C
  loc_0049D807: push edx
  loc_0049D808: push 00000002h
  loc_0049D80A: call [00401058h] ; __vbaFreeObjList
  loc_0049D810: add esp, 0000000Ch
  loc_0049D813: lea ecx, var_8C
  loc_0049D819: call [00401034h] ; __vbaFreeVar
  loc_0049D81F: mov var_4, 00000052h
  loc_0049D826: call [00401110h] ; rtcDoEvents
  loc_0049D82C: mov var_4, 00000054h
  loc_0049D833: mov eax, var_1B8
  loc_0049D839: mov ecx, [eax]
  loc_0049D83B: mov edx, var_1B8
  loc_0049D841: push edx
  loc_0049D842: call [ecx+00000090h]
  loc_0049D848: fnclex
  loc_0049D84A: mov var_15C, eax
  loc_0049D850: cmp var_15C, 00000000h
  loc_0049D857: jge 0049D87Fh
  loc_0049D859: push 00000090h
  loc_0049D85E: push 00419CCCh
  loc_0049D863: mov eax, var_1B8
  loc_0049D869: push eax
  loc_0049D86A: mov ecx, var_15C
  loc_0049D870: push ecx
  loc_0049D871: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D877: mov var_2A4, eax
  loc_0049D87D: jmp 0049D889h
  loc_0049D87F: mov var_2A4, 00000000h
  loc_0049D889: jmp 0049CBD7h
  loc_0049D88E: mov var_4, 00000058h
  loc_0049D895: lea edx, var_148
  loc_0049D89B: push edx
  loc_0049D89C: mov eax, arg_8
  loc_0049D89F: mov ecx, [eax+00000034h]
  loc_0049D8A2: mov edx, arg_8
  loc_0049D8A5: mov eax, [edx+00000034h]
  loc_0049D8A8: mov edx, [eax]
  loc_0049D8AA: push ecx
  loc_0049D8AB: call [edx+00000034h]
  loc_0049D8AE: fnclex
  loc_0049D8B0: mov var_15C, eax
  loc_0049D8B6: cmp var_15C, 00000000h
  loc_0049D8BD: jge 0049D8E2h
  loc_0049D8BF: push 00000034h
  loc_0049D8C1: push 00419CCCh
  loc_0049D8C6: mov eax, arg_8
  loc_0049D8C9: mov ecx, [eax+00000034h]
  loc_0049D8CC: push ecx
  loc_0049D8CD: mov edx, var_15C
  loc_0049D8D3: push edx
  loc_0049D8D4: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D8DA: mov var_2A8, eax
  loc_0049D8E0: jmp 0049D8ECh
  loc_0049D8E2: mov var_2A8, 00000000h
  loc_0049D8EC: lea eax, var_14C
  loc_0049D8F2: push eax
  loc_0049D8F3: mov ecx, arg_8
  loc_0049D8F6: mov edx, [ecx+00000034h]
  loc_0049D8F9: mov eax, arg_8
  loc_0049D8FC: mov ecx, [eax+00000034h]
  loc_0049D8FF: mov eax, [ecx]
  loc_0049D901: push edx
  loc_0049D902: call [eax+00000050h]
  loc_0049D905: fnclex
  loc_0049D907: mov var_160, eax
  loc_0049D90D: cmp var_160, 00000000h
  loc_0049D914: jge 0049D939h
  loc_0049D916: push 00000050h
  loc_0049D918: push 00419CCCh
  loc_0049D91D: mov ecx, arg_8
  loc_0049D920: mov edx, [ecx+00000034h]
  loc_0049D923: push edx
  loc_0049D924: mov eax, var_160
  loc_0049D92A: push eax
  loc_0049D92B: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D931: mov var_2AC, eax
  loc_0049D937: jmp 0049D943h
  loc_0049D939: mov var_2AC, 00000000h
  loc_0049D943: movsx ecx, var_148
  loc_0049D94A: neg ecx
  loc_0049D94C: sbb ecx, ecx
  loc_0049D94E: inc ecx
  loc_0049D94F: movsx edx, var_14C
  loc_0049D956: neg edx
  loc_0049D958: sbb edx, edx
  loc_0049D95A: inc edx
  loc_0049D95B: or ecx, edx
  loc_0049D95D: test ecx, ecx
  loc_0049D95F: jz 0049D9BEh
  loc_0049D961: mov var_4, 00000059h
  loc_0049D968: mov eax, arg_8
  loc_0049D96B: mov ecx, [eax+00000034h]
  loc_0049D96E: mov edx, arg_8
  loc_0049D971: mov eax, [edx+00000034h]
  loc_0049D974: mov edx, [eax]
  loc_0049D976: push ecx
  loc_0049D977: call [edx+00000098h]
  loc_0049D97D: fnclex
  loc_0049D97F: mov var_15C, eax
  loc_0049D985: cmp var_15C, 00000000h
  loc_0049D98C: jge 0049D9B4h
  loc_0049D98E: push 00000098h
  loc_0049D993: push 00419CCCh
  loc_0049D998: mov eax, arg_8
  loc_0049D99B: mov ecx, [eax+00000034h]
  loc_0049D99E: push ecx
  loc_0049D99F: mov edx, var_15C
  loc_0049D9A5: push edx
  loc_0049D9A6: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049D9AC: mov var_2B0, eax
  loc_0049D9B2: jmp 0049D9BEh
  loc_0049D9B4: mov var_2B0, 00000000h
  loc_0049D9BE: mov var_4, 0000005Ch
  loc_0049D9C5: lea eax, var_150
  loc_0049D9CB: push eax
  loc_0049D9CC: mov ecx, var_1B8
  loc_0049D9D2: mov edx, [ecx]
  loc_0049D9D4: mov eax, var_1B8
  loc_0049D9DA: push eax
  loc_0049D9DB: call [edx+00000068h]
  loc_0049D9DE: fnclex
  loc_0049D9E0: mov var_15C, eax
  loc_0049D9E6: cmp var_15C, 00000000h
  loc_0049D9ED: jge 0049DA12h
  loc_0049D9EF: push 00000068h
  loc_0049D9F1: push 00419CCCh
  loc_0049D9F6: mov ecx, var_1B8
  loc_0049D9FC: push ecx
  loc_0049D9FD: mov edx, var_15C
  loc_0049DA03: push edx
  loc_0049DA04: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049DA0A: mov var_2B4, eax
  loc_0049DA10: jmp 0049DA1Ch
  loc_0049DA12: mov var_2B4, 00000000h
  loc_0049DA1C: mov ecx, var_150
  loc_0049DA22: call [004011A8h] ; __vbaI2I4
  loc_0049DA28: mov ecx, arg_8
  loc_0049DA2B: mov [ecx+0000003Ah], ax
  loc_0049DA2F: mov var_4, 0000005Eh
  loc_0049DA36: mov edx, arg_8
  loc_0049DA39: mov eax, [edx]
  loc_0049DA3B: mov ecx, arg_8
  loc_0049DA3E: push ecx
  loc_0049DA3F: call [eax+00000308h]
  loc_0049DA45: push eax
  loc_0049DA46: lea edx, var_5C
  loc_0049DA49: push edx
  loc_0049DA4A: call [004010FCh] ; __vbaObjSet
  loc_0049DA50: mov var_15C, eax
  loc_0049DA56: mov eax, arg_8
  loc_0049DA59: mov cx, [eax+0000003Ah]
  loc_0049DA5D: push ecx
  loc_0049DA5E: call [0040100Ch] ; __vbaStrI2
  loc_0049DA64: mov edx, eax
  loc_0049DA66: lea ecx, var_38
  loc_0049DA69: call [00401358h] ; __vbaStrMove
  loc_0049DA6F: push eax
  loc_0049DA70: push 0041D2A8h ; " Rodada"
  loc_0049DA75: call [00401084h] ; __vbaStrCat
  loc_0049DA7B: mov var_B4, eax
  loc_0049DA81: mov var_BC, 00000008h
  loc_0049DA8B: mov var_11C, 00418F58h
  loc_0049DA95: mov var_124, 00000008h
  loc_0049DA9F: lea edx, var_124
  loc_0049DAA5: lea ecx, var_9C
  loc_0049DAAB: call [0040130Ch] ; __vbaVarDup
  loc_0049DAB1: mov var_10C, 0041893Ch ; "s"
  loc_0049DABB: mov var_114, 00000008h
  loc_0049DAC5: lea edx, var_114
  loc_0049DACB: lea ecx, var_8C
  loc_0049DAD1: call [0040130Ch] ; __vbaVarDup
  loc_0049DAD7: mov edx, arg_8
  loc_0049DADA: xor eax, eax
  loc_0049DADC: cmp [edx+0000003Ah], 0001h
  loc_0049DAE1: setg al
  loc_0049DAE4: neg eax
  loc_0049DAE6: mov var_FC, ax
  loc_0049DAED: mov var_104, 0000000Bh
  loc_0049DAF7: lea ecx, var_9C
  loc_0049DAFD: push ecx
  loc_0049DAFE: lea edx, var_8C
  loc_0049DB04: push edx
  loc_0049DB05: lea eax, var_104
  loc_0049DB0B: push eax
  loc_0049DB0C: lea ecx, var_AC
  loc_0049DB12: push ecx
  loc_0049DB13: call [004012C0h] ; rtcImmediateIf
  loc_0049DB19: mov var_13C, 00418F58h
  loc_0049DB23: mov var_144, 00000008h
  loc_0049DB2D: lea edx, var_144
  loc_0049DB33: lea ecx, var_DC
  loc_0049DB39: call [0040130Ch] ; __vbaVarDup
  loc_0049DB3F: mov edx, arg_8
  loc_0049DB42: xor eax, eax
  loc_0049DB44: cmp [edx+0000003Ah], 0000h
  loc_0049DB49: setz al
  loc_0049DB4C: neg eax
  loc_0049DB4E: mov var_12C, ax
  loc_0049DB55: mov var_134, 0000000Bh
  loc_0049DB5F: lea ecx, var_BC
  loc_0049DB65: push ecx
  loc_0049DB66: lea edx, var_AC
  loc_0049DB6C: push edx
  loc_0049DB6D: lea eax, var_CC
  loc_0049DB73: push eax
  loc_0049DB74: call [0040126Ch] ; __vbaVarCat
  loc_0049DB7A: push eax
  loc_0049DB7B: lea ecx, var_DC
  loc_0049DB81: push ecx
  loc_0049DB82: lea edx, var_134
  loc_0049DB88: push edx
  loc_0049DB89: lea eax, var_EC
  loc_0049DB8F: push eax
  loc_0049DB90: call [004012C0h] ; rtcImmediateIf
  loc_0049DB96: lea ecx, var_EC
  loc_0049DB9C: push ecx
  loc_0049DB9D: lea edx, var_3C
  loc_0049DBA0: push edx
  loc_0049DBA1: call [00401268h] ; __vbaStrVarVal
  loc_0049DBA7: push eax
  loc_0049DBA8: mov eax, var_15C
  loc_0049DBAE: mov ecx, [eax]
  loc_0049DBB0: mov edx, var_15C
  loc_0049DBB6: push edx
  loc_0049DBB7: call [ecx+00000054h]
  loc_0049DBBA: fnclex
  loc_0049DBBC: mov var_160, eax
  loc_0049DBC2: cmp var_160, 00000000h
  loc_0049DBC9: jge 0049DBEEh
  loc_0049DBCB: push 00000054h
  loc_0049DBCD: push 00419F6Ch
  loc_0049DBD2: mov eax, var_15C
  loc_0049DBD8: push eax
  loc_0049DBD9: mov ecx, var_160
  loc_0049DBDF: push ecx
  loc_0049DBE0: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049DBE6: mov var_2B8, eax
  loc_0049DBEC: jmp 0049DBF8h
  loc_0049DBEE: mov var_2B8, 00000000h
  loc_0049DBF8: lea edx, var_3C
  loc_0049DBFB: push edx
  loc_0049DBFC: lea eax, var_38
  loc_0049DBFF: push eax
  loc_0049DC00: push 00000002h
  loc_0049DC02: call [004012C8h] ; __vbaFreeStrList
  loc_0049DC08: add esp, 0000000Ch
  loc_0049DC0B: lea ecx, var_5C
  loc_0049DC0E: call [004013ACh] ; __vbaFreeObj
  loc_0049DC14: lea ecx, var_EC
  loc_0049DC1A: push ecx
  loc_0049DC1B: lea edx, var_CC
  loc_0049DC21: push edx
  loc_0049DC22: lea eax, var_DC
  loc_0049DC28: push eax
  loc_0049DC29: lea ecx, var_134
  loc_0049DC2F: push ecx
  loc_0049DC30: lea edx, var_AC
  loc_0049DC36: push edx
  loc_0049DC37: lea eax, var_BC
  loc_0049DC3D: push eax
  loc_0049DC3E: lea ecx, var_9C
  loc_0049DC44: push ecx
  loc_0049DC45: lea edx, var_8C
  loc_0049DC4B: push edx
  loc_0049DC4C: lea eax, var_104
  loc_0049DC52: push eax
  loc_0049DC53: push 00000009h
  loc_0049DC55: call [0040104Ch] ; __vbaFreeVarList
  loc_0049DC5B: add esp, 00000028h
  loc_0049DC5E: mov var_4, 00000060h
  loc_0049DC65: push 00000000h
  loc_0049DC67: lea ecx, var_1B8
  loc_0049DC6D: push ecx
  loc_0049DC6E: call [00401108h] ; __vbaObjSetAddref
  loc_0049DC74: mov var_4, 00000062h
  loc_0049DC7B: mov edx, var_28
  loc_0049DC7E: mov eax, [edx]
  loc_0049DC80: mov ecx, var_28
  loc_0049DC83: push ecx
  loc_0049DC84: call [eax+00000080h]
  loc_0049DC8A: fnclex
  loc_0049DC8C: mov var_15C, eax
  loc_0049DC92: cmp var_15C, 00000000h
  loc_0049DC99: jge 0049DCBEh
  loc_0049DC9B: push 00000080h
  loc_0049DCA0: push 00419CCCh
  loc_0049DCA5: mov edx, var_28
  loc_0049DCA8: push edx
  loc_0049DCA9: mov eax, var_15C
  loc_0049DCAF: push eax
  loc_0049DCB0: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049DCB6: mov var_2BC, eax
  loc_0049DCBC: jmp 0049DCC8h
  loc_0049DCBE: mov var_2BC, 00000000h
  loc_0049DCC8: mov var_4, 00000064h
  loc_0049DCCF: push 00419CBCh
  loc_0049DCD4: push 00000000h
  loc_0049DCD6: call [0040135Ch] ; __vbaCastObj
  loc_0049DCDC: push eax
  loc_0049DCDD: lea ecx, var_28
  loc_0049DCE0: push ecx
  loc_0049DCE1: call [004010FCh] ; __vbaObjSet
  loc_0049DCE7: mov var_4, 00000066h
  loc_0049DCEE: mov edx, arg_8
  loc_0049DCF1: mov eax, [edx+00000034h]
  loc_0049DCF4: mov var_FC, eax
  loc_0049DCFA: mov var_104, 00000009h
  loc_0049DD04: mov eax, 00000010h
  loc_0049DD09: call 0040C690h ; __vbaChkstk
  loc_0049DD0E: mov ecx, esp
  loc_0049DD10: mov edx, var_104
  loc_0049DD16: mov [ecx], edx
  loc_0049DD18: mov eax, var_100
  loc_0049DD1E: mov [ecx+00000004h], eax
  loc_0049DD21: mov edx, var_FC
  loc_0049DD27: mov [ecx+00000008h], edx
  loc_0049DD2A: mov eax, var_F8
  loc_0049DD30: mov [ecx+0000000Ch], eax
  loc_0049DD33: push 00000000h
  loc_0049DD35: push 00000009h
  loc_0049DD37: mov ecx, arg_8
  loc_0049DD3A: mov edx, [ecx]
  loc_0049DD3C: mov eax, arg_8
  loc_0049DD3F: push eax
  loc_0049DD40: call [edx+0000038Ch]
  loc_0049DD46: push eax
  loc_0049DD47: lea ecx, var_5C
  loc_0049DD4A: push ecx
  loc_0049DD4B: call [004010FCh] ; __vbaObjSet
  loc_0049DD51: push eax
  loc_0049DD52: call [0040124Ch] ; __vbaLateIdStAd
  loc_0049DD58: add esp, 0000001Ch
  loc_0049DD5B: lea ecx, var_5C
  loc_0049DD5E: call [004013ACh] ; __vbaFreeObj
  loc_0049DD64: jmp 0049DF96h
  loc_0049DD69: mov var_4, 00000069h
  loc_0049DD70: mov edx, 0041C8F0h ; "Abre_rsGrid"
  loc_0049DD75: lea ecx, var_3C
  loc_0049DD78: call [004012B8h] ; __vbaStrCopy
  loc_0049DD7E: mov edx, 00418510h ; "frmProgramacao"
  loc_0049DD83: lea ecx, var_38
  loc_0049DD86: call [004012B8h] ; __vbaStrCopy
  loc_0049DD8C: lea edx, var_3C
  loc_0049DD8F: push edx
  loc_0049DD90: lea eax, var_38
  loc_0049DD93: push eax
  loc_0049DD94: call 004D89D0h
  loc_0049DD99: mov var_1CC, eax
  loc_0049DD9F: lea ecx, var_3C
  loc_0049DDA2: push ecx
  loc_0049DDA3: lea edx, var_38
  loc_0049DDA6: push edx
  loc_0049DDA7: push 00000002h
  loc_0049DDA9: call [004012C8h] ; __vbaFreeStrList
  loc_0049DDAF: add esp, 0000000Ch
  loc_0049DDB2: mov eax, var_1CC
  loc_0049DDB8: mov var_2C0, eax
  loc_0049DDBE: cmp var_2C0, 00000003h
  loc_0049DDC5: jz 0049DDEBh
  loc_0049DDC7: cmp var_2C0, 00000004h
  loc_0049DDCE: jz 0049DF76h
  loc_0049DDD4: cmp var_2C0, 00000005h
  loc_0049DDDB: jz 0049DF87h
  loc_0049DDE1: jmp 0049DF96h
  loc_0049DDE6: jmp 0049DF96h
  loc_0049DDEB: mov var_4, 0000006Bh
  loc_0049DDF2: call [004012DCh] ; rtcErrObj
  loc_0049DDF8: push eax
  loc_0049DDF9: lea ecx, var_60
  loc_0049DDFC: push ecx
  loc_0049DDFD: call [004010FCh] ; __vbaObjSet
  loc_0049DE03: mov var_164, eax
  loc_0049DE09: mov var_B4, 80020004h
  loc_0049DE13: mov var_BC, 0000000Ah
  loc_0049DE1D: mov var_A4, 80020004h
  loc_0049DE27: mov var_AC, 0000000Ah
  loc_0049DE31: mov var_94, 80020004h
  loc_0049DE3B: mov var_9C, 0000000Ah
  loc_0049DE45: mov var_84, 80020004h
  loc_0049DE4F: mov var_8C, 0000000Ah
  loc_0049DE59: call [004012DCh] ; rtcErrObj
  loc_0049DE5F: push eax
  loc_0049DE60: lea edx, var_5C
  loc_0049DE63: push edx
  loc_0049DE64: call [004010FCh] ; __vbaObjSet
  loc_0049DE6A: mov var_15C, eax
  loc_0049DE70: lea eax, var_150
  loc_0049DE76: push eax
  loc_0049DE77: mov ecx, var_15C
  loc_0049DE7D: mov edx, [ecx]
  loc_0049DE7F: mov eax, var_15C
  loc_0049DE85: push eax
  loc_0049DE86: call [edx+0000001Ch]
  loc_0049DE89: fnclex
  loc_0049DE8B: mov var_160, eax
  loc_0049DE91: cmp var_160, 00000000h
  loc_0049DE98: jge 0049DEBDh
  loc_0049DE9A: push 0000001Ch
  loc_0049DE9C: push 004188D4h
  loc_0049DEA1: mov ecx, var_15C
  loc_0049DEA7: push ecx
  loc_0049DEA8: mov edx, var_160
  loc_0049DEAE: push edx
  loc_0049DEAF: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049DEB5: mov var_2C4, eax
  loc_0049DEBB: jmp 0049DEC7h
  loc_0049DEBD: mov var_2C4, 00000000h
  loc_0049DEC7: lea eax, var_BC
  loc_0049DECD: push eax
  loc_0049DECE: lea ecx, var_AC
  loc_0049DED4: push ecx
  loc_0049DED5: lea edx, var_9C
  loc_0049DEDB: push edx
  loc_0049DEDC: lea eax, var_8C
  loc_0049DEE2: push eax
  loc_0049DEE3: mov ecx, var_150
  loc_0049DEE9: push ecx
  loc_0049DEEA: mov edx, var_164
  loc_0049DEF0: mov eax, [edx]
  loc_0049DEF2: mov ecx, var_164
  loc_0049DEF8: push ecx
  loc_0049DEF9: call [eax+00000044h]
  loc_0049DEFC: fnclex
  loc_0049DEFE: mov var_168, eax
  loc_0049DF04: cmp var_168, 00000000h
  loc_0049DF0B: jge 0049DF30h
  loc_0049DF0D: push 00000044h
  loc_0049DF0F: push 004188D4h
  loc_0049DF14: mov edx, var_164
  loc_0049DF1A: push edx
  loc_0049DF1B: mov eax, var_168
  loc_0049DF21: push eax
  loc_0049DF22: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049DF28: mov var_2C8, eax
  loc_0049DF2E: jmp 0049DF3Ah
  loc_0049DF30: mov var_2C8, 00000000h
  loc_0049DF3A: lea ecx, var_60
  loc_0049DF3D: push ecx
  loc_0049DF3E: lea edx, var_5C
  loc_0049DF41: push edx
  loc_0049DF42: push 00000002h
  loc_0049DF44: call [00401058h] ; __vbaFreeObjList
  loc_0049DF4A: add esp, 0000000Ch
  loc_0049DF4D: lea eax, var_BC
  loc_0049DF53: push eax
  loc_0049DF54: lea ecx, var_AC
  loc_0049DF5A: push ecx
  loc_0049DF5B: lea edx, var_9C
  loc_0049DF61: push edx
  loc_0049DF62: lea eax, var_8C
  loc_0049DF68: push eax
  loc_0049DF69: push 00000004h
  loc_0049DF6B: call [0040104Ch] ; __vbaFreeVarList
  loc_0049DF71: add esp, 00000014h
  loc_0049DF74: jmp 0049DF96h
  loc_0049DF76: mov var_4, 0000006Dh
  loc_0049DF7D: push FFFFFFFEh
  loc_0049DF7F: call [0040107Ch] ; __vbaResume
  loc_0049DF85: jmp 0049DF96h
  loc_0049DF87: mov var_4, 0000006Fh
  loc_0049DF8E: push FFFFFFFFh
  loc_0049DF90: call [0040107Ch] ; __vbaResume
  loc_0049DF96: call [004010E0h] ; __vbaExitProc
  loc_0049DF9C: fwait
  loc_0049DF9D: push 0049E076h
  loc_0049DFA2: jmp 0049E060h
  loc_0049DFA7: lea ecx, var_58
  loc_0049DFAA: push ecx
  loc_0049DFAB: lea edx, var_54
  loc_0049DFAE: push edx
  loc_0049DFAF: lea eax, var_50
  loc_0049DFB2: push eax
  loc_0049DFB3: lea ecx, var_4C
  loc_0049DFB6: push ecx
  loc_0049DFB7: lea edx, var_48
  loc_0049DFBA: push edx
  loc_0049DFBB: lea eax, var_44
  loc_0049DFBE: push eax
  loc_0049DFBF: lea ecx, var_40
  loc_0049DFC2: push ecx
  loc_0049DFC3: lea edx, var_3C
  loc_0049DFC6: push edx
  loc_0049DFC7: lea eax, var_38
  loc_0049DFCA: push eax
  loc_0049DFCB: push 00000009h
  loc_0049DFCD: call [004012C8h] ; __vbaFreeStrList
  loc_0049DFD3: add esp, 00000028h
  loc_0049DFD6: lea ecx, var_7C
  loc_0049DFD9: push ecx
  loc_0049DFDA: lea edx, var_78
  loc_0049DFDD: push edx
  loc_0049DFDE: lea eax, var_74
  loc_0049DFE1: push eax
  loc_0049DFE2: lea ecx, var_70
  loc_0049DFE5: push ecx
  loc_0049DFE6: lea edx, var_6C
  loc_0049DFE9: push edx
  loc_0049DFEA: lea eax, var_68
  loc_0049DFED: push eax
  loc_0049DFEE: lea ecx, var_64
  loc_0049DFF1: push ecx
  loc_0049DFF2: lea edx, var_60
  loc_0049DFF5: push edx
  loc_0049DFF6: lea eax, var_5C
  loc_0049DFF9: push eax
  loc_0049DFFA: push 00000009h
  loc_0049DFFC: call [00401058h] ; __vbaFreeObjList
  loc_0049E002: add esp, 00000028h
  loc_0049E005: lea ecx, var_EC
  loc_0049E00B: push ecx
  loc_0049E00C: lea edx, var_DC
  loc_0049E012: push edx
  loc_0049E013: lea eax, var_CC
  loc_0049E019: push eax
  loc_0049E01A: lea ecx, var_BC
  loc_0049E020: push ecx
  loc_0049E021: lea edx, var_AC
  loc_0049E027: push edx
  loc_0049E028: lea eax, var_9C
  loc_0049E02E: push eax
  loc_0049E02F: lea ecx, var_8C
  loc_0049E035: push ecx
  loc_0049E036: push 00000007h
  loc_0049E038: call [0040104Ch] ; __vbaFreeVarList
  loc_0049E03E: add esp, 00000020h
  loc_0049E041: lea edx, var_F0
  loc_0049E047: push edx
  loc_0049E048: push 00000000h
  loc_0049E04A: call [004010C4h] ; __vbaAryDestruct
  loc_0049E050: lea eax, var_F4
  loc_0049E056: push eax
  loc_0049E057: push 00000000h
  loc_0049E059: call [004010C4h] ; __vbaAryDestruct
  loc_0049E05F: ret
  loc_0049E060: lea ecx, var_1B8
  loc_0049E066: call [004013ACh] ; __vbaFreeObj
  loc_0049E06C: lea ecx, var_28
  loc_0049E06F: call [004013ACh] ; __vbaFreeObj
  loc_0049E075: ret
  loc_0049E076: xor eax, eax
  loc_0049E078: mov ecx, var_20
  loc_0049E07B: mov fs:[00000000h], ecx
  loc_0049E082: pop edi
  loc_0049E083: pop esi
  loc_0049E084: pop ebx
  loc_0049E085: mov esp, ebp
  loc_0049E087: pop ebp
  loc_0049E088: retn 000Ch
End Sub

Private Sub Proc_10_17_49E0A0() '49E0A0
  loc_0049E0A0: push ebp
  loc_0049E0A1: mov ebp, esp
  loc_0049E0A3: sub esp, 00000018h
  loc_0049E0A6: push 0040C696h ; __vbaExceptHandler
  loc_0049E0AB: mov eax, fs:[00000000h]
  loc_0049E0B1: push eax
  loc_0049E0B2: mov fs:[00000000h], esp
  loc_0049E0B9: mov eax, 000000C8h
  loc_0049E0BE: call 0040C690h ; __vbaChkstk
  loc_0049E0C3: push ebx
  loc_0049E0C4: push esi
  loc_0049E0C5: push edi
  loc_0049E0C6: mov var_18, esp
  loc_0049E0C9: mov var_14, 00405390h
  loc_0049E0D0: mov var_10, 00000000h
  loc_0049E0D7: mov var_C, 00000000h
  loc_0049E0DE: mov var_4, 00000001h
  loc_0049E0E5: mov var_4, 00000002h
  loc_0049E0EC: push 00000001h
  loc_0049E0EE: call [004010F8h] ; __vbaOnError
  loc_0049E0F4: mov var_4, 00000004h
  loc_0049E0FB: mov eax, arg_C
  loc_0049E0FE: mov cx, [eax]
  loc_0049E101: not cx
  loc_0049E104: mov var_78, cx
  loc_0049E108: mov var_80, 0000000Bh
  loc_0049E10F: mov eax, 00000010h
  loc_0049E114: call 0040C690h ; __vbaChkstk
  loc_0049E119: mov edx, esp
  loc_0049E11B: mov eax, var_80
  loc_0049E11E: mov [edx], eax
  loc_0049E120: mov ecx, var_7C
  loc_0049E123: mov [edx+00000004h], ecx
  loc_0049E126: mov eax, var_78
  loc_0049E129: mov [edx+00000008h], eax
  loc_0049E12C: mov ecx, var_74
  loc_0049E12F: mov [edx+0000000Ch], ecx
  loc_0049E132: push 8001000Dh
  loc_0049E137: mov edx, arg_8
  loc_0049E13A: mov eax, [edx]
  loc_0049E13C: mov ecx, arg_8
  loc_0049E13F: push ecx
  loc_0049E140: call [eax+0000034Ch]
  loc_0049E146: push eax
  loc_0049E147: lea edx, var_2C
  loc_0049E14A: push edx
  loc_0049E14B: call [004010FCh] ; __vbaObjSet
  loc_0049E151: push eax
  loc_0049E152: call [0040137Ch] ; __vbaLateIdSt
  loc_0049E158: lea ecx, var_2C
  loc_0049E15B: call [004013ACh] ; __vbaFreeObj
  loc_0049E161: lea ecx, var_80
  loc_0049E164: call [00401034h] ; __vbaFreeVar
  loc_0049E16A: mov var_4, 00000006h
  loc_0049E171: mov eax, arg_C
  loc_0049E174: mov cx, [eax]
  loc_0049E177: not cx
  loc_0049E17A: mov var_78, cx
  loc_0049E17E: mov var_80, 0000000Bh
  loc_0049E185: mov eax, 00000010h
  loc_0049E18A: call 0040C690h ; __vbaChkstk
  loc_0049E18F: mov edx, esp
  loc_0049E191: mov eax, var_80
  loc_0049E194: mov [edx], eax
  loc_0049E196: mov ecx, var_7C
  loc_0049E199: mov [edx+00000004h], ecx
  loc_0049E19C: mov eax, var_78
  loc_0049E19F: mov [edx+00000008h], eax
  loc_0049E1A2: mov ecx, var_74
  loc_0049E1A5: mov [edx+0000000Ch], ecx
  loc_0049E1A8: push 8001000Dh
  loc_0049E1AD: mov edx, arg_8
  loc_0049E1B0: mov eax, [edx]
  loc_0049E1B2: mov ecx, arg_8
  loc_0049E1B5: push ecx
  loc_0049E1B6: call [eax+00000354h]
  loc_0049E1BC: push eax
  loc_0049E1BD: lea edx, var_2C
  loc_0049E1C0: push edx
  loc_0049E1C1: call [004010FCh] ; __vbaObjSet
  loc_0049E1C7: push eax
  loc_0049E1C8: call [0040137Ch] ; __vbaLateIdSt
  loc_0049E1CE: lea ecx, var_2C
  loc_0049E1D1: call [004013ACh] ; __vbaFreeObj
  loc_0049E1D7: lea ecx, var_80
  loc_0049E1DA: call [00401034h] ; __vbaFreeVar
  loc_0049E1E0: mov var_4, 00000008h
  loc_0049E1E7: mov eax, arg_C
  loc_0049E1EA: mov cx, [eax]
  loc_0049E1ED: not cx
  loc_0049E1F0: mov var_78, cx
  loc_0049E1F4: mov var_80, 0000000Bh
  loc_0049E1FB: mov eax, 00000010h
  loc_0049E200: call 0040C690h ; __vbaChkstk
  loc_0049E205: mov edx, esp
  loc_0049E207: mov eax, var_80
  loc_0049E20A: mov [edx], eax
  loc_0049E20C: mov ecx, var_7C
  loc_0049E20F: mov [edx+00000004h], ecx
  loc_0049E212: mov eax, var_78
  loc_0049E215: mov [edx+00000008h], eax
  loc_0049E218: mov ecx, var_74
  loc_0049E21B: mov [edx+0000000Ch], ecx
  loc_0049E21E: push 8001000Dh
  loc_0049E223: mov edx, arg_8
  loc_0049E226: mov eax, [edx]
  loc_0049E228: mov ecx, arg_8
  loc_0049E22B: push ecx
  loc_0049E22C: call [eax+00000398h]
  loc_0049E232: push eax
  loc_0049E233: lea edx, var_2C
  loc_0049E236: push edx
  loc_0049E237: call [004010FCh] ; __vbaObjSet
  loc_0049E23D: push eax
  loc_0049E23E: call [0040137Ch] ; __vbaLateIdSt
  loc_0049E244: lea ecx, var_2C
  loc_0049E247: call [004013ACh] ; __vbaFreeObj
  loc_0049E24D: lea ecx, var_80
  loc_0049E250: call [00401034h] ; __vbaFreeVar
  loc_0049E256: mov var_4, 0000000Ah
  loc_0049E25D: mov eax, arg_C
  loc_0049E260: mov cx, [eax]
  loc_0049E263: not cx
  loc_0049E266: mov var_78, cx
  loc_0049E26A: mov var_80, 0000000Bh
  loc_0049E271: mov eax, 00000010h
  loc_0049E276: call 0040C690h ; __vbaChkstk
  loc_0049E27B: mov edx, esp
  loc_0049E27D: mov eax, var_80
  loc_0049E280: mov [edx], eax
  loc_0049E282: mov ecx, var_7C
  loc_0049E285: mov [edx+00000004h], ecx
  loc_0049E288: mov eax, var_78
  loc_0049E28B: mov [edx+00000008h], eax
  loc_0049E28E: mov ecx, var_74
  loc_0049E291: mov [edx+0000000Ch], ecx
  loc_0049E294: push 8001000Dh
  loc_0049E299: mov edx, arg_8
  loc_0049E29C: mov eax, [edx]
  loc_0049E29E: mov ecx, arg_8
  loc_0049E2A1: push ecx
  loc_0049E2A2: call [eax+00000358h]
  loc_0049E2A8: push eax
  loc_0049E2A9: lea edx, var_2C
  loc_0049E2AC: push edx
  loc_0049E2AD: call [004010FCh] ; __vbaObjSet
  loc_0049E2B3: push eax
  loc_0049E2B4: call [0040137Ch] ; __vbaLateIdSt
  loc_0049E2BA: lea ecx, var_2C
  loc_0049E2BD: call [004013ACh] ; __vbaFreeObj
  loc_0049E2C3: lea ecx, var_80
  loc_0049E2C6: call [00401034h] ; __vbaFreeVar
  loc_0049E2CC: mov var_4, 0000000Ch
  loc_0049E2D3: mov eax, arg_C
  loc_0049E2D6: mov var_78, eax
  loc_0049E2D9: mov var_80, 0000400Bh
  loc_0049E2E0: mov eax, 00000010h
  loc_0049E2E5: call 0040C690h ; __vbaChkstk
  loc_0049E2EA: mov ecx, esp
  loc_0049E2EC: mov edx, var_80
  loc_0049E2EF: mov [ecx], edx
  loc_0049E2F1: mov eax, var_7C
  loc_0049E2F4: mov [ecx+00000004h], eax
  loc_0049E2F7: mov edx, var_78
  loc_0049E2FA: mov [ecx+00000008h], edx
  loc_0049E2FD: mov eax, var_74
  loc_0049E300: mov [ecx+0000000Ch], eax
  loc_0049E303: push 8001000Dh
  loc_0049E308: mov ecx, arg_8
  loc_0049E30B: mov edx, [ecx]
  loc_0049E30D: mov eax, arg_8
  loc_0049E310: push eax
  loc_0049E311: call [edx+0000035Ch]
  loc_0049E317: push eax
  loc_0049E318: lea ecx, var_2C
  loc_0049E31B: push ecx
  loc_0049E31C: call [004010FCh] ; __vbaObjSet
  loc_0049E322: push eax
  loc_0049E323: call [0040137Ch] ; __vbaLateIdSt
  loc_0049E329: lea ecx, var_2C
  loc_0049E32C: call [004013ACh] ; __vbaFreeObj
  loc_0049E332: mov var_4, 0000000Eh
  loc_0049E339: mov edx, arg_C
  loc_0049E33C: mov var_78, edx
  loc_0049E33F: mov var_80, 0000400Bh
  loc_0049E346: mov eax, 00000010h
  loc_0049E34B: call 0040C690h ; __vbaChkstk
  loc_0049E350: mov eax, esp
  loc_0049E352: mov ecx, var_80
  loc_0049E355: mov [eax], ecx
  loc_0049E357: mov edx, var_7C
  loc_0049E35A: mov [eax+00000004h], edx
  loc_0049E35D: mov ecx, var_78
  loc_0049E360: mov [eax+00000008h], ecx
  loc_0049E363: mov edx, var_74
  loc_0049E366: mov [eax+0000000Ch], edx
  loc_0049E369: push 8001000Dh
  loc_0049E36E: mov eax, arg_8
  loc_0049E371: mov ecx, [eax]
  loc_0049E373: mov edx, arg_8
  loc_0049E376: push edx
  loc_0049E377: call [ecx+00000364h]
  loc_0049E37D: push eax
  loc_0049E37E: lea eax, var_2C
  loc_0049E381: push eax
  loc_0049E382: call [004010FCh] ; __vbaObjSet
  loc_0049E388: push eax
  loc_0049E389: call [0040137Ch] ; __vbaLateIdSt
  loc_0049E38F: lea ecx, var_2C
  loc_0049E392: call [004013ACh] ; __vbaFreeObj
  loc_0049E398: mov var_4, 00000010h
  loc_0049E39F: mov ecx, arg_C
  loc_0049E3A2: mov var_78, ecx
  loc_0049E3A5: mov var_80, 0000400Bh
  loc_0049E3AC: mov eax, 00000010h
  loc_0049E3B1: call 0040C690h ; __vbaChkstk
  loc_0049E3B6: mov edx, esp
  loc_0049E3B8: mov eax, var_80
  loc_0049E3BB: mov [edx], eax
  loc_0049E3BD: mov ecx, var_7C
  loc_0049E3C0: mov [edx+00000004h], ecx
  loc_0049E3C3: mov eax, var_78
  loc_0049E3C6: mov [edx+00000008h], eax
  loc_0049E3C9: mov ecx, var_74
  loc_0049E3CC: mov [edx+0000000Ch], ecx
  loc_0049E3CF: push 8001000Dh
  loc_0049E3D4: mov edx, arg_8
  loc_0049E3D7: mov eax, [edx]
  loc_0049E3D9: mov ecx, arg_8
  loc_0049E3DC: push ecx
  loc_0049E3DD: call [eax+00000368h]
  loc_0049E3E3: push eax
  loc_0049E3E4: lea edx, var_2C
  loc_0049E3E7: push edx
  loc_0049E3E8: call [004010FCh] ; __vbaObjSet
  loc_0049E3EE: push eax
  loc_0049E3EF: call [0040137Ch] ; __vbaLateIdSt
  loc_0049E3F5: lea ecx, var_2C
  loc_0049E3F8: call [004013ACh] ; __vbaFreeObj
  loc_0049E3FE: mov var_4, 00000012h
  loc_0049E405: mov eax, arg_C
  loc_0049E408: mov var_78, eax
  loc_0049E40B: mov var_80, 0000400Bh
  loc_0049E412: mov eax, 00000010h
  loc_0049E417: call 0040C690h ; __vbaChkstk
  loc_0049E41C: mov ecx, esp
  loc_0049E41E: mov edx, var_80
  loc_0049E421: mov [ecx], edx
  loc_0049E423: mov eax, var_7C
  loc_0049E426: mov [ecx+00000004h], eax
  loc_0049E429: mov edx, var_78
  loc_0049E42C: mov [ecx+00000008h], edx
  loc_0049E42F: mov eax, var_74
  loc_0049E432: mov [ecx+0000000Ch], eax
  loc_0049E435: push 8001000Dh
  loc_0049E43A: mov ecx, arg_8
  loc_0049E43D: mov edx, [ecx]
  loc_0049E43F: mov eax, arg_8
  loc_0049E442: push eax
  loc_0049E443: call [edx+00000374h]
  loc_0049E449: push eax
  loc_0049E44A: lea ecx, var_2C
  loc_0049E44D: push ecx
  loc_0049E44E: call [004010FCh] ; __vbaObjSet
  loc_0049E454: push eax
  loc_0049E455: call [0040137Ch] ; __vbaLateIdSt
  loc_0049E45B: lea ecx, var_2C
  loc_0049E45E: call [004013ACh] ; __vbaFreeObj
  loc_0049E464: mov var_4, 00000014h
  loc_0049E46B: mov edx, arg_C
  loc_0049E46E: mov var_78, edx
  loc_0049E471: mov var_80, 0000400Bh
  loc_0049E478: mov eax, 00000010h
  loc_0049E47D: call 0040C690h ; __vbaChkstk
  loc_0049E482: mov eax, esp
  loc_0049E484: mov ecx, var_80
  loc_0049E487: mov [eax], ecx
  loc_0049E489: mov edx, var_7C
  loc_0049E48C: mov [eax+00000004h], edx
  loc_0049E48F: mov ecx, var_78
  loc_0049E492: mov [eax+00000008h], ecx
  loc_0049E495: mov edx, var_74
  loc_0049E498: mov [eax+0000000Ch], edx
  loc_0049E49B: push 8001000Dh
  loc_0049E4A0: mov eax, arg_8
  loc_0049E4A3: mov ecx, [eax]
  loc_0049E4A5: mov edx, arg_8
  loc_0049E4A8: push edx
  loc_0049E4A9: call [ecx+00000360h]
  loc_0049E4AF: push eax
  loc_0049E4B0: lea eax, var_2C
  loc_0049E4B3: push eax
  loc_0049E4B4: call [004010FCh] ; __vbaObjSet
  loc_0049E4BA: push eax
  loc_0049E4BB: call [0040137Ch] ; __vbaLateIdSt
  loc_0049E4C1: lea ecx, var_2C
  loc_0049E4C4: call [004013ACh] ; __vbaFreeObj
  loc_0049E4CA: mov var_4, 00000016h
  loc_0049E4D1: mov ecx, arg_C
  loc_0049E4D4: mov var_78, ecx
  loc_0049E4D7: mov var_80, 0000400Bh
  loc_0049E4DE: mov eax, 00000010h
  loc_0049E4E3: call 0040C690h ; __vbaChkstk
  loc_0049E4E8: mov edx, esp
  loc_0049E4EA: mov eax, var_80
  loc_0049E4ED: mov [edx], eax
  loc_0049E4EF: mov ecx, var_7C
  loc_0049E4F2: mov [edx+00000004h], ecx
  loc_0049E4F5: mov eax, var_78
  loc_0049E4F8: mov [edx+00000008h], eax
  loc_0049E4FB: mov ecx, var_74
  loc_0049E4FE: mov [edx+0000000Ch], ecx
  loc_0049E501: push 8001000Dh
  loc_0049E506: mov edx, arg_8
  loc_0049E509: mov eax, [edx]
  loc_0049E50B: mov ecx, arg_8
  loc_0049E50E: push ecx
  loc_0049E50F: call [eax+00000370h]
  loc_0049E515: push eax
  loc_0049E516: lea edx, var_2C
  loc_0049E519: push edx
  loc_0049E51A: call [004010FCh] ; __vbaObjSet
  loc_0049E520: push eax
  loc_0049E521: call [0040137Ch] ; __vbaLateIdSt
  loc_0049E527: lea ecx, var_2C
  loc_0049E52A: call [004013ACh] ; __vbaFreeObj
  loc_0049E530: mov var_4, 00000018h
  loc_0049E537: mov eax, arg_C
  loc_0049E53A: mov var_78, eax
  loc_0049E53D: mov var_80, 0000400Bh
  loc_0049E544: mov eax, 00000010h
  loc_0049E549: call 0040C690h ; __vbaChkstk
  loc_0049E54E: mov ecx, esp
  loc_0049E550: mov edx, var_80
  loc_0049E553: mov [ecx], edx
  loc_0049E555: mov eax, var_7C
  loc_0049E558: mov [ecx+00000004h], eax
  loc_0049E55B: mov edx, var_78
  loc_0049E55E: mov [ecx+00000008h], edx
  loc_0049E561: mov eax, var_74
  loc_0049E564: mov [ecx+0000000Ch], eax
  loc_0049E567: push 8001000Dh
  loc_0049E56C: mov ecx, arg_8
  loc_0049E56F: mov edx, [ecx]
  loc_0049E571: mov eax, arg_8
  loc_0049E574: push eax
  loc_0049E575: call [edx+00000378h]
  loc_0049E57B: push eax
  loc_0049E57C: lea ecx, var_2C
  loc_0049E57F: push ecx
  loc_0049E580: call [004010FCh] ; __vbaObjSet
  loc_0049E586: push eax
  loc_0049E587: call [0040137Ch] ; __vbaLateIdSt
  loc_0049E58D: lea ecx, var_2C
  loc_0049E590: call [004013ACh] ; __vbaFreeObj
  loc_0049E596: mov var_4, 0000001Ah
  loc_0049E59D: mov edx, arg_C
  loc_0049E5A0: mov var_78, edx
  loc_0049E5A3: mov var_80, 0000400Bh
  loc_0049E5AA: mov eax, 00000010h
  loc_0049E5AF: call 0040C690h ; __vbaChkstk
  loc_0049E5B4: mov eax, esp
  loc_0049E5B6: mov ecx, var_80
  loc_0049E5B9: mov [eax], ecx
  loc_0049E5BB: mov edx, var_7C
  loc_0049E5BE: mov [eax+00000004h], edx
  loc_0049E5C1: mov ecx, var_78
  loc_0049E5C4: mov [eax+00000008h], ecx
  loc_0049E5C7: mov edx, var_74
  loc_0049E5CA: mov [eax+0000000Ch], edx
  loc_0049E5CD: push 8001000Dh
  loc_0049E5D2: mov eax, arg_8
  loc_0049E5D5: mov ecx, [eax]
  loc_0049E5D7: mov edx, arg_8
  loc_0049E5DA: push edx
  loc_0049E5DB: call [ecx+0000036Ch]
  loc_0049E5E1: push eax
  loc_0049E5E2: lea eax, var_2C
  loc_0049E5E5: push eax
  loc_0049E5E6: call [004010FCh] ; __vbaObjSet
  loc_0049E5EC: push eax
  loc_0049E5ED: call [0040137Ch] ; __vbaLateIdSt
  loc_0049E5F3: lea ecx, var_2C
  loc_0049E5F6: call [004013ACh] ; __vbaFreeObj
  loc_0049E5FC: mov var_4, 0000001Ch
  loc_0049E603: mov ecx, arg_C
  loc_0049E606: mov var_78, ecx
  loc_0049E609: mov var_80, 0000400Bh
  loc_0049E610: mov eax, 00000010h
  loc_0049E615: call 0040C690h ; __vbaChkstk
  loc_0049E61A: mov edx, esp
  loc_0049E61C: mov eax, var_80
  loc_0049E61F: mov [edx], eax
  loc_0049E621: mov ecx, var_7C
  loc_0049E624: mov [edx+00000004h], ecx
  loc_0049E627: mov eax, var_78
  loc_0049E62A: mov [edx+00000008h], eax
  loc_0049E62D: mov ecx, var_74
  loc_0049E630: mov [edx+0000000Ch], ecx
  loc_0049E633: push 8001000Dh
  loc_0049E638: mov edx, arg_8
  loc_0049E63B: mov eax, [edx]
  loc_0049E63D: mov ecx, arg_8
  loc_0049E640: push ecx
  loc_0049E641: call [eax+0000039Ch]
  loc_0049E647: push eax
  loc_0049E648: lea edx, var_2C
  loc_0049E64B: push edx
  loc_0049E64C: call [004010FCh] ; __vbaObjSet
  loc_0049E652: push eax
  loc_0049E653: call [0040137Ch] ; __vbaLateIdSt
  loc_0049E659: lea ecx, var_2C
  loc_0049E65C: call [004013ACh] ; __vbaFreeObj
  loc_0049E662: mov var_4, 0000001Eh
  loc_0049E669: mov eax, arg_C
  loc_0049E66C: mov var_78, eax
  loc_0049E66F: mov var_80, 0000400Bh
  loc_0049E676: mov eax, 00000010h
  loc_0049E67B: call 0040C690h ; __vbaChkstk
  loc_0049E680: mov ecx, esp
  loc_0049E682: mov edx, var_80
  loc_0049E685: mov [ecx], edx
  loc_0049E687: mov eax, var_7C
  loc_0049E68A: mov [ecx+00000004h], eax
  loc_0049E68D: mov edx, var_78
  loc_0049E690: mov [ecx+00000008h], edx
  loc_0049E693: mov eax, var_74
  loc_0049E696: mov [ecx+0000000Ch], eax
  loc_0049E699: push 8001000Dh
  loc_0049E69E: mov ecx, arg_8
  loc_0049E6A1: mov edx, [ecx]
  loc_0049E6A3: mov eax, arg_8
  loc_0049E6A6: push eax
  loc_0049E6A7: call [edx+00000384h]
  loc_0049E6AD: push eax
  loc_0049E6AE: lea ecx, var_2C
  loc_0049E6B1: push ecx
  loc_0049E6B2: call [004010FCh] ; __vbaObjSet
  loc_0049E6B8: push eax
  loc_0049E6B9: call [0040137Ch] ; __vbaLateIdSt
  loc_0049E6BF: lea ecx, var_2C
  loc_0049E6C2: call [004013ACh] ; __vbaFreeObj
  loc_0049E6C8: mov var_4, 00000020h
  loc_0049E6CF: mov edx, arg_C
  loc_0049E6D2: mov var_78, edx
  loc_0049E6D5: mov var_80, 0000400Bh
  loc_0049E6DC: mov eax, 00000010h
  loc_0049E6E1: call 0040C690h ; __vbaChkstk
  loc_0049E6E6: mov eax, esp
  loc_0049E6E8: mov ecx, var_80
  loc_0049E6EB: mov [eax], ecx
  loc_0049E6ED: mov edx, var_7C
  loc_0049E6F0: mov [eax+00000004h], edx
  loc_0049E6F3: mov ecx, var_78
  loc_0049E6F6: mov [eax+00000008h], ecx
  loc_0049E6F9: mov edx, var_74
  loc_0049E6FC: mov [eax+0000000Ch], edx
  loc_0049E6FF: push 8001000Dh
  loc_0049E704: mov eax, arg_8
  loc_0049E707: mov ecx, [eax]
  loc_0049E709: mov edx, arg_8
  loc_0049E70C: push edx
  loc_0049E70D: call [ecx+000003A0h]
  loc_0049E713: push eax
  loc_0049E714: lea eax, var_2C
  loc_0049E717: push eax
  loc_0049E718: call [004010FCh] ; __vbaObjSet
  loc_0049E71E: push eax
  loc_0049E71F: call [0040137Ch] ; __vbaLateIdSt
  loc_0049E725: lea ecx, var_2C
  loc_0049E728: call [004013ACh] ; __vbaFreeObj
  loc_0049E72E: mov var_4, 00000022h
  loc_0049E735: mov ecx, arg_C
  loc_0049E738: mov var_78, ecx
  loc_0049E73B: mov var_80, 0000400Bh
  loc_0049E742: mov eax, 00000010h
  loc_0049E747: call 0040C690h ; __vbaChkstk
  loc_0049E74C: mov edx, esp
  loc_0049E74E: mov eax, var_80
  loc_0049E751: mov [edx], eax
  loc_0049E753: mov ecx, var_7C
  loc_0049E756: mov [edx+00000004h], ecx
  loc_0049E759: mov eax, var_78
  loc_0049E75C: mov [edx+00000008h], eax
  loc_0049E75F: mov ecx, var_74
  loc_0049E762: mov [edx+0000000Ch], ecx
  loc_0049E765: push 8001000Dh
  loc_0049E76A: mov edx, arg_8
  loc_0049E76D: mov eax, [edx]
  loc_0049E76F: mov ecx, arg_8
  loc_0049E772: push ecx
  loc_0049E773: call [eax+00000388h]
  loc_0049E779: push eax
  loc_0049E77A: lea edx, var_2C
  loc_0049E77D: push edx
  loc_0049E77E: call [004010FCh] ; __vbaObjSet
  loc_0049E784: push eax
  loc_0049E785: call [0040137Ch] ; __vbaLateIdSt
  loc_0049E78B: lea ecx, var_2C
  loc_0049E78E: call [004013ACh] ; __vbaFreeObj
  loc_0049E794: mov var_4, 00000024h
  loc_0049E79B: mov eax, arg_C
  loc_0049E79E: mov var_78, eax
  loc_0049E7A1: mov var_80, 0000400Bh
  loc_0049E7A8: mov eax, 00000010h
  loc_0049E7AD: call 0040C690h ; __vbaChkstk
  loc_0049E7B2: mov ecx, esp
  loc_0049E7B4: mov edx, var_80
  loc_0049E7B7: mov [ecx], edx
  loc_0049E7B9: mov eax, var_7C
  loc_0049E7BC: mov [ecx+00000004h], eax
  loc_0049E7BF: mov edx, var_78
  loc_0049E7C2: mov [ecx+00000008h], edx
  loc_0049E7C5: mov eax, var_74
  loc_0049E7C8: mov [ecx+0000000Ch], eax
  loc_0049E7CB: push 8001000Dh
  loc_0049E7D0: mov ecx, arg_8
  loc_0049E7D3: mov edx, [ecx]
  loc_0049E7D5: mov eax, arg_8
  loc_0049E7D8: push eax
  loc_0049E7D9: call [edx+00000380h]
  loc_0049E7DF: push eax
  loc_0049E7E0: lea ecx, var_2C
  loc_0049E7E3: push ecx
  loc_0049E7E4: call [004010FCh] ; __vbaObjSet
  loc_0049E7EA: push eax
  loc_0049E7EB: call [0040137Ch] ; __vbaLateIdSt
  loc_0049E7F1: lea ecx, var_2C
  loc_0049E7F4: call [004013ACh] ; __vbaFreeObj
  loc_0049E7FA: mov var_4, 00000026h
  loc_0049E801: mov edx, arg_C
  loc_0049E804: mov var_78, edx
  loc_0049E807: mov var_80, 0000400Bh
  loc_0049E80E: mov eax, 00000010h
  loc_0049E813: call 0040C690h ; __vbaChkstk
  loc_0049E818: mov eax, esp
  loc_0049E81A: mov ecx, var_80
  loc_0049E81D: mov [eax], ecx
  loc_0049E81F: mov edx, var_7C
  loc_0049E822: mov [eax+00000004h], edx
  loc_0049E825: mov ecx, var_78
  loc_0049E828: mov [eax+00000008h], ecx
  loc_0049E82B: mov edx, var_74
  loc_0049E82E: mov [eax+0000000Ch], edx
  loc_0049E831: push 8001000Dh
  loc_0049E836: mov eax, arg_8
  loc_0049E839: mov ecx, [eax]
  loc_0049E83B: mov edx, arg_8
  loc_0049E83E: push edx
  loc_0049E83F: call [ecx+000003A8h]
  loc_0049E845: push eax
  loc_0049E846: lea eax, var_2C
  loc_0049E849: push eax
  loc_0049E84A: call [004010FCh] ; __vbaObjSet
  loc_0049E850: push eax
  loc_0049E851: call [0040137Ch] ; __vbaLateIdSt
  loc_0049E857: lea ecx, var_2C
  loc_0049E85A: call [004013ACh] ; __vbaFreeObj
  loc_0049E860: mov var_4, 00000028h
  loc_0049E867: mov ecx, arg_C
  loc_0049E86A: mov var_78, ecx
  loc_0049E86D: mov var_80, 0000400Bh
  loc_0049E874: mov eax, 00000010h
  loc_0049E879: call 0040C690h ; __vbaChkstk
  loc_0049E87E: mov edx, esp
  loc_0049E880: mov eax, var_80
  loc_0049E883: mov [edx], eax
  loc_0049E885: mov ecx, var_7C
  loc_0049E888: mov [edx+00000004h], ecx
  loc_0049E88B: mov eax, var_78
  loc_0049E88E: mov [edx+00000008h], eax
  loc_0049E891: mov ecx, var_74
  loc_0049E894: mov [edx+0000000Ch], ecx
  loc_0049E897: push 8001000Dh
  loc_0049E89C: mov edx, arg_8
  loc_0049E89F: mov eax, [edx]
  loc_0049E8A1: mov ecx, arg_8
  loc_0049E8A4: push ecx
  loc_0049E8A5: call [eax+0000037Ch]
  loc_0049E8AB: push eax
  loc_0049E8AC: lea edx, var_2C
  loc_0049E8AF: push edx
  loc_0049E8B0: call [004010FCh] ; __vbaObjSet
  loc_0049E8B6: push eax
  loc_0049E8B7: call [0040137Ch] ; __vbaLateIdSt
  loc_0049E8BD: lea ecx, var_2C
  loc_0049E8C0: call [004013ACh] ; __vbaFreeObj
  loc_0049E8C6: mov var_4, 0000002Ah
  loc_0049E8CD: mov eax, arg_C
  loc_0049E8D0: mov var_78, eax
  loc_0049E8D3: mov var_80, 0000400Bh
  loc_0049E8DA: mov eax, 00000010h
  loc_0049E8DF: call 0040C690h ; __vbaChkstk
  loc_0049E8E4: mov ecx, esp
  loc_0049E8E6: mov edx, var_80
  loc_0049E8E9: mov [ecx], edx
  loc_0049E8EB: mov eax, var_7C
  loc_0049E8EE: mov [ecx+00000004h], eax
  loc_0049E8F1: mov edx, var_78
  loc_0049E8F4: mov [ecx+00000008h], edx
  loc_0049E8F7: mov eax, var_74
  loc_0049E8FA: mov [ecx+0000000Ch], eax
  loc_0049E8FD: push 8001000Dh
  loc_0049E902: mov ecx, arg_8
  loc_0049E905: mov edx, [ecx]
  loc_0049E907: mov eax, arg_8
  loc_0049E90A: push eax
  loc_0049E90B: call [edx+0000038Ch]
  loc_0049E911: push eax
  loc_0049E912: lea ecx, var_2C
  loc_0049E915: push ecx
  loc_0049E916: call [004010FCh] ; __vbaObjSet
  loc_0049E91C: push eax
  loc_0049E91D: call [0040137Ch] ; __vbaLateIdSt
  loc_0049E923: lea ecx, var_2C
  loc_0049E926: call [004013ACh] ; __vbaFreeObj
  loc_0049E92C: mov var_4, 0000002Ch
  loc_0049E933: mov edx, arg_C
  loc_0049E936: mov var_78, edx
  loc_0049E939: mov var_80, 0000400Bh
  loc_0049E940: mov eax, 00000010h
  loc_0049E945: call 0040C690h ; __vbaChkstk
  loc_0049E94A: mov eax, esp
  loc_0049E94C: mov ecx, var_80
  loc_0049E94F: mov [eax], ecx
  loc_0049E951: mov edx, var_7C
  loc_0049E954: mov [eax+00000004h], edx
  loc_0049E957: mov ecx, var_78
  loc_0049E95A: mov [eax+00000008h], ecx
  loc_0049E95D: mov edx, var_74
  loc_0049E960: mov [eax+0000000Ch], edx
  loc_0049E963: push 8001000Dh
  loc_0049E968: mov eax, arg_8
  loc_0049E96B: mov ecx, [eax]
  loc_0049E96D: mov edx, arg_8
  loc_0049E970: push edx
  loc_0049E971: call [ecx+000003A4h]
  loc_0049E977: push eax
  loc_0049E978: lea eax, var_2C
  loc_0049E97B: push eax
  loc_0049E97C: call [004010FCh] ; __vbaObjSet
  loc_0049E982: push eax
  loc_0049E983: call [0040137Ch] ; __vbaLateIdSt
  loc_0049E989: lea ecx, var_2C
  loc_0049E98C: call [004013ACh] ; __vbaFreeObj
  loc_0049E992: mov var_4, 0000002Eh
  loc_0049E999: mov ecx, arg_C
  loc_0049E99C: mov var_78, ecx
  loc_0049E99F: mov var_80, 0000400Bh
  loc_0049E9A6: mov eax, 00000010h
  loc_0049E9AB: call 0040C690h ; __vbaChkstk
  loc_0049E9B0: mov edx, esp
  loc_0049E9B2: mov eax, var_80
  loc_0049E9B5: mov [edx], eax
  loc_0049E9B7: mov ecx, var_7C
  loc_0049E9BA: mov [edx+00000004h], ecx
  loc_0049E9BD: mov eax, var_78
  loc_0049E9C0: mov [edx+00000008h], eax
  loc_0049E9C3: mov ecx, var_74
  loc_0049E9C6: mov [edx+0000000Ch], ecx
  loc_0049E9C9: push 8001000Dh
  loc_0049E9CE: mov edx, arg_8
  loc_0049E9D1: mov eax, [edx]
  loc_0049E9D3: mov ecx, arg_8
  loc_0049E9D6: push ecx
  loc_0049E9D7: call [eax+00000394h]
  loc_0049E9DD: push eax
  loc_0049E9DE: lea edx, var_2C
  loc_0049E9E1: push edx
  loc_0049E9E2: call [004010FCh] ; __vbaObjSet
  loc_0049E9E8: push eax
  loc_0049E9E9: call [0040137Ch] ; __vbaLateIdSt
  loc_0049E9EF: lea ecx, var_2C
  loc_0049E9F2: call [004013ACh] ; __vbaFreeObj
  loc_0049E9F8: jmp 0049EBFAh
  loc_0049E9FD: mov var_4, 00000031h
  loc_0049EA04: mov edx, 0041D82Ch ; "Habilitar"
  loc_0049EA09: lea ecx, var_28
  loc_0049EA0C: call [004012B8h] ; __vbaStrCopy
  loc_0049EA12: mov edx, 00418510h ; "frmProgramacao"
  loc_0049EA17: lea ecx, var_24
  loc_0049EA1A: call [004012B8h] ; __vbaStrCopy
  loc_0049EA20: lea eax, var_28
  loc_0049EA23: push eax
  loc_0049EA24: lea ecx, var_24
  loc_0049EA27: push ecx
  loc_0049EA28: call 004D89D0h
  loc_0049EA2D: mov var_C8, eax
  loc_0049EA33: lea edx, var_28
  loc_0049EA36: push edx
  loc_0049EA37: lea eax, var_24
  loc_0049EA3A: push eax
  loc_0049EA3B: push 00000002h
  loc_0049EA3D: call [004012C8h] ; __vbaFreeStrList
  loc_0049EA43: add esp, 0000000Ch
  loc_0049EA46: mov ecx, var_C8
  loc_0049EA4C: mov var_E0, ecx
  loc_0049EA52: cmp var_E0, 00000003h
  loc_0049EA59: jz 0049EA7Fh
  loc_0049EA5B: cmp var_E0, 00000004h
  loc_0049EA62: jz 0049EBDAh
  loc_0049EA68: cmp var_E0, 00000005h
  loc_0049EA6F: jz 0049EBEBh
  loc_0049EA75: jmp 0049EBFAh
  loc_0049EA7A: jmp 0049EBFAh
  loc_0049EA7F: mov var_4, 00000033h
  loc_0049EA86: call [004012DCh] ; rtcErrObj
  loc_0049EA8C: push eax
  loc_0049EA8D: lea edx, var_30
  loc_0049EA90: push edx
  loc_0049EA91: call [004010FCh] ; __vbaObjSet
  loc_0049EA97: mov var_C0, eax
  loc_0049EA9D: mov var_68, 80020004h
  loc_0049EAA4: mov var_70, 0000000Ah
  loc_0049EAAB: mov var_58, 80020004h
  loc_0049EAB2: mov var_60, 0000000Ah
  loc_0049EAB9: mov var_48, 80020004h
  loc_0049EAC0: mov var_50, 0000000Ah
  loc_0049EAC7: mov var_38, 80020004h
  loc_0049EACE: mov var_40, 0000000Ah
  loc_0049EAD5: call [004012DCh] ; rtcErrObj
  loc_0049EADB: push eax
  loc_0049EADC: lea eax, var_2C
  loc_0049EADF: push eax
  loc_0049EAE0: call [004010FCh] ; __vbaObjSet
  loc_0049EAE6: mov var_B8, eax
  loc_0049EAEC: lea ecx, var_B4
  loc_0049EAF2: push ecx
  loc_0049EAF3: mov edx, var_B8
  loc_0049EAF9: mov eax, [edx]
  loc_0049EAFB: mov ecx, var_B8
  loc_0049EB01: push ecx
  loc_0049EB02: call [eax+0000001Ch]
  loc_0049EB05: fnclex
  loc_0049EB07: mov var_BC, eax
  loc_0049EB0D: cmp var_BC, 00000000h
  loc_0049EB14: jge 0049EB39h
  loc_0049EB16: push 0000001Ch
  loc_0049EB18: push 004188D4h
  loc_0049EB1D: mov edx, var_B8
  loc_0049EB23: push edx
  loc_0049EB24: mov eax, var_BC
  loc_0049EB2A: push eax
  loc_0049EB2B: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049EB31: mov var_E4, eax
  loc_0049EB37: jmp 0049EB43h
  loc_0049EB39: mov var_E4, 00000000h
  loc_0049EB43: lea ecx, var_70
  loc_0049EB46: push ecx
  loc_0049EB47: lea edx, var_60
  loc_0049EB4A: push edx
  loc_0049EB4B: lea eax, var_50
  loc_0049EB4E: push eax
  loc_0049EB4F: lea ecx, var_40
  loc_0049EB52: push ecx
  loc_0049EB53: mov edx, var_B4
  loc_0049EB59: push edx
  loc_0049EB5A: mov eax, var_C0
  loc_0049EB60: mov ecx, [eax]
  loc_0049EB62: mov edx, var_C0
  loc_0049EB68: push edx
  loc_0049EB69: call [ecx+00000044h]
  loc_0049EB6C: fnclex
  loc_0049EB6E: mov var_C4, eax
  loc_0049EB74: cmp var_C4, 00000000h
  loc_0049EB7B: jge 0049EBA0h
  loc_0049EB7D: push 00000044h
  loc_0049EB7F: push 004188D4h
  loc_0049EB84: mov eax, var_C0
  loc_0049EB8A: push eax
  loc_0049EB8B: mov ecx, var_C4
  loc_0049EB91: push ecx
  loc_0049EB92: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049EB98: mov var_E8, eax
  loc_0049EB9E: jmp 0049EBAAh
  loc_0049EBA0: mov var_E8, 00000000h
  loc_0049EBAA: lea edx, var_30
  loc_0049EBAD: push edx
  loc_0049EBAE: lea eax, var_2C
  loc_0049EBB1: push eax
  loc_0049EBB2: push 00000002h
  loc_0049EBB4: call [00401058h] ; __vbaFreeObjList
  loc_0049EBBA: add esp, 0000000Ch
  loc_0049EBBD: lea ecx, var_70
  loc_0049EBC0: push ecx
  loc_0049EBC1: lea edx, var_60
  loc_0049EBC4: push edx
  loc_0049EBC5: lea eax, var_50
  loc_0049EBC8: push eax
  loc_0049EBC9: lea ecx, var_40
  loc_0049EBCC: push ecx
  loc_0049EBCD: push 00000004h
  loc_0049EBCF: call [0040104Ch] ; __vbaFreeVarList
  loc_0049EBD5: add esp, 00000014h
  loc_0049EBD8: jmp 0049EBFAh
  loc_0049EBDA: mov var_4, 00000035h
  loc_0049EBE1: push FFFFFFFEh
  loc_0049EBE3: call [0040107Ch] ; __vbaResume
  loc_0049EBE9: jmp 0049EBFAh
  loc_0049EBEB: mov var_4, 00000037h
  loc_0049EBF2: push FFFFFFFFh
  loc_0049EBF4: call [0040107Ch] ; __vbaResume
  loc_0049EBFA: call [004010E0h] ; __vbaExitProc
  loc_0049EC00: push 0049EC4Ah
  loc_0049EC05: jmp 0049EC49h
  loc_0049EC07: lea edx, var_28
  loc_0049EC0A: push edx
  loc_0049EC0B: lea eax, var_24
  loc_0049EC0E: push eax
  loc_0049EC0F: push 00000002h
  loc_0049EC11: call [004012C8h] ; __vbaFreeStrList
  loc_0049EC17: add esp, 0000000Ch
  loc_0049EC1A: lea ecx, var_30
  loc_0049EC1D: push ecx
  loc_0049EC1E: lea edx, var_2C
  loc_0049EC21: push edx
  loc_0049EC22: push 00000002h
  loc_0049EC24: call [00401058h] ; __vbaFreeObjList
  loc_0049EC2A: add esp, 0000000Ch
  loc_0049EC2D: lea eax, var_70
  loc_0049EC30: push eax
  loc_0049EC31: lea ecx, var_60
  loc_0049EC34: push ecx
  loc_0049EC35: lea edx, var_50
  loc_0049EC38: push edx
  loc_0049EC39: lea eax, var_40
  loc_0049EC3C: push eax
  loc_0049EC3D: push 00000004h
  loc_0049EC3F: call [0040104Ch] ; __vbaFreeVarList
  loc_0049EC45: add esp, 00000014h
  loc_0049EC48: ret
  loc_0049EC49: ret
  loc_0049EC4A: xor eax, eax
  loc_0049EC4C: mov ecx, var_20
  loc_0049EC4F: mov fs:[00000000h], ecx
  loc_0049EC56: pop edi
  loc_0049EC57: pop esi
  loc_0049EC58: pop ebx
  loc_0049EC59: mov esp, ebp
  loc_0049EC5B: pop ebp
  loc_0049EC5C: retn 0008h
End Sub

Private Sub Proc_10_18_49EC60() '49EC60
  loc_0049EC60: push ebp
  loc_0049EC61: mov ebp, esp
  loc_0049EC63: sub esp, 00000008h
  loc_0049EC66: push 0040C696h ; __vbaExceptHandler
  loc_0049EC6B: mov eax, fs:[00000000h]
  loc_0049EC71: push eax
  loc_0049EC72: mov fs:[00000000h], esp
  loc_0049EC79: sub esp, 000000A8h
  loc_0049EC7F: push ebx
  loc_0049EC80: push esi
  loc_0049EC81: push edi
  loc_0049EC82: mov var_8, esp
  loc_0049EC85: mov var_4, 00405528h
  loc_0049EC8C: xor esi, esi
  loc_0049EC8E: lea eax, var_2C
  loc_0049EC91: push esi
  loc_0049EC92: push 00000007h
  loc_0049EC94: push 00000001h
  loc_0049EC96: push esi
  loc_0049EC97: push eax
  loc_0049EC98: push 00000010h
  loc_0049EC9A: push 00000880h
  loc_0049EC9F: mov var_14, esi
  loc_0049ECA2: mov var_18, esi
  loc_0049ECA5: mov var_28, esi
  loc_0049ECA8: mov var_2C, esi
  loc_0049ECAB: mov var_3C, esi
  loc_0049ECAE: mov var_4C, esi
  loc_0049ECB1: mov var_5C, esi
  loc_0049ECB4: mov var_6C, esi
  loc_0049ECB7: mov var_7C, esi
  loc_0049ECBA: mov var_8C, esi
  loc_0049ECC0: mov var_9C, esi
  loc_0049ECC6: mov var_AC, esi
  loc_0049ECCC: call [004011E0h] ; __vbaRedim
  loc_0049ECD2: mov eax, var_2C
  loc_0049ECD5: mov var_34, 0041C9D4h ; "rsGrid"
  loc_0049ECDC: mov var_3C, 00000008h
  loc_0049ECE3: add esp, 0000001Ch
  loc_0049ECE6: mov ecx, [eax+00000014h]
  loc_0049ECE9: lea edx, var_3C
  loc_0049ECEC: shl ecx, 04h
  loc_0049ECEF: mov edi, ecx
  loc_0049ECF1: mov ecx, [eax+0000000Ch]
  loc_0049ECF4: sub ecx, edi
  loc_0049ECF6: mov edi, [00401330h] ; __vbaVarCopy
  loc_0049ECFC: call edi
  loc_0049ECFE: mov ebx, arg_8
  loc_0049ED01: mov edx, [ebx+00000034h]
  loc_0049ED04: lea eax, [ebx+00000034h]
  loc_0049ED07: mov var_B4, eax
  loc_0049ED0D: lea eax, var_14
  loc_0049ED10: push edx
  loc_0049ED11: push eax
  loc_0049ED12: call [00401108h] ; __vbaObjSetAddref
  loc_0049ED18: mov eax, var_2C
  loc_0049ED1B: lea ecx, var_14
  loc_0049ED1E: mov var_44, ecx
  loc_0049ED21: mov var_4C, 00004009h
  loc_0049ED28: mov ecx, [eax+00000014h]
  loc_0049ED2B: lea edx, var_4C
  loc_0049ED2E: shl ecx, 04h
  loc_0049ED31: mov var_B8, ecx
  loc_0049ED37: mov ecx, [eax+0000000Ch]
  loc_0049ED3A: mov eax, var_B8
  loc_0049ED40: sub ecx, eax
  loc_0049ED42: add ecx, 00000010h
  loc_0049ED45: call [00401168h] ; __vbaVarZero
  loc_0049ED4B: mov eax, var_2C
  loc_0049ED4E: mov ecx, 00000002h
  loc_0049ED53: mov var_54, 0041D664h ; "Fl_Definir"
  loc_0049ED5A: mov var_5C, 00000008h
  loc_0049ED61: sub ecx, [eax+00000014h]
  loc_0049ED64: lea edx, var_5C
  loc_0049ED67: shl ecx, 04h
  loc_0049ED6A: add ecx, [eax+0000000Ch]
  loc_0049ED6D: call edi
  loc_0049ED6F: mov eax, var_2C
  loc_0049ED72: lea ecx, [ebx+00000038h]
  loc_0049ED75: mov var_64, ecx
  loc_0049ED78: mov ecx, 00000003h
  loc_0049ED7D: mov var_6C, 0000400Bh
  loc_0049ED84: sub ecx, [eax+00000014h]
  loc_0049ED87: lea edx, var_6C
  loc_0049ED8A: shl ecx, 04h
  loc_0049ED8D: add ecx, [eax+0000000Ch]
  loc_0049ED90: call [00401168h] ; __vbaVarZero
  loc_0049ED96: mov var_74, 0041D2C4h ; "Qt_Rodada"
  loc_0049ED9D: mov var_7C, 00000008h
  loc_0049EDA4: mov eax, var_2C
  loc_0049EDA7: mov ecx, 00000004h
  loc_0049EDAC: lea edx, var_7C
  loc_0049EDAF: sub ecx, [eax+00000014h]
  loc_0049EDB2: shl ecx, 04h
  loc_0049EDB5: add ecx, [eax+0000000Ch]
  loc_0049EDB8: call edi
  loc_0049EDBA: mov eax, var_2C
  loc_0049EDBD: lea edx, [ebx+0000003Ah]
  loc_0049EDC0: mov ecx, 00000005h
  loc_0049EDC5: mov var_84, edx
  loc_0049EDCB: mov var_8C, 00004002h
  loc_0049EDD5: sub ecx, [eax+00000014h]
  loc_0049EDD8: lea edx, var_8C
  loc_0049EDDE: shl ecx, 04h
  loc_0049EDE1: add ecx, [eax+0000000Ch]
  loc_0049EDE4: call [00401168h] ; __vbaVarZero
  loc_0049EDEA: mov eax, var_2C
  loc_0049EDED: mov ecx, 00000006h
  loc_0049EDF2: mov var_94, 0041D850h ; "qryInsereProgramacao"
  loc_0049EDFC: mov var_9C, 00000008h
  loc_0049EE06: sub ecx, [eax+00000014h]
  loc_0049EE09: lea edx, var_9C
  loc_0049EE0F: shl ecx, 04h
  loc_0049EE12: add ecx, [eax+0000000Ch]
  loc_0049EE15: call edi
  loc_0049EE17: mov eax, [ebx+0000003Ch]
  loc_0049EE1A: add ebx, 0000003Ch
  loc_0049EE1D: lea ecx, var_18
  loc_0049EE20: push eax
  loc_0049EE21: push ecx
  loc_0049EE22: call [00401108h] ; __vbaObjSetAddref
  loc_0049EE28: mov eax, var_2C
  loc_0049EE2B: lea edx, var_18
  loc_0049EE2E: mov var_A4, edx
  loc_0049EE34: mov var_AC, 00004009h
  loc_0049EE3E: mov edi, [eax+00000014h]
  loc_0049EE41: mov ecx, 00000007h
  loc_0049EE46: sub ecx, edi
  loc_0049EE48: mov edi, [eax+0000000Ch]
  loc_0049EE4B: shl ecx, 04h
  loc_0049EE4E: lea edx, var_AC
  loc_0049EE54: add ecx, edi
  loc_0049EE56: call [00401168h] ; __vbaVarZero
  loc_0049EE5C: lea eax, var_2C
  loc_0049EE5F: lea ecx, var_28
  loc_0049EE62: push eax
  loc_0049EE63: push ecx
  loc_0049EE64: call [004011F8h] ; rtcArray
  loc_0049EE6A: mov edx, var_14
  loc_0049EE6D: mov edi, [0040135Ch] ; __vbaCastObj
  loc_0049EE73: push 00419CBCh
  loc_0049EE78: push edx
  loc_0049EE79: call edi
  loc_0049EE7B: push eax
  loc_0049EE7C: mov eax, var_B4
  loc_0049EE82: push eax
  loc_0049EE83: call [004010FCh] ; __vbaObjSet
  loc_0049EE89: mov ecx, var_18
  loc_0049EE8C: push 0041C3D0h
  loc_0049EE91: push ecx
  loc_0049EE92: call edi
  loc_0049EE94: push eax
  loc_0049EE95: push ebx
  loc_0049EE96: call [004010FCh] ; __vbaObjSet
  loc_0049EE9C: lea edx, var_2C
  loc_0049EE9F: push edx
  loc_0049EEA0: push esi
  loc_0049EEA1: call [00401154h] ; __vbaErase
  loc_0049EEA7: lea edx, var_28
  loc_0049EEAA: mov ecx, 004DC038h
  loc_0049EEAF: call [00401028h] ; __vbaVarMove
  loc_0049EEB5: lea eax, var_18
  loc_0049EEB8: lea ecx, var_14
  loc_0049EEBB: push eax
  loc_0049EEBC: push ecx
  loc_0049EEBD: push 00000002h
  loc_0049EEBF: call [00401058h] ; __vbaFreeObjList
  loc_0049EEC5: add esp, 0000000Ch
  loc_0049EEC8: push 0049EEF9h
  loc_0049EECD: jmp 0049EEF8h
  loc_0049EECF: lea edx, var_18
  loc_0049EED2: lea eax, var_14
  loc_0049EED5: push edx
  loc_0049EED6: push eax
  loc_0049EED7: push 00000002h
  loc_0049EED9: call [00401058h] ; __vbaFreeObjList
  loc_0049EEDF: add esp, 0000000Ch
  loc_0049EEE2: lea ecx, var_28
  loc_0049EEE5: call [00401034h] ; __vbaFreeVar
  loc_0049EEEB: lea ecx, var_2C
  loc_0049EEEE: push ecx
  loc_0049EEEF: push 00000000h
  loc_0049EEF1: call [004010C4h] ; __vbaAryDestruct
  loc_0049EEF7: ret
  loc_0049EEF8: ret
  loc_0049EEF9: mov ecx, var_10
  loc_0049EEFC: pop edi
  loc_0049EEFD: pop esi
  loc_0049EEFE: xor eax, eax
  loc_0049EF00: mov fs:[00000000h], ecx
  loc_0049EF07: pop ebx
  loc_0049EF08: mov esp, ebp
  loc_0049EF0A: pop ebp
  loc_0049EF0B: retn 0004h
End Sub
