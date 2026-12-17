# REV32-AA — enumeração dos callbacks de frmConfigura e delimitação do vínculo EVENT_SINK

**Branch:** `decompiler`  
**Base:** `348d89609c37f39eb931f330ab044495bd804d3c` (REV32-Z)  
**Binário:** `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/AlteraConfig.exe`  
**Blob do binário:** `4d85f6841e39be69c224c310b01ce9cf9d3063e3`  
**Escopo:** inventário das 25 entradas de controles de `frmConfigura`, estruturas auxiliares, callbacks em `+0x18), adaptadores de pilha e importações IUnknown do runtime. Nenhum fonte original ou `modPersistencia.bas` foi alterado.

## 1. Método e limites

A tabela de controles de `frmConfigura` começa em `00402E08), tem stride `0x28) e 25 entradas (índices 0–24). Para cada entrada foram lidos o nome pelo ponteiro em `+0x18), a estrutura auxiliar pelo ponteiro em `+0x10) e o callback da estrutura auxiliar em `+0x18). O endereço do thunk foi dereferenciado e os bytes foram decodificados quando correspondiam ao adaptador x86 `sub dword ptr [esp+4], imm32; jmp rel32`.

O inventário abaixo é exaustivo para as 25 entradas dessa tabela e para o campo `+0x18) das 25 estruturas auxiliares. Não representa uma prova de que todos os eventos possíveis de cada controle estejam listados no binário: apenas os callbacks efetivamente presentes nesse campo.

## 2. Inventário dos 25 controles de frmConfigura

| Índice | Controle | Entrada | Estrutura auxiliar | Callback em aux+18 | Resultado |
|---:|---|---:|---:|---:|---|
| 0 | Label3 | `00402E08` | `00403204` | nulo | sem callback nesse campo |
| 1 | Frame2 | `00402E30` | `00403264` | nulo | sem callback nesse campo |
| 2 | Label2 | `00402E58` | `004032B0` | nulo | sem callback nesse campo |
| 3 | Frame1 | `00402E80` | `00403310` | nulo | sem callback nesse campo |
| 4 | txtHTM | `00402EA8` | `0040335C` | nulo | sem callback nesse campo |
| 5 | Label9 | `00402ED0` | `004033D4` | nulo | sem callback nesse campo |
| 6 | Label5 | `00402EF8` | `00403434` | nulo | sem callback nesse campo |
| 7 | Label6 | `00402F20` | `00403494` | nulo | sem callback nesse campo |
| 8 | Label7 | `00402F48` | `004034F4` | nulo | sem callback nesse campo |
| 9 | Frame3 | `00402F70` | `00403554` | nulo | sem callback nesse campo |
| 10 | optLoto | `00402F98` | `004035A0` | `00403C6C` | evento identificado |
| 11 | txtUsuario | `00402FC0` | `00403604` | nulo | sem callback nesse campo |
| 12 | txtSenha | `00402FE8` | `0040367C` | nulo | sem callback nesse campo |
| 13 | Form | `00403010` | `004036F4` | nulo | sem callback nesse campo |
| 14 | optLotoMania | `00403038` | `00403788` | `00403C79` | evento identificado |
| 15 | txtNm_Server | `00403060` | `004037EC` | nulo | sem callback nesse campo |
| 16 | cmdOk | `00403088` | `00403864` | `00403C38` | evento identificado |
| 17 | Label8 | `004030B0` | `004038C0` | nulo | sem callback nesse campo |
| 18 | txtNm_Database | `004030D8` | `00403920` | nulo | sem callback nesse campo |
| 19 | Label4 | `00403100` | `00403998` | nulo | sem callback nesse campo |
| 20 | txtEMailFromName | `00403128` | `004039F8` | nulo | sem callback nesse campo |
| 21 | txtEMailRemoteHost | `00403150` | `00403A70` | nulo | sem callback nesse campo |
| 22 | txtEMailFromAddress | `00403178` | `00403AE8` | nulo | sem callback nesse campo |
| 23 | Label1 | `004031A0` | `00403B60` | nulo | sem callback nesse campo |
| 24 | txt | `004031C8` | `00403BC0` | nulo | sem callback nesse campo |

**Resultado:** 25 estruturas de frmConfigura examinadas; 3 campos `+0x18) não nulos; 22 nulos. A conclusão é restrita ao callback individual armazenado nesse offset.


## 2-A. Inventário da tabela de controles de frmVBGuard

A segunda tabela de controles foi localizada em `frmVBGuard`: ObjectInfo em `004026E0`, contador `+0x58 = 10`, registros iniciando em `0040279C` com stride `0x28`. O ponteiro da estrutura auxiliar está em `+0x18) do registro e o nome do controle em `+0x20). Foram examinados os dez campos `aux+0x18`:

