# AUD-990 - varredura dos slots de dispatch dos oito builders Rodadas

Data: 2027-01-02
Branch: reconstruction/vb6-source-parser-20261230
Binary SHA-256: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3
Entradas: AUD-984, AUD-986 e AUD-989.

## 1. Resultado

A varredura da secao executavel .text encontrou quatro instrucoes de chamada indireta para os slots associados aos oito builders: duas para Proc_15_29 e duas para Proc_15_33. Nenhuma chamada ou salto indireto foi encontrado para os seis offsets previstos dos outros builders.

A relacao entre indice da tabela AUD-986 e byte offset do vtable interno e inferida por dois anchors nativos independentes:
- indice 33 -> offset 0x784;
- indice 37 -> offset 0x794.
Ambos implicam base 0x700 na formula offset = 0x700 + 4 * indice. Os offsets dos outros seis sao previsoes dessa relacao, nao anchors individualmente observados.

## 2. Matriz de referencias

| Metodo | Indice AUD-986 | Offset interno previsto | Chamadas indiretas .text | Callers nomeados BAS |
|---|---:|---:|---:|---|
| Proc_15_27_4C1B80 | 31 | 0x77C | 0 | 0 |
| Proc_15_28_4C31C0 | 32 | 0x780 | 0 | 0 |
| Proc_15_29_4C4800 | 33 | 0x784 | 2 | 2 |
| Proc_15_30_4C5E40 | 34 | 0x788 | 0 | 0 |
| Proc_15_31_4C7480 | 35 | 0x78C | 0 | 0 |
| Proc_15_32_4C8C10 | 36 | 0x790 | 0 | 0 |
| Proc_15_33_4CA3A0 | 37 | 0x794 | 2 | 2 |
| Proc_15_34_4CBB30 | 38 | 0x798 | 0 | 0 |

Call sites encontrados:
- 004C130A e 004C1322: call dword ptr [edx+0x784], owner Proc_15_24_4C1220.
- 004C136F e 004C1387: call dword ptr [eax+0x794], owner Proc_15_24_4C1220.

Os quatro callsites correspondem aos dois helpers selecionados por TipoRodada em AUD-989. A varredura nao encontrou jmp indireto para nenhum dos oito offsets.

## 3. Metodo

A ferramenta examina bytes da secao PE .text para formas x86 de call/jmp indireto por [registrador + disp32] e [esp + disp32], para cada offset previsto. Cada hit e redecodificado por Capstone e associado ao procedimento BAS que contem o VA quando possivel. Os callers nomeados BAS de AUD-984 sao apresentados em coluna separada.

## 4. Interpretacao

- Os dois slots com referencia nativa observada correspondem exatamente aos dois builders escolhidos por Proc_15_24.
- Os seis builders restantes continuam registrados na tabela de ponteiros de metodo AUD-986 e possuem formulas nativas reconstruidas em AUD-988.
- Para esses seis, nao foi encontrada chamada indireta nos offsets previstos, nem caller nomeado no BAS disponivel.
- Isso e evidencia estatica de ausencia de referencia direta nesses slots, nao prova de que os metodos sejam impossiveis de invocar. Dispatch dinamico, alias, outro offset ou artefato de fonte ausente ainda podem existir.
- A relacao linear de offsets dos seis metodos permanece prevista, pois somente os indices 33 e 37 possuem anchors de callsite independentes.

## 5. Artefatos e limites

- Script: tools/vb6_rodadas_builder_vtable_slot_scan.py.
- Teste: tools/tests/test_vb6_rodadas_builder_vtable_slot_scan.py.
- Saidas: AUD-990-RODADAS-BUILDER-VTABLE-SLOT-SCAN-20270102.json/.csv.
- A varredura e estatica; nenhum codigo foi executado e nenhum banco foi conectado.
