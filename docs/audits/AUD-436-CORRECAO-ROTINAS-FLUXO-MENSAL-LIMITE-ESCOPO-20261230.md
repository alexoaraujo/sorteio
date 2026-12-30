# AUD-436 — Correção de identificação das rotinas do fluxo mensal e limite de escopo

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`  
Método: consulta somente leitura ao histórico versionado do relatório REV33 e ao índice de procedimentos do decompilado.

## Correção de identificação

A leitura das fontes distinguiu duas rotinas adjacentes, que não devem ser tratadas como uma só:

- `Proc_8_4_48F4B0`: auxiliar de formatação, referenciada no histórico como `Format$` e associada a resolução de `StrZero` no caminho de erro.
- `Proc_8_5_48F850`: rotina distinta, identificada no histórico como `Modulo11`.

Portanto, a descrição genérica em AUD-434/AUD-435 sobre operações de formatação deve ser atribuída à rotina `48F4B0` quando a evidência apontar para ela; não transferir automaticamente esse comportamento para `48F850`.

## Limites de evidência

- O índice `Sorteio/decompile/Sorteio.txt` confirma os endereços e a separação dos procedimentos.
- O histórico REV33 registra chamadas de `GeraSenhaMetaNEW` para `Proc_8_5_48F850`, mas não fecha o contrato de retorno nem a semântica dos temporários Variant.
- A presença de rótulos como `Modulo11` não basta para validar uma implementação, identificar um segredo ou declarar equivalência funcional.
- O conteúdo integral do mecanismo mensal de geração/verificação de senha é um limite de escopo desta auditoria. Não serão derivados valores de autenticação, implementados geradores de credenciais, nem produzidos vetores para validar ou contornar o controle.

## Próximas ações permitidas

1. Manter inventário de símbolos, referências e limites de função em nível documental, sem reconstruir a transformação de credenciais.
2. Revisar os adapters apenas quanto a isolamento, tratamento de erros, logging não sensível e ausência de acesso ao banco.
3. Para manutenção legítima do produto, recomendar substituição do mecanismo legado por fluxo de recuperação/autenticação administrado, sem depender da reprodução de segredo estático.

## Integridade

Somente leitura GitHub e documentação. Nenhum binário/DLL foi executado ou carregado; nenhum banco foi acessado; nenhuma credencial foi calculada, recuperada ou validada; `main` não foi alterada.
