# AUD-49 — Cobertura multirow ampliada e rollback das seis candidatas (2026-12-24)

## Escopo e isolamento
Todos os testes comportamentais abaixo foram executados exclusivamente em `Sorteio_Validation_20261224` (SQL Server 2008 R2 SP3). As definições originais vieram do snapshot SQL extraído e foram instaladas temporariamente na base descartável. As candidatas set-based também foram instaladas apenas no laboratório.

Ao final:
- zero triggers instaladas na base descartável;
- zero linhas de teste nos marcadores de `Jogador`, `TransFinan`, `AuxHSBC`, `AuxTransferencia`, `Rodadas`, `Cartelas`, `CartelasVendidas`, `Rodada_Config` e `PreVenda`;
- `dbBingo`, `dbBingo_Origem_2004` e `dbVideoBingo` ONLINE/MULTI_USER;
- nenhum patch aplicado aos bancos originais ou à produção.

## 1. Falhas e rollback das seis candidatas

As seis candidatas set-based foram exercitadas até produzir efeitos funcionais dentro de uma transação e, em seguida, foi injetado um erro controlado no mesmo contexto transacional. A transação foi revertida e o estado persistido foi consultado em outra conexão.

| Candidata | Efeito visto antes da falha | Verificação pós-rollback | Resultado |
|---|---|---|---|
| `tr_TransfBradesco` | Identificação e quantidade de cartões calculadas | Linha de origem ausente | PASS |
| `tr_TransfHSBC` | Identificação e quantidade de cartões calculadas | Linha de origem ausente | PASS |
| `tr_Transferencia` | Identificação e quantidade de cartões calculadas | Linha de origem ausente | PASS |
| `tr_Pagto` | Linha Pagto inserida e TransFinan atualizado | Pagto ausente e TransFinan voltou ao estado original | PASS |
| `tr_EmailAlterado` | Histórico de e-mail inserido e Jogador atualizado | Histórico ausente e e-mail original restaurado | PASS |
| `tr_ComissaoAssociado` | Comissão criada após inserção TransFinan | TransFinan e comissão ausentes | PASS |

6/6 verificações de rollback passaram. A falha foi injetada depois da execução normal da trigger, no mesmo contexto transacional; portanto o teste comprova reversão atômica dos efeitos, mas não substitui testes específicos de tratamento de erro interno de cada trigger.

## 2. Novas falhas multirow confirmadas nas triggers legadas

Cada caso usou uma operação de duas linhas em transação descartável. Os resultados abaixo mostram que o corpo escalar processou apenas parte do conjunto `inserted`/`deleted`.

| Trigger | Entrada | Resultado observado | Defeito |
|---|---:|---|---|
| `tr_ComissaoAssociado` | 2 transações | 1 comissão | 1 transação sem comissão |
| `tr_Premiacao` | 2 prêmios | 1 jogador atualizado | 1 prêmio não refletido no saldo |
| `tr_SaldoPremiacao` | 2 lançamentos | 1 linha de saldo | 1 movimento sem saldo correspondente |
| `tr_CortesiaIndicacao` | 2 indicações | 1 amigo creditado e 1 lançamento | 1 cortesia omitida |
| `tr_PromocaoCredito` | 2 promoções | 1 jogador creditado e 1 flag alterada | 1 promoção permanece sem crédito |
| `tr_SacaPremiacao` | 2 solicitações | 1 jogador debitado e 1 status alterado | 1 solicitação não processada |
| `tr_BonificaAmigo` | 2 transações confirmadas | 1 IndicacaoItem | 1 bônus de indicação omitido |
| `tr_CompraMeta` | 2 rodadas elegíveis | 1 registro Cd_Jogada=12 | 1 rodada sem registro do prêmio |
| `tr_CartelasAUX` | 2 rodadas atualizadas; uma passou a status 255 | 0 cartões copiados, apesar de 1 cartão de origem | seleção escalar pode escolher a linha não elegível e suprimir a cópia |
| `tr_NovaRodada` | 2 rodadas inseridas | 1 rodada vinculada a Programacao | 1 rodada sem ID_Programacao/Vl_SuperBingo |
| `tr_AtualizaVendidas` | 2 vendas inseridas | 1 linha Rodada_Jogadores, 1 UltimaCartela atualizada e 1 débito de créditos | segunda venda não processada integralmente |
| `tr_Chat_Usuarios_Entrada` | 2 usuários inseridos | Qt_Usu=1 e 1 mensagem | contagem e mensagem incompletas |
| `tr_Chat_Usuarios_Saida` | 2 usuários removidos | Qt_Usu=1 e 1 mensagem | contagem e mensagem incompletas |
| `tr_PesqFormaPagto` | 2 registros | 1 jogador marcado Fl_Pesq=-1 | segundo jogador não marcado |

