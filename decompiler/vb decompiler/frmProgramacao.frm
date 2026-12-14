VERSION 5.00
Begin VB.Form frmProgramacao 'Offset: 0003B13E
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
  Begin SSPanel SSPanel1 'Offset: 0003B1A3
    Left = 0
    Top = 0
    Width = 6615
    Height = 5775
    Tag = "F=0"
    TabIndex = 5
    Begin TDBDate txtDataInicio 'Offset: 0003B233
      Left = 120
      Top = 240
      Width = 1305
      Height = 300
      TabIndex = 0
    End
    Begin SSCommand cmdVisualizar 'Offset: 0003B580
      Left = 5520
      Top = 75
      Width = 1095
      Height = 450
      TabIndex = 4
    End
  End
End
Begin TDBTime txtHoraInicio 'Offset: 0003B61B
  Left = 1440
  Top = 240
  Width = 1095
  Height = 300
  TabIndex = 1
End
Begin TDBTime txtHoraFim 'Offset: 0003B81E
  Left = 4200
  Top = 240
  Width = 1095
  Height = 300
  TabIndex = 3
End
Begin TDBNumber txtVl_Cartela 'Offset: 0003BA1E
  Left = 1440
  Top = 720
  Width = 1620
  Height = 315
  TabIndex = 9
  Verb = 14416
  ObjectVerbs = "frmProgramacao.frx":0
End
Begin TDBNumber txtQt_BolaMaxima 'Offset: 0003BCE9
  Left = 4800
  Top = 720
  Width = 1620
  Height = 315
  TabIndex = 13
  Verb = 14416
  ObjectVerbs = "frmProgramacao.frx":26E
End
Begin TDBNumber txtVl_Serie 'Offset: 0003BF9E
  Left = 1440
  Top = 1080
  Width = 1620
  Height = 315
  TabIndex = 10
  Verb = 14416
  ObjectVerbs = "frmProgramacao.frx":4DC
End
Begin TDBNumber txtVl_Linha 'Offset: 0003C265
  Left = 1440
  Top = 1440
  Width = 1620
  Height = 315
  TabIndex = 11
  Verb = 14416
  ObjectVerbs = "frmProgramacao.frx":74A
End
Begin SSOleDBCombo cboTipoRodada 'Offset: 0003C52C
  Left = 4800
  Top = 1080
  Width = 1620
  Height = 315
  Tag = "SSDBCombo"
  TabIndex = 14
End
Begin SSOleDBCombo cboTipoSerie 'Offset: 0003C75C
  Left = 4800
  Top = 1440
  Width = 1620
  Height = 315
  Tag = "SSOleDBCombo"
  TabIndex = 15
End
Begin TDBNumber txtVl_Bingo 'Offset: 0003C97F
  Left = 1440
  Top = 1800
  Width = 1620
  Height = 315
  TabIndex = 12
  Verb = 14416
  ObjectVerbs = "frmProgramacao.frx":9B8
End
Begin TDBNumber txtQt_CartJogador 'Offset: 0003CC46
  Left = 4800
  Top = 1800
  Width = 1620
  Height = 315
  TabIndex = 16
  Verb = 14416
  ObjectVerbs = "frmProgramacao.frx":C26
End
Begin SSCommand cmdProcessar 'Offset: 0003CF05
  Left = 5640
  Top = 2520
  Width = 975
  Height = 375
  TabIndex = 17
End
Begin TDBNumber txtIntervalo 'Offset: 0003CFAD
  Left = 4800
  Top = 2250
  Width = 735
  Height = 300
  TabIndex = 18
End
  Begin TDBTime txtHr_Inicio 'Offset: 0003D1D5
    Left = 2280
    Top = 2280
    Width = 1095
    Height = 300
    TabIndex = 19
  End
  Begin TDBTime txtHr_Fim 'Offset: 0003D3D7
    Left = 2280
    Top = 2640
    Width = 1095
    Height = 300
    TabIndex = 20
  End
  Begin TDBGrid grd 'Offset: 0003D5D6
    Left = 0
    Top = 3000
    Width = 6615
    Height = 2175
    Tag = "TDBGrid"
    TabIndex = 32
  End
  Begin SSCommand cmdFechar 'Offset: 0004319C
    Left = 6120
    Top = 5280
    Width = 450
    Height = 375
    TabIndex = 33
  End
  Begin SSCommand cmdAtualizar 'Offset: 0004353D
    Left = 5640
    Top = 5280
    Width = 450
    Height = 375
    TabIndex = 34
  End
  Begin TDBDate txtDataFim 'Offset: 00043BE7
    Left = 2880
    Top = 240
    Width = 1305
    Height = 300
    TabIndex = 2
  End
  Begin TDBDate txtDt_Inicio 'Offset: 00043F31
    Left = 960
    Top = 2280
    Width = 1305
    Height = 300
    TabIndex = 37
  End
  Begin TDBDate txtDt_Fim 'Offset: 0004427D
    Left = 960
    Top = 2640
    Width = 1305
    Height = 300
    TabIndex = 38
  End
  Begin SSCommand cmdChecaInconsistencia 'Offset: 000445C6
    Left = 2160
    Top = 5415
    Width = 2415
    Height = 255
    TabIndex = 39
  End
  Begin SSCommand cmdApagar 'Offset: 00044685
    Left = 120
    Top = 5280
    Width = 450
    Height = 375
    TabIndex = 40
  End
  Begin Label lblQtInconsistencias 'Offset: 00044D43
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
  Begin Line Line1 'Offset: 00044DAA
    X1 = 0
    Y1 = 600
    X2 = 6600
    Y2 = 600
    BorderWidth = 2
  End
  Begin Label Label15 'Offset: 00044DD1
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
  Begin Label lblQt_Rodada 'Offset: 00044E13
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
  Begin Line Line2 'Offset: 00044E65
    X1 = 120
    Y1 = 2160
    X2 = 6420
    Y2 = 2160
  End
  Begin Label Label5 'Offset: 00044E89
    Caption = "Valor da Cartela"
    Left = 120
    Top = 720
    Width = 1215
    Height = 255
    TabIndex = 31
    BackStyle = 0 'Transparent
  End
  Begin Label Label11 'Offset: 00044EBC
    Caption = "Qt. Bola Máxima"
    Left = 3480
    Top = 720
    Width = 1215
    Height = 255
    TabIndex = 30
    BackStyle = 0 'Transparent
  End
  Begin Label Label6 'Offset: 00044EEF
    Caption = "Valor da Série"
    Left = 120
    Top = 1080
    Width = 1095
    Height = 255
    TabIndex = 29
    BackStyle = 0 'Transparent
  End
  Begin Label Label7 'Offset: 00044F20
    Caption = "Valor da Linha"
    Left = 120
    Top = 1440
    Width = 1095
    Height = 255
    TabIndex = 28
    BackStyle = 0 'Transparent
  End
  Begin Label Label4 'Offset: 00044F51
    Caption = "Tipo da Rodada"
    Left = 3480
    Top = 1080
    Width = 1215
    Height = 255
    TabIndex = 27
    BackStyle = 0 'Transparent
  End
  Begin Label Label12 'Offset: 00044F82
    Caption = "Tipo da Série"
    Left = 3480
    Top = 1440
    Width = 1215
    Height = 255
    TabIndex = 26
    BackStyle = 0 'Transparent
  End
  Begin Label Label8 'Offset: 00044FB3
    Caption = "Valor do Bingo"
    Left = 120
    Top = 1800
    Width = 1095
    Height = 255
    TabIndex = 25
    BackStyle = 0 'Transparent
  End
  Begin Label Label13 'Offset: 00044FE4
    Caption = "Qt. Cart. Jogador"
    Left = 3480
    Top = 1800
    Width = 1215
    Height = 255
    TabIndex = 24
    BackStyle = 0 'Transparent
  End
  Begin Label Label2 'Offset: 00045019
    Caption = "Hora Inicial"
    Left = 120
    Top = 2320
    Width = 855
    Height = 255
    TabIndex = 23
    BackStyle = 0 'Transparent
  End
  Begin Label Label3 'Offset: 00045048
    Caption = "Intervalo  a  cada                    minutos"
    Left = 3480
    Top = 2280
    Width = 3015
    Height = 255
    TabIndex = 22
    BackStyle = 0 'Transparent
  End
  Begin Label Label9 'Offset: 00045098
    Caption = "Hora Final"
    Left = 120
    Top = 2700
    Width = 855
    Height = 255
    TabIndex = 21
    BackStyle = 0 'Transparent
  End
  Begin Label Label14 'Offset: 000450C5
    Caption = "Hora Inicial"
    Left = 2040
    Top = 0
    Width = 855
    Height = 255
    Visible = 0   'False
    TabIndex = 8
    BackStyle = 0 'Transparent
  End
  Begin Label Label10 'Offset: 000450F7
    Caption = "Hora Final"
    Left = 3000
    Top = 30
    Width = 855
    Height = 255
    Visible = 0   'False
    TabIndex = 7
    BackStyle = 0 'Transparent
  End
  Begin Label Label1 'Offset: 00045127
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
  Dim var_B8 As Me
  Dim var_30 As Me
  loc_0049B7F9: var_14 = &H405008
  loc_0049B812: var_C = 0
  loc_0049B825: var_4 = 1
  loc_0049B82C: var_4 = 2
  loc_0049B835: On Error Resume Next
  loc_0049B83B: var_4 = 4
  loc_0049B84F: Call frmProgramacao.)
  loc_0049B862: If var_B8 >= 0 Then GoTo loc_0049B887
  loc_0049B885: GoTo loc_0049B891
  loc_0049B887: var_E0 = 0
  loc_0049B891: GoTo loc_0049BA93
  loc_0049B896: var_4 = 7
  loc_0049B8A5: var_28 = "txtVl_Serie_KeyPress"
  loc_0049B8B3: var_24 = "frmProgramacao"
  loc_0049B8C1: Proc_004D89D0(var_24, var_28, ecx)
  loc_0049B8C6: var_C8 = Proc_004D89D0(var_24, var_28, ecx)
  loc_0049B8E5: var_E4 = Proc_004D89D0(var_24, var_28, ecx)
  loc_0049B8F2: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0049B918
  loc_0049B8FB: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0049BA73
  loc_0049B908: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0049BA84
  loc_0049B91F: call Err(0041CE4Ch, 0000072Ch, arg_C, 00000001h)
  loc_0049B92A: Set var_30 = Err(0041CE4Ch, 0000072Ch, arg_C, 00000001h)
  loc_0049B930: var_C0 = var_30
  loc_0049B936: var_68 = 80020004h
  loc_0049B93D: var_70 = 10
  loc_0049B944: var_58 = 80020004h
  loc_0049B94B: var_60 = 10
  loc_0049B952: var_48 = 80020004h
  loc_0049B959: var_50 = 10
  loc_0049B960: var_38 = 80020004h
  loc_0049B967: var_40 = 10
  loc_0049B96E: call Err
  loc_0049B97F: var_B8 = Err
  loc_0049B99B: Me.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_0049B9A0: var_BC = var_B8
  loc_0049B9AD: If var_B8 >= 0 Then GoTo loc_0049B9D2
  loc_0049B9CA: var_E8 = var_B8
  loc_0049B9D0: GoTo loc_0049B9DC
  loc_0049B9D2: var_E8 = 0
  loc_0049B9DC: 
  loc_0049BA02: Me = var_B4
  loc_0049BA07: var_C4 = var_30
  loc_0049BA14: If var_30 >= 0 Then GoTo loc_0049BA39
  loc_0049BA31: var_EC = var_30
  loc_0049BA37: GoTo loc_0049BA43
  loc_0049BA39: var_EC = 0
  loc_0049BA43: 
  loc_0049BA71: GoTo loc_0049BA93
  loc_0049BA73: var_4 = 11
  loc_0049BA7C: Resume
  loc_0049BA82: GoTo loc_0049BA93
  loc_0049BA84: var_4 = 13
  loc_0049BA8D: Resume
  loc_0049BA93: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_0049BA9E: GoTo loc_0049BAE2
  loc_0049BAE1: Exit Sub
  loc_0049BAE2: Exit Sub
End Sub

Private Sub txtVl_Linha_UnknownEvent_11 '49B490
  Dim var_B8 As Me
  Dim var_30 As Me
  loc_0049B4B9: var_14 = &H404F68
  loc_0049B4D2: var_C = 0
  loc_0049B4E5: var_4 = 1
  loc_0049B4EC: var_4 = 2
  loc_0049B4F5: On Error Resume Next
  loc_0049B4FB: var_4 = 4
  loc_0049B50F: Call frmProgramacao.)
  loc_0049B522: If var_B8 >= 0 Then GoTo loc_0049B547
  loc_0049B545: GoTo loc_0049B551
  loc_0049B547: var_E0 = 0
  loc_0049B551: GoTo loc_0049B753
  loc_0049B556: var_4 = 7
  loc_0049B565: var_28 = "txtVl_Linha_KeyPress"
  loc_0049B573: var_24 = "frmProgramacao"
  loc_0049B581: Proc_004D89D0(var_24, var_28, ecx)
  loc_0049B586: var_C8 = Proc_004D89D0(var_24, var_28, ecx)
  loc_0049B5A5: var_E4 = Proc_004D89D0(var_24, var_28, ecx)
  loc_0049B5B2: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0049B5D8
  loc_0049B5BB: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0049B733
  loc_0049B5C8: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0049B744
  loc_0049B5DF: call Err(0041CE4Ch, 0000072Ch, arg_C, 00000001h)
  loc_0049B5EA: Set var_30 = Err(0041CE4Ch, 0000072Ch, arg_C, 00000001h)
  loc_0049B5F0: var_C0 = var_30
  loc_0049B5F6: var_68 = 80020004h
  loc_0049B5FD: var_70 = 10
  loc_0049B604: var_58 = 80020004h
  loc_0049B60B: var_60 = 10
  loc_0049B612: var_48 = 80020004h
  loc_0049B619: var_50 = 10
  loc_0049B620: var_38 = 80020004h
  loc_0049B627: var_40 = 10
  loc_0049B62E: call Err
  loc_0049B63F: var_B8 = Err
  loc_0049B65B: Me.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_0049B660: var_BC = var_B8
  loc_0049B66D: If var_B8 >= 0 Then GoTo loc_0049B692
  loc_0049B68A: var_E8 = var_B8
  loc_0049B690: GoTo loc_0049B69C
  loc_0049B692: var_E8 = 0
  loc_0049B69C: 
  loc_0049B6C2: Me = var_B4
  loc_0049B6C7: var_C4 = var_30
  loc_0049B6D4: If var_30 >= 0 Then GoTo loc_0049B6F9
  loc_0049B6F1: var_EC = var_30
  loc_0049B6F7: GoTo loc_0049B703
  loc_0049B6F9: var_EC = 0
  loc_0049B703: 
  loc_0049B731: GoTo loc_0049B753
  loc_0049B733: var_4 = 11
  loc_0049B73C: Resume
  loc_0049B742: GoTo loc_0049B753
  loc_0049B744: var_4 = 13
  loc_0049B74D: Resume
  loc_0049B753: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_0049B75E: GoTo loc_0049B7A2
  loc_0049B7A1: Exit Sub
  loc_0049B7A2: Exit Sub
End Sub

Private Sub cmdApagar_UnknownEvent_9 '490F00
  Dim var_2C As SSCommand
  loc_00490F29: var_14 = &H403EB8
  loc_00490F42: var_C = 0
  loc_00490F55: var_4 = 1
  loc_00490F5C: var_4 = 2
  loc_00490F65: On Error Resume Next
  loc_00490F6B: var_4 = 4
  loc_00490F72: call Beep(00000001h, edi, esi, ebx)
  loc_00490F78: var_4 = 6
  loc_00490F7F: var_68 = 80020004h
  loc_00490F86: var_70 = 10
  loc_00490F8D: var_58 = 80020004h
  loc_00490F94: var_60 = 10
  loc_00490F9B: var_88 = "Programação Diária"
  loc_00490FA5: var_90 = 8
  loc_00490FBE: var_78 = "Confirma exclusão da programação ?"
  loc_00490FC5: var_80 = 8
  loc_00490FED: MsgBox 8, 292, 8, 10, 10
  loc_00490FF8: setz cl
  loc_00491028: If word ptr var_C8 = 0 Then GoTo loc_00491172
  loc_0049102E: var_4 = 8
  loc_00491035: var_90 = 0
  loc_00491046: call __vbaDateVar(8, 10)
  loc_0049104C: fstp real8 ptr var_C4
  loc_00491052: var_80 = 0
  loc_0049105D: call __vbaDateVar(8)
  loc_00491063: fstp real8 ptr var_BC
  loc_00491080: frmProgramacao.Proc_10_16_49BB10(Me, var_BC)
  loc_00491086: var_4 = 10
  loc_004910A7: var_C8 = var_2C
  loc_004910C1: Unknown_VTable_Call[ecx+54h]
  loc_004910D3: If var_CC >= 0 Then GoTo loc_004910F8
  loc_004910F0: var_F0 = var_C8
  loc_004910F6: GoTo loc_00491102
  loc_004910F8: var_F0 = 0
  loc_00491102: 
  loc_0049110B: var_4 = 12
  loc_00491112: var_78 = FFFFFFFFh
  loc_00491119: var_80 = 11
  loc_00491163: var_2C.AutoSize
  loc_00491172: GoTo loc_00491374
  loc_00491177: var_4 = &H11
  loc_00491186: var_28 = "cmdApagar_Click"
  loc_00491194: var_24 = "frmProgramacao"
  loc_004911A2: Proc_004D89D0(var_28, edx, var_24)
  loc_004911A7: var_D8 = Proc_004D89D0(var_28, edx, var_24)
  loc_004911C6: var_F4 = Proc_004D89D0(var_28, edx, var_24)
  loc_004911D3: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_004911F9
  loc_004911DC: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_00491354
  loc_004911E9: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_00491365
  loc_00491200: call Err(00419F6Ch, 00000054h, var_C8, 00418F58h)
  loc_0049120B: Set var_30 = Err(00419F6Ch, 00000054h, var_C8, 00418F58h)
  loc_00491211: var_D0 = var_30
  loc_00491217: var_68 = 80020004h
  loc_0049121E: var_70 = 10
  loc_00491225: var_58 = 80020004h
  loc_0049122C: var_60 = 10
  loc_00491233: var_48 = 80020004h
  loc_0049123A: var_50 = 10
  loc_00491241: var_38 = 80020004h
  loc_00491248: var_40 = 10
  loc_0049124F: call Err
  loc_00491260: var_C8 = Err
  loc_0049127C: Unknown_VTable_Call[eax+1Ch]
  loc_0049128E: If var_CC >= 0 Then GoTo loc_004912B3
  loc_004912AB: var_F8 = var_CC
  loc_004912B1: GoTo loc_004912BD
  loc_004912B3: var_F8 = 0
  loc_004912BD: 
  loc_004912E3: Unknown_VTable_Call[ecx+44h]
  loc_004912F5: If var_D4 >= 0 Then GoTo loc_0049131A
  loc_00491312: var_FC = var_30
  loc_00491318: GoTo loc_00491324
  loc_0049131A: var_FC = 0
  loc_00491324: 
  loc_00491352: GoTo loc_00491374
  loc_00491354: var_4 = &H15
  loc_0049135D: Resume
  loc_00491363: GoTo loc_00491374
  loc_00491365: var_4 = &H17
  loc_0049136E: Resume
  loc_00491374: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, var_30, var_30, 004188D4h)
  loc_00491380: GoTo loc_004913C4
  loc_004913C3: Exit Sub
  loc_004913C4: Exit Sub
End Sub

