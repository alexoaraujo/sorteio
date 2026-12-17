VERSION 5.00
Begin VB.Form frmVBGuard 'Offset: 000056CA
  Caption = "OCORREU UM ERRO INESPERADO!!!"
  ScaleMode = 1
  AutoRedraw = False
  FontTransparent = True
  Icon = "frmVBGuard.frx":0000
  LinkTopic = "Form1"
  ControlBox = 0   'False
  ClientLeft = 45
  ClientTop = 270
  ClientWidth = 6615
  ClientHeight = 4980
  StartUpPosition = 2 'CenterScreen
  Begin VB.CommandButton cmdImprimir 'Offset: 00005B66
    Caption = "Im&primir este   ERRO"
    Left = 4020
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 8
  End
  Begin VB.CommandButton cmdAcao 'Offset: 00005BA1
    Caption = "&Tentar Novamente"
    Index = 2
    Left = 2700
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 4
  End
  Begin VB.CommandButton cmdAcao 'Offset: 00005BD9
    Caption = "&Ignorar e Continuar"
    Index = 1
    Left = 1380
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 3
  End
  Begin VB.CommandButton cmdAcao 'Offset: 00005C14
    Caption = "&Sair do Sistema"
    Index = 0
    Left = 60
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 2
  End
  Begin VB.CommandButton cmdEmail 'Offset: 00005C4B
    Caption = "&Enviar e-mail"
    Left = 5340
    Top = 4380
    Width = 1260
    Height = 564
    TabIndex = 5
    Picture = "frmVBGuard.frx":0442
    Style = 1
  End
  Begin VB.Frame Frame2 'Offset: 000060C1
    Caption = "Como este erro ocorreu ?"
    Left = 45
    Top = 3420
    Width = 6450
    Height = 876
    TabIndex = 7
    Begin VB.TextBox TxtCondErro 'Offset: 000060FA
      Left = 96
      Top = 240
      Width = 6285
      Height = 564
      TabIndex = 1
      MultiLine = -1  'True
    End
  End
  Begin VB.Frame Frame1 'Offset: 0000611F
    Caption = " Detalhes do Erro "
    Left = 45
    Top = 660
    Width = 6480
    Height = 2724
    TabIndex = 0
    Begin VB.TextBox TxtErro 'Offset: 00006152
      Left = 120
      Top = 240
      Width = 6240
      Height = 2412
      Text = "Text1"
      TabIndex = 6
      MultiLine = -1  'True
      TabStop = 0   'False
      Locked = -1  'True
      BeginProperty Font
        Name = "Courier"
        Size = 9,75
        Charset = 0
        Weight = 400
        Underline = 0 'False
        Italic = 0 'False
        Strikethrough = 0 'False
      EndProperty
    End
  End
  Begin VB.Image ImgMeta 'Offset: 00006193
    Picture = "frmVBGuard.frx":0884
    Left = 4200
    Top = 60
    Width = 2280
    Height = 735
    Stretch = -1  'True
  End
  Begin VB.Label lblInfo 'Offset: 00006DFC
    Caption = "Clique no bot�o de imprimir ou anote os dados abaixo para envio � META. Caso n�o saiba como proceder, ligue para 0xx13 - 289-5906"
    Left = 60
    Top = 0
    Width = 4095
    Height = 675
    TabIndex = 9
    BackStyle = 0 'Transparent
    BeginProperty Font
      Name = "Tahoma"
      Size = 8,25
      Charset = 0
      Weight = 700
      Underline = 0 'False
      Italic = 0 'False
      Strikethrough = 0 'False
    EndProperty
  End
End

Attribute VB_Name = "frmVBGuard"

Private Type UDT_1_00404C34
  bStruc(36) As Byte ' String fields: 5
End Type

Private Type UDT_2_00404930
  bStruc(24) As Byte ' String fields: 3
End Type

Private Type UDT_3_0040487C
  bStruc(24) As Byte ' String fields: 3
End Type


Private Sub cmdAcao_Click(Index As Integer) '40D200
  loc_0040D200: 55                    push ebp
  loc_0040D201: 8BEC                  mov ebp, esp
  loc_0040D203: 83EC0C                sub esp, 0000000Ch
  loc_0040D206: 68B61A4000            push 00401AB6h ; __vbaExceptHandler
  loc_0040D20B: 64A100000000          mov eax, fs:[00000000h]
  loc_0040D211: 50                    push eax
  loc_0040D212: 64892500000000        mov fs:[00000000h], esp
  loc_0040D219: 83EC20                sub esp, 00000020h
  loc_0040D21C: 53                    push ebx
  loc_0040D21D: 56                    push esi
  loc_0040D21E: 57                    push edi
  loc_0040D21F: 8965F4                mov var_C, esp
  loc_0040D222: C745F8681A4000        mov var_8, 00401A68h
  loc_0040D229: 8B7508                mov esi, arg_8
  loc_0040D22C: 8BC6                  mov eax, esi
  loc_0040D22E: 83E001                and eax, 00000001h
  loc_0040D231: 8945FC                mov var_4, eax
  loc_0040D234: 83E6FE                and esi, FFFFFFFEh
  loc_0040D237: 56                    push esi
  loc_0040D238: 897508                mov arg_8, esi
  loc_0040D23B: 8B0E                  mov ecx, [esi]
  loc_0040D23D: FF5104                call [ecx+00000004h]
  loc_0040D240: 8B550C                mov edx, arg_C
  loc_0040D243: 33DB                  xor ebx, ebx
  loc_0040D245: 895DE8                mov var_18, ebx
  loc_0040D248: 895DE4                mov var_1C, ebx
  loc_0040D24B: 0FBF02                movsx eax, [edx]
  loc_0040D24E: 2BC3                  sub eax, ebx
  loc_0040D250: 7428                  jz 0040D27Ah
  loc_0040D252: 48                    dec eax
  loc_0040D253: 7414                  jz 0040D269h
  loc_0040D255: 48                    dec eax
  loc_0040D256: 753A                  jnz 0040D292h
  loc_0040D258: C70524E0400004000000  mov [0040E024h], 00000004h
  loc_0040D262: BAF0544000            mov edx, 004054F0h ; "Foi feita uma nova tentativa"
  loc_0040D267: EB20                  jmp 0040D289h
  loc_0040D269: C70524E0400005000000  mov [0040E024h], 00000005h
  loc_0040D273: BAC0544000            mov edx, 004054C0h ; "O erro foi ignorado "
  loc_0040D278: EB0F                  jmp 0040D289h
  loc_0040D27A: C70524E0400003000000  mov [0040E024h], 00000003h
  loc_0040D284: BA88544000            mov edx, 00405488h ; "O programa foi terminado"
  loc_0040D289: 8D4DE8                lea ecx, var_18
  loc_0040D28C: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040D292: 8B06                  mov eax, [esi]
  loc_0040D294: 8D4DE8                lea ecx, var_18
  loc_0040D297: 51                    push ecx
  loc_0040D298: 56                    push esi
  loc_0040D299: FF9004070000          call [eax+00000704h]
  loc_0040D29F: 391DCCE34000          cmp [0040E3CCh], ebx
  loc_0040D2A5: 7510                  jnz 0040D2B7h
  loc_0040D2A7: 68CCE34000            push 0040E3CCh
  loc_0040D2AC: 6834454000            push 00404534h
  loc_0040D2B1: FF1554114000          call [00401154h] ; __vbaNew2
  loc_0040D2B7: 8B3DCCE34000          mov edi, [0040E3CCh]
  loc_0040D2BD: 8D45E4                lea eax, var_1C
  loc_0040D2C0: 56                    push esi
  loc_0040D2C1: 50                    push eax
  loc_0040D2C2: 8B17                  mov edx, [edi]
  loc_0040D2C4: 8955CC                mov var_34, edx
  loc_0040D2C7: FF1588104000          call [00401088h] ; __vbaObjSetAddref
  loc_0040D2CD: 8B4DCC                mov ecx, var_34
  loc_0040D2D0: 50                    push eax
  loc_0040D2D1: 57                    push edi
  loc_0040D2D2: FF5110                call [ecx+00000010h]
  loc_0040D2D5: 3BC3                  cmp eax, ebx
  loc_0040D2D7: DBE2                  fnclex
  loc_0040D2D9: 7D0F                  jge 0040D2EAh
  loc_0040D2DB: 6A10                  push 00000010h
  loc_0040D2DD: 6824454000            push 00404524h
  loc_0040D2E2: 57                    push edi
  loc_0040D2E3: 50                    push eax
  loc_0040D2E4: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040D2EA: 8D4DE4                lea ecx, var_1C
  loc_0040D2ED: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_0040D2F3: 895DFC                mov var_4, ebx
  loc_0040D2F6: 6811D34000            push 0040D311h ; "䖋倈ႋ勿謈ﱅ䶋忬摞ඉ"
  loc_0040D2FB: EB0A                  jmp 0040D307h
  loc_0040D2FD: 8D4DE4                lea ecx, var_1C
  loc_0040D300: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_0040D306: C3                    ret
  loc_0040D307: 8D4DE8                lea ecx, var_18
  loc_0040D30A: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040D310: C3                    ret
  loc_0040D311: 8B4508                mov eax, arg_8
  loc_0040D314: 50                    push eax
  loc_0040D315: 8B10                  mov edx, [eax]
  loc_0040D317: FF5208                call [edx+00000008h]
  loc_0040D31A: 8B45FC                mov eax, var_4
  loc_0040D31D: 8B4DEC                mov ecx, var_14
  loc_0040D320: 5F                    pop edi
  loc_0040D321: 5E                    pop esi
  loc_0040D322: 64890D00000000        mov fs:[00000000h], ecx
  loc_0040D329: 5B                    pop ebx
  loc_0040D32A: 8BE5                  mov esp, ebp
  loc_0040D32C: 5D                    pop ebp
  loc_0040D32D: C20800                retn 0008h
End Sub

