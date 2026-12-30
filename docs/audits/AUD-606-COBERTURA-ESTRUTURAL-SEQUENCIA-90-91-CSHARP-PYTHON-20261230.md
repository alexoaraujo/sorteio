# AUD-606 — Cobertura estrutural do vetor 90/91 e alinhamento C#/Python

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 9931637e271be7a5351c9344bd42924db1f3d8ef

## Objetivo

Revisar a cobertura estática da inicialização, permutação, preservação textual, ordem de consumo e limite 90/91 em C#/Python. Alinhar uma asserção de estado pós-limite que já existia em Python e faltava no self-test C#.

## Evidência estrutural

AUD-370 estabelece:
- 90 valores textuais "1".."90";
- trocas descendentes in-place;
- contador incrementado antes de consultar o elemento;
- limite operacional de 90 posições;
- elemento copiado para NBolaAtual como string.

## Python

Arquivo tests/test_ball_sequence.py, blob 1ffaf117ad8235df6297c5a43f2dd9a14d888fd7:
- test_identity_selector_preserves_initial_order verifica callbacks 90..1 e sequência inicial "1","2";
- test_descending_swaps_preserve_all_90_values verifica conjunto textual 1..90, ausência de duplicatas e contador 90;
- test_91st_draw_is_out_of_bounds verifica exceção na 91ª leitura e contador 91;
- test_state_properties_are_read_only verifica exposição read-only e atualização interna;
- testes adicionais cobrem mapeamento RNG e seletor inválido.

## C# antes da alteração

Program.cs, blob anterior ad739421fca33e9c38d472670049f05164a820f5:
- verifica ordem inicial;
- verifica permutação com exatamente 90 strings distintas e conteúdo 1..90;
- verifica exceção na 91ª leitura;
- não verificava explicitamente o valor do contador após a exceção.

## Ajuste aplicado

Arquivo: reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Program.cs  
Commit: 9931637e271be7a5351c9344bd42924db1f3d8ef  
Blob SHA: a4fb5d706c24d5960d3491dbff1a3b2adaed9fe3  
Linhas: 184  
Readback: conteúdo integral confirmado.

Após capturar IndexOutOfRangeException na 91ª leitura, o self-test agora exige swapped.DrawCount == 91. Isso espelha a asserção Python e documenta a semântica observada: o contador é incrementado antes da tentativa de acesso ao slot.

Nenhuma lógica de produção foi alterada; somente a asserção do self-test foi reforçada.

## Decisão

A cobertura estrutural está alinhada nos dois projetos para:
- inicialização textual e ordem de chamadas;
- permutação completa sem perda/duplicação;
- contador separado da bola atual;
- incremento antes da leitura;
- estado do contador após a 91ª tentativa.

O C# não possui suíte separada; a cobertura está no ramo --self-test. A contagem de 51 métodos Python permanece a contagem estática documentada em AUD-591.

## Validação pendente

A alteração foi publicada e relida, mas não foi compilada nem executada. Não declarar self-test aprovado. A validação de runtime .NET 8 nativo permanece pendente.

## Segurança e integridade

Somente Program.cs foi alterado nesta etapa. Nenhum build/teste foi executado. Nenhum workflow foi disparado. Nenhum executável, DLL, OCX ou ActiveX foi iniciado/carregado. Nenhuma conexão SQL/Neon foi aberta. Nenhuma procedure/DML foi executada.

## Próxima etapa — AUD-607

Fazer checkpoint dos relatórios AUD-601–AUD-606, confirmar readbacks e a separação main/branch. Identificar as pendências externas sem repetir análises já fechadas. Não executar build/testes ou workflows sem staging autorizado.
