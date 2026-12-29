# AUD-395 — Callers de IniciaRodada e proveniência observável de arg_C

Data: 2026-12-29  
Branch: `docs/aud-242-form-descriptor-20261228`

## Escopo

Continuação do AUD-394. Cruzamento da tabela de chamadas prioritárias com a revisão MethodLink/runtime e o módulo de projeção dos contratos. A análise é estática e limitada aos callsites documentados.

## Evidência de callsites

Fonte: `decompiler/15_SORTEIO_EXE/03_CONTRATOS/FORM_SLOT_CALLS_PRIORITARIOS.csv`, corroborada por `REVISAO_METHODLINKS_RUNTIME.md` e `basMethodLinksRecuperados.bas`.

| Caller | Call VA | Destino | arg_C | Saída | Continuação local |
|---|---:|---|---|---|---|
| `cmdPlay_Click` (004B2610) | 004B35C3 | IniciaRodada (004BA3C0) | `var_24` por referência | `var_168` | testa saída; não-zero → 004B35D8 |
| `tmrIniSorteio_Timer` (004B8C80) | 004B959A | IniciaRodada | constante zero por referência | `var_F8` | testa saída; não-zero → 004B95BB |
| `tmrSorteio_Timer` (004B9E10) | 004B9F7B | IniciaRodada | constante zero por referência | `var_C4` | não há teste local da saída antes de 004B9FB9 |
| `FinalizarRodada` (004D1D50) | 004D348C | IniciaRodada | constante zero por referência | `var_13C` | testa saída; não-zero → 004D34D9 |

O timer de início também chama `ProcessaPreReserva` em 004B95BB, após a continuação condicional indicada acima. O caminho do timer de sorteio é distinto: a documentação registra que a saída `var_C4` não é testada localmente antes de 004B9FB9. Não se deve propagar para esse callsite a regra dos outros três.

## O que é possível afirmar sobre arg_C

1. Três dos quatro callsites documentados passam zero como primeiro argumento por referência: timer de início, timer de sorteio e finalização.
2. O callsite de `cmdPlay_Click` passa o endereço de `var_24`, não uma constante literal.
3. O valor anterior de `var_24` e sua atribuição imediatamente anterior ao callsite 004B35C3 não estão demonstrados pelos artefatos consultados nesta execução. Logo, não é possível atribuir a esse argumento semântica de confirmação, autorização ou estado da venda.
4. A ABI do MethodLink continua: `Me + arg_C Word ByRef + arg_10 ponteiro para saída Word`, `RET 0Ch`.
5. A saída é escrita por referência; EAX zerado no epílogo não é o resultado lógico.
6. O comportamento de `IniciaRodada` tem exceções/caminhos ainda não modelados: valor inicial -1, ramo de falha explícita que zera a saída e caminho de saída antecipada em que ela permanece -1.

## Implicação para a reconstrução C# e Python

Não colapsar `IniciaRodada` em uma função booleana simplificada sem representar:
- argumento de entrada ByRef separado do argumento de saída ByRef;
- valor de saída Word de 16 bits;
- distinção entre os callsites que testam a saída e o callsite 004B9F7B que não a testa localmente;
- caminhos de saída antecipada e de falha;
- efeitos indiretos/COM ainda sem contrato.

A implementação pode encapsular o fluxo em tipos mais seguros, mas deve preservar essas diferenças observadas e marcar os comportamentos desconhecidos. Não inferir que `var_24` de `cmdPlay_Click` equivale ao argumento de interrupção/reinício visto em outra rotina apenas por reutilizar o mesmo nome de variável local em contextos distintos.

## Próximo passo

A próxima análise deve seguir o bloco de atribuição e todos os usos de `var_24` dentro de `cmdPlay_Click` antes de 004B35C3, além de identificar o caller/evento de `IniciaRodada` em cada um dos demais contextos. Só então será possível determinar a proveniência semântica do argumento não constante.

## Segurança e limites

Nenhum executável ou runtime foi iniciado. Nenhum banco ou SQL foi acessado. Nenhum arquivo em `main` foi alterado; não houve merge ou promoção. Os resultados descrevem o contrato estático, não execução bem-sucedida de rotinas ou operações de banco.
