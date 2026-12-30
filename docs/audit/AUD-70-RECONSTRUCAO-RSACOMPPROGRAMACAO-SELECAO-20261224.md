# AUD-70 — Reconstrução do conjunto rsAcompProgramacao e vínculo de seleção — 2026-12-24

## Escopo
Continuidade da análise estática de `qryBINGO.bas` e `frmSorteioRandomico.frm`, sem executar o sistema legado, alterar banco original, instalar componentes ou modificar o executável original.

## Evidência recuperada

### 1. Construção e execução da consulta
A rotina `Proc_11_8_4A7190(arg_C)`, em `qryBINGO.bas` (endereço recuperado `0x004A7190`), contém a consulta SQL que abastece a lista de programação. A consulta é construída e passada ao objeto COM criado dinamicamente; o trecho de criação/execução e tratamento de erro está entre as linhas recuperadas 794–840.

A consulta textual confirmada é:

```sql
Select Top 8
  ID_Programacao,
  Convert(varchar(10), Data, 103) + ' ' + Convert(varchar(5), Data, 114) as Dt,
  TpRodada.Descricao As TipoRodada,
  Cd_Rodada,
  Vl_Linha,
  Vl_Bingo,
  Fl_HabilitarPreVenda,
  Fl_HabilitarVendaAntecipada,
  Situacao,
  StProgramacao.Descricao as DescSituacao
From Programacao Prog
left join DescTipoRodada TpRodada
  on TpRodada.Cd_TipoRodada = TipoRodada
left join DescSituacaoProgramacao StProgramacao
  on StProgramacao.Cd_SituacaoProgramacao = Situacao
Where Data > getDate()
  and Situacao <> 2
Order By Data
```

A mesma sequência textual aparece em `strings.txt` nos endereços `0x0041E278` a `0x0041E780`, corroborando a reconstrução de strings e concatenação feita pelo decompiler.

### 2. Contrato de dados recuperado
- Limite explícito: oito linhas (`TOP 8`).
- Elegibilidade temporal: `Data > getDate()`; igualdade com o instante corrente não é incluída.
- Exclusão explícita: `Situacao <> 2`.
- Ordenação: `ORDER BY Data`; não há critério secundário explícito para empates.
- As duas descrições são obtidas por `LEFT JOIN`, portanto a ausência de linha correspondente nas tabelas de descrição não elimina por si só a programação.
- `Dt` é um texto de apresentação formatado como dia/mês/ano e hora/minuto; não é a chave.
- `ID_Programacao` e `Cd_Rodada` são campos distintos e ambos são consumidos na rotina de seleção.

A consulta não contém `DISTINCT`, paginação adicional ou desempate por ID. Não se deve acrescentar essas regras à reconstrução sem contrato versionado.

### 3. Caminho da seleção
Em `frmSorteioRandomico.frm`, `Proc_15_46_4D6DA0`:
1. chama `Proc_11_8_4A7190(global_102)` e mantém o objeto retornado em `global_104`;
2. verifica o estado/linha corrente do objeto;
3. lê os campos `ID_Programacao` e `Cd_Rodada` separadamente;
4. grava valores numéricos em `global_102` e `global_96`;
5. converte a data selecionada para atualizar `global_68` e o rótulo `lblProxSorteio` no formato `Próx dd/mm - hh:mm:ss`.

No ramo sem linha válida, limpa a seleção, zera `global_102`, `global_96` e `global_68`, e restaura o rótulo para `Próx`.

O código confirma o contrato funcional da seleção e do estado vazio. Os nomes semânticos dos membros COM ainda não estão resolvidos: o decompiler expõe chamadas `UnkVCall_...` e DISPIDs. Não atribuir nomes de propriedades/métodos a essas chamadas sem TypeLib/metadata verificável.

### 4. Identificação dos objetos COM — limite atual
A rotina usa `CreateObject(global_0041C3E0)` para criar objetos intermediários e `CreateObject(global_0041A6EC)` para o objeto associado ao conjunto de resultados. A busca textual no snapshot de fontes não revelou os valores literais desses dois globais. O nome local `rsAcompProgramacao` aparece na rotina de tratamento de erro, mas isoladamente não prova ProgID ou classe COM.

Assim, embora a forma de uso seja compatível com um fluxo de consulta/recordset ADO, a identificação exata dos ProgIDs e a natureza exata de cada objeto permanecem pendentes de recuperação dos dados globais/TypeLib. Não registrar como fato que os globais são `ADODB.Connection`, `ADODB.Command` ou `ADODB.Recordset` até localizar evidência direta.

## Contrato recomendado para a reconstrução
- Preservar a consulta e seus filtros enquanto não houver mudança funcional aprovada.
- Manter `ID_Programacao` como chave persistente da seleção e `Cd_Rodada` como identificador separado.
- Manter `Data` como valor temporal tipado; `Dt` é somente apresentação.
- Tratar descrições ausentes sem descartar a linha.
- Reproduzir o estado vazio explicitamente, limpando seleção e IDs associados.
- Para uma implementação nova, acrescentar um desempate determinístico somente como mudança deliberada e testada, não como alegação de comportamento legado.

## Testes de regressão obrigatórios
1. Zero, uma e oito linhas elegíveis.
2. Mais de oito linhas: somente as oito primeiras pela ordenação legada.
3. Programação com `Data = GETDATE()` versus data estritamente futura.
4. `Situacao = 2` excluída; demais códigos elegíveis sem inferir seu significado.
5. Linhas sem correspondência nas tabelas de descrição preservadas pelo LEFT JOIN.
6. Duas programações na mesma data com IDs e códigos de rodada diferentes.
7. Seleção atualiza os dois identificadores corretos, sem usar o texto `Dt` como chave.
8. Limpar seleção zera ambos os identificadores e restaura o rótulo `Próx`.
9. Datas/horas e apresentação sob configurações regionais distintas.
10. Empates em `Data`: documentar a ordem não determinística do legado e testar qualquer novo desempate como alteração explícita.

## Pendências
- Recuperar o valor efetivo de `global_0041C3E0` e `global_0041A6EC` a partir de metadados do executável/decompiler.
- Resolver DISPIDs e VCalls do controle `SSOleDBCombo` por TypeLib confiável.
- Recuperar linhas reais de `DescSituacaoProgramacao` somente de cópia/backup autorizado; o código 2 é excluído, mas seu rótulo não está demonstrado.
- Confirmar origem da conexão e associação de dados do combo sem consultar ou alterar bancos originais.

## Integridade
Análise somente de arquivos do workspace e fontes recuperadas. Nenhum write em banco original, nenhuma alteração em `Sorteio.exe`, nenhuma instalação ou alteração de Registro foi realizada nesta etapa.
