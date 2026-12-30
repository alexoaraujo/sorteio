# AUD-511 — ESCOPO DO WORKFLOW GHIDRA E IDENTIFICACAO DO ALVO PE

Data: 2026-12-30  
Repositorio: alexoaraujo/sorteio  
Branch: docs/aud-242-form-descriptor-20261228  
HEAD inicial: bf8a8fb0d10b379b68dfa0fb75d1ee029e44341d

## 1. Objetivo

Determinar se o workflow Ghidra existente pode executar o extrator `ModuleMetadataReferences.java` sobre o executavel legado correto.

## 2. Inventario do repositorio

A arvore Git recursiva da branch foi consultada. O executavel legado esta versionado em:
- `Sorteio/Sorteio.exe`
- tamanho registrado na arvore: 909.312 bytes
- blob Git: `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

Tambem estao versionados componentes como `Sorteio/MSVBVM60.DLL` e diversos OCX/DLL. A existencia desses componentes nao autoriza carrega-los nem substitui a analise do executavel principal.

## 3. Workflow encontrado

Arquivo: `.github/workflows/REA-MSVBVM60-REV32-BH.yml`  
Blob: `63d344ed01cb474ebcced408b112c0e06fec8e77`.

A leitura estatica mostra:
- gatilho manual e push na branch `decompiler`;
- checkout explicito da branch `decompiler`;
- setup de JDK 25;
- instalacao de Ghidra 12.2;
- importacao/processamento de `MSVBVM60.DLL`;
- execucao do script `REV32BHReadback.java`;
- validacao de artefatos especificos REV32-BH.

Portanto, esse workflow nao importa `Sorteio/Sorteio.exe`, nao aponta para `ModuleMetadataReferences.java` e nao produz o TSV de referencias de metadata solicitado pela auditoria atual.

## 4. Decisao

Workflow considerado fora de escopo. Nao foi disparado. Reutiliza-lo como se analisasse `Sorteio.exe` seria incorreto e poderia misturar evidencias de binarios distintos.

A arvore Git permite identificar o blob do executavel, mas o tamanho e o blob SHA do Git nao sao o SHA-256 do conteudo PE. Nesta etapa nao foi baixado nem recalculado o SHA-256 do binario. O hash SHA-256 anteriormente anotado para o PE deve ser confrontado com o arquivo exato antes da execucao Ghidra.

## 5. Proximo passo seguro

Criar um workflow separado e explicitamente restrito a branch `docs/aud-242-form-descriptor-20261228`, que:
1. obtenha `Sorteio/Sorteio.exe` da mesma revisao Git;
2. calcule e registre SHA-256 do arquivo e confirme ImageBase PE `0x00400000`;
3. importe somente o PE em projeto Ghidra temporario;
4. execute `ModuleMetadataReferences.java` com diretorio de saida temporario;
5. arquive logs, versoes Ghidra/JDK, hash do fonte e TSV;
6. nao execute o programa nem carregue DLL/OCX/ActiveX.

A criacao/execucao desse workflow requer revisao separada das permissoes e do ambiente. Nenhuma execucao foi realizada nesta auditoria.

## 6. Seguranca

Somente leitura da arvore Git e do YAML versionado. Nenhum workflow disparado, nenhum binario executado, nenhuma DLL/OCX carregada, Registry nao acessado, banco/Neon nao acessado, nenhum SQL/DML executado. Nenhuma alteracao funcional nos projetos VB6, C# ou Python. `main` intocada.
