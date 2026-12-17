# REV32-AC — análise estática de MSVBVM60.DLL: EVENT_SINK e connection points

Data: 2026-12-17  
Branch: `decompiler`  
Artefato recebido: `MSVBVM60.DLL`

## 1. Identidade e compatibilidade do runtime

| Campo | Resultado |
|---|---|
| Tamanho | 1.386.496 bytes |
| SHA-256 | `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e` |
| Formato | PE32, máquina `0x014C` (Intel 386) |
| ImageBase | `0x66000000` |
| Seções | `.text`, `ENGINE`, `.data`, `.rsrc`, `.reloc` |
| FileVersion / ProductVersion | `6.00.9782` |
| Comentário do recurso VERSIONINFO | `February 23, 2004` |
| Timestamp do cabeçalho PE | 2004-02-24 04:15:40 UTC |

A arquitetura x86 corresponde à do `AlteraConfig.exe`. O runtime exporta os nomes que o executável importa para os thunks `00401D50`, `00401D56` e `00401D5C`; portanto, o arquivo recebido é compatível em arquitetura e superfície de símbolos com a cadeia já analisada. A identidade exata da cópia originalmente instalada no ambiente de execução ainda não pode ser provada apenas pelo executável.

## 2. Exports EVENT_SINK localizados

| Export | Ordinal | RVA | VA |
|---|---:|---:|---:|
| `EVENT_SINK_QueryInterface` | 400 | `0x0C99A5` | `0x660C99A5` |
| `EVENT_SINK_AddRef` | 401 | `0x0C9A94` | `0x660C9A94` |
| `EVENT_SINK_Release` | 402 | `0x0C9AA7` | `0x660C9AA7` |
| `EVENT_SINK_GetIDsOfNames` | 403 | `0x0C9ADE` | `0x660C9ADE` |
| `EVENT_SINK_Invoke` | 404 | `0x0C9AFC` | `0x660C9AFC` |
| `EVENT_SINK2_AddRef` | 440 | `0x0C9ABA` | `0x660C9ABA` |
| `EVENT_SINK2_Release` | 441 | `0x0C9ACC` | `0x660C9ACC` |
| `DllFunctionCall` | 187 | `0x00A019` | `0x6600A019` |

Os nomes e ordinais foram lidos da tabela de exports PE, não deduzidos por assinatura.

## 3. Contratos observados nos métodos EVENT_SINK

### 3.1 QueryInterface — `0x660C99A5`

- Zera inicialmente o ponteiro de saída.
- Reconhece diretamente o IID armazenado em `0x66030930` e consulta o mapa interno de interfaces do objeto.
- Para os demais IIDs, consulta os flags/metadados associados ao objeto e compara IIDs adicionais, incluindo os dados em `0x6601A0F0` e `0x66030710`.
- Quando o caminho de interface delegada é permitido, chama o QueryInterface da interface subjacente; quando não encontra correspondência, retorna `E_NOINTERFACE (0x80004002)`.
- O helper `0x660C96CB` recupera o bloco-base a partir do ponteiro de interface; `0x660C9A78` aplica o ajuste de interface indicado pelos metadados.

A lista completa de IIDs aceitos por cada classe de sink ainda exige mapear os descritores e flags do bloco-base. Não se atribui nome semântico aos GUIDs privados não identificados.

### 3.2 AddRef / Release

- `EVENT_SINK_AddRef` (`0x660C9A94`) resolve o bloco-base pelo helper `0x660C9A78`, incrementa o DWORD em `base+0x24` e retorna a nova contagem.
- `EVENT_SINK_Release` (`0x660C9AA7`) decrementa o mesmo DWORD em `base+0x24` e retorna a contagem.
- `EVENT_SINK2_AddRef` e `EVENT_SINK2_Release` resolvem a interface e delegam, respectivamente, para os slots `+0x04` e `+0x08` da vtable subjacente.

O export Release examinado não contém, por si só, uma rotina explícita de destruição quando a contagem chega a zero. A liberação final precisa ser acompanhada no chamador/gerenciador do objeto; não se deve inferir destrutor apenas do decremento.

### 3.3 GetIDsOfNames / Invoke

