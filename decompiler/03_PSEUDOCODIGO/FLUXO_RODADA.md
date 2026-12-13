# Fluxo funcional observado — rodada e sorteio

O fluxo abaixo é uma reconstrução de alto nível a partir de nomes de eventos, mensagens e SQL embutido. Não é uma sequência de chamadas confirmada.

```text
[Configuração / Programação]
        |
        v
[Iniciar Rodada / IniciaRodada]
        |
        v
[Inicializar dados da rodada]
        |
        v
[Venda / Pré-venda / ProcessaPreReserva]
        |
        v
[IniciarJogo]
        |
        v
[tmrSorteio_Timer / SortearTodasBolas / SortearBola]
        |
        v
[Consultar / registrar bolas em BolasRodada]
        |
        v
[Atualizar painel / cartelas / possíveis ganhadores]
        |
        v
[FinalizarRodada]
```

**Evidência direta:** strings de rotinas, eventos de timer, mensagens de estado e consultas SQL citadas em `SQL_E_PERSISTENCIA.md`.

**Inferência:** a ordem entre as caixas e a associação de cada procedimento ao evento são aproximações. O grafo de chamadas precisa ser confirmado por descompilação.
