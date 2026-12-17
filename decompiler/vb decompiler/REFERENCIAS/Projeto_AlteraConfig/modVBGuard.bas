
Private Sub Proc_1_0_40B5D0() '40B5D0
  loc_0040B5D0: 55                    push ebp
  loc_0040B5D1: 8BEC                  mov ebp, esp
  loc_0040B5D3: 83EC18                sub esp, 00000018h
  loc_0040B5D6: 68B61A4000            push 00401AB6h ; __vbaExceptHandler
  loc_0040B5DB: 64A100000000          mov eax, fs:[00000000h]
  loc_0040B5E1: 50                    push eax
  loc_0040B5E2: 64892500000000        mov fs:[00000000h], esp
  loc_0040B5E9: B86C010000            mov eax, 0000016Ch
  loc_0040B5EE: E8BD64FFFF            call 00401AB0h ; __vbaChkstk
  loc_0040B5F3: 53                    push ebx
  loc_0040B5F4: 56                    push esi
  loc_0040B5F5: 57                    push edi
  loc_0040B5F6: 8965E8                mov var_18, esp
  loc_0040B5F9: C745ECC0194000        mov var_14, 004019C0h ; "&"
  loc_0040B600: C745F000000000        mov var_10, 00000000h
  loc_0040B607: C745F400000000        mov var_C, 00000000h
  loc_0040B60E: C745FC01000000        mov var_4, 00000001h
  loc_0040B615: C745FC02000000        mov var_4, 00000002h
  loc_0040B61C: FF157C114000          call [0040117Ch] ; rtcErrObj
  loc_0040B622: 50                    push eax
  loc_0040B623: 8D8574FFFFFF          lea eax, var_8C
  loc_0040B629: 50                    push eax
  loc_0040B62A: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_0040B630: 8985D0FEFFFF          mov var_130, eax
  loc_0040B636: 8D8DD4FEFFFF          lea ecx, var_12C
  loc_0040B63C: 51                    push ecx
  loc_0040B63D: 8B95D0FEFFFF          mov edx, var_130
  loc_0040B643: 8B02                  mov eax, [edx]
  loc_0040B645: 8B8DD0FEFFFF          mov ecx, var_130
  loc_0040B64B: 51                    push ecx
  loc_0040B64C: FF501C                call [eax+0000001Ch]
  loc_0040B64F: DBE2                  fnclex
  loc_0040B651: 8985CCFEFFFF          mov var_134, eax
  loc_0040B657: 83BDCCFEFFFF00        cmp var_134, 00000000h
  loc_0040B65E: 7D23                  jge 0040B683h
  loc_0040B660: 6A1C                  push 0000001Ch
  loc_0040B662: 68B8444000            push 004044B8h
  loc_0040B667: 8B95D0FEFFFF          mov edx, var_130
  loc_0040B66D: 52                    push edx
  loc_0040B66E: 8B85CCFEFFFF          mov eax, var_134
  loc_0040B674: 50                    push eax
  loc_0040B675: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040B67B: 89859CFEFFFF          mov var_164, eax
  loc_0040B681: EB0A                  jmp 0040B68Dh
  loc_0040B683: C7859CFEFFFF00000000  mov var_164, 00000000h
  loc_0040B68D: FF157C114000          call [0040117Ch] ; rtcErrObj
  loc_0040B693: 50                    push eax
  loc_0040B694: 8D8D70FFFFFF          lea ecx, var_90
  loc_0040B69A: 51                    push ecx
  loc_0040B69B: FF157C104000          call [0040107Ch] ; __vbaObjSet
  loc_0040B6A1: 8985C8FEFFFF          mov var_138, eax
  loc_0040B6A7: 8D55C4                lea edx, var_3C
  loc_0040B6AA: 52                    push edx
  loc_0040B6AB: 8B85C8FEFFFF          mov eax, var_138
  loc_0040B6B1: 8B08                  mov ecx, [eax]
  loc_0040B6B3: 8B95C8FEFFFF          mov edx, var_138
  loc_0040B6B9: 52                    push edx
  loc_0040B6BA: FF512C                call [ecx+0000002Ch]
  loc_0040B6BD: DBE2                  fnclex
  loc_0040B6BF: 8985C4FEFFFF          mov var_13C, eax
  loc_0040B6C5: 83BDC4FEFFFF00        cmp var_13C, 00000000h
  loc_0040B6CC: 7D23                  jge 0040B6F1h
  loc_0040B6CE: 6A2C                  push 0000002Ch
  loc_0040B6D0: 68B8444000            push 004044B8h
  loc_0040B6D5: 8B85C8FEFFFF          mov eax, var_138
  loc_0040B6DB: 50                    push eax
  loc_0040B6DC: 8B8DC4FEFFFF          mov ecx, var_13C
  loc_0040B6E2: 51                    push ecx
  loc_0040B6E3: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040B6E9: 898598FEFFFF          mov var_168, eax
  loc_0040B6EF: EB0A                  jmp 0040B6FBh
  loc_0040B6F1: C78598FEFFFF00000000  mov var_168, 00000000h
  loc_0040B6FB: 833DCCE3400000        cmp [0040E3CCh], 00000000h
  loc_0040B702: 751C                  jnz 0040B720h
  loc_0040B704: 68CCE34000            push 0040E3CCh
  loc_0040B709: 6834454000            push 00404534h
  loc_0040B70E: FF1554114000          call [00401154h] ; __vbaNew2
  loc_0040B714: C78594FEFFFFCCE34000  mov var_16C, 0040E3CCh
  loc_0040B71E: EB0A                  jmp 0040B72Ah
  loc_0040B720: C78594FEFFFFCCE34000  mov var_16C, 0040E3CCh
  loc_0040B72A: 8B9594FEFFFF          mov edx, var_16C
  loc_0040B730: 8B02                  mov eax, [edx]
  loc_0040B732: 8985C0FEFFFF          mov var_140, eax
  loc_0040B738: 8D8D6CFFFFFF          lea ecx, var_94
  loc_0040B73E: 51                    push ecx
  loc_0040B73F: 8B95C0FEFFFF          mov edx, var_140
  loc_0040B745: 8B02                  mov eax, [edx]
  loc_0040B747: 8B8DC0FEFFFF          mov ecx, var_140
  loc_0040B74D: 51                    push ecx
  loc_0040B74E: FF5014                call [eax+00000014h]
  loc_0040B751: DBE2                  fnclex
  loc_0040B753: 8985BCFEFFFF          mov var_144, eax
  loc_0040B759: 83BDBCFEFFFF00        cmp var_144, 00000000h
  loc_0040B760: 7D23                  jge 0040B785h
  loc_0040B762: 6A14                  push 00000014h
  loc_0040B764: 6824454000            push 00404524h
  loc_0040B769: 8B95C0FEFFFF          mov edx, var_140
  loc_0040B76F: 52                    push edx
  loc_0040B770: 8B85BCFEFFFF          mov eax, var_144
  loc_0040B776: 50                    push eax
  loc_0040B777: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040B77D: 898590FEFFFF          mov var_170, eax
  loc_0040B783: EB0A                  jmp 0040B78Fh
  loc_0040B785: C78590FEFFFF00000000  mov var_170, 00000000h
  loc_0040B78F: 8B8D6CFFFFFF          mov ecx, var_94
  loc_0040B795: 898DB8FEFFFF          mov var_148, ecx
  loc_0040B79B: 8D55A8                lea edx, var_58
  loc_0040B79E: 52                    push edx
  loc_0040B79F: 8B85B8FEFFFF          mov eax, var_148
  loc_0040B7A5: 8B08                  mov ecx, [eax]
  loc_0040B7A7: 8B95B8FEFFFF          mov edx, var_148
  loc_0040B7AD: 52                    push edx
  loc_0040B7AE: FF5158                call [ecx+00000058h]
  loc_0040B7B1: DBE2                  fnclex
  loc_0040B7B3: 8985B4FEFFFF          mov var_14C, eax
  loc_0040B7B9: 83BDB4FEFFFF00        cmp var_14C, 00000000h
  loc_0040B7C0: 7D23                  jge 0040B7E5h
  loc_0040B7C2: 6A58                  push 00000058h
  loc_0040B7C4: 6844454000            push 00404544h
  loc_0040B7C9: 8B85B8FEFFFF          mov eax, var_148
  loc_0040B7CF: 50                    push eax
  loc_0040B7D0: 8B8DB4FEFFFF          mov ecx, var_14C
  loc_0040B7D6: 51                    push ecx
  loc_0040B7D7: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040B7DD: 89858CFEFFFF          mov var_174, eax
  loc_0040B7E3: EB0A                  jmp 0040B7EFh
  loc_0040B7E5: C7858CFEFFFF00000000  mov var_174, 00000000h
  loc_0040B7EF: 68844A4000            push 00404A84h ; "Número do Erro      : "
  loc_0040B7F4: 8B95D4FEFFFF          mov edx, var_12C
  loc_0040B7FA: 52                    push edx
  loc_0040B7FB: FF1514104000          call [00401014h] ; __vbaStrI4
  loc_0040B801: 8BD0                  mov edx, eax
  loc_0040B803: 8D4DD0                lea ecx, var_30
  loc_0040B806: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040B80C: 50                    push eax
  loc_0040B80D: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040B813: 8BD0                  mov edx, eax
  loc_0040B815: 8D4DCC                lea ecx, var_34
  loc_0040B818: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040B81E: 50                    push eax
  loc_0040B81F: 68B84A4000            push 00404AB8h ; vbCrLf
  loc_0040B824: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040B82A: 8BD0                  mov edx, eax
  loc_0040B82C: 8D4DC8                lea ecx, var_38
  loc_0040B82F: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040B835: 50                    push eax
  loc_0040B836: 68C44A4000            push 00404AC4h ; "Descrição           : "
  loc_0040B83B: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040B841: 8BD0                  mov edx, eax
  loc_0040B843: 8D4DC0                lea ecx, var_40
  loc_0040B846: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040B84C: 50                    push eax
  loc_0040B84D: 8B45C4                mov eax, var_3C
  loc_0040B850: 50                    push eax
  loc_0040B851: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040B857: 8BD0                  mov edx, eax
  loc_0040B859: 8D4DBC                lea ecx, var_44
  loc_0040B85C: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040B862: 50                    push eax
  loc_0040B863: 68B84A4000            push 00404AB8h ; vbCrLf
  loc_0040B868: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040B86E: 8BD0                  mov edx, eax
  loc_0040B870: 8D4DB8                lea ecx, var_48
  loc_0040B873: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040B879: 50                    push eax
  loc_0040B87A: 68F84A4000            push 00404AF8h ; "Controle interno    : "
  loc_0040B87F: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040B885: 8BD0                  mov edx, eax
  loc_0040B887: 8D4DB4                lea ecx, var_4C
  loc_0040B88A: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040B890: 50                    push eax
  loc_0040B891: 68443E4000            push 00403E44h
  loc_0040B896: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040B89C: 8BD0                  mov edx, eax
  loc_0040B89E: 8D4DB0                lea ecx, var_50
  loc_0040B8A1: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040B8A7: 50                    push eax
  loc_0040B8A8: 68B84A4000            push 00404AB8h ; vbCrLf
  loc_0040B8AD: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040B8B3: 8BD0                  mov edx, eax
  loc_0040B8B5: 8D4DAC                lea ecx, var_54
  loc_0040B8B8: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040B8BE: 50                    push eax
  loc_0040B8BF: 682C4B4000            push 00404B2Ch ; "Aplicação/Rotina    : "
  loc_0040B8C4: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040B8CA: 8BD0                  mov edx, eax
  loc_0040B8CC: 8D4DA4                lea ecx, var_5C
  loc_0040B8CF: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040B8D5: 50                    push eax
  loc_0040B8D6: 8B4DA8                mov ecx, var_58
  loc_0040B8D9: 51                    push ecx
  loc_0040B8DA: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040B8E0: 8BD0                  mov edx, eax
  loc_0040B8E2: 8D4DA0                lea ecx, var_60
  loc_0040B8E5: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040B8EB: 50                    push eax
  loc_0040B8EC: 68604B4000            push 00404B60h ; "/"
  loc_0040B8F1: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040B8F7: 8BD0                  mov edx, eax
  loc_0040B8F9: 8D4D9C                lea ecx, var_64
  loc_0040B8FC: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040B902: 50                    push eax
  loc_0040B903: 8B5508                mov edx, arg_8
  loc_0040B906: 8B02                  mov eax, [edx]
  loc_0040B908: 50                    push eax
  loc_0040B909: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040B90F: 8BD0                  mov edx, eax
  loc_0040B911: 8D4D98                lea ecx, var_68
  loc_0040B914: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040B91A: 50                    push eax
  loc_0040B91B: 68B84A4000            push 00404AB8h ; vbCrLf
  loc_0040B920: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040B926: 8BD0                  mov edx, eax
  loc_0040B928: 8D4D94                lea ecx, var_6C
  loc_0040B92B: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040B931: 50                    push eax
  loc_0040B932: 68684B4000            push 00404B68h ; "Nome do Procedimento: "
  loc_0040B937: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040B93D: 8BD0                  mov edx, eax
  loc_0040B93F: 8D4D90                lea ecx, var_70
  loc_0040B942: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040B948: 50                    push eax
  loc_0040B949: 8B4D0C                mov ecx, arg_C
  loc_0040B94C: 8B11                  mov edx, [ecx]
  loc_0040B94E: 52                    push edx
  loc_0040B94F: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040B955: 8BD0                  mov edx, eax
  loc_0040B957: 8D4D8C                lea ecx, var_74
  loc_0040B95A: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040B960: 50                    push eax
  loc_0040B961: 68B84A4000            push 00404AB8h ; vbCrLf
  loc_0040B966: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040B96C: 8BD0                  mov edx, eax
  loc_0040B96E: 8D4D88                lea ecx, var_78
  loc_0040B971: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040B977: 50                    push eax
  loc_0040B978: 689C4B4000            push 00404B9Ch ; "Numero da Linha     : "
  loc_0040B97D: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040B983: 8BD0                  mov edx, eax
  loc_0040B985: 8D4D84                lea ecx, var_7C
  loc_0040B988: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040B98E: 50                    push eax
  loc_0040B98F: FF1508114000          call [00401108h] ; rtcGetErl
  loc_0040B995: 50                    push eax
  loc_0040B996: FF1514104000          call [00401014h] ; __vbaStrI4
  loc_0040B99C: 8BD0                  mov edx, eax
  loc_0040B99E: 8D4D80                lea ecx, var_80
  loc_0040B9A1: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040B9A7: 50                    push eax
  loc_0040B9A8: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040B9AE: 8BD0                  mov edx, eax
  loc_0040B9B0: 8D8D7CFFFFFF          lea ecx, var_84
  loc_0040B9B6: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040B9BC: 50                    push eax
  loc_0040B9BD: 68B84A4000            push 00404AB8h ; vbCrLf
  loc_0040B9C2: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040B9C8: 8BD0                  mov edx, eax
  loc_0040B9CA: 8D8D78FFFFFF          lea ecx, var_88
  loc_0040B9D0: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040B9D6: 50                    push eax
  loc_0040B9D7: 68D04B4000            push 00404BD0h ; "Data e hora         : "
  loc_0040B9DC: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040B9E2: 898554FFFFFF          mov var_AC, eax
  loc_0040B9E8: C7854CFFFFFF08000000  mov var_B4, 00000008h
  loc_0040B9F2: 8D855CFFFFFF          lea eax, var_A4
  loc_0040B9F8: 50                    push eax
  loc_0040B9F9: FF15BC114000          call [004011BCh] ; rtcGetPresentDate
  loc_0040B9FF: 8D8D4CFFFFFF          lea ecx, var_B4
  loc_0040BA05: 51                    push ecx
  loc_0040BA06: 8D955CFFFFFF          lea edx, var_A4
  loc_0040BA0C: 52                    push edx
  loc_0040BA0D: 8D853CFFFFFF          lea eax, var_C4
  loc_0040BA13: 50                    push eax
  loc_0040BA14: FF153C114000          call [0040113Ch] ; __vbaVarCat
  loc_0040BA1A: 50                    push eax
  loc_0040BA1B: FF1524104000          call [00401024h] ; __vbaStrVarMove
  loc_0040BA21: 8BD0                  mov edx, eax
  loc_0040BA23: 8D4DD4                lea ecx, var_2C
  loc_0040BA26: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040BA2C: 8D8D78FFFFFF          lea ecx, var_88
  loc_0040BA32: 51                    push ecx
  loc_0040BA33: 8D957CFFFFFF          lea edx, var_84
  loc_0040BA39: 52                    push edx
  loc_0040BA3A: 8D4580                lea eax, var_80
  loc_0040BA3D: 50                    push eax
  loc_0040BA3E: 8D4D84                lea ecx, var_7C
  loc_0040BA41: 51                    push ecx
  loc_0040BA42: 8D5588                lea edx, var_78
  loc_0040BA45: 52                    push edx
  loc_0040BA46: 8D458C                lea eax, var_74
  loc_0040BA49: 50                    push eax
  loc_0040BA4A: 8D4D90                lea ecx, var_70
  loc_0040BA4D: 51                    push ecx
  loc_0040BA4E: 8D5594                lea edx, var_6C
  loc_0040BA51: 52                    push edx
  loc_0040BA52: 8D4598                lea eax, var_68
  loc_0040BA55: 50                    push eax
  loc_0040BA56: 8D4D9C                lea ecx, var_64
  loc_0040BA59: 51                    push ecx
  loc_0040BA5A: 8D55A0                lea edx, var_60
  loc_0040BA5D: 52                    push edx
  loc_0040BA5E: 8D45A8                lea eax, var_58
  loc_0040BA61: 50                    push eax
  loc_0040BA62: 8D4DA4                lea ecx, var_5C
  loc_0040BA65: 51                    push ecx
  loc_0040BA66: 8D55AC                lea edx, var_54
  loc_0040BA69: 52                    push edx
  loc_0040BA6A: 8D45B0                lea eax, var_50
  loc_0040BA6D: 50                    push eax
  loc_0040BA6E: 8D4DB4                lea ecx, var_4C
  loc_0040BA71: 51                    push ecx
  loc_0040BA72: 8D55B8                lea edx, var_48
  loc_0040BA75: 52                    push edx
  loc_0040BA76: 8D45BC                lea eax, var_44
  loc_0040BA79: 50                    push eax
  loc_0040BA7A: 8D4DC4                lea ecx, var_3C
  loc_0040BA7D: 51                    push ecx
  loc_0040BA7E: 8D55C0                lea edx, var_40
  loc_0040BA81: 52                    push edx
  loc_0040BA82: 8D45C8                lea eax, var_38
  loc_0040BA85: 50                    push eax
  loc_0040BA86: 8D4DCC                lea ecx, var_34
  loc_0040BA89: 51                    push ecx
  loc_0040BA8A: 8D55D0                lea edx, var_30
  loc_0040BA8D: 52                    push edx
  loc_0040BA8E: 6A17                  push 00000017h
  loc_0040BA90: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_0040BA96: 83C460                add esp, 00000060h
  loc_0040BA99: 8D856CFFFFFF          lea eax, var_94
  loc_0040BA9F: 50                    push eax
  loc_0040BAA0: 8D8D70FFFFFF          lea ecx, var_90
  loc_0040BAA6: 51                    push ecx
  loc_0040BAA7: 8D9574FFFFFF          lea edx, var_8C
  loc_0040BAAD: 52                    push edx
  loc_0040BAAE: 6A03                  push 00000003h
  loc_0040BAB0: FF1534104000          call [00401034h] ; __vbaFreeObjList
  loc_0040BAB6: 83C410                add esp, 00000010h
  loc_0040BAB9: 8D853CFFFFFF          lea eax, var_C4
  loc_0040BABF: 50                    push eax
  loc_0040BAC0: 8D8D5CFFFFFF          lea ecx, var_A4
  loc_0040BAC6: 51                    push ecx
  loc_0040BAC7: 8D954CFFFFFF          lea edx, var_B4
  loc_0040BACD: 52                    push edx
  loc_0040BACE: 6A03                  push 00000003h
  loc_0040BAD0: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_0040BAD6: 83C410                add esp, 00000010h
  loc_0040BAD9: C745FC03000000        mov var_4, 00000003h
  loc_0040BAE0: 6AFF                  push FFFFFFFFh
  loc_0040BAE2: FF1578104000          call [00401078h] ; __vbaOnError
  loc_0040BAE8: C745FC04000000        mov var_4, 00000004h
  loc_0040BAEF: 8B45D4                mov eax, var_2C
  loc_0040BAF2: 50                    push eax
  loc_0040BAF3: 68B84A4000            push 00404AB8h ; vbCrLf
  loc_0040BAF8: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040BAFE: 8BD0                  mov edx, eax
  loc_0040BB00: 8D4DD0                lea ecx, var_30
  loc_0040BB03: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040BB09: 50                    push eax
  loc_0040BB0A: 68044C4000            push 00404C04h ; "Usuário do sistema  : "
  loc_0040BB0F: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040BB15: 8BD0                  mov edx, eax
  loc_0040BB17: 8D4DD4                lea ecx, var_2C
  loc_0040BB1A: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040BB20: 8D4DD0                lea ecx, var_30
  loc_0040BB23: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040BB29: C745FC05000000        mov var_4, 00000005h
  loc_0040BB30: 6A00                  push 00000000h
  loc_0040BB32: FF1578104000          call [00401078h] ; __vbaOnError
  loc_0040BB38: C745FC06000000        mov var_4, 00000006h
  loc_0040BB3F: 8B4DD4                mov ecx, var_2C
  loc_0040BB42: 51                    push ecx
  loc_0040BB43: 68B84A4000            push 00404AB8h ; vbCrLf
  loc_0040BB48: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040BB4E: 8BD0                  mov edx, eax
  loc_0040BB50: 8D4DD0                lea ecx, var_30
  loc_0040BB53: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040BB59: 50                    push eax
  loc_0040BB5A: 68584C4000            push 00404C58h ; "Nome do Computador  : "
  loc_0040BB5F: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040BB65: 8BD0                  mov edx, eax
  loc_0040BB67: 8D4DCC                lea ecx, var_34
  loc_0040BB6A: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040BB70: 50                    push eax
  loc_0040BB71: E8DA050000            call 0040C150h
  loc_0040BB76: 8BD0                  mov edx, eax
  loc_0040BB78: 8D4DC8                lea ecx, var_38
  loc_0040BB7B: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040BB81: 50                    push eax
  loc_0040BB82: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040BB88: 8BD0                  mov edx, eax
  loc_0040BB8A: 8D4DD4                lea ecx, var_2C
  loc_0040BB8D: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040BB93: 8D55C8                lea edx, var_38
  loc_0040BB96: 52                    push edx
  loc_0040BB97: 8D45CC                lea eax, var_34
  loc_0040BB9A: 50                    push eax
  loc_0040BB9B: 8D4DD0                lea ecx, var_30
  loc_0040BB9E: 51                    push ecx
  loc_0040BB9F: 6A03                  push 00000003h
  loc_0040BBA1: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_0040BBA7: 83C410                add esp, 00000010h
  loc_0040BBAA: C745FC07000000        mov var_4, 00000007h
  loc_0040BBB1: BAC04C4000            mov edx, 00404CC0h ; "MODULO"
  loc_0040BBB6: 8D4DCC                lea ecx, var_34
  loc_0040BBB9: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040BBBF: 8B55D4                mov edx, var_2C
  loc_0040BBC2: 52                    push edx
  loc_0040BBC3: 68B84A4000            push 00404AB8h ; vbCrLf
  loc_0040BBC8: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040BBCE: 8BD0                  mov edx, eax
  loc_0040BBD0: 8D4DD0                lea ecx, var_30
  loc_0040BBD3: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040BBD9: 50                    push eax
  loc_0040BBDA: 688C4C4000            push 00404C8Ch ; "Código do Módulo    : "
  loc_0040BBDF: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040BBE5: 8BD0                  mov edx, eax
  loc_0040BBE7: 8D4DC8                lea ecx, var_38
  loc_0040BBEA: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040BBF0: 50                    push eax
  loc_0040BBF1: 8D45CC                lea eax, var_34
  loc_0040BBF4: 50                    push eax
  loc_0040BBF5: E8C6060000            call 0040C2C0h
  loc_0040BBFA: 8BD0                  mov edx, eax
  loc_0040BBFC: 8D4DC4                lea ecx, var_3C
  loc_0040BBFF: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040BC05: 50                    push eax
  loc_0040BC06: FF154C104000          call [0040104Ch] ; __vbaStrCat
  loc_0040BC0C: 8BD0                  mov edx, eax
  loc_0040BC0E: 8D4DD4                lea ecx, var_2C
  loc_0040BC11: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040BC17: 8D4DC4                lea ecx, var_3C
  loc_0040BC1A: 51                    push ecx
  loc_0040BC1B: 8D55C8                lea edx, var_38
  loc_0040BC1E: 52                    push edx
  loc_0040BC1F: 8D45CC                lea eax, var_34
  loc_0040BC22: 50                    push eax
  loc_0040BC23: 8D4DD0                lea ecx, var_30
  loc_0040BC26: 51                    push ecx
  loc_0040BC27: 6A04                  push 00000004h
  loc_0040BC29: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_0040BC2F: 83C414                add esp, 00000014h
  loc_0040BC32: C745FC08000000        mov var_4, 00000008h
  loc_0040BC39: 833D54E0400000        cmp [0040E054h], 00000000h
  loc_0040BC40: 751C                  jnz 0040BC5Eh
  loc_0040BC42: 6854E04000            push 0040E054h
  loc_0040BC47: 68E0264000            push 004026E0h
  loc_0040BC4C: FF1554114000          call [00401154h] ; __vbaNew2
  loc_0040BC52: C78588FEFFFF54E04000  mov var_178, 0040E054h
  loc_0040BC5C: EB0A                  jmp 0040BC68h
  loc_0040BC5E: C78588FEFFFF54E04000  mov var_178, 0040E054h
  loc_0040BC68: 8B9588FEFFFF          mov edx, var_178
  loc_0040BC6E: 8B02                  mov eax, [edx]
  loc_0040BC70: 8985D0FEFFFF          mov var_130, eax
  loc_0040BC76: 6A00                  push 00000000h
  loc_0040BC78: 6A05                  push 00000005h
  loc_0040BC7A: 6A01                  push 00000001h
  loc_0040BC7C: 6A00                  push 00000000h
  loc_0040BC7E: 8D8D38FFFFFF          lea ecx, var_C8
  loc_0040BC84: 51                    push ecx
  loc_0040BC85: 6A10                  push 00000010h
  loc_0040BC87: 6880080000            push 00000880h
  loc_0040BC8C: FF15E4104000          call [004010E4h] ; __vbaRedim
  loc_0040BC92: 83C41C                add esp, 0000001Ch
  loc_0040BC95: C78530FFFFFFB8464000  mov var_D0, 004046B8h
  loc_0040BC9F: C78528FFFFFF08000000  mov var_D8, 00000008h
  loc_0040BCA9: 8D9528FFFFFF          lea edx, var_D8
  loc_0040BCAF: 8B8538FFFFFF          mov eax, var_C8
  loc_0040BCB5: 33C9                  xor ecx, ecx
  loc_0040BCB7: 2B4814                sub ecx, [eax+00000014h]
  loc_0040BCBA: C1E104                shl ecx, 04h
  loc_0040BCBD: 8B8538FFFFFF          mov eax, var_C8
  loc_0040BCC3: 8B400C                mov eax, [eax+0000000Ch]
  loc_0040BCC6: 03C8                  add ecx, eax
  loc_0040BCC8: FF159C114000          call [0040119Ch] ; __vbaVarCopy
  loc_0040BCCE: C78520FFFFFFB8464000  mov var_E0, 004046B8h
  loc_0040BCD8: C78518FFFFFF08000000  mov var_E8, 00000008h
  loc_0040BCE2: 8D9518FFFFFF          lea edx, var_E8
  loc_0040BCE8: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0040BCEE: B801000000            mov eax, 00000001h
  loc_0040BCF3: 2B4114                sub eax, [ecx+00000014h]
  loc_0040BCF6: C1E004                shl eax, 04h
  loc_0040BCF9: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0040BCFF: 8B490C                mov ecx, [ecx+0000000Ch]
  loc_0040BD02: 03C8                  add ecx, eax
  loc_0040BD04: FF159C114000          call [0040119Ch] ; __vbaVarCopy
  loc_0040BD0A: C78510FFFFFFD44C4000  mov var_F0, 00404CD4h ; "Claudio Nunes"
  loc_0040BD14: C78508FFFFFF08000000  mov var_F8, 00000008h
  loc_0040BD1E: 8D9508FFFFFF          lea edx, var_F8
  loc_0040BD24: 8B8538FFFFFF          mov eax, var_C8
  loc_0040BD2A: B902000000            mov ecx, 00000002h
  loc_0040BD2F: 2B4814                sub ecx, [eax+00000014h]
  loc_0040BD32: C1E104                shl ecx, 04h
  loc_0040BD35: 8B8538FFFFFF          mov eax, var_C8
  loc_0040BD3B: 8B400C                mov eax, [eax+0000000Ch]
  loc_0040BD3E: 03C8                  add ecx, eax
  loc_0040BD40: FF159C114000          call [0040119Ch] ; __vbaVarCopy
  loc_0040BD46: C78500FFFFFFF44C4000  mov var_100, 00404CF4h ; "META SISTEMAS & ASSESSORIA"
  loc_0040BD50: C785F8FEFFFF08000000  mov var_108, 00000008h
  loc_0040BD5A: 8D95F8FEFFFF          lea edx, var_108
  loc_0040BD60: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0040BD66: B803000000            mov eax, 00000003h
  loc_0040BD6B: 2B4114                sub eax, [ecx+00000014h]
  loc_0040BD6E: C1E004                shl eax, 04h
  loc_0040BD71: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0040BD77: 8B490C                mov ecx, [ecx+0000000Ch]
  loc_0040BD7A: 03C8                  add ecx, eax
  loc_0040BD7C: FF159C114000          call [0040119Ch] ; __vbaVarCopy
  loc_0040BD82: C785F0FEFFFF304D4000  mov var_110, 00404D30h ; "622961962119"
  loc_0040BD8C: C785E8FEFFFF08000000  mov var_118, 00000008h
  loc_0040BD96: 8D95E8FEFFFF          lea edx, var_118
  loc_0040BD9C: 8B8538FFFFFF          mov eax, var_C8
  loc_0040BDA2: B904000000            mov ecx, 00000004h
  loc_0040BDA7: 2B4814                sub ecx, [eax+00000014h]
  loc_0040BDAA: C1E104                shl ecx, 04h
  loc_0040BDAD: 8B8538FFFFFF          mov eax, var_C8
  loc_0040BDB3: 8B400C                mov eax, [eax+0000000Ch]
  loc_0040BDB6: 03C8                  add ecx, eax
  loc_0040BDB8: FF159C114000          call [0040119Ch] ; __vbaVarCopy
  loc_0040BDBE: C785E0FEFFFF504D4000  mov var_120, 00404D50h ; "2798214"
  loc_0040BDC8: C785D8FEFFFF08000000  mov var_128, 00000008h
  loc_0040BDD2: 8D95D8FEFFFF          lea edx, var_128
  loc_0040BDD8: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0040BDDE: B805000000            mov eax, 00000005h
  loc_0040BDE3: 2B4114                sub eax, [ecx+00000014h]
  loc_0040BDE6: C1E004                shl eax, 04h
  loc_0040BDE9: 8B8D38FFFFFF          mov ecx, var_C8
  loc_0040BDEF: 8B490C                mov ecx, [ecx+0000000Ch]
  loc_0040BDF2: 03C8                  add ecx, eax
  loc_0040BDF4: FF159C114000          call [0040119Ch] ; __vbaVarCopy
  loc_0040BDFA: 8D9538FFFFFF          lea edx, var_C8
  loc_0040BE00: 52                    push edx
  loc_0040BE01: 8D855CFFFFFF          lea eax, var_A4
  loc_0040BE07: 50                    push eax
  loc_0040BE08: FF15F0104000          call [004010F0h] ; rtcArray
  loc_0040BE0E: 8D8D38FFFFFF          lea ecx, var_C8
  loc_0040BE14: 51                    push ecx
  loc_0040BE15: 6A00                  push 00000000h
  loc_0040BE17: FF15A4104000          call [004010A4h] ; __vbaErase
  loc_0040BE1D: 8D955CFFFFFF          lea edx, var_A4
  loc_0040BE23: 52                    push edx
  loc_0040BE24: 8B85D0FEFFFF          mov eax, var_130
  loc_0040BE2A: 8B08                  mov ecx, [eax]
  loc_0040BE2C: 8B95D0FEFFFF          mov edx, var_130
  loc_0040BE32: 52                    push edx
  loc_0040BE33: FF91F8060000          call [ecx+000006F8h]
  loc_0040BE39: DBE2                  fnclex
  loc_0040BE3B: 8985CCFEFFFF          mov var_134, eax
  loc_0040BE41: 83BDCCFEFFFF00        cmp var_134, 00000000h
  loc_0040BE48: 7D26                  jge 0040BE70h
  loc_0040BE4A: 68F8060000            push 000006F8h
  loc_0040BE4F: 68904D4000            push 00404D90h ; "⦝וּ�䳠躑赓ꫦ仳㎭暙ᇏಷꨀ怀鏓浣䅤慣o扬䥬普o侒㎭暙ᇏಷꨀ怀鏓浉䵧瑥a硔䍴湯䕤牲o浣䕤慭汩"
  loc_0040BE54: 8B85D0FEFFFF          mov eax, var_130
  loc_0040BE5A: 50                    push eax
  loc_0040BE5B: 8B8DCCFEFFFF          mov ecx, var_134
  loc_0040BE61: 51                    push ecx
  loc_0040BE62: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040BE68: 898584FEFFFF          mov var_17C, eax
  loc_0040BE6E: EB0A                  jmp 0040BE7Ah
  loc_0040BE70: C78584FEFFFF00000000  mov var_17C, 00000000h
  loc_0040BE7A: 8D8D5CFFFFFF          lea ecx, var_A4
  loc_0040BE80: FF1520104000          call [00401020h] ; __vbaFreeVar
  loc_0040BE86: C745FC09000000        mov var_4, 00000009h
  loc_0040BE8D: 833D54E0400000        cmp [0040E054h], 00000000h
  loc_0040BE94: 751C                  jnz 0040BEB2h
  loc_0040BE96: 6854E04000            push 0040E054h
  loc_0040BE9B: 68E0264000            push 004026E0h
  loc_0040BEA0: FF1554114000          call [00401154h] ; __vbaNew2
  loc_0040BEA6: C78580FEFFFF54E04000  mov var_180, 0040E054h
  loc_0040BEB0: EB0A                  jmp 0040BEBCh
  loc_0040BEB2: C78580FEFFFF54E04000  mov var_180, 0040E054h
  loc_0040BEBC: 8B9580FEFFFF          mov edx, var_180
  loc_0040BEC2: 8B02                  mov eax, [edx]
  loc_0040BEC4: 8985D0FEFFFF          mov var_130, eax
  loc_0040BECA: 8B55D4                mov edx, var_2C
  loc_0040BECD: 8D4DD0                lea ecx, var_30
  loc_0040BED0: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040BED6: 8D4DD0                lea ecx, var_30
  loc_0040BED9: 51                    push ecx
  loc_0040BEDA: 8B95D0FEFFFF          mov edx, var_130
  loc_0040BEE0: 8B02                  mov eax, [edx]
  loc_0040BEE2: 8B8DD0FEFFFF          mov ecx, var_130
  loc_0040BEE8: 51                    push ecx
  loc_0040BEE9: FF90FC060000          call [eax+000006FCh]
  loc_0040BEEF: DBE2                  fnclex
  loc_0040BEF1: 8985CCFEFFFF          mov var_134, eax
  loc_0040BEF7: 83BDCCFEFFFF00        cmp var_134, 00000000h
  loc_0040BEFE: 7D26                  jge 0040BF26h
  loc_0040BF00: 68FC060000            push 000006FCh
  loc_0040BF05: 68904D4000            push 00404D90h ; "⦝וּ�䳠躑赓ꫦ仳㎭暙ᇏಷꨀ怀鏓浣䅤慣o扬䥬普o侒㎭暙ᇏಷꨀ怀鏓浉䵧瑥a硔䍴湯䕤牲o浣䕤慭汩"
  loc_0040BF0A: 8B95D0FEFFFF          mov edx, var_130
  loc_0040BF10: 52                    push edx
  loc_0040BF11: 8B85CCFEFFFF          mov eax, var_134
  loc_0040BF17: 50                    push eax
  loc_0040BF18: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040BF1E: 89857CFEFFFF          mov var_184, eax
  loc_0040BF24: EB0A                  jmp 0040BF30h
  loc_0040BF26: C7857CFEFFFF00000000  mov var_184, 00000000h
  loc_0040BF30: 8D4DD0                lea ecx, var_30
  loc_0040BF33: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040BF39: C745FC0A000000        mov var_4, 0000000Ah
  loc_0040BF40: 833D54E0400000        cmp [0040E054h], 00000000h
  loc_0040BF47: 751C                  jnz 0040BF65h
  loc_0040BF49: 6854E04000            push 0040E054h
  loc_0040BF4E: 68E0264000            push 004026E0h
  loc_0040BF53: FF1554114000          call [00401154h] ; __vbaNew2
  loc_0040BF59: C78578FEFFFF54E04000  mov var_188, 0040E054h
  loc_0040BF63: EB0A                  jmp 0040BF6Fh
  loc_0040BF65: C78578FEFFFF54E04000  mov var_188, 0040E054h
  loc_0040BF6F: 8B8D78FEFFFF          mov ecx, var_188
  loc_0040BF75: 8B11                  mov edx, [ecx]
  loc_0040BF77: 8995D0FEFFFF          mov var_130, edx
  loc_0040BF7D: C78520FFFFFF04000280  mov var_E0, 80020004h
  loc_0040BF87: C78518FFFFFF0A000000  mov var_E8, 0000000Ah
  loc_0040BF91: C78530FFFFFF01000000  mov var_D0, 00000001h
  loc_0040BF9B: C78528FFFFFF02000000  mov var_D8, 00000002h
  loc_0040BFA5: B810000000            mov eax, 00000010h
  loc_0040BFAA: E8015BFFFF            call 00401AB0h ; __vbaChkstk
  loc_0040BFAF: 8BC4                  mov eax, esp
  loc_0040BFB1: 8B8D18FFFFFF          mov ecx, var_E8
  loc_0040BFB7: 8908                  mov [eax], ecx
  loc_0040BFB9: 8B951CFFFFFF          mov edx, var_E4
  loc_0040BFBF: 895004                mov [eax+00000004h], edx
  loc_0040BFC2: 8B8D20FFFFFF          mov ecx, var_E0
  loc_0040BFC8: 894808                mov [eax+00000008h], ecx
  loc_0040BFCB: 8B9524FFFFFF          mov edx, var_DC
  loc_0040BFD1: 89500C                mov [eax+0000000Ch], edx
  loc_0040BFD4: B810000000            mov eax, 00000010h
  loc_0040BFD9: E8D25AFFFF            call 00401AB0h ; __vbaChkstk
  loc_0040BFDE: 8BC4                  mov eax, esp
  loc_0040BFE0: 8B8D28FFFFFF          mov ecx, var_D8
  loc_0040BFE6: 8908                  mov [eax], ecx
  loc_0040BFE8: 8B952CFFFFFF          mov edx, var_D4
  loc_0040BFEE: 895004                mov [eax+00000004h], edx
  loc_0040BFF1: 8B8D30FFFFFF          mov ecx, var_D0
  loc_0040BFF7: 894808                mov [eax+00000008h], ecx
  loc_0040BFFA: 8B9534FFFFFF          mov edx, var_CC
  loc_0040C000: 89500C                mov [eax+0000000Ch], edx
  loc_0040C003: 8B85D0FEFFFF          mov eax, var_130
  loc_0040C009: 8B08                  mov ecx, [eax]
  loc_0040C00B: 8B95D0FEFFFF          mov edx, var_130
  loc_0040C011: 52                    push edx
  loc_0040C012: FF91B0020000          call [ecx+000002B0h]
  loc_0040C018: DBE2                  fnclex
  loc_0040C01A: 8985CCFEFFFF          mov var_134, eax
  loc_0040C020: 83BDCCFEFFFF00        cmp var_134, 00000000h
  loc_0040C027: 7D26                  jge 0040C04Fh
  loc_0040C029: 68B0020000            push 000002B0h
  loc_0040C02E: 68604D4000            push 00404D60h ; "䃯ヹ᝺䠤袩敨鷲ຓ봫屮鿴丆캻誛輫져땩�﫳侒㶏ꩅㆬ⦝וּ�䳠躑赓ꫦ仳㎭暙ᇏಷꨀ怀鏓浣䅤慣o扬䥬普o侒㎭暙ᇏಷꨀ怀鏓浉䵧瑥a硔䍴湯䕤牲o浣䕤慭汩"
  loc_0040C033: 8B85D0FEFFFF          mov eax, var_130
  loc_0040C039: 50                    push eax
  loc_0040C03A: 8B8DCCFEFFFF          mov ecx, var_134
  loc_0040C040: 51                    push ecx
  loc_0040C041: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040C047: 898574FEFFFF          mov var_18C, eax
  loc_0040C04D: EB0A                  jmp 0040C059h
  loc_0040C04F: C78574FEFFFF00000000  mov var_18C, 00000000h
  loc_0040C059: C745FC0B000000        mov var_4, 0000000Bh
  loc_0040C060: 8B1524E04000          mov edx, [0040E024h]
  loc_0040C066: 8955D8                mov var_28, edx
  loc_0040C069: 683AC14000            push 0040C13Ah ; "䖋诘襤" & Chr(13)
  loc_0040C06E: E9BD000000            jmp 0040C130h
  loc_0040C073: 8D8578FFFFFF          lea eax, var_88
  loc_0040C079: 50                    push eax
  loc_0040C07A: 8D8D7CFFFFFF          lea ecx, var_84
  loc_0040C080: 51                    push ecx
  loc_0040C081: 8D5580                lea edx, var_80
  loc_0040C084: 52                    push edx
  loc_0040C085: 8D4584                lea eax, var_7C
  loc_0040C088: 50                    push eax
  loc_0040C089: 8D4D88                lea ecx, var_78
  loc_0040C08C: 51                    push ecx
  loc_0040C08D: 8D558C                lea edx, var_74
  loc_0040C090: 52                    push edx
  loc_0040C091: 8D4590                lea eax, var_70
  loc_0040C094: 50                    push eax
  loc_0040C095: 8D4D94                lea ecx, var_6C
  loc_0040C098: 51                    push ecx
  loc_0040C099: 8D5598                lea edx, var_68
  loc_0040C09C: 52                    push edx
  loc_0040C09D: 8D459C                lea eax, var_64
  loc_0040C0A0: 50                    push eax
  loc_0040C0A1: 8D4DA0                lea ecx, var_60
  loc_0040C0A4: 51                    push ecx
  loc_0040C0A5: 8D55A4                lea edx, var_5C
  loc_0040C0A8: 52                    push edx
  loc_0040C0A9: 8D45A8                lea eax, var_58
  loc_0040C0AC: 50                    push eax
  loc_0040C0AD: 8D4DAC                lea ecx, var_54
  loc_0040C0B0: 51                    push ecx
  loc_0040C0B1: 8D55B0                lea edx, var_50
  loc_0040C0B4: 52                    push edx
  loc_0040C0B5: 8D45B4                lea eax, var_4C
  loc_0040C0B8: 50                    push eax
  loc_0040C0B9: 8D4DB8                lea ecx, var_48
  loc_0040C0BC: 51                    push ecx
  loc_0040C0BD: 8D55BC                lea edx, var_44
  loc_0040C0C0: 52                    push edx
  loc_0040C0C1: 8D45C0                lea eax, var_40
  loc_0040C0C4: 50                    push eax
  loc_0040C0C5: 8D4DC4                lea ecx, var_3C
  loc_0040C0C8: 51                    push ecx
  loc_0040C0C9: 8D55C8                lea edx, var_38
  loc_0040C0CC: 52                    push edx
  loc_0040C0CD: 8D45CC                lea eax, var_34
  loc_0040C0D0: 50                    push eax
  loc_0040C0D1: 8D4DD0                lea ecx, var_30
  loc_0040C0D4: 51                    push ecx
  loc_0040C0D5: 6A17                  push 00000017h
  loc_0040C0D7: FF1570114000          call [00401170h] ; __vbaFreeStrList
  loc_0040C0DD: 83C460                add esp, 00000060h
  loc_0040C0E0: 8D956CFFFFFF          lea edx, var_94
  loc_0040C0E6: 52                    push edx
  loc_0040C0E7: 8D8570FFFFFF          lea eax, var_90
  loc_0040C0ED: 50                    push eax
  loc_0040C0EE: 8D8D74FFFFFF          lea ecx, var_8C
  loc_0040C0F4: 51                    push ecx
  loc_0040C0F5: 6A03                  push 00000003h
  loc_0040C0F7: FF1534104000          call [00401034h] ; __vbaFreeObjList
  loc_0040C0FD: 83C410                add esp, 00000010h
  loc_0040C100: 8D953CFFFFFF          lea edx, var_C4
  loc_0040C106: 52                    push edx
  loc_0040C107: 8D854CFFFFFF          lea eax, var_B4
  loc_0040C10D: 50                    push eax
  loc_0040C10E: 8D8D5CFFFFFF          lea ecx, var_A4
  loc_0040C114: 51                    push ecx
  loc_0040C115: 6A03                  push 00000003h
  loc_0040C117: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_0040C11D: 83C410                add esp, 00000010h
  loc_0040C120: 8D9538FFFFFF          lea edx, var_C8
  loc_0040C126: 52                    push edx
  loc_0040C127: 6A00                  push 00000000h
  loc_0040C129: FF1568104000          call [00401068h] ; __vbaAryDestruct
  loc_0040C12F: C3                    ret
  loc_0040C130: 8D4DD4                lea ecx, var_2C
  loc_0040C133: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040C139: C3                    ret
  loc_0040C13A: 8B45D8                mov eax, var_28
  loc_0040C13D: 8B4DE0                mov ecx, var_20
  loc_0040C140: 64890D00000000        mov fs:[00000000h], ecx
  loc_0040C147: 5F                    pop edi
  loc_0040C148: 5E                    pop esi
  loc_0040C149: 5B                    pop ebx
  loc_0040C14A: 8BE5                  mov esp, ebp
  loc_0040C14C: 5D                    pop ebp
  loc_0040C14D: C20800                retn 0008h
