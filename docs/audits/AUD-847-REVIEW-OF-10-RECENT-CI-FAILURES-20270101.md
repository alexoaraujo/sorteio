# AUD-847 — Revisão das dez falhas recentes do GitHub Actions

## Escopo
Revisadas as dez execuções com conclusão `failure` mais recentes no momento da auditoria, todas no workflow `VB6 TypeLib parser validation` da branch `reconstruction/vb6-source-parser-20261230`.

| Run | Falha observada | Causa-raiz | Correção aplicada |
|---:|---|---|---|
| 236 | AssertionError no gerador AUD-845 | O listing expõe o endereço como `4DA960`, enquanto a validação exigia `004DA960`. | Normalização de VA para oito dígitos hexadecimais no gerador; run 237 passou. |
| 235 | Teste AUD-845: `0 != 1` | A extração lexical ainda não removia corretamente os prefixos `loc_...` e/ou a preparação do frame do decompilador. | Remoção do rótulo antes de classificar a instrução e descarte conservador do setup `var_*= &H...`; teste focado passou no run 237. |
| 234 | Teste AUD-845: `0 != 1` | Mesma regressão do parser de corpo do procedimento. | Mesma correção consolidada acima. |
| 233 | SyntaxError no módulo de teste | O entrypoint do unittest foi gravado com sequência literal `\\n`, gerando sintaxe inválida. | Entry point regravado com newline real. |
| 232 | SyntaxError no módulo de teste | Mesma falha de serialização do entrypoint. | Correção do arquivo de teste. |
| 231 | SyntaxError no módulo de teste | Mesma falha de serialização do entrypoint. | Correção do arquivo de teste. |
| 230 | ImportError/SyntaxError ao carregar teste AUD-845 | O mesmo entrypoint malformado impedia a importação do módulo. | Entry point corrigido; py_compile e testes focados passaram no run 237. |
| 226 | NameError: `by_start` em AUD-843 | Refatoração da correspondência de blocos deixou referência a índice antigo, removido na estratégia de mapeamento por intervalo VA. | Implementação atual mapeia endereço ao intervalo nativo `[start, end_exclusive)`; teste e validação integral passaram em execução posterior. |
| 224 | AUD-844 esperava `ERROR_WRAPPER_ONLY_CANDIDATE` | `PropBag.ReadProperty` era indevidamente contado como chamada de negócio não classificada. | Inclusão de `propbag.readproperty` na lista de chamadas de framework. |
| 223 | Mesmo teste de tier AUD-844 | Mesma classificação incorreta de chamada intrínseca do runtime VB6. | Mesma correção aplicada e validada em execução posterior. |

## Resultado de regressão
- Run 237: **success**, incluindo suíte integral e validação AUD-845 após normalização de VA.
- Run 238: falhou na nova etapa AUD-846 devido a escaping excessivo da expressão regular no YAML; foi corrigido no commit `c9d090891428c99d59d4bb6e13376adedaf465f8`.
- Run 239: executando a validação corrigida no momento desta revisão.

## Observações
As falhas 223–226 são regressões históricas já resolvidas nas versões seguintes. As falhas 230–236 foram uma sequência de correções incrementais durante a introdução do AUD-845. Nenhuma alteração foi feita na branch `main`.

## Aditivo — falhas posteriores durante a integração AUD-846/AUD-849

Após a primeira revisão, a implementação das etapas nativas introduziu novas falhas transitórias. Considerando agora as dez falhas mais recentes (runs #246, #245, #244, #243, #238, #236, #235, #234, #233 e #232), os cinco primeiros grupos foram:

| Runs | Causa | Correção |
|---:|---|---|
| #246 e #245 | O retorno nativo estava presente como `ret    0x4`, mas a asserção exigia um único espaço. | A validação normaliza whitespace antes de conferir `ret 0x4`; o parser também registra o epílogo fora da janela imediata após a chamada. |
| #244 e #243 | AUD-849 foi posicionado antes da geração dos CSVs TypeLib em `$RUNNER_TEMP`. | Etapa movida para depois da geração e validação dos inventários TypeLib/SLTG. |
| #238 | Regex do validador AUD-846 foi emitida com barras invertidas duplicadas. | Regex corrigida; run #239 passou com a disassembly nativa anexada. |
| #236 | Formato de VA inconsistente no assertion do AUD-845. | Normalização de oito dígitos; run #237 passou. |
| #235 e #234 | Parser AUD-845 ainda incluía prefixos de rótulo/setup de frame. | Remoção dos rótulos e filtragem do setup de frame; run #237 passou. |
| #233 e #232 | Entry point do teste com newline literal inválido. | Entry point corrigido; run #237 passou. |

A execução #247 concluiu com **success** após as correções. A suíte completa, AUD-846, AUD-848 e AUD-849 passaram; os inventários TypeLib/SLTG foram gerados e os artefatos foram enviados. O AUD-849 examinou 7.344 registros em três arquivos e não encontrou correspondência para o slot 0x2B8. O resultado permanece limitado ao corpus examinado e não prova inexistência de interfaces externas.
