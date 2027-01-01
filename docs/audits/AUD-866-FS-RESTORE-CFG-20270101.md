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

## Resultado nativo — execução integrada

- Workflow run: 53096594243 — `completed/success`, 101/101 etapas.
- Commit validado pelo run: `ce6f88e6408f4674da38b2d14315ebdf476afb6a`.
- Artefato: `18383159815`.
- Intervalo: `0x4DA960–0x4DA9F0`, 56 instruções.
- Entrada: `0x004DA960`; estados de instrução alcançados: 47.
- Restauração exata encontrada: `0x004DA9D9`.
- Retornos alcançáveis: 1, em `0x004DA9E4`.
- Retornos alcançáveis antes da restauração: 0.
- Arestas não resolvidas: 0.
- Resultado: `all_reachable_returns_restore=true`.

A inspeção direta do JSON confirma que, no grafo limitado construído a partir dos saltos diretos e fallthroughs decodificados, o único RET alcançável é precedido pela instrução de restauração de FS:0. A conclusão é restrita à janela e às regras de modelagem declaradas; chamadas são tratadas como retornando, e exceções, saltos indiretos, efeitos externos e semântica de SEH em runtime não são simulados.

## Validação cruzada dos projetos

A execução integrada também passou pelos testes de contrato C# e pela suíte Python de reconstrução. No computador remoto, os seis testes focados AUD-866 passaram; a suíte `tools/tests` passou com 155 testes e a suíte `reconstruction/sorteio_python/tests` passou com 73 testes. O conteúdo local não versionado existente em `reconstruction/sorteio_vb6` e `reconstruction/gerencial` foi preservado, sem limpeza destrutiva; apenas caches temporários de Python foram removidos.
