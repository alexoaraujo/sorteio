# AUD-462 — Form_Activate, cmdAtualizar e limites da evidência de UI

**Data:** 2026-12-30  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**HEAD antes da criação:** `065921df5ff86aa0d3823f22c42e13f60fec803d`

## 1. Objetivo

Continuar a investigação de `frmConfigGeralRodada` depois da reconciliação DDL (AUD-460) e das procedures/callsites ADO (AUD-461), sem criar controles ou eventos presumidos e sem atribuir semântica a slots COM desconhecidos.

## 2. Fonte e integridade

- Arquivo: `Sorteio/decompile/Sorteio.bas`.
- Blob SHA: `633dd994a7db6d281533b3d517be53262a5ba8e3`.
- `frmConfigGeralRodada.Form_Activate`: linhas 446–957; VA `0047D770`.
- `frmConfigGeralRodada.cmdAtualizar_UnknownEvent_9`: linhas 1141–1407; VA `0047BCB0`.
- `frmConfigGeralRodada.cboTipoRodada_UnknownEvent_10`: linhas 1083–1139; VA `0047B960`.
- Wrappers `txtVl_Cartela_UnknownEvent_11`, `txtVl_Bingo_UnknownEvent_11`, `txtVl_Acumulado_UnknownEvent_11`, `txtVl_Linha_UnknownEvent_11`, `txtVl_Serie_UnknownEvent_11`, `txtVl_SuperBingo_UnknownEvent_11`: linhas 1473–1718, com endereços individuais registrados nos cabeçalhos.
- O arquivo foi relido do branch e o blob SHA confere com o usado em AUD-460/AUD-461.

## 3. Form_Activate — propriedades e rótulos observados

O bloco contém literais de nomes de propriedades associados à configuração:

- `Vl_Cartela`
- `Vl_Serie`
- `TipoRodada`
- `Vl_Linha`
- `Vl_Bingo`
- `Vl_Acumulado`
- `Vl_SuperBingo`
- `Qt_BolaMaxima`
- `Qt_CartJogador`
- `TipoSerie`
- `Fl_HabilitarPreVenda`
- `Dt_ProxTurno`

Também foram recuperados:

- Título `CONFIG. RODADA ATUAL`.
- Mensagem `Configuração Inexistente !!!`.
- Formato literal `#0.00` para apresentação de valores monetários.
- Formato literal `#0` em outra apresentação numérica.
- Rótulos `12000 cartelas` e `24000 cartelas` durante a configuração de `TipoSerie`.

Os rótulos não fornecem, por si só, a correspondência entre texto e valor armazenado de `TipoSerie`. Não foi criado enum nem limite com base nesses textos.

O corpo utiliza nomes de propriedades e chamadas de helpers COM/Forms. Como o designer original não está disponível e os slots não foram identificados independentemente, não se atribuiu função exata a cada chamada de vtable nem se concluiu a origem física dos valores.

## 4. cmdAtualizar — formatação e mensagens

O handler contém os seguintes literais observáveis:

- `Update Rodada_Config Set Vl_Cartela =` e concatenações para valores de configuração.
- `Dt_ProxTurno = Null` em um caminho de montagem.
- Formatos `dd/mm/yyyy` e `hh:mm:ss`.
- Mensagem de sucesso `Configuração atualizada !`.
- Título `Alterar Configuração da Rodada`.
- Prompt `Alterar Configuração para a Rodada que está em Venda`.

AUD-313/AUD-295/AUD-297/AUD-299 continuam sendo a referência para a sequência de concatenação e para a chamada `ADODB.Connection15.Execute`. Esta auditoria não reinterpretou os offsets de vtable nem modificou a sequência SQL.

O bloco contém o prompt relativo à rodada em venda, mas a listagem de strings do próprio handler não contém o literal `sp_AtuConfigRodadaEmVenda`. Isso não prova que nenhum helper possa realizar trabalho indireto; significa apenas que não há chamada direta nominal demonstrada neste bloco. Não vincular o prompt à procedure apenas pela semelhança funcional.

## 5. Wrappers de eventos e validação

