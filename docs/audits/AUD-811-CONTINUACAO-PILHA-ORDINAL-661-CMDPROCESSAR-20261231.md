# AUD-811 — Continuação do fluxo após ordinal IAT 661 em cmdProcessar — 2026-12-31

## Objetivo

Refinar a proveniência física da pilha no bloco imediatamente posterior a __vbaR8Var em cmdProcessar, sem atribuir um nome ao ordinal 661 nem inferir a semântica dos operandos.

## Proveniência

- Repositório: alexoaraujo/sorteio.
- Branch de evidência: audit/dbbingo-origem-2004-20261215.
- Arquivo: decompiler/15_SORTEIO_EXE/01_DESMONTAGEM/PE_MAP_A_3.txt.
- Git blob SHA-1: 9ba3bf684baa6ad6703d36af49556887785a3179.
- Arquivo lido integralmente via conteúdo textual; trecho em torno de 00496320.
- Executável de referência: SHA-256 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3.
- Nenhum binário foi executado ou carregado.

## 1. Sequência estática observada

```asm
00496320  lea edx, [ebp-0xCC]
00496326  push edx
00496327  lea eax, [ebp-0x58]
0049632A  push eax
0049632B  call [004012D4] ; __vbaR8Var
00496331  sub esp, 8
00496334  fstp qword ptr [esp]
00496337  push 0x0041D2BC
0049633C  lea ecx, [ebp-0x68]
0049633F  push ecx
00496340  call [004010A0] ; ordinal 661
00496346  lea edx, [ebp-0x68]
00496349  push edx
0049634A  call [00401278] ; __vbaDateVar
00496350  fstp qword ptr [ebp-0x38]
00496353  lea ecx, [ebp-0x44]
00496356  call [004013AC]
0049635C  lea eax, [ebp-0x68]
0049635F  push eax
00496360  lea ecx, [ebp-0x58]
00496363  push ecx
00496364  push 2
00496366  call [0040104C]
0049636C  add esp, 0x0C
```

## 2. Proveniência física após R8Var

Conforme AUD-810, o dispatcher __vbaR8Var lê o primeiro argumento em [ebp+8] e termina pelo epílogo comum ret 4. No callsite acima, esse argumento é o ponteiro para [ebp-0x58]. O DWORD empilhado anteriormente com lea edx,[ebp-0xCC] permanece como item residual após o retorno.

Depois, o chamador reserva oito bytes e grava o resultado x87 de R8Var em [esp]. Em seguida, empilha a constante 0x0041D2BC e o endereço de [ebp-0x68], antes da chamada IAT 004010A0.

Imediatamente antes de 00496340, os argumentos físicos no topo da pilha são:

| Posição relativa ao ESP na entrada do callee | Origem |
|---|---|
| [esp+4] | endereço de [ebp-0x68] |
| [esp+8] | constante 0x0041D2BC |
| [esp+0xC..0x13] | qword Double produzido por fstp [esp] |
| [esp+0x14] | ponteiro residual [ebp-0xCC] |

A pilha contém também, em posição mais alta, o qword gravado pelo fstp imediatamente anterior. Assim, o ponteiro residual de R8Var é fisicamente o quarto argumento da chamada ordinal 661. A chamada tem quatro argumentos físicos: destino [ebp-0x68], constante/ponteiro de intervalo 0x0041D2BC, qword Double produzido por fstp e ponteiro de data [ebp-0xCC].

## 3. Continuação e limpeza

