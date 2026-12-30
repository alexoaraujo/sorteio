# AUD-467 — Campos lidos em Form_Activate e ausência de binding explícito para Fl_ValorPremioFixo

**Data:** 2026-12-30  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**HEAD antes da auditoria:** `aa17819aa103bd351101d09dcd51a214c14d9580`

## 1. Objetivo

Correlacionar o carregamento de valores em `Form_Activate` de `frmConfigGeralRodada` com os campos concatenados em `cmdAtualizar`, procurando uma origem nomeada para `Fl_ValorPremioFixo`.

## 2. Fonte e método

Fonte: `Sorteio/decompile/Sorteio.bas`, blob `633dd994a7db6d281533b3d517be53262a5ba8e3`. Foi isolada a seção entre `Object: frmConfigGeralRodada` e o próximo cabeçalho `Object:`. A busca foi feita no bloco completo por nomes `Fl_`, `ValorPremio`, `Vl_`, `Qt_` e `TipoRodada`, mantendo os endereços emitidos pelo decompilador.

## 3. Campos nomeados no carregamento

Em `Form_Activate` (VA `0047D770`), o decompilado apresenta estas strings usadas em sequência de leitura/atribuição:

| VA da referência no decompilado | Nome |
|---|---|
| `0047DBB6` | `Vl_Cartela` |
| `0047DD86` | `Vl_Serie` |
| `0047DF56` | `TipoRodada` |
| `0047E0C7` | `Vl_Linha` |
| `0047E297` | `Vl_Bingo` |
| `0047E467` | `Vl_Acumulado` |
| `0047E637` | `Vl_SuperBingo` |
| `0047E807` | `Qt_BolaMaxima` |
| `0047E9BF` | `Qt_CartJogador` |
| `0047F269` | `Fl_HabilitarPreVenda` |

O carregamento mostra nomes de campos, formatação `#0.00` para valores monetários e referências a chamadas de vtable não resolvidas. Não converto os marcadores genéricos em propriedades específicas, pois o texto decompilado não estabelece o DISPID nem o contrato de cada chamada.

## 4. Resultado para Fl_ValorPremioFixo

A busca integral na seção `frmConfigGeralRodada` não encontrou a string `Fl_ValorPremioFixo` nem uma variante contendo `ValorPremio`. O nome também não aparece na lista de strings de campo exibidas em `Form_Activate`.

Esse resultado, combinado com AUD-466, mostra que:
- não há binding nomeado de `Fl_ValorPremioFixo` legível no `Form_Activate` decompilado;
- não há handler nomeado para um controle correspondente no inventário de procedimentos;
- o literal SQL-like ainda aparece no PE, conforme AUD-464, e a origem do valor concatenado continua não resolvida.

A ausência no texto decompilado não prova que o valor inexista no formulário ou que seja constante. Ele pode vir de um membro não identificado, dado de estado, valor calculado, campo não emitido pelo decompilador ou outra rotina. Nenhuma dessas hipóteses é adotada como conclusão.

## 5. Consequência

Não há base para criar um controle VB6, propriedade C#, variável Python, valor padrão ou validação para `Fl_ValorPremioFixo`. Nenhum código dos três projetos foi alterado.

Próximo passo necessário: desmontagem estática independente de `0047C632–0047C65D`, incluindo bytes, instruções e fluxo de dados, para identificar o operando entregue à concatenação. A análise deve também rastrear os caminhos de carregamento e persistência sem atribuir semântica a slots COM por suposição.

## 6. Limites operacionais

- O executável não foi executado.
- Nenhuma DLL de runtime, OCX ou ActiveX foi carregada.
- Não houve acesso a Registry, banco de produção ou Neon; nenhum SQL/DML foi executado.
- Ghidra headless não foi executado nesta etapa.
- Builds e testes não foram executados.
- Nenhum arquivo de código VB6/C#/Python foi alterado.
- Somente documentação foi criada na branch de auditoria; `main` não foi modificada.

## 7. Readback

Readback concluído; o conteúdo retornado corresponde ao arquivo criado. Blob SHA inicial: `1dcb1a722b07db873d5d9cdc62b1eb4139ecc65c`. Commit SHA inicial: `768c54443eb15fa334df9cb225ef0d5752e3103c`. Contagem de linhas no readback inicial: 65.
