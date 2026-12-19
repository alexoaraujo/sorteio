# REV32-AD — descritores EVENT_SINK, binder e cookies: avanço e limites

**Branch:** `decompiler`  
**Base:** `7a3f992d8d2095252adb739620bf8b3ae46835e2` (importação de VideoBingo)  
**Binários relevantes:** `decompiler/utilitários/AlteraConfig.exe`, `MSVBVM60.DLL` e `VideoBingo.dll`.  
**Preservação:** `modPersistencia.bas` permanece intocado.

## 1. Custódia dos binários e importação

A pasta `LotoMania/Comunicacao/VideoBingo` do repositório `alexoaraujo/gerencial` foi copiada para `decompiler/utilitários` na branch `decompiler` de `alexoaraujo/sorteio`.

- 11 arquivos foram publicados.
- Dez arquivos de runtime/instalação reutilizam blobs já presentes no destino, com SHA de blob idêntico.
- `VideoBingo.dll` foi adicionado como novo blob: `1cdecfe87518871bc9b6af3a2e69cbb0fd637fff`.
- Commit de importação: `7a3f992d8d2095252adb739620bf8b3ae46835e2`.

## 2. Inspeção PE de VideoBingo.dll

Leitura estrutural PE32 feita sobre o conteúdo base64 recuperado do repositório de origem:

| Campo | Valor |
|---|---|
| Máquina | `0x014C` (i386) |
| ImageBase | `0x11000000` |
| Seções | `.text`, `.data`, `.rsrc`, `.reloc` |
| DLL importada | `MSVBVM60.DLL` |
| Exports | `DllCanUnloadNow`, `DllGetClassObject`, `DllRegisterServer`, `DllUnregisterServer` |

A tabela de importações de `VideoBingo.dll` contém nominalmente:
- `EVENT_SINK_QueryInterface`;
- `EVENT_SINK_AddRef`;
- `EVENT_SINK_Release`;
- `DllFunctionCall`.

Strings ASCII/UTF-16 incluem `VideoBingo`, `VideoBingoWW`, `FormatoEmail`, `Class_Initialize` e `EVENT_SINK_*`.

**Interpretação delimitada:** é uma DLL COM/ActiveX x86 compilada para o runtime VB6 e usa os três serviços EVENT_SINK do runtime. Isso fornece um segundo consumidor independente desses exports. Não prova que `VideoBingo.dll` seja carregada por `AlteraConfig.exe`, nem que seus objetos sejam algum dos 35 controles de `frmConfigura`/ `frmVBGuard`. Não transferir callbacks, descritores ou cookies entre esses módulos.

## 3. Descritores consultados por EVENT_SINK_QueryInterface

A leitura anterior de `MSVBVM60.DLL` (REV32-AC) já estabeleceu o seguinte caminho no export `EVENT_SINK_QueryInterface`, VA `0x660C99A5`:

1. Inicializa o ponteiro de saída como nulo.
2. Reconhece diretamente o IID armazenado em `0x66030930` e consulta o mapa interno de interfaces do objeto.
3. Nos demais casos, consulta flags/metadados e compara IIDs adicionais, incluindo estruturas em `0x6601A0F0` e `0x66030710`.
4. Quando permitido, delega QueryInterface à interface subjacente; caso contrário, retorna `E_NOINTERFACE`.
5. O helper `0x660C96CB` recupera o bloco-base; `0x660C9A78` ajusta o ponteiro de interface conforme metadados.
6. A rotina `0x660C9A43` permanece como ponto de investigação para a lista de interfaces/descritores.

**Ainda não resolvido:** formato completo do bloco-base, stride e cardinalidade das entradas, flags por classe, semântica dos campos em `0x6601A0F0` e `0x66030710`, e a correspondência de cada IID privado com cada sink dos controles.

Não atribuir nomes semânticos a GUIDs privados apenas por sua posição ou por igualdade parcial de bytes.

## 4. Associação callback → objeto EVENT_SINK

A evidência estática do executável AlteraConfig permanece:

| Propriedade | Resultado |
|---|---|
| Tabelas de controles | 25 em `frmConfigura` + 10 em `frmVBGuard` |
| Cabeçalho auxiliar | 35 estruturas |
| `aux+0x0C` | thunk `00401D50` → `EVENT_SINK_QueryInterface` |
| `aux+0x10` | thunk `00401D56` → `EVENT_SINK_AddRef` |
| `aux+0x14` | thunk `00401D5C` → `EVENT_SINK_Release` |
| `aux+0x18` não nulos | 6 |
| `aux+0x18` nulos | 29 |

Os seis callbacks estáticos identificados são:

| Formulário | Controle | Thunk | Destino |
|---|---|---:|---:|
| frmConfigura | cmdOk | `00403C38` | `004071F0` |
| frmConfigura | optLoto | `00403C6C` | `0040AB30` |
| frmConfigura | optLotoMania | `00403C79` | `0040AE30` |
| frmVBGuard | cmdAcao | `00402D3E` | `0040D200` |
| frmVBGuard | cmdEmail | `00402D24` | `0040C730` |
| frmVBGuard | cmdImprimir | `00402D65` | `0040D530` |

Os adaptadores corrigem o primeiro argumento da pilha e saltam para o procedimento correspondente. Os outros 29 registros continuam com callback nulo no campo examinado; isso não exclui outros eventos conectados por campos ou caminhos diferentes.

**Binder ainda não identificado:** não foi demonstrado qual rotina do runtime recebe a estrutura auxiliar e o callback, constrói/associa o wrapper EVENT_SINK e conecta o objeto ao publisher do controle. O fato de `VideoBingo.dll` importar os mesmos exports não identifica esse binder.

## 5. Connection points e cookies: separação obrigatória

REV32-AC identificou no runtime uma cadeia completa em `0x6605373D`/`0x66053B59` para `IID_IPropertyNotifySink`:

- `QueryInterface(IConnectionPointContainer)`;
- `FindConnectionPoint(IID_IPropertyNotifySink)`;
- criação de sink de notificação de propriedades;
- `Advise`, com cookie de saída;
- `Unadvise` com o cookie guardado em `[esi+0x7C]`;
- liberação das interfaces adquiridas.

Essa cadeia prova que o runtime implementa connection points, mas **não é prova da conexão dos seis callbacks Click nem dos 35 controles**. O IID é `IPropertyNotifySink`, diferente do IID privado de evento a ser recuperado para os EVENT_SINK.

| Controle | Sink estático | Callback estático | Cookie runtime |
|---|---|---|---|
| 35 controles | cabeçalho IUnknown presente | 6 não nulos / 29 nulos | não observado individualmente |
| 6 callbacks | estrutura + thunk conhecidos | destino conhecido | pendente |
| 29 sem callback em +18 | estrutura conhecida | campo nulo | pendente |

Não é válido atribuir cookies sequenciais, deduzir valores por ordem da tabela ou tratar o cookie de propriedade em `[esi+0x7C]` como cookie de evento.

## 6. Próximos passos verificáveis

1. Recuperar a função completa em `0x660C9A43` e todos os acessos aos descritores em `0x66030930`, `0x6601A0F0` e `0x66030710`.
2. Construir o layout do bloco-base retornado por `0x660C96CB`, com offsets, largura, contagem e xrefs.
3. Seguir referências aos thunks `00401D50/56/5C` dentro do runtime para localizar o consumidor que cria/associa os wrappers.
4. Identificar a rotina de conexão de eventos por IID, separando-a do caminho `IPropertyNotifySink`.
5. Só então correlacionar objeto de sink, controle de origem, cookie retornado por `Advise` e chamada de `Unadvise`; cookies exigem evidência de execução ou prova de armazenamento/recuperação no runtime.
6. Manter os 35 registros no relatório mesmo que só seis tenham callback estático não nulo.

## 7. Estado do marco

| Entrega | Estado |
|---|---|
| Cópia dos 11 arquivos | **Concluída** |
| Inspeção PE/imports de VideoBingo.dll | **Concluída** |
| 35 cabeçalhos EVENT_SINK no AlteraConfig | **Confirmado em REV32-AB** |
| 6 callbacks e destinos | **Confirmado em REV32-AA/AB** |
| Descritores internos de QueryInterface | **Parcial** |
| Binder de callbacks → EVENT_SINK | **Pendente** |
| IID de eventos dos controles | **Pendente** |
| Cookies individuais dos 35 controles | **Pendente** |
| Unadvise dos mesmos sinks | **Pendente** |

**Conclusão:** a nova DLL amplia o conjunto de consumidores VB6 disponíveis para comparação, mas não fecha o binder nem os cookies do AlteraConfig. O próximo ganho técnico depende da recuperação de `0x660C9A43` e do bloco-base do QueryInterface, seguida das referências de chamada dos thunks no runtime. `modPersistencia.bas` não foi alterado.


## 8. Readback aprofundado do disassembly preservado do runtime

Foi recuperado o artefato histórico `recovery-MSVBVM60.DLL-disassembly` (artifact ID `16752856066`), cuja manifestação declara:
- commit de origem `557c9aba00052bf332f10e4eacdc6183f14859e1`;
- SHA-256 do binário `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`;
- alvo `Sorteio/MSVBVM60.DLL`;
- estado de disassembly `complete`.

O SHA-256 coincide com o runtime descrito em REV32-AC. O disassembly foi lido diretamente do artefato; não foi executado o binário.

### 8.1 Contrato direto de EVENT_SINK_QueryInterface

No export `0x660C99A5`, as instruções confirmam:

1. `[ebp+8]` = interface `this`; `[ebp+0x0C]` = IID solicitado; `[ebp+0x10]` = endereço de saída.
2. Zera o endereço de saída.
3. Compara 16 bytes do IID com o GUID em `0x66030930`.
4. Se igual, chama `0x660C9A43` para localizar/criar o wrapper, grava o retorno em `*ppv`, chama o slot `+4` da vtable do wrapper (AddRef) e retorna S_OK; se não houver wrapper, retorna `E_NOINTERFACE`.
5. Caso não seja o IID privado, recupera o descritor por `0x660C96CB` e lê o ponteiro do descritor em `[descritor+4]`.
6. O byte de flags do descritor controla dois caminhos:
   - bit `0x10`: permite ajustar a interface por `0x660C9A78` e delegar QueryInterface à interface subjacente;
   - bit `0x08`: habilita a comparação com o IID `IID_IDispatch` em `0x66030710`.
7. Também compara o IID com `0x6601A0F0` e com o GUID apontado por `[descritor+8]`. Em correspondência, devolve a interface corrente com AddRef; sem correspondência, retorna `E_NOINTERFACE`.

**Identidades de GUID:**
- `0x66030710` = `IID_IDispatch`, bytes `00 04 02 00 00 00 00 00 C0 00 00 00 00 00 00 46`, confirmado.
- `0x66030930` = GUID privado `DF0B3D60-548F-101B-8E65-082B2BD11904`, calculado dos 16 bytes observados. O runtime o usa no ramo especial que produz o wrapper EVENT_SINK; não foi localizado um nome público para esse IID.
- `0x6601A0F0` é o IID-base comparado pelo método. Sua identificação como `IID_IUnknown` é compatível com o contrato COM obrigatório, mas fica classificada como inferência até leitura dos 16 bytes da constante.

### 8.2 Estrutura e ciclo do wrapper criado por 0x660C9A43

A rotina `0x660C9A43` não é apenas uma busca: ela procura o wrapper pelo ponteiro de interface original e cria um se não existir.

Sequência observada:
- `0x660C96D1` obtém o contexto/descritor do runtime a partir do ponteiro de interface;
- `0x660C96B3` recupera a cabeça da lista associada;
- a lista é percorrida comparando `[nó+0x10]` com o ponteiro de interface original;
- em ausência de correspondência, aloca `0x18` bytes e chama `0x660C957F`;
- o construtor grava a vtable `0x6602E920`, guarda o ponteiro de interface original em `+0x10`, guarda contexto/descritor em `+0x14`, zera `+0x0C`, faz AddRef na interface original e insere o wrapper na lista;
- `0x660C96BD` completa a ligação do nó na lista.

Layout mínimo comprovado do wrapper de 0x18 bytes:

| Offset | Conteúdo | Estado |
|---:|---|---|
| `+0x00` | vtable `0x6602E920` | confirmado |
| `+0x04` | elo da lista | confirmado pelo algoritmo de inserção/remoção |
| `+0x08` | elo inverso/próximo da lista | confirmado pelo algoritmo de inserção/remoção |
| `+0x0C` | contador/estado inicializado em zero | papel exato do DWORD não promovido |
| `+0x10` | interface original, chave de busca | confirmado |
| `+0x14` | contexto/descritor associado | confirmado como ponteiro retornado por `0x660C96D1`; sem nome semântico |

O caminho de limpeza `0x660C95C8` remove o wrapper da lista e chama Release na interface original. O método `0x660C965D` decrementa o contador em `+0x0C`; quando chega a zero, chama a limpeza e libera o wrapper.

**Conclusão precisa:** `0x660C9A43` é a fábrica/lookup do adaptador de interface usado pelo ramo especial de `EVENT_SINK_QueryInterface`. Ela associa o wrapper à interface original por identidade de ponteiro. Não é o binder de callback do executável nem um registro de cookies de connection point: o wrapper de 24 bytes não contém campo de cookie identificado.

