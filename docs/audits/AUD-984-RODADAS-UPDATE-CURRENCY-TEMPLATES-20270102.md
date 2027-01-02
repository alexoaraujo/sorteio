# AUD-984 - reconstrucao dos templates UPDATE Rodadas e valores Currency

Data: 2027-01-02
Branch: reconstruction/vb6-source-parser-20261230
Binary: Sorteio/Sorteio.exe
PE SHA-256: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3
Entradas: AUD-955, AUD-956, AUD-957, AUD-960, AUD-983 e Sorteio/decompile/Sorteio.bas.

## 1. Resultado

Os oito Connection15.Execute dos procedimentos Proc_15_27 a Proc_15_34 nao geram um unico formato de UPDATE. A decodificacao dos literais BSTR, das chamadas IAT e dos operandos Currency recupera duas familias:

| Grupo | Execute callsites | Campos | __vbaStrCy | rtcReplace |
|---|---|---:|---:|---:|
| Proc_15_27-Proc_15_30 | 004C2E63, 004C44A9, 004C5AE9, 004C7123 | 7 | 28 | 28 |
| Proc_15_31-Proc_15_34 | 004C88BA, 004CA04A, 004CB7DA, 004CCF6A | 3 | 12 | 12 |
| Total | 8 | - | 40 | 40 |

Os dois templates terminam em Where Id_Rodada = <ID_Rodada>. A origem de ID_Rodada e Me+0x70, confirmada por AUD-960 e cruzada pelo consumo BSTR em AUD-957/AUD-983.

## 2. Literais BSTR confirmados

Todos os textos foram lidos do PE32 usando o DWORD de comprimento imediatamente anterior ao BSTR:

| VA | Texto |
|---|---|
| 004214E8 | UPDATE Rodadas SET Vl_Linha = |
| 0041941C | Vl_Bingo = |
| 00419438 | Vl_Acumulado = |
| 0042132C | Vl_IR = |
| 0042152C | Vl_Meta = |
| 00421548 | Vl_Clube = |
| 00421564 | Vl_ReceitaBruta = |
| 00421590 | Where Id_Rodada = |
| 004193C8 | , |
| 004193D0 | . |
| 004193D8 | , |
| 00421168 | ,  |
| 0041961C | espaco |

A sequencia de campos dos quatro primeiros procedimentos e Vl_Linha, Vl_Bingo, Vl_Acumulado, Vl_IR, Vl_Meta, Vl_Clube, Vl_ReceitaBruta. Nos quatro ultimos e Vl_Linha, Vl_Bingo, Vl_Acumulado.

## 3. Template de sete campos - Proc_15_27 a Proc_15_30

~~~sql
UPDATE Rodadas
SET Vl_Linha = <currency_1>,
    Vl_Bingo = <currency_2>,
    Vl_Acumulado = <currency_3>,
    Vl_IR = <currency_4>,
    Vl_Meta = <currency_5>,
    Vl_Clube = <currency_6>,
    Vl_ReceitaBruta = <currency_7>
Where Id_Rodada = <ID_Rodada>
~~~

A composicao nativa preserva dois espacos depois da virgula que segue o segundo valor (Vl_Bingo); o bloco acima normaliza a apresentacao para leitura. O BSTR inicial 004214E8 ja contem o prefixo UPDATE Rodadas SET Vl_Linha = . Os seis nomes seguintes sao anexados em sequencia ao BSTR global 004DC094. Cada valor e convertido por __vbaStrCy, seguido de rtcReplace, e concatenado com o prefixo/campo. O sufixo e o ID dinamico sao documentados em AUD-983.

## 4. Template de tres campos - Proc_15_31 a Proc_15_34

~~~sql
UPDATE Rodadas
SET Vl_Linha = <currency_1>,
    Vl_Bingo = <currency_2>,
    Vl_Acumulado = <currency_3>
Where Id_Rodada = <ID_Rodada>
~~~

Tambem existe o espaco duplo no separador apos o segundo valor no texto nativo. Nao aparecem os campos Vl_IR, Vl_Meta, Vl_Clube nem Vl_ReceitaBruta nesses quatro builders. Esta diferenca foi confirmada por contagem de chamadas e ordem dos ponteiros BSTR no codigo nativo, nao apenas por nomes de procedimentos.

## 5. Conversao monetaria e normalizacao decimal

O IAT do executavel resolve:

- 004013A4 -> __vbaStrCy (runtime export 660DFAC5).
- 00401230 -> rtcReplace (runtime export 660F7E44).
- 00401084 -> __vbaStrCat.
- 00401358 -> __vbaStrMove.

Cada valor monetario e alimentado como dois DWORDs Currency provenientes de slots locais EBP-relativos. A auditoria registra o par de offsets de stack de cada conversao em JSON. Em todos os 40 casos, os argumentos de formatacao incluem os BSTRs 004193C8 (virgula) e 004193D0 (ponto); a conversao __vbaStrCy e seguida por rtcReplace, coerente com a normalizacao da representacao decimal para SQL. A auditoria nao associa os 40 pares de slots a nomes/expressoes de negocio nem afirma que os valores runtime foram recuperados.

## 6. Prova por procedimento

