# AUD-548 — Revisão de consistência cruzada dos relatórios AUD-540 a AUD-547

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 4b7114c4e85635f481966e82f9405bf6927f75e3

## Objetivo

Revisar os oito relatórios mais recentes publicados na branch autorizada, verificando presença de metadados de auditoria, continuidade dos identificadores, hashes e fatos técnicos centrais. Não alterar relatórios anteriores sem divergência demonstrada.

## Escopo e verificação de readback

Foram relidos os arquivos:
- AUD-540-VIABILIDADE-PARSER-INDEPENDENTE-DB1-20261230.md
- AUD-541-MODELO-FUNCTION-DATA-SCOPE-ADDRESSES-20261230.md
- AUD-542-MODELO-SYMBOLS-ADDRESS-RANGE-MAP-20261230.md
- AUD-543-DEPENDENCIAS-PROGRAMDB-LEITURA-FUNCOES-20261230.md
- AUD-544-METADADOS-ADDRESSFACTORY-ADDRESSMAP-20261230.md
- AUD-545-LIMITES-METADADOS-PROJETO-DOMAINFILE-20261230.md
- AUD-546-CONTRATO-SEGURANCA-INSPECAO-GHIDRA-20261230.md
- AUD-547-MATRIZ-CONSOLIDADA-EVIDENCIAS-PENDENCIAS-20261230.md

Resultado da verificação:
- 8 de 8 arquivos encontrados na branch autorizada;
- 8 de 8 incluem data 2026-12-30;
- 8 de 8 identificam a branch autorizada;
- 8 de 8 mantêm explicitamente o estado HOLD;
- hashes de blob e quantidades de linhas foram obtidos no readback.

## Identificadores de conteúdo confirmados

| Relatório | Blob SHA | Linhas |
|---|---|---:|
| AUD-540 | fa7d8e698d00f010dd70ca1343e07374ffbc9506 | 103 |
| AUD-541 | fe71c8276fc862fbf00967be9b2e4781f0896d58 | 104 |
| AUD-542 | 20316ef7b4e79df3fc43dfe8dbdf13a77556fe53 | 101 |
| AUD-543 | aaf24adf5a03d103ce67852a55b88b2341891c9d | 113 |
| AUD-544 | 683c7155160e4087fcb5f567a9439f37fa0287ae | 113 |
| AUD-545 | 650f07fc543fa6a974b641befd6a09ec4c7bbef1 | 86 |
| AUD-546 | 2c6343b9a3656327170b0de8c074676c0f9c4202 | 106 |
| AUD-547 | 4056549ffe6f6174dec5d09ce8133048e7aabf05 | 109 |

## Consistência técnica cruzada

### 1. Cadeia de dados

Os relatórios mantêm a mesma distinção:
- Symbols identifica símbolo, chave, tipo, endereço e namespace;
- Function Data contém atributos de função, não body bounds;
- SCOPE ADDRESSES representa intervalos associados a namespace/symbol ID;
- ADDRESS MAP traduz chaves de endereços com AddressFactory;
- Fragment Table/Fragment Addresses são estrutura separada de Program Tree.

Não foi encontrada afirmação posterior que trate Function Data ou Fragment Table como substituto de SCOPE ADDRESSES.

### 2. Requisitos de AddressFactory

AUD-544 e AUD-545 mantêm consistência: Language ID, Language Version, Compiler Spec ID e Image Offset são campos do Program Data Map; DomainFile/project metadata confirmam identidade/tipo do arquivo, mas não os valores internos necessários à reconstrução de endereços. Overlays também não foram decodificados.

### 3. Abertura e risco

AUD-540, AUD-543 e AUD-546 distinguem DBHandle do ProgramDB:
- DBHandle é parte do subsistema DB do Ghidra, não parser independente;
- ProgramDB IMMUTABLE ainda instancia o modelo Program e managers;
- UPGRADE/repair/save e caminhos mutadores permanecem proibidos;
- nenhuma alternativa foi executada.

### 4. Endereços-alvo

A trilha mantém:
- MethCallEngine: entrada 0x103C99;
- ProcCallEngine: entrada 0xFD05D;
- flow exportado: 0x103CA2 → 0xFD06C;
- ownership de 0xFD06C: desconhecido.

Nenhum relatório recente converte proximidade numérica em prova de body ownership. Nenhum pseudocódigo de função adjacente é usado como substituto das funções unavailable.

### 5. Proveniência e estado de recuperação

Os valores históricos permanecem:
- project.tar.gz SHA-256 0cf6c8813d36765cbbdcabb0832686b2a5cedacea769bae3ec4df04a1a461eab;
- db.1.gbf SHA-256 619bc0bf26ef11c296fac21724da21b048efedaf809259dd3641495d49375f48;
- analysis=timeout;
- functions=4793, historical_verified=41, candidate=4791, unavailable=2;
- recovery_checkpoint=HOLD;
- equivalence_certified=false.

## Resultado

Na verificação documental e nos campos estruturados acima, não foi detectada divergência que justificasse editar AUD-540 a AUD-547. Nenhum relatório anterior foi reescrito.

Esta revisão é de consistência entre documentos e metadados de GitHub; não é nova validação do conteúdo binário do banco, dos registros de funções ou do runtime Ghidra.

## Segurança e integridade

Nenhum arquivo anterior foi alterado. Nenhum banco foi aberto. Nenhum DBHandle/ProgramDB foi instanciado. Nenhum parser foi executado. Nenhum Ghidra foi instalado/executado. Nenhuma DLL, OCX ou ActiveX foi carregada. Nenhum workflow, build ou teste foi executado. Nenhum banco de produção foi acessado. VB6, C# e Python permanecem inalterados.

## Próxima etapa — AUD-549

Verificar a trilha de Git da branch autorizada desde AUD-540: commits, pais, caminhos alterados e ausência de alterações de código. Confirmar separadamente o HEAD de main e registrar que nenhuma remediação do incidente AUD-530 foi feita. Não modificar outras branches.