Private Sub cmdEmail_Click() '40C730
  loc_0040C730: 55                    push ebp
  loc_0040C731: 8BEC                  mov ebp, esp
  loc_0040C733: 83EC14                sub esp, 00000014h
  loc_0040C736: 68B61A4000            push 00401AB6h ; __vbaExceptHandler
  loc_0040C73B: 64A100000000          mov eax, fs:[00000000h]
  loc_0040C741: 50                    push eax
  loc_0040C742: 64892500000000        mov fs:[00000000h], esp
  loc_0040C749: 81EC4C010000          sub esp, 0000014Ch
  loc_0040C74F: 53                    push ebx
  loc_0040C750: 56                    push esi
  loc_0040C751: 57                    push edi
  loc_0040C752: 8965EC                mov var_14, esp
  loc_0040C755: C745F0301A4000        mov var_10, 00401A30h
  loc_0040C75C: 8B5D08                mov ebx, arg_8
  loc_0040C75F: 8BC3                  mov eax, ebx
  loc_0040C761: 83E001                and eax, 00000001h
  loc_0040C764: 8945F4                mov var_C, eax
  loc_0040C767: 83E3FE                and ebx, FFFFFFFEh
  loc_0040C76A: 895D08                mov arg_8, ebx
  loc_0040C76D: 33F6                  xor esi, esi
  loc_0040C76F: 8975F8                mov var_8, esi
  loc_0040C772: 8B0B                  mov ecx, [ebx]
  loc_0040C774: 53                    push ebx
  loc_0040C775: FF5104                call [ecx+00000004h]
  loc_0040C778: B909000000            mov ecx, 00000009h
  loc_0040C77D: 33C0                  xor eax, eax
  loc_0040C77F: 8D7D9C                lea edi, var_64
  loc_0040C782: F3AB                  repz stosd
  loc_0040C784: 89B57CFFFFFF          mov var_84, esi
  loc_0040C78A: 89B578FFFFFF          mov var_88, esi
  loc_0040C790: 89B574FFFFFF          mov var_8C, esi
  loc_0040C796: 89B570FFFFFF          mov var_90, esi
  loc_0040C79C: 89B56CFFFFFF          mov var_94, esi
  loc_0040C7A2: 89B568FFFFFF          mov var_98, esi
  loc_0040C7A8: 89B564FFFFFF          mov var_9C, esi
  loc_0040C7AE: 89B560FFFFFF          mov var_A0, esi
  loc_0040C7B4: 89B55CFFFFFF          mov var_A4, esi
  loc_0040C7BA: 89B558FFFFFF          mov var_A8, esi
  loc_0040C7C0: 89B548FFFFFF          mov var_B8, esi
  loc_0040C7C6: 89B538FFFFFF          mov var_C8, esi
  loc_0040C7CC: 89B528FFFFFF          mov var_D8, esi
  loc_0040C7D2: 89B518FFFFFF          mov var_E8, esi
  loc_0040C7D8: 89B5E4FEFFFF          mov var_11C, esi
  loc_0040C7DE: 89B5E0FEFFFF          mov var_120, esi
  loc_0040C7E4: B909000000            mov ecx, 00000009h
  loc_0040C7E9: 8DBDA8FEFFFF          lea edi, var_158
  loc_0040C7EF: F3AB                  repz stosd
  loc_0040C7F1: 56                    push esi
  loc_0040C7F2: 6840544000            push 00405440h
  loc_0040C7F7: 8D55C4                lea edx, var_3C
  loc_0040C7FA: 52                    push edx
  loc_0040C7FB: 8B3DCC104000          mov edi, [004010CCh] ; __vbaAryConstruct2
  loc_0040C801: FFD7                  call edi
  loc_0040C803: 56                    push esi
  loc_0040C804: 6840544000            push 00405440h
  loc_0040C809: 8D4584                lea eax, var_7C
  loc_0040C80C: 50                    push eax
  loc_0040C80D: FFD7                  call edi
  loc_0040C80F: 6A01                  push 00000001h
  loc_0040C811: FF1578104000          call [00401078h] ; __vbaOnError
  loc_0040C817: 3935CCE34000          cmp [0040E3CCh], esi
  loc_0040C81D: 7510                  jnz 0040C82Fh
  loc_0040C81F: 68CCE34000            push 0040E3CCh
  loc_0040C824: 6834454000            push 00404534h
  loc_0040C829: FF1554114000          call [00401154h] ; __vbaNew2
  loc_0040C82F: 8B3DCCE34000          mov edi, [0040E3CCh]
  loc_0040C835: 8B0F                  mov ecx, [edi]
  loc_0040C837: 8D955CFFFFFF          lea edx, var_A4
  loc_0040C83D: 52                    push edx
  loc_0040C83E: 57                    push edi
  loc_0040C83F: FF5114                call [ecx+00000014h]
  loc_0040C842: DBE2                  fnclex
  loc_0040C844: 3BC6                  cmp eax, esi
  loc_0040C846: 7D0F                  jge 0040C857h
  loc_0040C848: 6A14                  push 00000014h
  loc_0040C84A: 6824454000            push 00404524h
  loc_0040C84F: 57                    push edi
  loc_0040C850: 50                    push eax
  loc_0040C851: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040C857: 8B855CFFFFFF          mov eax, var_A4
  loc_0040C85D: 8BF8                  mov edi, eax
  loc_0040C85F: 8B08                  mov ecx, [eax]
  loc_0040C861: 8D957CFFFFFF          lea edx, var_84
  loc_0040C867: 52                    push edx
  loc_0040C868: 50                    push eax
  loc_0040C869: FF5158                call [ecx+00000058h]
  loc_0040C86C: DBE2                  fnclex
  loc_0040C86E: 3BC6                  cmp eax, esi
  loc_0040C870: 7D0F                  jge 0040C881h
  loc_0040C872: 6A58                  push 00000058h
  loc_0040C874: 6844454000            push 00404544h
  loc_0040C879: 57                    push edi
  loc_0040C87A: 50                    push eax
  loc_0040C87B: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040C881: 8B857CFFFFFF          mov eax, var_84
  loc_0040C887: 50                    push eax
  loc_0040C888: FF15BC104000          call [004010BCh] ; rtcUpperCaseBstr
  loc_0040C88E: 8BD0                  mov edx, eax
  loc_0040C890: 8D8D78FFFFFF          lea ecx, var_88
  loc_0040C896: 8B35AC114000          mov esi, [004011ACh] ; __vbaStrMove
  loc_0040C89C: FFD6                  call __vbaStrMove
  loc_0040C89E: 50                    push eax
  loc_0040C89F: 682C534000            push 0040532Ch ; " RELATÓRIO DE ERROS"
  loc_0040C8A4: 8B3D4C104000          mov edi, [0040104Ch] ; __vbaStrCat
  loc_0040C8AA: FFD7                  call edi
  loc_0040C8AC: 8BD0                  mov edx, eax
  loc_0040C8AE: 8D8D74FFFFFF          lea ecx, var_8C
  loc_0040C8B4: FFD6                  call __vbaStrMove
  loc_0040C8B6: 8BD0                  mov edx, eax
  loc_0040C8B8: 8D4DA0                lea ecx, var_60
  loc_0040C8BB: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040C8C1: 8D8D74FFFFFF          lea ecx, var_8C
  loc_0040C8C7: 51                    push ecx
  loc_0040C8C8: 8D9578FFFFFF          lea edx, var_88
  loc_0040C8CE: 52                    push edx
  loc_0040C8CF: 8D857CFFFFFF          lea eax, var_84
  loc_0040C8D5: 50                    push eax
  loc_0040C8D6: 6A03                  push 00000003h
  loc_0040C8D8: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_0040C8DE: 83C410                add esp, 00000010h
  loc_0040C8E1: 8D8D5CFFFFFF          lea ecx, var_A4
  loc_0040C8E7: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_0040C8ED: 8B0B                  mov ecx, [ebx]
  loc_0040C8EF: 53                    push ebx
  loc_0040C8F0: FF9114030000          call [ecx+00000314h]
  loc_0040C8F6: 50                    push eax
  loc_0040C8F7: 8D955CFFFFFF          lea edx, var_A4
  loc_0040C8FD: 52                    push edx
  loc_0040C8FE: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_0040C904: 8985D8FEFFFF          mov var_128, eax
  loc_0040C90A: 8B08                  mov ecx, [eax]
  loc_0040C90C: 8D957CFFFFFF          lea edx, var_84
  loc_0040C912: 52                    push edx
  loc_0040C913: 50                    push eax
  loc_0040C914: FF91A0000000          call [ecx+000000A0h]
  loc_0040C91A: DBE2                  fnclex
  loc_0040C91C: 85C0                  test eax, eax
  loc_0040C91E: 7D18                  jge 0040C938h
  loc_0040C920: 68A0000000            push 000000A0h
  loc_0040C925: 6840414000            push 00404140h
  loc_0040C92A: 8B8DD8FEFFFF          mov ecx, var_128
  loc_0040C930: 51                    push ecx
  loc_0040C931: 50                    push eax
  loc_0040C932: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040C938: 8B13                  mov edx, [ebx]
  loc_0040C93A: 53                    push ebx
  loc_0040C93B: FF920C030000          call [edx+0000030Ch]
  loc_0040C941: 50                    push eax
  loc_0040C942: 8D8558FFFFFF          lea eax, var_A8
  loc_0040C948: 50                    push eax
  loc_0040C949: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_0040C94F: 8985D0FEFFFF          mov var_130, eax
  loc_0040C955: 8B08                  mov ecx, [eax]
  loc_0040C957: 8D9568FFFFFF          lea edx, var_98
  loc_0040C95D: 52                    push edx
  loc_0040C95E: 50                    push eax
  loc_0040C95F: FF91A0000000          call [ecx+000000A0h]
  loc_0040C965: DBE2                  fnclex
  loc_0040C967: 85C0                  test eax, eax
  loc_0040C969: 7D18                  jge 0040C983h
  loc_0040C96B: 68A0000000            push 000000A0h
  loc_0040C970: 6840414000            push 00404140h
  loc_0040C975: 8B8DD0FEFFFF          mov ecx, var_130
  loc_0040C97B: 51                    push ecx
  loc_0040C97C: 50                    push eax
  loc_0040C97D: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040C983: 8B957CFFFFFF          mov edx, var_84
  loc_0040C989: 52                    push edx
  loc_0040C98A: 68B84A4000            push 00404AB8h ; vbCrLf
  loc_0040C98F: FFD7                  call edi
  loc_0040C991: 8BD0                  mov edx, eax
  loc_0040C993: 8D8D78FFFFFF          lea ecx, var_88
  loc_0040C999: FFD6                  call __vbaStrMove
  loc_0040C99B: 50                    push eax
  loc_0040C99C: 68B84A4000            push 00404AB8h ; vbCrLf
  loc_0040C9A1: FFD7                  call edi
  loc_0040C9A3: 8BD0                  mov edx, eax
  loc_0040C9A5: 8D8D74FFFFFF          lea ecx, var_8C
  loc_0040C9AB: FFD6                  call __vbaStrMove
  loc_0040C9AD: 50                    push eax
  loc_0040C9AE: 6874534000            push 00405374h ; "Condições onde o erro ocorreu :"
  loc_0040C9B3: FFD7                  call edi
  loc_0040C9B5: 8BD0                  mov edx, eax
  loc_0040C9B7: 8D8D70FFFFFF          lea ecx, var_90
  loc_0040C9BD: FFD6                  call __vbaStrMove
  loc_0040C9BF: 50                    push eax
  loc_0040C9C0: 68B84A4000            push 00404AB8h ; vbCrLf
  loc_0040C9C5: FFD7                  call edi
  loc_0040C9C7: 8BD0                  mov edx, eax
  loc_0040C9C9: 8D8D6CFFFFFF          lea ecx, var_94
  loc_0040C9CF: FFD6                  call __vbaStrMove
  loc_0040C9D1: 50                    push eax
  loc_0040C9D2: 68B84A4000            push 00404AB8h ; vbCrLf
  loc_0040C9D7: FFD7                  call edi
  loc_0040C9D9: 8BD0                  mov edx, eax
  loc_0040C9DB: 8D8D64FFFFFF          lea ecx, var_9C
  loc_0040C9E1: FFD6                  call __vbaStrMove
  loc_0040C9E3: 50                    push eax
  loc_0040C9E4: 8B8568FFFFFF          mov eax, var_98
  loc_0040C9EA: 50                    push eax
  loc_0040C9EB: FFD7                  call edi
  loc_0040C9ED: 8BD0                  mov edx, eax
  loc_0040C9EF: 8D8D60FFFFFF          lea ecx, var_A0
  loc_0040C9F5: FFD6                  call __vbaStrMove
  loc_0040C9F7: 8BD0                  mov edx, eax
  loc_0040C9F9: 8D4DA4                lea ecx, var_5C
  loc_0040C9FC: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040CA02: 8D8D60FFFFFF          lea ecx, var_A0
  loc_0040CA08: 51                    push ecx
  loc_0040CA09: 8D9568FFFFFF          lea edx, var_98
  loc_0040CA0F: 52                    push edx
  loc_0040CA10: 8D8564FFFFFF          lea eax, var_9C
  loc_0040CA16: 50                    push eax
  loc_0040CA17: 8D8D6CFFFFFF          lea ecx, var_94
  loc_0040CA1D: 51                    push ecx
  loc_0040CA1E: 8D9570FFFFFF          lea edx, var_90
  loc_0040CA24: 52                    push edx
  loc_0040CA25: 8D8574FFFFFF          lea eax, var_8C
  loc_0040CA2B: 50                    push eax
  loc_0040CA2C: 8D8D78FFFFFF          lea ecx, var_88
  loc_0040CA32: 51                    push ecx
  loc_0040CA33: 8D957CFFFFFF          lea edx, var_84
  loc_0040CA39: 52                    push edx
  loc_0040CA3A: 6A08                  push 00000008h
  loc_0040CA3C: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_0040CA42: 8D8558FFFFFF          lea eax, var_A8
  loc_0040CA48: 50                    push eax
  loc_0040CA49: 8D8D5CFFFFFF          lea ecx, var_A4
  loc_0040CA4F: 51                    push ecx
  loc_0040CA50: 6A02                  push 00000002h
  loc_0040CA52: FF1534104000          call [00401034h] ; __vbaFreeObjList
  loc_0040CA58: 83C430                add esp, 00000030h
  loc_0040CA5B: C745BC00000000        mov var_44, 00000000h
  loc_0040CA62: B801000000            mov eax, 00000001h
  loc_0040CA67: 8945B8                mov var_48, eax
  loc_0040CA6A: C745B402000000        mov var_4C, 00000002h
  loc_0040CA71: 8B5590                mov edx, var_70
  loc_0040CA74: 894204                mov [edx+00000004h], eax
  loc_0040CA77: 68B8534000            push 004053B8h ; "SMTP:"
  loc_0040CA7C: 8B4338                mov eax, [ebx+00000038h]
  loc_0040CA7F: 50                    push eax
  loc_0040CA80: FFD7                  call edi
  loc_0040CA82: 8BD0                  mov edx, eax
  loc_0040CA84: 8D8D7CFFFFFF          lea ecx, var_84
  loc_0040CA8A: FFD6                  call __vbaStrMove
  loc_0040CA8C: 8BD0                  mov edx, eax
  loc_0040CA8E: 8B4D90                mov ecx, var_70
  loc_0040CA91: 83C10C                add ecx, 0000000Ch
  loc_0040CA94: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040CA9A: 8D8D7CFFFFFF          lea ecx, var_84
  loc_0040CAA0: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040CAA6: 8B5334                mov edx, [ebx+00000034h]
  loc_0040CAA9: 8B4590                mov eax, var_70
  loc_0040CAAC: 8D4808                lea ecx, [eax+00000008h]
  loc_0040CAAF: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040CAB5: 8D4DC4                lea ecx, var_3C
  loc_0040CAB8: 898DE0FEFFFF          mov var_120, ecx
  loc_0040CABE: 8D5584                lea edx, var_7C
  loc_0040CAC1: 8995E4FEFFFF          mov var_11C, edx
  loc_0040CAC7: 6A00                  push 00000000h
  loc_0040CAC9: 6A01                  push 00000001h
  loc_0040CACB: 8D85E0FEFFFF          lea eax, var_120
  loc_0040CAD1: 50                    push eax
  loc_0040CAD2: 8D8DE4FEFFFF          lea ecx, var_11C
  loc_0040CAD8: 51                    push ecx
  loc_0040CAD9: 8D559C                lea edx, var_64
  loc_0040CADC: 52                    push edx
  loc_0040CADD: 8D85A8FEFFFF          lea eax, var_158
  loc_0040CAE3: 50                    push eax
  loc_0040CAE4: 68344C4000            push 00404C34h ; UDT_1_00404C34
  loc_0040CAE9: FF15E8104000          call [004010E8h] ; __vbaRecUniToAnsi
  loc_0040CAEF: 50                    push eax
  loc_0040CAF0: 6A00                  push 00000000h
  loc_0040CAF2: 6A00                  push 00000000h
  loc_0040CAF4: E88F85FFFF            call 00405088h ; MAPISendMail(%x1e, %x2e, %x3e, %x4e, %x5e, %x6e, %x7e)
  loc_0040CAF9: 8985DCFEFFFF          mov var_124, eax
  loc_0040CAFF: FF1554104000          call [00401054h] ; __vbaSetSystemError
  loc_0040CB05: 8D8DA8FEFFFF          lea ecx, var_158
  loc_0040CB0B: 51                    push ecx
  loc_0040CB0C: 8D559C                lea edx, var_64
  loc_0040CB0F: 52                    push edx
  loc_0040CB10: 68344C4000            push 00404C34h ; UDT_1_00404C34
  loc_0040CB15: FF1540104000          call [00401040h] ; __vbaRecAnsiToUni
  loc_0040CB1B: 8D85A8FEFFFF          lea eax, var_158
  loc_0040CB21: 50                    push eax
  loc_0040CB22: 68344C4000            push 00404C34h ; UDT_1_00404C34
  loc_0040CB27: FF15A0114000          call [004011A0h] ; __vbaRecDestructAnsi
  loc_0040CB2D: 8B85DCFEFFFF          mov eax, var_124
  loc_0040CB33: 85C0                  test eax, eax
  loc_0040CB35: 0F8537020000          jnz 0040CD72h
  loc_0040CB3B: B904000280            mov ecx, 80020004h
  loc_0040CB40: 898D20FFFFFF          mov var_E0, ecx
  loc_0040CB46: B80A000000            mov eax, 0000000Ah
  loc_0040CB4B: 898518FFFFFF          mov var_E8, eax
  loc_0040CB51: 898D30FFFFFF          mov var_D0, ecx
  loc_0040CB57: 898528FFFFFF          mov var_D8, eax
  loc_0040CB5D: 898D40FFFFFF          mov var_C0, ecx
  loc_0040CB63: 898538FFFFFF          mov var_C8, eax
  loc_0040CB69: 68C8534000            push 004053C8h ; "Relatório de Erros enviado para "
  loc_0040CB6E: 8B4B34                mov ecx, [ebx+00000034h]
  loc_0040CB71: 51                    push ecx
  loc_0040CB72: FFD7                  call edi
  loc_0040CB74: 8BD0                  mov edx, eax
  loc_0040CB76: 8D8D7CFFFFFF          lea ecx, var_84
  loc_0040CB7C: FFD6                  call __vbaStrMove
  loc_0040CB7E: 50                    push eax
  loc_0040CB7F: 6810544000            push 00405410h ; " !!!!"
  loc_0040CB84: FFD7                  call edi
  loc_0040CB86: 898550FFFFFF          mov var_B0, eax
  loc_0040CB8C: C78548FFFFFF08000000  mov var_B8, 00000008h
  loc_0040CB96: 8D9518FFFFFF          lea edx, var_E8
  loc_0040CB9C: 52                    push edx
  loc_0040CB9D: 8D8528FFFFFF          lea eax, var_D8
  loc_0040CBA3: 50                    push eax
  loc_0040CBA4: 8D8D38FFFFFF          lea ecx, var_C8
  loc_0040CBAA: 51                    push ecx
  loc_0040CBAB: 6A40                  push 00000040h
  loc_0040CBAD: 8D9548FFFFFF          lea edx, var_B8
  loc_0040CBB3: 52                    push edx
  loc_0040CBB4: FF1580104000          call [00401080h] ; rtcMsgBox
  loc_0040CBBA: 8D8D7CFFFFFF          lea ecx, var_84
  loc_0040CBC0: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040CBC6: 8D8518FFFFFF          lea eax, var_E8
  loc_0040CBCC: 50                    push eax
  loc_0040CBCD: 8D8D28FFFFFF          lea ecx, var_D8
  loc_0040CBD3: 51                    push ecx
  loc_0040CBD4: 8D9538FFFFFF          lea edx, var_C8
  loc_0040CBDA: 52                    push edx
  loc_0040CBDB: 8D8548FFFFFF          lea eax, var_B8
  loc_0040CBE1: 50                    push eax
  loc_0040CBE2: 6A04                  push 00000004h
  loc_0040CBE4: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_0040CBEA: 83C414                add esp, 00000014h
  loc_0040CBED: E980010000            jmp 0040CD72h
  loc_0040CBF2: B904000280            mov ecx, 80020004h
  loc_0040CBF7: 898D20FFFFFF          mov var_E0, ecx
  loc_0040CBFD: B80A000000            mov eax, 0000000Ah
  loc_0040CC02: 898518FFFFFF          mov var_E8, eax
  loc_0040CC08: 898D30FFFFFF          mov var_D0, ecx
  loc_0040CC0E: 898528FFFFFF          mov var_D8, eax
  loc_0040CC14: 898D40FFFFFF          mov var_C0, ecx
  loc_0040CC1A: 898538FFFFFF          mov var_C8, eax
  loc_0040CC20: 8B3D7C114000          mov edi, [0040117Ch] ; rtcErrObj
  loc_0040CC26: FFD7                  call edi
  loc_0040CC28: 50                    push eax
  loc_0040CC29: 8D8D5CFFFFFF          lea ecx, var_A4
  loc_0040CC2F: 51                    push ecx
  loc_0040CC30: 8B1D7C104000          mov ebx, [0040107Ch] ; __vbaObjSet
  loc_0040CC36: FFD3                  call ebx
  loc_0040CC38: 8BF0                  mov esi, eax
  loc_0040CC3A: 8B16                  mov edx, [esi]
  loc_0040CC3C: 8D85E4FEFFFF          lea eax, var_11C
  loc_0040CC42: 50                    push eax
  loc_0040CC43: 56                    push esi
  loc_0040CC44: FF521C                call [edx+0000001Ch]
  loc_0040CC47: DBE2                  fnclex
  loc_0040CC49: 85C0                  test eax, eax
  loc_0040CC4B: 7D0F                  jge 0040CC5Ch
  loc_0040CC4D: 6A1C                  push 0000001Ch
  loc_0040CC4F: 68B8444000            push 004044B8h
  loc_0040CC54: 56                    push esi
  loc_0040CC55: 50                    push eax
  loc_0040CC56: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040CC5C: FFD7                  call edi
  loc_0040CC5E: 50                    push eax
  loc_0040CC5F: 8D8D58FFFFFF          lea ecx, var_A8
  loc_0040CC65: 51                    push ecx
  loc_0040CC66: FFD3                  call ebx
  loc_0040CC68: 8BF0                  mov esi, eax
  loc_0040CC6A: 8B16                  mov edx, [esi]
  loc_0040CC6C: 8D8574FFFFFF          lea eax, var_8C
  loc_0040CC72: 50                    push eax
  loc_0040CC73: 56                    push esi
  loc_0040CC74: FF522C                call [edx+0000002Ch]
  loc_0040CC77: DBE2                  fnclex
  loc_0040CC79: 85C0                  test eax, eax
  loc_0040CC7B: 7D0F                  jge 0040CC8Ch
  loc_0040CC7D: 6A2C                  push 0000002Ch
  loc_0040CC7F: 68B8444000            push 004044B8h
  loc_0040CC84: 56                    push esi
  loc_0040CC85: 50                    push eax
  loc_0040CC86: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040CC8C: 6820544000            push 00405420h ; "Error "
  loc_0040CC91: 8B8DE4FEFFFF          mov ecx, var_11C
  loc_0040CC97: 51                    push ecx
  loc_0040CC98: FF1514104000          call [00401014h] ; __vbaStrI4
  loc_0040CC9E: 8BD0                  mov edx, eax
  loc_0040CCA0: 8D8D7CFFFFFF          lea ecx, var_84
  loc_0040CCA6: 8B35AC114000          mov esi, [004011ACh] ; __vbaStrMove
  loc_0040CCAC: FFD6                  call __vbaStrMove
  loc_0040CCAE: 50                    push eax
  loc_0040CCAF: 8B3D4C104000          mov edi, [0040104Ch] ; __vbaStrCat
  loc_0040CCB5: FFD7                  call edi
  loc_0040CCB7: 8BD0                  mov edx, eax
  loc_0040CCB9: 8D8D78FFFFFF          lea ecx, var_88
  loc_0040CCBF: FFD6                  call __vbaStrMove
  loc_0040CCC1: 50                    push eax
  loc_0040CCC2: 6834544000            push 00405434h ; ": "
  loc_0040CCC7: FFD7                  call edi
  loc_0040CCC9: 8BD0                  mov edx, eax
  loc_0040CCCB: 8D8D70FFFFFF          lea ecx, var_90
  loc_0040CCD1: FFD6                  call __vbaStrMove
  loc_0040CCD3: 50                    push eax
  loc_0040CCD4: 8B9574FFFFFF          mov edx, var_8C
  loc_0040CCDA: 52                    push edx
  loc_0040CCDB: FFD7                  call edi
  loc_0040CCDD: 898550FFFFFF          mov var_B0, eax
  loc_0040CCE3: C78548FFFFFF08000000  mov var_B8, 00000008h
  loc_0040CCED: 8D8518FFFFFF          lea eax, var_E8
  loc_0040CCF3: 50                    push eax
  loc_0040CCF4: 8D8D28FFFFFF          lea ecx, var_D8
  loc_0040CCFA: 51                    push ecx
  loc_0040CCFB: 8D9538FFFFFF          lea edx, var_C8
  loc_0040CD01: 52                    push edx
  loc_0040CD02: 6A00                  push 00000000h
  loc_0040CD04: 8D8548FFFFFF          lea eax, var_B8
  loc_0040CD0A: 50                    push eax
  loc_0040CD0B: FF1580104000          call [00401080h] ; rtcMsgBox
  loc_0040CD11: 8D8D74FFFFFF          lea ecx, var_8C
  loc_0040CD17: 51                    push ecx
  loc_0040CD18: 8D9570FFFFFF          lea edx, var_90
  loc_0040CD1E: 52                    push edx
  loc_0040CD1F: 8D8578FFFFFF          lea eax, var_88
  loc_0040CD25: 50                    push eax
  loc_0040CD26: 8D8D7CFFFFFF          lea ecx, var_84
  loc_0040CD2C: 51                    push ecx
  loc_0040CD2D: 6A04                  push 00000004h
  loc_0040CD2F: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_0040CD35: 8D9558FFFFFF          lea edx, var_A8
  loc_0040CD3B: 52                    push edx
  loc_0040CD3C: 8D855CFFFFFF          lea eax, var_A4
  loc_0040CD42: 50                    push eax
  loc_0040CD43: 6A02                  push 00000002h
  loc_0040CD45: FF1534104000          call [00401034h] ; __vbaFreeObjList
  loc_0040CD4B: 8D8D18FFFFFF          lea ecx, var_E8
  loc_0040CD51: 51                    push ecx
  loc_0040CD52: 8D9528FFFFFF          lea edx, var_D8
  loc_0040CD58: 52                    push edx
  loc_0040CD59: 8D8538FFFFFF          lea eax, var_C8
  loc_0040CD5F: 50                    push eax
  loc_0040CD60: 8D8D48FFFFFF          lea ecx, var_B8
  loc_0040CD66: 51                    push ecx
  loc_0040CD67: 6A04                  push 00000004h
  loc_0040CD69: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_0040CD6F: 83C434                add esp, 00000034h
  loc_0040CD72: FF1574104000          call [00401074h] ; __vbaExitProc
  loc_0040CD78: 6853CE4000            push 0040CE53h ; "䖋謈倈凿謈䶋擤ඉ"
  loc_0040CD7D: EB7E                  jmp 0040CDFDh
  loc_0040CD7F: 8D9560FFFFFF          lea edx, var_A0
  loc_0040CD85: 52                    push edx
  loc_0040CD86: 8D8564FFFFFF          lea eax, var_9C
  loc_0040CD8C: 50                    push eax
  loc_0040CD8D: 8D8D68FFFFFF          lea ecx, var_98
  loc_0040CD93: 51                    push ecx
  loc_0040CD94: 8D956CFFFFFF          lea edx, var_94
  loc_0040CD9A: 52                    push edx
  loc_0040CD9B: 8D8570FFFFFF          lea eax, var_90
  loc_0040CDA1: 50                    push eax
  loc_0040CDA2: 8D8D74FFFFFF          lea ecx, var_8C
  loc_0040CDA8: 51                    push ecx
  loc_0040CDA9: 8D9578FFFFFF          lea edx, var_88
  loc_0040CDAF: 52                    push edx
  loc_0040CDB0: 8D857CFFFFFF          lea eax, var_84
  loc_0040CDB6: 50                    push eax
  loc_0040CDB7: 6A08                  push 00000008h
  loc_0040CDB9: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_0040CDBF: 8D8D58FFFFFF          lea ecx, var_A8
  loc_0040CDC5: 51                    push ecx
  loc_0040CDC6: 8D955CFFFFFF          lea edx, var_A4
  loc_0040CDCC: 52                    push edx
  loc_0040CDCD: 6A02                  push 00000002h
  loc_0040CDCF: FF1534104000          call [00401034h] ; __vbaFreeObjList
  loc_0040CDD5: 8D8518FFFFFF          lea eax, var_E8
  loc_0040CDDB: 50                    push eax
  loc_0040CDDC: 8D8D28FFFFFF          lea ecx, var_D8
  loc_0040CDE2: 51                    push ecx
  loc_0040CDE3: 8D9538FFFFFF          lea edx, var_C8
  loc_0040CDE9: 52                    push edx
  loc_0040CDEA: 8D8548FFFFFF          lea eax, var_B8
  loc_0040CDF0: 50                    push eax
  loc_0040CDF1: 6A04                  push 00000004h
  loc_0040CDF3: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_0040CDF9: 83C444                add esp, 00000044h
  loc_0040CDFC: C3                    ret
  loc_0040CDFD: 8D8DA8FEFFFF          lea ecx, var_158
  loc_0040CE03: 51                    push ecx
  loc_0040CE04: 68344C4000            push 00404C34h ; UDT_1_00404C34
  loc_0040CE09: FF15A0114000          call [004011A0h] ; __vbaRecDestructAnsi
  loc_0040CE0F: 8D55C4                lea edx, var_3C
  loc_0040CE12: 8995E4FEFFFF          mov var_11C, edx
  loc_0040CE18: 8D85E4FEFFFF          lea eax, var_11C
  loc_0040CE1E: 50                    push eax
  loc_0040CE1F: 687C484000            push 0040487Ch ; UDT_3_0040487C
  loc_0040CE24: 8B3568104000          mov esi, [00401068h] ; __vbaAryDestruct
  loc_0040CE2A: FFD6                  call __vbaAryDestruct
  loc_0040CE2C: 8D4D9C                lea ecx, var_64
  loc_0040CE2F: 51                    push ecx
  loc_0040CE30: 68344C4000            push 00404C34h ; UDT_1_00404C34
  loc_0040CE35: FF1550104000          call [00401050h] ; __vbaRecDestruct
  loc_0040CE3B: 8D5584                lea edx, var_7C
  loc_0040CE3E: 8995E0FEFFFF          mov var_120, edx
  loc_0040CE44: 8D85E0FEFFFF          lea eax, var_120
  loc_0040CE4A: 50                    push eax
  loc_0040CE4B: 6830494000            push 00404930h ; UDT_2_00404930
  loc_0040CE50: FFD6                  call __vbaAryDestruct
  loc_0040CE52: C3                    ret
  loc_0040CE53: 8B4508                mov eax, arg_8
  loc_0040CE56: 8B08                  mov ecx, [eax]
  loc_0040CE58: 50                    push eax
  loc_0040CE59: FF5108                call [ecx+00000008h]
  loc_0040CE5C: 8B45F4                mov eax, var_C
  loc_0040CE5F: 8B4DE4                mov ecx, var_1C
  loc_0040CE62: 64890D00000000        mov fs:[00000000h], ecx
  loc_0040CE69: 5F                    pop edi
  loc_0040CE6A: 5E                    pop esi
  loc_0040CE6B: 5B                    pop ebx
  loc_0040CE6C: 8BE5                  mov esp, ebp
  loc_0040CE6E: 5D                    pop ebp
  loc_0040CE6F: C20400                retn 0004h
