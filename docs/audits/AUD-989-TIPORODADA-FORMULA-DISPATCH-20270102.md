# AUD-989 - dispatch dos builders financeiros por TipoRodada

Data: 2027-01-02
Branch: reconstruction/vb6-source-parser-20261230
Binary SHA-256: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3
Entradas: AUD-929, AUD-946, AUD-984, AUD-986 e AUD-988.

## 1. Resultado

O seletor que decide qual builder financeiro e chamado em Proc_15_24 e TipoRodada, armazenado no membro Me+0x78 (identidade confirmada em AUD-929). O disassembly nativo mostra que TipoRodada=2 chama Proc_15_29 (CalcValoresPadraoSemIR), enquanto TipoRodada=3 ou 4 chama Proc_15_33 (CalcValoresPremioGarantidoSemIR). Valores menores que 2 ou maiores que 4 nao chamam nenhum desses dois builders nesse dispatcher.

## 2. Valores numericos de TipoRodada

O helper Proc_5_2_4872C0 usa um jump table de cinco entradas e strings BSTR UTF-16LE recuperadas diretamente do PE:

| Valor | Rotulo |
|---:|---|
| 0 | Teste |
| 1 | Especial |
| 2 | Padrao |
| 3 | Premio Garantido |
| 4 | Especial (Premio Garantido) |

A rotina testa o limite superior 4 e despacha pelo indice da tabela em 0048763A. Os cinco destinos e as cinco strings foram verificados byte a byte.

## 3. Dispatch nativo em Proc_15_24

O procedimento le Me+0x78 em 004C127E e copia o valor para o frame. A sequencia de comparacoes e:

1. cmp [ebp-0xF4], 2; igualdade salta para 004C12C6.
2. Se nao for igual, cmp [ebp-0xF4], 2; jle salta para a saida 004C138D.
3. cmp [ebp-0xF4], 4; jle salta para 004C132A.
4. Valores acima de 4 seguem para a saida sem builder.

Assim, para valores inteiros:
- TipoRodada 2 (Padrao): Proc_15_29_4C4800.
- TipoRodada 3 (Premio Garantido) ou 4 (Especial - Premio Garantido): Proc_15_33_4CA3A0.
- TipoRodada 0/1 ou acima de 4: nenhum desses builders e chamado nesse fluxo.

## 4. Call sites e crosswalk de tabelas

| Call VA | Byte offset do vtable interno | Metodo | Indice na tabela AUD-986 |
|---|---:|---|---:|
| 004C130A | 0x784 | Proc_15_29_4C4800 | 33 |
| 004C1322 | 0x784 | Proc_15_29_4C4800 | 33 |
| 004C136F | 0x794 | Proc_15_33_4CA3A0 | 37 |
| 004C1387 | 0x794 | Proc_15_33_4CA3A0 | 37 |

Ha dois callsites por builder porque um teste secundario contra 0x8003 seleciona entre duas chamadas duplicadas ao mesmo byte offset de dispatch. Esse teste secundario nao seleciona outro algoritmo financeiro.

Os byte offsets 0x784/0x794 usados pelo vtable interno em Proc_15_24 nao sao os indices 33/37 da tabela de ponteiros de metodo AUD-986. Sao estruturas/espacos de dispatch distintos; o crosswalk e feito pela identidade do procedimento, nao por equivalencia aritmetica.

## 5. Divergencia da listagem BAS

A listagem decompilada Sorteio.bas representa as comparacoes de Proc_15_24 como var_D8 = 0, var_D8 <= 0 e var_D8 <= 0. O codigo nativo compara com 2, 2 e 4. De modo semelhante, Proc_5_2_4872C0 na listagem BAS mostra If Me > 0, enquanto o nativo compara com 4 e usa ja para o default.

Portanto, a listagem BAS nao preserva os immediates numericos desses dois switches. Para a semantica de dispatch, os valores 2 e 4 do PE sao a evidencia autoritativa. A listagem continua util para nomes de procedimentos e correlacao de callsites, mas nao deve ser usada para esses limites numericos.

## 6. Distincao dos membros

- Me+0x70 = ID_Rodada.
- Me+0x78 = TipoRodada.
- Me+0x7C = StatusRodada.

TipoRodada e StatusRodada sao membros distintos e nao devem ser confundidos. TipoRodada escolhe o builder financeiro; StatusRodada e usado no fluxo de validacao/estado da rodada.

## 7. Relacao com os oito builders AUD-988

Todos os oito builders aparecem na tabela de ponteiros de metodo, slots 31..38. O dispatcher Proc_15_24, entretanto, seleciona diretamente apenas Proc_15_29 e Proc_15_33. Os outros seis permanecem registrados e suas formulas estao reconstruidas em AUD-988, mas nao ha prova de que esse dispatcher os invoque.

## 8. Artefatos e limites

- Script: tools/vb6_tiporodada_dispatch_audit.py.
- Teste: tools/tests/test_vb6_tiporodada_dispatch_audit.py.
- Saidas: AUD-989-TIPORODADA-FORMULA-DISPATCH-20270102.json/.csv.
- Analise estatica PE32/listagem; nenhum metodo foi executado, nenhum banco foi conectado e nenhum SQL foi executado.
