# Referências entre módulos e origem de ESI/EDI — v78

Data: 2026-12-22  
PR: #22 — Draft

A revisão v78 amplia a busca de referências para todos os PE arquivados em `decompiler/sorteio_original` (EXE, DLL e OCX). Para os endereços candidatos do bloco `6605B700..6605B78C` e do bloco de inicialização `66032FED..660331D7`, procura:

- referências absolutas de ponteiro;
- referências em forma de RVA relativa à base `0x66000000`;
- CALL/JMP/Jcc diretos em seções executáveis.

Também registra bytes anteriores a `6605B700` e CFGs até o store `6605B78C`, para localizar a origem de ESI e EDI. A ausência de referências estáticas não exclui ponteiros calculados em runtime.
