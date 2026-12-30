# AUD-543 — Dependências de inicialização do ProgramDB para consultar corpos de função

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 8d4502f39e6f8a9353ecf8eb32b125322ebf062a

## Objetivo

Determinar se a cadeia Symbols → SCOPE ADDRESSES → AddressMap pode ser consultada com DBHandle isolado ou se a API oficial depende da inicialização de ProgramDB e de diversos managers. Análise estática exclusiva da tag Ghidra_12.2_build.

## Fontes examinadas

- Framework/SoftwareModeling/src/main/java/ghidra/program/database/ProgramDB.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionManagerDB.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolManager.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/NamespaceManager.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/map/AddressMapDB.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/util/AddressRangeMapDB.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDatabaseAdapter.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionAdapter.java

URLs:
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/ProgramDB.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionManagerDB.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolManager.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/NamespaceManager.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/map/AddressMapDB.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/util/AddressRangeMapDB.java

## Achado 1 — ProgramDB requer contexto de programa

O construtor ProgramDB(DBHandle, OpenMode, TaskMonitor, consumer) executa uma sequência ampla:
1. inicia transação "create program";
2. lê metadados do programa, versão de banco e identificadores de linguagem/compiler spec;
3. resolve Language e CompilerSpec;
4. constrói ProgramAddressFactory;
5. chama createManagers(openMode);
6. inicializa ListingDB e ProgramDBChangeSet;
7. chama initManagers(openMode);
8. em modo UPGRADE, executa upgradeDatabase e postUpgrade;
9. registra/restaura opções e fecha a transação.

O modo IMMUTABLE define changeable=false e chama setImmutable() ao final, mas isso não transforma a construção em uma leitura bruta de tabelas. O construtor ainda cria o contexto Program, managers, ListingDB, change set e executa inicialização de managers. A transação é iniciada no construtor antes da inicialização.

## Achado 2 — Managers dependem de AddressFactory, linguagem e DBHandle

ProgramDB.createManagers cria, entre outros:
- AddressMapDB, usando AddressFactory, base image offset e OpenMode;
- MemoryMapDB;
- CodeManager;
- FunctionManagerDB;
- ExternalManagerDB;
- SymbolManager;
- NamespaceManager;
- ReferenceDBManager;
- ProgramDataTypeManager;
- DBPropertyMapManager;
- BookmarkDBManager;
- TreeManager;
- RelocationManager;
- contexto de registradores.

FunctionManagerDB recebe DBHandle e AddressMap, e mantém referência a ProgramDB e NamespaceManager. SymbolManager e NamespaceManager também recebem DBHandle, AddressMap, OpenMode e lock. NamespaceManager requer SymbolManager associado ao Program para resolver Namespace/ID e agrega namespaces filhos em getAddressSet.

AddressMapDB depende de AddressFactory e dos metadados do programa para decodificar endereços corretamente. O mapa não pode ser substituído por simples conversão hexadecimal de longs.

## Achado 3 — OpenMode não é um parser autônomo

ProgramDB aceita modos que incluem READ_ONLY/IMMUTABLE e caminhos de upgrade. createManagers passa o modo aos adapters. Em certos casos, captura VersionException e tenta adapter alternativo em IMMUTABLE; em outros, o modo UPGRADE permite criar managers novos e executar conversões.

O modo IMMUTABLE reduz a possibilidade de alterações através do objeto Program, mas não é equivalente a "não abrir Program". O construtor continua instanciando o modelo de programa. O modo UPGRADE é explicitamente mutável: upgradeDatabase/postUpgrade e adapters de upgrade podem modificar schemas e dados.

Nenhuma dessas rotas foi executada nesta auditoria.

## Conclusão: DBHandle isolado versus API de alto nível

DBHandle isolado pode, em princípio, expor tabelas e registros de baixo nível. Porém, reconstruir corretamente os corpos exige:
- identificar e validar schemas reais;
- decodificar símbolos e IDs;
- construir AddressFactory compatível com linguagem, compiler spec, espaços e imagem-base;
- instanciar/interpretar AddressMap;
- interpretar AddressRangeMapDB e suas regras de intervalos;
- lidar com versões antigas e adaptações de schema sem disparar upgrades.

A API de alto nível FunctionDB/NamespaceManager não é independente de ProgramDB. Uma ferramenta baseada em DBHandle poderia ser um leitor customizado, mas ainda dependeria de partes substanciais do modelo de endereços e dos schemas oficiais. Não há evidência suficiente para afirmar que uma consulta DBHandle genérica é segura ou semanticamente completa para este banco.

## Decisão operacional

Manter HOLD. Não abrir ProgramDB, nem mesmo em modo IMMUTABLE, sob as restrições atuais que proíbem abrir o programa. Não abrir DBHandle contra o artefato original. Não executar OpenMode.UPGRADE ou qualquer rotina que possa alterar schemas/dados.

Se houver autorização futura para inspeção de baixo nível, o procedimento deve ser:
1. duplicar o projeto completo para área descartável;
2. registrar SHA-256 de todos os arquivos e inventário de diretório antes;
3. impor permissões read-only no original e trabalhar apenas na cópia;
4. validar a compatibilidade da distribuição Ghidra com a versão real do banco;
5. usar somente um leitor explicitamente não-mutável, sem ProgramDB, sem upgrade, sem repair;
6. registrar hashes e inventário depois e comparar;
7. interromper se houver sidecar, lock persistente, arquivo novo, mudança de tamanho ou hash.

## Efeito sobre a auditoria

Não há body bounds decodificados para MethCallEngine (0x103C99), ProcCallEngine (0xFD05D) ou 0xFD06C. O ownership de 0xFD06C continua desconhecido. O modelo lógico de AUD-541/542 esclarece onde a informação reside, mas não prova os registros reais.

## Segurança e integridade

Nenhum banco foi aberto. Nenhum ProgramDB ou DBHandle foi instanciado. Nenhum parser foi implementado/executado. Nenhum arquivo foi alterado. Nenhum Ghidra foi instalado/executado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum workflow, build ou teste foi executado. Nenhum banco de produção foi acessado. VB6, C# e Python permanecem inalterados.

## Próxima etapa — AUD-544

Verificar estaticamente os metadados necessários para construir AddressFactory (language ID, compiler spec, image base, address spaces e overlays) e determinar quais estão preservados em project.prp/Program Data Map, sem abrir ProgramDB. O objetivo é avaliar se até o AddressMap pode ser decodificado independentemente com segurança. A recuperação continua HOLD.
