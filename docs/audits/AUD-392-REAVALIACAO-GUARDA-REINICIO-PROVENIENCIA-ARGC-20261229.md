# AUD-392 — Reavaliação da guarda de reinício e proveniência de arg_C

**Data:** 2026-12-29  
**Escopo:** aprofundar a leitura estática do bloco em torno de `0x004BBF23`, sem atribuir semântica não demonstrada ao argumento opcional.

## Evidência direta no dump

Arquivo de origem:
`original/Loto/Decompiler/Sorteio/frmSorteioRandomico.frm`

Trecho:
- `0x004BBF1C`: grava `0x72` em `var_4`.
- `0x004BBF23`: `mov eax, arg_C`.
- `0x004BBF26`: `movsx ecx, [eax]`.
- `0x004BBF29`: `test ecx, ecx`.
- `0x004BBF2B`: se zero, salta para `0x004BBF40`.
- `0x004BBF34–0x004BBF3B`: passa `arg_8 + 0x70` ao binder `0x004AAF50`, identificado em AUD-387/AUD-388 como chamada ADO para `dbo.sp_RestartaVendaRodada`.
- `0x004BBF40`: prossegue no fluxo comum.
- `0x004BBF47–0x004BBF52`: chamada COM indireta pelo slot `+0x7C8`.

## O que o código permite afirmar

1. `arg_C` é tratado como endereço de um valor de 16 bits com extensão de sinal (`movsx`).
2. O valor é usado como guarda booleana por teste de zero/não-zero.
3. Zero suprime a chamada observada a `sp_RestartaVendaRodada`; não-zero permite que a chamada seja alcançada.
4. O identificador de rodada continua vindo de `arg_8 + 0x70`, e não de `arg_C`.
5. O bloco seguinte contém uma chamada COM indireta em slot `+0x7C8`, cuja interface e semântica permanecem desconhecidas.

## Contexto imediatamente anterior

O trecho imediatamente anterior contém chamadas COM indiretas através dos slots `+0x394`, `+0x7C` e `+0x8C`, com verificações HRESULT e limpeza de objeto. Não há contrato independente que permita nomear os membros ou associá-los à origem de `arg_C`.

## Limite da investigação

A leitura do callsite confirma a representação e o efeito de controle de fluxo de `arg_C`, mas não identifica quem o inicializa nem qual condição de negócio ele representa. Portanto, não o rotulamos como confirmação, autorização, estado de venda ou resultado de diálogo.

A origem precisa ser estabelecida pela cadeia de chamadores e pelo contrato do evento/handler que fornece o argumento ByRef. O slot `+0x7C8` também permanece sem identificação. Nenhuma mudança de regra foi introduzida nos adaptadores.

## Próximo passo

Prosseguir com a recuperação da entrada/chamador da rotina que contém `0x004BBF23`, correlacionando a assinatura do evento e os callsites que constroem o segundo argumento. Se a cadeia de chamadores não estiver presente no dump atual, registrar a lacuna e buscar evidência no metadata/typelib exportado, sem executar o EXE.

## Segurança e integridade

Análise estática do dump. Nenhuma execução do `Sorteio.exe` ou da `MSVBVM60.DLL`; nenhuma conexão ou execução SQL; nenhum acesso de escrita ao banco. Nenhuma promoção/merge para `main`.