### 8.3 Descritor direto e tabela genérica de interfaces

No caminho direto de `EVENT_SINK_QueryInterface`, o descritor apontado por `[vtable_descriptor+4]` tem, no mínimo:
- byte `+0x00`: flags; bits `0x10` e `0x08` têm os usos condicionais descritos acima;
- DWORD `+0x04`: valor de ajuste usado por `0x660C9A78`;
- DWORD `+0x08`: ponteiro para IID adicional comparado pelo QueryInterface.

Foi também recuperado o caminho genérico de QueryInterface em `0x660C9B55`. Ele consulta metadados obtidos por `0x660C96CB` e percorre duas tabelas:
- contador WORD em `metadata+0x48`, ponteiro da tabela em `metadata+0x54`;
- contador WORD em `metadata+0x58`, ponteiro da tabela em `metadata+0x5C`.

A indexação usa stride `0x28` (40 bytes). Na primeira tabela, compara o IID com o ponteiro no início do registro e, em correspondência, devolve `interface_base + DWORD[registro+4]`. Na segunda, só considera registros cujo byte de flags em `registro+0` tem bit `0x10`; compara o IID apontado por `registro+8` e devolve igualmente `interface_base + DWORD[registro+4]`.

**Limite:** `0x660C9B55` é um caminho genérico de QueryInterface do runtime. Não há ainda xref que prove que essas duas tabelas são as tabelas específicas consultadas pelo ramo direto de `EVENT_SINK_QueryInterface`; mantê-las como família de descritores correlata, não como a mesma estrutura sem prova.

## 9. Revisão do estado após o readback

| Questão | Estado atualizado |
|---|---|
| IID privado do ramo especial EVENT_SINK | **Bytes e GUID recuperados** |
| IID_IDispatch em `0x66030710` | **Confirmado pelos bytes** |
| IID em `0x6601A0F0` | **Provável IUnknown; pendente leitura dos bytes** |
| Descritor direto `+0/+4/+8` | **Layout mínimo confirmado** |
| Factory/lookup `0x660C9A43` | **Confirmada para wrapper por identidade de ponteiro** |
| Construtor `0x660C957F` / limpeza `0x660C95C8` | **Confirmados** |
| Duas tabelas genéricas de interface em `0x660C9B55` | **Stride, contadores, ponteiros e offsets confirmados; vínculo específico pendente** |
| Binder dos seis callbacks estáticos | **Ainda não fechado** |
| FindConnectionPoint/Advise para os EVENT_SINK de controle | **Ainda não fechado** |
| Cookies individuais e Unadvise dos 35 controles | **Pendente** |

O achado novo fecha a fábrica do wrapper de interface para o IID privado, mas não confunde essa fábrica com o registro de conexão dos eventos. O próximo passo é rastrear o chamador que fornece a interface auxiliar de cada controle ao runtime e localizar a rotina de conexão do IID privado de evento; somente essa cadeia pode ligar cada callback ao cookie retornado.


## 10. Despacho IDispatch: tabela de nomes e destinos

O mesmo artefato de disassembly permite avançar do QueryInterface para o caminho de despacho:

- export `EVENT_SINK_GetIDsOfNames` em `0x660C9ADE` encaminha para `0x660C9716`;
- export `EVENT_SINK_Invoke` em `0x660C9AFC` encaminha para `0x660C98FE`;
- `0x660C98FE` recupera o descritor pelo helper `0x660C96CB`, obtém o descritor de interface e lê:
  - WORD em `descriptor+0x10`, usado como limite/contagem;
  - ponteiro em `descriptor+0x14`, usado como base de uma tabela;
  - registros dessa tabela com stride de `0x08`;
- o loop percorre os registros, compara o primeiro DWORD com a chave recebida pelo caminho Invoke e, em correspondência, obtém o segundo DWORD como endereço de destino;
- o destino é encaminhado ao dispatcher genérico `0x660D64B3`.

O caminho GetIDsOfNames também consulta o descritor e o campo em `descriptor+0x20`, que participa da resolução do nome do membro. Isso demonstra que o descritor de EVENT_SINK contém metadados para resolução de nome e despacho de membro, além dos flags e IIDs já identificados.

**Layout mínimo da tabela de despacho (confirmado por acesso):**

| Campo | Tipo | Uso observado |
|---|---|---|
| `descriptor+0x10` | WORD | contagem/limite de entradas |
| `descriptor+0x14` | DWORD | ponteiro para a tabela |
| `entry+0x00` | DWORD | chave comparada durante Invoke |
| `entry+0x04` | DWORD | destino encaminhado ao dispatcher |
| stride | `0x08` | avanço entre entradas |
| `descriptor+0x20` | DWORD/pointer | metadado consultado por GetIDsOfNames |

A chave do primeiro DWORD é tratada como chave de despacho pelo código; não fixo o rótulo semântico DISPID até fechar a convenção completa de argumentos do export interno. O segundo DWORD é um destino de despacho, mas a prova de que cada valor é idêntico ao thunk estático de `aux+0x18` ainda depende de rastrear a construção/preenchimento do descritor.

## 11. Estado revisado da cadeia de callback

A cadeia agora tem quatro camadas separadas:

1. **Executável:** seis campos `aux+0x18` não nulos apontam para seis thunks de callback identificados em REV32-AA/AB.
2. **Interface EVENT_SINK:** os exports QI/AddRef/Release e o IID privado de wrapper estão identificados.
3. **Wrapper/runtime:** `0x660C9A43` localiza/cria o wrapper, e o ciclo AddRef/Release do wrapper foi recuperado.
4. **Despacho:** `GetIDsOfNames` e `Invoke` consultam descritor e tabela de 8 bytes para resolver e encaminhar o membro.

**Lacuna remanescente:** não foi encontrado ainda o ponto de construção/preenchimento da tabela `descriptor+0x14` a partir do campo `aux+0x18` de cada controle. Sem essa ponte, não se deve declarar concluída a associação individual dos seis callbacks, muito menos dos 35 controles. A tabela de despacho é por descritor e pode não ter uma entrada para cada controle cujo campo `aux+0x18` seja nulo.

## 12. Gate de cookies

Nenhuma das rotinas `0x660C9A43`, `0x660C957F`, `0x660C95C8`, `0x660C98FE` ou `0x660D64B3` analisadas até aqui fornece um cookie de `IConnectionPoint::Advise` para os eventos de controle. A lista encadeada do wrapper usa os elos `+0x04/+0x08`; o wrapper usa `+0x0C` para estado/contagem e `+0x10/+0x14` para interface/contexto. Nenhum desses campos foi identificado como cookie.

O único cookie já provado no runtime continua sendo o caminho separado de `IPropertyNotifySink` em `0x6605373D`/`0x66053B59`, armazenado em `[esi+0x7C]`. Ele não é reutilizado como cookie dos 35 controles.

**Próxima busca obrigatória:** localizar no runtime os produtores do descritor usado por `EVENT_SINK_Invoke`, os chamadores que fornecem os 35 ponteiros auxiliares e o mecanismo de conexão específico do IID privado `DF0B3D60-548F-101B-8E65-082B2BD11904`. Só depois disso correlacionar cookies retornados e respectivas desconexões.


## 13. Auditoria de outro caminho Advise: classificar sem confundir com os 35 controles

O disassembly revelou um caminho adicional em `0x660C410F`, distinto do caminho `IPropertyNotifySink` de `0x6605373D`:

1. Aloca um objeto de 12 bytes e inicializa a vtable `0x6602E690` por `0x660C4AE1`.
2. Obtém uma referência IUnknown para esse objeto.
3. Consulta `IID_IConnectionPointContainer` (`0x66030780`) no objeto de origem.
4. Executa `FindConnectionPoint` (slot `+0x10`) usando o IID em `0x66029180`.
5. Executa `Advise` (slot `+0x14`) e guarda o cookie em campos do objeto gerenciado, em caminhos que usam offsets `+0x8C` ou `+0x94`; os ponteiros de connection point correspondentes são mantidos em campos adjacentes.
6. O caminho de limpeza libera as interfaces e usa os campos armazenados para desconexão.

Identificadores relevantes:
- `0x66030780` = `IID_IConnectionPointContainer`, bytes compatíveis com `B196B284-BAB4-101A-B69C-00AA00341D07`.
- `0x66030770` = `IID_IConnectionPoint`, constante usada em outros caminhos.
- `0x66030760` = `IID_IPropertyNotifySink`, bytes `9BFBBC02-EFF1-101A-84ED-00AA00341D07`.
- `0x66029180` = GUID `000000B0-0000-0010-8000-00AA006D2EA4`; permanece sem nome semântico comprovado.

O objeto auxiliar de vtable `0x6602E690` tem QI em `0x660C382A`, que aceita `IID_IUnknown` e `IID_IPropertyNotifySink`. Como o FindConnectionPoint usa `0x66029180`, não se deve rotular esse caminho como o mesmo EVENT_SINK privado nem como a conexão dos controles AlteraConfig sem demonstrar a equivalência do sink e do publisher.

Os chamadores identificados de `0x660C410F` incluem `0x660C3DDD` e `0x660C3FA7`; a cadeia superior passa por `0x660C3FCD` e `0x660B71BC`. Isso aponta para um objeto gerenciado específico do runtime, mas ainda não foi correlacionado com os endereços dos 35 controles no executável.

**Resultado:** existe mais de um caminho Advise/Unadvise no runtime. Os cookies em `+0x8C/+0x94` pertencem ao objeto gerenciado desse caminho, não podem ser atribuídos aos 35 controles. O caminho `IPropertyNotifySink` com `[esi+0x7C]` continua sendo outra estrutura. Essa separação evita a falsa conclusão de que já foi encontrada a tabela de cookies de AlteraConfig.


## 14. REV32-AE — fechamento semântico parcial da tabela GetIDsOfNames/Invoke

A releitura sequencial de `0x660C9716`, `0x660C98FE`, do wrapper exportado `0x660C9ADE`/`0x660C9AFC` e do dispatcher `0x660D64B3` permite refinar a interpretação da tabela em `descriptor+0x14`. Esta seção corrige a terminologia provisória da seção 10: o segundo DWORD da entrada **não deve ser chamado de endereço de callback/destino direto**.

### 14.1 GetIDsOfNames: nome → chave interna → DISPID público

O export `EVENT_SINK_GetIDsOfNames` (`0x660C9ADE`) encaminha os seis argumentos COM para `0x660C9716`. A rotina:

1. valida o IID de entrada contra a constante em `0x6601AB38`; se diferente, retorna `0x80020001` (caminho de interface desconhecida);
2. recupera o descritor da interface por `0x660C96CB` e acessa o descritor em `[base+4]`;
3. consulta o metadado de nome em `descriptor+0x20`, monta a forma qualificada do nome e chama `0x660D7E8F` usando também o contexto em `[base+8]`;
4. percorre a tabela apontada por `descriptor+0x14`, limitada pelo WORD em `descriptor+0x10`, com stride de 8 bytes;
5. compara o DWORD da entrada em `entry+4` com a chave interna retornada pela resolução de nome; quando encontra, escreve o DWORD em `entry+0` no vetor `rgDispId`.

Isso fecha a semântica do DWORD `entry+0`: é o DISPID público que o sink expõe por IDispatch. O DWORD `entry+4` é a chave/identificador interno que faz a ponte com a resolução de nome e com o dispatcher; não é demonstrado como ponteiro de função.

### 14.2 Invoke: DISPID público → chave interna → dispatcher

A rotina `0x660C98FE`, chamada pelo wrapper exportado `EVENT_SINK_Invoke` em `0x660C9AFC`, valida o REFIID de Invoke contra a constante em `0x6601AB38` e percorre a mesma tabela:

- compara `entry+0` com o argumento `DISPID` de IDispatch::Invoke;
- em correspondência, carrega `entry+4`;
- encaminha esse valor, junto com o objeto/sink e os argumentos de Invoke, para `0x660D64B3`.

O cruzamento das duas rotinas confirma o contrato da entrada:

| Offset | Tipo | Semântica revisada |
|---:|---|---|
| `entry+0x00` | DWORD | DISPID público retornado por GetIDsOfNames e recebido por Invoke |
| `entry+0x04` | DWORD | chave interna de membro/dispatch, produzida pela resolução de nome e consumida por `0x660D64B3` |
| stride | 8 bytes | tamanho da entrada |
| `descriptor+0x10` | WORD | quantidade/limite de entradas |
| `descriptor+0x14` | DWORD | ponteiro para a tabela |
| `descriptor+0x20` | DWORD/pointer | metadado de nome consultado por GetIDsOfNames |

**Correção importante:** a seção 10 usou “destino encaminhado” para `entry+4`. O rótulo correto, mais conservador e agora sustentado pelos dois sentidos do contrato IDispatch, é **chave interna de dispatch**. O valor é passado ao dispatcher genérico; ainda não foi provado que seja endereço de código, thunk estático, índice de callback ou o mesmo valor armazenado em `aux+0x18`.

### 14.3 Gate de execução do export Invoke

O wrapper exportado `0x660C9AFC` não chama sempre `0x660C98FE`. Antes, consulta o estado global obtido por `[0x660010B8]` e retorna zero sem despachar se ocorrer qualquer condição:

