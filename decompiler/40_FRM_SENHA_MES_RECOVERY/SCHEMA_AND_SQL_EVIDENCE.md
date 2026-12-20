# Cruzamento SQL e esquema DBBINGO

## SQL recuperado do módulo de senha

No procedimento `Proc_8_0_489B40` (arquivo `basSenhaMes.bas`) há:
- atribuição do nome de tabela `_TabCod`;
- fragmento SQL literal `WHERE Chave = 'Cd_Meta'`;
- descritores/nomes de campo `Chave` e `ULTIMO`;
- criação e uso de objetos ADO/Recordset por chamadas COM late-bound.

A forma lógica mínima observada é:

```sql
SELECT * FROM _TabCod
WHERE Chave = 'Cd_Meta'
```

**Nota:** a linha acima resume os fragmentos observados no assembly; não é transcrição de um arquivo SQL independente nem prova do texto integral, parâmetros, provider ou momento de execução.

## Catálogo DBBINGO disponível

A auditoria estática do arquivo `dbBingo.mdf` registra:
- SHA-256: `4a2c637219ac72d9d4e33d1a75d4602d83c129cdc56bf0642203f7117217a0af`;
- SQL Server 2008 R2, versão interna 661;
- 177 tabelas e 1.279 colunas;
- 527 colunas NOT NULL e 752 nullable;
- zero páginas de dados de usuário observadas no MDF analisado;
- o arquivo LDF correspondente não estava presente nesse conjunto de evidência;
- nenhuma linha de usuário foi exportada.

O subset `dbbingo_mdf_dsx_schema.json` contém apenas nove tabelas usadas em análise DSX. `_TabCod` não aparece nesse subset. Isso **não prova** que a tabela esteja ausente do catálogo completo de 177 tabelas.

Uma auditoria posterior de outra cópia/par MDF-LDF registrou catálogo SQL Server com 177 tabelas, sem PK/FK/UNIQUE/índices/módulos, mas também anotou ressalva de proveniência (criação/modificação em lote em 14/12/2026). Esse catálogo não deve ser tratado automaticamente como estrutura histórica original sem reconciliar a proveniência dos arquivos.

## Matriz de evidências

| Item | Código | Catálogo MDF | Conclusão |
|---|---|---|---|
| `_TabCod` | Referência literal e query em `Proc_8_0` | Não incluída no subset DSX de nove tabelas | Nome requerido pelo código; presença no catálogo completo não certificada aqui |
| `Chave` | Literal no descritor de campo | Não há definição de `_TabCod` disponível neste pacote | Nome de coluna requerido pelo código |
| `Cd_Meta` | Literal do filtro SQL | Nenhum valor de linha exportado | Chave de seleção constante no código |
| `ULTIMO` | Literal no descritor de campo | Tipo/nulabilidade não demonstrados | Campo consumido pelo código; tipo pendente |
| ADO | chamadas late-bound e criação de objetos | MDF não contém módulos de usuário | Provider, connection string e execução não certificados |
| RotinasSQL | três procedimentos: DataEnvironment/Tag, FormataData e controle de versão `META.INI`/`META_SISTEMAS`/`Versao` | sem relação específica com `_TabCod` neste código | Manter como módulo separado; não há CALL direto provado para basSenhaMes |

## Consultas de catálogo seguras (somente metadados)

Executar apenas em cópia autorizada do DBBINGO, com login de leitura e sem selecionar valores de linhas. SQL Server 2008 R2:

```sql
SET NOCOUNT ON;

SELECT
    s.name AS schema_name,
    t.name AS table_name,
    c.column_id,
    c.name AS column_name,
    ty.name AS type_name,
    c.max_length,
    c.precision,
    c.scale,
    c.is_nullable
FROM sys.tables AS t
JOIN sys.schemas AS s ON s.schema_id = t.schema_id
LEFT JOIN sys.columns AS c ON c.object_id = t.object_id
LEFT JOIN sys.types AS ty ON ty.user_type_id = c.user_type_id
WHERE t.name = N'_TabCod'
ORDER BY s.name, t.name, c.column_id;
```

Consulta de existência sem ler dados:

```sql
SELECT s.name AS schema_name, t.name AS table_name
FROM sys.tables AS t
JOIN sys.schemas AS s ON s.schema_id = t.schema_id
WHERE t.name = N'_TabCod';
```

