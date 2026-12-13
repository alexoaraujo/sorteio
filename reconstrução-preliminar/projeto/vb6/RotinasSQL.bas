
Private Sub Proc_3_0_481A90() '481A90
  loc_00481A90: push ebp
  loc_00481A91: mov ebp, esp
  loc_00481A93: sub esp, 00000018h
  loc_00481A96: push 0040C696h ; __vbaExceptHandler
  loc_00481A9B: mov eax, fs:[00000000h]
  loc_00481AA1: push eax
  loc_00481AA2: mov fs:[00000000h], esp
  loc_00481AA9: mov eax, 00000198h
  loc_00481AAE: call 0040C690h ; __vbaChkstk
  loc_00481AB3: push ebx
  loc_00481AB4: push esi
  loc_00481AB5: push edi
  loc_00481AB6: mov var_18, esp
  loc_00481AB9: mov var_14, 00402218h
  loc_00481AC0: mov var_10, 00000000h
  loc_00481AC7: mov var_C, 00000000h
  loc_00481ACE: mov var_4, 00000001h
  loc_00481AD5: mov var_4, 00000002h
  loc_00481ADC: push 00000001h
  loc_00481ADE: call [004010F8h] ; __vbaOnError
  loc_00481AE4: mov var_4, 00000004h
  loc_00481AEB: push FFFFFFFFh
  loc_00481AED: call [004010F8h] ; __vbaOnError
  loc_00481AF3: mov var_4, 00000007h
  loc_00481AFA: mov eax, arg_8
  loc_00481AFD: mov ecx, [eax]
  loc_00481AFF: mov var_110, ecx
  loc_00481B05: lea edx, var_34
  loc_00481B08: push edx
  loc_00481B09: mov eax, var_110
  loc_00481B0F: mov ecx, [eax]
  loc_00481B11: mov edx, var_110
  loc_00481B17: push edx
  loc_00481B18: call [ecx+00000218h]
  loc_00481B1E: fnclex
  loc_00481B20: mov var_114, eax
  loc_00481B26: cmp var_114, 00000000h
  loc_00481B2D: jge 00481B55h
  loc_00481B2F: push 00000218h
  loc_00481B34: push 00418928h
  loc_00481B39: mov eax, var_110
  loc_00481B3F: push eax
  loc_00481B40: mov ecx, var_114
  loc_00481B46: push ecx
  loc_00481B47: call [004010A8h] ; __vbaHresultCheckObj
  loc_00481B4D: mov var_174, eax
  loc_00481B53: jmp 00481B5Fh
  loc_00481B55: mov var_174, 00000000h
  loc_00481B5F: mov edx, var_34
  loc_00481B62: mov var_150, edx
  loc_00481B68: mov var_34, 00000000h
  loc_00481B6F: mov eax, var_150
  loc_00481B75: push eax
  loc_00481B76: lea ecx, var_120
  loc_00481B7C: push ecx
  loc_00481B7D: call [004010FCh] ; __vbaObjSet
  loc_00481B83: push eax
  loc_00481B84: lea edx, var_24
  loc_00481B87: push edx
  loc_00481B88: lea eax, var_124
  loc_00481B8E: push eax
  loc_00481B8F: push 0041A20Ch
  loc_00481B94: call [004010DCh] ; __vbaForEachCollObj
  loc_00481B9A: mov var_14C, eax
  loc_00481BA0: jmp 004830FEh
  loc_00481BA5: mov var_4, 00000009h
  loc_00481BAC: push 00000000h
  loc_00481BAE: push 0041A21Ch ; "Tag"
  loc_00481BB3: mov ecx, var_24
  loc_00481BB6: push ecx
  loc_00481BB7: lea edx, var_48
  loc_00481BBA: push edx
  loc_00481BBB: call [0040133Ch] ; __vbaLateMemCallLd
  loc_00481BC1: add esp, 00000010h
  loc_00481BC4: push eax
  loc_00481BC5: lea eax, var_58
  loc_00481BC8: push eax
  loc_00481BC9: call [00401184h] ; rtcUpperCaseVar
  loc_00481BCF: mov var_D0, 0041A228h ; "ISGDATA"
  loc_00481BD9: mov var_D8, 00000008h
  loc_00481BE3: mov var_E0, 00000000h
  loc_00481BED: mov var_E8, 00008002h
  loc_00481BF7: push 00000001h
  loc_00481BF9: lea ecx, var_58
  loc_00481BFC: push ecx
  loc_00481BFD: lea edx, var_D8
  loc_00481C03: push edx
  loc_00481C04: push 00000001h
  loc_00481C06: lea eax, var_68
  loc_00481C09: push eax
  loc_00481C0A: call [00401260h] ; __vbaInStrVar
  loc_00481C10: push eax
  loc_00481C11: lea ecx, var_E8
  loc_00481C17: push ecx
  loc_00481C18: call [004012CCh] ; __vbaVarTextTstGt
  loc_00481C1E: mov var_110, ax
  loc_00481C25: lea edx, var_68
  loc_00481C28: push edx
  loc_00481C29: lea eax, var_58
  loc_00481C2C: push eax
  loc_00481C2D: lea ecx, var_48
  loc_00481C30: push ecx
  loc_00481C31: push 00000003h
  loc_00481C33: call [0040104Ch] ; __vbaFreeVarList
  loc_00481C39: add esp, 00000010h
  loc_00481C3C: movsx edx, var_110
  loc_00481C43: test edx, edx
  loc_00481C45: jz 00481D1Eh
  loc_00481C4B: mov var_4, 0000000Bh
  loc_00481C52: mov eax, [004DC0ACh]
  loc_00481C57: mov var_D0, eax
  loc_00481C5D: mov var_D8, 00000008h
  loc_00481C67: mov eax, 00000010h
  loc_00481C6C: call 0040C690h ; __vbaChkstk
  loc_00481C71: mov ecx, esp
  loc_00481C73: mov edx, var_D8
  loc_00481C79: mov [ecx], edx
  loc_00481C7B: mov eax, var_D4
  loc_00481C81: mov [ecx+00000004h], eax
  loc_00481C84: mov edx, var_D0
  loc_00481C8A: mov [ecx+00000008h], edx
  loc_00481C8D: mov eax, var_CC
  loc_00481C93: mov [ecx+0000000Ch], eax
  loc_00481C96: push 0041A238h ; "ConnectionOptions"
  loc_00481C9B: mov ecx, var_24
  loc_00481C9E: push ecx
  loc_00481C9F: call [004010CCh] ; __vbaLateMemSt
  loc_00481CA5: mov var_4, 0000000Dh
  loc_00481CAC: mov var_D0, FFFFFFFFh
  loc_00481CB6: mov var_D8, 0000000Bh
  loc_00481CC0: mov eax, 00000010h
  loc_00481CC5: call 0040C690h ; __vbaChkstk
  loc_00481CCA: mov edx, esp
  loc_00481CCC: mov eax, var_D8
  loc_00481CD2: mov [edx], eax
  loc_00481CD4: mov ecx, var_D4
  loc_00481CDA: mov [edx+00000004h], ecx
  loc_00481CDD: mov eax, var_D0
  loc_00481CE3: mov [edx+00000008h], eax
  loc_00481CE6: mov ecx, var_CC
  loc_00481CEC: mov [edx+0000000Ch], ecx
  loc_00481CEF: push 0041A25Ch ; "DataSpecificationChanged"
  loc_00481CF4: mov edx, var_24
  loc_00481CF7: push edx
  loc_00481CF8: call [004010CCh] ; __vbaLateMemSt
  loc_00481CFE: mov var_4, 0000000Fh
  loc_00481D05: push 00000000h
  loc_00481D07: push 0041A290h ; "Refresh"
  loc_00481D0C: mov eax, var_24
  loc_00481D0F: push eax
  loc_00481D10: call [00401300h] ; __vbaLateMemCall
  loc_00481D16: add esp, 0000000Ch
  loc_00481D19: jmp 004830DBh
  loc_00481D1E: mov var_4, 00000011h
  loc_00481D25: push 00000000h
  loc_00481D27: push 0041A21Ch ; "Tag"
  loc_00481D2C: mov ecx, var_24
  loc_00481D2F: push ecx
  loc_00481D30: lea edx, var_48
  loc_00481D33: push edx
  loc_00481D34: call [0040133Ch] ; __vbaLateMemCallLd
  loc_00481D3A: add esp, 00000010h
  loc_00481D3D: push eax
  loc_00481D3E: lea eax, var_58
  loc_00481D41: push eax
  loc_00481D42: call [00401184h] ; rtcUpperCaseVar
  loc_00481D48: mov var_D0, 0041A2A4h ; "TRUEDBGRID"
  loc_00481D52: mov var_D8, 00000008h
  loc_00481D5C: mov var_E0, 00000000h
  loc_00481D66: mov var_E8, 00008002h
  loc_00481D70: push 00000000h
  loc_00481D72: push 0041A21Ch ; "Tag"
  loc_00481D77: mov ecx, var_24
  loc_00481D7A: push ecx
  loc_00481D7B: lea edx, var_88
  loc_00481D81: push edx
  loc_00481D82: call [0040133Ch] ; __vbaLateMemCallLd
  loc_00481D88: add esp, 00000010h
  loc_00481D8B: push eax
  loc_00481D8C: lea eax, var_98
  loc_00481D92: push eax
  loc_00481D93: call [00401184h] ; rtcUpperCaseVar
  loc_00481D99: mov var_F0, 0041A2C0h ; "TDBGRID"
  loc_00481DA3: mov var_F8, 00000008h
  loc_00481DAD: mov var_100, 00000000h
  loc_00481DB7: mov var_108, 00008002h
  loc_00481DC1: push 00000001h
  loc_00481DC3: lea ecx, var_58
  loc_00481DC6: push ecx
  loc_00481DC7: lea edx, var_D8
  loc_00481DCD: push edx
  loc_00481DCE: push 00000001h
  loc_00481DD0: lea eax, var_68
  loc_00481DD3: push eax
  loc_00481DD4: call [00401260h] ; __vbaInStrVar
  loc_00481DDA: push eax
  loc_00481DDB: lea ecx, var_E8
  loc_00481DE1: push ecx
  loc_00481DE2: lea edx, var_78
  loc_00481DE5: push edx
  loc_00481DE6: call [00401078h] ; __vbaVarTextCmpGt
  loc_00481DEC: push eax
  loc_00481DED: push 00000001h
  loc_00481DEF: lea eax, var_98
  loc_00481DF5: push eax
  loc_00481DF6: lea ecx, var_F8
  loc_00481DFC: push ecx
  loc_00481DFD: push 00000001h
  loc_00481DFF: lea edx, var_A8
  loc_00481E05: push edx
  loc_00481E06: call [00401260h] ; __vbaInStrVar
  loc_00481E0C: push eax
  loc_00481E0D: lea eax, var_108
  loc_00481E13: push eax
  loc_00481E14: lea ecx, var_B8
  loc_00481E1A: push ecx
  loc_00481E1B: call [00401078h] ; __vbaVarTextCmpGt
  loc_00481E21: push eax
  loc_00481E22: lea edx, var_C8
  loc_00481E28: push edx
  loc_00481E29: call [004011B4h] ; __vbaVarOr
  loc_00481E2F: push eax
  loc_00481E30: call [0040113Ch] ; __vbaBoolVarNull
  loc_00481E36: mov var_110, ax
  loc_00481E3D: lea eax, var_A8
  loc_00481E43: push eax
  loc_00481E44: lea ecx, var_98
  loc_00481E4A: push ecx
  loc_00481E4B: lea edx, var_88
  loc_00481E51: push edx
  loc_00481E52: lea eax, var_68
  loc_00481E55: push eax
  loc_00481E56: lea ecx, var_58
  loc_00481E59: push ecx
  loc_00481E5A: lea edx, var_48
  loc_00481E5D: push edx
  loc_00481E5E: push 00000006h
  loc_00481E60: call [0040104Ch] ; __vbaFreeVarList
  loc_00481E66: add esp, 0000001Ch
  loc_00481E69: movsx eax, var_110
  loc_00481E70: test eax, eax
  loc_00481E72: jz 00481F81h
  loc_00481E78: mov var_4, 00000013h
  loc_00481E7F: mov ecx, var_24
  loc_00481E82: push ecx
  loc_00481E83: lea edx, var_128
  loc_00481E89: push edx
  loc_00481E8A: call [00401108h] ; __vbaObjSetAddref
  loc_00481E90: mov var_4, 00000015h
  loc_00481E97: mov var_D0, FFFFFFFFh
  loc_00481EA1: mov var_D8, 0000000Bh
  loc_00481EAB: mov eax, 00000010h
  loc_00481EB0: call 0040C690h ; __vbaChkstk
  loc_00481EB5: mov eax, esp
  loc_00481EB7: mov ecx, var_D8
  loc_00481EBD: mov [eax], ecx
  loc_00481EBF: mov edx, var_D4
  loc_00481EC5: mov [eax+00000004h], edx
  loc_00481EC8: mov ecx, var_D0
  loc_00481ECE: mov [eax+00000008h], ecx
  loc_00481ED1: mov edx, var_CC
  loc_00481ED7: mov [eax+0000000Ch], edx
  loc_00481EDA: push 0041A2D0h ; "AlternatingRowStyle"
  loc_00481EDF: mov eax, var_128
  loc_00481EE5: push eax
  loc_00481EE6: call [004010CCh] ; __vbaLateMemSt
  loc_00481EEC: mov var_4, 00000017h
  loc_00481EF3: mov var_D0, 00EDEDDCh
  loc_00481EFD: mov var_D8, 00000003h
  loc_00481F07: mov eax, 00000010h
  loc_00481F0C: call 0040C690h ; __vbaChkstk
  loc_00481F11: mov ecx, esp
  loc_00481F13: mov edx, var_D8
  loc_00481F19: mov [ecx], edx
  loc_00481F1B: mov eax, var_D4
  loc_00481F21: mov [ecx+00000004h], eax
  loc_00481F24: mov edx, var_D0
  loc_00481F2A: mov [ecx+00000008h], edx
  loc_00481F2D: mov eax, var_CC
  loc_00481F33: mov [ecx+0000000Ch], eax
  loc_00481F36: push 0041A314h ; "BackColor"
  loc_00481F3B: push 00000000h
  loc_00481F3D: push 0041A2F8h ; "EvenRowStyle"
  loc_00481F42: mov ecx, var_128
  loc_00481F48: push ecx
  loc_00481F49: lea edx, var_48
  loc_00481F4C: push edx
  loc_00481F4D: call [0040133Ch] ; __vbaLateMemCallLd
  loc_00481F53: add esp, 00000010h
  loc_00481F56: push eax
  loc_00481F57: call [004011B8h] ; __vbaVarLateMemSt
  loc_00481F5D: lea ecx, var_48
  loc_00481F60: call [00401034h] ; __vbaFreeVar
  loc_00481F66: mov var_4, 00000019h
  loc_00481F6D: push 00000000h
  loc_00481F6F: lea eax, var_128
  loc_00481F75: push eax
  loc_00481F76: call [00401108h] ; __vbaObjSetAddref
  loc_00481F7C: jmp 004830DBh
  loc_00481F81: mov var_4, 0000001Bh
  loc_00481F88: push 0041A1C0h
  loc_00481F8D: mov ecx, var_24
  loc_00481F90: push ecx
  loc_00481F91: call [00401274h] ; __vbaCheckType
  loc_00481F97: movsx edx, ax
  loc_00481F9A: test edx, edx
  loc_00481F9C: jz 00481FF4h
  loc_00481F9E: mov var_4, 0000001Dh
  loc_00481FA5: mov var_D0, 004185A8h
  loc_00481FAF: mov var_D8, 00008008h
  loc_00481FB9: push 00000000h
  loc_00481FBB: push 0041A21Ch ; "Tag"
  loc_00481FC0: mov eax, var_24
  loc_00481FC3: push eax
  loc_00481FC4: lea ecx, var_48
  loc_00481FC7: push ecx
  loc_00481FC8: call [0040133Ch] ; __vbaLateMemCallLd
  loc_00481FCE: add esp, 00000010h
  loc_00481FD1: push eax
  loc_00481FD2: lea edx, var_D8
  loc_00481FD8: push edx
  loc_00481FD9: call [00401088h] ; __vbaVarTextTstEq
  loc_00481FDF: mov var_110, ax
  loc_00481FE6: lea ecx, var_48
  loc_00481FE9: call [00401034h] ; __vbaFreeVar
  loc_00481FEF: jmp 004830DBh
  loc_00481FF4: mov var_4, 00000021h
  loc_00481FFB: push 0041A168h ; "=ÙîD˝OIMÅçÜ‡?ÍÚ3__vbaVarCmpEq"
  loc_00482000: mov ecx, var_24
  loc_00482003: push ecx
  loc_00482004: call [00401274h] ; __vbaCheckType
  loc_0048200A: movsx edx, ax
  loc_0048200D: test edx, edx
  loc_0048200F: jz 004825DCh
  loc_00482015: mov var_4, 00000023h
  loc_0048201C: mov var_D0, 02EDEDDCh
  loc_00482026: mov var_D8, 00000003h
  loc_00482030: mov eax, 00000010h
  loc_00482035: call 0040C690h ; __vbaChkstk
  loc_0048203A: mov eax, esp
  loc_0048203C: mov ecx, var_D8
  loc_00482042: mov [eax], ecx
  loc_00482044: mov edx, var_D4
  loc_0048204A: mov [eax+00000004h], edx
  loc_0048204D: mov ecx, var_D0
  loc_00482053: mov [eax+00000008h], ecx
  loc_00482056: mov edx, var_CC
  loc_0048205C: mov [eax+0000000Ch], edx
  loc_0048205F: push 0041A078h ; "BackColorOdd"
  loc_00482064: mov eax, var_24
  loc_00482067: push eax
  loc_00482068: call [004010CCh] ; __vbaLateMemSt
  loc_0048206E: mov var_4, 00000025h
  loc_00482075: mov var_D0, 00000000h
  loc_0048207F: mov var_D8, 00000002h
  loc_00482089: mov eax, 00000010h
  loc_0048208E: call 0040C690h ; __vbaChkstk
  loc_00482093: mov ecx, esp
  loc_00482095: mov edx, var_D8
  loc_0048209B: mov [ecx], edx
  loc_0048209D: mov eax, var_D4
  loc_004820A3: mov [ecx+00000004h], eax
  loc_004820A6: mov edx, var_D0
  loc_004820AC: mov [ecx+00000008h], edx
  loc_004820AF: mov eax, var_CC
  loc_004820B5: mov [ecx+0000000Ch], eax
  loc_004820B8: push 00419B24h ; "ForeColorEven"
  loc_004820BD: mov ecx, var_24
  loc_004820C0: push ecx
  loc_004820C1: call [004010CCh] ; __vbaLateMemSt
  loc_004820C7: mov var_4, 00000027h
  loc_004820CE: mov var_D0, 00000001h
  loc_004820D8: mov var_D8, 00000002h
  loc_004820E2: mov eax, 00000010h
  loc_004820E7: call 0040C690h ; __vbaChkstk
  loc_004820EC: mov edx, esp
  loc_004820EE: mov eax, var_D8
  loc_004820F4: mov [edx], eax
  loc_004820F6: mov ecx, var_D4
  loc_004820FC: mov [edx+00000004h], ecx
  loc_004820FF: mov eax, var_D0
  loc_00482105: mov [edx+00000008h], eax
  loc_00482108: mov ecx, var_CC
  loc_0048210E: mov [edx+0000000Ch], ecx
  loc_00482111: push 0041A328h ; "SelectTypeRow"
  loc_00482116: mov edx, var_24
  loc_00482119: push edx
  loc_0048211A: call [004010CCh] ; __vbaLateMemSt
  loc_00482120: mov var_4, 00000029h
  loc_00482127: mov var_D0, 0041A348h ; "F=0"
  loc_00482131: mov var_D8, 00000008h
  loc_0048213B: mov var_E0, 00000000h
  loc_00482145: mov var_E8, 00008002h
  loc_0048214F: push 00000001h
  loc_00482151: push 00000000h
  loc_00482153: push 0041A21Ch ; "Tag"
  loc_00482158: mov eax, var_24
  loc_0048215B: push eax
  loc_0048215C: lea ecx, var_48
  loc_0048215F: push ecx
  loc_00482160: call [0040133Ch] ; __vbaLateMemCallLd
  loc_00482166: add esp, 00000010h
  loc_00482169: push eax
  loc_0048216A: lea edx, var_D8
  loc_00482170: push edx
  loc_00482171: push 00000001h
  loc_00482173: lea eax, var_58
  loc_00482176: push eax
  loc_00482177: call [00401260h] ; __vbaInStrVar
  loc_0048217D: push eax
  loc_0048217E: lea ecx, var_E8
  loc_00482184: push ecx
  loc_00482185: call [004012CCh] ; __vbaVarTextTstGt
  loc_0048218B: mov var_110, ax
  loc_00482192: lea edx, var_58
  loc_00482195: push edx
  loc_00482196: lea eax, var_48
  loc_00482199: push eax
  loc_0048219A: push 00000002h
  loc_0048219C: call [0040104Ch] ; __vbaFreeVarList
  loc_004821A2: add esp, 0000000Ch
  loc_004821A5: movsx ecx, var_110
  loc_004821AC: test ecx, ecx
  loc_004821AE: jz 00482552h
  loc_004821B4: mov var_4, 0000002Bh
  loc_004821BB: mov var_D0, 0041A354h ; "Fundo0"
  loc_004821C5: mov var_D8, 00000008h
  loc_004821CF: mov eax, 00000010h
  loc_004821D4: call 0040C690h ; __vbaChkstk
  loc_004821D9: mov edx, esp
  loc_004821DB: mov eax, var_D8
  loc_004821E1: mov [edx], eax
  loc_004821E3: mov ecx, var_D4
  loc_004821E9: mov [edx+00000004h], ecx
  loc_004821EC: mov eax, var_D0
  loc_004821F2: mov [edx+00000008h], eax
  loc_004821F5: mov ecx, var_CC
  loc_004821FB: mov [edx+0000000Ch], ecx
  loc_004821FE: push 00000001h
  loc_00482200: push 0041A378h ; "Add"
  loc_00482205: push 00000000h
  loc_00482207: push 0041A364h ; "StyleSets"
  loc_0048220C: mov edx, var_24
  loc_0048220F: push edx
  loc_00482210: lea eax, var_58
  loc_00482213: push eax
  loc_00482214: call [0040133Ch] ; __vbaLateMemCallLd
  loc_0048221A: add esp, 00000010h
  loc_0048221D: push eax
  loc_0048221E: call [004011A4h] ; __vbaObjVar
  loc_00482224: push eax
  loc_00482225: call [00401300h] ; __vbaLateMemCall
  loc_0048222B: add esp, 0000001Ch
  loc_0048222E: lea ecx, var_58
  loc_00482231: call [00401034h] ; __vbaFreeVar
  loc_00482237: mov var_4, 0000002Dh
  loc_0048223E: cmp [004DC110h], 00000000h
  loc_00482245: jnz 00482263h
  loc_00482247: push 004DC110h
  loc_0048224C: push 0040D350h
  loc_00482251: call [0040129Ch] ; __vbaNew2
  loc_00482257: mov var_178, 004DC110h
  loc_00482261: jmp 0048226Dh
  loc_00482263: mov var_178, 004DC110h
  loc_0048226D: mov ecx, var_178
  loc_00482273: mov edx, [ecx]
  loc_00482275: mov eax, var_178
  loc_0048227B: mov ecx, [eax]
  loc_0048227D: mov eax, [ecx]
  loc_0048227F: push edx
  loc_00482280: call [eax+00000300h]
  loc_00482286: push eax
  loc_00482287: lea ecx, var_34
  loc_0048228A: push ecx
  loc_0048228B: call [004010FCh] ; __vbaObjSet
  loc_00482291: mov var_110, eax
  loc_00482297: lea edx, var_38
  loc_0048229A: push edx
  loc_0048229B: mov eax, var_110
  loc_004822A1: mov ecx, [eax]
  loc_004822A3: mov edx, var_110
  loc_004822A9: push edx
  loc_004822AA: call [ecx+00000060h]
  loc_004822AD: fnclex
  loc_004822AF: mov var_114, eax
  loc_004822B5: cmp var_114, 00000000h
  loc_004822BC: jge 004822E1h
  loc_004822BE: push 00000060h
  loc_004822C0: push 0041A1C0h
  loc_004822C5: mov eax, var_110
  loc_004822CB: push eax
  loc_004822CC: mov ecx, var_114
  loc_004822D2: push ecx
  loc_004822D3: call [004010A8h] ; __vbaHresultCheckObj
  loc_004822D9: mov var_17C, eax
  loc_004822DF: jmp 004822EBh
  loc_004822E1: mov var_17C, 00000000h
  loc_004822EB: mov edx, var_38
  loc_004822EE: mov var_154, edx
  loc_004822F4: mov var_38, 00000000h
  loc_004822FB: mov eax, var_154
  loc_00482301: mov var_40, eax
  loc_00482304: mov var_48, 00000009h
  loc_0048230B: mov var_D0, 0041A354h ; "Fundo0"
  loc_00482315: mov var_D8, 00000008h
  loc_0048231F: mov eax, 00000010h
  loc_00482324: call 0040C690h ; __vbaChkstk
  loc_00482329: mov ecx, esp
  loc_0048232B: mov edx, var_48
  loc_0048232E: mov [ecx], edx
  loc_00482330: mov eax, var_44
  loc_00482333: mov [ecx+00000004h], eax
  loc_00482336: mov edx, var_40
  loc_00482339: mov [ecx+00000008h], edx
  loc_0048233C: mov eax, var_3C
  loc_0048233F: mov [ecx+0000000Ch], eax
  loc_00482342: push 0041A3E4h ; "Picture"
  loc_00482347: mov eax, 00000010h
  loc_0048234C: call 0040C690h ; __vbaChkstk
  loc_00482351: mov ecx, esp
  loc_00482353: mov edx, var_D8
  loc_00482359: mov [ecx], edx
  loc_0048235B: mov eax, var_D4
  loc_00482361: mov [ecx+00000004h], eax
  loc_00482364: mov edx, var_D0
  loc_0048236A: mov [ecx+00000008h], edx
  loc_0048236D: mov eax, var_CC
  loc_00482373: mov [ecx+0000000Ch], eax
  loc_00482376: push 00000001h
  loc_00482378: push 0041A364h ; "StyleSets"
  loc_0048237D: mov ecx, var_24
  loc_00482380: push ecx
  loc_00482381: lea edx, var_58
  loc_00482384: push edx
  loc_00482385: call [0040133Ch] ; __vbaLateMemCallLd
  loc_0048238B: add esp, 00000020h
  loc_0048238E: push eax
  loc_0048238F: call [004011B8h] ; __vbaVarLateMemSt
  loc_00482395: lea ecx, var_34
  loc_00482398: call [004013ACh] ; __vbaFreeObj
  loc_0048239E: lea eax, var_58
  loc_004823A1: push eax
  loc_004823A2: lea ecx, var_48
  loc_004823A5: push ecx
  loc_004823A6: push 00000002h
  loc_004823A8: call [0040104Ch] ; __vbaFreeVarList
  loc_004823AE: add esp, 0000000Ch
  loc_004823B1: mov var_4, 0000002Fh
  loc_004823B8: mov var_F0, 00000005h
  loc_004823C2: mov var_F8, 00000002h
  loc_004823CC: mov var_D0, 0041A354h ; "Fundo0"
  loc_004823D6: mov var_D8, 00000008h
  loc_004823E0: mov eax, 00000010h
  loc_004823E5: call 0040C690h ; __vbaChkstk
  loc_004823EA: mov edx, esp
  loc_004823EC: mov eax, var_F8
  loc_004823F2: mov [edx], eax
  loc_004823F4: mov ecx, var_F4
  loc_004823FA: mov [edx+00000004h], ecx
  loc_004823FD: mov eax, var_F0
  loc_00482403: mov [edx+00000008h], eax
  loc_00482406: mov ecx, var_EC
  loc_0048240C: mov [edx+0000000Ch], ecx
  loc_0048240F: push 0041A3F4h ; "AlignmentPicture"
  loc_00482414: mov eax, 00000010h
  loc_00482419: call 0040C690h ; __vbaChkstk
  loc_0048241E: mov edx, esp
  loc_00482420: mov eax, var_D8
  loc_00482426: mov [edx], eax
  loc_00482428: mov ecx, var_D4
  loc_0048242E: mov [edx+00000004h], ecx
  loc_00482431: mov eax, var_D0
  loc_00482437: mov [edx+00000008h], eax
  loc_0048243A: mov ecx, var_CC
  loc_00482440: mov [edx+0000000Ch], ecx
  loc_00482443: push 00000001h
  loc_00482445: push 0041A364h ; "StyleSets"
  loc_0048244A: mov edx, var_24
  loc_0048244D: push edx
  loc_0048244E: lea eax, var_48
  loc_00482451: push eax
  loc_00482452: call [0040133Ch] ; __vbaLateMemCallLd
  loc_00482458: add esp, 00000020h
  loc_0048245B: push eax
  loc_0048245C: call [004011B8h] ; __vbaVarLateMemSt
  loc_00482462: lea ecx, var_48
  loc_00482465: call [00401034h] ; __vbaFreeVar
  loc_0048246B: mov var_4, 00000032h
  loc_00482472: push 00000000h
  loc_00482474: push 0041A418h ; "Columns"
  loc_00482479: mov ecx, var_24
  loc_0048247C: push ecx
  loc_0048247D: lea edx, var_58
  loc_00482480: push edx
  loc_00482481: call [0040133Ch] ; __vbaLateMemCallLd
  loc_00482487: add esp, 00000010h
  loc_0048248A: push eax
  loc_0048248B: call [004011A4h] ; __vbaObjVar
  loc_00482491: push eax
  loc_00482492: lea eax, var_12C
  loc_00482498: push eax
  loc_00482499: call [00401108h] ; __vbaObjSetAddref
  loc_0048249F: push eax
  loc_004824A0: lea ecx, var_28
  loc_004824A3: push ecx
  loc_004824A4: lea edx, var_130
  loc_004824AA: push edx
  loc_004824AB: push 004194E8h
  loc_004824B0: call [004010DCh] ; __vbaForEachCollObj
  loc_004824B6: mov var_158, eax
  loc_004824BC: lea ecx, var_58
  loc_004824BF: call [00401034h] ; __vbaFreeVar
  loc_004824C5: jmp 00482540h
  loc_004824C7: mov var_4, 00000034h
  loc_004824CE: mov var_D0, 0041A354h ; "Fundo0"
  loc_004824D8: mov var_D8, 00000008h
  loc_004824E2: mov eax, 00000010h
  loc_004824E7: call 0040C690h ; __vbaChkstk
  loc_004824EC: mov eax, esp
  loc_004824EE: mov ecx, var_D8
  loc_004824F4: mov [eax], ecx
  loc_004824F6: mov edx, var_D4
  loc_004824FC: mov [eax+00000004h], edx
  loc_004824FF: mov ecx, var_D0
  loc_00482505: mov [eax+00000008h], ecx
  loc_00482508: mov edx, var_CC
  loc_0048250E: mov [eax+0000000Ch], edx
  loc_00482511: push 00000022h
  loc_00482513: mov eax, var_28
  loc_00482516: push eax
  loc_00482517: call [0040137Ch] ; __vbaLateIdSt
  loc_0048251D: mov var_4, 00000036h
  loc_00482524: lea ecx, var_28
  loc_00482527: push ecx
  loc_00482528: lea edx, var_130
  loc_0048252E: push edx
  loc_0048252F: push 004194E8h
  loc_00482534: call [00401160h] ; __vbaNextEachCollObj
  loc_0048253A: mov var_158, eax
  loc_00482540: cmp var_158, 00000000h
  loc_00482547: jnz 004824C7h
  loc_0048254D: jmp 004825D7h
  loc_00482552: mov var_4, 00000038h
  loc_00482559: mov var_D0, 0041A42Ch ; "F=1"
  loc_00482563: mov var_D8, 00000008h
  loc_0048256D: mov var_E0, 00000000h
  loc_00482577: mov var_E8, 00008002h
  loc_00482581: push 00000001h
  loc_00482583: push 00000000h
  loc_00482585: push 0041A21Ch ; "Tag"
  loc_0048258A: mov eax, var_24
  loc_0048258D: push eax
  loc_0048258E: lea ecx, var_48
  loc_00482591: push ecx
  loc_00482592: call [0040133Ch] ; __vbaLateMemCallLd
  loc_00482598: add esp, 00000010h
  loc_0048259B: push eax
  loc_0048259C: lea edx, var_D8
  loc_004825A2: push edx
  loc_004825A3: push 00000001h
  loc_004825A5: lea eax, var_58
  loc_004825A8: push eax
  loc_004825A9: call [00401260h] ; __vbaInStrVar
  loc_004825AF: push eax
  loc_004825B0: lea ecx, var_E8
  loc_004825B6: push ecx
  loc_004825B7: call [004012CCh] ; __vbaVarTextTstGt
  loc_004825BD: mov var_110, ax
  loc_004825C4: lea edx, var_58
  loc_004825C7: push edx
  loc_004825C8: lea eax, var_48
  loc_004825CB: push eax
  loc_004825CC: push 00000002h
  loc_004825CE: call [0040104Ch] ; __vbaFreeVarList
  loc_004825D4: add esp, 0000000Ch
  loc_004825D7: jmp 004830DBh
  loc_004825DC: mov var_4, 0000003Ch
  loc_004825E3: push 0041A434h
  loc_004825E8: mov edx, var_24
  loc_004825EB: push edx
  loc_004825EC: call [00401274h] ; __vbaCheckType
  loc_004825F2: movsx eax, ax
  loc_004825F5: test eax, eax
  loc_004825F7: jz 004826B4h
  loc_004825FD: mov var_4, 0000003Eh
  loc_00482604: mov var_D0, 02EDEDDCh
  loc_0048260E: mov var_D8, 00000003h
  loc_00482618: mov eax, 00000010h
  loc_0048261D: call 0040C690h ; __vbaChkstk
  loc_00482622: mov ecx, esp
  loc_00482624: mov edx, var_D8
  loc_0048262A: mov [ecx], edx
  loc_0048262C: mov eax, var_D4
  loc_00482632: mov [ecx+00000004h], eax
  loc_00482635: mov edx, var_D0
  loc_0048263B: mov [ecx+00000008h], edx
  loc_0048263E: mov eax, var_CC
  loc_00482644: mov [ecx+0000000Ch], eax
  loc_00482647: push 0041A078h ; "BackColorOdd"
  loc_0048264C: mov ecx, var_24
  loc_0048264F: push ecx
  loc_00482650: call [004010CCh] ; __vbaLateMemSt
  loc_00482656: mov var_4, 00000040h
  loc_0048265D: mov var_D0, 00000000h
  loc_00482667: mov var_D8, 00000002h
  loc_00482671: mov eax, 00000010h
  loc_00482676: call 0040C690h ; __vbaChkstk
  loc_0048267B: mov edx, esp
  loc_0048267D: mov eax, var_D8
  loc_00482683: mov [edx], eax
  loc_00482685: mov ecx, var_D4
  loc_0048268B: mov [edx+00000004h], ecx
  loc_0048268E: mov eax, var_D0
  loc_00482694: mov [edx+00000008h], eax
  loc_00482697: mov ecx, var_CC
  loc_0048269D: mov [edx+0000000Ch], ecx
  loc_004826A0: push 00419B24h ; "ForeColorEven"
  loc_004826A5: mov edx, var_24
  loc_004826A8: push edx
  loc_004826A9: call [004010CCh] ; __vbaLateMemSt
  loc_004826AF: jmp 004830DBh
  loc_004826B4: mov var_4, 00000042h
  loc_004826BB: push 0041A444h
  loc_004826C0: mov eax, var_24
  loc_004826C3: push eax
  loc_004826C4: call [00401274h] ; __vbaCheckType
  loc_004826CA: movsx ecx, ax
  loc_004826CD: test ecx, ecx
  loc_004826CF: jz 0048278Ch
  loc_004826D5: mov var_4, 00000044h
  loc_004826DC: mov var_D0, 02EDEDDCh
  loc_004826E6: mov var_D8, 00000003h
  loc_004826F0: mov eax, 00000010h
  loc_004826F5: call 0040C690h ; __vbaChkstk
  loc_004826FA: mov edx, esp
  loc_004826FC: mov eax, var_D8
  loc_00482702: mov [edx], eax
  loc_00482704: mov ecx, var_D4
  loc_0048270A: mov [edx+00000004h], ecx
  loc_0048270D: mov eax, var_D0
  loc_00482713: mov [edx+00000008h], eax
  loc_00482716: mov ecx, var_CC
  loc_0048271C: mov [edx+0000000Ch], ecx
  loc_0048271F: push 0041A078h ; "BackColorOdd"
  loc_00482724: mov edx, var_24
  loc_00482727: push edx
  loc_00482728: call [004010CCh] ; __vbaLateMemSt
  loc_0048272E: mov var_4, 00000046h
  loc_00482735: mov var_D0, 00000000h
  loc_0048273F: mov var_D8, 00000002h
  loc_00482749: mov eax, 00000010h
  loc_0048274E: call 0040C690h ; __vbaChkstk
  loc_00482753: mov eax, esp
  loc_00482755: mov ecx, var_D8
  loc_0048275B: mov [eax], ecx
  loc_0048275D: mov edx, var_D4
  loc_00482763: mov [eax+00000004h], edx
  loc_00482766: mov ecx, var_D0
  loc_0048276C: mov [eax+00000008h], ecx
  loc_0048276F: mov edx, var_CC
  loc_00482775: mov [eax+0000000Ch], edx
  loc_00482778: push 00419B24h ; "ForeColorEven"
  loc_0048277D: mov eax, var_24
  loc_00482780: push eax
  loc_00482781: call [004010CCh] ; __vbaLateMemSt
  loc_00482787: jmp 004830DBh
  loc_0048278C: mov var_4, 00000048h
  loc_00482793: push 0041A454h
  loc_00482798: mov ecx, var_24
  loc_0048279B: push ecx
  loc_0048279C: call [00401274h] ; __vbaCheckType
  loc_004827A2: movsx esi, ax
  loc_004827A5: neg esi
  loc_004827A7: sbb esi, esi
  loc_004827A9: inc esi
  loc_004827AA: push 0041A464h
  loc_004827AF: mov edx, var_24
  loc_004827B2: push edx
  loc_004827B3: call [00401274h] ; __vbaCheckType
  loc_004827B9: movsx eax, ax
  loc_004827BC: neg eax
  loc_004827BE: sbb eax, eax
  loc_004827C0: inc eax
  loc_004827C1: and esi, eax
  loc_004827C3: test esi, esi
  loc_004827C5: jnz 00482B2Dh
  loc_004827CB: mov var_4, 0000004Ah
  loc_004827D2: mov var_D0, 0041A348h ; "F=0"
  loc_004827DC: mov var_D8, 00000008h
  loc_004827E6: mov var_E0, 00000000h
  loc_004827F0: mov var_E8, 00008002h
  loc_004827FA: push 00000001h
  loc_004827FC: push 00000000h
  loc_004827FE: push 0041A21Ch ; "Tag"
  loc_00482803: mov ecx, var_24
  loc_00482806: push ecx
  loc_00482807: lea edx, var_48
  loc_0048280A: push edx
  loc_0048280B: call [0040133Ch] ; __vbaLateMemCallLd
  loc_00482811: add esp, 00000010h
  loc_00482814: push eax
  loc_00482815: lea eax, var_D8
  loc_0048281B: push eax
  loc_0048281C: push 00000001h
  loc_0048281E: lea ecx, var_58
  loc_00482821: push ecx
  loc_00482822: call [00401260h] ; __vbaInStrVar
  loc_00482828: push eax
  loc_00482829: lea edx, var_E8
  loc_0048282F: push edx
  loc_00482830: call [004012CCh] ; __vbaVarTextTstGt
  loc_00482836: mov var_110, ax
  loc_0048283D: lea eax, var_58
  loc_00482840: push eax
  loc_00482841: lea ecx, var_48
  loc_00482844: push ecx
  loc_00482845: push 00000002h
  loc_00482847: call [0040104Ch] ; __vbaFreeVarList
  loc_0048284D: add esp, 0000000Ch
  loc_00482850: movsx edx, var_110
  loc_00482857: test edx, edx
  loc_00482859: jz 0048297Ch
  loc_0048285F: mov var_4, 0000004Ch
  loc_00482866: cmp [004DC110h], 00000000h
  loc_0048286D: jnz 0048288Bh
  loc_0048286F: push 004DC110h
  loc_00482874: push 0040D350h
  loc_00482879: call [0040129Ch] ; __vbaNew2
  loc_0048287F: mov var_180, 004DC110h
  loc_00482889: jmp 00482895h
  loc_0048288B: mov var_180, 004DC110h
  loc_00482895: mov eax, var_180
  loc_0048289B: mov ecx, [eax]
  loc_0048289D: mov edx, var_180
  loc_004828A3: mov eax, [edx]
  loc_004828A5: mov edx, [eax]
  loc_004828A7: push ecx
  loc_004828A8: call [edx+00000300h]
  loc_004828AE: push eax
  loc_004828AF: lea eax, var_34
  loc_004828B2: push eax
  loc_004828B3: call [004010FCh] ; __vbaObjSet
  loc_004828B9: mov var_110, eax
  loc_004828BF: lea ecx, var_38
  loc_004828C2: push ecx
  loc_004828C3: mov edx, var_110
  loc_004828C9: mov eax, [edx]
  loc_004828CB: mov ecx, var_110
  loc_004828D1: push ecx
  loc_004828D2: call [eax+00000060h]
  loc_004828D5: fnclex
  loc_004828D7: mov var_114, eax
  loc_004828DD: cmp var_114, 00000000h
  loc_004828E4: jge 00482909h
  loc_004828E6: push 00000060h
  loc_004828E8: push 0041A1C0h
  loc_004828ED: mov edx, var_110
  loc_004828F3: push edx
  loc_004828F4: mov eax, var_114
  loc_004828FA: push eax
  loc_004828FB: call [004010A8h] ; __vbaHresultCheckObj
  loc_00482901: mov var_184, eax
  loc_00482907: jmp 00482913h
  loc_00482909: mov var_184, 00000000h
  loc_00482913: mov ecx, var_38
  loc_00482916: mov var_15C, ecx
  loc_0048291C: mov var_38, 00000000h
  loc_00482923: mov edx, var_15C
  loc_00482929: mov var_40, edx
  loc_0048292C: mov var_48, 00000009h
  loc_00482933: mov eax, 00000010h
  loc_00482938: call 0040C690h ; __vbaChkstk
  loc_0048293D: mov eax, esp
  loc_0048293F: mov ecx, var_48
  loc_00482942: mov [eax], ecx
  loc_00482944: mov edx, var_44
  loc_00482947: mov [eax+00000004h], edx
  loc_0048294A: mov ecx, var_40
  loc_0048294D: mov [eax+00000008h], ecx
  loc_00482950: mov edx, var_3C
  loc_00482953: mov [eax+0000000Ch], edx
  loc_00482956: push 0041A474h ; "PictureBackground"
  loc_0048295B: mov eax, var_24
  loc_0048295E: push eax
  loc_0048295F: call [004010CCh] ; __vbaLateMemSt
  loc_00482965: lea ecx, var_34
  loc_00482968: call [004013ACh] ; __vbaFreeObj
  loc_0048296E: lea ecx, var_48
  loc_00482971: call [00401034h] ; __vbaFreeVar
  loc_00482977: jmp 00482B28h
  loc_0048297C: mov var_4, 0000004Eh
  loc_00482983: mov var_D0, 0041A42Ch ; "F=1"
  loc_0048298D: mov var_D8, 00000008h
  loc_00482997: mov var_E0, 00000000h
  loc_004829A1: mov var_E8, 00008002h
  loc_004829AB: push 00000001h
  loc_004829AD: push 00000000h
  loc_004829AF: push 0041A21Ch ; "Tag"
  loc_004829B4: mov ecx, var_24
  loc_004829B7: push ecx
  loc_004829B8: lea edx, var_48
  loc_004829BB: push edx
  loc_004829BC: call [0040133Ch] ; __vbaLateMemCallLd
  loc_004829C2: add esp, 00000010h
  loc_004829C5: push eax
  loc_004829C6: lea eax, var_D8
  loc_004829CC: push eax
  loc_004829CD: push 00000001h
  loc_004829CF: lea ecx, var_58
  loc_004829D2: push ecx
  loc_004829D3: call [00401260h] ; __vbaInStrVar
  loc_004829D9: push eax
  loc_004829DA: lea edx, var_E8
  loc_004829E0: push edx
  loc_004829E1: call [004012CCh] ; __vbaVarTextTstGt
  loc_004829E7: mov var_110, ax
  loc_004829EE: lea eax, var_58
  loc_004829F1: push eax
  loc_004829F2: lea ecx, var_48
  loc_004829F5: push ecx
  loc_004829F6: push 00000002h
  loc_004829F8: call [0040104Ch] ; __vbaFreeVarList
  loc_004829FE: add esp, 0000000Ch
  loc_00482A01: movsx edx, var_110
  loc_00482A08: test edx, edx
  loc_00482A0A: jz 00482B28h
  loc_00482A10: mov var_4, 00000050h
  loc_00482A17: cmp [004DC110h], 00000000h
  loc_00482A1E: jnz 00482A3Ch
  loc_00482A20: push 004DC110h
  loc_00482A25: push 0040D350h
  loc_00482A2A: call [0040129Ch] ; __vbaNew2
  loc_00482A30: mov var_188, 004DC110h
  loc_00482A3A: jmp 00482A46h
  loc_00482A3C: mov var_188, 004DC110h
  loc_00482A46: mov eax, var_188
  loc_00482A4C: mov ecx, [eax]
  loc_00482A4E: mov edx, var_188
  loc_00482A54: mov eax, [edx]
  loc_00482A56: mov edx, [eax]
  loc_00482A58: push ecx
  loc_00482A59: call [edx+000002FCh]
  loc_00482A5F: push eax
  loc_00482A60: lea eax, var_34
  loc_00482A63: push eax
  loc_00482A64: call [004010FCh] ; __vbaObjSet
  loc_00482A6A: mov var_110, eax
  loc_00482A70: lea ecx, var_38
  loc_00482A73: push ecx
  loc_00482A74: mov edx, var_110
  loc_00482A7A: mov eax, [edx]
  loc_00482A7C: mov ecx, var_110
  loc_00482A82: push ecx
  loc_00482A83: call [eax+00000060h]
  loc_00482A86: fnclex
  loc_00482A88: mov var_114, eax
  loc_00482A8E: cmp var_114, 00000000h
  loc_00482A95: jge 00482ABAh
  loc_00482A97: push 00000060h
  loc_00482A99: push 0041A1C0h
  loc_00482A9E: mov edx, var_110
  loc_00482AA4: push edx
  loc_00482AA5: mov eax, var_114
  loc_00482AAB: push eax
  loc_00482AAC: call [004010A8h] ; __vbaHresultCheckObj
  loc_00482AB2: mov var_18C, eax
  loc_00482AB8: jmp 00482AC4h
  loc_00482ABA: mov var_18C, 00000000h
  loc_00482AC4: mov ecx, var_38
  loc_00482AC7: mov var_160, ecx
  loc_00482ACD: mov var_38, 00000000h
  loc_00482AD4: mov edx, var_160
  loc_00482ADA: mov var_40, edx
  loc_00482ADD: mov var_48, 00000009h
  loc_00482AE4: mov eax, 00000010h
  loc_00482AE9: call 0040C690h ; __vbaChkstk
  loc_00482AEE: mov eax, esp
  loc_00482AF0: mov ecx, var_48
  loc_00482AF3: mov [eax], ecx
  loc_00482AF5: mov edx, var_44
  loc_00482AF8: mov [eax+00000004h], edx
  loc_00482AFB: mov ecx, var_40
  loc_00482AFE: mov [eax+00000008h], ecx
  loc_00482B01: mov edx, var_3C
  loc_00482B04: mov [eax+0000000Ch], edx
  loc_00482B07: push 0041A474h ; "PictureBackground"
  loc_00482B0C: mov eax, var_24
  loc_00482B0F: push eax
  loc_00482B10: call [004010CCh] ; __vbaLateMemSt
  loc_00482B16: lea ecx, var_34
  loc_00482B19: call [004013ACh] ; __vbaFreeObj
  loc_00482B1F: lea ecx, var_48
  loc_00482B22: call [00401034h] ; __vbaFreeVar
  loc_00482B28: jmp 004830DBh
  loc_00482B2D: mov var_4, 00000054h
  loc_00482B34: push 0041A498h
  loc_00482B39: mov ecx, var_24
  loc_00482B3C: push ecx
  loc_00482B3D: call [00401274h] ; __vbaCheckType
  loc_00482B43: movsx edx, ax
  loc_00482B46: test edx, edx
  loc_00482B48: jz 004830DBh
  loc_00482B4E: mov var_4, 00000056h
  loc_00482B55: mov var_D0, 0041A348h ; "F=0"
  loc_00482B5F: mov var_D8, 00000008h
  loc_00482B69: mov var_E0, 00000000h
  loc_00482B73: mov var_E8, 00008002h
  loc_00482B7D: push 00000001h
  loc_00482B7F: push 00000000h
  loc_00482B81: push 0041A21Ch ; "Tag"
  loc_00482B86: mov eax, var_24
  loc_00482B89: push eax
  loc_00482B8A: lea ecx, var_48
  loc_00482B8D: push ecx
  loc_00482B8E: call [0040133Ch] ; __vbaLateMemCallLd
  loc_00482B94: add esp, 00000010h
  loc_00482B97: push eax
  loc_00482B98: lea edx, var_D8
  loc_00482B9E: push edx
  loc_00482B9F: push 00000001h
  loc_00482BA1: lea eax, var_58
  loc_00482BA4: push eax
  loc_00482BA5: call [00401260h] ; __vbaInStrVar
  loc_00482BAB: push eax
  loc_00482BAC: lea ecx, var_E8
  loc_00482BB2: push ecx
  loc_00482BB3: call [004012CCh] ; __vbaVarTextTstGt
  loc_00482BB9: mov var_110, ax
  loc_00482BC0: lea edx, var_58
  loc_00482BC3: push edx
  loc_00482BC4: lea eax, var_48
  loc_00482BC7: push eax
  loc_00482BC8: push 00000002h
  loc_00482BCA: call [0040104Ch] ; __vbaFreeVarList
  loc_00482BD0: add esp, 0000000Ch
  loc_00482BD3: movsx ecx, var_110
  loc_00482BDA: test ecx, ecx
  loc_00482BDC: jz 00482E17h
  loc_00482BE2: mov var_4, 00000058h
  loc_00482BE9: cmp [004DC110h], 00000000h
  loc_00482BF0: jnz 00482C0Eh
  loc_00482BF2: push 004DC110h
  loc_00482BF7: push 0040D350h
  loc_00482BFC: call [0040129Ch] ; __vbaNew2
  loc_00482C02: mov var_190, 004DC110h
  loc_00482C0C: jmp 00482C18h
  loc_00482C0E: mov var_190, 004DC110h
  loc_00482C18: mov edx, var_190
  loc_00482C1E: mov eax, [edx]
  loc_00482C20: mov ecx, var_190
  loc_00482C26: mov edx, [ecx]
  loc_00482C28: mov ecx, [edx]
  loc_00482C2A: push eax
  loc_00482C2B: call [ecx+00000300h]
  loc_00482C31: push eax
  loc_00482C32: lea edx, var_34
  loc_00482C35: push edx
  loc_00482C36: call [004010FCh] ; __vbaObjSet
  loc_00482C3C: mov var_110, eax
  loc_00482C42: lea eax, var_38
  loc_00482C45: push eax
  loc_00482C46: mov ecx, var_110
  loc_00482C4C: mov edx, [ecx]
  loc_00482C4E: mov eax, var_110
  loc_00482C54: push eax
  loc_00482C55: call [edx+00000060h]
  loc_00482C58: fnclex
  loc_00482C5A: mov var_114, eax
  loc_00482C60: cmp var_114, 00000000h
  loc_00482C67: jge 00482C8Ch
  loc_00482C69: push 00000060h
  loc_00482C6B: push 0041A1C0h
  loc_00482C70: mov ecx, var_110
  loc_00482C76: push ecx
  loc_00482C77: mov edx, var_114
  loc_00482C7D: push edx
  loc_00482C7E: call [004010A8h] ; __vbaHresultCheckObj
  loc_00482C84: mov var_194, eax
  loc_00482C8A: jmp 00482C96h
  loc_00482C8C: mov var_194, 00000000h
  loc_00482C96: mov eax, var_38
  loc_00482C99: mov var_164, eax
  loc_00482C9F: mov var_38, 00000000h
  loc_00482CA6: mov ecx, var_164
  loc_00482CAC: mov var_40, ecx
  loc_00482CAF: mov var_48, 00000009h
  loc_00482CB6: mov eax, 00000010h
  loc_00482CBB: call 0040C690h ; __vbaChkstk
  loc_00482CC0: mov edx, esp
  loc_00482CC2: mov eax, var_48
  loc_00482CC5: mov [edx], eax
  loc_00482CC7: mov ecx, var_44
  loc_00482CCA: mov [edx+00000004h], ecx
  loc_00482CCD: mov eax, var_40
  loc_00482CD0: mov [edx+00000008h], eax
  loc_00482CD3: mov ecx, var_3C
  loc_00482CD6: mov [edx+0000000Ch], ecx
  loc_00482CD9: push 0041A3E4h ; "Picture"
  loc_00482CDE: mov edx, var_24
  loc_00482CE1: push edx
  loc_00482CE2: call [004010CCh] ; __vbaLateMemSt
  loc_00482CE8: lea ecx, var_34
  loc_00482CEB: call [004013ACh] ; __vbaFreeObj
  loc_00482CF1: lea ecx, var_48
  loc_00482CF4: call [00401034h] ; __vbaFreeVar
  loc_00482CFA: mov var_4, 0000005Ah
  loc_00482D01: cmp [004DC110h], 00000000h
  loc_00482D08: jnz 00482D26h
  loc_00482D0A: push 004DC110h
  loc_00482D0F: push 0040D350h
  loc_00482D14: call [0040129Ch] ; __vbaNew2
  loc_00482D1A: mov var_198, 004DC110h
  loc_00482D24: jmp 00482D30h
  loc_00482D26: mov var_198, 004DC110h
  loc_00482D30: mov eax, var_198
  loc_00482D36: mov ecx, [eax]
  loc_00482D38: mov edx, var_198
  loc_00482D3E: mov eax, [edx]
  loc_00482D40: mov edx, [eax]
  loc_00482D42: push ecx
  loc_00482D43: call [edx+00000300h]
  loc_00482D49: push eax
  loc_00482D4A: lea eax, var_34
  loc_00482D4D: push eax
  loc_00482D4E: call [004010FCh] ; __vbaObjSet
  loc_00482D54: mov var_110, eax
  loc_00482D5A: lea ecx, var_38
  loc_00482D5D: push ecx
  loc_00482D5E: mov edx, var_110
  loc_00482D64: mov eax, [edx]
  loc_00482D66: mov ecx, var_110
  loc_00482D6C: push ecx
  loc_00482D6D: call [eax+00000060h]
  loc_00482D70: fnclex
  loc_00482D72: mov var_114, eax
  loc_00482D78: cmp var_114, 00000000h
  loc_00482D7F: jge 00482DA4h
  loc_00482D81: push 00000060h
  loc_00482D83: push 0041A1C0h
  loc_00482D88: mov edx, var_110
  loc_00482D8E: push edx
  loc_00482D8F: mov eax, var_114
  loc_00482D95: push eax
  loc_00482D96: call [004010A8h] ; __vbaHresultCheckObj
  loc_00482D9C: mov var_19C, eax
  loc_00482DA2: jmp 00482DAEh
  loc_00482DA4: mov var_19C, 00000000h
  loc_00482DAE: mov ecx, var_38
  loc_00482DB1: mov var_168, ecx
  loc_00482DB7: mov var_38, 00000000h
  loc_00482DBE: mov edx, var_168
  loc_00482DC4: mov var_40, edx
  loc_00482DC7: mov var_48, 00000009h
  loc_00482DCE: mov eax, 00000010h
  loc_00482DD3: call 0040C690h ; __vbaChkstk
  loc_00482DD8: mov eax, esp
  loc_00482DDA: mov ecx, var_48
  loc_00482DDD: mov [eax], ecx
  loc_00482DDF: mov edx, var_44
  loc_00482DE2: mov [eax+00000004h], edx
  loc_00482DE5: mov ecx, var_40
  loc_00482DE8: mov [eax+00000008h], ecx
  loc_00482DEB: mov edx, var_3C
  loc_00482DEE: mov [eax+0000000Ch], edx
  loc_00482DF1: push 0041A4A8h ; "PictureDisabled"
  loc_00482DF6: mov eax, var_24
  loc_00482DF9: push eax
  loc_00482DFA: call [004010CCh] ; __vbaLateMemSt
  loc_00482E00: lea ecx, var_34
  loc_00482E03: call [004013ACh] ; __vbaFreeObj
  loc_00482E09: lea ecx, var_48
  loc_00482E0C: call [00401034h] ; __vbaFreeVar
  loc_00482E12: jmp 004830DBh
  loc_00482E17: mov var_4, 0000005Ch
  loc_00482E1E: mov var_D0, 0041A42Ch ; "F=1"
  loc_00482E28: mov var_D8, 00000008h
  loc_00482E32: mov var_E0, 00000000h
  loc_00482E3C: mov var_E8, 00008002h
  loc_00482E46: push 00000001h
  loc_00482E48: push 00000000h
  loc_00482E4A: push 0041A21Ch ; "Tag"
  loc_00482E4F: mov ecx, var_24
  loc_00482E52: push ecx
  loc_00482E53: lea edx, var_48
  loc_00482E56: push edx
  loc_00482E57: call [0040133Ch] ; __vbaLateMemCallLd
  loc_00482E5D: add esp, 00000010h
  loc_00482E60: push eax
  loc_00482E61: lea eax, var_D8
  loc_00482E67: push eax
  loc_00482E68: push 00000001h
  loc_00482E6A: lea ecx, var_58
  loc_00482E6D: push ecx
  loc_00482E6E: call [00401260h] ; __vbaInStrVar
  loc_00482E74: push eax
  loc_00482E75: lea edx, var_E8
  loc_00482E7B: push edx
  loc_00482E7C: call [004012CCh] ; __vbaVarTextTstGt
  loc_00482E82: mov var_110, ax
  loc_00482E89: lea eax, var_58
  loc_00482E8C: push eax
  loc_00482E8D: lea ecx, var_48
  loc_00482E90: push ecx
  loc_00482E91: push 00000002h
  loc_00482E93: call [0040104Ch] ; __vbaFreeVarList
  loc_00482E99: add esp, 0000000Ch
  loc_00482E9C: movsx edx, var_110
  loc_00482EA3: test edx, edx
  loc_00482EA5: jz 004830DBh
  loc_00482EAB: mov var_4, 0000005Eh
  loc_00482EB2: cmp [004DC110h], 00000000h
  loc_00482EB9: jnz 00482ED7h
  loc_00482EBB: push 004DC110h
  loc_00482EC0: push 0040D350h
  loc_00482EC5: call [0040129Ch] ; __vbaNew2
  loc_00482ECB: mov var_1A0, 004DC110h
  loc_00482ED5: jmp 00482EE1h
  loc_00482ED7: mov var_1A0, 004DC110h
  loc_00482EE1: mov eax, var_1A0
  loc_00482EE7: mov ecx, [eax]
  loc_00482EE9: mov edx, var_1A0
  loc_00482EEF: mov eax, [edx]
  loc_00482EF1: mov edx, [eax]
  loc_00482EF3: push ecx
  loc_00482EF4: call [edx+000002FCh]
  loc_00482EFA: push eax
  loc_00482EFB: lea eax, var_34
  loc_00482EFE: push eax
  loc_00482EFF: call [004010FCh] ; __vbaObjSet
  loc_00482F05: mov var_110, eax
  loc_00482F0B: lea ecx, var_38
  loc_00482F0E: push ecx
  loc_00482F0F: mov edx, var_110
  loc_00482F15: mov eax, [edx]
  loc_00482F17: mov ecx, var_110
  loc_00482F1D: push ecx
  loc_00482F1E: call [eax+00000060h]
  loc_00482F21: fnclex
  loc_00482F23: mov var_114, eax
  loc_00482F29: cmp var_114, 00000000h
  loc_00482F30: jge 00482F55h
  loc_00482F32: push 00000060h
  loc_00482F34: push 0041A1C0h
  loc_00482F39: mov edx, var_110
  loc_00482F3F: push edx
  loc_00482F40: mov eax, var_114
  loc_00482F46: push eax
  loc_00482F47: call [004010A8h] ; __vbaHresultCheckObj
  loc_00482F4D: mov var_1A4, eax
  loc_00482F53: jmp 00482F5Fh
  loc_00482F55: mov var_1A4, 00000000h
  loc_00482F5F: mov ecx, var_38
  loc_00482F62: mov var_16C, ecx
  loc_00482F68: mov var_38, 00000000h
  loc_00482F6F: mov edx, var_16C
  loc_00482F75: mov var_40, edx
  loc_00482F78: mov var_48, 00000009h
  loc_00482F7F: mov eax, 00000010h
  loc_00482F84: call 0040C690h ; __vbaChkstk
  loc_00482F89: mov eax, esp
  loc_00482F8B: mov ecx, var_48
  loc_00482F8E: mov [eax], ecx
  loc_00482F90: mov edx, var_44
  loc_00482F93: mov [eax+00000004h], edx
  loc_00482F96: mov ecx, var_40
  loc_00482F99: mov [eax+00000008h], ecx
  loc_00482F9C: mov edx, var_3C
  loc_00482F9F: mov [eax+0000000Ch], edx
  loc_00482FA2: push 0041A3E4h ; "Picture"
  loc_00482FA7: mov eax, var_24
  loc_00482FAA: push eax
  loc_00482FAB: call [004010CCh] ; __vbaLateMemSt
  loc_00482FB1: lea ecx, var_34
  loc_00482FB4: call [004013ACh] ; __vbaFreeObj
  loc_00482FBA: lea ecx, var_48
  loc_00482FBD: call [00401034h] ; __vbaFreeVar
  loc_00482FC3: mov var_4, 00000060h
  loc_00482FCA: cmp [004DC110h], 00000000h
  loc_00482FD1: jnz 00482FEFh
  loc_00482FD3: push 004DC110h
  loc_00482FD8: push 0040D350h
  loc_00482FDD: call [0040129Ch] ; __vbaNew2
  loc_00482FE3: mov var_1A8, 004DC110h
  loc_00482FED: jmp 00482FF9h
  loc_00482FEF: mov var_1A8, 004DC110h
  loc_00482FF9: mov ecx, var_1A8
  loc_00482FFF: mov edx, [ecx]
  loc_00483001: mov eax, var_1A8
  loc_00483007: mov ecx, [eax]
  loc_00483009: mov eax, [ecx]
  loc_0048300B: push edx
  loc_0048300C: call [eax+000002FCh]
  loc_00483012: push eax
  loc_00483013: lea ecx, var_34
  loc_00483016: push ecx
  loc_00483017: call [004010FCh] ; __vbaObjSet
  loc_0048301D: mov var_110, eax
  loc_00483023: lea edx, var_38
  loc_00483026: push edx
  loc_00483027: mov eax, var_110
  loc_0048302D: mov ecx, [eax]
  loc_0048302F: mov edx, var_110
  loc_00483035: push edx
  loc_00483036: call [ecx+00000060h]
  loc_00483039: fnclex
  loc_0048303B: mov var_114, eax
  loc_00483041: cmp var_114, 00000000h
  loc_00483048: jge 0048306Dh
  loc_0048304A: push 00000060h
  loc_0048304C: push 0041A1C0h
  loc_00483051: mov eax, var_110
  loc_00483057: push eax
  loc_00483058: mov ecx, var_114
  loc_0048305E: push ecx
  loc_0048305F: call [004010A8h] ; __vbaHresultCheckObj
  loc_00483065: mov var_1AC, eax
  loc_0048306B: jmp 00483077h
  loc_0048306D: mov var_1AC, 00000000h
  loc_00483077: mov edx, var_38
  loc_0048307A: mov var_170, edx
  loc_00483080: mov var_38, 00000000h
  loc_00483087: mov eax, var_170
  loc_0048308D: mov var_40, eax
  loc_00483090: mov var_48, 00000009h
  loc_00483097: mov eax, 00000010h
  loc_0048309C: call 0040C690h ; __vbaChkstk
  loc_004830A1: mov ecx, esp
  loc_004830A3: mov edx, var_48
  loc_004830A6: mov [ecx], edx
  loc_004830A8: mov eax, var_44
  loc_004830AB: mov [ecx+00000004h], eax
  loc_004830AE: mov edx, var_40
  loc_004830B1: mov [ecx+00000008h], edx
  loc_004830B4: mov eax, var_3C
  loc_004830B7: mov [ecx+0000000Ch], eax
  loc_004830BA: push 0041A4A8h ; "PictureDisabled"
  loc_004830BF: mov ecx, var_24
  loc_004830C2: push ecx
  loc_004830C3: call [004010CCh] ; __vbaLateMemSt
  loc_004830C9: lea ecx, var_34
  loc_004830CC: call [004013ACh] ; __vbaFreeObj
  loc_004830D2: lea ecx, var_48
  loc_004830D5: call [00401034h] ; __vbaFreeVar
  loc_004830DB: mov var_4, 00000066h
  loc_004830E2: lea edx, var_24
  loc_004830E5: push edx
  loc_004830E6: lea eax, var_124
  loc_004830EC: push eax
  loc_004830ED: push 0041A20Ch
  loc_004830F2: call [00401160h] ; __vbaNextEachCollObj
  loc_004830F8: mov var_14C, eax
  loc_004830FE: cmp var_14C, 00000000h
  loc_00483105: jnz 00481BA5h
  loc_0048310B: mov var_4, 00000068h
  loc_00483112: push 00000001h
  loc_00483114: call [004010F8h] ; __vbaOnError
  loc_0048311A: jmp 0048331Ch
  loc_0048311F: mov var_4, 0000006Bh
  loc_00483126: mov edx, 0041A1E8h ; "ConfiguraFormSQL"
  loc_0048312B: lea ecx, var_30
  loc_0048312E: call [004012B8h] ; __vbaStrCopy
  loc_00483134: mov edx, 00418428h ; "RotinasSQL"
  loc_00483139: lea ecx, var_2C
  loc_0048313C: call [004012B8h] ; __vbaStrCopy
  loc_00483142: lea ecx, var_30
  loc_00483145: push ecx
  loc_00483146: lea edx, var_2C
  loc_00483149: push edx
  loc_0048314A: call 004D89D0h
  loc_0048314F: mov var_134, eax
  loc_00483155: lea eax, var_30
  loc_00483158: push eax
  loc_00483159: lea ecx, var_2C
  loc_0048315C: push ecx
  loc_0048315D: push 00000002h
  loc_0048315F: call [004012C8h] ; __vbaFreeStrList
  loc_00483165: add esp, 0000000Ch
  loc_00483168: mov edx, var_134
  loc_0048316E: mov var_1B0, edx
  loc_00483174: cmp var_1B0, 00000003h
  loc_0048317B: jz 004831A1h
  loc_0048317D: cmp var_1B0, 00000004h
  loc_00483184: jz 004832FCh
  loc_0048318A: cmp var_1B0, 00000005h
  loc_00483191: jz 0048330Dh
  loc_00483197: jmp 0048331Ch
  loc_0048319C: jmp 0048331Ch
  loc_004831A1: mov var_4, 0000006Dh
  loc_004831A8: call [004012DCh] ; rtcErrObj
  loc_004831AE: push eax
  loc_004831AF: lea eax, var_38
  loc_004831B2: push eax
  loc_004831B3: call [004010FCh] ; __vbaObjSet
  loc_004831B9: mov var_118, eax
  loc_004831BF: mov var_70, 80020004h
  loc_004831C6: mov var_78, 0000000Ah
  loc_004831CD: mov var_60, 80020004h
  loc_004831D4: mov var_68, 0000000Ah
  loc_004831DB: mov var_50, 80020004h
  loc_004831E2: mov var_58, 0000000Ah
  loc_004831E9: mov var_40, 80020004h
  loc_004831F0: mov var_48, 0000000Ah
  loc_004831F7: call [004012DCh] ; rtcErrObj
  loc_004831FD: push eax
  loc_004831FE: lea ecx, var_34
  loc_00483201: push ecx
  loc_00483202: call [004010FCh] ; __vbaObjSet
  loc_00483208: mov var_110, eax
  loc_0048320E: lea edx, var_10C
  loc_00483214: push edx
  loc_00483215: mov eax, var_110
  loc_0048321B: mov ecx, [eax]
  loc_0048321D: mov edx, var_110
  loc_00483223: push edx
  loc_00483224: call [ecx+0000001Ch]
  loc_00483227: fnclex
  loc_00483229: mov var_114, eax
  loc_0048322F: cmp var_114, 00000000h
  loc_00483236: jge 0048325Bh
  loc_00483238: push 0000001Ch
  loc_0048323A: push 004188D4h
  loc_0048323F: mov eax, var_110
  loc_00483245: push eax
  loc_00483246: mov ecx, var_114
  loc_0048324C: push ecx
  loc_0048324D: call [004010A8h] ; __vbaHresultCheckObj
  loc_00483253: mov var_1B4, eax
  loc_00483259: jmp 00483265h
  loc_0048325B: mov var_1B4, 00000000h
  loc_00483265: lea edx, var_78
  loc_00483268: push edx
  loc_00483269: lea eax, var_68
  loc_0048326C: push eax
  loc_0048326D: lea ecx, var_58
  loc_00483270: push ecx
  loc_00483271: lea edx, var_48
  loc_00483274: push edx
  loc_00483275: mov eax, var_10C
  loc_0048327B: push eax
  loc_0048327C: mov ecx, var_118
  loc_00483282: mov edx, [ecx]
  loc_00483284: mov eax, var_118
  loc_0048328A: push eax
  loc_0048328B: call [edx+00000044h]
  loc_0048328E: fnclex
  loc_00483290: mov var_11C, eax
  loc_00483296: cmp var_11C, 00000000h
  loc_0048329D: jge 004832C2h
  loc_0048329F: push 00000044h
  loc_004832A1: push 004188D4h
  loc_004832A6: mov ecx, var_118
  loc_004832AC: push ecx
  loc_004832AD: mov edx, var_11C
  loc_004832B3: push edx
  loc_004832B4: call [004010A8h] ; __vbaHresultCheckObj
  loc_004832BA: mov var_1B8, eax
  loc_004832C0: jmp 004832CCh
  loc_004832C2: mov var_1B8, 00000000h
  loc_004832CC: lea eax, var_38
  loc_004832CF: push eax
  loc_004832D0: lea ecx, var_34
  loc_004832D3: push ecx
  loc_004832D4: push 00000002h
  loc_004832D6: call [00401058h] ; __vbaFreeObjList
  loc_004832DC: add esp, 0000000Ch
  loc_004832DF: lea edx, var_78
  loc_004832E2: push edx
  loc_004832E3: lea eax, var_68
  loc_004832E6: push eax
  loc_004832E7: lea ecx, var_58
  loc_004832EA: push ecx
  loc_004832EB: lea edx, var_48
  loc_004832EE: push edx
  loc_004832EF: push 00000004h
  loc_004832F1: call [0040104Ch] ; __vbaFreeVarList
  loc_004832F7: add esp, 00000014h
  loc_004832FA: jmp 0048331Ch
  loc_004832FC: mov var_4, 0000006Fh
  loc_00483303: push FFFFFFFEh
  loc_00483305: call [0040107Ch] ; __vbaResume
  loc_0048330B: jmp 0048331Ch
  loc_0048330D: mov var_4, 00000071h
  loc_00483314: push FFFFFFFFh
  loc_00483316: call [0040107Ch] ; __vbaResume
  loc_0048331C: call [004010E0h] ; __vbaExitProc
  loc_00483322: push 004833CFh
  loc_00483327: jmp 0048338Eh
  loc_00483329: lea eax, var_30
  loc_0048332C: push eax
  loc_0048332D: lea ecx, var_2C
  loc_00483330: push ecx
  loc_00483331: push 00000002h
  loc_00483333: call [004012C8h] ; __vbaFreeStrList
  loc_00483339: add esp, 0000000Ch
  loc_0048333C: lea edx, var_38
  loc_0048333F: push edx
  loc_00483340: lea eax, var_34
  loc_00483343: push eax
  loc_00483344: push 00000002h
  loc_00483346: call [00401058h] ; __vbaFreeObjList
  loc_0048334C: add esp, 0000000Ch
  loc_0048334F: lea ecx, var_C8
  loc_00483355: push ecx
  loc_00483356: lea edx, var_B8
  loc_0048335C: push edx
  loc_0048335D: lea eax, var_A8
  loc_00483363: push eax
  loc_00483364: lea ecx, var_98
  loc_0048336A: push ecx
  loc_0048336B: lea edx, var_88
  loc_00483371: push edx
  loc_00483372: lea eax, var_78
  loc_00483375: push eax
  loc_00483376: lea ecx, var_68
  loc_00483379: push ecx
  loc_0048337A: lea edx, var_58
  loc_0048337D: push edx
  loc_0048337E: lea eax, var_48
  loc_00483381: push eax
  loc_00483382: push 00000009h
  loc_00483384: call [0040104Ch] ; __vbaFreeVarList
  loc_0048338A: add esp, 00000028h
  loc_0048338D: ret
  loc_0048338E: lea ecx, var_130
  loc_00483394: push ecx
  loc_00483395: lea edx, var_12C
  loc_0048339B: push edx
  loc_0048339C: lea eax, var_128
  loc_004833A2: push eax
  loc_004833A3: lea ecx, var_124
  loc_004833A9: push ecx
  loc_004833AA: lea edx, var_120
  loc_004833B0: push edx
  loc_004833B1: push 00000005h
  loc_004833B3: call [00401058h] ; __vbaFreeObjList
  loc_004833B9: add esp, 00000018h
  loc_004833BC: lea ecx, var_24
  loc_004833BF: call [004013ACh] ; __vbaFreeObj
  loc_004833C5: lea ecx, var_28
  loc_004833C8: call [004013ACh] ; __vbaFreeObj
  loc_004833CE: ret
  loc_004833CF: mov ecx, var_20
  loc_004833D2: mov fs:[00000000h], ecx
  loc_004833D9: pop edi
  loc_004833DA: pop esi
  loc_004833DB: pop ebx
  loc_004833DC: mov esp, ebp
  loc_004833DE: pop ebp
  loc_004833DF: retn 0004h