Private Sub cmdProcessar_UnknownEvent_9 '494DD0
  Dim  As DataObject
  loc_00494DF9: var_14 = &H404408
  loc_00494E12: var_C = 0
  loc_00494E25: var_4 = 1
  loc_00494E2C: var_4 = 2
  loc_00494E35: On Error Resume Next
  loc_00494E3B: var_4 = 5
  loc_00494E42: var_C4 = &H41961C
  loc_00494E4C: var_CC = 8
  loc_00494E6E: Set var_44 = var_44
  loc_00494E79: SSCommand.DispID_A
  loc_00494EAD: Set var_48 = Me
  loc_00494EB8: SSCommand.DispID_A
  loc_00494ED0: call __vbaDateVar(0 & &H41961C, 00000000h, var_58 & &H41961C, 00000000h, 00000000h, 00000001h)
  loc_00494ED6: fstp real8 ptr var_30
  loc_00494F0A: var_4 = 7
  loc_00494F11: var_C4 = &H41961C
  loc_00494F1B: var_CC = 8
  loc_00494F48: SSCommand.DispID_A
  loc_00494F5D: var_68 = Me & &H41961C
  loc_00494F7C: Set var_48 = Me
  loc_00494F87: SSCommand.DispID_A
  loc_00494F98: var_88 = 0 & &H41961C
  loc_00494F9F: call __vbaDateVar(var_88, 00000000h, var_68, 00000000h, 00000000h, var_88)
  loc_00494FA5: fstp real8 ptr var_28
  loc_00494FD9: var_4 = 9
  loc_00494FE0: var_50 = 0
  loc_00494FE7: var_58 = 9
  loc_00495030: call __vbaLateIdStAd(Me, Me, 00000009h, 00000000h, var_88)
  loc_0049504B: var_4 = 12
  loc_0049505B: var_34 = var_2C
  loc_0049505E: var_4 = 14
  loc_00495065: var_C4 = 0
  loc_0049506F: var_CC = &H8003
  loc_00495079: var_D4 = 0
  loc_00495083: var_DC = &H8002
  loc_004950A5: Set var_44 = Me
  loc_004950B0: SSCommand.DispID_A
  loc_004950C5: call __vbaVarCmpNe(var_68, 8, var_44, 0000002Eh, 00000000h)
  loc_004950E4: Set var_48 = var_48
  loc_004950EF: SSCommand.DispID_A
  loc_00495107: Var_Ret_1 = (var_78 = &H8002)
  loc_00495115: Var_Ret_2 = 0 And Var_Ret_1
  loc_00495122: var_118 = CBool(Var_Ret_2)
  loc_00495158: If CBool(Var_Ret_2) = 0 Then GoTo loc_0049526F
  loc_00495165: call Beep(var_78, 00000000h, __vbaVarCmpNe(var_68, 8, var_44, 0000002Eh, 00000000h))
  loc_0049516B: var_4 = &H12
  loc_00495172: var_80 = 80020004h
  loc_00495179: var_88 = 10
  loc_00495183: var_70 = 80020004h
  loc_0049518A: var_78 = 10
  loc_00495191: var_D4 = "Programação Diária"
  loc_0049519B: var_DC = 8
  loc_004951B4: var_C4 = "Gerar programação com o Valor da Cartela ZERADO ?"
  loc_004951BE: var_CC = 8
  loc_004951D1: ecx = 8
  loc_004951EF: MsgBox 9, 308, &H8002, 10, 10
  loc_004951FA: setz cl
  loc_0049522D: If CBool(Var_Ret_2) = 0 Then GoTo loc_0049526F
  loc_00495251: Set var_44 = Me
  loc_00495258: Dim  As Variant:  = .SetFocus
  loc_0049526A: GoTo loc_004965A5
  loc_0049526F: var_4 = &H1C
  loc_00495279: fcomp real8 ptr var_28
  loc_00495281: If Err.Number = 0 Then GoTo loc_00496374
  loc_00495287: var_4 = &H1E
  loc_004952A4: ReDim var_BC(0 To 0)
  loc_004952B0: var_C4 = var_30
  loc_004952B6: var_CC = &H4007
  loc_004952CE: eax = eax - ecx+14h
  loc_004952D1: shl eax, 04h
  loc_004952DD: ecx+0Ch = ecx+0Ch + eax-ecx+14h
  loc_004952DF: call __vbaVarZero(80011000h, 00000000h, 00000000h, 00000000h, 00000000h, 00000000h, 00000000h, 00000000h, 00000000h)
  loc_004952EC: Proc_004AE990(__vbaVarZero(80011000h, 00000000h, 00000000h, 00000000h, 00000000h, 00000000h, 00000000h, 00000000h, 00000000h), var_BC, ecx+0Ch)
  loc_004952F6: var_3C = Proc_004AE990(__vbaVarZero(80011000h, 00000000h, 00000000h, 00000000h, 00000000h, 00000000h, 00000000h, 00000000h, 00000000h), var_BC, ecx+0Ch)
  loc_00495305: call Erase(00000000h, var_BC, var_BC)
  loc_0049531A: var_50 = "Data =" & var_3C
  loc_0049531D: var_58 = 8
  loc_00495356: Unknown_VTable_Call[ecx+000000C0h]
  loc_0049536B: If CBool(Var_Ret_2) >= 0 Then GoTo loc_00495393
  loc_0049538B: var_140 = edx+34h
  loc_00495391: GoTo loc_0049539D
  loc_00495393: var_140 = 0
  loc_0049539D: 
  loc_004953AF: var_4 = &H20
  loc_004953CC: Unknown_VTable_Call[edx+50h]
  loc_004953DE: If CBool(Var_Ret_2) >= 0 Then GoTo loc_00495403
  loc_00495401: GoTo loc_0049540D
  loc_00495403: var_144 = 0
  loc_0049540D: 
  loc_00495416: If word ptr var_110 = 0 Then GoTo loc_00495729
  loc_0049541C: var_4 = &H22
  loc_00495423: var_D4 = 80020004h
  loc_0049542D: var_DC = 10
  loc_00495437: var_C4 = 80020004h
  loc_00495441: var_CC = 10
  loc_004954B8: Unknown_VTable_Call[eax+78h]
  loc_004954CA: If CBool(Var_Ret_2) >= 0 Then GoTo loc_004954EF
  loc_004954E7: var_148 = CBool(Var_Ret_2)
  loc_004954ED: GoTo loc_004954F9
  loc_004954EF: var_148 = 0
  loc_004954F9: var_4 = &H24
  loc_00495507: ecx+3Ah = ecx+3Ah + 0001h
  loc_00495518: var_4 = &H26
  loc_00495539: var_118 = Me
  loc_00495547: call __vbaStrI2(edx+3Ah, Me, ecx+34h, 00419CCCh, 00000078h, ecx+34h, eax+34h, 00419CCCh, 00419CCCh)
  loc_00495564: var_80 = __vbaStrI2(edx+3Ah, Me, ecx+34h, 00419CCCh, 00000078h, ecx+34h, eax+34h, 00419CCCh, 00419CCCh) & "Rodada"
  loc_00495567: var_88 = 8
  loc_00495571: var_E4 = &H418F58
  loc_0049557B: var_EC = 8
  loc_00495594: var_D4 = &H41893C
  loc_0049559E: var_DC = 8
  loc_004955B1: ecx = &H8002
  loc_004955C1: setnle dl
  loc_004955CD: var_CC = 11
  loc_004955EA: 10 = IIf(8, 9, 8)
  loc_004955F0: var_104 = &H418F58
  loc_004955FA: var_10C = 8
  loc_00495620: setz dl
  loc_0049562C: var_FC = 11
  loc_00495675: var_40 = CStr(IIf(11, 8, 10 & ""))
  loc_0049568B: Unknown_VTable_Call[eax+54h]
  loc_0049569D: If var_11C >= 0 Then GoTo loc_004956C2
  loc_004956BA: var_14C = var_11C
  loc_004956C0: GoTo loc_004956CC
  loc_004956C2: var_14C = 0
  loc_004956CC: 
  loc_00495729: var_4 = &H2A
  loc_00495733: var_D4 = var_30
  loc_0049573C: var_D0 = var_2C
  loc_00495742: var_DC = 7
  loc_0049574C: var_C4 = "data"
  loc_00495756: var_CC = 8
  loc_004957CD: 9 = Me.ScaleWidth
  loc_004957E2: If CBool(Var_Ret_2) >= 0 Then GoTo loc_0049580A
  loc_00495808: GoTo loc_00495814
  loc_0049580A: var_150 = 0
  loc_0049581B: var_C4 = "Vl_Cartela"
  loc_00495825: var_CC = 8
  loc_00495847: Set var_44 = var_44
  loc_00495852: SSCommand.DispID_A
  loc_004958BD: Unknown_VTable_Call[ecx+00000100h]
  loc_004958D2: If CBool(Var_Ret_2) >= 0 Then GoTo loc_004958FA
  loc_004958F2: var_154 = edx+34h
  loc_004958F8: GoTo loc_00495904
  loc_004958FA: var_154 = 0
  loc_00495904: 
  loc_0049591D: var_C4 = "Vl_Serie"
  loc_00495927: var_CC = 8
  loc_00495949: Set var_44 = var_44
  loc_00495954: SSCommand.DispID_A
  loc_004959BF: Unknown_VTable_Call[ecx+00000100h]
  loc_004959D4: If CBool(Var_Ret_2) >= 0 Then GoTo loc_004959FC
  loc_004959F4: var_158 = edx+34h
  loc_004959FA: GoTo loc_00495A06
  loc_004959FC: var_158 = 0
  loc_00495A06: 
  loc_00495A1F: var_C4 = "Vl_Linha"
  loc_00495A29: var_CC = 8
  loc_00495A4B: Set var_44 = var_44
  loc_00495A56: SSCommand.DispID_A
  loc_00495AC1: Unknown_VTable_Call[ecx+00000100h]
  loc_00495AD6: If CBool(Var_Ret_2) >= 0 Then GoTo loc_00495AFE
  loc_00495AF6: var_15C = edx+34h
  loc_00495AFC: GoTo loc_00495B08
  loc_00495AFE: var_15C = 0
  loc_00495B08: 
  loc_00495B21: var_C4 = "Vl_Bingo"
  loc_00495B2B: var_CC = 8
  loc_00495B4D: Set var_44 = var_44
  loc_00495B58: SSCommand.DispID_A
  loc_00495BC3: Unknown_VTable_Call[ecx+00000100h]
  loc_00495BD8: If CBool(Var_Ret_2) >= 0 Then GoTo loc_00495C00
  loc_00495BF8: var_160 = edx+34h
  loc_00495BFE: GoTo loc_00495C0A
  loc_00495C00: var_160 = 0
  loc_00495C0A: 
  loc_00495C23: var_C4 = "Qt_BolaMaxima"
  loc_00495C2D: var_CC = 8
  loc_00495C4F: Set var_44 = var_44
  loc_00495C5A: SSCommand.DispID_A
  loc_00495CC5: Unknown_VTable_Call[ecx+00000100h]
  loc_00495CDA: If CBool(Var_Ret_2) >= 0 Then GoTo loc_00495D02
  loc_00495CFA: var_164 = edx+34h
  loc_00495D00: GoTo loc_00495D0C
  loc_00495D02: var_164 = 0
  loc_00495D0C: 
  loc_00495D25: var_C4 = "TipoSerie"
  loc_00495D2F: var_CC = 8
  loc_00495D51: Set var_44 = var_44
  loc_00495D5C: SSCommand.DispID_A
  loc_00495DC7: Unknown_VTable_Call[ecx+00000100h]
  loc_00495DDC: If CBool(Var_Ret_2) >= 0 Then GoTo loc_00495E04
  loc_00495DFC: var_168 = edx+34h
  loc_00495E02: GoTo loc_00495E0E
  loc_00495E04: var_168 = 0
  loc_00495E0E: 
  loc_00495E27: var_C4 = "Qt_CartJogador"
  loc_00495E31: var_CC = 8
  loc_00495E53: Set var_44 = var_44
  loc_00495E5E: SSCommand.DispID_A
  loc_00495EC9: Unknown_VTable_Call[ecx+00000100h]
  loc_00495EDE: If CBool(Var_Ret_2) >= 0 Then GoTo loc_00495F06
  loc_00495EFE: var_16C = edx+34h
  loc_00495F04: GoTo loc_00495F10
  loc_00495F06: var_16C = 0
  loc_00495F10: 
  loc_00495F29: var_C4 = "TipoRodada"
  loc_00495F33: var_CC = 8
  loc_00495F55: Set var_44 = var_44
  loc_00495F60: SSCommand.DispID_A
  loc_00495FCB: Unknown_VTable_Call[ecx+00000100h]
  loc_00495FE0: If CBool(Var_Ret_2) >= 0 Then GoTo loc_00496008
  loc_00496000: var_170 = edx+34h
  loc_00496006: GoTo loc_00496012
  loc_00496008: var_170 = 0
  loc_00496012: 
  loc_00496024: var_4 = &H3C
  loc_0049602B: var_D4 = FFFFFFFFh
  loc_00496035: var_DC = 11
  loc_0049603F: var_C4 = "Fl_HabilitarPreVenda"
  loc_00496049: var_CC = 8
  loc_004960C0: Unknown_VTable_Call[ecx+00000100h]
  loc_004960D5: If CBool(Var_Ret_2) >= 0 Then GoTo loc_004960FD
  loc_004960F5: var_174 = edx+34h
  loc_004960FB: GoTo loc_00496107
  loc_004960FD: var_174 = 0
  loc_00496107: var_4 = &H3E
  loc_0049610E: var_D4 = 0
  loc_00496118: var_DC = 2
  loc_00496122: var_C4 = "Situacao"
  loc_0049612C: var_CC = 8
  loc_004961A3: Unknown_VTable_Call[ecx+00000100h]
  loc_004961B8: If CBool(Var_Ret_2) >= 0 Then GoTo loc_004961E0
  loc_004961D8: var_178 = edx+34h
  loc_004961DE: GoTo loc_004961EA
  loc_004961E0: var_178 = 0
  loc_004961EA: var_4 = &H40
  loc_004961F1: var_D4 = 80020004h
  loc_004961FB: var_DC = 10
  loc_00496205: var_C4 = 80020004h
  loc_0049620F: var_CC = 10
  loc_00496286: Unknown_VTable_Call[ecx+000000ACh]
  loc_0049629B: If CBool(Var_Ret_2) >= 0 Then GoTo loc_004962C3
  loc_004962BB: var_17C = edx+34h
  loc_004962C1: GoTo loc_004962CD
  loc_004962C3: var_17C = 0
  loc_004962CD: var_4 = &H42
  loc_004962D4: DoEvents
  loc_004962F9: Set var_44 = var_44
  loc_00496304: SSCommand.DispID_A
  loc_00496310: var_C4 = var_30
  loc_00496316: var_CC = &H4007
  loc_0049634A: call __vbaDateVar(DateAdd(4313788, 9, 9), 8, 00000000h, 00000000h, 0, 00419CCCh, 00419CCCh, 00419CCCh, 00419CCCh)
  loc_00496350: fstp real8 ptr var_30
  loc_0049636F: GoTo loc_0049526F
  loc_00496374: var_4 = &H48
  loc_0049637B: var_C4 = 0
  loc_00496385: var_CC = 3
  loc_004963CD: Unknown_VTable_Call[ecx+000000C0h]
  loc_004963E2: If CBool(Var_Ret_2) >= 0 Then GoTo loc_0049640A
  loc_00496402: var_180 = edx+34h
  loc_00496408: GoTo loc_00496414
  loc_0049640A: var_180 = 0
  loc_00496414: var_4 = &H4A
  loc_0049642F: Unknown_VTable_Call[ecx+000000D4h]
  loc_00496444: If CBool(Var_Ret_2) >= 0 Then GoTo loc_0049646C
  loc_00496464: var_184 = edx+34h
  loc_0049646A: GoTo loc_00496476
  loc_0049646C: var_184 = 0
  loc_00496476: var_4 = &H4C
  loc_00496483: var_C4 = edx+34h
  loc_00496489: var_CC = 9
  loc_004964E1: call __vbaLateIdStAd(Me, Me, 00000009h, 00000000h, 0, 00419CCCh, 000000D4h, 0, 0)
  loc_004964F3: var_4 = &H4E
  loc_004964FA: call Beep
  loc_00496500: var_4 = &H50
  loc_00496507: var_80 = 80020004h
  loc_0049650E: var_88 = 10
  loc_00496518: var_70 = 80020004h
  loc_0049651F: var_78 = 10
  loc_00496526: var_D4 = "Programação Diária"
  loc_00496530: var_DC = 8
  loc_00496549: var_C4 = "Processo Concluído !!!"
  loc_00496553: var_CC = 8
  loc_00496566: ecx = 8
  loc_00496581: MsgBox 9, 64, &H8002, 10, 10
  loc_004965A5: GoTo loc_004967B0
  loc_004965AA: var_4 = &H55
  loc_004965B9: var_40 = "cmdProcessar_Click"
  loc_004965C7: var_3C = "frmProgramacao"
  loc_004965D5: Proc_004D89D0(var_3C, var_3C, var_40)
  loc_004965DA: var_128 = Proc_004D89D0(var_3C, var_3C, var_40)
  loc_004965F9: var_188 = Proc_004D89D0(var_3C, var_3C, var_40)
  loc_00496606: If Proc_004D89D0(var_3C, var_3C, var_40) = 0 Then GoTo loc_0049662C
  loc_0049660F: If Proc_004D89D0(var_3C, var_3C, var_40) = 0 Then GoTo loc_00496790
  loc_0049661C: If Proc_004D89D0(var_3C, var_3C, var_40) = 0 Then GoTo loc_004967A1
  loc_00496633: call Err(10)
  loc_0049663E: Set var_48 = Err(10)
  loc_00496644: var_120 = var_48
  loc_0049664A: var_80 = 80020004h
  loc_00496651: var_88 = 10
  loc_0049665B: var_70 = 80020004h
  loc_00496662: var_78 = 10
  loc_00496669: var_60 = 80020004h
  loc_00496670: var_68 = 10
  loc_00496677: var_50 = 80020004h
  loc_0049667E: var_58 = 10
  loc_00496685: call Err
  loc_00496696: var_118 = Err
  loc_004966B2: Unknown_VTable_Call[ecx+1Ch]
  loc_004966C4: If var_11C >= 0 Then GoTo loc_004966E9
  loc_004966E1: var_18C = CBool(Var_Ret_2)
  loc_004966E7: GoTo loc_004966F3
  loc_004966E9: var_18C = 0
  loc_004966F3: 
  loc_0049671C: Unknown_VTable_Call[edx+44h]
  loc_0049672E: If var_124 >= 0 Then GoTo loc_00496753
  loc_00496751: GoTo loc_0049675D
  loc_00496753: var_190 = 0
  loc_0049675D: 
  loc_0049678E: GoTo loc_004967B0
  loc_00496790: var_4 = &H59
  loc_00496799: Resume
  loc_0049679F: GoTo loc_004967B0
  loc_004967AA: Resume
  loc_004967B0: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_48, 004188D4h, 00000044h, var_48, var_48, 004188D4h)
  loc_004967BC: GoTo loc_00496827
  loc_00496826: Exit Sub
  loc_00496827: Exit Sub
End Sub

Private Sub cmdChecaInconsistencia_UnknownEvent_9 '493D60
  Dim var_48 As Me
  Dim var_4C As Me
  Dim 00000069h As Me
  Dim var_44 As SSCommand
  loc_00493D89: var_14 = &H404170
  loc_00493DA2: var_C = 0
  loc_00493DB5: var_4 = 1
  loc_00493DBC: var_4 = 2
  loc_00493DC5: On Error Resume Next
  loc_00493DCB: var_4 = 5
  loc_00493DD8: var_4 = 8
  loc_00493DDF: var_9C = 0
  loc_00493DF0: call __vbaDateVar(0, 00000001h, edi, esi, ebx)
  loc_00493DF6: fstp real8 ptr var_30
  loc_00493DF9: var_4 = 12
  loc_00493E06: var_4 = 14
  loc_00493E25: Set var_44 = Me
  loc_00493E30: SSCommand.DispID_A
  loc_00493E3A: Var_Ret_1 = var_5C
  loc_00493E5B: Set var_48 = var_48
  loc_00493E66: SSCommand.DispID_A
  loc_00493E70: Var_Ret_2 = Me
  loc_00493E76: si = Var_Ret_1 And Var_Ret_2
  loc_00493E7C: var_D4 = Not (Var_Ret_1 And Var_Ret_2)
  loc_00493EB2: If Not (Var_Ret_1 And Var_Ret_2) = 0 Then GoTo loc_00493EEC
  loc_00493ED3: Set var_44 = Me
  loc_00493EDA: SSCommand.DispID_67
  loc_00493EEC: var_4 = &H12
  loc_00493F10: var_4 = &H14
  loc_00493F26: SSCommand.DispID_6C
  loc_00493F30: Var_Ret_3 = Me
  loc_00493F39: var_D4 = Not (Var_Ret_3)
  loc_00493F52: If Not (Var_Ret_1 And Var_Ret_2) = 0 Then GoTo loc_004944C1
  loc_00493F58: var_4 = &H16
  loc_00493F64: call __vbaDateStr("00:00:00", var_5C, 00000000h, Me, 00000000h, var_6C, var_6C, 0000006Ch)
  loc_00493F6A: fcomp real8 ptr var_30
  loc_00493F78: var_4 = &H19
  loc_00493F7F: var_94 = "Data"
  loc_00493F89: var_9C = 8
  loc_00493FEC: Set var_44 = var_44
  loc_00493FF7: SSCommand.DispID_A
  loc_0049400C: Set var_48 = var_5C
  loc_00494017: var_48.QueryInterface
  loc_00494037: var_48.QueryInterface
  loc_00494043: var_B4 = var_30
  loc_00494049: var_BC = &H4007
  loc_0049406E: call DateDiff(var_8C, 0041893Ch, &H4007, var_7C, 00000001h, 00000001h, 00000008h, 00000000h, 0041C6D8h)
  loc_0049407B: Var_Ret_4 = CLng(var_8C)
  loc_00494081: var_24 = Var_Ret_4
  loc_004940B9: var_4 = &H1B
  loc_004940C4: var_28 = var_28 * 3Ch
  loc_004940D4: If  Then GoTo loc_004941DB
  loc_004940DA: var_4 = &H1D
  loc_004940E1: var_A4 = FFFFFFFFh
  loc_004940EB: var_AC = 2
  loc_004940F5: var_94 = "Fl_Inconsistente"
  loc_004940FF: var_9C = 8
  loc_00494176: Unknown_VTable_Call[eax+00000100h]
  loc_0049418B: If Not (Var_Ret_1 And Var_Ret_2) >= 0 Then GoTo loc_004941B3
  loc_004941AB: var_100 = Not (Var_Ret_1 And Var_Ret_2)
  loc_004941B1: GoTo loc_004941BD
  loc_004941B3: var_100 = 0
  loc_004941BD: var_4 = &H1F
  loc_004941C8: var_34 = var_34 + 0001h
  loc_004941D2: var_34 = var_34
  loc_004941D6: GoTo loc_004942BE
  loc_004941DB: var_4 = &H23
  loc_004941E2: var_A4 = 0
  loc_004941EC: var_AC = 2
  loc_004941F6: var_94 = "Fl_Inconsistente"
  loc_00494200: var_9C = 8
  loc_00494277: Unknown_VTable_Call[ecx+00000100h]
  loc_0049428C: If Not (Var_Ret_1 And Var_Ret_2) >= 0 Then GoTo loc_004942B4
  loc_004942AC: var_104 = edx+34h
  loc_004942B2: GoTo loc_004942BE
  loc_004942B4: var_104 = 0
  loc_004942BE: var_4 = &H27
  loc_004942C5: var_A4 = 80020004h
  loc_004942CF: var_AC = 10
  loc_004942D9: var_94 = 80020004h
  loc_004942E3: var_9C = 10
  loc_0049435A: Unknown_VTable_Call[ecx+000000ACh]
  loc_0049436F: If Not (Var_Ret_1 And Var_Ret_2) >= 0 Then GoTo loc_00494397
  loc_0049438F: var_108 = edx+34h
  loc_00494395: GoTo loc_004943A1
  loc_00494397: var_108 = 0
  loc_004943A1: var_4 = &H2B
  loc_004943A8: var_94 = "Data"
  loc_004943B2: var_9C = 8
  loc_00494415: Set var_44 = var_44
  loc_00494420: SSCommand.DispID_A
  loc_00494435: Set var_48 = var_5C
  loc_00494440: var_48.QueryInterface
  loc_00494455: Set var_4C = var_48
  loc_00494460: var_4C.QueryInterface
  loc_0049446A: call __vbaDateVar(var_4C, 00000008h, 00000000h, 0041C6D8h, 00000000h, 00000001h, 0041C588h)
  loc_00494470: fstp real8 ptr var_30
  loc_004944A1: var_4 = &H2D
  loc_004944B3: 00000069h.QueryInterface
  loc_004944BC: GoTo loc_00493F10
  loc_004944C1: var_4 = &H31
  loc_004944D1: Set var_E4 = 0
  loc_004944D7: var_4 = &H33
  loc_004944E4: If  Then GoTo loc_004945ED
  loc_004944EA: var_4 = &H35
  loc_0049450B: var_D4 = var_44
  loc_00494525: Unknown_VTable_Call[ecx+54h]
  loc_00494537: If var_D8 >= 0 Then GoTo loc_0049455C
  loc_00494554: var_10C = Not (Var_Ret_1 And Var_Ret_2)
  loc_0049455A: GoTo loc_00494566
  loc_0049455C: var_10C = 0
  loc_00494566: 
  loc_0049456F: var_4 = &H37
  loc_00494576: var_94 = FFFFFFFFh
  loc_00494580: var_9C = 11
  loc_004945D9: var_44.AutoSize
  loc_004945E8: GoTo loc_00494796
  loc_004945ED: var_4 = &H3B
  loc_0049460E: var_D4 = Me
  loc_0049461E: call __vbaStrI2(var_34+0001h, "Há", Me, 00419F6Ch, 00000054h, Not (Var_Ret_1 And Var_Ret_2), 00418F58h, 00418F58h)
  loc_00494629: var_3C = __vbaStrI2(var_34+0001h, "Há", Me, 00419F6Ch, 00000054h, Not (Var_Ret_1 And Var_Ret_2), 00418F58h, 00418F58h)
  loc_00494639: var_6C = 8
  loc_00494646: var_5C = Chr(13)
  loc_0049464C: var_94 = "Inconsistências"
  loc_00494656: var_9C = 8
  loc_0049468C: var_40 = CStr(8 & "Inconsistências" & "Inconsistências")
  loc_004946A2: Unknown_VTable_Call[ecx+54h]
  loc_004946B4: If var_D8 >= 0 Then GoTo loc_004946D9
  loc_004946D1: var_110 = Not (Var_Ret_1 And Var_Ret_2)
  loc_004946D7: GoTo loc_004946E3
  loc_004946D9: var_110 = 0
  loc_004946E3: 
  loc_0049471D: var_4 = &H3D
  loc_00494724: var_94 = 0
  loc_0049472E: var_9C = 11
  loc_00494787: var_44.AutoSize
  loc_00494796: GoTo loc_004949A4
  loc_0049479B: var_4 = &H42
  loc_004947AA: var_40 = "cmdChecaInconsistencia_Click"
  loc_004947B8: var_3C = "frmProgramacao"
  loc_004947C6: Proc_004D89D0(var_40, edx, var_3C)
  loc_004947CB: var_E8 = Proc_004D89D0(var_40, edx, var_3C)
  loc_004947EA: var_114 = Proc_004D89D0(var_40, edx, var_3C)
  loc_004947F7: If Proc_004D89D0(var_40, edx, var_3C) = 0 Then GoTo loc_0049481D
  loc_00494800: If Proc_004D89D0(var_40, edx, var_3C) = 0 Then GoTo loc_00494984
  loc_0049480D: If Proc_004D89D0(var_40, edx, var_3C) = 0 Then GoTo loc_00494995
  loc_00494824: call Err(Not (Var_Ret_1 And Var_Ret_2), 00419F6Ch, 00000054h, Not (Var_Ret_1 And Var_Ret_2))
  loc_0049482F: Set var_48 = Err(Not (Var_Ret_1 And Var_Ret_2), 00419F6Ch, 00000054h, Not (Var_Ret_1 And Var_Ret_2))
  loc_00494835: var_DC = var_48
  loc_0049483B: var_84 = 80020004h
  loc_00494845: var_8C = 10
  loc_0049484F: var_74 = 80020004h
  loc_00494856: var_7C = 10
  loc_0049485D: var_64 = 80020004h
  loc_00494864: var_6C = 10
  loc_0049486B: var_54 = 80020004h
  loc_00494872: var_5C = 10
  loc_00494879: call Err
  loc_0049488A: var_D4 = Err
  loc_004948A6: Unknown_VTable_Call[eax+1Ch]
  loc_004948B8: If var_D8 >= 0 Then GoTo loc_004948DD
  loc_004948D5: var_118 = var_D8
  loc_004948DB: GoTo loc_004948E7
  loc_004948DD: var_118 = 0
  loc_004948E7: 
  loc_00494910: Unknown_VTable_Call[ecx+44h]
  loc_00494922: If var_E0 >= 0 Then GoTo loc_00494947
  loc_0049493F: var_11C = var_48
  loc_00494945: GoTo loc_00494951
  loc_00494947: var_11C = 0
  loc_00494951: 
  loc_00494982: GoTo loc_004949A4
  loc_00494984: var_4 = &H46
  loc_0049498D: Resume
  loc_00494993: GoTo loc_004949A4
  loc_0049499E: Resume
  loc_004949A4: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_48, 004188D4h, 00000044h, var_48, var_48, 004188D4h)
  loc_004949B0: GoTo loc_004949FB
  loc_004949FA: Exit Sub
  loc_004949FB: 
  loc_00494A10: Exit Sub
