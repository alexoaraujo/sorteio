# AC-R52 — resolução do ordinal 601 do runtime VB6

Data: 2026-12-19  
Branch: `decompiler`  
Runtime: `decompiler/utilitários/MSVBVM60.DLL`  
SHA-256: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`

## Resultado do lookup PE

**Ordinal 601 = rtcArray** foi confirmado diretamente na tabela de exports da cópia exata do runtime, não por lista de imports de outro executável.

- RVA: `0x00103B44`
- VA: `0x66103B44`
- ImageBase: `0x66000000`
- Export table entries: 635
- Workflow run: `50462253039` — success
- Artifact: `msvbvm60-ordinal-lookup-50462253039`, ID `17299531144`
- SHA-256 do artefato: `c897d629d0a0cea3418c79ccabfbb183b4cbd8524541107f486f2b65ae0cf005`

## Corpo de rtcArray observado no disassembly preservado

No endereço `0x66103B44`, o corpo:
1. lê os dois argumentos de pilha em `[EBP+8]` e `[EBP+0x0C]`;
2. usa o primeiro DWORD do segundo argumento em um helper interno (`0x66106597`);
3. prepara um bloco local de 16 bytes cujo WORD inicial é `0x200C`;
4. copia os quatro DWORDs do bloco para o endereço recebido em `[EBP+8]`;
5. retorna com limpeza de 8 bytes de argumentos.

`0x200C` corresponde ao descritor VARIANT `VT_ARRAY | VT_VARIANT`. Portanto, a rotina forma um Variant de array de Variants usando o descritor recebido; a identificação nominal `rtcArray` é compatível com o corpo observado.

## Relação com FUN_0040B130

A chamada em `0040B575` passa:
- `[EBP-0x20]` como primeiro argumento (destino do Variant);
- `[EBP-0x24]` como segundo argumento (origem/descritor do array).

Antes da chamada, `FUN_0040B130` usa `__vbaRedim` para preparar uma estrutura de array e preenche os elementos por operações repetidas de Variant. Depois da chamada, executa `__vbaErase` sobre a estrutura de origem e chama `__vbaVarMove` com origem global `0040E038` e destino `[EBP-0x20]`.

A sequência demonstra a construção de um Variant do tipo array e o posterior movimento de outro Variant global para o destino local. Ainda não se atribui o significado funcional do array, dos seus elementos, nem do global `0040E038`. A sequência final de `__vbaVarMove` deve ser mantida na análise de fluxo de dados e não ser descrita como retorno da função sem prova da convenção/callers.

## Conclusão

**AC-R52: ORDINAL_601_RESOLVED_AS_RTCARRAY; SEMANTIC_DATAFLOW_PARTIAL**

O ordinal está fechado com evidência da export table do runtime exato. O consumidor do Variant global `0040E038` e a finalidade do array construído permanecem pendentes. O PE do AlteraConfig e o runtime não foram executados nem modificados.


## AC-R53 — segunda utilização independente de rtcArray e limite de 0040E038

A revisão do pseudocódigo Ghidra exportado no artefato do run [50463998447](https://github.com/alexoaraujo/sorteio/actions/runs/50463998447) encontrou uma segunda chamada a `Ordinal_601`, dentro de `FUN_0040B5D0`, além da chamada já documentada em `FUN_0040B130`.

Em `FUN_0040B5D0`, o fluxo prepara outro descritor Variant local por `__vbaRedim`, grava vários elementos Variant (incluindo strings vazias e literais visíveis no pseudocódigo, além de referência a dado global), chama `Ordinal_601(&local_a8,&local_cc)`, apaga a estrutura temporária com `__vbaErase` e passa o Variant resultante a um objeto global `DAT_0040E054` por uma chamada indireta no slot de vtable `+0x6F8`. O HRESULT é verificado. Isto demonstra que o helper `rtcArray` é usado em pelo menos dois contextos locais distintos; não prova que ambos os arrays tenham a mesma finalidade ou formato lógico.

A busca de referências do artefato R48/R49 para o global `0040E038` mostra uma referência de dados observada em `0040B589`, dentro de `FUN_0040B130`. Não foi encontrada, nesse conjunto de exports, outra referência direta a `0040E038`. O global continua sendo movido para um Variant local no final de `FUN_0040B130`; não se deve confundir esse global com o array temporário construído em `FUN_0040B5D0`.

### Estado atualizado

| Questão | Estado |
|---|---|
| Ordinal 601 = `rtcArray` no runtime exato | **Confirmado** |
| Uso de rtcArray em `FUN_0040B130` | **Confirmado** |
| Uso independente de rtcArray em `FUN_0040B5D0` | **Confirmado no pseudocódigo exportado** |
| Uso do resultado de `FUN_0040B5D0` em chamada COM indireta slot `+0x6F8` | **Confirmado; nome do método/interface pendente** |
| Referência de dados conhecida a `0040E038` em `0040B589` | **Confirmada no readback R48/R49** |
| Semântica de negócio do array e do global `0040E038` | **Pendente** |

Próximo readback dedicado: xrefs completos e disassembly em torno de `0040B589`, chamadas a `FUN_0040B130` e `FUN_0040B5D0`, além dos metadados do objeto `DAT_0040E054` e do slot `+0x6F8`. Não inferir nome de método COM apenas pelo offset.


## AC-R54 — readback dedicado de xrefs e contexto (run 50465186037)

O script `ACReadback54.java` foi corrigido para propagar a exceção de leitura de bytes das instruções e executado no workflow oficial Ghidra 12.2. Run [50465186037](https://github.com/alexoaraujo/sorteio/actions/runs/50465186037), conclusão success; artefato `rea-alteraconfig-ghidra-50465186037-1` (ID `17299949462`), SHA-256 do ZIP `ca699c7a02426a13801a19caf416cb11f55bc2364a238e70f852007d66cb1f8d`.

### Evidência AC-R54

- `variant-raw-data.tsv` registra `0040E038` e `0040E054` em `.data`, ambos com 16 bytes zero no snapshot estático; isto não prova que seus valores sejam sempre nulos em runtime.
- `004010F0` está em `.text` e os bytes coincidem com a entrada de thunk/import previamente mapeada para ordinal 601. Xrefs de leitura: `0040B575` em `FUN_0040B130` e `0040BE08` em `FUN_0040B5D0`.
- `0040E038`: uma referência de dados direta, `MOV ECX,0x40E038` em `0040B589`, dentro de `FUN_0040B130`; seguida por chamada ao thunk `00401018` (`__vbaVarMove`) em `0040B58E`. Nenhum outro xref direto a esse global foi exportado neste readback.
- `0040B5D0` tem seis callsites diretos observados: `004081CA`, `00408928`, `0040A34A`, `0040A8A4`, `0040ABE1`, `0040AEE1`. Isso amplia o grafo de callers, mas não identifica sozinho a finalidade dos parâmetros.
- Em `FUN_0040B5D0`, o contexto de `0040BE08` mostra chamada ao ordinal 601, seguida por limpeza da estrutura de origem com `__vbaErase`; o Variant local é então passado por chamada indireta `CALL dword ptr [ECX + 0x6F8]` em `0040BE33`. O HRESULT retornado é armazenado e comparado com zero em `0040BE3B–0040BE48`; em caso negativo, o caminho prepara tratamento de erro usando o offset `0x6F8`.
- O global `0040E054` tem referências de leitura/comparação em `0040BC39`, `0040BE8D`, `0040BF40`, além de referências de endereço nas regiões `0040BC42–0040BC6E`, `0040BE96–0040BEC2` e `0040BF49–0040BF75`. O código inclui três sequências de acesso ao objeto e chamadas pelo slot `+0x6F8`; não se atribui nome à interface, coclass ou método.

### Limites do artefato

O arquivo `variant-context-disassembly.tsv` foi gerado por janelas lineares de instruções antes/depois dos xrefs. Para xrefs que apontam a entradas de função/thunks, a janela pode atravessar limites de bloco e até dados; portanto, linhas fora do bloco de código confirmado não são prova de instruções executáveis. A análise semântica acima usa apenas os contextos alinhados às funções identificadas e os xrefs, não a decodificação linear de dados.

O hash de origem registrado em `source-sha256.txt` continua `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`, idêntico ao SHA-256 de referência. O workflow terminou com sucesso e não reportou modificação do PE.

### Estado após AC-R54

| Questão | Estado |
|---|---|
| Compilação e execução do readback AC-R54 | **Concluído** |
| Xrefs de ordinal 601 em `FUN_0040B130` e `FUN_0040B5D0` | **Confirmados** |
| Callers diretos de `FUN_0040B5D0` | **6 endereços confirmados** |
| Referência direta conhecida a `0040E038` | **Uma, em 0040B589** |
| Objeto global `0040E054` e uso do slot `+0x6F8` | **Xrefs/contexto confirmados; identidade/método pendentes** |
| Semântica de negócio dos arrays e dos globais | **Pendente** |

Próximo passo: comparar os seis callsites de `FUN_0040B5D0` com os seus contextos de chamador e identificar a origem dos argumentos; em paralelo, mapear os três blocos de acesso a `0040E054` e seus testes de estado. Não inferir nomes COM pelo offset de vtable.


## AC-R55 — callers, objeto global e semântica do relatório de erro

O readback [run 50465793913](https://github.com/alexoaraujo/sorteio/actions/runs/50465793913), artefato ID `17300862192` (ZIP SHA-256 `dd4789d992b4da371c190d5c7d3e0aa30a1e435e400208a343d971b85d88b22c`), concluiu com sucesso. Os seis callsites de `FUN_0040B5D0` foram atribuídos a estas funções Ghidra:

| Callsite | Função chamadora | Relação já conhecida |
|---|---|---|
| `004081CA` | `FUN_004071F0` | Click de `frmConfigura.cmdOk` |
| `00408928` | `FUN_00408430` | Load de `frmConfigura` |
| `0040A34A` | `FUN_00408BA0` | rotina auxiliar chamada no fluxo de Load |
| `0040A8A4` | `FUN_0040A5B0` | rotina auxiliar do fluxo de configuração |
| `0040ABE1` | `FUN_0040AB30` | Click de `optLoto` |
| `0040AEE1` | `FUN_0040AE30` | Click de `optLotoMania` |

### Identificação estática de DAT_0040E054

O pseudocódigo completo de `FUN_0040B5D0` no mesmo artefato mostra a sequência `if (DAT_0040E054 == 0) __vbaNew2(&DAT_004026E0,&DAT_0040E054)`. O inventário `visualbasic-rs` identifica `004026E0` como o endereço `ObjectInfo` de `frmVBGuard`. Esta correspondência fornece forte evidência de que o objeto guardado em `DAT_0040E054` é uma instância/objeto associado à classe/form `frmVBGuard`; a instância não foi ativada em runtime e não se atribui CLSID/IID adicional.

### Semântica de FUN_0040B5D0

O corpo concatena texto de diagnóstico com rótulos legíveis, incluindo `Controle interno`, `Nome do Procedimento`, `Numero da Linha`, `Data e hora` e `Nome do Computador`. Os dois parâmetros da função são desreferenciados como strings e incorporados aos campos `Controle interno` (`*param_1`) e `Nome do Procedimento` (`*param_2`). A rotina também chama helpers de runtime para compor número de linha, data/hora e nome do computador; os ordinais/helpers ainda não foram renomeados sem resolução individual.

Em seguida, constrói um array Variant via `__vbaRedim`/`__vbaVarCopy` e `Ordinal_601` (rtcArray), com valores vazios, dados globais e literais de identificação/contato do produto. Passa o Variant ao objeto `DAT_0040E054` pelo slot `+0x6F8`; verifica HRESULT e libera o Variant. Depois chama os slots `+0x6FC` (argumento string) e `+0x2B0` (quatro argumentos preparados na pilha), com verificações HRESULT. Os nomes desses três métodos continuam desconhecidos.

**Conclusão funcional limitada:** `FUN_0040B5D0` é uma rotina compartilhada de composição e encaminhamento de dados de diagnóstico/erro para um objeto associado a `frmVBGuard`, chamada tanto por handlers de UI quanto por funções auxiliares. Isto é mais específico que a conclusão anterior de “array Variant passado a objeto COM”, mas não fecha o contrato dos métodos nem o comportamento visual/ação do formulário.

### Estado AC-R55

| Questão | Estado |
|---|---|
| Seis callers de `FUN_0040B5D0` | **Mapeados** |
| Associação de `DAT_0040E054` a ObjectInfo `frmVBGuard` (`004026E0`) | **Forte evidência estática; runtime pendente** |
| Conteúdo geral do relatório de erro | **Confirmado pelo pseudocódigo e strings** |
| Argumentos de controle interno/procedimento | **Confirmados como strings fornecidas pelos callers** |
| Slots `+0x6F8`, `+0x6FC`, `+0x2B0` | **Sequência e HRESULTs confirmados; nomes pendentes** |

Próxima etapa: reconciliar os argumentos dos seis callers e mapear os campos do array Variant para os parâmetros efetivos do objeto `frmVBGuard`; depois, analisar os métodos/handlers do próprio formulário sem inferir nomes a partir dos offsets de vtable.



## AC-R56 — strings de origem dos seis callers e ObjectInfo (run 50466403195)

O readback focado AC-R56 foi concluído no workflow oficial Ghidra 12.2: [run 50466403195](https://github.com/alexoaraujo/sorteio/actions/runs/50466403195), job success; artefato ID `17301391941`, ZIP SHA-256 `455b617cca0566fdaa7ade1effa693e742d3d84dbc81c53cdd948b29269505e7`. O hash do PE no artefato continua `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`.

### Argumentos recuperados

O dump UTF-16LE confirma que `00403E24` contém a string `frmConfigura`. O endereço é referenciado pelos seis callsites de `FUN_0040B5D0`, enquanto cada chamador fornece um segundo texto de identificação:

| Callsite | Chamador | Texto em endereço referenciado | Papel no relatório |
|---|---|---|---|
| `004081CA` | `FUN_004071F0` — Click `cmdOk` | `cmdOk_Click` (`004040A8`) | Nome do procedimento |
| `00408928` | `FUN_00408430` — `Form_Load` | `Form_Load` (`004044CC`) | Nome do procedimento |
| `0040A34A` | `FUN_00408BA0` — rotina auxiliar | `RecuperaRegistro` (`00404568`) | Nome do procedimento |
| `0040A8A4` | `FUN_0040A5B0` — rotina auxiliar | `CRIPTO` (`004046C0`) | Identificador passado pelo chamador |
| `0040ABE1` | `FUN_0040AB30` — Click `optLoto` | `optLoto_Click` (`004046E4`) | Nome do procedimento |
| `0040AEE1` | `FUN_0040AE30` — Click `optLotoMania` | `optLotoMania_Click` (`00404704`) | Nome do procedimento |

A relação entre parâmetros e campos segue a ordem de pilha já verificada no corpo de `FUN_0040B5D0`: o primeiro parâmetro lógico (`param_1`) é o texto comum `frmConfigura`, concatenado após o rótulo `Controle interno`; o segundo (`param_2`) é o texto variável de cada chamador, concatenado após `Nome do Procedimento`. Assim, os seis callsites agora têm os dois valores de texto identificados estaticamente. Para o caso `CRIPTO`, preserva-se a literal como identificador observado; não se renomeia a função chamadora nem se presume que seja nome formal de evento.

### Dados auxiliares e limites

- `004046C0` é reconhecido pelo Ghidra como string Unicode `CRIPTO`. A região em torno de `004046B8` contém ainda strings UTF-16LE como `CCLSW`, `optLoto_Click` e `optLotoMania_Click`; o endereço-base `004046B8` foi tipado como indefinido no readback, portanto os DWORDs/bytes adjacentes não devem ser reinterpretados como estrutura sem um parser/consumidor confirmado.
- `00404D50` contém a string Unicode `2798214` e é referenciada dentro de `FUN_0040B5D0`. Seu significado não foi estabelecido.
- `004026E0` permanece um bloco de dados de ObjectInfo; o dump bruto e os xrefs mostram referências em `FUN_0040B5D0` e nas estruturas de formulário. A identificação independente do inventário VB6 associa esse ObjectInfo a `frmVBGuard`. Em conjunto com a inicialização de `DAT_0040E054` por `__vbaNew2(&DAT_004026E0,&DAT_0040E054)`, reforça-se a associação estática do objeto global ao formulário de erro, sem provar ativação/instância em runtime.
- `0040E054` está em `.data`, não executável, e aparece zerado no snapshot do arquivo. Isso descreve apenas o estado inicial gravado no PE; não o estado após inicialização.
- `error-report-xrefs.tsv` confirma as seis referências a `00403E24` e uma referência específica a cada literal de chamador acima. Também mostra referências adicionais a `004046B8` em outras funções, que permanecem fora da atribuição dos seis argumentos até análise própria.

### Conclusão AC-R56

**AC-R56: CALLER_TEXT_ARGUMENTS_RESOLVED; ERROR_REPORT_ROUTING_STATICALLY_CONFIRMED.**

A parte textual dos parâmetros de `FUN_0040B5D0` está resolvida para os seis chamadores: o contexto/controlador comum é `frmConfigura`, e o segundo campo recebe `cmdOk_Click`, `Form_Load`, `RecuperaRegistro`, `CRIPTO`, `optLoto_Click` ou `optLotoMania_Click`. O fluxo encaminha o relatório ao objeto global associado estaticamente a `frmVBGuard`. Permanecem pendentes os contratos dos slots `+0x6F8`, `+0x6FC` e `+0x2B0`, a semântica dos elementos do array Variant e o significado de `2798214`.

Próximo marco recomendado: AC-R57 — rastrear, em cada caller, os valores efetivamente preparados no array Variant e os argumentos passados aos três slots de vtable; em paralelo, examinar os handlers próprios de `frmVBGuard`. Não inferir nomes de métodos, interfaces ou eventos pelos offsets.


## AC-R57 — primeira leitura dos handlers próprios de frmVBGuard

A partir dos pseudocódigos do artefato Ghidra do run [50466403195](https://github.com/alexoaraujo/sorteio/actions/runs/50466403195), foram examinados os destinos já associados pelo inventário VB6 aos controles `cmdEmail`, `cmdAcao` e `cmdImprimir`. Esta é uma leitura estática dos corpos exportados; offsets de vtable permanecem sem nomes.

### `cmdEmail` — `FUN_0040C730`

- A função consulta um objeto global `DAT_0040E3CC`, obtém dados por chamadas indiretas e chama `Ordinal_527`.
- Lê propriedades/valores dos objetos associados aos offsets `+0x314` e `+0x30C` do controle recebido, concatena strings em globais e prepara o prefixo literal `SMTP:`.
- Usa conversões de registro Unicode/ANSI por `__vbaRecUniToAnsi` e `__vbaRecAnsiToUni`, com descritor em `00404C34`, e chama `FUN_00405088`.
- No caminho em que o resultado local é zero, prepara Variants com HRESULT `0x80020004` e chama `Ordinal_595`. O contrato desse ordinal e a ação externa efetiva não estão resolvidos.

**Conclusão limitada:** o handler tem caminho de preparação/conversão de dados associado a SMTP e a uma operação posterior de erro/retorno. Isso não basta para afirmar que uma mensagem foi enviada, que uma sessão MAPI foi aberta, nem para nomear os membros COM acessados.

### `cmdAcao` — `FUN_0040D200`

O handler recebe um segundo parâmetro apontado como valor curto e trata três valores:
- índice/valor 0 grava `3` em `DAT_0040E024`;
- índice/valor 1 grava `5`;
- índice/valor 2 grava `4`.

Em seguida, chama o slot `+0x704` do objeto de controle e passa uma referência do próprio controle ao objeto global `DAT_0040E3CC` pelo slot `+0x10`, verificando HRESULT. Os três valores são coerentes com os três membros `cmdAcao(0..2)` inventariados, mas a associação de cada texto/ação à semântica do estado global ainda deve ser validada no caller e nos consumidores de `DAT_0040E024`.

### `cmdImprimir` — `FUN_0040D530`

O handler chama o slot `+0x2B8` do objeto de controle recebido, verifica o HRESULT e encerra a rotina. O pseudocódigo disponível não expõe argumentos explícitos nem identifica o método. Portanto, registra-se somente a chamada indireta e o tratamento de falha.

### `Form_Load` — `FUN_0040D5C0`

A leitura anterior de AC-R53 ganha contexto adicional: o handler converte os literais `WIN.INI`, `MAPI` e `MAIL` para ANSI e chama `FUN_00404E38`; depois usa o resultado numa chamada pelo slot `+0x8C` de um objeto obtido do controle pelo slot `+0x304`. Compara ainda uma string/estrutura iniciada em `004046B8` com um valor do controle e, se iguais, executa duas chamadas adicionais pelos slots `+0x8C` e `+0x174`.

**Conclusão limitada:** o Load de `frmVBGuard` consulta configuração WIN.INI sob a seção MAPI e chave MAIL, e usa o resultado em operações sobre objetos obtidos do controle. A função wrapper `FUN_00404E38` e os métodos COM continuam sem identidade conclusiva.

### Estado e próxima etapa

| Handler | Evidência estática alcançada | Pendente |
|---|---|---|
| `cmdEmail` | preparação de strings SMTP, conversão de registro ANSI/Unicode, chamada a helper | contrato de helper/ordinal e efeito externo |
| `cmdAcao(0..2)` | mapeamento de valores curtos para `DAT_0040E024`: 3, 5, 4 | consumidores do estado e semântica de cada ação |
| `cmdImprimir` | chamada indireta no slot `+0x2B8`, HRESULT | identidade e parâmetros do método |
| `Form_Load` | leitura WIN.INI / MAPI / MAIL e chamadas indiretas | wrapper de API, propriedades e métodos exatos |

**AC-R57: HANDLER_BODIES_PARTIALLY_CLASSIFIED; COM_CONTRACTS_UNRESOLVED.** Próximo readback: rastrear os consumidores de `DAT_0040E024`, os dados globais usados por `FUN_0040C730`, o helper `FUN_00405088`, o wrapper `FUN_00404E38` e as strings/constantes usadas no Load. Não executar o PE, não ativar COM e não inferir nomes de métodos pelos offsets.


### AC-R57 — resolução dos dois wrappers de chamada dinâmica

A inspeção dos dossiês de função no mesmo artefato resolveu parcialmente os helpers usados pelos handlers:

- `FUN_00405088` verifica o ponteiro global `DAT_0040E438`. Se nulo, chama `DllFunctionCall(&PTR_s_MAPI32_DLL_00405070)`, executa o endereço de função retornado por chamada indireta e retorna; se não nulo, executa diretamente o ponteiro global. A referência `PTR_s_MAPI32_DLL_00405070` aponta para o módulo `MAPI32.DLL`. O nome da função exportada/dinâmica não foi recuperado, portanto não se afirma qual operação MAPI é chamada.
- `FUN_00404E38` tem a mesma forma de wrapper, usando `DllFunctionCall(&PTR_s_kernel32_00404E20)` quando `DAT_0040E3D8` é nulo e, depois, executando o ponteiro de função resolvido. A referência identifica o módulo `kernel32`, mas não a API específica.
- `FUN_00405088` é chamado pelo handler `FUN_0040C730` no fluxo que prepara o registro associado ao texto `SMTP:`; assim, a dependência MAPI32 está confirmada no caminho de `cmdEmail`, mas o efeito final continua sem prova.
- `FUN_00404E38` é chamado por `FUN_0040D5C0` após conversão dos literais `WIN.INI`, `MAPI` e `MAIL`; a API de kernel32 efetivamente invocada não foi identificada.

O readback não permite converter esses módulos em nomes de APIs por suposição. O nome do DLL é evidência de dependência; o alvo dinâmico ainda precisa ser recuperado a partir dos argumentos/retorno de `DllFunctionCall`, do conteúdo das estruturas `PTR_s_*` e do fluxo de inicialização dos ponteiros globais.

### AC-R57 — complemento de classificação

| Elemento | Evidência confirmada | Limite |
|---|---|---|
| `FUN_00405088` | wrapper de resolução dinâmica associado a `MAPI32.DLL` | export/função chamada desconhecida |
| `FUN_00404E38` | wrapper de resolução dinâmica associado a `kernel32` | API chamada desconhecida |
| `cmdEmail` | chama wrapper MAPI32 no fluxo de preparação SMTP | envio de e-mail não demonstrado |
| `Form_Load` de `frmVBGuard` | chama wrapper kernel32 depois de preparar WIN.INI/MAPI/MAIL | leitura efetiva e API específica dependem do alvo dinâmico |


## AC-R58 — leitura dos estados de ação e descritores MAPI/kernel32

O workflow oficial Ghidra 12.2 [run 50467331644](https://github.com/alexoaraujo/sorteio/actions/runs/50467331644) terminou com sucesso. Job `ghidra-analysis`, incluindo as etapas AC-R48 a AC-R58, captura de dossiês e upload de evidências: todas concluídas. Artefato ID `17302060667`, ZIP SHA-256 `130021f004895799057693c04d92b939163ffd70582eddd7cfcbe327c679ff09`. O `source-sha256.txt` confirma novamente o SHA-256 original do PE: `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`.

### 1. Estado `DAT_0040E024`

O readback de xrefs confirma três escritas em `FUN_0040D200` e uma leitura em `FUN_0040B5D0`. O pseudocódigo de `FUN_0040D200` esclarece o mapeamento sem depender da ordem das linhas TSV:

| Valor recebido em `*param_2` | Valor gravado em `DAT_0040E024` |
|---:|---:|
| 0 | 3 |
| 1 | 5 |
| 2 | 4 |

A leitura única exportada ocorre em `0040C060`, dentro de `FUN_0040B5D0`: o DWORD global é copiado para uma variável local antes da montagem final do texto de diagnóstico. Isso estabelece que o estado selecionado por `cmdAcao(0..2)` é consumido pelo caminho compartilhado do relatório/erro. Não determina, por si só, a semântica de negócio dos códigos 3, 5 e 4, nem prova que sejam códigos de saída do processo.

### 2. Descritor associado a MAPI32

Os bytes brutos a partir de `00405070` contêm strings ASCII legíveis, incluindo `MAPISaveMail` e `MAPIAddress`. O xref de `FUN_00405088` mostra que o wrapper lê `DAT_0040E438`; se nulo, passa `00405070` a `DllFunctionCall` e executa indiretamente o endereço retornado. O handler `FUN_0040C730` chama esse wrapper em `0040CAF4`, no fluxo que prepara/converte dados com prefixo `SMTP:`.

Os nomes `MAPISaveMail` e `MAPIAddress` são, portanto, identificadores presentes no bloco de descritores associado ao wrapper. O readback não prova qual deles é efetivamente resolvido/executado em cada chamada, nem que o handler conclua envio de mensagem. O nome do módulo `MAPI32.DLL` aparece no bloco separado em `00404E20`, não no texto literal em `00405070`.

### 3. Descritor associado a kernel32 / perfil MAPI

O bloco a partir de `00404E20` contém as strings `MAPI32.DLL`, `MAPILogon` e `MAPILogoff`. O wrapper `FUN_00404E38` lê `DAT_0040E3D8`; se nulo, passa `00404E20` a `DllFunctionCall` e executa o ponteiro retornado. O único caller direto identificado neste readback é `FUN_0040D5C0`, em `0040D644`, após preparar os literais `WIN.INI`, `MAPI` e `MAIL`.

A presença de `MAPI32.DLL`, `MAPILogon` e `MAPILogoff` no descritor associado ao wrapper é evidência mais específica que a classificação anterior como simples dependência de kernel32. Entretanto, não se deve afirmar que `FUN_00404E38` chama uma API de kernel32: a leitura R58 demonstra que o bloco contém o nome do módulo MAPI32 e os nomes de funções MAPI, enquanto a mecânica interna de `DllFunctionCall` e a interpretação completa do descritor ainda precisam ser analisadas. A descrição anterior de `FUN_00404E38` como wrapper de kernel32 fica, portanto, **rebaixada/corrigida**: a associação de módulo/API não está resolvida e o bloco observado aponta para MAPI32.

### 4. Globais e limites de interpretação

- `DAT_0040E438`, `DAT_0040E3D8`, `DAT_0040E3CC` e `DAT_0040E054` aparecem zerados no snapshot inicial do PE, em `.data`; isso não informa o valor depois da inicialização.
- `004046B8` contém uma região de strings UTF-16LE, incluindo `CRIPTO`, `CCLSW`, `optLoto_Click` e `optLotoMania_Click`. O endereço-base permanece indefinido e é usado por diversas funções; não se declara que a região seja uma estrutura ou enumeração sem recuperar seu formato e todos os consumidores.
- O script exporta referências de dados e janelas de instruções. Janelas que atravessam limites de função/dados não devem ser tratadas como desassemblagem executável; a conclusão usa os xrefs e pseudocódigos de funções confirmadas.

### Estado após AC-R58

| Questão | Estado |
|---|---|
| Workflow AC-R58 e artefato | **Concluídos; job success** |
| Integridade SHA-256 do PE original | **Confirmada** |
| Escritas de `DAT_0040E024` | **3 escritas, valores 3/5/4 confirmados** |
| Consumidor de `DAT_0040E024` | **Uma leitura em FUN_0040B5D0; entra no caminho do relatório** |
| Strings `MAPISaveMail` e `MAPIAddress` | **Presentes no bloco de descritor 00405070** |
| Strings `MAPI32.DLL`, `MAPILogon`, `MAPILogoff` | **Presentes no bloco de descritor 00404E20** |
| API efetivamente resolvida por cada chamada dinâmica | **Pendente; requer leitura de DllFunctionCall e dos descritores** |
| Semântica de negócio dos códigos 3/5/4 | **Pendente** |

**AC-R58: ACTION_STATE_CONSUMER_IDENTIFIED; MAPI_DESCRIPTOR_STRINGS_RECOVERED; DYNAMIC_TARGET_RESOLUTION_PENDING.**

Próximo marco recomendado: AC-R59 — analisar o helper de runtime `DllFunctionCall` (call target `00401B40`/rotinas relacionadas), a estrutura dos descritores em `00405070` e `00404E20`, e o caminho de inicialização dos globais `DAT_0040E438`/`DAT_0040E3D8`. Em paralelo, identificar onde o valor local lido de `DAT_0040E024` é incorporado ao relatório e qual método/handler o consome. Não atribuir uma API dinâmica sem evidência de resolução/uso do ponteiro.


## AC-R59 — resolução dinâmica e descritores MAPI

Workflow oficial Ghidra 12.2 [run 50469332835](https://github.com/alexoaraujo/sorteio/actions/runs/50469332835): job `ghidra-analysis` concluído com sucesso, incluindo AC-R59, captura dos dossiês e upload. Artefato ID `17302182295`; SHA-256 do ZIP `879b41ef6501a7ea2843506c352f7249eb196aac0197b0b69546ff972552ab40`. O arquivo `source-sha256.txt` confirma o SHA-256 original de `AlteraConfig.exe`: `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`.

### 1. Identificação de `DllFunctionCall`

O parser de imports PE confirma `DllFunctionCall` como import nomeado de `MSVBVM60.DLL`, IAT VA `0x004010D8`. A sequência de thunks em `00401B40` começa com `FF 25 D8 10 40 00`, isto é, `JMP dword ptr [0x004010D8]`. Portanto, `00401B40` não é uma implementação local de resolver: é um thunk de importação para o runtime VB6 `DllFunctionCall`.

Os wrappers `FUN_00405088` e `FUN_00404E38` carregam seus descritores, chamam esse thunk e transferem o controle para o endereço retornado. O ponteiro retornado é armazenado nos globais de cache `DAT_0040E438` e `DAT_0040E3D8`, respectivamente, conforme os caminhos de inicialização/uso identificados no código. Assim, a resolução de função é delegada ao runtime VB6; não há implementação local de `GetProcAddress` demonstrada neste binário.

### 2. Conteúdo dos descritores

A leitura byte a byte e a extração de strings dos blocos identificam:

- Descritor em `00404E20`: contém o nome de módulo `MAPI32.DLL` em `00404E58`, e nomes `MAPILogon` em `00404E68`, `MAPILogoff` em `00404EAC` e `MAPIReadMail` em `00404EF0`.
- Descritor em `00405070`: contém referências ao mesmo literal de módulo `00404E58` (`MAPI32.DLL`) e nomes `MAPISaveMail` em `004050A8`, `MAPIAddress` em `004050F0`, `MAPIGetAddress` em `00405138`; a sequência continua além dos 256 bytes exportados nessa janela.
- `FUN_00404E38` passa `00404E20` ao import `DllFunctionCall` e é chamado por `FUN_0040D5C0` em `0040D644`.
- `FUN_00405088` passa `00405070` ao mesmo import e é chamado por `FUN_0040C730` em `0040CAF4`.

Isso resolve a divergência anterior: **os dois descritores observados apontam para MAPI32.DLL**, inclusive o descritor usado pelo caminho anteriormente descrito de forma imprecisa como kernel32. Não há evidência, nesses descritores, de que `FUN_00404E38` seja uma chamada a API de kernel32. A presença dos nomes no descritor identifica as funções que o runtime recebe para resolução; a execução efetiva de cada uma em cada caminho depende da condição de uso do ponteiro retornado e não deve ser confundida com confirmação de uma sessão MAPI ou envio/recebimento bem-sucedido.

### 3. Estado dos caches e chamadas

- `DAT_0040E438`: lido por `FUN_00405088`; snapshot inicial zero. O wrapper usa o descritor `00405070` quando não há ponteiro em cache.
- `DAT_0040E3D8`: lido por `FUN_00404E38`; snapshot inicial zero. O wrapper usa o descritor `00404E20` quando não há ponteiro em cache.
- Os descritores apontam para o literal compartilhado `MAPI32.DLL`; não se atribui uma função MAPI única ao wrapper sem considerar qual entrada do descritor é selecionada pelo runtime.
- O bloco de nomes exportado pelo R59 em `resolver-descriptor-strings.tsv` ficou apenas com cabeçalho, pois os endereços estão em regiões tipadas como código/dados mistos. Os nomes acima foram confirmados por extração ASCII dos bytes brutos preservados em `resolver-descriptor-data.tsv`, sem forçar tipagem Ghidra.

### Estado após AC-R59

| Questão | Estado |
|---|---|
| Identidade de `DllFunctionCall` | **Import de MSVBVM60.DLL, IAT 004010D8, confirmado** |
| `00401B40` | **Thunk para o import DllFunctionCall, confirmado** |
| DLL nos descritores 00404E20 e 00405070 | **MAPI32.DLL, confirmado** |
| Nomes no descritor 00404E20 | **MAPILogon, MAPILogoff, MAPIReadMail** |
| Nomes no descritor 00405070 | **MAPISaveMail, MAPIAddress, MAPIGetAddress; bloco continua** |
| Mecanismo de resolução | **Delegado a DllFunctionCall do runtime VB6** |
| Sucesso de login, leitura, gravação ou envio MAPI em runtime | **Não testado; não inferido** |

**AC-R59: VB6_DLLFUNCTIONCALL_IMPORT_IDENTIFIED; BOTH_DESCRIPTORS_MAPI32_CONFIRMED; DYNAMIC_API_RUNTIME_RESOLUTION_DELEGATED.**

Próximo marco: AC-R60 — percorrer os descritores completos e mapear cada cache/retorno para seus callsites, verificando se a sequência de registros representa uma lista de funções alternativas ou entradas independentes; em paralelo, rastrear o valor de `DAT_0040E024` dentro do relatório e seus efeitos posteriores. A semântica MAPI em runtime permanece fora do escopo estático.


## AC-R60 — janelas completas dos descritores MAPI e fluxo de estado (run 50476510857)

O workflow [50476510857](https://github.com/alexoaraujo/sorteio/actions/runs/50476510857) terminou com sucesso. O artefato `rea-alteraconfig-ghidra-50476510857-1`, ID `17306020200`, tem 1.014.041 bytes e SHA-256 `06a45168b8376330820db2ccdcb7e9226ac297443179d203c2c5d32b0ef315c6`. O arquivo `source-sha256.txt` confirma que o alvo analisado mantém SHA-256 `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`. O marcador R60 registra análise estática, sem execução, ativação COM ou modificação do PE.

### Conteúdo ampliado dos descritores

O dump integral de `00404E20` (0x180 bytes) e `00405070` (0x220 bytes) permite ler os nomes ASCII completos, além dos já identificados em R59.

| Região | Nomes de função visíveis no bloco |
|---|---|
| `00404E20` | `MAPILogon`, `MAPILogoff`, `MAPIReadMail`, `MAPIGetReadMail`, `MAPIFindNext` |
| `00405070` | `MAPISaveMail`, `MAPIAddress`, `MAPIGetAddress`, `MAPIDetails`, `MAPIResolveName` |

Os registros contêm campos binários e ponteiros entre os nomes; R60 não define formalmente o layout completo nem associa cada campo a uma estrutura C específica. As strings adjacentes `SetProgrammerData` e `ErrDetails` também aparecem no fim da segunda janela, mas não são classificadas como exports MAPI nem como métodos COM sem rastreamento adicional. O módulo literal `MAPI32.DLL` aparece na primeira região e é referenciado pelo segundo bloco conforme já estabelecido em R59.

**Limite:** nomes armazenados em descritores entregues a `DllFunctionCall` identificam APIs solicitadas ao resolvedor dinâmico; não provam que tenham sido resolvidas com sucesso nem que operações de login, leitura, gravação, endereço ou envio tenham ocorrido.

### Fluxo de DAT_0040E024

R60 confirma três escritas em `FUN_0040D200`, associadas aos valores do parâmetro de evento `cmdAcao`:

| Índice do controle | Valor gravado |
|---:|---:|
| 0 | 3 |
| 1 | 5 |
| 2 | 4 |

A única leitura direta exportada para `DAT_0040E024` está em `0040C060`, dentro de `FUN_0040B5D0`. A instrução seguinte copia o valor para a variável local `[EBP-0x28]`; o fluxo então entra no bloco de limpeza/continuação em `0040C130). O valor faz parte da preparação local da rotina compartilhada de diagnóstico já identificada em R55. Não há evidência suficiente para renomeá-lo como código de saída, resultado de operação, status de MAPI ou enumeração de negócio. Os valores 3, 5 e 4 permanecem códigos observados, sem semântica atribuída.

