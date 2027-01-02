# AUD-992 - varredura de chamadas diretas aos oito builders Rodadas

Data: 2027-01-02
Branch: reconstruction/vb6-source-parser-20261230
Binary SHA-256: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3
Entrada: AUD-986 e AUD-984.

## 1. Resultado

A varredura de toda a secao PE .text nao encontrou nenhuma instrucao E8 rel32 cujo destino seja o adjustor prefix, o dispatch entry ou o corpo de qualquer um dos oito builders Rodadas. Resultado: zero referencias diretas para os oito procedimentos.

Isso e coerente com os dois caminhos ativos identificados em AUD-989: Proc_15_29 e Proc_15_33 sao chamados por dispatch indireto de vtable (AUD-990), nao por call rel32. Os seis outros builders nao possuem caller nomeado na listagem BAS e nao receberam referencia call rel32 para os seus entrypoints nesta varredura. Seus offsets de dispatch indireto permanecem desconhecidos apos a correcao AUD-990; portanto, nao foram excluidos do caminho de chamada indireta.

## 2. Escopo exato

Para cada metodo registrado em AUD-986, a ferramenta procura instrucoes E8 rel32 que tenham como destino qualquer um destes enderecos:
- prefix_va: inicio do adjustor thunk;
- dispatch_entry_va: entrada JMP do thunk apontada pela tabela de metodos;
- procedure_target_va: corpo nativo do procedimento.

Cada candidato e redecodificado com Capstone. O scan e restrito a .text e a chamadas diretas relativas E8; nao e uma busca universal de todos os mecanismos de chamada x86.

## 3. Resultado por metodo

| Metodo | Indice | Direct E8 calls |
|---|---:|---:|
| Proc_15_27_4C1B80 | 31 | 0 |
| Proc_15_28_4C31C0 | 32 | 0 |
| Proc_15_29_4C4800 | 33 | 0 |
| Proc_15_30_4C5E40 | 34 | 0 |
| Proc_15_31_4C7480 | 35 | 0 |
| Proc_15_32_4C8C10 | 36 | 0 |
| Proc_15_33_4CA3A0 | 37 | 0 |
| Proc_15_34_4CBB30 | 38 | 0 |

## 4. Correlacao

- AUD-984 identifica callers nomeados no BAS somente para Proc_15_29 e Proc_15_33.
- AUD-989 mostra que Proc_15_24 escolhe esses dois helpers por TipoRodada.
- AUD-990 encontra duas chamadas indiretas para cada um desses dois helpers nos offsets observados 0x784 e 0x794. Os slots dos outros seis metodos nao foram mapeados.
- AUD-992 nao encontra call rel32 para nenhum dos oito corpos, prefixos ou dispatch entries.

A conclusao e que os callsites estaticos conhecidos para os dois builders selecionados sao dispatch indireto. Para os outros seis, a combinacao de ausencia de caller nomeado, ausencia nos slots indiretos previstos e ausencia de call rel32 e evidencia de que nao ha chamada estatica identificada no executavel examinado.

## 5. Limites

A ausencia de E8 rel32 nao prova que um metodo nunca possa ser invocado. Outros mecanismos podem existir: dispatch indireto em outros offsets, chamadas por ponteiros carregados dinamicamente, aliases, reflection/IDispatch ou codigo gerado em runtime. AUD-992 nao exclui esses mecanismos. Nenhum metodo foi executado e nenhum banco foi conectado.

## 6. Artefatos

- Script: tools/vb6_rodadas_builder_direct_call_scan.py.
- Teste: tools/tests/test_vb6_rodadas_builder_direct_call_scan.py.
- Saidas: AUD-992-RODADAS-BUILDER-DIRECT-CALL-SCAN-20270102.json/.csv.
