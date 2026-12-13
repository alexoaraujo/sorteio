# Próximos gates de execução

## P0 — Engenharia reversa integral

### P0.1 — Fechar o mapa de binários e COM/ActiveX

**Parcialmente concluído:** inventário estático PE de 10 OCX, 20 DLL, Sorteio.exe e STDOLE2.TLB.

Pendências:
- Extrair CLSID, ProgID, TypeLib ID, interfaces, métodos, eventos e versões.
- Correlacionar controles próprios aos pontos de chamada no código.
- Determinar quais controles de terceiros são realmente usados pelo executável.
- Mapear ADO/OLE DB, consultas rsqry e dependência rssp_ProvaveisCartelas_OLD.

### P0.2 — Reconstruir SortearTodasBolas, SortearBola e persistência em BolasRodada

**Estado atualizado — Evidências W/X:** o gerador Fisher–Yates e o consumidor por índice crescente estão reconstruídos. O binder configura CommandText=sp_SORTEIO, CommandType=adCmdStoredProc (4), cria sete parâmetros e chama Command.Execute em VA 0x004A08EB. O DDL de BolasRodada define Chave, ID_Rodada, BolaNum, BolaSorteada e Fl_Cancelada; não declara IDENTITY, DEFAULT, PK, FK ou índice. A execução ADO está confirmada, mas o corpo T-SQL e o DML continuam desconhecidos.

**Evidência DB-001 concluída — snapshot de metadados (2026-12-13):**
- O relatório identifica o banco lógico `dbBingo`, 177 objetos dbo e 1.279 colunas de negócio; sete colunas de `dtproperties` aparecem à parte.
- As contagens agregadas coincidem com `dbBingo.sql`; a comparação coluna a coluna ainda não foi feita.
- `BolasRodada.Chave` e `BolasRodada.BolaNum` são NOT NULL sem IDENTITY/DEFAULT; a tabela não tem PK/FK/índice no inventário.
- `GanhadoresRodada.Fl_Cancelada` é `char(10) NULL`, distinto de `BolasRodada.Fl_Cancelada int NOT NULL`.
- O relatório não contém linhas de dados nem o corpo de `sp_SORTEIO`. O nome lógico é `dbBingo`; a associação ao arquivo físico `vbBingo.mdf` permanece pendente.
- O banco registra `is_read_only=0`; READ-ONLY é o método da extração, não a configuração do banco.



**Reconstrução fechada:** a vtable ADO e as direções foram resolvidas estaticamente. São três parâmetros Input e quatro Output; os quatro Outputs são lidos depois de Execute. A primeira interpretação de alguns tipos foi corrigida ao separar DataTypeEnum do VARTYPE do valor inicial.

**Próximo gate P0.2.1 — marshalling e copyback dos Outputs:**
- Rastrear a conversão final e a escrita de Cd_Jogada, Qt_JogadoresParaBater, Cartela e FimRodada de volta às referências do chamador.
- Validar Fl_Cancelar: ADO adInteger com valor inicial VT_BOOL; reconciliar com Fl_Cancelada int e valores 0/-1/1.
- Validar FimRodada: ADO adInteger Output consumido como flag booleana.
- Validar Cartela: adVarChar(255) e conversão para BSTR, inclusive truncamento/encoding.
- Determinar a origem e o domínio de Cd_Jogada e Qt_JogadoresParaBater no chamador.

