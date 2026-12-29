# AUD-409 — Proveniência direta de var_228 no handler de erro de IniciaRodada

Data: 2026-12-29  
Branch: `docs/aud-242-form-descriptor-20261228`  
Escopo: análise estática do disassembly original de `frmSorteioRandomico.frm`; sem execução do aplicativo ou runtime.

## Evidência primária

Arquivo original:
`D:\\PROJETO-AUDITORIA\\original\\Loto\\Decompiler\\Sorteio\\frmSorteioRandomico.frm`

Trecho do handler, VA `004BC566`:

| VA | Instrução | Observação |
|---|---|---|
| `004BC56D–004BC575` | prepara string `IniciaRodada` | primeiro argumento textual do guard |
| `004BC57B–004BC583` | prepara `frmSorteioRandomico` | segundo argumento textual |
| `004BC589–004BC591` | prepara os dois argumentos | endereços das strings locais |
| `004BC591` | `call 004D89D0h` | chamada direta de `Proc_16_0_4D89D0` |
| `004BC596` | `mov var_150, eax` | captura do retorno do guard |
| `004BC5AF–004BC5B5` | `mov eax,var_150; mov var_228,eax` | cópia direta do retorno para `var_228` |
| `004BC5BB–004BC5DE` | compara `var_228` com 3, 4 e 5 | seleção dos destinos do handler |

A proveniência agora é direta: **`var_228` recebe o valor de retorno de `Proc_16_0_4D89D0("IniciaRodada","frmSorteioRandomico")`**. Não é uma variável independente nem um parâmetro de origem desconhecida.

## Relação com o retorno de VBGuard

AUD-408 já havia demonstrado que `Proc_16_0_4D89D0` retorna o DWORD global `[004DC024]`, e que o formulário VBGuard grava neste global:

- resposta local 0: código 3, texto “O programa foi terminado”;
- resposta local 1: código 5, texto “O erro foi ignorado”;
- resposta local 2: código 4, texto “Foi feita uma nova tentativa”.

Com AUD-409, fica comprovado que esses códigos chegam a `var_228` por meio do retorno do guard.

## Destinos observados no chamador

- `var_228 == 3`: segue para o bloco de leitura de `Err` e tratamento local, incluindo os caminhos de `Resume(-2)` e `Resume(-1)` conforme a lógica interna.
- `var_228 == 4`: salta para `004BC758`, que prepara `Resume(-2)`.
- `var_228 == 5`: salta para `004BC769`, que prepara `Resume(-1)`.
- Outros valores: saltam para a saída comum `004BC778`.

Não se atribui semântica adicional a `Resume(-2)` ou `Resume(-1)` além da chamada observada ao helper `__vbaResume` com os respectivos argumentos. Também não se conclui que a escolha resulte em sucesso operacional ou que o erro tenha sido efetivamente corrigido.

## Conclusão e limites

A dúvida central de AUD-408 sobre a origem de `var_228` está resolvida: é a cópia do retorno da rotina VBGuard. Isso fecha o vínculo entre a escolha no formulário VBGuard, o global `004DC024`, o retorno de `Proc_16_0_4D89D0` e as comparações locais do handler de `IniciaRodada`.

A análise continua estática. Não foram executados `Sorteio.exe`, `MSVBVM60.DLL`, OCX/ActiveX, SQL ou procedures; não houve conexão ou escrita em banco. Nenhuma alteração em `main`, merge ou promoção de branch foi realizada.
