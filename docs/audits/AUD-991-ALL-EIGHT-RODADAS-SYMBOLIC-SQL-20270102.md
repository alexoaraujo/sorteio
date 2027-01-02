# AUD-991 - SQL simbolico final dos oito builders Rodadas

Data: 2027-01-02
Branch: reconstruction/vb6-source-parser-20261230
Binary SHA-256: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3
Entradas: AUD-983, AUD-984, AUD-987, AUD-988, AUD-989 e AUD-990.

## 1. Resultado

AUD-991 combina os templates nativos, a ordem de campos, os operandos Currency, as formulas dos oito builders e os sufixos BSTR de ID_Rodada. Resultado: oito expressoes SQL simbolicas reconciliadas, quatro templates de sete campos e quatro de tres campos, 40 valores Currency serializados e oito provas de sufixo dinamico.

Os dois helpers diretamente selecionados pelo dispatcher (Proc_15_29 e Proc_15_33) foram comparados byte-a-byte no nivel da string simbolica com AUD-987; ambas as expressoes coincidem exatamente. Os outros seis foram montados a partir dos templates nativos AUD-984, das formulas nativas AUD-988 e dos sufixos comprovados AUD-983.

## 2. Matriz dos oito comandos

| Procedimento | Contexto | Campos | Formula | Dispatch Proc_15_24 | Cross-check SQL |
|---|---|---:|---|---|---|
| Proc_15_27 | CalcValoresPadraoOLD | 7 | padrao antigo | sem chamada direta identificada | montagem cruzada |
| Proc_15_28 | CalcValoresPadraoComIR | 7 | padrao com IR | sem chamada direta identificada | montagem cruzada |
| Proc_15_29 | CalcValoresPadraoSemIR | 7 | padrao sem IR | TipoRodada=2 | match exato AUD-987 |
| Proc_15_30 | CalcValoresPadraoSemIR_ate_26122001 | 7 | padrao antigo sem IR | sem chamada direta identificada | montagem cruzada |
| Proc_15_31 | CalcValoresPremioGarantido | 3 | garantido antigo | sem chamada direta identificada | montagem cruzada |
| Proc_15_32 | CalcValoresPremioGarantidoComIR | 3 | garantido com IR | sem chamada direta identificada | montagem cruzada |
| Proc_15_33 | CalcValoresPremioGarantidoSemIR | 3 | garantido sem IR | TipoRodada=3/4 | match exato AUD-987 |
| Proc_15_34 | CalcValoresPremioGarantidoSemIR_ate_26122001 | 3 | garantido antigo sem IR | sem chamada direta identificada | montagem cruzada |

## 3. Forma simbolica reconstruida

Para cada campo Currency, a expressao do builder e serializada como:

rtcReplace(__vbaStrCy(expressao_currency), ',', '.')

O identificador e anexado como:

__vbaStrI4(Me+0x70)

AUD-960 identifica Me+0x70 como ID_Rodada. AUD-983 comprova, nos oito builders, o literal BSTR "Where Id_Rodada = ", a concatenacao do ID dinamico e o store final no BSTR global 004DC094. AUD-984 comprova o prefixo UPDATE Rodadas, a ordem dos campos, os literais de campo/separador e as 40 conversoes. AUD-988 liga cada slot Currency a sua formula.

O JSON AUD-991 contem as oito strings simbolicas completas, preservando os dois espacos que aparecem no template nativo apos a atribuicao Vl_Bingo. O CSV contem uma linha por builder.

## 4. Exemplos de expressoes

### Proc_15_29 - caminho padrao

~~~sql
UPDATE Rodadas SET Vl_Linha = rtcReplace(__vbaStrCy(0.20*(0.65*B)), ',', '.'), Vl_Bingo = rtcReplace(__vbaStrCy(0.79*(0.65*B)), ',', '.'),  Vl_Acumulado = rtcReplace(__vbaStrCy(A+0.01*(0.65*B)), ',', '.'), Vl_IR = rtcReplace(__vbaStrCy(0), ',', '.'), Vl_Meta = rtcReplace(__vbaStrCy(0.10*(0.35*B)), ',', '.'), Vl_Clube = rtcReplace(__vbaStrCy(0.07*(0.35*B)), ',', '.'), Vl_ReceitaBruta = rtcReplace(__vbaStrCy(B), ',', '.') Where Id_Rodada = __vbaStrI4(Me+0x70)
~~~

### Proc_15_33 - caminho de premio garantido

~~~sql
UPDATE Rodadas SET Vl_Linha = rtcReplace(__vbaStrCy(MAX(LI,0.20*(0.65*G))), ',', '.'), Vl_Bingo = rtcReplace(__vbaStrCy(MAX(BI,0.79*(0.65*G))), ',', '.'),  Vl_Acumulado = rtcReplace(__vbaStrCy(AL+0.01*(0.65*G)), ',', '.') Where Id_Rodada = __vbaStrI4(Me+0x70)
~~~

As seis expressoes restantes estao completas no JSON/CSV gerados, com a mesma forma de serializacao e seus coeficientes especificos de AUD-988.

## 5. Origem dos operandos das formulas

AUD-996 recupera as consultas Recordset dos oito builders. B/G nao sao colunas fisicas: sao o alias Vl_ArrecRodada calculado por Qt_Cartelas * Vl_Cartela em Rodadas. A/AL vem de Rodada_Config.Vl_Acumulado; LI e BI vem de Rodada_Config.Vl_Linha e Vl_Bingo. A coluna fisica Rodadas.Vl_Acumulado nao alimenta estes operandos.

## 6. Cadeia de prova

1. AUD-984: dois formatos de UPDATE, ordem dos campos, literais, 40 conversoes Currency e 40 rtcReplace.
2. AUD-988: 56 FMUL, oito CyAdd, formulas e slots Currency dos oito builders.
3. AUD-983: oito sufixos Where Id_Rodada = e concatenacoes de Me+0x70 para o BSTR global 004DC094.
4. AUD-987: expressao simbolica independente para Proc_15_29 e Proc_15_33.
5. AUD-989: TipoRodada=2 seleciona Proc_15_29; TipoRodada=3/4 seleciona Proc_15_33.
6. AUD-990: somente esses dois metodos tem chamadas indiretas observadas nos offsets previstos; os seis restantes nao tem referencias nesses slots na secao .text.

## 7. Limites

- As oito strings sao simbolicas. Nenhum valor monetario, ID_Rodada ou resultado de consulta de runtime foi substituido.
- MAX nos caminhos garantidos e notacao para o piso executado em VB6 antes de __vbaStrCy; nao e uma funcao SQL emitida.
- Os dois matches exatos com AUD-987 validam os caminhos selecionados pelo dispatcher. As outras seis expressoes sao cruzamentos independentes de AUD-984/AUD-988/AUD-983, nao prova de que sejam chamadas em runtime.
- Os seis metodos sem chamada direta continuam registrados; a ausencia de referencias nos offsets previstos nao prova inalcancabilidade.
- Nenhum SQL foi executado e nenhum banco foi conectado.

## 8. Artefatos

- Script: tools/vb6_all_rodadas_symbolic_sql_audit.py.
- Teste: tools/tests/test_vb6_all_rodadas_symbolic_sql_audit.py.
- Saidas: AUD-991-ALL-EIGHT-RODADAS-SYMBOLIC-SQL-20270102.json/.csv.
