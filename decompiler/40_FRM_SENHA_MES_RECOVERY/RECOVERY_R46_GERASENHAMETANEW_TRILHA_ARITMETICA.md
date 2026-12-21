# Recovery R46 — contrato de entrada e trilha aritmética de GeraSenhaMetaNEW

## 1. Contrato de entrada confirmado

Rotina `GeraSenhaMetaNEW`: endereço `0048DDD0`; recebe a cadeia de 12 caracteres por `arg_C` e retorna a BSTR calculada por `arg_8`.

O procedimento lê, em 1-based:
- posições 1–4: `N`;
- posições 9–10: mês;
- posições 11–12: ano com dois dígitos.

As leituras estão nos blocos:
- `0048DE46–0048DE9E`: mês;
- `0048DEC2–0048DF1A`: ano;
- `0048DF3E–0048DF7B`: `Left$(arg_C,4)`.

Para o conteúdo claro associado ao `ULTIMO` fornecido, a cadeia estrutural é `000101070406`, condicionada à representação BSTR `arg_8="0001"` já descrita em R45.

## 2. Primeira transformação da cadeia

Em `0048E08F–0048E20D`, o código percorre cada caractere da entrada, converte-o numericamente, soma um contador/offset e conserva apenas o último algarismo do resultado (`Right$(...,1)`). O contador auxiliar é atualizado a cada posição e reinicializado no limite 9. O resultado intermediário é copiado de volta para `arg_C` em `0048E214–0048E21D`.

O offset inicial depende do mês lido nas posições 9–10. A seleção é feita por `rtcImmediateIf` em `0048DFBE–0048E01D`; o loop de 12 posições e a atualização do contador estão explicitamente no bloco citado. Não se deve substituir esse comportamento por uma soma simples de N ao mês: há coerção numérica VB6 e truncamento decimal por caractere.

## 3. Verificação Modulo 11

O resultado intermediário de 12 caracteres é passado a `Proc_8_5_48F850` em `0048E263–0048E278`. A rotina percorre os dígitos, usa pesos de 2 a 9 em ciclo, soma os produtos, calcula o resto por 11 e aplica a regra de retorno já documentada em R35/R40. Se o retorno for 1, `GeraSenhaMetaNEW` substitui-o por 2 (`0048E2A7–0048E2BC`).

## 4. Construção das matrizes

A rotina aloca duas matrizes de inteiros (construção em `0048DE15–0048DE31`) e preenche a primeira com os dígitos do texto transformado (`0048E2C9–0048E3F6`). A segunda matriz é preenchida em função do mês, do resultado de Modulo11 e dos parâmetros derivados do comprimento da entrada (`0048E407–0048E867)).

Na etapa seguinte, percorre pares de posições, multiplica os elementos correspondentes das duas matrizes, conserva o último dígito de cada produto e concatena esses dígitos em uma cadeia (`0048E867–0048E9E7)). A cadeia resultante é então consumida em pares; os dois caracteres de cada par são convertidos numericamente, somados e reduzidos ao último dígito. A acumulação final é formada nos blocos `0048EA07–0048F0F0).

## 5. Retorno e limite da reconstrução

Em `0048F0F7–0048F116`, a BSTR final é copiada para o Variant de retorno; o caminho de saída efetivo passa por `0048F45F–0048F495`. O algoritmo geral está mapeado, mas a reprodução byte a byte ainda exige fechar:
- a ordem e os limites exatos das duas matrizes (incluindo os valores estáticos que definem a dimensão);
- todas as escolhas de `rtcImmediateIf` e coerções numéricas de cada posição;
- o arredondamento de `__vbaFpI2`/ `__vbaFPInt` em cada ponto de conversão;
- o BSTR efetivo de `arg_8` no caller e a data SQL efetiva para uma execução histórica.

Não há senha final calculada nem teste de igualdade contra uma senha digitada. Os números intermediários mencionados em relatórios anteriores são verificações isoladas, não validação integral do gerador.

## 6. Próxima prova necessária

Para fechar o resultado concreto, é necessário obter o valor textual real passado como `arg_8` pelo Recordset e a data retornada por `SELECT getDate()` na execução que originou o `ULTIMO`. Sem esses dois valores e sem uma implementação de referência que replique as coerções VB6, um valor de senha seria especulativo.
