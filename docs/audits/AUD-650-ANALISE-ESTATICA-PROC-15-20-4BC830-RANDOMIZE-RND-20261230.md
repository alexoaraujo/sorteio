# AUD-650 — Análise estática de Proc_15_20_4BC830 (2026-12-30)

## Fonte

- Repositório: `alexoaraujo/sorteio`
- Branch: `docs/aud-242-form-descriptor-20261228`
- Fonte: `Sorteio/decompile/Sorteio.bas`
- Blob SHA: `633dd994a7db6d281533b3d517be53262a5ba8e3`
- Procedimento: linhas 17529–17653
- VA de entrada: `004BC859`
- Call site principal identificado: linha 17433, em `Proc_15_19_4BA3C0`.

## Evidência direta

O corpo decompilado contém:

- `On Error Resume Next` (linha 17537).
- Uma primeira sequência de acumulação/normalização de variável temporária antes de chegar ao rótulo `loc_004BC93E` (linhas 17541–17555).
- Chamada explícita `Randomize(10)` (linha 17559).
- Laço com atualização de variável temporária por `var_DC` (linhas 17563–17566).
- Expressão decompilada `CInt(((var_2C+var_D4+var_DC * Rnd(10)) + 1))` (linha 17571).
- Operações subsequentes de indexação/atribuição em memória e conversões de inteiros/strings (linhas 17580–17603).
- Caminho de erro com contexto lexical `"SortearTodasBolas"` e `"frmSorteioRandomico"` (linhas 17607–17649).

A listagem representa expressões e temporários reconstruídos pelo decompilador. Os nomes `var_2C`, `var_D4`, `var_DC` não têm nomes de domínio comprovados; a expressão reconstruída pode não preservar integralmente a precedência/tipagem original.

## Interpretação delimitada

- **Alta:** este helper contém uma chamada explícita a `Randomize` e ao menos uma chamada explícita a `Rnd`.
- **Alta:** seu caminho de erro é rotulado lexicalmente como `SortearTodasBolas`.
- **Média:** o corpo parece produzir valores inteiros em um laço e armazená-los em uma estrutura indexada; não está provado que essa estrutura seja a sequência final das 90 bolas.
- **Não demonstrado:** domínio de entrada, limites, distribuição, ausência de repetição, semente efetiva, número de iterações, mapeamento para bolas 1..90 e relação com o algoritmo analisado em AUD-601.
- **Não demonstrado:** equivalência bit a bit com VB6 runtime ou com implementações C#/Python já existentes.

## Relação com as reconstruções

Não alterar `LegacyBallSequence`, o gerador C# ou o shell VB6 a partir deste procedimento isolado. A evidência anterior de sequência numérica e seed padrão não substitui o contrato dos argumentos deste helper. Para provar equivalência será necessário identificar o call-site completo, valores concretos dos argumentos e estrutura de destino, com testes offline contra evidência de referência segura.

## Segurança

Somente leitura estática. Nenhum executável, runtime VB6, DLL, OCX, ActiveX ou typelibrary foi carregado. Nenhuma chave Registry alterada. Nenhuma conexão ou procedure SQL executada. Nenhum build/teste dinâmico alegado.
