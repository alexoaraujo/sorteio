# AUD-768 — Mapeamento dos 11 campos de cmdProcessar para controles e constantes — 2026-12-30

## Objetivo

Concluir a primeira etapa de def-use dos valores atribuídos via `Recordset15.Collect` em AUD-766, ligando os nomes de campo aos controles do formulário e separando valores obtidos de controle de constantes.

## Fontes

- `frmProgramacao.frm`, blob `42e535ab11414f132102f91edf6b1a81dade9f61`.
- `OBJECTINFO_CONTROLES_COMPLETO.csv`, blob `2cf9ff72a62d239b2d05789f531102617f755f49`.
- `ADO_25_VTABLE_INTEGRAL.csv`, blob `ddef51f603805b2952323d0000534cd64e580215`.

## Mapeamento dos campos

| Campo gravado | Origem estática | Tipo de controle / valor | Classificação |
|---|---|---|---|
| `data` | `txtDt_Inicio` + `txtHr_Inicio` → `var_38` | Date composto | Controle + coerção Date |
| `Vl_Cartela` | getter +35Ch → `txtVl_Cartela` | `TDBNumber6Ctl.TDBNumber` | Controle |
| `Vl_Serie` | getter +364h → `txtVl_Serie` | `TDBNumber6Ctl.TDBNumber` | Controle |
| `Vl_Linha` | getter +368h → `txtVl_Linha` | `TDBNumber6Ctl.TDBNumber` | Controle |
| `Vl_Bingo` | getter +374h → `txtVl_Bingo` | `TDBNumber6Ctl.TDBNumber` | Controle |
| `Qt_BolaMaxima` | getter +360h → `txtQt_BolaMaxima` | `TDBNumber6Ctl.TDBNumber` | Controle |
| `TipoSerie` | getter +370h → `cboTipoSerie` | `SSDataWidgets_B_OLEDB.SSOleDBCombo` | Controle |
| `Qt_CartJogador` | getter +378h → `txtQt_CartJogador` | `TDBNumber6Ctl.TDBNumber` | Controle |
| `TipoRodada` | getter +36Ch → `cboTipoRodada` | `SSDataWidgets_B_OLEDB.SSOleDBCombo` | Controle |
| `Fl_HabilitarPreVenda` | constante `FFFFFFFFh`, Variant type `0000000Bh` | Boolean VB6 `True` | Constante |
| `Situacao` | constante `00000000h`, Variant type `00000002h` | Integer VB6 zero | Constante |

Os oito getters de controle estão pareados com `OBJECTINFO_CONTROLES_COMPLETO.csv`. O código chama `__vbaLateIdCallLd` para obter o valor de cada controle; o nome exato do membro late-bound (por exemplo, Value/Text) não é promovido sem descriptor/ID de propriedade.

## Datas

- `txtDt_Inicio` + `txtHr_Inicio` formam `var_30`; `00495055` copia o valor para `var_38`.
- `txtDt_Fim` + `txtHr_Fim` formam `var_28`.
- `var_38` é o valor colocado no campo `data` e também o Date usado para o filtro `Data =`.
- `var_28` participa da comparação início/fim, mas não é um segundo campo de data na linha criada neste ramo.

## Ordem e operações ADO

O fluxo estático é:
1. aplica `Filter` no Recordset;
2. lê `EOF`;
3. no ramo EOF verdadeiro, chama `AddNew` com FieldList/Values Missing;
4. executa onze `Collect` property puts, na ordem da tabela;
5. chama `Update` com Fields/Values Missing;
6. ajusta Filter e Sort no fluxo posterior.

## Confiança e limites

- Nomes dos campos: confirmados por literais de string no export.
- Origem dos oito valores de controle: confirmada por getter slot + ControlInfo.
- Tipos designer: confirmados por ControlInfo.
- `Fl_HabilitarPreVenda=True` e `Situacao=0): confirmados pelos valores e Variant types na listagem.
- Tipos Variant efetivos dos controles numéricos/combos e coerções exatas: pendentes.
- Identidade da tabela e persistência do registro: não confirmadas dinamicamente.
- A chamada Update indica tentativa estática de atualizar o Recordset, não prova sucesso no banco.

## Próximas ações

1. Resolver os membros late-bound usados para ler cada TDBNumber e SSOleDBCombo.
2. Correlacionar os nomes de campo com o schema SQL e tipos de coluna já inventariados.
3. Seguir o ramo EOF falso e a lógica de atualização de registro existente.
4. Preservar a classificação `POTENTIAL_RECORDSET_WRITE` sem executar ADO.

## Salvaguardas

Nenhuma chamada ADO foi executada. Nenhum banco foi acessado e nenhum SQL foi executado. Nenhum binário/COM/typelib foi carregado.
