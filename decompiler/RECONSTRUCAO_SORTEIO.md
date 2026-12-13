# Reconstrução do subsistema de sorteio

## Evidências diretas

O binário `Sorteio.exe` contém os identificadores:

- `SortearTodasBolas`
- `SortearBola`
- `SortearBolaOLD`
- `matBolasSorteadas`
- `QtBolaSorteada`
- `NBolaAtual`
- `NBolaSorteada`
- `ID_Rodada`
- `Fl_RodadaEmAndamento`
- `Fl_SorteioEmAndamento`
- `Fl_Cancelar`

Há consulta parametrizada à tabela `BolasRodada` e referência ODBC/RPC a `dbo.sp_BolaSorteada`.

## Estado recuperado

Os identificadores comprovam que o binário contém nomes associados ao estado da rodada e à operação de sorteio. Não determinam, isoladamente, os tipos, escopos, valores iniciais nem a sequência de chamadas.

## Esqueleto documental

```text
SortearTodasBolas
    [nome recuperado]
    [corpo não recuperado]

SortearBola
    [nome recuperado]
    [corpo não recuperado]

SortearBolaOLD
    [nome recuperado]
    [corpo não recuperado]
```

## Pontos ainda não recuperados

- Gerador aleatório e semente.
- Distribuição e intervalo.
- Critério de parada e número total de bolas.
- Prevenção de repetição e tratamento de colisões.
- Relação exata entre `SortearTodasBolas` e `SortearBola`.
- Comportamento de pausa, cancelamento e retomada.
- Ordem de atualização da interface e persistência.
- Transação e consistência do registro em banco.

Não implementar ou afirmar um algoritmo de sorteio baseado apenas nos nomes das variáveis. O pseudocódigo detalhado está em `03_PSEUDOCODIGO/SortearTodasBolas.md`.
