# Wrappers do parser DE e ramo original de registro tipo 6

Base 5a90a51d0ce2606055323d300408918b93dfb85f. Runtime 794c35890febf980e4d86402a72bb58d83139110, PE 5019e05de395fb5f3878bb2cc6ec959b7fc03f49. Leitura direta de blobs, parse PE32 e cálculo rel32; interpretação manual, sem decoder independente ou execução.

## Três caminhos para 6606E2DF
Varredura bruta de E8/rel32 na seção .text encontrou três candidatos; todos foram conferidos nos recortes de funções. 66090EDC -> 6606E156 -> 6606E2DF; 66090F0F -> 6606E1E4 -> 6606E2DF; 66090F2C -> 6606E262 -> 6606E2DF. Células das tabelas 6602C120, 6602C104 e 6602C108 apontam para os wrappers respectivos. Wrappers carregam [this-144h] ou [this-148h], depois [obj+7Ch] em ECX para chamada. Não atribuir IID/nome público apenas por tabela; scan bruto não exclui dispatch indireto ou outras seções.

As três rotinas testam campo +2Ch do objeto e chamam parser quando ainda zero. O parser seta +2Ch=1, lê bloco [obj+20h], testa +44h; zero retorna 0 antes de ler +40/+48. Os wrappers seguem seus caminhos de consulta das estruturas internas ou retornos de erro; não há prova de comando DSX nesses sites. No registro original 0040D8FC +44h=0; não presumir que outra instância ou bloco modificado também terá zero.

## Ramo de registro original tipo 6
A normalização para classe de fábrica 7 não muda o nibble de tipo do registro original. Tabela de saltos de 6606DF91 em 6606E0F9, entrada 6 -> 6606E054. Lê contexto [EBX+10h], entry=[EBX+18h]; prepara LEA EAX,[EBP+30h] (GUID CLSID DE no registro), PUSH 20h, PUSH EAX, CALL 6606DA5B em 6606E060. O helper percorre estrutura via contexto+0C4h, compara quatro DWORDs em candidato+84/+88/+8C/+90 com GUID argumentado e testa byte [vtable+37h]. Identidade concreta do resultado não resolvida. 6606E065..6606E072 prepara bits de flags e grava retorno em entry+74h. Depois há CALL 66008A7E em 6606E088 com [entry+74h]. O caminho 6606E3BC chamado em 66068F65 lê [this+18h], [entry+74h], [obj+4h] e testa zero antes de chamadas posteriores. Isso localiza uma cadeia alternativa de metadados de host; não prova que seja consumidor DSX +40/+48/+4Ch, nem destino efetivo do QI delegado.
## Limites
12 assinaturas, 9 edges, 3 células de wrappers, 9 checks agregados. Nenhum novo site DSX; 23 pendentes, +6F8/+6FC candidatos, 1470 avaliações previstas, zero executadas, 0 certificadas. Próximo: 66008A7E e a lista/objeto retornado por 6606DA5B, seguir os stores de entry+74h, identificar o objeto público e consumer alternativo para +44=0; QI owner+1Ch, +4Ch do registro e MethodLinks ainda não resolvidos.
