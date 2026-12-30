# AUD-567 — Contrato integrado de dados para recuperação de body bounds Ghidra

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 62f33d615edb6dddfca6cb68289739728a0c4183

## Objetivo

Consolidar os requisitos identificados nas AUD-541/542/543/544/560/561/562/563/564/565/566 em um contrato integrado de dados mínimos para determinar body ownership de 0x103C99, 0xFD05D e 0xFD06C. O documento é especificação de requisitos, não implementação de parser.

## Fontes de referência

Código oficial Ghidra 12.2:
- ProgramDB, ProgramAddressFactory, OverlaySpaceDBAdapter V0/V1;
- AddressMapDB e AddressMapDBAdapter V0/V1;
- SymbolDatabaseAdapter V0–V5 e SymbolManager;
- FunctionAdapter V0–V3, FunctionManagerDB e FunctionDB;
- NamespaceManager e AddressRangeMapDB.

Relatórios internos:
- AUD-541 — Function Data e SCOPE ADDRESSES;
- AUD-542 — Symbols e AddressRangeMapDB;
- AUD-543 — inicialização de ProgramDB;
- AUD-544 — metadados AddressFactory/AddressMap;
- AUD-560 — Overlay Spaces;
- AUD-561 — ADDRESS MAP;
- AUD-562 — SCOPE ADDRESSES;
- AUD-563 — FunctionSymbol;
- AUD-564/565 — Function Data atual e histórico;
- AUD-566 — evolução Symbols.

## 1. Contrato mínimo: Program Data Map

Antes de interpretar qualquer endereço, obter e preservar:
- Program DB Version;
- Language ID;
- Language Version;
- Compiler Spec ID;
- Image Offset;
- nome/identidade do programa e metadados de origem disponíveis.

Regras:
- não inferir Language ID por nome do binário;
- não inferir Compiler Spec pelo formato PE ou arquitetura;
- não assumir Image Offset zero;
- suportar o caso legado sem Language ID apenas se a regra oficial de tradução puder ser reproduzida sem upgrade;
- registrar valor bruto e conversão interpretada separadamente.

Estado no banco histórico: nenhum desses valores foi extraído do Program Data Map.

## 2. Contrato mínimo: AddressFactory e overlays

Construir AddressFactory somente após identificar a Language e CompilerSpec exatos. Preservar:
- default address space;
- todos os espaços originais e suas características;
- stack space derivado do CompilerSpec;
- espaços OTHER, EXTERNAL, HASH e VARIABLE conforme o modelo Ghidra;
- tabela Overlay Spaces e sua versão;
- para cada overlay: ID, nome e base space;
- estado de espaços ausentes/deletados.

Não tratar os campos Minimum/Maximum do schema Overlay Spaces V0 como limites de funções; a implementação atual os ignora na conversão para V1.

Estado no banco histórico: nenhum registro Overlay Spaces foi decodificado; existência de overlays desconhecida.

## 3. Contrato mínimo: ADDRESS MAP

Preservar:
- versão real do schema;
- todas as chaves de registros;
- Space Name;
- Segment;
- Deleted (quando aplicável);
- ordem/índices originais;
- metadados necessários para identificar espaços antigos ou deletados.

Decodificar endereços considerando:
- os quatro bits superiores de tipo de endereço;
- 32 bits de offset e campo intermediário de índice/namespace;
- tabela de endereços-base;
- Image Offset e normalização;
- codificação legada V0;
- register, stack, external, variable, hash e no-address;
- segmentação e wrap-around.

Não ordenar registros apenas pelos longs codificados para deduzir a ordem dos endereços. Não interpretar chave como RVA sem AddressMap.

Estado no banco histórico: versão e registros reais desconhecidos.

## 4. Contrato mínimo: Symbols

Preservar:
- versão real do schema;
- Key;
- Name;
- Address codificado;
- Namespace/Parent ID;
- Symbol Type;
- Flags e campos opcionais relevantes.

Para cada função:
- exigir Symbol Type = FUNCTION;
- identificar key/ID do registro;
- decodificar Address via ADDRESS MAP;
- identificar namespace pai sem confundi-lo com a identidade do símbolo;
- registrar origem da classificação e campos brutos.

Adapters V0–V4 preservam record.getKey() nas traduções observadas para o schema corrente V5, mas isso não dispensa confirmar o schema real e as relações com tabelas auxiliares antigas.

Estado no banco histórico: apenas marcadores de schema foram localizados; registros Symbols não foram decodificados.

## 5. Contrato mínimo: Function Data

Preservar:
- versão real;
- key;
- Return DataType ID;
- StackPurge;
- StackReturnOffset;
- StackLocalSize;
- Flags;
- Calling Convention ID;
- Return Storage, conforme versão.

