# AUD-771 — Proveniência do Recordset compartilhado entre Abre_rsGrid e cmdProcessar — 2026-12-30

## Objetivo

Fechar a ligação entre o Recordset local criado/aberto por `Abre_rsGrid` e o campo de formulário `Me+34h` usado posteriormente por `cmdProcessar`.

## Fontes

- `frmProgramacao.frm`, blob `42e535ab11414f132102f91edf6b1a81dade9f61`.
- `DE_CALL_GRAPH.csv`, blob `259e40422a3645c7d35663a921bd3f8d8924d9dc`.
- `ADO_25_RECEPTORES_V2.csv`, blob `57bda4990ce701c9e81971296f50f6848a29091d`.
- `ADO_25_CALLS_PE_V2.csv`, blob `d8803c3c455efd3f4e38e4e42a44f64538f98e40`.

## Atribuição em Abre_rsGrid

Em `Proc_10_16_49BB10`:
1. cria/obtém o objeto local `var_1B8` por `__vbaObjSetAddref`;
2. configura `Recordset15.Source` (+70h);
3. chama `Recordset15.Open` (+A0h);
4. após o fluxo de abertura, usa `__vbaObjSetAddref` em `0049C214) com destino `arg_8+34h`, atribuindo a referência do Recordset local ao campo do formulário.

A sequência estabelece a proveniência do objeto: o Recordset aberto por `Abre_rsGrid` passa a ser armazenado em `Me+34h`.

## Reutilização em cmdProcessar

No procedimento `cmdProcessar_UnknownEvent_9` (`00494DD0`), o receptor ADO é obtido repetidamente de `arg_8+34h`. O manifesto `ADO_25_RECEPTORES_V2.csv` identifica esse receptor como `Recordset15` nos callsites:
- `00495356`: Filter;
- `004953CC`: EOF;
- `004954B8`: AddNew;
- `004957CD` a `004961A3`: Collect property puts;
- `00496286`: Update;
- `004963CD`: Filter;
- `0049642F`: Sort.

O receptor é o mesmo campo do formulário que recebe a referência em `0049C214).

## Cadeia consolidada

`Form_Load`
→ chama slot +738h, destino lógico `Abre_rsGrid`
→ cria Recordset15
→ configura Source
→ chama Open
→ atribui referência a `Me+34h`
→ `cmdProcessar` reutiliza `Me+34h`
→ Filter/EOF
→ AddNew condicional
→ Collect de onze campos
→ Update
→ Filter/Sort posterior.

O caminho de inicialização de `Form_Load` usa datas zero e monta `Select Top 0 * From Programacao`, deixando um Recordset sem linhas como estrutura inicial. `cmdProcessar` reaproveita esse Recordset e constrói/atualiza registros no loop temporal de AUD-770.

## Conclusão e confiança

A identidade do objeto Recordset compartilhado está fortemente sustentada por:
- atribuição explícita de `var_1B8` para `Me+34h`;
- uso posterior de `Me+34h` em callsites ADO identificados como Recordset15;
- correlação de vtable/IID/slot nos manifests ADO.

Isso resolve a proveniência estática do receptor. Ainda não prova que Open teve sucesso, que o cursor é atualizável ou que Update persistiu no banco.

## Próximas ações

1. Auditar a conexão efetiva associada ao Recordset antes de Open, incluindo `ActiveConnection` e defaults.
2. Rastrear o ramo EOF falso para saber como atualiza registro existente.
3. Verificar as propriedades de cursor/lock/type efetivamente herdadas do Recordset e as configurações do componente.
4. Manter o fluxo como reconstrução estática até confirmação dinâmica em ambiente isolado autorizado.

## Salvaguardas

Nenhum objeto COM/ADO foi instanciado, nenhum Open/AddNew/Update foi chamado e nenhum banco foi acessado. Nenhum SQL foi executado e nenhum binário foi carregado.