| Índice | Controle | Entrada | Estrutura auxiliar | Callback em aux+18 | Resultado |
|---:|---|---:|---:|---:|---|
| 0 | cmdAcao | `0040279C` | `00402948` | `00402D3E` | `cmdAcao_Click` |
| 1 | lblInfo | `004027C4` | `004029A4` | nulo | sem callback nesse campo |
| 2 | ImgMeta | `004027EC` | `00402A04` | nulo | sem callback nesse campo |
| 3 | TxtCondErro | `00402814` | `00402A50` | nulo | sem callback nesse campo |
| 4 | Frame2 | `0040283C` | `00402AC8` | nulo | sem callback nesse campo |
| 5 | cmdEmail | `00402864` | `00402B14` | `00402D24` | procedimento em `0040C730` |
| 6 | Frame1 | `0040288C` | `00402B70` | nulo | sem callback nesse campo |
| 7 | TxtErro | `004028B4` | `00402BBC` | nulo | sem callback nesse campo |
| 8 | Form | `004028DC` | `00402C34` | nulo | sem callback nesse campo |
| 9 | cmdImprimir | `00402904` | `00402CC8` | `00402D65` | procedimento em `0040D530` |

**Resultado combinado:** 35 controles examinados nas duas tabelas (25 em frmConfigura e 10 em frmVBGuard); 6 callbacks não nulos e 29 nulos nos respectivos campos `aux+0x18`. Os três callbacks adicionais de frmVBGuard são cmdAcao, cmdEmail e cmdImprimir. O thunk `00402D31 → 0040CE80`, assim como os thunks de SetProgrammerData, ErrDetails e Form_Load, não está armazenado no campo `aux+0x18` de nenhum dos dez controles listados.

## 3. Thunks de evento e procedimentos de destino

Os três callbacks não nulos são adaptadores de argumento. Os bytes observados e o destino calculado por `destino = thunk + 13 + rel32` são:

| Controle | Thunk | Bytes | Ajuste de [esp+4] | Destino | Procedimento |
|---|---:|---|---:|---:|---|
| cmdAcao (frmVBGuard) | `00402D3E` | `81 6C 24 04 3B 00 00 00 E9 B5 A4 00 00` | subtrai `0x3B` | `0040D200` | `frmVBGuard.cmdAcao_Click` |\n| cmdEmail (frmVBGuard) | `00402D24` | `81 6C 24 04 4F 00 00 00 E9 FF 99 00 00` | subtrai `0x4F` | `0040C730` | procedimento de frmVBGuard, rótulo por VA |\n| cmdImprimir (frmVBGuard) | `00402D65` | `81 6C 24 04 5F 00 00 00 E9 BE A7 00 00` | subtrai `0x5F` | `0040D530` | procedimento de frmVBGuard, rótulo por VA |\n| cmdOk | `00403C38` | `81 6C 24 04 9B 00 00 00 E9 AB 35 00 00` | subtrai `0x9B` | `004071F0` | `cmdOk_Click` |
| optLoto | `00403C6C` | `81 6C 24 04 83 00 00 00 E9 B7 6E 00 00` | subtrai `0x83` | `0040AB30` | `optLoto_Click` |
| optLotoMania | `00403C79` | `81 6C 24 04 93 00 00 00 E9 AA 71 00 00` | subtrai `0x93` | `0040AE30` | `optLotoMania_Click` |

A correlação com os procedimentos é confirmada pelo destino exato do salto e pela associação já registrada na tabela de métodos e nos nomes do formulário. O imediato subtraído é ajuste do argumento recebido pelo adaptador; não é índice da tabela de controles, índice de evento ou slot de vtable.

## 4. Inventário dos adaptadores de método encontrados no PE

