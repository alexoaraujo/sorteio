# AUD-743 — Reconciliação dos 142 registros, 132 referências de fonte e VBP consolidado — 2026-12-30

## Escopo

Auditoria estática/read-only de dois artefatos no branch histórico `decompiler`:
- `decompiler/15_SORTEIO_EXE/00_INVENTARIO/MAPA_VB_DECOMPILER_142.csv`, blob `64d4d76e05fbfed6f324f563c53f04af966ed131`;
- `decompiler/15_SORTEIO_EXE/06_EQUIVALENCIA/SorteioEquivalencia.consolidado.vbp`, blob `3550d26edce29cc6dbaede533dd2170e20bca414`.

Nenhum binário, biblioteca, typelib, COM ou banco foi executado/carregado/acessado. Nenhum arquivo original foi alterado. Este relatório não declara equivalência semântica nem compilabilidade.

## Resultado do cruzamento

| Verificação | Resultado |
|---|---:|
| Registros no mapa | 142 |
| VAs distintas no mapa | 142 |
| Registros com `fonte_15` | 132 |
| Registros sem `fonte_15` | 10 |
| Caminhos físicos de fonte distintos entre os 132 | 33 |
| Componentes no VBP consolidado | 77 |
| Módulos BAS declarados | 69 |
| Classes declaradas | 8 |
| Caminhos do mapa representados no VBP | 33/33 |
| Caminhos não representados | 0 |

O VBP contém 77 componentes, mas os 132 vínculos são registros de procedimentos distribuídos por 33 arquivos. Não se deve equiparar nem somar essas unidades.

## Distribuição dos estados do mapa

| Estado | Quantidade | Interpretação conservadora |
|---|---:|---|
| `parcial` | 93 | Há arquivo de destino indicado; conteúdo ainda parcial |
| `adaptador_caminho_normal` | 20 | Mapeamento/adaptador por caminho normal; não prova identidade semântica |
| `contrato_slot` | 14 | Há contrato/slot associado; dispatch/receiver ainda não confirmado |
| `caminho_normal_sem_corpo` | 5 | Nome lógico e caminho existem, mas o mapa declara ausência de corpo |
| `rastreado_sem_traducao` | 10 | Sem caminho de fonte; inventário estrutural apenas |

Os 132 registros com caminho dividem-se nos quatro primeiros estados. Os 10 sem caminho correspondem aos componentes `basSenhaMes` e `frmSenhaMes`; não se reconstrói nem documenta algoritmo operacional de credenciais/autorização.

## Cinco registros com caminho, mas sem corpo

| VA | Objeto | Nome lógico | Arquivo indicado |
|---|---|---|---|
| `004C1600` | `frmSorteioRandomico` | `CalcValoresTeste` | `02_CODIGO/SORTEIO/basEventosSorteioRecuperados.bas` |
| `004C18C0` | `frmSorteioRandomico` | `CalcValoresEspecial` | `02_CODIGO/SORTEIO/basEventosSorteioRecuperados.bas` |
| `004D1A90` | `frmSorteioRandomico` | `SortearBolaOLD` | `02_CODIGO/SORTEIO/basEventosSorteioRecuperados.bas` |
| `004D3F70` | `frmSorteioRandomico` | `MostraCartelaMaisAvancadaOLD` | `02_CODIGO/SORTEIO/basEventosSorteioRecuperados.bas` |
| `004D7AB0` | `frmSorteioRandomico` | `CodigoAntigo` | `02_CODIGO/SORTEIO/basEventosSorteioRecuperados.bas` |

A existência do arquivo BAS não implica que cada uma dessas cinco rotinas tenha corpo recuperado. Não criar stubs que aparentem implementação.

## Dez registros sem referência de fonte

| VA | Objeto | Situação |
|---|---|---|
| `00489B40` | `basSenhaMes` | rastreado sem tradução |
| `0048D1E0` | `basSenhaMes` | rastreado sem tradução |
| `0048D730` | `basSenhaMes` | rastreado sem tradução |
| `0048DDD0` | `basSenhaMes` | rastreado sem tradução |
| `0048F4B0` | `basSenhaMes` | rastreado sem tradução |
| `0048F850` | `basSenhaMes` | rastreado sem tradução |
| `0048FEA0` | `basSenhaMes` | rastreado sem tradução |
| `00490700` | `frmSenhaMes` | rastreado sem tradução |
| `004902C0` | `frmSenhaMes` | rastreado sem tradução |
| `00490AB0` | `frmSenhaMes` | rastreado sem tradução |

Esses dez VAs já haviam sido identificados em AUD-741. Os exports existentes são decompilados, não fontes canônicas. A análise continua limitada ao inventário estrutural.

## Distribuição por arquivo

Os 33 caminhos de fonte foram agrupados por quantidade de registros no próprio mapa; todos os 33 são representados no VBP consolidado. O maior grupo é `basConfigGeralRecuperado.bas` (12), seguido por `basProgramacaoEstadoRecuperado.bas` (11), `basEventosSorteioRecuperados.bas` (10), `basEventosVisuaisRecuperados.bas` (8) e `basCalcValoresRecuperado.bas` (8). Essa distribuição mede apontamentos de VA, não linhas de código nem cobertura funcional.

## Reconciliação com AUD-737 e correção de AUD-740

O inventário de 50 candidatos de nomes de evento foi posteriormente reconciliado em AUD-737 com a expressão histórica exata do Workflow49. O cruzamento adicional de AUD-742 encontrou 13/13 assinaturas UnknownEvent em exports FRM e 13/13 literais candidatos correspondentes. Isso aumenta a corroborabilidade estática dos nomes, mas não prova dispatch nem receiver em runtime.

Assim, a observação de AUD-740 que dizia que a tabela primária dos 50 candidatos ainda não havia sido reconciliada está superada por AUD-737. A ressalva sobre ausência de prova dinâmica continua válida.

## Limitações e próximos passos

1. O mapa liga VAs a arquivos e nomes lógicos; não é uma tabela de equivalência semântica.
2. Os 83 endereços inferidos de nomes gerados no parser da listagem permanecem heurísticos; cruzamento por VA não os transforma em entrypoints confirmados.
3. Não há compilação VB6 certificada, execução do PE original, confirmação de eventos, receivers COM, equivalência visual ou validação de persistência.
4. Recuperar, em trilha separada, corpos seguros dos cinco registros `caminho_normal_sem_corpo`, sem fabricar implementação.
5. Prosseguir com os 132 vínculos por assinatura, intervalo e evidência de corpo, marcando explicitamente a procedência do VA; manter os dez registros relacionados a senha/autorização apenas no inventário estrutural.

## Conclusão

O mapa contém 142 VAs distintos; 132 têm caminho de fonte e esses 132 estão distribuídos por 33 arquivos, todos declarados no VBP consolidado. O mapa mantém 93 parciais, 20 adaptadores, 14 contratos de slot e cinco caminhos sem corpo. Dez VAs continuam sem referência de fonte, todos nos componentes de senha/autorização. A integridade referencial estática foi confirmada; a reconstrução semântica integral permanece incompleta e não certificada.
