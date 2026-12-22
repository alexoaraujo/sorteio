# Port Python do Sorteio

Pacote inicial de domínio, isolado da interface Qt e do banco real.

- Programação: regras de intervalo, avanço temporal e inconsistência parcialmente traduzidas.
- Substituição: somente em memória; não executa SQL.
- Bolas: Fisher–Yates descendente recuperado estaticamente.
- RNG Python: não equivale ao runtime VB6 Rnd/Randomize.
- Validação 15..90: faixa recuperada; semântica lexical VB6 Val pendente.
- Persistência, ciclo de rodada, finalização e UI Qt ainda não integrados.

Testes: instalar pytest e executar `python -m pytest python_qt/tests -q`.

Não conectar ao banco de produção. Corpos T-SQL de sp_SORTEIO e sp_FinalizaRodada permanecem pendentes. Preservar a autorização mensal original.
