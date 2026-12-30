# AUD-715 — Fluxo VB6 de compra de cartelas e binder sp_EfetivaCompraCartelas

Data: 2026-12-30  
Branch de registro: docs/aud-242-form-descriptor-20261228  
Branch da fonte VB6 recuperada: audit/dbbingo-origem-2004-20261215  
Branch do snapshot SQL de teste: work/full-schema-legacy-regressions-20261223

## 1. Fontes e integridade

| Artefato | Blob SHA |
|---|---|
| frmSorteioRandomico.frm recuperado | 325dc3fa76db877deacc3b7f3f4dc51d362e2840 |
| qryBINGO.bas recuperado | 9611d8c76bc6657c6c6f2aab93a6e7615ff6b147 |
| basBindersAuxiliaresRecuperados.bas (mock analítico) | d7a4a21b30d89b0ffbe42d667625e5452917b545 |
| dbo.sp_EfetivaCompraCartelas.StoredProcedure.sql | da9d4703a4b16f5716cbe314e368163ac54376a1 |
| dbo.sp_CompraCartelas.StoredProcedure.sql | 7b22afec04be770d01fcd27ca2b02cdd6fafadf7 |
| tr_AtualizaVendidas.sql (extração origem) | 64413fd37c824ef3bec5d347801e3eedf4aa41c7 |

O corpo de `sp_EfetivaCompraCartelas` é proveniente do snapshot SQL de teste e não foi comprovado byte a byte contra dbBingo_Origem_2004. A trigger `tr_AtualizaVendidas` tem proveniência de extração read-only da origem documentada separadamente. Os módulos `bas*Recuperados` são recortes analíticos/mocks e não o projeto original compilável.

## 2. Binder ADO efetivo no cliente

Em `qryBINGO.bas`, `Proc_11_7_4A5D70` prepara e executa `sp_EfetivaCompraCartelas`:
- VA `004A5D70`: entrada do binder.
- Usa cache de comando no objeto global `004DC138h + 0x40`; cria o comando quando a referência está vazia.
- Define CommandType numérico 4 e CommandText `sp_EfetivaCompraCartelas` (VA `004A5F69`).
- Cria e anexa quatro parâmetros Input:
  - `Cd_Jogador`: ADO type 3, size 4, valor de entrada Long (arg_C).
  - `Qt`: ADO type 3, size 4, valor de entrada Integer (arg_10).
  - `Fl_VendaAntecipada`: ADO type 3, size 4, valor de entrada Integer signed (arg_14).
  - `Fl_ProcessandoPreReserva`: ADO type 3, size 4, valor de entrada Integer signed (arg_18).
- Na reutilização do cache, atualiza os quatro valores por nome.
- Chama Command.Execute em VA `004A6655` no caminho de criação e em `004A6E5E` no caminho de reuso.
- O retorno VARIANT é copiado para o argumento de retorno da função; o uso semântico desse retorno pelos chamadores não está completamente identificado.

## 3. Call sites no formulário

O formulário recuperado contém dois callsites diretos para `Proc_11_7_4A5D70`:
- `Proc_15_22_4BE0F0`: call VA `004BE95A`.
- `Proc_15_23_4BF5E0`: call VA `004BF158`.

Ambos os callsites convertem `var_50` para Long (Cd_Jogador) e `var_60` para Integer (Qt) antes da chamada. Os valores escalares de flags observados imediatamente antes da primeira chamada são `var_CC=-1` e `var_D0=-1`; antes da segunda, `var_CC=0` e `var_D0=-1`. Pela ordem dos argumentos do binder, `var_CC` alimenta `Fl_VendaAntecipada` e `var_D0` alimenta `Fl_ProcessandoPreReserva`. Preservar como valores observados; não inferir o significado de negócio do contexto inteiro dos handlers apenas a partir desses dois valores.

