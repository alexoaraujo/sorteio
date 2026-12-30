# AUD-562 — Cadeia de decodificação de SCOPE ADDRESSES e corpos de função

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 1878fbf4bb9c7f82592159e85e2ef8a617380404

## Objetivo

Consolidar, por leitura estática do Ghidra 12.2, como a tabela SCOPE ADDRESSES representa os corpos de namespaces/funções, como seus intervalos são codificados e quais IDs precisam ser relacionados a Symbols. Não abrir o banco histórico nem implementar parser.

## Fontes examinadas

Tag Ghidra_12.2_build:
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/NamespaceManager.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/util/AddressRangeMapDB.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionDB.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDB.java

URLs:
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/NamespaceManager.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/util/AddressRangeMapDB.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionDB.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/symbol/SymbolDB.java

Nenhuma classe foi executada. Nenhum DBHandle/ProgramDB foi instanciado.

## Achado 1 — Construção do mapa de namespaces

NamespaceManager usa a tabela lógica "SCOPE ADDRESSES", instanciando AddressRangeMapDB com:
- AddressMap;
- nome SCOPE ADDRESSES;
- LongField como tipo do valor;
- índice habilitado.

O campo de valor representa o ID do namespace. NamespaceManager.doSetBody obtém namespace.getID(), cria LongField(namespaceID) e grava cada intervalo de endereço do corpo por paintRange.

O mapa é genérico e não é exclusivo de funções. O corpo de uma função é representado pelo mesmo mecanismo de namespace, pois FunctionDB implementa Namespace.

## Achado 2 — Schema lógico do AddressRangeMapDB

AddressRangeMapDB documenta que cada registro representa um intervalo contíguo com valor constante:
- chave do registro: endereço inicial codificado (From);
- coluna 0: endereço final codificado (To), LongField;
- coluna 1: valor do intervalo (Value), aqui LongField(namespace ID).

Ao criar a tabela, o schema é versão 0, chave "From", campos [LongField, valueField], nomes [To, Value]. Para SCOPE ADDRESSES, valueField é LongField e a coluna Value é indexada.

O método findTable verifica quantidade/tipo dos campos e, quando solicitado, a existência do índice de Value. Ele não constitui evidência de que o banco real usa este schema ou que todos os registros sejam válidos.

## Achado 3 — Decodificação dos intervalos

A leitura lógica do mapa faz:
1. decodificar record.getKey() por AddressMap para obter o endereço inicial;
2. decodificar a coluna To por AddressMap para obter o endereço final;
3. ler Value como Field;
4. selecionar registros pelo índice Value quando se busca o conjunto de endereços de um namespace.

AddressRangeMapDB alerta explicitamente que a ordenação dos longs codificados não necessariamente coincide com a ordenação dos endereços. Por isso, a iteração usa AddressKeyRecordIterator e comparações no domínio Address, não simples ordenação numérica dos longs.

O código também trata intervalos que passam pelo wrap da imagem-base: um registro pode representar duas faixas lógicas quando a imagem-base foi movida. A leitura não pode simplesmente trocar From/To quando start > end nem presumir intervalo linear sem aplicar as regras de AddressMap.

## Achado 4 — Relação entre namespace e Symbol

NamespaceManager.getAddressSet(namespace) consulta o mapa usando LongField(namespace.getID()). Em seguida agrega os corpos dos namespaces filhos encontrados entre os símbolos do namespace.

FunctionDB.getBody() delega para program.getNamespaceManager().getAddressSet(this). Portanto, para obter o body de uma função, é necessário:
- identificar o símbolo FUNCTION correto;
- obter a key/ID que identifica o objeto Namespace/Function;
- usar exatamente esse ID como valor de SCOPE ADDRESSES;
- decodificar cada From/To por AddressMap;
- considerar a agregação de namespaces filhos feita por NamespaceManager.

SymbolDB.getID() retorna a identidade do registro de símbolo; FunctionDB é construído a partir da key do registro e resolve FunctionSymbol pela SymbolTable. A equivalência concreta entre uma key específica e os intervalos precisa ser comprovada pelos registros reais, não por nome ou RVA isolado.

## Achado 5 — Consequências para 0x103C99, 0xFD05D e 0xFD06C

A cadeia documental necessária para testar se 0xFD06C pertence ao corpo de ProcCallEngine é:

1. decodificar o registro Symbols correspondente à função, incluindo tipo FUNCTION, key, endereço e namespace;
2. confirmar como a key é usada como ID de Function/Namespace no banco real;
3. consultar todos os registros SCOPE ADDRESSES cujo Value é esse ID;
4. decodificar From e To usando a versão real de ADDRESS MAP e seus registros base;
5. comparar o endereço 0xFD06C no espaço correto com a união dos intervalos;
6. verificar se a agregação de namespaces filhos altera o conjunto efetivo retornado por FunctionDB.getBody().

O mesmo procedimento seria necessário para confirmar o body de MethCallEngine em 0x103C99. O flow 0x103CA2 → 0xFD06C, isoladamente, não responde a essa pergunta.

## Matriz de dependências e estado

| Elemento | Papel | Estado da evidência real |
|---|---|---|
| Symbols | Tipo FUNCTION, endereço, namespace e key | Marcadores/schema localizados; registros não decodificados |
| Function/Namespace ID | Valor usado no mapa de escopo | Relação no código confirmada; IDs reais desconhecidos |
| SCOPE ADDRESSES | Intervalos From/To e Value=LongField | Schema lógico identificado; registros reais não lidos |
| AddressMap | Decodificação de From/To | Formato lógico documentado; versão/registros reais desconhecidos |
| AddressFactory | Resolução de espaços, compiler spec e overlays | Dependências documentadas; metadados reais não lidos |
| Namespace filhos | Agregação do corpo efetivo | Regra de código identificada; relações reais desconhecidas |

## Decisão

O encadeamento lógico entre Symbols, FunctionDB/NamespaceManager, SCOPE ADDRESSES e AddressMap está suficientemente explicado para definir a extração futura, mas nenhum dado real do banco foi decodificado. Não é possível atribuir body bounds a 0x103C99, 0xFD05D ou 0xFD06C.

Não implementar parser especulativo. Não inferir que os intervalos podem ser recuperados apenas por busca de RVA em bytes do GBF. Manter HOLD até existir procedimento autorizado, compatível com schemas reais e capaz de preservar registros brutos e conversões auditáveis.

## Segurança e integridade

Nenhum banco foi aberto. Nenhum DBHandle/ProgramDB foi instanciado. Nenhum parser foi implementado/executado. Nenhum Ghidra foi instalado/executado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum workflow, build ou teste foi executado. Nenhum código VB6/C#/Python foi alterado. Nenhum acesso a produção/Neon ou SQL/DML ocorreu.

## Próxima etapa — AUD-563

Examinar estaticamente como SymbolDatabaseAdapter e FunctionManagerDB criam/resolvem o FunctionSymbol, sua key e endereço de entrada, para fechar a relação entre Symbol record key e namespace ID. Identificar tabelas/versões e possíveis adaptações históricas sem ler registros reais. Manter HOLD.
