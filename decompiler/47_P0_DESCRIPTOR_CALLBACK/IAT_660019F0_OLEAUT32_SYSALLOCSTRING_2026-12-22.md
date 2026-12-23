# Resolução adicional da IAT 0x660019F0 — OLEAUT32 ordinal #2

Data: 2026-12-22  
PR: #22 — Draft  
Imagem: `MSVBVM60.DLL` e dependência importada `OLEAUT32.DLL`

## Resultado

A chamada indireta registrada em `0x6605C433` como `CALL DWORD PTR [0x660019F0]` usa a célula IAT RVA `0x19F0` de `MSVBVM60.DLL`. O descriptor de importação aponta para `OLEAUT32.dll`, import por ordinal `#2`.

A tabela de exports de `OLEAUT32.DLL` foi percorrida estaticamente:
- ImageBase: `0x65340000`.
- Ordinal base: `1`.
- Ordinal `#2`: `SysAllocString`.
- RVA exportado: `0x1408`.

Portanto, o alvo é `OLEAUT32!SysAllocString`.

## Validação automatizada

O `validate_v37.py` foi ampliado para exigir que `validate_v36.import_at(rt, 0x660019F0)` retorne `("oleaut32.dll", 2)` e para incluir a resolução ordinal no JSON do relatório. O nome exportado foi confirmado pela tabela de exports da DLL correspondente; o assert automatizado fixa a identidade do import ordinal, não a semântica do BSTR produzido.

## Limites

A identificação de `SysAllocString` permite classificar essa chamada como alocação de BSTR a partir de uma string terminada em NUL. Não revela, isoladamente, o conteúdo da string, a origem semântica do buffer, a propriedade/vida útil do BSTR, nem o destino do valor retornado. As duas chamadas indiretas por `[ECX+8]` continuam sem alvo e objeto resolvidos. Não inferir que essas chamadas sejam callbacks ou métodos de uma interface específica.

Nenhum binário foi executado ou modificado. A análise usou somente headers, import descriptors, thunks e export tables PE.
