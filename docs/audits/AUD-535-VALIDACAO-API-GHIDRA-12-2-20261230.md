# AUD-535 — Validação documental das APIs Ghidra 12.2 e parâmetros de abertura

**Data:** 2026-12-30  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Status:** validação documental concluída; nenhuma execução do Ghidra; Fase A permanece HOLD para execução.

## 1. Objetivo

Verificar a superfície documentada para abrir o contêiner do projeto e enumerar metadados sem abrir o DomainObject correspondente ao programa.

## 2. Evidência específica da versão

### 2.1 DomainFile 12.2_PUBLIC

Javadoc:
https://ghidradocs.com/12.2_PUBLIC/docs/GhidraAPI_javadoc/api/ghidra/framework/model/DomainFile.html

A documentação 12.2 descreve:

- `getContentType()`: retorna a string de tipo de conteúdo.
- `getDomainObjectClass()`: retorna a classe subjacente do DomainObject, ou null quando não corresponde a um DomainObject.
- `getFileID()`: retorna identificador único quando estabelecido.
- `isLink()` e `getLinkInfo()`: identificam arquivo-link e seus metadados.
- `getDomainObject(consumer, okToUpgrade, okToRecover, monitor)`: abre e retorna o DomainObject atual.
- `getImmutableDomainObject(...)`: também retorna um DomainObject; não deve ser usado no inventário restrito.
- `getReadOnlyDomainObject(...)`: igualmente abre um objeto, ainda que somente leitura; proibido.

Conclusão: os métodos de metadados listados acima podem ser considerados para a Fase A; qualquer método que retorne DomainObject está excluído.

### 2.2 ProjectManager.openProject

Documentação da interface e implementação:
- https://www.ghidradocs.com/12.0_PUBLIC/docs/GhidraAPI_javadoc/api/ghidra/framework/model/ProjectManager.html
- https://ghidra.re/ghidra_docs/api/ghidra/framework/project/DefaultProjectManager.html
- Referência do código-fonte de Ghidra 12.2:
  https://fossies.org/dox/ghidra-Ghidra_12.2_build/classghidra_1_1framework_1_1project_1_1DefaultProjectManager.html

Assinatura documentada:
`openProject(ProjectLocator projectLocator, boolean doRestore, boolean resetOwner)`

Parâmetros:
- `doRestore`: true se o projeto deve ser restaurado.
- `resetOwner`: true se o proprietário do projeto deve ser alterado para o usuário atual.

A operação abre um projeto do sistema de arquivos e adiciona sua URL à lista de projetos conhecidos. Não existe, nessa assinatura, argumento de modo read-only.

**Correção de interpretação:** passar false para ambos os parâmetros evita solicitar explicitamente restauração e troca de proprietário; não transforma a operação em abertura read-only e não prova ausência de gravações auxiliares ou efeitos colaterais. A documentação também não garante que todos os caminhos internos da abertura sejam livres de alterações.

### 2.3 Versão e correspondência

A página de `DomainFile` consultada é explicitamente 12.2_PUBLIC. A referência de `DefaultProjectManager` recuperada para o build 12.2 confirma a assinatura e a semântica dos parâmetros. A página Javadoc de interface `ProjectManager` encontrada diretamente foi 12.0_PUBLIC, portanto a validação da interface 12.2 deve ser completada contra a distribuição oficial exata/JAR antes de qualquer código executor.

## 3. Matriz de chamadas

| API/operação | Decisão | Motivo |
|---|---|---|
| `ProjectManager.openProject(locator,false,false)` | Condicional, somente em cópia descartável | Abre o contêiner; não é read-only garantido |
| `Project.getProjectData()` | Permitida no desenho | Acesso à árvore do projeto |
| `ProjectData.getRootFolder()` | Permitida no desenho | Raiz da árvore |
| `DomainFolder.getFiles()/getFolders()` | Permitida no desenho | Enumeração de entradas |
| `DomainFile.getName()/getPathname()` | Permitida no desenho | Metadados de localização |
| `DomainFile.getContentType()/getDomainObjectClass()` | Permitida no desenho | Metadados de classificação |
| `DomainFile.getFileID()` | Permitida no desenho | Identificador, se estabelecido |
| `DomainFile.isLink()/getLinkInfo()` | Permitida sem seguir o link | Identificação de links |
| `DomainFile.getDomainObject(...)` | Proibida | Abre conteúdo |
| `getImmutableDomainObject(...)` | Proibida | Abre conteúdo |
| `getReadOnlyDomainObject(...)` | Proibida | Abre conteúdo em modo somente leitura |
| `ProgramManager.openProgram/openCachedProgram` | Proibida | Abre programa |
| `ProgramDB`, Listing, FunctionManager, ReferenceManager | Proibidas | Leitura de estruturas do programa exige abrir o conteúdo |

## 4. Plano de validação futura

Antes de qualquer execução:

1. Confirmar a distribuição oficial Ghidra 12.2_PUBLIC e sua integridade por hash.
2. Confirmar as assinaturas exatas em JAR/Javadoc da distribuição instalada.
3. Criar cópia descartável e registrar hash, tamanho e inventário de todos os arquivos.
4. Desconectar a cópia de repositórios compartilhados e evitar links externos.
5. Usar parâmetros `doRestore=false` e `resetOwner=false` somente após validação da implementação; não interpretar isso como read-only.
6. Enumerar somente a árvore de metadados.
7. Não chamar qualquer API de abertura de DomainObject.
8. Fechar o projeto e comparar inventário, tamanhos e hashes.
9. Se houver alteração, interromper, preservar evidências e não repetir até entender a causa.

## 5. Limites

- Nenhum Ghidra foi instalado ou iniciado.
- Nenhum projeto foi aberto.
- Nenhum DomainObject ou ProgramDB foi criado.
- Nenhum arquivo do artefato histórico foi alterado.
- Nenhuma DLL, OCX ou ActiveX foi carregada.
- Nenhum workflow ou build foi executado.
- Nenhuma alteração de fonte VB6, C# ou Python foi feita.
- Nenhuma função, endereço, slot COM, evento, DISPID ou regra de negócio foi inferida.

## 6. Resultado

A documentação 12.2 confirma a separação entre metadados de DomainFile e abertura do DomainObject. Confirma também que `openProject` é abertura do contêiner e que seus parâmetros não constituem garantia de somente leitura.

O inventário Fase A está suficientemente especificado em nível documental, mas sua execução permanece bloqueada até validação da distribuição exata e ambiente descartável. A Fase B, que exigiria abrir o programa para recuperar Function Definitions, Function Data, intervalos e referências, permanece fora do escopo autorizado.

**Conclusão: HOLD para execução da Fase A e HOLD para recuperação de funções.**
