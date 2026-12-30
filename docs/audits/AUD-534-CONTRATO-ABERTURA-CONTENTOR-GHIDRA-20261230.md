# AUD-534 — Contrato de abertura do contêiner e limites da Fase A

**Data:** 2026-12-30  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Status:** especificação documental; execução não autorizada/realizada; recuperação de funções permanece HOLD.

## 1. Objetivo

Complementar AUD-533 distinguindo a abertura do projeto Ghidra da abertura de um DomainObject/Program, e fixar as condições para um eventual inventário de metadados que não carregue `MSVBVM60.DLL`.

## 2. APIs e evidência da versão

Documentação consultada:

- `ProjectManager` 12.0_PUBLIC: https://www.ghidradocs.com/12.0_PUBLIC/docs/GhidraAPI_javadoc/api/ghidra/framework/model/ProjectManager.html
- `DefaultProjectManager`: https://ghidra.re/ghidra_docs/api/ghidra/framework/project/DefaultProjectManager.html
- `Project`: https://ghidra.re/ghidra_docs/api/ghidra/framework/model/Project.html
- `ProjectData`: https://ghidradocs.com/12.0_PUBLIC/docs/GhidraAPI_javadoc/api/ghidra/framework/model/ProjectData.html
- `DomainFile` 12.2_PUBLIC: https://ghidradocs.com/12.2_PUBLIC/docs/GhidraAPI_javadoc/api/ghidra/framework/model/DomainFile.html

A assinatura documentada de `ProjectManager.openProject(ProjectLocator, boolean, boolean)` recebe `doRestore` e `resetOwner`. O retorno é um `Project`. A interface `Project` expõe `getProjectData()`, `getOpenData()` e `close()`. `ProjectData.getRootFolder()` fornece a raiz da árvore de arquivos. A documentação distingue essas interfaces de armazenamento dos métodos de `DomainFile` que abrem o DomainObject.

**Limitação de versão:** os Javadocs públicos recuperados incluem documentação 12.0 e 12.2; a documentação específica 12.2 de `DomainFile` e `DomainFolder` foi encontrada, mas não foi possível validar localmente os JARs da distribuição 12.2. A assinatura e o comportamento binário da distribuição exata ainda precisam ser conferidos antes de implementação.

## 3. Distinção operacional

- Abrir o contêiner: obter um objeto `Project` e consultar `ProjectData` / `DomainFolder` / `DomainFile`.
- Abrir o conteúdo de um arquivo: chamar `DomainFile.getDomainObject(...)` ou método equivalente, o que a documentação descreve como abertura e retorno do objeto de domínio.
- Abrir um ProgramDB: instancia/abre a representação do programa, mesmo que em modo READ_ONLY. Isso continua proibido nesta auditoria.

A abertura do contêiner não deve ser descrita como garantia de zero I/O, zero arquivos auxiliares ou ausência de alterações. O método `openProject` abre o projeto a partir do sistema de arquivos e pode acionar mecanismos internos do projeto. A documentação pública consultada não fornece uma garantia formal de abertura estritamente read-only e sem efeitos laterais.

## 4. Configuração proposta — ainda não executada

Para um teste futuro em cópia descartável:

1. Validar previamente a cópia e seus hashes.
2. Usar projeto isolado e sem conexão com repositório compartilhado.
3. Não permitir recuperação automática nem troca de proprietário: avaliar `doRestore=false` e `resetOwner=false` no `openProject`; a semântica desses parâmetros deve ser confirmada no JAR 12.2 antes do uso.
4. Obter `Project.getProjectData()` e percorrer somente a árvore local.
5. Não usar métodos que abram DomainObjects, inclusive Program, Trace, Archive ou outros conteúdos.
6. Não resolver links externos, não fazer checkout, refresh forçado, upgrade ou operações de escrita.
7. Fechar o projeto com `Project.close()` em bloco de finalização.
8. Comparar hashes, tamanhos e inventário de arquivos antes/depois. Preservar logs e interromper diante de qualquer alteração inesperada.

Este roteiro é uma proposta de validação, não autorização para executar agora. A falta de distribuição Ghidra 12.2 validada no ambiente, registrada em AUD-529, continua sendo bloqueio.

## 5. Lista positiva e negativa

**Permitido para desenho da Fase A:** `Project.getProjectData()`, `ProjectData.getRootFolder()`, `DomainFolder.getFiles()`, `DomainFolder.getFolders()`, `DomainFolder.getPathname()`, `DomainFile.getName()`, `getPathname()`, `getContentType()`, `getDomainObjectClass()`, `getFileID()`, `getLastModifiedTime()`, `getVersion()`, `getLatestVersion()`, `isLink()`.

**Proibido:** `getDomainObject`, `getImmutableDomainObject`, `getReadOnlyDomainObject`, `ProgramManager.openProgram`, `openCachedProgram`, `ProgramDB`, Listing, FunctionManager, ReferenceManager, análise automática, importação, upgrade, recuperação de conteúdo, checkout, alteração de metadados ou gravação.

A enumeração de `ProjectData` pode ignorar links; não se deve seguir links para conteúdo externo. Metadados associados ao DomainObject, como `DomainFile.getMetadata()`, ficam fora da lista positiva até que a implementação seja comprovadamente independente da abertura do objeto.

## 6. Conclusão

Há separação documental entre a API de gerenciamento do contêiner e a API de abertura do conteúdo. Isso permite especificar um inventário de metadados, mas não prova que a abertura do projeto seja estritamente read-only. O ensaio só pode ocorrer numa cópia descartável, com distribuição 12.2 validada, parâmetros confirmados e verificação de integridade antes/depois.

Nenhum projeto foi aberto nesta etapa. Nenhum executável, DLL, OCX ou ActiveX foi carregado. Nenhum workflow, build, parser de banco ou API ProgramDB foi executado. Nenhuma alteração de código VB6, C# ou Python foi feita.

**Resultado: Fase A especificada; execução HOLD. Fase B e recuperação de funções continuam HOLD.**
