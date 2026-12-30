# AUD-483 — CORRELACAO NOMINAL DOS EVENTOS DOS COMBOS ENTRE FORMULARIOS

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: cc99967cb3f4c730204d7f05542b8a5dc30094d3

## 1. Objetivo

Verificar no inventario de objetos/procedimentos decompilados se os eventos dos combos identificados no catalogo de controles podem ser associados nominalmente ao handler `cmdAtualizar` de `frmConfigGeralRodada`, sem inferir a identidade do receiver COM a partir de nomes reutilizados em outros formularios.

## 2. Fonte e identificacao

Arquivo: `Sorteio/decompile/Sorteio.txt`  
Git blob SHA: `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c`

O bloco `Object: frmConfigGeralRodada` lista:

| Procedimento | Endereco |
|---|---:|
| `Form_Activate` | `0047D770` |
| `cboTipoRodada_UnknownEvent_10` | `0047B960` |
| `cmdAtualizar_UnknownEvent_9` | `0047BCB0` |
| `cmdFechar_UnknownEvent_9` | `0047D3E0` |
| `Proc_2_10_47FC00` | `0047FC00` |
| `Proc_2_11_4819C0` | `004819C0` |

O mesmo bloco lista handlers de campos de valor, como `txtVl_Cartela`, `txtVl_Serie`, `txtVl_Linha`, `txtVl_Bingo`, `txtVl_Acumulado` e `txtVl_SuperBingo`.

Nao ha procedimento nominal `cboTipoSerie` no bloco de `frmConfigGeralRodada`. Isso e uma ausencia no inventario de procedimentos, nao prova de inexistencia do controle: o catalogo de controles AUD-474 identifica `cboTipoSerie` no formulario.

## 3. Mesmo nome em outro formulario

O arquivo tambem lista `cboTipoRodada_UnknownEvent_10` em `frmProgramacao`, mas no endereco `00490BB0`. O procedimento de `frmConfigGeralRodada` e `0047B960`.

A reutilizacao do nome em formularios distintos confirma que o nome do handler precisa ser interpretado dentro do bloco `Object` correspondente. O handler `00490BB0` nao e evidencia para identificar o receiver usado em `cmdAtualizar` de `frmConfigGeralRodada`.

## 4. Correlacao com a chamada nativa

O handler `cmdAtualizar` em `0047BCB0` contem a sequencia previamente analisada em AUD-468 a AUD-482. A chamada indireta pelo deslocamento `+0x37C` continua sem contrato identificado. O inventario nominal de procedimentos nao descreve o objeto apontado por essa chamada, nem associa o receiver ao controle `cboTipoRodada` ou `cboTipoSerie`.

A existencia do evento `cboTipoRodada` no formulario torna esse procedimento um candidato para investigacao estrutural, mas nao estabelece que o objeto retornado pelo accessor de `cmdAtualizar` seja o combo nem que o evento determine `Fl_ValorPremioFixo`.

## 5. Conclusoes

1. `frmConfigGeralRodada` tem handler nominal `cboTipoRodada` em `0047B960`.
2. O bloco do formulario nao lista handler nominal `cboTipoSerie`, embora o inventario de controles registre esse controle.
3. O nome `cboTipoRodada` tambem existe em `frmProgramacao`, em endereco diferente `00490BB0`.
4. A separacao por objeto/formulario evita misturar handlers de formularios diferentes.
5. Nao ha evidencias suficientes para mapear o receiver da chamada `+0x37C` a qualquer dos combos.
6. Nao se atribui o valor de `Fl_ValorPremioFixo` a evento, controle ou propriedade especifica.

## 6. Proxima etapa

Investigar os descritores binarios do formulario e os blocos de codigo `0047B960`, `0047BCB0` e `0047D770` em paralelo, comparando a preparacao do receiver e os acessos aos objetos. Priorizar referencias cruzadas estaticas e metadados de classe; nao executar o EXE nem carregar OCX.

## 7. Decisao de engenharia e limites

Nenhuma alteracao funcional nos projetos VB6, C# ou Python. O inventario nominal nao resolve o contrato COM nem a regra de negocio.

- Analise somente estatica de arquivo de decompilacao e relatorios anteriores.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso a banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- `main` intocada; sem merge, promocao, reset ou force-push.
