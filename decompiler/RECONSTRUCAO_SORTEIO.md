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


## Atualização após análise x86

O corpo em `0x004BC830` foi reconstruído como inicialização 1..90 seguida de Fisher–Yates descendente. A rotina aparece no mapa de objetos como `Proc_15_20_4BC830`, associada à string de contexto `SortearTodasBolas` no VDD.

O consumo da matriz ocorre em uma procedure separada, `Proc_15_38_4D0750`, que prepara a bola atual e chama `Proc_11_0_49EF10`. O binder configura e executa `sp_SORTEIO`; não foi demonstrada chamada a `sp_BolaSorteada` nesse caminho.

O pseudocódigo e a análise de registradores estão em `09_SORTEIO/FLUXO_X86_SORTearTodasBolas_SP_SORTEIO.md`. O corpo VB6 original, nomes locais e comentários permanecem indisponíveis.
