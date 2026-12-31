# AUD-763 — Argumentos físicos de Recordset.Open em frmSelecConfig — 2026-12-30

## Objetivo

Verificar se o padrão de `Recordset.Open` documentado em AUD-762 também ocorre no caminho de `frmSelecConfig` (`Proc_6_3_488BC0`).

## Fontes

- `frmSelecConfig.frm`, blob `eee9f96f856e15dc0fd37fb130cdf14cb441c23c`.
- `ADO_25_RECEPTORES_V2.csv`, blob `57bda4990ce701c9e81971296f50f6848a29091d`.
- `ADO_25_CALLS_PE_V2.csv`, blob `d8803c3c455efd3f4e38e4e42a44f64538f98e40`.
- `ADO_25_VTABLE_INTEGRAL.csv`, blob `ddef51f603805b2952323d0000534cd64e580215`.

## Sequência

No procedimento `Proc_6_3_488BC0`:
1. `00488FB6` atribui a string SQL ao `Recordset15.Source` pelo slot +70h.
2. `00489019–00489037` prepara dois Variants Missing: `vt=10` (`VT_ERROR`) e `scode=80020004h` (`DISP_E_PARAMNOTFOUND`).
3. `00489041–00489045` empilha três valores `FFFFFFFFh` (−1).
4. `00489047–0048909F` copia os dois Variants Missing de 16 bytes para a área de argumentos.
5. `004890B1` chama `Recordset15.Open` pelo slot +A0h no receptor local `var_D4`.

Pela ordem de chamada e assinatura ADO:
- `Source = Missing`;
- `ActiveConnection = Missing`;
- `CursorType = -1`;
- `LockType = -1`;
- `Options = -1`.

A string de consulta já foi atribuída à propriedade `Source` imediatamente antes. A chamada Open utiliza a fonte configurada no objeto.

## Comparação com Abre_rsGrid

O padrão físico é idêntico ao callsite `0049C109` de `Abre_rsGrid`: dois Variants Missing, três enums -1, Source previamente atribuído, chamada Open +A0h.

| Propriedade | frmSelecConfig | Abre_rsGrid |
|---|---|---|
| Recordset.Source | +70h, setter | +70h, setter |
| Recordset.Open | +A0h | +A0h |
| Source/ActiveConnection | Missing/Missing | Missing/Missing |
| CursorType/LockType/Options | −1/−1/−1 | −1/−1/−1 |
| Resultado dinâmico | Não observado | Não observado |

## Conclusão

O padrão de abertura é consistente entre os dois formulários e está diretamente sustentado por valores físicos no stack, não apenas pelo join de typelib. Isso permite reutilizar o contrato estático de chamada sem assumir sucesso do Open.

## Limites

- Não se afirma que ambos os Recordsets tenham o mesmo estado, conexão ou cursor efetivo.
- O objeto `var_D4` é um Recordset local do procedimento; sua instância/conexão concreta não foi validada dinamicamente.
- HRESULT e dados retornados não foram observados.

## Próximas ações

1. Aplicar a mesma análise a outros callsites `Recordset.Open` do projeto.
2. Rastrear a conexão efetiva dos objetos Recordset sem executar ADO.
3. Atualizar a matriz de contratos ADO com valores físicos e defaults separados.

## Salvaguardas

Somente leitura do export e contratos estáticos. Nenhum binário/COM/typelib foi carregado, nenhum SQL foi executado e nenhum banco foi acessado.
