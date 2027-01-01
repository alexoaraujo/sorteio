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

Workflow GitHub Actions `53101041401`: `completed/success`, 106/106 etapas, commit `86a08afc03767f19c032553a9ba05a047dc41d48`, artefato `18385972580`.

O JSON `AUD-868-NATIVE-FRAME-STACK-CROSS-AUDIT.json` foi inspecionado diretamente no artefato. Resultado: `CROSS_AUDIT_CORRELATION_COMPLETED`, 56 instruções, um RET alcançável em `0x004DA9E4`, cleanup de 4 bytes coincidente entre AUD-862 e AUD-867, ESP pré-RET igual a zero, referência EBP+8 presente, zero arestas não resolvidas em AUD-866/AUD-867 e zero erros.

A primeira tentativa de integração (run `53100795737`) falhou devido à representação diferente do VA nos relatórios de entrada (com e sem prefixo `0x`). A normalização hexadecimal foi adicionada e coberta por teste; a execução final passou. O teste sintético agora inclui deliberadamente formatos mistos para impedir regressão.

A conclusão é estritamente estática e limitada às hipóteses listadas acima; não prova execução dinâmica nem semântica SEH em runtime.
