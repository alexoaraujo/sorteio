# AUD-41 — SQLOLEDB / REV32-BQ-R34: semântica condicional dos flags inferiores dos descritores

**Data:** 2026-12-18  
**Escopo:** reconstrução do consumidor `FUN_75376ae9`, dos contadores por perfil e do gate `FUN_75387424`.  
**Artefato:** SQLOLEDB.DLL, SHA-256 `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`.  
**Método:** pseudocódigo Ghidra 12.2 e revisão de caminhos de controle x86; binário não executado.

## 1. Decomposição do descritor

Para cada descritor de 32 bits:
- bits 31..20: índice do registro de stride 0x28;
- bits 19..8: dwPropertyID DBPROP_ROWSET, resolvido em AUD-34;
- bits 7..0: flags locais.

O consumidor usa diretamente os bits 0x01, 0x02, 0x04, 0x08, 0x10 e 0x20. Os bits 0x40 e 0x80 não têm efeito demonstrado neste corpo.

## 2. Preparação do perfil e reset dos registros

`FUN_75376ae9(this, profile)` seleciona a lista do perfil em `DAT_753d9400`, com count do cabeçalho, e zera quatro contadores em:

| Offset relativo ao perfil | Contagem observada |
|---:|---|
| +0x38 | registros tipo 1 aceitos pelo caminho de flags 0x01/0x02 |
| +0x3A | registros tipo 1 marcados com flag 0x04 e status 7 |
| +0x3C | registros cujo campo inicial não é 1 |
| +0x3E | registros não tipo 1 marcados com flag 0x04 e status 8 |

Os rótulos são descritivos do fluxo observado, não nomes simbólicos originais.

Antes de percorrer o perfil, para cada registro de stride 0x28:
- limpa os bits 0x02 e 0x04 do DWORD de flags em record+0x04 (máscara AND 0x7FF9);
- zera o DWORD de status em record+0x0C.

## 3. Tabela de comportamento dos flags 0x01/0x02/0x04/0x08

O fluxo depende de dois campos do registro:
- `record[0] == 1` versus qualquer outro valor;
- sentinel WORD `record+0x20 == -1` versus não sentinel.

| Condição do registro | Flag inferior | Comportamento |
|---|---:|---|
| `record[0] == 1`, sentinel não presente | 0x01 | liga record flags 0x02; incrementa contador +0x38 |
| `record[0] == 1`, sentinel não presente | sem 0x01 | liga record flags 0x04; grava status 7; incrementa +0x3A |
| `record[0] == 1`, sentinel presente | 0x02 | consulta gate se `descriptor&0x30 != 0`; gate aceito liga flags 0x02 e incrementa +0x38 |
| `record[0] == 1`, sentinel presente | sem 0x02 ou gate rejeitado | liga flags 0x04; grava status 7; incrementa +0x3A |
| `record[0] != 1`, sentinel não presente | 0x04 | mantém o registro sem marcar flags 0x04 |
| `record[0] != 1`, sentinel não presente | sem 0x04 | liga flags 0x04; grava status 8; incrementa +0x3E |
| `record[0] != 1`, sentinel presente | 0x08 | consulta gate se `descriptor&0x30 != 0`; se aceito, não marca flags 0x04 |
| `record[0] != 1`, sentinel presente | sem 0x08 ou gate rejeitado | liga flags 0x04; grava status 8; incrementa +0x3E |

O contador +0x3C é incrementado para cada registro cujo DWORD inicial é diferente de 1, independentemente de a linha ser marcada posteriormente.

## 4. Flags 0x10/0x20 e gate FUN_75387424

O subcampo `descriptor & 0x30` é passado como `param_4` a `FUN_75387424(this, profile, 0, recordIndex, flags30)`.

O gate tem dois caminhos:
- Sem bit 0x20: aceita somente se `param_2 == 0`, `param_3 == 6` e o WORD no endereço de contexto terminado em `+0x250` for zero; caso contrário retorna E_FAIL.
- Com bit 0x20: aceita se o byte no endereço de contexto terminado em `+0x12DC` for maior ou igual a 7; caso contrário retorna E_FAIL.

Assim:
- `0x10` usa o caminho de condição fixa (registro índice 6 e WORD zero);
- `0x20` e `0x30` usam o limiar global do byte `+0x12DC`;
- `0x00` evita a chamada do gate nos ramos que explicitamente testam `uVar9 == 0`.

A rejeição do gate não é um retorno imediato de erro da função externa. O caminho de continuação `FUN_7539caf9` completa a classificação do descritor, marcando o registro com flag 0x04 e status 8 quando o ramo correspondente exige essa classificação.

## 5. Relação com FUN_75376bef e o bitmap +0x28

Depois da classificação, `FUN_75376bef` percorre 36 índices fixos. Para cada registro cuja flag record+0x04 contém 0x04:
1. chama `FUN_753b6fd9(this, 0, index)`, que liga o bit correspondente no bitmap +0x28;
2. exige status record+0x0C igual a 7 para o resultado `0x40EDA`;
3. se o status for diferente de 7, o resultado passa a `0x80040E21`.

Portanto, a matriz de flags explica como o classificador prepara os registros que alimentam o escritor do bitmap +0x28. O status 8 produzido em alguns ramos não satisfaz a validação posterior, o que explica a distinção entre sucesso parcial e erro de estado.

## 6. Seleção de perfis

`FUN_7539c5ff` salva/restaura flags e status dos 36 registros enquanto avalia perfis. Ao final, chama `FUN_75376bef` e usa os contadores +0x3E e +0x38 para comparar candidatos. `FUN_75377618` também compara classe/modo do perfil e os contadores de registros não aceitos.

Isso fecha a semântica condicional dos seis bits inferiores usados pelo consumidor, mas não fornece nomes de domínio para os sete perfis.

## 7. Limites e pendências

- Os bits 0x01/0x02/0x04/0x08 são interpretados somente em combinação com tipo do registro e sentinel +0x20.
- O subcampo 0x30 é um gate contextual, não um ID de propriedade.
- Os bits 0x40/0x80 do byte inferior ainda não têm consumidor demonstrado neste fluxo.
- Os nomes semânticos dos sete perfis e dos bytes de modo em `param_1+0x99..+0x9C` permanecem pendentes.
- O leitor final do bitmap +0x28 continua não localizado; o leitor confirmado em AUD-40 consulta +0x24.

## 8. Referências cruzadas

- AUD-27: matriz de leitores/escritores de +0x24 e +0x28.
- AUD-34: nomes dos 22 IDs DBPROP_ROWSET.
- AUD-35: seleção dos sete perfis.
- AUD-40: leitor final de +0x24.
- AUD-39: triagem dos falsos positivos +0x28.

Pseudocódigo e desassemblagem são evidência estática; nenhuma chamada COM, conexão ou execução do binário foi realizada.
