# AUD-779 — Chave de dbo.Programacao e limite de unicidade do filtro Data — 2026-12-31

## Objetivo

Verificar se a consulta por igualdade em `Recordset.Filter = "Data = ..."` usada por `cmdProcessar` tem suporte de unicidade declarado no DDL versionado.

## Fonte

- `decompiler/SQL/scripts/dbo.Programacao.Table.sql`, blob `b7443fe21218bfc213f328966a402d6133d816fe`.
- `frmProgramacao.frm`, blob `42e535ab11414f132102f91edf6b1a81dade9f61`.

## Evidência do DDL

A tabela `dbo.Programacao` declara:
- `ID_Programacao int IDENTITY(1,1) NOT NULL`;
- chave primária clustered `PK_Programacao` composta somente por `ID_Programacao`;
- coluna `Data smalldatetime NULL`;
- o bloco CREATE TABLE não declara UNIQUE constraint ou índice único sobre `Data`.

O filtro do procedimento é igualdade na coluna `Data`. O DDL da tabela consultado não garante que uma data identifique no máximo um registro.

## Consequência para a reconstrução

A descrição “upsert por Data” deve permanecer uma aproximação comportamental:
- EOF=True: o código chama AddNew;
- EOF=False: o código não chama AddNew, mas atribui os onze campos e chama Update no Recordset filtrado.

Se mais de uma linha corresponder ao filtro, o resultado depende da semântica do cursor/provider e da configuração do Recordset; a análise estática atual não determina qual linha será atualizada nem se múltiplas linhas são expostas.

## Limites

- A conclusão refere-se ao DDL `CREATE TABLE` versionado e consultado.
- Não exclui que exista índice criado separadamente em outro script/ambiente.
- Não comprova cardinalidade real dos dados.
- Não comprova que o filtro Recordset seja traduzido para uma consulta SQL com o mesmo plano/cardinalidade.
- Não foram consultados dados de produção nem executadas consultas.

## Próxima etapa

1. Pesquisar scripts versionados de índices/constraints adicionais para `dbo.Programacao`.
2. Verificar se procedures de manutenção aplicam regra funcional de unicidade.
3. Manter a implementação moderna sem `UNIQUE(Data)` até haver evidência de regra de negócio e validação dos dados históricos.

## Salvaguardas

Somente DDL versionado foi lido. Nenhum banco foi conectado, nenhum SELECT foi executado e nenhum dado foi alterado.
