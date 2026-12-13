# Revisão PE/IAT, gates de startup e geometria do registro DE

Base 577dcd454b340c5be9d7009c14fe058e35bb296e. PE 5019e05de395fb5f3878bb2cc6ec959b7fc03f49 (909312 bytes); runtime 794c35890febf980e4d86402a72bb58d83139110 (1386496 bytes). Leitura direta dos blobs em base64, parse PE32 por DataView little-endian e cálculo de rel32. Interpretação manual de instruções x86; sem execução.

## Entrada e importação
- AddressOfEntryPoint=0040CC20, bytes 68ACCE4000 E8EEFFFFFF. PUSH 0040CEAC (VB5!), CALL em 0040CC25 para 0040CC18.
- Thunk 0040CC18 FF25E0124000: JMP DWORD PTR [004012E0]. Import descriptor MSVBVM60.DLL, OriginalFirstThunk RVA 000DABFC, FirstThunk RVA 1000. ILT VA 004DAEDC contém 80000064, isto é, ordinal 100.
- DLL fornecida tem export base 100; EAT ordinal 100 RVA 357C e nome ThunRTMain, VA preferida 6600357C.
- IAT em disco contém 6600DE22, NÃO 6600357C. Import descriptor timestamp FFFFFFFF; bound import directory RVA 228h, tamanho 32 bytes, registro MSVBVM60.DLL timestamp 39A17C05, sem forwarders. COFF TimeDateStamp da DLL fornecida 403ACFEC (export timestamp 403A9646). Binding antigo não corresponde à DLL disponível. A resolução ordinal pelo loader é a expectativa normal; o endereço efetivamente carregado e o comportamento de rebinding não foram observados.
- Vinculação estática confirmada por ordinal, não por comparação do IAT pré-gravado com a VA da DLL.

## Gates
Sete branches rel32 recuperados em DE_STARTUP_IAT_GATES.csv. Testes de argumentos zero e resultado negativo/não zero condicionam o caminho até 66008D68. Em 66008D68, WORD [ESI+46h] alimenta o primeiro loop, WORD [ESI+44h] controla o segundo; 66008DA7 lê EBX=[ESI+4Ch], JA 6601F8C0 em 66008DAA. O cabeçalho contém +44h=10, +46h=12, +4Ch=0040D8AC. O caminho não é incondicional; handlers alternativos ainda não integralmente reconstruídos.

## Classe 7, helper e geometria do registro
6606DF64: CMP [ESP+8],0; PUSH ESI; MOV ESI,ECX; JZ sobre store auxiliar +4=66029C78; PUSH 0; MOV ECX,ESI; CALL 6600377F em 6606DF79 (E80158F9FF). Em seguida MOV EAX,[ESP+8]; MOV [ESI],66029C40; MOV [ESI+10h],EAX; MOV EAX,ESI; POP ESI; RET 8. 6600377F possui gate CMP [ESP+4],0 e JNE, seguido no caminho zero de chamada auxiliar, zero em +0Ch e vtable 66019508. O argumento zero seleciona esse caminho, sem provar a cadeia completa ou ownership. O store +10h recebe o primeiro argumento do helper; não demonstrada identidade com objeto público.
Os dez registros PE consecutivos têm tamanho 50h e campo +4Ch igual a (VA_registro + 4Ch) - 0040D8AC: 10/10. DE 0040D8FC: +4Ch=9Ch, +40h=3C9Dh, +48h=004283ECh. A relação geométrica é exata, mas não prova uso como índice/relocação. O loop 6601F918 avança ADD EBX,[EBX] pelo comprimento prefixado, não pelo campo +4Ch do registro. Não confundir o +4Ch do cabeçalho VB5! com o +4Ch de cada registro. +40h ainda sem semântica demonstrada.
## Limites
+6F8/+6FC candidatos; 23 DSX pendentes (11 recordsets, 12 sem recordset). Nenhum novo site, corpo VB6 ou equivalente promovido. 31 suítes, 1416 sites, 1470 avaliações previstas, zero executadas, zero VAs certificadas. Próximo: rastrear 6600377F e helper chamado; consumidores concretos +40/+4Ch do registro, patch owner+1Ch e QI público; manter demais prioridades.
