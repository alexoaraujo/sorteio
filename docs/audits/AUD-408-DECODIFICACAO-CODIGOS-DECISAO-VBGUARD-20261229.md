# AUD-408 — Decodificação dos códigos de decisão do VBGuard

Data: 2026-12-29  
Branch: `docs/aud-242-form-descriptor-20261228`

## Escopo e fontes

Leitura estática de:
- `D:\\PROJETO-AUDITORIA\\original\\Loto\\Decompiler\\Sorteio\\modVBGuard.bas`, rotina `Proc_16_0_4D89D0`, VA `004D89D0`;
- `D:\\PROJETO-AUDITORIA\\original\\Loto\\Decompiler\\Sorteio\\frmVBGuard.frm`, bloco `004DA636–004DA75D`;
- pseudo-fonte rastreado em `sorteio/frmSorteioRandomico.frm`, linhas 2590–2655, bloco `004BC566–004BC778`.

## 1. Retorno efetivo de Proc_16_0_4D89D0

No final do procedimento de guard:
- `004D9483`: lê DWORD global `[004DC024]`;
- `004D9489`: copia o valor para `var_28`;
- o epílogo `004D955D–004D9570` move `var_28` para EAX e retorna com `retn 8`.

Portanto, o retorno de `Proc_16_0_4D89D0` é o valor global `[004DC024]` lido após a construção/encaminhamento do relatório. A rotina de guard não define, nesse trecho, um novo código por si mesma.

## 2. Mapeamento comprovado em frmVBGuard

No bloco `004DA678–004DA6B9`, `arg_C` é lido como WORD signed de 16 bits e comparado:

| arg_C | Escrita em [004DC024] | Texto associado |
|---:|---:|---|
| 0 | 3 | “O programa foi terminado” |
| 1 | 5 | “O erro foi ignorado” |
| 2 | 4 | “Foi feita uma nova tentativa” |
| outro valor | nenhuma escrita nesse bloco | não determinado por este trecho |

A seguir, o texto é copiado para uma string e enviado por chamada COM indireta em `004DA6C2–004DA6C9`. O valor global é então preservado para a rotina de guard, que o devolve em EAX.

O mapeamento permite nomear os códigos 3, 4 e 5 como decisões/estados apresentados pelo formulário VBGuard, sem atribuir a esses códigos efeitos além dos textos e do fluxo efetivamente observados.

## 3. Relação com o handler de IniciaRodada

O pseudo-fonte em `004BC5C2–004BC5D8` mostra:
- se o retorno do guard é diferente de 3, testa `var_228 = 4` e desvia para `004BC758);
- depois testa `var_228 = 5` e desvia para `004BC769);
- caso contrário, segue para `004BC778);
- se o retorno do guard é 3, executa o caminho que consulta `Err` e termina em `004BC756).

**Limite importante:** o código de retorno do guard vem de `[004DC024]`. Não foi demonstrado que `var_228` seja esse mesmo valor. Portanto, os testes de `var_228` no handler não podem ser renomeados como decisões “nova tentativa” ou “erro ignorado” sem rastrear a origem independente dessa variável.

## 4. Próxima lacuna

Rastrear a atribuição/proveniência de `var_228` e identificar os destinos reais `004BC758` e `004BC769` na desmontagem completa, correlacionando-os com os estados do VB runtime sem presumir equivalência com `[004DC024]`.

## 5. Segurança e escopo

Somente leitura estática de desmontagem/pseudo-fonte previamente extraídos. Nenhum EXE, DLL ou OCX foi executado/carregado. Nenhuma conexão de banco, procedure SQL ou DML foi realizada. Nenhuma alteração em `main`, merge ou promoção de branch; nenhum código C# ou Python alterado.
