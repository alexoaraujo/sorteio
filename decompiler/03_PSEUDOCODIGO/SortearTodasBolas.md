# `SortearTodasBolas` — reconstrução atualizada

**Status:** lógica de embaralhamento recuperada estaticamente; fonte VB6 original, nomes locais e comentários não recuperados.

## Identidade e associação

- Corpo nativo: `Proc_15_20_4BC830`, VA `0x004BC830`, objeto `frmSorteioRandomico`.
- A string `SortearTodasBolas` aparece no VDD como contexto de erro em `0x00420FEC`.
- O mapa de objetos nomeia o corpo como `Proc_15_20_4BC830`; a associação ao nome `SortearTodasBolas` é forte, mas não é um símbolo nativo restaurado.

## Evidência x86

- A matriz de BSTRs está no campo `Me+0x90), mapeado como `matBolasSorteadas`.
- Loop de inicialização: índices 1 a 90; cada inteiro é convertido para BSTR.
- `rtcRandomize` no IAT `0x004010E8`, sem argumento explícito.
- `rtcRandomNext` no IAT `0x004010D8`.
- `__vbaFPFix` no IAT `0x0040112C`.
- `__vbaFpI2` no IAT `0x0040131C`.
- Loop descendente de 90 a 1; cálculo do índice `j); troca dos BSTRs.

O valor 10 exibido como argumento de `Randomize(10)`/`Rnd(10)` no pseudocódigo decompilado é o VARTYPE `VT_ERROR` do argumento opcional ausente, não uma semente numérica 10.

## Pseudocódigo reconstruído

```text
para i = 1 até 90:
    A[i] = CStr(i)

Randomize()   // sem argumento explícito

para i = 90 até 1 passo -1:
    j = Fix(i * Rnd()) + 1
    temp = A[i]
    A[i] = A[j]
    A[j] = temp
```

Os nomes `A`, `i`, `j` e `temp` são nomes analíticos, não identificadores locais originais.

## Relação com o consumo e SQL

`Proc_15_20_4BC830` prepara a sequência. O consumidor separado `Proc_15_38_4D0750` incrementa `Me+0x9C`, lê a posição correspondente em `Me+0x90` e grava a bola atual em `Me+0xA0`. O consumidor chama o binder `Proc_11_0_49EF10` em `0x004D13CF`.

O binder configura `CommandText="sp_SORTEIO"`, `CommandType=adCmdStoredProc` e executa ADO. **O caminho confirmado é para `sp_SORTEIO`, não para `sp_BolaSorteada`.** Esta última aparece apenas como referência binária sem binder recuperado.

## Limitações

- Não é o fonte VB6 original.
- Não foram recuperados nomes locais originais nem comentários.
- Não foi obtido decompilado Ghidra.
- O corpo T-SQL de `sp_SORTEIO` não foi encontrado.
- A equivalência funcional não foi testada.

Consulte:
- `09_SORTEIO/FLUXO_X86_SORTearTodasBolas_SP_SORTEIO.md`
- `09_SORTEIO/SP_SORTEIO_ADO_PARAMETERS.csv`
- `11_SQL/BOLASRODADA_E_PROCEDURES.md`
- `13_LACUNAS/RECUPERACAO_PENDENTE.md`
