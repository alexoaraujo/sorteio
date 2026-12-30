# AUD-537 — Contrato estático de metadados DomainFile e limites de abertura Ghidra 12.2

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: b0fafbf85fd13ec621323349406af652d578e552

## Objetivo

Consolidar a especificação estática da Fase A para inventariar o contêiner do projeto Ghidra sem abrir o objeto Programa correspondente a MSVBVM60.DLL. Esta auditoria não executa Ghidra, não abre o projeto e não carrega DLL, ProgramDB, OCX ou ActiveX.

## Evidência documental

A documentação pública identificada para Ghidra 12.2 documenta DomainFile como referência imutável a um arquivo armazenado no projeto e documenta métodos de consulta como getName(), exists(), getFileID(), getContentType(), getDomainObjectClass(), getParent(), getPathname(), getProjectLocator(), getLastModifiedTime(), getLatestVersion(), getVersion(), isLink(), isReadOnly(), isVersioned() e length().

A documentação também distingue explicitamente:
- getDomainObject(...): abre e retorna o objeto de domínio atual; proibido nesta fase.
- getReadOnlyDomainObject(...): retorna uma versão somente leitura do objeto de domínio; ainda abre o objeto e, portanto, proibido.
- getImmutableDomainObject(...): cria um objeto de domínio imutável; ainda instancia o objeto e, portanto, proibido.
- getOpenedDomainObject(...): retorna objeto já aberto; proibido, pois a fase não deve depender nem acessar instância Program.
- getMetadata(): retorna metadados associados ao objeto de domínio; sua implementação e possíveis efeitos de leitura não foram validados nesta auditoria, portanto fica excluído da lista permitida até confirmação adicional.

Referências:
- DomainFile Ghidra 12.2: https://ghidradocs.com/12.2_PUBLIC/docs/GhidraAPI_javadoc/api/ghidra/framework/model/DomainFile.html
- DomainFolder Ghidra 12.2: https://ghidradocs.com/12.2_PUBLIC/docs/GhidraAPI_javadoc/api/ghidra/framework/model/DomainFolder.html
- ProjectData API consultada em versão 12.0 como evidência de interface, não como prova de assinatura idêntica em 12.2: https://ghidradocs.com/12.0_PUBLIC/docs/GhidraAPI_javadoc/api/ghidra/framework/model/ProjectData.html
- Guia de instalação 12.2 e requisito Java 25: https://github.com/NationalSecurityAgency/ghidra/blob/master/GhidraDocs/GettingStarted.md

A página de ProjectData para 12.2 não foi recuperada de forma verificável nesta etapa. Por isso, não se declara validação exata da interface ProjectData na distribuição 12.2; a confirmação deverá ser feita a partir da documentação/API empacotada oficialmente, sem instalar ou executar o pacote.

## Classificação conservadora das operações

### Permitidas somente após aprovação da Fase A e em cópia isolada

Consultas de referência de armazenamento DomainFile:
- getName(), getPathname(), exists(), getFileID().
- getContentType(), getDomainObjectClass().
- getParent(), getProjectLocator().
- getLastModifiedTime(), getLatestVersion(), getVersion().
- isLink(), isReadOnly(), isVersioned(), length().

Consultas de estrutura:
- DomainFolder.getName(), getPathname(), getFiles() e getFolders(), quando confirmadas na API da versão exata.
- ProjectData.getRootFolder() e getFileCount(), quando confirmadas na API da versão exata.
- Enumeração recursiva apenas de pastas locais; não seguir links externos e não resolver referências externas.

Esta classificação indica consultas de metadados e estrutura, não uma garantia de ausência absoluta de I/O ou efeitos internos. A execução só poderá ocorrer em cópia descartável e com hashes antes/depois.

### Proibidas nesta fase

- DomainFile.getDomainObject(), getReadOnlyDomainObject(), getImmutableDomainObject() e getOpenedDomainObject().
- ProgramManager.openProgram(), openCachedProgram(), ProgramDB e qualquer API que instancie Program.
- Listing, FunctionManager, Function, FunctionBody, referências de instrução, disassembly, decompilação, análise automática ou scripts que consultem o conteúdo do Programa.
- Métodos mutadores: save(), setName(), moveTo(), delete(), checkout(), checkin(), merge(), packFile(), setReadOnly() e operações de criação/alteração de pastas ou links.
- APIs de recuperação de snapshot ou recuperação de alterações.
- Seguir links externos, conectar repositórios compartilhados ou autenticar em recursos remotos.

## Protocolo de integridade para futura Fase A

1. Preservar o artefato original e calcular SHA-256 de todos os arquivos do contêiner.
2. Criar cópia descartável isolada; nunca apontar a ferramenta para o artefato original.
3. Desabilitar rede e credenciais externas no ambiente de execução.
4. Confirmar versão e hash do pacote Ghidra antes de qualquer execução futura.
5. Usar somente APIs de enumeração e metadados expressamente autorizadas; lista fechada, sem reflexão exploratória.
6. Não carregar DomainObject, Program, ProgramDB ou classes de análise.
7. Registrar chamadas efetivamente realizadas, erros e arquivos acessados.
8. Recalcular hashes após o inventário e comparar com os hashes iniciais.
9. Se qualquer arquivo mudar, qualquer abertura de DomainObject ocorrer, ou surgir dependência de link externo, interromper e classificar como HOLD.
10. Não interpretar ausência de metadados como ausência de conteúdo ou de função no banco.

## Resultado e decisão

O contrato de DomainFile foi delimitado com evidência documental 12.2. A interface ProjectData e a enumeração completa de DomainFolder ainda requerem confirmação exata na distribuição 12.2. A Fase A permanece especificada, mas não liberada para execução até essa confirmação e aprovação do isolamento.

A recuperação de body bounds e ownership de 0xFD06C permanece HOLD. As funções MethCallEngine (0x103C99) e ProcCallEngine (0xFD05D) continuam sem body bounds demonstrados pelos exports existentes.

Nenhuma alteração foi feita nos projetos VB6, C# ou Python. Nenhum build, teste, workflow, instalação ou execução Ghidra foi realizado. Nenhum banco de produção foi acessado.

## Próxima etapa

AUD-538 — confirmar assinaturas exatas de ProjectData e DomainFolder no código-fonte oficial/tag ou Javadocs da distribuição 12.2; produzir matriz de chamadas fechada e critérios de aprovação para a Fase A. Se a fonte exata não estiver disponível, manter HOLD e registrar a limitação, sem substituir por APIs de versões anteriores.

