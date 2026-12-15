# Fronteiras TLS P0

Auditoria estática dos destinos 6601E684 e 6600377F a partir das arestas conhecidas do workflow 49. CFG limitado e chamadas importadas; não afirma fechamento de corpo quando há stops, nem prova de runtime. Nenhuma execução original. Resultado CI pendente de readback.


## Fronteiras TLS — workflow 51 (15/12/2026)

[49614110211](https://github.com/alexoaraujo/sorteio/actions/runs/49614110211) PASS, job 152791166479: 6601E684 `xor eax,eax`; 6601E686 `jmp 660037FA`, convergindo para escrita `[ESI+2C]` com zero. Inicializador 660037A6: 32 instruções / 33 arestas / 0 stops. Callee 6600377F: 12/12/1, ramo frio 6601B84E pendente, chamada 66002E3D em 66003791, escrita da tabela 66019508 em 6600379A. Sem prova de receptor efetivo ou equivalência. 23 DSX pendentes. Próxima revisão: ampliar 6601B84E e analisar 66002E3D, mantendo fronteiras explícitas. Readback de logs, sem reextração independente do ZIP.


## Fronteiras TLS — workflow 51 revisão 2 (15/12/2026)

[49614328951](https://github.com/alexoaraujo/sorteio/actions/runs/49614328951) PASS, job 152791942446. 6600377F CFG ampliado 14 instruções / 14 arestas / 0 stops; ramo frio 6601B84E escreve tabela 660289B8 em [ESI+4], retorna por JMP 6601B855 -> 6600378D. Helper 66002E3D 7/7/0, retorno 66002E57 `ret 4`; ECX -> EAX, escrita condicional 66019368 em +4 quando argumento não zero, zera +8 e instala 66019340 em +0. Chamada observada 66003791 precedida por push 0; portanto escrita condicional do helper não ocorre nessa chamada. Inicializador 660037A6 mantém 32/33/0. Fechamento estrutural dos destinos, não certificação de valor em runtime. Próxima fronteira: consumidores da alocação HeapAlloc e campo +2C, chamadores 66093AB4/66072E1C e identidade do receptor; MethodLinks, IStream e 23 DSX pendentes. Artefato 16913713971; ZIP não reextraído independentemente.
