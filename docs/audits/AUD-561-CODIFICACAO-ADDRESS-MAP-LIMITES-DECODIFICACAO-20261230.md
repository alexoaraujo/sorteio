# AUD-561 — Codificação lógica da tabela ADDRESS MAP e limites de decodificação

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 5e544c1760600eb69b7c7e981a46fc5eaba80593

## Objetivo

Identificar, por leitura estática do código oficial Ghidra 12.2, os schemas V0/V1 da tabela ADDRESS MAP e a estrutura lógica usada para codificar endereços em long. Determinar quais dados seriam indispensáveis para decodificar endereços de forma confiável, sem abrir o banco histórico.

## Fontes examinadas

Tag Ghidra_12.2_build:
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/map/AddressMapDBAdapter.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/map/AddressMapDBAdapterV0.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/map/AddressMapDBAdapterV1.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/map/AddressMapDB.java

Referências:
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/map/AddressMapDBAdapter.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/map/AddressMapDBAdapterV0.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/map/AddressMapDBAdapterV1.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/map/AddressMapDB.java

Nenhuma classe foi executada. Nenhum banco/DBHandle/ProgramDB foi aberto.

## Achado 1 — Tabela e versões do adapter

AddressMapDBAdapter declara a tabela "ADDRESS MAP" e CURRENT_VERSION = 1.

O schema V1 contém:
- chave primária: Key;
- coluna 0: Space Name (String);
- coluna 1: Segment (Int);
- coluna 2: Deleted (Boolean).

O schema V0 contém:
- chave primária: Key;
- coluna 0: Space Name (String);
- coluna 1: Segment (Int);
- coluna 2: Not Used (Short).

A versão 0 não tem o boolean Deleted. Ao reconstruir os endereços, V0 considera um espaço deletado quando o AddressFactory não encontra o nome persistido; V1 usa o campo Deleted e também verifica se o espaço existe na factory.

Não foi confirmada a versão real da tabela ADDRESS MAP no banco preservado.

## Achado 2 — Papel dos registros base

Os registros da tabela formam um array de endereços-base indexado pela chave do registro. Cada entrada combina Space Name e Segment; a AddressFactory resolve o nome do espaço. Para espaços ausentes, os adapters criam espaços sintéticos Deleted_/Unknown conforme a versão.

O índice do registro não é, por si só, um RVA nem um endereço. Ele é um identificador usado pelo campo baseIndex da codificação de endereços. A resolução exige a lista ordenada/compatível de endereços-base e o AddressFactory correto.

Na versão V0, a leitura força segment=0 para espaços de até 32 bits. Na V1, registros marcados Deleted ou cujo espaço não existe são representados por espaço sintético TYPE_DELETED; o segmento é incorporado ao nome sintético quando não zero e zerado para a construção do endereço.

## Achado 3 — Formato lógico de long na versão corrente

AddressMapDB documenta que os quatro bits superiores do long indicam o tipo de codificação. A implementação reserva 32 bits inferiores para offset e os bits intermediários para o identificador/baseIndex ou namespace ID.

Tipos documentados/implementados:
- 0: codificação antiga Ghidra, para compatibilidade;
- 1: endereço absoluto, relativo a um índice de endereço-base e sem normalização pela imagem-base;
- 2: endereço relocatable, normalmente usado para memória e sujeito à normalização pela imagem-base;
- 3: register;
- 4: stack, podendo incluir namespace ID;
- 5: external, podendo incluir namespace ID;
- 6: variable;
- 7: hash address, com offset de 60 bits;
- 15: no address / sentinela.

Para os tipos 1 e 2, o campo baseIndex ocupa os bits entre o nibble superior e os 32 bits de offset. O cálculo depende da tabela de endereços-base. Para o tipo 2 no default address space, a decodificação adiciona baseImageOffset. Para tipo 1, a decodificação usa o endereço-base absoluto sem adicionar a imagem-base.

