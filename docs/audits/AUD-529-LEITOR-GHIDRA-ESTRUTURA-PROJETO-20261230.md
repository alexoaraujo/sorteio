# AUD-529 — Validação de disponibilidade do leitor e estrutura do projeto Ghidra

**Data:** 2026-12-30  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Base verificada antes da escrita:** `7abab7e2f38406c0676a4f6b237be707e6499368`  
**Escopo:** inspeção passiva do pacote preservado e verificação de disponibilidade local de leitor Ghidra.

## 1. Resultado da inspeção do pacote

O ZIP contém seis itens: `analysis-status.txt`, `analysis.log`, `functions.tsv`, `historical-report.json`, `manifest.json` e `project.tar.gz`.

O TAR contém 16 entradas, incluindo:
- `recovery.gpr`;
- `recovery.rep/project.prp`;
- `recovery.rep/idata/00/00000000.prp`;
- `recovery.rep/idata/00/~00000000.db/db.1.gbf`;
- índices e arquivos de journal da pasta `idata`.

Observações:
- `recovery.gpr` está vazio (0 bytes);
- `project.prp` contém apenas metadado XML de proprietário `runner`;
- `00000000.prp` identifica um Program chamado `MSVBVM60.DLL`;
- o banco `db.1.gbf` tem 22.511.616 bytes;
- SHA-256 calculado em fluxo para `db.1.gbf`: `619bc0bf26ef11c296fac21724da21b048efedaf809259dd3641495d49375f48`;
- o SHA-256 do `project.tar.gz` confere com o manifesto, conforme AUD-528.

A estrutura é consistente com um projeto Ghidra exportado, mas a inspeção de nomes de arquivos e metadados não decodifica registros internos nem demonstra compatibilidade de leitura.

## 2. Disponibilidade do leitor

Foi verificada a disponibilidade no ambiente local de trabalho. Não foi encontrada distribuição Ghidra 12.2_PUBLIC, biblioteca/API de banco Ghidra ou ferramenta de linha de comando Ghidra instalada nos diretórios locais examinados. Há Java no ambiente, mas Java isoladamente não fornece o leitor de banco Ghidra.

O log histórico identifica a distribuição `ghidra_12.2_PUBLIC` usada no job que gerou a análise. Isso não equivale à disponibilidade dessa distribuição neste ambiente atual.

Não foi feita instalação, download, abertura do projeto ou tentativa de parser alternativo.

## 3. Decisão técnica

**A leitura dos registros internos fica bloqueada por ausência do leitor compatível.** Não é tecnicamente seguro inferir offsets, registros, intervalos de função ou instruções diretamente dos bytes de `db.1.gbf` sem a implementação de formato correspondente.

O caminho reproduzível recomendado para a próxima execução controlada:
1. obter a distribuição oficial Ghidra 12.2_PUBLIC correspondente ao ambiente registrado;
2. verificar origem e integridade do pacote da distribuição antes do uso;
3. manter ZIP/TAR originais imutáveis e trabalhar em cópia isolada;
4. abrir a cópia em modo controlado, sem análise automática e sem executar/carregar o programa analisado;
5. exportar por API oficial somente metadados necessários: Function Definitions, Function Data, Fragment Table, limites dos corpos, Listing/instruções e referências para `0x103C99`, `0xFD05D` e `0xFD06C`;
6. registrar versão exata, parâmetros, hashes de entrada/saída e logs;
7. comparar os dados extraídos com os TSVs históricos antes de atualizar qualquer conclusão.

Se a API exigir abrir o programa analisado, a execução deve permanecer em ambiente isolado e não executar o conteúdo do programa. Não se deve permitir análise automática que regrave a cópia-base sem uma cópia descartável separada.

## 4. Consequências para as hipóteses abertas

Até a extração com leitor compatível:
- ownership de `0xFD06C` permanece indeterminado;
- não há base para associar `0xFD06C` ao corpo de `ProcCallEngine`;
- os fluxos computados em `ProcCallEngine` continuam sem destino resolvido;
- os estados `unavailable` das entradas `0x103C99` e `0xFD05D` continuam sem explicação individual;
- não atualizar código VB6, C# ou Python com semântica não demonstrada.

## 5. Segurança e integridade

- Inspeção somente leitura do ZIP/TAR.
- Hash do banco calculado em fluxo, sem extração persistente ou alteração do artefato.
- Nenhum Ghidra foi iniciado.
- Nenhuma DLL, OCX ou ActiveX foi carregado.
- Nenhum Registry ou banco de produção/Neon foi acessado.
- Nenhum workflow ou build foi executado.
- Nenhum projeto VB6/C#/Python foi modificado.

## 6. Status

**HOLD — bloqueio ambiental identificado e plano reproduzível definido.** A versão histórica está identificada, mas o leitor correspondente não está disponível no ambiente atual. A próxima etapa segura é provisionar/verificar Ghidra 12.2_PUBLIC em ambiente isolado autorizado e então exportar metadados via API oficial, sem tentar decodificar manualmente o banco.
