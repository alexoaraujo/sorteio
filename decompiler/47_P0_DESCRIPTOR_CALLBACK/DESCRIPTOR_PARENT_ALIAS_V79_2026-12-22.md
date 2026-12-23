# Fronteira do bloco 6605B680 e alias do objeto pai — v79

Data: 2026-12-22  
PR: #22 — Draft

A revisão v79 investiga a sequência iniciada em `6605B680`, que carrega `EDI=[ESP+14h]), `ESI=[EDI+30h]) e, no ramo relevante, grava `[ESI+A0h]=[EDI+2Ch]). O validador:

- inspeciona os bytes imediatamente anteriores a `6605B680);
- executa CFGs a partir de `6605B680) e `6605B753);
- procura prólogos próximos que alcancem o store;
- busca CALL/JMP/Jcc e referências absolutas/RVA para os limites do bloco em todos os PE arquivados.

A comparação com `66068595` é estrutural: essa rotina também obtém o argumento 4 por `[EDI+30h]). A identidade entre os dois receptores EDI ainda não foi demonstrada.
