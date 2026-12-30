# AUD-713 — Reavaliação da referência sp_Creditos no formulário VB6

Data: 2026-12-30  
Branch de registro: docs/aud-242-form-descriptor-20261228  
Branch da fonte recuperada: `audit/dbbingo-origem-2004-20261215`  
Arquivo: `decompiler/02_CODIGO_RECUPERADO/frmSorteioRandomico.frm`  
Blob SHA: `325dc3fa76db877deacc3b7f3f4dc51d362e2840`

## 1. Objetivo

Reexaminar o achado AUD-712 à luz do contexto integral do procedimento `Proc_15_48_4D7D70`, VA `004D7D70`, evitando confundir metadados de formulário com binder ADO.

## 2. Leitura estática do procedimento

O trecho começa com prólogo de procedimento VB6 e inicializa um array Variant por `__vbaRedim`. A rotina preenche elementos com nomes e valores/referências de propriedades/campos de um objeto. Entre os nomes presentes estão `Fl_AguardandoInicio`, `Fl_Pausa`, `ID_Rodada`, `Cd_Rodada`, `TipoRodada`, `StatusRodada`, `matBolasSorteadas`, `QtBolaSorteada`, `NBolaAtual`, `qryAtu_DtHrSorteio`, `sp_Creditos`, `TextoEmail_HTM`, `TextoEmail_TXT` e `qryRodada_EmailGanhador`.

A string `sp_Creditos` é escrita como literal em um slot do array (posição de índice 0x2C no vetor local, conforme o índice de loop codificado) e aparece adjacente à captura de uma referência do objeto no offset `+0xA8). Em seguida o procedimento continua a preencher slots e entrega o array para o helper de inicialização/descrição do objeto. Não há chamadas identificáveis a `ADODB.Command.CreateParameter`, coleção `Parameters.Append`, setter de `CommandText` ou invocação `Execute` nesse trecho.

A presença de outros nomes de queries e campos de formulário no mesmo vetor reforça que `sp_Creditos` está ali como nome de membro/descritor, e não como evidência isolada de chamada SQL.

## 3. Revarredura do formulário

Na fonte recuperada inteira (42.145 linhas), os únicos hits textuais de termos ADO/execução usados na busca (`sp_Creditos`, `sp_BonusCompraConversao`, `CartelasVendidas`, `LogContaPremiacao`, `PremiosGanhos`, `CreateParameter`, `Parameters`, `Execute`, `CommandText`, `CommandType`) são os dois locais do literal `sp_Creditos`: VA aproximado `004B5A67` no fluxo de inicialização e VA `004D872F` no vetor de descritores. O primeiro local também é uma atribuição de literal/descritor, não prova execução. A varredura não encontrou os nomes das outras procedures/tabelas no formulário.

A busca não exclui execução por chamadas late-bound genéricas, dispatch sem strings, outro módulo, outro formulário ou helper externo. Portanto a conclusão correta é “callsite não localizado”, e não “a aplicação nunca chama”.

## 4. Correção de AUD-712

A versão anterior de AUD-712 atribuiu indevidamente ao trecho:
- CommandType numérico 4 e CommandText `sp_Creditos`;
- coleção Parameters e seis parâmetros nomeados;
- tipos/direções/tamanhos ADO;
- configuração em Form_Load.

Essas alegações são retiradas. Os códigos numéricos lidos em variantes do vetor são tags/valores do descritor e não foram demonstrados como enums ADO. AUD-712 foi substituída por aviso de correção, sem reutilizar a tabela anterior.

## 5. Reconcilição com as evidências SQL e triggers

Os corpos SQL preservados em `work/full-schema-legacy-regressions-20261223` continuam descrevendo `sp_Creditos` e `sp_BonusCompraConversao`, e `tr_SacaPremiacao` contém a chamada SQL a essas procedures no ramo `TipoOperacao=1`. Isso é evidência do caminho server-side dentro da trigger, não do binder/callsite VB6 que insere `LogContaPremiacao`.

O teste downstream versionado cobre saque `TipoOperacao=4`, não conversão `TipoOperacao=1`. O fluxo VB6 de venda, conversão e baixa continua sem callsite independente demonstrado.

## 6. Consequências para os projetos

- VB6: manter o shell sem binder/adapters de venda/conversão; registrar `sp_Creditos` somente como literal em metadado/descritor do formulário.
- C#: manter os wrappers existentes como thin adapters apenas para lifecycle já comprovado; não acrescentar métodos de crédito, venda ou conversão.
- Python/Qt: não adicionar lógica de venda, prêmio, saldo, imposto ou bônus.
- Testes: não afirmar cobertura de conversão nem executar SQL nesta etapa.

## 7. Próximos artefatos necessários para conclusão funcional

1. Callsite independente que cria/insere `CartelasVendidas` ou `LogContaPremiacao`.
2. Cadeia de dispatch/slot COM com IID, typelib, assinatura e tipo de invocação verificados.
3. Binder ADO efetivo, se existir, com valores e direções observáveis.
4. Evidência de teste isolado de `TipoOperacao=1`, inclusive bônus ativo/inativo e limites.
5. Identificação dos eventos/formulários de caixa/venda e dos módulos compartilhados que podem conter a invocação.

## 8. Segurança

Leitura estática apenas. Não foram carregados executáveis, DLLs, OCXs, ActiveX ou typelibs; nenhum banco foi acessado; nenhum SQL, PowerShell, build ou teste foi executado. Nenhuma alteração funcional foi feita.