Uma varredura por todo o arquivo encontrou 14 adaptadores com a mesma forma de instrução. Os sete primeiros correspondem à classe/formulário auxiliar `frmVBGuard`; os sete seguintes correspondem à tabela de métodos de `frmConfigura`. Apenas três dos sete últimos também aparecem como callback não nulo em `aux+0x18) de controles de `frmConfigura`.

| Thunk | Ajuste | Destino | Associação já recuperada |
|---:|---:|---:|---|
| `00402D24` | `0x4F` | `0040C730` | procedimento de frmVBGuard, rótulo por VA |
| `00402D31` | `0xFFFF` | `0040CE80` | `Proc_2_6_40CE80` |
| `00402D3E` | `0x3B` | `0040D200` | `frmVBGuard.cmdAcao_Click` |
| `00402D4B` | `0xFFFF` | `0040D330` | `SetProgrammerData` |
| `00402D58` | `0xFFFF` | `0040D470` | `Property Let ErrDetails` |
| `00402D65` | `0x5F` | `0040D530` | procedimento de frmVBGuard, rótulo por VA |
| `00402D72` | `0x5B` | `0040D5C0` | `frmVBGuard.Form_Load` |
| `00403C38` | `0x9B` | `004071F0` | `frmConfigura.cmdOk_Click` |
| `00403C45` | `0x8F` | `00408430` | `frmConfigura.Form_Load` |
| `00403C52` | `0xFFFF` | `00408BA0` | `frmConfigura.RecuperaRegistro` |
| `00403C5F` | `0xFFFF` | `0040A5B0` | `frmConfigura.CRIPTO` |
| `00403C6C` | `0x83` | `0040AB30` | `frmConfigura.optLoto_Click` |
| `00403C79` | `0x93` | `0040AE30` | `frmConfigura.optLotoMania_Click` |
| `00403C86` | `0xFFFF` | `0040B130` | `Proc_0_6_40B130` |

A lista de 14 thunks é um inventário de adaptadores presentes no PE, não uma lista de 14 controles. Em particular, os adaptadores de Form_Load, RecuperaRegistro e CRIPTO não foram confundidos com eventos de controles.

## 5. Interface IUnknown dos EVENT_SINK

As estruturas auxiliares de controles de `frmConfigura` contêm o mesmo cabeçalho:
- `+0x0C → 00401D50`;
- `+0x10 → 00401D56`;
- `+0x14 → 00401D5C`;
- `+0x18 → callback individual ou zero`.

Os três endereços são thunks de salto indireto:
- `00401D50: FF 25 F8 10 40 00` → IAT `004010F8` → `MSVBVM60.DLL!EVENT_SINK_QueryInterface`;
- `00401D56: FF 25 B8 10 40 00` → IAT `004010B8` → `MSVBVM60.DLL!EVENT_SINK_AddRef`;
- `00401D5C: FF 25 EC 10 40 00` → IAT `004010EC` → `MSVBVM60.DLL!EVENT_SINK_Release`.

A resolução dos nomes foi feita pela tabela de importação do próprio PE. Portanto, o cabeçalho tem ABI IUnknown de EVENT_SINK confirmada. A presença desses três métodos em estruturas não nulas, por si só, não demonstra que cada objeto foi conectado a um publisher em runtime.

## 6. O que foi possível provar sobre criação e conexão

**Confirmado estaticamente:**
1. O PE contém estruturas auxiliares individualizadas para os 25 registros de controles de `frmConfigura`.
2. Cada uma das estruturas examinadas possui os três ponteiros IUnknown para as rotinas `EVENT_SINK_QueryInterface`, `EVENT_SINK_AddRef` e `EVENT_SINK_Release`.
3. Os callbacks individuais estão materializados como ponteiros de thunk em dados estáticos do PE; para `frmConfigura`, somente cmdOk, optLoto e optLotoMania têm callback não nulo em `aux+0x18).
4. O IAT do executável importa os três métodos EVENT_SINK do runtime VB6.

**Não demonstrado por esta extração estática:**
1. A rotina exata do runtime que instancia ou inicializa cada sink.
2. A chamada exata de `IConnectionPointContainer::FindConnectionPoint` / `IConnectionPoint::Advise`, ou o mecanismo equivalente usado internamente pelo runtime VB6.
3. O momento em que o runtime associa o sink a cada controle e o armazenamento do cookie de conexão.
4. O caminho de desconexão correspondente e a ordem efetiva de Release em runtime.

A tabela de imports não contém importações diretas de `FindConnectionPoint` ou `Advise`; isso não exclui chamadas indiretas/encapsuladas pelo runtime. O código do aplicativo importa `MSVBVM60.DLL`, e o runtime é responsável por parte do ciclo de vida de formulários VB6, mas atribuir a ele uma sequência específica de conexão sem rastrear o corpo do runtime seria inferência. Por isso, **não declaro a criação/conexão dos sinks integralmente rastreada** neste marco.

## 7. Estado e próximo trabalho

- **Concluído:** enumeração das 25 entradas de `frmConfigura`; classificação dos 22 callbacks nulos e dos 3 não nulos; bytes, ajustes e destinos dos três thunks de controle; inventário dos 14 adaptadores encontrados; identificação dos três métodos IUnknown pela IAT.
- **Parcial:** a existência de estruturas EVENT_SINK e os seus callbacks estáticos está comprovada; o binder/advise em runtime não está fechado.
- **Pendente para REV32-AB:** rastrear a inicialização das estruturas auxiliares a partir da criação do formulário e, se necessário, a implementação correspondente em `MSVBVM60.DLL`; localizar a chamada efetiva de conexão, o cookie e o caminho de desconexão/Release. Também estender a enumeração à tabela de controles de `frmVBGuard`, separando-a da tabela de `frmConfigura`.
- **Preservação:** nenhum arquivo fonte reconstruído foi modificado; `modPersistencia.bas` permanece intocado.

**Conclusão delimitada:** o inventário de callbacks de `frmConfigura` está completo para o campo `aux+0x18`. O ciclo de criação e conexão dos EVENT_SINK permanece parcialmente aberto; este relatório não o promove a concluído.
