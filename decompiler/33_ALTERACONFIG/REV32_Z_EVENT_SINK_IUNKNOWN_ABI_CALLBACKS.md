# REV32-Z — resolução da interface EVENT_SINK e ABI dos callbacks

**Branch:** `decompiler`  
**Base:** `93fd4b11497bfe63514c22a7cdf2e22fd515cb0e` (REV32-Y)  
**Binário:** `AlteraConfig.exe`, blob `4d85f6841e39be69c224c310b01ce9cf9d3063e3`.  
**Preservação:** nenhum fonte original ou `modPersistencia.bas` foi alterado.

## 1. Thunks comuns do cabeçalho auxiliar

As estruturas individuais de controles referenciam três endereços comuns:
- `00401D50`;
- `00401D56`;
- `00401D5C`.

Os bytes do PE são:
```asm
00401D50: FF 25 F8 10 40 00    jmp dword ptr [004010F8]
00401D56: FF 25 B8 10 40 00    jmp dword ptr [004010B8]
00401D5C: FF 25 EC 10 40 00    jmp dword ptr [004010EC]
```

A tabela de importações do PE resolve os IAT slots:
| Thunk | IAT slot | Import de MSVBVM60.DLL |
|---|---:|---|
| `00401D50` | `004010F8` | `EVENT_SINK_QueryInterface` |
| `00401D56` | `004010B8` | `EVENT_SINK_AddRef` |
| `00401D5C` | `004010EC` | `EVENT_SINK_Release` |

A identificação é confirmada pelo nome da importação, não inferida apenas pela semelhança de endereço.

## 2. Interpretação do cabeçalho auxiliar

As estruturas examinadas em REV32-Y têm:
| Offset | Conteúdo | Contrato |
|---:|---|---|
| `+0x00` | zero nos exemplos examinados | campo inicial |
| `+0x04` | ponteiro de retorno ao registro do controle | back-reference confirmado |
| `+0x08` | `00402D80` | ObjectInfo de frmConfigura |
| `+0x0C` | thunk `00401D50` | EVENT_SINK_QueryInterface |
| `+0x10` | thunk `00401D56` | EVENT_SINK_AddRef |
| `+0x14` | thunk `00401D5C` | EVENT_SINK_Release |
| `+0x18` | callback individual, quando presente | destino de evento confirmado nos OptionButtons |
| `+0x1C` em diante | zero nos exemplos | campos auxiliares ainda não resolvidos |

O conjunto `QueryInterface/AddRef/Release` estabelece a natureza COM do cabeçalho como interface de event sink. O callback específico em `+0x18` integra o mecanismo de despacho do evento do controle.

Não se conclui que toda a estrutura seja uma coclasse COM independente; o que está provado é a presença dos três métodos EVENT_SINK no cabeçalho e o uso do callback específico.

## 3. Callbacks dos OptionButtons, agora no contexto EVENT_SINK

As associações confirmadas em REV32-Y ficam explicadas pelo layout:
- `optLoto`: estrutura `004035A0`, campo `+0x18 = 00403C6C`, thunk ajusta o argumento em `0x83` e salta para `0040AB30` (`optLoto_Click`);
- `optLotoMania`: estrutura `00403788`, campo `+0x18 = 00403C79`, thunk ajusta o argumento em `0x93` e salta para `0040AE30` (`optLotoMania_Click`).

O ajuste do primeiro argumento é explícito nas instruções `sub dword ptr [esp+4], imm32`. Os thunks encaminham a execução aos procedimentos de evento específicos.

## 4. Impacto para outros controles

As estruturas auxiliares de TextBoxes e CommandButton também apresentam os mesmos três thunks EVENT_SINK em `+0x0C/+0x10/+0x14`. Portanto, o mecanismo é geral para os controles examinados, não exclusivo dos OptionButtons.

Alguns exemplos:
- `txtUsuario` → estrutura `00403604`;
- `txtSenha` → estrutura `0040367C`;
- `cmdOk` → estrutura `00403864`.

O campo `+0x18` desses exemplos pode estar zero ou conter ponteiro para thunk. Ainda é necessário mapear cada callback individual antes de nomear os eventos.

## 5. Limite dos accessors

A resolução do event sink não resolve automaticamente os slots `+0x300` e `+0x304`. O event sink descreve a entrega de eventos do controle; os accessors são chamadas no objeto do formulário e podem usar mecanismo diferente de obtenção de referências de controles.

Assim:
- evento `optLoto_Click` e evento `optLotoMania_Click`: confirmados;
- layout de três métodos EVENT_SINK no cabeçalho auxiliar: confirmado;
- getters `+0x300/+0x304`: ainda sem associação nominal demonstrada.

## 6. Matriz de evidência

| Achado | Estado |
|---|---|
| `00401D50` → EVENT_SINK_QueryInterface | Confirmado pela IAT |
| `00401D56` → EVENT_SINK_AddRef | Confirmado pela IAT |
| `00401D5C` → EVENT_SINK_Release | Confirmado pela IAT |
| Cabeçalho auxiliar usa esses três métodos | Confirmado |
| Campo `+0x18` é callback individual dos OptionButtons | Confirmado por ponteiro e salto |
| Event sink presente em outras estruturas de controle examinadas | Confirmado |
| Todos os callbacks dos controles mapeados | Pendente |
| Getters `+0x300/+0x304` | Pendente |

## 7. Próximo marco — REV32-AA

1. Enumerar todos os campos `+0x18` não nulos nas estruturas auxiliares e resolver cada thunk até seu procedimento de evento.
2. Mapear os ajustes de argumento dos thunks e relacioná-los aos registros de controle, sem confundir offsets de pilha com índices de tabela.
3. Rastrear o mecanismo de criação e conexão do EVENT_SINK para determinar quem instancia e mantém as referências.
4. Voltar ao descriptor `00404534` e ao global `0040E3CC`, mantendo a identidade da coclasse pendente.
5. Continuar os procedimentos de formulário e persistência sem alterar `modPersistencia.bas`.
