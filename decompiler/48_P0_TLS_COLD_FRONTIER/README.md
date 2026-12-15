# Fronteiras TLS P0

Auditoria estática dos destinos 6601E684 e 6600377F a partir das arestas conhecidas do workflow 49. CFG limitado e chamadas importadas; não afirma fechamento de corpo quando há stops, nem prova de runtime. Nenhuma execução original. Resultado CI pendente de readback.


## Fronteiras TLS — workflow 51 (15/12/2026)

[49614110211](https://github.com/alexoaraujo/sorteio/actions/runs/49614110211) PASS, job 152791166479: 6601E684 `xor eax,eax`; 6601E686 `jmp 660037FA`, convergindo para escrita `[ESI+2C]` com zero. Inicializador 660037A6: 32 instruções / 33 arestas / 0 stops. Callee 6600377F: 12/12/1, ramo frio 6601B84E pendente, chamada 66002E3D em 66003791, escrita da tabela 66019508 em 6600379A. Sem prova de receptor efetivo ou equivalência. 23 DSX pendentes. Próxima revisão: ampliar 6601B84E e analisar 66002E3D, mantendo fronteiras explícitas. Readback de logs, sem reextração independente do ZIP.
