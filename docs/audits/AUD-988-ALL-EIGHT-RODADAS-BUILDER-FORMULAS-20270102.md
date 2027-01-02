# AUD-988 - formulas nativas dos oito builders de Rodadas

Data: 2027-01-02
Branch: reconstruction/vb6-source-parser-20261230
Binary SHA-256: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3
Entradas: AUD-955, AUD-960, AUD-984, AUD-985, AUD-986 e Sorteio/decompile/Sorteio.bas.

## 1. Resultado

AUD-988 estende a prova financeira de AUD-985 aos oito builders registrados nos slots 31 a 38 da tabela de ponteiros de metodo (vtable-like) associada a frmSorteioRandomico. A disassembly PE32 confirmou 56 coeficientes FMUL, 40 conversoes Currency->BSTR, oito acumuladores __vbaCyAdd e oito comparacoes de piso (duas por cada um dos quatro caminhos de premio garantido).

Somente Proc_15_29 e Proc_15_33 tem chamadas diretas nomeadas no dispatcher Proc_15_24 da listagem BAS (duas referencias por helper). Os outros seis estao registrados na tabela de ponteiros, mas nao foi demonstrada invocacao concreta em runtime.

## 2. Formula matrix

Os coeficientes e razoes abaixo sao anteriores a conversao para Currency. B = Qt_Cartelas * Vl_Cartela calculado em Rodadas e exposto pelo alias Vl_ArrecRodada; A = Rodada_Config.Vl_Acumulado. Para os quatro caminhos garantidos, G = subconsulta Qt_Cartelas * Vl_Cartela de Rodadas, e AL/LI/BI sao os valores atuais de Rodada_Config.Vl_Acumulado/Vl_Linha/Vl_Bingo.

| Procedimento | Tipo | Pool | Vl_Bingo candidato/base | Vl_Linha candidato/base | Incremento Vl_Acumulado/base | Vl_IR/base | Vl_Meta/base | Vl_Clube/base | Vl_ReceitaBruta/base | Piso |
|---|---|---:|---:|---:|---:|---:|---:|---:|---:|---|
| Proc_15_27 | Padrao OLD | 52.5% | 39.375% | 10.5% | 2.625% | 22.5% | 10% | 7% | 8% | Nao |
| Proc_15_28 | Padrao ComIR | 50% | 38.5% | 11% | 0.5% | 15% | 3.5% | 2.45% | 100% | Nao |
| Proc_15_29 | Padrao SemIR | 65% | 51.35% | 13% | 0.65% | 0% | 3.5% | 2.45% | 100% | Nao |
| Proc_15_30 | Padrao SemIR ate 26/12/2001 | 65% | 48.75% | 13% | 3.25% | 0% | 0% | 0% | 35% | Nao |
| Proc_15_31 | Premio Garantido | 52.5% | 39.375% | 10.5% | 2.625% | - | - | - | - | Sim |
| Proc_15_32 | Premio Garantido ComIR | 50% | 38.5% | 11% | 0.5% | - | - | - | - | Sim |
| Proc_15_33 | Premio Garantido SemIR | 65% | 51.35% | 13% | 0.65% | - | - | - | - | Sim |
| Proc_15_34 | Premio Garantido SemIR ate 26/12/2001 | 65% | 48.75% | 13% | 3.25% | - | - | - | - | Sim |

A coluna Vl_Bingo/Vl_Linha nos caminhos garantidos e o candidato antes do piso: o resultado gravado e max(valor atual de Rodada_Config, candidato). Vl_Acumulado e o valor atual mais o incremento. A coluna Vl_ReceitaBruta e a razao do campo, nao uma afirmacao de que os campos da tabela sejam parcelas aditivas.

## 3. Expressoes por familia

### 3.1 Caminhos padrao

- Proc_15_27 / CalcValoresPadraoOLD:
  - Vl_Linha = 0.20 * (0.525 * B)
  - Vl_Bingo = 0.75 * (0.525 * B)
  - Vl_Acumulado = A + 0.05 * (0.525 * B)
  - Vl_IR = 0.225 * B; Vl_Meta = 0.10 * B; Vl_Clube = 0.07 * B; Vl_ReceitaBruta = 0.08 * B.
- Proc_15_28 / CalcValoresPadraoComIR:
  - Vl_Linha = 0.22 * (0.50 * B)
  - Vl_Bingo = 0.77 * (0.50 * B)
  - Vl_Acumulado = A + 0.01 * (0.50 * B)
  - Vl_IR = 0.15 * B; Vl_Meta = 0.10 * (0.35 * B); Vl_Clube = 0.07 * (0.35 * B); Vl_ReceitaBruta = B.
- Proc_15_29 / CalcValoresPadraoSemIR:
  - Vl_Linha = 0.20 * (0.65 * B)
  - Vl_Bingo = 0.79 * (0.65 * B)
  - Vl_Acumulado = A + 0.01 * (0.65 * B)
  - Vl_IR = 0; Vl_Meta = 0.10 * (0.35 * B); Vl_Clube = 0.07 * (0.35 * B); Vl_ReceitaBruta = B.
