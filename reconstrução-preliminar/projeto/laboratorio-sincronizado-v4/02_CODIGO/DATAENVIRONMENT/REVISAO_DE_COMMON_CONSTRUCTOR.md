# Helper comum e consumidor condicionado do descritor DE

Base 72286a2afc2b87b9d0b083431bdf32a10d94c0e4. Runtime 794c35890febf980e4d86402a72bb58d83139110; PE 5019e05de395fb5f3878bb2cc6ec959b7fc03f49. Leitura estática direta, parse PE32 little-endian e cálculo de deslocamentos. Interpretação manual de recortes x86, sem decoder independente nesta revisão.

## Construtor comum
6606DF79 chama 6600377F. Este testa DWORD [ESP+4], salva ESI, copia ECX em ESI. JNE 66003787 -> 6601B84E instala [ESI+4]=660289B8 e JMP 6601B855 -> 6600378D; ambos os caminhos convergem no PUSH 0, MOV ECX,ESI e CALL 66002E3D em 66003791. 66002E3D testa seu argumento, MOV EAX,ECX; JE 66002E44 pula store auxiliar [EAX+4]=66019368; AND [EAX+8],0; MOV [EAX],66019340; RET 4. De volta em 66003796, AND [ESI+0Ch],0, instala 66019508, retorna ESI e RET 4. O argumento zero de 6606DF64 seleciona o caminho sem store auxiliar em 6600377F. Não confundir campos internos ou tabelas com interfaces COM públicas.
Os primeiros 12 DWORDs de quatro tabelas foram registrados. Em +20h, 66019508 -> 6604DCCE, 66029C40 -> 6606DF41, 66029B40 -> 6606DED5. Não nomear slots sem contrato; os três recortes desses destinos têm padrão de limpeza/retorno, sem semântica integral demonstrada.

## Consumidor condicionado +40h/+48h
Novo site 6606E28A CALL 6606E2DF. No helper: ESI=ECX, EAX=[ESI+20h] (ponteiro de bloco armazenado pelo registro 6606DFB8), [ESI+2Ch]=1, CMP DWORD [EAX+44h],0. Se zero, XOR EAX,EAX, POP ESI, RET. Se não zero, 6606E2F6 lê ECX=[EAX+40h] e EAX=[EAX+48h], ADD EAX,7; AND ECX,-8; ADD EAX,ECX; 6606E306 lê WORDs +0/+2/+4 desse endereço calculado e 6606E313 escreve os valores em objeto +30/+38/+40. A ligação ao bloco de registro é por campo +20h; não demonstra caller concreto com DE. A semântica dos três WORDs ainda não foi nomeada.
No PE, o registro DE 0040D8FC tem +44h=0, +40h=3C9Dh, +48h=004283EC, +4Ch=9Ch. Se o helper receber este bloco sem alteração, retorna antes de ler +40/+48. O ramo não zero é um consumidor concreto desses offsets para outros estados/registros, mas não prova que processe o DSX do DE. Não inferir que +40h é tamanho do DSX ou que +4Ch é relocação. O +4Ch do owner e o +4Ch do registro são campos distintos.
## Estado
14/14 assinaturas, 6/6 destinos, 48 DWORDs de tabelas, 7/7 checks agregados. Nenhum novo site DSX, nenhum corpo de aplicativo promovido. 23 DSX pendentes (11+12), +6F8/+6FC candidatos, 1470 avaliações previstas, 0 executadas, 0 certificadas.
Próximo: investigar a cadeia de chamadas que aciona 6606E2DF e consumidores alternativos de +40/+48/+4Ch para +44=0; patch owner+1Ch, QI delegado, interface pública e MethodLinks, def-use dos comandos DSX. Preservar demais prioridades.
