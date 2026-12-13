# Algoritmo SortearTodasBolas — estado da recuperação

**Conclusão atual:** o nome do procedimento foi recuperado, mas o corpo do algoritmo não foi recuperado nesta primeira passagem.

## Evidência

- String UTF-16LE `SortearTodasBolas` em `Sorteio.exe`, offset de arquivo `0x20FEC`.
- Strings adicionais `SortearBola` e `SortearBolaOLD`.
- Identificadores relacionados ao estado e contagem de bolas.
- SQL relacionado à tabela `BolasRodada`.
- Referência a `dbo.sp_BolaSorteada` com três parâmetros posicionais.

## Não há evidência suficiente para afirmar

- Qual PRNG é usado.
- Como a semente é obtida.
- Qual é o intervalo numérico efetivo.
- Como duplicatas são evitadas.
- Qual é a ordem de apresentação.
- Quando a rotina termina.
- Como cancelamento ou retomada afetam o estado.

## Próximas etapas

1. Abrir `Sorteio.exe` no Ghidra ou IDA e localizar a referência da string.
2. Resolver o endereço da função e reconstruir o grafo de fluxo de controle.
3. Identificar xrefs para variáveis, chamadas SQL e timers.
4. Seguir as rotinas de chamada até `SortearBola` e procedimentos ODBC/RPC.
5. Comparar comportamento em laboratório isolado com dados sintéticos.
6. Registrar todos os caminhos não recuperáveis.

Não existe algoritmo reconstruído com fidelidade suficiente para ser considerado equivalente ao original.
