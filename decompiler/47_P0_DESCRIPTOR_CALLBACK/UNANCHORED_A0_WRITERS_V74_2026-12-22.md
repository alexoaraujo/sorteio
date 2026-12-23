# Resolução dos escritores +A0h sem prólogo local — v74

Data: 2026-12-22  
PR: #22 — Draft

A revisão v74 investiga os três candidatos que permaneceram sem função proprietária em v70/v71:

- `66021582`
- `660331D7`
- `6605B78C`

Para cada endereço, o validador:
1. amplia a busca de prólogos para 0x10000 bytes;
2. testa CFGs limitados até a instrução candidata;
3. coleta chamadas diretas e referências absolutas ao endereço;
4. preserva a janela de bytes para análise de fronteira de instrução.

O objetivo é determinar se `660331D7` pertence a uma rotina de inicialização próxima do parser `660329D1), ou se é apenas uma coincidência da varredura linear. A mesma cautela vale para os outros dois candidatos.
