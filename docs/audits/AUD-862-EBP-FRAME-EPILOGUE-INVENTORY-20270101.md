# AUD-862 — Inventário de frame EBP e epílogo do procedimento

## Objetivo
Inventariar referências positivas/negativas a EBP, sequência PUSH/POP e instrução RET em um intervalo de procedimento previamente correlacionado.

## Escopo inicial
O intervalo candidato para cmdImprimir_Click foi documentado anteriormente como 0x4DA960 até 0x4DA9F0. O scanner recebe limites explícitos, não os deduz nem os trata como verdadeiros sem a correlação anterior.

## Interpretação
Offsets positivos de EBP são reportados como referências ao frame de entrada. Offsets negativos são slots locais/salvos sem distinção semântica. RET imediato é registrado como número de bytes de limpeza de stack codificado.

## Limitações
Não identifica nomes/tipos de parâmetros, lifetime de locais, calling convention formal ou tipos VB6. A faixa deve ser validada independentemente. PUSH/POP são listados em ordem, sem reconstrução path-sensitive do ESP.
