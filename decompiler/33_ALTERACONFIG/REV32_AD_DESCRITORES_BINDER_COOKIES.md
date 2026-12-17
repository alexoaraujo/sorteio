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
