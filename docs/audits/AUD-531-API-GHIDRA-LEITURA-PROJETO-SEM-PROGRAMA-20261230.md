# AUD-531 — Limites da API oficial para leitura do projeto sem abrir o programa

**Data:** 2026-12-30  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Base verificada antes da escrita:** `173bdbc4c9d02dd6d7a899a78917af72cc41daa1`  
**Escopo:** análise documental da API oficial do Ghidra. Nenhum programa, projeto ou workflow foi aberto/executado nesta etapa.

## 1. Fontes oficiais consultadas

- API `ProjectManager`: https://ghidra.re/ghidra_docs/api/ghidra/framework/model/ProjectManager.html
- API `Project`: https://ghidra.re/ghidra_docs/api/ghidra/framework/model/Project.html
- API `DomainFile`: https://ghidra.re/ghidra_docs/api/ghidra/framework/model/DomainFile.html
- API `ProgramDB`: https://ghidra.re/ghidra_docs/api/ghidra/program/database/ProgramDB.html
- API `ProgramManager`: https://ghidra.re/ghidra_docs/api/ghidra/app/services/ProgramManager.html

As páginas consultadas são a documentação pública da API Ghidra. Não foi validado nesta auditoria se cada assinatura/documentação é idêntica à distribuição 12.2 baixada pelo workflow; essa correspondência deve ser confirmada contra os Javadocs/API da release fixada antes de implementar um leitor.

## 2. Separação entre projeto e programa

A interface `ProjectManager` descreve operações para criar e abrir um projeto. A interface `Project` expõe `getProjectData()`, `getOpenData()` e operações de navegação dos arquivos do projeto. `ProjectData` fornece acesso a `DomainFile`; `DomainFile` representa uma referência imutável a um arquivo armazenado no projeto.

Essas interfaces sustentam uma etapa preliminar de inventário de estrutura e metadados de arquivos sem, por si só, invocar `ProgramManager.openProgram` ou construir um `ProgramDB`.

**Limite:** isso permite inventariar arquivos e propriedades de domínio, não ler registros internos de funções e instruções. A documentação de `DomainFile` não promete que o conteúdo do banco Program possa ser interpretado sem abrir o respectivo objeto de domínio.

## 3. Requisito para consultar os registros internos

A documentação de `ProgramDB` mostra um construtor que recebe um `DBHandle` aberto e um `OpenMode`. Os modos documentados incluem:
- `READ_ONLY`: não modifica o banco original;
- `UPDATE`: permite gravação;
- `UPGRADE`: atualiza o esquema ao abrir.

O modo `READ_ONLY` é relevante para preservar a integridade, mas não é uma garantia de que o Programa não será aberto. Criar `ProgramDB` a partir do handle significa instanciar a representação do programa e acessar o banco correspondente. Sob a restrição atual de não carregar `MSVBVM60.DLL`, não se deve tratar esse modo como autorização automática para prosseguir.

A API `ProgramManager` também define `openProgram(DomainFile)` e `openCachedProgram(DomainFile, consumer)` como operações que abrem o programa. Não usar essas operações nesta fase.

## 4. Plano dividido em duas fases

### Fase A — permitida sob as restrições atuais
1. Trabalhar somente sobre cópia do projeto.
2. Abrir apenas o contêiner de projeto com APIs de projeto.
3. Enumerar `DomainFile`, caminhos, nomes, tipos de domínio e metadados disponíveis sem solicitar abertura do Program.
4. Registrar hashes antes/depois e provar que os arquivos originais não foram alterados.
5. Encerrar o projeto sem abrir qualquer DomainFile do tipo Program.

Essa fase pode confirmar a identidade, o nome e a localização lógica do arquivo Program e revelar metadados de projeto disponíveis. Não se deve prometer recuperação de Function Definitions.

### Fase B — bloqueada até autorização compatível
Para recuperar Function Definitions, Function Data, fragmentos, body bounds, Listing e referências, a API provavelmente precisará abrir a representação ProgramDB. A documentação pública examinada não demonstra um caminho suportado para esses dados sem abrir o programa.

A fase B exige decisão explícita sobre a restrição de carregamento ou um export independente já produzido em ambiente autorizado. Se autorizada futuramente, deverá usar cópia descartável, modo de leitura quando suportado, sem análise automática, sem salvar/atualizar o projeto original e com hashes e logs completos.

## 5. Efeito nas hipóteses de auditoria

- A separação Projeto/Program permite uma inspeção preliminar não invasiva, mas não resolve os registros de funções.
- Ownership de `0xFD06C` continua indeterminado.
- Os dois estados `unavailable` continuam sem explicação individual.
- Destinos dos fluxos computados continuam desconhecidos.
- Não há nova evidência semântica para alterar VB6, C# ou Python.

## 6. Segurança e integridade

- Pesquisa somente documental em APIs oficiais.
- Nenhum download ou instalação de Ghidra.
- Nenhum projeto Ghidra aberto.
- Nenhum `ProgramDB` instanciado.
- Nenhuma DLL, OCX ou ActiveX carregada.
- Nenhum workflow, build ou teste executado.
- Nenhum Registry, banco de produção ou Neon acessado.
- Nenhum projeto-fonte alterado.

## 7. Decisão

**HOLD — fase A de inventário de projeto é tecnicamente plausível; fase B de leitura de registros ProgramDB permanece bloqueada pela restrição de não abrir/carregar a DLL.** A documentação consultada não comprova uma API de leitura de Function Definitions sem abrir o objeto Program. Não improvisar leitura do formato binário nem usar `READ_ONLY` como sinônimo de “não abrir o programa”.
