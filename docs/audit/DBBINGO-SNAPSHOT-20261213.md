# Evidência DB-001 — Snapshot de metadados do dbBingo

**Status:** inventário de metadados concluído; reconstrução da persistência permanece parcial/bloqueada pela ausência de dados e corpos T-SQL.

## 1. Proveniência e identidade

| Campo | Valor |
|---|---|
| Arquivo examinado | `AUDITORIA_DATABASE_COMPLETA.txt.rpt` |
| Bytes | 3.675.866 |
| Linhas | 1.688 |
| SHA-256 | `62e8bd3414d5e0c6339d89552c16162e0b723e3b72b435f747cda4face474da3` |
| Banco lógico no relatório | `dbBingo` |
| database_id | 5 |
| create_date do banco | 2026-12-11 00:25:57.537 |
| Data/hora da extração | 2026-12-13 00:53:29.970 |
| Status no rodapé | `READ-ONLY INVENTORY COMPLETED` |

O nome físico informado na solicitação foi `vbBingo.mdf`, mas o relatório identifica o banco lógico como `dbBingo` e não apresenta o caminho de `sys.database_files`. A associação entre o arquivo físico informado e o banco lógico ainda precisa ser confirmada. O artefato efetivamente examinado nesta etapa é o relatório `.rpt`; nenhum MDF/BAK foi recebido.

**Importante:** o rodapé descreve a extração como read-only, mas a propriedade do banco é `is_read_only = 0`. O banco não estava marcado como somente leitura no momento descrito pelo relatório. A auditoria aqui executada não abriu conexão nem alterou o banco.

## 2. Propriedades e contagens

| Propriedade | Resultado |
|---|---|
| Compatibility level | 80 |
| Collation | `Latin1_General_CI_AS` |
| Recovery model | SIMPLE |
| State | ONLINE |
| User access | MULTI_USER |
| Page verify | TORN_PAGE_DETECTION |
| Objetos listados | 177, todos no schema dbo |
| Colunas dos 177 objetos listados | 1.279 |
| Colunas adicionais de `dtproperties` | 7 |
| Total de linhas no inventário de colunas | 1.286 |
| Nomes com prefixo `view_` | 8 |

A contagem dos objetos listados e de suas colunas (177/1.279) coincide com a contagem do DDL histórico `dbBingo.sql`. As sete colunas adicionais pertencem a `dtproperties`, que aparece no inventário de colunas, mas não na lista dos 177 objetos de negócio. A igualdade agregada não substitui uma comparação coluna a coluna.

Os oito nomes com prefixo `view_` não devem ser classificados automaticamente como views. O DDL histórico declara esses objetos com `CREATE TABLE`; o inventário de objetos deste relatório não fornece `type_desc` para cada objeto de negócio.

Os objetos listados foram criados em 2004-06-13, entre 21:01:09.937 e 21:21:41.217. A data de criação registrada do banco é 2026-12-11. A diferença é observada, mas não prova por si só restore, attach ou migração.

## 3. Constraints, índices e módulos

| Seção do relatório | Registros |
|---|---:|
| Constraints | 1 |
| Foreign keys | 0 |
| Check constraints | 0 |
| Default constraints | 1 |
| Rules | 0 |
| Linhas de colunas de índice | 2 |
| Definições na seção de objetos | 1 |
| Parâmetros de objetos | 0 |
| Triggers | 0 |
| Dependências | 0 |
| Synonyms | 0 |

O único registro de chave/índice é `dbo.dtproperties.pk_dtproperties`, uma PK clustered/unique composta pelas colunas `id` e `property`. O único default é `DF__dtpropert__versi__208CD6FA` em `dtproperties.version`, com definição `(0)`. A única coluna IDENTITY identificada é `dtproperties.id`; não foram identificadas colunas calculadas.

Consequentemente, o inventário não mostra PK, FK, índice ou default nas tabelas de negócio examinadas. A seção de definições retornou somente o default constraint de `dtproperties`; as seções de parâmetros, triggers e dependências vieram vazias. O relatório não contém o corpo de `sp_SORTEIO` nem permite concluir que o procedimento não exista em outro banco, backup ou script de implantação.

O relatório não contém linhas de dados, contagens de registros, histórico de rodadas, bolas sorteadas ou registros de ganhadores.

## 4. Estruturas diretamente ligadas ao sorteio

### `BolasRodada` — 5 colunas

| Coluna | Tipo | Nulidade | Identity / computed / default |
|---|---|---|---|
| Chave | int | NOT NULL | Não / Não / Não |
| ID_Rodada | int | NOT NULL | Não / Não / Não |
| BolaNum | tinyint | NOT NULL | Não / Não / Não |
| BolaSorteada | tinyint | NOT NULL | Não / Não / Não |
| Fl_Cancelada | int | NOT NULL | Não / Não / Não |

