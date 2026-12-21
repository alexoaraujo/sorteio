# Recovery R38 — comparação dos segmentos de ULTIMO com arg_8 e arg_C

## Fontes

- `decompiler/02_CODIGO_RECUPERADO/basSenhaMes.bas`, rotina `Proc_8_0_489B40`.
- Endereços correspondentes no `PE_MAP_A_2.txt`, rotina iniciada em `00489B40`.
- Chamador `004ACC40`, documentado em R36/R37.

Esta etapa fecha a existência e a sequência das comparações de texto. Ela não presume a data histórica nem calcula a senha de entrada do formulário.

## 1. As duas entradas são transformadas com a chave LANTAS

Primeira chamada:

```asm
0048A9EE mov [var_11C], 004DC18C
0048A9F8 mov [var_12C], 00004008h
0048AA02 lea eax, [var_12C]
0048AA08 push eax
0048AA09 mov ecx, arg_8
0048AA0C push ecx
0048AA0D call 0048D1E0
0048AA12 mov [var_64], eax
```

Segunda chamada:

```asm
0048AC39 mov [var_124], 004DC18C
0048AC43 mov [var_12C], 00004008h
0048AC4D lea eax, [var_12C]
0048AC53 push eax
0048AC54 mov ecx, arg_C
0048AC57 push ecx
0048AC58 call 0048D1E0
0048AC5D mov [var_74], eax
```

`004DC18C` contém a chave retornada por `GetIdentKey`, identificada como `LANTAS`. O Variant `00004008h` é um Variant BSTR ByRef. Assim, os dois argumentos são transformados separadamente pela rotina XOR.

## 2. O código lê ULTIMO e extrai os segmentos

A rotina acessa o Recordset, obtém a coleção Fields, seleciona o campo `ULTIMO` e lê seu Value.

O caminho relevante inclui:

- `0048AB9B call [ecx+28h]`: acesso ao item da coleção Fields.
- `0048ABF8 call [edx+34h]`: leitura de `Field.Value`.
- `0048B519 call [ecx+28h]` e `0048B63D call [eax+28h]`: novas seleções do campo para extração de partes.
- `0048B584 call rtcLeftCharVar`: extração do prefixo de quatro caracteres.
- `0048B6CF call rtcMidCharVar`: extração de um trecho a partir da posição 5, com comprimento Variant igual a 4.

A sequência de extração confirma que o primeiro e o segundo componentes são tratados como trechos de quatro caracteres. O conteúdo original fornecido pelo usuário, `|q~e|p~c|u|w`, tem precisamente quatro segmentos de comprimentos 4, 4, 2 e 2.

## 3. Comparações explícitas

Depois de extrair os trechos, o código descriptografa-os usando a chave `LANTAS` e compara os resultados com os argumentos originais da função.

Primeira comparação:

```asm
0048B6D5 mov [var_124], 004DC18C
0048B6DF mov [var_12C], 00004008h
0048B6E9 lea eax, [var_7C]
0048B6ED call [00401040]       ; __vbaStrVarMove
0048B6F8 call [00401358]       ; __vbaStrMove
0048B72A mov edx, arg_8
0048B72D mov eax, [edx]
0048B72F push eax
0048B730 lea ecx, [var_12C]
0048B736 push ecx
0048B737 lea edx, [var_34]
0048B73A push edx
0048B73B call 0048D1E0
0048B740 mov edx, eax
0048B745 call [00401358]       ; __vbaStrMove
0048B74B push eax
0048B74C call [0040118C]       ; __vbaStrCmp
```

Segunda comparação:

```asm
0048B6FE mov [var_154], 004DC18C
0048B708 mov [var_15C], 00004008h
0048B712 lea ecx, [var_AC]
0048B719 call [00401040]       ; __vbaStrVarMove
0048B724 call [00401358]       ; __vbaStrMove
0048B75C mov eax, arg_C
0048B75F mov ecx, [eax]
0048B761 push ecx
0048B762 lea edx, [var_15C]
0048B768 push edx
0048B769 lea eax, [var_3C]
0048B76C push eax
0048B76D call 0048D1E0
0048B772 mov edx, eax
0048B777 call [00401358]       ; __vbaStrMove
0048B77D push eax
0048B77E call [0040118C]       ; __vbaStrCmp
```

Conclusões diretas:

1. O primeiro trecho extraído de `ULTIMO` é transformado com `LANTAS` e comparado com o conteúdo apontado por `arg_8`.
2. O segundo trecho extraído é transformado com `LANTAS` e comparado com o conteúdo apontado por `arg_C`.
3. O código combina os dois resultados por operação OR em `0048B78C`, grava o resultado em `var_194` e testa esse estado em `0048B7EC–0048B7F5`.
4. Se o teste não salta para `0048C28C`, a execução passa pela rotina `0048D730` em `0048B802–0048B806`.

A polaridade lógica final (se o estado combinado representa igualdade ou divergência) deve ser fechada pela semântica exata de retorno de `__vbaStrCmp` e pela análise do destino `0048C28C`. Este relatório não rotula esse estado como sucesso ou falha sem essa confirmação.

## 4. O que isto resolve sobre os valores conhecidos

- `arg_C` é a BSTR literal `0107`, confirmada diretamente em `0041EFC0` no binário.
- `arg_8` é a BSTR derivada de `Fields("Cd_Franquia").Value`; para a linha de franquia 1, o valor de origem é numérico 1, mas a representação BSTR exata no ponto da comparação precisa respeitar a conversão VB6 observada.
- O campo `ULTIMO` é lido do Recordset e os dois trechos iniciais são comparados após XOR com `LANTAS`.
- Para o registro informado, a decifragem independente dos dois primeiros segmentos é `0001` e `0107`. O segundo coincide exatamente com o literal `arg_C`; o primeiro é numericamente compatível com franquia 1, mas ainda é necessário validar a representação de texto antes de afirmar igualdade literal.

## 5. Pendências imediatas

1. Confirmar a polaridade e o efeito de `__vbaStrCmp` na combinação de `var_194`.
2. Analisar `0048D730` e o ramo `0048C28C` para fechar o significado do estado combinado.
3. Fechar os dois últimos segmentos de `ULTIMO` (mês e ano) e suas comparações com a DATE SQL.
4. Identificar o valor DATE histórico usado na execução que atualizou o registro.

Não foi fabricado valor de senha nem executado o binário. O resultado é uma reconstrução estática das chamadas e do fluxo de dados.