Nota de `tr_AtualizaVendidas`: o teste confirmou que somente uma venda produziu linha em Rodada_Jogadores, atualizou UltimaCartela e debitou créditos. A atribuição a cartões individuais não foi usada como critério, porque os IDs identity gerados no banco descartável não coincidiam com o intervalo legado 1–2.

Somando os seis casos anteriormente confirmados (`tr_TransfBradesco`, `tr_TransfHSBC`, `tr_Transferencia`, `tr_Pagto`, `tr_EmailAlterado` e `tr_ComissaoAssociado`) às 13 novas triggers acima sem duplicar `tr_ComissaoAssociado`, há 19 triggers legadas com defeito multirow reproduzido.

**Adendo AUD-50 (mesma data):** o teste suplementar de `tr_BonificaCompra` confirmou mais um defeito multirow (duas transações elegíveis, mas somente um jogador creditado). Portanto, o inventário consolidado passa a **20 triggers únicas**; ver `AUD-50-TR-BONIFICACAO-COMPRA-MULTIROW-20261224.md`.

## 3. Candidatas set-based das seis triggers prioritárias

As baterias anteriores de tamanhos 1, 2 e 100 continuam válidas:
- transferência: Bradesco, HSBC e Transferência — 9/9 PASS;
- auditoria/pagamento: Pagto, EmailAlterado e ComissaoAssociado — 9/9 PASS;
- total 18/18 verificações multirow PASS.

Os testes de concorrência HSBC e Transferência também passaram no cenário controlado de duas sessões, sem colisão de identificadores. Isso não equivale a stress test prolongado.

## 4. Idempotência de tr_Pagto — gate ainda aberto

A trigger legada e a candidata set-based produziram:
- primeira atualização elegível: 1 Pagto;
- repetição da atualização elegível: 2 Pagto;
- mudança para status não elegível: mantém 2;
- retorno ao status elegível: 3 Pagto.

Conclusão: a versão set-based corrige multirow, mas não idempotência. Não foi escolhida uma chave de deduplicação sem contrato funcional que diferencie repetição técnica de novo pagamento legítimo.

## 5. Reconciliação de tr_RetornoTecBan

O corpo extraído referencia `TransFinan.Dt_Retorno`, coluna ausente nos três schemas consultados (`dbBingo`, `dbBingo_Origem_2004` e base descartável). A trigger não foi instalada. Não adicionar coluna nem substituir por `Dt_Liberacao`, `Dt_Confirmacao` ou `Dt_Credito` sem identificar o schema/versionamento que originou o corpo da trigger.

## 6. Backup verificável de dbVideoBingo — bloqueado

- Serviço SQL Server executa como `NT AUTHORITY\NETWORK SERVICE`.
- `D:\` tinha aproximadamente 102.548 MiB livres segundo `xp_fixeddrives`.
- O SQL Server reconheceu as pastas testadas via `xp_fileexist`, mas não conseguiu abrir/criar os dispositivos de backup em D:.
- As tentativas `BACKUP DATABASE ... COPY_ONLY, CHECKSUM` terminaram em erro 3041 / 3201, com erro de sistema operacional 2 e razão 15105 no ERRORLOG.
- Não foi registrada entrada válida de backup completo em `msdb`; nenhum arquivo passou por `RESTORE VERIFYONLY WITH CHECKSUM`. Não há backup novo a declarar como válido.
- Nenhuma restauração foi executada e o banco original permaneceu ONLINE/MULTI_USER.

A próxima ação necessária é resolver a ACL de uma pasta dedicada para a identidade do serviço SQL Server, mediante revisão local, e então repetir backup, HEADERONLY, VERIFYONLY, SHA-256 e restore sob nome descartável. A inspeção local de grupos/permissões foi submetida à revisão do dispositivo e ainda não foi executada.

## Gates restantes
1. Definir chave funcional e implementar candidata idempotente para `tr_Pagto`; testar replays e concorrência.
2. Reconciliar a proveniência/schema de `tr_RetornoTecBan`.
3. Completar multirow das triggers ainda não testadas, especialmente as dependentes de `dbVideoBingo`, depois de obter clone verificável.
4. Resolver ACL do serviço SQL Server, criar e validar backup de `dbVideoBingo`, restaurar em base descartável e então testar as seis triggers externas.
5. Manter PR #27 sem merge até todos os gates críticos fecharem.

Nenhuma candidata foi implantada em produção.
