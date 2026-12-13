# Runtime Resume, frame e Erl de AchaJogoRodadaAtual

Base 669c342d908a1f2e0edf2c07bab76b78218967e0. PE 5019e05de395fb5f3878bb2cc6ec959b7fc03f49; MSVBVM60.DLL 794c35890febf980e4d86402a72bb58d83139110, 1386496 bytes, ImageBase 66000000. Extração estática e desmontagem independente objdump i386 das janelas do runtime, sem execução. Ordinal 391 confirma 660E3EA6. Endereços do DLL preferenciais, sem pressupor DLL instalada.

## Frame e seleção

Prólogo reserva 18h e empilha dois DWORDs SEH, frame em EBP-20h. +08 = EBP-18 (ESP salvo em 004CE2D6), +0C = EBP-14 (descritor 0040B3D8), +10 = EBP-10 (flags), +14 = EBP-0C (seletor), +18 = EBP-08 (estado salvo), +1C = EBP-04 (estado corrente). 660E409D/40A3 copia [frame+1C] para [frame+18] antes de despacho. 660E40A7 lê descritor+10 (0040B550), contagem 1, par seletor 1 -> 004CFA8B. 660E40CA ativa máscara 02h. 660E3ECD testa e 660E3EE3 limpa essa máscara. 660E3EF3/3F02 empilham estado salvo; helper -1 usa [tabela+4*s+4], -2 usa [tabela+4*s]. Base tabela = descritor+14 -> 0040B3F8, DWORD inicial 83. 66103DAC restaura ESP/EBP, chama helper e JMP EBX. Não executar por endereço. Matriz 83 índices e 32 stores verificados; destino seguinte só dentro do intervalo observado; sem simular falhas reais ou efeitos de repetir operações.

## Correção de 0040B560

660E3DB3..3DBE usa estado corrente, descritor+18 e MOVZX WORD [edx+ecx*2+2], guarda em TLS+98. rtcGetErl (660DBBDF, leitura em 660DBBEB) retorna TLS+98. Portanto índice s em 0040B560+2*s+2 (s=1..83). Os 83 WORDs anteriores a partir de +8 eram uma janela bruta deslocada em dois WORDs. Preservar ACHA_JOGO_STATE_AUX.csv e JogoEstadoAuxWord históricos; usar nova matriz ACHA_JOGO_RESUME_ERL.csv e JogoErlEstado para associação corrigida. Estados 1/2 -> 0, estados 3..83 -> 104..151; zeros finais do recorte anterior não correspondem aos estados 82/83. Flag 40h no descritor 007F habilita a leitura. Ramo alternativo zera TLS+98; Resume limpa Erl em 660E3EC6. Não prova texto-fonte original ou ocorrência de erro.

## Validação e limites

16 invariantes avaliados; 22 recortes DLL e 9 recortes do aplicativo verificados. 32 novos pontos declarativos em VB6, sem compilação/execução. JogoDestinoResume apenas consulta metadados e exige estado salvo e modo -2/-1. Não afirma viabilidade de todos os estados nem segurança de repetir operações SQL. Sem novos comandos DSX ou cobertura funcional; 23 pendentes. Originais preservados.
