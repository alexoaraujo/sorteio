# AUD-510 — CORRELACAO DO EXTRATOR DE METADATA COM SCRIPTS GHIDRA EXISTENTES

Data: 2026-12-30  
Repositorio: alexoaraujo/sorteio  
Branch: docs/aud-242-form-descriptor-20261228  
HEAD inicial verificado: 7aef679347352d0a96623f47131b77efe9b38a15

## 1. Escopo

Comparar estaticamente `ModuleMetadataReferences.java` com scripts Ghidra ja versionados no mesmo diretorio, procurando precedentes internos para as chamadas de API usadas pelo novo extrator. Nenhum script foi executado.

## 2. Fontes comparadas

- `ModuleMetadataReferences.java`, blob `986f2893b9b4bc8cfad9eca62a090ef55aa4d01d`, 79 linhas.
- `Frame4D0750Readback.java`, blob `d93500f3bc3e47ca651393382662cf74a0034085`, 107 linhas.
- `Frame4D0750DecodeBranches.java`, blob `d4bbf19529be56fa1e58a394248222130f0fd1f5`, 20 linhas.

## 3. APIs com precedente no repositorio

Os scripts existentes ja utilizam:
- `GhidraScript`;
- `currentProgram.getReferenceManager().getReferencesTo(address)`;
- `ReferenceIterator` e `Reference`;
- `Listing.getInstructionAt(fromAddress)`;
- `Files.writeString(..., StandardCharsets.UTF_8)`.

O extrator novo utiliza as mesmas familias de API e acrescenta `Listing.getCodeUnitAt(fromAddress)`, `Reference.getSource()`, `Reference.getOperandIndex()` e `Reference.isPrimary()`. A comparacao interna confirma precedente para o mecanismo central de enumeracao de referencias e escrita de arquivos, mas nao e uma verificacao completa de assinatura/compatibilidade dessas APIs adicionais.

## 4. Compatibilidade Java

O extrator usa `Files.writeString`, metodo disponivel a partir do Java 11. O workflow documentado em auditoria anterior aponta para Ghidra 12.2, mas esta comparacao nao confirmou a JDK efetivamente instalada no ambiente de execucao. A compatibilidade do fonte com a versao concreta do Ghidra/JDK continua pendente de compilacao real.

## 5. Conclusao

O extrator segue padrao ja presente no repositorio para obter referencias e escrever resultados. Nao foi identificado, nesta comparacao textual, desvio estrutural evidente no fluxo principal. Isso reduz o risco de incompatibilidade conceitual, mas nao equivale a compilacao, teste de API ou execucao.

Estado:
- precedentes internos para `getReferencesTo`, `ReferenceIterator`, `getInstructionAt` e `Files.writeString`: confirmados;
- APIs adicionais `getCodeUnitAt`, `getSource`, `getOperandIndex`, `isPrimary`: presentes no fonte novo, sem validacao de compilacao nesta auditoria;
- importacao do PE, execucao Ghidra e TSV de xrefs: nao realizados;
- sem novos achados sobre semantica de descriptors ou dispatch.

## 6. Seguranca e limites

Somente leitura de arquivos versionados e revisao estatica. Nenhum executavel foi iniciado; nenhuma DLL/OCX/ActiveX carregada; Registry e banco de dados nao acessados; nenhum SQL/DML executado. Nenhuma alteracao funcional em VB6, C# ou Python. `main` permanece intocada.

## 7. Proxima etapa

Validar a compilacao e execucao em Ghidra autorizado com o PE exato, registrando versao do Ghidra/JDK, hash do PE, logs e TSV. Classificar manualmente as origens antes de formular conclusoes sobre os campos +0x20 ou dispatch.
