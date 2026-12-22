# Auditoria das consultas ADO de leitura

**Escopo:** cinco consultas Recordset e a consulta de data do servidor no inventário ADO recuperado do VB6.  
**Base de evidência:** `decompiler/15_SORTEIO_EXE/03_CONTRATOS/COMANDOS_ADO.csv`, `PARAMETROS_ADO.csv` e os contratos transcritos em `python_qt/ado_inventory.py`.  
**Método:** leitura estática. Nenhuma consulta foi executada contra banco de dados.

## 1. Matriz de consultas

| Contexto | Binder VA | Tipo ADO | Call site Recordset.Open | Parâmetros | Resultado observável |
|---|---:|---|---:|---:|---|
| `Dt_Servidor` | `0x004A1DE0` | `adCmdUnknown` (0) | `0x004A211A` | nenhum | `Dt_Atual = GETDATE()` |
| `rsPausa` | `0x004A25E0` | `adCmdText` (1) | `0x004A2C9D` | `ID_Rodada` adInteger Input | linhas de `Rodadas_Pausadas.*` e `UsuPausa` |
| `rsAcompProgramacao` | `0x004A7190` | `adCmdText` (1) | `0x004A7801` | nenhum | até oito programações futuras |
| `VerStatusRodada` | `0x004A7BA0` | `adCmdText` (1) | `0x004A82B6` | `ID_Rodada` adInteger Input | status da rodada e data/hora do servidor |
| `rsQtJogadorRodada` | `0x004A8C20` | `adCmdText` (1) | `0x004A91B2` | nenhum | contagem distinta de jogadores em Cartelas |
| `rsInfoRodadaAtual` | `0x004AC310` | `adCmdText` (1) | `0x004AC8C3` | nenhum | registro de maior ID_Rodada |

Os endereços de erro `Err.Number`/`Err.Raise` estão no CSV de origem e no mapa `ADO_CALL_SITES`. A consulta `Dt_Servidor` é aberta por Recordset; não deve ser reclassificada como `Connection.Execute`.

## 2. SQL e dependências por consulta

### 2.1 `rsPausa`

```sql
SELECT Rodadas_Pausadas.*,
       Usuarios.Apelido AS UsuPausa
FROM Rodadas_Pausadas
LEFT JOIN Usuarios
  ON Usuarios.Cd_Usuario = Rodadas_Pausadas.Cd_UsuPausa
WHERE ID_Rodada = ?
```

- Tabelas: `Rodadas_Pausadas`, `Usuarios`.
- Colunas explicitamente referenciadas: `Rodadas_Pausadas.ID_Rodada`, `Rodadas_Pausadas.Cd_UsuPausa`, `Usuarios.Cd_Usuario`, `Usuarios.Apelido`.
- `Rodadas_Pausadas.*` significa que o consumidor recebe todas as colunas presentes no schema em runtime; a lista completa não é determinada por esse SQL.
- O `LEFT JOIN` permite linha de pausa mesmo sem linha correspondente em `Usuarios`; nesse caso, `UsuPausa` pode ser NULL.
- Não há ordenação explícita. Não presumir ordem cronológica.
- O filtro usa parâmetro ADO `ID_Rodada`, adInteger Input, size 4.

### 2.2 `VerStatusRodada`

```sql
SELECT
  (SELECT StatusRodada
   FROM Rodadas
   WHERE ID_Rodada = ?) AS StatusRodada,
  GETDATE() AS Dt
```

- Tabela: `Rodadas`.
- Colunas explícitas: `Rodadas.ID_Rodada`, `Rodadas.StatusRodada`.
- Parâmetro: `ID_Rodada`, adInteger Input, size 4.
- A subconsulta escalar não retorna status quando não há linha correspondente; o resultado pode ser NULL. `Dt` é obtido por `GETDATE()` independentemente da existência da rodada.
- A consulta não altera status nem prova qualquer transição de estado.

### 2.3 `rsAcompProgramacao`

```sql
SELECT TOP 8
  ID_Programacao,
  CONVERT(varchar(10), Data, 103) + ' ' +
    CONVERT(varchar(5), Data, 114) AS Dt,
  TpRodada.Descricao AS TipoRodada,
  Cd_Rodada,
  Vl_Linha,
  Vl_Bingo,
  Fl_HabilitarPreVenda,
  Fl_HabilitarVendaAntecipada,
  Situacao,
  StProgramacao.Descricao AS DescSituacao
FROM Programacao Prog
LEFT JOIN DescTipoRodada TpRodada
  ON TpRodada.Cd_TipoRodada = TipoRodada
LEFT JOIN DescSituacaoProgramacao StProgramacao
  ON StProgramacao.Cd_SituacaoProgramacao = Situacao
WHERE Data > GETDATE()
  AND Situacao <> 2
ORDER BY Data
```

- Tabelas: `Programacao`, `DescTipoRodada`, `DescSituacaoProgramacao`.
- Colunas explícitas de `Programacao`: `ID_Programacao`, `Data`, `TipoRodada`, `Cd_Rodada`, `Vl_Linha`, `Vl_Bingo`, `Fl_HabilitarPreVenda`, `Fl_HabilitarVendaAntecipada`, `Situacao`.
- Colunas de descrição: `DescTipoRodada.Cd_TipoRodada`, `DescTipoRodada.Descricao`, `DescSituacaoProgramacao.Cd_SituacaoProgramacao`, `DescSituacaoProgramacao.Descricao`.
- Sem parâmetro ADO. O limite de oito é literal.
- `Data > GETDATE()` exclui valores iguais ao instante do servidor e datas passadas.
- `Situacao <> 2` exclui situação 2; não há evidência suficiente aqui para atribuir nome semântico às demais situações.
- Os dois joins são `LEFT JOIN`; ausência de linha de descrição não elimina a programação.
- A ordenação é crescente por `Data`; não há segundo critério para desempate.
- A conversão textual de `Data` ocorre no SQL Server e depende de seus formatos/conversões.