- Proc_15_30 / CalcValoresPadraoSemIR_ate_26122001:
  - Vl_Linha = 0.20 * (0.65 * B)
  - Vl_Bingo = 0.75 * (0.65 * B)
  - Vl_Acumulado = A + 0.05 * (0.65 * B)
  - Vl_IR = 0; Vl_Meta = 0; Vl_Clube = 0; Vl_ReceitaBruta = 0.35 * B.

### 3.2 Caminhos de premio garantido

- Proc_15_31: Vl_Bingo = max(BI, 0.75*(0.525*G)); Vl_Linha = max(LI, 0.20*(0.525*G)); Vl_Acumulado = AL + 0.05*(0.525*G).
- Proc_15_32: Vl_Bingo = max(BI, 0.77*(0.50*G)); Vl_Linha = max(LI, 0.22*(0.50*G)); Vl_Acumulado = AL + 0.01*(0.50*G).
- Proc_15_33: Vl_Bingo = max(BI, 0.79*(0.65*G)); Vl_Linha = max(LI, 0.20*(0.65*G)); Vl_Acumulado = AL + 0.01*(0.65*G).
- Proc_15_34: Vl_Bingo = max(BI, 0.75*(0.65*G)); Vl_Linha = max(LI, 0.20*(0.65*G)); Vl_Acumulado = AL + 0.05*(0.65*G).

Os quatro caminhos garantidos leem os quatro campos Vl_ArrecRodada, Vl_Acumulado, Vl_Linha e Vl_Bingo. A consulta garantida seleciona Vl_Linha, Vl_Bingo e Vl_Acumulado da linha externa de Rodada_Config e calcula Vl_ArrecRodada por subconsulta Qt_Cartelas * Vl_Cartela em Rodadas. No caminho padrao, a mesma base e calculada diretamente em Rodadas e Vl_Acumulado vem de uma subconsulta escalar em Rodada_Config. Ver AUD-996 para os BSTRs e os callsites Source/Open. As comparacoes nativas usam pares Currency de 64 bits; quando o candidato e menor que o atual, o codigo copia o valor atual para o candidato antes da serializacao.

## 4. Evidencia nativa reproduzivel

- 56 FMUL foram ligados a qwords IEEE-754, operandos Currency EBP-relativos e saidas __vbaFpCy. As 40 conversoes de campo usam __vbaStrCy seguido de rtcReplace(",", ".").
- Os pares de entrada das multiplicacoes foram reconciliados com __vbaR8Cy; os campos lidos foram reconciliados com __vbaCyVar.
- Cada procedimento possui um __vbaCyAdd que combina o incremento calculado com o acumulado atual.
- Os quatro procedimentos garantidos possuem dois blocos de comparacao de 64 bits, um para Vl_Bingo e outro para Vl_Linha. O branch de candidato menor copia o valor atual para o slot candidato; os branches de candidato maior/igual saltam a copia.
- Os slots de campo foram cruzados com os oito templates UPDATE da AUD-984.
- Os slots 31..38 foram cruzados com a tabela de ponteiros de metodo da AUD-986.
- Os dois mapas ativos Proc_15_29/Proc_15_33 foram comparados com AUD-985.

## 5. Intermediarios sem atribuicao direta

Alguns FMUL produzem pares Currency que nao correspondem diretamente a campos do UPDATE: por exemplo 0.18 e 0.07 em Proc_15_31, e 0.35/0 em Proc_15_32..Proc_15_34. AUD-988 preserva esses nos intermediarios no JSON, mas nao lhes atribui semantica de negocio sem uma cadeia de uso adicional. Os pools (0.525, 0.50 ou 0.65) e os incrementos de acumulado tambem aparecem como nos intermediarios, com seus usos nativos mapeados.

## 6. Interpretacao e limites

A origem de B/A foi corrigida por AUD-996: Vl_ArrecRodada nao e coluna fisica; e alias calculado. A nao vem de Rodadas.Vl_Acumulado, mas de Rodada_Config.Vl_Acumulado. A coluna fisica Rodadas.Vl_Acumulado existe, porem nao alimenta estas oito formulas.

- As formulas descrevem os oito builders estaticos; registro na tabela de ponteiros nao prova que os seis sem chamadas diretas nomeadas sejam executados.
- Os nomes OLD e ate_26122001 sao mantidos como labels de contexto recuperados; nao se infere uma data de implantacao apenas pelo nome.
- As razoes sao pre-arredondamento. __vbaFpCy converte Double para Currency, e o runtime pode alterar centavos.
- Os campos nao devem ser somados como parcelas contabilisticas sem semantica externa confirmada.
- Nenhum SQL foi executado, nenhum banco foi conectado e nenhum metodo foi invocado.

## 7. Artefatos

- Script: tools/vb6_rodadas_all_builder_formula_audit.py.
- Teste: tools/tests/test_vb6_rodadas_all_builder_formula_audit.py.
- Saidas: AUD-988-ALL-EIGHT-RODADAS-BUILDER-FORMULAS-20270102.json/.csv.
- O workflow valida 56 coeficientes, 40 conversoes Currency->BSTR, oito CyAdd, oito slots de tabela e oito verificacoes de piso.
