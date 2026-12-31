# AUD-773 — Origem da ConnectionString e configuração ADO (valores sensíveis redigidos) — 2026-12-30

## Objetivo

Identificar a origem estrutural do global `004DC0AC` consumido por `Proc_11_16_4ACC40`, sem reproduzir credenciais, hosts ou valores sensíveis embutidos no executável/export.

## Fontes

- `basRotinasBingo.bas`, blob `5ac2c72553da4c0ed3111c2d7a8dc7252e4cfb1d`.
- `qryBINGO.bas`, blob `9611d8c76bc6657c6c6f2aab93a6e7615ff6b147`.
- `frmProgramacao.frm`, blob `42e535ab11414f132102f91edf6b1a81dade9f61`.

## Procedimento 00485DD0

`Proc_5_0_485DD0` em `basRotinasBingo.bas` executa operações VB6 de configuração:
- `rtcGetSetting` para ler configurações persistidas;
- `rtcSaveSetting` para gravar valores padrão/normalizados;
- seção de configuração de conexão `Conexao`;
- chaves estruturais `User`, `Password`, `Nm_Server`, `Nm_Database) e `StrConexao`;
- montagem de uma connection string ODBC com os componentes `driver`, `server`, `UID`, `PWD` e `database`;
- chamada ao helper `004AE070` para transformação de valores de configuração/credenciais antes de sua utilização.

O procedimento contém valores de fallback embutidos para campos de conexão, inclusive dados de autenticação. **Os valores concretos foram intencionalmente omitidos deste relatório e não devem ser copiados para código moderno, documentação pública ou exemplos.**

## Ligação com a conexão ADO

A cadeia estática é:
1. `00485DD0` lê/normaliza configurações e constrói o valor armazenado em `StrConexao`/global de conexão.
2. `Proc_11_16_4ACC40` (`004ACC40`) obtém o global `004DC0A8` (Connection15).
3. Define `Provider = "SQLOLEDB"`.
4. Define `ConnectionString` a partir do global `004DC0AC`.
5. Chama `Connection15.Open`.
6. `Abre_rsGrid` atribui essa Connection15 ao `Recordset15.ActiveConnection`.

A ligação de objetos e os setters são estáticos; a abertura real da conexão não foi executada nesta auditoria.

## Risco de segurança

A presença de credenciais/fallbacks no código nativo representa risco de exposição caso os valores ainda sejam válidos. Não é possível afirmar, apenas por esta análise, que a credencial esteja ativa, que o servidor exista ou que o fallback seja usado em todas as instalações.

Recomendação operacional condicionada: se esses valores ainda forem aceitos por qualquer ambiente, tratá-los como expostos e planejar rotação controlada, remoção de credenciais hardcoded e migração para segredo gerenciado/identidade apropriada. Não testar credenciais nem abrir conexão como parte da reconstrução.

## Limites

- Não reproduzir usuário, senha, host, nome de database ou connection string completa.
- Não descrever/implementar o algoritmo do helper `004AE070` aplicado a credenciais; manter apenas o vínculo estrutural.
- Não afirmar que `rtcGetSetting`/ `rtcSaveSetting` representam necessariamente um caminho de registro específico sem validação adicional de runtime.
- Não afirmar que Connection15.Open foi bem-sucedido ou que houve acesso ao servidor.

## Próximas ações

1. Documentar o contrato de configuração sem armazenar valores sensíveis.
2. Identificar quais chaves são obrigatórias e quais possuem fallback, mantendo os valores redigidos.
3. Auditar `004AE070` apenas quanto a entradas/saídas e efeitos, sem reproduzir transformação de credenciais.
4. Garantir que os projetos Python/C# usem segredo externo e conexões parametrizadas, sem reaproveitar credenciais do binário.

## Salvaguardas

Nenhuma credencial, connection string completa ou host foi reproduzido. Nenhuma conexão foi aberta, nenhum segredo foi testado, nenhum SQL foi executado e nenhum banco foi acessado. Nenhum binário/COM/typelib foi carregado.