**Próximo gate P0.2.2 — recuperar o corpo T-SQL de sp_SORTEIO:**
- Obter uma cópia compatível/restaurável do banco histórico, backup .BAK, script de implantação ou fonte SQL original que contenha a definição de sp_SORTEIO. O dbBingo.sql disponível é DDL de 3.148 linhas e não contém CREATE/ALTER PROCEDURE nem a definição de sp_SORTEIO. O novo AUDITORIA_DATABASE_COMPLETA.txt.rpt é apenas inventário de metadados: a seção de definições não contém corpo de procedure, nem parâmetros ou triggers; não substitui MDF/BAK nem script de implantação.
- Determinar se o procedimento insere/atualiza BolasRodada e como gera Chave int NOT NULL sem IDENTITY/DEFAULT no DDL exportado.
- Determinar como deriva BolaNum tinyint, que não aparece como parâmetro explícito no binder.
- Reconciliar Fl_Cancelar Boolean com BolasRodada.Fl_Cancelada int; manter separado GanhadoresRodada.Fl_Cancelada char(10) NULL; reconstruir transação, atomicidade, idempotência, cancelamento, rollback e recuperação.
- Não substituir o corpo ausente por hipótese baseada apenas no nome da procedure ou nos parâmetros.

**Próximo gate P0.2.3 — finalização e equivalência:**
- Reconstituir o fluxo de FimRodada até Proc_15_40_4D1D50, inclusive consulta a GanhadoresRodada e atualização de Jogador.Premios.
- Reconciliar cada chamada Execute com QtBolaSorteada, NBolaAtual, ID_Rodada e linhas efetivamente persistidas.
- Separar prova estática de teste runtime; manter HOLD até evidência do writer e equivalência end-to-end.

### P0.3 — Reconstruir cálculos financeiros

- Analisar individualmente Proc_15_27 a Proc_15_34.
- Usar Gerencial/Gerencial.bas (disponível em loto@loto) como fonte complementar para reconstruir cálculos e operações financeiras.
- Reconciliar quais seis cálculos financeiros foram referenciados no plano anterior; não presumir que oito nomes de procedimento correspondam a oito fórmulas.
- Extrair expressões de IR, prêmio garantido, acumulado, SuperBingo e receita bruta.
- Mapear arredondamento, escala money, ordem de cálculo e casos de estorno.
- Cruzar Rodadas, PremiosGanhos, JOGADOR e estruturas de conta.

### P0.4 — Crédito e saque

- Cruzar TransFinan, JOGADOR, Saldo, SaldoLiquido e PremiosGanhos.
- Mapear ContaPremiacao, ContaPremiacaoSaldo, ContaPremiacaoSaque, ContaCorrente e ContaCorrenteSaldo.
- Reconstruir estados, confirmações, estornos, retorno bancário e idempotência.
- Identificar transações, locks e casos concorrentes.

### P0.5 — Mapear integralmente SQL

- Extrair corpos de consultas rsqry/rssp, qryAtu_DtHrSorteio, qryRodada_EmailGanhador e comandos sp_* do inventário SQL-OBJECTS.csv.
- Localizar as definições ausentes de procedures e contratos SQL.
- Mapear parâmetros, joins, filtros, writes e transações.
- Comparar coluna a coluna o snapshot DB-001 com dbBingo.sql; as contagens agregadas coincidem (177/1.279), mas isso não prova igualdade integral. Comparar também as consultas com os campos e tipos dos dois DDLs.
- Reconstituir os fragmentos concatenados de SQL-STATEMENTS.csv, separando instruções completas de trechos e valores em runtime.
- Revisar os probes read-only de metadados em loto@loto/tests/legacy-equivalence; não executá-los até confirmar uma cópia isolada e a autorização operacional.
- Documentar divergências entre dbBingo e dvVideoBingo sem misturar seus domínios.

## P1 — Integrações e certificação

1. Completar a matriz COM/ActiveX.
2. Mapear interfaces SOAP/ASP somente quando os arquivos originais forem fornecidos e vinculados a este repositório.
3. Produzir matriz PEOS por regra de negócio, dependência, risco e teste.
4. Preparar testes de equivalência, negativos e concorrência em ambiente descartável.
5. Submeter os resultados a revisão independente.
6. Somente depois elaborar arquitetura moderna e plano de migração.

## Condições de preservação

- Nenhuma alteração em main.
- Nenhuma alteração nos binários, fontes descompilados ou SQL original.
- Nenhuma execução de sorteio real.
- Nenhum write no banco histórico.
- Nenhuma migração.
- Nenhuma integração de PR sem autorização específica.