### Validação e limites do artefato

- Todas as etapas do workflow, incluindo AC-R60, captura dos dossiês e upload, terminaram com sucesso.
- O hash do ZIP coincide com o digest publicado pelo artefato no GitHub.
- O hash do PE coincide com o valor de referência.
- O dump de instruções de `FUN_0040B5D0` está restrito ao corpo da função e à faixa solicitada; a leitura de `DAT_0040E024` está alinhada ao endereço de instrução `0040C060`.
- Um alvo auxiliar de xref no script foi calculado como `0040B5D0 + 0x490 = 0040BA60`, sem relação demonstrada com o fluxo de estado. Não foi usado para sustentar nenhuma conclusão R60; deve ser substituído pelo endereço da leitura `0040C060` ou removido em uma revisão do script.

### Estado após AC-R60

| Questão | Estado |
|---|---|
| Workflow Ghidra e artefato R60 | **Concluídos e verificados** |
| SHA-256 original do AlteraConfig.exe | **Preservado** |
| Nomes MAPI nas duas janelas completas | **10 nomes legíveis confirmados** |
| Layout formal dos descritores e significado de cada campo | **Pendente** |
| Resolução dinâmica bem-sucedida/execução das APIs MAPI | **Não demonstrada** |
| Escritas 3/5/4 e leitura em `0040C060` de `DAT_0040E024` | **Confirmadas** |
| Semântica funcional dos valores 3/5/4 | **Pendente** |