Não há PK, FK ou índice para `BolasRodada` no inventário. `Chave` não é IDENTITY e não possui DEFAULT; `BolaNum` também não é IDENTITY, coluna calculada ou DEFAULT.

### `GanhadoresRodada` — 6 colunas

| Coluna | Tipo | Nulidade |
|---|---|---|
| ID_Rodada | int | NOT NULL |
| Cd_Jogada | int | NULL |
| Cd_Jogador | int | NOT NULL |
| Cd_Cartela | int | NOT NULL |
| Fl_Cancelada | char(10) | NULL |
| Vl_Premio | money | NOT NULL |

`GanhadoresRodada.Fl_Cancelada` é `char(10) NULL`, enquanto `BolasRodada.Fl_Cancelada` é `int NOT NULL`. Não se deve presumir representação ou semântica comum para esses campos.

### `Rodadas` — 38 colunas

Campos relevantes confirmados: `ID_Rodada int NOT NULL`, `Dt_FimRodada datetime NULL`, `StatusRodada tinyint NOT NULL`, `Fl_Estornada smallint NULL`, `Dt_IniSorteio datetime NULL`, `Fl_Interrompida smallint NOT NULL` e `ID_Programacao int NULL`.

O parâmetro de saída ADO `FimRodada` não é uma coluna de `Rodadas`. `Dt_FimRodada` é um campo físico candidato para correlação, mas não há evidência que demonstre equivalência entre ambos.

### Outras estruturas

- `JOGADOR`: 46 colunas; `CREDITOS`, `PREMIOS`, `SALDOINICIAL` e `PremioLiquido` são `money NOT NULL`.
- `PremiosGanhos`: 5 colunas; `ID_Rodada`, `Cd_Jogador`, `Cd_Jogada` e `Vl_Premio` aceitam NULL.
- `Rodada_Jogadas`: 4 colunas.
- `Rodada_Jogadores`: 6 colunas.
- `Cartelas`: 25 colunas.

Essas estruturas confirmam o modelo físico disponível, não as regras de cálculo, gravação ou transação.

## 5. Correlação com o binder ADO de `sp_SORTEIO`

O binder já reconstruído no executável tem três parâmetros Input (`ID_Rodada`, `BolaSorteada`, `Fl_Cancelar`) e quatro Output (`Cd_Jogada`, `Qt_JogadoresParaBater`, `Cartela`, `FimRodada`). Não há parâmetros explícitos `Chave` ou `BolaNum`.

Se esse comando gravar em `BolasRodada`, os valores obrigatórios `Chave` e `BolaNum) terão de ser produzidos internamente pelo procedimento ou por outro mecanismo. Isso é uma inferência condicional baseada no esquema e no binder, não prova de que `sp_SORTEIO` faça INSERT/UPDATE.

O esquema confirma que `GanhadoresRodada` e `JOGADOR.PREMIOS` têm campos compatíveis com a rotina de finalização já observada estaticamente. Não demonstra quais linhas são atualizadas, a fórmula aplicada, a ordem das operações ou a transação.

## 6. Pendências resultantes

1. Confirmar se o arquivo físico `vbBingo.mdf` corresponde ao banco lógico `dbBingo`; o relatório não fornece o caminho dos arquivos de banco.
2. Obter, em cópia autorizada e isolada, o MDF/BAK ou scripts de implantação que contenham as definições T-SQL de `sp_SORTEIO`, `sp_FinalizaRodada` e demais procedures relacionadas.
3. Comparar individualmente as 1.279 colunas do snapshot com o DDL, não apenas as contagens agregadas.
4. Recuperar INSERT/UPDATE, geração de `Chave`, derivação de `BolaNum` e conversão de `Fl_Cancelar`/ `Fl_Cancelada`.
5. Reconstruir transação, atomicidade, idempotência, cancelamento, rollback e recuperação.
6. Correlacionar `FimRodada`, `Rodadas.Dt_FimRodada`, `GanhadoresRodada`, `PremiosGanhos` e `JOGADOR.PREMIOS` sem presumir equivalência por nome.

## 7. Parser reproduzível

Foi criado `tools/audit/parse_db_bingo_report.py`. O parser usa somente a biblioteca padrão do Python, lê o relatório localmente e gera `summary.json`, `objects.csv` e `columns.csv`. Não abre conexão SQL e não executa comandos no banco.

Uso:

```bash
python tools/audit/parse_db_bingo_report.py AUDITORIA_DATABASE_COMPLETA.txt.rpt --out-dir audit-output
```

Validação executada no arquivo fornecido: 177 objetos, 1.279 colunas dos objetos listados, 7 colunas de `dtproperties`, 1.286 linhas de colunas no total; SHA-256 reproduzido. O código original descompilado e os binários não foram modificados.
