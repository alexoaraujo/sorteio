# AUD-541 — Modelo estático de Function Data e armazenamento dos corpos de função

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: e9af754f50776ac9b9013a02407e9496d7fbec78

## Objetivo

Determinar, por leitura estática do código oficial Ghidra 12.2, onde são armazenados os metadados de funções e os intervalos de seus corpos, distinguindo-os das tabelas de fragmentos do Program Tree. Não abrir banco, DomainObject ou ProgramDB.

## Fontes oficiais examinadas

Tag Ghidra_12.2_build:
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionAdapter.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionAdapterV3.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionDB.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionManagerDB.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/NamespaceManager.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/module/FragmentDBAdapter.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/module/FragmentDBAdapterV0.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/module/ModuleManager.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/map/AddressMapDB.java

URLs de referência:
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionAdapter.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionAdapterV3.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionDB.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionManagerDB.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/NamespaceManager.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/module/FragmentDBAdapterV0.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/module/ModuleManager.java

A análise foi exclusivamente estática, via leitura remota do código-fonte. Nenhuma classe foi executada.

## Achado 1 — Function Data não contém body bounds

FunctionAdapter declara FUNCTIONS_TABLE_NAME = "Function Data". FUNCTION_SCHEMA, versão corrente 3, possui chave ID e sete campos:
- Return DataType ID (Long);
- StackPurge (Int);
- StackReturnOffset (Int);
- StackLocalSize (Int);
- Flags (Byte);
- Calling Convention ID (Byte);
- Return Storage (String).

FunctionAdapterV3 abre a tabela "Function Data", verifica a versão do schema e acessa registros por chave. Não há campo de endereço inicial/final nem coluna de intervalos de corpo nesse schema.

FunctionManagerDB mantém referência a NamespaceManager. FunctionDB.getBody() delega a program.getNamespaceManager().getAddressSet(this), exceto o caso especial de função externa, cujo corpo é o próprio endereço de entrada. Portanto, os limites do corpo não podem ser reconstruídos apenas a partir do registro de Function Data.

## Achado 2 — Corpos de funções são representados em SCOPE ADDRESSES

NamespaceManager declara NAMESPACE_MAP_NAME = "SCOPE ADDRESSES" e constrói um AddressRangeMapDB com esse nome, usando AddressMap e valores LongField.

NamespaceManager.setBody(namespace, set) grava cada intervalo do AddressSet na namespaceMap, usando LongField(namespace.getID()) como valor. A leitura privada getAddressSet(namespaceID) consulta namespaceMap.getAddressSet(new LongField(namespaceID)).

NamespaceManager.getAddressSet(namespace) obtém o ID da namespace, recupera os intervalos associados e agrega corpos de namespaces filhos. FunctionDB.getBody() usa esse caminho. Para uma função não externa, o endereço de entrada é um identificador-chave do Function Data, mas a representação de seus intervalos de corpo reside no mapa de endereços de escopos, indexado pelo ID da namespace/símbolo.

Implicação: a recuperação de body bounds exige pelo menos a associação entre registro/símbolo da função, seu ID de namespace e os intervalos de SCOPE ADDRESSES, além da tradução de chaves de endereço via AddressMap. A tabela Function Data isolada é insuficiente.

## Achado 3 — Fragment Table e Fragment Addresses são outra estrutura

FragmentDBAdapterV0 define a tabela por árvore como "Fragment Table" + treeID. Seu schema versão 0 tem chave Key e apenas dois campos: Name e Comments.

ModuleManager define "Fragment Addresses" + treeID e instancia AddressRangeMapDB para mapear intervalos de endereços por fragment ID. getFragmentAddressSet(fragID) consulta esse mapa.

Essas tabelas descrevem os fragmentos do Program Tree, não substituem o mapa de corpos de função. Há, portanto, ao menos duas famílias distintas de mapas de intervalos:
- "SCOPE ADDRESSES": corpos/escopos de namespaces, incluindo funções;
- "Fragment Addresses{treeID}": endereços dos fragmentos de cada árvore.

A semelhança estrutural (AddressRangeMapDB) não autoriza misturar os respectivos IDs ou registros.

## Modelo de dependências inferido do código

1. Function Data: metadados de assinatura/armazenamento da função, chaveada por ID.
2. Symbol/Namespace: fornece o objeto namespace e seu ID.
3. SCOPE ADDRESSES: associa namespace ID a intervalos de endereços.
4. AddressMap: traduz endereços para chaves persistidas nos mapas.
5. Fragment Table e Fragment Addresses: estrutura paralela do Program Tree, não a fonte direta do corpo de função.

Este modelo é uma descrição das responsabilidades das classes no código-fonte, não uma decodificação dos registros do banco preservado.

## Limites da conclusão

- Ainda não foram examinadas integralmente as classes SymbolManager/SymbolDB e AddressRangeMapDB/AddressMapDBAdapter para derivar a codificação dos IDs e dos intervalos no arquivo.
- O código mostra o schema lógico e as chamadas de acesso, mas não decodifica o db.1.gbf específico.
- Não há confirmação de que a versão de schema presente no banco preservado seja a versão 3; isso só pode ser confirmado lendo o registro de schema da tabela real.
- Não há body bounds calculados para 0x103C99, 0xFD05D ou 0xFD06C.
- Não se pode afirmar que 0xFD06C pertence ao corpo de ProcCallEngine.

## Segurança e integridade

Nenhum banco foi aberto. Nenhum parser foi implementado/executado. Nenhum arquivo foi alterado. Nenhum Ghidra foi instalado/executado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum workflow, build ou teste foi executado. Nenhum banco de produção foi acessado. Projetos VB6, C# e Python permanecem inalterados.

## Próxima etapa — AUD-542

Analisar estaticamente:
- SymbolManager e SymbolDB: como FunctionDB se associa ao ID/key de símbolo e namespace;
- AddressRangeMapDB e seus adapters: como intervalos são armazenados e consultados;
- AddressMapDBAdapter e tabelas auxiliares: como endereços são convertidos em chaves persistidas.

Meta: fechar o modelo lógico das dependências sem executar a API. Só depois avaliar se existe forma segura de consulta read-only em cópia descartável. A classificação da recuperação permanece HOLD.
