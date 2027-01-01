# AUD-892 - Crosswalk dos controles ausentes com os accessor callsites

**Data:** 2027-01-01
**Branch:** `reconstruction/vb6-source-parser-20261230`
**Fontes:** AUD-728 (306 accessor callsites) e AUD-891 (62 controles ausentes localmente).

## 1. Resultado consolidado

Dos 62 controles presentes nos candidatos externos e ausentes nos designers locais, **18 possuem evidencia de accessor no AUD-728**, cobrindo **81 callsites**. Os 18 nomes e classes conferem exatamente com `designer_type` no AUD-728. Os outros 44 nao possuem callsite correspondente nesse inventario; isso nao prova que estejam sem uso, especialmente porque paineis e controles de layout podem ser apenas containers.

| Formulario | Ausentes localmente | Com accessor | Callsites |
|---|---:|---:|---:|
| `frmConfigGeralRodada` | 16 | 0 | 0 |
| `frmDtIniSorteio` | 3 | 0 | 0 |
| `frmProgramacao` | 10 | 8 | 31 |
| `frmSelecConfig` | 4 | 0 | 0 |
| `frmSorteioRandomico` | 29 | 10 | 50 |
| **Total** | **62** | **18** | **81** |

## 2. Controles com accessor evidence

### frmProgramacao - 31 callsites

| Controle | Callsite count |
|---|---:|
| `cboTipoRodada` | 6 |
| `cboTipoSerie` | 4 |
| `cmdApagar` | 1 |
| `cmdAtualizar` | 4 |
| `cmdChecaInconsistencia` | 1 |
| `cmdProcessar` | 1 |
| `cmdVisualizar` | 2 |
| `grd` | 12 |

### frmSorteioRandomico - 50 callsites

| Controle | Callsite count |
|---|---:|
| `Bilhete` | 2 |
| `Painel` | 2 |
| `cboProgramacao` | 17 |
| `chkEnviarEmail` | 1 |
| `cmdCancelar` | 5 |
| `cmdDt` | 6 |
| `cmdPause` | 5 |
| `cmdPlay` | 5 |
| `cmdProgramacao` | 3 |
| `cmdVerVenda` | 4 |

Os 18 controles sao os seguintes, por formulario:

- `frmProgramacao`: `cboTipoRodada`, `cboTipoSerie`, `cmdApagar`, `cmdAtualizar`, `cmdChecaInconsistencia`, `cmdProcessar`, `cmdVisualizar`, `grd`.
- `frmSorteioRandomico`: `Bilhete`, `Painel`, `cboProgramacao`, `chkEnviarEmail`, `cmdCancelar`, `cmdDt`, `cmdPause`, `cmdPlay`, `cmdProgramacao`, `cmdVerVenda`.

## 3. Limites

O AUD-728 prova localizacao estatica de callsites/accessors no PE map e valida os intervalos de procedimento; nao prova dispatch COM em runtime nem resolve sozinho IID/slot/semantica de cada propriedade. Os 44 controles restantes podem ser containers, controles sem accessor nos procedimentos cobertos ou casos ainda nao inventariados. Nao converter ausencia no CSV em prova de ausencia de uso.

O CSV anexo preserva os 62 controles, classes, quantidades de callsites, enderecos de chamada e nomes de procedimentos. Os nomes de procedimentos mantem o estado de evidencias do AUD-728; nao sao renomeados aqui.

## 4. Proxima etapa

Priorizar a correlacao dos 81 callsites com os 18 controles, extraindo os slots, propriedades e tipos de argumento quando houver evidencia independente em TypeLib/PE. Em paralelo, classificar os 44 sem callsite como containers, controles sem uso demonstrado ou lacunas de cobertura, sem assumir nenhuma dessas categorias por nome apenas.
