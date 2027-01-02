# AUD-974 — Crosswalk de qryVerStatusRodada com o binder manual VerStatusRodada

Data: 2027-01-02
Branch de trabalho: `reconstruction/vb6-source-parser-20261230`
Branch de referência: `origin/decompiler`; PE SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`; DSX SHA-1 `cb29b8f2043ce0500117d80394c4c1df02243f5a`.

## 1. DSX designer metadata

- Command `qryVerStatusRodada`, CommDispId `0x478`.
- Recordset `rsqryVerStatusRodada`, Recordset DispId `0x47D`.
- ControlInfo `0040F0B8`, descriptor `0040F680`, DataEnvironment object offset `+0x70`.
- SQL: `Select StatusRodada From Rodadas Where ID_Rodada = ?`.
- Parâmetro `pID_Rodada`, Direction 1, type 3, raw size 4.
- Descriptor EVENT_SINK é metadata; `DE_CONTROLINFO_EVENT_TABLE` tem `count=0`/`no_local_event_entries` para este Recordset. O xref do designer continua `metadata_verified_no_execution_site`.

## 2. Binder manual e callsite

O helper `004A7BA0` (`VerStatusRodada`) é chamado por `frmSorteioRandomico.cmdVerVenda_UnknownEvent_9`:

- Caller entry: `004B4AA0`.
- Callsite: `004B4B1E` (`CALL rel32`).
- Target: `004A7BA0`.
- Argumentos: ID_Rodada como primeiro argumento e global `004DC284` como segundo argumento Date ByRef.

O binder cria/reutiliza Command e Recordset próprios em `004DC138+0x58` e `004DC138+0x5C`; não usa o Recordset designer em DataEnvironment `+0x70`. CommandType `1` (adCmdText), CommandText em `0041E59C`:

`Select (Select StatusRodada From Rodadas Where ID_Rodada = ?) as StatusRodada, getDate() as Dt`

Cria um parâmetro `ID_Rodada`, ADO type 3, Direction 1, size 4, initial Variant VT_I4. O parâmetro coincide com `pID_Rodada` do DSX em direction/type/size e ordem, embora o nome difira. O helper abre o Recordset em `004A82B6`, atualiza o parâmetro em `004A8475` e faz Requery em `004A84E6` no caminho de reuso.

## 3. Retorno e consumo

- `getDate() as Dt` acrescenta uma coluna que não existe no SQL do Command DSX.
- `Field.Value` de `Dt` é convertido por `__vbaDateVar` em `004A8692` e escrito por referência em `arg_C` em `004A869B`, correspondente ao destino global `004DC284` do caller.
- `StatusRodada` é normalizado: `Null` resulta em `-1` via `rtcIsNull`/`rtcImmediateIf`; depois convertido para Long por `__vbaI4Var` em `004A8949`.
- O caller usa o retorno Long: status `-1` segue aviso de rodada inexistente; status `>=10` segue aviso de jogo iniciado; caso contrário continua para o caminho de valores de venda (`004B4CCA`).

## 4. Natureza da relação

A relação entre o DSX `0x478` e o binder `004A7BA0` é uma correlação de propósito/SQL/parametrização, não invocação direta do Command designer:

- O SQL manual contém a subconsulta DSX, mas adiciona `getDate() as Dt` e aliases.
- O parâmetro coincide em tipo/direction/size, com nome `ID_Rodada` no binder versus `pID_Rodada` no DSX.
- O binder usa caches ADO próprios (`+0x58/+0x5C`), distintos do Recordset DataEnvironment (`+0x70`).
- O scan de CommDispId e o xref do designer não mostram chamada nativa direta ao `0x478`.

Portanto, classificar como `manual_ado_binder_correlated`, não `designer_command_invocation_confirmed`.

## 5. Limitações

A evidência é estática. Não houve ativação COM, execução de SQL, conexão com banco ou leitura do valor de `getDate()` em runtime. A semântica de negócio dos limiares -1/10 é a do ramo cliente observado, não validação da regra do servidor. O nome original do helper/export e o membro exato do slot `+76C` permanecem fora do escopo.
