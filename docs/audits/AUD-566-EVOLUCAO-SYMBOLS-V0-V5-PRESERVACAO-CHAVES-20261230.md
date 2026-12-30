# AUD-566 — Evolução dos adapters Symbols V0–V5 e preservação das chaves

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 7c7eebddcbc566626a7b9782c8aa5360e9affb63

## Objetivo

Examinar estaticamente a evolução dos adapters Symbols V0–V5 e identificar se as rotinas de tradução preservam a chave do registro. Delimitar o que isso demonstra — e o que não demonstra — sobre a identidade FunctionSymbol/Namespace em bancos históricos.

## Fontes examinadas

Tag Ghidra_12.2_build:
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDatabaseAdapter.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDatabaseAdapterV0.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDatabaseAdapterV1.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDatabaseAdapterV2.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDatabaseAdapterV3.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDatabaseAdapterV4.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDatabaseAdapterV5.java

URLs:
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDatabaseAdapter.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDatabaseAdapterV0.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDatabaseAdapterV1.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDatabaseAdapterV2.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDatabaseAdapterV3.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDatabaseAdapterV4.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDatabaseAdapterV5.java

Nenhuma classe foi executada. Nenhum banco foi aberto.

## Achado 1 — Versões e evolução estrutural

A fonte Ghidra 12.2 contém adapters Symbols V0, V1, V2, V3, V4 e V5. A versão corrente V5 possui chave Key e campos Name, Address, Namespace, Symbol Type, Flags, Locator Hash, Primary, Datatype, Variable Offset e colunas específicas para símbolos externos, comentários e bibliotecas.

As versões anteriores evoluem de layouts mais simples:
- V0: Name, Dynamic, Local, Primary e Address;
- V1: Name, Address, Parent, Type, campos de dados genéricos e Comment;
- V2: amplia dados específicos, incluindo texto de endereço externo e Flags;
- V3: separa string data e acrescenta colunas esparsas de hash/primary/datatype/offset;
- V4: remove a coluna genérica string data e distribui campos específicos por tipo;
- V5: acrescenta campos externos/importados e metadados de biblioteca conforme o schema corrente.

A tabela mantém a identidade primária do registro como Key em todas essas versões documentadas.

## Achado 2 — Traduções preservam record.getKey()

Os métodos translateRecord dos adapters V0, V1, V2, V3 e V4 criam um registro no schema corrente usando record.getKey() como chave do novo registro. A conversão reorganiza colunas e dados opcionais, mas não calcula uma nova key de símbolo.

No V0, há tratamento especial para registros dinâmicos/locais e criação de símbolos convertidos. Nos adapters seguintes, campos como nome, endereço codificado, namespace pai e tipo são copiados para as colunas atuais, com transformação de payload conforme versão.

Isso é evidência de que as rotinas de upgrade preservam a key dos registros Symbols durante a migração para schema corrente. Não é, isoladamente, prova de que todas as tabelas auxiliares antigas usam exatamente a mesma convenção de ID nem de que o banco MSVBVM60 contém uma dessas versões.

## Achado 3 — Endereço e namespace continuam campos distintos

Nas versões V1–V5, os adapters mantêm campos separados para:
- Address: chave codificada, resolvida pelo AddressMap;
- Parent/Namespace: ID do namespace pai;
- Symbol Type: classificação do registro;
- Key: identidade do próprio símbolo.

A chave primária não deve ser confundida com o endereço de entrada. O campo Namespace não é body bounds. A resolução de um endereço depende de AddressMap; a resolução de um namespace depende da identidade de outro símbolo/namespace.

## Achado 4 — Construção do FunctionSymbol

Na fonte 12.2, SymbolManager.SymbolFactory lê Address e Symbol Type do registro, decodifica Address via AddressMap e instancia FunctionSymbol quando o tipo é FUNCTION. FunctionSymbol recebe o DBRecord, cuja key fundamenta a identidade do SymbolDB.

NamespaceManager usa namespace.getID() como LongField no Value de SCOPE ADDRESSES. Isso confirma a cadeia para o modelo atual. Combinado com as traduções de Symbols V0–V4, há evidência de preservação das keys durante a migração dos registros Symbols.

Entretanto, Function Data V0–V2 possui adapters próprios e payload histórico distinto. A igualdade entre a key de Function Data antiga e a key Symbols precisa ser estabelecida pelo caminho completo de abertura/resolução para cada versão, não apenas pela tradução de cada tabela isoladamente.

## Achado 5 — Upgrade pode alterar o banco

SymbolDatabaseAdapter.upgrade cria estrutura temporária, copia/ajusta registros, deleta a tabela Symbols anterior e instala o schema novo. Esse caminho é mutador e permanece proibido. A existência de um adapter read-only no código não autoriza instanciar DBHandle ou abrir o banco nesta auditoria.

## Matriz de conclusão

| Questão | Conclusão baseada no código 12.2 |
|---|---|
| Symbols V0–V5 usam key de registro? | Sim |
| Traduções V0–V4 preservam record.getKey()? | Sim |
| Address é armazenado diretamente como RVA? | Não; é chave codificada por AddressMap |
| Namespace é a key do símbolo pai? | Sim, campo separado da key própria |
| FunctionSymbol usa a key do registro Symbols? | Sim, no modelo atual |
| Isso prova schema/version real do banco MSVBVM60? | Não |
| Isso prova a key correspondente nas tabelas auxiliares antigas? | Não, sem trilha de versão integrada |
| Isso prova body bounds de MethCallEngine/ProcCallEngine? | Não |

## Decisão

A evolução de Symbols e a preservação da key durante upgrades estão documentadas. Para o banco histórico, ainda faltam versão real, registros Symbols, versões de Function Data e SCOPE ADDRESSES, além da decodificação AddressMap. Não atribuir body bounds e manter HOLD.

## Segurança e integridade

Nenhum banco foi aberto. Nenhum DBHandle/ProgramDB foi instanciado. Nenhum parser foi implementado/executado. Nenhum Ghidra foi instalado/executado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum workflow, build ou teste foi executado. Nenhum código VB6/C#/Python foi alterado. Nenhum acesso a produção/Neon ou SQL/DML ocorreu.

## Próxima etapa — AUD-567

Fazer revisão cruzada das dependências Symbols, Function Data, SCOPE ADDRESSES, ADDRESS MAP, Program Data Map e Overlay Spaces, produzindo um contrato único de dados mínimos e validações para eventual leitor independente, sem implementar parser ou abrir o banco. Manter HOLD.
