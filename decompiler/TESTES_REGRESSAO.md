# Plano de testes de regressão e equivalência

Nenhum teste funcional foi executado nesta primeira passagem. Os casos abaixo são propostas para laboratório isolado, com dados sintéticos e sem conexão com produção.

| ID | Objetivo | Entrada | Critério | Status |
|---|---|---|---|---|
| T-001 | Validar limite inferior de `Qt_BolaMaxima` | 14, 15 | Confirmar aceitação/rejeição conforme binário | BLOCKED |
| T-002 | Validar limite superior de `Qt_BolaMaxima` | 90, 91 | Confirmar aceitação/rejeição conforme binário | BLOCKED |
| T-003 | Validar consulta de bola por rodada | IDs e valores sintéticos | Resultado SQL equivalente | BLOCKED |
| T-004 | Validar filtro de cancelamento | `Fl_Cancelada` 0/1 | Semântica conforme schema/procedure | BLOCKED |
| T-005 | Validar sequência de bolas | Estado inicial e entradas sintéticas | Saída idêntica à implementação original | BLOCKED |
| T-006 | Validar cancelamento/pausa | Flags sintéticas | Estado e persistência consistentes | BLOCKED |
| T-007 | Validar persistência idempotente | Repetição de chamada em banco descartável | Sem duplicidade inesperada | BLOCKED |
| T-008 | Validar interface ActiveX | Valores de cor e número sintéticos | Propriedades e estado equivalentes | BLOCKED |

## Requisitos antes da execução

- Binários em VM Windows isolada e descartável.
- Snapshot antes/depois.
- Banco de teste descartável, sem dados reais.
- Schema e procedures autorizados.
- Captura de entradas/saídas e logs.
- Hashes dos binários usados nos testes.
- Comparação com a reconstrução e registro de divergências.

Não marcar testes como PASS sem execução e evidência reproduzível.
