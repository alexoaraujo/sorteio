# Contrato de persistência SQL Server — revisão R2

Data: 2026-12-23  
Estado: caracterização SQL legado aprovada em instância descartável; contrato-alvo parcialmente testado; adaptador de produção NÃO implementado.

## 1. Evidência reproduzível

Workflow [Sorteio disposable SQL Server contract tests — run 51248066823](https://github.com/alexoaraujo/sorteio/actions/runs/51248066823):
- SQL Server 2022 Developer em container efêmero;
- 15 testes executados;
- 15 aprovados;
- banco `SorteioContractTests` descartado no teardown;
- procedures lidas dos scripts versionados do repositório.

O harness instala o corpo versionado de `dbo.sp_SORTEIO` e `dbo.sp_SORTEIO_Ganhadores` sobre um esquema sintético mínimo que contém as colunas usadas pelos corpos. A rodada de teste usa `StatusRodada=0`; portanto, os ramos de apuração de prêmio em `sp_SORTEIO_Ganhadores` não são exercitados. O harness não equivale a restaurar a base completa nem prova que os scripts correspondem à instância histórica de produção.

## 2. Comportamentos do SQL legado confirmados

| Caso | Resultado observado no SQL Server descartável |
|---|---|
| Sorteio normal | Atualiza máscara/contador da cartela e insere evento ativo em `BolasRodada`. |
| Cancelamento único | Reverte máscara/contador e marca o evento como cancelado. |
| Cancelamento repetido | Segunda chamada retorna SQL error `22003` por underflow ao converter `-1` para `tinyint`; o estado permanece cancelado. Não é um no-op idempotente. |
| Cancelamento seguido de novo sorteio | `COUNT(ativos)+1` reutiliza o ordinal 1 quando o evento anterior foi cancelado. |

A idempotência do contrato-alvo é uma decisão de projeto e diverge do comportamento legado observado: a segunda chamada legada retorna `22003`, embora não altere o estado. Não promover o no-op idempotente sem decisão explícita de compatibilidade. Evidência: [run 51253723834](https://github.com/alexoaraujo/sorteio/actions/runs/51253723834), artefato [17628114394](https://github.com/alexoaraujo/sorteio/actions/runs/51253723834/artifacts/17628114394).
| Transação ambiente | O chamador pode envolver a procedure em transação e fazer rollback das duas alterações. |
| Finalização | `sp_FinalizaRodada` marca jogadas não especiais, grava `Dt_FimRodada` e atualiza `Programacao.Situacao=4`; o estado pode ser reaplicado, mas não há ledger de operação. Também respeita rollback ambiente. |
| Autocommit com erro pós-INSERT | Um trigger de teste emite `RAISERROR` após o INSERT; o chamador recebe erro, mas a alteração de cartela e a linha de `BolasRodada` permanecem persistidas. |

A última observação é especialmente importante: **erro recebido pelo cliente não prova rollback**. Em caso de perda de resposta/erro depois do commit, repetir cegamente o comando pode duplicar efeitos.

Os testes são caracterizações do SQL versionado, não recomendações para preservar bugs. Não foi feita alteração nos scripts legados.

## 3. Contrato-alvo v2

Foi adicionado em `python_qt/ports.py`:
- `CommandContext(operation_id, correlation_id, expected_version)`;
- `OperationReceipt(operation_id, correlation_id, round_id, aggregate_version, replayed)`;
- `VersionedRoundRepository`, separado do Protocol v1 para não quebrar consumidores existentes.

Requisitos normativos propostos para o adaptador futuro:

1. O chamador gera um UUID `operation_id` antes da primeira tentativa e reutiliza o mesmo ID em todo retry.
2. O servidor persiste hash canônico do payload junto do `operation_id`.
3. Mesmo ID + mesmo payload retorna o recibo persistido original, sem reaplicar efeitos.
4. Mesmo ID + payload diferente retorna conflito explícito e não altera estado.
5. Toda operação mutadora verifica `expected_version` no banco; lock Python local não é controle de concorrência entre processos.
6. Alocação de sequência e gravação de evento são feitas sob a mesma transação e lock de linha/chave apropriado.
7. Atualizações derivadas, eventos e recibo de operação são all-or-nothing.
8. Depois de timeout ou desconexão durante COMMIT, o cliente consulta/reenvia pelo mesmo `operation_id`; não gera outro ID.
9. Cancelamento deve referenciar a ocorrência/evento a reverter, e não somente o valor da bola.
10. A transição finalização/ganhadores deve ser uma única unidade de consistência ou ter estados de recuperação explícitos.

### Prova de conceito em SQL descartável

O harness contém `dbo.usp_TestOnlyExecuteDraw` e tabelas `ContractRounds`, `ContractOperations` e `ContractDrawEvents`. São objetos sintéticos exclusivos dos testes, não scripts de implantação.

Seis testes passaram:
- replay do mesmo ID não cria evento duplicado;
- mesmo ID com payload diferente é rejeitado;
- versão esperada obsoleta é rejeitada sem mutação, e retry com a versão atual é aceito;
- falha injetada antes do commit reverte sequência, recibo e evento;
- duas sessões concorrentes recebem sequências distintas com controle de versão;
- replay após resposta simuladamente perdida recupera o mesmo resultado persistido.

Isso demonstra que o padrão transacional escolhido funciona no SQL Server 2022 do CI. Não certifica a implementação de um adaptador real nem as transições de pausa, retomada, cancelamento e finalização.

## 4. Diferença entre legado e contrato-alvo

| Dimensão | Legado observado | Contrato-alvo |
|---|---|---|
| Identidade do comando | Não há `operation_id` na chamada examinada. | UUID persistente por tentativa lógica. |
| Retry | Resultado ambíguo após erro pós-INSERT. | Replay pelo mesmo ID e recibo original. |
| Cancelamento | Por rodada + valor; repetição caracterizada com erro `22003` e sem mutação após o primeiro cancelamento. | Por ID do evento; idempotente e auditável. |
| Sequência | `COUNT(ativos)+1`. | Contador persistido sob lock transacional. |
| Concorrência | Não demonstrada no script; COUNT+1 não a serializa por si só. | Lock de linha/chave e versão esperada no banco. |
| Atomicidade | Sem BEGIN/COMMIT explícito no corpo examinado; depende do contexto da chamada. | Unidade transacional explícita por comando. |
| Recuperação | Não há ledger de comandos no corpo examinado. | Ledger e recibo duráveis. |

Não fazer a substituição automática do legado pelo contrato-alvo sem aprovação explícita das divergências e comparação diferencial.

## 5. Gate de promoção para SQL adapter

Antes de implementar/adotar um adaptador real:
- recuperar e vincular a versão exata do SQL Server e os scripts implantados ao build;
- restaurar uma cópia consistente do esquema completo em instância descartável;
- confirmar tipos, constraints, índices, triggers e procedures dependentes;
- estender o contrato v2 a todas as operações e definir a semântica de pausa/retomada/cancelamento/finalização;
- testar concorrência, deadlocks, timeout, falha de conexão antes/depois do COMMIT e recuperação após reinício;
- testar isolamento e versionamento otimista em duas ou mais conexões;
- aprovar formalmente as diferenças em relação ao VB6/SQL legado.

## 6. Critérios de equivalência diferencial

Quando existir um oráculo original autorizado e independente, comparar em fixtures sintéticas determinísticas:
- estado e transições da rodada;
- valores de saída ADO e tipos/conversões;
- linhas inseridas/atualizadas/canceladas e contadores;
- ordenação/seleção de ganhadores e resultados;
- erros, timeouts e estados após falha;
- comportamento sob concorrência e repetição de comandos;
- restart/recovery após commit e resposta perdida.

Cada caso deve guardar: hash do binário e SQL, versão do banco, fixture, comando, snapshot anterior/posterior, outputs, erro e diferença estruturada. Critério de aprovação: zero divergência não explicada; divergência aprovada deve ser listada como mudança intencional, nunca ocultada.

**Limite atual:** não executar `Sorteio.exe` nem DLLs originais para gerar o oráculo nesta trilha. Até que exista ambiente autorizado separado, os testes atuais são caracterização estática/SQL sintética e não certificam equivalência VB6/Python.

## 7. Estado

- Caracterização SQL Server R2: **15/15 PASS**, run 51248066823.
- Contrato-alvo sintético: **6/6 PASS** dentro dos 15 testes.
- Protocol v2: definido; CI Python/Qt [run 51248066805](https://github.com/alexoaraujo/sorteio/actions/runs/51248066805) passou com 34 testes, incluindo quatro testes de metadados/estrutura do Protocol v2.
- Adaptador SQL Server: ausente.
- Schema integral/restauração de base: smoke [run 51253183932](https://github.com/alexoaraujo/sorteio/actions/runs/51253183932) passou em SQL Server 2022 descartável; 984/988 batches executados, 161 tabelas, 41 procedures, 2 rules, 4 tipos definidos e 4 views instaladas. Quatro views foram puladas por dependência direta/indireta de `dbVideoBingo`. O mesmo run executou `sp_SORTEIO` (sorteio/cancelamento), `sp_SORTEIO_Ganhadores` (ramos Linha e Bingo) e `sp_FinalizaRodada` em fixtures sintéticas no schema completo. Foram verificados os registros de `GanhadoresRodada`, transição de jogada, encerramento e zeragem de `Rodada_Config.Vl_Acumulado`. Schema Git blob `f3ca7b1728f383c63539e0b4f56a3e6453821072`, SHA-256 `58e9ad380095b5b29ccb3a1aec01b623346d472a49aed33c6ae2a2520516413d`. Relatório dos resultados: [RECOVERY_R66_FULL_SCHEMA_WRITER_TESTS.md](RECOVERY_R66_FULL_SCHEMA_WRITER_TESTS.md).
- Equivalência diferencial VB6: não certificada.
