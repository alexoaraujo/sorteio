# AUD-22 — SQLOLEDB: despacho real do inicializador do bitmap principal e revisão do estado inicial

**Data:** 2026-12-18  
**Marco:** REV32-BQ-R18  
**Alvo:** `SQLOLEDB.DLL`  
**SHA-256 do binário:** `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`  
**Método:** análise estática do PE e pseudocódigo Ghidra 12.2 exportado pelo REA.  
**Escopo:** engenharia reversa e auditoria de software legado; nenhuma execução do binário, ativação COM, alteração do Registro ou conexão a banco foi realizada.

## 1. Correção necessária à interpretação anterior

A chamada feita por `FUN_7537178d` durante a inicialização sem origem é:

```c
(**(code **)(*(int *)this + 0x20))(*(undefined4 *)((int)this + 0x24));
```

O objeto `this` nesse ponto usa a vtable `PTR_FUN_753d6160`. O slot `+0x20` dessa vtable contém `0x753734e2`. Portanto, o destino real é `0x753734e2`, não `0x75371d4e`.

`0x75371d4e` pertence a outra vtable/interface (`PTR_FUN_753d6090`) e é um stub de encaminhamento distinto. Atribuir a ele a inicialização de `this+0x24` foi incorreto; esta auditoria corrige expressamente essa associação.

## 2. Destino virtual confirmado: 0x753734e2

A desmontagem de `0x753734e2` mostra:

- recebe o ponteiro de destino em `EDI`;
- chama `FUN_7537161c(EDI, 0xff, 0x10)`, isto é, preenche **16 bytes** do destino com `0xff`;
- percorre duas entradas de 16 bytes iniciando em `DAT_753d90e8`;
- para cada entrada, passa o DWORD inicial como primeiro argumento de `FUN_75371ab0` e o destino corrente como segundo argumento;
- avança o destino em 8 bytes por entrada;
- termina retornando zero.

Trecho de fluxo observado:

```asm
753734e8  push 0x10
753734ea  push 0xff
753734ef  push edi
753734f0  call 0x7537161c
...
753734f8  mov esi,0x753d90e8
753734fd  push edi
753734fe  push dword ptr [esi]
75373500  call 0x75371ab0
75373505  add esi,0x10
75373509  add edi,0x8
7537350c  cmp esi,0x753d9108
75373513  jb  0x753734fd
```

Isso identifica o inicializador efetivamente invocado pela vtable do subobjeto. A escrita positiva observada é uma inicialização em massa dos primeiros 16 bytes com bits ligados; não é um setter individual de propriedade.

## 3. As duas entradas de GUID não acionam o filtro de limpeza

A tabela `DAT_753d90e8` contém duas entradas, stride `0x10`. Seus primeiros DWORDs apontam para:

| Entrada | Ponteiro | GUID decodificado |
|---|---:|---|
| 0 | `0x753d83e8` | `c8b522be-5cf3-11ce-ade5-00aa0044773d` |
| 1 | `0x753d8008` | `5cf4ca11-ef21-11d0-97e7-00c04fc2ad98` |

`FUN_75371ab0` só entra no percurso de descritores quando `memcmp(param_1, &DAT_753d8408, 0x10) == 0`. O GUID armazenado em `DAT_753d8408` é:

`c8b522bc-5cf3-11ce-ade5-00aa0044773d`.

Nenhum dos dois GUIDs passados por `0x753734e2` corresponde a esse GUID de comparação. Assim, nas duas chamadas originadas por esse inicializador, `FUN_75371ab0` retorna sem limpar bits. Consequência estrita: **os primeiros 16 bytes permanecem em `0xff` após esse método**.

A conclusão não deve ser ampliada para toda a alocação: `FUN_7537178d` aloca `rows * width * 4` bytes, enquanto `0x753734e2` preenche explicitamente apenas 16 bytes. O estado do eventual restante da alocação não é estabelecido por esse método.

## 4. Escrita posterior individual e consulta

O caminho de limpeza individual já identificado permanece:

```c
word = bitmap + width_dwords * row * 4 + (index >> 5) * 4;
*word &= ~(1u << (index & 31));
```

Ele é implementado por `FUN_753cbde5`, usando o ponteiro em `this+0x24` e a largura em `this+0x20`. Seu chamador direto identificado é `FUN_753cbdbf`, que primeiro inicializa o objeto por `FUN_7537178d(this, NULL)` e, se o argumento de controle for não nulo, limpa o bit da linha zero/índice zero.

A consulta `0x75371f2e` testa o bit correspondente e retorna o estado. Portanto, há evidência de:
1. preenchimento inicial dos primeiros 16 bytes com `0xff`;
2. limpeza individual posterior em `FUN_753cbde5`;
3. leitura individual pela rotina de consulta.

Ainda não foi localizado um setter positivo individual para o bitmap principal. O método `0x753734e2` é um inicializador de bloco, não prova a existência de uma operação geral de ativação de bits.

## 5. Distinção entre os objetos auxiliares

`FUN_7537331d` instala `PTR_FUN_753d6160` no subobjeto em `this+0x10c` e chama `FUN_7537174d` para inicializar o estado desse subobjeto. Isso não deve ser confundido com `FUN_753732df`, usado pelo construtor principal em `this+0x2c`, que instala a interface `PTR_LAB_753d5550` e grava o ponteiro para o objeto proprietário em `subobjeto+0x04`.

A distinção é relevante porque os slots e stubs de encaminhamento dessas interfaces não são intercambiáveis.

## 6. Bloco paralelo +0x28

Os resultados anteriores permanecem válidos e não são alterados por este marco:

- `FUN_7537178d` aloca o bloco em `this+0x28` com o mesmo tamanho calculado para `+0x24`;
- `FUN_75371a97` zera o bloco `+0x28`;
- `FUN_753a7031` copia integralmente o bloco `+0x28` entre objetos;
- a mesma rotina copia campos `record+0x0c` apenas quando o valor na origem é não nulo.

A semântica funcional de `+0x28` continua **não determinada**. Alocação, zeragem e cópia não bastam para classificá-lo como cache, máscara derivada ou estado paralelo.

## 7. Conclusões e pendências

### Confirmado neste marco

- O despacho real de inicialização de `+0x24` parte do slot `+0x20` de `PTR_FUN_753d6160` e chega a `0x753734e2`.
- `0x753734e2` preenche 16 bytes com `0xff`.
- As duas entradas de GUID percorridas não correspondem ao GUID de filtro exigido por `FUN_75371ab0`; portanto, essas chamadas não limpam bits.
- `FUN_753cbde5` realiza limpeza individual e `0x75371f2e` consulta o estado.
- `0x75371d4e` é outro stub e não é o destino virtual usado por `FUN_7537178d` para inicializar o bitmap.

### Ainda pendente

1. Identificar setters positivos individuais, se existentes, do bitmap principal `+0x24`.
2. Determinar o tamanho efetivo e a inicialização do restante da alocação quando excede 16 bytes.
3. Mapear consumidores de `+0x28` para estabelecer sua semântica.
4. Resolver os tokens `0x75cd..0x7617` e o significado do terceiro DWORD dos descritores de `DAT_753d7660`.
5. Completar a correlação dos wrappers e GUIDs de `FUN_75371ab0` fora do caminho de `0x753734e2`.

## 8. Integridade e limites

O binário analisado tem SHA-256 `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`. A análise foi estática. O pseudocódigo é uma representação do decompilador Ghidra 12.2, não o código-fonte original. Nenhum binário, checkpoint original ou configuração foi modificado.
