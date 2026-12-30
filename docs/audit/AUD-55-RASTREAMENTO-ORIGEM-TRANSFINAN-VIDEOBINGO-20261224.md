# AUD-55 — Rastreamento da origem de TransFinan e integração VideoBingo — 2026-12-24

## Escopo
Continuação somente leitura da busca pela rotina que cria registros em `dbo.TransFinan` e alimenta o retorno TecBan. Nenhum banco original, executável ou registro COM foi alterado.

## Evidências novas

1. O projeto VB6 em `Nova pasta/Project.vbp` referencia `envJogoBingo.dsr` como Designer e módulos/forms recuperados. O log de carregamento registra que o CLSID `{C0E45035-5775-11D0-B388-00A0C9055D8E}` não foi carregado; o Data Environment permanece bloqueado.
2. Busca literal em fontes/exportações VB6 por `TransFinan`, `CdPedido`, `AuxTecBan` e `ChequeEletronico` não encontrou call-site correspondente. A busca de `CommandText` encontrou comandos ADO em `qryBINGO.bas`, `frmSorteioRandomico.frm` e `frmProgramacao.frm`, mas os trechos visíveis são do fluxo de rodada/programação, não da criação financeira TecBan.
3. A busca por `INSERT INTO` em módulos VB6 encontrou inserção de `Programacao` no formulário de programação. Não foi encontrado `INSERT INTO TransFinan` nos artefatos VB6 pesquisados.
4. Evidência independente já documentada em `decompiler/analysis/VideoBingo-REA-Analysis.md`: rotina no endereço `0x110348f0` é classificada como inclusão e consulta de transação financeira; o procedimento observado no cliente é `sp_InsereTransFinan`, seguido por consulta de `TransFinan` com junções a `CadConta` e `Jogador`.
5. `VideoBingo-REA-Readback-2026-12-18.md` registra parâmetros ADO observados para `sp_InsereTransFinan`: `Cd_Transacao` (saída), `Cd_Jogador`, `Valor`, `Cd_CanalGerador` e `Cd_Usuario`. O mesmo relatório explicita que isso é contrato observado no cliente, não definição T-SQL instalada.
6. O relatório de readback informa que o dump histórico `dbBingo.sql` e o catálogo preservado não contêm corpos de procedures. O corpo de `sp_InsereTransFinan` ainda não foi obtido; não há prova de que a procedure seja responsável especificamente pelos pedidos TecBan.

## Interpretação técnica

- A origem de `TransFinan` no fluxo de VideoBingo tem uma pista concreta: chamada de `sp_InsereTransFinan` no binário VideoBingo, endereço `0x110348f0`.
- Isso não fecha a origem de `TransFinan` no fluxo de pagamento TecBan do Sorteio. A trigger `tr_RetornoTecBan` consome `AuxTecBan.CdPedido`, localiza `TransFinan` por `Cd_Transacao` e processa o retorno; os fontes VB6 examinados não expõem o produtor dessa linha.
- Não assumir que `CdPedido = Cd_Transacao` apenas pelo nome ou pelo join da trigger. A equivalência precisa ser provada pelo contrato de integração e por teste isolado.
- Não adicionar `Dt_Retorno` ao schema principal nem substituir por `Dt_Liberacao`, `Dt_Confirmacao` ou `Dt_Credito`. A incompatibilidade continua sendo gate de reconciliação.

## Próximos gates

1. Recuperar o binário e o schema corretos do VideoBingo; obter a definição instalada de `sp_InsereTransFinan` ou exportar seu corpo de uma cópia restaurada e compatível.
2. Inspecionar o fluxo em torno do endereço `0x110348f0` e confirmar valores/direções dos parâmetros e a chamada efetiva.
3. Identificar o produtor TecBan de `AuxTecBan` e o vínculo contratual entre `CdPedido` e `Cd_Transacao`.
4. Só então criar fixture compatível em banco descartável para replay, multirow, concorrência e rollback de `tr_RetornoTecBan`/ `tr_Pagto`.
5. Preservar o estado atual: nenhum patch permanente SQL aplicado; bancos originais sem writes; `C:\loto\Sorteio.exe` intacto.

## Resultado desta etapa

A investigação avançou de uma busca sem call-site TecBan nos exports VB6 para uma rotina concreta de inclusão de transação no cliente VideoBingo (`0x110348f0` / `sp_InsereTransFinan`). A definição SQL e a relação causal com o retorno TecBan permanecem pendentes; não se declara fechamento do fluxo.
