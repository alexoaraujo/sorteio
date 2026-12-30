# AUD-519 — Localização dos dois RVAs indisponíveis nos shards históricos

Data: 2026-12-30
Branch de auditoria: docs/aud-242-form-descriptor-20261228
Run histórico: 49293726999
Commit analisado: d23aaa6d54d61f6251a31ac4d05388aa43e60f63

## Objetivo

Localizar nos artefatos preservados os dois registros classificados como unavailable no relatório final, sem repetir a execução do Ghidra.

## Evidência consultada

- Os 16 artefatos shard referenciados em prior-artifacts.json foram baixados como ZIPs e inspecionados como dados.
- Todos os manifests dos shards inspecionados identificam o commit histórico d23aaa6d54d61f6251a31ac4d05388aa43e60f63.
- O relatório final AUD-518 registra 4.793 funções: 4.791 candidate e 2 unavailable.
- Script de exportação histórica: decompiler/18_MSVBVM60_RECOVERY/RuntimeShard.java, blob d5031d086ab01626c04c2b3dac8f9d6ce7a6f7c8.

## Registros encontrados

| RVA | Status | Shard |
|---|---|---:|
| 103c99 | unavailable | 12 |
| fd05d | unavailable | 0 |

Os outros 14 shards examinados não apresentam registros com status diferente de candidate. Cada shard tem marcador complete.txt com o índice esperado e 299 ou 300 linhas de função.

## Comportamento do exportador

RuntimeShard.java atribui inicialmente `budget_exhausted`. Quando o relógio ainda está dentro do prazo de 120 segundos, chama `decompileFunction(fn, 3, monitor)`. O status é definido como:
- `candidate` quando `decompileCompleted()` é verdadeiro e `getDecompiledFunction()` não é nulo;
- `unavailable` nos demais casos.

O script grava pseudocódigo apenas para candidate. Para unavailable, não grava mensagem de erro, código de retorno, exceção nem diagnóstico específico.

## Observações por RVA

- 103c99: o shard 12 contém um registro de fluxo com origem 103ca2, tipo UNCONDITIONAL_JUMP e destino fd06c. A linha de função marca 103c99 como unavailable. O log de exportação não contém uma mensagem específica associada a esse RVA.
- fd05d: o shard 0 contém múltiplos registros de fluxo, incluindo saltos condicionais, chamadas e fluxos computados. A linha de função marca fd05d como unavailable. O log de exportação não contém uma mensagem específica associada a esse RVA.

Esses registros de fluxo não permitem concluir a causa da falha do decompilador. Também não demonstram que os endereços sejam inválidos, código morto ou callbacks.

## Causa demonstrada e lacuna remanescente

Está demonstrado que ambos os RVAs foram classificados como unavailable porque o resultado de `decompileFunction(fn, 3, monitor)` não satisfez a condição de conclusão com função decompilada não nula. Não está demonstrado se a causa foi timeout individual de três segundos, erro interno do decompilador, função/entrada incomum ou outra condição.

O timeout global da análise é uma condição separada registrada em analysis-status.txt. Não atribuir automaticamente esse timeout global a cada uma das duas funções.

## Próximas ações seguras

1. Cruzar 103c99 e fd05d com o projeto/inventários históricos e referências estáticas já preservadas.
2. Se a API de dados do projeto Ghidra permitir inspeção offline de metadados sem executar o binário, considerar essa inspeção somente após definir procedimento e proveniência.
3. Em futura extração autorizada, registrar por função o resultado de decompileCompleted(), getErrorMessage(), duração e exceção, sem substituir os resultados históricos.
4. Manter ambos os endereços como unavailable/HOLD até evidência adicional.

## Limites

- Os artefatos ZIP foram lidos como dados; nenhum pseudocódigo foi executado.
- Nenhum workflow foi disparado ou repetido.
- Nenhum Ghidra, PE, DLL, OCX ou ActiveX foi executado/carregado nesta auditoria.
- Nenhum banco de dados foi acessado.
- Nenhum código funcional VB6, C# ou Python foi alterado.
- Nenhuma escrita foi feita em `decompiler` ou `main`.

## Conclusão

Os dois RVAs indisponíveis são 103c99 e fd05d, nos shards 12 e 0. A condição de classificação no exportador é conhecida, mas a causa individual não foi registrada. Os dados permanecem parciais e não certificados como equivalentes ao código original.
