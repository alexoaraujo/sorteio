# AUD-455 — Divergência na atribuição do limite 90 aos timers

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`

## Objetivo

Reconciliar a afirmação de AUD-382 de que `tmrSorteio_Timer` compara `QtBolaSorteada` (+0x9C) com 90 em `004B9E9A–004B9EA5` e zera +0x36 em `004B9F34–004B9F3D`.

## Evidência diretamente relida nesta rodada

Arquivo `Sorteio/decompile/Sorteio.bas`, blob `633dd994a7db6d281533b3d517be53262a5ba8e3`, 24.574 linhas.

1. O bloco `Private Sub tmrSorteio_Timer() '4B9E10` inicia na linha 14.097.
2. Nesse bloco, `loc_004B9EA5` contém a condição de `Me.WindowState`; em seguida o fluxo desabilita `tmrSorteio.Enabled` em `004B9EE3`.
3. O caminho principal testa o campo `+0x6C`, chama `Proc_15_19_4BA3C0` em `004B9F7B` e habilita `tmrIniSorteio.Enabled` em `004B9FB9`.
4. O caminho alternativo contém chamadas de vtable ainda não identificadas e chama `Proc_15_38_4D0750` em `004BA123`.
5. No trecho correspondente a `004B9F34–004B9F3D`, a listagem mostra apenas avanço de estado do decompilador; não mostra uma gravação zero em `[objeto+0x36]`.
6. O bloco seguinte, `tmrIniSorteio_Timer` (VA `004B8C80`), inicia na linha 14.208; nele, `004B8D7D` verifica se o campo 16-bit `+0x36` é diferente de zero. O timer desabilita a si próprio em `004B8D23`, calcula diferenças temporais e compara um Variant com 2. A listagem registra operação DateAdd com 30 segundos.

## Resultado da reconciliação

A listagem `Sorteio.bas` não confirma a atribuição feita em AUD-382 para o limite 90 no bloco de `tmrSorteio_Timer`, nem o reset de +0x36 no intervalo indicado. A interpretação correta neste momento é **divergência de fontes/atribuição de endereço não resolvida**, não prova de que o limite 90 inexiste no executável.

A fonte citada em AUD-382 (`original/Loto/Decompiler/Sorteio/frmSorteioRandomico.frm`) não está presente na árvore Git atual, conforme AUD-454. Portanto, não é possível decidir se a divergência decorre de outra versão do dump, erro de transcrição, endereço deslocado ou diferença entre artefatos.

## Correções aplicadas ao mapa de estado

Atualizado `reconstruction/frmSorteioRandomico-state-map.md`:
- removida a afirmação definitiva de que o timer compara +0x9C com 90 e zera +0x36;
- marcada a divergência AUD-382 versus `Sorteio.bas`;
- mantido +0x36 sem nome simbólico e sem atribuição de regra de negócio.

O contador `QtBolaSorteada` permanece comprovado por AUD-369 quanto ao incremento/indexação no fluxo de sorteio; este relatório não invalida esse mapeamento.

## Próximo passo

Recuperar e identificar por hash a fonte exata usada em AUD-382. Comparar o bloco completo de ambos os artefatos, incluindo fronteiras de procedures e instruções ao redor dos endereços citados. Não implementar limite, reset, intervalo ou estado de timer no projeto VB6 até essa comparação.

## Segurança e validação

Somente leitura estática de artefatos versionados e relatórios. Não houve execução do aplicativo, compilação VB6, testes, carregamento de OCX/ActiveX, acesso ao banco ou SQL. Nenhuma alteração em `main` e nenhum merge.
