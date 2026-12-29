# AUD-244 — Reconciliação do entrypoint Form_Load e identidade do artefato decompilado

Data: 2026-12-28

## Objetivo

Reconciliar o endereço atribuído a `frmSorteioRandomico.Form_Load` em AUD-242/AUD-239 com o inventário de procedimentos versionado no repositório, antes de continuar a análise de metadata e despacho de eventos.

## Evidências consultadas

1. `docs/audits/AUD-242-RECONSTRUCAO-DESCRIPTOR-REGISTRO-FORM-SORTEIORANDOMICO-20261228.md`, branch `docs/aud-242-form-descriptor-20261228`:
   - identifica `Form_Load` como VA `0x004B6CC4`;
   - registra também `tmrSorteio_Timer` `0x004B9E10`, `Form_Unload` `0x004B6F90` e evento Cancelar `0x004B0420`.
2. `Sorteio/decompile/Sorteio.txt`, commit-base `da1a82736cd1b1a81e65693f03c0a767b848a64c`, blob Git `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c`:
   - sob `Object: frmSorteioRandomico`, lista `Form_Load()` em `0x004B4F50`;
   - lista `tmrSorteio_Timer()` em `0x004B9E10`;
   - lista `Form_Unload(Cancel As Integer)` em `0x004B6F90`;
   - lista `cmdCancelar_UnknownEvent_9` em `0x004B0420`.
3. Árvore do repositório no mesmo commit:
   - `Sorteio/Sorteio.exe`: 909.312 bytes, Git blob SHA-1 `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`;
   - o binário analisado localmente em AUD-242 foi registrado com 909.312 bytes e SHA-256 `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`.

## Divergência constatada

Há uma divergência explícita de 0x1D74 bytes entre os endereços atribuídos ao `Form_Load`:
- AUD-242: `0x004B6CC4`;
- inventário `Sorteio.txt`: `0x004B4F50`.

Os três endereços de controle — timer, unload e cancelar — coincidem entre os dois registros. O tamanho do executável versionado também coincide com o tamanho do binário local. Isso torna a divergência relevante e sugere erro de associação do entrypoint ou diferença não identificada de proveniência, mas não basta para decidir entre essas hipóteses.

O SHA-1 de blob Git não é comparável diretamente ao SHA-256 local. A identidade byte a byte entre `Sorteio/Sorteio.exe` do commit e o executável local **não foi comprovada** nesta sequência.

## Efeito sobre auditorias anteriores

- A conclusão de AUD-242 sobre descriptor `0x0040CDF0`, registro `0x0041805C` e ausência de criação direta por `__vbaNew2` não depende do endereço de `Form_Load` e permanece inalterada.
- A errata de AUD-242 que procura chamadas diretas para `0x004B6CC4` deve ser tratada como **alvo de handler não reconciliado**, não como prova de que `0x004B6CC4` seja o entrypoint correto de `Form_Load`.
- A associação de `0x004B6CC4` ao evento `Form_Load` em AUD-239/AUD-242 fica em estado **HOLD — proveniência/endereço pendente** até conferência com o mesmo executável de hash `73CE...`.
- A lista `Sorteio.txt` é um inventário de nomes e endereços, não substitui a desmontagem do corpo da função nem prova sozinha o vínculo de runtime.

## Próxima sequência prioritária

1. Confirmar SHA-256 do `Sorteio/Sorteio.exe` versionado e compará-lo com `73CEDE2C...`.
2. No binário cuja identidade for confirmada, desmontar o início de `0x004B4F50` e `0x004B6CC4`; identificar limites de função, prólogos e referências.
3. Revalidar a identidade de `Form_Load` e atualizar AUD-239/AUD-242 por errata, sem apagar o histórico.
4. Só então retomar o rastreamento da tabela de eventos, da instância efetiva e da vtable que recebe `+0x7A8`.

## Segurança e escopo

A sequência utilizou somente leitura de metadados e arquivos versionados do GitHub. Não houve execução de `Sorteio.exe`, alteração de banco, DML, Registro, registro de OCX/ActiveX, build, deployment ou promoção de candidata. O executável original permanece preservado.
