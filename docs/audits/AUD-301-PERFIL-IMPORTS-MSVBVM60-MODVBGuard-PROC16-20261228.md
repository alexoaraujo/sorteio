# AUD-301 — Perfil de imports VB6 usados por modVBGuard.Proc_16_0/1/2

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**IAT/INT:** AUD-300

## 1. Escopo

Continuação das AUD-293/AUD-294. As ocorrências `FF 15 imm32` nas três janelas de `modVBGuard` foram cruzadas com o OriginalFirstThunk/INT decodificado na AUD-300. Assim, cada slot é identificado pelo nome importado ou pelo ordinal, sem inferência a partir do endereço vinculado.

## 2. Perfil por procedimento

### Proc_16_0 — 109 ocorrências

| Import MSVBVM60 | Ocorrências |
|---|---:|
| `__vbaStrMove` | 33 |
| `__vbaStrCat` | 29 |
| `__vbaHresultCheckObj` | 7 |
| `__vbaVarCopy` | 6 |
| ordinal `#601` | 1 |
| `__vbaFreeStrList` | 5 |
| `__vbaNew2` | 4 |
| `__vbaFreeObjList` | 2 |
| `__vbaFreeVarList` | 2 |
| `__vbaOnError` | 2 |
| `__vbaStrCopy` | 2 |
| `__vbaStrI4` | 2 |
| `__vbaObjSet` | 2 |
| `__vbaStrVarMove` | 1 |
| `__vbaVarCat` | 1 |
| `__vbaRedim` | 1 |
| `__vbaErase` | 1 |
| `__vbaFreeVar` | 1 |
| `__vbaFreeStr` | 2 |
| `__vbaAryDestruct` | 1 |
| ordinal `#685` | 2 |
| ordinal `#546` | 1 |
| ordinal `#605` | 1 |

### Proc_16_1 — 16 ocorrências

| Import MSVBVM60 | Ocorrências |
|---|---:|
| `__vbaFreeStr` | 5 |
| `__vbaFreeVarList` | 2 |
| `__vbaStrVarMove` | 1 |
| `__vbaStrToAnsi` | 1 |
| `__vbaSetSystemError` | 1 |
| `__vbaStrToUnicode` | 1 |
| `__vbaInStr` | 1 |
| `__vbaStrCopy` | 1 |
| `__vbaErrorOverflow` | 1 |
| ordinal `#607` | 1 |
| ordinal `#616` | 1 |

### Proc_16_2 — 32 ocorrências

| Import MSVBVM60 | Ocorrências |
|---|---:|
| `__vbaHresultCheckObj` | 4 |
| `__vbaNew2` | 2 |
| `__vbaVarDup` | 2 |
| `__vbaVarMove` | 2 |
| `__vbaFreeVar` | 2 |
| `__vbaVarIndexLoad` | 2 |
| `__vbaAryUnlock` | 2 |
| `__vbaStrCopy` | 1 |
| `__vbaStrCmp` | 1 |
| `__vbaUbound` | 1 |
| `__vbaLbound` | 1 |
| `__vbaStrVarVal` | 1 |
| `__vbaVarIndexLoadRefLock` | 1 |
| `__vbaVarTstEq` | 1 |
| `__vbaStrVarMove` | 1 |
| `__vbaStrMove` | 1 |
| `__vbaFreeStr` | 2 |
| `__vbaFreeObj` | 1 |
| `__vbaFreeVarList` | 1 |
| `__vbaErrorOverflow` | 1 |
| ordinal `#711` | 2 |

## 3. Slots comuns

A interseção dos três procedimentos contém:
- `00401040` — `__vbaStrVarMove`;
- `0040104C` — `__vbaFreeVarList`;
- `004012B8` — `__vbaStrCopy`;
- `004013A8` — `__vbaFreeStr`.

Isso corrige a leitura anterior de slots desconhecidos. São rotinas do runtime VB6 para strings, Variants, arrays e limpeza, além de imports por ordinal.

## 4. Interpretação limitada

O perfil confirma que os três procedimentos executam operações substanciais de strings, Variants, arrays, verificação de HRESULT e limpeza. Em particular:
- `Proc_16_0` concentra concatenação/movimentação de strings e também manipula arrays/Variants;
- `Proc_16_1` concentra conversões ANSI/Unicode, busca em string e liberação de strings;
- `Proc_16_2` concentra indexação, limites de arrays, comparação de strings/Variants e verificações de HRESULT.

Esses perfis não identificam, por si só, a finalidade de negócio do módulo `modVBGuard`. O nome do módulo não foi usado para atribuir comportamento. Os imports por ordinal `#685`, `#546`, `#605`, `#607`, `#616`, `#711` permanecem sem nome simbólico nesta auditoria.

## 5. Relação com AUD-291

A chamada indireta por `004012C8` que aparece após as 123 ocorrências candidatas de CALL para `004D89D0` resolve como `__vbaFreeStrList`. O padrão é compatível com uma sequência de helper seguida de limpeza de strings, mas não prova que `Proc_16_0` seja exclusivamente um finalizador ou handler de exceção.

## 6. Próxima sequência prioritária

- Examinar argumentos e valores retornados por `__vbaStrCat`, `__vbaStrMove`, `__vbaNew2` e `__vbaHresultCheckObj` dentro de `Proc_16_0`.
- Resolver os imports por ordinal com uma tabela de exports da versão exata de `MSVBVM60.DLL`, se a versão puder ser estabelecida.
- Correlacionar os resultados de `Proc_16_1` e `Proc_16_2` com os valores usados pelo chamador `Proc_16_0`.

## 7. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Não houve acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
