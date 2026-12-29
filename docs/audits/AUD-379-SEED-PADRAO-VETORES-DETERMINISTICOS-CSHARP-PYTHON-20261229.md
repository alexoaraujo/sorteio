# AUD-379 — Seed padrão confirmada e vetores determinísticos C#/Python

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Base:** AUD-376 (recorrência MSVBVM60), AUD-378 (cadeia do construtor/accessor), AUD-380 (TlsGetValue/GetLocalTime)  
**Escopo:** integrar a seed padrão comprovada do runtime 6.00.9782 e validar vetores determinísticos dos dois projetos.

## 1. Evidência que autoriza o default

A desmontagem offline da DLL 6.00.9782 correlaciona:
- construtor em 0x660EA815, que prepara o contexto e o membro +0x2C;
- chamada a 0x660093AB com endereço de saída &[objeto+0x2C];
- inicialização do bloco alocado, incluindo mov dword ptr [esi+4], 0x50000 em 0x660093EB;
- publicação do ponteiro no membro +0x2C em 0x66009452;
- accessor 0x660DD32D, que chama 0x660EA889;
- função 0x660EA889, que retorna [objeto+0x2C].

O campo +4 desse bloco é o mesmo estado consumido pelos helpers rtcRandomNext/rtcRandomize analisados em AUD-376. A identidade do bloco é estabelecida pela cadeia construtor → membro +0x2C → accessor, portanto 0x00050000 deixa de ser apenas fixture e passa a seed padrão documentada.

## 2. Alterações implementadas

### C#
- LegacyVb6Random.DefaultInitialState = 0x00050000.
- Construtor sem argumentos usa a seed padrão; construtor com DWORD explícito permanece disponível.
- Self-test verifica dez transições consecutivas (estado e Single retornado).
- Self-test verifica prefixo determinístico das 90 bolas: 30, 16, 11, 78, 3, 47, 85, 8, 71, 76.
- A permutação continua validada como contendo exatamente 90 valores distintos.

### Python
- DEFAULT_INITIAL_STATE = 0x00050000.
- Construtor de LegacyVb6Random passa a aceitar ausência de argumento e mantém injeção explícita.
- Teste verifica dez transições consecutivas e prefixo determinístico da sequência de 90 bolas, além da permutação completa.

## 3. Vetor RNG de referência

| Passo | Estado DWORD após avanço | Single retornado (aprox.) |
|---:|---:|---:|
| 1 | 0x00B49EC3 | 0.7055475 |
| 2 | 0x00888E7A | 0.5334240 |
| 3 | 0x00945B55 | 0.5795186 |
| 4 | 0x004A20C4 | 0.2895625 |
| 5 | 0x004D4C77 | 0.3019480 |
| 6 | 0x00C6555E | 0.7747401 |
| 7 | 0x000396A9 | 0.01401764 |
| 8 | 0x00C2BEC8 | 0.7607236 |
| 9 | 0x00D0826B | 0.8144900 |
| 10 | 0x00B58382 | 0.7090379 |

O prefixo acima é um vetor-base derivado da seed recém-criada, sem chamada Randomize. Ele valida o estado inicial isoladamente e não representa a sequência efetiva de SortearTodasBolas, que chama Randomize sem argumento antes do embaralhamento.

### Vetor com Randomize/Timer controlado

Para validar a ordem efetiva sem depender do relógio do staging, o self-test injeta um Timer fixo de 12:00:00.125 após criar o estado padrão:

- Estado após Randomize: 0x00870800.
- Prefixo de dez bolas: 48, 64, 74, 51, 30, 60, 39, 49, 29, 8.

Esse vetor cobre seed padrão → mistura Timer/Single → LCG → mapeamento Fix(i*Rnd)+1 → trocas descendentes. A execução real permanece dependente do Timer capturado no instante do sorteio; o valor fixo serve somente como vetor reprodutível.

## 4. Validação executada

As alterações foram sincronizadas ao staging remoto e validadas:
- Python: compileall concluído e unittest discover — 26 testes aprovados.
- C#: dotnet build --configuration Release — 0 warnings, 0 errors; self-test — sucesso (6 casos de classificação, conversões VB6, mapeamento RNG Single, LCG e sequência de 90 bolas).
- O staging possui runtime .NET 10, enquanto o projeto tem target net8.0; o self-test foi executado com DOTNET_ROLL_FORWARD=Major. Isso valida o assembly e o comportamento do self-test no runtime disponível, mas não substitui uma execução em runtime nativo .NET 8.

Não executar o EXE legado ou a DLL, não conectar banco, não executar SQL/DML e não promover/mesclar para main.

## 5. Segurança e escopo

Análise estática offline da DLL e edição dos projetos de reconstrução. Nenhuma execução do binário original, nenhuma conexão ao banco, nenhuma gravação SQL e nenhuma alteração em main.
