# R66 — integração dos writers no schema dbBingo completo (fixture sintética)

Data: 2026-12-23  
Run base de writers: [51253183932](https://github.com/alexoaraujo/sorteio/actions/runs/51253183932)  
Run de caracterização de repetição: [51253723834](https://github.com/alexoaraujo/sorteio/actions/runs/51253723834)  
Artefato mais recente: [sorteio-full-dbBingo-schema-smoke](https://github.com/alexoaraujo/sorteio/actions/runs/51253723834/artifacts/17628114394), ID `17628114394`.

## 1. Schema restaurado em SQL Server descartável

Fonte: `decompiler/SQL/scripts/schema_dbBingo_2004.sql`.

- Git blob: `f3ca7b1728f383c63539e0b4f56a3e6453821072`
- SHA-256: `58e9ad380095b5b29ccb3a1aec01b623346d472a49aed33c6ae2a2520516413d`
- Batches executados: **984/988**
- Tabelas: 161
- Procedures: 41
- Rules: 2
- User-defined types: 4
- Views instaladas: 4

Views instaladas:
- `view_LogAcaoBGO`
- `view_ComissaoBGO`
- `view_QuemJoga`
- `view_UltimaRodada`

Views puladas por dependência:
- `view_LogAcaoVBGO` e `view_ComissaoVBGO`: exigem a base `dbVideoBingo`;
- `view_LogAcao` e `view_Comissao`: dependem das duas views anteriores.

## 2. Writers testados

Todas as fixtures foram criadas dentro de uma base efêmera SQL Server 2022. Nenhuma base de produção foi acessada.

### 2.1 Sorteio normal — StatusRodada 0

`sp_SORTEIO` foi executada com uma cartela e uma bola sintéticas.

- `Cartelas.Sorteado`: 0 → 1
- `Qt_BolasLinha1`: 0 → 1
- `BolasRodada`: `BolaNum=1`, `BolaSorteada=1`, `Fl_Cancelada=0`
- Outputs: `Cd_Jogada=0`, `Qt_JogadoresParaBater=-1`, `FimRodada=0`

### 2.2 Cancelamento

A mesma bola foi cancelada uma vez.

- `Cartelas.Sorteado`: 1 → 0
- `Qt_BolasLinha1`: 1 → 0
- `BolasRodada.Fl_Cancelada`: 0 → -1
- Outputs: `Cd_Jogada=0`, `Qt_JogadoresParaBater=-1`, `FimRodada=0`

A repetição do cancelamento foi caracterizada no run [51253723834](https://github.com/alexoaraujo/sorteio/actions/runs/51253723834), artefato [17628114394](https://github.com/alexoaraujo/sorteio/actions/runs/51253723834/artifacts/17628114394):
- segunda chamada retorna SQL error `22003`, arithmetic overflow ao converter `-1` para `tinyint`;
- estado permanece cancelado: `Sorteado=0`, `Qt_BolasLinha1=0`, `Fl_Cancelada=-1`.

A repetição, portanto, não é um no-op idempotente: ela retorna erro, embora a falha não altere o estado após o primeiro cancelamento.

### 2.3 Linha — StatusRodada 10

A fixture foi preparada para que a bola sintética completasse a quinta posição de uma linha.

- `GanhadoresRodada`: `Cd_Jogada=10`, `Cd_Jogador=2`, `Cd_Cartela=2`, `Vl_Premio=100`
- `Rodadas.StatusRodada`: 10 → 11
- `Rodadas.Qt_BolasLinha`: 1
- Próxima jogada 11 marcada como executada
- Outputs: `Cd_Jogada=11`, `Qt_JogadoresParaBater=-1`, `FimRodada=0`

### 2.4 Bingo — StatusRodada 11

A procedure `sp_SORTEIO_Ganhadores` foi executada diretamente sobre uma cartela sintética marcada como vencedora.

- `GanhadoresRodada`: `Cd_Jogada=11`, prêmio 200
- `GanhadoresRodada`: `Cd_Jogada=90`, prêmio acumulado 100
- `Rodada_Config.Vl_Acumulado`: 100 → 0
- `Rodadas.Qt_BolasBingo`: 1
- `Rodadas.StatusRodada`: 11 → 255
- Jogada 255 marcada como executada
- Outputs: `Cd_Jogada=255`, `Qt_JogadoresParaBater=-1`, `FimRodada=-1`

### 2.5 Finalização

`sp_FinalizaRodada` foi executada com uma jogada pendente.

- `Programacao.Situacao`: 0 → 4
- `Rodadas.Dt_FimRodada`: preenchido
- `Rodada_Jogadas.Fl_Jogou`: 0 → -1

## 3. Conclusão

O run confirma, no schema versionado e com dados sintéticos:
- sorteio normal;
- cancelamento de bola;
- premiação de linha;
- premiação de bingo e acumulado;
- transição para próxima jogada e fim de rodada;
- finalização e atualização de Programacao.

Isso fecha a primeira rodada de testes de integração dos writers no schema completo. Não comprova concorrência entre processos, idempotência do writer legado, recuperação após falha de conexão, equivalência com o binário implantado ou ausência de diferenças entre o schema arquivado e o banco de produção.

## 4. Próximos gates

1. Recuperar/provisionar `dbVideoBingo` para as quatro views restantes.
2. Testar concorrência de dois clientes sobre a mesma rodada em banco descartável.
3. Caracterizar explicitamente o cancelamento repetido e a alocação `COUNT(*)+1`; não alterar sem decisão de compatibilidade.
4. Vincular scripts SQL e versão implantada por evidência autorizada antes de promover adaptador real.
5. Manter a equivalência VB6/Python não certificada até haver oráculo diferencial autorizado.
