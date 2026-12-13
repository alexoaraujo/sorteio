# Etapa 6 — atomicidade, rollback, concorrência e idempotência

**Data da revisão:** 2026-12-13  
**Branch:** `decompiler`  
**Status:** análise estática do cliente concluída; garantias server-side não demonstradas.

## 1. Busca por marcadores transacionais

Foram pesquisados os seguintes marcadores/recursos nos arquivos de código VB6:

- `BeginTrans`
- `CommitTrans`
- `RollbackTrans`
- `BEGIN TRAN` / `COMMIT TRAN` / `ROLLBACK TRAN`
- `XACT_ABORT`
- `sp_getapplock`
- `UPDLOCK`
- `HOLDLOCK`
- `SERIALIZABLE`

Artefatos:
- `Sorteio/decompile/Sorteio.bas` em `alexoaraujo/sorteio@decompiler`, blob SHA `633dd994a7db6d281533b3d517be53262a5ba8e3`.
- `Gerencial/Gerencial.bas` em `alexoaraujo/loto@loto`, blob SHA `f99358d5a888170a9496b21c73d8aff05ab415a6`.

Nenhuma ocorrência textual dos marcadores acima foi encontrada nesses dois arquivos.

## 2. O que isso permite concluir

- Não foi identificado controle transacional explícito por chamadas ADO `BeginTrans/CommitTrans/RollbackTrans` nos dois BAS examinados.
- Não foram encontrados hints/recursos SQL textuais de locking ou serialização nesses dois BAS.
- As chamadas a `sp_InterrompeRodada`, `sp_RestartaVendaRodada`, `sp_AtuStatusRodada` e `sp_SORTEIO` são comandos ADO/stored procedures; o texto cliente não expõe as transações internas do servidor.

A ausência de marcadores no cliente não prova ausência de transação dentro de stored procedures, triggers, provider, camada de dados externa ou outro executável.

## 3. Atomicidade e rollback

Não há evidência suficiente para afirmar que:
- a gravação da bola e atualização de contadores/ganhadores sejam uma única transação;
- a interrupção e a alteração de status sejam atômicas;
- a retomada de venda e a limpeza/fechamento da pausa sejam atômicas;
- erros revertam todas as alterações;
- o fluxo de finalização e crédito de prêmios seja atômico.

O corpo SQL das procedures permanece ausente e o banco original não foi anexado/restaurado em ambiente consultável. Não executar experiências no banco original.

## 4. Concorrência e idempotência

Também não há evidência que permita garantir:
- serialização entre dois operadores ou duas instâncias para a mesma rodada;
- exclusão mútua entre interrupção, retomada e sorteio de bolas;
- bloqueio de duas chamadas simultâneas para o mesmo `ID_Rodada`;
- proteção contra reenvio/retry após timeout;
- unicidade por `(ID_Rodada, BolaNum)` ou `(ID_Rodada, BolaSorteada)`;
- idempotência de `sp_InterrompeRodada` ou `sp_RestartaVendaRodada`.

O DDL exportado de `BolasRodada` não declara chave/índice único, mas isso não exclui constraints existentes em outro DDL ou no banco original.

## 5. Matriz de estado

| Propriedade | Estado |
|---|---|
| Transação explícita no cliente VB6 | Não localizada nos dois BAS examinados |
| Transação interna nas procedures | Desconhecida |
| Rollback garantido | Não demonstrado |
| Atomicidade entre gravação e contador | Não demonstrada |
| Locks/hints no cliente SQL inline | Não localizados |
| Concorrência por rodada | Desconhecida |
| Idempotência de interrupção/retomada | Desconhecida |
| Proteção contra bola duplicada | Não demonstrada |

## 6. Teste futuro seguro

Após obter o banco/procedures da mesma versão, executar apenas em cópia descartável e com dados sintéticos:
1. capturar estado inicial de `Rodadas`, `Rodadas_Pausadas`, `BolasRodada` e tabelas dependentes;
2. executar cada operação isoladamente com captura de SQL/Extended Events;
3. provocar erro controlado em ambiente isolado e comparar estado antes/depois;
4. repetir a mesma chamada para avaliar idempotência;
5. disparar duas sessões concorrentes para o mesmo `ID_Rodada` e verificar locks, duplicatas e ordem de commit;
6. testar timeout/retry após confirmação do servidor sem confirmação do cliente.

Não executar em produção nem sobre os arquivos originais.

## 7. Conclusão da etapa 6

**Resultado: PARCIAL / BLOQUEADA PARA GARANTIAS TRANSACIONAIS.**

A análise do cliente não encontrou APIs explícitas de transação nos dois módulos examinados. Nenhuma conclusão positiva sobre atomicidade, rollback, concorrência ou idempotência pode ser emitida sem os corpos SQL e teste reproduzível em banco isolado.


## 8. Revisao do fluxo de finalizacao no cliente

A desmontagem mostra que, quando `FimRodada` e diferente de zero,
`Proc_15_40_4D1D50` chama primeiro `sp_FinalizaRodada(ID_Rodada)`,
depois consulta `GanhadoresRodada` e emite um `UPDATE Jogador.Premios`
por ganhador. Nao foi localizado no cliente um `BeginTrans`,
`CommitTrans` ou `RollbackTrans` envolvendo essa sequencia.

Isso permite afirmar apenas que ha comandos distintos na ordem observada.
Nao permite afirmar autocommit, isolamento, rollback ou atomicidade da
procedure, do provider ou do servidor. A atualizacao por ganhador pode
ser parcial em caso de falha, mas esse resultado nao foi testado e nao
deve ser tratado como comportamento comprovado.

O corpo de `sp_FinalizaRodada` e o de `sp_SORTEIO` continuam ausentes;
portanto, a garantia de consistencia entre registro da bola, identificacao
dos ganhadores e credito de premio permanece desconhecida.
