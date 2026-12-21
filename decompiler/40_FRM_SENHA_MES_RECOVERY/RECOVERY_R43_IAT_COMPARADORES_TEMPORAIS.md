# Recovery R43 — IAT resolvida para o predicado temporal de Proc_8_0

## Fonte e método

Foi lida a imagem PE original versionada em `decompiler/sorteio_original/Sorteio.exe` (909.312 bytes; ImageBase `0x00400000`). A tabela de importação foi percorrida diretamente, correlacionando os endereços IAT absolutos com os nomes importados de `MSVBVM60.DLL`. Isso resolve os cinco alvos que R42 havia deixado simbólicos.

## 1. Resolução exata da IAT

| Endereço IAT | Import resolvido |
|---|---|
| `00401158` | `MSVBVM60.DLL!__vbaVarCmpGt` |
| `004010C0` | `MSVBVM60.DLL!__vbaVarCmpGe` |
| `00401204` | `MSVBVM60.DLL!__vbaVarAnd` |
| `004011B4` | `MSVBVM60.DLL!__vbaVarOr` |
| `0040113C` | `MSVBVM60.DLL!__vbaBoolVarNull` |

## 2. O que fica demonstrado

Na região `0048C28C–0048C426`, o runtime não está fazendo comparações nativas de inteiros: está construindo Variants a partir de Month/Year e usando os operadores Variant do VB6:

1. `__vbaVarCmpGt` em `0048C386`;
2. `__vbaVarCmpGe` em `0048C3A2`;
3. `__vbaVarAnd` em `0048C3B0`;
4. novo `__vbaVarCmpGt` em `0048C3CC`;
5. `__vbaVarOr` em `0048C3DA`;
6. `__vbaBoolVarNull` em `0048C3E1`.

O resultado combinado é usado pelo teste em `0048C424–0048C426`: zero salta para `0048CEB9`; não zero chama `Proc_8_2` em `0048C437`.

## 3. Limite restante na expressão booleana

A identidade dos operadores agora está fechada, mas não basta para declarar a expressão final sem erro. O trecho inclui uma chamada `__vbaVarCmpGe` com quatro valores empilhados (incluindo o retorno de uma comparação anterior), temporários intermediários e normalização por `__vbaBoolVarNull`. É necessário confirmar as assinaturas ABI exatas desses helpers no runtime VB6 e a função de cada temporário Variant antes de simplificar a expressão para uma frase como “ano atual maior que ano armazenado, ou mesmo ano e mês atual maior”.

Assim, R43 resolve os nomes importados e o sentido do desvio, mas **não afirma ainda** que a rotina compara datas completas com a relação matemática `arg_10 > var_2C`. Essa conclusão requer decodificar a composição Variant, incluindo a comparação `>=` e os operadores `And/Or`.

## 4. Persistência ADO — estado da análise R42

As chamadas `0048B406` e `0048CE64` usam `[eax+0xAC]` sobre o objeto local `[ebp-64h]`. O offset é compatível com `ADODB.Recordset15.Update`, mas o vínculo direto do receptor ao IID e o valor/campo preparado para atualização ainda precisam ser rastreados.

## Estado consolidado

- Símbolos IAT dos cinco helpers temporais: **resolvidos**.
- Ordem Month/Year e operadores usados: **confirmados**.
- Ramo zero/não zero: **confirmado**.
- Expressão booleana simplificada: **pendente** até decodificar ABI e temporários.
- Vtable `+0xAC` nos dois caminhos: **confirmada**; compatível com Recordset15.Update.
- Campo/valor efetivamente atualizado: **pendente**.
- Senha efetiva: **não calculada**; não usar brute force como substituto da reconstrução.

## Próximo passo

Ler as assinaturas de `__vbaVarCmpGt`, `__vbaVarCmpGe`, `__vbaVarAnd`, `__vbaVarOr` e `__vbaBoolVarNull` na versão de `MSVBVM60.DLL` que acompanha o projeto, depois rastrear os produtores dos temporários locais de `Proc_8_0`. Isso permitirá escrever a condição temporal sem ambiguidade.
