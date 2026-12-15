# P0 — oito alvos, revisão 2

Base 83d6ea91a2372aac33df85a08c56a9c361e5a8aa. Leitura dos dois PEs originais pelos blobs indicados em evidence_v2.json, mapeamento PE32, objdump i386 dos recortes, 47/47 byte locks, 20/20 CALL rel32, 2/2 células de template e 3 ocorrências do GUID verificadas diretamente. Não executa binários originais. Não é novo CI.

## 1. 6605B589 — normalização (RET 0Ch)
6605B598 chama 6604430A: byte inicial <2Bh consulta tabela 6610F080[index], senão retorna zero. 6605B5A0 zera *out. Se tabela não nula, escreve retorno em 6605B5BA. Caso contrário 6605B5AE consulta 66062D15(arg1+24h,arg2), se não nulo extrai +0Ch e publica. Se ambos falham, 6605B5C8 testa high WORD do ponteiro: converte string via 66005BD8 ou encaminha valor original (6605B644); IAT 660019A0 = ole32!IIDFromString. 6605B60F pesquisa GUID/tag20h, 6605B620 fallback tag13h, exige [record[0]+37h]=20h em 6605B62B. Sucesso publica record, retorna zero; erro 16Bh via 6600582E. Não é identidade preservada de arg5.

## 2. 66032935
Owner 660328DC. 660328FF chama 660327D8 com fonte [arg3+58h]+7Ch e cursor/argumento; helper produz locais -10h/-4h/-8h. Para arg5 de 6605A425, [EBP-8] vem do quinto parâmetro de saída de 660327D8, gravado em 6603283E: byte seleciona 66031F20+2*index; sentinela FFh usa 66032855. Arg3=ESI=arg3 original, arg2=&arg3 local. Não há prova de que a fonte seja 0040D8FC. Ramo de erro chama 6605B37D condicionado por flags; sucesso chama 6606D184/6605A4F3/6605E4AF.

## 3. 6605A483
Owner 6605A45F. Local -4 zerado, recebe saída de 6605A425 (arg2); arg5/arg3 são repassados do wrapper, arg8 fixo 1. Se sucesso, 6605A495 chama 6605A4F3(local, arg6 original,0). Em falha, se local não nulo chama 6605B37D(local,arg9), zera out externo. Sucesso transfere ponteiro para *arg2 em 6605A4C4. Contrato local de publicação/limpeza, não referência COM contada.

## 4. 6605AEB8
Owner 6605AE3D, chamador 66064895. EDI=child, EBX=[child+30h], arg1=[EBX+2Ch], arg3=EBX, arg4=[[child+38h]+4], arg5=[[child+28h]+24h] em 6605AEAA, arg6=child+CEh byte, arg7=WORD arg3 original, arg8=1, arg9=0. Ainda não há def-use ligando child+28h ao child+74h da associação tipo6. Não igualar os offsets.

## 5. 66067598
Owner 6606752A. Verifica flags e índice 0..7FFFh; consulta [ESI+18h] se índice<[ESI+10h], publica em *out. Somente miss chama 6605A425: arg3=[ESI+0Ch], arg5=[[ESI+20h]+24h], arg4=[[ESI+14h]+4], arg1=[arg3+2Ch], arg2=out. Sucesso/miss ou hit converge para slot+4 do objeto devolvido em 660675A6; não nomear AddRef sem identidade.

## 6. 6605AC87
Owner 6605AA98. Arg3=ESI=[arg1 do owner+30h]. 6605ABB9 -> 66062D15, se elegível usa entrada; senão 6605ABE8 -> 6605C240, fallback 6605AC06 -> 6605C3AC. Convergência 6605AC18 EBX=[entry+0Ch], testes de flags/tags. Chamada direta a 6605A11F sem 6605B589: arg5=EBX, arg6=FFh, arg7=-1, arg8=1,arg9=1; arg2=&local-4, arg1=[ESI+2Ch]. FFh pula seleção por tabela E8h após teste prévio 6605A089, alcança callback apenas se os gates passarem.

## 7. 0040D8FC — proveniência específica aberta
GUID idêntico aparece exatamente em 0040D92C (descritor+30h), 004131D8 e 00413308 (dois registros de classe distintos, já inventariados). 6606E060 chama o mesmo 6606DA5B com &GUID e tag20h; 6606E071 escreve resultado em child+74h. 6605B60F também consulta GUID/tag20h, mas não está provado que recebe o mesmo GUID concreto nem contexto/registro. O recurso 0040D944->004283EC não é argumento rastreado do callback. Não unir cadeias pelo CLSID isolado.

## 8. 6605A310 — destino condicionado
Correção terminológica ao relatório anterior: EDX=[arg5] é tabela/estrutura de callbacks, não necessariamente vtable COM. 6605B922 escolhe 6610E410 ou 6610E3D0; o inicializador 6600811E escreve a metadata de arg2 no primeiro DWORD em 66008239. Ambas as tabelas têm tag20h em +37h e +14h=6604A2DC (células 6610E424 e 6610E3E4). Se arg5 efetivo é registro construído com uma dessas tabelas e preserva [arg5], então 6605A310 -> 6604A2DC. O callback escolhe alias [record+4] se não nulo, HeapAlloc(0x1A0, flags 8) em 6604A2F9, cabeçalho de heap em base+0, objeto base+4, construtor 6604A263 em 6604A313, publica ponteiro em *out em 6604A32E; retorna 0 ou 8007000Eh, RET 0Ch. Construtor instala oito tabelas em +0/+4/+0C/+10/+14/+18/+1C/+20 (660288A0/90/80/70/58/40/30/20). Isso prova uma rota nativa condicional de construção, não a identidade da instância real MSDERUN nem seu IStream.

## Gate
1–6 contratos locais verificados; 7 aberto; 8 destino condicionado, efetivo não comprovado. Objetivos originais 6 e 7 continuam abertos, Marco05 PARTIAL, DSX 11/34 históricos, 0/23 novos certificados. Próxima fronteira obrigatória: cruzar produtores de child+28h e child+74h, resolver identidade do contexto e GUID recebido em 6605B60F (e demais ramos), provar alias +4 e tabela efetiva em 6605A310; então ligar 004283EC ao IStream e MSDERUN. Sem mudança no VB6 histórico, sem certificação dinâmica.
