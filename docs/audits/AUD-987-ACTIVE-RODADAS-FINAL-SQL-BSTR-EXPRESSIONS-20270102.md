# AUD-987 - expressoes simbolicas finais do BSTR SQL de Rodadas

Data: 2027-01-02
Branch: reconstruction/vb6-source-parser-20261230
Binary SHA-256: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3
Entradas: AUD-955, AUD-956, AUD-957, AUD-960, AUD-984 e AUD-985.

## 1. Resultado

As formulas Currency dos dois helpers diretamente chamados pelo dispatcher foram ligadas aos templates SQL, a conversao Currency->BSTR, a conversao do ID_Rodada e ao BSTR global consumido por Connection15.Execute.

A reconstrucao e simbolica: representa os operandos e a ordem de concatenacao, nao uma string SQL literal de uma execucao concreta. Os valores monetarios dependem do estado do Recordset e da conversao Currency do runtime VB6.

## 2. Notacao e serializacao

- B = alias calculado Qt_Cartelas * Vl_Cartela em Rodadas, exposto como Vl_ArrecRodada.
- A = Rodada_Config.Vl_Acumulado (subconsulta escalar no caminho padrao).
- G = subconsulta SELECT Qt_Cartelas * Vl_Cartela FROM Rodadas WHERE ID_Rodada = Me+0x70, exposta como Vl_ArrecRodada no caminho garantido.
- AL, LI, BI = Rodada_Config.Vl_Acumulado, Vl_Linha e Vl_Bingo atuais.
- Cada valor Currency e serializado por __vbaStrCy(expr) e depois normalizado por rtcReplace(",", ".") antes de ser concatenado ao SQL.
- O identificador e serializado por __vbaStrI4(Me+0x70). AUD-960 confirma que o campo nativo Me+0x70 e ID_Rodada.
- MAX(...) abaixo e notacao para o piso executado em VB6 antes da serializacao; nao e uma funcao MAX emitida no SQL.

## 3. Caminho padrao - Proc_15_29_4C4800

Contexto: CalcValoresPadraoSemIR.
Base: B = Qt_Cartelas * Vl_Cartela calculado em Rodadas e exposto como Vl_ArrecRodada.
Estado: A = Rodada_Config.Vl_Acumulado, lido por subconsulta escalar.

~~~text
UPDATE Rodadas SET Vl_Linha = rtcReplace(__vbaStrCy(0.20*(0.65*B)), ',', '.'), Vl_Bingo = rtcReplace(__vbaStrCy(0.79*(0.65*B)), ',', '.'),  Vl_Acumulado = rtcReplace(__vbaStrCy(A+0.01*(0.65*B)), ',', '.'), Vl_IR = rtcReplace(__vbaStrCy(0), ',', '.'), Vl_Meta = rtcReplace(__vbaStrCy(0.10*(0.35*B)), ',', '.'), Vl_Clube = rtcReplace(__vbaStrCy(0.07*(0.35*B)), ',', '.'), Vl_ReceitaBruta = rtcReplace(__vbaStrCy(B), ',', '.') Where Id_Rodada = __vbaStrI4(Me+0x70)
~~~

- Ordem de atribuicao: Vl_Linha, Vl_Bingo, Vl_Acumulado, Vl_IR, Vl_Meta, Vl_Clube, Vl_ReceitaBruta.
- Store final do BSTR global: 004C5A40.
- Connection15.Execute: 004C5AE9.
- Global CommandText BSTR: 004DC094.
- __vbaStrCat calls no builder: 22.

## 4. Caminho de premio garantido - Proc_15_33_4CA3A0

Contexto: CalcValoresPremioGarantidoSemIR.
Base: G = Qt_Cartelas * Vl_Cartela, calculado pela subconsulta de Rodadas.
Estado: AL/LI/BI = Rodada_Config.Vl_Acumulado/Vl_Linha/Vl_Bingo.

~~~text
UPDATE Rodadas SET Vl_Linha = rtcReplace(__vbaStrCy(MAX(LI,0.20*(0.65*G))), ',', '.'), Vl_Bingo = rtcReplace(__vbaStrCy(MAX(BI,0.79*(0.65*G))), ',', '.'),  Vl_Acumulado = rtcReplace(__vbaStrCy(AL+0.01*(0.65*G)), ',', '.') Where Id_Rodada = __vbaStrI4(Me+0x70)
~~~

- Ordem de atribuicao: Vl_Linha, Vl_Bingo, Vl_Acumulado.
- MAX(LI, ...) e MAX(BI, ...) sao pisos calculados antes de __vbaStrCy.
- Store final do BSTR global: 004CB731.
- Connection15.Execute: 004CB7DA.
- Global CommandText BSTR: 004DC094.
- __vbaStrCat calls no builder: 10.

## 5. Cadeia de prova

1. AUD-984 recupera o SQL template, a ordem dos campos, os slots Currency, o helper de conversao e o store final.
2. AUD-985 liga cada slot Currency a sua expressao nativa e confirma os pisos do caminho garantido.
3. AUD-957 liga Me+0x70 a __vbaStrI4; AUD-960 supersede a classificacao semantica anterior e confirma ID_Rodada.
4. AUD-956 identifica __vbaStrCat como produtor final e o store no BSTR global 004DC094.
5. AUD-955 liga esse BSTR global ao argumento CommandText de Connection15.Execute.
6. AUD-996 recupera os BSTRs de origem do Recordset e corrige a proveniencia de B/A: B e derivado de Qt_Cartelas*Vl_Cartela em Rodadas; A vem de Rodada_Config.

## 6. Limites

- As expressoes nao incluem valores de runtime, nem tentam adivinhar o estado do banco.
- A formatacao final dos valores depende do comportamento de __vbaStrCy/rtcReplace e das regras Currency do runtime.
- MAX e uma representacao do clamp VB6, nao SQL literal.
- Nenhum SQL foi executado, nenhum banco foi conectado e nenhum metodo foi invocado.

## 7. Artefatos reproduziveis

- Script: tools/vb6_active_rodadas_sql_expression_audit.py.
- Teste: tools/tests/test_vb6_active_rodadas_sql_expression_audit.py.
- Saidas: AUD-987-ACTIVE-RODADAS-FINAL-SQL-BSTR-EXPRESSIONS-20270102.json/.csv.
- O workflow valida as duas expressoes simbolicas, dez conversoes Currency, dois Execute callsites e dois stores no BSTR global.
