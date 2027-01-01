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

## Resultado nativo — execução integrada

- Workflow run: 53099522226 — `completed/success`, 104/104 etapas.
- Commit validado: `a3a5351b2ec34615d79049aa5bab544afeefdd03`.
- Artefato: `18385148229`; JSON inspecionado diretamente.
- Janela: `0x4DA960–0x4DA9F0`, 56 instruções.
- Estados alcançáveis: 59.
- RET alcançável: 1, em `0x004DA9E4`.
- ESP delta imediatamente antes de RET: `0`, relativo ao ESP na entrada.
- Imediato codificado em RET: `4`; limpeza total reportada após transferência: 8 bytes (4 do endereço de retorno + 4 do imediato), separada do delta pré-RET.
- Arestas não resolvidas: 0.
- Resultado do modelo: `stack_paths_fully_resolved=true`.

A evidência indica que todos os caminhos modelados convergem para o RET com ESP restaurado ao delta zero. Isso não prova comportamento dinâmico: CALL é assumido balanceado e o scanner não modela exceções, SEH runtime, aliases ou semântica interna de callees. O imediato de RET não foi convertido em nome/quantidade de parâmetros nem em calling convention de alto nível.

## Validação no computador remoto

- Seis testes focados AUD-867 passaram.
- Suíte completa `tools/tests`: 161 testes passaram.
- Build C# Release: aprovado, 0 avisos e 0 erros.
- Harness de contrato C#: aprovado (`PASS: lifecycle dispatch; sp_SORTEIO command, 7 parâmetros, tipos/direções/tamanho e outputs.`).
- Suíte Python de reconstrução: 73 testes passaram com `PYTHONPATH=reconstruction/sorteio_python/src`.
- O primeiro comando Python sem PYTHONPATH produziu falhas de importação; foi corrigido com o caminho do pacote e repetido com sucesso. Não houve alteração de fontes para corrigir esse problema de ambiente.
