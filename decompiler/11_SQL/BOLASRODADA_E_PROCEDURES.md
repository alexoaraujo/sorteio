# BolasRodada e procedures — estado após reconstrução do binder

## Caminho SQL comprovado

A procedure efetivamente configurada e executada no caminho de consumo da bola é `sp_SORTEIO`:

- Binder: `Proc_11_0_49EF10`, VA `0x0049EF10`.
- CommandText: `sp_SORTEIO`.
- CommandType: `4` = `adCmdStoredProc`.
- Execute: VAs `0x0049FC95` e `0x004A08EB`.
- Parâmetros: 3 Input e 4 Output; ver `09_SORTEIO/SP_SORTEIO_ADO_PARAMETERS.csv`.
- A chamada do consumidor ocorre em `0x004D13CF`.

A enumeração ADO confirma que `adCmdStoredProc=4`, `adParamInput=1` e `adParamOutput=2`. Os códigos de tipo ADO usados no binder são `3=adInteger`, `17=adUnsignedTinyInt` e `200=adVarChar`.

## `BolasRodada` — schema recuperado

O relatório de schema da auditoria registra a definição da tabela:

| Coluna | Tipo SQL | Nullability |
|---|---|---|
| `Chave` | `int` | NOT NULL |
| `ID_Rodada` | `int` | NOT NULL |
| `BolaNum` | `tinyint` | NOT NULL |
| `BolaSorteada` | `tinyint` | NOT NULL |
| `Fl_Cancelada` | `int` | NOT NULL |

No DDL analisado não foram encontrados `IDENTITY`, default, primary key, foreign key ou índice para essas colunas. Isso descreve apenas o DDL exportado; não exclui constraints adicionadas por scripts/instalações que não estejam no material auditado.

## Consultas do cliente

```sql
SELECT TOP 1 *
FROM BolasRodada
WHERE ID_Rodada = ?
  AND Fl_Cancelada = 0
  AND BolaNum > ?
ORDER BY BolaNum DESC;

SELECT BolaSorteada
FROM BolasRodada
WHERE ID_Rodada = ?
  AND BolaSorteada = ?
  AND Fl_Cancelada = 0;
```

As duas consultas são leituras. O material de código de cliente analisado não revelou INSERT/UPDATE/DELETE direto em `BolasRodada`. O ponto provável de escrita é a procedure `sp_SORTEIO`, mas o corpo T-SQL dela não está no DDL fornecido.

## O que os parâmetros não provam

- `BolaSorteada` é enviado como `adUnsignedTinyInt`, mas isso não prova a coluna/linha efetivamente alterada.
- `Fl_Cancelar` é enviado como `adInteger` com valor inicial VARIANT Boolean false no fluxo normal; não prova como a procedure mapeia isso a `Fl_Cancelada`.
- `FimRodada` é parâmetro Output `adInteger`, convertido pelo cliente para Boolean; não prova qual regra de negócio faz a rodada terminar.
- `Cartela`, `Cd_Jogada` e `Qt_JogadoresParaBater` são outputs do comando; o significado completo depende da procedure.

## `sp_BolaSorteada` — referência separada

A string `sp_BolaSorteada` aparece em `Sorteio.exe` como referência binária/command object, mas a auditoria não encontrou binder-fonte correspondente em `Sorteio.bas`. A matriz classifica-a como `BINARY_REFERENCE_ONLY`, sem parâmetros ou corpo recuperados.

Portanto:
- Não foi demonstrada chamada a `sp_BolaSorteada` pelo fluxo `SortearTodasBolas -> Proc_15_38 -> ADO`.
- O caminho de chamada confirmado é `Proc_11_0_49EF10 -> sp_SORTEIO`.
- Referências a `sp_BolaSorteada` em outro sistema .NET/VideoBingo não devem ser usadas como prova do comportamento do executável VB6.

## Procedures ainda sem corpo

