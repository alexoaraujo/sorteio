# AUD-805 — Resolução dinâmica OLEAUT32 e matriz de despacho de __vbaR8Var — 2026-12-31

## Objetivo

Continuar AUD-804 rastreando os ponteiros globais usados por `__vbaVarAnd` e pelos comparadores até seus nomes de API OLEAUT32, e expandir a tabela de tipos usada por `__vbaR8Var`. Análise exclusivamente estática.

## Proveniência

- DLL: `decompiler/sorteio_original/MSVBVM60.DLL`, branch de evidência `audit/dbbingo-origem-2004-20261215`.
- Git blob SHA-1: `794c35890febf980e4d86402a72bb58d83139110`.
- Runtime disassembly artifact: run `49289183316`, artifact `16752856066`.
- ZIP SHA-256: `20b4e31829e102b8034219799e8adfb708fb1a37f0cc228cb7c5ae26b636eab2`.
- `capstone.asm` foi lido como texto; os bytes PE foram consultados para strings e a tabela de ponteiros. Nenhum binário foi executado/carregado.

## 1. Resolução dinâmica de APIs OLEAUT32

### 1.1 Módulo e mecanismo

A sequência em `66004F58` mostra:

- `push 0x66019D6C`, cujo conteúdo ASCII no RVA correspondente é `oleaut32.dll`;
- chamada indireta por `[0x66001070]`, import do runtime identificado em `imports.csv` como `KERNEL32.GetModuleHandleA`;
- o handle retornado é guardado em EDI;
- o endereço `[0x660011F4]), identificado no inventário de imports como `KERNEL32.GetProcAddress`, é guardado em ESI;
- pares de chamadas empilham o nome de uma API e o handle do módulo, chamam GetProcAddress e guardam o EAX em globais do runtime.

Não é uma carga dinâmica via LoadLibrary nesse trecho: o código solicita o handle do módulo já carregado por GetModuleHandleA.

### 1.2 VarAnd

Em `66005215–66005224`:

- empilha ponteiro para a string em `0x66019B14`;
- a string é `VarAnd`;
- empilha EDI (handle OLEAUT32);
- chama ESI (GetProcAddress);
- armazena EAX em `[0x6610EDC4]`;
- se EAX for zero, salta para a rotina de falha `660053E9`.

O wrapper exportado `__vbaVarAnd` em `661095C9` chama indiretamente exatamente `[0x6610EDC4]`. Portanto, o destino dessa chamada é a API `OLEAUT32!VarAnd`, resolvida por nome durante a inicialização do runtime.

### 1.3 VarCmp

Em `66005387–66005396`:

- empilha ponteiro para `0x66019A80`, cujo texto é `VarCmp`;
- empilha o mesmo handle OLEAUT32;
- chama GetProcAddress;
- armazena EAX em `[0x6610EE0C]`;
- falha de resolução leva ao caminho `660053E9`.

A rotina comum `66109696`, usada pelos wrappers `__vbaVarCmpEq` e `__vbaVarCmpNe`, chama indiretamente `[0x6610EE0C]`. Logo, os dois wrappers compartilham a API `OLEAUT32!VarCmp`.

**Limite:** a resolução do nome da API não determina, sozinha, o significado dos parâmetros que o runtime entrega a VarAnd/VarCmp. A ordem física dos pushes e os argumentos devem ser tratados separadamente; esta auditoria não atribui LCID, flags, short-circuit ou regras de coerção sem rastreamento adicional.

## 2. Matriz de despacho de __vbaR8Var

O export `__vbaR8Var` (ordinal 378, VA `660E431E`) prepara ECX com a base `660E4338) e salta para `660E42C7`.

A rotina comum lê o WORD em `[argumento]`, aceita índice até `0x11` e despacha por DWORD em `[0x660E4338 + tipo*4]`. A tabela foi lida diretamente dos bytes da DLL. Destinos:

| WORD de tipo | Destino | Operação diretamente observada |
|---:|---:|---|
| 0 | 660E46C2 | `fldz` |
| 1 | 660E432C | caminho de erro |
| 2 | 660E46CF | `fild word ptr [edx+8]` |
| 3 | 660E46D4 | `fild dword ptr [edx+8]` |
| 4 | 660E46F0 | `fld dword ptr [edx+8]` |
| 5 | 660E46F5 | `fld qword ptr [edx+8]` |
| 6 | 660E46FA | `fild qword ptr [edx+8]`, seguido de divisão por constante global |
| 7 | 660E46F5 | `fld qword ptr [edx+8]` |
| 8 | 660E46A4 | chama helper `660DF605` |
| 9 | 660E46A4 | chama helper `660DF605` |
| 10 | 660E4325 | caminho de erro |
| 11 | 660E46CF | `fild word ptr [edx+8]` |
| 12 | 660E4325 | caminho de erro |
| 13 | 660E4325 | caminho de erro |
| 14 | 660E46A4 | chama helper `660DF605` |
| 15 | 660E46A4 | chama helper `660DF605` |
| 16 | 660E46A4 | chama helper `660DF605` |
| 17 | 660E46C6 | zero-extend de byte para WORD e `fild word ptr [edx+8]` |

