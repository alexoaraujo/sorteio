# Auditoria do dbBingo.mdf original

## Proveniência e escopo

- Arquivo recebido: dbBingo.mdf
- Tamanho: 2.359.296 bytes (2,25 MiB)
- SHA-256: 4a2c637219ac72d9d4e33d1a75d4602d83c129cdc56bf0642203f7117217a0af
- Formato: SQL Server 2008 R2, versão interna 661
- Páginas: 288 × 8 KiB
- Escopo: catálogo do sistema e metadados. Nenhuma linha de usuário foi exportada.

## Catálogo recuperado

| Métrica | Resultado |
|---|---:|
| Tabelas de usuário | 177 |
| Colunas | 1.279 |
| Colunas NOT NULL | 527 |
| Colunas nullable | 752 |
| Rowsets de usuário | 177 |
| Estimativa de linhas dos rowsets | 0 |
| Páginas de dados de usuário | 0 |
| Entradas de heap | 177 |
| Índices não-heap | 0 |
| Views/procedures de usuário no catálogo | 0 |

Os nomes iniciados por view_ aparecem como objetos U (tabelas), não como views. O catálogo de arquivos registra um arquivo DATA e um arquivo LOG separado (dbBingo_log, 104 páginas); somente o MDF foi fornecido. Não foi executado attach, recovery nem DBCC CHECKDB.

## Comparação read-only com Neon

A comparação com a branch main do projeto dbbingo encontrou correspondência exata de 177 tabelas e 1.279 colunas, incluindo nome, ordem, tipo normalizado, comprimento, precisão, escala e nullability.

- MD5 de nomes/ordem: 39fdcc4f191d2046678b73300d1b5ddc
- MD5 do schema normalizado completo: 0fbb925807214ee58777e5afb6c0614a
- Neon: 0 views, 0 routines, 0 indexes e 0 foreign keys.
- Neon contém 788 CHECK guards (527 de nullability e 261 de faixa numérica). São guards/emulações do lado PostgreSQL; não devem ser tratados automaticamente como regras de negócio originais nem removidos sem revisão.

## Impacto nos Marcos

- Marco 01: dbBingo.mdf passa a integrar o inventário de fontes, com hash e versão identificados.
- Marco 03: o catálogo original confirma a estrutura do banco Neon; a base de conhecimento ganha fingerprint verificável.
- Marco 05: foi preparado o subset de 9 tabelas/109 colunas relevantes ao DSX. O workflow confronta 17 comandos SQL pendentes com o schema e classifica 5 chamadas a stored procedures cujos corpos não estão neste MDF.
- Os 23 comandos DSX continuam pendentes até que seus callsites/receptores runtime sejam demonstrados. Schema match não prova execução COM.
- MethodLinks +6F8/+6FC, produtor IStream 0040D8FC e receptor externo permanecem sem confirmação final.

## Limitações e segurança

Este MDF é evidência de schema, não de dados operacionais: os 177 rowsets têm estimativa de zero linhas e as unidades de alocação reportam zero páginas de dados. O LDF separado não foi fornecido. Não foram lidos/exportados valores de linhas, senhas, PII ou segredos. Nenhuma escrita foi realizada no Neon.