A auditoria não encontrou `CREATE PROCEDURE` ou `ALTER PROCEDURE` nos exports SQL examinados. Permanecem pendentes, entre outras:
- `sp_SORTEIO`
- `sp_BolaSorteada`
- `sp_NovaRodada`
- `sp_AtualizaSituacaoProgramacao`
- `sp_FinalizaRodada`
- `sp_AtuInfoRodada_Config`
- `sp_CompraCartelas`
- `sp_AtuStatusRodada`
- `sp_InterrompeRodada`
- `sp_RestartaVendaRodada`
- `sp_AtuTempoRodada`

## Evidência que falta

1. Backup SQL Server autorizado (`.bak`) ou scripts históricos com corpos das procedures.
2. DDL completo de tabelas, índices, constraints, defaults e triggers da mesma versão do executável.
3. Definições de permissões e schemas usados pelo login do aplicativo.
4. Teste em banco descartável que capture INSERT/UPDATE/DELETE e transação de `sp_SORTEIO`.


## Revisão 2026-12-13 — fontes adicionais e finalização

A busca expandida não localizou backup .BAK nem corpo T-SQL de sp_SORTEIO. O arquivo anexado dbBingo.sql cria Projeto_Auditoria e contém apenas 177 CREATE TABLE; não contém procedures, triggers, views, functions, índices ou constraints. O dbBingo.mdf é um arquivo SQL Server 2016 de 8 MB, mas o dbBingo_log.ldf correspondente não foi fornecido e não há SQL Server instalado para attach/query. A ausência de nomes em varredura binária não é prova de ausência de objetos.

O DDL descreve BolasRodada sem PK/FK, índice, IDENTITY ou DEFAULT declarados. O binder sp_SORTEIO não recebe Chave ou BolaNum; esses campos continuam sem origem demonstrada. As leituras conhecidas filtram Fl_Cancelada=0 e ordenam por BolaNum; nenhum writer direto em BolasRodada foi encontrado nos clientes.


## Finalização da rodada — revisão 2026-12-13

O fluxo de finalização foi detalhado após reexaminar o consumidor e o binder:

1. Em Proc_15_38_4D0750, o sétimo argumento ByRef enviado em 0x004D13CF é var_2C, correspondente a FimRodada.
2. O consumidor testa var_2C em 0x004D1745–0x004D174B. No ramo não zero, chama um método do próprio formulário por dispatch indireto no slot vtable + 0x7B0, call em 0x004D17E5. O handler Proc_15_40_4D1D50 está em 0x004D1D50; a ligação é dispatch indireto, não near-call direto.
3. Proc_15_40 chama 0x004A3EE0 em 0x004D1F3F, passando Me+0x70 (ID_Rodada).
4. A rotina em 0x004A3EE0 configura CommandText="sp_FinalizaRodada", CommandType=4 (adCmdStoredProc) e um parâmetro Input ID_Rodada (adInteger). Executa nos ramos 0x004A42EB e 0x004A4569.
5. Depois, o handler consulta GanhadoresRodada com LEFT JOIN em Jogador e CadFranquia, filtrando ID_Rodada. Para cada vencedor, executa UPDATE Jogador SET Premios = Premios + <Vl_Premio> WHERE Cd_Jogador = <Cd_Jogador>.

Limites: o corpo de sp_FinalizaRodada não está recuperado; a consulta de vencedores não contém filtro explícito Fl_Cancelada; o cliente atualiza Premios, não PremioLiquido, nesse bloco. Não há transação explícita identificada no cliente; a atomicidade da procedure permanece desconhecida.

O export qryBINGO.bas rotula o VA 0x004A3EE0 como Proc_11_5, enquanto a matriz/inventário da auditoria o chama Proc_14_2. Usar VA e comportamento como identidade; o prefixo de objeto do export é inconsistente.

## Fechamento da sequência de sete etapas — revisão 2026-12-13

Os relatórios por etapa estão em:
- `11_SQL/ETAPA_01_SP_INTERROMPERODADA.md`
- `11_SQL/ETAPA_02_SP_RESTARTAVENDARODADA.md`
- `11_SQL/ETAPA_03_SP_ATUSTATUSRODADA.md`
- `11_SQL/ETAPA_04_RODADAS_PAUSADAS.md`
- `11_SQL/ETAPA_05_CORRELACAO_BOLASRODADA_INTERRUPCAO.md`
- `11_SQL/ETAPA_06_ATOMICIDADE_CONCORRENCIA.md`
- `11_SQL/ETAPA_07_SP_SORTEIO_PERSISTENCIA.md`

