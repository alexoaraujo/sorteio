' NOTA DE AUDITORIA ADICIONADA EM 2026-12-13 — NAO E COMENTARIO ORIGINAL.
' Este arquivo e uma listagem x86 gerada pelo VB Decompiler, nao o fonte
' VB6 original de qryBINGO. Proc_11_0_49EF10 (VA 0x0049EF10) configura
' CommandText="sp_SORTEIO", CommandType=4 (adCmdStoredProc), cria sete
' parametros (3 Input / 4 Output) e executa Command.Execute em:
'   0x0049FC95 (ramo de criacao/inicializacao do Command)
'   0x004A08EB (ramo de reutilizacao do Command)
'
' NOVA CONCLUSAO ESTATICA — COPYBACK DOS QUATRO OUTPUTS CONFIRMADO:
' Os dois ramos convergem para o bloco comum iniciado em 0x004A095E.
' Apos Parameters.Item / Parameter.get_Value:
'   Cd_Jogada              -> __vbaI2Var @0x004A0AB4; WORD em *arg_14 @0x004A0ABD
'   Qt_JogadoresParaBater  -> __vbaI2Var @0x004A0C30; WORD em *arg_18 @0x004A0C39
'   Cartela                -> __vbaStrVarMove @0x004A0DAE; __vbaStrMove grava
'                              BSTR em *arg_1C @0x004A0DB9
'   FimRodada              -> __vbaBoolVar @0x004A0F31; WORD em *arg_20 @0x004A0F3A
'
' Mapeamento do chamador em frmSorteioRandomico.frm, VA 0x004D13CF:
'   arg_8=ID_Rodada; arg_C=BolaSorteada; arg_10=Fl_Cancelar;
'   arg_14=Cd_Jogada; arg_18=Qt_JogadoresParaBater;
'   arg_1C=Cartela; arg_20=FimRodada.
' Isso comprova o copyback estatico para as referencias ByRef do chamador,
' mas NAO comprova sucesso do provider, corpo T-SQL ou DML em BolasRodada.

' NOTA ADICIONAL DE AUDITORIA — 2026-12-13.
' Este export contem 21 procedimentos e agrega enderecos que o inventario
' de objetos distribui entre qryBINGO, basCONST, basSORTEIO e Rotinas.
' O prefixo Proc_11_* e o nome do arquivo nao sao identificadores canonicos
' do modulo original; correlacionar pelo VA, corpo e call sites.
'
' Binder de finalizacao identificado neste mesmo export:
'   VA 0x004A3EE0 (rotulado Proc_11_5 aqui; Proc_14_2 no inventario)
'   CommandText="sp_FinalizaRodada"; CommandType=4 (adCmdStoredProc)
'   parametro unico ID_Rodada, adInteger, Input
'   Execute em 0x004A42EB / 0x004A4569
'   chamador: Proc_15_40_4D1D50 em 0x004D1F3F, passando Me+0x70.
'
Private Function Proc_11_0_49EF10() '49EF10
  loc_0049EF10: push ebp
  loc_0049EF11: mov ebp, esp
  loc_0049EF13: sub esp, 00000018h
  loc_0049EF16: push 0040C696h ; __vbaExceptHandler
  loc_0049EF1B: mov eax, fs:[00000000h]
  loc_0049EF21: push eax
  loc_0049EF22: mov fs:[00000000h], esp
  loc_0049EF29: mov eax, 000001E8h
  loc_0049EF2E: call 0040C690h ; __vbaChkstk
  loc_0049EF33: push ebx
  loc_0049EF34: push esi
  loc_0049EF35: push edi
  loc_0049EF36: mov var_18, esp
  loc_0049EF39: mov var_14, 00405538h
  loc_0049EF40: mov var_10, 00000000h
  loc_0049EF47: mov var_C, 00000000h
  loc_0049EF4E: mov var_4, 00000001h
  loc_0049EF55: mov var_4, 00000002h
  loc_0049EF5C: push 00000001h
  loc_0049EF5E: call [004010F8h] ; __vbaOnError
  loc_0049EF64: mov var_4, 00000005h
  loc_0049EF6B: push 00000000h
  loc_0049EF6D: mov eax, [004DC138h]
  loc_0049EF72: mov ecx, [eax]
  loc_0049EF74: push ecx
  loc_0049EF75: call [00401200h] ; __vbaObjIs
  loc_0049EF7B: movsx edx, ax
  loc_0049EF7E: test edx, edx
  loc_0049EF80: jz 0049FD0Dh
  loc_0049EF86: mov var_4, 00000007h
  loc_0049EF8D: push 0041C3E0h
  loc_0049EF92: call [004011ECh] ; __vbaNew
  loc_0049EF98: push eax
  loc_0049EF99: lea eax, var_2C
  loc_0049EF9C: push eax
  loc_0049EF9D: call [004010FCh] ; __vbaObjSet
  loc_0049EFA3: push eax
  loc_0049EFA4: mov ecx, [004DC138h]
  loc_0049EFAA: push ecx
  loc_0049EFAB: call [00401108h] ; __vbaObjSetAddref
  loc_0049EFB1: lea ecx, var_2C
  loc_0049EFB4: call [004013ACh] ; __vbaFreeObj
  loc_0049EFBA: mov var_4, 00000009h
  loc_0049EFC1: mov edx, [004DC138h]
  loc_0049EFC7: mov eax, [edx]
  loc_0049EFC9: push eax
  loc_0049EFCA: lea ecx, var_D0
  loc_0049EFD0: push ecx
  loc_0049EFD1: call [00401108h] ; __vbaObjSetAddref
  loc_0049EFD7: mov var_4, 0000000Bh
  loc_0049EFDE: cmp [004DC0A8h], 00000000h
  loc_0049EFE5: jnz 0049F003h
  loc_0049EFE7: push 004DC0A8h
  loc_0049EFEC: push 00419654h
  loc_0049EFF1: call [0040129Ch] ; __vbaNew2
  loc_0049EFF7: mov var_10C, 004DC0A8h
  loc_0049F001: jmp 0049F00Dh
  loc_0049F003: mov var_10C, 004DC0A8h
  loc_0049F00D: mov edx, var_10C
  loc_0049F013: mov eax, [edx]
  loc_0049F015: mov var_7C, eax
  loc_0049F018: mov var_84, 00000009h
  loc_0049F022: mov eax, 00000010h
  loc_0049F027: call 0040C690h ; __vbaChkstk
  loc_0049F02C: mov ecx, esp
  loc_0049F02E: mov edx, var_84
  loc_0049F034: mov [ecx], edx
  loc_0049F036: mov eax, var_80
  loc_0049F039: mov [ecx+00000004h], eax
  loc_0049F03C: mov edx, var_7C
  loc_0049F03F: mov [ecx+00000008h], edx
  loc_0049F042: mov eax, var_78
  loc_0049F045: mov [ecx+0000000Ch], eax
  loc_0049F048: mov ecx, var_D0
  loc_0049F04E: mov edx, [ecx]
  loc_0049F050: mov eax, var_D0
  loc_0049F056: push eax
  loc_0049F057: call [edx+00000028h]
  loc_0049F05A: fnclex
  loc_0049F05C: mov var_BC, eax
  loc_0049F062: cmp var_BC, 00000000h
  loc_0049F069: jge 0049F08Eh
  loc_0049F06B: push 00000028h
  loc_0049F06D: push 0041C3F0h
  loc_0049F072: mov ecx, var_D0
  loc_0049F078: push ecx
  loc_0049F079: mov edx, var_BC
  loc_0049F07F: push edx
  loc_0049F080: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049F086: mov var_110, eax
  loc_0049F08C: jmp 0049F098h
  loc_0049F08E: mov var_110, 00000000h
  loc_0049F098: mov var_4, 0000000Dh
  loc_0049F09F: push 00000004h
  loc_0049F0A1: mov eax, var_D0
  loc_0049F0A7: mov ecx, [eax]
  loc_0049F0A9: mov edx, var_D0
  loc_0049F0AF: push edx
  loc_0049F0B0: call [ecx+00000050h]
  loc_0049F0B3: fnclex
  loc_0049F0B5: mov var_BC, eax
  loc_0049F0BB: cmp var_BC, 00000000h
  loc_0049F0C2: jge 0049F0E7h
  loc_0049F0C4: push 00000050h
  loc_0049F0C6: push 0041C3F0h
  loc_0049F0CB: mov eax, var_D0
  loc_0049F0D1: push eax
  loc_0049F0D2: mov ecx, var_BC
  loc_0049F0D8: push ecx
  loc_0049F0D9: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049F0DF: mov var_114, eax
  loc_0049F0E5: jmp 0049F0F1h
  loc_0049F0E7: mov var_114, 00000000h
  loc_0049F0F1: mov var_4, 0000000Fh
  loc_0049F0F8: push 0041D89Ch ; "sp_SORTEIO"
  loc_0049F0FD: mov edx, var_D0
  loc_0049F103: mov eax, [edx]
  loc_0049F105: mov ecx, var_D0
  loc_0049F10B: push ecx
  loc_0049F10C: call [eax+00000030h]
  loc_0049F10F: fnclex
  loc_0049F111: mov var_BC, eax
  loc_0049F117: cmp var_BC, 00000000h
  loc_0049F11E: jge 0049F143h
  loc_0049F120: push 00000030h
  loc_0049F122: push 0041C3F0h
  loc_0049F127: mov edx, var_D0
  loc_0049F12D: push edx
  loc_0049F12E: mov eax, var_BC
  loc_0049F134: push eax
  loc_0049F135: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049F13B: mov var_118, eax
  loc_0049F141: jmp 0049F14Dh
  loc_0049F143: mov var_118, 00000000h
  loc_0049F14D: mov var_4, 00000011h
  loc_0049F154: lea ecx, var_30
  loc_0049F157: push ecx
  loc_0049F158: mov edx, var_D0
  loc_0049F15E: mov eax, [edx]
  loc_0049F160: mov ecx, var_D0
  loc_0049F166: push ecx
  loc_0049F167: call [eax+0000004Ch]
  loc_0049F16A: fnclex
  loc_0049F16C: mov var_C0, eax
  loc_0049F172: cmp var_C0, 00000000h
  loc_0049F179: jge 0049F19Eh
  loc_0049F17B: push 0000004Ch
  loc_0049F17D: push 0041C3F0h
  loc_0049F182: mov edx, var_D0
  loc_0049F188: push edx
  loc_0049F189: mov eax, var_C0
  loc_0049F18F: push eax
  loc_0049F190: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049F196: mov var_11C, eax
  loc_0049F19C: jmp 0049F1A8h
  loc_0049F19E: mov var_11C, 00000000h
  loc_0049F1A8: mov ecx, var_30
  loc_0049F1AB: mov var_C4, ecx
  loc_0049F1B1: mov edx, arg_8
  loc_0049F1B4: mov eax, [edx]
  loc_0049F1B6: mov var_7C, eax
  loc_0049F1B9: mov var_84, 00000003h
  loc_0049F1C3: lea ecx, var_2C
  loc_0049F1C6: push ecx
  loc_0049F1C7: mov eax, 00000010h
  loc_0049F1CC: call 0040C690h ; __vbaChkstk
  loc_0049F1D1: mov edx, esp
  loc_0049F1D3: mov eax, var_84
  loc_0049F1D9: mov [edx], eax
  loc_0049F1DB: mov ecx, var_80
  loc_0049F1DE: mov [edx+00000004h], ecx
  loc_0049F1E1: mov eax, var_7C
  loc_0049F1E4: mov [edx+00000008h], eax
  loc_0049F1E7: mov ecx, var_78
  loc_0049F1EA: mov [edx+0000000Ch], ecx
  loc_0049F1ED: push 00000000h
  loc_0049F1EF: push 00000001h
  loc_0049F1F1: push 00000003h
  loc_0049F1F3: push 0041D8B8h ; "ID_Rodada"
  loc_0049F1F8: mov edx, var_D0
  loc_0049F1FE: mov eax, [edx]
  loc_0049F200: mov ecx, var_D0
  loc_0049F206: push ecx
  loc_0049F207: call [eax+00000048h]
  loc_0049F20A: fnclex
  loc_0049F20C: mov var_BC, eax
  loc_0049F212: cmp var_BC, 00000000h
  loc_0049F219: jge 0049F23Eh
  loc_0049F21B: push 00000048h
  loc_0049F21D: push 0041C3F0h
  loc_0049F222: mov edx, var_D0
  loc_0049F228: push edx
  loc_0049F229: mov eax, var_BC
  loc_0049F22F: push eax
  loc_0049F230: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049F236: mov var_120, eax
  loc_0049F23C: jmp 0049F248h
  loc_0049F23E: mov var_120, 00000000h
  loc_0049F248: mov ecx, var_2C
  loc_0049F24B: mov var_F0, ecx
  loc_0049F251: mov var_2C, 00000000h
  loc_0049F258: mov edx, var_F0
  loc_0049F25E: push edx
  loc_0049F25F: lea eax, var_34
  loc_0049F262: push eax
  loc_0049F263: call [004010FCh] ; __vbaObjSet
  loc_0049F269: push eax
  loc_0049F26A: mov ecx, var_C4
  loc_0049F270: mov edx, [ecx]
  loc_0049F272: mov eax, var_C4
  loc_0049F278: push eax
  loc_0049F279: call [edx+00000028h]
  loc_0049F27C: fnclex
  loc_0049F27E: mov var_C8, eax
  loc_0049F284: cmp var_C8, 00000000h
  loc_0049F28B: jge 0049F2B0h
  loc_0049F28D: push 00000028h
  loc_0049F28F: push 0041C510h
  loc_0049F294: mov ecx, var_C4
  loc_0049F29A: push ecx
  loc_0049F29B: mov edx, var_C8
  loc_0049F2A1: push edx
  loc_0049F2A2: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049F2A8: mov var_124, eax
  loc_0049F2AE: jmp 0049F2BAh
  loc_0049F2B0: mov var_124, 00000000h
  loc_0049F2BA: lea eax, var_30
  loc_0049F2BD: push eax
  loc_0049F2BE: lea ecx, var_34
  loc_0049F2C1: push ecx
  loc_0049F2C2: push 00000002h
  loc_0049F2C4: call [00401058h] ; __vbaFreeObjList
  loc_0049F2CA: add esp, 0000000Ch
  loc_0049F2CD: mov var_4, 00000013h
  loc_0049F2D4: lea edx, var_30
  loc_0049F2D7: push edx
  loc_0049F2D8: mov eax, var_D0
  loc_0049F2DE: mov ecx, [eax]
  loc_0049F2E0: mov edx, var_D0
  loc_0049F2E6: push edx
  loc_0049F2E7: call [ecx+0000004Ch]
  loc_0049F2EA: fnclex
  loc_0049F2EC: mov var_C0, eax
  loc_0049F2F2: cmp var_C0, 00000000h
  loc_0049F2F9: jge 0049F31Eh
  loc_0049F2FB: push 0000004Ch
  loc_0049F2FD: push 0041C3F0h
  loc_0049F302: mov eax, var_D0
  loc_0049F308: push eax
  loc_0049F309: mov ecx, var_C0
  loc_0049F30F: push ecx
  loc_0049F310: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049F316: mov var_128, eax
  loc_0049F31C: jmp 0049F328h
  loc_0049F31E: mov var_128, 00000000h
  loc_0049F328: mov edx, var_30
  loc_0049F32B: mov var_C4, edx
  loc_0049F331: mov eax, arg_C
  loc_0049F334: mov cl, [eax]
  loc_0049F336: mov var_7C, cl
  loc_0049F339: mov var_84, 00000011h
  loc_0049F343: lea edx, var_2C
  loc_0049F346: push edx
  loc_0049F347: mov eax, 00000010h
  loc_0049F34C: call 0040C690h ; __vbaChkstk
  loc_0049F351: mov eax, esp
  loc_0049F353: mov ecx, var_84
  loc_0049F359: mov [eax], ecx
  loc_0049F35B: mov edx, var_80
  loc_0049F35E: mov [eax+00000004h], edx
  loc_0049F361: mov ecx, var_7C
  loc_0049F364: mov [eax+00000008h], ecx
  loc_0049F367: mov edx, var_78
  loc_0049F36A: mov [eax+0000000Ch], edx
  loc_0049F36D: push 00000000h
  loc_0049F36F: push 00000001h
  loc_0049F371: push 00000011h
  loc_0049F373: push 0041D8D0h ; "BolaSorteada"
  loc_0049F378: mov eax, var_D0
  loc_0049F37E: mov ecx, [eax]
  loc_0049F380: mov edx, var_D0
  loc_0049F386: push edx
  loc_0049F387: call [ecx+00000048h]
  loc_0049F38A: fnclex
  loc_0049F38C: mov var_BC, eax
  loc_0049F392: cmp var_BC, 00000000h
  loc_0049F399: jge 0049F3BEh
  loc_0049F39B: push 00000048h
  loc_0049F39D: push 0041C3F0h
  loc_0049F3A2: mov eax, var_D0
  loc_0049F3A8: push eax
  loc_0049F3A9: mov ecx, var_BC
  loc_0049F3AF: push ecx
  loc_0049F3B0: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049F3B6: mov var_12C, eax
  loc_0049F3BC: jmp 0049F3C8h
  loc_0049F3BE: mov var_12C, 00000000h
  loc_0049F3C8: mov edx, var_2C
  loc_0049F3CB: mov var_F4, edx
  loc_0049F3D1: mov var_2C, 00000000h
  loc_0049F3D8: mov eax, var_F4
  loc_0049F3DE: push eax
  loc_0049F3DF: lea ecx, var_34
  loc_0049F3E2: push ecx
  loc_0049F3E3: call [004010FCh] ; __vbaObjSet
  loc_0049F3E9: push eax
  loc_0049F3EA: mov edx, var_C4
  loc_0049F3F0: mov eax, [edx]
  loc_0049F3F2: mov ecx, var_C4
  loc_0049F3F8: push ecx
  loc_0049F3F9: call [eax+00000028h]
  loc_0049F3FC: fnclex
  loc_0049F3FE: mov var_C8, eax
  loc_0049F404: cmp var_C8, 00000000h
  loc_0049F40B: jge 0049F430h
  loc_0049F40D: push 00000028h
  loc_0049F40F: push 0041C510h
  loc_0049F414: mov edx, var_C4
  loc_0049F41A: push edx
  loc_0049F41B: mov eax, var_C8
  loc_0049F421: push eax
  loc_0049F422: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049F428: mov var_130, eax
  loc_0049F42E: jmp 0049F43Ah
  loc_0049F430: mov var_130, 00000000h
  loc_0049F43A: lea ecx, var_30
  loc_0049F43D: push ecx
  loc_0049F43E: lea edx, var_34
  loc_0049F441: push edx
  loc_0049F442: push 00000002h
  loc_0049F444: call [00401058h] ; __vbaFreeObjList
  loc_0049F44A: add esp, 0000000Ch
  loc_0049F44D: mov var_4, 00000015h
  loc_0049F454: lea eax, var_30
  loc_0049F457: push eax
  loc_0049F458: mov ecx, var_D0
  loc_0049F45E: mov edx, [ecx]
  loc_0049F460: mov eax, var_D0
  loc_0049F466: push eax
  loc_0049F467: call [edx+0000004Ch]
  loc_0049F46A: fnclex
  loc_0049F46C: mov var_C0, eax
  loc_0049F472: cmp var_C0, 00000000h
  loc_0049F479: jge 0049F49Eh
  loc_0049F47B: push 0000004Ch
  loc_0049F47D: push 0041C3F0h
  loc_0049F482: mov ecx, var_D0
  loc_0049F488: push ecx
  loc_0049F489: mov edx, var_C0
  loc_0049F48F: push edx
  loc_0049F490: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049F496: mov var_134, eax
  loc_0049F49C: jmp 0049F4A8h
  loc_0049F49E: mov var_134, 00000000h
  loc_0049F4A8: mov eax, var_30
  loc_0049F4AB: mov var_C4, eax
  loc_0049F4B1: mov ecx, arg_10
  loc_0049F4B4: mov dx, [ecx]
  loc_0049F4B7: mov var_7C, dx
  loc_0049F4BB: mov var_84, 0000000Bh
  loc_0049F4C5: lea eax, var_2C
  loc_0049F4C8: push eax
  loc_0049F4C9: mov eax, 00000010h
  loc_0049F4CE: call 0040C690h ; __vbaChkstk
  loc_0049F4D3: mov ecx, esp
  loc_0049F4D5: mov edx, var_84
  loc_0049F4DB: mov [ecx], edx
  loc_0049F4DD: mov eax, var_80
  loc_0049F4E0: mov [ecx+00000004h], eax
  loc_0049F4E3: mov edx, var_7C
  loc_0049F4E6: mov [ecx+00000008h], edx
  loc_0049F4E9: mov eax, var_78
  loc_0049F4EC: mov [ecx+0000000Ch], eax
  loc_0049F4EF: push 00000000h
  loc_0049F4F1: push 00000001h
  loc_0049F4F3: push 00000003h
  loc_0049F4F5: push 00418944h ; "Fl_Cancelar"
  loc_0049F4FA: mov ecx, var_D0
  loc_0049F500: mov edx, [ecx]
  loc_0049F502: mov eax, var_D0
  loc_0049F508: push eax
  loc_0049F509: call [edx+00000048h]
  loc_0049F50C: fnclex
  loc_0049F50E: mov var_BC, eax
  loc_0049F514: cmp var_BC, 00000000h
  loc_0049F51B: jge 0049F540h
  loc_0049F51D: push 00000048h
  loc_0049F51F: push 0041C3F0h
  loc_0049F524: mov ecx, var_D0
  loc_0049F52A: push ecx
  loc_0049F52B: mov edx, var_BC
  loc_0049F531: push edx
  loc_0049F532: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049F538: mov var_138, eax
  loc_0049F53E: jmp 0049F54Ah
  loc_0049F540: mov var_138, 00000000h
  loc_0049F54A: mov eax, var_2C
  loc_0049F54D: mov var_F8, eax
  loc_0049F553: mov var_2C, 00000000h
  loc_0049F55A: mov ecx, var_F8
  loc_0049F560: push ecx
  loc_0049F561: lea edx, var_34
  loc_0049F564: push edx
  loc_0049F565: call [004010FCh] ; __vbaObjSet
  loc_0049F56B: push eax
  loc_0049F56C: mov eax, var_C4
  loc_0049F572: mov ecx, [eax]
  loc_0049F574: mov edx, var_C4
  loc_0049F57A: push edx
  loc_0049F57B: call [ecx+00000028h]
  loc_0049F57E: fnclex
  loc_0049F580: mov var_C8, eax
  loc_0049F586: cmp var_C8, 00000000h
  loc_0049F58D: jge 0049F5B2h
  loc_0049F58F: push 00000028h
  loc_0049F591: push 0041C510h
  loc_0049F596: mov eax, var_C4
  loc_0049F59C: push eax
  loc_0049F59D: mov ecx, var_C8
  loc_0049F5A3: push ecx
  loc_0049F5A4: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049F5AA: mov var_13C, eax
  loc_0049F5B0: jmp 0049F5BCh
  loc_0049F5B2: mov var_13C, 00000000h
  loc_0049F5BC: lea edx, var_30
  loc_0049F5BF: push edx
  loc_0049F5C0: lea eax, var_34
  loc_0049F5C3: push eax
  loc_0049F5C4: push 00000002h
  loc_0049F5C6: call [00401058h] ; __vbaFreeObjList
  loc_0049F5CC: add esp, 0000000Ch
  loc_0049F5CF: lea ecx, var_84
  loc_0049F5D5: call [00401034h] ; __vbaFreeVar
  loc_0049F5DB: mov var_4, 00000017h
  loc_0049F5E2: lea ecx, var_30
  loc_0049F5E5: push ecx
  loc_0049F5E6: mov edx, var_D0
  loc_0049F5EC: mov eax, [edx]
  loc_0049F5EE: mov ecx, var_D0
  loc_0049F5F4: push ecx
  loc_0049F5F5: call [eax+0000004Ch]
  loc_0049F5F8: fnclex
  loc_0049F5FA: mov var_C0, eax
  loc_0049F600: cmp var_C0, 00000000h
  loc_0049F607: jge 0049F62Ch
  loc_0049F609: push 0000004Ch
  loc_0049F60B: push 0041C3F0h
  loc_0049F610: mov edx, var_D0
  loc_0049F616: push edx
  loc_0049F617: mov eax, var_C0
  loc_0049F61D: push eax
  loc_0049F61E: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049F624: mov var_140, eax
  loc_0049F62A: jmp 0049F636h
  loc_0049F62C: mov var_140, 00000000h
  loc_0049F636: mov ecx, var_30
  loc_0049F639: mov var_C4, ecx
  loc_0049F63F: mov edx, arg_14
  loc_0049F642: mov ax, [edx]
  loc_0049F645: mov var_7C, ax
  loc_0049F649: mov var_84, 00000002h
  loc_0049F653: lea ecx, var_2C
  loc_0049F656: push ecx
  loc_0049F657: mov eax, 00000010h
  loc_0049F65C: call 0040C690h ; __vbaChkstk
  loc_0049F661: mov edx, esp
  loc_0049F663: mov eax, var_84
  loc_0049F669: mov [edx], eax
  loc_0049F66B: mov ecx, var_80
  loc_0049F66E: mov [edx+00000004h], ecx
  loc_0049F671: mov eax, var_7C
  loc_0049F674: mov [edx+00000008h], eax
  loc_0049F677: mov ecx, var_78
  loc_0049F67A: mov [edx+0000000Ch], ecx
  loc_0049F67D: push 00000000h
  loc_0049F67F: push 00000002h
  loc_0049F681: push 00000003h
  loc_0049F683: push 0041D8F0h ; "Cd_Jogada"
  loc_0049F688: mov edx, var_D0
  loc_0049F68E: mov eax, [edx]
  loc_0049F690: mov ecx, var_D0
  loc_0049F696: push ecx
  loc_0049F697: call [eax+00000048h]
  loc_0049F69A: fnclex
  loc_0049F69C: mov var_BC, eax
  loc_0049F6A2: cmp var_BC, 00000000h
  loc_0049F6A9: jge 0049F6CEh
  loc_0049F6AB: push 00000048h
  loc_0049F6AD: push 0041C3F0h
  loc_0049F6B2: mov edx, var_D0
  loc_0049F6B8: push edx
  loc_0049F6B9: mov eax, var_BC
  loc_0049F6BF: push eax
  loc_0049F6C0: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049F6C6: mov var_144, eax
  loc_0049F6CC: jmp 0049F6D8h
  loc_0049F6CE: mov var_144, 00000000h
  loc_0049F6D8: mov ecx, var_2C
  loc_0049F6DB: mov var_FC, ecx
  loc_0049F6E1: mov var_2C, 00000000h
  loc_0049F6E8: mov edx, var_FC
  loc_0049F6EE: push edx
  loc_0049F6EF: lea eax, var_34
  loc_0049F6F2: push eax
  loc_0049F6F3: call [004010FCh] ; __vbaObjSet
  loc_0049F6F9: push eax
  loc_0049F6FA: mov ecx, var_C4
  loc_0049F700: mov edx, [ecx]
  loc_0049F702: mov eax, var_C4
  loc_0049F708: push eax
  loc_0049F709: call [edx+00000028h]
  loc_0049F70C: fnclex
  loc_0049F70E: mov var_C8, eax
  loc_0049F714: cmp var_C8, 00000000h
  loc_0049F71B: jge 0049F740h
  loc_0049F71D: push 00000028h
  loc_0049F71F: push 0041C510h
  loc_0049F724: mov ecx, var_C4
  loc_0049F72A: push ecx
  loc_0049F72B: mov edx, var_C8
  loc_0049F731: push edx
  loc_0049F732: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049F738: mov var_148, eax
  loc_0049F73E: jmp 0049F74Ah
  loc_0049F740: mov var_148, 00000000h
  loc_0049F74A: lea eax, var_30
  loc_0049F74D: push eax
  loc_0049F74E: lea ecx, var_34
  loc_0049F751: push ecx
  loc_0049F752: push 00000002h
  loc_0049F754: call [00401058h] ; __vbaFreeObjList
  loc_0049F75A: add esp, 0000000Ch
  loc_0049F75D: mov var_4, 00000019h
  loc_0049F764: lea edx, var_30
  loc_0049F767: push edx
  loc_0049F768: mov eax, var_D0
  loc_0049F76E: mov ecx, [eax]
  loc_0049F770: mov edx, var_D0
  loc_0049F776: push edx
  loc_0049F777: call [ecx+0000004Ch]
  loc_0049F77A: fnclex
  loc_0049F77C: mov var_C0, eax
  loc_0049F782: cmp var_C0, 00000000h
  loc_0049F789: jge 0049F7AEh
  loc_0049F78B: push 0000004Ch
  loc_0049F78D: push 0041C3F0h
  loc_0049F792: mov eax, var_D0
  loc_0049F798: push eax
  loc_0049F799: mov ecx, var_C0
  loc_0049F79F: push ecx
  loc_0049F7A0: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049F7A6: mov var_14C, eax
  loc_0049F7AC: jmp 0049F7B8h
  loc_0049F7AE: mov var_14C, 00000000h
  loc_0049F7B8: mov edx, var_30
  loc_0049F7BB: mov var_C4, edx
  loc_0049F7C1: mov eax, arg_18
  loc_0049F7C4: mov cx, [eax]
  loc_0049F7C7: mov var_7C, cx
  loc_0049F7CB: mov var_84, 00000002h
  loc_0049F7D5: lea edx, var_2C
  loc_0049F7D8: push edx
  loc_0049F7D9: mov eax, 00000010h
  loc_0049F7DE: call 0040C690h ; __vbaChkstk
  loc_0049F7E3: mov eax, esp
  loc_0049F7E5: mov ecx, var_84
  loc_0049F7EB: mov [eax], ecx
  loc_0049F7ED: mov edx, var_80
  loc_0049F7F0: mov [eax+00000004h], edx
  loc_0049F7F3: mov ecx, var_7C
  loc_0049F7F6: mov [eax+00000008h], ecx
  loc_0049F7F9: mov edx, var_78
  loc_0049F7FC: mov [eax+0000000Ch], edx
  loc_0049F7FF: push 00000000h
  loc_0049F801: push 00000002h
  loc_0049F803: push 00000003h
  loc_0049F805: push 0041D908h ; "Qt_JogadoresParaBater"
  loc_0049F80A: mov eax, var_D0
  loc_0049F810: mov ecx, [eax]
  loc_0049F812: mov edx, var_D0
  loc_0049F818: push edx
  loc_0049F819: call [ecx+00000048h]
  loc_0049F81C: fnclex
  loc_0049F81E: mov var_BC, eax
  loc_0049F824: cmp var_BC, 00000000h
  loc_0049F82B: jge 0049F850h
  loc_0049F82D: push 00000048h
  loc_0049F82F: push 0041C3F0h
  loc_0049F834: mov eax, var_D0
  loc_0049F83A: push eax
  loc_0049F83B: mov ecx, var_BC
  loc_0049F841: push ecx
  loc_0049F842: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049F848: mov var_150, eax
  loc_0049F84E: jmp 0049F85Ah
  loc_0049F850: mov var_150, 00000000h
  loc_0049F85A: mov edx, var_2C
  loc_0049F85D: mov var_100, edx
  loc_0049F863: mov var_2C, 00000000h
  loc_0049F86A: mov eax, var_100
  loc_0049F870: push eax
  loc_0049F871: lea ecx, var_34
  loc_0049F874: push ecx
  loc_0049F875: call [004010FCh] ; __vbaObjSet
  loc_0049F87B: push eax
  loc_0049F87C: mov edx, var_C4
  loc_0049F882: mov eax, [edx]
  loc_0049F884: mov ecx, var_C4
  loc_0049F88A: push ecx
  loc_0049F88B: call [eax+00000028h]
  loc_0049F88E: fnclex
  loc_0049F890: mov var_C8, eax
  loc_0049F896: cmp var_C8, 00000000h
  loc_0049F89D: jge 0049F8C2h
  loc_0049F89F: push 00000028h
  loc_0049F8A1: push 0041C510h
  loc_0049F8A6: mov edx, var_C4
  loc_0049F8AC: push edx
  loc_0049F8AD: mov eax, var_C8
  loc_0049F8B3: push eax
  loc_0049F8B4: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049F8BA: mov var_154, eax
  loc_0049F8C0: jmp 0049F8CCh
  loc_0049F8C2: mov var_154, 00000000h
  loc_0049F8CC: lea ecx, var_30
  loc_0049F8CF: push ecx
  loc_0049F8D0: lea edx, var_34
  loc_0049F8D3: push edx
  loc_0049F8D4: push 00000002h
  loc_0049F8D6: call [00401058h] ; __vbaFreeObjList
  loc_0049F8DC: add esp, 0000000Ch
  loc_0049F8DF: mov var_4, 0000001Bh
  loc_0049F8E6: lea eax, var_30
  loc_0049F8E9: push eax
  loc_0049F8EA: mov ecx, var_D0
  loc_0049F8F0: mov edx, [ecx]
  loc_0049F8F2: mov eax, var_D0
  loc_0049F8F8: push eax
  loc_0049F8F9: call [edx+0000004Ch]
  loc_0049F8FC: fnclex
  loc_0049F8FE: mov var_C0, eax
  loc_0049F904: cmp var_C0, 00000000h
  loc_0049F90B: jge 0049F930h
  loc_0049F90D: push 0000004Ch
  loc_0049F90F: push 0041C3F0h
  loc_0049F914: mov ecx, var_D0
  loc_0049F91A: push ecx
  loc_0049F91B: mov edx, var_C0
  loc_0049F921: push edx
  loc_0049F922: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049F928: mov var_158, eax
  loc_0049F92E: jmp 0049F93Ah
  loc_0049F930: mov var_158, 00000000h
  loc_0049F93A: mov eax, var_30
  loc_0049F93D: mov var_C4, eax
  loc_0049F943: mov ecx, arg_1C
  loc_0049F946: mov edx, [ecx]
  loc_0049F948: mov var_7C, edx
  loc_0049F94B: mov var_84, 00000008h
  loc_0049F955: lea eax, var_2C
  loc_0049F958: push eax
  loc_0049F959: mov eax, 00000010h
  loc_0049F95E: call 0040C690h ; __vbaChkstk
  loc_0049F963: mov ecx, esp
  loc_0049F965: mov edx, var_84
  loc_0049F96B: mov [ecx], edx
  loc_0049F96D: mov eax, var_80
  loc_0049F970: mov [ecx+00000004h], eax
  loc_0049F973: mov edx, var_7C
  loc_0049F976: mov [ecx+00000008h], edx
  loc_0049F979: mov eax, var_78
  loc_0049F97C: mov [ecx+0000000Ch], eax
  loc_0049F97F: push 000000FFh
  loc_0049F984: push 00000002h
  loc_0049F986: push 000000C8h
  loc_0049F98B: push 0041D938h ; "Cartela"
  loc_0049F990: mov ecx, var_D0
  loc_0049F996: mov edx, [ecx]
  loc_0049F998: mov eax, var_D0
  loc_0049F99E: push eax
  loc_0049F99F: call [edx+00000048h]
  loc_0049F9A2: fnclex
  loc_0049F9A4: mov var_BC, eax
  loc_0049F9AA: cmp var_BC, 00000000h
  loc_0049F9B1: jge 0049F9D6h
  loc_0049F9B3: push 00000048h
  loc_0049F9B5: push 0041C3F0h
  loc_0049F9BA: mov ecx, var_D0
  loc_0049F9C0: push ecx
  loc_0049F9C1: mov edx, var_BC
  loc_0049F9C7: push edx
  loc_0049F9C8: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049F9CE: mov var_15C, eax
  loc_0049F9D4: jmp 0049F9E0h
  loc_0049F9D6: mov var_15C, 00000000h
  loc_0049F9E0: mov eax, var_2C
  loc_0049F9E3: mov var_104, eax
  loc_0049F9E9: mov var_2C, 00000000h
  loc_0049F9F0: mov ecx, var_104
  loc_0049F9F6: push ecx
  loc_0049F9F7: lea edx, var_34
  loc_0049F9FA: push edx
  loc_0049F9FB: call [004010FCh] ; __vbaObjSet
  loc_0049FA01: push eax
  loc_0049FA02: mov eax, var_C4
  loc_0049FA08: mov ecx, [eax]
  loc_0049FA0A: mov edx, var_C4
  loc_0049FA10: push edx
  loc_0049FA11: call [ecx+00000028h]
  loc_0049FA14: fnclex
  loc_0049FA16: mov var_C8, eax
  loc_0049FA1C: cmp var_C8, 00000000h
  loc_0049FA23: jge 0049FA48h
  loc_0049FA25: push 00000028h
  loc_0049FA27: push 0041C510h
  loc_0049FA2C: mov eax, var_C4
  loc_0049FA32: push eax
  loc_0049FA33: mov ecx, var_C8
  loc_0049FA39: push ecx
  loc_0049FA3A: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049FA40: mov var_160, eax
  loc_0049FA46: jmp 0049FA52h
  loc_0049FA48: mov var_160, 00000000h
  loc_0049FA52: lea edx, var_30
  loc_0049FA55: push edx
  loc_0049FA56: lea eax, var_34
  loc_0049FA59: push eax
  loc_0049FA5A: push 00000002h
  loc_0049FA5C: call [00401058h] ; __vbaFreeObjList
  loc_0049FA62: add esp, 0000000Ch
  loc_0049FA65: mov var_4, 0000001Dh
  loc_0049FA6C: lea ecx, var_30
  loc_0049FA6F: push ecx
  loc_0049FA70: mov edx, var_D0
  loc_0049FA76: mov eax, [edx]
  loc_0049FA78: mov ecx, var_D0
  loc_0049FA7E: push ecx
  loc_0049FA7F: call [eax+0000004Ch]
  loc_0049FA82: fnclex
  loc_0049FA84: mov var_C0, eax
  loc_0049FA8A: cmp var_C0, 00000000h
  loc_0049FA91: jge 0049FAB6h
  loc_0049FA93: push 0000004Ch
  loc_0049FA95: push 0041C3F0h
  loc_0049FA9A: mov edx, var_D0
  loc_0049FAA0: push edx
  loc_0049FAA1: mov eax, var_C0
  loc_0049FAA7: push eax
  loc_0049FAA8: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049FAAE: mov var_164, eax
  loc_0049FAB4: jmp 0049FAC0h
  loc_0049FAB6: mov var_164, 00000000h
  loc_0049FAC0: mov ecx, var_30
  loc_0049FAC3: mov var_C4, ecx
  loc_0049FAC9: mov edx, arg_20
  loc_0049FACC: mov ax, [edx]
  loc_0049FACF: mov var_7C, ax
  loc_0049FAD3: mov var_84, 0000000Bh
  loc_0049FADD: lea ecx, var_2C
  loc_0049FAE0: push ecx
  loc_0049FAE1: mov eax, 00000010h
  loc_0049FAE6: call 0040C690h ; __vbaChkstk
  loc_0049FAEB: mov edx, esp
  loc_0049FAED: mov eax, var_84
  loc_0049FAF3: mov [edx], eax
  loc_0049FAF5: mov ecx, var_80
  loc_0049FAF8: mov [edx+00000004h], ecx
  loc_0049FAFB: mov eax, var_7C
  loc_0049FAFE: mov [edx+00000008h], eax
  loc_0049FB01: mov ecx, var_78
  loc_0049FB04: mov [edx+0000000Ch], ecx
  loc_0049FB07: push 00000000h
  loc_0049FB09: push 00000002h
  loc_0049FB0B: push 00000003h
  loc_0049FB0D: push 0041D94Ch ; "FimRodada"
  loc_0049FB12: mov edx, var_D0
  loc_0049FB18: mov eax, [edx]
  loc_0049FB1A: mov ecx, var_D0
  loc_0049FB20: push ecx
  loc_0049FB21: call [eax+00000048h]
  loc_0049FB24: fnclex
  loc_0049FB26: mov var_BC, eax
  loc_0049FB2C: cmp var_BC, 00000000h
  loc_0049FB33: jge 0049FB58h
  loc_0049FB35: push 00000048h
  loc_0049FB37: push 0041C3F0h
  loc_0049FB3C: mov edx, var_D0
  loc_0049FB42: push edx
  loc_0049FB43: mov eax, var_BC
  loc_0049FB49: push eax
  loc_0049FB4A: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049FB50: mov var_168, eax
  loc_0049FB56: jmp 0049FB62h
  loc_0049FB58: mov var_168, 00000000h
  loc_0049FB62: mov ecx, var_2C
  loc_0049FB65: mov var_108, ecx
  loc_0049FB6B: mov var_2C, 00000000h
  loc_0049FB72: mov edx, var_108
  loc_0049FB78: push edx
  loc_0049FB79: lea eax, var_34
  loc_0049FB7C: push eax
  loc_0049FB7D: call [004010FCh] ; __vbaObjSet
  loc_0049FB83: push eax
  loc_0049FB84: mov ecx, var_C4
  loc_0049FB8A: mov edx, [ecx]
  loc_0049FB8C: mov eax, var_C4
  loc_0049FB92: push eax
  loc_0049FB93: call [edx+00000028h]
  loc_0049FB96: fnclex
  loc_0049FB98: mov var_C8, eax
  loc_0049FB9E: cmp var_C8, 00000000h
  loc_0049FBA5: jge 0049FBCAh
  loc_0049FBA7: push 00000028h
  loc_0049FBA9: push 0041C510h
  loc_0049FBAE: mov ecx, var_C4
  loc_0049FBB4: push ecx
  loc_0049FBB5: mov edx, var_C8
  loc_0049FBBB: push edx
  loc_0049FBBC: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049FBC2: mov var_16C, eax
  loc_0049FBC8: jmp 0049FBD4h
  loc_0049FBCA: mov var_16C, 00000000h
  loc_0049FBD4: lea eax, var_30
  loc_0049FBD7: push eax
  loc_0049FBD8: lea ecx, var_34
  loc_0049FBDB: push ecx
  loc_0049FBDC: push 00000002h
  loc_0049FBDE: call [00401058h] ; __vbaFreeObjList
  loc_0049FBE4: add esp, 0000000Ch
  loc_0049FBE7: lea ecx, var_84
  loc_0049FBED: call [00401034h] ; __vbaFreeVar
  loc_0049FBF3: mov var_4, 0000001Fh
  loc_0049FBFA: push FFFFFFFFh
  loc_0049FBFC: mov edx, var_D0
  loc_0049FC02: mov eax, [edx]
  loc_0049FC04: mov ecx, var_D0
  loc_0049FC0A: push ecx
  loc_0049FC0B: call [eax+00000040h]
  loc_0049FC0E: fnclex
  loc_0049FC10: mov var_BC, eax
  loc_0049FC16: cmp var_BC, 00000000h
  loc_0049FC1D: jge 0049FC42h
  loc_0049FC1F: push 00000040h
  loc_0049FC21: push 0041C3F0h
  loc_0049FC26: mov edx, var_D0
  loc_0049FC2C: push edx
  loc_0049FC2D: mov eax, var_BC
  loc_0049FC33: push eax
  loc_0049FC34: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049FC3A: mov var_170, eax
  loc_0049FC40: jmp 0049FC4Ch
  loc_0049FC42: mov var_170, 00000000h
  loc_0049FC4C: mov var_4, 00000021h
  loc_0049FC53: mov var_4C, 80020004h
  loc_0049FC5A: mov var_54, 0000000Ah
  loc_0049FC61: mov var_3C, 80020004h
  loc_0049FC68: mov var_44, 0000000Ah
  loc_0049FC6F: lea ecx, var_44
  loc_0049FC72: call [00401310h] ; __vbaFreeVarg
  loc_0049FC78: lea ecx, var_2C
  loc_0049FC7B: push ecx
  loc_0049FC7C: push FFFFFFFFh
  loc_0049FC7E: lea edx, var_54
  loc_0049FC81: push edx
  loc_0049FC82: lea eax, var_44
  loc_0049FC85: push eax
  loc_0049FC86: mov ecx, var_D0
  loc_0049FC8C: mov edx, [ecx]
  loc_0049FC8E: mov eax, var_D0
  loc_0049FC94: push eax
  loc_0049FC95: call [edx+00000044h]
  loc_0049FC98: fnclex
  loc_0049FC9A: mov var_BC, eax
  loc_0049FCA0: cmp var_BC, 00000000h
  loc_0049FCA7: jge 0049FCCCh
  loc_0049FCA9: push 00000044h
  loc_0049FCAB: push 0041C3F0h
  loc_0049FCB0: mov ecx, var_D0
  loc_0049FCB6: push ecx
  loc_0049FCB7: mov edx, var_BC
  loc_0049FCBD: push edx
  loc_0049FCBE: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049FCC4: mov var_174, eax
  loc_0049FCCA: jmp 0049FCD6h
  loc_0049FCCC: mov var_174, 00000000h
  loc_0049FCD6: lea ecx, var_2C
  loc_0049FCD9: call [004013ACh] ; __vbaFreeObj
  loc_0049FCDF: lea eax, var_54
  loc_0049FCE2: push eax
  loc_0049FCE3: lea ecx, var_44
  loc_0049FCE6: push ecx
  loc_0049FCE7: push 00000002h
  loc_0049FCE9: call [0040104Ch] ; __vbaFreeVarList
  loc_0049FCEF: add esp, 0000000Ch
  loc_0049FCF2: mov var_4, 00000023h
  loc_0049FCF9: push 00000000h
  loc_0049FCFB: lea edx, var_D0
  loc_0049FD01: push edx
  loc_0049FD02: call [00401108h] ; __vbaObjSetAddref
  loc_0049FD08: jmp 004A095Eh
  loc_0049FD0D: mov var_4, 00000027h
  loc_0049FD14: mov eax, [004DC138h]
  loc_0049FD19: mov ecx, [eax]
  loc_0049FD1B: push ecx
  loc_0049FD1C: lea edx, var_D4
  loc_0049FD22: push edx
  loc_0049FD23: call [00401108h] ; __vbaObjSetAddref
  loc_0049FD29: mov var_4, 00000029h
  loc_0049FD30: lea eax, var_2C
  loc_0049FD33: push eax
  loc_0049FD34: mov ecx, var_D4
  loc_0049FD3A: mov edx, [ecx]
  loc_0049FD3C: mov eax, var_D4
  loc_0049FD42: push eax
  loc_0049FD43: call [edx+0000004Ch]
  loc_0049FD46: fnclex
  loc_0049FD48: mov var_BC, eax
  loc_0049FD4E: cmp var_BC, 00000000h
  loc_0049FD55: jge 0049FD7Ah
  loc_0049FD57: push 0000004Ch
  loc_0049FD59: push 0041C3F0h
  loc_0049FD5E: mov ecx, var_D4
  loc_0049FD64: push ecx
  loc_0049FD65: mov edx, var_BC
  loc_0049FD6B: push edx
  loc_0049FD6C: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049FD72: mov var_178, eax
  loc_0049FD78: jmp 0049FD84h
  loc_0049FD7A: mov var_178, 00000000h
  loc_0049FD84: mov eax, var_2C
  loc_0049FD87: mov var_C0, eax
  loc_0049FD8D: mov var_7C, 0041D8B8h ; "ID_Rodada"
  loc_0049FD94: mov var_84, 00000008h
  loc_0049FD9E: lea ecx, var_30
  loc_0049FDA1: push ecx
  loc_0049FDA2: mov eax, 00000010h
  loc_0049FDA7: call 0040C690h ; __vbaChkstk
  loc_0049FDAC: mov edx, esp
  loc_0049FDAE: mov eax, var_84
  loc_0049FDB4: mov [edx], eax
  loc_0049FDB6: mov ecx, var_80
  loc_0049FDB9: mov [edx+00000004h], ecx
  loc_0049FDBC: mov eax, var_7C
  loc_0049FDBF: mov [edx+00000008h], eax
  loc_0049FDC2: mov ecx, var_78
  loc_0049FDC5: mov [edx+0000000Ch], ecx
  loc_0049FDC8: mov edx, var_C0
  loc_0049FDCE: mov eax, [edx]
  loc_0049FDD0: mov ecx, var_C0
  loc_0049FDD6: push ecx
  loc_0049FDD7: call [eax+00000030h]
  loc_0049FDDA: fnclex
  loc_0049FDDC: mov var_C4, eax
  loc_0049FDE2: cmp var_C4, 00000000h
  loc_0049FDE9: jge 0049FE0Eh
  loc_0049FDEB: push 00000030h
  loc_0049FDED: push 0041C520h
  loc_0049FDF2: mov edx, var_C0
  loc_0049FDF8: push edx
  loc_0049FDF9: mov eax, var_C4
  loc_0049FDFF: push eax
  loc_0049FE00: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049FE06: mov var_17C, eax
  loc_0049FE0C: jmp 0049FE18h
  loc_0049FE0E: mov var_17C, 00000000h
  loc_0049FE18: mov ecx, var_30
  loc_0049FE1B: mov var_C8, ecx
  loc_0049FE21: mov edx, arg_8
  loc_0049FE24: mov eax, [edx]
  loc_0049FE26: mov var_8C, eax
  loc_0049FE2C: mov var_94, 00000003h
  loc_0049FE36: mov eax, 00000010h
  loc_0049FE3B: call 0040C690h ; __vbaChkstk
  loc_0049FE40: mov ecx, esp
  loc_0049FE42: mov edx, var_94
  loc_0049FE48: mov [ecx], edx
  loc_0049FE4A: mov eax, var_90
  loc_0049FE50: mov [ecx+00000004h], eax
  loc_0049FE53: mov edx, var_8C
  loc_0049FE59: mov [ecx+00000008h], edx
  loc_0049FE5C: mov eax, var_88
  loc_0049FE62: mov [ecx+0000000Ch], eax
  loc_0049FE65: mov ecx, var_C8
  loc_0049FE6B: mov edx, [ecx]
  loc_0049FE6D: mov eax, var_C8
  loc_0049FE73: push eax
  loc_0049FE74: call [edx+0000002Ch]
  loc_0049FE77: fnclex
  loc_0049FE79: mov var_CC, eax
  loc_0049FE7F: cmp var_CC, 00000000h
  loc_0049FE86: jge 0049FEABh
  loc_0049FE88: push 0000002Ch
  loc_0049FE8A: push 0041C530h
  loc_0049FE8F: mov ecx, var_C8
  loc_0049FE95: push ecx
  loc_0049FE96: mov edx, var_CC
  loc_0049FE9C: push edx
  loc_0049FE9D: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049FEA3: mov var_180, eax
  loc_0049FEA9: jmp 0049FEB5h
  loc_0049FEAB: mov var_180, 00000000h
  loc_0049FEB5: lea eax, var_30
  loc_0049FEB8: push eax
  loc_0049FEB9: lea ecx, var_2C
  loc_0049FEBC: push ecx
  loc_0049FEBD: push 00000002h
  loc_0049FEBF: call [00401058h] ; __vbaFreeObjList
  loc_0049FEC5: add esp, 0000000Ch
  loc_0049FEC8: mov var_4, 0000002Bh
  loc_0049FECF: lea edx, var_2C
  loc_0049FED2: push edx
  loc_0049FED3: mov eax, var_D4
  loc_0049FED9: mov ecx, [eax]
  loc_0049FEDB: mov edx, var_D4
  loc_0049FEE1: push edx
  loc_0049FEE2: call [ecx+0000004Ch]
  loc_0049FEE5: fnclex
  loc_0049FEE7: mov var_BC, eax
  loc_0049FEED: cmp var_BC, 00000000h
  loc_0049FEF4: jge 0049FF19h
  loc_0049FEF6: push 0000004Ch
  loc_0049FEF8: push 0041C3F0h
  loc_0049FEFD: mov eax, var_D4
  loc_0049FF03: push eax
  loc_0049FF04: mov ecx, var_BC
  loc_0049FF0A: push ecx
  loc_0049FF0B: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049FF11: mov var_184, eax
  loc_0049FF17: jmp 0049FF23h
  loc_0049FF19: mov var_184, 00000000h
  loc_0049FF23: mov edx, var_2C
  loc_0049FF26: mov var_C0, edx
  loc_0049FF2C: mov var_7C, 0041D8D0h ; "BolaSorteada"
  loc_0049FF33: mov var_84, 00000008h
  loc_0049FF3D: lea eax, var_30
  loc_0049FF40: push eax
  loc_0049FF41: mov eax, 00000010h
  loc_0049FF46: call 0040C690h ; __vbaChkstk
  loc_0049FF4B: mov ecx, esp
  loc_0049FF4D: mov edx, var_84
  loc_0049FF53: mov [ecx], edx
  loc_0049FF55: mov eax, var_80
  loc_0049FF58: mov [ecx+00000004h], eax
  loc_0049FF5B: mov edx, var_7C
  loc_0049FF5E: mov [ecx+00000008h], edx
  loc_0049FF61: mov eax, var_78
  loc_0049FF64: mov [ecx+0000000Ch], eax
  loc_0049FF67: mov ecx, var_C0
  loc_0049FF6D: mov edx, [ecx]
  loc_0049FF6F: mov eax, var_C0
  loc_0049FF75: push eax
  loc_0049FF76: call [edx+00000030h]
  loc_0049FF79: fnclex
  loc_0049FF7B: mov var_C4, eax
  loc_0049FF81: cmp var_C4, 00000000h
  loc_0049FF88: jge 0049FFADh
  loc_0049FF8A: push 00000030h
  loc_0049FF8C: push 0041C520h
  loc_0049FF91: mov ecx, var_C0
  loc_0049FF97: push ecx
  loc_0049FF98: mov edx, var_C4
  loc_0049FF9E: push edx
  loc_0049FF9F: call [004010A8h] ; __vbaHresultCheckObj
  loc_0049FFA5: mov var_188, eax
  loc_0049FFAB: jmp 0049FFB7h
  loc_0049FFAD: mov var_188, 00000000h
  loc_0049FFB7: mov eax, var_30
  loc_0049FFBA: mov var_C8, eax
  loc_0049FFC0: mov ecx, arg_C
  loc_0049FFC3: mov dl, [ecx]
  loc_0049FFC5: mov var_8C, dl
  loc_0049FFCB: mov var_94, 00000011h
  loc_0049FFD5: mov eax, 00000010h
  loc_0049FFDA: call 0040C690h ; __vbaChkstk
  loc_0049FFDF: mov eax, esp
  loc_0049FFE1: mov ecx, var_94
  loc_0049FFE7: mov [eax], ecx
  loc_0049FFE9: mov edx, var_90
  loc_0049FFEF: mov [eax+00000004h], edx
  loc_0049FFF2: mov ecx, var_8C
  loc_0049FFF8: mov [eax+00000008h], ecx
  loc_0049FFFB: mov edx, var_88
  loc_004A0001: mov [eax+0000000Ch], edx
  loc_004A0004: mov eax, var_C8
  loc_004A000A: mov ecx, [eax]
  loc_004A000C: mov edx, var_C8
  loc_004A0012: push edx
  loc_004A0013: call [ecx+0000002Ch]
  loc_004A0016: fnclex
  loc_004A0018: mov var_CC, eax
  loc_004A001E: cmp var_CC, 00000000h
  loc_004A0025: jge 004A004Ah
  loc_004A0027: push 0000002Ch
  loc_004A0029: push 0041C530h
  loc_004A002E: mov eax, var_C8
  loc_004A0034: push eax
  loc_004A0035: mov ecx, var_CC
  loc_004A003B: push ecx
  loc_004A003C: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A0042: mov var_18C, eax
  loc_004A0048: jmp 004A0054h
  loc_004A004A: mov var_18C, 00000000h
  loc_004A0054: lea edx, var_30
  loc_004A0057: push edx
  loc_004A0058: lea eax, var_2C
  loc_004A005B: push eax
  loc_004A005C: push 00000002h
  loc_004A005E: call [00401058h] ; __vbaFreeObjList
  loc_004A0064: add esp, 0000000Ch
  loc_004A0067: mov var_4, 0000002Dh
  loc_004A006E: lea ecx, var_2C
  loc_004A0071: push ecx
  loc_004A0072: mov edx, var_D4
  loc_004A0078: mov eax, [edx]
  loc_004A007A: mov ecx, var_D4
  loc_004A0080: push ecx
  loc_004A0081: call [eax+0000004Ch]
  loc_004A0084: fnclex
  loc_004A0086: mov var_BC, eax
  loc_004A008C: cmp var_BC, 00000000h
  loc_004A0093: jge 004A00B8h
  loc_004A0095: push 0000004Ch
  loc_004A0097: push 0041C3F0h
  loc_004A009C: mov edx, var_D4
  loc_004A00A2: push edx
  loc_004A00A3: mov eax, var_BC
  loc_004A00A9: push eax
  loc_004A00AA: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A00B0: mov var_190, eax
  loc_004A00B6: jmp 004A00C2h
  loc_004A00B8: mov var_190, 00000000h
  loc_004A00C2: mov ecx, var_2C
  loc_004A00C5: mov var_C0, ecx
  loc_004A00CB: mov var_7C, 00418944h ; "Fl_Cancelar"
  loc_004A00D2: mov var_84, 00000008h
  loc_004A00DC: lea edx, var_30
  loc_004A00DF: push edx
  loc_004A00E0: mov eax, 00000010h
  loc_004A00E5: call 0040C690h ; __vbaChkstk
  loc_004A00EA: mov eax, esp
  loc_004A00EC: mov ecx, var_84
  loc_004A00F2: mov [eax], ecx
  loc_004A00F4: mov edx, var_80
  loc_004A00F7: mov [eax+00000004h], edx
  loc_004A00FA: mov ecx, var_7C
  loc_004A00FD: mov [eax+00000008h], ecx
  loc_004A0100: mov edx, var_78
  loc_004A0103: mov [eax+0000000Ch], edx
  loc_004A0106: mov eax, var_C0
  loc_004A010C: mov ecx, [eax]
  loc_004A010E: mov edx, var_C0
  loc_004A0114: push edx
  loc_004A0115: call [ecx+00000030h]
  loc_004A0118: fnclex
  loc_004A011A: mov var_C4, eax
  loc_004A0120: cmp var_C4, 00000000h
  loc_004A0127: jge 004A014Ch
  loc_004A0129: push 00000030h
  loc_004A012B: push 0041C520h
  loc_004A0130: mov eax, var_C0
  loc_004A0136: push eax
  loc_004A0137: mov ecx, var_C4
  loc_004A013D: push ecx
  loc_004A013E: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A0144: mov var_194, eax
  loc_004A014A: jmp 004A0156h
  loc_004A014C: mov var_194, 00000000h
  loc_004A0156: mov edx, var_30
  loc_004A0159: mov var_C8, edx
  loc_004A015F: mov eax, arg_10
  loc_004A0162: mov cx, [eax]
  loc_004A0165: mov var_8C, cx
  loc_004A016C: mov var_94, 0000000Bh
  loc_004A0176: mov eax, 00000010h
  loc_004A017B: call 0040C690h ; __vbaChkstk
  loc_004A0180: mov edx, esp
  loc_004A0182: mov eax, var_94
  loc_004A0188: mov [edx], eax
  loc_004A018A: mov ecx, var_90
  loc_004A0190: mov [edx+00000004h], ecx
  loc_004A0193: mov eax, var_8C
  loc_004A0199: mov [edx+00000008h], eax
  loc_004A019C: mov ecx, var_88
  loc_004A01A2: mov [edx+0000000Ch], ecx
  loc_004A01A5: mov edx, var_C8
  loc_004A01AB: mov eax, [edx]
  loc_004A01AD: mov ecx, var_C8
  loc_004A01B3: push ecx
  loc_004A01B4: call [eax+0000002Ch]
  loc_004A01B7: fnclex
  loc_004A01B9: mov var_CC, eax
  loc_004A01BF: cmp var_CC, 00000000h
  loc_004A01C6: jge 004A01EBh
  loc_004A01C8: push 0000002Ch
  loc_004A01CA: push 0041C530h
  loc_004A01CF: mov edx, var_C8
  loc_004A01D5: push edx
  loc_004A01D6: mov eax, var_CC
  loc_004A01DC: push eax
  loc_004A01DD: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A01E3: mov var_198, eax
  loc_004A01E9: jmp 004A01F5h
  loc_004A01EB: mov var_198, 00000000h
  loc_004A01F5: lea ecx, var_30
  loc_004A01F8: push ecx
  loc_004A01F9: lea edx, var_2C
  loc_004A01FC: push edx
  loc_004A01FD: push 00000002h
  loc_004A01FF: call [00401058h] ; __vbaFreeObjList
  loc_004A0205: add esp, 0000000Ch
  loc_004A0208: lea ecx, var_94
  loc_004A020E: call [00401034h] ; __vbaFreeVar
  loc_004A0214: mov var_4, 0000002Fh
  loc_004A021B: lea eax, var_2C
  loc_004A021E: push eax
  loc_004A021F: mov ecx, var_D4
  loc_004A0225: mov edx, [ecx]
  loc_004A0227: mov eax, var_D4
  loc_004A022D: push eax
  loc_004A022E: call [edx+0000004Ch]
  loc_004A0231: fnclex
  loc_004A0233: mov var_BC, eax
  loc_004A0239: cmp var_BC, 00000000h
  loc_004A0240: jge 004A0265h
  loc_004A0242: push 0000004Ch
  loc_004A0244: push 0041C3F0h
  loc_004A0249: mov ecx, var_D4
  loc_004A024F: push ecx
  loc_004A0250: mov edx, var_BC
  loc_004A0256: push edx
  loc_004A0257: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A025D: mov var_19C, eax
  loc_004A0263: jmp 004A026Fh
  loc_004A0265: mov var_19C, 00000000h
  loc_004A026F: mov eax, var_2C
  loc_004A0272: mov var_C0, eax
  loc_004A0278: mov var_7C, 0041D8F0h ; "Cd_Jogada"
  loc_004A027F: mov var_84, 00000008h
  loc_004A0289: lea ecx, var_30
  loc_004A028C: push ecx
  loc_004A028D: mov eax, 00000010h
  loc_004A0292: call 0040C690h ; __vbaChkstk
  loc_004A0297: mov edx, esp
  loc_004A0299: mov eax, var_84
  loc_004A029F: mov [edx], eax
  loc_004A02A1: mov ecx, var_80
  loc_004A02A4: mov [edx+00000004h], ecx
  loc_004A02A7: mov eax, var_7C
  loc_004A02AA: mov [edx+00000008h], eax
  loc_004A02AD: mov ecx, var_78
  loc_004A02B0: mov [edx+0000000Ch], ecx
  loc_004A02B3: mov edx, var_C0
  loc_004A02B9: mov eax, [edx]
  loc_004A02BB: mov ecx, var_C0
  loc_004A02C1: push ecx
  loc_004A02C2: call [eax+00000030h]
  loc_004A02C5: fnclex
  loc_004A02C7: mov var_C4, eax
  loc_004A02CD: cmp var_C4, 00000000h
  loc_004A02D4: jge 004A02F9h
  loc_004A02D6: push 00000030h
  loc_004A02D8: push 0041C520h
  loc_004A02DD: mov edx, var_C0
  loc_004A02E3: push edx
  loc_004A02E4: mov eax, var_C4
  loc_004A02EA: push eax
  loc_004A02EB: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A02F1: mov var_1A0, eax
  loc_004A02F7: jmp 004A0303h
  loc_004A02F9: mov var_1A0, 00000000h
  loc_004A0303: mov ecx, var_30
  loc_004A0306: mov var_C8, ecx
  loc_004A030C: mov edx, arg_14
  loc_004A030F: mov ax, [edx]
  loc_004A0312: mov var_8C, ax
  loc_004A0319: mov var_94, 00000002h
  loc_004A0323: mov eax, 00000010h
  loc_004A0328: call 0040C690h ; __vbaChkstk
  loc_004A032D: mov ecx, esp
  loc_004A032F: mov edx, var_94
  loc_004A0335: mov [ecx], edx
  loc_004A0337: mov eax, var_90
  loc_004A033D: mov [ecx+00000004h], eax
  loc_004A0340: mov edx, var_8C
  loc_004A0346: mov [ecx+00000008h], edx
  loc_004A0349: mov eax, var_88
  loc_004A034F: mov [ecx+0000000Ch], eax
  loc_004A0352: mov ecx, var_C8
  loc_004A0358: mov edx, [ecx]
  loc_004A035A: mov eax, var_C8
  loc_004A0360: push eax
  loc_004A0361: call [edx+0000002Ch]
  loc_004A0364: fnclex
  loc_004A0366: mov var_CC, eax
  loc_004A036C: cmp var_CC, 00000000h
  loc_004A0373: jge 004A0398h
  loc_004A0375: push 0000002Ch
  loc_004A0377: push 0041C530h
  loc_004A037C: mov ecx, var_C8
  loc_004A0382: push ecx
  loc_004A0383: mov edx, var_CC
  loc_004A0389: push edx
  loc_004A038A: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A0390: mov var_1A4, eax
  loc_004A0396: jmp 004A03A2h
  loc_004A0398: mov var_1A4, 00000000h
  loc_004A03A2: lea eax, var_30
  loc_004A03A5: push eax
  loc_004A03A6: lea ecx, var_2C
  loc_004A03A9: push ecx
  loc_004A03AA: push 00000002h
  loc_004A03AC: call [00401058h] ; __vbaFreeObjList
  loc_004A03B2: add esp, 0000000Ch
  loc_004A03B5: mov var_4, 00000031h
  loc_004A03BC: lea edx, var_2C
  loc_004A03BF: push edx
  loc_004A03C0: mov eax, var_D4
  loc_004A03C6: mov ecx, [eax]
  loc_004A03C8: mov edx, var_D4
  loc_004A03CE: push edx
  loc_004A03CF: call [ecx+0000004Ch]
  loc_004A03D2: fnclex
  loc_004A03D4: mov var_BC, eax
  loc_004A03DA: cmp var_BC, 00000000h
  loc_004A03E1: jge 004A0406h
  loc_004A03E3: push 0000004Ch
  loc_004A03E5: push 0041C3F0h
  loc_004A03EA: mov eax, var_D4
  loc_004A03F0: push eax
  loc_004A03F1: mov ecx, var_BC
  loc_004A03F7: push ecx
  loc_004A03F8: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A03FE: mov var_1A8, eax
  loc_004A0404: jmp 004A0410h
  loc_004A0406: mov var_1A8, 00000000h
  loc_004A0410: mov edx, var_2C
  loc_004A0413: mov var_C0, edx
  loc_004A0419: mov var_7C, 0041D908h ; "Qt_JogadoresParaBater"
  loc_004A0420: mov var_84, 00000008h
  loc_004A042A: lea eax, var_30
  loc_004A042D: push eax
  loc_004A042E: mov eax, 00000010h
  loc_004A0433: call 0040C690h ; __vbaChkstk
  loc_004A0438: mov ecx, esp
  loc_004A043A: mov edx, var_84
  loc_004A0440: mov [ecx], edx
  loc_004A0442: mov eax, var_80
  loc_004A0445: mov [ecx+00000004h], eax
  loc_004A0448: mov edx, var_7C
  loc_004A044B: mov [ecx+00000008h], edx
  loc_004A044E: mov eax, var_78
  loc_004A0451: mov [ecx+0000000Ch], eax
  loc_004A0454: mov ecx, var_C0
  loc_004A045A: mov edx, [ecx]
  loc_004A045C: mov eax, var_C0
  loc_004A0462: push eax
  loc_004A0463: call [edx+00000030h]
  loc_004A0466: fnclex
  loc_004A0468: mov var_C4, eax
  loc_004A046E: cmp var_C4, 00000000h
  loc_004A0475: jge 004A049Ah
  loc_004A0477: push 00000030h
  loc_004A0479: push 0041C520h
  loc_004A047E: mov ecx, var_C0
  loc_004A0484: push ecx
  loc_004A0485: mov edx, var_C4
  loc_004A048B: push edx
  loc_004A048C: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A0492: mov var_1AC, eax
  loc_004A0498: jmp 004A04A4h
  loc_004A049A: mov var_1AC, 00000000h
  loc_004A04A4: mov eax, var_30
  loc_004A04A7: mov var_C8, eax
  loc_004A04AD: mov ecx, arg_18
  loc_004A04B0: mov dx, [ecx]
  loc_004A04B3: mov var_8C, dx
  loc_004A04BA: mov var_94, 00000002h
  loc_004A04C4: mov eax, 00000010h
  loc_004A04C9: call 0040C690h ; __vbaChkstk
  loc_004A04CE: mov eax, esp
  loc_004A04D0: mov ecx, var_94
  loc_004A04D6: mov [eax], ecx
  loc_004A04D8: mov edx, var_90
  loc_004A04DE: mov [eax+00000004h], edx
  loc_004A04E1: mov ecx, var_8C
  loc_004A04E7: mov [eax+00000008h], ecx
  loc_004A04EA: mov edx, var_88
  loc_004A04F0: mov [eax+0000000Ch], edx
  loc_004A04F3: mov eax, var_C8
  loc_004A04F9: mov ecx, [eax]
  loc_004A04FB: mov edx, var_C8
  loc_004A0501: push edx
  loc_004A0502: call [ecx+0000002Ch]
  loc_004A0505: fnclex
  loc_004A0507: mov var_CC, eax
  loc_004A050D: cmp var_CC, 00000000h
  loc_004A0514: jge 004A0539h
  loc_004A0516: push 0000002Ch
  loc_004A0518: push 0041C530h
  loc_004A051D: mov eax, var_C8
  loc_004A0523: push eax
  loc_004A0524: mov ecx, var_CC
  loc_004A052A: push ecx
  loc_004A052B: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A0531: mov var_1B0, eax
  loc_004A0537: jmp 004A0543h
  loc_004A0539: mov var_1B0, 00000000h
  loc_004A0543: lea edx, var_30
  loc_004A0546: push edx
  loc_004A0547: lea eax, var_2C
  loc_004A054A: push eax
  loc_004A054B: push 00000002h
  loc_004A054D: call [00401058h] ; __vbaFreeObjList
  loc_004A0553: add esp, 0000000Ch
  loc_004A0556: mov var_4, 00000033h
  loc_004A055D: lea ecx, var_2C
  loc_004A0560: push ecx
  loc_004A0561: mov edx, var_D4
  loc_004A0567: mov eax, [edx]
  loc_004A0569: mov ecx, var_D4
  loc_004A056F: push ecx
  loc_004A0570: call [eax+0000004Ch]
  loc_004A0573: fnclex
  loc_004A0575: mov var_BC, eax
  loc_004A057B: cmp var_BC, 00000000h
  loc_004A0582: jge 004A05A7h
  loc_004A0584: push 0000004Ch
  loc_004A0586: push 0041C3F0h
  loc_004A058B: mov edx, var_D4
  loc_004A0591: push edx
  loc_004A0592: mov eax, var_BC
  loc_004A0598: push eax
  loc_004A0599: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A059F: mov var_1B4, eax
  loc_004A05A5: jmp 004A05B1h
  loc_004A05A7: mov var_1B4, 00000000h
  loc_004A05B1: mov ecx, var_2C
  loc_004A05B4: mov var_C0, ecx
  loc_004A05BA: mov var_7C, 0041D938h ; "Cartela"
  loc_004A05C1: mov var_84, 00000008h
  loc_004A05CB: lea edx, var_30
  loc_004A05CE: push edx
  loc_004A05CF: mov eax, 00000010h
  loc_004A05D4: call 0040C690h ; __vbaChkstk
  loc_004A05D9: mov eax, esp
  loc_004A05DB: mov ecx, var_84
  loc_004A05E1: mov [eax], ecx
  loc_004A05E3: mov edx, var_80
  loc_004A05E6: mov [eax+00000004h], edx
  loc_004A05E9: mov ecx, var_7C
  loc_004A05EC: mov [eax+00000008h], ecx
  loc_004A05EF: mov edx, var_78
  loc_004A05F2: mov [eax+0000000Ch], edx
  loc_004A05F5: mov eax, var_C0
  loc_004A05FB: mov ecx, [eax]
  loc_004A05FD: mov edx, var_C0
  loc_004A0603: push edx
  loc_004A0604: call [ecx+00000030h]
  loc_004A0607: fnclex
  loc_004A0609: mov var_C4, eax
  loc_004A060F: cmp var_C4, 00000000h
  loc_004A0616: jge 004A063Bh
  loc_004A0618: push 00000030h
  loc_004A061A: push 0041C520h
  loc_004A061F: mov eax, var_C0
  loc_004A0625: push eax
  loc_004A0626: mov ecx, var_C4
  loc_004A062C: push ecx
  loc_004A062D: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A0633: mov var_1B8, eax
  loc_004A0639: jmp 004A0645h
  loc_004A063B: mov var_1B8, 00000000h
  loc_004A0645: mov edx, var_30
  loc_004A0648: mov var_C8, edx
  loc_004A064E: mov eax, arg_1C
  loc_004A0651: mov ecx, [eax]
  loc_004A0653: mov var_8C, ecx
  loc_004A0659: mov var_94, 00000008h
  loc_004A0663: mov eax, 00000010h
  loc_004A0668: call 0040C690h ; __vbaChkstk
  loc_004A066D: mov edx, esp
  loc_004A066F: mov eax, var_94
  loc_004A0675: mov [edx], eax
  loc_004A0677: mov ecx, var_90
  loc_004A067D: mov [edx+00000004h], ecx
  loc_004A0680: mov eax, var_8C
  loc_004A0686: mov [edx+00000008h], eax
  loc_004A0689: mov ecx, var_88
  loc_004A068F: mov [edx+0000000Ch], ecx
  loc_004A0692: mov edx, var_C8
  loc_004A0698: mov eax, [edx]
  loc_004A069A: mov ecx, var_C8
  loc_004A06A0: push ecx
  loc_004A06A1: call [eax+0000002Ch]
  loc_004A06A4: fnclex
  loc_004A06A6: mov var_CC, eax
  loc_004A06AC: cmp var_CC, 00000000h
  loc_004A06B3: jge 004A06D8h
  loc_004A06B5: push 0000002Ch
  loc_004A06B7: push 0041C530h
  loc_004A06BC: mov edx, var_C8
  loc_004A06C2: push edx
  loc_004A06C3: mov eax, var_CC
  loc_004A06C9: push eax
  loc_004A06CA: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A06D0: mov var_1BC, eax
  loc_004A06D6: jmp 004A06E2h
  loc_004A06D8: mov var_1BC, 00000000h
  loc_004A06E2: lea ecx, var_30
  loc_004A06E5: push ecx
  loc_004A06E6: lea edx, var_2C
  loc_004A06E9: push edx
  loc_004A06EA: push 00000002h
  loc_004A06EC: call [00401058h] ; __vbaFreeObjList
  loc_004A06F2: add esp, 0000000Ch
  loc_004A06F5: mov var_4, 00000035h
  loc_004A06FC: lea eax, var_2C
  loc_004A06FF: push eax
  loc_004A0700: mov ecx, var_D4
  loc_004A0706: mov edx, [ecx]
  loc_004A0708: mov eax, var_D4
  loc_004A070E: push eax
  loc_004A070F: call [edx+0000004Ch]
  loc_004A0712: fnclex
  loc_004A0714: mov var_BC, eax
  loc_004A071A: cmp var_BC, 00000000h
  loc_004A0721: jge 004A0746h
  loc_004A0723: push 0000004Ch
  loc_004A0725: push 0041C3F0h
  loc_004A072A: mov ecx, var_D4
  loc_004A0730: push ecx
  loc_004A0731: mov edx, var_BC
  loc_004A0737: push edx
  loc_004A0738: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A073E: mov var_1C0, eax
  loc_004A0744: jmp 004A0750h
  loc_004A0746: mov var_1C0, 00000000h
  loc_004A0750: mov eax, var_2C
  loc_004A0753: mov var_C0, eax
  loc_004A0759: mov var_7C, 0041D94Ch ; "FimRodada"
  loc_004A0760: mov var_84, 00000008h
  loc_004A076A: lea ecx, var_30
  loc_004A076D: push ecx
  loc_004A076E: mov eax, 00000010h
  loc_004A0773: call 0040C690h ; __vbaChkstk
  loc_004A0778: mov edx, esp
  loc_004A077A: mov eax, var_84
  loc_004A0780: mov [edx], eax
  loc_004A0782: mov ecx, var_80
  loc_004A0785: mov [edx+00000004h], ecx
  loc_004A0788: mov eax, var_7C
  loc_004A078B: mov [edx+00000008h], eax
  loc_004A078E: mov ecx, var_78
  loc_004A0791: mov [edx+0000000Ch], ecx
  loc_004A0794: mov edx, var_C0
  loc_004A079A: mov eax, [edx]
  loc_004A079C: mov ecx, var_C0
  loc_004A07A2: push ecx
  loc_004A07A3: call [eax+00000030h]
  loc_004A07A6: fnclex
  loc_004A07A8: mov var_C4, eax
  loc_004A07AE: cmp var_C4, 00000000h
  loc_004A07B5: jge 004A07DAh
  loc_004A07B7: push 00000030h
  loc_004A07B9: push 0041C520h
  loc_004A07BE: mov edx, var_C0
  loc_004A07C4: push edx
  loc_004A07C5: mov eax, var_C4
  loc_004A07CB: push eax
  loc_004A07CC: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A07D2: mov var_1C4, eax
  loc_004A07D8: jmp 004A07E4h
  loc_004A07DA: mov var_1C4, 00000000h
  loc_004A07E4: mov ecx, var_30
  loc_004A07E7: mov var_C8, ecx
  loc_004A07ED: mov edx, arg_20
  loc_004A07F0: mov ax, [edx]
  loc_004A07F3: mov var_8C, ax
  loc_004A07FA: mov var_94, 0000000Bh
  loc_004A0804: mov eax, 00000010h
  loc_004A0809: call 0040C690h ; __vbaChkstk
  loc_004A080E: mov ecx, esp
  loc_004A0810: mov edx, var_94
  loc_004A0816: mov [ecx], edx
  loc_004A0818: mov eax, var_90
  loc_004A081E: mov [ecx+00000004h], eax
  loc_004A0821: mov edx, var_8C
  loc_004A0827: mov [ecx+00000008h], edx
  loc_004A082A: mov eax, var_88
  loc_004A0830: mov [ecx+0000000Ch], eax
  loc_004A0833: mov ecx, var_C8
  loc_004A0839: mov edx, [ecx]
  loc_004A083B: mov eax, var_C8
  loc_004A0841: push eax
  loc_004A0842: call [edx+0000002Ch]
  loc_004A0845: fnclex
  loc_004A0847: mov var_CC, eax
  loc_004A084D: cmp var_CC, 00000000h
  loc_004A0854: jge 004A0879h
  loc_004A0856: push 0000002Ch
  loc_004A0858: push 0041C530h
  loc_004A085D: mov ecx, var_C8
  loc_004A0863: push ecx
  loc_004A0864: mov edx, var_CC
  loc_004A086A: push edx
  loc_004A086B: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A0871: mov var_1C8, eax
  loc_004A0877: jmp 004A0883h
  loc_004A0879: mov var_1C8, 00000000h
  loc_004A0883: lea eax, var_30
  loc_004A0886: push eax
  loc_004A0887: lea ecx, var_2C
  loc_004A088A: push ecx
  loc_004A088B: push 00000002h
  loc_004A088D: call [00401058h] ; __vbaFreeObjList
  loc_004A0893: add esp, 0000000Ch
  loc_004A0896: lea ecx, var_94
  loc_004A089C: call [00401034h] ; __vbaFreeVar
  loc_004A08A2: mov var_4, 00000037h
  loc_004A08A9: mov var_4C, 80020004h
  loc_004A08B0: mov var_54, 0000000Ah
  loc_004A08B7: mov var_3C, 80020004h
  loc_004A08BE: mov var_44, 0000000Ah
  loc_004A08C5: lea ecx, var_44
  loc_004A08C8: call [00401310h] ; __vbaFreeVarg
  loc_004A08CE: lea edx, var_2C
  loc_004A08D1: push edx
  loc_004A08D2: push FFFFFFFFh
  loc_004A08D4: lea eax, var_54
  loc_004A08D7: push eax
  loc_004A08D8: lea ecx, var_44
  loc_004A08DB: push ecx
  loc_004A08DC: mov edx, var_D4
  loc_004A08E2: mov eax, [edx]
  loc_004A08E4: mov ecx, var_D4
  loc_004A08EA: push ecx
  loc_004A08EB: call [eax+00000044h]
  loc_004A08EE: fnclex
  loc_004A08F0: mov var_BC, eax
  loc_004A08F6: cmp var_BC, 00000000h
  loc_004A08FD: jge 004A0922h
  loc_004A08FF: push 00000044h
  loc_004A0901: push 0041C3F0h
  loc_004A0906: mov edx, var_D4
  loc_004A090C: push edx
  loc_004A090D: mov eax, var_BC
  loc_004A0913: push eax
  loc_004A0914: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A091A: mov var_1CC, eax
  loc_004A0920: jmp 004A092Ch
  loc_004A0922: mov var_1CC, 00000000h
  loc_004A092C: lea ecx, var_2C
  loc_004A092F: call [004013ACh] ; __vbaFreeObj
  loc_004A0935: lea ecx, var_54
  loc_004A0938: push ecx
  loc_004A0939: lea edx, var_44
  loc_004A093C: push edx
  loc_004A093D: push 00000002h
  loc_004A093F: call [0040104Ch] ; __vbaFreeVarList
  loc_004A0945: add esp, 0000000Ch
  loc_004A0948: mov var_4, 00000039h
  loc_004A094F: push 00000000h
  loc_004A0951: lea eax, var_D4
  loc_004A0957: push eax
  loc_004A0958: call [00401108h] ; __vbaObjSetAddref
  loc_004A095E: mov var_4, 0000003Dh
  loc_004A0965: lea ecx, var_2C
  loc_004A0968: push ecx
  loc_004A0969: mov edx, [004DC138h]
  loc_004A096F: mov eax, [edx]
  loc_004A0971: mov ecx, [004DC138h]
  loc_004A0977: mov edx, [ecx]
  loc_004A0979: mov ecx, [edx]
  loc_004A097B: push eax
  loc_004A097C: call [ecx+0000004Ch]
  loc_004A097F: fnclex
  loc_004A0981: mov var_BC, eax
  loc_004A0987: cmp var_BC, 00000000h
  loc_004A098E: jge 004A09B5h
  loc_004A0990: push 0000004Ch
  loc_004A0992: push 0041C3F0h
  loc_004A0997: mov edx, [004DC138h]
  loc_004A099D: mov eax, [edx]
  loc_004A099F: push eax
  loc_004A09A0: mov ecx, var_BC
  loc_004A09A6: push ecx
  loc_004A09A7: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A09AD: mov var_1D0, eax
  loc_004A09B3: jmp 004A09BFh
  loc_004A09B5: mov var_1D0, 00000000h
  loc_004A09BF: mov edx, var_2C
  loc_004A09C2: mov var_C0, edx
  loc_004A09C8: mov var_7C, 0041D8F0h ; "Cd_Jogada"
  loc_004A09CF: mov var_84, 00000008h
  loc_004A09D9: lea eax, var_30
  loc_004A09DC: push eax
  loc_004A09DD: mov eax, 00000010h
  loc_004A09E2: call 0040C690h ; __vbaChkstk
  loc_004A09E7: mov ecx, esp
  loc_004A09E9: mov edx, var_84
  loc_004A09EF: mov [ecx], edx
  loc_004A09F1: mov eax, var_80
  loc_004A09F4: mov [ecx+00000004h], eax
  loc_004A09F7: mov edx, var_7C
  loc_004A09FA: mov [ecx+00000008h], edx
  loc_004A09FD: mov eax, var_78
  loc_004A0A00: mov [ecx+0000000Ch], eax
  loc_004A0A03: mov ecx, var_C0
  loc_004A0A09: mov edx, [ecx]
  loc_004A0A0B: mov eax, var_C0
  loc_004A0A11: push eax
  loc_004A0A12: call [edx+00000030h]
  loc_004A0A15: fnclex
  loc_004A0A17: mov var_C4, eax
  loc_004A0A1D: cmp var_C4, 00000000h
  loc_004A0A24: jge 004A0A49h
  loc_004A0A26: push 00000030h
  loc_004A0A28: push 0041C520h
  loc_004A0A2D: mov ecx, var_C0
  loc_004A0A33: push ecx
  loc_004A0A34: mov edx, var_C4
  loc_004A0A3A: push edx
  loc_004A0A3B: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A0A41: mov var_1D4, eax
  loc_004A0A47: jmp 004A0A53h
  loc_004A0A49: mov var_1D4, 00000000h
  loc_004A0A53: mov eax, var_30
  loc_004A0A56: mov var_C8, eax
  loc_004A0A5C: lea ecx, var_44
  loc_004A0A5F: push ecx
  loc_004A0A60: mov edx, var_C8
  loc_004A0A66: mov eax, [edx]
  loc_004A0A68: mov ecx, var_C8
  loc_004A0A6E: push ecx
  loc_004A0A6F: call [eax+00000028h]
  loc_004A0A72: fnclex
  loc_004A0A74: mov var_CC, eax
  loc_004A0A7A: cmp var_CC, 00000000h
  loc_004A0A81: jge 004A0AA6h
  loc_004A0A83: push 00000028h
  loc_004A0A85: push 0041C530h
  loc_004A0A8A: mov edx, var_C8
  loc_004A0A90: push edx
  loc_004A0A91: mov eax, var_CC
  loc_004A0A97: push eax
  loc_004A0A98: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A0A9E: mov var_1D8, eax
  loc_004A0AA4: jmp 004A0AB0h
  loc_004A0AA6: mov var_1D8, 00000000h
  loc_004A0AB0: lea ecx, var_44
  loc_004A0AB3: push ecx
  loc_004A0AB4: call [0040127Ch] ; __vbaI2Var
  loc_004A0ABA: mov edx, arg_14
  loc_004A0ABD: mov [edx], ax
  loc_004A0AC0: lea eax, var_30
  loc_004A0AC3: push eax
  loc_004A0AC4: lea ecx, var_2C
  loc_004A0AC7: push ecx
  loc_004A0AC8: push 00000002h
  loc_004A0ACA: call [00401058h] ; __vbaFreeObjList
  loc_004A0AD0: add esp, 0000000Ch
  loc_004A0AD3: lea ecx, var_44
  loc_004A0AD6: call [00401034h] ; __vbaFreeVar
  loc_004A0ADC: mov var_4, 0000003Fh
  loc_004A0AE3: lea edx, var_2C
  loc_004A0AE6: push edx
  loc_004A0AE7: mov eax, [004DC138h]
  loc_004A0AEC: mov ecx, [eax]
  loc_004A0AEE: mov edx, [004DC138h]
  loc_004A0AF4: mov eax, [edx]
  loc_004A0AF6: mov edx, [eax]
  loc_004A0AF8: push ecx
  loc_004A0AF9: call [edx+0000004Ch]
  loc_004A0AFC: fnclex
  loc_004A0AFE: mov var_BC, eax
  loc_004A0B04: cmp var_BC, 00000000h
  loc_004A0B0B: jge 004A0B31h
  loc_004A0B0D: push 0000004Ch
  loc_004A0B0F: push 0041C3F0h
  loc_004A0B14: mov eax, [004DC138h]
  loc_004A0B19: mov ecx, [eax]
  loc_004A0B1B: push ecx
  loc_004A0B1C: mov edx, var_BC
  loc_004A0B22: push edx
  loc_004A0B23: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A0B29: mov var_1DC, eax
  loc_004A0B2F: jmp 004A0B3Bh
  loc_004A0B31: mov var_1DC, 00000000h
  loc_004A0B3B: mov eax, var_2C
  loc_004A0B3E: mov var_C0, eax
  loc_004A0B44: mov var_7C, 0041D908h ; "Qt_JogadoresParaBater"
  loc_004A0B4B: mov var_84, 00000008h
  loc_004A0B55: lea ecx, var_30
  loc_004A0B58: push ecx
  loc_004A0B59: mov eax, 00000010h
  loc_004A0B5E: call 0040C690h ; __vbaChkstk
  loc_004A0B63: mov edx, esp
  loc_004A0B65: mov eax, var_84
  loc_004A0B6B: mov [edx], eax
  loc_004A0B6D: mov ecx, var_80
  loc_004A0B70: mov [edx+00000004h], ecx
  loc_004A0B73: mov eax, var_7C
  loc_004A0B76: mov [edx+00000008h], eax
  loc_004A0B79: mov ecx, var_78
  loc_004A0B7C: mov [edx+0000000Ch], ecx
  loc_004A0B7F: mov edx, var_C0
  loc_004A0B85: mov eax, [edx]
  loc_004A0B87: mov ecx, var_C0
  loc_004A0B8D: push ecx
  loc_004A0B8E: call [eax+00000030h]
  loc_004A0B91: fnclex
  loc_004A0B93: mov var_C4, eax
  loc_004A0B99: cmp var_C4, 00000000h
  loc_004A0BA0: jge 004A0BC5h
  loc_004A0BA2: push 00000030h
  loc_004A0BA4: push 0041C520h
  loc_004A0BA9: mov edx, var_C0
  loc_004A0BAF: push edx
  loc_004A0BB0: mov eax, var_C4
  loc_004A0BB6: push eax
  loc_004A0BB7: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A0BBD: mov var_1E0, eax
  loc_004A0BC3: jmp 004A0BCFh
  loc_004A0BC5: mov var_1E0, 00000000h
  loc_004A0BCF: mov ecx, var_30
  loc_004A0BD2: mov var_C8, ecx
  loc_004A0BD8: lea edx, var_44
  loc_004A0BDB: push edx
  loc_004A0BDC: mov eax, var_C8
  loc_004A0BE2: mov ecx, [eax]
  loc_004A0BE4: mov edx, var_C8
  loc_004A0BEA: push edx
  loc_004A0BEB: call [ecx+00000028h]
  loc_004A0BEE: fnclex
  loc_004A0BF0: mov var_CC, eax
  loc_004A0BF6: cmp var_CC, 00000000h
  loc_004A0BFD: jge 004A0C22h
  loc_004A0BFF: push 00000028h
  loc_004A0C01: push 0041C530h
  loc_004A0C06: mov eax, var_C8
  loc_004A0C0C: push eax
  loc_004A0C0D: mov ecx, var_CC
  loc_004A0C13: push ecx
  loc_004A0C14: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A0C1A: mov var_1E4, eax
  loc_004A0C20: jmp 004A0C2Ch
  loc_004A0C22: mov var_1E4, 00000000h
  loc_004A0C2C: lea edx, var_44
  loc_004A0C2F: push edx
  loc_004A0C30: call [0040127Ch] ; __vbaI2Var
  loc_004A0C36: mov ecx, arg_18
  loc_004A0C39: mov [ecx], ax
  loc_004A0C3C: lea edx, var_30
  loc_004A0C3F: push edx
  loc_004A0C40: lea eax, var_2C
  loc_004A0C43: push eax
  loc_004A0C44: push 00000002h
  loc_004A0C46: call [00401058h] ; __vbaFreeObjList
  loc_004A0C4C: add esp, 0000000Ch
  loc_004A0C4F: lea ecx, var_44
  loc_004A0C52: call [00401034h] ; __vbaFreeVar
  loc_004A0C58: mov var_4, 00000041h
  loc_004A0C5F: lea ecx, var_2C
  loc_004A0C62: push ecx
  loc_004A0C63: mov edx, [004DC138h]
  loc_004A0C69: mov eax, [edx]
  loc_004A0C6B: mov ecx, [004DC138h]
  loc_004A0C71: mov edx, [ecx]
  loc_004A0C73: mov ecx, [edx]
  loc_004A0C75: push eax
  loc_004A0C76: call [ecx+0000004Ch]
  loc_004A0C79: fnclex
  loc_004A0C7B: mov var_BC, eax
  loc_004A0C81: cmp var_BC, 00000000h
  loc_004A0C88: jge 004A0CAFh
  loc_004A0C8A: push 0000004Ch
  loc_004A0C8C: push 0041C3F0h
  loc_004A0C91: mov edx, [004DC138h]
  loc_004A0C97: mov eax, [edx]
  loc_004A0C99: push eax
  loc_004A0C9A: mov ecx, var_BC
  loc_004A0CA0: push ecx
  loc_004A0CA1: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A0CA7: mov var_1E8, eax
  loc_004A0CAD: jmp 004A0CB9h
  loc_004A0CAF: mov var_1E8, 00000000h
  loc_004A0CB9: mov edx, var_2C
  loc_004A0CBC: mov var_C0, edx
  loc_004A0CC2: mov var_7C, 0041D938h ; "Cartela"
  loc_004A0CC9: mov var_84, 00000008h
  loc_004A0CD3: lea eax, var_30
  loc_004A0CD6: push eax
  loc_004A0CD7: mov eax, 00000010h
  loc_004A0CDC: call 0040C690h ; __vbaChkstk
  loc_004A0CE1: mov ecx, esp
  loc_004A0CE3: mov edx, var_84
  loc_004A0CE9: mov [ecx], edx
  loc_004A0CEB: mov eax, var_80
  loc_004A0CEE: mov [ecx+00000004h], eax
  loc_004A0CF1: mov edx, var_7C
  loc_004A0CF4: mov [ecx+00000008h], edx
  loc_004A0CF7: mov eax, var_78
  loc_004A0CFA: mov [ecx+0000000Ch], eax
  loc_004A0CFD: mov ecx, var_C0
  loc_004A0D03: mov edx, [ecx]
  loc_004A0D05: mov eax, var_C0
  loc_004A0D0B: push eax
  loc_004A0D0C: call [edx+00000030h]
  loc_004A0D0F: fnclex
  loc_004A0D11: mov var_C4, eax
  loc_004A0D17: cmp var_C4, 00000000h
  loc_004A0D1E: jge 004A0D43h
  loc_004A0D20: push 00000030h
  loc_004A0D22: push 0041C520h
  loc_004A0D27: mov ecx, var_C0
  loc_004A0D2D: push ecx
  loc_004A0D2E: mov edx, var_C4
  loc_004A0D34: push edx
  loc_004A0D35: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A0D3B: mov var_1EC, eax
  loc_004A0D41: jmp 004A0D4Dh
  loc_004A0D43: mov var_1EC, 00000000h
  loc_004A0D4D: mov eax, var_30
  loc_004A0D50: mov var_C8, eax
  loc_004A0D56: lea ecx, var_44
  loc_004A0D59: push ecx
  loc_004A0D5A: mov edx, var_C8
  loc_004A0D60: mov eax, [edx]
  loc_004A0D62: mov ecx, var_C8
  loc_004A0D68: push ecx
  loc_004A0D69: call [eax+00000028h]
  loc_004A0D6C: fnclex
  loc_004A0D6E: mov var_CC, eax
  loc_004A0D74: cmp var_CC, 00000000h
  loc_004A0D7B: jge 004A0DA0h
  loc_004A0D7D: push 00000028h
  loc_004A0D7F: push 0041C530h
  loc_004A0D84: mov edx, var_C8
  loc_004A0D8A: push edx
  loc_004A0D8B: mov eax, var_CC
  loc_004A0D91: push eax
  loc_004A0D92: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A0D98: mov var_1F0, eax
  loc_004A0D9E: jmp 004A0DAAh
  loc_004A0DA0: mov var_1F0, 00000000h
  loc_004A0DAA: lea ecx, var_44
  loc_004A0DAD: push ecx
  loc_004A0DAE: call [00401040h] ; __vbaStrVarMove
  loc_004A0DB4: mov edx, eax
  loc_004A0DB6: mov ecx, arg_1C
  loc_004A0DB9: call [00401358h] ; __vbaStrMove
  loc_004A0DBF: lea edx, var_30
  loc_004A0DC2: push edx
  loc_004A0DC3: lea eax, var_2C
  loc_004A0DC6: push eax
  loc_004A0DC7: push 00000002h
  loc_004A0DC9: call [00401058h] ; __vbaFreeObjList
  loc_004A0DCF: add esp, 0000000Ch
  loc_004A0DD2: lea ecx, var_44
  loc_004A0DD5: call [00401034h] ; __vbaFreeVar
  loc_004A0DDB: mov var_4, 00000043h
  loc_004A0DE2: lea ecx, var_2C
  loc_004A0DE5: push ecx
  loc_004A0DE6: mov edx, [004DC138h]
  loc_004A0DEC: mov eax, [edx]
  loc_004A0DEE: mov ecx, [004DC138h]
  loc_004A0DF4: mov edx, [ecx]
  loc_004A0DF6: mov ecx, [edx]
  loc_004A0DF8: push eax
  loc_004A0DF9: call [ecx+0000004Ch]
  loc_004A0DFC: fnclex
  loc_004A0DFE: mov var_BC, eax
  loc_004A0E04: cmp var_BC, 00000000h
  loc_004A0E0B: jge 004A0E32h
  loc_004A0E0D: push 0000004Ch
  loc_004A0E0F: push 0041C3F0h
  loc_004A0E14: mov edx, [004DC138h]
  loc_004A0E1A: mov eax, [edx]
  loc_004A0E1C: push eax
  loc_004A0E1D: mov ecx, var_BC
  loc_004A0E23: push ecx
  loc_004A0E24: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A0E2A: mov var_1F4, eax
  loc_004A0E30: jmp 004A0E3Ch
  loc_004A0E32: mov var_1F4, 00000000h
  loc_004A0E3C: mov edx, var_2C
  loc_004A0E3F: mov var_C0, edx
  loc_004A0E45: mov var_7C, 0041D94Ch ; "FimRodada"
  loc_004A0E4C: mov var_84, 00000008h
  loc_004A0E56: lea eax, var_30
  loc_004A0E59: push eax
  loc_004A0E5A: mov eax, 00000010h
  loc_004A0E5F: call 0040C690h ; __vbaChkstk
  loc_004A0E64: mov ecx, esp
  loc_004A0E66: mov edx, var_84
  loc_004A0E6C: mov [ecx], edx
  loc_004A0E6E: mov eax, var_80
  loc_004A0E71: mov [ecx+00000004h], eax
  loc_004A0E74: mov edx, var_7C
  loc_004A0E77: mov [ecx+00000008h], edx
  loc_004A0E7A: mov eax, var_78
  loc_004A0E7D: mov [ecx+0000000Ch], eax
  loc_004A0E80: mov ecx, var_C0
  loc_004A0E86: mov edx, [ecx]
  loc_004A0E88: mov eax, var_C0
  loc_004A0E8E: push eax
  loc_004A0E8F: call [edx+00000030h]
  loc_004A0E92: fnclex
  loc_004A0E94: mov var_C4, eax
  loc_004A0E9A: cmp var_C4, 00000000h
  loc_004A0EA1: jge 004A0EC6h
  loc_004A0EA3: push 00000030h
  loc_004A0EA5: push 0041C520h
  loc_004A0EAA: mov ecx, var_C0
  loc_004A0EB0: push ecx
  loc_004A0EB1: mov edx, var_C4
  loc_004A0EB7: push edx
  loc_004A0EB8: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A0EBE: mov var_1F8, eax
  loc_004A0EC4: jmp 004A0ED0h
  loc_004A0EC6: mov var_1F8, 00000000h
  loc_004A0ED0: mov eax, var_30
  loc_004A0ED3: mov var_C8, eax
  loc_004A0ED9: lea ecx, var_44
  loc_004A0EDC: push ecx
  loc_004A0EDD: mov edx, var_C8
  loc_004A0EE3: mov eax, [edx]
  loc_004A0EE5: mov ecx, var_C8
  loc_004A0EEB: push ecx
  loc_004A0EEC: call [eax+00000028h]
  loc_004A0EEF: fnclex
  loc_004A0EF1: mov var_CC, eax
  loc_004A0EF7: cmp var_CC, 00000000h
  loc_004A0EFE: jge 004A0F23h
  loc_004A0F00: push 00000028h
  loc_004A0F02: push 0041C530h
  loc_004A0F07: mov edx, var_C8
  loc_004A0F0D: push edx
  loc_004A0F0E: mov eax, var_CC
  loc_004A0F14: push eax
  loc_004A0F15: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A0F1B: mov var_1FC, eax
  loc_004A0F21: jmp 004A0F2Dh
  loc_004A0F23: mov var_1FC, 00000000h
  loc_004A0F2D: lea ecx, var_44
  loc_004A0F30: push ecx
  loc_004A0F31: call [00401120h] ; __vbaBoolVar
  loc_004A0F37: mov edx, arg_20
  loc_004A0F3A: mov [edx], ax
  loc_004A0F3D: lea eax, var_30
  loc_004A0F40: push eax
  loc_004A0F41: lea ecx, var_2C
  loc_004A0F44: push ecx
  loc_004A0F45: push 00000002h
  loc_004A0F47: call [00401058h] ; __vbaFreeObjList
  loc_004A0F4D: add esp, 0000000Ch
  loc_004A0F50: lea ecx, var_44
  loc_004A0F53: call [00401034h] ; __vbaFreeVar
  loc_004A0F59: jmp 004A115Bh
  loc_004A0F5E: mov var_4, 00000046h
  loc_004A0F65: mov edx, 0041D89Ch ; "sp_SORTEIO"
  loc_004A0F6A: lea ecx, var_28
  loc_004A0F6D: call [004012B8h] ; __vbaStrCopy
  loc_004A0F73: mov edx, 00418534h ; "qryBINGO"
  loc_004A0F78: lea ecx, var_24
  loc_004A0F7B: call [004012B8h] ; __vbaStrCopy
  loc_004A0F81: lea edx, var_28
  loc_004A0F84: push edx
  loc_004A0F85: lea eax, var_24
  loc_004A0F88: push eax
  loc_004A0F89: call 004D89D0h
  loc_004A0F8E: mov var_D8, eax
  loc_004A0F94: lea ecx, var_28
  loc_004A0F97: push ecx
  loc_004A0F98: lea edx, var_24
  loc_004A0F9B: push edx
  loc_004A0F9C: push 00000002h
  loc_004A0F9E: call [004012C8h] ; __vbaFreeStrList
  loc_004A0FA4: add esp, 0000000Ch
  loc_004A0FA7: mov eax, var_D8
  loc_004A0FAD: mov var_200, eax
  loc_004A0FB3: cmp var_200, 00000003h
  loc_004A0FBA: jz 004A0FE0h
  loc_004A0FBC: cmp var_200, 00000004h
  loc_004A0FC3: jz 004A113Bh
  loc_004A0FC9: cmp var_200, 00000005h
  loc_004A0FD0: jz 004A114Ch
  loc_004A0FD6: jmp 004A115Bh
  loc_004A0FDB: jmp 004A115Bh
  loc_004A0FE0: mov var_4, 00000048h
  loc_004A0FE7: call [004012DCh] ; rtcErrObj
  loc_004A0FED: push eax
  loc_004A0FEE: lea ecx, var_30
  loc_004A0FF1: push ecx
  loc_004A0FF2: call [004010FCh] ; __vbaObjSet
  loc_004A0FF8: mov var_C4, eax
  loc_004A0FFE: mov var_6C, 80020004h
  loc_004A1005: mov var_74, 0000000Ah
  loc_004A100C: mov var_5C, 80020004h
  loc_004A1013: mov var_64, 0000000Ah
  loc_004A101A: mov var_4C, 80020004h
  loc_004A1021: mov var_54, 0000000Ah
  loc_004A1028: mov var_3C, 80020004h
  loc_004A102F: mov var_44, 0000000Ah
  loc_004A1036: call [004012DCh] ; rtcErrObj
  loc_004A103C: push eax
  loc_004A103D: lea edx, var_2C
  loc_004A1040: push edx
  loc_004A1041: call [004010FCh] ; __vbaObjSet
  loc_004A1047: mov var_BC, eax
  loc_004A104D: lea eax, var_B8
  loc_004A1053: push eax
  loc_004A1054: mov ecx, var_BC
  loc_004A105A: mov edx, [ecx]
  loc_004A105C: mov eax, var_BC
  loc_004A1062: push eax
  loc_004A1063: call [edx+0000001Ch]
  loc_004A1066: fnclex
  loc_004A1068: mov var_C0, eax
  loc_004A106E: cmp var_C0, 00000000h
  loc_004A1075: jge 004A109Ah
  loc_004A1077: push 0000001Ch
  loc_004A1079: push 004188D4h
  loc_004A107E: mov ecx, var_BC
  loc_004A1084: push ecx
  loc_004A1085: mov edx, var_C0
  loc_004A108B: push edx
  loc_004A108C: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A1092: mov var_204, eax
  loc_004A1098: jmp 004A10A4h
  loc_004A109A: mov var_204, 00000000h
  loc_004A10A4: lea eax, var_74
  loc_004A10A7: push eax
  loc_004A10A8: lea ecx, var_64
  loc_004A10AB: push ecx
  loc_004A10AC: lea edx, var_54
  loc_004A10AF: push edx
  loc_004A10B0: lea eax, var_44
  loc_004A10B3: push eax
  loc_004A10B4: mov ecx, var_B8
  loc_004A10BA: push ecx
  loc_004A10BB: mov edx, var_C4
  loc_004A10C1: mov eax, [edx]
  loc_004A10C3: mov ecx, var_C4
  loc_004A10C9: push ecx
  loc_004A10CA: call [eax+00000044h]
  loc_004A10CD: fnclex
  loc_004A10CF: mov var_C8, eax
  loc_004A10D5: cmp var_C8, 00000000h
  loc_004A10DC: jge 004A1101h
  loc_004A10DE: push 00000044h
  loc_004A10E0: push 004188D4h
  loc_004A10E5: mov edx, var_C4
  loc_004A10EB: push edx
  loc_004A10EC: mov eax, var_C8
  loc_004A10F2: push eax
  loc_004A10F3: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A10F9: mov var_208, eax
  loc_004A10FF: jmp 004A110Bh
  loc_004A1101: mov var_208, 00000000h
  loc_004A110B: lea ecx, var_30
  loc_004A110E: push ecx
  loc_004A110F: lea edx, var_2C
  loc_004A1112: push edx
  loc_004A1113: push 00000002h
  loc_004A1115: call [00401058h] ; __vbaFreeObjList
  loc_004A111B: add esp, 0000000Ch
  loc_004A111E: lea eax, var_74
  loc_004A1121: push eax
  loc_004A1122: lea ecx, var_64
  loc_004A1125: push ecx
  loc_004A1126: lea edx, var_54
  loc_004A1129: push edx
  loc_004A112A: lea eax, var_44
  loc_004A112D: push eax
  loc_004A112E: push 00000004h
  loc_004A1130: call [0040104Ch] ; __vbaFreeVarList
  loc_004A1136: add esp, 00000014h
  loc_004A1139: jmp 004A115Bh
  loc_004A113B: mov var_4, 0000004Ah
  loc_004A1142: push FFFFFFFEh
  loc_004A1144: call [0040107Ch] ; __vbaResume
  loc_004A114A: jmp 004A115Bh
  loc_004A114C: mov var_4, 0000004Ch
  loc_004A1153: push FFFFFFFFh
  loc_004A1155: call [0040107Ch] ; __vbaResume
  loc_004A115B: call [004010E0h] ; __vbaExitProc
  loc_004A1161: push 004A11C8h
  loc_004A1166: jmp 004A11AEh
  loc_004A1168: lea ecx, var_28
  loc_004A116B: push ecx
  loc_004A116C: lea edx, var_24
  loc_004A116F: push edx
  loc_004A1170: push 00000002h
  loc_004A1172: call [004012C8h] ; __vbaFreeStrList
  loc_004A1178: add esp, 0000000Ch
  loc_004A117B: lea eax, var_34
  loc_004A117E: push eax
  loc_004A117F: lea ecx, var_30
  loc_004A1182: push ecx
  loc_004A1183: lea edx, var_2C
  loc_004A1186: push edx
  loc_004A1187: push 00000003h
  loc_004A1189: call [00401058h] ; __vbaFreeObjList
  loc_004A118F: add esp, 00000010h
  loc_004A1192: lea eax, var_74
  loc_004A1195: push eax
  loc_004A1196: lea ecx, var_64
  loc_004A1199: push ecx
  loc_004A119A: lea edx, var_54
  loc_004A119D: push edx
  loc_004A119E: lea eax, var_44
  loc_004A11A1: push eax
  loc_004A11A2: push 00000004h
  loc_004A11A4: call [0040104Ch] ; __vbaFreeVarList
  loc_004A11AA: add esp, 00000014h
  loc_004A11AD: ret
  loc_004A11AE: lea ecx, var_D4
  loc_004A11B4: push ecx
  loc_004A11B5: lea edx, var_D0
  loc_004A11BB: push edx
  loc_004A11BC: push 00000002h
  loc_004A11BE: call [00401058h] ; __vbaFreeObjList
  loc_004A11C4: add esp, 0000000Ch
  loc_004A11C7: ret
  loc_004A11C8: mov ecx, var_20
  loc_004A11CB: mov fs:[00000000h], ecx
  loc_004A11D2: pop edi
  loc_004A11D3: pop esi
  loc_004A11D4: pop ebx
  loc_004A11D5: mov esp, ebp
  loc_004A11D7: pop ebp
  loc_004A11D8: retn 001Ch
End Function

Private Sub Proc_11_1_4A11E0() '4A11E0
  loc_004A11E0: push ebp
  loc_004A11E1: mov ebp, esp
  loc_004A11E3: sub esp, 00000018h
  loc_004A11E6: push 0040C696h ; __vbaExceptHandler
  loc_004A11EB: mov eax, fs:[00000000h]
  loc_004A11F1: push eax
  loc_004A11F2: mov fs:[00000000h], esp
  loc_004A11F9: mov eax, 00000124h
  loc_004A11FE: call 0040C690h ; __vbaChkstk
  loc_004A1203: push ebx
  loc_004A1204: push esi
  loc_004A1205: push edi
  loc_004A1206: mov var_18, esp
  loc_004A1209: mov var_14, 00405748h
  loc_004A1210: mov var_10, 00000000h
  loc_004A1217: mov var_C, 00000000h
  loc_004A121E: mov var_4, 00000001h
  loc_004A1225: mov var_4, 00000002h
  loc_004A122C: push 00000001h
  loc_004A122E: call [004010F8h] ; __vbaOnError
  loc_004A1234: mov var_4, 00000005h
  loc_004A123B: push 00000000h
  loc_004A123D: mov eax, [004DC138h]
  loc_004A1242: mov ecx, [eax+00000008h]
  loc_004A1245: push ecx
  loc_004A1246: call [00401200h] ; __vbaObjIs
  loc_004A124C: movsx edx, ax
  loc_004A124F: test edx, edx
  loc_004A1251: jz 004A1739h
  loc_004A1257: mov var_4, 00000007h
  loc_004A125E: push 0041C3E0h
  loc_004A1263: call [004011ECh] ; __vbaNew
  loc_004A1269: push eax
  loc_004A126A: lea eax, var_2C
  loc_004A126D: push eax
  loc_004A126E: call [004010FCh] ; __vbaObjSet
  loc_004A1274: push eax
  loc_004A1275: mov ecx, [004DC138h]
  loc_004A127B: add ecx, 00000008h
  loc_004A127E: push ecx
  loc_004A127F: call [00401108h] ; __vbaObjSetAddref
  loc_004A1285: lea ecx, var_2C
  loc_004A1288: call [004013ACh] ; __vbaFreeObj
  loc_004A128E: mov var_4, 00000009h
  loc_004A1295: mov edx, [004DC138h]
  loc_004A129B: mov eax, [edx+00000008h]
  loc_004A129E: push eax
  loc_004A129F: lea ecx, var_D0
  loc_004A12A5: push ecx
  loc_004A12A6: call [00401108h] ; __vbaObjSetAddref
  loc_004A12AC: mov var_4, 0000000Bh
  loc_004A12B3: cmp [004DC0A8h], 00000000h
  loc_004A12BA: jnz 004A12D8h
  loc_004A12BC: push 004DC0A8h
  loc_004A12C1: push 00419654h
  loc_004A12C6: call [0040129Ch] ; __vbaNew2
  loc_004A12CC: mov var_F8, 004DC0A8h
  loc_004A12D6: jmp 004A12E2h
  loc_004A12D8: mov var_F8, 004DC0A8h
  loc_004A12E2: mov edx, var_F8
  loc_004A12E8: mov eax, [edx]
  loc_004A12EA: mov var_7C, eax
  loc_004A12ED: mov var_84, 00000009h
  loc_004A12F7: mov eax, 00000010h
  loc_004A12FC: call 0040C690h ; __vbaChkstk
  loc_004A1301: mov ecx, esp
  loc_004A1303: mov edx, var_84
  loc_004A1309: mov [ecx], edx
  loc_004A130B: mov eax, var_80
  loc_004A130E: mov [ecx+00000004h], eax
  loc_004A1311: mov edx, var_7C
  loc_004A1314: mov [ecx+00000008h], edx
  loc_004A1317: mov eax, var_78
  loc_004A131A: mov [ecx+0000000Ch], eax
  loc_004A131D: mov ecx, var_D0
  loc_004A1323: mov edx, [ecx]
  loc_004A1325: mov eax, var_D0
  loc_004A132B: push eax
  loc_004A132C: call [edx+00000028h]
  loc_004A132F: fnclex
  loc_004A1331: mov var_BC, eax
  loc_004A1337: cmp var_BC, 00000000h
  loc_004A133E: jge 004A1363h
  loc_004A1340: push 00000028h
  loc_004A1342: push 0041C3F0h
  loc_004A1347: mov ecx, var_D0
  loc_004A134D: push ecx
  loc_004A134E: mov edx, var_BC
  loc_004A1354: push edx
  loc_004A1355: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A135B: mov var_FC, eax
  loc_004A1361: jmp 004A136Dh
  loc_004A1363: mov var_FC, 00000000h
  loc_004A136D: mov var_4, 0000000Dh
  loc_004A1374: push 00000004h
  loc_004A1376: mov eax, var_D0
  loc_004A137C: mov ecx, [eax]
  loc_004A137E: mov edx, var_D0
  loc_004A1384: push edx
  loc_004A1385: call [ecx+00000050h]
  loc_004A1388: fnclex
  loc_004A138A: mov var_BC, eax
  loc_004A1390: cmp var_BC, 00000000h
  loc_004A1397: jge 004A13BCh
  loc_004A1399: push 00000050h
  loc_004A139B: push 0041C3F0h
  loc_004A13A0: mov eax, var_D0
  loc_004A13A6: push eax
  loc_004A13A7: mov ecx, var_BC
  loc_004A13AD: push ecx
  loc_004A13AE: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A13B4: mov var_100, eax
  loc_004A13BA: jmp 004A13C6h
  loc_004A13BC: mov var_100, 00000000h
  loc_004A13C6: mov var_4, 0000000Fh
  loc_004A13CD: push 0041D988h ; "sp_NovaRodada"
  loc_004A13D2: mov edx, var_D0
  loc_004A13D8: mov eax, [edx]
  loc_004A13DA: mov ecx, var_D0
  loc_004A13E0: push ecx
  loc_004A13E1: call [eax+00000030h]
  loc_004A13E4: fnclex
  loc_004A13E6: mov var_BC, eax
  loc_004A13EC: cmp var_BC, 00000000h
  loc_004A13F3: jge 004A1418h
  loc_004A13F5: push 00000030h
  loc_004A13F7: push 0041C3F0h
  loc_004A13FC: mov edx, var_D0
  loc_004A1402: push edx
  loc_004A1403: mov eax, var_BC
  loc_004A1409: push eax
  loc_004A140A: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A1410: mov var_104, eax
  loc_004A1416: jmp 004A1422h
  loc_004A1418: mov var_104, 00000000h
  loc_004A1422: mov var_4, 00000011h
  loc_004A1429: lea ecx, var_30
  loc_004A142C: push ecx
  loc_004A142D: mov edx, var_D0
  loc_004A1433: mov eax, [edx]
  loc_004A1435: mov ecx, var_D0
  loc_004A143B: push ecx
  loc_004A143C: call [eax+0000004Ch]
  loc_004A143F: fnclex
  loc_004A1441: mov var_C0, eax
  loc_004A1447: cmp var_C0, 00000000h
  loc_004A144E: jge 004A1473h
  loc_004A1450: push 0000004Ch
  loc_004A1452: push 0041C3F0h
  loc_004A1457: mov edx, var_D0
  loc_004A145D: push edx
  loc_004A145E: mov eax, var_C0
  loc_004A1464: push eax
  loc_004A1465: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A146B: mov var_108, eax
  loc_004A1471: jmp 004A147Dh
  loc_004A1473: mov var_108, 00000000h
  loc_004A147D: mov ecx, var_30
  loc_004A1480: mov var_C4, ecx
  loc_004A1486: mov var_7C, 80020004h
  loc_004A148D: mov var_84, 0000000Ah
  loc_004A1497: lea edx, var_2C
  loc_004A149A: push edx
  loc_004A149B: mov eax, 00000010h
  loc_004A14A0: call 0040C690h ; __vbaChkstk
  loc_004A14A5: mov eax, esp
  loc_004A14A7: mov ecx, var_84
  loc_004A14AD: mov [eax], ecx
  loc_004A14AF: mov edx, var_80
  loc_004A14B2: mov [eax+00000004h], edx
  loc_004A14B5: mov ecx, var_7C
  loc_004A14B8: mov [eax+00000008h], ecx
  loc_004A14BB: mov edx, var_78
  loc_004A14BE: mov [eax+0000000Ch], edx
  loc_004A14C1: push 00000000h
  loc_004A14C3: push 00000001h
  loc_004A14C5: push 00000003h
  loc_004A14C7: push 0041C678h ; "Cd_Rodada"
  loc_004A14CC: mov eax, var_D0
  loc_004A14D2: mov ecx, [eax]
  loc_004A14D4: mov edx, var_D0
  loc_004A14DA: push edx
  loc_004A14DB: call [ecx+00000048h]
  loc_004A14DE: fnclex
  loc_004A14E0: mov var_BC, eax
  loc_004A14E6: cmp var_BC, 00000000h
  loc_004A14ED: jge 004A1512h
  loc_004A14EF: push 00000048h
  loc_004A14F1: push 0041C3F0h
  loc_004A14F6: mov eax, var_D0
  loc_004A14FC: push eax
  loc_004A14FD: mov ecx, var_BC
  loc_004A1503: push ecx
  loc_004A1504: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A150A: mov var_10C, eax
  loc_004A1510: jmp 004A151Ch
  loc_004A1512: mov var_10C, 00000000h
  loc_004A151C: mov edx, var_2C
  loc_004A151F: mov var_F0, edx
  loc_004A1525: mov var_2C, 00000000h
  loc_004A152C: mov eax, var_F0
  loc_004A1532: push eax
  loc_004A1533: lea ecx, var_34
  loc_004A1536: push ecx
  loc_004A1537: call [004010FCh] ; __vbaObjSet
  loc_004A153D: push eax
  loc_004A153E: mov edx, var_C4
  loc_004A1544: mov eax, [edx]
  loc_004A1546: mov ecx, var_C4
  loc_004A154C: push ecx
  loc_004A154D: call [eax+00000028h]
  loc_004A1550: fnclex
  loc_004A1552: mov var_C8, eax
  loc_004A1558: cmp var_C8, 00000000h
  loc_004A155F: jge 004A1584h
  loc_004A1561: push 00000028h
  loc_004A1563: push 0041C510h
  loc_004A1568: mov edx, var_C4
  loc_004A156E: push edx
  loc_004A156F: mov eax, var_C8
  loc_004A1575: push eax
  loc_004A1576: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A157C: mov var_110, eax
  loc_004A1582: jmp 004A158Eh
  loc_004A1584: mov var_110, 00000000h
  loc_004A158E: lea ecx, var_30
  loc_004A1591: push ecx
  loc_004A1592: lea edx, var_34
  loc_004A1595: push edx
  loc_004A1596: push 00000002h
  loc_004A1598: call [00401058h] ; __vbaFreeObjList
  loc_004A159E: add esp, 0000000Ch
  loc_004A15A1: mov var_4, 00000013h
  loc_004A15A8: lea eax, var_30
  loc_004A15AB: push eax
  loc_004A15AC: mov ecx, var_D0
  loc_004A15B2: mov edx, [ecx]
  loc_004A15B4: mov eax, var_D0
  loc_004A15BA: push eax
  loc_004A15BB: call [edx+0000004Ch]
  loc_004A15BE: fnclex
  loc_004A15C0: mov var_C0, eax
  loc_004A15C6: cmp var_C0, 00000000h
  loc_004A15CD: jge 004A15F2h
  loc_004A15CF: push 0000004Ch
  loc_004A15D1: push 0041C3F0h
  loc_004A15D6: mov ecx, var_D0
  loc_004A15DC: push ecx
  loc_004A15DD: mov edx, var_C0
  loc_004A15E3: push edx
  loc_004A15E4: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A15EA: mov var_114, eax
  loc_004A15F0: jmp 004A15FCh
  loc_004A15F2: mov var_114, 00000000h
  loc_004A15FC: mov eax, var_30
  loc_004A15FF: mov var_C4, eax
  loc_004A1605: mov var_7C, 80020004h
  loc_004A160C: mov var_84, 0000000Ah
  loc_004A1616: lea ecx, var_2C
  loc_004A1619: push ecx
  loc_004A161A: mov eax, 00000010h
  loc_004A161F: call 0040C690h ; __vbaChkstk
  loc_004A1624: mov edx, esp
  loc_004A1626: mov eax, var_84
  loc_004A162C: mov [edx], eax
  loc_004A162E: mov ecx, var_80
  loc_004A1631: mov [edx+00000004h], ecx
  loc_004A1634: mov eax, var_7C
  loc_004A1637: mov [edx+00000008h], eax
  loc_004A163A: mov ecx, var_78
  loc_004A163D: mov [edx+0000000Ch], ecx
  loc_004A1640: push 00000000h
  loc_004A1642: push 00000001h
  loc_004A1644: push 00000087h
  loc_004A1649: push 0041D9A8h ; "Dt_IniSorteio"
  loc_004A164E: mov edx, var_D0
  loc_004A1654: mov eax, [edx]
  loc_004A1656: mov ecx, var_D0
  loc_004A165C: push ecx
  loc_004A165D: call [eax+00000048h]
  loc_004A1660: fnclex
  loc_004A1662: mov var_BC, eax
  loc_004A1668: cmp var_BC, 00000000h
  loc_004A166F: jge 004A1694h
  loc_004A1671: push 00000048h
  loc_004A1673: push 0041C3F0h
  loc_004A1678: mov edx, var_D0
  loc_004A167E: push edx
  loc_004A167F: mov eax, var_BC
  loc_004A1685: push eax
  loc_004A1686: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A168C: mov var_118, eax
  loc_004A1692: jmp 004A169Eh
  loc_004A1694: mov var_118, 00000000h
  loc_004A169E: mov ecx, var_2C
  loc_004A16A1: mov var_F4, ecx
  loc_004A16A7: mov var_2C, 00000000h
  loc_004A16AE: mov edx, var_F4
  loc_004A16B4: push edx
  loc_004A16B5: lea eax, var_34
  loc_004A16B8: push eax
  loc_004A16B9: call [004010FCh] ; __vbaObjSet
  loc_004A16BF: push eax
  loc_004A16C0: mov ecx, var_C4
  loc_004A16C6: mov edx, [ecx]
  loc_004A16C8: mov eax, var_C4
  loc_004A16CE: push eax
  loc_004A16CF: call [edx+00000028h]
  loc_004A16D2: fnclex
  loc_004A16D4: mov var_C8, eax
  loc_004A16DA: cmp var_C8, 00000000h
  loc_004A16E1: jge 004A1706h
  loc_004A16E3: push 00000028h
  loc_004A16E5: push 0041C510h
  loc_004A16EA: mov ecx, var_C4
  loc_004A16F0: push ecx
  loc_004A16F1: mov edx, var_C8
  loc_004A16F7: push edx
  loc_004A16F8: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A16FE: mov var_11C, eax
  loc_004A1704: jmp 004A1710h
  loc_004A1706: mov var_11C, 00000000h
  loc_004A1710: lea eax, var_30
  loc_004A1713: push eax
  loc_004A1714: lea ecx, var_34
  loc_004A1717: push ecx
  loc_004A1718: push 00000002h
  loc_004A171A: call [00401058h] ; __vbaFreeObjList
  loc_004A1720: add esp, 0000000Ch
  loc_004A1723: mov var_4, 00000015h
  loc_004A172A: push 00000000h
  loc_004A172C: lea edx, var_D0
  loc_004A1732: push edx
  loc_004A1733: call [00401108h] ; __vbaObjSetAddref
  loc_004A1739: mov var_4, 00000019h
  loc_004A1740: mov eax, [004DC138h]
  loc_004A1745: mov ecx, [eax+00000008h]
  loc_004A1748: push ecx
  loc_004A1749: lea edx, var_D4
  loc_004A174F: push edx
  loc_004A1750: call [00401108h] ; __vbaObjSetAddref
  loc_004A1756: mov var_4, 0000001Bh
  loc_004A175D: lea eax, var_2C
  loc_004A1760: push eax
  loc_004A1761: mov ecx, var_D4
  loc_004A1767: mov edx, [ecx]
  loc_004A1769: mov eax, var_D4
  loc_004A176F: push eax
  loc_004A1770: call [edx+0000004Ch]
  loc_004A1773: fnclex
  loc_004A1775: mov var_BC, eax
  loc_004A177B: cmp var_BC, 00000000h
  loc_004A1782: jge 004A17A7h
  loc_004A1784: push 0000004Ch
  loc_004A1786: push 0041C3F0h
  loc_004A178B: mov ecx, var_D4
  loc_004A1791: push ecx
  loc_004A1792: mov edx, var_BC
  loc_004A1798: push edx
  loc_004A1799: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A179F: mov var_120, eax
  loc_004A17A5: jmp 004A17B1h
  loc_004A17A7: mov var_120, 00000000h
  loc_004A17B1: mov eax, var_2C
  loc_004A17B4: mov var_C0, eax
  loc_004A17BA: mov var_7C, 0041C678h ; "Cd_Rodada"
  loc_004A17C1: mov var_84, 00000008h
  loc_004A17CB: lea ecx, var_30
  loc_004A17CE: push ecx
  loc_004A17CF: mov eax, 00000010h
  loc_004A17D4: call 0040C690h ; __vbaChkstk
  loc_004A17D9: mov edx, esp
  loc_004A17DB: mov eax, var_84
  loc_004A17E1: mov [edx], eax
  loc_004A17E3: mov ecx, var_80
  loc_004A17E6: mov [edx+00000004h], ecx
  loc_004A17E9: mov eax, var_7C
  loc_004A17EC: mov [edx+00000008h], eax
  loc_004A17EF: mov ecx, var_78
  loc_004A17F2: mov [edx+0000000Ch], ecx
  loc_004A17F5: mov edx, var_C0
  loc_004A17FB: mov eax, [edx]
  loc_004A17FD: mov ecx, var_C0
  loc_004A1803: push ecx
  loc_004A1804: call [eax+00000030h]
  loc_004A1807: fnclex
  loc_004A1809: mov var_C4, eax
  loc_004A180F: cmp var_C4, 00000000h
  loc_004A1816: jge 004A183Bh
  loc_004A1818: push 00000030h
  loc_004A181A: push 0041C520h
  loc_004A181F: mov edx, var_C0
  loc_004A1825: push edx
  loc_004A1826: mov eax, var_C4
  loc_004A182C: push eax
  loc_004A182D: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A1833: mov var_124, eax
  loc_004A1839: jmp 004A1845h
  loc_004A183B: mov var_124, 00000000h
  loc_004A1845: mov ecx, var_30
  loc_004A1848: mov var_C8, ecx
  loc_004A184E: mov edx, arg_8
  loc_004A1851: mov ax, [edx]
  loc_004A1854: mov var_8C, ax
  loc_004A185B: mov var_94, 00000002h
  loc_004A1865: mov eax, 00000010h
  loc_004A186A: call 0040C690h ; __vbaChkstk
  loc_004A186F: mov ecx, esp
  loc_004A1871: mov edx, var_94
  loc_004A1877: mov [ecx], edx
  loc_004A1879: mov eax, var_90
  loc_004A187F: mov [ecx+00000004h], eax
  loc_004A1882: mov edx, var_8C
  loc_004A1888: mov [ecx+00000008h], edx
  loc_004A188B: mov eax, var_88
  loc_004A1891: mov [ecx+0000000Ch], eax
  loc_004A1894: mov ecx, var_C8
  loc_004A189A: mov edx, [ecx]
  loc_004A189C: mov eax, var_C8
  loc_004A18A2: push eax
  loc_004A18A3: call [edx+0000002Ch]
  loc_004A18A6: fnclex
  loc_004A18A8: mov var_CC, eax
  loc_004A18AE: cmp var_CC, 00000000h
  loc_004A18B5: jge 004A18DAh
  loc_004A18B7: push 0000002Ch
  loc_004A18B9: push 0041C530h
  loc_004A18BE: mov ecx, var_C8
  loc_004A18C4: push ecx
  loc_004A18C5: mov edx, var_CC
  loc_004A18CB: push edx
  loc_004A18CC: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A18D2: mov var_128, eax
  loc_004A18D8: jmp 004A18E4h
  loc_004A18DA: mov var_128, 00000000h
  loc_004A18E4: lea eax, var_30
  loc_004A18E7: push eax
  loc_004A18E8: lea ecx, var_2C
  loc_004A18EB: push ecx
  loc_004A18EC: push 00000002h
  loc_004A18EE: call [00401058h] ; __vbaFreeObjList
  loc_004A18F4: add esp, 0000000Ch
  loc_004A18F7: mov var_4, 0000001Dh
  loc_004A18FE: lea edx, var_2C
  loc_004A1901: push edx
  loc_004A1902: mov eax, var_D4
  loc_004A1908: mov ecx, [eax]
  loc_004A190A: mov edx, var_D4
  loc_004A1910: push edx
  loc_004A1911: call [ecx+0000004Ch]
  loc_004A1914: fnclex
  loc_004A1916: mov var_BC, eax
  loc_004A191C: cmp var_BC, 00000000h
  loc_004A1923: jge 004A1948h
  loc_004A1925: push 0000004Ch
  loc_004A1927: push 0041C3F0h
  loc_004A192C: mov eax, var_D4
  loc_004A1932: push eax
  loc_004A1933: mov ecx, var_BC
  loc_004A1939: push ecx
  loc_004A193A: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A1940: mov var_12C, eax
  loc_004A1946: jmp 004A1952h
  loc_004A1948: mov var_12C, 00000000h
  loc_004A1952: mov edx, var_2C
  loc_004A1955: mov var_C0, edx
  loc_004A195B: mov var_7C, 0041D9A8h ; "Dt_IniSorteio"
  loc_004A1962: mov var_84, 00000008h
  loc_004A196C: lea eax, var_30
  loc_004A196F: push eax
  loc_004A1970: mov eax, 00000010h
  loc_004A1975: call 0040C690h ; __vbaChkstk
  loc_004A197A: mov ecx, esp
  loc_004A197C: mov edx, var_84
  loc_004A1982: mov [ecx], edx
  loc_004A1984: mov eax, var_80
  loc_004A1987: mov [ecx+00000004h], eax
  loc_004A198A: mov edx, var_7C
  loc_004A198D: mov [ecx+00000008h], edx
  loc_004A1990: mov eax, var_78
  loc_004A1993: mov [ecx+0000000Ch], eax
  loc_004A1996: mov ecx, var_C0
  loc_004A199C: mov edx, [ecx]
  loc_004A199E: mov eax, var_C0
  loc_004A19A4: push eax
  loc_004A19A5: call [edx+00000030h]
  loc_004A19A8: fnclex
  loc_004A19AA: mov var_C4, eax
  loc_004A19B0: cmp var_C4, 00000000h
  loc_004A19B7: jge 004A19DCh
  loc_004A19B9: push 00000030h
  loc_004A19BB: push 0041C520h
  loc_004A19C0: mov ecx, var_C0
  loc_004A19C6: push ecx
  loc_004A19C7: mov edx, var_C4
  loc_004A19CD: push edx
  loc_004A19CE: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A19D4: mov var_130, eax
  loc_004A19DA: jmp 004A19E6h
  loc_004A19DC: mov var_130, 00000000h
  loc_004A19E6: mov eax, var_30
  loc_004A19E9: mov var_C8, eax
  loc_004A19EF: mov ecx, arg_C
  loc_004A19F2: mov edx, [ecx]
  loc_004A19F4: mov var_8C, edx
  loc_004A19FA: mov eax, [ecx+00000004h]
  loc_004A19FD: mov var_88, eax
  loc_004A1A03: mov var_94, 00000007h
  loc_004A1A0D: mov eax, 00000010h
  loc_004A1A12: call 0040C690h ; __vbaChkstk
  loc_004A1A17: mov ecx, esp
  loc_004A1A19: mov edx, var_94
  loc_004A1A1F: mov [ecx], edx
  loc_004A1A21: mov eax, var_90
  loc_004A1A27: mov [ecx+00000004h], eax
  loc_004A1A2A: mov edx, var_8C
  loc_004A1A30: mov [ecx+00000008h], edx
  loc_004A1A33: mov eax, var_88
  loc_004A1A39: mov [ecx+0000000Ch], eax
  loc_004A1A3C: mov ecx, var_C8
  loc_004A1A42: mov edx, [ecx]
  loc_004A1A44: mov eax, var_C8
  loc_004A1A4A: push eax
  loc_004A1A4B: call [edx+0000002Ch]
  loc_004A1A4E: fnclex
  loc_004A1A50: mov var_CC, eax
  loc_004A1A56: cmp var_CC, 00000000h
  loc_004A1A5D: jge 004A1A82h
  loc_004A1A5F: push 0000002Ch
  loc_004A1A61: push 0041C530h
  loc_004A1A66: mov ecx, var_C8
  loc_004A1A6C: push ecx
  loc_004A1A6D: mov edx, var_CC
  loc_004A1A73: push edx
  loc_004A1A74: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A1A7A: mov var_134, eax
  loc_004A1A80: jmp 004A1A8Ch
  loc_004A1A82: mov var_134, 00000000h
  loc_004A1A8C: lea eax, var_30
  loc_004A1A8F: push eax
  loc_004A1A90: lea ecx, var_2C
  loc_004A1A93: push ecx
  loc_004A1A94: push 00000002h
  loc_004A1A96: call [00401058h] ; __vbaFreeObjList
  loc_004A1A9C: add esp, 0000000Ch
  loc_004A1A9F: mov var_4, 0000001Fh
  loc_004A1AA6: mov var_4C, 80020004h
  loc_004A1AAD: mov var_54, 0000000Ah
  loc_004A1AB4: mov var_3C, 80020004h
  loc_004A1ABB: mov var_44, 0000000Ah
  loc_004A1AC2: lea ecx, var_44
  loc_004A1AC5: call [00401310h] ; __vbaFreeVarg
  loc_004A1ACB: lea edx, var_2C
  loc_004A1ACE: push edx
  loc_004A1ACF: push FFFFFFFFh
  loc_004A1AD1: lea eax, var_54
  loc_004A1AD4: push eax
  loc_004A1AD5: lea ecx, var_44
  loc_004A1AD8: push ecx
  loc_004A1AD9: mov edx, var_D4
  loc_004A1ADF: mov eax, [edx]
  loc_004A1AE1: mov ecx, var_D4
  loc_004A1AE7: push ecx
  loc_004A1AE8: call [eax+00000044h]
  loc_004A1AEB: fnclex
  loc_004A1AED: mov var_BC, eax
  loc_004A1AF3: cmp var_BC, 00000000h
  loc_004A1AFA: jge 004A1B1Fh
  loc_004A1AFC: push 00000044h
  loc_004A1AFE: push 0041C3F0h
  loc_004A1B03: mov edx, var_D4
  loc_004A1B09: push edx
  loc_004A1B0A: mov eax, var_BC
  loc_004A1B10: push eax
  loc_004A1B11: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A1B17: mov var_138, eax
  loc_004A1B1D: jmp 004A1B29h
  loc_004A1B1F: mov var_138, 00000000h
  loc_004A1B29: lea ecx, var_2C
  loc_004A1B2C: call [004013ACh] ; __vbaFreeObj
  loc_004A1B32: lea ecx, var_54
  loc_004A1B35: push ecx
  loc_004A1B36: lea edx, var_44
  loc_004A1B39: push edx
  loc_004A1B3A: push 00000002h
  loc_004A1B3C: call [0040104Ch] ; __vbaFreeVarList
  loc_004A1B42: add esp, 0000000Ch
  loc_004A1B45: mov var_4, 00000021h
  loc_004A1B4C: push 00000000h
  loc_004A1B4E: lea eax, var_D4
  loc_004A1B54: push eax
  loc_004A1B55: call [00401108h] ; __vbaObjSetAddref
  loc_004A1B5B: jmp 004A1D5Dh
  loc_004A1B60: mov var_4, 00000024h
  loc_004A1B67: mov edx, 0041D988h ; "sp_NovaRodada"
  loc_004A1B6C: lea ecx, var_28
  loc_004A1B6F: call [004012B8h] ; __vbaStrCopy
  loc_004A1B75: mov edx, 00418534h ; "qryBINGO"
  loc_004A1B7A: lea ecx, var_24
  loc_004A1B7D: call [004012B8h] ; __vbaStrCopy
  loc_004A1B83: lea ecx, var_28
  loc_004A1B86: push ecx
  loc_004A1B87: lea edx, var_24
  loc_004A1B8A: push edx
  loc_004A1B8B: call 004D89D0h
  loc_004A1B90: mov var_D8, eax
  loc_004A1B96: lea eax, var_28
  loc_004A1B99: push eax
  loc_004A1B9A: lea ecx, var_24
  loc_004A1B9D: push ecx
  loc_004A1B9E: push 00000002h
  loc_004A1BA0: call [004012C8h] ; __vbaFreeStrList
  loc_004A1BA6: add esp, 0000000Ch
  loc_004A1BA9: mov edx, var_D8
  loc_004A1BAF: mov var_13C, edx
  loc_004A1BB5: cmp var_13C, 00000003h
  loc_004A1BBC: jz 004A1BE2h
  loc_004A1BBE: cmp var_13C, 00000004h
  loc_004A1BC5: jz 004A1D3Dh
  loc_004A1BCB: cmp var_13C, 00000005h
  loc_004A1BD2: jz 004A1D4Eh
  loc_004A1BD8: jmp 004A1D5Dh
  loc_004A1BDD: jmp 004A1D5Dh
  loc_004A1BE2: mov var_4, 00000026h
  loc_004A1BE9: call [004012DCh] ; rtcErrObj
  loc_004A1BEF: push eax
  loc_004A1BF0: lea eax, var_30
  loc_004A1BF3: push eax
  loc_004A1BF4: call [004010FCh] ; __vbaObjSet
  loc_004A1BFA: mov var_C4, eax
  loc_004A1C00: mov var_6C, 80020004h
  loc_004A1C07: mov var_74, 0000000Ah
  loc_004A1C0E: mov var_5C, 80020004h
  loc_004A1C15: mov var_64, 0000000Ah
  loc_004A1C1C: mov var_4C, 80020004h
  loc_004A1C23: mov var_54, 0000000Ah
  loc_004A1C2A: mov var_3C, 80020004h
  loc_004A1C31: mov var_44, 0000000Ah
  loc_004A1C38: call [004012DCh] ; rtcErrObj
  loc_004A1C3E: push eax
  loc_004A1C3F: lea ecx, var_2C
  loc_004A1C42: push ecx
  loc_004A1C43: call [004010FCh] ; __vbaObjSet
  loc_004A1C49: mov var_BC, eax
  loc_004A1C4F: lea edx, var_B8
  loc_004A1C55: push edx
  loc_004A1C56: mov eax, var_BC
  loc_004A1C5C: mov ecx, [eax]
  loc_004A1C5E: mov edx, var_BC
  loc_004A1C64: push edx
  loc_004A1C65: call [ecx+0000001Ch]
  loc_004A1C68: fnclex
  loc_004A1C6A: mov var_C0, eax
  loc_004A1C70: cmp var_C0, 00000000h
  loc_004A1C77: jge 004A1C9Ch
  loc_004A1C79: push 0000001Ch
  loc_004A1C7B: push 004188D4h
  loc_004A1C80: mov eax, var_BC
  loc_004A1C86: push eax
  loc_004A1C87: mov ecx, var_C0
  loc_004A1C8D: push ecx
  loc_004A1C8E: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A1C94: mov var_140, eax
  loc_004A1C9A: jmp 004A1CA6h
  loc_004A1C9C: mov var_140, 00000000h
  loc_004A1CA6: lea edx, var_74
  loc_004A1CA9: push edx
  loc_004A1CAA: lea eax, var_64
  loc_004A1CAD: push eax
  loc_004A1CAE: lea ecx, var_54
  loc_004A1CB1: push ecx
  loc_004A1CB2: lea edx, var_44
  loc_004A1CB5: push edx
  loc_004A1CB6: mov eax, var_B8
  loc_004A1CBC: push eax
  loc_004A1CBD: mov ecx, var_C4
  loc_004A1CC3: mov edx, [ecx]
  loc_004A1CC5: mov eax, var_C4
  loc_004A1CCB: push eax
  loc_004A1CCC: call [edx+00000044h]
  loc_004A1CCF: fnclex
  loc_004A1CD1: mov var_C8, eax
  loc_004A1CD7: cmp var_C8, 00000000h
  loc_004A1CDE: jge 004A1D03h
  loc_004A1CE0: push 00000044h
  loc_004A1CE2: push 004188D4h
  loc_004A1CE7: mov ecx, var_C4
  loc_004A1CED: push ecx
  loc_004A1CEE: mov edx, var_C8
  loc_004A1CF4: push edx
  loc_004A1CF5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A1CFB: mov var_144, eax
  loc_004A1D01: jmp 004A1D0Dh
  loc_004A1D03: mov var_144, 00000000h
  loc_004A1D0D: lea eax, var_30
  loc_004A1D10: push eax
  loc_004A1D11: lea ecx, var_2C
  loc_004A1D14: push ecx
  loc_004A1D15: push 00000002h
  loc_004A1D17: call [00401058h] ; __vbaFreeObjList
  loc_004A1D1D: add esp, 0000000Ch
  loc_004A1D20: lea edx, var_74
  loc_004A1D23: push edx
  loc_004A1D24: lea eax, var_64
  loc_004A1D27: push eax
  loc_004A1D28: lea ecx, var_54
  loc_004A1D2B: push ecx
  loc_004A1D2C: lea edx, var_44
  loc_004A1D2F: push edx
  loc_004A1D30: push 00000004h
  loc_004A1D32: call [0040104Ch] ; __vbaFreeVarList
  loc_004A1D38: add esp, 00000014h
  loc_004A1D3B: jmp 004A1D5Dh
  loc_004A1D3D: mov var_4, 00000028h
  loc_004A1D44: push FFFFFFFEh
  loc_004A1D46: call [0040107Ch] ; __vbaResume
  loc_004A1D4C: jmp 004A1D5Dh
  loc_004A1D4E: mov var_4, 0000002Ah
  loc_004A1D55: push FFFFFFFFh
  loc_004A1D57: call [0040107Ch] ; __vbaResume
  loc_004A1D5D: call [004010E0h] ; __vbaExitProc
  loc_004A1D63: fwait
  loc_004A1D64: push 004A1DCBh
  loc_004A1D69: jmp 004A1DB1h
  loc_004A1D6B: lea eax, var_28
  loc_004A1D6E: push eax
  loc_004A1D6F: lea ecx, var_24
  loc_004A1D72: push ecx
  loc_004A1D73: push 00000002h
  loc_004A1D75: call [004012C8h] ; __vbaFreeStrList
  loc_004A1D7B: add esp, 0000000Ch
  loc_004A1D7E: lea edx, var_34
  loc_004A1D81: push edx
  loc_004A1D82: lea eax, var_30
  loc_004A1D85: push eax
  loc_004A1D86: lea ecx, var_2C
  loc_004A1D89: push ecx
  loc_004A1D8A: push 00000003h
  loc_004A1D8C: call [00401058h] ; __vbaFreeObjList
  loc_004A1D92: add esp, 00000010h
  loc_004A1D95: lea edx, var_74
  loc_004A1D98: push edx
  loc_004A1D99: lea eax, var_64
  loc_004A1D9C: push eax
  loc_004A1D9D: lea ecx, var_54
  loc_004A1DA0: push ecx
  loc_004A1DA1: lea edx, var_44
  loc_004A1DA4: push edx
  loc_004A1DA5: push 00000004h
  loc_004A1DA7: call [0040104Ch] ; __vbaFreeVarList
  loc_004A1DAD: add esp, 00000014h
  loc_004A1DB0: ret
  loc_004A1DB1: lea eax, var_D4
  loc_004A1DB7: push eax
  loc_004A1DB8: lea ecx, var_D0
  loc_004A1DBE: push ecx
  loc_004A1DBF: push 00000002h
  loc_004A1DC1: call [00401058h] ; __vbaFreeObjList
  loc_004A1DC7: add esp, 0000000Ch
  loc_004A1DCA: ret
  loc_004A1DCB: mov ecx, var_20
  loc_004A1DCE: mov fs:[00000000h], ecx
  loc_004A1DD5: pop edi
  loc_004A1DD6: pop esi
  loc_004A1DD7: pop ebx
  loc_004A1DD8: mov esp, ebp
  loc_004A1DDA: pop ebp
  loc_004A1DDB: retn 0008h
End Sub

Private Sub Proc_11_2_4A1DE0() '4A1DE0
  loc_004A1DE0: push ebp
  loc_004A1DE1: mov ebp, esp
  loc_004A1DE3: sub esp, 00000018h
  loc_004A1DE6: push 0040C696h ; __vbaExceptHandler
  loc_004A1DEB: mov eax, fs:[00000000h]
  loc_004A1DF1: push eax
  loc_004A1DF2: mov fs:[00000000h], esp
  loc_004A1DF9: mov eax, 00000100h
  loc_004A1DFE: call 0040C690h ; __vbaChkstk
  loc_004A1E03: push ebx
  loc_004A1E04: push esi
  loc_004A1E05: push edi
  loc_004A1E06: mov var_18, esp
  loc_004A1E09: mov var_14, 00405890h
  loc_004A1E10: mov var_10, 00000000h
  loc_004A1E17: mov var_C, 00000000h
  loc_004A1E1E: mov var_4, 00000001h
  loc_004A1E25: mov var_4, 00000002h
  loc_004A1E2C: push 00000001h
  loc_004A1E2E: call [004010F8h] ; __vbaOnError
  loc_004A1E34: mov var_4, 00000005h
  loc_004A1E3B: push 00000000h
  loc_004A1E3D: mov eax, [004DC138h]
  loc_004A1E42: mov ecx, [eax+00000024h]
  loc_004A1E45: push ecx
  loc_004A1E46: call [00401200h] ; __vbaObjIs
  loc_004A1E4C: movsx edx, ax
  loc_004A1E4F: test edx, edx
  loc_004A1E51: jz 004A2179h
  loc_004A1E57: mov var_4, 00000007h
  loc_004A1E5E: push 0041A6ECh
  loc_004A1E63: call [004011ECh] ; __vbaNew
  loc_004A1E69: push eax
  loc_004A1E6A: lea eax, var_34
  loc_004A1E6D: push eax
  loc_004A1E6E: call [004010FCh] ; __vbaObjSet
  loc_004A1E74: push eax
  loc_004A1E75: mov ecx, [004DC138h]
  loc_004A1E7B: add ecx, 00000024h
  loc_004A1E7E: push ecx
  loc_004A1E7F: call [00401108h] ; __vbaObjSetAddref
  loc_004A1E85: lea ecx, var_34
  loc_004A1E88: call [004013ACh] ; __vbaFreeObj
  loc_004A1E8E: mov var_4, 00000009h
  loc_004A1E95: mov edx, [004DC138h]
  loc_004A1E9B: mov eax, [edx+00000024h]
  loc_004A1E9E: push eax
  loc_004A1E9F: lea ecx, var_D4
  loc_004A1EA5: push ecx
  loc_004A1EA6: call [00401108h] ; __vbaObjSetAddref
  loc_004A1EAC: mov var_4, 0000000Bh
  loc_004A1EB3: cmp [004DC0A8h], 00000000h
  loc_004A1EBA: jnz 004A1ED8h
  loc_004A1EBC: push 004DC0A8h
  loc_004A1EC1: push 00419654h
  loc_004A1EC6: call [0040129Ch] ; __vbaNew2
  loc_004A1ECC: mov var_F0, 004DC0A8h
  loc_004A1ED6: jmp 004A1EE2h
  loc_004A1ED8: mov var_F0, 004DC0A8h
  loc_004A1EE2: mov edx, var_F0
  loc_004A1EE8: mov eax, [edx]
  loc_004A1EEA: mov var_80, eax
  loc_004A1EED: mov var_88, 00000009h
  loc_004A1EF7: mov eax, 00000010h
  loc_004A1EFC: call 0040C690h ; __vbaChkstk
  loc_004A1F01: mov ecx, esp
  loc_004A1F03: mov edx, var_88
  loc_004A1F09: mov [ecx], edx
  loc_004A1F0B: mov eax, var_84
  loc_004A1F11: mov [ecx+00000004h], eax
  loc_004A1F14: mov edx, var_80
  loc_004A1F17: mov [ecx+00000008h], edx
  loc_004A1F1A: mov eax, var_7C
  loc_004A1F1D: mov [ecx+0000000Ch], eax
  loc_004A1F20: mov ecx, var_D4
  loc_004A1F26: mov edx, [ecx]
  loc_004A1F28: mov eax, var_D4
  loc_004A1F2E: push eax
  loc_004A1F2F: call [edx+0000002Ch]
  loc_004A1F32: fnclex
  loc_004A1F34: mov var_C0, eax
  loc_004A1F3A: cmp var_C0, 00000000h
  loc_004A1F41: jge 004A1F66h
  loc_004A1F43: push 0000002Ch
  loc_004A1F45: push 00419CCCh
  loc_004A1F4A: mov ecx, var_D4
  loc_004A1F50: push ecx
  loc_004A1F51: mov edx, var_C0
  loc_004A1F57: push edx
  loc_004A1F58: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A1F5E: mov var_F4, eax
  loc_004A1F64: jmp 004A1F70h
  loc_004A1F66: mov var_F4, 00000000h
  loc_004A1F70: mov var_4, 0000000Dh
  loc_004A1F77: push 00000002h
  loc_004A1F79: mov eax, var_D4
  loc_004A1F7F: mov ecx, [eax]
  loc_004A1F81: mov edx, var_D4
  loc_004A1F87: push edx
  loc_004A1F88: call [ecx+000000F0h]
  loc_004A1F8E: fnclex
  loc_004A1F90: mov var_C0, eax
  loc_004A1F96: cmp var_C0, 00000000h
  loc_004A1F9D: jge 004A1FC5h
  loc_004A1F9F: push 000000F0h
  loc_004A1FA4: push 00419CCCh
  loc_004A1FA9: mov eax, var_D4
  loc_004A1FAF: push eax
  loc_004A1FB0: mov ecx, var_C0
  loc_004A1FB6: push ecx
  loc_004A1FB7: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A1FBD: mov var_F8, eax
  loc_004A1FC3: jmp 004A1FCFh
  loc_004A1FC5: mov var_F8, 00000000h
  loc_004A1FCF: mov var_4, 0000000Fh
  loc_004A1FD6: push 00000000h
  loc_004A1FD8: mov edx, var_D4
  loc_004A1FDE: mov eax, [edx]
  loc_004A1FE0: mov ecx, var_D4
  loc_004A1FE6: push ecx
  loc_004A1FE7: call [eax+0000004Ch]
  loc_004A1FEA: fnclex
  loc_004A1FEC: mov var_C0, eax
  loc_004A1FF2: cmp var_C0, 00000000h
  loc_004A1FF9: jge 004A201Eh
  loc_004A1FFB: push 0000004Ch
  loc_004A1FFD: push 00419CCCh
  loc_004A2002: mov edx, var_D4
  loc_004A2008: push edx
  loc_004A2009: mov eax, var_C0
  loc_004A200F: push eax
  loc_004A2010: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2016: mov var_FC, eax
  loc_004A201C: jmp 004A2028h
  loc_004A201E: mov var_FC, 00000000h
  loc_004A2028: mov var_4, 00000011h
  loc_004A202F: push 00000001h
  loc_004A2031: mov ecx, var_D4
  loc_004A2037: mov edx, [ecx]
  loc_004A2039: mov eax, var_D4
  loc_004A203F: push eax
  loc_004A2040: call [edx+0000005Ch]
  loc_004A2043: fnclex
  loc_004A2045: mov var_C0, eax
  loc_004A204B: cmp var_C0, 00000000h
  loc_004A2052: jge 004A2077h
  loc_004A2054: push 0000005Ch
  loc_004A2056: push 00419CCCh
  loc_004A205B: mov ecx, var_D4
  loc_004A2061: push ecx
  loc_004A2062: mov edx, var_C0
  loc_004A2068: push edx
  loc_004A2069: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A206F: mov var_100, eax
  loc_004A2075: jmp 004A2081h
  loc_004A2077: mov var_100, 00000000h
  loc_004A2081: mov var_4, 00000013h
  loc_004A2088: mov var_90, 80020004h
  loc_004A2092: mov var_98, 0000000Ah
  loc_004A209C: mov var_80, 0041DC60h ; "Select getDate() as Dt_Atual"
  loc_004A20A3: mov var_88, 00000008h
  loc_004A20AD: push FFFFFFFFh
  loc_004A20AF: push FFFFFFFFh
  loc_004A20B1: push FFFFFFFFh
  loc_004A20B3: mov eax, 00000010h
  loc_004A20B8: call 0040C690h ; __vbaChkstk
  loc_004A20BD: mov eax, esp
  loc_004A20BF: mov ecx, var_98
  loc_004A20C5: mov [eax], ecx
  loc_004A20C7: mov edx, var_94
  loc_004A20CD: mov [eax+00000004h], edx
  loc_004A20D0: mov ecx, var_90
  loc_004A20D6: mov [eax+00000008h], ecx
  loc_004A20D9: mov edx, var_8C
  loc_004A20DF: mov [eax+0000000Ch], edx
  loc_004A20E2: mov eax, 00000010h
  loc_004A20E7: call 0040C690h ; __vbaChkstk
  loc_004A20EC: mov eax, esp
  loc_004A20EE: mov ecx, var_88
  loc_004A20F4: mov [eax], ecx
  loc_004A20F6: mov edx, var_84
  loc_004A20FC: mov [eax+00000004h], edx
  loc_004A20FF: mov ecx, var_80
  loc_004A2102: mov [eax+00000008h], ecx
  loc_004A2105: mov edx, var_7C
  loc_004A2108: mov [eax+0000000Ch], edx
  loc_004A210B: mov eax, var_D4
  loc_004A2111: mov ecx, [eax]
  loc_004A2113: mov edx, var_D4
  loc_004A2119: push edx
  loc_004A211A: call [ecx+000000A0h]
  loc_004A2120: fnclex
  loc_004A2122: mov var_C0, eax
  loc_004A2128: cmp var_C0, 00000000h
  loc_004A212F: jge 004A2157h
  loc_004A2131: push 000000A0h
  loc_004A2136: push 00419CCCh
  loc_004A213B: mov eax, var_D4
  loc_004A2141: push eax
  loc_004A2142: mov ecx, var_C0
  loc_004A2148: push ecx
  loc_004A2149: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A214F: mov var_104, eax
  loc_004A2155: jmp 004A2161h
  loc_004A2157: mov var_104, 00000000h
  loc_004A2161: mov var_4, 00000015h
  loc_004A2168: push 00000000h
  loc_004A216A: lea edx, var_D4
  loc_004A2170: push edx
  loc_004A2171: call [00401108h] ; __vbaObjSetAddref
  loc_004A2177: jmp 004A21DFh
  loc_004A2179: mov var_4, 00000019h
  loc_004A2180: push FFFFFFFFh
  loc_004A2182: mov eax, [004DC138h]
  loc_004A2187: mov ecx, [eax+00000024h]
  loc_004A218A: mov edx, [004DC138h]
  loc_004A2190: mov eax, [edx+00000024h]
  loc_004A2193: mov edx, [eax]
  loc_004A2195: push ecx
  loc_004A2196: call [edx+000000A4h]
  loc_004A219C: fnclex
  loc_004A219E: mov var_C0, eax
  loc_004A21A4: cmp var_C0, 00000000h
  loc_004A21AB: jge 004A21D5h
  loc_004A21AD: push 000000A4h
  loc_004A21B2: push 00419CCCh
  loc_004A21B7: mov eax, [004DC138h]
  loc_004A21BC: mov ecx, [eax+00000024h]
  loc_004A21BF: push ecx
  loc_004A21C0: mov edx, var_C0
  loc_004A21C6: push edx
  loc_004A21C7: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A21CD: mov var_108, eax
  loc_004A21D3: jmp 004A21DFh
  loc_004A21D5: mov var_108, 00000000h
  loc_004A21DF: mov var_4, 0000001Dh
  loc_004A21E6: lea eax, var_34
  loc_004A21E9: push eax
  loc_004A21EA: mov ecx, [004DC138h]
  loc_004A21F0: mov edx, [ecx+00000024h]
  loc_004A21F3: mov eax, [004DC138h]
  loc_004A21F8: mov ecx, [eax+00000024h]
  loc_004A21FB: mov eax, [ecx]
  loc_004A21FD: push edx
  loc_004A21FE: call [eax+00000054h]
  loc_004A2201: fnclex
  loc_004A2203: mov var_C0, eax
  loc_004A2209: cmp var_C0, 00000000h
  loc_004A2210: jge 004A2238h
  loc_004A2212: push 00000054h
  loc_004A2214: push 00419CCCh
  loc_004A2219: mov ecx, [004DC138h]
  loc_004A221F: mov edx, [ecx+00000024h]
  loc_004A2222: push edx
  loc_004A2223: mov eax, var_C0
  loc_004A2229: push eax
  loc_004A222A: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2230: mov var_10C, eax
  loc_004A2236: jmp 004A2242h
  loc_004A2238: mov var_10C, 00000000h
  loc_004A2242: mov ecx, var_34
  loc_004A2245: mov var_C4, ecx
  loc_004A224B: mov var_80, 0041DCA0h ; "Dt_Atual"
  loc_004A2252: mov var_88, 00000008h
  loc_004A225C: lea edx, var_38
  loc_004A225F: push edx
  loc_004A2260: mov eax, 00000010h
  loc_004A2265: call 0040C690h ; __vbaChkstk
  loc_004A226A: mov eax, esp
  loc_004A226C: mov ecx, var_88
  loc_004A2272: mov [eax], ecx
  loc_004A2274: mov edx, var_84
  loc_004A227A: mov [eax+00000004h], edx
  loc_004A227D: mov ecx, var_80
  loc_004A2280: mov [eax+00000008h], ecx
  loc_004A2283: mov edx, var_7C
  loc_004A2286: mov [eax+0000000Ch], edx
  loc_004A2289: mov eax, var_C4
  loc_004A228F: mov ecx, [eax]
  loc_004A2291: mov edx, var_C4
  loc_004A2297: push edx
  loc_004A2298: call [ecx+00000028h]
  loc_004A229B: fnclex
  loc_004A229D: mov var_C8, eax
  loc_004A22A3: cmp var_C8, 00000000h
  loc_004A22AA: jge 004A22CFh
  loc_004A22AC: push 00000028h
  loc_004A22AE: push 00419D9Ch
  loc_004A22B3: mov eax, var_C4
  loc_004A22B9: push eax
  loc_004A22BA: mov ecx, var_C8
  loc_004A22C0: push ecx
  loc_004A22C1: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A22C7: mov var_110, eax
  loc_004A22CD: jmp 004A22D9h
  loc_004A22CF: mov var_110, 00000000h
  loc_004A22D9: mov edx, var_38
  loc_004A22DC: mov var_CC, edx
  loc_004A22E2: lea eax, var_48
  loc_004A22E5: push eax
  loc_004A22E6: mov ecx, var_CC
  loc_004A22EC: mov edx, [ecx]
  loc_004A22EE: mov eax, var_CC
  loc_004A22F4: push eax
  loc_004A22F5: call [edx+00000034h]
  loc_004A22F8: fnclex
  loc_004A22FA: mov var_D0, eax
  loc_004A2300: cmp var_D0, 00000000h
  loc_004A2307: jge 004A232Ch
  loc_004A2309: push 00000034h
  loc_004A230B: push 00419CDCh
  loc_004A2310: mov ecx, var_CC
  loc_004A2316: push ecx
  loc_004A2317: mov edx, var_D0
  loc_004A231D: push edx
  loc_004A231E: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2324: mov var_114, eax
  loc_004A232A: jmp 004A2336h
  loc_004A232C: mov var_114, 00000000h
  loc_004A2336: lea eax, var_48
  loc_004A2339: push eax
  loc_004A233A: call [00401278h] ; __vbaDateVar
  loc_004A2340: fstp real8 ptr var_28
  loc_004A2343: lea ecx, var_38
  loc_004A2346: push ecx
  loc_004A2347: lea edx, var_34
  loc_004A234A: push edx
  loc_004A234B: push 00000002h
  loc_004A234D: call [00401058h] ; __vbaFreeObjList
  loc_004A2353: add esp, 0000000Ch
  loc_004A2356: lea ecx, var_48
  loc_004A2359: call [00401034h] ; __vbaFreeVar
  loc_004A235F: jmp 004A2561h
  loc_004A2364: mov var_4, 00000020h
  loc_004A236B: mov edx, 0041DC44h ; "Dt_Servidor"
  loc_004A2370: lea ecx, var_30
  loc_004A2373: call [004012B8h] ; __vbaStrCopy
  loc_004A2379: mov edx, 00418534h ; "qryBINGO"
  loc_004A237E: lea ecx, var_2C
  loc_004A2381: call [004012B8h] ; __vbaStrCopy
  loc_004A2387: lea eax, var_30
  loc_004A238A: push eax
  loc_004A238B: lea ecx, var_2C
  loc_004A238E: push ecx
  loc_004A238F: call 004D89D0h
  loc_004A2394: mov var_D8, eax
  loc_004A239A: lea edx, var_30
  loc_004A239D: push edx
  loc_004A239E: lea eax, var_2C
  loc_004A23A1: push eax
  loc_004A23A2: push 00000002h
  loc_004A23A4: call [004012C8h] ; __vbaFreeStrList
  loc_004A23AA: add esp, 0000000Ch
  loc_004A23AD: mov ecx, var_D8
  loc_004A23B3: mov var_118, ecx
  loc_004A23B9: cmp var_118, 00000003h
  loc_004A23C0: jz 004A23E6h
  loc_004A23C2: cmp var_118, 00000004h
  loc_004A23C9: jz 004A2541h
  loc_004A23CF: cmp var_118, 00000005h
  loc_004A23D6: jz 004A2552h
  loc_004A23DC: jmp 004A2561h
  loc_004A23E1: jmp 004A2561h
  loc_004A23E6: mov var_4, 00000022h
  loc_004A23ED: call [004012DCh] ; rtcErrObj
  loc_004A23F3: push eax
  loc_004A23F4: lea edx, var_38
  loc_004A23F7: push edx
  loc_004A23F8: call [004010FCh] ; __vbaObjSet
  loc_004A23FE: mov var_C8, eax
  loc_004A2404: mov var_70, 80020004h
  loc_004A240B: mov var_78, 0000000Ah
  loc_004A2412: mov var_60, 80020004h
  loc_004A2419: mov var_68, 0000000Ah
  loc_004A2420: mov var_50, 80020004h
  loc_004A2427: mov var_58, 0000000Ah
  loc_004A242E: mov var_40, 80020004h
  loc_004A2435: mov var_48, 0000000Ah
  loc_004A243C: call [004012DCh] ; rtcErrObj
  loc_004A2442: push eax
  loc_004A2443: lea eax, var_34
  loc_004A2446: push eax
  loc_004A2447: call [004010FCh] ; __vbaObjSet
  loc_004A244D: mov var_C0, eax
  loc_004A2453: lea ecx, var_BC
  loc_004A2459: push ecx
  loc_004A245A: mov edx, var_C0
  loc_004A2460: mov eax, [edx]
  loc_004A2462: mov ecx, var_C0
  loc_004A2468: push ecx
  loc_004A2469: call [eax+0000001Ch]
  loc_004A246C: fnclex
  loc_004A246E: mov var_C4, eax
  loc_004A2474: cmp var_C4, 00000000h
  loc_004A247B: jge 004A24A0h
  loc_004A247D: push 0000001Ch
  loc_004A247F: push 004188D4h
  loc_004A2484: mov edx, var_C0
  loc_004A248A: push edx
  loc_004A248B: mov eax, var_C4
  loc_004A2491: push eax
  loc_004A2492: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2498: mov var_11C, eax
  loc_004A249E: jmp 004A24AAh
  loc_004A24A0: mov var_11C, 00000000h
  loc_004A24AA: lea ecx, var_78
  loc_004A24AD: push ecx
  loc_004A24AE: lea edx, var_68
  loc_004A24B1: push edx
  loc_004A24B2: lea eax, var_58
  loc_004A24B5: push eax
  loc_004A24B6: lea ecx, var_48
  loc_004A24B9: push ecx
  loc_004A24BA: mov edx, var_BC
  loc_004A24C0: push edx
  loc_004A24C1: mov eax, var_C8
  loc_004A24C7: mov ecx, [eax]
  loc_004A24C9: mov edx, var_C8
  loc_004A24CF: push edx
  loc_004A24D0: call [ecx+00000044h]
  loc_004A24D3: fnclex
  loc_004A24D5: mov var_CC, eax
  loc_004A24DB: cmp var_CC, 00000000h
  loc_004A24E2: jge 004A2507h
  loc_004A24E4: push 00000044h
  loc_004A24E6: push 004188D4h
  loc_004A24EB: mov eax, var_C8
  loc_004A24F1: push eax
  loc_004A24F2: mov ecx, var_CC
  loc_004A24F8: push ecx
  loc_004A24F9: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A24FF: mov var_120, eax
  loc_004A2505: jmp 004A2511h
  loc_004A2507: mov var_120, 00000000h
  loc_004A2511: lea edx, var_38
  loc_004A2514: push edx
  loc_004A2515: lea eax, var_34
  loc_004A2518: push eax
  loc_004A2519: push 00000002h
  loc_004A251B: call [00401058h] ; __vbaFreeObjList
  loc_004A2521: add esp, 0000000Ch
  loc_004A2524: lea ecx, var_78
  loc_004A2527: push ecx
  loc_004A2528: lea edx, var_68
  loc_004A252B: push edx
  loc_004A252C: lea eax, var_58
  loc_004A252F: push eax
  loc_004A2530: lea ecx, var_48
  loc_004A2533: push ecx
  loc_004A2534: push 00000004h
  loc_004A2536: call [0040104Ch] ; __vbaFreeVarList
  loc_004A253C: add esp, 00000014h
  loc_004A253F: jmp 004A2561h
  loc_004A2541: mov var_4, 00000024h
  loc_004A2548: push FFFFFFFEh
  loc_004A254A: call [0040107Ch] ; __vbaResume
  loc_004A2550: jmp 004A2561h
  loc_004A2552: mov var_4, 00000026h
  loc_004A2559: push FFFFFFFFh
  loc_004A255B: call [0040107Ch] ; __vbaResume
  loc_004A2561: call [004010E0h] ; __vbaExitProc
  loc_004A2567: fwait
  loc_004A2568: push 004A25BEh
  loc_004A256D: jmp 004A25B1h
  loc_004A256F: lea edx, var_30
  loc_004A2572: push edx
  loc_004A2573: lea eax, var_2C
  loc_004A2576: push eax
  loc_004A2577: push 00000002h
  loc_004A2579: call [004012C8h] ; __vbaFreeStrList
  loc_004A257F: add esp, 0000000Ch
  loc_004A2582: lea ecx, var_38
  loc_004A2585: push ecx
  loc_004A2586: lea edx, var_34
  loc_004A2589: push edx
  loc_004A258A: push 00000002h
  loc_004A258C: call [00401058h] ; __vbaFreeObjList
  loc_004A2592: add esp, 0000000Ch
  loc_004A2595: lea eax, var_78
  loc_004A2598: push eax
  loc_004A2599: lea ecx, var_68
  loc_004A259C: push ecx
  loc_004A259D: lea edx, var_58
  loc_004A25A0: push edx
  loc_004A25A1: lea eax, var_48
  loc_004A25A4: push eax
  loc_004A25A5: push 00000004h
  loc_004A25A7: call [0040104Ch] ; __vbaFreeVarList
  loc_004A25AD: add esp, 00000014h
  loc_004A25B0: ret
  loc_004A25B1: lea ecx, var_D4
  loc_004A25B7: call [004013ACh] ; __vbaFreeObj
  loc_004A25BD: ret
  loc_004A25BE: fld real8 ptr var_28
  loc_004A25C1: mov ecx, var_20
  loc_004A25C4: mov fs:[00000000h], ecx
  loc_004A25CB: pop edi
  loc_004A25CC: pop esi
  loc_004A25CD: pop ebx
  loc_004A25CE: mov esp, ebp
  loc_004A25D0: pop ebp
  loc_004A25D1: ret
  loc_004A25D2: int 03h
  loc_004A25D3: int 03h
  loc_004A25D4: int 03h
  loc_004A25D5: int 03h
  loc_004A25D6: int 03h
  loc_004A25D7: int 03h
  loc_004A25D8: int 03h
  loc_004A25D9: int 03h
  loc_004A25DA: int 03h
  loc_004A25DB: int 03h
  loc_004A25DC: int 03h
  loc_004A25DD: int 03h
  loc_004A25DE: int 03h
  loc_004A25DF: int 03h
  loc_004A25E0: push ebp
  loc_004A25E1: mov ebp, esp
  loc_004A25E3: sub esp, 00000018h
  loc_004A25E6: push 0040C696h ; __vbaExceptHandler
  loc_004A25EB: mov eax, fs:[00000000h]
  loc_004A25F1: push eax
  loc_004A25F2: mov fs:[00000000h], esp
  loc_004A25F9: mov eax, 00000128h
  loc_004A25FE: call 0040C690h ; __vbaChkstk
  loc_004A2603: push ebx
  loc_004A2604: push esi
  loc_004A2605: push edi
  loc_004A2606: mov var_18, esp
  loc_004A2609: mov var_14, 004059C0h ; "~"
  loc_004A2610: mov var_10, 00000000h
  loc_004A2617: mov var_C, 00000000h
  loc_004A261E: mov var_4, 00000001h
  loc_004A2625: mov var_4, 00000002h
  loc_004A262C: push 00000001h
  loc_004A262E: call [004010F8h] ; __vbaOnError
  loc_004A2634: mov var_4, 00000006h
  loc_004A263B: push 00000000h
  loc_004A263D: mov eax, [004DC138h]
  loc_004A2642: mov ecx, [eax+00000030h]
  loc_004A2645: push ecx
  loc_004A2646: call [00401200h] ; __vbaObjIs
  loc_004A264C: movsx edx, ax
  loc_004A264F: test edx, edx
  loc_004A2651: jz 004A2CFFh
  loc_004A2657: mov var_4, 00000008h
  loc_004A265E: push 0041C3E0h
  loc_004A2663: call [004011ECh] ; __vbaNew
  loc_004A2669: push eax
  loc_004A266A: lea eax, var_30
  loc_004A266D: push eax
  loc_004A266E: call [004010FCh] ; __vbaObjSet
  loc_004A2674: push eax
  loc_004A2675: mov ecx, [004DC138h]
  loc_004A267B: add ecx, 0000002Ch
  loc_004A267E: push ecx
  loc_004A267F: call [00401108h] ; __vbaObjSetAddref
  loc_004A2685: lea ecx, var_30
  loc_004A2688: call [004013ACh] ; __vbaFreeObj
  loc_004A268E: mov var_4, 0000000Ah
  loc_004A2695: mov edx, [004DC138h]
  loc_004A269B: mov eax, [edx+0000002Ch]
  loc_004A269E: push eax
  loc_004A269F: lea ecx, var_D4
  loc_004A26A5: push ecx
  loc_004A26A6: call [00401108h] ; __vbaObjSetAddref
  loc_004A26AC: mov var_4, 0000000Ch
  loc_004A26B3: cmp [004DC0A8h], 00000000h
  loc_004A26BA: jnz 004A26D8h
  loc_004A26BC: push 004DC0A8h
  loc_004A26C1: push 00419654h
  loc_004A26C6: call [0040129Ch] ; __vbaNew2
  loc_004A26CC: mov var_F8, 004DC0A8h
  loc_004A26D6: jmp 004A26E2h
  loc_004A26D8: mov var_F8, 004DC0A8h
  loc_004A26E2: mov edx, var_F8
  loc_004A26E8: mov eax, [edx]
  loc_004A26EA: mov var_80, eax
  loc_004A26ED: mov var_88, 00000009h
  loc_004A26F7: mov eax, 00000010h
  loc_004A26FC: call 0040C690h ; __vbaChkstk
  loc_004A2701: mov ecx, esp
  loc_004A2703: mov edx, var_88
  loc_004A2709: mov [ecx], edx
  loc_004A270B: mov eax, var_84
  loc_004A2711: mov [ecx+00000004h], eax
  loc_004A2714: mov edx, var_80
  loc_004A2717: mov [ecx+00000008h], edx
  loc_004A271A: mov eax, var_7C
  loc_004A271D: mov [ecx+0000000Ch], eax
  loc_004A2720: mov ecx, var_D4
  loc_004A2726: mov edx, [ecx]
  loc_004A2728: mov eax, var_D4
  loc_004A272E: push eax
  loc_004A272F: call [edx+00000028h]
  loc_004A2732: fnclex
  loc_004A2734: mov var_C0, eax
  loc_004A273A: cmp var_C0, 00000000h
  loc_004A2741: jge 004A2766h
  loc_004A2743: push 00000028h
  loc_004A2745: push 0041C3F0h
  loc_004A274A: mov ecx, var_D4
  loc_004A2750: push ecx
  loc_004A2751: mov edx, var_C0
  loc_004A2757: push edx
  loc_004A2758: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A275E: mov var_FC, eax
  loc_004A2764: jmp 004A2770h
  loc_004A2766: mov var_FC, 00000000h
  loc_004A2770: mov var_4, 0000000Eh
  loc_004A2777: push 00000001h
  loc_004A2779: mov eax, var_D4
  loc_004A277F: mov ecx, [eax]
  loc_004A2781: mov edx, var_D4
  loc_004A2787: push edx
  loc_004A2788: call [ecx+00000050h]
  loc_004A278B: fnclex
  loc_004A278D: mov var_C0, eax
  loc_004A2793: cmp var_C0, 00000000h
  loc_004A279A: jge 004A27BFh
  loc_004A279C: push 00000050h
  loc_004A279E: push 0041C3F0h
  loc_004A27A3: mov eax, var_D4
  loc_004A27A9: push eax
  loc_004A27AA: mov ecx, var_C0
  loc_004A27B0: push ecx
  loc_004A27B1: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A27B7: mov var_100, eax
  loc_004A27BD: jmp 004A27C9h
  loc_004A27BF: mov var_100, 00000000h
  loc_004A27C9: mov var_4, 00000010h
  loc_004A27D0: push 0041DD4Ch ; "Select Rodadas_Pausadas.*, Usuarios.Apelido as UsuPausa "
  loc_004A27D5: push 0041DDC4h ; "From Rodadas_Pausadas left join Usuarios on Usuarios.Cd_Usuario = Rodadas_Pausadas.Cd_UsuPausa Where ID_Rodada = ?"
  loc_004A27DA: call [00401084h] ; __vbaStrCat
  loc_004A27E0: mov edx, eax
  loc_004A27E2: lea ecx, var_28
  loc_004A27E5: call [00401358h] ; __vbaStrMove
  loc_004A27EB: push eax
  loc_004A27EC: mov edx, var_D4
  loc_004A27F2: mov eax, [edx]
  loc_004A27F4: mov ecx, var_D4
  loc_004A27FA: push ecx
  loc_004A27FB: call [eax+00000030h]
  loc_004A27FE: fnclex
  loc_004A2800: mov var_C0, eax
  loc_004A2806: cmp var_C0, 00000000h
  loc_004A280D: jge 004A2832h
  loc_004A280F: push 00000030h
  loc_004A2811: push 0041C3F0h
  loc_004A2816: mov edx, var_D4
  loc_004A281C: push edx
  loc_004A281D: mov eax, var_C0
  loc_004A2823: push eax
  loc_004A2824: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A282A: mov var_104, eax
  loc_004A2830: jmp 004A283Ch
  loc_004A2832: mov var_104, 00000000h
  loc_004A283C: lea ecx, var_28
  loc_004A283F: call [004013A8h] ; __vbaFreeStr
  loc_004A2845: mov var_4, 00000012h
  loc_004A284C: lea ecx, var_34
  loc_004A284F: push ecx
  loc_004A2850: mov edx, var_D4
  loc_004A2856: mov eax, [edx]
  loc_004A2858: mov ecx, var_D4
  loc_004A285E: push ecx
  loc_004A285F: call [eax+0000004Ch]
  loc_004A2862: fnclex
  loc_004A2864: mov var_C4, eax
  loc_004A286A: cmp var_C4, 00000000h
  loc_004A2871: jge 004A2896h
  loc_004A2873: push 0000004Ch
  loc_004A2875: push 0041C3F0h
  loc_004A287A: mov edx, var_D4
  loc_004A2880: push edx
  loc_004A2881: mov eax, var_C4
  loc_004A2887: push eax
  loc_004A2888: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A288E: mov var_108, eax
  loc_004A2894: jmp 004A28A0h
  loc_004A2896: mov var_108, 00000000h
  loc_004A28A0: mov ecx, var_34
  loc_004A28A3: mov var_C8, ecx
  loc_004A28A9: lea edx, var_30
  loc_004A28AC: push edx
  loc_004A28AD: mov edx, arg_8
  loc_004A28B0: lea ecx, var_88
  loc_004A28B6: call [0040102Ch] ; __vbaVarVargNofree
  loc_004A28BC: mov ecx, eax
  loc_004A28BE: mov eax, 00000010h
  loc_004A28C3: call 0040C690h ; __vbaChkstk
  loc_004A28C8: mov edx, esp
  loc_004A28CA: mov eax, [ecx]
  loc_004A28CC: mov [edx], eax
  loc_004A28CE: mov eax, [ecx+00000004h]
  loc_004A28D1: mov [edx+00000004h], eax
  loc_004A28D4: mov eax, [ecx+00000008h]
  loc_004A28D7: mov [edx+00000008h], eax
  loc_004A28DA: mov ecx, [ecx+0000000Ch]
  loc_004A28DD: mov [edx+0000000Ch], ecx
  loc_004A28E0: push 00000004h
  loc_004A28E2: push 00000001h
  loc_004A28E4: push 00000003h
  loc_004A28E6: push 0041D8B8h ; "ID_Rodada"
  loc_004A28EB: mov edx, var_D4
  loc_004A28F1: mov eax, [edx]
  loc_004A28F3: mov ecx, var_D4
  loc_004A28F9: push ecx
  loc_004A28FA: call [eax+00000048h]
  loc_004A28FD: fnclex
  loc_004A28FF: mov var_C0, eax
  loc_004A2905: cmp var_C0, 00000000h
  loc_004A290C: jge 004A2931h
  loc_004A290E: push 00000048h
  loc_004A2910: push 0041C3F0h
  loc_004A2915: mov edx, var_D4
  loc_004A291B: push edx
  loc_004A291C: mov eax, var_C0
  loc_004A2922: push eax
  loc_004A2923: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2929: mov var_10C, eax
  loc_004A292F: jmp 004A293Bh
  loc_004A2931: mov var_10C, 00000000h
  loc_004A293B: mov ecx, var_30
  loc_004A293E: mov var_F4, ecx
  loc_004A2944: mov var_30, 00000000h
  loc_004A294B: mov edx, var_F4
  loc_004A2951: push edx
  loc_004A2952: lea eax, var_38
  loc_004A2955: push eax
  loc_004A2956: call [004010FCh] ; __vbaObjSet
  loc_004A295C: push eax
  loc_004A295D: mov ecx, var_C8
  loc_004A2963: mov edx, [ecx]
  loc_004A2965: mov eax, var_C8
  loc_004A296B: push eax
  loc_004A296C: call [edx+00000028h]
  loc_004A296F: fnclex
  loc_004A2971: mov var_CC, eax
  loc_004A2977: cmp var_CC, 00000000h
  loc_004A297E: jge 004A29A3h
  loc_004A2980: push 00000028h
  loc_004A2982: push 0041C510h
  loc_004A2987: mov ecx, var_C8
  loc_004A298D: push ecx
  loc_004A298E: mov edx, var_CC
  loc_004A2994: push edx
  loc_004A2995: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A299B: mov var_110, eax
  loc_004A29A1: jmp 004A29ADh
  loc_004A29A3: mov var_110, 00000000h
  loc_004A29AD: lea eax, var_34
  loc_004A29B0: push eax
  loc_004A29B1: lea ecx, var_38
  loc_004A29B4: push ecx
  loc_004A29B5: push 00000002h
  loc_004A29B7: call [00401058h] ; __vbaFreeObjList
  loc_004A29BD: add esp, 0000000Ch
  loc_004A29C0: mov var_4, 00000014h
  loc_004A29C7: push 00000000h
  loc_004A29C9: lea edx, var_D4
  loc_004A29CF: push edx
  loc_004A29D0: call [00401108h] ; __vbaObjSetAddref
  loc_004A29D6: mov var_4, 00000016h
  loc_004A29DD: push 0041A6ECh
  loc_004A29E2: call [004011ECh] ; __vbaNew
  loc_004A29E8: push eax
  loc_004A29E9: lea eax, var_30
  loc_004A29EC: push eax
  loc_004A29ED: call [004010FCh] ; __vbaObjSet
  loc_004A29F3: push eax
  loc_004A29F4: mov ecx, [004DC138h]
  loc_004A29FA: add ecx, 00000030h
  loc_004A29FD: push ecx
  loc_004A29FE: call [00401108h] ; __vbaObjSetAddref
  loc_004A2A04: lea ecx, var_30
  loc_004A2A07: call [004013ACh] ; __vbaFreeObj
  loc_004A2A0D: mov var_4, 00000018h
  loc_004A2A14: mov edx, [004DC138h]
  loc_004A2A1A: mov eax, [edx+00000030h]
  loc_004A2A1D: push eax
  loc_004A2A1E: lea ecx, var_D8
  loc_004A2A24: push ecx
  loc_004A2A25: call [00401108h] ; __vbaObjSetAddref
  loc_004A2A2B: mov var_4, 0000001Ah
  loc_004A2A32: cmp [004DC0A8h], 00000000h
  loc_004A2A39: jnz 004A2A57h
  loc_004A2A3B: push 004DC0A8h
  loc_004A2A40: push 00419654h
  loc_004A2A45: call [0040129Ch] ; __vbaNew2
  loc_004A2A4B: mov var_114, 004DC0A8h
  loc_004A2A55: jmp 004A2A61h
  loc_004A2A57: mov var_114, 004DC0A8h
  loc_004A2A61: mov edx, var_114
  loc_004A2A67: mov eax, [edx]
  loc_004A2A69: mov var_80, eax
  loc_004A2A6C: mov var_88, 00000009h
  loc_004A2A76: mov eax, 00000010h
  loc_004A2A7B: call 0040C690h ; __vbaChkstk
  loc_004A2A80: mov ecx, esp
  loc_004A2A82: mov edx, var_88
  loc_004A2A88: mov [ecx], edx
  loc_004A2A8A: mov eax, var_84
  loc_004A2A90: mov [ecx+00000004h], eax
  loc_004A2A93: mov edx, var_80
  loc_004A2A96: mov [ecx+00000008h], edx
  loc_004A2A99: mov eax, var_7C
  loc_004A2A9C: mov [ecx+0000000Ch], eax
  loc_004A2A9F: mov ecx, var_D8
  loc_004A2AA5: mov edx, [ecx]
  loc_004A2AA7: mov eax, var_D8
  loc_004A2AAD: push eax
  loc_004A2AAE: call [edx+0000002Ch]
  loc_004A2AB1: fnclex
  loc_004A2AB3: mov var_C0, eax
  loc_004A2AB9: cmp var_C0, 00000000h
  loc_004A2AC0: jge 004A2AE5h
  loc_004A2AC2: push 0000002Ch
  loc_004A2AC4: push 00419CCCh
  loc_004A2AC9: mov ecx, var_D8
  loc_004A2ACF: push ecx
  loc_004A2AD0: mov edx, var_C0
  loc_004A2AD6: push edx
  loc_004A2AD7: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2ADD: mov var_118, eax
  loc_004A2AE3: jmp 004A2AEFh
  loc_004A2AE5: mov var_118, 00000000h
  loc_004A2AEF: mov var_4, 0000001Ch
  loc_004A2AF6: push 00000003h
  loc_004A2AF8: mov eax, var_D8
  loc_004A2AFE: mov ecx, [eax]
  loc_004A2B00: mov edx, var_D8
  loc_004A2B06: push edx
  loc_004A2B07: call [ecx+000000F0h]
  loc_004A2B0D: fnclex
  loc_004A2B0F: mov var_C0, eax
  loc_004A2B15: cmp var_C0, 00000000h
  loc_004A2B1C: jge 004A2B44h
  loc_004A2B1E: push 000000F0h
  loc_004A2B23: push 00419CCCh
  loc_004A2B28: mov eax, var_D8
  loc_004A2B2E: push eax
  loc_004A2B2F: mov ecx, var_C0
  loc_004A2B35: push ecx
  loc_004A2B36: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2B3C: mov var_11C, eax
  loc_004A2B42: jmp 004A2B4Eh
  loc_004A2B44: mov var_11C, 00000000h
  loc_004A2B4E: mov var_4, 0000001Eh
  loc_004A2B55: push 00000000h
  loc_004A2B57: mov edx, var_D8
  loc_004A2B5D: mov eax, [edx]
  loc_004A2B5F: mov ecx, var_D8
  loc_004A2B65: push ecx
  loc_004A2B66: call [eax+0000004Ch]
  loc_004A2B69: fnclex
  loc_004A2B6B: mov var_C0, eax
  loc_004A2B71: cmp var_C0, 00000000h
  loc_004A2B78: jge 004A2B9Dh
  loc_004A2B7A: push 0000004Ch
  loc_004A2B7C: push 00419CCCh
  loc_004A2B81: mov edx, var_D8
  loc_004A2B87: push edx
  loc_004A2B88: mov eax, var_C0
  loc_004A2B8E: push eax
  loc_004A2B8F: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2B95: mov var_120, eax
  loc_004A2B9B: jmp 004A2BA7h
  loc_004A2B9D: mov var_120, 00000000h
  loc_004A2BA7: mov var_4, 00000020h
  loc_004A2BAE: push 00000001h
  loc_004A2BB0: mov ecx, var_D8
  loc_004A2BB6: mov edx, [ecx]
  loc_004A2BB8: mov eax, var_D8
  loc_004A2BBE: push eax
  loc_004A2BBF: call [edx+0000005Ch]
  loc_004A2BC2: fnclex
  loc_004A2BC4: mov var_C0, eax
  loc_004A2BCA: cmp var_C0, 00000000h
  loc_004A2BD1: jge 004A2BF6h
  loc_004A2BD3: push 0000005Ch
  loc_004A2BD5: push 00419CCCh
  loc_004A2BDA: mov ecx, var_D8
  loc_004A2BE0: push ecx
  loc_004A2BE1: mov edx, var_C0
  loc_004A2BE7: push edx
  loc_004A2BE8: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2BEE: mov var_124, eax
  loc_004A2BF4: jmp 004A2C00h
  loc_004A2BF6: mov var_124, 00000000h
  loc_004A2C00: mov var_4, 00000022h
  loc_004A2C07: mov var_90, 80020004h
  loc_004A2C11: mov var_98, 0000000Ah
  loc_004A2C1B: mov eax, [004DC138h]
  loc_004A2C20: mov ecx, [eax+0000002Ch]
  loc_004A2C23: mov var_80, ecx
  loc_004A2C26: mov var_88, 00000009h
  loc_004A2C30: push FFFFFFFFh
  loc_004A2C32: push FFFFFFFFh
  loc_004A2C34: push FFFFFFFFh
  loc_004A2C36: mov eax, 00000010h
  loc_004A2C3B: call 0040C690h ; __vbaChkstk
  loc_004A2C40: mov edx, esp
  loc_004A2C42: mov eax, var_98
  loc_004A2C48: mov [edx], eax
  loc_004A2C4A: mov ecx, var_94
  loc_004A2C50: mov [edx+00000004h], ecx
  loc_004A2C53: mov eax, var_90
  loc_004A2C59: mov [edx+00000008h], eax
  loc_004A2C5C: mov ecx, var_8C
  loc_004A2C62: mov [edx+0000000Ch], ecx
  loc_004A2C65: mov eax, 00000010h
  loc_004A2C6A: call 0040C690h ; __vbaChkstk
  loc_004A2C6F: mov edx, esp
  loc_004A2C71: mov eax, var_88
  loc_004A2C77: mov [edx], eax
  loc_004A2C79: mov ecx, var_84
  loc_004A2C7F: mov [edx+00000004h], ecx
  loc_004A2C82: mov eax, var_80
  loc_004A2C85: mov [edx+00000008h], eax
  loc_004A2C88: mov ecx, var_7C
  loc_004A2C8B: mov [edx+0000000Ch], ecx
  loc_004A2C8E: mov edx, var_D8
  loc_004A2C94: mov eax, [edx]
  loc_004A2C96: mov ecx, var_D8
  loc_004A2C9C: push ecx
  loc_004A2C9D: call [eax+000000A0h]
  loc_004A2CA3: fnclex
  loc_004A2CA5: mov var_C0, eax
  loc_004A2CAB: cmp var_C0, 00000000h
  loc_004A2CB2: jge 004A2CDAh
  loc_004A2CB4: push 000000A0h
  loc_004A2CB9: push 00419CCCh
  loc_004A2CBE: mov edx, var_D8
  loc_004A2CC4: push edx
  loc_004A2CC5: mov eax, var_C0
  loc_004A2CCB: push eax
  loc_004A2CCC: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2CD2: mov var_128, eax
  loc_004A2CD8: jmp 004A2CE4h
  loc_004A2CDA: mov var_128, 00000000h
  loc_004A2CE4: mov var_4, 00000024h
  loc_004A2CEB: push 00000000h
  loc_004A2CED: lea ecx, var_D8
  loc_004A2CF3: push ecx
  loc_004A2CF4: call [00401108h] ; __vbaObjSetAddref
  loc_004A2CFA: jmp 004A2EFEh
  loc_004A2CFF: mov var_4, 00000028h
  loc_004A2D06: lea edx, var_30
  loc_004A2D09: push edx
  loc_004A2D0A: mov eax, [004DC138h]
  loc_004A2D0F: mov ecx, [eax+0000002Ch]
  loc_004A2D12: mov edx, [004DC138h]
  loc_004A2D18: mov eax, [edx+0000002Ch]
  loc_004A2D1B: mov edx, [eax]
  loc_004A2D1D: push ecx
  loc_004A2D1E: call [edx+0000004Ch]
  loc_004A2D21: fnclex
  loc_004A2D23: mov var_C0, eax
  loc_004A2D29: cmp var_C0, 00000000h
  loc_004A2D30: jge 004A2D57h
  loc_004A2D32: push 0000004Ch
  loc_004A2D34: push 0041C3F0h
  loc_004A2D39: mov eax, [004DC138h]
  loc_004A2D3E: mov ecx, [eax+0000002Ch]
  loc_004A2D41: push ecx
  loc_004A2D42: mov edx, var_C0
  loc_004A2D48: push edx
  loc_004A2D49: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2D4F: mov var_12C, eax
  loc_004A2D55: jmp 004A2D61h
  loc_004A2D57: mov var_12C, 00000000h
  loc_004A2D61: mov eax, var_30
  loc_004A2D64: mov var_C4, eax
  loc_004A2D6A: mov var_80, 0041D8B8h ; "ID_Rodada"
  loc_004A2D71: mov var_88, 00000008h
  loc_004A2D7B: lea ecx, var_34
  loc_004A2D7E: push ecx
  loc_004A2D7F: mov eax, 00000010h
  loc_004A2D84: call 0040C690h ; __vbaChkstk
  loc_004A2D89: mov edx, esp
  loc_004A2D8B: mov eax, var_88
  loc_004A2D91: mov [edx], eax
  loc_004A2D93: mov ecx, var_84
  loc_004A2D99: mov [edx+00000004h], ecx
  loc_004A2D9C: mov eax, var_80
  loc_004A2D9F: mov [edx+00000008h], eax
  loc_004A2DA2: mov ecx, var_7C
  loc_004A2DA5: mov [edx+0000000Ch], ecx
  loc_004A2DA8: mov edx, var_C4
  loc_004A2DAE: mov eax, [edx]
  loc_004A2DB0: mov ecx, var_C4
  loc_004A2DB6: push ecx
  loc_004A2DB7: call [eax+00000030h]
  loc_004A2DBA: fnclex
  loc_004A2DBC: mov var_C8, eax
  loc_004A2DC2: cmp var_C8, 00000000h
  loc_004A2DC9: jge 004A2DEEh
  loc_004A2DCB: push 00000030h
  loc_004A2DCD: push 0041C520h
  loc_004A2DD2: mov edx, var_C4
  loc_004A2DD8: push edx
  loc_004A2DD9: mov eax, var_C8
  loc_004A2DDF: push eax
  loc_004A2DE0: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2DE6: mov var_130, eax
  loc_004A2DEC: jmp 004A2DF8h
  loc_004A2DEE: mov var_130, 00000000h
  loc_004A2DF8: mov ecx, var_34
  loc_004A2DFB: mov var_CC, ecx
  loc_004A2E01: mov edx, arg_8
  loc_004A2E04: lea ecx, var_98
  loc_004A2E0A: call [0040102Ch] ; __vbaVarVargNofree
  loc_004A2E10: mov edx, eax
  loc_004A2E12: mov eax, 00000010h
  loc_004A2E17: call 0040C690h ; __vbaChkstk
  loc_004A2E1C: mov eax, esp
  loc_004A2E1E: mov ecx, [edx]
  loc_004A2E20: mov [eax], ecx
  loc_004A2E22: mov ecx, [edx+00000004h]
  loc_004A2E25: mov [eax+00000004h], ecx
  loc_004A2E28: mov ecx, [edx+00000008h]
  loc_004A2E2B: mov [eax+00000008h], ecx
  loc_004A2E2E: mov edx, [edx+0000000Ch]
  loc_004A2E31: mov [eax+0000000Ch], edx
  loc_004A2E34: mov eax, var_CC
  loc_004A2E3A: mov ecx, [eax]
  loc_004A2E3C: mov edx, var_CC
  loc_004A2E42: push edx
  loc_004A2E43: call [ecx+0000002Ch]
  loc_004A2E46: fnclex
  loc_004A2E48: mov var_D0, eax
  loc_004A2E4E: cmp var_D0, 00000000h
  loc_004A2E55: jge 004A2E7Ah
  loc_004A2E57: push 0000002Ch
  loc_004A2E59: push 0041C530h
  loc_004A2E5E: mov eax, var_CC
  loc_004A2E64: push eax
  loc_004A2E65: mov ecx, var_D0
  loc_004A2E6B: push ecx
  loc_004A2E6C: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2E72: mov var_134, eax
  loc_004A2E78: jmp 004A2E84h
  loc_004A2E7A: mov var_134, 00000000h
  loc_004A2E84: lea edx, var_34
  loc_004A2E87: push edx
  loc_004A2E88: lea eax, var_30
  loc_004A2E8B: push eax
  loc_004A2E8C: push 00000002h
  loc_004A2E8E: call [00401058h] ; __vbaFreeObjList
  loc_004A2E94: add esp, 0000000Ch
  loc_004A2E97: mov var_4, 0000002Ah
  loc_004A2E9E: push FFFFFFFFh
  loc_004A2EA0: mov ecx, [004DC138h]
  loc_004A2EA6: mov edx, [ecx+00000030h]
  loc_004A2EA9: mov eax, [004DC138h]
  loc_004A2EAE: mov ecx, [eax+00000030h]
  loc_004A2EB1: mov eax, [ecx]
  loc_004A2EB3: push edx
  loc_004A2EB4: call [eax+000000A4h]
  loc_004A2EBA: fnclex
  loc_004A2EBC: mov var_C0, eax
  loc_004A2EC2: cmp var_C0, 00000000h
  loc_004A2EC9: jge 004A2EF4h
  loc_004A2ECB: push 000000A4h
  loc_004A2ED0: push 00419CCCh
  loc_004A2ED5: mov ecx, [004DC138h]
  loc_004A2EDB: mov edx, [ecx+00000030h]
  loc_004A2EDE: push edx
  loc_004A2EDF: mov eax, var_C0
  loc_004A2EE5: push eax
  loc_004A2EE6: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2EEC: mov var_138, eax
  loc_004A2EF2: jmp 004A2EFEh
  loc_004A2EF4: mov var_138, 00000000h
  loc_004A2EFE: mov var_4, 0000002Eh
  loc_004A2F05: lea ecx, var_30
  loc_004A2F08: push ecx
  loc_004A2F09: push FFFFFFFFh
  loc_004A2F0B: mov edx, [004DC138h]
  loc_004A2F11: mov eax, [edx+00000030h]
  loc_004A2F14: mov ecx, [004DC138h]
  loc_004A2F1A: mov edx, [ecx+00000030h]
  loc_004A2F1D: mov ecx, [edx]
  loc_004A2F1F: push eax
  loc_004A2F20: call [ecx+0000013Ch]
  loc_004A2F26: fnclex
  loc_004A2F28: mov var_C0, eax
  loc_004A2F2E: cmp var_C0, 00000000h
  loc_004A2F35: jge 004A2F60h
  loc_004A2F37: push 0000013Ch
  loc_004A2F3C: push 0041D0D8h
  loc_004A2F41: mov edx, [004DC138h]
  loc_004A2F47: mov eax, [edx+00000030h]
  loc_004A2F4A: push eax
  loc_004A2F4B: mov ecx, var_C0
  loc_004A2F51: push ecx
  loc_004A2F52: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2F58: mov var_13C, eax
  loc_004A2F5E: jmp 004A2F6Ah
  loc_004A2F60: mov var_13C, 00000000h
  loc_004A2F6A: push 00419CBCh
  loc_004A2F6F: mov edx, var_30
  loc_004A2F72: push edx
  loc_004A2F73: call [0040135Ch] ; __vbaCastObj
  loc_004A2F79: push eax
  loc_004A2F7A: lea eax, var_24
  loc_004A2F7D: push eax
  loc_004A2F7E: call [004010FCh] ; __vbaObjSet
  loc_004A2F84: lea ecx, var_30
  loc_004A2F87: call [004013ACh] ; __vbaFreeObj
  loc_004A2F8D: jmp 004A318Fh
  loc_004A2F92: mov var_4, 00000031h
  loc_004A2F99: mov edx, 0041DD38h ; "rsPausa"
  loc_004A2F9E: lea ecx, var_2C
  loc_004A2FA1: call [004012B8h] ; __vbaStrCopy
  loc_004A2FA7: mov edx, 00418534h ; "qryBINGO"
  loc_004A2FAC: lea ecx, var_28
  loc_004A2FAF: call [004012B8h] ; __vbaStrCopy
  loc_004A2FB5: lea ecx, var_2C
  loc_004A2FB8: push ecx
  loc_004A2FB9: lea edx, var_28
  loc_004A2FBC: push edx
  loc_004A2FBD: call 004D89D0h
  loc_004A2FC2: mov var_DC, eax
  loc_004A2FC8: lea eax, var_2C
  loc_004A2FCB: push eax
  loc_004A2FCC: lea ecx, var_28
  loc_004A2FCF: push ecx
  loc_004A2FD0: push 00000002h
  loc_004A2FD2: call [004012C8h] ; __vbaFreeStrList
  loc_004A2FD8: add esp, 0000000Ch
  loc_004A2FDB: mov edx, var_DC
  loc_004A2FE1: mov var_140, edx
  loc_004A2FE7: cmp var_140, 00000003h
  loc_004A2FEE: jz 004A3014h
  loc_004A2FF0: cmp var_140, 00000004h
  loc_004A2FF7: jz 004A316Fh
  loc_004A2FFD: cmp var_140, 00000005h
  loc_004A3004: jz 004A3180h
  loc_004A300A: jmp 004A318Fh
  loc_004A300F: jmp 004A318Fh
  loc_004A3014: mov var_4, 00000033h
  loc_004A301B: call [004012DCh] ; rtcErrObj
  loc_004A3021: push eax
  loc_004A3022: lea eax, var_34
  loc_004A3025: push eax
  loc_004A3026: call [004010FCh] ; __vbaObjSet
  loc_004A302C: mov var_C8, eax
  loc_004A3032: mov var_70, 80020004h
  loc_004A3039: mov var_78, 0000000Ah
  loc_004A3040: mov var_60, 80020004h
  loc_004A3047: mov var_68, 0000000Ah
  loc_004A304E: mov var_50, 80020004h
  loc_004A3055: mov var_58, 0000000Ah
  loc_004A305C: mov var_40, 80020004h
  loc_004A3063: mov var_48, 0000000Ah
  loc_004A306A: call [004012DCh] ; rtcErrObj
  loc_004A3070: push eax
  loc_004A3071: lea ecx, var_30
  loc_004A3074: push ecx
  loc_004A3075: call [004010FCh] ; __vbaObjSet
  loc_004A307B: mov var_C0, eax
  loc_004A3081: lea edx, var_BC
  loc_004A3087: push edx
  loc_004A3088: mov eax, var_C0
  loc_004A308E: mov ecx, [eax]
  loc_004A3090: mov edx, var_C0
  loc_004A3096: push edx
  loc_004A3097: call [ecx+0000001Ch]
  loc_004A309A: fnclex
  loc_004A309C: mov var_C4, eax
  loc_004A30A2: cmp var_C4, 00000000h
  loc_004A30A9: jge 004A30CEh
  loc_004A30AB: push 0000001Ch
  loc_004A30AD: push 004188D4h
  loc_004A30B2: mov eax, var_C0
  loc_004A30B8: push eax
  loc_004A30B9: mov ecx, var_C4
  loc_004A30BF: push ecx
  loc_004A30C0: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A30C6: mov var_144, eax
  loc_004A30CC: jmp 004A30D8h
  loc_004A30CE: mov var_144, 00000000h
  loc_004A30D8: lea edx, var_78
  loc_004A30DB: push edx
  loc_004A30DC: lea eax, var_68
  loc_004A30DF: push eax
  loc_004A30E0: lea ecx, var_58
  loc_004A30E3: push ecx
  loc_004A30E4: lea edx, var_48
  loc_004A30E7: push edx
  loc_004A30E8: mov eax, var_BC
  loc_004A30EE: push eax
  loc_004A30EF: mov ecx, var_C8
  loc_004A30F5: mov edx, [ecx]
  loc_004A30F7: mov eax, var_C8
  loc_004A30FD: push eax
  loc_004A30FE: call [edx+00000044h]
  loc_004A3101: fnclex
  loc_004A3103: mov var_CC, eax
  loc_004A3109: cmp var_CC, 00000000h
  loc_004A3110: jge 004A3135h
  loc_004A3112: push 00000044h
  loc_004A3114: push 004188D4h
  loc_004A3119: mov ecx, var_C8
  loc_004A311F: push ecx
  loc_004A3120: mov edx, var_CC
  loc_004A3126: push edx
  loc_004A3127: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A312D: mov var_148, eax
  loc_004A3133: jmp 004A313Fh
  loc_004A3135: mov var_148, 00000000h
  loc_004A313F: lea eax, var_34
  loc_004A3142: push eax
  loc_004A3143: lea ecx, var_30
  loc_004A3146: push ecx
  loc_004A3147: push 00000002h
  loc_004A3149: call [00401058h] ; __vbaFreeObjList
  loc_004A314F: add esp, 0000000Ch
  loc_004A3152: lea edx, var_78
  loc_004A3155: push edx
  loc_004A3156: lea eax, var_68
  loc_004A3159: push eax
  loc_004A315A: lea ecx, var_58
  loc_004A315D: push ecx
  loc_004A315E: lea edx, var_48
  loc_004A3161: push edx
  loc_004A3162: push 00000004h
  loc_004A3164: call [0040104Ch] ; __vbaFreeVarList
  loc_004A316A: add esp, 00000014h
  loc_004A316D: jmp 004A318Fh
  loc_004A316F: mov var_4, 00000035h
  loc_004A3176: push FFFFFFFEh
  loc_004A3178: call [0040107Ch] ; __vbaResume
  loc_004A317E: jmp 004A318Fh
  loc_004A3180: mov var_4, 00000037h
  loc_004A3187: push FFFFFFFFh
  loc_004A3189: call [0040107Ch] ; __vbaResume
  loc_004A318F: call [004010E0h] ; __vbaExitProc
  loc_004A3195: push 004A320Fh
  loc_004A319A: jmp 004A31F5h
  loc_004A319C: mov eax, var_10
  loc_004A319F: and eax, 00000004h
  loc_004A31A2: test eax, eax
  loc_004A31A4: jz 004A31AFh
  loc_004A31A6: lea ecx, var_24
  loc_004A31A9: call [004013ACh] ; __vbaFreeObj
  loc_004A31AF: lea ecx, var_2C
  loc_004A31B2: push ecx
  loc_004A31B3: lea edx, var_28
  loc_004A31B6: push edx
  loc_004A31B7: push 00000002h
  loc_004A31B9: call [004012C8h] ; __vbaFreeStrList
  loc_004A31BF: add esp, 0000000Ch
  loc_004A31C2: lea eax, var_38
  loc_004A31C5: push eax
  loc_004A31C6: lea ecx, var_34
  loc_004A31C9: push ecx
  loc_004A31CA: lea edx, var_30
  loc_004A31CD: push edx
  loc_004A31CE: push 00000003h
  loc_004A31D0: call [00401058h] ; __vbaFreeObjList
  loc_004A31D6: add esp, 00000010h
  loc_004A31D9: lea eax, var_78
  loc_004A31DC: push eax
  loc_004A31DD: lea ecx, var_68
  loc_004A31E0: push ecx
  loc_004A31E1: lea edx, var_58
  loc_004A31E4: push edx
  loc_004A31E5: lea eax, var_48
  loc_004A31E8: push eax
  loc_004A31E9: push 00000004h
  loc_004A31EB: call [0040104Ch] ; __vbaFreeVarList
  loc_004A31F1: add esp, 00000014h
  loc_004A31F4: ret
  loc_004A31F5: lea ecx, var_D8
  loc_004A31FB: push ecx
  loc_004A31FC: lea edx, var_D4
  loc_004A3202: push edx
  loc_004A3203: push 00000002h
  loc_004A3205: call [00401058h] ; __vbaFreeObjList
  loc_004A320B: add esp, 0000000Ch
  loc_004A320E: ret
  loc_004A320F: mov eax, var_24
  loc_004A3212: mov ecx, var_20
  loc_004A3215: mov fs:[00000000h], ecx
  loc_004A321C: pop edi
  loc_004A321D: pop esi
  loc_004A321E: pop ebx
  loc_004A321F: mov esp, ebp
  loc_004A3221: pop ebp
  loc_004A3222: retn 0004h
End Sub

Private Sub Proc_11_3_4A25E0() '4A25E0
  loc_004A25E0: push ebp
  loc_004A25E1: mov ebp, esp
  loc_004A25E3: sub esp, 00000018h
  loc_004A25E6: push 0040C696h ; __vbaExceptHandler
  loc_004A25EB: mov eax, fs:[00000000h]
  loc_004A25F1: push eax
  loc_004A25F2: mov fs:[00000000h], esp
  loc_004A25F9: mov eax, 00000128h
  loc_004A25FE: call 0040C690h ; __vbaChkstk
  loc_004A2603: push ebx
  loc_004A2604: push esi
  loc_004A2605: push edi
  loc_004A2606: mov var_18, esp
  loc_004A2609: mov var_14, 004059C0h ; "~"
  loc_004A2610: mov var_10, 00000000h
  loc_004A2617: mov var_C, 00000000h
  loc_004A261E: mov var_4, 00000001h
  loc_004A2625: mov var_4, 00000002h
  loc_004A262C: push 00000001h
  loc_004A262E: call [004010F8h] ; __vbaOnError
  loc_004A2634: mov var_4, 00000006h
  loc_004A263B: push 00000000h
  loc_004A263D: mov eax, [004DC138h]
  loc_004A2642: mov ecx, [eax+00000030h]
  loc_004A2645: push ecx
  loc_004A2646: call [00401200h] ; __vbaObjIs
  loc_004A264C: movsx edx, ax
  loc_004A264F: test edx, edx
  loc_004A2651: jz 004A2CFFh
  loc_004A2657: mov var_4, 00000008h
  loc_004A265E: push 0041C3E0h
  loc_004A2663: call [004011ECh] ; __vbaNew
  loc_004A2669: push eax
  loc_004A266A: lea eax, var_30
  loc_004A266D: push eax
  loc_004A266E: call [004010FCh] ; __vbaObjSet
  loc_004A2674: push eax
  loc_004A2675: mov ecx, [004DC138h]
  loc_004A267B: add ecx, 0000002Ch
  loc_004A267E: push ecx
  loc_004A267F: call [00401108h] ; __vbaObjSetAddref
  loc_004A2685: lea ecx, var_30
  loc_004A2688: call [004013ACh] ; __vbaFreeObj
  loc_004A268E: mov var_4, 0000000Ah
  loc_004A2695: mov edx, [004DC138h]
  loc_004A269B: mov eax, [edx+0000002Ch]
  loc_004A269E: push eax
  loc_004A269F: lea ecx, var_D4
  loc_004A26A5: push ecx
  loc_004A26A6: call [00401108h] ; __vbaObjSetAddref
  loc_004A26AC: mov var_4, 0000000Ch
  loc_004A26B3: cmp [004DC0A8h], 00000000h
  loc_004A26BA: jnz 004A26D8h
  loc_004A26BC: push 004DC0A8h
  loc_004A26C1: push 00419654h
  loc_004A26C6: call [0040129Ch] ; __vbaNew2
  loc_004A26CC: mov var_F8, 004DC0A8h
  loc_004A26D6: jmp 004A26E2h
  loc_004A26D8: mov var_F8, 004DC0A8h
  loc_004A26E2: mov edx, var_F8
  loc_004A26E8: mov eax, [edx]
  loc_004A26EA: mov var_80, eax
  loc_004A26ED: mov var_88, 00000009h
  loc_004A26F7: mov eax, 00000010h
  loc_004A26FC: call 0040C690h ; __vbaChkstk
  loc_004A2701: mov ecx, esp
  loc_004A2703: mov edx, var_88
  loc_004A2709: mov [ecx], edx
  loc_004A270B: mov eax, var_84
  loc_004A2711: mov [ecx+00000004h], eax
  loc_004A2714: mov edx, var_80
  loc_004A2717: mov [ecx+00000008h], edx
  loc_004A271A: mov eax, var_7C
  loc_004A271D: mov [ecx+0000000Ch], eax
  loc_004A2720: mov ecx, var_D4
  loc_004A2726: mov edx, [ecx]
  loc_004A2728: mov eax, var_D4
  loc_004A272E: push eax
  loc_004A272F: call [edx+00000028h]
  loc_004A2732: fnclex
  loc_004A2734: mov var_C0, eax
  loc_004A273A: cmp var_C0, 00000000h
  loc_004A2741: jge 004A2766h
  loc_004A2743: push 00000028h
  loc_004A2745: push 0041C3F0h
  loc_004A274A: mov ecx, var_D4
  loc_004A2750: push ecx
  loc_004A2751: mov edx, var_C0
  loc_004A2757: push edx
  loc_004A2758: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A275E: mov var_FC, eax
  loc_004A2764: jmp 004A2770h
  loc_004A2766: mov var_FC, 00000000h
  loc_004A2770: mov var_4, 0000000Eh
  loc_004A2777: push 00000001h
  loc_004A2779: mov eax, var_D4
  loc_004A277F: mov ecx, [eax]
  loc_004A2781: mov edx, var_D4
  loc_004A2787: push edx
  loc_004A2788: call [ecx+00000050h]
  loc_004A278B: fnclex
  loc_004A278D: mov var_C0, eax
  loc_004A2793: cmp var_C0, 00000000h
  loc_004A279A: jge 004A27BFh
  loc_004A279C: push 00000050h
  loc_004A279E: push 0041C3F0h
  loc_004A27A3: mov eax, var_D4
  loc_004A27A9: push eax
  loc_004A27AA: mov ecx, var_C0
  loc_004A27B0: push ecx
  loc_004A27B1: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A27B7: mov var_100, eax
  loc_004A27BD: jmp 004A27C9h
  loc_004A27BF: mov var_100, 00000000h
  loc_004A27C9: mov var_4, 00000010h
  loc_004A27D0: push 0041DD4Ch ; "Select Rodadas_Pausadas.*, Usuarios.Apelido as UsuPausa "
  loc_004A27D5: push 0041DDC4h ; "From Rodadas_Pausadas left join Usuarios on Usuarios.Cd_Usuario = Rodadas_Pausadas.Cd_UsuPausa Where ID_Rodada = ?"
  loc_004A27DA: call [00401084h] ; __vbaStrCat
  loc_004A27E0: mov edx, eax
  loc_004A27E2: lea ecx, var_28
  loc_004A27E5: call [00401358h] ; __vbaStrMove
  loc_004A27EB: push eax
  loc_004A27EC: mov edx, var_D4
  loc_004A27F2: mov eax, [edx]
  loc_004A27F4: mov ecx, var_D4
  loc_004A27FA: push ecx
  loc_004A27FB: call [eax+00000030h]
  loc_004A27FE: fnclex
  loc_004A2800: mov var_C0, eax
  loc_004A2806: cmp var_C0, 00000000h
  loc_004A280D: jge 004A2832h
  loc_004A280F: push 00000030h
  loc_004A2811: push 0041C3F0h
  loc_004A2816: mov edx, var_D4
  loc_004A281C: push edx
  loc_004A281D: mov eax, var_C0
  loc_004A2823: push eax
  loc_004A2824: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A282A: mov var_104, eax
  loc_004A2830: jmp 004A283Ch
  loc_004A2832: mov var_104, 00000000h
  loc_004A283C: lea ecx, var_28
  loc_004A283F: call [004013A8h] ; __vbaFreeStr
  loc_004A2845: mov var_4, 00000012h
  loc_004A284C: lea ecx, var_34
  loc_004A284F: push ecx
  loc_004A2850: mov edx, var_D4
  loc_004A2856: mov eax, [edx]
  loc_004A2858: mov ecx, var_D4
  loc_004A285E: push ecx
  loc_004A285F: call [eax+0000004Ch]
  loc_004A2862: fnclex
  loc_004A2864: mov var_C4, eax
  loc_004A286A: cmp var_C4, 00000000h
  loc_004A2871: jge 004A2896h
  loc_004A2873: push 0000004Ch
  loc_004A2875: push 0041C3F0h
  loc_004A287A: mov edx, var_D4
  loc_004A2880: push edx
  loc_004A2881: mov eax, var_C4
  loc_004A2887: push eax
  loc_004A2888: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A288E: mov var_108, eax
  loc_004A2894: jmp 004A28A0h
  loc_004A2896: mov var_108, 00000000h
  loc_004A28A0: mov ecx, var_34
  loc_004A28A3: mov var_C8, ecx
  loc_004A28A9: lea edx, var_30
  loc_004A28AC: push edx
  loc_004A28AD: mov edx, arg_8
  loc_004A28B0: lea ecx, var_88
  loc_004A28B6: call [0040102Ch] ; __vbaVarVargNofree
  loc_004A28BC: mov ecx, eax
  loc_004A28BE: mov eax, 00000010h
  loc_004A28C3: call 0040C690h ; __vbaChkstk
  loc_004A28C8: mov edx, esp
  loc_004A28CA: mov eax, [ecx]
  loc_004A28CC: mov [edx], eax
  loc_004A28CE: mov eax, [ecx+00000004h]
  loc_004A28D1: mov [edx+00000004h], eax
  loc_004A28D4: mov eax, [ecx+00000008h]
  loc_004A28D7: mov [edx+00000008h], eax
  loc_004A28DA: mov ecx, [ecx+0000000Ch]
  loc_004A28DD: mov [edx+0000000Ch], ecx
  loc_004A28E0: push 00000004h
  loc_004A28E2: push 00000001h
  loc_004A28E4: push 00000003h
  loc_004A28E6: push 0041D8B8h ; "ID_Rodada"
  loc_004A28EB: mov edx, var_D4
  loc_004A28F1: mov eax, [edx]
  loc_004A28F3: mov ecx, var_D4
  loc_004A28F9: push ecx
  loc_004A28FA: call [eax+00000048h]
  loc_004A28FD: fnclex
  loc_004A28FF: mov var_C0, eax
  loc_004A2905: cmp var_C0, 00000000h
  loc_004A290C: jge 004A2931h
  loc_004A290E: push 00000048h
  loc_004A2910: push 0041C3F0h
  loc_004A2915: mov edx, var_D4
  loc_004A291B: push edx
  loc_004A291C: mov eax, var_C0
  loc_004A2922: push eax
  loc_004A2923: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2929: mov var_10C, eax
  loc_004A292F: jmp 004A293Bh
  loc_004A2931: mov var_10C, 00000000h
  loc_004A293B: mov ecx, var_30
  loc_004A293E: mov var_F4, ecx
  loc_004A2944: mov var_30, 00000000h
  loc_004A294B: mov edx, var_F4
  loc_004A2951: push edx
  loc_004A2952: lea eax, var_38
  loc_004A2955: push eax
  loc_004A2956: call [004010FCh] ; __vbaObjSet
  loc_004A295C: push eax
  loc_004A295D: mov ecx, var_C8
  loc_004A2963: mov edx, [ecx]
  loc_004A2965: mov eax, var_C8
  loc_004A296B: push eax
  loc_004A296C: call [edx+00000028h]
  loc_004A296F: fnclex
  loc_004A2971: mov var_CC, eax
  loc_004A2977: cmp var_CC, 00000000h
  loc_004A297E: jge 004A29A3h
  loc_004A2980: push 00000028h
  loc_004A2982: push 0041C510h
  loc_004A2987: mov ecx, var_C8
  loc_004A298D: push ecx
  loc_004A298E: mov edx, var_CC
  loc_004A2994: push edx
  loc_004A2995: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A299B: mov var_110, eax
  loc_004A29A1: jmp 004A29ADh
  loc_004A29A3: mov var_110, 00000000h
  loc_004A29AD: lea eax, var_34
  loc_004A29B0: push eax
  loc_004A29B1: lea ecx, var_38
  loc_004A29B4: push ecx
  loc_004A29B5: push 00000002h
  loc_004A29B7: call [00401058h] ; __vbaFreeObjList
  loc_004A29BD: add esp, 0000000Ch
  loc_004A29C0: mov var_4, 00000014h
  loc_004A29C7: push 00000000h
  loc_004A29C9: lea edx, var_D4
  loc_004A29CF: push edx
  loc_004A29D0: call [00401108h] ; __vbaObjSetAddref
  loc_004A29D6: mov var_4, 00000016h
  loc_004A29DD: push 0041A6ECh
  loc_004A29E2: call [004011ECh] ; __vbaNew
  loc_004A29E8: push eax
  loc_004A29E9: lea eax, var_30
  loc_004A29EC: push eax
  loc_004A29ED: call [004010FCh] ; __vbaObjSet
  loc_004A29F3: push eax
  loc_004A29F4: mov ecx, [004DC138h]
  loc_004A29FA: add ecx, 00000030h
  loc_004A29FD: push ecx
  loc_004A29FE: call [00401108h] ; __vbaObjSetAddref
  loc_004A2A04: lea ecx, var_30
  loc_004A2A07: call [004013ACh] ; __vbaFreeObj
  loc_004A2A0D: mov var_4, 00000018h
  loc_004A2A14: mov edx, [004DC138h]
  loc_004A2A1A: mov eax, [edx+00000030h]
  loc_004A2A1D: push eax
  loc_004A2A1E: lea ecx, var_D8
  loc_004A2A24: push ecx
  loc_004A2A25: call [00401108h] ; __vbaObjSetAddref
  loc_004A2A2B: mov var_4, 0000001Ah
  loc_004A2A32: cmp [004DC0A8h], 00000000h
  loc_004A2A39: jnz 004A2A57h
  loc_004A2A3B: push 004DC0A8h
  loc_004A2A40: push 00419654h
  loc_004A2A45: call [0040129Ch] ; __vbaNew2
  loc_004A2A4B: mov var_114, 004DC0A8h
  loc_004A2A55: jmp 004A2A61h
  loc_004A2A57: mov var_114, 004DC0A8h
  loc_004A2A61: mov edx, var_114
  loc_004A2A67: mov eax, [edx]
  loc_004A2A69: mov var_80, eax
  loc_004A2A6C: mov var_88, 00000009h
  loc_004A2A76: mov eax, 00000010h
  loc_004A2A7B: call 0040C690h ; __vbaChkstk
  loc_004A2A80: mov ecx, esp
  loc_004A2A82: mov edx, var_88
  loc_004A2A88: mov [ecx], edx
  loc_004A2A8A: mov eax, var_84
  loc_004A2A90: mov [ecx+00000004h], eax
  loc_004A2A93: mov edx, var_80
  loc_004A2A96: mov [ecx+00000008h], edx
  loc_004A2A99: mov eax, var_7C
  loc_004A2A9C: mov [ecx+0000000Ch], eax
  loc_004A2A9F: mov ecx, var_D8
  loc_004A2AA5: mov edx, [ecx]
  loc_004A2AA7: mov eax, var_D8
  loc_004A2AAD: push eax
  loc_004A2AAE: call [edx+0000002Ch]
  loc_004A2AB1: fnclex
  loc_004A2AB3: mov var_C0, eax
  loc_004A2AB9: cmp var_C0, 00000000h
  loc_004A2AC0: jge 004A2AE5h
  loc_004A2AC2: push 0000002Ch
  loc_004A2AC4: push 00419CCCh
  loc_004A2AC9: mov ecx, var_D8
  loc_004A2ACF: push ecx
  loc_004A2AD0: mov edx, var_C0
  loc_004A2AD6: push edx
  loc_004A2AD7: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2ADD: mov var_118, eax
  loc_004A2AE3: jmp 004A2AEFh
  loc_004A2AE5: mov var_118, 00000000h
  loc_004A2AEF: mov var_4, 0000001Ch
  loc_004A2AF6: push 00000003h
  loc_004A2AF8: mov eax, var_D8
  loc_004A2AFE: mov ecx, [eax]
  loc_004A2B00: mov edx, var_D8
  loc_004A2B06: push edx
  loc_004A2B07: call [ecx+000000F0h]
  loc_004A2B0D: fnclex
  loc_004A2B0F: mov var_C0, eax
  loc_004A2B15: cmp var_C0, 00000000h
  loc_004A2B1C: jge 004A2B44h
  loc_004A2B1E: push 000000F0h
  loc_004A2B23: push 00419CCCh
  loc_004A2B28: mov eax, var_D8
  loc_004A2B2E: push eax
  loc_004A2B2F: mov ecx, var_C0
  loc_004A2B35: push ecx
  loc_004A2B36: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2B3C: mov var_11C, eax
  loc_004A2B42: jmp 004A2B4Eh
  loc_004A2B44: mov var_11C, 00000000h
  loc_004A2B4E: mov var_4, 0000001Eh
  loc_004A2B55: push 00000000h
  loc_004A2B57: mov edx, var_D8
  loc_004A2B5D: mov eax, [edx]
  loc_004A2B5F: mov ecx, var_D8
  loc_004A2B65: push ecx
  loc_004A2B66: call [eax+0000004Ch]
  loc_004A2B69: fnclex
  loc_004A2B6B: mov var_C0, eax
  loc_004A2B71: cmp var_C0, 00000000h
  loc_004A2B78: jge 004A2B9Dh
  loc_004A2B7A: push 0000004Ch
  loc_004A2B7C: push 00419CCCh
  loc_004A2B81: mov edx, var_D8
  loc_004A2B87: push edx
  loc_004A2B88: mov eax, var_C0
  loc_004A2B8E: push eax
  loc_004A2B8F: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2B95: mov var_120, eax
  loc_004A2B9B: jmp 004A2BA7h
  loc_004A2B9D: mov var_120, 00000000h
  loc_004A2BA7: mov var_4, 00000020h
  loc_004A2BAE: push 00000001h
  loc_004A2BB0: mov ecx, var_D8
  loc_004A2BB6: mov edx, [ecx]
  loc_004A2BB8: mov eax, var_D8
  loc_004A2BBE: push eax
  loc_004A2BBF: call [edx+0000005Ch]
  loc_004A2BC2: fnclex
  loc_004A2BC4: mov var_C0, eax
  loc_004A2BCA: cmp var_C0, 00000000h
  loc_004A2BD1: jge 004A2BF6h
  loc_004A2BD3: push 0000005Ch
  loc_004A2BD5: push 00419CCCh
  loc_004A2BDA: mov ecx, var_D8
  loc_004A2BE0: push ecx
  loc_004A2BE1: mov edx, var_C0
  loc_004A2BE7: push edx
  loc_004A2BE8: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2BEE: mov var_124, eax
  loc_004A2BF4: jmp 004A2C00h
  loc_004A2BF6: mov var_124, 00000000h
  loc_004A2C00: mov var_4, 00000022h
  loc_004A2C07: mov var_90, 80020004h
  loc_004A2C11: mov var_98, 0000000Ah
  loc_004A2C1B: mov eax, [004DC138h]
  loc_004A2C20: mov ecx, [eax+0000002Ch]
  loc_004A2C23: mov var_80, ecx
  loc_004A2C26: mov var_88, 00000009h
  loc_004A2C30: push FFFFFFFFh
  loc_004A2C32: push FFFFFFFFh
  loc_004A2C34: push FFFFFFFFh
  loc_004A2C36: mov eax, 00000010h
  loc_004A2C3B: call 0040C690h ; __vbaChkstk
  loc_004A2C40: mov edx, esp
  loc_004A2C42: mov eax, var_98
  loc_004A2C48: mov [edx], eax
  loc_004A2C4A: mov ecx, var_94
  loc_004A2C50: mov [edx+00000004h], ecx
  loc_004A2C53: mov eax, var_90
  loc_004A2C59: mov [edx+00000008h], eax
  loc_004A2C5C: mov ecx, var_8C
  loc_004A2C62: mov [edx+0000000Ch], ecx
  loc_004A2C65: mov eax, 00000010h
  loc_004A2C6A: call 0040C690h ; __vbaChkstk
  loc_004A2C6F: mov edx, esp
  loc_004A2C71: mov eax, var_88
  loc_004A2C77: mov [edx], eax
  loc_004A2C79: mov ecx, var_84
  loc_004A2C7F: mov [edx+00000004h], ecx
  loc_004A2C82: mov eax, var_80
  loc_004A2C85: mov [edx+00000008h], eax
  loc_004A2C88: mov ecx, var_7C
  loc_004A2C8B: mov [edx+0000000Ch], ecx
  loc_004A2C8E: mov edx, var_D8
  loc_004A2C94: mov eax, [edx]
  loc_004A2C96: mov ecx, var_D8
  loc_004A2C9C: push ecx
  loc_004A2C9D: call [eax+000000A0h]
  loc_004A2CA3: fnclex
  loc_004A2CA5: mov var_C0, eax
  loc_004A2CAB: cmp var_C0, 00000000h
  loc_004A2CB2: jge 004A2CDAh
  loc_004A2CB4: push 000000A0h
  loc_004A2CB9: push 00419CCCh
  loc_004A2CBE: mov edx, var_D8
  loc_004A2CC4: push edx
  loc_004A2CC5: mov eax, var_C0
  loc_004A2CCB: push eax
  loc_004A2CCC: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2CD2: mov var_128, eax
  loc_004A2CD8: jmp 004A2CE4h
  loc_004A2CDA: mov var_128, 00000000h
  loc_004A2CE4: mov var_4, 00000024h
  loc_004A2CEB: push 00000000h
  loc_004A2CED: lea ecx, var_D8
  loc_004A2CF3: push ecx
  loc_004A2CF4: call [00401108h] ; __vbaObjSetAddref
  loc_004A2CFA: jmp 004A2EFEh
  loc_004A2CFF: mov var_4, 00000028h
  loc_004A2D06: lea edx, var_30
  loc_004A2D09: push edx
  loc_004A2D0A: mov eax, [004DC138h]
  loc_004A2D0F: mov ecx, [eax+0000002Ch]
  loc_004A2D12: mov edx, [004DC138h]
  loc_004A2D18: mov eax, [edx+0000002Ch]
  loc_004A2D1B: mov edx, [eax]
  loc_004A2D1D: push ecx
  loc_004A2D1E: call [edx+0000004Ch]
  loc_004A2D21: fnclex
  loc_004A2D23: mov var_C0, eax
  loc_004A2D29: cmp var_C0, 00000000h
  loc_004A2D30: jge 004A2D57h
  loc_004A2D32: push 0000004Ch
  loc_004A2D34: push 0041C3F0h
  loc_004A2D39: mov eax, [004DC138h]
  loc_004A2D3E: mov ecx, [eax+0000002Ch]
  loc_004A2D41: push ecx
  loc_004A2D42: mov edx, var_C0
  loc_004A2D48: push edx
  loc_004A2D49: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2D4F: mov var_12C, eax
  loc_004A2D55: jmp 004A2D61h
  loc_004A2D57: mov var_12C, 00000000h
  loc_004A2D61: mov eax, var_30
  loc_004A2D64: mov var_C4, eax
  loc_004A2D6A: mov var_80, 0041D8B8h ; "ID_Rodada"
  loc_004A2D71: mov var_88, 00000008h
  loc_004A2D7B: lea ecx, var_34
  loc_004A2D7E: push ecx
  loc_004A2D7F: mov eax, 00000010h
  loc_004A2D84: call 0040C690h ; __vbaChkstk
  loc_004A2D89: mov edx, esp
  loc_004A2D8B: mov eax, var_88
  loc_004A2D91: mov [edx], eax
  loc_004A2D93: mov ecx, var_84
  loc_004A2D99: mov [edx+00000004h], ecx
  loc_004A2D9C: mov eax, var_80
  loc_004A2D9F: mov [edx+00000008h], eax
  loc_004A2DA2: mov ecx, var_7C
  loc_004A2DA5: mov [edx+0000000Ch], ecx
  loc_004A2DA8: mov edx, var_C4
  loc_004A2DAE: mov eax, [edx]
  loc_004A2DB0: mov ecx, var_C4
  loc_004A2DB6: push ecx
  loc_004A2DB7: call [eax+00000030h]
  loc_004A2DBA: fnclex
  loc_004A2DBC: mov var_C8, eax
  loc_004A2DC2: cmp var_C8, 00000000h
  loc_004A2DC9: jge 004A2DEEh
  loc_004A2DCB: push 00000030h
  loc_004A2DCD: push 0041C520h
  loc_004A2DD2: mov edx, var_C4
  loc_004A2DD8: push edx
  loc_004A2DD9: mov eax, var_C8
  loc_004A2DDF: push eax
  loc_004A2DE0: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2DE6: mov var_130, eax
  loc_004A2DEC: jmp 004A2DF8h
  loc_004A2DEE: mov var_130, 00000000h
  loc_004A2DF8: mov ecx, var_34
  loc_004A2DFB: mov var_CC, ecx
  loc_004A2E01: mov edx, arg_8
  loc_004A2E04: lea ecx, var_98
  loc_004A2E0A: call [0040102Ch] ; __vbaVarVargNofree
  loc_004A2E10: mov edx, eax
  loc_004A2E12: mov eax, 00000010h
  loc_004A2E17: call 0040C690h ; __vbaChkstk
  loc_004A2E1C: mov eax, esp
  loc_004A2E1E: mov ecx, [edx]
  loc_004A2E20: mov [eax], ecx
  loc_004A2E22: mov ecx, [edx+00000004h]
  loc_004A2E25: mov [eax+00000004h], ecx
  loc_004A2E28: mov ecx, [edx+00000008h]
  loc_004A2E2B: mov [eax+00000008h], ecx
  loc_004A2E2E: mov edx, [edx+0000000Ch]
  loc_004A2E31: mov [eax+0000000Ch], edx
  loc_004A2E34: mov eax, var_CC
  loc_004A2E3A: mov ecx, [eax]
  loc_004A2E3C: mov edx, var_CC
  loc_004A2E42: push edx
  loc_004A2E43: call [ecx+0000002Ch]
  loc_004A2E46: fnclex
  loc_004A2E48: mov var_D0, eax
  loc_004A2E4E: cmp var_D0, 00000000h
  loc_004A2E55: jge 004A2E7Ah
  loc_004A2E57: push 0000002Ch
  loc_004A2E59: push 0041C530h
  loc_004A2E5E: mov eax, var_CC
  loc_004A2E64: push eax
  loc_004A2E65: mov ecx, var_D0
  loc_004A2E6B: push ecx
  loc_004A2E6C: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2E72: mov var_134, eax
  loc_004A2E78: jmp 004A2E84h
  loc_004A2E7A: mov var_134, 00000000h
  loc_004A2E84: lea edx, var_34
  loc_004A2E87: push edx
  loc_004A2E88: lea eax, var_30
  loc_004A2E8B: push eax
  loc_004A2E8C: push 00000002h
  loc_004A2E8E: call [00401058h] ; __vbaFreeObjList
  loc_004A2E94: add esp, 0000000Ch
  loc_004A2E97: mov var_4, 0000002Ah
  loc_004A2E9E: push FFFFFFFFh
  loc_004A2EA0: mov ecx, [004DC138h]
  loc_004A2EA6: mov edx, [ecx+00000030h]
  loc_004A2EA9: mov eax, [004DC138h]
  loc_004A2EAE: mov ecx, [eax+00000030h]
  loc_004A2EB1: mov eax, [ecx]
  loc_004A2EB3: push edx
  loc_004A2EB4: call [eax+000000A4h]
  loc_004A2EBA: fnclex
  loc_004A2EBC: mov var_C0, eax
  loc_004A2EC2: cmp var_C0, 00000000h
  loc_004A2EC9: jge 004A2EF4h
  loc_004A2ECB: push 000000A4h
  loc_004A2ED0: push 00419CCCh
  loc_004A2ED5: mov ecx, [004DC138h]
  loc_004A2EDB: mov edx, [ecx+00000030h]
  loc_004A2EDE: push edx
  loc_004A2EDF: mov eax, var_C0
  loc_004A2EE5: push eax
  loc_004A2EE6: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2EEC: mov var_138, eax
  loc_004A2EF2: jmp 004A2EFEh
  loc_004A2EF4: mov var_138, 00000000h
  loc_004A2EFE: mov var_4, 0000002Eh
  loc_004A2F05: lea ecx, var_30
  loc_004A2F08: push ecx
  loc_004A2F09: push FFFFFFFFh
  loc_004A2F0B: mov edx, [004DC138h]
  loc_004A2F11: mov eax, [edx+00000030h]
  loc_004A2F14: mov ecx, [004DC138h]
  loc_004A2F1A: mov edx, [ecx+00000030h]
  loc_004A2F1D: mov ecx, [edx]
  loc_004A2F1F: push eax
  loc_004A2F20: call [ecx+0000013Ch]
  loc_004A2F26: fnclex
  loc_004A2F28: mov var_C0, eax
  loc_004A2F2E: cmp var_C0, 00000000h
  loc_004A2F35: jge 004A2F60h
  loc_004A2F37: push 0000013Ch
  loc_004A2F3C: push 0041D0D8h
  loc_004A2F41: mov edx, [004DC138h]
  loc_004A2F47: mov eax, [edx+00000030h]
  loc_004A2F4A: push eax
  loc_004A2F4B: mov ecx, var_C0
  loc_004A2F51: push ecx
  loc_004A2F52: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A2F58: mov var_13C, eax
  loc_004A2F5E: jmp 004A2F6Ah
  loc_004A2F60: mov var_13C, 00000000h
  loc_004A2F6A: push 00419CBCh
  loc_004A2F6F: mov edx, var_30
  loc_004A2F72: push edx
  loc_004A2F73: call [0040135Ch] ; __vbaCastObj
  loc_004A2F79: push eax
  loc_004A2F7A: lea eax, var_24
  loc_004A2F7D: push eax
  loc_004A2F7E: call [004010FCh] ; __vbaObjSet
  loc_004A2F84: lea ecx, var_30
  loc_004A2F87: call [004013ACh] ; __vbaFreeObj
  loc_004A2F8D: jmp 004A318Fh
  loc_004A2F92: mov var_4, 00000031h
  loc_004A2F99: mov edx, 0041DD38h ; "rsPausa"
  loc_004A2F9E: lea ecx, var_2C
  loc_004A2FA1: call [004012B8h] ; __vbaStrCopy
  loc_004A2FA7: mov edx, 00418534h ; "qryBINGO"
  loc_004A2FAC: lea ecx, var_28
  loc_004A2FAF: call [004012B8h] ; __vbaStrCopy
  loc_004A2FB5: lea ecx, var_2C
  loc_004A2FB8: push ecx
  loc_004A2FB9: lea edx, var_28
  loc_004A2FBC: push edx
  loc_004A2FBD: call 004D89D0h
  loc_004A2FC2: mov var_DC, eax
  loc_004A2FC8: lea eax, var_2C
  loc_004A2FCB: push eax
  loc_004A2FCC: lea ecx, var_28
  loc_004A2FCF: push ecx
  loc_004A2FD0: push 00000002h
  loc_004A2FD2: call [004012C8h] ; __vbaFreeStrList
  loc_004A2FD8: add esp, 0000000Ch
  loc_004A2FDB: mov edx, var_DC
  loc_004A2FE1: mov var_140, edx
  loc_004A2FE7: cmp var_140, 00000003h
  loc_004A2FEE: jz 004A3014h
  loc_004A2FF0: cmp var_140, 00000004h
  loc_004A2FF7: jz 004A316Fh
  loc_004A2FFD: cmp var_140, 00000005h
  loc_004A3004: jz 004A3180h
  loc_004A300A: jmp 004A318Fh
  loc_004A300F: jmp 004A318Fh
  loc_004A3014: mov var_4, 00000033h
  loc_004A301B: call [004012DCh] ; rtcErrObj
  loc_004A3021: push eax
  loc_004A3022: lea eax, var_34
  loc_004A3025: push eax
  loc_004A3026: call [004010FCh] ; __vbaObjSet
  loc_004A302C: mov var_C8, eax
  loc_004A3032: mov var_70, 80020004h
  loc_004A3039: mov var_78, 0000000Ah
  loc_004A3040: mov var_60, 80020004h
  loc_004A3047: mov var_68, 0000000Ah
  loc_004A304E: mov var_50, 80020004h
  loc_004A3055: mov var_58, 0000000Ah
  loc_004A305C: mov var_40, 80020004h
  loc_004A3063: mov var_48, 0000000Ah
  loc_004A306A: call [004012DCh] ; rtcErrObj
  loc_004A3070: push eax
  loc_004A3071: lea ecx, var_30
  loc_004A3074: push ecx
  loc_004A3075: call [004010FCh] ; __vbaObjSet
  loc_004A307B: mov var_C0, eax
  loc_004A3081: lea edx, var_BC
  loc_004A3087: push edx
  loc_004A3088: mov eax, var_C0
  loc_004A308E: mov ecx, [eax]
  loc_004A3090: mov edx, var_C0
  loc_004A3096: push edx
  loc_004A3097: call [ecx+0000001Ch]
  loc_004A309A: fnclex
  loc_004A309C: mov var_C4, eax
  loc_004A30A2: cmp var_C4, 00000000h
  loc_004A30A9: jge 004A30CEh
  loc_004A30AB: push 0000001Ch
  loc_004A30AD: push 004188D4h
  loc_004A30B2: mov eax, var_C0
  loc_004A30B8: push eax
  loc_004A30B9: mov ecx, var_C4
  loc_004A30BF: push ecx
  loc_004A30C0: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A30C6: mov var_144, eax
  loc_004A30CC: jmp 004A30D8h
  loc_004A30CE: mov var_144, 00000000h
  loc_004A30D8: lea edx, var_78
  loc_004A30DB: push edx
  loc_004A30DC: lea eax, var_68
  loc_004A30DF: push eax
  loc_004A30E0: lea ecx, var_58
  loc_004A30E3: push ecx
  loc_004A30E4: lea edx, var_48
  loc_004A30E7: push edx
  loc_004A30E8: mov eax, var_BC
  loc_004A30EE: push eax
  loc_004A30EF: mov ecx, var_C8
  loc_004A30F5: mov edx, [ecx]
  loc_004A30F7: mov eax, var_C8
  loc_004A30FD: push eax
  loc_004A30FE: call [edx+00000044h]
  loc_004A3101: fnclex
  loc_004A3103: mov var_CC, eax
  loc_004A3109: cmp var_CC, 00000000h
  loc_004A3110: jge 004A3135h
  loc_004A3112: push 00000044h
  loc_004A3114: push 004188D4h
  loc_004A3119: mov ecx, var_C8
  loc_004A311F: push ecx
  loc_004A3120: mov edx, var_CC
  loc_004A3126: push edx
  loc_004A3127: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A312D: mov var_148, eax
  loc_004A3133: jmp 004A313Fh
  loc_004A3135: mov var_148, 00000000h
  loc_004A313F: lea eax, var_34
  loc_004A3142: push eax
  loc_004A3143: lea ecx, var_30
  loc_004A3146: push ecx
  loc_004A3147: push 00000002h
  loc_004A3149: call [00401058h] ; __vbaFreeObjList
  loc_004A314F: add esp, 0000000Ch
  loc_004A3152: lea edx, var_78
  loc_004A3155: push edx
  loc_004A3156: lea eax, var_68
  loc_004A3159: push eax
  loc_004A315A: lea ecx, var_58
  loc_004A315D: push ecx
  loc_004A315E: lea edx, var_48
  loc_004A3161: push edx
  loc_004A3162: push 00000004h
  loc_004A3164: call [0040104Ch] ; __vbaFreeVarList
  loc_004A316A: add esp, 00000014h
  loc_004A316D: jmp 004A318Fh
  loc_004A316F: mov var_4, 00000035h
  loc_004A3176: push FFFFFFFEh
  loc_004A3178: call [0040107Ch] ; __vbaResume
  loc_004A317E: jmp 004A318Fh
  loc_004A3180: mov var_4, 00000037h
  loc_004A3187: push FFFFFFFFh
  loc_004A3189: call [0040107Ch] ; __vbaResume
  loc_004A318F: call [004010E0h] ; __vbaExitProc
  loc_004A3195: push 004A320Fh
  loc_004A319A: jmp 004A31F5h
  loc_004A319C: mov eax, var_10
  loc_004A319F: and eax, 00000004h
  loc_004A31A2: test eax, eax
  loc_004A31A4: jz 004A31AFh
  loc_004A31A6: lea ecx, var_24
  loc_004A31A9: call [004013ACh] ; __vbaFreeObj
  loc_004A31AF: lea ecx, var_2C
  loc_004A31B2: push ecx
  loc_004A31B3: lea edx, var_28
  loc_004A31B6: push edx
  loc_004A31B7: push 00000002h
  loc_004A31B9: call [004012C8h] ; __vbaFreeStrList
  loc_004A31BF: add esp, 0000000Ch
  loc_004A31C2: lea eax, var_38
  loc_004A31C5: push eax
  loc_004A31C6: lea ecx, var_34
  loc_004A31C9: push ecx
  loc_004A31CA: lea edx, var_30
  loc_004A31CD: push edx
  loc_004A31CE: push 00000003h
  loc_004A31D0: call [00401058h] ; __vbaFreeObjList
  loc_004A31D6: add esp, 00000010h
  loc_004A31D9: lea eax, var_78
  loc_004A31DC: push eax
  loc_004A31DD: lea ecx, var_68
  loc_004A31E0: push ecx
  loc_004A31E1: lea edx, var_58
  loc_004A31E4: push edx
  loc_004A31E5: lea eax, var_48
  loc_004A31E8: push eax
  loc_004A31E9: push 00000004h
  loc_004A31EB: call [0040104Ch] ; __vbaFreeVarList
  loc_004A31F1: add esp, 00000014h
  loc_004A31F4: ret
  loc_004A31F5: lea ecx, var_D8
  loc_004A31FB: push ecx
  loc_004A31FC: lea edx, var_D4
  loc_004A3202: push edx
  loc_004A3203: push 00000002h
  loc_004A3205: call [00401058h] ; __vbaFreeObjList
  loc_004A320B: add esp, 0000000Ch
  loc_004A320E: ret
  loc_004A320F: mov eax, var_24
  loc_004A3212: mov ecx, var_20
  loc_004A3215: mov fs:[00000000h], ecx
  loc_004A321C: pop edi
  loc_004A321D: pop esi
  loc_004A321E: pop ebx
  loc_004A321F: mov esp, ebp
  loc_004A3221: pop ebp
  loc_004A3222: retn 0004h
End Sub

Private Sub Proc_11_4_4A3230() '4A3230
  loc_004A3230: push ebp
  loc_004A3231: mov ebp, esp
  loc_004A3233: sub esp, 00000018h
  loc_004A3236: push 0040C696h ; __vbaExceptHandler
  loc_004A323B: mov eax, fs:[00000000h]
  loc_004A3241: push eax
  loc_004A3242: mov fs:[00000000h], esp
  loc_004A3249: mov eax, 00000128h
  loc_004A324E: call 0040C690h ; __vbaChkstk
  loc_004A3253: push ebx
  loc_004A3254: push esi
  loc_004A3255: push edi
  loc_004A3256: mov var_18, esp
  loc_004A3259: mov var_14, 00405B58h
  loc_004A3260: mov var_10, 00000000h
  loc_004A3267: mov var_C, 00000000h
  loc_004A326E: mov var_4, 00000001h
  loc_004A3275: mov var_4, 00000002h
  loc_004A327C: push 00000001h
  loc_004A327E: call [004010F8h] ; __vbaOnError
  loc_004A3284: mov var_4, 00000005h
  loc_004A328B: push 00000000h
  loc_004A328D: mov eax, [004DC138h]
  loc_004A3292: mov ecx, [eax+00000034h]
  loc_004A3295: push ecx
  loc_004A3296: call [00401200h] ; __vbaObjIs
  loc_004A329C: movsx edx, ax
  loc_004A329F: test edx, edx
  loc_004A32A1: jz 004A383Bh
  loc_004A32A7: mov var_4, 00000007h
  loc_004A32AE: push 0041C3E0h
  loc_004A32B3: call [004011ECh] ; __vbaNew
  loc_004A32B9: push eax
  loc_004A32BA: lea eax, var_2C
  loc_004A32BD: push eax
  loc_004A32BE: call [004010FCh] ; __vbaObjSet
  loc_004A32C4: push eax
  loc_004A32C5: mov ecx, [004DC138h]
  loc_004A32CB: add ecx, 00000034h
  loc_004A32CE: push ecx
  loc_004A32CF: call [00401108h] ; __vbaObjSetAddref
  loc_004A32D5: lea ecx, var_2C
  loc_004A32D8: call [004013ACh] ; __vbaFreeObj
  loc_004A32DE: mov var_4, 00000009h
  loc_004A32E5: mov edx, [004DC138h]
  loc_004A32EB: mov eax, [edx+00000034h]
  loc_004A32EE: push eax
  loc_004A32EF: lea ecx, var_D0
  loc_004A32F5: push ecx
  loc_004A32F6: call [00401108h] ; __vbaObjSetAddref
  loc_004A32FC: mov var_4, 0000000Bh
  loc_004A3303: cmp [004DC0A8h], 00000000h
  loc_004A330A: jnz 004A3328h
  loc_004A330C: push 004DC0A8h
  loc_004A3311: push 00419654h
  loc_004A3316: call [0040129Ch] ; __vbaNew2
  loc_004A331C: mov var_F8, 004DC0A8h
  loc_004A3326: jmp 004A3332h
  loc_004A3328: mov var_F8, 004DC0A8h
  loc_004A3332: mov edx, var_F8
  loc_004A3338: mov eax, [edx]
  loc_004A333A: mov var_7C, eax
  loc_004A333D: mov var_84, 00000009h
  loc_004A3347: mov eax, 00000010h
  loc_004A334C: call 0040C690h ; __vbaChkstk
  loc_004A3351: mov ecx, esp
  loc_004A3353: mov edx, var_84
  loc_004A3359: mov [ecx], edx
  loc_004A335B: mov eax, var_80
  loc_004A335E: mov [ecx+00000004h], eax
  loc_004A3361: mov edx, var_7C
  loc_004A3364: mov [ecx+00000008h], edx
  loc_004A3367: mov eax, var_78
  loc_004A336A: mov [ecx+0000000Ch], eax
  loc_004A336D: mov ecx, var_D0
  loc_004A3373: mov edx, [ecx]
  loc_004A3375: mov eax, var_D0
  loc_004A337B: push eax
  loc_004A337C: call [edx+00000028h]
  loc_004A337F: fnclex
  loc_004A3381: mov var_BC, eax
  loc_004A3387: cmp var_BC, 00000000h
  loc_004A338E: jge 004A33B3h
  loc_004A3390: push 00000028h
  loc_004A3392: push 0041C3F0h
  loc_004A3397: mov ecx, var_D0
  loc_004A339D: push ecx
  loc_004A339E: mov edx, var_BC
  loc_004A33A4: push edx
  loc_004A33A5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A33AB: mov var_FC, eax
  loc_004A33B1: jmp 004A33BDh
  loc_004A33B3: mov var_FC, 00000000h
  loc_004A33BD: mov var_4, 0000000Dh
  loc_004A33C4: push 00000001h
  loc_004A33C6: mov eax, var_D0
  loc_004A33CC: mov ecx, [eax]
  loc_004A33CE: mov edx, var_D0
  loc_004A33D4: push edx
  loc_004A33D5: call [ecx+00000050h]
  loc_004A33D8: fnclex
  loc_004A33DA: mov var_BC, eax
  loc_004A33E0: cmp var_BC, 00000000h
  loc_004A33E7: jge 004A340Ch
  loc_004A33E9: push 00000050h
  loc_004A33EB: push 0041C3F0h
  loc_004A33F0: mov eax, var_D0
  loc_004A33F6: push eax
  loc_004A33F7: mov ecx, var_BC
  loc_004A33FD: push ecx
  loc_004A33FE: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A3404: mov var_100, eax
  loc_004A340A: jmp 004A3416h
  loc_004A340C: mov var_100, 00000000h
  loc_004A3416: mov var_4, 0000000Fh
  loc_004A341D: push 0041DF0Ch ; "UPDATE Programacao SET Situacao = ? WHERE Data = ?"
  loc_004A3422: mov edx, var_D0
  loc_004A3428: mov eax, [edx]
  loc_004A342A: mov ecx, var_D0
  loc_004A3430: push ecx
  loc_004A3431: call [eax+00000030h]
  loc_004A3434: fnclex
  loc_004A3436: mov var_BC, eax
  loc_004A343C: cmp var_BC, 00000000h
  loc_004A3443: jge 004A3468h
  loc_004A3445: push 00000030h
  loc_004A3447: push 0041C3F0h
  loc_004A344C: mov edx, var_D0
  loc_004A3452: push edx
  loc_004A3453: mov eax, var_BC
  loc_004A3459: push eax
  loc_004A345A: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A3460: mov var_104, eax
  loc_004A3466: jmp 004A3472h
  loc_004A3468: mov var_104, 00000000h
  loc_004A3472: mov var_4, 00000011h
  loc_004A3479: lea ecx, var_30
  loc_004A347C: push ecx
  loc_004A347D: mov edx, var_D0
  loc_004A3483: mov eax, [edx]
  loc_004A3485: mov ecx, var_D0
  loc_004A348B: push ecx
  loc_004A348C: call [eax+0000004Ch]
  loc_004A348F: fnclex
  loc_004A3491: mov var_C0, eax
  loc_004A3497: cmp var_C0, 00000000h
  loc_004A349E: jge 004A34C3h
  loc_004A34A0: push 0000004Ch
  loc_004A34A2: push 0041C3F0h
  loc_004A34A7: mov edx, var_D0
  loc_004A34AD: push edx
  loc_004A34AE: mov eax, var_C0
  loc_004A34B4: push eax
  loc_004A34B5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A34BB: mov var_108, eax
  loc_004A34C1: jmp 004A34CDh
  loc_004A34C3: mov var_108, 00000000h
  loc_004A34CD: mov ecx, var_30
  loc_004A34D0: mov var_C4, ecx
  loc_004A34D6: mov edx, arg_C
  loc_004A34D9: mov ax, [edx]
  loc_004A34DC: mov var_7C, ax
  loc_004A34E0: mov var_84, 00000002h
  loc_004A34EA: lea ecx, var_2C
  loc_004A34ED: push ecx
  loc_004A34EE: mov eax, 00000010h
  loc_004A34F3: call 0040C690h ; __vbaChkstk
  loc_004A34F8: mov edx, esp
  loc_004A34FA: mov eax, var_84
  loc_004A3500: mov [edx], eax
  loc_004A3502: mov ecx, var_80
  loc_004A3505: mov [edx+00000004h], ecx
  loc_004A3508: mov eax, var_7C
  loc_004A350B: mov [edx+00000008h], eax
  loc_004A350E: mov ecx, var_78
  loc_004A3511: mov [edx+0000000Ch], ecx
  loc_004A3514: push 00000000h
  loc_004A3516: push 00000001h
  loc_004A3518: push 00000010h
  loc_004A351A: push 0041D0FCh ; "Situacao"
  loc_004A351F: mov edx, var_D0
  loc_004A3525: mov eax, [edx]
  loc_004A3527: mov ecx, var_D0
  loc_004A352D: push ecx
  loc_004A352E: call [eax+00000048h]
  loc_004A3531: fnclex
  loc_004A3533: mov var_BC, eax
  loc_004A3539: cmp var_BC, 00000000h
  loc_004A3540: jge 004A3565h
  loc_004A3542: push 00000048h
  loc_004A3544: push 0041C3F0h
  loc_004A3549: mov edx, var_D0
  loc_004A354F: push edx
  loc_004A3550: mov eax, var_BC
  loc_004A3556: push eax
  loc_004A3557: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A355D: mov var_10C, eax
  loc_004A3563: jmp 004A356Fh
  loc_004A3565: mov var_10C, 00000000h
  loc_004A356F: mov ecx, var_2C
  loc_004A3572: mov var_F0, ecx
  loc_004A3578: mov var_2C, 00000000h
  loc_004A357F: mov edx, var_F0
  loc_004A3585: push edx
  loc_004A3586: lea eax, var_34
  loc_004A3589: push eax
  loc_004A358A: call [004010FCh] ; __vbaObjSet
  loc_004A3590: push eax
  loc_004A3591: mov ecx, var_C4
  loc_004A3597: mov edx, [ecx]
  loc_004A3599: mov eax, var_C4
  loc_004A359F: push eax
  loc_004A35A0: call [edx+00000028h]
  loc_004A35A3: fnclex
  loc_004A35A5: mov var_C8, eax
  loc_004A35AB: cmp var_C8, 00000000h
  loc_004A35B2: jge 004A35D7h
  loc_004A35B4: push 00000028h
  loc_004A35B6: push 0041C510h
  loc_004A35BB: mov ecx, var_C4
  loc_004A35C1: push ecx
  loc_004A35C2: mov edx, var_C8
  loc_004A35C8: push edx
  loc_004A35C9: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A35CF: mov var_110, eax
  loc_004A35D5: jmp 004A35E1h
  loc_004A35D7: mov var_110, 00000000h
  loc_004A35E1: lea eax, var_30
  loc_004A35E4: push eax
  loc_004A35E5: lea ecx, var_34
  loc_004A35E8: push ecx
  loc_004A35E9: push 00000002h
  loc_004A35EB: call [00401058h] ; __vbaFreeObjList
  loc_004A35F1: add esp, 0000000Ch
  loc_004A35F4: mov var_4, 00000013h
  loc_004A35FB: lea edx, var_30
  loc_004A35FE: push edx
  loc_004A35FF: mov eax, var_D0
  loc_004A3605: mov ecx, [eax]
  loc_004A3607: mov edx, var_D0
  loc_004A360D: push edx
  loc_004A360E: call [ecx+0000004Ch]
  loc_004A3611: fnclex
  loc_004A3613: mov var_C0, eax
  loc_004A3619: cmp var_C0, 00000000h
  loc_004A3620: jge 004A3645h
  loc_004A3622: push 0000004Ch
  loc_004A3624: push 0041C3F0h
  loc_004A3629: mov eax, var_D0
  loc_004A362F: push eax
  loc_004A3630: mov ecx, var_C0
  loc_004A3636: push ecx
  loc_004A3637: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A363D: mov var_114, eax
  loc_004A3643: jmp 004A364Fh
  loc_004A3645: mov var_114, 00000000h
  loc_004A364F: mov edx, var_30
  loc_004A3652: mov var_C4, edx
  loc_004A3658: mov eax, arg_8
  loc_004A365B: mov ecx, [eax]
  loc_004A365D: mov var_7C, ecx
  loc_004A3660: mov edx, [eax+00000004h]
  loc_004A3663: mov var_78, edx
  loc_004A3666: mov var_84, 00000007h
  loc_004A3670: lea eax, var_2C
  loc_004A3673: push eax
  loc_004A3674: mov eax, 00000010h
  loc_004A3679: call 0040C690h ; __vbaChkstk
  loc_004A367E: mov ecx, esp
  loc_004A3680: mov edx, var_84
  loc_004A3686: mov [ecx], edx
  loc_004A3688: mov eax, var_80
  loc_004A368B: mov [ecx+00000004h], eax
  loc_004A368E: mov edx, var_7C
  loc_004A3691: mov [ecx+00000008h], edx
  loc_004A3694: mov eax, var_78
  loc_004A3697: mov [ecx+0000000Ch], eax
  loc_004A369A: push 00000000h
  loc_004A369C: push 00000001h
  loc_004A369E: push 00000007h
  loc_004A36A0: push 0041C864h ; "Data"
  loc_004A36A5: mov ecx, var_D0
  loc_004A36AB: mov edx, [ecx]
  loc_004A36AD: mov eax, var_D0
  loc_004A36B3: push eax
  loc_004A36B4: call [edx+00000048h]
  loc_004A36B7: fnclex
  loc_004A36B9: mov var_BC, eax
  loc_004A36BF: cmp var_BC, 00000000h
  loc_004A36C6: jge 004A36EBh
  loc_004A36C8: push 00000048h
  loc_004A36CA: push 0041C3F0h
  loc_004A36CF: mov ecx, var_D0
  loc_004A36D5: push ecx
  loc_004A36D6: mov edx, var_BC
  loc_004A36DC: push edx
  loc_004A36DD: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A36E3: mov var_118, eax
  loc_004A36E9: jmp 004A36F5h
  loc_004A36EB: mov var_118, 00000000h
  loc_004A36F5: mov eax, var_2C
  loc_004A36F8: mov var_F4, eax
  loc_004A36FE: mov var_2C, 00000000h
  loc_004A3705: mov ecx, var_F4
  loc_004A370B: push ecx
  loc_004A370C: lea edx, var_34
  loc_004A370F: push edx
  loc_004A3710: call [004010FCh] ; __vbaObjSet
  loc_004A3716: push eax
  loc_004A3717: mov eax, var_C4
  loc_004A371D: mov ecx, [eax]
  loc_004A371F: mov edx, var_C4
  loc_004A3725: push edx
  loc_004A3726: call [ecx+00000028h]
  loc_004A3729: fnclex
  loc_004A372B: mov var_C8, eax
  loc_004A3731: cmp var_C8, 00000000h
  loc_004A3738: jge 004A375Dh
  loc_004A373A: push 00000028h
  loc_004A373C: push 0041C510h
  loc_004A3741: mov eax, var_C4
  loc_004A3747: push eax
  loc_004A3748: mov ecx, var_C8
  loc_004A374E: push ecx
  loc_004A374F: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A3755: mov var_11C, eax
  loc_004A375B: jmp 004A3767h
  loc_004A375D: mov var_11C, 00000000h
  loc_004A3767: lea edx, var_30
  loc_004A376A: push edx
  loc_004A376B: lea eax, var_34
  loc_004A376E: push eax
  loc_004A376F: push 00000002h
  loc_004A3771: call [00401058h] ; __vbaFreeObjList
  loc_004A3777: add esp, 0000000Ch
  loc_004A377A: mov var_4, 00000015h
  loc_004A3781: mov var_4C, 80020004h
  loc_004A3788: mov var_54, 0000000Ah
  loc_004A378F: mov var_3C, 80020004h
  loc_004A3796: mov var_44, 0000000Ah
  loc_004A379D: lea ecx, var_44
  loc_004A37A0: call [00401310h] ; __vbaFreeVarg
  loc_004A37A6: lea ecx, var_2C
  loc_004A37A9: push ecx
  loc_004A37AA: push FFFFFFFFh
  loc_004A37AC: lea edx, var_54
  loc_004A37AF: push edx
  loc_004A37B0: lea eax, var_44
  loc_004A37B3: push eax
  loc_004A37B4: mov ecx, var_D0
  loc_004A37BA: mov edx, [ecx]
  loc_004A37BC: mov eax, var_D0
  loc_004A37C2: push eax
  loc_004A37C3: call [edx+00000044h]
  loc_004A37C6: fnclex
  loc_004A37C8: mov var_BC, eax
  loc_004A37CE: cmp var_BC, 00000000h
  loc_004A37D5: jge 004A37FAh
  loc_004A37D7: push 00000044h
  loc_004A37D9: push 0041C3F0h
  loc_004A37DE: mov ecx, var_D0
  loc_004A37E4: push ecx
  loc_004A37E5: mov edx, var_BC
  loc_004A37EB: push edx
  loc_004A37EC: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A37F2: mov var_120, eax
  loc_004A37F8: jmp 004A3804h
  loc_004A37FA: mov var_120, 00000000h
  loc_004A3804: lea ecx, var_2C
  loc_004A3807: call [004013ACh] ; __vbaFreeObj
  loc_004A380D: lea eax, var_54
  loc_004A3810: push eax
  loc_004A3811: lea ecx, var_44
  loc_004A3814: push ecx
  loc_004A3815: push 00000002h
  loc_004A3817: call [0040104Ch] ; __vbaFreeVarList
  loc_004A381D: add esp, 0000000Ch
  loc_004A3820: mov var_4, 00000017h
  loc_004A3827: push 00000000h
  loc_004A3829: lea edx, var_D0
  loc_004A382F: push edx
  loc_004A3830: call [00401108h] ; __vbaObjSetAddref
  loc_004A3836: jmp 004A3C5Dh
  loc_004A383B: mov var_4, 0000001Bh
  loc_004A3842: mov eax, [004DC138h]
  loc_004A3847: mov ecx, [eax+00000034h]
  loc_004A384A: push ecx
  loc_004A384B: lea edx, var_D4
  loc_004A3851: push edx
  loc_004A3852: call [00401108h] ; __vbaObjSetAddref
  loc_004A3858: mov var_4, 0000001Dh
  loc_004A385F: lea eax, var_2C
  loc_004A3862: push eax
  loc_004A3863: mov ecx, var_D4
  loc_004A3869: mov edx, [ecx]
  loc_004A386B: mov eax, var_D4
  loc_004A3871: push eax
  loc_004A3872: call [edx+0000004Ch]
  loc_004A3875: fnclex
  loc_004A3877: mov var_BC, eax
  loc_004A387D: cmp var_BC, 00000000h
  loc_004A3884: jge 004A38A9h
  loc_004A3886: push 0000004Ch
  loc_004A3888: push 0041C3F0h
  loc_004A388D: mov ecx, var_D4
  loc_004A3893: push ecx
  loc_004A3894: mov edx, var_BC
  loc_004A389A: push edx
  loc_004A389B: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A38A1: mov var_124, eax
  loc_004A38A7: jmp 004A38B3h
  loc_004A38A9: mov var_124, 00000000h
  loc_004A38B3: mov eax, var_2C
  loc_004A38B6: mov var_C0, eax
  loc_004A38BC: mov var_7C, 0041C864h ; "Data"
  loc_004A38C3: mov var_84, 00000008h
  loc_004A38CD: lea ecx, var_30
  loc_004A38D0: push ecx
  loc_004A38D1: mov eax, 00000010h
  loc_004A38D6: call 0040C690h ; __vbaChkstk
  loc_004A38DB: mov edx, esp
  loc_004A38DD: mov eax, var_84
  loc_004A38E3: mov [edx], eax
  loc_004A38E5: mov ecx, var_80
  loc_004A38E8: mov [edx+00000004h], ecx
  loc_004A38EB: mov eax, var_7C
  loc_004A38EE: mov [edx+00000008h], eax
  loc_004A38F1: mov ecx, var_78
  loc_004A38F4: mov [edx+0000000Ch], ecx
  loc_004A38F7: mov edx, var_C0
  loc_004A38FD: mov eax, [edx]
  loc_004A38FF: mov ecx, var_C0
  loc_004A3905: push ecx
  loc_004A3906: call [eax+00000030h]
  loc_004A3909: fnclex
  loc_004A390B: mov var_C4, eax
  loc_004A3911: cmp var_C4, 00000000h
  loc_004A3918: jge 004A393Dh
  loc_004A391A: push 00000030h
  loc_004A391C: push 0041C520h
  loc_004A3921: mov edx, var_C0
  loc_004A3927: push edx
  loc_004A3928: mov eax, var_C4
  loc_004A392E: push eax
  loc_004A392F: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A3935: mov var_128, eax
  loc_004A393B: jmp 004A3947h
  loc_004A393D: mov var_128, 00000000h
  loc_004A3947: mov ecx, var_30
  loc_004A394A: mov var_C8, ecx
  loc_004A3950: mov edx, arg_8
  loc_004A3953: mov eax, [edx]
  loc_004A3955: mov var_8C, eax
  loc_004A395B: mov ecx, [edx+00000004h]
  loc_004A395E: mov var_88, ecx
  loc_004A3964: mov var_94, 00000007h
  loc_004A396E: mov eax, 00000010h
  loc_004A3973: call 0040C690h ; __vbaChkstk
  loc_004A3978: mov edx, esp
  loc_004A397A: mov eax, var_94
  loc_004A3980: mov [edx], eax
  loc_004A3982: mov ecx, var_90
  loc_004A3988: mov [edx+00000004h], ecx
  loc_004A398B: mov eax, var_8C
  loc_004A3991: mov [edx+00000008h], eax
  loc_004A3994: mov ecx, var_88
  loc_004A399A: mov [edx+0000000Ch], ecx
  loc_004A399D: mov edx, var_C8
  loc_004A39A3: mov eax, [edx]
  loc_004A39A5: mov ecx, var_C8
  loc_004A39AB: push ecx
  loc_004A39AC: call [eax+0000002Ch]
  loc_004A39AF: fnclex
  loc_004A39B1: mov var_CC, eax
  loc_004A39B7: cmp var_CC, 00000000h
  loc_004A39BE: jge 004A39E3h
  loc_004A39C0: push 0000002Ch
  loc_004A39C2: push 0041C530h
  loc_004A39C7: mov edx, var_C8
  loc_004A39CD: push edx
  loc_004A39CE: mov eax, var_CC
  loc_004A39D4: push eax
  loc_004A39D5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A39DB: mov var_12C, eax
  loc_004A39E1: jmp 004A39EDh
  loc_004A39E3: mov var_12C, 00000000h
  loc_004A39ED: lea ecx, var_30
  loc_004A39F0: push ecx
  loc_004A39F1: lea edx, var_2C
  loc_004A39F4: push edx
  loc_004A39F5: push 00000002h
  loc_004A39F7: call [00401058h] ; __vbaFreeObjList
  loc_004A39FD: add esp, 0000000Ch
  loc_004A3A00: mov var_4, 0000001Fh
  loc_004A3A07: lea eax, var_2C
  loc_004A3A0A: push eax
  loc_004A3A0B: mov ecx, var_D4
  loc_004A3A11: mov edx, [ecx]
  loc_004A3A13: mov eax, var_D4
  loc_004A3A19: push eax
  loc_004A3A1A: call [edx+0000004Ch]
  loc_004A3A1D: fnclex
  loc_004A3A1F: mov var_BC, eax
  loc_004A3A25: cmp var_BC, 00000000h
  loc_004A3A2C: jge 004A3A51h
  loc_004A3A2E: push 0000004Ch
  loc_004A3A30: push 0041C3F0h
  loc_004A3A35: mov ecx, var_D4
  loc_004A3A3B: push ecx
  loc_004A3A3C: mov edx, var_BC
  loc_004A3A42: push edx
  loc_004A3A43: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A3A49: mov var_130, eax
  loc_004A3A4F: jmp 004A3A5Bh
  loc_004A3A51: mov var_130, 00000000h
  loc_004A3A5B: mov eax, var_2C
  loc_004A3A5E: mov var_C0, eax
  loc_004A3A64: mov var_7C, 0041D0FCh ; "Situacao"
  loc_004A3A6B: mov var_84, 00000008h
  loc_004A3A75: lea ecx, var_30
  loc_004A3A78: push ecx
  loc_004A3A79: mov eax, 00000010h
  loc_004A3A7E: call 0040C690h ; __vbaChkstk
  loc_004A3A83: mov edx, esp
  loc_004A3A85: mov eax, var_84
  loc_004A3A8B: mov [edx], eax
  loc_004A3A8D: mov ecx, var_80
  loc_004A3A90: mov [edx+00000004h], ecx
  loc_004A3A93: mov eax, var_7C
  loc_004A3A96: mov [edx+00000008h], eax
  loc_004A3A99: mov ecx, var_78
  loc_004A3A9C: mov [edx+0000000Ch], ecx
  loc_004A3A9F: mov edx, var_C0
  loc_004A3AA5: mov eax, [edx]
  loc_004A3AA7: mov ecx, var_C0
  loc_004A3AAD: push ecx
  loc_004A3AAE: call [eax+00000030h]
  loc_004A3AB1: fnclex
  loc_004A3AB3: mov var_C4, eax
  loc_004A3AB9: cmp var_C4, 00000000h
  loc_004A3AC0: jge 004A3AE5h
  loc_004A3AC2: push 00000030h
  loc_004A3AC4: push 0041C520h
  loc_004A3AC9: mov edx, var_C0
  loc_004A3ACF: push edx
  loc_004A3AD0: mov eax, var_C4
  loc_004A3AD6: push eax
  loc_004A3AD7: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A3ADD: mov var_134, eax
  loc_004A3AE3: jmp 004A3AEFh
  loc_004A3AE5: mov var_134, 00000000h
  loc_004A3AEF: mov ecx, var_30
  loc_004A3AF2: mov var_C8, ecx
  loc_004A3AF8: mov edx, arg_C
  loc_004A3AFB: mov ax, [edx]
  loc_004A3AFE: mov var_8C, ax
  loc_004A3B05: mov var_94, 00000002h
  loc_004A3B0F: mov eax, 00000010h
  loc_004A3B14: call 0040C690h ; __vbaChkstk
  loc_004A3B19: mov ecx, esp
  loc_004A3B1B: mov edx, var_94
  loc_004A3B21: mov [ecx], edx
  loc_004A3B23: mov eax, var_90
  loc_004A3B29: mov [ecx+00000004h], eax
  loc_004A3B2C: mov edx, var_8C
  loc_004A3B32: mov [ecx+00000008h], edx
  loc_004A3B35: mov eax, var_88
  loc_004A3B3B: mov [ecx+0000000Ch], eax
  loc_004A3B3E: mov ecx, var_C8
  loc_004A3B44: mov edx, [ecx]
  loc_004A3B46: mov eax, var_C8
  loc_004A3B4C: push eax
  loc_004A3B4D: call [edx+0000002Ch]
  loc_004A3B50: fnclex
  loc_004A3B52: mov var_CC, eax
  loc_004A3B58: cmp var_CC, 00000000h
  loc_004A3B5F: jge 004A3B84h
  loc_004A3B61: push 0000002Ch
  loc_004A3B63: push 0041C530h
  loc_004A3B68: mov ecx, var_C8
  loc_004A3B6E: push ecx
  loc_004A3B6F: mov edx, var_CC
  loc_004A3B75: push edx
  loc_004A3B76: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A3B7C: mov var_138, eax
  loc_004A3B82: jmp 004A3B8Eh
  loc_004A3B84: mov var_138, 00000000h
  loc_004A3B8E: lea eax, var_30
  loc_004A3B91: push eax
  loc_004A3B92: lea ecx, var_2C
  loc_004A3B95: push ecx
  loc_004A3B96: push 00000002h
  loc_004A3B98: call [00401058h] ; __vbaFreeObjList
  loc_004A3B9E: add esp, 0000000Ch
  loc_004A3BA1: mov var_4, 00000021h
  loc_004A3BA8: mov var_4C, 80020004h
  loc_004A3BAF: mov var_54, 0000000Ah
  loc_004A3BB6: mov var_3C, 80020004h
  loc_004A3BBD: mov var_44, 0000000Ah
  loc_004A3BC4: lea ecx, var_44
  loc_004A3BC7: call [00401310h] ; __vbaFreeVarg
  loc_004A3BCD: lea edx, var_2C
  loc_004A3BD0: push edx
  loc_004A3BD1: push FFFFFFFFh
  loc_004A3BD3: lea eax, var_54
  loc_004A3BD6: push eax
  loc_004A3BD7: lea ecx, var_44
  loc_004A3BDA: push ecx
  loc_004A3BDB: mov edx, var_D4
  loc_004A3BE1: mov eax, [edx]
  loc_004A3BE3: mov ecx, var_D4
  loc_004A3BE9: push ecx
  loc_004A3BEA: call [eax+00000044h]
  loc_004A3BED: fnclex
  loc_004A3BEF: mov var_BC, eax
  loc_004A3BF5: cmp var_BC, 00000000h
  loc_004A3BFC: jge 004A3C21h
  loc_004A3BFE: push 00000044h
  loc_004A3C00: push 0041C3F0h
  loc_004A3C05: mov edx, var_D4
  loc_004A3C0B: push edx
  loc_004A3C0C: mov eax, var_BC
  loc_004A3C12: push eax
  loc_004A3C13: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A3C19: mov var_13C, eax
  loc_004A3C1F: jmp 004A3C2Bh
  loc_004A3C21: mov var_13C, 00000000h
  loc_004A3C2B: lea ecx, var_2C
  loc_004A3C2E: call [004013ACh] ; __vbaFreeObj
  loc_004A3C34: lea ecx, var_54
  loc_004A3C37: push ecx
  loc_004A3C38: lea edx, var_44
  loc_004A3C3B: push edx
  loc_004A3C3C: push 00000002h
  loc_004A3C3E: call [0040104Ch] ; __vbaFreeVarList
  loc_004A3C44: add esp, 0000000Ch
  loc_004A3C47: mov var_4, 00000023h
  loc_004A3C4E: push 00000000h
  loc_004A3C50: lea eax, var_D4
  loc_004A3C56: push eax
  loc_004A3C57: call [00401108h] ; __vbaObjSetAddref
  loc_004A3C5D: jmp 004A3E5Fh
  loc_004A3C62: mov var_4, 00000028h
  loc_004A3C69: mov edx, 0041DEC8h ; "sp_AtualizaSituacaoProgramacao"
  loc_004A3C6E: lea ecx, var_28
  loc_004A3C71: call [004012B8h] ; __vbaStrCopy
  loc_004A3C77: mov edx, 00418534h ; "qryBINGO"
  loc_004A3C7C: lea ecx, var_24
  loc_004A3C7F: call [004012B8h] ; __vbaStrCopy
  loc_004A3C85: lea ecx, var_28
  loc_004A3C88: push ecx
  loc_004A3C89: lea edx, var_24
  loc_004A3C8C: push edx
  loc_004A3C8D: call 004D89D0h
  loc_004A3C92: mov var_D8, eax
  loc_004A3C98: lea eax, var_28
  loc_004A3C9B: push eax
  loc_004A3C9C: lea ecx, var_24
  loc_004A3C9F: push ecx
  loc_004A3CA0: push 00000002h
  loc_004A3CA2: call [004012C8h] ; __vbaFreeStrList
  loc_004A3CA8: add esp, 0000000Ch
  loc_004A3CAB: mov edx, var_D8
  loc_004A3CB1: mov var_140, edx
  loc_004A3CB7: cmp var_140, 00000003h
  loc_004A3CBE: jz 004A3CE4h
  loc_004A3CC0: cmp var_140, 00000004h
  loc_004A3CC7: jz 004A3E3Fh
  loc_004A3CCD: cmp var_140, 00000005h
  loc_004A3CD4: jz 004A3E50h
  loc_004A3CDA: jmp 004A3E5Fh
  loc_004A3CDF: jmp 004A3E5Fh
  loc_004A3CE4: mov var_4, 0000002Ah
  loc_004A3CEB: call [004012DCh] ; rtcErrObj
  loc_004A3CF1: push eax
  loc_004A3CF2: lea eax, var_30
  loc_004A3CF5: push eax
  loc_004A3CF6: call [004010FCh] ; __vbaObjSet
  loc_004A3CFC: mov var_C4, eax
  loc_004A3D02: mov var_6C, 80020004h
  loc_004A3D09: mov var_74, 0000000Ah
  loc_004A3D10: mov var_5C, 80020004h
  loc_004A3D17: mov var_64, 0000000Ah
  loc_004A3D1E: mov var_4C, 80020004h
  loc_004A3D25: mov var_54, 0000000Ah
  loc_004A3D2C: mov var_3C, 80020004h
  loc_004A3D33: mov var_44, 0000000Ah
  loc_004A3D3A: call [004012DCh] ; rtcErrObj
  loc_004A3D40: push eax
  loc_004A3D41: lea ecx, var_2C
  loc_004A3D44: push ecx
  loc_004A3D45: call [004010FCh] ; __vbaObjSet
  loc_004A3D4B: mov var_BC, eax
  loc_004A3D51: lea edx, var_B8
  loc_004A3D57: push edx
  loc_004A3D58: mov eax, var_BC
  loc_004A3D5E: mov ecx, [eax]
  loc_004A3D60: mov edx, var_BC
  loc_004A3D66: push edx
  loc_004A3D67: call [ecx+0000001Ch]
  loc_004A3D6A: fnclex
  loc_004A3D6C: mov var_C0, eax
  loc_004A3D72: cmp var_C0, 00000000h
  loc_004A3D79: jge 004A3D9Eh
  loc_004A3D7B: push 0000001Ch
  loc_004A3D7D: push 004188D4h
  loc_004A3D82: mov eax, var_BC
  loc_004A3D88: push eax
  loc_004A3D89: mov ecx, var_C0
  loc_004A3D8F: push ecx
  loc_004A3D90: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A3D96: mov var_144, eax
  loc_004A3D9C: jmp 004A3DA8h
  loc_004A3D9E: mov var_144, 00000000h
  loc_004A3DA8: lea edx, var_74
  loc_004A3DAB: push edx
  loc_004A3DAC: lea eax, var_64
  loc_004A3DAF: push eax
  loc_004A3DB0: lea ecx, var_54
  loc_004A3DB3: push ecx
  loc_004A3DB4: lea edx, var_44
  loc_004A3DB7: push edx
  loc_004A3DB8: mov eax, var_B8
  loc_004A3DBE: push eax
  loc_004A3DBF: mov ecx, var_C4
  loc_004A3DC5: mov edx, [ecx]
  loc_004A3DC7: mov eax, var_C4
  loc_004A3DCD: push eax
  loc_004A3DCE: call [edx+00000044h]
  loc_004A3DD1: fnclex
  loc_004A3DD3: mov var_C8, eax
  loc_004A3DD9: cmp var_C8, 00000000h
  loc_004A3DE0: jge 004A3E05h
  loc_004A3DE2: push 00000044h
  loc_004A3DE4: push 004188D4h
  loc_004A3DE9: mov ecx, var_C4
  loc_004A3DEF: push ecx
  loc_004A3DF0: mov edx, var_C8
  loc_004A3DF6: push edx
  loc_004A3DF7: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A3DFD: mov var_148, eax
  loc_004A3E03: jmp 004A3E0Fh
  loc_004A3E05: mov var_148, 00000000h
  loc_004A3E0F: lea eax, var_30
  loc_004A3E12: push eax
  loc_004A3E13: lea ecx, var_2C
  loc_004A3E16: push ecx
  loc_004A3E17: push 00000002h
  loc_004A3E19: call [00401058h] ; __vbaFreeObjList
  loc_004A3E1F: add esp, 0000000Ch
  loc_004A3E22: lea edx, var_74
  loc_004A3E25: push edx
  loc_004A3E26: lea eax, var_64
  loc_004A3E29: push eax
  loc_004A3E2A: lea ecx, var_54
  loc_004A3E2D: push ecx
  loc_004A3E2E: lea edx, var_44
  loc_004A3E31: push edx
  loc_004A3E32: push 00000004h
  loc_004A3E34: call [0040104Ch] ; __vbaFreeVarList
  loc_004A3E3A: add esp, 00000014h
  loc_004A3E3D: jmp 004A3E5Fh
  loc_004A3E3F: mov var_4, 0000002Ch
  loc_004A3E46: push FFFFFFFEh
  loc_004A3E48: call [0040107Ch] ; __vbaResume
  loc_004A3E4E: jmp 004A3E5Fh
  loc_004A3E50: mov var_4, 0000002Eh
  loc_004A3E57: push FFFFFFFFh
  loc_004A3E59: call [0040107Ch] ; __vbaResume
  loc_004A3E5F: call [004010E0h] ; __vbaExitProc
  loc_004A3E65: fwait
  loc_004A3E66: push 004A3ECDh
  loc_004A3E6B: jmp 004A3EB3h
  loc_004A3E6D: lea eax, var_28
  loc_004A3E70: push eax
  loc_004A3E71: lea ecx, var_24
  loc_004A3E74: push ecx
  loc_004A3E75: push 00000002h
  loc_004A3E77: call [004012C8h] ; __vbaFreeStrList
  loc_004A3E7D: add esp, 0000000Ch
  loc_004A3E80: lea edx, var_34
  loc_004A3E83: push edx
  loc_004A3E84: lea eax, var_30
  loc_004A3E87: push eax
  loc_004A3E88: lea ecx, var_2C
  loc_004A3E8B: push ecx
  loc_004A3E8C: push 00000003h
  loc_004A3E8E: call [00401058h] ; __vbaFreeObjList
  loc_004A3E94: add esp, 00000010h
  loc_004A3E97: lea edx, var_74
  loc_004A3E9A: push edx
  loc_004A3E9B: lea eax, var_64
  loc_004A3E9E: push eax
  loc_004A3E9F: lea ecx, var_54
  loc_004A3EA2: push ecx
  loc_004A3EA3: lea edx, var_44
  loc_004A3EA6: push edx
  loc_004A3EA7: push 00000004h
  loc_004A3EA9: call [0040104Ch] ; __vbaFreeVarList
  loc_004A3EAF: add esp, 00000014h
  loc_004A3EB2: ret
  loc_004A3EB3: lea eax, var_D4
  loc_004A3EB9: push eax
  loc_004A3EBA: lea ecx, var_D0
  loc_004A3EC0: push ecx
  loc_004A3EC1: push 00000002h
  loc_004A3EC3: call [00401058h] ; __vbaFreeObjList
  loc_004A3EC9: add esp, 0000000Ch
  loc_004A3ECC: ret
  loc_004A3ECD: mov ecx, var_20
  loc_004A3ED0: mov fs:[00000000h], ecx
  loc_004A3ED7: pop edi
  loc_004A3ED8: pop esi
  loc_004A3ED9: pop ebx
  loc_004A3EDA: mov esp, ebp
  loc_004A3EDC: pop ebp
  loc_004A3EDD: retn 0008h
End Sub

Private Sub Proc_11_5_4A3EE0() '4A3EE0
  loc_004A3EE0: push ebp
  loc_004A3EE1: mov ebp, esp
  loc_004A3EE3: sub esp, 00000018h
  loc_004A3EE6: push 0040C696h ; __vbaExceptHandler
  loc_004A3EEB: mov eax, fs:[00000000h]
  loc_004A3EF1: push eax
  loc_004A3EF2: mov fs:[00000000h], esp
  loc_004A3EF9: mov eax, 0000010Ch
  loc_004A3EFE: call 0040C690h ; __vbaChkstk
  loc_004A3F03: push ebx
  loc_004A3F04: push esi
  loc_004A3F05: push edi
  loc_004A3F06: mov var_18, esp
  loc_004A3F09: mov var_14, 00405CB8h
  loc_004A3F10: mov var_10, 00000000h
  loc_004A3F17: mov var_C, 00000000h
  loc_004A3F1E: mov var_4, 00000001h
  loc_004A3F25: mov var_4, 00000002h
  loc_004A3F2C: push 00000001h
  loc_004A3F2E: call [004010F8h] ; __vbaOnError
  loc_004A3F34: mov var_4, 00000005h
  loc_004A3F3B: push 00000000h
  loc_004A3F3D: mov eax, [004DC138h]
  loc_004A3F42: mov ecx, [eax+00000038h]
  loc_004A3F45: push ecx
  loc_004A3F46: call [00401200h] ; __vbaObjIs
  loc_004A3F4C: movsx edx, ax
  loc_004A3F4F: test edx, edx
  loc_004A3F51: jz 004A4363h
  loc_004A3F57: mov var_4, 00000007h
  loc_004A3F5E: push 0041C3E0h
  loc_004A3F63: call [004011ECh] ; __vbaNew
  loc_004A3F69: push eax
  loc_004A3F6A: lea eax, var_2C
  loc_004A3F6D: push eax
  loc_004A3F6E: call [004010FCh] ; __vbaObjSet
  loc_004A3F74: push eax
  loc_004A3F75: mov ecx, [004DC138h]
  loc_004A3F7B: add ecx, 00000038h
  loc_004A3F7E: push ecx
  loc_004A3F7F: call [00401108h] ; __vbaObjSetAddref
  loc_004A3F85: lea ecx, var_2C
  loc_004A3F88: call [004013ACh] ; __vbaFreeObj
  loc_004A3F8E: mov var_4, 00000009h
  loc_004A3F95: mov edx, [004DC138h]
  loc_004A3F9B: mov eax, [edx+00000038h]
  loc_004A3F9E: push eax
  loc_004A3F9F: lea ecx, var_D0
  loc_004A3FA5: push ecx
  loc_004A3FA6: call [00401108h] ; __vbaObjSetAddref
  loc_004A3FAC: mov var_4, 0000000Bh
  loc_004A3FB3: cmp [004DC0A8h], 00000000h
  loc_004A3FBA: jnz 004A3FD8h
  loc_004A3FBC: push 004DC0A8h
  loc_004A3FC1: push 00419654h
  loc_004A3FC6: call [0040129Ch] ; __vbaNew2
  loc_004A3FCC: mov var_F4, 004DC0A8h
  loc_004A3FD6: jmp 004A3FE2h
  loc_004A3FD8: mov var_F4, 004DC0A8h
  loc_004A3FE2: mov edx, var_F4
  loc_004A3FE8: mov eax, [edx]
  loc_004A3FEA: mov var_7C, eax
  loc_004A3FED: mov var_84, 00000009h
  loc_004A3FF7: mov eax, 00000010h
  loc_004A3FFC: call 0040C690h ; __vbaChkstk
  loc_004A4001: mov ecx, esp
  loc_004A4003: mov edx, var_84
  loc_004A4009: mov [ecx], edx
  loc_004A400B: mov eax, var_80
  loc_004A400E: mov [ecx+00000004h], eax
  loc_004A4011: mov edx, var_7C
  loc_004A4014: mov [ecx+00000008h], edx
  loc_004A4017: mov eax, var_78
  loc_004A401A: mov [ecx+0000000Ch], eax
  loc_004A401D: mov ecx, var_D0
  loc_004A4023: mov edx, [ecx]
  loc_004A4025: mov eax, var_D0
  loc_004A402B: push eax
  loc_004A402C: call [edx+00000028h]
  loc_004A402F: fnclex
  loc_004A4031: mov var_BC, eax
  loc_004A4037: cmp var_BC, 00000000h
  loc_004A403E: jge 004A4063h
  loc_004A4040: push 00000028h
  loc_004A4042: push 0041C3F0h
  loc_004A4047: mov ecx, var_D0
  loc_004A404D: push ecx
  loc_004A404E: mov edx, var_BC
  loc_004A4054: push edx
  loc_004A4055: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A405B: mov var_F8, eax
  loc_004A4061: jmp 004A406Dh
  loc_004A4063: mov var_F8, 00000000h
  loc_004A406D: mov var_4, 0000000Dh
  loc_004A4074: push 00000004h
  loc_004A4076: mov eax, var_D0
  loc_004A407C: mov ecx, [eax]
  loc_004A407E: mov edx, var_D0
  loc_004A4084: push edx
  loc_004A4085: call [ecx+00000050h]
  loc_004A4088: fnclex
  loc_004A408A: mov var_BC, eax
  loc_004A4090: cmp var_BC, 00000000h
  loc_004A4097: jge 004A40BCh
  loc_004A4099: push 00000050h
  loc_004A409B: push 0041C3F0h
  loc_004A40A0: mov eax, var_D0
  loc_004A40A6: push eax
  loc_004A40A7: mov ecx, var_BC
  loc_004A40AD: push ecx
  loc_004A40AE: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A40B4: mov var_FC, eax
  loc_004A40BA: jmp 004A40C6h
  loc_004A40BC: mov var_FC, 00000000h
  loc_004A40C6: mov var_4, 0000000Fh
  loc_004A40CD: push 0041DF78h ; "sp_FinalizaRodada"
  loc_004A40D2: mov edx, var_D0
  loc_004A40D8: mov eax, [edx]
  loc_004A40DA: mov ecx, var_D0
  loc_004A40E0: push ecx
  loc_004A40E1: call [eax+00000030h]
  loc_004A40E4: fnclex
  loc_004A40E6: mov var_BC, eax
  loc_004A40EC: cmp var_BC, 00000000h
  loc_004A40F3: jge 004A4118h
  loc_004A40F5: push 00000030h
  loc_004A40F7: push 0041C3F0h
  loc_004A40FC: mov edx, var_D0
  loc_004A4102: push edx
  loc_004A4103: mov eax, var_BC
  loc_004A4109: push eax
  loc_004A410A: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A4110: mov var_100, eax
  loc_004A4116: jmp 004A4122h
  loc_004A4118: mov var_100, 00000000h
  loc_004A4122: mov var_4, 00000011h
  loc_004A4129: lea ecx, var_30
  loc_004A412C: push ecx
  loc_004A412D: mov edx, var_D0
  loc_004A4133: mov eax, [edx]
  loc_004A4135: mov ecx, var_D0
  loc_004A413B: push ecx
  loc_004A413C: call [eax+0000004Ch]
  loc_004A413F: fnclex
  loc_004A4141: mov var_C0, eax
  loc_004A4147: cmp var_C0, 00000000h
  loc_004A414E: jge 004A4173h
  loc_004A4150: push 0000004Ch
  loc_004A4152: push 0041C3F0h
  loc_004A4157: mov edx, var_D0
  loc_004A415D: push edx
  loc_004A415E: mov eax, var_C0
  loc_004A4164: push eax
  loc_004A4165: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A416B: mov var_104, eax
  loc_004A4171: jmp 004A417Dh
  loc_004A4173: mov var_104, 00000000h
  loc_004A417D: mov ecx, var_30
  loc_004A4180: mov var_C4, ecx
  loc_004A4186: mov edx, arg_8
  loc_004A4189: mov eax, [edx]
  loc_004A418B: mov var_7C, eax
  loc_004A418E: mov var_84, 00000003h
  loc_004A4198: lea ecx, var_2C
  loc_004A419B: push ecx
  loc_004A419C: mov eax, 00000010h
  loc_004A41A1: call 0040C690h ; __vbaChkstk
  loc_004A41A6: mov edx, esp
  loc_004A41A8: mov eax, var_84
  loc_004A41AE: mov [edx], eax
  loc_004A41B0: mov ecx, var_80
  loc_004A41B3: mov [edx+00000004h], ecx
  loc_004A41B6: mov eax, var_7C
  loc_004A41B9: mov [edx+00000008h], eax
  loc_004A41BC: mov ecx, var_78
  loc_004A41BF: mov [edx+0000000Ch], ecx
  loc_004A41C2: push 00000004h
  loc_004A41C4: push 00000001h
  loc_004A41C6: push 00000003h
  loc_004A41C8: push 0041D8B8h ; "ID_Rodada"
  loc_004A41CD: mov edx, var_D0
  loc_004A41D3: mov eax, [edx]
  loc_004A41D5: mov ecx, var_D0
  loc_004A41DB: push ecx
  loc_004A41DC: call [eax+00000048h]
  loc_004A41DF: fnclex
  loc_004A41E1: mov var_BC, eax
  loc_004A41E7: cmp var_BC, 00000000h
  loc_004A41EE: jge 004A4213h
  loc_004A41F0: push 00000048h
  loc_004A41F2: push 0041C3F0h
  loc_004A41F7: mov edx, var_D0
  loc_004A41FD: push edx
  loc_004A41FE: mov eax, var_BC
  loc_004A4204: push eax
  loc_004A4205: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A420B: mov var_108, eax
  loc_004A4211: jmp 004A421Dh
  loc_004A4213: mov var_108, 00000000h
  loc_004A421D: mov ecx, var_2C
  loc_004A4220: mov var_F0, ecx
  loc_004A4226: mov var_2C, 00000000h
  loc_004A422D: mov edx, var_F0
  loc_004A4233: push edx
  loc_004A4234: lea eax, var_34
  loc_004A4237: push eax
  loc_004A4238: call [004010FCh] ; __vbaObjSet
  loc_004A423E: push eax
  loc_004A423F: mov ecx, var_C4
  loc_004A4245: mov edx, [ecx]
  loc_004A4247: mov eax, var_C4
  loc_004A424D: push eax
  loc_004A424E: call [edx+00000028h]
  loc_004A4251: fnclex
  loc_004A4253: mov var_C8, eax
  loc_004A4259: cmp var_C8, 00000000h
  loc_004A4260: jge 004A4285h
  loc_004A4262: push 00000028h
  loc_004A4264: push 0041C510h
  loc_004A4269: mov ecx, var_C4
  loc_004A426F: push ecx
  loc_004A4270: mov edx, var_C8
  loc_004A4276: push edx
  loc_004A4277: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A427D: mov var_10C, eax
  loc_004A4283: jmp 004A428Fh
  loc_004A4285: mov var_10C, 00000000h
  loc_004A428F: lea eax, var_30
  loc_004A4292: push eax
  loc_004A4293: lea ecx, var_34
  loc_004A4296: push ecx
  loc_004A4297: push 00000002h
  loc_004A4299: call [00401058h] ; __vbaFreeObjList
  loc_004A429F: add esp, 0000000Ch
  loc_004A42A2: mov var_4, 00000013h
  loc_004A42A9: mov var_4C, 80020004h
  loc_004A42B0: mov var_54, 0000000Ah
  loc_004A42B7: mov var_3C, 80020004h
  loc_004A42BE: mov var_44, 0000000Ah
  loc_004A42C5: lea ecx, var_44
  loc_004A42C8: call [00401310h] ; __vbaFreeVarg
  loc_004A42CE: lea edx, var_2C
  loc_004A42D1: push edx
  loc_004A42D2: push FFFFFFFFh
  loc_004A42D4: lea eax, var_54
  loc_004A42D7: push eax
  loc_004A42D8: lea ecx, var_44
  loc_004A42DB: push ecx
  loc_004A42DC: mov edx, var_D0
  loc_004A42E2: mov eax, [edx]
  loc_004A42E4: mov ecx, var_D0
  loc_004A42EA: push ecx
  loc_004A42EB: call [eax+00000044h]
  loc_004A42EE: fnclex
  loc_004A42F0: mov var_BC, eax
  loc_004A42F6: cmp var_BC, 00000000h
  loc_004A42FD: jge 004A4322h
  loc_004A42FF: push 00000044h
  loc_004A4301: push 0041C3F0h
  loc_004A4306: mov edx, var_D0
  loc_004A430C: push edx
  loc_004A430D: mov eax, var_BC
  loc_004A4313: push eax
  loc_004A4314: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A431A: mov var_110, eax
  loc_004A4320: jmp 004A432Ch
  loc_004A4322: mov var_110, 00000000h
  loc_004A432C: lea ecx, var_2C
  loc_004A432F: call [004013ACh] ; __vbaFreeObj
  loc_004A4335: lea ecx, var_54
  loc_004A4338: push ecx
  loc_004A4339: lea edx, var_44
  loc_004A433C: push edx
  loc_004A433D: push 00000002h
  loc_004A433F: call [0040104Ch] ; __vbaFreeVarList
  loc_004A4345: add esp, 0000000Ch
  loc_004A4348: mov var_4, 00000015h
  loc_004A434F: push 00000000h
  loc_004A4351: lea eax, var_D0
  loc_004A4357: push eax
  loc_004A4358: call [00401108h] ; __vbaObjSetAddref
  loc_004A435E: jmp 004A45DCh
  loc_004A4363: mov var_4, 00000019h
  loc_004A436A: mov ecx, [004DC138h]
  loc_004A4370: mov edx, [ecx+00000038h]
  loc_004A4373: push edx
  loc_004A4374: lea eax, var_D4
  loc_004A437A: push eax
  loc_004A437B: call [00401108h] ; __vbaObjSetAddref
  loc_004A4381: mov var_4, 0000001Bh
  loc_004A4388: lea ecx, var_2C
  loc_004A438B: push ecx
  loc_004A438C: mov edx, var_D4
  loc_004A4392: mov eax, [edx]
  loc_004A4394: mov ecx, var_D4
  loc_004A439A: push ecx
  loc_004A439B: call [eax+0000004Ch]
  loc_004A439E: fnclex
  loc_004A43A0: mov var_BC, eax
  loc_004A43A6: cmp var_BC, 00000000h
  loc_004A43AD: jge 004A43D2h
  loc_004A43AF: push 0000004Ch
  loc_004A43B1: push 0041C3F0h
  loc_004A43B6: mov edx, var_D4
  loc_004A43BC: push edx
  loc_004A43BD: mov eax, var_BC
  loc_004A43C3: push eax
  loc_004A43C4: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A43CA: mov var_114, eax
  loc_004A43D0: jmp 004A43DCh
  loc_004A43D2: mov var_114, 00000000h
  loc_004A43DC: mov ecx, var_2C
  loc_004A43DF: mov var_C0, ecx
  loc_004A43E5: mov var_7C, 0041D8B8h ; "ID_Rodada"
  loc_004A43EC: mov var_84, 00000008h
  loc_004A43F6: lea edx, var_30
  loc_004A43F9: push edx
  loc_004A43FA: mov eax, 00000010h
  loc_004A43FF: call 0040C690h ; __vbaChkstk
  loc_004A4404: mov eax, esp
  loc_004A4406: mov ecx, var_84
  loc_004A440C: mov [eax], ecx
  loc_004A440E: mov edx, var_80
  loc_004A4411: mov [eax+00000004h], edx
  loc_004A4414: mov ecx, var_7C
  loc_004A4417: mov [eax+00000008h], ecx
  loc_004A441A: mov edx, var_78
  loc_004A441D: mov [eax+0000000Ch], edx
  loc_004A4420: mov eax, var_C0
  loc_004A4426: mov ecx, [eax]
  loc_004A4428: mov edx, var_C0
  loc_004A442E: push edx
  loc_004A442F: call [ecx+00000030h]
  loc_004A4432: fnclex
  loc_004A4434: mov var_C4, eax
  loc_004A443A: cmp var_C4, 00000000h
  loc_004A4441: jge 004A4466h
  loc_004A4443: push 00000030h
  loc_004A4445: push 0041C520h
  loc_004A444A: mov eax, var_C0
  loc_004A4450: push eax
  loc_004A4451: mov ecx, var_C4
  loc_004A4457: push ecx
  loc_004A4458: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A445E: mov var_118, eax
  loc_004A4464: jmp 004A4470h
  loc_004A4466: mov var_118, 00000000h
  loc_004A4470: mov edx, var_30
  loc_004A4473: mov var_C8, edx
  loc_004A4479: mov eax, arg_8
  loc_004A447C: mov ecx, [eax]
  loc_004A447E: mov var_8C, ecx
  loc_004A4484: mov var_94, 00000003h
  loc_004A448E: mov eax, 00000010h
  loc_004A4493: call 0040C690h ; __vbaChkstk
  loc_004A4498: mov edx, esp
  loc_004A449A: mov eax, var_94
  loc_004A44A0: mov [edx], eax
  loc_004A44A2: mov ecx, var_90
  loc_004A44A8: mov [edx+00000004h], ecx
  loc_004A44AB: mov eax, var_8C
  loc_004A44B1: mov [edx+00000008h], eax
  loc_004A44B4: mov ecx, var_88
  loc_004A44BA: mov [edx+0000000Ch], ecx
  loc_004A44BD: mov edx, var_C8
  loc_004A44C3: mov eax, [edx]
  loc_004A44C5: mov ecx, var_C8
  loc_004A44CB: push ecx
  loc_004A44CC: call [eax+0000002Ch]
  loc_004A44CF: fnclex
  loc_004A44D1: mov var_CC, eax
  loc_004A44D7: cmp var_CC, 00000000h
  loc_004A44DE: jge 004A4503h
  loc_004A44E0: push 0000002Ch
  loc_004A44E2: push 0041C530h
  loc_004A44E7: mov edx, var_C8
  loc_004A44ED: push edx
  loc_004A44EE: mov eax, var_CC
  loc_004A44F4: push eax
  loc_004A44F5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A44FB: mov var_11C, eax
  loc_004A4501: jmp 004A450Dh
  loc_004A4503: mov var_11C, 00000000h
  loc_004A450D: lea ecx, var_30
  loc_004A4510: push ecx
  loc_004A4511: lea edx, var_2C
  loc_004A4514: push edx
  loc_004A4515: push 00000002h
  loc_004A4517: call [00401058h] ; __vbaFreeObjList
  loc_004A451D: add esp, 0000000Ch
  loc_004A4520: mov var_4, 0000001Dh
  loc_004A4527: mov var_4C, 80020004h
  loc_004A452E: mov var_54, 0000000Ah
  loc_004A4535: mov var_3C, 80020004h
  loc_004A453C: mov var_44, 0000000Ah
  loc_004A4543: lea ecx, var_44
  loc_004A4546: call [00401310h] ; __vbaFreeVarg
  loc_004A454C: lea eax, var_2C
  loc_004A454F: push eax
  loc_004A4550: push FFFFFFFFh
  loc_004A4552: lea ecx, var_54
  loc_004A4555: push ecx
  loc_004A4556: lea edx, var_44
  loc_004A4559: push edx
  loc_004A455A: mov eax, var_D4
  loc_004A4560: mov ecx, [eax]
  loc_004A4562: mov edx, var_D4
  loc_004A4568: push edx
  loc_004A4569: call [ecx+00000044h]
  loc_004A456C: fnclex
  loc_004A456E: mov var_BC, eax
  loc_004A4574: cmp var_BC, 00000000h
  loc_004A457B: jge 004A45A0h
  loc_004A457D: push 00000044h
  loc_004A457F: push 0041C3F0h
  loc_004A4584: mov eax, var_D4
  loc_004A458A: push eax
  loc_004A458B: mov ecx, var_BC
  loc_004A4591: push ecx
  loc_004A4592: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A4598: mov var_120, eax
  loc_004A459E: jmp 004A45AAh
  loc_004A45A0: mov var_120, 00000000h
  loc_004A45AA: lea ecx, var_2C
  loc_004A45AD: call [004013ACh] ; __vbaFreeObj
  loc_004A45B3: lea edx, var_54
  loc_004A45B6: push edx
  loc_004A45B7: lea eax, var_44
  loc_004A45BA: push eax
  loc_004A45BB: push 00000002h
  loc_004A45BD: call [0040104Ch] ; __vbaFreeVarList
  loc_004A45C3: add esp, 0000000Ch
  loc_004A45C6: mov var_4, 0000001Fh
  loc_004A45CD: push 00000000h
  loc_004A45CF: lea ecx, var_D4
  loc_004A45D5: push ecx
  loc_004A45D6: call [00401108h] ; __vbaObjSetAddref
  loc_004A45DC: jmp 004A47DEh
  loc_004A45E1: mov var_4, 00000024h
  loc_004A45E8: mov edx, 0041DF78h ; "sp_FinalizaRodada"
  loc_004A45ED: lea ecx, var_28
  loc_004A45F0: call [004012B8h] ; __vbaStrCopy
  loc_004A45F6: mov edx, 00418534h ; "qryBINGO"
  loc_004A45FB: lea ecx, var_24
  loc_004A45FE: call [004012B8h] ; __vbaStrCopy
  loc_004A4604: lea edx, var_28
  loc_004A4607: push edx
  loc_004A4608: lea eax, var_24
  loc_004A460B: push eax
  loc_004A460C: call 004D89D0h
  loc_004A4611: mov var_D8, eax
  loc_004A4617: lea ecx, var_28
  loc_004A461A: push ecx
  loc_004A461B: lea edx, var_24
  loc_004A461E: push edx
  loc_004A461F: push 00000002h
  loc_004A4621: call [004012C8h] ; __vbaFreeStrList
  loc_004A4627: add esp, 0000000Ch
  loc_004A462A: mov eax, var_D8
  loc_004A4630: mov var_124, eax
  loc_004A4636: cmp var_124, 00000003h
  loc_004A463D: jz 004A4663h
  loc_004A463F: cmp var_124, 00000004h
  loc_004A4646: jz 004A47BEh
  loc_004A464C: cmp var_124, 00000005h
  loc_004A4653: jz 004A47CFh
  loc_004A4659: jmp 004A47DEh
  loc_004A465E: jmp 004A47DEh
  loc_004A4663: mov var_4, 00000026h
  loc_004A466A: call [004012DCh] ; rtcErrObj
  loc_004A4670: push eax
  loc_004A4671: lea ecx, var_30
  loc_004A4674: push ecx
  loc_004A4675: call [004010FCh] ; __vbaObjSet
  loc_004A467B: mov var_C4, eax
  loc_004A4681: mov var_6C, 80020004h
  loc_004A4688: mov var_74, 0000000Ah
  loc_004A468F: mov var_5C, 80020004h
  loc_004A4696: mov var_64, 0000000Ah
  loc_004A469D: mov var_4C, 80020004h
  loc_004A46A4: mov var_54, 0000000Ah
  loc_004A46AB: mov var_3C, 80020004h
  loc_004A46B2: mov var_44, 0000000Ah
  loc_004A46B9: call [004012DCh] ; rtcErrObj
  loc_004A46BF: push eax
  loc_004A46C0: lea edx, var_2C
  loc_004A46C3: push edx
  loc_004A46C4: call [004010FCh] ; __vbaObjSet
  loc_004A46CA: mov var_BC, eax
  loc_004A46D0: lea eax, var_B8
  loc_004A46D6: push eax
  loc_004A46D7: mov ecx, var_BC
  loc_004A46DD: mov edx, [ecx]
  loc_004A46DF: mov eax, var_BC
  loc_004A46E5: push eax
  loc_004A46E6: call [edx+0000001Ch]
  loc_004A46E9: fnclex
  loc_004A46EB: mov var_C0, eax
  loc_004A46F1: cmp var_C0, 00000000h
  loc_004A46F8: jge 004A471Dh
  loc_004A46FA: push 0000001Ch
  loc_004A46FC: push 004188D4h
  loc_004A4701: mov ecx, var_BC
  loc_004A4707: push ecx
  loc_004A4708: mov edx, var_C0
  loc_004A470E: push edx
  loc_004A470F: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A4715: mov var_128, eax
  loc_004A471B: jmp 004A4727h
  loc_004A471D: mov var_128, 00000000h
  loc_004A4727: lea eax, var_74
  loc_004A472A: push eax
  loc_004A472B: lea ecx, var_64
  loc_004A472E: push ecx
  loc_004A472F: lea edx, var_54
  loc_004A4732: push edx
  loc_004A4733: lea eax, var_44
  loc_004A4736: push eax
  loc_004A4737: mov ecx, var_B8
  loc_004A473D: push ecx
  loc_004A473E: mov edx, var_C4
  loc_004A4744: mov eax, [edx]
  loc_004A4746: mov ecx, var_C4
  loc_004A474C: push ecx
  loc_004A474D: call [eax+00000044h]
  loc_004A4750: fnclex
  loc_004A4752: mov var_C8, eax
  loc_004A4758: cmp var_C8, 00000000h
  loc_004A475F: jge 004A4784h
  loc_004A4761: push 00000044h
  loc_004A4763: push 004188D4h
  loc_004A4768: mov edx, var_C4
  loc_004A476E: push edx
  loc_004A476F: mov eax, var_C8
  loc_004A4775: push eax
  loc_004A4776: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A477C: mov var_12C, eax
  loc_004A4782: jmp 004A478Eh
  loc_004A4784: mov var_12C, 00000000h
  loc_004A478E: lea ecx, var_30
  loc_004A4791: push ecx
  loc_004A4792: lea edx, var_2C
  loc_004A4795: push edx
  loc_004A4796: push 00000002h
  loc_004A4798: call [00401058h] ; __vbaFreeObjList
  loc_004A479E: add esp, 0000000Ch
  loc_004A47A1: lea eax, var_74
  loc_004A47A4: push eax
  loc_004A47A5: lea ecx, var_64
  loc_004A47A8: push ecx
  loc_004A47A9: lea edx, var_54
  loc_004A47AC: push edx
  loc_004A47AD: lea eax, var_44
  loc_004A47B0: push eax
  loc_004A47B1: push 00000004h
  loc_004A47B3: call [0040104Ch] ; __vbaFreeVarList
  loc_004A47B9: add esp, 00000014h
  loc_004A47BC: jmp 004A47DEh
  loc_004A47BE: mov var_4, 00000028h
  loc_004A47C5: push FFFFFFFEh
  loc_004A47C7: call [0040107Ch] ; __vbaResume
  loc_004A47CD: jmp 004A47DEh
  loc_004A47CF: mov var_4, 0000002Ah
  loc_004A47D6: push FFFFFFFFh
  loc_004A47D8: call [0040107Ch] ; __vbaResume
  loc_004A47DE: call [004010E0h] ; __vbaExitProc
  loc_004A47E4: push 004A484Bh
  loc_004A47E9: jmp 004A4831h
  loc_004A47EB: lea ecx, var_28
  loc_004A47EE: push ecx
  loc_004A47EF: lea edx, var_24
  loc_004A47F2: push edx
  loc_004A47F3: push 00000002h
  loc_004A47F5: call [004012C8h] ; __vbaFreeStrList
  loc_004A47FB: add esp, 0000000Ch
  loc_004A47FE: lea eax, var_34
  loc_004A4801: push eax
  loc_004A4802: lea ecx, var_30
  loc_004A4805: push ecx
  loc_004A4806: lea edx, var_2C
  loc_004A4809: push edx
  loc_004A480A: push 00000003h
  loc_004A480C: call [00401058h] ; __vbaFreeObjList
  loc_004A4812: add esp, 00000010h
  loc_004A4815: lea eax, var_74
  loc_004A4818: push eax
  loc_004A4819: lea ecx, var_64
  loc_004A481C: push ecx
  loc_004A481D: lea edx, var_54
  loc_004A4820: push edx
  loc_004A4821: lea eax, var_44
  loc_004A4824: push eax
  loc_004A4825: push 00000004h
  loc_004A4827: call [0040104Ch] ; __vbaFreeVarList
  loc_004A482D: add esp, 00000014h
  loc_004A4830: ret
  loc_004A4831: lea ecx, var_D4
  loc_004A4837: push ecx
  loc_004A4838: lea edx, var_D0
  loc_004A483E: push edx
  loc_004A483F: push 00000002h
  loc_004A4841: call [00401058h] ; __vbaFreeObjList
  loc_004A4847: add esp, 0000000Ch
  loc_004A484A: ret
  loc_004A484B: mov ecx, var_20
  loc_004A484E: mov fs:[00000000h], ecx
  loc_004A4855: pop edi
  loc_004A4856: pop esi
  loc_004A4857: pop ebx
  loc_004A4858: mov esp, ebp
  loc_004A485A: pop ebp
  loc_004A485B: retn 0004h
End Sub

Private Function Proc_11_6_4A4860() '4A4860
  loc_004A4860: push ebp
  loc_004A4861: mov ebp, esp
  loc_004A4863: sub esp, 00000018h
  loc_004A4866: push 0040C696h ; __vbaExceptHandler
  loc_004A486B: mov eax, fs:[00000000h]
  loc_004A4871: push eax
  loc_004A4872: mov fs:[00000000h], esp
  loc_004A4879: mov eax, 00000178h
  loc_004A487E: call 0040C690h ; __vbaChkstk
  loc_004A4883: push ebx
  loc_004A4884: push esi
  loc_004A4885: push edi
  loc_004A4886: mov var_18, esp
  loc_004A4889: mov var_14, 00405E00h ; "~"
  loc_004A4890: mov var_10, 00000000h
  loc_004A4897: mov var_C, 00000000h
  loc_004A489E: mov var_4, 00000001h
  loc_004A48A5: mov var_4, 00000002h
  loc_004A48AC: push 00000001h
  loc_004A48AE: call [004010F8h] ; __vbaOnError
  loc_004A48B4: mov var_4, 00000005h
  loc_004A48BB: push 00000000h
  loc_004A48BD: mov eax, [004DC138h]
  loc_004A48C2: mov ecx, [eax+0000003Ch]
  loc_004A48C5: push ecx
  loc_004A48C6: call [00401200h] ; __vbaObjIs
  loc_004A48CC: movsx edx, ax
  loc_004A48CF: test edx, edx
  loc_004A48D1: jz 004A501Eh
  loc_004A48D7: mov var_4, 00000007h
  loc_004A48DE: push 0041C3E0h
  loc_004A48E3: call [004011ECh] ; __vbaNew
  loc_004A48E9: push eax
  loc_004A48EA: lea eax, var_3C
  loc_004A48ED: push eax
  loc_004A48EE: call [004010FCh] ; __vbaObjSet
  loc_004A48F4: push eax
  loc_004A48F5: mov ecx, [004DC138h]
  loc_004A48FB: add ecx, 0000003Ch
  loc_004A48FE: push ecx
  loc_004A48FF: call [00401108h] ; __vbaObjSetAddref
  loc_004A4905: lea ecx, var_3C
  loc_004A4908: call [004013ACh] ; __vbaFreeObj
  loc_004A490E: mov var_4, 00000009h
  loc_004A4915: mov edx, [004DC138h]
  loc_004A491B: mov eax, [edx+0000003Ch]
  loc_004A491E: push eax
  loc_004A491F: lea ecx, var_E0
  loc_004A4925: push ecx
  loc_004A4926: call [00401108h] ; __vbaObjSetAddref
  loc_004A492C: mov var_4, 0000000Bh
  loc_004A4933: cmp [004DC0A8h], 00000000h
  loc_004A493A: jnz 004A4958h
  loc_004A493C: push 004DC0A8h
  loc_004A4941: push 00419654h
  loc_004A4946: call [0040129Ch] ; __vbaNew2
  loc_004A494C: mov var_10C, 004DC0A8h
  loc_004A4956: jmp 004A4962h
  loc_004A4958: mov var_10C, 004DC0A8h
  loc_004A4962: mov edx, var_10C
  loc_004A4968: mov eax, [edx]
  loc_004A496A: mov var_8C, eax
  loc_004A4970: mov var_94, 00000009h
  loc_004A497A: mov eax, 00000010h
  loc_004A497F: call 0040C690h ; __vbaChkstk
  loc_004A4984: mov ecx, esp
  loc_004A4986: mov edx, var_94
  loc_004A498C: mov [ecx], edx
  loc_004A498E: mov eax, var_90
  loc_004A4994: mov [ecx+00000004h], eax
  loc_004A4997: mov edx, var_8C
  loc_004A499D: mov [ecx+00000008h], edx
  loc_004A49A0: mov eax, var_88
  loc_004A49A6: mov [ecx+0000000Ch], eax
  loc_004A49A9: mov ecx, var_E0
  loc_004A49AF: mov edx, [ecx]
  loc_004A49B1: mov eax, var_E0
  loc_004A49B7: push eax
  loc_004A49B8: call [edx+00000028h]
  loc_004A49BB: fnclex
  loc_004A49BD: mov var_CC, eax
  loc_004A49C3: cmp var_CC, 00000000h
  loc_004A49CA: jge 004A49EFh
  loc_004A49CC: push 00000028h
  loc_004A49CE: push 0041C3F0h
  loc_004A49D3: mov ecx, var_E0
  loc_004A49D9: push ecx
  loc_004A49DA: mov edx, var_CC
  loc_004A49E0: push edx
  loc_004A49E1: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A49E7: mov var_110, eax
  loc_004A49ED: jmp 004A49F9h
  loc_004A49EF: mov var_110, 00000000h
  loc_004A49F9: mov var_4, 0000000Dh
  loc_004A4A00: push 00000004h
  loc_004A4A02: mov eax, var_E0
  loc_004A4A08: mov ecx, [eax]
  loc_004A4A0A: mov edx, var_E0
  loc_004A4A10: push edx
  loc_004A4A11: call [ecx+00000050h]
  loc_004A4A14: fnclex
  loc_004A4A16: mov var_CC, eax
  loc_004A4A1C: cmp var_CC, 00000000h
  loc_004A4A23: jge 004A4A48h
  loc_004A4A25: push 00000050h
  loc_004A4A27: push 0041C3F0h
  loc_004A4A2C: mov eax, var_E0
  loc_004A4A32: push eax
  loc_004A4A33: mov ecx, var_CC
  loc_004A4A39: push ecx
  loc_004A4A3A: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A4A40: mov var_114, eax
  loc_004A4A46: jmp 004A4A52h
  loc_004A4A48: mov var_114, 00000000h
  loc_004A4A52: mov var_4, 0000000Fh
  loc_004A4A59: push 0041DFA0h ; "sp_AtuInfoRodada_Config"
  loc_004A4A5E: mov edx, var_E0
  loc_004A4A64: mov eax, [edx]
  loc_004A4A66: mov ecx, var_E0
  loc_004A4A6C: push ecx
  loc_004A4A6D: call [eax+00000030h]
  loc_004A4A70: fnclex
  loc_004A4A72: mov var_CC, eax
  loc_004A4A78: cmp var_CC, 00000000h
  loc_004A4A7F: jge 004A4AA4h
  loc_004A4A81: push 00000030h
  loc_004A4A83: push 0041C3F0h
  loc_004A4A88: mov edx, var_E0
  loc_004A4A8E: push edx
  loc_004A4A8F: mov eax, var_CC
  loc_004A4A95: push eax
  loc_004A4A96: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A4A9C: mov var_118, eax
  loc_004A4AA2: jmp 004A4AAEh
  loc_004A4AA4: mov var_118, 00000000h
  loc_004A4AAE: mov var_4, 00000011h
  loc_004A4AB5: lea ecx, var_40
  loc_004A4AB8: push ecx
  loc_004A4AB9: mov edx, var_E0
  loc_004A4ABF: mov eax, [edx]
  loc_004A4AC1: mov ecx, var_E0
  loc_004A4AC7: push ecx
  loc_004A4AC8: call [eax+0000004Ch]
  loc_004A4ACB: fnclex
  loc_004A4ACD: mov var_D0, eax
  loc_004A4AD3: cmp var_D0, 00000000h
  loc_004A4ADA: jge 004A4AFFh
  loc_004A4ADC: push 0000004Ch
  loc_004A4ADE: push 0041C3F0h
  loc_004A4AE3: mov edx, var_E0
  loc_004A4AE9: push edx
  loc_004A4AEA: mov eax, var_D0
  loc_004A4AF0: push eax
  loc_004A4AF1: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A4AF7: mov var_11C, eax
  loc_004A4AFD: jmp 004A4B09h
  loc_004A4AFF: mov var_11C, 00000000h
  loc_004A4B09: mov ecx, var_40
  loc_004A4B0C: mov var_D4, ecx
  loc_004A4B12: mov edx, arg_C
  loc_004A4B15: mov eax, [edx]
  loc_004A4B17: mov var_8C, eax
  loc_004A4B1D: mov ecx, [edx+00000004h]
  loc_004A4B20: mov var_88, ecx
  loc_004A4B26: mov var_94, 00000007h
  loc_004A4B30: lea edx, var_3C
  loc_004A4B33: push edx
  loc_004A4B34: mov eax, 00000010h
  loc_004A4B39: call 0040C690h ; __vbaChkstk
  loc_004A4B3E: mov eax, esp
  loc_004A4B40: mov ecx, var_94
  loc_004A4B46: mov [eax], ecx
  loc_004A4B48: mov edx, var_90
  loc_004A4B4E: mov [eax+00000004h], edx
  loc_004A4B51: mov ecx, var_8C
  loc_004A4B57: mov [eax+00000008h], ecx
  loc_004A4B5A: mov edx, var_88
  loc_004A4B60: mov [eax+0000000Ch], edx
  loc_004A4B63: push 00000000h
  loc_004A4B65: push 00000003h
  loc_004A4B67: push 00000007h
  loc_004A4B69: push 0041C864h ; "Data"
  loc_004A4B6E: mov eax, var_E0
  loc_004A4B74: mov ecx, [eax]
  loc_004A4B76: mov edx, var_E0
  loc_004A4B7C: push edx
  loc_004A4B7D: call [ecx+00000048h]
  loc_004A4B80: fnclex
  loc_004A4B82: mov var_CC, eax
  loc_004A4B88: cmp var_CC, 00000000h
  loc_004A4B8F: jge 004A4BB4h
  loc_004A4B91: push 00000048h
  loc_004A4B93: push 0041C3F0h
  loc_004A4B98: mov eax, var_E0
  loc_004A4B9E: push eax
  loc_004A4B9F: mov ecx, var_CC
  loc_004A4BA5: push ecx
  loc_004A4BA6: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A4BAC: mov var_120, eax
  loc_004A4BB2: jmp 004A4BBEh
  loc_004A4BB4: mov var_120, 00000000h
  loc_004A4BBE: mov edx, var_3C
  loc_004A4BC1: mov var_100, edx
  loc_004A4BC7: mov var_3C, 00000000h
  loc_004A4BCE: mov eax, var_100
  loc_004A4BD4: push eax
  loc_004A4BD5: lea ecx, var_44
  loc_004A4BD8: push ecx
  loc_004A4BD9: call [004010FCh] ; __vbaObjSet
  loc_004A4BDF: push eax
  loc_004A4BE0: mov edx, var_D4
  loc_004A4BE6: mov eax, [edx]
  loc_004A4BE8: mov ecx, var_D4
  loc_004A4BEE: push ecx
  loc_004A4BEF: call [eax+00000028h]
  loc_004A4BF2: fnclex
  loc_004A4BF4: mov var_D8, eax
  loc_004A4BFA: cmp var_D8, 00000000h
  loc_004A4C01: jge 004A4C26h
  loc_004A4C03: push 00000028h
  loc_004A4C05: push 0041C510h
  loc_004A4C0A: mov edx, var_D4
  loc_004A4C10: push edx
  loc_004A4C11: mov eax, var_D8
  loc_004A4C17: push eax
  loc_004A4C18: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A4C1E: mov var_124, eax
  loc_004A4C24: jmp 004A4C30h
  loc_004A4C26: mov var_124, 00000000h
  loc_004A4C30: lea ecx, var_40
  loc_004A4C33: push ecx
  loc_004A4C34: lea edx, var_44
  loc_004A4C37: push edx
  loc_004A4C38: push 00000002h
  loc_004A4C3A: call [00401058h] ; __vbaFreeObjList
  loc_004A4C40: add esp, 0000000Ch
  loc_004A4C43: mov var_4, 00000013h
  loc_004A4C4A: lea eax, var_40
  loc_004A4C4D: push eax
  loc_004A4C4E: mov ecx, var_E0
  loc_004A4C54: mov edx, [ecx]
  loc_004A4C56: mov eax, var_E0
  loc_004A4C5C: push eax
  loc_004A4C5D: call [edx+0000004Ch]
  loc_004A4C60: fnclex
  loc_004A4C62: mov var_D0, eax
  loc_004A4C68: cmp var_D0, 00000000h
  loc_004A4C6F: jge 004A4C94h
  loc_004A4C71: push 0000004Ch
  loc_004A4C73: push 0041C3F0h
  loc_004A4C78: mov ecx, var_E0
  loc_004A4C7E: push ecx
  loc_004A4C7F: mov edx, var_D0
  loc_004A4C85: push edx
  loc_004A4C86: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A4C8C: mov var_128, eax
  loc_004A4C92: jmp 004A4C9Eh
  loc_004A4C94: mov var_128, 00000000h
  loc_004A4C9E: mov eax, var_40
  loc_004A4CA1: mov var_D4, eax
  loc_004A4CA7: mov ecx, arg_10
  loc_004A4CAA: mov edx, [ecx]
  loc_004A4CAC: mov var_8C, edx
  loc_004A4CB2: mov var_94, 00000003h
  loc_004A4CBC: lea eax, var_3C
  loc_004A4CBF: push eax
  loc_004A4CC0: mov eax, 00000010h
  loc_004A4CC5: call 0040C690h ; __vbaChkstk
  loc_004A4CCA: mov ecx, esp
  loc_004A4CCC: mov edx, var_94
  loc_004A4CD2: mov [ecx], edx
  loc_004A4CD4: mov eax, var_90
  loc_004A4CDA: mov [ecx+00000004h], eax
  loc_004A4CDD: mov edx, var_8C
  loc_004A4CE3: mov [ecx+00000008h], edx
  loc_004A4CE6: mov eax, var_88
  loc_004A4CEC: mov [ecx+0000000Ch], eax
  loc_004A4CEF: push 00000004h
  loc_004A4CF1: push 00000003h
  loc_004A4CF3: push 00000003h
  loc_004A4CF5: push 0041DFD4h ; "Id_Programacao"
  loc_004A4CFA: mov ecx, var_E0
  loc_004A4D00: mov edx, [ecx]
  loc_004A4D02: mov eax, var_E0
  loc_004A4D08: push eax
  loc_004A4D09: call [edx+00000048h]
  loc_004A4D0C: fnclex
  loc_004A4D0E: mov var_CC, eax
  loc_004A4D14: cmp var_CC, 00000000h
  loc_004A4D1B: jge 004A4D40h
  loc_004A4D1D: push 00000048h
  loc_004A4D1F: push 0041C3F0h
  loc_004A4D24: mov ecx, var_E0
  loc_004A4D2A: push ecx
  loc_004A4D2B: mov edx, var_CC
  loc_004A4D31: push edx
  loc_004A4D32: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A4D38: mov var_12C, eax
  loc_004A4D3E: jmp 004A4D4Ah
  loc_004A4D40: mov var_12C, 00000000h
  loc_004A4D4A: mov eax, var_3C
  loc_004A4D4D: mov var_104, eax
  loc_004A4D53: mov var_3C, 00000000h
  loc_004A4D5A: mov ecx, var_104
  loc_004A4D60: push ecx
  loc_004A4D61: lea edx, var_44
  loc_004A4D64: push edx
  loc_004A4D65: call [004010FCh] ; __vbaObjSet
  loc_004A4D6B: push eax
  loc_004A4D6C: mov eax, var_D4
  loc_004A4D72: mov ecx, [eax]
  loc_004A4D74: mov edx, var_D4
  loc_004A4D7A: push edx
  loc_004A4D7B: call [ecx+00000028h]
  loc_004A4D7E: fnclex
  loc_004A4D80: mov var_D8, eax
  loc_004A4D86: cmp var_D8, 00000000h
  loc_004A4D8D: jge 004A4DB2h
  loc_004A4D8F: push 00000028h
  loc_004A4D91: push 0041C510h
  loc_004A4D96: mov eax, var_D4
  loc_004A4D9C: push eax
  loc_004A4D9D: mov ecx, var_D8
  loc_004A4DA3: push ecx
  loc_004A4DA4: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A4DAA: mov var_130, eax
  loc_004A4DB0: jmp 004A4DBCh
  loc_004A4DB2: mov var_130, 00000000h
  loc_004A4DBC: lea edx, var_40
  loc_004A4DBF: push edx
  loc_004A4DC0: lea eax, var_44
  loc_004A4DC3: push eax
  loc_004A4DC4: push 00000002h
  loc_004A4DC6: call [00401058h] ; __vbaFreeObjList
  loc_004A4DCC: add esp, 0000000Ch
  loc_004A4DCF: mov var_4, 00000015h
  loc_004A4DD6: lea ecx, var_40
  loc_004A4DD9: push ecx
  loc_004A4DDA: mov edx, var_E0
  loc_004A4DE0: mov eax, [edx]
  loc_004A4DE2: mov ecx, var_E0
  loc_004A4DE8: push ecx
  loc_004A4DE9: call [eax+0000004Ch]
  loc_004A4DEC: fnclex
  loc_004A4DEE: mov var_D0, eax
  loc_004A4DF4: cmp var_D0, 00000000h
  loc_004A4DFB: jge 004A4E20h
  loc_004A4DFD: push 0000004Ch
  loc_004A4DFF: push 0041C3F0h
  loc_004A4E04: mov edx, var_E0
  loc_004A4E0A: push edx
  loc_004A4E0B: mov eax, var_D0
  loc_004A4E11: push eax
  loc_004A4E12: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A4E18: mov var_134, eax
  loc_004A4E1E: jmp 004A4E2Ah
  loc_004A4E20: mov var_134, 00000000h
  loc_004A4E2A: mov ecx, var_40
  loc_004A4E2D: mov var_D4, ecx
  loc_004A4E33: mov edx, arg_14
  loc_004A4E36: mov ax, [edx]
  loc_004A4E39: mov var_8C, ax
  loc_004A4E40: mov var_94, 00000002h
  loc_004A4E4A: lea ecx, var_3C
  loc_004A4E4D: push ecx
  loc_004A4E4E: mov eax, 00000010h
  loc_004A4E53: call 0040C690h ; __vbaChkstk
  loc_004A4E58: mov edx, esp
  loc_004A4E5A: mov eax, var_94
  loc_004A4E60: mov [edx], eax
  loc_004A4E62: mov ecx, var_90
  loc_004A4E68: mov [edx+00000004h], ecx
  loc_004A4E6B: mov eax, var_8C
  loc_004A4E71: mov [edx+00000008h], eax
  loc_004A4E74: mov ecx, var_88
  loc_004A4E7A: mov [edx+0000000Ch], ecx
  loc_004A4E7D: push 00000004h
  loc_004A4E7F: push 00000003h
  loc_004A4E81: push 00000003h
  loc_004A4E83: push 0041C678h ; "Cd_Rodada"
  loc_004A4E88: mov edx, var_E0
  loc_004A4E8E: mov eax, [edx]
  loc_004A4E90: mov ecx, var_E0
  loc_004A4E96: push ecx
  loc_004A4E97: call [eax+00000048h]
  loc_004A4E9A: fnclex
  loc_004A4E9C: mov var_CC, eax
  loc_004A4EA2: cmp var_CC, 00000000h
  loc_004A4EA9: jge 004A4ECEh
  loc_004A4EAB: push 00000048h
  loc_004A4EAD: push 0041C3F0h
  loc_004A4EB2: mov edx, var_E0
  loc_004A4EB8: push edx
  loc_004A4EB9: mov eax, var_CC
  loc_004A4EBF: push eax
  loc_004A4EC0: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A4EC6: mov var_138, eax
  loc_004A4ECC: jmp 004A4ED8h
  loc_004A4ECE: mov var_138, 00000000h
  loc_004A4ED8: mov ecx, var_3C
  loc_004A4EDB: mov var_108, ecx
  loc_004A4EE1: mov var_3C, 00000000h
  loc_004A4EE8: mov edx, var_108
  loc_004A4EEE: push edx
  loc_004A4EEF: lea eax, var_44
  loc_004A4EF2: push eax
  loc_004A4EF3: call [004010FCh] ; __vbaObjSet
  loc_004A4EF9: push eax
  loc_004A4EFA: mov ecx, var_D4
  loc_004A4F00: mov edx, [ecx]
  loc_004A4F02: mov eax, var_D4
  loc_004A4F08: push eax
  loc_004A4F09: call [edx+00000028h]
  loc_004A4F0C: fnclex
  loc_004A4F0E: mov var_D8, eax
  loc_004A4F14: cmp var_D8, 00000000h
  loc_004A4F1B: jge 004A4F40h
  loc_004A4F1D: push 00000028h
  loc_004A4F1F: push 0041C510h
  loc_004A4F24: mov ecx, var_D4
  loc_004A4F2A: push ecx
  loc_004A4F2B: mov edx, var_D8
  loc_004A4F31: push edx
  loc_004A4F32: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A4F38: mov var_13C, eax
  loc_004A4F3E: jmp 004A4F4Ah
  loc_004A4F40: mov var_13C, 00000000h
  loc_004A4F4A: lea eax, var_40
  loc_004A4F4D: push eax
  loc_004A4F4E: lea ecx, var_44
  loc_004A4F51: push ecx
  loc_004A4F52: push 00000002h
  loc_004A4F54: call [00401058h] ; __vbaFreeObjList
  loc_004A4F5A: add esp, 0000000Ch
  loc_004A4F5D: mov var_4, 00000017h
  loc_004A4F64: mov var_5C, 80020004h
  loc_004A4F6B: mov var_64, 0000000Ah
  loc_004A4F72: mov var_4C, 80020004h
  loc_004A4F79: mov var_54, 0000000Ah
  loc_004A4F80: lea ecx, var_54
  loc_004A4F83: call [00401310h] ; __vbaFreeVarg
  loc_004A4F89: lea edx, var_3C
  loc_004A4F8C: push edx
  loc_004A4F8D: push FFFFFFFFh
  loc_004A4F8F: lea eax, var_64
  loc_004A4F92: push eax
  loc_004A4F93: lea ecx, var_54
  loc_004A4F96: push ecx
  loc_004A4F97: mov edx, var_E0
  loc_004A4F9D: mov eax, [edx]
  loc_004A4F9F: mov ecx, var_E0
  loc_004A4FA5: push ecx
  loc_004A4FA6: call [eax+00000044h]
  loc_004A4FA9: fnclex
  loc_004A4FAB: mov var_CC, eax
  loc_004A4FB1: cmp var_CC, 00000000h
  loc_004A4FB8: jge 004A4FDDh
  loc_004A4FBA: push 00000044h
  loc_004A4FBC: push 0041C3F0h
  loc_004A4FC1: mov edx, var_E0
  loc_004A4FC7: push edx
  loc_004A4FC8: mov eax, var_CC
  loc_004A4FCE: push eax
  loc_004A4FCF: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A4FD5: mov var_140, eax
  loc_004A4FDB: jmp 004A4FE7h
  loc_004A4FDD: mov var_140, 00000000h
  loc_004A4FE7: lea ecx, var_3C
  loc_004A4FEA: call [004013ACh] ; __vbaFreeObj
  loc_004A4FF0: lea ecx, var_64
  loc_004A4FF3: push ecx
  loc_004A4FF4: lea edx, var_54
  loc_004A4FF7: push edx
  loc_004A4FF8: push 00000002h
  loc_004A4FFA: call [0040104Ch] ; __vbaFreeVarList
  loc_004A5000: add esp, 0000000Ch
  loc_004A5003: mov var_4, 00000019h
  loc_004A500A: push 00000000h
  loc_004A500C: lea eax, var_E0
  loc_004A5012: push eax
  loc_004A5013: call [00401108h] ; __vbaObjSetAddref
  loc_004A5019: jmp 004A5604h
  loc_004A501E: mov var_4, 0000001Dh
  loc_004A5025: mov ecx, [004DC138h]
  loc_004A502B: mov edx, [ecx+0000003Ch]
  loc_004A502E: push edx
  loc_004A502F: lea eax, var_E4
  loc_004A5035: push eax
  loc_004A5036: call [00401108h] ; __vbaObjSetAddref
  loc_004A503C: mov var_4, 0000001Fh
  loc_004A5043: lea ecx, var_3C
  loc_004A5046: push ecx
  loc_004A5047: mov edx, var_E4
  loc_004A504D: mov eax, [edx]
  loc_004A504F: mov ecx, var_E4
  loc_004A5055: push ecx
  loc_004A5056: call [eax+0000004Ch]
  loc_004A5059: fnclex
  loc_004A505B: mov var_CC, eax
  loc_004A5061: cmp var_CC, 00000000h
  loc_004A5068: jge 004A508Dh
  loc_004A506A: push 0000004Ch
  loc_004A506C: push 0041C3F0h
  loc_004A5071: mov edx, var_E4
  loc_004A5077: push edx
  loc_004A5078: mov eax, var_CC
  loc_004A507E: push eax
  loc_004A507F: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A5085: mov var_144, eax
  loc_004A508B: jmp 004A5097h
  loc_004A508D: mov var_144, 00000000h
  loc_004A5097: mov ecx, var_3C
  loc_004A509A: mov var_D0, ecx
  loc_004A50A0: mov var_8C, 0041C864h ; "Data"
  loc_004A50AA: mov var_94, 00000008h
  loc_004A50B4: lea edx, var_40
  loc_004A50B7: push edx
  loc_004A50B8: mov eax, 00000010h
  loc_004A50BD: call 0040C690h ; __vbaChkstk
  loc_004A50C2: mov eax, esp
  loc_004A50C4: mov ecx, var_94
  loc_004A50CA: mov [eax], ecx
  loc_004A50CC: mov edx, var_90
  loc_004A50D2: mov [eax+00000004h], edx
  loc_004A50D5: mov ecx, var_8C
  loc_004A50DB: mov [eax+00000008h], ecx
  loc_004A50DE: mov edx, var_88
  loc_004A50E4: mov [eax+0000000Ch], edx
  loc_004A50E7: mov eax, var_D0
  loc_004A50ED: mov ecx, [eax]
  loc_004A50EF: mov edx, var_D0
  loc_004A50F5: push edx
  loc_004A50F6: call [ecx+00000030h]
  loc_004A50F9: fnclex
  loc_004A50FB: mov var_D4, eax
  loc_004A5101: cmp var_D4, 00000000h
  loc_004A5108: jge 004A512Dh
  loc_004A510A: push 00000030h
  loc_004A510C: push 0041C520h
  loc_004A5111: mov eax, var_D0
  loc_004A5117: push eax
  loc_004A5118: mov ecx, var_D4
  loc_004A511E: push ecx
  loc_004A511F: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A5125: mov var_148, eax
  loc_004A512B: jmp 004A5137h
  loc_004A512D: mov var_148, 00000000h
  loc_004A5137: mov edx, var_40
  loc_004A513A: mov var_D8, edx
  loc_004A5140: mov eax, arg_C
  loc_004A5143: mov ecx, [eax]
  loc_004A5145: mov var_9C, ecx
  loc_004A514B: mov edx, [eax+00000004h]
  loc_004A514E: mov var_98, edx
  loc_004A5154: mov var_A4, 00000007h
  loc_004A515E: mov eax, 00000010h
  loc_004A5163: call 0040C690h ; __vbaChkstk
  loc_004A5168: mov eax, esp
  loc_004A516A: mov ecx, var_A4
  loc_004A5170: mov [eax], ecx
  loc_004A5172: mov edx, var_A0
  loc_004A5178: mov [eax+00000004h], edx
  loc_004A517B: mov ecx, var_9C
  loc_004A5181: mov [eax+00000008h], ecx
  loc_004A5184: mov edx, var_98
  loc_004A518A: mov [eax+0000000Ch], edx
  loc_004A518D: mov eax, var_D8
  loc_004A5193: mov ecx, [eax]
  loc_004A5195: mov edx, var_D8
  loc_004A519B: push edx
  loc_004A519C: call [ecx+0000002Ch]
  loc_004A519F: fnclex
  loc_004A51A1: mov var_DC, eax
  loc_004A51A7: cmp var_DC, 00000000h
  loc_004A51AE: jge 004A51D3h
  loc_004A51B0: push 0000002Ch
  loc_004A51B2: push 0041C530h
  loc_004A51B7: mov eax, var_D8
  loc_004A51BD: push eax
  loc_004A51BE: mov ecx, var_DC
  loc_004A51C4: push ecx
  loc_004A51C5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A51CB: mov var_14C, eax
  loc_004A51D1: jmp 004A51DDh
  loc_004A51D3: mov var_14C, 00000000h
  loc_004A51DD: lea edx, var_40
  loc_004A51E0: push edx
  loc_004A51E1: lea eax, var_3C
  loc_004A51E4: push eax
  loc_004A51E5: push 00000002h
  loc_004A51E7: call [00401058h] ; __vbaFreeObjList
  loc_004A51ED: add esp, 0000000Ch
  loc_004A51F0: mov var_4, 00000021h
  loc_004A51F7: lea ecx, var_3C
  loc_004A51FA: push ecx
  loc_004A51FB: mov edx, var_E4
  loc_004A5201: mov eax, [edx]
  loc_004A5203: mov ecx, var_E4
  loc_004A5209: push ecx
  loc_004A520A: call [eax+0000004Ch]
  loc_004A520D: fnclex
  loc_004A520F: mov var_CC, eax
  loc_004A5215: cmp var_CC, 00000000h
  loc_004A521C: jge 004A5241h
  loc_004A521E: push 0000004Ch
  loc_004A5220: push 0041C3F0h
  loc_004A5225: mov edx, var_E4
  loc_004A522B: push edx
  loc_004A522C: mov eax, var_CC
  loc_004A5232: push eax
  loc_004A5233: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A5239: mov var_150, eax
  loc_004A523F: jmp 004A524Bh
  loc_004A5241: mov var_150, 00000000h
  loc_004A524B: mov ecx, var_3C
  loc_004A524E: mov var_D0, ecx
  loc_004A5254: mov var_8C, 0041DFD4h ; "Id_Programacao"
  loc_004A525E: mov var_94, 00000008h
  loc_004A5268: lea edx, var_40
  loc_004A526B: push edx
  loc_004A526C: mov eax, 00000010h
  loc_004A5271: call 0040C690h ; __vbaChkstk
  loc_004A5276: mov eax, esp
  loc_004A5278: mov ecx, var_94
  loc_004A527E: mov [eax], ecx
  loc_004A5280: mov edx, var_90
  loc_004A5286: mov [eax+00000004h], edx
  loc_004A5289: mov ecx, var_8C
  loc_004A528F: mov [eax+00000008h], ecx
  loc_004A5292: mov edx, var_88
  loc_004A5298: mov [eax+0000000Ch], edx
  loc_004A529B: mov eax, var_D0
  loc_004A52A1: mov ecx, [eax]
  loc_004A52A3: mov edx, var_D0
  loc_004A52A9: push edx
  loc_004A52AA: call [ecx+00000030h]
  loc_004A52AD: fnclex
  loc_004A52AF: mov var_D4, eax
  loc_004A52B5: cmp var_D4, 00000000h
  loc_004A52BC: jge 004A52E1h
  loc_004A52BE: push 00000030h
  loc_004A52C0: push 0041C520h
  loc_004A52C5: mov eax, var_D0
  loc_004A52CB: push eax
  loc_004A52CC: mov ecx, var_D4
  loc_004A52D2: push ecx
  loc_004A52D3: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A52D9: mov var_154, eax
  loc_004A52DF: jmp 004A52EBh
  loc_004A52E1: mov var_154, 00000000h
  loc_004A52EB: mov edx, var_40
  loc_004A52EE: mov var_D8, edx
  loc_004A52F4: mov eax, arg_10
  loc_004A52F7: mov ecx, [eax]
  loc_004A52F9: mov var_9C, ecx
  loc_004A52FF: mov var_A4, 00000003h
  loc_004A5309: mov eax, 00000010h
  loc_004A530E: call 0040C690h ; __vbaChkstk
  loc_004A5313: mov edx, esp
  loc_004A5315: mov eax, var_A4
  loc_004A531B: mov [edx], eax
  loc_004A531D: mov ecx, var_A0
  loc_004A5323: mov [edx+00000004h], ecx
  loc_004A5326: mov eax, var_9C
  loc_004A532C: mov [edx+00000008h], eax
  loc_004A532F: mov ecx, var_98
  loc_004A5335: mov [edx+0000000Ch], ecx
  loc_004A5338: mov edx, var_D8
  loc_004A533E: mov eax, [edx]
  loc_004A5340: mov ecx, var_D8
  loc_004A5346: push ecx
  loc_004A5347: call [eax+0000002Ch]
  loc_004A534A: fnclex
  loc_004A534C: mov var_DC, eax
  loc_004A5352: cmp var_DC, 00000000h
  loc_004A5359: jge 004A537Eh
  loc_004A535B: push 0000002Ch
  loc_004A535D: push 0041C530h
  loc_004A5362: mov edx, var_D8
  loc_004A5368: push edx
  loc_004A5369: mov eax, var_DC
  loc_004A536F: push eax
  loc_004A5370: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A5376: mov var_158, eax
  loc_004A537C: jmp 004A5388h
  loc_004A537E: mov var_158, 00000000h
  loc_004A5388: lea ecx, var_40
  loc_004A538B: push ecx
  loc_004A538C: lea edx, var_3C
  loc_004A538F: push edx
  loc_004A5390: push 00000002h
  loc_004A5392: call [00401058h] ; __vbaFreeObjList
  loc_004A5398: add esp, 0000000Ch
  loc_004A539B: mov var_4, 00000023h
  loc_004A53A2: lea eax, var_3C
  loc_004A53A5: push eax
  loc_004A53A6: mov ecx, var_E4
  loc_004A53AC: mov edx, [ecx]
  loc_004A53AE: mov eax, var_E4
  loc_004A53B4: push eax
  loc_004A53B5: call [edx+0000004Ch]
  loc_004A53B8: fnclex
  loc_004A53BA: mov var_CC, eax
  loc_004A53C0: cmp var_CC, 00000000h
  loc_004A53C7: jge 004A53ECh
  loc_004A53C9: push 0000004Ch
  loc_004A53CB: push 0041C3F0h
  loc_004A53D0: mov ecx, var_E4
  loc_004A53D6: push ecx
  loc_004A53D7: mov edx, var_CC
  loc_004A53DD: push edx
  loc_004A53DE: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A53E4: mov var_15C, eax
  loc_004A53EA: jmp 004A53F6h
  loc_004A53EC: mov var_15C, 00000000h
  loc_004A53F6: mov eax, var_3C
  loc_004A53F9: mov var_D0, eax
  loc_004A53FF: mov var_8C, 0041C678h ; "Cd_Rodada"
  loc_004A5409: mov var_94, 00000008h
  loc_004A5413: lea ecx, var_40
  loc_004A5416: push ecx
  loc_004A5417: mov eax, 00000010h
  loc_004A541C: call 0040C690h ; __vbaChkstk
  loc_004A5421: mov edx, esp
  loc_004A5423: mov eax, var_94
  loc_004A5429: mov [edx], eax
  loc_004A542B: mov ecx, var_90
  loc_004A5431: mov [edx+00000004h], ecx
  loc_004A5434: mov eax, var_8C
  loc_004A543A: mov [edx+00000008h], eax
  loc_004A543D: mov ecx, var_88
  loc_004A5443: mov [edx+0000000Ch], ecx
  loc_004A5446: mov edx, var_D0
  loc_004A544C: mov eax, [edx]
  loc_004A544E: mov ecx, var_D0
  loc_004A5454: push ecx
  loc_004A5455: call [eax+00000030h]
  loc_004A5458: fnclex
  loc_004A545A: mov var_D4, eax
  loc_004A5460: cmp var_D4, 00000000h
  loc_004A5467: jge 004A548Ch
  loc_004A5469: push 00000030h
  loc_004A546B: push 0041C520h
  loc_004A5470: mov edx, var_D0
  loc_004A5476: push edx
  loc_004A5477: mov eax, var_D4
  loc_004A547D: push eax
  loc_004A547E: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A5484: mov var_160, eax
  loc_004A548A: jmp 004A5496h
  loc_004A548C: mov var_160, 00000000h
  loc_004A5496: mov ecx, var_40
  loc_004A5499: mov var_D8, ecx
  loc_004A549F: mov edx, arg_14
  loc_004A54A2: mov ax, [edx]
  loc_004A54A5: mov var_9C, ax
  loc_004A54AC: mov var_A4, 00000002h
  loc_004A54B6: mov eax, 00000010h
  loc_004A54BB: call 0040C690h ; __vbaChkstk
  loc_004A54C0: mov ecx, esp
  loc_004A54C2: mov edx, var_A4
  loc_004A54C8: mov [ecx], edx
  loc_004A54CA: mov eax, var_A0
  loc_004A54D0: mov [ecx+00000004h], eax
  loc_004A54D3: mov edx, var_9C
  loc_004A54D9: mov [ecx+00000008h], edx
  loc_004A54DC: mov eax, var_98
  loc_004A54E2: mov [ecx+0000000Ch], eax
  loc_004A54E5: mov ecx, var_D8
  loc_004A54EB: mov edx, [ecx]
  loc_004A54ED: mov eax, var_D8
  loc_004A54F3: push eax
  loc_004A54F4: call [edx+0000002Ch]
  loc_004A54F7: fnclex
  loc_004A54F9: mov var_DC, eax
  loc_004A54FF: cmp var_DC, 00000000h
  loc_004A5506: jge 004A552Bh
  loc_004A5508: push 0000002Ch
  loc_004A550A: push 0041C530h
  loc_004A550F: mov ecx, var_D8
  loc_004A5515: push ecx
  loc_004A5516: mov edx, var_DC
  loc_004A551C: push edx
  loc_004A551D: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A5523: mov var_164, eax
  loc_004A5529: jmp 004A5535h
  loc_004A552B: mov var_164, 00000000h
  loc_004A5535: lea eax, var_40
  loc_004A5538: push eax
  loc_004A5539: lea ecx, var_3C
  loc_004A553C: push ecx
  loc_004A553D: push 00000002h
  loc_004A553F: call [00401058h] ; __vbaFreeObjList
  loc_004A5545: add esp, 0000000Ch
  loc_004A5548: mov var_4, 00000025h
  loc_004A554F: mov var_5C, 80020004h
  loc_004A5556: mov var_64, 0000000Ah
  loc_004A555D: mov var_4C, 80020004h
  loc_004A5564: mov var_54, 0000000Ah
  loc_004A556B: lea ecx, var_54
  loc_004A556E: call [00401310h] ; __vbaFreeVarg
  loc_004A5574: lea edx, var_3C
  loc_004A5577: push edx
  loc_004A5578: push FFFFFFFFh
  loc_004A557A: lea eax, var_64
  loc_004A557D: push eax
  loc_004A557E: lea ecx, var_54
  loc_004A5581: push ecx
  loc_004A5582: mov edx, var_E4
  loc_004A5588: mov eax, [edx]
  loc_004A558A: mov ecx, var_E4
  loc_004A5590: push ecx
  loc_004A5591: call [eax+00000044h]
  loc_004A5594: fnclex
  loc_004A5596: mov var_CC, eax
  loc_004A559C: cmp var_CC, 00000000h
  loc_004A55A3: jge 004A55C8h
  loc_004A55A5: push 00000044h
  loc_004A55A7: push 0041C3F0h
  loc_004A55AC: mov edx, var_E4
  loc_004A55B2: push edx
  loc_004A55B3: mov eax, var_CC
  loc_004A55B9: push eax
  loc_004A55BA: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A55C0: mov var_168, eax
  loc_004A55C6: jmp 004A55D2h
  loc_004A55C8: mov var_168, 00000000h
  loc_004A55D2: lea ecx, var_3C
  loc_004A55D5: call [004013ACh] ; __vbaFreeObj
  loc_004A55DB: lea ecx, var_64
  loc_004A55DE: push ecx
  loc_004A55DF: lea edx, var_54
  loc_004A55E2: push edx
  loc_004A55E3: push 00000002h
  loc_004A55E5: call [0040104Ch] ; __vbaFreeVarList
  loc_004A55EB: add esp, 0000000Ch
  loc_004A55EE: mov var_4, 00000027h
  loc_004A55F5: push 00000000h
  loc_004A55F7: lea eax, var_E4
  loc_004A55FD: push eax
  loc_004A55FE: call [00401108h] ; __vbaObjSetAddref
  loc_004A5604: mov var_4, 0000002Bh
  loc_004A560B: lea ecx, var_3C
  loc_004A560E: push ecx
  loc_004A560F: mov edx, [004DC138h]
  loc_004A5615: mov eax, [edx+0000003Ch]
  loc_004A5618: mov ecx, [004DC138h]
  loc_004A561E: mov edx, [ecx+0000003Ch]
  loc_004A5621: mov ecx, [edx]
  loc_004A5623: push eax
  loc_004A5624: call [ecx+0000004Ch]
  loc_004A5627: fnclex
  loc_004A5629: mov var_CC, eax
  loc_004A562F: cmp var_CC, 00000000h
  loc_004A5636: jge 004A565Eh
  loc_004A5638: push 0000004Ch
  loc_004A563A: push 0041C3F0h
  loc_004A563F: mov edx, [004DC138h]
  loc_004A5645: mov eax, [edx+0000003Ch]
  loc_004A5648: push eax
  loc_004A5649: mov ecx, var_CC
  loc_004A564F: push ecx
  loc_004A5650: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A5656: mov var_16C, eax
  loc_004A565C: jmp 004A5668h
  loc_004A565E: mov var_16C, 00000000h
  loc_004A5668: mov edx, var_3C
  loc_004A566B: mov var_D0, edx
  loc_004A5671: mov var_8C, 0041C864h ; "Data"
  loc_004A567B: mov var_94, 00000008h
  loc_004A5685: lea eax, var_40
  loc_004A5688: push eax
  loc_004A5689: mov eax, 00000010h
  loc_004A568E: call 0040C690h ; __vbaChkstk
  loc_004A5693: mov ecx, esp
  loc_004A5695: mov edx, var_94
  loc_004A569B: mov [ecx], edx
  loc_004A569D: mov eax, var_90
  loc_004A56A3: mov [ecx+00000004h], eax
  loc_004A56A6: mov edx, var_8C
  loc_004A56AC: mov [ecx+00000008h], edx
  loc_004A56AF: mov eax, var_88
  loc_004A56B5: mov [ecx+0000000Ch], eax
  loc_004A56B8: mov ecx, var_D0
  loc_004A56BE: mov edx, [ecx]
  loc_004A56C0: mov eax, var_D0
  loc_004A56C6: push eax
  loc_004A56C7: call [edx+00000030h]
  loc_004A56CA: fnclex
  loc_004A56CC: mov var_D4, eax
  loc_004A56D2: cmp var_D4, 00000000h
  loc_004A56D9: jge 004A56FEh
  loc_004A56DB: push 00000030h
  loc_004A56DD: push 0041C520h
  loc_004A56E2: mov ecx, var_D0
  loc_004A56E8: push ecx
  loc_004A56E9: mov edx, var_D4
  loc_004A56EF: push edx
  loc_004A56F0: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A56F6: mov var_170, eax
  loc_004A56FC: jmp 004A5708h
  loc_004A56FE: mov var_170, 00000000h
  loc_004A5708: mov eax, var_40
  loc_004A570B: mov var_D8, eax
  loc_004A5711: lea ecx, var_54
  loc_004A5714: push ecx
  loc_004A5715: mov edx, var_D8
  loc_004A571B: mov eax, [edx]
  loc_004A571D: mov ecx, var_D8
  loc_004A5723: push ecx
  loc_004A5724: call [eax+00000028h]
  loc_004A5727: fnclex
  loc_004A5729: mov var_DC, eax
  loc_004A572F: cmp var_DC, 00000000h
  loc_004A5736: jge 004A575Bh
  loc_004A5738: push 00000028h
  loc_004A573A: push 0041C530h
  loc_004A573F: mov edx, var_D8
  loc_004A5745: push edx
  loc_004A5746: mov eax, var_DC
  loc_004A574C: push eax
  loc_004A574D: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A5753: mov var_174, eax
  loc_004A5759: jmp 004A5765h
  loc_004A575B: mov var_174, 00000000h
  loc_004A5765: lea ecx, var_54
  loc_004A5768: push ecx
  loc_004A5769: call [00401278h] ; __vbaDateVar
  loc_004A576F: mov edx, arg_C
  loc_004A5772: fstp real8 ptr [edx]
  loc_004A5774: lea eax, var_40
  loc_004A5777: push eax
  loc_004A5778: lea ecx, var_3C
  loc_004A577B: push ecx
  loc_004A577C: push 00000002h
  loc_004A577E: call [00401058h] ; __vbaFreeObjList
  loc_004A5784: add esp, 0000000Ch
  loc_004A5787: lea ecx, var_54
  loc_004A578A: call [00401034h] ; __vbaFreeVar
  loc_004A5790: mov var_4, 0000002Dh
  loc_004A5797: lea edx, var_3C
  loc_004A579A: push edx
  loc_004A579B: mov eax, [004DC138h]
  loc_004A57A0: mov ecx, [eax+0000003Ch]
  loc_004A57A3: mov edx, [004DC138h]
  loc_004A57A9: mov eax, [edx+0000003Ch]
  loc_004A57AC: mov edx, [eax]
  loc_004A57AE: push ecx
  loc_004A57AF: call [edx+0000004Ch]
  loc_004A57B2: fnclex
  loc_004A57B4: mov var_CC, eax
  loc_004A57BA: cmp var_CC, 00000000h
  loc_004A57C1: jge 004A57E8h
  loc_004A57C3: push 0000004Ch
  loc_004A57C5: push 0041C3F0h
  loc_004A57CA: mov eax, [004DC138h]
  loc_004A57CF: mov ecx, [eax+0000003Ch]
  loc_004A57D2: push ecx
  loc_004A57D3: mov edx, var_CC
  loc_004A57D9: push edx
  loc_004A57DA: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A57E0: mov var_178, eax
  loc_004A57E6: jmp 004A57F2h
  loc_004A57E8: mov var_178, 00000000h
  loc_004A57F2: mov eax, var_3C
  loc_004A57F5: mov var_D0, eax
  loc_004A57FB: mov var_8C, 0041C874h ; "ID_Programacao"
  loc_004A5805: mov var_94, 00000008h
  loc_004A580F: lea ecx, var_40
  loc_004A5812: push ecx
  loc_004A5813: mov eax, 00000010h
  loc_004A5818: call 0040C690h ; __vbaChkstk
  loc_004A581D: mov edx, esp
  loc_004A581F: mov eax, var_94
  loc_004A5825: mov [edx], eax
  loc_004A5827: mov ecx, var_90
  loc_004A582D: mov [edx+00000004h], ecx
  loc_004A5830: mov eax, var_8C
  loc_004A5836: mov [edx+00000008h], eax
  loc_004A5839: mov ecx, var_88
  loc_004A583F: mov [edx+0000000Ch], ecx
  loc_004A5842: mov edx, var_D0
  loc_004A5848: mov eax, [edx]
  loc_004A584A: mov ecx, var_D0
  loc_004A5850: push ecx
  loc_004A5851: call [eax+00000030h]
  loc_004A5854: fnclex
  loc_004A5856: mov var_D4, eax
  loc_004A585C: cmp var_D4, 00000000h
  loc_004A5863: jge 004A5888h
  loc_004A5865: push 00000030h
  loc_004A5867: push 0041C520h
  loc_004A586C: mov edx, var_D0
  loc_004A5872: push edx
  loc_004A5873: mov eax, var_D4
  loc_004A5879: push eax
  loc_004A587A: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A5880: mov var_17C, eax
  loc_004A5886: jmp 004A5892h
  loc_004A5888: mov var_17C, 00000000h
  loc_004A5892: mov ecx, var_40
  loc_004A5895: mov var_D8, ecx
  loc_004A589B: lea edx, var_54
  loc_004A589E: push edx
  loc_004A589F: mov eax, var_D8
  loc_004A58A5: mov ecx, [eax]
  loc_004A58A7: mov edx, var_D8
  loc_004A58AD: push edx
  loc_004A58AE: call [ecx+00000028h]
  loc_004A58B1: fnclex
  loc_004A58B3: mov var_DC, eax
  loc_004A58B9: cmp var_DC, 00000000h
  loc_004A58C0: jge 004A58E5h
  loc_004A58C2: push 00000028h
  loc_004A58C4: push 0041C530h
  loc_004A58C9: mov eax, var_D8
  loc_004A58CF: push eax
  loc_004A58D0: mov ecx, var_DC
  loc_004A58D6: push ecx
  loc_004A58D7: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A58DD: mov var_180, eax
  loc_004A58E3: jmp 004A58EFh
  loc_004A58E5: mov var_180, 00000000h
  loc_004A58EF: lea edx, var_54
  loc_004A58F2: push edx
  loc_004A58F3: call [004012E8h] ; __vbaI4Var
  loc_004A58F9: mov ecx, arg_10
  loc_004A58FC: mov [ecx], eax
  loc_004A58FE: lea edx, var_40
  loc_004A5901: push edx
  loc_004A5902: lea eax, var_3C
  loc_004A5905: push eax
  loc_004A5906: push 00000002h
  loc_004A5908: call [00401058h] ; __vbaFreeObjList
  loc_004A590E: add esp, 0000000Ch
  loc_004A5911: lea ecx, var_54
  loc_004A5914: call [00401034h] ; __vbaFreeVar
  loc_004A591A: mov var_4, 0000002Fh
  loc_004A5921: lea ecx, var_3C
  loc_004A5924: push ecx
  loc_004A5925: mov edx, [004DC138h]
  loc_004A592B: mov eax, [edx+0000003Ch]
  loc_004A592E: mov ecx, [004DC138h]
  loc_004A5934: mov edx, [ecx+0000003Ch]
  loc_004A5937: mov ecx, [edx]
  loc_004A5939: push eax
  loc_004A593A: call [ecx+0000004Ch]
  loc_004A593D: fnclex
  loc_004A593F: mov var_CC, eax
  loc_004A5945: cmp var_CC, 00000000h
  loc_004A594C: jge 004A5974h
  loc_004A594E: push 0000004Ch
  loc_004A5950: push 0041C3F0h
  loc_004A5955: mov edx, [004DC138h]
  loc_004A595B: mov eax, [edx+0000003Ch]
  loc_004A595E: push eax
  loc_004A595F: mov ecx, var_CC
  loc_004A5965: push ecx
  loc_004A5966: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A596C: mov var_184, eax
  loc_004A5972: jmp 004A597Eh
  loc_004A5974: mov var_184, 00000000h
  loc_004A597E: mov edx, var_3C
  loc_004A5981: mov var_D0, edx
  loc_004A5987: mov var_8C, 0041C678h ; "Cd_Rodada"
  loc_004A5991: mov var_94, 00000008h
  loc_004A599B: lea eax, var_40
  loc_004A599E: push eax
  loc_004A599F: mov eax, 00000010h
  loc_004A59A4: call 0040C690h ; __vbaChkstk
  loc_004A59A9: mov ecx, esp
  loc_004A59AB: mov edx, var_94
  loc_004A59B1: mov [ecx], edx
  loc_004A59B3: mov eax, var_90
  loc_004A59B9: mov [ecx+00000004h], eax
  loc_004A59BC: mov edx, var_8C
  loc_004A59C2: mov [ecx+00000008h], edx
  loc_004A59C5: mov eax, var_88
  loc_004A59CB: mov [ecx+0000000Ch], eax
  loc_004A59CE: mov ecx, var_D0
  loc_004A59D4: mov edx, [ecx]
  loc_004A59D6: mov eax, var_D0
  loc_004A59DC: push eax
  loc_004A59DD: call [edx+00000030h]
  loc_004A59E0: fnclex
  loc_004A59E2: mov var_D4, eax
  loc_004A59E8: cmp var_D4, 00000000h
  loc_004A59EF: jge 004A5A14h
  loc_004A59F1: push 00000030h
  loc_004A59F3: push 0041C520h
  loc_004A59F8: mov ecx, var_D0
  loc_004A59FE: push ecx
  loc_004A59FF: mov edx, var_D4
  loc_004A5A05: push edx
  loc_004A5A06: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A5A0C: mov var_188, eax
  loc_004A5A12: jmp 004A5A1Eh
  loc_004A5A14: mov var_188, 00000000h
  loc_004A5A1E: mov eax, var_40
  loc_004A5A21: mov var_D8, eax
  loc_004A5A27: lea ecx, var_54
  loc_004A5A2A: push ecx
  loc_004A5A2B: mov edx, var_D8
  loc_004A5A31: mov eax, [edx]
  loc_004A5A33: mov ecx, var_D8
  loc_004A5A39: push ecx
  loc_004A5A3A: call [eax+00000028h]
  loc_004A5A3D: fnclex
  loc_004A5A3F: mov var_DC, eax
  loc_004A5A45: cmp var_DC, 00000000h
  loc_004A5A4C: jge 004A5A71h
  loc_004A5A4E: push 00000028h
  loc_004A5A50: push 0041C530h
  loc_004A5A55: mov edx, var_D8
  loc_004A5A5B: push edx
  loc_004A5A5C: mov eax, var_DC
  loc_004A5A62: push eax
  loc_004A5A63: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A5A69: mov var_18C, eax
  loc_004A5A6F: jmp 004A5A7Bh
  loc_004A5A71: mov var_18C, 00000000h
  loc_004A5A7B: lea ecx, var_54
  loc_004A5A7E: push ecx
  loc_004A5A7F: call [0040127Ch] ; __vbaI2Var
  loc_004A5A85: mov edx, arg_14
  loc_004A5A88: mov [edx], ax
  loc_004A5A8B: lea eax, var_40
  loc_004A5A8E: push eax
  loc_004A5A8F: lea ecx, var_3C
  loc_004A5A92: push ecx
  loc_004A5A93: push 00000002h
  loc_004A5A95: call [00401058h] ; __vbaFreeObjList
  loc_004A5A9B: add esp, 0000000Ch
  loc_004A5A9E: lea ecx, var_54
  loc_004A5AA1: call [00401034h] ; __vbaFreeVar
  loc_004A5AA7: jmp 004A5CB2h
  loc_004A5AAC: mov var_4, 00000032h
  loc_004A5AB3: mov edx, 0041DFA0h ; "sp_AtuInfoRodada_Config"
  loc_004A5AB8: lea ecx, var_38
  loc_004A5ABB: call [004012B8h] ; __vbaStrCopy
  loc_004A5AC1: mov edx, 00418534h ; "qryBINGO"
  loc_004A5AC6: lea ecx, var_34
  loc_004A5AC9: call [004012B8h] ; __vbaStrCopy
  loc_004A5ACF: lea edx, var_38
  loc_004A5AD2: push edx
  loc_004A5AD3: lea eax, var_34
  loc_004A5AD6: push eax
  loc_004A5AD7: call 004D89D0h
  loc_004A5ADC: mov var_E8, eax
  loc_004A5AE2: lea ecx, var_38
  loc_004A5AE5: push ecx
  loc_004A5AE6: lea edx, var_34
  loc_004A5AE9: push edx
  loc_004A5AEA: push 00000002h
  loc_004A5AEC: call [004012C8h] ; __vbaFreeStrList
  loc_004A5AF2: add esp, 0000000Ch
  loc_004A5AF5: mov eax, var_E8
  loc_004A5AFB: mov var_190, eax
  loc_004A5B01: cmp var_190, 00000003h
  loc_004A5B08: jz 004A5B2Eh
  loc_004A5B0A: cmp var_190, 00000004h
  loc_004A5B11: jz 004A5C92h
  loc_004A5B17: cmp var_190, 00000005h
  loc_004A5B1E: jz 004A5CA3h
  loc_004A5B24: jmp 004A5CB2h
  loc_004A5B29: jmp 004A5CB2h
  loc_004A5B2E: mov var_4, 00000034h
  loc_004A5B35: call [004012DCh] ; rtcErrObj
  loc_004A5B3B: push eax
  loc_004A5B3C: lea ecx, var_40
  loc_004A5B3F: push ecx
  loc_004A5B40: call [004010FCh] ; __vbaObjSet
  loc_004A5B46: mov var_D4, eax
  loc_004A5B4C: mov var_7C, 80020004h
  loc_004A5B53: mov var_84, 0000000Ah
  loc_004A5B5D: mov var_6C, 80020004h
  loc_004A5B64: mov var_74, 0000000Ah
  loc_004A5B6B: mov var_5C, 80020004h
  loc_004A5B72: mov var_64, 0000000Ah
  loc_004A5B79: mov var_4C, 80020004h
  loc_004A5B80: mov var_54, 0000000Ah
  loc_004A5B87: call [004012DCh] ; rtcErrObj
  loc_004A5B8D: push eax
  loc_004A5B8E: lea edx, var_3C
  loc_004A5B91: push edx
  loc_004A5B92: call [004010FCh] ; __vbaObjSet
  loc_004A5B98: mov var_CC, eax
  loc_004A5B9E: lea eax, var_C8
  loc_004A5BA4: push eax
  loc_004A5BA5: mov ecx, var_CC
  loc_004A5BAB: mov edx, [ecx]
  loc_004A5BAD: mov eax, var_CC
  loc_004A5BB3: push eax
  loc_004A5BB4: call [edx+0000001Ch]
  loc_004A5BB7: fnclex
  loc_004A5BB9: mov var_D0, eax
  loc_004A5BBF: cmp var_D0, 00000000h
  loc_004A5BC6: jge 004A5BEBh
  loc_004A5BC8: push 0000001Ch
  loc_004A5BCA: push 004188D4h
  loc_004A5BCF: mov ecx, var_CC
  loc_004A5BD5: push ecx
  loc_004A5BD6: mov edx, var_D0
  loc_004A5BDC: push edx
  loc_004A5BDD: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A5BE3: mov var_194, eax
  loc_004A5BE9: jmp 004A5BF5h
  loc_004A5BEB: mov var_194, 00000000h
  loc_004A5BF5: lea eax, var_84
  loc_004A5BFB: push eax
  loc_004A5BFC: lea ecx, var_74
  loc_004A5BFF: push ecx
  loc_004A5C00: lea edx, var_64
  loc_004A5C03: push edx
  loc_004A5C04: lea eax, var_54
  loc_004A5C07: push eax
  loc_004A5C08: mov ecx, var_C8
  loc_004A5C0E: push ecx
  loc_004A5C0F: mov edx, var_D4
  loc_004A5C15: mov eax, [edx]
  loc_004A5C17: mov ecx, var_D4
  loc_004A5C1D: push ecx
  loc_004A5C1E: call [eax+00000044h]
  loc_004A5C21: fnclex
  loc_004A5C23: mov var_D8, eax
  loc_004A5C29: cmp var_D8, 00000000h
  loc_004A5C30: jge 004A5C55h
  loc_004A5C32: push 00000044h
  loc_004A5C34: push 004188D4h
  loc_004A5C39: mov edx, var_D4
  loc_004A5C3F: push edx
  loc_004A5C40: mov eax, var_D8
  loc_004A5C46: push eax
  loc_004A5C47: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A5C4D: mov var_198, eax
  loc_004A5C53: jmp 004A5C5Fh
  loc_004A5C55: mov var_198, 00000000h
  loc_004A5C5F: lea ecx, var_40
  loc_004A5C62: push ecx
  loc_004A5C63: lea edx, var_3C
  loc_004A5C66: push edx
  loc_004A5C67: push 00000002h
  loc_004A5C69: call [00401058h] ; __vbaFreeObjList
  loc_004A5C6F: add esp, 0000000Ch
  loc_004A5C72: lea eax, var_84
  loc_004A5C78: push eax
  loc_004A5C79: lea ecx, var_74
  loc_004A5C7C: push ecx
  loc_004A5C7D: lea edx, var_64
  loc_004A5C80: push edx
  loc_004A5C81: lea eax, var_54
  loc_004A5C84: push eax
  loc_004A5C85: push 00000004h
  loc_004A5C87: call [0040104Ch] ; __vbaFreeVarList
  loc_004A5C8D: add esp, 00000014h
  loc_004A5C90: jmp 004A5CB2h
  loc_004A5C92: mov var_4, 00000036h
  loc_004A5C99: push FFFFFFFEh
  loc_004A5C9B: call [0040107Ch] ; __vbaResume
  loc_004A5CA1: jmp 004A5CB2h
  loc_004A5CA3: mov var_4, 00000038h
  loc_004A5CAA: push FFFFFFFFh
  loc_004A5CAC: call [0040107Ch] ; __vbaResume
  loc_004A5CB2: call [004010E0h] ; __vbaExitProc
  loc_004A5CB8: fwait
  loc_004A5CB9: push 004A5D36h
  loc_004A5CBE: jmp 004A5D1Ch
  loc_004A5CC0: mov ecx, var_10
  loc_004A5CC3: and ecx, 00000004h
  loc_004A5CC6: test ecx, ecx
  loc_004A5CC8: jz 004A5CD3h
  loc_004A5CCA: lea ecx, var_30
  loc_004A5CCD: call [00401034h] ; __vbaFreeVar
  loc_004A5CD3: lea edx, var_38
  loc_004A5CD6: push edx
  loc_004A5CD7: lea eax, var_34
  loc_004A5CDA: push eax
  loc_004A5CDB: push 00000002h
  loc_004A5CDD: call [004012C8h] ; __vbaFreeStrList
  loc_004A5CE3: add esp, 0000000Ch
  loc_004A5CE6: lea ecx, var_44
  loc_004A5CE9: push ecx
  loc_004A5CEA: lea edx, var_40
  loc_004A5CED: push edx
  loc_004A5CEE: lea eax, var_3C
  loc_004A5CF1: push eax
  loc_004A5CF2: push 00000003h
  loc_004A5CF4: call [00401058h] ; __vbaFreeObjList
  loc_004A5CFA: add esp, 00000010h
  loc_004A5CFD: lea ecx, var_84
  loc_004A5D03: push ecx
  loc_004A5D04: lea edx, var_74
  loc_004A5D07: push edx
  loc_004A5D08: lea eax, var_64
  loc_004A5D0B: push eax
  loc_004A5D0C: lea ecx, var_54
  loc_004A5D0F: push ecx
  loc_004A5D10: push 00000004h
  loc_004A5D12: call [0040104Ch] ; __vbaFreeVarList
  loc_004A5D18: add esp, 00000014h
  loc_004A5D1B: ret
  loc_004A5D1C: lea edx, var_E4
  loc_004A5D22: push edx
  loc_004A5D23: lea eax, var_E0
  loc_004A5D29: push eax
  loc_004A5D2A: push 00000002h
  loc_004A5D2C: call [00401058h] ; __vbaFreeObjList
  loc_004A5D32: add esp, 0000000Ch
  loc_004A5D35: ret
  loc_004A5D36: mov ecx, arg_8
  loc_004A5D39: mov edx, var_30
  loc_004A5D3C: mov [ecx], edx
  loc_004A5D3E: mov eax, var_2C
  loc_004A5D41: mov [ecx+00000004h], eax
  loc_004A5D44: mov edx, var_28
  loc_004A5D47: mov [ecx+00000008h], edx
  loc_004A5D4A: mov eax, var_24
  loc_004A5D4D: mov [ecx+0000000Ch], eax
  loc_004A5D50: mov eax, arg_8
  loc_004A5D53: mov ecx, var_20
  loc_004A5D56: mov fs:[00000000h], ecx
  loc_004A5D5D: pop edi
  loc_004A5D5E: pop esi
  loc_004A5D5F: pop ebx
  loc_004A5D60: mov esp, ebp
  loc_004A5D62: pop ebp
  loc_004A5D63: retn 0010h
End Function

Private Function Proc_11_7_4A5D70() '4A5D70
  loc_004A5D70: push ebp
  loc_004A5D71: mov ebp, esp
  loc_004A5D73: sub esp, 00000018h
  loc_004A5D76: push 0040C696h ; __vbaExceptHandler
  loc_004A5D7B: mov eax, fs:[00000000h]
  loc_004A5D81: push eax
  loc_004A5D82: mov fs:[00000000h], esp
  loc_004A5D89: mov eax, 00000170h
  loc_004A5D8E: call 0040C690h ; __vbaChkstk
  loc_004A5D93: push ebx
  loc_004A5D94: push esi
  loc_004A5D95: push edi
  loc_004A5D96: mov var_18, esp
  loc_004A5D99: mov var_14, 00405F98h ; "~"
  loc_004A5DA0: mov var_10, 00000000h
  loc_004A5DA7: mov var_C, 00000000h
  loc_004A5DAE: mov var_4, 00000001h
  loc_004A5DB5: mov var_4, 00000002h
  loc_004A5DBC: push 00000001h
  loc_004A5DBE: call [004010F8h] ; __vbaOnError
  loc_004A5DC4: mov var_4, 00000005h
  loc_004A5DCB: push 00000000h
  loc_004A5DCD: mov eax, [004DC138h]
  loc_004A5DD2: mov ecx, [eax+00000040h]
  loc_004A5DD5: push ecx
  loc_004A5DD6: call [00401200h] ; __vbaObjIs
  loc_004A5DDC: movsx edx, ax
  loc_004A5DDF: test edx, edx
  loc_004A5DE1: jz 004A66CDh
  loc_004A5DE7: mov var_4, 00000007h
  loc_004A5DEE: push 0041C3E0h
  loc_004A5DF3: call [004011ECh] ; __vbaNew
  loc_004A5DF9: push eax
  loc_004A5DFA: lea eax, var_3C
  loc_004A5DFD: push eax
  loc_004A5DFE: call [004010FCh] ; __vbaObjSet
  loc_004A5E04: push eax
  loc_004A5E05: mov ecx, [004DC138h]
  loc_004A5E0B: add ecx, 00000040h
  loc_004A5E0E: push ecx
  loc_004A5E0F: call [00401108h] ; __vbaObjSetAddref
  loc_004A5E15: lea ecx, var_3C
  loc_004A5E18: call [004013ACh] ; __vbaFreeObj
  loc_004A5E1E: mov var_4, 00000009h
  loc_004A5E25: mov edx, [004DC138h]
  loc_004A5E2B: mov eax, [edx+00000040h]
  loc_004A5E2E: push eax
  loc_004A5E2F: lea ecx, var_E0
  loc_004A5E35: push ecx
  loc_004A5E36: call [00401108h] ; __vbaObjSetAddref
  loc_004A5E3C: mov var_4, 0000000Bh
  loc_004A5E43: cmp [004DC0A8h], 00000000h
  loc_004A5E4A: jnz 004A5E68h
  loc_004A5E4C: push 004DC0A8h
  loc_004A5E51: push 00419654h
  loc_004A5E56: call [0040129Ch] ; __vbaNew2
  loc_004A5E5C: mov var_110, 004DC0A8h
  loc_004A5E66: jmp 004A5E72h
  loc_004A5E68: mov var_110, 004DC0A8h
  loc_004A5E72: mov edx, var_110
  loc_004A5E78: mov eax, [edx]
  loc_004A5E7A: mov var_8C, eax
  loc_004A5E80: mov var_94, 00000009h
  loc_004A5E8A: mov eax, 00000010h
  loc_004A5E8F: call 0040C690h ; __vbaChkstk
  loc_004A5E94: mov ecx, esp
  loc_004A5E96: mov edx, var_94
  loc_004A5E9C: mov [ecx], edx
  loc_004A5E9E: mov eax, var_90
  loc_004A5EA4: mov [ecx+00000004h], eax
  loc_004A5EA7: mov edx, var_8C
  loc_004A5EAD: mov [ecx+00000008h], edx
  loc_004A5EB0: mov eax, var_88
  loc_004A5EB6: mov [ecx+0000000Ch], eax
  loc_004A5EB9: mov ecx, var_E0
  loc_004A5EBF: mov edx, [ecx]
  loc_004A5EC1: mov eax, var_E0
  loc_004A5EC7: push eax
  loc_004A5EC8: call [edx+00000028h]
  loc_004A5ECB: fnclex
  loc_004A5ECD: mov var_CC, eax
  loc_004A5ED3: cmp var_CC, 00000000h
  loc_004A5EDA: jge 004A5EFFh
  loc_004A5EDC: push 00000028h
  loc_004A5EDE: push 0041C3F0h
  loc_004A5EE3: mov ecx, var_E0
  loc_004A5EE9: push ecx
  loc_004A5EEA: mov edx, var_CC
  loc_004A5EF0: push edx
  loc_004A5EF1: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A5EF7: mov var_114, eax
  loc_004A5EFD: jmp 004A5F09h
  loc_004A5EFF: mov var_114, 00000000h
  loc_004A5F09: mov var_4, 0000000Dh
  loc_004A5F10: push 00000004h
  loc_004A5F12: mov eax, var_E0
  loc_004A5F18: mov ecx, [eax]
  loc_004A5F1A: mov edx, var_E0
  loc_004A5F20: push edx
  loc_004A5F21: call [ecx+00000050h]
  loc_004A5F24: fnclex
  loc_004A5F26: mov var_CC, eax
  loc_004A5F2C: cmp var_CC, 00000000h
  loc_004A5F33: jge 004A5F58h
  loc_004A5F35: push 00000050h
  loc_004A5F37: push 0041C3F0h
  loc_004A5F3C: mov eax, var_E0
  loc_004A5F42: push eax
  loc_004A5F43: mov ecx, var_CC
  loc_004A5F49: push ecx
  loc_004A5F4A: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A5F50: mov var_118, eax
  loc_004A5F56: jmp 004A5F62h
  loc_004A5F58: mov var_118, 00000000h
  loc_004A5F62: mov var_4, 0000000Fh
  loc_004A5F69: push 0041E020h ; "sp_EfetivaCompraCartelas"
  loc_004A5F6E: mov edx, var_E0
  loc_004A5F74: mov eax, [edx]
  loc_004A5F76: mov ecx, var_E0
  loc_004A5F7C: push ecx
  loc_004A5F7D: call [eax+00000030h]
  loc_004A5F80: fnclex
  loc_004A5F82: mov var_CC, eax
  loc_004A5F88: cmp var_CC, 00000000h
  loc_004A5F8F: jge 004A5FB4h
  loc_004A5F91: push 00000030h
  loc_004A5F93: push 0041C3F0h
  loc_004A5F98: mov edx, var_E0
  loc_004A5F9E: push edx
  loc_004A5F9F: mov eax, var_CC
  loc_004A5FA5: push eax
  loc_004A5FA6: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A5FAC: mov var_11C, eax
  loc_004A5FB2: jmp 004A5FBEh
  loc_004A5FB4: mov var_11C, 00000000h
  loc_004A5FBE: mov var_4, 00000011h
  loc_004A5FC5: lea ecx, var_40
  loc_004A5FC8: push ecx
  loc_004A5FC9: mov edx, var_E0
  loc_004A5FCF: mov eax, [edx]
  loc_004A5FD1: mov ecx, var_E0
  loc_004A5FD7: push ecx
  loc_004A5FD8: call [eax+0000004Ch]
  loc_004A5FDB: fnclex
  loc_004A5FDD: mov var_D0, eax
  loc_004A5FE3: cmp var_D0, 00000000h
  loc_004A5FEA: jge 004A600Fh
  loc_004A5FEC: push 0000004Ch
  loc_004A5FEE: push 0041C3F0h
  loc_004A5FF3: mov edx, var_E0
  loc_004A5FF9: push edx
  loc_004A5FFA: mov eax, var_D0
  loc_004A6000: push eax
  loc_004A6001: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A6007: mov var_120, eax
  loc_004A600D: jmp 004A6019h
  loc_004A600F: mov var_120, 00000000h
  loc_004A6019: mov ecx, var_40
  loc_004A601C: mov var_D4, ecx
  loc_004A6022: mov edx, arg_C
  loc_004A6025: mov eax, [edx]
  loc_004A6027: mov var_8C, eax
  loc_004A602D: mov var_94, 00000003h
  loc_004A6037: lea ecx, var_3C
  loc_004A603A: push ecx
  loc_004A603B: mov eax, 00000010h
  loc_004A6040: call 0040C690h ; __vbaChkstk
  loc_004A6045: mov edx, esp
  loc_004A6047: mov eax, var_94
  loc_004A604D: mov [edx], eax
  loc_004A604F: mov ecx, var_90
  loc_004A6055: mov [edx+00000004h], ecx
  loc_004A6058: mov eax, var_8C
  loc_004A605E: mov [edx+00000008h], eax
  loc_004A6061: mov ecx, var_88
  loc_004A6067: mov [edx+0000000Ch], ecx
  loc_004A606A: push 00000004h
  loc_004A606C: push 00000001h
  loc_004A606E: push 00000003h
  loc_004A6070: push 0041C4F8h ; "Cd_Jogador"
  loc_004A6075: mov edx, var_E0
  loc_004A607B: mov eax, [edx]
  loc_004A607D: mov ecx, var_E0
  loc_004A6083: push ecx
  loc_004A6084: call [eax+00000048h]
  loc_004A6087: fnclex
  loc_004A6089: mov var_CC, eax
  loc_004A608F: cmp var_CC, 00000000h
  loc_004A6096: jge 004A60BBh
  loc_004A6098: push 00000048h
  loc_004A609A: push 0041C3F0h
  loc_004A609F: mov edx, var_E0
  loc_004A60A5: push edx
  loc_004A60A6: mov eax, var_CC
  loc_004A60AC: push eax
  loc_004A60AD: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A60B3: mov var_124, eax
  loc_004A60B9: jmp 004A60C5h
  loc_004A60BB: mov var_124, 00000000h
  loc_004A60C5: mov ecx, var_3C
  loc_004A60C8: mov var_100, ecx
  loc_004A60CE: mov var_3C, 00000000h
  loc_004A60D5: mov edx, var_100
  loc_004A60DB: push edx
  loc_004A60DC: lea eax, var_44
  loc_004A60DF: push eax
  loc_004A60E0: call [004010FCh] ; __vbaObjSet
  loc_004A60E6: push eax
  loc_004A60E7: mov ecx, var_D4
  loc_004A60ED: mov edx, [ecx]
  loc_004A60EF: mov eax, var_D4
  loc_004A60F5: push eax
  loc_004A60F6: call [edx+00000028h]
  loc_004A60F9: fnclex
  loc_004A60FB: mov var_D8, eax
  loc_004A6101: cmp var_D8, 00000000h
  loc_004A6108: jge 004A612Dh
  loc_004A610A: push 00000028h
  loc_004A610C: push 0041C510h
  loc_004A6111: mov ecx, var_D4
  loc_004A6117: push ecx
  loc_004A6118: mov edx, var_D8
  loc_004A611E: push edx
  loc_004A611F: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A6125: mov var_128, eax
  loc_004A612B: jmp 004A6137h
  loc_004A612D: mov var_128, 00000000h
  loc_004A6137: lea eax, var_40
  loc_004A613A: push eax
  loc_004A613B: lea ecx, var_44
  loc_004A613E: push ecx
  loc_004A613F: push 00000002h
  loc_004A6141: call [00401058h] ; __vbaFreeObjList
  loc_004A6147: add esp, 0000000Ch
  loc_004A614A: mov var_4, 00000013h
  loc_004A6151: lea edx, var_40
  loc_004A6154: push edx
  loc_004A6155: mov eax, var_E0
  loc_004A615B: mov ecx, [eax]
  loc_004A615D: mov edx, var_E0
  loc_004A6163: push edx
  loc_004A6164: call [ecx+0000004Ch]
  loc_004A6167: fnclex
  loc_004A6169: mov var_D0, eax
  loc_004A616F: cmp var_D0, 00000000h
  loc_004A6176: jge 004A619Bh
  loc_004A6178: push 0000004Ch
  loc_004A617A: push 0041C3F0h
  loc_004A617F: mov eax, var_E0
  loc_004A6185: push eax
  loc_004A6186: mov ecx, var_D0
  loc_004A618C: push ecx
  loc_004A618D: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A6193: mov var_12C, eax
  loc_004A6199: jmp 004A61A5h
  loc_004A619B: mov var_12C, 00000000h
  loc_004A61A5: mov edx, var_40
  loc_004A61A8: mov var_D4, edx
  loc_004A61AE: mov eax, arg_10
  loc_004A61B1: mov cx, [eax]
  loc_004A61B4: mov var_8C, cx
  loc_004A61BB: mov var_94, 00000002h
  loc_004A61C5: lea edx, var_3C
  loc_004A61C8: push edx
  loc_004A61C9: mov eax, 00000010h
  loc_004A61CE: call 0040C690h ; __vbaChkstk
  loc_004A61D3: mov eax, esp
  loc_004A61D5: mov ecx, var_94
  loc_004A61DB: mov [eax], ecx
  loc_004A61DD: mov edx, var_90
  loc_004A61E3: mov [eax+00000004h], edx
  loc_004A61E6: mov ecx, var_8C
  loc_004A61EC: mov [eax+00000008h], ecx
  loc_004A61EF: mov edx, var_88
  loc_004A61F5: mov [eax+0000000Ch], edx
  loc_004A61F8: push 00000004h
  loc_004A61FA: push 00000001h
  loc_004A61FC: push 00000003h
  loc_004A61FE: push 0041E058h ; "Qt"
  loc_004A6203: mov eax, var_E0
  loc_004A6209: mov ecx, [eax]
  loc_004A620B: mov edx, var_E0
  loc_004A6211: push edx
  loc_004A6212: call [ecx+00000048h]
  loc_004A6215: fnclex
  loc_004A6217: mov var_CC, eax
  loc_004A621D: cmp var_CC, 00000000h
  loc_004A6224: jge 004A6249h
  loc_004A6226: push 00000048h
  loc_004A6228: push 0041C3F0h
  loc_004A622D: mov eax, var_E0
  loc_004A6233: push eax
  loc_004A6234: mov ecx, var_CC
  loc_004A623A: push ecx
  loc_004A623B: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A6241: mov var_130, eax
  loc_004A6247: jmp 004A6253h
  loc_004A6249: mov var_130, 00000000h
  loc_004A6253: mov edx, var_3C
  loc_004A6256: mov var_104, edx
  loc_004A625C: mov var_3C, 00000000h
  loc_004A6263: mov eax, var_104
  loc_004A6269: push eax
  loc_004A626A: lea ecx, var_44
  loc_004A626D: push ecx
  loc_004A626E: call [004010FCh] ; __vbaObjSet
  loc_004A6274: push eax
  loc_004A6275: mov edx, var_D4
  loc_004A627B: mov eax, [edx]
  loc_004A627D: mov ecx, var_D4
  loc_004A6283: push ecx
  loc_004A6284: call [eax+00000028h]
  loc_004A6287: fnclex
  loc_004A6289: mov var_D8, eax
  loc_004A628F: cmp var_D8, 00000000h
  loc_004A6296: jge 004A62BBh
  loc_004A6298: push 00000028h
  loc_004A629A: push 0041C510h
  loc_004A629F: mov edx, var_D4
  loc_004A62A5: push edx
  loc_004A62A6: mov eax, var_D8
  loc_004A62AC: push eax
  loc_004A62AD: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A62B3: mov var_134, eax
  loc_004A62B9: jmp 004A62C5h
  loc_004A62BB: mov var_134, 00000000h
  loc_004A62C5: lea ecx, var_40
  loc_004A62C8: push ecx
  loc_004A62C9: lea edx, var_44
  loc_004A62CC: push edx
  loc_004A62CD: push 00000002h
  loc_004A62CF: call [00401058h] ; __vbaFreeObjList
  loc_004A62D5: add esp, 0000000Ch
  loc_004A62D8: mov var_4, 00000015h
  loc_004A62DF: lea eax, var_40
  loc_004A62E2: push eax
  loc_004A62E3: mov ecx, var_E0
  loc_004A62E9: mov edx, [ecx]
  loc_004A62EB: mov eax, var_E0
  loc_004A62F1: push eax
  loc_004A62F2: call [edx+0000004Ch]
  loc_004A62F5: fnclex
  loc_004A62F7: mov var_D0, eax
  loc_004A62FD: cmp var_D0, 00000000h
  loc_004A6304: jge 004A6329h
  loc_004A6306: push 0000004Ch
  loc_004A6308: push 0041C3F0h
  loc_004A630D: mov ecx, var_E0
  loc_004A6313: push ecx
  loc_004A6314: mov edx, var_D0
  loc_004A631A: push edx
  loc_004A631B: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A6321: mov var_138, eax
  loc_004A6327: jmp 004A6333h
  loc_004A6329: mov var_138, 00000000h
  loc_004A6333: mov eax, var_40
  loc_004A6336: mov var_D4, eax
  loc_004A633C: mov ecx, arg_14
  loc_004A633F: mov dx, [ecx]
  loc_004A6342: mov var_8C, dx
  loc_004A6349: mov var_94, 0000000Bh
  loc_004A6353: lea eax, var_3C
  loc_004A6356: push eax
  loc_004A6357: mov eax, 00000010h
  loc_004A635C: call 0040C690h ; __vbaChkstk
  loc_004A6361: mov ecx, esp
  loc_004A6363: mov edx, var_94
  loc_004A6369: mov [ecx], edx
  loc_004A636B: mov eax, var_90
  loc_004A6371: mov [ecx+00000004h], eax
  loc_004A6374: mov edx, var_8C
  loc_004A637A: mov [ecx+00000008h], edx
  loc_004A637D: mov eax, var_88
  loc_004A6383: mov [ecx+0000000Ch], eax
  loc_004A6386: push 00000004h
  loc_004A6388: push 00000001h
  loc_004A638A: push 00000003h
  loc_004A638C: push 0041E064h ; "Fl_VendaAntecipada"
  loc_004A6391: mov ecx, var_E0
  loc_004A6397: mov edx, [ecx]
  loc_004A6399: mov eax, var_E0
  loc_004A639F: push eax
  loc_004A63A0: call [edx+00000048h]
  loc_004A63A3: fnclex
  loc_004A63A5: mov var_CC, eax
  loc_004A63AB: cmp var_CC, 00000000h
  loc_004A63B2: jge 004A63D7h
  loc_004A63B4: push 00000048h
  loc_004A63B6: push 0041C3F0h
  loc_004A63BB: mov ecx, var_E0
  loc_004A63C1: push ecx
  loc_004A63C2: mov edx, var_CC
  loc_004A63C8: push edx
  loc_004A63C9: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A63CF: mov var_13C, eax
  loc_004A63D5: jmp 004A63E1h
  loc_004A63D7: mov var_13C, 00000000h
  loc_004A63E1: mov eax, var_3C
  loc_004A63E4: mov var_108, eax
  loc_004A63EA: mov var_3C, 00000000h
  loc_004A63F1: mov ecx, var_108
  loc_004A63F7: push ecx
  loc_004A63F8: lea edx, var_44
  loc_004A63FB: push edx
  loc_004A63FC: call [004010FCh] ; __vbaObjSet
  loc_004A6402: push eax
  loc_004A6403: mov eax, var_D4
  loc_004A6409: mov ecx, [eax]
  loc_004A640B: mov edx, var_D4
  loc_004A6411: push edx
  loc_004A6412: call [ecx+00000028h]
  loc_004A6415: fnclex
  loc_004A6417: mov var_D8, eax
  loc_004A641D: cmp var_D8, 00000000h
  loc_004A6424: jge 004A6449h
  loc_004A6426: push 00000028h
  loc_004A6428: push 0041C510h
  loc_004A642D: mov eax, var_D4
  loc_004A6433: push eax
  loc_004A6434: mov ecx, var_D8
  loc_004A643A: push ecx
  loc_004A643B: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A6441: mov var_140, eax
  loc_004A6447: jmp 004A6453h
  loc_004A6449: mov var_140, 00000000h
  loc_004A6453: lea edx, var_40
  loc_004A6456: push edx
  loc_004A6457: lea eax, var_44
  loc_004A645A: push eax
  loc_004A645B: push 00000002h
  loc_004A645D: call [00401058h] ; __vbaFreeObjList
  loc_004A6463: add esp, 0000000Ch
  loc_004A6466: lea ecx, var_94
  loc_004A646C: call [00401034h] ; __vbaFreeVar
  loc_004A6472: mov var_4, 00000017h
  loc_004A6479: lea ecx, var_40
  loc_004A647C: push ecx
  loc_004A647D: mov edx, var_E0
  loc_004A6483: mov eax, [edx]
  loc_004A6485: mov ecx, var_E0
  loc_004A648B: push ecx
  loc_004A648C: call [eax+0000004Ch]
  loc_004A648F: fnclex
  loc_004A6491: mov var_D0, eax
  loc_004A6497: cmp var_D0, 00000000h
  loc_004A649E: jge 004A64C3h
  loc_004A64A0: push 0000004Ch
  loc_004A64A2: push 0041C3F0h
  loc_004A64A7: mov edx, var_E0
  loc_004A64AD: push edx
  loc_004A64AE: mov eax, var_D0
  loc_004A64B4: push eax
  loc_004A64B5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A64BB: mov var_144, eax
  loc_004A64C1: jmp 004A64CDh
  loc_004A64C3: mov var_144, 00000000h
  loc_004A64CD: mov ecx, var_40
  loc_004A64D0: mov var_D4, ecx
  loc_004A64D6: mov edx, arg_18
  loc_004A64D9: mov ax, [edx]
  loc_004A64DC: mov var_8C, ax
  loc_004A64E3: mov var_94, 0000000Bh
  loc_004A64ED: lea ecx, var_3C
  loc_004A64F0: push ecx
  loc_004A64F1: mov eax, 00000010h
  loc_004A64F6: call 0040C690h ; __vbaChkstk
  loc_004A64FB: mov edx, esp
  loc_004A64FD: mov eax, var_94
  loc_004A6503: mov [edx], eax
  loc_004A6505: mov ecx, var_90
  loc_004A650B: mov [edx+00000004h], ecx
  loc_004A650E: mov eax, var_8C
  loc_004A6514: mov [edx+00000008h], eax
  loc_004A6517: mov ecx, var_88
  loc_004A651D: mov [edx+0000000Ch], ecx
  loc_004A6520: push 00000004h
  loc_004A6522: push 00000001h
  loc_004A6524: push 00000003h
  loc_004A6526: push 0041E0A0h ; "Fl_ProcessandoPreReserva"
  loc_004A652B: mov edx, var_E0
  loc_004A6531: mov eax, [edx]
  loc_004A6533: mov ecx, var_E0
  loc_004A6539: push ecx
  loc_004A653A: call [eax+00000048h]
  loc_004A653D: fnclex
  loc_004A653F: mov var_CC, eax
  loc_004A6545: cmp var_CC, 00000000h
  loc_004A654C: jge 004A6571h
  loc_004A654E: push 00000048h
  loc_004A6550: push 0041C3F0h
  loc_004A6555: mov edx, var_E0
  loc_004A655B: push edx
  loc_004A655C: mov eax, var_CC
  loc_004A6562: push eax
  loc_004A6563: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A6569: mov var_148, eax
  loc_004A656F: jmp 004A657Bh
  loc_004A6571: mov var_148, 00000000h
  loc_004A657B: mov ecx, var_3C
  loc_004A657E: mov var_10C, ecx
  loc_004A6584: mov var_3C, 00000000h
  loc_004A658B: mov edx, var_10C
  loc_004A6591: push edx
  loc_004A6592: lea eax, var_44
  loc_004A6595: push eax
  loc_004A6596: call [004010FCh] ; __vbaObjSet
  loc_004A659C: push eax
  loc_004A659D: mov ecx, var_D4
  loc_004A65A3: mov edx, [ecx]
  loc_004A65A5: mov eax, var_D4
  loc_004A65AB: push eax
  loc_004A65AC: call [edx+00000028h]
  loc_004A65AF: fnclex
  loc_004A65B1: mov var_D8, eax
  loc_004A65B7: cmp var_D8, 00000000h
  loc_004A65BE: jge 004A65E3h
  loc_004A65C0: push 00000028h
  loc_004A65C2: push 0041C510h
  loc_004A65C7: mov ecx, var_D4
  loc_004A65CD: push ecx
  loc_004A65CE: mov edx, var_D8
  loc_004A65D4: push edx
  loc_004A65D5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A65DB: mov var_14C, eax
  loc_004A65E1: jmp 004A65EDh
  loc_004A65E3: mov var_14C, 00000000h
  loc_004A65ED: lea eax, var_40
  loc_004A65F0: push eax
  loc_004A65F1: lea ecx, var_44
  loc_004A65F4: push ecx
  loc_004A65F5: push 00000002h
  loc_004A65F7: call [00401058h] ; __vbaFreeObjList
  loc_004A65FD: add esp, 0000000Ch
  loc_004A6600: lea ecx, var_94
  loc_004A6606: call [00401034h] ; __vbaFreeVar
  loc_004A660C: mov var_4, 00000019h
  loc_004A6613: mov var_5C, 80020004h
  loc_004A661A: mov var_64, 0000000Ah
  loc_004A6621: mov var_4C, 80020004h
  loc_004A6628: mov var_54, 0000000Ah
  loc_004A662F: lea ecx, var_54
  loc_004A6632: call [00401310h] ; __vbaFreeVarg
  loc_004A6638: lea edx, var_3C
  loc_004A663B: push edx
  loc_004A663C: push FFFFFFFFh
  loc_004A663E: lea eax, var_64
  loc_004A6641: push eax
  loc_004A6642: lea ecx, var_54
  loc_004A6645: push ecx
  loc_004A6646: mov edx, var_E0
  loc_004A664C: mov eax, [edx]
  loc_004A664E: mov ecx, var_E0
  loc_004A6654: push ecx
  loc_004A6655: call [eax+00000044h]
  loc_004A6658: fnclex
  loc_004A665A: mov var_CC, eax
  loc_004A6660: cmp var_CC, 00000000h
  loc_004A6667: jge 004A668Ch
  loc_004A6669: push 00000044h
  loc_004A666B: push 0041C3F0h
  loc_004A6670: mov edx, var_E0
  loc_004A6676: push edx
  loc_004A6677: mov eax, var_CC
  loc_004A667D: push eax
  loc_004A667E: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A6684: mov var_150, eax
  loc_004A668A: jmp 004A6696h
  loc_004A668C: mov var_150, 00000000h
  loc_004A6696: lea ecx, var_3C
  loc_004A6699: call [004013ACh] ; __vbaFreeObj
  loc_004A669F: lea ecx, var_64
  loc_004A66A2: push ecx
  loc_004A66A3: lea edx, var_54
  loc_004A66A6: push edx
  loc_004A66A7: push 00000002h
  loc_004A66A9: call [0040104Ch] ; __vbaFreeVarList
  loc_004A66AF: add esp, 0000000Ch
  loc_004A66B2: mov var_4, 0000001Bh
  loc_004A66B9: push 00000000h
  loc_004A66BB: lea eax, var_E0
  loc_004A66C1: push eax
  loc_004A66C2: call [00401108h] ; __vbaObjSetAddref
  loc_004A66C8: jmp 004A6ED1h
  loc_004A66CD: mov var_4, 0000001Fh
  loc_004A66D4: mov ecx, [004DC138h]
  loc_004A66DA: mov edx, [ecx+00000040h]
  loc_004A66DD: push edx
  loc_004A66DE: lea eax, var_E4
  loc_004A66E4: push eax
  loc_004A66E5: call [00401108h] ; __vbaObjSetAddref
  loc_004A66EB: mov var_4, 00000021h
  loc_004A66F2: lea ecx, var_3C
  loc_004A66F5: push ecx
  loc_004A66F6: mov edx, var_E4
  loc_004A66FC: mov eax, [edx]
  loc_004A66FE: mov ecx, var_E4
  loc_004A6704: push ecx
  loc_004A6705: call [eax+0000004Ch]
  loc_004A6708: fnclex
  loc_004A670A: mov var_CC, eax
  loc_004A6710: cmp var_CC, 00000000h
  loc_004A6717: jge 004A673Ch
  loc_004A6719: push 0000004Ch
  loc_004A671B: push 0041C3F0h
  loc_004A6720: mov edx, var_E4
  loc_004A6726: push edx
  loc_004A6727: mov eax, var_CC
  loc_004A672D: push eax
  loc_004A672E: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A6734: mov var_154, eax
  loc_004A673A: jmp 004A6746h
  loc_004A673C: mov var_154, 00000000h
  loc_004A6746: mov ecx, var_3C
  loc_004A6749: mov var_D0, ecx
  loc_004A674F: mov var_8C, 0041C4F8h ; "Cd_Jogador"
  loc_004A6759: mov var_94, 00000008h
  loc_004A6763: lea edx, var_40
  loc_004A6766: push edx
  loc_004A6767: mov eax, 00000010h
  loc_004A676C: call 0040C690h ; __vbaChkstk
  loc_004A6771: mov eax, esp
  loc_004A6773: mov ecx, var_94
  loc_004A6779: mov [eax], ecx
  loc_004A677B: mov edx, var_90
  loc_004A6781: mov [eax+00000004h], edx
  loc_004A6784: mov ecx, var_8C
  loc_004A678A: mov [eax+00000008h], ecx
  loc_004A678D: mov edx, var_88
  loc_004A6793: mov [eax+0000000Ch], edx
  loc_004A6796: mov eax, var_D0
  loc_004A679C: mov ecx, [eax]
  loc_004A679E: mov edx, var_D0
  loc_004A67A4: push edx
  loc_004A67A5: call [ecx+00000030h]
  loc_004A67A8: fnclex
  loc_004A67AA: mov var_D4, eax
  loc_004A67B0: cmp var_D4, 00000000h
  loc_004A67B7: jge 004A67DCh
  loc_004A67B9: push 00000030h
  loc_004A67BB: push 0041C520h
  loc_004A67C0: mov eax, var_D0
  loc_004A67C6: push eax
  loc_004A67C7: mov ecx, var_D4
  loc_004A67CD: push ecx
  loc_004A67CE: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A67D4: mov var_158, eax
  loc_004A67DA: jmp 004A67E6h
  loc_004A67DC: mov var_158, 00000000h
  loc_004A67E6: mov edx, var_40
  loc_004A67E9: mov var_D8, edx
  loc_004A67EF: mov eax, arg_C
  loc_004A67F2: mov ecx, [eax]
  loc_004A67F4: mov var_9C, ecx
  loc_004A67FA: mov var_A4, 00000003h
  loc_004A6804: mov eax, 00000010h
  loc_004A6809: call 0040C690h ; __vbaChkstk
  loc_004A680E: mov edx, esp
  loc_004A6810: mov eax, var_A4
  loc_004A6816: mov [edx], eax
  loc_004A6818: mov ecx, var_A0
  loc_004A681E: mov [edx+00000004h], ecx
  loc_004A6821: mov eax, var_9C
  loc_004A6827: mov [edx+00000008h], eax
  loc_004A682A: mov ecx, var_98
  loc_004A6830: mov [edx+0000000Ch], ecx
  loc_004A6833: mov edx, var_D8
  loc_004A6839: mov eax, [edx]
  loc_004A683B: mov ecx, var_D8
  loc_004A6841: push ecx
  loc_004A6842: call [eax+0000002Ch]
  loc_004A6845: fnclex
  loc_004A6847: mov var_DC, eax
  loc_004A684D: cmp var_DC, 00000000h
  loc_004A6854: jge 004A6879h
  loc_004A6856: push 0000002Ch
  loc_004A6858: push 0041C530h
  loc_004A685D: mov edx, var_D8
  loc_004A6863: push edx
  loc_004A6864: mov eax, var_DC
  loc_004A686A: push eax
  loc_004A686B: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A6871: mov var_15C, eax
  loc_004A6877: jmp 004A6883h
  loc_004A6879: mov var_15C, 00000000h
  loc_004A6883: lea ecx, var_40
  loc_004A6886: push ecx
  loc_004A6887: lea edx, var_3C
  loc_004A688A: push edx
  loc_004A688B: push 00000002h
  loc_004A688D: call [00401058h] ; __vbaFreeObjList
  loc_004A6893: add esp, 0000000Ch
  loc_004A6896: mov var_4, 00000023h
  loc_004A689D: lea eax, var_3C
  loc_004A68A0: push eax
  loc_004A68A1: mov ecx, var_E4
  loc_004A68A7: mov edx, [ecx]
  loc_004A68A9: mov eax, var_E4
  loc_004A68AF: push eax
  loc_004A68B0: call [edx+0000004Ch]
  loc_004A68B3: fnclex
  loc_004A68B5: mov var_CC, eax
  loc_004A68BB: cmp var_CC, 00000000h
  loc_004A68C2: jge 004A68E7h
  loc_004A68C4: push 0000004Ch
  loc_004A68C6: push 0041C3F0h
  loc_004A68CB: mov ecx, var_E4
  loc_004A68D1: push ecx
  loc_004A68D2: mov edx, var_CC
  loc_004A68D8: push edx
  loc_004A68D9: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A68DF: mov var_160, eax
  loc_004A68E5: jmp 004A68F1h
  loc_004A68E7: mov var_160, 00000000h
  loc_004A68F1: mov eax, var_3C
  loc_004A68F4: mov var_D0, eax
  loc_004A68FA: mov var_8C, 0041E058h ; "Qt"
  loc_004A6904: mov var_94, 00000008h
  loc_004A690E: lea ecx, var_40
  loc_004A6911: push ecx
  loc_004A6912: mov eax, 00000010h
  loc_004A6917: call 0040C690h ; __vbaChkstk
  loc_004A691C: mov edx, esp
  loc_004A691E: mov eax, var_94
  loc_004A6924: mov [edx], eax
  loc_004A6926: mov ecx, var_90
  loc_004A692C: mov [edx+00000004h], ecx
  loc_004A692F: mov eax, var_8C
  loc_004A6935: mov [edx+00000008h], eax
  loc_004A6938: mov ecx, var_88
  loc_004A693E: mov [edx+0000000Ch], ecx
  loc_004A6941: mov edx, var_D0
  loc_004A6947: mov eax, [edx]
  loc_004A6949: mov ecx, var_D0
  loc_004A694F: push ecx
  loc_004A6950: call [eax+00000030h]
  loc_004A6953: fnclex
  loc_004A6955: mov var_D4, eax
  loc_004A695B: cmp var_D4, 00000000h
  loc_004A6962: jge 004A6987h
  loc_004A6964: push 00000030h
  loc_004A6966: push 0041C520h
  loc_004A696B: mov edx, var_D0
  loc_004A6971: push edx
  loc_004A6972: mov eax, var_D4
  loc_004A6978: push eax
  loc_004A6979: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A697F: mov var_164, eax
  loc_004A6985: jmp 004A6991h
  loc_004A6987: mov var_164, 00000000h
  loc_004A6991: mov ecx, var_40
  loc_004A6994: mov var_D8, ecx
  loc_004A699A: mov edx, arg_10
  loc_004A699D: mov ax, [edx]
  loc_004A69A0: mov var_9C, ax
  loc_004A69A7: mov var_A4, 00000002h
  loc_004A69B1: mov eax, 00000010h
  loc_004A69B6: call 0040C690h ; __vbaChkstk
  loc_004A69BB: mov ecx, esp
  loc_004A69BD: mov edx, var_A4
  loc_004A69C3: mov [ecx], edx
  loc_004A69C5: mov eax, var_A0
  loc_004A69CB: mov [ecx+00000004h], eax
  loc_004A69CE: mov edx, var_9C
  loc_004A69D4: mov [ecx+00000008h], edx
  loc_004A69D7: mov eax, var_98
  loc_004A69DD: mov [ecx+0000000Ch], eax
  loc_004A69E0: mov ecx, var_D8
  loc_004A69E6: mov edx, [ecx]
  loc_004A69E8: mov eax, var_D8
  loc_004A69EE: push eax
  loc_004A69EF: call [edx+0000002Ch]
  loc_004A69F2: fnclex
  loc_004A69F4: mov var_DC, eax
  loc_004A69FA: cmp var_DC, 00000000h
  loc_004A6A01: jge 004A6A26h
  loc_004A6A03: push 0000002Ch
  loc_004A6A05: push 0041C530h
  loc_004A6A0A: mov ecx, var_D8
  loc_004A6A10: push ecx
  loc_004A6A11: mov edx, var_DC
  loc_004A6A17: push edx
  loc_004A6A18: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A6A1E: mov var_168, eax
  loc_004A6A24: jmp 004A6A30h
  loc_004A6A26: mov var_168, 00000000h
  loc_004A6A30: lea eax, var_40
  loc_004A6A33: push eax
  loc_004A6A34: lea ecx, var_3C
  loc_004A6A37: push ecx
  loc_004A6A38: push 00000002h
  loc_004A6A3A: call [00401058h] ; __vbaFreeObjList
  loc_004A6A40: add esp, 0000000Ch
  loc_004A6A43: mov var_4, 00000025h
  loc_004A6A4A: lea edx, var_3C
  loc_004A6A4D: push edx
  loc_004A6A4E: mov eax, var_E4
  loc_004A6A54: mov ecx, [eax]
  loc_004A6A56: mov edx, var_E4
  loc_004A6A5C: push edx
  loc_004A6A5D: call [ecx+0000004Ch]
  loc_004A6A60: fnclex
  loc_004A6A62: mov var_CC, eax
  loc_004A6A68: cmp var_CC, 00000000h
  loc_004A6A6F: jge 004A6A94h
  loc_004A6A71: push 0000004Ch
  loc_004A6A73: push 0041C3F0h
  loc_004A6A78: mov eax, var_E4
  loc_004A6A7E: push eax
  loc_004A6A7F: mov ecx, var_CC
  loc_004A6A85: push ecx
  loc_004A6A86: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A6A8C: mov var_16C, eax
  loc_004A6A92: jmp 004A6A9Eh
  loc_004A6A94: mov var_16C, 00000000h
  loc_004A6A9E: mov edx, var_3C
  loc_004A6AA1: mov var_D0, edx
  loc_004A6AA7: mov var_BC, 0041E064h ; "Fl_VendaAntecipada"
  loc_004A6AB1: mov var_C4, 00000008h
  loc_004A6ABB: lea eax, var_40
  loc_004A6ABE: push eax
  loc_004A6ABF: mov eax, 00000010h
  loc_004A6AC4: call 0040C690h ; __vbaChkstk
  loc_004A6AC9: mov ecx, esp
  loc_004A6ACB: mov edx, var_C4
  loc_004A6AD1: mov [ecx], edx
  loc_004A6AD3: mov eax, var_C0
  loc_004A6AD9: mov [ecx+00000004h], eax
  loc_004A6ADC: mov edx, var_BC
  loc_004A6AE2: mov [ecx+00000008h], edx
  loc_004A6AE5: mov eax, var_B8
  loc_004A6AEB: mov [ecx+0000000Ch], eax
  loc_004A6AEE: mov ecx, var_D0
  loc_004A6AF4: mov edx, [ecx]
  loc_004A6AF6: mov eax, var_D0
  loc_004A6AFC: push eax
  loc_004A6AFD: call [edx+00000030h]
  loc_004A6B00: fnclex
  loc_004A6B02: mov var_D4, eax
  loc_004A6B08: cmp var_D4, 00000000h
  loc_004A6B0F: jge 004A6B34h
  loc_004A6B11: push 00000030h
  loc_004A6B13: push 0041C520h
  loc_004A6B18: mov ecx, var_D0
  loc_004A6B1E: push ecx
  loc_004A6B1F: mov edx, var_D4
  loc_004A6B25: push edx
  loc_004A6B26: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A6B2C: mov var_170, eax
  loc_004A6B32: jmp 004A6B3Eh
  loc_004A6B34: mov var_170, 00000000h
  loc_004A6B3E: mov eax, var_40
  loc_004A6B41: mov var_D8, eax
  loc_004A6B47: mov var_5C, 00000000h
  loc_004A6B4E: mov var_64, 00000002h
  loc_004A6B55: mov var_4C, FFFFFFFFh
  loc_004A6B5C: mov var_54, 00000002h
  loc_004A6B63: mov ecx, arg_14
  loc_004A6B66: mov var_8C, ecx
  loc_004A6B6C: mov var_94, 0000400Bh
  loc_004A6B76: lea edx, var_64
  loc_004A6B79: push edx
  loc_004A6B7A: lea eax, var_54
  loc_004A6B7D: push eax
  loc_004A6B7E: lea ecx, var_94
  loc_004A6B84: push ecx
  loc_004A6B85: lea edx, var_74
  loc_004A6B88: push edx
  loc_004A6B89: call [004012C0h] ; rtcImmediateIf
  loc_004A6B8F: mov eax, 00000010h
  loc_004A6B94: call 0040C690h ; __vbaChkstk
  loc_004A6B99: mov eax, esp
  loc_004A6B9B: mov ecx, var_74
  loc_004A6B9E: mov [eax], ecx
  loc_004A6BA0: mov edx, var_70
  loc_004A6BA3: mov [eax+00000004h], edx
  loc_004A6BA6: mov ecx, var_6C
  loc_004A6BA9: mov [eax+00000008h], ecx
  loc_004A6BAC: mov edx, var_68
  loc_004A6BAF: mov [eax+0000000Ch], edx
  loc_004A6BB2: mov eax, var_D8
  loc_004A6BB8: mov ecx, [eax]
  loc_004A6BBA: mov edx, var_D8
  loc_004A6BC0: push edx
  loc_004A6BC1: call [ecx+0000002Ch]
  loc_004A6BC4: fnclex
  loc_004A6BC6: mov var_DC, eax
  loc_004A6BCC: cmp var_DC, 00000000h
  loc_004A6BD3: jge 004A6BF8h
  loc_004A6BD5: push 0000002Ch
  loc_004A6BD7: push 0041C530h
  loc_004A6BDC: mov eax, var_D8
  loc_004A6BE2: push eax
  loc_004A6BE3: mov ecx, var_DC
  loc_004A6BE9: push ecx
  loc_004A6BEA: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A6BF0: mov var_174, eax
  loc_004A6BF6: jmp 004A6C02h
  loc_004A6BF8: mov var_174, 00000000h
  loc_004A6C02: lea edx, var_40
  loc_004A6C05: push edx
  loc_004A6C06: lea eax, var_3C
  loc_004A6C09: push eax
  loc_004A6C0A: push 00000002h
  loc_004A6C0C: call [00401058h] ; __vbaFreeObjList
  loc_004A6C12: add esp, 0000000Ch
  loc_004A6C15: lea ecx, var_74
  loc_004A6C18: push ecx
  loc_004A6C19: lea edx, var_64
  loc_004A6C1C: push edx
  loc_004A6C1D: lea eax, var_54
  loc_004A6C20: push eax
  loc_004A6C21: push 00000003h
  loc_004A6C23: call [0040104Ch] ; __vbaFreeVarList
  loc_004A6C29: add esp, 00000010h
  loc_004A6C2C: mov var_4, 00000027h
  loc_004A6C33: lea ecx, var_3C
  loc_004A6C36: push ecx
  loc_004A6C37: mov edx, var_E4
  loc_004A6C3D: mov eax, [edx]
  loc_004A6C3F: mov ecx, var_E4
  loc_004A6C45: push ecx
  loc_004A6C46: call [eax+0000004Ch]
  loc_004A6C49: fnclex
  loc_004A6C4B: mov var_CC, eax
  loc_004A6C51: cmp var_CC, 00000000h
  loc_004A6C58: jge 004A6C7Dh
  loc_004A6C5A: push 0000004Ch
  loc_004A6C5C: push 0041C3F0h
  loc_004A6C61: mov edx, var_E4
  loc_004A6C67: push edx
  loc_004A6C68: mov eax, var_CC
  loc_004A6C6E: push eax
  loc_004A6C6F: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A6C75: mov var_178, eax
  loc_004A6C7B: jmp 004A6C87h
  loc_004A6C7D: mov var_178, 00000000h
  loc_004A6C87: mov ecx, var_3C
  loc_004A6C8A: mov var_D0, ecx
  loc_004A6C90: mov var_BC, 0041E0A0h ; "Fl_ProcessandoPreReserva"
  loc_004A6C9A: mov var_C4, 00000008h
  loc_004A6CA4: lea edx, var_40
  loc_004A6CA7: push edx
  loc_004A6CA8: mov eax, 00000010h
  loc_004A6CAD: call 0040C690h ; __vbaChkstk
  loc_004A6CB2: mov eax, esp
  loc_004A6CB4: mov ecx, var_C4
  loc_004A6CBA: mov [eax], ecx
  loc_004A6CBC: mov edx, var_C0
  loc_004A6CC2: mov [eax+00000004h], edx
  loc_004A6CC5: mov ecx, var_BC
  loc_004A6CCB: mov [eax+00000008h], ecx
  loc_004A6CCE: mov edx, var_B8
  loc_004A6CD4: mov [eax+0000000Ch], edx
  loc_004A6CD7: mov eax, var_D0
  loc_004A6CDD: mov ecx, [eax]
  loc_004A6CDF: mov edx, var_D0
  loc_004A6CE5: push edx
  loc_004A6CE6: call [ecx+00000030h]
  loc_004A6CE9: fnclex
  loc_004A6CEB: mov var_D4, eax
  loc_004A6CF1: cmp var_D4, 00000000h
  loc_004A6CF8: jge 004A6D1Dh
  loc_004A6CFA: push 00000030h
  loc_004A6CFC: push 0041C520h
  loc_004A6D01: mov eax, var_D0
  loc_004A6D07: push eax
  loc_004A6D08: mov ecx, var_D4
  loc_004A6D0E: push ecx
  loc_004A6D0F: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A6D15: mov var_17C, eax
  loc_004A6D1B: jmp 004A6D27h
  loc_004A6D1D: mov var_17C, 00000000h
  loc_004A6D27: mov edx, var_40
  loc_004A6D2A: mov var_D8, edx
  loc_004A6D30: mov var_5C, 00000000h
  loc_004A6D37: mov var_64, 00000002h
  loc_004A6D3E: mov var_4C, FFFFFFFFh
  loc_004A6D45: mov var_54, 00000002h
  loc_004A6D4C: mov eax, arg_18
  loc_004A6D4F: mov var_8C, eax
  loc_004A6D55: mov var_94, 0000400Bh
  loc_004A6D5F: lea ecx, var_64
  loc_004A6D62: push ecx
  loc_004A6D63: lea edx, var_54
  loc_004A6D66: push edx
  loc_004A6D67: lea eax, var_94
  loc_004A6D6D: push eax
  loc_004A6D6E: lea ecx, var_74
  loc_004A6D71: push ecx
  loc_004A6D72: call [004012C0h] ; rtcImmediateIf
  loc_004A6D78: mov eax, 00000010h
  loc_004A6D7D: call 0040C690h ; __vbaChkstk
  loc_004A6D82: mov edx, esp
  loc_004A6D84: mov eax, var_74
  loc_004A6D87: mov [edx], eax
  loc_004A6D89: mov ecx, var_70
  loc_004A6D8C: mov [edx+00000004h], ecx
  loc_004A6D8F: mov eax, var_6C
  loc_004A6D92: mov [edx+00000008h], eax
  loc_004A6D95: mov ecx, var_68
  loc_004A6D98: mov [edx+0000000Ch], ecx
  loc_004A6D9B: mov edx, var_D8
  loc_004A6DA1: mov eax, [edx]
  loc_004A6DA3: mov ecx, var_D8
  loc_004A6DA9: push ecx
  loc_004A6DAA: call [eax+0000002Ch]
  loc_004A6DAD: fnclex
  loc_004A6DAF: mov var_DC, eax
  loc_004A6DB5: cmp var_DC, 00000000h
  loc_004A6DBC: jge 004A6DE1h
  loc_004A6DBE: push 0000002Ch
  loc_004A6DC0: push 0041C530h
  loc_004A6DC5: mov edx, var_D8
  loc_004A6DCB: push edx
  loc_004A6DCC: mov eax, var_DC
  loc_004A6DD2: push eax
  loc_004A6DD3: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A6DD9: mov var_180, eax
  loc_004A6DDF: jmp 004A6DEBh
  loc_004A6DE1: mov var_180, 00000000h
  loc_004A6DEB: lea ecx, var_40
  loc_004A6DEE: push ecx
  loc_004A6DEF: lea edx, var_3C
  loc_004A6DF2: push edx
  loc_004A6DF3: push 00000002h
  loc_004A6DF5: call [00401058h] ; __vbaFreeObjList
  loc_004A6DFB: add esp, 0000000Ch
  loc_004A6DFE: lea eax, var_74
  loc_004A6E01: push eax
  loc_004A6E02: lea ecx, var_64
  loc_004A6E05: push ecx
  loc_004A6E06: lea edx, var_54
  loc_004A6E09: push edx
  loc_004A6E0A: push 00000003h
  loc_004A6E0C: call [0040104Ch] ; __vbaFreeVarList
  loc_004A6E12: add esp, 00000010h
  loc_004A6E15: mov var_4, 00000029h
  loc_004A6E1C: mov var_5C, 80020004h
  loc_004A6E23: mov var_64, 0000000Ah
  loc_004A6E2A: mov var_4C, 80020004h
  loc_004A6E31: mov var_54, 0000000Ah
  loc_004A6E38: lea ecx, var_54
  loc_004A6E3B: call [00401310h] ; __vbaFreeVarg
  loc_004A6E41: lea eax, var_3C
  loc_004A6E44: push eax
  loc_004A6E45: push FFFFFFFFh
  loc_004A6E47: lea ecx, var_64
  loc_004A6E4A: push ecx
  loc_004A6E4B: lea edx, var_54
  loc_004A6E4E: push edx
  loc_004A6E4F: mov eax, var_E4
  loc_004A6E55: mov ecx, [eax]
  loc_004A6E57: mov edx, var_E4
  loc_004A6E5D: push edx
  loc_004A6E5E: call [ecx+00000044h]
  loc_004A6E61: fnclex
  loc_004A6E63: mov var_CC, eax
  loc_004A6E69: cmp var_CC, 00000000h
  loc_004A6E70: jge 004A6E95h
  loc_004A6E72: push 00000044h
  loc_004A6E74: push 0041C3F0h
  loc_004A6E79: mov eax, var_E4
  loc_004A6E7F: push eax
  loc_004A6E80: mov ecx, var_CC
  loc_004A6E86: push ecx
  loc_004A6E87: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A6E8D: mov var_184, eax
  loc_004A6E93: jmp 004A6E9Fh
  loc_004A6E95: mov var_184, 00000000h
  loc_004A6E9F: lea ecx, var_3C
  loc_004A6EA2: call [004013ACh] ; __vbaFreeObj
  loc_004A6EA8: lea edx, var_64
  loc_004A6EAB: push edx
  loc_004A6EAC: lea eax, var_54
  loc_004A6EAF: push eax
  loc_004A6EB0: push 00000002h
  loc_004A6EB2: call [0040104Ch] ; __vbaFreeVarList
  loc_004A6EB8: add esp, 0000000Ch
  loc_004A6EBB: mov var_4, 0000002Bh
  loc_004A6EC2: push 00000000h
  loc_004A6EC4: lea ecx, var_E4
  loc_004A6ECA: push ecx
  loc_004A6ECB: call [00401108h] ; __vbaObjSetAddref
  loc_004A6ED1: jmp 004A70DCh
  loc_004A6ED6: mov var_4, 00000030h
  loc_004A6EDD: mov edx, 0041DFF8h ; "sp_CompraCartelas"
  loc_004A6EE2: lea ecx, var_38
  loc_004A6EE5: call [004012B8h] ; __vbaStrCopy
  loc_004A6EEB: mov edx, 00418534h ; "qryBINGO"
  loc_004A6EF0: lea ecx, var_34
  loc_004A6EF3: call [004012B8h] ; __vbaStrCopy
  loc_004A6EF9: lea edx, var_38
  loc_004A6EFC: push edx
  loc_004A6EFD: lea eax, var_34
  loc_004A6F00: push eax
  loc_004A6F01: call 004D89D0h
  loc_004A6F06: mov var_E8, eax
  loc_004A6F0C: lea ecx, var_38
  loc_004A6F0F: push ecx
  loc_004A6F10: lea edx, var_34
  loc_004A6F13: push edx
  loc_004A6F14: push 00000002h
  loc_004A6F16: call [004012C8h] ; __vbaFreeStrList
  loc_004A6F1C: add esp, 0000000Ch
  loc_004A6F1F: mov eax, var_E8
  loc_004A6F25: mov var_188, eax
  loc_004A6F2B: cmp var_188, 00000003h
  loc_004A6F32: jz 004A6F58h
  loc_004A6F34: cmp var_188, 00000004h
  loc_004A6F3B: jz 004A70BCh
  loc_004A6F41: cmp var_188, 00000005h
  loc_004A6F48: jz 004A70CDh
  loc_004A6F4E: jmp 004A70DCh
  loc_004A6F53: jmp 004A70DCh
  loc_004A6F58: mov var_4, 00000032h
  loc_004A6F5F: call [004012DCh] ; rtcErrObj
  loc_004A6F65: push eax
  loc_004A6F66: lea ecx, var_40
  loc_004A6F69: push ecx
  loc_004A6F6A: call [004010FCh] ; __vbaObjSet
  loc_004A6F70: mov var_D4, eax
  loc_004A6F76: mov var_7C, 80020004h
  loc_004A6F7D: mov var_84, 0000000Ah
  loc_004A6F87: mov var_6C, 80020004h
  loc_004A6F8E: mov var_74, 0000000Ah
  loc_004A6F95: mov var_5C, 80020004h
  loc_004A6F9C: mov var_64, 0000000Ah
  loc_004A6FA3: mov var_4C, 80020004h
  loc_004A6FAA: mov var_54, 0000000Ah
  loc_004A6FB1: call [004012DCh] ; rtcErrObj
  loc_004A6FB7: push eax
  loc_004A6FB8: lea edx, var_3C
  loc_004A6FBB: push edx
  loc_004A6FBC: call [004010FCh] ; __vbaObjSet
  loc_004A6FC2: mov var_CC, eax
  loc_004A6FC8: lea eax, var_C8
  loc_004A6FCE: push eax
  loc_004A6FCF: mov ecx, var_CC
  loc_004A6FD5: mov edx, [ecx]
  loc_004A6FD7: mov eax, var_CC
  loc_004A6FDD: push eax
  loc_004A6FDE: call [edx+0000001Ch]
  loc_004A6FE1: fnclex
  loc_004A6FE3: mov var_D0, eax
  loc_004A6FE9: cmp var_D0, 00000000h
  loc_004A6FF0: jge 004A7015h
  loc_004A6FF2: push 0000001Ch
  loc_004A6FF4: push 004188D4h
  loc_004A6FF9: mov ecx, var_CC
  loc_004A6FFF: push ecx
  loc_004A7000: mov edx, var_D0
  loc_004A7006: push edx
  loc_004A7007: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A700D: mov var_18C, eax
  loc_004A7013: jmp 004A701Fh
  loc_004A7015: mov var_18C, 00000000h
  loc_004A701F: lea eax, var_84
  loc_004A7025: push eax
  loc_004A7026: lea ecx, var_74
  loc_004A7029: push ecx
  loc_004A702A: lea edx, var_64
  loc_004A702D: push edx
  loc_004A702E: lea eax, var_54
  loc_004A7031: push eax
  loc_004A7032: mov ecx, var_C8
  loc_004A7038: push ecx
  loc_004A7039: mov edx, var_D4
  loc_004A703F: mov eax, [edx]
  loc_004A7041: mov ecx, var_D4
  loc_004A7047: push ecx
  loc_004A7048: call [eax+00000044h]
  loc_004A704B: fnclex
  loc_004A704D: mov var_D8, eax
  loc_004A7053: cmp var_D8, 00000000h
  loc_004A705A: jge 004A707Fh
  loc_004A705C: push 00000044h
  loc_004A705E: push 004188D4h
  loc_004A7063: mov edx, var_D4
  loc_004A7069: push edx
  loc_004A706A: mov eax, var_D8
  loc_004A7070: push eax
  loc_004A7071: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7077: mov var_190, eax
  loc_004A707D: jmp 004A7089h
  loc_004A707F: mov var_190, 00000000h
  loc_004A7089: lea ecx, var_40
  loc_004A708C: push ecx
  loc_004A708D: lea edx, var_3C
  loc_004A7090: push edx
  loc_004A7091: push 00000002h
  loc_004A7093: call [00401058h] ; __vbaFreeObjList
  loc_004A7099: add esp, 0000000Ch
  loc_004A709C: lea eax, var_84
  loc_004A70A2: push eax
  loc_004A70A3: lea ecx, var_74
  loc_004A70A6: push ecx
  loc_004A70A7: lea edx, var_64
  loc_004A70AA: push edx
  loc_004A70AB: lea eax, var_54
  loc_004A70AE: push eax
  loc_004A70AF: push 00000004h
  loc_004A70B1: call [0040104Ch] ; __vbaFreeVarList
  loc_004A70B7: add esp, 00000014h
  loc_004A70BA: jmp 004A70DCh
  loc_004A70BC: mov var_4, 00000034h
  loc_004A70C3: push FFFFFFFEh
  loc_004A70C5: call [0040107Ch] ; __vbaResume
  loc_004A70CB: jmp 004A70DCh
  loc_004A70CD: mov var_4, 00000036h
  loc_004A70D4: push FFFFFFFFh
  loc_004A70D6: call [0040107Ch] ; __vbaResume
  loc_004A70DC: call [004010E0h] ; __vbaExitProc
  loc_004A70E2: push 004A715Fh
  loc_004A70E7: jmp 004A7145h
  loc_004A70E9: mov ecx, var_10
  loc_004A70EC: and ecx, 00000004h
  loc_004A70EF: test ecx, ecx
  loc_004A70F1: jz 004A70FCh
  loc_004A70F3: lea ecx, var_30
  loc_004A70F6: call [00401034h] ; __vbaFreeVar
  loc_004A70FC: lea edx, var_38
  loc_004A70FF: push edx
  loc_004A7100: lea eax, var_34
  loc_004A7103: push eax
  loc_004A7104: push 00000002h
  loc_004A7106: call [004012C8h] ; __vbaFreeStrList
  loc_004A710C: add esp, 0000000Ch
  loc_004A710F: lea ecx, var_44
  loc_004A7112: push ecx
  loc_004A7113: lea edx, var_40
  loc_004A7116: push edx
  loc_004A7117: lea eax, var_3C
  loc_004A711A: push eax
  loc_004A711B: push 00000003h
  loc_004A711D: call [00401058h] ; __vbaFreeObjList
  loc_004A7123: add esp, 00000010h
  loc_004A7126: lea ecx, var_84
  loc_004A712C: push ecx
  loc_004A712D: lea edx, var_74
  loc_004A7130: push edx
  loc_004A7131: lea eax, var_64
  loc_004A7134: push eax
  loc_004A7135: lea ecx, var_54
  loc_004A7138: push ecx
  loc_004A7139: push 00000004h
  loc_004A713B: call [0040104Ch] ; __vbaFreeVarList
  loc_004A7141: add esp, 00000014h
  loc_004A7144: ret
  loc_004A7145: lea edx, var_E4
  loc_004A714B: push edx
  loc_004A714C: lea eax, var_E0
  loc_004A7152: push eax
  loc_004A7153: push 00000002h
  loc_004A7155: call [00401058h] ; __vbaFreeObjList
  loc_004A715B: add esp, 0000000Ch
  loc_004A715E: ret
  loc_004A715F: mov ecx, arg_8
  loc_004A7162: mov edx, var_30
  loc_004A7165: mov [ecx], edx
  loc_004A7167: mov eax, var_2C
  loc_004A716A: mov [ecx+00000004h], eax
  loc_004A716D: mov edx, var_28
  loc_004A7170: mov [ecx+00000008h], edx
  loc_004A7173: mov eax, var_24
  loc_004A7176: mov [ecx+0000000Ch], eax
  loc_004A7179: mov eax, arg_8
  loc_004A717C: mov ecx, var_20
  loc_004A717F: mov fs:[00000000h], ecx
  loc_004A7186: pop edi
  loc_004A7187: pop esi
  loc_004A7188: pop ebx
  loc_004A7189: mov esp, ebp
  loc_004A718B: pop ebp
  loc_004A718C: retn 0014h
End Function

Private Sub Proc_11_8_4A7190() '4A7190
  loc_004A7190: push ebp
  loc_004A7191: mov ebp, esp
  loc_004A7193: sub esp, 00000018h
  loc_004A7196: push 0040C696h ; __vbaExceptHandler
  loc_004A719B: mov eax, fs:[00000000h]
  loc_004A71A1: push eax
  loc_004A71A2: mov fs:[00000000h], esp
  loc_004A71A9: mov eax, 0000011Ch
  loc_004A71AE: call 0040C690h ; __vbaChkstk
  loc_004A71B3: push ebx
  loc_004A71B4: push esi
  loc_004A71B5: push edi
  loc_004A71B6: mov var_18, esp
  loc_004A71B9: mov var_14, 00406128h ; "~"
  loc_004A71C0: mov var_10, 00000000h
  loc_004A71C7: mov var_C, 00000000h
  loc_004A71CE: mov var_4, 00000001h
  loc_004A71D5: mov var_4, 00000002h
  loc_004A71DC: push 00000001h
  loc_004A71DE: call [004010F8h] ; __vbaOnError
  loc_004A71E4: mov var_4, 00000006h
  loc_004A71EB: push 00000000h
  loc_004A71ED: mov eax, [004DC138h]
  loc_004A71F2: mov ecx, [eax+00000054h]
  loc_004A71F5: push ecx
  loc_004A71F6: call [00401200h] ; __vbaObjIs
  loc_004A71FC: movsx edx, ax
  loc_004A71FF: test edx, edx
  loc_004A7201: jz 004A7860h
  loc_004A7207: mov var_4, 00000008h
  loc_004A720E: push 0041C3E0h
  loc_004A7213: call [004011ECh] ; __vbaNew
  loc_004A7219: push eax
  loc_004A721A: lea eax, var_48
  loc_004A721D: push eax
  loc_004A721E: call [004010FCh] ; __vbaObjSet
  loc_004A7224: push eax
  loc_004A7225: mov ecx, [004DC138h]
  loc_004A722B: add ecx, 00000050h
  loc_004A722E: push ecx
  loc_004A722F: call [00401108h] ; __vbaObjSetAddref
  loc_004A7235: lea ecx, var_48
  loc_004A7238: call [004013ACh] ; __vbaFreeObj
  loc_004A723E: mov var_4, 0000000Ah
  loc_004A7245: mov edx, [004DC138h]
  loc_004A724B: mov eax, [edx+00000050h]
  loc_004A724E: push eax
  loc_004A724F: lea ecx, var_E4
  loc_004A7255: push ecx
  loc_004A7256: call [00401108h] ; __vbaObjSetAddref
  loc_004A725C: mov var_4, 0000000Ch
  loc_004A7263: cmp [004DC0A8h], 00000000h
  loc_004A726A: jnz 004A7288h
  loc_004A726C: push 004DC0A8h
  loc_004A7271: push 00419654h
  loc_004A7276: call [0040129Ch] ; __vbaNew2
  loc_004A727C: mov var_104, 004DC0A8h
  loc_004A7286: jmp 004A7292h
  loc_004A7288: mov var_104, 004DC0A8h
  loc_004A7292: mov edx, var_104
  loc_004A7298: mov eax, [edx]
  loc_004A729A: mov var_94, eax
  loc_004A72A0: mov var_9C, 00000009h
  loc_004A72AA: mov eax, 00000010h
  loc_004A72AF: call 0040C690h ; __vbaChkstk
  loc_004A72B4: mov ecx, esp
  loc_004A72B6: mov edx, var_9C
  loc_004A72BC: mov [ecx], edx
  loc_004A72BE: mov eax, var_98
  loc_004A72C4: mov [ecx+00000004h], eax
  loc_004A72C7: mov edx, var_94
  loc_004A72CD: mov [ecx+00000008h], edx
  loc_004A72D0: mov eax, var_90
  loc_004A72D6: mov [ecx+0000000Ch], eax
  loc_004A72D9: mov ecx, var_E4
  loc_004A72DF: mov edx, [ecx]
  loc_004A72E1: mov eax, var_E4
  loc_004A72E7: push eax
  loc_004A72E8: call [edx+00000028h]
  loc_004A72EB: fnclex
  loc_004A72ED: mov var_D4, eax
  loc_004A72F3: cmp var_D4, 00000000h
  loc_004A72FA: jge 004A731Fh
  loc_004A72FC: push 00000028h
  loc_004A72FE: push 0041C3F0h
  loc_004A7303: mov ecx, var_E4
  loc_004A7309: push ecx
  loc_004A730A: mov edx, var_D4
  loc_004A7310: push edx
  loc_004A7311: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7317: mov var_108, eax
  loc_004A731D: jmp 004A7329h
  loc_004A731F: mov var_108, 00000000h
  loc_004A7329: mov var_4, 0000000Eh
  loc_004A7330: push 00000001h
  loc_004A7332: mov eax, var_E4
  loc_004A7338: mov ecx, [eax]
  loc_004A733A: mov edx, var_E4
  loc_004A7340: push edx
  loc_004A7341: call [ecx+00000050h]
  loc_004A7344: fnclex
  loc_004A7346: mov var_D4, eax
  loc_004A734C: cmp var_D4, 00000000h
  loc_004A7353: jge 004A7378h
  loc_004A7355: push 00000050h
  loc_004A7357: push 0041C3F0h
  loc_004A735C: mov eax, var_E4
  loc_004A7362: push eax
  loc_004A7363: mov ecx, var_D4
  loc_004A7369: push ecx
  loc_004A736A: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7370: mov var_10C, eax
  loc_004A7376: jmp 004A7382h
  loc_004A7378: mov var_10C, 00000000h
  loc_004A7382: mov var_4, 00000010h
  loc_004A7389: push 0041E278h ; "Select Top 8 ID_Programacao, Convert(varchar(10), Data, 103) + ' ' + Convert(varchar(5), Data, 114) as Dt, "
  loc_004A738E: push 0041E354h ; "TpRodada.Descricao As TipoRodada, Cd_Rodada, Vl_Linha, Vl_Bingo, Fl_HabilitarPreVenda, Fl_HabilitarVendaAntecipada, "
  loc_004A7393: call [00401084h] ; __vbaStrCat
  loc_004A7399: mov edx, eax
  loc_004A739B: lea ecx, var_28
  loc_004A739E: call [00401358h] ; __vbaStrMove
  loc_004A73A4: push eax
  loc_004A73A5: push 0041E46Ch ; "Situacao, StProgramacao.Descricao as DescSituacao "
  loc_004A73AA: call [00401084h] ; __vbaStrCat
  loc_004A73B0: mov edx, eax
  loc_004A73B2: lea ecx, var_2C
  loc_004A73B5: call [00401358h] ; __vbaStrMove
  loc_004A73BB: push eax
  loc_004A73BC: push 0041E4D8h ; "From Programacao Prog left join DescTipoRodada TpRodada on TpRodada.Cd_TipoRodada = TipoRodada "
  loc_004A73C1: call [00401084h] ; __vbaStrCat
  loc_004A73C7: mov edx, eax
  loc_004A73C9: lea ecx, var_30
  loc_004A73CC: call [00401358h] ; __vbaStrMove
  loc_004A73D2: push eax
  loc_004A73D3: push 0041E660h ; "left join DescSituacaoProgramacao StProgramacao on StProgramacao.Cd_SituacaoProgramacao = Situacao "
  loc_004A73D8: call [00401084h] ; __vbaStrCat
  loc_004A73DE: mov edx, eax
  loc_004A73E0: lea ecx, var_34
  loc_004A73E3: call [00401358h] ; __vbaStrMove
  loc_004A73E9: push eax
  loc_004A73EA: push 0041E72Ch ; "Where Data > getDate() and Situacao <> "
  loc_004A73EF: call [00401084h] ; __vbaStrCat
  loc_004A73F5: mov edx, eax
  loc_004A73F7: lea ecx, var_38
  loc_004A73FA: call [00401358h] ; __vbaStrMove
  loc_004A7400: push eax
  loc_004A7401: push 00000002h
  loc_004A7403: call [00401024h] ; __vbaStrI4
  loc_004A7409: mov edx, eax
  loc_004A740B: lea ecx, var_3C
  loc_004A740E: call [00401358h] ; __vbaStrMove
  loc_004A7414: push eax
  loc_004A7415: call [00401084h] ; __vbaStrCat
  loc_004A741B: mov edx, eax
  loc_004A741D: lea ecx, var_40
  loc_004A7420: call [00401358h] ; __vbaStrMove
  loc_004A7426: push eax
  loc_004A7427: push 0041E780h ; " Order BY Data "
  loc_004A742C: call [00401084h] ; __vbaStrCat
  loc_004A7432: mov edx, eax
  loc_004A7434: lea ecx, var_44
  loc_004A7437: call [00401358h] ; __vbaStrMove
  loc_004A743D: push eax
  loc_004A743E: mov edx, var_E4
  loc_004A7444: mov eax, [edx]
  loc_004A7446: mov ecx, var_E4
  loc_004A744C: push ecx
  loc_004A744D: call [eax+00000030h]
  loc_004A7450: fnclex
  loc_004A7452: mov var_D4, eax
  loc_004A7458: cmp var_D4, 00000000h
  loc_004A745F: jge 004A7484h
  loc_004A7461: push 00000030h
  loc_004A7463: push 0041C3F0h
  loc_004A7468: mov edx, var_E4
  loc_004A746E: push edx
  loc_004A746F: mov eax, var_D4
  loc_004A7475: push eax
  loc_004A7476: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A747C: mov var_110, eax
  loc_004A7482: jmp 004A748Eh
  loc_004A7484: mov var_110, 00000000h
  loc_004A748E: lea ecx, var_44
  loc_004A7491: push ecx
  loc_004A7492: lea edx, var_40
  loc_004A7495: push edx
  loc_004A7496: lea eax, var_3C
  loc_004A7499: push eax
  loc_004A749A: lea ecx, var_38
  loc_004A749D: push ecx
  loc_004A749E: lea edx, var_34
  loc_004A74A1: push edx
  loc_004A74A2: lea eax, var_30
  loc_004A74A5: push eax
  loc_004A74A6: lea ecx, var_2C
  loc_004A74A9: push ecx
  loc_004A74AA: lea edx, var_28
  loc_004A74AD: push edx
  loc_004A74AE: push 00000008h
  loc_004A74B0: call [004012C8h] ; __vbaFreeStrList
  loc_004A74B6: add esp, 00000024h
  loc_004A74B9: mov var_4, 00000012h
  loc_004A74C0: push FFFFFFFFh
  loc_004A74C2: mov eax, var_E4
  loc_004A74C8: mov ecx, [eax]
  loc_004A74CA: mov edx, var_E4
  loc_004A74D0: push edx
  loc_004A74D1: call [ecx+00000040h]
  loc_004A74D4: fnclex
  loc_004A74D6: mov var_D4, eax
  loc_004A74DC: cmp var_D4, 00000000h
  loc_004A74E3: jge 004A7508h
  loc_004A74E5: push 00000040h
  loc_004A74E7: push 0041C3F0h
  loc_004A74EC: mov eax, var_E4
  loc_004A74F2: push eax
  loc_004A74F3: mov ecx, var_D4
  loc_004A74F9: push ecx
  loc_004A74FA: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7500: mov var_114, eax
  loc_004A7506: jmp 004A7512h
  loc_004A7508: mov var_114, 00000000h
  loc_004A7512: mov var_4, 00000014h
  loc_004A7519: push 00000000h
  loc_004A751B: lea edx, var_E4
  loc_004A7521: push edx
  loc_004A7522: call [00401108h] ; __vbaObjSetAddref
  loc_004A7528: mov var_4, 00000016h
  loc_004A752F: push 0041A6ECh
  loc_004A7534: call [004011ECh] ; __vbaNew
  loc_004A753A: push eax
  loc_004A753B: lea eax, var_48
  loc_004A753E: push eax
  loc_004A753F: call [004010FCh] ; __vbaObjSet
  loc_004A7545: push eax
  loc_004A7546: mov ecx, [004DC138h]
  loc_004A754C: add ecx, 00000054h
  loc_004A754F: push ecx
  loc_004A7550: call [00401108h] ; __vbaObjSetAddref
  loc_004A7556: lea ecx, var_48
  loc_004A7559: call [004013ACh] ; __vbaFreeObj
  loc_004A755F: mov var_4, 00000018h
  loc_004A7566: mov edx, [004DC138h]
  loc_004A756C: mov eax, [edx+00000054h]
  loc_004A756F: push eax
  loc_004A7570: lea ecx, var_E8
  loc_004A7576: push ecx
  loc_004A7577: call [00401108h] ; __vbaObjSetAddref
  loc_004A757D: mov var_4, 0000001Ah
  loc_004A7584: cmp [004DC0A8h], 00000000h
  loc_004A758B: jnz 004A75A9h
  loc_004A758D: push 004DC0A8h
  loc_004A7592: push 00419654h
  loc_004A7597: call [0040129Ch] ; __vbaNew2
  loc_004A759D: mov var_118, 004DC0A8h
  loc_004A75A7: jmp 004A75B3h
  loc_004A75A9: mov var_118, 004DC0A8h
  loc_004A75B3: mov edx, var_118
  loc_004A75B9: mov eax, [edx]
  loc_004A75BB: mov var_94, eax
  loc_004A75C1: mov var_9C, 00000009h
  loc_004A75CB: mov eax, 00000010h
  loc_004A75D0: call 0040C690h ; __vbaChkstk
  loc_004A75D5: mov ecx, esp
  loc_004A75D7: mov edx, var_9C
  loc_004A75DD: mov [ecx], edx
  loc_004A75DF: mov eax, var_98
  loc_004A75E5: mov [ecx+00000004h], eax
  loc_004A75E8: mov edx, var_94
  loc_004A75EE: mov [ecx+00000008h], edx
  loc_004A75F1: mov eax, var_90
  loc_004A75F7: mov [ecx+0000000Ch], eax
  loc_004A75FA: mov ecx, var_E8
  loc_004A7600: mov edx, [ecx]
  loc_004A7602: mov eax, var_E8
  loc_004A7608: push eax
  loc_004A7609: call [edx+0000002Ch]
  loc_004A760C: fnclex
  loc_004A760E: mov var_D4, eax
  loc_004A7614: cmp var_D4, 00000000h
  loc_004A761B: jge 004A7640h
  loc_004A761D: push 0000002Ch
  loc_004A761F: push 00419CCCh
  loc_004A7624: mov ecx, var_E8
  loc_004A762A: push ecx
  loc_004A762B: mov edx, var_D4
  loc_004A7631: push edx
  loc_004A7632: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7638: mov var_11C, eax
  loc_004A763E: jmp 004A764Ah
  loc_004A7640: mov var_11C, 00000000h
  loc_004A764A: mov var_4, 0000001Ch
  loc_004A7651: push 00000003h
  loc_004A7653: mov eax, var_E8
  loc_004A7659: mov ecx, [eax]
  loc_004A765B: mov edx, var_E8
  loc_004A7661: push edx
  loc_004A7662: call [ecx+000000F0h]
  loc_004A7668: fnclex
  loc_004A766A: mov var_D4, eax
  loc_004A7670: cmp var_D4, 00000000h
  loc_004A7677: jge 004A769Fh
  loc_004A7679: push 000000F0h
  loc_004A767E: push 00419CCCh
  loc_004A7683: mov eax, var_E8
  loc_004A7689: push eax
  loc_004A768A: mov ecx, var_D4
  loc_004A7690: push ecx
  loc_004A7691: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7697: mov var_120, eax
  loc_004A769D: jmp 004A76A9h
  loc_004A769F: mov var_120, 00000000h
  loc_004A76A9: mov var_4, 0000001Eh
  loc_004A76B0: push 00000001h
  loc_004A76B2: mov edx, var_E8
  loc_004A76B8: mov eax, [edx]
  loc_004A76BA: mov ecx, var_E8
  loc_004A76C0: push ecx
  loc_004A76C1: call [eax+0000004Ch]
  loc_004A76C4: fnclex
  loc_004A76C6: mov var_D4, eax
  loc_004A76CC: cmp var_D4, 00000000h
  loc_004A76D3: jge 004A76F8h
  loc_004A76D5: push 0000004Ch
  loc_004A76D7: push 00419CCCh
  loc_004A76DC: mov edx, var_E8
  loc_004A76E2: push edx
  loc_004A76E3: mov eax, var_D4
  loc_004A76E9: push eax
  loc_004A76EA: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A76F0: mov var_124, eax
  loc_004A76F6: jmp 004A7702h
  loc_004A76F8: mov var_124, 00000000h
  loc_004A7702: mov var_4, 00000020h
  loc_004A7709: push 00000001h
  loc_004A770B: mov ecx, var_E8
  loc_004A7711: mov edx, [ecx]
  loc_004A7713: mov eax, var_E8
  loc_004A7719: push eax
  loc_004A771A: call [edx+0000005Ch]
  loc_004A771D: fnclex
  loc_004A771F: mov var_D4, eax
  loc_004A7725: cmp var_D4, 00000000h
  loc_004A772C: jge 004A7751h
  loc_004A772E: push 0000005Ch
  loc_004A7730: push 00419CCCh
  loc_004A7735: mov ecx, var_E8
  loc_004A773B: push ecx
  loc_004A773C: mov edx, var_D4
  loc_004A7742: push edx
  loc_004A7743: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7749: mov var_128, eax
  loc_004A774F: jmp 004A775Bh
  loc_004A7751: mov var_128, 00000000h
  loc_004A775B: mov var_4, 00000022h
  loc_004A7762: mov var_A4, 80020004h
  loc_004A776C: mov var_AC, 0000000Ah
  loc_004A7776: mov eax, [004DC138h]
  loc_004A777B: mov ecx, [eax+00000050h]
  loc_004A777E: mov var_94, ecx
  loc_004A7784: mov var_9C, 00000009h
  loc_004A778E: push FFFFFFFFh
  loc_004A7790: push FFFFFFFFh
  loc_004A7792: push FFFFFFFFh
  loc_004A7794: mov eax, 00000010h
  loc_004A7799: call 0040C690h ; __vbaChkstk
  loc_004A779E: mov edx, esp
  loc_004A77A0: mov eax, var_AC
  loc_004A77A6: mov [edx], eax
  loc_004A77A8: mov ecx, var_A8
  loc_004A77AE: mov [edx+00000004h], ecx
  loc_004A77B1: mov eax, var_A4
  loc_004A77B7: mov [edx+00000008h], eax
  loc_004A77BA: mov ecx, var_A0
  loc_004A77C0: mov [edx+0000000Ch], ecx
  loc_004A77C3: mov eax, 00000010h
  loc_004A77C8: call 0040C690h ; __vbaChkstk
  loc_004A77CD: mov edx, esp
  loc_004A77CF: mov eax, var_9C
  loc_004A77D5: mov [edx], eax
  loc_004A77D7: mov ecx, var_98
  loc_004A77DD: mov [edx+00000004h], ecx
  loc_004A77E0: mov eax, var_94
  loc_004A77E6: mov [edx+00000008h], eax
  loc_004A77E9: mov ecx, var_90
  loc_004A77EF: mov [edx+0000000Ch], ecx
  loc_004A77F2: mov edx, var_E8
  loc_004A77F8: mov eax, [edx]
  loc_004A77FA: mov ecx, var_E8
  loc_004A7800: push ecx
  loc_004A7801: call [eax+000000A0h]
  loc_004A7807: fnclex
  loc_004A7809: mov var_D4, eax
  loc_004A780F: cmp var_D4, 00000000h
  loc_004A7816: jge 004A783Eh
  loc_004A7818: push 000000A0h
  loc_004A781D: push 00419CCCh
  loc_004A7822: mov edx, var_E8
  loc_004A7828: push edx
  loc_004A7829: mov eax, var_D4
  loc_004A782F: push eax
  loc_004A7830: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7836: mov var_12C, eax
  loc_004A783C: jmp 004A7848h
  loc_004A783E: mov var_12C, 00000000h
  loc_004A7848: mov var_4, 00000024h
  loc_004A784F: push 00000000h
  loc_004A7851: lea ecx, var_E8
  loc_004A7857: push ecx
  loc_004A7858: call [00401108h] ; __vbaObjSetAddref
  loc_004A785E: jmp 004A78C8h
  loc_004A7860: mov var_4, 00000028h
  loc_004A7867: push FFFFFFFFh
  loc_004A7869: mov edx, [004DC138h]
  loc_004A786F: mov eax, [edx+00000054h]
  loc_004A7872: mov ecx, [004DC138h]
  loc_004A7878: mov edx, [ecx+00000054h]
  loc_004A787B: mov ecx, [edx]
  loc_004A787D: push eax
  loc_004A787E: call [ecx+000000A4h]
  loc_004A7884: fnclex
  loc_004A7886: mov var_D4, eax
  loc_004A788C: cmp var_D4, 00000000h
  loc_004A7893: jge 004A78BEh
  loc_004A7895: push 000000A4h
  loc_004A789A: push 00419CCCh
  loc_004A789F: mov edx, [004DC138h]
  loc_004A78A5: mov eax, [edx+00000054h]
  loc_004A78A8: push eax
  loc_004A78A9: mov ecx, var_D4
  loc_004A78AF: push ecx
  loc_004A78B0: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A78B6: mov var_130, eax
  loc_004A78BC: jmp 004A78C8h
  loc_004A78BE: mov var_130, 00000000h
  loc_004A78C8: mov var_4, 0000002Ch
  loc_004A78CF: mov edx, [004DC138h]
  loc_004A78D5: mov eax, [edx+00000054h]
  loc_004A78D8: push eax
  loc_004A78D9: lea ecx, var_24
  loc_004A78DC: push ecx
  loc_004A78DD: call [00401108h] ; __vbaObjSetAddref
  loc_004A78E3: jmp 004A7AF1h
  loc_004A78E8: mov var_4, 0000002Fh
  loc_004A78EF: mov edx, 0041E248h ; "rsAcompProgramacao"
  loc_004A78F4: lea ecx, var_2C
  loc_004A78F7: call [004012B8h] ; __vbaStrCopy
  loc_004A78FD: mov edx, 00418534h ; "qryBINGO"
  loc_004A7902: lea ecx, var_28
  loc_004A7905: call [004012B8h] ; __vbaStrCopy
  loc_004A790B: lea edx, var_2C
  loc_004A790E: push edx
  loc_004A790F: lea eax, var_28
  loc_004A7912: push eax
  loc_004A7913: call 004D89D0h
  loc_004A7918: mov var_EC, eax
  loc_004A791E: lea ecx, var_2C
  loc_004A7921: push ecx
  loc_004A7922: lea edx, var_28
  loc_004A7925: push edx
  loc_004A7926: push 00000002h
  loc_004A7928: call [004012C8h] ; __vbaFreeStrList
  loc_004A792E: add esp, 0000000Ch
  loc_004A7931: mov eax, var_EC
  loc_004A7937: mov var_134, eax
  loc_004A793D: cmp var_134, 00000003h
  loc_004A7944: jz 004A796Ah
  loc_004A7946: cmp var_134, 00000004h
  loc_004A794D: jz 004A7AD1h
  loc_004A7953: cmp var_134, 00000005h
  loc_004A795A: jz 004A7AE2h
  loc_004A7960: jmp 004A7AF1h
  loc_004A7965: jmp 004A7AF1h
  loc_004A796A: mov var_4, 00000031h
  loc_004A7971: call [004012DCh] ; rtcErrObj
  loc_004A7977: push eax
  loc_004A7978: lea ecx, var_4C
  loc_004A797B: push ecx
  loc_004A797C: call [004010FCh] ; __vbaObjSet
  loc_004A7982: mov var_DC, eax
  loc_004A7988: mov var_84, 80020004h
  loc_004A7992: mov var_8C, 0000000Ah
  loc_004A799C: mov var_74, 80020004h
  loc_004A79A3: mov var_7C, 0000000Ah
  loc_004A79AA: mov var_64, 80020004h
  loc_004A79B1: mov var_6C, 0000000Ah
  loc_004A79B8: mov var_54, 80020004h
  loc_004A79BF: mov var_5C, 0000000Ah
  loc_004A79C6: call [004012DCh] ; rtcErrObj
  loc_004A79CC: push eax
  loc_004A79CD: lea edx, var_48
  loc_004A79D0: push edx
  loc_004A79D1: call [004010FCh] ; __vbaObjSet
  loc_004A79D7: mov var_D4, eax
  loc_004A79DD: lea eax, var_D0
  loc_004A79E3: push eax
  loc_004A79E4: mov ecx, var_D4
  loc_004A79EA: mov edx, [ecx]
  loc_004A79EC: mov eax, var_D4
  loc_004A79F2: push eax
  loc_004A79F3: call [edx+0000001Ch]
  loc_004A79F6: fnclex
  loc_004A79F8: mov var_D8, eax
  loc_004A79FE: cmp var_D8, 00000000h
  loc_004A7A05: jge 004A7A2Ah
  loc_004A7A07: push 0000001Ch
  loc_004A7A09: push 004188D4h
  loc_004A7A0E: mov ecx, var_D4
  loc_004A7A14: push ecx
  loc_004A7A15: mov edx, var_D8
  loc_004A7A1B: push edx
  loc_004A7A1C: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7A22: mov var_138, eax
  loc_004A7A28: jmp 004A7A34h
  loc_004A7A2A: mov var_138, 00000000h
  loc_004A7A34: lea eax, var_8C
  loc_004A7A3A: push eax
  loc_004A7A3B: lea ecx, var_7C
  loc_004A7A3E: push ecx
  loc_004A7A3F: lea edx, var_6C
  loc_004A7A42: push edx
  loc_004A7A43: lea eax, var_5C
  loc_004A7A46: push eax
  loc_004A7A47: mov ecx, var_D0
  loc_004A7A4D: push ecx
  loc_004A7A4E: mov edx, var_DC
  loc_004A7A54: mov eax, [edx]
  loc_004A7A56: mov ecx, var_DC
  loc_004A7A5C: push ecx
  loc_004A7A5D: call [eax+00000044h]
  loc_004A7A60: fnclex
  loc_004A7A62: mov var_E0, eax
  loc_004A7A68: cmp var_E0, 00000000h
  loc_004A7A6F: jge 004A7A94h
  loc_004A7A71: push 00000044h
  loc_004A7A73: push 004188D4h
  loc_004A7A78: mov edx, var_DC
  loc_004A7A7E: push edx
  loc_004A7A7F: mov eax, var_E0
  loc_004A7A85: push eax
  loc_004A7A86: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7A8C: mov var_13C, eax
  loc_004A7A92: jmp 004A7A9Eh
  loc_004A7A94: mov var_13C, 00000000h
  loc_004A7A9E: lea ecx, var_4C
  loc_004A7AA1: push ecx
  loc_004A7AA2: lea edx, var_48
  loc_004A7AA5: push edx
  loc_004A7AA6: push 00000002h
  loc_004A7AA8: call [00401058h] ; __vbaFreeObjList
  loc_004A7AAE: add esp, 0000000Ch
  loc_004A7AB1: lea eax, var_8C
  loc_004A7AB7: push eax
  loc_004A7AB8: lea ecx, var_7C
  loc_004A7ABB: push ecx
  loc_004A7ABC: lea edx, var_6C
  loc_004A7ABF: push edx
  loc_004A7AC0: lea eax, var_5C
  loc_004A7AC3: push eax
  loc_004A7AC4: push 00000004h
  loc_004A7AC6: call [0040104Ch] ; __vbaFreeVarList
  loc_004A7ACC: add esp, 00000014h
  loc_004A7ACF: jmp 004A7AF1h
  loc_004A7AD1: mov var_4, 00000033h
  loc_004A7AD8: push FFFFFFFEh
  loc_004A7ADA: call [0040107Ch] ; __vbaResume
  loc_004A7AE0: jmp 004A7AF1h
  loc_004A7AE2: mov var_4, 00000035h
  loc_004A7AE9: push FFFFFFFFh
  loc_004A7AEB: call [0040107Ch] ; __vbaResume
  loc_004A7AF1: call [004010E0h] ; __vbaExitProc
  loc_004A7AF7: push 004A7B88h
  loc_004A7AFC: jmp 004A7B6Eh
  loc_004A7AFE: mov ecx, var_10
  loc_004A7B01: and ecx, 00000004h
  loc_004A7B04: test ecx, ecx
  loc_004A7B06: jz 004A7B11h
  loc_004A7B08: lea ecx, var_24
  loc_004A7B0B: call [004013ACh] ; __vbaFreeObj
  loc_004A7B11: lea edx, var_44
  loc_004A7B14: push edx
  loc_004A7B15: lea eax, var_40
  loc_004A7B18: push eax
  loc_004A7B19: lea ecx, var_3C
  loc_004A7B1C: push ecx
  loc_004A7B1D: lea edx, var_38
  loc_004A7B20: push edx
  loc_004A7B21: lea eax, var_34
  loc_004A7B24: push eax
  loc_004A7B25: lea ecx, var_30
  loc_004A7B28: push ecx
  loc_004A7B29: lea edx, var_2C
  loc_004A7B2C: push edx
  loc_004A7B2D: lea eax, var_28
  loc_004A7B30: push eax
  loc_004A7B31: push 00000008h
  loc_004A7B33: call [004012C8h] ; __vbaFreeStrList
  loc_004A7B39: add esp, 00000024h
  loc_004A7B3C: lea ecx, var_4C
  loc_004A7B3F: push ecx
  loc_004A7B40: lea edx, var_48
  loc_004A7B43: push edx
  loc_004A7B44: push 00000002h
  loc_004A7B46: call [00401058h] ; __vbaFreeObjList
  loc_004A7B4C: add esp, 0000000Ch
  loc_004A7B4F: lea eax, var_8C
  loc_004A7B55: push eax
  loc_004A7B56: lea ecx, var_7C
  loc_004A7B59: push ecx
  loc_004A7B5A: lea edx, var_6C
  loc_004A7B5D: push edx
  loc_004A7B5E: lea eax, var_5C
  loc_004A7B61: push eax
  loc_004A7B62: push 00000004h
  loc_004A7B64: call [0040104Ch] ; __vbaFreeVarList
  loc_004A7B6A: add esp, 00000014h
  loc_004A7B6D: ret
  loc_004A7B6E: lea ecx, var_E8
  loc_004A7B74: push ecx
  loc_004A7B75: lea edx, var_E4
  loc_004A7B7B: push edx
  loc_004A7B7C: push 00000002h
  loc_004A7B7E: call [00401058h] ; __vbaFreeObjList
  loc_004A7B84: add esp, 0000000Ch
  loc_004A7B87: ret
  loc_004A7B88: mov eax, var_24
  loc_004A7B8B: mov ecx, var_20
  loc_004A7B8E: mov fs:[00000000h], ecx
  loc_004A7B95: pop edi
  loc_004A7B96: pop esi
  loc_004A7B97: pop ebx
  loc_004A7B98: mov esp, ebp
  loc_004A7B9A: pop ebp
  loc_004A7B9B: ret
  loc_004A7B9C: int 03h
  loc_004A7B9D: int 03h
  loc_004A7B9E: int 03h
  loc_004A7B9F: int 03h
  loc_004A7BA0: push ebp
  loc_004A7BA1: mov ebp, esp
  loc_004A7BA3: sub esp, 00000018h
  loc_004A7BA6: push 0040C696h ; __vbaExceptHandler
  loc_004A7BAB: mov eax, fs:[00000000h]
  loc_004A7BB1: push eax
  loc_004A7BB2: mov fs:[00000000h], esp
  loc_004A7BB9: mov eax, 00000158h
  loc_004A7BBE: call 0040C690h ; __vbaChkstk
  loc_004A7BC3: push ebx
  loc_004A7BC4: push esi
  loc_004A7BC5: push edi
  loc_004A7BC6: mov var_18, esp
  loc_004A7BC9: mov var_14, 004062B8h
  loc_004A7BD0: mov var_10, 00000000h
  loc_004A7BD7: mov var_C, 00000000h
  loc_004A7BDE: mov var_4, 00000001h
  loc_004A7BE5: mov var_4, 00000002h
  loc_004A7BEC: push 00000001h
  loc_004A7BEE: call [004010F8h] ; __vbaOnError
  loc_004A7BF4: mov var_4, 00000006h
  loc_004A7BFB: push 00000000h
  loc_004A7BFD: mov eax, [004DC138h]
  loc_004A7C02: mov ecx, [eax+0000005Ch]
  loc_004A7C05: push ecx
  loc_004A7C06: call [00401200h] ; __vbaObjIs
  loc_004A7C0C: movsx edx, ax
  loc_004A7C0F: test edx, edx
  loc_004A7C11: jz 004A8318h
  loc_004A7C17: mov var_4, 00000008h
  loc_004A7C1E: push 0041C3E0h
  loc_004A7C23: call [004011ECh] ; __vbaNew
  loc_004A7C29: push eax
  loc_004A7C2A: lea eax, var_30
  loc_004A7C2D: push eax
  loc_004A7C2E: call [004010FCh] ; __vbaObjSet
  loc_004A7C34: push eax
  loc_004A7C35: mov ecx, [004DC138h]
  loc_004A7C3B: add ecx, 00000058h
  loc_004A7C3E: push ecx
  loc_004A7C3F: call [00401108h] ; __vbaObjSetAddref
  loc_004A7C45: lea ecx, var_30
  loc_004A7C48: call [004013ACh] ; __vbaFreeObj
  loc_004A7C4E: mov var_4, 0000000Ah
  loc_004A7C55: mov edx, [004DC138h]
  loc_004A7C5B: mov eax, [edx+00000058h]
  loc_004A7C5E: push eax
  loc_004A7C5F: lea ecx, var_E0
  loc_004A7C65: push ecx
  loc_004A7C66: call [00401108h] ; __vbaObjSetAddref
  loc_004A7C6C: mov var_4, 0000000Ch
  loc_004A7C73: cmp [004DC0A8h], 00000000h
  loc_004A7C7A: jnz 004A7C98h
  loc_004A7C7C: push 004DC0A8h
  loc_004A7C81: push 00419654h
  loc_004A7C86: call [0040129Ch] ; __vbaNew2
  loc_004A7C8C: mov var_10C, 004DC0A8h
  loc_004A7C96: jmp 004A7CA2h
  loc_004A7C98: mov var_10C, 004DC0A8h
  loc_004A7CA2: mov edx, var_10C
  loc_004A7CA8: mov eax, [edx]
  loc_004A7CAA: mov var_84, eax
  loc_004A7CB0: mov var_8C, 00000009h
  loc_004A7CBA: mov eax, 00000010h
  loc_004A7CBF: call 0040C690h ; __vbaChkstk
  loc_004A7CC4: mov ecx, esp
  loc_004A7CC6: mov edx, var_8C
  loc_004A7CCC: mov [ecx], edx
  loc_004A7CCE: mov eax, var_88
  loc_004A7CD4: mov [ecx+00000004h], eax
  loc_004A7CD7: mov edx, var_84
  loc_004A7CDD: mov [ecx+00000008h], edx
  loc_004A7CE0: mov eax, var_80
  loc_004A7CE3: mov [ecx+0000000Ch], eax
  loc_004A7CE6: mov ecx, var_E0
  loc_004A7CEC: mov edx, [ecx]
  loc_004A7CEE: mov eax, var_E0
  loc_004A7CF4: push eax
  loc_004A7CF5: call [edx+00000028h]
  loc_004A7CF8: fnclex
  loc_004A7CFA: mov var_C8, eax
  loc_004A7D00: cmp var_C8, 00000000h
  loc_004A7D07: jge 004A7D2Ch
  loc_004A7D09: push 00000028h
  loc_004A7D0B: push 0041C3F0h
  loc_004A7D10: mov ecx, var_E0
  loc_004A7D16: push ecx
  loc_004A7D17: mov edx, var_C8
  loc_004A7D1D: push edx
  loc_004A7D1E: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7D24: mov var_110, eax
  loc_004A7D2A: jmp 004A7D36h
  loc_004A7D2C: mov var_110, 00000000h
  loc_004A7D36: mov var_4, 0000000Eh
  loc_004A7D3D: push 00000001h
  loc_004A7D3F: mov eax, var_E0
  loc_004A7D45: mov ecx, [eax]
  loc_004A7D47: mov edx, var_E0
  loc_004A7D4D: push edx
  loc_004A7D4E: call [ecx+00000050h]
  loc_004A7D51: fnclex
  loc_004A7D53: mov var_C8, eax
  loc_004A7D59: cmp var_C8, 00000000h
  loc_004A7D60: jge 004A7D85h
  loc_004A7D62: push 00000050h
  loc_004A7D64: push 0041C3F0h
  loc_004A7D69: mov eax, var_E0
  loc_004A7D6F: push eax
  loc_004A7D70: mov ecx, var_C8
  loc_004A7D76: push ecx
  loc_004A7D77: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7D7D: mov var_114, eax
  loc_004A7D83: jmp 004A7D8Fh
  loc_004A7D85: mov var_114, 00000000h
  loc_004A7D8F: mov var_4, 00000010h
  loc_004A7D96: push 0041E59Ch ; "Select (Select StatusRodada From Rodadas Where ID_Rodada = ?) as StatusRodada, getDate() as Dt "
  loc_004A7D9B: mov edx, var_E0
  loc_004A7DA1: mov eax, [edx]
  loc_004A7DA3: mov ecx, var_E0
  loc_004A7DA9: push ecx
  loc_004A7DAA: call [eax+00000030h]
  loc_004A7DAD: fnclex
  loc_004A7DAF: mov var_C8, eax
  loc_004A7DB5: cmp var_C8, 00000000h
  loc_004A7DBC: jge 004A7DE1h
  loc_004A7DBE: push 00000030h
  loc_004A7DC0: push 0041C3F0h
  loc_004A7DC5: mov edx, var_E0
  loc_004A7DCB: push edx
  loc_004A7DCC: mov eax, var_C8
  loc_004A7DD2: push eax
  loc_004A7DD3: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7DD9: mov var_118, eax
  loc_004A7DDF: jmp 004A7DEBh
  loc_004A7DE1: mov var_118, 00000000h
  loc_004A7DEB: mov var_4, 00000012h
  loc_004A7DF2: lea ecx, var_34
  loc_004A7DF5: push ecx
  loc_004A7DF6: mov edx, var_E0
  loc_004A7DFC: mov eax, [edx]
  loc_004A7DFE: mov ecx, var_E0
  loc_004A7E04: push ecx
  loc_004A7E05: call [eax+0000004Ch]
  loc_004A7E08: fnclex
  loc_004A7E0A: mov var_CC, eax
  loc_004A7E10: cmp var_CC, 00000000h
  loc_004A7E17: jge 004A7E3Ch
  loc_004A7E19: push 0000004Ch
  loc_004A7E1B: push 0041C3F0h
  loc_004A7E20: mov edx, var_E0
  loc_004A7E26: push edx
  loc_004A7E27: mov eax, var_CC
  loc_004A7E2D: push eax
  loc_004A7E2E: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7E34: mov var_11C, eax
  loc_004A7E3A: jmp 004A7E46h
  loc_004A7E3C: mov var_11C, 00000000h
  loc_004A7E46: mov ecx, var_34
  loc_004A7E49: mov var_D0, ecx
  loc_004A7E4F: mov edx, arg_8
  loc_004A7E52: mov eax, [edx]
  loc_004A7E54: mov var_84, eax
  loc_004A7E5A: mov var_8C, 00000003h
  loc_004A7E64: lea ecx, var_30
  loc_004A7E67: push ecx
  loc_004A7E68: mov eax, 00000010h
  loc_004A7E6D: call 0040C690h ; __vbaChkstk
  loc_004A7E72: mov edx, esp
  loc_004A7E74: mov eax, var_8C
  loc_004A7E7A: mov [edx], eax
  loc_004A7E7C: mov ecx, var_88
  loc_004A7E82: mov [edx+00000004h], ecx
  loc_004A7E85: mov eax, var_84
  loc_004A7E8B: mov [edx+00000008h], eax
  loc_004A7E8E: mov ecx, var_80
  loc_004A7E91: mov [edx+0000000Ch], ecx
  loc_004A7E94: push 00000004h
  loc_004A7E96: push 00000001h
  loc_004A7E98: push 00000003h
  loc_004A7E9A: push 0041D8B8h ; "ID_Rodada"
  loc_004A7E9F: mov edx, var_E0
  loc_004A7EA5: mov eax, [edx]
  loc_004A7EA7: mov ecx, var_E0
  loc_004A7EAD: push ecx
  loc_004A7EAE: call [eax+00000048h]
  loc_004A7EB1: fnclex
  loc_004A7EB3: mov var_C8, eax
  loc_004A7EB9: cmp var_C8, 00000000h
  loc_004A7EC0: jge 004A7EE5h
  loc_004A7EC2: push 00000048h
  loc_004A7EC4: push 0041C3F0h
  loc_004A7EC9: mov edx, var_E0
  loc_004A7ECF: push edx
  loc_004A7ED0: mov eax, var_C8
  loc_004A7ED6: push eax
  loc_004A7ED7: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7EDD: mov var_120, eax
  loc_004A7EE3: jmp 004A7EEFh
  loc_004A7EE5: mov var_120, 00000000h
  loc_004A7EEF: mov ecx, var_30
  loc_004A7EF2: mov var_100, ecx
  loc_004A7EF8: mov var_30, 00000000h
  loc_004A7EFF: mov edx, var_100
  loc_004A7F05: push edx
  loc_004A7F06: lea eax, var_38
  loc_004A7F09: push eax
  loc_004A7F0A: call [004010FCh] ; __vbaObjSet
  loc_004A7F10: push eax
  loc_004A7F11: mov ecx, var_D0
  loc_004A7F17: mov edx, [ecx]
  loc_004A7F19: mov eax, var_D0
  loc_004A7F1F: push eax
  loc_004A7F20: call [edx+00000028h]
  loc_004A7F23: fnclex
  loc_004A7F25: mov var_D4, eax
  loc_004A7F2B: cmp var_D4, 00000000h
  loc_004A7F32: jge 004A7F57h
  loc_004A7F34: push 00000028h
  loc_004A7F36: push 0041C510h
  loc_004A7F3B: mov ecx, var_D0
  loc_004A7F41: push ecx
  loc_004A7F42: mov edx, var_D4
  loc_004A7F48: push edx
  loc_004A7F49: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7F4F: mov var_124, eax
  loc_004A7F55: jmp 004A7F61h
  loc_004A7F57: mov var_124, 00000000h
  loc_004A7F61: lea eax, var_34
  loc_004A7F64: push eax
  loc_004A7F65: lea ecx, var_38
  loc_004A7F68: push ecx
  loc_004A7F69: push 00000002h
  loc_004A7F6B: call [00401058h] ; __vbaFreeObjList
  loc_004A7F71: add esp, 0000000Ch
  loc_004A7F74: mov var_4, 00000014h
  loc_004A7F7B: push FFFFFFFFh
  loc_004A7F7D: mov edx, var_E0
  loc_004A7F83: mov eax, [edx]
  loc_004A7F85: mov ecx, var_E0
  loc_004A7F8B: push ecx
  loc_004A7F8C: call [eax+00000040h]
  loc_004A7F8F: fnclex
  loc_004A7F91: mov var_C8, eax
  loc_004A7F97: cmp var_C8, 00000000h
  loc_004A7F9E: jge 004A7FC3h
  loc_004A7FA0: push 00000040h
  loc_004A7FA2: push 0041C3F0h
  loc_004A7FA7: mov edx, var_E0
  loc_004A7FAD: push edx
  loc_004A7FAE: mov eax, var_C8
  loc_004A7FB4: push eax
  loc_004A7FB5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7FBB: mov var_128, eax
  loc_004A7FC1: jmp 004A7FCDh
  loc_004A7FC3: mov var_128, 00000000h
  loc_004A7FCD: mov var_4, 00000016h
  loc_004A7FD4: push 00000000h
  loc_004A7FD6: lea ecx, var_E0
  loc_004A7FDC: push ecx
  loc_004A7FDD: call [00401108h] ; __vbaObjSetAddref
  loc_004A7FE3: mov var_4, 00000018h
  loc_004A7FEA: push 0041A6ECh
  loc_004A7FEF: call [004011ECh] ; __vbaNew
  loc_004A7FF5: push eax
  loc_004A7FF6: lea edx, var_30
  loc_004A7FF9: push edx
  loc_004A7FFA: call [004010FCh] ; __vbaObjSet
  loc_004A8000: push eax
  loc_004A8001: mov eax, [004DC138h]
  loc_004A8006: add eax, 0000005Ch
  loc_004A8009: push eax
  loc_004A800A: call [00401108h] ; __vbaObjSetAddref
  loc_004A8010: lea ecx, var_30
  loc_004A8013: call [004013ACh] ; __vbaFreeObj
  loc_004A8019: mov var_4, 0000001Ah
  loc_004A8020: mov ecx, [004DC138h]
  loc_004A8026: mov edx, [ecx+0000005Ch]
  loc_004A8029: push edx
  loc_004A802A: lea eax, var_E4
  loc_004A8030: push eax
  loc_004A8031: call [00401108h] ; __vbaObjSetAddref
  loc_004A8037: mov var_4, 0000001Ch
  loc_004A803E: cmp [004DC0A8h], 00000000h
  loc_004A8045: jnz 004A8063h
  loc_004A8047: push 004DC0A8h
  loc_004A804C: push 00419654h
  loc_004A8051: call [0040129Ch] ; __vbaNew2
  loc_004A8057: mov var_12C, 004DC0A8h
  loc_004A8061: jmp 004A806Dh
  loc_004A8063: mov var_12C, 004DC0A8h
  loc_004A806D: mov ecx, var_12C
  loc_004A8073: mov edx, [ecx]
  loc_004A8075: mov var_84, edx
  loc_004A807B: mov var_8C, 00000009h
  loc_004A8085: mov eax, 00000010h
  loc_004A808A: call 0040C690h ; __vbaChkstk
  loc_004A808F: mov eax, esp
  loc_004A8091: mov ecx, var_8C
  loc_004A8097: mov [eax], ecx
  loc_004A8099: mov edx, var_88
  loc_004A809F: mov [eax+00000004h], edx
  loc_004A80A2: mov ecx, var_84
  loc_004A80A8: mov [eax+00000008h], ecx
  loc_004A80AB: mov edx, var_80
  loc_004A80AE: mov [eax+0000000Ch], edx
  loc_004A80B1: mov eax, var_E4
  loc_004A80B7: mov ecx, [eax]
  loc_004A80B9: mov edx, var_E4
  loc_004A80BF: push edx
  loc_004A80C0: call [ecx+0000002Ch]
  loc_004A80C3: fnclex
  loc_004A80C5: mov var_C8, eax
  loc_004A80CB: cmp var_C8, 00000000h
  loc_004A80D2: jge 004A80F7h
  loc_004A80D4: push 0000002Ch
  loc_004A80D6: push 00419CCCh
  loc_004A80DB: mov eax, var_E4
  loc_004A80E1: push eax
  loc_004A80E2: mov ecx, var_C8
  loc_004A80E8: push ecx
  loc_004A80E9: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A80EF: mov var_130, eax
  loc_004A80F5: jmp 004A8101h
  loc_004A80F7: mov var_130, 00000000h
  loc_004A8101: mov var_4, 0000001Eh
  loc_004A8108: push 00000003h
  loc_004A810A: mov edx, var_E4
  loc_004A8110: mov eax, [edx]
  loc_004A8112: mov ecx, var_E4
  loc_004A8118: push ecx
  loc_004A8119: call [eax+000000F0h]
  loc_004A811F: fnclex
  loc_004A8121: mov var_C8, eax
  loc_004A8127: cmp var_C8, 00000000h
  loc_004A812E: jge 004A8156h
  loc_004A8130: push 000000F0h
  loc_004A8135: push 00419CCCh
  loc_004A813A: mov edx, var_E4
  loc_004A8140: push edx
  loc_004A8141: mov eax, var_C8
  loc_004A8147: push eax
  loc_004A8148: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A814E: mov var_134, eax
  loc_004A8154: jmp 004A8160h
  loc_004A8156: mov var_134, 00000000h
  loc_004A8160: mov var_4, 00000020h
  loc_004A8167: push 00000001h
  loc_004A8169: mov ecx, var_E4
  loc_004A816F: mov edx, [ecx]
  loc_004A8171: mov eax, var_E4
  loc_004A8177: push eax
  loc_004A8178: call [edx+0000004Ch]
  loc_004A817B: fnclex
  loc_004A817D: mov var_C8, eax
  loc_004A8183: cmp var_C8, 00000000h
  loc_004A818A: jge 004A81AFh
  loc_004A818C: push 0000004Ch
  loc_004A818E: push 00419CCCh
  loc_004A8193: mov ecx, var_E4
  loc_004A8199: push ecx
  loc_004A819A: mov edx, var_C8
  loc_004A81A0: push edx
  loc_004A81A1: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A81A7: mov var_138, eax
  loc_004A81AD: jmp 004A81B9h
  loc_004A81AF: mov var_138, 00000000h
  loc_004A81B9: mov var_4, 00000022h
  loc_004A81C0: push 00000001h
  loc_004A81C2: mov eax, var_E4
  loc_004A81C8: mov ecx, [eax]
  loc_004A81CA: mov edx, var_E4
  loc_004A81D0: push edx
  loc_004A81D1: call [ecx+0000005Ch]
  loc_004A81D4: fnclex
  loc_004A81D6: mov var_C8, eax
  loc_004A81DC: cmp var_C8, 00000000h
  loc_004A81E3: jge 004A8208h
  loc_004A81E5: push 0000005Ch
  loc_004A81E7: push 00419CCCh
  loc_004A81EC: mov eax, var_E4
  loc_004A81F2: push eax
  loc_004A81F3: mov ecx, var_C8
  loc_004A81F9: push ecx
  loc_004A81FA: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A8200: mov var_13C, eax
  loc_004A8206: jmp 004A8212h
  loc_004A8208: mov var_13C, 00000000h
  loc_004A8212: mov var_4, 00000024h
  loc_004A8219: mov var_94, 80020004h
  loc_004A8223: mov var_9C, 0000000Ah
  loc_004A822D: mov edx, [004DC138h]
  loc_004A8233: mov eax, [edx+00000058h]
  loc_004A8236: mov var_84, eax
  loc_004A823C: mov var_8C, 00000009h
  loc_004A8246: push FFFFFFFFh
  loc_004A8248: push FFFFFFFFh
  loc_004A824A: push FFFFFFFFh
  loc_004A824C: mov eax, 00000010h
  loc_004A8251: call 0040C690h ; __vbaChkstk
  loc_004A8256: mov ecx, esp
  loc_004A8258: mov edx, var_9C
  loc_004A825E: mov [ecx], edx
  loc_004A8260: mov eax, var_98
  loc_004A8266: mov [ecx+00000004h], eax
  loc_004A8269: mov edx, var_94
  loc_004A826F: mov [ecx+00000008h], edx
  loc_004A8272: mov eax, var_90
  loc_004A8278: mov [ecx+0000000Ch], eax
  loc_004A827B: mov eax, 00000010h
  loc_004A8280: call 0040C690h ; __vbaChkstk
  loc_004A8285: mov ecx, esp
  loc_004A8287: mov edx, var_8C
  loc_004A828D: mov [ecx], edx
  loc_004A828F: mov eax, var_88
  loc_004A8295: mov [ecx+00000004h], eax
  loc_004A8298: mov edx, var_84
  loc_004A829E: mov [ecx+00000008h], edx
  loc_004A82A1: mov eax, var_80
  loc_004A82A4: mov [ecx+0000000Ch], eax
  loc_004A82A7: mov ecx, var_E4
  loc_004A82AD: mov edx, [ecx]
  loc_004A82AF: mov eax, var_E4
  loc_004A82B5: push eax
  loc_004A82B6: call [edx+000000A0h]
  loc_004A82BC: fnclex
  loc_004A82BE: mov var_C8, eax
  loc_004A82C4: cmp var_C8, 00000000h
  loc_004A82CB: jge 004A82F3h
  loc_004A82CD: push 000000A0h
  loc_004A82D2: push 00419CCCh
  loc_004A82D7: mov ecx, var_E4
  loc_004A82DD: push ecx
  loc_004A82DE: mov edx, var_C8
  loc_004A82E4: push edx
  loc_004A82E5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A82EB: mov var_140, eax
  loc_004A82F1: jmp 004A82FDh
  loc_004A82F3: mov var_140, 00000000h
  loc_004A82FD: mov var_4, 00000026h
  loc_004A8304: push 00000000h
  loc_004A8306: lea eax, var_E4
  loc_004A830C: push eax
  loc_004A830D: call [00401108h] ; __vbaObjSetAddref
  loc_004A8313: jmp 004A8530h
  loc_004A8318: mov var_4, 0000002Ah
  loc_004A831F: lea ecx, var_30
  loc_004A8322: push ecx
  loc_004A8323: mov edx, [004DC138h]
  loc_004A8329: mov eax, [edx+00000058h]
  loc_004A832C: mov ecx, [004DC138h]
  loc_004A8332: mov edx, [ecx+00000058h]
  loc_004A8335: mov ecx, [edx]
  loc_004A8337: push eax
  loc_004A8338: call [ecx+0000004Ch]
  loc_004A833B: fnclex
  loc_004A833D: mov var_C8, eax
  loc_004A8343: cmp var_C8, 00000000h
  loc_004A834A: jge 004A8372h
  loc_004A834C: push 0000004Ch
  loc_004A834E: push 0041C3F0h
  loc_004A8353: mov edx, [004DC138h]
  loc_004A8359: mov eax, [edx+00000058h]
  loc_004A835C: push eax
  loc_004A835D: mov ecx, var_C8
  loc_004A8363: push ecx
  loc_004A8364: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A836A: mov var_144, eax
  loc_004A8370: jmp 004A837Ch
  loc_004A8372: mov var_144, 00000000h
  loc_004A837C: mov edx, var_30
  loc_004A837F: mov var_CC, edx
  loc_004A8385: mov var_84, 0041D8B8h ; "ID_Rodada"
  loc_004A838F: mov var_8C, 00000008h
  loc_004A8399: lea eax, var_34
  loc_004A839C: push eax
  loc_004A839D: mov eax, 00000010h
  loc_004A83A2: call 0040C690h ; __vbaChkstk
  loc_004A83A7: mov ecx, esp
  loc_004A83A9: mov edx, var_8C
  loc_004A83AF: mov [ecx], edx
  loc_004A83B1: mov eax, var_88
  loc_004A83B7: mov [ecx+00000004h], eax
  loc_004A83BA: mov edx, var_84
  loc_004A83C0: mov [ecx+00000008h], edx
  loc_004A83C3: mov eax, var_80
  loc_004A83C6: mov [ecx+0000000Ch], eax
  loc_004A83C9: mov ecx, var_CC
  loc_004A83CF: mov edx, [ecx]
  loc_004A83D1: mov eax, var_CC
  loc_004A83D7: push eax
  loc_004A83D8: call [edx+00000030h]
  loc_004A83DB: fnclex
  loc_004A83DD: mov var_D0, eax
  loc_004A83E3: cmp var_D0, 00000000h
  loc_004A83EA: jge 004A840Fh
  loc_004A83EC: push 00000030h
  loc_004A83EE: push 0041C520h
  loc_004A83F3: mov ecx, var_CC
  loc_004A83F9: push ecx
  loc_004A83FA: mov edx, var_D0
  loc_004A8400: push edx
  loc_004A8401: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A8407: mov var_148, eax
  loc_004A840D: jmp 004A8419h
  loc_004A840F: mov var_148, 00000000h
  loc_004A8419: mov eax, var_34
  loc_004A841C: mov var_D4, eax
  loc_004A8422: mov ecx, arg_8
  loc_004A8425: mov edx, [ecx]
  loc_004A8427: mov var_94, edx
  loc_004A842D: mov var_9C, 00000003h
  loc_004A8437: mov eax, 00000010h
  loc_004A843C: call 0040C690h ; __vbaChkstk
  loc_004A8441: mov eax, esp
  loc_004A8443: mov ecx, var_9C
  loc_004A8449: mov [eax], ecx
  loc_004A844B: mov edx, var_98
  loc_004A8451: mov [eax+00000004h], edx
  loc_004A8454: mov ecx, var_94
  loc_004A845A: mov [eax+00000008h], ecx
  loc_004A845D: mov edx, var_90
  loc_004A8463: mov [eax+0000000Ch], edx
  loc_004A8466: mov eax, var_D4
  loc_004A846C: mov ecx, [eax]
  loc_004A846E: mov edx, var_D4
  loc_004A8474: push edx
  loc_004A8475: call [ecx+0000002Ch]
  loc_004A8478: fnclex
  loc_004A847A: mov var_D8, eax
  loc_004A8480: cmp var_D8, 00000000h
  loc_004A8487: jge 004A84ACh
  loc_004A8489: push 0000002Ch
  loc_004A848B: push 0041C530h
  loc_004A8490: mov eax, var_D4
  loc_004A8496: push eax
  loc_004A8497: mov ecx, var_D8
  loc_004A849D: push ecx
  loc_004A849E: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A84A4: mov var_14C, eax
  loc_004A84AA: jmp 004A84B6h
  loc_004A84AC: mov var_14C, 00000000h
  loc_004A84B6: lea edx, var_34
  loc_004A84B9: push edx
  loc_004A84BA: lea eax, var_30
  loc_004A84BD: push eax
  loc_004A84BE: push 00000002h
  loc_004A84C0: call [00401058h] ; __vbaFreeObjList
  loc_004A84C6: add esp, 0000000Ch
  loc_004A84C9: mov var_4, 0000002Ch
  loc_004A84D0: push FFFFFFFFh
  loc_004A84D2: mov ecx, [004DC138h]
  loc_004A84D8: mov edx, [ecx+0000005Ch]
  loc_004A84DB: mov eax, [004DC138h]
  loc_004A84E0: mov ecx, [eax+0000005Ch]
  loc_004A84E3: mov eax, [ecx]
  loc_004A84E5: push edx
  loc_004A84E6: call [eax+000000A4h]
  loc_004A84EC: fnclex
  loc_004A84EE: mov var_C8, eax
  loc_004A84F4: cmp var_C8, 00000000h
  loc_004A84FB: jge 004A8526h
  loc_004A84FD: push 000000A4h
  loc_004A8502: push 00419CCCh
  loc_004A8507: mov ecx, [004DC138h]
  loc_004A850D: mov edx, [ecx+0000005Ch]
  loc_004A8510: push edx
  loc_004A8511: mov eax, var_C8
  loc_004A8517: push eax
  loc_004A8518: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A851E: mov var_150, eax
  loc_004A8524: jmp 004A8530h
  loc_004A8526: mov var_150, 00000000h
  loc_004A8530: mov var_4, 00000030h
  loc_004A8537: lea ecx, var_30
  loc_004A853A: push ecx
  loc_004A853B: mov edx, [004DC138h]
  loc_004A8541: mov eax, [edx+0000005Ch]
  loc_004A8544: mov ecx, [004DC138h]
  loc_004A854A: mov edx, [ecx+0000005Ch]
  loc_004A854D: mov ecx, [edx]
  loc_004A854F: push eax
  loc_004A8550: call [ecx+00000054h]
  loc_004A8553: fnclex
  loc_004A8555: mov var_C8, eax
  loc_004A855B: cmp var_C8, 00000000h
  loc_004A8562: jge 004A858Ah
  loc_004A8564: push 00000054h
  loc_004A8566: push 00419CCCh
  loc_004A856B: mov edx, [004DC138h]
  loc_004A8571: mov eax, [edx+0000005Ch]
  loc_004A8574: push eax
  loc_004A8575: mov ecx, var_C8
  loc_004A857B: push ecx
  loc_004A857C: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A8582: mov var_154, eax
  loc_004A8588: jmp 004A8594h
  loc_004A858A: mov var_154, 00000000h
  loc_004A8594: mov edx, var_30
  loc_004A8597: mov var_CC, edx
  loc_004A859D: mov var_84, 0041CA04h ; "Dt"
  loc_004A85A7: mov var_8C, 00000008h
  loc_004A85B1: lea eax, var_34
  loc_004A85B4: push eax
  loc_004A85B5: mov eax, 00000010h
  loc_004A85BA: call 0040C690h ; __vbaChkstk
  loc_004A85BF: mov ecx, esp
  loc_004A85C1: mov edx, var_8C
  loc_004A85C7: mov [ecx], edx
  loc_004A85C9: mov eax, var_88
  loc_004A85CF: mov [ecx+00000004h], eax
  loc_004A85D2: mov edx, var_84
  loc_004A85D8: mov [ecx+00000008h], edx
  loc_004A85DB: mov eax, var_80
  loc_004A85DE: mov [ecx+0000000Ch], eax
  loc_004A85E1: mov ecx, var_CC
  loc_004A85E7: mov edx, [ecx]
  loc_004A85E9: mov eax, var_CC
  loc_004A85EF: push eax
  loc_004A85F0: call [edx+00000028h]
  loc_004A85F3: fnclex
  loc_004A85F5: mov var_D0, eax
  loc_004A85FB: cmp var_D0, 00000000h
  loc_004A8602: jge 004A8627h
  loc_004A8604: push 00000028h
  loc_004A8606: push 00419D9Ch
  loc_004A860B: mov ecx, var_CC
  loc_004A8611: push ecx
  loc_004A8612: mov edx, var_D0
  loc_004A8618: push edx
  loc_004A8619: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A861F: mov var_158, eax
  loc_004A8625: jmp 004A8631h
  loc_004A8627: mov var_158, 00000000h
  loc_004A8631: mov eax, var_34
  loc_004A8634: mov var_D4, eax
  loc_004A863A: lea ecx, var_4C
  loc_004A863D: push ecx
  loc_004A863E: mov edx, var_D4
  loc_004A8644: mov eax, [edx]
  loc_004A8646: mov ecx, var_D4
  loc_004A864C: push ecx
  loc_004A864D: call [eax+00000034h]
  loc_004A8650: fnclex
  loc_004A8652: mov var_D8, eax
  loc_004A8658: cmp var_D8, 00000000h
  loc_004A865F: jge 004A8684h
  loc_004A8661: push 00000034h
  loc_004A8663: push 00419CDCh
  loc_004A8668: mov edx, var_D4
  loc_004A866E: push edx
  loc_004A866F: mov eax, var_D8
  loc_004A8675: push eax
  loc_004A8676: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A867C: mov var_15C, eax
  loc_004A8682: jmp 004A868Eh
  loc_004A8684: mov var_15C, 00000000h
  loc_004A868E: lea ecx, var_4C
  loc_004A8691: push ecx
  loc_004A8692: call [00401278h] ; __vbaDateVar
  loc_004A8698: mov edx, arg_C
  loc_004A869B: fstp real8 ptr [edx]
  loc_004A869D: lea eax, var_34
  loc_004A86A0: push eax
  loc_004A86A1: lea ecx, var_30
  loc_004A86A4: push ecx
  loc_004A86A5: push 00000002h
  loc_004A86A7: call [00401058h] ; __vbaFreeObjList
  loc_004A86AD: add esp, 0000000Ch
  loc_004A86B0: lea ecx, var_4C
  loc_004A86B3: call [00401034h] ; __vbaFreeVar
  loc_004A86B9: mov var_4, 00000032h
  loc_004A86C0: lea edx, var_30
  loc_004A86C3: push edx
  loc_004A86C4: mov eax, [004DC138h]
  loc_004A86C9: mov ecx, [eax+0000005Ch]
  loc_004A86CC: mov edx, [004DC138h]
  loc_004A86D2: mov eax, [edx+0000005Ch]
  loc_004A86D5: mov edx, [eax]
  loc_004A86D7: push ecx
  loc_004A86D8: call [edx+00000054h]
  loc_004A86DB: fnclex
  loc_004A86DD: mov var_C8, eax
  loc_004A86E3: cmp var_C8, 00000000h
  loc_004A86EA: jge 004A8711h
  loc_004A86EC: push 00000054h
  loc_004A86EE: push 00419CCCh
  loc_004A86F3: mov eax, [004DC138h]
  loc_004A86F8: mov ecx, [eax+0000005Ch]
  loc_004A86FB: push ecx
  loc_004A86FC: mov edx, var_C8
  loc_004A8702: push edx
  loc_004A8703: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A8709: mov var_160, eax
  loc_004A870F: jmp 004A871Bh
  loc_004A8711: mov var_160, 00000000h
  loc_004A871B: mov eax, var_30
  loc_004A871E: mov var_CC, eax
  loc_004A8724: mov var_84, 0041DA18h ; "StatusRodada"
  loc_004A872E: mov var_8C, 00000008h
  loc_004A8738: lea ecx, var_34
  loc_004A873B: push ecx
  loc_004A873C: mov eax, 00000010h
  loc_004A8741: call 0040C690h ; __vbaChkstk
  loc_004A8746: mov edx, esp
  loc_004A8748: mov eax, var_8C
  loc_004A874E: mov [edx], eax
  loc_004A8750: mov ecx, var_88
  loc_004A8756: mov [edx+00000004h], ecx
  loc_004A8759: mov eax, var_84
  loc_004A875F: mov [edx+00000008h], eax
  loc_004A8762: mov ecx, var_80
  loc_004A8765: mov [edx+0000000Ch], ecx
  loc_004A8768: mov edx, var_CC
  loc_004A876E: mov eax, [edx]
  loc_004A8770: mov ecx, var_CC
  loc_004A8776: push ecx
  loc_004A8777: call [eax+00000028h]
  loc_004A877A: fnclex
  loc_004A877C: mov var_D0, eax
  loc_004A8782: cmp var_D0, 00000000h
  loc_004A8789: jge 004A87AEh
  loc_004A878B: push 00000028h
  loc_004A878D: push 00419D9Ch
  loc_004A8792: mov edx, var_CC
  loc_004A8798: push edx
  loc_004A8799: mov eax, var_D0
  loc_004A879F: push eax
  loc_004A87A0: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A87A6: mov var_164, eax
  loc_004A87AC: jmp 004A87B8h
  loc_004A87AE: mov var_164, 00000000h
  loc_004A87B8: mov ecx, var_34
  loc_004A87BB: mov var_104, ecx
  loc_004A87C1: mov var_34, 00000000h
  loc_004A87C8: mov edx, var_104
  loc_004A87CE: mov var_44, edx
  loc_004A87D1: mov var_4C, 00000009h
  loc_004A87D8: lea eax, var_4C
  loc_004A87DB: push eax
  loc_004A87DC: call [004011A0h] ; rtcIsNull
  loc_004A87E2: mov var_C0, ax
  loc_004A87E9: lea ecx, var_38
  loc_004A87EC: push ecx
  loc_004A87ED: mov edx, [004DC138h]
  loc_004A87F3: mov eax, [edx+0000005Ch]
  loc_004A87F6: mov ecx, [004DC138h]
  loc_004A87FC: mov edx, [ecx+0000005Ch]
  loc_004A87FF: mov ecx, [edx]
  loc_004A8801: push eax
  loc_004A8802: call [ecx+00000054h]
  loc_004A8805: fnclex
  loc_004A8807: mov var_D4, eax
  loc_004A880D: cmp var_D4, 00000000h
  loc_004A8814: jge 004A883Ch
  loc_004A8816: push 00000054h
  loc_004A8818: push 00419CCCh
  loc_004A881D: mov edx, [004DC138h]
  loc_004A8823: mov eax, [edx+0000005Ch]
  loc_004A8826: push eax
  loc_004A8827: mov ecx, var_D4
  loc_004A882D: push ecx
  loc_004A882E: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A8834: mov var_168, eax
  loc_004A883A: jmp 004A8846h
  loc_004A883C: mov var_168, 00000000h
  loc_004A8846: mov edx, var_38
  loc_004A8849: mov var_D8, edx
  loc_004A884F: mov var_94, 0041DA18h ; "StatusRodada"
  loc_004A8859: mov var_9C, 00000008h
  loc_004A8863: lea eax, var_3C
  loc_004A8866: push eax
  loc_004A8867: mov eax, 00000010h
  loc_004A886C: call 0040C690h ; __vbaChkstk
  loc_004A8871: mov ecx, esp
  loc_004A8873: mov edx, var_9C
  loc_004A8879: mov [ecx], edx
  loc_004A887B: mov eax, var_98
  loc_004A8881: mov [ecx+00000004h], eax
  loc_004A8884: mov edx, var_94
  loc_004A888A: mov [ecx+00000008h], edx
  loc_004A888D: mov eax, var_90
  loc_004A8893: mov [ecx+0000000Ch], eax
  loc_004A8896: mov ecx, var_D8
  loc_004A889C: mov edx, [ecx]
  loc_004A889E: mov eax, var_D8
  loc_004A88A4: push eax
  loc_004A88A5: call [edx+00000028h]
  loc_004A88A8: fnclex
  loc_004A88AA: mov var_DC, eax
  loc_004A88B0: cmp var_DC, 00000000h
  loc_004A88B7: jge 004A88DCh
  loc_004A88B9: push 00000028h
  loc_004A88BB: push 00419D9Ch
  loc_004A88C0: mov ecx, var_D8
  loc_004A88C6: push ecx
  loc_004A88C7: mov edx, var_DC
  loc_004A88CD: push edx
  loc_004A88CE: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A88D4: mov var_16C, eax
  loc_004A88DA: jmp 004A88E6h
  loc_004A88DC: mov var_16C, 00000000h
  loc_004A88E6: mov eax, var_3C
  loc_004A88E9: mov var_108, eax
  loc_004A88EF: mov var_3C, 00000000h
  loc_004A88F6: mov ecx, var_108
  loc_004A88FC: mov var_64, ecx
  loc_004A88FF: mov var_6C, 00000009h
  loc_004A8906: mov var_54, FFFFFFFFh
  loc_004A890D: mov var_5C, 00000002h
  loc_004A8914: mov dx, var_C0
  loc_004A891B: mov var_A4, dx
  loc_004A8922: mov var_AC, 0000000Bh
  loc_004A892C: lea eax, var_6C
  loc_004A892F: push eax
  loc_004A8930: lea ecx, var_5C
  loc_004A8933: push ecx
  loc_004A8934: lea edx, var_AC
  loc_004A893A: push edx
  loc_004A893B: lea eax, var_7C
  loc_004A893E: push eax
  loc_004A893F: call [004012C0h] ; rtcImmediateIf
  loc_004A8945: lea ecx, var_7C
  loc_004A8948: push ecx
  loc_004A8949: call [004012E8h] ; __vbaI4Var
  loc_004A894F: mov var_24, eax
  loc_004A8952: lea edx, var_38
  loc_004A8955: push edx
  loc_004A8956: lea eax, var_30
  loc_004A8959: push eax
  loc_004A895A: push 00000002h
  loc_004A895C: call [00401058h] ; __vbaFreeObjList
  loc_004A8962: add esp, 0000000Ch
  loc_004A8965: lea ecx, var_7C
  loc_004A8968: push ecx
  loc_004A8969: lea edx, var_6C
  loc_004A896C: push edx
  loc_004A896D: lea eax, var_5C
  loc_004A8970: push eax
  loc_004A8971: lea ecx, var_AC
  loc_004A8977: push ecx
  loc_004A8978: lea edx, var_4C
  loc_004A897B: push edx
  loc_004A897C: push 00000005h
  loc_004A897E: call [0040104Ch] ; __vbaFreeVarList
  loc_004A8984: add esp, 00000018h
  loc_004A8987: jmp 004A8B89h
  loc_004A898C: mov var_4, 00000035h
  loc_004A8993: mov edx, 0041E7A4h ; "VerStatusRodada"
  loc_004A8998: lea ecx, var_2C
  loc_004A899B: call [004012B8h] ; __vbaStrCopy
  loc_004A89A1: mov edx, 00418534h ; "qryBINGO"
  loc_004A89A6: lea ecx, var_28
  loc_004A89A9: call [004012B8h] ; __vbaStrCopy
  loc_004A89AF: lea eax, var_2C
  loc_004A89B2: push eax
  loc_004A89B3: lea ecx, var_28
  loc_004A89B6: push ecx
  loc_004A89B7: call 004D89D0h
  loc_004A89BC: mov var_E8, eax
  loc_004A89C2: lea edx, var_2C
  loc_004A89C5: push edx
  loc_004A89C6: lea eax, var_28
  loc_004A89C9: push eax
  loc_004A89CA: push 00000002h
  loc_004A89CC: call [004012C8h] ; __vbaFreeStrList
  loc_004A89D2: add esp, 0000000Ch
  loc_004A89D5: mov ecx, var_E8
  loc_004A89DB: mov var_170, ecx
  loc_004A89E1: cmp var_170, 00000003h
  loc_004A89E8: jz 004A8A0Eh
  loc_004A89EA: cmp var_170, 00000004h
  loc_004A89F1: jz 004A8B69h
  loc_004A89F7: cmp var_170, 00000005h
  loc_004A89FE: jz 004A8B7Ah
  loc_004A8A04: jmp 004A8B89h
  loc_004A8A09: jmp 004A8B89h
  loc_004A8A0E: mov var_4, 00000037h
  loc_004A8A15: call [004012DCh] ; rtcErrObj
  loc_004A8A1B: push eax
  loc_004A8A1C: lea edx, var_34
  loc_004A8A1F: push edx
  loc_004A8A20: call [004010FCh] ; __vbaObjSet
  loc_004A8A26: mov var_D0, eax
  loc_004A8A2C: mov var_74, 80020004h
  loc_004A8A33: mov var_7C, 0000000Ah
  loc_004A8A3A: mov var_64, 80020004h
  loc_004A8A41: mov var_6C, 0000000Ah
  loc_004A8A48: mov var_54, 80020004h
  loc_004A8A4F: mov var_5C, 0000000Ah
  loc_004A8A56: mov var_44, 80020004h
  loc_004A8A5D: mov var_4C, 0000000Ah
  loc_004A8A64: call [004012DCh] ; rtcErrObj
  loc_004A8A6A: push eax
  loc_004A8A6B: lea eax, var_30
  loc_004A8A6E: push eax
  loc_004A8A6F: call [004010FCh] ; __vbaObjSet
  loc_004A8A75: mov var_C8, eax
  loc_004A8A7B: lea ecx, var_C4
  loc_004A8A81: push ecx
  loc_004A8A82: mov edx, var_C8
  loc_004A8A88: mov eax, [edx]
  loc_004A8A8A: mov ecx, var_C8
  loc_004A8A90: push ecx
  loc_004A8A91: call [eax+0000001Ch]
  loc_004A8A94: fnclex
  loc_004A8A96: mov var_CC, eax
  loc_004A8A9C: cmp var_CC, 00000000h
  loc_004A8AA3: jge 004A8AC8h
  loc_004A8AA5: push 0000001Ch
  loc_004A8AA7: push 004188D4h
  loc_004A8AAC: mov edx, var_C8
  loc_004A8AB2: push edx
  loc_004A8AB3: mov eax, var_CC
  loc_004A8AB9: push eax
  loc_004A8ABA: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A8AC0: mov var_174, eax
  loc_004A8AC6: jmp 004A8AD2h
  loc_004A8AC8: mov var_174, 00000000h
  loc_004A8AD2: lea ecx, var_7C
  loc_004A8AD5: push ecx
  loc_004A8AD6: lea edx, var_6C
  loc_004A8AD9: push edx
  loc_004A8ADA: lea eax, var_5C
  loc_004A8ADD: push eax
  loc_004A8ADE: lea ecx, var_4C
  loc_004A8AE1: push ecx
  loc_004A8AE2: mov edx, var_C4
  loc_004A8AE8: push edx
  loc_004A8AE9: mov eax, var_D0
  loc_004A8AEF: mov ecx, [eax]
  loc_004A8AF1: mov edx, var_D0
  loc_004A8AF7: push edx
  loc_004A8AF8: call [ecx+00000044h]
  loc_004A8AFB: fnclex
  loc_004A8AFD: mov var_D4, eax
  loc_004A8B03: cmp var_D4, 00000000h
  loc_004A8B0A: jge 004A8B2Fh
  loc_004A8B0C: push 00000044h
  loc_004A8B0E: push 004188D4h
  loc_004A8B13: mov eax, var_D0
  loc_004A8B19: push eax
  loc_004A8B1A: mov ecx, var_D4
  loc_004A8B20: push ecx
  loc_004A8B21: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A8B27: mov var_178, eax
  loc_004A8B2D: jmp 004A8B39h
  loc_004A8B2F: mov var_178, 00000000h
  loc_004A8B39: lea edx, var_34
  loc_004A8B3C: push edx
  loc_004A8B3D: lea eax, var_30
  loc_004A8B40: push eax
  loc_004A8B41: push 00000002h
  loc_004A8B43: call [00401058h] ; __vbaFreeObjList
  loc_004A8B49: add esp, 0000000Ch
  loc_004A8B4C: lea ecx, var_7C
  loc_004A8B4F: push ecx
  loc_004A8B50: lea edx, var_6C
  loc_004A8B53: push edx
  loc_004A8B54: lea eax, var_5C
  loc_004A8B57: push eax
  loc_004A8B58: lea ecx, var_4C
  loc_004A8B5B: push ecx
  loc_004A8B5C: push 00000004h
  loc_004A8B5E: call [0040104Ch] ; __vbaFreeVarList
  loc_004A8B64: add esp, 00000014h
  loc_004A8B67: jmp 004A8B89h
  loc_004A8B69: mov var_4, 00000039h
  loc_004A8B70: push FFFFFFFEh
  loc_004A8B72: call [0040107Ch] ; __vbaResume
  loc_004A8B78: jmp 004A8B89h
  loc_004A8B7A: mov var_4, 0000003Bh
  loc_004A8B81: push FFFFFFFFh
  loc_004A8B83: call [0040107Ch] ; __vbaResume
  loc_004A8B89: call [004010E0h] ; __vbaExitProc
  loc_004A8B8F: fwait
  loc_004A8B90: push 004A8BFBh
  loc_004A8B95: jmp 004A8BE1h
  loc_004A8B97: lea edx, var_2C
  loc_004A8B9A: push edx
  loc_004A8B9B: lea eax, var_28
  loc_004A8B9E: push eax
  loc_004A8B9F: push 00000002h
  loc_004A8BA1: call [004012C8h] ; __vbaFreeStrList
  loc_004A8BA7: add esp, 0000000Ch
  loc_004A8BAA: lea ecx, var_3C
  loc_004A8BAD: push ecx
  loc_004A8BAE: lea edx, var_38
  loc_004A8BB1: push edx
  loc_004A8BB2: lea eax, var_34
  loc_004A8BB5: push eax
  loc_004A8BB6: lea ecx, var_30
  loc_004A8BB9: push ecx
  loc_004A8BBA: push 00000004h
  loc_004A8BBC: call [00401058h] ; __vbaFreeObjList
  loc_004A8BC2: add esp, 00000014h
  loc_004A8BC5: lea edx, var_7C
  loc_004A8BC8: push edx
  loc_004A8BC9: lea eax, var_6C
  loc_004A8BCC: push eax
  loc_004A8BCD: lea ecx, var_5C
  loc_004A8BD0: push ecx
  loc_004A8BD1: lea edx, var_4C
  loc_004A8BD4: push edx
  loc_004A8BD5: push 00000004h
  loc_004A8BD7: call [0040104Ch] ; __vbaFreeVarList
  loc_004A8BDD: add esp, 00000014h
  loc_004A8BE0: ret
  loc_004A8BE1: lea eax, var_E4
  loc_004A8BE7: push eax
  loc_004A8BE8: lea ecx, var_E0
  loc_004A8BEE: push ecx
  loc_004A8BEF: push 00000002h
  loc_004A8BF1: call [00401058h] ; __vbaFreeObjList
  loc_004A8BF7: add esp, 0000000Ch
  loc_004A8BFA: ret
  loc_004A8BFB: mov eax, var_24
  loc_004A8BFE: mov ecx, var_20
  loc_004A8C01: mov fs:[00000000h], ecx
  loc_004A8C08: pop edi
  loc_004A8C09: pop esi
  loc_004A8C0A: pop ebx
  loc_004A8C0B: mov esp, ebp
  loc_004A8C0D: pop ebp
  loc_004A8C0E: retn 0008h
End Sub

Private Sub Proc_11_9_4A7BA0() '4A7BA0
  loc_004A7BA0: push ebp
  loc_004A7BA1: mov ebp, esp
  loc_004A7BA3: sub esp, 00000018h
  loc_004A7BA6: push 0040C696h ; __vbaExceptHandler
  loc_004A7BAB: mov eax, fs:[00000000h]
  loc_004A7BB1: push eax
  loc_004A7BB2: mov fs:[00000000h], esp
  loc_004A7BB9: mov eax, 00000158h
  loc_004A7BBE: call 0040C690h ; __vbaChkstk
  loc_004A7BC3: push ebx
  loc_004A7BC4: push esi
  loc_004A7BC5: push edi
  loc_004A7BC6: mov var_18, esp
  loc_004A7BC9: mov var_14, 004062B8h
  loc_004A7BD0: mov var_10, 00000000h
  loc_004A7BD7: mov var_C, 00000000h
  loc_004A7BDE: mov var_4, 00000001h
  loc_004A7BE5: mov var_4, 00000002h
  loc_004A7BEC: push 00000001h
  loc_004A7BEE: call [004010F8h] ; __vbaOnError
  loc_004A7BF4: mov var_4, 00000006h
  loc_004A7BFB: push 00000000h
  loc_004A7BFD: mov eax, [004DC138h]
  loc_004A7C02: mov ecx, [eax+0000005Ch]
  loc_004A7C05: push ecx
  loc_004A7C06: call [00401200h] ; __vbaObjIs
  loc_004A7C0C: movsx edx, ax
  loc_004A7C0F: test edx, edx
  loc_004A7C11: jz 004A8318h
  loc_004A7C17: mov var_4, 00000008h
  loc_004A7C1E: push 0041C3E0h
  loc_004A7C23: call [004011ECh] ; __vbaNew
  loc_004A7C29: push eax
  loc_004A7C2A: lea eax, var_30
  loc_004A7C2D: push eax
  loc_004A7C2E: call [004010FCh] ; __vbaObjSet
  loc_004A7C34: push eax
  loc_004A7C35: mov ecx, [004DC138h]
  loc_004A7C3B: add ecx, 00000058h
  loc_004A7C3E: push ecx
  loc_004A7C3F: call [00401108h] ; __vbaObjSetAddref
  loc_004A7C45: lea ecx, var_30
  loc_004A7C48: call [004013ACh] ; __vbaFreeObj
  loc_004A7C4E: mov var_4, 0000000Ah
  loc_004A7C55: mov edx, [004DC138h]
  loc_004A7C5B: mov eax, [edx+00000058h]
  loc_004A7C5E: push eax
  loc_004A7C5F: lea ecx, var_E0
  loc_004A7C65: push ecx
  loc_004A7C66: call [00401108h] ; __vbaObjSetAddref
  loc_004A7C6C: mov var_4, 0000000Ch
  loc_004A7C73: cmp [004DC0A8h], 00000000h
  loc_004A7C7A: jnz 004A7C98h
  loc_004A7C7C: push 004DC0A8h
  loc_004A7C81: push 00419654h
  loc_004A7C86: call [0040129Ch] ; __vbaNew2
  loc_004A7C8C: mov var_10C, 004DC0A8h
  loc_004A7C96: jmp 004A7CA2h
  loc_004A7C98: mov var_10C, 004DC0A8h
  loc_004A7CA2: mov edx, var_10C
  loc_004A7CA8: mov eax, [edx]
  loc_004A7CAA: mov var_84, eax
  loc_004A7CB0: mov var_8C, 00000009h
  loc_004A7CBA: mov eax, 00000010h
  loc_004A7CBF: call 0040C690h ; __vbaChkstk
  loc_004A7CC4: mov ecx, esp
  loc_004A7CC6: mov edx, var_8C
  loc_004A7CCC: mov [ecx], edx
  loc_004A7CCE: mov eax, var_88
  loc_004A7CD4: mov [ecx+00000004h], eax
  loc_004A7CD7: mov edx, var_84
  loc_004A7CDD: mov [ecx+00000008h], edx
  loc_004A7CE0: mov eax, var_80
  loc_004A7CE3: mov [ecx+0000000Ch], eax
  loc_004A7CE6: mov ecx, var_E0
  loc_004A7CEC: mov edx, [ecx]
  loc_004A7CEE: mov eax, var_E0
  loc_004A7CF4: push eax
  loc_004A7CF5: call [edx+00000028h]
  loc_004A7CF8: fnclex
  loc_004A7CFA: mov var_C8, eax
  loc_004A7D00: cmp var_C8, 00000000h
  loc_004A7D07: jge 004A7D2Ch
  loc_004A7D09: push 00000028h
  loc_004A7D0B: push 0041C3F0h
  loc_004A7D10: mov ecx, var_E0
  loc_004A7D16: push ecx
  loc_004A7D17: mov edx, var_C8
  loc_004A7D1D: push edx
  loc_004A7D1E: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7D24: mov var_110, eax
  loc_004A7D2A: jmp 004A7D36h
  loc_004A7D2C: mov var_110, 00000000h
  loc_004A7D36: mov var_4, 0000000Eh
  loc_004A7D3D: push 00000001h
  loc_004A7D3F: mov eax, var_E0
  loc_004A7D45: mov ecx, [eax]
  loc_004A7D47: mov edx, var_E0
  loc_004A7D4D: push edx
  loc_004A7D4E: call [ecx+00000050h]
  loc_004A7D51: fnclex
  loc_004A7D53: mov var_C8, eax
  loc_004A7D59: cmp var_C8, 00000000h
  loc_004A7D60: jge 004A7D85h
  loc_004A7D62: push 00000050h
  loc_004A7D64: push 0041C3F0h
  loc_004A7D69: mov eax, var_E0
  loc_004A7D6F: push eax
  loc_004A7D70: mov ecx, var_C8
  loc_004A7D76: push ecx
  loc_004A7D77: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7D7D: mov var_114, eax
  loc_004A7D83: jmp 004A7D8Fh
  loc_004A7D85: mov var_114, 00000000h
  loc_004A7D8F: mov var_4, 00000010h
  loc_004A7D96: push 0041E59Ch ; "Select (Select StatusRodada From Rodadas Where ID_Rodada = ?) as StatusRodada, getDate() as Dt "
  loc_004A7D9B: mov edx, var_E0
  loc_004A7DA1: mov eax, [edx]
  loc_004A7DA3: mov ecx, var_E0
  loc_004A7DA9: push ecx
  loc_004A7DAA: call [eax+00000030h]
  loc_004A7DAD: fnclex
  loc_004A7DAF: mov var_C8, eax
  loc_004A7DB5: cmp var_C8, 00000000h
  loc_004A7DBC: jge 004A7DE1h
  loc_004A7DBE: push 00000030h
  loc_004A7DC0: push 0041C3F0h
  loc_004A7DC5: mov edx, var_E0
  loc_004A7DCB: push edx
  loc_004A7DCC: mov eax, var_C8
  loc_004A7DD2: push eax
  loc_004A7DD3: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7DD9: mov var_118, eax
  loc_004A7DDF: jmp 004A7DEBh
  loc_004A7DE1: mov var_118, 00000000h
  loc_004A7DEB: mov var_4, 00000012h
  loc_004A7DF2: lea ecx, var_34
  loc_004A7DF5: push ecx
  loc_004A7DF6: mov edx, var_E0
  loc_004A7DFC: mov eax, [edx]
  loc_004A7DFE: mov ecx, var_E0
  loc_004A7E04: push ecx
  loc_004A7E05: call [eax+0000004Ch]
  loc_004A7E08: fnclex
  loc_004A7E0A: mov var_CC, eax
  loc_004A7E10: cmp var_CC, 00000000h
  loc_004A7E17: jge 004A7E3Ch
  loc_004A7E19: push 0000004Ch
  loc_004A7E1B: push 0041C3F0h
  loc_004A7E20: mov edx, var_E0
  loc_004A7E26: push edx
  loc_004A7E27: mov eax, var_CC
  loc_004A7E2D: push eax
  loc_004A7E2E: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7E34: mov var_11C, eax
  loc_004A7E3A: jmp 004A7E46h
  loc_004A7E3C: mov var_11C, 00000000h
  loc_004A7E46: mov ecx, var_34
  loc_004A7E49: mov var_D0, ecx
  loc_004A7E4F: mov edx, arg_8
  loc_004A7E52: mov eax, [edx]
  loc_004A7E54: mov var_84, eax
  loc_004A7E5A: mov var_8C, 00000003h
  loc_004A7E64: lea ecx, var_30
  loc_004A7E67: push ecx
  loc_004A7E68: mov eax, 00000010h
  loc_004A7E6D: call 0040C690h ; __vbaChkstk
  loc_004A7E72: mov edx, esp
  loc_004A7E74: mov eax, var_8C
  loc_004A7E7A: mov [edx], eax
  loc_004A7E7C: mov ecx, var_88
  loc_004A7E82: mov [edx+00000004h], ecx
  loc_004A7E85: mov eax, var_84
  loc_004A7E8B: mov [edx+00000008h], eax
  loc_004A7E8E: mov ecx, var_80
  loc_004A7E91: mov [edx+0000000Ch], ecx
  loc_004A7E94: push 00000004h
  loc_004A7E96: push 00000001h
  loc_004A7E98: push 00000003h
  loc_004A7E9A: push 0041D8B8h ; "ID_Rodada"
  loc_004A7E9F: mov edx, var_E0
  loc_004A7EA5: mov eax, [edx]
  loc_004A7EA7: mov ecx, var_E0
  loc_004A7EAD: push ecx
  loc_004A7EAE: call [eax+00000048h]
  loc_004A7EB1: fnclex
  loc_004A7EB3: mov var_C8, eax
  loc_004A7EB9: cmp var_C8, 00000000h
  loc_004A7EC0: jge 004A7EE5h
  loc_004A7EC2: push 00000048h
  loc_004A7EC4: push 0041C3F0h
  loc_004A7EC9: mov edx, var_E0
  loc_004A7ECF: push edx
  loc_004A7ED0: mov eax, var_C8
  loc_004A7ED6: push eax
  loc_004A7ED7: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7EDD: mov var_120, eax
  loc_004A7EE3: jmp 004A7EEFh
  loc_004A7EE5: mov var_120, 00000000h
  loc_004A7EEF: mov ecx, var_30
  loc_004A7EF2: mov var_100, ecx
  loc_004A7EF8: mov var_30, 00000000h
  loc_004A7EFF: mov edx, var_100
  loc_004A7F05: push edx
  loc_004A7F06: lea eax, var_38
  loc_004A7F09: push eax
  loc_004A7F0A: call [004010FCh] ; __vbaObjSet
  loc_004A7F10: push eax
  loc_004A7F11: mov ecx, var_D0
  loc_004A7F17: mov edx, [ecx]
  loc_004A7F19: mov eax, var_D0
  loc_004A7F1F: push eax
  loc_004A7F20: call [edx+00000028h]
  loc_004A7F23: fnclex
  loc_004A7F25: mov var_D4, eax
  loc_004A7F2B: cmp var_D4, 00000000h
  loc_004A7F32: jge 004A7F57h
  loc_004A7F34: push 00000028h
  loc_004A7F36: push 0041C510h
  loc_004A7F3B: mov ecx, var_D0
  loc_004A7F41: push ecx
  loc_004A7F42: mov edx, var_D4
  loc_004A7F48: push edx
  loc_004A7F49: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7F4F: mov var_124, eax
  loc_004A7F55: jmp 004A7F61h
  loc_004A7F57: mov var_124, 00000000h
  loc_004A7F61: lea eax, var_34
  loc_004A7F64: push eax
  loc_004A7F65: lea ecx, var_38
  loc_004A7F68: push ecx
  loc_004A7F69: push 00000002h
  loc_004A7F6B: call [00401058h] ; __vbaFreeObjList
  loc_004A7F71: add esp, 0000000Ch
  loc_004A7F74: mov var_4, 00000014h
  loc_004A7F7B: push FFFFFFFFh
  loc_004A7F7D: mov edx, var_E0
  loc_004A7F83: mov eax, [edx]
  loc_004A7F85: mov ecx, var_E0
  loc_004A7F8B: push ecx
  loc_004A7F8C: call [eax+00000040h]
  loc_004A7F8F: fnclex
  loc_004A7F91: mov var_C8, eax
  loc_004A7F97: cmp var_C8, 00000000h
  loc_004A7F9E: jge 004A7FC3h
  loc_004A7FA0: push 00000040h
  loc_004A7FA2: push 0041C3F0h
  loc_004A7FA7: mov edx, var_E0
  loc_004A7FAD: push edx
  loc_004A7FAE: mov eax, var_C8
  loc_004A7FB4: push eax
  loc_004A7FB5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A7FBB: mov var_128, eax
  loc_004A7FC1: jmp 004A7FCDh
  loc_004A7FC3: mov var_128, 00000000h
  loc_004A7FCD: mov var_4, 00000016h
  loc_004A7FD4: push 00000000h
  loc_004A7FD6: lea ecx, var_E0
  loc_004A7FDC: push ecx
  loc_004A7FDD: call [00401108h] ; __vbaObjSetAddref
  loc_004A7FE3: mov var_4, 00000018h
  loc_004A7FEA: push 0041A6ECh
  loc_004A7FEF: call [004011ECh] ; __vbaNew
  loc_004A7FF5: push eax
  loc_004A7FF6: lea edx, var_30
  loc_004A7FF9: push edx
  loc_004A7FFA: call [004010FCh] ; __vbaObjSet
  loc_004A8000: push eax
  loc_004A8001: mov eax, [004DC138h]
  loc_004A8006: add eax, 0000005Ch
  loc_004A8009: push eax
  loc_004A800A: call [00401108h] ; __vbaObjSetAddref
  loc_004A8010: lea ecx, var_30
  loc_004A8013: call [004013ACh] ; __vbaFreeObj
  loc_004A8019: mov var_4, 0000001Ah
  loc_004A8020: mov ecx, [004DC138h]
  loc_004A8026: mov edx, [ecx+0000005Ch]
  loc_004A8029: push edx
  loc_004A802A: lea eax, var_E4
  loc_004A8030: push eax
  loc_004A8031: call [00401108h] ; __vbaObjSetAddref
  loc_004A8037: mov var_4, 0000001Ch
  loc_004A803E: cmp [004DC0A8h], 00000000h
  loc_004A8045: jnz 004A8063h
  loc_004A8047: push 004DC0A8h
  loc_004A804C: push 00419654h
  loc_004A8051: call [0040129Ch] ; __vbaNew2
  loc_004A8057: mov var_12C, 004DC0A8h
  loc_004A8061: jmp 004A806Dh
  loc_004A8063: mov var_12C, 004DC0A8h
  loc_004A806D: mov ecx, var_12C
  loc_004A8073: mov edx, [ecx]
  loc_004A8075: mov var_84, edx
  loc_004A807B: mov var_8C, 00000009h
  loc_004A8085: mov eax, 00000010h
  loc_004A808A: call 0040C690h ; __vbaChkstk
  loc_004A808F: mov eax, esp
  loc_004A8091: mov ecx, var_8C
  loc_004A8097: mov [eax], ecx
  loc_004A8099: mov edx, var_88
  loc_004A809F: mov [eax+00000004h], edx
  loc_004A80A2: mov ecx, var_84
  loc_004A80A8: mov [eax+00000008h], ecx
  loc_004A80AB: mov edx, var_80
  loc_004A80AE: mov [eax+0000000Ch], edx
  loc_004A80B1: mov eax, var_E4
  loc_004A80B7: mov ecx, [eax]
  loc_004A80B9: mov edx, var_E4
  loc_004A80BF: push edx
  loc_004A80C0: call [ecx+0000002Ch]
  loc_004A80C3: fnclex
  loc_004A80C5: mov var_C8, eax
  loc_004A80CB: cmp var_C8, 00000000h
  loc_004A80D2: jge 004A80F7h
  loc_004A80D4: push 0000002Ch
  loc_004A80D6: push 00419CCCh
  loc_004A80DB: mov eax, var_E4
  loc_004A80E1: push eax
  loc_004A80E2: mov ecx, var_C8
  loc_004A80E8: push ecx
  loc_004A80E9: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A80EF: mov var_130, eax
  loc_004A80F5: jmp 004A8101h
  loc_004A80F7: mov var_130, 00000000h
  loc_004A8101: mov var_4, 0000001Eh
  loc_004A8108: push 00000003h
  loc_004A810A: mov edx, var_E4
  loc_004A8110: mov eax, [edx]
  loc_004A8112: mov ecx, var_E4
  loc_004A8118: push ecx
  loc_004A8119: call [eax+000000F0h]
  loc_004A811F: fnclex
  loc_004A8121: mov var_C8, eax
  loc_004A8127: cmp var_C8, 00000000h
  loc_004A812E: jge 004A8156h
  loc_004A8130: push 000000F0h
  loc_004A8135: push 00419CCCh
  loc_004A813A: mov edx, var_E4
  loc_004A8140: push edx
  loc_004A8141: mov eax, var_C8
  loc_004A8147: push eax
  loc_004A8148: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A814E: mov var_134, eax
  loc_004A8154: jmp 004A8160h
  loc_004A8156: mov var_134, 00000000h
  loc_004A8160: mov var_4, 00000020h
  loc_004A8167: push 00000001h
  loc_004A8169: mov ecx, var_E4
  loc_004A816F: mov edx, [ecx]
  loc_004A8171: mov eax, var_E4
  loc_004A8177: push eax
  loc_004A8178: call [edx+0000004Ch]
  loc_004A817B: fnclex
  loc_004A817D: mov var_C8, eax
  loc_004A8183: cmp var_C8, 00000000h
  loc_004A818A: jge 004A81AFh
  loc_004A818C: push 0000004Ch
  loc_004A818E: push 00419CCCh
  loc_004A8193: mov ecx, var_E4
  loc_004A8199: push ecx
  loc_004A819A: mov edx, var_C8
  loc_004A81A0: push edx
  loc_004A81A1: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A81A7: mov var_138, eax
  loc_004A81AD: jmp 004A81B9h
  loc_004A81AF: mov var_138, 00000000h
  loc_004A81B9: mov var_4, 00000022h
  loc_004A81C0: push 00000001h
  loc_004A81C2: mov eax, var_E4
  loc_004A81C8: mov ecx, [eax]
  loc_004A81CA: mov edx, var_E4
  loc_004A81D0: push edx
  loc_004A81D1: call [ecx+0000005Ch]
  loc_004A81D4: fnclex
  loc_004A81D6: mov var_C8, eax
  loc_004A81DC: cmp var_C8, 00000000h
  loc_004A81E3: jge 004A8208h
  loc_004A81E5: push 0000005Ch
  loc_004A81E7: push 00419CCCh
  loc_004A81EC: mov eax, var_E4
  loc_004A81F2: push eax
  loc_004A81F3: mov ecx, var_C8
  loc_004A81F9: push ecx
  loc_004A81FA: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A8200: mov var_13C, eax
  loc_004A8206: jmp 004A8212h
  loc_004A8208: mov var_13C, 00000000h
  loc_004A8212: mov var_4, 00000024h
  loc_004A8219: mov var_94, 80020004h
  loc_004A8223: mov var_9C, 0000000Ah
  loc_004A822D: mov edx, [004DC138h]
  loc_004A8233: mov eax, [edx+00000058h]
  loc_004A8236: mov var_84, eax
  loc_004A823C: mov var_8C, 00000009h
  loc_004A8246: push FFFFFFFFh
  loc_004A8248: push FFFFFFFFh
  loc_004A824A: push FFFFFFFFh
  loc_004A824C: mov eax, 00000010h
  loc_004A8251: call 0040C690h ; __vbaChkstk
  loc_004A8256: mov ecx, esp
  loc_004A8258: mov edx, var_9C
  loc_004A825E: mov [ecx], edx
  loc_004A8260: mov eax, var_98
  loc_004A8266: mov [ecx+00000004h], eax
  loc_004A8269: mov edx, var_94
  loc_004A826F: mov [ecx+00000008h], edx
  loc_004A8272: mov eax, var_90
  loc_004A8278: mov [ecx+0000000Ch], eax
  loc_004A827B: mov eax, 00000010h
  loc_004A8280: call 0040C690h ; __vbaChkstk
  loc_004A8285: mov ecx, esp
  loc_004A8287: mov edx, var_8C
  loc_004A828D: mov [ecx], edx
  loc_004A828F: mov eax, var_88
  loc_004A8295: mov [ecx+00000004h], eax
  loc_004A8298: mov edx, var_84
  loc_004A829E: mov [ecx+00000008h], edx
  loc_004A82A1: mov eax, var_80
  loc_004A82A4: mov [ecx+0000000Ch], eax
  loc_004A82A7: mov ecx, var_E4
  loc_004A82AD: mov edx, [ecx]
  loc_004A82AF: mov eax, var_E4
  loc_004A82B5: push eax
  loc_004A82B6: call [edx+000000A0h]
  loc_004A82BC: fnclex
  loc_004A82BE: mov var_C8, eax
  loc_004A82C4: cmp var_C8, 00000000h
  loc_004A82CB: jge 004A82F3h
  loc_004A82CD: push 000000A0h
  loc_004A82D2: push 00419CCCh
  loc_004A82D7: mov ecx, var_E4
  loc_004A82DD: push ecx
  loc_004A82DE: mov edx, var_C8
  loc_004A82E4: push edx
  loc_004A82E5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A82EB: mov var_140, eax
  loc_004A82F1: jmp 004A82FDh
  loc_004A82F3: mov var_140, 00000000h
  loc_004A82FD: mov var_4, 00000026h
  loc_004A8304: push 00000000h
  loc_004A8306: lea eax, var_E4
  loc_004A830C: push eax
  loc_004A830D: call [00401108h] ; __vbaObjSetAddref
  loc_004A8313: jmp 004A8530h
  loc_004A8318: mov var_4, 0000002Ah
  loc_004A831F: lea ecx, var_30
  loc_004A8322: push ecx
  loc_004A8323: mov edx, [004DC138h]
  loc_004A8329: mov eax, [edx+00000058h]
  loc_004A832C: mov ecx, [004DC138h]
  loc_004A8332: mov edx, [ecx+00000058h]
  loc_004A8335: mov ecx, [edx]
  loc_004A8337: push eax
  loc_004A8338: call [ecx+0000004Ch]
  loc_004A833B: fnclex
  loc_004A833D: mov var_C8, eax
  loc_004A8343: cmp var_C8, 00000000h
  loc_004A834A: jge 004A8372h
  loc_004A834C: push 0000004Ch
  loc_004A834E: push 0041C3F0h
  loc_004A8353: mov edx, [004DC138h]
  loc_004A8359: mov eax, [edx+00000058h]
  loc_004A835C: push eax
  loc_004A835D: mov ecx, var_C8
  loc_004A8363: push ecx
  loc_004A8364: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A836A: mov var_144, eax
  loc_004A8370: jmp 004A837Ch
  loc_004A8372: mov var_144, 00000000h
  loc_004A837C: mov edx, var_30
  loc_004A837F: mov var_CC, edx
  loc_004A8385: mov var_84, 0041D8B8h ; "ID_Rodada"
  loc_004A838F: mov var_8C, 00000008h
  loc_004A8399: lea eax, var_34
  loc_004A839C: push eax
  loc_004A839D: mov eax, 00000010h
  loc_004A83A2: call 0040C690h ; __vbaChkstk
  loc_004A83A7: mov ecx, esp
  loc_004A83A9: mov edx, var_8C
  loc_004A83AF: mov [ecx], edx
  loc_004A83B1: mov eax, var_88
  loc_004A83B7: mov [ecx+00000004h], eax
  loc_004A83BA: mov edx, var_84
  loc_004A83C0: mov [ecx+00000008h], edx
  loc_004A83C3: mov eax, var_80
  loc_004A83C6: mov [ecx+0000000Ch], eax
  loc_004A83C9: mov ecx, var_CC
  loc_004A83CF: mov edx, [ecx]
  loc_004A83D1: mov eax, var_CC
  loc_004A83D7: push eax
  loc_004A83D8: call [edx+00000030h]
  loc_004A83DB: fnclex
  loc_004A83DD: mov var_D0, eax
  loc_004A83E3: cmp var_D0, 00000000h
  loc_004A83EA: jge 004A840Fh
  loc_004A83EC: push 00000030h
  loc_004A83EE: push 0041C520h
  loc_004A83F3: mov ecx, var_CC
  loc_004A83F9: push ecx
  loc_004A83FA: mov edx, var_D0
  loc_004A8400: push edx
  loc_004A8401: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A8407: mov var_148, eax
  loc_004A840D: jmp 004A8419h
  loc_004A840F: mov var_148, 00000000h
  loc_004A8419: mov eax, var_34
  loc_004A841C: mov var_D4, eax
  loc_004A8422: mov ecx, arg_8
  loc_004A8425: mov edx, [ecx]
  loc_004A8427: mov var_94, edx
  loc_004A842D: mov var_9C, 00000003h
  loc_004A8437: mov eax, 00000010h
  loc_004A843C: call 0040C690h ; __vbaChkstk
  loc_004A8441: mov eax, esp
  loc_004A8443: mov ecx, var_9C
  loc_004A8449: mov [eax], ecx
  loc_004A844B: mov edx, var_98
  loc_004A8451: mov [eax+00000004h], edx
  loc_004A8454: mov ecx, var_94
  loc_004A845A: mov [eax+00000008h], ecx
  loc_004A845D: mov edx, var_90
  loc_004A8463: mov [eax+0000000Ch], edx
  loc_004A8466: mov eax, var_D4
  loc_004A846C: mov ecx, [eax]
  loc_004A846E: mov edx, var_D4
  loc_004A8474: push edx
  loc_004A8475: call [ecx+0000002Ch]
  loc_004A8478: fnclex
  loc_004A847A: mov var_D8, eax
  loc_004A8480: cmp var_D8, 00000000h
  loc_004A8487: jge 004A84ACh
  loc_004A8489: push 0000002Ch
  loc_004A848B: push 0041C530h
  loc_004A8490: mov eax, var_D4
  loc_004A8496: push eax
  loc_004A8497: mov ecx, var_D8
  loc_004A849D: push ecx
  loc_004A849E: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A84A4: mov var_14C, eax
  loc_004A84AA: jmp 004A84B6h
  loc_004A84AC: mov var_14C, 00000000h
  loc_004A84B6: lea edx, var_34
  loc_004A84B9: push edx
  loc_004A84BA: lea eax, var_30
  loc_004A84BD: push eax
  loc_004A84BE: push 00000002h
  loc_004A84C0: call [00401058h] ; __vbaFreeObjList
  loc_004A84C6: add esp, 0000000Ch
  loc_004A84C9: mov var_4, 0000002Ch
  loc_004A84D0: push FFFFFFFFh
  loc_004A84D2: mov ecx, [004DC138h]
  loc_004A84D8: mov edx, [ecx+0000005Ch]
  loc_004A84DB: mov eax, [004DC138h]
  loc_004A84E0: mov ecx, [eax+0000005Ch]
  loc_004A84E3: mov eax, [ecx]
  loc_004A84E5: push edx
  loc_004A84E6: call [eax+000000A4h]
  loc_004A84EC: fnclex
  loc_004A84EE: mov var_C8, eax
  loc_004A84F4: cmp var_C8, 00000000h
  loc_004A84FB: jge 004A8526h
  loc_004A84FD: push 000000A4h
  loc_004A8502: push 00419CCCh
  loc_004A8507: mov ecx, [004DC138h]
  loc_004A850D: mov edx, [ecx+0000005Ch]
  loc_004A8510: push edx
  loc_004A8511: mov eax, var_C8
  loc_004A8517: push eax
  loc_004A8518: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A851E: mov var_150, eax
  loc_004A8524: jmp 004A8530h
  loc_004A8526: mov var_150, 00000000h
  loc_004A8530: mov var_4, 00000030h
  loc_004A8537: lea ecx, var_30
  loc_004A853A: push ecx
  loc_004A853B: mov edx, [004DC138h]
  loc_004A8541: mov eax, [edx+0000005Ch]
  loc_004A8544: mov ecx, [004DC138h]
  loc_004A854A: mov edx, [ecx+0000005Ch]
  loc_004A854D: mov ecx, [edx]
  loc_004A854F: push eax
  loc_004A8550: call [ecx+00000054h]
  loc_004A8553: fnclex
  loc_004A8555: mov var_C8, eax
  loc_004A855B: cmp var_C8, 00000000h
  loc_004A8562: jge 004A858Ah
  loc_004A8564: push 00000054h
  loc_004A8566: push 00419CCCh
  loc_004A856B: mov edx, [004DC138h]
  loc_004A8571: mov eax, [edx+0000005Ch]
  loc_004A8574: push eax
  loc_004A8575: mov ecx, var_C8
  loc_004A857B: push ecx
  loc_004A857C: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A8582: mov var_154, eax
  loc_004A8588: jmp 004A8594h
  loc_004A858A: mov var_154, 00000000h
  loc_004A8594: mov edx, var_30
  loc_004A8597: mov var_CC, edx
  loc_004A859D: mov var_84, 0041CA04h ; "Dt"
  loc_004A85A7: mov var_8C, 00000008h
  loc_004A85B1: lea eax, var_34
  loc_004A85B4: push eax
  loc_004A85B5: mov eax, 00000010h
  loc_004A85BA: call 0040C690h ; __vbaChkstk
  loc_004A85BF: mov ecx, esp
  loc_004A85C1: mov edx, var_8C
  loc_004A85C7: mov [ecx], edx
  loc_004A85C9: mov eax, var_88
  loc_004A85CF: mov [ecx+00000004h], eax
  loc_004A85D2: mov edx, var_84
  loc_004A85D8: mov [ecx+00000008h], edx
  loc_004A85DB: mov eax, var_80
  loc_004A85DE: mov [ecx+0000000Ch], eax
  loc_004A85E1: mov ecx, var_CC
  loc_004A85E7: mov edx, [ecx]
  loc_004A85E9: mov eax, var_CC
  loc_004A85EF: push eax
  loc_004A85F0: call [edx+00000028h]
  loc_004A85F3: fnclex
  loc_004A85F5: mov var_D0, eax
  loc_004A85FB: cmp var_D0, 00000000h
  loc_004A8602: jge 004A8627h
  loc_004A8604: push 00000028h
  loc_004A8606: push 00419D9Ch
  loc_004A860B: mov ecx, var_CC
  loc_004A8611: push ecx
  loc_004A8612: mov edx, var_D0
  loc_004A8618: push edx
  loc_004A8619: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A861F: mov var_158, eax
  loc_004A8625: jmp 004A8631h
  loc_004A8627: mov var_158, 00000000h
  loc_004A8631: mov eax, var_34
  loc_004A8634: mov var_D4, eax
  loc_004A863A: lea ecx, var_4C
  loc_004A863D: push ecx
  loc_004A863E: mov edx, var_D4
  loc_004A8644: mov eax, [edx]
  loc_004A8646: mov ecx, var_D4
  loc_004A864C: push ecx
  loc_004A864D: call [eax+00000034h]
  loc_004A8650: fnclex
  loc_004A8652: mov var_D8, eax
  loc_004A8658: cmp var_D8, 00000000h
  loc_004A865F: jge 004A8684h
  loc_004A8661: push 00000034h
  loc_004A8663: push 00419CDCh
  loc_004A8668: mov edx, var_D4
  loc_004A866E: push edx
  loc_004A866F: mov eax, var_D8
  loc_004A8675: push eax
  loc_004A8676: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A867C: mov var_15C, eax
  loc_004A8682: jmp 004A868Eh
  loc_004A8684: mov var_15C, 00000000h
  loc_004A868E: lea ecx, var_4C
  loc_004A8691: push ecx
  loc_004A8692: call [00401278h] ; __vbaDateVar
  loc_004A8698: mov edx, arg_C
  loc_004A869B: fstp real8 ptr [edx]
  loc_004A869D: lea eax, var_34
  loc_004A86A0: push eax
  loc_004A86A1: lea ecx, var_30
  loc_004A86A4: push ecx
  loc_004A86A5: push 00000002h
  loc_004A86A7: call [00401058h] ; __vbaFreeObjList
  loc_004A86AD: add esp, 0000000Ch
  loc_004A86B0: lea ecx, var_4C
  loc_004A86B3: call [00401034h] ; __vbaFreeVar
  loc_004A86B9: mov var_4, 00000032h
  loc_004A86C0: lea edx, var_30
  loc_004A86C3: push edx
  loc_004A86C4: mov eax, [004DC138h]
  loc_004A86C9: mov ecx, [eax+0000005Ch]
  loc_004A86CC: mov edx, [004DC138h]
  loc_004A86D2: mov eax, [edx+0000005Ch]
  loc_004A86D5: mov edx, [eax]
  loc_004A86D7: push ecx
  loc_004A86D8: call [edx+00000054h]
  loc_004A86DB: fnclex
  loc_004A86DD: mov var_C8, eax
  loc_004A86E3: cmp var_C8, 00000000h
  loc_004A86EA: jge 004A8711h
  loc_004A86EC: push 00000054h
  loc_004A86EE: push 00419CCCh
  loc_004A86F3: mov eax, [004DC138h]
  loc_004A86F8: mov ecx, [eax+0000005Ch]
  loc_004A86FB: push ecx
  loc_004A86FC: mov edx, var_C8
  loc_004A8702: push edx
  loc_004A8703: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A8709: mov var_160, eax
  loc_004A870F: jmp 004A871Bh
  loc_004A8711: mov var_160, 00000000h
  loc_004A871B: mov eax, var_30
  loc_004A871E: mov var_CC, eax
  loc_004A8724: mov var_84, 0041DA18h ; "StatusRodada"
  loc_004A872E: mov var_8C, 00000008h
  loc_004A8738: lea ecx, var_34
  loc_004A873B: push ecx
  loc_004A873C: mov eax, 00000010h
  loc_004A8741: call 0040C690h ; __vbaChkstk
  loc_004A8746: mov edx, esp
  loc_004A8748: mov eax, var_8C
  loc_004A874E: mov [edx], eax
  loc_004A8750: mov ecx, var_88
  loc_004A8756: mov [edx+00000004h], ecx
  loc_004A8759: mov eax, var_84
  loc_004A875F: mov [edx+00000008h], eax
  loc_004A8762: mov ecx, var_80
  loc_004A8765: mov [edx+0000000Ch], ecx
  loc_004A8768: mov edx, var_CC
  loc_004A876E: mov eax, [edx]
  loc_004A8770: mov ecx, var_CC
  loc_004A8776: push ecx
  loc_004A8777: call [eax+00000028h]
  loc_004A877A: fnclex
  loc_004A877C: mov var_D0, eax
  loc_004A8782: cmp var_D0, 00000000h
  loc_004A8789: jge 004A87AEh
  loc_004A878B: push 00000028h
  loc_004A878D: push 00419D9Ch
  loc_004A8792: mov edx, var_CC
  loc_004A8798: push edx
  loc_004A8799: mov eax, var_D0
  loc_004A879F: push eax
  loc_004A87A0: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A87A6: mov var_164, eax
  loc_004A87AC: jmp 004A87B8h
  loc_004A87AE: mov var_164, 00000000h
  loc_004A87B8: mov ecx, var_34
  loc_004A87BB: mov var_104, ecx
  loc_004A87C1: mov var_34, 00000000h
  loc_004A87C8: mov edx, var_104
  loc_004A87CE: mov var_44, edx
  loc_004A87D1: mov var_4C, 00000009h
  loc_004A87D8: lea eax, var_4C
  loc_004A87DB: push eax
  loc_004A87DC: call [004011A0h] ; rtcIsNull
  loc_004A87E2: mov var_C0, ax
  loc_004A87E9: lea ecx, var_38
  loc_004A87EC: push ecx
  loc_004A87ED: mov edx, [004DC138h]
  loc_004A87F3: mov eax, [edx+0000005Ch]
  loc_004A87F6: mov ecx, [004DC138h]
  loc_004A87FC: mov edx, [ecx+0000005Ch]
  loc_004A87FF: mov ecx, [edx]
  loc_004A8801: push eax
  loc_004A8802: call [ecx+00000054h]
  loc_004A8805: fnclex
  loc_004A8807: mov var_D4, eax
  loc_004A880D: cmp var_D4, 00000000h
  loc_004A8814: jge 004A883Ch
  loc_004A8816: push 00000054h
  loc_004A8818: push 00419CCCh
  loc_004A881D: mov edx, [004DC138h]
  loc_004A8823: mov eax, [edx+0000005Ch]
  loc_004A8826: push eax
  loc_004A8827: mov ecx, var_D4
  loc_004A882D: push ecx
  loc_004A882E: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A8834: mov var_168, eax
  loc_004A883A: jmp 004A8846h
  loc_004A883C: mov var_168, 00000000h
  loc_004A8846: mov edx, var_38
  loc_004A8849: mov var_D8, edx
  loc_004A884F: mov var_94, 0041DA18h ; "StatusRodada"
  loc_004A8859: mov var_9C, 00000008h
  loc_004A8863: lea eax, var_3C
  loc_004A8866: push eax
  loc_004A8867: mov eax, 00000010h
  loc_004A886C: call 0040C690h ; __vbaChkstk
  loc_004A8871: mov ecx, esp
  loc_004A8873: mov edx, var_9C
  loc_004A8879: mov [ecx], edx
  loc_004A887B: mov eax, var_98
  loc_004A8881: mov [ecx+00000004h], eax
  loc_004A8884: mov edx, var_94
  loc_004A888A: mov [ecx+00000008h], edx
  loc_004A888D: mov eax, var_90
  loc_004A8893: mov [ecx+0000000Ch], eax
  loc_004A8896: mov ecx, var_D8
  loc_004A889C: mov edx, [ecx]
  loc_004A889E: mov eax, var_D8
  loc_004A88A4: push eax
  loc_004A88A5: call [edx+00000028h]
  loc_004A88A8: fnclex
  loc_004A88AA: mov var_DC, eax
  loc_004A88B0: cmp var_DC, 00000000h
  loc_004A88B7: jge 004A88DCh
  loc_004A88B9: push 00000028h
  loc_004A88BB: push 00419D9Ch
  loc_004A88C0: mov ecx, var_D8
  loc_004A88C6: push ecx
  loc_004A88C7: mov edx, var_DC
  loc_004A88CD: push edx
  loc_004A88CE: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A88D4: mov var_16C, eax
  loc_004A88DA: jmp 004A88E6h
  loc_004A88DC: mov var_16C, 00000000h
  loc_004A88E6: mov eax, var_3C
  loc_004A88E9: mov var_108, eax
  loc_004A88EF: mov var_3C, 00000000h
  loc_004A88F6: mov ecx, var_108
  loc_004A88FC: mov var_64, ecx
  loc_004A88FF: mov var_6C, 00000009h
  loc_004A8906: mov var_54, FFFFFFFFh
  loc_004A890D: mov var_5C, 00000002h
  loc_004A8914: mov dx, var_C0
  loc_004A891B: mov var_A4, dx
  loc_004A8922: mov var_AC, 0000000Bh
  loc_004A892C: lea eax, var_6C
  loc_004A892F: push eax
  loc_004A8930: lea ecx, var_5C
  loc_004A8933: push ecx
  loc_004A8934: lea edx, var_AC
  loc_004A893A: push edx
  loc_004A893B: lea eax, var_7C
  loc_004A893E: push eax
  loc_004A893F: call [004012C0h] ; rtcImmediateIf
  loc_004A8945: lea ecx, var_7C
  loc_004A8948: push ecx
  loc_004A8949: call [004012E8h] ; __vbaI4Var
  loc_004A894F: mov var_24, eax
  loc_004A8952: lea edx, var_38
  loc_004A8955: push edx
  loc_004A8956: lea eax, var_30
  loc_004A8959: push eax
  loc_004A895A: push 00000002h
  loc_004A895C: call [00401058h] ; __vbaFreeObjList
  loc_004A8962: add esp, 0000000Ch
  loc_004A8965: lea ecx, var_7C
  loc_004A8968: push ecx
  loc_004A8969: lea edx, var_6C
  loc_004A896C: push edx
  loc_004A896D: lea eax, var_5C
  loc_004A8970: push eax
  loc_004A8971: lea ecx, var_AC
  loc_004A8977: push ecx
  loc_004A8978: lea edx, var_4C
  loc_004A897B: push edx
  loc_004A897C: push 00000005h
  loc_004A897E: call [0040104Ch] ; __vbaFreeVarList
  loc_004A8984: add esp, 00000018h
  loc_004A8987: jmp 004A8B89h
  loc_004A898C: mov var_4, 00000035h
  loc_004A8993: mov edx, 0041E7A4h ; "VerStatusRodada"
  loc_004A8998: lea ecx, var_2C
  loc_004A899B: call [004012B8h] ; __vbaStrCopy
  loc_004A89A1: mov edx, 00418534h ; "qryBINGO"
  loc_004A89A6: lea ecx, var_28
  loc_004A89A9: call [004012B8h] ; __vbaStrCopy
  loc_004A89AF: lea eax, var_2C
  loc_004A89B2: push eax
  loc_004A89B3: lea ecx, var_28
  loc_004A89B6: push ecx
  loc_004A89B7: call 004D89D0h
  loc_004A89BC: mov var_E8, eax
  loc_004A89C2: lea edx, var_2C
  loc_004A89C5: push edx
  loc_004A89C6: lea eax, var_28
  loc_004A89C9: push eax
  loc_004A89CA: push 00000002h
  loc_004A89CC: call [004012C8h] ; __vbaFreeStrList
  loc_004A89D2: add esp, 0000000Ch
  loc_004A89D5: mov ecx, var_E8
  loc_004A89DB: mov var_170, ecx
  loc_004A89E1: cmp var_170, 00000003h
  loc_004A89E8: jz 004A8A0Eh
  loc_004A89EA: cmp var_170, 00000004h
  loc_004A89F1: jz 004A8B69h
  loc_004A89F7: cmp var_170, 00000005h
  loc_004A89FE: jz 004A8B7Ah
  loc_004A8A04: jmp 004A8B89h
  loc_004A8A09: jmp 004A8B89h
  loc_004A8A0E: mov var_4, 00000037h
  loc_004A8A15: call [004012DCh] ; rtcErrObj
  loc_004A8A1B: push eax
  loc_004A8A1C: lea edx, var_34
  loc_004A8A1F: push edx
  loc_004A8A20: call [004010FCh] ; __vbaObjSet
  loc_004A8A26: mov var_D0, eax
  loc_004A8A2C: mov var_74, 80020004h
  loc_004A8A33: mov var_7C, 0000000Ah
  loc_004A8A3A: mov var_64, 80020004h
  loc_004A8A41: mov var_6C, 0000000Ah
  loc_004A8A48: mov var_54, 80020004h
  loc_004A8A4F: mov var_5C, 0000000Ah
  loc_004A8A56: mov var_44, 80020004h
  loc_004A8A5D: mov var_4C, 0000000Ah
  loc_004A8A64: call [004012DCh] ; rtcErrObj
  loc_004A8A6A: push eax
  loc_004A8A6B: lea eax, var_30
  loc_004A8A6E: push eax
  loc_004A8A6F: call [004010FCh] ; __vbaObjSet
  loc_004A8A75: mov var_C8, eax
  loc_004A8A7B: lea ecx, var_C4
  loc_004A8A81: push ecx
  loc_004A8A82: mov edx, var_C8
  loc_004A8A88: mov eax, [edx]
  loc_004A8A8A: mov ecx, var_C8
  loc_004A8A90: push ecx
  loc_004A8A91: call [eax+0000001Ch]
  loc_004A8A94: fnclex
  loc_004A8A96: mov var_CC, eax
  loc_004A8A9C: cmp var_CC, 00000000h
  loc_004A8AA3: jge 004A8AC8h
  loc_004A8AA5: push 0000001Ch
  loc_004A8AA7: push 004188D4h
  loc_004A8AAC: mov edx, var_C8
  loc_004A8AB2: push edx
  loc_004A8AB3: mov eax, var_CC
  loc_004A8AB9: push eax
  loc_004A8ABA: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A8AC0: mov var_174, eax
  loc_004A8AC6: jmp 004A8AD2h
  loc_004A8AC8: mov var_174, 00000000h
  loc_004A8AD2: lea ecx, var_7C
  loc_004A8AD5: push ecx
  loc_004A8AD6: lea edx, var_6C
  loc_004A8AD9: push edx
  loc_004A8ADA: lea eax, var_5C
  loc_004A8ADD: push eax
  loc_004A8ADE: lea ecx, var_4C
  loc_004A8AE1: push ecx
  loc_004A8AE2: mov edx, var_C4
  loc_004A8AE8: push edx
  loc_004A8AE9: mov eax, var_D0
  loc_004A8AEF: mov ecx, [eax]
  loc_004A8AF1: mov edx, var_D0
  loc_004A8AF7: push edx
  loc_004A8AF8: call [ecx+00000044h]
  loc_004A8AFB: fnclex
  loc_004A8AFD: mov var_D4, eax
  loc_004A8B03: cmp var_D4, 00000000h
  loc_004A8B0A: jge 004A8B2Fh
  loc_004A8B0C: push 00000044h
  loc_004A8B0E: push 004188D4h
  loc_004A8B13: mov eax, var_D0
  loc_004A8B19: push eax
  loc_004A8B1A: mov ecx, var_D4
  loc_004A8B20: push ecx
  loc_004A8B21: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A8B27: mov var_178, eax
  loc_004A8B2D: jmp 004A8B39h
  loc_004A8B2F: mov var_178, 00000000h
  loc_004A8B39: lea edx, var_34
  loc_004A8B3C: push edx
  loc_004A8B3D: lea eax, var_30
  loc_004A8B40: push eax
  loc_004A8B41: push 00000002h
  loc_004A8B43: call [00401058h] ; __vbaFreeObjList
  loc_004A8B49: add esp, 0000000Ch
  loc_004A8B4C: lea ecx, var_7C
  loc_004A8B4F: push ecx
  loc_004A8B50: lea edx, var_6C
  loc_004A8B53: push edx
  loc_004A8B54: lea eax, var_5C
  loc_004A8B57: push eax
  loc_004A8B58: lea ecx, var_4C
  loc_004A8B5B: push ecx
  loc_004A8B5C: push 00000004h
  loc_004A8B5E: call [0040104Ch] ; __vbaFreeVarList
  loc_004A8B64: add esp, 00000014h
  loc_004A8B67: jmp 004A8B89h
  loc_004A8B69: mov var_4, 00000039h
  loc_004A8B70: push FFFFFFFEh
  loc_004A8B72: call [0040107Ch] ; __vbaResume
  loc_004A8B78: jmp 004A8B89h
  loc_004A8B7A: mov var_4, 0000003Bh
  loc_004A8B81: push FFFFFFFFh
  loc_004A8B83: call [0040107Ch] ; __vbaResume
  loc_004A8B89: call [004010E0h] ; __vbaExitProc
  loc_004A8B8F: fwait
  loc_004A8B90: push 004A8BFBh
  loc_004A8B95: jmp 004A8BE1h
  loc_004A8B97: lea edx, var_2C
  loc_004A8B9A: push edx
  loc_004A8B9B: lea eax, var_28
  loc_004A8B9E: push eax
  loc_004A8B9F: push 00000002h
  loc_004A8BA1: call [004012C8h] ; __vbaFreeStrList
  loc_004A8BA7: add esp, 0000000Ch
  loc_004A8BAA: lea ecx, var_3C
  loc_004A8BAD: push ecx
  loc_004A8BAE: lea edx, var_38
  loc_004A8BB1: push edx
  loc_004A8BB2: lea eax, var_34
  loc_004A8BB5: push eax
  loc_004A8BB6: lea ecx, var_30
  loc_004A8BB9: push ecx
  loc_004A8BBA: push 00000004h
  loc_004A8BBC: call [00401058h] ; __vbaFreeObjList
  loc_004A8BC2: add esp, 00000014h
  loc_004A8BC5: lea edx, var_7C
  loc_004A8BC8: push edx
  loc_004A8BC9: lea eax, var_6C
  loc_004A8BCC: push eax
  loc_004A8BCD: lea ecx, var_5C
  loc_004A8BD0: push ecx
  loc_004A8BD1: lea edx, var_4C
  loc_004A8BD4: push edx
  loc_004A8BD5: push 00000004h
  loc_004A8BD7: call [0040104Ch] ; __vbaFreeVarList
  loc_004A8BDD: add esp, 00000014h
  loc_004A8BE0: ret
  loc_004A8BE1: lea eax, var_E4
  loc_004A8BE7: push eax
  loc_004A8BE8: lea ecx, var_E0
  loc_004A8BEE: push ecx
  loc_004A8BEF: push 00000002h
  loc_004A8BF1: call [00401058h] ; __vbaFreeObjList
  loc_004A8BF7: add esp, 0000000Ch
  loc_004A8BFA: ret
  loc_004A8BFB: mov eax, var_24
  loc_004A8BFE: mov ecx, var_20
  loc_004A8C01: mov fs:[00000000h], ecx
  loc_004A8C08: pop edi
  loc_004A8C09: pop esi
  loc_004A8C0A: pop ebx
  loc_004A8C0B: mov esp, ebp
  loc_004A8C0D: pop ebp
  loc_004A8C0E: retn 0008h
End Sub

Private Sub Proc_11_10_4A8C20() '4A8C20
  loc_004A8C20: push ebp
  loc_004A8C21: mov ebp, esp
  loc_004A8C23: sub esp, 00000018h
  loc_004A8C26: push 0040C696h ; __vbaExceptHandler
  loc_004A8C2B: mov eax, fs:[00000000h]
  loc_004A8C31: push eax
  loc_004A8C32: mov fs:[00000000h], esp
  loc_004A8C39: mov eax, 00000104h
  loc_004A8C3E: call 0040C690h ; __vbaChkstk
  loc_004A8C43: push ebx
  loc_004A8C44: push esi
  loc_004A8C45: push edi
  loc_004A8C46: mov var_18, esp
  loc_004A8C49: mov var_14, 00406468h ; "~"
  loc_004A8C50: mov var_10, 00000000h
  loc_004A8C57: mov var_C, 00000000h
  loc_004A8C5E: mov var_4, 00000001h
  loc_004A8C65: mov var_4, 00000002h
  loc_004A8C6C: push 00000001h
  loc_004A8C6E: call [004010F8h] ; __vbaOnError
  loc_004A8C74: mov var_4, 00000006h
  loc_004A8C7B: push 00000000h
  loc_004A8C7D: mov eax, [004DC138h]
  loc_004A8C82: mov ecx, [eax+00000064h]
  loc_004A8C85: push ecx
  loc_004A8C86: call [00401200h] ; __vbaObjIs
  loc_004A8C8C: movsx edx, ax
  loc_004A8C8F: test edx, edx
  loc_004A8C91: jz 004A9211h
  loc_004A8C97: mov var_4, 00000008h
  loc_004A8C9E: push 0041C3E0h
  loc_004A8CA3: call [004011ECh] ; __vbaNew
  loc_004A8CA9: push eax
  loc_004A8CAA: lea eax, var_30
  loc_004A8CAD: push eax
  loc_004A8CAE: call [004010FCh] ; __vbaObjSet
  loc_004A8CB4: push eax
  loc_004A8CB5: mov ecx, [004DC138h]
  loc_004A8CBB: add ecx, 00000060h
  loc_004A8CBE: push ecx
  loc_004A8CBF: call [00401108h] ; __vbaObjSetAddref
  loc_004A8CC5: lea ecx, var_30
  loc_004A8CC8: call [004013ACh] ; __vbaFreeObj
  loc_004A8CCE: mov var_4, 0000000Ah
  loc_004A8CD5: mov edx, [004DC138h]
  loc_004A8CDB: mov eax, [edx+00000060h]
  loc_004A8CDE: push eax
  loc_004A8CDF: lea ecx, var_CC
  loc_004A8CE5: push ecx
  loc_004A8CE6: call [00401108h] ; __vbaObjSetAddref
  loc_004A8CEC: mov var_4, 0000000Ch
  loc_004A8CF3: cmp [004DC0A8h], 00000000h
  loc_004A8CFA: jnz 004A8D18h
  loc_004A8CFC: push 004DC0A8h
  loc_004A8D01: push 00419654h
  loc_004A8D06: call [0040129Ch] ; __vbaNew2
  loc_004A8D0C: mov var_EC, 004DC0A8h
  loc_004A8D16: jmp 004A8D22h
  loc_004A8D18: mov var_EC, 004DC0A8h
  loc_004A8D22: mov edx, var_EC
  loc_004A8D28: mov eax, [edx]
  loc_004A8D2A: mov var_7C, eax
  loc_004A8D2D: mov var_84, 00000009h
  loc_004A8D37: mov eax, 00000010h
  loc_004A8D3C: call 0040C690h ; __vbaChkstk
  loc_004A8D41: mov ecx, esp
  loc_004A8D43: mov edx, var_84
  loc_004A8D49: mov [ecx], edx
  loc_004A8D4B: mov eax, var_80
  loc_004A8D4E: mov [ecx+00000004h], eax
  loc_004A8D51: mov edx, var_7C
  loc_004A8D54: mov [ecx+00000008h], edx
  loc_004A8D57: mov eax, var_78
  loc_004A8D5A: mov [ecx+0000000Ch], eax
  loc_004A8D5D: mov ecx, var_CC
  loc_004A8D63: mov edx, [ecx]
  loc_004A8D65: mov eax, var_CC
  loc_004A8D6B: push eax
  loc_004A8D6C: call [edx+00000028h]
  loc_004A8D6F: fnclex
  loc_004A8D71: mov var_BC, eax
  loc_004A8D77: cmp var_BC, 00000000h
  loc_004A8D7E: jge 004A8DA3h
  loc_004A8D80: push 00000028h
  loc_004A8D82: push 0041C3F0h
  loc_004A8D87: mov ecx, var_CC
  loc_004A8D8D: push ecx
  loc_004A8D8E: mov edx, var_BC
  loc_004A8D94: push edx
  loc_004A8D95: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A8D9B: mov var_F0, eax
  loc_004A8DA1: jmp 004A8DADh
  loc_004A8DA3: mov var_F0, 00000000h
  loc_004A8DAD: mov var_4, 0000000Eh
  loc_004A8DB4: push 00000001h
  loc_004A8DB6: mov eax, var_CC
  loc_004A8DBC: mov ecx, [eax]
  loc_004A8DBE: mov edx, var_CC
  loc_004A8DC4: push edx
  loc_004A8DC5: call [ecx+00000050h]
  loc_004A8DC8: fnclex
  loc_004A8DCA: mov var_BC, eax
  loc_004A8DD0: cmp var_BC, 00000000h
  loc_004A8DD7: jge 004A8DFCh
  loc_004A8DD9: push 00000050h
  loc_004A8DDB: push 0041C3F0h
  loc_004A8DE0: mov eax, var_CC
  loc_004A8DE6: push eax
  loc_004A8DE7: mov ecx, var_BC
  loc_004A8DED: push ecx
  loc_004A8DEE: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A8DF4: mov var_F4, eax
  loc_004A8DFA: jmp 004A8E06h
  loc_004A8DFC: mov var_F4, 00000000h
  loc_004A8E06: mov var_4, 00000010h
  loc_004A8E0D: push 0041E83Ch ; "Select Count(Distinct Cd_Jogador) as Qt From Cartelas "
  loc_004A8E12: push 0041E8B0h ; "Where Not Cd_Jogador is Null"
  loc_004A8E17: call [00401084h] ; __vbaStrCat
  loc_004A8E1D: mov edx, eax
  loc_004A8E1F: lea ecx, var_28
  loc_004A8E22: call [00401358h] ; __vbaStrMove
  loc_004A8E28: push eax
  loc_004A8E29: mov edx, var_CC
  loc_004A8E2F: mov eax, [edx]
  loc_004A8E31: mov ecx, var_CC
  loc_004A8E37: push ecx
  loc_004A8E38: call [eax+00000030h]
  loc_004A8E3B: fnclex
  loc_004A8E3D: mov var_BC, eax
  loc_004A8E43: cmp var_BC, 00000000h
  loc_004A8E4A: jge 004A8E6Fh
  loc_004A8E4C: push 00000030h
  loc_004A8E4E: push 0041C3F0h
  loc_004A8E53: mov edx, var_CC
  loc_004A8E59: push edx
  loc_004A8E5A: mov eax, var_BC
  loc_004A8E60: push eax
  loc_004A8E61: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A8E67: mov var_F8, eax
  loc_004A8E6D: jmp 004A8E79h
  loc_004A8E6F: mov var_F8, 00000000h
  loc_004A8E79: lea ecx, var_28
  loc_004A8E7C: call [004013A8h] ; __vbaFreeStr
  loc_004A8E82: mov var_4, 00000012h
  loc_004A8E89: push FFFFFFFFh
  loc_004A8E8B: mov ecx, var_CC
  loc_004A8E91: mov edx, [ecx]
  loc_004A8E93: mov eax, var_CC
  loc_004A8E99: push eax
  loc_004A8E9A: call [edx+00000040h]
  loc_004A8E9D: fnclex
  loc_004A8E9F: mov var_BC, eax
  loc_004A8EA5: cmp var_BC, 00000000h
  loc_004A8EAC: jge 004A8ED1h
  loc_004A8EAE: push 00000040h
  loc_004A8EB0: push 0041C3F0h
  loc_004A8EB5: mov ecx, var_CC
  loc_004A8EBB: push ecx
  loc_004A8EBC: mov edx, var_BC
  loc_004A8EC2: push edx
  loc_004A8EC3: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A8EC9: mov var_FC, eax
  loc_004A8ECF: jmp 004A8EDBh
  loc_004A8ED1: mov var_FC, 00000000h
  loc_004A8EDB: mov var_4, 00000014h
  loc_004A8EE2: push 00000000h
  loc_004A8EE4: lea eax, var_CC
  loc_004A8EEA: push eax
  loc_004A8EEB: call [00401108h] ; __vbaObjSetAddref
  loc_004A8EF1: mov var_4, 00000016h
  loc_004A8EF8: push 0041A6ECh
  loc_004A8EFD: call [004011ECh] ; __vbaNew
  loc_004A8F03: push eax
  loc_004A8F04: lea ecx, var_30
  loc_004A8F07: push ecx
  loc_004A8F08: call [004010FCh] ; __vbaObjSet
  loc_004A8F0E: push eax
  loc_004A8F0F: mov edx, [004DC138h]
  loc_004A8F15: add edx, 00000064h
  loc_004A8F18: push edx
  loc_004A8F19: call [00401108h] ; __vbaObjSetAddref
  loc_004A8F1F: lea ecx, var_30
  loc_004A8F22: call [004013ACh] ; __vbaFreeObj
  loc_004A8F28: mov var_4, 00000018h
  loc_004A8F2F: mov eax, [004DC138h]
  loc_004A8F34: mov ecx, [eax+00000064h]
  loc_004A8F37: push ecx
  loc_004A8F38: lea edx, var_D0
  loc_004A8F3E: push edx
  loc_004A8F3F: call [00401108h] ; __vbaObjSetAddref
  loc_004A8F45: mov var_4, 0000001Ah
  loc_004A8F4C: cmp [004DC0A8h], 00000000h
  loc_004A8F53: jnz 004A8F71h
  loc_004A8F55: push 004DC0A8h
  loc_004A8F5A: push 00419654h
  loc_004A8F5F: call [0040129Ch] ; __vbaNew2
  loc_004A8F65: mov var_100, 004DC0A8h
  loc_004A8F6F: jmp 004A8F7Bh
  loc_004A8F71: mov var_100, 004DC0A8h
  loc_004A8F7B: mov eax, var_100
  loc_004A8F81: mov ecx, [eax]
  loc_004A8F83: mov var_7C, ecx
  loc_004A8F86: mov var_84, 00000009h
  loc_004A8F90: mov eax, 00000010h
  loc_004A8F95: call 0040C690h ; __vbaChkstk
  loc_004A8F9A: mov edx, esp
  loc_004A8F9C: mov eax, var_84
  loc_004A8FA2: mov [edx], eax
  loc_004A8FA4: mov ecx, var_80
  loc_004A8FA7: mov [edx+00000004h], ecx
  loc_004A8FAA: mov eax, var_7C
  loc_004A8FAD: mov [edx+00000008h], eax
  loc_004A8FB0: mov ecx, var_78
  loc_004A8FB3: mov [edx+0000000Ch], ecx
  loc_004A8FB6: mov edx, var_D0
  loc_004A8FBC: mov eax, [edx]
  loc_004A8FBE: mov ecx, var_D0
  loc_004A8FC4: push ecx
  loc_004A8FC5: call [eax+0000002Ch]
  loc_004A8FC8: fnclex
  loc_004A8FCA: mov var_BC, eax
  loc_004A8FD0: cmp var_BC, 00000000h
  loc_004A8FD7: jge 004A8FFCh
  loc_004A8FD9: push 0000002Ch
  loc_004A8FDB: push 00419CCCh
  loc_004A8FE0: mov edx, var_D0
  loc_004A8FE6: push edx
  loc_004A8FE7: mov eax, var_BC
  loc_004A8FED: push eax
  loc_004A8FEE: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A8FF4: mov var_104, eax
  loc_004A8FFA: jmp 004A9006h
  loc_004A8FFC: mov var_104, 00000000h
  loc_004A9006: mov var_4, 0000001Ch
  loc_004A900D: push 00000002h
  loc_004A900F: mov ecx, var_D0
  loc_004A9015: mov edx, [ecx]
  loc_004A9017: mov eax, var_D0
  loc_004A901D: push eax
  loc_004A901E: call [edx+000000F0h]
  loc_004A9024: fnclex
  loc_004A9026: mov var_BC, eax
  loc_004A902C: cmp var_BC, 00000000h
  loc_004A9033: jge 004A905Bh
  loc_004A9035: push 000000F0h
  loc_004A903A: push 00419CCCh
  loc_004A903F: mov ecx, var_D0
  loc_004A9045: push ecx
  loc_004A9046: mov edx, var_BC
  loc_004A904C: push edx
  loc_004A904D: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9053: mov var_108, eax
  loc_004A9059: jmp 004A9065h
  loc_004A905B: mov var_108, 00000000h
  loc_004A9065: mov var_4, 0000001Eh
  loc_004A906C: push 00000000h
  loc_004A906E: mov eax, var_D0
  loc_004A9074: mov ecx, [eax]
  loc_004A9076: mov edx, var_D0
  loc_004A907C: push edx
  loc_004A907D: call [ecx+0000004Ch]
  loc_004A9080: fnclex
  loc_004A9082: mov var_BC, eax
  loc_004A9088: cmp var_BC, 00000000h
  loc_004A908F: jge 004A90B4h
  loc_004A9091: push 0000004Ch
  loc_004A9093: push 00419CCCh
  loc_004A9098: mov eax, var_D0
  loc_004A909E: push eax
  loc_004A909F: mov ecx, var_BC
  loc_004A90A5: push ecx
  loc_004A90A6: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A90AC: mov var_10C, eax
  loc_004A90B2: jmp 004A90BEh
  loc_004A90B4: mov var_10C, 00000000h
  loc_004A90BE: mov var_4, 00000020h
  loc_004A90C5: push 00000001h
  loc_004A90C7: mov edx, var_D0
  loc_004A90CD: mov eax, [edx]
  loc_004A90CF: mov ecx, var_D0
  loc_004A90D5: push ecx
  loc_004A90D6: call [eax+0000005Ch]
  loc_004A90D9: fnclex
  loc_004A90DB: mov var_BC, eax
  loc_004A90E1: cmp var_BC, 00000000h
  loc_004A90E8: jge 004A910Dh
  loc_004A90EA: push 0000005Ch
  loc_004A90EC: push 00419CCCh
  loc_004A90F1: mov edx, var_D0
  loc_004A90F7: push edx
  loc_004A90F8: mov eax, var_BC
  loc_004A90FE: push eax
  loc_004A90FF: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9105: mov var_110, eax
  loc_004A910B: jmp 004A9117h
  loc_004A910D: mov var_110, 00000000h
  loc_004A9117: mov var_4, 00000022h
  loc_004A911E: mov var_8C, 80020004h
  loc_004A9128: mov var_94, 0000000Ah
  loc_004A9132: mov ecx, [004DC138h]
  loc_004A9138: mov edx, [ecx+00000060h]
  loc_004A913B: mov var_7C, edx
  loc_004A913E: mov var_84, 00000009h
  loc_004A9148: push FFFFFFFFh
  loc_004A914A: push FFFFFFFFh
  loc_004A914C: push FFFFFFFFh
  loc_004A914E: mov eax, 00000010h
  loc_004A9153: call 0040C690h ; __vbaChkstk
  loc_004A9158: mov eax, esp
  loc_004A915A: mov ecx, var_94
  loc_004A9160: mov [eax], ecx
  loc_004A9162: mov edx, var_90
  loc_004A9168: mov [eax+00000004h], edx
  loc_004A916B: mov ecx, var_8C
  loc_004A9171: mov [eax+00000008h], ecx
  loc_004A9174: mov edx, var_88
  loc_004A917A: mov [eax+0000000Ch], edx
  loc_004A917D: mov eax, 00000010h
  loc_004A9182: call 0040C690h ; __vbaChkstk
  loc_004A9187: mov eax, esp
  loc_004A9189: mov ecx, var_84
  loc_004A918F: mov [eax], ecx
  loc_004A9191: mov edx, var_80
  loc_004A9194: mov [eax+00000004h], edx
  loc_004A9197: mov ecx, var_7C
  loc_004A919A: mov [eax+00000008h], ecx
  loc_004A919D: mov edx, var_78
  loc_004A91A0: mov [eax+0000000Ch], edx
  loc_004A91A3: mov eax, var_D0
  loc_004A91A9: mov ecx, [eax]
  loc_004A91AB: mov edx, var_D0
  loc_004A91B1: push edx
  loc_004A91B2: call [ecx+000000A0h]
  loc_004A91B8: fnclex
  loc_004A91BA: mov var_BC, eax
  loc_004A91C0: cmp var_BC, 00000000h
  loc_004A91C7: jge 004A91EFh
  loc_004A91C9: push 000000A0h
  loc_004A91CE: push 00419CCCh
  loc_004A91D3: mov eax, var_D0
  loc_004A91D9: push eax
  loc_004A91DA: mov ecx, var_BC
  loc_004A91E0: push ecx
  loc_004A91E1: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A91E7: mov var_114, eax
  loc_004A91ED: jmp 004A91F9h
  loc_004A91EF: mov var_114, 00000000h
  loc_004A91F9: mov var_4, 00000024h
  loc_004A9200: push 00000000h
  loc_004A9202: lea edx, var_D0
  loc_004A9208: push edx
  loc_004A9209: call [00401108h] ; __vbaObjSetAddref
  loc_004A920F: jmp 004A9277h
  loc_004A9211: mov var_4, 00000028h
  loc_004A9218: push FFFFFFFFh
  loc_004A921A: mov eax, [004DC138h]
  loc_004A921F: mov ecx, [eax+00000064h]
  loc_004A9222: mov edx, [004DC138h]
  loc_004A9228: mov eax, [edx+00000064h]
  loc_004A922B: mov edx, [eax]
  loc_004A922D: push ecx
  loc_004A922E: call [edx+000000A4h]
  loc_004A9234: fnclex
  loc_004A9236: mov var_BC, eax
  loc_004A923C: cmp var_BC, 00000000h
  loc_004A9243: jge 004A926Dh
  loc_004A9245: push 000000A4h
  loc_004A924A: push 00419CCCh
  loc_004A924F: mov eax, [004DC138h]
  loc_004A9254: mov ecx, [eax+00000064h]
  loc_004A9257: push ecx
  loc_004A9258: mov edx, var_BC
  loc_004A925E: push edx
  loc_004A925F: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9265: mov var_118, eax
  loc_004A926B: jmp 004A9277h
  loc_004A926D: mov var_118, 00000000h
  loc_004A9277: mov var_4, 0000002Ch
  loc_004A927E: mov eax, [004DC138h]
  loc_004A9283: mov ecx, [eax+00000064h]
  loc_004A9286: push ecx
  loc_004A9287: lea edx, var_24
  loc_004A928A: push edx
  loc_004A928B: call [00401108h] ; __vbaObjSetAddref
  loc_004A9291: jmp 004A9493h
  loc_004A9296: mov var_4, 0000002Fh
  loc_004A929D: mov edx, 0041E7C8h ; "rsQtJogadorRodada"
  loc_004A92A2: lea ecx, var_2C
  loc_004A92A5: call [004012B8h] ; __vbaStrCopy
  loc_004A92AB: mov edx, 00418534h ; "qryBINGO"
  loc_004A92B0: lea ecx, var_28
  loc_004A92B3: call [004012B8h] ; __vbaStrCopy
  loc_004A92B9: lea eax, var_2C
  loc_004A92BC: push eax
  loc_004A92BD: lea ecx, var_28
  loc_004A92C0: push ecx
  loc_004A92C1: call 004D89D0h
  loc_004A92C6: mov var_D4, eax
  loc_004A92CC: lea edx, var_2C
  loc_004A92CF: push edx
  loc_004A92D0: lea eax, var_28
  loc_004A92D3: push eax
  loc_004A92D4: push 00000002h
  loc_004A92D6: call [004012C8h] ; __vbaFreeStrList
  loc_004A92DC: add esp, 0000000Ch
  loc_004A92DF: mov ecx, var_D4
  loc_004A92E5: mov var_11C, ecx
  loc_004A92EB: cmp var_11C, 00000003h
  loc_004A92F2: jz 004A9318h
  loc_004A92F4: cmp var_11C, 00000004h
  loc_004A92FB: jz 004A9473h
  loc_004A9301: cmp var_11C, 00000005h
  loc_004A9308: jz 004A9484h
  loc_004A930E: jmp 004A9493h
  loc_004A9313: jmp 004A9493h
  loc_004A9318: mov var_4, 00000031h
  loc_004A931F: call [004012DCh] ; rtcErrObj
  loc_004A9325: push eax
  loc_004A9326: lea edx, var_34
  loc_004A9329: push edx
  loc_004A932A: call [004010FCh] ; __vbaObjSet
  loc_004A9330: mov var_C4, eax
  loc_004A9336: mov var_6C, 80020004h
  loc_004A933D: mov var_74, 0000000Ah
  loc_004A9344: mov var_5C, 80020004h
  loc_004A934B: mov var_64, 0000000Ah
  loc_004A9352: mov var_4C, 80020004h
  loc_004A9359: mov var_54, 0000000Ah
  loc_004A9360: mov var_3C, 80020004h
  loc_004A9367: mov var_44, 0000000Ah
  loc_004A936E: call [004012DCh] ; rtcErrObj
  loc_004A9374: push eax
  loc_004A9375: lea eax, var_30
  loc_004A9378: push eax
  loc_004A9379: call [004010FCh] ; __vbaObjSet
  loc_004A937F: mov var_BC, eax
  loc_004A9385: lea ecx, var_B8
  loc_004A938B: push ecx
  loc_004A938C: mov edx, var_BC
  loc_004A9392: mov eax, [edx]
  loc_004A9394: mov ecx, var_BC
  loc_004A939A: push ecx
  loc_004A939B: call [eax+0000001Ch]
  loc_004A939E: fnclex
  loc_004A93A0: mov var_C0, eax
  loc_004A93A6: cmp var_C0, 00000000h
  loc_004A93AD: jge 004A93D2h
  loc_004A93AF: push 0000001Ch
  loc_004A93B1: push 004188D4h
  loc_004A93B6: mov edx, var_BC
  loc_004A93BC: push edx
  loc_004A93BD: mov eax, var_C0
  loc_004A93C3: push eax
  loc_004A93C4: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A93CA: mov var_120, eax
  loc_004A93D0: jmp 004A93DCh
  loc_004A93D2: mov var_120, 00000000h
  loc_004A93DC: lea ecx, var_74
  loc_004A93DF: push ecx
  loc_004A93E0: lea edx, var_64
  loc_004A93E3: push edx
  loc_004A93E4: lea eax, var_54
  loc_004A93E7: push eax
  loc_004A93E8: lea ecx, var_44
  loc_004A93EB: push ecx
  loc_004A93EC: mov edx, var_B8
  loc_004A93F2: push edx
  loc_004A93F3: mov eax, var_C4
  loc_004A93F9: mov ecx, [eax]
  loc_004A93FB: mov edx, var_C4
  loc_004A9401: push edx
  loc_004A9402: call [ecx+00000044h]
  loc_004A9405: fnclex
  loc_004A9407: mov var_C8, eax
  loc_004A940D: cmp var_C8, 00000000h
  loc_004A9414: jge 004A9439h
  loc_004A9416: push 00000044h
  loc_004A9418: push 004188D4h
  loc_004A941D: mov eax, var_C4
  loc_004A9423: push eax
  loc_004A9424: mov ecx, var_C8
  loc_004A942A: push ecx
  loc_004A942B: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9431: mov var_124, eax
  loc_004A9437: jmp 004A9443h
  loc_004A9439: mov var_124, 00000000h
  loc_004A9443: lea edx, var_34
  loc_004A9446: push edx
  loc_004A9447: lea eax, var_30
  loc_004A944A: push eax
  loc_004A944B: push 00000002h
  loc_004A944D: call [00401058h] ; __vbaFreeObjList
  loc_004A9453: add esp, 0000000Ch
  loc_004A9456: lea ecx, var_74
  loc_004A9459: push ecx
  loc_004A945A: lea edx, var_64
  loc_004A945D: push edx
  loc_004A945E: lea eax, var_54
  loc_004A9461: push eax
  loc_004A9462: lea ecx, var_44
  loc_004A9465: push ecx
  loc_004A9466: push 00000004h
  loc_004A9468: call [0040104Ch] ; __vbaFreeVarList
  loc_004A946E: add esp, 00000014h
  loc_004A9471: jmp 004A9493h
  loc_004A9473: mov var_4, 00000033h
  loc_004A947A: push FFFFFFFEh
  loc_004A947C: call [0040107Ch] ; __vbaResume
  loc_004A9482: jmp 004A9493h
  loc_004A9484: mov var_4, 00000035h
  loc_004A948B: push FFFFFFFFh
  loc_004A948D: call [0040107Ch] ; __vbaResume
  loc_004A9493: call [004010E0h] ; __vbaExitProc
  loc_004A9499: push 004A950Fh
  loc_004A949E: jmp 004A94F5h
  loc_004A94A0: mov edx, var_10
  loc_004A94A3: and edx, 00000004h
  loc_004A94A6: test edx, edx
  loc_004A94A8: jz 004A94B3h
  loc_004A94AA: lea ecx, var_24
  loc_004A94AD: call [004013ACh] ; __vbaFreeObj
  loc_004A94B3: lea eax, var_2C
  loc_004A94B6: push eax
  loc_004A94B7: lea ecx, var_28
  loc_004A94BA: push ecx
  loc_004A94BB: push 00000002h
  loc_004A94BD: call [004012C8h] ; __vbaFreeStrList
  loc_004A94C3: add esp, 0000000Ch
  loc_004A94C6: lea edx, var_34
  loc_004A94C9: push edx
  loc_004A94CA: lea eax, var_30
  loc_004A94CD: push eax
  loc_004A94CE: push 00000002h
  loc_004A94D0: call [00401058h] ; __vbaFreeObjList
  loc_004A94D6: add esp, 0000000Ch
  loc_004A94D9: lea ecx, var_74
  loc_004A94DC: push ecx
  loc_004A94DD: lea edx, var_64
  loc_004A94E0: push edx
  loc_004A94E1: lea eax, var_54
  loc_004A94E4: push eax
  loc_004A94E5: lea ecx, var_44
  loc_004A94E8: push ecx
  loc_004A94E9: push 00000004h
  loc_004A94EB: call [0040104Ch] ; __vbaFreeVarList
  loc_004A94F1: add esp, 00000014h
  loc_004A94F4: ret
  loc_004A94F5: lea edx, var_D0
  loc_004A94FB: push edx
  loc_004A94FC: lea eax, var_CC
  loc_004A9502: push eax
  loc_004A9503: push 00000002h
  loc_004A9505: call [00401058h] ; __vbaFreeObjList
  loc_004A950B: add esp, 0000000Ch
  loc_004A950E: ret
  loc_004A950F: mov eax, var_24
  loc_004A9512: mov ecx, var_20
  loc_004A9515: mov fs:[00000000h], ecx
  loc_004A951C: pop edi
  loc_004A951D: pop esi
  loc_004A951E: pop ebx
  loc_004A951F: mov esp, ebp
  loc_004A9521: pop ebp
  loc_004A9522: ret
  loc_004A9523: int 03h
  loc_004A9524: int 03h
  loc_004A9525: int 03h
  loc_004A9526: int 03h
  loc_004A9527: int 03h
  loc_004A9528: int 03h
  loc_004A9529: int 03h
  loc_004A952A: int 03h
  loc_004A952B: int 03h
  loc_004A952C: int 03h
  loc_004A952D: int 03h
  loc_004A952E: int 03h
  loc_004A952F: int 03h
  loc_004A9530: push ebp
  loc_004A9531: mov ebp, esp
  loc_004A9533: sub esp, 00000018h
  loc_004A9536: push 0040C696h ; __vbaExceptHandler
  loc_004A953B: mov eax, fs:[00000000h]
  loc_004A9541: push eax
  loc_004A9542: mov fs:[00000000h], esp
  loc_004A9549: mov eax, 00000148h
  loc_004A954E: call 0040C690h ; __vbaChkstk
  loc_004A9553: push ebx
  loc_004A9554: push esi
  loc_004A9555: push edi
  loc_004A9556: mov var_18, esp
  loc_004A9559: mov var_14, 004065F8h
  loc_004A9560: mov var_10, 00000000h
  loc_004A9567: mov var_C, 00000000h
  loc_004A956E: mov var_4, 00000001h
  loc_004A9575: mov var_4, 00000002h
  loc_004A957C: push 00000001h
  loc_004A957E: call [004010F8h] ; __vbaOnError
  loc_004A9584: mov var_4, 00000005h
  loc_004A958B: push 00000000h
  loc_004A958D: mov eax, [004DC138h]
  loc_004A9592: mov ecx, [eax+00000068h]
  loc_004A9595: push ecx
  loc_004A9596: call [00401200h] ; __vbaObjIs
  loc_004A959C: movsx edx, ax
  loc_004A959F: test edx, edx
  loc_004A95A1: jz 004A9D1Ch
  loc_004A95A7: mov var_4, 00000007h
  loc_004A95AE: push 0041C3E0h
  loc_004A95B3: call [004011ECh] ; __vbaNew
  loc_004A95B9: push eax
  loc_004A95BA: lea eax, var_2C
  loc_004A95BD: push eax
  loc_004A95BE: call [004010FCh] ; __vbaObjSet
  loc_004A95C4: push eax
  loc_004A95C5: mov ecx, [004DC138h]
  loc_004A95CB: add ecx, 00000068h
  loc_004A95CE: push ecx
  loc_004A95CF: call [00401108h] ; __vbaObjSetAddref
  loc_004A95D5: lea ecx, var_2C
  loc_004A95D8: call [004013ACh] ; __vbaFreeObj
  loc_004A95DE: mov var_4, 00000009h
  loc_004A95E5: mov edx, [004DC138h]
  loc_004A95EB: mov eax, [edx+00000068h]
  loc_004A95EE: push eax
  loc_004A95EF: lea ecx, var_D0
  loc_004A95F5: push ecx
  loc_004A95F6: call [00401108h] ; __vbaObjSetAddref
  loc_004A95FC: mov var_4, 0000000Bh
  loc_004A9603: cmp [004DC0A8h], 00000000h
  loc_004A960A: jnz 004A9628h
  loc_004A960C: push 004DC0A8h
  loc_004A9611: push 00419654h
  loc_004A9616: call [0040129Ch] ; __vbaNew2
  loc_004A961C: mov var_FC, 004DC0A8h
  loc_004A9626: jmp 004A9632h
  loc_004A9628: mov var_FC, 004DC0A8h
  loc_004A9632: mov edx, var_FC
  loc_004A9638: mov eax, [edx]
  loc_004A963A: mov var_7C, eax
  loc_004A963D: mov var_84, 00000009h
  loc_004A9647: mov eax, 00000010h
  loc_004A964C: call 0040C690h ; __vbaChkstk
  loc_004A9651: mov ecx, esp
  loc_004A9653: mov edx, var_84
  loc_004A9659: mov [ecx], edx
  loc_004A965B: mov eax, var_80
  loc_004A965E: mov [ecx+00000004h], eax
  loc_004A9661: mov edx, var_7C
  loc_004A9664: mov [ecx+00000008h], edx
  loc_004A9667: mov eax, var_78
  loc_004A966A: mov [ecx+0000000Ch], eax
  loc_004A966D: mov ecx, var_D0
  loc_004A9673: mov edx, [ecx]
  loc_004A9675: mov eax, var_D0
  loc_004A967B: push eax
  loc_004A967C: call [edx+00000028h]
  loc_004A967F: fnclex
  loc_004A9681: mov var_BC, eax
  loc_004A9687: cmp var_BC, 00000000h
  loc_004A968E: jge 004A96B3h
  loc_004A9690: push 00000028h
  loc_004A9692: push 0041C3F0h
  loc_004A9697: mov ecx, var_D0
  loc_004A969D: push ecx
  loc_004A969E: mov edx, var_BC
  loc_004A96A4: push edx
  loc_004A96A5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A96AB: mov var_100, eax
  loc_004A96B1: jmp 004A96BDh
  loc_004A96B3: mov var_100, 00000000h
  loc_004A96BD: mov var_4, 0000000Dh
  loc_004A96C4: push 00000001h
  loc_004A96C6: mov eax, var_D0
  loc_004A96CC: mov ecx, [eax]
  loc_004A96CE: mov edx, var_D0
  loc_004A96D4: push edx
  loc_004A96D5: call [ecx+00000050h]
  loc_004A96D8: fnclex
  loc_004A96DA: mov var_BC, eax
  loc_004A96E0: cmp var_BC, 00000000h
  loc_004A96E7: jge 004A970Ch
  loc_004A96E9: push 00000050h
  loc_004A96EB: push 0041C3F0h
  loc_004A96F0: mov eax, var_D0
  loc_004A96F6: push eax
  loc_004A96F7: mov ecx, var_BC
  loc_004A96FD: push ecx
  loc_004A96FE: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9704: mov var_104, eax
  loc_004A970A: jmp 004A9716h
  loc_004A970C: mov var_104, 00000000h
  loc_004A9716: mov var_4, 0000000Fh
  loc_004A971D: push 0041E91Ch
  loc_004A9722: mov edx, var_D0
  loc_004A9728: mov eax, [edx]
  loc_004A972A: mov ecx, var_D0
  loc_004A9730: push ecx
  loc_004A9731: call [eax+00000030h]
  loc_004A9734: fnclex
  loc_004A9736: mov var_BC, eax
  loc_004A973C: cmp var_BC, 00000000h
  loc_004A9743: jge 004A9768h
  loc_004A9745: push 00000030h
  loc_004A9747: push 0041C3F0h
  loc_004A974C: mov edx, var_D0
  loc_004A9752: push edx
  loc_004A9753: mov eax, var_BC
  loc_004A9759: push eax
  loc_004A975A: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9760: mov var_108, eax
  loc_004A9766: jmp 004A9772h
  loc_004A9768: mov var_108, 00000000h
  loc_004A9772: mov var_4, 00000011h
  loc_004A9779: lea ecx, var_30
  loc_004A977C: push ecx
  loc_004A977D: mov edx, var_D0
  loc_004A9783: mov eax, [edx]
  loc_004A9785: mov ecx, var_D0
  loc_004A978B: push ecx
  loc_004A978C: call [eax+0000004Ch]
  loc_004A978F: fnclex
  loc_004A9791: mov var_C0, eax
  loc_004A9797: cmp var_C0, 00000000h
  loc_004A979E: jge 004A97C3h
  loc_004A97A0: push 0000004Ch
  loc_004A97A2: push 0041C3F0h
  loc_004A97A7: mov edx, var_D0
  loc_004A97AD: push edx
  loc_004A97AE: mov eax, var_C0
  loc_004A97B4: push eax
  loc_004A97B5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A97BB: mov var_10C, eax
  loc_004A97C1: jmp 004A97CDh
  loc_004A97C3: mov var_10C, 00000000h
  loc_004A97CD: mov ecx, var_30
  loc_004A97D0: mov var_C4, ecx
  loc_004A97D6: mov edx, arg_8
  loc_004A97D9: mov ax, [edx]
  loc_004A97DC: mov var_7C, ax
  loc_004A97E0: mov var_84, 00000002h
  loc_004A97EA: lea ecx, var_2C
  loc_004A97ED: push ecx
  loc_004A97EE: mov eax, 00000010h
  loc_004A97F3: call 0040C690h ; __vbaChkstk
  loc_004A97F8: mov edx, esp
  loc_004A97FA: mov eax, var_84
  loc_004A9800: mov [edx], eax
  loc_004A9802: mov ecx, var_80
  loc_004A9805: mov [edx+00000004h], ecx
  loc_004A9808: mov eax, var_7C
  loc_004A980B: mov [edx+00000008h], eax
  loc_004A980E: mov ecx, var_78
  loc_004A9811: mov [edx+0000000Ch], ecx
  loc_004A9814: push 00000000h
  loc_004A9816: push 00000001h
  loc_004A9818: push 00000010h
  loc_004A981A: push 0041DA18h ; "StatusRodada"
  loc_004A981F: mov edx, var_D0
  loc_004A9825: mov eax, [edx]
  loc_004A9827: mov ecx, var_D0
  loc_004A982D: push ecx
  loc_004A982E: call [eax+00000048h]
  loc_004A9831: fnclex
  loc_004A9833: mov var_BC, eax
  loc_004A9839: cmp var_BC, 00000000h
  loc_004A9840: jge 004A9865h
  loc_004A9842: push 00000048h
  loc_004A9844: push 0041C3F0h
  loc_004A9849: mov edx, var_D0
  loc_004A984F: push edx
  loc_004A9850: mov eax, var_BC
  loc_004A9856: push eax
  loc_004A9857: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A985D: mov var_110, eax
  loc_004A9863: jmp 004A986Fh
  loc_004A9865: mov var_110, 00000000h
  loc_004A986F: mov ecx, var_2C
  loc_004A9872: mov var_F0, ecx
  loc_004A9878: mov var_2C, 00000000h
  loc_004A987F: mov edx, var_F0
  loc_004A9885: push edx
  loc_004A9886: lea eax, var_34
  loc_004A9889: push eax
  loc_004A988A: call [004010FCh] ; __vbaObjSet
  loc_004A9890: push eax
  loc_004A9891: mov ecx, var_C4
  loc_004A9897: mov edx, [ecx]
  loc_004A9899: mov eax, var_C4
  loc_004A989F: push eax
  loc_004A98A0: call [edx+00000028h]
  loc_004A98A3: fnclex
  loc_004A98A5: mov var_C8, eax
  loc_004A98AB: cmp var_C8, 00000000h
  loc_004A98B2: jge 004A98D7h
  loc_004A98B4: push 00000028h
  loc_004A98B6: push 0041C510h
  loc_004A98BB: mov ecx, var_C4
  loc_004A98C1: push ecx
  loc_004A98C2: mov edx, var_C8
  loc_004A98C8: push edx
  loc_004A98C9: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A98CF: mov var_114, eax
  loc_004A98D5: jmp 004A98E1h
  loc_004A98D7: mov var_114, 00000000h
  loc_004A98E1: lea eax, var_30
  loc_004A98E4: push eax
  loc_004A98E5: lea ecx, var_34
  loc_004A98E8: push ecx
  loc_004A98E9: push 00000002h
  loc_004A98EB: call [00401058h] ; __vbaFreeObjList
  loc_004A98F1: add esp, 0000000Ch
  loc_004A98F4: mov var_4, 00000013h
  loc_004A98FB: lea edx, var_30
  loc_004A98FE: push edx
  loc_004A98FF: mov eax, var_D0
  loc_004A9905: mov ecx, [eax]
  loc_004A9907: mov edx, var_D0
  loc_004A990D: push edx
  loc_004A990E: call [ecx+0000004Ch]
  loc_004A9911: fnclex
  loc_004A9913: mov var_C0, eax
  loc_004A9919: cmp var_C0, 00000000h
  loc_004A9920: jge 004A9945h
  loc_004A9922: push 0000004Ch
  loc_004A9924: push 0041C3F0h
  loc_004A9929: mov eax, var_D0
  loc_004A992F: push eax
  loc_004A9930: mov ecx, var_C0
  loc_004A9936: push ecx
  loc_004A9937: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A993D: mov var_118, eax
  loc_004A9943: jmp 004A994Fh
  loc_004A9945: mov var_118, 00000000h
  loc_004A994F: mov edx, var_30
  loc_004A9952: mov var_C4, edx
  loc_004A9958: mov eax, arg_C
  loc_004A995B: mov cx, [eax]
  loc_004A995E: mov var_7C, cx
  loc_004A9962: mov var_84, 0000000Bh
  loc_004A996C: lea edx, var_2C
  loc_004A996F: push edx
  loc_004A9970: mov eax, 00000010h
  loc_004A9975: call 0040C690h ; __vbaChkstk
  loc_004A997A: mov eax, esp
  loc_004A997C: mov ecx, var_84
  loc_004A9982: mov [eax], ecx
  loc_004A9984: mov edx, var_80
  loc_004A9987: mov [eax+00000004h], edx
  loc_004A998A: mov ecx, var_7C
  loc_004A998D: mov [eax+00000008h], ecx
  loc_004A9990: mov edx, var_78
  loc_004A9993: mov [eax+0000000Ch], edx
  loc_004A9996: push 00000000h
  loc_004A9998: push 00000001h
  loc_004A999A: push 00000003h
  loc_004A999C: push 0041E9BCh ; "Fl_Interrompida"
  loc_004A99A1: mov eax, var_D0
  loc_004A99A7: mov ecx, [eax]
  loc_004A99A9: mov edx, var_D0
  loc_004A99AF: push edx
  loc_004A99B0: call [ecx+00000048h]
  loc_004A99B3: fnclex
  loc_004A99B5: mov var_BC, eax
  loc_004A99BB: cmp var_BC, 00000000h
  loc_004A99C2: jge 004A99E7h
  loc_004A99C4: push 00000048h
  loc_004A99C6: push 0041C3F0h
  loc_004A99CB: mov eax, var_D0
  loc_004A99D1: push eax
  loc_004A99D2: mov ecx, var_BC
  loc_004A99D8: push ecx
  loc_004A99D9: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A99DF: mov var_11C, eax
  loc_004A99E5: jmp 004A99F1h
  loc_004A99E7: mov var_11C, 00000000h
  loc_004A99F1: mov edx, var_2C
  loc_004A99F4: mov var_F4, edx
  loc_004A99FA: mov var_2C, 00000000h
  loc_004A9A01: mov eax, var_F4
  loc_004A9A07: push eax
  loc_004A9A08: lea ecx, var_34
  loc_004A9A0B: push ecx
  loc_004A9A0C: call [004010FCh] ; __vbaObjSet
  loc_004A9A12: push eax
  loc_004A9A13: mov edx, var_C4
  loc_004A9A19: mov eax, [edx]
  loc_004A9A1B: mov ecx, var_C4
  loc_004A9A21: push ecx
  loc_004A9A22: call [eax+00000028h]
  loc_004A9A25: fnclex
  loc_004A9A27: mov var_C8, eax
  loc_004A9A2D: cmp var_C8, 00000000h
  loc_004A9A34: jge 004A9A59h
  loc_004A9A36: push 00000028h
  loc_004A9A38: push 0041C510h
  loc_004A9A3D: mov edx, var_C4
  loc_004A9A43: push edx
  loc_004A9A44: mov eax, var_C8
  loc_004A9A4A: push eax
  loc_004A9A4B: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9A51: mov var_120, eax
  loc_004A9A57: jmp 004A9A63h
  loc_004A9A59: mov var_120, 00000000h
  loc_004A9A63: lea ecx, var_30
  loc_004A9A66: push ecx
  loc_004A9A67: lea edx, var_34
  loc_004A9A6A: push edx
  loc_004A9A6B: push 00000002h
  loc_004A9A6D: call [00401058h] ; __vbaFreeObjList
  loc_004A9A73: add esp, 0000000Ch
  loc_004A9A76: lea ecx, var_84
  loc_004A9A7C: call [00401034h] ; __vbaFreeVar
  loc_004A9A82: mov var_4, 00000015h
  loc_004A9A89: lea eax, var_30
  loc_004A9A8C: push eax
  loc_004A9A8D: mov ecx, var_D0
  loc_004A9A93: mov edx, [ecx]
  loc_004A9A95: mov eax, var_D0
  loc_004A9A9B: push eax
  loc_004A9A9C: call [edx+0000004Ch]
  loc_004A9A9F: fnclex
  loc_004A9AA1: mov var_C0, eax
  loc_004A9AA7: cmp var_C0, 00000000h
  loc_004A9AAE: jge 004A9AD3h
  loc_004A9AB0: push 0000004Ch
  loc_004A9AB2: push 0041C3F0h
  loc_004A9AB7: mov ecx, var_D0
  loc_004A9ABD: push ecx
  loc_004A9ABE: mov edx, var_C0
  loc_004A9AC4: push edx
  loc_004A9AC5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9ACB: mov var_124, eax
  loc_004A9AD1: jmp 004A9ADDh
  loc_004A9AD3: mov var_124, 00000000h
  loc_004A9ADD: mov eax, var_30
  loc_004A9AE0: mov var_C4, eax
  loc_004A9AE6: mov ecx, arg_10
  loc_004A9AE9: mov edx, [ecx]
  loc_004A9AEB: mov var_7C, edx
  loc_004A9AEE: mov var_84, 00000003h
  loc_004A9AF8: lea eax, var_2C
  loc_004A9AFB: push eax
  loc_004A9AFC: mov eax, 00000010h
  loc_004A9B01: call 0040C690h ; __vbaChkstk
  loc_004A9B06: mov ecx, esp
  loc_004A9B08: mov edx, var_84
  loc_004A9B0E: mov [ecx], edx
  loc_004A9B10: mov eax, var_80
  loc_004A9B13: mov [ecx+00000004h], eax
  loc_004A9B16: mov edx, var_7C
  loc_004A9B19: mov [ecx+00000008h], edx
  loc_004A9B1C: mov eax, var_78
  loc_004A9B1F: mov [ecx+0000000Ch], eax
  loc_004A9B22: push 00000004h
  loc_004A9B24: push 00000001h
  loc_004A9B26: push 00000003h
  loc_004A9B28: push 0041D8B8h ; "ID_Rodada"
  loc_004A9B2D: mov ecx, var_D0
  loc_004A9B33: mov edx, [ecx]
  loc_004A9B35: mov eax, var_D0
  loc_004A9B3B: push eax
  loc_004A9B3C: call [edx+00000048h]
  loc_004A9B3F: fnclex
  loc_004A9B41: mov var_BC, eax
  loc_004A9B47: cmp var_BC, 00000000h
  loc_004A9B4E: jge 004A9B73h
  loc_004A9B50: push 00000048h
  loc_004A9B52: push 0041C3F0h
  loc_004A9B57: mov ecx, var_D0
  loc_004A9B5D: push ecx
  loc_004A9B5E: mov edx, var_BC
  loc_004A9B64: push edx
  loc_004A9B65: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9B6B: mov var_128, eax
  loc_004A9B71: jmp 004A9B7Dh
  loc_004A9B73: mov var_128, 00000000h
  loc_004A9B7D: mov eax, var_2C
  loc_004A9B80: mov var_F8, eax
  loc_004A9B86: mov var_2C, 00000000h
  loc_004A9B8D: mov ecx, var_F8
  loc_004A9B93: push ecx
  loc_004A9B94: lea edx, var_34
  loc_004A9B97: push edx
  loc_004A9B98: call [004010FCh] ; __vbaObjSet
  loc_004A9B9E: push eax
  loc_004A9B9F: mov eax, var_C4
  loc_004A9BA5: mov ecx, [eax]
  loc_004A9BA7: mov edx, var_C4
  loc_004A9BAD: push edx
  loc_004A9BAE: call [ecx+00000028h]
  loc_004A9BB1: fnclex
  loc_004A9BB3: mov var_C8, eax
  loc_004A9BB9: cmp var_C8, 00000000h
  loc_004A9BC0: jge 004A9BE5h
  loc_004A9BC2: push 00000028h
  loc_004A9BC4: push 0041C510h
  loc_004A9BC9: mov eax, var_C4
  loc_004A9BCF: push eax
  loc_004A9BD0: mov ecx, var_C8
  loc_004A9BD6: push ecx
  loc_004A9BD7: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9BDD: mov var_12C, eax
  loc_004A9BE3: jmp 004A9BEFh
  loc_004A9BE5: mov var_12C, 00000000h
  loc_004A9BEF: lea edx, var_30
  loc_004A9BF2: push edx
  loc_004A9BF3: lea eax, var_34
  loc_004A9BF6: push eax
  loc_004A9BF7: push 00000002h
  loc_004A9BF9: call [00401058h] ; __vbaFreeObjList
  loc_004A9BFF: add esp, 0000000Ch
  loc_004A9C02: mov var_4, 00000017h
  loc_004A9C09: push FFFFFFFFh
  loc_004A9C0B: mov ecx, var_D0
  loc_004A9C11: mov edx, [ecx]
  loc_004A9C13: mov eax, var_D0
  loc_004A9C19: push eax
  loc_004A9C1A: call [edx+00000040h]
  loc_004A9C1D: fnclex
  loc_004A9C1F: mov var_BC, eax
  loc_004A9C25: cmp var_BC, 00000000h
  loc_004A9C2C: jge 004A9C51h
  loc_004A9C2E: push 00000040h
  loc_004A9C30: push 0041C3F0h
  loc_004A9C35: mov ecx, var_D0
  loc_004A9C3B: push ecx
  loc_004A9C3C: mov edx, var_BC
  loc_004A9C42: push edx
  loc_004A9C43: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9C49: mov var_130, eax
  loc_004A9C4F: jmp 004A9C5Bh
  loc_004A9C51: mov var_130, 00000000h
  loc_004A9C5B: mov var_4, 00000019h
  loc_004A9C62: mov var_4C, 80020004h
  loc_004A9C69: mov var_54, 0000000Ah
  loc_004A9C70: mov var_3C, 80020004h
  loc_004A9C77: mov var_44, 0000000Ah
  loc_004A9C7E: lea ecx, var_44
  loc_004A9C81: call [00401310h] ; __vbaFreeVarg
  loc_004A9C87: lea eax, var_2C
  loc_004A9C8A: push eax
  loc_004A9C8B: push FFFFFFFFh
  loc_004A9C8D: lea ecx, var_54
  loc_004A9C90: push ecx
  loc_004A9C91: lea edx, var_44
  loc_004A9C94: push edx
  loc_004A9C95: mov eax, var_D0
  loc_004A9C9B: mov ecx, [eax]
  loc_004A9C9D: mov edx, var_D0
  loc_004A9CA3: push edx
  loc_004A9CA4: call [ecx+00000044h]
  loc_004A9CA7: fnclex
  loc_004A9CA9: mov var_BC, eax
  loc_004A9CAF: cmp var_BC, 00000000h
  loc_004A9CB6: jge 004A9CDBh
  loc_004A9CB8: push 00000044h
  loc_004A9CBA: push 0041C3F0h
  loc_004A9CBF: mov eax, var_D0
  loc_004A9CC5: push eax
  loc_004A9CC6: mov ecx, var_BC
  loc_004A9CCC: push ecx
  loc_004A9CCD: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9CD3: mov var_134, eax
  loc_004A9CD9: jmp 004A9CE5h
  loc_004A9CDB: mov var_134, 00000000h
  loc_004A9CE5: lea ecx, var_2C
  loc_004A9CE8: call [004013ACh] ; __vbaFreeObj
  loc_004A9CEE: lea edx, var_54
  loc_004A9CF1: push edx
  loc_004A9CF2: lea eax, var_44
  loc_004A9CF5: push eax
  loc_004A9CF6: push 00000002h
  loc_004A9CF8: call [0040104Ch] ; __vbaFreeVarList
  loc_004A9CFE: add esp, 0000000Ch
  loc_004A9D01: mov var_4, 0000001Bh
  loc_004A9D08: push 00000000h
  loc_004A9D0A: lea ecx, var_D0
  loc_004A9D10: push ecx
  loc_004A9D11: call [00401108h] ; __vbaObjSetAddref
  loc_004A9D17: jmp 004AA2E3h
  loc_004A9D1C: mov var_4, 0000001Fh
  loc_004A9D23: mov edx, [004DC138h]
  loc_004A9D29: mov eax, [edx+00000068h]
  loc_004A9D2C: push eax
  loc_004A9D2D: lea ecx, var_D4
  loc_004A9D33: push ecx
  loc_004A9D34: call [00401108h] ; __vbaObjSetAddref
  loc_004A9D3A: mov var_4, 00000021h
  loc_004A9D41: lea edx, var_2C
  loc_004A9D44: push edx
  loc_004A9D45: mov eax, var_D4
  loc_004A9D4B: mov ecx, [eax]
  loc_004A9D4D: mov edx, var_D4
  loc_004A9D53: push edx
  loc_004A9D54: call [ecx+0000004Ch]
  loc_004A9D57: fnclex
  loc_004A9D59: mov var_BC, eax
  loc_004A9D5F: cmp var_BC, 00000000h
  loc_004A9D66: jge 004A9D8Bh
  loc_004A9D68: push 0000004Ch
  loc_004A9D6A: push 0041C3F0h
  loc_004A9D6F: mov eax, var_D4
  loc_004A9D75: push eax
  loc_004A9D76: mov ecx, var_BC
  loc_004A9D7C: push ecx
  loc_004A9D7D: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9D83: mov var_138, eax
  loc_004A9D89: jmp 004A9D95h
  loc_004A9D8B: mov var_138, 00000000h
  loc_004A9D95: mov edx, var_2C
  loc_004A9D98: mov var_C0, edx
  loc_004A9D9E: mov var_7C, 0041DA18h ; "StatusRodada"
  loc_004A9DA5: mov var_84, 00000008h
  loc_004A9DAF: lea eax, var_30
  loc_004A9DB2: push eax
  loc_004A9DB3: mov eax, 00000010h
  loc_004A9DB8: call 0040C690h ; __vbaChkstk
  loc_004A9DBD: mov ecx, esp
  loc_004A9DBF: mov edx, var_84
  loc_004A9DC5: mov [ecx], edx
  loc_004A9DC7: mov eax, var_80
  loc_004A9DCA: mov [ecx+00000004h], eax
  loc_004A9DCD: mov edx, var_7C
  loc_004A9DD0: mov [ecx+00000008h], edx
  loc_004A9DD3: mov eax, var_78
  loc_004A9DD6: mov [ecx+0000000Ch], eax
  loc_004A9DD9: mov ecx, var_C0
  loc_004A9DDF: mov edx, [ecx]
  loc_004A9DE1: mov eax, var_C0
  loc_004A9DE7: push eax
  loc_004A9DE8: call [edx+00000030h]
  loc_004A9DEB: fnclex
  loc_004A9DED: mov var_C4, eax
  loc_004A9DF3: cmp var_C4, 00000000h
  loc_004A9DFA: jge 004A9E1Fh
  loc_004A9DFC: push 00000030h
  loc_004A9DFE: push 0041C520h
  loc_004A9E03: mov ecx, var_C0
  loc_004A9E09: push ecx
  loc_004A9E0A: mov edx, var_C4
  loc_004A9E10: push edx
  loc_004A9E11: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9E17: mov var_13C, eax
  loc_004A9E1D: jmp 004A9E29h
  loc_004A9E1F: mov var_13C, 00000000h
  loc_004A9E29: mov eax, var_30
  loc_004A9E2C: mov var_C8, eax
  loc_004A9E32: mov ecx, arg_8
  loc_004A9E35: mov dx, [ecx]
  loc_004A9E38: mov var_8C, dx
  loc_004A9E3F: mov var_94, 00000002h
  loc_004A9E49: mov eax, 00000010h
  loc_004A9E4E: call 0040C690h ; __vbaChkstk
  loc_004A9E53: mov eax, esp
  loc_004A9E55: mov ecx, var_94
  loc_004A9E5B: mov [eax], ecx
  loc_004A9E5D: mov edx, var_90
  loc_004A9E63: mov [eax+00000004h], edx
  loc_004A9E66: mov ecx, var_8C
  loc_004A9E6C: mov [eax+00000008h], ecx
  loc_004A9E6F: mov edx, var_88
  loc_004A9E75: mov [eax+0000000Ch], edx
  loc_004A9E78: mov eax, var_C8
  loc_004A9E7E: mov ecx, [eax]
  loc_004A9E80: mov edx, var_C8
  loc_004A9E86: push edx
  loc_004A9E87: call [ecx+0000002Ch]
  loc_004A9E8A: fnclex
  loc_004A9E8C: mov var_CC, eax
  loc_004A9E92: cmp var_CC, 00000000h
  loc_004A9E99: jge 004A9EBEh
  loc_004A9E9B: push 0000002Ch
  loc_004A9E9D: push 0041C530h
  loc_004A9EA2: mov eax, var_C8
  loc_004A9EA8: push eax
  loc_004A9EA9: mov ecx, var_CC
  loc_004A9EAF: push ecx
  loc_004A9EB0: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9EB6: mov var_140, eax
  loc_004A9EBC: jmp 004A9EC8h
  loc_004A9EBE: mov var_140, 00000000h
  loc_004A9EC8: lea edx, var_30
  loc_004A9ECB: push edx
  loc_004A9ECC: lea eax, var_2C
  loc_004A9ECF: push eax
  loc_004A9ED0: push 00000002h
  loc_004A9ED2: call [00401058h] ; __vbaFreeObjList
  loc_004A9ED8: add esp, 0000000Ch
  loc_004A9EDB: mov var_4, 00000023h
  loc_004A9EE2: lea ecx, var_2C
  loc_004A9EE5: push ecx
  loc_004A9EE6: mov edx, var_D4
  loc_004A9EEC: mov eax, [edx]
  loc_004A9EEE: mov ecx, var_D4
  loc_004A9EF4: push ecx
  loc_004A9EF5: call [eax+0000004Ch]
  loc_004A9EF8: fnclex
  loc_004A9EFA: mov var_BC, eax
  loc_004A9F00: cmp var_BC, 00000000h
  loc_004A9F07: jge 004A9F2Ch
  loc_004A9F09: push 0000004Ch
  loc_004A9F0B: push 0041C3F0h
  loc_004A9F10: mov edx, var_D4
  loc_004A9F16: push edx
  loc_004A9F17: mov eax, var_BC
  loc_004A9F1D: push eax
  loc_004A9F1E: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9F24: mov var_144, eax
  loc_004A9F2A: jmp 004A9F36h
  loc_004A9F2C: mov var_144, 00000000h
  loc_004A9F36: mov ecx, var_2C
  loc_004A9F39: mov var_C0, ecx
  loc_004A9F3F: mov var_7C, 0041E9BCh ; "Fl_Interrompida"
  loc_004A9F46: mov var_84, 00000008h
  loc_004A9F50: lea edx, var_30
  loc_004A9F53: push edx
  loc_004A9F54: mov eax, 00000010h
  loc_004A9F59: call 0040C690h ; __vbaChkstk
  loc_004A9F5E: mov eax, esp
  loc_004A9F60: mov ecx, var_84
  loc_004A9F66: mov [eax], ecx
  loc_004A9F68: mov edx, var_80
  loc_004A9F6B: mov [eax+00000004h], edx
  loc_004A9F6E: mov ecx, var_7C
  loc_004A9F71: mov [eax+00000008h], ecx
  loc_004A9F74: mov edx, var_78
  loc_004A9F77: mov [eax+0000000Ch], edx
  loc_004A9F7A: mov eax, var_C0
  loc_004A9F80: mov ecx, [eax]
  loc_004A9F82: mov edx, var_C0
  loc_004A9F88: push edx
  loc_004A9F89: call [ecx+00000030h]
  loc_004A9F8C: fnclex
  loc_004A9F8E: mov var_C4, eax
  loc_004A9F94: cmp var_C4, 00000000h
  loc_004A9F9B: jge 004A9FC0h
  loc_004A9F9D: push 00000030h
  loc_004A9F9F: push 0041C520h
  loc_004A9FA4: mov eax, var_C0
  loc_004A9FAA: push eax
  loc_004A9FAB: mov ecx, var_C4
  loc_004A9FB1: push ecx
  loc_004A9FB2: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9FB8: mov var_148, eax
  loc_004A9FBE: jmp 004A9FCAh
  loc_004A9FC0: mov var_148, 00000000h
  loc_004A9FCA: mov edx, var_30
  loc_004A9FCD: mov var_C8, edx
  loc_004A9FD3: mov eax, arg_C
  loc_004A9FD6: mov cx, [eax]
  loc_004A9FD9: mov var_8C, cx
  loc_004A9FE0: mov var_94, 0000000Bh
  loc_004A9FEA: mov eax, 00000010h
  loc_004A9FEF: call 0040C690h ; __vbaChkstk
  loc_004A9FF4: mov edx, esp
  loc_004A9FF6: mov eax, var_94
  loc_004A9FFC: mov [edx], eax
  loc_004A9FFE: mov ecx, var_90
  loc_004AA004: mov [edx+00000004h], ecx
  loc_004AA007: mov eax, var_8C
  loc_004AA00D: mov [edx+00000008h], eax
  loc_004AA010: mov ecx, var_88
  loc_004AA016: mov [edx+0000000Ch], ecx
  loc_004AA019: mov edx, var_C8
  loc_004AA01F: mov eax, [edx]
  loc_004AA021: mov ecx, var_C8
  loc_004AA027: push ecx
  loc_004AA028: call [eax+0000002Ch]
  loc_004AA02B: fnclex
  loc_004AA02D: mov var_CC, eax
  loc_004AA033: cmp var_CC, 00000000h
  loc_004AA03A: jge 004AA05Fh
  loc_004AA03C: push 0000002Ch
  loc_004AA03E: push 0041C530h
  loc_004AA043: mov edx, var_C8
  loc_004AA049: push edx
  loc_004AA04A: mov eax, var_CC
  loc_004AA050: push eax
  loc_004AA051: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AA057: mov var_14C, eax
  loc_004AA05D: jmp 004AA069h
  loc_004AA05F: mov var_14C, 00000000h
  loc_004AA069: lea ecx, var_30
  loc_004AA06C: push ecx
  loc_004AA06D: lea edx, var_2C
  loc_004AA070: push edx
  loc_004AA071: push 00000002h
  loc_004AA073: call [00401058h] ; __vbaFreeObjList
  loc_004AA079: add esp, 0000000Ch
  loc_004AA07C: lea ecx, var_94
  loc_004AA082: call [00401034h] ; __vbaFreeVar
  loc_004AA088: mov var_4, 00000025h
  loc_004AA08F: lea eax, var_2C
  loc_004AA092: push eax
  loc_004AA093: mov ecx, var_D4
  loc_004AA099: mov edx, [ecx]
  loc_004AA09B: mov eax, var_D4
  loc_004AA0A1: push eax
  loc_004AA0A2: call [edx+0000004Ch]
  loc_004AA0A5: fnclex
  loc_004AA0A7: mov var_BC, eax
  loc_004AA0AD: cmp var_BC, 00000000h
  loc_004AA0B4: jge 004AA0D9h
  loc_004AA0B6: push 0000004Ch
  loc_004AA0B8: push 0041C3F0h
  loc_004AA0BD: mov ecx, var_D4
  loc_004AA0C3: push ecx
  loc_004AA0C4: mov edx, var_BC
  loc_004AA0CA: push edx
  loc_004AA0CB: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AA0D1: mov var_150, eax
  loc_004AA0D7: jmp 004AA0E3h
  loc_004AA0D9: mov var_150, 00000000h
  loc_004AA0E3: mov eax, var_2C
  loc_004AA0E6: mov var_C0, eax
  loc_004AA0EC: mov var_7C, 0041D8B8h ; "ID_Rodada"
  loc_004AA0F3: mov var_84, 00000008h
  loc_004AA0FD: lea ecx, var_30
  loc_004AA100: push ecx
  loc_004AA101: mov eax, 00000010h
  loc_004AA106: call 0040C690h ; __vbaChkstk
  loc_004AA10B: mov edx, esp
  loc_004AA10D: mov eax, var_84
  loc_004AA113: mov [edx], eax
  loc_004AA115: mov ecx, var_80
  loc_004AA118: mov [edx+00000004h], ecx
  loc_004AA11B: mov eax, var_7C
  loc_004AA11E: mov [edx+00000008h], eax
  loc_004AA121: mov ecx, var_78
  loc_004AA124: mov [edx+0000000Ch], ecx
  loc_004AA127: mov edx, var_C0
  loc_004AA12D: mov eax, [edx]
  loc_004AA12F: mov ecx, var_C0
  loc_004AA135: push ecx
  loc_004AA136: call [eax+00000030h]
  loc_004AA139: fnclex
  loc_004AA13B: mov var_C4, eax
  loc_004AA141: cmp var_C4, 00000000h
  loc_004AA148: jge 004AA16Dh
  loc_004AA14A: push 00000030h
  loc_004AA14C: push 0041C520h
  loc_004AA151: mov edx, var_C0
  loc_004AA157: push edx
  loc_004AA158: mov eax, var_C4
  loc_004AA15E: push eax
  loc_004AA15F: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AA165: mov var_154, eax
  loc_004AA16B: jmp 004AA177h
  loc_004AA16D: mov var_154, 00000000h
  loc_004AA177: mov ecx, var_30
  loc_004AA17A: mov var_C8, ecx
  loc_004AA180: mov edx, arg_10
  loc_004AA183: mov eax, [edx]
  loc_004AA185: mov var_8C, eax
  loc_004AA18B: mov var_94, 00000003h
  loc_004AA195: mov eax, 00000010h
  loc_004AA19A: call 0040C690h ; __vbaChkstk
  loc_004AA19F: mov ecx, esp
  loc_004AA1A1: mov edx, var_94
  loc_004AA1A7: mov [ecx], edx
  loc_004AA1A9: mov eax, var_90
  loc_004AA1AF: mov [ecx+00000004h], eax
  loc_004AA1B2: mov edx, var_8C
  loc_004AA1B8: mov [ecx+00000008h], edx
  loc_004AA1BB: mov eax, var_88
  loc_004AA1C1: mov [ecx+0000000Ch], eax
  loc_004AA1C4: mov ecx, var_C8
  loc_004AA1CA: mov edx, [ecx]
  loc_004AA1CC: mov eax, var_C8
  loc_004AA1D2: push eax
  loc_004AA1D3: call [edx+0000002Ch]
  loc_004AA1D6: fnclex
  loc_004AA1D8: mov var_CC, eax
  loc_004AA1DE: cmp var_CC, 00000000h
  loc_004AA1E5: jge 004AA20Ah
  loc_004AA1E7: push 0000002Ch
  loc_004AA1E9: push 0041C530h
  loc_004AA1EE: mov ecx, var_C8
  loc_004AA1F4: push ecx
  loc_004AA1F5: mov edx, var_CC
  loc_004AA1FB: push edx
  loc_004AA1FC: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AA202: mov var_158, eax
  loc_004AA208: jmp 004AA214h
  loc_004AA20A: mov var_158, 00000000h
  loc_004AA214: lea eax, var_30
  loc_004AA217: push eax
  loc_004AA218: lea ecx, var_2C
  loc_004AA21B: push ecx
  loc_004AA21C: push 00000002h
  loc_004AA21E: call [00401058h] ; __vbaFreeObjList
  loc_004AA224: add esp, 0000000Ch
  loc_004AA227: mov var_4, 00000027h
  loc_004AA22E: mov var_4C, 80020004h
  loc_004AA235: mov var_54, 0000000Ah
  loc_004AA23C: mov var_3C, 80020004h
  loc_004AA243: mov var_44, 0000000Ah
  loc_004AA24A: lea ecx, var_44
  loc_004AA24D: call [00401310h] ; __vbaFreeVarg
  loc_004AA253: lea edx, var_2C
  loc_004AA256: push edx
  loc_004AA257: push FFFFFFFFh
  loc_004AA259: lea eax, var_54
  loc_004AA25C: push eax
  loc_004AA25D: lea ecx, var_44
  loc_004AA260: push ecx
  loc_004AA261: mov edx, var_D4
  loc_004AA267: mov eax, [edx]
  loc_004AA269: mov ecx, var_D4
  loc_004AA26F: push ecx
  loc_004AA270: call [eax+00000044h]
  loc_004AA273: fnclex
  loc_004AA275: mov var_BC, eax
  loc_004AA27B: cmp var_BC, 00000000h
  loc_004AA282: jge 004AA2A7h
  loc_004AA284: push 00000044h
  loc_004AA286: push 0041C3F0h
  loc_004AA28B: mov edx, var_D4
  loc_004AA291: push edx
  loc_004AA292: mov eax, var_BC
  loc_004AA298: push eax
  loc_004AA299: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AA29F: mov var_15C, eax
  loc_004AA2A5: jmp 004AA2B1h
  loc_004AA2A7: mov var_15C, 00000000h
  loc_004AA2B1: lea ecx, var_2C
  loc_004AA2B4: call [004013ACh] ; __vbaFreeObj
  loc_004AA2BA: lea ecx, var_54
  loc_004AA2BD: push ecx
  loc_004AA2BE: lea edx, var_44
  loc_004AA2C1: push edx
  loc_004AA2C2: push 00000002h
  loc_004AA2C4: call [0040104Ch] ; __vbaFreeVarList
  loc_004AA2CA: add esp, 0000000Ch
  loc_004AA2CD: mov var_4, 00000029h
  loc_004AA2D4: push 00000000h
  loc_004AA2D6: lea eax, var_D4
  loc_004AA2DC: push eax
  loc_004AA2DD: call [00401108h] ; __vbaObjSetAddref
  loc_004AA2E3: jmp 004AA4E5h
  loc_004AA2E8: mov var_4, 0000002Eh
  loc_004AA2EF: mov edx, 0041E8F0h ; "sp_AtuStatusRodada"
  loc_004AA2F4: lea ecx, var_28
  loc_004AA2F7: call [004012B8h] ; __vbaStrCopy
  loc_004AA2FD: mov edx, 00418534h ; "qryBINGO"
  loc_004AA302: lea ecx, var_24
  loc_004AA305: call [004012B8h] ; __vbaStrCopy
  loc_004AA30B: lea ecx, var_28
  loc_004AA30E: push ecx
  loc_004AA30F: lea edx, var_24
  loc_004AA312: push edx
  loc_004AA313: call 004D89D0h
  loc_004AA318: mov var_D8, eax
  loc_004AA31E: lea eax, var_28
  loc_004AA321: push eax
  loc_004AA322: lea ecx, var_24
  loc_004AA325: push ecx
  loc_004AA326: push 00000002h
  loc_004AA328: call [004012C8h] ; __vbaFreeStrList
  loc_004AA32E: add esp, 0000000Ch
  loc_004AA331: mov edx, var_D8
  loc_004AA337: mov var_160, edx
  loc_004AA33D: cmp var_160, 00000003h
  loc_004AA344: jz 004AA36Ah
  loc_004AA346: cmp var_160, 00000004h
  loc_004AA34D: jz 004AA4C5h
  loc_004AA353: cmp var_160, 00000005h
  loc_004AA35A: jz 004AA4D6h
  loc_004AA360: jmp 004AA4E5h
  loc_004AA365: jmp 004AA4E5h
  loc_004AA36A: mov var_4, 00000030h
  loc_004AA371: call [004012DCh] ; rtcErrObj
  loc_004AA377: push eax
  loc_004AA378: lea eax, var_30
  loc_004AA37B: push eax
  loc_004AA37C: call [004010FCh] ; __vbaObjSet
  loc_004AA382: mov var_C4, eax
  loc_004AA388: mov var_6C, 80020004h
  loc_004AA38F: mov var_74, 0000000Ah
  loc_004AA396: mov var_5C, 80020004h
  loc_004AA39D: mov var_64, 0000000Ah
  loc_004AA3A4: mov var_4C, 80020004h
  loc_004AA3AB: mov var_54, 0000000Ah
  loc_004AA3B2: mov var_3C, 80020004h
  loc_004AA3B9: mov var_44, 0000000Ah
  loc_004AA3C0: call [004012DCh] ; rtcErrObj
  loc_004AA3C6: push eax
  loc_004AA3C7: lea ecx, var_2C
  loc_004AA3CA: push ecx
  loc_004AA3CB: call [004010FCh] ; __vbaObjSet
  loc_004AA3D1: mov var_BC, eax
  loc_004AA3D7: lea edx, var_B8
  loc_004AA3DD: push edx
  loc_004AA3DE: mov eax, var_BC
  loc_004AA3E4: mov ecx, [eax]
  loc_004AA3E6: mov edx, var_BC
  loc_004AA3EC: push edx
  loc_004AA3ED: call [ecx+0000001Ch]
  loc_004AA3F0: fnclex
  loc_004AA3F2: mov var_C0, eax
  loc_004AA3F8: cmp var_C0, 00000000h
  loc_004AA3FF: jge 004AA424h
  loc_004AA401: push 0000001Ch
  loc_004AA403: push 004188D4h
  loc_004AA408: mov eax, var_BC
  loc_004AA40E: push eax
  loc_004AA40F: mov ecx, var_C0
  loc_004AA415: push ecx
  loc_004AA416: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AA41C: mov var_164, eax
  loc_004AA422: jmp 004AA42Eh
  loc_004AA424: mov var_164, 00000000h
  loc_004AA42E: lea edx, var_74
  loc_004AA431: push edx
  loc_004AA432: lea eax, var_64
  loc_004AA435: push eax
  loc_004AA436: lea ecx, var_54
  loc_004AA439: push ecx
  loc_004AA43A: lea edx, var_44
  loc_004AA43D: push edx
  loc_004AA43E: mov eax, var_B8
  loc_004AA444: push eax
  loc_004AA445: mov ecx, var_C4
  loc_004AA44B: mov edx, [ecx]
  loc_004AA44D: mov eax, var_C4
  loc_004AA453: push eax
  loc_004AA454: call [edx+00000044h]
  loc_004AA457: fnclex
  loc_004AA459: mov var_C8, eax
  loc_004AA45F: cmp var_C8, 00000000h
  loc_004AA466: jge 004AA48Bh
  loc_004AA468: push 00000044h
  loc_004AA46A: push 004188D4h
  loc_004AA46F: mov ecx, var_C4
  loc_004AA475: push ecx
  loc_004AA476: mov edx, var_C8
  loc_004AA47C: push edx
  loc_004AA47D: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AA483: mov var_168, eax
  loc_004AA489: jmp 004AA495h
  loc_004AA48B: mov var_168, 00000000h
  loc_004AA495: lea eax, var_30
  loc_004AA498: push eax
  loc_004AA499: lea ecx, var_2C
  loc_004AA49C: push ecx
  loc_004AA49D: push 00000002h
  loc_004AA49F: call [00401058h] ; __vbaFreeObjList
  loc_004AA4A5: add esp, 0000000Ch
  loc_004AA4A8: lea edx, var_74
  loc_004AA4AB: push edx
  loc_004AA4AC: lea eax, var_64
  loc_004AA4AF: push eax
  loc_004AA4B0: lea ecx, var_54
  loc_004AA4B3: push ecx
  loc_004AA4B4: lea edx, var_44
  loc_004AA4B7: push edx
  loc_004AA4B8: push 00000004h
  loc_004AA4BA: call [0040104Ch] ; __vbaFreeVarList
  loc_004AA4C0: add esp, 00000014h
  loc_004AA4C3: jmp 004AA4E5h
  loc_004AA4C5: mov var_4, 00000032h
  loc_004AA4CC: push FFFFFFFEh
  loc_004AA4CE: call [0040107Ch] ; __vbaResume
  loc_004AA4D4: jmp 004AA4E5h
  loc_004AA4D6: mov var_4, 00000034h
  loc_004AA4DD: push FFFFFFFFh
  loc_004AA4DF: call [0040107Ch] ; __vbaResume
  loc_004AA4E5: call [004010E0h] ; __vbaExitProc
  loc_004AA4EB: push 004AA552h
  loc_004AA4F0: jmp 004AA538h
  loc_004AA4F2: lea eax, var_28
  loc_004AA4F5: push eax
  loc_004AA4F6: lea ecx, var_24
  loc_004AA4F9: push ecx
  loc_004AA4FA: push 00000002h
  loc_004AA4FC: call [004012C8h] ; __vbaFreeStrList
  loc_004AA502: add esp, 0000000Ch
  loc_004AA505: lea edx, var_34
  loc_004AA508: push edx
  loc_004AA509: lea eax, var_30
  loc_004AA50C: push eax
  loc_004AA50D: lea ecx, var_2C
  loc_004AA510: push ecx
  loc_004AA511: push 00000003h
  loc_004AA513: call [00401058h] ; __vbaFreeObjList
  loc_004AA519: add esp, 00000010h
  loc_004AA51C: lea edx, var_74
  loc_004AA51F: push edx
  loc_004AA520: lea eax, var_64
  loc_004AA523: push eax
  loc_004AA524: lea ecx, var_54
  loc_004AA527: push ecx
  loc_004AA528: lea edx, var_44
  loc_004AA52B: push edx
  loc_004AA52C: push 00000004h
  loc_004AA52E: call [0040104Ch] ; __vbaFreeVarList
  loc_004AA534: add esp, 00000014h
  loc_004AA537: ret
  loc_004AA538: lea eax, var_D4
  loc_004AA53E: push eax
  loc_004AA53F: lea ecx, var_D0
  loc_004AA545: push ecx
  loc_004AA546: push 00000002h
  loc_004AA548: call [00401058h] ; __vbaFreeObjList
  loc_004AA54E: add esp, 0000000Ch
  loc_004AA551: ret
  loc_004AA552: mov ecx, var_20
  loc_004AA555: mov fs:[00000000h], ecx
  loc_004AA55C: pop edi
  loc_004AA55D: pop esi
  loc_004AA55E: pop ebx
  loc_004AA55F: mov esp, ebp
  loc_004AA561: pop ebp
  loc_004AA562: retn 000Ch
End Sub

Private Sub Proc_11_11_4A9530() '4A9530
  loc_004A9530: push ebp
  loc_004A9531: mov ebp, esp
  loc_004A9533: sub esp, 00000018h
  loc_004A9536: push 0040C696h ; __vbaExceptHandler
  loc_004A953B: mov eax, fs:[00000000h]
  loc_004A9541: push eax
  loc_004A9542: mov fs:[00000000h], esp
  loc_004A9549: mov eax, 00000148h
  loc_004A954E: call 0040C690h ; __vbaChkstk
  loc_004A9553: push ebx
  loc_004A9554: push esi
  loc_004A9555: push edi
  loc_004A9556: mov var_18, esp
  loc_004A9559: mov var_14, 004065F8h
  loc_004A9560: mov var_10, 00000000h
  loc_004A9567: mov var_C, 00000000h
  loc_004A956E: mov var_4, 00000001h
  loc_004A9575: mov var_4, 00000002h
  loc_004A957C: push 00000001h
  loc_004A957E: call [004010F8h] ; __vbaOnError
  loc_004A9584: mov var_4, 00000005h
  loc_004A958B: push 00000000h
  loc_004A958D: mov eax, [004DC138h]
  loc_004A9592: mov ecx, [eax+00000068h]
  loc_004A9595: push ecx
  loc_004A9596: call [00401200h] ; __vbaObjIs
  loc_004A959C: movsx edx, ax
  loc_004A959F: test edx, edx
  loc_004A95A1: jz 004A9D1Ch
  loc_004A95A7: mov var_4, 00000007h
  loc_004A95AE: push 0041C3E0h
  loc_004A95B3: call [004011ECh] ; __vbaNew
  loc_004A95B9: push eax
  loc_004A95BA: lea eax, var_2C
  loc_004A95BD: push eax
  loc_004A95BE: call [004010FCh] ; __vbaObjSet
  loc_004A95C4: push eax
  loc_004A95C5: mov ecx, [004DC138h]
  loc_004A95CB: add ecx, 00000068h
  loc_004A95CE: push ecx
  loc_004A95CF: call [00401108h] ; __vbaObjSetAddref
  loc_004A95D5: lea ecx, var_2C
  loc_004A95D8: call [004013ACh] ; __vbaFreeObj
  loc_004A95DE: mov var_4, 00000009h
  loc_004A95E5: mov edx, [004DC138h]
  loc_004A95EB: mov eax, [edx+00000068h]
  loc_004A95EE: push eax
  loc_004A95EF: lea ecx, var_D0
  loc_004A95F5: push ecx
  loc_004A95F6: call [00401108h] ; __vbaObjSetAddref
  loc_004A95FC: mov var_4, 0000000Bh
  loc_004A9603: cmp [004DC0A8h], 00000000h
  loc_004A960A: jnz 004A9628h
  loc_004A960C: push 004DC0A8h
  loc_004A9611: push 00419654h
  loc_004A9616: call [0040129Ch] ; __vbaNew2
  loc_004A961C: mov var_FC, 004DC0A8h
  loc_004A9626: jmp 004A9632h
  loc_004A9628: mov var_FC, 004DC0A8h
  loc_004A9632: mov edx, var_FC
  loc_004A9638: mov eax, [edx]
  loc_004A963A: mov var_7C, eax
  loc_004A963D: mov var_84, 00000009h
  loc_004A9647: mov eax, 00000010h
  loc_004A964C: call 0040C690h ; __vbaChkstk
  loc_004A9651: mov ecx, esp
  loc_004A9653: mov edx, var_84
  loc_004A9659: mov [ecx], edx
  loc_004A965B: mov eax, var_80
  loc_004A965E: mov [ecx+00000004h], eax
  loc_004A9661: mov edx, var_7C
  loc_004A9664: mov [ecx+00000008h], edx
  loc_004A9667: mov eax, var_78
  loc_004A966A: mov [ecx+0000000Ch], eax
  loc_004A966D: mov ecx, var_D0
  loc_004A9673: mov edx, [ecx]
  loc_004A9675: mov eax, var_D0
  loc_004A967B: push eax
  loc_004A967C: call [edx+00000028h]
  loc_004A967F: fnclex
  loc_004A9681: mov var_BC, eax
  loc_004A9687: cmp var_BC, 00000000h
  loc_004A968E: jge 004A96B3h
  loc_004A9690: push 00000028h
  loc_004A9692: push 0041C3F0h
  loc_004A9697: mov ecx, var_D0
  loc_004A969D: push ecx
  loc_004A969E: mov edx, var_BC
  loc_004A96A4: push edx
  loc_004A96A5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A96AB: mov var_100, eax
  loc_004A96B1: jmp 004A96BDh
  loc_004A96B3: mov var_100, 00000000h
  loc_004A96BD: mov var_4, 0000000Dh
  loc_004A96C4: push 00000001h
  loc_004A96C6: mov eax, var_D0
  loc_004A96CC: mov ecx, [eax]
  loc_004A96CE: mov edx, var_D0
  loc_004A96D4: push edx
  loc_004A96D5: call [ecx+00000050h]
  loc_004A96D8: fnclex
  loc_004A96DA: mov var_BC, eax
  loc_004A96E0: cmp var_BC, 00000000h
  loc_004A96E7: jge 004A970Ch
  loc_004A96E9: push 00000050h
  loc_004A96EB: push 0041C3F0h
  loc_004A96F0: mov eax, var_D0
  loc_004A96F6: push eax
  loc_004A96F7: mov ecx, var_BC
  loc_004A96FD: push ecx
  loc_004A96FE: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9704: mov var_104, eax
  loc_004A970A: jmp 004A9716h
  loc_004A970C: mov var_104, 00000000h
  loc_004A9716: mov var_4, 0000000Fh
  loc_004A971D: push 0041E91Ch
  loc_004A9722: mov edx, var_D0
  loc_004A9728: mov eax, [edx]
  loc_004A972A: mov ecx, var_D0
  loc_004A9730: push ecx
  loc_004A9731: call [eax+00000030h]
  loc_004A9734: fnclex
  loc_004A9736: mov var_BC, eax
  loc_004A973C: cmp var_BC, 00000000h
  loc_004A9743: jge 004A9768h
  loc_004A9745: push 00000030h
  loc_004A9747: push 0041C3F0h
  loc_004A974C: mov edx, var_D0
  loc_004A9752: push edx
  loc_004A9753: mov eax, var_BC
  loc_004A9759: push eax
  loc_004A975A: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9760: mov var_108, eax
  loc_004A9766: jmp 004A9772h
  loc_004A9768: mov var_108, 00000000h
  loc_004A9772: mov var_4, 00000011h
  loc_004A9779: lea ecx, var_30
  loc_004A977C: push ecx
  loc_004A977D: mov edx, var_D0
  loc_004A9783: mov eax, [edx]
  loc_004A9785: mov ecx, var_D0
  loc_004A978B: push ecx
  loc_004A978C: call [eax+0000004Ch]
  loc_004A978F: fnclex
  loc_004A9791: mov var_C0, eax
  loc_004A9797: cmp var_C0, 00000000h
  loc_004A979E: jge 004A97C3h
  loc_004A97A0: push 0000004Ch
  loc_004A97A2: push 0041C3F0h
  loc_004A97A7: mov edx, var_D0
  loc_004A97AD: push edx
  loc_004A97AE: mov eax, var_C0
  loc_004A97B4: push eax
  loc_004A97B5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A97BB: mov var_10C, eax
  loc_004A97C1: jmp 004A97CDh
  loc_004A97C3: mov var_10C, 00000000h
  loc_004A97CD: mov ecx, var_30
  loc_004A97D0: mov var_C4, ecx
  loc_004A97D6: mov edx, arg_8
  loc_004A97D9: mov ax, [edx]
  loc_004A97DC: mov var_7C, ax
  loc_004A97E0: mov var_84, 00000002h
  loc_004A97EA: lea ecx, var_2C
  loc_004A97ED: push ecx
  loc_004A97EE: mov eax, 00000010h
  loc_004A97F3: call 0040C690h ; __vbaChkstk
  loc_004A97F8: mov edx, esp
  loc_004A97FA: mov eax, var_84
  loc_004A9800: mov [edx], eax
  loc_004A9802: mov ecx, var_80
  loc_004A9805: mov [edx+00000004h], ecx
  loc_004A9808: mov eax, var_7C
  loc_004A980B: mov [edx+00000008h], eax
  loc_004A980E: mov ecx, var_78
  loc_004A9811: mov [edx+0000000Ch], ecx
  loc_004A9814: push 00000000h
  loc_004A9816: push 00000001h
  loc_004A9818: push 00000010h
  loc_004A981A: push 0041DA18h ; "StatusRodada"
  loc_004A981F: mov edx, var_D0
  loc_004A9825: mov eax, [edx]
  loc_004A9827: mov ecx, var_D0
  loc_004A982D: push ecx
  loc_004A982E: call [eax+00000048h]
  loc_004A9831: fnclex
  loc_004A9833: mov var_BC, eax
  loc_004A9839: cmp var_BC, 00000000h
  loc_004A9840: jge 004A9865h
  loc_004A9842: push 00000048h
  loc_004A9844: push 0041C3F0h
  loc_004A9849: mov edx, var_D0
  loc_004A984F: push edx
  loc_004A9850: mov eax, var_BC
  loc_004A9856: push eax
  loc_004A9857: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A985D: mov var_110, eax
  loc_004A9863: jmp 004A986Fh
  loc_004A9865: mov var_110, 00000000h
  loc_004A986F: mov ecx, var_2C
  loc_004A9872: mov var_F0, ecx
  loc_004A9878: mov var_2C, 00000000h
  loc_004A987F: mov edx, var_F0
  loc_004A9885: push edx
  loc_004A9886: lea eax, var_34
  loc_004A9889: push eax
  loc_004A988A: call [004010FCh] ; __vbaObjSet
  loc_004A9890: push eax
  loc_004A9891: mov ecx, var_C4
  loc_004A9897: mov edx, [ecx]
  loc_004A9899: mov eax, var_C4
  loc_004A989F: push eax
  loc_004A98A0: call [edx+00000028h]
  loc_004A98A3: fnclex
  loc_004A98A5: mov var_C8, eax
  loc_004A98AB: cmp var_C8, 00000000h
  loc_004A98B2: jge 004A98D7h
  loc_004A98B4: push 00000028h
  loc_004A98B6: push 0041C510h
  loc_004A98BB: mov ecx, var_C4
  loc_004A98C1: push ecx
  loc_004A98C2: mov edx, var_C8
  loc_004A98C8: push edx
  loc_004A98C9: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A98CF: mov var_114, eax
  loc_004A98D5: jmp 004A98E1h
  loc_004A98D7: mov var_114, 00000000h
  loc_004A98E1: lea eax, var_30
  loc_004A98E4: push eax
  loc_004A98E5: lea ecx, var_34
  loc_004A98E8: push ecx
  loc_004A98E9: push 00000002h
  loc_004A98EB: call [00401058h] ; __vbaFreeObjList
  loc_004A98F1: add esp, 0000000Ch
  loc_004A98F4: mov var_4, 00000013h
  loc_004A98FB: lea edx, var_30
  loc_004A98FE: push edx
  loc_004A98FF: mov eax, var_D0
  loc_004A9905: mov ecx, [eax]
  loc_004A9907: mov edx, var_D0
  loc_004A990D: push edx
  loc_004A990E: call [ecx+0000004Ch]
  loc_004A9911: fnclex
  loc_004A9913: mov var_C0, eax
  loc_004A9919: cmp var_C0, 00000000h
  loc_004A9920: jge 004A9945h
  loc_004A9922: push 0000004Ch
  loc_004A9924: push 0041C3F0h
  loc_004A9929: mov eax, var_D0
  loc_004A992F: push eax
  loc_004A9930: mov ecx, var_C0
  loc_004A9936: push ecx
  loc_004A9937: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A993D: mov var_118, eax
  loc_004A9943: jmp 004A994Fh
  loc_004A9945: mov var_118, 00000000h
  loc_004A994F: mov edx, var_30
  loc_004A9952: mov var_C4, edx
  loc_004A9958: mov eax, arg_C
  loc_004A995B: mov cx, [eax]
  loc_004A995E: mov var_7C, cx
  loc_004A9962: mov var_84, 0000000Bh
  loc_004A996C: lea edx, var_2C
  loc_004A996F: push edx
  loc_004A9970: mov eax, 00000010h
  loc_004A9975: call 0040C690h ; __vbaChkstk
  loc_004A997A: mov eax, esp
  loc_004A997C: mov ecx, var_84
  loc_004A9982: mov [eax], ecx
  loc_004A9984: mov edx, var_80
  loc_004A9987: mov [eax+00000004h], edx
  loc_004A998A: mov ecx, var_7C
  loc_004A998D: mov [eax+00000008h], ecx
  loc_004A9990: mov edx, var_78
  loc_004A9993: mov [eax+0000000Ch], edx
  loc_004A9996: push 00000000h
  loc_004A9998: push 00000001h
  loc_004A999A: push 00000003h
  loc_004A999C: push 0041E9BCh ; "Fl_Interrompida"
  loc_004A99A1: mov eax, var_D0
  loc_004A99A7: mov ecx, [eax]
  loc_004A99A9: mov edx, var_D0
  loc_004A99AF: push edx
  loc_004A99B0: call [ecx+00000048h]
  loc_004A99B3: fnclex
  loc_004A99B5: mov var_BC, eax
  loc_004A99BB: cmp var_BC, 00000000h
  loc_004A99C2: jge 004A99E7h
  loc_004A99C4: push 00000048h
  loc_004A99C6: push 0041C3F0h
  loc_004A99CB: mov eax, var_D0
  loc_004A99D1: push eax
  loc_004A99D2: mov ecx, var_BC
  loc_004A99D8: push ecx
  loc_004A99D9: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A99DF: mov var_11C, eax
  loc_004A99E5: jmp 004A99F1h
  loc_004A99E7: mov var_11C, 00000000h
  loc_004A99F1: mov edx, var_2C
  loc_004A99F4: mov var_F4, edx
  loc_004A99FA: mov var_2C, 00000000h
  loc_004A9A01: mov eax, var_F4
  loc_004A9A07: push eax
  loc_004A9A08: lea ecx, var_34
  loc_004A9A0B: push ecx
  loc_004A9A0C: call [004010FCh] ; __vbaObjSet
  loc_004A9A12: push eax
  loc_004A9A13: mov edx, var_C4
  loc_004A9A19: mov eax, [edx]
  loc_004A9A1B: mov ecx, var_C4
  loc_004A9A21: push ecx
  loc_004A9A22: call [eax+00000028h]
  loc_004A9A25: fnclex
  loc_004A9A27: mov var_C8, eax
  loc_004A9A2D: cmp var_C8, 00000000h
  loc_004A9A34: jge 004A9A59h
  loc_004A9A36: push 00000028h
  loc_004A9A38: push 0041C510h
  loc_004A9A3D: mov edx, var_C4
  loc_004A9A43: push edx
  loc_004A9A44: mov eax, var_C8
  loc_004A9A4A: push eax
  loc_004A9A4B: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9A51: mov var_120, eax
  loc_004A9A57: jmp 004A9A63h
  loc_004A9A59: mov var_120, 00000000h
  loc_004A9A63: lea ecx, var_30
  loc_004A9A66: push ecx
  loc_004A9A67: lea edx, var_34
  loc_004A9A6A: push edx
  loc_004A9A6B: push 00000002h
  loc_004A9A6D: call [00401058h] ; __vbaFreeObjList
  loc_004A9A73: add esp, 0000000Ch
  loc_004A9A76: lea ecx, var_84
  loc_004A9A7C: call [00401034h] ; __vbaFreeVar
  loc_004A9A82: mov var_4, 00000015h
  loc_004A9A89: lea eax, var_30
  loc_004A9A8C: push eax
  loc_004A9A8D: mov ecx, var_D0
  loc_004A9A93: mov edx, [ecx]
  loc_004A9A95: mov eax, var_D0
  loc_004A9A9B: push eax
  loc_004A9A9C: call [edx+0000004Ch]
  loc_004A9A9F: fnclex
  loc_004A9AA1: mov var_C0, eax
  loc_004A9AA7: cmp var_C0, 00000000h
  loc_004A9AAE: jge 004A9AD3h
  loc_004A9AB0: push 0000004Ch
  loc_004A9AB2: push 0041C3F0h
  loc_004A9AB7: mov ecx, var_D0
  loc_004A9ABD: push ecx
  loc_004A9ABE: mov edx, var_C0
  loc_004A9AC4: push edx
  loc_004A9AC5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9ACB: mov var_124, eax
  loc_004A9AD1: jmp 004A9ADDh
  loc_004A9AD3: mov var_124, 00000000h
  loc_004A9ADD: mov eax, var_30
  loc_004A9AE0: mov var_C4, eax
  loc_004A9AE6: mov ecx, arg_10
  loc_004A9AE9: mov edx, [ecx]
  loc_004A9AEB: mov var_7C, edx
  loc_004A9AEE: mov var_84, 00000003h
  loc_004A9AF8: lea eax, var_2C
  loc_004A9AFB: push eax
  loc_004A9AFC: mov eax, 00000010h
  loc_004A9B01: call 0040C690h ; __vbaChkstk
  loc_004A9B06: mov ecx, esp
  loc_004A9B08: mov edx, var_84
  loc_004A9B0E: mov [ecx], edx
  loc_004A9B10: mov eax, var_80
  loc_004A9B13: mov [ecx+00000004h], eax
  loc_004A9B16: mov edx, var_7C
  loc_004A9B19: mov [ecx+00000008h], edx
  loc_004A9B1C: mov eax, var_78
  loc_004A9B1F: mov [ecx+0000000Ch], eax
  loc_004A9B22: push 00000004h
  loc_004A9B24: push 00000001h
  loc_004A9B26: push 00000003h
  loc_004A9B28: push 0041D8B8h ; "ID_Rodada"
  loc_004A9B2D: mov ecx, var_D0
  loc_004A9B33: mov edx, [ecx]
  loc_004A9B35: mov eax, var_D0
  loc_004A9B3B: push eax
  loc_004A9B3C: call [edx+00000048h]
  loc_004A9B3F: fnclex
  loc_004A9B41: mov var_BC, eax
  loc_004A9B47: cmp var_BC, 00000000h
  loc_004A9B4E: jge 004A9B73h
  loc_004A9B50: push 00000048h
  loc_004A9B52: push 0041C3F0h
  loc_004A9B57: mov ecx, var_D0
  loc_004A9B5D: push ecx
  loc_004A9B5E: mov edx, var_BC
  loc_004A9B64: push edx
  loc_004A9B65: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9B6B: mov var_128, eax
  loc_004A9B71: jmp 004A9B7Dh
  loc_004A9B73: mov var_128, 00000000h
  loc_004A9B7D: mov eax, var_2C
  loc_004A9B80: mov var_F8, eax
  loc_004A9B86: mov var_2C, 00000000h
  loc_004A9B8D: mov ecx, var_F8
  loc_004A9B93: push ecx
  loc_004A9B94: lea edx, var_34
  loc_004A9B97: push edx
  loc_004A9B98: call [004010FCh] ; __vbaObjSet
  loc_004A9B9E: push eax
  loc_004A9B9F: mov eax, var_C4
  loc_004A9BA5: mov ecx, [eax]
  loc_004A9BA7: mov edx, var_C4
  loc_004A9BAD: push edx
  loc_004A9BAE: call [ecx+00000028h]
  loc_004A9BB1: fnclex
  loc_004A9BB3: mov var_C8, eax
  loc_004A9BB9: cmp var_C8, 00000000h
  loc_004A9BC0: jge 004A9BE5h
  loc_004A9BC2: push 00000028h
  loc_004A9BC4: push 0041C510h
  loc_004A9BC9: mov eax, var_C4
  loc_004A9BCF: push eax
  loc_004A9BD0: mov ecx, var_C8
  loc_004A9BD6: push ecx
  loc_004A9BD7: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9BDD: mov var_12C, eax
  loc_004A9BE3: jmp 004A9BEFh
  loc_004A9BE5: mov var_12C, 00000000h
  loc_004A9BEF: lea edx, var_30
  loc_004A9BF2: push edx
  loc_004A9BF3: lea eax, var_34
  loc_004A9BF6: push eax
  loc_004A9BF7: push 00000002h
  loc_004A9BF9: call [00401058h] ; __vbaFreeObjList
  loc_004A9BFF: add esp, 0000000Ch
  loc_004A9C02: mov var_4, 00000017h
  loc_004A9C09: push FFFFFFFFh
  loc_004A9C0B: mov ecx, var_D0
  loc_004A9C11: mov edx, [ecx]
  loc_004A9C13: mov eax, var_D0
  loc_004A9C19: push eax
  loc_004A9C1A: call [edx+00000040h]
  loc_004A9C1D: fnclex
  loc_004A9C1F: mov var_BC, eax
  loc_004A9C25: cmp var_BC, 00000000h
  loc_004A9C2C: jge 004A9C51h
  loc_004A9C2E: push 00000040h
  loc_004A9C30: push 0041C3F0h
  loc_004A9C35: mov ecx, var_D0
  loc_004A9C3B: push ecx
  loc_004A9C3C: mov edx, var_BC
  loc_004A9C42: push edx
  loc_004A9C43: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9C49: mov var_130, eax
  loc_004A9C4F: jmp 004A9C5Bh
  loc_004A9C51: mov var_130, 00000000h
  loc_004A9C5B: mov var_4, 00000019h
  loc_004A9C62: mov var_4C, 80020004h
  loc_004A9C69: mov var_54, 0000000Ah
  loc_004A9C70: mov var_3C, 80020004h
  loc_004A9C77: mov var_44, 0000000Ah
  loc_004A9C7E: lea ecx, var_44
  loc_004A9C81: call [00401310h] ; __vbaFreeVarg
  loc_004A9C87: lea eax, var_2C
  loc_004A9C8A: push eax
  loc_004A9C8B: push FFFFFFFFh
  loc_004A9C8D: lea ecx, var_54
  loc_004A9C90: push ecx
  loc_004A9C91: lea edx, var_44
  loc_004A9C94: push edx
  loc_004A9C95: mov eax, var_D0
  loc_004A9C9B: mov ecx, [eax]
  loc_004A9C9D: mov edx, var_D0
  loc_004A9CA3: push edx
  loc_004A9CA4: call [ecx+00000044h]
  loc_004A9CA7: fnclex
  loc_004A9CA9: mov var_BC, eax
  loc_004A9CAF: cmp var_BC, 00000000h
  loc_004A9CB6: jge 004A9CDBh
  loc_004A9CB8: push 00000044h
  loc_004A9CBA: push 0041C3F0h
  loc_004A9CBF: mov eax, var_D0
  loc_004A9CC5: push eax
  loc_004A9CC6: mov ecx, var_BC
  loc_004A9CCC: push ecx
  loc_004A9CCD: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9CD3: mov var_134, eax
  loc_004A9CD9: jmp 004A9CE5h
  loc_004A9CDB: mov var_134, 00000000h
  loc_004A9CE5: lea ecx, var_2C
  loc_004A9CE8: call [004013ACh] ; __vbaFreeObj
  loc_004A9CEE: lea edx, var_54
  loc_004A9CF1: push edx
  loc_004A9CF2: lea eax, var_44
  loc_004A9CF5: push eax
  loc_004A9CF6: push 00000002h
  loc_004A9CF8: call [0040104Ch] ; __vbaFreeVarList
  loc_004A9CFE: add esp, 0000000Ch
  loc_004A9D01: mov var_4, 0000001Bh
  loc_004A9D08: push 00000000h
  loc_004A9D0A: lea ecx, var_D0
  loc_004A9D10: push ecx
  loc_004A9D11: call [00401108h] ; __vbaObjSetAddref
  loc_004A9D17: jmp 004AA2E3h
  loc_004A9D1C: mov var_4, 0000001Fh
  loc_004A9D23: mov edx, [004DC138h]
  loc_004A9D29: mov eax, [edx+00000068h]
  loc_004A9D2C: push eax
  loc_004A9D2D: lea ecx, var_D4
  loc_004A9D33: push ecx
  loc_004A9D34: call [00401108h] ; __vbaObjSetAddref
  loc_004A9D3A: mov var_4, 00000021h
  loc_004A9D41: lea edx, var_2C
  loc_004A9D44: push edx
  loc_004A9D45: mov eax, var_D4
  loc_004A9D4B: mov ecx, [eax]
  loc_004A9D4D: mov edx, var_D4
  loc_004A9D53: push edx
  loc_004A9D54: call [ecx+0000004Ch]
  loc_004A9D57: fnclex
  loc_004A9D59: mov var_BC, eax
  loc_004A9D5F: cmp var_BC, 00000000h
  loc_004A9D66: jge 004A9D8Bh
  loc_004A9D68: push 0000004Ch
  loc_004A9D6A: push 0041C3F0h
  loc_004A9D6F: mov eax, var_D4
  loc_004A9D75: push eax
  loc_004A9D76: mov ecx, var_BC
  loc_004A9D7C: push ecx
  loc_004A9D7D: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9D83: mov var_138, eax
  loc_004A9D89: jmp 004A9D95h
  loc_004A9D8B: mov var_138, 00000000h
  loc_004A9D95: mov edx, var_2C
  loc_004A9D98: mov var_C0, edx
  loc_004A9D9E: mov var_7C, 0041DA18h ; "StatusRodada"
  loc_004A9DA5: mov var_84, 00000008h
  loc_004A9DAF: lea eax, var_30
  loc_004A9DB2: push eax
  loc_004A9DB3: mov eax, 00000010h
  loc_004A9DB8: call 0040C690h ; __vbaChkstk
  loc_004A9DBD: mov ecx, esp
  loc_004A9DBF: mov edx, var_84
  loc_004A9DC5: mov [ecx], edx
  loc_004A9DC7: mov eax, var_80
  loc_004A9DCA: mov [ecx+00000004h], eax
  loc_004A9DCD: mov edx, var_7C
  loc_004A9DD0: mov [ecx+00000008h], edx
  loc_004A9DD3: mov eax, var_78
  loc_004A9DD6: mov [ecx+0000000Ch], eax
  loc_004A9DD9: mov ecx, var_C0
  loc_004A9DDF: mov edx, [ecx]
  loc_004A9DE1: mov eax, var_C0
  loc_004A9DE7: push eax
  loc_004A9DE8: call [edx+00000030h]
  loc_004A9DEB: fnclex
  loc_004A9DED: mov var_C4, eax
  loc_004A9DF3: cmp var_C4, 00000000h
  loc_004A9DFA: jge 004A9E1Fh
  loc_004A9DFC: push 00000030h
  loc_004A9DFE: push 0041C520h
  loc_004A9E03: mov ecx, var_C0
  loc_004A9E09: push ecx
  loc_004A9E0A: mov edx, var_C4
  loc_004A9E10: push edx
  loc_004A9E11: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9E17: mov var_13C, eax
  loc_004A9E1D: jmp 004A9E29h
  loc_004A9E1F: mov var_13C, 00000000h
  loc_004A9E29: mov eax, var_30
  loc_004A9E2C: mov var_C8, eax
  loc_004A9E32: mov ecx, arg_8
  loc_004A9E35: mov dx, [ecx]
  loc_004A9E38: mov var_8C, dx
  loc_004A9E3F: mov var_94, 00000002h
  loc_004A9E49: mov eax, 00000010h
  loc_004A9E4E: call 0040C690h ; __vbaChkstk
  loc_004A9E53: mov eax, esp
  loc_004A9E55: mov ecx, var_94
  loc_004A9E5B: mov [eax], ecx
  loc_004A9E5D: mov edx, var_90
  loc_004A9E63: mov [eax+00000004h], edx
  loc_004A9E66: mov ecx, var_8C
  loc_004A9E6C: mov [eax+00000008h], ecx
  loc_004A9E6F: mov edx, var_88
  loc_004A9E75: mov [eax+0000000Ch], edx
  loc_004A9E78: mov eax, var_C8
  loc_004A9E7E: mov ecx, [eax]
  loc_004A9E80: mov edx, var_C8
  loc_004A9E86: push edx
  loc_004A9E87: call [ecx+0000002Ch]
  loc_004A9E8A: fnclex
  loc_004A9E8C: mov var_CC, eax
  loc_004A9E92: cmp var_CC, 00000000h
  loc_004A9E99: jge 004A9EBEh
  loc_004A9E9B: push 0000002Ch
  loc_004A9E9D: push 0041C530h
  loc_004A9EA2: mov eax, var_C8
  loc_004A9EA8: push eax
  loc_004A9EA9: mov ecx, var_CC
  loc_004A9EAF: push ecx
  loc_004A9EB0: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9EB6: mov var_140, eax
  loc_004A9EBC: jmp 004A9EC8h
  loc_004A9EBE: mov var_140, 00000000h
  loc_004A9EC8: lea edx, var_30
  loc_004A9ECB: push edx
  loc_004A9ECC: lea eax, var_2C
  loc_004A9ECF: push eax
  loc_004A9ED0: push 00000002h
  loc_004A9ED2: call [00401058h] ; __vbaFreeObjList
  loc_004A9ED8: add esp, 0000000Ch
  loc_004A9EDB: mov var_4, 00000023h
  loc_004A9EE2: lea ecx, var_2C
  loc_004A9EE5: push ecx
  loc_004A9EE6: mov edx, var_D4
  loc_004A9EEC: mov eax, [edx]
  loc_004A9EEE: mov ecx, var_D4
  loc_004A9EF4: push ecx
  loc_004A9EF5: call [eax+0000004Ch]
  loc_004A9EF8: fnclex
  loc_004A9EFA: mov var_BC, eax
  loc_004A9F00: cmp var_BC, 00000000h
  loc_004A9F07: jge 004A9F2Ch
  loc_004A9F09: push 0000004Ch
  loc_004A9F0B: push 0041C3F0h
  loc_004A9F10: mov edx, var_D4
  loc_004A9F16: push edx
  loc_004A9F17: mov eax, var_BC
  loc_004A9F1D: push eax
  loc_004A9F1E: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9F24: mov var_144, eax
  loc_004A9F2A: jmp 004A9F36h
  loc_004A9F2C: mov var_144, 00000000h
  loc_004A9F36: mov ecx, var_2C
  loc_004A9F39: mov var_C0, ecx
  loc_004A9F3F: mov var_7C, 0041E9BCh ; "Fl_Interrompida"
  loc_004A9F46: mov var_84, 00000008h
  loc_004A9F50: lea edx, var_30
  loc_004A9F53: push edx
  loc_004A9F54: mov eax, 00000010h
  loc_004A9F59: call 0040C690h ; __vbaChkstk
  loc_004A9F5E: mov eax, esp
  loc_004A9F60: mov ecx, var_84
  loc_004A9F66: mov [eax], ecx
  loc_004A9F68: mov edx, var_80
  loc_004A9F6B: mov [eax+00000004h], edx
  loc_004A9F6E: mov ecx, var_7C
  loc_004A9F71: mov [eax+00000008h], ecx
  loc_004A9F74: mov edx, var_78
  loc_004A9F77: mov [eax+0000000Ch], edx
  loc_004A9F7A: mov eax, var_C0
  loc_004A9F80: mov ecx, [eax]
  loc_004A9F82: mov edx, var_C0
  loc_004A9F88: push edx
  loc_004A9F89: call [ecx+00000030h]
  loc_004A9F8C: fnclex
  loc_004A9F8E: mov var_C4, eax
  loc_004A9F94: cmp var_C4, 00000000h
  loc_004A9F9B: jge 004A9FC0h
  loc_004A9F9D: push 00000030h
  loc_004A9F9F: push 0041C520h
  loc_004A9FA4: mov eax, var_C0
  loc_004A9FAA: push eax
  loc_004A9FAB: mov ecx, var_C4
  loc_004A9FB1: push ecx
  loc_004A9FB2: call [004010A8h] ; __vbaHresultCheckObj
  loc_004A9FB8: mov var_148, eax
  loc_004A9FBE: jmp 004A9FCAh
  loc_004A9FC0: mov var_148, 00000000h
  loc_004A9FCA: mov edx, var_30
  loc_004A9FCD: mov var_C8, edx
  loc_004A9FD3: mov eax, arg_C
  loc_004A9FD6: mov cx, [eax]
  loc_004A9FD9: mov var_8C, cx
  loc_004A9FE0: mov var_94, 0000000Bh
  loc_004A9FEA: mov eax, 00000010h
  loc_004A9FEF: call 0040C690h ; __vbaChkstk
  loc_004A9FF4: mov edx, esp
  loc_004A9FF6: mov eax, var_94
  loc_004A9FFC: mov [edx], eax
  loc_004A9FFE: mov ecx, var_90
  loc_004AA004: mov [edx+00000004h], ecx
  loc_004AA007: mov eax, var_8C
  loc_004AA00D: mov [edx+00000008h], eax
  loc_004AA010: mov ecx, var_88
  loc_004AA016: mov [edx+0000000Ch], ecx
  loc_004AA019: mov edx, var_C8
  loc_004AA01F: mov eax, [edx]
  loc_004AA021: mov ecx, var_C8
  loc_004AA027: push ecx
  loc_004AA028: call [eax+0000002Ch]
  loc_004AA02B: fnclex
  loc_004AA02D: mov var_CC, eax
  loc_004AA033: cmp var_CC, 00000000h
  loc_004AA03A: jge 004AA05Fh
  loc_004AA03C: push 0000002Ch
  loc_004AA03E: push 0041C530h
  loc_004AA043: mov edx, var_C8
  loc_004AA049: push edx
  loc_004AA04A: mov eax, var_CC
  loc_004AA050: push eax
  loc_004AA051: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AA057: mov var_14C, eax
  loc_004AA05D: jmp 004AA069h
  loc_004AA05F: mov var_14C, 00000000h
  loc_004AA069: lea ecx, var_30
  loc_004AA06C: push ecx
  loc_004AA06D: lea edx, var_2C
  loc_004AA070: push edx
  loc_004AA071: push 00000002h
  loc_004AA073: call [00401058h] ; __vbaFreeObjList
  loc_004AA079: add esp, 0000000Ch
  loc_004AA07C: lea ecx, var_94
  loc_004AA082: call [00401034h] ; __vbaFreeVar
  loc_004AA088: mov var_4, 00000025h
  loc_004AA08F: lea eax, var_2C
  loc_004AA092: push eax
  loc_004AA093: mov ecx, var_D4
  loc_004AA099: mov edx, [ecx]
  loc_004AA09B: mov eax, var_D4
  loc_004AA0A1: push eax
  loc_004AA0A2: call [edx+0000004Ch]
  loc_004AA0A5: fnclex
  loc_004AA0A7: mov var_BC, eax
  loc_004AA0AD: cmp var_BC, 00000000h
  loc_004AA0B4: jge 004AA0D9h
  loc_004AA0B6: push 0000004Ch
  loc_004AA0B8: push 0041C3F0h
  loc_004AA0BD: mov ecx, var_D4
  loc_004AA0C3: push ecx
  loc_004AA0C4: mov edx, var_BC
  loc_004AA0CA: push edx
  loc_004AA0CB: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AA0D1: mov var_150, eax
  loc_004AA0D7: jmp 004AA0E3h
  loc_004AA0D9: mov var_150, 00000000h
  loc_004AA0E3: mov eax, var_2C
  loc_004AA0E6: mov var_C0, eax
  loc_004AA0EC: mov var_7C, 0041D8B8h ; "ID_Rodada"
  loc_004AA0F3: mov var_84, 00000008h
  loc_004AA0FD: lea ecx, var_30
  loc_004AA100: push ecx
  loc_004AA101: mov eax, 00000010h
  loc_004AA106: call 0040C690h ; __vbaChkstk
  loc_004AA10B: mov edx, esp
  loc_004AA10D: mov eax, var_84
  loc_004AA113: mov [edx], eax
  loc_004AA115: mov ecx, var_80
  loc_004AA118: mov [edx+00000004h], ecx
  loc_004AA11B: mov eax, var_7C
  loc_004AA11E: mov [edx+00000008h], eax
  loc_004AA121: mov ecx, var_78
  loc_004AA124: mov [edx+0000000Ch], ecx
  loc_004AA127: mov edx, var_C0
  loc_004AA12D: mov eax, [edx]
  loc_004AA12F: mov ecx, var_C0
  loc_004AA135: push ecx
  loc_004AA136: call [eax+00000030h]
  loc_004AA139: fnclex
  loc_004AA13B: mov var_C4, eax
  loc_004AA141: cmp var_C4, 00000000h
  loc_004AA148: jge 004AA16Dh
  loc_004AA14A: push 00000030h
  loc_004AA14C: push 0041C520h
  loc_004AA151: mov edx, var_C0
  loc_004AA157: push edx
  loc_004AA158: mov eax, var_C4
  loc_004AA15E: push eax
  loc_004AA15F: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AA165: mov var_154, eax
  loc_004AA16B: jmp 004AA177h
  loc_004AA16D: mov var_154, 00000000h
  loc_004AA177: mov ecx, var_30
  loc_004AA17A: mov var_C8, ecx
  loc_004AA180: mov edx, arg_10
  loc_004AA183: mov eax, [edx]
  loc_004AA185: mov var_8C, eax
  loc_004AA18B: mov var_94, 00000003h
  loc_004AA195: mov eax, 00000010h
  loc_004AA19A: call 0040C690h ; __vbaChkstk
  loc_004AA19F: mov ecx, esp
  loc_004AA1A1: mov edx, var_94
  loc_004AA1A7: mov [ecx], edx
  loc_004AA1A9: mov eax, var_90
  loc_004AA1AF: mov [ecx+00000004h], eax
  loc_004AA1B2: mov edx, var_8C
  loc_004AA1B8: mov [ecx+00000008h], edx
  loc_004AA1BB: mov eax, var_88
  loc_004AA1C1: mov [ecx+0000000Ch], eax
  loc_004AA1C4: mov ecx, var_C8
  loc_004AA1CA: mov edx, [ecx]
  loc_004AA1CC: mov eax, var_C8
  loc_004AA1D2: push eax
  loc_004AA1D3: call [edx+0000002Ch]
  loc_004AA1D6: fnclex
  loc_004AA1D8: mov var_CC, eax
  loc_004AA1DE: cmp var_CC, 00000000h
  loc_004AA1E5: jge 004AA20Ah
  loc_004AA1E7: push 0000002Ch
  loc_004AA1E9: push 0041C530h
  loc_004AA1EE: mov ecx, var_C8
  loc_004AA1F4: push ecx
  loc_004AA1F5: mov edx, var_CC
  loc_004AA1FB: push edx
  loc_004AA1FC: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AA202: mov var_158, eax
  loc_004AA208: jmp 004AA214h
  loc_004AA20A: mov var_158, 00000000h
  loc_004AA214: lea eax, var_30
  loc_004AA217: push eax
  loc_004AA218: lea ecx, var_2C
  loc_004AA21B: push ecx
  loc_004AA21C: push 00000002h
  loc_004AA21E: call [00401058h] ; __vbaFreeObjList
  loc_004AA224: add esp, 0000000Ch
  loc_004AA227: mov var_4, 00000027h
  loc_004AA22E: mov var_4C, 80020004h
  loc_004AA235: mov var_54, 0000000Ah
  loc_004AA23C: mov var_3C, 80020004h
  loc_004AA243: mov var_44, 0000000Ah
  loc_004AA24A: lea ecx, var_44
  loc_004AA24D: call [00401310h] ; __vbaFreeVarg
  loc_004AA253: lea edx, var_2C
  loc_004AA256: push edx
  loc_004AA257: push FFFFFFFFh
  loc_004AA259: lea eax, var_54
  loc_004AA25C: push eax
  loc_004AA25D: lea ecx, var_44
  loc_004AA260: push ecx
  loc_004AA261: mov edx, var_D4
  loc_004AA267: mov eax, [edx]
  loc_004AA269: mov ecx, var_D4
  loc_004AA26F: push ecx
  loc_004AA270: call [eax+00000044h]
  loc_004AA273: fnclex
  loc_004AA275: mov var_BC, eax
  loc_004AA27B: cmp var_BC, 00000000h
  loc_004AA282: jge 004AA2A7h
  loc_004AA284: push 00000044h
  loc_004AA286: push 0041C3F0h
  loc_004AA28B: mov edx, var_D4
  loc_004AA291: push edx
  loc_004AA292: mov eax, var_BC
  loc_004AA298: push eax
  loc_004AA299: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AA29F: mov var_15C, eax
  loc_004AA2A5: jmp 004AA2B1h
  loc_004AA2A7: mov var_15C, 00000000h
  loc_004AA2B1: lea ecx, var_2C
  loc_004AA2B4: call [004013ACh] ; __vbaFreeObj
  loc_004AA2BA: lea ecx, var_54
  loc_004AA2BD: push ecx
  loc_004AA2BE: lea edx, var_44
  loc_004AA2C1: push edx
  loc_004AA2C2: push 00000002h
  loc_004AA2C4: call [0040104Ch] ; __vbaFreeVarList
  loc_004AA2CA: add esp, 0000000Ch
  loc_004AA2CD: mov var_4, 00000029h
  loc_004AA2D4: push 00000000h
  loc_004AA2D6: lea eax, var_D4
  loc_004AA2DC: push eax
  loc_004AA2DD: call [00401108h] ; __vbaObjSetAddref
  loc_004AA2E3: jmp 004AA4E5h
  loc_004AA2E8: mov var_4, 0000002Eh
  loc_004AA2EF: mov edx, 0041E8F0h ; "sp_AtuStatusRodada"
  loc_004AA2F4: lea ecx, var_28
  loc_004AA2F7: call [004012B8h] ; __vbaStrCopy
  loc_004AA2FD: mov edx, 00418534h ; "qryBINGO"
  loc_004AA302: lea ecx, var_24
  loc_004AA305: call [004012B8h] ; __vbaStrCopy
  loc_004AA30B: lea ecx, var_28
  loc_004AA30E: push ecx
  loc_004AA30F: lea edx, var_24
  loc_004AA312: push edx
  loc_004AA313: call 004D89D0h
  loc_004AA318: mov var_D8, eax
  loc_004AA31E: lea eax, var_28
  loc_004AA321: push eax
  loc_004AA322: lea ecx, var_24
  loc_004AA325: push ecx
  loc_004AA326: push 00000002h
  loc_004AA328: call [004012C8h] ; __vbaFreeStrList
  loc_004AA32E: add esp, 0000000Ch
  loc_004AA331: mov edx, var_D8
  loc_004AA337: mov var_160, edx
  loc_004AA33D: cmp var_160, 00000003h
  loc_004AA344: jz 004AA36Ah
  loc_004AA346: cmp var_160, 00000004h
  loc_004AA34D: jz 004AA4C5h
  loc_004AA353: cmp var_160, 00000005h
  loc_004AA35A: jz 004AA4D6h
  loc_004AA360: jmp 004AA4E5h
  loc_004AA365: jmp 004AA4E5h
  loc_004AA36A: mov var_4, 00000030h
  loc_004AA371: call [004012DCh] ; rtcErrObj
  loc_004AA377: push eax
  loc_004AA378: lea eax, var_30
  loc_004AA37B: push eax
  loc_004AA37C: call [004010FCh] ; __vbaObjSet
  loc_004AA382: mov var_C4, eax
  loc_004AA388: mov var_6C, 80020004h
  loc_004AA38F: mov var_74, 0000000Ah
  loc_004AA396: mov var_5C, 80020004h
  loc_004AA39D: mov var_64, 0000000Ah
  loc_004AA3A4: mov var_4C, 80020004h
  loc_004AA3AB: mov var_54, 0000000Ah
  loc_004AA3B2: mov var_3C, 80020004h
  loc_004AA3B9: mov var_44, 0000000Ah
  loc_004AA3C0: call [004012DCh] ; rtcErrObj
  loc_004AA3C6: push eax
  loc_004AA3C7: lea ecx, var_2C
  loc_004AA3CA: push ecx
  loc_004AA3CB: call [004010FCh] ; __vbaObjSet
  loc_004AA3D1: mov var_BC, eax
  loc_004AA3D7: lea edx, var_B8
  loc_004AA3DD: push edx
  loc_004AA3DE: mov eax, var_BC
  loc_004AA3E4: mov ecx, [eax]
  loc_004AA3E6: mov edx, var_BC
  loc_004AA3EC: push edx
  loc_004AA3ED: call [ecx+0000001Ch]
  loc_004AA3F0: fnclex
  loc_004AA3F2: mov var_C0, eax
  loc_004AA3F8: cmp var_C0, 00000000h
  loc_004AA3FF: jge 004AA424h
  loc_004AA401: push 0000001Ch
  loc_004AA403: push 004188D4h
  loc_004AA408: mov eax, var_BC
  loc_004AA40E: push eax
  loc_004AA40F: mov ecx, var_C0
  loc_004AA415: push ecx
  loc_004AA416: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AA41C: mov var_164, eax
  loc_004AA422: jmp 004AA42Eh
  loc_004AA424: mov var_164, 00000000h
  loc_004AA42E: lea edx, var_74
  loc_004AA431: push edx
  loc_004AA432: lea eax, var_64
  loc_004AA435: push eax
  loc_004AA436: lea ecx, var_54
  loc_004AA439: push ecx
  loc_004AA43A: lea edx, var_44
  loc_004AA43D: push edx
  loc_004AA43E: mov eax, var_B8
  loc_004AA444: push eax
  loc_004AA445: mov ecx, var_C4
  loc_004AA44B: mov edx, [ecx]
  loc_004AA44D: mov eax, var_C4
  loc_004AA453: push eax
  loc_004AA454: call [edx+00000044h]
  loc_004AA457: fnclex
  loc_004AA459: mov var_C8, eax
  loc_004AA45F: cmp var_C8, 00000000h
  loc_004AA466: jge 004AA48Bh
  loc_004AA468: push 00000044h
  loc_004AA46A: push 004188D4h
  loc_004AA46F: mov ecx, var_C4
  loc_004AA475: push ecx
  loc_004AA476: mov edx, var_C8
  loc_004AA47C: push edx
  loc_004AA47D: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AA483: mov var_168, eax
  loc_004AA489: jmp 004AA495h
  loc_004AA48B: mov var_168, 00000000h
  loc_004AA495: lea eax, var_30
  loc_004AA498: push eax
  loc_004AA499: lea ecx, var_2C
  loc_004AA49C: push ecx
  loc_004AA49D: push 00000002h
  loc_004AA49F: call [00401058h] ; __vbaFreeObjList
  loc_004AA4A5: add esp, 0000000Ch
  loc_004AA4A8: lea edx, var_74
  loc_004AA4AB: push edx
  loc_004AA4AC: lea eax, var_64
  loc_004AA4AF: push eax
  loc_004AA4B0: lea ecx, var_54
  loc_004AA4B3: push ecx
  loc_004AA4B4: lea edx, var_44
  loc_004AA4B7: push edx
  loc_004AA4B8: push 00000004h
  loc_004AA4BA: call [0040104Ch] ; __vbaFreeVarList
  loc_004AA4C0: add esp, 00000014h
  loc_004AA4C3: jmp 004AA4E5h
  loc_004AA4C5: mov var_4, 00000032h
  loc_004AA4CC: push FFFFFFFEh
  loc_004AA4CE: call [0040107Ch] ; __vbaResume
  loc_004AA4D4: jmp 004AA4E5h
  loc_004AA4D6: mov var_4, 00000034h
  loc_004AA4DD: push FFFFFFFFh
  loc_004AA4DF: call [0040107Ch] ; __vbaResume
  loc_004AA4E5: call [004010E0h] ; __vbaExitProc
  loc_004AA4EB: push 004AA552h
  loc_004AA4F0: jmp 004AA538h
  loc_004AA4F2: lea eax, var_28
  loc_004AA4F5: push eax
  loc_004AA4F6: lea ecx, var_24
  loc_004AA4F9: push ecx
  loc_004AA4FA: push 00000002h
  loc_004AA4FC: call [004012C8h] ; __vbaFreeStrList
  loc_004AA502: add esp, 0000000Ch
  loc_004AA505: lea edx, var_34
  loc_004AA508: push edx
  loc_004AA509: lea eax, var_30
  loc_004AA50C: push eax
  loc_004AA50D: lea ecx, var_2C
  loc_004AA510: push ecx
  loc_004AA511: push 00000003h
  loc_004AA513: call [00401058h] ; __vbaFreeObjList
  loc_004AA519: add esp, 00000010h
  loc_004AA51C: lea edx, var_74
  loc_004AA51F: push edx
  loc_004AA520: lea eax, var_64
  loc_004AA523: push eax
  loc_004AA524: lea ecx, var_54
  loc_004AA527: push ecx
  loc_004AA528: lea edx, var_44
  loc_004AA52B: push edx
  loc_004AA52C: push 00000004h
  loc_004AA52E: call [0040104Ch] ; __vbaFreeVarList
  loc_004AA534: add esp, 00000014h
  loc_004AA537: ret
  loc_004AA538: lea eax, var_D4
  loc_004AA53E: push eax
  loc_004AA53F: lea ecx, var_D0
  loc_004AA545: push ecx
  loc_004AA546: push 00000002h
  loc_004AA548: call [00401058h] ; __vbaFreeObjList
  loc_004AA54E: add esp, 0000000Ch
  loc_004AA551: ret
  loc_004AA552: mov ecx, var_20
  loc_004AA555: mov fs:[00000000h], ecx
  loc_004AA55C: pop edi
  loc_004AA55D: pop esi
  loc_004AA55E: pop ebx
  loc_004AA55F: mov esp, ebp
  loc_004AA561: pop ebp
  loc_004AA562: retn 000Ch
End Sub

Private Sub Proc_11_12_4AA570() '4AA570
  loc_004AA570: push ebp
  loc_004AA571: mov ebp, esp
  loc_004AA573: sub esp, 00000018h
  loc_004AA576: push 0040C696h ; __vbaExceptHandler
  loc_004AA57B: mov eax, fs:[00000000h]
  loc_004AA581: push eax
  loc_004AA582: mov fs:[00000000h], esp
  loc_004AA589: mov eax, 00000110h
  loc_004AA58E: call 0040C690h ; __vbaChkstk
  loc_004AA593: push ebx
  loc_004AA594: push esi
  loc_004AA595: push edi
  loc_004AA596: mov var_18, esp
  loc_004AA599: mov var_14, 00406778h
  loc_004AA5A0: mov var_10, 00000000h
  loc_004AA5A7: mov var_C, 00000000h
  loc_004AA5AE: mov var_4, 00000001h
  loc_004AA5B5: mov var_4, 00000002h
  loc_004AA5BC: push 00000001h
  loc_004AA5BE: call [004010F8h] ; __vbaOnError
  loc_004AA5C4: mov var_4, 00000005h
  loc_004AA5CB: push 00000000h
  loc_004AA5CD: mov eax, [004DC138h]
  loc_004AA5D2: mov ecx, [eax+0000006Ch]
  loc_004AA5D5: push ecx
  loc_004AA5D6: call [00401200h] ; __vbaObjIs
  loc_004AA5DC: movsx edx, ax
  loc_004AA5DF: test edx, edx
  loc_004AA5E1: jz 004AAA4Ch
  loc_004AA5E7: mov var_4, 00000007h
  loc_004AA5EE: push 0041C3E0h
  loc_004AA5F3: call [004011ECh] ; __vbaNew
  loc_004AA5F9: push eax
  loc_004AA5FA: lea eax, var_2C
  loc_004AA5FD: push eax
  loc_004AA5FE: call [004010FCh] ; __vbaObjSet
  loc_004AA604: push eax
  loc_004AA605: mov ecx, [004DC138h]
  loc_004AA60B: add ecx, 0000006Ch
  loc_004AA60E: push ecx
  loc_004AA60F: call [00401108h] ; __vbaObjSetAddref
  loc_004AA615: lea ecx, var_2C
  loc_004AA618: call [004013ACh] ; __vbaFreeObj
  loc_004AA61E: mov var_4, 00000009h
  loc_004AA625: mov edx, [004DC138h]
  loc_004AA62B: mov eax, [edx+0000006Ch]
  loc_004AA62E: push eax
  loc_004AA62F: lea ecx, var_D0
  loc_004AA635: push ecx
  loc_004AA636: call [00401108h] ; __vbaObjSetAddref
  loc_004AA63C: mov var_4, 0000000Bh
  loc_004AA643: cmp [004DC0A8h], 00000000h
  loc_004AA64A: jnz 004AA668h
  loc_004AA64C: push 004DC0A8h
  loc_004AA651: push 00419654h
  loc_004AA656: call [0040129Ch] ; __vbaNew2
  loc_004AA65C: mov var_F4, 004DC0A8h
  loc_004AA666: jmp 004AA672h
  loc_004AA668: mov var_F4, 004DC0A8h
  loc_004AA672: mov edx, var_F4
  loc_004AA678: mov eax, [edx]
  loc_004AA67A: mov var_7C, eax
  loc_004AA67D: mov var_84, 00000009h
  loc_004AA687: mov eax, 00000010h
  loc_004AA68C: call 0040C690h ; __vbaChkstk
  loc_004AA691: mov ecx, esp
  loc_004AA693: mov edx, var_84
  loc_004AA699: mov [ecx], edx
  loc_004AA69B: mov eax, var_80
  loc_004AA69E: mov [ecx+00000004h], eax
  loc_004AA6A1: mov edx, var_7C
  loc_004AA6A4: mov [ecx+00000008h], edx
  loc_004AA6A7: mov eax, var_78
  loc_004AA6AA: mov [ecx+0000000Ch], eax
  loc_004AA6AD: mov ecx, var_D0
  loc_004AA6B3: mov edx, [ecx]
  loc_004AA6B5: mov eax, var_D0
  loc_004AA6BB: push eax
  loc_004AA6BC: call [edx+00000028h]
  loc_004AA6BF: fnclex
  loc_004AA6C1: mov var_BC, eax
  loc_004AA6C7: cmp var_BC, 00000000h
  loc_004AA6CE: jge 004AA6F3h
  loc_004AA6D0: push 00000028h
  loc_004AA6D2: push 0041C3F0h
  loc_004AA6D7: mov ecx, var_D0
  loc_004AA6DD: push ecx
  loc_004AA6DE: mov edx, var_BC
  loc_004AA6E4: push edx
  loc_004AA6E5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AA6EB: mov var_F8, eax
  loc_004AA6F1: jmp 004AA6FDh
  loc_004AA6F3: mov var_F8, 00000000h
  loc_004AA6FD: mov var_4, 0000000Dh
  loc_004AA704: push 00000004h
  loc_004AA706: mov eax, var_D0
  loc_004AA70C: mov ecx, [eax]
  loc_004AA70E: mov edx, var_D0
  loc_004AA714: push edx
  loc_004AA715: call [ecx+00000050h]
  loc_004AA718: fnclex
  loc_004AA71A: mov var_BC, eax
  loc_004AA720: cmp var_BC, 00000000h
  loc_004AA727: jge 004AA74Ch
  loc_004AA729: push 00000050h
  loc_004AA72B: push 0041C3F0h
  loc_004AA730: mov eax, var_D0
  loc_004AA736: push eax
  loc_004AA737: mov ecx, var_BC
  loc_004AA73D: push ecx
  loc_004AA73E: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AA744: mov var_FC, eax
  loc_004AA74A: jmp 004AA756h
  loc_004AA74C: mov var_FC, 00000000h
  loc_004AA756: mov var_4, 0000000Fh
  loc_004AA75D: push 0041E9E0h ; "sp_InterrompeRodada"
  loc_004AA762: mov edx, var_D0
  loc_004AA768: mov eax, [edx]
  loc_004AA76A: mov ecx, var_D0
  loc_004AA770: push ecx
  loc_004AA771: call [eax+00000030h]
  loc_004AA774: fnclex
  loc_004AA776: mov var_BC, eax
  loc_004AA77C: cmp var_BC, 00000000h
  loc_004AA783: jge 004AA7A8h
  loc_004AA785: push 00000030h
  loc_004AA787: push 0041C3F0h
  loc_004AA78C: mov edx, var_D0
  loc_004AA792: push edx
  loc_004AA793: mov eax, var_BC
  loc_004AA799: push eax
  loc_004AA79A: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AA7A0: mov var_100, eax
  loc_004AA7A6: jmp 004AA7B2h
  loc_004AA7A8: mov var_100, 00000000h
  loc_004AA7B2: mov var_4, 00000011h
  loc_004AA7B9: lea ecx, var_30
  loc_004AA7BC: push ecx
  loc_004AA7BD: mov edx, var_D0
  loc_004AA7C3: mov eax, [edx]
  loc_004AA7C5: mov ecx, var_D0
  loc_004AA7CB: push ecx
  loc_004AA7CC: call [eax+0000004Ch]
  loc_004AA7CF: fnclex
  loc_004AA7D1: mov var_C0, eax
  loc_004AA7D7: cmp var_C0, 00000000h
  loc_004AA7DE: jge 004AA803h
  loc_004AA7E0: push 0000004Ch
  loc_004AA7E2: push 0041C3F0h
  loc_004AA7E7: mov edx, var_D0
  loc_004AA7ED: push edx
  loc_004AA7EE: mov eax, var_C0
  loc_004AA7F4: push eax
  loc_004AA7F5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AA7FB: mov var_104, eax
  loc_004AA801: jmp 004AA80Dh
  loc_004AA803: mov var_104, 00000000h
  loc_004AA80D: mov ecx, var_30
  loc_004AA810: mov var_C4, ecx
  loc_004AA816: mov edx, arg_8
  loc_004AA819: mov eax, [edx]
  loc_004AA81B: mov var_7C, eax
  loc_004AA81E: mov var_84, 00000003h
  loc_004AA828: lea ecx, var_2C
  loc_004AA82B: push ecx
  loc_004AA82C: mov eax, 00000010h
  loc_004AA831: call 0040C690h ; __vbaChkstk
  loc_004AA836: mov edx, esp
  loc_004AA838: mov eax, var_84
  loc_004AA83E: mov [edx], eax
  loc_004AA840: mov ecx, var_80
  loc_004AA843: mov [edx+00000004h], ecx
  loc_004AA846: mov eax, var_7C
  loc_004AA849: mov [edx+00000008h], eax
  loc_004AA84C: mov ecx, var_78
  loc_004AA84F: mov [edx+0000000Ch], ecx
  loc_004AA852: push 00000004h
  loc_004AA854: push 00000001h
  loc_004AA856: push 00000003h
  loc_004AA858: push 0041D8B8h ; "ID_Rodada"
  loc_004AA85D: mov edx, var_D0
  loc_004AA863: mov eax, [edx]
  loc_004AA865: mov ecx, var_D0
  loc_004AA86B: push ecx
  loc_004AA86C: call [eax+00000048h]
  loc_004AA86F: fnclex
  loc_004AA871: mov var_BC, eax
  loc_004AA877: cmp var_BC, 00000000h
  loc_004AA87E: jge 004AA8A3h
  loc_004AA880: push 00000048h
  loc_004AA882: push 0041C3F0h
  loc_004AA887: mov edx, var_D0
  loc_004AA88D: push edx
  loc_004AA88E: mov eax, var_BC
  loc_004AA894: push eax
  loc_004AA895: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AA89B: mov var_108, eax
  loc_004AA8A1: jmp 004AA8ADh
  loc_004AA8A3: mov var_108, 00000000h
  loc_004AA8AD: mov ecx, var_2C
  loc_004AA8B0: mov var_F0, ecx
  loc_004AA8B6: mov var_2C, 00000000h
  loc_004AA8BD: mov edx, var_F0
  loc_004AA8C3: push edx
  loc_004AA8C4: lea eax, var_34
  loc_004AA8C7: push eax
  loc_004AA8C8: call [004010FCh] ; __vbaObjSet
  loc_004AA8CE: push eax
  loc_004AA8CF: mov ecx, var_C4
  loc_004AA8D5: mov edx, [ecx]
  loc_004AA8D7: mov eax, var_C4
  loc_004AA8DD: push eax
  loc_004AA8DE: call [edx+00000028h]
  loc_004AA8E1: fnclex
  loc_004AA8E3: mov var_C8, eax
  loc_004AA8E9: cmp var_C8, 00000000h
  loc_004AA8F0: jge 004AA915h
  loc_004AA8F2: push 00000028h
  loc_004AA8F4: push 0041C510h
  loc_004AA8F9: mov ecx, var_C4
  loc_004AA8FF: push ecx
  loc_004AA900: mov edx, var_C8
  loc_004AA906: push edx
  loc_004AA907: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AA90D: mov var_10C, eax
  loc_004AA913: jmp 004AA91Fh
  loc_004AA915: mov var_10C, 00000000h
  loc_004AA91F: lea eax, var_30
  loc_004AA922: push eax
  loc_004AA923: lea ecx, var_34
  loc_004AA926: push ecx
  loc_004AA927: push 00000002h
  loc_004AA929: call [00401058h] ; __vbaFreeObjList
  loc_004AA92F: add esp, 0000000Ch
  loc_004AA932: mov var_4, 00000013h
  loc_004AA939: push FFFFFFFFh
  loc_004AA93B: mov edx, var_D0
  loc_004AA941: mov eax, [edx]
  loc_004AA943: mov ecx, var_D0
  loc_004AA949: push ecx
  loc_004AA94A: call [eax+00000040h]
  loc_004AA94D: fnclex
  loc_004AA94F: mov var_BC, eax
  loc_004AA955: cmp var_BC, 00000000h
  loc_004AA95C: jge 004AA981h
  loc_004AA95E: push 00000040h
  loc_004AA960: push 0041C3F0h
  loc_004AA965: mov edx, var_D0
  loc_004AA96B: push edx
  loc_004AA96C: mov eax, var_BC
  loc_004AA972: push eax
  loc_004AA973: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AA979: mov var_110, eax
  loc_004AA97F: jmp 004AA98Bh
  loc_004AA981: mov var_110, 00000000h
  loc_004AA98B: mov var_4, 00000015h
  loc_004AA992: mov var_4C, 80020004h
  loc_004AA999: mov var_54, 0000000Ah
  loc_004AA9A0: mov var_3C, 80020004h
  loc_004AA9A7: mov var_44, 0000000Ah
  loc_004AA9AE: lea ecx, var_44
  loc_004AA9B1: call [00401310h] ; __vbaFreeVarg
  loc_004AA9B7: lea ecx, var_2C
  loc_004AA9BA: push ecx
  loc_004AA9BB: push FFFFFFFFh
  loc_004AA9BD: lea edx, var_54
  loc_004AA9C0: push edx
  loc_004AA9C1: lea eax, var_44
  loc_004AA9C4: push eax
  loc_004AA9C5: mov ecx, var_D0
  loc_004AA9CB: mov edx, [ecx]
  loc_004AA9CD: mov eax, var_D0
  loc_004AA9D3: push eax
  loc_004AA9D4: call [edx+00000044h]
  loc_004AA9D7: fnclex
  loc_004AA9D9: mov var_BC, eax
  loc_004AA9DF: cmp var_BC, 00000000h
  loc_004AA9E6: jge 004AAA0Bh
  loc_004AA9E8: push 00000044h
  loc_004AA9EA: push 0041C3F0h
  loc_004AA9EF: mov ecx, var_D0
  loc_004AA9F5: push ecx
  loc_004AA9F6: mov edx, var_BC
  loc_004AA9FC: push edx
  loc_004AA9FD: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AAA03: mov var_114, eax
  loc_004AAA09: jmp 004AAA15h
  loc_004AAA0B: mov var_114, 00000000h
  loc_004AAA15: lea ecx, var_2C
  loc_004AAA18: call [004013ACh] ; __vbaFreeObj
  loc_004AAA1E: lea eax, var_54
  loc_004AAA21: push eax
  loc_004AAA22: lea ecx, var_44
  loc_004AAA25: push ecx
  loc_004AAA26: push 00000002h
  loc_004AAA28: call [0040104Ch] ; __vbaFreeVarList
  loc_004AAA2E: add esp, 0000000Ch
  loc_004AAA31: mov var_4, 00000017h
  loc_004AAA38: push 00000000h
  loc_004AAA3A: lea edx, var_D0
  loc_004AAA40: push edx
  loc_004AAA41: call [00401108h] ; __vbaObjSetAddref
  loc_004AAA47: jmp 004AACC4h
  loc_004AAA4C: mov var_4, 0000001Bh
  loc_004AAA53: mov eax, [004DC138h]
  loc_004AAA58: mov ecx, [eax+0000006Ch]
  loc_004AAA5B: push ecx
  loc_004AAA5C: lea edx, var_D4
  loc_004AAA62: push edx
  loc_004AAA63: call [00401108h] ; __vbaObjSetAddref
  loc_004AAA69: mov var_4, 0000001Dh
  loc_004AAA70: lea eax, var_2C
  loc_004AAA73: push eax
  loc_004AAA74: mov ecx, var_D4
  loc_004AAA7A: mov edx, [ecx]
  loc_004AAA7C: mov eax, var_D4
  loc_004AAA82: push eax
  loc_004AAA83: call [edx+0000004Ch]
  loc_004AAA86: fnclex
  loc_004AAA88: mov var_BC, eax
  loc_004AAA8E: cmp var_BC, 00000000h
  loc_004AAA95: jge 004AAABAh
  loc_004AAA97: push 0000004Ch
  loc_004AAA99: push 0041C3F0h
  loc_004AAA9E: mov ecx, var_D4
  loc_004AAAA4: push ecx
  loc_004AAAA5: mov edx, var_BC
  loc_004AAAAB: push edx
  loc_004AAAAC: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AAAB2: mov var_118, eax
  loc_004AAAB8: jmp 004AAAC4h
  loc_004AAABA: mov var_118, 00000000h
  loc_004AAAC4: mov eax, var_2C
  loc_004AAAC7: mov var_C0, eax
  loc_004AAACD: mov var_7C, 0041D8B8h ; "ID_Rodada"
  loc_004AAAD4: mov var_84, 00000008h
  loc_004AAADE: lea ecx, var_30
  loc_004AAAE1: push ecx
  loc_004AAAE2: mov eax, 00000010h
  loc_004AAAE7: call 0040C690h ; __vbaChkstk
  loc_004AAAEC: mov edx, esp
  loc_004AAAEE: mov eax, var_84
  loc_004AAAF4: mov [edx], eax
  loc_004AAAF6: mov ecx, var_80
  loc_004AAAF9: mov [edx+00000004h], ecx
  loc_004AAAFC: mov eax, var_7C
  loc_004AAAFF: mov [edx+00000008h], eax
  loc_004AAB02: mov ecx, var_78
  loc_004AAB05: mov [edx+0000000Ch], ecx
  loc_004AAB08: mov edx, var_C0
  loc_004AAB0E: mov eax, [edx]
  loc_004AAB10: mov ecx, var_C0
  loc_004AAB16: push ecx
  loc_004AAB17: call [eax+00000030h]
  loc_004AAB1A: fnclex
  loc_004AAB1C: mov var_C4, eax
  loc_004AAB22: cmp var_C4, 00000000h
  loc_004AAB29: jge 004AAB4Eh
  loc_004AAB2B: push 00000030h
  loc_004AAB2D: push 0041C520h
  loc_004AAB32: mov edx, var_C0
  loc_004AAB38: push edx
  loc_004AAB39: mov eax, var_C4
  loc_004AAB3F: push eax
  loc_004AAB40: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AAB46: mov var_11C, eax
  loc_004AAB4C: jmp 004AAB58h
  loc_004AAB4E: mov var_11C, 00000000h
  loc_004AAB58: mov ecx, var_30
  loc_004AAB5B: mov var_C8, ecx
  loc_004AAB61: mov edx, arg_8
  loc_004AAB64: mov eax, [edx]
  loc_004AAB66: mov var_8C, eax
  loc_004AAB6C: mov var_94, 00000003h
  loc_004AAB76: mov eax, 00000010h
  loc_004AAB7B: call 0040C690h ; __vbaChkstk
  loc_004AAB80: mov ecx, esp
  loc_004AAB82: mov edx, var_94
  loc_004AAB88: mov [ecx], edx
  loc_004AAB8A: mov eax, var_90
  loc_004AAB90: mov [ecx+00000004h], eax
  loc_004AAB93: mov edx, var_8C
  loc_004AAB99: mov [ecx+00000008h], edx
  loc_004AAB9C: mov eax, var_88
  loc_004AABA2: mov [ecx+0000000Ch], eax
  loc_004AABA5: mov ecx, var_C8
  loc_004AABAB: mov edx, [ecx]
  loc_004AABAD: mov eax, var_C8
  loc_004AABB3: push eax
  loc_004AABB4: call [edx+0000002Ch]
  loc_004AABB7: fnclex
  loc_004AABB9: mov var_CC, eax
  loc_004AABBF: cmp var_CC, 00000000h
  loc_004AABC6: jge 004AABEBh
  loc_004AABC8: push 0000002Ch
  loc_004AABCA: push 0041C530h
  loc_004AABCF: mov ecx, var_C8
  loc_004AABD5: push ecx
  loc_004AABD6: mov edx, var_CC
  loc_004AABDC: push edx
  loc_004AABDD: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AABE3: mov var_120, eax
  loc_004AABE9: jmp 004AABF5h
  loc_004AABEB: mov var_120, 00000000h
  loc_004AABF5: lea eax, var_30
  loc_004AABF8: push eax
  loc_004AABF9: lea ecx, var_2C
  loc_004AABFC: push ecx
  loc_004AABFD: push 00000002h
  loc_004AABFF: call [00401058h] ; __vbaFreeObjList
  loc_004AAC05: add esp, 0000000Ch
  loc_004AAC08: mov var_4, 0000001Fh
  loc_004AAC0F: mov var_4C, 80020004h
  loc_004AAC16: mov var_54, 0000000Ah
  loc_004AAC1D: mov var_3C, 80020004h
  loc_004AAC24: mov var_44, 0000000Ah
  loc_004AAC2B: lea ecx, var_44
  loc_004AAC2E: call [00401310h] ; __vbaFreeVarg
  loc_004AAC34: lea edx, var_2C
  loc_004AAC37: push edx
  loc_004AAC38: push FFFFFFFFh
  loc_004AAC3A: lea eax, var_54
  loc_004AAC3D: push eax
  loc_004AAC3E: lea ecx, var_44
  loc_004AAC41: push ecx
  loc_004AAC42: mov edx, var_D4
  loc_004AAC48: mov eax, [edx]
  loc_004AAC4A: mov ecx, var_D4
  loc_004AAC50: push ecx
  loc_004AAC51: call [eax+00000044h]
  loc_004AAC54: fnclex
  loc_004AAC56: mov var_BC, eax
  loc_004AAC5C: cmp var_BC, 00000000h
  loc_004AAC63: jge 004AAC88h
  loc_004AAC65: push 00000044h
  loc_004AAC67: push 0041C3F0h
  loc_004AAC6C: mov edx, var_D4
  loc_004AAC72: push edx
  loc_004AAC73: mov eax, var_BC
  loc_004AAC79: push eax
  loc_004AAC7A: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AAC80: mov var_124, eax
  loc_004AAC86: jmp 004AAC92h
  loc_004AAC88: mov var_124, 00000000h
  loc_004AAC92: lea ecx, var_2C
  loc_004AAC95: call [004013ACh] ; __vbaFreeObj
  loc_004AAC9B: lea ecx, var_54
  loc_004AAC9E: push ecx
  loc_004AAC9F: lea edx, var_44
  loc_004AACA2: push edx
  loc_004AACA3: push 00000002h
  loc_004AACA5: call [0040104Ch] ; __vbaFreeVarList
  loc_004AACAB: add esp, 0000000Ch
  loc_004AACAE: mov var_4, 00000021h
  loc_004AACB5: push 00000000h
  loc_004AACB7: lea eax, var_D4
  loc_004AACBD: push eax
  loc_004AACBE: call [00401108h] ; __vbaObjSetAddref
  loc_004AACC4: jmp 004AAEC6h
  loc_004AACC9: mov var_4, 00000026h
  loc_004AACD0: mov edx, 0041E9E0h ; "sp_InterrompeRodada"
  loc_004AACD5: lea ecx, var_28
  loc_004AACD8: call [004012B8h] ; __vbaStrCopy
  loc_004AACDE: mov edx, 00418534h ; "qryBINGO"
  loc_004AACE3: lea ecx, var_24
  loc_004AACE6: call [004012B8h] ; __vbaStrCopy
  loc_004AACEC: lea ecx, var_28
  loc_004AACEF: push ecx
  loc_004AACF0: lea edx, var_24
  loc_004AACF3: push edx
  loc_004AACF4: call 004D89D0h
  loc_004AACF9: mov var_D8, eax
  loc_004AACFF: lea eax, var_28
  loc_004AAD02: push eax
  loc_004AAD03: lea ecx, var_24
  loc_004AAD06: push ecx
  loc_004AAD07: push 00000002h
  loc_004AAD09: call [004012C8h] ; __vbaFreeStrList
  loc_004AAD0F: add esp, 0000000Ch
  loc_004AAD12: mov edx, var_D8
  loc_004AAD18: mov var_128, edx
  loc_004AAD1E: cmp var_128, 00000003h
  loc_004AAD25: jz 004AAD4Bh
  loc_004AAD27: cmp var_128, 00000004h
  loc_004AAD2E: jz 004AAEA6h
  loc_004AAD34: cmp var_128, 00000005h
  loc_004AAD3B: jz 004AAEB7h
  loc_004AAD41: jmp 004AAEC6h
  loc_004AAD46: jmp 004AAEC6h
  loc_004AAD4B: mov var_4, 00000028h
  loc_004AAD52: call [004012DCh] ; rtcErrObj
  loc_004AAD58: push eax
  loc_004AAD59: lea eax, var_30
  loc_004AAD5C: push eax
  loc_004AAD5D: call [004010FCh] ; __vbaObjSet
  loc_004AAD63: mov var_C4, eax
  loc_004AAD69: mov var_6C, 80020004h
  loc_004AAD70: mov var_74, 0000000Ah
  loc_004AAD77: mov var_5C, 80020004h
  loc_004AAD7E: mov var_64, 0000000Ah
  loc_004AAD85: mov var_4C, 80020004h
  loc_004AAD8C: mov var_54, 0000000Ah
  loc_004AAD93: mov var_3C, 80020004h
  loc_004AAD9A: mov var_44, 0000000Ah
  loc_004AADA1: call [004012DCh] ; rtcErrObj
  loc_004AADA7: push eax
  loc_004AADA8: lea ecx, var_2C
  loc_004AADAB: push ecx
  loc_004AADAC: call [004010FCh] ; __vbaObjSet
  loc_004AADB2: mov var_BC, eax
  loc_004AADB8: lea edx, var_B8
  loc_004AADBE: push edx
  loc_004AADBF: mov eax, var_BC
  loc_004AADC5: mov ecx, [eax]
  loc_004AADC7: mov edx, var_BC
  loc_004AADCD: push edx
  loc_004AADCE: call [ecx+0000001Ch]
  loc_004AADD1: fnclex
  loc_004AADD3: mov var_C0, eax
  loc_004AADD9: cmp var_C0, 00000000h
  loc_004AADE0: jge 004AAE05h
  loc_004AADE2: push 0000001Ch
  loc_004AADE4: push 004188D4h
  loc_004AADE9: mov eax, var_BC
  loc_004AADEF: push eax
  loc_004AADF0: mov ecx, var_C0
  loc_004AADF6: push ecx
  loc_004AADF7: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AADFD: mov var_12C, eax
  loc_004AAE03: jmp 004AAE0Fh
  loc_004AAE05: mov var_12C, 00000000h
  loc_004AAE0F: lea edx, var_74
  loc_004AAE12: push edx
  loc_004AAE13: lea eax, var_64
  loc_004AAE16: push eax
  loc_004AAE17: lea ecx, var_54
  loc_004AAE1A: push ecx
  loc_004AAE1B: lea edx, var_44
  loc_004AAE1E: push edx
  loc_004AAE1F: mov eax, var_B8
  loc_004AAE25: push eax
  loc_004AAE26: mov ecx, var_C4
  loc_004AAE2C: mov edx, [ecx]
  loc_004AAE2E: mov eax, var_C4
  loc_004AAE34: push eax
  loc_004AAE35: call [edx+00000044h]
  loc_004AAE38: fnclex
  loc_004AAE3A: mov var_C8, eax
  loc_004AAE40: cmp var_C8, 00000000h
  loc_004AAE47: jge 004AAE6Ch
  loc_004AAE49: push 00000044h
  loc_004AAE4B: push 004188D4h
  loc_004AAE50: mov ecx, var_C4
  loc_004AAE56: push ecx
  loc_004AAE57: mov edx, var_C8
  loc_004AAE5D: push edx
  loc_004AAE5E: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AAE64: mov var_130, eax
  loc_004AAE6A: jmp 004AAE76h
  loc_004AAE6C: mov var_130, 00000000h
  loc_004AAE76: lea eax, var_30
  loc_004AAE79: push eax
  loc_004AAE7A: lea ecx, var_2C
  loc_004AAE7D: push ecx
  loc_004AAE7E: push 00000002h
  loc_004AAE80: call [00401058h] ; __vbaFreeObjList
  loc_004AAE86: add esp, 0000000Ch
  loc_004AAE89: lea edx, var_74
  loc_004AAE8C: push edx
  loc_004AAE8D: lea eax, var_64
  loc_004AAE90: push eax
  loc_004AAE91: lea ecx, var_54
  loc_004AAE94: push ecx
  loc_004AAE95: lea edx, var_44
  loc_004AAE98: push edx
  loc_004AAE99: push 00000004h
  loc_004AAE9B: call [0040104Ch] ; __vbaFreeVarList
  loc_004AAEA1: add esp, 00000014h
  loc_004AAEA4: jmp 004AAEC6h
  loc_004AAEA6: mov var_4, 0000002Ah
  loc_004AAEAD: push FFFFFFFEh
  loc_004AAEAF: call [0040107Ch] ; __vbaResume
  loc_004AAEB5: jmp 004AAEC6h
  loc_004AAEB7: mov var_4, 0000002Ch
  loc_004AAEBE: push FFFFFFFFh
  loc_004AAEC0: call [0040107Ch] ; __vbaResume
  loc_004AAEC6: call [004010E0h] ; __vbaExitProc
  loc_004AAECC: push 004AAF33h
  loc_004AAED1: jmp 004AAF19h
  loc_004AAED3: lea eax, var_28
  loc_004AAED6: push eax
  loc_004AAED7: lea ecx, var_24
  loc_004AAEDA: push ecx
  loc_004AAEDB: push 00000002h
  loc_004AAEDD: call [004012C8h] ; __vbaFreeStrList
  loc_004AAEE3: add esp, 0000000Ch
  loc_004AAEE6: lea edx, var_34
  loc_004AAEE9: push edx
  loc_004AAEEA: lea eax, var_30
  loc_004AAEED: push eax
  loc_004AAEEE: lea ecx, var_2C
  loc_004AAEF1: push ecx
  loc_004AAEF2: push 00000003h
  loc_004AAEF4: call [00401058h] ; __vbaFreeObjList
  loc_004AAEFA: add esp, 00000010h
  loc_004AAEFD: lea edx, var_74
  loc_004AAF00: push edx
  loc_004AAF01: lea eax, var_64
  loc_004AAF04: push eax
  loc_004AAF05: lea ecx, var_54
  loc_004AAF08: push ecx
  loc_004AAF09: lea edx, var_44
  loc_004AAF0C: push edx
  loc_004AAF0D: push 00000004h
  loc_004AAF0F: call [0040104Ch] ; __vbaFreeVarList
  loc_004AAF15: add esp, 00000014h
  loc_004AAF18: ret
  loc_004AAF19: lea eax, var_D4
  loc_004AAF1F: push eax
  loc_004AAF20: lea ecx, var_D0
  loc_004AAF26: push ecx
  loc_004AAF27: push 00000002h
  loc_004AAF29: call [00401058h] ; __vbaFreeObjList
  loc_004AAF2F: add esp, 0000000Ch
  loc_004AAF32: ret
  loc_004AAF33: mov ecx, var_20
  loc_004AAF36: mov fs:[00000000h], ecx
  loc_004AAF3D: pop edi
  loc_004AAF3E: pop esi
  loc_004AAF3F: pop ebx
  loc_004AAF40: mov esp, ebp
  loc_004AAF42: pop ebp
  loc_004AAF43: retn 0004h
End Sub

Private Sub Proc_11_13_4AAF50() '4AAF50
  loc_004AAF50: push ebp
  loc_004AAF51: mov ebp, esp
  loc_004AAF53: sub esp, 00000018h
  loc_004AAF56: push 0040C696h ; __vbaExceptHandler
  loc_004AAF5B: mov eax, fs:[00000000h]
  loc_004AAF61: push eax
  loc_004AAF62: mov fs:[00000000h], esp
  loc_004AAF69: mov eax, 00000110h
  loc_004AAF6E: call 0040C690h ; __vbaChkstk
  loc_004AAF73: push ebx
  loc_004AAF74: push esi
  loc_004AAF75: push edi
  loc_004AAF76: mov var_18, esp
  loc_004AAF79: mov var_14, 004068C8h
  loc_004AAF80: mov var_10, 00000000h
  loc_004AAF87: mov var_C, 00000000h
  loc_004AAF8E: mov var_4, 00000001h
  loc_004AAF95: mov var_4, 00000002h
  loc_004AAF9C: push 00000001h
  loc_004AAF9E: call [004010F8h] ; __vbaOnError
  loc_004AAFA4: mov var_4, 00000005h
  loc_004AAFAB: push 00000000h
  loc_004AAFAD: mov eax, [004DC138h]
  loc_004AAFB2: mov ecx, [eax+00000070h]
  loc_004AAFB5: push ecx
  loc_004AAFB6: call [00401200h] ; __vbaObjIs
  loc_004AAFBC: movsx edx, ax
  loc_004AAFBF: test edx, edx
  loc_004AAFC1: jz 004AB42Ch
  loc_004AAFC7: mov var_4, 00000007h
  loc_004AAFCE: push 0041C3E0h
  loc_004AAFD3: call [004011ECh] ; __vbaNew
  loc_004AAFD9: push eax
  loc_004AAFDA: lea eax, var_2C
  loc_004AAFDD: push eax
  loc_004AAFDE: call [004010FCh] ; __vbaObjSet
  loc_004AAFE4: push eax
  loc_004AAFE5: mov ecx, [004DC138h]
  loc_004AAFEB: add ecx, 00000070h
  loc_004AAFEE: push ecx
  loc_004AAFEF: call [00401108h] ; __vbaObjSetAddref
  loc_004AAFF5: lea ecx, var_2C
  loc_004AAFF8: call [004013ACh] ; __vbaFreeObj
  loc_004AAFFE: mov var_4, 00000009h
  loc_004AB005: mov edx, [004DC138h]
  loc_004AB00B: mov eax, [edx+00000070h]
  loc_004AB00E: push eax
  loc_004AB00F: lea ecx, var_D0
  loc_004AB015: push ecx
  loc_004AB016: call [00401108h] ; __vbaObjSetAddref
  loc_004AB01C: mov var_4, 0000000Bh
  loc_004AB023: cmp [004DC0A8h], 00000000h
  loc_004AB02A: jnz 004AB048h
  loc_004AB02C: push 004DC0A8h
  loc_004AB031: push 00419654h
  loc_004AB036: call [0040129Ch] ; __vbaNew2
  loc_004AB03C: mov var_F4, 004DC0A8h
  loc_004AB046: jmp 004AB052h
  loc_004AB048: mov var_F4, 004DC0A8h
  loc_004AB052: mov edx, var_F4
  loc_004AB058: mov eax, [edx]
  loc_004AB05A: mov var_7C, eax
  loc_004AB05D: mov var_84, 00000009h
  loc_004AB067: mov eax, 00000010h
  loc_004AB06C: call 0040C690h ; __vbaChkstk
  loc_004AB071: mov ecx, esp
  loc_004AB073: mov edx, var_84
  loc_004AB079: mov [ecx], edx
  loc_004AB07B: mov eax, var_80
  loc_004AB07E: mov [ecx+00000004h], eax
  loc_004AB081: mov edx, var_7C
  loc_004AB084: mov [ecx+00000008h], edx
  loc_004AB087: mov eax, var_78
  loc_004AB08A: mov [ecx+0000000Ch], eax
  loc_004AB08D: mov ecx, var_D0
  loc_004AB093: mov edx, [ecx]
  loc_004AB095: mov eax, var_D0
  loc_004AB09B: push eax
  loc_004AB09C: call [edx+00000028h]
  loc_004AB09F: fnclex
  loc_004AB0A1: mov var_BC, eax
  loc_004AB0A7: cmp var_BC, 00000000h
  loc_004AB0AE: jge 004AB0D3h
  loc_004AB0B0: push 00000028h
  loc_004AB0B2: push 0041C3F0h
  loc_004AB0B7: mov ecx, var_D0
  loc_004AB0BD: push ecx
  loc_004AB0BE: mov edx, var_BC
  loc_004AB0C4: push edx
  loc_004AB0C5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AB0CB: mov var_F8, eax
  loc_004AB0D1: jmp 004AB0DDh
  loc_004AB0D3: mov var_F8, 00000000h
  loc_004AB0DD: mov var_4, 0000000Dh
  loc_004AB0E4: push 00000004h
  loc_004AB0E6: mov eax, var_D0
  loc_004AB0EC: mov ecx, [eax]
  loc_004AB0EE: mov edx, var_D0
  loc_004AB0F4: push edx
  loc_004AB0F5: call [ecx+00000050h]
  loc_004AB0F8: fnclex
  loc_004AB0FA: mov var_BC, eax
  loc_004AB100: cmp var_BC, 00000000h
  loc_004AB107: jge 004AB12Ch
  loc_004AB109: push 00000050h
  loc_004AB10B: push 0041C3F0h
  loc_004AB110: mov eax, var_D0
  loc_004AB116: push eax
  loc_004AB117: mov ecx, var_BC
  loc_004AB11D: push ecx
  loc_004AB11E: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AB124: mov var_FC, eax
  loc_004AB12A: jmp 004AB136h
  loc_004AB12C: mov var_FC, 00000000h
  loc_004AB136: mov var_4, 0000000Fh
  loc_004AB13D: push 0041E7F0h ; "sp_RestartaVendaRodada"
  loc_004AB142: mov edx, var_D0
  loc_004AB148: mov eax, [edx]
  loc_004AB14A: mov ecx, var_D0
  loc_004AB150: push ecx
  loc_004AB151: call [eax+00000030h]
  loc_004AB154: fnclex
  loc_004AB156: mov var_BC, eax
  loc_004AB15C: cmp var_BC, 00000000h
  loc_004AB163: jge 004AB188h
  loc_004AB165: push 00000030h
  loc_004AB167: push 0041C3F0h
  loc_004AB16C: mov edx, var_D0
  loc_004AB172: push edx
  loc_004AB173: mov eax, var_BC
  loc_004AB179: push eax
  loc_004AB17A: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AB180: mov var_100, eax
  loc_004AB186: jmp 004AB192h
  loc_004AB188: mov var_100, 00000000h
  loc_004AB192: mov var_4, 00000011h
  loc_004AB199: lea ecx, var_30
  loc_004AB19C: push ecx
  loc_004AB19D: mov edx, var_D0
  loc_004AB1A3: mov eax, [edx]
  loc_004AB1A5: mov ecx, var_D0
  loc_004AB1AB: push ecx
  loc_004AB1AC: call [eax+0000004Ch]
  loc_004AB1AF: fnclex
  loc_004AB1B1: mov var_C0, eax
  loc_004AB1B7: cmp var_C0, 00000000h
  loc_004AB1BE: jge 004AB1E3h
  loc_004AB1C0: push 0000004Ch
  loc_004AB1C2: push 0041C3F0h
  loc_004AB1C7: mov edx, var_D0
  loc_004AB1CD: push edx
  loc_004AB1CE: mov eax, var_C0
  loc_004AB1D4: push eax
  loc_004AB1D5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AB1DB: mov var_104, eax
  loc_004AB1E1: jmp 004AB1EDh
  loc_004AB1E3: mov var_104, 00000000h
  loc_004AB1ED: mov ecx, var_30
  loc_004AB1F0: mov var_C4, ecx
  loc_004AB1F6: mov edx, arg_8
  loc_004AB1F9: mov eax, [edx]
  loc_004AB1FB: mov var_7C, eax
  loc_004AB1FE: mov var_84, 00000003h
  loc_004AB208: lea ecx, var_2C
  loc_004AB20B: push ecx
  loc_004AB20C: mov eax, 00000010h
  loc_004AB211: call 0040C690h ; __vbaChkstk
  loc_004AB216: mov edx, esp
  loc_004AB218: mov eax, var_84
  loc_004AB21E: mov [edx], eax
  loc_004AB220: mov ecx, var_80
  loc_004AB223: mov [edx+00000004h], ecx
  loc_004AB226: mov eax, var_7C
  loc_004AB229: mov [edx+00000008h], eax
  loc_004AB22C: mov ecx, var_78
  loc_004AB22F: mov [edx+0000000Ch], ecx
  loc_004AB232: push 00000004h
  loc_004AB234: push 00000001h
  loc_004AB236: push 00000003h
  loc_004AB238: push 0041D8B8h ; "ID_Rodada"
  loc_004AB23D: mov edx, var_D0
  loc_004AB243: mov eax, [edx]
  loc_004AB245: mov ecx, var_D0
  loc_004AB24B: push ecx
  loc_004AB24C: call [eax+00000048h]
  loc_004AB24F: fnclex
  loc_004AB251: mov var_BC, eax
  loc_004AB257: cmp var_BC, 00000000h
  loc_004AB25E: jge 004AB283h
  loc_004AB260: push 00000048h
  loc_004AB262: push 0041C3F0h
  loc_004AB267: mov edx, var_D0
  loc_004AB26D: push edx
  loc_004AB26E: mov eax, var_BC
  loc_004AB274: push eax
  loc_004AB275: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AB27B: mov var_108, eax
  loc_004AB281: jmp 004AB28Dh
  loc_004AB283: mov var_108, 00000000h
  loc_004AB28D: mov ecx, var_2C
  loc_004AB290: mov var_F0, ecx
  loc_004AB296: mov var_2C, 00000000h
  loc_004AB29D: mov edx, var_F0
  loc_004AB2A3: push edx
  loc_004AB2A4: lea eax, var_34
  loc_004AB2A7: push eax
  loc_004AB2A8: call [004010FCh] ; __vbaObjSet
  loc_004AB2AE: push eax
  loc_004AB2AF: mov ecx, var_C4
  loc_004AB2B5: mov edx, [ecx]
  loc_004AB2B7: mov eax, var_C4
  loc_004AB2BD: push eax
  loc_004AB2BE: call [edx+00000028h]
  loc_004AB2C1: fnclex
  loc_004AB2C3: mov var_C8, eax
  loc_004AB2C9: cmp var_C8, 00000000h
  loc_004AB2D0: jge 004AB2F5h
  loc_004AB2D2: push 00000028h
  loc_004AB2D4: push 0041C510h
  loc_004AB2D9: mov ecx, var_C4
  loc_004AB2DF: push ecx
  loc_004AB2E0: mov edx, var_C8
  loc_004AB2E6: push edx
  loc_004AB2E7: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AB2ED: mov var_10C, eax
  loc_004AB2F3: jmp 004AB2FFh
  loc_004AB2F5: mov var_10C, 00000000h
  loc_004AB2FF: lea eax, var_30
  loc_004AB302: push eax
  loc_004AB303: lea ecx, var_34
  loc_004AB306: push ecx
  loc_004AB307: push 00000002h
  loc_004AB309: call [00401058h] ; __vbaFreeObjList
  loc_004AB30F: add esp, 0000000Ch
  loc_004AB312: mov var_4, 00000013h
  loc_004AB319: push FFFFFFFFh
  loc_004AB31B: mov edx, var_D0
  loc_004AB321: mov eax, [edx]
  loc_004AB323: mov ecx, var_D0
  loc_004AB329: push ecx
  loc_004AB32A: call [eax+00000040h]
  loc_004AB32D: fnclex
  loc_004AB32F: mov var_BC, eax
  loc_004AB335: cmp var_BC, 00000000h
  loc_004AB33C: jge 004AB361h
  loc_004AB33E: push 00000040h
  loc_004AB340: push 0041C3F0h
  loc_004AB345: mov edx, var_D0
  loc_004AB34B: push edx
  loc_004AB34C: mov eax, var_BC
  loc_004AB352: push eax
  loc_004AB353: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AB359: mov var_110, eax
  loc_004AB35F: jmp 004AB36Bh
  loc_004AB361: mov var_110, 00000000h
  loc_004AB36B: mov var_4, 00000015h
  loc_004AB372: mov var_4C, 80020004h
  loc_004AB379: mov var_54, 0000000Ah
  loc_004AB380: mov var_3C, 80020004h
  loc_004AB387: mov var_44, 0000000Ah
  loc_004AB38E: lea ecx, var_44
  loc_004AB391: call [00401310h] ; __vbaFreeVarg
  loc_004AB397: lea ecx, var_2C
  loc_004AB39A: push ecx
  loc_004AB39B: push FFFFFFFFh
  loc_004AB39D: lea edx, var_54
  loc_004AB3A0: push edx
  loc_004AB3A1: lea eax, var_44
  loc_004AB3A4: push eax
  loc_004AB3A5: mov ecx, var_D0
  loc_004AB3AB: mov edx, [ecx]
  loc_004AB3AD: mov eax, var_D0
  loc_004AB3B3: push eax
  loc_004AB3B4: call [edx+00000044h]
  loc_004AB3B7: fnclex
  loc_004AB3B9: mov var_BC, eax
  loc_004AB3BF: cmp var_BC, 00000000h
  loc_004AB3C6: jge 004AB3EBh
  loc_004AB3C8: push 00000044h
  loc_004AB3CA: push 0041C3F0h
  loc_004AB3CF: mov ecx, var_D0
  loc_004AB3D5: push ecx
  loc_004AB3D6: mov edx, var_BC
  loc_004AB3DC: push edx
  loc_004AB3DD: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AB3E3: mov var_114, eax
  loc_004AB3E9: jmp 004AB3F5h
  loc_004AB3EB: mov var_114, 00000000h
  loc_004AB3F5: lea ecx, var_2C
  loc_004AB3F8: call [004013ACh] ; __vbaFreeObj
  loc_004AB3FE: lea eax, var_54
  loc_004AB401: push eax
  loc_004AB402: lea ecx, var_44
  loc_004AB405: push ecx
  loc_004AB406: push 00000002h
  loc_004AB408: call [0040104Ch] ; __vbaFreeVarList
  loc_004AB40E: add esp, 0000000Ch
  loc_004AB411: mov var_4, 00000017h
  loc_004AB418: push 00000000h
  loc_004AB41A: lea edx, var_D0
  loc_004AB420: push edx
  loc_004AB421: call [00401108h] ; __vbaObjSetAddref
  loc_004AB427: jmp 004AB6A4h
  loc_004AB42C: mov var_4, 0000001Bh
  loc_004AB433: mov eax, [004DC138h]
  loc_004AB438: mov ecx, [eax+00000070h]
  loc_004AB43B: push ecx
  loc_004AB43C: lea edx, var_D4
  loc_004AB442: push edx
  loc_004AB443: call [00401108h] ; __vbaObjSetAddref
  loc_004AB449: mov var_4, 0000001Dh
  loc_004AB450: lea eax, var_2C
  loc_004AB453: push eax
  loc_004AB454: mov ecx, var_D4
  loc_004AB45A: mov edx, [ecx]
  loc_004AB45C: mov eax, var_D4
  loc_004AB462: push eax
  loc_004AB463: call [edx+0000004Ch]
  loc_004AB466: fnclex
  loc_004AB468: mov var_BC, eax
  loc_004AB46E: cmp var_BC, 00000000h
  loc_004AB475: jge 004AB49Ah
  loc_004AB477: push 0000004Ch
  loc_004AB479: push 0041C3F0h
  loc_004AB47E: mov ecx, var_D4
  loc_004AB484: push ecx
  loc_004AB485: mov edx, var_BC
  loc_004AB48B: push edx
  loc_004AB48C: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AB492: mov var_118, eax
  loc_004AB498: jmp 004AB4A4h
  loc_004AB49A: mov var_118, 00000000h
  loc_004AB4A4: mov eax, var_2C
  loc_004AB4A7: mov var_C0, eax
  loc_004AB4AD: mov var_7C, 0041D8B8h ; "ID_Rodada"
  loc_004AB4B4: mov var_84, 00000008h
  loc_004AB4BE: lea ecx, var_30
  loc_004AB4C1: push ecx
  loc_004AB4C2: mov eax, 00000010h
  loc_004AB4C7: call 0040C690h ; __vbaChkstk
  loc_004AB4CC: mov edx, esp
  loc_004AB4CE: mov eax, var_84
  loc_004AB4D4: mov [edx], eax
  loc_004AB4D6: mov ecx, var_80
  loc_004AB4D9: mov [edx+00000004h], ecx
  loc_004AB4DC: mov eax, var_7C
  loc_004AB4DF: mov [edx+00000008h], eax
  loc_004AB4E2: mov ecx, var_78
  loc_004AB4E5: mov [edx+0000000Ch], ecx
  loc_004AB4E8: mov edx, var_C0
  loc_004AB4EE: mov eax, [edx]
  loc_004AB4F0: mov ecx, var_C0
  loc_004AB4F6: push ecx
  loc_004AB4F7: call [eax+00000030h]
  loc_004AB4FA: fnclex
  loc_004AB4FC: mov var_C4, eax
  loc_004AB502: cmp var_C4, 00000000h
  loc_004AB509: jge 004AB52Eh
  loc_004AB50B: push 00000030h
  loc_004AB50D: push 0041C520h
  loc_004AB512: mov edx, var_C0
  loc_004AB518: push edx
  loc_004AB519: mov eax, var_C4
  loc_004AB51F: push eax
  loc_004AB520: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AB526: mov var_11C, eax
  loc_004AB52C: jmp 004AB538h
  loc_004AB52E: mov var_11C, 00000000h
  loc_004AB538: mov ecx, var_30
  loc_004AB53B: mov var_C8, ecx
  loc_004AB541: mov edx, arg_8
  loc_004AB544: mov eax, [edx]
  loc_004AB546: mov var_8C, eax
  loc_004AB54C: mov var_94, 00000003h
  loc_004AB556: mov eax, 00000010h
  loc_004AB55B: call 0040C690h ; __vbaChkstk
  loc_004AB560: mov ecx, esp
  loc_004AB562: mov edx, var_94
  loc_004AB568: mov [ecx], edx
  loc_004AB56A: mov eax, var_90
  loc_004AB570: mov [ecx+00000004h], eax
  loc_004AB573: mov edx, var_8C
  loc_004AB579: mov [ecx+00000008h], edx
  loc_004AB57C: mov eax, var_88
  loc_004AB582: mov [ecx+0000000Ch], eax
  loc_004AB585: mov ecx, var_C8
  loc_004AB58B: mov edx, [ecx]
  loc_004AB58D: mov eax, var_C8
  loc_004AB593: push eax
  loc_004AB594: call [edx+0000002Ch]
  loc_004AB597: fnclex
  loc_004AB599: mov var_CC, eax
  loc_004AB59F: cmp var_CC, 00000000h
  loc_004AB5A6: jge 004AB5CBh
  loc_004AB5A8: push 0000002Ch
  loc_004AB5AA: push 0041C530h
  loc_004AB5AF: mov ecx, var_C8
  loc_004AB5B5: push ecx
  loc_004AB5B6: mov edx, var_CC
  loc_004AB5BC: push edx
  loc_004AB5BD: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AB5C3: mov var_120, eax
  loc_004AB5C9: jmp 004AB5D5h
  loc_004AB5CB: mov var_120, 00000000h
  loc_004AB5D5: lea eax, var_30
  loc_004AB5D8: push eax
  loc_004AB5D9: lea ecx, var_2C
  loc_004AB5DC: push ecx
  loc_004AB5DD: push 00000002h
  loc_004AB5DF: call [00401058h] ; __vbaFreeObjList
  loc_004AB5E5: add esp, 0000000Ch
  loc_004AB5E8: mov var_4, 0000001Fh
  loc_004AB5EF: mov var_4C, 80020004h
  loc_004AB5F6: mov var_54, 0000000Ah
  loc_004AB5FD: mov var_3C, 80020004h
  loc_004AB604: mov var_44, 0000000Ah
  loc_004AB60B: lea ecx, var_44
  loc_004AB60E: call [00401310h] ; __vbaFreeVarg
  loc_004AB614: lea edx, var_2C
  loc_004AB617: push edx
  loc_004AB618: push FFFFFFFFh
  loc_004AB61A: lea eax, var_54
  loc_004AB61D: push eax
  loc_004AB61E: lea ecx, var_44
  loc_004AB621: push ecx
  loc_004AB622: mov edx, var_D4
  loc_004AB628: mov eax, [edx]
  loc_004AB62A: mov ecx, var_D4
  loc_004AB630: push ecx
  loc_004AB631: call [eax+00000044h]
  loc_004AB634: fnclex
  loc_004AB636: mov var_BC, eax
  loc_004AB63C: cmp var_BC, 00000000h
  loc_004AB643: jge 004AB668h
  loc_004AB645: push 00000044h
  loc_004AB647: push 0041C3F0h
  loc_004AB64C: mov edx, var_D4
  loc_004AB652: push edx
  loc_004AB653: mov eax, var_BC
  loc_004AB659: push eax
  loc_004AB65A: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AB660: mov var_124, eax
  loc_004AB666: jmp 004AB672h
  loc_004AB668: mov var_124, 00000000h
  loc_004AB672: lea ecx, var_2C
  loc_004AB675: call [004013ACh] ; __vbaFreeObj
  loc_004AB67B: lea ecx, var_54
  loc_004AB67E: push ecx
  loc_004AB67F: lea edx, var_44
  loc_004AB682: push edx
  loc_004AB683: push 00000002h
  loc_004AB685: call [0040104Ch] ; __vbaFreeVarList
  loc_004AB68B: add esp, 0000000Ch
  loc_004AB68E: mov var_4, 00000021h
  loc_004AB695: push 00000000h
  loc_004AB697: lea eax, var_D4
  loc_004AB69D: push eax
  loc_004AB69E: call [00401108h] ; __vbaObjSetAddref
  loc_004AB6A4: jmp 004AB8A6h
  loc_004AB6A9: mov var_4, 00000026h
  loc_004AB6B0: mov edx, 0041E7F0h ; "sp_RestartaVendaRodada"
  loc_004AB6B5: lea ecx, var_28
  loc_004AB6B8: call [004012B8h] ; __vbaStrCopy
  loc_004AB6BE: mov edx, 00418534h ; "qryBINGO"
  loc_004AB6C3: lea ecx, var_24
  loc_004AB6C6: call [004012B8h] ; __vbaStrCopy
  loc_004AB6CC: lea ecx, var_28
  loc_004AB6CF: push ecx
  loc_004AB6D0: lea edx, var_24
  loc_004AB6D3: push edx
  loc_004AB6D4: call 004D89D0h
  loc_004AB6D9: mov var_D8, eax
  loc_004AB6DF: lea eax, var_28
  loc_004AB6E2: push eax
  loc_004AB6E3: lea ecx, var_24
  loc_004AB6E6: push ecx
  loc_004AB6E7: push 00000002h
  loc_004AB6E9: call [004012C8h] ; __vbaFreeStrList
  loc_004AB6EF: add esp, 0000000Ch
  loc_004AB6F2: mov edx, var_D8
  loc_004AB6F8: mov var_128, edx
  loc_004AB6FE: cmp var_128, 00000003h
  loc_004AB705: jz 004AB72Bh
  loc_004AB707: cmp var_128, 00000004h
  loc_004AB70E: jz 004AB886h
  loc_004AB714: cmp var_128, 00000005h
  loc_004AB71B: jz 004AB897h
  loc_004AB721: jmp 004AB8A6h
  loc_004AB726: jmp 004AB8A6h
  loc_004AB72B: mov var_4, 00000028h
  loc_004AB732: call [004012DCh] ; rtcErrObj
  loc_004AB738: push eax
  loc_004AB739: lea eax, var_30
  loc_004AB73C: push eax
  loc_004AB73D: call [004010FCh] ; __vbaObjSet
  loc_004AB743: mov var_C4, eax
  loc_004AB749: mov var_6C, 80020004h
  loc_004AB750: mov var_74, 0000000Ah
  loc_004AB757: mov var_5C, 80020004h
  loc_004AB75E: mov var_64, 0000000Ah
  loc_004AB765: mov var_4C, 80020004h
  loc_004AB76C: mov var_54, 0000000Ah
  loc_004AB773: mov var_3C, 80020004h
  loc_004AB77A: mov var_44, 0000000Ah
  loc_004AB781: call [004012DCh] ; rtcErrObj
  loc_004AB787: push eax
  loc_004AB788: lea ecx, var_2C
  loc_004AB78B: push ecx
  loc_004AB78C: call [004010FCh] ; __vbaObjSet
  loc_004AB792: mov var_BC, eax
  loc_004AB798: lea edx, var_B8
  loc_004AB79E: push edx
  loc_004AB79F: mov eax, var_BC
  loc_004AB7A5: mov ecx, [eax]
  loc_004AB7A7: mov edx, var_BC
  loc_004AB7AD: push edx
  loc_004AB7AE: call [ecx+0000001Ch]
  loc_004AB7B1: fnclex
  loc_004AB7B3: mov var_C0, eax
  loc_004AB7B9: cmp var_C0, 00000000h
  loc_004AB7C0: jge 004AB7E5h
  loc_004AB7C2: push 0000001Ch
  loc_004AB7C4: push 004188D4h
  loc_004AB7C9: mov eax, var_BC
  loc_004AB7CF: push eax
  loc_004AB7D0: mov ecx, var_C0
  loc_004AB7D6: push ecx
  loc_004AB7D7: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AB7DD: mov var_12C, eax
  loc_004AB7E3: jmp 004AB7EFh
  loc_004AB7E5: mov var_12C, 00000000h
  loc_004AB7EF: lea edx, var_74
  loc_004AB7F2: push edx
  loc_004AB7F3: lea eax, var_64
  loc_004AB7F6: push eax
  loc_004AB7F7: lea ecx, var_54
  loc_004AB7FA: push ecx
  loc_004AB7FB: lea edx, var_44
  loc_004AB7FE: push edx
  loc_004AB7FF: mov eax, var_B8
  loc_004AB805: push eax
  loc_004AB806: mov ecx, var_C4
  loc_004AB80C: mov edx, [ecx]
  loc_004AB80E: mov eax, var_C4
  loc_004AB814: push eax
  loc_004AB815: call [edx+00000044h]
  loc_004AB818: fnclex
  loc_004AB81A: mov var_C8, eax
  loc_004AB820: cmp var_C8, 00000000h
  loc_004AB827: jge 004AB84Ch
  loc_004AB829: push 00000044h
  loc_004AB82B: push 004188D4h
  loc_004AB830: mov ecx, var_C4
  loc_004AB836: push ecx
  loc_004AB837: mov edx, var_C8
  loc_004AB83D: push edx
  loc_004AB83E: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AB844: mov var_130, eax
  loc_004AB84A: jmp 004AB856h
  loc_004AB84C: mov var_130, 00000000h
  loc_004AB856: lea eax, var_30
  loc_004AB859: push eax
  loc_004AB85A: lea ecx, var_2C
  loc_004AB85D: push ecx
  loc_004AB85E: push 00000002h
  loc_004AB860: call [00401058h] ; __vbaFreeObjList
  loc_004AB866: add esp, 0000000Ch
  loc_004AB869: lea edx, var_74
  loc_004AB86C: push edx
  loc_004AB86D: lea eax, var_64
  loc_004AB870: push eax
  loc_004AB871: lea ecx, var_54
  loc_004AB874: push ecx
  loc_004AB875: lea edx, var_44
  loc_004AB878: push edx
  loc_004AB879: push 00000004h
  loc_004AB87B: call [0040104Ch] ; __vbaFreeVarList
  loc_004AB881: add esp, 00000014h
  loc_004AB884: jmp 004AB8A6h
  loc_004AB886: mov var_4, 0000002Ah
  loc_004AB88D: push FFFFFFFEh
  loc_004AB88F: call [0040107Ch] ; __vbaResume
  loc_004AB895: jmp 004AB8A6h
  loc_004AB897: mov var_4, 0000002Ch
  loc_004AB89E: push FFFFFFFFh
  loc_004AB8A0: call [0040107Ch] ; __vbaResume
  loc_004AB8A6: call [004010E0h] ; __vbaExitProc
  loc_004AB8AC: push 004AB913h
  loc_004AB8B1: jmp 004AB8F9h
  loc_004AB8B3: lea eax, var_28
  loc_004AB8B6: push eax
  loc_004AB8B7: lea ecx, var_24
  loc_004AB8BA: push ecx
  loc_004AB8BB: push 00000002h
  loc_004AB8BD: call [004012C8h] ; __vbaFreeStrList
  loc_004AB8C3: add esp, 0000000Ch
  loc_004AB8C6: lea edx, var_34
  loc_004AB8C9: push edx
  loc_004AB8CA: lea eax, var_30
  loc_004AB8CD: push eax
  loc_004AB8CE: lea ecx, var_2C
  loc_004AB8D1: push ecx
  loc_004AB8D2: push 00000003h
  loc_004AB8D4: call [00401058h] ; __vbaFreeObjList
  loc_004AB8DA: add esp, 00000010h
  loc_004AB8DD: lea edx, var_74
  loc_004AB8E0: push edx
  loc_004AB8E1: lea eax, var_64
  loc_004AB8E4: push eax
  loc_004AB8E5: lea ecx, var_54
  loc_004AB8E8: push ecx
  loc_004AB8E9: lea edx, var_44
  loc_004AB8EC: push edx
  loc_004AB8ED: push 00000004h
  loc_004AB8EF: call [0040104Ch] ; __vbaFreeVarList
  loc_004AB8F5: add esp, 00000014h
  loc_004AB8F8: ret
  loc_004AB8F9: lea eax, var_D4
  loc_004AB8FF: push eax
  loc_004AB900: lea ecx, var_D0
  loc_004AB906: push ecx
  loc_004AB907: push 00000002h
  loc_004AB909: call [00401058h] ; __vbaFreeObjList
  loc_004AB90F: add esp, 0000000Ch
  loc_004AB912: ret
  loc_004AB913: mov ecx, var_20
  loc_004AB916: mov fs:[00000000h], ecx
  loc_004AB91D: pop edi
  loc_004AB91E: pop esi
  loc_004AB91F: pop ebx
  loc_004AB920: mov esp, ebp
  loc_004AB922: pop ebp
  loc_004AB923: retn 0004h
End Sub

Private Sub Proc_11_14_4AB930() '4AB930
  loc_004AB930: push ebp
  loc_004AB931: mov ebp, esp
  loc_004AB933: sub esp, 00000018h
  loc_004AB936: push 0040C696h ; __vbaExceptHandler
  loc_004AB93B: mov eax, fs:[00000000h]
  loc_004AB941: push eax
  loc_004AB942: mov fs:[00000000h], esp
  loc_004AB949: mov eax, 00000110h
  loc_004AB94E: call 0040C690h ; __vbaChkstk
  loc_004AB953: push ebx
  loc_004AB954: push esi
  loc_004AB955: push edi
  loc_004AB956: mov var_18, esp
  loc_004AB959: mov var_14, 00406A18h
  loc_004AB960: mov var_10, 00000000h
  loc_004AB967: mov var_C, 00000000h
  loc_004AB96E: mov var_4, 00000001h
  loc_004AB975: mov var_4, 00000002h
  loc_004AB97C: push 00000001h
  loc_004AB97E: call [004010F8h] ; __vbaOnError
  loc_004AB984: mov var_4, 00000005h
  loc_004AB98B: push 00000000h
  loc_004AB98D: mov eax, [004DC138h]
  loc_004AB992: mov ecx, [eax+00000074h]
  loc_004AB995: push ecx
  loc_004AB996: call [00401200h] ; __vbaObjIs
  loc_004AB99C: movsx edx, ax
  loc_004AB99F: test edx, edx
  loc_004AB9A1: jz 004ABE0Ch
  loc_004AB9A7: mov var_4, 00000007h
  loc_004AB9AE: push 0041C3E0h
  loc_004AB9B3: call [004011ECh] ; __vbaNew
  loc_004AB9B9: push eax
  loc_004AB9BA: lea eax, var_2C
  loc_004AB9BD: push eax
  loc_004AB9BE: call [004010FCh] ; __vbaObjSet
  loc_004AB9C4: push eax
  loc_004AB9C5: mov ecx, [004DC138h]
  loc_004AB9CB: add ecx, 00000074h
  loc_004AB9CE: push ecx
  loc_004AB9CF: call [00401108h] ; __vbaObjSetAddref
  loc_004AB9D5: lea ecx, var_2C
  loc_004AB9D8: call [004013ACh] ; __vbaFreeObj
  loc_004AB9DE: mov var_4, 00000009h
  loc_004AB9E5: mov edx, [004DC138h]
  loc_004AB9EB: mov eax, [edx+00000074h]
  loc_004AB9EE: push eax
  loc_004AB9EF: lea ecx, var_D0
  loc_004AB9F5: push ecx
  loc_004AB9F6: call [00401108h] ; __vbaObjSetAddref
  loc_004AB9FC: mov var_4, 0000000Bh
  loc_004ABA03: cmp [004DC0A8h], 00000000h
  loc_004ABA0A: jnz 004ABA28h
  loc_004ABA0C: push 004DC0A8h
  loc_004ABA11: push 00419654h
  loc_004ABA16: call [0040129Ch] ; __vbaNew2
  loc_004ABA1C: mov var_F4, 004DC0A8h
  loc_004ABA26: jmp 004ABA32h
  loc_004ABA28: mov var_F4, 004DC0A8h
  loc_004ABA32: mov edx, var_F4
  loc_004ABA38: mov eax, [edx]
  loc_004ABA3A: mov var_7C, eax
  loc_004ABA3D: mov var_84, 00000009h
  loc_004ABA47: mov eax, 00000010h
  loc_004ABA4C: call 0040C690h ; __vbaChkstk
  loc_004ABA51: mov ecx, esp
  loc_004ABA53: mov edx, var_84
  loc_004ABA59: mov [ecx], edx
  loc_004ABA5B: mov eax, var_80
  loc_004ABA5E: mov [ecx+00000004h], eax
  loc_004ABA61: mov edx, var_7C
  loc_004ABA64: mov [ecx+00000008h], edx
  loc_004ABA67: mov eax, var_78
  loc_004ABA6A: mov [ecx+0000000Ch], eax
  loc_004ABA6D: mov ecx, var_D0
  loc_004ABA73: mov edx, [ecx]
  loc_004ABA75: mov eax, var_D0
  loc_004ABA7B: push eax
  loc_004ABA7C: call [edx+00000028h]
  loc_004ABA7F: fnclex
  loc_004ABA81: mov var_BC, eax
  loc_004ABA87: cmp var_BC, 00000000h
  loc_004ABA8E: jge 004ABAB3h
  loc_004ABA90: push 00000028h
  loc_004ABA92: push 0041C3F0h
  loc_004ABA97: mov ecx, var_D0
  loc_004ABA9D: push ecx
  loc_004ABA9E: mov edx, var_BC
  loc_004ABAA4: push edx
  loc_004ABAA5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ABAAB: mov var_F8, eax
  loc_004ABAB1: jmp 004ABABDh
  loc_004ABAB3: mov var_F8, 00000000h
  loc_004ABABD: mov var_4, 0000000Dh
  loc_004ABAC4: push 00000004h
  loc_004ABAC6: mov eax, var_D0
  loc_004ABACC: mov ecx, [eax]
  loc_004ABACE: mov edx, var_D0
  loc_004ABAD4: push edx
  loc_004ABAD5: call [ecx+00000050h]
  loc_004ABAD8: fnclex
  loc_004ABADA: mov var_BC, eax
  loc_004ABAE0: cmp var_BC, 00000000h
  loc_004ABAE7: jge 004ABB0Ch
  loc_004ABAE9: push 00000050h
  loc_004ABAEB: push 0041C3F0h
  loc_004ABAF0: mov eax, var_D0
  loc_004ABAF6: push eax
  loc_004ABAF7: mov ecx, var_BC
  loc_004ABAFD: push ecx
  loc_004ABAFE: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ABB04: mov var_FC, eax
  loc_004ABB0A: jmp 004ABB16h
  loc_004ABB0C: mov var_FC, 00000000h
  loc_004ABB16: mov var_4, 0000000Fh
  loc_004ABB1D: push 0041E444h ; "sp_AtuTempoRodada"
  loc_004ABB22: mov edx, var_D0
  loc_004ABB28: mov eax, [edx]
  loc_004ABB2A: mov ecx, var_D0
  loc_004ABB30: push ecx
  loc_004ABB31: call [eax+00000030h]
  loc_004ABB34: fnclex
  loc_004ABB36: mov var_BC, eax
  loc_004ABB3C: cmp var_BC, 00000000h
  loc_004ABB43: jge 004ABB68h
  loc_004ABB45: push 00000030h
  loc_004ABB47: push 0041C3F0h
  loc_004ABB4C: mov edx, var_D0
  loc_004ABB52: push edx
  loc_004ABB53: mov eax, var_BC
  loc_004ABB59: push eax
  loc_004ABB5A: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ABB60: mov var_100, eax
  loc_004ABB66: jmp 004ABB72h
  loc_004ABB68: mov var_100, 00000000h
  loc_004ABB72: mov var_4, 00000011h
  loc_004ABB79: lea ecx, var_30
  loc_004ABB7C: push ecx
  loc_004ABB7D: mov edx, var_D0
  loc_004ABB83: mov eax, [edx]
  loc_004ABB85: mov ecx, var_D0
  loc_004ABB8B: push ecx
  loc_004ABB8C: call [eax+0000004Ch]
  loc_004ABB8F: fnclex
  loc_004ABB91: mov var_C0, eax
  loc_004ABB97: cmp var_C0, 00000000h
  loc_004ABB9E: jge 004ABBC3h
  loc_004ABBA0: push 0000004Ch
  loc_004ABBA2: push 0041C3F0h
  loc_004ABBA7: mov edx, var_D0
  loc_004ABBAD: push edx
  loc_004ABBAE: mov eax, var_C0
  loc_004ABBB4: push eax
  loc_004ABBB5: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ABBBB: mov var_104, eax
  loc_004ABBC1: jmp 004ABBCDh
  loc_004ABBC3: mov var_104, 00000000h
  loc_004ABBCD: mov ecx, var_30
  loc_004ABBD0: mov var_C4, ecx
  loc_004ABBD6: mov edx, arg_8
  loc_004ABBD9: mov eax, [edx]
  loc_004ABBDB: mov var_7C, eax
  loc_004ABBDE: mov var_84, 00000003h
  loc_004ABBE8: lea ecx, var_2C
  loc_004ABBEB: push ecx
  loc_004ABBEC: mov eax, 00000010h
  loc_004ABBF1: call 0040C690h ; __vbaChkstk
  loc_004ABBF6: mov edx, esp
  loc_004ABBF8: mov eax, var_84
  loc_004ABBFE: mov [edx], eax
  loc_004ABC00: mov ecx, var_80
  loc_004ABC03: mov [edx+00000004h], ecx
  loc_004ABC06: mov eax, var_7C
  loc_004ABC09: mov [edx+00000008h], eax
  loc_004ABC0C: mov ecx, var_78
  loc_004ABC0F: mov [edx+0000000Ch], ecx
  loc_004ABC12: push 00000004h
  loc_004ABC14: push 00000001h
  loc_004ABC16: push 00000003h
  loc_004ABC18: push 0041D8B8h ; "ID_Rodada"
  loc_004ABC1D: mov edx, var_D0
  loc_004ABC23: mov eax, [edx]
  loc_004ABC25: mov ecx, var_D0
  loc_004ABC2B: push ecx
  loc_004ABC2C: call [eax+00000048h]
  loc_004ABC2F: fnclex
  loc_004ABC31: mov var_BC, eax
  loc_004ABC37: cmp var_BC, 00000000h
  loc_004ABC3E: jge 004ABC63h
  loc_004ABC40: push 00000048h
  loc_004ABC42: push 0041C3F0h
  loc_004ABC47: mov edx, var_D0
  loc_004ABC4D: push edx
  loc_004ABC4E: mov eax, var_BC
  loc_004ABC54: push eax
  loc_004ABC55: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ABC5B: mov var_108, eax
  loc_004ABC61: jmp 004ABC6Dh
  loc_004ABC63: mov var_108, 00000000h
  loc_004ABC6D: mov ecx, var_2C
  loc_004ABC70: mov var_F0, ecx
  loc_004ABC76: mov var_2C, 00000000h
  loc_004ABC7D: mov edx, var_F0
  loc_004ABC83: push edx
  loc_004ABC84: lea eax, var_34
  loc_004ABC87: push eax
  loc_004ABC88: call [004010FCh] ; __vbaObjSet
  loc_004ABC8E: push eax
  loc_004ABC8F: mov ecx, var_C4
  loc_004ABC95: mov edx, [ecx]
  loc_004ABC97: mov eax, var_C4
  loc_004ABC9D: push eax
  loc_004ABC9E: call [edx+00000028h]
  loc_004ABCA1: fnclex
  loc_004ABCA3: mov var_C8, eax
  loc_004ABCA9: cmp var_C8, 00000000h
  loc_004ABCB0: jge 004ABCD5h
  loc_004ABCB2: push 00000028h
  loc_004ABCB4: push 0041C510h
  loc_004ABCB9: mov ecx, var_C4
  loc_004ABCBF: push ecx
  loc_004ABCC0: mov edx, var_C8
  loc_004ABCC6: push edx
  loc_004ABCC7: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ABCCD: mov var_10C, eax
  loc_004ABCD3: jmp 004ABCDFh
  loc_004ABCD5: mov var_10C, 00000000h
  loc_004ABCDF: lea eax, var_30
  loc_004ABCE2: push eax
  loc_004ABCE3: lea ecx, var_34
  loc_004ABCE6: push ecx
  loc_004ABCE7: push 00000002h
  loc_004ABCE9: call [00401058h] ; __vbaFreeObjList
  loc_004ABCEF: add esp, 0000000Ch
  loc_004ABCF2: mov var_4, 00000013h
  loc_004ABCF9: push FFFFFFFFh
  loc_004ABCFB: mov edx, var_D0
  loc_004ABD01: mov eax, [edx]
  loc_004ABD03: mov ecx, var_D0
  loc_004ABD09: push ecx
  loc_004ABD0A: call [eax+00000040h]
  loc_004ABD0D: fnclex
  loc_004ABD0F: mov var_BC, eax
  loc_004ABD15: cmp var_BC, 00000000h
  loc_004ABD1C: jge 004ABD41h
  loc_004ABD1E: push 00000040h
  loc_004ABD20: push 0041C3F0h
  loc_004ABD25: mov edx, var_D0
  loc_004ABD2B: push edx
  loc_004ABD2C: mov eax, var_BC
  loc_004ABD32: push eax
  loc_004ABD33: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ABD39: mov var_110, eax
  loc_004ABD3F: jmp 004ABD4Bh
  loc_004ABD41: mov var_110, 00000000h
  loc_004ABD4B: mov var_4, 00000015h
  loc_004ABD52: mov var_4C, 80020004h
  loc_004ABD59: mov var_54, 0000000Ah
  loc_004ABD60: mov var_3C, 80020004h
  loc_004ABD67: mov var_44, 0000000Ah
  loc_004ABD6E: lea ecx, var_44
  loc_004ABD71: call [00401310h] ; __vbaFreeVarg
  loc_004ABD77: lea ecx, var_2C
  loc_004ABD7A: push ecx
  loc_004ABD7B: push FFFFFFFFh
  loc_004ABD7D: lea edx, var_54
  loc_004ABD80: push edx
  loc_004ABD81: lea eax, var_44
  loc_004ABD84: push eax
  loc_004ABD85: mov ecx, var_D0
  loc_004ABD8B: mov edx, [ecx]
  loc_004ABD8D: mov eax, var_D0
  loc_004ABD93: push eax
  loc_004ABD94: call [edx+00000044h]
  loc_004ABD97: fnclex
  loc_004ABD99: mov var_BC, eax
  loc_004ABD9F: cmp var_BC, 00000000h
  loc_004ABDA6: jge 004ABDCBh
  loc_004ABDA8: push 00000044h
  loc_004ABDAA: push 0041C3F0h
  loc_004ABDAF: mov ecx, var_D0
  loc_004ABDB5: push ecx
  loc_004ABDB6: mov edx, var_BC
  loc_004ABDBC: push edx
  loc_004ABDBD: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ABDC3: mov var_114, eax
  loc_004ABDC9: jmp 004ABDD5h
  loc_004ABDCB: mov var_114, 00000000h
  loc_004ABDD5: lea ecx, var_2C
  loc_004ABDD8: call [004013ACh] ; __vbaFreeObj
  loc_004ABDDE: lea eax, var_54
  loc_004ABDE1: push eax
  loc_004ABDE2: lea ecx, var_44
  loc_004ABDE5: push ecx
  loc_004ABDE6: push 00000002h
  loc_004ABDE8: call [0040104Ch] ; __vbaFreeVarList
  loc_004ABDEE: add esp, 0000000Ch
  loc_004ABDF1: mov var_4, 00000017h
  loc_004ABDF8: push 00000000h
  loc_004ABDFA: lea edx, var_D0
  loc_004ABE00: push edx
  loc_004ABE01: call [00401108h] ; __vbaObjSetAddref
  loc_004ABE07: jmp 004AC084h
  loc_004ABE0C: mov var_4, 0000001Bh
  loc_004ABE13: mov eax, [004DC138h]
  loc_004ABE18: mov ecx, [eax+00000074h]
  loc_004ABE1B: push ecx
  loc_004ABE1C: lea edx, var_D4
  loc_004ABE22: push edx
  loc_004ABE23: call [00401108h] ; __vbaObjSetAddref
  loc_004ABE29: mov var_4, 0000001Dh
  loc_004ABE30: lea eax, var_2C
  loc_004ABE33: push eax
  loc_004ABE34: mov ecx, var_D4
  loc_004ABE3A: mov edx, [ecx]
  loc_004ABE3C: mov eax, var_D4
  loc_004ABE42: push eax
  loc_004ABE43: call [edx+0000004Ch]
  loc_004ABE46: fnclex
  loc_004ABE48: mov var_BC, eax
  loc_004ABE4E: cmp var_BC, 00000000h
  loc_004ABE55: jge 004ABE7Ah
  loc_004ABE57: push 0000004Ch
  loc_004ABE59: push 0041C3F0h
  loc_004ABE5E: mov ecx, var_D4
  loc_004ABE64: push ecx
  loc_004ABE65: mov edx, var_BC
  loc_004ABE6B: push edx
  loc_004ABE6C: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ABE72: mov var_118, eax
  loc_004ABE78: jmp 004ABE84h
  loc_004ABE7A: mov var_118, 00000000h
  loc_004ABE84: mov eax, var_2C
  loc_004ABE87: mov var_C0, eax
  loc_004ABE8D: mov var_7C, 0041D8B8h ; "ID_Rodada"
  loc_004ABE94: mov var_84, 00000008h
  loc_004ABE9E: lea ecx, var_30
  loc_004ABEA1: push ecx
  loc_004ABEA2: mov eax, 00000010h
  loc_004ABEA7: call 0040C690h ; __vbaChkstk
  loc_004ABEAC: mov edx, esp
  loc_004ABEAE: mov eax, var_84
  loc_004ABEB4: mov [edx], eax
  loc_004ABEB6: mov ecx, var_80
  loc_004ABEB9: mov [edx+00000004h], ecx
  loc_004ABEBC: mov eax, var_7C
  loc_004ABEBF: mov [edx+00000008h], eax
  loc_004ABEC2: mov ecx, var_78
  loc_004ABEC5: mov [edx+0000000Ch], ecx
  loc_004ABEC8: mov edx, var_C0
  loc_004ABECE: mov eax, [edx]
  loc_004ABED0: mov ecx, var_C0
  loc_004ABED6: push ecx
  loc_004ABED7: call [eax+00000030h]
  loc_004ABEDA: fnclex
  loc_004ABEDC: mov var_C4, eax
  loc_004ABEE2: cmp var_C4, 00000000h
  loc_004ABEE9: jge 004ABF0Eh
  loc_004ABEEB: push 00000030h
  loc_004ABEED: push 0041C520h
  loc_004ABEF2: mov edx, var_C0
  loc_004ABEF8: push edx
  loc_004ABEF9: mov eax, var_C4
  loc_004ABEFF: push eax
  loc_004ABF00: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ABF06: mov var_11C, eax
  loc_004ABF0C: jmp 004ABF18h
  loc_004ABF0E: mov var_11C, 00000000h
  loc_004ABF18: mov ecx, var_30
  loc_004ABF1B: mov var_C8, ecx
  loc_004ABF21: mov edx, arg_8
  loc_004ABF24: mov eax, [edx]
  loc_004ABF26: mov var_8C, eax
  loc_004ABF2C: mov var_94, 00000003h
  loc_004ABF36: mov eax, 00000010h
  loc_004ABF3B: call 0040C690h ; __vbaChkstk
  loc_004ABF40: mov ecx, esp
  loc_004ABF42: mov edx, var_94
  loc_004ABF48: mov [ecx], edx
  loc_004ABF4A: mov eax, var_90
  loc_004ABF50: mov [ecx+00000004h], eax
  loc_004ABF53: mov edx, var_8C
  loc_004ABF59: mov [ecx+00000008h], edx
  loc_004ABF5C: mov eax, var_88
  loc_004ABF62: mov [ecx+0000000Ch], eax
  loc_004ABF65: mov ecx, var_C8
  loc_004ABF6B: mov edx, [ecx]
  loc_004ABF6D: mov eax, var_C8
  loc_004ABF73: push eax
  loc_004ABF74: call [edx+0000002Ch]
  loc_004ABF77: fnclex
  loc_004ABF79: mov var_CC, eax
  loc_004ABF7F: cmp var_CC, 00000000h
  loc_004ABF86: jge 004ABFABh
  loc_004ABF88: push 0000002Ch
  loc_004ABF8A: push 0041C530h
  loc_004ABF8F: mov ecx, var_C8
  loc_004ABF95: push ecx
  loc_004ABF96: mov edx, var_CC
  loc_004ABF9C: push edx
  loc_004ABF9D: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ABFA3: mov var_120, eax
  loc_004ABFA9: jmp 004ABFB5h
  loc_004ABFAB: mov var_120, 00000000h
  loc_004ABFB5: lea eax, var_30
  loc_004ABFB8: push eax
  loc_004ABFB9: lea ecx, var_2C
  loc_004ABFBC: push ecx
  loc_004ABFBD: push 00000002h
  loc_004ABFBF: call [00401058h] ; __vbaFreeObjList
  loc_004ABFC5: add esp, 0000000Ch
  loc_004ABFC8: mov var_4, 0000001Fh
  loc_004ABFCF: mov var_4C, 80020004h
  loc_004ABFD6: mov var_54, 0000000Ah
  loc_004ABFDD: mov var_3C, 80020004h
  loc_004ABFE4: mov var_44, 0000000Ah
  loc_004ABFEB: lea ecx, var_44
  loc_004ABFEE: call [00401310h] ; __vbaFreeVarg
  loc_004ABFF4: lea edx, var_2C
  loc_004ABFF7: push edx
  loc_004ABFF8: push FFFFFFFFh
  loc_004ABFFA: lea eax, var_54
  loc_004ABFFD: push eax
  loc_004ABFFE: lea ecx, var_44
  loc_004AC001: push ecx
  loc_004AC002: mov edx, var_D4
  loc_004AC008: mov eax, [edx]
  loc_004AC00A: mov ecx, var_D4
  loc_004AC010: push ecx
  loc_004AC011: call [eax+00000044h]
  loc_004AC014: fnclex
  loc_004AC016: mov var_BC, eax
  loc_004AC01C: cmp var_BC, 00000000h
  loc_004AC023: jge 004AC048h
  loc_004AC025: push 00000044h
  loc_004AC027: push 0041C3F0h
  loc_004AC02C: mov edx, var_D4
  loc_004AC032: push edx
  loc_004AC033: mov eax, var_BC
  loc_004AC039: push eax
  loc_004AC03A: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AC040: mov var_124, eax
  loc_004AC046: jmp 004AC052h
  loc_004AC048: mov var_124, 00000000h
  loc_004AC052: lea ecx, var_2C
  loc_004AC055: call [004013ACh] ; __vbaFreeObj
  loc_004AC05B: lea ecx, var_54
  loc_004AC05E: push ecx
  loc_004AC05F: lea edx, var_44
  loc_004AC062: push edx
  loc_004AC063: push 00000002h
  loc_004AC065: call [0040104Ch] ; __vbaFreeVarList
  loc_004AC06B: add esp, 0000000Ch
  loc_004AC06E: mov var_4, 00000021h
  loc_004AC075: push 00000000h
  loc_004AC077: lea eax, var_D4
  loc_004AC07D: push eax
  loc_004AC07E: call [00401108h] ; __vbaObjSetAddref
  loc_004AC084: jmp 004AC286h
  loc_004AC089: mov var_4, 00000026h
  loc_004AC090: mov edx, 0041E444h ; "sp_AtuTempoRodada"
  loc_004AC095: lea ecx, var_28
  loc_004AC098: call [004012B8h] ; __vbaStrCopy
  loc_004AC09E: mov edx, 00418534h ; "qryBINGO"
  loc_004AC0A3: lea ecx, var_24
  loc_004AC0A6: call [004012B8h] ; __vbaStrCopy
  loc_004AC0AC: lea ecx, var_28
  loc_004AC0AF: push ecx
  loc_004AC0B0: lea edx, var_24
  loc_004AC0B3: push edx
  loc_004AC0B4: call 004D89D0h
  loc_004AC0B9: mov var_D8, eax
  loc_004AC0BF: lea eax, var_28
  loc_004AC0C2: push eax
  loc_004AC0C3: lea ecx, var_24
  loc_004AC0C6: push ecx
  loc_004AC0C7: push 00000002h
  loc_004AC0C9: call [004012C8h] ; __vbaFreeStrList
  loc_004AC0CF: add esp, 0000000Ch
  loc_004AC0D2: mov edx, var_D8
  loc_004AC0D8: mov var_128, edx
  loc_004AC0DE: cmp var_128, 00000003h
  loc_004AC0E5: jz 004AC10Bh
  loc_004AC0E7: cmp var_128, 00000004h
  loc_004AC0EE: jz 004AC266h
  loc_004AC0F4: cmp var_128, 00000005h
  loc_004AC0FB: jz 004AC277h
  loc_004AC101: jmp 004AC286h
  loc_004AC106: jmp 004AC286h
  loc_004AC10B: mov var_4, 00000028h
  loc_004AC112: call [004012DCh] ; rtcErrObj
  loc_004AC118: push eax
  loc_004AC119: lea eax, var_30
  loc_004AC11C: push eax
  loc_004AC11D: call [004010FCh] ; __vbaObjSet
  loc_004AC123: mov var_C4, eax
  loc_004AC129: mov var_6C, 80020004h
  loc_004AC130: mov var_74, 0000000Ah
  loc_004AC137: mov var_5C, 80020004h
  loc_004AC13E: mov var_64, 0000000Ah
  loc_004AC145: mov var_4C, 80020004h
  loc_004AC14C: mov var_54, 0000000Ah
  loc_004AC153: mov var_3C, 80020004h
  loc_004AC15A: mov var_44, 0000000Ah
  loc_004AC161: call [004012DCh] ; rtcErrObj
  loc_004AC167: push eax
  loc_004AC168: lea ecx, var_2C
  loc_004AC16B: push ecx
  loc_004AC16C: call [004010FCh] ; __vbaObjSet
  loc_004AC172: mov var_BC, eax
  loc_004AC178: lea edx, var_B8
  loc_004AC17E: push edx
  loc_004AC17F: mov eax, var_BC
  loc_004AC185: mov ecx, [eax]
  loc_004AC187: mov edx, var_BC
  loc_004AC18D: push edx
  loc_004AC18E: call [ecx+0000001Ch]
  loc_004AC191: fnclex
  loc_004AC193: mov var_C0, eax
  loc_004AC199: cmp var_C0, 00000000h
  loc_004AC1A0: jge 004AC1C5h
  loc_004AC1A2: push 0000001Ch
  loc_004AC1A4: push 004188D4h
  loc_004AC1A9: mov eax, var_BC
  loc_004AC1AF: push eax
  loc_004AC1B0: mov ecx, var_C0
  loc_004AC1B6: push ecx
  loc_004AC1B7: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AC1BD: mov var_12C, eax
  loc_004AC1C3: jmp 004AC1CFh
  loc_004AC1C5: mov var_12C, 00000000h
  loc_004AC1CF: lea edx, var_74
  loc_004AC1D2: push edx
  loc_004AC1D3: lea eax, var_64
  loc_004AC1D6: push eax
  loc_004AC1D7: lea ecx, var_54
  loc_004AC1DA: push ecx
  loc_004AC1DB: lea edx, var_44
  loc_004AC1DE: push edx
  loc_004AC1DF: mov eax, var_B8
  loc_004AC1E5: push eax
  loc_004AC1E6: mov ecx, var_C4
  loc_004AC1EC: mov edx, [ecx]
  loc_004AC1EE: mov eax, var_C4
  loc_004AC1F4: push eax
  loc_004AC1F5: call [edx+00000044h]
  loc_004AC1F8: fnclex
  loc_004AC1FA: mov var_C8, eax
  loc_004AC200: cmp var_C8, 00000000h
  loc_004AC207: jge 004AC22Ch
  loc_004AC209: push 00000044h
  loc_004AC20B: push 004188D4h
  loc_004AC210: mov ecx, var_C4
  loc_004AC216: push ecx
  loc_004AC217: mov edx, var_C8
  loc_004AC21D: push edx
  loc_004AC21E: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AC224: mov var_130, eax
  loc_004AC22A: jmp 004AC236h
  loc_004AC22C: mov var_130, 00000000h
  loc_004AC236: lea eax, var_30
  loc_004AC239: push eax
  loc_004AC23A: lea ecx, var_2C
  loc_004AC23D: push ecx
  loc_004AC23E: push 00000002h
  loc_004AC240: call [00401058h] ; __vbaFreeObjList
  loc_004AC246: add esp, 0000000Ch
  loc_004AC249: lea edx, var_74
  loc_004AC24C: push edx
  loc_004AC24D: lea eax, var_64
  loc_004AC250: push eax
  loc_004AC251: lea ecx, var_54
  loc_004AC254: push ecx
  loc_004AC255: lea edx, var_44
  loc_004AC258: push edx
  loc_004AC259: push 00000004h
  loc_004AC25B: call [0040104Ch] ; __vbaFreeVarList
  loc_004AC261: add esp, 00000014h
  loc_004AC264: jmp 004AC286h
  loc_004AC266: mov var_4, 0000002Ah
  loc_004AC26D: push FFFFFFFEh
  loc_004AC26F: call [0040107Ch] ; __vbaResume
  loc_004AC275: jmp 004AC286h
  loc_004AC277: mov var_4, 0000002Ch
  loc_004AC27E: push FFFFFFFFh
  loc_004AC280: call [0040107Ch] ; __vbaResume
  loc_004AC286: call [004010E0h] ; __vbaExitProc
  loc_004AC28C: push 004AC2F3h
  loc_004AC291: jmp 004AC2D9h
  loc_004AC293: lea eax, var_28
  loc_004AC296: push eax
  loc_004AC297: lea ecx, var_24
  loc_004AC29A: push ecx
  loc_004AC29B: push 00000002h
  loc_004AC29D: call [004012C8h] ; __vbaFreeStrList
  loc_004AC2A3: add esp, 0000000Ch
  loc_004AC2A6: lea edx, var_34
  loc_004AC2A9: push edx
  loc_004AC2AA: lea eax, var_30
  loc_004AC2AD: push eax
  loc_004AC2AE: lea ecx, var_2C
  loc_004AC2B1: push ecx
  loc_004AC2B2: push 00000003h
  loc_004AC2B4: call [00401058h] ; __vbaFreeObjList
  loc_004AC2BA: add esp, 00000010h
  loc_004AC2BD: lea edx, var_74
  loc_004AC2C0: push edx
  loc_004AC2C1: lea eax, var_64
  loc_004AC2C4: push eax
  loc_004AC2C5: lea ecx, var_54
  loc_004AC2C8: push ecx
  loc_004AC2C9: lea edx, var_44
  loc_004AC2CC: push edx
  loc_004AC2CD: push 00000004h
  loc_004AC2CF: call [0040104Ch] ; __vbaFreeVarList
  loc_004AC2D5: add esp, 00000014h
  loc_004AC2D8: ret
  loc_004AC2D9: lea eax, var_D4
  loc_004AC2DF: push eax
  loc_004AC2E0: lea ecx, var_D0
  loc_004AC2E6: push ecx
  loc_004AC2E7: push 00000002h
  loc_004AC2E9: call [00401058h] ; __vbaFreeObjList
  loc_004AC2EF: add esp, 0000000Ch
  loc_004AC2F2: ret
  loc_004AC2F3: mov ecx, var_20
  loc_004AC2F6: mov fs:[00000000h], ecx
  loc_004AC2FD: pop edi
  loc_004AC2FE: pop esi
  loc_004AC2FF: pop ebx
  loc_004AC300: mov esp, ebp
  loc_004AC302: pop ebp
  loc_004AC303: retn 0004h
End Sub

Private Sub Proc_11_15_4AC310() '4AC310
  loc_004AC310: push ebp
  loc_004AC311: mov ebp, esp
  loc_004AC313: sub esp, 00000018h
  loc_004AC316: push 0040C696h ; __vbaExceptHandler
  loc_004AC31B: mov eax, fs:[00000000h]
  loc_004AC321: push eax
  loc_004AC322: mov fs:[00000000h], esp
  loc_004AC329: mov eax, 00000104h
  loc_004AC32E: call 0040C690h ; __vbaChkstk
  loc_004AC333: push ebx
  loc_004AC334: push esi
  loc_004AC335: push edi
  loc_004AC336: mov var_18, esp
  loc_004AC339: mov var_14, 00406B68h ; "~"
  loc_004AC340: mov var_10, 00000000h
  loc_004AC347: mov var_C, 00000000h
  loc_004AC34E: mov var_4, 00000001h
  loc_004AC355: mov var_4, 00000002h
  loc_004AC35C: push 00000001h
  loc_004AC35E: call [004010F8h] ; __vbaOnError
  loc_004AC364: mov var_4, 00000006h
  loc_004AC36B: push 00000000h
  loc_004AC36D: mov eax, [004DC138h]
  loc_004AC372: mov ecx, [eax+0000007Ch]
  loc_004AC375: push ecx
  loc_004AC376: call [00401200h] ; __vbaObjIs
  loc_004AC37C: movsx edx, ax
  loc_004AC37F: test edx, edx
  loc_004AC381: jz 004AC922h
  loc_004AC387: mov var_4, 00000008h
  loc_004AC38E: push 0041C3E0h
  loc_004AC393: call [004011ECh] ; __vbaNew
  loc_004AC399: push eax
  loc_004AC39A: lea eax, var_30
  loc_004AC39D: push eax
  loc_004AC39E: call [004010FCh] ; __vbaObjSet
  loc_004AC3A4: push eax
  loc_004AC3A5: mov ecx, [004DC138h]
  loc_004AC3AB: add ecx, 00000078h
  loc_004AC3AE: push ecx
  loc_004AC3AF: call [00401108h] ; __vbaObjSetAddref
  loc_004AC3B5: lea ecx, var_30
  loc_004AC3B8: call [004013ACh] ; __vbaFreeObj
  loc_004AC3BE: mov var_4, 0000000Ah
  loc_004AC3C5: mov edx, [004DC138h]
  loc_004AC3CB: mov eax, [edx+00000078h]
  loc_004AC3CE: push eax
  loc_004AC3CF: lea ecx, var_CC
  loc_004AC3D5: push ecx
  loc_004AC3D6: call [00401108h] ; __vbaObjSetAddref
  loc_004AC3DC: mov var_4, 0000000Ch
  loc_004AC3E3: cmp [004DC0A8h], 00000000h
  loc_004AC3EA: jnz 004AC408h
  loc_004AC3EC: push 004DC0A8h
  loc_004AC3F1: push 00419654h
  loc_004AC3F6: call [0040129Ch] ; __vbaNew2
  loc_004AC3FC: mov var_EC, 004DC0A8h
  loc_004AC406: jmp 004AC412h
  loc_004AC408: mov var_EC, 004DC0A8h
  loc_004AC412: mov edx, var_EC
  loc_004AC418: mov eax, [edx]
  loc_004AC41A: mov var_7C, eax
  loc_004AC41D: mov var_84, 00000009h
  loc_004AC427: mov eax, 00000010h
  loc_004AC42C: call 0040C690h ; __vbaChkstk
  loc_004AC431: mov ecx, esp
  loc_004AC433: mov edx, var_84
  loc_004AC439: mov [ecx], edx
  loc_004AC43B: mov eax, var_80
  loc_004AC43E: mov [ecx+00000004h], eax
  loc_004AC441: mov edx, var_7C
  loc_004AC444: mov [ecx+00000008h], edx
  loc_004AC447: mov eax, var_78
  loc_004AC44A: mov [ecx+0000000Ch], eax
  loc_004AC44D: mov ecx, var_CC
  loc_004AC453: mov edx, [ecx]
  loc_004AC455: mov eax, var_CC
  loc_004AC45B: push eax
  loc_004AC45C: call [edx+00000028h]
  loc_004AC45F: fnclex
  loc_004AC461: mov var_BC, eax
  loc_004AC467: cmp var_BC, 00000000h
  loc_004AC46E: jge 004AC493h
  loc_004AC470: push 00000028h
  loc_004AC472: push 0041C3F0h
  loc_004AC477: mov ecx, var_CC
  loc_004AC47D: push ecx
  loc_004AC47E: mov edx, var_BC
  loc_004AC484: push edx
  loc_004AC485: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AC48B: mov var_F0, eax
  loc_004AC491: jmp 004AC49Dh
  loc_004AC493: mov var_F0, 00000000h
  loc_004AC49D: mov var_4, 0000000Eh
  loc_004AC4A4: push 00000001h
  loc_004AC4A6: mov eax, var_CC
  loc_004AC4AC: mov ecx, [eax]
  loc_004AC4AE: mov edx, var_CC
  loc_004AC4B4: push edx
  loc_004AC4B5: call [ecx+00000050h]
  loc_004AC4B8: fnclex
  loc_004AC4BA: mov var_BC, eax
  loc_004AC4C0: cmp var_BC, 00000000h
  loc_004AC4C7: jge 004AC4ECh
  loc_004AC4C9: push 00000050h
  loc_004AC4CB: push 0041C3F0h
  loc_004AC4D0: mov eax, var_CC
  loc_004AC4D6: push eax
  loc_004AC4D7: mov ecx, var_BC
  loc_004AC4DD: push ecx
  loc_004AC4DE: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AC4E4: mov var_F4, eax
  loc_004AC4EA: jmp 004AC4F6h
  loc_004AC4EC: mov var_F4, 00000000h
  loc_004AC4F6: mov var_4, 00000010h
  loc_004AC4FD: push 0041EA48h ; "Select Top 1 ID_Rodada, Cd_Rodada, Dt_IniRodada, TipoRodada, "
  loc_004AC502: push 0041EAC8h ; " StatusRodada, Vl_Linha, Vl_Bingo, Tempo_Ini_Rodada, Tempo_Fim_Venda "
  loc_004AC507: call [00401084h] ; __vbaStrCat
  loc_004AC50D: mov edx, eax
  loc_004AC50F: lea ecx, var_28
  loc_004AC512: call [00401358h] ; __vbaStrMove
  loc_004AC518: push eax
  loc_004AC519: push 0041EB58h ; "From Rodadas Order By ID_Rodada Desc"
  loc_004AC51E: call [00401084h] ; __vbaStrCat
  loc_004AC524: mov edx, eax
  loc_004AC526: lea ecx, var_2C
  loc_004AC529: call [00401358h] ; __vbaStrMove
  loc_004AC52F: push eax
  loc_004AC530: mov edx, var_CC
  loc_004AC536: mov eax, [edx]
  loc_004AC538: mov ecx, var_CC
  loc_004AC53E: push ecx
  loc_004AC53F: call [eax+00000030h]
  loc_004AC542: fnclex
  loc_004AC544: mov var_BC, eax
  loc_004AC54A: cmp var_BC, 00000000h
  loc_004AC551: jge 004AC576h
  loc_004AC553: push 00000030h
  loc_004AC555: push 0041C3F0h
  loc_004AC55A: mov edx, var_CC
  loc_004AC560: push edx
  loc_004AC561: mov eax, var_BC
  loc_004AC567: push eax
  loc_004AC568: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AC56E: mov var_F8, eax
  loc_004AC574: jmp 004AC580h
  loc_004AC576: mov var_F8, 00000000h
  loc_004AC580: lea ecx, var_2C
  loc_004AC583: push ecx
  loc_004AC584: lea edx, var_28
  loc_004AC587: push edx
  loc_004AC588: push 00000002h
  loc_004AC58A: call [004012C8h] ; __vbaFreeStrList
  loc_004AC590: add esp, 0000000Ch
  loc_004AC593: mov var_4, 00000012h
  loc_004AC59A: push FFFFFFFFh
  loc_004AC59C: mov eax, var_CC
  loc_004AC5A2: mov ecx, [eax]
  loc_004AC5A4: mov edx, var_CC
  loc_004AC5AA: push edx
  loc_004AC5AB: call [ecx+00000040h]
  loc_004AC5AE: fnclex
  loc_004AC5B0: mov var_BC, eax
  loc_004AC5B6: cmp var_BC, 00000000h
  loc_004AC5BD: jge 004AC5E2h
  loc_004AC5BF: push 00000040h
  loc_004AC5C1: push 0041C3F0h
  loc_004AC5C6: mov eax, var_CC
  loc_004AC5CC: push eax
  loc_004AC5CD: mov ecx, var_BC
  loc_004AC5D3: push ecx
  loc_004AC5D4: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AC5DA: mov var_FC, eax
  loc_004AC5E0: jmp 004AC5ECh
  loc_004AC5E2: mov var_FC, 00000000h
  loc_004AC5EC: mov var_4, 00000014h
  loc_004AC5F3: push 00000000h
  loc_004AC5F5: lea edx, var_CC
  loc_004AC5FB: push edx
  loc_004AC5FC: call [00401108h] ; __vbaObjSetAddref
  loc_004AC602: mov var_4, 00000016h
  loc_004AC609: push 0041A6ECh
  loc_004AC60E: call [004011ECh] ; __vbaNew
  loc_004AC614: push eax
  loc_004AC615: lea eax, var_30
  loc_004AC618: push eax
  loc_004AC619: call [004010FCh] ; __vbaObjSet
  loc_004AC61F: push eax
  loc_004AC620: mov ecx, [004DC138h]
  loc_004AC626: add ecx, 0000007Ch
  loc_004AC629: push ecx
  loc_004AC62A: call [00401108h] ; __vbaObjSetAddref
  loc_004AC630: lea ecx, var_30
  loc_004AC633: call [004013ACh] ; __vbaFreeObj
  loc_004AC639: mov var_4, 00000018h
  loc_004AC640: mov edx, [004DC138h]
  loc_004AC646: mov eax, [edx+0000007Ch]
  loc_004AC649: push eax
  loc_004AC64A: lea ecx, var_D0
  loc_004AC650: push ecx
  loc_004AC651: call [00401108h] ; __vbaObjSetAddref
  loc_004AC657: mov var_4, 0000001Ah
  loc_004AC65E: cmp [004DC0A8h], 00000000h
  loc_004AC665: jnz 004AC683h
  loc_004AC667: push 004DC0A8h
  loc_004AC66C: push 00419654h
  loc_004AC671: call [0040129Ch] ; __vbaNew2
  loc_004AC677: mov var_100, 004DC0A8h
  loc_004AC681: jmp 004AC68Dh
  loc_004AC683: mov var_100, 004DC0A8h
  loc_004AC68D: mov edx, var_100
  loc_004AC693: mov eax, [edx]
  loc_004AC695: mov var_7C, eax
  loc_004AC698: mov var_84, 00000009h
  loc_004AC6A2: mov eax, 00000010h
  loc_004AC6A7: call 0040C690h ; __vbaChkstk
  loc_004AC6AC: mov ecx, esp
  loc_004AC6AE: mov edx, var_84
  loc_004AC6B4: mov [ecx], edx
  loc_004AC6B6: mov eax, var_80
  loc_004AC6B9: mov [ecx+00000004h], eax
  loc_004AC6BC: mov edx, var_7C
  loc_004AC6BF: mov [ecx+00000008h], edx
  loc_004AC6C2: mov eax, var_78
  loc_004AC6C5: mov [ecx+0000000Ch], eax
  loc_004AC6C8: mov ecx, var_D0
  loc_004AC6CE: mov edx, [ecx]
  loc_004AC6D0: mov eax, var_D0
  loc_004AC6D6: push eax
  loc_004AC6D7: call [edx+0000002Ch]
  loc_004AC6DA: fnclex
  loc_004AC6DC: mov var_BC, eax
  loc_004AC6E2: cmp var_BC, 00000000h
  loc_004AC6E9: jge 004AC70Eh
  loc_004AC6EB: push 0000002Ch
  loc_004AC6ED: push 00419CCCh
  loc_004AC6F2: mov ecx, var_D0
  loc_004AC6F8: push ecx
  loc_004AC6F9: mov edx, var_BC
  loc_004AC6FF: push edx
  loc_004AC700: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AC706: mov var_104, eax
  loc_004AC70C: jmp 004AC718h
  loc_004AC70E: mov var_104, 00000000h
  loc_004AC718: mov var_4, 0000001Ch
  loc_004AC71F: push 00000002h
  loc_004AC721: mov eax, var_D0
  loc_004AC727: mov ecx, [eax]
  loc_004AC729: mov edx, var_D0
  loc_004AC72F: push edx
  loc_004AC730: call [ecx+000000F0h]
  loc_004AC736: fnclex
  loc_004AC738: mov var_BC, eax
  loc_004AC73E: cmp var_BC, 00000000h
  loc_004AC745: jge 004AC76Dh
  loc_004AC747: push 000000F0h
  loc_004AC74C: push 00419CCCh
  loc_004AC751: mov eax, var_D0
  loc_004AC757: push eax
  loc_004AC758: mov ecx, var_BC
  loc_004AC75E: push ecx
  loc_004AC75F: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AC765: mov var_108, eax
  loc_004AC76B: jmp 004AC777h
  loc_004AC76D: mov var_108, 00000000h
  loc_004AC777: mov var_4, 0000001Eh
  loc_004AC77E: push 00000000h
  loc_004AC780: mov edx, var_D0
  loc_004AC786: mov eax, [edx]
  loc_004AC788: mov ecx, var_D0
  loc_004AC78E: push ecx
  loc_004AC78F: call [eax+0000004Ch]
  loc_004AC792: fnclex
  loc_004AC794: mov var_BC, eax
  loc_004AC79A: cmp var_BC, 00000000h
  loc_004AC7A1: jge 004AC7C6h
  loc_004AC7A3: push 0000004Ch
  loc_004AC7A5: push 00419CCCh
  loc_004AC7AA: mov edx, var_D0
  loc_004AC7B0: push edx
  loc_004AC7B1: mov eax, var_BC
  loc_004AC7B7: push eax
  loc_004AC7B8: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AC7BE: mov var_10C, eax
  loc_004AC7C4: jmp 004AC7D0h
  loc_004AC7C6: mov var_10C, 00000000h
  loc_004AC7D0: mov var_4, 00000020h
  loc_004AC7D7: push 00000001h
  loc_004AC7D9: mov ecx, var_D0
  loc_004AC7DF: mov edx, [ecx]
  loc_004AC7E1: mov eax, var_D0
  loc_004AC7E7: push eax
  loc_004AC7E8: call [edx+0000005Ch]
  loc_004AC7EB: fnclex
  loc_004AC7ED: mov var_BC, eax
  loc_004AC7F3: cmp var_BC, 00000000h
  loc_004AC7FA: jge 004AC81Fh
  loc_004AC7FC: push 0000005Ch
  loc_004AC7FE: push 00419CCCh
  loc_004AC803: mov ecx, var_D0
  loc_004AC809: push ecx
  loc_004AC80A: mov edx, var_BC
  loc_004AC810: push edx
  loc_004AC811: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AC817: mov var_110, eax
  loc_004AC81D: jmp 004AC829h
  loc_004AC81F: mov var_110, 00000000h
  loc_004AC829: mov var_4, 00000022h
  loc_004AC830: mov var_8C, 80020004h
  loc_004AC83A: mov var_94, 0000000Ah
  loc_004AC844: mov eax, [004DC138h]
  loc_004AC849: mov ecx, [eax+00000078h]
  loc_004AC84C: mov var_7C, ecx
  loc_004AC84F: mov var_84, 00000009h
  loc_004AC859: push FFFFFFFFh
  loc_004AC85B: push FFFFFFFFh
  loc_004AC85D: push FFFFFFFFh
  loc_004AC85F: mov eax, 00000010h
  loc_004AC864: call 0040C690h ; __vbaChkstk
  loc_004AC869: mov edx, esp
  loc_004AC86B: mov eax, var_94
  loc_004AC871: mov [edx], eax
  loc_004AC873: mov ecx, var_90
  loc_004AC879: mov [edx+00000004h], ecx
  loc_004AC87C: mov eax, var_8C
  loc_004AC882: mov [edx+00000008h], eax
  loc_004AC885: mov ecx, var_88
  loc_004AC88B: mov [edx+0000000Ch], ecx
  loc_004AC88E: mov eax, 00000010h
  loc_004AC893: call 0040C690h ; __vbaChkstk
  loc_004AC898: mov edx, esp
  loc_004AC89A: mov eax, var_84
  loc_004AC8A0: mov [edx], eax
  loc_004AC8A2: mov ecx, var_80
  loc_004AC8A5: mov [edx+00000004h], ecx
  loc_004AC8A8: mov eax, var_7C
  loc_004AC8AB: mov [edx+00000008h], eax
  loc_004AC8AE: mov ecx, var_78
  loc_004AC8B1: mov [edx+0000000Ch], ecx
  loc_004AC8B4: mov edx, var_D0
  loc_004AC8BA: mov eax, [edx]
  loc_004AC8BC: mov ecx, var_D0
  loc_004AC8C2: push ecx
  loc_004AC8C3: call [eax+000000A0h]
  loc_004AC8C9: fnclex
  loc_004AC8CB: mov var_BC, eax
  loc_004AC8D1: cmp var_BC, 00000000h
  loc_004AC8D8: jge 004AC900h
  loc_004AC8DA: push 000000A0h
  loc_004AC8DF: push 00419CCCh
  loc_004AC8E4: mov edx, var_D0
  loc_004AC8EA: push edx
  loc_004AC8EB: mov eax, var_BC
  loc_004AC8F1: push eax
  loc_004AC8F2: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AC8F8: mov var_114, eax
  loc_004AC8FE: jmp 004AC90Ah
  loc_004AC900: mov var_114, 00000000h
  loc_004AC90A: mov var_4, 00000024h
  loc_004AC911: push 00000000h
  loc_004AC913: lea ecx, var_D0
  loc_004AC919: push ecx
  loc_004AC91A: call [00401108h] ; __vbaObjSetAddref
  loc_004AC920: jmp 004AC98Ah
  loc_004AC922: mov var_4, 00000028h
  loc_004AC929: push FFFFFFFFh
  loc_004AC92B: mov edx, [004DC138h]
  loc_004AC931: mov eax, [edx+0000007Ch]
  loc_004AC934: mov ecx, [004DC138h]
  loc_004AC93A: mov edx, [ecx+0000007Ch]
  loc_004AC93D: mov ecx, [edx]
  loc_004AC93F: push eax
  loc_004AC940: call [ecx+000000A4h]
  loc_004AC946: fnclex
  loc_004AC948: mov var_BC, eax
  loc_004AC94E: cmp var_BC, 00000000h
  loc_004AC955: jge 004AC980h
  loc_004AC957: push 000000A4h
  loc_004AC95C: push 00419CCCh
  loc_004AC961: mov edx, [004DC138h]
  loc_004AC967: mov eax, [edx+0000007Ch]
  loc_004AC96A: push eax
  loc_004AC96B: mov ecx, var_BC
  loc_004AC971: push ecx
  loc_004AC972: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AC978: mov var_118, eax
  loc_004AC97E: jmp 004AC98Ah
  loc_004AC980: mov var_118, 00000000h
  loc_004AC98A: mov var_4, 0000002Ch
  loc_004AC991: mov edx, [004DC138h]
  loc_004AC997: mov eax, [edx+0000007Ch]
  loc_004AC99A: push eax
  loc_004AC99B: lea ecx, var_24
  loc_004AC99E: push ecx
  loc_004AC99F: call [00401108h] ; __vbaObjSetAddref
  loc_004AC9A5: jmp 004ACBA7h
  loc_004AC9AA: mov var_4, 0000002Fh
  loc_004AC9B1: mov edx, 0041EA20h ; "rsInfoRodadaAtual"
  loc_004AC9B6: lea ecx, var_2C
  loc_004AC9B9: call [004012B8h] ; __vbaStrCopy
  loc_004AC9BF: mov edx, 00418534h ; "qryBINGO"
  loc_004AC9C4: lea ecx, var_28
  loc_004AC9C7: call [004012B8h] ; __vbaStrCopy
  loc_004AC9CD: lea edx, var_2C
  loc_004AC9D0: push edx
  loc_004AC9D1: lea eax, var_28
  loc_004AC9D4: push eax
  loc_004AC9D5: call 004D89D0h
  loc_004AC9DA: mov var_D4, eax
  loc_004AC9E0: lea ecx, var_2C
  loc_004AC9E3: push ecx
  loc_004AC9E4: lea edx, var_28
  loc_004AC9E7: push edx
  loc_004AC9E8: push 00000002h
  loc_004AC9EA: call [004012C8h] ; __vbaFreeStrList
  loc_004AC9F0: add esp, 0000000Ch
  loc_004AC9F3: mov eax, var_D4
  loc_004AC9F9: mov var_11C, eax
  loc_004AC9FF: cmp var_11C, 00000003h
  loc_004ACA06: jz 004ACA2Ch
  loc_004ACA08: cmp var_11C, 00000004h
  loc_004ACA0F: jz 004ACB87h
  loc_004ACA15: cmp var_11C, 00000005h
  loc_004ACA1C: jz 004ACB98h
  loc_004ACA22: jmp 004ACBA7h
  loc_004ACA27: jmp 004ACBA7h
  loc_004ACA2C: mov var_4, 00000031h
  loc_004ACA33: call [004012DCh] ; rtcErrObj
  loc_004ACA39: push eax
  loc_004ACA3A: lea ecx, var_34
  loc_004ACA3D: push ecx
  loc_004ACA3E: call [004010FCh] ; __vbaObjSet
  loc_004ACA44: mov var_C4, eax
  loc_004ACA4A: mov var_6C, 80020004h
  loc_004ACA51: mov var_74, 0000000Ah
  loc_004ACA58: mov var_5C, 80020004h
  loc_004ACA5F: mov var_64, 0000000Ah
  loc_004ACA66: mov var_4C, 80020004h
  loc_004ACA6D: mov var_54, 0000000Ah
  loc_004ACA74: mov var_3C, 80020004h
  loc_004ACA7B: mov var_44, 0000000Ah
  loc_004ACA82: call [004012DCh] ; rtcErrObj
  loc_004ACA88: push eax
  loc_004ACA89: lea edx, var_30
  loc_004ACA8C: push edx
  loc_004ACA8D: call [004010FCh] ; __vbaObjSet
  loc_004ACA93: mov var_BC, eax
  loc_004ACA99: lea eax, var_B8
  loc_004ACA9F: push eax
  loc_004ACAA0: mov ecx, var_BC
  loc_004ACAA6: mov edx, [ecx]
  loc_004ACAA8: mov eax, var_BC
  loc_004ACAAE: push eax
  loc_004ACAAF: call [edx+0000001Ch]
  loc_004ACAB2: fnclex
  loc_004ACAB4: mov var_C0, eax
  loc_004ACABA: cmp var_C0, 00000000h
  loc_004ACAC1: jge 004ACAE6h
  loc_004ACAC3: push 0000001Ch
  loc_004ACAC5: push 004188D4h
  loc_004ACACA: mov ecx, var_BC
  loc_004ACAD0: push ecx
  loc_004ACAD1: mov edx, var_C0
  loc_004ACAD7: push edx
  loc_004ACAD8: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ACADE: mov var_120, eax
  loc_004ACAE4: jmp 004ACAF0h
  loc_004ACAE6: mov var_120, 00000000h
  loc_004ACAF0: lea eax, var_74
  loc_004ACAF3: push eax
  loc_004ACAF4: lea ecx, var_64
  loc_004ACAF7: push ecx
  loc_004ACAF8: lea edx, var_54
  loc_004ACAFB: push edx
  loc_004ACAFC: lea eax, var_44
  loc_004ACAFF: push eax
  loc_004ACB00: mov ecx, var_B8
  loc_004ACB06: push ecx
  loc_004ACB07: mov edx, var_C4
  loc_004ACB0D: mov eax, [edx]
  loc_004ACB0F: mov ecx, var_C4
  loc_004ACB15: push ecx
  loc_004ACB16: call [eax+00000044h]
  loc_004ACB19: fnclex
  loc_004ACB1B: mov var_C8, eax
  loc_004ACB21: cmp var_C8, 00000000h
  loc_004ACB28: jge 004ACB4Dh
  loc_004ACB2A: push 00000044h
  loc_004ACB2C: push 004188D4h
  loc_004ACB31: mov edx, var_C4
  loc_004ACB37: push edx
  loc_004ACB38: mov eax, var_C8
  loc_004ACB3E: push eax
  loc_004ACB3F: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ACB45: mov var_124, eax
  loc_004ACB4B: jmp 004ACB57h
  loc_004ACB4D: mov var_124, 00000000h
  loc_004ACB57: lea ecx, var_34
  loc_004ACB5A: push ecx
  loc_004ACB5B: lea edx, var_30
  loc_004ACB5E: push edx
  loc_004ACB5F: push 00000002h
  loc_004ACB61: call [00401058h] ; __vbaFreeObjList
  loc_004ACB67: add esp, 0000000Ch
  loc_004ACB6A: lea eax, var_74
  loc_004ACB6D: push eax
  loc_004ACB6E: lea ecx, var_64
  loc_004ACB71: push ecx
  loc_004ACB72: lea edx, var_54
  loc_004ACB75: push edx
  loc_004ACB76: lea eax, var_44
  loc_004ACB79: push eax
  loc_004ACB7A: push 00000004h
  loc_004ACB7C: call [0040104Ch] ; __vbaFreeVarList
  loc_004ACB82: add esp, 00000014h
  loc_004ACB85: jmp 004ACBA7h
  loc_004ACB87: mov var_4, 00000033h
  loc_004ACB8E: push FFFFFFFEh
  loc_004ACB90: call [0040107Ch] ; __vbaResume
  loc_004ACB96: jmp 004ACBA7h
  loc_004ACB98: mov var_4, 00000035h
  loc_004ACB9F: push FFFFFFFFh
  loc_004ACBA1: call [0040107Ch] ; __vbaResume
  loc_004ACBA7: call [004010E0h] ; __vbaExitProc
  loc_004ACBAD: push 004ACC23h
  loc_004ACBB2: jmp 004ACC09h
  loc_004ACBB4: mov ecx, var_10
  loc_004ACBB7: and ecx, 00000004h
  loc_004ACBBA: test ecx, ecx
  loc_004ACBBC: jz 004ACBC7h
  loc_004ACBBE: lea ecx, var_24
  loc_004ACBC1: call [004013ACh] ; __vbaFreeObj
  loc_004ACBC7: lea edx, var_2C
  loc_004ACBCA: push edx
  loc_004ACBCB: lea eax, var_28
  loc_004ACBCE: push eax
  loc_004ACBCF: push 00000002h
  loc_004ACBD1: call [004012C8h] ; __vbaFreeStrList
  loc_004ACBD7: add esp, 0000000Ch
  loc_004ACBDA: lea ecx, var_34
  loc_004ACBDD: push ecx
  loc_004ACBDE: lea edx, var_30
  loc_004ACBE1: push edx
  loc_004ACBE2: push 00000002h
  loc_004ACBE4: call [00401058h] ; __vbaFreeObjList
  loc_004ACBEA: add esp, 0000000Ch
  loc_004ACBED: lea eax, var_74
  loc_004ACBF0: push eax
  loc_004ACBF1: lea ecx, var_64
  loc_004ACBF4: push ecx
  loc_004ACBF5: lea edx, var_54
  loc_004ACBF8: push edx
  loc_004ACBF9: lea eax, var_44
  loc_004ACBFC: push eax
  loc_004ACBFD: push 00000004h
  loc_004ACBFF: call [0040104Ch] ; __vbaFreeVarList
  loc_004ACC05: add esp, 00000014h
  loc_004ACC08: ret
  loc_004ACC09: lea ecx, var_D0
  loc_004ACC0F: push ecx
  loc_004ACC10: lea edx, var_CC
  loc_004ACC16: push edx
  loc_004ACC17: push 00000002h
  loc_004ACC19: call [00401058h] ; __vbaFreeObjList
  loc_004ACC1F: add esp, 0000000Ch
  loc_004ACC22: ret
  loc_004ACC23: mov eax, var_24
  loc_004ACC26: mov ecx, var_20
  loc_004ACC29: mov fs:[00000000h], ecx
  loc_004ACC30: pop edi
  loc_004ACC31: pop esi
  loc_004ACC32: pop ebx
  loc_004ACC33: mov esp, ebp
  loc_004ACC35: pop ebp
  loc_004ACC36: ret
  loc_004ACC37: int 03h
  loc_004ACC38: int 03h
  loc_004ACC39: int 03h
  loc_004ACC3A: int 03h
  loc_004ACC3B: int 03h
  loc_004ACC3C: int 03h
  loc_004ACC3D: int 03h
  loc_004ACC3E: int 03h
  loc_004ACC3F: int 03h
  loc_004ACC40: push ebp
  loc_004ACC41: mov ebp, esp
  loc_004ACC43: sub esp, 00000018h
  loc_004ACC46: push 0040C696h ; __vbaExceptHandler
  loc_004ACC4B: mov eax, fs:[00000000h]
  loc_004ACC51: push eax
  loc_004ACC52: mov fs:[00000000h], esp
  loc_004ACC59: mov eax, 00000140h
  loc_004ACC5E: call 0040C690h ; __vbaChkstk
  loc_004ACC63: push ebx
  loc_004ACC64: push esi
  loc_004ACC65: push edi
  loc_004ACC66: mov var_18, esp
  loc_004ACC69: mov var_14, 00406CF8h
  loc_004ACC70: mov var_10, 00000000h
  loc_004ACC77: mov var_C, 00000000h
  loc_004ACC7E: mov var_4, 00000001h
  loc_004ACC85: mov var_4, 00000002h
  loc_004ACC8C: push 00000001h
  loc_004ACC8E: call [004010F8h] ; __vbaOnError
  loc_004ACC94: mov var_4, 00000004h
  loc_004ACC9B: mov [004DC27Ch], FFFFFFh
  loc_004ACCA4: mov var_4, 00000006h
  loc_004ACCAB: cmp [004DC0A8h], 00000000h
  loc_004ACCB2: jnz 004ACCD0h
  loc_004ACCB4: push 004DC0A8h
  loc_004ACCB9: push 00419654h
  loc_004ACCBE: call [0040129Ch] ; __vbaNew2
  loc_004ACCC4: mov var_F4, 004DC0A8h
  loc_004ACCCE: jmp 004ACCDAh
  loc_004ACCD0: mov var_F4, 004DC0A8h
  loc_004ACCDA: mov eax, var_F4
  loc_004ACCE0: mov ecx, [eax]
  loc_004ACCE2: push ecx
  loc_004ACCE3: lea edx, var_D4
  loc_004ACCE9: push edx
  loc_004ACCEA: call [00401108h] ; __vbaObjSetAddref
  loc_004ACCF0: mov var_4, 00000008h
  loc_004ACCF7: call 00485DD0h
  loc_004ACCFC: mov var_4, 0000000Ah
  loc_004ACD03: push 0041DEB0h ; "SQLOLEDB"
  loc_004ACD08: mov eax, var_D4
  loc_004ACD0E: mov ecx, [eax]
  loc_004ACD10: mov edx, var_D4
  loc_004ACD16: push edx
  loc_004ACD17: call [ecx+00000084h]
  loc_004ACD1D: fnclex
  loc_004ACD1F: mov var_C0, eax
  loc_004ACD25: cmp var_C0, 00000000h
  loc_004ACD2C: jge 004ACD54h
  loc_004ACD2E: push 00000084h
  loc_004ACD33: push 00418F44h
  loc_004ACD38: mov eax, var_D4
  loc_004ACD3E: push eax
  loc_004ACD3F: mov ecx, var_C0
  loc_004ACD45: push ecx
  loc_004ACD46: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ACD4C: mov var_F8, eax
  loc_004ACD52: jmp 004ACD5Eh
  loc_004ACD54: mov var_F8, 00000000h
  loc_004ACD5E: mov var_4, 0000000Ch
  loc_004ACD65: mov edx, [004DC0ACh]
  loc_004ACD6B: push edx
  loc_004ACD6C: mov eax, var_D4
  loc_004ACD72: mov ecx, [eax]
  loc_004ACD74: mov edx, var_D4
  loc_004ACD7A: push edx
  loc_004ACD7B: call [ecx+00000024h]
  loc_004ACD7E: fnclex
  loc_004ACD80: mov var_C0, eax
  loc_004ACD86: cmp var_C0, 00000000h
  loc_004ACD8D: jge 004ACDB2h
  loc_004ACD8F: push 00000024h
  loc_004ACD91: push 00418F44h
  loc_004ACD96: mov eax, var_D4
  loc_004ACD9C: push eax
  loc_004ACD9D: mov ecx, var_C0
  loc_004ACDA3: push ecx
  loc_004ACDA4: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ACDAA: mov var_FC, eax
  loc_004ACDB0: jmp 004ACDBCh
  loc_004ACDB2: mov var_FC, 00000000h
  loc_004ACDBC: mov var_4, 0000000Eh
  loc_004ACDC3: push FFFFFFFFh
  loc_004ACDC5: push 00418F58h
  loc_004ACDCA: push 00418F58h
  loc_004ACDCF: push 00418F58h
  loc_004ACDD4: mov edx, var_D4
  loc_004ACDDA: mov eax, [edx]
  loc_004ACDDC: mov ecx, var_D4
  loc_004ACDE2: push ecx
  loc_004ACDE3: call [eax+00000050h]
  loc_004ACDE6: fnclex
  loc_004ACDE8: mov var_C0, eax
  loc_004ACDEE: cmp var_C0, 00000000h
  loc_004ACDF5: jge 004ACE1Ah
  loc_004ACDF7: push 00000050h
  loc_004ACDF9: push 00418F44h
  loc_004ACDFE: mov edx, var_D4
  loc_004ACE04: push edx
  loc_004ACE05: mov eax, var_C0
  loc_004ACE0B: push eax
  loc_004ACE0C: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ACE12: mov var_100, eax
  loc_004ACE18: jmp 004ACE24h
  loc_004ACE1A: mov var_100, 00000000h
  loc_004ACE24: mov var_4, 00000010h
  loc_004ACE2B: lea ecx, var_BC
  loc_004ACE31: push ecx
  loc_004ACE32: mov edx, var_D4
  loc_004ACE38: mov eax, [edx]
  loc_004ACE3A: mov ecx, var_D4
  loc_004ACE40: push ecx
  loc_004ACE41: call [eax+00000088h]
  loc_004ACE47: fnclex
  loc_004ACE49: mov var_C0, eax
  loc_004ACE4F: cmp var_C0, 00000000h
  loc_004ACE56: jge 004ACE7Eh
  loc_004ACE58: push 00000088h
  loc_004ACE5D: push 00418F44h
  loc_004ACE62: mov edx, var_D4
  loc_004ACE68: push edx
  loc_004ACE69: mov eax, var_C0
  loc_004ACE6F: push eax
  loc_004ACE70: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ACE76: mov var_104, eax
  loc_004ACE7C: jmp 004ACE88h
  loc_004ACE7E: mov var_104, 00000000h
  loc_004ACE88: cmp var_BC, 00000000h
  loc_004ACE8F: jnz 004ACF48h
  loc_004ACE95: mov var_4, 00000012h
  loc_004ACE9C: call [00401270h] ; rtcBeep
  loc_004ACEA2: mov var_4, 00000014h
  loc_004ACEA9: mov var_6C, 80020004h
  loc_004ACEB0: mov var_74, 0000000Ah
  loc_004ACEB7: mov var_5C, 80020004h
  loc_004ACEBE: mov var_64, 0000000Ah
  loc_004ACEC5: mov var_8C, 0041F3D0h ; "Sorteio Randômico"
  loc_004ACECF: mov var_94, 00000008h
  loc_004ACED9: lea edx, var_94
  loc_004ACEDF: lea ecx, var_54
  loc_004ACEE2: call [0040130Ch] ; __vbaVarDup
  loc_004ACEE8: mov var_7C, 0041F388h ; "Falha ao tentar acesso aos dados."
  loc_004ACEEF: mov var_84, 00000008h
  loc_004ACEF9: lea edx, var_84
  loc_004ACEFF: lea ecx, var_44
  loc_004ACF02: call [0040130Ch] ; __vbaVarDup
  loc_004ACF08: lea ecx, var_74
  loc_004ACF0B: push ecx
  loc_004ACF0C: lea edx, var_64
  loc_004ACF0F: push edx
  loc_004ACF10: lea eax, var_54
  loc_004ACF13: push eax
  loc_004ACF14: push 00000040h
  loc_004ACF16: lea ecx, var_44
  loc_004ACF19: push ecx
  loc_004ACF1A: call [004010F4h] ; rtcMsgBox
  loc_004ACF20: lea edx, var_74
  loc_004ACF23: push edx
  loc_004ACF24: lea eax, var_64
  loc_004ACF27: push eax
  loc_004ACF28: lea ecx, var_54
  loc_004ACF2B: push ecx
  loc_004ACF2C: lea edx, var_44
  loc_004ACF2F: push edx
  loc_004ACF30: push 00000004h
  loc_004ACF32: call [0040104Ch] ; __vbaFreeVarList
  loc_004ACF38: add esp, 00000014h
  loc_004ACF3B: mov var_4, 00000016h
  loc_004ACF42: call [00401048h] ; __vbaEnd
  loc_004ACF48: mov var_4, 0000001Ah
  loc_004ACF4F: push 00000000h
  loc_004ACF51: lea eax, var_D4
  loc_004ACF57: push eax
  loc_004ACF58: call [00401108h] ; __vbaObjSetAddref
  loc_004ACF5E: mov var_4, 0000001Ch
  loc_004ACF65: call 004A1DE0h
  loc_004ACF6A: fstp real8 ptr [004DC284h]
  loc_004ACF70: mov var_4, 0000001Fh
  loc_004ACF77: push 0041A6ECh
  loc_004ACF7C: call [004011ECh] ; __vbaNew
  loc_004ACF82: push eax
  loc_004ACF83: lea ecx, var_24
  loc_004ACF86: push ecx
  loc_004ACF87: call [004010FCh] ; __vbaObjSet
  loc_004ACF8D: mov var_4, 00000021h
  loc_004ACF94: mov edx, var_24
  loc_004ACF97: push edx
  loc_004ACF98: lea eax, var_D8
  loc_004ACF9E: push eax
  loc_004ACF9F: call [00401108h] ; __vbaObjSetAddref
  loc_004ACFA5: mov var_4, 00000023h
  loc_004ACFAC: cmp [004DC0A8h], 00000000h
  loc_004ACFB3: jnz 004ACFD1h
  loc_004ACFB5: push 004DC0A8h
  loc_004ACFBA: push 00419654h
  loc_004ACFBF: call [0040129Ch] ; __vbaNew2
  loc_004ACFC5: mov var_108, 004DC0A8h
  loc_004ACFCF: jmp 004ACFDBh
  loc_004ACFD1: mov var_108, 004DC0A8h
  loc_004ACFDB: mov ecx, var_108
  loc_004ACFE1: mov edx, [ecx]
  loc_004ACFE3: mov var_7C, edx
  loc_004ACFE6: mov var_84, 00000009h
  loc_004ACFF0: mov eax, 00000010h
  loc_004ACFF5: call 0040C690h ; __vbaChkstk
  loc_004ACFFA: mov eax, esp
  loc_004ACFFC: mov ecx, var_84
  loc_004AD002: mov [eax], ecx
  loc_004AD004: mov edx, var_80
  loc_004AD007: mov [eax+00000004h], edx
  loc_004AD00A: mov ecx, var_7C
  loc_004AD00D: mov [eax+00000008h], ecx
  loc_004AD010: mov edx, var_78
  loc_004AD013: mov [eax+0000000Ch], edx
  loc_004AD016: mov eax, var_D8
  loc_004AD01C: mov ecx, [eax]
  loc_004AD01E: mov edx, var_D8
  loc_004AD024: push edx
  loc_004AD025: call [ecx+0000002Ch]
  loc_004AD028: fnclex
  loc_004AD02A: mov var_C0, eax
  loc_004AD030: cmp var_C0, 00000000h
  loc_004AD037: jge 004AD05Ch
  loc_004AD039: push 0000002Ch
  loc_004AD03B: push 00419CCCh
  loc_004AD040: mov eax, var_D8
  loc_004AD046: push eax
  loc_004AD047: mov ecx, var_C0
  loc_004AD04D: push ecx
  loc_004AD04E: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD054: mov var_10C, eax
  loc_004AD05A: jmp 004AD066h
  loc_004AD05C: mov var_10C, 00000000h
  loc_004AD066: mov var_4, 00000025h
  loc_004AD06D: push 00000002h
  loc_004AD06F: mov edx, var_D8
  loc_004AD075: mov eax, [edx]
  loc_004AD077: mov ecx, var_D8
  loc_004AD07D: push ecx
  loc_004AD07E: call [eax+000000F0h]
  loc_004AD084: fnclex
  loc_004AD086: mov var_C0, eax
  loc_004AD08C: cmp var_C0, 00000000h
  loc_004AD093: jge 004AD0BBh
  loc_004AD095: push 000000F0h
  loc_004AD09A: push 00419CCCh
  loc_004AD09F: mov edx, var_D8
  loc_004AD0A5: push edx
  loc_004AD0A6: mov eax, var_C0
  loc_004AD0AC: push eax
  loc_004AD0AD: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD0B3: mov var_110, eax
  loc_004AD0B9: jmp 004AD0C5h
  loc_004AD0BB: mov var_110, 00000000h
  loc_004AD0C5: mov var_4, 00000027h
  loc_004AD0CC: push 00000001h
  loc_004AD0CE: mov ecx, var_D8
  loc_004AD0D4: mov edx, [ecx]
  loc_004AD0D6: mov eax, var_D8
  loc_004AD0DC: push eax
  loc_004AD0DD: call [edx+0000004Ch]
  loc_004AD0E0: fnclex
  loc_004AD0E2: mov var_C0, eax
  loc_004AD0E8: cmp var_C0, 00000000h
  loc_004AD0EF: jge 004AD114h
  loc_004AD0F1: push 0000004Ch
  loc_004AD0F3: push 00419CCCh
  loc_004AD0F8: mov ecx, var_D8
  loc_004AD0FE: push ecx
  loc_004AD0FF: mov edx, var_C0
  loc_004AD105: push edx
  loc_004AD106: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD10C: mov var_114, eax
  loc_004AD112: jmp 004AD11Eh
  loc_004AD114: mov var_114, 00000000h
  loc_004AD11E: mov var_4, 00000029h
  loc_004AD125: push 00000001h
  loc_004AD127: mov eax, var_D8
  loc_004AD12D: mov ecx, [eax]
  loc_004AD12F: mov edx, var_D8
  loc_004AD135: push edx
  loc_004AD136: call [ecx+0000005Ch]
  loc_004AD139: fnclex
  loc_004AD13B: mov var_C0, eax
  loc_004AD141: cmp var_C0, 00000000h
  loc_004AD148: jge 004AD16Dh
  loc_004AD14A: push 0000005Ch
  loc_004AD14C: push 00419CCCh
  loc_004AD151: mov eax, var_D8
  loc_004AD157: push eax
  loc_004AD158: mov ecx, var_C0
  loc_004AD15E: push ecx
  loc_004AD15F: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD165: mov var_118, eax
  loc_004AD16B: jmp 004AD177h
  loc_004AD16D: mov var_118, 00000000h
  loc_004AD177: mov var_4, 0000002Bh
  loc_004AD17E: push 0041F3F8h ; "Select * From CadFranquia Where Fl_Ativo =-1 Order By Cd_Franquia"
  loc_004AD183: mov edx, var_D8
  loc_004AD189: mov eax, [edx]
  loc_004AD18B: mov ecx, var_D8
  loc_004AD191: push ecx
  loc_004AD192: call [eax+00000070h]
  loc_004AD195: fnclex
  loc_004AD197: mov var_C0, eax
  loc_004AD19D: cmp var_C0, 00000000h
  loc_004AD1A4: jge 004AD1C9h
  loc_004AD1A6: push 00000070h
  loc_004AD1A8: push 00419CCCh
  loc_004AD1AD: mov edx, var_D8
  loc_004AD1B3: push edx
  loc_004AD1B4: mov eax, var_C0
  loc_004AD1BA: push eax
  loc_004AD1BB: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD1C1: mov var_11C, eax
  loc_004AD1C7: jmp 004AD1D3h
  loc_004AD1C9: mov var_11C, 00000000h
  loc_004AD1D3: mov var_4, 0000002Dh
  loc_004AD1DA: mov var_8C, 80020004h
  loc_004AD1E4: mov var_94, 0000000Ah
  loc_004AD1EE: mov var_7C, 80020004h
  loc_004AD1F5: mov var_84, 0000000Ah
  loc_004AD1FF: push FFFFFFFFh
  loc_004AD201: push FFFFFFFFh
  loc_004AD203: push FFFFFFFFh
  loc_004AD205: mov eax, 00000010h
  loc_004AD20A: call 0040C690h ; __vbaChkstk
  loc_004AD20F: mov ecx, esp
  loc_004AD211: mov edx, var_94
  loc_004AD217: mov [ecx], edx
  loc_004AD219: mov eax, var_90
  loc_004AD21F: mov [ecx+00000004h], eax
  loc_004AD222: mov edx, var_8C
  loc_004AD228: mov [ecx+00000008h], edx
  loc_004AD22B: mov eax, var_88
  loc_004AD231: mov [ecx+0000000Ch], eax
  loc_004AD234: mov eax, 00000010h
  loc_004AD239: call 0040C690h ; __vbaChkstk
  loc_004AD23E: mov ecx, esp
  loc_004AD240: mov edx, var_84
  loc_004AD246: mov [ecx], edx
  loc_004AD248: mov eax, var_80
  loc_004AD24B: mov [ecx+00000004h], eax
  loc_004AD24E: mov edx, var_7C
  loc_004AD251: mov [ecx+00000008h], edx
  loc_004AD254: mov eax, var_78
  loc_004AD257: mov [ecx+0000000Ch], eax
  loc_004AD25A: mov ecx, var_D8
  loc_004AD260: mov edx, [ecx]
  loc_004AD262: mov eax, var_D8
  loc_004AD268: push eax
  loc_004AD269: call [edx+000000A0h]
  loc_004AD26F: fnclex
  loc_004AD271: mov var_C0, eax
  loc_004AD277: cmp var_C0, 00000000h
  loc_004AD27E: jge 004AD2A6h
  loc_004AD280: push 000000A0h
  loc_004AD285: push 00419CCCh
  loc_004AD28A: mov ecx, var_D8
  loc_004AD290: push ecx
  loc_004AD291: mov edx, var_C0
  loc_004AD297: push edx
  loc_004AD298: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD29E: mov var_120, eax
  loc_004AD2A4: jmp 004AD2B0h
  loc_004AD2A6: mov var_120, 00000000h
  loc_004AD2B0: mov var_4, 0000002Fh
  loc_004AD2B7: push 00000000h
  loc_004AD2B9: lea eax, var_D8
  loc_004AD2BF: push eax
  loc_004AD2C0: call [00401108h] ; __vbaObjSetAddref
  loc_004AD2C6: mov var_4, 00000031h
  loc_004AD2CD: lea ecx, var_B8
  loc_004AD2D3: push ecx
  loc_004AD2D4: mov edx, var_24
  loc_004AD2D7: mov eax, [edx]
  loc_004AD2D9: mov ecx, var_24
  loc_004AD2DC: push ecx
  loc_004AD2DD: call [eax+00000050h]
  loc_004AD2E0: fnclex
  loc_004AD2E2: mov var_C0, eax
  loc_004AD2E8: cmp var_C0, 00000000h
  loc_004AD2EF: jge 004AD311h
  loc_004AD2F1: push 00000050h
  loc_004AD2F3: push 00419CCCh
  loc_004AD2F8: mov edx, var_24
  loc_004AD2FB: push edx
  loc_004AD2FC: mov eax, var_C0
  loc_004AD302: push eax
  loc_004AD303: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD309: mov var_124, eax
  loc_004AD30F: jmp 004AD31Bh
  loc_004AD311: mov var_124, 00000000h
  loc_004AD31B: movsx ecx, var_B8
  loc_004AD322: test ecx, ecx
  loc_004AD324: jz 004AD3DAh
  loc_004AD32A: mov var_4, 00000033h
  loc_004AD331: call [00401270h] ; rtcBeep
  loc_004AD337: mov var_4, 00000035h
  loc_004AD33E: mov var_6C, 80020004h
  loc_004AD345: mov var_74, 0000000Ah
  loc_004AD34C: mov var_5C, 80020004h
  loc_004AD353: mov var_64, 0000000Ah
  loc_004AD35A: mov var_8C, 0041F4D4h ; "BINGONET"
  loc_004AD364: mov var_94, 00000008h
  loc_004AD36E: lea edx, var_94
  loc_004AD374: lea ecx, var_54
  loc_004AD377: call [0040130Ch] ; __vbaVarDup
  loc_004AD37D: mov var_7C, 0041F480h ; "Parâmetros da Franquia não encontrados."
  loc_004AD384: mov var_84, 00000008h
  loc_004AD38E: lea edx, var_84
  loc_004AD394: lea ecx, var_44
  loc_004AD397: call [0040130Ch] ; __vbaVarDup
  loc_004AD39D: lea edx, var_74
  loc_004AD3A0: push edx
  loc_004AD3A1: lea eax, var_64
  loc_004AD3A4: push eax
  loc_004AD3A5: lea ecx, var_54
  loc_004AD3A8: push ecx
  loc_004AD3A9: push 00000030h
  loc_004AD3AB: lea edx, var_44
  loc_004AD3AE: push edx
  loc_004AD3AF: call [004010F4h] ; rtcMsgBox
  loc_004AD3B5: lea eax, var_74
  loc_004AD3B8: push eax
  loc_004AD3B9: lea ecx, var_64
  loc_004AD3BC: push ecx
  loc_004AD3BD: lea edx, var_54
  loc_004AD3C0: push edx
  loc_004AD3C1: lea eax, var_44
  loc_004AD3C4: push eax
  loc_004AD3C5: push 00000004h
  loc_004AD3C7: call [0040104Ch] ; __vbaFreeVarList
  loc_004AD3CD: add esp, 00000014h
  loc_004AD3D0: jmp 004ADA80h
  loc_004AD3D5: jmp 004AD7D6h
  loc_004AD3DA: mov var_4, 0000003Bh
  loc_004AD3E1: lea ecx, var_BC
  loc_004AD3E7: push ecx
  loc_004AD3E8: mov edx, var_24
  loc_004AD3EB: mov eax, [edx]
  loc_004AD3ED: mov ecx, var_24
  loc_004AD3F0: push ecx
  loc_004AD3F1: call [eax+00000068h]
  loc_004AD3F4: fnclex
  loc_004AD3F6: mov var_C0, eax
  loc_004AD3FC: cmp var_C0, 00000000h
  loc_004AD403: jge 004AD425h
  loc_004AD405: push 00000068h
  loc_004AD407: push 00419CCCh
  loc_004AD40C: mov edx, var_24
  loc_004AD40F: push edx
  loc_004AD410: mov eax, var_C0
  loc_004AD416: push eax
  loc_004AD417: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD41D: mov var_128, eax
  loc_004AD423: jmp 004AD42Fh
  loc_004AD425: mov var_128, 00000000h
  loc_004AD42F: cmp var_BC, 00000001h
  loc_004AD436: jle 004AD5DFh
  loc_004AD43C: mov var_4, 0000003Dh
  loc_004AD443: mov var_7C, 80020004h
  loc_004AD44A: mov var_84, 0000000Ah
  loc_004AD454: mov eax, 00000010h
  loc_004AD459: call 0040C690h ; __vbaChkstk
  loc_004AD45E: mov ecx, esp
  loc_004AD460: mov edx, var_84
  loc_004AD466: mov [ecx], edx
  loc_004AD468: mov eax, var_80
  loc_004AD46B: mov [ecx+00000004h], eax
  loc_004AD46E: mov edx, var_7C
  loc_004AD471: mov [ecx+00000008h], edx
  loc_004AD474: mov eax, var_78
  loc_004AD477: mov [ecx+0000000Ch], eax
  loc_004AD47A: push 00000001h
  loc_004AD47C: push 00000000h
  loc_004AD47E: push 0041F4ECh ; "Fl_Matriz = -1"
  loc_004AD483: mov ecx, var_24
  loc_004AD486: mov edx, [ecx]
  loc_004AD488: mov eax, var_24
  loc_004AD48B: push eax
  loc_004AD48C: call [edx+0000010Ch]
  loc_004AD492: fnclex
  loc_004AD494: mov var_C0, eax
  loc_004AD49A: cmp var_C0, 00000000h
  loc_004AD4A1: jge 004AD4C6h
  loc_004AD4A3: push 0000010Ch
  loc_004AD4A8: push 00419CCCh
  loc_004AD4AD: mov ecx, var_24
  loc_004AD4B0: push ecx
  loc_004AD4B1: mov edx, var_C0
  loc_004AD4B7: push edx
  loc_004AD4B8: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD4BE: mov var_12C, eax
  loc_004AD4C4: jmp 004AD4D0h
  loc_004AD4C6: mov var_12C, 00000000h
  loc_004AD4D0: mov var_4, 0000003Fh
  loc_004AD4D7: lea eax, var_B8
  loc_004AD4DD: push eax
  loc_004AD4DE: mov ecx, var_24
  loc_004AD4E1: mov edx, [ecx]
  loc_004AD4E3: mov eax, var_24
  loc_004AD4E6: push eax
  loc_004AD4E7: call [edx+00000050h]
  loc_004AD4EA: fnclex
  loc_004AD4EC: mov var_C0, eax
  loc_004AD4F2: cmp var_C0, 00000000h
  loc_004AD4F9: jge 004AD51Bh
  loc_004AD4FB: push 00000050h
  loc_004AD4FD: push 00419CCCh
  loc_004AD502: mov ecx, var_24
  loc_004AD505: push ecx
  loc_004AD506: mov edx, var_C0
  loc_004AD50C: push edx
  loc_004AD50D: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD513: mov var_130, eax
  loc_004AD519: jmp 004AD525h
  loc_004AD51B: mov var_130, 00000000h
  loc_004AD525: movsx eax, var_B8
  loc_004AD52C: test eax, eax
  loc_004AD52E: jz 004AD5DFh
  loc_004AD534: mov var_4, 00000041h
  loc_004AD53B: call [00401270h] ; rtcBeep
  loc_004AD541: mov var_4, 00000043h
  loc_004AD548: mov var_6C, 80020004h
  loc_004AD54F: mov var_74, 0000000Ah
  loc_004AD556: mov var_5C, 80020004h
  loc_004AD55D: mov var_64, 0000000Ah
  loc_004AD564: mov var_8C, 0041F4D4h ; "BINGONET"
  loc_004AD56E: mov var_94, 00000008h
  loc_004AD578: lea edx, var_94
  loc_004AD57E: lea ecx, var_54
  loc_004AD581: call [0040130Ch] ; __vbaVarDup
  loc_004AD587: mov var_7C, 0041F510h ; "Parâmetros da Franqueadora não encontrados."
  loc_004AD58E: mov var_84, 00000008h
  loc_004AD598: lea edx, var_84
  loc_004AD59E: lea ecx, var_44
  loc_004AD5A1: call [0040130Ch] ; __vbaVarDup
  loc_004AD5A7: lea ecx, var_74
  loc_004AD5AA: push ecx
  loc_004AD5AB: lea edx, var_64
  loc_004AD5AE: push edx
  loc_004AD5AF: lea eax, var_54
  loc_004AD5B2: push eax
  loc_004AD5B3: push 00000030h
  loc_004AD5B5: lea ecx, var_44
  loc_004AD5B8: push ecx
  loc_004AD5B9: call [004010F4h] ; rtcMsgBox
  loc_004AD5BF: lea edx, var_74
  loc_004AD5C2: push edx
  loc_004AD5C3: lea eax, var_64
  loc_004AD5C6: push eax
  loc_004AD5C7: lea ecx, var_54
  loc_004AD5CA: push ecx
  loc_004AD5CB: lea edx, var_44
  loc_004AD5CE: push edx
  loc_004AD5CF: push 00000004h
  loc_004AD5D1: call [0040104Ch] ; __vbaFreeVarList
  loc_004AD5D7: add esp, 00000014h
  loc_004AD5DA: jmp 004ADA80h
  loc_004AD5DF: mov var_4, 0000004Bh
  loc_004AD5E6: lea eax, var_30
  loc_004AD5E9: push eax
  loc_004AD5EA: mov ecx, var_24
  loc_004AD5ED: mov edx, [ecx]
  loc_004AD5EF: mov eax, var_24
  loc_004AD5F2: push eax
  loc_004AD5F3: call [edx+00000054h]
  loc_004AD5F6: fnclex
  loc_004AD5F8: mov var_C0, eax
  loc_004AD5FE: cmp var_C0, 00000000h
  loc_004AD605: jge 004AD627h
  loc_004AD607: push 00000054h
  loc_004AD609: push 00419CCCh
  loc_004AD60E: mov ecx, var_24
  loc_004AD611: push ecx
  loc_004AD612: mov edx, var_C0
  loc_004AD618: push edx
  loc_004AD619: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD61F: mov var_134, eax
  loc_004AD625: jmp 004AD631h
  loc_004AD627: mov var_134, 00000000h
  loc_004AD631: mov eax, var_30
  loc_004AD634: mov var_C4, eax
  loc_004AD63A: mov var_7C, 0041C224h ; "Cd_Franquia"
  loc_004AD641: mov var_84, 00000008h
  loc_004AD64B: lea ecx, var_34
  loc_004AD64E: push ecx
  loc_004AD64F: mov eax, 00000010h
  loc_004AD654: call 0040C690h ; __vbaChkstk
  loc_004AD659: mov edx, esp
  loc_004AD65B: mov eax, var_84
  loc_004AD661: mov [edx], eax
  loc_004AD663: mov ecx, var_80
  loc_004AD666: mov [edx+00000004h], ecx
  loc_004AD669: mov eax, var_7C
  loc_004AD66C: mov [edx+00000008h], eax
  loc_004AD66F: mov ecx, var_78
  loc_004AD672: mov [edx+0000000Ch], ecx
  loc_004AD675: mov edx, var_C4
  loc_004AD67B: mov eax, [edx]
  loc_004AD67D: mov ecx, var_C4
  loc_004AD683: push ecx
  loc_004AD684: call [eax+00000028h]
  loc_004AD687: fnclex
  loc_004AD689: mov var_C8, eax
  loc_004AD68F: cmp var_C8, 00000000h
  loc_004AD696: jge 004AD6BBh
  loc_004AD698: push 00000028h
  loc_004AD69A: push 00419D9Ch
  loc_004AD69F: mov edx, var_C4
  loc_004AD6A5: push edx
  loc_004AD6A6: mov eax, var_C8
  loc_004AD6AC: push eax
  loc_004AD6AD: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD6B3: mov var_138, eax
  loc_004AD6B9: jmp 004AD6C5h
  loc_004AD6BB: mov var_138, 00000000h
  loc_004AD6C5: mov ecx, var_34
  loc_004AD6C8: mov var_CC, ecx
  loc_004AD6CE: lea edx, var_44
  loc_004AD6D1: push edx
  loc_004AD6D2: mov eax, var_CC
  loc_004AD6D8: mov ecx, [eax]
  loc_004AD6DA: mov edx, var_CC
  loc_004AD6E0: push edx
  loc_004AD6E1: call [ecx+00000034h]
  loc_004AD6E4: fnclex
  loc_004AD6E6: mov var_D0, eax
  loc_004AD6EC: cmp var_D0, 00000000h
  loc_004AD6F3: jge 004AD718h
  loc_004AD6F5: push 00000034h
  loc_004AD6F7: push 00419CDCh
  loc_004AD6FC: mov eax, var_CC
  loc_004AD702: push eax
  loc_004AD703: mov ecx, var_D0
  loc_004AD709: push ecx
  loc_004AD70A: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD710: mov var_13C, eax
  loc_004AD716: jmp 004AD722h
  loc_004AD718: mov var_13C, 00000000h
  loc_004AD722: lea edx, var_44
  loc_004AD725: push edx
  loc_004AD726: call [004012E8h] ; __vbaI4Var
  loc_004AD72C: mov [004DC280h], eax
  loc_004AD731: lea eax, var_34
  loc_004AD734: push eax
  loc_004AD735: lea ecx, var_30
  loc_004AD738: push ecx
  loc_004AD739: push 00000002h
  loc_004AD73B: call [00401058h] ; __vbaFreeObjList
  loc_004AD741: add esp, 0000000Ch
  loc_004AD744: lea ecx, var_44
  loc_004AD747: call [00401034h] ; __vbaFreeVar
  loc_004AD74D: mov var_4, 0000004Dh
  loc_004AD754: mov var_B8, 0004h
  loc_004AD75D: mov var_7C, 004DC280h
  loc_004AD764: mov var_84, 00004003h
  loc_004AD76E: lea edx, var_B8
  loc_004AD774: push edx
  loc_004AD775: lea eax, var_84
  loc_004AD77B: push eax
  loc_004AD77C: lea ecx, var_44
  loc_004AD77F: push ecx
  loc_004AD780: call 004ADD10h
  loc_004AD785: mov edx, 0041EFC0h ; "0107"
  loc_004AD78A: lea ecx, var_2C
  loc_004AD78D: call [004012B8h] ; __vbaStrCopy
  loc_004AD793: lea edx, var_44
  loc_004AD796: push edx
  loc_004AD797: call [00401040h] ; __vbaStrVarMove
  loc_004AD79D: mov edx, eax
  loc_004AD79F: lea ecx, var_28
  loc_004AD7A2: call [00401358h] ; __vbaStrMove
  loc_004AD7A8: push 004DC284h
  loc_004AD7AD: lea eax, var_2C
  loc_004AD7B0: push eax
  loc_004AD7B1: lea ecx, var_28
  loc_004AD7B4: push ecx
  loc_004AD7B5: call 00489B40h
  loc_004AD7BA: lea edx, var_2C
  loc_004AD7BD: push edx
  loc_004AD7BE: lea eax, var_28
  loc_004AD7C1: push eax
  loc_004AD7C2: push 00000002h
  loc_004AD7C4: call [004012C8h] ; __vbaFreeStrList
  loc_004AD7CA: add esp, 0000000Ch
  loc_004AD7CD: lea ecx, var_44
  loc_004AD7D0: call [00401034h] ; __vbaFreeVar
  loc_004AD7D6: mov var_4, 00000051h
  loc_004AD7DD: mov ecx, var_24
  loc_004AD7E0: mov edx, [ecx]
  loc_004AD7E2: mov eax, var_24
  loc_004AD7E5: push eax
  loc_004AD7E6: call [edx+00000080h]
  loc_004AD7EC: fnclex
  loc_004AD7EE: mov var_C0, eax
  loc_004AD7F4: cmp var_C0, 00000000h
  loc_004AD7FB: jge 004AD820h
  loc_004AD7FD: push 00000080h
  loc_004AD802: push 00419CCCh
  loc_004AD807: mov ecx, var_24
  loc_004AD80A: push ecx
  loc_004AD80B: mov edx, var_C0
  loc_004AD811: push edx
  loc_004AD812: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD818: mov var_140, eax
  loc_004AD81E: jmp 004AD82Ah
  loc_004AD820: mov var_140, 00000000h
  loc_004AD82A: mov var_4, 00000053h
  loc_004AD831: push 00419CBCh
  loc_004AD836: push 00000000h
  loc_004AD838: call [0040135Ch] ; __vbaCastObj
  loc_004AD83E: push eax
  loc_004AD83F: lea eax, var_24
  loc_004AD842: push eax
  loc_004AD843: call [004010FCh] ; __vbaObjSet
  loc_004AD849: mov var_4, 00000055h
  loc_004AD850: mov edx, 0041EA0Ch ; "SORTEIO"
  loc_004AD855: lea ecx, var_2C
  loc_004AD858: call [004012B8h] ; __vbaStrCopy
  loc_004AD85E: mov edx, 0041D390h ; "BINGO"
  loc_004AD863: lea ecx, var_28
  loc_004AD866: call [004012B8h] ; __vbaStrCopy
  loc_004AD86C: lea ecx, var_2C
  loc_004AD86F: push ecx
  loc_004AD870: lea edx, var_28
  loc_004AD873: push edx
  loc_004AD874: call 00483880h
  loc_004AD879: lea eax, var_2C
  loc_004AD87C: push eax
  loc_004AD87D: lea ecx, var_28
  loc_004AD880: push ecx
  loc_004AD881: push 00000002h
  loc_004AD883: call [004012C8h] ; __vbaFreeStrList
  loc_004AD889: add esp, 0000000Ch
  loc_004AD88C: mov var_4, 00000057h
  loc_004AD893: cmp [004DCB20h], 00000000h
  loc_004AD89A: jnz 004AD8B8h
  loc_004AD89C: push 004DCB20h
  loc_004AD8A1: push 00419C8Ch
  loc_004AD8A6: call [0040129Ch] ; __vbaNew2
  loc_004AD8AC: mov var_144, 004DCB20h
  loc_004AD8B6: jmp 004AD8C2h
  loc_004AD8B8: mov var_144, 004DCB20h
  loc_004AD8C2: mov edx, var_144
  loc_004AD8C8: mov eax, [edx]
  loc_004AD8CA: mov var_C0, eax
  loc_004AD8D0: cmp [004DC16Ch], 00000000h
  loc_004AD8D7: jnz 004AD8F5h
  loc_004AD8D9: push 004DC16Ch
  loc_004AD8DE: push 0040CF40h
  loc_004AD8E3: call [0040129Ch] ; __vbaNew2
  loc_004AD8E9: mov var_148, 004DC16Ch
  loc_004AD8F3: jmp 004AD8FFh
  loc_004AD8F5: mov var_148, 004DC16Ch
  loc_004AD8FF: mov ecx, var_148
  loc_004AD905: mov edx, [ecx]
  loc_004AD907: push edx
  loc_004AD908: lea eax, var_30
  loc_004AD90B: push eax
  loc_004AD90C: call [00401108h] ; __vbaObjSetAddref
  loc_004AD912: push eax
  loc_004AD913: mov ecx, var_C0
  loc_004AD919: mov edx, [ecx]
  loc_004AD91B: mov eax, var_C0
  loc_004AD921: push eax
  loc_004AD922: call [edx+0000000Ch]
  loc_004AD925: fnclex
  loc_004AD927: mov var_C4, eax
  loc_004AD92D: cmp var_C4, 00000000h
  loc_004AD934: jge 004AD959h
  loc_004AD936: push 0000000Ch
  loc_004AD938: push 00419C7Ch
  loc_004AD93D: mov ecx, var_C0
  loc_004AD943: push ecx
  loc_004AD944: mov edx, var_C4
  loc_004AD94A: push edx
  loc_004AD94B: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD951: mov var_14C, eax
  loc_004AD957: jmp 004AD963h
  loc_004AD959: mov var_14C, 00000000h
  loc_004AD963: lea ecx, var_30
  loc_004AD966: call [004013ACh] ; __vbaFreeObj
  loc_004AD96C: mov var_4, 00000059h
  loc_004AD973: cmp [004DC0FCh], 00000000h
  loc_004AD97A: jnz 004AD998h
  loc_004AD97C: push 004DC0FCh
  loc_004AD981: push 004151B0h
  loc_004AD986: call [0040129Ch] ; __vbaNew2
  loc_004AD98C: mov var_150, 004DC0FCh
  loc_004AD996: jmp 004AD9A2h
  loc_004AD998: mov var_150, 004DC0FCh
  loc_004AD9A2: mov eax, var_150
  loc_004AD9A8: mov ecx, [eax]
  loc_004AD9AA: mov var_C0, ecx
  loc_004AD9B0: mov var_8C, 80020004h
  loc_004AD9BA: mov var_94, 0000000Ah
  loc_004AD9C4: mov var_7C, 80020004h
  loc_004AD9CB: mov var_84, 0000000Ah
  loc_004AD9D5: mov eax, 00000010h
  loc_004AD9DA: call 0040C690h ; __vbaChkstk
  loc_004AD9DF: mov edx, esp
  loc_004AD9E1: mov eax, var_94
  loc_004AD9E7: mov [edx], eax
  loc_004AD9E9: mov ecx, var_90
  loc_004AD9EF: mov [edx+00000004h], ecx
  loc_004AD9F2: mov eax, var_8C
  loc_004AD9F8: mov [edx+00000008h], eax
  loc_004AD9FB: mov ecx, var_88
  loc_004ADA01: mov [edx+0000000Ch], ecx
  loc_004ADA04: mov eax, 00000010h
  loc_004ADA09: call 0040C690h ; __vbaChkstk
  loc_004ADA0E: mov edx, esp
  loc_004ADA10: mov eax, var_84
  loc_004ADA16: mov [edx], eax
  loc_004ADA18: mov ecx, var_80
  loc_004ADA1B: mov [edx+00000004h], ecx
  loc_004ADA1E: mov eax, var_7C
  loc_004ADA21: mov [edx+00000008h], eax
  loc_004ADA24: mov ecx, var_78
  loc_004ADA27: mov [edx+0000000Ch], ecx
  loc_004ADA2A: mov edx, var_C0
  loc_004ADA30: mov eax, [edx]
  loc_004ADA32: mov ecx, var_C0
  loc_004ADA38: push ecx
  loc_004ADA39: call [eax+000002B0h]
  loc_004ADA3F: fnclex
  loc_004ADA41: mov var_C4, eax
  loc_004ADA47: cmp var_C4, 00000000h
  loc_004ADA4E: jge 004ADA76h
  loc_004ADA50: push 000002B0h
  loc_004ADA55: push 004196DCh
  loc_004ADA5A: mov edx, var_C0
  loc_004ADA60: push edx
  loc_004ADA61: mov eax, var_C4
  loc_004ADA67: push eax
  loc_004ADA68: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ADA6E: mov var_154, eax
  loc_004ADA74: jmp 004ADA80h
  loc_004ADA76: mov var_154, 00000000h
  loc_004ADA80: jmp 004ADC82h
  loc_004ADA85: mov var_4, 0000005Eh
  loc_004ADA8C: mov edx, 0041F378h ; "Main"
  loc_004ADA91: lea ecx, var_2C
  loc_004ADA94: call [004012B8h] ; __vbaStrCopy
  loc_004ADA9A: mov edx, 0041854Ch ; "basSORTEIO"
  loc_004ADA9F: lea ecx, var_28
  loc_004ADAA2: call [004012B8h] ; __vbaStrCopy
  loc_004ADAA8: lea ecx, var_2C
  loc_004ADAAB: push ecx
  loc_004ADAAC: lea edx, var_28
  loc_004ADAAF: push edx
  loc_004ADAB0: call 004D89D0h
  loc_004ADAB5: mov var_DC, eax
  loc_004ADABB: lea eax, var_2C
  loc_004ADABE: push eax
  loc_004ADABF: lea ecx, var_28
  loc_004ADAC2: push ecx
  loc_004ADAC3: push 00000002h
  loc_004ADAC5: call [004012C8h] ; __vbaFreeStrList
  loc_004ADACB: add esp, 0000000Ch
  loc_004ADACE: mov edx, var_DC
  loc_004ADAD4: mov var_158, edx
  loc_004ADADA: cmp var_158, 00000003h
  loc_004ADAE1: jz 004ADB07h
  loc_004ADAE3: cmp var_158, 00000004h
  loc_004ADAEA: jz 004ADC62h
  loc_004ADAF0: cmp var_158, 00000005h
  loc_004ADAF7: jz 004ADC73h
  loc_004ADAFD: jmp 004ADC82h
  loc_004ADB02: jmp 004ADC82h
  loc_004ADB07: mov var_4, 00000060h
  loc_004ADB0E: call [004012DCh] ; rtcErrObj
  loc_004ADB14: push eax
  loc_004ADB15: lea eax, var_34
  loc_004ADB18: push eax
  loc_004ADB19: call [004010FCh] ; __vbaObjSet
  loc_004ADB1F: mov var_C8, eax
  loc_004ADB25: mov var_6C, 80020004h
  loc_004ADB2C: mov var_74, 0000000Ah
  loc_004ADB33: mov var_5C, 80020004h
  loc_004ADB3A: mov var_64, 0000000Ah
  loc_004ADB41: mov var_4C, 80020004h
  loc_004ADB48: mov var_54, 0000000Ah
  loc_004ADB4F: mov var_3C, 80020004h
  loc_004ADB56: mov var_44, 0000000Ah
  loc_004ADB5D: call [004012DCh] ; rtcErrObj
  loc_004ADB63: push eax
  loc_004ADB64: lea ecx, var_30
  loc_004ADB67: push ecx
  loc_004ADB68: call [004010FCh] ; __vbaObjSet
  loc_004ADB6E: mov var_C0, eax
  loc_004ADB74: lea edx, var_BC
  loc_004ADB7A: push edx
  loc_004ADB7B: mov eax, var_C0
  loc_004ADB81: mov ecx, [eax]
  loc_004ADB83: mov edx, var_C0
  loc_004ADB89: push edx
  loc_004ADB8A: call [ecx+0000001Ch]
  loc_004ADB8D: fnclex
  loc_004ADB8F: mov var_C4, eax
  loc_004ADB95: cmp var_C4, 00000000h
  loc_004ADB9C: jge 004ADBC1h
  loc_004ADB9E: push 0000001Ch
  loc_004ADBA0: push 004188D4h
  loc_004ADBA5: mov eax, var_C0
  loc_004ADBAB: push eax
  loc_004ADBAC: mov ecx, var_C4
  loc_004ADBB2: push ecx
  loc_004ADBB3: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ADBB9: mov var_15C, eax
  loc_004ADBBF: jmp 004ADBCBh
  loc_004ADBC1: mov var_15C, 00000000h
  loc_004ADBCB: lea edx, var_74
  loc_004ADBCE: push edx
  loc_004ADBCF: lea eax, var_64
  loc_004ADBD2: push eax
  loc_004ADBD3: lea ecx, var_54
  loc_004ADBD6: push ecx
  loc_004ADBD7: lea edx, var_44
  loc_004ADBDA: push edx
  loc_004ADBDB: mov eax, var_BC
  loc_004ADBE1: push eax
  loc_004ADBE2: mov ecx, var_C8
  loc_004ADBE8: mov edx, [ecx]
  loc_004ADBEA: mov eax, var_C8
  loc_004ADBF0: push eax
  loc_004ADBF1: call [edx+00000044h]
  loc_004ADBF4: fnclex
  loc_004ADBF6: mov var_CC, eax
  loc_004ADBFC: cmp var_CC, 00000000h
  loc_004ADC03: jge 004ADC28h
  loc_004ADC05: push 00000044h
  loc_004ADC07: push 004188D4h
  loc_004ADC0C: mov ecx, var_C8
  loc_004ADC12: push ecx
  loc_004ADC13: mov edx, var_CC
  loc_004ADC19: push edx
  loc_004ADC1A: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ADC20: mov var_160, eax
  loc_004ADC26: jmp 004ADC32h
  loc_004ADC28: mov var_160, 00000000h
  loc_004ADC32: lea eax, var_34
  loc_004ADC35: push eax
  loc_004ADC36: lea ecx, var_30
  loc_004ADC39: push ecx
  loc_004ADC3A: push 00000002h
  loc_004ADC3C: call [00401058h] ; __vbaFreeObjList
  loc_004ADC42: add esp, 0000000Ch
  loc_004ADC45: lea edx, var_74
  loc_004ADC48: push edx
  loc_004ADC49: lea eax, var_64
  loc_004ADC4C: push eax
  loc_004ADC4D: lea ecx, var_54
  loc_004ADC50: push ecx
  loc_004ADC51: lea edx, var_44
  loc_004ADC54: push edx
  loc_004ADC55: push 00000004h
  loc_004ADC57: call [0040104Ch] ; __vbaFreeVarList
  loc_004ADC5D: add esp, 00000014h
  loc_004ADC60: jmp 004ADC82h
  loc_004ADC62: mov var_4, 00000062h
  loc_004ADC69: push FFFFFFFEh
  loc_004ADC6B: call [0040107Ch] ; __vbaResume
  loc_004ADC71: jmp 004ADC82h
  loc_004ADC73: mov var_4, 00000064h
  loc_004ADC7A: push FFFFFFFFh
  loc_004ADC7C: call [0040107Ch] ; __vbaResume
  loc_004ADC82: call [004010E0h] ; __vbaExitProc
  loc_004ADC88: fwait
  loc_004ADC89: push 004ADCF5h
  loc_004ADC8E: jmp 004ADCD2h
  loc_004ADC90: lea eax, var_2C
  loc_004ADC93: push eax
  loc_004ADC94: lea ecx, var_28
  loc_004ADC97: push ecx
  loc_004ADC98: push 00000002h
  loc_004ADC9A: call [004012C8h] ; __vbaFreeStrList
  loc_004ADCA0: add esp, 0000000Ch
  loc_004ADCA3: lea edx, var_34
  loc_004ADCA6: push edx
  loc_004ADCA7: lea eax, var_30
  loc_004ADCAA: push eax
  loc_004ADCAB: push 00000002h
  loc_004ADCAD: call [00401058h] ; __vbaFreeObjList
  loc_004ADCB3: add esp, 0000000Ch
  loc_004ADCB6: lea ecx, var_74
  loc_004ADCB9: push ecx
  loc_004ADCBA: lea edx, var_64
  loc_004ADCBD: push edx
  loc_004ADCBE: lea eax, var_54
  loc_004ADCC1: push eax
  loc_004ADCC2: lea ecx, var_44
  loc_004ADCC5: push ecx
  loc_004ADCC6: push 00000004h
  loc_004ADCC8: call [0040104Ch] ; __vbaFreeVarList
  loc_004ADCCE: add esp, 00000014h
  loc_004ADCD1: ret
  loc_004ADCD2: lea edx, var_D8
  loc_004ADCD8: push edx
  loc_004ADCD9: lea eax, var_D4
  loc_004ADCDF: push eax
  loc_004ADCE0: push 00000002h
  loc_004ADCE2: call [00401058h] ; __vbaFreeObjList
  loc_004ADCE8: add esp, 0000000Ch
  loc_004ADCEB: lea ecx, var_24
  loc_004ADCEE: call [004013ACh] ; __vbaFreeObj
  loc_004ADCF4: ret
  loc_004ADCF5: mov ecx, var_20
  loc_004ADCF8: mov fs:[00000000h], ecx
  loc_004ADCFF: pop edi
  loc_004ADD00: pop esi
  loc_004ADD01: pop ebx
  loc_004ADD02: mov esp, ebp
  loc_004ADD04: pop ebp
  loc_004ADD05: ret
  loc_004ADD06: int 03h
  loc_004ADD07: int 03h
  loc_004ADD08: int 03h
  loc_004ADD09: int 03h
  loc_004ADD0A: int 03h
  loc_004ADD0B: int 03h
  loc_004ADD0C: int 03h
  loc_004ADD0D: int 03h
  loc_004ADD0E: int 03h
  loc_004ADD0F: int 03h
  loc_004ADD10: push ebp
  loc_004ADD11: mov ebp, esp
  loc_004ADD13: sub esp, 00000018h
  loc_004ADD16: push 0040C696h ; __vbaExceptHandler
  loc_004ADD1B: mov eax, fs:[00000000h]
  loc_004ADD21: push eax
  loc_004ADD22: mov fs:[00000000h], esp
  loc_004ADD29: mov eax, 000000D8h
  loc_004ADD2E: call 0040C690h ; __vbaChkstk
  loc_004ADD33: push ebx
  loc_004ADD34: push esi
  loc_004ADD35: push edi
  loc_004ADD36: mov var_18, esp
  loc_004ADD39: mov var_14, 00406F98h ; "|"
  loc_004ADD40: mov var_10, 00000000h
  loc_004ADD47: mov var_C, 00000000h
  loc_004ADD4E: mov var_4, 00000001h
  loc_004ADD55: mov var_4, 00000002h
  loc_004ADD5C: push 00000001h
  loc_004ADD5E: call [004010F8h] ; __vbaOnError
  loc_004ADD64: mov var_4, 00000004h
  loc_004ADD6B: mov var_88, 0041CCE8h
  loc_004ADD75: mov var_90, 00000008h
  loc_004ADD7F: lea edx, var_90
  loc_004ADD85: lea ecx, var_50
  loc_004ADD88: call [0040130Ch] ; __vbaVarDup
  loc_004ADD8E: lea eax, var_50
  loc_004ADD91: push eax
  loc_004ADD92: mov ecx, arg_10
  loc_004ADD95: movsx edx, [ecx]
  loc_004ADD98: push edx
  loc_004ADD99: lea eax, var_60
  loc_004ADD9C: push eax
  loc_004ADD9D: call [00401248h] ; rtcStringVar
  loc_004ADDA3: push 00000001h
  loc_004ADDA5: push 00000001h
  loc_004ADDA7: lea ecx, var_60
  loc_004ADDAA: push ecx
  loc_004ADDAB: mov edx, arg_C
  loc_004ADDAE: push edx
  loc_004ADDAF: lea eax, var_70
  loc_004ADDB2: push eax
  loc_004ADDB3: call [00401094h] ; rtcVarFromFormatVar
  loc_004ADDB9: lea edx, var_70
  loc_004ADDBC: lea ecx, var_30
  loc_004ADDBF: call [00401028h] ; __vbaVarMove
  loc_004ADDC5: lea ecx, var_60
  loc_004ADDC8: push ecx
  loc_004ADDC9: lea edx, var_50
  loc_004ADDCC: push edx
  loc_004ADDCD: push 00000002h
  loc_004ADDCF: call [0040104Ch] ; __vbaFreeVarList
  loc_004ADDD5: add esp, 0000000Ch
  loc_004ADDD8: jmp 004ADFDAh
  loc_004ADDDD: mov var_4, 00000007h
  loc_004ADDE4: mov edx, 0041CCD4h ; "StrZero"
  loc_004ADDE9: lea ecx, var_38
  loc_004ADDEC: call [004012B8h] ; __vbaStrCopy
  loc_004ADDF2: mov edx, 00418568h ; "Rotinas"
  loc_004ADDF7: lea ecx, var_34
  loc_004ADDFA: call [004012B8h] ; __vbaStrCopy
  loc_004ADE00: lea eax, var_38
  loc_004ADE03: push eax
  loc_004ADE04: lea ecx, var_34
  loc_004ADE07: push ecx
  loc_004ADE08: call 004D89D0h
  loc_004ADE0D: mov var_D8, eax
  loc_004ADE13: lea edx, var_38
  loc_004ADE16: push edx
  loc_004ADE17: lea eax, var_34
  loc_004ADE1A: push eax
  loc_004ADE1B: push 00000002h
  loc_004ADE1D: call [004012C8h] ; __vbaFreeStrList
  loc_004ADE23: add esp, 0000000Ch
  loc_004ADE26: mov ecx, var_D8
  loc_004ADE2C: mov var_F0, ecx
  loc_004ADE32: cmp var_F0, 00000003h
  loc_004ADE39: jz 004ADE5Fh
  loc_004ADE3B: cmp var_F0, 00000004h
  loc_004ADE42: jz 004ADFBAh
  loc_004ADE48: cmp var_F0, 00000005h
  loc_004ADE4F: jz 004ADFCBh
  loc_004ADE55: jmp 004ADFDAh
  loc_004ADE5A: jmp 004ADFDAh
  loc_004ADE5F: mov var_4, 00000009h
  loc_004ADE66: call [004012DCh] ; rtcErrObj
  loc_004ADE6C: push eax
  loc_004ADE6D: lea edx, var_40
  loc_004ADE70: push edx
  loc_004ADE71: call [004010FCh] ; __vbaObjSet
  loc_004ADE77: mov var_D0, eax
  loc_004ADE7D: mov var_78, 80020004h
  loc_004ADE84: mov var_80, 0000000Ah
  loc_004ADE8B: mov var_68, 80020004h
  loc_004ADE92: mov var_70, 0000000Ah
  loc_004ADE99: mov var_58, 80020004h
  loc_004ADEA0: mov var_60, 0000000Ah
  loc_004ADEA7: mov var_48, 80020004h
  loc_004ADEAE: mov var_50, 0000000Ah
  loc_004ADEB5: call [004012DCh] ; rtcErrObj
  loc_004ADEBB: push eax
  loc_004ADEBC: lea eax, var_3C
  loc_004ADEBF: push eax
  loc_004ADEC0: call [004010FCh] ; __vbaObjSet
  loc_004ADEC6: mov var_C8, eax
  loc_004ADECC: lea ecx, var_C4
  loc_004ADED2: push ecx
  loc_004ADED3: mov edx, var_C8
  loc_004ADED9: mov eax, [edx]
  loc_004ADEDB: mov ecx, var_C8
  loc_004ADEE1: push ecx
  loc_004ADEE2: call [eax+0000001Ch]
  loc_004ADEE5: fnclex
  loc_004ADEE7: mov var_CC, eax
  loc_004ADEED: cmp var_CC, 00000000h
  loc_004ADEF4: jge 004ADF19h
  loc_004ADEF6: push 0000001Ch
  loc_004ADEF8: push 004188D4h
  loc_004ADEFD: mov edx, var_C8
  loc_004ADF03: push edx
  loc_004ADF04: mov eax, var_CC
  loc_004ADF0A: push eax
  loc_004ADF0B: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ADF11: mov var_F4, eax
  loc_004ADF17: jmp 004ADF23h
  loc_004ADF19: mov var_F4, 00000000h
  loc_004ADF23: lea ecx, var_80
  loc_004ADF26: push ecx
  loc_004ADF27: lea edx, var_70
  loc_004ADF2A: push edx
  loc_004ADF2B: lea eax, var_60
  loc_004ADF2E: push eax
  loc_004ADF2F: lea ecx, var_50
  loc_004ADF32: push ecx
  loc_004ADF33: mov edx, var_C4
  loc_004ADF39: push edx
  loc_004ADF3A: mov eax, var_D0
  loc_004ADF40: mov ecx, [eax]
  loc_004ADF42: mov edx, var_D0
  loc_004ADF48: push edx
  loc_004ADF49: call [ecx+00000044h]
  loc_004ADF4C: fnclex
  loc_004ADF4E: mov var_D4, eax
  loc_004ADF54: cmp var_D4, 00000000h
  loc_004ADF5B: jge 004ADF80h
  loc_004ADF5D: push 00000044h
  loc_004ADF5F: push 004188D4h
  loc_004ADF64: mov eax, var_D0
  loc_004ADF6A: push eax
  loc_004ADF6B: mov ecx, var_D4
  loc_004ADF71: push ecx
  loc_004ADF72: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ADF78: mov var_F8, eax
  loc_004ADF7E: jmp 004ADF8Ah
  loc_004ADF80: mov var_F8, 00000000h
  loc_004ADF8A: lea edx, var_40
  loc_004ADF8D: push edx
  loc_004ADF8E: lea eax, var_3C
  loc_004ADF91: push eax
  loc_004ADF92: push 00000002h
  loc_004ADF94: call [00401058h] ; __vbaFreeObjList
  loc_004ADF9A: add esp, 0000000Ch
  loc_004ADF9D: lea ecx, var_80
  loc_004ADFA0: push ecx
  loc_004ADFA1: lea edx, var_70
  loc_004ADFA4: push edx
  loc_004ADFA5: lea eax, var_60
  loc_004ADFA8: push eax
  loc_004ADFA9: lea ecx, var_50
  loc_004ADFAC: push ecx
  loc_004ADFAD: push 00000004h
  loc_004ADFAF: call [0040104Ch] ; __vbaFreeVarList
  loc_004ADFB5: add esp, 00000014h
  loc_004ADFB8: jmp 004ADFDAh
  loc_004ADFBA: mov var_4, 0000000Bh
  loc_004ADFC1: push FFFFFFFEh
  loc_004ADFC3: call [0040107Ch] ; __vbaResume
  loc_004ADFC9: jmp 004ADFDAh
  loc_004ADFCB: mov var_4, 0000000Dh
  loc_004ADFD2: push FFFFFFFFh
  loc_004ADFD4: call [0040107Ch] ; __vbaResume
  loc_004ADFDA: call [004010E0h] ; __vbaExitProc
  loc_004ADFE0: push 004AE03Dh
  loc_004ADFE5: jmp 004AE03Ch
  loc_004ADFE7: mov edx, var_10
  loc_004ADFEA: and edx, 00000004h
  loc_004ADFED: test edx, edx
  loc_004ADFEF: jz 004ADFFAh
  loc_004ADFF1: lea ecx, var_30
  loc_004ADFF4: call [00401034h] ; __vbaFreeVar
  loc_004ADFFA: lea eax, var_38
  loc_004ADFFD: push eax
  loc_004ADFFE: lea ecx, var_34
  loc_004AE001: push ecx
  loc_004AE002: push 00000002h
  loc_004AE004: call [004012C8h] ; __vbaFreeStrList
  loc_004AE00A: add esp, 0000000Ch
  loc_004AE00D: lea edx, var_40
  loc_004AE010: push edx
  loc_004AE011: lea eax, var_3C
  loc_004AE014: push eax
  loc_004AE015: push 00000002h
  loc_004AE017: call [00401058h] ; __vbaFreeObjList
  loc_004AE01D: add esp, 0000000Ch
  loc_004AE020: lea ecx, var_80
  loc_004AE023: push ecx
  loc_004AE024: lea edx, var_70
  loc_004AE027: push edx
  loc_004AE028: lea eax, var_60
  loc_004AE02B: push eax
  loc_004AE02C: lea ecx, var_50
  loc_004AE02F: push ecx
  loc_004AE030: push 00000004h
  loc_004AE032: call [0040104Ch] ; __vbaFreeVarList
  loc_004AE038: add esp, 00000014h
  loc_004AE03B: ret
  loc_004AE03C: ret
  loc_004AE03D: mov edx, arg_8
  loc_004AE040: mov eax, var_30
  loc_004AE043: mov [edx], eax
  loc_004AE045: mov ecx, var_2C
  loc_004AE048: mov [edx+00000004h], ecx
  loc_004AE04B: mov eax, var_28
  loc_004AE04E: mov [edx+00000008h], eax
  loc_004AE051: mov ecx, var_24
  loc_004AE054: mov [edx+0000000Ch], ecx
  loc_004AE057: mov eax, arg_8
  loc_004AE05A: mov ecx, var_20
  loc_004AE05D: mov fs:[00000000h], ecx
  loc_004AE064: pop edi
  loc_004AE065: pop esi
  loc_004AE066: pop ebx
  loc_004AE067: mov esp, ebp
  loc_004AE069: pop ebp
  loc_004AE06A: retn 000Ch
End Sub

Private Sub Proc_11_16_4ACC40() '4ACC40
  loc_004ACC40: push ebp
  loc_004ACC41: mov ebp, esp
  loc_004ACC43: sub esp, 00000018h
  loc_004ACC46: push 0040C696h ; __vbaExceptHandler
  loc_004ACC4B: mov eax, fs:[00000000h]
  loc_004ACC51: push eax
  loc_004ACC52: mov fs:[00000000h], esp
  loc_004ACC59: mov eax, 00000140h
  loc_004ACC5E: call 0040C690h ; __vbaChkstk
  loc_004ACC63: push ebx
  loc_004ACC64: push esi
  loc_004ACC65: push edi
  loc_004ACC66: mov var_18, esp
  loc_004ACC69: mov var_14, 00406CF8h
  loc_004ACC70: mov var_10, 00000000h
  loc_004ACC77: mov var_C, 00000000h
  loc_004ACC7E: mov var_4, 00000001h
  loc_004ACC85: mov var_4, 00000002h
  loc_004ACC8C: push 00000001h
  loc_004ACC8E: call [004010F8h] ; __vbaOnError
  loc_004ACC94: mov var_4, 00000004h
  loc_004ACC9B: mov [004DC27Ch], FFFFFFh
  loc_004ACCA4: mov var_4, 00000006h
  loc_004ACCAB: cmp [004DC0A8h], 00000000h
  loc_004ACCB2: jnz 004ACCD0h
  loc_004ACCB4: push 004DC0A8h
  loc_004ACCB9: push 00419654h
  loc_004ACCBE: call [0040129Ch] ; __vbaNew2
  loc_004ACCC4: mov var_F4, 004DC0A8h
  loc_004ACCCE: jmp 004ACCDAh
  loc_004ACCD0: mov var_F4, 004DC0A8h
  loc_004ACCDA: mov eax, var_F4
  loc_004ACCE0: mov ecx, [eax]
  loc_004ACCE2: push ecx
  loc_004ACCE3: lea edx, var_D4
  loc_004ACCE9: push edx
  loc_004ACCEA: call [00401108h] ; __vbaObjSetAddref
  loc_004ACCF0: mov var_4, 00000008h
  loc_004ACCF7: call 00485DD0h
  loc_004ACCFC: mov var_4, 0000000Ah
  loc_004ACD03: push 0041DEB0h ; "SQLOLEDB"
  loc_004ACD08: mov eax, var_D4
  loc_004ACD0E: mov ecx, [eax]
  loc_004ACD10: mov edx, var_D4
  loc_004ACD16: push edx
  loc_004ACD17: call [ecx+00000084h]
  loc_004ACD1D: fnclex
  loc_004ACD1F: mov var_C0, eax
  loc_004ACD25: cmp var_C0, 00000000h
  loc_004ACD2C: jge 004ACD54h
  loc_004ACD2E: push 00000084h
  loc_004ACD33: push 00418F44h
  loc_004ACD38: mov eax, var_D4
  loc_004ACD3E: push eax
  loc_004ACD3F: mov ecx, var_C0
  loc_004ACD45: push ecx
  loc_004ACD46: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ACD4C: mov var_F8, eax
  loc_004ACD52: jmp 004ACD5Eh
  loc_004ACD54: mov var_F8, 00000000h
  loc_004ACD5E: mov var_4, 0000000Ch
  loc_004ACD65: mov edx, [004DC0ACh]
  loc_004ACD6B: push edx
  loc_004ACD6C: mov eax, var_D4
  loc_004ACD72: mov ecx, [eax]
  loc_004ACD74: mov edx, var_D4
  loc_004ACD7A: push edx
  loc_004ACD7B: call [ecx+00000024h]
  loc_004ACD7E: fnclex
  loc_004ACD80: mov var_C0, eax
  loc_004ACD86: cmp var_C0, 00000000h
  loc_004ACD8D: jge 004ACDB2h
  loc_004ACD8F: push 00000024h
  loc_004ACD91: push 00418F44h
  loc_004ACD96: mov eax, var_D4
  loc_004ACD9C: push eax
  loc_004ACD9D: mov ecx, var_C0
  loc_004ACDA3: push ecx
  loc_004ACDA4: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ACDAA: mov var_FC, eax
  loc_004ACDB0: jmp 004ACDBCh
  loc_004ACDB2: mov var_FC, 00000000h
  loc_004ACDBC: mov var_4, 0000000Eh
  loc_004ACDC3: push FFFFFFFFh
  loc_004ACDC5: push 00418F58h
  loc_004ACDCA: push 00418F58h
  loc_004ACDCF: push 00418F58h
  loc_004ACDD4: mov edx, var_D4
  loc_004ACDDA: mov eax, [edx]
  loc_004ACDDC: mov ecx, var_D4
  loc_004ACDE2: push ecx
  loc_004ACDE3: call [eax+00000050h]
  loc_004ACDE6: fnclex
  loc_004ACDE8: mov var_C0, eax
  loc_004ACDEE: cmp var_C0, 00000000h
  loc_004ACDF5: jge 004ACE1Ah
  loc_004ACDF7: push 00000050h
  loc_004ACDF9: push 00418F44h
  loc_004ACDFE: mov edx, var_D4
  loc_004ACE04: push edx
  loc_004ACE05: mov eax, var_C0
  loc_004ACE0B: push eax
  loc_004ACE0C: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ACE12: mov var_100, eax
  loc_004ACE18: jmp 004ACE24h
  loc_004ACE1A: mov var_100, 00000000h
  loc_004ACE24: mov var_4, 00000010h
  loc_004ACE2B: lea ecx, var_BC
  loc_004ACE31: push ecx
  loc_004ACE32: mov edx, var_D4
  loc_004ACE38: mov eax, [edx]
  loc_004ACE3A: mov ecx, var_D4
  loc_004ACE40: push ecx
  loc_004ACE41: call [eax+00000088h]
  loc_004ACE47: fnclex
  loc_004ACE49: mov var_C0, eax
  loc_004ACE4F: cmp var_C0, 00000000h
  loc_004ACE56: jge 004ACE7Eh
  loc_004ACE58: push 00000088h
  loc_004ACE5D: push 00418F44h
  loc_004ACE62: mov edx, var_D4
  loc_004ACE68: push edx
  loc_004ACE69: mov eax, var_C0
  loc_004ACE6F: push eax
  loc_004ACE70: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ACE76: mov var_104, eax
  loc_004ACE7C: jmp 004ACE88h
  loc_004ACE7E: mov var_104, 00000000h
  loc_004ACE88: cmp var_BC, 00000000h
  loc_004ACE8F: jnz 004ACF48h
  loc_004ACE95: mov var_4, 00000012h
  loc_004ACE9C: call [00401270h] ; rtcBeep
  loc_004ACEA2: mov var_4, 00000014h
  loc_004ACEA9: mov var_6C, 80020004h
  loc_004ACEB0: mov var_74, 0000000Ah
  loc_004ACEB7: mov var_5C, 80020004h
  loc_004ACEBE: mov var_64, 0000000Ah
  loc_004ACEC5: mov var_8C, 0041F3D0h ; "Sorteio Randômico"
  loc_004ACECF: mov var_94, 00000008h
  loc_004ACED9: lea edx, var_94
  loc_004ACEDF: lea ecx, var_54
  loc_004ACEE2: call [0040130Ch] ; __vbaVarDup
  loc_004ACEE8: mov var_7C, 0041F388h ; "Falha ao tentar acesso aos dados."
  loc_004ACEEF: mov var_84, 00000008h
  loc_004ACEF9: lea edx, var_84
  loc_004ACEFF: lea ecx, var_44
  loc_004ACF02: call [0040130Ch] ; __vbaVarDup
  loc_004ACF08: lea ecx, var_74
  loc_004ACF0B: push ecx
  loc_004ACF0C: lea edx, var_64
  loc_004ACF0F: push edx
  loc_004ACF10: lea eax, var_54
  loc_004ACF13: push eax
  loc_004ACF14: push 00000040h
  loc_004ACF16: lea ecx, var_44
  loc_004ACF19: push ecx
  loc_004ACF1A: call [004010F4h] ; rtcMsgBox
  loc_004ACF20: lea edx, var_74
  loc_004ACF23: push edx
  loc_004ACF24: lea eax, var_64
  loc_004ACF27: push eax
  loc_004ACF28: lea ecx, var_54
  loc_004ACF2B: push ecx
  loc_004ACF2C: lea edx, var_44
  loc_004ACF2F: push edx
  loc_004ACF30: push 00000004h
  loc_004ACF32: call [0040104Ch] ; __vbaFreeVarList
  loc_004ACF38: add esp, 00000014h
  loc_004ACF3B: mov var_4, 00000016h
  loc_004ACF42: call [00401048h] ; __vbaEnd
  loc_004ACF48: mov var_4, 0000001Ah
  loc_004ACF4F: push 00000000h
  loc_004ACF51: lea eax, var_D4
  loc_004ACF57: push eax
  loc_004ACF58: call [00401108h] ; __vbaObjSetAddref
  loc_004ACF5E: mov var_4, 0000001Ch
  loc_004ACF65: call 004A1DE0h
  loc_004ACF6A: fstp real8 ptr [004DC284h]
  loc_004ACF70: mov var_4, 0000001Fh
  loc_004ACF77: push 0041A6ECh
  loc_004ACF7C: call [004011ECh] ; __vbaNew
  loc_004ACF82: push eax
  loc_004ACF83: lea ecx, var_24
  loc_004ACF86: push ecx
  loc_004ACF87: call [004010FCh] ; __vbaObjSet
  loc_004ACF8D: mov var_4, 00000021h
  loc_004ACF94: mov edx, var_24
  loc_004ACF97: push edx
  loc_004ACF98: lea eax, var_D8
  loc_004ACF9E: push eax
  loc_004ACF9F: call [00401108h] ; __vbaObjSetAddref
  loc_004ACFA5: mov var_4, 00000023h
  loc_004ACFAC: cmp [004DC0A8h], 00000000h
  loc_004ACFB3: jnz 004ACFD1h
  loc_004ACFB5: push 004DC0A8h
  loc_004ACFBA: push 00419654h
  loc_004ACFBF: call [0040129Ch] ; __vbaNew2
  loc_004ACFC5: mov var_108, 004DC0A8h
  loc_004ACFCF: jmp 004ACFDBh
  loc_004ACFD1: mov var_108, 004DC0A8h
  loc_004ACFDB: mov ecx, var_108
  loc_004ACFE1: mov edx, [ecx]
  loc_004ACFE3: mov var_7C, edx
  loc_004ACFE6: mov var_84, 00000009h
  loc_004ACFF0: mov eax, 00000010h
  loc_004ACFF5: call 0040C690h ; __vbaChkstk
  loc_004ACFFA: mov eax, esp
  loc_004ACFFC: mov ecx, var_84
  loc_004AD002: mov [eax], ecx
  loc_004AD004: mov edx, var_80
  loc_004AD007: mov [eax+00000004h], edx
  loc_004AD00A: mov ecx, var_7C
  loc_004AD00D: mov [eax+00000008h], ecx
  loc_004AD010: mov edx, var_78
  loc_004AD013: mov [eax+0000000Ch], edx
  loc_004AD016: mov eax, var_D8
  loc_004AD01C: mov ecx, [eax]
  loc_004AD01E: mov edx, var_D8
  loc_004AD024: push edx
  loc_004AD025: call [ecx+0000002Ch]
  loc_004AD028: fnclex
  loc_004AD02A: mov var_C0, eax
  loc_004AD030: cmp var_C0, 00000000h
  loc_004AD037: jge 004AD05Ch
  loc_004AD039: push 0000002Ch
  loc_004AD03B: push 00419CCCh
  loc_004AD040: mov eax, var_D8
  loc_004AD046: push eax
  loc_004AD047: mov ecx, var_C0
  loc_004AD04D: push ecx
  loc_004AD04E: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD054: mov var_10C, eax
  loc_004AD05A: jmp 004AD066h
  loc_004AD05C: mov var_10C, 00000000h
  loc_004AD066: mov var_4, 00000025h
  loc_004AD06D: push 00000002h
  loc_004AD06F: mov edx, var_D8
  loc_004AD075: mov eax, [edx]
  loc_004AD077: mov ecx, var_D8
  loc_004AD07D: push ecx
  loc_004AD07E: call [eax+000000F0h]
  loc_004AD084: fnclex
  loc_004AD086: mov var_C0, eax
  loc_004AD08C: cmp var_C0, 00000000h
  loc_004AD093: jge 004AD0BBh
  loc_004AD095: push 000000F0h
  loc_004AD09A: push 00419CCCh
  loc_004AD09F: mov edx, var_D8
  loc_004AD0A5: push edx
  loc_004AD0A6: mov eax, var_C0
  loc_004AD0AC: push eax
  loc_004AD0AD: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD0B3: mov var_110, eax
  loc_004AD0B9: jmp 004AD0C5h
  loc_004AD0BB: mov var_110, 00000000h
  loc_004AD0C5: mov var_4, 00000027h
  loc_004AD0CC: push 00000001h
  loc_004AD0CE: mov ecx, var_D8
  loc_004AD0D4: mov edx, [ecx]
  loc_004AD0D6: mov eax, var_D8
  loc_004AD0DC: push eax
  loc_004AD0DD: call [edx+0000004Ch]
  loc_004AD0E0: fnclex
  loc_004AD0E2: mov var_C0, eax
  loc_004AD0E8: cmp var_C0, 00000000h
  loc_004AD0EF: jge 004AD114h
  loc_004AD0F1: push 0000004Ch
  loc_004AD0F3: push 00419CCCh
  loc_004AD0F8: mov ecx, var_D8
  loc_004AD0FE: push ecx
  loc_004AD0FF: mov edx, var_C0
  loc_004AD105: push edx
  loc_004AD106: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD10C: mov var_114, eax
  loc_004AD112: jmp 004AD11Eh
  loc_004AD114: mov var_114, 00000000h
  loc_004AD11E: mov var_4, 00000029h
  loc_004AD125: push 00000001h
  loc_004AD127: mov eax, var_D8
  loc_004AD12D: mov ecx, [eax]
  loc_004AD12F: mov edx, var_D8
  loc_004AD135: push edx
  loc_004AD136: call [ecx+0000005Ch]
  loc_004AD139: fnclex
  loc_004AD13B: mov var_C0, eax
  loc_004AD141: cmp var_C0, 00000000h
  loc_004AD148: jge 004AD16Dh
  loc_004AD14A: push 0000005Ch
  loc_004AD14C: push 00419CCCh
  loc_004AD151: mov eax, var_D8
  loc_004AD157: push eax
  loc_004AD158: mov ecx, var_C0
  loc_004AD15E: push ecx
  loc_004AD15F: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD165: mov var_118, eax
  loc_004AD16B: jmp 004AD177h
  loc_004AD16D: mov var_118, 00000000h
  loc_004AD177: mov var_4, 0000002Bh
  loc_004AD17E: push 0041F3F8h ; "Select * From CadFranquia Where Fl_Ativo =-1 Order By Cd_Franquia"
  loc_004AD183: mov edx, var_D8
  loc_004AD189: mov eax, [edx]
  loc_004AD18B: mov ecx, var_D8
  loc_004AD191: push ecx
  loc_004AD192: call [eax+00000070h]
  loc_004AD195: fnclex
  loc_004AD197: mov var_C0, eax
  loc_004AD19D: cmp var_C0, 00000000h
  loc_004AD1A4: jge 004AD1C9h
  loc_004AD1A6: push 00000070h
  loc_004AD1A8: push 00419CCCh
  loc_004AD1AD: mov edx, var_D8
  loc_004AD1B3: push edx
  loc_004AD1B4: mov eax, var_C0
  loc_004AD1BA: push eax
  loc_004AD1BB: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD1C1: mov var_11C, eax
  loc_004AD1C7: jmp 004AD1D3h
  loc_004AD1C9: mov var_11C, 00000000h
  loc_004AD1D3: mov var_4, 0000002Dh
  loc_004AD1DA: mov var_8C, 80020004h
  loc_004AD1E4: mov var_94, 0000000Ah
  loc_004AD1EE: mov var_7C, 80020004h
  loc_004AD1F5: mov var_84, 0000000Ah
  loc_004AD1FF: push FFFFFFFFh
  loc_004AD201: push FFFFFFFFh
  loc_004AD203: push FFFFFFFFh
  loc_004AD205: mov eax, 00000010h
  loc_004AD20A: call 0040C690h ; __vbaChkstk
  loc_004AD20F: mov ecx, esp
  loc_004AD211: mov edx, var_94
  loc_004AD217: mov [ecx], edx
  loc_004AD219: mov eax, var_90
  loc_004AD21F: mov [ecx+00000004h], eax
  loc_004AD222: mov edx, var_8C
  loc_004AD228: mov [ecx+00000008h], edx
  loc_004AD22B: mov eax, var_88
  loc_004AD231: mov [ecx+0000000Ch], eax
  loc_004AD234: mov eax, 00000010h
  loc_004AD239: call 0040C690h ; __vbaChkstk
  loc_004AD23E: mov ecx, esp
  loc_004AD240: mov edx, var_84
  loc_004AD246: mov [ecx], edx
  loc_004AD248: mov eax, var_80
  loc_004AD24B: mov [ecx+00000004h], eax
  loc_004AD24E: mov edx, var_7C
  loc_004AD251: mov [ecx+00000008h], edx
  loc_004AD254: mov eax, var_78
  loc_004AD257: mov [ecx+0000000Ch], eax
  loc_004AD25A: mov ecx, var_D8
  loc_004AD260: mov edx, [ecx]
  loc_004AD262: mov eax, var_D8
  loc_004AD268: push eax
  loc_004AD269: call [edx+000000A0h]
  loc_004AD26F: fnclex
  loc_004AD271: mov var_C0, eax
  loc_004AD277: cmp var_C0, 00000000h
  loc_004AD27E: jge 004AD2A6h
  loc_004AD280: push 000000A0h
  loc_004AD285: push 00419CCCh
  loc_004AD28A: mov ecx, var_D8
  loc_004AD290: push ecx
  loc_004AD291: mov edx, var_C0
  loc_004AD297: push edx
  loc_004AD298: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD29E: mov var_120, eax
  loc_004AD2A4: jmp 004AD2B0h
  loc_004AD2A6: mov var_120, 00000000h
  loc_004AD2B0: mov var_4, 0000002Fh
  loc_004AD2B7: push 00000000h
  loc_004AD2B9: lea eax, var_D8
  loc_004AD2BF: push eax
  loc_004AD2C0: call [00401108h] ; __vbaObjSetAddref
  loc_004AD2C6: mov var_4, 00000031h
  loc_004AD2CD: lea ecx, var_B8
  loc_004AD2D3: push ecx
  loc_004AD2D4: mov edx, var_24
  loc_004AD2D7: mov eax, [edx]
  loc_004AD2D9: mov ecx, var_24
  loc_004AD2DC: push ecx
  loc_004AD2DD: call [eax+00000050h]
  loc_004AD2E0: fnclex
  loc_004AD2E2: mov var_C0, eax
  loc_004AD2E8: cmp var_C0, 00000000h
  loc_004AD2EF: jge 004AD311h
  loc_004AD2F1: push 00000050h
  loc_004AD2F3: push 00419CCCh
  loc_004AD2F8: mov edx, var_24
  loc_004AD2FB: push edx
  loc_004AD2FC: mov eax, var_C0
  loc_004AD302: push eax
  loc_004AD303: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD309: mov var_124, eax
  loc_004AD30F: jmp 004AD31Bh
  loc_004AD311: mov var_124, 00000000h
  loc_004AD31B: movsx ecx, var_B8
  loc_004AD322: test ecx, ecx
  loc_004AD324: jz 004AD3DAh
  loc_004AD32A: mov var_4, 00000033h
  loc_004AD331: call [00401270h] ; rtcBeep
  loc_004AD337: mov var_4, 00000035h
  loc_004AD33E: mov var_6C, 80020004h
  loc_004AD345: mov var_74, 0000000Ah
  loc_004AD34C: mov var_5C, 80020004h
  loc_004AD353: mov var_64, 0000000Ah
  loc_004AD35A: mov var_8C, 0041F4D4h ; "BINGONET"
  loc_004AD364: mov var_94, 00000008h
  loc_004AD36E: lea edx, var_94
  loc_004AD374: lea ecx, var_54
  loc_004AD377: call [0040130Ch] ; __vbaVarDup
  loc_004AD37D: mov var_7C, 0041F480h ; "Parâmetros da Franquia não encontrados."
  loc_004AD384: mov var_84, 00000008h
  loc_004AD38E: lea edx, var_84
  loc_004AD394: lea ecx, var_44
  loc_004AD397: call [0040130Ch] ; __vbaVarDup
  loc_004AD39D: lea edx, var_74
  loc_004AD3A0: push edx
  loc_004AD3A1: lea eax, var_64
  loc_004AD3A4: push eax
  loc_004AD3A5: lea ecx, var_54
  loc_004AD3A8: push ecx
  loc_004AD3A9: push 00000030h
  loc_004AD3AB: lea edx, var_44
  loc_004AD3AE: push edx
  loc_004AD3AF: call [004010F4h] ; rtcMsgBox
  loc_004AD3B5: lea eax, var_74
  loc_004AD3B8: push eax
  loc_004AD3B9: lea ecx, var_64
  loc_004AD3BC: push ecx
  loc_004AD3BD: lea edx, var_54
  loc_004AD3C0: push edx
  loc_004AD3C1: lea eax, var_44
  loc_004AD3C4: push eax
  loc_004AD3C5: push 00000004h
  loc_004AD3C7: call [0040104Ch] ; __vbaFreeVarList
  loc_004AD3CD: add esp, 00000014h
  loc_004AD3D0: jmp 004ADA80h
  loc_004AD3D5: jmp 004AD7D6h
  loc_004AD3DA: mov var_4, 0000003Bh
  loc_004AD3E1: lea ecx, var_BC
  loc_004AD3E7: push ecx
  loc_004AD3E8: mov edx, var_24
  loc_004AD3EB: mov eax, [edx]
  loc_004AD3ED: mov ecx, var_24
  loc_004AD3F0: push ecx
  loc_004AD3F1: call [eax+00000068h]
  loc_004AD3F4: fnclex
  loc_004AD3F6: mov var_C0, eax
  loc_004AD3FC: cmp var_C0, 00000000h
  loc_004AD403: jge 004AD425h
  loc_004AD405: push 00000068h
  loc_004AD407: push 00419CCCh
  loc_004AD40C: mov edx, var_24
  loc_004AD40F: push edx
  loc_004AD410: mov eax, var_C0
  loc_004AD416: push eax
  loc_004AD417: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD41D: mov var_128, eax
  loc_004AD423: jmp 004AD42Fh
  loc_004AD425: mov var_128, 00000000h
  loc_004AD42F: cmp var_BC, 00000001h
  loc_004AD436: jle 004AD5DFh
  loc_004AD43C: mov var_4, 0000003Dh
  loc_004AD443: mov var_7C, 80020004h
  loc_004AD44A: mov var_84, 0000000Ah
  loc_004AD454: mov eax, 00000010h
  loc_004AD459: call 0040C690h ; __vbaChkstk
  loc_004AD45E: mov ecx, esp
  loc_004AD460: mov edx, var_84
  loc_004AD466: mov [ecx], edx
  loc_004AD468: mov eax, var_80
  loc_004AD46B: mov [ecx+00000004h], eax
  loc_004AD46E: mov edx, var_7C
  loc_004AD471: mov [ecx+00000008h], edx
  loc_004AD474: mov eax, var_78
  loc_004AD477: mov [ecx+0000000Ch], eax
  loc_004AD47A: push 00000001h
  loc_004AD47C: push 00000000h
  loc_004AD47E: push 0041F4ECh ; "Fl_Matriz = -1"
  loc_004AD483: mov ecx, var_24
  loc_004AD486: mov edx, [ecx]
  loc_004AD488: mov eax, var_24
  loc_004AD48B: push eax
  loc_004AD48C: call [edx+0000010Ch]
  loc_004AD492: fnclex
  loc_004AD494: mov var_C0, eax
  loc_004AD49A: cmp var_C0, 00000000h
  loc_004AD4A1: jge 004AD4C6h
  loc_004AD4A3: push 0000010Ch
  loc_004AD4A8: push 00419CCCh
  loc_004AD4AD: mov ecx, var_24
  loc_004AD4B0: push ecx
  loc_004AD4B1: mov edx, var_C0
  loc_004AD4B7: push edx
  loc_004AD4B8: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD4BE: mov var_12C, eax
  loc_004AD4C4: jmp 004AD4D0h
  loc_004AD4C6: mov var_12C, 00000000h
  loc_004AD4D0: mov var_4, 0000003Fh
  loc_004AD4D7: lea eax, var_B8
  loc_004AD4DD: push eax
  loc_004AD4DE: mov ecx, var_24
  loc_004AD4E1: mov edx, [ecx]
  loc_004AD4E3: mov eax, var_24
  loc_004AD4E6: push eax
  loc_004AD4E7: call [edx+00000050h]
  loc_004AD4EA: fnclex
  loc_004AD4EC: mov var_C0, eax
  loc_004AD4F2: cmp var_C0, 00000000h
  loc_004AD4F9: jge 004AD51Bh
  loc_004AD4FB: push 00000050h
  loc_004AD4FD: push 00419CCCh
  loc_004AD502: mov ecx, var_24
  loc_004AD505: push ecx
  loc_004AD506: mov edx, var_C0
  loc_004AD50C: push edx
  loc_004AD50D: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD513: mov var_130, eax
  loc_004AD519: jmp 004AD525h
  loc_004AD51B: mov var_130, 00000000h
  loc_004AD525: movsx eax, var_B8
  loc_004AD52C: test eax, eax
  loc_004AD52E: jz 004AD5DFh
  loc_004AD534: mov var_4, 00000041h
  loc_004AD53B: call [00401270h] ; rtcBeep
  loc_004AD541: mov var_4, 00000043h
  loc_004AD548: mov var_6C, 80020004h
  loc_004AD54F: mov var_74, 0000000Ah
  loc_004AD556: mov var_5C, 80020004h
  loc_004AD55D: mov var_64, 0000000Ah
  loc_004AD564: mov var_8C, 0041F4D4h ; "BINGONET"
  loc_004AD56E: mov var_94, 00000008h
  loc_004AD578: lea edx, var_94
  loc_004AD57E: lea ecx, var_54
  loc_004AD581: call [0040130Ch] ; __vbaVarDup
  loc_004AD587: mov var_7C, 0041F510h ; "Parâmetros da Franqueadora não encontrados."
  loc_004AD58E: mov var_84, 00000008h
  loc_004AD598: lea edx, var_84
  loc_004AD59E: lea ecx, var_44
  loc_004AD5A1: call [0040130Ch] ; __vbaVarDup
  loc_004AD5A7: lea ecx, var_74
  loc_004AD5AA: push ecx
  loc_004AD5AB: lea edx, var_64
  loc_004AD5AE: push edx
  loc_004AD5AF: lea eax, var_54
  loc_004AD5B2: push eax
  loc_004AD5B3: push 00000030h
  loc_004AD5B5: lea ecx, var_44
  loc_004AD5B8: push ecx
  loc_004AD5B9: call [004010F4h] ; rtcMsgBox
  loc_004AD5BF: lea edx, var_74
  loc_004AD5C2: push edx
  loc_004AD5C3: lea eax, var_64
  loc_004AD5C6: push eax
  loc_004AD5C7: lea ecx, var_54
  loc_004AD5CA: push ecx
  loc_004AD5CB: lea edx, var_44
  loc_004AD5CE: push edx
  loc_004AD5CF: push 00000004h
  loc_004AD5D1: call [0040104Ch] ; __vbaFreeVarList
  loc_004AD5D7: add esp, 00000014h
  loc_004AD5DA: jmp 004ADA80h
  loc_004AD5DF: mov var_4, 0000004Bh
  loc_004AD5E6: lea eax, var_30
  loc_004AD5E9: push eax
  loc_004AD5EA: mov ecx, var_24
  loc_004AD5ED: mov edx, [ecx]
  loc_004AD5EF: mov eax, var_24
  loc_004AD5F2: push eax
  loc_004AD5F3: call [edx+00000054h]
  loc_004AD5F6: fnclex
  loc_004AD5F8: mov var_C0, eax
  loc_004AD5FE: cmp var_C0, 00000000h
  loc_004AD605: jge 004AD627h
  loc_004AD607: push 00000054h
  loc_004AD609: push 00419CCCh
  loc_004AD60E: mov ecx, var_24
  loc_004AD611: push ecx
  loc_004AD612: mov edx, var_C0
  loc_004AD618: push edx
  loc_004AD619: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD61F: mov var_134, eax
  loc_004AD625: jmp 004AD631h
  loc_004AD627: mov var_134, 00000000h
  loc_004AD631: mov eax, var_30
  loc_004AD634: mov var_C4, eax
  loc_004AD63A: mov var_7C, 0041C224h ; "Cd_Franquia"
  loc_004AD641: mov var_84, 00000008h
  loc_004AD64B: lea ecx, var_34
  loc_004AD64E: push ecx
  loc_004AD64F: mov eax, 00000010h
  loc_004AD654: call 0040C690h ; __vbaChkstk
  loc_004AD659: mov edx, esp
  loc_004AD65B: mov eax, var_84
  loc_004AD661: mov [edx], eax
  loc_004AD663: mov ecx, var_80
  loc_004AD666: mov [edx+00000004h], ecx
  loc_004AD669: mov eax, var_7C
  loc_004AD66C: mov [edx+00000008h], eax
  loc_004AD66F: mov ecx, var_78
  loc_004AD672: mov [edx+0000000Ch], ecx
  loc_004AD675: mov edx, var_C4
  loc_004AD67B: mov eax, [edx]
  loc_004AD67D: mov ecx, var_C4
  loc_004AD683: push ecx
  loc_004AD684: call [eax+00000028h]
  loc_004AD687: fnclex
  loc_004AD689: mov var_C8, eax
  loc_004AD68F: cmp var_C8, 00000000h
  loc_004AD696: jge 004AD6BBh
  loc_004AD698: push 00000028h
  loc_004AD69A: push 00419D9Ch
  loc_004AD69F: mov edx, var_C4
  loc_004AD6A5: push edx
  loc_004AD6A6: mov eax, var_C8
  loc_004AD6AC: push eax
  loc_004AD6AD: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD6B3: mov var_138, eax
  loc_004AD6B9: jmp 004AD6C5h
  loc_004AD6BB: mov var_138, 00000000h
  loc_004AD6C5: mov ecx, var_34
  loc_004AD6C8: mov var_CC, ecx
  loc_004AD6CE: lea edx, var_44
  loc_004AD6D1: push edx
  loc_004AD6D2: mov eax, var_CC
  loc_004AD6D8: mov ecx, [eax]
  loc_004AD6DA: mov edx, var_CC
  loc_004AD6E0: push edx
  loc_004AD6E1: call [ecx+00000034h]
  loc_004AD6E4: fnclex
  loc_004AD6E6: mov var_D0, eax
  loc_004AD6EC: cmp var_D0, 00000000h
  loc_004AD6F3: jge 004AD718h
  loc_004AD6F5: push 00000034h
  loc_004AD6F7: push 00419CDCh
  loc_004AD6FC: mov eax, var_CC
  loc_004AD702: push eax
  loc_004AD703: mov ecx, var_D0
  loc_004AD709: push ecx
  loc_004AD70A: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD710: mov var_13C, eax
  loc_004AD716: jmp 004AD722h
  loc_004AD718: mov var_13C, 00000000h
  loc_004AD722: lea edx, var_44
  loc_004AD725: push edx
  loc_004AD726: call [004012E8h] ; __vbaI4Var
  loc_004AD72C: mov [004DC280h], eax
  loc_004AD731: lea eax, var_34
  loc_004AD734: push eax
  loc_004AD735: lea ecx, var_30
  loc_004AD738: push ecx
  loc_004AD739: push 00000002h
  loc_004AD73B: call [00401058h] ; __vbaFreeObjList
  loc_004AD741: add esp, 0000000Ch
  loc_004AD744: lea ecx, var_44
  loc_004AD747: call [00401034h] ; __vbaFreeVar
  loc_004AD74D: mov var_4, 0000004Dh
  loc_004AD754: mov var_B8, 0004h
  loc_004AD75D: mov var_7C, 004DC280h
  loc_004AD764: mov var_84, 00004003h
  loc_004AD76E: lea edx, var_B8
  loc_004AD774: push edx
  loc_004AD775: lea eax, var_84
  loc_004AD77B: push eax
  loc_004AD77C: lea ecx, var_44
  loc_004AD77F: push ecx
  loc_004AD780: call 004ADD10h
  loc_004AD785: mov edx, 0041EFC0h ; "0107"
  loc_004AD78A: lea ecx, var_2C
  loc_004AD78D: call [004012B8h] ; __vbaStrCopy
  loc_004AD793: lea edx, var_44
  loc_004AD796: push edx
  loc_004AD797: call [00401040h] ; __vbaStrVarMove
  loc_004AD79D: mov edx, eax
  loc_004AD79F: lea ecx, var_28
  loc_004AD7A2: call [00401358h] ; __vbaStrMove
  loc_004AD7A8: push 004DC284h
  loc_004AD7AD: lea eax, var_2C
  loc_004AD7B0: push eax
  loc_004AD7B1: lea ecx, var_28
  loc_004AD7B4: push ecx
  loc_004AD7B5: call 00489B40h
  loc_004AD7BA: lea edx, var_2C
  loc_004AD7BD: push edx
  loc_004AD7BE: lea eax, var_28
  loc_004AD7C1: push eax
  loc_004AD7C2: push 00000002h
  loc_004AD7C4: call [004012C8h] ; __vbaFreeStrList
  loc_004AD7CA: add esp, 0000000Ch
  loc_004AD7CD: lea ecx, var_44
  loc_004AD7D0: call [00401034h] ; __vbaFreeVar
  loc_004AD7D6: mov var_4, 00000051h
  loc_004AD7DD: mov ecx, var_24
  loc_004AD7E0: mov edx, [ecx]
  loc_004AD7E2: mov eax, var_24
  loc_004AD7E5: push eax
  loc_004AD7E6: call [edx+00000080h]
  loc_004AD7EC: fnclex
  loc_004AD7EE: mov var_C0, eax
  loc_004AD7F4: cmp var_C0, 00000000h
  loc_004AD7FB: jge 004AD820h
  loc_004AD7FD: push 00000080h
  loc_004AD802: push 00419CCCh
  loc_004AD807: mov ecx, var_24
  loc_004AD80A: push ecx
  loc_004AD80B: mov edx, var_C0
  loc_004AD811: push edx
  loc_004AD812: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD818: mov var_140, eax
  loc_004AD81E: jmp 004AD82Ah
  loc_004AD820: mov var_140, 00000000h
  loc_004AD82A: mov var_4, 00000053h
  loc_004AD831: push 00419CBCh
  loc_004AD836: push 00000000h
  loc_004AD838: call [0040135Ch] ; __vbaCastObj
  loc_004AD83E: push eax
  loc_004AD83F: lea eax, var_24
  loc_004AD842: push eax
  loc_004AD843: call [004010FCh] ; __vbaObjSet
  loc_004AD849: mov var_4, 00000055h
  loc_004AD850: mov edx, 0041EA0Ch ; "SORTEIO"
  loc_004AD855: lea ecx, var_2C
  loc_004AD858: call [004012B8h] ; __vbaStrCopy
  loc_004AD85E: mov edx, 0041D390h ; "BINGO"
  loc_004AD863: lea ecx, var_28
  loc_004AD866: call [004012B8h] ; __vbaStrCopy
  loc_004AD86C: lea ecx, var_2C
  loc_004AD86F: push ecx
  loc_004AD870: lea edx, var_28
  loc_004AD873: push edx
  loc_004AD874: call 00483880h
  loc_004AD879: lea eax, var_2C
  loc_004AD87C: push eax
  loc_004AD87D: lea ecx, var_28
  loc_004AD880: push ecx
  loc_004AD881: push 00000002h
  loc_004AD883: call [004012C8h] ; __vbaFreeStrList
  loc_004AD889: add esp, 0000000Ch
  loc_004AD88C: mov var_4, 00000057h
  loc_004AD893: cmp [004DCB20h], 00000000h
  loc_004AD89A: jnz 004AD8B8h
  loc_004AD89C: push 004DCB20h
  loc_004AD8A1: push 00419C8Ch
  loc_004AD8A6: call [0040129Ch] ; __vbaNew2
  loc_004AD8AC: mov var_144, 004DCB20h
  loc_004AD8B6: jmp 004AD8C2h
  loc_004AD8B8: mov var_144, 004DCB20h
  loc_004AD8C2: mov edx, var_144
  loc_004AD8C8: mov eax, [edx]
  loc_004AD8CA: mov var_C0, eax
  loc_004AD8D0: cmp [004DC16Ch], 00000000h
  loc_004AD8D7: jnz 004AD8F5h
  loc_004AD8D9: push 004DC16Ch
  loc_004AD8DE: push 0040CF40h
  loc_004AD8E3: call [0040129Ch] ; __vbaNew2
  loc_004AD8E9: mov var_148, 004DC16Ch
  loc_004AD8F3: jmp 004AD8FFh
  loc_004AD8F5: mov var_148, 004DC16Ch
  loc_004AD8FF: mov ecx, var_148
  loc_004AD905: mov edx, [ecx]
  loc_004AD907: push edx
  loc_004AD908: lea eax, var_30
  loc_004AD90B: push eax
  loc_004AD90C: call [00401108h] ; __vbaObjSetAddref
  loc_004AD912: push eax
  loc_004AD913: mov ecx, var_C0
  loc_004AD919: mov edx, [ecx]
  loc_004AD91B: mov eax, var_C0
  loc_004AD921: push eax
  loc_004AD922: call [edx+0000000Ch]
  loc_004AD925: fnclex
  loc_004AD927: mov var_C4, eax
  loc_004AD92D: cmp var_C4, 00000000h
  loc_004AD934: jge 004AD959h
  loc_004AD936: push 0000000Ch
  loc_004AD938: push 00419C7Ch
  loc_004AD93D: mov ecx, var_C0
  loc_004AD943: push ecx
  loc_004AD944: mov edx, var_C4
  loc_004AD94A: push edx
  loc_004AD94B: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AD951: mov var_14C, eax
  loc_004AD957: jmp 004AD963h
  loc_004AD959: mov var_14C, 00000000h
  loc_004AD963: lea ecx, var_30
  loc_004AD966: call [004013ACh] ; __vbaFreeObj
  loc_004AD96C: mov var_4, 00000059h
  loc_004AD973: cmp [004DC0FCh], 00000000h
  loc_004AD97A: jnz 004AD998h
  loc_004AD97C: push 004DC0FCh
  loc_004AD981: push 004151B0h
  loc_004AD986: call [0040129Ch] ; __vbaNew2
  loc_004AD98C: mov var_150, 004DC0FCh
  loc_004AD996: jmp 004AD9A2h
  loc_004AD998: mov var_150, 004DC0FCh
  loc_004AD9A2: mov eax, var_150
  loc_004AD9A8: mov ecx, [eax]
  loc_004AD9AA: mov var_C0, ecx
  loc_004AD9B0: mov var_8C, 80020004h
  loc_004AD9BA: mov var_94, 0000000Ah
  loc_004AD9C4: mov var_7C, 80020004h
  loc_004AD9CB: mov var_84, 0000000Ah
  loc_004AD9D5: mov eax, 00000010h
  loc_004AD9DA: call 0040C690h ; __vbaChkstk
  loc_004AD9DF: mov edx, esp
  loc_004AD9E1: mov eax, var_94
  loc_004AD9E7: mov [edx], eax
  loc_004AD9E9: mov ecx, var_90
  loc_004AD9EF: mov [edx+00000004h], ecx
  loc_004AD9F2: mov eax, var_8C
  loc_004AD9F8: mov [edx+00000008h], eax
  loc_004AD9FB: mov ecx, var_88
  loc_004ADA01: mov [edx+0000000Ch], ecx
  loc_004ADA04: mov eax, 00000010h
  loc_004ADA09: call 0040C690h ; __vbaChkstk
  loc_004ADA0E: mov edx, esp
  loc_004ADA10: mov eax, var_84
  loc_004ADA16: mov [edx], eax
  loc_004ADA18: mov ecx, var_80
  loc_004ADA1B: mov [edx+00000004h], ecx
  loc_004ADA1E: mov eax, var_7C
  loc_004ADA21: mov [edx+00000008h], eax
  loc_004ADA24: mov ecx, var_78
  loc_004ADA27: mov [edx+0000000Ch], ecx
  loc_004ADA2A: mov edx, var_C0
  loc_004ADA30: mov eax, [edx]
  loc_004ADA32: mov ecx, var_C0
  loc_004ADA38: push ecx
  loc_004ADA39: call [eax+000002B0h]
  loc_004ADA3F: fnclex
  loc_004ADA41: mov var_C4, eax
  loc_004ADA47: cmp var_C4, 00000000h
  loc_004ADA4E: jge 004ADA76h
  loc_004ADA50: push 000002B0h
  loc_004ADA55: push 004196DCh
  loc_004ADA5A: mov edx, var_C0
  loc_004ADA60: push edx
  loc_004ADA61: mov eax, var_C4
  loc_004ADA67: push eax
  loc_004ADA68: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ADA6E: mov var_154, eax
  loc_004ADA74: jmp 004ADA80h
  loc_004ADA76: mov var_154, 00000000h
  loc_004ADA80: jmp 004ADC82h
  loc_004ADA85: mov var_4, 0000005Eh
  loc_004ADA8C: mov edx, 0041F378h ; "Main"
  loc_004ADA91: lea ecx, var_2C
  loc_004ADA94: call [004012B8h] ; __vbaStrCopy
  loc_004ADA9A: mov edx, 0041854Ch ; "basSORTEIO"
  loc_004ADA9F: lea ecx, var_28
  loc_004ADAA2: call [004012B8h] ; __vbaStrCopy
  loc_004ADAA8: lea ecx, var_2C
  loc_004ADAAB: push ecx
  loc_004ADAAC: lea edx, var_28
  loc_004ADAAF: push edx
  loc_004ADAB0: call 004D89D0h
  loc_004ADAB5: mov var_DC, eax
  loc_004ADABB: lea eax, var_2C
  loc_004ADABE: push eax
  loc_004ADABF: lea ecx, var_28
  loc_004ADAC2: push ecx
  loc_004ADAC3: push 00000002h
  loc_004ADAC5: call [004012C8h] ; __vbaFreeStrList
  loc_004ADACB: add esp, 0000000Ch
  loc_004ADACE: mov edx, var_DC
  loc_004ADAD4: mov var_158, edx
  loc_004ADADA: cmp var_158, 00000003h
  loc_004ADAE1: jz 004ADB07h
  loc_004ADAE3: cmp var_158, 00000004h
  loc_004ADAEA: jz 004ADC62h
  loc_004ADAF0: cmp var_158, 00000005h
  loc_004ADAF7: jz 004ADC73h
  loc_004ADAFD: jmp 004ADC82h
  loc_004ADB02: jmp 004ADC82h
  loc_004ADB07: mov var_4, 00000060h
  loc_004ADB0E: call [004012DCh] ; rtcErrObj
  loc_004ADB14: push eax
  loc_004ADB15: lea eax, var_34
  loc_004ADB18: push eax
  loc_004ADB19: call [004010FCh] ; __vbaObjSet
  loc_004ADB1F: mov var_C8, eax
  loc_004ADB25: mov var_6C, 80020004h
  loc_004ADB2C: mov var_74, 0000000Ah
  loc_004ADB33: mov var_5C, 80020004h
  loc_004ADB3A: mov var_64, 0000000Ah
  loc_004ADB41: mov var_4C, 80020004h
  loc_004ADB48: mov var_54, 0000000Ah
  loc_004ADB4F: mov var_3C, 80020004h
  loc_004ADB56: mov var_44, 0000000Ah
  loc_004ADB5D: call [004012DCh] ; rtcErrObj
  loc_004ADB63: push eax
  loc_004ADB64: lea ecx, var_30
  loc_004ADB67: push ecx
  loc_004ADB68: call [004010FCh] ; __vbaObjSet
  loc_004ADB6E: mov var_C0, eax
  loc_004ADB74: lea edx, var_BC
  loc_004ADB7A: push edx
  loc_004ADB7B: mov eax, var_C0
  loc_004ADB81: mov ecx, [eax]
  loc_004ADB83: mov edx, var_C0
  loc_004ADB89: push edx
  loc_004ADB8A: call [ecx+0000001Ch]
  loc_004ADB8D: fnclex
  loc_004ADB8F: mov var_C4, eax
  loc_004ADB95: cmp var_C4, 00000000h
  loc_004ADB9C: jge 004ADBC1h
  loc_004ADB9E: push 0000001Ch
  loc_004ADBA0: push 004188D4h
  loc_004ADBA5: mov eax, var_C0
  loc_004ADBAB: push eax
  loc_004ADBAC: mov ecx, var_C4
  loc_004ADBB2: push ecx
  loc_004ADBB3: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ADBB9: mov var_15C, eax
  loc_004ADBBF: jmp 004ADBCBh
  loc_004ADBC1: mov var_15C, 00000000h
  loc_004ADBCB: lea edx, var_74
  loc_004ADBCE: push edx
  loc_004ADBCF: lea eax, var_64
  loc_004ADBD2: push eax
  loc_004ADBD3: lea ecx, var_54
  loc_004ADBD6: push ecx
  loc_004ADBD7: lea edx, var_44
  loc_004ADBDA: push edx
  loc_004ADBDB: mov eax, var_BC
  loc_004ADBE1: push eax
  loc_004ADBE2: mov ecx, var_C8
  loc_004ADBE8: mov edx, [ecx]
  loc_004ADBEA: mov eax, var_C8
  loc_004ADBF0: push eax
  loc_004ADBF1: call [edx+00000044h]
  loc_004ADBF4: fnclex
  loc_004ADBF6: mov var_CC, eax
  loc_004ADBFC: cmp var_CC, 00000000h
  loc_004ADC03: jge 004ADC28h
  loc_004ADC05: push 00000044h
  loc_004ADC07: push 004188D4h
  loc_004ADC0C: mov ecx, var_C8
  loc_004ADC12: push ecx
  loc_004ADC13: mov edx, var_CC
  loc_004ADC19: push edx
  loc_004ADC1A: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ADC20: mov var_160, eax
  loc_004ADC26: jmp 004ADC32h
  loc_004ADC28: mov var_160, 00000000h
  loc_004ADC32: lea eax, var_34
  loc_004ADC35: push eax
  loc_004ADC36: lea ecx, var_30
  loc_004ADC39: push ecx
  loc_004ADC3A: push 00000002h
  loc_004ADC3C: call [00401058h] ; __vbaFreeObjList
  loc_004ADC42: add esp, 0000000Ch
  loc_004ADC45: lea edx, var_74
  loc_004ADC48: push edx
  loc_004ADC49: lea eax, var_64
  loc_004ADC4C: push eax
  loc_004ADC4D: lea ecx, var_54
  loc_004ADC50: push ecx
  loc_004ADC51: lea edx, var_44
  loc_004ADC54: push edx
  loc_004ADC55: push 00000004h
  loc_004ADC57: call [0040104Ch] ; __vbaFreeVarList
  loc_004ADC5D: add esp, 00000014h
  loc_004ADC60: jmp 004ADC82h
  loc_004ADC62: mov var_4, 00000062h
  loc_004ADC69: push FFFFFFFEh
  loc_004ADC6B: call [0040107Ch] ; __vbaResume
  loc_004ADC71: jmp 004ADC82h
  loc_004ADC73: mov var_4, 00000064h
  loc_004ADC7A: push FFFFFFFFh
  loc_004ADC7C: call [0040107Ch] ; __vbaResume
  loc_004ADC82: call [004010E0h] ; __vbaExitProc
  loc_004ADC88: fwait
  loc_004ADC89: push 004ADCF5h
  loc_004ADC8E: jmp 004ADCD2h
  loc_004ADC90: lea eax, var_2C
  loc_004ADC93: push eax
  loc_004ADC94: lea ecx, var_28
  loc_004ADC97: push ecx
  loc_004ADC98: push 00000002h
  loc_004ADC9A: call [004012C8h] ; __vbaFreeStrList
  loc_004ADCA0: add esp, 0000000Ch
  loc_004ADCA3: lea edx, var_34
  loc_004ADCA6: push edx
  loc_004ADCA7: lea eax, var_30
  loc_004ADCAA: push eax
  loc_004ADCAB: push 00000002h
  loc_004ADCAD: call [00401058h] ; __vbaFreeObjList
  loc_004ADCB3: add esp, 0000000Ch
  loc_004ADCB6: lea ecx, var_74
  loc_004ADCB9: push ecx
  loc_004ADCBA: lea edx, var_64
  loc_004ADCBD: push edx
  loc_004ADCBE: lea eax, var_54
  loc_004ADCC1: push eax
  loc_004ADCC2: lea ecx, var_44
  loc_004ADCC5: push ecx
  loc_004ADCC6: push 00000004h
  loc_004ADCC8: call [0040104Ch] ; __vbaFreeVarList
  loc_004ADCCE: add esp, 00000014h
  loc_004ADCD1: ret
  loc_004ADCD2: lea edx, var_D8
  loc_004ADCD8: push edx
  loc_004ADCD9: lea eax, var_D4
  loc_004ADCDF: push eax
  loc_004ADCE0: push 00000002h
  loc_004ADCE2: call [00401058h] ; __vbaFreeObjList
  loc_004ADCE8: add esp, 0000000Ch
  loc_004ADCEB: lea ecx, var_24
  loc_004ADCEE: call [004013ACh] ; __vbaFreeObj
  loc_004ADCF4: ret
  loc_004ADCF5: mov ecx, var_20
  loc_004ADCF8: mov fs:[00000000h], ecx
  loc_004ADCFF: pop edi
  loc_004ADD00: pop esi
  loc_004ADD01: pop ebx
  loc_004ADD02: mov esp, ebp
  loc_004ADD04: pop ebp
  loc_004ADD05: ret
  loc_004ADD06: int 03h
  loc_004ADD07: int 03h
  loc_004ADD08: int 03h
  loc_004ADD09: int 03h
  loc_004ADD0A: int 03h
  loc_004ADD0B: int 03h
  loc_004ADD0C: int 03h
  loc_004ADD0D: int 03h
  loc_004ADD0E: int 03h
  loc_004ADD0F: int 03h
  loc_004ADD10: push ebp
  loc_004ADD11: mov ebp, esp
  loc_004ADD13: sub esp, 00000018h
  loc_004ADD16: push 0040C696h ; __vbaExceptHandler
  loc_004ADD1B: mov eax, fs:[00000000h]
  loc_004ADD21: push eax
  loc_004ADD22: mov fs:[00000000h], esp
  loc_004ADD29: mov eax, 000000D8h
  loc_004ADD2E: call 0040C690h ; __vbaChkstk
  loc_004ADD33: push ebx
  loc_004ADD34: push esi
  loc_004ADD35: push edi
  loc_004ADD36: mov var_18, esp
  loc_004ADD39: mov var_14, 00406F98h ; "|"
  loc_004ADD40: mov var_10, 00000000h
  loc_004ADD47: mov var_C, 00000000h
  loc_004ADD4E: mov var_4, 00000001h
  loc_004ADD55: mov var_4, 00000002h
  loc_004ADD5C: push 00000001h
  loc_004ADD5E: call [004010F8h] ; __vbaOnError
  loc_004ADD64: mov var_4, 00000004h
  loc_004ADD6B: mov var_88, 0041CCE8h
  loc_004ADD75: mov var_90, 00000008h
  loc_004ADD7F: lea edx, var_90
  loc_004ADD85: lea ecx, var_50
  loc_004ADD88: call [0040130Ch] ; __vbaVarDup
  loc_004ADD8E: lea eax, var_50
  loc_004ADD91: push eax
  loc_004ADD92: mov ecx, arg_10
  loc_004ADD95: movsx edx, [ecx]
  loc_004ADD98: push edx
  loc_004ADD99: lea eax, var_60
  loc_004ADD9C: push eax
  loc_004ADD9D: call [00401248h] ; rtcStringVar
  loc_004ADDA3: push 00000001h
  loc_004ADDA5: push 00000001h
  loc_004ADDA7: lea ecx, var_60
  loc_004ADDAA: push ecx
  loc_004ADDAB: mov edx, arg_C
  loc_004ADDAE: push edx
  loc_004ADDAF: lea eax, var_70
  loc_004ADDB2: push eax
  loc_004ADDB3: call [00401094h] ; rtcVarFromFormatVar
  loc_004ADDB9: lea edx, var_70
  loc_004ADDBC: lea ecx, var_30
  loc_004ADDBF: call [00401028h] ; __vbaVarMove
  loc_004ADDC5: lea ecx, var_60
  loc_004ADDC8: push ecx
  loc_004ADDC9: lea edx, var_50
  loc_004ADDCC: push edx
  loc_004ADDCD: push 00000002h
  loc_004ADDCF: call [0040104Ch] ; __vbaFreeVarList
  loc_004ADDD5: add esp, 0000000Ch
  loc_004ADDD8: jmp 004ADFDAh
  loc_004ADDDD: mov var_4, 00000007h
  loc_004ADDE4: mov edx, 0041CCD4h ; "StrZero"
  loc_004ADDE9: lea ecx, var_38
  loc_004ADDEC: call [004012B8h] ; __vbaStrCopy
  loc_004ADDF2: mov edx, 00418568h ; "Rotinas"
  loc_004ADDF7: lea ecx, var_34
  loc_004ADDFA: call [004012B8h] ; __vbaStrCopy
  loc_004ADE00: lea eax, var_38
  loc_004ADE03: push eax
  loc_004ADE04: lea ecx, var_34
  loc_004ADE07: push ecx
  loc_004ADE08: call 004D89D0h
  loc_004ADE0D: mov var_D8, eax
  loc_004ADE13: lea edx, var_38
  loc_004ADE16: push edx
  loc_004ADE17: lea eax, var_34
  loc_004ADE1A: push eax
  loc_004ADE1B: push 00000002h
  loc_004ADE1D: call [004012C8h] ; __vbaFreeStrList
  loc_004ADE23: add esp, 0000000Ch
  loc_004ADE26: mov ecx, var_D8
  loc_004ADE2C: mov var_F0, ecx
  loc_004ADE32: cmp var_F0, 00000003h
  loc_004ADE39: jz 004ADE5Fh
  loc_004ADE3B: cmp var_F0, 00000004h
  loc_004ADE42: jz 004ADFBAh
  loc_004ADE48: cmp var_F0, 00000005h
  loc_004ADE4F: jz 004ADFCBh
  loc_004ADE55: jmp 004ADFDAh
  loc_004ADE5A: jmp 004ADFDAh
  loc_004ADE5F: mov var_4, 00000009h
  loc_004ADE66: call [004012DCh] ; rtcErrObj
  loc_004ADE6C: push eax
  loc_004ADE6D: lea edx, var_40
  loc_004ADE70: push edx
  loc_004ADE71: call [004010FCh] ; __vbaObjSet
  loc_004ADE77: mov var_D0, eax
  loc_004ADE7D: mov var_78, 80020004h
  loc_004ADE84: mov var_80, 0000000Ah
  loc_004ADE8B: mov var_68, 80020004h
  loc_004ADE92: mov var_70, 0000000Ah
  loc_004ADE99: mov var_58, 80020004h
  loc_004ADEA0: mov var_60, 0000000Ah
  loc_004ADEA7: mov var_48, 80020004h
  loc_004ADEAE: mov var_50, 0000000Ah
  loc_004ADEB5: call [004012DCh] ; rtcErrObj
  loc_004ADEBB: push eax
  loc_004ADEBC: lea eax, var_3C
  loc_004ADEBF: push eax
  loc_004ADEC0: call [004010FCh] ; __vbaObjSet
  loc_004ADEC6: mov var_C8, eax
  loc_004ADECC: lea ecx, var_C4
  loc_004ADED2: push ecx
  loc_004ADED3: mov edx, var_C8
  loc_004ADED9: mov eax, [edx]
  loc_004ADEDB: mov ecx, var_C8
  loc_004ADEE1: push ecx
  loc_004ADEE2: call [eax+0000001Ch]
  loc_004ADEE5: fnclex
  loc_004ADEE7: mov var_CC, eax
  loc_004ADEED: cmp var_CC, 00000000h
  loc_004ADEF4: jge 004ADF19h
  loc_004ADEF6: push 0000001Ch
  loc_004ADEF8: push 004188D4h
  loc_004ADEFD: mov edx, var_C8
  loc_004ADF03: push edx
  loc_004ADF04: mov eax, var_CC
  loc_004ADF0A: push eax
  loc_004ADF0B: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ADF11: mov var_F4, eax
  loc_004ADF17: jmp 004ADF23h
  loc_004ADF19: mov var_F4, 00000000h
  loc_004ADF23: lea ecx, var_80
  loc_004ADF26: push ecx
  loc_004ADF27: lea edx, var_70
  loc_004ADF2A: push edx
  loc_004ADF2B: lea eax, var_60
  loc_004ADF2E: push eax
  loc_004ADF2F: lea ecx, var_50
  loc_004ADF32: push ecx
  loc_004ADF33: mov edx, var_C4
  loc_004ADF39: push edx
  loc_004ADF3A: mov eax, var_D0
  loc_004ADF40: mov ecx, [eax]
  loc_004ADF42: mov edx, var_D0
  loc_004ADF48: push edx
  loc_004ADF49: call [ecx+00000044h]
  loc_004ADF4C: fnclex
  loc_004ADF4E: mov var_D4, eax
  loc_004ADF54: cmp var_D4, 00000000h
  loc_004ADF5B: jge 004ADF80h
  loc_004ADF5D: push 00000044h
  loc_004ADF5F: push 004188D4h
  loc_004ADF64: mov eax, var_D0
  loc_004ADF6A: push eax
  loc_004ADF6B: mov ecx, var_D4
  loc_004ADF71: push ecx
  loc_004ADF72: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ADF78: mov var_F8, eax
  loc_004ADF7E: jmp 004ADF8Ah
  loc_004ADF80: mov var_F8, 00000000h
  loc_004ADF8A: lea edx, var_40
  loc_004ADF8D: push edx
  loc_004ADF8E: lea eax, var_3C
  loc_004ADF91: push eax
  loc_004ADF92: push 00000002h
  loc_004ADF94: call [00401058h] ; __vbaFreeObjList
  loc_004ADF9A: add esp, 0000000Ch
  loc_004ADF9D: lea ecx, var_80
  loc_004ADFA0: push ecx
  loc_004ADFA1: lea edx, var_70
  loc_004ADFA4: push edx
  loc_004ADFA5: lea eax, var_60
  loc_004ADFA8: push eax
  loc_004ADFA9: lea ecx, var_50
  loc_004ADFAC: push ecx
  loc_004ADFAD: push 00000004h
  loc_004ADFAF: call [0040104Ch] ; __vbaFreeVarList
  loc_004ADFB5: add esp, 00000014h
  loc_004ADFB8: jmp 004ADFDAh
  loc_004ADFBA: mov var_4, 0000000Bh
  loc_004ADFC1: push FFFFFFFEh
  loc_004ADFC3: call [0040107Ch] ; __vbaResume
  loc_004ADFC9: jmp 004ADFDAh
  loc_004ADFCB: mov var_4, 0000000Dh
  loc_004ADFD2: push FFFFFFFFh
  loc_004ADFD4: call [0040107Ch] ; __vbaResume
  loc_004ADFDA: call [004010E0h] ; __vbaExitProc
  loc_004ADFE0: push 004AE03Dh
  loc_004ADFE5: jmp 004AE03Ch
  loc_004ADFE7: mov edx, var_10
  loc_004ADFEA: and edx, 00000004h
  loc_004ADFED: test edx, edx
  loc_004ADFEF: jz 004ADFFAh
  loc_004ADFF1: lea ecx, var_30
  loc_004ADFF4: call [00401034h] ; __vbaFreeVar
  loc_004ADFFA: lea eax, var_38
  loc_004ADFFD: push eax
  loc_004ADFFE: lea ecx, var_34
  loc_004AE001: push ecx
  loc_004AE002: push 00000002h
  loc_004AE004: call [004012C8h] ; __vbaFreeStrList
  loc_004AE00A: add esp, 0000000Ch
  loc_004AE00D: lea edx, var_40
  loc_004AE010: push edx
  loc_004AE011: lea eax, var_3C
  loc_004AE014: push eax
  loc_004AE015: push 00000002h
  loc_004AE017: call [00401058h] ; __vbaFreeObjList
  loc_004AE01D: add esp, 0000000Ch
  loc_004AE020: lea ecx, var_80
  loc_004AE023: push ecx
  loc_004AE024: lea edx, var_70
  loc_004AE027: push edx
  loc_004AE028: lea eax, var_60
  loc_004AE02B: push eax
  loc_004AE02C: lea ecx, var_50
  loc_004AE02F: push ecx
  loc_004AE030: push 00000004h
  loc_004AE032: call [0040104Ch] ; __vbaFreeVarList
  loc_004AE038: add esp, 00000014h
  loc_004AE03B: ret
  loc_004AE03C: ret
  loc_004AE03D: mov edx, arg_8
  loc_004AE040: mov eax, var_30
  loc_004AE043: mov [edx], eax
  loc_004AE045: mov ecx, var_2C
  loc_004AE048: mov [edx+00000004h], ecx
  loc_004AE04B: mov eax, var_28
  loc_004AE04E: mov [edx+00000008h], eax
  loc_004AE051: mov ecx, var_24
  loc_004AE054: mov [edx+0000000Ch], ecx
  loc_004AE057: mov eax, arg_8
  loc_004AE05A: mov ecx, var_20
  loc_004AE05D: mov fs:[00000000h], ecx
  loc_004AE064: pop edi
  loc_004AE065: pop esi
  loc_004AE066: pop ebx
  loc_004AE067: mov esp, ebp
  loc_004AE069: pop ebp
  loc_004AE06A: retn 000Ch
End Sub

Private Sub Proc_11_17_4ADD10() '4ADD10
  loc_004ADD10: push ebp
  loc_004ADD11: mov ebp, esp
  loc_004ADD13: sub esp, 00000018h
  loc_004ADD16: push 0040C696h ; __vbaExceptHandler
  loc_004ADD1B: mov eax, fs:[00000000h]
  loc_004ADD21: push eax
  loc_004ADD22: mov fs:[00000000h], esp
  loc_004ADD29: mov eax, 000000D8h
  loc_004ADD2E: call 0040C690h ; __vbaChkstk
  loc_004ADD33: push ebx
  loc_004ADD34: push esi
  loc_004ADD35: push edi
  loc_004ADD36: mov var_18, esp
  loc_004ADD39: mov var_14, 00406F98h ; "|"
  loc_004ADD40: mov var_10, 00000000h
  loc_004ADD47: mov var_C, 00000000h
  loc_004ADD4E: mov var_4, 00000001h
  loc_004ADD55: mov var_4, 00000002h
  loc_004ADD5C: push 00000001h
  loc_004ADD5E: call [004010F8h] ; __vbaOnError
  loc_004ADD64: mov var_4, 00000004h
  loc_004ADD6B: mov var_88, 0041CCE8h
  loc_004ADD75: mov var_90, 00000008h
  loc_004ADD7F: lea edx, var_90
  loc_004ADD85: lea ecx, var_50
  loc_004ADD88: call [0040130Ch] ; __vbaVarDup
  loc_004ADD8E: lea eax, var_50
  loc_004ADD91: push eax
  loc_004ADD92: mov ecx, arg_10
  loc_004ADD95: movsx edx, [ecx]
  loc_004ADD98: push edx
  loc_004ADD99: lea eax, var_60
  loc_004ADD9C: push eax
  loc_004ADD9D: call [00401248h] ; rtcStringVar
  loc_004ADDA3: push 00000001h
  loc_004ADDA5: push 00000001h
  loc_004ADDA7: lea ecx, var_60
  loc_004ADDAA: push ecx
  loc_004ADDAB: mov edx, arg_C
  loc_004ADDAE: push edx
  loc_004ADDAF: lea eax, var_70
  loc_004ADDB2: push eax
  loc_004ADDB3: call [00401094h] ; rtcVarFromFormatVar
  loc_004ADDB9: lea edx, var_70
  loc_004ADDBC: lea ecx, var_30
  loc_004ADDBF: call [00401028h] ; __vbaVarMove
  loc_004ADDC5: lea ecx, var_60
  loc_004ADDC8: push ecx
  loc_004ADDC9: lea edx, var_50
  loc_004ADDCC: push edx
  loc_004ADDCD: push 00000002h
  loc_004ADDCF: call [0040104Ch] ; __vbaFreeVarList
  loc_004ADDD5: add esp, 0000000Ch
  loc_004ADDD8: jmp 004ADFDAh
  loc_004ADDDD: mov var_4, 00000007h
  loc_004ADDE4: mov edx, 0041CCD4h ; "StrZero"
  loc_004ADDE9: lea ecx, var_38
  loc_004ADDEC: call [004012B8h] ; __vbaStrCopy
  loc_004ADDF2: mov edx, 00418568h ; "Rotinas"
  loc_004ADDF7: lea ecx, var_34
  loc_004ADDFA: call [004012B8h] ; __vbaStrCopy
  loc_004ADE00: lea eax, var_38
  loc_004ADE03: push eax
  loc_004ADE04: lea ecx, var_34
  loc_004ADE07: push ecx
  loc_004ADE08: call 004D89D0h
  loc_004ADE0D: mov var_D8, eax
  loc_004ADE13: lea edx, var_38
  loc_004ADE16: push edx
  loc_004ADE17: lea eax, var_34
  loc_004ADE1A: push eax
  loc_004ADE1B: push 00000002h
  loc_004ADE1D: call [004012C8h] ; __vbaFreeStrList
  loc_004ADE23: add esp, 0000000Ch
  loc_004ADE26: mov ecx, var_D8
  loc_004ADE2C: mov var_F0, ecx
  loc_004ADE32: cmp var_F0, 00000003h
  loc_004ADE39: jz 004ADE5Fh
  loc_004ADE3B: cmp var_F0, 00000004h
  loc_004ADE42: jz 004ADFBAh
  loc_004ADE48: cmp var_F0, 00000005h
  loc_004ADE4F: jz 004ADFCBh
  loc_004ADE55: jmp 004ADFDAh
  loc_004ADE5A: jmp 004ADFDAh
  loc_004ADE5F: mov var_4, 00000009h
  loc_004ADE66: call [004012DCh] ; rtcErrObj
  loc_004ADE6C: push eax
  loc_004ADE6D: lea edx, var_40
  loc_004ADE70: push edx
  loc_004ADE71: call [004010FCh] ; __vbaObjSet
  loc_004ADE77: mov var_D0, eax
  loc_004ADE7D: mov var_78, 80020004h
  loc_004ADE84: mov var_80, 0000000Ah
  loc_004ADE8B: mov var_68, 80020004h
  loc_004ADE92: mov var_70, 0000000Ah
  loc_004ADE99: mov var_58, 80020004h
  loc_004ADEA0: mov var_60, 0000000Ah
  loc_004ADEA7: mov var_48, 80020004h
  loc_004ADEAE: mov var_50, 0000000Ah
  loc_004ADEB5: call [004012DCh] ; rtcErrObj
  loc_004ADEBB: push eax
  loc_004ADEBC: lea eax, var_3C
  loc_004ADEBF: push eax
  loc_004ADEC0: call [004010FCh] ; __vbaObjSet
  loc_004ADEC6: mov var_C8, eax
  loc_004ADECC: lea ecx, var_C4
  loc_004ADED2: push ecx
  loc_004ADED3: mov edx, var_C8
  loc_004ADED9: mov eax, [edx]
  loc_004ADEDB: mov ecx, var_C8
  loc_004ADEE1: push ecx
  loc_004ADEE2: call [eax+0000001Ch]
  loc_004ADEE5: fnclex
  loc_004ADEE7: mov var_CC, eax
  loc_004ADEED: cmp var_CC, 00000000h
  loc_004ADEF4: jge 004ADF19h
  loc_004ADEF6: push 0000001Ch
  loc_004ADEF8: push 004188D4h
  loc_004ADEFD: mov edx, var_C8
  loc_004ADF03: push edx
  loc_004ADF04: mov eax, var_CC
  loc_004ADF0A: push eax
  loc_004ADF0B: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ADF11: mov var_F4, eax
  loc_004ADF17: jmp 004ADF23h
  loc_004ADF19: mov var_F4, 00000000h
  loc_004ADF23: lea ecx, var_80
  loc_004ADF26: push ecx
  loc_004ADF27: lea edx, var_70
  loc_004ADF2A: push edx
  loc_004ADF2B: lea eax, var_60
  loc_004ADF2E: push eax
  loc_004ADF2F: lea ecx, var_50
  loc_004ADF32: push ecx
  loc_004ADF33: mov edx, var_C4
  loc_004ADF39: push edx
  loc_004ADF3A: mov eax, var_D0
  loc_004ADF40: mov ecx, [eax]
  loc_004ADF42: mov edx, var_D0
  loc_004ADF48: push edx
  loc_004ADF49: call [ecx+00000044h]
  loc_004ADF4C: fnclex
  loc_004ADF4E: mov var_D4, eax
  loc_004ADF54: cmp var_D4, 00000000h
  loc_004ADF5B: jge 004ADF80h
  loc_004ADF5D: push 00000044h
  loc_004ADF5F: push 004188D4h
  loc_004ADF64: mov eax, var_D0
  loc_004ADF6A: push eax
  loc_004ADF6B: mov ecx, var_D4
  loc_004ADF71: push ecx
  loc_004ADF72: call [004010A8h] ; __vbaHresultCheckObj
  loc_004ADF78: mov var_F8, eax
  loc_004ADF7E: jmp 004ADF8Ah
  loc_004ADF80: mov var_F8, 00000000h
  loc_004ADF8A: lea edx, var_40
  loc_004ADF8D: push edx
  loc_004ADF8E: lea eax, var_3C
  loc_004ADF91: push eax
  loc_004ADF92: push 00000002h
  loc_004ADF94: call [00401058h] ; __vbaFreeObjList
  loc_004ADF9A: add esp, 0000000Ch
  loc_004ADF9D: lea ecx, var_80
  loc_004ADFA0: push ecx
  loc_004ADFA1: lea edx, var_70
  loc_004ADFA4: push edx
  loc_004ADFA5: lea eax, var_60
  loc_004ADFA8: push eax
  loc_004ADFA9: lea ecx, var_50
  loc_004ADFAC: push ecx
  loc_004ADFAD: push 00000004h
  loc_004ADFAF: call [0040104Ch] ; __vbaFreeVarList
  loc_004ADFB5: add esp, 00000014h
  loc_004ADFB8: jmp 004ADFDAh
  loc_004ADFBA: mov var_4, 0000000Bh
  loc_004ADFC1: push FFFFFFFEh
  loc_004ADFC3: call [0040107Ch] ; __vbaResume
  loc_004ADFC9: jmp 004ADFDAh
  loc_004ADFCB: mov var_4, 0000000Dh
  loc_004ADFD2: push FFFFFFFFh
  loc_004ADFD4: call [0040107Ch] ; __vbaResume
  loc_004ADFDA: call [004010E0h] ; __vbaExitProc
  loc_004ADFE0: push 004AE03Dh
  loc_004ADFE5: jmp 004AE03Ch
  loc_004ADFE7: mov edx, var_10
  loc_004ADFEA: and edx, 00000004h
  loc_004ADFED: test edx, edx
  loc_004ADFEF: jz 004ADFFAh
  loc_004ADFF1: lea ecx, var_30
  loc_004ADFF4: call [00401034h] ; __vbaFreeVar
  loc_004ADFFA: lea eax, var_38
  loc_004ADFFD: push eax
  loc_004ADFFE: lea ecx, var_34
  loc_004AE001: push ecx
  loc_004AE002: push 00000002h
  loc_004AE004: call [004012C8h] ; __vbaFreeStrList
  loc_004AE00A: add esp, 0000000Ch
  loc_004AE00D: lea edx, var_40
  loc_004AE010: push edx
  loc_004AE011: lea eax, var_3C
  loc_004AE014: push eax
  loc_004AE015: push 00000002h
  loc_004AE017: call [00401058h] ; __vbaFreeObjList
  loc_004AE01D: add esp, 0000000Ch
  loc_004AE020: lea ecx, var_80
  loc_004AE023: push ecx
  loc_004AE024: lea edx, var_70
  loc_004AE027: push edx
  loc_004AE028: lea eax, var_60
  loc_004AE02B: push eax
  loc_004AE02C: lea ecx, var_50
  loc_004AE02F: push ecx
  loc_004AE030: push 00000004h
  loc_004AE032: call [0040104Ch] ; __vbaFreeVarList
  loc_004AE038: add esp, 00000014h
  loc_004AE03B: ret
  loc_004AE03C: ret
  loc_004AE03D: mov edx, arg_8
  loc_004AE040: mov eax, var_30
  loc_004AE043: mov [edx], eax
  loc_004AE045: mov ecx, var_2C
  loc_004AE048: mov [edx+00000004h], ecx
  loc_004AE04B: mov eax, var_28
  loc_004AE04E: mov [edx+00000008h], eax
  loc_004AE051: mov ecx, var_24
  loc_004AE054: mov [edx+0000000Ch], ecx
  loc_004AE057: mov eax, arg_8
  loc_004AE05A: mov ecx, var_20
  loc_004AE05D: mov fs:[00000000h], ecx
  loc_004AE064: pop edi
  loc_004AE065: pop esi
  loc_004AE066: pop ebx
  loc_004AE067: mov esp, ebp
  loc_004AE069: pop ebp
  loc_004AE06A: retn 000Ch
End Sub

Private Function Proc_11_18_4AE070() '4AE070
  loc_004AE070: push ebp
  loc_004AE071: mov ebp, esp
  loc_004AE073: sub esp, 00000018h
  loc_004AE076: push 0040C696h ; __vbaExceptHandler
  loc_004AE07B: mov eax, fs:[00000000h]
  loc_004AE081: push eax
  loc_004AE082: mov fs:[00000000h], esp
  loc_004AE089: mov eax, 00000128h
  loc_004AE08E: call 0040C690h ; __vbaChkstk
  loc_004AE093: push ebx
  loc_004AE094: push esi
  loc_004AE095: push edi
  loc_004AE096: mov var_18, esp
  loc_004AE099: mov var_14, 00407038h ; "~"
  loc_004AE0A0: mov var_10, 00000000h
  loc_004AE0A7: mov var_C, 00000000h
  loc_004AE0AE: mov var_4, 00000001h
  loc_004AE0B5: mov edx, arg_8
  loc_004AE0B8: lea ecx, var_48
  loc_004AE0BB: call [004012B8h] ; __vbaStrCopy
  loc_004AE0C1: lea edx, arg_C
  loc_004AE0C4: lea ecx, var_40
  loc_004AE0C7: call [0040130Ch] ; __vbaVarDup
  loc_004AE0CD: mov var_4, 00000002h
  loc_004AE0D4: push 00000001h
  loc_004AE0D6: call [004010F8h] ; __vbaOnError
  loc_004AE0DC: mov var_4, 00000005h
  loc_004AE0E3: movsx eax, arg_1C
  loc_004AE0E7: test eax, eax
  loc_004AE0E9: jz 004AE2A5h
  loc_004AE0EF: mov var_4, 00000007h
  loc_004AE0F6: mov edx, 00418F58h
  loc_004AE0FB: lea ecx, var_28
  loc_004AE0FE: call [004012B8h] ; __vbaStrCopy
  loc_004AE104: mov var_4, 0000000Ah
  loc_004AE10B: mov ecx, var_48
  loc_004AE10E: push ecx
  loc_004AE10F: call [0040103Ch] ; __vbaLenBstr
  loc_004AE115: mov ecx, eax
  loc_004AE117: call [004011A8h] ; __vbaI2I4
  loc_004AE11D: mov var_110, ax
  loc_004AE124: mov var_10C, 0002h
  loc_004AE12D: mov var_44, 0001h
  loc_004AE133: jmp 004AE14Ah
  loc_004AE135: mov dx, var_44
  loc_004AE139: add dx, var_10C
  loc_004AE140: jo 004AE982h
  loc_004AE146: mov var_44, dx
  loc_004AE14A: mov ax, var_44
  loc_004AE14E: cmp ax, var_110
  loc_004AE155: jg 004AE292h
  loc_004AE15B: mov var_4, 0000000Ch
  loc_004AE162: mov var_68, 00000002h
  loc_004AE169: mov var_70, 00000002h
  loc_004AE170: lea ecx, var_48
  loc_004AE173: mov var_B8, ecx
  loc_004AE179: mov var_C0, 00004008h
  loc_004AE183: lea edx, var_70
  loc_004AE186: push edx
  loc_004AE187: movsx eax, var_44
  loc_004AE18B: push eax
  loc_004AE18C: lea ecx, var_C0
  loc_004AE192: push ecx
  loc_004AE193: lea edx, var_80
  loc_004AE196: push edx
  loc_004AE197: call [00401164h] ; rtcMidCharVar
  loc_004AE19D: mov var_D8, 0041F868h ; "&h"
  loc_004AE1A7: mov var_E0, 00000008h
  loc_004AE1B1: lea eax, var_A0
  loc_004AE1B7: push eax
  loc_004AE1B8: lea ecx, var_E0
  loc_004AE1BE: push ecx
  loc_004AE1BF: lea edx, var_80
  loc_004AE1C2: push edx
  loc_004AE1C3: lea eax, var_90
  loc_004AE1C9: push eax
  loc_004AE1CA: call [00401304h] ; __vbaVarAdd
  loc_004AE1D0: push eax
  loc_004AE1D1: call [004011BCh] ; rtDecFromVar
  loc_004AE1D7: mov var_FC, eax
  loc_004AE1DD: cmp var_FC, 00000000h
  loc_004AE1E4: jge 004AE1FBh
  loc_004AE1E6: mov ecx, var_FC
  loc_004AE1EC: push ecx
  loc_004AE1ED: call [00401020h] ; __vbaHresultCheck
  loc_004AE1F3: mov var_13C, eax
  loc_004AE1F9: jmp 004AE205h
  loc_004AE1FB: mov var_13C, 00000000h
  loc_004AE205: lea edx, var_A0
  loc_004AE20B: push edx
  loc_004AE20C: call [004012E8h] ; __vbaI4Var
  loc_004AE212: push eax
  loc_004AE213: lea eax, var_B0
  loc_004AE219: push eax
  loc_004AE21A: call [00401254h] ; rtcVarBstrFromAnsi
  loc_004AE220: mov ecx, var_28
  loc_004AE223: push ecx
  loc_004AE224: lea edx, var_B0
  loc_004AE22A: push edx
  loc_004AE22B: call [00401064h] ; __vbaStrErrVarCopy
  loc_004AE231: mov edx, eax
  loc_004AE233: lea ecx, var_50
  loc_004AE236: call [00401358h] ; __vbaStrMove
  loc_004AE23C: push eax
  loc_004AE23D: call [00401084h] ; __vbaStrCat
  loc_004AE243: mov edx, eax
  loc_004AE245: lea ecx, var_28
  loc_004AE248: call [00401358h] ; __vbaStrMove
  loc_004AE24E: lea ecx, var_50
  loc_004AE251: call [004013A8h] ; __vbaFreeStr
  loc_004AE257: lea eax, var_B0
  loc_004AE25D: push eax
  loc_004AE25E: lea ecx, var_B0
  loc_004AE264: push ecx
  loc_004AE265: lea edx, var_A0
  loc_004AE26B: push edx
  loc_004AE26C: lea eax, var_90
  loc_004AE272: push eax
  loc_004AE273: lea ecx, var_80
  loc_004AE276: push ecx
  loc_004AE277: lea edx, var_70
  loc_004AE27A: push edx
  loc_004AE27B: push 00000006h
  loc_004AE27D: call [0040104Ch] ; __vbaFreeVarList
  loc_004AE283: add esp, 0000001Ch
  loc_004AE286: mov var_4, 0000000Eh
  loc_004AE28D: jmp 004AE135h
  loc_004AE292: mov var_4, 00000010h
  loc_004AE299: mov edx, var_28
  loc_004AE29C: lea ecx, var_48
  loc_004AE29F: call [004012B8h] ; __vbaStrCopy
  loc_004AE2A5: mov var_4, 00000017h
  loc_004AE2AC: mov edx, 00418F58h
  loc_004AE2B1: lea ecx, var_24
  loc_004AE2B4: call [004012B8h] ; __vbaStrCopy
  loc_004AE2BA: mov var_4, 00000019h
  loc_004AE2C1: mov var_4C, 0001h
  loc_004AE2C7: mov var_4, 0000001Bh
  loc_004AE2CE: lea eax, var_40
  loc_004AE2D1: push eax
  loc_004AE2D2: call [004010D4h] ; rtcIsMissing
  loc_004AE2D8: movsx ecx, ax
  loc_004AE2DB: test ecx, ecx
  loc_004AE2DD: jz 004AE309h
  loc_004AE2DF: mov var_4, 0000001Ch
  loc_004AE2E6: mov var_B8, 0041CBA0h ; "CCLSW"
  loc_004AE2F0: mov var_C0, 00000008h
  loc_004AE2FA: lea edx, var_C0
  loc_004AE300: lea ecx, var_40
  loc_004AE303: call [00401330h] ; __vbaVarCopy
  loc_004AE309: mov var_4, 0000001Fh
  loc_004AE310: mov edx, var_48
  loc_004AE313: push edx
  loc_004AE314: call [0040103Ch] ; __vbaLenBstr
  loc_004AE31A: mov ecx, eax
  loc_004AE31C: call [004011A8h] ; __vbaI2I4
  loc_004AE322: mov var_118, ax
  loc_004AE329: mov var_114, 0001h
  loc_004AE332: mov var_2C, 0001h
  loc_004AE338: jmp 004AE34Fh
  loc_004AE33A: mov ax, var_2C
  loc_004AE33E: add ax, var_114
  loc_004AE345: jo 004AE982h
  loc_004AE34B: mov var_2C, ax
  loc_004AE34F: mov cx, var_2C
  loc_004AE353: cmp cx, var_118
  loc_004AE35A: jg 004AE4DAh
  loc_004AE360: mov var_4, 00000021h
  loc_004AE367: mov edx, var_24
  loc_004AE36A: mov var_D8, edx
  loc_004AE370: mov var_E0, 00000008h
  loc_004AE37A: mov var_68, 00000001h
  loc_004AE381: mov var_70, 00000002h
  loc_004AE388: mov var_78, 00000001h
  loc_004AE38F: mov var_80, 00000002h
  loc_004AE396: lea eax, var_70
  loc_004AE399: push eax
  loc_004AE39A: movsx ecx, var_2C
  loc_004AE39E: push ecx
  loc_004AE39F: mov edx, var_48
  loc_004AE3A2: push edx
  loc_004AE3A3: call [0040114Ch] ; rtcMidCharBstr
  loc_004AE3A9: mov edx, eax
  loc_004AE3AB: lea ecx, var_50
  loc_004AE3AE: call [00401358h] ; __vbaStrMove
  loc_004AE3B4: push eax
  loc_004AE3B5: call [0040105Ch] ; rtcAnsiValueBstr
  loc_004AE3BB: mov si, ax
  loc_004AE3BE: lea eax, var_80
  loc_004AE3C1: push eax
  loc_004AE3C2: movsx ecx, var_4C
  loc_004AE3C6: push ecx
  loc_004AE3C7: lea edx, var_40
  loc_004AE3CA: push edx
  loc_004AE3CB: lea eax, var_54
  loc_004AE3CE: push eax
  loc_004AE3CF: call [00401268h] ; __vbaStrVarVal
  loc_004AE3D5: push eax
  loc_004AE3D6: call [0040114Ch] ; rtcMidCharBstr
  loc_004AE3DC: mov edx, eax
  loc_004AE3DE: lea ecx, var_58
  loc_004AE3E1: call [00401358h] ; __vbaStrMove
  loc_004AE3E7: push eax
  loc_004AE3E8: call [0040105Ch] ; rtcAnsiValueBstr
  loc_004AE3EE: xor si, ax
  loc_004AE3F1: movsx ecx, si
  loc_004AE3F4: push ecx
  loc_004AE3F5: lea edx, var_90
  loc_004AE3FB: push edx
  loc_004AE3FC: call [00401254h] ; rtcVarBstrFromAnsi
  loc_004AE402: lea eax, var_E0
  loc_004AE408: push eax
  loc_004AE409: lea ecx, var_90
  loc_004AE40F: push ecx
  loc_004AE410: lea edx, var_A0
  loc_004AE416: push edx
  loc_004AE417: call [00401304h] ; __vbaVarAdd
  loc_004AE41D: push eax
  loc_004AE41E: call [00401040h] ; __vbaStrVarMove
  loc_004AE424: mov edx, eax
  loc_004AE426: lea ecx, var_24
  loc_004AE429: call [00401358h] ; __vbaStrMove
  loc_004AE42F: lea eax, var_58
  loc_004AE432: push eax
  loc_004AE433: lea ecx, var_54
  loc_004AE436: push ecx
  loc_004AE437: lea edx, var_50
  loc_004AE43A: push edx
  loc_004AE43B: push 00000003h
  loc_004AE43D: call [004012C8h] ; __vbaFreeStrList
  loc_004AE443: add esp, 00000010h
  loc_004AE446: lea eax, var_A0
  loc_004AE44C: push eax
  loc_004AE44D: lea ecx, var_90
  loc_004AE453: push ecx
  loc_004AE454: lea edx, var_80
  loc_004AE457: push edx
  loc_004AE458: lea eax, var_70
  loc_004AE45B: push eax
  loc_004AE45C: push 00000004h
  loc_004AE45E: call [0040104Ch] ; __vbaFreeVarList
  loc_004AE464: add esp, 00000014h
  loc_004AE467: mov var_4, 00000023h
  loc_004AE46E: mov cx, var_4C
  loc_004AE472: mov var_B8, cx
  loc_004AE479: mov var_C0, 00008002h
  loc_004AE483: lea edx, var_C0
  loc_004AE489: push edx
  loc_004AE48A: lea eax, var_40
  loc_004AE48D: push eax
  loc_004AE48E: lea ecx, var_70
  loc_004AE491: push ecx
  loc_004AE492: call [004010B4h] ; __vbaLenVar
  loc_004AE498: push eax
  loc_004AE499: call [00401088h] ; __vbaVarTextTstEq
  loc_004AE49F: movsx edx, ax
  loc_004AE4A2: test edx, edx
  loc_004AE4A4: jz 004AE4B5h
  loc_004AE4A6: mov var_4, 00000024h
  loc_004AE4AD: mov var_4C, 0001h
  loc_004AE4B3: jmp 004AE4CEh
  loc_004AE4B5: mov var_4, 00000026h
  loc_004AE4BC: mov ax, var_4C
  loc_004AE4C0: add ax, 0001h
  loc_004AE4C4: jo 004AE982h
  loc_004AE4CA: mov var_4C, ax
  loc_004AE4CE: mov var_4, 00000029h
  loc_004AE4D5: jmp 004AE33Ah
  loc_004AE4DA: mov var_4, 0000002Bh
  loc_004AE4E1: movsx ecx, arg_20
  loc_004AE4E5: test ecx, ecx
  loc_004AE4E7: jz 004AE6A7h
  loc_004AE4ED: mov var_4, 0000002Dh
  loc_004AE4F4: mov edx, 00418F58h
  loc_004AE4F9: lea ecx, var_28
  loc_004AE4FC: call [004012B8h] ; __vbaStrCopy
  loc_004AE502: mov var_4, 0000002Fh
  loc_004AE509: mov edx, var_24
  loc_004AE50C: push edx
  loc_004AE50D: call [0040103Ch] ; __vbaLenBstr
  loc_004AE513: mov ecx, eax
  loc_004AE515: call [004011A8h] ; __vbaI2I4
  loc_004AE51B: mov var_120, ax
  loc_004AE522: mov var_11C, 0001h
  loc_004AE52B: mov var_44, 0001h
  loc_004AE531: jmp 004AE548h
  loc_004AE533: mov ax, var_44
  loc_004AE537: add ax, var_11C
  loc_004AE53E: jo 004AE982h
  loc_004AE544: mov var_44, ax
  loc_004AE548: mov cx, var_44
  loc_004AE54C: cmp cx, var_120
  loc_004AE553: jg 004AE694h
  loc_004AE559: mov var_4, 00000031h
  loc_004AE560: mov var_68, 00000001h
  loc_004AE567: mov var_70, 00000002h
  loc_004AE56E: lea edx, var_24
  loc_004AE571: mov var_B8, edx
  loc_004AE577: mov var_C0, 00004008h
  loc_004AE581: lea eax, var_70
  loc_004AE584: push eax
  loc_004AE585: movsx ecx, var_44
  loc_004AE589: push ecx
  loc_004AE58A: lea edx, var_C0
  loc_004AE590: push edx
  loc_004AE591: lea eax, var_80
  loc_004AE594: push eax
  loc_004AE595: call [00401164h] ; rtcMidCharVar
  loc_004AE59B: lea ecx, var_80
  loc_004AE59E: push ecx
  loc_004AE59F: lea edx, var_50
  loc_004AE5A2: push edx
  loc_004AE5A3: call [00401268h] ; __vbaStrVarVal
  loc_004AE5A9: push eax
  loc_004AE5AA: call [0040105Ch] ; rtcAnsiValueBstr
  loc_004AE5B0: mov var_88, ax
  loc_004AE5B7: mov var_90, 00000002h
  loc_004AE5C1: lea eax, var_90
  loc_004AE5C7: push eax
  loc_004AE5C8: lea ecx, var_A0
  loc_004AE5CE: push ecx
  loc_004AE5CF: call [004012B4h] ; rtcHexVarFromVar
  loc_004AE5D5: mov var_A8, 80020004h
  loc_004AE5DF: mov var_B0, 0000000Ah
  loc_004AE5E9: mov var_F4, 0002h
  loc_004AE5F2: lea edx, var_A0
  loc_004AE5F8: push edx
  loc_004AE5F9: call [00401064h] ; __vbaStrErrVarCopy
  loc_004AE5FF: mov edx, eax
  loc_004AE601: lea ecx, var_54
  loc_004AE604: call [00401358h] ; __vbaStrMove
  loc_004AE60A: mov eax, var_28
  loc_004AE60D: push eax
  loc_004AE60E: lea ecx, var_B0
  loc_004AE614: push ecx
  loc_004AE615: lea edx, var_F4
  loc_004AE61B: push edx
  loc_004AE61C: lea eax, var_54
  loc_004AE61F: push eax
  loc_004AE620: call 004AF690h
  loc_004AE625: mov edx, eax
  loc_004AE627: lea ecx, var_58
  loc_004AE62A: call [00401358h] ; __vbaStrMove
  loc_004AE630: push eax
  loc_004AE631: call [00401084h] ; __vbaStrCat
  loc_004AE637: mov edx, eax
  loc_004AE639: lea ecx, var_28
  loc_004AE63C: call [00401358h] ; __vbaStrMove
  loc_004AE642: lea ecx, var_58
  loc_004AE645: push ecx
  loc_004AE646: lea edx, var_54
  loc_004AE649: push edx
  loc_004AE64A: lea eax, var_50
  loc_004AE64D: push eax
  loc_004AE64E: push 00000003h
  loc_004AE650: call [004012C8h] ; __vbaFreeStrList
  loc_004AE656: add esp, 00000010h
  loc_004AE659: lea ecx, var_B0
  loc_004AE65F: push ecx
  loc_004AE660: lea edx, var_A0
  loc_004AE666: push edx
  loc_004AE667: lea eax, var_A0
  loc_004AE66D: push eax
  loc_004AE66E: lea ecx, var_90
  loc_004AE674: push ecx
  loc_004AE675: lea edx, var_80
  loc_004AE678: push edx
  loc_004AE679: lea eax, var_70
  loc_004AE67C: push eax
  loc_004AE67D: push 00000006h
  loc_004AE67F: call [0040104Ch] ; __vbaFreeVarList
  loc_004AE685: add esp, 0000001Ch
  loc_004AE688: mov var_4, 00000033h
  loc_004AE68F: jmp 004AE533h
  loc_004AE694: mov var_4, 00000035h
  loc_004AE69B: mov edx, var_28
  loc_004AE69E: lea ecx, var_24
  loc_004AE6A1: call [004012B8h] ; __vbaStrCopy
  loc_004AE6A7: mov var_4, 00000039h
  loc_004AE6AE: mov edx, var_24
  loc_004AE6B1: lea ecx, var_30
  loc_004AE6B4: call [004012B8h] ; __vbaStrCopy
  loc_004AE6BA: jmp 004AE8D4h
  loc_004AE6BF: mov var_4, 0000003Ch
  loc_004AE6C6: mov edx, 0041CB8Ch ; "CRIPTO"
  loc_004AE6CB: lea ecx, var_54
  loc_004AE6CE: call [004012B8h] ; __vbaStrCopy
  loc_004AE6D4: mov edx, 00418568h ; "Rotinas"
  loc_004AE6D9: lea ecx, var_50
  loc_004AE6DC: call [004012B8h] ; __vbaStrCopy
  loc_004AE6E2: lea ecx, var_54
  loc_004AE6E5: push ecx
  loc_004AE6E6: lea edx, var_50
  loc_004AE6E9: push edx
  loc_004AE6EA: call 004D89D0h
  loc_004AE6EF: mov var_124, eax
  loc_004AE6F5: lea eax, var_54
  loc_004AE6F8: push eax
  loc_004AE6F9: lea ecx, var_50
  loc_004AE6FC: push ecx
  loc_004AE6FD: push 00000002h
  loc_004AE6FF: call [004012C8h] ; __vbaFreeStrList
  loc_004AE705: add esp, 0000000Ch
  loc_004AE708: mov edx, var_124
  loc_004AE70E: mov var_140, edx
  loc_004AE714: cmp var_140, 00000003h
  loc_004AE71B: jz 004AE741h
  loc_004AE71D: cmp var_140, 00000004h
  loc_004AE724: jz 004AE8B4h
  loc_004AE72A: cmp var_140, 00000005h
  loc_004AE731: jz 004AE8C5h
  loc_004AE737: jmp 004AE8D4h
  loc_004AE73C: jmp 004AE8D4h
  loc_004AE741: mov var_4, 0000003Eh
  loc_004AE748: call [004012DCh] ; rtcErrObj
  loc_004AE74E: push eax
  loc_004AE74F: lea eax, var_60
  loc_004AE752: push eax
  loc_004AE753: call [004010FCh] ; __vbaObjSet
  loc_004AE759: mov var_104, eax
  loc_004AE75F: mov var_98, 80020004h
  loc_004AE769: mov var_A0, 0000000Ah
  loc_004AE773: mov var_88, 80020004h
  loc_004AE77D: mov var_90, 0000000Ah
  loc_004AE787: mov var_78, 80020004h
  loc_004AE78E: mov var_80, 0000000Ah
  loc_004AE795: mov var_68, 80020004h
  loc_004AE79C: mov var_70, 0000000Ah
  loc_004AE7A3: call [004012DCh] ; rtcErrObj
  loc_004AE7A9: push eax
  loc_004AE7AA: lea ecx, var_5C
  loc_004AE7AD: push ecx
  loc_004AE7AE: call [004010FCh] ; __vbaObjSet
  loc_004AE7B4: mov var_FC, eax
  loc_004AE7BA: lea edx, var_F8
  loc_004AE7C0: push edx
  loc_004AE7C1: mov eax, var_FC
  loc_004AE7C7: mov ecx, [eax]
  loc_004AE7C9: mov edx, var_FC
  loc_004AE7CF: push edx
  loc_004AE7D0: call [ecx+0000001Ch]
  loc_004AE7D3: fnclex
  loc_004AE7D5: mov var_100, eax
  loc_004AE7DB: cmp var_100, 00000000h
  loc_004AE7E2: jge 004AE807h
  loc_004AE7E4: push 0000001Ch
  loc_004AE7E6: push 004188D4h
  loc_004AE7EB: mov eax, var_FC
  loc_004AE7F1: push eax
  loc_004AE7F2: mov ecx, var_100
  loc_004AE7F8: push ecx
  loc_004AE7F9: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AE7FF: mov var_144, eax
  loc_004AE805: jmp 004AE811h
  loc_004AE807: mov var_144, 00000000h
  loc_004AE811: lea edx, var_A0
  loc_004AE817: push edx
  loc_004AE818: lea eax, var_90
  loc_004AE81E: push eax
  loc_004AE81F: lea ecx, var_80
  loc_004AE822: push ecx
  loc_004AE823: lea edx, var_70
  loc_004AE826: push edx
  loc_004AE827: mov eax, var_F8
  loc_004AE82D: push eax
  loc_004AE82E: mov ecx, var_104
  loc_004AE834: mov edx, [ecx]
  loc_004AE836: mov eax, var_104
  loc_004AE83C: push eax
  loc_004AE83D: call [edx+00000044h]
  loc_004AE840: fnclex
  loc_004AE842: mov var_108, eax
  loc_004AE848: cmp var_108, 00000000h
  loc_004AE84F: jge 004AE874h
  loc_004AE851: push 00000044h
  loc_004AE853: push 004188D4h
  loc_004AE858: mov ecx, var_104
  loc_004AE85E: push ecx
  loc_004AE85F: mov edx, var_108
  loc_004AE865: push edx
  loc_004AE866: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AE86C: mov var_148, eax
  loc_004AE872: jmp 004AE87Eh
  loc_004AE874: mov var_148, 00000000h
  loc_004AE87E: lea eax, var_60
  loc_004AE881: push eax
  loc_004AE882: lea ecx, var_5C
  loc_004AE885: push ecx
  loc_004AE886: push 00000002h
  loc_004AE888: call [00401058h] ; __vbaFreeObjList
  loc_004AE88E: add esp, 0000000Ch
  loc_004AE891: lea edx, var_A0
  loc_004AE897: push edx
  loc_004AE898: lea eax, var_90
  loc_004AE89E: push eax
  loc_004AE89F: lea ecx, var_80
  loc_004AE8A2: push ecx
  loc_004AE8A3: lea edx, var_70
  loc_004AE8A6: push edx
  loc_004AE8A7: push 00000004h
  loc_004AE8A9: call [0040104Ch] ; __vbaFreeVarList
  loc_004AE8AF: add esp, 00000014h
  loc_004AE8B2: jmp 004AE8D4h
  loc_004AE8B4: mov var_4, 00000040h
  loc_004AE8BB: push FFFFFFFEh
  loc_004AE8BD: call [0040107Ch] ; __vbaResume
  loc_004AE8C3: jmp 004AE8D4h
  loc_004AE8C5: mov var_4, 00000042h
  loc_004AE8CC: push FFFFFFFFh
  loc_004AE8CE: call [0040107Ch] ; __vbaResume
  loc_004AE8D4: call [004010E0h] ; __vbaExitProc
  loc_004AE8DA: push 004AE96Ch
  loc_004AE8DF: jmp 004AE947h
  loc_004AE8E1: mov eax, var_10
  loc_004AE8E4: and eax, 00000004h
  loc_004AE8E7: test eax, eax
  loc_004AE8E9: jz 004AE8F4h
  loc_004AE8EB: lea ecx, var_30
  loc_004AE8EE: call [004013A8h] ; __vbaFreeStr
  loc_004AE8F4: lea ecx, var_58
  loc_004AE8F7: push ecx
  loc_004AE8F8: lea edx, var_54
  loc_004AE8FB: push edx
  loc_004AE8FC: lea eax, var_50
  loc_004AE8FF: push eax
  loc_004AE900: push 00000003h
  loc_004AE902: call [004012C8h] ; __vbaFreeStrList
  loc_004AE908: add esp, 00000010h
  loc_004AE90B: lea ecx, var_60
  loc_004AE90E: push ecx
  loc_004AE90F: lea edx, var_5C
  loc_004AE912: push edx
  loc_004AE913: push 00000002h
  loc_004AE915: call [00401058h] ; __vbaFreeObjList
  loc_004AE91B: add esp, 0000000Ch
  loc_004AE91E: lea eax, var_B0
  loc_004AE924: push eax
  loc_004AE925: lea ecx, var_A0
  loc_004AE92B: push ecx
  loc_004AE92C: lea edx, var_90
  loc_004AE932: push edx
  loc_004AE933: lea eax, var_80
  loc_004AE936: push eax
  loc_004AE937: lea ecx, var_70
  loc_004AE93A: push ecx
  loc_004AE93B: push 00000005h
  loc_004AE93D: call [0040104Ch] ; __vbaFreeVarList
  loc_004AE943: add esp, 00000018h
  loc_004AE946: ret
  loc_004AE947: lea ecx, var_24
  loc_004AE94A: call [004013A8h] ; __vbaFreeStr
  loc_004AE950: lea ecx, var_28
  loc_004AE953: call [004013A8h] ; __vbaFreeStr
  loc_004AE959: lea ecx, var_40
  loc_004AE95C: call [00401034h] ; __vbaFreeVar
  loc_004AE962: lea ecx, var_48
  loc_004AE965: call [004013A8h] ; __vbaFreeStr
  loc_004AE96B: ret
  loc_004AE96C: mov eax, var_30
  loc_004AE96F: mov ecx, var_20
  loc_004AE972: mov fs:[00000000h], ecx
  loc_004AE979: pop edi
  loc_004AE97A: pop esi
  loc_004AE97B: pop ebx
  loc_004AE97C: mov esp, ebp
  loc_004AE97E: pop ebp
  loc_004AE97F: retn 001Ch
End Function

Private Sub Proc_11_19_4AE990() '4AE990
  loc_004AE990: push ebp
  loc_004AE991: mov ebp, esp
  loc_004AE993: sub esp, 00000018h
  loc_004AE996: push 0040C696h ; __vbaExceptHandler
  loc_004AE99B: mov eax, fs:[00000000h]
  loc_004AE9A1: push eax
  loc_004AE9A2: mov fs:[00000000h], esp
  loc_004AE9A9: mov eax, 0000017Ch
  loc_004AE9AE: call 0040C690h ; __vbaChkstk
  loc_004AE9B3: push ebx
  loc_004AE9B4: push esi
  loc_004AE9B5: push edi
  loc_004AE9B6: mov var_18, esp
  loc_004AE9B9: mov var_14, 00407210h ; "~"
  loc_004AE9C0: mov var_10, 00000000h
  loc_004AE9C7: mov var_C, 00000000h
  loc_004AE9CE: mov var_4, 00000001h
  loc_004AE9D5: mov var_4, 00000002h
  loc_004AE9DC: push 00000001h
  loc_004AE9DE: call [004010F8h] ; __vbaOnError
  loc_004AE9E4: mov var_4, 00000005h
  loc_004AE9EB: mov edx, 00418F58h
  loc_004AE9F0: lea ecx, var_34
  loc_004AE9F3: call [004012B8h] ; __vbaStrCopy
  loc_004AE9F9: mov var_4, 00000007h
  loc_004AEA00: mov eax, arg_8
  loc_004AEA03: mov ecx, [eax]
  loc_004AEA05: push ecx
  loc_004AEA06: push 00000001h
  loc_004AEA08: call [00401264h] ; __vbaUbound
  loc_004AEA0E: mov ecx, eax
  loc_004AEA10: call [004011A8h] ; __vbaI2I4
  loc_004AEA16: mov var_13C, ax
  loc_004AEA1D: mov var_138, 0001h
  loc_004AEA26: mov edx, arg_8
  loc_004AEA29: mov eax, [edx]
  loc_004AEA2B: push eax
  loc_004AEA2C: push 00000001h
  loc_004AEA2E: call [004011C8h] ; __vbaLbound
  loc_004AEA34: mov ecx, eax
  loc_004AEA36: call [004011A8h] ; __vbaI2I4
  loc_004AEA3C: mov var_30, ax
  loc_004AEA40: jmp 004AEA57h
  loc_004AEA42: mov cx, var_30
  loc_004AEA46: add cx, var_138
  loc_004AEA4D: jo 004AF67Dh
  loc_004AEA53: mov var_30, cx
  loc_004AEA57: mov dx, var_30
  loc_004AEA5B: cmp dx, var_13C
  loc_004AEA62: jg 004AF32Fh
  loc_004AEA68: mov var_4, 00000009h
  loc_004AEA6F: mov eax, arg_8
  loc_004AEA72: mov ecx, [eax]
  loc_004AEA74: push ecx
  loc_004AEA75: lea edx, var_38
  loc_004AEA78: push edx
  loc_004AEA79: call [004012FCh] ; __vbaAryLock
  loc_004AEA7F: cmp var_38, 00000000h
  loc_004AEA83: jz 004AEAD5h
  loc_004AEA85: mov eax, var_38
  loc_004AEA88: cmp [eax], 0001h
  loc_004AEA8C: jnz 004AEAD5h
  loc_004AEA8E: movsx ecx, var_30
  loc_004AEA92: mov edx, var_38
  loc_004AEA95: sub ecx, [edx+00000014h]
  loc_004AEA98: mov var_128, ecx
  loc_004AEA9E: mov eax, var_38
  loc_004AEAA1: mov ecx, var_128
  loc_004AEAA7: cmp ecx, [eax+00000010h]
  loc_004AEAAA: jae 004AEAB8h
  loc_004AEAAC: mov var_15C, 00000000h
  loc_004AEAB6: jmp 004AEAC4h
  loc_004AEAB8: call [00401188h] ; __vbaGenerateBoundsError
  loc_004AEABE: mov var_15C, eax
  loc_004AEAC4: mov edx, var_128
  loc_004AEACA: shl edx, 04h
  loc_004AEACD: mov var_160, edx
  loc_004AEAD3: jmp 004AEAE1h
  loc_004AEAD5: call [00401188h] ; __vbaGenerateBoundsError
  loc_004AEADB: mov var_160, eax
  loc_004AEAE1: mov eax, var_38
  loc_004AEAE4: mov ecx, [eax+0000000Ch]
  loc_004AEAE7: add ecx, var_160
  loc_004AEAED: call [00401014h] ; __vbaVargParmRef
  loc_004AEAF3: push eax
  loc_004AEAF4: call [004011B0h] ; rtcVarType
  loc_004AEAFA: mov var_124, eax
  loc_004AEB00: lea ecx, var_38
  loc_004AEB03: push ecx
  loc_004AEB04: call [00401398h] ; __vbaAryUnlock
  loc_004AEB0A: mov ecx, var_124
  loc_004AEB10: call [004011A8h] ; __vbaI2I4
  loc_004AEB16: mov var_2C, ax
  loc_004AEB1A: mov var_4, 0000000Bh
  loc_004AEB21: mov dx, var_2C
  loc_004AEB25: mov var_140, dx
  loc_004AEB2C: mov var_4, 0000000Ch
  loc_004AEB33: mov ecx, 00000008h
  loc_004AEB38: call [004011A8h] ; __vbaI2I4
  loc_004AEB3E: cmp var_140, ax
  loc_004AEB45: jnz 004AED4Dh
  loc_004AEB4B: mov var_4, 0000000Eh
  loc_004AEB52: mov eax, arg_8
  loc_004AEB55: cmp [eax], 00000000h
  loc_004AEB58: jz 004AEBB0h
  loc_004AEB5A: mov ecx, arg_8
  loc_004AEB5D: mov edx, [ecx]
  loc_004AEB5F: cmp [edx], 0001h
  loc_004AEB63: jnz 004AEBB0h
  loc_004AEB65: movsx eax, var_30
  loc_004AEB69: mov ecx, arg_8
  loc_004AEB6C: mov edx, [ecx]
  loc_004AEB6E: sub eax, [edx+00000014h]
  loc_004AEB71: mov var_128, eax
  loc_004AEB77: mov eax, arg_8
  loc_004AEB7A: mov ecx, [eax]
  loc_004AEB7C: mov edx, var_128
  loc_004AEB82: cmp edx, [ecx+00000010h]
  loc_004AEB85: jae 004AEB93h
  loc_004AEB87: mov var_164, 00000000h
  loc_004AEB91: jmp 004AEB9Fh
  loc_004AEB93: call [00401188h] ; __vbaGenerateBoundsError
  loc_004AEB99: mov var_164, eax
  loc_004AEB9F: mov eax, var_128
  loc_004AEBA5: shl eax, 04h
  loc_004AEBA8: mov var_168, eax
  loc_004AEBAE: jmp 004AEBBCh
  loc_004AEBB0: call [00401188h] ; __vbaGenerateBoundsError
  loc_004AEBB6: mov var_168, eax
  loc_004AEBBC: mov var_F8, 00000000h
  loc_004AEBC6: mov var_100, 00008002h
  loc_004AEBD0: mov ecx, arg_8
  loc_004AEBD3: mov edx, [ecx]
  loc_004AEBD5: mov edx, [edx+0000000Ch]
  loc_004AEBD8: add edx, var_168
  loc_004AEBDE: lea ecx, var_F0
  loc_004AEBE4: call [0040102Ch] ; __vbaVarVargNofree
  loc_004AEBEA: push eax
  loc_004AEBEB: lea eax, var_60
  loc_004AEBEE: push eax
  loc_004AEBEF: call [004010B4h] ; __vbaLenVar
  loc_004AEBF5: push eax
  loc_004AEBF6: lea ecx, var_100
  loc_004AEBFC: push ecx
  loc_004AEBFD: call [004012CCh] ; __vbaVarTextTstGt
  loc_004AEC03: movsx edx, ax
  loc_004AEC06: test edx, edx
  loc_004AEC08: jz 004AED27h
  loc_004AEC0E: mov var_4, 00000010h
  loc_004AEC15: mov eax, arg_8
  loc_004AEC18: cmp [eax], 00000000h
  loc_004AEC1B: jz 004AEC73h
  loc_004AEC1D: mov ecx, arg_8
  loc_004AEC20: mov edx, [ecx]
  loc_004AEC22: cmp [edx], 0001h
  loc_004AEC26: jnz 004AEC73h
  loc_004AEC28: movsx eax, var_30
  loc_004AEC2C: mov ecx, arg_8
  loc_004AEC2F: mov edx, [ecx]
  loc_004AEC31: sub eax, [edx+00000014h]
  loc_004AEC34: mov var_128, eax
  loc_004AEC3A: mov eax, arg_8
  loc_004AEC3D: mov ecx, [eax]
  loc_004AEC3F: mov edx, var_128
  loc_004AEC45: cmp edx, [ecx+00000010h]
  loc_004AEC48: jae 004AEC56h
  loc_004AEC4A: mov var_16C, 00000000h
  loc_004AEC54: jmp 004AEC62h
  loc_004AEC56: call [00401188h] ; __vbaGenerateBoundsError
  loc_004AEC5C: mov var_16C, eax
  loc_004AEC62: mov eax, var_128
  loc_004AEC68: shl eax, 04h
  loc_004AEC6B: mov var_170, eax
  loc_004AEC71: jmp 004AEC7Fh
  loc_004AEC73: call [00401188h] ; __vbaGenerateBoundsError
  loc_004AEC79: mov var_170, eax
  loc_004AEC7F: mov ecx, var_34
  loc_004AEC82: push ecx
  loc_004AEC83: push 0041F884h ; ",'"
  loc_004AEC88: call [00401084h] ; __vbaStrCat
  loc_004AEC8E: mov edx, eax
  loc_004AEC90: lea ecx, var_40
  loc_004AEC93: call [00401358h] ; __vbaStrMove
  loc_004AEC99: push eax
  loc_004AEC9A: push 00000001h
  loc_004AEC9C: push FFFFFFFFh
  loc_004AEC9E: push 00000001h
  loc_004AECA0: push 0041F890h ; "''"
  loc_004AECA5: push 0041A750h ; "'"
  loc_004AECAA: mov edx, arg_8
  loc_004AECAD: mov eax, [edx]
  loc_004AECAF: mov edx, [eax+0000000Ch]
  loc_004AECB2: add edx, var_170
  loc_004AECB8: lea ecx, var_F0
  loc_004AECBE: call [0040102Ch] ; __vbaVarVargNofree
  loc_004AECC4: push eax
  loc_004AECC5: lea ecx, var_3C
  loc_004AECC8: push ecx
  loc_004AECC9: call [00401268h] ; __vbaStrVarVal
  loc_004AECCF: push eax
  loc_004AECD0: call [00401230h] ; rtcReplace
  loc_004AECD6: mov edx, eax
  loc_004AECD8: lea ecx, var_44
  loc_004AECDB: call [00401358h] ; __vbaStrMove
  loc_004AECE1: push eax
  loc_004AECE2: call [00401084h] ; __vbaStrCat
  loc_004AECE8: mov edx, eax
  loc_004AECEA: lea ecx, var_48
  loc_004AECED: call [00401358h] ; __vbaStrMove
  loc_004AECF3: push eax
  loc_004AECF4: push 0041A750h ; "'"
  loc_004AECF9: call [00401084h] ; __vbaStrCat
  loc_004AECFF: mov edx, eax
  loc_004AED01: lea ecx, var_34
  loc_004AED04: call [00401358h] ; __vbaStrMove
  loc_004AED0A: lea edx, var_48
  loc_004AED0D: push edx
  loc_004AED0E: lea eax, var_44
  loc_004AED11: push eax
  loc_004AED12: lea ecx, var_40
  loc_004AED15: push ecx
  loc_004AED16: lea edx, var_3C
  loc_004AED19: push edx
  loc_004AED1A: push 00000004h
  loc_004AED1C: call [004012C8h] ; __vbaFreeStrList
  loc_004AED22: add esp, 00000014h
  loc_004AED25: jmp 004AED48h
  loc_004AED27: mov var_4, 00000014h
  loc_004AED2E: mov eax, var_34
  loc_004AED31: push eax
  loc_004AED32: push 0041F89Ch ; ",Null"
  loc_004AED37: call [00401084h] ; __vbaStrCat
  loc_004AED3D: mov edx, eax
  loc_004AED3F: lea ecx, var_34
  loc_004AED42: call [00401358h] ; __vbaStrMove
  loc_004AED48: jmp 004AF323h
  loc_004AED4D: mov var_4, 00000017h
  loc_004AED54: mov ecx, 00000007h
  loc_004AED59: call [004011A8h] ; __vbaI2I4
  loc_004AED5F: cmp var_140, ax
  loc_004AED66: jnz 004AF084h
  loc_004AED6C: mov var_4, 00000019h
  loc_004AED73: mov var_E8, 0041D358h ; "HH:MM:SS"
  loc_004AED7D: mov var_F0, 00000008h
  loc_004AED87: lea edx, var_F0
  loc_004AED8D: lea ecx, var_60
  loc_004AED90: call [0040130Ch] ; __vbaVarDup
  loc_004AED96: mov ecx, arg_8
  loc_004AED99: mov edx, [ecx]
  loc_004AED9B: push edx
  loc_004AED9C: lea eax, var_38
  loc_004AED9F: push eax
  loc_004AEDA0: call [004012FCh] ; __vbaAryLock
  loc_004AEDA6: cmp var_38, 00000000h
  loc_004AEDAA: jz 004AEDFCh
  loc_004AEDAC: mov ecx, var_38
  loc_004AEDAF: cmp [ecx], 0001h
  loc_004AEDB3: jnz 004AEDFCh
  loc_004AEDB5: movsx edx, var_30
  loc_004AEDB9: mov eax, var_38
  loc_004AEDBC: sub edx, [eax+00000014h]
  loc_004AEDBF: mov var_128, edx
  loc_004AEDC5: mov ecx, var_38
  loc_004AEDC8: mov edx, var_128
  loc_004AEDCE: cmp edx, [ecx+00000010h]
  loc_004AEDD1: jae 004AEDDFh
  loc_004AEDD3: mov var_174, 00000000h
  loc_004AEDDD: jmp 004AEDEBh
  loc_004AEDDF: call [00401188h] ; __vbaGenerateBoundsError
  loc_004AEDE5: mov var_174, eax
  loc_004AEDEB: mov eax, var_128
  loc_004AEDF1: shl eax, 04h
  loc_004AEDF4: mov var_178, eax
  loc_004AEDFA: jmp 004AEE08h
  loc_004AEDFC: call [00401188h] ; __vbaGenerateBoundsError
  loc_004AEE02: mov var_178, eax
  loc_004AEE08: push 00000001h
  loc_004AEE0A: push 00000001h
  loc_004AEE0C: lea ecx, var_60
  loc_004AEE0F: push ecx
  loc_004AEE10: mov edx, var_38
  loc_004AEE13: mov ecx, [edx+0000000Ch]
  loc_004AEE16: add ecx, var_178
  loc_004AEE1C: call [00401014h] ; __vbaVargParmRef
  loc_004AEE22: push eax
  loc_004AEE23: lea eax, var_70
  loc_004AEE26: push eax
  loc_004AEE27: call [00401094h] ; rtcVarFromFormatVar
  loc_004AEE2D: lea ecx, var_38
  loc_004AEE30: push ecx
  loc_004AEE31: call [00401398h] ; __vbaAryUnlock
  loc_004AEE37: lea edx, var_70
  loc_004AEE3A: push edx
  loc_004AEE3B: call [00401040h] ; __vbaStrVarMove
  loc_004AEE41: mov edx, eax
  loc_004AEE43: lea ecx, var_28
  loc_004AEE46: call [00401358h] ; __vbaStrMove
  loc_004AEE4C: lea eax, var_70
  loc_004AEE4F: push eax
  loc_004AEE50: lea ecx, var_60
  loc_004AEE53: push ecx
  loc_004AEE54: push 00000002h
  loc_004AEE56: call [0040104Ch] ; __vbaFreeVarList
  loc_004AEE5C: add esp, 0000000Ch
  loc_004AEE5F: mov var_4, 0000001Bh
  loc_004AEE66: mov edx, var_34
  loc_004AEE69: push edx
  loc_004AEE6A: push 0041F884h ; ",'"
  loc_004AEE6F: call [00401084h] ; __vbaStrCat
  loc_004AEE75: mov var_78, eax
  loc_004AEE78: mov var_80, 00000008h
  loc_004AEE7F: mov var_E8, 0041F8ACh ; "yyyy-mm-dd"
  loc_004AEE89: mov var_F0, 00000008h
  loc_004AEE93: lea edx, var_F0
  loc_004AEE99: lea ecx, var_60
  loc_004AEE9C: call [0040130Ch] ; __vbaVarDup
  loc_004AEEA2: mov eax, arg_8
  loc_004AEEA5: mov ecx, [eax]
  loc_004AEEA7: push ecx
  loc_004AEEA8: lea edx, var_38
  loc_004AEEAB: push edx
  loc_004AEEAC: call [004012FCh] ; __vbaAryLock
  loc_004AEEB2: cmp var_38, 00000000h
  loc_004AEEB6: jz 004AEF08h
  loc_004AEEB8: mov eax, var_38
  loc_004AEEBB: cmp [eax], 0001h
  loc_004AEEBF: jnz 004AEF08h
  loc_004AEEC1: movsx ecx, var_30
  loc_004AEEC5: mov edx, var_38
  loc_004AEEC8: sub ecx, [edx+00000014h]
  loc_004AEECB: mov var_128, ecx
  loc_004AEED1: mov eax, var_38
  loc_004AEED4: mov ecx, var_128
  loc_004AEEDA: cmp ecx, [eax+00000010h]
  loc_004AEEDD: jae 004AEEEBh
  loc_004AEEDF: mov var_17C, 00000000h
  loc_004AEEE9: jmp 004AEEF7h
  loc_004AEEEB: call [00401188h] ; __vbaGenerateBoundsError
  loc_004AEEF1: mov var_17C, eax
  loc_004AEEF7: mov edx, var_128
  loc_004AEEFD: shl edx, 04h
  loc_004AEF00: mov var_180, edx
  loc_004AEF06: jmp 004AEF14h
  loc_004AEF08: call [00401188h] ; __vbaGenerateBoundsError
  loc_004AEF0E: mov var_180, eax
  loc_004AEF14: push 00000001h
  loc_004AEF16: push 00000001h
  loc_004AEF18: lea eax, var_60
  loc_004AEF1B: push eax
  loc_004AEF1C: mov ecx, var_38
  loc_004AEF1F: mov ecx, [ecx+0000000Ch]
  loc_004AEF22: add ecx, var_180
  loc_004AEF28: call [00401014h] ; __vbaVargParmRef
  loc_004AEF2E: push eax
  loc_004AEF2F: lea edx, var_70
  loc_004AEF32: push edx
  loc_004AEF33: call [00401094h] ; rtcVarFromFormatVar
  loc_004AEF39: lea eax, var_38
  loc_004AEF3C: push eax
  loc_004AEF3D: call [00401398h] ; __vbaAryUnlock
  loc_004AEF43: mov var_108, 00418F58h
  loc_004AEF4D: mov var_110, 00000008h
  loc_004AEF57: lea edx, var_110
  loc_004AEF5D: lea ecx, var_B0
  loc_004AEF63: call [0040130Ch] ; __vbaVarDup
  loc_004AEF69: push 0041961Ch
  loc_004AEF6E: mov ecx, var_28
  loc_004AEF71: push ecx
  loc_004AEF72: call [00401084h] ; __vbaStrCat
  loc_004AEF78: mov var_98, eax
  loc_004AEF7E: mov var_A0, 00000008h
  loc_004AEF88: mov edx, var_28
  loc_004AEF8B: push edx
  loc_004AEF8C: push 0041D190h ; "00:00:00"
  loc_004AEF91: call [00401130h] ; __vbaStrTextCmp
  loc_004AEF97: neg eax
  loc_004AEF99: sbb eax, eax
  loc_004AEF9B: neg eax
  loc_004AEF9D: neg eax
  loc_004AEF9F: mov var_F8, ax
  loc_004AEFA6: mov var_100, 0000000Bh
  loc_004AEFB0: lea eax, var_B0
  loc_004AEFB6: push eax
  loc_004AEFB7: lea ecx, var_A0
  loc_004AEFBD: push ecx
  loc_004AEFBE: lea edx, var_100
  loc_004AEFC4: push edx
  loc_004AEFC5: lea eax, var_C0
  loc_004AEFCB: push eax
  loc_004AEFCC: call [004012C0h] ; rtcImmediateIf
  loc_004AEFD2: mov var_118, 0041A750h ; "'"
  loc_004AEFDC: mov var_120, 00000008h
  loc_004AEFE6: lea ecx, var_80
  loc_004AEFE9: push ecx
  loc_004AEFEA: lea edx, var_70
  loc_004AEFED: push edx
  loc_004AEFEE: lea eax, var_90
  loc_004AEFF4: push eax
  loc_004AEFF5: call [0040126Ch] ; __vbaVarCat
  loc_004AEFFB: push eax
  loc_004AEFFC: lea ecx, var_C0
  loc_004AF002: push ecx
  loc_004AF003: lea edx, var_D0
  loc_004AF009: push edx
  loc_004AF00A: call [0040126Ch] ; __vbaVarCat
  loc_004AF010: push eax
  loc_004AF011: lea eax, var_120
  loc_004AF017: push eax
  loc_004AF018: lea ecx, var_E0
  loc_004AF01E: push ecx
  loc_004AF01F: call [0040126Ch] ; __vbaVarCat
  loc_004AF025: push eax
  loc_004AF026: call [00401040h] ; __vbaStrVarMove
  loc_004AF02C: mov edx, eax
  loc_004AF02E: lea ecx, var_34
  loc_004AF031: call [00401358h] ; __vbaStrMove
  loc_004AF037: lea edx, var_E0
  loc_004AF03D: push edx
  loc_004AF03E: lea eax, var_D0
  loc_004AF044: push eax
  loc_004AF045: lea ecx, var_C0
  loc_004AF04B: push ecx
  loc_004AF04C: lea edx, var_90
  loc_004AF052: push edx
  loc_004AF053: lea eax, var_B0
  loc_004AF059: push eax
  loc_004AF05A: lea ecx, var_A0
  loc_004AF060: push ecx
  loc_004AF061: lea edx, var_100
  loc_004AF067: push edx
  loc_004AF068: lea eax, var_70
  loc_004AF06B: push eax
  loc_004AF06C: lea ecx, var_80
  loc_004AF06F: push ecx
  loc_004AF070: lea edx, var_60
  loc_004AF073: push edx
  loc_004AF074: push 0000000Ah
  loc_004AF076: call [0040104Ch] ; __vbaFreeVarList
  loc_004AF07C: add esp, 0000002Ch
  loc_004AF07F: jmp 004AF323h
  loc_004AF084: mov var_4, 0000001Ch
  loc_004AF08B: mov ecx, 00000006h
  loc_004AF090: call [004011A8h] ; __vbaI2I4
  loc_004AF096: cmp var_140, ax
  loc_004AF09D: jz 004AF0DFh
  loc_004AF09F: mov ecx, 00000004h
  loc_004AF0A4: call [004011A8h] ; __vbaI2I4
  loc_004AF0AA: cmp var_140, ax
  loc_004AF0B1: jz 004AF0DFh
  loc_004AF0B3: mov ecx, 00000005h
  loc_004AF0B8: call [004011A8h] ; __vbaI2I4
  loc_004AF0BE: cmp var_140, ax
  loc_004AF0C5: jz 004AF0DFh
  loc_004AF0C7: mov ecx, 0000000Eh
  loc_004AF0CC: call [004011A8h] ; __vbaI2I4
  loc_004AF0D2: cmp var_140, ax
  loc_004AF0D9: jnz 004AF20Ah
  loc_004AF0DF: mov var_4, 0000001Eh
  loc_004AF0E6: mov eax, arg_8
  loc_004AF0E9: cmp [eax], 00000000h
  loc_004AF0EC: jz 004AF144h
  loc_004AF0EE: mov ecx, arg_8
  loc_004AF0F1: mov edx, [ecx]
  loc_004AF0F3: cmp [edx], 0001h
  loc_004AF0F7: jnz 004AF144h
  loc_004AF0F9: movsx eax, var_30
  loc_004AF0FD: mov ecx, arg_8
  loc_004AF100: mov edx, [ecx]
  loc_004AF102: sub eax, [edx+00000014h]
  loc_004AF105: mov var_128, eax
  loc_004AF10B: mov eax, arg_8
  loc_004AF10E: mov ecx, [eax]
  loc_004AF110: mov edx, var_128
  loc_004AF116: cmp edx, [ecx+00000010h]
  loc_004AF119: jae 004AF127h
  loc_004AF11B: mov var_184, 00000000h
  loc_004AF125: jmp 004AF133h
  loc_004AF127: call [00401188h] ; __vbaGenerateBoundsError
  loc_004AF12D: mov var_184, eax
  loc_004AF133: mov eax, var_128
  loc_004AF139: shl eax, 04h
  loc_004AF13C: mov var_188, eax
  loc_004AF142: jmp 004AF150h
  loc_004AF144: call [00401188h] ; __vbaGenerateBoundsError
  loc_004AF14A: mov var_188, eax
  loc_004AF150: mov ecx, var_34
  loc_004AF153: push ecx
  loc_004AF154: push 004193C8h
  loc_004AF159: call [00401084h] ; __vbaStrCat
  loc_004AF15F: mov edx, eax
  loc_004AF161: lea ecx, var_44
  loc_004AF164: call [00401358h] ; __vbaStrMove
  loc_004AF16A: push eax
  loc_004AF16B: push 00000001h
  loc_004AF16D: push FFFFFFFFh
  loc_004AF16F: push 00000001h
  loc_004AF171: push 004193D0h ; "."
  loc_004AF176: push 004193C8h
  loc_004AF17B: push 00418F58h
  loc_004AF180: mov edx, arg_8
  loc_004AF183: mov eax, [edx]
  loc_004AF185: mov edx, [eax+0000000Ch]
  loc_004AF188: add edx, var_188
  loc_004AF18E: lea ecx, var_F0
  loc_004AF194: call [0040102Ch] ; __vbaVarVargNofree
  loc_004AF19A: push eax
  loc_004AF19B: call [004010C8h] ; __vbaCyErrVar
  loc_004AF1A1: push edx
  loc_004AF1A2: push eax
  loc_004AF1A3: call [004013A4h] ; __vbaStrCy
  loc_004AF1A9: mov edx, eax
  loc_004AF1AB: lea ecx, var_3C
  loc_004AF1AE: call [00401358h] ; __vbaStrMove
  loc_004AF1B4: push eax
  loc_004AF1B5: call [00401084h] ; __vbaStrCat
  loc_004AF1BB: mov edx, eax
  loc_004AF1BD: lea ecx, var_40
  loc_004AF1C0: call [00401358h] ; __vbaStrMove
  loc_004AF1C6: push eax
  loc_004AF1C7: call [00401230h] ; rtcReplace
  loc_004AF1CD: mov edx, eax
  loc_004AF1CF: lea ecx, var_48
  loc_004AF1D2: call [00401358h] ; __vbaStrMove
  loc_004AF1D8: push eax
  loc_004AF1D9: call [00401084h] ; __vbaStrCat
  loc_004AF1DF: mov edx, eax
  loc_004AF1E1: lea ecx, var_34
  loc_004AF1E4: call [00401358h] ; __vbaStrMove
  loc_004AF1EA: lea ecx, var_48
  loc_004AF1ED: push ecx
  loc_004AF1EE: lea edx, var_44
  loc_004AF1F1: push edx
  loc_004AF1F2: lea eax, var_40
  loc_004AF1F5: push eax
  loc_004AF1F6: lea ecx, var_3C
  loc_004AF1F9: push ecx
  loc_004AF1FA: push 00000004h
  loc_004AF1FC: call [004012C8h] ; __vbaFreeStrList
  loc_004AF202: add esp, 00000014h
  loc_004AF205: jmp 004AF323h
  loc_004AF20A: mov var_4, 0000001Fh
  loc_004AF211: mov ecx, 00000001h
  loc_004AF216: call [004011A8h] ; __vbaI2I4
  loc_004AF21C: cmp var_140, ax
  loc_004AF223: jnz 004AF24Bh
  loc_004AF225: mov var_4, 00000021h
  loc_004AF22C: mov edx, var_34
  loc_004AF22F: push edx
  loc_004AF230: push 0041F89Ch ; ",Null"
  loc_004AF235: call [00401084h] ; __vbaStrCat
  loc_004AF23B: mov edx, eax
  loc_004AF23D: lea ecx, var_34
  loc_004AF240: call [00401358h] ; __vbaStrMove
  loc_004AF246: jmp 004AF323h
  loc_004AF24B: mov var_4, 00000024h
  loc_004AF252: mov eax, var_34
  loc_004AF255: push eax
  loc_004AF256: push 004193C8h
  loc_004AF25B: call [00401084h] ; __vbaStrCat
  loc_004AF261: mov var_58, eax
  loc_004AF264: mov var_60, 00000008h
  loc_004AF26B: mov ecx, arg_8
  loc_004AF26E: cmp [ecx], 00000000h
  loc_004AF271: jz 004AF2C9h
  loc_004AF273: mov edx, arg_8
  loc_004AF276: mov eax, [edx]
  loc_004AF278: cmp [eax], 0001h
  loc_004AF27C: jnz 004AF2C9h
  loc_004AF27E: movsx ecx, var_30
  loc_004AF282: mov edx, arg_8
  loc_004AF285: mov eax, [edx]
  loc_004AF287: sub ecx, [eax+00000014h]
  loc_004AF28A: mov var_128, ecx
  loc_004AF290: mov ecx, arg_8
  loc_004AF293: mov edx, [ecx]
  loc_004AF295: mov eax, var_128
  loc_004AF29B: cmp eax, [edx+00000010h]
  loc_004AF29E: jae 004AF2ACh
  loc_004AF2A0: mov var_18C, 00000000h
  loc_004AF2AA: jmp 004AF2B8h
  loc_004AF2AC: call [00401188h] ; __vbaGenerateBoundsError
  loc_004AF2B2: mov var_18C, eax
  loc_004AF2B8: mov ecx, var_128
  loc_004AF2BE: shl ecx, 04h
  loc_004AF2C1: mov var_190, ecx
  loc_004AF2C7: jmp 004AF2D5h
  loc_004AF2C9: call [00401188h] ; __vbaGenerateBoundsError
  loc_004AF2CF: mov var_190, eax
  loc_004AF2D5: lea edx, var_60
  loc_004AF2D8: push edx
  loc_004AF2D9: mov eax, arg_8
  loc_004AF2DC: mov ecx, [eax]
  loc_004AF2DE: mov edx, [ecx+0000000Ch]
  loc_004AF2E1: add edx, var_190
  loc_004AF2E7: lea ecx, var_F0
  loc_004AF2ED: call [0040102Ch] ; __vbaVarVargNofree
  loc_004AF2F3: push eax
  loc_004AF2F4: lea edx, var_70
  loc_004AF2F7: push edx
  loc_004AF2F8: call [0040126Ch] ; __vbaVarCat
  loc_004AF2FE: push eax
  loc_004AF2FF: call [00401040h] ; __vbaStrVarMove
  loc_004AF305: mov edx, eax
  loc_004AF307: lea ecx, var_34
  loc_004AF30A: call [00401358h] ; __vbaStrMove
  loc_004AF310: lea eax, var_70
  loc_004AF313: push eax
  loc_004AF314: lea ecx, var_60
  loc_004AF317: push ecx
  loc_004AF318: push 00000002h
  loc_004AF31A: call [0040104Ch] ; __vbaFreeVarList
  loc_004AF320: add esp, 0000000Ch
  loc_004AF323: mov var_4, 00000027h
  loc_004AF32A: jmp 004AEA42h
  loc_004AF32F: mov var_4, 00000029h
  loc_004AF336: mov var_58, 80020004h
  loc_004AF33D: mov var_60, 0000000Ah
  loc_004AF344: lea edx, var_34
  loc_004AF347: mov var_E8, edx
  loc_004AF34D: mov var_F0, 00004008h
  loc_004AF357: lea eax, var_60
  loc_004AF35A: push eax
  loc_004AF35B: push 00000002h
  loc_004AF35D: lea ecx, var_F0
  loc_004AF363: push ecx
  loc_004AF364: lea edx, var_70
  loc_004AF367: push edx
  loc_004AF368: call [00401164h] ; rtcMidCharVar
  loc_004AF36E: lea eax, var_70
  loc_004AF371: push eax
  loc_004AF372: call [00401040h] ; __vbaStrVarMove
  loc_004AF378: mov edx, eax
  loc_004AF37A: lea ecx, var_34
  loc_004AF37D: call [00401358h] ; __vbaStrMove
  loc_004AF383: lea ecx, var_70
  loc_004AF386: push ecx
  loc_004AF387: lea edx, var_60
  loc_004AF38A: push edx
  loc_004AF38B: push 00000002h
  loc_004AF38D: call [0040104Ch] ; __vbaFreeVarList
  loc_004AF393: add esp, 0000000Ch
  loc_004AF396: mov var_4, 0000002Bh
  loc_004AF39D: mov edx, var_34
  loc_004AF3A0: lea ecx, var_24
  loc_004AF3A3: call [004012B8h] ; __vbaStrCopy
  loc_004AF3A9: jmp 004AF5B7h
  loc_004AF3AE: mov var_4, 0000002Eh
  loc_004AF3B5: mov edx, 0041F874h ; "fSQL"
  loc_004AF3BA: lea ecx, var_40
  loc_004AF3BD: call [004012B8h] ; __vbaStrCopy
  loc_004AF3C3: mov edx, 00418568h ; "Rotinas"
  loc_004AF3C8: lea ecx, var_3C
  loc_004AF3CB: call [004012B8h] ; __vbaStrCopy
  loc_004AF3D1: lea eax, var_40
  loc_004AF3D4: push eax
  loc_004AF3D5: lea ecx, var_3C
  loc_004AF3D8: push ecx
  loc_004AF3D9: call 004D89D0h
  loc_004AF3DE: mov var_144, eax
  loc_004AF3E4: lea edx, var_40
  loc_004AF3E7: push edx
  loc_004AF3E8: lea eax, var_3C
  loc_004AF3EB: push eax
  loc_004AF3EC: push 00000002h
  loc_004AF3EE: call [004012C8h] ; __vbaFreeStrList
  loc_004AF3F4: add esp, 0000000Ch
  loc_004AF3F7: mov ecx, var_144
  loc_004AF3FD: mov var_194, ecx
  loc_004AF403: cmp var_194, 00000003h
  loc_004AF40A: jz 004AF430h
  loc_004AF40C: cmp var_194, 00000004h
  loc_004AF413: jz 004AF597h
  loc_004AF419: cmp var_194, 00000005h
  loc_004AF420: jz 004AF5A8h
  loc_004AF426: jmp 004AF5B7h
  loc_004AF42B: jmp 004AF5B7h
  loc_004AF430: mov var_4, 00000030h
  loc_004AF437: call [004012DCh] ; rtcErrObj
  loc_004AF43D: push eax
  loc_004AF43E: lea edx, var_50
  loc_004AF441: push edx
  loc_004AF442: call [004010FCh] ; __vbaObjSet
  loc_004AF448: mov var_130, eax
  loc_004AF44E: mov var_88, 80020004h
  loc_004AF458: mov var_90, 0000000Ah
  loc_004AF462: mov var_78, 80020004h
  loc_004AF469: mov var_80, 0000000Ah
  loc_004AF470: mov var_68, 80020004h
  loc_004AF477: mov var_70, 0000000Ah
  loc_004AF47E: mov var_58, 80020004h
  loc_004AF485: mov var_60, 0000000Ah
  loc_004AF48C: call [004012DCh] ; rtcErrObj
  loc_004AF492: push eax
  loc_004AF493: lea eax, var_4C
  loc_004AF496: push eax
  loc_004AF497: call [004010FCh] ; __vbaObjSet
  loc_004AF49D: mov var_128, eax
  loc_004AF4A3: lea ecx, var_124
  loc_004AF4A9: push ecx
  loc_004AF4AA: mov edx, var_128
  loc_004AF4B0: mov eax, [edx]
  loc_004AF4B2: mov ecx, var_128
  loc_004AF4B8: push ecx
  loc_004AF4B9: call [eax+0000001Ch]
  loc_004AF4BC: fnclex
  loc_004AF4BE: mov var_12C, eax
  loc_004AF4C4: cmp var_12C, 00000000h
  loc_004AF4CB: jge 004AF4F0h
  loc_004AF4CD: push 0000001Ch
  loc_004AF4CF: push 004188D4h
  loc_004AF4D4: mov edx, var_128
  loc_004AF4DA: push edx
  loc_004AF4DB: mov eax, var_12C
  loc_004AF4E1: push eax
  loc_004AF4E2: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AF4E8: mov var_198, eax
  loc_004AF4EE: jmp 004AF4FAh
  loc_004AF4F0: mov var_198, 00000000h
  loc_004AF4FA: lea ecx, var_90
  loc_004AF500: push ecx
  loc_004AF501: lea edx, var_80
  loc_004AF504: push edx
  loc_004AF505: lea eax, var_70
  loc_004AF508: push eax
  loc_004AF509: lea ecx, var_60
  loc_004AF50C: push ecx
  loc_004AF50D: mov edx, var_124
  loc_004AF513: push edx
  loc_004AF514: mov eax, var_130
  loc_004AF51A: mov ecx, [eax]
  loc_004AF51C: mov edx, var_130
  loc_004AF522: push edx
  loc_004AF523: call [ecx+00000044h]
  loc_004AF526: fnclex
  loc_004AF528: mov var_134, eax
  loc_004AF52E: cmp var_134, 00000000h
  loc_004AF535: jge 004AF55Ah
  loc_004AF537: push 00000044h
  loc_004AF539: push 004188D4h
  loc_004AF53E: mov eax, var_130
  loc_004AF544: push eax
  loc_004AF545: mov ecx, var_134
  loc_004AF54B: push ecx
  loc_004AF54C: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AF552: mov var_19C, eax
  loc_004AF558: jmp 004AF564h
  loc_004AF55A: mov var_19C, 00000000h
  loc_004AF564: lea edx, var_50
  loc_004AF567: push edx
  loc_004AF568: lea eax, var_4C
  loc_004AF56B: push eax
  loc_004AF56C: push 00000002h
  loc_004AF56E: call [00401058h] ; __vbaFreeObjList
  loc_004AF574: add esp, 0000000Ch
  loc_004AF577: lea ecx, var_90
  loc_004AF57D: push ecx
  loc_004AF57E: lea edx, var_80
  loc_004AF581: push edx
  loc_004AF582: lea eax, var_70
  loc_004AF585: push eax
  loc_004AF586: lea ecx, var_60
  loc_004AF589: push ecx
  loc_004AF58A: push 00000004h
  loc_004AF58C: call [0040104Ch] ; __vbaFreeVarList
  loc_004AF592: add esp, 00000014h
  loc_004AF595: jmp 004AF5B7h
  loc_004AF597: mov var_4, 00000032h
  loc_004AF59E: push FFFFFFFEh
  loc_004AF5A0: call [0040107Ch] ; __vbaResume
  loc_004AF5A6: jmp 004AF5B7h
  loc_004AF5A8: mov var_4, 00000034h
  loc_004AF5AF: push FFFFFFFFh
  loc_004AF5B1: call [0040107Ch] ; __vbaResume
  loc_004AF5B7: call [004010E0h] ; __vbaExitProc
  loc_004AF5BD: push 004AF667h
  loc_004AF5C2: jmp 004AF654h
  loc_004AF5C7: mov edx, var_10
  loc_004AF5CA: and edx, 00000004h
  loc_004AF5CD: test edx, edx
  loc_004AF5CF: jz 004AF5DAh
  loc_004AF5D1: lea ecx, var_24
  loc_004AF5D4: call [004013A8h] ; __vbaFreeStr
  loc_004AF5DA: lea eax, var_38
  loc_004AF5DD: push eax
  loc_004AF5DE: call [00401398h] ; __vbaAryUnlock
  loc_004AF5E4: lea ecx, var_48
  loc_004AF5E7: push ecx
  loc_004AF5E8: lea edx, var_44
  loc_004AF5EB: push edx
  loc_004AF5EC: lea eax, var_40
  loc_004AF5EF: push eax
  loc_004AF5F0: lea ecx, var_3C
  loc_004AF5F3: push ecx
  loc_004AF5F4: push 00000004h
  loc_004AF5F6: call [004012C8h] ; __vbaFreeStrList
  loc_004AF5FC: add esp, 00000014h
  loc_004AF5FF: lea edx, var_50
  loc_004AF602: push edx
  loc_004AF603: lea eax, var_4C
  loc_004AF606: push eax
  loc_004AF607: push 00000002h
  loc_004AF609: call [00401058h] ; __vbaFreeObjList
  loc_004AF60F: add esp, 0000000Ch
  loc_004AF612: lea ecx, var_E0
  loc_004AF618: push ecx
  loc_004AF619: lea edx, var_D0
  loc_004AF61F: push edx
  loc_004AF620: lea eax, var_C0
  loc_004AF626: push eax
  loc_004AF627: lea ecx, var_B0
  loc_004AF62D: push ecx
  loc_004AF62E: lea edx, var_A0
  loc_004AF634: push edx
  loc_004AF635: lea eax, var_90
  loc_004AF63B: push eax
  loc_004AF63C: lea ecx, var_80
  loc_004AF63F: push ecx
  loc_004AF640: lea edx, var_70
  loc_004AF643: push edx
  loc_004AF644: lea eax, var_60
  loc_004AF647: push eax
  loc_004AF648: push 00000009h
  loc_004AF64A: call [0040104Ch] ; __vbaFreeVarList
  loc_004AF650: add esp, 00000028h
  loc_004AF653: ret
  loc_004AF654: lea ecx, var_28
  loc_004AF657: call [004013A8h] ; __vbaFreeStr
  loc_004AF65D: lea ecx, var_34
  loc_004AF660: call [004013A8h] ; __vbaFreeStr
  loc_004AF666: ret
  loc_004AF667: mov eax, var_24
  loc_004AF66A: mov ecx, var_20
  loc_004AF66D: mov fs:[00000000h], ecx
  loc_004AF674: pop edi
  loc_004AF675: pop esi
  loc_004AF676: pop ebx
  loc_004AF677: mov esp, ebp
  loc_004AF679: pop ebp
  loc_004AF67A: retn 0004h
End Sub

Private Sub Proc_11_20_4AF690() '4AF690
  loc_004AF690: push ebp
  loc_004AF691: mov ebp, esp
  loc_004AF693: sub esp, 00000018h
  loc_004AF696: push 0040C696h ; __vbaExceptHandler
  loc_004AF69B: mov eax, fs:[00000000h]
  loc_004AF6A1: push eax
  loc_004AF6A2: mov fs:[00000000h], esp
  loc_004AF6A9: mov eax, 000000FCh
  loc_004AF6AE: call 0040C690h ; __vbaChkstk
  loc_004AF6B3: push ebx
  loc_004AF6B4: push esi
  loc_004AF6B5: push edi
  loc_004AF6B6: mov var_18, esp
  loc_004AF6B9: mov var_14, 00407390h ; "|"
  loc_004AF6C0: mov var_10, 00000000h
  loc_004AF6C7: mov var_C, 00000000h
  loc_004AF6CE: mov var_4, 00000001h
  loc_004AF6D5: mov var_4, 00000002h
  loc_004AF6DC: push 00000001h
  loc_004AF6DE: call [004010F8h] ; __vbaOnError
  loc_004AF6E4: mov var_4, 00000004h
  loc_004AF6EB: mov eax, arg_10
  loc_004AF6EE: push eax
  loc_004AF6EF: call [004010D4h] ; rtcIsMissing
  loc_004AF6F5: movsx ecx, ax
  loc_004AF6F8: test ecx, ecx
  loc_004AF6FA: jz 004AF726h
  loc_004AF6FC: mov var_4, 00000005h
  loc_004AF703: mov var_AC, 00000000h
  loc_004AF70D: mov var_B4, 0000000Bh
  loc_004AF717: lea edx, var_B4
  loc_004AF71D: mov ecx, arg_10
  loc_004AF720: call [0040115Ch] ; __vbaVargVarMove
  loc_004AF726: mov var_4, 00000008h
  loc_004AF72D: mov edx, arg_10
  loc_004AF730: lea ecx, var_B4
  loc_004AF736: call [0040102Ch] ; __vbaVarVargNofree
  loc_004AF73C: push eax
  loc_004AF73D: call [0040113Ch] ; __vbaBoolVarNull
  loc_004AF743: movsx edx, ax
  loc_004AF746: test edx, edx
  loc_004AF748: jz 004AF86Dh
  loc_004AF74E: mov var_4, 0000000Ah
  loc_004AF755: mov eax, arg_8
  loc_004AF758: mov var_BC, eax
  loc_004AF75E: mov var_C4, 00004008h
  loc_004AF768: lea ecx, var_C4
  loc_004AF76E: push ecx
  loc_004AF76F: lea edx, var_54
  loc_004AF772: push edx
  loc_004AF773: call [0040111Ch] ; rtcTrimVar
  loc_004AF779: mov eax, arg_8
  loc_004AF77C: mov var_AC, eax
  loc_004AF782: mov var_B4, 00004008h
  loc_004AF78C: lea ecx, var_B4
  loc_004AF792: push ecx
  loc_004AF793: lea edx, var_44
  loc_004AF796: push edx
  loc_004AF797: call [0040111Ch] ; rtcTrimVar
  loc_004AF79D: mov var_DC, 0041CCE8h
  loc_004AF7A7: mov var_E4, 00000008h
  loc_004AF7B1: lea edx, var_E4
  loc_004AF7B7: lea ecx, var_84
  loc_004AF7BD: call [0040130Ch] ; __vbaVarDup
  loc_004AF7C3: mov eax, arg_C
  loc_004AF7C6: mov cx, [eax]
  loc_004AF7C9: mov var_CC, cx
  loc_004AF7D0: mov var_D4, 00000002h
  loc_004AF7DA: lea edx, var_84
  loc_004AF7E0: push edx
  loc_004AF7E1: lea eax, var_D4
  loc_004AF7E7: push eax
  loc_004AF7E8: lea ecx, var_54
  loc_004AF7EB: push ecx
  loc_004AF7EC: lea edx, var_64
  loc_004AF7EF: push edx
  loc_004AF7F0: call [004010B4h] ; __vbaLenVar
  loc_004AF7F6: push eax
  loc_004AF7F7: lea eax, var_74
  loc_004AF7FA: push eax
  loc_004AF7FB: call [00401008h] ; __vbaVarSub
  loc_004AF801: push eax
  loc_004AF802: call [004012E8h] ; __vbaI4Var
  loc_004AF808: push eax
  loc_004AF809: lea ecx, var_94
  loc_004AF80F: push ecx
  loc_004AF810: call [00401248h] ; rtcStringVar
  loc_004AF816: lea edx, var_44
  loc_004AF819: push edx
  loc_004AF81A: lea eax, var_94
  loc_004AF820: push eax
  loc_004AF821: lea ecx, var_A4
  loc_004AF827: push ecx
  loc_004AF828: call [0040126Ch] ; __vbaVarCat
  loc_004AF82E: push eax
  loc_004AF82F: call [00401040h] ; __vbaStrVarMove
  loc_004AF835: mov edx, eax
  loc_004AF837: lea ecx, var_24
  loc_004AF83A: call [00401358h] ; __vbaStrMove
  loc_004AF840: lea edx, var_A4
  loc_004AF846: push edx
  loc_004AF847: lea eax, var_94
  loc_004AF84D: push eax
  loc_004AF84E: lea ecx, var_44
  loc_004AF851: push ecx
  loc_004AF852: lea edx, var_84
  loc_004AF858: push edx
  loc_004AF859: lea eax, var_54
  loc_004AF85C: push eax
  loc_004AF85D: push 00000005h
  loc_004AF85F: call [0040104Ch] ; __vbaFreeVarList
  loc_004AF865: add esp, 00000018h
  loc_004AF868: jmp 004AF987h
  loc_004AF86D: mov var_4, 0000000Eh
  loc_004AF874: mov ecx, arg_8
  loc_004AF877: mov var_AC, ecx
  loc_004AF87D: mov var_B4, 00004008h
  loc_004AF887: lea edx, var_B4
  loc_004AF88D: push edx
  loc_004AF88E: lea eax, var_44
  loc_004AF891: push eax
  loc_004AF892: call [0040111Ch] ; rtcTrimVar
  loc_004AF898: mov var_CC, 0041CCE8h
  loc_004AF8A2: mov var_D4, 00000008h
  loc_004AF8AC: lea edx, var_D4
  loc_004AF8B2: lea ecx, var_74
  loc_004AF8B5: call [0040130Ch] ; __vbaVarDup
  loc_004AF8BB: mov ecx, arg_C
  loc_004AF8BE: mov dx, [ecx]
  loc_004AF8C1: mov var_BC, dx
  loc_004AF8C8: mov var_C4, 00000002h
  loc_004AF8D2: lea eax, var_74
  loc_004AF8D5: push eax
  loc_004AF8D6: lea ecx, var_C4
  loc_004AF8DC: push ecx
  loc_004AF8DD: lea edx, var_44
  loc_004AF8E0: push edx
  loc_004AF8E1: lea eax, var_54
  loc_004AF8E4: push eax
  loc_004AF8E5: call [004010B4h] ; __vbaLenVar
  loc_004AF8EB: push eax
  loc_004AF8EC: lea ecx, var_64
  loc_004AF8EF: push ecx
  loc_004AF8F0: call [00401008h] ; __vbaVarSub
  loc_004AF8F6: push eax
  loc_004AF8F7: call [004012E8h] ; __vbaI4Var
  loc_004AF8FD: push eax
  loc_004AF8FE: lea edx, var_84
  loc_004AF904: push edx
  loc_004AF905: call [00401248h] ; rtcStringVar
  loc_004AF90B: mov eax, arg_8
  loc_004AF90E: mov var_DC, eax
  loc_004AF914: mov var_E4, 00004008h
  loc_004AF91E: lea ecx, var_E4
  loc_004AF924: push ecx
  loc_004AF925: lea edx, var_94
  loc_004AF92B: push edx
  loc_004AF92C: call [0040111Ch] ; rtcTrimVar
  loc_004AF932: lea eax, var_84
  loc_004AF938: push eax
  loc_004AF939: lea ecx, var_94
  loc_004AF93F: push ecx
  loc_004AF940: lea edx, var_A4
  loc_004AF946: push edx
  loc_004AF947: call [0040126Ch] ; __vbaVarCat
  loc_004AF94D: push eax
  loc_004AF94E: call [00401040h] ; __vbaStrVarMove
  loc_004AF954: mov edx, eax
  loc_004AF956: lea ecx, var_24
  loc_004AF959: call [00401358h] ; __vbaStrMove
  loc_004AF95F: lea eax, var_A4
  loc_004AF965: push eax
  loc_004AF966: lea ecx, var_94
  loc_004AF96C: push ecx
  loc_004AF96D: lea edx, var_84
  loc_004AF973: push edx
  loc_004AF974: lea eax, var_74
  loc_004AF977: push eax
  loc_004AF978: lea ecx, var_44
  loc_004AF97B: push ecx
  loc_004AF97C: push 00000005h
  loc_004AF97E: call [0040104Ch] ; __vbaFreeVarList
  loc_004AF984: add esp, 00000018h
  loc_004AF987: jmp 004AFB89h
  loc_004AF98C: mov var_4, 00000013h
  loc_004AF993: mov edx, 0041F8CCh ; "padZero"
  loc_004AF998: lea ecx, var_2C
  loc_004AF99B: call [004012B8h] ; __vbaStrCopy
  loc_004AF9A1: mov edx, 00418568h ; "Rotinas"
  loc_004AF9A6: lea ecx, var_28
  loc_004AF9A9: call [004012B8h] ; __vbaStrCopy
  loc_004AF9AF: lea edx, var_2C
  loc_004AF9B2: push edx
  loc_004AF9B3: lea eax, var_28
  loc_004AF9B6: push eax
  loc_004AF9B7: call 004D89D0h
  loc_004AF9BC: mov var_FC, eax
  loc_004AF9C2: lea ecx, var_2C
  loc_004AF9C5: push ecx
  loc_004AF9C6: lea edx, var_28
  loc_004AF9C9: push edx
  loc_004AF9CA: push 00000002h
  loc_004AF9CC: call [004012C8h] ; __vbaFreeStrList
  loc_004AF9D2: add esp, 0000000Ch
  loc_004AF9D5: mov eax, var_FC
  loc_004AF9DB: mov var_114, eax
  loc_004AF9E1: cmp var_114, 00000003h
  loc_004AF9E8: jz 004AFA0Eh
  loc_004AF9EA: cmp var_114, 00000004h
  loc_004AF9F1: jz 004AFB69h
  loc_004AF9F7: cmp var_114, 00000005h
  loc_004AF9FE: jz 004AFB7Ah
  loc_004AFA04: jmp 004AFB89h
  loc_004AFA09: jmp 004AFB89h
  loc_004AFA0E: mov var_4, 00000015h
  loc_004AFA15: call [004012DCh] ; rtcErrObj
  loc_004AFA1B: push eax
  loc_004AFA1C: lea ecx, var_34
  loc_004AFA1F: push ecx
  loc_004AFA20: call [004010FCh] ; __vbaObjSet
  loc_004AFA26: mov var_F4, eax
  loc_004AFA2C: mov var_6C, 80020004h
  loc_004AFA33: mov var_74, 0000000Ah
  loc_004AFA3A: mov var_5C, 80020004h
  loc_004AFA41: mov var_64, 0000000Ah
  loc_004AFA48: mov var_4C, 80020004h
  loc_004AFA4F: mov var_54, 0000000Ah
  loc_004AFA56: mov var_3C, 80020004h
  loc_004AFA5D: mov var_44, 0000000Ah
  loc_004AFA64: call [004012DCh] ; rtcErrObj
  loc_004AFA6A: push eax
  loc_004AFA6B: lea edx, var_30
  loc_004AFA6E: push edx
  loc_004AFA6F: call [004010FCh] ; __vbaObjSet
  loc_004AFA75: mov var_EC, eax
  loc_004AFA7B: lea eax, var_E8
  loc_004AFA81: push eax
  loc_004AFA82: mov ecx, var_EC
  loc_004AFA88: mov edx, [ecx]
  loc_004AFA8A: mov eax, var_EC
  loc_004AFA90: push eax
  loc_004AFA91: call [edx+0000001Ch]
  loc_004AFA94: fnclex
  loc_004AFA96: mov var_F0, eax
  loc_004AFA9C: cmp var_F0, 00000000h
  loc_004AFAA3: jge 004AFAC8h
  loc_004AFAA5: push 0000001Ch
  loc_004AFAA7: push 004188D4h
  loc_004AFAAC: mov ecx, var_EC
  loc_004AFAB2: push ecx
  loc_004AFAB3: mov edx, var_F0
  loc_004AFAB9: push edx
  loc_004AFABA: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AFAC0: mov var_118, eax
  loc_004AFAC6: jmp 004AFAD2h
  loc_004AFAC8: mov var_118, 00000000h
  loc_004AFAD2: lea eax, var_74
  loc_004AFAD5: push eax
  loc_004AFAD6: lea ecx, var_64
  loc_004AFAD9: push ecx
  loc_004AFADA: lea edx, var_54
  loc_004AFADD: push edx
  loc_004AFADE: lea eax, var_44
  loc_004AFAE1: push eax
  loc_004AFAE2: mov ecx, var_E8
  loc_004AFAE8: push ecx
  loc_004AFAE9: mov edx, var_F4
  loc_004AFAEF: mov eax, [edx]
  loc_004AFAF1: mov ecx, var_F4
  loc_004AFAF7: push ecx
  loc_004AFAF8: call [eax+00000044h]
  loc_004AFAFB: fnclex
  loc_004AFAFD: mov var_F8, eax
  loc_004AFB03: cmp var_F8, 00000000h
  loc_004AFB0A: jge 004AFB2Fh
  loc_004AFB0C: push 00000044h
  loc_004AFB0E: push 004188D4h
  loc_004AFB13: mov edx, var_F4
  loc_004AFB19: push edx
  loc_004AFB1A: mov eax, var_F8
  loc_004AFB20: push eax
  loc_004AFB21: call [004010A8h] ; __vbaHresultCheckObj
  loc_004AFB27: mov var_11C, eax
  loc_004AFB2D: jmp 004AFB39h
  loc_004AFB2F: mov var_11C, 00000000h
  loc_004AFB39: lea ecx, var_34
  loc_004AFB3C: push ecx
  loc_004AFB3D: lea edx, var_30
  loc_004AFB40: push edx
  loc_004AFB41: push 00000002h
  loc_004AFB43: call [00401058h] ; __vbaFreeObjList
  loc_004AFB49: add esp, 0000000Ch
  loc_004AFB4C: lea eax, var_74
  loc_004AFB4F: push eax
  loc_004AFB50: lea ecx, var_64
  loc_004AFB53: push ecx
  loc_004AFB54: lea edx, var_54
  loc_004AFB57: push edx
  loc_004AFB58: lea eax, var_44
  loc_004AFB5B: push eax
  loc_004AFB5C: push 00000004h
  loc_004AFB5E: call [0040104Ch] ; __vbaFreeVarList
  loc_004AFB64: add esp, 00000014h
  loc_004AFB67: jmp 004AFB89h
  loc_004AFB69: mov var_4, 00000017h
  loc_004AFB70: push FFFFFFFEh
  loc_004AFB72: call [0040107Ch] ; __vbaResume
  loc_004AFB78: jmp 004AFB89h
  loc_004AFB7A: mov var_4, 00000019h
  loc_004AFB81: push FFFFFFFFh
  loc_004AFB83: call [0040107Ch] ; __vbaResume
  loc_004AFB89: call [004010E0h] ; __vbaExitProc
  loc_004AFB8F: push 004AFC01h
  loc_004AFB94: jmp 004AFC00h
  loc_004AFB96: mov ecx, var_10
  loc_004AFB99: and ecx, 00000004h
  loc_004AFB9C: test ecx, ecx
  loc_004AFB9E: jz 004AFBA9h
  loc_004AFBA0: lea ecx, var_24
  loc_004AFBA3: call [004013A8h] ; __vbaFreeStr
  loc_004AFBA9: lea edx, var_2C
  loc_004AFBAC: push edx
  loc_004AFBAD: lea eax, var_28
  loc_004AFBB0: push eax
  loc_004AFBB1: push 00000002h
  loc_004AFBB3: call [004012C8h] ; __vbaFreeStrList
  loc_004AFBB9: add esp, 0000000Ch
  loc_004AFBBC: lea ecx, var_34
  loc_004AFBBF: push ecx
  loc_004AFBC0: lea edx, var_30
  loc_004AFBC3: push edx
  loc_004AFBC4: push 00000002h
  loc_004AFBC6: call [00401058h] ; __vbaFreeObjList
  loc_004AFBCC: add esp, 0000000Ch
  loc_004AFBCF: lea eax, var_A4
  loc_004AFBD5: push eax
  loc_004AFBD6: lea ecx, var_94
  loc_004AFBDC: push ecx
  loc_004AFBDD: lea edx, var_84
  loc_004AFBE3: push edx
  loc_004AFBE4: lea eax, var_74
  loc_004AFBE7: push eax
  loc_004AFBE8: lea ecx, var_64
  loc_004AFBEB: push ecx
  loc_004AFBEC: lea edx, var_54
  loc_004AFBEF: push edx
  loc_004AFBF0: lea eax, var_44
  loc_004AFBF3: push eax
  loc_004AFBF4: push 00000007h
  loc_004AFBF6: call [0040104Ch] ; __vbaFreeVarList
  loc_004AFBFC: add esp, 00000020h
  loc_004AFBFF: ret
  loc_004AFC00: ret
  loc_004AFC01: mov eax, var_24
  loc_004AFC04: mov ecx, var_20
  loc_004AFC07: mov fs:[00000000h], ecx
  loc_004AFC0E: pop edi
  loc_004AFC0F: pop esi
  loc_004AFC10: pop ebx
  loc_004AFC11: mov esp, ebp
  loc_004AFC13: pop ebp
  loc_004AFC14: retn 000Ch
End Sub

' REVISAO DE AUDITORIA 2026-12-13 — FRONTEIRA DE PERSISTENCIA E FINALIZACAO.
' Contrato sp_SORTEIO: 3 Input (ID_Rodada adInteger; BolaSorteada
' adUnsignedTinyInt; Fl_Cancelar adInteger com Variant inicial VT_BOOL)
' e 4 Output (Cd_Jogada adInteger; Qt_JogadoresParaBater adInteger;
' Cartela adVarChar(255); FimRodada adInteger com consumo booleano).
' O binder executa Command.Execute nos ramos 0x0049FC95/0x004A08EB;
' o bloco comum de readback/copyback inicia em 0x004A095E. Conversoes:
' __vbaI2Var + escrita WORD para os dois inteiros; __vbaStrVarMove/
' __vbaStrMove para Cartela; __vbaBoolVar + escrita WORD para FimRodada.
'
' Finalizacao: VA 0x004A3EE0 configura sp_FinalizaRodada (adCmdStoredProc)
' com ID_Rodada adInteger Input; Execute em 0x004A42EB/0x004A4569.
' Chamado por Proc_15_40_4D1D50 em 0x004D1F3F. O cliente consulta
' GanhadoresRodada (LEFT JOIN Jogador/CadFranquia) e atualiza
' Jogador.Premios via SQL dinamico. O export chama VA 0x004A3EE0 de
' Proc_11_5, enquanto o inventario usa Proc_14_2: identificar por VA.
'
' Limite: os corpos T-SQL de sp_SORTEIO/sp_FinalizaRodada nao estao
' disponiveis; nao afirmar DML em BolasRodada nem atomicidade/transacao.

' REVISAO COMPLEMENTAR DBBINGO-SNAPSHOT-20261213 — LIMITE DO BINDER.
' O snapshot dbBingo e somente metadados: 177 objetos/1279 colunas,
' sem linhas de negocio; inventario de modulos/parametros/triggers/
' dependencias nao revelou corpo de sp_SORTEIO. BolasRodada tem
' Chave int, ID_Rodada int, BolaNum tinyint, BolaSorteada tinyint e
' Fl_Cancelada int, todos NOT NULL, sem IDENTITY/DEFAULT/PK/FK/indice
' identificados no snapshot.
' O cliente contem consultas de leitura de BolasRodada, mas nenhuma
' instrucao INSERT/UPDATE/DELETE direta foi recuperada. O CommandText
' sp_SORTEIO e Execute confirmam a fronteira remota, nao seu DML.
' Fl_Cancelar: ADO adInteger; valor inicial Variant Boolean. Nao equiparar
' automaticamente a Fl_Cancelada int. Nao inventar corpo SQL ou outputs.
' Nota de proveniencia: o snapshot examina relatorio metadata-only e nao
' recebeu MDF/BAK; referencias antigas a MDF de 8 MiB em outros relatorios
' sao evidencia distinta, nao prova de catalogo consultavel nesta rodada.

' REVISAO EXECUTAVEL MAIN/Sorteio.exe — PROCEDURES AUXILIARES.
' O export Sorteio/decompile/Sorteio.bas mostra outros CommandText ADO,
' alem de sp_SORTEIO e sp_FinalizaRodada:
'   sp_NovaRodada: VA 0x004A11E0; caller 0x004BABF2;
'       Cd_Rodada adInteger, Dt_IniSorteio adDBTimeStamp; inicial VT_ERROR.
'   UPDATE Programacao (contexto sp_AtualizaSituacaoProgramacao): VA 0x004A3230; callers
'       0x004B85DE, 0x004B894E, 0x004B9558, 0x004B9771,
'       0x004B0D68, 0x004BC36C, 0x004D6B09;
'       Situacao adTinyInt, Data adDate; adCmdText.
'   sp_AtuInfoRodada_Config: VA 0x004A4860; callers 0x004D5F47 e
'       0x004D6E29; Data adDate, Id_Programacao adInteger,
'       Cd_Rodada adSmallInt.
'   UPDATE Rodadas (contexto sp_AtuStatusRodada): VA 0x004A9530; caller 0x004CE92D;
'       StatusRodada adTinyInt, Fl_Interrompida adInteger,
'       ID_Rodada adInteger.
'   sp_InterrompeRodada: VA 0x004AA570; caller 0x004B0D9A;
'       ID_Rodada adInteger.
'   sp_RestartaVendaRodada: VA 0x004AAF50; caller 0x004BBF3B;
'       ID_Rodada adInteger.
'   sp_AtuTempoRodada: VA 0x004AB930; caller 0x004B9AE4;
'       ID_Rodada adInteger.
'   sp_EfetivaCompraCartelas: VA 0x004A5D70; callers 0x004BE95A/0x004BF158;
'       quatro adInteger Input: Cd_Jogador, Qt, Fl_VendaAntecipada, Fl_ProcessandoPreReserva.
'   sp_Creditos: string/CommandText em VA 0x004D872F; sem caller
'       recuperado no listing.
' sp_BolaSorteada permanece somente referencia de string binaria, sem
' binder/call site confirmado no fluxo VB6. Nao confundir com sp_SORTEIO.
'
' Esses blocos configuram comandos ADO; nao contem CREATE/ALTER PROCEDURE
' nem o texto interno das procedures. Os corpos T-SQL continuam ausentes.

' CONSOLIDACAO 2026-12-13: strings PE confirmadas em 0041DF0C,
' 0041E91C, 0041E020. Os dois UPDATE sao adCmdText (1), nao RPC.
' 004A97D6 le arg_8; VT_I2 em 004A97E0 nao e status literal 2.
' 004A4860 copyback em 004A5772, 004A58FC e 004A5A88.
' Ver basContratosADO.reconstrucao.bas / ADO_AUXILIARES_PARAMETROS.csv.
