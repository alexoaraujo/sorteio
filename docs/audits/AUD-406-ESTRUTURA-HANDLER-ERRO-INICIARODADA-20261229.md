# AUD-406 — Estrutura do tratamento de erro de IniciaRodada

Data: 2026-12-29  
Branch de auditoria: `docs/aud-242-form-descriptor-20261228`  
Fonte primária: `sorteio/frmSorteioRandomico.frm`, branch `decompiler`, blob `262ced4c82741f9dc902bb685f07bda71fb17119`. Trechos consultados: linhas 2595–2685 e 2650–2715. Análise estática do pseudo-fonte versionado; não é validação dinâmica.

## 1. Entrada no handler

Após o fluxo principal de `IniciaRodada`, o pseudo-fonte marca o handler em `004BC566` (referência de `004BA40E`):
- `004BC575`: atribui `"IniciaRodada"` a `var_4C`.
- `004BC5C2`: chama `Proc_16_0_4D89D0("frmSorteioRandomico")` e compara o retorno com 3.
- Se diferente de 3, testa `var_228`: valor 4 desvia para `004BC758`; valor 5 desvia para `004BC769`; demais valores seguem para `004BC778`.
- Se igual a 3, entra no ramo que consulta/copia estado do objeto `Err`.

Não foi identificado contrato independente de `Proc_16_0_4D89D0`, nem significado semântico de `var_228=4/5`. Portanto, estes valores são registrados como discriminantes de fluxo, não como categorias nomeadas de erro.

## 2. Ramo que consulta Err

No ramo iniciado em `004BC5E8`:
- `004BC5EF`, `004BC647`, `004BC658`: atribuições envolvendo `Err` para temporários/variáveis locais.
- `004BC674`: lê `Err.Number` em `var_130`.
- `004BC679`: copia para `var_138`.
- `004BC6E1`: atribui `var_130` a `Err`.
- `004BC6E6`: lê novamente `Err` para `var_140`.
- `004BC756`: salta para a saída comum `004BC778`.

O trecho não mostra uma leitura explícita de `Err.Description` ou `Err.Source`; não afirmar que esses atributos são apresentados ou registrados. Também não é possível concluir, apenas pelo pseudo-fonte, se as atribuições a `Err` representam limpeza, restauração ou outra operação interna do decompilador/runtime.

## 3. Destinos Resume

- `004BC761`: `Resume(-2)` armazenado em `var_8074`, seguido de salto para `004BC778`.
- `004BC772`: `Resume(-1)` armazenado em `var_8078`, seguido de saída comum.
- `004BC778`: encerra o procedimento.

Os desvios para esses destinos são determinados pelos testes de `var_228` descritos acima. O pseudo-fonte não fornece aqui a semântica operacional completa desses códigos de Resume nem a proveniência de `var_228`; não os converter em rótulos de recuperação, repetição ou encerramento de transação.

## 4. Comparação com o handler de SortearTodasBolas

O procedimento seguinte, `Proc_15_20_4BC830`, tem estrutura análoga:
- handler em `004BCB79`;
- `var_34 = "SortearTodasBolas"` em `004BCB88`;
- chamada de `Proc_16_0_4D89D0("frmSorteioRandomico")` em `004BCBD5`;
- discriminantes `var_118=4` e `var_118=5` desviam para `004BCD56` e `004BCD67`;
- ramo alternativo consulta `Err.Number` em `004BCC7E` e termina em `004BCD76`;
- os destinos de Resume aparecem como `Resume(-2)` em `004BCD5F` e `Resume(-1)` em `004BCD70`.

A repetição estrutural sugere padrão comum de tratamento de erro no código recuperado, mas não estabelece o contrato de `Proc_16_0_4D89D0` nem a equivalência semântica dos valores locais.

## 5. Limites e próximos pontos

1. Identificar a implementação/contrato de `Proc_16_0_4D89D0` e a proveniência de `var_228` em `IniciaRodada`.
2. Seguir os destinos `004BC758` e `004BC769` até seus blocos de instruções originais, para não depender apenas dos rótulos resumidos.
3. Correlacionar o comportamento de `Resume(-2/-1)` com a rotina VB6/runtime sem executar o binário ou a DLL.
4. Manter separados o output ByRef `arg_10` e o retorno do procedimento: este trecho não acrescenta evidência de copyback nem altera as conclusões de AUD-400/403.

## 6. Segurança e escopo

Nenhum executável, DLL ou OCX foi carregado/executado. Nenhuma conexão com banco foi aberta; nenhuma procedure SQL ou DML foi executada. Nenhuma alteração em `main`, merge ou promoção de branch foi realizada. Nenhum código C# ou Python foi alterado nesta etapa.