### Interpretação restrita

- Os caminhos 2–7, 11 e 17 carregam valores inteiros ou ponto flutuante para a FPU por instruções x87.
- O tipo 6 usa carga inteira de 64 bits e divide por uma constante armazenada em `6610753C`; o valor exato da constante e a semântica de escala ficam pendentes.
- Os tipos 8, 9, 14, 15 e 16 compartilham um helper externo `660DF605`; a conversão interna desse helper não foi recuperada nesta etapa.
- Os tipos 1, 10, 12 e 13 seguem caminhos de erro distintos da conversão numérica direta.
- O tipo 0 carrega zero na FPU.
- A rotina termina pelo epílogo comum em `660E46A0`, com `ret 4`; a função recebe um argumento DWORD (ponteiro para estrutura) no wrapper observado.

A tabela descreve o comportamento efetivamente codificado por índice. A correspondência dos índices aos nomes de VARTYPE deve ser feita com cautela e não substitui a confirmação dos contratos de entrada/saída e do estado x87 em cada callsite.

## 3. Consequências para AUD-802/AUD-804

1. `__vbaVarAnd` não é uma implementação lógica isolada dentro do wrapper: ele delega para `OLEAUT32!VarAnd` por ponteiro resolvido dinamicamente.
2. `__vbaVarCmpEq` e `__vbaVarCmpNe` delegam para `OLEAUT32!VarCmp` através do mesmo ponteiro global.
3. A distinção Eq/Ne permanece no wrapper e nas tabelas de saída específicas, enquanto o núcleo de comparação é compartilhado.
4. `__vbaR8Var` é um dispatcher por tipo com múltiplos caminhos x87, conversão auxiliar e erros; não deve ser modelado como um cast universal de 64 bits sem os casos e erros correspondentes.

## 4. Impacto em C# e Python

Nenhuma mudança semântica foi introduzida. Continuam pendentes:
- contrato completo e ordem semântica dos parâmetros OLEAUT32 VarAnd/VarCmp;
- significado dos flags/códigos usados no comparador;
- valor e significado da constante em `6610753C`;
- ABI e efeitos do helper `660DF605);
- retorno FPU, exceções e conversões para cada rota de tipo;
- correspondência completa entre tipos VARIANT e os campos de saída observados nos callsites.

## Salvaguardas

- Nenhum EXE, DLL, OCX ou TypeLib foi executado ou carregado.
- Nenhuma ativação COM foi realizada.
- Nenhum banco foi acessado.
- Nenhuma credencial foi reconstruída ou exposta.
- Nenhum código VB6 original foi alterado.
- Nenhum merge foi realizado.

## Conclusão

AUD-805 resolve estaticamente dois destinos que AUD-804 ainda deixava como globais indiretos: `6610EDC4 = OLEAUT32!VarAnd` e `6610EE0C = OLEAUT32!VarCmp`, ambos resolvidos por GetProcAddress após GetModuleHandleA(`oleaut32.dll`). Também recupera a tabela de 18 entradas usada pelo dispatcher `__vbaR8Var` e suas operações x87 imediatas. Permanecem pendentes os contratos semânticos completos; por isso, C# e Python não receberam regras especulativas.


## Aditivo de resolução — AUD-806

A constante global referenciada pelos caminhos de conversão Currency foi lida diretamente dos bytes da DLL:

- VA: `0x6610753C` (RVA `0x10753C`).
- DWORD armazenado: `0x461C4000`.
- Interpretação IEEE-754 binary32: `10000.0`.

Assim, o caminho de tipo 6 executa `fild qword ptr [edx+8]` seguido de `fdiv dword ptr [0x6610753C]`, isto é, divide o inteiro de 64 bits por 10.000 antes de retornar o valor na FPU. Isso corresponde à escala fixa de Currency (VT_CY); o aditivo AUD-806 registra também o tratamento BYREF e a conversão genérica para VT_R8.