- DWORD em `state+0x34` diferente de zero;
- WORD em `state+0x38` diferente de zero;
- bit `0x02` ativo no byte `state+0xA0`.

Se os três testes passam, encaminha os nove argumentos de Invoke para `0x660C98FE`. Portanto, um rastreamento dinâmico que observe ausência de chamada ao handler pode estar diante desse gate de estado, e não necessariamente de uma falha de conexão/cookie.

### 14.4 O que este avanço fecha — e o que não fecha

**Confirmado agora:**
- a tabela `descriptor+0x14` é usada como mapa entre DISPID público e chave interna de dispatch;
- GetIDsOfNames resolve nomes usando metadado em `descriptor+0x20` e contexto `[base+8]`;
- Invoke procura o DISPID e passa a chave interna ao dispatcher `0x660D64B3`;
- o export Invoke possui gate global de estado anterior ao dispatcher.

**Ainda pendente:**
- corpo e estrutura de dados consultados por `0x660D7E8F` e `0x660D64B3` para transformar a chave interna em chamada VB6;
- produtor que preenche `descriptor+0x14`, `descriptor+0x20` e a chave `entry+4`;
- ponte de dados entre os seis `aux+0x18` do AlteraConfig e as chaves internas da tabela;
- rotina que conecta o sink ao publisher, IID usado no FindConnectionPoint/Advise e cookies correspondentes;
- associação individual dos 35 controles e caminhos de Unadvise.

O avanço fecha a semântica IDispatch da tabela, mas **não fecha o binder nem os cookies**. Nenhum cookie de `IPropertyNotifySink` ou do caminho `0x660C410F` foi reclassificado como cookie dos controles AlteraConfig. `modPersistencia.bas` permanece sem alterações.


## 15. REV32-AF — dispatcher Invoke e preparação dos argumentos (readback do disassembly)

A recuperação do artefato `recovery-MSVBVM60-DLL-disassembly.zip` foi repetida e as rotinas foram lidas sequencialmente. O SHA-256 do binário analisado permanece `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`.

### 15.1 `0x660D64B3`: executor genérico de IDispatch::Invoke

A rotina reserva um frame local extenso (`0x928` bytes), valida flags e descritores de parâmetros e prepara os argumentos antes de executar o método. Entre as operações diretamente visíveis:

- valida bit de estado/atributos no descritor de chamada (`[esi]`), inclusive recusando casos sem o bit `0x01` com `E_NOTIMPL` (`0x80004001`);
- consulta metadados de método e valida quantidade, parâmetros obrigatórios/opcionais e argumentos nomeados;
- prepara estruturas temporárias para argumentos e resultados, usando helpers de conversão e cópia de `VARIANT`;
- converte tipos/argumentos e trata erros Automation, incluindo `DISP_E_BADPARAMCOUNT` (`0x8002000E`), `DISP_E_TYPEMISMATCH` (`0x80020005`), `DISP_E_PARAMNOTFOUND` (`0x80020004`) e `DISP_E_MEMBERNOTFOUND` (`0x80020003`), em ramos distintos;
- encaminha a chamada pelo contrato de `IDispatch::Invoke` do objeto/interface selecionado, com chamada indireta ao slot `+0x18` da vtable (offset de Invoke em IDispatch), após preparar os parâmetros COM.

A rotina também usa `0x660D7B78` para normalizar/coagir parâmetros e `0x660D6BD9` para construir/normalizar estruturas temporárias de argumentos. O dispatcher não interpreta `entry+4` como endereço de código diretamente; ele consome a chave interna no contexto de resolução de membro e monta uma chamada Automation.

### 15.2 `0x660D7E8F`: preparação e validação da lista de argumentos

A rotina é chamada tanto pelo caminho de `EVENT_SINK_Invoke` (`0x660C98FE`, call em `0x660C988A`) quanto por outro wrapper interno (`0x660CA012`). A assinatura efetiva, inferida da ordem de pushes dos chamadores, recebe:

- objeto/contexto de interface;
- argumentos de entrada e sua contagem;
- flags de invocação;
- área de saída/argumentos convertidos.

O corpo:
- zera/prepara a área de saída;
- recupera metadados associados ao objeto e valida contagens/ponteiros;
- aloca espaço temporário para descritores e cópias dos argumentos;
- percorre argumentos e metadados de parâmetros, compara tipos VARTYPE e flags, e chama rotinas de conversão/cópia;
- trata parâmetros opcionais, nomeados e valores ausentes, com retorno de HRESULT/erros Automation quando a combinação não é válida.

Portanto `0x660D7E8F` é um helper de preparação/validação de argumentos e não o binder dos callbacks. O uso no caminho `GetIDsOfNames`/`Invoke` confirma que a tabela do descritor é consumida por um mecanismo IDispatch completo, com marshaling de parâmetros.

### 15.3 `0x660D7B78`: normalização/coerção de um parâmetro

A rotina começa em `0x660D7B78` (o byte anterior em `0x660D7B77` faz parte de uma sequência de dados/decodificação linear; não tratar `0x660D7B77` como entrypoint). Ela inspeciona metadados do parâmetro, flags e tipo, localiza a estrutura correspondente no descritor e produz/ajusta uma representação temporária. Há caminhos para cópia de tipos escalares, pares de DWORD, strings/objetos e estruturas compostas; valida compatibilidade e sinaliza conversões ou falhas.

É chamada em `0x660D65D9`, `0x660D66A3` e `0x660D6B5A` pelo dispatcher. O fato de o dispatcher chamar esse helper antes da chamada IDispatch confirma que a chave interna leva a metadados de método/argumentos; não demonstra que ela seja um ponteiro para o thunk estático.

### 15.4 Contrato de chamada reconstituído

O fluxo agora demonstrável é:

1. `EVENT_SINK_Invoke` (`0x660C9AFC`) aplica o gate global e encaminha a chamada para `0x660C98FE`.
2. `0x660C98FE` encontra o registro da tabela pelo DISPID público (`entry+0`) e recupera a chave interna (`entry+4`).
3. A chave/contexto alimenta a preparação de argumentos em `0x660D7E8F` e a normalização de parâmetros em `0x660D7B78`.
4. `0x660D64B3` valida os parâmetros, converte os VARIANTs e monta a chamada Automation.
5. O objeto/interface de destino é invocado pelo slot `IDispatch::Invoke` (`vtable+0x18`), com os argumentos COM preparados.

**Limite da prova:** isso fecha o lado consumidor do dispatch (como a chamada é validada e invocada), mas não o lado produtor (quem cria o descritor, preenche `entry+4`, associa o destino ao callback e conecta o sink ao publisher). Não se deve renomear `entry+4` como endereço de callback nem atribuir os valores de `aux+0x18` a ele sem xref/dado de construção.

### 15.5 Próximas referências a rastrear

- Chamadores de `0x660C98FE` e construtores dos descritores cujo `+0x14` contém a tabela de DISPID/chave interna.
- Campos consumidos por `0x660D7E8F` e `0x660D64B3` que apontam para objeto/interface de destino; descobrir onde são inicializados.
- Caminho de montagem do objeto `IDispatch` cujo slot `+0x18` é chamado; verificar se a interface é o próprio sink de evento, um dispatcher intermediário VB ou um proxy do controle.
- Xrefs do valor `entry+4` e de cada thunk `00403C38`, `00403C6C`, `00403C79`, `00402D3E`, `00402D24`, `00402D65` no produtor do descritor.
- Separadamente, rastrear a chamada específica `FindConnectionPoint`/`Advise` e os locais de armazenamento/recuperação de cookies para cada controle.

### 15.6 Estado REV32-AF

| Entrega | Estado |
|---|---|
| `0x660D64B3` — executor Automation | **Analisado; preparação/validação e Invoke confirmados** |
| `0x660D7E8F` — preparação de argumentos | **Analisado; uso por Invoke e outro wrapper confirmado** |
| `0x660D7B78` — coerção de parâmetros | **Analisado parcialmente; helper chamado pelo dispatcher** |
| `entry+4` — semântica | **Chave interna de dispatch, não ponteiro de callback provado** |
| Objeto/interface alvo do Invoke | **Pendente identificar produtor e identidade** |
| Produtor da tabela `descriptor+0x14` | **Pendente** |
| Ponte para os seis thunks do AlteraConfig | **Pendente** |
| Binder/Advise/cookies/Unadvise dos 35 controles | **Pendente** |

`modPersistencia.bas` permanece preservado e não foi alterado.


## 16. REV32-AG — auditoria do caminho de conexão em 0x660C410F

A leitura sequencial de `0x660C410F`, dos chamadores e da rotina de limpeza permite refinar a classificação do caminho Advise já citado na seção 13. Esta seção mantém a separação entre esse subsistema e o binder dos EVENT_SINK do AlteraConfig.

### 16.1 Chamadores efetivamente identificados

Há dois chamadores diretos no disassembly:

- `0x660C3DDD`, chamado no fluxo de inicialização/atualização do objeto gerenciado em `0x660C3FCD`;
- `0x660C3FA7`, no mesmo conjunto de rotinas de gerenciamento.

Os argumentos empilhados nesses pontos incluem o objeto gerenciado, um WORD de modo (um caminho usa valor 2; o outro valor 1 em trechos correlatos) e um parâmetro de controle. Não há xref desses chamadores para os seis thunks do AlteraConfig nem para os 35 cabeçalhos auxiliares no material atualmente analisado.

### 16.2 Construção do sink e aquisição do connection point

Em `0x660C410F`:

1. Reserva um objeto auxiliar de 0x0C bytes; grava a vtable `0x6610E6C8` e inicializa a interface por `0x660C4AE1`.
2. Consulta a interface criada com o IID em `0x6601A0F0`; a saída é mantida em uma variável local.
3. Em um dos caminhos, consulta uma interface de origem por um slot de vtable e constrói parâmetros Automation temporários. Em outro, obtém diretamente a interface de origem a partir dos campos `+0x50` ou `+0x54` do objeto gerenciado.
4. Consulta `IID_IConnectionPointContainer` (`0x66030780`) na interface de origem.
5. Chama `FindConnectionPoint` pelo slot `+0x10`, usando o GUID em `0x66029180`.
6. Quando encontra o connection point, chama `Advise` pelo slot `+0x14`, fornecendo o sink auxiliar e um endereço de saída localizado no objeto gerenciado.

A identidade de `0x66029180` permanece sem nome semântico confirmado. A rotina não usa o IID privado EVENT_SINK `DF0B3D60-548F-101B-8E65-082B2BD11904` no argumento visível de FindConnectionPoint.

### 16.3 Campos tocados e limpeza

A rotina de conexão acessa os campos do objeto gerenciado nas regiões `+0x50/+0x54`, `+0x80..+0x9C`. A limpeza em `0x660C4494` percorre slots nessas mesmas regiões, recupera interfaces, consulta novamente `IConnectionPointContainer`, localiza o connection point com `0x66029180` e chama o slot `+0x18` (Unadvise), passando o valor recuperado do campo adjacente usado como cookie.

**Limite de interpretação:** o fluxo confirma que esse subsistema guarda estado suficiente para repetir FindConnectionPoint/Unadvise e que há valores de cookie retornados/recuperados em campos do objeto. A distribuição exata entre os quatro pares de slots varia conforme os caminhos e ainda requer uma tabela campo-a-campo com a trilha completa de cada ramo; por isso, não atribuo aqui um único offset universal de cookie. Os offsets deste objeto também não devem ser transferidos para os cabeçalhos `aux` dos 35 controles.

### 16.4 Resultado REV32-AG

| Questão | Estado |
|---|---|
| Chamadores diretos de `0x660C410F` | **Identificados: `0x660C3DDD` e `0x660C3FA7`** |
| IID passado a FindConnectionPoint | **Constante `0x66029180`, GUID recuperado; nome semântico pendente** |
| Sequência QI(container) → FindConnectionPoint → Advise | **Confirmada neste subsistema** |
| Caminho de limpeza com Unadvise | **Confirmado em `0x660C4494`, slot `+0x18`** |
| Campos de estado/cookie | **Regiões `+0x80..+0x9C` observadas; mapeamento fino por ramo pendente** |
| Relação com IID privado EVENT_SINK | **Não demonstrada; GUIDs distintos** |
| Relação com os 35 controles / seis thunks | **Não demonstrada** |
| Binder produtor de `descriptor+0x14` e `descriptor+0x20` | **Pendente** |

**Conclusão:** REV32-AG fecha mais um ciclo COM de conexão/desconexão no runtime, mas ele permanece classificado como caminho separado. O próximo avanço deve seguir os produtores dos metadados EVENT_SINK e a inicialização do contexto retornado por `0x660C96D1`, em vez de promover os campos deste subsistema a cookies do AlteraConfig. `modPersistencia.bas` permanece preservado.

## 17. REV32-AH — correção da identidade do objeto auxiliar de 0x660C410F

Esta seção corrige a atribuição incorreta da seção 16.2. O operando 0x6610E6C8 não é uma vtable: é um global carregado e passado a HeapAlloc como handle de heap.

### 17.1 Prova da alocação e layout

