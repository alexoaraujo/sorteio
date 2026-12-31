# AUD-748 — Callgraph dos quatro procedimentos frmProgramacao — 2026-12-30

## Escopo

Correlacionar as quatro entradas de procedimento localizadas em AUD-746 com as arestas já registradas em `DE_CALL_GRAPH.csv`, sem ampliar o escopo para execução COM/ADO ou inferência de nomes de evento.

## Fontes

- `frmProgramacao.frm` recuperado: blob `42e535ab11414f132102f91edf6b1a81dade9f61`.
- `PE_MAP_A_3.txt`: blob `9ba3bf684baa6ad6703d36af49556887785a3179`.
- `DE_CALL_GRAPH.csv`: blob `259e40422a3645c7d35663a921bd3f8d8924d9dc`.
- Mapas PE auxiliares para nomes de destinos:
  - `PE_MAP_A_1.txt`: `663f2b98fdd484877a9d7ca879ceb5c57a917616`
  - `PE_MAP_A_4.txt`: `92ff3404ef28e7f55b61e9ac1e370f90ddce33ef`
  - `PE_MAP_B_2.txt`: `9e2c49d69c4e3cfd4d577515b14b56fe16739a29`
  - `PE_MAP_B_5.txt`: `6d7b4564bf2d0ff002317b9df77df5282c92d33d`

## Procedimentos e intervalos

| VA | Assinatura exportada | Linhas FRM | Intervalo PE | Retorno |
|---|---|---:|---|---|
| `00494DD0` | `cmdProcessar_UnknownEvent_9` | 1219–2959 | `00494DD0–00496847` | `retn 0004h` |
| `004975C0` | `Form_Load` | 4216–6490 | `004975C0–00499864` | `retn 0004h` |
| `0049A3F0` | `grd_UnknownEvent_14` | 7528–7840 | `0049A3F0–0049A82D` | `retn 0008h` |
| `004913F0` | `cmdAtualizar_UnknownEvent_9` | 9260–11897 | `004913F0–00493D5D` | `retn 0004h` |

## Arestas registradas

O callgraph contém nove arestas para esses quatro procedimentos. É um inventário de callsites que passaram pelos critérios de extração do grafo, não uma contagem de todas as chamadas presentes no corpo.

| Procedimento origem | Callsite | Destino | Tipo | Evidência do destino |
|---|---|---|---|---|
| `cmdAtualizar_UnknownEvent_9` | `0049162C` | `004833F0` | `rel32` | `RotinasSQL.bas Proc_3_1_4833F0` |
| `cmdAtualizar_UnknownEvent_9` | `004916DB` | `004833F0` | `rel32` | Mesmo destino |
| `cmdAtualizar_UnknownEvent_9` | `00493AAA` | `004D89D0` | `rel32` | `modVBGuard.bas Proc_16_0_4D89D0` |
| `cmdProcessar_UnknownEvent_9` | `004952EC` | `004AE990` | `rel32` | `qryBINGO.bas Proc_11_19_4AE990` |
| `cmdProcessar_UnknownEvent_9` | `004965D5` | `004D89D0` | `rel32` | Helper comum modVBGuard |
| `Form_Load` | `00497650` | `00481A90` | `rel32` | `RotinasSQL.bas Proc_3_0_481A90` |
| `Form_Load` | `00498283` | `0049BB10` | `me_slot` | `frmProgramacao.frm Proc_10_16_49BB10` |
| `Form_Load` | `0049960E` | `004D89D0` | `rel32` | Helper comum modVBGuard |
| `grd_UnknownEvent_14` | `0049A5E8` | `004D89D0` | `rel32` | Helper comum modVBGuard |

A aresta `00498283` tem slot `+738h`, bytes `FF9238070000`, base `callsite_signature_correlated_base` e sequência de receptor `8B4D08 8B11 8B4508 50`. Isso sustenta a correlação do callsite com o slot candidato e o destino VA; não resolve o nome do membro COM nem sua semântica.

## Candidatos de evento

A inspeção lexical de cada bloco encontrou exatamente um literal compatível com o sufixo de evento:
- VA `00494DD0`: `cmdProcessar_Click`.
- VA `004975C0`: `Form_Load`.
- VA `0049A3F0`: `grd_HeadClick`.
- VA `004913F0`: `cmdAtualizar_Click`.

Três assinaturas ainda contêm `UnknownEvent`; os literais corroboram candidatos, não provam dispatch/runtime. O nome original de MethodLinks/manifesto deve permanecer intacto até evidência adicional.

## Leitura limitada por procedimento

### cmdAtualizar (004913F0)

Duas arestas `rel32` apontam ao mesmo destino `RotinasSQL.bas Proc_3_1_4833F0`; outra aponta ao helper de erro VBGuard. A duplicidade de chamadas ao mesmo VA é real no callgraph. Não deduzir que os dois callsites executam a mesma operação SQL sem ler o corpo do destino e os argumentos nos callsites.

### cmdProcessar (00494DD0)

Uma aresta aponta a `qryBINGO.bas Proc_11_19_4AE990`, outra ao helper VBGuard. O nome do módulo sugere contexto de consulta, mas o efeito e os argumentos exigem leitura da rotina de destino. Não executar nem reproduzir consulta em banco.

### Form_Load (004975C0)

Uma aresta aponta a `RotinasSQL.bas Proc_3_0_481A90`, uma chamada indireta correlaciona com `frmProgramacao Proc_10_16_49BB10` no slot +738h, e uma aresta aponta a VBGuard. O slot +738h permanece sem nome/contrato semântico.

### grd_HeadClick candidato (0049A3F0)

O callgraph capturou somente a chamada ao helper VBGuard. Isso não significa que o evento não tenha outros efeitos; significa apenas que outras chamadas não aparecem neste grafo extraído.

## Próximas ações

1. Ler e correlacionar os corpos de `004833F0`, `004AE990`, `00481A90` e `0049BB10`, registrando argumentos, efeitos e limites estáticos.
2. Comparar os callsites com as instruções adjacentes em PE maps e a listagem, sem inferir semântica a partir do nome do módulo.
3. Manter `UnknownEvent` nas assinaturas originais e guardar os quatro nomes acima apenas como candidatos lexicais.
4. Para qualquer caminho SQL, documentar texto/argumentos e caminho de execução potencial; nunca executar.
5. Reconciliar o slot +738h com MethodLinks/ABI antes de nomeá-lo.

## Salvaguardas

Análise estática somente. Nenhum banco/SQL foi executado; nenhum binário, biblioteca, OCX, typelib, COM ou aplicação foi carregado. Callgraph é parcial e não comprova dispatch nem equivalência dinâmica.
