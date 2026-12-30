# AUD-655 — Análise estática de Proc_15_45_4D64C0 e atualização Dt_ProxTurno (2026-12-30)

## Fonte

- `Sorteio/decompile/Sorteio.bas`, blob `633dd994a7db6d281533b3d517be53262a5ba8e3`
- Procedimento: linhas 23443–23589
- VA de entrada: `004D64E9`
- Call sites: linha 14395 e linha 22894 (o segundo dentro de `Proc_15_40_4D1D50`).
- Análise estática, sem execução.

## Fluxo observável

1. Configura `On Error Resume Next` e chama `Proc_004A1DE0` e `Proc_15_44_4D5EC0` (linhas 23511–23536).
2. Usa `DateDiff` e comparação de Variant para decidir entre ramos (linhas 23541–23573). A unidade literal reconstruída aparece como `7`, mas não se deve atribuir semântica temporal definitiva sem validar a convenção VB6/decompilador e os operandos.
3. Em um ramo, cria array Variant temporário, chama `Proc_004AE990` e monta a string:
   - `UPDATE Rodada_Config SET Dt_ProxTurno =`
   (linha 23588, VA `004D680E`).
4. Logo após, executa uma chamada COM indireta `Unknown_VTable_Call[edx+40h]` (linha 23589, VA `004D6824`). A proximidade sugere que o texto é entregue a um objeto executor, mas o contrato do slot não foi resolvido; não afirmar que a atualização foi efetivada.
5. No outro ramo, prepara os textos `"Próx"`, `"dd/mm"`, `"hh:mm:ss"`, formata data/hora e usa slot COM `+0x54` para atualização visual (linhas 23613–23651).
6. Chama slot `+0x1C8`, atribui literal `5` a temporário e chama `Proc_004A3230` (linhas 23655–23673).
7. O caminho de erro identifica `"VerHorarioSorteio"` e `"frmSorteioRandomico"`, com referência a `lblProxSorteio.Backdrop` (linhas 23675–23721).

## Conclusões

- **Alta:** o procedimento tem um caminho de atualização da apresentação da próxima programação, com textos explícitos e referência a `lblProxSorteio`.
- **Alta:** o corpo monta textualmente uma instrução `UPDATE Rodada_Config SET Dt_ProxTurno = ...`.
- **Média:** o texto SQL é provavelmente passado ao objeto acessado pelo slot `+0x40`; a natureza do método não está comprovada.
- **Não demonstrado:** execução efetiva, filtro/escopo da atualização, transação, commit, valor final calculado, fuso/precisão da data, ou se o slot COM executa SQL ou apenas prepara/valida comando.
- **Não demonstrado:** regra temporal exata do ramo baseado em `DateDiff`.

## Correlação com outras rotinas

- `Proc_15_46_4D6DA0` (AUD-647) também prepara a exibição de próxima programação, mas os blocos não devem ser fundidos sem resolver argumentos e chamada.
- `Proc_15_40_4D1D50` chama este procedimento (linha 22894), em um caminho associado a tratamento de ganhadores/prêmios.
- `Proc_004A3230` é outro helper usado no fluxo; seu contrato ainda não foi identificado nesta auditoria.

## Implicações

Não copiar `Rodada_Config`/`Dt_ProxTurno` para schema ou DTO apenas por esta string; não criar SQL ou adapter; não executar a instrução; não ligar a rotina ao shell VB6. Antes de qualquer implementação, resolver o slot `+0x40`, os argumentos e a origem do valor de data.

## Segurança

Nenhum SQL ou stored procedure executado; nenhum banco/conexão acessado; nenhum executável/DLL/OCX/ActiveX/typelib carregado; nenhuma alteração de Registry; nenhum build/teste dinâmico alegado.