Não executar `SELECT * FROM _TabCod`, não exportar `ULTIMO`, não copiar valores de senha/segredo e não alterar o banco.

## Decisões
1. Não criar tabela `_TabCod` por suposição.
2. Não inferir tipo de `ULTIMO` a partir do literal `****` ou de apresentação mascarada.
3. Não criar procedures ou rotinas SQL de validação/geração de senha.
4. Não alterar Neon nem converter esse código em DDL.
5. A confirmação da tabela exige catálogo de origem autenticado e proveniência conciliada.

## 6. Confirmação complementar fornecida pelo responsável — `_TabCod`

Em 20/12/2026, o responsável pelo projeto confirmou explicitamente a existência da tabela `_TabCod` e informou os campos `CHAVE` e `ULTIMO`. Também informou a linha/chave `Cd_Meta`, mantendo o conteúdo associado a `ULTIMO` mascarado como `***`.

Esta confirmação é registrada como **evidência declarativa do responsável pelo projeto**, distinta de uma inspeção reproduzível do catálogo SQL Server. Para o grafo lógico do código, a existência de `_TabCod` e os nomes `CHAVE`/`ULTIMO` passam a ser considerados confirmados pelo responsável; a extração nominal bruta do catálogo continua pendente para validação independente e proveniência.

| Elemento | Estado atualizado | Limite |
|---|---|---|
| Tabela `_TabCod` | Confirmada pelo responsável | Catálogo bruto ainda não anexado/versionado para reprodução independente |
| Campo `CHAVE` | Confirmado pelo responsável | Tipo, comprimento e nulabilidade não informados |
| Campo `ULTIMO` | Confirmado pelo responsável | Tipo, comprimento e nulabilidade não informados |
| Chave `Cd_Meta` | Informada pelo responsável | É identificador/chave; não expor nem inferir conteúdo secreto |
| Conteúdo associado a `ULTIMO` | Mascarado como `***` | Não consultar, recuperar, registrar ou reproduzir o valor real |

A forma lógica de consulta já observada no código permanece apenas um resumo estático. A confirmação do esquema não demonstra provider, connection string, execução da consulta, nem semântica de autenticação. Não executar consulta de linhas e não alterar SQL Server ou Neon.

### Correção da matriz anterior

As frases anteriores que classificavam a existência de `_TabCod` como não confirmada devem ser lidas com esta ressalva: **a tabela e os dois campos estão confirmados por declaração do responsável; a comprovação independente no catálogo nominal versionado continua pendente**. O subset DSX de nove tabelas não contém `_TabCod`, mas não invalida a confirmação declarativa.


## 7. Corroboração pelo DDL SQL Server original disponível no Library

Foi localizado o arquivo `dbBingo.sql` (DDL SQL Server, 3.148 linhas), em três versões no Library do projeto. A definição de `dbo._TabCod` é idêntica nas versões examinadas:

```sql
CREATE TABLE [dbo].[_TabCod](
    [CHAVE] [varchar](50) NOT NULL,
    [ULTIMO] [varchar](50) NULL
)
```

A definição aparece na região de linhas 2917–2921 do DDL. O script declara banco `dbBingo` em uma versão e `Projeto_Auditoria` em outra; a data de script nos cabeçalhos é 11/12/2026. O arquivo convertido `dbBingo_postgresql18.sql` preserva a mesma estrutura como `varchar(50) NOT NULL` e `varchar(50) NULL`.

**Classificação de evidência atualizada:**
- Existência de `dbo._TabCod`: confirmada no DDL SQL Server e pelo responsável do projeto.
- `CHAVE`: `varchar(50) NOT NULL`, confirmado no DDL.
- `ULTIMO`: `varchar(50) NULL`, confirmado no DDL.
- Chave `Cd_Meta`: informada pelo responsável e também presente como literal no código recuperado.
- Conteúdo real de `ULTIMO`: permanece fora do escopo; o marcador `***` é apenas mascaramento, não dado armazenado verificável.

**Ressalva de proveniência:** o DDL é um script de estrutura SQL Server, não uma extração atual de `sys.tables`/`sys.columns` do MDF anexado. O README de extração do MDF ressalta que a presença de nomes no MDF e a correspondência com o DDL não certificam, isoladamente, que a cópia seja o banco histórico original. Portanto, tipos e nulabilidade estão confirmados pelo DDL disponível; a validação independente contra o catálogo nativo do MDF permanece pendente. Nenhuma linha de `_TabCod` foi consultada.
