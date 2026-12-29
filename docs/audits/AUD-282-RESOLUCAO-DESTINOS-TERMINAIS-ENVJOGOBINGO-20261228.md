# AUD-282 — Resolução nominal dos destinos terminais de rsqryJogadoresBaterLinha

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Git blob:** `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`  
**Inventário decompilado:** `Sorteio/decompile/Sorteio.txt`, blob `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c`

## 1. Escopo

Continuação da AUD-281 para resolver nominalmente os dois destinos de salto encontrados no registro terminal `0040F1A0`. Foram recalculados os destinos dos `E9 rel32` em `0040F878` e `0040F885`, inspecionados os bytes dos alvos e consultado o inventário textual decompilado versionado no mesmo repositório.

## 2. Cadeia registro terminal → stubs → destinos

O registro terminal `0040F1A0` contém:
- `+08 = 0040F878`;
- `+0C = 0040F885`.

Os dois alvos começam por salto relativo x86 de cinco bytes:
- `0040F878`: `E9 rel32` → `0047ACD0`;
- `0040F885`: `E9 rel32` → `0047B890`.

Os destinos pertencem à região executável `.text` do PE. Ambos começam com prólogos x86 compatíveis com início de procedimento:
- `0047ACD0`: `55 8B EC 83 EC 18`;
- `0047B890`: `55 8B EC 83 EC 08`.

## 3. Confirmação nominal no inventário decompilado

O arquivo `Sorteio/decompile/Sorteio.txt` contém o bloco:

```text
Object: envJogoBingo
Public Sub Proc_1_0_47ACD0 Address: 47ACD0
Public Sub Proc_1_1_47B890 Address: 47B890
```

Assim, os destinos dos dois saltos terminais estão nominalmente incluídos no objeto `envJogoBingo` do inventário:
- `0047ACD0` → `envJogoBingo.Proc_1_0_47ACD0`;
- `0047B890` → `envJogoBingo.Proc_1_1_47B890`.

O nome do objeto também aparece na sequência nominal UTF-16LE já delimitada na AUD-260, em `004183D4`. A convergência entre o endereço de destino e o inventário textual permite a associação nominal com `envJogoBingo`; os nomes `Proc_1_0` e `Proc_1_1` continuam genéricos e não revelam a função de negócio dos procedimentos.

## 4. Referências diretas no arquivo

Foi feita varredura byte a byte da região raw-backed de `.text` para:
- instruções `E8 rel32` cujo destino calculado fosse cada um dos dois alvos;
- instruções `E9 rel32` cujo destino calculado fosse cada um dos dois alvos;
- DWORDs little-endian absolutos iguais aos VAs de destino.

Resultado:
- nenhuma chamada direta `E8` encontrada para `0047ACD0` ou `0047B890`;
- nenhuma referência DWORD absoluta encontrada para esses VAs;
- exatamente os dois saltos `E9` já identificados, um por destino: `0040F878` e `0040F885`.

A conclusão limita-se aos padrões pesquisados. Não exclui referências relativas de outra forma, dispatch indireto, tabelas, relocação ou resolução runtime.

## 5. Limites funcionais

1. A cadeia `0040F1A0`→`0040F878/0040F885`→`0047ACD0/0047B890` está confirmada por bytes e cálculo de salto.
2. O inventário `Sorteio/decompile/Sorteio.txt` atribui ambos os destinos ao objeto `envJogoBingo`.
3. Não foram atribuídos nomes funcionais aos procedimentos além dos identificadores genéricos do inventário.
4. Não foi provado que esses procedimentos sejam métodos ADO, operações de consulta, eventos de formulário ou rotinas efetivamente executadas.
5. A associação nominal do objeto não demonstra, isoladamente, que a coleção de 19 nomes qry/rssp seja executada em runtime.

## 6. Próxima sequência prioritária

- Inspecionar os corpos de `0047ACD0` e `0047B890` em limites de procedimento, separando chamadas de runtime, acessos a campos e chamadas indiretas.
- Correlacionar os procedimentos com os registros `DataEnvironment` e `conBingo` apenas por referências exatas, sem atribuir função por vizinhança.
- Continuar a investigação dos campos `+04` e `+14` dos registros da coleção com análise de instruções e referências.

## 7. Segurança e integridade

Análise estática somente leitura dos arquivos versionados. `Sorteio.exe` não foi executado. Nenhum acesso ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main` foi realizado.
