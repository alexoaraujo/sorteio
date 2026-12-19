# AC-R43 — descritor de procedimento e acesso ao Variant global

Data: 2026-12-19  
Branch: `decompiler`  
Base: `AC-R42_CHECKPOINT.json`  
Binário: `decompiler/utilitários/AlteraConfig.exe`  
SHA-256 declarado nos checkpoints: `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`

## 1. Escopo

Continuação de AC-R42, com foco em:
- método `frmConfigura+0x710`, cujo corpo é `0x0040B130`;
- reconstrução do descritor/event-dispatch VB6 que poderia invocar esse corpo;
- acesso ao global Variant `0x0040E038`;
- identificação de consumidor do Variant sem confundir o produtor com o consumidor.

## 2. Artefatos efetivamente consultados

1. `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmConfigura.frm` — dump textual de controles e disassembly nativo dos procedimentos.
2. `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/Project.vbp` — metadados do projeto VB6.
3. `decompiler/33_ALTERACONFIG/AC-R41_CHECKPOINT.json`.
4. `decompiler/33_ALTERACONFIG/AC-R42_CHECKPOINT.json`.
5. `decompiler/33_ALTERACONFIG/AC-R33_CONSTRUTOR_VARIANT_E_PROVENIENCIA_CAMPOS_2026-12-19.md`.
6. `decompiler/33_ALTERACONFIG/REA_READBACK_2026-12-18.md`.

O readback do repositório confirmou a presença do EXE de referência e dos artefatos de desassemblagem. Esta etapa não depende de um novo binário fornecido fora do repositório.

## 3. Achados confirmados

### 3.1 Identidade do método e corpo

- O dump de `frmConfigura.frm` nomeia `Proc_0_6_40B130` no endereço `0x0040B130`.
- AC-R41/AC-R42 identificam o slot `0x710`, thunk `0x00403C8E` e corpo `0x0040B130`.
- A varredura anterior do PE registrou zero chamadas diretas por CALL rel32/arestas lineares para o corpo.
- O callback da entrada de controle correspondente é NULL; o corpo não é um dos três callbacks `aux+0x18` confirmados em frmConfigura.
- Logo, não há base para classificar `0x0040B130` como Click callback de controle.

### 3.2 Construtor do Variant

AC-R30/AC-R33 já demonstram que `0x0040B130`:
- constrói SAFEARRAY de 20 elementos, índices 0–19;
- publica dez pares nome/referência ByRef;
- usa offsets `+0x34` a `+0x58` do objeto recebido;
- publica o Variant em `0x0040E038` por `__vbaVarMove`.

O `__vbaVarMove` do runtime transfere/publica o valor Variant; isso não constitui evidência de leitura/consumo do global.

### 3.3 Projeto VB6

O `Project.vbp` declara:
- startup `frmConfigura`;
- formulários `frmConfigura.frm` e `frmVBGuard.frm`;
- módulo `modVBGuard.bas`;
- referência OLE Automation `stdole2.tlb`.

O arquivo de formulário disponível é um dump de controles e instruções nativas, não um projeto-fonte VB6 original com metadados completos de procedimento. A inspeção textual não encontrou bloco `Attribute VB_ProcData` ou tabela simbólica de procedimentos que permita reconstruir, por si só, o registro binário do slot 0x710. Essa ausência no dump textual não prova ausência no PE.

### 3.4 Global Variant

AC-R42 registra:
- endereço do global: `0x0040E038`;
- produtor: `0x0040B130`;
- atribuição via `__vbaVarMove`;
- zero leitores literais absolutos identificados;
- consumidor ainda PENDING.

O método `frmVBGuard.SetProgrammerData` foi testado como candidato e rejeitado: lê um array local de dois elementos produzido por `modVBGuard.Proc_1_0_40B5D0`, não o global `0x0040E038`.

## 4. Resultado negativo controlado

A leitura dos artefatos disponíveis não recuperou:
- descritor binário completo que associa o slot `frmConfigura+0x710` ao dispatcher;
- caminho do runtime que invoca o método sem CALL direto;
- consumidor do Variant global;
- prova de que o Variant seja passado ao runtime de eventos ou a um objeto COM;
- relação entre esse Variant e os seis callbacks `aux+0x18`.

Não se deve inferir que a ausência de referência literal ao endereço global significa ausência de consumidor: o acesso pode ocorrer por índice de global, ponteiro-base de projeto, cópia de referência ou dispatcher/runtime.

## 5. Próxima investigação

AC-R44 deve continuar pela tabela de globals/projeto e pelo caminho de acesso indireto do runtime:
1. usar o ponteiro de informação do projeto e o deslocamento do Variant global registrados em AC-R42;
2. mapear as rotinas de acesso a variáveis globais do projeto no runtime compatível;
3. testar se o acesso usa índice/descritor em vez de endereço absoluto;
4. reconstruir a entrada de método do slot 0x710 somente quando houver estrutura e campos observáveis;
5. correlacionar o receptor/objeto ao Variant apenas se a proveniência do mesmo ponteiro for contínua.

Não repetir a busca de CALL rel32 já executada. Não tratar o thunk de método como callback de evento sem correspondência de objeto e registro.

## 6. Estado e preservação

| Item | Estado |
|---|---|
| Identidade do corpo `0x0040B130` | CONFIRMADA |
| Slot `0x710` / thunk `0x00403C8E` | CONFIRMADOS pelos checkpoints anteriores |
| Relação com callback `aux+0x18` | NÃO É CALLBACK |
| SAFEARRAY 20 elementos / dez pares | CONFIRMADO |
| Global `0x0040E038` e produtor | CONFIRMADOS |
| Consumidor do global | PENDENTE |
| Descritor binário/dispatcher do slot 0x710 | PENDENTE |
| Equivalência semântica | NÃO CERTIFICADA |

Preservação: análise somente leitura. Nenhum EXE/DLL foi modificado, executado ou compilado; nenhum Registro Windows foi acessado; nenhuma conexão SQL foi aberta.

**Conclusão:** AC-R43 avança a reconciliação documental e elimina a hipótese de que `SetProgrammerData` seja o consumidor do global. Não fecha o dispatcher nem o consumidor. Estado geral permanece PARTIAL.
