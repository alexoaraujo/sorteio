# AUD-997 - escritor condicional de Rodada_Config.Vl_Acumulado

Data: 2027-01-02
Branch: reconstruction/vb6-source-parser-20261230
Sorteio.exe SHA-256: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3
ADO TypeLib SHA-256: 057843d205760d3cb4d2fce367647c3a850ccbf882cb33ecdcbcee5db9e95b62

## 1. Resultado

AUD-997 prova um escritor nativo de Rodada_Config.Vl_Acumulado em Proc_15_35_4CD2C0, cujo contexto de erro e FinalizarVenda. O comando copia o valor persistido em Rodadas.Vl_Acumulado para Rodada_Config.Vl_Acumulado e usa ID_Rodada dinamico. O comando e executado somente quando TipoRodada e 2 (Padrao) ou 3 (Premio Garantido). Para TipoRodada 0, 1 ou 4 o fluxo desvia antes do UPDATE.

## 2. SQL recuperado dos BSTRs

| VA BSTR | Texto |
|---|---|
| 00421B70 | UPDATE Rodada_Config Set Rodada_Config.Vl_Acumulado = Rodadas.Vl_Acumulado |
| 00421C0C | FROM Rodada_Config, Rodadas |
| 00421C4C | WHERE Rodadas.ID_Rodada = |

Consulta simbolica completa:

~~~sql
UPDATE Rodada_Config Set Rodada_Config.Vl_Acumulado = Rodadas.Vl_Acumulado FROM Rodada_Config, Rodadas WHERE Rodadas.ID_Rodada = __vbaStrI4(Me+0x70)
~~~

Os tres BSTRs foram decodificados pelo prefixo de comprimento e cada um tem uma referencia no intervalo nativo de Proc_15_35.

## 3. Condicao de execucao

| VA | Instrucao nativa | Significado |
|---|---|---|
| 004CD729 | cmp [edx+0x78], 2 | TipoRodada == 2? |
| 004CD72D | je 004CD73C | executa o UPDATE |
| 004CD732 | cmp [eax+0x78], 3 | TipoRodada == 3? |
| 004CD736 | jne 004CD8AB | qualquer outro valor desvia |

AUD-989 identifica Me+0x78 como TipoRodada:
- 2 = Padrao: UPDATE alcancavel.
- 3 = Premio Garantido: UPDATE alcancavel.
- 4 = Especial (Premio Garantido): UPDATE nao alcancavel neste caminho.
- 0 e 1 tambem desviam.

Antes do gate existe uma chamada em 004CD719 para Proc_15_23_4BF5E0. O significado interno completo dessa chamada nao e necessario para a leitura dos comparadores imediatos, mas a ordem temporal do escritor em relacao aos builders ainda nao foi estabelecida.

## 4. Identificador e chamada ADO

- Me+0x70 = ID_Rodada (AUD-960).
- O valor e convertido por __vbaStrI4 na chamada 004CD7A5.
- BSTR final e armazenado no global 004DC094.
- Connection global: 004DC0A8.
- Connection.Execute: callsite 004CD858, vtable byte offset 0x40 (AUD-951).
- TypeLib: Execute(CommandText BSTR, RecordsAffected VARIANT*, Options LONG default -1) -> _Recordset*.
- O callsite usa RecordsAffected como VT_ERROR / DISP_E_PARAMNOTFOUND e Options = -1.
- O retorno _Recordset* nao e usado como fonte do acumulado; o comando e um UPDATE.

## 5. Semantica do UPDATE

O FROM e composto por Rodada_Config, Rodadas e o WHERE filtra somente Rodadas.ID_Rodada. Nao ha predicado de join entre Rodada_Config e Rodadas. Para a linha Rodadas selecionada:
- se Rodada_Config tiver uma linha, essa linha recebe o acumulado;
- se tiver varias linhas, todas as linhas de configuracao sao elegiveis para atualizacao;
- se estiver vazia, nenhuma linha e atualizada.

A DDL do snapshot confirma Rodadas.Vl_Acumulado como money NOT NULL (default 0) e Rodada_Config.Vl_Acumulado como money NULL sem DEFAULT. O UPDATE pode preencher o campo de configuracao com valor nao nulo quando o ramo e executado, mas nao insere uma linha de configuracao.

## 6. Consequencias para os builders

AUD-996 demonstra que os builders leem A/AL de Rodada_Config.Vl_Acumulado. AUD-997 mostra uma rota que sincroniza esse campo a partir de Rodadas.Vl_Acumulado, mas somente para TipoRodada 2 e 3. Como Proc_15_33 atende TipoRodada 3 e 4 (AUD-989), o caso TipoRodada 4 usa o mesmo builder sem passar por este escritor.

Nao se conclui que TipoRodada 4 sempre tenha acumulado nulo ou incorreto. AUD-998 localiza outros caminhos: a tela frmConfigGeralRodada permite atualizacao manual de Vl_Acumulado e sp_SORTEIO_Ganhadores zera o campo apos pagamento de acumulado em uma vitoria de 15 bolas. Esses caminhos nao provam uma sincronizacao automatica do acumulado corrente para TipoRodada 4. A conclusao estrita desta auditoria e que o escritor Proc_15_35 tem gate 2/3.

O comando nao escreve Vl_Linha nem Vl_Bingo. Esses campos continuam nullable e sem DEFAULT no snapshot DDL.

## 7. Busca de escritores

Na listagem Sorteio/decompile/Sorteio.bas foi encontrado um literal de UPDATE para Rodada_Config.Vl_Acumulado e nenhum literal INSERT INTO Rodada_Config. A busca separada sobre 34 branches remotas retornou zero INSERT [INTO] Rodada_Config. A mesma busca retornou zero UPDATE contiguo de Vl_Linha/Vl_Bingo, mas esse negativo foi um falso negativo: a tela frmConfigGeralRodada monta os campos por fragmentos BSTR separados e as procedures tambem distribuem as atribuicoes em varias linhas. AUD-998 supersede essa conclusao negativa e documenta os escritores. Nenhum INSERT foi encontrado no conjunto de SQLs de procedures extraido para AUD-998; isso nao prova que nao exista seed externo/manual.

## 8. Artefatos e limites

- Script: tools/vb6_rodada_config_accumulator_sync_audit.py.
- Testes: tools/tests/test_vb6_rodada_config_accumulator_sync_audit.py.
- Saida: AUD-997-RODADA-CONFIG-ACCUMULATOR-SYNC-20270102.json.
- Nenhum SQL foi executado e nenhum banco foi conectado.