Próxima etapa recomendada: AC-R61 deve corrigir o alvo auxiliar de xref para `0040C060` e fazer uma leitura focada, byte a byte, dos registros dos dois descritores, delimitando os campos por offsets e xrefs sem presumir estrutura externa. Em paralelo, pode rastrear a variável local `[EBP-0x28]` até seu uso efetivo no restante de `FUN_0040B5D0`, sem atribuir semântica antes de identificar todos os consumidores.


## AC-R61 — corpo integral de FUN_0040B5D0, xrefs de descritores e dossiês

O workflow [50484253447](https://github.com/alexoaraujo/sorteio/actions/runs/50484253447) concluiu com sucesso. Artefato ID `17308745972`, digest SHA-256 publicado e verificado: `bb9ba109af90277332361a0cd47c2d970d9e42e0301d0ae29faca4386f617ed2`. O ZIP contém o dump integral de instruções de `FUN_0040B5D0`, os xrefs de `DAT_0040E024`, os xrefs dos nomes dos descritores e nove dossiês de função; `dossier-failures.txt` registra zero falhas. `source-sha256.txt` confirma novamente o SHA-256 de referência do PE original: `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`.

### Strings e endereços

A leitura bruta AC-R60 permite corrigir o último endereço de string do segundo descritor: `MAPIResolveName` tem seu campo de comprimento em `004051C8` e seus bytes textuais começam em **004051CC**; `004051D0` cai dentro do texto. Os inícios observados dos nomes MAPI são:

| Descritor | Endereço | String |
|---|---:|---|
| `00404E20` | `00404E68` | `MAPILogon` |
| | `00404EAC` | `MAPILogoff` |
| | `00404EF0` | `MAPIReadMail` |
| | `00404F38` | `MAPIGetReadMail` |
| | `00404F84` | `MAPIFindNext` |
| `00405070` | `004050A8` | `MAPISaveMail` |
| | `004050F0` | `MAPIAddress` |
| | `00405138` | `MAPIGetAddress` |
| | `00405180` | `MAPIDetails` |
| | `004051CC` | `MAPIResolveName` |

O export R61 inicial não consultava o início efetivo da string `MAPIResolveName`. A leitura do dump R60 separa o DWORD de comprimento em `004051C8` dos bytes textuais em `004051CC`. O script `ACReadback61.java` foi ajustado para consultar `004051CC`; a execução anterior em [50484936240](https://github.com/alexoaraujo/sorteio/actions/runs/50484936240) havia sido iniciada com alvo incorreto e não valida o endereço textual. A validação automatizada final permanece pendente até o novo artefato.

### Fluxo de DAT_0040E024 dentro de FUN_0040B5D0

O corpo integral confirma a leitura em `0040C060` e a cópia do valor para `[EBP-0x28]` em `0040C066`. O bloco segue para `0040C130`, executa limpeza local e retorna em `0040C139`. Não há outra leitura de `[EBP-0x28]` no corpo exportado. Assim, a evidência sustenta somente a cópia local antes do epílogo/limpeza; não sustenta dizer que o valor 3/5/4 é consumido por uma decisão de negócio, status MAPI ou código de saída. A semântica continua não atribuída.

### Dossiês e limites

Os nove dossiês solicitados para `004071F0`, `0040AB30`, `0040AE30`, `0040A5B0`, `00408BA0`, `0040B130`, `0040C730`, `0040D200` e `0040D530` foram capturados sem falha. A captura é evidência estática suplementar; não equivale a validação dinâmica nem altera as conclusões sobre COM/MAPI.

**AC-R61 parcial: FULL_FUNCTION_EXPORT_CONFIRMED; NINE_FUNCTION_DOSSIERS_CAPTURED; FINAL_MAPI_STRING_START_CORRECTED_TO_004051C8; AUTOMATED_RECHECK_PENDING.**


### Correção de fronteira do registro MAPIResolveName

A revisão byte a byte do dump R60 mostrou que o DWORD de comprimento `0x11` ocupa `004051C8–004051CB`; o byte inicial do campo textual `BMAPIResolveName` está em `004051CC`. O endereço `004051D0` fica quatro bytes dentro do campo textual. O alvo do script AC-R61 foi corrigido para `004051CC`. O campo textual inclui o prefixo literal `B` no bloco bruto; não se remove nem se interpreta esse prefixo sem evidência adicional sobre o formato do descritor.

**Status da correção:** fonte e gatilho do workflow atualizados; nova execução automatizada pendente.


### AC-R61-B — revisão do endereço textual e estado de CI

A validação manual do dump R60 confirma que os dez inícios de texto MAPI (incluindo o prefixo binário/textual `B` quando presente) são `00404E68`, `00404EAC`, `00404EF0`, `00404F38`, `00404F84`, `004050A8`, `004050F0`, `00405138`, `00405180` e **`004051CC`**. Para `MAPIResolveName`, o DWORD `0x11` está em `004051C8–004051CB`; os bytes `BMAPIResolveName` começam em `004051CC`.

O código-fonte do script agora consulta `004051CC`. A tentativa de reexecução do workflow [50485546513](https://github.com/alexoaraujo/sorteio/actions/runs/50485546513) foi solicitada, mas a tentativa 2 terminou em falha sem disponibilizar logs de etapas (o endpoint de logs retornou 404). Não atribuo essa falha ao código Java nem declaro o xref validado por CI. A leitura byte a byte do artefato R60 sustenta o endereço textual; a confirmação automatizada permanece pendente de uma execução com logs/artefato acessíveis.

**AC-R61-B: STRING_BOUNDARY_CONFIRMED_FROM_RAW_BYTES; SCRIPT_TARGET_004051CC; CI_RECHECK_UNVERIFIED.**


## AC-R62 — normalização dos campos de comprimento e texto dos descritores

A partir dos bytes brutos AC-R60, foi possível separar com segurança o DWORD de comprimento do campo textual. Os comprimentos incluem o byte NUL final. A tabela registra o conteúdo literal observado, inclusive o prefixo `B` presente em nove dos dez nomes; não atribui significado a esse prefixo.

| Bloco | Campo de comprimento (DWORD) | Valor | Início dos bytes textuais | Conteúdo ASCII bruto |
|---|---:|---:|---:|---|
| `00404E20` | `00404E54` | `0x0B` | `00404E58` | `MAPI32.DLL` + NUL |
| | `00404E64` | `0x0A` | `00404E68` | `MAPILogon` + NUL |
| | `00404EA8` | `0x0B` | `00404EAC` | `MAPILogoff` + NUL |
| | `00404EEC` | `0x0E` | `00404EF0` | `BMAPIReadMail` + NUL |
| | `00404F34` | `0x11` | `00404F38` | `BMAPIGetReadMail` + NUL |
| | `00404F80` | `0x0E` | `00404F84` | `BMAPIFindNext` + NUL |
| `00405070` | `004050A4` | `0x0E` | `004050A8` | `BMAPISaveMail` + NUL |
| | `004050EC` | `0x0D` | `004050F0` | `BMAPIAddress` + NUL |
| | `00405134` | `0x10` | `00405138` | `BMAPIGetAddress` + NUL |
| | `0040517C` | `0x0D` | `00405180` | `BMAPIDetails` + NUL |
| | `004051C8` | `0x11` | `004051CC` | `BMAPIResolveName` + NUL |

O endereço de comprimento e o endereço do texto são campos distintos. Em particular, `004051C8` não é um endereço de string: contém o comprimento `0x11`; o texto começa em `004051CC`. A mesma separação foi aplicada às demais entradas. Os bytes mostram que os nomes de API no bloco começam com `B` em nove entradas, enquanto `MAPILogon` e `MAPILogoff` não apresentam esse byte inicial. Isso é apenas uma observação literal, não uma interpretação de convenção de chamada ou tipo de argumento.

**AC-R62 parcial: STRING_LENGTH_FIELDS_AND_TEXT_STARTS_MAPPED; DESCRIPTOR_RECORD_SEMANTICS_UNRESOLVED.**

Permanecem pendentes: delimitação formal de cada registro, identificação dos campos binários por seus consumidores e correlação de cada entrada com o ponteiro de função retornado por `DllFunctionCall`. Não atribuir layout C, protótipo ou execução MAPI a partir da tabela isolada.


### Estado final da revalidação CI AC-R61-B

A execução base [50484253447](https://github.com/alexoaraujo/sorteio/actions/runs/50484253447) permanece **success** para a exportação integral, nove dossiês e upload. Ela antecede a correção final do endereço textual. A execução posterior [50484936240](https://github.com/alexoaraujo/sorteio/actions/runs/50484936240) também concluiu com sucesso, mas foi disparada quando o script ainda consultava `004051C8` (campo de comprimento), portanto não serve como validação do xref de `004051CC`.

As tentativas [50485546513](https://github.com/alexoaraujo/sorteio/actions/runs/50485546513) e [50485621936](https://github.com/alexoaraujo/sorteio/actions/runs/50485621936) foram reexecutadas, mas voltaram a encerrar em falha sem lista de etapas nem logs acessíveis pelo conector (HTTP 404 ao buscar os logs). Não há evidência para atribuir a falha ao código do script, ao Ghidra ou à infraestrutura; tampouco há artefato para conferir o xref. O endereço `004051CC` está confirmado pelo dump bruto, e o script no branch aponta para esse endereço, mas a validação automatizada continua **não verificada**.

**CI status:** BASE_R61_SUCCESS; CORRECTED_TARGET_SOURCE_COMMITTED; FOLLOW-UP_RUNS_FAILED_WITHOUT_DIAGNOSTIC_LOGS; NO_CLAIM_OF_AUTOMATED_XREF_VALIDATION.


## AC-R63 — dossiês das rotinas de frmVBGuard e chamadas indiretas

Os dossiês de função do artefato R61 foram examinados após o upload.

### `FUN_0040C730` — caminho de cmdEmail

O dossiê Ghidra confirma três intervalos de corpo: `0040C730–0040CBF1`, `0040CD72–0040CD7E` e `0040CDFD–0040CE52` (1.317 bytes de corpo). A rotina:

- obtém referências de objeto através de `DAT_0040E3CC` e usa slots indiretos `+0x14` e `+0x58`;
- chama `Ordinal_527`, ainda sem identidade/semântica atribuída;
- lê controles via slots `+0x314` e `+0x30C`, com chamadas subsequentes ao slot `+0xA0`;
- compõe texto que inclui o literal `SMTP:`;
- converte estruturas entre Unicode e ANSI por `__vbaRecUniToAnsi` e `__vbaRecAnsiToUni`;
- chama `FUN_00405088`, o wrapper que passa o descritor `00405070` a `DllFunctionCall`;
- se o retorno local de `FUN_00405088` for zero, entra em ramo com `Ordinal_595` e Variants preparados com `0x80020004`.

O dossiê também marca sete chamadas indiretas sem destino resolvido pelo ReferenceManager. O fluxo confirma a dependência do wrapper dinâmico, não a resolução bem-sucedida de uma API MAPI nem o envio de mensagem. O literal `SMTP:` e a preparação de dados não são prova de transmissão.

### `FUN_0040D530` — caminho de cmdImprimir

O corpo é contíguo, `0040D530–0040D5B6`, 135 bytes. A rotina executa uma chamada indireta no slot `+0x2B8` do objeto de controle; em seguida, testa o HRESULT e chama `__vbaHresultCheckObj` em caso negativo. O dossiê não identifica o nome do método nem um destino externo resolvido. Portanto, a descrição permanece “chamada indireta de slot +0x2B8”, sem afirmar que imprimiu ou que invocou um subsistema específico.

### `FUN_0040D200` — ação cmdAcao

O dossiê confirma as escritas condicionais 3/5/4 a partir do índice 0/1/2 e a chamada de slot `+0x704` do controle, seguida de obtenção/associação de objeto `DAT_0040E3CC` e chamada do slot `+0x10`, com checagem de HRESULT. Isso não dá semântica de negócio aos códigos nem confirma operação externa.

**AC-R63 parcial: CMD_EMAIL_DYNAMIC_WRAPPER_CALL_CONFIRMED; CMD_PRINT_SLOT_02B8_CONFIRMED; CMDACAO_SLOT_0704_AND_OBJECT_SLOT_0010_CONFIRMED; METHOD_NAMES_AND_RUNTIME_EFFECTS_UNRESOLVED.**



## AC-R64 — mapeamento de consumidores dos descritores e callsites do resolvedor

Foi criado `ACReadback64.java` no commit `89cd16d23cec6969ca9610ad93448151c33bf68c` e integrado ao workflow `REA-AlteraConfig-Ghidra.yml` no commit `96cb0ee3a3192f9817b446b3bd9e202fb4480907`.

### Escopo da coleta

O script exporta três tabelas para análise estática:

- `descriptor-dword-consumers.tsv`: percorre DWORDs little-endian em toda a janela `00404E20/0x180` e `00405070/0x220`, registra os bytes imprimíveis e qualquer referência Ghidra que aponte exatamente para o início de cada DWORD.
- `resolver-entry-xrefs.tsv`: consulta referências exatas para as raízes dos descritores `00404E20` e `00405070`, o thunk de `DllFunctionCall` `00401B40`, sua IAT `004010D8` e os caches `0040E438` e `0040E3D8`.
- `resolver-callers.tsv`: consulta callsites que referenciem as entradas dos wrappers `FUN_00404E38` e `FUN_00405088`, com função proprietária e instrução quando disponíveis.

O workflow valida novamente o SHA-256 de referência do PE antes da execução do script e exige os quatro arquivos de saída. O passo foi inserido após AC-R61 e antes da captura dos dossiês.

### Limites de interpretação

O relatório de xrefs cobre referências reconhecidas pelo Ghidra para os endereços consultados; não é análise de fluxo de dados completa nem prova de ausência de uso quando não houver xref. Os DWORDs são exibidos como bytes e valores brutos, sem classificá-los como ponteiros, comprimentos, flags ou campos de uma estrutura C. O script não executa o PE, não resolve APIs em runtime, não ativa COM e não demonstra sucesso de operação MAPI.

### Estado AC-R64

**SOURCE_COMMITTED; WORKFLOW_INTEGRATED; CI_RESULT_PENDING.** A validação só será considerada concluída após inspeção do job, artefato e hash do PE no novo run.


### Revalidação CI AC-R64 — resultado observado

O workflow foi disparado pelo commit de integração `96cb0ee3a3192f9817b446b3bd9e202fb4480907`, execução [50494880002](https://github.com/alexoaraujo/sorteio/actions/runs/50494880002). O estado retornado pela API foi `completed / failure`. A consulta de jobs retornou somente o job `ghidra-analysis`, também com conclusão `failure`, sem etapas, URL de logs ou artefatos disponíveis. Não há evidência para atribuir a falha ao novo script, à instalação do Ghidra, ao ambiente do runner ou a outro passo.

Por isso, AC-R64 permanece **SOURCE_COMMITTED; WORKFLOW_INTEGRATED; RUN_FAILED_WITHOUT_DIAGNOSTIC_LOGS; OUTPUT_NOT_VERIFIED**. Nenhum resultado de xref/consumidor é declarado. O script e o workflow permanecem no branch para uma execução futura com logs acessíveis. Não foi feita reexecução cega em sequência, para evitar gerar novas tentativas sem diagnóstico.



## AC-R65 — rastreamento instrucional dos wrappers DllFunctionCall

Foi criado `ACReadback65.java` no commit `a5851de4d3df0fbd1d542abbff69131485893cbf` e integrado ao workflow no commit `e83eee97da9859b4771c52df9be56844ebd65d91`.

### Coleta prevista

O script exporta o desassemblado integral, instrução por instrução, e as referências de saída das rotinas:

- `FUN_00404E38` — wrapper associado ao descritor em `00404E20`;
- `FUN_00405088` — wrapper associado ao descritor em `00405070`;
- `FUN_0040D5C0` — caller de Form_Load já identificado;
- `FUN_0040C730` — caller do caminho cmdEmail já identificado.

Também coleta xrefs exatos para o thunk `00401B40`, IAT `004010D8`, caches `0040E3D8` e `0040E438`, e raízes dos descritores `00404E20` e `00405070`. A exportação mantém o endereço e a instrução original para permitir revisão dos argumentos, condições de cache, indireção e transferência de controle sem atribuir protótipos que não estejam demonstrados.

### Limites

A coleta é desassemblado e xrefs reconhecidos pelo Ghidra; não é execução simbólica nem prova de proveniência completa do ponteiro retornado. A existência de um cache ou de uma chamada indireta não confirma que o runtime resolveu uma API, que a DLL foi carregada ou que uma operação MAPI ocorreu. Nomes de APIs e significado de parâmetros permanecem limitados aos bytes e instruções observados.

### Estado AC-R65

**SOURCE_COMMITTED; WORKFLOW_INTEGRATED; CI_RESULT_PENDING.** A validação exige job concluído, quatro saídas não vazias, artefato acessível e conferência do SHA-256 do PE original.



### Resultado da execução CI AC-R65

A execução [50495573060](https://github.com/alexoaraujo/sorteio/actions/runs/50495573060), disparada pelo commit de integração `e83eee97da9859b4771c52df9be56844ebd65d91`, terminou em `completed / failure`. A consulta de jobs retornou `ghidra-analysis / failure`, sem etapas, logs ou artefatos acessíveis. Não é possível localizar a etapa causadora nem concluir se o script chegou a ser compilado/executado.

**AC-R65 status:** SOURCE_COMMITTED; WORKFLOW_INTEGRATED; RUN_FAILED_WITHOUT_DIAGNOSTIC_LOGS; OUTPUT_NOT_VERIFIED. Não foram inferidos resultados do rastreamento instrucional.

### Consolidação de CI AC-R64/AC-R65

As execuções principais [AC-R64 50494880002](https://github.com/alexoaraujo/sorteio/actions/runs/50494880002) e [AC-R65 50495573060](https://github.com/alexoaraujo/sorteio/actions/runs/50495573060) falharam no estado do job, mas ambas não expõem etapas nem logs pelo conector. A indisponibilidade de logs impede diagnóstico causal. A falha de workflow não deve ser apresentada como erro confirmado dos scripts Java, nem como falha específica do Ghidra.

Antes de qualquer nova rodada de commits/execuções, a recuperação da observabilidade do Actions é dependência: obter logs de job por interface do GitHub ou restaurar acesso a logs/artefatos. Até lá, os marcos R64 e R65 permanecem apenas preparados no repositório, sem dados de saída validados.


## AC-R66 — matriz estática de roteamento MAPI e limites de atribuição

Data: 2026-12-19  
Escopo: reconciliação documental de evidências já verificadas em AC-R53, AC-R57, AC-R59, AC-R60, AC-R63 e AC-R65. Nenhum novo readback foi considerado concluído neste marco.

### Matriz de caminhos observados

| Origem/handler | Função de destino | Wrapper de resolução | Descritor/cache | Evidência nominal disponível | Limite |
|---|---|---|---|---|---|
| `frmVBGuard.Form_Load` | `FUN_0040D5C0` | `FUN_00404E38` | descritor em `00404E20`; cache `DAT_0040E3D8` | strings do bloco incluem `MAPILogon`, `MAPILogoff`, `MAPIReadMail`, `MAPIGetReadMail`, `MAPIFindNext` | não há correlação demonstrada entre cada chamada indireta e um nome específico |
| `frmVBGuard.cmdEmail_Click` | `FUN_0040C730` | `FUN_00405088` | descritor em `00405070`; cache `DAT_0040E438` | strings do bloco incluem `MAPISaveMail`, `MAPIAddress`, `MAPIGetAddress`, `MAPIDetails`, `MAPIResolveName` | não há correlação demonstrada entre cada chamada indireta e um nome específico |
| `frmVBGuard.cmdAcao_Click` | `FUN_0040D200` | não atribuído a esses wrappers | não atribuído | grava 3/5/4 em `DAT_0040E024` conforme índice 0/1/2 e acessa slots indiretos | sem prova de relação com os descritores MAPI |
| `frmVBGuard.cmdImprimir_Click` | `FUN_0040D530` | não atribuído a esses wrappers | não atribuído | chamada indireta pelo slot `+0x2B8` e verificação HRESULT | nome do método e efeito não resolvidos |

### O que está efetivamente confirmado

1. `DllFunctionCall` é importado por nome de `MSVBVM60.DLL`, com IAT em `004010D8`; `00401B40` é um thunk `JMP [004010D8]`.
2. `FUN_00404E38` e `FUN_00405088` consultam seus caches e, no caminho de cache nulo, passam descritores distintos a `DllFunctionCall`, recebendo um endereço de função e transferindo o controle por `JMP EAX`.
3. O bloco de descritor iniciado em `00404E20` contém nomes MAPI associados ao grupo de resolução usado por `FUN_00404E38`; o bloco iniciado em `00405070` contém outro grupo de nomes associado a `FUN_00405088`.
4. `FUN_0040D5C0` chama `FUN_00404E38` com os literais `WIN.INI`, `MAPI` e `MAIL`; o resultado é usado em operações indiretas subsequentes sobre objeto obtido do controle.
5. `FUN_0040C730` chama `FUN_00405088` no fluxo de preparação de dados de e-mail, incluindo conversões ANSI/Unicode e a literal `SMTP:`.
6. AC-R63 preserva as instruções e chamadas indiretas dos handlers, mas vários slots/ordinais continuam sem identidade.

### O que NÃO está confirmado

- Qual nome de API corresponde a cada endereço de função retornado por `DllFunctionCall`.
- Se a resolução dinâmica de qualquer uma dessas APIs teve sucesso em runtime.
- Se houve login MAPI, leitura de mensagem, gravação, resolução de destinatário, envio ou recebimento efetivo de e-mail.
- Se os nomes de API em cada descritor são todos usados por esses dois handlers, ou se o descritor serve a outros caminhos.
- O layout formal dos registros de descritor, os tipos/contratos dos campos e a semântica dos prefixos literais `B` encontrados antes de vários nomes.
- Os nomes de interfaces, métodos COM e significados de offsets de vtable.

### Estado da observabilidade CI (AC-R64/AC-R65)

- AC-R64: run `50494880002`, job `155805354079`, falha; resposta de jobs sem etapas e sem URL de logs.
- AC-R65: run `50495573060`, job `155807472656`, falha; resposta de jobs sem etapas e sem URL de logs.
- Nova tentativa de obter logs de AC-R65 retornou HTTP 404 `BlobNotFound` em 2026-12-19. Isso confirma indisponibilidade do blob de logs consultado, mas não identifica a causa original da falha do job.
- O workflow `.github/workflows/REA-AlteraConfig-Ghidra.yml` está ativo segundo o endpoint de workflows do GitHub. Estar ativo não prova que os jobs executaram os passos de readback.
- Os scripts ACReadback64.java e ACReadback65.java e seus passos de workflow permanecem no branch; os outputs específicos desses marcos não foram validados. Não usar R64/R65 como evidência de xrefs ou disassembly.

### Próxima etapa tecnicamente válida

Restabelecer a observabilidade dos jobs (etapas e logs) antes de reexecutar AC-R64/R65. Depois, usar o disassembly e os xrefs por instrução para correlacionar, se possível, os valores de ponteiro retornados pelo resolver com os consumidores reais. Até essa correlação, manter os nomes MAPI apenas como entradas de descritor, sem mapeamento individual por callsite.

**Status AC-R66:** `STATIC_HANDLER_TO_WRAPPER_AND_DESCRIPTOR_GROUPS_RECONCILED; API_NAME_TO_FUNCTION_POINTER_MAPPING_UNRESOLVED; R64_R65_CI_OUTPUTS_UNVERIFIED`.

O PE original permanece sem execução e sem modificação; SHA-256 de referência: `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`.
