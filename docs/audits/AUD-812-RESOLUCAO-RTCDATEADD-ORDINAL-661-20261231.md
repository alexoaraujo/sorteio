# AUD-812 — Resolução direta do import ordinal 661 como rtcDateAdd — 2026-12-31

## Objetivo

Resolver o slot IAT 004010A0 do executável Sorteio.exe diretamente contra a export directory da cópia MSVBVM60.DLL preservada no repositório e correlacionar o ABI com o callsite 00496340.

## 1. Binários e integridade

- Repositório: alexoaraujo/sorteio.
- Branch de trabalho: reconstruction/vb6-source-parser-20261230.
- DLL: Sorteio/MSVBVM60.DLL (cópia preservada do runtime VB6).
- Tamanho: 1.386.496 bytes.
- Git blob SHA-1: 794c35890febf980e4d86402a72bb58d83139110.
- SHA-256: 3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e.
- Versão registrada no inventário AUD-375: 6.00.9782.
- ImageBase: 0x66000000.
- Export Directory RVA: 0x23000; Base ordinal: 100; NumberOfFunctions: 1911; NumberOfNames: 635.
- Executável: Sorteio/Sorteio.exe; SHA-256 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3; Git blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49.
- A DLL foi lida como bytes e seus cabeçalhos/arrays PE foram analisados estaticamente. Nenhum binário foi executado, carregado ou ativado.

## 2. Resolução ordinal → export

A leitura dos arrays AddressOfFunctions, AddressOfNames e AddressOfNameOrdinals da export directory resultou em:

| Campo | Valor |
|---|---|
| Ordinal importado | 661 |
| Nome exportado | rtcDateAdd |
| Export RVA | 0x0D211A |
| Runtime VA | 0x660D211A |
| Forwarder | Não; RVA fora do intervalo da export directory |

O ordinal-base 100 implica índice de função 561 (661 - 100). O slot de função nesse índice aponta para RVA 0x0D211A. A tabela de nomes associa o mesmo índice ordinal ao nome rtcDateAdd. Portanto, a resolução não depende de catálogo externo ou semelhança de assinatura: está confirmada diretamente na DLL exata do projeto.

A IAT do executável 004010A0 importa MSVBVM60.DLL por ordinal 661 (AUD-810). Logo, a ligação completa é 004010A0 → ordinal 661 → rtcDateAdd → 0x660D211A.

## 3. ABI observado no entrypoint

Trecho inicial da desmontagem estática da versão identificada acima:

```asm
660D211A  push ebp
660D211B  mov ebp, esp
660D211D  sub esp, 0x44
660D2120  fld qword ptr [ebp+0x10]
...
660D2144  push dword ptr [ebp+0x18]
...
660D214F  fstp qword ptr [ebp+0x10]
...
660D2181  push dword ptr [ebp+0x0C]
...
660D231B  mov eax, [ebp+8]
...
660D2329  leave
660D232A  ret 0x14
```

O epílogo ret 0x14 confirma que o callee remove 20 bytes de argumentos. A leitura de [ebp+0x10] como qword demonstra argumento de 8 bytes nessa posição. [ebp+0x0C] e [ebp+0x18] são usados como argumentos/pointers de 4 bytes. [ebp+8] é usado como destino de saída, para o qual o corpo copia 16 bytes em quatro MOVSD no epílogo. A forma física é, portanto, 4 + 4 + 8 + 4 = 20 bytes: ponteiro de saída, argumento de intervalo, Double e ponteiro de data. O uso exato do argumento [ebp+0x18] como fonte e de [ebp+8] como destino está diretamente visível.

O corpo também executa validação/conversão de tipos e operações de calendário, incluindo divisão por 12, manipulação de mês/ano e verificações sobre componentes de data. Esta descrição permanece estrutural: não foi formalizada a semântica completa para todos os intervalos, valores fora da faixa, erros e datas especiais.

## 4. Reconciliação com o callsite do executável

Callsite em PE_MAP_A_3.txt (blob SHA-1 9ba3bf684baa6ad6703d36af49556887785a3179):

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
00496340  call [004010A0] ; ordinal 661 = rtcDateAdd
```

Na entrada de rtcDateAdd, após o push de endereço de retorno, os argumentos são:

| Posição | Valor | Correspondência estrutural |
|---|---|---|
| [ebp+8] | [ebp-0x68] | destino VARIANT de 16 bytes |
| [ebp+0x0C] | 0x0041D2BC | endereço/ponteiro do argumento de intervalo |
| [ebp+0x10..0x17] | qword gravado por fstp | Double |
| [ebp+0x18] | [ebp-0xCC] | ponteiro para argumento de data |

A ordem e largura dos argumentos coincidem exatamente com os acessos do entrypoint e com ret 0x14. O ponteiro residual deixado após ret 4 de __vbaR8Var é o quarto argumento de rtcDateAdd, e não o terceiro. O qword criado por sub esp,8 / fstp é o terceiro argumento Double.

A sequência seguinte chama __vbaDateVar com o endereço [ebp-0x68], depois de rtcDateAdd retornar. O corpo de rtcDateAdd grava uma VARIANT de 16 bytes no destino; a chamada subsequente consome/converte esse destino. Não extrapolar além do que o corpo e os wrappers demonstram.

## 5. Atualizações contratuais

- A linha IAT 004010A0 foi adicionada ao CSV DE_SORTEIO_EXE_IAT_RESOLVIDAS.csv: ordinal 661, nome rtcDateAdd, runtime VA 660D211A, status confirmed, audit AUD-812.
- AUD-810 e AUD-811 foram retificados: o ponteiro residual é o quarto argumento físico; o qword Double é o terceiro.
- O candidato anteriormente descrito passa de hipótese para **símbolo confirmado diretamente na export directory** da DLL 6.00.9782.

## 6. Limites e pendências

- A identidade do export e a ABI física de 20 bytes estão confirmadas.
- A semântica completa de todos os argumentos de intervalo e todos os caminhos de erro ainda requer rastreamento mais detalhado.
- Não implementar comportamento C#/Python além do que estiver comprovado e coberto por testes.
- Não extrapolar RVA/VA para outras versões de MSVBVM60.DLL.

## Salvaguardas

- Análise estática somente; nenhum EXE/DLL/OCX/TypeLib executado, carregado ou ativado.
- Nenhuma ativação COM.
- Nenhum banco acessado ou alterado.
- Nenhuma credencial reconstruída ou exposta.
- Nenhum arquivo VB6 original alterado.
- Nenhum merge realizado.
