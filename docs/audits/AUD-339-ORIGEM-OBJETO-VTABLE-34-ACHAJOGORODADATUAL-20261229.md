# AUD-339 — Origem imediata do objeto usado por vtable +0x34

**Data:** 2026-12-29  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário de referência:** `Sorteio/Sorteio.exe`, ref `main`, blob SHA `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Rotina:** `frmSorteioRandomico.AchaJogoRodadaAtual`, VA `004CE2B0–004D4E40`.

## 1. Achado principal: o objeto é obtido por parâmetro de saída de uma chamada COM anterior

O rastreamento de `[EBP-0xD4]` revelou uma cadeia de instruções em `004D443F–004D4496`:

```asm
004D443F  LEA ECX,[EBP-0xD4]
004D4442  PUSH ECX
004D4443  MOV EDX,[EBP-0x34]
004D4446  MOV EAX,[EDX]
004D4448  MOV ECX,[EBP-0x34]
004D444B  PUSH ECX
004D444C  CALL DWORD PTR [EAX+0x54]
...
004D4493  MOV ECX,[EBP-0xD4]
004D4496  MOV [EBP-0xBC],ECX
```

O código prepara o endereço de `[EBP-0xD4]` como argumento e chama o slot `+0x54` da vtable do objeto armazenado em `[EBP-0x34]`. Em seguida, carrega o conteúdo produzido em `[EBP-0xD4]` e o copia para `[EBP-0xBC]`.

Isso estabelece a origem imediata do objeto usado no bloco de chamadas `vtable+0x34`: ele é obtido pelo argumento de saída associado à chamada COM `vtable+0x54` no receptor `[EBP-0x34]`. O slot `+0x54` ainda não tem método simbólico identificado; o padrão de passagem de endereço é compatível com um resultado/objeto retornado por referência, mas o contrato da interface não está recuperado.

## 2. Relação com as chamadas anteriores

O objeto em `[EBP-0xBC]` é posteriormente copiado para `[EBP-0xE8]` nos blocos próximos de `004CE8A0` e `004CEAA0`. Nesses pontos, o código passa o endereço do Variant `[EBP-0x68]` e chama o slot `+0x34` da vtable do objeto.

A cadeia agora demonstrada é:

```
[EBP-0x34] --vtable+0x54 (out: & [EBP-0xD4])--> [EBP-0xD4]
[EBP-0xD4] --> [EBP-0xBC] --> [EBP-0xE8]
[EBP-0xE8] --vtable+0x34 (argumento: & [EBP-0x68])-->
```

A cadeia descreve a proveniência dos ponteiros e os slots chamados, não os nomes semânticos dos métodos.

## 3. O que permanece sem resolução

- Tipo concreto e identidade COM de `[EBP-0x34]`.
- Nome/contrato do método no slot `+0x54`.
- Tipo concreto do objeto devolvido por esse método.
- Nome/contrato do método no slot `+0x34`.
- Relação exata entre esse objeto e o Variant de `[EBP-0x68]`.
- Origem semântica do Variant e o valor efetivamente convertido para `StatusRodada`.

Não se deve rotular os slots como métodos ADO específicos sem recuperar a interface e a vtable correspondente.

## 4. Próximas ações prioritárias

1. Rastrear a inicialização e as atribuições de `[EBP-0x34]` para identificar o receptor da chamada `+0x54`.
2. Recuperar metadados de tipo/interface do objeto retornado em `[EBP-0xD4]`.
3. Resolver os slots `+0x54` e `+0x34` contra a interface concreta.
4. Só então associar o Variant `[EBP-0x68]` a um membro/campo e confirmar se sua conversão alimenta a coluna `StatusRodada`.

## 5. Limites e segurança

Auditoria estática e somente leitura. Não foi iniciado o executável, não houve conexão ao banco, execução de SQL/DML, alteração de Registro, registro de OCX/ActiveX, build, deployment, merge ou promoção para `main`. Nenhuma execução, persistência ou confirmação do servidor é inferida.
