# AUD-807 — Conversor VARIANT, APIs OLEAUT32 e contratos de comparação — 2026-12-31

## Objetivo

Continuar AUD-806 examinando integralmente o helper `660E09CD`, o tratamento de HRESULT `660D8F49` e a chamada OLEAUT32 VarCmp utilizada pelos wrappers Eq/Ne. O conteúdo abaixo deriva da desmontagem textual `capstone.asm`/`objdump.asm` e dos inventários de imports/export da DLL. Análise estática exclusivamente.

## Proveniência

- Repositório: `alexoaraujo/sorteio`.
- Branch de evidência: `audit/dbbingo-origem-2004-20261215`.
- MSVBVM60.DLL blob SHA-1: `794c35890febf980e4d86402a72bb58d83139110`.
- DLL SHA-256 informado no inventário do artifact: `3ef32e0152cc3fa07c417e6aadf9ead83a17b5fdee73799044e1bd7564725d6e`.
- Workflow run: `49289183316`.
- Artifact ID: `16752856066`.
- ZIP SHA-256: `20b4e31829e102b8034219799e8adfb708fb1a37f0cc228cb7c5ae26b636eab2`.
- Arquivos analisados: `capstone.asm`, `objdump.asm`, `imports.csv`.
- Nenhum binário foi executado ou carregado.

## 1. __vbaR8Var → helper 660DF605 → 660E09CD

AUD-806 mostrou que `660DF605` trata diretamente VT_R8 e VT_R8|BYREF; nos demais tipos prepara um VARIANT temporário e chama `660E09CD` com tipo de destino literal 5 (VT_R8). O callsite contém os pushes:

```asm
660DF637  push ecx              ; local temporário de conversão
660DF63B  push ecx              ; local de contexto/EXCEPINFO
660DF63C  push 5                ; tipo de destino VT_R8
660DF63E  push eax              ; VARIANT de origem
660DF642  push eax              ; VARIANT temporário de destino
660DF643  call 660E09CD
```

Os comentários de papel acima são rótulos de fluxo locais; a ordem física dos cinco argumentos é confirmada pelos pushes, sem atribuir ainda o papel completo aos dois últimos locais auxiliares.

## 2. 660E09CD — conversão de tipos

### 2.1 Entrada e limpeza do destino

A rotina:
- recebe o destino em `[ebp+8]`, a origem em `[ebp+0x0c]), tipo solicitado em `[ebp+0x10]), e dois ponteiros auxiliares em `[ebp+0x14])/`[ebp+0x18]`;
- limpa oito DWORDs no buffer apontado por `[ebp+0x14]`;
- lê o VARTYPE de origem e mascara os bits de tipo com `0xBFFF`;
- trata separadamente tipos VT_DISPATCH (9), VT_ERROR (10), VT_BSTR (8) e VT_BOOL (11) em ramos especiais.

### 2.2 VT_DISPATCH e VT_ERROR

Para tipo base 9, a rotina usa o ponteiro em `[variant+8]), consulta um membro por helper `660D9076` e inspeciona o tipo retornado. O caminho contém branches de erro e conversão; não se conclui que qualquer objeto COM seja automaticamente conversível para R8.

Para tipo base 10, há rota própria de tratamento, incluindo a verificação do tipo de destino e dos campos internos do VARIANT. O comportamento exato para todos os códigos VT_ERROR permanece fora do escopo desta etapa.

### 2.3 BSTR e BOOL

O código possui tratamento dedicado para combinações de origem/destino BSTR (8) e BOOL (11):
- no ramo BSTR→BOOL, prepara string auxiliar e chama o ponteiro global `[0x6610EE20]`;
- esse ponteiro é resolvido em inicialização por GetProcAddress com o nome `VarBstrCmp`, portanto o destino é `OLEAUT32!VarBstrCmp`;
- chama também `VariantClear` pelo IAT `0x660019E0` ao limpar um temporário;
- há um ramo BOOL→BSTR que também usa VarBstrCmp e escreve o VARTYPE 11 no destino em um caminho.

A análise confirma os ramos e as APIs invocadas, mas não reconstrói todas as regras textuais/locale de comparação nem o resultado semântico de todas as strings.

### 2.4 Conversão genérica — VariantChangeTypeEx

O caminho geral termina em:

```asm
660E0BC4  push dword ptr [ebp+0x10]
660E0BC7  call 660D2A2A
660E0BCC  dec eax
660E0BCD  neg eax
660E0BCF  sbb eax,eax
660E0BD1  and al,0xf8
660E0BD3  add eax,0x0a
660E0BD6  push eax
660E0BD7  push 0x400
660E0BDC  push esi
660E0BDD  push dword ptr [ebp+8]
660E0BE0  call dword ptr [0x66001A58]
660E0BE6  mov [ebp-4],eax
```

O inventário de imports da MSVBVM60.DLL identifica IAT RVA `0x1A58` como `OLEAUT32!VariantChangeTypeEx`. O helper portanto delega a conversão genérica a essa API. Os quatro pushes explícitos são preservados acima; a reconciliação do número de argumentos e da assinatura completa permanece pendente, não sendo inferidos LCID, flags ou VARTYPE formal a partir dos valores isolados.

