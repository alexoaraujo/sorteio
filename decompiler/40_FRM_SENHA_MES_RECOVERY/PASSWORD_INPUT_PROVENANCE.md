# Proveniência estática da entrada de GeraSenhaMetaNEW

Data da consolidação: 2026-12-22  
Escopo: documentação de fluxo e dependências; não é implementação de autenticação.

## Cadeia de entrada demonstrada

A análise estática do PE e o readback Ghidra registram:

1. `basSenhaMes.Proc_8_2` chama `Proc_8_3` (`GeraSenhaMetaNEW`) no callsite `0048D794`.
2. A preparação nativa empilha o endereço do local `[ebp-58h]` e o endereço da BSTR global `004DC188`. Pela convenção x86, `004DC188` é a entrada textual consumida; o local `[ebp-58h]` é um parâmetro separado passado por endereço.
3. A BSTR `004DC188` é montada antes, no fluxo de `Proc_8_0`, a partir de componentes derivados de `arg_10`: `Month(arg_10)`, `Year(arg_10)`, redução do ano por `Right$(...,2)`, passagem dos componentes por `Proc_8_4` e concatenação.
4. O callsite de `Proc_8_0` fornece a referência temporal por meio da global `004DC284`; não fornece o literal local `"0107"` como terceiro argumento. A correção dos offsets/argumentos está registrada na revisão REV40 da análise estática.
5. O fluxo de timer `frmSorteioRandomico.tmrRelogio_Timer` atualiza `004DC284` por meio de `DateAdd` e usa o valor também na apresentação de data. Isso não autoriza substituir a fonte por relógio local, nem demonstra que a referência temporal seja a data civil atual.

## Limites conhecidos do processamento

- A cadeia de runtime observada em `Proc_8_4` é `rtcStringBstr` (recebe o Variant BSTR `\"Modulo11\"` e o WORD assinado) seguida de `rtcBstrFromFormatVar` (recebe `arg_C` e o BSTR produzido como Variant). O literal `\"Modulo11\"` não é diretamente a máscara final; `StrZero` pertence ao ramo de recuperação de erro. O contrato exato e o resultado nativo permanecem pendentes. Consulte `RUNTIME_FORMAT_HELPER_AUDIT_2026-12-22.md`.
- A desmontagem de `GeraSenhaMetaNEW` mostra extração de segmentos, vetores locais, pesos, multiplicações, conversões numéricas, acumulação x87 e chamadas relacionadas a Modulo11.
- A identidade completa dos argumentos, os VARIANT descriptors em todos os pontos, o BSTR final em runtime, as regras exatas de coerção/locale, o retorno ByRef e a decisão de aceitação não estão todos demonstrados por evidência independente.
- Não há vetor de referência independente (entrada + resultado esperado) suficiente para certificar equivalência integral.

## Consequência para o port Python

O adaptador de formatação NLS existente é uma hipótese de compatibilidade de componentes de data, não um gerador validado da credencial. O scaffold desta branch deve continuar isolado: `SenhaMes_SubmitMock` retorna `smNotConfigured`, não consulta o candidato e não executa validação ou persistência.

Não foi implementado nem deve ser inferido um gerador de credenciais a partir de pseudocódigo incompleto. O próximo trabalho verificável é fechar a semântica dos VARIANTs e coerções por readback independente e obter vetores de teste autorizados em ambiente de desenvolvimento, sem usar o resultado para contornar o controle de acesso do executável original.

## Integridade

A análise descrita é estática. Não executa `Sorteio.exe`, DLLs, COM, ADO ou consultas SQL; não lê valores de produção de `_TabCod.ULTIMO`; não altera o executável nem o banco.
