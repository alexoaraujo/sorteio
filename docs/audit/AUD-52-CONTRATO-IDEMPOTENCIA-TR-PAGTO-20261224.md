# AUD-52 — Contrato de idempotência de tr_Pagto: evidência estrutural e bloqueios (2026-12-24)

## Objetivo

Determinar se a estrutura SQL extraída autoriza escolher uma chave de deduplicação para `tr_Pagto`. Esta etapa foi somente leitura; não executou DML, não criou índices e não alterou triggers.

## Evidência do corpo da trigger

A definição extraída lê valores escalares de `inserted` e, quando `Fl_Confirmado=-1` e `Situacao=2`, insere uma nova linha em `Pagto`. Não há verificação prévia de existência por `Cd_Transacao`, nem chave de evento/replay no corpo legado.

O teste comportamental já documentado reproduziu:
- primeira atualização elegível: 1 linha em `Pagto`;
- repetição da atualização elegível: 2 linhas;
- transição para situação não elegível: mantém 2;
- retorno à situação elegível: 3 linhas.

A candidata set-based corrige processamento multirow, mas não resolve esse comportamento de repetição.

## Evidência estrutural dos DDLs extraídos

- `TransFinan.Cd_Transacao` é IDENTITY e chave primária de `TransFinan`.
- `Pagto.Cd_Pagto` é IDENTITY e chave primária de `Pagto`.
- O DDL extraído de `Pagto` não declara UNIQUE ou índice único sobre `Cd_Transacao`.
- `Pagto` permite várias linhas para o mesmo `Cd_Transacao` na estrutura descrita pelo DDL.
- O DDL de `TransFinan` não expõe identificador de evento externo, token de idempotência ou sequência de tentativa de pagamento.

Esses DDLs são snapshots individuais datados de 16/12/2026. Como já documentado, existem diferenças de horário/proveniência entre os arquivos individuais e o schema agregado. Portanto, a ausência de UNIQUE no arquivo extraído não prova, isoladamente, a ausência de índice adicional em toda versão histórica ou em cada instalação.

## Conclusão

**Não há base suficiente para declarar `Cd_Transacao` uma chave idempotente funcional.** Uma transação pode ter múltiplos eventos de pagamento legítimos ou atualizações de confirmação/reprocessamento que precisam ser distinguidos. Criar UNIQUE em `Pagto.Cd_Transacao` ou usar `NOT EXISTS` sem esclarecer essa regra poderia bloquear um segundo pagamento legítimo, ou ainda falhar sob concorrência sem proteção transacional adequada.

Não será escolhida chave de deduplicação por suposição. O gate de idempotência permanece ABERTO.

## Contrato funcional mínimo ainda necessário

O sistema deve definir, a partir da regra de negócio e dos fluxos de integração:
1. Se cada `Cd_Transacao` admite exatamente um pagamento ou múltiplas tentativas/eventos.
2. Como distinguir repetição técnica da mesma confirmação de um novo evento legítimo.
3. Qual identificador estável representa o evento de pagamento (por exemplo, identificador do provedor/retorno, caso exista e seja persistido).
4. Como tratar reprocessamento após timeout, falha parcial, estorno e retorno de status.
5. Qual é a regra de concorrência para duas confirmações simultâneas.

Depois de identificar o contrato, a candidata deve ser testada em base descartável para replay idêntico, novo evento legítimo, concorrência, rollback e reprocessamento após falha. Só então considerar índice/constraint ou deduplicação transacional.

## Disposição

- Idempotência de `tr_Pagto`: **BLOCKED — contrato funcional ausente**.
- Correção set-based: mantém seus testes anteriores, mas não é considerada idempotente.
- Produção/bancos originais: sem alteração.
- PR #27: permanece Draft e sem merge até fechar os gates críticos.
