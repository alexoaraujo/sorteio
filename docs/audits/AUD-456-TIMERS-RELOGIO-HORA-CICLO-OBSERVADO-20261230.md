# AUD-456 — Ciclo observado dos timers de hora e relógio

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`

## Fonte e método

Leitura estática de `Sorteio/decompile/Sorteio.bas`, blob `633dd994a7db6d281533b3d517be53262a5ba8e3`. Foram relidos os blocos de `tmrHora_Timer` (VA `004B7C50`), `tmrRelogio_Timer` (VA `004B7730`) e `Form_Unload` (VA `004B6F90`).

## tmrHora_Timer

- O procedimento desabilita `tmrHora.Enabled` em `004B7CF3`.
- Consulta os campos 16-bit nos offsets `+0x34` e `+0x38`; quando aplicável, chama `basSORTEIO.Proc_13_0` (VA `004A1DE0`).
- O fluxo contém cálculos de data/hora com `DateDiff`, atualização de configuração/estado e chamada a `Proc_15_46`.
- Reabilita `tmrHora.Enabled` em `004B898B`.
- O intervalo configurado do controle não é exposto por esta listagem.

## tmrRelogio_Timer

- O procedimento desabilita `tmrRelogio.Enabled` em `004B77D3`.
- Aplica `DateAdd` ao valor temporal global em `004DC284`.
- Formata o valor como `HH:MM:SS` e atribui o resultado a `txtDt_Atual.Text` em `004B78EA`.
- Reabilita `tmrRelogio.Enabled` em `004B7984`.
- O intervalo configurado do controle não é exposto por esta listagem.

## Form_Unload

A listagem mostra desativação explícita de:
- `tmrHora.Enabled = False` em `004B735F`;
- `tmrIniSorteio.Enabled = False` em `004B73E1`;
- `tmrSorteio.Enabled = False` em `004B7463`.

Não foi localizada, no bloco de `Form_Unload` relido, uma atribuição explícita a `tmrRelogio.Enabled`. Isso é apenas ausência na listagem examinada; não permite concluir que o timer permaneça ativo após unload, pois o runtime/controle pode ter ciclo de vida adicional não reconstruído.

## Inicialização

O bloco `Form_Load` (VA `004B4F50`) contém chamadas explícitas a `tmrHora_Timer` e `tmrRelogio_Timer` nos endereços `004B6988` e `004B69DA`. São chamadas diretas aos procedimentos, não prova dos valores de `Enabled` ou `Interval` no designer.

## Limites e decisão de reconstrução

- Nenhum valor de `Interval` foi recuperado.
- Não foram inferidos intervalos de 1 segundo, 30 segundos ou outros valores a partir da formatação ou dos cálculos.
- Não foram adicionados controles ou eventos ao projeto VB6 shell.
- As chamadas COM de slots desconhecidos permanecem sem nome/semântica.
- O relatório não altera as conclusões de AUD-455 sobre a divergência do limite 90.

## Segurança e validação

Somente leitura estática. Não houve execução, compilação, teste, carregamento de OCX/ActiveX ou acesso a banco. Nenhuma alteração em `main` ou merge.
