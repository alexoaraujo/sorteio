# CFG estendido do bloco inicializador +A0h — v76

Data: 2026-12-22  
PR: #22 — Draft

A revisão v76 verifica se o bloco que zera `[ESI+A0h]` em `660331D7` é alcançável a partir do parser `660329D1` ou do destino de ramificação `66032FED). Também rastreia definições de EBX anteriores ao store, referências aos destinos de salto e bytes imediatamente após o RET em `6605B750`.

O resultado distingue alcance de bloco básico de propriedade da função: alcançar `660331D7` a partir de `66032FED` não basta para atribuir o bloco a uma função sem recuperar uma entrada ou uma referência corroborante.
