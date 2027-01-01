# AUD-862 — Inventário de frame EBP e epílogo do procedimento

## Objetivo
Inventariar referências positivas/negativas a EBP, sequência PUSH/POP e instrução RET em um intervalo de procedimento previamente correlacionado.

## Escopo inicial
O intervalo candidato para cmdImprimir_Click foi documentado anteriormente como 0x4DA960 até 0x4DA9F0. O scanner recebe limites explícitos, não os deduz nem os trata como verdadeiros sem a correlação anterior.

## Interpretação
Offsets positivos de EBP são reportados como referências ao frame de entrada. Offsets negativos são slots locais/salvos sem distinção semântica. RET imediato é registrado como número de bytes de limpeza de stack codificado.

## Limitações
Não identifica nomes/tipos de parâmetros, lifetime de locais, calling convention formal ou tipos VB6. A faixa deve ser validada independentemente. PUSH/POP são listados em ordem, sem reconstrução path-sensitive do ESP.

## Resultado nativo
Workflow integrado 53088210784: sucesso, 92/92 etapas. Artefato 18381655422 inspecionado. No intervalo 0x4DA960–0x4DA9F0 foram decodificadas 56 instruções. O scanner identificou referências a [EBP+0x8], [EBP-0x4], [EBP-0x8], [EBP-0xC] e [EBP-0x14], além de PUSH/POP dos registradores EBP, EBX, ESI e EDI. O retorno em 004DA9E4 é RET 0x4, registrando quatro bytes de limpeza codificados. Isso não nomeia o argumento nem determina a convenção de chamada de alto nível.
