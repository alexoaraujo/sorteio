# AUD-961 - Proc_15_37_4CFD50: consulta estatica de StatusRodada

Data: 2027-01-02  
Status: texto SQL, campo e mensagem confirmados no pseudocodigo versionado; assinatura dos slots COM e valores de estado ainda nao confirmados.

## 1. Ligacao com AUD-960

AUD-960 identificou uma chamada a `Proc_15_37_4CFD50` em `004CDF31`, dentro de `Proc_15_36_4CDC20`, no ramo precedido pelo teste `var_2C = 0`. O argumento e apresentado no listing como `Me, eax+70h`; o significado exato do segundo argumento permanece aberto.

## 2. Evidencia no procedimento

O procedimento `Proc_15_37_4CFD50` (entrada VA `004CFD50`) contem:

- criacao de objeto via `__vbaNew(0041A6ECh)` em `004CFDC6`/`004CFDE9`;
- construcao textual de consulta em `004CFFDF`/`004CFFEA`:

```sql
SELECT StatusRodada
FROM Rodadas
WHERE ID_Rodada = ...
```

- preparacao do nome de campo `StatusRodada` em `004D0244`;
- mensagem literal `"Rodada não Iniciada ou Terminada !!!"` em `004D03E4`;
- preparacao do nome `"VerRodadaJogoValido"` em `004D04A2`.

O valor usado na concatenacao da consulta e `arg_C`. O listing do chamador passa `eax+70h`, mas nao permite concluir, isoladamente, que esse argumento seja diretamente um ID numerico, nem que o comando SQL tenha sido executado com sucesso.

## 3. Inventario estrutural de chamadas

O pseudocodigo apresenta 12 chamadas de vtable, com offsets distintos:

`+0x1C`, `+0x28`, `+0x2C`, `+0x34`, `+0x44`, `+0x4C`, `+0x54`, `+0x5C`, `+0x70`, `+0xA0`, `+0xF0`.

Esses offsets nao foram nomeados nesta auditoria porque o pseudocodigo nao conserva o IID do receptor em cada callsite. O fato de o procedimento criar um objeto e consultar um campo nao autoriza atribuir automaticamente todos os slots a ADODB.Command/Recordset.

## 4. Conclusoes e limites

- Ha evidencia estatica de uma consulta que seleciona `StatusRodada` em `Rodadas`, filtrando por uma expressao concatenada com `arg_C`.
- Ha uma mensagem de erro/estado relacionada a rodada nao iniciada ou terminada.
- Ha referencia lexical a `VerRodadaJogoValido`; o papel exato do helper e o fluxo de retorno exigem rastreamento adicional.
- Nao foram recuperados os valores numericos aceitos para `StatusRodada`, nem uma relacao completa entre esses valores e o Boolean de `AchaJogoRodadaAtual`.
- Nenhum SQL foi executado e nenhum banco foi aberto.

## 5. Proxima etapa

Cruzar os 12 callsites com os IIDs nativos e o frame do chamador, identificar os objetos criados por `__vbaNew(0041A6ECh)`, e rastrear a chamada/helper `VerRodadaJogoValido`. Manter separado o argumento `eax+70h` ate que seu def-use prove o tipo e o valor.
