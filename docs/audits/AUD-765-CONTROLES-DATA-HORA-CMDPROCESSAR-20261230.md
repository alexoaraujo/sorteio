# AUD-765 — Controles de data/hora e filtro em cmdProcessar — 2026-12-30

## Objetivo

Resolver a origem dos dois valores Date preparados por `cmdProcessar_UnknownEvent_9` (`00494DD0`) e identificar qual deles é serializado para a propriedade `Recordset15.Filter`.

## Fontes

- `frmProgramacao.frm`, blob `42e535ab11414f132102f91edf6b1a81dade9f61`.
- `OBJECTINFO_CONTROLES_COMPLETO.csv`, blob `2cf9ff72a62d239b2d05789f531102617f755f49`.
- `DE_CALL_GRAPH.csv`, blob `259e40422a3645c7d35663a921bd3f8d8924d9dc`.
- `ADO_25_RECEPTORES_V2.csv`, blob `57bda4990ce701c9e81971296f50f6848a29091d`.
- `ADO_25_CALLS_PE_V2.csv`, blob `d8803c3c455efd3f4e38e4e42a44f64538f98e40`.

## Controles resolvidos

| Getter slot | Controle | Tipo | Papel no fluxo |
|---:|---|---|---|
| `+39Ch` | `txtDt_Inicio` | `TDBDate6Ctl.TDBDate` | Primeiro componente Date |
| `+384h` | `txtHr_Inicio` | `TDBTime6Ctl.TDBTime` | Primeiro componente Time |
| `+3A0h` | `txtDt_Fim` | `TDBDate6Ctl.TDBDate` | Segundo componente Date |
| `+388h` | `txtHr_Fim` | `TDBTime6Ctl.TDBTime` | Segundo componente Time |

O mapeamento é feito por `OBJECTINFO_CONTROLES_COMPLETO.csv`, que associa os getter slots aos nomes e tipos de designer.

## Formação dos valores

- O primeiro par `txtDt_Inicio + txtHr_Inicio` é lido via late binding, concatenado e convertido por `__vbaDateVar`; o Double Date resultante é gravado em `var_30).
- O segundo par `txtDt_Fim + txtHr_Fim` segue o mesmo padrão e é gravado em `var_28).
- `00495055` copia o primeiro valor para `var_38`.
- `00495276` compara `var_38` com `var_28` antes do ramo de filtro.
- `004952AD–004952FC` cria um array Variant com `VT_BYREF | VT_DATE` apontando para `var_38` e chama `004AE990`.
- O resultado é concatenado ao literal `Data = ` e atribuído a `Recordset15.Filter` em `00495356`.
- `004953CC` lê `Recordset15.EOF` no mesmo Recordset obtido de `Me+34h`.

## Interpretação permitida

1. O procedimento lê quatro controles, compondo duas datas/horas: início e fim.
2. O valor inicial composto (`var_38`) é o argumento Date passado ao formatador fSQL.
3. O texto produzido vira um filtro `Data = {data inicial}` atribuído a `Recordset15.Filter`.
4. O valor final (`var_28`) participa da comparação de intervalo antes do filtro; o significado de todos os ramos subsequentes exige continuar o rastreamento do fluxo.
5. EOF é consultado após a atribuição do filtro.

## Não afirmar

- Que o filtro é equivalente a `Data >= início AND Data <= fim`; o literal observado é igualdade com o primeiro valor.
- Que a comparação entre início e fim valida ou rejeita uma condição específica sem considerar todas as flags/ramificações.
- Que o evento foi despachado dinamicamente em runtime.
- Que o Recordset retornou linhas ou que a rotina concluiu com sucesso.

## Próximas ações

1. Seguir o ramo posterior a EOF para identificar como o procedimento percorre/processa datas e registros.
2. Resolver a semântica do teste x87 entre `var_38` e `var_28` e todos os destinos do ramo.
3. Rastrear o objeto Recordset em `Me+34h` até sua criação/conexão.
4. Manter o filtro como operação ADO estática, sem abrir Recordset real.

## Salvaguardas

Somente análise estática de export, ControlInfo e contratos ADO. Nenhum binário, COM ou typelib foi carregado; nenhum SQL foi executado e nenhum banco foi acessado.
