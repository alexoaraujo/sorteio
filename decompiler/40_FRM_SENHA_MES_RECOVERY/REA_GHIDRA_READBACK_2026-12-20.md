# REA + Ghidra readback — frmSenhaMes cross-audit

Date: 2026-12-20  
Workflow: `REA-Sorteio-SenhaMes-Ghidra.yml`  
Run: [50664494123](https://github.com/alexoaraujo/sorteio/actions/runs/50664494123)  
Artifact: `rea-ghidra-senhames-50664494123`  
Input commit: `008a8d1bcb54b883b34b41954118f1f0d6471521`

## Reproducibility and integrity

- REA CLI: `rea-agents@7.1.0`.
- Ghidra: `12.2_PUBLIC`, downloaded with SHA-256 verification.
- PE: x86, image base `0x400000`, file size 909,312 bytes.
- Source SHA-256 before and after analysis: `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.
- The workflow copied the PE to the runner temporary directory and verified the copy with `cmp`; the source identity hash is unchanged.
- Ghidra auto-analysis, targeted reference script, REA overview, and artifact upload all completed successfully.
- REA overview reports 5 memory segments, 317 defined procedures and 2,443 defined strings. Its own coverage field says discovery coverage is unknown; these are inventory counts, not proof of completeness.

## Function recognition

The targeted Ghidra program database recognized all six requested procedure entries:

| VA | Previous label used for targeting | Ghidra function | Body range |
|---|---|---|---|
| `00489B40` | `basSenhaMes.Proc_8_0` | `FUN_00489b40` | `00489B40–0048D1BF` |
| `0048D730` | `basSenhaMes.Proc_8_2` | `FUN_0048d730` | `0048D730–0048DDCC` |
| `0048DDD0` | `basSenhaMes.Proc_8_3` | `FUN_0048ddd0` | `0048DDD0–0048F4A3` |
| `004902C0` | `frmSenhaMes.cmdOK_Click` | `FUN_004902c0` | `004902C0–004906D3` |
| `00490700` | `frmSenhaMes.Form_Load` | `FUN_00490700` | `00490700–00490A82` |
| `00490AB0` | `frmSenhaMes.Proc_9_2` | `FUN_00490ab0` | `00490AB0–00490B98` |

The two data targets `004DC180` and `004DCB20` are not functions, as expected.

## Cross-reference findings

### Confirmed direct references

- `Proc_8_0` → `Proc_8_2`: call references at `0048A9D9`, `0048B806`, and `0048C437`. This independently corroborates the earlier PE-map/CSV findings.
- `Proc_8_2` → `Proc_8_3`: call reference at `0048D794`.
- Additional incoming call reference to `Proc_8_0`: `004AD7B5`, from Ghidra function `FUN_004acc40`. This caller was not in the previously documented three-procedure local call graph and should be added as an external dependency edge, without assigning business meaning to it.
- The Ghidra incoming reference to `frmSenhaMes.cmdOK_Click` at `0040D88A` is classified by the reference manager as `UNCONDITIONAL_CALL`, while the source instruction mnemonic is `JMP`. Treat it as an anomalous candidate/thunk edge requiring instruction-level review, not as a confirmed ordinary call.

### Global `004DC180`

The three Ghidra references exactly match the earlier static data-flow finding:

| VA | Containing function | Reference |
|---|---|---|
| `004903C2` | `FUN_004902c0` | data reference |
| `0048D7E2` | `FUN_0048d730` | data reference |
| `0048D9B3` | `FUN_0048d730` | read reference |

This corroborates the static edge `frmSenhaMes.cmdOK_Click → 004DC180 → basSenhaMes.Proc_8_2`. No interpretation of the opaque procedure's internal behavior is made.

### Global `004DCB20`

Ghidra identifies references to this global from multiple procedures outside `frmSenhaMes`, including the functions at `0047D3E0`, `00483880`, `00494A40`, `004ACC40`, `004B4F50`, `004B6F90`, `004CD2C0`, `004CDC20`, `004D89D0`, `004D96F0`, `004D9B60`, `004DA2B0`, and `004DA630`. The `frmSenhaMes.cmdOK_Click` function also references it. This establishes a broader shared-global reference cluster. The later readback in section 31 confirms the COMDEF identity directly from the PE, and the IDL/vtable contract confirms `VBGlobal+0x10` as `Unload(IDispatch*)`. The references listed here remain data-reference evidence, not method-call edges.

## Interpretation limits

- This report is a static reference inventory, not a decompilation of credential routines.
- Ghidra function names are auto-generated placeholders; prior VB procedure labels are address annotations supplied to the script.
- Ghidra's reference manager may classify unusual control-flow edges as call references; the `0040D88A` JMP discrepancy is explicitly unresolved.
- The global reference cluster does not establish object ownership, construction order, or method semantics.
- REA inventory coverage is reported as unknown. A missing reference in this output does not prove absence in the PE.
- No runtime execution, authentication attempt, database query, or credential derivation was performed.
- No `_TabCod.ULTIMO` value was read or exported.
- The original executable and database were not modified.

## Artifact contents

- `readback/functions.tsv`: six target function recognition records.
- `readback/references.tsv`: address-only references and call/jump inventory.
- `rea-overview.json`: normalized PE inventory and coverage limitations.
- `ghidra.log`: headless analysis log.
- `source-sha256.txt` / `source-sha256-after.txt`: source integrity evidence.


## Additional readback of the shared-global reference cluster

A row-level recount of the first Ghidra artifact gives **115 incoming references to `004DCB20` across 14 recognized functions**. Distribution:

| Containing function | Incoming references |
|---|---:|
| `FUN_00483880` (known inventory mapping: `RotinasSQL.Proc_3_2`) | 30 |
| `FUN_004B4F50` | 15 |
| `FUN_004B6F90` | 10 |
| `FUN_004CD2C0` | 10 |
| `FUN_004CDC20` | 10 |
| `FUN_004D96F0` | 6 |
| `FUN_0047D3E0` | 5 |
| `FUN_004902C0` (`frmSenhaMes.cmdOK_Click`) | 5 |
| `FUN_00494A40` | 5 |
| `FUN_004ACC40` | 5 |
| `FUN_004D89D0` (known inventory mapping: `modVBGuard.Proc_16_0_4D89D0`) | 5 |
| `FUN_004D9B60` | 3 |
| `FUN_004DA2B0` | 3 |
| `FUN_004DA630` | 3 |

This establishes a concrete cross-module reference from `RotinasSQL.Proc_3_2` to the same global `004DCB20` already observed in the form and VBGuard modules. It is a shared-global data-reference relationship only; it does not establish that `RotinasSQL` calls a `Proc_8_*` routine, nor does it prove a COM method invocation or object semantics.

For `FUN_004ACC40`, the artifact contains one direct `CALL` to `00489B40` at `004AD7B5` and five references to `004DCB20` at `004AD893`, `004AD89C`, `004AD8AC`, `004AD8C8`, and `004AD8B8`. This is a bounded static description of the caller's relation to the procedure and global; the function's business meaning remains unresolved.


### Refinement of the anomalous incoming edge at `0040D88A`

The raw TSV row has an empty `containing_function` field for the source at `0040D88A`, and the decoded instruction mnemonic is `JMP`; its destination is `004902C0`. Therefore the source is not assigned to any function by the current Ghidra analysis, and the edge is not a normal in-function callsite. This strengthens the classification as an unresolved transfer/stub candidate, but does not by itself prove a thunk. The follow-up readback adds instruction bytes, rendered operands, flow type and fall-through context so the transfer can be classified from machine-level evidence.


### Instruction-class distribution for selected `004DCB20` users

The first artifact's address-only rows show consistent instruction/reference categories across four known callers:

| Function | References | `CMP` | `PUSH` | `MOV` | READ | DATA |
|---|---:|---:|---:|---:|---:|---:|
| `RotinasSQL.Proc_3_2` (`00483880`) | 30 | 6 | 6 | 18 | 12 | 18 |
| `frmSenhaMes.cmdOK_Click` (`004902C0`) | 5 | 1 | 1 | 3 | 2 | 3 |
| `modVBGuard.Proc_16_0_4D89D0` (`004D89D0`) | 5 | 1 | 1 | 3 | 2 | 3 |
| `FUN_004ACC40` (`004ACC40`) | 5 | 1 | 1 | 3 | 2 | 3 |

These counts characterize only instruction mnemonics and Ghidra reference categories at the listed addresses. They do not establish the meaning of the global, the object interface, or the purpose of any caller.



## Segunda execução direcionada REA + Ghidra — run 50665467642

- Run: https://github.com/alexoaraujo/sorteio/actions/runs/50665467642
- Head analisado: `d5d43f5fc1500ea6d5f628f0e787abc734ced550`
- Artefato: `rea-ghidra-senhames-50665467642` (ID 17382182168).
- Resultado: job `static-readback` concluído com sucesso; etapa de readback direcionado, verificação de integridade do PE e upload concluídos.
- SHA-256 antes/depois: `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`; ambos idênticos.
- Tamanho: 909.312 bytes. A análise ocorreu sobre cópia temporária; o executável versionado não foi alterado.

### Contexto de instruções — transferência para cmdOK_Click

O novo `instruction-context.tsv` fornece bytes, operandos e tipo de fluxo:

| Origem | Bytes | Instrução | Destino | Flow type | Fall-through |
|---|---|---|---|---|---|
| `0040D88A` | `E9312A0800` | `JMP 0x004902C0` | `004902C0` | `CALL_TERMINATOR` | nenhum |
| `0040D897` | `E9642E0800` | `JMP 0x00490700` | `00490700` | `CALL_TERMINATOR` | nenhum |
| `0040D8A4` | `E907320800` | `JMP 0x00490AB0` | `00490AB0` | `CALL_TERMINATOR` | nenhum |

As três origens não pertencem a função reconhecida pelo Ghidra. Os bytes e destinos confirmam transferências incondicionais de controle, sem fall-through, para três entradas de procedimentos do formulário. A classificação mais precisa é **stub de transferência por JMP / thunk candidato**, não callsite convencional. O reference manager havia rotulado a primeira referência como `UNCONDITIONAL_CALL`, mas o decodificador da instrução e o flow type mostram que a instrução executada é JMP. A designação “thunk” permanece candidata, pois não foi demonstrada a semântica de todos os pontos de entrada nem a estrutura completa da tabela de dispatch.

### Caller de Proc_8_0

A função `FUN_004acc40` foi reconhecida com corpo `004ACC40–004ADCF4`. Em `004AD7B5`, bytes `E886C3FDFF`, há `CALL 0x00489B40`, confirmando a aresta de entrada `FUN_004ACC40 → basSenhaMes.Proc_8_0`. A função também referencia `004DCB20` em cinco instruções no intervalo observado. Nenhum significado funcional é atribuído ao caller.

### Referências e limites

O segundo artefato inclui `instruction-context.tsv`, `references.tsv`, `functions.tsv`, `rea-overview.json`, `ghidra.log` e os hashes de integridade. As referências às globais `004DC180` e `004DCB20` mantêm o mesmo caráter de referências estáticas; não foram feitas inferências de semântica COM ou de credenciais.

A execução anterior `50665378812` falhou na etapa de readback direcionado, mas a verificação final confirmou o hash do PE original inalterado. O run subsequente `50665467642` executou o readback atualizado com sucesso e é a fonte válida para o contexto de instruções descrito acima. A falha anterior não invalida o artefato de sucesso nem altera o resultado de integridade.

O workflow de scaffold do PR #19 também concluiu com sucesso nos runs `50665616827` e `50665611576`. São gates estáticos do scaffold, não build VB6, execução do executável original ou teste de equivalência.


## Terceira leitura: contexto de instrução dos 115 xrefs de 004DCB20

Foi inspecionado o instruction-context.tsv do artefato rea-ghidra-senhames-50665467642 e cruzado com todas as linhas de references.tsv cujo alvo é 004DCB20.

- Total: 115 referências de entrada, em 14 funções.
- Cobertura do contexto: 115/115 endereços de origem têm uma linha em instruction-context.tsv.
- Em dez funções aparece um motivo recorrente de cinco referências: CMP [004DCB20],0; PUSH 004DCB20; duas instruções MOV que copiam o endereço global para armazenamento local; e uma instrução MOV de leitura indireta ([EDX], [ECX] ou [EAX], conforme a função).
- As dez funções com esse grupo são 0047D3E0, 00483880, 004902C0, 00494A40, 004ACC40, 004B4F50, 004B6F90, 004CD2C0, 004CDC20 e 004D89D0.
- 004D96F0 tem seis referências; 004D9B60, 004DA2B0 e 004DA630 têm três cada, com combinações parciais de CMP, PUSH e MOV.

### Leitura técnica limitada

A repetição de teste de nulidade, passagem do endereço global, cópia local e leitura indireta é compatível com um padrão compartilhado de acesso/inicialização/referência a objeto ou estado global. O dado não determina sozinho se todos os pontos executam a mesma rotina auxiliar, qual é a classe concreta, nem o significado de cada consumidor. Não atribuir a 004DCB20 o rótulo de autenticação ou de objeto de senha.

### Contexto confirmado de 004DC180

- 004903C2: MOV ECX,0x4dc180, no handler FUN_004902c0.
- 0048D7E2: MOV ECX,0x4dc180, em FUN_0048d730.
- 0048D9B3: MOV EDX,dword ptr [0x004dc180], em FUN_0048d730.

Isso distingue a passagem do endereço global da leitura de seu conteúdo. Proc_8_2 continua sendo consumidor estático confirmado; a semântica do conteúdo e das chamadas subsequentes permanece fora do escopo.


## Cruzamento de endereços Ghidra com o mapa nominal de procedimentos

Foi cruzada a lista de funções que continham referências a `004DCB20` com o arquivo `decompiler/vb decompiler/MAPA_PROCEDIMENTOS_142.csv`, usando correspondência exata da coluna `va`. O mapa resolve os dez identificadores Ghidra abaixo:

| VA | Identificação no inventário | Estado registrado |
|---|---|---|
| `0047D3E0` | `frmConfigGeralRodada.cmdFechar_UnknownEvent_9` | `contrato_slot` |
| `00494A40` | `frmProgramacao.cmdFechar_Click` | `contrato_slot` |
| `004B4F50` | `frmSorteioRandomico.Form_Load` | `parcial` |
| `004B6F90` | `frmSorteioRandomico.Form_Unload` | `parcial` |
| `004CD2C0` | `frmSorteioRandomico.FinalizarVenda` | `parcial` |
| `004CDC20` | `frmSorteioRandomico.IniciarJogo` | `parcial` |
| `004D96F0` | `modVBGuard.Proc_16_2_4D96F0` | `parcial` |
| `004D9B60` | `frmVBGuard.cmdEmail_Click` | `parcial` |
| `004DA2B0` | `frmVBGuard.Proc_17_6_4DA2B0` | `parcial` |
| `004DA630` | `frmVBGuard.cmdAcao_Click` | `parcial` |

### Efeito sobre a interpretação

O cruzamento resolve o nome lógico/módulo associado a cada VA, mas não muda a interpretação limitada do padrão de acesso a `004DCB20`. Em particular, os nomes `FinalizarVenda`, `IniciarJogo`, `cmdEmail_Click` e `cmdAcao_Click` são rótulos do inventário, não evidência de que a global tenha papel específico nesses fluxos. Os status `parcial` e `contrato_slot` são mantidos sem promoção.

Fonte: `decompiler/vb decompiler/MAPA_PROCEDIMENTOS_142.csv`, branch `decompiler`, busca por VA exata. O mapeamento não depende de busca textual global por endereço, que não retornou resultados; depende da tabela estruturada do inventário.


## Inventário completo das 14 funções com xrefs de entrada para `004DCB20`

O universo das 14 funções Ghidra foi cruzado integralmente por VA com `MAPA_PROCEDIMENTOS_142.csv`. O resultado completo é:

| VA | Módulo/objeto | Nome lógico | Status do mapa | Observação de xref |
|---|---|---|---|---|
| `0047D3E0` | `frmConfigGeralRodada` | `cmdFechar_UnknownEvent_9` | `contrato_slot` | grupo recorrente de cinco refs |
| `00483880` | `RotinasSQL` | `VersaoModulo` (`Proc_3_2_483880`) | `parcial` | 30 refs; maior cluster |
| `004902C0` | `frmSenhaMes` | `cmdOK_Click` | `rastreado_sem_traducao` | grupo recorrente de cinco refs |
| `00494A40` | `frmProgramacao` | `cmdFechar_Click` | `contrato_slot` | grupo recorrente de cinco refs |
| `004ACC40` | `Rotinas` / `INICIALIZACAO` | `Main` (`Proc_14_13_4ACC40`) | `parcial` | caller com CALL para `Proc_8_0` em `004AD7B5` |
| `004B4F50` | `frmSorteioRandomico` | `Form_Load` | `parcial` | grupo recorrente de cinco refs |
| `004B6F90` | `frmSorteioRandomico` | `Form_Unload` | `parcial` | grupo recorrente de cinco refs |
| `004CD2C0` | `frmSorteioRandomico` | `FinalizarVenda` | `parcial` | grupo recorrente de cinco refs |
| `004CDC20` | `frmSorteioRandomico` | `IniciarJogo` | `parcial` | grupo recorrente de cinco refs |
| `004D89D0` | `modVBGuard` | `Proc_16_0_4D89D0` | `parcial` | grupo recorrente de cinco refs |
| `004D96F0` | `modVBGuard` | `Proc_16_2_4D96F0` | `parcial` | seis refs |
| `004D9B60` | `frmVBGuard` | `cmdEmail_Click` | `parcial` | três refs |
| `004DA2B0` | `frmVBGuard` | `Proc_17_6_4DA2B0` | `parcial` | três refs |
| `004DA630` | `frmVBGuard` | `cmdAcao_Click` | `parcial` | três refs |

### Fechamento do cruzamento

- 14/14 VAs do conjunto de funções com referências a `004DCB20` possuem linha correspondente no mapa nominal.
- `00483880` é o maior cluster (30 referências) e está mapeado a `RotinasSQL.Proc_3_2` / `VersaoModulo`.
- `004ACC40` está mapeado a `Rotinas.Proc_14_13_4ACC40` / `Main`; a chamada `CALL` para `basSenhaMes.Proc_8_0` em `004AD7B5` continua sendo evidência independente de callgraph.
- `004902C0` está mapeado a `frmSenhaMes.cmdOK_Click`, mas seu status no inventário permanece `rastreado_sem_traducao`.
- Os nomes e status são metadados do inventário. Não atribuem finalidade específica a `004DCB20`, não provam relação de autenticação e não promovem procedimentos parciais a reconstruídos.



## Etapa seguinte — separar dependências de dados e chamadas (20/12/2026)

A recontagem do artefato Ghidra `50665467642` confirma que o readback anterior foi direcionado a dez alvos, e não a todos os 14 consumidores da global. Para os 14 procedimentos nomeados, esse artefato fornece o inventário de referências a `004DCB20`, mas não uma matriz completa de chamadas de entrada entre os 14: ausência de linha em `references.tsv` para um endereço não pode ser interpretada como ausência de chamada, pois o endereço não integrava `TARGETS`.

O readback anterior ainda comprova separadamente estas chamadas internas/externas:

- `Rotinas.Proc_14_13_4ACC40` → `basSenhaMes.Proc_8_0` em `004AD7B5` (`CALL`).
- `basSenhaMes.Proc_8_0` → `Proc_8_2` em `0048A9D9`, `0048B806` e `0048C437` (`CALL`).
- `basSenhaMes.Proc_8_2` → `Proc_8_3` em `0048D794` (`CALL`).
- `0040D88A`, `0040D897` e `0040D8A4` transferem por `JMP` para entradas do formulário; não são chamadas convencionais de função identificadas.

Foi ampliado `SenhaMesXrefReadback.java` na branch `decompiler`, commit `7b02b4d58719e17df8169797b570a89f20ddfc1f`, para incluir como alvos as 12 VAs restantes do cluster `004DCB20`, além dos alvos originais. O script já exporta, para cada função-alvo, referências IN e chamadas/jumps OUT; a nova execução deverá permitir construir matriz de chamadas observadas entre os 14 endereços e identificar as lacunas reais. Até o momento, não foi localizado run REA/Ghidra concluído para esse commit, portanto nenhum resultado de callgraph ampliado é afirmado neste checkpoint.

Critério de leitura: distinguir `CALL`/`COMPUTED_CALL`, `JMP`, referência de dados e padrão de acesso à global. A presença da global em duas funções é relação de estado compartilhado, não prova de chamada ou dependência funcional direta.

## 24. Readback ampliado das 14 funções e matriz de chamadas — 20/12/2026

### Execução e integridade

- Workflow: REA-Sorteio-SenhaMes-Ghidra.yml.
- Run: https://github.com/alexoaraujo/sorteio/actions/runs/50669245552, conclusão success.
- Input commit da branch decompiler: 7b02b4d58719e17df8169797b570a89f20ddfc1f.
- Artifact: rea-ghidra-senhames-50669245552, ID 17383501835.
- Ghidra 12.2 / REA 7.1.0; readback direcionado a 22 endereços, incluindo as 14 VAs do cluster 004DCB20.
- references.tsv: 2.178 linhas de dados, 257 referências IN e 1.921 OUT.
- functions.tsv: as 14 VAs do cluster foram reconhecidas como entradas de função; as duas globais e a origem 0040D88A não são funções.
- PE: 909.312 bytes; SHA-256 antes/depois idêntico: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3.

### Chamadas diretas resolvidas entre funções-alvo

| Origem | Callsite | Destino |
|---|---:|---|
| basSenhaMes.Proc_8_0 | 0048A9D9 | basSenhaMes.Proc_8_2 |
| basSenhaMes.Proc_8_0 | 0048B806 | basSenhaMes.Proc_8_2 |
| basSenhaMes.Proc_8_0 | 0048C437 | basSenhaMes.Proc_8_2 |
| basSenhaMes.Proc_8_2 | 0048D794 | basSenhaMes.Proc_8_3 |
| Rotinas.Proc_14_13_4ACC40 / Main | 004AD7B5 | basSenhaMes.Proc_8_0 |
| Rotinas.Proc_14_13_4ACC40 / Main | 004AD874 | RotinasSQL.Proc_3_2 / VersaoModulo |
| modVBGuard.Proc_16_0_4D89D0 | 004D9018 | modVBGuard.Proc_16_2_4D96F0 |

O achado novo é a chamada direta Main → RotinasSQL.Proc_3_2 em 004AD874. A mesma função Main também chama basSenhaMes.Proc_8_0 em 004AD7B5. Isso estabelece duas arestas de saída independentes de Main; não estabelece uma chamada de RotinasSQL para basSenhaMes.

### Limites de interpretação

As 1.133 referências COMPUTED_CALL nas saídas indicam chamadas indiretas que não foram resolvidas em nomes de destino pelo recorte. As sete arestas listadas são somente as chamadas/jumps cujo destino coincide com as funções-alvo selecionadas. A cobertura global de descoberta do REA continua desconhecida; portanto, não declarar o grafo completo nem interpretar a ausência de outras arestas como prova de inexistência.

O readback não exporta pseudocódigo, não interpreta rotinas de credenciais e não consulta dados do banco. A integridade do PE foi verificada por hash antes/depois.

## 25. Auditoria de referências COMPUTED_CALL e ampliação do readback — 20/12/2026

A inspeção local do artefato `rea-ghidra-senhames-50669245552` identificou 1.133 referências `COMPUTED_CALL`. No TSV, os destinos aparecem como endereços da região externa do Ghidra, por exemplo `EXTERNAL:0000002b`, `EXTERNAL:000000d7` e `EXTERNAL:00000022`. Esses identificadores não são, por si só, nomes de funções, métodos COM ou interfaces; não permitem classificar chamadas como IDispatch/COM sem metadados adicionais.

Distribuição observada por função (quantidade de referências COMPUTED_CALL):
- `basSenhaMes.Proc_8_0`: 201
- `basSenhaMes.Proc_8_2`: 21
- `basSenhaMes.Proc_8_3`: 127
- `frmSenhaMes.cmdOK_Click`: 10
- `frmSenhaMes.Form_Load`: 10
- `frmSenhaMes.Proc_9_2`: 6
- `RotinasSQL.Proc_3_2`: 188
- `Rotinas.Proc_14_13_4ACC40` / `Main`: 66
- Demais consumidores do cluster `004DCB20`: 504 no total.

Limitação adicional identificada: a versão anterior de `instruction-context.tsv` exportava contexto das entradas-alvo e das origens de referências IN, mas não de todos os callsites OUT. Portanto, não era possível relacionar cada referência COMPUTED_CALL ao conjunto completo de operandos da instrução.

### Correção da instrumentação

O script `SenhaMesXrefReadback.java` foi ampliado na branch `decompiler`, commit `bc8bba69724a04759a06e98c1f62c2b9daaf5c50`, para:
- exportar contexto da instrução de cada CALL/JMP de saída;
- criar `computed-call-targets.tsv` com callsite, endereço de destino e, quando a API do Ghidra resolver, biblioteca, label e nome importado original do `ExternalLocation`.

A próxima execução deverá validar a compilação do script e revelar se os destinos EXTERNAL têm símbolos associados. Se a localização externa retornar nula ou sem nome, manter os IDs como opacos e investigar a tabela de imports/relocations do PE separadamente. Não inferir interface COM ou método a partir do número EXTERNAL.

Nenhum algoritmo de credenciais foi interpretado. A extração continua restrita a metadados de símbolos, endereços e contexto de instrução.


## 26. Resolução ExternalLocation das chamadas indiretas — execução 50672360388

A correção de API foi aplicada em `SenhaMesXrefReadback.java` no commit `405033cd08c2da5ef63b00c2b23e900d2997e21a` da branch `decompiler`. O script agora resolve o símbolo primário no endereço de destino e passa o objeto `Symbol` a `ExternalManager.getExternalLocation()`, conforme a assinatura exigida pelo Ghidra 12.2.

A execução [REA/Ghidra 50672360388](https://github.com/alexoaraujo/sorteio/actions/runs/50672360388) concluiu com sucesso em todas as etapas. Artefato `rea-ghidra-senhames-50672360388` (ID `17384681986`). O arquivo `computed-call-targets.tsv` contém 1.133/1.133 referências COMPUTED_CALL e resolve todas para a biblioteca externa `MSVBVM60.DLL`.

Resultados medidos no artefato:
- 1.133 chamadas indiretas; 1.133/1.133 contextos correspondentes no `instruction-context.tsv` (100% de cobertura do conjunto COMPUTED_CALL), todos com mnemônico `CALL`.
- 91 rótulos externos distintos.
- 1.028 referências com rótulo simbólico nomeado e 105 referências rotuladas `Ordinal_N` (22 ordinais distintos); o campo `original_import_name` ficou vazio nas 1.133 linhas.
- Biblioteca externa: `MSVBVM60.DLL` em todas as 1.133 linhas.
- Rótulos mais frequentes: `__vbaHresultCheckObj` (218), `__vbaStrMove` (128), `__vbaStrCat` (81), `__vbaVarCat` (49), `__vbaFreeVarList` (47), `__vbaNew2` (44), `__vbaFreeObj` (43) e `__vbaObjSet` (36).
- Distribuição por caller preserva os números da auditoria anterior: Proc_8_0 201; Proc_8_2 21; Proc_8_3 127; cmdOK_Click 10; Form_Load 10; Proc_9_2 6; Main candidato 66; RotinasSQL.Proc_3_2 188; frmSorteioRandomico.Form_Load 133; Form_Unload 29; FinalizarVenda 57; IniciarJogo 21; modVBGuard.Proc_16_0 105; Proc_16_2 42; frmVBGuard.cmdEmail_Click 52; Proc_17_6 47; cmdAcao_Click 6; frmConfigGeralRodada 6; frmProgramacao 6.

### Interpretação e limites

A identificação `MSVBVM60.DLL` e os rótulos `__vba*` apontam para auxiliares/imports do runtime Visual Basic 6.0. Isto resolve a biblioteca/destino externo no nível de símbolo exportado, mas não transforma essas referências em chamadas entre procedimentos do projeto, nem em métodos COM de negócio. Os 105 ordinais não foram resolvidos a nomes; não atribuir semântica a eles. Como `original_import_name` está vazio, os labels são os nomes apresentados pelo ExternalManager, não uma recuperação independente do nome original da import table.

As sete arestas diretas entre funções-alvo registradas na seção 24 permanecem separadas. As 1.133 chamadas indiretas são dependências externas do runtime no readback; não somá-las como arestas entre módulos do Sorteio. A cobertura global de descoberta REA permanece desconhecida. Não houve pseudocódigo, interpretação de rotinas de credenciais ou consulta ao banco.

Integridade do PE: 909.312 bytes; SHA-256 antes e depois idêntico `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`. Artefato de metadados apenas.


## 27. Resolução dos 22 ordinais pela tabela PE de exportações do runtime — 20/12/2026

A revisão foi feita contra o próprio arquivo versionado `decompiler/utilitários/MSVBVM60.DLL`, sem carregar/executar a DLL. O SHA-256 do arquivo foi conferido pelo script antes da leitura: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`. O parser PE32 leu o diretório de exportações, incluindo ordinal base, EAT, tabela de nomes e tabela de índices ordinais. A imagem informa ImageBase `0x66000000` e 635 entradas exportadas.

**Resultado:** os 22/22 ordinais anteriormente rotulados `Ordinal_N` existem na tabela de exportações e têm nomes públicos associados. O mapeamento é direto por ordinal da DLL, não por heurística de nome, endereço ou semelhança de código.

| Ordinal | Exportação da DLL | Referências COMPUTED_CALL | Callers observados no artefato |
|---:|---|---:|---|
| 519 | `rtcTrimBstr` | 1 | frmVBGuard.Proc_17_6_4DA2B0 |
| 527 | `rtcUpperCaseBstr` | 1 | frmVBGuard.cmdEmail_Click |
| 528 | `rtcUpperCaseVar` | 2 | modVBGuard.Proc_16_2_4D96F0 |
| 534 | `rtcBeep` | 7 | basSenhaMes.Proc_8_2; Main; RotinasSQL.Proc_3_2; frmSorteioRandomico.Form_Unload |
| 545 | `rtcGetMonthOfYear` | 6 | basSenhaMes.Proc_8_0 |
| 546 | `rtcGetPresentDate` | 1 | modVBGuard.Proc_16_0_4D89D0 |
| 553 | `rtcGetYear` | 5 | basSenhaMes.Proc_8_0 |
| 560 | `rtcIsNull` | 2 | basSenhaMes.Proc_8_0 |
| 581 | `rtcR8ValFromBstr` | 9 | basSenhaMes.Proc_8_3 |
| 595 | `rtcMsgBox` | 9 | basSenhaMes.Proc_8_2; Main; RotinasSQL.Proc_3_2; frmSorteioRandomico.Form_Unload; frmVBGuard.cmdEmail_Click |
| 601 | `rtcArray` | 2 | frmSenhaMes.Proc_9_2; modVBGuard.Proc_16_0_4D89D0 |
| 605 | `rtcGetErl` | 1 | modVBGuard.Proc_16_0_4D89D0 |
| 607 | `rtcStringVar` | 1 | frmVBGuard.Proc_17_6_4DA2B0 |
| 608 | `rtcVarBstrFromAnsi` | 8 | basSenhaMes.Proc_8_2; RotinasSQL.Proc_3_2; frmSorteioRandomico.Form_Unload |
| 617 | `rtcLeftCharVar` | 4 | basSenhaMes.Proc_8_0; basSenhaMes.Proc_8_3; RotinasSQL.Proc_3_2 |
| 619 | `rtcRightCharVar` | 12 | basSenhaMes.Proc_8_0; basSenhaMes.Proc_8_3; RotinasSQL.Proc_3_2 |
| 632 | `rtcMidCharVar` | 22 | basSenhaMes.Proc_8_0; basSenhaMes.Proc_8_3; RotinasSQL.Proc_3_2 |
| 648 | `rtcFreeFile` | 1 | frmVBGuard.Proc_17_6_4DA2B0 |
| 681 | `rtcImmediateIf` | 6 | basSenhaMes.Proc_8_3 |
| 685 | `rtcErrObj` | 2 | modVBGuard.Proc_16_0_4D89D0 |
| 689 | `rtcGetSetting` | 1 | RotinasSQL.Proc_3_2_VersaoModulo |
| 711 | `rtcSplit` | 2 | modVBGuard.Proc_16_2_4D96F0 |

As contagens totalizam 105 referências, exatamente o conjunto anteriormente não nomeado. Os callers foram agregados a partir de `computed-call-targets.tsv`; os nomes de módulo/procedimento permanecem os rótulos do readback Ghidra. A associação ordinal → exportação foi confirmada independentemente no PE da DLL com hash acima.

### Execução reproduzível

- Workflow: [50674509164](https://github.com/alexoaraujo/sorteio/actions/runs/50674509164), concluído com sucesso.
- Artefato: `msvbvm60-pinned-exports-50674509164`, ID `17385671919`.
- Script versionado: `decompiler/40_FRM_SENHA_MES_RECOVERY/extract_msvbvm60_exports.py`.
- Workflow: `.github/workflows/REA-Sorteio-MSVBVM60-Exports.yml`.
- O script rejeita qualquer DLL cujo SHA-256 não corresponda ao hash fixado e falha se algum dos 22 ordinais não estiver presente.

### Interpretação e limites

A resolução fecha a identidade nominal das 105 referências, mas não amplia a cobertura do Ghidra nem prova o efeito funcional de cada chamada em runtime. Os rótulos `rtc*` identificam exports do runtime VB6; a tabela não autoriza inferir a lógica interna dos procedimentos do Sorteio, nem reconstruir fluxos de credenciais. As chamadas continuam classificadas como dependências externas do runtime, não como arestas CALL internas entre módulos do aplicativo. A cobertura global REA permanece `unknown`.


## 28. Reconciliação integral dos labels externos com a tabela PE

Foi realizado um segundo cruzamento local entre `computed-call-targets.tsv` do artefato Ghidra `50672360388` e `exports.tsv` do artefato PE `50674509164`:

- 1.133/1.133 referências `COMPUTED_CALL` continuam apontando exclusivamente para `MSVBVM60.DLL`.
- 91/91 labels distintos foram reconciliados com a tabela de exports da DLL.
- 69 labels já nomeados pelo ExternalManager: 69/69 existem literalmente como nomes de exportação no PE.
- 22 labels `Ordinal_N`: 22/22 resolvidos pelo ordinal da tabela PE, totalizando 105 referências.
- Não restou label externo sem correspondência na tabela de exportações.

Essa reconciliação combina duas evidências independentes: os labels textuais retornados pelo ExternalManager e a tabela PE extraída do arquivo cujo SHA-256 está fixado na seção 27. O campo `original_import_name` continua vazio no readback; portanto, a prova é a correspondência com o export do runtime versionado, não uma recuperação retroativa do nome original da import table do executável.

**Classificação atualizada:** neste recorte, os 1.133 destinos externos estão identificados nominalmente como exports da DLL VB6. Isso fecha a resolução nominal do conjunto observado, mas não prova a semântica de cada chamada no aplicativo, não aumenta a cobertura global REA (ainda `unknown`) e não cria novas arestas internas entre módulos. As sete arestas CALL internas confirmadas permanecem separadas.


## 29. Inventário de chamadas RTC por procedimento do cluster — 20/12/2026

Com os ordinais já resolvidos, foi possível separar as chamadas a exports `rtc*` do conjunto maior de auxiliares `__vba*`. A tabela abaixo é uma contagem de referências CALL no artefato, não uma descrição do algoritmo do caller.

| Procedimento | CALLs externos totais | Labels externos distintos | Chamadas RTC* | Distribuição RTC* |
|---|---:|---:|---:|---|
| `basSenhaMes.Proc_8_0` | 201 | 32 | 21 | `rtcGetMonthOfYear` 6; `rtcGetYear` 5; `rtcRightCharVar` 4; `rtcMidCharVar` 3; `rtcIsNull` 2; `rtcLeftCharVar` 1 |
| `basSenhaMes.Proc_8_2` | 21 | 18 | 3 | `rtcBeep` 1; `rtcVarBstrFromAnsi` 1; `rtcMsgBox` 1 |
| `basSenhaMes.Proc_8_3` | 127 | 29 | 35 | `rtcMidCharVar` 13; `rtcR8ValFromBstr` 9; `rtcImmediateIf` 6; `rtcRightCharVar` 6; `rtcLeftCharVar` 1 |
| `frmSenhaMes.cmdOK_Click` | 10 | 8 | 0 | — |
| `frmSenhaMes.Form_Load` | 10 | 7 | 0 | — |
| `frmSenhaMes.Proc_9_2` | 6 | 6 | 1 | `rtcArray` 1 |
| `RotinasSQL.Proc_3_2` / `VersaoModulo` | 188 | 29 | 22 | `rtcVarBstrFromAnsi` 6; `rtcMidCharVar` 6; `rtcMsgBox` 3; `rtcLeftCharVar` 2; `rtcRightCharVar` 2; `rtcBeep` 2; `rtcGetSetting` 1 |

Os três procedimentos `Proc_8_*` somam 59 referências RTC* no recorte; `frmSenhaMes.Proc_9_2` acrescenta uma referência a `rtcArray`. Os eventos `cmdOK_Click` e `Form_Load` não têm chamadas aos 22 ordinais RTC resolvidos neste artefato; suas chamadas externas observadas neste recorte são labels `__vba*`.

O inventário não interpreta parâmetros, retornos ou efeito dessas rotinas sobre valores de credenciais. Ele serve somente para catalogar dependências externas e priorizar a futura tradução estrutural segura. A cobertura global REA permanece desconhecida.


## 30. Confirmação formal do membro VB6.VBGlobal no callsite cmdOK_Click

A hipótese anterior sobre `vtable+0x10` foi resolvida por evidência externa convergente. A IDL publicada para VB6.OLB define `VBGlobal : IUnknown` com IID `FCFB3D22-A0FA-1068-A738-08002B3371B5` e métodos em ordem `Load(IDispatch*)`, `Unload(IDispatch*)`, `App(App**)`; isso produz offsets `+0x0C`, `+0x10`, `+0x14` após os três slots IUnknown. A vtable publicada de `CVBApplication` confirma os mesmos nomes/offsets e identifica CLSID da coclasse Global como `FCFB3D23-A0FA-1068-A738-08002B3371B5` e IID VBGlobal como `FCFB3D22-A0FA-1068-A738-08002B3371B5`. Fontes: https://gist.github.com/wqweto/2ed92644768663e3e218333747d4ae1a e https://sandsprite.com/blogs/index.php?pid=498&uid=7&year=all.

No Sorteio, `frmSenhaMes.cmdOK_Click` chama `vtable+0x10` passando o Form e verifica o HRESULT contra o IID VBGlobal. A assinatura formal corresponde a `VB6.VBGlobal::Unload([in] IDispatch* object)`; portanto, a identificação de `Unload(Me)` passa de hipótese de alta confiança a **confirmada pelo contrato IDL e pelo layout da vtable**. O slot separado `+0x14` em VBGuard é `App()` / `get_App`.

Nota histórica: esta ressalva foi superada pelo readback direto documentado na seção 31. O descritor `00419C8C` aponta para o CLSID `FCFB3D23-A0FA-1068-A738-08002B3371B5` e IID `FCFB3D22-A0FA-1068-A738-08002B3371B5`, confirmando a coclasse VB6 Global e a interface `VB6.VBGlobal`. A chamada Unload não demonstra validação de credenciais.


## 31. Readback dos dados COMDEF: CLSID concreto confirmado — 20/12/2026

O workflow REA/Ghidra [run 50675145364](https://github.com/alexoaraujo/sorteio/actions/runs/50675145364) concluiu com sucesso no commit de análise `c2ab6215e2de3d367916200b224f7a846ebb09fb`. O artefato `rea-ghidra-senhames-50675145364` (ID `17385154878`) inclui `readback/data-windows.tsv`, uma janela estática de 80 bytes iniciada em VA `00419C60`; nenhum código foi executado.

### Bytes e DWORDs relevantes (little-endian)

| VA | DWORD | Interpretação validada |
|---|---:|---|
| `00419C6C` | `0xFCFB3D23` | início do CLSID `FCFB3D23-A0FA-1068-A738-08002B3371B5` |
| `00419C7C` | `0xFCFB3D22` | início do IID `FCFB3D22-A0FA-1068-A738-08002B3371B5` |
| `00419C8C` | `0x00000002` | descritor COMDEF: dois elementos referenciados |
| `00419C90` | `0x00419C6C` | ponteiro para o CLSID acima |
| `00419C94` | `0x00419C7C` | ponteiro para o IID acima |

Os GUIDs completos foram reconstruídos dos 16 bytes de cada estrutura, respeitando a representação little-endian dos primeiros campos. A sequência de ponteiros no descritor confirma que `00419C8C` associa a coclasse Global (CLSID `FCFB3D23-A0FA-1068-A738-08002B3371B5`) à interface `VB6.VBGlobal` (IID `FCFB3D22-A0FA-1068-A738-08002B3371B5`). Assim, a associação que antes estava pendente deixa de ser inferência baseada apenas em fontes externas: está confirmada diretamente pelos dados estáticos do próprio PE.

### Consequência para o callsite

Combinando o descritor local com a IDL/vtable já documentada, a instância COM global em `004DCB20` é identificada como VB6 Global / `VB6.VBGlobal`; o slot `+0x10` em `frmSenhaMes.cmdOK_Click` corresponde a `Unload([in] IDispatch* object)`, recebendo `Me`. O slot `+0x14` observado separadamente em VBGuard corresponde a `App()` / `get_App`. A chamada `Unload(Me)` é operação de ciclo de vida do formulário, não validação de senha.

### Integridade e limites

- PE: 909.312 bytes.
- SHA-256 antes: `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`.
- SHA-256 depois: o mesmo valor, byte a byte.
- A análise foi feita sobre cópia temporária e somente leu metadados/bytes do executável; nenhum binário ou banco foi alterado.
- O resultado confirma identidade COM e contrato do membro chamado, mas não traduz as rotinas de credenciais nem altera a cobertura de tradução (continua 0% para os sete procedimentos `Proc_8_*` e os três procedimentos do formulário).
- Nenhum valor de `_TabCod.ULTIMO` foi consultado, exportado ou utilizado.


## 32. IID de _Screen e identificação nominal de put_MousePointer — 21/12/2026

O workflow REA/Ghidra [50710451078](https://github.com/alexoaraujo/sorteio/actions/runs/50710451078) concluiu com sucesso no commit `3524627065c4c8e1a80131d49efd8a78bbd9b2f9`. Artefato `rea-ghidra-senhames-50710451078`, ID `17399987314`, contém `readback/data-windows.tsv` com uma janela de 32 bytes em VA `0041E08C`.

Bytes iniciais: `414FAD339966CF11B70C00AA0060D393`. GUID COM resultante: `33AD4F41-6699-11CF-B70C-00AA0060D393`. A IDL pública da TypeLib VB6 identifica esse IID como interface `_Screen : IDispatch` e declara `MousePointer` propget no slot 30 e propput no slot 31, com argumento `short`. O slot 31 corresponde ao offset `0x7C` em vtable x86.

Assim, os callsites já registrados no Sorteio que invocam `[vtable+0x7C]` no objeto retornado por `VBGlobal.get_Screen()` estão nominalmente identificados como `_Screen::put_MousePointer(short)`. Os argumentos locais `0x0B` e `0x00` correspondem aos valores VB6 `vbHourglass` e `vbDefault`; a sequência representa ativação e restauração do cursor de espera.

Fonte IDL: https://gist.github.com/wqweto/2ed92644768663e3e218333747d4ae1a (interface `_Screen`). O GUID/IID foi lido diretamente do PE; a fonte pública fornece a associação nominal e o layout da interface. O PE manteve SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3` antes e depois. Nenhum código foi executado; nenhum valor de `_TabCod.ULTIMO` foi acessado.
