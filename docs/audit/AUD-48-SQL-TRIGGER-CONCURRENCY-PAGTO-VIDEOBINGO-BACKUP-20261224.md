# Continuidade SQL — concorrência, idempotência e backup VideoBingo (2026-12-24)

## Ambiente e segurança
- Validações executadas somente em `Sorteio_Validation_20261224` (SQL Server 2008 R2 SP3).
- `dbBingo`, `dbBingo_Origem_2004` e `dbVideoBingo` permaneceram ONLINE/MULTI_USER.
- Nenhuma trigger candidata foi mantida; nenhuma fixture permaneceu; a consulta final encontrou zero triggers na base descartável.
- Nenhuma escrita funcional foi executada nos bancos originais.

## Concorrência das candidatas HSBC e Transferência
Script: `_build_validation_20261224/test_hsbc_transfer_concurrency.py`.

| Candidata | Sessão B aguardou A | Identificadores observados | Colisão | Resultado |
|---|---:|---|---:|---|
| tr_TransfHSBC | Sim | 0,01; 0,02 | Não | PASS |
| tr_Transferencia | Sim | 0,01; 0,02 | Não | PASS |

A sessão A manteve a transação aberta. A sessão B bloqueou até o commit de A. Os registros foram removidos e as triggers descartadas após cada caso. Resultado restrito ao cenário controlado; ainda não equivale a stress test prolongado.

## Multirow das seis candidatas
Scripts executados novamente:
- `test_setbased_transfer_candidates.py`: Bradesco, HSBC e Transferência — lotes de 1, 2 e 100; 9/9 PASS.
- `test_setbased_audit_candidates.py`: Pagto, EmailAlterado e ComissaoAssociado — lotes de 1, 2 e 100; 9/9 PASS.
- Total: 18/18 verificações multirow PASS. Ao final, zero triggers candidatas instaladas e zero fixtures verificadas nos marcadores de teste.

## Idempotência/repetição de tr_Pagto
Script: `test_pagto_idempotency.py`. A trigger legada original e a candidata set-based foram testadas com a mesma sequência de updates em transação descartável:

| Variante | Após 1º update elegível | Após repetição elegível | Após status não elegível | Após retorno ao elegível |
|---|---:|---:|---:|---:|
| Legada escalar | 1 | 2 | 2 | 3 |
| Candidata set-based | 1 | 2 | 2 | 3 |

Conclusão: ambas duplicam o registro Pagto em repetição e em reentrada no estado elegível. A candidata set-based resolve o processamento multirow, mas não é idempotente. Não foi introduzida uma regra de unicidade ou deduplicação sem decisão funcional sobre o que constitui pagamento repetido legítimo. As transações foram revertidas e a trigger foi removida.

## Reconciliação de tr_RetornoTecBan
- Definição extraída usa `TransFinan.Dt_Retorno` no UPDATE de sucesso e falha.
- A coluna está ausente de `TransFinan` em `dbBingo`, `dbBingo_Origem_2004` e `Sorteio_Validation_20261224`; a tabela possui `Cd_Retorno`, `Dt_Liberacao`, `Dt_Confirmacao` e `Dt_Credito`, entre outras.
- `Dt_Retorno` aparece em outra entidade (`LogPremiacaoAlterada`) nos scripts de schema consultados, não em `TransFinan`.
- O corpo da trigger também seleciona variáveis escalares de `INSERTED`, portanto é suspeito de falha multirow, e chama `sp_Creditos` para retorno '00'.
- Classificação: incompatibilidade de schema/proveniência ainda não reconciliada. Não adicionar coluna nem trocar para outra coluna por suposição. É necessário identificar o schema exato da versão que produziu essa trigger e confirmar o contrato do campo de retorno antes de testar ou corrigir.

## Falhas e rollback das seis candidatas
As baterias multirow foram executadas em transações descartáveis e revertidas; os testes de repetição de Pagto também foram revertidos. Ainda falta a bateria explícita de falha induzida após os efeitos de cada uma das seis triggers, com verificação independente de ausência de efeitos persistidos. Portanto, esse gate permanece ABERTO.

## Backup verificável de dbVideoBingo
- Estado antes/depois das tentativas: ONLINE/MULTI_USER.
- Tamanho lógico observado: MDF 6.293,5 MiB e LDF 5,0625 MiB; D: tinha aproximadamente 107,5 GB livres.
- Tentativas de BACKUP COPY_ONLY com CHECKSUM em diretórios do workspace, pasta dos dados e diretório Backup padrão não produziram backup confirmável.
- O primeiro caminho falhou ao abrir o dispositivo (erro de SO 2). As tentativas seguintes retornaram erro SQL 3041; não houve entrada válida em msdb para backup completo e `RESTORE VERIFYONLY WITH CHECKSUM` não passou.
- Arquivos parciais foram removidos/não permaneceram. Não há `.bak` novo a declarar como válido.
- Nenhuma restauração foi executada.

## Próximos gates
1. Executar falha induzida + rollback com verificação pós-rollback para cada uma das seis candidatas.
2. Projetar e testar idempotência de Pagto após definir chave funcional de deduplicação.
3. Obter definição/versionamento de schema que reconcilie `Dt_Retorno` antes de corrigir `tr_RetornoTecBan`.
4. Resolver permissões/caminho de backup SQL Server (NetworkService) ou usar destino aprovado com ACL correta; repetir BACKUP, confirmar histórico msdb, HEADERONLY, VERIFYONLY WITH CHECKSUM, SHA-256 e restaurar sob nome descartável.
5. Somente depois, retomar as seis triggers externas dependentes de dbVideoBingo.

Nenhuma candidata foi implantada em produção, e o PR não foi mesclado.
