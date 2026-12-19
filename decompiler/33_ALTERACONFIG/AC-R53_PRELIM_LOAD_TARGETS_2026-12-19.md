# AC-R53-PRELIM — Inspeção dos corpos nativos dos dois destinos Load candidatos

Data: 2026-12-19  
Fonte: artefato Ghidra 12.2 / REA do run 50463775450, etapa decompile-all concluída; AC-R53 script falhou na compilação e foi corrigido em commit posterior.  
Alvo SHA-256: 1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1.

## 1. Escopo

O parser visualbasic-rs associou:
- frmConfigura.Form / célula 00403C45 / destino 00408430.
- frmVBGuard.Form / célula 00402D72 / destino 0040D5C0.

O artefato Ghidra anterior contém pseudocódigo para os dois endereços, mas ainda não contém o readback R53 das referências das células. Portanto, os corpos abaixo são evidência de que os destinos são funções nativas reais e oferecem pistas de comportamento; não provam, isoladamente, que as células de evento apontam para eles.

## 2. FUN_00408430

- Ghidra reporta corpo disponível, com blocos não contíguos em 00408430–004088FC, 00408B06–00408B12 e 00408B78.
- Inicializa/usa o global de objeto DAT_0040E3CC, criando-o por __vbaNew2 quando nulo.
- Executa várias chamadas indiretas por vtable, incluindo slots 5, 0x2E, 0x30, 0x32 e 0x54.
- Constrói strings por __vbaStrI2, __vbaStrCat e __vbaStrMove.
- Faz limpeza de strings/objetos e chama o slot 0x704 antes de __vbaExitProc.
- Usa __vbaOnError e caminhos de HRESULT.

Interpretação: rotina nativa VB6 com forte interação COM/Automation e composição de strings. Sem recuperar os metadados de interface, os nomes dos métodos de vtable e os dados de DAT_00404534/4524/4544/4558/4560, não atribuir finalidade de negócio ou nome de evento.

## 3. FUN_0040D5C0

- Ghidra reporta corpo disponível em 0040D5C0–0040D75A, mais bloco em 0040D77C.
- Converte as strings Unicode WIN.INI, MAPI e MAIL para ANSI.
- Chama FUN_00404E38, wrapper que usa DllFunctionCall e uma referência a kernel32.
- Usa um objeto obtido do primeiro argumento e chama métodos por vtable nos slots 0x304, 0x8C e 0x174.
- Compara DAT_004046B8 com o campo em piVar4[0x0E] antes de um segundo conjunto de chamadas.
- Libera objetos/strings e retorna.

Interpretação: a rotina consulta/configura estado relacionado à seção MAPI/MAIL do WIN.INI e interage com objeto Automation. Isso é coerente com inicialização/configuração de um diálogo, mas não prova por si só que seja o handler Form_Load de frmVBGuard.

## 4. Estado probatório

| Questão | Estado |
|---|---|
| O destino 00408430 tem corpo nativo decompilado | Confirmado |
| O destino 0040D5C0 tem corpo nativo decompilado | Confirmado |
| 0040D5C0 contém referências textuais WIN.INI / MAPI / MAIL | Confirmado |
| A célula 00403C45 referencia o destino 00408430 | Pendente de AC-R53 xrefs |
| A célula 00402D72 referencia o destino 0040D5C0 | Pendente de AC-R53 xrefs |
| O par célula → destino representa efetivamente Form.Load | Pendente de confirmação do descritor e thunk |
| Nomes de métodos COM invocados por vtable | Pendente |

## 5. Próxima execução

ACReadback53.java foi corrigido para usar Listing.getInstructionAfter(ins.getAddress()). Os runs 50463998447 e 50464019549 foram disparados para repetir a pipeline com o readback R53. A decisão final depende de load-candidates.tsv, load-xrefs.tsv e load-disassembly.tsv de um run bem-sucedido.

Nenhuma execução dinâmica foi realizada. O EXE original permaneceu inalterado.


## 6. AC-R53 corrigido — associação Form.Load confirmada

Fonte: artefato Ghidra 12.2 do run [50463998447](https://github.com/alexoaraujo/sorteio/actions/runs/50463998447), artefato ID 17300326461, SHA-256 do ZIP `58fe30dfdea4c5ae754a81ec4925b3c5292f15e7b03c96cd46b518c514e8d952`.

O readback corrigido contém:

| Célula | Valor bruto | Referência Ghidra | Destino | Estado |
|---|---:|---|---:|---|
| `00403C45` | `0x04246C81` | `00403C4D: JMP 00408430` | `FUN_00408430` | **Confirmado** |
| `00402D72` | `0x04246C81` | `00402D7A: JMP 0040D5C0` | `FUN_0040D5C0` | **Confirmado** |

`load-candidates.tsv` registra ambos destinos como executáveis e pertencentes a funções Ghidra. `load-xrefs.tsv` registra os dois saltos incondicionais; `load-disassembly.tsv` contém instruções dos corpos nativos. A sequência célula → thunk → destino está confirmada para os dois handlers Form.Load. O valor bruto da célula é metadado, não deve ser interpretado isoladamente como ponteiro VA.

O run 50463998447 terminou `success`; o run duplicado [50464019549](https://github.com/alexoaraujo/sorteio/actions/runs/50464019549) também terminou `success`. Hash do PE no artefato: `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`, idêntico ao baseline.

### Estado final

| Questão | Estado |
|---|---|
| Célula Form.Load de frmConfigura → thunk → 00408430 | **Confirmado por AC-R53** |
| Célula Form.Load de frmVBGuard → thunk → 0040D5C0 | **Confirmado por AC-R53** |
| Corpo nativo de 00408430 | **Decompilado; sem nomes COM presumidos** |
| Corpo nativo de 0040D5C0 | **Decompilado; referências WIN.INI/MAPI/MAIL observadas** |
| Semântica exata dos métodos de vtable | **Pendente** |
| Binder runtime, IID/cookies e lifecycle | **Pendente e separado desta confirmação** |

A evidência confirma a ligação dos handlers; não resolve por si só a finalidade funcional completa das rotinas nem o binder COM runtime. Nenhuma execução dinâmica foi realizada.