End Sub

Private Sub txtQt_BolaMaxima_UnknownEvent_1 '49A830
  Dim  As DataObject
  loc_0049A859: var_14 = &H404CD0
  loc_0049A872: var_C = 0
  loc_0049A885: var_4 = 1
  loc_0049A88C: var_4 = 2
  loc_0049A895: On Error Resume Next
  loc_0049A89B: var_4 = 5
  loc_0049A8D2: SSCommand.DispID_A
  loc_0049A8DC: ecx = var_30
  loc_0049A8E7: var_28 = var_44
  loc_0049A8FA: fcomp real8 ptr [00404E08h] ; 
  loc_0049A905: If Err.Number = 0 Then GoTo loc_0049A913
  loc_0049A907: var_E4 = 1
  loc_0049A911: GoTo loc_0049A91D
  loc_0049A913: var_E4 = 0
  loc_0049A91D: 
  loc_0049A950: If word ptr var_BC = 0 Then GoTo loc_0049AA09
  loc_0049A956: var_4 = 9
  loc_0049A963: var_4 = 11
  loc_0049A96A: call Beep(00000044h, 00000000h, 00000001h, edi, esi, ebx)
  loc_0049A970: var_4 = 13
  loc_0049A977: var_6C = 80020004h
  loc_0049A97E: var_74 = 10
  loc_0049A985: var_5C = 80020004h
  loc_0049A98C: var_64 = 10
  loc_0049A993: var_8C = "Programação Diária"
  loc_0049A99D: var_94 = 8
  loc_0049A9B6: var_7C = "A Qt. de Bola Máxima não pode ser inferior a 15."
  loc_0049A9BD: var_84 = 8
  loc_0049A9D0: var_44 = 8
  loc_0049A9E8: MsgBox var_44, 48, 8, 10, 10
  loc_0049AA33: SSCommand.DispID_A
  loc_0049AA3D: ecx = var_30
  loc_0049AA48: var_28 = var_44
  loc_0049AA5B: fcomp real8 ptr [00404E00h] ; 
  loc_0049AA68: var_E8 = 1
  loc_0049AA72: GoTo loc_0049AA7E
  loc_0049AA74: var_E8 = 0
  loc_0049AA7E: 
  loc_0049AAB1: If word ptr var_BC = 0 Then GoTo loc_0049AB6A
  loc_0049AAB7: var_4 = &H13
  loc_0049AAC4: var_4 = &H15
  loc_0049AACB: call Beep(00000044h, 00000000h, 10)
  loc_0049AAD1: var_4 = &H17
  loc_0049AAD8: var_6C = 80020004h
  loc_0049AADF: var_74 = 10
  loc_0049AAE6: var_5C = 80020004h
  loc_0049AAED: var_64 = 10
  loc_0049AAF4: var_8C = "Programação Diária"
  loc_0049AAFE: var_94 = 8
  loc_0049AB17: var_7C = "A Qt. de Bola Máxima não pode ser superior a 90."
  loc_0049AB1E: var_84 = 8
  loc_0049AB49: MsgBox 8, 48, 8, 10, 10
  loc_0049AB6A: var_4 = &H1B
  loc_0049AB77: If word ptr var_24 = 0 Then GoTo loc_0049ABB4
  loc_0049AB79: var_4 = &H1C
  loc_0049AB9B: Set var_30 = Me
  loc_0049ABA2: Dim  As Variant:  = .SetFocus
  loc_0049ABB4: GoTo loc_0049ADB6
  loc_0049ABB9: var_4 = &H20
  loc_0049ABC8: var_2C = "txtQt_BolaMaxima_LostFocus"
  loc_0049ABD6: var_28 = "frmProgramacao"
  loc_0049ABE4: Proc_004D89D0(var_28, var_28, var_2C)
  loc_0049ABE9: var_CC = Proc_004D89D0(var_28, var_28, var_2C)
  loc_0049AC08: var_EC = Proc_004D89D0(var_28, var_28, var_2C)
  loc_0049AC15: If Proc_004D89D0(var_28, var_28, var_2C) = 0 Then GoTo loc_0049AC3B
  loc_0049AC1E: If Proc_004D89D0(var_28, var_28, var_2C) = 0 Then GoTo loc_0049AD96
  loc_0049AC2B: If Proc_004D89D0(var_28, var_28, var_2C) = 0 Then GoTo loc_0049ADA7
  loc_0049AC42: call Err(80011000h, 00000000h, 10)
  loc_0049AC4D: Set var_34 = Err(80011000h, 00000000h, 10)
  loc_0049AC53: var_C4 = var_34
  loc_0049AC59: var_6C = 80020004h
  loc_0049AC60: var_74 = 10
  loc_0049AC67: var_5C = 80020004h
  loc_0049AC6E: var_64 = 10
  loc_0049AC75: var_4C = 80020004h
  loc_0049AC7C: var_54 = 10
  loc_0049AC83: var_3C = 80020004h
  loc_0049AC8A: var_44 = 10
  loc_0049AC91: call Err
  loc_0049ACBE: Unknown_VTable_Call[ecx+1Ch]
  loc_0049ACD0: If var_C0 >= 0 Then GoTo loc_0049ACF5
  loc_0049ACED: var_F0 = Err
  loc_0049ACF3: GoTo loc_0049ACFF
  loc_0049ACF5: var_F0 = 0
  loc_0049ACFF: 
  loc_0049AD25: Unknown_VTable_Call[edx+44h]
  loc_0049AD37: If var_C8 >= 0 Then GoTo loc_0049AD5C
  loc_0049AD5A: GoTo loc_0049AD66
  loc_0049AD5C: var_F4 = 0
  loc_0049AD66: 
  loc_0049AD94: GoTo loc_0049ADB6
  loc_0049AD96: var_4 = &H24
  loc_0049AD9F: Resume
  loc_0049ADA5: GoTo loc_0049ADB6
  loc_0049ADA7: var_4 = &H26
  loc_0049ADB0: Resume
  loc_0049ADB6: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_34, 004188D4h, 00000044h, var_34, var_34, 004188D4h)
  loc_0049ADC2: GoTo loc_0049AE06
  loc_0049AE05: Exit Sub
  loc_0049AE06: Exit Sub
End Sub

Private Sub Form_Load() '4975C0
  loc_004975E9: var_14 = &H404810
  loc_00497602: var_C = 0
  loc_00497615: var_4 = 1
  loc_0049761C: var_4 = 2
  loc_00497625: On Error Resume Next
  loc_0049762B: var_4 = 4
  loc_0049763B: call __vbaCastObj(Me, 00418928h, 00000001h, edi, esi, ebx)
  loc_00497646: Set var_30 = __vbaCastObj(Me, 00418928h, 00000001h, edi, esi, ebx)
  loc_00497650: Proc_00481A90(var_30, Me, var_30)
  loc_0049765E: var_4 = 6
  loc_0049766E: var_4 = 8
  loc_00497675: var_80 = &H418F58
  loc_0049767C: var_88 = 8
  loc_004976C9: var_24 = GetSetting("BINGO","ProgDiaria","Dt_Inicio",var_30)
  loc_004976E3: var_D0 = (var_24 = 4296536)
  loc_004976FC: If (var_24 = 4296536) = 0 Then GoTo loc_004979FF
  loc_0049770D: var_48 = Date
  loc_0049774B: var_50 = GetSetting("BINGO","ProgDiaria","Dt_Inicio",%StkVar4)
  loc_0049774E: var_58 = 8
  loc_0049778E: Set var_30 = var_30
  loc_00497795: SSCommand.DispID_A
  loc_004977B7: var_4 = 12
  loc_004977BE: var_80 = "15:00:00"
  loc_004977C5: var_88 = 8
  loc_0049780D: var_40 = GetSetting("BINGO","ProgDiaria","Hr_Inicio",8)
  loc_00497810: var_48 = 8
  loc_00497850: Set var_30 = var_30
  loc_00497857: SSCommand.DispID_A
  loc_0049786F: var_4 = 14
  loc_0049787A: 8 = Date
  loc_00497894: 8 = DateAdd(4303892, 0, "MZ")
  loc_004978D2: var_60 = GetSetting("BINGO","ProgDiaria","Dt_Fim",8)
  loc_004978D5: var_68 = 8
  loc_00497915: Set var_30 = Me
  loc_0049791C: SSCommand.DispID_A
  loc_00497942: var_4 = 16
  loc_00497949: var_80 = "01:00:00"
  loc_00497950: var_88 = 8
  loc_00497998: var_40 = GetSetting("BINGO","ProgDiaria","Hr_Fim",8)
  loc_0049799B: var_48 = 8
  loc_004979DB: Set var_30 = Me
  loc_004979E2: SSCommand.DispID_A
  loc_004979FA: GoTo loc_00497BCF
  loc_004979FF: var_4 = &H14
  loc_00497A0A: 8 = Date
  loc_00497A49: Set var_30 = Me
  loc_00497A50: SSCommand.DispID_A
  loc_00497A68: var_4 = &H16
  loc_00497A6F: var_80 = "15:00:00"
  loc_00497A76: var_88 = 8
  loc_00497ABF: Set var_30 = Me
  loc_00497AC6: SSCommand.DispID_A
  loc_00497AD5: var_4 = &H18
  loc_00497AE0: 8 = Date
  loc_00497AFA: 8 = DateAdd(4303892, 0, "MZ")
  loc_00497B39: Set var_30 = var_30
  loc_00497B40: SSCommand.DispID_A
  loc_00497B62: var_4 = &H1A
  loc_00497B69: var_80 = "01:00:00"
  loc_00497B70: var_88 = 8
  loc_00497BB9: Set var_30 = var_30
  loc_00497BC0: SSCommand.DispID_A
  loc_00497BCF: var_4 = &H1E
  loc_00497BD6: var_80 = 0
  loc_00497BDD: var_7C = "MZ"
  loc_00497BE4: var_88 = 5
  loc_00497C2C: var_40 = GetSetting("BINGO","ProgDiaria","Vl_Cartela",8)
  loc_00497C2F: var_48 = 8
  loc_00497C6F: Set var_30 = Me
  loc_00497C76: SSCommand.DispID_A
  loc_00497C8E: var_4 = &H20
  loc_00497C95: var_80 = 3
  loc_00497C9C: var_88 = 2
  loc_00497CE4: var_40 = GetSetting("BINGO","ProgDiaria","Vl_Serie",8)
  loc_00497CE7: var_48 = 8
  loc_00497D27: Set var_30 = Me
  loc_00497D2E: SSCommand.DispID_A
  loc_00497D46: var_4 = &H22
  loc_00497D4D: var_80 = 0
  loc_00497D54: var_88 = 2
  loc_00497D9C: var_40 = GetSetting("BINGO","ProgDiaria","Vl_Linha",%StkVar4)
  loc_00497D9F: var_48 = 8
  loc_00497DDF: Set var_30 = var_30
  loc_00497DE6: SSCommand.DispID_A
  loc_00497DFE: var_4 = &H24
  loc_00497E05: var_80 = 0
  loc_00497E0C: var_88 = 2
  loc_00497E54: var_40 = GetSetting("BINGO","ProgDiaria","Vl_Bingo",%StkVar4)
  loc_00497E57: var_48 = 8
  loc_00497E97: Set var_30 = Me
  loc_00497E9E: SSCommand.DispID_A
  loc_00497EB6: var_4 = &H26
  loc_00497EBD: var_80 = &H28
  loc_00497EC4: var_88 = 2
  loc_00497F0C: var_40 = GetSetting("BINGO","ProgDiaria","BolaMaxima",%StkVar4)
  loc_00497F0F: var_48 = 8
  loc_00497F4F: Set var_30 = Me
  loc_00497F56: SSCommand.DispID_A
  loc_00497F6E: var_4 = &H28
  loc_00497F75: var_80 = 2
  loc_00497F7C: var_88 = 3
  loc_00497FC4: var_40 = GetSetting("BINGO","ProgDiaria","TipoRodada",%StkVar4)
  loc_00497FC7: var_48 = 8
  loc_00498007: Set var_30 = var_30
  loc_0049800E: SSCommand.DispID_A
  loc_00498026: var_4 = &H2A
  loc_0049802D: var_80 = 2
  loc_00498034: var_88 = 2
  loc_0049807C: var_40 = GetSetting("BINGO","ProgDiaria","TipoSerie",%StkVar4)
  loc_0049807F: var_48 = 8
  loc_004980BF: Set var_30 = Me
  loc_004980C6: SSCommand.DispID_A
  loc_004980DE: var_4 = &H2C
  loc_004980E5: var_80 = 12
  loc_004980EC: var_88 = 2
  loc_00498134: var_40 = GetSetting("BINGO","ProgDiaria","Qt_CartJogador",%StkVar4)
  loc_00498137: var_48 = 8
  loc_00498177: Set var_30 = Me
  loc_0049817E: SSCommand.DispID_A
  loc_00498196: var_4 = &H2E
  loc_004981A6: var_4 = &H30
  loc_004981C7: var_D0 = Me
  loc_004981E1: Unknown_VTable_Call[edx+54h]
  loc_004981F3: If var_D4 >= 0 Then GoTo loc_00498218
  loc_00498216: GoTo loc_00498222
  loc_00498218: var_128 = 0
  loc_00498222: 
  loc_0049822B: var_4 = &H32
  loc_00498232: var_98 = 0
  loc_00498243: call __vbaDateVar(0, (var_24 = 4296536), 00419F6Ch, 00000054h, (var_24 = 4296536), 00418F58h, Me)
  loc_00498249: fstp real8 ptr var_CC
  loc_0049824F: var_88 = 0
  loc_00498260: call __vbaDateVar(8)
  loc_00498266: fstp real8 ptr var_C4
  loc_00498283: frmProgramacao.Proc_10_16_49BB10(Me, var_C4)
  loc_00498289: var_4 = &H34
  loc_004982AA: var_D0 = Me
  loc_004982C4: Unknown_VTable_Call[eax+54h]
  loc_004982D6: If var_D4 >= 0 Then GoTo loc_004982FB
  loc_004982F3: var_12C = var_D4
  loc_004982F9: GoTo loc_00498305
  loc_004982FB: var_12C = 0
  loc_00498305: 
  loc_0049830E: var_4 = &H36
  loc_0049831A: call __vbaNew(0041C3E0h, (var_24 = 4296536), 00419F6Ch, 00000054h, (var_24 = 4296536), 00418F58h, Me, var_CC)
  loc_00498325: Set var_30 = __vbaNew(0041C3E0h, (var_24 = 4296536), 00419F6Ch, 00000054h, (var_24 = 4296536), 00418F58h, Me, var_CC)
  loc_00498333: Set Me = var_30
  loc_00498342: var_4 = &H38
  loc_00498357: Set var_E0 = eax+3Ch
  loc_0049837D: var_130 = &H4DC0A8
  loc_00498387: GoTo loc_00498393
  loc_00498389: var_130 = &H4DC0A8
  loc_00498393: 
  loc_0049839B: var_80 = &H4DC0A8
  loc_0049839E: var_88 = 9
  loc_004983E0: Unknown_VTable_Call[eax+28h]
  loc_004983F2: If (var_24 <> 4296536) < 0 Then GoTo loc_00498417
  loc_0049840F: var_134 = (var_24 = 4296536)
  loc_00498415: GoTo loc_00498421
  loc_00498417: var_134 = 0
  loc_00498421: var_4 = &H3C
  loc_00498439: Unknown_VTable_Call[edx+50h]
  loc_0049844B: If (var_24 <> 4296536) < 0 Then GoTo loc_00498470
  loc_0049846E: GoTo loc_0049847A
  loc_00498470: var_138 = 0
  loc_0049847A: var_4 = &H3E
  loc_00498496: var_24 = "INSERT INTO Programacao (Data, Vl_Cartela, Vl_Serie," & "Vl_Linha, Vl_Bingo, Qt_BolaMaxima, TipoSerie, Qt_CartJogador,"
  loc_004984C4: var_2C = var_24 & "TipoRodada, Fl_habilitarPreVenda, Situacao)" & 4314608
  loc_004984DA: Unknown_VTable_Call[ecx+30h]
  loc_004984EC: If (var_24 <> 4296536) < 0 Then GoTo loc_00498511
  loc_00498509: var_13C = var_E0
  loc_0049850F: GoTo loc_0049851B
  loc_00498511: var_13C = 0
  loc_0049851B: 
  loc_00498532: var_4 = &H40
  loc_0049854C: Unknown_VTable_Call[ecx+4Ch]
  loc_0049855E: If var_D4 >= 0 Then GoTo loc_00498583
  loc_0049857B: var_140 = var_E0
  loc_00498581: GoTo loc_0049858D
  loc_00498583: var_140 = 0
  loc_0049858D: 
  loc_00498590: var_D8 = var_34
  loc_00498596: var_80 = 80020004h
  loc_0049859D: var_88 = 10
  loc_004985EE: Unknown_VTable_Call[edx+48h]
  loc_00498600: If (var_24 <> 4296536) < 0 Then GoTo loc_00498625
  loc_00498623: GoTo loc_0049862F
  loc_00498625: var_144 = 0
  loc_0049862F: 
  loc_00498632: var_FC = var_30
  loc_00498638: var_30 = 0
  loc_0049864A: Set var_38 = 0
  loc_00498660: Unknown_VTable_Call[ecx+28h]
  loc_00498672: If var_DC >= 0 Then GoTo loc_00498697
  loc_0049868F: var_148 = var_34
  loc_00498695: GoTo loc_004986A1
  loc_00498697: var_148 = 0
  loc_004986A1: 
  loc_004986B4: var_4 = &H42
  loc_004986CE: Unknown_VTable_Call[eax+4Ch]
  loc_004986E0: If var_D4 >= 0 Then GoTo loc_00498705
  loc_004986FD: var_14C = var_D4
  loc_00498703: GoTo loc_0049870F
  loc_00498705: var_14C = 0
  loc_0049870F: 
  loc_00498712: var_D8 = var_34
  loc_00498718: var_80 = 80020004h
  loc_0049871F: var_88 = 10
  loc_00498770: Unknown_VTable_Call[ecx+48h]
  loc_00498782: If (var_24 <> 4296536) < 0 Then GoTo loc_004987A7
  loc_0049879F: var_150 = var_E0
  loc_004987A5: GoTo loc_004987B1
  loc_004987A7: var_150 = 0
  loc_004987B1: 
  loc_004987BA: var_30 = 0
  loc_004987CC: Set var_38 = var_100
  loc_004987E2: Unknown_VTable_Call[eax+28h]
  loc_004987F4: If var_DC >= 0 Then GoTo loc_00498819
  loc_00498811: var_154 = var_DC
  loc_00498817: GoTo loc_00498823
  loc_00498819: var_154 = 0
  loc_00498823: 
  loc_00498836: var_4 = &H44
  loc_00498850: Unknown_VTable_Call[edx+4Ch]
  loc_00498862: If var_D4 >= 0 Then GoTo loc_00498887
  loc_00498885: GoTo loc_00498891
  loc_00498887: var_158 = 0
  loc_00498891: 
  loc_00498894: var_D8 = var_34
  loc_0049889A: var_80 = 80020004h
  loc_004988A1: var_88 = 10
  loc_004988F2: Unknown_VTable_Call[eax+48h]
  loc_00498904: If (var_24 <> 4296536) < 0 Then GoTo loc_00498929
  loc_00498921: var_15C = (var_24 = 4296536)
  loc_00498927: GoTo loc_00498933
  loc_00498929: var_15C = 0
  loc_00498933: 
  loc_0049893C: var_30 = 0
  loc_0049894E: Set var_38 = var_104
  loc_00498964: Unknown_VTable_Call[edx+28h]
  loc_00498976: If var_DC >= 0 Then GoTo loc_0049899B
  loc_00498999: GoTo loc_004989A5
  loc_0049899B: var_160 = 0
  loc_004989A5: 
  loc_004989B8: var_4 = &H46
  loc_004989D2: Unknown_VTable_Call[ecx+4Ch]
  loc_004989E4: If var_D4 >= 0 Then GoTo loc_00498A09
  loc_00498A01: var_164 = var_E0
  loc_00498A07: GoTo loc_00498A13
  loc_00498A09: var_164 = 0
  loc_00498A13: 
  loc_00498A16: var_D8 = var_34
  loc_00498A1C: var_80 = 80020004h
  loc_00498A23: var_88 = 10
  loc_00498A74: Unknown_VTable_Call[edx+48h]
  loc_00498A86: If (var_24 <> 4296536) < 0 Then GoTo loc_00498AAB
  loc_00498AA9: GoTo loc_00498AB5
  loc_00498AAB: var_168 = 0
  loc_00498AB5: 
  loc_00498ABE: var_30 = 0
  loc_00498AD0: Set var_38 = var_108
  loc_00498AE6: Unknown_VTable_Call[ecx+28h]
  loc_00498AF8: If var_DC >= 0 Then GoTo loc_00498B1D
  loc_00498B15: var_16C = var_34
  loc_00498B1B: GoTo loc_00498B27
  loc_00498B1D: var_16C = 0
  loc_00498B27: 
  loc_00498B3A: var_4 = &H48
  loc_00498B54: Unknown_VTable_Call[eax+4Ch]
  loc_00498B66: If var_D4 >= 0 Then GoTo loc_00498B8B
  loc_00498B83: var_170 = var_D4
  loc_00498B89: GoTo loc_00498B95
  loc_00498B8B: var_170 = 0
  loc_00498B95: 
  loc_00498B98: var_D8 = var_34
  loc_00498B9E: var_80 = 80020004h
  loc_00498BA5: var_88 = 10
  loc_00498BF6: Unknown_VTable_Call[ecx+48h]
  loc_00498C08: If (var_24 <> 4296536) < 0 Then GoTo loc_00498C2D
  loc_00498C25: var_174 = var_E0
  loc_00498C2B: GoTo loc_00498C37
  loc_00498C2D: var_174 = 0
  loc_00498C37: 
  loc_00498C40: var_30 = 0
  loc_00498C52: Set var_38 = var_10C
  loc_00498C68: Unknown_VTable_Call[eax+28h]
  loc_00498C7A: If var_DC >= 0 Then GoTo loc_00498C9F
  loc_00498C97: var_178 = var_DC
  loc_00498C9D: GoTo loc_00498CA9
  loc_00498C9F: var_178 = 0
  loc_00498CA9: 
  loc_00498CBC: var_4 = &H4A
  loc_00498CD6: Unknown_VTable_Call[edx+4Ch]
  loc_00498CE8: If var_D4 >= 0 Then GoTo loc_00498D0D
  loc_00498D0B: GoTo loc_00498D17
  loc_00498D0D: var_17C = 0
  loc_00498D17: 
  loc_00498D1A: var_D8 = var_34
  loc_00498D20: var_80 = 80020004h
  loc_00498D27: var_88 = 10
  loc_00498D78: Unknown_VTable_Call[eax+48h]
  loc_00498D8A: If (var_24 <> 4296536) < 0 Then GoTo loc_00498DAF
  loc_00498DA7: var_180 = (var_24 = 4296536)
  loc_00498DAD: GoTo loc_00498DB9
  loc_00498DAF: var_180 = 0
  loc_00498DB9: 
  loc_00498DC2: var_30 = 0
  loc_00498DD4: Set var_38 = var_110
  loc_00498DEA: Unknown_VTable_Call[edx+28h]
  loc_00498DFC: If var_DC >= 0 Then GoTo loc_00498E21
  loc_00498E1F: GoTo loc_00498E2B
  loc_00498E21: var_184 = 0
  loc_00498E2B: 
  loc_00498E3E: var_4 = &H4C
  loc_00498E58: Unknown_VTable_Call[ecx+4Ch]
  loc_00498E6A: If var_D4 >= 0 Then GoTo loc_00498E8F
  loc_00498E87: var_188 = var_E0
  loc_00498E8D: GoTo loc_00498E99
  loc_00498E8F: var_188 = 0
  loc_00498E99: 
  loc_00498E9C: var_D8 = var_34
  loc_00498EA2: var_80 = 80020004h
  loc_00498EA9: var_88 = 10
  loc_00498EFA: Unknown_VTable_Call[edx+48h]
  loc_00498F0C: If (var_24 <> 4296536) < 0 Then GoTo loc_00498F31
  loc_00498F2F: GoTo loc_00498F3B
  loc_00498F31: var_18C = 0
  loc_00498F3B: 
  loc_00498F44: var_30 = 0
  loc_00498F56: Set var_38 = var_114
  loc_00498F6C: Unknown_VTable_Call[ecx+28h]
  loc_00498F7E: If var_DC >= 0 Then GoTo loc_00498FA3
  loc_00498F9B: var_190 = var_34
  loc_00498FA1: GoTo loc_00498FAD
  loc_00498FA3: var_190 = 0
  loc_00498FAD: 
  loc_00498FC0: var_4 = &H4E
  loc_00498FDA: Unknown_VTable_Call[eax+4Ch]
  loc_00498FEC: If var_D4 >= 0 Then GoTo loc_00499011
  loc_00499009: var_194 = var_D4
  loc_0049900F: GoTo loc_0049901B
  loc_00499011: var_194 = 0
  loc_0049901B: 
  loc_0049901E: var_D8 = var_34
  loc_00499024: var_80 = 80020004h
  loc_0049902B: var_88 = 10
  loc_0049907C: Unknown_VTable_Call[ecx+48h]
  loc_0049908E: If (var_24 <> 4296536) < 0 Then GoTo loc_004990B3
  loc_004990AB: var_198 = var_E0
  loc_004990B1: GoTo loc_004990BD
  loc_004990B3: var_198 = 0
  loc_004990BD: 
  loc_004990C6: var_30 = 0
  loc_004990D8: Set var_38 = var_118
  loc_004990EE: Unknown_VTable_Call[eax+28h]
  loc_00499100: If var_DC >= 0 Then GoTo loc_00499125
  loc_0049911D: var_19C = var_DC
  loc_00499123: GoTo loc_0049912F
  loc_00499125: var_19C = 0
  loc_0049912F: 
  loc_00499142: var_4 = &H50
  loc_0049915C: Unknown_VTable_Call[edx+4Ch]
  loc_0049916E: If var_D4 >= 0 Then GoTo loc_00499193
  loc_00499191: GoTo loc_0049919D
  loc_00499193: var_1A0 = 0
  loc_0049919D: 
  loc_004991A0: var_D8 = var_34
  loc_004991A6: var_80 = 80020004h
  loc_004991AD: var_88 = 10
  loc_004991FE: Unknown_VTable_Call[eax+48h]
  loc_00499210: If (var_24 <> 4296536) < 0 Then GoTo loc_00499235
  loc_0049922D: var_1A4 = (var_24 = 4296536)
  loc_00499233: GoTo loc_0049923F
  loc_00499235: var_1A4 = 0
  loc_0049923F: 
  loc_00499248: var_30 = 0
  loc_0049925A: Set var_38 = var_11C
  loc_00499270: Unknown_VTable_Call[edx+28h]
  loc_00499282: If var_DC >= 0 Then GoTo loc_004992A7
  loc_004992A5: GoTo loc_004992B1
  loc_004992A7: var_1A8 = 0
  loc_004992B1: 
  loc_004992C4: var_4 = &H52
  loc_004992DE: Unknown_VTable_Call[ecx+4Ch]
  loc_004992F0: If var_D4 >= 0 Then GoTo loc_00499315
  loc_0049930D: var_1AC = var_E0
  loc_00499313: GoTo loc_0049931F
  loc_00499315: var_1AC = 0
  loc_0049931F: 
  loc_00499322: var_D8 = var_34
  loc_00499328: var_80 = 80020004h
  loc_0049932F: var_88 = 10
  loc_00499380: Unknown_VTable_Call[edx+48h]
  loc_00499392: If (var_24 <> 4296536) < 0 Then GoTo loc_004993B7
  loc_004993B5: GoTo loc_004993C1
  loc_004993B7: var_1B0 = 0
  loc_004993C1: 
  loc_004993CA: var_30 = 0
  loc_004993DC: Set var_38 = var_120
  loc_004993F2: Unknown_VTable_Call[ecx+28h]
  loc_00499404: If var_DC >= 0 Then GoTo loc_00499429
  loc_00499421: var_1B4 = var_34
  loc_00499427: GoTo loc_00499433
  loc_00499429: var_1B4 = 0
  loc_00499433: 
  loc_00499446: var_4 = &H54
  loc_00499460: Unknown_VTable_Call[eax+4Ch]
  loc_00499472: If var_D4 >= 0 Then GoTo loc_00499497
  loc_0049948F: var_1B8 = var_D4
  loc_00499495: GoTo loc_004994A1
  loc_00499497: var_1B8 = 0
  loc_004994A1: 
  loc_004994A4: var_D8 = var_34
  loc_004994AA: var_80 = 80020004h
  loc_004994B1: var_88 = 10
  loc_00499502: Unknown_VTable_Call[ecx+48h]
  loc_00499514: If (var_24 <> 4296536) < 0 Then GoTo loc_00499539
  loc_00499531: var_1BC = var_E0
  loc_00499537: GoTo loc_00499543
  loc_00499539: var_1BC = 0
  loc_00499543: 
  loc_0049954C: var_30 = 0
  loc_0049955E: Set var_38 = var_124
  loc_00499574: Unknown_VTable_Call[eax+28h]
  loc_00499586: If var_DC >= 0 Then GoTo loc_004995AB
  loc_004995A3: var_1C0 = var_DC
  loc_004995A9: GoTo loc_004995B5
  loc_004995AB: var_1C0 = 0
  loc_004995B5: 
  loc_004995C8: var_4 = &H56
  loc_004995D8: Set var_E0 = 0
  loc_004995DE: GoTo loc_004997E0
  loc_004995E3: var_4 = &H59
  loc_004995F2: var_28 = "Form_Load"
  loc_00499600: var_24 = "frmProgramacao"
  loc_0049960E: Proc_004D89D0(var_24, var_24, var_28)
  loc_00499613: var_E4 = Proc_004D89D0(var_24, var_24, var_28)
  loc_00499632: var_1C4 = Proc_004D89D0(var_24, var_24, var_28)
  loc_0049963F: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_00499665
  loc_00499648: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004997C0
  loc_00499655: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_004997D1
  loc_0049966C: call Err(0041C510h, 00000028h, var_34, var_38)
  loc_00499677: Set var_34 = Err(0041C510h, 00000028h, var_34, var_38)
  loc_0049967D: var_D8 = var_34
  loc_00499683: var_70 = 80020004h
  loc_0049968A: var_78 = 10
  loc_00499691: var_60 = 80020004h
  loc_00499698: var_68 = 10
  loc_0049969F: var_50 = 80020004h
  loc_004996A6: var_58 = 10
  loc_004996AD: var_40 = 80020004h
  loc_004996B4: var_48 = 10
  loc_004996BB: call Err
  loc_004996C6: Set 0 = Err
  loc_004996E8: Unknown_VTable_Call[ecx+1Ch]
  loc_004996FA: If var_D4 >= 0 Then GoTo loc_0049971F
  loc_00499717: var_1C8 = (var_24 = 4296536)
  loc_0049971D: GoTo loc_00499729
  loc_0049971F: var_1C8 = 0
  loc_00499729: 
  loc_0049974F: Unknown_VTable_Call[edx+44h]
  loc_00499761: If var_DC >= 0 Then GoTo loc_00499786
  loc_00499784: GoTo loc_00499790
  loc_00499786: var_1CC = 0
  loc_00499790: 
  loc_004997BE: GoTo loc_004997E0
  loc_004997C0: var_4 = &H5D
  loc_004997C9: Resume
  loc_004997CF: GoTo loc_004997E0
  loc_004997D1: var_4 = &H5F
  loc_004997DA: Resume
  loc_004997E0: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_34, 004188D4h, 00000044h, var_34, var_34, 004188D4h)
  loc_004997EC: GoTo loc_00499838
  loc_00499837: Exit Sub
  loc_00499838: 
