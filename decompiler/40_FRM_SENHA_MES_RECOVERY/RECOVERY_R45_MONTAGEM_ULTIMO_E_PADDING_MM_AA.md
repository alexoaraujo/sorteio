# Recovery R45 — montagem segmentada de ULTIMO e formatação MM/AA

## Escopo

Esta etapa acompanha o ramo de inicialização e o ramo de atualização de `Proc_8_0` (`00489B40`) até as atribuições `Recordset15.put_Collect` e a chamada `Update`. Fonte primária: `decompiler/02_CODIGO_RECUPERADO/basSenhaMes.bas`, conferida contra `PE_MAP_A_2.txt`, em particular as instruções nos intervalos `0048A739–0048B443` e `0048AD66–0048B406`.

## 1. A rotina de padding realmente gera dois dígitos

O helper `Proc_8_4_48F4B0` recebe:

- `arg_8`: endereço do Variant de saída;
- `arg_C`: endereço do Variant numérico a formatar;
- `arg_10`: endereço de um inteiro com largura 2 nos call sites aqui estudados.

No corpo, `0048F50B–0048F528` carrega o BSTR literal de `0041CCE8` (conteúdo UTF-16 `"0000"`) e o usa com `rtcStringBstr`; `0048F532–0048F576` constrói a máscara e chama `rtcBstrFromFormatVar`. Em VB6, a função String$ usa o primeiro caractere da expressão de caractere, portanto `String$(2, "0000")` produz a máscara `"00"`, não oito zeros. `Format$(valor, "00")` produz o componente com dois dígitos.

Nos call sites, o argumento de largura é explicitamente `2`:
- `0048A7C3–0048A7DB`: mês atual;
- `0048A7E0–0048A7FE`: dois últimos dígitos do ano atual;
- `0048ADA9`: mês atual no ramo de manutenção;
- `0048B0AC`: dois últimos dígitos do ano atual no ramo de manutenção.

Assim, o padding MM/AA de `004DC188` está confirmado em dois dígitos por componente.

## 2. Ramo sem ULTIMO: composição inicial

Quando `Fields("ULTIMO").Value` é Null, o teste em `0048A33A–0048A366` conduz ao caminho de criação. O código:

1. Chama `Proc_8_2` para obter a senha/validação associada ao valor inicial.
2. Em `0048A9EE–0048AA0D`, transforma `arg_8` com a chave `LANTAS` por `Proc_8_1`.
3. Grava esse primeiro segmento no campo `ULTIMO` via `put_Collect` (`0048AA91`).
4. Lê o valor corrente de `ULTIMO`, transforma `arg_C` com `LANTAS` (`0048AC4D–0048AC58`) e concatena o segmento ao conteúdo já existente; grava de volta via `put_Collect` (`0048ACF2`).
5. Extrai mês e ano de `arg_10`, formata ambos com largura 2 e aplica `Proc_8_1` com `LANTAS`; cada segmento é concatenado ao valor anterior e atribuído por `put_Collect`.
6. Confirma a linha pelo `Recordset15.Update` em `0048B406`.

O comportamento é uma construção incremental do mesmo campo `ULTIMO`, não quatro colunas separadas. A transformação XOR reinicia a posição da chave em cada chamada, de modo que cada componente é cifrado independentemente.

## 3. Ramo de manutenção: validação dos dois primeiros segmentos

Quando `ULTIMO` já existe, o procedimento extrai:
- `Left(ULTIMO, 4)`, em `0048B57A–0048B584`;
- `Mid(ULTIMO, 5, 4)`, em `0048B6B8–0048B6CF`.

Cada segmento é transformado com `LANTAS` e comparado, respectivamente, com `arg_8` e `arg_C` (`0048B72A–0048B77E`). Se algum divergir, o fluxo chama `Proc_8_2` e entra no caminho de regravação. Se ambos coincidirem, prossegue para a validação temporal de R44.

No caminho em que a data ainda é válida, o código também reconstrói/atualiza os componentes temporais:
- mês: `rtcGetMonthOfYear(arg_10)`, formatado por `Proc_8_4` com largura 2;
- ano: `rtcGetYear(arg_10)`, reduzido a `Right$(..., 2)` e formatado com largura 2;
- cada componente é transformado com `LANTAS`, concatenado ao conteúdo já existente e gravado em `ULTIMO` por `put_Collect`;
- a atualização é confirmada em `0048B406` ou no outro caminho de atualização em `0048CE64`, conforme o ramo.

## 4. Aplicação ao valor ULTIMO fornecido

Para `|q~e|p~c|u|w`, a transformação XOR segmentada já confirmada resulta:

| Posição | Texto cifrado | Texto claro |
|---|---|---|
| 1–4 | `|q~e` | `0001` |
| 5–8 | `|p~c` | `0107` |
| 9–10 | `|u` | `04` |
| 11–12 | `|w` | `06` |

A data derivada é montada literalmente como `01/04/06` em `0048A64F–0048A6C7`. A interpretação de calendário depende do locale do processo VB6; a cadeia e os dois componentes MM/AA não dependem dessa interpretação.

Se, e somente se, o BSTR efetivo de `arg_8` for `"0001"`, a entrada de 12 caracteres consumida por `GeraSenhaMetaNEW` nesse registro será `000101070406`. O código de comparação exige igualdade textual exata com o primeiro segmento descriptografado, portanto não se pode substituir `"0001"` por `"1"` sem alterar o comportamento.

## 5. Pendência específica — representação textual de Cd_Franquia

O chamador `Proc_11_16_4ACC40` lê `Fields("Cd_Franquia").Value` e move o Variant para a BSTR local usada como `arg_8`. O número inteiro é também copiado para `004DC280`, mas isso não prova qual representação textual foi produzida para a BSTR. O banco fornecido identifica a franquia 1, mas não demonstra se o valor retornado pelo Recordset, no instante dessa chamada, é Variant numérico ou texto pré-formatado.

A evidência atual prova que o `arg_8` de uma execução que aceite o `ULTIMO` apresentado tem de ser exatamente `"0001"`; não prova ainda a conversão do Variant do Recordset em `"0001"`. É necessário fechar o tipo/valor COM efetivo ou recuperar uma execução/log do caller. Não assumir padding numérico automático.

## 6. Estado do cálculo da senha

A cadeia de entrada para o gerador está estruturalmente reconstruída: `N(4) + "0107"(4) + MM(2) + AA(2)`. Para o valor fornecido, o sufixo conhecido é `0406`; o prefixo de franquia é textualmente `0001` se o registro for considerado correspondente. A saída de `GeraSenhaMetaNEW` ainda depende da reprodução completa das operações VB6 e não foi validada como senha digitável.
