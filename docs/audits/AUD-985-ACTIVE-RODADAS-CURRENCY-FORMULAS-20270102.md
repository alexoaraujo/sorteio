# AUD-985 - formulas monetarias dos dois helpers ativos de Rodadas

Data: 2027-01-02
Branch: reconstruction/vb6-source-parser-20261230
Binary: Sorteio/Sorteio.exe
PE SHA-256: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3
Entradas: AUD-955, AUD-984, AUD-960, AUD-657 e Sorteio/decompile/Sorteio.bas.

## 1. Escopo e conclusao

AUD-984 recuperou duas familias de UPDATE Rodadas e os oito builders nativos. AUD-657/AUD-984 mostram que apenas Proc_15_29 e Proc_15_33 possuem chamadas diretas nomeadas no dispatcher Proc_15_24 (duas referencias para cada helper). Esta auditoria limita a recuperacao das formulas a esses dois caminhos ativos nomeados; nao generaliza para os outros seis builders. AUD-986 confirma que os outros seis tambem estao registrados na tabela de ponteiros de metodo (vtable-like), mas nao demonstra que sejam invocados em runtime; por isso suas formulas continuam fora do escopo desta prova.

Foram confirmadas 14 operacoes FMUL com coeficientes IEEE-754, dois acumuladores Currency via __vbaCyAdd e duas sequencias de piso/minimo no caminho de premio garantido.

## 2. Origem dos valores

### 2.1 Caminho padrao - Proc_15_29_4C4800

O Recordset le Vl_ArrecRodada e Vl_Acumulado de Rodadas para o ID_Rodada corrente. Os pares Currency EBP-relativos associados a esses campos foram correlacionados com as chamadas __vbaCyVar e com os operandos consumidos pelos builders SQL.

### 2.2 Premio garantido - Proc_15_33_4CA3A0

A consulta do Recordset expoe Vl_ArrecRodada por meio da subconsulta:

~~~sql
SELECT Qt_Cartelas * Vl_Cartela
FROM Rodadas
WHERE ID_Rodada = <ID_Rodada>
~~~

O Recordset e obtido de Rodada_Config e le Vl_ArrecRodada, Vl_Acumulado, Vl_Linha e Vl_Bingo. Os pares de Currency lidos foram associados aos slots EBP usados nas operacoes de calculo e nos pisos dos valores de linha e bingo.

## 3. Formulas do caminho padrao - CalcValoresPadraoSemIR

Defina B = Vl_ArrecRodada lido de Rodadas e A = Vl_Acumulado atual.

| Campo gravado | Formula nativa recuperada | Razao composta |
|---|---|---:|
| Vl_ReceitaBruta | B (valor-base direto) | 1.0000 B |
| Vl_IR | 0 | 0 |
| Vl_Meta | 0.10 * (0.35 * B) | 0.0350 B |
| Vl_Clube | 0.07 * (0.35 * B) | 0.0245 B |
| Vl_Bingo | 0.79 * (0.65 * B) | 0.5135 B |
| Vl_Linha | 0.20 * (0.65 * B) | 0.1300 B |
| Vl_Acumulado | A + 0.01 * (0.65 * B) | A + 0.0065 B |

O campo Vl_IR recebe zero neste helper identificado lexicalmente como CalcValoresPadraoSemIR. Vl_Meta e Vl_Clube derivam do intermediario 35% de B; Vl_Bingo, Vl_Linha e o incremento de Vl_Acumulado derivam do intermediario 65% de B. Vl_ReceitaBruta reutiliza diretamente o valor-base Vl_ArrecRodada.

## 4. Formulas do caminho de premio garantido - CalcValoresPremioGarantidoSemIR

Defina G = Qt_Cartelas * Vl_Cartela (subconsulta exposta como Vl_ArrecRodada), AL = Vl_Acumulado atual, LI = Vl_Linha atual e BI = Vl_Bingo atual em Rodada_Config.

| Campo gravado | Formula nativa recuperada |
|---|---|
| Vl_Bingo | max(BI, 0.79 * (0.65 * G)) |
| Vl_Linha | max(LI, 0.20 * (0.65 * G)) |
| Vl_Acumulado | AL + 0.01 * (0.65 * G) |