End Sub

Private Sub Form_Unload(Cancel As Integer) '499870
  loc_00499899: var_14 = &H404A98
  loc_004998B2: var_C = 0
  loc_004998C5: var_4 = 1
  loc_004998CC: var_4 = 2
  loc_004998D5: On Error Resume Next
  loc_004998FA: Set var_2C = var_2C
  loc_00499905: SSCommand.DispID_A
  loc_00499929: SaveSetting("BINGO","ProgDiaria","Vl_Cartela",CStr(var_40))
  loc_00499969: Set var_2C = var_2C
  loc_00499974: SSCommand.DispID_A
  loc_00499998: SaveSetting("BINGO","ProgDiaria","Vl_Serie",CStr(var_40))
  loc_004999D8: Set var_2C = var_2C
  loc_004999E3: SSCommand.DispID_A
  loc_00499A07: SaveSetting("BINGO","ProgDiaria","Vl_Linha",CStr(var_40))
  loc_00499A47: Set var_2C = var_2C
  loc_00499A52: SSCommand.DispID_A
  loc_00499A76: SaveSetting("BINGO","ProgDiaria","Vl_Bingo",CStr(var_40))
  loc_00499AB6: Set var_2C = var_2C
  loc_00499AC1: SSCommand.DispID_A
  loc_00499AE5: SaveSetting("BINGO","ProgDiaria","BolaMaxima",CStr(var_40))
  loc_00499B25: Set var_2C = var_2C
  loc_00499B30: SSCommand.DispID_A
  loc_00499B54: SaveSetting("BINGO","ProgDiaria","TipoRodada",CStr(var_40))
  loc_00499B94: Set var_2C = var_2C
  loc_00499B9F: SSCommand.DispID_A
  loc_00499BC3: SaveSetting("BINGO","ProgDiaria","TipoSerie",CStr(var_40))
  loc_00499C03: Set var_2C = var_2C
  loc_00499C0E: SSCommand.DispID_A
  loc_00499C32: SaveSetting("BINGO","ProgDiaria","Qt_CartJogador",CStr(var_40))
  loc_00499C53: GoTo loc_00499E55
  loc_00499C58: var_4 = &H15
  loc_00499C67: var_28 = "Form_Unload"
  loc_00499C75: var_24 = "frmProgramacao"
  loc_00499C83: Proc_004D89D0(var_24, var_28, ecx)
  loc_00499C88: var_C8 = Proc_004D89D0(var_24, var_28, ecx)
  loc_00499CA7: var_E0 = Proc_004D89D0(var_24, var_28, ecx)
  loc_00499CB4: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_00499CDA
  loc_00499CBD: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_00499E35
  loc_00499CCA: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_00499E46
  loc_00499CE1: call Err(00000000h, 00000000h, 0000002Eh, 00000000h)
  loc_00499CEC: Set var_30 = Err(00000000h, 00000000h, 0000002Eh, 00000000h)
  loc_00499CF2: var_C0 = var_30
  loc_00499CF8: var_68 = 80020004h
  loc_00499CFF: var_70 = 10
  loc_00499D06: var_58 = 80020004h
  loc_00499D0D: var_60 = 10
  loc_00499D14: var_48 = 80020004h
  loc_00499D1B: var_50 = 10
  loc_00499D22: var_38 = 80020004h
  loc_00499D29: var_40 = 10
  loc_00499D30: call Err
  loc_00499D41: var_B8 = Err
  loc_00499D5D: Unknown_VTable_Call[edx+1Ch]
  loc_00499D6F: If var_BC >= 0 Then GoTo loc_00499D94
  loc_00499D92: GoTo loc_00499D9E
  loc_00499D94: var_E4 = 0
  loc_00499D9E: 
  loc_00499DC4: Unknown_VTable_Call[eax+44h]
  loc_00499DD6: If var_C4 >= 0 Then GoTo loc_00499DFB
  loc_00499DF3: var_E8 = var_C4
  loc_00499DF9: GoTo loc_00499E05
  loc_00499DFB: var_E8 = 0
  loc_00499E05: 
  loc_00499E33: GoTo loc_00499E55
  loc_00499E35: var_4 = &H19
  loc_00499E3E: Resume
  loc_00499E44: GoTo loc_00499E55
  loc_00499E46: var_4 = &H1B
  loc_00499E4F: Resume
  loc_00499E55: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, var_30, var_30, 004188D4h)
  loc_00499E60: GoTo loc_00499EA4
  loc_00499EA3: Exit Sub
  loc_00499EA4: Exit Sub
End Sub

Private Sub txtVl_Bingo_UnknownEvent_11 '49AE30
  Dim var_B8 As Me
  Dim var_30 As Me
  loc_0049AE59: var_14 = &H404E10
  loc_0049AE72: var_C = 0
  loc_0049AE85: var_4 = 1
  loc_0049AE8C: var_4 = 2
  loc_0049AE95: On Error Resume Next
  loc_0049AE9B: var_4 = 4
  loc_0049AEAF: Call frmProgramacao.)
  loc_0049AEC2: If var_B8 >= 0 Then GoTo loc_0049AEE7
  loc_0049AEE5: GoTo loc_0049AEF1
  loc_0049AEE7: var_E0 = 0
  loc_0049AEF1: GoTo loc_0049B0F3
  loc_0049AEF6: var_4 = 7
  loc_0049AF05: var_28 = "txtVl_Bingo_KeyPress"
  loc_0049AF13: var_24 = "frmProgramacao"
  loc_0049AF21: Proc_004D89D0(var_24, var_28, ecx)
  loc_0049AF26: var_C8 = Proc_004D89D0(var_24, var_28, ecx)
  loc_0049AF45: var_E4 = Proc_004D89D0(var_24, var_28, ecx)
  loc_0049AF52: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0049AF78
  loc_0049AF5B: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0049B0D3
  loc_0049AF68: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0049B0E4
  loc_0049AF7F: call Err(0041CE4Ch, 0000072Ch, Cancel, 00000001h)
  loc_0049AF8A: Set var_30 = Err(0041CE4Ch, 0000072Ch, Cancel, 00000001h)
  loc_0049AF90: var_C0 = var_30
  loc_0049AF96: var_68 = 80020004h
  loc_0049AF9D: var_70 = 10
  loc_0049AFA4: var_58 = 80020004h
  loc_0049AFAB: var_60 = 10
  loc_0049AFB2: var_48 = 80020004h
  loc_0049AFB9: var_50 = 10
  loc_0049AFC0: var_38 = 80020004h
  loc_0049AFC7: var_40 = 10
  loc_0049AFCE: call Err
  loc_0049AFDF: var_B8 = Err
  loc_0049AFFB: Me.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_0049B000: var_BC = var_B8
  loc_0049B00D: If var_B8 >= 0 Then GoTo loc_0049B032
  loc_0049B02A: var_E8 = var_B8
  loc_0049B030: GoTo loc_0049B03C
  loc_0049B032: var_E8 = 0
  loc_0049B03C: 
  loc_0049B062: Me = var_B4
  loc_0049B067: var_C4 = var_30
  loc_0049B074: If var_30 >= 0 Then GoTo loc_0049B099
  loc_0049B091: var_EC = var_30
  loc_0049B097: GoTo loc_0049B0A3
  loc_0049B099: var_EC = 0
  loc_0049B0A3: 
  loc_0049B0D1: GoTo loc_0049B0F3
  loc_0049B0D3: var_4 = 11
  loc_0049B0DC: Resume
  loc_0049B0E2: GoTo loc_0049B0F3
  loc_0049B0E4: var_4 = 13
  loc_0049B0ED: Resume
  loc_0049B0F3: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_0049B0FE: GoTo loc_0049B142
  loc_0049B141: Exit Sub
  loc_0049B142: Exit Sub
End Sub

Private Sub grd_UnknownEvent_C '499ED0
  Dim var_2C As Label
  Dim var_30 As Me
  loc_00499EF9: var_14 = &H404B88
  loc_00499F12: var_C = 0
  loc_00499F25: var_4 = 1
  loc_00499F2C: var_4 = 2
  loc_00499F35: On Error Resume Next
  loc_00499F3B: var_4 = 4
  loc_00499F49: edx+3Ah = edx+3Ah - 0001h
  loc_00499F5A: var_4 = 6
  loc_00499F75: Set var_2C = var_2C
  loc_00499F7B: var_F8 = var_2C
  loc_00499F89: call __vbaStrI2(eax+3Ah, Me, 00000001h, edi, esi, ebx)
  loc_00499FA6: var_68 = __vbaStrI2(eax+3Ah, Me, 00000001h, edi, esi, ebx) & "Rodada"
  loc_00499FA9: var_70 = 8
  loc_00499FB0: var_C8 = &H418F58
  loc_00499FBA: var_D0 = 8
  loc_00499FCD: var_50 = 8
  loc_00499FD3: var_B8 = &H41893C
  loc_00499FDD: var_C0 = 8
  loc_00499FF0: var_40 = 8
  loc_0049A000: setnle al
  loc_0049A00C: var_B0 = 11
  loc_0049A029: var_60 = IIf(11, var_40, var_50)
  loc_0049A02F: var_E8 = &H418F58
  loc_0049A039: var_F0 = 8
  loc_0049A05F: setz al
  loc_0049A06B: var_E0 = 11
  loc_0049A0AE: var_28 = CStr(IIf(11, 8, 8 & ""))
  loc_0049A0C4: Unknown_VTable_Call[ecx+54h]
  loc_0049A0D6: If var_FC >= 0 Then GoTo loc_0049A0FB
  loc_0049A0F3: var_120 = var_2C
  loc_0049A0F9: GoTo loc_0049A105
  loc_0049A0FB: var_120 = 0
  loc_0049A105: 
  loc_0049A15C: GoTo loc_0049A35E
  loc_0049A161: var_4 = 9
  loc_0049A170: var_28 = "grd_AfterDelete"
  loc_0049A17E: var_24 = "frmProgramacao"
  loc_0049A18C: Proc_004D89D0(var_24, var_24, var_28)
  loc_0049A191: var_108 = Proc_004D89D0(var_24, var_24, var_28)
  loc_0049A1B0: var_124 = Proc_004D89D0(var_24, var_24, var_28)
  loc_0049A1BD: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_0049A1E3
  loc_0049A1C6: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_0049A33E
  loc_0049A1D3: If Proc_004D89D0(var_24, var_24, var_28) = 0 Then GoTo loc_0049A34F
  loc_0049A1EA: call Err(00000009h, 11, var_40, var_50)
  loc_0049A1F5: Set var_30 = Err(00000009h, 11, var_40, var_50)
  loc_0049A1FB: var_100 = var_30
  loc_0049A201: var_68 = 80020004h
  loc_0049A208: var_70 = 10
  loc_0049A20F: var_58 = 80020004h
  loc_0049A216: var_60 = 10
  loc_0049A21D: var_48 = 80020004h
  loc_0049A224: var_50 = 10
  loc_0049A22B: var_38 = 80020004h
  loc_0049A232: var_40 = 10
  loc_0049A239: call Err
  loc_0049A244: Set var_2C = Err
  loc_0049A24A: var_F8 = var_2C
  loc_0049A266: var_F4 = lblQt_Rodada.Backdrop
  loc_0049A278: If var_F4 >= 0 Then GoTo loc_0049A29D
  loc_0049A295: var_128 = var_2C
  loc_0049A29B: GoTo loc_0049A2A7
  loc_0049A29D: var_128 = 0
  loc_0049A2A7: 
  loc_0049A2CD: Me = var_F4
  loc_0049A2D2: var_104 = var_30
  loc_0049A2DF: If var_30 >= 0 Then GoTo loc_0049A304
  loc_0049A2FC: var_12C = var_30
  loc_0049A302: GoTo loc_0049A30E
  loc_0049A304: var_12C = 0
  loc_0049A30E: 
  loc_0049A33C: GoTo loc_0049A35E
  loc_0049A33E: var_4 = 13
  loc_0049A347: Resume
  loc_0049A34D: GoTo loc_0049A35E
  loc_0049A34F: var_4 = 15
  loc_0049A358: Resume
  loc_0049A35E: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 8, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_0049A369: GoTo loc_0049A3BF
  loc_0049A3BE: Exit Sub
  loc_0049A3BF: Exit Sub
End Sub

Private Sub grd_UnknownEvent_14 '49A3F0
  Dim var_30 As Me
  loc_0049A419: var_14 = &H404C30
  loc_0049A432: var_C = 0
  loc_0049A445: var_4 = 1
  loc_0049A44C: var_4 = 2
  loc_0049A455: On Error Resume Next
  loc_0049A45B: var_4 = 4
  loc_0049A466: var_7C = Cancel
  loc_0049A46A: var_84 = 2
  loc_0049A4CF: SSCommand.DispID_A
  loc_0049A4EF: Me.QueryInterface
  loc_0049A50F: var_54.QueryInterface
  loc_0049A524: var_24 = var_64
  loc_0049A53A: Unknown_VTable_Call[edx+000000D4h]
  loc_0049A54F: If var_BC >= 0 Then GoTo loc_0049A577
  loc_0049A575: GoTo loc_0049A581
  loc_0049A577: var_E4 = 0
  loc_0049A581: 
  loc_0049A5B8: GoTo loc_0049A7BA
  loc_0049A5BD: var_4 = 7
  loc_0049A5CC: var_28 = "grd_HeadClick"
  loc_0049A5DA: var_24 = "frmProgramacao"
  loc_0049A5E8: Proc_004D89D0(var_28, edx, var_24)
  loc_0049A5ED: var_CC = Proc_004D89D0(var_28, edx, var_24)
  loc_0049A60C: var_E8 = Proc_004D89D0(var_28, edx, var_24)
  loc_0049A619: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_0049A63F
  loc_0049A622: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_0049A79A
  loc_0049A62F: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_0049A7AB
  loc_0049A646: call Err(eax+34h, 00419CCCh, 000000D4h, eax+34h)
  loc_0049A651: Set var_30 = Err(eax+34h, 00419CCCh, 000000D4h, eax+34h)
  loc_0049A657: var_C4 = var_30
  loc_0049A65D: var_6C = 80020004h
  loc_0049A664: var_74 = 10
  loc_0049A66B: var_5C = 80020004h
  loc_0049A672: var_64 = 10
  loc_0049A679: var_4C = 80020004h
  loc_0049A680: var_54 = 10
  loc_0049A687: var_3C = 80020004h
  loc_0049A68E: var_44 = 10
  loc_0049A695: call Err
  loc_0049A6A6: var_BC = Err
  loc_0049A6C2: Unknown_VTable_Call[eax+1Ch]
  loc_0049A6D4: If var_C0 >= 0 Then GoTo loc_0049A6F9
  loc_0049A6F1: var_EC = var_C0
  loc_0049A6F7: GoTo loc_0049A703
  loc_0049A6F9: var_EC = 0
  loc_0049A703: 
  loc_0049A729: Unknown_VTable_Call[ecx+44h]
  loc_0049A73B: If var_C8 >= 0 Then GoTo loc_0049A760
  loc_0049A758: var_F0 = var_30
  loc_0049A75E: GoTo loc_0049A76A
  loc_0049A760: var_F0 = 0
  loc_0049A76A: 
  loc_0049A798: GoTo loc_0049A7BA
  loc_0049A79A: var_4 = 11
  loc_0049A7A3: Resume
  loc_0049A7A9: GoTo loc_0049A7BA
  loc_0049A7AB: var_4 = 13
  loc_0049A7B4: Resume
  loc_0049A7BA: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, var_30, var_30, 004188D4h)
  loc_0049A7C5: GoTo loc_0049A80D
  loc_0049A80C: Exit Sub
  loc_0049A80D: Exit Sub