End Sub

Private Sub Form_Load() '40D5C0
  loc_0040D5C0: 55                    push ebp
  loc_0040D5C1: 8BEC                  mov ebp, esp
  loc_0040D5C3: 83EC0C                sub esp, 0000000Ch
  loc_0040D5C6: 68B61A4000            push 00401AB6h ; __vbaExceptHandler
  loc_0040D5CB: 64A100000000          mov eax, fs:[00000000h]
  loc_0040D5D1: 50                    push eax
  loc_0040D5D2: 64892500000000        mov fs:[00000000h], esp
  loc_0040D5D9: 83EC28                sub esp, 00000028h
  loc_0040D5DC: 53                    push ebx
  loc_0040D5DD: 56                    push esi
  loc_0040D5DE: 57                    push edi
  loc_0040D5DF: 8965F4                mov var_C, esp
  loc_0040D5E2: C745F8A01A4000        mov var_8, 00401AA0h
  loc_0040D5E9: 8B7508                mov esi, arg_8
  loc_0040D5EC: 8BC6                  mov eax, esi
  loc_0040D5EE: 83E001                and eax, 00000001h
  loc_0040D5F1: 8945FC                mov var_4, eax
  loc_0040D5F4: 83E6FE                and esi, FFFFFFFEh
  loc_0040D5F7: 56                    push esi
  loc_0040D5F8: 897508                mov arg_8, esi
  loc_0040D5FB: 8B0E                  mov ecx, [esi]
  loc_0040D5FD: FF5104                call [ecx+00000004h]
  loc_0040D600: 8B3D90114000          mov edi, [00401190h] ; __vbaStrToAnsi
  loc_0040D606: 8D55DC                lea edx, var_24
  loc_0040D609: 33C0                  xor eax, eax
  loc_0040D60B: 6830554000            push 00405530h ; "WIN.INI"
  loc_0040D610: 52                    push edx
  loc_0040D611: 8945E4                mov var_1C, eax
  loc_0040D614: 8945E0                mov var_20, eax
  loc_0040D617: 8945DC                mov var_24, eax
  loc_0040D61A: 8945D8                mov var_28, eax
  loc_0040D61D: FFD7                  call edi
  loc_0040D61F: 50                    push eax
  loc_0040D620: 6868534000            push 00405368h ; "-1"
  loc_0040D625: FF1568114000          call [00401168h] ; __vbaI4Str
  loc_0040D62B: 50                    push eax
  loc_0040D62C: 8D45E0                lea eax, var_20
  loc_0040D62F: 6800534000            push 00405300h ; "MAPI"
  loc_0040D634: 50                    push eax
  loc_0040D635: FFD7                  call edi
  loc_0040D637: 50                    push eax
  loc_0040D638: 8D4DE4                lea ecx, var_1C
  loc_0040D63B: 6858534000            push 00405358h ; "MAIL"
  loc_0040D640: 51                    push ecx
  loc_0040D641: FFD7                  call edi
  loc_0040D643: 50                    push eax
  loc_0040D644: E8EF77FFFF            call 00404E38h ; GetPrivateProfileInt(%x1e, %x2e, %x3e, %x4e)
  loc_0040D649: 8BD8                  mov ebx, eax
  loc_0040D64B: FF1554104000          call [00401054h] ; __vbaSetSystemError
  loc_0040D651: 8D55DC                lea edx, var_24
  loc_0040D654: 8D45E0                lea eax, var_20
  loc_0040D657: 52                    push edx
  loc_0040D658: 8D4DE4                lea ecx, var_1C
  loc_0040D65B: 50                    push eax
  loc_0040D65C: 51                    push ecx
  loc_0040D65D: 6A03                  push 00000003h
  loc_0040D65F: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_0040D665: 8B16                  mov edx, [esi]
  loc_0040D667: 83C410                add esp, 00000010h
  loc_0040D66A: 56                    push esi
  loc_0040D66B: FF9204030000          call [edx+00000304h]
  loc_0040D671: 50                    push eax
  loc_0040D672: 8D45D8                lea eax, var_28
  loc_0040D675: 50                    push eax
  loc_0040D676: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_0040D67C: 33D2                  xor edx, edx
  loc_0040D67E: 83FB01                cmp ebx, 00000001h
  loc_0040D681: 0F94C2                setz dl
  loc_0040D684: 8BF8                  mov edi, eax
  loc_0040D686: F7DA                  neg edx
  loc_0040D688: 8B0F                  mov ecx, [edi]
  loc_0040D68A: 52                    push edx
  loc_0040D68B: 57                    push edi
  loc_0040D68C: FF918C000000          call [ecx+0000008Ch]
  loc_0040D692: 85C0                  test eax, eax
  loc_0040D694: DBE2                  fnclex
  loc_0040D696: 7D12                  jge 0040D6AAh
  loc_0040D698: 688C000000            push 0000008Ch
  loc_0040D69D: 6840554000            push 00405540h ; "仱㎭暙ᇏಷꨀ怀鏓R"
  loc_0040D6A2: 57                    push edi
  loc_0040D6A3: 50                    push eax
  loc_0040D6A4: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040D6AA: 8D4DD8                lea ecx, var_28
  loc_0040D6AD: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_0040D6B3: 8B4638                mov eax, [esi+00000038h]
  loc_0040D6B6: 50                    push eax
  loc_0040D6B7: 68B8464000            push 004046B8h
  loc_0040D6BC: FF15C8104000          call [004010C8h] ; __vbaStrCmp
  loc_0040D6C2: 85C0                  test eax, eax
  loc_0040D6C4: 0F8583000000          jnz 0040D74Dh
  loc_0040D6CA: 8B0E                  mov ecx, [esi]
  loc_0040D6CC: 56                    push esi
  loc_0040D6CD: FF9104030000          call [ecx+00000304h]
  loc_0040D6D3: 8B1D7C104000          mov ebx, [0040107Ch] ; __vbaObjSet
  loc_0040D6D9: 8D55D8                lea edx, var_28
  loc_0040D6DC: 50                    push eax
  loc_0040D6DD: 52                    push edx
  loc_0040D6DE: FFD3                  call ebx
  loc_0040D6E0: 8BF8                  mov edi, eax
  loc_0040D6E2: 6A00                  push 00000000h
  loc_0040D6E4: 57                    push edi
  loc_0040D6E5: 8B07                  mov eax, [edi]
  loc_0040D6E7: FF908C000000          call [eax+0000008Ch]
  loc_0040D6ED: 85C0                  test eax, eax
  loc_0040D6EF: DBE2                  fnclex
  loc_0040D6F1: 7D12                  jge 0040D705h
  loc_0040D6F3: 688C000000            push 0000008Ch
  loc_0040D6F8: 6840554000            push 00405540h ; "仱㎭暙ᇏಷꨀ怀鏓R"
  loc_0040D6FD: 57                    push edi
  loc_0040D6FE: 50                    push eax
  loc_0040D6FF: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040D705: 8B3DC8114000          mov edi, [004011C8h] ; __vbaFreeObj
  loc_0040D70B: 8D4DD8                lea ecx, var_28
  loc_0040D70E: FFD7                  call edi
  loc_0040D710: 8B0E                  mov ecx, [esi]
  loc_0040D712: 56                    push esi
  loc_0040D713: FF9104030000          call [ecx+00000304h]
  loc_0040D719: 8D55D8                lea edx, var_28
  loc_0040D71C: 50                    push eax
  loc_0040D71D: 52                    push edx
  loc_0040D71E: FFD3                  call ebx
  loc_0040D720: 8BF0                  mov esi, eax
  loc_0040D722: 6854554000            push 00405554h ; "Não existe endereço de e-mail para envio!"
  loc_0040D727: 56                    push esi
  loc_0040D728: 8B06                  mov eax, [esi]
  loc_0040D72A: FF9074010000          call [eax+00000174h]
  loc_0040D730: 85C0                  test eax, eax
  loc_0040D732: DBE2                  fnclex
  loc_0040D734: 7D12                  jge 0040D748h
  loc_0040D736: 6874010000            push 00000174h
  loc_0040D73B: 6840554000            push 00405540h ; "仱㎭暙ᇏಷꨀ怀鏓R"
  loc_0040D740: 56                    push esi
  loc_0040D741: 50                    push eax
  loc_0040D742: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040D748: 8D4DD8                lea ecx, var_28
  loc_0040D74B: FFD7                  call edi
  loc_0040D74D: C745FC00000000        mov var_4, 00000000h
  loc_0040D754: 687DD74000            push 0040D77Dh ; "䖋倈ࢋ凿謈ﱅ䶋忬摞ඉ"
  loc_0040D759: EB21                  jmp 0040D77Ch
  loc_0040D75B: 8D4DDC                lea ecx, var_24
  loc_0040D75E: 8D55E0                lea edx, var_20
  loc_0040D761: 51                    push ecx
  loc_0040D762: 8D45E4                lea eax, var_1C
  loc_0040D765: 52                    push edx
  loc_0040D766: 50                    push eax
  loc_0040D767: 6A03                  push 00000003h
  loc_0040D769: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_0040D76F: 83C410                add esp, 00000010h
  loc_0040D772: 8D4DD8                lea ecx, var_28
  loc_0040D775: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_0040D77B: C3                    ret
  loc_0040D77C: C3                    ret
  loc_0040D77D: 8B4508                mov eax, arg_8
  loc_0040D780: 50                    push eax
  loc_0040D781: 8B08                  mov ecx, [eax]
  loc_0040D783: FF5108                call [ecx+00000008h]
  loc_0040D786: 8B45FC                mov eax, var_4
  loc_0040D789: 8B4DEC                mov ecx, var_14
  loc_0040D78C: 5F                    pop edi
  loc_0040D78D: 5E                    pop esi
  loc_0040D78E: 64890D00000000        mov fs:[00000000h], ecx
  loc_0040D795: 5B                    pop ebx
  loc_0040D796: 8BE5                  mov esp, ebp
  loc_0040D798: 5D                    pop ebp
  loc_0040D799: C20400                retn 0004h