No início de 0x660C410F:
- 0x660C4118 carrega EDI = [0x6610E6C8].
- 0x660C411E..0x660C4134 empilha tamanho 0x0C, flags 8 e o handle carregado.
- 0x660C4134 chama o IAT [0x660010D0], identificado em imports.csv como KERNEL32!HeapAlloc.
- O ponteiro retornado recebe o handle do heap em [base+0]; em seguida, base+4 é passado como this a 0x660C4AE1.
- 0x660C4AE1 zera o DWORD em [interface+4] e grava a vtable 0x6602E700 em [interface+0].

Layout confirmado do objeto de 12 bytes:

| Offset relativo à base | Conteúdo | Evidência |
|---|---|---|
| +0x00 | Handle do heap usado na alocação | 0x660C4118, 0x660C4134 |
| +0x04 | Interface COM; primeiro DWORD é a vtable 0x6602E700 | 0x660C4143, 0x660C4AE1 |
| +0x08 | Contador inicializado em zero | 0x660C4AE1 |

A consulta QI em 0x660C4152..0x660C4160 ocorre sobre a interface base+4, não sobre a base de alocação. O QI é implementado por 0x660C4AF5 e aceita 0x6601A0F0 (IUnknown, pela comparação/ABI) e 0x66029190; os demais IIDs retornam E_NOINTERFACE.

### 17.2 Distinção do helper com vtable 0x6602E690

0x6602E690 pertence a outro helper:
- 0x660C3819 inicializa o objeto escrevendo a vtable 0x6602E690 e zerando o campo +4.
- 0x660C382A implementa QI para 0x6601A0F0 e 0x66030760 (IID_IPropertyNotifySink).
- Esse helper não é o objeto de interface criado em 0x660C410F, cujo construtor é 0x660C4AE1 e cuja vtable é 0x6602E700.

Correção da seção 16.2: 0x6610E6C8 é o handle de heap; 0x6602E700 é a vtable efetivamente gravada na interface do sink criado por 0x660C410F; 0x6602E690 identifica helper distinto, associado ao QI de IPropertyNotifySink.

### 17.3 Ciclo Advise/Unadvise — offsets e limite do mapeamento

0x660C43B1..0x660C43BA chama FindConnectionPoint (slot +0x10) com IID 0x66029180. 0x660C43F3..0x660C4403 chama Advise (slot +0x14). A trilha de argumentos e os stores após o retorno permitem afirmar:

- modo 2 ([ebp+0x0C] == 2): Advise recebe como endereço de saída do cookie obj+0x84; após sucesso, o ponteiro de interface de origem em [ebp-4] é armazenado em obj+0x8C quando [ebp+0x14] != 0, ou em obj+0x88 quando [ebp+0x14] == 0;
- modo diferente de 2: Advise recebe como endereço de saída do cookie obj+0x9C; o ponteiro de interface de origem é armazenado em obj+0x94 quando [ebp+0x14] != 0, ou em obj+0x90 quando [ebp+0x14] == 0.

A rotina de limpeza 0x660C4494 percorre quatro pares de campos: (+0x80,+0x88), (+0x84,+0x8C), (+0x98,+0x90) e (+0x9C,+0x94). Em cada par, carrega o segundo campo como interface de origem, faz QI para IConnectionPointContainer, executa FindConnectionPoint com 0x66029180 e passa o primeiro campo como argumento de Unadvise (slot +0x18).

**Limite importante:** os caminhos [ebp+0x14] != 0 alinham diretamente o endereço de saída do cookie com os pares (+0x84,+0x8C) e (+0x9C,+0x94). Nos caminhos [ebp+0x14] == 0, a interface de origem vai para +0x88 ou +0x90, enquanto a limpeza usa +0x80 ou +0x98 como campo adjacente de cookie; não afirmo que os endereços de saída +0x84/+0x9C sejam aliases desses campos. A origem/preenchimento dos pares usados nesses ramos exige seguir o estado anterior do objeto e os outros caminhos de inicialização.

A sequência de limpeza faz QI para IConnectionPointContainer, FindConnectionPoint com o mesmo IID e Unadvise(cookie).

Limite mantido: esta análise fecha o layout do objeto e dos campos deste subsistema específico. Ela não demonstra que qualquer desses objetos/offsets seja usado pelos 35 controles do AlteraConfig ou pelos seis thunks estáticos. O binder EVENT_SINK de formulário continua pendente.

### 17.4 Estado REV32-AH

| Entrega | Estado |
|---|---|
| Handle de heap em 0x6610E6C8 | **Confirmado; não é vtable** |
| Vtable do sink criado por 0x660C410F | **0x6602E700, gravada por 0x660C4AE1** |
| Vtable 0x6602E690 | **Helper distinto; QI inclui IID_IPropertyNotifySink** |
| Layout 12 bytes do sink | **Confirmado** |
| Pares de estado/cookie do subsistema 0x660C410F | **Mapeados por modo e ramo** |
| Associação desse caminho aos 35 controles AlteraConfig | **Não demonstrada** |

modPersistencia.bas permanece preservado e sem alterações.
## 18. REV32-AI — fábrica/registro de wrappers EVENT_SINK e origem do contexto

Fonte: readback sequencial de `capstone.asm` do artefato `recovery-MSVBVM60-DLL-disassembly.zip`, com foco em `0x660C957F`, `0x660C96B3`, `0x660C96BD`, `0x660C96CB`, `0x660C96D1`, `0x660C9A43` e no chamador `0x660C9B55`.

### 18.1 Caminho de entrada: QI para o IID privado

`0x660C9B55` implementa a rotina genérica de QueryInterface do objeto de interface. Depois de testar os IIDs-base, ela compara o IID solicitado com `0x66030930`. Quando coincide, o fluxo chega a `0x660C9C61`, calcula o bloco-base (`interface-0x1C`) e chama `0x660C9A43`; o resultado é escrito em `*ppv`.

Isso confirma o papel de `0x660C9A43`: fábrica/lookup do wrapper EVENT_SINK para o bloco-base/interface de origem. A criação do wrapper não é feita pelo código do aplicativo diretamente nesse caminho; ela ocorre dentro do QI do runtime para o IID privado.

### 18.2 Lookup e unicidade por interface de origem

`0x660C9A43` executa:

1. recebe o bloco-base/interface de origem em `ESI`;
2. chama `0x660C96D1` para recuperar o contexto associado;
3. chama `0x660C96B3`, que lê o ponteiro de lista em `context+4`;
4. percorre a lista encadeada, comparando `node+0x10` com a identidade da interface de origem (`ESI`);
5. se encontrar correspondência, retorna o wrapper existente;
6. se não encontrar, aloca `0x18` bytes via `0x6600544A` e chama `0x660C957F` para inicializar/inserir o novo wrapper.

Portanto, o cache é indexado pela identidade do ponteiro de interface original (`node+0x10`) dentro da lista do contexto. A rotina evita criar outro wrapper para a mesma interface de origem já registrada naquela lista.

### 18.3 Inicialização e layout do nó

`0x660C957F` recebe o nó recém-alocado em `ECX` e a interface de origem como argumento. A sequência:

- grava vtable `0x6602E920` em `node+0x00`;
- grava a interface de origem em `node+0x10` e executa AddRef nela;
- zera `node+0x0C` e `node+0x08`;
- chama `0x660C96D1` sobre a interface de origem e grava o contexto retornado em `node+0x14`;
- obtém a cabeça da lista via `0x660C96B3`, grava o antigo primeiro nó em `node+0x04` e ajusta o link inverso `old_head+0x08 = node` quando aplicável;
- grava o novo nó como cabeça da lista por `0x660C96BD` (`[context+4] = node`).

Layout reconstituído:

| Offset | Campo | Estado da evidência |
|---:|---|---|
| `+0x00` | vtable `0x6602E920` | gravada diretamente pelo inicializador |
| `+0x04` | link para o nó anterior/seguinte da lista (head predecessor) | stores e encadeamento observados |
| `+0x08` | link inverso; zerado no novo head e atualizado no head antigo | stores observados |
| `+0x0C` | contador/estado usado por `0x660C965D` | decremento e destruição no zero confirmados; significado além disso não nomeado |
| `+0x10` | interface original (chave de lookup) | AddRef e comparação em `0x660C9A43` confirmados |
| `+0x14` | contexto retornado por `0x660C96D1` | gravação direta confirmada |

`0x660C965D` decrementa `node+0x0C`; quando chega a zero, chama `0x660C95C8` e libera o bloco por `0x6600CEB5`. O destrutor restaura a vtable, faz Release da interface original e remove o nó da lista. O wrapper mantém, assim, ciclo de vida separado do cookie de qualquer connection point.

### 18.4 O que `0x660C96D1` realmente recupera

`0x660C96D1` chama `0x660C96CB`, que subtrai `0x0C` do ponteiro de interface para recuperar o bloco-base. Em seguida lê `base+8` e:

- se o global `0x6610EE80` for zero, lê `*( *(base+8) + 0x1C )` e retorna o DWORD apontado;
- se o global for diferente de zero, chama `0x660D6415` com o objeto/contexto e retorna o valor produzido por esse helper.

`0x660D6415` lê `object+4`, depois `+0x14`, obtém o campo `+8` desse descritor e chama `0x6600B161`; usa o WORD em `object+2` como índice, transforma-o em `index*5` e retorna DWORD da tabela em `table + index*0x14 + 0x1C`.

Conclusão delimitada: o contexto do wrapper é resolvido por um caminho dependente do estado global `0x6610EE80`. No modo normal, o runtime segue um ponteiro em `base+8` até o DWORD em `+0x1C`; no modo alternativo, resolve um elemento indexado de uma tabela de registros de 0x14 bytes. A semântica de alto nível desses dois contextos e o nome da tabela ainda não foram provados.

### 18.5 Limite para o binder dos controles

Este marco fecha uma peça importante do lado de infraestrutura do EVENT_SINK: o QI para o IID privado conduz a uma fábrica que cria ou reutiliza um wrapper por identidade de interface, guarda o contexto e mantém uma lista com AddRef/Release e remoção do nó.

Ele **não** prova ainda:
- qual rotina do runtime cria o objeto de origem/interface que chega a `0x660C9A43` para cada controle;
- onde o callback de `aux+0x18` é incorporado ao descritor/contexto;
- como o runtime liga esse wrapper a uma fonte de eventos ou qual IID de eventos é usado;
- se há `FindConnectionPoint/Advise` para cada evento Click ou se o VB6 usa outro mecanismo interno;
- o cookie e a desconexão correspondentes para os 35 controles.

Os únicos pontos de entrada do EXE já enumerados continuam sendo os seis thunks estáticos de REV32-AA. Nenhum valor de `aux+0x18` foi igualado a `entry+4`, a um ponteiro de método no descritor ou a um cookie.

### 18.6 Estado REV32-AI

| Entrega | Estado |
|---|---|
| QI do IID privado `0x66030930` → fábrica `0x660C9A43` | **Confirmado em `0x660C9B55`** |
| Lookup/cache por interface original `node+0x10` | **Confirmado** |
| Criação e inserção de nó de 0x18 bytes | **Confirmado em `0x660C957F`** |
| Contexto guardado em `node+0x14` | **Confirmado; origem interna mapeada parcialmente** |
| AddRef/Release e remoção do wrapper | **Confirmado em `0x660C957F`, `0x660C965D`, `0x660C95C8`** |
| Associação de `aux+0x18` aos metadados do sink | **Pendente** |
| Conexão/cookie dos eventos dos controles | **Pendente** |

`modPersistencia.bas` permanece preservado e sem alterações.
## 19. REV32-AJ — schema dos registros indexados usados na resolução do contexto

Base: leitura local do `capstone.asm` extraído do artefato `recovery-MSVBVM60-DLL-disassembly.zip`; bytes/instruções dos endereços abaixo foram conferidos diretamente no dump, sem inferir nomes semânticos para os campos.

### 19.1 Resolução do provedor/tabela por `0x6600B161`

`0x660D6415` não consulta uma tabela global diretamente. Ele lê `object+4`, depois o descritor em `+0x14`, carrega o ponteiro em `descriptor+8` e chama `0x6600B161`.

O helper `0x6600B161` executa esta sequência observável:

1. carrega o objeto global `[0x6610EE7C]` e chama o slot IAT `[0x660010B8]` (AddRef no runtime já identificado);
2. carrega o ponteiro de método em `provider+0x18`;
3. passa esse ponteiro e o argumento recebido para `0x6600B17C`;
4. retorna o valor produzido por esse helper (`ret 4`).

`0x6600B17C` verifica o argumento, consulta o estado global `[0x6610ED28]`, e, no caminho principal, dereferencia o campo `+0x10` do objeto passado. Se esse campo não for nulo, usa o DWORD em `subobject+0x0C` e compara o valor em `descriptor+8` com o DWORD em `subobject_descriptor+8`. O helper devolve o ponteiro selecionado ou segue para ramos de erro/limpeza. Portanto, `0x6600B161` é uma ponte para um provedor/contexto global e não deve ser descrito simplesmente como “lookup de tabela” sem essa camada.

### 19.2 Padrão de indexação e deslocamentos consultados

`0x660D6415` obtém um índice WORD em `object+2`, calcula `index*5` e usa escala 4, resultando em stride efetivo de `0x14` bytes. O DWORD retornado está em `table + index*0x14 + 0x1C`.