End Sub

Private Sub txtVl_Cartela_UnknownEvent_11 '49B170
  Dim var_2C As Me
  Dim var_30 As Me
  loc_0049B199: var_14 = &H404EB0
  loc_0049B1B2: var_C = 0
  loc_0049B1C5: var_4 = 1
  loc_0049B1CC: var_4 = 2
  loc_0049B1D5: On Error Resume Next
  loc_0049B1DB: var_4 = 4
  loc_0049B1F3: If Cancel <> 0 Then GoTo loc_0049B20D
  loc_0049B1F5: var_4 = 6
  loc_0049B20D: GoTo loc_0049B40F
  loc_0049B212: var_4 = 11
  loc_0049B221: var_28 = "txtVl_Cartela_KeyPress"
  loc_0049B22F: var_24 = "frmProgramacao"
  loc_0049B23D: Proc_004D89D0(var_24, var_28, ecx)
  loc_0049B242: var_C8 = Proc_004D89D0(var_24, var_28, ecx)
  loc_0049B261: var_E0 = Proc_004D89D0(var_24, var_28, ecx)
  loc_0049B26E: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0049B294
  loc_0049B277: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0049B3EF
  loc_0049B284: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0049B400
  loc_0049B29B: call Err(00000001h, edi, esi, ebx)
  loc_0049B2A6: Set var_30 = Err(00000001h, edi, esi, ebx)
  loc_0049B2AC: var_C0 = var_30
  loc_0049B2B2: var_68 = 80020004h
  loc_0049B2B9: var_70 = 10
  loc_0049B2C0: var_58 = 80020004h
  loc_0049B2C7: var_60 = 10
  loc_0049B2CE: var_48 = 80020004h
  loc_0049B2D5: var_50 = 10
  loc_0049B2DC: var_38 = 80020004h
  loc_0049B2E3: var_40 = 10
  loc_0049B2EA: call Err
  loc_0049B2F5: Set var_2C = Err
  loc_0049B2FB: var_B8 = var_2C
  loc_0049B317: Me.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_0049B31C: var_BC = var_2C
  loc_0049B329: If var_2C >= 0 Then GoTo loc_0049B34E
  loc_0049B346: var_E4 = var_2C
  loc_0049B34C: GoTo loc_0049B358
  loc_0049B34E: var_E4 = 0
  loc_0049B358: 
  loc_0049B37E: Me = var_B4
  loc_0049B383: var_C4 = var_30
  loc_0049B390: If var_30 >= 0 Then GoTo loc_0049B3B5
  loc_0049B3AD: var_E8 = var_30
  loc_0049B3B3: GoTo loc_0049B3BF
  loc_0049B3B5: var_E8 = 0
  loc_0049B3BF: 
  loc_0049B3ED: GoTo loc_0049B40F
  loc_0049B3EF: var_4 = 15
  loc_0049B3F8: Resume
  loc_0049B3FE: GoTo loc_0049B40F
  loc_0049B400: var_4 = &H11
  loc_0049B409: Resume
  loc_0049B40F: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_0049B41A: GoTo loc_0049B45E
  loc_0049B45D: Exit Sub
  loc_0049B45E: Exit Sub
End Sub

Private Sub cmdVisualizar_UnknownEvent_9 '496850
  Dim var_2C As SSCommand
  Dim  As DataObject
  loc_00496879: var_14 = &H404678
  loc_00496892: var_C = 0
  loc_004968A5: var_4 = 1
  loc_004968AC: var_4 = 2
  loc_004968B5: On Error Resume Next
  loc_004968BB: var_4 = 4
  loc_004968CB: If word ptr [edx+38h] = 0 Then GoTo loc_00497105
  loc_004968F0: Set var_2C = Me
  loc_004968FB: SSCommand.DispID_A
  loc_00496904: var_140 = "DD/MM/YYYY"
  loc_0049690E: var_148 = 8
  loc_00496921: var_58 = 8
  loc_00496955: Set var_30 = Me
  loc_00496963: SSCommand.DispID_A
  loc_0049696C: var_160 = "HH:MM:SS"
  loc_00496976: var_168 = 8
  loc_004969AB: var_A8 = Format(var_88, 8)
  loc_004969C9: Set var_34 = var_34
  loc_004969D7: SSCommand.DispID_A
  loc_004969E0: var_170 = "DD/MM/YYYY"
  loc_004969EA: var_178 = 8
  loc_00496A3D: Set var_38 = Me
  loc_00496A4B: SSCommand.DispID_A
  loc_00496A54: var_190 = "HH:MM:SS"
  loc_00496A5E: var_198 = 8
  loc_00496A93: var_128 = Format(var_108, 8)
  loc_00496A99: var_180 = &H41961C
  loc_00496AA3: var_188 = 8
  loc_00496ADE: call __vbaDateVar(Format(var_C8, 8) & &H41961C & &H41961C, 00000001h, 00000001h, 00000000h, 00000000h, 00000001h, 00000001h, 00000001h, 00000001h)
  loc_00496AEA: call __vbaDateR8
  loc_00496AF0: fstp real8 ptr var_1B0
  loc_00496AF6: var_150 = &H41961C
  loc_00496B00: var_158 = 8
  loc_00496B35: call __vbaDateVar(Format(var_48, var_58) & &H41961C & &H41961C)
  loc_00496B41: call __vbaDateR8
  loc_00496B47: fstp real8 ptr var_1A8
  loc_00496B64: frmProgramacao.Proc_10_16_49BB10(Me, var_1A8)
  loc_00496C22: frmProgramacao.Proc_10_17_49E0A0(Me, var_19C, 00000012h, var_48, var_58)
  loc_00496C28: var_4 = 10
  loc_00496C2F: var_140 = "&Nova Seleção"
  loc_00496C39: var_148 = 8
  loc_00496C92: var_2C.AutoSize
  loc_00496CA1: var_4 = 12
  loc_00496CB1: var_4 = 14
  loc_00496CD0: Set var_2C = Me
  loc_00496CDB: SSCommand.DispID_A
  loc_00496D1E: Set var_30 = var_30
  loc_00496D25: SSCommand.DispID_A
  loc_00496D47: var_4 = 16
  loc_00496D66: Set var_2C = var_2C
  loc_00496D71: SSCommand.DispID_A
  loc_00496DB4: Set var_30 = var_30
  loc_00496DBB: SSCommand.DispID_A
  loc_00496DDD: var_4 = &H12
  loc_00496DFC: Set var_2C = var_2C
  loc_00496E07: SSCommand.DispID_A
  loc_00496E4A: Set var_30 = var_30
  loc_00496E51: SSCommand.DispID_A
  loc_00496E73: var_4 = &H14
  loc_00496E92: Set var_2C = var_2C
  loc_00496E9D: SSCommand.DispID_A
  loc_00496EE0: Set var_30 = var_30
  loc_00496EE7: SSCommand.DispID_A
  loc_00496F09: var_4 = &H16
  loc_00496F2B: Set var_2C = var_2C
  loc_00496F32: Dim  As Variant:  = .SetFocus
  loc_00496F44: var_4 = &H18
  loc_00496F6E: SSCommand.DispID_A
  loc_00496F92: SaveSetting("BINGO","ProgDiaria","Dt_Inicio",CStr(Me))
  loc_00496FB3: var_4 = &H1A
  loc_00496FDD: SSCommand.DispID_A
  loc_00497001: SaveSetting("BINGO","ProgDiaria","Hr_Inicio",CStr(Me))
  loc_00497022: var_4 = &H1C
  loc_0049704C: SSCommand.DispID_A
  loc_00497070: SaveSetting("BINGO","ProgDiaria","Dt_Fim",CStr(Me))
  loc_00497091: var_4 = &H1E
  loc_004970BB: SSCommand.DispID_A
  loc_004970DF: SaveSetting("BINGO","ProgDiaria","Hr_Fim",CStr(Me))
  loc_00497100: GoTo loc_004972E6
  loc_00497105: var_4 = &H22
  loc_0049710C: var_40 = 0
  loc_00497113: var_48 = 9
  loc_0049715C: call __vbaLateIdStAd(Me, Me, 00000009h, 00000000h, 00000000h, 00000000h, 00000000h, 00000000h, 00000000h)
  loc_00497177: var_4 = &H24
  loc_00497197: frmProgramacao.Proc_10_17_49E0A0(Me)
  loc_0049719D: var_4 = &H26
  loc_004971A4: var_140 = "Definir &Programação"
  loc_004971AE: var_148 = 8
  loc_00497207: var_2C.AutoSize
  loc_00497216: var_4 = &H28
  loc_00497237: var_1B4 = Me
  loc_00497251: Unknown_VTable_Call[edx+54h]
  loc_00497263: If var_1B8 >= 0 Then GoTo loc_00497288
  loc_00497286: GoTo loc_00497292
  loc_00497288: var_1DC = 0
  loc_00497292: 
  loc_0049729B: var_4 = &H2A
  loc_004972AB: var_4 = &H2C
  loc_004972CD: Set var_2C = Me
  loc_004972D4: Dim  As Variant:  = .SetFocus
  loc_004972E6: GoTo loc_004974E8
  loc_004972EB: var_4 = &H31
  loc_004972FA: var_28 = "cmdVisualizar_Click"
  loc_00497308: var_24 = "frmProgramacao"
  loc_00497316: Proc_004D89D0(var_24, var_28, ecx)
  loc_0049731B: var_1C4 = Proc_004D89D0(var_24, var_28, ecx)
  loc_0049733A: var_1E0 = Proc_004D89D0(var_24, var_28, ecx)
  loc_00497347: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_0049736D
  loc_00497350: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_004974C8
  loc_0049735D: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_004974D9
  loc_00497374: call Err(80011000h, 00000000h, var_2C, 00419F6Ch)
  loc_0049737F: Set var_30 = Err(80011000h, 00000000h, var_2C, 00419F6Ch)
  loc_00497385: var_1BC = var_30
  loc_0049738B: var_70 = 80020004h
  loc_00497392: var_78 = 10
  loc_00497399: var_60 = 80020004h
  loc_004973A0: var_68 = 10
  loc_004973A7: var_50 = 80020004h
  loc_004973AE: var_58 = 10
  loc_004973B5: var_40 = 80020004h
  loc_004973BC: var_48 = 10
  loc_004973C3: call Err
  loc_004973D4: var_1B4 = Err
  loc_004973F0: Unknown_VTable_Call[edx+1Ch]
  loc_00497402: If var_1B8 >= 0 Then GoTo loc_00497427
  loc_00497425: GoTo loc_00497431
  loc_00497427: var_1E4 = 0
  loc_00497431: 
  loc_00497457: Unknown_VTable_Call[eax+44h]
  loc_00497469: If var_1C0 >= 0 Then GoTo loc_0049748E
  loc_00497486: var_1E8 = var_1C0
  loc_0049748C: GoTo loc_00497498
  loc_0049748E: var_1E8 = 0
  loc_00497498: 
  loc_004974C6: GoTo loc_004974E8
  loc_004974C8: var_4 = &H35
  loc_004974D1: Resume
  loc_004974D7: GoTo loc_004974E8
  loc_004974D9: var_4 = &H37
  loc_004974E2: Resume
  loc_004974E8: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, var_30, var_30, 004188D4h)
  loc_004974F4: GoTo loc_00497597
  loc_00497596: Exit Sub
  loc_00497597: Exit Sub
End Sub

Private Sub cboTipoRodada_UnknownEvent_10 '490BB0
  loc_00490BD9: var_14 = &H403E18
  loc_00490BF2: var_C = 0
  loc_00490C05: var_4 = 1
  loc_00490C0C: var_4 = 2
  loc_00490C15: On Error Resume Next
  loc_00490C1B: var_4 = 4
  loc_00490C22: var_78 = FFFFFFFFh
  loc_00490C29: var_80 = 11
  loc_00490C69: Set var_2C = var_2C
  loc_00490C70: SSCommand.DispID_A
  loc_00490C7F: GoTo loc_00490E81
  loc_00490C84: var_4 = 7
  loc_00490C93: var_28 = "cboTipoRodada_KeyPress"
  loc_00490CA1: var_24 = "frmProgramacao"
  loc_00490CAF: Proc_004D89D0(var_28, edx, var_24)
  loc_00490CB4: var_C8 = Proc_004D89D0(var_28, edx, var_24)
  loc_00490CD3: var_E0 = Proc_004D89D0(var_28, edx, var_24)
  loc_00490CE0: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_00490D06
  loc_00490CE9: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_00490E61
  loc_00490CF6: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_00490E72
  loc_00490D0D: call Err(00000001h, edi, esi, ebx)
  loc_00490D18: Set var_30 = Err(00000001h, edi, esi, ebx)
  loc_00490D1E: var_C0 = var_30
  loc_00490D24: var_68 = 80020004h
  loc_00490D2B: var_70 = 10
  loc_00490D32: var_58 = 80020004h
  loc_00490D39: var_60 = 10
  loc_00490D40: var_48 = 80020004h
  loc_00490D47: var_50 = 10
  loc_00490D4E: var_38 = 80020004h
  loc_00490D55: var_40 = 10
  loc_00490D5C: call Err
  loc_00490D6D: var_B8 = Err
  loc_00490D89: Unknown_VTable_Call[eax+1Ch]
  loc_00490D9B: If var_BC >= 0 Then GoTo loc_00490DC0
  loc_00490DB8: var_E4 = var_BC
  loc_00490DBE: GoTo loc_00490DCA
  loc_00490DC0: var_E4 = 0
  loc_00490DCA: 
  loc_00490DF0: Unknown_VTable_Call[ecx+44h]
  loc_00490E02: If var_C4 >= 0 Then GoTo loc_00490E27
  loc_00490E1F: var_E8 = var_30
  loc_00490E25: GoTo loc_00490E31
  loc_00490E27: var_E8 = 0
  loc_00490E31: 
  loc_00490E5F: GoTo loc_00490E81
  loc_00490E61: var_4 = 11
  loc_00490E6A: Resume
  loc_00490E70: GoTo loc_00490E81
  loc_00490E72: var_4 = 13
  loc_00490E7B: Resume
  loc_00490E81: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, var_30, var_30, 004188D4h)
  loc_00490E8C: GoTo loc_00490ED0
  loc_00490ECF: Exit Sub
  loc_00490ED0: Exit Sub
End Sub

