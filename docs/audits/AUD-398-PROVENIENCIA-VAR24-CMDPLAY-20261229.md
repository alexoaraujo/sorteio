# AUD-398 — Proveniência comprovada de var_24 em cmdPlay_Click

Data: 2026-12-29  
Branch: docs/aud-242-form-descriptor-20261228  
Escopo: análise estática da listagem original frmSorteioRandomico.frm, rotina cmdPlay_Click (VA 004B2610).

## Evidência primária

Arquivo analisado no staging autorizado:
D:\PROJETO-AUDITORIA\original\Loto\Decompiler\Sorteio\frmSorteioRandomico.frm

Trecho 004B2FB9:
- 004B2FB9: `jz 004B32E6`.
- O caminho de queda alcança a construção de mensagem em 004B3117–004B324F, cujo texto inclui “A rodada com sorteio previsto para”, “foi Interrompida.” e “Continuar a venda da mesma rodada ?”.
- 004B3250 chama `rtcMsgBox`; 004B3258 compara EAX com 6 (vbYes); 004B3260 grava o resultado normalizado em WORD `var_188`.
- 004B32C2–004B32CB testa `var_188`. Se não for Yes, desvia para 004B3845. Se for Yes, 004B32D4 grava WORD FFFFh em `var_24` e converge em 004B3598.

Caminho alternativo:
- O salto condicional de 004B2FB9 leva a 004B32E6.
- 004B3466–004B350C constrói a mensagem que inclui “Iniciar rodada com sorteio previsto para”.
- 004B3513 chama `rtcMsgBox`; 004B351B compara EAX com 6 (vbYes); 004B3523 grava o resultado normalizado em WORD `var_188`.
- 004B3579–004B3582 testa o resultado. Se não for Yes, desvia para 004B3845. Se for Yes, 004B358B grava WORD 0000h em `var_24` e converge em 004B3598.

Uso subsequente:
- 004B3598–004B35A2 escreve FFFFh no membro do formulário em deslocamento +3Ah.
- 004B35B6 prepara o endereço de `var_24`; 004B35C3 chama o slot de método +75Ch (MethodLink já correlacionado a IniciaRodada).
- Assim, `var_24` é um WORD ByRef passado a IniciaRodada: o caminho “continuar venda da rodada interrompida”, após Yes, passa FFFFh; o caminho “iniciar rodada”, após Yes, passa 0000h. Em ambos os caminhos, resposta diferente de Yes não alcança a chamada de IniciaRodada por esse fluxo.

## Conclusão e limites

A proveniência imediata de `var_24` está agora comprovada para os dois diálogos deste callsite. O valor não é simplesmente uma cópia crua do retorno MsgBox: o código compara o retorno com 6, normaliza para WORD e, em seguida, grava FFFFh ou 0000h conforme o ramo.

Isso permite descrever os valores como discriminador de fluxo entre os dois caminhos observados, sem atribuir significado mais amplo a outros usos de `arg_C`/WORD em outras rotinas. Não prova equivalência semântica com qualquer outro parâmetro local, nem identifica slots COM adjacentes.

## Segurança e validação

Análise estática somente. Nenhum EXE, DLL ou runtime foi executado/carregado; nenhuma conexão ou instrução SQL foi executada; nenhum banco foi acessado; nenhum arquivo em main foi alterado; nenhuma promoção/merge foi realizada.

A evidência foi obtida por leitura da listagem textual original no computador autorizado.