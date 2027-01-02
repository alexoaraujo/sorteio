# AUD-994 - nomes dos oito builders como contexto de erro modVBGuard

Data: 2027-01-02
Branch: reconstruction/vb6-source-parser-20261230
Binary SHA-256: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3
Entradas: AUD-986, Sorteio/decompile/Sorteio.bas e Sorteio/decompile/Sorteio.txt.

## 1. Resultado

AUD-994 demonstra que os oito nomes simbolicos dos builders financeiros sao usados nos blocos de tratamento de erro, como contexto passado ao helper nativo Proc_16_0_4D89D0 do modulo modVBGuard. Cada um dos oito procedimentos tem exatamente uma chamada E8 rel32 nativa para esse helper. O literal com nome do procedimento e seguido do contexto frmSorteioRandomico e das chamadas de Proc_004D89D0 no BAS.

A evidencia nao sustenta que os metodos sejam invocados dinamicamente por nome. Em cada procedimento o bloco que contem o literal e precedido por um GoTo que salta o caminho normal e por um estado de handler (var_4 = &H72 ou &H73). Assim, o nome e contexto de erro.

## 2. Helper

O inventario de simbolos Sorteio/decompile/Sorteio.txt identifica:
- modulo: modVBGuard;
- metodo: Proc_16_0_4D89D0;
- endereco: 0x004D89D0.

O scanner PE procura instrucoes E8 rel32 que alcancem esse endereco e limita cada resultado ao intervalo nativo do procedimento, derivado dos enderecos do inventario de simbolos.

## 3. Matriz dos oito builders

| Procedimento | Nome literal de contexto | Chamada nativa ao modVBGuard | Salto do fluxo normal | Estado de handler |
|---|---|---:|---|---|
| Proc_15_27_4C1B80 | CalcValoresPadraoOLD | 004C2EF8 | 004C2EBC -> 004C310C | 0x73 |
| Proc_15_28_4C31C0 | CalcValoresPadraoComIR | 004C453E | 004C4502 -> 004C4752 | 0x73 |
| Proc_15_29_4C4800 | CalcValoresPadraoSemIR | 004C5B7E | 004C5B42 -> 004C5D92 | 0x73 |
| Proc_15_30_4C5E40 | CalcValoresPadraoSemIR_ate_26122001 | 004C71B8 | 004C717C -> 004C73CC | 0x73 |
| Proc_15_31_4C7480 | CalcValoresPremioGarantido | 004C894F | 004C8913 -> 004C8B63 | 0x72 |
| Proc_15_32_4C8C10 | CalcValoresPremioGarantidoComIR | 004CA0DF | 004CA0A3 -> 004CA2F3 | 0x72 |
| Proc_15_33_4CA3A0 | CalcValoresPremioGarantidoSemIR | 004CB86F | 004CB833 -> 004CBA83 | 0x72 |
| Proc_15_34_4CBB30 | CalcValoresPremioGarantidoSemIR_ate_26122001 | 004CCFFF | 004CCFC3 -> 004CD213 | 0x72 |

## 4. Consequencia para a investigacao de callers

As strings CalcValores... nao devem ser usadas como prova de dispatch por nome: neste contexto elas pertencem ao caminho de erro. AUD-994 elimina essa hipotese especifica de chamada dinamica por nome, mas nao resolve os slots indiretos desconhecidos dos seis builders nao selecionados por Proc_15_24.

A evidencia de dispatch continua:
- Proc_15_29 e Proc_15_33: quatro chamadas indiretas observadas em Proc_15_24 (AUD-989/AUD-990 corrigida).
- Outros seis: slots de dispatch no objeto ainda nao mapeados.
- Chamada direta E8 para os oito entrypoints: nenhuma referencia identificada por AUD-992.
- Nomes dos oito builders: contexto de erro para modVBGuard, nao invocacao dinamica.

## 5. Artefatos

- Script: tools/vb6_rodadas_builder_error_context_audit.py.
- Testes: tools/tests/test_vb6_rodadas_builder_error_context_audit.py.
- Saidas: AUD-994-RODADAS-BUILDER-ERROR-CONTEXT-20270102.json/.csv.

## 6. Limites

A classificacao depende da correlacao entre o BAS decompilado, o inventario de simbolos e os destinos de chamada nativos. Ela nao prova a ausencia de qualquer outro mecanismo de dispatch. Nenhum metodo foi executado e nenhum banco foi conectado.