A sequencia nativa calcula os candidatos de bingo e linha, compara cada candidato de 64 bits com o valor atual lido do Recordset e copia o valor atual para o destino quando o candidato e menor. Portanto, os dois campos tem piso: o resultado nao reduz Vl_Bingo nem Vl_Linha abaixo dos valores existentes. O acumulado recebe o incremento de 1% do intermediario 65%.

O codigo tambem calcula intermediarios 35% e 0% da base, mas esses dois resultados nao sao os tres operandos gravados por este UPDATE. AUD-985 nao atribui a eles uma semantica de negocio adicional.

## 5. Prova nativa

IATs confirmados:

- 00401178 -> __vbaCyVar.
- 004011DC -> __vbaR8Cy.
- 004012F4 -> __vbaFpCy.
- 004010F0 -> __vbaCyAdd.

Coeficientes recuperados do qword local EBP relativo, decodificado como IEEE-754 Double, e ligados ao resultado Currency de __vbaFpCy:

| Caminho | Coeficiente | Destino/intermediario | Entrada |
|---|---:|---|---|
| Padrao | 0.00 | Vl_IR | Vl_ArrecRodada |
| Padrao | 0.35 | pool auxiliar | Vl_ArrecRodada |
| Padrao | 0.10 | Vl_Meta | pool 0.35 |
| Padrao | 0.07 | Vl_Clube | pool 0.35 |
| Padrao | 0.65 | pool de premios | Vl_ArrecRodada |
| Padrao | 0.79 | Vl_Bingo | pool 0.65 |
| Padrao | 0.20 | Vl_Linha | pool 0.65 |
| Padrao | 0.01 | incremento acumulado | pool 0.65 |
| Garantido | 0.35 | intermediario nao gravado | Vl_ArrecRodada derivado |
| Garantido | 0.00 | intermediario nao gravado | Vl_ArrecRodada derivado |
| Garantido | 0.65 | pool de premios | Vl_ArrecRodada derivado |
| Garantido | 0.79 | candidato Vl_Bingo | pool 0.65 |
| Garantido | 0.20 | candidato Vl_Linha | pool 0.65 |
| Garantido | 0.01 | incremento acumulado | pool 0.65 |

O caminho padrao faz __vbaCyAdd com o valor atual de Vl_Acumulado e o incremento 0.01 * pool 0.65. O caminho garantido faz o mesmo com os slots de Vl_Acumulado em Rodada_Config.

Slots principais:

| Papel | Proc_15_29 | Proc_15_33 |
|---|---|---|
| Base Vl_ArrecRodada | EBP-7C/78 | EBP-6C/68 |
| Acumulado atual | EBP-8C/88 | EBP-74/70 |
| Linha atual para piso | - | EBP-8C/88 |
| Bingo atual para piso | - | EBP-A4/A0 |
| Pool 0.65 | EBP-9C/98 | EBP-84/80 |
| Incremento 0.01 | EBP-44/40 | EBP-3C/38 |

Os detalhes de todos os enderecos FMUL, pares de palavras constantes, slots de entrada/saida, chamadas CyAdd e leituras de campos estao no JSON/CSV gerados.

## 6. Arredondamento e limites

- Os coeficientes sao aplicados em Double e convertidos para Currency por __vbaFpCy. Os valores monetarios finais podem depender das regras de conversao/arredondamento do runtime VB6; as razoes acima sao as cadeias aritmeticas nativas anteriores a essa conversao.
- O caminho padrao foi provado para Proc_15_29 (CalcValoresPadraoSemIR), nao para todos os builders de sete campos.
- O caminho de premio garantido foi provado para Proc_15_33 (CalcValoresPremioGarantidoSemIR), nao para todos os builders de tres campos.
- Nenhuma consulta SQL foi executada e nenhum banco foi conectado.

## 7. Artefatos reproduziveis

- Script: tools/vb6_active_rodadas_currency_formula_audit.py.
- Teste: tools/tests/test_vb6_active_rodadas_currency_formula_audit.py.
- Saidas: AUD-985-ACTIVE-RODADAS-CURRENCY-FORMULAS-20270102.json/.csv.
- O workflow valida os 14 coeficientes, os dois CyAdd, as quatro chamadas diretas do dispatcher e os dois pisos no caminho de premio garantido.
