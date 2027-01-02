# AUD-984 ? reconstru??o dos templates UPDATE Rodadas e dos valores Currency

Data: 2027-01-02
Branch: reconstruction/vb6-source-parser-20261230
Bin?rio: Sorteio/Sorteio.exe
SHA-256 PE: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3
Entradas: AUD-955, AUD-956, AUD-957, AUD-960 e AUD-983.

## 1. Resultado

Os oito Connection15.Execute dos procedimentos Proc_15_27 a Proc_15_34 n?o geram um ?nico formato de UPDATE. A decodifica??o dos literais BSTR, das chamadas IAT e dos operandos Currency recupera duas fam?lias:

| Grupo | Execute callsites | Campos | __vbaStrCy | rtcReplace |
|---|---|---:|---:|---:|
| Proc_15_27?Proc_15_30 | 004C2E63, 004C44A9, 004C5AE9, 004C7123 | 7 | 28 | 28 |
| Proc_15_31?Proc_15_34 | 004C88BA, 004CA04A, 004CB7DA, 004CCF6A | 3 | 12 | 12 |
| Total | 8 | ? | 40 | 40 |

Os dois templates terminam em Where Id_Rodada = <ID_Rodada>. A origem de ID_Rodada ? Me+0x70, j? confirmada por AUD-960 e cruzada pelo consumo BSTR em AUD-957/AUD-983.

## 2. Literais BSTR confirmados

Todos os textos abaixo foram lidos do PE32 usando o DWORD de comprimento imediatamente anterior ao BSTR:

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
| 0041961C | espa?o |

A sequ?ncia de campos dos quatro primeiros procedimentos ? Vl_Linha, Vl_Bingo, Vl_Acumulado, Vl_IR, Vl_Meta, Vl_Clube, Vl_ReceitaBruta. Nos quatro ?ltimos ? Vl_Linha, Vl_Bingo, Vl_Acumulado.

## 3. Template de sete campos ? Proc_15_27 a Proc_15_30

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

A composi??o nativa preserva dois espa?os depois da v?rgula que segue o segundo valor (Vl_Bingo); o bloco acima normaliza a apresenta??o para leitura. O BSTR inicial 004214E8 j? cont?m o prefixo UPDATE Rodadas SET Vl_Linha = . Os seis nomes seguintes s?o anexados em sequ?ncia ao BSTR global 004DC094. Cada valor ? convertido por __vbaStrCy, seguido de rtcReplace, e concatenado com o prefixo/campo. O sufixo e o ID din?mico s?o documentados em AUD-983.

## 4. Template de tr?s campos ? Proc_15_31 a Proc_15_34

~~~sql
UPDATE Rodadas
SET Vl_Linha = <currency_1>,
    Vl_Bingo = <currency_2>,
    Vl_Acumulado = <currency_3>
Where Id_Rodada = <ID_Rodada>
~~~

Tamb?m existe o espa?o duplo no separador ap?s o segundo valor no texto nativo. N?o aparecem os campos Vl_IR, Vl_Meta, Vl_Clube nem Vl_ReceitaBruta nesses quatro builders. Esta diferen?a foi confirmada por contagem de chamadas e ordem dos ponteiros BSTR no c?digo nativo, n?o apenas por nomes de procedimentos.

## 5. Convers?o monet?ria e normaliza??o decimal

O IAT do execut?vel resolve:

- 004013A4 ? __vbaStrCy (runtime export 660DFAC5).
- 00401230 ? rtcReplace (runtime export 660F7E44).
- 00401084 ? __vbaStrCat.
- 00401358 ? __vbaStrMove.

Cada valor monet?rio ? alimentado como dois DWORDs Currency provenientes de slots locais EBP-relativos. A auditoria registra o par de offsets de stack de cada convers?o em JSON. Em todos os 40 casos, os argumentos de formata??o incluem os BSTRs 004193C8 (v?rgula) e 004193D0 (ponto); a convers?o __vbaStrCy ? seguida por rtcReplace, coerente com a normaliza??o da representa??o decimal para SQL. A auditoria n?o associa os 40 pares de slots a nomes/express?es de neg?cio nem afirma que os valores runtime foram recuperados.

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

Os oito resultados t?m o mesmo sufixo de ID_Rodada e gravam o BSTR final em 004DC094 antes de Connection.Execute. Os offsets Currency EBP-relativos e os endere?os individuais de __vbaStrCy/rtcReplace constam no JSON/CSV gerados.

## 7. Limites

- Os nomes e a ordem das colunas, os dois formatos de UPDATE, a quantidade de convers?es e os operandos Currency na pilha est?o confirmados estaticamente.
- Os valores monet?rios s?o placeholders: o def-use completo dos pares Currency at? campos de formul?rio/Recordset ainda n?o foi fechado.
- O SQL n?o foi executado e nenhum efeito no banco foi observado.
- A forma apresentada normaliza visualmente o espa?amento, mas preserva a sem?ntica e os literais identificados; o CSV/JSON cont?m os endere?os e a ordem literal.

## 8. Artefatos

- Script: tools/vb6_rodadas_update_sql_template_audit.py.
- Teste: tools/tests/test_vb6_rodadas_update_sql_template_audit.py.
- Sa?das: AUD-984-RODADAS-UPDATE-CURRENCY-TEMPLATES-20270102.json/.csv.
- O workflow valida as duas classes, as 40 convers?es, os 40 rtcReplace e a associa??o din?mica de ID_Rodada.
