# AUD-540 — Viabilidade de parser independente para o banco Ghidra db.1.gbf

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: b76274e3bc0f9a7a54392340baf5549af0233c01

## Objetivo

Avaliar se o banco preservado do projeto Ghidra pode ser interpretado por parser independente, estritamente read-only, sem abrir DomainObject/ProgramDB e sem modificar o artefato original.

## Evidência física já registrada

A AUD-527 registrou o arquivo db.1.gbf com 22.511.616 bytes, SHA-256 619bc0bf26ef11c296fac21724da21b048efedaf809259dd3641495d49375f48 e marcadores de nomes de tabelas, incluindo Function Parameters, Function Definitions, Function Data, Fragment Table, Range Map e estruturas de instruções/referências.

A presença dessas strings confirma nomes/esquemas de tabelas no arquivo, mas não fornece por si só codificação dos registros, índices, páginas, tipos de dados ou relações entre tabelas.

## Fontes oficiais examinadas

Código-fonte da tag Ghidra_12.2_build:
- Framework/DB/src/main/java/db/Database.java
- Framework/DB/src/main/java/db/DBHandle.java
- Framework/DB/src/main/java/db/buffers/LocalBufferFile.java
- Framework/DB/src/main/java/db/buffers/LocalManagedBufferFile.java
- Framework/DB/src/main/java/db/buffers/BufferFile.java

Links:
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/DB/src/main/java/db/Database.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/DB/src/main/java/db/DBHandle.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/DB/src/main/java/db/buffers/LocalBufferFile.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/DB/src/main/java/db/buffers/LocalManagedBufferFile.java
- https://github.com/NationalSecurityAgency/ghidra/blob/Ghidra_12.2_build/Ghidra/Framework/DB/src/main/java/db/buffers/BufferFile.java

A leitura foi estática por fonte remota. Nenhum código foi baixado para execução, compilado ou executado.

## Achados técnicos

### Formato e armazenamento

LocalBufferFile declara a extensão .gbf. Database identifica arquivos de buffer por prefixos db., ver. e change., seguidos da extensão .gbf. Isso é compatível com a nomenclatura observada no artefato db.1.gbf.

Database mantém gerenciamento de versões e buffers. O construtor de banco não versionado chama scanFiles(false); a variante repair=true pode remover arquivos antigos/orfãos. Portanto, qualquer uso de caminhos que permitam repair deve ser excluído do procedimento de inspeção.

### Acesso DBHandle

Database.open(TaskMonitor) cria um DBHandle a partir de LocalManagedBufferFile. A documentação o descreve como abertura para uso não-update e diz que o handle retornado não suporta a operação Save. DBHandle oferece acesso às tabelas por nome, por exemplo getTable(String).

A classe LocalBufferFile possui construtor que recebe readOnly e abre RandomAccessFile com modo "r" quando verdadeiro. LocalManagedBufferFile, no construtor usado por Database.open, passa true ao construtor da classe-base. O construtor mantém ainda estado próprio openForUpdate; portanto, não se deve inferir todo o comportamento de mutação apenas do nome do método ou de um booleano isolado. A API pública Database.open e o contrato do handle devem ser considerados em conjunto.

### Por que isso não constitui parser independente

DBHandle e LocalBufferFile são o próprio subsistema de banco do Ghidra. Utilizá-los seria uma abertura programática do banco Ghidra, ainda que sem abrir o objeto Program. Isso não é um parser independente nem uma especificação pública autossuficiente do formato binário.

A leitura direta dos registros exige compreender:
- organização dos buffers e identificadores;
- alocação e freelists;
- páginas, índices e árvores;
- serialização de chaves/valores;
- tipos e codificação dos registros;
- relacionamentos entre tabelas de domínio e tabelas de símbolos/funções;
- regras de versão e compatibilidade.

A evidência disponível não demonstra que esses detalhes estejam especificados como formato estável para consumidores externos. Não foi encontrado nesta etapa um parser independente, validado e compatível com o banco específico.

## Matriz de opções

| Opção | Sem abrir Program? | Independente do Ghidra? | Decisão |
|---|---|---|---|
| Busca binária de strings | Sim | Sim | Já executada; insuficiente para registros |
| Parser binário próprio | Potencialmente | Sim | HOLD: formato não especificado |
| DBHandle/Database.open | Sim, em princípio | Não | Não executar nesta etapa |
| DomainFile.getDomainObject | Não | Não | Proibido |
| ProgramDB/FunctionManager | Abre modelo Program | Não | Proibido |

"Sem abrir Program" não significa ausência de risco de escrita: qualquer parser próprio ou biblioteca deve operar somente em cópia descartável, com hashes antes/depois e permissões de filesystem somente leitura.

## Decisão

Não implementar parser próprio com base apenas nos marcadores ASCII e no prefixo do arquivo. Isso exigiria adivinhar estruturas binárias e poderia gerar falsos registros ou atribuições de função incorretas.

Não executar DBHandle nesta etapa: embora o código oficial permita identificar uma rota de abertura do banco em modo não-update, isso não é independente e requer uma análise separada do ciclo de vida, do estado openForUpdate, de eventuais locks e de todos os caminhos de mutação.

A alternativa tecnicamente mais sólida continua sendo, em etapa futura e isolada, uma ferramenta oficial Ghidra 12.2 em cópia descartável, inicialmente limitada a DomainFile metadata. A leitura de Function Definitions e Function Data provavelmente exige acesso ao banco de domínio e/ou ProgramDB, o que continua bloqueado até uma autorização específica e um plano de não mutação.

## Consequências para os endereços auditados

Nenhum registro de função foi decodificado. Não há nova evidência sobre:
- limites de corpo de MethCallEngine (0x103C99);
- limites de corpo de ProcCallEngine (0xFD05D);
- ownership de 0xFD06C;
- correspondência entre Function Definitions, Function Data e Fragment Table.

A classificação continua HOLD. Não inferir body bounds a partir de endereços de entrada ou strings de nomes de tabelas.

## Segurança e integridade

Nenhum parser foi implementado ou executado. Nenhum arquivo do banco foi alterado. Nenhum Ghidra foi instalado ou executado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum workflow, build ou teste foi executado. Nenhum banco de produção foi acessado. Os projetos VB6, C# e Python permanecem sem alterações.

## Próxima etapa

AUD-541 — analisar estaticamente o modelo de tabelas do Ghidra para Function Definitions, Function Data e Fragment Table, incluindo classes de schema e serialização da tag 12.2. O objetivo é produzir mapa de dependências e determinar se a consulta de body bounds requer ProgramDB, sem instanciar ou abrir o programa.
