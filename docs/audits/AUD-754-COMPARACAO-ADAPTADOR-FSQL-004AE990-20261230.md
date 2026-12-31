# AUD-754 — Comparação estática do adaptador FSQL com 004AE990 — 2026-12-30

## Objetivo

Comparar o corpo nativo exportado de `004AE990` com o adaptador existente `basFSQLRecuperado.bas`, verificando se as regras de serialização já documentadas em AUD-753 estão representadas no código auxiliar. Não compilar nem executar VB6.

## Fontes

| Fonte | Blob SHA |
|---|---|
| `qryBINGO.bas` export, procedimento `004AE990` | `9611d8c76bc6657c6c6f2aab93a6e7615ff6b147` |
| `basFSQLRecuperado.bas` | `73949090c4dd751b8c7e15fe4bac5aba87972453` |
| `frmProgramacao.frm`, chamador `Abre_rsGrid` | `42e535ab11414f132102f91edf6b1a81dade9f61` |

O adaptador declara ser reconstrução de serialização histórica e não substituto de parâmetros ADO em código novo.

## Comparação por ramo

| Ramo nativo | Evidência do export | Adaptador | Resultado |
|---|---|---|---|
| Array | `LBound/UBound` dimensão 1, `__vbaAryLock`, loop por índice | `ParamArray Valores()`, `LBound/UBound` | Correspondência estrutural |
| String (8) | `LenVar`, `rtcReplace`, concatenação de `'`, `''`, `,Null` | `Len`, `Replace`, aspas simples; vazio vira `Null` | Correspondência estática |
| Date (7) | `HH:MM:SS`, `yyyy-mm-dd`, comparação com `00:00:00` | Mesmo par de formatos e omite hora quando zero | Correspondência estática |
| Currency/Single/Double/Decimal (6/4/5/14) | `__vbaCyErrVar`, `__vbaStrCy`, normalização de ponto decimal | `CCur(v)`, `CStr`, `Replace(",", ".")` | Correspondência conceitual; coerção exata depende do runtime/locale |
| Null (1) | Literal `,Null` | `Case vbNull` → `,Null` | Correspondência estática |
| Outros tipos | Ramo de fallback com `__vbaVarCat` | `Case Else` concatena Variant | Correspondência de intenção; coercões não comprovadas |
| Retorno | `rtcMidCharVar` no final do acumulador | `Mid$(Acumulado, 2)` remove primeira vírgula | Correspondência conceitual |

## Divergências e limites

1. O export nativo é pseudocódigo decompilado; a comparação não valida cada coerção VB6 nem os efeitos de locale.
2. O adaptador utiliza `ParamArray`; o export nativo recebe um descriptor Variant de array. A equivalência de ABI não é afirmada.
3. O ramo numérico do adaptador força `CCur(v)`; o nativo usa helpers de coerção Currency. A correspondência é provável, mas overflow/arredondamento precisam de testes VB6 isolados para serem confirmados.
4. A forma de tratamento de arrays vazios, limites não padrão, valores Error, Object, Empty e tipos não cobertos não foi validada.
5. O caminho de erro nativo usa `004D89D0`; o adaptador declara que não traduz o tratamento original.
6. A rotina original produz texto SQL; a prática recomendada para código novo continua sendo parametrização ADO, não interpolação.

## Classificação

- **Correspondência estrutural:** array, iteração, saída textual.
- **Correspondência estática forte:** string, date, Null, retorno sem vírgula inicial.
- **Correspondência conceitual:** coerção de tipos numéricos.
- **Não comprovado:** ABI, runtime, locale, arredondamento, erros e equivalência integral.

O adaptador existente pode permanecer como modelo offline de referência, desde que continue rotulado como adaptador/teste e não seja promovido a fonte VB6 canônica nem reutilizado para executar SQL de produção.

## Próximas ações

1. Criar testes unitários offline do contrato conhecido para String, Date, Currency/Single/Double/Decimal e Null, com casos de limite explicitamente rotulados como modelo.
2. Separar testes de serialização do caminho ADO e impedir que o adaptador se conecte a banco real.
3. Verificar se há outros chamadores de `004AE990` além de `Abre_rsGrid` e documentar os tipos efetivos passados.
4. Manter a reconstrução de runtime e o tratamento de erro original como pendentes.

## Salvaguardas

Somente comparação de texto entre export e adaptador. Nenhum binário, COM, typelib, aplicativo ou banco foi acessado. Nenhum SQL foi executado. Nenhum arquivo original foi alterado.
