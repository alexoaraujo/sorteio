# Registro indireto, QI delegado e descritores EVENT_SINK DE

Base e6f1e6b7fec9f78228bec8157fe80b96ff1c89fa. MSVBVM60.DLL 794c35890febf980e4d86402a72bb58d83139110; Sorteio.exe 5019e05de395fb5f3878bb2cc6ec959b7fc03f49; DSX cb29b8f2043ce0500117d80394c4c1df02243f5a. Leitura estática de bytes e IAT, interpretação manual das janelas; sem decoder independente, execução ou compilação.

## Registro 6606DF91
Sete tabelas instaladas por construtores: 66029A80, 66029AC0, 66029B00, 66029B40, 66029B80, 66029BC0, 66029C00. Todas têm +30h = 6606DF91. Sete stores confirmados, não sete chamadas executadas. Campo +3Ch: 28h/64h/38h/2Ch/28h/28h/28h (sem nome semântico comprovado). O helper salva EBX/EBP/ESI/EDI, chama 66050C2A; em sucesso 6606DFB4 carrega EBP de [ESP+14h], correspondente ao argumento após quatro saves e retorno do helper (ABI inferida). Grava owner em entry+7Ch, bloco em owner+20h; copia GUIDs de bloco+4/+14h para entry+44h/+54h. Primeira cópia MOVSD em 6606E00F, segunda em 6606E019. Corrige endereço aproximado anterior 6606E001. Origem do bloco e seleção de classe DE pendentes.

## QI delegado
6604DF52 é CALL [EDX+8], não entrada. 6604DEFD após falhar comparação IID_IUnknown passa out, IID e [this+4]+1Ch; EDX carrega vtable da subinterface. Construtor em 66009A8F instala 6601AD10 em owner+1Ch; slot inicial +8 aponta 660EA9C1 (PUSH 19h, CALL helper, limpeza, RET), candidato a placeholder. Não é implementação pública comprovada. 6604DF57 é próxima entrada, não destino da call. Falta localizar atualização da vtable ou classe concreta; não promover +6F8/+6FC, nem rotular slot +8 como Release nessa ABI.

## 0040F1B4: metadado de sink
0040F1B0: zero (event count), +4 = 0040EE60 (ControlInfo de rsqryJogadoresBaterBingo), +8 = 0040EDDC (ObjectInfo owner), +0Ch = sete thunks. FF25 e IAT identificam EVENT_SINK_QueryInterface/AddRef/Release, Zombie_GetTypeInfoCount/GetTypeInfo, EVENT_SINK_GetIDsOfNames/Invoke. Os 11 descritores pendentes repetem a estrutura e os sete thunks. Metadados de sink, não prova de receptor de comando. Controle de comparação já catalogado. CSV de 23 pendentes separa 11 com template e 12 sem recordset; offsets UTF16LE DSX são ocorrências textuais (vazio = grafia exata não encontrada), não sites de execução. Três binders independentes entre os 12 e o de qryVerStatusRodada permanecem separados.

## Estado
14 assinaturas, 7 tabelas, 7 importações, 12 templates (1 controle + 11 pendentes), 9/9 checks agregados. 23 DSX pendentes; +6F8/+6FC candidatos; 1470 avaliações previstas, zero executadas. Nenhum novo corpo VB6/site DSX promovido. Preservados fontes, recursos, manifesto e cobertura. Próximo: dispatch slot +30h e bloco GUID; stores dinâmicos owner+1Ch/6601AD10, helper 660EA9C1, consumidor EVENT_SINK_Invoke; depois coleções e aliases DSX.
