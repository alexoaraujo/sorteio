# AUD-762 — Argumentos físicos de Recordset.Open em Abre_rsGrid — 2026-12-30

## Objetivo

Completar a pendência de AUD-760 sobre argumentos físicos de `Recordset15.Open` em `Abre_rsGrid`, analisando os callsites +A0h e confrontando o layout de stack com a assinatura ADO.

## Fontes

- `frmProgramacao.frm`, blob `42e535ab11414f132102f91edf6b1a81dade9f61`.
- `ADO_25_RECEPTORES_V2.csv`, blob `57bda4990ce701c9e81971296f50f6848a29091d`.
- `ADO_25_CALLS_PE_V2.csv`, blob `d8803c3c455efd3f4e38e4e42a44f64538f98e40`.
- `ADO_25_VTABLE_INTEGRAL.csv`, blob `ddef51f603805b2952323d0000534cd64e580215`.
- `ADO_25_OPEN_EXECUTE_CREATEPARAM_XREF.csv`, blob `dd2b5bdd33df355b1062a0e0e71139b7c668bbb6`.

## Callsite 0049C109

Após atribuir o SQL ao `Recordset15.Source` em `0049BFF7), o código prepara os argumentos de `Open`:
- `0049C096–0049C09A`: três valores `FFFFFFFFh` (−1).
- `0049C067–0049C08C`: dois Variants com `vt=10` (`VT_ERROR`) e `scode=80020004h` (`DISP_E_PARAMNOTFOUND`), isto é, argumentos Missing.
- `0049C0A1–0049C0C8` e `0049C0D0–0049C0F7`: copia os dois Variants de 16 bytes para a área de argumentos.
- `0049C109`: chama `Recordset15.Open` pelo slot +A0h no receptor local `var_1B8`.

A assinatura ADO é `Open(Source, ActiveConnection, CursorType, LockType, Options)`. Pela ordem de empilhamento à direita para a esquerda, o layout observado corresponde a:
- `Source = Missing`;
- `ActiveConnection = Missing`;
- `CursorType = -1`;
- `LockType = -1`;
- `Options = -1`.

A propriedade `Source` havia sido atribuída imediatamente antes pelo slot +70h. Assim, o método Open usa a fonte configurada no Recordset e deixa os demais parâmetros nos valores Missing/default documentados.

## Callsite 0049CB90

O caminho alternativo também prepara dois Variants Missing e três argumentos enum `-1), mas usa como receptor o Recordset obtido de `Me+34h` em vez do local `var_1B8`. O callsite é identificado pelo contrato ADO como `Recordset15.Open` no slot +A0h.

O código prepara a chamada e usa o receptor da propriedade do formulário; não se deve assumir que o estado desse Recordset seja idêntico ao do objeto local do outro ramo.

## Confronto com a typelib

A typelib ADO define:
- `Source`: Variant opcional;
- `ActiveConnection`: Variant opcional;
- `CursorType`: enum, default `-1`;
- `LockType`: enum, default `-1`;
- `Options`: enum, default `-1`.

O layout físico confirma os dois Variants Missing e os três enum defaults. A correspondência de parâmetros é mais forte que o join genérico de typelib porque o callsite contém os valores concretos e o sentinel `DISP_E_PARAMNOTFOUND`.

## Contrato refinado

Para o callsite `0049C109), a sequência estática é:
1. atribuir a SQL string em `Recordset15.Source`;
2. chamar `Recordset15.Open` com `Source=Missing`, `ActiveConnection=Missing), `CursorType=-1), `LockType=-1) e `Options=-1).

Isso confirma o uso da propriedade Source como fonte do Open. Não confirma que o Recordset tenha sido aberto com sucesso no runtime.

## Limites

- A análise é específica aos callsites +A0h em `Abre_rsGrid`; não generalizar automaticamente a outros métodos Open.
- O segundo callsite usa receptor distinto (`Me+34h)).
- HRESULT, estado final, linhas retornadas e efeitos visuais não foram observados.
- Nenhuma chamada ADO foi executada.

## Próximas ações

1. Repetir o rastreamento físico para `frmSelecConfig` (`004890B1`) e os outros callsites Open relevantes.
2. Identificar a origem do Recordset em `Me+34h` e seu estado anterior.
3. Continuar o rastreamento de `Recordset.Fields`, `EOF`, `Move` e `Close` sem invocar ADO real.

## Salvaguardas

Somente análise de bytes, exports e contratos estáticos. Nenhum binário/COM/typelib foi carregado, nenhum SQL foi executado e nenhum banco foi acessado.
