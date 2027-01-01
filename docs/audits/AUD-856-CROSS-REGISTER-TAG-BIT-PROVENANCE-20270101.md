# AUD-856 — Proveniência local de bit baixo entre registradores

## Objetivo
Ampliar a AUD-855 para reconhecer um padrão no qual a extração ocorre em um registrador e a normalização do valor de origem ocorre em outro, sem inferir o significado semântico do bit.

## Regra conservadora
O scanner exige, em ordem:
1. `MOV capture_reg, source_reg` dentro da janela anterior;
2. `AND capture_reg, 1`;
3. `AND source_reg, 0xFFFFFFFE` dentro da janela posterior;
4. registra `CALL` em janela posterior à normalização, se houver.

A regra cobre apenas cópia direta explícita. Não tenta resolver aliases transitivos, stack, memória, aritmética, caminhos de controle ou registradores sobrescritos.

## Interpretação
Um candidato demonstra somente a sequência sintática limitada observada. Não prova que a chamada consome o argumento normalizado nem que o bit represente ownership, referência COM, flag de objeto ou qualquer protocolo específico.

## Validação
Testes sintéticos cobrem cópia direta válida, registrador não relacionado, ausência de cópia, cópia fora da janela e ausência de normalização/chamada. A execução sobre o binário real é a autoridade para determinar se a heurística encontra o procedimento de referência; nenhum número mínimo de candidatos é imposto.

## Artefato
`AUD-856-CROSS-REGISTER-TAG-BIT-PROVENANCE.json`

## Limitações
A análise é linear e local. A próxima evolução necessária, caso a regra não reconheça o caso real, será rastreamento de definição/uso com CFG e invalidação de registradores sobrescritos.
