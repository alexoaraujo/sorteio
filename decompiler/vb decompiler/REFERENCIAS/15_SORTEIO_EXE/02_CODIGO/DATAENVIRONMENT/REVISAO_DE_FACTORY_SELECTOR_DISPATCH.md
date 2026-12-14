# Dispatcher e fábrica dos registros 6610DCB8/6610DCF8

Base c550c2f89f5906c6111bbd6db62ba6a52ed437a7; runtime blob 794c35890febf980e4d86402a72bb58d83139110. Desmontagem x86 estática com GNU objdump.

## Pares de ponteiros nos registros

- 6610DCB8 +10h (6610DCC8) = 6608526D; +14h (6610DCCC) = 66085131.
- 6610DCF8 +10h (6610DD08) = 6608526D; +14h (6610DD0C) = 66085131.

Os dois registros contêm o mesmo par dispatcher/factory. Isso confirma os valores e offsets no .data, mas não identifica o consumidor que carrega e invoca +14h.

## 6608526D — dispatcher

Intervalo [6608526D,66085787), 1306 bytes; 395 instruções, 110 branches, 34 calls, RET 14h (cinco argumentos). Arg1 em [EBP+8] é o objeto; selector em [EBP+10h]; argumentos adicionais em +0Ch/+14h/+18h. Lê objeto+0D0h e flags/estado em +70h,+7Ch,+E8h. Faz despacho por seletores, incluindo 0100h, 0201h, 0202h, 0204h, 0205h, 0400h, 1000h e família 100Dh..1023h. Caminhos comuns encaminham para 6605D24D; outros usam 66084B25, 6605EA3E e helpers auxiliares. A lista é de valores observados no corpo, não nomes funcionais finais.

## 66085131 — factory

Intervalo [66085131,6608517D), 76 bytes; 27 instruções, 5 branches, 2 calls, RET 0Ch. Usa HeapAlloc em IAT 660010D0 com heap 6610E6C8, flags 8 (HEAP_ZERO_MEMORY) e tamanho F8h. Em sucesso grava o ponteiro base, ajusta ECX para base+4 e chama 660850C6 com os argumentos do chamador; publica o ponteiro resultante no out parameter. Falha de alocação retorna 8007000Eh. O nome factory deriva do contrato estrutural (alocação + inicialização + out), sem identidade nominal da classe.

## Conclusão e pendência

6608526D é o dispatcher armazenado em +10h; 66085131 é a rotina factory armazenada em +14h. O corpo desmontado de 6608526D não contém chamada direta para 66085131 nem prova o consumidor do campo +14h. Não declarar o consumidor resolvido. Próxima análise: rastrear o ponteiro do registro desde o type-table/cache até o call indireto do factory, com prova de def-use e receptor. O consumidor +14h de ambos os registros permanece PENDENTE.