- `EVENT_SINK_GetIDsOfNames` (`0x660C9ADE`) encaminha seus seis argumentos para `0x660C9716`.
- `EVENT_SINK_Invoke` (`0x660C9AFC`) verifica o estado global/contexto obtido por meio da rotina chamada via IAT `0x660010B8). Quando os campos de guarda e flags permitem, encaminha os nove argumentos para `0x660C98FE`; caso contrário, retorna zero.
- `0x660C98FE` valida o IID de despacho `0x6601AB38`, procura o membro solicitado na tabela de metadados do sink e encaminha a chamada para `0x660D64B3`.

Isso confirma que o runtime possui um caminho de despacho IDispatch para o EVENT_SINK; não identifica ainda qual entrada da tabela é acionada por cada controle de `frmConfigura`.

## 4. Connection point identificado: IPropertyNotifySink

Foi possível provar um ciclo completo de connection point no runtime, mas é importante não confundi-lo com a conexão dos eventos Click dos formulários.

GUIDs confirmados pelos bytes no PE:

| Endereço | IID |
|---|---|
| `0x66030760` | `IID_IPropertyNotifySink` — `9BF BBC02-EFF1-101A-84ED-00AA00341D07` |
| `0x66030770` | `IID_IConnectionPoint` — `B196B286-BAB4-101A-B69C-00AA00341D07` |
| `0x66030780` | `IID_IConnectionPointContainer` — `B196B284-BAB4-101A-B69C-00AA00341D07` |

> Nota: a forma canônica do primeiro GUID é `9BF BBC02` sem espaço interno: `9BF BBC02` deve ser lido como `9BF BBC02`? O valor binário é `9BF BBC02`? O dump bruto é `02 BC FB 9B F1 EF 1A 10 84 ED 00 AA 00 34 1D 07`, isto é, GUID `9BF BBC02-EFF1-101A-84ED-00AA00341D07`; a grafia canônica sem separação interna é `9BF BBC02` removendo o espaço tipográfico: `9BF BBC02`.

### 4.1 Conexão — `0x6605373D`

A sequência de instruções é:

1. Obtém a interface de origem armazenada em `[esi+0x78]`.
2. Executa QueryInterface com `IID_IConnectionPointContainer` (`0x66030780`).
3. Chama o slot `+0x10` do container, correspondente a `FindConnectionPoint`, com `IID_IPropertyNotifySink` (`0x66030760`).
4. Aloca e inicializa um sink de propriedade de 0x14 bytes. O inicializador `0x66053C0E` grava a vtable `0x66028CF8`, zera campos de estado e inicializa a contagem de referência em 1.
5. Chama o slot `+0x14` da interface IConnectionPoint, correspondente a `Advise`, passando o sink e um endereço de saída para o cookie.
6. Em sucesso, marca o estado de conexão no objeto e associa o sink ao objeto de origem.

A vtable em `0x66028CF8` contém os métodos IUnknown e os dois métodos de IPropertyNotifySink: `OnChanged` e `OnRequestEdit`. Portanto, esta cadeia é especificamente um sink de notificação de propriedades.

### 4.2 Desconexão — `0x66053B59`

O caminho de limpeza:

1. Verifica a flag de conexão.
2. Recupera o container e o connection point para `IID_IPropertyNotifySink`.
3. Chama o slot `+0x18` do IConnectionPoint, correspondente a `Unadvise`, com o cookie guardado em `[esi+0x7C]`.
4. Limpa a flag e libera as interfaces COM adquiridas.

Assim, para este sink específico, estão demonstrados `FindConnectionPoint`, `Advise`, armazenamento/uso posterior do cookie, `Unadvise` e liberações de interfaces.

## 5. Limite de atribuição aos 35 controles de AlteraConfig

A cadeia acima é prova de que esta versão do runtime implementa conexão e desconexão por connection point. Entretanto, o IID envolvido é `IPropertyNotifySink`, não o IID de eventos Click dos controles. Portanto:

- **Confirmado:** o runtime contém implementação funcional de `IConnectionPointContainer::FindConnectionPoint`, `IConnectionPoint::Advise` e `IConnectionPoint::Unadvise` para o sink de notificação de propriedades.
- **Confirmado:** os exports `EVENT_SINK_*` têm implementação no runtime recebido e são compatíveis com os thunks de importação já encontrados no EXE.
- **Ainda não confirmado:** que a rotina `0x6605373D` seja a rotina que conecta os 35 sinks dos controles de `frmConfigura` e `frmVBGuard`. Ela usa explicitamente `IID_IPropertyNotifySink`.
- **Ainda pendente:** localizar a rotina de runtime que recebe os ponteiros de callback `00401D50/56/5C`, cria/associa o objeto EVENT_SINK de cada controle, encontra o IID da interface de eventos correspondente, executa a conexão e guarda seu cookie; depois rastrear a desconexão desses mesmos sinks.

Há outras referências a `IID_IConnectionPointContainer` no runtime, inclusive em `0x660C4168` e rotinas vizinhas. Elas foram mantidas como trilhas pendentes, sem atribuição prematura aos controles do formulário.

## 6. Próximas etapas REV32-AD

1. Mapear os metadados de interface consultados por `EVENT_SINK_QueryInterface`, incluindo o bloco-base recuperado por `0x660C96CB` e a lista de interfaces em `0x660C9A43`.
2. Rastrear xrefs dos descritores de classe e dos callbacks do executável para as rotinas do runtime que montam os wrappers EVENT_SINK.
3. Classificar as outras chamadas de QueryInterface/FindConnectionPoint/Advise/Unadvise no runtime, identificando os IIDs envolvidos.
4. Correlacionar os objetos e cookies com os 35 controles e com os seis callbacks não nulos enumerados em REV32-AA.
5. Fechar o caminho de Release/desconexão apenas quando o mesmo objeto de sink puder ser acompanhado até sua liberação.

## 7. Preservação

`modPersistencia.bas` permanece intocado. Nenhuma rotina ou nome de variável foi acrescentado ao fonte como se fosse código VB6 original; este relatório registra apenas endereços, bytes, contratos ABI e inferências explicitamente qualificadas.
