# AUD-643 — Reclassificação dos artefatos VB6 disponíveis e avanço da reconstrução
Data: 2026-12-30

## Identidade
Repositório: `alexoaraujo/sorteio`
Branch autorizada: `docs/aud-242-form-descriptor-20261228`
HEAD verificado antes da escrita: `be4cee5c59327224143a91976aac8ab1b53b5500`

## Correção do escopo anterior
A conclusão anterior de que os artefatos VB6 não estavam disponíveis foi imprecisa. A árvore versionada contém um conjunto substancial de evidências e fontes decompiladas. A distinção correta é:
- **Disponível:** executável legado armazenado, descritor VDD, inventário textual, listagens decompiladas, múltiplas revisões documentais de BAS, e evidência estática de objetos/procedimentos/eventos.
- **Ainda não demonstrado como disponível na árvore:** projeto-fonte canônico VB6 com VBP original, designers FRM/FRX originais, classes/controles fonte originais e referências/typelibs completas.
- **Disponível como reconstrução editável:** shell Standard EXE `reconstruction/sorteio_vb6`, com formulário neutro e DTO parcial.

A ausência de um designer original não apaga nem invalida o valor das listagens decompiladas e do VDD; esses artefatos devem ser usados para avançar a reconstrução documental e, onde houver evidência suficiente, a geração controlada de código-fonte.

## Artefatos verificados na branch
| Artefato | Blob | Tamanho/linhas | Uso |
|---|---|---:|---|
| `Sorteio/decompile/Sorteio.bas` | `633dd994a7db6d281533b3d517be53262a5ba8e3` | 976.972 bytes / 24.574 linhas | Listagem principal VB Decompiler 8.3.538 |
| `Sorteio/decompile/Sorteio.vdd` | `106a6ccb43e27048530cf7dbfcd9096cf6715b0e` | 1.359.436 bytes | Artefato de descritores |
| `Sorteio/decompile/Sorteio.txt` | `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c` | 7.429 bytes / 182 linhas | Inventário de objetos/procedures |
| `Sorteio/decompile/Sorteio_inventariado_REV32_AN.bas` | `6d35f00ad2f341f3465159695195844a362f8d86` | 980.919 bytes | Revisão documental AN |
| `Sorteio/decompile/Sorteio_inventariado_REV32_AO.bas` | `a3ab2aa6d170aa7345e71d2c6a63dec2b810dd0a` | 984.232 bytes | Revisão documental AO |
| `Sorteio/decompile/Sorteio_reconstruido_REV32_AP.bas` | `852e5029c1d375b76fdedec2264be141956a926e` | 988.592 bytes | Reconstrução documental AP |
| `Sorteio/decompile/Sorteio_reconstruido_REV32_AQ.bas` | `9ce69a0ca503c17f12af5dd7d2d695f462d77e68` | 994.443 bytes | Reconstrução documental AQ |

As quatro revisões AN/AO/AP/AQ preservam os 18 cabeçalhos `Object:` e as 142 declarações de procedimentos detectadas no texto base. Os blocos documentais adicionados são apêndices; não devem ser confundidos com rotinas VB6 executáveis nem com um VBP compilável.

## Cobertura decompilada confirmada
Leitura estática do bloco `Object:` em `Sorteio.bas`:
- `frmSorteioRandomico`: 10.730 linhas, 47 declarações de procedimentos. Inclui handlers `cmdPlay`, `cmdPause`, `cmdCancelar`, `cmdConfRodada`, `tmrHora_Timer`, `tmrRelogio_Timer`, `tmrSorteio_Timer`, `tmrIniSorteio_Timer`, e rotinas internas `Proc_15_18` a `Proc_15_48`.
- `frmConfigGeralRodada`: 1.447 linhas, 11 declarações de procedimentos. Inclui `Form_Activate`, `cmdAtualizar`, `cmdFechar` e handlers para campos `txtVl_*` e `cboTipoRodada`.
- `frmProgramacao`: 3.309 linhas, 19 declarações de procedimentos, incluindo handlers de atualização, processamento, validação de inconsistências e grade.
- `qryBINGO`: contém o binder decompilado `Proc_11_0_49EF10` para `sp_SORTEIO`.
- O inventário geral do texto base contém 18 objetos e 142 declarações de procedimentos VB-like reconhecidas pelo padrão de cabeçalho. Esse total é métrica de extração textual, não contagem garantida de métodos VB6 originais.

O texto decompilado usa nomes sintéticos como `UnknownEvent_9` e chamadas `Unknown_VTable_Call`. Endereços VA, xrefs e pseudocódigo devem permanecer associados à evidência; não renomear eventos ou slots por intuição.

## Reclassificação dos bloqueios
1. **Não é bloqueio:** ausência de qualquer evidência VB6. Há fonte decompilada extensa e artefatos de descritores/inventário.
2. **Bloqueio parcial:** designer visual e recursos FRX originais não foram localizados na árvore atual.
3. **Bloqueio parcial:** projeto VBP original e referências/typelibs completos não foram localizados na árvore atual.
4. **Trabalho possível agora:** extrair mapas de controles/eventos, reconstruir contratos de handlers, mapear timers, callgraphs, campos de estado, ADO e strings; gerar fontes reconstruídas documentais e unidades VB6 seguras onde contratos estejam comprovados.
5. **Trabalho dependente de acesso local:** comparar hashes da cópia local mencionada pelo usuário com os blobs versionados, identificar se existem VBP/FRM/FRX/CTL/DSR/OCX adicionais fora da árvore e registrar a proveniência sem carregar componentes.

## Próxima execução
- Criar mapa estruturado de `frmSorteioRandomico`: evento/procedure, VA, chamadas internas, campos/offsets, controles citados e grau de confiança.
- Separar eventos de controles de procedimentos auxiliares e stubs COM desconhecidos.
- Fazer o mesmo para `frmConfigGeralRodada` e `frmProgramacao`.
- Comparar AP/AQ com a listagem base apenas em apêndices e registrar as adições documentais.
- Atualizar o projeto VB6 com módulos de código apenas quando o corpo e as dependências forem reconstruíveis sem inventar designer, referências ou contratos COM.
- Quando a estação local/remota estiver disponível, comparar o conteúdo local com os hashes Git; não assumir que um arquivo local é idêntico ao blob sem comparação.

## Segurança
Inspeção estática dos arquivos versionados. Nenhum executável legado foi iniciado. Nenhuma DLL/OCX/ActiveX foi carregada ou registrada. Nenhuma alteração de Registry, nenhuma conexão SQL e nenhuma execução de procedure. O conteúdo binário do VDD foi inventariado por blob/bytes, sem interpretar ou executar seu conteúdo nesta etapa. Nenhum arquivo de produção foi alterado.