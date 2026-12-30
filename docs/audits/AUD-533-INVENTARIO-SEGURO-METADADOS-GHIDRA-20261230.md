# AUD-533 — Inventário seguro de metadados do projeto Ghidra 12.2

**Data:** 2026-12-30  
**Projeto:** Sorteio Decompiler  
**Branch de trabalho:** `docs/aud-242-form-descriptor-20261228`  
**Status:** Fase A tecnicamente delimitada; execução pendente; recuperação de registros de função permanece HOLD.

## 1. Objetivo

Determinar quais metadados do projeto Ghidra podem ser inventariados sem abrir o objeto Program correspondente a `MSVBVM60.DLL`, sem executar análise e sem modificar o projeto preservado.

## 2. Evidência documental específica da versão

Foram consultados os Javadocs públicos identificados como Ghidra 12.2_PUBLIC:

- `DomainFile`: https://ghidradocs.com/12.2_PUBLIC/docs/GhidraAPI_javadoc/api/ghidra/framework/model/DomainFile.html
- `DomainFolder`: https://ghidradocs.com/12.2_PUBLIC/docs/GhidraAPI_javadoc/api/ghidra/framework/model/DomainFolder.html
- `ProjectData`: https://ghidra.re/ghidra_docs/api/ghidra/framework/model/ProjectData.html
- `ProjectDataUtils`: https://ghidra.re/ghidra_docs/api/ghidra/framework/model/ProjectDataUtils.html
- Fonte de `ProjectDataUtils` associada ao build 12.2: https://fossies.org/linux/ghidra/Ghidra/Framework/Project/src/main/java/ghidra/framework/model/ProjectDataUtils.java

A página 12.2_PUBLIC de `DomainFile` descreve `DomainFile` como referência imutável a um arquivo armazenado no projeto. A interface expõe metadados de arquivo e, separadamente, métodos que abrem o objeto de domínio. A documentação de `DomainFolder` expõe enumeração de arquivos e subpastas. `ProjectData` fornece acesso à árvore de dados do projeto.

## 3. Superfície de leitura aprovada para desenho da Fase A

Após abertura controlada do contêiner de projeto, e sem solicitar qualquer objeto Program:

- `Project.getProjectData()`
- `ProjectData.getRootFolder()` (quando disponível na interface da versão efetivamente instalada)
- `DomainFolder.getName()`
- `DomainFolder.getPathname()`
- `DomainFolder.getFiles()`
- `DomainFolder.getFolders()`
- `ProjectData.getFileCount()`
- `ProjectData.getFile(path)`, apenas para caminhos internos conhecidos
- `DomainFile.getName()`
- `DomainFile.getPathname()`
- `DomainFile.getContentType()`
- `DomainFile.getDomainObjectClass()`
- `DomainFile.getFileID()`
- `DomainFile.getLastModifiedTime()`
- `DomainFile.getVersion()` e `getLatestVersion()`
- `DomainFile.isLink()` e `getLinkInfo()`, sem seguir links externos

Essas operações são destinadas à enumeração e identificação do armazenamento. A lista final de chamadas deverá ser validada contra os Javadocs/API efetivamente presentes na distribuição antes de qualquer implementação.

## 4. Chamadas proibidas

O inventário não deve chamar, direta ou indiretamente:

- `DomainFile.getDomainObject(...)`
- `getImmutableDomainObject(...)`
- `getReadOnlyDomainObject(...)`
- `ProgramManager.openProgram(...)` ou `openCachedProgram(...)`
- Construtores de `ProgramDB` ou APIs de Listing, FunctionManager, ReferenceManager ou análise.
- Rotinas de importação, processamento, recuperação, upgrade, checkout, escrita, renomeação ou exclusão.
- Métodos que sigam links externos ou provoquem abertura do objeto vinculado.

A opção READ_ONLY de um banco ProgramDB não satisfaz a proibição de abrir o programa: somente restringe escrita. A leitura de Function Definitions, Function Data, body bounds, Listing e referências permanece fora do escopo da Fase A.

## 5. Procedimento proposto

1. Trabalhar sobre cópia isolada do projeto preservado, mantendo o artefato original intocado.
2. Registrar hashes e tamanho dos arquivos da cópia antes da inspeção.
3. Usar distribuição Ghidra 12.2_PUBLIC já validada por proveniência; não presumir compatibilidade apenas pelo nome da versão.
4. Abrir somente o contêiner/projeto e obter a árvore `ProjectData`.
5. Enumerar recursivamente pastas e arquivos internos, sem resolver links externos.
6. Registrar somente os campos aprovados na seção 3.
7. Não chamar `getDomainObject`, APIs ProgramDB ou serviços de análise.
8. Fechar o projeto e comparar hashes da cópia; qualquer alteração inesperada invalida o ensaio e exige investigação.
9. Preservar log de chamadas e resultado do inventário para revisão independente.

A própria abertura do projeto deve ser precedida por validação em ambiente isolado e cópia descartável. A documentação da API não constitui prova de que a implementação interna da abertura do projeto seja completamente isenta de escrita auxiliar; por isso, a preservação por cópia e a comparação posterior são controles obrigatórios.

## 6. Limites e lacunas

- A inspeção documental não foi execução de API.
- Não foi aberto o projeto Ghidra nesta etapa.
- Não foi executado parser alternativo nem interpretado o banco `db.1.gbf`.
- Não foi consultado nenhum registro de Function Definitions ou Function Data.
- Não foi determinado o limite do corpo da função em `0xFD06C`.
- Não foi explicada a causa individual dos estados unavailable de `MethCallEngine` e `ProcCallEngine`.
- A correspondência exata das assinaturas deve ser confirmada contra os JARs da distribuição 12.2 antes de escrever um executor.

## 7. Estado de segurança

Nenhum executável legado foi iniciado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhuma chave Registry foi alterada. Nenhum banco de produção foi acessado. Nenhum SQL/DML, workflow ou build foi executado. Nenhum código VB6, C# ou Python foi modificado.

## 8. Resultado

A Fase A tem uma superfície de API documentada e suficientemente delimitada para planejar um inventário de metadados sem solicitar a abertura do Program. A execução permanece pendente até haver distribuição compatível validada e ambiente isolado com controles de integridade.

A Fase B — leitura de estruturas internas do programa para recuperar funções e intervalos — continua bloqueada pela restrição de não abrir/carregar o programa.

**Conclusão: HOLD para recuperação de funções.** Nenhuma semântica de slots COM, eventos, DISPID ou regras de negócio foi inferida.