- Após 00496340, o código empilha [ebp-0x68] e chama 00401278, já resolvido em AUD-810 como __vbaDateVar.
- O resultado x87 dessa chamada é armazenado em [ebp-0x38] por fstp qword ptr [ebp-0x38].
- O chamador não contém uma instrução explícita add esp, imm entre a chamada ordinal 661 e a chamada __vbaDateVar. A convenção exata de limpeza da ordinal 661 continua sem prova; não deduzir ret 0x0C apenas pela sequência.
- Mais adiante, a chamada 004013AC é feita sem argumento explícito empilhado no trecho; o seu contrato não foi identificado nesta auditoria.
- A chamada em 00496366 recebe três DWORDs empilhados e é seguida por add esp,0x0C, evidenciando limpeza pelo chamador nesse ponto específico. Não atribuir esse comportamento à ordinal 661.

## 4. Estado da resolução do ordinal

A IAT do executável identifica 004010A0 como importação ordinal 661, sem nome no inventário PE disponível (AUD-810). A auditoria AUD-804 confirma que a DLL runtime possui export directory e que outros imports foram correlacionados aos seus nomes/ordinais, mas não resolve este slot específico.

**Status:** confirmado por AUD-812 diretamente na export directory da DLL 6.00.9782 do projeto: ordinal 661 = rtcDateAdd, RVA 0x0D211A, VA 0x660D211A. O entrypoint termina em ret 0x14, removendo 20 bytes de argumentos.

Não usar o endereço 0x660D9962 como nome/rotina do slot: AUD-804 identifica esse endereço como o export __vbaVarCmpEq, mas ele não corresponde ao IAT 004010A0.

## 5. Conclusão

AUD-811 confirma que o ponteiro residual deixado após __vbaR8Var ocupa a quarta posição física de argumento da chamada IAT ordinal 661. A disposição dos quatro argumentos corresponde fortemente à forma de chamada de rtcDateAdd (resultado, intervalo, Double, data), embora a identidade ainda aguarde validação direta na export directory da DLL 6.00.9782. O fluxo segue para __vbaDateVar e armazena seu resultado em um qword local. Nenhuma alteração de código-fonte ou de semântica C#/Python foi feita.

## Salvaguardas

- Análise estática e textual somente.
- Nenhum EXE/DLL/OCX/TypeLib executado, carregado ou ativado.
- Nenhuma ativação COM.
- Nenhum acesso ou alteração de banco.
- Nenhuma credencial reconstruída ou exposta.
- Nenhum arquivo VB6 original alterado.
- Nenhum merge realizado.


## 6. Retificação de pilha e candidato rtcDateAdd

A reserva sub esp,8 / fstp qword ptr [esp] faz parte da lista de argumentos da chamada ordinal 661 e deve ser contada como argumento de 8 bytes. Na entrada do callee: [esp+4] é o destino [ebp-0x68]; [esp+8] é o endereço/constante 0x0041D2BC; [esp+0xC..0x13] é o Double; [esp+0x14] é o ponteiro residual [ebp-0xCC]. Portanto, o residual é o quarto argumento.

A ordem e os tipos físicos são compatíveis com rtcDateAdd: ponteiro de resultado, intervalo, Double, data. Catálogos públicos identificam ordinal 661 como rtcDateAdd e descrevem DateAdd(string, Double, date). Referências: https://docs.rs/visualbasic/latest/src/visualbasic/vb/exports.rs.html ; https://hvoidcode.wordpress.com/2016/02/06/vb-function-description-for-reversing/ ; https://www.dllview.com/detail/25759/msvbvm60dll/ . A hipótese é forte, mas não substitui a leitura direta da export directory da DLL exata do projeto (SHA-256 3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e, versão 6.00.9782).

## 7. Resultado definitivo da resolução

AUD-812 analisou diretamente a export directory da DLL do projeto (SHA-256 3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e) e confirmou ordinal 661 = rtcDateAdd, RVA 0x0D211A, VA 0x660D211A. O corpo termina em ret 0x14. O qword Double ocupa [ebp+0x10..0x17] e o ponteiro residual [ebp-0xCC] ocupa [ebp+0x18], confirmando o quarto argumento. A resolução está registrada no CSV IAT contratual. A semântica completa permanece limitada ao que foi demonstrado estaticamente.
