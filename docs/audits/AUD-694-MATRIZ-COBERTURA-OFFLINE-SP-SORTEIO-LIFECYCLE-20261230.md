# AUD-694 — Matriz estática de cobertura offline: sorteio e lifecycle

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`

## Método

Inspeção estática dos testes e adapters C#/.NET e Python. Nenhum teste, build, provider, conexão, SQL ou procedure foi executado nesta auditoria.

## C# — evidência de cobertura no código

Arquivos inspecionados:
- `Sorteio.Frame4D0750.Tests/Program.cs` (88 linhas).
- `Database/SorteioRepository.cs` (63 linhas).
- `Database/RoundLifecycleRepository.cs` (62 linhas).

O harness de console:
- verifica despacho dos três adapters lifecycle, nome da procedure, parâmetro `@ID_Rodada`, ID e propagação do `CancellationToken`;
- verifica propagação de exceção do seam lifecycle;
- cria `SqlConnection` local e `SqlCommand` sem abrir a conexão;
- verifica nome/tipo do comando `dbo.sp_SORTEIO`, sete parâmetros, tipos/direções, tamanho 255 de `@Cartela`, mapeamento de outputs e `DBNull` em `Cartela`.

Limites:
- não testa SQL Server, provider, assinatura real, comportamento de `SET NOCOUNT`, número de linhas, transação, timeout ou cancelamento de I/O;
- não comprova o contrato COM/ADO original nem resolve a divergência `FimRodada`;
- não verifica outputs nulos/ausentes para os demais parâmetros nem overflow de cada saída;
- o token cancelado é encaminhado ao seam fake; não testa cancelamento real durante `OpenAsync`/execução.

## Python — evidência de cobertura no código

Arquivos inspecionados:
- `tests/test_lifecycle_repository.py` (89 linhas).
- `tests/test_repository_contract.py` (103 linhas).
- `src/sorteio_frame_4d0750/lifecycle_repository.py` (64 linhas).
- `src/sorteio_frame_4d0750/repository.py` (88 linhas).

Os testes com mocks cobrem:
- allowlist de três procedures lifecycle, validação de connection string e IDs;
- chamadas ODBC esperadas e `autocommit=True`;
- fechamento de cursor/conexão em sucesso e exceção;
- SQL textual do adapter `sp_SORTEIO`, presença dos outputs e ausência de DML inline;
- limites de Int16/Int32, boolean VB6, bola e flag cancelar;
- mapeamento de um resultado fake e fechamento de recursos.

Limites:
- mocks não comprovam driver, servidor, execução, outputs reais, transação ou semântica de `rowcount`;
- o teste de sucesso `sp_SORTEIO` usa um row fake com `FimRodada=0`; não cobre `DBNull`/None nos outputs numéricos, retorno sem linha além do erro, nem resultados extremos;
- não há prova de compatibilidade do `EXEC ... OUTPUT` e do `SELECT` subsequente com a procedure original, pois a fonte SQL primária não foi recuperada;
- `autocommit=True` permanece decisão do adapter, não evidência da fronteira transacional VB6.

## Conclusão e decisão

A cobertura offline é útil para contratos locais, validação de entrada, despacho e limpeza de recursos. Ela não equivale a teste de integração nem comprova compatibilidade de banco/COM. Não alterar adapters ou ampliar tipos por suposição. Próxima melhoria segura é acrescentar testes unitários isolados para conversões e resultados-limite, desde que os casos sejam derivados de contratos já documentados; testes de provider/SQL ficam bloqueados até obter fonte primária e ambiente isolado autorizado.

## Integridade

Arquivos e blobs:
- C# tests `4221684054535ae41802361fe0f7f223f00cd3d1`.
- C# SorteioRepository `36a34c973e9f22202a157a007c95269c3d914b5c`.
- C# RoundLifecycleRepository `24bf4da54f1d3c4a4dcc5b1318de13c10ed2b49e`.
- Python lifecycle tests `35d78ac21970e6c41cbbe2f7546cf656a37e2471`.
- Python repository tests `dd1653b17b1a09dd753a3985cc1a6057beaf595b`.
- Python lifecycle adapter `158fdf268f3a3f4f609d8244e2bbc77e03fdb72e`.
- Python repository adapter `b46386bf5d77b85cd9108f47ef4b780e55d11ecb`.

Análise estática apenas. Sem execução de testes/build, SQL ou acesso ao banco.
