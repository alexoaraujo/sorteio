# AUD-744 — Auditoria textual dos 132 vínculos VA→fonte — 2026-12-30

## Escopo e método

Auditoria read-only dos 132 registros com `fonte_15` em `decompiler/15_SORTEIO_EXE/00_INVENTARIO/MAPA_VB_DECOMPILER_142.csv` (blob `64d4d76e05fbfed6f324f563c53f04af966ed131`). Foram recuperados os 33 arquivos BAS distintos indicados pelo mapa no branch `decompiler`, e pesquisada a ocorrência literal de cada VA no respectivo arquivo, sem distinção de maiúsculas/minúsculas.

O critério mede **menção textual do VA no arquivo apontado**. Não prova, isoladamente, que o VA delimite a rotina VB6, que o comentário esteja correto, que o corpo seja equivalente ou que o caminho seja compilável. Nomes de funções adaptadoras foram deliberadamente tratados como secundários: eles podem ser diferentes do nome lógico original.

Nenhum EXE, DLL, OCX, typelib, COM ou banco foi executado/carregado/acessado. Não houve alteração de fontes originais.

## Resultado agregado

| Medida | Resultado |
|---|---:|
| Registros com fonte no mapa | 132 |
| Arquivos BAS distintos consultados | 33 |
| VAs encontrados textualmente no arquivo apontado | 121 |
| VAs sem ocorrência literal no arquivo apontado | 11 |
| Taxa de ocorrência textual | 91,7% |

Os 121 casos são **corroboração textual por VA**, não validação semântica ou de limites de procedimento. Os 11 casos abaixo foram mantidos como pendências explícitas.

## Os 11 casos sem ocorrência literal do VA

| VA | Objeto | Nome lógico | Arquivo indicado | Estado no mapa |
|---|---|---|---|---|
| `00494DD0` | `frmProgramacao` | `cmdProcessar_Click` | `basFluxoProgramacaoRecuperado.bas` | parcial |
| `004975C0` | `frmProgramacao` | `Form_Load` | `basFluxoProgramacaoRecuperado.bas` | parcial |
| `0049A3F0` | `frmProgramacao` | `grd_HeadClick` | `basFluxoProgramacaoRecuperado.bas` | parcial |
| `004913F0` | `frmProgramacao` | `cmdAtualizar_Click` | `basFluxoProgramacaoRecuperado.bas` | parcial |
| `004B8C80` | `frmSorteioRandomico` | `tmrIniSorteio_Timer` | `basEventosSorteioRecuperados.bas` | parcial |
| `004C1600` | `frmSorteioRandomico` | `CalcValoresTeste` | `basEventosSorteioRecuperados.bas` | caminho_normal_sem_corpo |
| `004C18C0` | `frmSorteioRandomico` | `CalcValoresEspecial` | `basEventosSorteioRecuperados.bas` | caminho_normal_sem_corpo |
| `004D1A90` | `frmSorteioRandomico` | `SortearBolaOLD` | `basEventosSorteioRecuperados.bas` | caminho_normal_sem_corpo |
| `004D3F70` | `frmSorteioRandomico` | `MostraCartelaMaisAvancadaOLD` | `basEventosSorteioRecuperados.bas` | caminho_normal_sem_corpo |
| `004D7AB0` | `frmSorteioRandomico` | `CodigoAntigo` | `basEventosSorteioRecuperados.bas` | caminho_normal_sem_corpo |
| `004D89D0` | `VBGuard` | `Proc_16_0_4D89D0` | `basVBGuardRecuperado.bas` | parcial |

## Análise dos grupos

### 1. `basFluxoProgramacaoRecuperado.bas` — quatro VAs ausentes

O arquivo contém adaptadores de inserção/cópia, predicados de período, ordenação e projeções de fluxo. Seus comentários referem-se a outras regiões (por exemplo, `00495356`, `004957CD`, `00496286`, `004918E8`, `00493892`, `0049A4CF`) e um comentário genérico `Form_Load 00497xxx`. Não há as quatro VAs específicas do mapa. Logo, o vínculo de caminho não basta para atribuir esses corpos a essas quatro entradas.

### 2. `basEventosSorteioRecuperados.bas` — seis VAs ausentes

O arquivo contém adaptadores de relógio/timer e classificadores, além de cinco stubs vazios para rotinas antigas. Os stubs preservam comentários com endereços internos de salto/epílogo:
- `CalcValoresTeste`: `004C1654 → 004C1856`
- `CalcValoresEspecial`: `004C1914 → 004C1B16`
- `SortearBolaOLD`: `004D1AE4 → 004D1CE6`
- `MostraCartelaMaisAvancadaOLD`: `004D3FC4 → 004D41C6`
- `CodigoAntigo`: `004D7B04 → 004D7D06`

Esses endereços internos não são os VAs de entrada do mapa. O próprio arquivo registra que os caminhos normais saltam ao epílogo e que o código histórico não foi recuperado. Não converter esses stubs em implementações.

A rotina de timer `tmrIniSorteio_Timer` também não tem o VA `004B8C80` no arquivo. A presença de outro código de contagem regressiva/timer não confirma esse vínculo.

### 3. `basVBGuardRecuperado.bas` — um VA ausente

O arquivo contém o decisor de ação e a projeção de retorno de VBGuard, com comentários em outras VAs (incluindo `004D9483`). Não contém `004D89D0`; portanto, o vínculo específico permanece não corroborado textualmente.

## Sobre nomes de procedimentos

A comparação anterior por igualdade entre `nome_logico` e nome de Sub/Function retornou falsos negativos porque os BAS são adaptadores de teste, com nomes novos e contratos simulados. O critério mais adequado para esta etapa foi procurar o VA no arquivo apontado. Mesmo assim, a presença textual não substitui a inspeção dos limites de procedimento nem a confirmação de origem do comentário.

## Próximas ações

1. Manter os 11 casos acima como `VA_SOURCE_TEXT_MISSING`; não preencher VA ausente por inferência de nome.
2. Nos quatro casos de programação, recuperar a evidência primária de cada VA (export FRM/listagem nativa e intervalo de procedimento) antes de associar corpo.
3. Nos cinco stubs sem corpo, registrar explicitamente que só há evidência de fluxo de salto/epílogo; procurar outra fonte estática que contenha corpo útil, sem fabricar código.
4. Para `004B8C80` e `004D89D0`, rastrear os VAs nas listagens/mapas e nas exportações FRM correspondentes.
5. Para os 121 casos com ocorrência, realizar uma etapa seguinte de associação por bloco de comentário e intervalo de procedimento, classificando a confiança do vínculo. Não promover automaticamente o status do mapa.

## Conclusão

121/132 vínculos possuem menção literal do VA no arquivo BAS indicado. Os 11 restantes foram identificados e classificados por grupo, incluindo cinco rotinas que o próprio arquivo documenta como stubs sem corpo recuperado. O resultado melhora a rastreabilidade, mas não certifica equivalência funcional nem reconstrói o código VB6 canônico.
