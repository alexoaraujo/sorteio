# AUD-544 — Metadados necessários para reconstruir AddressFactory e AddressMap

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 92bb2c1fa4280ac1c0a3483c3b1f73629207117d

## Objetivo

Identificar quais metadados do programa são necessários para construir corretamente AddressFactory/AddressMap e avaliar se eles estão disponíveis no contêiner de projeto preservado, sem abrir ProgramDB ou carregar o programa.

## Fontes oficiais examinadas

Tag Ghidra_12.2_build:
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/ProgramDB.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/ProgramAddressFactory.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/map/AddressMapDB.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/map/AddressMapDBAdapter.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/map/AddressMapDBAdapterV0.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/map/AddressMapDBAdapterV1.java

Referências:
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/ProgramDB.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/ProgramAddressFactory.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/map/AddressMapDB.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/map/AddressMapDBAdapter.java

A leitura foi estática por código-fonte remoto. Nenhuma classe foi executada.

## Achado 1 — Metadados no Program Data Map

ProgramDB declara a tabela de string map "Program" e chaves:
- Program Name;
- DB Version;
- Language Version;
- Language Name (compatibilidade legada);
- Language ID;
- Compiler Spec ID;
- Compiler;
- Executable Location;
- Executable Format;
- Executable MD5;
- Executable SHA256;
- Execute Path;
- Execute Format;
- Image Offset;
- Source Languages.

initializeProgramInfo lê Language ID e Compiler Spec ID. Se Language ID não existir, tenta converter o identificador legado Language Name por OldLanguageMappingService. Em modo diferente de UPGRADE, esse caso pode exigir upgrade; no modo UPGRADE o código grava os novos identificadores no mapa.

O Image Offset é lido como string hexadecimal por getStoredBaseImageOffset(); se ausente, o valor é zero. Esse offset é fornecido ao construtor de AddressMapDB.

## Achado 2 — Construção do AddressFactory

ProgramAddressFactory recebe Language, CompilerSpec e um callback para obter regiões definidas. Sua base é language.getAddressFactory().getAllAddressSpaces() e o default address space da linguagem.

O construtor adiciona espaços auxiliares, incluindo OTHER, EXTERNAL, stack, HASH e VARIABLE. O stack space deriva do CompilerSpec. Os overlays são inicializados separadamente por OverlaySpaceDBAdapter.

Consequentemente, não basta conhecer apenas o tamanho de endereço ou o RVA. É necessário resolver exatamente o Language ID e sua versão, Compiler Spec ID, configuração dos address spaces da linguagem e os espaços auxiliares derivados do compiler spec. Os overlays exigem ainda os registros persistidos e sua relação com os espaços-base.

## Achado 3 — AddressMap

ProgramDB instancia AddressMapDB com:
- DBHandle;
- OpenMode;
- AddressFactory já construído;
- baseImageOffset extraído do Program Data Map;
- TaskMonitor.

AddressMapDB seleciona um adapter de versão. AddressMapDBAdapterV0/V1 mantêm associação entre espaços e identificadores, e precisam de AddressFactory para resolver nomes de espaços e construir objetos AddressSpace, inclusive espaços deletados/legados.

AddressMapDB também aplica a imagem-base. A decodificação de uma chave persistida depende do AddressFactory compatível e do estado do mapa, não apenas da interpretação do inteiro como endereço.

## Achado 4 — O que o projeto preservado comprova

O inventário da AUD-526/528 confirmou que o contêiner preserva:
- recovery.rep/project.prp;
- recovery.rep/idata/00/00000000.prp;
- recovery.rep/idata/00/~00000000.db/db.1.gbf;
- arquivos auxiliares/índices da pasta idata.

O 00000000.prp identifica o DomainFile como Program, nome MSVBVM60.DLL e FILE_ID a104eaf63333048680317. A presença do arquivo Program e do banco de dados está comprovada.

Entretanto, as inspeções anteriores não decodificaram o Program Data Map dentro do banco. O project.prp é metadado do projeto e não foi demonstrado que contenha Language ID, Compiler Spec ID, Image Offset, Address Spaces ou overlay records do DomainFile. Não atribuir esses valores ao projeto sem ler a tabela "Program" e os adapters correspondentes.

## Matriz de disponibilidade

| Dado | Fonte lógica identificada | Confirmado no banco preservado? |
|---|---|---|
| Program Name | Program map / DomainFile metadata | Nome MSVBVM60.DLL no DomainFile; map não decodificado |
| Language ID | Program map | Não |
| Language Version | Program map | Não |
| Compiler Spec ID | Program map | Não |
| Image Offset | Program map | Não |
| Address spaces | Language definition + CompilerSpec | Não |
| Overlay spaces | OverlaySpaceDBAdapter | Não |
| AddressMap schema/version | ADDRESS MAP adapter | Não |

## Decisão

Não construir AddressFactory aproximado nem decodificar chaves de AddressMap com suposições. A ausência de metadados confirmados torna qualquer interpretação de endereços potencialmente incorreta, especialmente em presença de espaços segmentados, overlays, endereços deletados ou image-base não zero.

O modelo lógico agora identifica os campos exatos a obter, mas eles residem no Program Data Map e em estruturas do banco. Recuperá-los por API de alto nível requer ProgramDB, que permanece proibido. Recuperá-los por DBHandle ainda exigiria leitor de banco e verificação de schema/versão, também não autorizado nesta etapa.

## Segurança e integridade

Nenhum banco foi aberto. Nenhum ProgramDB/DBHandle foi instanciado. Nenhum parser foi executado. Nenhum arquivo foi alterado. Nenhum Ghidra foi instalado/executado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum workflow, build ou teste foi executado. Nenhum banco de produção foi acessado. VB6, C# e Python permanecem inalterados.

## Próxima etapa — AUD-545

Avaliar se os arquivos auxiliares do projeto (project.prp, 00000000.prp, índices e metadados de DomainFile) expõem de forma independente alguma pista verificável sobre linguagem, compiler spec, image-base ou overlays. Separar estritamente metadados do projeto de registros do DomainObject. Não decodificar páginas DB/GBF nem instanciar APIs. Se não houver evidência suficiente, registrar o limite e manter HOLD.
