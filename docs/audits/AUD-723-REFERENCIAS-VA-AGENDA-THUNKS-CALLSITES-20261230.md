# AUD-723 — Referências VA de thunks de campo e callsites da agenda

**Data:** 2026-12-30  
**Branch de evidência:** `audit/dbbingo-origem-2004-20261215`  
**Fonte:** `decompiler/15_SORTEIO_EXE/02_CODIGO/SORTEIO/basAgendaLinksRecuperados.bas`  
**Blob SHA:** `13617ab8f2cf1644bfaa98ee3752bb1dbfeb4cb1`  
**Branch de documentação:** `docs/aud-242-form-descriptor-20261228`  
**HEAD antes da escrita:** `d8f2be7b3b130f51cb636e9cd9315ec40ea3a47f`

## 1. Escopo e método

Complementa AUD-722. O módulo declara dois contratos estáticos:
- `ContratoAcessoCampo(ThunkVA,...)`: mapeia 18 VAs de thunk para offset de campo, largura e direção de acesso.
- `DestinoAgendaCall(CallVA)`: mapeia 16 VAs de callsite para cinco VAs de destino distintos.

O próprio módulo declara que é um contrato estático, sem memória viva ou dispatch COM. As associações abaixo são transcritas do código recuperado; não são prova de execução dinâmica, nem substituem xrefs do PE.

## 2. Thunks de acesso a campo

**Referências:** 18 VAs.

| VA do thunk | Offset do campo | Largura | Operação | Status | Pendente |
|---|---|---:|---|---|---|
| `0040E0B8` | `+0x00000034` | 2 bytes | Leitura | Mapeado estaticamente; runtime pendente | Validar layout/ABI e thunk no PE |
| `0040E0C7` | `+0x00000034` | 2 bytes | Escrita | Mapeado estaticamente; runtime pendente | Validar layout/ABI e thunk no PE |
| `0040E680` | `+0x00000034` | 2 bytes | Leitura | Mapeado estaticamente; runtime pendente | Validar layout/ABI e thunk no PE |
| `0040E68F` | `+0x00000034` | 2 bytes | Escrita | Mapeado estaticamente; runtime pendente | Validar layout/ABI e thunk no PE |
| `0040E69E` | `+0x00000038` | 8 bytes | Leitura | Mapeado estaticamente; runtime pendente | Validar layout/ABI e thunk no PE |
| `0040E6AD` | `+0x00000038` | 8 bytes | Escrita | Mapeado estaticamente; runtime pendente | Validar layout/ABI e thunk no PE |
| `0040E6BC` | `+0x00000040` | 2 bytes | Leitura | Mapeado estaticamente; runtime pendente | Validar layout/ABI e thunk no PE |
| `0040E6CB` | `+0x00000040` | 2 bytes | Escrita | Mapeado estaticamente; runtime pendente | Validar layout/ABI e thunk no PE |
| `0040E6DA` | `+0x00000044` | 4 bytes | Leitura | Mapeado estaticamente; runtime pendente | Validar layout/ABI e thunk no PE |
| `0040E6E9` | `+0x00000044` | 4 bytes | Escrita | Mapeado estaticamente; runtime pendente | Validar layout/ABI e thunk no PE |
| `0040D864` | `+0x00000034` | 2 bytes | Leitura | Mapeado estaticamente; runtime pendente | Validar layout/ABI e thunk no PE |
| `0040D873` | `+0x00000034` | 2 bytes | Escrita | Mapeado estaticamente; runtime pendente | Validar layout/ABI e thunk no PE |
| `00417A48` | `+0x00000034` | 2 bytes | Leitura | Mapeado estaticamente; runtime pendente | Validar layout/ABI e thunk no PE |
| `00417A57` | `+0x00000034` | 2 bytes | Escrita | Mapeado estaticamente; runtime pendente | Validar layout/ABI e thunk no PE |
| `00417A66` | `+0x00000036` | 2 bytes | Leitura | Mapeado estaticamente; runtime pendente | Validar layout/ABI e thunk no PE |
| `00417A75` | `+0x00000036` | 2 bytes | Escrita | Mapeado estaticamente; runtime pendente | Validar layout/ABI e thunk no PE |
| `00417A84` | `+0x00000038` | 2 bytes | Leitura | Mapeado estaticamente; runtime pendente | Validar layout/ABI e thunk no PE |
| `00417A93` | `+0x00000038` | 2 bytes | Escrita | Mapeado estaticamente; runtime pendente | Validar layout/ABI e thunk no PE |

