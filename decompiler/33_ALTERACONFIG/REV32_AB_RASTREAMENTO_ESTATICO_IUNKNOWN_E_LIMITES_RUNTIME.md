# REV32-AB — rastreamento estático dos EVENT_SINK e limite do ciclo runtime

**Branch:** `decompiler`  
**Base:** `21c7bdf38e3c16ad48f3dd78584276552670d216` (REV32-AA)  
**Binário analisado:** `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/AlteraConfig.exe`  
**Fontes consultadas:** `frmConfigura.frm`, `frmVBGuard.frm`, `modVBGuard.bas`, `Project.vbp`.  
**Preservação:** nenhum fonte recomposto foi alterado; `modPersistencia.bas` permanece intacto.

## 1. Objetivo

Aprofundar a ligação entre as estruturas auxiliares de controles e a interface IUnknown do runtime VB6, verificar referências estáticas aos thunks e distinguir o que pode ser provado pelo executável do que depende do código interno de `MSVBVM60.DLL`.

## 2. Resultado consolidado das duas tabelas

A tabela de `frmConfigura` tem 25 registros e a de `frmVBGuard` tem 10 registros. Para cada um dos 35 registros, a estrutura auxiliar individual contém o mesmo cabeçalho de três funções:
- campo `+0x0C`: `00401D50`;
- campo `+0x10`: `00401D56`;
- campo `+0x14`: `00401D5C`.

Os três destinos são thunks IAT que apontam, respectivamente, para `MSVBVM60.DLL!EVENT_SINK_QueryInterface`, `EVENT_SINK_AddRef` e `EVENT_SINK_Release`. A igualdade foi verificada para os 35 cabeçalhos, não apenas em amostras.

O campo `+0x18` individual contém seis callbacks não nulos, todos com destino único:
| Formulário | Controle | Thunk | Destino | Procedimento |
|---|---|---:|---:|---|
| frmConfigura | cmdOk | `00403C38` | `004071F0` | `cmdOk_Click` |
| frmConfigura | optLoto | `00403C6C` | `0040AB30` | `optLoto_Click` |
| frmConfigura | optLotoMania | `00403C79` | `0040AE30` | `optLotoMania_Click` |
| frmVBGuard | cmdAcao | `00402D3E` | `0040D200` | `cmdAcao_Click` |
| frmVBGuard | cmdEmail | `00402D24` | `0040C730` | `cmdEmail_Click` |
| frmVBGuard | cmdImprimir | `00402D65` | `0040D530` | `cmdImprimir_Click` |

Não há destinos compartilhados entre esses seis callbacks. Os demais 29 campos `+0x18` são nulos.

## 3. Xrefs dos três métodos EVENT_SINK

A varredura de referências de 32 bits ao IAT identificou:
- `004010F8` (QueryInterface) referenciado no corpo do thunk `00401D50`;
- `004010B8` (AddRef) referenciado no corpo do thunk `00401D56`;
- `004010EC` (Release) referenciado no corpo do thunk `00401D5C`.

As referências aos endereços dos três thunks de método, por sua vez, estão nos cabeçalhos das 35 estruturas auxiliares. Isso estabelece uma cadeia estática completa:
`registro do controle → estrutura auxiliar → trio IUnknown → importação EVENT_SINK do runtime`.

Não foi encontrada chamada direta no código de aplicação para `EVENT_SINK_QueryInterface`, `EVENT_SINK_AddRef` ou `EVENT_SINK_Release`; os endereços da IAT são consumidos pelos três thunks comuns. Esse padrão é consistente com o runtime chamando os métodos através do cabeçalho da interface, mas não prova em qual ponto o runtime cria ou registra o sink.

## 4. Evidência de inicialização dos formulários

