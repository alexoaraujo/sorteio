# AUD-750 — Reconciliação do slot +738h com Abre_rsGrid — 2026-12-30

## Objetivo

Refinar a chamada indireta originada em `Form_Load` de `frmProgramacao` (VA `004975C0`) e separar três fatos: o deslocamento de vtable observado, o destino correlacionado no callgraph e o nome lógico documentado por MethodLinks.

## Fontes e integridade

| Fonte | Blob SHA |
|---|---|
| `frmProgramacao.frm` export recuperado | `42e535ab11414f132102f91edf6b1a81dade9f61` |
| `DE_CALL_GRAPH.csv` | `259e40422a3645c7d35663a921bd3f8d8924d9dc` |
| `FORM_METHODLINKS_V4.csv` | `2bf9a7b909127c2ccb49187c8d11c6b5c10b9ab4` |
| `frmProgramacao` map entry `0049BB10` | `MAPA_VB_DECOMPILER_142.csv` blob `64d4d76e05fbfed6f324f563c53f04af966ed131` |

A análise é estática. Nenhum objeto COM foi instanciado ou chamado.

## Evidência do callsite em Form_Load

O export contém:

- `0049827A–00498282`: carrega o receptor a partir de `arg_8` e prepara o endereço do objeto.
- `00498283`: `call [edx+00000738h]`.
- Imediatamente antes da chamada são empilhados endereços de temporários Variant/Date (`var_C4` e `var_CC`), cujos valores foram preparados no bloco anterior.
- O callgraph registra a aresta `004975C0 → 0049BB10`, callsite `00498283`, tipo `me_slot`, slot `00000738`, bytes `FF9238070000`, base `callsite_signature_correlated_base`.

Isto confirma o deslocamento e o destino correlacionado no grafo; não identifica por si só IID, tipo concreto do receptor, DISPID ou assinatura VB6 de alto nível.

## Cruzamento com MethodLinks

`FORM_METHODLINKS_V4.csv` possui registro:

- Form: `frmProgramacao`
- Slot: `00000738`
- Destino nativo: `0049BB10`
- Nome lógico: `Abre_rsGrid`
- Classe: `native_jmp`

O mapa de 142 VAs também registra `0049BB10` como `Proc_10_16_49BB10`, nome lógico `Abre_rsGrid`, fonte `basProgramacaoEstadoRecuperado.bas`.

**Conclusão controlada:** a identidade do destino `0049BB10` como rotina lógica `Abre_rsGrid` é corroborada por duas fontes de inventário independentes (callgraph e MethodLinks). O nome do membro COM correspondente ao slot +738h e o receptor concreto continuam sem prova suficiente. Não promover o slot a uma propriedade/método COM nomeado.

## Evidência interna de Abre_rsGrid

A listagem de `frmProgramacao.frm` contém duas chamadas diretas de `0049BB10` para `004AE990`:

| Callsite | VA destino | Preparação visível |
|---|---|---|
| `0049BEA8` | `004AE990` | endereço de `var_F0` empilhado; resultado movido para `var_38`; Variant apagado em seguida |
| `0049BF25` | `004AE990` | endereço de `var_F4` empilhado; resultado movido para `var_48`; Variant apagado em seguida |

No segundo bloco, logo após a chamada, aparecem os literais `Select * From Programacao ` e `Where Data >= `. AUD-749 já identificou também `Select Top 0 * From Programacao`, `Data <= ` e `Order By Data` no mesmo procedimento.

A evidência sustenta que `Abre_rsGrid` constrói strings/valores usados na montagem de SELECTs e inicialização da grade. Ela não comprova, isoladamente, a execução do SQL nem a identidade do objeto que executaria o comando.

## Matriz de confiança

| Afirmação | Status |
|---|---|
| Callsite `00498283` usa deslocamento +738h | Confirmado estaticamente por bytes e listagem |
| Callgraph correlaciona o destino a `0049BB10` | Confirmado no grafo extraído |
| MethodLinks nomeia o destino `0049BB10` como `Abre_rsGrid` | Corroborado pelo manifesto V4 e mapa de VAs |
| +738h é membro COM com nome semântico `Abre_rsGrid` | Não confirmado |
| Receptor concreto da chamada | Não confirmado |
| Argumentos representam datas de início/fim | Plausível pelo preparo Variant/Date, requer rastreamento de def-use |
| SELECT foi efetivamente executado | Não confirmado; nenhum SQL executado |

## Próximas ações

1. Rastrear def-use de `var_C4` e `var_CC` até suas origens em `Form_Load`, identificando valores e coerções sem inferir o contrato do slot.
2. Correlacionar o receptor `arg_8` com a origem do objeto e com o descriptor/MethodLinks, mantendo o nome do membro COM em aberto.
3. Decompor os dois argumentos Variant de `004AE990` nos callsites `0049BEA8` e `0049BF25`.
4. Separar montagem de SQL, abertura de recordset e atualização de grade em `Abre_rsGrid`; não executar comandos nem acessar banco.
5. Manter `Abre_rsGrid` como nome lógico do destino, não como nome confirmado do slot COM.

## Salvaguardas

Somente leitura de exports, CSVs e mapas textuais. Nenhum binário, DLL, OCX, typelib, COM ou aplicação foi carregado/executado. Nenhum banco foi acessado e nenhum SQL foi executado. Nenhuma fonte original foi alterada.