End Sub

Private Sub cmdImprimir_Click() '40D530
  loc_0040D530: 55                    push ebp
  loc_0040D531: 8BEC                  mov ebp, esp
  loc_0040D533: 83EC0C                sub esp, 0000000Ch
  loc_0040D536: 68B61A4000            push 00401AB6h ; __vbaExceptHandler
  loc_0040D53B: 64A100000000          mov eax, fs:[00000000h]
  loc_0040D541: 50                    push eax
  loc_0040D542: 64892500000000        mov fs:[00000000h], esp
  loc_0040D549: 83EC0C                sub esp, 0000000Ch
  loc_0040D54C: 53                    push ebx
  loc_0040D54D: 56                    push esi
  loc_0040D54E: 57                    push edi
  loc_0040D54F: 8965F4                mov var_C, esp
  loc_0040D552: C745F8981A4000        mov var_8, 00401A98h
  loc_0040D559: 8B7508                mov esi, arg_8
  loc_0040D55C: 8BC6                  mov eax, esi
  loc_0040D55E: 83E001                and eax, 00000001h
  loc_0040D561: 8945FC                mov var_4, eax
  loc_0040D564: 83E6FE                and esi, FFFFFFFEh
  loc_0040D567: 56                    push esi
  loc_0040D568: 897508                mov arg_8, esi
  loc_0040D56B: 8B0E                  mov ecx, [esi]
  loc_0040D56D: FF5104                call [ecx+00000004h]
  loc_0040D570: 8B16                  mov edx, [esi]
  loc_0040D572: 56                    push esi
  loc_0040D573: FF92B8020000          call [edx+000002B8h]
  loc_0040D579: 85C0                  test eax, eax
  loc_0040D57B: DBE2                  fnclex
  loc_0040D57D: 7D12                  jge 0040D591h
  loc_0040D57F: 68B8020000            push 000002B8h
  loc_0040D584: 68604D4000            push 00404D60h ; "䃯ヹ᝺䠤袩敨鷲ຓ봫屮鿴丆캻誛輫져땩�﫳侒㶏ꩅㆬ⦝וּ�䳠躑赓ꫦ仳㎭暙ᇏಷꨀ怀鏓浣䅤慣o扬䥬普o侒㎭暙ᇏಷꨀ怀鏓浉䵧瑥a硔䍴湯䕤牲o浣䕤慭汩"
  loc_0040D589: 56                    push esi
  loc_0040D58A: 50                    push eax
  loc_0040D58B: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040D591: C745FC00000000        mov var_4, 00000000h
  loc_0040D598: 8B4508                mov eax, arg_8
  loc_0040D59B: 50                    push eax
  loc_0040D59C: 8B08                  mov ecx, [eax]
  loc_0040D59E: FF5108                call [ecx+00000008h]
  loc_0040D5A1: 8B45FC                mov eax, var_4
  loc_0040D5A4: 8B4DEC                mov ecx, var_14
  loc_0040D5A7: 5F                    pop edi
  loc_0040D5A8: 5E                    pop esi
  loc_0040D5A9: 64890D00000000        mov fs:[00000000h], ecx
  loc_0040D5B0: 5B                    pop ebx
  loc_0040D5B1: 8BE5                  mov esp, ebp
  loc_0040D5B3: 5D                    pop ebp
  loc_0040D5B4: C20400                retn 0004h
