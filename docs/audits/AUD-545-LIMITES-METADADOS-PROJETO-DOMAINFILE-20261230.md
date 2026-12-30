# AUD-545 — Limites dos metadados do projeto e do DomainFile para reconstrução de endereços

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: e113b370fafed94a64fd651b070a199198c10439

## Objetivo

Verificar se metadados de projeto e DomainFile podem fornecer Language ID, Compiler Spec ID, Image Offset, address spaces ou overlays sem abrir o DomainObject. A análise combina o inventário do contêiner já documentado nas AUD-526/528 com o código-fonte oficial Ghidra 12.2.

## Fontes examinadas

Tag Ghidra_12.2_build:
- Framework/Project/src/main/java/ghidra/framework/data/DefaultProjectData.java
- Framework/Project/src/main/java/ghidra/framework/data/GhidraFileData.java
- Framework/Project/src/main/java/ghidra/framework/model/ProjectData.java
- Framework/Project/src/main/java/ghidra/framework/model/DomainFile.java
- Framework/Project/src/main/java/ghidra/framework/model/DomainFolder.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/ProgramDB.java

Referências:
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/Project/src/main/java/ghidra/framework/data/DefaultProjectData.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/Project/src/main/java/ghidra/framework/data/GhidraFileData.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/Project/src/main/java/ghidra/framework/model/ProjectData.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/Project/src/main/java/ghidra/framework/model/DomainFile.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/ProgramDB.java

## Achado 1 — Escopo de DefaultProjectData

DefaultProjectData gerencia a estrutura de pastas/arquivos do projeto, o filesystem local, o filesystem de usuário, índices de DomainFile, links e rastreamento de DomainObjects abertos. Seus métodos de ProjectData localizam DomainFiles e DomainFolders e não expõem diretamente os registros internos do banco Program.

A API ProjectData/DomainFolder é apropriada para inventário de nomes, caminhos e arquivos do projeto. Não há, nesse nível, um contrato que forneça Language ID, Compiler Spec ID, Image Offset ou AddressMap.

## Achado 2 — Escopo de GhidraFileData e DomainFile

GhidraFileData obtém identificadores e conteúdo do arquivo por meio dos FolderItem/DatabaseItem do filesystem local. Métodos de metadados do DomainFile incluem nome, caminho, file ID, content type, tamanho, timestamps, estado read-only/versioned e classe de ContentHandler.

Esses atributos descrevem o contêiner do DomainObject e sua gestão no projeto. O fato de o content type ser "Program" permite identificar o tipo de objeto, mas não revela a linguagem, compiler spec, image base ou address spaces do programa.

As rotas getDomainObject/getReadOnlyDomainObject/getImmutableDomainObject passam do nível de referência DomainFile para abertura do objeto. Não fazem parte de uma whitelist de inspeção metadata-only e continuam proibidas nesta auditoria.

## Achado 3 — Localização dos metadados específicos do programa

A AUD-544 identificou no código ProgramDB a tabela "Program" e os campos Language ID, Compiler Spec ID, Language Version, Image Offset e outros metadados do executável. Esses dados pertencem ao banco do DomainObject, não ao catálogo ProjectData/DomainFile.

O inventário anterior do projeto preservado encontrou project.prp, 00000000.prp e o banco db.1.gbf. 00000000.prp identificou o DomainFile como Program, nome MSVBVM60.DLL e FILE_ID a104eaf63333048680317. Nenhuma evidência anterior demonstrou que project.prp ou 00000000.prp contenham os campos internos da tabela "Program".

Não se deve confundir:
- project.prp: metadados/configuração do projeto;
- 00000000.prp: propriedades do DomainFile/objeto catalogado;
- db.1.gbf: banco de dados do DomainObject, onde o ProgramDB mantém seus mapas e tabelas.

A nomenclatura acima segue o inventário preservado. Não foi feita nova leitura binária desses arquivos nesta etapa.

## Matriz de decisão

| Fonte | Identidade/tipo do arquivo | Language ID / Compiler Spec | Image Offset | Overlays / AddressMap |
|---|---|---|---|---|
| ProjectData / DomainFolder | Sim, por referência de arquivo | Não exposto | Não exposto | Não exposto |
| DomainFile / GhidraFileData | Sim: nome, caminho, file ID, content type e atributos do arquivo | Não exposto | Não exposto | Não exposto |
| project.prp | Metadados do projeto; conteúdo específico já inventariado parcialmente | Não comprovado | Não comprovado | Não comprovado |
| 00000000.prp | Identidade do DomainFile comprovada | Não comprovado | Não comprovado | Não comprovado |
| db.1.gbf / tabela Program | Banco do DomainObject; contém os dados conforme ProgramDB | Fonte lógica identificada, registros não decodificados | Fonte lógica identificada, registro não decodificado | Requer adapters e AddressFactory |

## Conclusão

Não há, nas APIs metadata-only de ProjectData/DomainFile, uma rota documentada para obter os metadados necessários ao AddressFactory/AddressMap. Os arquivos de catálogo identificam o objeto Program, mas não substituem a leitura da tabela "Program" no banco do DomainObject.

Não é possível reconstruir endereços com segurança a partir de project.prp/00000000.prp ou do FILE_ID isoladamente. A próxima extração de Language ID, Compiler Spec ID, Image Offset e overlays exigiria ler dados internos do banco, por DBHandle ou ProgramDB. Ambas as rotas continuam fora do escopo autorizado.

## Decisão operacional

Manter HOLD. Não abrir DomainObject, ProgramDB ou DBHandle. Não fazer parsing binário de db.1.gbf. Não inferir linguagem x86, compiler spec, imagem-base ou overlays a partir do nome MSVBVM60.DLL ou de endereços RVA observados.

A única continuação segura sem nova autorização é aprofundar documentação estática do formato/API ou consolidar os requisitos de uma futura execução em cópia descartável. Nenhuma extração de body bounds é possível nesta fase.

## Segurança e integridade

Nenhum banco foi aberto. Nenhum ProgramDB/DBHandle foi instanciado. Nenhum parser foi implementado/executado. Nenhum arquivo do projeto foi alterado. Nenhum Ghidra foi instalado/executado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum workflow, build ou teste foi executado. Nenhum banco de produção foi acessado. VB6, C# e Python permanecem inalterados.

## Próxima etapa — AUD-546

Consolidar o contrato mínimo e as condições de segurança para uma futura inspeção autorizada em cópia descartável, comparando duas alternativas: leitor DBHandle sem ProgramDB e abertura ProgramDB IMMUTABLE. Identificar riscos residuais, dados necessários, critérios de parada e evidências exigidas. Não executar nenhuma alternativa. A recuperação permanece HOLD.
