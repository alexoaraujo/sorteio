# AUD-538 — Validação das interfaces ProjectData e DomainFolder no código oficial Ghidra 12.2

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: beb6ec142f121184b7b9b06977d192c2a15a5fa8

## Objetivo

Resolver a pendência da AUD-537: confirmar no código-fonte oficial da tag Ghidra_12.2_build as assinaturas de ProjectData, DomainFolder e DomainFile relevantes à enumeração estrutural, sem instalar, compilar ou executar Ghidra.

## Fonte e método

Foram consultados por leitura HTTP os arquivos-fonte do repositório oficial NationalSecurityAgency/ghidra, na tag imutável Ghidra_12.2_build:

- Ghidra/Framework/Project/src/main/java/ghidra/framework/model/ProjectData.java
- Ghidra/Framework/Project/src/main/java/ghidra/framework/model/DomainFolder.java
- Ghidra/Framework/Project/src/main/java/ghidra/framework/model/DomainFile.java

Links:
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/Project/src/main/java/ghidra/framework/model/ProjectData.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/Project/src/main/java/ghidra/framework/model/DomainFolder.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/Project/src/main/java/ghidra/framework/model/DomainFile.java

A leitura foi estática, sem baixar o pacote binário, sem executar ferramentas do Ghidra e sem abrir o banco de projeto.

## Assinaturas confirmadas

### ProjectData.java

A interface da tag 12.2 declara:
- getRootFolder()
- getFolder(String)
- getFolder(String, DomainFolderFilter)
- getFileCount()
- getFile(String)
- getFile(String, DomainFileFilter)
- iterator()

A implementação default de iterator() delega a ProjectDataUtils.descendantFiles(getRootFolder()). A documentação da interface esclarece que a iteração padrão ignora link-files. O contador getFileCount() é aproximado, não deve ser usado como prova de inventário exato.

### DomainFolder.java

A interface declara:
- getName()
- getPathname()
- getParent()
- getFolders()
- isEmpty()
- getFiles()

Esses métodos permitem percorrer a árvore de pastas e obter referências DomainFile. A enumeração deve permanecer no projeto local e não seguir links externos. Links internos e circulares precisam ser contabilizados sem recursão irrestrita.

### DomainFile.java

A interface declara consultas úteis:
- getName()
- getFileID()
- getPathname()
- getContentType()
- getDomainObjectClass()
- getLastModifiedTime()
- isReadOnly()
- isVersioned()
- getLatestVersion()
- getVersion()
- isLink()
- getLinkInfo()
- length()

Essas assinaturas confirmam que o inventário de metadados pode ser definido sem invocar os métodos de abertura do objeto de domínio. A chamada de length() declara IOException e deve ser tratada como leitura de armazenamento sujeita a falha.

## Exclusões obrigatórias

A mesma interface DomainFile declara métodos que abrem/retornam DomainObject:
- getDomainObject(...)
- getOpenedDomainObject(...)
- getReadOnlyDomainObject(...)
- getImmutableDomainObject(...)

Todos permanecem proibidos na Fase A. "Read-only" e "immutable" qualificam a mutabilidade do objeto retornado, não eliminam a abertura/instanciação do objeto.

Também ficam proibidos métodos mutadores ou com potencial de alterar o projeto: setName, moveTo, delete, save, checkout, checkin, merge, setReadOnly, takeRecoverySnapshot, undoCheckout, terminateCheckout, packFile e criação/remoção de arquivos, pastas ou links.

getMetadata() não foi incluído na whitelist: embora conste da interface, seus metadados estão associados ao objeto de domínio e a implementação/efeitos de leitura não foram aprovados para esta fase.

## Matriz fechada da Fase A

| Classe | Método | Decisão |
|---|---|---|
| ProjectData | getRootFolder | Permitido na cópia isolada |
| ProjectData | getFileCount | Permitido; apenas estimativa |
| ProjectData | getFolder(path) | Permitido; somente paths locais conhecidos |
| ProjectData | getFile(path) | Permitido; sem abrir o DomainObject |
| ProjectData | iterator | Permitido; padrão ignora links |
| DomainFolder | getName / getPathname | Permitido |
| DomainFolder | getParent / getFolders / getFiles / isEmpty | Permitido |
| DomainFile | getName / getPathname / getFileID | Permitido |
| DomainFile | getContentType / getDomainObjectClass | Permitido |
| DomainFile | getLastModifiedTime / getLatestVersion / getVersion | Permitido |
| DomainFile | isLink / getLinkInfo / isReadOnly / isVersioned | Permitido sem seguir links externos |
| DomainFile | length | Permitido com tratamento de IOException |
| DomainFile | getDomainObject e variantes | Proibido |
| DomainFile | getMetadata | HOLD, fora da whitelist |
| Todas | métodos mutadores | Proibido |

"Permitido" significa autorizado para a futura execução controlada em cópia descartável, não executado nesta auditoria.

## Protocolo para a futura execução

1. Preservar o artefato original e registrar SHA-256.
2. Criar cópia descartável em ambiente sem rede e sem credenciais externas.
3. Confirmar que a versão executável é Ghidra 12.2 e que o pacote corresponde ao hash oficial publicado.
4. Usar exclusivamente a whitelist acima.
5. Não invocar Project.openProgram, ProgramManager, ProgramDB, DomainFile.getDomainObject ou equivalentes.
6. Não carregar MSVBVM60.DLL, OCX ou ActiveX.
7. Registrar os metadados obtidos, exceções, arquivos lidos e chamadas efetuadas.
8. Recalcular hashes da cópia e comparar antes/depois.
9. Interromper se ocorrer escrita, abertura de DomainObject, acesso remoto ou método fora da whitelist.

A confirmação de assinaturas por fonte não prova, por si só, ausência de efeitos internos de I/O. A execução continua condicionada ao isolamento e à validação de integridade.

## Resultado

A pendência documental da AUD-537 foi resolvida: ProjectData e DomainFolder foram confirmadas diretamente no código-fonte oficial da tag Ghidra_12.2_build. A whitelist da Fase A pode agora ser tratada como tecnicamente especificada.

A Fase A ainda não foi executada. O banco histórico permanece intocado nesta etapa. Não há evidência nova sobre Function Definitions, Function Data, fragmentos, body bounds ou ownership de 0xFD06C. MethCallEngine (0x103C99) e ProcCallEngine (0xFD05D) permanecem HOLD.

Nenhum build, teste, workflow, instalação ou execução Ghidra foi realizado. Nenhuma DLL foi carregada. Nenhuma alteração foi feita nos projetos VB6, C# ou Python. Nenhum banco de produção foi acessado.

## Próxima etapa

AUD-539 — revisar a API de abertura do projeto (ProjectManager/ProjectLocator) na mesma tag 12.2, para separar formalmente o bootstrap de ProjectData da abertura de qualquer DomainObject e definir as precondições da Fase A. Não implementar executor até que a abertura do projeto seja demonstrada sem carregar o Programa-alvo.
