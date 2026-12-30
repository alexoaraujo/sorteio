# AUD-530 — Proveniência verificável do instalador Ghidra e bloqueio do fluxo de abertura do binário

**Data:** 2026-12-30  
**Repositório:** `alexoaraujo/sorteio`  
**Branch de documentação:** `docs/aud-242-form-descriptor-20261228`  
**Base verificada antes da escrita:** `9381ce10f99e65a27542597337a22e6862441ac8`  
**Escopo:** leitura estática de workflow e scripts já existentes. Nenhum workflow foi executado.

## 1. Instalador Ghidra já versionado

A leitura de `decompiler/18_MSVBVM60_RECOVERY/install-ghidra.sh` na branch `decompiler` identificou uma instalação explicitamente fixada:
- URL de origem: `https://github.com/NationalSecurityAgency/ghidra/releases/download/Ghidra_12.2_build/ghidra_12.2_PUBLIC_20261016.zip`;
- SHA-256 esperado do ZIP: `2c2cd776db3c1f6a097ba418922378ac3649cadd5e844a6f5f088ae628a7be67`;
- verificação executada pelo script: `sha256sum -c`;
- destino esperado: `ghidra_12.2_PUBLIC`;
- ferramenta headless esperada: `support/analyzeHeadless`.

Isso fornece uma origem e um hash concretos para uma eventual instalação controlada. O pacote não foi baixado nem instalado nesta auditoria.

## 2. Workflow de readback encontrado

O arquivo `.github/workflows/REA-MSVBVM60-REV32-BH.yml`, presente na branch de documentação examinada, descreve outro fluxo de recuperação:
- faz checkout explícito da branch `decompiler`;
- restaura o projeto histórico por `restore_msvbvm60_project.py`;
- instala Ghidra 12.2 pelo script acima;
- copia o diretório do projeto para `project-work`;
- invoca `analyzeHeadless` com `-process MSVBVM60.DLL -noanalysis`;
- executa o script `REV32BHReadback.java` e verifica arquivos TSV de saída.

O script de restauração verifica hashes e membros do artefato, e extrai o TAR. A chamada headless subsequente abre/processa o programa `MSVBVM60.DLL` no Ghidra, embora especifique `-noanalysis`. Isso não é execução nativa da DLL, mas é carregamento do binário no ambiente Ghidra.

## 3. Por que o workflow não foi executado

A restrição vigente desta auditoria proíbe carregar `MSVBVM60.DLL`. Portanto, a opção `-noanalysis` não torna esse workflow admissível: o comando ainda processa/carrega o programa. Além disso, o workflow foi concebido para uma leitura REV32-BH e não demonstra, por si só, que os dados necessários para resolver os endereços `0x103C99`, `0xFD05D` e `0xFD06C` serão exportados.

Não executar o workflow evita:
- checkout/uso operacional da branch `decompiler`;
- download e instalação do Ghidra;
- carregamento do binário proibido;
- geração de conclusões fora do escopo da auditoria atual.

## 4. Próximo caminho tecnicamente admissível

A próxima solução precisa separar a leitura do banco do carregamento do programa:
1. obter a distribuição Ghidra 12.2_PUBLIC apenas se o ambiente isolado e a política de execução permitirem; verificar o ZIP pelo SHA-256 fixado acima;
2. determinar, com documentação/API oficial, se o projeto pode ser aberto e seus registros consultados sem abrir/processar o Program `MSVBVM60.DLL`;
3. se isso não for possível, manter o bloqueio e solicitar um export adicional gerado em ambiente autorizado, contendo Function Definitions, Function Data, fragmentos, limites de corpo e Listing para os endereços em questão;
4. validar os exports com hashes e comparação com os TSVs históricos antes de qualquer alteração de código.

A leitura de metadados do projeto não deve ser confundida com carregamento do binário, e nenhuma técnica de parsing improvisado do `db.1.gbf` deve ser usada.

## 5. Estado das conclusões

- O pacote oficial do Ghidra 12.2 está identificado por URL e SHA-256 no script versionado.
- Existe workflow histórico de readback, mas ele carrega o programa no Ghidra e, portanto, não foi executado.
- A existência desse workflow não resolve body ownership nem os fluxos computados das funções-alvo.
- `0xFD06C` permanece sem atribuição comprovada.
- Nenhuma semântica COM/evento foi inferida.
- Nenhum código VB6/C#/Python foi atualizado.

## 6. Segurança e integridade

- Somente leitura estática de workflow e scripts versionados.
- Nenhum download, instalação ou execução de workflow.
- Nenhum Ghidra iniciado.
- Nenhuma DLL/OCX/ActiveX carregada.
- Nenhum Registry ou banco de produção/Neon acessado.
- Nenhum projeto-fonte modificado.

## 7. Decisão

**HOLD — instalador fixado e workflow incompatível com a restrição de não carregar a DLL.** O avanço depende de um método oficial de leitura do projeto que não abra o Program, ou de exportação controlada já produzida em ambiente autorizado. O caminho headless existente não será executado sob as restrições atuais.
