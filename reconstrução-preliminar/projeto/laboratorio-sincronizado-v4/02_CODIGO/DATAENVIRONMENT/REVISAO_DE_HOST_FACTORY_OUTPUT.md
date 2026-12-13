# Host DE — fábrica COM, saída +78h e correção do ramo 20h

Base 238148821197c7ae8a4de02345d9cef40b8b466d. Runtime MSVBVM60.DLL blob 794c35890febf980e4d86402a72bb58d83139110; executável blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49. Janelas de bytes relidas no PE (mapeamento VA/raw verificado para .text) e desmontadas por GNU objdump i386 em recortes locais. Análise estática; nenhum binário executado.

## Correção da revisão anterior
Em 66068F10 compara byte [[entry+74h]+0]+37h com 20h; JE 66068F4D. Para tipo diferente, inicializa temporário e vai ao alocador 660099B4. Para tipo 20h testa bit 1 de request+28h; se setado passa request+0Ch, caso contrário passa zero, a 6606E3BC. Em sucesso chama slot +4 do resultado temporário, grava entry em request+24h e converge para o mesmo alocador. A rotulagem anterior dos dois edges estava invertida; 6606E3BC não é um fallback incondicional.

## Fábrica e ownership
- 660099B4: caminho local aloca 104h bytes, grava ponteiro de heap e avança 4 bytes; 66009A5E inicializa a instância; 66009A9F instala vtable 6601ACF0 em objeto+78h. 66009A42 invoca slot zero da subinterface objeto+1Ch; 66009A53 publica base por out opcional. Não confundir essa interface interna com a pública DE.
- 6606E3BC: recupera fábrica via 6606FF18 (IID IClassFactory em 660307D0). Em 6606E493, slot +10h com argumento 1 compatível com LockServer. Se campo +94h da estrutura de metadados é não nulo, QI para IClassFactory2 em 6606E4B4 (IID B196B28F-BAB4-101A-B69C-00AA00341D07); slot +1Ch em 6606E4DA compatível com CreateInstanceLic, solicitando IID IUnknown, depois Release em 6606E4E5. Caso contrário, IClassFactory +0Ch em 6606E503 compatível com CreateInstance, também IID IUnknown. 6606E525 armazena interface no contexto +EBCh; falha de obtenção do contexto leva a Release e E_FAIL em 6606E537/53A. Os nomes derivam de IID e layout COM, não de observação dinâmica.
- 66068F91 copia request+20h para objeto+ACh; 66068FA0 AddRef na subinterface +78h; 66068FAD copia condicionalmente request+0Ch para +80h. Se GUID request+8 não é zero, publica objeto+78h via request+1Ch (66068FCD), temporário de fábrica via request+18h (66068FD5), copia bit 1 de request+28h para bit 10 de objeto+28h (66068FF1). Se GUID zero, a saída +78h vai para request+18h (66069002). Lifetime integral não provado.
- Vtable interna 6601ACF0: primeiros três ponteiros 6604DEFD, 66009DA7, 6600CAD7. Não é prova de +6F8/+6FC públicos.

## GUID no executável
Três cópias confirmadas em raw D900, 18AF4, 283F1. Busca de DWORD absoluto 00418AF4 no PE encontra somente raw EE58 (VA 0040EE58 na .text). Sequência em EE54: 00418AE4, 00418AF4, 00418B04; são ponteiros adjacentes em registro de dados, não três chamadas. A origem das escritas da lista +2Ch/+44..50/+78 continua sem prova; rastrear consumidor da tabela 0040EE54 e produtor da lista, sem promover candidatos de DSX.

## Validação e próximos passos
30 assinaturas e 6 verificações agregadas (incluindo blobs, GUIDs e referência do descritor); 23 comandos DSX pendentes (11 receptores e 12 sem recordset), +6F8/+6FC candidatos, 1470 avaliações previstas, 0 executadas. Não alterados VB6, DSX, manifesto de corpos ou contagem de equivalência; não há tradução nova de método do aplicativo. Revisar 66009740, 66009DA7, 6600CAD7, produtor da lista e consumidor de 0040EE54. Preservar binários e demais prioridades.