| Execute | Procedimento | Campos | StrCy/Replace |
|---|---|---:|---:|
| 004C2E63 | Proc_15_27_4C1B80 | 7 | 7/7 |
| 004C44A9 | Proc_15_28_4C31C0 | 7 | 7/7 |
| 004C5AE9 | Proc_15_29_4C4800 | 7 | 7/7 |
| 004C7123 | Proc_15_30_4C5E40 | 7 | 7/7 |
| 004C88BA | Proc_15_31_4C7480 | 3 | 3/3 |
| 004CA04A | Proc_15_32_4C8C10 | 3 | 3/3 |
| 004CB7DA | Proc_15_33_4CA3A0 | 3 | 3/3 |
| 004CCF6A | Proc_15_34_4CBB30 | 3 | 3/3 |

Os oito resultados tem o mesmo sufixo de ID_Rodada e gravam o BSTR final em 004DC094 antes de Connection.Execute. Os offsets Currency EBP-relativos e os enderecos individuais de __vbaStrCy/rtcReplace constam no JSON/CSV gerados.

## 7. Contextos lexicais recuperados

A fonte decompilada preserva os rotulos usados no tratamento de erro e o formulario proprietario. Eles foram extraidos por bloco de procedimento e validados no JSON/CSV:

| Procedimento | Rotulo lexical |
|---|---|
| Proc_15_27 | CalcValoresPadraoOLD |
| Proc_15_28 | CalcValoresPadraoComIR |
| Proc_15_29 | CalcValoresPadraoSemIR |
| Proc_15_30 | CalcValoresPadraoSemIR_ate_26122001 |
| Proc_15_31 | CalcValoresPremioGarantido |
| Proc_15_32 | CalcValoresPremioGarantidoComIR |
| Proc_15_33 | CalcValoresPremioGarantidoSemIR |
| Proc_15_34 | CalcValoresPremioGarantidoSemIR_ate_26122001 |

Todos apontam lexicalmente para frmSorteioRandomico. AUD-656 ja comparava Proc_15_29 e Proc_15_33 e identificava esses contextos em ramos distintos de Proc_15_24. Os rotulos ajudam a distinguir caminhos de calculo padrao e premio garantido, mas nao provam por si so formula, elegibilidade, regra de IR ou resultado financeiro. Em particular, a presenca da coluna Vl_IR em todos os quatro templates padrao nao permite concluir o valor efetivo nem a semantica tributaria.

## 8. Chamadores nomeados na listagem decompilada

A busca literal por cada nome de procedimento em Sorteio/decompile/Sorteio.bas encontrou apenas quatro referencias de chamada entre os oito builders:

| Procedimento | Linhas de chamada | Chamador |
|---|---|---|
| Proc_15_27 | nenhuma | nenhum chamador nomeado encontrado |
| Proc_15_28 | nenhuma | nenhum chamador nomeado encontrado |
| Proc_15_29 | 18752, 18755 | Proc_15_24_4C1220 |
| Proc_15_30 | nenhuma | nenhum chamador nomeado encontrado |
| Proc_15_31 | nenhuma | nenhum chamador nomeado encontrado |
| Proc_15_32 | nenhuma | nenhum chamador nomeado encontrado |
| Proc_15_33 | 18763, 18766 | Proc_15_24_4C1220 |
| Proc_15_34 | nenhuma | nenhum chamador nomeado encontrado |

AUD-657 ja documentava que Proc_15_24 seleciona Proc_15_29 ou Proc_15_33 em ramos distintos e que Proc_15_34 nao tem chamador direto demonstrado. A busca ampliada nesta auditoria nao encontrou referencias nomeadas para os outros cinco builders. Isso nao prova que estejam mortos ou nunca sejam chamados por dispatch indireto, COM, reflexao ou codigo externo. AUD-986 confirma posteriormente que todos os oito builders estao registrados nos slots 31 a 38 da tabela de ponteiros de metodo (vtable-like) associada a frmSorteioRandomico. Portanto, os oito builders nativos permanecem no inventario, mas apenas Proc_15_29 e Proc_15_33 tem chamadas diretas nomeadas confirmadas no BAS examinado.

## 9. Limites

- Os nomes e a ordem das colunas, os dois formatos de UPDATE, a quantidade de conversoes e os operandos Currency na pilha estao confirmados estaticamente.
- Os valores monetarios sao placeholders: o def-use completo dos pares Currency ate campos de formulario/Recordset ainda nao foi fechado.
- O SQL nao foi executado e nenhum efeito no banco foi observado.
- A forma apresentada normaliza visualmente o espacamento, mas preserva a semantica e os literais identificados; o CSV/JSON contem os enderecos e a ordem literal.

## 10. Artefatos

- Script: tools/vb6_rodadas_update_sql_template_audit.py.
- Teste: tools/tests/test_vb6_rodadas_update_sql_template_audit.py.
- Saidas: AUD-984-RODADAS-UPDATE-CURRENCY-TEMPLATES-20270102.json/.csv.
- O workflow valida as duas classes, os oito rotulos lexicais, quatro referencias de chamada, as 40 conversoes, os 40 rtcReplace e a associacao dinamica de ID_Rodada.
