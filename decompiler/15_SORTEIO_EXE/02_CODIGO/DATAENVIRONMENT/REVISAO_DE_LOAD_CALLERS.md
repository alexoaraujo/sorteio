# Chamadores de Load, criação do designer e revisão de DISPIDs
Base 6bb08005860ffaf72c077427fdb66a0280ed23ad. MSVBVM60 794c35890febf980e4d86402a72bb58d83139110; PE 5019e05de395fb5f3878bb2cc6ec959b7fc03f49. Leitura estática de bytes, recálculo rel32, scan bruto de .text. Sem execução COM/SQL/VB6.

## Chamadores de Load
66044A97 e 66044CA4 -> 660454BC, seletor que encaminha para 660454FB em 660454E5; seleção por argumento e flags. Em 660454FB, helper de saída do stream 66045534 -> 66054389 (destino candidato a conferir), teste bit0 de byte [arg2+2] em 66045546 seleciona IPersistStreamInit (ou IPersistStream no outro ramo). 6604555B -> 660460C9 QI e 6604556F Load com local [EBP-8]. 66074D25 -> 66075130; passa [EBP-14h], [EBP-18h], ESI, & [ESI+38h] (ordem física de PUSH inversa aos argumentos). Rotina lê CLSID do stream, resolve objeto, consulta persistência, Load 660751D6 com argumento de stream. 6607CE8E -> 6607CBDE (decoder de valor): lê DWORD do registro, extrai tag baixa de 16 bits, máscara de comprimento alto 3FFh. Ramo 6607CD25 -> 6607CA7D passa endereço do slot de saída, buffer e comprimento/contagem; cria IStream, Write, ReadClassStm, QI e Load. Não igualar automaticamente este formato de valor ao stream cru DE. 6607CBDE também contém outro caminho CreateStreamOnHGlobal (6607CC1F). Caller específico do DE ainda não demonstrado.

## 660E3763
Dois chamadores diretos 660D9C98/660D9CCA, wrappers com bloco local zerado. Corpo inicializa saída, seleciona por flags, fábrica/licença e interfaces; não é comprovadamente builder de MethodLinks. Em 660E39FF consulta IID IPersistStreamInit, em 660E3A13 chama slot +20h InitNew (sem argumento de stream), Release posterior; fallback consulta IID 66030A10 e +10h em 660E3A54. Outro caminho indireto em 660E3935 também usa resultados de interfaces. Não confundir InitNew com Load +14h. Rastrear flags de registro e objeto efetivo.

## Recurso, MethodLinks e 23 comandos
Descritor original 0040D8FC +48h = 004283EC, stream serializado em 00428487 (normalização DSX da revisão anterior). Ainda falta ligação def-use até um dos três chamadores. Scan bruto de DWORDs em .text por cinco valores (0040F1A8/AC, 0040F878/885, 0040EDDC) encontrou 42 ocorrências, incluindo dados e instruções, não 42 chamadas. ObjectInfo+68h em 0040EE44 aponta tabela com dois links. Nenhuma nova âncora para slots +6F8/+6FC.
Para os 23 comandos sem chamada comprovada, 34 IDs distintos (primários e 11 alternativos) pesquisados como opcode 68 + imm32 em toda primeira seção: zero hits. Controles positivos 0458,04F1,0581,0596 produziram hits. O scan bruto não é desmontagem alinhada; não cobre MOV, valores derivados, aliases, slots, indiretas ou execução. Não concluir que comandos não são utilizados. Mapa por ID e referências MethodLinks registrado. 11/34 comandos, 32 sites permanecem; 1470 VB6 previstas/0 executadas, 0 VAs certificadas.
## Próximo ponto
Desmontar helper de stream 66054389 e caller/flags 66044A97/66044CA4; rastrear estrutura de 66074D25 e decoder 6607CE8E até registro DE; localizar builder real de MethodLinks, ampliar def-use dos 23 comandos por aliases e slots. Preservar fontes funcionais.


**Errata da revisão seguinte:** 66045534 E850EE0000 aponta 66054389, que apenas publica ponteiro e AddRef; 66044389 é construtor distinto. Ver REVISAO_DE_STREAM_ALIASES.md.