## 3. Callsites da agenda e destinos

**Mapeamentos:** 16. **Destinos distintos:** 5.

| VA do callsite | VA de destino | Status | Pendente |
|---|---|---|---|
| `004B3DD6` | `004D5EC0` | Mapeado estaticamente | Validar instrução, contexto, argumentos e destino no PE |
| `004B85F3` | `004D6DA0` | Mapeado estaticamente | Validar instrução, contexto, argumentos e destino no PE |
| `004B956D` | `004D6DA0` | Mapeado estaticamente | Validar instrução, contexto, argumentos e destino no PE |
| `004B979C` | `004D64C0` | Mapeado estaticamente | Validar instrução, contexto, argumentos e destino no PE |
| `004B550E` | `004BCDF0` | Mapeado estaticamente | Validar instrução, contexto, argumentos e destino no PE |
| `004B4CCA` | `004BF5E0` | Mapeado estaticamente | Validar instrução, contexto, argumentos e destino no PE |
| `004B18B9` | `004D5EC0` | Mapeado estaticamente | Validar instrução, contexto, argumentos e destino no PE |
| `004D5C12` | `004BF5E0` | Mapeado estaticamente | Validar instrução, contexto, argumentos e destino no PE |
| `004B0D86` | `004D6DA0` | Mapeado estaticamente | Validar instrução, contexto, argumentos e destino no PE |
| `004BAB8C` | `004BCDF0` | Mapeado estaticamente | Validar instrução, contexto, argumentos e destino no PE |
| `004BABC7` | `004D5EC0` | Mapeado estaticamente | Validar instrução, contexto, argumentos e destino no PE |
| `004BBF50` | `004D6DA0` | Mapeado estaticamente | Validar instrução, contexto, argumentos e destino no PE |
| `004BC3FA` | `004BF5E0` | Mapeado estaticamente | Validar instrução, contexto, argumentos e destino no PE |
| `004CD719` | `004BF5E0` | Mapeado estaticamente | Validar instrução, contexto, argumentos e destino no PE |
| `004D345F` | `004D64C0` | Mapeado estaticamente | Validar instrução, contexto, argumentos e destino no PE |
| `004D6536` | `004D5EC0` | Mapeado estaticamente | Validar instrução, contexto, argumentos e destino no PE |

## 4. Destinos distintos

| VA de destino | Quantidade de callsites mapeados | Tipo | Pendente |
|---|---:|---|---|
| `004BCDF0` | 2 | Destino de callsite agenda | Confirmar identidade e assinatura do procedimento |
| `004BF5E0` | 4 | Destino de callsite agenda | Confirmar identidade e assinatura do procedimento |
| `004D5EC0` | 4 | Destino de callsite agenda | Confirmar identidade e assinatura do procedimento |
| `004D64C0` | 2 | Destino de callsite agenda | Confirmar identidade e assinatura do procedimento |
| `004D6DA0` | 4 | Destino de callsite agenda | Confirmar identidade e assinatura do procedimento |

## 5. Resumo por categoria

| Categoria | Referências |
|---|---:|
| Thunks de campo | 18 |
| Callsites agenda | 16 |
| Destinos distintos | 5 |
| Registros de mapeamento (thunk + callsite + destino único) | 39 |
| VAs distintos na união destas categorias | 39 |

## 6. Interpretação e pendências

1. Os thunks de campo cobrem offsets `+0x34`, `+0x36`, `+0x38`, `+0x40` e `+0x44`, com larguras e operações explicitamente indicadas no código recuperado.
2. Os 16 callsites apontam para cinco destinos distintos. Um mesmo destino é compartilhado por vários callsites.
3. A função de mapeamento não valida a instrução de chamada, a convenção de chamada, os argumentos, a classe COM ou a assinatura original.
4. As referências devem ser cruzadas com a extração PE, os limites de função, os metadados de layout e os contratos de interface/typelib.
5. Os VAs desta auditoria podem coincidir com entradas já presentes em AUD-722. Este suplemento acrescenta a classificação de thunk/callsite/destino, sem afirmar que todos sejam endereços novos.
6. Nenhum executável, DLL, OCX ou ActiveX foi carregado/executado; nenhuma alteração de Registry ou acesso a banco foi realizado.

**Conclusão:** AUD-723 acrescenta 18 thunks de campo, 16 callsites e cinco destinos de agenda ao mapa de referências VA. A validação binária e dinâmica permanece pendente.