### 2.5 Resultado e retorno

A rotina armazena o HRESULT em local, libera temporários BSTR/VARIANT quando aplicável e retorna o código de conversão. O chamador `660DF605` passa esse HRESULT ao helper `660D8F49`, que aplica o tratamento de erro do runtime, e carrega o qword do VARIANT temporário em ST0.

## 3. 660D8F49 — tratamento de HRESULT/EXCEPINFO

A função recebe dois argumentos e termina com `ret 8`. O primeiro argumento é o HRESULT; o segundo é um ponteiro para a estrutura de erro/EXCEPINFO usada no caminho.

Comportamentos diretamente observados:

1. Se o HRESULT não é negativo, salta para o epílogo normal.
2. Se o HRESULT é `0x80020009` (DISP_E_EXCEPTION), examina a estrutura de erro recebida.
3. Quando a estrutura de erro está ausente, inicializa um buffer local de 8 DWORDs e constrói um estado substituto.
4. Examina o campo em offset `+0x1C` e pode normalizar o código `0x800A9C68) para `0x800A01B8`.
5. Converte códigos negativos por `660CBDB9`; o resultado `0x1B8` recebe tratamento especial.
6. Libera objetos auxiliares por funções internas e converte o estado em erro do domínio VB.
7. Os caminhos finais encaminham o código normalizado a `660CDDB3` e/ou o buffer a `660CDD35`.

O código não permite tratar todos os HRESULTs como equivalentes nem reduzir o helper a um simples throw. O caminho `DISP_E_EXCEPTION` preserva campos de EXCEPINFO e normaliza códigos específicos.

## 4. OLEAUT32!VarCmp — argumentos físicos

Em `66109696`, os dois ponteiros de VARIANT são recebidos em `[ebp+0x0c]` e `[ebp+0x10]`. O wrapper mascara ambos os WORDs VARTYPE com `0x7FFF`. Para o caminho em que nenhum dos tipos base é 9 (VT_DISPATCH), o código executa:

```asm
661096C0  movzx eax, word ptr [ebp+8]
661096C4  push 0x30001
661096C9  push eax
661096CA  push ecx
661096CB  push edx
661096CC  call dword ptr [0x6610EE0C]
```

O ponteiro `[0x6610EE0C]` foi resolvido por GetProcAddress como `OLEAUT32!VarCmp` (AUD-805).

A ordem física de chamada para a API é, portanto, os quatro DWORDs que no call-entry ficam em:
- primeiro argumento: `edx` (VARIANT* que veio de `[ebp+0x10]`);
- segundo argumento: `ecx` (VARIANT* que veio de `[ebp+0x0c]`);
- terceiro argumento: WORD original em `[ebp+8]`, zero-extended;
- quarto argumento: literal `0x30001`.

A sequência física está confirmada. A interpretação formal de cada argumento e os valores possíveis do terceiro argumento devem ser cruzados com os callsites antes de fixar semântica de comparação. A chamada é pulada para tipos 9, que usam tratamento separado de IDispatch/objeto.

## 5. __vbaVarCmpEq e __vbaVarCmpNe

AUD-804 já mostrou que ambos os wrappers encaminham dois ponteiros para o núcleo `66109696`, com flag literal zero, e que o núcleo usa `OLEAUT32!VarCmp` quando os tipos não são VT_DISPATCH. Eq e Ne diferem nas tabelas de WORD utilizadas nos caminhos posteriores e preservam seus próprios tratamentos de erro.

AUD-807 não traduz os códigos de retorno em operadores C# ou Python: os valores de comparação e exceções ainda precisam ser associados a todos os callsites e a todos os tipos envolvidos.

## 6. Impacto em C# e Python

Nenhuma regra semântica foi adicionada. Próximos passos necessários antes de implementar:
- reconciliar a chamada VariantChangeTypeEx com sua assinatura documentada e os argumentos implícitos/auxiliares;
- mapear o VARTYPE real dos temporários em cada callsite;
- determinar o domínio dos valores passados como LCID/flags ao VarCmp;
- analisar os ramos VT_DISPATCH/VT_ERROR e a propagação de EXCEPINFO;
- definir fixtures sintéticas para os caminhos comprovados, incluindo erro e BYREF.

## Salvaguardas

- Nenhum EXE/DLL/OCX/TypeLib foi executado ou carregado.
- Nenhuma ativação COM foi realizada.
- Nenhum banco foi acessado ou alterado.
- Nenhuma credencial foi consultada ou reconstruída.
- Nenhum código VB6 original foi alterado.
- Nenhum merge foi realizado.

## Conclusão

AUD-807 identifica o caminho genérico de conversão de `660E09CD` como chamada a `OLEAUT32!VariantChangeTypeEx` via IAT `66001A58`, os ramos especiais BSTR/BOOL que usam `OLEAUT32!VarBstrCmp`, e o uso de `VariantClear` nos temporários. Também recupera a ordem física dos quatro argumentos passados a VarCmp pelo núcleo de comparação e amplia o contrato de tratamento de HRESULT. Os contratos semânticos completos permanecem pendentes; por isso, nenhuma regra especulativa foi introduzida nos projetos C# ou Python.