Os acessores vizinhos confirmam que o runtime consulta outros deslocamentos com a mesma expressão de indexação; isso não basta para concluir que sejam campos do mesmo registro lógico:

| Rotina | Cálculo de endereço | Campo lido | Evidência |
|---|---|---:|---|
| `0x660D6415` | `table + index*0x14 + 0x1C` | `+0x1C` | `0x660D6426..0x660D6432` |
| `0x660D6433` | `table + index*0x14 + 0x0C` | `+0x0C` | `0x660D6433..0x660D6441` |
| `0x660D6442` | `table + index*0x14 + 0x24` | `+0x24` | `0x660D6442..0x660D6458` |
| `0x660D645B` | `table + index*0x14 + 0x28` | `+0x28` | `0x660D645B..0x660D6471` |

Os quatro acessores usam a mesma origem `descriptor+8 → 0x6600B161` e o mesmo cálculo de índice `index*0x14`, mas leem deslocamentos distintos a partir do ponteiro retornado. Como `+0x24` e `+0x28` excedem o stride `0x14`, **não está demonstrado que sejam campos de um único registro compacto de 20 bytes**. O que está provado é apenas o padrão de endereçamento `returned_pointer + index*0x14 + constant_offset`. Pode tratar-se de uma estrutura maior, de janelas/arrays paralelos ou de base ajustada; é necessário reconstruir o objeto retornado pelo provedor antes de chamar esses valores de campos de um mesmo registro.

### 19.3 Xrefs que demonstram uso compartilhado

O dump contém chamadas a esses acessores fora da rotina de recuperação de contexto, incluindo:

- `0x6602028B` e `0x660202B4` chamam `0x660D6433`;
- `0x6602051E` chama `0x660D6433`, e `0x6602052A` chama `0x660D6415`;
- `0x66021339` e `0x66021345` chamam `0x660D6433`;
- `0x660213A7` até `0x660213D7` contêm múltiplas chamadas a `0x660D6415`;
- `0x6602141E` chama `0x660D6442`; `0x660214A0`, `0x660214AC` chamam `0x660D645B`/`0x660D6442`;
- `0x660C9543`, `0x660C9FCC`, `0x660CB374`, `0x660CB380`, `0x660CB4C7`, `0x660CB4D3`, `0x660CB800`, `0x660CBB6F`, `0x660CBC79`, `0x660CBC90`, `0x660CC85C`, `0x660CCB25`, `0x660CCC3D`, `0x660CE474`, `0x660CE59B`, `0x660CE5A4` e `0x660CE69C` também usam os acessores.

Isso prova reutilização do mesmo conjunto de helpers por diversas rotinas do runtime, mas não identifica por si só qual desses consumidores constrói os descritores de eventos dos formulários.

### 19.4 Conclusão e pendências

| Questão | Estado |
|---|---|
| `0x660D6415` resolve valor via `descriptor+8` e provedor global | **Confirmado** |
| `0x6600B161` consulta objeto global e método em `provider+0x18` | **Confirmado** |
| Índice WORD em `object+2` e escala de 0x14 | **Confirmado** |
| Acessores para offsets `+0x0C`, `+0x1C`, `+0x24`, `+0x28` | **Confirmado** |
| Layout total e semântica de cada campo | **Pendente** |
| Produtor dos descritores usados pelos controles AlteraConfig | **Pendente** |
| Relação desses registros com `aux+0x18` e os seis callbacks | **Pendente** |

Correção de rigor: o relatório anterior dizia que `0x660D6415` “retorna DWORD da tabela em `table + index*0x14 + 0x1C`”. Essa descrição do cálculo permanece correta, mas o caminho completo passa pelo provedor global e pelos helpers `0x6600B161/0x6600B17C`; não é uma leitura direta de uma tabela autônoma.

`modPersistencia.bas` permanece preservado e sem alterações.
## 20. REV32-AK — origem TLS do contexto consultado pelo EVENT_SINK

Base: `capstone.asm`, imports PE e referências cruzadas locais do `recovery-MSVBVM60-DLL-disassembly.zip`. Esta seção corrige expressamente a descrição anterior de `0x6610EE7C` como ponteiro de provedor global.

### 20.1 Correção de identidade: `0x6610EE7C` é índice TLS

A tabela de importações resolve os slots:

| IAT | Import |
|---|---|
| `0x6600119C` | `KERNEL32!TlsAlloc` |
| `0x660010B8` | `KERNEL32!TlsGetValue` |
| `0x66001194` | `KERNEL32!TlsSetValue` |
| `0x66001198` | `KERNEL32!TlsFree` |

Em `0x660062B8`, o runtime compara `[0x6610EE7C]` com `-1`; se ainda não houver índice, chama `TlsAlloc` e grava o retorno no global. Portanto, `0x6610EE7C` é o índice TLS compartilhado do runtime, não o endereço de um objeto/provedor.

### 20.2 Criação e instalação do estado por thread

`0x660062B8` é o caminho de obtenção/garantia do contexto corrente:

1. Garante que o índice TLS esteja alocado (`TlsAlloc`, `0x6600119C`).
2. Chama `TlsGetValue(index)`.
3. Se não existir valor para a thread corrente, aloca `0xA8` bytes por `0x6600653D`.
4. Executa `TlsSetValue(index, esi)` em `0x6600633C..0x66006349`, instalando o bloco recém-alocado para a thread.
5. Chama `0x66006581` para registrar o bloco numa lista auxiliar: o nó alocado tem 0x0C bytes, guarda o bloco em `+0`, o thread ID em `+4` e o elo anterior em `+8`; o head é mantido em `[0x6610EFAC]`.
6. Inicializa recursos lazy do bloco: `+0x1C` via `0x660065DD` e `+0x20` via `0x66006614`; atualiza também `+0x70` e flags em `+0x30`.

Se `TlsGetValue` já retorna um bloco, o caminho reutiliza esse bloco em vez de alocar outro. `0x66006289` é um wrapper que chama `0x660062B8` com flag 1.

### 20.3 Consumidor exato pelo helper `0x6600B161`

A sequência de `0x6600B161` é agora semanticamente determinada pela IAT:

```asm
6600B161  push dword ptr [0x6610EE7C] ; índice TLS
6600B167  call dword ptr [0x660010B8] ; TlsGetValue(index)
6600B16D  push dword ptr [esp+4]      ; argumento do chamador
6600B171  push dword ptr [eax+0x18]   ; membro +0x18 do bloco TLS da thread
6600B174  call 0x6600B17C
6600B179  ret 4
```

Logo, `0x6600B161` não busca um provedor global: obtém o bloco TLS da thread atual e encaminha o ponteiro armazenado em `thread_context+0x18` para `0x6600B17C`. O helper `0x6600B17C` opera sobre esse ponteiro e sobre o argumento (comparação com `subobject_descriptor+8` no caminho principal).

### 20.4 Objeto auxiliar de 0x18C e limite da associação

Outra trilha relevante aparece em `0x660EA7A0`/`0x660EA815`: depois de garantir o contexto via `0x660062B8`, o código consulta o mesmo TLS e pode alocar um objeto de `0x18C` bytes. `0x660EA815` inicializa esse objeto com vtable `0x66030100`, grava o bloco TLS em `object+0x40` e grava o objeto em `tls_context+0x24`. O código também usa `tls_context+0x28` como estado/contador nessa sequência.

Isso demonstra uma associação de objeto auxiliar ao bloco TLS em `+0x24`; **não** demonstra que esse objeto seja o ponteiro lido em `tls_context+0x18` por `0x6600B161`. Os offsets `+0x18` e `+0x24` devem permanecer distintos até que um produtor direto do primeiro seja localizado.

### 20.5 Liberação do índice TLS e limpeza

`0x6600E0F8` executa `TlsFree([0x6610EE7C])`, grava `-1` no global e chama rotinas de limpeza `0x6600E129`, `0x6600E147` e `0x6600E155`; também zera `[0x6610EE80]` e `[0x6610EE84]`. O caminho `0x6600DF99` limpa recursos do contexto de uma thread: libera membros `+0x20` e `+0x1C`, atualiza a lista/estado e libera o bloco por `0x6600CEB5`.

A leitura estática confirma o ciclo de alocação do índice TLS, criação/instalação de valor por thread e liberação do índice no caminho global de encerramento. A ordem de execução em todos os cenários de encerramento ainda depende de validação dinâmica.

### 20.6 Matriz de evidência e próxima busca

| Questão | Estado |
|---|---|
| `[0x6610EE7C]` é índice TLS | **Confirmado pela IAT e TlsAlloc** |
| `0x6600B161` obtém o valor TLS da thread atual | **Confirmado por TlsGetValue** |
| `0x660062B8` cria e instala bloco TLS de 0xA8 quando ausente | **Confirmado por HeapAlloc/TlsSetValue** |
| Lista auxiliar por thread em `[0x6610EFAC]` | **Confirmado em `0x66006581`** |
| `tls_context+0x24` recebe objeto auxiliar de 0x18C | **Confirmado em `0x660EA815`** |
| Produtor de `tls_context+0x18` consumido por `0x6600B161` | **Pendente** |
| Identidade do objeto em `tls_context+0x18` com wrapper EVENT_SINK | **Pendente** |
| Ligação do contexto TLS aos seis callbacks de AlteraConfig | **Pendente** |

Próxima busca REV32-AL: localizar todos os produtores de escrita em `tls_context+0x18`, reconstruir o layout do bloco TLS de 0xA8 bytes e acompanhar o ponteiro até os acessores `0x660D6415/6433/6442/645B`. Em paralelo, verificar se `0x660EA815` ou seus consumidores compartilham o descritor de eventos, sem equiparar os membros `+0x18` e `+0x24`.

Correção de rigor: qualquer trecho anterior deste relatório que descreva `[0x6610EE7C]` como “objeto global/provedor” deve ser lido com esta correção: é o índice TLS; o objeto de contexto é o valor retornado por `TlsGetValue` para a thread corrente.

`modPersistencia.bas` permanece preservado e sem alterações.

## 21. REV32-AL — produtor de TLS+0x18 localizado e estrutura de despacho mínima

Base: readback direto de `capstone.asm` do artefato `recovery-MSVBVM60-DLL-disassembly.zip`. Esta seção fecha o produtor estático do membro TLS+0x18, antes pendente em REV32-AK.

### 21.1 Único setter encontrado

A busca por referências cruzadas de `0x66006714` encontrou um único chamador no disassembly:

- chamada em `0x66005CD1`, dentro de `0x66005C2F`;
- o chamador imediato de `0x66005C2F` é `0x6600386D`, no caminho `0x660038DC`;
- `0x66006714` executa `TlsGetValue([0x6610EE7C])`; se houver bloco TLS para a thread, grava o argumento recebido em `[tls_block+0x18]` (`0x66006724..0x66006728`).

Portanto, o produtor conhecido do valor consumido por `0x6600B161` é a rotina `0x66006714`, chamada durante a inicialização executada por `0x66005C2F`. Não há, no disassembly analisado, outro callsite direto desse setter.

### 21.2 Origem do objeto armazenado em TLS+0x18

Em `0x66005C2F`, o código faz `lea ebx,[esi+0x4C]`, passa esse endereço a `0x660066D3` e, após o retorno, passa `[ebx]` a `0x66006714`.

A rotina `0x660066D3`:
1. solicita um bloco de `0x1C` bytes por `0x6600544A`;
2. zera sete DWORDs (bloco de 28 bytes);
3. chama `0x66006702`, que zera explicitamente os campos em `+0`, `+8` e o WORD em `+0x0C`;
4. grava o ponteiro do bloco no endereço recebido do chamador.

A sequência comprova que o valor instalado em TLS+0x18 é o ponteiro para esse registro de 0x1C bytes. A semântica nominal do registro ainda não está estabelecida; por isso, ele é denominado aqui **registro TLS de despacho**, apenas como rótulo operacional.

### 21.3 Layout mínimo observado do registro de 0x1C bytes

| Offset | Largura | Evidência / uso observado | Estado |
|---:|---:|---|---|
| `+0x00` | DWORD | zerado por `0x66006702` | confirmado; sem semântica |
| `+0x04` | DWORD | zerado pela inicialização dos sete DWORDs | confirmado; sem semântica |
| `+0x08` | DWORD | zerado na inicialização; lido por `0x6600B240` como ponteiro/base em um caminho | uso parcial confirmado |
| `+0x0C` | WORD (ao menos) | zerado na inicialização; lido como limite/contagem em `0x6600B240` | uso parcial confirmado |
| `+0x10` | DWORD | lido por `0x6600B17C` como ponteiro para estrutura aninhada | uso confirmado; produtor pendente |
| `+0x14` | DWORD | parte do bloco zerado | sem uso identificado |
| `+0x18` | DWORD | parte do bloco zerado | sem uso identificado |

O caminho `0x6600B1E1` também recupera TLS+0x18, valida um índice WORD entre 0 e `0x200` e encaminha a consulta para `0x6600B240`. Esse helper lê o DWORD em registro+8 e o WORD em registro+0x0C. Isso reforça que o registro contém estado de despacho indexado, mas não autoriza nomear o campo +8 como uma tabela específica sem recuperar todos os produtores.

