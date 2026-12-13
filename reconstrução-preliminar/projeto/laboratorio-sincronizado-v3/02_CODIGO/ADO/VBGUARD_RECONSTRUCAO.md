# VBGuard — decisor comum de erros

Fontes: [modVBGuard.bas](../../../02_CODIGO_RECUPERADO/modVBGuard.bas), blob 1499290c8f23caf28a52dd247a9e64f4748b3ef7; [frmVBGuard.frm](../../../02_CODIGO_RECUPERADO/frmVBGuard.frm), blob 38554154dc710dffdeb9489585ce55276a343ea4; PE Sorteio.exe blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49.

## Função 004D89D0 (modVBGuard)
- O corpo nativo ocupa 004D89D0..004D9572 (RET 8; 2979 bytes); próxima entrada 004D9580. Não é rotina ausente: o export estava em outro módulo.
- 004D8A4C lê Err.Number; 004D8ABA lê Err.Description (IID _ErrObject, slot +2C). Monta relatório com número/descrição, controle interno, aplicação/rotina, procedimento (arg_8 e arg_C são referências a Strings), Erl e data/hora.
- 004D8EE2 configura OnError(-1) antes de anexar usuário do sistema; 004D8F55 configura OnError(0). 004D8F94 chama 004D9580 (GetComputerName em 004D9627); 004D9018 chama 004D96F0 para pesquisar o código do módulo, usando o literal MODULO.
- 004D9256, 004D930C e 004D9435 chamam a instância padrão do frmVBGuard, global 004DC298. Os slots +6F8, +6FC e +2B0 são compatíveis com SetProgrammerData, ErrDetails e Show modal; a ligação dos dois primeiros aos membros nomeados é candidata, pendente tabela vtable. A chamada Show recebe Variant I2=1 e Variant Missing.
- 004D9483 lê o Long global 004DC024 para o retorno; não retorna diretamente o valor de MsgBox.

## cmdAcao_Click 004DA630 (frmVBGuard)
| Index | Caption do designer | Escrita | Retorno |
|---:|---|---|---:|
| 0 | Sair do Sistema | 004DA6AA | 3 |
| 1 | Ignorar e Continuar | 004DA699 | 5 |
| 2 | Tentar Novamente | 004DA688 | 4 |

Bytes do PE nas três escritas: C7 05 24 C0 4D 00 04/05/03 00 00 00. O fluxo monta uma mensagem de ação, chama +704 em 004DA6C9 e descarrega o formulário via VBGlobal +10 em 004DA702 (correlação de assinatura). O comportamento para índice desconhecido não altera o global; o adaptador preserva o valor anterior. Não inferir encerramento imediato do processo: os callers podem reemitir Err.Number. Para o binder sp_SORTEIO, retorno 3 -> Err.Raise 004A10CA, 4 -> __vbaResume(-2) 004A1144, 5 -> __vbaResume(-1) 004A1155. As captions confirmam a intenção do usuário, mas a posição exata de retomada depende do runtime VB6 e do estado de erro.

O módulo basVBGuardRecuperado.bas é um modelo offline da seleção e do despacho, não implementa a interface gráfica, coleta de dados pessoais, envio de email, impressão, nem retomada real. Os dados de contato estáticos do binário não são reproduzidos. Sem compilação VB6 ou execução em produção.


## Revisão de todos os binders

[ADO_VBGUARD_RESUME_XREF.csv](../../03_CONTRATOS/ADO_VBGUARD_RESUME_XREF.csv) registra os 16 destinos nativos 004D89D0 e 32 argumentos imediatos -2/-1 conferidos no PE. [Bancada atual](../../06_EQUIVALENCIA/REVISAO_ADO_VBGUARD_DSX_142.md) inclui teste de reemissão de código e contratos, não retomada real. A classificação 004D89D0/004DA630 é parcial no manifesto expandido.


## Evidência adicional do DLL distribuído

[RUNTIME_VARIANT_RESUME.md](RUNTIME_VARIANT_RESUME.md): __vbaResume(-2) seleciona entrada atual (660E4082); -1 seleciona próxima (660E4057). A semântica estática corrobora Resume/Resume Next; o destino efetivo no binder e comportamento em runtime não foram testados.
