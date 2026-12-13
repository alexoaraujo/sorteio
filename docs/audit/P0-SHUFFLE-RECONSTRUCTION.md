# P0 — Reconstrução x86 de SortearTodasBolas

## Resultado

A rotina `Proc_15_20_4BC830` de `Sorteio.exe` foi reconstruída estaticamente a partir das instruções x86 e da tabela de imports/exports do runtime VB6.

**Conclusão técnica:** inicializa uma matriz BSTR com os valores 1 a 90 e embaralha a matriz com Fisher–Yates descendente. Para cada índice `i` de 90 até 1, calcula `j = Fix(i * Rnd()) + 1` e troca `A[i]` por `A[j]`.

A conclusão é estática; não equivale a teste runtime nem prova como a sequência é consumida/persistida.

## Proveniência dos artefatos

| Artefato | Identificador |
|---|---|
| Executável | `Sorteio/Sorteio.exe`, 909.312 bytes |
| Git blob SHA-1 | `5019e05de395fb5f3878bb2cc6ec959b7fc03f49` |
| SHA-256 | `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3` |
| Rotina | VA `0x004BC830`; offset de arquivo `0x000BC830` |
| Descompilado | `Sorteio/decompile/Sorteio.bas`, linhas 17.529–17.653 |
| Inventário | `Sorteio/decompile/Sorteio.txt`; rótulo de erro `SortearTodasBolas` |
| Runtime | `Sorteio/MSVBVM60.DLL`, Git blob SHA-1 `794c35890febf980e4d86402a72bb58d83139110` |

Nenhum executável ou DLL foi iniciado. A análise foi feita sobre bytes obtidos do GitHub, em memória.

## 1. Inicialização da matriz

O primeiro laço define:

- Limite superior: 90.
- Índice inicial: 1.
- Incremento: 1.
- Conversão de cada inteiro para BSTR por `__vbaStrI2`.
- Cópia do BSTR para o slot indexado do array por `__vbaStrCopy`.

O array é acessado por meio do campo `Me+0x90`. A sequência de operações `__vbaStrI2` → `__vbaStrMove` → `__vbaStrCopy` → `__vbaFreeStr` é observada no trecho de arquivo `0x000BC8FE–0x000BC92C`.

Resultado inicial:

```text
A[1] = "1"
A[2] = "2"
...
A[90] = "90"
```

A propriedade `matBolasSorteadas` foi mapeada em `Proc_15_48` com VARTYPE `0x6008 = VT_ARRAY | VT_BYREF | VT_BSTR`. Isso é consistente com o array BSTR manipulado em `Me+0x90`; a correspondência formal campo→nome ainda precisa de layout/typeinfo.

## 2. Loop de embaralhamento

O segundo laço configura:

- Limite inferior: 1.
- Passo: -1.
- Índice inicial: 90.

A cada iteração, o índice é decrementado e o fluxo termina quando fica abaixo de 1. O cálculo do índice aleatório está demonstrado pelas instruções:

| Offset de arquivo | Evidência |
|---|---|
| `0x000BC9C6` | chamada IAT de `rtcRandomNext` |
| `0x000BC9D0` | armazena o resultado pseudoaleatório |
| `0x000BC9D6–0x000BC9E8` | converte `i` para ponto flutuante e multiplica por `Rnd()` |
| `0x000BC9FE` | chamada `__vbaFPFix` |
| `0x000BCA00` | soma o float em VA `0x004090DC` |
| `0x000BCA14` | chamada `__vbaFpI2` para converter o resultado em I2 |

O float em VA `0x004090DC` está no offset de arquivo `0x000090DC`; bytes `00 00 80 3F`, valor IEEE-754 `1.0`.

Assim, a expressão reconstruída é:

```text
j = Fix(i * Rnd()) + 1
```

Para `Rnd()` em `[0,1)`, o índice `j` fica no intervalo inteiro `[1,i]`.

## 3. Troca dos elementos

O código efetua a troca em quatro passos:

1. Lê `A[i]` e converte o BSTR para inteiro temporário por `__vbaI2Str` (offset `0x000BCA6C`).
2. Copia o BSTR de `A[j]` para `A[i]` com `__vbaStrCopy` (offset `0x000BCAF7`).
3. Converte o inteiro temporário de volta para BSTR por `__vbaStrI2` (offset `0x000BCB34`).
4. Copia o BSTR temporário para `A[j]` com `__vbaStrCopy` (offset `0x000BCB59`).

