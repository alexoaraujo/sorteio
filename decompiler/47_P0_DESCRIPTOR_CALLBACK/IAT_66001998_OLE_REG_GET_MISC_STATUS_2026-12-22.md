# Resolução da IAT 0x66001998 — OleRegGetMiscStatus

Data: 2026-12-22  
PR: #22 — Draft  
Módulo: `decompiler/sorteio_original/MSVBVM60.DLL`  
SHA-1 esperado e confirmado pelo blob do repositório: `794c35890febf980e4d86402a72bb58d83139110`

## Resultado

A chamada indireta em `0x6605C403`, anteriormente registrada apenas como `CALL DWORD PTR [0x66001998]`, foi resolvida pela tabela de imports do PE:

- ImageBase: `0x66000000`.
- RVA da célula IAT: `0x1998`.
- VA da célula: `0x66001998`.
- DLL importada: `ole32.dll`.
- Símbolo importado: `OleRegGetMiscStatus`.
- Primeiro thunk de `ole32.dll`: RVA `0x18AC`; a célula `0x1998` pertence ao bloco FirstThunk dessa DLL.

## Método reproduzível

1. Ler o arquivo PE sem carregá-lo ou executá-lo.
2. Validar DOS header, `e_lfanew=0x80`, assinatura PE e Optional Header PE32 (`Magic=0x10B`).
3. Ler `ImageBase=0x66000000`, a tabela de seções e o Data Directory de imports.
4. Converter RVA em offset de arquivo pela seção que contém o RVA.
5. Percorrer os IMAGE_IMPORT_DESCRIPTORs e seus thunks OriginalFirstThunk/FirstThunk.
6. Comparar cada RVA de FirstThunk com `0x1998`; resolver o IMAGE_IMPORT_BY_NAME correspondente.

O resultado identifica o símbolo vinculado à célula IAT no binário analisado. A identidade do arquivo foi conferida pelo blob SHA-1 informado acima. Nenhuma instrução do DLL foi executada.

## Contexto do callsite

O callsite permanece em `0x6605C403`. O listing anterior identifica o helper pai como `0x6605C3AC`; depois da chamada há `TEST EAX,EAX` em `0x6605C409` e um branch assinado em `0x6605C40B`. Isso é compatível com a verificação do HRESULT retornado, mas não identifica por si só o significado do objeto textual/buffer passado à API.

A API `OleRegGetMiscStatus` consulta o registro OLE para obter o status miscellaneous de uma classe para um aspecto. A identificação da API **não** autoriza concluir que o valor preparado pelo helper seja um CLSID específico, nem que o resultado seja o payload do callback. Para fechar os argumentos efetivos, ainda é necessário recuperar a sequência completa de pushes/endereços imediatamente anterior ao callsite e os contratos dos helpers que os produzem.

## Limites preservados

- A IAT `0x66001998` deixa de ser desconhecida: é `ole32!OleRegGetMiscStatus`.
- A chamada indireta não é, por esse motivo, uma chamada de método COM por vtable; é uma chamada a uma API importada.
- O alvo de cada chamada indireta `[ECX+8]` dentro de `0x6605C433` e a chamada `[0x660019F0]` permanecem independentes e não resolvidos nesta revisão.
- Não há prova de equivalência entre o payload produzido por `0x6605C3AC` e o caminho hash `0x6605C240`.
- Não há prova de identidade entre qualquer payload de arg5, `child+74h` e o receptor concreto do slot `+14h`.

Nenhum binário foi executado ou modificado; nenhum mecanismo de autenticação foi alterado; nenhum banco foi acessado.
