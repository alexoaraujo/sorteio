# AUD-892 — Crosswalk corrigido após revisão de receiver (2027-01-01)

**Data:** 2027-01-01
**Branch:** `reconstruction/vb6-source-parser-20261230`
**Fontes:** AUD-728 (306 accessor callsites), AUD-891 (62 controles ausentes localmente) e correção de receiver AUD-896.

## 1. Resultado consolidado corrigido

Dos 62 controles presentes nos candidatos externos e ausentes nos designers locais, **17 possuem evidência de accessor no AUD-728 após a exclusão de dois falsos positivos**, cobrindo **79 callsites**. Os outros 45 não possuem callsite atribuído após esta correção; isso não prova ausência de uso.

| Formulário | Ausentes localmente | Com accessor | Callsites |
|---|---:|---:|---:|
| `frmConfigGeralRodada` | 16 | 0 | 0 |
| `frmDtIniSorteio` | 3 | 0 | 0 |
| `frmProgramacao` | 10 | 8 | 31 |
| `frmSelecConfig` | 4 | 0 | 0 |
| `frmSorteioRandomico` | 29 | 9 | 48 |
| **Total** | **62** | **17** | **79** |

## 2. Controles com accessor evidence

### frmProgramacao — 31 callsites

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

### frmSorteioRandomico — 48 callsites

| Controle | Callsite count |
|---|---:|
| `Painel` | 2 |
| `cboProgramacao` | 17 |
| `chkEnviarEmail` | 1 |
| `cmdCancelar` | 5 |
| `cmdDt` | 6 |
| `cmdPause` | 5 |
| `cmdPlay` | 5 |
| `cmdProgramacao` | 3 |
| `cmdVerVenda` | 4 |

O controle `Bilhete` permanece no invent?rio dos 62 controles, com classe de designer `Cartela15.ctrlCartela15`, mas **n?o possui callsite de accessor confirmado por esta an?lise**. Os calls `004BDD1D` e `004D3C87` usam como receiver direto o argumento de inst?ncia do procedimento; o objeto retornado pelo slot `+0x39C` ? ent?o usado em late binding e ainda pode ser um controle filho. Os argumentos constantes `0x60030009` e `0x6003000D` coincidem exatamente com os DISPIDs TypeLib `_ctrlCartela15.Inicializa` e `_ctrlCartela15.NumerosCartela`, respectivamente. Isso torna os objetos retornados fortes candidatos a `ctrlCartela15`, possivelmente o controle `Bilhete` do designer, mas n?o prova a identidade do objeto retornado. Os dois calls ficam fora da contagem confirmada at? que essa identidade seja resolvida. Ver AUD-896.

## 3. Limites

O AUD-728 continua sendo o inventário histórico de 306 instruções/callsites. Esta correção não invalida a existência dos dois opcodes nem seus endereços; corrige somente a atribuição do receiver/controle. Os 45 controles sem accessor atribuído podem ser containers, controles sem accessor nos procedimentos cobertos ou lacunas de cobertura. Não assumir qualquer dessas categorias sem evidência.

## 4. Próxima etapa

Priorizar a correlação dos 79 callsites restantes com controles, slots, propriedades e assinaturas usando evidência independente de PE/TypeLib. Manter a distinção entre receiver `Me` (arg_8 de método de instância) e um controle filho.
