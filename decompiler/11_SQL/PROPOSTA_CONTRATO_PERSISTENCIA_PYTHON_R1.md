# Proposta de contrato de persistência do protótipo Python — revisão R1

Data: 2026-12-23  
Estado: proposta técnica para discussão/implementação; não é contrato legado certificado.

## 1. Escopo e separação de evidências

Este documento separa três níveis que não devem ser confundidos:

1. **Cliente VB6/ADO recuperado:** há um caminho por bola que invoca `sp_SORTEIO`, com parâmetros de entrada/saída documentados em `python_qt/ado_contracts.py`.
2. **SQL versionado:** `dbo.sp_SORTEIO` atualiza `Cartelas`, insere ou marca linhas em `BolasRodada` e chama `sp_SORTEIO_Ganhadores`. `sp_FinalizaRodada` aparece como etapa separada do ciclo.
3. **Protótipo Python:** `RoundRepository` é um Protocol; o único repositório exercitado é um fake em memória. Não existe adaptador SQL Server homologado.

A proposta abaixo define requisitos de uma futura fronteira de persistência. Ela não afirma que o sistema legado implementa essas propriedades e não autoriza alterar o comportamento histórico sem comparação controlada.

## 2. Forma atual da API e limites

`RoundRepository` expõe:
- `prepare_round(schedule_id) -> round_id`
- `execute_draw(DrawCommand) -> DrawResult`
- `pause_round(round_id)`
- `resume_round(round_id)`
- `cancel_round(round_id)`
- `finalize_round(round_id)`

Limites observados:
- `DrawCommand` contém `round_id`, `ball_value` e `cancel_requested`; não contém identificador único da operação nem versão esperada.
- Os métodos mutadores não recebem chave de idempotência ou versão de estado.
- `RoundCoordinator` usa `RLock`, que serializa chamadas somente dentro daquela instância/processo; não protege contra outro processo, worker ou cliente.
- O fake usa snapshots/deepcopy em memória; isso não implementa isolamento transacional SQL, locks distribuídos ou recuperação após perda de conexão.
- O fake foi ajustado para rejeitar cancelamento/finalização de uma rodada ainda não iniciada, alinhando-se às precondições do coordenador. Essa é semântica do protótipo, não descoberta sobre o legado.

## 3. Comportamento SQL observado — sem extrapolação

No script versionado `dbo.sp_SORTEIO`:
- `@BolaNum` é calculado como quantidade de linhas ativas de `BolasRodada` da rodada (`Fl_Cancelada = 0`) mais um.
- No ramo normal, atualiza a máscara `Cartelas.Sorteado` e contadores por linha e insere em `BolasRodada`.
- No ramo de cancelamento, atualiza os mesmos campos por XOR/subtração e marca como canceladas as linhas da rodada com o mesmo valor de `BolaSorteada`.
- Em ambos os ramos, chama `sp_SORTEIO_Ganhadores`.
- A finalização do ciclo é tratada em caminho separado pelo cliente, que chama `sp_FinalizaRodada`.

Riscos de compatibilidade a preservar na análise:
- COUNT+1 seguido de INSERT pode exigir proteção contra concorrência para não reutilizar/colidir ordinal.
- XOR é uma operação toggle; repetição do cancelamento pode alterar novamente o bit.
- O cancelamento por rodada + valor pode atingir mais de uma linha se houver duplicatas.
- O corpo individual de `sp_SORTEIO` não apresenta transação explícita; isso não prova ausência de transação ambiente.
- `Qt_BolasTotal` é consultado por `sp_SORTEIO_Ganhadores`, mas não é atribuído pelos dois writers examinados.

Esses pontos são observações do script disponível. A versão implantada precisa ser vinculada por hash/build antes de tratá-los como comportamento de produção.

## 4. Contrato-alvo proposto para novo adaptador

Os itens desta seção são requisitos candidatos de engenharia, não fatos históricos.