End Sub

Private Sub Proc_1_1_40C150() '40C150
  loc_0040C150: 55                    push ebp
  loc_0040C151: 8BEC                  mov ebp, esp
  loc_0040C153: 83EC0C                sub esp, 0000000Ch
  loc_0040C156: 68B61A4000            push 00401AB6h ; __vbaExceptHandler
  loc_0040C15B: 64A100000000          mov eax, fs:[00000000h]
  loc_0040C161: 50                    push eax
  loc_0040C162: 64892500000000        mov fs:[00000000h], esp
  loc_0040C169: 83EC38                sub esp, 00000038h
  loc_0040C16C: 53                    push ebx
  loc_0040C16D: 56                    push esi
  loc_0040C16E: 57                    push edi
  loc_0040C16F: 8965F4                mov var_C, esp
  loc_0040C172: C745F8101A4000        mov var_8, 00401A10h
  loc_0040C179: 8B1D40114000          mov ebx, [00401140h] ; rtcBstrFromAnsi
  loc_0040C17F: 33FF                  xor edi, edi
  loc_0040C181: 57                    push edi
  loc_0040C182: 897DE8                mov var_18, edi
  loc_0040C185: 897DE4                mov var_1C, edi
  loc_0040C188: 897DE0                mov var_20, edi
  loc_0040C18B: 897DD0                mov var_30, edi
  loc_0040C18E: 897DC0                mov var_40, edi
  loc_0040C191: 897DBC                mov var_44, edi
  loc_0040C194: FFD3                  call ebx
  loc_0040C196: 8945D8                mov var_28, eax
  loc_0040C199: 8D45D0                lea eax, var_30
  loc_0040C19C: 50                    push eax
  loc_0040C19D: 8D4DC0                lea ecx, var_40
  loc_0040C1A0: 68FF000000            push 000000FFh
  loc_0040C1A5: 51                    push ecx
  loc_0040C1A6: C745D008000000        mov var_30, 00000008h
  loc_0040C1AD: FF151C114000          call [0040111Ch] ; rtcStringVar
  loc_0040C1B3: 8D55C0                lea edx, var_40
  loc_0040C1B6: 52                    push edx
  loc_0040C1B7: FF1524104000          call [00401024h] ; __vbaStrVarMove
  loc_0040C1BD: 8B35AC114000          mov esi, [004011ACh] ; __vbaStrMove
  loc_0040C1C3: 8BD0                  mov edx, eax
  loc_0040C1C5: 8D4DE8                lea ecx, var_18
  loc_0040C1C8: FFD6                  call __vbaStrMove
  loc_0040C1CA: 8D45C0                lea eax, var_40
  loc_0040C1CD: 8D4DD0                lea ecx, var_30
  loc_0040C1D0: 50                    push eax
  loc_0040C1D1: 51                    push ecx
  loc_0040C1D2: 6A02                  push 00000002h
  loc_0040C1D4: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_0040C1DA: 8B45E8                mov eax, var_18
  loc_0040C1DD: 83C40C                add esp, 0000000Ch
  loc_0040C1E0: 8D55BC                lea edx, var_44
  loc_0040C1E3: 8D4DE0                lea ecx, var_20
  loc_0040C1E6: 52                    push edx
  loc_0040C1E7: 50                    push eax
  loc_0040C1E8: 51                    push ecx
  loc_0040C1E9: C745BCFF000000        mov var_44, 000000FFh
  loc_0040C1F0: FF1590114000          call [00401190h] ; __vbaStrToAnsi
  loc_0040C1F6: 50                    push eax
  loc_0040C1F7: E88C82FFFF            call 00404488h ; GetComputerName(%x1e, %x2e)
  loc_0040C1FC: FF1554104000          call [00401054h] ; __vbaSetSystemError
  loc_0040C202: 8B55E0                mov edx, var_20
  loc_0040C205: 8D45E8                lea eax, var_18
  loc_0040C208: 52                    push edx
  loc_0040C209: 50                    push eax
  loc_0040C20A: FF150C114000          call [0040110Ch] ; __vbaStrToUnicode
  loc_0040C210: 8D4DE0                lea ecx, var_20
  loc_0040C213: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040C219: 8B4DE8                mov ecx, var_18
  loc_0040C21C: 6A01                  push 00000001h
  loc_0040C21E: 51                    push ecx
  loc_0040C21F: 57                    push edi
  loc_0040C220: FFD3                  call ebx
  loc_0040C222: 8BD0                  mov edx, eax
  loc_0040C224: 8D4DE0                lea ecx, var_20
  loc_0040C227: FFD6                  call __vbaStrMove
  loc_0040C229: 50                    push eax
  loc_0040C22A: 57                    push edi
  loc_0040C22B: FF1558114000          call [00401158h] ; __vbaInStr
  loc_0040C231: 8B55E8                mov edx, var_18
  loc_0040C234: 83E801                sub eax, 00000001h
  loc_0040C237: 7075                  jo 0040C2AEh
  loc_0040C239: 50                    push eax
  loc_0040C23A: 52                    push edx
  loc_0040C23B: FF1598114000          call [00401198h] ; rtcLeftCharBstr
  loc_0040C241: 8BD0                  mov edx, eax
  loc_0040C243: 8D4DE8                lea ecx, var_18
  loc_0040C246: FFD6                  call __vbaStrMove
  loc_0040C248: 8D4DE0                lea ecx, var_20
  loc_0040C24B: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040C251: 8B55E8                mov edx, var_18
  loc_0040C254: 8D4DE4                lea ecx, var_1C
  loc_0040C257: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040C25D: 689AC24000            push 0040C29Ah ; "䶋诬幟襤" & Chr(13)
  loc_0040C262: EB2C                  jmp 0040C290h
  loc_0040C264: F645FC04              test var_4, 04h
  loc_0040C268: 7409                  jz 0040C273h
  loc_0040C26A: 8D4DE4                lea ecx, var_1C
  loc_0040C26D: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040C273: 8D4DE0                lea ecx, var_20
  loc_0040C276: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040C27C: 8D45C0                lea eax, var_40
  loc_0040C27F: 8D4DD0                lea ecx, var_30
  loc_0040C282: 50                    push eax
  loc_0040C283: 51                    push ecx
  loc_0040C284: 6A02                  push 00000002h
  loc_0040C286: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_0040C28C: 83C40C                add esp, 0000000Ch
  loc_0040C28F: C3                    ret
  loc_0040C290: 8D4DE8                lea ecx, var_18
  loc_0040C293: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040C299: C3                    ret
  loc_0040C29A: 8B4DEC                mov ecx, var_14
  loc_0040C29D: 8B45E4                mov eax, var_1C
  loc_0040C2A0: 5F                    pop edi
  loc_0040C2A1: 5E                    pop esi
  loc_0040C2A2: 64890D00000000        mov fs:[00000000h], ecx
  loc_0040C2A9: 5B                    pop ebx
  loc_0040C2AA: 8BE5                  mov esp, ebp
  loc_0040C2AC: 5D                    pop ebp
  loc_0040C2AD: C3                    ret
