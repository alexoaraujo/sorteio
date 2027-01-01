# AUD-458 — Controles operacionais Pause/Play/Cancelar

Data: 2026-12-30
Branch: `docs/aud-242-form-descriptor-20261228`

## Fonte e evidência

Fonte estática: `Sorteio/decompile/Sorteio.bas`, blob `633dd994a7db6d281533b3d517be53262a5ba8e3`.

- `cmdCancelar_UnknownEvent_9`, VA `004B0420`: chama `frmSorteioRandomico.Proc_15_18_4B0730(Me, 10, 1)`.
- `Proc_15_18_4B0730`, VA `004B0730`: possui fluxo de confirmação textual de interrupção; no caminho confirmado, desativa `tmrSorteio.Enabled` em `004B08E6`. O procedimento também contém operações COM em vtable offsets `+0x6C`, `+0x8C`, `+0x7C` e `+0x1C8`, sem contrato/IID independente.
- `cmdPause_UnknownEvent_9`, VA `004B2140`: executa chamadas `AutoSize` e invoca vtable em `+0x54` e `+0x1C8`. Não há identificação segura dos objetos/interfaces ou efeito de negócio dessas chamadas.
- `cmdPlay_UnknownEvent_9`, VA `004B2610`: testa um campo de 16 bits em `[edx+0x36]`, manipula propriedades associadas a `Situacao` e `Dt`, mostra diálogos para continuação da venda ou início de rodada e chama `Proc_15_19_4BA3C0`. O slot e os campos não têm contrato completo.
- `cmdConfRodada_UnknownEvent_9`, VA `004B12A0`: abre `frmConfigGeralRodada` com argumento modal. O designer desse formulário não foi recuperado.

Os nomes `UnknownEvent_9` são nomes de trabalho da decompilação, não prova do evento original (Click/Change/etc.).

## Atualizações nos três projetos

- VB6: atualizado `reconstruction/sorteio_vb6/README.md`; o shell e DTO permanecem sem controles/eventos inventados.
- C#: atualizado `reconstruction/sorteio_csharp/README.md`; o adaptador SQL/CLI não recebeu uma máquina de estados de UI não comprovada.
- Python: atualizado `reconstruction/sorteio_python/README.md`; os repositórios SQL não receberam flags/métodos Pause/Play/Cancelar sem contrato.

Os três readbacks foram feitos após os commits:
- VB6 README: commit `9e7077a5a0235459a7c0fd635238a820ed3e27ac`, blob `ee770131ee41146963d20f463e1cb926f4e22ccb`, 47 linhas.
- C# README: commit `5e00febe80cd0437aa7a1d0f51aa49834d64ddb8`, blob `95bbfdcf84b19b2e852b2a8ceecbd69d430c0fbd`, 34 linhas.
- Python README: commit `2c344599e6fde33990a4b409632b74c84be92b41`, blob `b85f011c167c7f01dc6f04c1a6b9c75f5ba4414c`, 40 linhas.

## Decisões e pendências

1. Não mapear os handlers para eventos VB6 nativos até recuperar designers/typelib.
2. Não inferir estado Pause/Resume a partir de `AutoSize` ou dos offsets COM.
3. Não inferir que o parâmetro SQL `@Cancelar INT` aceite somente 0/1 ou represente diretamente o botão legado.
4. Recuperar o formulário `frmConfigGeralRodada`, IID/typelib dos objetos chamados e documentação do contrato antes de implementar paridade funcional.
5. Manter UI e adaptadores SQL desacoplados; nenhum DML novo foi introduzido.

## Segurança e validação

Somente leitura estática de arquivos versionados e atualização documental por GitHub na branch de auditoria. Nenhum executável legado, OCX/ActiveX, DLL de runtime ou banco foi carregado/acessado. Nenhuma compilação ou teste foi executado nesta rodada. `main` não foi alterada e nenhum merge foi realizado.


### Cancelar - ADO contract refinement (AUD-918)

No ramo de interrup??o, `Proc_15_18_4B0730` chama `qryBINGO.Proc_11_12_4AA570` (`sp_InterrompeRodada`) em `004B0D9A`, passando `Me+0x70` como ?nico argumento. O binder usa `ID_Rodada` adInteger/Input/size 4. `tmrSorteio.Enabled` ? desativado antes, em `004B08E6`. N?o foi recuperado o corpo SQL nem os efeitos transacionais; veja AUD-918.


### Cancelar - Programacao status update (AUD-919)

Before `sp_InterrompeRodada`, the cancellation routine executes `UPDATE Programacao SET Situacao = ? WHERE Data = ?` with `Situacao=6` and the selected Date. This is `adCmdText`; `sp_AtualizaSituacaoProgramacao` is error-context text only. The meaning of status 6 remains unverified. See AUD-919.


### Timer / restart ADO binders (AUD-920)

`tmrIniSorteio_Timer` calls `sp_AtuTempoRodada` with `ID_Rodada` from `Me+0x70`. `IniciaRodada` conditionally calls `sp_RestartaVendaRodada` with the same input when `arg_C != 0`, then refreshes `ProximaProgramacao`. Both binders use one `adInteger`/Input/size-4 parameter; their server-side bodies remain unknown. See AUD-920.


### tmrIniSorteio_Timer schedule transitions (AUD-921)

The timer event computes seconds from global Date `[004DC284]` to `Me+0x44`. Its `<1` branch displays `"O sorteio previsto para ... n?o foi realizado."`, sets `Rodadas.Fl_Interrompida=-1`, updates Programacao status 2, and calls `ProximaProgramacao`. The other branch displays `"Rodada N? ... p/o in?cio do sorteio"`, updates Programacao status 3, enables `tmrSorteio`, and calls `sp_AtuTempoRodada`. Status values 2/3 are raw; their business meaning is unverified. See AUD-921.


### tmrIniSorteio_Timer Qt gate correction (AUD-921)

When `DateDiff < 1`, the event reads `rsQtJogadorRodada.Qt` (`Count(Distinct Cd_Jogador)`) and compares it with 2. `Qt>=2` skips `AtuInfoRodada`, sets `Programacao.Situacao=3`, and enables `tmrSorteio`; `Qt<2` calls `AtuInfoRodada`, displays the not-realized message, sets `Rodadas.Fl_Interrompida=-1` and `Programacao.Situacao=2`, then refreshes `ProximaProgramacao`. The separate `DateDiff>=1` branch displays the countdown and calls `sp_AtuTempoRodada`. See AUD-921.


### AtuInfoRodada / VerValoresVenda UI data flow (AUD-922)

On the timer's `Qt<2` branch, `AtuInfoRodada` loads round ID/code/type from the Recordset into form offsets `+0x70/+0x74/+0x78`, updates `lblRodada` and `lblTipoRodada`, and invokes `VerValoresVenda` (target `004BF5E0`, alias candidate). The renderer maps `Vl_Cartela`, `Vl_Linha`, `Vl_Bingo`, `Vl_Acumulado`, `Vl_SuperBingo`, `Qt_BolaMaxima`, `CartelaInicial`, `CartelaFinal`, `QtCartelas`, and `QtJogadores` to their labels. Monetary values use `R$ ` / `#0.00`. See AUD-922.
