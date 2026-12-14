# P0 — Load/Init e materialização da tabela DSX

Base d32cfc354c06824ba6a273bdc27226d1ebc9a326. Leitura estática de três blobs originais e inventário TypeLib V6, mapeamento PE por seção. Interpretação manual x86, sem executar DLL, COM, VB6 ou SQL.

## Correção da revisão anterior
A ausência de prólogo convencional 55 8B EC não demonstra que os três pontos CreateStreamOnHGlobal pertençam ao mesmo corpo. As tabelas e os prólogos SEH demonstram entradas distintas: 572050CB (helper, contém 5720518D/572052DD), 57205376 (Load), 572055CF (Init, contém 57205643). 57204EA7 pertence a outra entrada, em 57212690. Esta revisão substitui a conclusão anterior sobre a unidade do corpo, preservando os arquivos históricos.

## TypeLib e receptor
_HDataEnvironment, IID C0E45033-5775-11D0-B388-00A0C9055D8E, 6 membros na TypeLib original; tabela instalada em base+58h = 57212630. Load +0Ch = 57205376, Init +10h = 572055CF. A associação é suportada pela ordem de membros e aridade das rotinas, não significa que este IID oculto seja retornado diretamente por QI. Em 57205587, Load ajusta this por ADD EAX,A8h (imm8 com sinal, -58h), passa argumentos e chama slot +34h em 57205596. Tabela base 57212778 +34h = 572050CB. Esse helper produz VT_UNKNOWN no ramo 57205319/1E. Em 5720566A, Init ajusta this por ADD EAX,F0h (-10h), portanto receptor base+48h, tabela 572126A0, slot +14h = 57204C4C. Site 57205676 confirmado por bytes. O IID próprio da interface interna e o chamador no EXE ainda não foram identificados. Não confundir o +14h do receptor com IStream::Seek em 57205661.

## Parser e header original
57204C4C lê IStream via +0Ch em 57204C63, 12 bytes, valida magic 27083417h e versão 00020001h em 57204C6E/77. A mesma janela está no DSX recuperado offset 18h, e no payload PE VA 0042848F (diferença de 16 bytes de encapsulamento). Após cabeçalho, o parser lê bloco do tamanho declarado. Primeiros quatro DWORDs do bloco: 0, 1, 34, 0. Contagens de conexões/comandos/adicionais = 1/34/0. Em 57204CFA, LEA EAX,[EAX+EAX*4] e SHL EAX,3 = 40*(1+34) = 1400 bytes (0x578) previstos para o array primário. Não é observação de heap real.

## Produtor de base+64h e base+6Ch
O receptor do parser é base+48h. Store 57204D0D [EBX+1Ch]=EAX => base+64h, ponteiro de array. 57204D51 [EBX+20h]=EAX => base+68h, array secundário. Incrementos 57204E0D e 57204E3A [EBX+24h] => base+6Ch, quantidade materializada. 57204E6B incrementa [EBX+28h] => base+70h. [EBX+2Ch] corresponde a base+74h (primeiro DWORD do bloco). O primeiro loop prepara registros de 40 bytes (tipo +18=1); segundo chama 572030D7 via 57204E35; terceiro chama 5720306C via 57204E66. O produtor está identificado estaticamente. Com o header original, previsão de 35 registros primários se todos os caminhos sucederem; não foi materializado heap. Ainda falta traduzir 572030D7 e 5720306C, confirmar nome +0C, IDs +10/+14, campos +20 e cruzar os 34 comandos individualmente.

## Estado e continuidade
35/35 asserções estáticas de bytes, ponteiros, metadados e rel32. Nenhuma execução VB6, 1470 avaliações históricas previstas, 0 realizadas, 0 VAs certificadas. 32 sites DSX / 11 comandos mantidos, 23 sem chamada designer corroborada. Bases MethodLinks +6F8/+6FC ainda candidatas. Próximo: desmontar 572030D7 e 5720306C, seguir parser de nomes/IDs e metadados; provar por registro o catálogo de 34 comandos e 19 Recordsets, rastrear Load/Init no runtime VB6/EXE, resolver 23 chamadas e MethodLinks. Demais prioridades P0 preservadas.
