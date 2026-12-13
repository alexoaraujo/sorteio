# `SortearTodasBolas` — pseudocódigo conservador

**Status:** nome confirmado; implementação não recuperada.

## Evidência direta

- String `SortearTodasBolas` encontrada no executável `Sorteio.exe` (UTF-16LE, offset de arquivo `0x20FEC`).
- Também existem nomes `SortearBola` e `SortearBolaOLD`.
- Identificadores relacionados: `matBolasSorteadas`, `QtBolaSorteada`, `NBolaAtual`, `NBolaSorteada`, `ID_Rodada`, `Fl_RodadaEmAndamento`, `Fl_SorteioEmAndamento`, `Fl_Cancelar`.
- A consulta embutida verifica uma bola por rodada em `BolasRodada` com a condição literal `Fl_Cancelada = 0`. A interpretação de zero como “não cancelada” é provável pelo nome do campo, mas depende da convenção de dados do banco.
- Há chamada configurada para `dbo.sp_BolaSorteada` com três parâmetros posicionais.

## Pseudocódigo documentado (não equivale ao corpo original)

```text
PROCEDURE SortearTodasBolas
    // [RECUPERADO] O nome da rotina está presente no binário.
    // [RECUPERADO] Há estado de rodada e variáveis relacionadas a bolas.
    // [RECUPERADO] Existe rotina individual SortearBola.
    // [RECUPERADO] Existe rotina legada SortearBolaOLD.

    // [NÃO RECUPERADO] Inicialização do RNG / semente.
    // [NÃO RECUPERADO] Faixa numérica e distribuição.
    // [NÃO RECUPERADO] Condição de parada e quantidade de bolas.
    // [NÃO RECUPERADO] Regra de exclusão de repetidos em memória.
    // [NÃO RECUPERADO] Ordenação / sequência exibida.
    // [NÃO RECUPERADO] Chamada exata a SortearBola ou sp_BolaSorteada.
    // [NÃO RECUPERADO] Tratamento de cancelamento, pausa e retomada.
    // [NÃO RECUPERADO] Transação e persistência por bola.
END PROCEDURE
```

## O que a consulta prova

```sql
SELECT BolaSorteada
FROM BolasRodada
WHERE ID_Rodada = ?
  AND BolaSorteada = ?
  AND Fl_Cancelada = 0;
```

O cliente possui uma consulta que verifica se um valor de `BolaSorteada` existe para uma `ID_Rodada`, excluindo registros cancelados. Não prova, isoladamente, que essa consulta seja o mecanismo de prevenção de duplicidade dentro de `SortearTodasBolas`.

## Hipóteses que permanecem hipóteses

1. `matBolasSorteadas` pode ser uma matriz/array em memória com números já sorteados.
2. `QtBolaSorteada` pode representar uma contagem.
3. `NBolaAtual` e `NBolaSorteada` podem representar o valor atual e o valor candidato.
4. `Fl_SorteioEmAndamento` e `Fl_Cancelar` podem controlar o estado da rotina.

Essas interpretações são apenas inferências pelos nomes. Nenhuma deve ser usada para reproduzir o algoritmo sem confirmação em descompilação com referências cruzadas e testes.

## Próxima evidência necessária

- Descompilação VB6 nativo do `Sorteio.exe` com Ghidra/IDA e recuperação de referências cruzadas à string `SortearTodasBolas`.
- Identificação do endereço inicial da função e reconstrução do CFG.
- Acesso aos corpos das procedures SQL, em especial `dbo.sp_BolaSorteada` e `sp_SORTEIO`.
- Banco de teste ou schema para verificar persistência e restrições.
