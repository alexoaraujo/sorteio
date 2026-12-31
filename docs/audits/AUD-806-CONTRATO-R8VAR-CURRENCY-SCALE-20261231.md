# AUD-806 — Contrato do conversor R8Var e escala Currency — 2026-12-31

## Objetivo

Completar AUD-805 nos dois pontos que ainda estavam em aberto: o helper comum `660DF605` usado por várias entradas do dispatcher `__vbaR8Var`, e a constante de escala usada no caminho de 64 bits.

## Proveniência

- DLL: `decompiler/sorteio_original/MSVBVM60.DLL`, branch `audit/dbbingo-origem-2004-20261215`.
- Git blob SHA-1: `794c35890febf980e4d86402a72bb58d83139110`.
- Disassembly artifact: run `49289183316`, artifact `16752856066`.
- ZIP SHA-256: `20b4e31829e102b8034219799e8adfb708fb1a37f0cc228cb7c5ae26b636eab2`.
- Leitura estática do arquivo de disassembly e dos bytes PE; nenhum binário executado/carregado.

## 1. Helper 660DF605 — conversão para VT_R8

O helper recebe um ponteiro em `[ebp+8]), lê o WORD VARTYPE e remove o bit BYREF da comparação de tipo. Quando o tipo base é 5 (VT_R8):

- se o bit BYREF (0x4000) estiver presente, lê o ponteiro em `[variant+8]` e executa `fld qword ptr [ponteiro]`;
- caso contrário, executa `fld qword ptr [variant+8]`;
- retorna com `ret 4), deixando o valor no registrador de pilha x87 (ST0).

Para os demais tipos, o helper:
1. prepara um VARIANT temporário local;
2. encaminha o VARIANT de origem e o tipo de destino literal 5 para `660E09CD`;
3. encaminha o HRESULT/resultante para `660D8F49), caminho de tratamento de erro;
4. carrega o qword do temporário em ST0;
5. retorna com `ret 4).

A análise confirma a conversão do valor recebido para a representação VT_R8, com caminho direto para VT_R8 já armazenado e distinção entre valor inline e BYREF. Não foram reconstruídas todas as regras de VariantChangeType para cada subtipo nem todas as exceções de conversão.

## 2. Correspondência com a tabela R8Var

A tabela de AUD-805 associa os tipos 8, 9, 14, 15 e 16 ao endereço `660E46A4`, que chama `660DF605`. Portanto, esses tipos compartilham o conversor genérico descrito acima.

Os tipos 2, 3, 4, 5, 7, 11 e 17 usam caminhos diretos por instruções x87 ou carga inteira; tipo 0 carrega zero; tipos 1, 10, 12 e 13 passam por rotas de erro. A tabela completa de endereços e rotas continua em AUD-805.

## 3. Escala Currency

O endereço referenciado no caminho do tipo 6 é VA `0x6610753C), RVA `0x10753C). A leitura dos quatro bytes no PE fornece:

- bytes little-endian interpretados como DWORD: `0x461C4000`;
- interpretação IEEE-754 binary32: `10000.0`.

O caminho de conversão faz:

```asm
660E46FA  fild qword ptr [edx+8]
660E46FD  fdiv dword ptr [0x6610753C]
660E4703  jmp 0x660E46A0
```

A estrutura recebe um inteiro de 64 bits; esse valor é carregado como inteiro e dividido por 10.000 antes de permanecer em ST0. Isso é compatível com a escala fixa de Currency (VT_CY), cuja representação numérica é escalada por 10.000.

O caminho inverso adjacente usa multiplicação por 10.000 antes de conversão inteira, reforçando a função da constante como escala fixa. Não se atribui aqui arredondamento universal: as instruções de arredondamento e exceção variam por caminho e devem ser avaliadas individualmente.

## 4. Consequências para a reconstrução

- A representação de saída de `__vbaR8Var` é valor x87 ST0, não um VARIANT de saída.
- O wrapper recebe um ponteiro para a estrutura VARIANT e limpa quatro bytes de argumento.
- O caminho VT_R8 distingue BYREF de valor inline.
- Currency usa inteiro de 64 bits dividido por 10.000.
- Subtipos adicionais usam conversão genérica para tipo 5, com propagação de erro.

Ainda não se deve traduzir isso para casts simples de C# ou Python sem implementar e testar as condições BYREF, Null/Error e exceções correspondentes.

## 5. Impacto em C# e Python

Nenhuma alteração de semântica foi aplicada nesta etapa. O próximo passo deve construir testes sintéticos para as rotas comprovadas e separar:
- carregamento direto de VT_R8 e VT_R8|BYREF;
- VT_CY com escala 10.000;
- tipos inteiros e ponto flutuante com conversão direta;
- tipos encaminhados ao helper de conversão;
- tipos encaminhados ao caminho de erro.

Os testes devem verificar apenas comportamentos já sustentados pelo disassembly e não simular regras não resolvidas do runtime.

## Salvaguardas

- Nenhum EXE, DLL, OCX ou TypeLib foi executado ou carregado.
- Nenhuma ativação COM foi realizada.
- Nenhum banco foi acessado ou alterado.
- Nenhuma credencial foi consultada.
- Nenhum código-fonte VB6 original foi alterado.
- Nenhum merge foi realizado.

## Conclusão

AUD-806 fecha a conversão numérica de R8Var no nível estrutural: o helper `660DF605` retorna Double em ST0, lê VT_R8 diretamente com suporte BYREF e converte outros tipos para VT_R8 via rotina auxiliar; o tipo 6 divide seu inteiro de 64 bits por 10.000. A reconstrução semântica de todas as exceções ainda depende de rastrear o helper de conversão e o tratamento de erros.


## Aditivo AUD-807 — identificação do conversor OLEAUT32

A desmontagem completa de `660E09CD` mostra que seu caminho geral termina numa chamada indireta por `[0x66001A58]`. O inventário de imports da própria MSVBVM60.DLL identifica IAT RVA `0x1A58` como `OLEAUT32!VariantChangeTypeEx` (IAT VA `0x66001A58`). Portanto, o helper usa VariantChangeTypeEx no caminho de conversão genérica. O número e a interpretação dos argumentos dessa chamada ainda precisam ser reconciliados com a assinatura documentada; esta auditoria não atribui LCID/flags por suposição.

No ramo especial de BSTR, `660E09CD` chama o ponteiro global `[0x6610EE20]`, resolvido na inicialização por GetProcAddress como `OLEAUT32!VarBstrCmp`. O código também usa `VariantClear` pelo IAT `0x660019E0` (RVA `0x19E0`) para limpar temporários. Assim, VarBstrCmp é apenas um ramo especial; a conversão genérica é VariantChangeTypeEx.
