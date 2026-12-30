# AUD-644 — Mapa de eventos, controles e timers de frmSorteioRandomico
Data: 2026-12-30

## Identidade
Repositório: `alexoaraujo/sorteio`
Branch: `docs/aud-242-form-descriptor-20261228`
HEAD antes da escrita: `de2256d206fa4ecbf24e69f7dc640424ffcdcd09`
Fonte principal: `Sorteio/decompile/Sorteio.bas`, blob `633dd994a7db6d281533b3d517be53262a5ba8e3`.

## Método
Foi isolado o bloco `Object: frmSorteioRandomico` até o próximo cabeçalho `Object:`. O bloco contém 10.730 linhas e 47 declarações de procedimento. Os endereços entre aspas nos cabeçalhos são VAs extraídos pelo decompilador. Esta matriz é uma leitura estática; não executa o aplicativo nem resolve automaticamente os slots COM.

## Matriz de eventos e timers
| Membro decompilado | VA | Evidência observada | Limite de interpretação |
|---|---:|---|---|
| `cmdCancelar_UnknownEvent_9` | `0x004B0420` | Chama `Proc_15_18_4B0730` com argumento adicional `1`. | Nome de evento normalizado para `cmdCancelar_Click` no bloco de tratamento de erro; manter o nome UnknownEvent como origem. |
| `cmdConfRodada_UnknownEvent_9` | `0x004B12A0` | Executa `frmConfigGeralRodada.Show 1`. | Modalidade visual observada; não recupera designer da tela aberta. |
| `cmdPause_UnknownEvent_9` | `0x004B2140` | Duas chamadas `AutoSize`; chamadas `Unknown_VTable_Call` nos offsets `+0x54` e `+0x1C8`. | Não nomear as operações como Pause/Resume de componente sem IID/typelib. |
| `cmdPlay_UnknownEvent_9` | `0x004B2610` | Testa palavra em `[edx+0x36]`, usa `lblProxSorteio` e executa chamadas COM indiretas. | Fluxos de iniciar/retomar aparecem em ramos, mas os contratos dos slots e de alguns campos seguem parciais. |
| `tmrRelogio_Timer` | `0x004B7730` | Desabilita `tmrRelogio`, atualiza `txtDt_Atual` com formato `HH:MM:SS` e reabilita o timer. | Evidência direta de atualização de texto/relógio; intervalo e comportamento real de execução não são inferidos aqui. |
| `tmrHora_Timer` | `0x004B7C50` | Desabilita `tmrHora`; testa palavras em offsets `+0x34` e `+0x38`; chama rotinas auxiliares e slot `+0x54`. | Não inferir nome/semântica dos campos nem do slot COM. |
| `tmrIniSorteio_Timer` | `0x004B8C80` | Desabilita `tmrIniSorteio`; usa `DateDiff`, aritmética inteira e vários ramos temporais. | O algoritmo completo precisa ser decomposto por ramo e confrontado com os relatórios AUD-382/AUD-456/AUD-588. |
| `tmrSorteio_Timer` | `0x004B9E10` | Desabilita `tmrSorteio`; testa `WindowState` e offset `+0x6C`; chama `Proc_15_19_4BA3C0`; habilita `tmrIniSorteio`; possui slots `+0x54` e `+0x1C8`. | Não traduzir chamadas indiretas em operações de UI sem typelib/IID. |

## Procedimentos auxiliares no mesmo objeto
O bloco também declara `Proc_15_18_4B0730` até `Proc_15_48_4D7D70`, além de `AchaJogoRodadaAtual` e `AtuInfoRodada`. A existência e os endereços dessas rotinas são evidência; seus contratos devem ser documentados individualmente com callsites, argumentos, offsets e efeitos observados.

## Controles citados no bloco
A extração lexical encontrou identificadores como `cmdCancelar`, `cmdConfRodada`, `cmdPause`, `cmdPlay`, `cmdProgramaDia`, `cmdProgramacao`, `cmdVerVenda`, `cboProgramacao`, `txtDt_Atual`, `lblAviso`, `lblBolasRecentes`, `lblCartelaFim`, `lblCartelaIni`, `lblProxSorteio`, `lblQtArmado`, `lblQtCartelas`, `lblQtJogador`, `lblQt_BolaMaxima`, `lblRodada`, `lblStatus`, `lblTipoRodada` e campos `lblVl_*`. Isso é um inventário de identificadores referenciados no pseudocódigo, não um dump de propriedades do designer nem prova de que todos os controles tenham a mesma classe/tipo esperado pelo nome.

## Decisões para a reconstrução VB6
1. Preservar os nomes `UnknownEvent_*` nos comentários de proveniência; nomes `_Click` são rótulos recuperados de chamadas de logging/erro, não necessariamente prova suficiente do nome original do evento.
2. Não gerar chamadas `Unknown_VTable_Call` no projeto reconstruído.
3. Não ativar timers automaticamente no shell. Os intervalos, estado inicial, ordem de eventos e dependências visuais precisam de evidência independente.
4. Não adicionar controles apenas porque aparecem no texto decompilado. Primeiro correlacionar descriptor VDD, registros do formulário, propriedades e recursos.
5. Avançar decompondo `Proc_15_18_4B0730`, `Proc_15_19_4BA3C0` e `Proc_15_38_4D0750` com os callsites já documentados.

## Relação com o projeto editável
O projeto `reconstruction/sorteio_vb6` permanece shell neutro. Esta auditoria cria mapa de proveniência, não afirma que os 47 procedimentos já foram convertidos para VB6 compilável. O código decompilado contém registradores, labels, helpers do runtime e chamadas COM desconhecidas, exigindo reconstrução antes de incorporar módulos executáveis.

## Segurança
Somente leitura estática do arquivo versionado. Nenhum executável legado, DLL, OCX, ActiveX ou Registry foi utilizado. Nenhuma conexão SQL foi aberta. Nenhum procedimento ou timer foi executado.