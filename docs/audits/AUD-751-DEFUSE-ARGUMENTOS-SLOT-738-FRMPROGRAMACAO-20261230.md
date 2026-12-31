# AUD-751 — Def-use dos argumentos do slot +738h em frmProgramacao — 2026-12-30

## Objetivo

Comparar os três callsites de `frmProgramacao` que usam o slot +738h e rastrear a preparação imediata dos argumentos. A análise refina AUD-750 sem atribuir nome ao membro COM nem assumir a ordem semântica dos parâmetros.

## Fontes

- `decompiler/02_CODIGO_RECUPERADO/frmProgramacao.frm`, blob `42e535ab11414f132102f91edf6b1a81dade9f61`.
- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/DE_CALL_GRAPH.csv`, blob `259e40422a3645c7d35663a921bd3f8d8924d9dc`.
- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/FORM_METHODLINKS_V4.csv`, blob `2bf9a7b909127c2ccb49187c8d11c6b5c10b9ab4`.

## Callsite comparativo

| Procedimento chamador | Callsite | Preparação dos dois argumentos | Observação |
|---|---|---|---|
| `cmdApagar_UnknownEvent_9` (`00490F00`) | `00491080` | Dois Variants inicializados com zero e convertidos por `__vbaDateVar` para Double Date | Valores de data nulos/serial zero no nível da listagem |
| `cmdVisualizar_UnknownEvent_9` (`00496850`) | `00496B64` | Dois valores Variant concatenados/coagidos para Date e convertidos com `__vbaDateR8` | Origem é montagem textual de datas dentro do evento; o conteúdo exato requer rastrear os Variant de entrada |
| `Form_Load` (`004975C0`) | `00498283` | Dois Variants inicializados com zero e convertidos por `__vbaDateVar` para Double Date | Mesmo padrão de valores de data nulos/serial zero observado em cmdApagar |

Todos os três callsites usam `FF .. 38 07 00 00` com deslocamento +738h e têm destino `0049BB10` no callgraph. MethodLinks V4 associa o destino `0049BB10` ao nome lógico `Abre_rsGrid`.

## Def-use observado

### Form_Load — 00498283

- `00498232`: inicializa `var_98 = 0`.
- `00498243`: chama `__vbaDateVar`; `00498249` grava o resultado em `var_CC`.
- `0049824F`: inicializa `var_88 = 0`.
- `00498260`: chama `__vbaDateVar`; `00498266` grava o resultado em `var_C4`.
- `0049826C–00498283`: empilha endereços de `var_CC` e `var_C4`, depois o receptor `arg_8`, e chama o slot +738h.

Dentro desse bloco, os dois argumentos têm origem explícita em valores Variant zero, convertidos para Date/Double. Não são datas lidas de controle nesse trecho.

### cmdApagar — 00491080

- `00491035`: inicializa `var_90 = 0`; `00491046` converte para Date; `0049104C` grava em `var_C4`.
- `00491052`: inicializa `var_80 = 0`; `0049105D` converte para Date; `00491063` grava em `var_BC`.
- `00491069–00491080`: empilha os dois endereços e chama o mesmo slot +738h.

O ramo está condicionado por teste anterior de estado. A finalidade de passar datas zero não pode ser determinada só por esse bloco.

### cmdVisualizar — 00496B64

- `00496AC2` concatena Variants de data/tempo e `00496ADD` converte o resultado para Date; `00496AF0` armazena Double Date em `var_1B0`.
- `00496B2E` concatena outro par de Variants; `00496B34` converte para Date; `00496B47` armazena Double Date em `var_1A8`.
- `00496B4D–00496B64` empilha os endereços desses dois Double Dates e chama o slot +738h.

O bloco comprova que o evento visualiza e passa dois valores Date derivados de Variants. A identificação precisa de cada controle/origem e a ordem lógica início/fim exigem rastreamento adicional das origens de `var_E8`, `var_F8`, `var_128`, `var_138`, `var_68`, `var_78`, `var_A8` e `var_B8`.

## Interpretação permitida

1. O destino lógico `Abre_rsGrid` é chamado por três caminhos do formulário através do mesmo slot +738h.
2. Os callsites passam dois endereços de valores Double Date.
3. Em `Form_Load` e `cmdApagar`, ambos os valores são derivados de Variant zero.
4. Em `cmdVisualizar`, ambos são derivados de concatenação/coerção de Variants de data/tempo.
5. A hipótese de que os argumentos representam limites de data é consistente com o SELECT montado em `Abre_rsGrid` (`Where Data >=`, `Data <=`), mas o pareamento de cada argumento com início/fim ainda não foi demonstrado.

## Não afirmar

- Que +738h é uma propriedade ou método COM nomeado `Abre_rsGrid`; o nome confirmado é o do destino nativo MethodLinks.
- Que a primeira data empilhada é início ou fim sem confirmar a convenção de chamada e a assinatura.
- Que datas zero significam “sem filtro” no código de negócio sem seguir os ramos do destino.
- Que o SELECT é executado ou que os dados são persistidos.
- Que o comportamento equivale ao runtime VB6/ADO.

## Próximas ações

1. Rastrear as origens de Variant no evento `cmdVisualizar` até os campos/controles de data e hora, com os nomes nativos e offsets correspondentes.
2. Inspecionar os ramos iniciais de `Abre_rsGrid` para determinar como os dois argumentos Date são lidos e aplicados a `Data >=` e `Data <=`.
3. Reconciliar a ordem dos parâmetros com o ABI do callsite e o corpo destino.
4. Atualizar a tabela de contratos do slot apenas quando receptor e assinatura tiverem evidência independente.

## Salvaguardas

Análise estática somente. Nenhum binário, COM, typelib, aplicação ou banco foi acessado. Nenhum SQL foi executado e nenhum original foi alterado.