### 21.4 Ligação exata com os descritores consultados por EVENT_SINK

O encadeamento agora está provado no nível dos acessos:

1. `0x660D6415` lê o descritor associado ao objeto e passa `[descriptor+8]` para `0x6600B161`.
2. `0x6600B161` obtém o bloco TLS corrente e passa `[tls_block+0x18]` para `0x6600B17C`.
3. `0x6600B17C` segue `[registro_TLS+0x10]`; se não for nulo, lê `[estrutura_aninhada+0x0C]` e compara o argumento recebido com `[ponteiro_lido+8]`.
4. Assim, o ponteiro em TLS+0x18 seleciona um registro por thread cuja estrutura aninhada participa de uma validação de identidade contra o campo descriptor+8 usado pelos acessores EVENT_SINK.

Isso fecha a origem do registro TLS e a participação dele na validação do descritor. **Não** fecha ainda o produtor do campo `registro_TLS+0x10`, o produtor de `estrutura_aninhada+0x0C), nem a correspondência de uma instância desse registro com cada um dos seis controles/callbacks do AlteraConfig.

### 21.5 Matriz de estado atualizada

| Questão | Estado |
|---|---|
| Setter de TLS+0x18 | **Localizado: `0x66006714`** |
| Callsite direto do setter | **Único encontrado: `0x66005CD1`** |
| Rotina que prepara o registro | **Localizada: `0x660066D3`** |
| Tamanho do registro armazenado | **Confirmado: `0x1C` bytes** |
| Cadeia de chamada até a inicialização | **Confirmada: `0x6600386D → 0x66005C2F → 0x660066D3/0x66006714`** |
| Uso de registro+8 e registro+0x0C | **Parcialmente confirmado por `0x6600B240`** |
| Uso de registro+0x10 na validação do descritor | **Confirmado em `0x6600B17C`** |
| Produtor de registro+0x10 | **Pendente** |
| Produtor da estrutura aninhada e do campo +0x0C nela | **Pendente** |
| Identidade com o wrapper EVENT_SINK de 24 bytes | **Não demonstrada** |
| Associação individual aos seis callbacks e cookies | **Pendente** |

### 21.6 Próximo passo

REV32-AM deve seguir os produtores e consumidores de `registro_TLS+0x10` e os acessos ao objeto aninhado em `0x6600B17C`. Em paralelo, recuperar o conteúdo completo de `0x6600B240` para fechar o uso de registro+8/+0x0C. Só depois procurar a ponte entre o registro TLS, o descritor de despacho (`descriptor+0x14`) e o campo executável `aux+0x18`. Não atribuir o registro TLS ao wrapper de 24 bytes nem aos cookies sem prova adicional.

`modPersistencia.bas` permanece preservado e sem alterações.


## 22. REV32-AM — correção do caminho de lookup e isolamento do validador TLS

Base: reanálise do fluxo de argumentos e dos blocos de destino em `capstone.asm`. Esta seção corrige a interpretação do helper `0x6600B240` no caminho chamado por `0x6600B1E1`.

### 22.1 Argumentos reais de `0x6600B240`

Em `0x6600B1E1`, depois de validar o índice WORD entre 0 e `0x200`, o código prepara os argumentos:

```asm
6600B222  push 1
6600B224  push dword ptr [ebp-8] ; índice normalizado
6600B227  push dword ptr [ebp+8] ; argumento do chamador
6600B22A  call 0x6600B240
```

Na convenção x86 observada, `0x6600B240` recebe:
- `[ebp+8]`: argumento/chave encaminhada pelo chamador;
- `[ebp+0x0C]`: índice WORD normalizado;
- `[ebp+0x10]`: flag fixa **1**.

Logo, o helper entra obrigatoriamente no ramo `edi != 0`, em `0x66020831`. A leitura de `[tls_block+0x18]`, `[registro+8]` e `[registro+0x0C]` em `0x6600B240` pertence ao ramo alternativo `edi == 0`, iniciado em `0x6600B257`; **não é executada nessa chamada de `0x6600B1E1`**.

### 22.2 Ramo efetivamente usado: lookup em tabela de 12 bytes

Com flag 1, `0x66020831`:
1. compara o índice com `0x100`;
2. chama `0x6600A0F3` para obter/validar o estado auxiliar;
3. se o resultado for não nulo, chama `0x660CDDB3` com argumento 5;
4. percorre registros com stride `0x0C`: WORD em `entry+0`, DWORD em `entry+4` e DWORD de resultado em `entry+8`;
5. compara a chave/índice com os campos do registro e devolve o DWORD em `entry+8`; um caminho opcional limpa o WORD em `entry+0`.

O conteúdo completo e o produtor dessa tabela ainda precisam ser resolvidos. Não se deve descrever o ramo como leitura da tabela em TLS+0x18.

### 22.3 Papel separado de `0x6600B17C`

O validador `0x6600B17C` é chamado diretamente pelo acessor em `0x660D63A4`, com:
- `[ebx+0x18]` como ponteiro de registro passado ao helper;
- `[descriptor+8]` como chave/identidade encaminhada ao validador.

Dentro de `0x6600B17C`, o helper segue `[record+0x10]`; se não nulo, segue `[nested+0x0C]` e compara o argumento com `[pointer+8]`. Essa validação continua demonstrada. Porém, o retorno de `0x6600B17C` é o próprio ponteiro `nested` (ou nulo), não o resultado do lookup de `0x6600B240`.

### 22.4 Correção explícita da seção REV32-AL

A afirmação anterior de que `0x6600B240` “usa registro+8 e registro+0x0C” como parte do caminho acionado por `0x6600B1E1` estava incompleta e induzia a erro. O acesso existe no ramo `edi==0`, mas o chamador `0x6600B1E1` passa flag 1. Portanto:
- o ramo TLS-base/count é **código existente, mas não executado nesse callsite**;
- o ramo executado faz lookup em tabela de registros de 12 bytes;
- a relação entre essa tabela e o registro TLS de 0x1C bytes não foi provada;
- o validador `0x6600B17C` permanece uma cadeia distinta e diretamente ligada ao descritor pelo acessor `0x660D63A4`.

### 22.5 Matriz de evidência corrigida

| Questão | Estado |
|---|---|
| Produtor de TLS+0x18 (`0x66006714`) | **Confirmado** |
| Objeto instalado tem 0x1C bytes (`0x660066D3`) | **Confirmado** |
| Campo record+0x10 é seguido pelo validador `0x6600B17C` | **Confirmado** |
| Validador compara argumento com ponteiro em nested+0x0C+8 | **Confirmado** |
| `0x6600B1E1` chama `0x6600B240` com flag 1 | **Confirmado** |
| Ramo executado de `0x6600B240` percorre tabela stride 0x0C | **Confirmado** |
| Ramo TLS-base/count de `0x6600B240` é usado por esse callsite | **Refutado pelo argumento flag=1** |
| Produtor da tabela stride 0x0C | **Pendente** |
| Produtor de record+0x10 e da estrutura aninhada | **Pendente** |
| Associação com wrapper EVENT_SINK de 24 bytes e seis callbacks | **Pendente** |

### 22.6 Próxima etapa — REV32-AN

Localizar o produtor/gestor da tabela stride `0x0C` consumida em `0x66020851..0x66020896`, resolver o contrato de `0x6600A0F3` e `0x660CDDB3`, e em paralelo rastrear stores para o campo `record+0x10` do registro TLS de 0x1C bytes. Manter separadas as duas cadeias: lookup indexado (`0x6600B240`) e validação de identidade (`0x6600B17C`).

`modPersistencia.bas` permanece preservado e sem alterações.


## 23. REV32-AN — contrato do lookup TLS, rotina de erro e produtor de record+0x10

### 23.1 Correção do enquadramento da tabela stride 0x0C

O ramo de `0x6600B240` selecionado por argumento `flag != 0` percorre entradas de 12 bytes em `0x66020851..0x66020896`. A leitura do fluxo confirma que, antes do loop, `0x6600B240` chama `0x6600A0F3`; se o indicador for verdadeiro, chama `0x660CDDB3` e continua com `ECX` como base e `EAX` como limite/quantidade retornada pelo estado TLS. Cada entrada é lida como:
- `entry+0`: WORD de seleção/estado; zero faz a entrada ser ignorada;
- `entry+4`: DWORD comparado com a chave recebida;
- `entry+8`: DWORD retornado quando há correspondência.

Quando `flag != 0`, a rotina zera o WORD em `entry+0` após obter o resultado, caracterizando consumo/invalidação da entrada. Não foi localizado nesta etapa um alocador de vetor independente nem um produtor que grave os três campos como uma tabela convencional. Portanto, “tabela” permanece uma descrição do padrão de iteração, não uma conclusão sobre uma alocação dinâmica separada.

### 23.2 Contrato observado de `0x6600A0F3`

A rotina:
1. chama `TlsGetValue([0x6610EE7C])`;
2. testa `[tls+0x24]`; se diferente de zero, segue o ramo alternativo de estado de erro;
3. caso contrário, chama `0x6600A11F` com o bloco TLS;
4. lê o byte retornado em `+0x28`, desloca dois bits à direita e mascara com 1.

O resultado normal é, assim, um indicador booleano derivado do bit 2 de `byte[estado_auxiliar+0x28]`, condicionado a `TLS+0x24 == 0`. Não é uma rotina de alocação ou preenchimento da tabela.

### 23.3 Contrato observado de `0x660CDDB3`

No caminho investigado, o chamador fornece o código `5`. A rotina usa o bloco TLS corrente e:
- prepara/normaliza as áreas TLS `+0x50` e `+0x60` por `0x660FEA4C`;
- seleciona a área `TLS+0x78`;
- chama `0x6600E194` e copia oito DWORDs de um registro-fonte para `TLS+0x78`, limpando a origem quando ela não coincide com o destino;
- processa os campos `+0x18` e `+0x1C` desse registro e chama `0x660D092E`;
- disponibiliza ao chamador o endereço `TLS+0x78` e o valor corrente de `TLS+0x10`.

Isso caracteriza uma operação de preparação/transferência de estado de erro por thread, não um construtor comprovado de array genérico. O loop stride `0x0C` consome a região obtida nesse contexto TLS; a semântica exata de cada entrada e a origem anterior dos valores ainda precisam de confirmação.

### 23.4 Origem do objeto instalado em `TLS+0x18` e campo `record+0x10`

A cadeia fechada nesta etapa é:
- `0x66005C2F` chama `0x660066D3`, passando como destino `[object+0x4C]`;
- `0x660066D3` aloca `0x1C` bytes, zera os sete DWORDs e chama `0x66006702`, que também inicializa os campos iniciais;
- `0x66005C2F` passa o ponteiro produzido a `0x66006714`;
- `0x66006714` grava esse ponteiro em `TLS+0x18`, quando há bloco TLS.

Logo, o objeto consultado por `0x6600B161`/`0x6600B17C` é criado no caminho de inicialização de `0x66005C2F`, tem tamanho `0x1C` e começa zerado. Em particular, `record+0x10` é zero na criação. `0x6600B17C` depois lê esse campo como ponteiro para uma estrutura aninhada e, quando não nulo, compara o argumento com o DWORD em `[nested+0x0C+8]`. O escritor posterior de `record+0x10` e o produtor da estrutura aninhada continuam não identificados.

### 23.5 Relação com EVENT_SINK e callbacks

Não há evidência suficiente para associar:
- a região TLS usada pelo lookup stride `0x0C`;
- o objeto de `0x1C` bytes instalado em `TLS+0x18`;
- o wrapper EVENT_SINK de `0x18` bytes criado por `0x660C957F`;
- os seis thunks de callbacks do AlteraConfig.

Os tamanhos, offsets e a presença de estado TLS não demonstram identidade entre essas estruturas. A associação fica **pendente**, sem atribuição especulativa a cookies ou descritores.

### 23.6 Estado e próximo passo — REV32-AO

| Item | Estado |
|---|---|
| `0x6600A0F3`: consulta booleana de estado TLS | **Contrato parcial confirmado** |
| `0x660CDDB3`: transferência/preparação de estado TLS de erro | **Contrato parcial confirmado** |
| Percurso de 12 bytes e consumo por zeragem de `entry+0` | **Confirmado** |
| Produtor anterior dos campos da região consumida | **Pendente** |
| Construtor do objeto TLS+0x18 (1C bytes) | **Confirmado** |
| Escritor posterior de `record+0x10` e produtor do objeto aninhado | **Pendente** |
| Associação a EVENT_SINK/seis callbacks/cookies | **Não demonstrada** |

Próxima etapa: rastrear os escritores do objeto TLS+0x18 após sua instalação, especialmente stores indiretos para `+0x10`, e os produtores da origem copiada por `0x660CDDB3`; em paralelo, verificar o ciclo de vida do estado TLS `+0x78` sem presumir que seja um vetor alocado separadamente.

`modPersistencia.bas` permanece preservado e sem alterações.


## 24. REV32-AO — produtor e ciclo de vida de `record+0x10`

### 24.1 Produtor identificado

O escritor inicial de `record+0x10` foi localizado no bloco `0x66020473..0x660204B1`, dentro do fluxo de registro/instalação de um contexto associado a uma interface:

1. `0x6600986F` localiza um registro auxiliar pelo identificador recebido.
2. O chamador obtém o bloco TLS e lê `esi = [tls+0x18]`.
3. `0x660092AB` constrói um nó associado ao objeto de origem. Calcula o tamanho como `0x18 + 20*n`, aloca pela rotina `0x6600653D`, guarda a interface/origem em `node+8` e prepara metadados e entradas adicionais de stride `0x14`.
4. Se a alocação foi bem-sucedida, o chamador lê o head antigo em `[record+0x10]`, grava o novo nó em `[record+0x10]` e encadeia o head anterior em `[new_node]` (`0x660204AB..0x660204B1`).

Portanto, `record+0x10` é a cabeça de uma **lista encadeada por thread** de nós de contexto; o primeiro DWORD de cada nó é o link para o nó anterior. O valor não é um ponteiro isolado para um único objeto imutável.

### 24.2 Contrato do nó e confirmação pelo validador

`0x660092AB` preenche, entre outros, os campos:
- `node+0x08`: objeto/interface de origem, com AddRef;
- `node+0x0C`: ponteiro de metadados derivado da origem;
- `node+0x10`: valor de contexto obtido do objeto associado;
- `node+0x14`: estado/flag inicial;
- `node+0x16`: WORD de contagem;
- `node+0x18) em diante: registros derivados da tabela de descritores, com stride `0x14`.

