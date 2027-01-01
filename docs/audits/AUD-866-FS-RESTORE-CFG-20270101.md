# AUD-866 — CFG limitado: restauração de FS:0 antes de RET

## Objetivo
Verificar se todos os retornos alcançáveis por fluxo de controle direto, dentro de `0x4DA960–0x4DA9F0`, são precedidos pela restauração selecionada de `FS:0` em `0x004DA9D9`.

## Método
O scanner cria um grafo em nível de instrução para saltos condicionais e incondicionais diretos, além de fallthrough sequencial. Explora estados `(endereço, restauração já observada)` desde a entrada do intervalo. Retornos são classificados conforme a restauração tenha ocorrido em todos os estados que chegam a cada RET.

## Limitações
Saltos indiretos e destinos fora do intervalo permanecem não resolvidos e impedem conclusão completa. Chamadas são modeladas como retornando à instrução seguinte; exceções, callees não retornantes, aliases de memória e semântica SEH em runtime não são modelados. Uma conclusão positiva vale apenas para o grafo direto e o intervalo especificados.

## Testes
Seis testes sintéticos cobrem caminhos diretos convergentes, caminho condicional que ignora a restauração, destinos externos, saltos indiretos, restauração ausente e limites de intervalo.

## Evidência nativa
O workflow produzirá `AUD-866-FS-RESTORE-CFG.json`. Registrar resultados somente após inspeção do artefato integrado.