Isso corresponde a:

```text
temp = A[i]
A[i] = A[j]
A[j] = temp
```

A sequência é o Fisher–Yates descendente. Partindo de uma matriz que contém cada valor de 1 a 90 uma única vez, as trocas preservam a permutação e não introduzem duplicações.

## 4. Resolução do PRNG VB6

A tabela de imports de `Sorteio.exe` contém ordinais do `MSVBVM60.DLL`:

| IAT no executável | Ordinal | Export resolvido |
|---|---:|---|
| `0x004010D8` | #593 | `rtcRandomNext` |
| `0x004010E8` | #594 | `rtcRandomize` |

A tabela de exports do DLL foi lida diretamente:
- ImageBase do DLL: `0x66000000`.
- Ordinal base: 100.
- 1.911 entradas de função.
- 635 nomes exportados.
- Ordinal #593 → `rtcRandomNext`, RVA `0x000DC1C6`.
- Ordinal #594 → `rtcRandomize`, RVA `0x000DC1FB`.

### Argumentos opcionais

Nos call sites:
- `rtcRandomize`: offset de arquivo `0x000BC957`.
- `rtcRandomNext`: offset de arquivo `0x000BC9C6`.

Antes de cada chamada, o código constrói um Variant com:
- `VT_ERROR = 10`.
- `scode = 0x80020004` (`DISP_E_PARAMNOTFOUND`).

Esse é o marcador de argumento opcional omitido. Portanto, não há argumento/semente explícita 10; `Randomize(10)` e `Rnd(10)` no pseudocódigo são artefatos da tradução do descompilador.

Não se conclui qual estado interno/semente o runtime utiliza, nem se certifica a qualidade estatística do PRNG.

## 5. Propriedades comprovadas e limites

### Comprovado estaticamente
- A matriz é inicializada com 90 valores, de 1 a 90.
- O índice de inicialização começa em 1 e incrementa até 90.
- O embaralhamento percorre o índice de 90 a 1.
- O índice escolhido é `Fix(i*Rnd())+1`, entre 1 e i.
- A rotina troca os dois BSTRs, preservando a permutação.
- O runtime chamado é `rtcRandomize` e `rtcRandomNext`, sem argumentos explícitos.
- A rotina trabalha em memória; não foi identificado comando ADO ou SQL write dentro dela.

### Ainda pendente
- Associação formal do campo `Me+0x90` à propriedade `matBolasSorteadas`.
- Como a matriz é consumida e qual posição corresponde à próxima bola exibida.
- Relação com `QtBolaSorteada`, `NBolaAtual`, `NBolaSorteada`, `Qt_BolaMaxima` e `TipoRodada`.
- Se regras externas limitam a quantidade sorteada ou aplicam exclusões.
- Call site, parâmetros e corpo de `sp_BolaSorteada`.
- Persistência, transação, cancelamento e recuperação em `BolasRodada`.
- Testes runtime e equivalência funcional.

## 6. Próximo gate P0

1. Rastrear o consumidor da matriz e sua ordem de leitura.
2. Mapear o campo `Me+0x90` para `matBolasSorteadas` por metadata/layout.
3. Localizar a operação de gravação e a assinatura de `sp_BolaSorteada`.
4. Demonstrar o vínculo entre cada posição da matriz e `BolasRodada.BolaNum/BolaSorteada`.
5. Só então validar cancelamento, interrupção, transação e recuperação.

A auditoria permanece READ-ONLY. A reconstrução do algoritmo não autoriza execução de sorteios reais, alteração de banco ou modernização.

## Consumidor e persistência

A rotina de consumo e o call site ADO foram rastreados separadamente em [P0-BALL-CONSUMER-AND-SP-SORTEIO.md](P0-BALL-CONSUMER-AND-SP-SORTEIO.md). O resultado do Fisher–Yates é consumido em ordem crescente por QtBolaSorteada; a chamada qryBINGO/sp_SORTEIO é observada por bola, mas o método COM de execução e o DML em BolasRodada ainda não estão comprovados.
