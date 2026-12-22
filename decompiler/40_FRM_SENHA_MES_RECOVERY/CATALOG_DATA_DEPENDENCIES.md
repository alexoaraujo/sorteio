# Auditoria de dependências de dados da senha mensal

Data: 2026-12-22  
Escopo: proveniência estática dos dados externos; não é implementação de gerador.

## Evidência do acesso ao catálogo

O readback de `basSenhaMes.Proc_8_0` registra a montagem de consulta a `_TabCod` com a chave `Cd_Meta` em `00489E61–00489E76`. O mesmo fluxo contém leituras do campo `ULTIMO` em pontos como `0048A27A`, `0048A3CA` e `0048A503`. A rotina `Proc_8_6` é chamada antes da consulta (`00489BA8`). Esses fatos mostram que a rotina depende de estado externo do catálogo; não revelam, isoladamente, o schema completo nem os dados de uma instalação.

## Separação de evidências e hipóteses

- A string global `004DC188` é construída em `Proc_8_0` e recebe um Variant convertido para BSTR. O caminho tem duas concatenações Variant; a atribuição de cada slot Variant aos operandos finais ainda exige mapear os descritores/campos campo a campo.
- `ULTIMO` é lido no fluxo da chave `Cd_Meta`, mas isso não prova que o campo bruto seja passado diretamente como argumento a `GeraSenhaMetaNEW`.
- `Cd_Franquia`, a referência temporal `004DC284` e o valor de `ULTIMO` dependem da base/estado do aplicativo. O executável isolado não fornece valores de produção.
- A análise REV70 deixa explicitamente em aberto a associação inequívoca dos Variants da segunda concatenação e se o fragmento anual participa do BSTR final. Revisões posteriores não substituem essa lacuna por um vetor nativo observado.
- O adaptador `vb6_format_compat_rev77.py` e a string `candidate_key` são hipóteses de compatibilidade. A execução de exemplo com `Cd_Franquia=1` não valida a saída de `MSVBVM60` nem a senha aceita pelo aplicativo.

## Readback REV82 e instrumentação pendente

O adaptador REV77 foi executado com data de servidor informada `2026-12-21`, `Cd_Franquia=1` e LCID de thread reportado `0x0416`; o próprio script devolveu componentes de data/localidade e uma composição candidata. Esse resultado é apenas saída do adaptador Python: não é captura de `004DC188`, não valida o algoritmo e não deve ser usado como credencial ou vetor esperado.

A ausência da IDE Visual Basic não bloqueia a próxima investigação. A sonda Win32 x86 REV81 pode ser revisada/compilada em uma VM descartável para observar o LCID do runtime, mas ela ainda não captura os VARIANT descriptors, os resultados nativos de `Format# Auditoria de dependências de dados da senha mensal

Data: 2026-12-22  
Escopo: proveniência estática dos dados externos; não é implementação de gerador.

## Evidência do acesso ao catálogo

O readback de `basSenhaMes.Proc_8_0` registra a montagem de consulta a `_TabCod` com a chave `Cd_Meta` em `00489E61–00489E76`. O mesmo fluxo contém leituras do campo `ULTIMO` em pontos como `0048A27A`, `0048A3CA` e `0048A503`. A rotina `Proc_8_6` é chamada antes da consulta (`00489BA8`). Esses fatos mostram que a rotina depende de estado externo do catálogo; não revelam, isoladamente, o schema completo nem os dados de uma instalação.

## Separação de evidências e hipóteses

- A string global `004DC188` é construída em `Proc_8_0` e recebe um Variant convertido para BSTR. O caminho tem duas concatenações Variant; a atribuição de cada slot Variant aos operandos finais ainda exige mapear os descritores/campos campo a campo.
- `ULTIMO` é lido no fluxo da chave `Cd_Meta`, mas isso não prova que o campo bruto seja passado diretamente como argumento a `GeraSenhaMetaNEW`.
- `Cd_Franquia`, a referência temporal `004DC284` e o valor de `ULTIMO` dependem da base/estado do aplicativo. O executável isolado não fornece valores de produção.
- A análise REV70 deixa explicitamente em aberto a associação inequívoca dos Variants da segunda concatenação e se o fragmento anual participa do BSTR final. Revisões posteriores não substituem essa lacuna por um vetor nativo observado.
- O adaptador `vb6_format_compat_rev77.py` e a string `candidate_key` são hipóteses de compatibilidade. A execução de exemplo com `Cd_Franquia=1` não valida a saída de `MSVBVM60` nem a senha aceita pelo aplicativo.

 nem o BSTR global `004DC188`. A instrumentação desses pontos é uma etapa separada; nenhum processo original foi instrumentado nesta execução.

## Dependências ainda não disponíveis

1. Definição autorizada do schema de `_TabCod`, incluindo tipo, tamanho e nulabilidade de `ULTIMO`.
2. Cópia sanitizada de uma linha de desenvolvimento para `Chave='Cd_Meta'`, com autorização do responsável pela base.
3. Evidência nativa dos VARIANT descriptors e dos resultados de `Format$` no mesmo ambiente de teste.
4. Vetores de referência independentes para validar as transformações e o fluxo de aceitação sem consultar ou alterar dados de produção.

## Limite do port Python

Não há gerador de credenciais validado no repositório. O scaffold de `frmSenhaMes` permanece não autenticador e retorna `smNotConfigured`; não consulta o candidato, não acessa `_TabCod` e não persiste estado. Não foi adicionado código que emita uma credencial para liberar `Sorteio.exe`.

A próxima etapa segura é obter o schema e os dados sintéticos/sanitizados autorizados e concluir a análise de VARIANT/locale. Até isso ocorrer, não classificar `candidate_key` como senha, chave correta ou saída reproduzida.

## Integridade

Nenhuma consulta foi executada contra banco; nenhum valor real de `_TabCod.ULTIMO` foi lido; nenhum executável ou arquivo de dados foi alterado.