Isto explica a forma da validação em `0x6600B17C`: ela segue `record+0x10`, lê `node+0x0C` e compara a chave recebida com o DWORD em `[node+0x0C+8]`. A comparação verifica a identidade/chave do nó na lista; não é uma comparação com o wrapper EVENT_SINK de 24 bytes.

### 24.3 Remoção e liberação

`0x6600CFB0` percorre o head em `record+0x10`, compara a chave com os metadados do nó e, em caso de correspondência:
- lê o link seguinte em `[node]`;
- substitui `record+0x10` pelo link seguinte (`0x6600CFFE..0x6600D000`);
- chama `0x6600D011` para liberar os recursos do nó e sua referência de interface.

Há dois callsites diretos confirmados para `0x6600CFB0`: `0x6600CD25` e `0x6602043F`. O primeiro ocorre no fluxo de encerramento/limpeza de um contexto; o segundo ocorre no fluxo de substituição/remoção associado à operação de registro. Em ambos, o argumento é a chave usada para localizar o nó.

### 24.4 Distinção das estruturas

A investigação separa agora três padrões que não devem ser fundidos:
- lista TLS `record+0x10`: nós alocados com cabeçalho de 0x18 bytes e entradas derivadas com stride `0x14`;
- wrapper EVENT_SINK: objeto de 0x18 bytes criado por `0x660C957F`, com identidade de interface em `+0x10);
- região percorrida por `0x6600B240`: entradas de stride `0x0C`, cujo produtor/ciclo de vida independente ainda não está demonstrado.

A coincidência do offset `+0x10` não estabelece identidade estrutural. O nó da lista TLS contém uma interface/origem em `+0x08), metadados em `+0x0C) e dados próprios em `+0x10); o wrapper EVENT_SINK usa `+0x10) para guardar a interface original.

### 24.5 Relação com EVENT_SINK e os seis callbacks

O caminho `0x660092AB` usa metadados e descritores de interface e prepara entradas de stride `0x14`, mas não foi encontrada uma ligação direta entre esse nó e:
- a tabela de descritores lida por `EVENT_SINK_Invoke` (`0x660C98FE`);
- os cookies de `IConnectionPoint::Advise`;
- os seis thunks de callback do AlteraConfig.

Assim, o produtor de `record+0x10` está **confirmado**, mas a associação com os seis callbacks permanece **não demonstrada**.

### 24.6 Estado e próximo passo — REV32-AP

| Item | Estado |
|---|---|
| Produtor inicial de `record+0x10` | **Confirmado em 0x660204AB..0x660204B1** |
| Estrutura de nó e link anterior em `node[0]` | **Confirmado** |
| Validação de chave em `0x6600B17C` | **Compatível com metadados do nó** |
| Remoção do nó e atualização do head em `0x6600CFB0` | **Confirmado** |
| Liberação de recursos em `0x6600D011` | **Call confirmado; detalhes internos parciais** |
| Produtor da região de stride `0x0C` | **Pendente** |
| Ligação com EVENT_SINK/cookies/seis callbacks | **Não demonstrada** |

Próximo passo: fechar a rotina de alocação/liberação `0x6600653D` e o destrutor `0x6600D011), reconstruir a proveniência das entradas de stride `0x14) copiadas por `0x660092AB), e rastrear separadamente o buffer stride `0x0C` consumido por `0x6600B240`.

`modPersistencia.bas` permanece preservado e sem alterações.


## 25. REV32-AP — allocator e destrutor dos nós da lista TLS

### 25.1 Alocador `0x6600653D`

A rotina `0x6600653D` é um wrapper do alocador privado apontado por `[0x6610E688]):
- `0x6600544A` encaminha o tamanho para o método de alocação no vtable do objeto global (slot `+0x0C`);
- `0x6600656F` consulta o tamanho/área utilizável pelo método do mesmo objeto (slot `+0x18`);
- `0x6600653D` zera a área retornada e devolve o ponteiro.

Assim, o nó alocado por `0x660092AB` não é obtido por um `HeapAlloc` direto neste callsite; passa pelo alocador privado. O tamanho solicitado é `0x18 + 20*n`, seguido da inicialização a zero da área reportada pelo alocador.

### 25.2 Destrutor `0x6600D011`

O destrutor recebe o nó:
1. testa o bit 0 de `node+0x14`;
2. se ativo e `node+8) não nulo, decrementa o contador em `[node+8]+0x248) via `KERNEL32!InterlockedDecrement`;
3. chama `IUnknown::Release` no objeto armazenado em `node+8) (slot vtable `+8`);
4. chama `0x6600CEB5`, que devolve o bloco ao alocador privado pelo slot `+0x14).

A rotina de remoção `0x660D6337` também percorre a lista por `node[0]), compara a chave em `[node+0x0C+8]), religa o predecessor ao sucessor e chama `0x6600D011` para destruir o nó removido. Seu callsite observado em `0x660CE5D5` percorre uma lista de contextos associados a objetos auxiliares.

### 25.3 Limites da conclusão

O ciclo de vida da lista TLS está agora sustentado por:
- criação/preenchimento em `0x660092AB);
- inserção no head `record+0x10` em `0x660204AB..0x660204B1);
- busca/remoção por chave em `0x6600CFB0) e `0x660D6337);
- liberação em `0x6600D011) e retorno ao alocador em `0x6600CEB5).

Isto fecha o ciclo de vida dos nós da lista, mas **não** fecha a origem da região stride `0x0C` percorrida por `0x6600B240`. Também não prova que os nós sejam wrappers EVENT_SINK nem que representem os seis callbacks do AlteraConfig.

### 25.4 Próximo passo — REV32-AQ

Rastrear quem inicializa e preenche a região stride `0x0C` antes do lookup em `0x6600B240`, identificando os escritores dos campos `+0`, `+4` e `+8`, além do responsável por zerar/liberar o buffer. Em paralelo, seguir a proveniência dos dados que `0x660092AB` copia para suas entradas de stride `0x14`, sem misturar as duas estruturas.

`modPersistencia.bas` permanece preservado e sem alterações.


## 26. REV32-AQ — revisão do dispatch do lookup stride 0x0C

### 26.1 Correção da interpretação do argumento `flag`

A releitura integral do fluxo `0x6600B240` e do bloco `0x66020831..0x66020896` exige corrigir a conclusão simplificada de REV32-AM. `flag=1` **não** força sempre o caminho especial:
- se `index < 0x100`, o fluxo salta diretamente para `0x6600B257`, o mesmo caminho-base usado quando `flag=0`;
- se `index >= 0x100), consulta `0x6600A0F3`;
- se o indicador retornado for zero, também volta ao caminho-base;
- somente se `index >= 0x100` e o indicador for diferente de zero chama `0x6600CDDB3` com código 5 e segue o caminho especial.

Como `0x6600B1E1` passa `flag=1` e normaliza o índice para o intervalo 0..0x200, esse callsite usa o lookup-base para índices abaixo de 0x100; a rota especial só é possível para índices a partir de 0x100 e quando a condição TLS se confirma.

### 26.2 Origem-base do buffer stride 0x0C

No caminho-base (`0x6600B257)):
- obtém o bloco TLS por `TlsGetValue([0x6610EE7C])`
- carrega o objeto de contexto em `[tls+0x18]`
- carrega a base do buffer em `[context+8]`
- lê a contagem como WORD assinado em `[context+0x0C]`.

O loop em `0x66020851..0x66020896` percorre essa base com stride `0x0C`.  Logo, o buffer normal não é a lista encadeada `record+0x10` documentada em REV32-AO; é um array referenciado por `context+8`, com contagem em `context+0x0C`. O objeto de contexto é o registro de 0x1C bytes alocado por `0x660066D3` e instalado em `TLS+0x18` por `0x66006714`.

### 26.3 Caminho especial e limite atual

Quando a condição especial se confirma, `0x660CDDB3` (código 5) prepara o estado auxiliar TLS utilizado por esse ramo; o loop conserva o mesmo formato de entrada de 12 bytes. Ainda é necessário fechar com precisão a proveniência dos valores de ECX/EAX no ramo especial e o papel exato da região TLS auxiliar, sem presumir que ela seja o produtor do array-base.

### 26.4 Estado e próximo passo — REV32-AR

| Item | Estado |
|---|---|
| Buffer-base: ponteiro em `context+8` | **Consumidor confirmado; produtor pendente** |
| Contagem: WORD assinado em `context+0x0C` | **Consumidor confirmado; escritor pendente** |
| Stride `0x0C` do array-base | **Confirmado** |
| Regra de seleção: índice < 0x100 | **Lookup-base** |
| Regra de seleção: índice >= 0x100 e `A0F3 != 0` | **Caminho especial via `CDDB3(5)`** |
| Relação com lista `record+0x10` | **Estruturas distintas** |
| Associação a EVENT_SINK/seis callbacks | **Não demonstrada** |

Próxima etapa: localizar stores para `context+8` e para o WORD `context+0x0C`, identificar quem aloca/preenche/libera o array de 12 bytes e mapear os callsites que constroem o contexto TLS. A investigação do caminho especial deve permanecer separada até resolver o contrato de retorno de `0x6600CDDB3`.

`modPersistencia.bas` permanece preservado e sem alterações.


## 27. REV32-AR — produtor confirmado do array TLS de stride 0x0C

### 27.1 Produtor e callsite

O produtor do array-base foi localizado em `0x660D3F63`, chamado diretamente por `0x660D3B7C`. A rotina:
1. obtém o contexto corrente em `[TLS+0x18]);
2. lê a capacidade WORD em `context+0x0C) e o ponteiro do array em `context+8);
3. percorre os slots com stride `0x0C), procurando o primeiro cujo WORD em `entry+0) seja zero;
4. se não houver slot livre, solicita um novo bloco para `(capacidade+8)*0x0C) bytes via `0x660D13E9), atualiza `context+8) e aumenta a capacidade em oito slots;
5. grava a nova entrada no slot selecionado.

Isto fecha o produtor do array normal. O valor de `context+0x0C) é **capacidade alocada em slots**, não necessariamente o número de entradas ativas: o produtor procura slots vazios dentro da capacidade e só aumenta a capacidade quando todos estão ocupados.

### 27.2 Layout confirmado de cada entrada

O bloco final de escrita em `0x660D3FF1..0x660D4001) confirma:
- `entry+0): WORD identificador/índice recebido no segundo argumento;
- `entry+4): DWORD do primeiro argumento;
- `entry+8): DWORD do terceiro argumento.

O WORD zero em `entry+0) é o marcador de slot livre. O lookup em `0x66020851..0x66020896) lê os mesmos campos e usa `entry+8) como resultado. Quando chamado com modo de consumo, zera o WORD inicial, devolvendo o slot ao conjunto de livres.

### 27.3 Crescimento do array

`0x660D13E9` encaminha a realocação ao método do alocador privado em `[0x6610E688]), slot vtable `+0x10). A chamada recebe o ponteiro antigo e o novo tamanho; o produtor instala o ponteiro retornado em `context+8). O crescimento é em blocos de oito entradas, cada uma com 12 bytes.

### 27.4 Ciclo de vida ainda pendente

Está confirmado:
- alocação inicial do contexto de 0x1C bytes em `0x660066D3);
- instalação do contexto em `TLS+0x18);
- alocação/realocação do array por `0x660D3F63) e `0x660D13E9);
- liberação lógica de slots pelo zero em `entry+0).

Ainda falta identificar o ponto de teardown que libera o array apontado por `context+8) e o próprio contexto de 0x1C bytes. A limpeza geral do bloco TLS em `0x6600DF99) e `0x6600E17C) não basta, isoladamente, para provar que libera esse array específico.

### 27.5 Relação com a lista `record+0x10) e EVENT_SINK

O array stride `0x0C) e a lista encadeada em `record+0x10) são estruturas diferentes:
- array: slots fixos de 12 bytes, capacidade em `context+0x0C), ponteiro em `context+8);
- lista: nós variáveis alocados com `0x18 + 20*n), link no DWORD inicial e head em `record+0x10).

