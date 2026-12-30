# AUD-594 — Checkpoint de integridade AUD-580–AUD-593 e pendências externas

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 837ba2aaf9ab6d29e0c1b6509fb75a4668645d91

## Objetivo

Conferir a presença dos relatórios AUD-580 a AUD-593, a sequência dos commits recentes, o estado dos arquivos alterados e a separação da branch main. Registrar pendências que dependem de staging, runtime ou novas evidências externas.

## Integridade da branch

HEAD autorizado:
- 837ba2aaf9ab6d29e0c1b6509fb75a4668645d91

HEAD main:
- 3486c9400db51205f512681472efee71cd3ae342

A árvore recursiva contém os 14 relatórios AUD-580 a AUD-593, sem lacunas ou duplicidades. Os commits recentes formam cadeia linear de pais; não há merge commit no intervalo consultado.

main permanece no commit documentado em AUD-532. Nenhuma escrita foi realizada em main, nenhum revert/reset/force-push foi executado.

## Alterações de código/documentação nesta linha

1. Python LegacyBallSequence: contador e bola atual passaram a propriedades somente leitura.
2. Python test_ball_sequence: teste de imutabilidade das propriedades adicionado.
3. C# Program.cs: self-test reforçado para comparar 23:59:59.999 com Timer Single 86400.
4. Python test_vb6_random: teste equivalente reforçado.
5. README Python: separação explícita dos vetores RNG sem Randomize e com Timer controlado; contagem estática atualizada para 51 métodos test_* em oito arquivos.
6. AUD-590 corrigida para registrar a contagem estática 51.
7. AUD-584–AUD-593 documentam análise, mudanças e estado pendente.

Os arquivos modificados foram relidos após escrita e os blob SHAs estão registrados em AUD-584, AUD-587, AUD-590 e AUD-591.

## Pendências externas

### Testes isolados
- Executar Python compileall e unittest discover em staging isolado.
- Executar dotnet build Release e --self-test em staging.
- As execuções não foram realizadas nesta sequência e dependem de autorização operacional separada.

### Runtime .NET
- O target C# é net8.0.
- A validação histórica foi feita com runtime .NET 10 e DOTNET_ROLL_FORWARD=Major.
- Falta validação em runtime nativo .NET 8.

### VB6
- Projeto permanece shell mínimo/DTO parcial.
- Falta projeto-fonte canônico, designers e declarações de controles/eventos.
- Não compilar nem abrir no IDE até obter fonte suficiente e autorização.

### Proveniência de arg_C
- A guarda local de reinício está documentada como signed WORD não-zero.
- A origem do valor apontado por arg_C em Proc_15_19 permanece desconhecida.
- A árvore atual não contém o dump integral original necessário para rastrear callers.

### Ghidra body ownership
- Schemas e dependências lógicas foram documentados até AUD-568.
- Nenhum Program Data Map, ADDRESS MAP, Symbols, Function Data ou SCOPE ADDRESSES foi decodificado no banco real.
- Body bounds de MethCallEngine/ProcCallEngine e pertencimento de 0xFD06C continuam desconhecidos.
- A linha permanece HOLD.

### SQL
- Nenhuma conexão ou procedure foi executada.
- Testes integrados exigem clone isolado, schema validado e dados sintéticos.
- Nunca acessar produção/Neon nesta etapa.

## Decisão

Checkpoint íntegro. A branch autorizada permanece isolada e a main permanece inalterada. As alterações atuais são limitadas a encapsulamento e testes/documentação; não alteram regras de negócio nem persistência.

A próxima ação com maior valor é executar a suíte isolada após autorização explícita de staging. Enquanto isso, não repetir a análise estática de mesmo escopo nem inventar dados ausentes.

## Segurança e integridade

Nenhum workflow foi executado. Nenhum merge/promoção ocorreu. Nenhum reset/force-push foi executado. Nenhum executável, DLL, OCX ou ActiveX foi iniciado/carregado. Nenhuma conexão SQL/Neon foi aberta. Nenhum SQL/DML foi executado. Nenhum build/teste foi executado nesta etapa.

## Próxima etapa — AUD-595

Preparar uma lista operacional mínima para staging isolado com comandos, variáveis de ambiente que devem estar ausentes, artefatos de log a preservar e critérios de aprovação. Não executar os comandos nem criar ambiente; aguardar autorização operacional.
