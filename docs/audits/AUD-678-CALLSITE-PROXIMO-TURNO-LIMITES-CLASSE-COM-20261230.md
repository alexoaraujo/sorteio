# AUD-678 — Callsite de Proc_15_45_4D64C0 e limites de identificação da classe COM

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`  
HEAD-base: `7daeb704e7d31c0f76c826c9be36cc4890b5bc73`  
Fonte: `Sorteio/decompile/Sorteio.bas` (blob `633dd994a7db6d281533b3d517be53262a5ba8e3`)

## Evidências do callsite

A rotina `Proc_15_40_4D1D50` chama `Proc_15_45_4D64C0` no callsite em torno da linha 22894, passando referências/valores do contexto do formulário. A rotina chamada não é um executor de prêmios demonstrado: seu corpo trata cálculo temporal e atualização de `Rodada_Config.Dt_ProxTurno`, além de atualizar a apresentação de `lblProxSorteio` com data e hora.

Em `Proc_15_45_4D64C0`:
- chama `Proc_15_44_4D5EC0` e `Proc_004A1DE0`;
- calcula diferenças temporais com `DateDiff`;
- em um ramo monta `UPDATE Rodada_Config SET Dt_ProxTurno = ...` e encaminha a string a uma chamada `Unknown_VTable_Call[edx+40h]`;
- em outro ramo formata data/hora e atualiza a apresentação de `lblProxSorteio`;
- contém chamadas COM adicionais e tratamento de erro por `Proc_004D89D0`.

A ocorrência de um UPDATE em `Rodada_Config` nessa rotina não identifica o executor, nem prova transação ou sucesso. O SQL não é executado nesta auditoria.

## Reavaliação do endereço de classe

O construtor `__vbaNew(0041A6ECh)` aparece em diversos procedimentos e contextos no arquivo, incluindo linhas aproximadas 3711, 4006, 8310, 9809, 10000, 11186, 11354, 11582, 12481, 12641, 17968–22017 e 22593. Os argumentos variam conforme o callsite.

Essa repetição prova que o endereço é um alvo recorrente do mecanismo de instanciação no dump, mas não identifica por si só ProgID, CLSID, coclass, interface, typelib ou papel funcional. Não é válido concluir que todas as instâncias sejam o mesmo objeto de banco ou que a instância em `004D1F50` execute as consultas de ganhadores. O arquivo de inventário `Sorteio.txt` não fornece mapeamento independente desse endereço para uma classe COM.

## Conclusões

1. `Proc_15_45_4D64C0` pertence ao caminho temporal/apresentação de próxima programação, não ao executor de prêmios comprovado.
2. Há um segundo texto SQL, `UPDATE Rodada_Config SET Dt_ProxTurno = ...`, encaminhado por vtable desconhecida; seu executor também permanece sem identidade.
3. `0041A6EC` não pode ser identificado somente pela repetição de `__vbaNew`; requer metadados de projeto, typelib ou outra fonte primária.
4. Não se altera C#, Python ou VB6 funcional: faltam contratos de persistência e identidade dos objetos COM.
5. Nenhuma regra temporal ou de prêmio deve ser portada a partir desta análise isolada.

## Próximas verificações

- Obter VBP/FRM/FRX/classes originais e typelibs/metadata de referência para resolver o construtor.
- Investigar `Proc_15_44_4D5EC0` e os callsites de atualização temporal.
- Correlacionar os slots de `Proc_15_45_4D64C0` com interfaces somente quando houver evidência independente.
- Preservar o bloqueio de portabilidade de SQL de prêmios e de `Dt_ProxTurno` até recuperar o contrato.

## Segurança

Somente leitura estática do texto decompilado. Nenhum binário, DLL, OCX, ActiveX, COM, Registry, SQL ou banco foi executado/acessado. Nenhum build ou teste foi alegado. Sem alterações em `main` ou `decompiler`.
