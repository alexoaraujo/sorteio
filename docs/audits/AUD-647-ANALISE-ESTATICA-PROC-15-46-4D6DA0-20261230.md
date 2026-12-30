# AUD-647 — Análise estática de Proc_15_46_4D6DA0 (2026-12-30)

## Escopo e método

Análise estática da listagem decompilada `Sorteio/decompile/Sorteio.bas`, sem executar o binário legado, carregar componentes COM/ActiveX ou acessar banco de dados.

- Repositório: `alexoaraujo/sorteio`
- Branch: `docs/aud-242-form-descriptor-20261228`
- Fonte: `Sorteio/decompile/Sorteio.bas`
- Blob SHA da fonte: `633dd994a7db6d281533b3d517be53262a5ba8e3`
- Intervalo do procedimento: linhas 23594–23794
- Procedimento: `Public Sub Proc_15_46_4D6DA0`
- VA inicial inferido do rótulo de entrada: `004D6DC9`
- VA final do bloco: `004D7A97`

Os números de linha são da listagem versionada, não de um fonte VB6 original.

## Call sites observados

A listagem contém chamadas para este procedimento em pelo menos quatro contextos:

| Linha | Call site / VA | Argumentos decompilados |
|---:|---|---|
| 13884 | `loc_004B85F3` | `(Me, Me)` |
| 14363 | `loc_004B956D` | `(Me, &H4DC284, Var_Ret_6, var_48)` |
| 16874 | `loc_004B0D86` | `(Me, var_E0)`, no fluxo de cancelamento analisado em AUD-646 |
| 17397 | `loc_004BBF50` | `(Me, Me, var_54, 00419F6Ch, 0000008Ch)` |

A forma e aridade dos argumentos exibidos pelo decompilador não devem ser tomadas como assinatura VB6 original. Há chamadas com aridades distintas e possíveis argumentos ocultos/variantes.

## Fluxo observável

1. O procedimento inicializa variáveis temporárias, configura `On Error Resume Next` e chama helpers `Proc_004A4860` e `Proc_004A7190` (linhas 23598–23614).
2. O fluxo consulta objetos/propriedades por chamadas de vtable ainda não identificadas (por exemplo, offsets `+0x50`, `+0x38`, `+0x54`, `+0x28` e `+0x34`).
3. Surgem explicitamente os identificadores lexicais `ID_Programacao` (linhas 23639 e 23681) e `Cd_Rodada` (linha 23660), usados em operações tardias sobre o objeto intermediário `var_34`.
4. O resultado de uma operação é convertido com `CInt` (linha 23673); mais adiante há atribuição de `CLng(9)` (linha 23695). O valor literal 9 é evidência do decompilado, mas seu significado não está estabelecido.
5. O procedimento formata uma data com `__vbaDateStr` e prepara os textos `"Próx"`, `"dd/mm"` e `"hh:mm:ss"` (linhas 23700–23716).
6. Há montagem de texto e chamada COM subsequente (linhas 23717–23726).
7. Um ramo alternativo começa em `loc_004D76EC`, faz operações de data/formatação e outra chamada COM (linhas 23727–23746).
8. O tratamento de erro registra o contexto lexical `"ProximaProgramacao"` e `"frmSorteioRandomico"`, e faz referência a `lblProxSorteio.Backdrop` (linhas 23747–23784).

## Conclusões com confiança delimitada

- **Alta:** o procedimento participa de um fluxo associado à apresentação da próxima programação, pois o próprio bloco contém `"ProximaProgramacao"`, `"Próx"`, `"dd/mm"`, `"hh:mm:ss"` e referência a `lblProxSorteio`.
- **Alta:** os identificadores `ID_Programacao` e `Cd_Rodada` são consumidos lexicalmente no bloco.
- **Média:** o procedimento parece montar/atualizar informação de próxima programação e data/hora na interface. A atribuição é limitada pela ausência de nomes de propriedades/controles resolvidos para as chamadas tardias.
- **Não demonstrado:** origem dos valores, ordenação/seleção de programação, regra para valor 9, significado de cada slot COM, efeitos transacionais ou persistência.
- **Não demonstrado:** que o procedimento execute ou não SQL. Não há chamada explícita a uma procedure SQL no corpo observado, mas helpers e interfaces COM podem encapsular operações não visíveis.

## Restrições para a reconstrução

- Não traduzir as chamadas `Unknown_VTable_Call` para propriedades VB6 nomeadas sem IID, typelib ou outra evidência independente.
- Não inferir que `ID_Programacao` ou `Cd_Rodada` correspondam a colunas/tabelas específicas.
- Não gerar SQL, adapters, designer, controles ou código executável a partir deste bloco isolado.
- Não ativar timers nem ligar o shell a ADO/COM.
- Preservar a listagem como evidência decompilada; qualquer implementação futura deve ter contrato independente e testes offline.

## Próximas análises

1. Isolar `Proc_15_19_4BA3C0` em subfluxos, com atenção às chamadas a `Proc_15_44_4D5EC0`, `Proc_15_21_4BCDF0`, `Proc_15_20_4BC830` e `Proc_15_46_4D6DA0`.
2. Analisar `Proc_15_38_4D0750` separando atualização visual, chamada a `Proc_0049EF10` e chamada a `Proc_15_41_4D38A0`.
3. Investigar estaticamente `Proc_004AA570`: no arquivo principal pesquisado, sua ocorrência encontrada é um call site na linha 16876; não foi localizada uma definição pública com esse identificador.
4. Só então atualizar os mapas de eventos e a matriz de rastreabilidade.

## Validação e segurança

- Análise estática da listagem; nenhum teste dinâmico deste procedimento foi executado.
- Nenhum executável, DLL, OCX, ActiveX ou typelibrary foi carregado.
- Nenhuma chave do Registry foi lida ou alterada.
- Nenhuma conexão, consulta ou procedure de banco foi executada.
- Nenhuma alegação de compilação VB6 é feita.
