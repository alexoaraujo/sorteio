# Busca de host e publicação de referência no contexto

Base dc1cd54421f804f9802ef2b309bd0e35398c4e6b. Runtime 794c35890febf980e4d86402a72bb58d83139110. Parse de mapeamento PE e recortes binários, interpretação manual x86 e verificação dos rel32; sem execução.

## Busca por GUID e marcador
6606DA5B recebe contexto em ECX, GUID e marcador 20h no caminho tipo 6. Forma endereço contexto+0C4h, chama 6600352C, obtém primeiro item via 6600C152 (contagem +0Ch; vazio retorna 0; caso contrário reseta +8 e lê primeiro item por +4). 6606DA8B compara quatro DWORDs em candidato+84/+88/+8C/+90 com GUID; 6606DAB8 lê byte [vtable+37h] e compara com marcador argumentado. Em divergência avança via 6600C1B1; retorna candidato quando encontra ambos, ou zero. Chamadas 6600355F aparecem nos caminhos de saída. Não nomear mecanismo de proteção sem contrato.

## Registro na estrutura contexto+0C4h
66008A7E recebe contexto e argumento que no caller tipo 6 deriva de entry+74h. 66008A8D forma contexto+0C4h. 66008AB0 chama 66008A3F, que consulta item por igualdade de ponteiro, a partir de índice +8 na estrutura com base +4 e limite +0Ch; no hit escreve índice por out e retorna 1. Caminho de resultado não zero desvia para bloco externo ao recorte. No caminho zero, chama 66008AF9 em 66008AC8 (inclui campos +24h do argumento e contexto) e, se resultado não nulo, chama 6600899A em 66008ADA. A última rotina tem caminho normal de inclusão em array: escreve item e incrementa +0Ch, com caminhos de capacidade/erro separados. Isso delimita uma associação de objetos internos, não identifica a interface DE efetivamente retornada.

## Contexto +EBCh não é owner+1Ch
6606E3BC chama 6606E581 em 6606E3C6. O helper consulta contexto por 66005887 em 6606E58E; se sucesso e campo +EBCh não nulo, salva ponteiro, zera o campo e despacha slot +8 em 6606E5A5. 6606E3BC consulta novamente o mesmo helper de contexto em 6606E517 e publica referência em contexto+EBCh no store 6606E525, no caminho condicionado de sucesso. Trata-se de outro campo/objeto que owner+1Ch do QI delegado em 6604DF52. Não promover a publicação como patch de vtable. O contrato de lifetime integral e a relação com o receptor público do designer não foram demonstrados.

## Resultado
12 assinaturas, 13 chamadas rel32, 6 checks agregados. O caminho alternativo +44h=0, consumidores +4Ch do registro, patch owner+1Ch e bases +6F8/+6FC seguem em aberto. 23 comandos DSX pendentes; sem novo site. 1470 avaliações previstas, nenhuma executada, zero VAs certificadas. Próximo: identificar o produtor dos itens da coleção contexto+0C4h e byte +37h; seguir retorno de 6606E3BC até receptor efetivo e QI; ampliar a análise do consumidor DE sem confundir referências de contexto com vtables públicas.
