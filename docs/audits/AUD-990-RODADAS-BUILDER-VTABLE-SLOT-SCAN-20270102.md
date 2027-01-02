# AUD-990 - reconciliacao dos dois offsets de dispatch observados e seis slots nao mapeados

Data: 2027-01-02 (correcao metodologica)
Branch: reconstruction/vb6-source-parser-20261230
Binary SHA-256: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3
Entradas: AUD-986, AUD-984 e AUD-989.

## 1. Correcao importante

A versao inicial desta auditoria extrapolou uma relacao aritmetica entre os indices 33/37 da tabela de ponteiros de metodo AUD-986 e os offsets 0x784/0x794 observados nas chamadas indiretas de Proc_15_24. Essa extrapolacao produziu offsets previstos 0x77C..0x798 para os outros seis builders. Essa inferencia nao e valida.

AUD-989 ja esclarece que os indices 33/37 da tabela de ponteiros de metodo em 0x00415D00 e os offsets 0x784/0x794 usados pelo objeto em Proc_15_24 pertencem a estruturas distintas. O fato de 0x784 - 4*33 e 0x794 - 4*37 produzirem a mesma constante 0x700 e uma coincidencia numerica, nao uma prova de crosswalk entre as tabelas.

Por isso, os seis offsets extrapolados foram removidos. Os seis metodos passam a constar como NAO MAPEADOS, e nao como metodos sem referencias.

## 2. Resultado que permanece comprovado

A varredura nativa encontra quatro chamadas indiretas em Proc_15_24:
- Proc_15_29_4C4800: offset observado 0x784, callsites 004C130A e 004C1322.
- Proc_15_33_4CA3A0: offset observado 0x794, callsites 004C136F e 004C1387.

Esses sao os unicos dois offsets para os quais ha evidencia direta nesta auditoria. O ownership dos quatro callsites e Proc_15_24_4C1220.

## 3. Matriz corrigida

| Metodo | Indice na tabela AUD-986 | Offset de objeto | Status |
|---|---:|---:|---|
| Proc_15_27_4C1B80 | 31 | desconhecido | slot nao mapeado |
| Proc_15_28_4C31C0 | 32 | desconhecido | slot nao mapeado |
| Proc_15_29_4C4800 | 33 | 0x784 | observado, 2 calls |
| Proc_15_30_4C5E40 | 34 | desconhecido | slot nao mapeado |
| Proc_15_31_4C7480 | 35 | desconhecido | slot nao mapeado |
| Proc_15_32_4C8C10 | 36 | desconhecido | slot nao mapeado |
| Proc_15_33_4CA3A0 | 37 | 0x794 | observado, 2 calls |
| Proc_15_34_4CBB30 | 38 | desconhecido | slot nao mapeado |

## 4. Interpretacao correta

AUD-986 prova que os oito metodos estao registrados na tabela de ponteiros de metodo da classe frmSorteioRandomico. AUD-989 prova que Proc_15_24 despacha para Proc_15_29 e Proc_15_33 nos ramos TipoRodada=2 e TipoRodada=3/4. AUD-990 encontra os quatro callsites indiretos correspondentes.

Para os outros seis metodos:
- o registro na tabela de ponteiros de metodo e comprovado;
- os offsets equivalentes no objeto/vtable usado por Proc_15_24 nao foram identificados;
- a ausencia de caller nomeado na listagem BAS permanece apenas evidencia auxiliar;
- AUD-992 nao encontrou E8 rel32 para os entrypoints, mas isso nao exclui dispatch indireto;
- nao ha base para declarar ausencia de uso, codigo morto ou inalcancabilidade.

## 5. Artefatos corrigidos

- Script: tools/vb6_rodadas_builder_vtable_slot_scan.py.
- Teste: tools/tests/test_vb6_rodadas_builder_vtable_slot_scan.py.
- Saidas regeneradas: AUD-990-RODADAS-BUILDER-VTABLE-SLOT-SCAN-20270102.json/.csv.
- O workflow valida explicitamente dois offsets observados e seis slots nao mapeados.

## 6. Limites

Somente offsets nativos observados sao reportados. A busca de novos callers para os seis metodos exige identificar a estrutura de dispatch correta, outras interfaces/offsets, ou outras formas de chamada. Nenhum metodo foi executado e nenhum SQL foi enviado ao banco.
