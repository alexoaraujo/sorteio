# Auditoria estática do helper de formatação — 22/12/2026

## Escopo e proveniência

Leitura estática do export anotado `decompiler/02_CODIGO_RECUPERADO/basSenhaMes.bas`, procedimento `Proc_8_4_48F4B0` (endereço inicial `0048F4B0`) e seus callsites em `Proc_8_0_489B40`. A fonte de referência é a indicada no README deste pacote (blob SHA-1 `0d729dbdc92e46d1cf0e4c05b6d4474af10c273c`).

Não houve execução do PE, chamada de runtime VB6, consulta a dados de produção ou tentativa de obter/validar credencial. Este documento descreve somente fluxo de tipos, pilha e chamadas recuperadas estaticamente.

## Achados confirmados no fluxo nativo

1. **Contrato de saída:** o helper copia quatro DWORDs do Variant local `var_30` para o endereço recebido em `arg_8` no epílogo (`0048F813–0048F82A`). A saída é um Variant por referência; não é seguro reduzi-la a uma função Python que retorna uma string sem reproduzir coerções e estados de erro.
2. **Preparação do primeiro runtime:** o literal em `0041CCE8` é `"Modulo11"`; ele é colocado em um Variant BSTR (`0048F50B–0048F528`). Esse Variant e o WORD assinado apontado por `arg_10` são passados a `rtcStringBstr` (`0048F532–0048F539`). Logo, o literal `"Modulo11"` não deve ser rotulado diretamente como a máscara numérica final.
3. **Fronteira de formatação:** o BSTR produzido por `rtcStringBstr` é colocado em outro Variant BSTR e passado, junto com `arg_C`, a `rtcBstrFromFormatVar` (`0048F56A–0048F58C`). A rotina runtime recebe, portanto, um valor Variant e um segundo Variant que contém o BSTR recém-produzido. O contrato completo de `rtcStringBstr` e a semântica exata da coerção/formatação ainda precisam de referência VB6/runtime confiável.
4. **Caminho normal:** depois da chamada `rtcBstrFromFormatVar`, o resultado é movido para `var_30` e o fluxo segue para `0048F7B0` (`__vbaExitProc`).
5. **Tratamento de erro:** o ramo alternativo resolve o nome `StrZero` no módulo `basSenhaMes` por `004D89D0` (`0048F5B3–0048F5E3`) e despacha códigos de retorno. Há caminhos de `rtcErrObj`, chamada COM e `__vbaResume`. Isso não prova que `StrZero` seja o formatador normal, nem que tenha sido executado em qualquer caso concreto.
6. **Callsites:** `Proc_8_0` chama o helper em `0048A7DB` e `0048A7FE`, cada vez com um destino Variant distinto, uma fonte Variant e um WORD local com valor 2. As fontes correspondem aos temporários preparados no fluxo de mês/ano; a interpretação textual final continua dependente dos contratos de runtime e das coerções efetivas.

## Correção de classificação e histórico

- A hipótese de que `Proc_8_4` seja apenas um preenchimento fixo com zeros não é sustentada.
- O caminho normal usa `rtcStringBstr` seguido de `rtcBstrFromFormatVar`; `StrZero` aparece no ramo de recuperação de erro.
- O valor `"Modulo11"` em `0041CCE8` é a entrada BSTR do primeiro runtime, não a máscara final diretamente.
- A documentação histórica REV40 descreve a segunda chamada como `Format$(arg_C, 8)`; a leitura da pilha mostra que o segundo Variant passado à rotina de formatação é o BSTR produzido pela chamada anterior. A representação textual simplificada não deve substituir o fluxo efetivo de Variant/ByRef.

Portanto, adaptadores Python que implementam `zfill`, `format` ou uma regra fixa não podem ser apresentados como equivalentes ao helper nativo.

## Limites e pendências

- O contrato exato de `rtcStringBstr`, inclusive a conversão de WORD assinado e do Variant BSTR `"Modulo11"`, requer documentação/runtime compatível.
- O contrato exato de `rtcBstrFromFormatVar`, incluindo coerções e locale, requer referência VB6/runtime ou vetor de teste independente em ambiente isolado.
- O resultado nativo do helper não foi observado; não há vetor de saída validado.
- O conteúdo de `ULTIMO` não foi lido. Não há composição de credencial validada, e este pacote não deve implementar geração, derivação ou validação de senha.
- Não alterar o scaffold: ele permanece deliberadamente não autenticador e retorna `smNotConfigured`.

## Próximas verificações seguras

1. Resolver os contratos de `rtcStringBstr` e `rtcBstrFromFormatVar` somente por documentação/runtime confiável, mantendo explícita a cadeia de Variant.
2. Criar testes unitários de contrato para a camada de apresentação/formatação genérica com entradas sintéticas não derivadas de dados reais, sem conectá-los à rotina de credencial.
3. Manter validação estática offline; não conectar banco, COM legado ou executável original.
