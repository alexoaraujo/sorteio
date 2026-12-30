# AUD-560 — Schema estático de Overlay Spaces e dependências de AddressFactory

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 6a4978b91d956bdf09986754c9e33fccb53e46fd

## Objetivo

Aprofundar a análise da AUD-544, identificando o schema lógico da tabela Overlay Spaces, sua versão histórica e sua participação na inicialização do AddressFactory. Leitura exclusivamente estática do código oficial Ghidra 12.2.

## Fontes examinadas

Tag Ghidra_12.2_build:
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/OverlaySpaceDBAdapter.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/OverlaySpaceDBAdapterV0.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/OverlaySpaceDBAdapterV1.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/ProgramDB.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/ProgramAddressFactory.java
- Framework/SoftwareModeling/src/main/java/ghidra/program/database/map/AddressMapDB.java

URLs:
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/OverlaySpaceDBAdapter.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/OverlaySpaceDBAdapterV0.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/OverlaySpaceDBAdapterV1.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/ProgramDB.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/SoftwareModeling/src/main/java/ghidra/program/database/ProgramAddressFactory.java

Nenhuma classe foi executada e nenhum banco foi aberto.

## Achado 1 — Tabela Overlay Spaces, versão 1

OverlaySpaceDBAdapter declara TABLE_NAME = "Overlay Spaces". OverlaySpaceDBAdapterV1 define schema versão 1:
- chave: ID;
- coluna 0: Overlay Space Name (String);
- coluna 1: Base Space Name (String).

O registro liga um ID persistido a um nome de overlay e ao nome do address space-base. initializeOverlaySpaces percorre os registros, valida que o nome não conflita com espaço existente, resolve o espaço-base no ProgramAddressFactory e adiciona o overlay usando a chave do registro.

Portanto, a identidade do overlay depende tanto do registro persistido quanto da AddressFactory construída a partir de Language/CompilerSpec.

## Achado 2 — Compatibilidade com versão 0

OverlaySpaceDBAdapterV0 reconhece schema versão 0. O schema histórico comentado contém:
- chave ID;
- Overlay Space Name;
- Base Space Name;
- Minimum Offset;
- Maximum Offset.

O próprio código marca Minimum Offset e Maximum Offset como obsoletos e ignorados durante a conversão V0 → schema corrente. O iterador V0 converte os registros para o schema atual preservando a chave, nome e espaço-base.

Implicação: os campos Minimum/Maximum do schema legado não devem ser usados como limites do corpo de funções nem como prova de tamanho/alcance do overlay. Eles não são consumidos na conversão atual.

## Achado 3 — Caminho de abertura e mutação

ProgramDB.createManagers obtém OverlaySpaceDBAdapter usando DBHandle e OpenMode e chama initializeOverlaySpaces(addressFactory).

OverlaySpaceDBAdapter.getOverlaySpaceAdapter:
- tenta primeiro V1;
- se OpenMode.UPGRADE e schema antigo, executa upgrade;
- se schema upgradable e OpenMode.IMMUTABLE, tenta adapter V0 de leitura;
- em outros casos, propaga VersionException.

O método upgrade usa scratch pad, cria tabela temporária, copia registros, deleta a tabela original e cria a versão nova. Esses caminhos são explicitamente mutadores e permanecem proibidos.

Mesmo a rota IMMUTABLE faz parte da construção de ProgramDB e inicializa espaços no ProgramAddressFactory. Não é metadata-only e não autoriza abrir o programa.

## Achado 4 — Consequência para AddressMap

AddressMapDB recebe AddressFactory e baseImageOffset. Os overlays são adicionados à factory antes da construção/uso do AddressMap, pois as chaves persistidas precisam resolver os espaços de endereço corretos.

Não é seguro decodificar chaves de AddressMap antes de confirmar:
- Language ID e Language Version;
- Compiler Spec ID;
- Image Offset;
- schema e registros da tabela Overlay Spaces;
- nome e espaço-base de cada overlay;
- versão efetiva do ADDRESS MAP e tratamento de espaços antigos/deletados.

Um RVA ou inteiro persistido não identifica sozinho o address space correto.

## Estado do banco preservado

A AUD-527 identificou nomes de tabelas internas no db.1.gbf, mas não decodificou registros. Não há confirmação se o banco MSVBVM60 histórico usa Overlay Spaces versão 0 ou 1, nem se possui overlays. A existência da tabela no código-fonte não prova que haja registros no banco preservado.

## Decisão

A AUD-544 é complementada: Overlay Spaces é dependência necessária para uma reconstrução completa de AddressFactory/AddressMap quando houver overlays. A tabela tem schema lógico simples na versão 1, mas sua versão real e seus registros no banco não foram consultados.

Não implementar parser de overlays nem inferir que não existem overlays. Não abrir DBHandle/ProgramDB para obter os registros. Manter HOLD.

## Segurança e integridade

Nenhum banco foi aberto. Nenhum DBHandle/ProgramDB foi instanciado. Nenhum parser foi implementado/executado. Nenhum Ghidra foi instalado/executado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum workflow, build ou teste foi executado. Nenhum código VB6/C#/Python foi alterado.

## Próxima etapa — AUD-561

Analisar estaticamente a tabela ADDRESS MAP e seus adapters V0/V1 para identificar como nomes/IDs de address spaces e offsets são codificados, incluindo limites do mapeamento e compatibilidade. Não abrir registros reais nem assumir que schema corrente corresponde ao banco histórico. Manter HOLD.
