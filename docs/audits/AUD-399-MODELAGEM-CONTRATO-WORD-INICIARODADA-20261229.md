# AUD-399 — Modelagem inicial do contrato WORD ByRef de IniciaRodada

Data: 2026-12-29  
Branch: docs/aud-242-form-descriptor-20261228

## Escopo

Converter para código puro, sem acesso ao banco, a evidência AUD-396 (predicado interno) combinada com a AUD-398 (valores passados por cmdPlay_Click).

## Evidência e modelo

No callsite cmdPlay_Click, após resposta Yes:
- caminho da venda interrompida: grava WORD FFFFh (-1);
- caminho de início de rodada: grava WORD 0000h (0);
- ambos passam o endereço de var_24 para IniciaRodada.

O predicado interno recuperado é:

    (Not arg_C) And (latestRoundId = formRoundId)

O operador Not sobre o argumento WORD é bitwise, não uma negação lógica de boolean. O modelo preserva a largura de 16 bits e combina operandos booleanos sem short-circuit:
- arg_C = 0: Not WORD = FFFFh, verdadeiro;
- arg_C = -1: Not WORD = 0000h, falso;
- arg_C = 1: Not WORD = FFFEh, verdadeiro;
- arg_C = -32768: Not WORD = 7FFFh, verdadeiro.

O predicado ainda exige igualdade entre o ID da última rodada recuperada e o ID da rodada no formulário. Não foi atribuído significado de negócio adicional aos outros valores WORD.

## Implementações criadas

C#:
- reconstruction/sorteio_csharp/Sorteio.Frame4D0750/IniciaRoundContract.cs
- Program.cs self-test expandido com casos de WORD, IDs iguais/diferentes e os argumentos -1/0.

Python:
- reconstruction/sorteio_python/src/sorteio_frame_4d0750/inicia_round_contract.py
- reconstruction/sorteio_python/tests/test_inicia_round_contract.py

## Validação e limitação

A suíte Python no staging remoto iniciou e executou 44 testes; o primeiro resultado foi 43 aprovados e 1 falha no teste de borda para -32768. A falha era expectativa de teste incorreta: o complemento de 16 bits de 0x8000 é 0x7FFF, portanto não zero. A expectativa foi corrigida no repositório e no staging.

Uma segunda execução foi iniciada, mas o serviço remoto falhou ao armazenar/retornar o resultado (fetch failed). Portanto, não se declara a suíte corrigida como aprovada. O teste C# também foi atualizado, mas ainda não foi executado nesta etapa.

## Segurança

Nenhuma conexão de banco, execução SQL, execução do Sorteio.exe ou carregamento de DLL/runtime. Nenhum dado de produção acessado. Alterações somente na branch de auditoria; sem merge ou promoção para main.