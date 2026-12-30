# AUD-466 — Inventário de handlers e correlação com cmdAtualizar de frmConfigGeralRodada

**Data:** 2026-12-30  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**HEAD antes da auditoria:** `bafdd10bea21262ffc6dc0933430812bef1df969`

## 1. Objetivo e fontes

Prosseguir a AUD-465 examinando o bloco integral de `Object: frmConfigGeralRodada` em `Sorteio/decompile/Sorteio.bas`, com foco no inventário de procedimentos e no handler `cmdAtualizar_UnknownEvent_9` (VA declarada pelo decompilador: `0047BCB0`).

Fonte consultada: `Sorteio/decompile/Sorteio.bas`, blob `633dd994a7db6d281533b3d517be53262a5ba8e3`. O bloco do objeto contém 54.864 caracteres e 12 declarações de procedimento reconhecidas pelo padrão de cabeçalho do arquivo.

## 2. Inventário de procedimentos observados

| Procedimento no decompilado | VA declarada |
|---|---:|
| `Form_Activate` | `0047D770` |
| `txtVl_Linha_UnknownEvent_11` | `00481000` |
| `txtVl_Serie_UnknownEvent_11` | `00481340` |
| `cboTipoRodada_UnknownEvent_10` | `0047B960` |
| `cmdAtualizar_UnknownEvent_9` | `0047BCB0` |
| `cmdFechar_UnknownEvent_9` | `0047D3E0` |
| `txtVl_Cartela_UnknownEvent_11` | `00480CE0` |
| `txtVl_Bingo_UnknownEvent_11` | `004809A0` |
| `txtVl_Acumulado_UnknownEvent_11` | `00480660` |
| `txtVl_SuperBingo_UnknownEvent_11` | `00481680` |
| `Proc_2_10_47FC00` | `0047FC00` |
| `Proc_2_11_4819C0` | `004819C0` |

Não há, nessa seção e nesse inventário emitido, procedimento com nome `txtFl_ValorPremioFixo` ou equivalente. Isso é evidência negativa limitada ao conteúdo decompilado: não prova ausência de controle não nomeado, propriedade persistida, valor calculado, binding indireto ou objeto externo.

## 3. Observações do handler cmdAtualizar

O corpo de `cmdAtualizar_UnknownEvent_9` cobre aproximadamente `0047BCD9–0047D3B4` no texto do decompilador. Entre os marcadores legíveis estão:

- `0047BE2D`: chamada a `frmConfigGeralRodada.Proc_2_10_47FC00`.
- `0047BEC0`: expressão de concatenação contendo o literal inicial `Update Rodada_Config Set Vl_Cartela =` e uma expressão de conversão/substituição sobre `var_4C`.
- Sequências análogas de concatenação para `Vl_Serie`, `Vl_Linha`, `Vl_Bingo`, `Vl_Acumulado` e `Vl_SuperBingo`.
- `0047C349`: construção de fragmento para `Qt_BolaMaxima =`.
- `0047C3FD–0047C511`: preparação de valores e chamadas `QueryInterface` apresentadas pelo decompilador.
- `0047C632`: `Set var_34 = Me`; `0047C63D`: marcador `SSCommand.DispID_A`.
- O próximo marcador exibido é `0047C65D`; o decompilado não mostra nesse ponto o literal `Fl_ValorPremioFixo` nem uma expressão legível que nomeie sua fonte.
- Mais adiante, o mesmo handler apresenta fragmentos `TipoRodada`, `Fl_HabilitarPreVenda` e `Dt_ProxTurno`, com operações de conversão/formatação e tratamento de Null.

As expressões emitidas pelo decompilador usam variáveis genéricas como `var_4C`, `var_34`, `var_7C` e `var_8C`, além de marcadores `DispID_A` e chamadas de vtable. Não atribuo a elas nomes de propriedades, índices de controles ou tipos COM sem desmontagem e correlação independente.

## 4. Correlação restrita com Fl_ValorPremioFixo

A evidência combinada permite afirmar apenas:

1. O handler `cmdAtualizar` é o local de construção dos fragmentos SQL-like de configuração, conforme a listagem decompilada.
2. O inventário de procedimentos nomeia seis handlers `txtVl_*`, mas não lista handler equivalente para `Fl_ValorPremioFixo`.
3. A AUD-464 localiza o literal nativo `Fl_ValorPremioFixo =` em `00419524`, com referência `0047C64D`; a listagem do handler no decompilado salta de marcadores na região `0047C63D` para `0047C65D`, sem mostrar o fragmento intermediário de modo legível.
4. Portanto, não há prova para associar o operando dinâmico a qualquer dos seis controles de texto, ao combo `cboTipoRodada`, a `Fl_Cancelar` ou a uma propriedade COM específica.
5. A ausência de um handler nomeado é uma restrição útil para buscas futuras, não uma conclusão de que o form não possui tal dado.

## 5. Consequências para reconstrução

Nenhuma alteração funcional foi feita nos projetos VB6, C# ou Python. Não criar controle `Fl_ValorPremioFixo`, não definir valor default, não adicionar conversão numérica/boolean, e não alterar SQL ou contrato de persistência com base apenas nesta listagem.

A próxima verificação deve obter bytes e instruções nativas do intervalo `0047C632–0047C65D`, identificar os operandos e acompanhar definições/uses antes de qualquer inferência sobre o valor. A análise precisa separar o endereço de referência ao literal, a chamada de concatenação e o valor efetivamente produzido.

## 6. Limites operacionais e validação

- `Sorteio.exe` não foi executado.
- Nenhuma DLL de runtime, OCX ou ActiveX foi carregada.
- Não houve acesso a Registry, banco de produção ou Neon; nenhum SQL/DML foi executado.
- Nenhuma análise headless do Ghidra foi executada nesta etapa.
- Builds e testes não foram executados.
- Nenhum arquivo de código VB6/C#/Python foi alterado.
- Somente esta documentação foi criada na branch de auditoria; `main` permaneceu fora do escopo.

## 7. Readback

Readback concluído; o conteúdo retornado corresponde ao relatório criado. Blob SHA inicial: `7eb3c4c4851917c207d9882593651fb0ad241903`. Commit SHA inicial: `16e95cd8f7079477babafc833b9253eaa3e33e77`. Contagem de linhas no readback inicial: 77.