Nenhum dos dois foi associado diretamente ao wrapper EVENT_SINK de 24 bytes, aos cookies Advise ou aos seis callbacks do AlteraConfig.

### 27.6 Próximo passo — REV32-AS

Rastrear o teardown do contexto TLS: localizar quem zera/libera `context+8), quem libera o objeto de 0x1C bytes instalado em `TLS+0x18), e se há um caminho de cleanup parcial ao substituir o array. Em paralelo, mapear os três argumentos de `0x660D3F63` nos callsites e confirmar a semântica de cada chave/valor a partir dos produtores.

`modPersistencia.bas` permanece preservado e sem alterações.


## 28. REV32-AS — teardown do array TLS e do contexto de 0x1C bytes

### 28.1 Destrutor do array: `0x6600E1D4`

A rotina `0x6600E1D4` recebe o contexto de 0x1C bytes. Lê a capacidade WORD em `context+0x0C) e o ponteiro do array em `context+8). Há dois casos:
- capacidade <= 0: libera diretamente o ponteiro do array por `0x6600CEB5), zera `context+8) e zera a capacidade;
- capacidade > 0: percorre exatamente a quantidade de slots indicada pela capacidade, com stride `0x0C). Para cada slot cujo WORD `entry+0) seja diferente de zero, usa `entry+8) para obter o objeto/descritor associado, chama `0x660D4B5C` para desfazer o recurso vinculado e chama `0x660D6268` com `entry+4` para fechar/liberar o identificador. Se o objeto vinculado for o head de uma lista de recursos, limpa o head correspondente. Depois libera cada objeto de entrada e, ao terminar o loop, libera o próprio array por `0x6600CEB5), zera `context+8) e `context+0x0C).

A rotina `0x6600E1BF` chama `0x6600E1D4` e em seguida libera o bloco de contexto por `0x6600CEB5`. Portanto, array e contexto têm destruição explícita e ordenada: primeiro os recursos/slots e o array, depois o contexto de 0x1C bytes.

### 28.2 Callsite de teardown do contexto

O callsite direto identificado é `0x6600DE84`, dentro de `0x6600DE54`:
- lê o ponteiro em `parent+0x4C);
- se não nulo, chama `0x6600E1BF`;
- zera `parent+0x4C).

A instalação TLS é feita em `0x66005CD1`, imediatamente após a criação do contexto por `0x660066D3). Assim, o mesmo contexto armazenado no campo do objeto-pai e publicado em `TLS+0x18` é destruído pelo fluxo de limpeza do objeto-pai. A liberação do índice TLS/bloco de thread é coordenada pelo fluxo de limpeza mais amplo, mas não é necessário inferir que `TlsFree` destrua o array: a liberação específica está no destrutor `0x6600E1D4).

### 28.3 Semântica de `0x660D4B5C`

A rotina `0x660D4B5C` usa os campos do registro associado (`+4), `+0x0C), `+0x1C)) para remover/desfazer o recurso registrado por `0x660D623E`/`0x660D6227). Quando a remoção não retorna o estado esperado, consulta `0x660D400B) e marca `entry+0x1C = 1) como condição de erro/cleanup incompleto. Não é apenas um free de memória; faz a desassociação do recurso antes da liberação do slot.

### 28.4 Estado TLS auxiliar `+0x78)

A rotina `0x6600E17C` chama `0x6600E194` para os oito DWORDs em `TLS+0x78). `0x6600E194` libera referências nos DWORDs `+4), `+8) e `+0x0C) e zera os oito DWORDs do bloco. Se o primeiro DWORD do bloco não é zero, `0x6600E17C` chama `0x660D8D63`, que é um wrapper de `IUnknown::Release` para o objeto apontado, e zera o primeiro DWORD. Portanto, o estado de erro TLS preparado por `0x6600CDDB3` também tem cleanup explícito; ele não deve ser confundido com o array-base em `context+8).

### 28.5 Estado consolidado

| Item | Estado |
|---|---|
| Alocação/realocação do array stride `0x0C` | **Confirmada** |
| Crescimento em oito slots | **Confirmado** |
| Cleanup por slot e desassociação de recurso | **Confirmado em `0x6600E1D4`** |
| Liberação física do array | **Confirmada por `0x6600CEB5`** |
| Zerar ponteiro/capacidade do contexto | **Confirmado** |
| Liberação do contexto de 0x1C bytes | **Confirmada em `0x6600E1BF`** |
| Callsite de teardown do campo parent+0x4C | **Confirmado em `0x6600DE84`** |
| Cleanup de TLS+0x78 | **Confirmado em `0x6600E17C`/`0x6600E194`** |
| Associação com EVENT_SINK/seis callbacks | **Não demonstrada** |

### 28.6 Próximo passo — REV32-AT

Mapear os callsites de `0x660D3F63` e os argumentos que alimentam os três campos do slot; reconstruir quem cria o objeto associado em `entry+8), como o identificador `entry+4) é obtido e qual API/objeto é desfeito por `0x660D4B5C`. Depois comparar esses produtores com o registro de descritores EVENT_SINK e com os seis callbacks do AlteraConfig. A comparação deve usar chaves, interfaces e fluxos de criação concretos, não apenas offsets coincidentes.

`modPersistencia.bas` permanece preservado e sem alterações.


## 11. Readback independente AC-R49/AC-R50 — reconciliação dos slots do executável

Em 2026-12-19 foi concluída a execução Ghidra AC-R49/AC-R50 no run `50461314221` (job `155701322230`, conclusão `success`). O artefato `rea-alteraconfig-ghidra-50461314221-1.zip` tem 973.581 bytes e SHA-256 `ba9472c676445d82badad4d22064d8c08057ee54e210973f4505160e77816c3c`. O PE analisado manteve SHA-256 `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`; não foi executado nem modificado.

### 11.1 Recontagem dos três slots IUnknown

Os arquivos `ac-r49/pointer-hits.tsv` e `ac-r49/target-references.tsv` registram exatamente 35 células distintas para cada destino:
- `00401D50`: 35;
- `00401D56`: 35;
- `00401D5C`: 35.

A contagem reconcilia com os 35 registros de controle (25 em frmConfigura e 10 em frmVBGuard) documentados em REV32-AB.

### 11.2 Seis células aux+0x18 observadas no PE

O mesmo readback identificou os seis campos não nulos em endereços de célula, separados dos endereços dos thunks e dos destinos finais:

| Controle | Base auxiliar inferida | aux+0x18 (célula) | Valor da célula (thunk) | Destino |
|---|---:|---:|---:|---:|
| frmConfigura / cmdOk | `00403864` | `0040387C` | `00403C38` | `004071F0` |
| frmConfigura / optLoto | `004035A0` | `004035B8` | `00403C6C` | `0040AB30` |
| frmConfigura / optLotoMania | `00403788` | `004037A0` | `00403C79` | `0040AE30` |
| frmVBGuard / cmdAcao | `00402948` | `00402960` | `00402D3E` | `0040D200` |
| frmVBGuard / cmdEmail | `00402B14` | `00402B2C` | `00402D24` | `0040C730` |
| frmVBGuard / cmdImprimir | `00402CC8` | `00402CE0` | `00402D65` | `0040D530` |

A base auxiliar foi calculada como `célula aux+0x18 - 0x18`; os três slots IUnknown são os endereços base+0x0C, base+0x10 e base+0x14. Os destinos finais foram confirmados pelos saltos incondicionais dos thunks.

**Reconciliação de endereço:** o checkpoint AC-R49 anterior registrou `004037A8` como `table_entry` para optLotoMania. O readback identifica inequivocamente `004037A0` como a célula que contém o thunk `00403C79`. Esses campos não devem ser tratados como sinônimos; a relação com a entrada externa em `004037A8` ainda precisa de rastreamento.

Os 29 campos nulos permanecem respaldados pela enumeração anterior REV32-AB. O scanner AC-R49 procura valores-alvo não nulos e não é, isoladamente, um contador de campos zero.

### 11.3 Raízes e descritores correlatos AC-R50/AC-R51

A exportação bruta de `00402D80` e `00402E00` confirmou 96 bytes por região, com DWORDs e referências de célula/valor. O bloco `00402E00` contém três pontos referenciados: `00402E00`, `00402E28` e `00402E50`. Os bytes ao redor de `00403200`, `00403260` e `004032B0` mostram referências a esses pontos, ao descritor `00402D80` e ao trio `00401D50/56/5C`.

Em `00403200`, o primeiro DWORD é `00403C8E`, cujo thunk salta para `0040B130`; os DWORDs seguintes incluem referências a `00402E00`, `00402D80` e ao trio IUnknown. Esse caminho deve permanecer separado dos seis slots `aux+0x18`: `00403C8E → 0040B130` não é um dos seis callbacks enumerados em REV32-AB.

Os dados de `00402E00` incluem ponteiros para regiões com sequências de 16 bytes compatíveis em tamanho com GUIDs/IIDs e strings ASCII `Label3` e `Frame2`. A identidade das interfaces, coclasses e propriedades não foi atribuída. O layout e o consumidor dos descritores continuam pendentes.

### 11.4 Estado atualizado

- **Confirmado/reconciliado:** 35 trios IUnknown, seis células `aux+0x18`, seis thunks e seis destinos de aplicação.
- **Parcial:** raiz estática de metadados em `00403200/00403260/004032B0` e descritores em `00402D80/00402E00`.
- **Pendente:** binder runtime que recebe os descritores e conecta os EVENT_SINK; IID de evento por controle; cookies individuais; Unadvise dos mesmos sinks; sequência AddRef/Release do ciclo de vida.
- **Não inferir:** que o caminho `IPropertyNotifySink` de REV32-AC seja o binder dos eventos Click; que o wrapper `0x660C9A43` seja o binder; ou que o callback `0040B130` pertença aos seis slots `aux+0x18`.

Os relatórios de readback e checkpoints específicos são `AC-R50_READBACK_DESCRITORES_2026-12-19.md`, `AC-R50_CHECKPOINT.json`, `AC-R51_RAIZ_REGISTRO_DESCRITORES_2026-12-19.md`, `AC-R51_CHECKPOINT.json` e `REV32-AD_BINDER_EVENT_SINK_RECONCILIADO_2026-12-19.md`.

**Conclusão:** o binder estático do lado do executável está mais bem delimitado e os seis callbacks estão reconciliados com as células `aux+0x18`. O binder runtime e os cookies continuam abertos; REV32-AD permanece parcial nesse escopo.


## 12. Callback auxiliar 00403C8E → 0040B130: ordinal 601 resolvido

O lookup de exports foi estendido para o ordinal 601 e executado contra a cópia exata de `MSVBVM60.DLL` (SHA-256 `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`).

Resultado direto da export table:
- ordinal `601` = `rtcArray`;
- RVA `0x00103B44`;
- VA `0x66103B44`;
- 635 exports nomeados na tabela consultada;
- workflow run `50462253039`, conclusão `success`, artefato ID `17299531144`.

O corpo em `0x66103B44` lê dois argumentos de pilha, usa o primeiro DWORD do segundo argumento por meio do helper `0x66106597`, prepara um bloco VARIANT de 16 bytes com `vt=0x200C` (`VT_ARRAY | VT_VARIANT`) e copia os quatro DWORDs ao destino recebido no primeiro argumento. A função retorna limpando oito bytes de argumentos.

No executável, `FUN_0040B130` chama ordinal 601 em `0040B575`, passando `[EBP-0x20]` como destino e `[EBP-0x24]` como origem/descritor. A rotina havia preparado e preenchido um array por `__vbaRedim` e operações Variant. Depois chama `__vbaErase` sobre a estrutura de origem e `__vbaVarMove` em `0040B58E`, movendo o Variant global `0040E038` para `[EBP-0x20]`.

Isso resolve o nome da chamada ordinal, mas não a finalidade do array, o significado de seus elementos ou a semântica global de `0040E038`. A movimentação final não deve ser rotulada como retorno funcional sem provar a convenção e os callers. O caminho `00403C8E → 0040B130` continua separado dos seis callbacks `aux+0x18`.

Relatório/checkpoint: `AC-R52_ORDINAL_601_RUNTIME_2026-12-19.md` e `AC-R52_CHECKPOINT.json`.


## REV32-AD — atualização AC-R53: dois handlers Form.Load

O readback Ghidra corrigido do run [50463998447](https://github.com/alexoaraujo/sorteio/actions/runs/50463998447), artefato ID `17300326461`, confirma duas cadeias independentes:

- frmConfigura.Form: célula `00403C45`; thunk `00403C4D` com `JMP 00408430`; destino `FUN_00408430`.
- frmVBGuard.Form: célula `00402D72`; thunk `00402D7A` com `JMP 0040D5C0`; destino `FUN_0040D5C0`.

Os destinos estão em memória executável e associados a funções Ghidra. A confirmação é específica à ligação Form.Load e não altera a classificação de REV32-AD quanto ao binder runtime: identificação dos IIDs de evento, cookies Advise/Unadvise, AddRef/Release e lifecycle continuam pendentes. O caminho `IPropertyNotifySink` permanece distinto até prova de identidade.

O hash do PE no artefato coincide com o baseline; nenhum código foi executado ou modificado.
