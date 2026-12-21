# Recovery R40 — data mensal codificada nos dois últimos segmentos de ULTIMO

## 1. Extração e montagem da data

Em `Proc_8_0` (`00489B40`), o código recupera o campo `ULTIMO` e, no ramo de leitura de seu conteúdo, executa:

- `0048A5D0–0048A5F1`: `rtcMidCharVar` extrai dois caracteres a partir da posição 11 do valor persistido.
- `0048A60B–0048A61D`: move o outro trecho BSTR para uma variável temporária.
- `0048A637–0048A649`: move o trecho extraído da posição 11 para outra BSTR.
- `0048A64F–0048A65F`: concatena o literal `"01/"` com o trecho transformado por XOR.
- `0048A681–0048A692`: acrescenta `"/"`.
- `0048A698–0048A6A4`: transforma o trecho de posição 11 com `LANTAS`.
- `0048A6B4–0048A6C7`: concatena o resultado.
- `0048A6C7`: chama `__vbaDateStr`.
- `0048A6CD`: armazena o DATE resultante em `var_2C`.

A sequência confirma a composição `01/` + mês decifrado + `/` + ano decifrado. O valor é convertido em DATE pelo runtime VB6, portanto a interpretação do texto depende das regras regionais de data do ambiente que executa o programa.

## 2. Aplicação ao ULTIMO informado

O valor fornecido é:

```
|q~e|p~c|u|w
```

A transformação XOR segmentada com `LANTAS` já demonstrada em R35 produz:

| Segmento | Texto cifrado | Texto recuperado |
|---|---|---|
| 1 | `|q~e` | `0001` |
| 2 | `|p~c` | `0107` |
| 3 | `|u` | `04` |
| 4 | `|w` | `06` |

Logo, os dois últimos componentes usados na montagem da data são `04` e `06`, e a string construída é:

```
01/04/06
```

Em uma configuração regional dia/mês/ano, isso representa 1º de abril de 2006. O código chama `__vbaDateStr`; sem a configuração regional histórica do processo, a representação textual é certa, mas não se deve declarar a interpretação regional como fato independente.

## 3. Comparação com a data do SQL Server

Depois de montar `var_2C`, o fluxo compara seus componentes com os da DATE recebida em `arg_10`:

- `0048C2B1`: mês da DATE `arg_10`.
- `0048C2D5`: mês da DATE `var_2C`.
- `0048C2FC`: ano da DATE `arg_10`.
- `0048C323`: ano da DATE `var_2C`.
- `0048C386`, `0048C3A2`, `0048C3CC`: comparações de mês/ano e composição booleana.
- `0048C3E1`: normalização do resultado booleano.
- Se a condição for verdadeira, `0048C437` chama `Proc_8_2` para exigir a senha mensal.

A DATE de `arg_10` vem do chamador `004ACC40`, que executa `basSORTEIO.Proc_13_0` e obtém `SELECT getDate() AS Dt_Atual`. Portanto, o relógio de referência é o do SQL Server, não a data local do computador.

A sequência confirma a comparação por componentes mês/ano. A expressão booleana completa e a orientação dos operandos devem ser conferidas contra a convenção de parâmetros dos helpers `__vbaVarCmpGt` e `__vbaVarCmpGe` antes de converter o fluxo em uma regra verbal definitiva de expiração.

## 4. O que fica resolvido

- Os segmentos 3 e 4 de `ULTIMO` representam mês e ano de referência.
- Para o valor fornecido, a string de data construída é exatamente `01/04/06`.
- `var_2C` é a DATE derivada do conteúdo persistido em `ULTIMO`, não uma variável local contendo a DATE atual do SQL.
- `arg_10` é a DATE atual consultada no SQL Server.
- O algoritmo compara mês e ano da DATE atual com mês e ano derivados do registro para decidir se chama a validação de senha.

## 5. Pendências

1. Confirmar a convenção exata dos operandos nos helpers de comparação Variant para enunciar a desigualdade sem ambiguidade.
2. Determinar se a execução histórica usava locale dia/mês/ano (a string `01/04/06` é comprovada; sua interpretação regional não).
3. Mapear os slots COM finais e identificar precisamente quando `ULTIMO` é gravado.
4. Obter o valor histórico de `getDate()` e a configuração regional para reconstruir uma execução real. O nome do backup não substitui esses dados.

Nenhuma senha foi inventada ou calculada por tentativa. Este relatório documenta a reconstrução estática do dado temporal.
