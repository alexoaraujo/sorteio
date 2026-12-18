# AUD-25 — SQLOLEDB: semântica de reconciliação da máscara +0x28 e correção da matriz de 36 índices

**Data:** 2026-12-18  
**Marco:** REV32-BQ-R21  
**Alvo:** `SQLOLEDB.DLL`  
**SHA-256:** `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`  
**Método:** análise estática do pseudocódigo Ghidra 12.2 e leitura direta dos dados PE em `.rdata`.  
**Escopo:** engenharia reversa e auditoria de software legado; nenhuma execução, ativação COM, alteração do Registro ou conexão a banco.

## 1. Correção terminológica de AUD-24

A tabela `DAT_753d9108` não contém 36 descritores completos. Ela contém **36 índices DWORD**, usados para associar posições de bits aos 36 registros de stride `0x28` armazenados na tabela de registros alcançada por `this+0x0c` e seu campo `+0x08`.

Os 36 registros ocupam `36 * 0x28 = 0x5a0` bytes. A rotina `FUN_75376bef` percorre esses registros em stride `0x28`, enquanto percorre simultaneamente os 36 índices em `DAT_753d9108`.

## 2. Valores exatos da tabela de índices

A leitura direta dos bytes do PE no endereço virtual `0x753d9108` confirmou:

```text
2, 3, 5, 7, 8, 10, 11, 12, 13, 14, 16, 17,
20, 23, 24, 25, 26, 27, 28, 29, 30, 32, 33,
35, 38, 52, 53, 54, 55, 56, 58, 63, 64, 65,
67, 68
```

Esses valores são índices de bits da máscara em `+0x28`, não tokens `0x75cd..0x7617` e não IDs da tabela `DAT_753d7660`.

## 3. Escrita e critério de seleção

`FUN_753b6fd9(this, row, index)` calcula o endereço do DWORD e executa OR do bit. O único chamador direto encontrado no pseudocódigo exportado é `FUN_75376bef`.

Para cada uma das 36 posições, `FUN_75376bef`:

1. lê o byte de flags do registro em `record+0x04`;
2. se `flags & 0x04` for verdadeiro, liga o bit indicado pelo índice correspondente da tabela, sempre na linha zero;
3. lê `record+0x0c` e exige que o estado seja `7`;
4. se pelo menos um registro selecionado estiver no estado 7 e nenhum selecionado falhar, retorna `0x00040eda` (`DB_S_ERRORSOCCURRED`);
5. se qualquer registro selecionado tiver estado diferente de 7, retorna `0x80040e21` (`DB_E_ERRORSOCCURRED`);
6. se nenhum registro tiver `flags & 0x04`, retorna zero.

O bit em `+0x28` é ligado antes da verificação do estado `record+0x0c`; a rotina não desfaz a escrita quando encontra estado divergente.

## 4. Preparação dos registros e relação com FUN_75376ae9

`FUN_75376ae9(this, mode)` percorre os mesmos 36 registros de stride `0x28`. No início do percurso:

- aplica a máscara `0x7ff9` ao WORD em `record+0x04`, limpando determinados flags e preservando outros;
- zera o DWORD em `record+0x0c`.

Depois processa os descritores de entrada, atualizando flags em `record+0x04` e estados em `record+0x0c`. Em caminhos específicos, escreve os estados `7` e `8`. `FUN_75376bef` então faz a validação dos registros que terminaram com o flag `0x04` ligado.

Assim, a máscara `+0x28` não é uma tradução direta de todos os 36 estados. Ela representa somente os índices correspondentes aos registros que, naquele momento, têm o flag `0x04` ligado; a validação do estado 7 é um resultado separado da rotina.

## 5. Chamadores e uso do HRESULT

Chamadores diretos de `FUN_75376bef` encontrados:

- `FUN_75377618`: executa `FUN_75376ae9` e depois calcula a máscara; em um caminho devolve o HRESULT da rotina, em outro usa a chamada como parte da seleção/reconciliação.
- `FUN_753b6c20`: prepara o modo zero, executa `FUN_75376ae9`, valida o resultado e pode devolver falha de reconciliação.
- `FUN_7537697a`: após preparação e atualização de registros, trata resultado negativo como falha e registra `0x80040e21`.
- `FUN_7539c5ff`: caminho de continuação do algoritmo de seleção; também chama a validação e trata HRESULT negativo como falha.

O uso dos HRESULTs confirma que `FUN_75376bef` é parte de uma etapa de reconciliação/verificação, e não apenas uma função genérica de marcar bits.

## 6. Reset, acumulação e cópia

`FUN_753b6fd9` e `FUN_75376bef` apenas ligam bits por OR; não limpam a máscara `+0x28`.

A limpeza integral identificada continua sendo `FUN_75371a97`, que zera `rows * width_dwords * 4` bytes. No fluxo `FUN_75373db1`, um objeto temporário é inicializado por essa rotina e, em caminhos que retornam `DB_S_ERRORSOCCURRED` (e também em um caminho de `DB_E_ERRORSOCCURRED`), `FUN_753a7031` copia o bloco `+0x28` do temporário para o subobjeto de destino. Isso confirma o padrão de construir/reconciliar estado em um objeto temporário e depois sincronizar a máscara.

Não se conclui que toda chamada posterior de `FUN_75376bef` comece com máscara vazia: a função não limpa `+0x28), e a limpeza observada pertence ao ciclo de inicialização do objeto.

## 7. Semântica refinada

A descrição agora sustentada pela evidência é:

**`+0x28` é uma máscara de seleção/reconciliação, preenchida na linha zero a partir de flags `record+0x04 & 0x04` dos registros, validada contra o estado `record+0x0c == 7`, e transferida entre objeto temporário e destino por `FUN_753a7031`.**

Isso é mais específico que a formulação anterior “máscara de índices selecionados por flags”. Ainda não se atribui um rótulo de domínio mais estreito (por exemplo, máscara de propriedades alteradas ou máscara de colunas válidas) sem resolver os descritores de entrada e os consumidores finais.

## 8. Pendências

1. Correlacionar os 36 índices com os descritores de entrada que alimentam `FUN_75376ae9`.
2. Determinar os leitores de `+0x28` após a cópia para o objeto de destino.
3. Resolver `DAT_753d7660`, os tokens `0x75cd..0x7617` e o terceiro DWORD.
4. Identificar qualquer outro reset/escritor do bloco paralelo.
5. Concluir a análise da inicialização integral do bitmap `+0x24).

## 9. Integridade e limites

O binário analisado tem SHA-256 `138d8a2c7b43474013d405866eacb61f536eae196379189750bcae3d9e7239ec`. O pseudocódigo é saída do Ghidra 12.2, não o código-fonte original. A análise foi estática; binário, checkpoints e configurações originais permaneceram intocados.
