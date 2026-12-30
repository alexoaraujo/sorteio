# AUD-704 — Contrato de outputs de sp_SORTEIO confirmado pelos corpos SQL recuperados

Data: 2026-12-30  
Branch de registro: docs/aud-242-form-descriptor-20261228  
Fontes SQL: work/full-schema-legacy-regressions-20261223 em ca5f212fb0d9b95e4294bb74d9959f9de70c1786

## 1. Evidência cruzada

Os corpos de dbo.sp_SORTEIO e dbo.sp_SORTEIO_Ganhadores foram lidos integralmente na branch-fonte. As assinaturas coincidem com o catálogo de parâmetros de dbBingo_Origem_2004 documentado em AUD-700:

| Output | Tipo SQL | Comportamento explícito no corpo |
|---|---|---|
| @Cd_Jogada | int | Se NULL ao final, recebe @StatusRodada. |
| @Qt_JogadoresParaBater | int | Se NULL ao final, recebe -1. |
| @Cartela | varchar(255) | Se NULL ao final, recebe string vazia. |
| @FimRodada | smallint | Inicializado em 0; passa a -1 quando um prêmio é atingido e não há jogada futura elegível. |

sp_SORTEIO encaminha os quatro outputs para sp_SORTEIO_Ganhadores. O corpo filho atualiza os outputs conforme os ramos de Linha/Bingo e a existência de próxima jogada.

## 2. Consequência para os adapters

A conclusão de AUD-696 sobre ausência de contrato para outputs numéricos NULL fica parcialmente supersedida para esta versão do corpo SQL: o caminho de sucesso contém fallbacks explícitos para os outputs numéricos e string. Isso não define o comportamento de falhas de execução, de outras versões da procedure ou de provider que não tenha concluído a chamada.

- C# Vb6Compat.ToInt16 preserva o sentinel -1 dentro do intervalo Int16.
- C# Vb6Compat.ToBoolean mapeia 0 para false e -1 para true.
- Python to_vb6_i2 preserva -1; to_vb6_boolean usa não-zero como true.
- Cartela vazia é um resultado SQL explícito, não apenas fallback de DBNull/None.
- O tipo @FimRodada smallint está alinhado entre catálogo SQL, corpo da procedure e adapter C#; a divergência histórica adInteger referia-se à observação de um binder ADO, cujo caminho/copyback ainda requer reconciliação com a versão específica da procedure.

## 3. Testes offline recomendados

Acrescentar casos de mapeamento para: (1) Cd_Jogada fallback de status; (2) Qt_JogadoresParaBater = -1; (3) Cartela = string vazia; (4) FimRodada = -1 (true) e 0 (false). Esses casos validam o adapter e os sentinels documentados; não simulam SQL Server nem provam que os corpos da cópia de teste sejam idênticos aos da instalação original.

## 4. Fontes e hashes

- dbo.sp_SORTEIO.StoredProcedure.sql: blob af78b61a4615bdac3428502ca7d1c13f6d5cc490.
- dbo.sp_SORTEIO_Ganhadores.StoredProcedure.sql: blob b6dab9661aa2141b6ab7c4e8f392bbde166bb8e8.
- Catálogo de parâmetros: AUD-700, DBBINGO_ORIGEM_2004_PARAMETERS_20261215.csv.
- Schema/procedures da cópia de teste: AUD-702 e R100.

## Conclusão

O contrato de outputs para o caminho normal de execução está mais bem determinado. A lacuna de NULL numérico foi reduzida para falhas de execução e divergências de versão/provider. Não há razão para introduzir fallback novo no adapter. Os testes offline podem afirmar os sentinels conhecidos sem acessar SQL Server.

Análise estática de fontes versionadas. Nenhum banco acessado ou modificado; nenhum binário/OCX/ActiveX executado.
