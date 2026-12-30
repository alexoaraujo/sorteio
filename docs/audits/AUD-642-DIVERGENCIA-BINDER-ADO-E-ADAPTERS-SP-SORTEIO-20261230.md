# AUD-642 — Divergência entre binder ADO legado e adapters de dbo.sp_SORTEIO
Data: 2026-12-30

## Identidade
Repositório: `alexoaraujo/sorteio`
Branch autorizada: `docs/aud-242-form-descriptor-20261228`
HEAD verificado: `5fc4a158459bff89783e2bc61be14d2c4983b4a4`

## Evidências versionadas comparadas
1. `python_qt/ado_inventory.py`, blob `2d6e887ada10675d5bb65942d238bdec4358df31`, registra o binder VB6 `sp_SORTEIO` no VA `0x0049EF10` com:
   - `ID_Rodada`: adInteger/Input
   - `BolaSorteada`: adUnsignedTinyInt/Input
   - `Fl_Cancelar`: adInteger/Input
   - `Cd_Jogada`: adInteger/Output
   - `Qt_JogadoresParaBater`: adInteger/Output
   - `Cartela`: adVarChar/Output/255
   - `FimRodada`: adInteger/Output
2. `reconstruction/sorteio_python/src/sorteio_frame_4d0750/repository.py`, blob `b46386bf5d77b85cd9108f47ef4b780e55d11ecb`, constrói SQL nomeado com `@Cancelar` e variável de saída `@FimRodada smallint`.
3. `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Database/SorteioRepository.cs` usa `@Cancelar` como SqlDbType.Int e `@FimRodada` como SqlDbType.SmallInt.
4. O harness C# AUD-640 testa exatamente os nomes/tipos implementados no adapter. Esse teste verifica consistência interna do código, não confirma o binder ADO legado.

## Divergências
- Nome do parâmetro de cancelamento: `Fl_Cancelar` no inventário ADO versus `@Cancelar` nos adapters Python/C#.
- Tipo ADO de `FimRodada`: `adInteger` no inventário VB6 versus `smallint` nos adapters.
- A ordem e quantidade dos sete parâmetros coincidem, mas isso não resolve nome, tipo efetivo, alias ou conversão do binder.
- O contrato SQL Server formal precisa ser comparado com o binder COM/ADO decompilado e com o caminho de copyback antes de decidir qual representação deve prevalecer.

## Interpretação segura
Os nomes registrados pelo binder podem ser nomes locais da coleção ADO, nomes formais da procedure ou aliases usados no wrapper; o inventário disponível não autoriza concluir qual interpretação é correta. Da mesma forma, a diferença adInteger/smallint pode refletir conversão no binder, assinatura SQL ou informação incompleta do snapshot. Não presumir que os parâmetros são equivalentes por posição.

## Ação recomendada
1. Reexaminar o pseudocódigo e as referências do binder VA `0x0049EF10`, incluindo construção da coleção, nomes, direção, tipo e copyback.
2. Confrontar com a definição SQL exportada de `dbo.sp_SORTEIO` no snapshot identificado, sem executar a procedure.
3. Registrar separadamente assinatura formal SQL e metadados ADO observados.
4. Só então decidir se os adapters devem usar `Fl_Cancelar`, `@Cancelar`, `int` ou `smallint`. Atualizar testes para refletir evidência independente, não para validar a hipótese existente.
5. Repetir build e testes offline após qualquer correção.

## Segurança e limites
Auditoria estática de arquivos versionados. Nenhuma conexão SQL, execução de procedure, binário legado, DLL, OCX, ActiveX ou Registry foi utilizado. Nenhum código de produção foi alterado nesta etapa.
