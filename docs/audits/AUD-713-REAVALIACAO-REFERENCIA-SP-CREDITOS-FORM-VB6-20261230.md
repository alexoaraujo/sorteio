# AUD-713 — Reavaliação da referência sp_Creditos no formulário VB6

<badge>SUPERSEDIDA por AUD-714</badge>

Data: 2026-12-30  
Fonte: `audit/dbbingo-origem-2004-20261215:decompiler/02_CODIGO_RECUPERADO/frmSorteioRandomico.frm`  
Blob SHA: `325dc3fa76db877deacc3b7f3f4dc51d362e2840`

## Correção de escopo

AUD-713 examinou corretamente `Proc_15_48_4D7D70` (VA `004D7D70`): nessa rotina, `sp_Creditos` é literal dentro de vetor de descritores/propriedades, e não configuração ADO. Porém, a conclusão de que o formulário não contém binder ADO foi incorreta porque não examinou o bloco anterior de `Form_Load` (VA `004B4F50`).

O Form_Load cria e configura um objeto de comando para `sp_Creditos` em `004B58EC–004B6407`, incluindo CommandType, CommandText e seis parâmetros nomeados. Ver AUD-714 para VAs, tipos/direções/tamanhos e limites de inferência.

A conclusão correta é: **preparação ADO de sp_Creditos confirmada no Form_Load; execução efetiva, callsite posterior e valores finais não localizados**. AUD-713 não deve ser usada para afirmar ausência de binder; fica supersedida por AUD-714.

Nenhum banco, binário, DLL, OCX ou ActiveX foi acessado; nenhum SQL, build ou teste foi executado.
