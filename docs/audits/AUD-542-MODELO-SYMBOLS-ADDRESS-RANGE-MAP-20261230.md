# AUD-542 — Modelo de símbolos, AddressMap e intervalos SCOPE ADDRESSES

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 8f829e37d9f6add92b1bc5c12776d542b55e66e4

## Objetivo

Completar o modelo lógico da AUD-541: identificar como o símbolo de função recebe seu ID, como a tabela Symbols representa tipo/endereço/namespace, e como AddressRangeMapDB serializa intervalos. Leitura exclusivamente estática do código Ghidra 12.2.

## Fontes oficiais

Tag Ghidra_12.2_build:
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDatabaseAdapter.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDatabaseAdapterV5.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDB.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/FunctionSymbol.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/util/AddressRangeMapDB.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/map/AddressMap.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/map/AddressMapDB.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/map/AddressMapDBAdapter.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/NamespaceManager.java

URLs:
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDatabaseAdapter.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDatabaseAdapterV5.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDB.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/util/AddressRangeMapDB.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/map/AddressMapDB.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/map/AddressMapDBAdapter.java

## Achado 1 — Tabela Symbols

SymbolDatabaseAdapter declara a tabela "Symbols" e os campos principais:
- Name;
- Address;
- Namespace (ID do símbolo pai/namespace);
- Symbol Type;
- Flags.

Na versão V5, o schema usa chave "Key" e os campos principais acima, além de campos opcionais/esparsos para locator hash, primary, datatype, variable offset, metadados de importação, endereço de programa externo, comentário e biblioteca.

SymbolDatabaseAdapter associa o tipo FUNCTION ao identificador SymbolType.FUNCTION. SymbolDB.getID() retorna a chave do registro (key). SymbolDB decodifica o endereço persistido a partir da coluna Address usando AddressMap. Assim, o ID usado por NamespaceManager é a chave do símbolo, e a tabela Symbols contém a relação entre ID, tipo, endereço e namespace pai.

A classe FunctionSymbol estende MemorySymbol e inicializa a classe-base com record.getKey(), corroborando que o ID da função é a chave do registro de símbolo. Isso é coerente com NamespaceManager.setBody, que usa namespace.getID() como valor em SCOPE ADDRESSES.

## Achado 2 — Estrutura lógica de AddressRangeMapDB

AddressRangeMapDB documenta e implementa um mapa de intervalos por registros:
- chave do registro: endereço inicial codificado;
- coluna TO_COL: endereço final codificado;
- coluna VALUE_COL: valor associado ao intervalo.

O schema é criado com chave "From" e campos LongField + tipo de valor configurado para o mapa. Para SCOPE ADDRESSES, NamespaceManager instancia AddressRangeMapDB com LongField.INSTANCE como tipo do valor. Portanto, o valor do intervalo é um namespace/symbol ID armazenado como inteiro longo.

AddressRangeMapDB.getAddressSet(value) consulta o índice de VALUE_COL e decodifica os limites dos registros. getStartAddress usa addressMap.decodeAddress(record.getKey()); getEndAddress usa addressMap.decodeAddress(record.getLongValue(TO_COL)). A gravação usa addressMap.getKey(startAddr, true) e getKey(endAddr, true).

O código alerta que a ordem numérica das chaves codificadas não precisa coincidir com a ordem dos endereços. Os iteradores especializados mantêm ordenação por endereço. Um parser externo não pode ordenar intervalos simplesmente comparando os longs persistidos.

## Achado 3 — AddressMap

AddressMapDBAdapter declara tabela "ADDRESS MAP". AddressMapDB.getKey(Address, create) delega ao mapa antigo quando aplicável ou codifica endereços relativos; decodeAddress(long) faz a operação inversa.

A existência de "ADDRESS MAP" e a lógica de codificação demonstram que os valores long do range map não devem ser interpretados diretamente como RVAs ou endereços hexadecimais sem decodificação compatível com AddressMap, inclusive espaços e imagem-base.

## Cadeia lógica de recuperação do corpo

Para uma função não externa, o modelo documentado pelo código é:
1. Encontrar em Symbols o registro cujo Symbol Type é FUNCTION e identificar sua chave Key.
2. Ler Address para localizar o endereço de entrada por meio do AddressMap.
3. Ler NamespaceManager/SCOPE ADDRESSES e selecionar os intervalos cujo VALUE_COL corresponde ao ID/chave do símbolo.
4. Decodificar a chave de cada registro como endereço inicial e TO_COL como endereço final, com AddressMap.
5. Aplicar regras de namespace/escopo e, quando necessário, agregar namespaces filhos, conforme NamespaceManager.getAddressSet.

Function Data continua sendo uma tabela auxiliar de atributos de assinatura, não a fonte dos intervalos.

## Limites e riscos

- Não foi lido o banco preservado; não há confirmação de que Symbols esteja na versão V5, que Function Data esteja na versão 3 ou que os registros sigam exatamente os schemas atuais.
- O mapa ADDRESS MAP tem sua própria versão e pode usar adaptação de versões antigas.
- O código AddressRangeMapDB descreve registros lógicos, mas não o layout físico das páginas DBHandle/GBF.
- A tabela "Symbols" tem colunas esparsas e índices; sua interpretação exige o schema real e os tipos de campo efetivos.
- A cadeia acima é modelo estático; não produz body bounds para os endereços da auditoria.
- Não assumir que um registro de intervalo no mapa é completo até validar todos os registros sobrepostos, regras de imagem-base, espaços de endereço e possíveis fragmentações.

## Decisão

O modelo lógico agora identifica as entidades e as relações necessárias: Symbols fornece ID/tipo/endereço/namespace; SCOPE ADDRESSES associa ID a intervalos; AddressMap decodifica os extremos. Isso reduz a ambiguidade do alvo de consulta, mas não torna seguro um parser binário independente.

Para extrair dados reais seria necessário abrir as tabelas pelo subsistema DB do Ghidra ou implementar integralmente seu formato físico, índices, serialização, AddressMap e compatibilidade. A segunda opção não é justificada pela evidência atual. A primeira permanece bloqueada até autorização específica e uso de cópia descartável com hashes antes/depois.

## Segurança e integridade

Nenhum banco foi aberto. Nenhum parser foi implementado/executado. Nenhum arquivo de projeto foi alterado. Nenhum Ghidra foi instalado/executado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum workflow, build ou teste foi executado. Nenhum banco de produção foi acessado. VB6, C# e Python permanecem inalterados.

## Próxima etapa — AUD-543

Verificar estaticamente o contrato de inicialização de SymbolManager, NamespaceManager, AddressMapDB e FunctionManagerDB no ProgramDB, identificando quais componentes e tabelas precisam ser instanciados para resolver a cadeia anterior e quais caminhos podem atualizar/upgrade schemas. Objetivo: confirmar se uma leitura DBHandle isolada seria suficiente ou se a dependência real exige bootstrap do ProgramDB. A recuperação continua HOLD.
