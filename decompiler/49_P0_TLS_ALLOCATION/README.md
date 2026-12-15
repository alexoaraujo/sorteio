# TLS: alocação, consumidores e propriedade

Análise estática de CFG, campo +2C, argumentos HeapAlloc e wrappers conhecidos. Candidatos rel32 não são prova de chamador. Sem execução original. Resultados sujeitos a readback CI.


## Alocação TLS — workflow 52 (15/12/2026)

[49615144793](https://github.com/alexoaraujo/sorteio/actions/runs/49615144793) PASS, job 152794903776. HeapAlloc 660037CF: heap [6610E6C8], flags 8, tamanho EC4h; escreve handle em bloco+0, soma 4, escreve ESI em payload+0, zera payload+A8/C4 e publica payload em objeto+2C (660037FA); ramo frio publica zero. Reader 66005887 usa TlsGetValue em 66005890, lê +2C em 6600589E e escreve ponteiro de saída 660058A3. 206 candidatos rel32 ao reader (não todos comprovados). Três alocações de objeto de 104h em startup 66003671, wrapper A 660729EA e B 66072CF3, distintas do bloco EC4h. CFGs initializer 32/33/0, startup 62/67/4, A 70/78/0, B 68/71/1, setter 23/22/0. A chama 660724AD, B chama 660723CA, ambos não confundidos com inicializador de startup. Próximas fronteiras: quatro destinos frios startup 6601E9DB/E2/E9/EA2D, extensão B 66072D88, helpers 660724AD/660723CA/660034EB. Receptor COM e identidade TLS global não provados; 23 DSX pendentes. Artefato 16915787559; readback de logs/metadados, sem reextração ZIP.
