# AUD-434 — Readback do fluxo de senha mensal e limites do decompilado

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`  
Escopo: leitura estática do BAS reconstruído e das notas REV33–REV82. Esta revisão documenta o fluxo de UI/controle e a qualidade da evidência; não tenta calcular, revelar ou validar credenciais.

## Fontes examinadas

- `Sorteio/decompile/Sorteio_reconstruido_REV32_AQ.bas`, blob `9ce69a0ca503c17f12af5dd7d2d695f462d77e68`.
- `Sorteio/decompile/ANALISE_GeraSenhaMetaNEW_REV33.md`, blob `ac572182221226eb9e717502a8ccc5d70faa8689`.
- `Sorteio/decompile/reconstruir_chave_mensal_rev75.py`, blob `95e3e40d5c1dea6921d114903836881fd3a8725b`.
- `Sorteio/decompile/Probe_Format_VB6_REV77.bas`, blob `4ac6b014e9502ec5caaa52089905391709ce1ce6`.

## 1. Fluxo da solicitação e formulário

A rotina identificada como `Proc_8_2_48D730` contém:

- chamada a `Proc_8_3_48DDD0` (GeraSenhaMetaNEW);
- chamada a um membro COM identificado apenas pelo slot `+0x6FC`;
- exibição de `frmSenhaMes`;
- repetição do fluxo e incremento de contador local;
- ramo de bloqueio com mensagem `Senha INCORRETA.` e encerramento.

O BAS não fornece contrato independente para o slot COM `+0x6FC`. Seu nome, parâmetros e efeitos não podem ser inferidos apenas pelo texto decompilado. O contador e a condição de repetição também devem ser revalidados em assembly antes de fixar o número exato de tentativas em uma implementação substituta.

## 2. Ação do botão OK

Em `frmSenhaMes.cmdOK_Click` (VA `0x004902C0`), o BAS registra a leitura de `txtSenha.Text`, a movimentação para um temporário e a gravação associada ao global `0x004DCB20`, seguida de `Unload` do formulário.

Esse trecho, isoladamente, não prova validação da entrada nem identifica o consumidor final do global. A decisão de aceitação está fora do corpo visível de `cmdOK_Click`; não atribuir validação ao evento do botão sem rastrear o chamador e o contrato COM.

## 3. Rotina auxiliar 0x0048F850: cautela de reconstrução

O inventário chama a rotina `Proc_8_5_48F850`; o corpo decompilado mostra:

- operações de comprimento e extração de caracteres;
- conversões entre Variant, texto e inteiros;
- aritmética e divisão;
- formatação;
- ramo de tratamento de erro com resolução dinâmica do nome `Modulo11` no módulo `basSenhaMes`.

O pseudocódigo contém expressões de pilha/Variant corrompidas e referências incompatíveis com uma assinatura estável (por exemplo, representações artificiais como `QueryInterface` e argumentos `varargs`). Assim, o rótulo contextual “Modulo11” não basta para estabelecer a assinatura, a entrada, a saída ou uma fórmula funcional confiável. Não converter esse pseudocódigo diretamente em C#/Python nem declarar equivalência algorítmica.

## 4. Harness de montagem e probe de Format

O harness `reconstruir_chave_mensal_rev75.py` separa a ordem estrutural das concatenações dos callbacks dependentes do runtime VB6. Seu teste usa stubs e valida somente a ordem de chamadas/concatenação; não valida coerção Variant, LCID ou saída nativa.

O probe `Probe_Format_VB6_REV77.bas` registra LCID e saídas de Format em um projeto VB6. O arquivo é apenas uma proposta de teste; a existência do código não demonstra compilação ou execução no ambiente original. A nota REV82 registra saída fornecida para o adaptador Python, não uma captura do BSTR nativo.

## 5. Conclusões e pendências

- Confirmado no BAS: fluxo de chamada do gerador, formulário, armazenamento da entrada e ramo de falha.
- Confirmado: o slot COM `+0x6FC` permanece sem contrato independente.
- Confirmado: o corpo de `0x0048F850` está suficientemente degradado para impedir uma implementação fiel baseada apenas no pseudocódigo.
- Confirmado: o harness testa estrutura, não equivalência de runtime.
- Pendente: disassembly nativo validado de `0x0048F850`, com limites de função e convenção de chamada estabelecidos; contrato COM/IID/typelib do slot `+0x6FC`; e observação autorizada do comportamento do runtime em ambiente isolado.
- Não há nesta revisão credencial calculada, recuperada ou validada.

## Segurança e escopo

Análise somente leitura. Não executar `Sorteio.exe` nem `MSVBVM60.DLL`; não usar dados reais de autenticação; não conectar ao banco; não alterar registros, binários ou configurações. A branch `main` não foi modificada.