End Sub

Private Sub Proc_3_1_4833F0() '4833F0
  loc_004833F0: push ebp
  loc_004833F1: mov ebp, esp
  loc_004833F3: sub esp, 00000018h
  loc_004833F6: push 0040C696h ; __vbaExceptHandler
  loc_004833FB: mov eax, fs:[00000000h]
  loc_00483401: push eax
  loc_00483402: mov fs:[00000000h], esp
  loc_00483409: mov eax, 000000DCh
  loc_0048340E: call 0040C690h ; __vbaChkstk
  loc_00483413: push ebx
  loc_00483414: push esi
  loc_00483415: push edi
  loc_00483416: mov var_18, esp
  loc_00483419: mov var_14, 00402510h ; "|"
  loc_00483420: mov var_10, 00000000h
  loc_00483427: mov var_C, 00000000h
  loc_0048342E: mov var_4, 00000001h
  loc_00483435: mov var_4, 00000002h
  loc_0048343C: push 00000001h
  loc_0048343E: call [004010F8h] ; __vbaOnError
  loc_00483444: mov var_4, 00000004h
  loc_0048344B: mov var_98, 0041A5ECh ; "hhmmss"
  loc_00483455: mov var_A0, 00000008h
  loc_0048345F: lea edx, var_A0
  loc_00483465: lea ecx, var_50
  loc_00483468: call [0040130Ch] ; __vbaVarDup
  loc_0048346E: lea eax, arg_C
  loc_00483471: mov var_88, eax
  loc_00483477: mov var_90, 00004007h
  loc_00483481: push 00000001h
  loc_00483483: push 00000001h
  loc_00483485: lea ecx, var_50
  loc_00483488: push ecx
  loc_00483489: lea edx, var_90
  loc_0048348F: push edx
  loc_00483490: lea eax, var_60
  loc_00483493: push eax
  loc_00483494: call [00401094h] ; rtcVarFromFormatVar
  loc_0048349A: lea ecx, var_60
  loc_0048349D: push ecx
  loc_0048349E: lea edx, var_34
  loc_004834A1: push edx
  loc_004834A2: call [00401268h] ; __vbaStrVarVal
  loc_004834A8: push eax
  loc_004834A9: call [004013B0h] ; rtcR8ValFromBstr
  loc_004834AF: call [00401140h] ; __vbaFpR8
  loc_004834B5: fcomp real8 ptr [004025E0h]
  loc_004834BB: fnstsw ax
  loc_004834BD: test ah, 40h
  loc_004834C0: jnz 004834CEh
  loc_004834C2: mov var_F0, 00000001h
  loc_004834CC: jmp 004834D8h
  loc_004834CE: mov var_F0, 00000000h
  loc_004834D8: mov eax, var_F0
  loc_004834DE: neg eax
  loc_004834E0: mov var_C8, ax
  loc_004834E7: lea ecx, var_34
  loc_004834EA: call [004013A8h] ; __vbaFreeStr
  loc_004834F0: lea ecx, var_60
  loc_004834F3: push ecx
  loc_004834F4: lea edx, var_50
  loc_004834F7: push edx
  loc_004834F8: push 00000002h
  loc_004834FA: call [0040104Ch] ; __vbaFreeVarList
  loc_00483500: add esp, 0000000Ch
  loc_00483503: movsx eax, var_C8
  loc_0048350A: test eax, eax
  loc_0048350C: jz 0048357Bh
  loc_0048350E: mov var_4, 00000006h
  loc_00483515: mov var_98, 0041A600h ; "mm/dd/yyyy hh:mm:ss"
  loc_0048351F: mov var_A0, 00000008h
  loc_00483529: lea edx, var_A0
  loc_0048352F: lea ecx, var_50
  loc_00483532: call [0040130Ch] ; __vbaVarDup
  loc_00483538: lea ecx, arg_C
  loc_0048353B: mov var_88, ecx
  loc_00483541: mov var_90, 00004007h
  loc_0048354B: push 00000001h
  loc_0048354D: push 00000001h
  loc_0048354F: lea edx, var_50
  loc_00483552: push edx
  loc_00483553: lea eax, var_90
  loc_00483559: push eax
  loc_0048355A: lea ecx, var_60
  loc_0048355D: push ecx
  loc_0048355E: call [00401094h] ; rtcVarFromFormatVar
  loc_00483564: lea edx, var_60
  loc_00483567: lea ecx, var_30
  loc_0048356A: call [00401028h] ; __vbaVarMove
  loc_00483570: lea ecx, var_50
  loc_00483573: call [00401034h] ; __vbaFreeVar
  loc_00483579: jmp 004835E6h
  loc_0048357B: mov var_4, 0000000Ah
  loc_00483582: mov var_98, 0041A62Ch ; "mm/dd/yyyy"
  loc_0048358C: mov var_A0, 00000008h
  loc_00483596: lea edx, var_A0
  loc_0048359C: lea ecx, var_50
  loc_0048359F: call [0040130Ch] ; __vbaVarDup
  loc_004835A5: lea edx, arg_C
  loc_004835A8: mov var_88, edx
  loc_004835AE: mov var_90, 00004007h
  loc_004835B8: push 00000001h
  loc_004835BA: push 00000001h
  loc_004835BC: lea eax, var_50
  loc_004835BF: push eax
  loc_004835C0: lea ecx, var_90
  loc_004835C6: push ecx
  loc_004835C7: lea edx, var_60
  loc_004835CA: push edx
  loc_004835CB: call [00401094h] ; rtcVarFromFormatVar
  loc_004835D1: lea edx, var_60
  loc_004835D4: lea ecx, var_30
  loc_004835D7: call [00401028h] ; __vbaVarMove
  loc_004835DD: lea ecx, var_50
  loc_004835E0: call [00401034h] ; __vbaFreeVar
  loc_004835E6: jmp 004837E8h
  loc_004835EB: mov var_4, 0000000Fh
  loc_004835F2: mov edx, 0041A5D0h ; "FormataData"
  loc_004835F7: lea ecx, var_38
  loc_004835FA: call [004012B8h] ; __vbaStrCopy
  loc_00483600: mov edx, 00418428h ; "RotinasSQL"
  loc_00483605: lea ecx, var_34
  loc_00483608: call [004012B8h] ; __vbaStrCopy
  loc_0048360E: lea eax, var_38
  loc_00483611: push eax
  loc_00483612: lea ecx, var_34
  loc_00483615: push ecx
  loc_00483616: call 004D89D0h
  loc_0048361B: mov var_D8, eax
  loc_00483621: lea edx, var_38
  loc_00483624: push edx
  loc_00483625: lea eax, var_34
  loc_00483628: push eax
  loc_00483629: push 00000002h
  loc_0048362B: call [004012C8h] ; __vbaFreeStrList
  loc_00483631: add esp, 0000000Ch
  loc_00483634: mov ecx, var_D8
  loc_0048363A: mov var_F4, ecx
  loc_00483640: cmp var_F4, 00000003h
  loc_00483647: jz 0048366Dh
  loc_00483649: cmp var_F4, 00000004h
  loc_00483650: jz 004837C8h
  loc_00483656: cmp var_F4, 00000005h
  loc_0048365D: jz 004837D9h
  loc_00483663: jmp 004837E8h
  loc_00483668: jmp 004837E8h
  loc_0048366D: mov var_4, 00000011h
  loc_00483674: call [004012DCh] ; rtcErrObj
  loc_0048367A: push eax
  loc_0048367B: lea edx, var_40
  loc_0048367E: push edx
  loc_0048367F: call [004010FCh] ; __vbaObjSet
  loc_00483685: mov var_D0, eax
  loc_0048368B: mov var_78, 80020004h
  loc_00483692: mov var_80, 0000000Ah
  loc_00483699: mov var_68, 80020004h
  loc_004836A0: mov var_70, 0000000Ah
  loc_004836A7: mov var_58, 80020004h
  loc_004836AE: mov var_60, 0000000Ah
  loc_004836B5: mov var_48, 80020004h
  loc_004836BC: mov var_50, 0000000Ah
  loc_004836C3: call [004012DCh] ; rtcErrObj
  loc_004836C9: push eax
  loc_004836CA: lea eax, var_3C
  loc_004836CD: push eax
  loc_004836CE: call [004010FCh] ; __vbaObjSet
  loc_004836D4: mov var_C8, eax
  loc_004836DA: lea ecx, var_C4
  loc_004836E0: push ecx
  loc_004836E1: mov edx, var_C8
  loc_004836E7: mov eax, [edx]
  loc_004836E9: mov ecx, var_C8
  loc_004836EF: push ecx
  loc_004836F0: call [eax+0000001Ch]
  loc_004836F3: fnclex
  loc_004836F5: mov var_CC, eax
  loc_004836FB: cmp var_CC, 00000000h
  loc_00483702: jge 00483727h
  loc_00483704: push 0000001Ch
  loc_00483706: push 004188D4h
  loc_0048370B: mov edx, var_C8
  loc_00483711: push edx
  loc_00483712: mov eax, var_CC
  loc_00483718: push eax
  loc_00483719: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048371F: mov var_F8, eax
  loc_00483725: jmp 00483731h
  loc_00483727: mov var_F8, 00000000h
  loc_00483731: lea ecx, var_80
  loc_00483734: push ecx
  loc_00483735: lea edx, var_70
  loc_00483738: push edx
  loc_00483739: lea eax, var_60
  loc_0048373C: push eax
  loc_0048373D: lea ecx, var_50
  loc_00483740: push ecx
  loc_00483741: mov edx, var_C4
  loc_00483747: push edx
  loc_00483748: mov eax, var_D0
  loc_0048374E: mov ecx, [eax]
  loc_00483750: mov edx, var_D0
  loc_00483756: push edx
  loc_00483757: call [ecx+00000044h]
  loc_0048375A: fnclex
  loc_0048375C: mov var_D4, eax
  loc_00483762: cmp var_D4, 00000000h
  loc_00483769: jge 0048378Eh
  loc_0048376B: push 00000044h
  loc_0048376D: push 004188D4h
  loc_00483772: mov eax, var_D0
  loc_00483778: push eax
  loc_00483779: mov ecx, var_D4
  loc_0048377F: push ecx
  loc_00483780: call [004010A8h] ; __vbaHresultCheckObj
  loc_00483786: mov var_FC, eax
  loc_0048378C: jmp 00483798h
  loc_0048378E: mov var_FC, 00000000h
  loc_00483798: lea edx, var_40
  loc_0048379B: push edx
  loc_0048379C: lea eax, var_3C
  loc_0048379F: push eax
  loc_004837A0: push 00000002h
  loc_004837A2: call [00401058h] ; __vbaFreeObjList
  loc_004837A8: add esp, 0000000Ch
  loc_004837AB: lea ecx, var_80
  loc_004837AE: push ecx
  loc_004837AF: lea edx, var_70
  loc_004837B2: push edx
  loc_004837B3: lea eax, var_60
  loc_004837B6: push eax
  loc_004837B7: lea ecx, var_50
  loc_004837BA: push ecx
  loc_004837BB: push 00000004h
  loc_004837BD: call [0040104Ch] ; __vbaFreeVarList
  loc_004837C3: add esp, 00000014h
  loc_004837C6: jmp 004837E8h
  loc_004837C8: mov var_4, 00000013h
  loc_004837CF: push FFFFFFFEh
  loc_004837D1: call [0040107Ch] ; __vbaResume
  loc_004837D7: jmp 004837E8h
  loc_004837D9: mov var_4, 00000015h
  loc_004837E0: push FFFFFFFFh
  loc_004837E2: call [0040107Ch] ; __vbaResume
  loc_004837E8: call [004010E0h] ; __vbaExitProc
  loc_004837EE: fwait
  loc_004837EF: push 0048384Ch
  loc_004837F4: jmp 0048384Bh
  loc_004837F6: mov edx, var_10
  loc_004837F9: and edx, 00000004h
  loc_004837FC: test edx, edx
  loc_004837FE: jz 00483809h
  loc_00483800: lea ecx, var_30
  loc_00483803: call [00401034h] ; __vbaFreeVar
  loc_00483809: lea eax, var_38
  loc_0048380C: push eax
  loc_0048380D: lea ecx, var_34
  loc_00483810: push ecx
  loc_00483811: push 00000002h
  loc_00483813: call [004012C8h] ; __vbaFreeStrList
  loc_00483819: add esp, 0000000Ch
  loc_0048381C: lea edx, var_40
  loc_0048381F: push edx
  loc_00483820: lea eax, var_3C
  loc_00483823: push eax
  loc_00483824: push 00000002h
  loc_00483826: call [00401058h] ; __vbaFreeObjList
  loc_0048382C: add esp, 0000000Ch
  loc_0048382F: lea ecx, var_80
  loc_00483832: push ecx
  loc_00483833: lea edx, var_70
  loc_00483836: push edx
  loc_00483837: lea eax, var_60
  loc_0048383A: push eax
  loc_0048383B: lea ecx, var_50
  loc_0048383E: push ecx
  loc_0048383F: push 00000004h
  loc_00483841: call [0040104Ch] ; __vbaFreeVarList
  loc_00483847: add esp, 00000014h
  loc_0048384A: ret
  loc_0048384B: ret
  loc_0048384C: mov edx, arg_8
  loc_0048384F: mov eax, var_30
  loc_00483852: mov [edx], eax
  loc_00483854: mov ecx, var_2C
  loc_00483857: mov [edx+00000004h], ecx
  loc_0048385A: mov eax, var_28
  loc_0048385D: mov [edx+00000008h], eax
  loc_00483860: mov ecx, var_24
  loc_00483863: mov [edx+0000000Ch], ecx
  loc_00483866: mov eax, arg_8
  loc_00483869: mov ecx, var_20
  loc_0048386C: mov fs:[00000000h], ecx
  loc_00483873: pop edi
  loc_00483874: pop esi
  loc_00483875: pop ebx
  loc_00483876: mov esp, ebp
  loc_00483878: pop ebp
  loc_00483879: retn 000Ch
