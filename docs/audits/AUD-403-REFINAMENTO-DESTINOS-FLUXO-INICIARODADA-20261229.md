# AUD-403 — Refinamento dos destinos de fluxo de IniciaRodada

Data: 2026-12-29  
Branch: docs/aud-242-form-descriptor-20261228  
Fonte primária desta reconciliação: `decompiler/15_SORTEIO_EXE/02_CODIGO/SORTEIO/REVISAO_TIMER_FLUXOS.md` e `REVISAO_PREDICADOS_ADO_IIDS.md`, conferidas entre si. Análise estática בלבד.

## Correção de precisão sobre os destinos

A revisão de fluxo detalhada em `REVISAO_TIMER_FLUXOS.md` discrimina três projeções da rotina `IniciaRodada`:

- projeção vazia;
- caminho que alcança `004BAE5E`;
- caminho que alcança `004BC517`.

Para o predicado `var_148`:

1. `004BADBF..004BADDA` calcula comparação Variant, operação Variant And e coerção Boolean.
2. Se `var_148` é não zero, o fluxo chega a `004BAE5E` em `004BAE13` e então salta para a saída em `004BB20F`. Portanto, este ramo **não** continua até `004BC517`.
3. Se `var_148` é zero, o fluxo desvia para `004BB214` e entra no caminho restante, cuja projeção alcança `004BC517`.

Isto refina a descrição simplificada dos destinos: `004BAE5E` é um trecho intermediário do ramo verdadeiro que sai logo depois; `004BB214` inicia o ramo alternativo que continua pelo restante da rotina. Não se atribuem rótulos de negócio como sucesso, falha ou retomada a esses caminhos.

## Relação com o output ByRef

A saída ByRef continua sendo independente do Boolean `var_148`:

- `004BA9F2`: inicializa o local de saída com -1.
- `004BAE20`: escreve zero no ramo de falha explícita já identificado.
- `004BABD8`: caminho de saída antecipada após resultado falso do slot `+7C0`, preserva o valor inicial -1.
- `004BC806/09/0D`: copia o local para `arg_10`.
- `004BC810`: zera EAX antes do retorno; não representa o output lógico ByRef.

A presente leitura não prova que todo caminho que alcança `004BB214` termina com o mesmo valor de output, nem que o destino `004BC517` seja sucesso funcional. O estado final depende das instruções subsequentes e deve ser rastreado antes de modelar novas saídas.

## Impacto nos projetos C# e Python

Nenhuma mudança de código foi feita nesta etapa. Os contratos existentes continuam limitados aos pontos já comprovados: predicado WORD/Variant no caminho comum, gate observado de `sp_NovaRodada` e valores locais de saída identificados. Acrescentar um resultado genérico para o ramo `004BB214` sem rastrear o restante seria extrapolação.

## Próxima investigação

A próxima análise deve decompor o intervalo `004BB214..004BC517` em blocos básicos, registrando:
- cada leitura/escrita de membro do formulário;
- cada consulta ADO e os valores efetivamente lidos;
- cada chamada COM indireta com slot ainda sem contrato;
- todos os destinos de saída e a atribuição vigente ao local ByRef;
- instruções de tratamento de erro/Resume, sem inferir semântica a partir apenas de rótulos do decompilador.

## Segurança e limites

Somente documentação de análise estática foi consultada. Não houve execução de `Sorteio.exe`, DLL ou OCX, nenhuma conexão ou execução SQL, nenhum acesso ao banco e nenhuma alteração em `main`. Nenhum merge ou promoção foi realizado.