A lista de chamadores no comentário de `qryBINGO.bas` também registra exatamente `004BE95A` e `004BF158`. O binder não é o mesmo que `sp_Creditos): este último é preparado em Form_Load, mas nenhum Execute/callsite foi localizado.

## 4. Reconciliação com o corpo SQL de teste

O snapshot SQL declara `sp_EfetivaCompraCartelas(@Cd_Jogador int, @Qt int, @Fl_VendaAntecipada int, @Fl_ProcessandoPreReserva int)`, compatível em nome, ordem e tipo geral com o binder observado. O corpo:
- verifica créditos do jogador e permite venda antecipada quando a flag é -1;
- seleciona a rodada de maior ID;
- para status abaixo de 10, aplica limite por jogador, disponibilidade de cartelas e créditos e insere `CartelasVendidas`;
- para status 10 ou superior, trata o ramo de pré-venda e insere `PreVenda`;
- contém espera em status 0 quando `Fl_ProcessandoPreReserva=0`;
- não declara transação explícita no texto examinado.

O wrapper SQL `sp_CompraCartelas` apenas define as duas flags como zero e delega a `sp_EfetivaCompraCartelas`. Os callsites VB6 identificados chamam diretamente `sp_EfetivaCompraCartelas`, não `sp_CompraCartelas`.

O corpo contém um ramo em que, após limitar `@Qt` a `@Qt_Disponivel`, calcula `@Qt_Faltante = @Qt - @Qt_Disponivel`; a ordem literal das atribuições torna o resultado zero nesse ramo. Registrar a expressão como observada, sem corrigir o SQL nem assumir intenção.

## 5. Relação com tr_AtualizaVendidas

No caminho SQL de status de rodada inferior a 10, a procedure insere `CartelasVendidas`; a trigger de origem `tr_AtualizaVendidas` então atribui a faixa de cartelas, atualiza contadores e, quando `Fl_VendaAntecipada=0`, debita créditos e registra `ContaCorrente`. Quando a flag é -1, o débito na trigger é omitido. Essa relação é sustentada pelo nome de tabela e pela coluna de flag compartilhada entre procedure e trigger; o corpo SQL da procedure continua sendo snapshot de teste, não origem comprovada.

## 6. Cobertura de testes e lacunas

O smoke downstream versionado instala as três triggers downstream e testa uma inserção sintética direta em `CartelasVendidas`, não chama `sp_EfetivaCompraCartelas`. O teste valida o efeito da trigger sobre venda normal (flag 0), não o binder VB6 nem os dois callsites. Não cobre flag -1, pré-venda, limites, concorrência, falhas do provider ou retorno VARIANT do Execute. A execução do script ocorreu em SQL Server 2008 R2 SP3 na cópia `dbBingo`; não foi repetida nesta auditoria.

## 7. Consequência para reconstrução

Há agora evidência suficiente para documentar o binder e os dois callsites de `sp_EfetivaCompraCartelas`, mas não para reproduzir a procedure SQL em código cliente nem implementar venda no C#/Python. Manter adapters sem lógica de domínio de venda; não alterar tipos nem normalizar flags antes de esclarecer provider/COM e os handlers completos. A semântica de `sp_Creditos` continua preparação ADO confirmada sem Execute/callsite encontrado.

## 8. Execução e segurança

Somente leitura estática de fontes e resultados já versionados. Não houve acesso a banco, execução de SQL/PowerShell, execução de binários VB6, carga de DLL/OCX/ActiveX, alteração de Registry, build ou teste. Nenhuma mudança funcional foi feita.

## 9. Retorno do Execute e caminho de erro

Nos dois chamadores, o Variant de retorno recebido em `var_70` é liberado logo após a chamada (VA `004BE97A–004BE988` e `004BF178–004BF186`), sem leitura de campos/valor no trecho observado. Portanto, o retorno de `Command.Execute` não é usado como resultado de negócio nesses callsites. O binder contém tratamento de erro VB6; no ramo de erro aparece o literal `sp_CompraCartelas` encaminhado ao helper genérico `004D89D0`. Esse ramo não prova uma segunda execução bem-sucedida de `sp_CompraCartelas`; deve ser tratado como tratamento/diagnóstico de erro até que o helper seja resolvido. A assinatura do wrapper SQL `sp_CompraCartelas(@Cd_Jogador int,@Qt int)` define flags 0/0 e delega a `sp_EfetivaCompraCartelas`, mas não há callsite VB6 direto independente para o wrapper no material examinado.