Os wrappers `txtVl_*` e `cboTipoRodada_*` incluem nomes de contexto como `txtVl_Linha_KeyPress`, `txtVl_Serie_KeyPress` e `cboTipoRodada_KeyPress` no caminho de tratamento de erro.

Na região decompilada examinada não foram recuperados identificadores `KeyAscii`, comparações explícitas de caracteres, whitelist, `IsNumeric`, `Asc` ou `Chr` que permitam reconstruir uma regra de validação numérica. Os nomes de contexto não bastam para afirmar quais teclas eram aceitas ou rejeitadas.

Não criar handlers KeyPress substitutos nem validações numéricas especulativas. A classe de estado VB6 continua sem controles/eventos presumidos.

## 6. Correlação com AUD-460/AUD-461

- O conjunto de propriedades da tela é compatível com campos presentes no DDL de `dbo.Rodada_Config`, mas a leitura de propriedade não demonstra por si só a origem do dado nem uma linha de tabela.
- A presença de `Fl_HabilitarPreVenda` e `Dt_ProxTurno` na ativação estática não prova que todos os demais campos sejam carregados no mesmo caminho.
- A existência de `sp_AtuInfoRodada_Config` e `sp_AtuConfigRodadaEmVenda` no snapshot SQL não demonstra que `cmdAtualizar` as invoque.
- A atualização textual de `Rodada_Config` no handler permanece separada das duas procedures SQL examinadas em AUD-461.

## 7. Decisão de reconstrução

- Nenhuma lógica funcional foi acrescentada a VB6, C# ou Python.
- Não foram criados controles, eventos, timers, enums ou limites.
- Os READMEs dos três projetos receberam apenas documentação das propriedades, formatos, rótulos e limites da evidência.
- Não houve mudança nos adaptadores de banco.

### Arquivos atualizados e readback

| Arquivo | Commit | Blob SHA | Linhas |
|---|---|---|---:|
| `reconstruction/sorteio_vb6/README.md` | `62d28e64e7afa40d3bfad6e43804e77c535fcc7c` | `a05c4e1a934bcaf614365f921d4099eb0a71f40d` | 75 |
| `reconstruction/sorteio_csharp/README.md` | `53e2a188f31e9d3ba2525247efce39d75d9584fa` | `b70f77f249d470d9ea3a5702a0a31faf93051964` | 62 |
| `reconstruction/sorteio_python/README.md` | `065921df5ff86aa0d3823f22c42e13f60fec803d` | `73afb5f2a8555dec5dd32aa3628fcd1a2ddc1de9` | 68 |

Readback foi executado após cada gravação; cada blob SHA lido coincide com o blob SHA gravado.

## 8. Pendências

1. Recuperar o designer original e as propriedades efetivas dos controles.
2. Identificar os helpers COM usados para ler/preencher propriedades sem atribuir semântica especulativa a slots.
3. Recuperar o fluxo completo do prompt de alteração da rodada em venda e demonstrar ou excluir eventual chamada indireta a `sp_AtuConfigRodadaEmVenda`.
4. Recuperar validações de entrada a partir de evidência independente, não de nomes de contexto.
5. Resolver chave/escopo do UPDATE e divergência de parâmetros de `sp_AtuInfoRodada_Config`.

## 9. Testes e segurança

- Builds VB6/C#/Python: não executados.
- Testes unitários/integração: não executados.
- `Sorteio.exe`: não executado.
- `MSVBVM60.DLL`, OCX e ActiveX: não carregados.
- Registry: não alterado.
- Banco/Neon: nenhuma conexão e nenhum SQL/DML executado.
- Nenhuma alteração em `main`; nenhum merge, reset, promoção ou force-push.

## 10. Conclusão

AUD-462 recupera evidência de apresentação e de fluxo de interface para `frmConfigGeralRodada`, incluindo nomes de propriedades, formatos, rótulos e prompt pós-atualização. Não recupera designer, semântica de slots COM ou validações de entrada suficientes para reconstruir os controles. A atualização de código permanece bloqueada até a resolução dessas lacunas.
