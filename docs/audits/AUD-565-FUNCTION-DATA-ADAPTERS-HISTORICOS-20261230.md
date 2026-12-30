# AUD-565 — Adapters históricos V0–V2 de Function Data e limites de identidade

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 6baedaad27e8cea9e417074ac7a7146b097501dc

## Objetivo

Comparar estaticamente os adapters V0, V1 e V2 da tabela Function Data com V3, identificando campos históricos e conversões. Avaliar com cautela se a key preservada no upgrade prova identidade com Symbols.Key em todas as versões.

## Fontes examinadas

Tag Ghidra_12.2_build:
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionAdapter.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionAdapterV0.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionAdapterV1.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionAdapterV2.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionAdapterV3.java

URLs:
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionAdapter.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionAdapterV0.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionAdapterV1.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionAdapterV2.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/function/FunctionAdapterV3.java

Nenhuma classe foi executada. Nenhum banco foi aberto.

## Achado 1 — Versões e payloads históricos

A cadeia de adapters reconhecida pela fonte 12.2 é V3, V2, V1 e V0.

| Versão | Campos históricos identificados |
|---|---|
| V0 | Return DataType ID (Long), StackPurge (Int), StackParamOffset (Int), StackReturnOffset (Int), StackLocalSize (Int) |
| V1 | Campos V0 + Flags (Byte) |
| V2 | Campos V1 + Calling Convention ID (Byte) |
| V3 | Return DataType ID, StackPurge, StackReturnOffset, StackLocalSize, Flags, Calling Convention ID, Return Storage |

V3 remove StackParamOffset em favor da calling convention e introduz Return Storage. A fonte comenta ainda evolução de flags e armazenamento de parâmetros.

## Achado 2 — Conversões realizadas pelos adapters

V0 → formato corrente:
- copia Return DataType ID, StackPurge, StackReturnOffset e StackLocalSize;
- StackParamOffset antigo não é copiado;
- define Flags com FUNCTION_CUSTOM_PARAM_STORAGE_FLAG;
- define Calling Convention ID como 0;
- Return Storage fica null.

V1 → formato corrente:
- copia os campos principais;
- não copia StackParamOffset;
- preserva Flags e adiciona FUNCTION_CUSTOM_PARAM_STORAGE_FLAG;
- Calling Convention ID é definido como 0;
- Return Storage fica null.

V2 → formato corrente:
- copia os campos principais;
- não copia StackParamOffset;
- preserva Flags e adiciona FUNCTION_CUSTOM_PARAM_STORAGE_FLAG;
- preserva Calling Convention ID;
- Return Storage fica null.

Essas traduções são projeções de propriedades e não recuperam corpo, endereço de entrada, instruções ou body bounds.

## Achado 3 — Tratamento da chave

Em V0, V1 e V2, getFunctionRecord(functionKey) busca a linha por table.getRecord(functionKey). translateRecord copia record.getKey() para a key do registro corrente criado em memória.

V3 cria o registro com FUNCTION_SCHEMA.createRecord(symbolID). FunctionManagerDB no caminho corrente passa symbol.getID() para createFunctionRecord.

O código dos adapters antigos preserva a key existente, mas as funções translateRecord não executam um mapeamento explícito da key antiga para Symbols.Key. O nome local entryPointKey usado nas rotinas de tradução não é prova independente da semântica da key em cada versão histórica.

Portanto, não generalizar a identidade Symbols.Key = Function Data.ID para todos os bancos antigos apenas com base no caminho V3. A semântica histórica precisa ser confirmada pela revisão da evolução de SymbolDatabaseAdapter, FunctionManagerDB e pelos schemas efetivos do banco.

## Achado 4 — Upgrade é mutador

FunctionAdapter.upgrade:
1. cria DBHandle temporário;
2. copia registros traduzidos para adapter V3 temporário;
3. deleta a tabela antiga do handle principal;
4. cria Function Data V3 no handle principal;
5. copia registros convertidos.

A execução do upgrade altera schema e dados, sendo proibida nesta auditoria. A rota de leitura por adapter antigo não autoriza executar o fluxo de upgrade.

## Consequências para body ownership

Mesmo quando Function Data V0–V3 é legível, seus campos descrevem propriedades e convenções da função. Nenhuma dessas versões fornece o conjunto de intervalos do corpo. Para a relação com SCOPE ADDRESSES:
- V3 atual: código comprova FunctionDB ID derivado do símbolo;
- V0–V2: key preservada na tradução, mas equivalência histórica com Symbols.Key requer prova adicional;
- todos os casos: o corpo está em SCOPE ADDRESSES, com endereços decodificados por AddressMap.

O banco MSVBVM60 ainda não teve a versão real de Function Data nem a de Symbols confirmadas.

## Decisão

As diferenças de payload entre V0–V3 estão documentadas. A equivalência universal entre a key histórica de Function Data e Symbols.Key permanece não provada nesta análise estática. Não usar a suposição para decodificar SCOPE ADDRESSES ou atribuir body bounds. Manter HOLD.

## Segurança e integridade

Nenhum banco foi aberto. Nenhum DBHandle/ProgramDB foi instanciado. Nenhum parser foi implementado/executado. Nenhum Ghidra foi instalado/executado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum workflow, build ou teste foi executado. Nenhum código VB6/C#/Python foi alterado. Nenhum acesso a produção/Neon ou SQL/DML ocorreu.

## Próxima etapa — AUD-566

Examinar a evolução dos adapters Symbols V0–V5 e do SymbolManager para verificar quando a key de símbolo e a identidade de Function/Namespace se alinham, e se há migração de IDs no upgrade. Distinguir esquema atual de versões históricas. Não abrir registros reais, não executar upgrades e manter HOLD.