End Sub

Public Sub SetProgrammerData(data) '40D330
  loc_0040D330: 55                    push ebp
  loc_0040D331: 8BEC                  mov ebp, esp
  loc_0040D333: 83EC0C                sub esp, 0000000Ch
  loc_0040D336: 68B61A4000            push 00401AB6h ; __vbaExceptHandler
  loc_0040D33B: 64A100000000          mov eax, fs:[00000000h]
  loc_0040D341: 50                    push eax
  loc_0040D342: 64892500000000        mov fs:[00000000h], esp
  loc_0040D349: 83EC3C                sub esp, 0000003Ch
  loc_0040D34C: 53                    push ebx
  loc_0040D34D: 56                    push esi
  loc_0040D34E: 57                    push edi
  loc_0040D34F: 8965F4                mov var_C, esp
  loc_0040D352: C745F8781A4000        mov var_8, 00401A78h
  loc_0040D359: 33FF                  xor edi, edi
  loc_0040D35B: 897DFC                mov var_4, edi
  loc_0040D35E: 8B7508                mov esi, arg_8
  loc_0040D361: 56                    push esi
  loc_0040D362: 8B06                  mov eax, [esi]
  loc_0040D364: FF5004                call [eax+00000004h]
  loc_0040D367: 83EC10                sub esp, 00000010h
  loc_0040D36A: B902000000            mov ecx, 00000002h
  loc_0040D36F: 8BD4                  mov edx, esp
  loc_0040D371: 897DE8                mov var_18, edi
  loc_0040D374: 897DD8                mov var_28, edi
  loc_0040D377: 8B7DCC                mov edi, var_34
  loc_0040D37A: 890A                  mov [edx], ecx
  loc_0040D37C: 8B5DD4                mov ebx, var_2C
  loc_0040D37F: 33C0                  xor eax, eax
  loc_0040D381: 6A01                  push 00000001h
  loc_0040D383: 897A04                mov [edx+00000004h], edi
  loc_0040D386: 8D4DD8                lea ecx, var_28
  loc_0040D389: 894208                mov [edx+00000008h], eax
  loc_0040D38C: 8B450C                mov eax, arg_C
  loc_0040D38F: 50                    push eax
  loc_0040D390: 51                    push ecx
  loc_0040D391: 895A0C                mov [edx+0000000Ch], ebx
  loc_0040D394: FF1590104000          call [00401090h] ; __vbaVarIndexLoad
  loc_0040D39A: 83C41C                add esp, 0000001Ch
  loc_0040D39D: 50                    push eax
  loc_0040D39E: FF1524104000          call [00401024h] ; __vbaStrVarMove
  loc_0040D3A4: 8BD0                  mov edx, eax
  loc_0040D3A6: 8D4DE8                lea ecx, var_18
  loc_0040D3A9: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040D3AF: 8BD0                  mov edx, eax
  loc_0040D3B1: 8D4E34                lea ecx, [esi+00000034h]
  loc_0040D3B4: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040D3BA: 8D4DE8                lea ecx, var_18
  loc_0040D3BD: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040D3C3: 8D4DD8                lea ecx, var_28
  loc_0040D3C6: FF1520104000          call [00401020h] ; __vbaFreeVar
  loc_0040D3CC: 83EC10                sub esp, 00000010h
  loc_0040D3CF: B902000000            mov ecx, 00000002h
  loc_0040D3D4: 8BD4                  mov edx, esp
  loc_0040D3D6: B801000000            mov eax, 00000001h
  loc_0040D3DB: 50                    push eax
  loc_0040D3DC: 890A                  mov [edx], ecx
  loc_0040D3DE: 8D4DD8                lea ecx, var_28
  loc_0040D3E1: 897A04                mov [edx+00000004h], edi
  loc_0040D3E4: 894208                mov [edx+00000008h], eax
  loc_0040D3E7: 8B450C                mov eax, arg_C
  loc_0040D3EA: 50                    push eax
  loc_0040D3EB: 51                    push ecx
  loc_0040D3EC: 895A0C                mov [edx+0000000Ch], ebx
  loc_0040D3EF: FF1590104000          call [00401090h] ; __vbaVarIndexLoad
  loc_0040D3F5: 83C41C                add esp, 0000001Ch
  loc_0040D3F8: 50                    push eax
  loc_0040D3F9: FF1524104000          call [00401024h] ; __vbaStrVarMove
  loc_0040D3FF: 8BD0                  mov edx, eax
  loc_0040D401: 8D4DE8                lea ecx, var_18
  loc_0040D404: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040D40A: 8BD0                  mov edx, eax
  loc_0040D40C: 8D4E38                lea ecx, [esi+00000038h]
  loc_0040D40F: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040D415: 8D4DE8                lea ecx, var_18
  loc_0040D418: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040D41E: 8D4DD8                lea ecx, var_28
  loc_0040D421: FF1520104000          call [00401020h] ; __vbaFreeVar
  loc_0040D427: 6842D44000            push 0040D442h ; "䖋倈ႋ勿謈ﱅ䶋忬摞ඉ"
  loc_0040D42C: EB13                  jmp 0040D441h
  loc_0040D42E: 8D4DE8                lea ecx, var_18
  loc_0040D431: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040D437: 8D4DD8                lea ecx, var_28
  loc_0040D43A: FF1520104000          call [00401020h] ; __vbaFreeVar
  loc_0040D440: C3                    ret
  loc_0040D441: C3                    ret
  loc_0040D442: 8B4508                mov eax, arg_8
  loc_0040D445: 50                    push eax
  loc_0040D446: 8B10                  mov edx, [eax]
  loc_0040D448: FF5208                call [edx+00000008h]
  loc_0040D44B: 8B45FC                mov eax, var_4
  loc_0040D44E: 8B4DEC                mov ecx, var_14
  loc_0040D451: 5F                    pop edi
  loc_0040D452: 5E                    pop esi
  loc_0040D453: 64890D00000000        mov fs:[00000000h], ecx
  loc_0040D45A: 5B                    pop ebx
  loc_0040D45B: 8BE5                  mov esp, ebp
  loc_0040D45D: 5D                    pop ebp
  loc_0040D45E: C20800                retn 0008h
