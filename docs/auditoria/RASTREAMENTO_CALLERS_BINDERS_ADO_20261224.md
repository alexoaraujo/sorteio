# Rastreamento de callers e execução ADO — 2026-12-24

## Escopo

Leitura estática de referências cruzadas e trechos do export decompilado de `frmSorteioRandomico.frm`. Nenhuma execução do aplicativo foi realizada. A inspeção SQL ocorreu somente na base descartável `Sorteio_Validation_20261224`.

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

## Call site ADO de sp_Creditos

O export x86 `D:\Ghidra_Loto\Nova pasta\frmSorteioRandomico.frm` contém uma sequência de chamadas COM coerente com execução de uma stored procedure por `ADODB.Command`:

1. No bloco próximo de `004B5A0E`, o objeto armazenado em `var_128` recebe o valor `4` por chamada de propriedade; no ADO, `adCmdStoredProc=4`.
2. Em `004B5A67`, a string `sp_Creditos` é enviada ao mesmo objeto por chamada de propriedade, compatível com `CommandText`.
3. O código obtém a coleção `Parameters`, cria parâmetros e os adiciona à coleção. Os seis nomes visíveis são `Cd_Jogador`, `Qt`, `Valor`, `ID`, `Obs` e `Cd_Usuario`, correspondendo à assinatura recuperada de `dbo.sp_Creditos`.
4. Após a inclusão do parâmetro `Cd_Usuario`, em `004B640E` o código coloca `-1` na pilha e chama o método do objeto `var_128` no deslocamento de vtable `0x40`; imediatamente depois verifica o HRESULT em `004B6422`.
5. A posição da chamada — depois de `CommandText`, `CommandType` e dos seis parâmetros — é compatível com `ADODB.Command.Execute`. O argumento `-1` corresponde ao valor ADO `adCmdUnspecified` quando usado como opção opcional de execução.

A documentação ADO descreve `Command.Execute` como o método que executa o texto/comando ou procedimento armazenado especificado em `CommandText`, e documenta `adCmdStoredProc=4` e `adCmdUnspecified=-1`. Referências: Microsoft Learn, [CommandTypeEnum](https://learn.microsoft.com/en-us/office/client-developer/access/desktop-database-reference/commandtypeenum), [Execute (ADO Command)](https://learn.microsoft.com/en-us/office/vba/access/concepts/miscellaneous/execute-method-ado-command) e [Command object](https://learn.microsoft.com/en-us/office/client-developer/access/desktop-database-reference/command-object-ado).

**Conclusão graduada:** há evidência estática forte de um call site `ADODB.Command.Execute` para `sp_Creditos`, com seis parâmetros adicionados. A execução real em uma sessão do aplicativo, a entrada efetiva nesse ramo e os valores concretos passados em runtime ainda não foram observados. A biblioteca de tipos ADO não pôde ser carregada localmente para confirmar simbolicamente o nome do método a partir do deslocamento de vtable; a atribuição é sustentada pela sequência COM e pelo contrato documentado do objeto.

## Consequências para a reconstrução

1. Os callers confirmam que os procedimentos são utilizados pelo fluxo de `frmSorteioRandomico`.
2. A chamada de `004A11E0` recebe dois endereços derivados do objeto `arg_8`; a associação exata dos campos e seus tipos precisa de rastreamento de origem/destino adicional.
3. A chamada de `004A1DE0` retorna valor numérico consumido pelo caller e armazenado em variável global de estado temporal.
4. O call site `sp_Creditos` está estaticamente demonstrado; runtime e parâmetros concretos continuam pendentes.
5. Não alterar os módulos vazios nem integrar adaptadores até resolver a proveniência de módulo, assinaturas, ByRef/ByVal, lifetime do cache e tratamento de erro.
6. Os testes SQL continuam em harness isolado; sem conexão de escrita aos bancos originais.

## Gate

- Caller de `004A11E0`: identificado; assinatura semântica **parcial**.
- Caller de `004A1DE0`: identificado; consumidor do retorno **parcialmente rastreado**.
- ADO `sp_Creditos`: call site `Execute` **estaticamente forte**; runtime **não observado**.
- Atribuição dos módulos VB6 originais: **inconclusiva**.
- Build VB6: **BLOCKED** pela classe COM Data Environment ausente.
