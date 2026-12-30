# AUD-593 — Cobertura dos reforços AUD-584/AUD-587 e estado de execução

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: e57322aa41a1db6d509e28669eb3e4c82f6dc02e

## Objetivo

Confirmar estaticamente que os reforços de teste publicados em AUD-584 e AUD-587 estão presentes nos arquivos atuais e que a documentação não os apresenta como executados.

## Evidência Python

- ball_sequence.py expõe draw_count/current_ball por properties somente leitura.
- test_ball_sequence.py contém test_state_properties_are_read_only, cobrindo atribuição externa e leitura/atualização normal.
- test_vb6_random.py contém test_timer_rounding_to_midnight_is_accepted, comparando o resultado de 23:59:59.999 com RandomizeFromTimerSingle equivalente a 86400.0.
- A árvore atual contém 51 métodos test_* em oito arquivos, conforme AUD-591.
- README Python declara explicitamente que 51 é contagem estática e não resultado de execução.

## Evidência C#

- Program.cs --self-test compara RandomizeFromTimeOfDay(23,59,59,999) com RandomizeFromTimerSingle(86400f), verificando igualdade do estado final.
- O projeto não tem suíte de testes C# separada; o teste está no ramo --self-test.
- README C# descreve a execução histórica em staging com .NET 10 e DOTNET_ROLL_FORWARD=Major; não afirma execução após a alteração AUD-587.

## Estado de execução

Os reforços estão presentes e foram relidos por GitHub. Não foram executados:
- python -m compileall;
- python -m unittest discover;
- dotnet build;
- dotnet run --self-test.

Nenhum log de execução atual foi produzido. A validação permanece pendente de staging isolado e autorização operacional.

## Decisão

Os testes adicionados/reforçados estão corretamente presentes. Nenhuma nova alteração de código ou documentação é necessária. Não marcar os testes como aprovados até execução real.

## Segurança e integridade

Nenhum processo foi iniciado. Nenhum build/teste foi executado. Nenhuma conexão SQL foi aberta. Nenhuma procedure/DML foi executada. Nenhum executável/DLL/OCX/ActiveX foi iniciado/carregado.

## Próxima etapa — AUD-594

Fazer checkpoint final da sequência AUD-580 a AUD-593 e das alterações de código/documentação, confirmar branch HEAD e main HEAD, e registrar a lista exata de pendências externas: execução de testes em staging, runtime .NET 8 nativo, dump original para arg_C e evidência real de registros Ghidra. Não iniciar processos nem alterar main.
