# AUD-338 — Proveniência dos argumentos de late-binding em AchaJogoRodadaAtual

**Data:** 2026-12-29  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`, blob SHA `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Rotina:** `frmSorteioRandomico.AchaJogoRodadaAtual`, VA `004CE2B0` a `004D4E40`.

## 1. Proveniência do argumento auxiliar

A busca por referências ao local `[EBP-0xF4]` identificou uma atribuição no próprio intervalo da rotina:

```asm
004D3B8C  LEA EAX,[EBP-0x3C]
004D3B8F  MOV [EBP-0xF4],EAX
```

Assim, no ponto em que `[EBP-0xF4]` é carregado em `004CE5E0`, seu valor é um ponteiro para o local de pilha `[EBP-0x3C]`. Esse local é reutilizado ao longo da rotina como endereço de argumento de helpers VB6; não é, portanto, correto descrevê-lo como um objeto COM receptor sem qualificação.

No bloco de chamada tardia em `004CE5E0–004CE5F0`, a sequência carrega esse ponteiro, passa o endereço do Variant `[EBP-0x68]` e chama `MSVBVM60.__vbaLateIdCallLd` pela IAT `004011D4`. A chamada posterior a `__vbaCastObjVar` (`004011C4`) e a atribuição por `__vbaObjSet` estabelecem um objeto local separado em `[EBP-0xD8]`.

## 2. O descritor não é um identificador isolado de membro

A referência a `00419CBC` aparece em numerosos pontos do executável, incluindo diversas rotinas e diferentes chamadas de helpers. No trecho em análise, ela é empilhada junto com outros argumentos constantes (`0` e `0x583`) antes da chamada tardia. Portanto, a evidência disponível não autoriza tratar o endereço `00419CBC`, isoladamente, como nome de propriedade ou nome de método.

A tabela de referências brutas também mostra usos de endereços próximos, como `00419CCC`, em outras chamadas VB6. Isso reforça a necessidade de decodificar a estrutura completa do descritor e sua convenção de chamada antes de atribuir semântica.

## 3. Proveniência do objeto usado nas chamadas vtable +0x34

A instrução observada em `004CE8A0`:

```asm
MOV ECX,[EBP-0x44]
MOV [EBP-0xE8],ECX
```

copia o objeto do local `[EBP-0x44]` para `[EBP-0xE8]`. Em seguida, o código empilha o endereço do Variant `[EBP-0x68]` e chama o ponteiro de função no deslocamento `+0x34` da vtable desse objeto. A mesma preparação reaparece no bloco em torno de `004CEAA0`.

Mais adiante, no fluxo linear da rotina, encontra-se a atribuição:

```asm
MOV ECX,[EBP-0xD4]
MOV [EBP-0x44],ECX
```

Ela demonstra uma origem imediata para o local objeto, mas não identifica o tipo concreto do objeto armazenado em `[EBP-0xD4]`. A identidade da interface e o significado do slot `+0x34` continuam em aberto.

## 4. Correção de escopo em relação à etapa anterior

O novo rastreamento torna mais preciso o papel de `[EBP-0xF4]`: ele aponta para o local `[EBP-0x3C]`, que é um endereço de armazenamento local usado na preparação de chamadas VB6. O objeto retornado pela chamada tardia e armazenado em `[EBP-0xD8]` permanece distinto do objeto copiado de `[EBP-0x44]` para `[EBP-0xE8]`.

Não se conclui que qualquer um desses objetos seja um Recordset, Field, Fields, Command ou Connection. Também não se atribui o membro tardio a `Fields`, `Item` ou `Value`.

## 5. Próxima etapa prioritária

- Decodificar a estrutura VB6 apontada por `00419CBC` e os descritores vizinhos, identificando campos e convenção de chamada.
- Rastrear o valor e o tipo de `[EBP-0x3C]` nos blocos de inicialização e nos helpers que o consomem.
- Rastrear a atribuição de `[EBP-0xD4]` antes de `004D4496`, para determinar a origem do objeto guardado em `[EBP-0x44]`.
- Resolver o tipo da vtable e o significado do slot `+0x34` com evidência de interface, não por analogia.

## 6. Limites e segurança

A análise foi estática e somente leitura. Não foi iniciado `Sorteio.exe`, não houve conexão ao banco, execução de SQL/DML, alteração de Registro, registro de OCX/ActiveX, build, deployment, merge ou promoção para `main`. Nenhum resultado de execução ou commit de banco é inferido.
