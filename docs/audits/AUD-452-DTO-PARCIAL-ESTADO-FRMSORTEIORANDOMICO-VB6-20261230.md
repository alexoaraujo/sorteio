# AUD-452 — DTO parcial de estado frmSorteioRandomico em VB6

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`

## Evidência utilizada

- `reconstruction/frmSorteioRandomico-state-map.md`: `ID_Rodada` (+0x70), `QtBolaSorteada` (+0x9C) e `NBolaAtual` (+0xA0).
- AUD-328/AUD-365: `ID_Rodada` encaminhado ao binder ADO como `@Id_Rodada`, tipo `adInteger`, entrada.
- AUD-369: `QtBolaSorteada` é contador 16-bit e `NBolaAtual` recebe cópia de string proveniente da coleção de bolas.
- AUD-381: slot COM `+0x7B4` permanece sem IID, nome de membro ou semântica confirmados.

## Alteração aplicada

Criada `reconstruction/sorteio_vb6/cSorteioRandomicoState.cls`, com propriedades VB6:
- `ID_Rodada As Long`;
- `QtBolaSorteada As Integer`;
- `NBolaAtual As String`.

A classe foi adicionada ao arquivo `SorteioReconstrucao.vbp` e documentada no README. Trata-se de DTO de estado parcial, não de reconstrução de `frmSorteioRandomico`.

## Limites intencionais

Não foram adicionados `matBolasSorteadas` (descriptor/runtime do array não totalmente tipado), campos temporais sem nome, timers, controles, eventos, ADO, stored procedures ou o método COM desconhecido. Não foram criados stubs para os demais objetos decompilados.

## Readback

- `cSorteioRandomicoState.cls`: blob `f6bb944f1dca2bc8d109785e49f3ab083cb7dd56`, 47 linhas.
- `SorteioReconstrucao.vbp`: blob `8ceaf48a551ca1380d3016d512ba69f6bfe5a6ab`, 19 linhas.
- `README.md`: blob `23d2bee0d9a84e736f6e4914a8b453e0ecccfe20`, 38 linhas.

Todos os três arquivos foram relidos pela API GitHub.

## Validação

Não foi compilado no IDE VB6 nem executado. Não houve build, teste automatizado, execução do binário legado, carregamento de runtime/OCX/ActiveX, conexão SQL ou alteração de banco. `main` não foi alterada e não houve merge.
