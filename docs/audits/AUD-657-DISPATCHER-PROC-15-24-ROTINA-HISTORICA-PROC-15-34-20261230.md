# AUD-657 — Dispatcher de cálculo e identificação de rotina histórica (2026-12-30)

## Fonte

- `Sorteio/decompile/Sorteio.bas`, blob `633dd994a7db6d281533b3d517be53262a5ba8e3`
- Dispatcher: `Proc_15_24_4C1220`, linhas 18731–18815, VA `004C1249`
- Helpers ativos no dispatcher: `Proc_15_29_4C4800` e `Proc_15_33_4CA3A0`
- Helper adicional: `Proc_15_34_4CBB30`, linhas 21343–21717
- Análise estática somente.

## Fluxo do dispatcher

1. Configura `On Error Resume Next`.
2. Testa o temporário decompilado `var_D8`:
   - se `var_D8 = 0`, segue para o grupo de chamadas a `Proc_15_29_4C4800`;
   - se `var_D8 > 0`, segue para o grupo de chamadas a `Proc_15_33_4CA3A0`;
   - o caminho negativo também segue para a saída comum sem chamar esses helpers.
3. Dentro de cada grupo, compara o temporário `var_30` com a constante `&H8003`; os dois ramos de cada comparação chamam o mesmo helper correspondente.
4. Trata erros com contexto lexical `CalcValores` / `frmSorteioRandomico`.

## O que a seleção prova — e o que não prova

- **Alta:** este dispatcher escolhe entre dois helpers de cálculo com base no valor de `var_D8`: zero chama `Proc_15_29_4C4800`; positivo chama `Proc_15_33_4CA3A0`; negativo não chama esses helpers.
- **Alta:** a comparação `var_30 = &H8003` não altera a escolha do helper dentro de cada ramo, pois ambos os lados chamam o mesmo procedimento.
- **Não demonstrado:** o nome semântico, tipo, unidade, origem ou regra de negócio de `var_D8` e `var_30`. Não converter os sinais em “sem IR”, “prêmio garantido”, modo de rodada ou configuração sem evidência adicional.
- **Não demonstrado:** se o caminho negativo é válido, excepcional ou um estado transitório.

## Rotina Proc_15_34_4CBB30

- O procedimento monta a mesma família de consulta com subconsulta `Qt_Cartelas * Vl_Cartela`, fonte `Rodada_Config`, e atualiza textualmente `Vl_Linha`, `Vl_Bingo`, `Vl_Acumulado` em `Rodadas`.
- Seu tratamento de erro contém o nome `CalcValoresPremioGarantidoSemIR_ate_26122001`.
- A busca integral da listagem principal encontrou a definição, mas não encontrou call site nomeado para `Proc_15_34_4CBB30`.
- Em contraste, `Proc_15_33_4CA3A0` é chamado diretamente pelo dispatcher `Proc_15_24_4C1220` e usa rótulo sem sufixo histórico.
- **Interpretação:** `Proc_15_34_4CBB30` aparenta ser uma rotina histórica/retida no binário, não demonstrada como parte do caminho ativo do dispatcher. Ausência de call site na listagem não prova que nunca seja invocada por reflexão/COM ou código externo, portanto manter a classificação como “sem chamador direto encontrado”.

## Consequências

1. Manter separados os dois caminhos efetivamente selecionados pelo dispatcher e o helper histórico.
2. Não substituir `Proc_15_33_4CA3A0` por `Proc_15_34_4CBB30`, nem apagar o helper histórico da documentação.
3. Não mapear `var_D8` ou `var_30` a opções de usuário/flags até encontrar fonte independente.
4. Não portar fórmulas para C#/Python ainda: os slots COM executores, os cálculos completos, arredondamentos e transações não foram resolvidos.
5. Nenhum UPDATE foi executado.

## Segurança

Nenhum SQL/procedure/conexão/banco foi executado/acessado; nenhum executável/DLL/OCX/ActiveX/typelib carregado; nenhuma alteração de Registry; nenhum build ou teste dinâmico alegado.

## Aditivo — único call site direto encontrado

A busca integral por `Proc_15_24_4C1220` na listagem principal encontrou um único chamador direto: `Proc_15_23_4BF5E0`, linha 18290, com chamada decompilada `Proc_15_24_4C1220(Me, 00000001h, edi, esi)`. A rotina chamadora executa a chamada dentro de seu fluxo de atualização da interface. Isso reforça que o dispatcher é alcançado pelo caminho de `Proc_15_23_4BF5E0`, mas não resolve qual argumento formal corresponde ao temporário `var_D8`, nem prova que o literal 1 seja o valor testado no dispatcher. A assinatura reconstruída é incompleta e a chamada contém temporários de registradores/argumentos do decompilador.