Private Sub cmdAtualizar_UnknownEvent_9 '4913F0
  loc_00491419: var_14 = &H403F90
  loc_00491432: var_C = 0
  loc_00491445: var_4 = 1
  loc_0049144C: var_4 = 2
  loc_00491455: On Error Resume Next
  loc_0049145B: var_4 = 4
  loc_00491462: call Beep(00000001h, edi, esi, ebx)
  loc_00491468: var_4 = 6
  loc_0049146F: var_78 = 80020004h
  loc_00491476: var_80 = 10
  loc_0049147D: var_68 = 80020004h
  loc_00491484: var_70 = 10
  loc_0049148B: var_148 = "Programação Diária"
  loc_00491495: var_150 = 8
  loc_004914AE: var_138 = "Confirma Atualização da Programação ?"
  loc_004914B8: var_140 = 8
  loc_004914E6: MsgBox 8, 292, 8, 10, 10
  loc_004914F1: setz cl
  loc_00491521: If word ptr var_1A0 = 0 Then GoTo loc_00493A7A
  loc_00491527: var_4 = 8
  loc_00491533: Var_Ret_1 = 0000000Bh
  loc_00491543: Me.MousePointer = Var_Ret_1
  loc_00491558: If var_1A0 >= 0 Then GoTo loc_0049157D
  loc_0049157B: GoTo loc_00491587
  loc_0049157D: var_20C = 0
  loc_00491587: var_4 = 10
  loc_0049158E: var_138 = &H41961C
  loc_00491598: var_140 = 8
  loc_004915BA: Set var_30 = Me
  loc_004915C5: SSCommand.DispID_A
  loc_004915DA: var_60 = var_30 & &H41961C
  loc_00491604: SSCommand.DispID_A
  loc_00491612: 10 = 0 & &H41961C
  loc_00491619: call __vbaDateVar(10, 00000000h, var_60, 00000000h, 00000000h, Me)
  loc_0049162C: Proc_004833F0(__vbaDateVar(10, 00000000h, var_60, 00000000h, 00000000h, Me), 10, var_90)
  loc_00491631: var_168 = &H41961C
  loc_0049163B: var_170 = 8
  loc_0049165D: Set var_38 = var_38
  loc_0049166B: SSCommand.DispID_A
  loc_004916A2: Set var_3C = Me
  loc_004916B0: SSCommand.DispID_A
  loc_004916C1: var_F0 = 0 & &H41961C
  loc_004916C8: call __vbaDateVar(var_F0, 00000000h, var_C0 & &H41961C, 00000000h, 00000000h, var_90)
  loc_004916DB: Proc_004833F0(var_100, var_F0, var_E0)
  loc_004916F9: var_210 = &H4DC0A8
  loc_00491703: GoTo loc_0049170F
  loc_00491705: var_210 = &H4DC0A8
  loc_0049170F: 
  loc_0049171D: var_128 = 80020004h
  loc_00491727: var_130 = 10
  loc_00491737: call __vbaFreeVarg
  loc_0049173D: var_148 = "DELETE FROM Programacao Where Data >= '"
  loc_00491747: var_150 = 8
  loc_00491751: var_158 = "' and Data <= '"
  loc_0049175B: var_160 = 8
  loc_00491765: var_178 = &H41A750
  loc_0049176F: var_180 = 8
  loc_004917E5: var_28 = CStr(8 & &H41A750 & &H41A750 & &H41A750 & &H41A750)
  loc_004917FB: Unknown_VTable_Call[ecx+40h]
  loc_0049180D: If var_1A4 >= 0 Then GoTo loc_00491832
  loc_0049182A: var_214 = &H4DC0A8
  loc_00491830: GoTo loc_0049183C
  loc_00491832: var_214 = 0
  loc_0049183C: 
  loc_004918CC: var_4 = 13
  loc_004918E8: Unknown_VTable_Call[ecx+0000013Ch]
  loc_004918FD: If &H4DC0A8 >= 0 Then GoTo loc_00491925
  loc_0049191D: var_218 = edx+34h
  loc_00491923: GoTo loc_0049192F
  loc_00491925: var_218 = 0
  loc_0049192F: 
  loc_00491932: var_1DC = var_30
  loc_00491938: var_30 = 0
  loc_0049194D: Set var_1C0 = 0
  loc_00491953: var_4 = 15
  loc_00491970: Unknown_VTable_Call[ecx+34h]
  loc_00491982: If var_1A0 >= 0 Then GoTo loc_004919A7
  loc_0049199F: var_21C = var_1C0
  loc_004919A5: GoTo loc_004919B1
  loc_004919A7: var_21C = 0
  loc_004919B1: 
  loc_004919C7: Unknown_VTable_Call[ecx+50h]
  loc_004919D9: If var_1A4 >= 0 Then GoTo loc_004919FE
  loc_004919F6: var_220 = var_1C0
  loc_004919FC: GoTo loc_00491A08
  loc_004919FE: var_220 = 0
  loc_00491A08: 
  loc_00491A13: edx = word ptr var_194 + 1
  loc_00491A1F: eax = word ptr var_198 + 1
  loc_00491A20: edx = word ptr var_194 + 1 Or word ptr var_198 + 1
  loc_00491A24: If word ptr var_194 + 1 Or word ptr var_198 + 1 = 0 Then GoTo loc_00491A83
  loc_00491A26: var_4 = 16
  loc_00491A3C: Unknown_VTable_Call[edx+00000098h]
  loc_00491A51: If var_1A0 >= 0 Then GoTo loc_00491A79
  loc_00491A77: GoTo loc_00491A83
  loc_00491A79: var_224 = 0
  loc_00491A83: var_4 = &H13
  loc_00491AA0: Unknown_VTable_Call[edx+50h]
  loc_00491AB2: If var_1A0 >= 0 Then GoTo loc_00491AD7
  loc_00491AD5: GoTo loc_00491AE1
  loc_00491AD7: var_228 = 0
  loc_00491AE1: 
  loc_00491AEA: If word ptr var_194 <> 0 Then GoTo loc_0049395E
  loc_00491B0A: Unknown_VTable_Call[ecx+4Ch]
  loc_00491B1C: If var_1AC >= 0 Then GoTo loc_00491B41
  loc_00491B39: var_22C = edx+3Ch
  loc_00491B3F: GoTo loc_00491B4B
  loc_00491B41: var_22C = 0
  loc_00491B4B: 
  loc_00491B4E: var_1B0 = var_38
  loc_00491B54: var_148 = "Data"
  loc_00491B5E: var_150 = 8
  loc_00491BAA: Unknown_VTable_Call[edx+30h]
  loc_00491BBC: If var_1B4 >= 0 Then GoTo loc_00491BE1
  loc_00491BDF: GoTo loc_00491BEB
  loc_00491BE1: var_230 = 0
  loc_00491BEB: 
  loc_00491BEE: var_1B8 = var_3C
  loc_00491C07: Unknown_VTable_Call[eax+54h]
  loc_00491C19: If var_1A0 >= 0 Then GoTo loc_00491C3E
  loc_00491C36: var_234 = var_1A0
  loc_00491C3C: GoTo loc_00491C48
  loc_00491C3E: var_234 = 0
  loc_00491C48: 
  loc_00491C51: var_138 = "data"
  loc_00491C5B: var_140 = 8
  loc_00491CA7: Unknown_VTable_Call[ecx+28h]
  loc_00491CB9: If var_1A8 >= 0 Then GoTo loc_00491CDE
  loc_00491CD6: var_238 = var_1A4
  loc_00491CDC: GoTo loc_00491CE8
  loc_00491CDE: var_238 = 0
  loc_00491CE8: 
  loc_00491CEB: var_1E0 = Me
  loc_00491CF1: var_34 = 0
  loc_00491D01: var_50 = 9
  loc_00491D3A: Unknown_VTable_Call[edx+2Ch]
  loc_00491D4C: If var_1BC >= 0 Then GoTo loc_00491D71
  loc_00491D6F: GoTo loc_00491D7B
  loc_00491D71: var_23C = 0
  loc_00491D7B: 
  loc_00491DB5: Unknown_VTable_Call[eax+4Ch]
  loc_00491DC7: If var_1AC >= 0 Then GoTo loc_00491DEC
  loc_00491DE4: var_240 = var_1AC
  loc_00491DEA: GoTo loc_00491DF6
  loc_00491DEC: var_240 = 0
  loc_00491DF6: 
  loc_00491DF9: var_1B0 = var_38
  loc_00491DFF: var_148 = "Vl_Cartela"
  loc_00491E09: var_150 = 8
  loc_00491E55: Unknown_VTable_Call[ecx+30h]
  loc_00491E67: If var_1B4 >= 0 Then GoTo loc_00491E8C
  loc_00491E84: var_244 = var_38
  loc_00491E8A: GoTo loc_00491E96
  loc_00491E8C: var_244 = 0
  loc_00491E96: 
  loc_00491E99: var_1B8 = var_3C
  loc_00491EB2: Unknown_VTable_Call[edx+54h]
  loc_00491EC4: If var_1A0 >= 0 Then GoTo loc_00491EE9
  loc_00491EE7: GoTo loc_00491EF3
  loc_00491EE9: var_248 = 0
  loc_00491EF3: 
  loc_00491EFC: var_138 = "Vl_Cartela"
  loc_00491F06: var_140 = 8
  loc_00491F52: Unknown_VTable_Call[eax+28h]
  loc_00491F64: If var_1A8 >= 0 Then GoTo loc_00491F89
  loc_00491F81: var_24C = var_1A8
  loc_00491F87: GoTo loc_00491F93
  loc_00491F89: var_24C = 0
  loc_00491F93: 
  loc_00491F9C: var_34 = 0
  loc_00491FA9: var_48 = var_1E4
  loc_00491FAC: var_50 = 9
  loc_00491FE5: Unknown_VTable_Call[ecx+2Ch]
  loc_00491FF7: If var_1BC >= 0 Then GoTo loc_0049201C
  loc_00492014: var_250 = var_3C
  loc_0049201A: GoTo loc_00492026
  loc_0049201C: var_250 = 0
  loc_00492026: 
  loc_00492060: Unknown_VTable_Call[edx+4Ch]
  loc_00492072: If var_1AC >= 0 Then GoTo loc_00492097
  loc_00492095: GoTo loc_004920A1
  loc_00492097: var_254 = 0
  loc_004920A1: 
  loc_004920A4: var_1B0 = var_38
  loc_004920AA: var_148 = "Vl_Serie"
  loc_004920B4: var_150 = 8
  loc_00492100: Unknown_VTable_Call[eax+30h]
  loc_00492112: If var_1B4 >= 0 Then GoTo loc_00492137
  loc_0049212F: var_258 = var_1B4
  loc_00492135: GoTo loc_00492141
  loc_00492137: var_258 = 0
  loc_00492141: 
  loc_00492144: var_1B8 = var_3C
  loc_0049215D: Unknown_VTable_Call[ecx+54h]
  loc_0049216F: If var_1A0 >= 0 Then GoTo loc_00492194
  loc_0049218C: var_25C = var_1C0
  loc_00492192: GoTo loc_0049219E
  loc_00492194: var_25C = 0
  loc_0049219E: 
  loc_004921A7: var_138 = "Vl_Serie"
  loc_004921B1: var_140 = 8
  loc_004921FD: Unknown_VTable_Call[edx+28h]
  loc_0049220F: If var_1A8 >= 0 Then GoTo loc_00492234
  loc_00492232: GoTo loc_0049223E
  loc_00492234: var_260 = 0
  loc_0049223E: 
  loc_00492247: var_34 = 0
  loc_00492254: var_48 = var_1E8
  loc_00492257: var_50 = 9
  loc_00492290: Unknown_VTable_Call[eax+2Ch]
  loc_004922A2: If var_1BC >= 0 Then GoTo loc_004922C7
  loc_004922BF: var_264 = var_1BC
  loc_004922C5: GoTo loc_004922D1
  loc_004922C7: var_264 = 0
  loc_004922D1: 
  loc_0049230B: Unknown_VTable_Call[ecx+4Ch]
  loc_0049231D: If var_1AC >= 0 Then GoTo loc_00492342
  loc_0049233A: var_268 = edx+3Ch
  loc_00492340: GoTo loc_0049234C
  loc_00492342: var_268 = 0
  loc_0049234C: 
  loc_0049234F: var_1B0 = var_38
  loc_00492355: var_148 = "Vl_Linha"
  loc_0049235F: var_150 = 8
  loc_004923AB: Unknown_VTable_Call[edx+30h]
  loc_004923BD: If var_1B4 >= 0 Then GoTo loc_004923E2
  loc_004923E0: GoTo loc_004923EC
  loc_004923E2: var_26C = 0
  loc_004923EC: 
  loc_004923EF: var_1B8 = var_3C
  loc_00492408: Unknown_VTable_Call[eax+54h]
  loc_0049241A: If var_1A0 >= 0 Then GoTo loc_0049243F
  loc_00492437: var_270 = var_1A0
  loc_0049243D: GoTo loc_00492449
  loc_0049243F: var_270 = 0
  loc_00492449: 
  loc_00492452: var_138 = "Vl_Linha"
  loc_0049245C: var_140 = 8
  loc_004924A8: Unknown_VTable_Call[ecx+28h]
  loc_004924BA: If var_1A8 >= 0 Then GoTo loc_004924DF
  loc_004924D7: var_274 = var_1A4
  loc_004924DD: GoTo loc_004924E9
  loc_004924DF: var_274 = 0
  loc_004924E9: 
  loc_004924F2: var_34 = 0
  loc_004924FF: var_48 = var_1EC
  loc_00492502: var_50 = 9
  loc_0049253B: Unknown_VTable_Call[edx+2Ch]
  loc_0049254D: If var_1BC >= 0 Then GoTo loc_00492572
  loc_00492570: GoTo loc_0049257C
  loc_00492572: var_278 = 0
  loc_0049257C: 
  loc_004925B6: Unknown_VTable_Call[eax+4Ch]
  loc_004925C8: If var_1AC >= 0 Then GoTo loc_004925ED
  loc_004925E5: var_27C = var_1AC
  loc_004925EB: GoTo loc_004925F7
  loc_004925ED: var_27C = 0
  loc_004925F7: 
  loc_004925FA: var_1B0 = var_38
  loc_00492600: var_148 = "Vl_Bingo"
  loc_0049260A: var_150 = 8
  loc_00492656: Unknown_VTable_Call[ecx+30h]
  loc_00492668: If var_1B4 >= 0 Then GoTo loc_0049268D
  loc_00492685: var_280 = var_38
  loc_0049268B: GoTo loc_00492697
  loc_0049268D: var_280 = 0
  loc_00492697: 
  loc_0049269A: var_1B8 = var_3C
  loc_004926B3: Unknown_VTable_Call[edx+54h]
  loc_004926C5: If var_1A0 >= 0 Then GoTo loc_004926EA
  loc_004926E8: GoTo loc_004926F4
  loc_004926EA: var_284 = 0
  loc_004926F4: 
  loc_004926FD: var_138 = "Vl_Bingo"
  loc_00492707: var_140 = 8
  loc_00492753: Unknown_VTable_Call[eax+28h]
  loc_00492765: If var_1A8 >= 0 Then GoTo loc_0049278A
  loc_00492782: var_288 = var_1A8
  loc_00492788: GoTo loc_00492794
  loc_0049278A: var_288 = 0
  loc_00492794: 
  loc_0049279D: var_34 = 0
  loc_004927AA: var_48 = var_1F0
  loc_004927AD: var_50 = 9
  loc_004927E6: Unknown_VTable_Call[ecx+2Ch]
  loc_004927F8: If var_1BC >= 0 Then GoTo loc_0049281D
  loc_00492815: var_28C = var_3C
  loc_0049281B: GoTo loc_00492827
  loc_0049281D: var_28C = 0
  loc_00492827: 
  loc_00492861: Unknown_VTable_Call[edx+4Ch]
  loc_00492873: If var_1AC >= 0 Then GoTo loc_00492898
  loc_00492896: GoTo loc_004928A2
  loc_00492898: var_290 = 0
  loc_004928A2: 
  loc_004928A5: var_1B0 = var_38
  loc_004928AB: var_148 = "Qt_BolaMaxima"
  loc_004928B5: var_150 = 8
  loc_00492901: Unknown_VTable_Call[eax+30h]
  loc_00492913: If var_1B4 >= 0 Then GoTo loc_00492938
  loc_00492930: var_294 = var_1B4
  loc_00492936: GoTo loc_00492942
  loc_00492938: var_294 = 0
  loc_00492942: 
  loc_00492945: var_1B8 = var_3C
  loc_0049295E: Unknown_VTable_Call[ecx+54h]
  loc_00492970: If var_1A0 >= 0 Then GoTo loc_00492995
  loc_0049298D: var_298 = var_1C0
  loc_00492993: GoTo loc_0049299F
  loc_00492995: var_298 = 0
  loc_0049299F: 
  loc_004929A8: var_138 = "Qt_BolaMaxima"
  loc_004929B2: var_140 = 8
  loc_004929FE: Unknown_VTable_Call[edx+28h]
  loc_00492A10: If var_1A8 >= 0 Then GoTo loc_00492A35
  loc_00492A33: GoTo loc_00492A3F
  loc_00492A35: var_29C = 0
  loc_00492A3F: 
  loc_00492A48: var_34 = 0
  loc_00492A55: var_48 = var_1F4
  loc_00492A58: var_50 = 9
  loc_00492A91: Unknown_VTable_Call[eax+2Ch]
  loc_00492AA3: If var_1BC >= 0 Then GoTo loc_00492AC8
  loc_00492AC0: var_2A0 = var_1BC
  loc_00492AC6: GoTo loc_00492AD2
  loc_00492AC8: var_2A0 = 0
  loc_00492AD2: 
  loc_00492B0C: Unknown_VTable_Call[ecx+4Ch]
  loc_00492B1E: If var_1AC >= 0 Then GoTo loc_00492B43
  loc_00492B3B: var_2A4 = edx+3Ch
  loc_00492B41: GoTo loc_00492B4D
  loc_00492B43: var_2A4 = 0
  loc_00492B4D: 
  loc_00492B50: var_1B0 = var_38
  loc_00492B56: var_148 = "TipoSerie"
  loc_00492B60: var_150 = 8
  loc_00492BAC: Unknown_VTable_Call[edx+30h]
  loc_00492BBE: If var_1B4 >= 0 Then GoTo loc_00492BE3
  loc_00492BE1: GoTo loc_00492BED
  loc_00492BE3: var_2A8 = 0
  loc_00492BED: 
  loc_00492BF0: var_1B8 = var_3C
  loc_00492C09: Unknown_VTable_Call[eax+54h]
  loc_00492C1B: If var_1A0 >= 0 Then GoTo loc_00492C40
  loc_00492C38: var_2AC = var_1A0
  loc_00492C3E: GoTo loc_00492C4A
  loc_00492C40: var_2AC = 0
  loc_00492C4A: 
  loc_00492C53: var_138 = "TipoSerie"
  loc_00492C5D: var_140 = 8
  loc_00492CA9: Unknown_VTable_Call[ecx+28h]
  loc_00492CBB: If var_1A8 >= 0 Then GoTo loc_00492CE0
  loc_00492CD8: var_2B0 = var_1A4
  loc_00492CDE: GoTo loc_00492CEA
  loc_00492CE0: var_2B0 = 0
  loc_00492CEA: 
  loc_00492CF3: var_34 = 0
  loc_00492D00: var_48 = var_1F8
  loc_00492D03: var_50 = 9
  loc_00492D3C: Unknown_VTable_Call[edx+2Ch]
  loc_00492D4E: If var_1BC >= 0 Then GoTo loc_00492D73
  loc_00492D71: GoTo loc_00492D7D
  loc_00492D73: var_2B4 = 0
  loc_00492D7D: 
  loc_00492DB7: Unknown_VTable_Call[eax+4Ch]
  loc_00492DC9: If var_1AC >= 0 Then GoTo loc_00492DEE
  loc_00492DE6: var_2B8 = var_1AC
  loc_00492DEC: GoTo loc_00492DF8
  loc_00492DEE: var_2B8 = 0
  loc_00492DF8: 
  loc_00492DFB: var_1B0 = var_38
  loc_00492E01: var_148 = "Qt_CartJogador"
  loc_00492E0B: var_150 = 8
  loc_00492E57: Unknown_VTable_Call[ecx+30h]
  loc_00492E69: If var_1B4 >= 0 Then GoTo loc_00492E8E
  loc_00492E86: var_2BC = var_38
  loc_00492E8C: GoTo loc_00492E98
  loc_00492E8E: var_2BC = 0
  loc_00492E98: 
  loc_00492E9B: var_1B8 = var_3C
  loc_00492EB4: Unknown_VTable_Call[edx+54h]
  loc_00492EC6: If var_1A0 >= 0 Then GoTo loc_00492EEB
  loc_00492EE9: GoTo loc_00492EF5
  loc_00492EEB: var_2C0 = 0
  loc_00492EF5: 
  loc_00492EFE: var_138 = "Qt_CartJogador"
  loc_00492F08: var_140 = 8
  loc_00492F54: Unknown_VTable_Call[eax+28h]
  loc_00492F66: If var_1A8 >= 0 Then GoTo loc_00492F8B
  loc_00492F83: var_2C4 = var_1A8
  loc_00492F89: GoTo loc_00492F95
  loc_00492F8B: var_2C4 = 0
  loc_00492F95: 
  loc_00492F9E: var_34 = 0
  loc_00492FAB: var_48 = var_1FC
  loc_00492FAE: var_50 = 9
  loc_00492FE7: Unknown_VTable_Call[ecx+2Ch]
  loc_00492FF9: If var_1BC >= 0 Then GoTo loc_0049301E
  loc_00493016: var_2C8 = var_3C
  loc_0049301C: GoTo loc_00493028
  loc_0049301E: var_2C8 = 0
  loc_00493028: 
  loc_00493062: Unknown_VTable_Call[edx+4Ch]
  loc_00493074: If var_1AC >= 0 Then GoTo loc_00493099
  loc_00493097: GoTo loc_004930A3
  loc_00493099: var_2CC = 0
  loc_004930A3: 
  loc_004930A6: var_1B0 = var_38
  loc_004930AC: var_148 = "TipoRodada"
  loc_004930B6: var_150 = 8
  loc_00493102: Unknown_VTable_Call[eax+30h]
  loc_00493114: If var_1B4 >= 0 Then GoTo loc_00493139
  loc_00493131: var_2D0 = var_1B4
  loc_00493137: GoTo loc_00493143
  loc_00493139: var_2D0 = 0
  loc_00493143: 
  loc_00493146: var_1B8 = var_3C
  loc_0049315F: Unknown_VTable_Call[ecx+54h]
  loc_00493171: If var_1A0 >= 0 Then GoTo loc_00493196
  loc_0049318E: var_2D4 = var_1C0
  loc_00493194: GoTo loc_004931A0
  loc_00493196: var_2D4 = 0
  loc_004931A0: 
  loc_004931A9: var_138 = "TipoRodada"
  loc_004931B3: var_140 = 8
  loc_004931FF: Unknown_VTable_Call[edx+28h]
  loc_00493211: If var_1A8 >= 0 Then GoTo loc_00493236
  loc_00493234: GoTo loc_00493240
  loc_00493236: var_2D8 = 0
  loc_00493240: 
  loc_00493249: var_34 = 0
  loc_00493256: var_48 = var_200
  loc_00493259: var_50 = 9
  loc_00493292: Unknown_VTable_Call[eax+2Ch]
  loc_004932A4: If var_1BC >= 0 Then GoTo loc_004932C9
  loc_004932C1: var_2DC = var_1BC
  loc_004932C7: GoTo loc_004932D3
  loc_004932C9: var_2DC = 0
  loc_004932D3: 
  loc_0049330D: Unknown_VTable_Call[ecx+4Ch]
  loc_0049331F: If var_1AC >= 0 Then GoTo loc_00493344
  loc_0049333C: var_2E0 = edx+3Ch
  loc_00493342: GoTo loc_0049334E
  loc_00493344: var_2E0 = 0
  loc_0049334E: 
  loc_00493351: var_1B0 = var_38
  loc_00493357: var_148 = "Fl_HabilitarPreVenda"
  loc_00493361: var_150 = 8
  loc_004933AD: Unknown_VTable_Call[edx+30h]
  loc_004933BF: If var_1B4 >= 0 Then GoTo loc_004933E4
  loc_004933E2: GoTo loc_004933EE
  loc_004933E4: var_2E4 = 0
  loc_004933EE: 
  loc_004933F1: var_1B8 = var_3C
  loc_0049340A: Unknown_VTable_Call[eax+54h]
  loc_0049341C: If var_1A0 >= 0 Then GoTo loc_00493441
  loc_00493439: var_2E8 = var_1A0
  loc_0049343F: GoTo loc_0049344B
  loc_00493441: var_2E8 = 0
  loc_0049344B: 
  loc_00493454: var_138 = "Fl_HabilitarPreVenda"
  loc_0049345E: var_140 = 8
  loc_004934AA: Unknown_VTable_Call[ecx+28h]
  loc_004934BC: If var_1A8 >= 0 Then GoTo loc_004934E1
  loc_004934D9: var_2EC = var_1A4
  loc_004934DF: GoTo loc_004934EB
  loc_004934E1: var_2EC = 0
  loc_004934EB: 
  loc_004934F4: var_34 = 0
  loc_00493501: var_48 = var_204
  loc_00493504: var_50 = 9
  loc_0049353D: Unknown_VTable_Call[edx+2Ch]
  loc_0049354F: If var_1BC >= 0 Then GoTo loc_00493574
  loc_00493572: GoTo loc_0049357E
  loc_00493574: var_2F0 = 0
  loc_0049357E: 
  loc_004935B8: Unknown_VTable_Call[eax+4Ch]
  loc_004935CA: If var_1AC >= 0 Then GoTo loc_004935EF
  loc_004935E7: var_2F4 = var_1AC
  loc_004935ED: GoTo loc_004935F9
  loc_004935EF: var_2F4 = 0
  loc_004935F9: 
  loc_004935FC: var_1B0 = var_38
  loc_00493602: var_148 = "Situacao"
  loc_0049360C: var_150 = 8
  loc_00493658: Unknown_VTable_Call[ecx+30h]
  loc_0049366A: If var_1B4 >= 0 Then GoTo loc_0049368F
  loc_00493687: var_2F8 = var_38
  loc_0049368D: GoTo loc_00493699
  loc_0049368F: var_2F8 = 0
  loc_00493699: 
  loc_0049369C: var_1B8 = var_3C
  loc_004936B5: Unknown_VTable_Call[edx+54h]
  loc_004936C7: If var_1A0 >= 0 Then GoTo loc_004936EC
  loc_004936EA: GoTo loc_004936F6
  loc_004936EC: var_2FC = 0
  loc_004936F6: 
  loc_004936FF: var_138 = "Situacao"
  loc_00493709: var_140 = 8
  loc_00493755: Unknown_VTable_Call[eax+28h]
  loc_00493767: If var_1A8 >= 0 Then GoTo loc_0049378C
  loc_00493784: var_300 = var_1A8
  loc_0049378A: GoTo loc_00493796
  loc_0049378C: var_300 = 0
  loc_00493796: 
  loc_0049379F: var_34 = 0
  loc_004937AC: var_48 = var_208
  loc_004937AF: var_50 = 9
  loc_004937E8: Unknown_VTable_Call[ecx+2Ch]
  loc_004937FA: If var_1BC >= 0 Then GoTo loc_0049381F
  loc_00493817: var_304 = var_3C
  loc_0049381D: GoTo loc_00493829
  loc_0049381F: var_304 = 0
  loc_00493829: 
  loc_00493850: var_58 = 80020004h
  loc_00493857: var_60 = 10
  loc_0049385E: var_48 = 80020004h
  loc_00493865: var_50 = 10
  loc_0049386F: call __vbaFreeVarg(var_3C, 0041C530h, 0000002Ch, var_3C, var_1A4)
  loc_00493892: Unknown_VTable_Call[ecx+44h]
  loc_004938A4: If var_1A0 >= 0 Then GoTo loc_004938C9
  loc_004938C1: var_308 = edx+3Ch
  loc_004938C7: GoTo loc_004938D3
  loc_004938C9: var_308 = 0
  loc_004938D3: 
  loc_004938EF: var_4 = &H2D
  loc_004938F6: DoEvents
  loc_004938FC: var_4 = &H2F
  loc_00493912: Unknown_VTable_Call[edx+00000090h]
  loc_00493927: If var_1A0 >= 0 Then GoTo loc_0049394F
  loc_0049394D: GoTo loc_00493959
  loc_0049394F: var_30C = 0
  loc_00493959: GoTo loc_00491A83
  loc_0049395E: var_4 = &H33
  loc_00493974: var_4 = &H35
  loc_0049397D: Var_Ret_2 = ecx
  loc_0049398D: Unknown_VTable_Call[edx+000000A4h]
  loc_004939A2: If var_1A0 >= 0 Then GoTo loc_004939C7
  loc_004939C5: GoTo loc_004939D1
  loc_004939C7: var_310 = 0
  loc_004939D1: var_4 = &H37
  loc_004939D8: call Beep(Me, 0041CE1Ch, 000000A4h, Me, Var_Ret_2, 00419CCCh, 00000090h, 0)
  loc_004939DE: var_4 = &H39
  loc_004939E5: var_78 = 80020004h
  loc_004939EC: var_80 = 10
  loc_004939F3: var_68 = 80020004h
  loc_004939FA: var_70 = 10
  loc_00493A01: var_148 = "Programação Diária"
  loc_00493A0B: var_150 = 8
  loc_00493A1E: ecx = 8
  loc_00493A24: var_138 = "Atualizado com sucesso !!!"
  loc_00493A2E: var_140 = 8
  loc_00493A41: ecx = 8
  loc_00493A59: MsgBox 9, 64, 10, 10, 10
  loc_00493A7A: GoTo loc_00493C7C
  loc_00493A7F: var_4 = &H3E
  loc_00493A8E: ecx = "cmdAtualizar_Click"
  loc_00493A9C: ecx = "frmProgramacao"
  loc_00493AAA: Proc_004D89D0(=var_38, ="", ecx)
  loc_00493ACE: var_314 = var_1C4
  loc_00493ADB: If var_1C4 = 0 Then GoTo loc_00493B01
  loc_00493AE4: If var_1C4 = 0 Then GoTo loc_00493C5C
  loc_00493AF1: If var_1C4 = 0 Then GoTo loc_00493C6D
  loc_00493B13: Set 0 = Err(10)
  loc_00493B1F: var_78 = 80020004h
  loc_00493B26: var_80 = 10
  loc_00493B2D: var_68 = 80020004h
  loc_00493B34: var_70 = 10
  loc_00493B3B: var_58 = 80020004h
  loc_00493B42: var_60 = 10
  loc_00493B49: var_48 = 80020004h
  loc_00493B50: var_50 = 10
  loc_00493B57: call Err
  loc_00493B62: Set 0 = Err
  loc_00493B84: Unknown_VTable_Call[edx+1Ch]
  loc_00493B96: If var_1A4 >= 0 Then GoTo loc_00493BBB
  loc_00493BB9: GoTo loc_00493BC5
  loc_00493BBB: var_318 = 0
  loc_00493BC5: 
  loc_00493BEB: Unknown_VTable_Call[eax+44h]
  loc_00493BFD: If var_1AC >= 0 Then GoTo loc_00493C22
  loc_00493C1A: var_31C = var_1AC
  loc_00493C20: GoTo loc_00493C2C
  loc_00493C22: var_31C = 0
  loc_00493C2C: 
  loc_00493C5A: GoTo loc_00493C7C
  loc_00493C5C: var_4 = &H42
  loc_00493C65: Resume
  loc_00493C6B: GoTo loc_00493C7C
  loc_00493C76: Resume
  loc_00493C7C: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, Err(10), 004188D4h, 00000044h, Err(10), Err(10), 004188D4h)
  loc_00493C88: GoTo loc_00493D28
  loc_00493D27: Exit Sub
  loc_00493D28: 
End Sub