End Sub

Private Sub Proc_3_2_483880() '483880
  loc_00483880: push ebp
  loc_00483881: mov ebp, esp
  loc_00483883: sub esp, 00000018h
  loc_00483886: push 0040C696h ; __vbaExceptHandler
  loc_0048388B: mov eax, fs:[00000000h]
  loc_00483891: push eax
  loc_00483892: mov fs:[00000000h], esp
  loc_00483899: mov eax, 000003A0h
  loc_0048389E: call 0040C690h ; __vbaChkstk
  loc_004838A3: push ebx
  loc_004838A4: push esi
  loc_004838A5: push edi
  loc_004838A6: mov var_18, esp
  loc_004838A9: mov var_14, 004025E8h
  loc_004838B0: mov var_10, 00000000h
  loc_004838B7: mov var_C, 00000000h
  loc_004838BE: mov var_4, 00000001h
  loc_004838C5: mov var_4, 00000002h
  loc_004838CC: push 00000001h
  loc_004838CE: call [004010F8h] ; __vbaOnError
  loc_004838D4: mov var_4, 00000004h
  loc_004838DB: push 00000002h
  loc_004838DD: call [004010F8h] ; __vbaOnError
  loc_004838E3: mov var_4, 00000006h
  loc_004838EA: mov var_1D8, 00418F58h
  loc_004838F4: mov var_1E0, 00000008h
  loc_004838FE: mov eax, 00000010h
  loc_00483903: call 0040C690h ; __vbaChkstk
  loc_00483908: mov eax, esp
  loc_0048390A: mov ecx, var_1E0
  loc_00483910: mov [eax], ecx
  loc_00483912: mov edx, var_1DC
  loc_00483918: mov [eax+00000004h], edx
  loc_0048391B: mov ecx, var_1D8
  loc_00483921: mov [eax+00000008h], ecx
  loc_00483924: mov edx, var_1D4
  loc_0048392A: mov [eax+0000000Ch], edx
  loc_0048392D: push 0041A6ACh ; "Cliente"
  loc_00483932: mov eax, arg_8
  loc_00483935: mov ecx, [eax]
  loc_00483937: push ecx
  loc_00483938: push 0041A694h ; "META.INI"
  loc_0048393D: call [004012ECh] ; rtcGetSetting
  loc_00483943: mov edx, eax
  loc_00483945: lea ecx, var_38
  loc_00483948: call [00401358h] ; __vbaStrMove
  loc_0048394E: push eax
  loc_0048394F: push 0041A6C0h ; "META_SISTEMAS"
  loc_00483954: call [00401130h] ; __vbaStrTextCmp
  loc_0048395A: neg eax
  loc_0048395C: sbb eax, eax
  loc_0048395E: neg eax
  loc_00483960: neg eax
  loc_00483962: mov var_284, ax
  loc_00483969: lea ecx, var_38
  loc_0048396C: call [004013A8h] ; __vbaFreeStr
  loc_00483972: movsx edx, var_284
  loc_00483979: test edx, edx
  loc_0048397B: jz 00485767h
  loc_00483981: mov var_4, 00000009h
  loc_00483988: cmp var_24, 00000000h
  loc_0048398C: jnz 004839A8h
  loc_0048398E: lea eax, var_24
  loc_00483991: push eax
  loc_00483992: push 0041A6ECh
  loc_00483997: call [0040129Ch] ; __vbaNew2
  loc_0048399D: lea ecx, var_24
  loc_004839A0: mov var_30C, ecx
  loc_004839A6: jmp 004839B1h
  loc_004839A8: lea edx, var_24
  loc_004839AB: mov var_30C, edx
  loc_004839B1: mov eax, var_30C
  loc_004839B7: mov ecx, [eax]
  loc_004839B9: push ecx
  loc_004839BA: lea edx, var_2F0
  loc_004839C0: push edx
  loc_004839C1: call [00401108h] ; __vbaObjSetAddref
  loc_004839C7: mov var_4, 0000000Bh
  loc_004839CE: cmp [004DC0A8h], 00000000h
  loc_004839D5: jnz 004839F3h
  loc_004839D7: push 004DC0A8h
  loc_004839DC: push 00419654h
  loc_004839E1: call [0040129Ch] ; __vbaNew2
  loc_004839E7: mov var_310, 004DC0A8h
  loc_004839F1: jmp 004839FDh
  loc_004839F3: mov var_310, 004DC0A8h
  loc_004839FD: mov eax, var_310
  loc_00483A03: mov ecx, [eax]
  loc_00483A05: mov var_1D8, ecx
  loc_00483A0B: mov var_1E0, 00000009h
  loc_00483A15: mov eax, 00000010h
  loc_00483A1A: call 0040C690h ; __vbaChkstk
  loc_00483A1F: mov edx, esp
  loc_00483A21: mov eax, var_1E0
  loc_00483A27: mov [edx], eax
  loc_00483A29: mov ecx, var_1DC
  loc_00483A2F: mov [edx+00000004h], ecx
  loc_00483A32: mov eax, var_1D8
  loc_00483A38: mov [edx+00000008h], eax
  loc_00483A3B: mov ecx, var_1D4
  loc_00483A41: mov [edx+0000000Ch], ecx
  loc_00483A44: mov edx, var_2F0
  loc_00483A4A: mov eax, [edx]
  loc_00483A4C: mov ecx, var_2F0
  loc_00483A52: push ecx
  loc_00483A53: call [eax+0000002Ch]
  loc_00483A56: fnclex
  loc_00483A58: mov var_284, eax
  loc_00483A5E: cmp var_284, 00000000h
  loc_00483A65: jge 00483A8Ah
  loc_00483A67: push 0000002Ch
  loc_00483A69: push 00419CCCh
  loc_00483A6E: mov edx, var_2F0
  loc_00483A74: push edx
  loc_00483A75: mov eax, var_284
  loc_00483A7B: push eax
  loc_00483A7C: call [004010A8h] ; __vbaHresultCheckObj
  loc_00483A82: mov var_314, eax
  loc_00483A88: jmp 00483A94h
  loc_00483A8A: mov var_314, 00000000h
  loc_00483A94: mov var_4, 0000000Dh
  loc_00483A9B: mov var_1D8, 80020004h
  loc_00483AA5: mov var_1E0, 0000000Ah
  loc_00483AAF: push 0041A700h ; "Select * From Versao Where Modulo = '"
  loc_00483AB4: mov ecx, arg_C
  loc_00483AB7: mov edx, [ecx]
  loc_00483AB9: push edx
  loc_00483ABA: call [00401084h] ; __vbaStrCat
  loc_00483AC0: mov edx, eax
  loc_00483AC2: lea ecx, var_38
  loc_00483AC5: call [00401358h] ; __vbaStrMove
  loc_00483ACB: push eax
  loc_00483ACC: push 0041A750h ; "'"
  loc_00483AD1: call [00401084h] ; __vbaStrCat
  loc_00483AD7: mov var_88, eax
  loc_00483ADD: mov var_90, 00000008h
  loc_00483AE7: push FFFFFFFFh
  loc_00483AE9: push FFFFFFFFh
  loc_00483AEB: push FFFFFFFFh
  loc_00483AED: mov eax, 00000010h
  loc_00483AF2: call 0040C690h ; __vbaChkstk
  loc_00483AF7: mov eax, esp
  loc_00483AF9: mov ecx, var_1E0
  loc_00483AFF: mov [eax], ecx
  loc_00483B01: mov edx, var_1DC
  loc_00483B07: mov [eax+00000004h], edx
  loc_00483B0A: mov ecx, var_1D8
  loc_00483B10: mov [eax+00000008h], ecx
  loc_00483B13: mov edx, var_1D4
  loc_00483B19: mov [eax+0000000Ch], edx
  loc_00483B1C: mov eax, 00000010h
  loc_00483B21: call 0040C690h ; __vbaChkstk
  loc_00483B26: mov eax, esp
  loc_00483B28: mov ecx, var_90
  loc_00483B2E: mov [eax], ecx
  loc_00483B30: mov edx, var_8C
  loc_00483B36: mov [eax+00000004h], edx
  loc_00483B39: mov ecx, var_88
  loc_00483B3F: mov [eax+00000008h], ecx
  loc_00483B42: mov edx, var_84
  loc_00483B48: mov [eax+0000000Ch], edx
  loc_00483B4B: mov eax, var_2F0
  loc_00483B51: mov ecx, [eax]
  loc_00483B53: mov edx, var_2F0
  loc_00483B59: push edx
  loc_00483B5A: call [ecx+000000A0h]
  loc_00483B60: fnclex
  loc_00483B62: mov var_284, eax
  loc_00483B68: cmp var_284, 00000000h
  loc_00483B6F: jge 00483B97h
  loc_00483B71: push 000000A0h
  loc_00483B76: push 00419CCCh
  loc_00483B7B: mov eax, var_2F0
  loc_00483B81: push eax
  loc_00483B82: mov ecx, var_284
  loc_00483B88: push ecx
  loc_00483B89: call [004010A8h] ; __vbaHresultCheckObj
  loc_00483B8F: mov var_318, eax
  loc_00483B95: jmp 00483BA1h
  loc_00483B97: mov var_318, 00000000h
  loc_00483BA1: lea ecx, var_38
  loc_00483BA4: call [004013A8h] ; __vbaFreeStr
  loc_00483BAA: lea ecx, var_90
  loc_00483BB0: call [00401034h] ; __vbaFreeVar
  loc_00483BB6: mov var_4, 0000000Fh
  loc_00483BBD: lea edx, var_274
  loc_00483BC3: push edx
  loc_00483BC4: mov eax, var_2F0
  loc_00483BCA: mov ecx, [eax]
  loc_00483BCC: mov edx, var_2F0
  loc_00483BD2: push edx
  loc_00483BD3: call [ecx+00000034h]
  loc_00483BD6: fnclex
  loc_00483BD8: mov var_284, eax
  loc_00483BDE: cmp var_284, 00000000h
  loc_00483BE5: jge 00483C0Ah
  loc_00483BE7: push 00000034h
  loc_00483BE9: push 00419CCCh
  loc_00483BEE: mov eax, var_2F0
  loc_00483BF4: push eax
  loc_00483BF5: mov ecx, var_284
  loc_00483BFB: push ecx
  loc_00483BFC: call [004010A8h] ; __vbaHresultCheckObj
  loc_00483C02: mov var_31C, eax
  loc_00483C08: jmp 00483C14h
  loc_00483C0A: mov var_31C, 00000000h
  loc_00483C14: lea edx, var_278
  loc_00483C1A: push edx
  loc_00483C1B: mov eax, var_2F0
  loc_00483C21: mov ecx, [eax]
  loc_00483C23: mov edx, var_2F0
  loc_00483C29: push edx
  loc_00483C2A: call [ecx+00000050h]
  loc_00483C2D: fnclex
  loc_00483C2F: mov var_288, eax
  loc_00483C35: cmp var_288, 00000000h
  loc_00483C3C: jge 00483C61h
  loc_00483C3E: push 00000050h
  loc_00483C40: push 00419CCCh
  loc_00483C45: mov eax, var_2F0
  loc_00483C4B: push eax
  loc_00483C4C: mov ecx, var_288
  loc_00483C52: push ecx
  loc_00483C53: call [004010A8h] ; __vbaHresultCheckObj
  loc_00483C59: mov var_320, eax
  loc_00483C5F: jmp 00483C6Bh
  loc_00483C61: mov var_320, 00000000h
  loc_00483C6B: movsx edx, var_274
  loc_00483C72: neg edx
  loc_00483C74: sbb edx, edx
  loc_00483C76: inc edx
  loc_00483C77: movsx eax, var_278
  loc_00483C7E: neg eax
  loc_00483C80: sbb eax, eax
  loc_00483C82: inc eax
  loc_00483C83: or edx, eax
  loc_00483C85: test edx, edx
  loc_00483C87: jz 004856F2h
  loc_00483C8D: mov var_4, 00000012h
  loc_00483C94: lea ecx, var_60
  loc_00483C97: push ecx
  loc_00483C98: mov edx, var_2F0
  loc_00483C9E: mov eax, [edx]
  loc_00483CA0: mov ecx, var_2F0
  loc_00483CA6: push ecx
  loc_00483CA7: call [eax+00000054h]
  loc_00483CAA: fnclex
  loc_00483CAC: mov var_284, eax
  loc_00483CB2: cmp var_284, 00000000h
  loc_00483CB9: jge 00483CDEh
  loc_00483CBB: push 00000054h
  loc_00483CBD: push 00419CCCh
  loc_00483CC2: mov edx, var_2F0
  loc_00483CC8: push edx
  loc_00483CC9: mov eax, var_284
  loc_00483CCF: push eax
  loc_00483CD0: call [004010A8h] ; __vbaHresultCheckObj
  loc_00483CD6: mov var_324, eax
  loc_00483CDC: jmp 00483CE8h
  loc_00483CDE: mov var_324, 00000000h
  loc_00483CE8: mov ecx, var_60
  loc_00483CEB: mov var_288, ecx
  loc_00483CF1: mov var_1D8, 0041A758h ; "VersaoMaior"
  loc_00483CFB: mov var_1E0, 00000008h
  loc_00483D05: lea edx, var_64
  loc_00483D08: push edx
  loc_00483D09: mov eax, 00000010h
  loc_00483D0E: call 0040C690h ; __vbaChkstk
  loc_00483D13: mov eax, esp
  loc_00483D15: mov ecx, var_1E0
  loc_00483D1B: mov [eax], ecx
  loc_00483D1D: mov edx, var_1DC
  loc_00483D23: mov [eax+00000004h], edx
  loc_00483D26: mov ecx, var_1D8
  loc_00483D2C: mov [eax+00000008h], ecx
  loc_00483D2F: mov edx, var_1D4
  loc_00483D35: mov [eax+0000000Ch], edx
  loc_00483D38: mov eax, var_288
  loc_00483D3E: mov ecx, [eax]
  loc_00483D40: mov edx, var_288
  loc_00483D46: push edx
  loc_00483D47: call [ecx+00000028h]
  loc_00483D4A: fnclex
  loc_00483D4C: mov var_28C, eax
  loc_00483D52: cmp var_28C, 00000000h
  loc_00483D59: jge 00483D7Eh
  loc_00483D5B: push 00000028h
  loc_00483D5D: push 00419D9Ch
  loc_00483D62: mov eax, var_288
  loc_00483D68: push eax
  loc_00483D69: mov ecx, var_28C
  loc_00483D6F: push ecx
  loc_00483D70: call [004010A8h] ; __vbaHresultCheckObj
  loc_00483D76: mov var_328, eax
  loc_00483D7C: jmp 00483D88h
  loc_00483D7E: mov var_328, 00000000h
  loc_00483D88: mov edx, var_64
  loc_00483D8B: mov var_290, edx
  loc_00483D91: lea eax, var_90
  loc_00483D97: push eax
  loc_00483D98: mov ecx, var_290
  loc_00483D9E: mov edx, [ecx]
  loc_00483DA0: mov eax, var_290
  loc_00483DA6: push eax
  loc_00483DA7: call [edx+00000034h]
  loc_00483DAA: fnclex
  loc_00483DAC: mov var_294, eax
  loc_00483DB2: cmp var_294, 00000000h
  loc_00483DB9: jge 00483DDEh
  loc_00483DBB: push 00000034h
  loc_00483DBD: push 00419CDCh
  loc_00483DC2: mov ecx, var_290
  loc_00483DC8: push ecx
  loc_00483DC9: mov edx, var_294
  loc_00483DCF: push edx
  loc_00483DD0: call [004010A8h] ; __vbaHresultCheckObj
  loc_00483DD6: mov var_32C, eax
  loc_00483DDC: jmp 00483DE8h
  loc_00483DDE: mov var_32C, 00000000h
  loc_00483DE8: mov var_1E8, 004193D0h ; "."
  loc_00483DF2: mov var_1F0, 00000008h
  loc_00483DFC: lea eax, var_68
  loc_00483DFF: push eax
  loc_00483E00: mov ecx, var_2F0
  loc_00483E06: mov edx, [ecx]
  loc_00483E08: mov eax, var_2F0
  loc_00483E0E: push eax
  loc_00483E0F: call [edx+00000054h]
  loc_00483E12: fnclex
  loc_00483E14: mov var_298, eax
  loc_00483E1A: cmp var_298, 00000000h
  loc_00483E21: jge 00483E46h
  loc_00483E23: push 00000054h
  loc_00483E25: push 00419CCCh
  loc_00483E2A: mov ecx, var_2F0
  loc_00483E30: push ecx
  loc_00483E31: mov edx, var_298
  loc_00483E37: push edx
  loc_00483E38: call [004010A8h] ; __vbaHresultCheckObj
  loc_00483E3E: mov var_330, eax
  loc_00483E44: jmp 00483E50h
  loc_00483E46: mov var_330, 00000000h
  loc_00483E50: mov eax, var_68
  loc_00483E53: mov var_29C, eax
  loc_00483E59: mov var_1F8, 0041A774h ; "VersaoMenor"
  loc_00483E63: mov var_200, 00000008h
  loc_00483E6D: lea ecx, var_6C
  loc_00483E70: push ecx
  loc_00483E71: mov eax, 00000010h
  loc_00483E76: call 0040C690h ; __vbaChkstk
  loc_00483E7B: mov edx, esp
  loc_00483E7D: mov eax, var_200
  loc_00483E83: mov [edx], eax
  loc_00483E85: mov ecx, var_1FC
  loc_00483E8B: mov [edx+00000004h], ecx
  loc_00483E8E: mov eax, var_1F8
  loc_00483E94: mov [edx+00000008h], eax
  loc_00483E97: mov ecx, var_1F4
  loc_00483E9D: mov [edx+0000000Ch], ecx
  loc_00483EA0: mov edx, var_29C
  loc_00483EA6: mov eax, [edx]
  loc_00483EA8: mov ecx, var_29C
  loc_00483EAE: push ecx
  loc_00483EAF: call [eax+00000028h]
  loc_00483EB2: fnclex
  loc_00483EB4: mov var_2A0, eax
  loc_00483EBA: cmp var_2A0, 00000000h
  loc_00483EC1: jge 00483EE6h
  loc_00483EC3: push 00000028h
  loc_00483EC5: push 00419D9Ch
  loc_00483ECA: mov edx, var_29C
  loc_00483ED0: push edx
  loc_00483ED1: mov eax, var_2A0
  loc_00483ED7: push eax
  loc_00483ED8: call [004010A8h] ; __vbaHresultCheckObj
  loc_00483EDE: mov var_334, eax
  loc_00483EE4: jmp 00483EF0h
  loc_00483EE6: mov var_334, 00000000h
  loc_00483EF0: mov ecx, var_6C
  loc_00483EF3: mov var_2A4, ecx
  loc_00483EF9: lea edx, var_B0
  loc_00483EFF: push edx
  loc_00483F00: mov eax, var_2A4
  loc_00483F06: mov ecx, [eax]
  loc_00483F08: mov edx, var_2A4
  loc_00483F0E: push edx
  loc_00483F0F: call [ecx+00000034h]
  loc_00483F12: fnclex
  loc_00483F14: mov var_2A8, eax
  loc_00483F1A: cmp var_2A8, 00000000h
  loc_00483F21: jge 00483F46h
  loc_00483F23: push 00000034h
  loc_00483F25: push 00419CDCh
  loc_00483F2A: mov eax, var_2A4
  loc_00483F30: push eax
  loc_00483F31: mov ecx, var_2A8
  loc_00483F37: push ecx
  loc_00483F38: call [004010A8h] ; __vbaHresultCheckObj
  loc_00483F3E: mov var_338, eax
  loc_00483F44: jmp 00483F50h
  loc_00483F46: mov var_338, 00000000h
  loc_00483F50: mov var_208, 004193D0h ; "."
  loc_00483F5A: mov var_210, 00000008h
  loc_00483F64: lea edx, var_70
  loc_00483F67: push edx
  loc_00483F68: mov eax, var_2F0
  loc_00483F6E: mov ecx, [eax]
  loc_00483F70: mov edx, var_2F0
  loc_00483F76: push edx
  loc_00483F77: call [ecx+00000054h]
  loc_00483F7A: fnclex
  loc_00483F7C: mov var_2AC, eax
  loc_00483F82: cmp var_2AC, 00000000h
  loc_00483F89: jge 00483FAEh
  loc_00483F8B: push 00000054h
  loc_00483F8D: push 00419CCCh
  loc_00483F92: mov eax, var_2F0
  loc_00483F98: push eax
  loc_00483F99: mov ecx, var_2AC
  loc_00483F9F: push ecx
  loc_00483FA0: call [004010A8h] ; __vbaHresultCheckObj
  loc_00483FA6: mov var_33C, eax
  loc_00483FAC: jmp 00483FB8h
  loc_00483FAE: mov var_33C, 00000000h
  loc_00483FB8: mov edx, var_70
  loc_00483FBB: mov var_2B0, edx
  loc_00483FC1: mov var_218, 0041A790h ; "Revisao"
  loc_00483FCB: mov var_220, 00000008h
  loc_00483FD5: lea eax, var_74
  loc_00483FD8: push eax
  loc_00483FD9: mov eax, 00000010h
  loc_00483FDE: call 0040C690h ; __vbaChkstk
  loc_00483FE3: mov ecx, esp
  loc_00483FE5: mov edx, var_220
  loc_00483FEB: mov [ecx], edx
  loc_00483FED: mov eax, var_21C
  loc_00483FF3: mov [ecx+00000004h], eax
  loc_00483FF6: mov edx, var_218
  loc_00483FFC: mov [ecx+00000008h], edx
  loc_00483FFF: mov eax, var_214
  loc_00484005: mov [ecx+0000000Ch], eax
  loc_00484008: mov ecx, var_2B0
  loc_0048400E: mov edx, [ecx]
  loc_00484010: mov eax, var_2B0
  loc_00484016: push eax
  loc_00484017: call [edx+00000028h]
  loc_0048401A: fnclex
  loc_0048401C: mov var_2B4, eax
  loc_00484022: cmp var_2B4, 00000000h
  loc_00484029: jge 0048404Eh
  loc_0048402B: push 00000028h
  loc_0048402D: push 00419D9Ch
  loc_00484032: mov ecx, var_2B0
  loc_00484038: push ecx
  loc_00484039: mov edx, var_2B4
  loc_0048403F: push edx
  loc_00484040: call [004010A8h] ; __vbaHresultCheckObj
  loc_00484046: mov var_340, eax
  loc_0048404C: jmp 00484058h
  loc_0048404E: mov var_340, 00000000h
  loc_00484058: mov eax, var_74
  loc_0048405B: mov var_2B8, eax
  loc_00484061: lea ecx, var_E0
  loc_00484067: push ecx
  loc_00484068: mov edx, var_2B8
  loc_0048406E: mov eax, [edx]
  loc_00484070: mov ecx, var_2B8
  loc_00484076: push ecx
  loc_00484077: call [eax+00000034h]
  loc_0048407A: fnclex
  loc_0048407C: mov var_2BC, eax
  loc_00484082: cmp var_2BC, 00000000h
  loc_00484089: jge 004840AEh
  loc_0048408B: push 00000034h
  loc_0048408D: push 00419CDCh
  loc_00484092: mov edx, var_2B8
  loc_00484098: push edx
  loc_00484099: mov eax, var_2BC
  loc_0048409F: push eax
  loc_004840A0: call [004010A8h] ; __vbaHresultCheckObj
  loc_004840A6: mov var_344, eax
  loc_004840AC: jmp 004840B8h
  loc_004840AE: mov var_344, 00000000h
  loc_004840B8: lea ecx, var_90
  loc_004840BE: push ecx
  loc_004840BF: lea edx, var_1F0
  loc_004840C5: push edx
  loc_004840C6: lea eax, var_A0
  loc_004840CC: push eax
  loc_004840CD: call [0040126Ch] ; __vbaVarCat
  loc_004840D3: push eax
  loc_004840D4: lea ecx, var_B0
  loc_004840DA: push ecx
  loc_004840DB: lea edx, var_C0
  loc_004840E1: push edx
  loc_004840E2: call [0040126Ch] ; __vbaVarCat
  loc_004840E8: push eax
  loc_004840E9: lea eax, var_210
  loc_004840EF: push eax
  loc_004840F0: lea ecx, var_D0
  loc_004840F6: push ecx
  loc_004840F7: call [0040126Ch] ; __vbaVarCat
  loc_004840FD: push eax
  loc_004840FE: lea edx, var_E0
  loc_00484104: push edx
  loc_00484105: lea eax, var_F0
  loc_0048410B: push eax
  loc_0048410C: call [0040126Ch] ; __vbaVarCat
  loc_00484112: push eax
  loc_00484113: call [00401040h] ; __vbaStrVarMove
  loc_00484119: mov edx, eax
  loc_0048411B: lea ecx, var_28
  loc_0048411E: call [00401358h] ; __vbaStrMove
  loc_00484124: lea ecx, var_74
  loc_00484127: push ecx
  loc_00484128: lea edx, var_70
  loc_0048412B: push edx
  loc_0048412C: lea eax, var_6C
  loc_0048412F: push eax
  loc_00484130: lea ecx, var_68
  loc_00484133: push ecx
  loc_00484134: lea edx, var_64
  loc_00484137: push edx
  loc_00484138: lea eax, var_60
  loc_0048413B: push eax
  loc_0048413C: push 00000006h
  loc_0048413E: call [00401058h] ; __vbaFreeObjList
  loc_00484144: add esp, 0000001Ch
  loc_00484147: lea ecx, var_F0
  loc_0048414D: push ecx
  loc_0048414E: lea edx, var_E0
  loc_00484154: push edx
  loc_00484155: lea eax, var_D0
  loc_0048415B: push eax
  loc_0048415C: lea ecx, var_C0
  loc_00484162: push ecx
  loc_00484163: lea edx, var_B0
  loc_00484169: push edx
  loc_0048416A: lea eax, var_A0
  loc_00484170: push eax
  loc_00484171: lea ecx, var_90
  loc_00484177: push ecx
  loc_00484178: push 00000007h
  loc_0048417A: call [0040104Ch] ; __vbaFreeVarList
  loc_00484180: add esp, 00000020h
  loc_00484183: mov var_4, 00000014h
  loc_0048418A: cmp [004DCB20h], 00000000h
  loc_00484191: jnz 004841AFh
  loc_00484193: push 004DCB20h
  loc_00484198: push 00419C8Ch
  loc_0048419D: call [0040129Ch] ; __vbaNew2
  loc_004841A3: mov var_348, 004DCB20h
  loc_004841AD: jmp 004841B9h
  loc_004841AF: mov var_348, 004DCB20h
  loc_004841B9: mov edx, var_348
  loc_004841BF: mov eax, [edx]
  loc_004841C1: mov var_284, eax
  loc_004841C7: lea ecx, var_60
  loc_004841CA: push ecx
  loc_004841CB: mov edx, var_284
  loc_004841D1: mov eax, [edx]
  loc_004841D3: mov ecx, var_284
  loc_004841D9: push ecx
  loc_004841DA: call [eax+00000014h]
  loc_004841DD: fnclex
  loc_004841DF: mov var_288, eax
  loc_004841E5: cmp var_288, 00000000h
  loc_004841EC: jge 00484211h
  loc_004841EE: push 00000014h
  loc_004841F0: push 00419C7Ch
  loc_004841F5: mov edx, var_284
  loc_004841FB: push edx
  loc_004841FC: mov eax, var_288
  loc_00484202: push eax
  loc_00484203: call [004010A8h] ; __vbaHresultCheckObj
  loc_00484209: mov var_34C, eax
  loc_0048420F: jmp 0048421Bh
  loc_00484211: mov var_34C, 00000000h
  loc_0048421B: mov ecx, var_60
  loc_0048421E: mov var_28C, ecx
  loc_00484224: lea edx, var_274
  loc_0048422A: push edx
  loc_0048422B: mov eax, var_28C
  loc_00484231: mov ecx, [eax]
  loc_00484233: mov edx, var_28C
  loc_00484239: push edx
  loc_0048423A: call [ecx+000000B8h]
  loc_00484240: fnclex
  loc_00484242: mov var_290, eax
  loc_00484248: cmp var_290, 00000000h
  loc_0048424F: jge 00484277h
  loc_00484251: push 000000B8h
  loc_00484256: push 0041A7A0h
  loc_0048425B: mov eax, var_28C
  loc_00484261: push eax
  loc_00484262: mov ecx, var_290
  loc_00484268: push ecx
  loc_00484269: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048426F: mov var_350, eax
  loc_00484275: jmp 00484281h
  loc_00484277: mov var_350, 00000000h
  loc_00484281: cmp [004DCB20h], 00000000h
  loc_00484288: jnz 004842A6h
  loc_0048428A: push 004DCB20h
  loc_0048428F: push 00419C8Ch
  loc_00484294: call [0040129Ch] ; __vbaNew2
  loc_0048429A: mov var_354, 004DCB20h
  loc_004842A4: jmp 004842B0h
  loc_004842A6: mov var_354, 004DCB20h
  loc_004842B0: mov edx, var_354
  loc_004842B6: mov eax, [edx]
  loc_004842B8: mov var_294, eax
  loc_004842BE: lea ecx, var_64
  loc_004842C1: push ecx
  loc_004842C2: mov edx, var_294
  loc_004842C8: mov eax, [edx]
  loc_004842CA: mov ecx, var_294
  loc_004842D0: push ecx
  loc_004842D1: call [eax+00000014h]
  loc_004842D4: fnclex
  loc_004842D6: mov var_298, eax
  loc_004842DC: cmp var_298, 00000000h
  loc_004842E3: jge 00484308h
  loc_004842E5: push 00000014h
  loc_004842E7: push 00419C7Ch
  loc_004842EC: mov edx, var_294
  loc_004842F2: push edx
  loc_004842F3: mov eax, var_298
  loc_004842F9: push eax
  loc_004842FA: call [004010A8h] ; __vbaHresultCheckObj
  loc_00484300: mov var_358, eax
  loc_00484306: jmp 00484312h
  loc_00484308: mov var_358, 00000000h
  loc_00484312: mov ecx, var_64
  loc_00484315: mov var_29C, ecx
  loc_0048431B: lea edx, var_278
  loc_00484321: push edx
  loc_00484322: mov eax, var_29C
  loc_00484328: mov ecx, [eax]
  loc_0048432A: mov edx, var_29C
  loc_00484330: push edx
  loc_00484331: call [ecx+000000C0h]
  loc_00484337: fnclex
  loc_00484339: mov var_2A0, eax
  loc_0048433F: cmp var_2A0, 00000000h
  loc_00484346: jge 0048436Eh
  loc_00484348: push 000000C0h
  loc_0048434D: push 0041A7A0h
  loc_00484352: mov eax, var_29C
  loc_00484358: push eax
  loc_00484359: mov ecx, var_2A0
  loc_0048435F: push ecx
  loc_00484360: call [004010A8h] ; __vbaHresultCheckObj
  loc_00484366: mov var_35C, eax
  loc_0048436C: jmp 00484378h
  loc_0048436E: mov var_35C, 00000000h
  loc_00484378: cmp [004DCB20h], 00000000h
  loc_0048437F: jnz 0048439Dh
  loc_00484381: push 004DCB20h
  loc_00484386: push 00419C8Ch
  loc_0048438B: call [0040129Ch] ; __vbaNew2
  loc_00484391: mov var_360, 004DCB20h
  loc_0048439B: jmp 004843A7h
  loc_0048439D: mov var_360, 004DCB20h
  loc_004843A7: mov edx, var_360
  loc_004843AD: mov eax, [edx]
  loc_004843AF: mov var_2A4, eax
  loc_004843B5: lea ecx, var_68
  loc_004843B8: push ecx
  loc_004843B9: mov edx, var_2A4
  loc_004843BF: mov eax, [edx]
  loc_004843C1: mov ecx, var_2A4
  loc_004843C7: push ecx
  loc_004843C8: call [eax+00000014h]
  loc_004843CB: fnclex
  loc_004843CD: mov var_2A8, eax
  loc_004843D3: cmp var_2A8, 00000000h
  loc_004843DA: jge 004843FFh
  loc_004843DC: push 00000014h
  loc_004843DE: push 00419C7Ch
  loc_004843E3: mov edx, var_2A4
  loc_004843E9: push edx
  loc_004843EA: mov eax, var_2A8
  loc_004843F0: push eax
  loc_004843F1: call [004010A8h] ; __vbaHresultCheckObj
  loc_004843F7: mov var_364, eax
  loc_004843FD: jmp 00484409h
  loc_004843FF: mov var_364, 00000000h
  loc_00484409: mov ecx, var_68
  loc_0048440C: mov var_2AC, ecx
  loc_00484412: lea edx, var_27C
  loc_00484418: push edx
  loc_00484419: mov eax, var_2AC
  loc_0048441F: mov ecx, [eax]
  loc_00484421: mov edx, var_2AC
  loc_00484427: push edx
  loc_00484428: call [ecx+000000C8h]
  loc_0048442E: fnclex
  loc_00484430: mov var_2B0, eax
  loc_00484436: cmp var_2B0, 00000000h
  loc_0048443D: jge 00484465h
  loc_0048443F: push 000000C8h
  loc_00484444: push 0041A7A0h
  loc_00484449: mov eax, var_2AC
  loc_0048444F: push eax
  loc_00484450: mov ecx, var_2B0
  loc_00484456: push ecx
  loc_00484457: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048445D: mov var_368, eax
  loc_00484463: jmp 0048446Fh
  loc_00484465: mov var_368, 00000000h
  loc_0048446F: mov dx, var_274
  loc_00484476: push edx
  loc_00484477: call [0040100Ch] ; __vbaStrI2
  loc_0048447D: mov edx, eax
  loc_0048447F: lea ecx, var_38
  loc_00484482: call [00401358h] ; __vbaStrMove
  loc_00484488: push eax
  loc_00484489: push 004193D0h ; "."
  loc_0048448E: call [00401084h] ; __vbaStrCat
  loc_00484494: mov edx, eax
  loc_00484496: lea ecx, var_3C
  loc_00484499: call [00401358h] ; __vbaStrMove
  loc_0048449F: push eax
  loc_004844A0: mov ax, var_278
  loc_004844A7: push eax
  loc_004844A8: call [0040100Ch] ; __vbaStrI2
  loc_004844AE: mov edx, eax
  loc_004844B0: lea ecx, var_40
  loc_004844B3: call [00401358h] ; __vbaStrMove
  loc_004844B9: push eax
  loc_004844BA: call [00401084h] ; __vbaStrCat
  loc_004844C0: mov edx, eax
  loc_004844C2: lea ecx, var_44
  loc_004844C5: call [00401358h] ; __vbaStrMove
  loc_004844CB: push eax
  loc_004844CC: push 004193D0h ; "."
  loc_004844D1: call [00401084h] ; __vbaStrCat
  loc_004844D7: mov edx, eax
  loc_004844D9: lea ecx, var_48
  loc_004844DC: call [00401358h] ; __vbaStrMove
  loc_004844E2: push eax
  loc_004844E3: mov cx, var_27C
  loc_004844EA: push ecx
  loc_004844EB: call [0040100Ch] ; __vbaStrI2
  loc_004844F1: mov edx, eax
  loc_004844F3: lea ecx, var_4C
  loc_004844F6: call [00401358h] ; __vbaStrMove
  loc_004844FC: push eax
  loc_004844FD: call [00401084h] ; __vbaStrCat
  loc_00484503: mov edx, eax
  loc_00484505: lea ecx, var_34
  loc_00484508: call [00401358h] ; __vbaStrMove
  loc_0048450E: lea edx, var_4C
  loc_00484511: push edx
  loc_00484512: lea eax, var_48
  loc_00484515: push eax
  loc_00484516: lea ecx, var_44
  loc_00484519: push ecx
  loc_0048451A: lea edx, var_40
  loc_0048451D: push edx
  loc_0048451E: lea eax, var_3C
  loc_00484521: push eax
  loc_00484522: lea ecx, var_38
  loc_00484525: push ecx
  loc_00484526: push 00000006h
  loc_00484528: call [004012C8h] ; __vbaFreeStrList
  loc_0048452E: add esp, 0000001Ch
  loc_00484531: lea edx, var_68
  loc_00484534: push edx
  loc_00484535: lea eax, var_64
  loc_00484538: push eax
  loc_00484539: lea ecx, var_60
  loc_0048453C: push ecx
  loc_0048453D: push 00000003h
  loc_0048453F: call [00401058h] ; __vbaFreeObjList
  loc_00484545: add esp, 00000010h
  loc_00484548: mov var_4, 00000016h
  loc_0048454F: mov edx, var_34
  loc_00484552: push edx
  loc_00484553: mov eax, var_28
  loc_00484556: push eax
  loc_00484557: call [00401130h] ; __vbaStrTextCmp
  loc_0048455D: test eax, eax
  loc_0048455F: jz 004856F0h
  loc_00484565: mov var_4, 00000018h
  loc_0048456C: call [00401270h] ; rtcBeep
  loc_00484572: mov var_4, 0000001Ah
  loc_00484579: cmp [004DCB20h], 00000000h
  loc_00484580: jnz 0048459Eh
  loc_00484582: push 004DCB20h
  loc_00484587: push 00419C8Ch
  loc_0048458C: call [0040129Ch] ; __vbaNew2
  loc_00484592: mov var_36C, 004DCB20h
  loc_0048459C: jmp 004845A8h
  loc_0048459E: mov var_36C, 004DCB20h
  loc_004845A8: mov ecx, var_36C
  loc_004845AE: mov edx, [ecx]
  loc_004845B0: mov var_284, edx
  loc_004845B6: lea eax, var_60
  loc_004845B9: push eax
  loc_004845BA: mov ecx, var_284
  loc_004845C0: mov edx, [ecx]
  loc_004845C2: mov eax, var_284
  loc_004845C8: push eax
  loc_004845C9: call [edx+00000014h]
  loc_004845CC: fnclex
  loc_004845CE: mov var_288, eax
  loc_004845D4: cmp var_288, 00000000h
  loc_004845DB: jge 00484600h
  loc_004845DD: push 00000014h
  loc_004845DF: push 00419C7Ch
  loc_004845E4: mov ecx, var_284
  loc_004845EA: push ecx
  loc_004845EB: mov edx, var_288
  loc_004845F1: push edx
  loc_004845F2: call [004010A8h] ; __vbaHresultCheckObj
  loc_004845F8: mov var_370, eax
  loc_004845FE: jmp 0048460Ah
  loc_00484600: mov var_370, 00000000h
  loc_0048460A: mov eax, var_60
  loc_0048460D: mov var_28C, eax
  loc_00484613: lea ecx, var_274
  loc_00484619: push ecx
  loc_0048461A: mov edx, var_28C
  loc_00484620: mov eax, [edx]
  loc_00484622: mov ecx, var_28C
  loc_00484628: push ecx
  loc_00484629: call [eax+000000B8h]
  loc_0048462F: fnclex
  loc_00484631: mov var_290, eax
  loc_00484637: cmp var_290, 00000000h
  loc_0048463E: jge 00484666h
  loc_00484640: push 000000B8h
  loc_00484645: push 0041A7A0h
  loc_0048464A: mov edx, var_28C
  loc_00484650: push edx
  loc_00484651: mov eax, var_290
  loc_00484657: push eax
  loc_00484658: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048465E: mov var_374, eax
  loc_00484664: jmp 00484670h
  loc_00484666: mov var_374, 00000000h
  loc_00484670: cmp [004DCB20h], 00000000h
  loc_00484677: jnz 00484695h
  loc_00484679: push 004DCB20h
  loc_0048467E: push 00419C8Ch
  loc_00484683: call [0040129Ch] ; __vbaNew2
  loc_00484689: mov var_378, 004DCB20h
  loc_00484693: jmp 0048469Fh
  loc_00484695: mov var_378, 004DCB20h
  loc_0048469F: mov ecx, var_378
  loc_004846A5: mov edx, [ecx]
  loc_004846A7: mov var_294, edx
  loc_004846AD: lea eax, var_64
  loc_004846B0: push eax
  loc_004846B1: mov ecx, var_294
  loc_004846B7: mov edx, [ecx]
  loc_004846B9: mov eax, var_294
  loc_004846BF: push eax
  loc_004846C0: call [edx+00000014h]
  loc_004846C3: fnclex
  loc_004846C5: mov var_298, eax
  loc_004846CB: cmp var_298, 00000000h
  loc_004846D2: jge 004846F7h
  loc_004846D4: push 00000014h
  loc_004846D6: push 00419C7Ch
  loc_004846DB: mov ecx, var_294
  loc_004846E1: push ecx
  loc_004846E2: mov edx, var_298
  loc_004846E8: push edx
  loc_004846E9: call [004010A8h] ; __vbaHresultCheckObj
  loc_004846EF: mov var_37C, eax
  loc_004846F5: jmp 00484701h
  loc_004846F7: mov var_37C, 00000000h
  loc_00484701: mov eax, var_64
  loc_00484704: mov var_29C, eax
  loc_0048470A: lea ecx, var_278
  loc_00484710: push ecx
  loc_00484711: mov edx, var_29C
  loc_00484717: mov eax, [edx]
  loc_00484719: mov ecx, var_29C
  loc_0048471F: push ecx
  loc_00484720: call [eax+000000C0h]
  loc_00484726: fnclex
  loc_00484728: mov var_2A0, eax
  loc_0048472E: cmp var_2A0, 00000000h
  loc_00484735: jge 0048475Dh
  loc_00484737: push 000000C0h
  loc_0048473C: push 0041A7A0h
  loc_00484741: mov edx, var_29C
  loc_00484747: push edx
  loc_00484748: mov eax, var_2A0
  loc_0048474E: push eax
  loc_0048474F: call [004010A8h] ; __vbaHresultCheckObj
  loc_00484755: mov var_380, eax
  loc_0048475B: jmp 00484767h
  loc_0048475D: mov var_380, 00000000h
  loc_00484767: cmp [004DCB20h], 00000000h
  loc_0048476E: jnz 0048478Ch
  loc_00484770: push 004DCB20h
  loc_00484775: push 00419C8Ch
  loc_0048477A: call [0040129Ch] ; __vbaNew2
  loc_00484780: mov var_384, 004DCB20h
  loc_0048478A: jmp 00484796h
  loc_0048478C: mov var_384, 004DCB20h
  loc_00484796: mov ecx, var_384
  loc_0048479C: mov edx, [ecx]
  loc_0048479E: mov var_2A4, edx
  loc_004847A4: lea eax, var_68
  loc_004847A7: push eax
  loc_004847A8: mov ecx, var_2A4
  loc_004847AE: mov edx, [ecx]
  loc_004847B0: mov eax, var_2A4
  loc_004847B6: push eax
  loc_004847B7: call [edx+00000014h]
  loc_004847BA: fnclex
  loc_004847BC: mov var_2A8, eax
  loc_004847C2: cmp var_2A8, 00000000h
  loc_004847C9: jge 004847EEh
  loc_004847CB: push 00000014h
  loc_004847CD: push 00419C7Ch
  loc_004847D2: mov ecx, var_2A4
  loc_004847D8: push ecx
  loc_004847D9: mov edx, var_2A8
  loc_004847DF: push edx
  loc_004847E0: call [004010A8h] ; __vbaHresultCheckObj
  loc_004847E6: mov var_388, eax
  loc_004847EC: jmp 004847F8h
  loc_004847EE: mov var_388, 00000000h
  loc_004847F8: mov eax, var_68
  loc_004847FB: mov var_2AC, eax
  loc_00484801: lea ecx, var_27C
  loc_00484807: push ecx
  loc_00484808: mov edx, var_2AC
  loc_0048480E: mov eax, [edx]
  loc_00484810: mov ecx, var_2AC
  loc_00484816: push ecx
  loc_00484817: call [eax+000000C8h]
  loc_0048481D: fnclex
  loc_0048481F: mov var_2B0, eax
  loc_00484825: cmp var_2B0, 00000000h
  loc_0048482C: jge 00484854h
  loc_0048482E: push 000000C8h
  loc_00484833: push 0041A7A0h
  loc_00484838: mov edx, var_2AC
  loc_0048483E: push edx
  loc_0048483F: mov eax, var_2B0
  loc_00484845: push eax
  loc_00484846: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048484C: mov var_38C, eax
  loc_00484852: jmp 0048485Eh
  loc_00484854: mov var_38C, 00000000h
  loc_0048485E: push 0000000Dh
  loc_00484860: lea ecx, var_90
  loc_00484866: push ecx
  loc_00484867: call [00401254h] ; rtcVarBstrFromAnsi
  loc_0048486D: lea edx, var_6C
  loc_00484870: push edx
  loc_00484871: mov eax, var_2F0
  loc_00484877: mov ecx, [eax]
  loc_00484879: mov edx, var_2F0
  loc_0048487F: push edx
  loc_00484880: call [ecx+00000054h]
  loc_00484883: fnclex
  loc_00484885: mov var_2B4, eax
  loc_0048488B: cmp var_2B4, 00000000h
  loc_00484892: jge 004848B7h
  loc_00484894: push 00000054h
  loc_00484896: push 00419CCCh
  loc_0048489B: mov eax, var_2F0
  loc_004848A1: push eax
  loc_004848A2: mov ecx, var_2B4
  loc_004848A8: push ecx
  loc_004848A9: call [004010A8h] ; __vbaHresultCheckObj
  loc_004848AF: mov var_390, eax
  loc_004848B5: jmp 004848C1h
  loc_004848B7: mov var_390, 00000000h
  loc_004848C1: mov edx, var_6C
  loc_004848C4: mov var_2B8, edx
  loc_004848CA: mov var_1E8, 0041A758h ; "VersaoMaior"
  loc_004848D4: mov var_1F0, 00000008h
  loc_004848DE: lea eax, var_70
  loc_004848E1: push eax
  loc_004848E2: mov eax, 00000010h
  loc_004848E7: call 0040C690h ; __vbaChkstk
  loc_004848EC: mov ecx, esp
  loc_004848EE: mov edx, var_1F0
  loc_004848F4: mov [ecx], edx
  loc_004848F6: mov eax, var_1EC
  loc_004848FC: mov [ecx+00000004h], eax
  loc_004848FF: mov edx, var_1E8
  loc_00484905: mov [ecx+00000008h], edx
  loc_00484908: mov eax, var_1E4
  loc_0048490E: mov [ecx+0000000Ch], eax
  loc_00484911: mov ecx, var_2B8
  loc_00484917: mov edx, [ecx]
  loc_00484919: mov eax, var_2B8
  loc_0048491F: push eax
  loc_00484920: call [edx+00000028h]
  loc_00484923: fnclex
  loc_00484925: mov var_2BC, eax
  loc_0048492B: cmp var_2BC, 00000000h
  loc_00484932: jge 00484957h
  loc_00484934: push 00000028h
  loc_00484936: push 00419D9Ch
  loc_0048493B: mov ecx, var_2B8
  loc_00484941: push ecx
  loc_00484942: mov edx, var_2BC
  loc_00484948: push edx
  loc_00484949: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048494F: mov var_394, eax
  loc_00484955: jmp 00484961h
  loc_00484957: mov var_394, 00000000h
  loc_00484961: mov eax, var_70
  loc_00484964: mov var_2C0, eax
  loc_0048496A: lea ecx, var_D0
  loc_00484970: push ecx
  loc_00484971: mov edx, var_2C0
  loc_00484977: mov eax, [edx]
  loc_00484979: mov ecx, var_2C0
  loc_0048497F: push ecx
  loc_00484980: call [eax+00000034h]
  loc_00484983: fnclex
  loc_00484985: mov var_2C4, eax
  loc_0048498B: cmp var_2C4, 00000000h
  loc_00484992: jge 004849B7h
  loc_00484994: push 00000034h
  loc_00484996: push 00419CDCh
  loc_0048499B: mov edx, var_2C0
  loc_004849A1: push edx
  loc_004849A2: mov eax, var_2C4
  loc_004849A8: push eax
  loc_004849A9: call [004010A8h] ; __vbaHresultCheckObj
  loc_004849AF: mov var_398, eax
  loc_004849B5: jmp 004849C1h
  loc_004849B7: mov var_398, 00000000h
  loc_004849C1: lea ecx, var_74
  loc_004849C4: push ecx
  loc_004849C5: mov edx, var_2F0
  loc_004849CB: mov eax, [edx]
  loc_004849CD: mov ecx, var_2F0
  loc_004849D3: push ecx
  loc_004849D4: call [eax+00000054h]
  loc_004849D7: fnclex
  loc_004849D9: mov var_2C8, eax
  loc_004849DF: cmp var_2C8, 00000000h
  loc_004849E6: jge 00484A0Bh
  loc_004849E8: push 00000054h
  loc_004849EA: push 00419CCCh
  loc_004849EF: mov edx, var_2F0
  loc_004849F5: push edx
  loc_004849F6: mov eax, var_2C8
  loc_004849FC: push eax
  loc_004849FD: call [004010A8h] ; __vbaHresultCheckObj
  loc_00484A03: mov var_39C, eax
  loc_00484A09: jmp 00484A15h
  loc_00484A0B: mov var_39C, 00000000h
  loc_00484A15: mov ecx, var_74
  loc_00484A18: mov var_2CC, ecx
  loc_00484A1E: mov var_208, 0041A774h ; "VersaoMenor"
  loc_00484A28: mov var_210, 00000008h
  loc_00484A32: lea edx, var_78
  loc_00484A35: push edx
  loc_00484A36: mov eax, 00000010h
  loc_00484A3B: call 0040C690h ; __vbaChkstk
  loc_00484A40: mov eax, esp
  loc_00484A42: mov ecx, var_210
  loc_00484A48: mov [eax], ecx
  loc_00484A4A: mov edx, var_20C
  loc_00484A50: mov [eax+00000004h], edx
  loc_00484A53: mov ecx, var_208
  loc_00484A59: mov [eax+00000008h], ecx
  loc_00484A5C: mov edx, var_204
  loc_00484A62: mov [eax+0000000Ch], edx
  loc_00484A65: mov eax, var_2CC
  loc_00484A6B: mov ecx, [eax]
  loc_00484A6D: mov edx, var_2CC
  loc_00484A73: push edx
  loc_00484A74: call [ecx+00000028h]
  loc_00484A77: fnclex
  loc_00484A79: mov var_2D0, eax
  loc_00484A7F: cmp var_2D0, 00000000h
  loc_00484A86: jge 00484AABh
  loc_00484A88: push 00000028h
  loc_00484A8A: push 00419D9Ch
  loc_00484A8F: mov eax, var_2CC
  loc_00484A95: push eax
  loc_00484A96: mov ecx, var_2D0
  loc_00484A9C: push ecx
  loc_00484A9D: call [004010A8h] ; __vbaHresultCheckObj
  loc_00484AA3: mov var_3A0, eax
  loc_00484AA9: jmp 00484AB5h
  loc_00484AAB: mov var_3A0, 00000000h
  loc_00484AB5: mov edx, var_78
  loc_00484AB8: mov var_2D4, edx
  loc_00484ABE: lea eax, var_100
  loc_00484AC4: push eax
  loc_00484AC5: mov ecx, var_2D4
  loc_00484ACB: mov edx, [ecx]
  loc_00484ACD: mov eax, var_2D4
  loc_00484AD3: push eax
  loc_00484AD4: call [edx+00000034h]
  loc_00484AD7: fnclex
  loc_00484AD9: mov var_2D8, eax
  loc_00484ADF: cmp var_2D8, 00000000h
  loc_00484AE6: jge 00484B0Bh
  loc_00484AE8: push 00000034h
  loc_00484AEA: push 00419CDCh
  loc_00484AEF: mov ecx, var_2D4
  loc_00484AF5: push ecx
  loc_00484AF6: mov edx, var_2D8
  loc_00484AFC: push edx
  loc_00484AFD: call [004010A8h] ; __vbaHresultCheckObj
  loc_00484B03: mov var_3A4, eax
  loc_00484B09: jmp 00484B15h
  loc_00484B0B: mov var_3A4, 00000000h
  loc_00484B15: lea eax, var_7C
  loc_00484B18: push eax
  loc_00484B19: mov ecx, var_2F0
  loc_00484B1F: mov edx, [ecx]
  loc_00484B21: mov eax, var_2F0
  loc_00484B27: push eax
  loc_00484B28: call [edx+00000054h]
  loc_00484B2B: fnclex
  loc_00484B2D: mov var_2DC, eax
  loc_00484B33: cmp var_2DC, 00000000h
  loc_00484B3A: jge 00484B5Fh
  loc_00484B3C: push 00000054h
  loc_00484B3E: push 00419CCCh
  loc_00484B43: mov ecx, var_2F0
  loc_00484B49: push ecx
  loc_00484B4A: mov edx, var_2DC
  loc_00484B50: push edx
  loc_00484B51: call [004010A8h] ; __vbaHresultCheckObj
  loc_00484B57: mov var_3A8, eax
  loc_00484B5D: jmp 00484B69h
  loc_00484B5F: mov var_3A8, 00000000h
  loc_00484B69: mov eax, var_7C
  loc_00484B6C: mov var_2E0, eax
  loc_00484B72: mov var_228, 0041A790h ; "Revisao"
  loc_00484B7C: mov var_230, 00000008h
  loc_00484B86: lea ecx, var_80
  loc_00484B89: push ecx
  loc_00484B8A: mov eax, 00000010h
  loc_00484B8F: call 0040C690h ; __vbaChkstk
  loc_00484B94: mov edx, esp
  loc_00484B96: mov eax, var_230
  loc_00484B9C: mov [edx], eax
  loc_00484B9E: mov ecx, var_22C
  loc_00484BA4: mov [edx+00000004h], ecx
  loc_00484BA7: mov eax, var_228
  loc_00484BAD: mov [edx+00000008h], eax
  loc_00484BB0: mov ecx, var_224
  loc_00484BB6: mov [edx+0000000Ch], ecx
  loc_00484BB9: mov edx, var_2E0
  loc_00484BBF: mov eax, [edx]
  loc_00484BC1: mov ecx, var_2E0
  loc_00484BC7: push ecx
  loc_00484BC8: call [eax+00000028h]
  loc_00484BCB: fnclex
  loc_00484BCD: mov var_2E4, eax
  loc_00484BD3: cmp var_2E4, 00000000h
  loc_00484BDA: jge 00484BFFh
  loc_00484BDC: push 00000028h
  loc_00484BDE: push 00419D9Ch
  loc_00484BE3: mov edx, var_2E0
  loc_00484BE9: push edx
  loc_00484BEA: mov eax, var_2E4
  loc_00484BF0: push eax
  loc_00484BF1: call [004010A8h] ; __vbaHresultCheckObj
  loc_00484BF7: mov var_3AC, eax
  loc_00484BFD: jmp 00484C09h
  loc_00484BFF: mov var_3AC, 00000000h
  loc_00484C09: mov ecx, var_80
  loc_00484C0C: mov var_2E8, ecx
  loc_00484C12: lea edx, var_130
  loc_00484C18: push edx
  loc_00484C19: mov eax, var_2E8
  loc_00484C1F: mov ecx, [eax]
  loc_00484C21: mov edx, var_2E8
  loc_00484C27: push edx
  loc_00484C28: call [ecx+00000034h]
  loc_00484C2B: fnclex
  loc_00484C2D: mov var_2EC, eax
  loc_00484C33: cmp var_2EC, 00000000h
  loc_00484C3A: jge 00484C5Fh
  loc_00484C3C: push 00000034h
  loc_00484C3E: push 00419CDCh
  loc_00484C43: mov eax, var_2E8
  loc_00484C49: push eax
  loc_00484C4A: mov ecx, var_2EC
  loc_00484C50: push ecx
  loc_00484C51: call [004010A8h] ; __vbaHresultCheckObj
  loc_00484C57: mov var_3B0, eax
  loc_00484C5D: jmp 00484C69h
  loc_00484C5F: mov var_3B0, 00000000h
  loc_00484C69: push 0000000Dh
  loc_00484C6B: lea edx, var_160
  loc_00484C71: push edx
  loc_00484C72: call [00401254h] ; rtcVarBstrFromAnsi
  loc_00484C78: push 0000000Dh
  loc_00484C7A: lea eax, var_180
  loc_00484C80: push eax
  loc_00484C81: call [00401254h] ; rtcVarBstrFromAnsi
  loc_00484C87: mov var_1C8, 80020004h
  loc_00484C91: mov var_1D0, 0000000Ah
  loc_00484C9B: mov var_1B8, 80020004h
  loc_00484CA5: mov var_1C0, 0000000Ah
  loc_00484CAF: push 0041A8E4h ; "Controle de Vers„o - "
  loc_00484CB4: mov ecx, arg_C
  loc_00484CB7: mov edx, [ecx]
  loc_00484CB9: push edx
  loc_00484CBA: call [00401084h] ; __vbaStrCat
  loc_00484CC0: mov var_1A8, eax
  loc_00484CC6: mov var_1B0, 00000008h
  loc_00484CD0: push 0041A7B4h ; "A vers„o atual do "
  loc_00484CD5: mov eax, arg_C
  loc_00484CD8: mov ecx, [eax]
  loc_00484CDA: push ecx
  loc_00484CDB: call [00401084h] ; __vbaStrCat
  loc_00484CE1: mov edx, eax
  loc_00484CE3: lea ecx, var_38
  loc_00484CE6: call [00401358h] ; __vbaStrMove
  loc_00484CEC: push eax
  loc_00484CED: push 0041A7E0h ; " ("
  loc_00484CF2: call [00401084h] ; __vbaStrCat
  loc_00484CF8: mov edx, eax
  loc_00484CFA: lea ecx, var_3C
  loc_00484CFD: call [00401358h] ; __vbaStrMove
  loc_00484D03: push eax
  loc_00484D04: mov dx, var_274
  loc_00484D0B: push edx
  loc_00484D0C: call [0040100Ch] ; __vbaStrI2
  loc_00484D12: mov edx, eax
  loc_00484D14: lea ecx, var_40
  loc_00484D17: call [00401358h] ; __vbaStrMove
  loc_00484D1D: push eax
  loc_00484D1E: call [00401084h] ; __vbaStrCat
  loc_00484D24: mov edx, eax
  loc_00484D26: lea ecx, var_44
  loc_00484D29: call [00401358h] ; __vbaStrMove
  loc_00484D2F: push eax
  loc_00484D30: push 004193D0h ; "."
  loc_00484D35: call [00401084h] ; __vbaStrCat
  loc_00484D3B: mov edx, eax
  loc_00484D3D: lea ecx, var_48
  loc_00484D40: call [00401358h] ; __vbaStrMove
  loc_00484D46: push eax
  loc_00484D47: mov ax, var_278
  loc_00484D4E: push eax
  loc_00484D4F: call [0040100Ch] ; __vbaStrI2
  loc_00484D55: mov edx, eax
  loc_00484D57: lea ecx, var_4C
  loc_00484D5A: call [00401358h] ; __vbaStrMove
  loc_00484D60: push eax
  loc_00484D61: call [00401084h] ; __vbaStrCat
  loc_00484D67: mov edx, eax
  loc_00484D69: lea ecx, var_50
  loc_00484D6C: call [00401358h] ; __vbaStrMove
  loc_00484D72: push eax
  loc_00484D73: push 004193D0h ; "."
  loc_00484D78: call [00401084h] ; __vbaStrCat
  loc_00484D7E: mov edx, eax
  loc_00484D80: lea ecx, var_54
  loc_00484D83: call [00401358h] ; __vbaStrMove
  loc_00484D89: push eax
  loc_00484D8A: mov cx, var_27C
  loc_00484D91: push ecx
  loc_00484D92: call [0040100Ch] ; __vbaStrI2
  loc_00484D98: mov edx, eax
  loc_00484D9A: lea ecx, var_58
  loc_00484D9D: call [00401358h] ; __vbaStrMove
  loc_00484DA3: push eax
  loc_00484DA4: call [00401084h] ; __vbaStrCat
  loc_00484DAA: mov edx, eax
  loc_00484DAC: lea ecx, var_5C
  loc_00484DAF: call [00401358h] ; __vbaStrMove
  loc_00484DB5: push eax
  loc_00484DB6: push 0041A7ECh
  loc_00484DBB: call [00401084h] ; __vbaStrCat
  loc_00484DC1: mov var_98, eax
  loc_00484DC7: mov var_A0, 00000008h
  loc_00484DD1: mov var_1D8, 0041A830h ; "est· diferente da ˙ltima vers„o enviada ("
  loc_00484DDB: mov var_1E0, 00000008h
  loc_00484DE5: mov var_1F8, 004193D0h ; "."
  loc_00484DEF: mov var_200, 00000008h
  loc_00484DF9: mov var_218, 004193D0h ; "."
  loc_00484E03: mov var_220, 00000008h
  loc_00484E0D: mov var_238, 0041A888h ; ")."
  loc_00484E17: mov var_240, 00000008h
  loc_00484E21: mov var_248, 0041A894h ; "Informe o administrador de Sistemas."
  loc_00484E2B: mov var_250, 00000008h
  loc_00484E35: lea edx, var_1D0
  loc_00484E3B: push edx
  loc_00484E3C: lea eax, var_1C0
  loc_00484E42: push eax
  loc_00484E43: lea ecx, var_1B0
  loc_00484E49: push ecx
  loc_00484E4A: push 00000030h
  loc_00484E4C: lea edx, var_A0
  loc_00484E52: push edx
  loc_00484E53: lea eax, var_90
  loc_00484E59: push eax
  loc_00484E5A: lea ecx, var_B0
  loc_00484E60: push ecx
  loc_00484E61: call [0040126Ch] ; __vbaVarCat
  loc_00484E67: push eax
  loc_00484E68: lea edx, var_1E0
  loc_00484E6E: push edx
  loc_00484E6F: lea eax, var_C0
  loc_00484E75: push eax
  loc_00484E76: call [0040126Ch] ; __vbaVarCat
  loc_00484E7C: push eax
  loc_00484E7D: lea ecx, var_D0
  loc_00484E83: push ecx
  loc_00484E84: lea edx, var_E0
  loc_00484E8A: push edx
  loc_00484E8B: call [0040126Ch] ; __vbaVarCat
  loc_00484E91: push eax
  loc_00484E92: lea eax, var_200
  loc_00484E98: push eax
  loc_00484E99: lea ecx, var_F0
  loc_00484E9F: push ecx
  loc_00484EA0: call [0040126Ch] ; __vbaVarCat
  loc_00484EA6: push eax
  loc_00484EA7: lea edx, var_100
  loc_00484EAD: push edx
  loc_00484EAE: lea eax, var_110
  loc_00484EB4: push eax
  loc_00484EB5: call [0040126Ch] ; __vbaVarCat
  loc_00484EBB: push eax
  loc_00484EBC: lea ecx, var_220
  loc_00484EC2: push ecx
  loc_00484EC3: lea edx, var_120
  loc_00484EC9: push edx
  loc_00484ECA: call [0040126Ch] ; __vbaVarCat
  loc_00484ED0: push eax
  loc_00484ED1: lea eax, var_130
  loc_00484ED7: push eax
  loc_00484ED8: lea ecx, var_140
  loc_00484EDE: push ecx
  loc_00484EDF: call [0040126Ch] ; __vbaVarCat
  loc_00484EE5: push eax
  loc_00484EE6: lea edx, var_240
  loc_00484EEC: push edx
  loc_00484EED: lea eax, var_150
  loc_00484EF3: push eax
  loc_00484EF4: call [0040126Ch] ; __vbaVarCat
  loc_00484EFA: push eax
  loc_00484EFB: lea ecx, var_160
  loc_00484F01: push ecx
  loc_00484F02: lea edx, var_170
  loc_00484F08: push edx
  loc_00484F09: call [0040126Ch] ; __vbaVarCat
  loc_00484F0F: push eax
  loc_00484F10: lea eax, var_180
  loc_00484F16: push eax
  loc_00484F17: lea ecx, var_190
  loc_00484F1D: push ecx
  loc_00484F1E: call [0040126Ch] ; __vbaVarCat
  loc_00484F24: push eax
  loc_00484F25: lea edx, var_250
  loc_00484F2B: push edx
  loc_00484F2C: lea eax, var_1A0
  loc_00484F32: push eax
  loc_00484F33: call [0040126Ch] ; __vbaVarCat
  loc_00484F39: push eax
  loc_00484F3A: call [004010F4h] ; rtcMsgBox
  loc_00484F40: lea ecx, var_5C
  loc_00484F43: push ecx
  loc_00484F44: lea edx, var_58
  loc_00484F47: push edx
  loc_00484F48: lea eax, var_54
  loc_00484F4B: push eax
  loc_00484F4C: lea ecx, var_50
  loc_00484F4F: push ecx
  loc_00484F50: lea edx, var_4C
  loc_00484F53: push edx
  loc_00484F54: lea eax, var_48
  loc_00484F57: push eax
  loc_00484F58: lea ecx, var_44
  loc_00484F5B: push ecx
  loc_00484F5C: lea edx, var_40
  loc_00484F5F: push edx
  loc_00484F60: lea eax, var_3C
  loc_00484F63: push eax
  loc_00484F64: lea ecx, var_38
  loc_00484F67: push ecx
  loc_00484F68: push 0000000Ah
  loc_00484F6A: call [004012C8h] ; __vbaFreeStrList
  loc_00484F70: add esp, 0000002Ch
  loc_00484F73: lea edx, var_80
  loc_00484F76: push edx
  loc_00484F77: lea eax, var_7C
  loc_00484F7A: push eax
  loc_00484F7B: lea ecx, var_78
  loc_00484F7E: push ecx
  loc_00484F7F: lea edx, var_74
  loc_00484F82: push edx
  loc_00484F83: lea eax, var_70
  loc_00484F86: push eax
  loc_00484F87: lea ecx, var_6C
  loc_00484F8A: push ecx
  loc_00484F8B: lea edx, var_68
  loc_00484F8E: push edx
  loc_00484F8F: lea eax, var_64
  loc_00484F92: push eax
  loc_00484F93: lea ecx, var_60
  loc_00484F96: push ecx
  loc_00484F97: push 00000009h
  loc_00484F99: call [00401058h] ; __vbaFreeObjList
  loc_00484F9F: add esp, 00000028h
  loc_00484FA2: lea edx, var_1D0
  loc_00484FA8: push edx
  loc_00484FA9: lea eax, var_1C0
  loc_00484FAF: push eax
  loc_00484FB0: lea ecx, var_1B0
  loc_00484FB6: push ecx
  loc_00484FB7: lea edx, var_1A0
  loc_00484FBD: push edx
  loc_00484FBE: lea eax, var_190
  loc_00484FC4: push eax
  loc_00484FC5: lea ecx, var_180
  loc_00484FCB: push ecx
  loc_00484FCC: lea edx, var_170
  loc_00484FD2: push edx
  loc_00484FD3: lea eax, var_160
  loc_00484FD9: push eax
  loc_00484FDA: lea ecx, var_150
  loc_00484FE0: push ecx
  loc_00484FE1: lea edx, var_140
  loc_00484FE7: push edx
  loc_00484FE8: lea eax, var_130
  loc_00484FEE: push eax
  loc_00484FEF: lea ecx, var_120
  loc_00484FF5: push ecx
  loc_00484FF6: lea edx, var_110
  loc_00484FFC: push edx
  loc_00484FFD: lea eax, var_100
  loc_00485003: push eax
  loc_00485004: lea ecx, var_F0
  loc_0048500A: push ecx
  loc_0048500B: lea edx, var_E0
  loc_00485011: push edx
  loc_00485012: lea eax, var_D0
  loc_00485018: push eax
  loc_00485019: lea ecx, var_C0
  loc_0048501F: push ecx
  loc_00485020: lea edx, var_B0
  loc_00485026: push edx
  loc_00485027: lea eax, var_90
  loc_0048502D: push eax
  loc_0048502E: lea ecx, var_A0
  loc_00485034: push ecx
  loc_00485035: push 00000015h
  loc_00485037: call [0040104Ch] ; __vbaFreeVarList
  loc_0048503D: add esp, 00000058h
  loc_00485040: mov var_4, 0000001Dh
  loc_00485047: push 00000001h
  loc_00485049: mov edx, var_34
  loc_0048504C: push edx
  loc_0048504D: push 004193D0h ; "."
  loc_00485052: push 00000001h
  loc_00485054: call [00401294h] ; __vbaInStr
  loc_0048505A: sub eax, 00000001h
  loc_0048505D: jo 00485CF9h
  loc_00485063: mov var_88, eax
  loc_00485069: mov var_90, 00000003h
  loc_00485073: lea eax, var_34
  loc_00485076: mov var_1D8, eax
  loc_0048507C: mov var_1E0, 00004008h
  loc_00485086: lea ecx, var_90
  loc_0048508C: push ecx
  loc_0048508D: push 00000001h
  loc_0048508F: lea edx, var_1E0
  loc_00485095: push edx
  loc_00485096: lea eax, var_A0
  loc_0048509C: push eax
  loc_0048509D: call [00401164h] ; rtcMidCharVar
  loc_004850A3: mov var_274, 0003h
  loc_004850AC: lea ecx, var_274
  loc_004850B2: push ecx
  loc_004850B3: lea edx, var_A0
  loc_004850B9: push edx
  loc_004850BA: lea eax, var_B0
  loc_004850C0: push eax
  loc_004850C1: call 004ADD10h
  loc_004850C6: mov var_B8, 80020004h
  loc_004850D0: mov var_C0, 0000000Ah
  loc_004850DA: lea ecx, var_34
  loc_004850DD: mov var_1F8, ecx
  loc_004850E3: mov var_200, 00004008h
  loc_004850ED: lea edx, var_C0
  loc_004850F3: push edx
  loc_004850F4: push 00000001h
  loc_004850F6: mov eax, var_34
  loc_004850F9: push eax
  loc_004850FA: push 004193D0h ; "."
  loc_004850FF: push 00000001h
  loc_00485101: call [00401294h] ; __vbaInStr
  loc_00485107: add eax, 00000001h
  loc_0048510A: jo 00485CF9h
  loc_00485110: push eax
  loc_00485111: lea ecx, var_200
  loc_00485117: push ecx
  loc_00485118: lea edx, var_D0
  loc_0048511E: push edx
  loc_0048511F: call [00401164h] ; rtcMidCharVar
  loc_00485125: lea eax, var_B0
  loc_0048512B: push eax
  loc_0048512C: lea ecx, var_D0
  loc_00485132: push ecx
  loc_00485133: lea edx, var_E0
  loc_00485139: push edx
  loc_0048513A: call [0040126Ch] ; __vbaVarCat
  loc_00485140: push eax
  loc_00485141: call [00401040h] ; __vbaStrVarMove
  loc_00485147: mov edx, eax
  loc_00485149: lea ecx, var_2C
  loc_0048514C: call [00401358h] ; __vbaStrMove
  loc_00485152: lea eax, var_E0
  loc_00485158: push eax
  loc_00485159: lea ecx, var_D0
  loc_0048515F: push ecx
  loc_00485160: lea edx, var_B0
  loc_00485166: push edx
  loc_00485167: lea eax, var_C0
  loc_0048516D: push eax
  loc_0048516E: lea ecx, var_A0
  loc_00485174: push ecx
  loc_00485175: lea edx, var_90
  loc_0048517B: push edx
  loc_0048517C: push 00000006h
  loc_0048517E: call [0040104Ch] ; __vbaFreeVarList
  loc_00485184: add esp, 0000001Ch
  loc_00485187: mov var_4, 0000001Fh
  loc_0048518E: push 00000001h
  loc_00485190: mov eax, var_2C
  loc_00485193: push eax
  loc_00485194: push 004193D0h ; "."
  loc_00485199: push 00000001h
  loc_0048519B: call [00401294h] ; __vbaInStr
  loc_004851A1: sub eax, 00000004h
  loc_004851A4: jo 00485CF9h
  loc_004851AA: mov var_98, eax
  loc_004851B0: mov var_A0, 00000003h
  loc_004851BA: lea ecx, var_2C
  loc_004851BD: mov var_1E8, ecx
  loc_004851C3: mov var_1F0, 00004008h
  loc_004851CD: lea edx, var_A0
  loc_004851D3: push edx
  loc_004851D4: push 00000004h
  loc_004851D6: lea eax, var_1F0
  loc_004851DC: push eax
  loc_004851DD: lea ecx, var_B0
  loc_004851E3: push ecx
  loc_004851E4: call [00401164h] ; rtcMidCharVar
  loc_004851EA: lea edx, var_2C
  loc_004851ED: mov var_208, edx
  loc_004851F3: mov var_210, 00004008h
  loc_004851FD: mov eax, var_2C
  loc_00485200: push eax
  loc_00485201: call [0040103Ch] ; __vbaLenBstr
  loc_00485207: mov esi, eax
  loc_00485209: push 00000001h
  loc_0048520B: mov ecx, var_2C
  loc_0048520E: push ecx
  loc_0048520F: push 004193D0h ; "."
  loc_00485214: push 00000001h
  loc_00485216: call [00401294h] ; __vbaInStr
  loc_0048521C: sub esi, eax
  loc_0048521E: jo 00485CF9h
  loc_00485224: push esi
  loc_00485225: lea edx, var_210
  loc_0048522B: push edx
  loc_0048522C: lea eax, var_E0
  loc_00485232: push eax
  loc_00485233: call [00401364h] ; rtcRightCharVar
  loc_00485239: lea ecx, var_2C
  loc_0048523C: mov var_1D8, ecx
  loc_00485242: mov var_1E0, 00004008h
  loc_0048524C: push 00000003h
  loc_0048524E: lea edx, var_1E0
  loc_00485254: push edx
  loc_00485255: lea eax, var_90
  loc_0048525B: push eax
  loc_0048525C: call [00401340h] ; rtcLeftCharVar
  loc_00485262: mov var_274, 0003h
  loc_0048526B: lea ecx, var_274
  loc_00485271: push ecx
  loc_00485272: lea edx, var_B0
  loc_00485278: push edx
  loc_00485279: lea eax, var_C0
  loc_0048527F: push eax
  loc_00485280: call 004ADD10h
  loc_00485285: mov var_278, 0003h
  loc_0048528E: lea ecx, var_278
  loc_00485294: push ecx
  loc_00485295: lea edx, var_E0
  loc_0048529B: push edx
  loc_0048529C: lea eax, var_F0
  loc_004852A2: push eax
  loc_004852A3: call 004ADD10h
  loc_004852A8: lea ecx, var_90
  loc_004852AE: push ecx
  loc_004852AF: lea edx, var_C0
  loc_004852B5: push edx
  loc_004852B6: lea eax, var_D0
  loc_004852BC: push eax
  loc_004852BD: call [0040126Ch] ; __vbaVarCat
  loc_004852C3: push eax
  loc_004852C4: lea ecx, var_F0
  loc_004852CA: push ecx
  loc_004852CB: lea edx, var_100
  loc_004852D1: push edx
  loc_004852D2: call [0040126Ch] ; __vbaVarCat
  loc_004852D8: push eax
  loc_004852D9: call [00401040h] ; __vbaStrVarMove
  loc_004852DF: mov edx, eax
  loc_004852E1: lea ecx, var_2C
  loc_004852E4: call [00401358h] ; __vbaStrMove
  loc_004852EA: lea eax, var_100
  loc_004852F0: push eax
  loc_004852F1: lea ecx, var_F0
  loc_004852F7: push ecx
  loc_004852F8: lea edx, var_D0
  loc_004852FE: push edx
  loc_004852FF: lea eax, var_E0
  loc_00485305: push eax
  loc_00485306: lea ecx, var_C0
  loc_0048530C: push ecx
  loc_0048530D: lea edx, var_90
  loc_00485313: push edx
  loc_00485314: lea eax, var_B0
  loc_0048531A: push eax
  loc_0048531B: lea ecx, var_A0
  loc_00485321: push ecx
  loc_00485322: push 00000008h
  loc_00485324: call [0040104Ch] ; __vbaFreeVarList
  loc_0048532A: add esp, 00000024h
  loc_0048532D: mov var_4, 00000021h
  loc_00485334: push 00000001h
  loc_00485336: mov edx, var_28
  loc_00485339: push edx
  loc_0048533A: push 004193D0h ; "."
  loc_0048533F: push 00000001h
  loc_00485341: call [00401294h] ; __vbaInStr
  loc_00485347: sub eax, 00000001h
  loc_0048534A: jo 00485CF9h
  loc_00485350: mov var_88, eax
  loc_00485356: mov var_90, 00000003h
  loc_00485360: lea eax, var_28
  loc_00485363: mov var_1D8, eax
  loc_00485369: mov var_1E0, 00004008h
  loc_00485373: lea ecx, var_90
  loc_00485379: push ecx
  loc_0048537A: push 00000001h
  loc_0048537C: lea edx, var_1E0
  loc_00485382: push edx
  loc_00485383: lea eax, var_A0
  loc_00485389: push eax
  loc_0048538A: call [00401164h] ; rtcMidCharVar
  loc_00485390: mov var_274, 0003h
  loc_00485399: lea ecx, var_274
  loc_0048539F: push ecx
  loc_004853A0: lea edx, var_A0
  loc_004853A6: push edx
  loc_004853A7: lea eax, var_B0
  loc_004853AD: push eax
  loc_004853AE: call 004ADD10h
  loc_004853B3: mov var_B8, 80020004h
  loc_004853BD: mov var_C0, 0000000Ah
  loc_004853C7: lea ecx, var_28
  loc_004853CA: mov var_1F8, ecx
  loc_004853D0: mov var_200, 00004008h
  loc_004853DA: lea edx, var_C0
  loc_004853E0: push edx
  loc_004853E1: push 00000001h
  loc_004853E3: mov eax, var_28
  loc_004853E6: push eax
  loc_004853E7: push 004193D0h ; "."
  loc_004853EC: push 00000001h
  loc_004853EE: call [00401294h] ; __vbaInStr
  loc_004853F4: add eax, 00000001h
  loc_004853F7: jo 00485CF9h
  loc_004853FD: push eax
  loc_004853FE: lea ecx, var_200
  loc_00485404: push ecx
  loc_00485405: lea edx, var_D0
  loc_0048540B: push edx
  loc_0048540C: call [00401164h] ; rtcMidCharVar
  loc_00485412: lea eax, var_B0
  loc_00485418: push eax
  loc_00485419: lea ecx, var_D0
  loc_0048541F: push ecx
  loc_00485420: lea edx, var_E0
  loc_00485426: push edx
  loc_00485427: call [0040126Ch] ; __vbaVarCat
  loc_0048542D: push eax
  loc_0048542E: call [00401040h] ; __vbaStrVarMove
  loc_00485434: mov edx, eax
  loc_00485436: lea ecx, var_30
  loc_00485439: call [00401358h] ; __vbaStrMove
  loc_0048543F: lea eax, var_E0
  loc_00485445: push eax
  loc_00485446: lea ecx, var_D0
  loc_0048544C: push ecx
  loc_0048544D: lea edx, var_B0
  loc_00485453: push edx
  loc_00485454: lea eax, var_C0
  loc_0048545A: push eax
  loc_0048545B: lea ecx, var_A0
  loc_00485461: push ecx
  loc_00485462: lea edx, var_90
  loc_00485468: push edx
  loc_00485469: push 00000006h
  loc_0048546B: call [0040104Ch] ; __vbaFreeVarList
  loc_00485471: add esp, 0000001Ch
  loc_00485474: mov var_4, 00000023h
  loc_0048547B: push 00000001h
  loc_0048547D: mov eax, var_30
  loc_00485480: push eax
  loc_00485481: push 004193D0h ; "."
  loc_00485486: push 00000001h
  loc_00485488: call [00401294h] ; __vbaInStr
  loc_0048548E: sub eax, 00000004h
  loc_00485491: jo 00485CF9h
  loc_00485497: mov var_98, eax
  loc_0048549D: mov var_A0, 00000003h
  loc_004854A7: lea ecx, var_30
  loc_004854AA: mov var_1E8, ecx
  loc_004854B0: mov var_1F0, 00004008h
  loc_004854BA: lea edx, var_A0
  loc_004854C0: push edx
  loc_004854C1: push 00000004h
  loc_004854C3: lea eax, var_1F0
  loc_004854C9: push eax
  loc_004854CA: lea ecx, var_B0
  loc_004854D0: push ecx
  loc_004854D1: call [00401164h] ; rtcMidCharVar
  loc_004854D7: lea edx, var_30
  loc_004854DA: mov var_208, edx
  loc_004854E0: mov var_210, 00004008h
  loc_004854EA: mov eax, var_30
  loc_004854ED: push eax
  loc_004854EE: call [0040103Ch] ; __vbaLenBstr
  loc_004854F4: mov esi, eax
  loc_004854F6: push 00000001h
  loc_004854F8: mov ecx, var_30
  loc_004854FB: push ecx
  loc_004854FC: push 004193D0h ; "."
  loc_00485501: push 00000001h
  loc_00485503: call [00401294h] ; __vbaInStr
  loc_00485509: sub esi, eax
  loc_0048550B: jo 00485CF9h
  loc_00485511: push esi
  loc_00485512: lea edx, var_210
  loc_00485518: push edx
  loc_00485519: lea eax, var_E0
  loc_0048551F: push eax
  loc_00485520: call [00401364h] ; rtcRightCharVar
  loc_00485526: lea ecx, var_30
  loc_00485529: mov var_1D8, ecx
  loc_0048552F: mov var_1E0, 00004008h
  loc_00485539: push 00000003h
  loc_0048553B: lea edx, var_1E0
  loc_00485541: push edx
  loc_00485542: lea eax, var_90
  loc_00485548: push eax
  loc_00485549: call [00401340h] ; rtcLeftCharVar
  loc_0048554F: mov var_274, 0003h
  loc_00485558: lea ecx, var_274
  loc_0048555E: push ecx
  loc_0048555F: lea edx, var_B0
  loc_00485565: push edx
  loc_00485566: lea eax, var_C0
  loc_0048556C: push eax
  loc_0048556D: call 004ADD10h
  loc_00485572: mov var_278, 0003h
  loc_0048557B: lea ecx, var_278
  loc_00485581: push ecx
  loc_00485582: lea edx, var_E0
  loc_00485588: push edx
  loc_00485589: lea eax, var_F0
  loc_0048558F: push eax
  loc_00485590: call 004ADD10h
  loc_00485595: lea ecx, var_90
  loc_0048559B: push ecx
  loc_0048559C: lea edx, var_C0
  loc_004855A2: push edx
  loc_004855A3: lea eax, var_D0
  loc_004855A9: push eax
  loc_004855AA: call [0040126Ch] ; __vbaVarCat
  loc_004855B0: push eax
  loc_004855B1: lea ecx, var_F0
  loc_004855B7: push ecx
  loc_004855B8: lea edx, var_100
  loc_004855BE: push edx
  loc_004855BF: call [0040126Ch] ; __vbaVarCat
  loc_004855C5: push eax
  loc_004855C6: call [00401040h] ; __vbaStrVarMove
  loc_004855CC: mov edx, eax
  loc_004855CE: lea ecx, var_30
  loc_004855D1: call [00401358h] ; __vbaStrMove
  loc_004855D7: lea eax, var_100
  loc_004855DD: push eax
  loc_004855DE: lea ecx, var_F0
  loc_004855E4: push ecx
  loc_004855E5: lea edx, var_D0
  loc_004855EB: push edx
  loc_004855EC: lea eax, var_E0
  loc_004855F2: push eax
  loc_004855F3: lea ecx, var_C0
  loc_004855F9: push ecx
  loc_004855FA: lea edx, var_90
  loc_00485600: push edx
  loc_00485601: lea eax, var_B0
  loc_00485607: push eax
  loc_00485608: lea ecx, var_A0
  loc_0048560E: push ecx
  loc_0048560F: push 00000008h
  loc_00485611: call [0040104Ch] ; __vbaFreeVarList
  loc_00485617: add esp, 00000024h
  loc_0048561A: mov var_4, 00000025h
  loc_00485621: mov edx, var_2C
  loc_00485624: push edx
  loc_00485625: mov eax, var_30
  loc_00485628: push eax
  loc_00485629: call [00401130h] ; __vbaStrTextCmp
  loc_0048562F: test eax, eax
  loc_00485631: jge 004856F0h
  loc_00485637: mov var_4, 00000027h
  loc_0048563E: mov var_A8, 80020004h
  loc_00485648: mov var_B0, 0000000Ah
  loc_00485652: mov var_98, 80020004h
  loc_0048565C: mov var_A0, 0000000Ah
  loc_00485666: mov ecx, arg_C
  loc_00485669: mov var_1E8, ecx
  loc_0048566F: mov var_1F0, 00004008h
  loc_00485679: mov var_1D8, 0041A914h ; "N√O ser· possÌvel acessar o MÛdulo"
  loc_00485683: mov var_1E0, 00000008h
  loc_0048568D: lea edx, var_1E0
  loc_00485693: lea ecx, var_90
  loc_00485699: call [0040130Ch] ; __vbaVarDup
  loc_0048569F: lea edx, var_B0
  loc_004856A5: push edx
  loc_004856A6: lea eax, var_A0
  loc_004856AC: push eax
  loc_004856AD: lea ecx, var_1F0
  loc_004856B3: push ecx
  loc_004856B4: push 00000030h
  loc_004856B6: lea edx, var_90
  loc_004856BC: push edx
  loc_004856BD: call [004010F4h] ; rtcMsgBox
  loc_004856C3: lea eax, var_B0
  loc_004856C9: push eax
  loc_004856CA: lea ecx, var_A0
  loc_004856D0: push ecx
  loc_004856D1: lea edx, var_90
  loc_004856D7: push edx
  loc_004856D8: push 00000003h
  loc_004856DA: call [0040104Ch] ; __vbaFreeVarList
  loc_004856E0: add esp, 00000010h
  loc_004856E3: mov var_4, 00000029h
  loc_004856EA: call [00401048h] ; __vbaEnd
  loc_004856F0: jmp 004856F4h
  loc_004856F2: jmp 0048576Ch
  loc_004856F4: mov var_4, 00000035h
  loc_004856FB: mov eax, var_2F0
  loc_00485701: mov ecx, [eax]
  loc_00485703: mov edx, var_2F0
  loc_00485709: push edx
  loc_0048570A: call [ecx+00000080h]
  loc_00485710: fnclex
  loc_00485712: mov var_284, eax
  loc_00485718: cmp var_284, 00000000h
  loc_0048571F: jge 00485747h
  loc_00485721: push 00000080h
  loc_00485726: push 00419CCCh
  loc_0048572B: mov eax, var_2F0
  loc_00485731: push eax
  loc_00485732: mov ecx, var_284
  loc_00485738: push ecx
  loc_00485739: call [004010A8h] ; __vbaHresultCheckObj
  loc_0048573F: mov var_3B4, eax
  loc_00485745: jmp 00485751h
  loc_00485747: mov var_3B4, 00000000h
  loc_00485751: mov var_4, 00000037h
  loc_00485758: push 00000000h
  loc_0048575A: lea edx, var_2F0
  loc_00485760: push edx
  loc_00485761: call [00401108h] ; __vbaObjSetAddref
  loc_00485767: jmp 0048595Ah
  loc_0048576C: mov var_4, 0000003Fh
  loc_00485773: call [00401270h] ; rtcBeep
  loc_00485779: mov var_4, 00000041h
  loc_00485780: push 0000000Dh
  loc_00485782: lea eax, var_90
  loc_00485788: push eax
  loc_00485789: call [00401254h] ; rtcVarBstrFromAnsi
  loc_0048578F: push 0000000Dh
  loc_00485791: lea ecx, var_D0
  loc_00485797: push ecx
  loc_00485798: call [00401254h] ; rtcVarBstrFromAnsi
  loc_0048579E: push 0000000Dh
  loc_004857A0: lea edx, var_F0
  loc_004857A6: push edx
  loc_004857A7: call [00401254h] ; rtcVarBstrFromAnsi
  loc_004857AD: mov var_138, 80020004h
  loc_004857B7: mov var_140, 0000000Ah
  loc_004857C1: mov var_128, 80020004h
  loc_004857CB: mov var_130, 0000000Ah
  loc_004857D5: mov var_218, 0041A9BCh ; "Controle de Vers„o"
  loc_004857DF: mov var_220, 00000008h
  loc_004857E9: lea edx, var_220
  loc_004857EF: lea ecx, var_120
  loc_004857F5: call [0040130Ch] ; __vbaVarDup
  loc_004857FB: mov var_1D8, 0041A960h ; "Erro Interno !!!"
  loc_00485805: mov var_1E0, 00000008h
  loc_0048580F: mov var_1E8, 0041A8E4h ; "Controle de Vers„o - "
  loc_00485819: mov var_1F0, 00000008h
  loc_00485823: mov eax, arg_C
  loc_00485826: mov ecx, [eax]
  loc_00485828: mov var_1F8, ecx
  loc_0048582E: mov var_200, 00000008h
  loc_00485838: mov var_208, 0041A988h ; "Informe a Meta Sistemas"
  loc_00485842: mov var_210, 00000008h
  loc_0048584C: lea edx, var_140
  loc_00485852: push edx
  loc_00485853: lea eax, var_130
  loc_00485859: push eax
  loc_0048585A: lea ecx, var_120
  loc_00485860: push ecx
  loc_00485861: push 00000030h
  loc_00485863: lea edx, var_1E0
  loc_00485869: push edx
  loc_0048586A: lea eax, var_90
  loc_00485870: push eax
  loc_00485871: lea ecx, var_A0
  loc_00485877: push ecx
  loc_00485878: call [0040126Ch] ; __vbaVarCat
  loc_0048587E: push eax
  loc_0048587F: lea edx, var_1F0
  loc_00485885: push edx
  loc_00485886: lea eax, var_B0
  loc_0048588C: push eax
  loc_0048588D: call [0040126Ch] ; __vbaVarCat
  loc_00485893: push eax
  loc_00485894: lea ecx, var_200
  loc_0048589A: push ecx
  loc_0048589B: lea edx, var_C0
  loc_004858A1: push edx
  loc_004858A2: call [0040126Ch] ; __vbaVarCat
  loc_004858A8: push eax
  loc_004858A9: lea eax, var_D0
  loc_004858AF: push eax
  loc_004858B0: lea ecx, var_E0
  loc_004858B6: push ecx
  loc_004858B7: call [0040126Ch] ; __vbaVarCat
  loc_004858BD: push eax
  loc_004858BE: lea edx, var_F0
  loc_004858C4: push edx
  loc_004858C5: lea eax, var_100
  loc_004858CB: push eax
  loc_004858CC: call [0040126Ch] ; __vbaVarCat
  loc_004858D2: push eax
  loc_004858D3: lea ecx, var_210
  loc_004858D9: push ecx
  loc_004858DA: lea edx, var_110
  loc_004858E0: push edx
  loc_004858E1: call [0040126Ch] ; __vbaVarCat
  loc_004858E7: push eax
  loc_004858E8: call [004010F4h] ; rtcMsgBox
  loc_004858EE: lea eax, var_140
  loc_004858F4: push eax
  loc_004858F5: lea ecx, var_130
  loc_004858FB: push ecx
  loc_004858FC: lea edx, var_120
  loc_00485902: push edx
  loc_00485903: lea eax, var_110
  loc_00485909: push eax
  loc_0048590A: lea ecx, var_100
  loc_00485910: push ecx
  loc_00485911: lea edx, var_F0
  loc_00485917: push edx
  loc_00485918: lea eax, var_E0
  loc_0048591E: push eax
  loc_0048591F: lea ecx, var_D0
  loc_00485925: push ecx
  loc_00485926: lea edx, var_C0
  loc_0048592C: push edx
  loc_0048592D: lea eax, var_B0
  loc_00485933: push eax
  loc_00485934: lea ecx, var_A0
  loc_0048593A: push ecx
  loc_0048593B: lea edx, var_90
  loc_00485941: push edx
  loc_00485942: push 0000000Ch
  loc_00485944: call [0040104Ch] ; __vbaFreeVarList
  loc_0048594A: add esp, 00000034h
  loc_0048594D: mov var_4, 00000043h
  loc_00485954: call [00401048h] ; __vbaEnd
  loc_0048595A: mov var_4, 00000047h
  loc_00485961: push 00000001h
  loc_00485963: call [004010F8h] ; __vbaOnError
  loc_00485969: jmp 00485B9Bh
  loc_0048596E: mov var_4, 0000004Ah
  loc_00485975: mov edx, 0041A674h ; "VersaoModulo"
  loc_0048597A: lea ecx, var_3C
  loc_0048597D: call [004012B8h] ; __vbaStrCopy
  loc_00485983: mov edx, 00418428h ; "RotinasSQL"
  loc_00485988: lea ecx, var_38
  loc_0048598B: call [004012B8h] ; __vbaStrCopy
  loc_00485991: lea eax, var_3C
  loc_00485994: push eax
  loc_00485995: lea ecx, var_38
  loc_00485998: push ecx
  loc_00485999: call 004D89D0h
  loc_0048599E: mov var_2F4, eax
  loc_004859A4: lea edx, var_3C
  loc_004859A7: push edx
  loc_004859A8: lea eax, var_38
  loc_004859AB: push eax
  loc_004859AC: push 00000002h
  loc_004859AE: call [004012C8h] ; __vbaFreeStrList
  loc_004859B4: add esp, 0000000Ch
  loc_004859B7: mov ecx, var_2F4
  loc_004859BD: mov var_3B8, ecx
  loc_004859C3: cmp var_3B8, 00000003h
  loc_004859CA: jz 004859F0h
  loc_004859CC: cmp var_3B8, 00000004h
  loc_004859D3: jz 00485B7Bh
  loc_004859D9: cmp var_3B8, 00000005h
  loc_004859E0: jz 00485B8Ch
  loc_004859E6: jmp 00485B9Bh
  loc_004859EB: jmp 00485B9Bh
  loc_004859F0: mov var_4, 0000004Ch
  loc_004859F7: call [004012DCh] ; rtcErrObj
  loc_004859FD: push eax
  loc_004859FE: lea edx, var_64
  loc_00485A01: push edx
  loc_00485A02: call [004010FCh] ; __vbaObjSet
  loc_00485A08: mov var_28C, eax
  loc_00485A0E: mov var_B8, 80020004h
  loc_00485A18: mov var_C0, 0000000Ah
  loc_00485A22: mov var_A8, 80020004h
  loc_00485A2C: mov var_B0, 0000000Ah
  loc_00485A36: mov var_98, 80020004h
  loc_00485A40: mov var_A0, 0000000Ah
  loc_00485A4A: mov var_88, 80020004h
  loc_00485A54: mov var_90, 0000000Ah
  loc_00485A5E: call [004012DCh] ; rtcErrObj
  loc_00485A64: push eax
  loc_00485A65: lea eax, var_60
  loc_00485A68: push eax
  loc_00485A69: call [004010FCh] ; __vbaObjSet
  loc_00485A6F: mov var_284, eax
  loc_00485A75: lea ecx, var_280
  loc_00485A7B: push ecx
  loc_00485A7C: mov edx, var_284
  loc_00485A82: mov eax, [edx]
  loc_00485A84: mov ecx, var_284
  loc_00485A8A: push ecx
  loc_00485A8B: call [eax+0000001Ch]
  loc_00485A8E: fnclex
  loc_00485A90: mov var_288, eax
  loc_00485A96: cmp var_288, 00000000h
  loc_00485A9D: jge 00485AC2h
  loc_00485A9F: push 0000001Ch
  loc_00485AA1: push 004188D4h
  loc_00485AA6: mov edx, var_284
  loc_00485AAC: push edx
  loc_00485AAD: mov eax, var_288
  loc_00485AB3: push eax
  loc_00485AB4: call [004010A8h] ; __vbaHresultCheckObj
  loc_00485ABA: mov var_3BC, eax
  loc_00485AC0: jmp 00485ACCh
  loc_00485AC2: mov var_3BC, 00000000h
  loc_00485ACC: lea ecx, var_C0
  loc_00485AD2: push ecx
  loc_00485AD3: lea edx, var_B0
  loc_00485AD9: push edx
  loc_00485ADA: lea eax, var_A0
  loc_00485AE0: push eax
  loc_00485AE1: lea ecx, var_90
  loc_00485AE7: push ecx
  loc_00485AE8: mov edx, var_280
  loc_00485AEE: push edx
  loc_00485AEF: mov eax, var_28C
  loc_00485AF5: mov ecx, [eax]
  loc_00485AF7: mov edx, var_28C
  loc_00485AFD: push edx
  loc_00485AFE: call [ecx+00000044h]
  loc_00485B01: fnclex
  loc_00485B03: mov var_290, eax
  loc_00485B09: cmp var_290, 00000000h
  loc_00485B10: jge 00485B35h
  loc_00485B12: push 00000044h
  loc_00485B14: push 004188D4h
  loc_00485B19: mov eax, var_28C
  loc_00485B1F: push eax
  loc_00485B20: mov ecx, var_290
  loc_00485B26: push ecx
  loc_00485B27: call [004010A8h] ; __vbaHresultCheckObj
  loc_00485B2D: mov var_3C0, eax
  loc_00485B33: jmp 00485B3Fh
  loc_00485B35: mov var_3C0, 00000000h
  loc_00485B3F: lea edx, var_64
  loc_00485B42: push edx
  loc_00485B43: lea eax, var_60
  loc_00485B46: push eax
  loc_00485B47: push 00000002h
  loc_00485B49: call [00401058h] ; __vbaFreeObjList
  loc_00485B4F: add esp, 0000000Ch
  loc_00485B52: lea ecx, var_C0
  loc_00485B58: push ecx
  loc_00485B59: lea edx, var_B0
  loc_00485B5F: push edx
  loc_00485B60: lea eax, var_A0
  loc_00485B66: push eax
  loc_00485B67: lea ecx, var_90
  loc_00485B6D: push ecx
  loc_00485B6E: push 00000004h
  loc_00485B70: call [0040104Ch] ; __vbaFreeVarList
  loc_00485B76: add esp, 00000014h
  loc_00485B79: jmp 00485B9Bh
  loc_00485B7B: mov var_4, 0000004Eh
  loc_00485B82: push FFFFFFFEh
  loc_00485B84: call [0040107Ch] ; __vbaResume
  loc_00485B8A: jmp 00485B9Bh
  loc_00485B8C: mov var_4, 00000050h
  loc_00485B93: push FFFFFFFFh
  loc_00485B95: call [0040107Ch] ; __vbaResume
  loc_00485B9B: call [004010E0h] ; __vbaExitProc
  loc_00485BA1: push 00485CE6h
  loc_00485BA6: jmp 00485CACh
  loc_00485BAB: lea edx, var_5C
  loc_00485BAE: push edx
  loc_00485BAF: lea eax, var_58
  loc_00485BB2: push eax
  loc_00485BB3: lea ecx, var_54
  loc_00485BB6: push ecx
  loc_00485BB7: lea edx, var_50
  loc_00485BBA: push edx
  loc_00485BBB: lea eax, var_4C
  loc_00485BBE: push eax
  loc_00485BBF: lea ecx, var_48
  loc_00485BC2: push ecx
  loc_00485BC3: lea edx, var_44
  loc_00485BC6: push edx
  loc_00485BC7: lea eax, var_40
  loc_00485BCA: push eax
  loc_00485BCB: lea ecx, var_3C
  loc_00485BCE: push ecx
  loc_00485BCF: lea edx, var_38
  loc_00485BD2: push edx
  loc_00485BD3: push 0000000Ah
  loc_00485BD5: call [004012C8h] ; __vbaFreeStrList
  loc_00485BDB: add esp, 0000002Ch
  loc_00485BDE: lea eax, var_80
  loc_00485BE1: push eax
  loc_00485BE2: lea ecx, var_7C
  loc_00485BE5: push ecx
  loc_00485BE6: lea edx, var_78
  loc_00485BE9: push edx
  loc_00485BEA: lea eax, var_74
  loc_00485BED: push eax
  loc_00485BEE: lea ecx, var_70
  loc_00485BF1: push ecx
  loc_00485BF2: lea edx, var_6C
  loc_00485BF5: push edx
  loc_00485BF6: lea eax, var_68
  loc_00485BF9: push eax
  loc_00485BFA: lea ecx, var_64
  loc_00485BFD: push ecx
  loc_00485BFE: lea edx, var_60
  loc_00485C01: push edx
  loc_00485C02: push 00000009h
  loc_00485C04: call [00401058h] ; __vbaFreeObjList
  loc_00485C0A: add esp, 00000028h
  loc_00485C0D: lea eax, var_1D0
  loc_00485C13: push eax
  loc_00485C14: lea ecx, var_1C0
  loc_00485C1A: push ecx
  loc_00485C1B: lea edx, var_1B0
  loc_00485C21: push edx
  loc_00485C22: lea eax, var_1A0
  loc_00485C28: push eax
  loc_00485C29: lea ecx, var_190
  loc_00485C2F: push ecx
  loc_00485C30: lea edx, var_180
  loc_00485C36: push edx
  loc_00485C37: lea eax, var_170
  loc_00485C3D: push eax
  loc_00485C3E: lea ecx, var_160
  loc_00485C44: push ecx
  loc_00485C45: lea edx, var_150
  loc_00485C4B: push edx
  loc_00485C4C: lea eax, var_140
  loc_00485C52: push eax
  loc_00485C53: lea ecx, var_130
  loc_00485C59: push ecx
  loc_00485C5A: lea edx, var_120
  loc_00485C60: push edx
  loc_00485C61: lea eax, var_110
  loc_00485C67: push eax
  loc_00485C68: lea ecx, var_100
  loc_00485C6E: push ecx
  loc_00485C6F: lea edx, var_F0
  loc_00485C75: push edx
  loc_00485C76: lea eax, var_E0
  loc_00485C7C: push eax
  loc_00485C7D: lea ecx, var_D0
  loc_00485C83: push ecx
  loc_00485C84: lea edx, var_C0
  loc_00485C8A: push edx
  loc_00485C8B: lea eax, var_B0
  loc_00485C91: push eax
  loc_00485C92: lea ecx, var_A0
  loc_00485C98: push ecx
  loc_00485C99: lea edx, var_90
  loc_00485C9F: push edx
  loc_00485CA0: push 00000015h
  loc_00485CA2: call [0040104Ch] ; __vbaFreeVarList
  loc_00485CA8: add esp, 00000058h
  loc_00485CAB: ret
  loc_00485CAC: lea ecx, var_2F0
  loc_00485CB2: call [004013ACh] ; __vbaFreeObj
  loc_00485CB8: lea ecx, var_24
  loc_00485CBB: call [004013ACh] ; __vbaFreeObj
  loc_00485CC1: lea ecx, var_28
  loc_00485CC4: call [004013A8h] ; __vbaFreeStr
  loc_00485CCA: lea ecx, var_2C
  loc_00485CCD: call [004013A8h] ; __vbaFreeStr
  loc_00485CD3: lea ecx, var_30
  loc_00485CD6: call [004013A8h] ; __vbaFreeStr
  loc_00485CDC: lea ecx, var_34
  loc_00485CDF: call [004013A8h] ; __vbaFreeStr
  loc_00485CE5: ret
  loc_00485CE6: mov ecx, var_20
  loc_00485CE9: mov fs:[00000000h], ecx
  loc_00485CF0: pop edi
  loc_00485CF1: pop esi
  loc_00485CF2: pop ebx
  loc_00485CF3: mov esp, ebp
  loc_00485CF5: pop ebp
  loc_00485CF6: retn 0008h
End Sub
