# AUD-568 — Matriz de acessibilidade dos metadados do projeto e registros do ProgramDB

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 0250cc319d183808c06526abfe9b55dc03d23ffc

## Objetivo

Revisar o contrato AUD-567 à luz do contêiner Ghidra preservado e classificar os dados necessários como metadados de projeto, metadados do DomainFile, registros internos do ProgramDB ou dependências que não podem ser inferidas sem leitura do banco.

## Evidência física já inventariada

AUD-526/528/529 documentam:
- recovery.gpr (vazio no TAR examinado);
- recovery.rep/project.prp;
- recovery.rep/idata/00/00000000.prp;
- recovery.rep/idata/00/~00000000.db/db.1.gbf;
- arquivos auxiliares e índices da pasta idata.

O arquivo 00000000.prp foi identificado como DomainFile de content type Program, nome MSVBVM60.DLL e FILE_ID a104eaf63333048680317. O banco db.1.gbf foi identificado por caminho e tamanho, sem interpretação de registros.

Esses achados não equivalem à leitura de Program Data Map ou das tabelas internas do programa.

## Matriz de acessibilidade

| Informação | Local lógico | Classificação | Estado comprovado |
|---|---|---|---|
| Nome do projeto Ghidra | project.prp / locator | Metadata-only de projeto | Não extraído como campo estruturado nesta etapa |
| Pasta/estrutura do projeto | diretórios project/recovery.rep | Metadata-only | Inventário físico documentado |
| Nome DomainFile | 00000000.prp | Metadata-only de DomainFile | MSVBVM60.DLL |
| Content type | 00000000.prp | Metadata-only de DomainFile | Program |
| FILE_ID | 00000000.prp | Metadata-only de DomainFile | a104eaf63333048680317 |
| Language ID | Program Data Map | DB-record | Não lido |
| Language Version | Program Data Map | DB-record | Não lido |
| Compiler Spec ID | Program Data Map | DB-record | Não lido |
| Image Offset | Program Data Map | DB-record | Não lido |
| Program DB Version | Program Data Map | DB-record | Não lido |
| Address spaces da linguagem | definição de Language + CompilerSpec | Dependência externa/ProgramDB | Não reconstruídos |
| Stack space | CompilerSpec | Dependência externa/ProgramDB | Não reconstruído |
| Overlay Spaces | tabela Overlay Spaces | DB-record | Marcador não interpretado; registros não lidos |
| ADDRESS MAP | tabela ADDRESS MAP | DB-record | Marcador encontrado no inventário bruto; versão/registros não lidos |
| Symbols | tabela Symbols | DB-record | Marcador/schema localizado; registros não lidos |
| Function Data | tabela Function Data | DB-record | Marcador/schema localizado; registros não lidos |
| SCOPE ADDRESSES | Range Map - SCOPE ADDRESSES | DB-record | Marcador/schema localizado; registros não lidos |
| Function body bounds | derivado de Symbols + SCOPE ADDRESSES + AddressMap | Dependência combinada de ProgramDB | Não disponíveis |
| Listing/disassembly | Listing/CodeManager e estruturas relacionadas | Dependência de ProgramDB | Não exportados nos shards textuais documentados |
| Bytes de instrução e body ownership | Memory/Listing + Function/Namespace | Dependência de ProgramDB | Não comprovados |

## Interpretação

### 1. Metadados de projeto

project.prp e o locator descrevem o projeto e sua organização. O inventário físico prova a presença de diretórios e arquivos, mas não prova Language ID, Compiler Spec ID ou Image Offset do programa.

### 2. Metadados de DomainFile

00000000.prp fornece identidade e tipo do DomainFile. O FILE_ID não é Symbol ID, Function ID, endereço de entrada ou ID de namespace. Não usar esse valor para resolver funções.

### 3. Metadados internos do ProgramDB

Os dados necessários para construir AddressFactory e interpretar AddressMap pertencem ao Program Data Map e às tabelas internas. O inventário bruto de nomes em db.1.gbf não revela registros, tipos, versões ou valores.

### 4. Dados derivados

Body bounds não são metadados de projeto nem atributos de DomainFile. Resultam da correlação de símbolos/funções com os intervalos de SCOPE ADDRESSES, após decodificação de endereço compatível. O estado atual dos exports dos shards não contém esses intervalos.

## Consequência operacional

A simples inspeção de project.prp ou 00000000.prp não desbloqueia a reconstrução de AddressFactory. O banco db.1.gbf permanece o único contêiner preservado que pode conter os registros internos necessários, mas sua leitura exige um método validado e autorização específica.

A inspeção por ProgramDB/DomainObject continua bloqueada. A tentativa de leitura direta por DBHandle ou parser independente também permanece em HOLD até validação do formato e autorização. Não assumir que um arquivo chamado .prp é equivalente a tabela interna nem que a presença de um marcador ASCII prova schema ativo.

## Decisão

A classificação do contrato AUD-567 está concluída. Apenas nome/content type/FILE_ID do DomainFile e a estrutura física do projeto estão comprovados no nível de metadados. Language, compiler spec, image-base, overlays, registros Symbols/Function Data/SCOPE ADDRESSES e body bounds permanecem desconhecidos.

Não há atualização segura a fazer nos projetos VB6, C# ou Python com esta evidência.

## Segurança e integridade

Nenhum banco foi aberto. Nenhum DBHandle/ProgramDB foi instanciado. Nenhum parser foi implementado/executado. Nenhum Ghidra foi instalado/executado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum workflow, build ou teste foi executado. Nenhum código VB6/C#/Python foi alterado. Nenhum acesso a produção/Neon ou SQL/DML ocorreu.

## Próxima etapa — AUD-569

Fazer uma revisão final de suficiência da linha de investigação body ownership, listando exatamente quais novas evidências poderiam mudar o estado HOLD e evitando novas auditorias repetitivas sobre os mesmos fontes estáticos. Em paralelo, selecionar uma frente independente de reconstrução do aplicativo que possua evidência já preservada e possa avançar sem runtime MSVBVM60 ou banco de produção. Manter as restrições de segurança.
