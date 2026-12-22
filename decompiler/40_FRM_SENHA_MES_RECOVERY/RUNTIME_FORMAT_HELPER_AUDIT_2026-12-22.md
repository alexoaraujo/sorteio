# Auditoria estática do helper de formatação — 22/12/2026

## Escopo e proveniência

Leitura estática do export anotado `decompiler/02_CODIGO_RECUPERADO/basSenhaMes.bas`, procedimento `Proc_8_4_48F4B0` (endereço inicial `0048F4B0`) e seus callsites em `Proc_8_0_489B40`. A fonte de referência é a indicada no README deste pacote (blob SHA-1 `0d729dbdc92e46d1cf0e4c05b6d4474af10c273c`).

Não houve execução do PE, chamada de runtime VB6, consulta a dados de produção ou tentativa de obter/validar credencial. Este documento descreve somente o fluxo de tipos e chamadas recuperado estaticamente.

## Achados confirmados

1. **Contrato de saída:** o helper copia quatro DWORDs do Variant local `var_30` para o endereço recebido em `arg_8` no epílogo (`0048F813–0048F82A`). A saída é, portanto, um Variant por referência; não é seguro reduzi-la a uma função Python que retorna uma string sem reproduzir as coerções e estados de erro.
2. **Entrada numérica:** `arg_10` é desreferenciado como WORD assinado (`MOVSX`) em `0048F532–0048F539` e passado a `rtcStringBstr`. A largura e a interpretação signed são observáveis no código.
3. **Preparação do formato:** o helper inicializa um Variant BSTR a partir do literal localizado em `0041CCE8` (`0048F50B–0048F528`), converte a entrada numérica por `rtcStringBstr` e chama `rtcBstrFromFormatVar` com `arg_C` e o Variant BSTR preparado (`0048F52E–0048F58C`). Os dois argumentos imediatos `1` também são passados à rotina runtime. A semântica completa desses argumentos deve ser confirmada contra contrato/runtime VB6 compatível; não foi inferida apenas pela ordem da pilha.
4. **Caminho normal:** após a chamada de formatação, o Variant resultante é movido para `var_30`, e o fluxo segue para `0048F7B0` (`__vbaExitProc`).
5. **Tratamento de erro:** o ramo de erro resolve o nome `StrZero` no módulo `basSenhaMes` por `004D89D0` (`0048F5B3–0048F5E3`) e despacha os códigos retornados. Há caminhos de `rtcErrObj`, chamada COM e `__vbaResume`. Isso não prova que `StrZero` seja o formato normal, nem que tenha sido executado em qualquer caso concreto.
6. **Callsites em `Proc_8_0`:** o helper é chamado em `0048A7DB` e `0048A7FE`, cada vez com um destino Variant distinto, uma fonte Variant e um WORD local com valor 2. As fontes correspondem aos temporários preparados no fluxo de mês/ano; a interpretação textual final continua dependente das coerções de runtime e da configuração regional.

## Correção de classificação

A hipótese de que `Proc_8_4` fosse apenas um preenchimento fixo de zeros não é sustentada. O caminho normal usa `rtcStringBstr` e `rtcBstrFromFormatVar`; `StrZero` aparece no ramo de tratamento de erro/recuperação. Portanto, adaptadores Python que implementam `zfill`, `format` ou uma regra fixa não podem ser apresentados como equivalentes ao helper nativo.

## Limites e pendências

- O literal armazenado em `0041CCE8` ainda precisa ser correlacionado com o inventário de strings e com o tipo/descritor Variant no mesmo build.
- O contrato exato de `rtcBstrFromFormatVar`, incluindo locale e coerções, requer referência VB6/runtime ou vetor de teste independente em ambiente isolado.
- O resultado nativo do helper não foi observado; não há vetor de saída validado.
- O conteúdo de `ULTIMO` não foi lido. Não há composição de credencial validada, e este pacote não deve implementar geração, derivação ou validação de senha.
- Não alterar o scaffold: ele permanece deliberadamente não autenticador e retorna `smNotConfigured`.

## Próximas verificações seguras

1. Correlacionar o endereço `0041CCE8` com strings já versionadas, sem inferir segredo ou resultado de senha.
2. Registrar a assinatura/tipos Variant de `rtcBstrFromFormatVar` somente a partir de documentação/runtime confiável.
3. Criar testes unitários de contrato para a camada de apresentação/formatação genérica com entradas sintéticas não derivadas de dados reais, mantendo explicitamente separados esses testes da rotina de credencial.
4. Manter a validação estática offline; não conectar banco, COM legado ou executável original.