Private Sub cmdFechar_UnknownEvent_9 '494A40
  Dim var_30 As Me
  loc_00494A69: var_14 = &H404368
  loc_00494A82: var_C = 0
  loc_00494A95: var_4 = 1
  loc_00494A9C: var_4 = 2
  loc_00494AA5: On Error Resume Next
  loc_00494ACB: var_E0 = &H4DCB20
  loc_00494AD5: GoTo loc_00494AE1
  loc_00494AD7: var_E0 = &H4DCB20
  loc_00494AE1: 
  loc_00494AE9: var_B8 = &H4DCB20
  loc_00494B0D: Global.Unload Me
  loc_00494B1F: If var_BC >= 0 Then GoTo loc_00494B44
  loc_00494B42: GoTo loc_00494B4E
  loc_00494B44: var_E4 = 0
  loc_00494B4E: 
  loc_00494B57: GoTo loc_00494D59
  loc_00494B5C: var_4 = 7
  loc_00494B6B: var_28 = "cmdFechar_Click"
  loc_00494B79: var_24 = "frmProgramacao"
  loc_00494B87: Proc_004D89D0(var_24, var_28, ecx)
  loc_00494B8C: var_C8 = Proc_004D89D0(var_24, var_28, ecx)
  loc_00494BAB: var_E8 = Proc_004D89D0(var_24, var_28, ecx)
  loc_00494BB8: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_00494BDE
  loc_00494BC1: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_00494D39
  loc_00494BCE: If Proc_004D89D0(var_24, var_28, ecx) = 0 Then GoTo loc_00494D4A
  loc_00494BE5: call Err(00419C7Ch, 00000010h, 00000001h, edi)
  loc_00494BF0: Set var_30 = Err(00419C7Ch, 00000010h, 00000001h, edi)
  loc_00494BF6: var_C0 = var_30
  loc_00494BFC: var_68 = 80020004h
  loc_00494C03: var_70 = 10
  loc_00494C0A: var_58 = 80020004h
  loc_00494C11: var_60 = 10
  loc_00494C18: var_48 = 80020004h
  loc_00494C1F: var_50 = 10
  loc_00494C26: var_38 = 80020004h
  loc_00494C2D: var_40 = 10
  loc_00494C34: call Err
  loc_00494C45: var_B8 = Err
  loc_00494C61: Me.%x3 = PropBag.ReadProperty(var_B4, %x2)
  loc_00494C73: If var_BC >= 0 Then GoTo loc_00494C98
  loc_00494C96: GoTo loc_00494CA2
  loc_00494C98: var_EC = 0
  loc_00494CA2: 
  loc_00494CC8: Me = var_B4
  loc_00494CCD: var_C4 = var_30
  loc_00494CDA: If var_30 >= 0 Then GoTo loc_00494CFF
  loc_00494CF7: var_F0 = var_30
  loc_00494CFD: GoTo loc_00494D09
  loc_00494CFF: var_F0 = 0
  loc_00494D09: 
  loc_00494D37: GoTo loc_00494D59
  loc_00494D39: var_4 = 11
  loc_00494D42: Resume
  loc_00494D48: GoTo loc_00494D59
  loc_00494D4A: var_4 = 13
  loc_00494D53: Resume
  loc_00494D59: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, 10, var_30, 004188D4h)
  loc_00494D64: GoTo loc_00494DA8
  loc_00494DA7: Exit Sub
  loc_00494DA8: Exit Sub
End Sub

Public Sub Proc_10_16_49BB10
  loc_0049BB39: var_14 = &H4050A8
  loc_0049BB40: var_10 = 0
  loc_0049BB47: var_C = 0
  loc_0049BB4E: var_4 = 1
  loc_0049BB55: var_4 = 2
  loc_0049BB5E: On Error Resume Next
  loc_0049BB64: var_4 = 5
  loc_0049BB6B: var_104 = 0
  loc_0049BB7C: call __vbaDateVar(0, 00000001h, edi, esi, ebx)
  loc_0049BB82: fstp real8 ptr var_34
  loc_0049BB85: var_4 = 8
  loc_0049BB91: call __vbaNew(0041A6ECh)
  loc_0049BB9C: Set var_28 = __vbaNew(0041A6ECh)
  loc_0049BBA2: var_4 = 10
  loc_0049BBB4: Set var_1B8 = var_28
  loc_0049BBDA: var_1E8 = &H4DC0A8
  loc_0049BBE4: GoTo loc_0049BBF0
  loc_0049BBE6: var_1E8 = &H4DC0A8
  loc_0049BBF0: 
  loc_0049BBF8: var_FC = &H4DC0A8
  loc_0049BBFE: var_104 = 9
  loc_0049BC46: Unknown_VTable_Call[ecx+2Ch]
  loc_0049BC58: If var_15C >= 0 Then GoTo loc_0049BC7D
  loc_0049BC75: var_1EC = var_1B8
  loc_0049BC7B: GoTo loc_0049BC87
  loc_0049BC7D: var_1EC = 0
  loc_0049BC87: var_4 = 14
  loc_0049BC9F: Unknown_VTable_Call[eax+000000F0h]
  loc_0049BCB4: If var_15C >= 0 Then GoTo loc_0049BCDC
  loc_0049BCD4: var_1F0 = var_15C
  loc_0049BCDA: GoTo loc_0049BCE6
  loc_0049BCDC: var_1F0 = 0
  loc_0049BCE6: var_4 = 16
  loc_0049BCFE: Unknown_VTable_Call[edx+4Ch]
  loc_0049BD10: If var_15C >= 0 Then GoTo loc_0049BD35
  loc_0049BD33: GoTo loc_0049BD3F
  loc_0049BD35: var_1F4 = 0
  loc_0049BD3F: var_4 = &H12
  loc_0049BD57: Unknown_VTable_Call[ecx+5Ch]
  loc_0049BD69: If var_15C >= 0 Then GoTo loc_0049BD8E
  loc_0049BD86: var_1F8 = var_1B8
  loc_0049BD8C: GoTo loc_0049BD98
  loc_0049BD8E: var_1F8 = 0
  loc_0049BD98: var_4 = &H14
  loc_0049BDA4: var_10C = arg_C
  loc_0049BDAD: var_108 = edx+04h
  loc_0049BDB3: var_114 = &H8007
  loc_0049BDBD: var_104 = 0
  loc_0049BDD5: Var_Ret_1 = (&H8007 = 0)
  loc_0049BDE0: If Var_Ret_1 = 0 Then GoTo loc_0049BE43
  loc_0049BDE2: var_4 = &H16
  loc_0049BDFD: Unknown_VTable_Call[eax+70h]
  loc_0049BE0F: If var_15C >= 0 Then GoTo loc_0049BE34
  loc_0049BE2C: var_1FC = var_15C
  loc_0049BE32: GoTo loc_0049BE3E
  loc_0049BE34: var_1FC = 0
  loc_0049BE3E: GoTo loc_0049C067
  loc_0049BE43: var_4 = &H1A
  loc_0049BE60: ReDim var_F0(0 To 0)
  loc_0049BE6C: var_FC = arg_C
  loc_0049BE72: var_104 = &H4007
  loc_0049BE8A: ecx = ecx - eax+14h
  loc_0049BE8D: shl ecx, 04h
  loc_0049BE99: ecx-eax+14h = ecx-eax+14h + eax+0Ch
  loc_0049BE9B: call __vbaVarZero(00419CCCh, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h)
  loc_0049BEA8: Proc_004AE990(__vbaVarZero(00419CCCh, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h), 0, var_F0)
  loc_0049BEB2: var_38 = Proc_004AE990(__vbaVarZero(00419CCCh, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h, 00000070h), 0, var_F0)
  loc_0049BEC1: call Erase(00000000h, var_F0, var_F0)
  loc_0049BEDD: ReDim var_F4(0 To 0)
  loc_0049BEE9: var_10C = arg_10
  loc_0049BEEF: var_114 = &H4007
  loc_0049BF07: ecx = ecx - eax+14h
  loc_0049BF0A: shl ecx, 04h
  loc_0049BF16: ecx-eax+14h = ecx-eax+14h + eax+0Ch
  loc_0049BF18: call __vbaVarZero
  loc_0049BF25: Proc_004AE990(__vbaVarZero, &H8007, var_F4)
  loc_0049BF3E: call Erase(00000000h, var_F4, var_F4)
  loc_0049BFCA: var_54 = "Select * From Programacao" & "Where Data >=" & var_38 & "and" & "Data <=" & Proc_004AE990(__vbaVarZero, &H8007, var_F4) & 4298268
  loc_0049BFE1: var_58 = var_54 & "Order By Data"
  loc_0049BFF7: Unknown_VTable_Call[eax+70h]
  loc_0049C009: If var_15C >= 0 Then GoTo loc_0049C02E
  loc_0049C026: var_200 = var_15C
  loc_0049C02C: GoTo loc_0049C038
  loc_0049C02E: var_200 = 0
  loc_0049C038: 
  loc_0049C067: var_4 = &H1E
  loc_0049C06E: var_10C = 80020004h
  loc_0049C078: var_114 = 10
  loc_0049C082: var_FC = 80020004h
  loc_0049C08C: var_104 = 10
  loc_0049C109: Unknown_VTable_Call[edx+000000A0h]
  loc_0049C11E: If var_15C >= 0 Then GoTo loc_0049C146
  loc_0049C144: GoTo loc_0049C150
  loc_0049C146: var_204 = 0
  loc_0049C150: var_4 = &H20
  loc_0049C157: var_84 = 0
  loc_0049C161: var_8C = 9
  loc_0049C1A6: Unknown_VTable_Call[ecx+2Ch]
  loc_0049C1B8: If var_15C >= 0 Then GoTo loc_0049C1DD
  loc_0049C1D5: var_208 = var_1B8
  loc_0049C1DB: GoTo loc_0049C1E7
  loc_0049C1DD: var_208 = 0
  loc_0049C1E7: 
  loc_0049C1F3: var_4 = &H22
  loc_0049C1FF: call __vbaNew(0041A6ECh, var_1B8, 00419CCCh, 0000002Ch, var_1B8, var_1B8, 00419CCCh, 000000A0h, var_1B8)
  loc_0049C20A: Set var_5C = __vbaNew(0041A6ECh, var_1B8, 00419CCCh, 0000002Ch, var_1B8, var_1B8, 00419CCCh, 000000A0h, var_1B8)
  loc_0049C218: Set Me = var_5C
  loc_0049C227: var_4 = &H25
  loc_0049C241: Unknown_VTable_Call[eax+54h]
  loc_0049C253: If var_15C >= 0 Then GoTo loc_0049C278
  loc_0049C270: var_20C = var_15C
  loc_0049C276: GoTo loc_0049C282
  loc_0049C278: var_20C = 0
  loc_0049C282: 
  loc_0049C285: var_160 = var_5C
  loc_0049C2A1: Unknown_VTable_Call[ecx+1Ch]
  loc_0049C2B3: If var_164 >= 0 Then GoTo loc_0049C2D8
  loc_0049C2D0: var_210 = var_5C
  loc_0049C2D6: GoTo loc_0049C2E2
  loc_0049C2D8: var_210 = 0
  loc_0049C2E2: 
  loc_0049C2E8: var_150 = var_150 - 00000001h
  loc_0049C2F1: Var_Ret_2 = var_150
  loc_0049C2F7: var_1C0 = Var_Ret_2
  loc_0049C316: GoTo loc_0049C32D
  loc_0049C318: 
  loc_0049C31C: var_2C = var_2C + var_1BC
  loc_0049C329: var_2C = var_2C
  loc_0049C32D: 
  loc_0049C338: If var_2C+var_1BC > 0 Then GoTo loc_0049C9E3
  loc_0049C33E: var_4 = &H27
  loc_0049C358: Unknown_VTable_Call[eax+54h]
  loc_0049C36A: If var_15C >= 0 Then GoTo loc_0049C38F
  loc_0049C387: var_214 = var_15C
  loc_0049C38D: GoTo loc_0049C399
  loc_0049C38F: var_214 = 0
  loc_0049C399: 
  loc_0049C39C: var_160 = var_5C
  loc_0049C3A6: var_FC = var_2C+var_1BC
  loc_0049C3AD: var_104 = 2
  loc_0049C3F9: Unknown_VTable_Call[edx+28h]
  loc_0049C40B: If var_164 >= 0 Then GoTo loc_0049C430
  loc_0049C42E: GoTo loc_0049C43A
  loc_0049C430: var_218 = 0
  loc_0049C43A: 
  loc_0049C43D: var_168 = var_60
  loc_0049C456: Unknown_VTable_Call[eax+2Ch]
  loc_0049C468: If var_16C >= 0 Then GoTo loc_0049C48D
  loc_0049C485: var_21C = var_16C
  loc_0049C48B: GoTo loc_0049C497
  loc_0049C48D: var_21C = 0
  loc_0049C497: 
  loc_0049C4AA: Unknown_VTable_Call[eax+54h]
  loc_0049C4BC: If var_170 >= 0 Then GoTo loc_0049C4E1
  loc_0049C4D9: var_220 = var_170
  loc_0049C4DF: GoTo loc_0049C4EB
  loc_0049C4E1: var_220 = 0
  loc_0049C4EB: 
  loc_0049C4EE: var_174 = var_64
  loc_0049C4F8: var_10C = var_2C+var_1BC
  loc_0049C4FF: var_114 = 2
  loc_0049C54B: Unknown_VTable_Call[edx+28h]
  loc_0049C55D: If var_178 >= 0 Then GoTo loc_0049C582
  loc_0049C580: GoTo loc_0049C58C
  loc_0049C582: var_224 = 0
  loc_0049C58C: 
  loc_0049C58F: var_17C = var_68
  loc_0049C5AB: Unknown_VTable_Call[eax+30h]
  loc_0049C5BD: If var_180 >= 0 Then GoTo loc_0049C5E2
  loc_0049C5DA: var_228 = var_180
  loc_0049C5E0: GoTo loc_0049C5EC
  loc_0049C5E2: var_228 = 0
  loc_0049C5EC: 
  loc_0049C5FF: Unknown_VTable_Call[eax+54h]
  loc_0049C611: If var_184 >= 0 Then GoTo loc_0049C636
  loc_0049C62E: var_22C = var_184
  loc_0049C634: GoTo loc_0049C640
  loc_0049C636: var_22C = 0
  loc_0049C640: 
  loc_0049C643: var_188 = var_6C
  loc_0049C64D: var_11C = var_2C+var_1BC
  loc_0049C654: var_124 = 2
  loc_0049C6A0: Unknown_VTable_Call[edx+28h]
  loc_0049C6B2: If var_18C >= 0 Then GoTo loc_0049C6D7
  loc_0049C6D5: GoTo loc_0049C6E1
  loc_0049C6D7: var_230 = 0
  loc_0049C6E1: 
  loc_0049C6E4: var_190 = var_70
  loc_0049C700: Unknown_VTable_Call[eax+28h]
  loc_0049C712: If var_194 >= 0 Then GoTo loc_0049C737
  loc_0049C72F: var_234 = var_194
  loc_0049C735: GoTo loc_0049C741
  loc_0049C737: var_234 = 0
  loc_0049C741: 
  loc_0049C754: Unknown_VTable_Call[eax+54h]
  loc_0049C766: If var_198 >= 0 Then GoTo loc_0049C78B
  loc_0049C783: var_238 = var_198
  loc_0049C789: GoTo loc_0049C795
  loc_0049C78B: var_238 = 0
  loc_0049C795: 
  loc_0049C798: var_19C = var_74
  loc_0049C7A2: var_12C = var_2C+var_1BC
  loc_0049C7A9: var_134 = 2
  loc_0049C7F5: Unknown_VTable_Call[edx+28h]
  loc_0049C807: If var_1A0 >= 0 Then GoTo loc_0049C82C
  loc_0049C82A: GoTo loc_0049C836
  loc_0049C82C: var_23C = 0
  loc_0049C836: 
  loc_0049C839: var_1A4 = var_78
  loc_0049C855: Unknown_VTable_Call[eax+24h]
  loc_0049C867: If var_1A8 >= 0 Then GoTo loc_0049C88C
  loc_0049C884: var_240 = var_1A8
  loc_0049C88A: GoTo loc_0049C896
  loc_0049C88C: var_240 = 0
  loc_0049C896: 
  loc_0049C8A9: Unknown_VTable_Call[ecx+54h]
  loc_0049C8BB: If var_1AC >= 0 Then GoTo loc_0049C8E0
  loc_0049C8D8: var_244 = edx+34h
  loc_0049C8DE: GoTo loc_0049C8EA
  loc_0049C8E0: var_244 = 0
  loc_0049C8EA: 
  loc_0049C8ED: var_1B0 = var_7C
  loc_0049C8F3: var_13C = 80020004h
  loc_0049C8FD: var_144 = 10
  loc_0049C95E: Unknown_VTable_Call[edx+34h]
  loc_0049C970: If var_1B4 >= 0 Then GoTo loc_0049C995
  loc_0049C993: GoTo loc_0049C99F
  loc_0049C995: var_248 = 0
  loc_0049C99F: 
  loc_0049C9D7: var_4 = &H29
  loc_0049C9DE: GoTo loc_0049C318
  loc_0049C9E3: var_4 = &H2B
  loc_0049C9FD: Unknown_VTable_Call[eax+54h]
  loc_0049CA0F: If var_15C >= 0 Then GoTo loc_0049CA34
  loc_0049CA2C: var_24C = var_15C
  loc_0049CA32: GoTo loc_0049CA3E
  loc_0049CA34: var_24C = 0
  loc_0049CA3E: 
  loc_0049CA41: var_160 = var_5C
  loc_0049CA47: var_FC = 80020004h
  loc_0049CA51: var_104 = 10
  loc_0049CAA4: Unknown_VTable_Call[eax+34h]
  loc_0049CAB6: If var_164 >= 0 Then GoTo loc_0049CADB
  loc_0049CAD3: var_250 = var_164
  loc_0049CAD9: GoTo loc_0049CAE5
  loc_0049CADB: var_250 = 0
  loc_0049CAE5: 
  loc_0049CAEE: var_4 = &H2D
  loc_0049CAF5: var_10C = 80020004h
  loc_0049CAFF: var_114 = 10
  loc_0049CB09: var_FC = 80020004h
  loc_0049CB13: var_104 = 10
  loc_0049CB90: Unknown_VTable_Call[eax+000000A0h]
  loc_0049CBA5: If var_15C >= 0 Then GoTo loc_0049CBCD
  loc_0049CBC5: var_254 = var_15C
  loc_0049CBCB: GoTo loc_0049CBD7
  loc_0049CBCD: var_254 = 0
  loc_0049CBD7: var_4 = &H2F
  loc_0049CBF4: Unknown_VTable_Call[eax+50h]
  loc_0049CC06: If var_15C >= 0 Then GoTo loc_0049CC2B
  loc_0049CC23: var_258 = var_15C
  loc_0049CC29: GoTo loc_0049CC35
  loc_0049CC2B: var_258 = 0
  loc_0049CC35: 
  loc_0049CC3E: If word ptr var_148 <> 0 Then GoTo loc_0049D88E
  loc_0049CC44: var_4 = &H31
  loc_0049CC4B: var_10C = 80020004h
  loc_0049CC55: var_114 = 10
  loc_0049CC5F: var_FC = 80020004h
  loc_0049CC69: var_104 = 10
  loc_0049CCE0: Unknown_VTable_Call[ecx+78h]
  loc_0049CCF2: If var_15C >= 0 Then GoTo loc_0049CD17
  loc_0049CD0F: var_25C = edx+34h
  loc_0049CD15: GoTo loc_0049CD21
  loc_0049CD17: var_25C = 0
  loc_0049CD21: var_4 = &H33
  loc_0049CD3B: Unknown_VTable_Call[ecx+54h]
  loc_0049CD4D: If var_15C >= 0 Then GoTo loc_0049CD72
  loc_0049CD6A: var_260 = var_1B8
  loc_0049CD70: GoTo loc_0049CD7C
  loc_0049CD72: var_260 = 0
  loc_0049CD7C: 
  loc_0049CD7F: var_160 = var_5C
  loc_0049CD9B: Unknown_VTable_Call[edx+1Ch]
  loc_0049CDAD: If var_164 >= 0 Then GoTo loc_0049CDD2
  loc_0049CDD0: GoTo loc_0049CDDC
  loc_0049CDD2: var_264 = 0
  loc_0049CDDC: 
  loc_0049CDE2: var_150-00000001h = var_150-00000001h - 00000001h
  loc_0049CDEB: Var_Ret_3 = var_150-00000001h
  loc_0049CDF1: var_1C8 = Var_Ret_3
  loc_0049CE10: GoTo loc_0049CE27
  loc_0049CE12: 
  loc_0049CE16: var_2C+var_1BC = var_2C+var_1BC + var_1C4
  loc_0049CE23: var_2C = var_2C+var_1BC
  loc_0049CE27: 
  loc_0049CE32: If var_2C+var_1BC+var_1C4 > 0 Then GoTo loc_0049D141
  loc_0049CE38: var_4 = &H35
  loc_0049CE52: Unknown_VTable_Call[edx+54h]
  loc_0049CE64: If var_170 >= 0 Then GoTo loc_0049CE89
  loc_0049CE87: GoTo loc_0049CE93
  loc_0049CE89: var_268 = 0
  loc_0049CE93: 
  loc_0049CE96: var_174 = var_64
  loc_0049CEA0: var_10C = var_2C+var_1BC+var_1C4
  loc_0049CEA7: var_114 = 2
  loc_0049CEF3: Unknown_VTable_Call[ecx+28h]
  loc_0049CF05: If var_178 >= 0 Then GoTo loc_0049CF2A
  loc_0049CF22: var_26C = var_64
  loc_0049CF28: GoTo loc_0049CF34
  loc_0049CF2A: var_26C = 0
  loc_0049CF34: 
  loc_0049CF37: var_17C = var_68
  loc_0049CF50: Unknown_VTable_Call[edx+54h]
  loc_0049CF62: If var_15C >= 0 Then GoTo loc_0049CF87
  loc_0049CF85: GoTo loc_0049CF91
  loc_0049CF87: var_270 = 0
  loc_0049CF91: 
  loc_0049CF94: var_160 = var_5C
  loc_0049CF9E: var_FC = var_2C+var_1BC+var_1C4
  loc_0049CFA5: var_104 = 2
  loc_0049CFF1: Unknown_VTable_Call[ecx+28h]
  loc_0049D003: If var_164 >= 0 Then GoTo loc_0049D028
  loc_0049D020: var_274 = var_5C
  loc_0049D026: GoTo loc_0049D032
  loc_0049D028: var_274 = 0
  loc_0049D032: 
  loc_0049D035: var_168 = var_60
  loc_0049D051: Unknown_VTable_Call[edx+34h]
  loc_0049D063: If var_16C >= 0 Then GoTo loc_0049D088
  loc_0049D086: GoTo loc_0049D092
  loc_0049D088: var_278 = 0
  loc_0049D092: 
  loc_0049D0CD: Unknown_VTable_Call[ecx+38h]
  loc_0049D0DF: If var_180 >= 0 Then GoTo loc_0049D104
  loc_0049D0FC: var_27C = var_68
  loc_0049D102: GoTo loc_0049D10E
  loc_0049D104: var_27C = 0
  loc_0049D10E: 
  loc_0049D135: var_4 = &H37
  loc_0049D13C: GoTo loc_0049CE12
  loc_0049D141: var_4 = &H39
  loc_0049D14D: call __vbaDateStr("00:00:00", 00419CDCh, 00000038h, var_68)
  loc_0049D153: fcomp real8 ptr var_34
  loc_0049D161: var_4 = &H3C
  loc_0049D17B: Unknown_VTable_Call[edx+54h]
  loc_0049D18D: If var_15C >= 0 Then GoTo loc_0049D1B2
  loc_0049D1B0: GoTo loc_0049D1BC
  loc_0049D1B2: var_280 = 0
  loc_0049D1BC: 
  loc_0049D1BF: var_160 = var_5C
  loc_0049D1C5: var_FC = "data"
  loc_0049D1CF: var_104 = 8
  loc_0049D21B: Unknown_VTable_Call[eax+28h]
  loc_0049D22D: If var_164 >= 0 Then GoTo loc_0049D252
  loc_0049D24A: var_284 = var_164
  loc_0049D250: GoTo loc_0049D25C
  loc_0049D252: var_284 = 0
  loc_0049D25C: 
  loc_0049D25F: var_1E4 = var_60
  loc_0049D265: var_60 = 0
  loc_0049D278: var_8C = 9
  loc_0049D285: var_10C = var_34
  loc_0049D28B: var_114 = &H4007
  loc_0049D2B3: call DateDiff(var_9C, 0041893Ch, &H8007, 9, 00000001h, 00000001h, var_5C, 00419D9Ch, 00000028h)
  loc_0049D2C0: Var_Ret_4 = CLng(var_9C)
  loc_0049D2C6: var_24 = Var_Ret_4
  loc_0049D2EB: var_4 = &H3E
  loc_0049D2F9: If <>var_1A8 < 0 Then GoTo loc_0049D3E7
  loc_0049D2FF: var_4 = &H40
  loc_0049D306: var_10C = FFFFFFFFh
  loc_0049D310: var_114 = 2
  loc_0049D31A: var_FC = "Fl_Inconsistente"
  loc_0049D324: var_104 = 8
  loc_0049D39B: Unknown_VTable_Call[eax+00000100h]
  loc_0049D3B0: If var_15C >= 0 Then GoTo loc_0049D3D8
  loc_0049D3D0: var_288 = var_15C
  loc_0049D3D6: GoTo loc_0049D3E2
  loc_0049D3D8: var_288 = 0
  loc_0049D3E2: GoTo loc_0049D4CA
  loc_0049D3E7: var_4 = &H44
  loc_0049D3EE: var_10C = 0
  loc_0049D3F8: var_114 = 2
  loc_0049D402: var_FC = "Fl_Inconsistente"
  loc_0049D40C: var_104 = 8
  loc_0049D483: Unknown_VTable_Call[eax+00000100h]
  loc_0049D498: If var_15C >= 0 Then GoTo loc_0049D4C0
  loc_0049D4B8: var_28C = var_15C
  loc_0049D4BE: GoTo loc_0049D4CA
  loc_0049D4C0: var_28C = 0
  loc_0049D4CA: GoTo loc_0049D5B2
  loc_0049D4CF: var_4 = &H4A
  loc_0049D4D6: var_10C = 0
  loc_0049D4E0: var_114 = 2
  loc_0049D4EA: var_FC = "Fl_Inconsistente"
  loc_0049D4F4: var_104 = 8
  loc_0049D56B: Unknown_VTable_Call[eax+00000100h]
  loc_0049D580: If var_15C >= 0 Then GoTo loc_0049D5A8
  loc_0049D5A0: var_290 = var_15C
  loc_0049D5A6: GoTo loc_0049D5B2
  loc_0049D5A8: var_290 = 0
  loc_0049D5B2: var_4 = &H4E
  loc_0049D5B9: var_10C = 80020004h
  loc_0049D5C3: var_114 = 10
  loc_0049D5CD: var_FC = 80020004h
  loc_0049D5D7: var_104 = 10
  loc_0049D64E: Unknown_VTable_Call[eax+000000ACh]
  loc_0049D663: If var_15C >= 0 Then GoTo loc_0049D68B
  loc_0049D683: var_294 = var_15C
  loc_0049D689: GoTo loc_0049D695
  loc_0049D68B: var_294 = 0
  loc_0049D695: var_4 = &H50
  loc_0049D6AF: Unknown_VTable_Call[eax+54h]
  loc_0049D6C1: If var_15C >= 0 Then GoTo loc_0049D6E6
  loc_0049D6DE: var_298 = var_15C
  loc_0049D6E4: GoTo loc_0049D6F0
  loc_0049D6E6: var_298 = 0
  loc_0049D6F0: 
  loc_0049D6F3: var_160 = var_5C
  loc_0049D6F9: var_FC = "data"
  loc_0049D703: var_104 = 8
  loc_0049D74F: Unknown_VTable_Call[ecx+28h]
  loc_0049D761: If var_164 >= 0 Then GoTo loc_0049D786
  loc_0049D77E: var_29C = var_5C
  loc_0049D784: GoTo loc_0049D790
  loc_0049D786: var_29C = 0
  loc_0049D790: 
  loc_0049D7AF: Unknown_VTable_Call[edx+34h]
  loc_0049D7C1: If var_16C >= 0 Then GoTo loc_0049D7E6
  loc_0049D7E4: GoTo loc_0049D7F0
  loc_0049D7E6: var_2A0 = 0
  loc_0049D7F0: 
  loc_0049D7F7: call __vbaDateVar(9, 0, 00419CDCh, 00000034h, 0, 9, var_5C, 00419D9Ch, 00000028h)
  loc_0049D7FD: fstp real8 ptr var_34
  loc_0049D81F: var_4 = &H52
  loc_0049D826: DoEvents
  loc_0049D82C: var_4 = &H54
  loc_0049D842: Unknown_VTable_Call[ecx+00000090h]
  loc_0049D857: If var_15C >= 0 Then GoTo loc_0049D87F
  loc_0049D877: var_2A4 = var_1B8
  loc_0049D87D: GoTo loc_0049D889
  loc_0049D87F: var_2A4 = 0
  loc_0049D889: GoTo loc_0049CBD7
  loc_0049D88E: var_4 = &H58
  loc_0049D8AB: Unknown_VTable_Call[edx+34h]
  loc_0049D8BD: If var_15C >= 0 Then GoTo loc_0049D8E2
  loc_0049D8E0: GoTo loc_0049D8EC
  loc_0049D8E2: var_2A8 = 0
  loc_0049D8EC: 
  loc_0049D902: Unknown_VTable_Call[eax+50h]
  loc_0049D914: If var_5C >= 0 Then GoTo loc_0049D939
  loc_0049D931: var_2AC = var_5C
  loc_0049D937: GoTo loc_0049D943
  loc_0049D939: var_2AC = 0
  loc_0049D943: 
  loc_0049D94E: ecx = word ptr var_148 + 1
  loc_0049D95A: edx = word ptr var_14C + 1
  loc_0049D95B: ecx = word ptr var_148 + 1 Or word ptr var_14C + 1
  loc_0049D95F: If word ptr var_148 + 1 Or word ptr var_14C + 1 = 0 Then GoTo loc_0049D9BE
  loc_0049D961: var_4 = &H59
  loc_0049D977: Unknown_VTable_Call[edx+00000098h]
  loc_0049D98C: If var_15C >= 0 Then GoTo loc_0049D9B4
  loc_0049D9B2: GoTo loc_0049D9BE
  loc_0049D9B4: var_2B0 = 0
  loc_0049D9BE: var_4 = &H5C
  loc_0049D9DB: Unknown_VTable_Call[edx+68h]
  loc_0049D9ED: If var_15C >= 0 Then GoTo loc_0049DA12
  loc_0049DA10: GoTo loc_0049DA1C
  loc_0049DA12: var_2B4 = 0
  loc_0049DA1C: 
  loc_0049DA22: Var_Ret_5 = var_150-00000001h-00000001h
  loc_0049DA2F: var_4 = &H5E
  loc_0049DA4A: Set var_5C = var_5C
  loc_0049DA5E: call __vbaStrI2(eax+3Ah, Me, var_1B8, 00419CCCh, 00000068h, var_1B8, var_150-00000001h-00000001h, eax+34h, eax+34h)
  loc_0049DA7B: var_B4 = __vbaStrI2(eax+3Ah, Me, var_1B8, 00419CCCh, 00000068h, var_1B8, var_150-00000001h-00000001h, eax+34h, eax+34h) & "Rodada"
  loc_0049DA81: var_BC = 8
  loc_0049DA8B: var_11C = &H418F58
  loc_0049DA95: var_124 = 8
  loc_0049DAB1: var_10C = &H41893C
  loc_0049DABB: var_114 = 8
  loc_0049DAD1: ecx = &H8007
  loc_0049DAE1: setnle al
  loc_0049DAED: var_104 = 11
  loc_0049DB13: var_AC = IIf(0, 9, 2)
  loc_0049DB19: var_13C = &H418F58
  loc_0049DB23: var_144 = 8
  loc_0049DB49: setz al
  loc_0049DB55: var_134 = 11
  loc_0049DBA1: var_3C = CStr(IIf(2, 10, 8 & ""))
  loc_0049DBB7: Unknown_VTable_Call[ecx+54h]
  loc_0049DBC9: If var_5C >= 0 Then GoTo loc_0049DBEE
  loc_0049DBE6: var_2B8 = var_5C
  loc_0049DBEC: GoTo loc_0049DBF8
  loc_0049DBEE: var_2B8 = 0
  loc_0049DBF8: 
  loc_0049DC5E: var_4 = &H60
  loc_0049DC6E: Set var_1B8 = 0
  loc_0049DC74: var_4 = &H62
  loc_0049DC84: Unknown_VTable_Call[eax+00000080h]
  loc_0049DC99: If var_5C >= 0 Then GoTo loc_0049DCBE
  loc_0049DCB6: var_2BC = var_15C
  loc_0049DCBC: GoTo loc_0049DCC8
  loc_0049DCBE: var_2BC = 0
  loc_0049DCC8: var_4 = &H64
  loc_0049DCD6: call __vbaCastObj(00000000h, 00419CBCh, ="", 00419CCCh, 00000080h, ="", 00000009h, 0, 9)
  loc_0049DCE1: Set ="" = __vbaCastObj(00000000h, 00419CBCh, ="", 00419CCCh, 00000080h, ="", 00000009h, 0, 9)
  loc_0049DCE7: var_4 = &H66
  loc_0049DCFA: var_104 = 9
  loc_0049DD52: call __vbaLateIdStAd(Me, Me, 00000009h, 00000000h)
  loc_0049DD64: GoTo loc_0049DF96
  loc_0049DD69: var_4 = &H69
  loc_0049DD78: var_3C = "Abre_rsGrid"
  loc_0049DD86: var_38 = "frmProgramacao"
  loc_0049DD94: Proc_004D89D0(var_38, var_3C, ecx)
  loc_0049DD99: var_1CC = Proc_004D89D0(var_38, var_3C, ecx)
  loc_0049DDB8: var_2C0 = Proc_004D89D0(var_38, var_3C, ecx)
  loc_0049DDC5: If Proc_004D89D0(var_38, var_3C, ecx) = 0 Then GoTo loc_0049DDEB
  loc_0049DDCE: If Proc_004D89D0(var_38, var_3C, ecx) = 0 Then GoTo loc_0049DF76
  loc_0049DDDB: If Proc_004D89D0(var_38, var_3C, ecx) = 0 Then GoTo loc_0049DF87
  loc_0049DDF2: call Err
  loc_0049DDFD: Set 0 = Err
  loc_0049DE09: var_B4 = 80020004h
  loc_0049DE13: var_BC = 10
  loc_0049DE1D: var_A4 = 80020004h
  loc_0049DE27: var_AC = 10
  loc_0049DE31: var_94 = 80020004h
  loc_0049DE3B: var_9C = 10
  loc_0049DE45: var_84 = 80020004h
  loc_0049DE4F: var_8C = 10
  loc_0049DE59: call Err
  loc_0049DE64: Set var_5C = Err
  loc_0049DE6A: var_15C = var_5C
  loc_0049DE86: Unknown_VTable_Call[edx+1Ch]
  loc_0049DE98: If var_5C >= 0 Then GoTo loc_0049DEBD
  loc_0049DEBB: GoTo loc_0049DEC7
  loc_0049DEBD: var_2C4 = 0
  loc_0049DEC7: 
  loc_0049DEF9: Unknown_VTable_Call[eax+44h]
  loc_0049DF0B: If 0 >= 0 Then GoTo loc_0049DF30
  loc_0049DF2E: GoTo loc_0049DF3A
  loc_0049DF30: var_2C8 = 0
  loc_0049DF3A: 
  loc_0049DF74: GoTo loc_0049DF96
  loc_0049DF76: var_4 = &H6D
  loc_0049DF7F: Resume
  loc_0049DF85: GoTo loc_0049DF96
  loc_0049DF90: Resume
  loc_0049DF96: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 8, 0, var_164, 004188D4h, 00000044h, 0, var_164)
  loc_0049DFA2: GoTo loc_0049E060
  loc_0049E05F: Exit Sub
  loc_0049E060: 
  loc_0049E075: Exit Sub