O tipo 0 delega à antiga codificação do AddressFactory. Portanto, a decodificação completa precisa manter suporte legado e não pode tratar todos os longs como (space, RVA).

## Achado 4 — Outros espaços e namespaces

Os tipos 3–5 usam AddressFactory e estruturas adicionais:
- register: RegisterSpace e, em casos legados, namespace ID;
- stack: stack space derivado do CompilerSpec e namespace ID;
- external: ExternalSpace e namespace ID;
- variable: VARIABLE_SPACE;
- hash: HASH_SPACE com offset de 60 bits.

O código contém tratamento especial para OldGenericNamespaceAddress e endereços antigos de stack/register/external. O stack também possui tratamento de offsets legados fora dos limites, com truncamento de recuperação. Esses casos impedem um parser simplificado que interprete somente os 32 bits inferiores como offset.

## Achado 5 — Caminhos de upgrade

AddressMapDBAdapter tenta V1 primeiro. Se não conseguir abrir a versão corrente e a exceção indicar versão antiga compatível, procura V0/adapter sem tabela. Em OpenMode.UPGRADE, o método upgrade:
1. lê todos os registros do adapter antigo;
2. deleta a tabela antiga;
3. cria tabela V1;
4. grava novamente os registros convertidos.

Esse caminho é mutador e permanece proibido. Mesmo a leitura por AddressMapDB depende de AddressFactory, DBHandle, modo de abertura e dados de base, portanto não é uma operação metadata-only.

## Implicações para a auditoria MSVBVM60

Uma futura decodificação de endereços persistidos requer, no mínimo:
- schema e versão real da tabela ADDRESS MAP;
- todos os registros e suas chaves, Space Name, Segment e Deleted (conforme versão);
- Language ID e versão;
- Compiler Spec ID;
- Image Offset;
- address spaces originais, auxiliares e overlays;
- compatibilidade dos espaços segmentados e demais espaços especiais;
- tratamento de chaves legadas e namespaces;
- versões e schemas reais de SCOPE ADDRESSES e Symbols.

Não basta conhecer o RVA 0x103C99/0xFD05D ou converter um long hexadecimal diretamente. Os valores de baseIndex só fazem sentido em relação ao conjunto de registros ADDRESS MAP, e os offsets podem ser relocatable, absolutos, segmentados ou de espaços especiais.

## Estado do banco preservado

AUD-527 localizou marcadores de nomes de tabelas e schemas em db.1.gbf, mas não decodificou registros. AUD-541/542 identificaram o encadeamento lógico Symbols → SCOPE ADDRESSES → AddressMap, ainda sem dados reais. AUD-544/560 demonstram que a AddressFactory depende de metadados do programa e, se presentes, de overlays.

Não há evidência de qual versão ADDRESS MAP está no banco MSVBVM60, quais endereços-base existem ou quais espaços foram persistidos. Não inferir versão V1 apenas porque o projeto foi processado por Ghidra 12.2: o banco pode conter schemas históricos e a própria API prevê adapters antigos.

## Decisão

O formato lógico da versão corrente está suficientemente documentado para especificar requisitos de um leitor futuro, mas não para decodificar o banco real. Não implementar decoder, não estimar índices e não atribuir body bounds. Manter HOLD.

## Segurança e integridade

Nenhum banco foi aberto. Nenhum DBHandle/ProgramDB foi instanciado. Nenhum parser foi implementado/executado. Nenhum Ghidra foi instalado/executado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum workflow, build ou teste foi executado. Nenhum código VB6/C#/Python foi alterado. Nenhum acesso a produção/Neon ou SQL/DML ocorreu.

## Próxima etapa — AUD-562

Consolidar a cadeia de dependências de decodificação de SCOPE ADDRESSES: schema/version, LongField value, namespace ID, intervalos From/To e AddressMap. Identificar se há dependência adicional de namespace tree/IDs e quais conversões são necessárias, somente por código-fonte estático. Não abrir registros reais nem implementar parser. Manter HOLD.
