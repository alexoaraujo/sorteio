# Algoritmo SortearTodasBolas — reconstrução estática atualizada

## Conclusão

A lógica principal do embaralhamento foi recuperada com alta confiança como **Fisher–Yates descendente** a partir do corpo nativo em `0x004BC830`, exportado como `Proc_15_20_4BC830` no objeto `frmSorteioRandomico`. A string `SortearTodasBolas` está preservada no VDD como contexto de erro em `0x00420FEC`; por isso, a associação é forte, mas não é um símbolo nativo original restaurado.

## Algoritmo observado

1. Inicializa uma matriz de BSTRs em `Me+0x90` com valores de 1 a 90.
2. Chama `rtcRandomize` sem argumento explícito.
3. Percorre `i` de 90 até 1.
4. Obtém `Rnd()` por `rtcRandomNext`.
5. Calcula `j = Fix(i * Rnd()) + 1`.
6. Troca `A[i]` e `A[j]`.

```text
para i = 1 até 90:
    A[i] = CStr(i)

Randomize()

para i = 90 até 1 passo -1:
    j = Fix(i * Rnd()) + 1
    temp = A[i]
    A[i] = A[j]
    A[j] = temp
```

## Evidências x86

- Rotina: `0x004BC830`.
- `rtcRandomize`: IAT `0x004010E8`.
- `rtcRandomNext`: IAT `0x004010D8`.
- `__vbaFPFix`: IAT `0x0040112C`.
- `__vbaFpI2`: IAT `0x0040131C`.
- Contador de loop em `[EBP-0x2C]`; índice `j` em `[EBP-0x24]`; temporário em `[EBP-0x28]`.
- O campo `Me+0x90` é a matriz compartilhada com o consumidor `Proc_15_38_4D0750`.

O valor 10 visto em chamadas pseudodecompiladas como `Randomize(10)`/`Rnd(10)` é o VARTYPE `VT_ERROR` do argumento opcional ausente, não uma semente explícita 10.

## Continuação até SQL

O consumidor `Proc_15_38_4D0750` lê a matriz, prepara `NBolaAtual` e chama `Proc_11_0_49EF10` em `0x004D13CF`. O binder executa `sp_SORTEIO` como `adCmdStoredProc` e copia quatro parâmetros Output de volta ao chamador.

**Não há caminho de chamada confirmado para `sp_BolaSorteada`.** Essa string existe no binário como referência sem binder-fonte identificado.

## Limites

- Esta é uma reconstrução da lógica nativa, não o arquivo VB6 original.
- `i`, `j`, `temp` e `A` são rótulos analíticos; nomes locais originais não foram recuperados.
- Comentários originais não foram recuperados.
- O corpo SQL de `sp_SORTEIO` permanece ausente.
- A equivalência funcional ainda não foi testada.

Detalhes completos: `09_SORTEIO/FLUXO_X86_SORTearTodasBolas_SP_SORTEIO.md`.
