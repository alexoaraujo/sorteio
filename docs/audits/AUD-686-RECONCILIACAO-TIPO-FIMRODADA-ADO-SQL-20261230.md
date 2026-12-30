# AUD-686 — reconciliação da divergência FimRodada ADO versus SQL — 2026-12-30

## Evidências confrontadas

- `docs/audits/AUD-365-RECUPERACAO-CONTRATO-ADO-CALLSITE-SP-SORTEIO-20261229.md`: o binder VB6 `Proc_11_0_49EF10` cria o parâmetro de saída `FimRodada` como `adInteger` (código ADO 3), saída `arg_20`.
- `python_qt/ado_contracts.py`: preserva fielmente o contrato do cliente VB6, `FimRodada/adInteger/OUTPUT`.
- `docs/audits/AUD-640-TESTES-CONTRATO-SP-SORTEIO-CSHARP-20261230.md`: a assinatura SQL exportada de `dbo.sp_SORTEIO` declara `@FimRodada smallint OUTPUT`; o harness C# constrói `SqlDbType.SmallInt`.
- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/SorteioRepository.cs`: usa `SqlDbType.SmallInt` para o parâmetro de saída e converte o valor para a representação booleana VB6.
- `reconstruction/sorteio_python/src/sorteio_frame_4d0750/repository.py`: usa variáveis locais SQL `smallint` no batch de chamada e lê o valor retornado como booleano VB6.
- `python_qt/tests/test_ado_inventory.py`: valida a representação ADO do cliente legado, não a assinatura SQL Server.

## Reconciliação

A diferença não é uma simples divergência entre os três projetos: são duas camadas contratuais distintas.

1. **Camada cliente VB6/ADO:** `FimRodada` é declarado como `adInteger` no binder, com saída por referência.
2. **Camada SQL Server:** `@FimRodada` é declarado como `smallint OUTPUT` na definição SQL documentada em AUD-365/AUD-640.
3. **Adapters novos:** C# e Python usam a largura/tipo SQL `smallint` no lado da chamada e convertem o resultado ao domínio booleano compatível com VB6.

A coexistência desses tipos é uma divergência histórica ADO x SQL explicitamente registrada em AUD-365. Não é correto alterar o inventário ADO para `adSmallInt`, nem modificar a assinatura SQL para `int`, sem validação do binding e copyback no SQL Server isolado. A compatibilidade efetiva do provider e a conversão de retorno precisam de teste controlado com a definição primária da procedure.

## Estado dos projetos

- **VB6/ADO inventory:** manter `adInteger` para representar o binder efetivamente observado.
- **C#:** manter `SqlDbType.SmallInt` enquanto a fonte SQL exportada documentada continuar sendo a referência da assinatura do servidor.
- **Python:** manter a variável de saída `smallint` e a conversão VB6 atual, sem inferir que o driver reproduz o copyback ADO original.
- **Python/Qt:** o teste `test_sp_sorteio_matches_recovered_vb6_binder_contract` deve continuar testando o contrato ADO, não ser alterado para imitar o tipo SQL.

## Pendências para fechar a compatibilidade

1. Recuperar e versionar a definição primária exata de `dbo.sp_SORTEIO` com hash e proveniência.
2. Reproduzir em SQL Server descartável a chamada ADO `adInteger OUTPUT` contra parâmetro SQL `smallint OUTPUT`, verificando binding, valor, sinal e copyback.
3. Comparar o resultado com SqlClient `SmallInt` e com o caminho ODBC do Python.
4. Registrar versões dos providers e resultados sem usar banco de produção.

## Segurança e validação

Nenhum tipo foi alterado nesta auditoria. Nenhum SQL foi executado, nenhuma conexão foi aberta, nenhum build/teste foi executado. A conclusão é reconciliação estática de evidências previamente documentadas; não afirma compatibilidade dinâmica.
