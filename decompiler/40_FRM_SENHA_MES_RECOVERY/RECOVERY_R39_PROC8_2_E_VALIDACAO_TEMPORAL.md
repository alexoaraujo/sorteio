# Recovery R39 — Proc_8_2, comparação e validação temporal

## Correção importante sobre o helper 0048D730

A rotina chamada em `0048D730` é identificada diretamente no código recuperado:

```
Private Sub Proc_8_2_48D730()
```

Portanto, não é rotina de escrita/atualização do Recordset. É a rotina que gera a senha esperada e conduz a verificação da senha digitada no formulário.

## 1. Fluxo de Proc_8_2

Evidências em `basSenhaMes.bas`:

- `0048D78B–0048D794`: passa `004DC188` a `GeraSenhaMetaNEW` (`0048DDD0`).
- `0048D799–0048D7A8`: move o retorno para a BSTR local `var_38`.
- `0048D7BE`: inicializa contador `var_34 = 1`.
- `0048D7CB–0048D7D0`: permite no máximo três tentativas.
- `0048D7DD–0048D7E7`: limpa `004DC180`, que guarda a senha digitada.
- `0048D9B3–0048D9C6`: compara `004DC180` com a senha esperada `var_38` por `__vbaStrCmp`.
- Se iguais, salta para `0048D9E8) e segue o fluxo sem incrementar tentativas.
- Se diferentes, incrementa contador e repete.
- Após exceder três tentativas, em `0048DA01–0048DB08`, emite beep, mostra “Senha INCORRETA.” / “Não será possível acessar o Sistema” e chama `__vbaEnd`.

## 2. Polaridade exata da comparação de ULTIMO

Em `Proc_8_0`, os dois `__vbaStrCmp` são normalizados em booleanos por sequências `neg/sbb/neg`. A primeira comparação termina em `esi`; a segunda em `eax). O código combina ambos por `or si, ax` e grava em `var_194`.

A decisão:

```asm
0048B7EC movsx eax, var_194
0048B7F3 test eax, eax
0048B7F5 jz 0048C28Ch
0048B802 ... call 0048D730h
```

Como `__vbaStrCmp` retorna zero quando as strings são iguais, a normalização resulta em zero para igualdade e valor não-zero para divergência. Assim:

- **Ambos os segmentos coincidem:** `var_194 = 0`; segue diretamente para `0048C28C`, sem chamar a rotina de senha nesse ponto.
- **Pelo menos um segmento diverge:** `var_194 != 0`; chama `Proc_8_2` (`0048D730`) e solicita/verifica a senha mensal.

Há também uma chamada a `Proc_8_2` no ramo em que o valor lido de `ULTIMO` é Null (`0048A9C6–0048A9DE`). A verificação `rtcIsNull` determina esse ramo antes das comparações.

## 3. Comparação dos componentes temporais

Quando os dois primeiros segmentos coincidem, `Proc_8_0` entra em `0048C28C` e consulta componentes da DATE recebida em `arg_10`:

- `0048C2B1`: `rtcGetMonthOfYear` da DATE de `arg_10`.
- `0048C2D5`: `rtcGetMonthOfYear` de uma DATE armazenada em `var_2C`.
- `0048C2FC`, `0048C323`, `0048C34A`, `0048C371`: obtém componentes Year de duas datas.
- `0048C386`: compara mês por `__vbaVarCmpGt`.
- `0048C3A2`: compara ano por `__vbaVarCmpGe`.
- `0048C3B0` e `0048C3DA`: combina as condições com `__vbaVarAnd` e `__vbaVarOr`.
- `0048C3E1`: converte o Variant booleano com `__vbaBoolVarNull`.
- Se a condição combinada for verdadeira, `0048C437` chama `Proc_8_2`; caso contrário, o fluxo salta para `0048CEBA`.

O código recuperado confirma que a validade temporal depende de comparação de mês e ano entre `arg_10` e a data em `var_2C`. A reconstrução completa da origem/valor de `var_2C` e da semântica composta de todas as comparações continua necessária antes de atribuir uma regra de expiração em linguagem natural.

## 4. O que fica fechado

- `0048D730` = `Proc_8_2`, que gera a senha esperada por `GeraSenhaMetaNEW` e compara com a senha digitada.
- Divergência em qualquer um dos dois primeiros segmentos descriptografados de `ULTIMO` chama `Proc_8_2`.
- Coincidência dos dois segmentos encaminha para a verificação temporal.
- A data de referência é a DATE de `arg_10`, alimentada no chamador por `SELECT getDate() AS Dt_Atual`.
- A data histórica efetiva da execução ainda não está provada; não se pode substituir por data do nome do backup.

## 5. Próxima pendência

Fechar o mapeamento de `var_2C`, os dois últimos segmentos e o efeito de atualização do campo `ULTIMO` (incluindo os slots COM finais). A senha efetiva ainda depende do valor temporal histórico e da entrada efetiva usada pelo gerador.
