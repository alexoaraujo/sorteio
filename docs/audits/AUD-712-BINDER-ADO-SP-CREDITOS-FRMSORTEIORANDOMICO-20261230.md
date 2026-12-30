# AUD-712 — Correção de classificação: string sp_Creditos em frmSorteioRandomico

<badge>SUPERSEDED</badge>

Data: 2026-12-30  
Branch: docs/aud-242-form-descriptor-20261228  
Fonte examinada: `audit/dbbingo-origem-2004-20261215:decompiler/02_CODIGO_RECUPERADO/frmSorteioRandomico.frm`  
Blob SHA da fonte: `325dc3fa76db877deacc3b7f3f4dc51d362e2840`

## Correção obrigatória

A interpretação publicada inicialmente nesta auditoria estava incorreta. O trecho VA `004D7D70`–`004D89C8` não demonstra configuração de um comando ADO, criação de `Parameters`, nem chamada de `sp_Creditos`. A string `sp_Creditos` aparece como um literal em um vetor de pares/metadados construído por `Proc_15_48_4D7D70`.

O procedimento:
- redimensiona um array Variant com `__vbaRedim`;
- preenche posições com nomes textuais e valores/referências do objeto de formulário;
- inclui nomes como `Fl_AguardandoInicio`, `ID_Rodada`, `Cd_Rodada`, `TipoRodada`, `StatusRodada`, `NBolaAtual`, `qryAtu_DtHrSorteio`, `sp_Creditos`, `TextoEmail_HTM` e `qryRodada_EmailGanhador`;
- no trecho de `sp_Creditos`, grava o literal em uma posição do array e associa o valor/referência correspondente ao offset `+0xA8` do objeto;
- finaliza construindo/transferindo o array e liberando temporários.

O padrão é consistente com inicialização de descritores/propriedades do objeto de formulário, não com uma sequência ADO. Os offsets `+0xA4`/`+0xA8` vistos nessa rotina não podem ser reinterpretados como objeto Command ADO sem evidência independente.

## Alegações retiradas

Ficam retiradas, sem ressalva, as alegações anteriores de que:
1. `Form_Load` configura `CommandType=4` e `CommandText='sp_Creditos'`;
2. há criação de seis parâmetros `Cd_Jogador`, `Qt`, `Valor`, `ID`, `Obs`, `Cd_Usuario`;
3. os códigos numéricos de tipo/direção/tamanho registrados na versão anterior descrevem parâmetros ADO;
4. o trecho confirma binder ADO de `sp_Creditos`.

A tabela anterior de tipos/direções/tamanhos não deve ser usada como evidência e não deve orientar implementação.

## Resultado após correção

No formulário recuperado examinado, a única ocorrência localizada de `sp_Creditos` é o literal acima, dentro da rotina de construção de descritores. A varredura do arquivo não encontrou chamadas textuais a `CreateParameter`, `Parameters`, `CommandText`, `CommandType`, `Execute` ou `sp_BonusCompraConversao`. Isso não prova ausência em outros módulos/formulários ou em chamadas late-bound sem strings, mas não permite atribuir um callsite.

A assinatura SQL de `sp_Creditos` continua sendo evidência do corpo SQL na branch de testes/evidências; não é um contrato de invocação VB6. Não existe base suficiente para atualizar binder, parâmetros efetivos, direção, copyback, transação ou adapter.

## Consequência

AUD-712 é substituída por esta correção e deve ser lida apenas como registro do erro de classificação. AUD-713 passa a ser a referência válida. Não houve alteração funcional em VB6, C# ou Python, nem execução de binários, SQL, build ou testes.