End Sub

Public Sub Proc_10_17_49E0A0
  Dim var_2C As SSCommand
  loc_0049E0C9: var_14 = &H405390
  loc_0049E0D0: var_10 = 0
  loc_0049E0D7: var_C = 0
  loc_0049E0DE: var_4 = 1
  loc_0049E0E5: var_4 = 2
  loc_0049E0EE: On Error Resume Next
  loc_0049E0F4: var_4 = 4
  loc_0049E104: var_78 = Not (eax)
  loc_0049E108: var_80 = 11
  loc_0049E14B: Set var_2C = var_2C
  loc_0049E152: SSCommand.DispID_A
  loc_0049E16A: var_4 = 6
  loc_0049E17A: var_78 = Not (eax)
  loc_0049E17E: var_80 = 11
  loc_0049E1C1: Set var_2C = var_2C
  loc_0049E1C8: SSCommand.DispID_A
  loc_0049E1E0: var_4 = 8
  loc_0049E1F0: var_78 = Not (eax)
  loc_0049E1F4: var_80 = 11
  loc_0049E237: Set var_2C = var_2C
  loc_0049E23E: SSCommand.DispID_A
  loc_0049E256: var_4 = 10
  loc_0049E266: var_78 = Not (eax)
  loc_0049E26A: var_80 = 11
  loc_0049E2AD: Set var_2C = var_2C
  loc_0049E2B4: SSCommand.DispID_A
  loc_0049E2CC: var_4 = 12
  loc_0049E2D6: var_78 = arg_C
  loc_0049E2D9: var_80 = &H400B
  loc_0049E31C: Set var_2C = Me
  loc_0049E323: SSCommand.DispID_A
  loc_0049E332: var_4 = 14
  loc_0049E33C: var_78 = arg_C
  loc_0049E33F: var_80 = &H400B
  loc_0049E382: Set var_2C = Me
  loc_0049E389: SSCommand.DispID_A
  loc_0049E398: var_4 = 16
  loc_0049E3A2: var_78 = arg_C
  loc_0049E3A5: var_80 = &H400B
  loc_0049E3E8: Set var_2C = var_2C
  loc_0049E3EF: SSCommand.DispID_A
  loc_0049E3FE: var_4 = &H12
  loc_0049E408: var_78 = arg_C
  loc_0049E40B: var_80 = &H400B
  loc_0049E44E: Set var_2C = Me
  loc_0049E455: SSCommand.DispID_A
  loc_0049E464: var_4 = &H14
  loc_0049E46E: var_78 = arg_C
  loc_0049E471: var_80 = &H400B
  loc_0049E4B4: Set var_2C = Me
  loc_0049E4BB: SSCommand.DispID_A
  loc_0049E4CA: var_4 = &H16
  loc_0049E4D4: var_78 = arg_C
  loc_0049E4D7: var_80 = &H400B
  loc_0049E51A: Set var_2C = var_2C
  loc_0049E521: SSCommand.DispID_A
  loc_0049E530: var_4 = &H18
  loc_0049E53A: var_78 = arg_C
  loc_0049E53D: var_80 = &H400B
  loc_0049E580: Set var_2C = Me
  loc_0049E587: SSCommand.DispID_A
  loc_0049E596: var_4 = &H1A
  loc_0049E5A0: var_78 = arg_C
  loc_0049E5A3: var_80 = &H400B
  loc_0049E5E6: Set var_2C = Me
  loc_0049E5ED: SSCommand.DispID_A
  loc_0049E5FC: var_4 = &H1C
  loc_0049E606: var_78 = arg_C
  loc_0049E609: var_80 = &H400B
  loc_0049E64C: Set var_2C = var_2C
  loc_0049E653: SSCommand.DispID_A
  loc_0049E662: var_4 = &H1E
  loc_0049E66C: var_78 = arg_C
  loc_0049E66F: var_80 = &H400B
  loc_0049E6B2: Set var_2C = Me
  loc_0049E6B9: SSCommand.DispID_A
  loc_0049E6C8: var_4 = &H20
  loc_0049E6D2: var_78 = arg_C
  loc_0049E6D5: var_80 = &H400B
  loc_0049E718: Set var_2C = Me
  loc_0049E71F: SSCommand.DispID_A
  loc_0049E72E: var_4 = &H22
  loc_0049E738: var_78 = arg_C
  loc_0049E73B: var_80 = &H400B
  loc_0049E77E: Set var_2C = var_2C
  loc_0049E785: SSCommand.DispID_A
  loc_0049E794: var_4 = &H24
  loc_0049E79E: var_78 = arg_C
  loc_0049E7A1: var_80 = &H400B
  loc_0049E7E4: Set var_2C = Me
  loc_0049E7EB: SSCommand.DispID_A
  loc_0049E7FA: var_4 = &H26
  loc_0049E804: var_78 = arg_C
  loc_0049E807: var_80 = &H400B
  loc_0049E851: Me.AutoSize
  loc_0049E860: var_4 = &H28
  loc_0049E86A: var_78 = arg_C
  loc_0049E86D: var_80 = &H400B
  loc_0049E8B7: var_2C.AutoSize
  loc_0049E8C6: var_4 = &H2A
  loc_0049E8D0: var_78 = arg_C
  loc_0049E8D3: var_80 = &H400B
  loc_0049E916: Set var_2C = Me
  loc_0049E91D: SSCommand.DispID_A
  loc_0049E92C: var_4 = &H2C
  loc_0049E936: var_78 = arg_C
  loc_0049E939: var_80 = &H400B
  loc_0049E983: Me.AutoSize
  loc_0049E992: var_4 = &H2E
  loc_0049E99C: var_78 = arg_C
  loc_0049E99F: var_80 = &H400B
  loc_0049E9E9: var_2C.AutoSize
  loc_0049E9F8: GoTo loc_0049EBFA
  loc_0049E9FD: var_4 = &H31
  loc_0049EA0C: var_28 = "Habilitar"
  loc_0049EA1A: var_24 = "frmProgramacao"
  loc_0049EA28: Proc_004D89D0(var_28, edx, var_24)
  loc_0049EA2D: var_C8 = Proc_004D89D0(var_28, edx, var_24)
  loc_0049EA4C: var_E0 = Proc_004D89D0(var_28, edx, var_24)
  loc_0049EA59: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_0049EA7F
  loc_0049EA62: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_0049EBDA
  loc_0049EA6F: If Proc_004D89D0(var_28, edx, var_24) = 0 Then GoTo loc_0049EBEB
  loc_0049EA86: call Err(00000001h, edi, esi, ebx)
  loc_0049EA91: Set var_30 = Err(00000001h, edi, esi, ebx)
  loc_0049EA97: var_C0 = var_30
  loc_0049EA9D: var_68 = 80020004h
  loc_0049EAA4: var_70 = 10
  loc_0049EAAB: var_58 = 80020004h
  loc_0049EAB2: var_60 = 10
  loc_0049EAB9: var_48 = 80020004h
  loc_0049EAC0: var_50 = 10
  loc_0049EAC7: var_38 = 80020004h
  loc_0049EACE: var_40 = 10
  loc_0049EAD5: call Err
  loc_0049EAE6: var_B8 = Err
  loc_0049EB02: Unknown_VTable_Call[eax+1Ch]
  loc_0049EB14: If var_BC >= 0 Then GoTo loc_0049EB39
  loc_0049EB31: var_E4 = var_BC
  loc_0049EB37: GoTo loc_0049EB43
  loc_0049EB39: var_E4 = 0
  loc_0049EB43: 
  loc_0049EB69: Unknown_VTable_Call[ecx+44h]
  loc_0049EB7B: If var_C4 >= 0 Then GoTo loc_0049EBA0
  loc_0049EB98: var_E8 = var_30
  loc_0049EB9E: GoTo loc_0049EBAA
  loc_0049EBA0: var_E8 = 0
  loc_0049EBAA: 
  loc_0049EBD8: GoTo loc_0049EBFA
  loc_0049EBDA: var_4 = &H35
  loc_0049EBE3: Resume
  loc_0049EBE9: GoTo loc_0049EBFA
  loc_0049EBEB: var_4 = &H37
  loc_0049EBF4: Resume
  loc_0049EBFA: call Exit Sub(FFFFFFFFh, FFFFFFFEh, 10, var_30, 004188D4h, 00000044h, var_30, var_30, 004188D4h)
  loc_0049EC05: GoTo loc_0049EC49
  loc_0049EC48: Exit Sub
  loc_0049EC49: 
End Sub

Public Sub Proc_10_18_49EC60
  loc_0049EC85: var_4 = &H405528
  loc_0049ECCC: ReDim var_2C(esi To 7)
  loc_0049ECD5: var_34 = "rsGrid"
  loc_0049ECDC: var_3C = 8
  loc_0049ECEC: shl ecx, 04h
  loc_0049ECF4: Me.GetTypeInfoCount = Me.GetTypeInfoCount - edi.%x1 = GetIDsOfNames(%x2) 'Ignore this
  loc_0049ECFC: ecx = "rsGrid"
  loc_0049ED12: Set var_14 = Me.SaveProp
  loc_0049ED1E: var_44 = var_14
  loc_0049ED21: var_4C = &H4009
  loc_0049ED2E: shl ecx, 04h
  loc_0049ED31: var_B8 = Me.%x1 = GetIDsOfNames(%x2) 'Ignore this
  loc_0049ED40: Me.GetTypeInfoCount = Me.GetTypeInfoCount - Me.%x1 = GetIDsOfNames(%x2) 'Ignore this
  loc_0049ED42: Me.GetTypeInfoCount = Me.GetTypeInfoCount + 00000010h
  loc_0049ED45: call __vbaVarZero(esi, esi, esi)
  loc_0049ED53: var_54 = "Fl_Definir"
  loc_0049ED5A: var_5C = 8
  loc_0049ED61: 00000002h = 00000002h - eax+14h
  loc_0049ED67: shl ecx, 04h
  loc_0049ED6A: 00000002h = 00000002h + eax+0Ch
  loc_0049ED6D: ecx = "Fl_Definir"
  loc_0049ED7D: var_6C = &H400B
  loc_0049ED84: 00000003h = 00000003h - eax+14h
  loc_0049ED8A: shl ecx, 04h
  loc_0049ED8D: 00000003h = 00000003h + eax+0Ch
  loc_0049ED90: call __vbaVarZero
  loc_0049ED96: var_74 = "Qt_Rodada"
  loc_0049ED9D: var_7C = 8
  loc_0049EDAF: 00000004h = 00000004h - eax+14h
  loc_0049EDB2: shl ecx, 04h
  loc_0049EDB5: 00000004h = 00000004h + eax+0Ch
  loc_0049EDB8: ecx = "Qt_Rodada"
  loc_0049EDC5: var_84 = ebx+3Ah
  loc_0049EDCB: var_8C = &H4002
  loc_0049EDD5: 00000005h = 00000005h - eax+14h
  loc_0049EDDE: shl ecx, 04h
  loc_0049EDE1: 00000005h = 00000005h + eax+0Ch
  loc_0049EDE4: call __vbaVarZero
  loc_0049EDF2: var_94 = "qryInsereProgramacao"
  loc_0049EDFC: var_9C = 8
  loc_0049EE06: 00000006h = 00000006h - eax+14h
  loc_0049EE0F: shl ecx, 04h
  loc_0049EE12: 00000006h = 00000006h + eax+0Ch
  loc_0049EE15: ecx = "qryInsereProgramacao"
  loc_0049EE22: Set var_18 = Me.Reset
  loc_0049EE2E: var_A4 = var_18
  loc_0049EE34: var_AC = &H4009
  loc_0049EE46: 00000007h = 00000007h - Me.%x1 = GetIDsOfNames(%x2) 'Ignore this
  loc_0049EE4B: shl ecx, 04h
  loc_0049EE54: 00000007h = 00000007h + Me.GetTypeInfoCount
  loc_0049EE56: call __vbaVarZero
  loc_0049EE79: call __vbaCastObj(var_14, 00419CBCh)
  loc_0049EE83: Set var_B4 = __vbaCastObj(var_14, 00419CBCh)
  loc_0049EE92: call __vbaCastObj(var_18, 0041C3D0h)
  loc_0049EE96: Set Me = __vbaCastObj(var_18, 0041C3D0h)
  loc_0049EEA1: call Erase(esi, var_2C)
  loc_0049EEAF: ecx = Array(var_2C)
  loc_0049EECD: GoTo loc_0049EEF8
  loc_0049EEF7: Exit Sub
  loc_0049EEF8: 
End Sub

