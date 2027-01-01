# AUD-867 — Rastreamento ESP/EBP por caminho de execução

## Objetivo
Quantificar deltas de ESP relativos à entrada da rotina em `0x4DA960–0x4DA9F0`, correlacionando operações de pilha e retornos sem inferir parâmetros de alto nível.

## Método
O scanner acompanha estados `(VA, ESP_delta, EBP_delta)` sobre CFG limitado, segue branches diretos e fallthrough, registra cada RET e separa o delta pré-RET da limpeza codificada no imediato de RET. Modela PUSH/POP como 4 bytes para x86 32-bit, ADD/SUB ESP imediato, MOV EBP,ESP, MOV ESP,EBP e LEAVE. CALL é assumido balanceado ao retornar.

## Interpretação
Os deltas são relativos ao ESP na entrada da rotina. `RET imm` registra separadamente o consumo do endereço de retorno (4 bytes) e o imediato; isso não permite, por si só, nomear parâmetros nem inferir uma convenção de chamada de alto nível.

## Limitações
Branches indiretos/externos, fallthrough fora da janela, writes ESP não reconhecidos e restauração ESP via EBP desconhecido são unresolved. Não modela callee internals, exceções, SEH runtime, aliases, alinhamento dinâmico nem caminhos não retornantes. Qualquer edge unresolved impede conclusão completa.

## Testes sintéticos
Seis casos cobrem prólogo/epílogo equilibrado, restauração via frame pointer, branches com stack delta, ramo desequilibrado, EBP desconhecido e destino externo.

## Evidência nativa
O workflow produzirá `AUD-867-ESP-EBP-STACK-PATH.json`. Resultados serão preenchidos após execução e inspeção do artefato integrado.
