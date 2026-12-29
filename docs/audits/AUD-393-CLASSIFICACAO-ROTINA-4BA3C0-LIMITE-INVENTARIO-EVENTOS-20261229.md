# AUD-393 — Classificação da rotina 0x004BA3C0 e limite do inventário de eventos

**Data:** 2026-12-29  
**Escopo:** correlacionar a rotina que contém a guarda de reinício com o inventário de procedimentos do formulário, sem inferir a origem ou semântica de `arg_C`.

## Fontes examinadas

- `Sorteio/decompile/Sorteio.txt`, inventário de objetos/procedimentos no branch de auditoria.
- `original/Loto/Decompiler/Sorteio/frmSorteioRandomico.frm`, dump desassemblado consultado localmente nas etapas anteriores.
- `docs/audits/AUD-392-REAVALIACAO-GUARDA-REINICIO-PROVENIENCIA-ARGC-20261229.md`.

## Evidência do inventário

O bloco `Object: frmSorteioRandomico` lista primeiro handlers nomeados, entre eles:

- `tmrSorteio_Timer` — `0x004B9E10`;
- `tmrIniSorteio_Timer` — `0x004B8C80`;
- `cmdCancelar_UnknownEvent_9` — `0x004B0420`;
- `cmdPlay_UnknownEvent_9` — `0x004B2610`;
- `cmdConfRodada_UnknownEvent_9` — `0x004B12A0`.

Depois dessa lista, o inventário relaciona rotinas como membros públicos, incluindo:

- `Proc_15_18_4B0730` — `0x004B0730`;
- `Proc_15_19_4BA3C0` — `0x004BA3C0`;
- `Proc_15_20_4BC830` — `0x004BC830`.

Isso permite classificar `Proc_15_19_4BA3C0` como uma rotina pública listada no objeto do formulário, distinta dos handlers com nomes de evento apresentados no mesmo inventário. O inventário, por si só, não demonstra como essa rotina é invocada.

## Busca de referências

A busca literal por `004BA3C0` no diretório decompilado `original/Loto/Decompiler/Sorteio`, filtrada para `.frm` e `.bas`, retornou somente a declaração da rotina em `frmSorteioRandomico.frm`.

A busca no repositório também encontrou a entrada no inventário `Sorteio/decompile/Sorteio.txt`, mas não revelou um callsite ou um registro de evento que a associe a um controle específico.

**Limite negativo:** ausência de referência textual direta não exclui despacho indireto, tabela de eventos, ponteiro de método, metadados binários ou invocação por outro mecanismo do runtime VB6. Portanto, não é prova de que a rotina não seja alcançada.

## Relação com a guarda de reinício

AUD-392 já documentou que, em `0x004BBF23–0x004BBF2B`, `arg_C` é desreferenciado como inteiro signed de 16 bits e testado para zero/não-zero. O caminho não-zero pode chamar o binder de `dbo.sp_RestartaVendaRodada`; o caminho zero suprime essa chamada observada.

A classificação da rotina como membro público do formulário não revela quem fornece o argumento ByRef. Não há base para rotular `arg_C` como confirmação, autorização, estado de venda ou resultado de diálogo.

## Conclusão e próximo passo

A trilha estática direta foi esgotada no inventário de procedimentos e na busca textual disponível. A próxima evidência necessária é a correlação do endereço com registros originais de evento/MethodLink e com os metadados do formulário/FRX que indiquem alvo, objeto e convenção de chamada. Sem essa correlação, a proveniência de `arg_C` permanece aberta.

## Integridade

Análise estática apenas. Nenhuma execução de `Sorteio.exe` ou `MSVBVM60.DLL`; nenhum SQL executado ou banco acessado; nenhuma alteração em `main`. O relatório registra resultado negativo delimitado e não promove inferências de runtime.
