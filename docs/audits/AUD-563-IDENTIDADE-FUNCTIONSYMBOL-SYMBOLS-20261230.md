# AUD-563 — Identidade de FunctionSymbol, chave Symbols e vínculo com Function Data

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 1e29c65150f5dc1eea9ce804a3a3090737f02791

## Objetivo

Fechar, por leitura estática do código Ghidra 12.2, como a tabela Symbols identifica funções, como FunctionManagerDB resolve a função por endereço e como FunctionDB usa o namespace ID para consultar SCOPE ADDRESSES. Não ler registros do banco histórico.

## Fontes examinadas

Tag Ghidra_12.2_build:
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDatabaseAdapter.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDatabaseAdapterV5.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolManager.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionManagerDB.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionDB.java

URLs:
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDatabaseAdapter.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDatabaseAdapterV5.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolManager.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionManagerDB.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionDB.java

Nenhuma classe foi executada. Nenhum DBHandle/ProgramDB foi instanciado.

## Achado 1 — Schema Symbols V5

SymbolDatabaseAdapter declara a tabela "Symbols". SymbolDatabaseAdapterV5 define schema versão 5, com chave "Key" e campos:
- Name (String);
- Address (Long);
- Namespace (Long);
- Symbol Type (Byte);
- Flags (Byte);
- Locator Hash (Long);
- Primary (Long);
- Datatype (Long);
- Variable Offset (Int);
- ExtOrigImportName (String);
- ExtProgAddr (String);
- Comment (String);
- LibPath (String);
- LibOrdinal (Int).

A tabela indexa, entre outros, Address, Name, Parent/Namespace ID, Locator Hash e campos opcionais. O schema V5 é o schema da fonte Ghidra 12.2; a versão real do banco preservado não foi consultada.

SymbolDatabaseAdapter contém constante SYMBOL_TYPE_FUNCTION associada a SymbolType.FUNCTION. A coluna Address não é endereço textual: o SymbolManager lê seu Long e o decodifica por AddressMap.

## Achado 2 — Chave do registro e identidade do símbolo

SymbolManager.SymbolFactory recebe DBRecord, lê:
- Address encoded em SYMBOL_ADDR_COL;
- Symbol Type em SYMBOL_TYPE_COL;
- endereço decodificado por addrMap.decodeAddress(addr).

Para tipo FUNCTION, instancia FunctionSymbol com o DBRecord original. A identidade de SymbolDB é baseada na key do registro; SymbolDB.getID() expõe essa identidade.

A coluna Namespace representa o ID do namespace pai, não o endereço de entrada nem o corpo. Não confundir:
- Symbols.Key: ID do símbolo/função;
- Symbols.Address: endereço codificado do símbolo;
- Symbols.Namespace: ID do namespace pai;
- SCOPE ADDRESSES.Value: ID do namespace/função cujo corpo é armazenado.

## Achado 3 — Resolução da função pelo endereço de entrada

FunctionManagerDB.getFunctionAt(entryPoint):
1. consulta o símbolo primário no endereço de entrada;
2. verifica se o tipo do símbolo é FUNCTION;
3. usa symbol.getID() para resolver a FunctionDB.

O FunctionFactory instancia FunctionDB a partir do registro correspondente. Ao criar uma função, FunctionManagerDB cria FunctionSymbol no endereço de entrada, cria o registro Function Data usando symbol.getID(), instancia FunctionDB e grava o corpo via NamespaceManager.setBody(function, body).

Isso demonstra a relação de identidade no modelo atual do código: o ID/key do FunctionSymbol é reutilizado para o registro Function Data e como ID de Namespace para SCOPE ADDRESSES.

## Achado 4 — Cadeia consolidada de identidade e corpo

No modelo Ghidra 12.2, a cadeia é:

1. Symbols: registro cujo tipo é FUNCTION, com Key, Address e Namespace.
2. SymbolManager: decodifica Address e instancia FunctionSymbol a partir do registro.
3. FunctionManagerDB: resolve FunctionDB a partir do ID/key do FunctionSymbol.
4. Function Data: registro auxiliar indexado pelo ID do símbolo/função, contendo propriedades da função, mas não o corpo.
5. FunctionDB.getBody(): delega a NamespaceManager.getAddressSet(this).
6. NamespaceManager: usa function.getID() como LongField para consultar SCOPE ADDRESSES.
7. AddressRangeMapDB: decodifica a key From e a coluna To via AddressMap e agrega intervalos cujo Value corresponde ao ID.

O campo Symbols.Namespace identifica o pai/escopo lexical. Ele não substitui o ID da função usado como valor em SCOPE ADDRESSES.

## Achado 5 — Limites e compatibilidade histórica

A cadeia acima é comprovada no código da tag 12.2, mas ainda não comprova:
- que o banco histórico usa Symbols V5;
- que o banco usa exatamente as versões atuais de Function Data e SCOPE ADDRESSES;
- que os registros Symbols dos RVAs 0x103C99 e 0xFD05D existem e têm tipo FUNCTION;
- que os IDs desses registros estão relacionados aos valores esperados em SCOPE ADDRESSES;
- que os valores Address podem ser decodificados sem os metadados e registros ADDRESS MAP;
- que 0xFD06C pertence ou não ao corpo de ProcCallEngine.

Adapters históricos de Symbols podem precisar de tradução/upgrades. O método de upgrade de SymbolDatabaseAdapter copia/ajusta registros e deleta/recria a tabela; permanece proibido.

## Aplicação às funções indisponíveis

Para MethCallEngine e ProcCallEngine, a confirmação de body ownership exige localizar cada registro Symbols pelo endereço decodificado, validar tipo FUNCTION e key, resolver o ID do FunctionSymbol, então consultar todos os intervalos SCOPE ADDRESSES por esse ID. Somente depois será possível comparar 0xFD06C ao conjunto de endereços de ProcCallEngine.

O nome de função em functions.tsv e o RVA do export não fornecem a key Symbols nem os intervalos do corpo.

## Decisão

A relação estrutural Symbol Key → FunctionSymbol ID → FunctionDB ID → SCOPE ADDRESSES.Value está fechada para a implementação Ghidra 12.2. Não há dados reais suficientes para aplicá-la ao banco MSVBVM60 preservado. Manter HOLD e não atribuir body bounds.

## Segurança e integridade

Nenhum banco foi aberto. Nenhum DBHandle/ProgramDB foi instanciado. Nenhum parser foi implementado/executado. Nenhum Ghidra foi instalado/executado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum workflow, build ou teste foi executado. Nenhum código VB6/C#/Python foi alterado. Nenhum acesso a produção/Neon ou SQL/DML ocorreu.

## Próxima etapa — AUD-564

Revisar os adapters de Function Data e sua chave de registro para confirmar se a identidade usada por FunctionManagerDB é sempre a Symbol Key e identificar diferenças históricas de schema. Separar os campos de propriedades da função dos dados de corpo. Não abrir registros reais nem executar APIs. Manter HOLD.
