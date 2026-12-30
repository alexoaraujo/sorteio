# AUD-680 — Crosswalk de atualização temporal Dt_ProxTurno

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`  
HEAD-base: `9dedf51e179f8edecaba8b0222543492ee74f482`  
Fonte: `Sorteio/decompile/Sorteio.bas`, blob `633dd994a7db6d281533b3d517be53262a5ba8e3`

## Evidência adicional: timer independente

Foi identificado outro corpo que monta a mesma instrução SQL, dentro de `Private Sub tmrHora_Timer() '4B7C50`:
- entrada do timer em VA `004B7C50`;
- desabilita `tmrHora` no início;
- contém cálculos com `Second` e `DateDiff`;
- no ramo entre VA `004B87FF` e `004B88DE`, monta `UPDATE Rodada_Config SET Dt_ProxTurno = ...` e encaminha a string por `Unknown_VTable_Call[ecx+40h]`;
- em seguida, em VA `004B897F`, reabilita `tmrHora`.

Esse é um segundo callsite de atualização de `Dt_ProxTurno`, distinto do corpo `Proc_15_45_4D64C0` (VA `004D64C0`), que também monta a mesma forma de UPDATE e usa vtable desconhecida em `004D6824`.

## Relações de chamada e apresentação

- `cmdProgramacao_UnknownEvent_9` (VA `004B3B00`) chama `Proc_15_44_4D5EC0` em `004B3DD6` e depois apresenta data/hora formatada.
- Outro chamador, próximo de `004BABC7`, também invoca `Proc_15_44_4D5EC0`.
- `Proc_15_45_4D64C0` chama `Proc_15_44_4D5EC0`, usa `DateDiff`, trata o ramo de atualização e atualiza a apresentação de `lblProxSorteio`.
- O nome de campo `Dt_IniProxSorteio` aparece no bloco de persistência de propriedades do formulário, mas isso não demonstra equivalência com `Rodada_Config.Dt_ProxTurno`.

## Conclusões

1. Há pelo menos dois callsites independentes que constroem UPDATE de `Rodada_Config.Dt_ProxTurno`: o timer `tmrHora_Timer` e `Proc_15_45_4D64C0`.
2. Ambos encaminham a instrução por chamadas COM/vtable sem identidade resolvida. Não se provou conexão, executor, transação, parâmetros, resultado ou sincronização entre os dois caminhos.
3. `Proc_15_44_4D5EC0` aparece como rotina auxiliar de apresentação/condição de próxima programação, mas os slots COM internos permanecem não identificados.
4. O nome `Dt_IniProxSorteio` no bloco de propriedades é mantido como evidência separada; não se declara sinônimo do campo SQL.
5. Nenhum código funcional foi portado. A semântica de data/hora e persistência exige confronto com fontes primárias e testes controlados fora de produção.

## Segurança

Leitura estática de texto decompilado apenas. Nenhum timer foi ativado, nenhuma aplicação/binário/DLL/OCX/ActiveX/COM foi executado, nenhum SQL/banco foi acessado e nenhum teste/build foi executado.
