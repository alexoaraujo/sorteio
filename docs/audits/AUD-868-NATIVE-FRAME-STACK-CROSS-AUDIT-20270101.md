# AUD-868 — Correlação cruzada de frame EBP, restauração FS:0 e pilha ESP

## Objetivo
Correlacionar, sem redecodificar ou executar o binário, os resultados estáticos AUD-862, AUD-866 e AUD-867 para a janela nativa `0x4DA960–0x4DA9F0`. O foco é verificar alinhamento de faixa, quantidade de instruções, endereços de retorno, imediato RET, delta ESP pré-retorno e restauração de FS:0.

## Invariantes
- Os três relatórios devem identificar a mesma janela e o mesmo número de instruções.
- Os conjuntos de endereços RET devem coincidir.
- `AUD-862.cleanup_bytes` deve coincidir com `AUD-867.cleanup_immediate` para cada RET.
- O delta ESP pré-RET deve ser zero.
- Cada RET deve ter restauração FS:0 observada pelo AUD-866.
- Não pode haver arestas não resolvidas nos relatórios AUD-866/AUD-867.
- A referência EBP+8 deve estar presente no inventário AUD-862, sem inferência de nome ou tipo.

## Limitações
É uma correlação entre relatórios estáticos, não uma nova prova de execução. Herda as limitações de CFG, chamadas assumidas balanceadas e janela decodificada dos relatórios de origem. Não prova semântica SEH em runtime, não interpreta parâmetros de alto nível e não cobre aliases, exceções, transferências indiretas ou semântica interna de callees.

## Testes
Sete testes sintéticos cobrem sucesso, divergência de faixa, divergência de RET, divergência de cleanup, delta ESP não nulo, edges unresolved e ausência da referência EBP+8.

## Execução integrada
Resultados serão preenchidos após a execução do workflow e inspeção do JSON produzido.
