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

**Estado atualizado — Evidência V:** o gerador foi reconstruído estaticamente como Fisher–Yates descendente sobre 1..90. O consumidor incrementa QtBolaSorteada, lê a próxima posição e atualiza NBolaAtual. Foi localizado o call site por bola para qryBINGO / Proc_11_0_49EF10 associado a sp_SORTEIO, com sete parâmetros passados por referência. O DML em BolasRodada ainda não está comprovado.

**Próximo gate P0.2.1 — resolver o binder ADO:**
- Desmontar o trecho final de Proc_11_0_49EF10 e identificar a interface/vtable e o método chamado, sem presumir Command.Execute.
- Determinar a direção de cada parâmetro (Input, Output, InputOutput) e quais valores são alterados pelo binder.
- Confirmar a semântica de ID_Rodada por referência a Me+0x70, FimRodada por referência e Qt_JogadoresParaBater.
- Mapear Cd_Jogada e a origem da variável Cartela; confirmar se Fl_Cancelar=0 vale apenas para o fluxo normal observado.

**Próximo gate P0.2.2 — demonstrar persistência em BolasRodada:**
- Recuperar o corpo T-SQL de sp_SORTEIO em backup/banco histórico correspondente.
- Determinar se sp_SORTEIO insere/atualiza BolasRodada e como deriva BolaNum, já que não há parâmetro explícito com esse nome no binder.
- Rastrear transação, ordenação, cancelamento, idempotência e recuperação.
- Manter sp_BolaSorteada e rsqryVerBolaSorteada como referências binárias sem call site até obter nova evidência; não os declarar writers.

**Próximo gate P0.2.3 — finalização e equivalência:**
- Reconstituir o fluxo de FimRodada até Proc_15_40_4D1D50, inclusive consulta a GanhadoresRodada e atualização de Jogador.Premios.
- Reconciliar a sequência A[1..90] com as linhas persistidas e os campos BolaNum, BolaSorteada e Fl_Cancelada.
- Separar a prova estática do teste runtime; manter HOLD até evidência do writer e equivalência end-to-end.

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
- Comparar as consultas com os campos e tipos dos dois DDLs.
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
