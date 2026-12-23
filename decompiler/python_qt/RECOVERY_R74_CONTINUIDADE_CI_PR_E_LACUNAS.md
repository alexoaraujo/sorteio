# R74 — continuidade de CI, PR e frentes de recuperação

Data: 2026-12-23
Branch: `integration/p0-descriptor-clean-20261222`
HEAD verificado: `394d26ffc314c8ff446721b91ae2c97b93b32bbc`

## 1. CI do HEAD

O workflow `Python Qt prototype static tests` executou no HEAD acima:
- Run: [51242210065](https://github.com/alexoaraujo/sorteio/actions/runs/51242210065)
- Job: `unit-tests`
- Resultado: `success`
- Instalação de bibliotecas nativas Qt: concluída
- Compilação de `decompiler/python_qt`: concluída
- Testes unitários: 22 executados; o log registra `Ran 22 tests`
- Os três testes de `test_senha_mes_dialog` foram executados e concluíram `ok`.

Esse resultado valida o protótipo e os contratos sintéticos cobertos pelos testes. Não constitui equivalência funcional com VB6 nem homologação de autorização.

## 2. Estado observado da PR #22

Consulta em 2026-12-23:
- PR #22: aberta, não mesclada.
- `mergeable: true` na resposta atual da API.
- Comparação base/head: `ahead`, 266 commits à frente, zero atrás.
- Comparação lista 300 arquivos alterados.
- Revisões: uma submissão `COMMENTED`; nenhuma aprovação formal identificada.
- Threads de revisão inline: nenhuma retornada.

Referências:
- [PR #22](https://github.com/alexoaraujo/sorteio/pull/22)
- [Comparação base/head](https://github.com/alexoaraujo/sorteio/compare/decompiler...integration/p0-descriptor-clean-20261222)

A condição de mergeability é uma observação da API no momento da consulta, não uma autorização para mesclar. A PR deve permanecer aberta até revisão humana e decisão explícita.

## 3. Inventário estrutural de basSenhaMes

O CSV `decompiler/15_SORTEIO_EXE/00_INVENTARIO/INVENTARIO_ESTRUTURAL_SENHA.csv` confirma sete entradas no módulo e três entradas/eventos no formulário. O inventário registra endereços, retornos, limpeza de pilha, slots de argumentos observados, contagem de instruções/chamadas e presença de handler de erro.

| Entrada | Retorno | Limpeza de pilha | Slots observados | Instruções | Chamadas |
|---|---|---:|---:|---:|---:|
| 00489B40 | 0048D1D4 | 12 | 3 | 3329 | 364 |
| 0048D1E0 | 0048D720 | 8 | 2 | 344 | 47 |
| 0048D730 | 0048DDC3 | 4 | 1 | 397 | 46 |
| 0048DDD0 | 0048F495 | 8 | 2 | 1276 | 150 |
| 0048F4B0 | 0048F840 | 12 | 3 | 244 | 30 |
| 0048F850 | 0048FE8E | 12 | 2 | 394 | 42 |
| 0048FEA0 | 004902B5 | 0 | 0 | 272 | 36 |

Esses números são metadados do listing PE. Slots e limpeza de pilha não definem, isoladamente, tipos VB6, ByRef/ByVal, subtipo Variant ou semântica de retorno. A documentação mantém a análise no nível estrutural e não publica a sequência de transformação de autorização.

## 4. Contratos de persistência — estado e lacunas

O protótipo possui:
- `RoundRepository` como Protocol de operações de ciclo de vida;
- `ProgramRepository` como Protocol para agendas/configuração;
- `ado_contracts.py` documentando parâmetros estáticos de `sp_SORTEIO`;
- testes do contrato ADO que verificam ordem, tipo e direção dos parâmetros.

Limites identificados:
1. O contrato ADO presente é de `sp_SORTEIO`, não de `basSenhaMes`.
2. Os Protocols ainda não especificam atomicidade, idempotência, concorrência, recuperação após falha ou semântica de cancelamento.
3. Não existe evidência suficiente para declarar que um fake em memória reproduz a semântica do SQL Server legado.
4. A próxima implementação segura deve definir explicitamente o contrato de persistência do domínio de rodada e criar um fake isolado com falhas injetáveis; seus testes devem ser rotulados como testes do contrato novo, não como equivalência VB6/SQL Server.
5. Nenhuma conexão com banco de produção foi realizada.

## 5. Proveniência de [ESP+14h] em 6605B680

**Pendente — não resolvido nesta revisão.**

A observação estática anterior registra `EDI = [ESP+14h]`, seguida de acessos derivados ao objeto e uma gravação num campo do objeto referenciado. A origem do slot de pilha não pode ser inferida apenas dessa instrução: é necessário recuperar o prólogo/epílogo, o frame completo e todos os caminhos de entrada/callers até o ponto.

A varredura dos mapas PE_MAP_A/B disponíveis não encontrou, nos arquivos consultados, uma ocorrência textual diretamente pesquisável dos endereços `6605B680`, `66068595` ou `660687A4`. Isso não prova ausência de código no binário; apenas indica que esses mapas não forneceram a listagem simbólica necessária. O elo entre o contexto de `6605B680` e o fluxo de `66068595` continua sem comprovação.

Próxima evidência necessária: disassembly completo da função contendo `6605B680`, limites da função e xrefs/callers do alvo, com os bytes e offsets de arquivo/RVA preservados. Não inferir o chamador nem classificar o objeto como root/nó sem esse material.

## 6. Critérios objetivos de conclusão

- [x] CI Qt aprovado no HEAD `394d26f`.
- [x] PR aberta e não mesclada; comparação base/head sem commits atrás.
- [x] Inventário estático dos sete procedimentos registrado.
- [ ] Aprovação formal/revisão humana da PR.
- [ ] Contrato de persistência do domínio formalizado (transações, idempotência, concorrência e falhas).
- [ ] Fake isolado e testes de contrato sintéticos implementados.
- [ ] Disassembly/callers completos para resolver a proveniência de `[ESP+14h]`.
- [ ] Revisão final das lacunas e critérios de migração.

## 7. Limites de execução

Nenhum EXE/DLL/OCX/TLB foi executado ou alterado. Nenhum banco de produção foi acessado. Não foi implementado gerador, verificador ou automação de credenciais mensais. Não foi declarado teste diferencial nem equivalência funcional com VB6.