Resultado consolidado:
- Contratos ADO de interrupção, retomada e atualização de status recuperados do cliente.
- Encontrado SELECT de `Rodadas_Pausadas` com JOIN em `Usuarios`; escritores não localizados nos clientes examinados.
- Encontrado SQL inline no timer que define `Rodadas.Fl_Interrompida=-1` para o ID da rodada.
- Confirmado o caminho cliente por bola até `sp_SORTEIO` e seu contrato de sete parâmetros.
- Corpos T-SQL das quatro procedures ainda não recuperados.
- Sem prova de DML em `BolasRodada`, geração de `Chave`, derivação de `BolaNum`, preservação/anti-duplicidade, transação, rollback, concorrência ou idempotência.

**Status final desta rodada de auditoria: HOLD / PARTIAL.** A etapa documental foi concluída, mas a reconstrução server-side está bloqueada pela ausência de backup/script/catálogo SQL consultável da versão correspondente. Não tratar o fluxo como reconstruído funcionalmente.


## Revisao do executavel — escopo das evidencias e procedures auxiliares

A listagem VB6 de `Sorteio/Sorteio.exe` confirma os binders e call sites
abaixo. Os corpos T-SQL nao aparecem no PE.

| Procedure | Binder VA | Caller(s) | Contrato ADO recuperado |
|---|---:|---|---|
| `sp_SORTEIO` | `0x0049EF10` | `0x004D13CF` | 3 Input + 4 Output |
| `sp_FinalizaRodada` | `0x004A3EE0` | `0x004D1F3F` | `ID_Rodada` adInteger Input |
| `sp_NovaRodada` | `0x004A11E0` | `0x004BABF2` | `Cd_Rodada` adSmallInt; `Dt_IniSorteio` adDate |
| `sp_AtuStatusRodada` | `0x004A9530` | `0x004CE92D` | `StatusRodada` adSmallInt; `Fl_Interrompida` adBoolean; `ID_Rodada` adInteger |
| `sp_InterrompeRodada` | `0x004AA570` | `0x004B0D9A` | `ID_Rodada` adInteger |
| `sp_RestartaVendaRodada` | `0x004AAF50` | `0x004BBF3B` | `ID_Rodada` adInteger |
| `sp_AtuTempoRodada` | `0x004AB930` | `0x004B9AE4` | `ID_Rodada` adInteger |
| `sp_AtuInfoRodada_Config` | `0x004A4860` | `0x004D5F47`, `0x004D6E29` | `Data` adDate; `Id_Programacao` adInteger; `Cd_Rodada` adSmallInt |
| `sp_AtualizaSituacaoProgramacao` | `0x004A3230` | varios | `Data` adDate; `Situacao` adSmallInt |
| `sp_CompraCartelas` | `0x004A5D70` | `0x004BE95A`, `0x004BF158` | nao consolidado |

A busca em `Sorteio/decompile/Sorteio.bas` nao encontrou os literais
`BolasRodada`, `BolaNum` ou `Fl_Cancelada`. As consultas de leitura de
`BolasRodada` documentadas em outros fontes sao do Gerencial correlato;
nao atribuir essas leituras ao `Sorteio.exe`. Neste executavel, o caminho
de sorteio por bola observado e a chamada remota `sp_SORTEIO`.

`sp_BolaSorteada` continua apenas referencia de string binaria, sem
binder/call site confirmado. `sp_Creditos` aparece como string/CommandText,
mas nao teve caller recuperado na listagem. A presenca de nome de procedure
nao demonstra execucao nem fornece seu corpo.

A finalizacao cliente e independente do corpo SQL: apos `FimRodada`
nao-zero, `Proc_15_40_4D1D50` chama `sp_FinalizaRodada(ID_Rodada)`,
consulta `GanhadoresRodada` e incrementa `Jogador.Premios` por ganhador.
O corpo da procedure, a selecao de ganhadores validos e a atomicidade
dessa sequencia continuam desconhecidos.
