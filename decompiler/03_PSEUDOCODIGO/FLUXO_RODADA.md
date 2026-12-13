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


## Finalização da rodada — revisão 2026-12-13

O fluxo de finalização está parcialmente ligado por instruções x86:

- O argumento Output FimRodada é var_2C no call site 0x004D13CF.
- O consumidor testa var_2C em 0x004D1745–0x004D174B; se não zero, chama método do formulário por dispatch indireto no slot vtable + 0x7B0, em 0x004D17E5.
- O handler Proc_15_40_4D1D50 existe em 0x004D1D50 e exibe "Rodada Finalizada !!!".
- Proc_15_40 chama o binder em VA 0x004A3EE0 em 0x004D1F3F, passando Me+0x70 (ID_Rodada).
- O binder configura CommandText="sp_FinalizaRodada", CommandType=4 (adCmdStoredProc) e um parâmetro Input ID_Rodada (adInteger); Execute em 0x004A42EB e 0x004A4569.
- Depois consulta GanhadoresRodada, com LEFT JOIN em Jogador e CadFranquia, filtrando ID_Rodada. Para cada registo, executa UPDATE Jogador SET Premios = Premios + <Vl_Premio> WHERE Cd_Jogador = <Cd_Jogador>.

A consulta de vencedores não contém filtro explícito Fl_Cancelada. O cliente atualiza Premios, não PremioLiquido, nesse bloco. O corpo de sp_FinalizaRodada e a atomicidade permanecem desconhecidos. O dispatch do formulário é indireto, não uma chamada near-call direta.

## Limites da reconstrução

A sequência anterior de configuração, vendas e início de jogo continua sendo uma hipótese de alto nível. A ligação de finalização acima é mais forte: há teste explícito do Output FimRodada, dispatch indireto no formulário, binder ADO de sp_FinalizaRodada e SQL de leitura/atualização do cliente. O corpo T-SQL, as transações e o efeito persistido em Rodadas/GanhadoresRodada não foram recuperados.