Function Data é tabela de propriedades. Não extrair body bounds dela. V0–V2 têm payloads diferentes e traduções que não devem ser aplicadas especulativamente. A relação histórica da key com Symbols deve ser validada para a versão real.

Estado no banco histórico: schema real e registros desconhecidos.

## 6. Contrato mínimo: SCOPE ADDRESSES

Preservar todos os registros sem normalização destrutiva:
- From: chave do registro, endereço inicial codificado;
- To: LongField, endereço final codificado;
- Value: LongField, ID do namespace/função;
- schema/version, tipos de campo e índice Value.

Para cada função:
1. correlacionar Symbol Key com o ID de Function/Namespace conforme a versão real;
2. selecionar todos os registros cujo Value corresponde ao ID;
3. decodificar From e To pelo AddressMap;
4. preservar intervalos múltiplos;
5. tratar wrap-around e segmentação;
6. agregar namespaces filhos conforme NamespaceManager;
7. manter representação bruta e representação decodificada lado a lado.

Estado no banco histórico: somente marcadores de tabela/schema identificados; nenhum registro foi interpretado.

## 7. Validações de consistência obrigatórias

Um leitor futuro só pode produzir body bounds se:
- todos os schemas e versões forem reconhecidos;
- nenhum campo obrigatório estiver ausente;
- cada AddressMap baseIndex resolver para um registro existente;
- cada Space Name resolver no AddressFactory ou for representado conforme regra histórica de espaço deletado;
- os intervalos From/To forem decodificáveis e válidos;
- os IDs Symbol/Function/Namespace tiverem relação demonstrada;
- a função tiver tipo FUNCTION e endereço de entrada consistente;
- o conjunto de intervalos for preservado integralmente;
- não houver upgrade, repair, escrita ou conversão destrutiva;
- cada resultado puder ser reproduzido a partir dos registros brutos.

Qualquer falha de validação resulta em HOLD para a função afetada, sem fallback por proximidade numérica.

## 8. Teste de body ownership para 0xFD06C

Somente depois de satisfazer os contratos acima:
- obter o ID comprovado de ProcCallEngine (entrypoint 0xFD05D);
- reconstruir seu conjunto de intervalos;
- localizar o address 0xFD06C no espaço correto;
- verificar membership no conjunto, incluindo intervalos fragmentados;
- registrar registros brutos, decodificação e resultado booleano;
- revisão independente deve reproduzir o resultado.

O fluxo 0x103CA2 → 0xFD06C é evidência de controle de fluxo, não substitui a verificação de membership.

## 9. Estado de completude

| Camada | Modelo no código 12.2 | Dados reais do banco |
|---|---|---|
| Program Data Map | Identificado | Não lidos |
| AddressFactory | Dependências identificadas | Não reconstruído |
| Overlay Spaces | Schemas V0/V1 identificados | Não lidos |
| ADDRESS MAP | Schemas V0/V1 e codificações identificados | Não lidos |
| Symbols | V0–V5 e key preservada em traduções identificados | Não lidos |
| Function Data | V0–V3 identificados | Não lidos |
| SCOPE ADDRESSES | Range map e Value=LongField identificados | Não lidos |
| Body MethCallEngine | Critério definido | Desconhecido |
| Body ProcCallEngine | Critério definido | Desconhecido |
| Ownership 0xFD06C | Critério definido | Desconhecido |

## Decisão

O contrato integrado de extração e validação está especificado. A implementação de parser independente continua não autorizada e tecnicamente prematura sem confirmar os schemas reais e sem um método de leitura do GBF validado.

Não abrir o banco, não instanciar DBHandle/ProgramDB, não executar upgrade/repair, não instalar/executar Ghidra e não carregar DLL. Manter HOLD. Os projetos VB6/C#/Python permanecem inalterados porque esta linha de evidência ainda não fornece semântica aplicável ao aplicativo Sorteio.

## Segurança e integridade

Nenhum banco foi aberto. Nenhum parser foi implementado/executado. Nenhum Ghidra foi instalado/executado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum workflow, build ou teste foi executado. Nenhum código VB6/C#/Python foi alterado. Nenhum acesso a produção/Neon ou SQL/DML ocorreu.

## Próxima etapa — AUD-568

Fazer revisão de consistência do contrato integrado contra as limitações do artefato preservado: distinguir dados acessíveis em project.prp/00000000.prp dos dados internos que só existem em Program Data Map, ADDRESS MAP, Symbols, Function Data e SCOPE ADDRESSES. Classificar cada item como metadata-only, DB-record, dependência de ProgramDB ou não demonstrado. Manter HOLD.
