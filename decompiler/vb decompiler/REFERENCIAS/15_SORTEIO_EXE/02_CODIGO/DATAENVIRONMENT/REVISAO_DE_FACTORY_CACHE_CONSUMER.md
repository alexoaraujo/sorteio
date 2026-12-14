# Rastreio do cache de descritores e do resolver de MethodLinks

Base 69bbb3596d2cb9633e4f41a317ad85f116067fe4; MSVBVM60.DLL blob 794c35890febf980e4d86402a72bb58d83139110. Desmontagem estática x86, sem execução.

## Lookup/cache 66008097

66008097 lê a entrada [6601A2C0 + index*4] como ponteiro de registro; testa o cache [6610F080 + index*4]. Em cache miss, chama 66008109 com index e registro, recebe o objeto de metadados em EAX e publica o resultado em [6610F080 + index*4]. Se o parâmetro de contexto [EBP+8] é diferente de zero, chama 66008A7E para finalizar/associar o objeto.

66008109 é wrapper de argumentos para 6600811E.

## Inicializador 6600811E e tabela +14 do objeto criado

6600811E aloca objeto de 114h bytes por HeapAlloc (IAT 660010D0), flags 8 (HEAP_ZERO_MEMORY), heap 6610E6C8. Constrói metadados e arrays. Em 660088AA lê [EBX+14h] do NOVO objeto e armazena resultados indexados nessa tabela. Para cada índice chama 66008C0A(EBX,index).

66008C0A lê [object] -> [vtable+20h] -> [table+index*4], verifica o bit correspondente em [object+E8h] e devolve o ponteiro da entrada ou um fallback indexado em 6601A820. Isto é um resolver de entrada de método/MethodLink do objeto em cache.

Importante: o [EBX+14h] observado em 660088AA é o array do objeto recém-alocado; não é o campo +14h dos registros estáticos 6610DCB8/6610DCF8.

## Resultado negativo limitado

No caminho desmontado 66008097 -> 66008109 -> 6600811E -> 66008C0A, não foi demonstrado um load/call dos campos estáticos 6610DCCC ou 6610DD0C. Portanto esse cache/MethodLink resolver não fecha o consumidor do factory 66085131 armazenado nesses campos. O consumidor +14h dos registros continua pendente; não promover 66008C0A como esse consumidor.

## Próximo passo

Seguir os outros consumidores do ponteiro de registro devolvido por [6601A2C0+index*4], em especial caminhos de ativação/instanciação, e provar o call indireto que usa 6610DCCC/6610DD0C. Preservar a distinção entre o array [novo objeto+14h] e o campo do registro estático.
