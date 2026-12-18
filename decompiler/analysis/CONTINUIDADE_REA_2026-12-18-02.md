# Continuidade REA — checkpoint 2026-12-18 (rodada seguinte)

Branch: `decompiler`  
Commit-base verificado: `a8f5c30540cb88e1b974938029a0a7e1b9f818d2`  
Escopo: auditoria técnica, engenharia reversa estática, contratos COM/ADO/SQL Server e reconstrução de software legado. Sem execução de votação, apuração ou infraestrutura eleitoral.

## 1. Readback independente do inventário mais recente

Workflow: [50206105175 — Sorteio recovery inventory](https://github.com/alexoaraujo/sorteio/actions/runs/50206105175)  
Artifact: `17186229203` (`recovery-inventory`)  
SHA-256 do ZIP calculado localmente: `b20da4628013074b56a9b9c36458a63dfbcc4c8edd80906e4d02da7893751693`  
Tamanho ZIP: 947.765 bytes. O ZIP contém `recovery.sqlite` (9.728.000 bytes) e os JSONs de inventário.  
`PRAGMA integrity_check` do SQLite: `ok`.

O artefato informa checkout `1fb70f4395148ec6fe1fa84ac502a2d4087b62b2`, limpo. A identidade registrada para `Sorteio.exe` é SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.

### Métricas verificadas

| Métrica | Valor |
|---|---:|
| Componentes/procedimentos inventariados | 142 |
| Cobertura estrutural | 132/142 = 92,96% |
| Parcial ou adaptador | 113/142 = 79,58% |
| Estados parciais | 93 |
| Adaptadores de caminho normal | 20 |
| Caminhos normais sem corpo | 5 |
| Contratos de slot | 14 |
| Rastreados sem tradução | 10 |
| Comandos DSX | 34 |
| Parâmetros DSX | 79 |
| Chamadas DSX corroboradas estaticamente | 11/34 = 32,35% |
| Chamadas DSX inconclusivas | 23/34 = 67,65% |
| Call sites nas 11 DISPIDs corroboradas (CSV V2) | 32 |
| Assertion sites indexados | 1.416 |
| Registros CSV indexados | 19.567 |
| Arquivos de evidência indexados | 418 |
| Avaliações VB6 previstas / executadas | 1.470 / 0 |
| Binários compilados / equivalência certificada | 0 / 0 |

Essas porcentagens descrevem inventário e cobertura estrutural/pseudocódigo, não recuperação de código-fonte original nem equivalência funcional.

## 2. Reconciliação do catálogo DSX

O catálogo V2 atualiza a revisão documental mais antiga: há 32 call sites corroborados distribuídos por 11 DISPIDs, não apenas os nove DISPIDs registrados no relatório inicial.

DISPIDs corroboradas:
- `03FE` — qryNRodadaAtual (2 sites)
- `0434` — qryCartelasRodada (2)
- `0448` — qryJogadoresBaterLinha (2)
- `044E` — qryJogadoresBaterBingo (2)
- `0458` — sp_IniciarVenda (1)
- `04AC` — qryCadConfigGeralRodada (2)
- `04D6` — qryBuscaJogoRodada (11)
- `04DC` — qryBuscaCadJogada (6)
- `04F1` — qryAtuJogoRodadaAtual (1)
- `052F` — qryBuscaValoresRodada (2)
- `0581` — sp_AtuConfigRodadaEmVenda (1)

Os 17 sites adicionais do V2 sobre o V1 concentram-se em `AchaJogoRodadaAtual`: 11 sites para `qryBuscaJogoRodada` e seis para `qryBuscaCadJogada`. Os 23 restantes permanecem inconclusivos.

### Fila de 23 pendências

- 11 P1 — receptor de Recordset: `042B`, `045A`, `0478`, `04A8`, `04C0`, `04CA`, `04CD`, `04F7`, `0509`, `0528`, `0535`.
- 3 P2 — binder independente, sem prova de identidade com o objeto designer: `03F3`, `046F`, `057A`.
- 9 P3 — ocorrência textual/evento sem fluxo de chamada confirmado: `03F9`, `046D`, `04E4`, `04E6`, `04E8`, `0510`, `0513`, `0556`, `0560`.

O workflow `11-dsx-resolution.yml` explicitamente classifica PUSH/CALL próximo como candidato, não como chamada confirmada. A rotina exige identidade dos bytes, âncoras do grafo, cadeia de ponteiros e validação do receptor. Nenhum dos 23 deve ser promovido apenas por proximidade ou por string.

## 3. Correção de interpretação — binders independentes

A revisão de indiretas distingue quatro rotas ADO manuais:
- `03F3 sp_NovaRodada` ↔ binder candidato `004A11E0`;
- `046F qryAtuStatusRodada` ↔ binder candidato `004A9530`;
- `0478 qryVerStatusRodada` ↔ binder candidato `004A7BA0`;
- `057A sp_AtuInfoRodada_Config` ↔ binder candidato `004A4860`.

A existência desses binders, nomes literais ou parâmetros semelhantes não comprova que sejam os receptores do designer DataEnvironment. As assinaturas e parâmetros divergem em pontos relevantes; manter separados até prova por def-use, receptor e call site.

## 4. Execução focada: acionamento não observado

Foi criado o marcador `decompiler/25_DSX_RESOLUTION/CONTINUIDADE_ANALISE_2026-12-18.md`, commit `a8f5c30540cb88e1b974938029a0a7e1b9f818d2`, dentro do filtro de paths do workflow 11.

O workflow está ativo e configurado para `workflow_dispatch` e `push` em `decompiler/25_DSX_RESOLUTION/**`. Entretanto, após o commit, a consulta de runs associados ao SHA por evento `push` retornou zero execuções. A conexão GitHub disponível não expõe ação de dispatch manual; portanto não foi possível iniciar diretamente a nova análise focada nesta sessão.

Workflow: [Sorteio focused COM receiver and DSX resolution](https://github.com/alexoaraujo/sorteio/blob/main/.github/workflows/11-dsx-resolution.yml).

## 5. Integridade e segurança

- ZIP do inventário baixado e SHA-256 verificado.
- SQLite validado por `PRAGMA integrity_check`.
- Identidade SHA-256 de `Sorteio.exe` lida do inventário.
- Nenhum binário original sobrescrito.
- Nenhum executável ou DLL foi iniciado.
- Nenhuma conexão SQL foi aberta e nenhuma instrução SQL foi executada.
- Nenhuma equivalência funcional foi declarada.

## 6. Próxima ação necessária

**Intervenção do mantenedor:** no GitHub, abrir Actions → `Sorteio focused COM receiver and DSX resolution` → Run workflow → branch `decompiler`. Depois que o run terminar, os artefatos e logs poderão ser recuperados e analisados sem repetir as etapas já concluídas.

Após esse run, continuar com a fila P1 dos 11 Recordsets e a análise de def-use/receptor; em seguida P2 e P3. Se o workflow não estiver disponível para execução manual na interface, conceder à conexão usada nesta sessão permissão/ação de GitHub Actions workflow dispatch ou iniciar o workflow manualmente pelo próprio GitHub.