End Sub

Public Property Let ErrDetails(s) '40D470
  loc_0040D470: 55                    push ebp
  loc_0040D471: 8BEC                  mov ebp, esp
  loc_0040D473: 83EC0C                sub esp, 0000000Ch
  loc_0040D476: 68B61A4000            push 00401AB6h ; __vbaExceptHandler
  loc_0040D47B: 64A100000000          mov eax, fs:[00000000h]
  loc_0040D481: 50                    push eax
  loc_0040D482: 64892500000000        mov fs:[00000000h], esp
  loc_0040D489: 83EC14                sub esp, 00000014h
  loc_0040D48C: 53                    push ebx
  loc_0040D48D: 56                    push esi
  loc_0040D48E: 57                    push edi
  loc_0040D48F: 8965F4                mov var_C, esp
  loc_0040D492: C745F8881A4000        mov var_8, 00401A88h
  loc_0040D499: 33FF                  xor edi, edi
  loc_0040D49B: 897DFC                mov var_4, edi
  loc_0040D49E: 8B7508                mov esi, arg_8
  loc_0040D4A1: 56                    push esi
  loc_0040D4A2: 8B06                  mov eax, [esi]
  loc_0040D4A4: FF5004                call [eax+00000004h]
  loc_0040D4A7: 8B0E                  mov ecx, [esi]
  loc_0040D4A9: 56                    push esi
  loc_0040D4AA: 897DE8                mov var_18, edi
  loc_0040D4AD: FF9114030000          call [ecx+00000314h]
  loc_0040D4B3: 8D55E8                lea edx, var_18
  loc_0040D4B6: 50                    push eax
  loc_0040D4B7: 52                    push edx
  loc_0040D4B8: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_0040D4BE: 8B4D0C                mov ecx, arg_C
  loc_0040D4C1: 8BF0                  mov esi, eax
  loc_0040D4C3: 8B11                  mov edx, [ecx]
  loc_0040D4C5: 8B06                  mov eax, [esi]
  loc_0040D4C7: 52                    push edx
  loc_0040D4C8: 56                    push esi
  loc_0040D4C9: FF90A4000000          call [eax+000000A4h]
  loc_0040D4CF: 3BC7                  cmp eax, edi
  loc_0040D4D1: DBE2                  fnclex
  loc_0040D4D3: 7D12                  jge 0040D4E7h
  loc_0040D4D5: 68A4000000            push 000000A4h
  loc_0040D4DA: 6840414000            push 00404140h
  loc_0040D4DF: 56                    push esi
  loc_0040D4E0: 50                    push eax
  loc_0040D4E1: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040D4E7: 8D4DE8                lea ecx, var_18
  loc_0040D4EA: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_0040D4F0: 6802D54000            push 0040D502h ; "䖋倈ࢋ凿謈ﱅ䶋忬摞ඉ"
  loc_0040D4F5: EB0A                  jmp 0040D501h
  loc_0040D4F7: 8D4DE8                lea ecx, var_18
  loc_0040D4FA: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_0040D500: C3                    ret
  loc_0040D501: C3                    ret
  loc_0040D502: 8B4508                mov eax, arg_8
  loc_0040D505: 50                    push eax
  loc_0040D506: 8B08                  mov ecx, [eax]
  loc_0040D508: FF5108                call [ecx+00000008h]
  loc_0040D50B: 8B45FC                mov eax, var_4
  loc_0040D50E: 8B4DEC                mov ecx, var_14
  loc_0040D511: 5F                    pop edi
  loc_0040D512: 5E                    pop esi
  loc_0040D513: 64890D00000000        mov fs:[00000000h], ecx
  loc_0040D51A: 5B                    pop ebx
  loc_0040D51B: 8BE5                  mov esp, ebp
  loc_0040D51D: 5D                    pop ebp
  loc_0040D51E: C20800                retn 0008h
