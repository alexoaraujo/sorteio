# AUD-512 — DEPENDENCIA AUSENTE DO WORKFLOW GHIDRA NA BRANCH DE AUDITORIA

Data: 2026-12-30  
Repositorio: alexoaraujo/sorteio  
Branch: docs/aud-242-form-descriptor-20261228  
HEAD inicial: badb95d2c9e5f51b7df0c90bca0f1d50ce9ec420

## 1. Objetivo

Verificar se a dependencia de instalacao do Ghidra referenciada pelo workflow existente esta presente na arvore Git da branch de auditoria.

## 2. Evidencia

Workflow: `.github/workflows/REA-MSVBVM60-REV32-BH.yml`, blob `63d344ed01cb474ebcced408b112c0e06fec8e77`.

O workflow executa:
`bash decompiler/18_MSVBVM60_RECOVERY/install-ghidra.sh`

Foi consultada a arvore Git recursiva completa da branch, sem truncamento. Resultado:
- workflow presente;
- caminho `decompiler/18_MSVBVM60_RECOVERY/install-ghidra.sh` ausente;
- diretorio `decompiler/18_MSVBVM60_RECOVERY/` ausente;
- nenhuma entrada com esse prefixo na arvore desta branch.

## 3. Impacto

O workflow nao e reproduzivel a partir desta revisao da branch tal como esta escrito: o passo de instalacao referencia um script que nao existe nesta arvore. Isso e um bloqueio independente do fato, registrado na AUD-511, de que o workflow analisa `MSVBVM60.DLL` e nao `Sorteio/Sorteio.exe`.

Nao foi feita inferencia sobre a existencia do arquivo em outras branches ou em historicos externos a arvore consultada.

## 4. Decisao

Nao disparar o workflow existente e nao o reutilizar para a auditoria do PE principal. Nao criar um workflow novo copiando cegamente essa dependencia ausente.

Para uma automacao isolada, primeiro e necessario definir uma fonte verificavel para a distribuicao Ghidra, validar versao e checksum publicados pelo fornecedor, e fixar a JDK suportada. Em seguida, criar workflow manual-only, restrito a branch de auditoria, com checkout do PE e do script extrator da mesma revisao, verificacao de SHA-256/ImageBase e artefatos de log/TSV. Essa automacao deve permanecer sem execucao do PE e sem carga de DLL/OCX/ActiveX.

## 5. Estado de execucao

Nenhum workflow foi disparado. Nenhuma distribuicao Ghidra foi baixada ou instalada. Nenhum PE foi importado. Nenhum script foi compilado ou executado. Nenhum TSV de referencias foi produzido.

## 6. Seguranca

Somente leitura da arvore Git e do workflow versionado. Nenhum executavel iniciado; nenhuma DLL/OCX/ActiveX carregada; Registry nao acessado; banco/Neon nao acessado; nenhum SQL/DML executado. Nenhuma alteracao funcional em VB6, C# ou Python. `main` intocada.
