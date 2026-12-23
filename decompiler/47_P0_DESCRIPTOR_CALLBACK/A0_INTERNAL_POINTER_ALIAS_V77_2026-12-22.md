# Alias interno +A0h/+A4h e referências de ramificação — v77

Data: 2026-12-22  
PR: #22 — Draft

A revisão v77 verifica a hipótese derivada de v76: no ramo que chega a `6605B78C), `ECX` foi definido por `LEA ECX,[ESI+A4h]` em `6605B763), e o store `MOV [ESI+A0h],ECX` cria o alias `[ESI+A0h] = ESI+A4h).

O validador percorre referências de CALL/JMP/Jcc para os destinos relevantes e executa CFGs a partir de `6605B700), `6605B753) e `6605B75D). O alias só será considerado relacionado ao descritor se a origem de ESI for ligada ao argumento 4 de `66032196).