### 2.4 `rsQtJogadorRodada`

```sql
SELECT COUNT(DISTINCT Cd_Jogador) AS Qt
FROM Cartelas
WHERE NOT Cd_Jogador IS NULL
```

- Tabela: `Cartelas`.
- Coluna explícita: `Cartelas.Cd_Jogador`.
- Sem parâmetro e sem predicado de `ID_Rodada`.
- Portanto, a consulta conta jogadores distintos no conjunto inteiro de `Cartelas` visível à conexão. Não é uma contagem por rodada, a menos que a tabela ou a conexão tenha algum escopo externo não demonstrado pelo SQL.
- `COUNT` retorna uma linha agregada; para conjunto vazio, o valor é zero.

### 2.5 `rsInfoRodadaAtual`

```sql
SELECT TOP 1
  ID_Rodada, Cd_Rodada, Dt_IniRodada, TipoRodada,
  StatusRodada, Vl_Linha, Vl_Bingo,
  Tempo_Ini_Rodada, Tempo_Fim_Venda
FROM Rodadas
ORDER BY ID_Rodada DESC
```

- Tabela: `Rodadas`.
- Colunas explícitas: `ID_Rodada`, `Cd_Rodada`, `Dt_IniRodada`, `TipoRodada`, `StatusRodada`, `Vl_Linha`, `Vl_Bingo`, `Tempo_Ini_Rodada`, `Tempo_Fim_Venda`.
- Sem parâmetro ADO.
- “Atual” aqui significa o maior `ID_Rodada` segundo o SQL observado. Não existe filtro por `StatusRodada`, data, interrupção ou finalização.
- Se `Rodadas` estiver vazia, o Recordset não terá linha.
- Não presumir que maior identificador equivale a rodada ativa.

## 3. Implicações para o port Python

1. Preservar os SQLs literais e seus parâmetros em testes de contrato; não substituir `rsQtJogadorRodada` por uma contagem filtrada sem evidência de outro call site.
2. Não implementar `rsInfoRodadaAtual` como “buscar rodada ativa”: o SQL não aplica esse filtro.
3. Modelar resultados potencialmente ausentes/NULL de `rsPausa`, `VerStatusRodada` e `rsInfoRodadaAtual`.
4. Preservar o comportamento do servidor em `GETDATE()`; não trocar por relógio local do cliente.
5. Não inferir chaves estrangeiras ou unicidade apenas pelos predicados de JOIN.
6. Não adicionar operações de escrita: todas as consultas desta matriz são leituras.

## 4. Pendências e limites

- O DDL integral correspondente ao build do executável e os corpos das procedures não foram recuperados.
- `Rodadas_Pausadas.*` não revela, por si só, todas as colunas nem o ciclo de vida das pausas.
- Tipos SQL físicos, nulabilidade, collation, índices e constraints precisam ser confirmados no catálogo da mesma base/build.
- `Programacao.fl_habilitar_venda_antecipada: bool | None` agora preserva a projeção SQL `Fl_HabilitarVendaAntecipada`; `None` é o estado inicial explícito quando a origem não forneceu valor. O campo é uma projeção do acompanhamento, não foi adicionado a `CAMPOS_PROGRAMACAO` porque não há evidência de que pertença ao formulário de edição. Testes cobrem True, False e ausência. A conversão do tipo SQL real para Boolean ainda depende do schema/provider.
- Nenhuma dessas consultas foi executada; sem testes de integração não se certificam coerções ADO/provider, comportamento de NULL nem permissões.

**Resultado:** seis contratos de leitura documentados. Cobertura estática não equivale a integração SQL Server validada.


## 5. Reconciliação Python após a auditoria

O modelo `Programacao` recebeu `fl_habilitar_venda_antecipada: bool | None = None` para representar a coluna adicional projetada por `rsAcompProgramacao`. O campo não foi incorporado a `CAMPOS_PROGRAMACAO`, que representa os campos recuperados do formulário de edição; não há evidência para afirmar que a coluna seja editável nesse formulário. Testes unitários cobrem os três estados representáveis (True, False e None), e o teste do inventário garante que a consulta continue projetando `Fl_HabilitarVendaAntecipada`.

A conversão do tipo SQL físico e de NULL para o tipo Python permanece pendente de confirmação do schema e do provider ADO/ODBC usado pelo build original.

## 6. Reconciliação com o subset de schema MDF disponível

O artefato `decompiler/17_BASE_CONHECIMENTO/dbbingo_mdf_dsx_schema.json` declara explicitamente ser um **subset apenas de nomes de colunas**, não um DDL completo. Ele lista nove tabelas operacionais, mas não contém `Programacao`, `Rodadas_Pausadas`, `Usuarios`, `DescTipoRodada` nem `DescSituacaoProgramacao`. Consequentemente:

- As colunas dessas cinco tabelas descritas acima estão comprovadas pelo SQL do cliente, não pelo subset de schema.
- A presença física de `Programacao.Fl_HabilitarVendaAntecipada` no MDF não pode ser confirmada por esse artefato.
- A propriedade Python nullable representa apenas a projeção esperada pelo Recordset; não prova tipo SQL, nulabilidade nem que o subset MDF corresponda à mesma versão/build do executável.
- Antes de implementar mapeamento SQL ou constraints, obter catálogo completo da restauração isolada correspondente ao build e conferir `sys.columns`, tipos, nulabilidade, collation, índices e constraints.

O resultado de reconciliação, portanto, é **SQL do cliente confirmado / schema físico não confirmado** para essas consultas.
