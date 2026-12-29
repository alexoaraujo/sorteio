# AUD-389 — Distinção entre confirmação de interrupção e guarda do reinício

**Data:** 2026-12-29  
**Escopo:** análise estática do dump VB6 `frmSorteioRandomico.frm`; sem execução do binário, runtime ou SQL.

## Objetivo

Evitar atribuir incorretamente ao argumento `arg_C` do callsite de `sp_RestartaVendaRodada` a semântica de confirmação de usuário. Foram comparados o trecho de reinício e uma rotina independente que efetivamente constrói uma mensagem de confirmação de interrupção.

## Evidência A — rotina de confirmação de interrupção

Na rotina `Proc_15_18_4B0730` (VA inicial `0x004B0730`):

- `0x004B078B–0x004B079A`: passa `arg_C` a `rtcIsMissing` e testa o retorno.
- Quando o argumento está ausente, `0x004B07A3–0x004B07C0` constrói o valor Variant Booleano `True` (tipo `0x0B`, valor `0xFFFFFFFF`) para o argumento.
- `0x004B07CD–0x004B07E8`: resolve o argumento Variant e testa sua condição booleana.
- `0x004B0811`: prepara o título `"Sorteio Randômico"`.
- `0x004B0834`: prepara a mensagem `"Confirma Interrupção da rodada ?"`.
- `0x004B0857–0x004B087C`: chama `rtcMsgBox` e compara o retorno com `6` (valor de resposta afirmativa no contexto da caixa de mensagem).
- `0x004B08A5–0x004B08A9`: uma resposta diferente de 6 conduz ao salto para `0x004B102C`; caso contrário, o fluxo prossegue para chamadas posteriores.

Essa rotina fornece evidência positiva de uma confirmação explícita de interrupção. Ela é independente do argumento examinado no callsite de reinício.

## Evidência B — transformação de arg_C em outra rotina

No trecho da rotina que contém `0x004BAC28`:

- `0x004BAC28`: carrega o endereço de `arg_C`.
- `0x004BAC2B`: lê um WORD de `[arg_C]`.
- `0x004BAC2E`: aplica NOT bit a bit ao WORD.
- `0x004BAC31`: grava o resultado em `var_F0`.

O trecho demonstra que ao menos um consumidor de argumento com esse nome transforma seu valor por complemento de bits. Não prova que esse argumento seja o mesmo valor/contrato usado em `0x004BBF23`, nem identifica seu significado funcional.

## Evidência C — guarda imediatamente antes de sp_RestartaVendaRodada

No trecho de `0x004BBF23–0x004BBF40`:

- `0x004BBF23`: carrega o endereço de `arg_C`.
- `0x004BBF26`: lê o conteúdo como inteiro signed de 16 bits (`movsx`).
- `0x004BBF29`: testa zero.
- `0x004BBF2B`: se zero, salta para `0x004BBF40`, sem chamar o binder.
- `0x004BBF34–0x004BBF3B`: se diferente de zero, passa `arg_8+0x70` ao binder `0x004AAF50`, identificado em AUD-388 como o binder de `sp_RestartaVendaRodada`.
- `0x004BBF40`: ambos os caminhos convergem.

A evidência disponível permite descrever a guarda como **condição signed 16-bit não-zero**. Não permite chamá-la de confirmação, autorização, flag de reinício ou resultado de diálogo.

## Conclusão e limites

1. A rotina `0x004B0730` contém confirmação explícita para interrupção.
2. A guarda de reinício em `0x004BBF23` é um teste signed de 16 bits sobre o valor apontado por `arg_C`.
3. Não há prova de identidade semântica entre esses argumentos, nem evidência suficiente para nomear o parâmetro.
4. O próximo passo é localizar o chamador do frame que contém `0x004BBF23`, recuperar a preparação do argumento e seguir o valor até sua origem. Também permanece pendente mapear os eventos/handlers externos que conduzem aos três callsites do ciclo de vida.

## Segurança e execução

Análise estática somente. `Sorteio.exe` e `MSVBVM60.DLL` não foram executados/carregados. Nenhuma conexão, procedure ou instrução SQL foi executada; nenhum dado de banco foi alterado. Não houve promoção/merge para `main`.
