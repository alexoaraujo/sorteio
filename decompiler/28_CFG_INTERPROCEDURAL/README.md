# P0 — CFG e construtor do leitor
Fonte: checkpoint reader_constructor (run 49341304315, artifact 16784521724). Bytes completos extraídos diretamente do PE pelo GitHub, mapeamento VA/RVA e desmontagem GNU objdump. body_lock fixa cinco recortes, com revalidação CI.

## Corpos recuperados
- 660693AC–660693F8: CALL 66033014; instala oito tabelas; EAX=ESI; RET 8.
- 660850C6–66085119: CALL 660693AC; substitui oito tabelas; CALL 66085060; EAX=ESI; RET 8.
- 66085131–6608517C: solicita F8h bytes pelo import 660010D0, flags 8, heap 6610E6C8; guarda heap na base, soma 4; chama construtor; em sucesso MOV [ECX],EAX em 66085177, terceiro argumento de saída; EAX=0; em falha 8007000E; RET 0Ch. Ownership e consumidores não provados.
- 66033014: inicializador inferior, campos +28 e +30 recebem os dois parâmetros da pilha; instala tabelas intermediárias.
- 66085060: inicializa flag +26h, campos D0h..F0h, chama 66084BEE; cadeia de leituras [obj+30h] -> +58h -> +7Ch e store [ponteiro obj+ D0h]+D0h. Ver bytes, não assumir tipos definitivos.

| offset | base 660693AC | derivado 660850C6 |
|---|---|---|
| 00 | 66029910 | 6602AE88 |
| 04 | 66029900 | 6602AE78 |
| 0C | 660298F0 | 6602AE68 |
| 10 | 660298E0 | 6602AE58 |
| 14 | 660298C8 | 6602AE40 |
| 18 | 660298B0 | 6602AE28 |
| 1C | 660298A0 | 6602AE18 |
| 20 | 66029890 | 6602AE08 |

## Limites
CFG worklist com junção de constantes/símbolos iguais, janelas de 2 KiB, 1800 passos, até 800 entradas por PE. Mantém slots de pilha exatos, invalida memória em chamadas e assume registradores não voláteis convencionais apenas como hipótese. Resumos de chamadas diretas dos construtores (EAX=ECX, RET 8) e fábrica (saída arg3 em sucesso, RET 0Ch); não propaga resultado de fábrica incondicionalmente. Classifica os 250 sites +14h, inclui não cobertos; examina designer, IStream, descritores e DISPIDs. Células estáticas são apenas hints, não memória runtime. Não é análise interprocedural integral nem prova de aliases/alcance. 23 DSX pendentes. Validar CI antes de usar novas métricas. Marcador local, sem alterar históricos, binários ou VB6 funcional.

## Revisão após primeiro CI
Run 49343673962 PASS de execução, 333 entradas CFG, 234/250 sites +14h cobertos, 16 sem cobertura; 24 referências candidatas; 3 contextos stream. Falha de cobertura DSX: 0/32 controles pela entrada de função. Não interpretar zero candidatos como ausência. Correção: raízes relativas de pilha após CALL desconhecido, invalidação de writes parciais e aliases, controle ancorado obrigatório separado do controle global, observações de registradores separadas de argumentos. Validação nova necessária. A célula estática indexada permanece hint, nunca valor runtime comprovado.

660851EF corpo integral: seletor 2Dh em 66085219 chama 66074B39, se não zero chama 660516EB em 66085223; seletor 44h chama 66084D9A; outro seletor chama 6603488A. Isso corrobora compatibilidade do seletor 2Dh, não a identidade do receptor de 6606D4F3.
