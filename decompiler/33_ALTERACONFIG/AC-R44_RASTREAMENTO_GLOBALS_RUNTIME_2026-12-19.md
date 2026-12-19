# AC-R44 — rastreamento do acesso indireto a globais VB6

Data: 2026-12-19  
Branch: `decompiler`  
Base: `AC-R43_CHECKPOINT.json`  
Binário: `decompiler/utilitários/AlteraConfig.exe`  
SHA-256 de referência: `1aaa6693caee852be32111c3c32c5930ee3b2948e88749564a2eef2ef42acac1`

## 1. Objetivo

Prosseguir do AC-R43 sem repetir a varredura de CALL rel32: validar a relação entre a base de globals do projeto, o ponteiro de informações do projeto, o Variant em `0x0040E038`, e verificar se os artefatos disponíveis permitem identificar consumidor e dispatcher do slot `0x710`.

## 2. Fontes relidas nesta etapa

- `AC-R42_CHECKPOINT.json`
- `AC-R43_CHECKPOINT.json`
- `AC-R43_DESCRITOR_PROCEDIMENTO_GLOBAL_READBACK_2026-12-19.md`
- `decompiler/21_RECOVERY_CONTROL/roadmap.json`
- `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/Project.vbp`
- `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/modVBGuard.bas`

## 3. Achados confirmados e reconciliação

### 3.1 Relação base/offset do Variant

O checkpoint AC-R42 registra:
- base de globals: `0x0040E008`;
- offset do Variant: `0x30`;
- endereço resultante: `0x0040E038`;
- RVA associado ao ponteiro de informações do projeto: `0x24BC`.

A aritmética `0x0040E008 + 0x30 = 0x0040E038` confere. Isto confirma a consistência interna da localização relativa do Variant na região de globals documentada. Não revela, por si só, o valor armazenado no ponteiro de informações do projeto em RVA `0x24BC`, nem a semântica dos campos da estrutura apontada.

### 3.2 Evidência do projeto

O `Project.vbp` confirma startup `frmConfigura`, dois formulários (`frmConfigura.frm`, `frmVBGuard.frm`) e o módulo `modVBGuard.bas`. Não contém declaração de variável global VB6 que nomeie ou explique `0x0040E038`. O módulo consultado contém código de tratamento de erro e acesso COM; o trecho consultado não fornece uma leitura demonstrável do Variant global.

### 3.3 Runtime MSVBVM60

O roadmap registra `MSVBVM60.DLL` como PARTIAL, com SHA-256 `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`, e identifica um workflow de análise específico. O material relido nesta etapa não expõe os bytes nem o pseudocódigo de uma rotina de acesso a globals compatível com o layout de `AlteraConfig.exe`. Os artefatos de runtime citados em AC-R42/43 comprovam a análise de `__vbaVarMove`, mas essa função é uma operação de movimentação/transferência de Variant, não um leitor genérico de globals nem um dispatcher.

**Limite:** não foi possível atribuir, com evidência direta, um export/VA do MSVBVM60 a uma operação de leitura do índice global, nem demonstrar uma cadeia desde o ponteiro de projeto em RVA `0x24BC` até o Variant `0x0040E038`.

### 3.4 Slot `frmConfigura+0x710`

Permanece válida a cadeia previamente documentada: thunk `0x00403C8E`, corpo `0x0040B130`, SAFEARRAY de 20 elementos (0–19), dez pares nome/referência e publicação do Variant global via `__vbaVarMove`. Nenhum novo descritor ou dispatcher foi recuperado nesta etapa. A ausência de CALL direto não foi reexecutada nem reinterpretada como prova de ausência de invocação.

### 3.5 Consumidor do global

Nenhum consumidor foi identificado nesta etapa. A rejeição de `SetProgrammerData` permanece válida: seu array de entrada é local e tem dois elementos; não foi demonstrada proveniência a partir de `0x0040E038`.

## 4. Resultado

| Questão | Estado |
|---|---|
| Base + offset do Variant | CONFIRMADO aritmeticamente |
| Valor/conteúdo do ponteiro de projeto em RVA 0x24BC | PENDENTE |
| Layout completo da estrutura de projeto | PENDENTE |
| Rotina MSVBVM60 que resolve globals por índice/descritor | NÃO IDENTIFICADA |
| Dispatcher do slot 0x710 | PENDENTE |
| Consumidor de 0x0040E038 | PENDENTE |
| Correlação com controles/callbacks | NÃO DEMONSTRADA |
| Equivalência semântica | NÃO CERTIFICADA |

## 5. Próxima etapa — AC-R45

1. Obter e extrair os artefatos brutos do workflow/runtime MSVBVM60 já referenciado no roadmap, verificando hashes antes da análise.
2. Localizar as referências ao RVA `0x24BC` e reconstruir o valor e a estrutura apontada, distinguindo ponteiro de projeto de base de globals.
3. Enumerar acessos indexados/indiretos à tabela de globals no código do EXE, incluindo inicialização, cópia e limpeza de Variants.
4. Cruzar somente rotinas runtime cujo contrato e convenção de chamada estejam demonstrados.
5. Retomar o slot `0x710` apenas após localizar registro de método/dispatcher ou uma cadeia de chamada indireta estruturalmente verificável.

Não repetir buscas literais de CALL rel32 ou promover ausência de referência absoluta a prova de ausência de consumidor.

## 6. Preservação

Análise somente leitura dos artefatos textuais e checkpoints. Nenhum EXE/DLL foi alterado, executado ou compilado; nenhum COM foi ativado; nenhuma conexão SQL foi aberta; nenhum acesso ao Registro foi realizado.

**Conclusão:** AC-R44 fecha a reconciliação da relação base/offset e delimita a evidência disponível, mas não fecha o acesso indireto, o consumidor global ou o dispatcher. Estado permanece PARTIAL.
