# AUD-978 — qryAtuConfigGeralRodada e o UPDATE manual de cmdAtualizar

Data: 2027-01-02
Branch de trabalho: reconstruction/vb6-source-parser-20261230
PE SHA-256: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3
DSX SHA-1: cb29b8f2043ce0500117d80394c4c1df02243f5a

## 1. DSX command

qryAtuConfigGeralRodada, CommDispId 0x4E8, SQL Text:

Update Rodada_Config Set Vl_Cartela = ?, Vl_Serie = ?, Vl_Linha = ?, Vl_Bingo = ?, Vl_Acumulado = ?, Vl_SuperBingo = ?, Qt_BolaMaxima = ?, TipoSerie = ?, Qt_CartJogador = ?, Fl_ValorPremioFixo = ?, TipoRodada = ?

São 11 parâmetros Input, na ordem das colunas acima. O comando não tem Recordset.

## 2. Caminho nativo manual

No listing Ghidra de frmConfigGeralRodada.frm:

- Handler: cmdAtualizar_UnknownEvent_9, entry 0047BCB0.
- SQL começa em 0047BE66 com literal Update Rodada_Config Set Vl_Cartela =.
- As concatenações seguintes acrescentam as colunas na sequência indicada no CSV de crosswalk.
- A string completa é movida para o global 004DC094 em 0047CB1C.
- O receiver é o objeto global 004DC0A8, criado se necessário em 0047CB9D–0047CBAD por __vbaNew2 com descriptor 00419654.
- CLSID em 00419644: {00000514-0000-0010-8000-00AA006D2EA4}, ADODB.Connection.
- O receiver local var_14C chama slot +0x40 em 0047CC08, Connection15.Execute.

O SQL manual contém 13 atribuições, todas sem cláusula WHERE. As primeiras 11 colunas coincidem exatamente com as 11 colunas/ordinais do DSX. As duas atribuições adicionais são Fl_HabilitarPreVenda e Dt_ProxTurno. O DSX 0x4E8 não contém esses dois campos.

## 3. Crosswalk dos 11 campos comuns

Os getters/controles nativos são confirmados pelo ObjectInfo da AUD-970. Os 11 campos DSX correspondem em ordem a:

1. Vl_Cartela ← txtVl_Cartela, getter +0x32C.
2. Vl_Serie ← txtVl_Serie, getter +0x334.
3. Vl_Linha ← txtVl_Linha, getter +0x33C.
4. Vl_Bingo ← txtVl_Bingo, getter +0x344.
5. Vl_Acumulado ← txtVl_Acumulado, getter +0x34C.
6. Vl_SuperBingo ← txtVl_SuperBingo, getter +0x354.
7. Qt_BolaMaxima ← txtQt_BolaMaxima, getter +0x35C.
8. TipoSerie ← cboTipoSerie, getter +0x364.
9. Qt_CartJogador ← txtQt_CartJogador, getter +0x374.
10. Fl_ValorPremioFixo ← resultado late-bound de cboTipoRodada, getter +0x37C.
11. TipoRodada ← resultado late-bound de cboTipoRodada, getter +0x37C.

Os dois campos adicionais do SQL manual são: Fl_HabilitarPreVenda ← chkHabilitarPreVenda (+0x380) e Dt_ProxTurno ← txtDt_ProxTurno (+0x388) + txtHr_ProxTurno (+0x384).

## 4. Natureza da relação

A correspondência é forte no nível de tabela, colunas, ordem e contexto do form: 11/11 colunas DSX coincidem com o prefixo do SQL manual; o SQL manual estende o conjunto com dois campos. Ambos atualizam Rodada_Config sem WHERE. O caminho observado, porém, é Connection.Execute com SQL dinâmico; não há callsite CommDispId 0x4E8 nem chamada ao Command designer. Classificação: manual_connection_execute_column_superset_match, não designer_command_invocation_confirmed.

O significado do temporário 0x8003/ramo de Fl_ValorPremioFixo e os membros late-bound 0x2E/0x2F continuam não resolvidos (AUD-468/AUD-971). Não transferir nomes de propriedades de outros controles.

## 5. Consequência para os pendentes

qryAtuConfigGeralRodada sai do conjunto sem relação manual e passa para correlação SQL manual. Os outros três comandos de configuração continuam sem caller/SQL manual corroborado. A matriz atualizada dos restantes é AUD-979.

## 6. Limitações

A evidência é estática. Nenhum banco, SQL, provider, COM ou aplicação foi executado. A correspondência de colunas não prova que o DataEnvironment Command seja chamado; o handler executa uma string dinâmica por Connection.Execute. A cardinalidade da tabela Rodada_Config e a semântica de negócio não foram validadas.
