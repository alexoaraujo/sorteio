# AUD-712 — Binder ADO de sp_Creditos em frmSorteioRandomico

Data: 2026-12-30
Branch de registro: docs/aud-242-form-descriptor-20261228
Branch de evidência VB6 recuperada: audit/dbbingo-origem-2004-20261215
Arquivo: decompiler/02_CODIGO_RECUPERADO/frmSorteioRandomico.frm
Blob SHA: 325dc3fa76db877deacc3b7f3f4dc51d362e2840
Proveniência: formulário recuperado/decompilado; não classificar como fonte autoral original byte a byte.

## 1. Evidência de preparação

No Form_Load (VA 004B4F50), o objeto guardado no campo de instância +0A8h é acessado, recebe CommandType numérico 4 e CommandText 'sp_Creditos'. Em seguida, o código obtém a coleção Parameters, cria parâmetros nomeados por chamadas repetidas e os adiciona à coleção. Isso confirma uma preparação ADO associada ao nome da procedure, mais forte que a ocorrência isolada de string no BAS.

| Parâmetro | DataType numérico passado | Direction numérica | Size numérico passado |
|---|---:|---:|---:|
| Cd_Jogador | 3 | 1 | 4 |
| Qt | 3 | 1 | 4 |
| Valor | 5 | 1 | 0 |
| ID | 16 | 1 | 0 |
| Obs | 200 | 1 | 255 |
| Cd_Usuario | 129 | 1 | 4 |

Os argumentos de criação incluem valores VARIANT iniciais; os trechos recuperados mostram zero para Cd_Jogador/Qt/Valor e um para ID, e constantes/strings para Obs/Cd_Usuario. Esses valores de inicialização não provam os valores efetivamente atribuídos antes da execução. Os códigos numéricos são preservados literalmente; não foram convertidos em enum names neste relatório.

## 2. Limite entre preparação e execução

O campo +0A8h é atribuído durante Form_Load e lido em seguida dentro do mesmo bloco para configurar o comando e seus parâmetros. A busca textual no formulário não encontrou outro acesso de leitura/escrita ao deslocamento +0A8h além dessa sequência e da inicialização em Proc_15_48_4D7D70; assim, o callsite efetivo de Execute/ExecuteNonQuery e as atribuições de valores permanecem não demonstrados. Não se pode afirmar que a procedure é chamada, em que evento, com quais valores finais, nem inferir transação/commit.

## 3. Reconciliação com SQL

O SQL disponível na branch work/full-schema-legacy-regressions-20261223 declara a assinatura @Cd_Jogador int, @Qt int, @Valor float, @ID tinyint, @Obs varchar(255), @Cd_Usuario char(4). Os seis nomes e os tipos numéricos passados pelo Form_Load são compatíveis em forma geral com essa lista, mas os códigos numéricos, valores, tamanhos e direções não devem ser tratados como validação de contrato completo sem resolver os símbolos ADO e a execução. A ordem observada no Form_Load é Cd_Jogador, Qt, Valor, ID, Obs, Cd_Usuario.

## 4. Consequência para a reconstrução

Atualizar o crosswalk VB6 para registrar o binder de preparação, mas não adicionar adapter funcional em VB6/C#/Python, pois o ponto de execução e os valores finais não estão provados. O caminho TipoOperacao=1 da trigger tr_SacaPremiacao continua sem teste comportamental. sp_BonusCompraConversao permanece sem referência textual identificada no formulário examinado.

## 5. Segurança e execução

Somente leitura estática de texto recuperado. Nenhum binário, OCX, ActiveX ou typelib foi carregado; nenhum banco foi acessado; nenhum SQL ou teste foi executado; nenhuma alteração funcional foi feita.
