# AUD-663 — Resolução dos helpers por VA e correção dos aliases ADO

**Data:** 30/12/2026  
**Fonte primária:** `Sorteio/decompile/Sorteio.bas`  
**Blob:** `633dd994a7db6d281533b3d517be53262a5ba8e3`  
**Branch:** `docs/aud-242-form-descriptor-20261228`

## Motivo

AUD-662 classificou três identificadores de chamada como helpers sem declaração nomeada. A releitura do inventário textual `Sorteio/decompile/Sorteio.txt` mostrou que o nome da chamada usa o endereço VA sem o identificador ordinal do objeto. O mesmo endereço está declarado sob outro nome no BAS. Portanto, a classificação anterior de ausência de definição precisava ser corrigida.

## Resolução por endereço

| Identificador de chamada | Declaração encontrada | Objeto | Evidência |
|---|---|---|---|
| `Proc_00487650` | `Proc_5_3_487650` | `basRotinasBingo` | `Sorteio.txt` lista VA `487650`; BAS declara `Public Sub Proc_5_3_487650`. |
| `Proc_004A1DE0` | `Proc_13_0_4A1DE0` | `basSORTEIO` | `Sorteio.txt` lista VA `4A1DE0`; BAS declara `Public Sub Proc_13_0_4A1DE0`. |
| `Proc_004A3EE0` | `Proc_14_2_4A3EE0` | `Rotinas` | `Sorteio.txt` lista VA `4A3EE0`; BAS declara `Public Sub Proc_14_2_4A3EE0`. |
| `Proc_004AA570` | `Proc_14_9_4AA570` | `Rotinas` | `Sorteio.txt` lista VA `4AA570`; BAS declara `Public Sub Proc_14_9_4AA570`. |

A correspondência é por endereço VA literal, corroborada pelo inventário de objetos/procedimentos. Ela resolve o alias nominal, mas não implica que todos os argumentos recuperados pelo decompilador sejam assinaturas VB6 originais exatas.

## Evidência funcional dos helpers

### VA 00487650 — basRotinasBingo

`Proc_5_3_487650` tem 130 linhas de listagem. O corpo usa operações de caption, Forms, PropBag e propriedades de data; não há string SQL, procedure ADO ou operação de banco explicitamente identificada no corpo inspecionado. A chamada a `Proc_00487650` em AUD-661 não deve ser descrita como executor SQL. Seu papel funcional exato permanece indeterminado.

### VA 004A1DE0 — basSORTEIO

`Proc_13_0_4A1DE0` tem 133 linhas. O corpo usa `__vbaObjIs`, cria objeto via `__vbaNew`, acessa vários slots COM desconhecidos e contém logging de erro. Não foi identificada string SQL nem procedure de banco explícita no corpo. A chamada deve ser referenciada pela declaração encontrada, mas sem atribuir semântica aos slots.

### VA 004A3EE0 — Rotinas

`Proc_14_2_4A3EE0` tem 158 linhas. O corpo:
- identifica lexicalmente `ID_Rodada`;
- acessa objetos por slots COM ainda desconhecidos;
- contém o texto literal `sp_FinalizaRodada`;
- possui caminho de logging de erro.

Isso constitui evidência textual de associação do procedimento à preparação/chamada de `sp_FinalizaRodada`, mas a chamada efetiva e seu contrato dependem dos slots COM e do objeto criado. Não inferir parâmetros, transação ou resultado sem resolver esses contratos.

### VA 004AA570 — Rotinas

`Proc_14_9_4AA570` tem 163 linhas. O corpo:
- identifica lexicalmente `ID_Rodada`;
- acessa objetos por slots COM ainda desconhecidos;
- contém o texto literal `sp_InterrompeRodada`;
- possui caminho de logging de erro.

Esta é a associação por endereço correta para a rotina anteriormente referida informalmente como `Proc_004AA570`. O texto literal não resolve sozinho a assinatura nem o resultado de execução.

## Correções de rastreabilidade

- AUD-662: os três helpers citados não estão ausentes; são aliases por VA de procedimentos declarados com prefixo ordinal/objeto.
- AUD-661: `Proc_00487650` está resolvido nominalmente, mas não como executor SQL. O executor do texto de consulta/UPDATE de prêmios continua desconhecido.
- AUD-646/AUD-652: `Proc_004AA570` deve ser citado como VA `004AA570` / `Proc_14_9_4AA570` em `Rotinas`. A associação com `sp_InterrompeRodada` é reforçada pelo corpo e pelo binder; a semântica completa ainda depende dos slots.
- O inventário `Sorteio.txt` fornece nomes ordinais e endereços, permitindo resolver aliases sem inventar contratos COM.

## Próximos passos

1. Revisar os call sites e substituir os nomes sintéticos pelos nomes ordinais resolvidos, preservando o endereço VA.
2. Correlacionar `sp_FinalizaRodada` e `sp_InterrompeRodada` com o binder ADO, separando texto SQL, parâmetros, execução e copyback.
3. Resolver o objeto COM que executa as strings SQL de `Proc_15_40_4D1D50`; não atribuir essa função a `Proc_00487650`.
4. Manter semântica desconhecida para todos os slots sem IID/typelib ou evidência independente.

## Segurança

Somente leitura estática de BAS e inventário textual versionados. Nenhum executável, DLL, OCX, ActiveX ou Registry foi acessado; nenhuma conexão, consulta SQL ou procedure foi executada. Nenhum build/teste dinâmico alegado.
