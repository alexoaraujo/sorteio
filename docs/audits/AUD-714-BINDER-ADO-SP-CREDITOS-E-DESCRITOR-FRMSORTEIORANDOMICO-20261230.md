# AUD-714 — Binder ADO de sp_Creditos e separação do vetor de descritores

Data: 2026-12-30  
Branch de registro: docs/aud-242-form-descriptor-20261228  
Branch de fonte recuperada: audit/dbbingo-origem-2004-20261215  
Fonte: decompiler/02_CODIGO_RECUPERADO/frmSorteioRandomico.frm  
Blob SHA: 325dc3fa76db877deacc3b7f3f4dc51d362e2840

## 1. Conclusão corrigida

O formulário recuperado contém efetivamente um binder ADO de preparação para `sp_Creditos` em `Form_Load`, VA inicial aproximado `004B4F50`. A configuração ocorre no bloco VA `004B58EC–004B6407`. Esse bloco deve ser distinguido de `Proc_15_48_4D7D70` (VA `004D7D70`), que constrói um vetor de descritores/propriedades e também contém o literal `sp_Creditos`. A análise anterior AUD-713 confundiu o segundo bloco com a única ocorrência relevante e deixou passar o primeiro; AUD-713 fica supersedida por esta correção.

## 2. Evidência de preparação ADO

Em Form_Load:
- VA `004B5906`: instancia objeto COM e armazena referência no campo `arg_8 + 0xA8`.
- VA `004B5A0E`: passa valor numérico 4 para chamada de setter via vtable `+0x50`, consistente com `CommandType`.
- VA `004B5A67`: passa literal `sp_Creditos` para setter via vtable `+0x30`, consistente com `CommandText`.
- VA `004B5AC3` e seguintes: obtém coleção via vtable `+0x4C`; chamadas `+0x48` criam parâmetros; chamadas `+0x28` acrescentam à coleção.
- VA de criação e parâmetros observados:

| Nome | CreateParameter VA | Tipo numérico | Direção numérica | Tamanho |
|---|---:|---:|---:|---:|
| Cd_Jogador | 004B5B81 | 3 | 1 | 4 |
| Qt | 004B5D0C | 3 | 1 | 4 |
| Valor | 004B5E97 | 5 | 1 | 0 |
| ID | 004B6022 | 16 | 1 | 0 |
| Obs | 004B61B3 | 200 | 1 | 255 |
| Cd_Usuario | 004B6341 | 129 | 1 | 4 |

Os argumentos de valor inicial também são passados ao CreateParameter: os primeiros quatro são variantes numéricos (zero para os três primeiros e um para ID, conforme os valores imediatos/VT observados); Obs e Cd_Usuario usam variantes de string. Esses valores são valores de criação, não prova de valor efetivo no momento de uma execução futura.

## 3. Limite da evidência

A rotina prepara o objeto e a coleção de parâmetros, mas a inspeção integral do formulário não identificou um Execute/ExecuteNonQuery que use o campo `+0xA8` para `sp_Creditos`, nem atribuições posteriores aos seis parâmetros nesse campo. O fato de existir binder preparado não demonstra que a procedure seja executada, em qual evento, com quais valores finais, nem a transação/commit. O campo +A8 é acessado no setup e a rotina encerra; a ocorrência em VA 004D872F é independente e pertence ao vetor de descritores.

A ausência de chamada no formulário examinado não prova ausência em outros módulos, forms, dispatch late-bound ou componente externo. Portanto o estado é: **binder de preparação confirmado; callsite de execução e valores finais não localizados**.

## 4. Compatibilidade com a assinatura SQL

A assinatura SQL preservada na branch `work/full-schema-legacy-regressions-20261223` é `@Cd_Jogador int, @Qt int, @Valor float, @ID tinyint, @Obs varchar(255), @Cd_Usuario char(4)`. A lista de nomes, tipos numéricos e tamanhos do Form_Load é compatível em forma com essa assinatura. Os códigos numéricos ADO são preservados sem depender de enum name não verificado; não inferir conversão, coerção ou comportamento do provider além do observado.

## 5. Consequência para os projetos

Registrar o binder de preparação no crosswalk VB6. Não adicionar método de venda/crédito ao C# nem Python até localizar execução, atribuição dos valores e callsite. O caminho `tr_SacaPremiacao.TipoOperacao=1` continua sem teste comportamental; a trigger server-side chamar procedures não prova como o formulário chama ou insere o registro de log.

## 6. Execução e segurança

Leitura estática de fonte recuperada/decompilada e dos módulos analíticos versionados. Nenhum executável, DLL, OCX, ActiveX ou typelib foi carregado; nenhum banco/SQL/PowerShell/build/teste foi executado. Nenhuma lógica funcional foi alterada.
