# Rastreamento de callers dos binders ADO — 2026-12-24

## Escopo

Leitura estática de referências cruzadas e trechos do export decompilado de `frmSorteioRandomico.frm`. Nenhuma execução do aplicativo ou chamada SQL foi realizada.

## VA 004A11E0

- Caller identificado: `Proc_15_19_4BA3C0` em `frmSorteioRandomico.frm`.
- A chamada ocorre em `004BABF2`.
- Antes da chamada, o caller coloca no stack endereços derivados de `arg_8 + 0x44` e `arg_8 + 0x64`.
- A sequência de pushes foi observada, mas ainda não permite atribuir com segurança nomes/semântica aos dois argumentos nem confirmar sua correspondência com os parâmetros ADO `Cd_Rodada` e `Dt_IniSorteio`.
- Após o retorno, o caller segue para o bloco `004BABF7`, atualiza um campo do objeto e invoca `004AC310`.

## VA 004A1DE0

- Caller de interface identificado: `tmrHora_Timer` em `frmSorteioRandomico.frm`.
- A chamada ocorre em `004B7D61`; em seguida, o valor de ponto flutuante retornado é armazenado no global `004DC284`.
- Outras chamadas estão registradas em `004B86E8`, `004D33FA`, `004D3444`, `004D651B` e `004D666F`.
- A leitura do SQL recuperado anteriormente identifica `Select getDate() as Dt_Atual`; isso sustenta a interpretação de consulta de data do servidor, mas não define todos os usos do valor em cada caller.

## Consequências para a reconstrução

1. Os callers confirmam que os procedimentos são utilizados pelo fluxo de `frmSorteioRandomico`.
2. A chamada de `004A11E0` recebe dois endereços derivados do objeto `arg_8`; a associação exata dos campos e seus tipos precisa de rastreamento de origem/destino adicional.
3. A chamada de `004A1DE0` retorna valor numérico consumido pelo caller e armazenado em variável global de estado temporal.
4. Não alterar os módulos vazios nem integrar adaptadores até resolver a proveniência de módulo e confirmar assinaturas, ByRef/ByVal, lifetime do cache e tratamento de erro.
5. Os testes continuam em harness/mock; sem conexão ao banco original.

## Gate

- Caller de `004A11E0`: identificado; assinatura semântica **parcial**.
- Caller de `004A1DE0`: identificado; consumidor do retorno **parcialmente rastreado**.
- Atribuição dos módulos VB6 originais: **inconclusiva**.
- Build VB6: **BLOCKED** pela classe COM Data Environment ausente.