O `Project.vbp` declara:
- startup `frmConfigura`;
- `frmConfigura.frm` e `frmVBGuard.frm`;
- módulo `modVBGuard.bas);
- referência OLE Automation `stdole2.tlb`;
- sem referência declarada a uma typelib privada que permita nomear uma coclasse de sink.

Os arquivos `.frm` expõem a declaração dos controles e os eventos de código, mas não incluem uma implementação VB6 explícita de `IConnectionPointContainer`, `FindConnectionPoint` ou `Advise`. O `modVBGuard.bas` contém lógica de diagnóstico e usa um objeto auxiliar global em `0040E3CC`; a criação desse objeto por `__vbaNew2` em `0040B70E` é uma cadeia separada e não deve ser confundida com a criação dos 35 sinks de eventos.

O código de `frmVBGuard` confirma que:
- `cmdAcao_Click` trata o índice do botão;
- `cmdEmail_Click` executa a composição/envio do relatório por MAPI;
- `cmdImprimir_Click` é o destino do callback do botão de impressão.

Esses procedimentos são consumidores dos eventos depois que a conexão já existe; nenhum deles contém o mecanismo de criação/conexão do sink.

## 5. Por que a sequência de conexão não pode ser fechada com os artefatos atuais

O executável analisado importa as três rotinas `EVENT_SINK_*` de `MSVBVM60.DLL`, mas o corpo dessa DLL não está entre os artefatos do diretório de referência do projeto. O conjunto disponível contém o EXE, fontes desassembladas dos formulários/módulo, `.frx` e `Project.vbp`; não contém `MSVBVM60.DLL`, PDB, typelib privada do runtime ou captura de execução.

Assim, a análise estática do aplicativo não permite demonstrar:
1. qual função interna do runtime instancia/prepara os objetos EVENT_SINK;
2. qual função enumera os connection points dos controles;
3. se a ligação usa internamente `IConnectionPoint::Advise` ou mecanismo equivalente;
4. onde o cookie de conexão fica guardado;
5. a ordem concreta de `Unadvise`/desconexão e `Release` durante unload/terminação.

A ausência de importação direta de `FindConnectionPoint`/`Advise` não significa ausência de conexão: o runtime pode fazer o trabalho internamente. Também não autoriza afirmar que foi usado exatamente o protocolo clássico de connection points sem observar a implementação.

## 6. Classificação final

| Item | Estado | Base |
|---|---|---|
| 35 estruturas auxiliares identificadas | **Confirmado** | Tabelas PE de ambos os formulários |
| 35 cabeçalhos IUnknown idênticos | **Confirmado** | Campos +0x0C/+0x10/+0x14 |
| Identidade das três rotinas EVENT_SINK | **Confirmado** | IAT de MSVBVM60.DLL |
| 6 callbacks não nulos e 29 nulos | **Confirmado** | Campo aux+0x18 |
| 6 destinos de callback | **Confirmado** | Thunks x86 e endereços de destino |
| Runtime usa esses cabeçalhos para dispatch | **Inferência forte** | Estrutura ABI + importações; falta execução/runtime |
| Instanciação dos sinks e ponto exato de conexão | **Pendente** | Implementação de MSVBVM60.DLL ausente |
| Interface connection point, cookie e Unadvise | **Pendente** | Runtime binário/captura de execução ausentes |
| Contagem real de AddRef/Release e ordem de unload | **Pendente** | Depende de execução e implementação do runtime |

## 7. Próximo passo técnico necessário

Para fechar integralmente o ciclo, é necessário um dos seguintes artefatos:
- cópia da versão compatível de `MSVBVM60.DLL` usada pelo executável, para análise estática dos exports e das rotinas EVENT_SINK; ou
- captura de execução controlada do programa sob depurador, registrando chamadas a `EVENT_SINK_QueryInterface`, `AddRef`, `Release`, chamadas de connection point, endereços de objetos e retornos/cookies.

Sem um desses elementos, a próxima etapa responsável é manter o ciclo como **parcialmente rastreado**, sem fabricar nomes de rotinas, cookies ou ordem de liberação.

**Conclusão:** o lado estático do executável está fechado para os 35 cabeçalhos EVENT_SINK e os seis callbacks de controle. O lado interno de criação, conexão e desconexão reside no runtime ausente e não pode ser declarado concluído a partir dos arquivos atuais.