End Sub

Private Sub Proc_1_2_40C2C0() '40C2C0
  loc_0040C2C0: 55                    push ebp
  loc_0040C2C1: 8BEC                  mov ebp, esp
  loc_0040C2C3: 83EC0C                sub esp, 0000000Ch
  loc_0040C2C6: 68B61A4000            push 00401AB6h ; __vbaExceptHandler
  loc_0040C2CB: 64A100000000          mov eax, fs:[00000000h]
  loc_0040C2D1: 50                    push eax
  loc_0040C2D2: 64892500000000        mov fs:[00000000h], esp
  loc_0040C2D9: 81ECC8000000          sub esp, 000000C8h
  loc_0040C2DF: 53                    push ebx
  loc_0040C2E0: 56                    push esi
  loc_0040C2E1: 57                    push edi
  loc_0040C2E2: 8965F4                mov var_C, esp
  loc_0040C2E5: C745F8201A4000        mov var_8, 00401A20h
  loc_0040C2EC: 33FF                  xor edi, edi
  loc_0040C2EE: BAB8464000            mov edx, 004046B8h
  loc_0040C2F3: 8D4DE4                lea ecx, var_1C
  loc_0040C2F6: 897DE8                mov var_18, edi
  loc_0040C2F9: 897DE4                mov var_1C, edi
  loc_0040C2FC: 897DD4                mov var_2C, edi
  loc_0040C2FF: 897DC4                mov var_3C, edi
  loc_0040C302: 897DC0                mov var_40, edi
  loc_0040C305: 897DBC                mov var_44, edi
  loc_0040C308: 897DB8                mov var_48, edi
  loc_0040C30B: 897DA8                mov var_58, edi
  loc_0040C30E: 897D98                mov var_68, edi
  loc_0040C311: 897D88                mov var_78, edi
  loc_0040C314: 89BD78FFFFFF          mov var_88, edi
  loc_0040C31A: 89BD68FFFFFF          mov var_98, edi
  loc_0040C320: 89BD58FFFFFF          mov var_A8, edi
  loc_0040C326: 89BD48FFFFFF          mov var_B8, edi
  loc_0040C32C: FF1564114000          call [00401164h] ; __vbaStrCopy
  loc_0040C332: 393DCCE34000          cmp [0040E3CCh], edi
  loc_0040C338: 7510                  jnz 0040C34Ah
  loc_0040C33A: 68CCE34000            push 0040E3CCh
  loc_0040C33F: 6834454000            push 00404534h
  loc_0040C344: FF1554114000          call [00401154h] ; __vbaNew2
  loc_0040C34A: 8B35CCE34000          mov esi, [0040E3CCh]
  loc_0040C350: 8D4DB8                lea ecx, var_48
  loc_0040C353: 51                    push ecx
  loc_0040C354: 56                    push esi
  loc_0040C355: 8B06                  mov eax, [esi]
  loc_0040C357: FF5014                call [eax+00000014h]
  loc_0040C35A: 3BC7                  cmp eax, edi
  loc_0040C35C: DBE2                  fnclex
  loc_0040C35E: 7D0F                  jge 0040C36Fh
  loc_0040C360: 6A14                  push 00000014h
  loc_0040C362: 6824454000            push 00404524h
  loc_0040C367: 56                    push esi
  loc_0040C368: 50                    push eax
  loc_0040C369: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040C36F: 8B45B8                mov eax, var_48
  loc_0040C372: 8D4DBC                lea ecx, var_44
  loc_0040C375: 51                    push ecx
  loc_0040C376: 50                    push eax
  loc_0040C377: 8B10                  mov edx, [eax]
  loc_0040C379: 8BF0                  mov esi, eax
  loc_0040C37B: FF92E8000000          call [edx+000000E8h]
  loc_0040C381: 3BC7                  cmp eax, edi
  loc_0040C383: DBE2                  fnclex
  loc_0040C385: 7D12                  jge 0040C399h
  loc_0040C387: 68E8000000            push 000000E8h
  loc_0040C38C: 6844454000            push 00404544h
  loc_0040C391: 56                    push esi
  loc_0040C392: 50                    push eax
  loc_0040C393: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040C399: 8B55BC                mov edx, var_44
  loc_0040C39C: 52                    push edx
  loc_0040C39D: 68B8464000            push 004046B8h
  loc_0040C3A2: FF15C8104000          call [004010C8h] ; __vbaStrCmp
  loc_0040C3A8: 8B35CC114000          mov esi, [004011CCh] ; __vbaFreeStr
  loc_0040C3AE: 8BF8                  mov edi, eax
  loc_0040C3B0: F7DF                  neg edi
  loc_0040C3B2: 1BFF                  sbb edi, edi
  loc_0040C3B4: 8D4DBC                lea ecx, var_44
  loc_0040C3B7: F7DF                  neg edi
  loc_0040C3B9: F7DF                  neg edi
  loc_0040C3BB: FFD6                  call __vbaFreeStr
  loc_0040C3BD: 8B1DC8114000          mov ebx, [004011C8h] ; __vbaFreeObj
  loc_0040C3C3: 8D4DB8                lea ecx, var_48
  loc_0040C3C6: FFD3                  call ebx
  loc_0040C3C8: 6685FF                test di, di
  loc_0040C3CB: 0F84D6020000          jz 0040C6A7h
  loc_0040C3D1: A1CCE34000            mov eax, [0040E3CCh]
  loc_0040C3D6: 85C0                  test eax, eax
  loc_0040C3D8: 7510                  jnz 0040C3EAh
  loc_0040C3DA: 68CCE34000            push 0040E3CCh
  loc_0040C3DF: 6834454000            push 00404534h
  loc_0040C3E4: FF1554114000          call [00401154h] ; __vbaNew2
  loc_0040C3EA: 8B3DCCE34000          mov edi, [0040E3CCh]
  loc_0040C3F0: 8D4DB8                lea ecx, var_48
  loc_0040C3F3: 51                    push ecx
  loc_0040C3F4: 57                    push edi
  loc_0040C3F5: 8B07                  mov eax, [edi]
  loc_0040C3F7: FF5014                call [eax+00000014h]
  loc_0040C3FA: 85C0                  test eax, eax
  loc_0040C3FC: DBE2                  fnclex
  loc_0040C3FE: 7D0F                  jge 0040C40Fh
  loc_0040C400: 6A14                  push 00000014h
  loc_0040C402: 6824454000            push 00404524h
  loc_0040C407: 57                    push edi
  loc_0040C408: 50                    push eax
  loc_0040C409: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040C40F: 8B45B8                mov eax, var_48
  loc_0040C412: 8D4DBC                lea ecx, var_44
  loc_0040C415: 51                    push ecx
  loc_0040C416: 50                    push eax
  loc_0040C417: 8B10                  mov edx, [eax]
  loc_0040C419: 8BF8                  mov edi, eax
  loc_0040C41B: FF92E8000000          call [edx+000000E8h]
  loc_0040C421: 85C0                  test eax, eax
  loc_0040C423: DBE2                  fnclex
  loc_0040C425: 7D12                  jge 0040C439h
  loc_0040C427: 68E8000000            push 000000E8h
  loc_0040C42C: 6844454000            push 00404544h
  loc_0040C431: 57                    push edi
  loc_0040C432: 50                    push eax
  loc_0040C433: FF1558104000          call [00401058h] ; __vbaHresultCheckObj
  loc_0040C439: 8D9568FFFFFF          lea edx, var_98
  loc_0040C43F: 8D4DA8                lea ecx, var_58
  loc_0040C442: C78570FFFFFFC0414000  mov var_90, 004041C0h
  loc_0040C44C: C78568FFFFFF08000000  mov var_98, 00000008h
  loc_0040C456: FF1594114000          call [00401194h] ; __vbaVarDup
  loc_0040C45C: 8B45BC                mov eax, var_44
  loc_0040C45F: 6A00                  push 00000000h
  loc_0040C461: 8D55A8                lea edx, var_58
  loc_0040C464: 6AFF                  push FFFFFFFFh
  loc_0040C466: 52                    push edx
  loc_0040C467: 8D4D98                lea ecx, var_68
  loc_0040C46A: 50                    push eax
  loc_0040C46B: 51                    push ecx
  loc_0040C46C: FF1500114000          call [00401100h] ; rtcSplit
  loc_0040C472: 8D5598                lea edx, var_68
  loc_0040C475: 8D4DC4                lea ecx, var_3C
  loc_0040C478: FF1518104000          call [00401018h] ; __vbaVarMove
  loc_0040C47E: 8D4DBC                lea ecx, var_44
  loc_0040C481: FFD6                  call __vbaFreeStr
  loc_0040C483: 8D4DB8                lea ecx, var_48
  loc_0040C486: FFD3                  call ebx
  loc_0040C488: 8D4DA8                lea ecx, var_58
  loc_0040C48B: FF1520104000          call [00401020h] ; __vbaFreeVar
  loc_0040C491: 8B3D94104000          mov edi, [00401094h] ; __vbaRefVarAry
  loc_0040C497: 8D55C4                lea edx, var_3C
  loc_0040C49A: 52                    push edx
  loc_0040C49B: FFD7                  call edi
  loc_0040C49D: 8B00                  mov eax, [eax]
  loc_0040C49F: 50                    push eax
  loc_0040C4A0: 6A01                  push 00000001h
  loc_0040C4A2: FF1530114000          call [00401130h] ; __vbaUbound
  loc_0040C4A8: 8B1DD4104000          mov ebx, [004010D4h] ; __vbaI2I4
  loc_0040C4AE: 8BC8                  mov ecx, eax
  loc_0040C4B0: FFD3                  call ebx
  loc_0040C4B2: 8D4DC4                lea ecx, var_3C
  loc_0040C4B5: 89852CFFFFFF          mov var_D4, eax
  loc_0040C4BB: 51                    push ecx
  loc_0040C4BC: FFD7                  call edi
  loc_0040C4BE: 8B10                  mov edx, [eax]
  loc_0040C4C0: 52                    push edx
  loc_0040C4C1: 6A01                  push 00000001h
  loc_0040C4C3: FF15DC104000          call [004010DCh] ; __vbaLbound
  loc_0040C4C9: 8BC8                  mov ecx, eax
  loc_0040C4CB: FFD3                  call ebx
  loc_0040C4CD: 8B3D2C104000          mov edi, [0040102Ch] ; __vbaFreeVarList
  loc_0040C4D3: 8B1DC4104000          mov ebx, [004010C4h] ; rtcUpperCaseVar
  loc_0040C4D9: 8945E8                mov var_18, eax
  loc_0040C4DC: 663B852CFFFFFF        cmp ax, var_D4
  loc_0040C4E3: 0F8FBE010000          jg 0040C6A7h
  loc_0040C4E9: 83EC10                sub esp, 00000010h
  loc_0040C4EC: B902400000            mov ecx, 00004002h
  loc_0040C4F1: 8BD4                  mov edx, esp
  loc_0040C4F3: 898D68FFFFFF          mov var_98, ecx
  loc_0040C4F9: 8D45E8                lea eax, var_18
  loc_0040C4FC: 6A01                  push 00000001h
  loc_0040C4FE: 890A                  mov [edx], ecx
  loc_0040C500: 8B8D6CFFFFFF          mov ecx, var_94
  loc_0040C506: 898570FFFFFF          mov var_90, eax
  loc_0040C50C: 894A04                mov [edx+00000004h], ecx
  loc_0040C50F: 8D4DC4                lea ecx, var_3C
  loc_0040C512: 51                    push ecx
  loc_0040C513: 894208                mov [edx+00000008h], eax
  loc_0040C516: 8B8574FFFFFF          mov eax, var_8C
  loc_0040C51C: 89420C                mov [edx+0000000Ch], eax
  loc_0040C51F: 8D55A8                lea edx, var_58
  loc_0040C522: 52                    push edx
  loc_0040C523: FF1590104000          call [00401090h] ; __vbaVarIndexLoad
  loc_0040C529: 83C41C                add esp, 0000001Ch
  loc_0040C52C: 8D9558FFFFFF          lea edx, var_A8
  loc_0040C532: 8D4D98                lea ecx, var_68
  loc_0040C535: C78560FFFFFF4C524000  mov var_A0, 0040524Ch
  loc_0040C53F: C78558FFFFFF08000000  mov var_A8, 00000008h
  loc_0040C549: FF1594114000          call [00401194h] ; __vbaVarDup
  loc_0040C54F: 6A00                  push 00000000h
  loc_0040C551: 8D4598                lea eax, var_68
  loc_0040C554: 6AFF                  push FFFFFFFFh
  loc_0040C556: 8D4DA8                lea ecx, var_58
  loc_0040C559: 50                    push eax
  loc_0040C55A: 8D55BC                lea edx, var_44
  loc_0040C55D: 51                    push ecx
  loc_0040C55E: 52                    push edx
  loc_0040C55F: FF1534114000          call [00401134h] ; __vbaStrVarVal
  loc_0040C565: 50                    push eax
  loc_0040C566: 8D4588                lea eax, var_78
  loc_0040C569: 50                    push eax
  loc_0040C56A: FF1500114000          call [00401100h] ; rtcSplit
  loc_0040C570: 8D5588                lea edx, var_78
  loc_0040C573: 8D4DD4                lea ecx, var_2C
  loc_0040C576: FF1518104000          call [00401018h] ; __vbaVarMove
  loc_0040C57C: 8D4DBC                lea ecx, var_44
  loc_0040C57F: FFD6                  call __vbaFreeStr
  loc_0040C581: 8D4D98                lea ecx, var_68
  loc_0040C584: 8D55A8                lea edx, var_58
  loc_0040C587: 51                    push ecx
  loc_0040C588: 52                    push edx
  loc_0040C589: 6A02                  push 00000002h
  loc_0040C58B: FFD7                  call edi
  loc_0040C58D: B902000000            mov ecx, 00000002h
  loc_0040C592: 33C0                  xor eax, eax
  loc_0040C594: 51                    push ecx
  loc_0040C595: 898D68FFFFFF          mov var_98, ecx
  loc_0040C59B: 8BD4                  mov edx, esp
  loc_0040C59D: 898570FFFFFF          mov var_90, eax
  loc_0040C5A3: 6A01                  push 00000001h
  loc_0040C5A5: 890A                  mov [edx], ecx
  loc_0040C5A7: 8B8D6CFFFFFF          mov ecx, var_94
  loc_0040C5AD: 894A04                mov [edx+00000004h], ecx
  loc_0040C5B0: 8D4DC0                lea ecx, var_40
  loc_0040C5B3: 51                    push ecx
  loc_0040C5B4: 894208                mov [edx+00000008h], eax
  loc_0040C5B7: 8B8574FFFFFF          mov eax, var_8C
  loc_0040C5BD: 89420C                mov [edx+0000000Ch], eax
  loc_0040C5C0: 8D55D4                lea edx, var_2C
  loc_0040C5C3: 8D45A8                lea eax, var_58
  loc_0040C5C6: 52                    push edx
  loc_0040C5C7: 50                    push eax
  loc_0040C5C8: FF156C104000          call [0040106Ch] ; __vbaVarIndexLoadRefLock
  loc_0040C5CE: 83C420                add esp, 00000020h
  loc_0040C5D1: 8D4D98                lea ecx, var_68
  loc_0040C5D4: 50                    push eax
  loc_0040C5D5: 51                    push ecx
  loc_0040C5D6: FFD3                  call ebx
  loc_0040C5D8: 8D55C0                lea edx, var_40
  loc_0040C5DB: 52                    push edx
  loc_0040C5DC: FF15C0114000          call [004011C0h] ; __vbaAryUnlock
  loc_0040C5E2: 8B4508                mov eax, arg_8
  loc_0040C5E5: 8D8D48FFFFFF          lea ecx, var_B8
  loc_0040C5EB: 898550FFFFFF          mov var_B0, eax
  loc_0040C5F1: C78548FFFFFF08400000  mov var_B8, 00004008h
  loc_0040C5FB: 51                    push ecx
  loc_0040C5FC: 8D5588                lea edx, var_78
  loc_0040C5FF: 52                    push edx
  loc_0040C600: FFD3                  call ebx
  loc_0040C602: 8D4598                lea eax, var_68
  loc_0040C605: 8D4D88                lea ecx, var_78
  loc_0040C608: 50                    push eax
  loc_0040C609: 51                    push ecx
  loc_0040C60A: FF15D0104000          call [004010D0h] ; __vbaVarTstEq
  loc_0040C610: 8BF0                  mov esi, eax
  loc_0040C612: 8D5588                lea edx, var_78
  loc_0040C615: 8D4598                lea eax, var_68
  loc_0040C618: 52                    push edx
  loc_0040C619: 8D4DA8                lea ecx, var_58
  loc_0040C61C: 50                    push eax
  loc_0040C61D: 51                    push ecx
  loc_0040C61E: 6A03                  push 00000003h
  loc_0040C620: FFD7                  call edi
  loc_0040C622: 83C410                add esp, 00000010h
  loc_0040C625: 6685F6                test si, si
  loc_0040C628: 7460                  jz 0040C68Ah
  loc_0040C62A: 83EC10                sub esp, 00000010h
  loc_0040C62D: B902000000            mov ecx, 00000002h
  loc_0040C632: 8BD4                  mov edx, esp
  loc_0040C634: 898D68FFFFFF          mov var_98, ecx
  loc_0040C63A: B801000000            mov eax, 00000001h
  loc_0040C63F: 6A01                  push 00000001h
  loc_0040C641: 890A                  mov [edx], ecx
  loc_0040C643: 8B8D6CFFFFFF          mov ecx, var_94
  loc_0040C649: 898570FFFFFF          mov var_90, eax
  loc_0040C64F: 894A04                mov [edx+00000004h], ecx
  loc_0040C652: 8D4DD4                lea ecx, var_2C
  loc_0040C655: 51                    push ecx
  loc_0040C656: 894208                mov [edx+00000008h], eax
  loc_0040C659: 8B8574FFFFFF          mov eax, var_8C
  loc_0040C65F: 89420C                mov [edx+0000000Ch], eax
  loc_0040C662: 8D55A8                lea edx, var_58
  loc_0040C665: 52                    push edx
  loc_0040C666: FF1590104000          call [00401090h] ; __vbaVarIndexLoad
  loc_0040C66C: 83C41C                add esp, 0000001Ch
  loc_0040C66F: 50                    push eax
  loc_0040C670: FF1524104000          call [00401024h] ; __vbaStrVarMove
  loc_0040C676: 8BD0                  mov edx, eax
  loc_0040C678: 8D4DE4                lea ecx, var_1C
  loc_0040C67B: FF15AC114000          call [004011ACh] ; __vbaStrMove
  loc_0040C681: 8D4DA8                lea ecx, var_58
  loc_0040C684: FF1520104000          call [00401020h] ; __vbaFreeVar
  loc_0040C68A: 8B35CC114000          mov esi, [004011CCh] ; __vbaFreeStr
  loc_0040C690: B801000000            mov eax, 00000001h
  loc_0040C695: 660345E8              add ax, var_18
  loc_0040C699: 0F8080000000          jo 0040C71Fh
  loc_0040C69F: 8945E8                mov var_18, eax
  loc_0040C6A2: E935FEFFFF            jmp 0040C4DCh
  loc_0040C6A7: 6809C74000            push 0040C709h ; "䶋诬幟襤" & Chr(13)
  loc_0040C6AC: EB4A                  jmp 0040C6F8h
  loc_0040C6AE: F645FC04              test var_4, 04h
  loc_0040C6B2: 7409                  jz 0040C6BDh
  loc_0040C6B4: 8D4DE4                lea ecx, var_1C
  loc_0040C6B7: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040C6BD: 8D45C0                lea eax, var_40
  loc_0040C6C0: 50                    push eax
  loc_0040C6C1: FF15C0114000          call [004011C0h] ; __vbaAryUnlock
  loc_0040C6C7: 8D4DBC                lea ecx, var_44
  loc_0040C6CA: FF15CC114000          call [004011CCh] ; __vbaFreeStr
  loc_0040C6D0: 8D4DB8                lea ecx, var_48
  loc_0040C6D3: FF15C8114000          call [004011C8h] ; __vbaFreeObj
  loc_0040C6D9: 8D8D78FFFFFF          lea ecx, var_88
  loc_0040C6DF: 8D5588                lea edx, var_78
  loc_0040C6E2: 51                    push ecx
  loc_0040C6E3: 8D4598                lea eax, var_68
  loc_0040C6E6: 52                    push edx
  loc_0040C6E7: 8D4DA8                lea ecx, var_58
  loc_0040C6EA: 50                    push eax
  loc_0040C6EB: 51                    push ecx
  loc_0040C6EC: 6A04                  push 00000004h
  loc_0040C6EE: FF152C104000          call [0040102Ch] ; __vbaFreeVarList
  loc_0040C6F4: 83C414                add esp, 00000014h
  loc_0040C6F7: C3                    ret
  loc_0040C6F8: 8B3520104000          mov esi, [00401020h] ; __vbaFreeVar
  loc_0040C6FE: 8D4DD4                lea ecx, var_2C
  loc_0040C701: FFD6                  call __vbaFreeVar
  loc_0040C703: 8D4DC4                lea ecx, var_3C
  loc_0040C706: FFD6                  call __vbaFreeVar
  loc_0040C708: C3                    ret
  loc_0040C709: 8B4DEC                mov ecx, var_14
  loc_0040C70C: 8B45E4                mov eax, var_1C
  loc_0040C70F: 5F                    pop edi
  loc_0040C710: 5E                    pop esi
  loc_0040C711: 64890D00000000        mov fs:[00000000h], ecx
  loc_0040C718: 5B                    pop ebx
  loc_0040C719: 8BE5                  mov esp, ebp
  loc_0040C71B: 5D                    pop ebp
  loc_0040C71C: C20400                retn 0004h
End Sub
