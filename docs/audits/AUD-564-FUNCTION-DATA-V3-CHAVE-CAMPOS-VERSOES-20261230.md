# AUD-564 — Function Data V3: chave de registro, campos e versões históricas

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: f18bef65e914298591759d02012cf9d802c8bc1a

## Objetivo

Confirmar estaticamente a chave de Function Data e separar seus campos de propriedades da função dos intervalos de corpo armazenados em SCOPE ADDRESSES. Identificar o tratamento de versões históricas sem abrir o banco.

## Fontes examinadas

Tag Ghidra_12.2_build:
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionAdapter.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionAdapterV3.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionManagerDB.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionDB.java

URLs:
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionAdapter.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionAdapterV3.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionManagerDB.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionDB.java

Nenhuma classe foi executada. Nenhum DBHandle/ProgramDB foi instanciado.

## Achado 1 — Function Data V3

FunctionAdapter declara:
- tabela: Function Data;
- versão corrente na tag: 3;
- chave: ID;
- colunas:
  0. Return DataType ID — Long;
  1. StackPurge — Int;
  2. StackReturnOffset — Int;
  3. StackLocalSize — Int;
  4. Flags — Byte;
  5. Calling Convention ID — Byte;
  6. Return Storage — String.

Flags documentadas incluem varargs, inline, no-return, custom parameter storage e assinatura/source type.

Não há coluna de endereço inicial/final ou intervalo do corpo. Function Data contém propriedades da função, não body bounds.

## Achado 2 — A chave é o ID do símbolo

FunctionAdapterV3.createFunctionRecord(symbolID, returnDataTypeId) cria o registro com FUNCTION_SCHEMA.createRecord(symbolID). getFunctionRecord(functionKey) recupera o registro pela mesma key.

FunctionManagerDB cria FunctionSymbol, obtém symbol.getID() e passa esse ID para createFunctionRecord. FunctionFactory também instancia FunctionDB a partir do registro recuperado pela key.

Isso confirma no código 12.2 a identidade comum entre:
- Symbols.Key;
- FunctionSymbol.getID();
- Function Data.ID/key;
- FunctionDB.getID()/key.

A relação com SCOPE ADDRESSES.Value é feita pelo fato de FunctionDB implementar Namespace e NamespaceManager usar namespace.getID() como valor do mapa.

## Achado 3 — Separação entre Function Data e corpo

FunctionDB.getBody() delega para NamespaceManager.getAddressSet(this). O mapa de corpo está em SCOPE ADDRESSES, não em Function Data.

Logo:
- Function Data não contém body bounds;
- Function Data não permite inferir endereço final da função;
- a ausência de campos de corpo nessa tabela não significa corpo vazio;
- a recuperação do corpo depende de Symbol ID e intervalos SCOPE ADDRESSES decodificados pelo AddressMap.

## Achado 4 — Compatibilidade histórica

FunctionAdapter seleciona V3 primeiro e procura adapters V2, V1 e V0 para leitura de versões antigas. O código prevê tradução de registros e upgrade. A rotina de upgrade copia registros para um handle temporário, remove a tabela antiga e cria V3 na base original.

Esse fluxo não deve ser executado. A versão 3 é somente a versão corrente da fonte Ghidra 12.2, não prova a versão da tabela no banco MSVBVM60 de 2026.

## Matriz de dependências

| Dado | Origem | Função |
|---|---|---|
| Symbol Key | Symbols | Identidade do FunctionSymbol |
| Function Data key | Function Data | Mesma identidade; propriedades |
| Namespace ID | FunctionSymbol/FunctionDB | Identifica o escopo cujo corpo está mapeado |
| SCOPE ADDRESSES.Value | Range map | Associa intervalos ao ID |
| SCOPE ADDRESSES.From/To | Range map + AddressMap | Limites codificados dos intervalos |
| AddressMap/AddressFactory | Program metadata + tabelas auxiliares | Decodifica endereços reais |

## Aplicação ao banco MSVBVM60

Não foram decodificados registros reais de Function Data, Symbols ou SCOPE ADDRESSES. Não sabemos se o banco histórico usa Function Data V3, nem se os IDs das funções unavailable podem ser recuperados. Os endereços 0x103C99, 0xFD05D e 0xFD06C continuam sem body ownership demonstrado.

## Decisão

A chave de Function Data V3 é a identidade do símbolo da função, mas os campos de Function Data não guardam corpo. A AUD-563 fica reforçada: a trilha de body ownership passa por Symbols.Key → Function Data key/FunctionDB ID → SCOPE ADDRESSES.Value → AddressMap.

Manter HOLD. Não abrir registros reais, não executar upgrade e não alterar VB6/C#/Python.

## Segurança e integridade

Nenhum banco foi aberto. Nenhum DBHandle/ProgramDB foi instanciado. Nenhum parser foi implementado/executado. Nenhum Ghidra foi instalado/executado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum workflow, build ou teste foi executado. Nenhum código VB6/C#/Python foi alterado. Nenhum acesso a produção/Neon ou SQL/DML ocorreu.

## Próxima etapa — AUD-565

Examinar estaticamente os adapters históricos V0–V2 de Function Data para listar diferenças de campos e conversões relevantes, sem abrir registros reais. Verificar se versões antigas alteram a relação da chave com Symbol ID ou somente o payload. Manter HOLD.
