# AUD-377 — Implementação e validação do LCG MSVBVM60 em C# e Python

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Dependência:** AUD-374 (VARIANT opcional omitida), AUD-375 (identidade DLL) e AUD-376 (recorrência/Timer)

## 1. Implementação

### C#
Arquivo: reconstruction/sorteio_csharp/Sorteio.Frame4D0750/LegacyVb6Random.cs

Implementa:
- estado DWORD inicial explicitamente injetado (não presumido);
- mistura de Timer convertido para Single com a fórmula de bits recuperada em AUD-376;
- avanço LCG de 24 bits: (0xFFC39EC3 - state*0x2BC03) & 0xFFFFFF;
- saída Single state / 2^24;
- integração com LegacyBallSequence por trocas descendentes e mapeamento Fix(i*r)+1.

### Python
Arquivo: reconstruction/sorteio_python/src/sorteio_frame_4d0750/vb6_random.py

Implementa as mesmas operações, com conversão explícita para IEEE-754 binary32 antes de misturar os bits e antes de retornar a amostra. A conversão do Timer para Single também é reproduzida.

### Fronteira de estado inicial
Ambas as implementações exigem o DWORD inicial como argumento. A investigação do objeto de estado por contexto/thread ainda não estabeleceu o valor inicial efetivamente instalado pelo runtime em cada thread. O valor 0x00050000 usado em um teste é apenas um vetor de teste explícito, não uma afirmação de que esse seja o seed inicial do Sorteio.exe.

## 2. Casos de teste

- transição LCG de 24 bits com estado de teste conhecido;
- mistura de Timer Single e preservação dos bytes externos do DWORD;
- arredondamento do Timer para Single antes da mistura;
- fronteira 23:59:59.999, que pode arredondar para Single 86400.0;
- rejeição de valores não finitos/fora do domínio;
- permutação de 90 bolas sem duplicatas;
- mapeamento de índice [1,i] e limites do vetor.

## 3. Resultados de validação no staging

### Python
- `python -m compileall -q src tests`: sucesso.
- `python -m unittest discover -s tests -v`: **25 testes aprovados**.
- Nenhuma conexão de banco nos testes.

### C#
- `dotnet build --configuration Release`: sucesso, **0 avisos e 0 erros**.
- `--self-test`: sucesso, mensagem:
  `OK: 6 casos de classificação + conversões VB6 + mapeamento RNG Single + LCG MSVBVM60 + sequência 90 bolas.`
- O projeto permanece target net8.0. Como o staging dispõe de runtime .NET 10 e não de runtime .NET 8, a execução do self-test usou `DOTNET_ROLL_FORWARD=Major`. Isso não equivale a validar em runtime nativo .NET 8.

## 4. Limites

A recorrência e a mistura de Timer estão implementadas conforme a desmontagem estática de MSVBVM60 6.00.9782. Ainda não foi reconstruída a inicialização completa do objeto de estado por contexto/thread, nem provado o DWORD inicial usado no primeiro Randomize. Portanto, a implementação é uma reconstrução algorítmica forte e testada, mas a equivalência da sequência completa do Sorteio.exe ainda não deve ser declarada. Também não foi feita comparação com execução do runtime legado, pois a DLL e o EXE não foram executados.

## 5. Segurança

Testes executados apenas nos projetos C#/Python isolados, sem conexão SQL. Nenhuma stored procedure/DML foi executada; nenhum banco foi conectado; Sorteio.exe e MSVBVM60.DLL não foram executados/carregados; nenhum ActiveX foi registrado. Nenhum commit foi promovido a main.