| Operação | Requisito candidato | Questão que exige decisão |
|---|---|---|
| Preparar rodada | Criação atômica; retornar ID persistido; registrar correlation ID. | Chave de idempotência para retry de resposta perdida. |
| Executar bola | Atualizar estado derivado e registrar evento de sorteio na mesma transação. | Identificador único do comando; alocação concorrente do ordinal; duplicatas de valor. |
| Pausar | Transição condicional de estado e confirmação persistida. | Duplicata de pausa: sucesso idempotente ou conflito explícito. |
| Retomar | Transição condicional de pausada para ativa. | Duplicata de retomada e retomada após falha parcial. |
| Cancelar | Cancelamento e reversão de efeitos em uma unidade atômica; trilha de auditoria. | Cancelar por evento/ordinal ou por valor, e regra para chamadas repetidas. |
| Finalizar | Fechamento, resultados e atualizações dependentes em transação coerente. | Limite exato entre ganhadores, fim da rodada e efeitos de `sp_FinalizaRodada`. |

### Invariantes transversais propostos

1. Cada comando mutador deve ter uma identidade estável de operação para deduplicar retries após timeout.
2. Atualizações condicionais devem verificar versão/estado esperado no banco, não depender apenas do lock Python local.
3. Cada operação deve ser all-or-nothing, incluindo tabelas auxiliares e contadores derivados.
4. O adaptador deve distinguir rejeição definitiva de resultado desconhecido após perda de conexão durante COMMIT.
5. Erros devem carregar correlation ID e código estável, sem registrar dados pessoais ou credenciais.
6. Nenhum retry automático deve ocorrer para uma operação não idempotente sem chave de deduplicação.
7. A regra de cancelamento deve identificar sem ambiguidade a ocorrência a reverter; qualquer mudança em relação ao SQL legado exige decisão explícita de compatibilidade.

## 5. Matriz de testes necessária antes de um adaptador real

| Grupo | Casos mínimos | Estado |
|---|---|---|
| Atomicidade | Falha antes/depois de cada DML; falha durante finalização; rollback confirmado. | Não executado em SQL Server. |
| Idempotência | Repetir o mesmo command ID após sucesso; retry após resposta perdida; comando diferente com mesmo payload. | API ainda não tem command ID. |
| Concorrência | Duas execuções simultâneas na mesma rodada; disputa pelo ordinal; pausa/cancelamento concorrentes. | Não testado entre processos. |
| Cancelamento | Cancelar uma ocorrência; duplicatas do valor; repetição; verificar bit e contadores. | Apenas SQL estático; sem banco descartável. |
| Recuperação | Reinício após commit; reinício após timeout; reconstrução de estado a partir das tabelas. | Não implementado. |
| Compatibilidade | Snapshot anterior/posterior e comparação diferencial com versão SQL vinculada ao executável. | Bloqueado por ambiente/oráculo. |

## 6. Estado dos testes sintéticos

O fake atual cobre IDs distintos, gravação sintética, pausa/retomada, cancelamento idempotente, finalização, rollback por falha injetada e ausência de mutação para ID desconhecido. A revisão R1 acrescenta a rejeição de cancelamento/finalização antes do início do sorteio e verifica a idempotência de finalização.

Esses testes definem apenas o contrato escolhido para o protótipo. Não certificam atomicidade SQL, concorrência, recuperação, nem equivalência com VB6.

## 7. Critérios de promoção para adaptador SQL

Não promover o Protocol a implementação de produção até que:
- a versão de SQL Server e os scripts sejam vinculados ao build original;
- os corpos das procedures e dependências estejam completos;
- uma instância descartável seja restaurada de cópia consistente;
- o contrato de idempotência/concorrência seja aprovado;
- testes de falha e recuperação sejam reproduzíveis;
- exista comparação diferencial autorizada para os comportamentos migrados;
- as divergências entre SQL legado e contrato-alvo sejam aprovadas explicitamente.

## 8. Limites

Nenhum banco de produção foi acessado. Nenhum EXE/DLL/OCX/TLB foi executado ou modificado. Nenhum gerador, validador ou automação de credenciais mensais foi implementado. Esta proposta não certifica equivalência VB6/Python.