End Sub

Private Sub Proc_2_6_40CE80() '40CE80
  loc_0040CE80: 55                    push ebp
  loc_0040CE81: 8BEC                  mov ebp, esp
  loc_0040CE83: 83EC08                sub esp, 00000008h
  loc_0040CE86: 68B61A4000            push 00401AB6h ; __vbaExceptHandler
  loc_0040CE8B: 64A100000000          mov eax, fs:[00000000h]
  loc_0040CE91: 50                    push eax
  loc_0040CE92: 64892500000000        mov fs:[00000000h], esp
  loc_0040CE99: 83EC5C                sub esp, 0000005Ch
  loc_0040CE9C: 53                    push ebx
  loc_0040CE9D: 56                    push esi
  loc_0040CE9E: 57                    push edi
  loc_0040CE9F: 8965F8                mov var_8, esp
  loc_0040CEA2: C745FC581A4000        mov var_4, 00401A58h
  loc_0040CEA9: 33FF                  xor edi, edi
  loc_0040CEAB: 8D55A8                lea edx, var_58
  loc_0040CEAE: 8D4DC8                lea ecx, var_38
  loc_0040CEB1: 897DEC                mov var_14, edi
  loc_0040CEB4: 897DE8                mov var_18, edi
  loc_0040CEB7: 897DE0                mov var_20, edi
  loc_0040CEBA: 897DDC                mov var_24, edi
  loc_0040CEBD: 897DD8                mov var_28, edi
  loc_0040CEC0: 897DC8                mov var_38, edi
  loc_0040CEC3: 897DB8                mov var_48, edi
  loc_0040CEC6: C745B05C544000        mov var_50, 0040545Ch ; "-"
  loc_0040CECD: C745A808000000        mov var_58, 00000008h
  loc_0040CED4: FF1594114000          call [00401194h] ; __vbaVarDup
  loc_0040CEDA: 8D45C8                lea eax, var_38
  loc_0040CEDD: 8D4DB8                lea ecx, var_48
  loc_0040CEE0: 50                    push eax
  loc_0040CEE1: 6A4E                  push 0000004Eh
  loc_0040CEE3: 51                    push ecx
  loc_0040CEE4: FF151C114000          call [0040111Ch] ; rtcStringVar
  loc_0040CEEA: 8D55B8                lea edx, var_48
  loc_0040CEED: 52                    push edx
  loc_0040CEEE: FF1524104000          call [00401024h] ; __vbaStrVarMove
  loc_0040CEF4: 8B1DAC114000          mov ebx, [004011ACh] ; __vbaStrMove
  loc_0040CEFA: 8BD0                  mov edx, eax
  loc_0040CEFC: 8D4DEC                lea ecx, var_14
  loc_0040CEFF: FFD3                  call ebx
  loc_0040CF01: 8D45B8                lea eax, var_48
  loc_0040CF04: 8D4DC8                lea ecx, var_38
  loc_0040CF07: 50                    push eax
  loc_0040CF08: 51                    push ecx
  loc_0040CF09: 6A02                  push 00000002h
  loc_0040CF0B: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_0040CF11: 83C40C                add esp, 0000000Ch
  loc_0040CF14: 8D55C8                lea edx, var_38
  loc_0040CF17: C745D004000280        mov var_30, 80020004h
  loc_0040CF1E: C745C80A000000        mov var_38, 0000000Ah
  loc_0040CF25: 52                    push edx
  loc_0040CF26: FF1550114000          call [00401150h] ; rtcFreeFile
  loc_0040CF2C: 0FBFC0                movsx eax, ax
  loc_0040CF2F: 8D4DC8                lea ecx, var_38
  loc_0040CF32: 8945E4                mov var_1C, eax
  loc_0040CF35: FF1520104000          call [00401020h] ; __vbaFreeVar
  loc_0040CF3B: 393DCCE34000          cmp [0040E3CCh], edi
  loc_0040CF41: 7510                  jnz 0040CF53h
  loc_0040CF43: 68CCE34000            push 0040E3CCh
  loc_0040CF48: 6834454000            push 00404534h
  loc_0040CF4D: FF1554114000          call [00401154h] ; __vbaNew2
  loc_0040CF53: 8B35CCE34000          mov esi, [0040E3CCh]
  loc_0040CF59: 8D55D8                lea edx, var_28
  loc_0040CF5C: 52                    push edx
  loc_0040CF5D: 56                    push esi
  loc_0040CF5E: 8B0E                  mov ecx, [esi]
  loc_0040CF60: FF5114                call [ecx+00000014h]
  loc_0040CF63: 3BC7                  cmp eax, edi
  loc_0040CF65: DBE2                  fnclex
  loc_0040CF67: 7D0F                  jge 0040CF78h
  loc_0040CF69: 6A14                  push 00000014h
  loc_0040CF6B: 6824454000            push 00404524h
  loc_0040CF70: 56                    push esi
  loc_0040CF71: 50                    push eax
  loc_0040CF72: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040CF78: 8B45D8                mov eax, var_28
  loc_0040CF7B: 8D55E0                lea edx, var_20
  loc_0040CF7E: 52                    push edx
  loc_0040CF7F: 50                    push eax
  loc_0040CF80: 8B08                  mov ecx, [eax]
  loc_0040CF82: 8BF0                  mov esi, eax
  loc_0040CF84: FF5150                call [ecx+00000050h]
  loc_0040CF87: 3BC7                  cmp eax, edi
  loc_0040CF89: DBE2                  fnclex
  loc_0040CF8B: 7D0F                  jge 0040CF9Ch
  loc_0040CF8D: 6A50                  push 00000050h
  loc_0040CF8F: 6844454000            push 00404544h
  loc_0040CF94: 56                    push esi
  loc_0040CF95: 50                    push eax
  loc_0040CF96: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040CF9C: 8B45E0                mov eax, var_20
  loc_0040CF9F: 50                    push eax
  loc_0040CFA0: 6864544000            push 00405464h ; "\Erros.txt"
  loc_0040CFA5: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040CFAB: 8BD0                  mov edx, eax
  loc_0040CFAD: 8D4DE8                lea ecx, var_18
  loc_0040CFB0: FFD3                  call ebx
  loc_0040CFB2: 8D4DE0                lea ecx, var_20
  loc_0040CFB5: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040CFBB: 8D4DD8                lea ecx, var_28
  loc_0040CFBE: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_0040CFC4: 8B4DE8                mov ecx, var_18
  loc_0040CFC7: 8B3DD4104000          mov edi, [004010D4h] ; __vbaI2I4
  loc_0040CFCD: 51                    push ecx
  loc_0040CFCE: 8B4DE4                mov ecx, var_1C
  loc_0040CFD1: FFD7                  call edi
  loc_0040CFD3: 50                    push eax
  loc_0040CFD4: 6AFF                  push FFFFFFFFh
  loc_0040CFD6: 6A08                  push 00000008h
  loc_0040CFD8: FF154C114000          call [0040114Ch] ; __vbaFileOpen
  loc_0040CFDE: 8B5D08                mov ebx, arg_8
  loc_0040CFE1: 53                    push ebx
  loc_0040CFE2: 8B13                  mov edx, [ebx]
  loc_0040CFE4: FF9214030000          call [edx+00000314h]
  loc_0040CFEA: 50                    push eax
  loc_0040CFEB: 8D45D8                lea eax, var_28
  loc_0040CFEE: 50                    push eax
  loc_0040CFEF: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_0040CFF5: 8BF0                  mov esi, eax
  loc_0040CFF7: 8D55E0                lea edx, var_20
  loc_0040CFFA: 52                    push edx
  loc_0040CFFB: 56                    push esi
  loc_0040CFFC: 8B0E                  mov ecx, [esi]
  loc_0040CFFE: FF91A0000000          call [ecx+000000A0h]
  loc_0040D004: 85C0                  test eax, eax
  loc_0040D006: DBE2                  fnclex
  loc_0040D008: 7D12                  jge 0040D01Ch
  loc_0040D00A: 68A0000000            push 000000A0h
  loc_0040D00F: 6840414000            push 00404140h
  loc_0040D014: 56                    push esi
  loc_0040D015: 50                    push eax
  loc_0040D016: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040D01C: 8B45E0                mov eax, var_20
  loc_0040D01F: 8B4DE4                mov ecx, var_1C
  loc_0040D022: 50                    push eax
  loc_0040D023: FFD7                  call edi
  loc_0040D025: 8B3504114000          mov esi, [00401104h] ; __vbaPrintFile
  loc_0040D02B: 50                    push eax
  loc_0040D02C: 6880544000            push 00405480h
  loc_0040D031: FFD6                  call __vbaPrintFile
  loc_0040D033: 83C40C                add esp, 0000000Ch
  loc_0040D036: 8D4DE0                lea ecx, var_20
  loc_0040D039: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040D03F: 8D4DD8                lea ecx, var_28
  loc_0040D042: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_0040D048: 8B4DE4                mov ecx, var_1C
  loc_0040D04B: 68B8464000            push 004046B8h
  loc_0040D050: FFD7                  call edi
  loc_0040D052: 50                    push eax
  loc_0040D053: 6880544000            push 00405480h
  loc_0040D058: FFD6                  call __vbaPrintFile
  loc_0040D05A: 8B0B                  mov ecx, [ebx]
  loc_0040D05C: 83C40C                add esp, 0000000Ch
  loc_0040D05F: 53                    push ebx
  loc_0040D060: FF910C030000          call [ecx+0000030Ch]
  loc_0040D066: 8D55D8                lea edx, var_28
  loc_0040D069: 50                    push eax
  loc_0040D06A: 52                    push edx
  loc_0040D06B: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_0040D071: 8BF0                  mov esi, eax
  loc_0040D073: 8D4DE0                lea ecx, var_20
  loc_0040D076: 51                    push ecx
  loc_0040D077: 56                    push esi
  loc_0040D078: 8B06                  mov eax, [esi]
  loc_0040D07A: FF90A0000000          call [eax+000000A0h]
  loc_0040D080: 85C0                  test eax, eax
  loc_0040D082: DBE2                  fnclex
  loc_0040D084: 7D12                  jge 0040D098h
  loc_0040D086: 68A0000000            push 000000A0h
  loc_0040D08B: 6840414000            push 00404140h
  loc_0040D090: 56                    push esi
  loc_0040D091: 50                    push eax
  loc_0040D092: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040D098: 8B55E0                mov edx, var_20
  loc_0040D09B: 52                    push edx
  loc_0040D09C: FF1544104000          call [00401044h] ; rtcTrimBstr
  loc_0040D0A2: 8BD0                  mov edx, eax
  loc_0040D0A4: 8D4DDC                lea ecx, var_24
  loc_0040D0A7: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040D0AD: 50                    push eax
  loc_0040D0AE: 68B8464000            push 004046B8h
  loc_0040D0B3: FF15C8104000          call [004010C8h] ; __vbaStrCmp
  loc_0040D0B9: 8BF0                  mov esi, eax
  loc_0040D0BB: 8D45DC                lea eax, var_24
  loc_0040D0BE: F7DE                  neg esi
  loc_0040D0C0: 1BF6                  sbb esi, esi
  loc_0040D0C2: 8D4DE0                lea ecx, var_20
  loc_0040D0C5: 50                    push eax
  loc_0040D0C6: 51                    push ecx
  loc_0040D0C7: F7DE                  neg esi
  loc_0040D0C9: 6A02                  push 00000002h
  loc_0040D0CB: F7DE                  neg esi
  loc_0040D0CD: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_0040D0D3: 83C40C                add esp, 0000000Ch
  loc_0040D0D6: 8D4DD8                lea ecx, var_28
  loc_0040D0D9: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_0040D0DF: 6685F6                test si, si
  loc_0040D0E2: 747F                  jz 0040D163h
  loc_0040D0E4: 8B13                  mov edx, [ebx]
  loc_0040D0E6: 53                    push ebx
  loc_0040D0E7: FF920C030000          call [edx+0000030Ch]
  loc_0040D0ED: 50                    push eax
  loc_0040D0EE: 8D45D8                lea eax, var_28
  loc_0040D0F1: 50                    push eax
  loc_0040D0F2: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_0040D0F8: 8BF0                  mov esi, eax
  loc_0040D0FA: 8D55E0                lea edx, var_20
  loc_0040D0FD: 52                    push edx
  loc_0040D0FE: 56                    push esi
  loc_0040D0FF: 8B0E                  mov ecx, [esi]
  loc_0040D101: FF91A0000000          call [ecx+000000A0h]
  loc_0040D107: 85C0                  test eax, eax
  loc_0040D109: DBE2                  fnclex
  loc_0040D10B: 7D12                  jge 0040D11Fh
  loc_0040D10D: 68A0000000            push 000000A0h
  loc_0040D112: 6840414000            push 00404140h
  loc_0040D117: 56                    push esi
  loc_0040D118: 50                    push eax
  loc_0040D119: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040D11F: 8B45E0                mov eax, var_20
  loc_0040D122: 8B75E4                mov esi, var_1C
  loc_0040D125: 50                    push eax
  loc_0040D126: 8BCE                  mov ecx, esi
  loc_0040D128: FFD7                  call edi
  loc_0040D12A: 8B1D04114000          mov ebx, [00401104h] ; __vbaPrintFile
  loc_0040D130: 50                    push eax
  loc_0040D131: 6880544000            push 00405480h
  loc_0040D136: FFD3                  call ebx
  loc_0040D138: 83C40C                add esp, 0000000Ch
  loc_0040D13B: 8D4DE0                lea ecx, var_20
  loc_0040D13E: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040D144: 8D4DD8                lea ecx, var_28
  loc_0040D147: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_0040D14D: 68B8464000            push 004046B8h
  loc_0040D152: 8BCE                  mov ecx, esi
  loc_0040D154: FFD7                  call edi
  loc_0040D156: 50                    push eax
  loc_0040D157: 6880544000            push 00405480h
  loc_0040D15C: FFD3                  call ebx
  loc_0040D15E: 83C40C                add esp, 0000000Ch
  loc_0040D161: EB09                  jmp 0040D16Ch
  loc_0040D163: 8B75E4                mov esi, var_1C
  loc_0040D166: 8B1D04114000          mov ebx, [00401104h] ; __vbaPrintFile
  loc_0040D16C: 8B4D0C                mov ecx, arg_C
  loc_0040D16F: 8B11                  mov edx, [ecx]
  loc_0040D171: 8BCE                  mov ecx, esi
  loc_0040D173: 52                    push edx
  loc_0040D174: FFD7                  call edi
  loc_0040D176: 50                    push eax
  loc_0040D177: 6880544000            push 00405480h
  loc_0040D17C: FFD3                  call ebx
  loc_0040D17E: 8B45EC                mov eax, var_14
  loc_0040D181: 83C40C                add esp, 0000000Ch
  loc_0040D184: 8BCE                  mov ecx, esi
  loc_0040D186: 50                    push eax
  loc_0040D187: FFD7                  call edi
  loc_0040D189: 50                    push eax
  loc_0040D18A: 6880544000            push 00405480h
  loc_0040D18F: FFD3                  call ebx
  loc_0040D191: 83C40C                add esp, 0000000Ch
  loc_0040D194: 8BCE                  mov ecx, esi
  loc_0040D196: FFD7                  call edi
  loc_0040D198: 50                    push eax
  loc_0040D199: FF15B4104000          call [004010B4h] ; __vbaFileClose
  loc_0040D19F: 68E7D14000            push 0040D1E7h ; "䶋忰㍞擀ඉ"
  loc_0040D1A4: EB30                  jmp 0040D1D6h
  loc_0040D1A6: 8D4DDC                lea ecx, var_24
  loc_0040D1A9: 8D55E0                lea edx, var_20
  loc_0040D1AC: 51                    push ecx
  loc_0040D1AD: 52                    push edx
  loc_0040D1AE: 6A02                  push 00000002h
  loc_0040D1B0: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_0040D1B6: 83C40C                add esp, 0000000Ch
  loc_0040D1B9: 8D4DD8                lea ecx, var_28
  loc_0040D1BC: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_0040D1C2: 8D45B8                lea eax, var_48
  loc_0040D1C5: 8D4DC8                lea ecx, var_38
  loc_0040D1C8: 50                    push eax
  loc_0040D1C9: 51                    push ecx
  loc_0040D1CA: 6A02                  push 00000002h
  loc_0040D1CC: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_0040D1D2: 83C40C                add esp, 0000000Ch
  loc_0040D1D5: C3                    ret
  loc_0040D1D6: 8B35CC114000          mov esi, [004011CCh] ; __vbaFreeStr
  loc_0040D1DC: 8D4DEC                lea ecx, var_14
  loc_0040D1DF: FFD6                  call __vbaFreeStr
  loc_0040D1E1: 8D4DE8                lea ecx, var_18
  loc_0040D1E4: FFD6                  call __vbaFreeStr
  loc_0040D1E6: C3                    ret
  loc_0040D1E7: 8B4DF0                mov ecx, var_10
  loc_0040D1EA: 5F                    pop edi
  loc_0040D1EB: 5E                    pop esi
  loc_0040D1EC: 33C0                  xor eax, eax
  loc_0040D1EE: 64890D00000000        mov fs:[00000000h], ecx
  loc_0040D1F5: 5B                    pop ebx
  loc_0040D1F6: 8BE5                  mov esp, ebp
  loc_0040D1F8: 5D                    pop ebp
  loc_0040D1F9: C20800                retn 0008h
End Sub
