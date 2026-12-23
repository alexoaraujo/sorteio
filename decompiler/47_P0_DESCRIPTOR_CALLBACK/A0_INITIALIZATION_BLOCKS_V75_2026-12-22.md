# Inspeção dos blocos candidatos de inicialização +A0h — v75

Data: 2026-12-22  
PR: #22 — Draft

A revisão v75 aprofunda as três regiões deixadas em aberto por v74. Em particular, examina a sequência em torno de `660331D7` para determinar se o registrador EBX é zerado antes da gravação em `[ESI+A0h]), e se a sequência pertence a um bloco de inicialização reconhecível.

Também preserva janelas de instruções em torno de `66021582` e `6605B78C), prólogos próximos, call xrefs e referências absolutas. As janelas lineares são evidência de bytes decodificados, não substituem a validação de limites de função.
