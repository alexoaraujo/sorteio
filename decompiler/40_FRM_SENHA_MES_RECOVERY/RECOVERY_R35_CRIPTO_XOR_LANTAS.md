# Recovery R35 — semântica de CRIPTO e uso em Proc_8_0

Data: 2026-12-21  
Branch: `decompiler`  
Base executável: `Sorteio/Sorteio.exe`, Git blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`

## 1. Rotina `Proc_8_1_48D1E0` identificada

A rotina em `0048D1E0` é o helper de transformação XOR usado como `CRIPTO`.

Assinatura inferida diretamente da convenção de chamada e dos acessos aos argumentos:

- `arg_8`: endereço de uma variável BSTR, cujo conteúdo é transformado;
- `arg_C`: endereço de um Variant contendo a chave; quando omitido, o código copia a cadeia padrão `"CCLSW"`.

O prólogo verifica se `arg_C` está ausente com `rtcIsMissing`. Se ausente, constrói um Variant BSTR apontando para `"CCLSW"`.

## 2. Algoritmo confirmado

O loop de `0048D2A9–0048D47C` percorre cada caractere da cadeia de entrada:

1. obtém o caractere de entrada com `rtcMidCharBstr`;
2. converte-o para ANSI com `rtcAnsiValueBstr`;
3. obtém o caractere correspondente da chave Variant com `__vbaVarVargNofree` e `__vbaStrVarVal`;
4. extrai o caractere da chave com `rtcMidCharBstr` e converte para ANSI;
5. aplica `xor` entre os dois valores de 16 bits;
6. converte o resultado com `rtcVarBstrFromAnsi` e concatena à cadeia de saída;
7. incrementa o índice da chave; quando chega ao comprimento da chave, reinicia em 1.

A transformação por caractere é, portanto:

```text
saida[i] = ANSI(entrada[i]) XOR ANSI(chave[((i - 1) mod len(chave)) + 1])
```

O resultado é uma cadeia de bytes ANSI reconstruída como BSTR. A rotina é simétrica: a mesma operação cifra e decifra.

## 3. Prova de que Proc_8_0 usa LANTAS

Em `Proc_8_0`, a chamada em `0048AA02–0048AA0D` prepara:

- Variant local `var_11C/var_114` com tipo `00004008h` (Variant ByRef + BSTR) e ponteiro `004DC18C`;
- argumento `arg_8`, que é passado como cadeia a transformar.

Depois chama `0048D1E0`.

Como `004DC18C` recebe o retorno de `GetIdentKey` em `00489BA8–00489BB4`, a chave usada por essa chamada é a cadeia `LANTAS`.

O mesmo padrão aparece para `arg_C` em `0048AC4D–0048AC58` e em vários ramos posteriores: a rotina aplica XOR à cadeia fornecida usando a chave Variant montada com `004DC18C`.

## 4. Consequência para o registro _TabCod

No fluxo que consulta `ULTIMO`, os segmentos retornados pelo banco são transformados pela rotina XOR com `LANTAS`. Isso confirma a mecânica de descriptografia que já havia sido inferida por cálculo independente.

Para o valor fornecido `|q~e|p~c|u|w`, a transformação segmentada previamente observada resulta em:

- `|q~e` → `0001`
- `|p~c` → `0107`
- `|u` → `04`
- `|w` → `06`

A chamada do helper confirma o algoritmo de XOR com chave repetida. Ela não determina, por si só, a data atual nem os demais parâmetros do gerador.

## 5. O que esta etapa não resolve

Ainda não foi recuperado o conteúdo concreto das duas BSTR locais passadas pelo chamador `004AD7B5`. A análise estática disponível confirma que `Proc_8_0` usa essas duas cadeias para montar a entrada, mas é necessário rastrear suas atribuições no corpo de `Proc_14_13_4ACC40` antes de fixar o valor de `arg_8` e `arg_C`.

Também falta ler o valor efetivo do DATE em `004DC284` no caminho de execução, e não apenas provar o tipo pelo uso de runtime.

## 6. Próximo alvo técnico

1. Recuperar o corpo completo do chamador `004ACC40` a partir do dump/disassembly de referência, focando atribuições às variáveis de stack `[ebp-28h]` e `[ebp-2Ch]`.
2. Seguir as chamadas que preenchem o DATE em `004DC284`.
3. Confirmar qual cadeia contém `"0107"` e qual é a outra parte do prefixo de quatro caracteres.
4. Só então executar uma reprodução fiel de `Proc_8_0` e `GeraSenhaMetaNEW`.

## 7. Limites

Não houve execução dinâmica, conexão ao SQL Server, nem execução do workflow Ghidra/REA nesta etapa. Os valores reais das variáveis locais e do DATE não foram inventados.
