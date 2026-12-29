# AUD-251 — Matriz comparativa de formulários e candidatos de metadata de eventos

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch de documentação:** `docs/aud-242-form-descriptor-20261228`  
**Inventário-base:** `Sorteio/decompile/Sorteio.txt`, blob `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c`  
**Binário:** SHA-256 `73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`

## 1. Objetivo e método

Ampliar a reconciliação de AUD-250 para outros formulários do executável, usando apenas os artefatos já versionados e os resultados documentados em AUD-247/AUD-248. O objetivo é separar: (a) procedures/entrypoints listados no inventário, (b) descriptors e sub-blocos efetivamente identificados, e (c) blocos de nomes de eventos cuja estrutura foi de fato examinada.

Esta etapa é documental e estática. Não houve nova leitura do computador remoto, execução do executável ou alteração de binários. A busca no GitHub foi usada para localizar referências e trechos; a fonte integral do inventário foi recuperada por `fetch_file`. A busca de código do GitHub consulta a branch padrão, portanto ausência de resultados na busca não foi tratada como prova de inexistência na branch de auditoria.

## 2. Amostra de formulários com handlers conhecidos

O inventário `Sorteio/decompile/Sorteio.txt` lista os seguintes entrypoints relevantes:

| Objeto | Handler listado | VA |
|---|---|---:|
| `frmDtIniSorteio` | `Form_Load` | `0047A770` |
| `frmDtIniSorteio` | `cmdOK_UnknownEvent_9` | `0047A420` |
| `frmDtIniSorteio` | `cmdCancelar_UnknownEvent_9` | `0047A0D0` |
| `frmSelecConfig` | `Form_Load` | `004886E0` |
| `frmSelecConfig` | `cmdConfirmar_UnknownEvent_9` | `004880B0` |
| `frmSelecConfig` | `cmdCancelar_UnknownEvent_9` | `00487CB0` |
| `frmImgBola` | `Form_Load` | `00489790` |
| `frmSenhaMes` | `Form_Load` | `00490700` |
| `frmSenhaMes` | `cmdOK_Click` | `004902C0` |
| `frmProgramacao` | `Form_Load` | `004975C0` |
| `frmProgramacao` | `Form_Unload` | `00499870` |
| `frmSorteioRandomico` | `Form_Load` | `004B4F50` |
| `frmSorteioRandomico` | `Form_Unload` | `004B6F90` |
| `frmVBGuard` | `Form_Load` | `004DA9F0` |

Os endereços acima são os nomes e VAs registrados no inventário. A listagem, isoladamente, não constitui prova de dispatch ou de execução.

## 3. Matriz de metadata/descriptors já documentados

| Objeto/bloco | Evidência documentada | O que pode ser afirmado | O que permanece sem prova |
|---|---|---|---|
| `frmSorteioRandomico` | Descriptor `0040CDF0`, sub-bloco apontado `00418074`, bloco de metadata `004188C0` | O bloco `004188C0` contém os nomes UTF-16 `cmdOk_Click`, `Form_Load` e `Fl_Cancelar`. A correspondência nominal exata `Form_Load` ↔ inventário `004B4F50` foi confirmada em AUD-250. | Índice de evento, endereço armazenado no registro, thunk e dispatch; associação de `cmdOk_Click` e `Fl_Cancelar` a VAs. |
| `frmImgBola` | Descriptor `0040CF40`, sub-bloco `00417EC4`, ponteiro `0041CA8C`, pool `0041831C` | O inventário lista `Form_Load` em `00489790`. O bloco comparado em AUD-248 tem organização própria e não é cópia do bloco de `frmSorteioRandomico`. | O conteúdo apontado por `0041CA8C` não foi demonstrado como tabela de handlers; não há ligação nome↔VA decodificada. |
| `modVBGuard` | Descriptor `0040E73C`, sub-bloco `004180A4`, ponteiro `004230C4`, pool `0041839C` | O bloco tem campos/ponteiros próprios e não deve herdar offsets sem validação. | Não foi demonstrado que o bloco seja metadata de eventos de formulário; nenhuma associação nome↔handler foi estabelecida aqui. |
| `frmConfigGeralRodada` | AUD-247 cita descriptor `00419C8C` e organização distinta | O inventário lista handlers e `Form_Activate` em `0047D770`; o descriptor não pode ser interpretado por analogia com `0040CDF0`. | Não há, nos artefatos consultados nesta sequência, dump decodificado do sub-bloco e de eventual tabela de eventos. |
| `frmDtIniSorteio`, `frmSelecConfig`, `frmSenhaMes`, `frmProgramacao`, `frmVBGuard` | Procedures presentes no inventário | Existem candidatos claros para futura validação de entrypoints e metadata. | Não foram localizados nesta etapa descriptors/sub-blocos e registros de eventos suficientemente documentados para associação nominal. |

## 4. Resultado da ampliação

1. A amostra de inventário oferece vários pares de handlers por formulário, inclusive nomes repetidos como `Form_Load` e `cmdCancelar_UnknownEvent_9`. Isso permite desenhar testes diferenciais futuros, mas não fornece por si só o vínculo entre cada handler e a metadata interna.
2. O único caso com correspondência nominal exata entre um nome do bloco de metadata e um entrypoint do inventário permanece `frmSorteioRandomico.Form_Load` → `004B4F50`, conforme AUD-250.
3. `frmImgBola` é o melhor candidato comparativo já documentado porque há descriptor e sub-bloco identificados, além de `Form_Load` no inventário. Entretanto, AUD-248 mostra que `0041CA8C` contém dados/strings de recursos e não foi classificado como tabela de eventos. Não se deve rebatizá-lo como tal.
4. `frmConfigGeralRodada` também é candidato relevante por possuir descriptor distinto citado em AUD-247 e vários handlers no inventário, mas ainda falta a leitura documentada do bloco efetivamente apontado pelo descriptor.
5. A contiguidade física entre estruturas não autoriza somar offsets além dos limites do sub-bloco. Em particular, a errata AUD-249 permanece mandatória: `004180A4` inicia o bloco de `modVBGuard`, não é continuação de campos do registro `0041805C`.

## 5. Próxima sequência técnica recomendada

A próxima sequência deve priorizar `frmImgBola` e `frmConfigGeralRodada`, nesta ordem:

- recuperar, a partir do binário já versionado, o descriptor e o ponteiro de sub-bloco de cada formulário;
- delimitar o tamanho do sub-bloco antes de interpretar qualquer DWORD;
- localizar separadamente eventuais ponteiros para blocos de nomes/metadata, sem confundir pools ANSI globais com tabelas de dispatch;
- comparar nomes de evento com handlers do inventário e validar cada VA por prólogo/disassembly;
- só declarar associação quando houver campo/índice/ponteiro que ligue inequivocamente o registro ao handler;
- manter os resultados negativos como “não localizado/não decodificado nesta amostra”, nunca como prova de ausência no runtime.

Se os bytes do binário versionado não estiverem acessíveis sem nova sessão remota, registrar a limitação e aguardar uma janela de coleta autorizada, sem contornar a cota do Remote Commander.

## 6. Segurança e integridade

Nenhuma execução de `Sorteio.exe`, conexão do aplicativo ao banco, DML, alteração de Registro, registro de OCX/ActiveX, build, deployment, promoção para `main` ou modificação do executável foi realizada. A branch de auditoria permanece isolada; este relatório não aprova mudanças de produção.
