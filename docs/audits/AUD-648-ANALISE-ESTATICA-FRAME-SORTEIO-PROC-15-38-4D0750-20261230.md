# AUD-648 — Análise estática do frame de sorteio Proc_15_38_4D0750 (2026-12-30)

## Escopo

Análise estática de `Sorteio/decompile/Sorteio.bas`, sem executar o legado nem carregar componentes.

- Branch: `docs/aud-242-form-descriptor-20261228`
- Blob da fonte: `633dd994a7db6d281533b3d517be53262a5ba8e3`
- Procedimento principal: linhas 22165–22498
- VA de entrada: `004D0779`
- VA final do bloco: `004D1A67`
- Call site localizado: linha 14156, `loc_004BA123`, dentro do fluxo de `Proc_15_19_4BA3C0`.

## Sequência observável em Proc_15_38_4D0750

1. Configura `On Error Resume Next` e desabilita explicitamente `tmrSorteio.Enabled` (linhas 22171–22180).
2. Lê/ajusta `WindowState` e prepara o texto que contém o sufixo literal `"ª bola sorteada"` (linhas 22187–22204).
3. Acessa `frmImgBola.imgBola.Parent`, faz cast para objeto `Label` e usa chamadas COM indiretas; o significado dos slots permanece desconhecido (linhas 22209–22230).
4. O caminho visual inclui `lblBolasRecentes.FormatLength` com índices literais 1, 2, 3 e 4, além de manipulações de `Caption` (linhas 22241–22379). O decompilado não permite concluir com segurança o tipo/contrato completo do controle.
5. Ajusta `MousePointer`, chama `Proc_0049EF10` e em seguida `Proc_15_41_4D38A0` (linhas 22380–22385).
6. Executa `DoEvents`, chama `Proc_00486EA0`, e acessa slots COM `+0x54` e `+0x1C8` (linhas 22386–22407).
7. Monta texto que contém `"para bater o prêmio"` (linhas 22408–22423).
8. Um ramo condicionado por uma palavra em memória volta a habilitar `tmrSorteio.Enabled = True` (linha 22441); o ramo alternativo chama `Proc_15_40_4D1D50` (linha 22450).
9. O tratamento de erro identifica o contexto como `"SortearBola"` / `"frmSorteioRandomico"` (linhas 22451–22460).

## Helper Proc_15_41_4D38A0

A definição está presente nas linhas 22960–23074, VA de entrada `004D38C9`. Ela:
- declara um array local de 16 strings;
- recebe `arg_C` e verifica conteúdo com `Trim`;
- usa `Len`, `Mid$`, `Right` e `CInt` para extrair segmentos da string;
- percorre segmentos em laço, com incremento de dois em uma variável de índice;
- prepara substrings e executa `QueryInterface` e chamadas COM;
- registra o contexto lexical `"MostraBilheteMaisAvancado"` em seu caminho de erro.

O bloco sugere tratamento/extração de segmentos de uma string relacionada à apresentação de bilhete, mas a gramática da string e a semântica dos slots COM não estão comprovadas. Não se deve atribuir ao array de 16 strings o significado de cartela, jogador ou prêmio sem evidência adicional.

## Dependências não resolvidas

- `Proc_0049EF10`: chamada observada na linha 22384; nenhuma definição com esse identificador foi localizada em `Sorteio.bas`.
- `Proc_00486EA0`: chamada observada nas linhas 22391 e 22409; sem contrato estabelecido nesta auditoria.
- `Proc_15_40_4D1D50`: chamado no ramo alternativo; ainda não analisado.
- Slots `+0x54`, `+0x5C`, `+0x1C8` e outros: não nomeados sem IID/typelib/assinatura independente.

## Conclusões

- **Alta:** este procedimento é um frame de apresentação associado à bola sorteada: há texto explícito `"ª bola sorteada"`, referência a `frmImgBola.imgBola`, `lblBolasRecentes` e contexto de erro `SortearBola`.
- **Alta:** o timer é desabilitado no início e reabilitado em um ramo específico, não em todos os caminhos de forma incondicional.
- **Média:** o helper `Proc_15_41_4D38A0` processa uma string em segmentos e está ligado ao caminho lexical `MostraBilheteMaisAvancado`.
- **Não demonstrado:** algoritmo de sorteio, origem do número exibido, persistência da bola, contrato dos controles, semântica de `Proc_0049EF10` e equivalência funcional com o código original.

## Impacto na reconstrução

Nenhuma mudança de código VB6/C#/Python é autorizada por esta evidência isolada. O shell continua neutro. Não se deve portar a lógica do frame antes de resolver a origem dos argumentos, a sequência de chamada e o contrato dos helpers/COM. Os testes existentes de sequência numérica não demonstram equivalência com este caminho de UI.

## Segurança e validação

Somente leitura estática da listagem. Nenhum binário/DLL/OCX/ActiveX/typelib carregado; nenhum Registry alterado; nenhuma conexão ou procedure de banco executada; nenhum build VB6 alegado.

## Aditivo de correlação ADO — AUD-654

A chamada `Proc_0049EF10` na linha 22384 está correlacionada pelo endereço `0x0049EF10` ao binder ADO `sp_SORTEIO`, conforme `python_qt/ado_inventory.py` e AUD-654. O contrato conhecido contém três entradas (`@Id_Rodada`, `@BolaSorteada`, `@Cancelar`) e quatro saídas (`@Cd_Jogada`, `@Qt_JogadoresParaBater`, `@Cartela`, `@FimRodada`), detalhadas e testadas de forma desconectada em AUD-640. Os valores concretos e o copyback do call site do frame ainda não estão resolvidos. Nenhuma procedure foi executada.


### Refinamento dos outputs de sp_SORTEIO e ramo FimRodada (AUD-917)

AUD-917 identifica `var_30` como `Cd_Jogada`, `var_28` como `Qt_JogadoresParaBater`, `var_24` como `Cartela` e `var_2C` como `FimRodada`, seguindo o contrato ADO de AUD-915. `Cd_Jogada` passa por `basRotinasBingo.Proc_5_1_486EA0` (alias `DescJogada`) e alimenta `lblStatus.Caption` e `lblQtArmado.Caption`; este ?ltimo inclui `" para bater o pr?mio "` e o contador quando positivo. `Cartela` segue para `Bilhete.NumerosCartela` (AUD-916).

O teste de `var_2C` em `004D1745`-`004D174B` resolve o ramo antes descrito genericamente: zero chama `VB6._Timer.put_Enabled(True)` em `tmrSorteio` (`004D1789`); n?o zero chama o slot `+0x7B0` em `004D17E5`, destino `004D1D50` / `Proc_15_40_4D1D50` (alias candidato `FinalizarRodada`). O alvo de finaliza??o desativa o timer em `004D1EE7`. Ver AUD-917 para VAs, controles e ressalvas.
