# AUD-614 — Matriz de evidências de validação por linguagem

Data: 2026-12-30  
Repositório: alexoaraujo/sorteio  
Branch: `docs/aud-242-form-descriptor-20261228`  
Base de auditoria: `61cc955645ddb3048bdc6fb28ae7ef983fe62823`

## Objetivo

Consolidar o que foi efetivamente validado por linguagem após AUD-613 e separar resultados executados de lacunas de toolchain, integração e equivalência com o legado. Este relatório não altera nem amplia contratos funcionais.

## Matriz de validação

| Área | Evidência disponível | Resultado | Limite |
|---|---|---|---|
| Python — sintaxe/bytecode | `python -m compileall -q src tests`, Python 3.14.7 | Aprovado, exit code 0 | Não é validação de compatibilidade com todas as versões suportadas nem do runtime VB6 |
| Python — testes unitários | `python -m unittest discover -s tests -v` | 51 testes, 51 aprovados, exit code 0 | Testes isolados; não conectam ao SQL Server |
| C# — compilação | `dotnet build ... --configuration Release` | Aprovado, 0 warnings, 0 errors | SDK instalado 10.0.405; target declarado net8.0 |
| C# — self-test | `dotnet run ... --no-build -- --self-test` | Aprovado, exit code 0 | Executado com `DOTNET_ROLL_FORWARD=Major` no runtime 10.0.16 |
| VB6 — projeto | Inspeção estática do VBP, FRM e CLS versionados | Somente inventário estático | Nenhum build/IDE executado; não há evidência de toolchain VB6 instalada |
| Integração SQL | Variável de conexão ausente nos processos de validação | Não executada | Nenhuma operação de banco foi validada |
| Runtime legado | Nenhum executável ou componente legado carregado | Não executado | Equivalência dinâmica com VB6 permanece não demonstrada |

## Python — escopo exercitado

A suíte executada cobriu, entre outros grupos:
- sequência e permutação de 90 bolas, limites e contador após a 91ª leitura;
- mapeamento de RNG Single para índice;
- classificação/dispatch;
- contrato estático de argumentos de IniciaRodada;
- contratos dos adaptadores/repositórios por mocks;
- conversões VB6 e formatação temporal;
- vetor LCG e Randomize/Timer.

O sucesso dos testes comprova os comportamentos codificados e as asserções executadas no snapshot testado; não comprova a fidelidade integral do decompilado nem comportamento de banco real.

## C# — escopo exercitado

O self-test executado cobre classificação dos valores DWORD listados, conversões VB6, overflow I2, mapeamento RNG Single, vetores LCG/Randomize, vetores determinísticos de embaralhamento, unicidade de 90 bolas, limite da 91ª leitura e contrato WORD de IniciaRodada, além de casos de formatação temporal.

O texto de sucesso do self-test resume os grupos principais; a rotina contém verificações adicionais além dos seis casos de classificação.

## VB6 — estado e limite

O projeto versionado contém um VBP Standard EXE, um formulário neutro sem controles e a classe DTO parcial de três propriedades. O inventário estático não encontrou o projeto original, designers recuperados ou referências externas necessárias para declarar uma restauração.

Nenhum compilador/IDE VB6 foi utilizado. Não se deve classificar o projeto como compilado ou validado em execução. Também não se deve adicionar formulários, controles, eventos ou dependências COM/ActiveX para produzir uma aparência artificial de completude.

## Lacunas e critérios para encerramento

1. Repetir build e self-test C# com SDK e runtime .NET 8 nativos. A máquina examinada possui apenas SDK 10.0.405/runtime 10.0.16; a execução com roll-forward Major não fecha essa lacuna.
2. Manter a validação VB6 em estado estático até que haja uma toolchain VB6 segura e uma revisão de dependências que não exija carregar componentes binários do legado.
3. Não executar testes de integração SQL sem ambiente de teste isolado, contrato de banco autorizado e credenciais explicitamente provisionadas para esse ambiente.
4. Não declarar equivalência dinâmica com o legado sem um método de comparação seguro que respeite a proibição de iniciar o executável e carregar DLL/OCX/ActiveX legados.

## Integridade e segurança

- Nenhum arquivo de código foi alterado nesta etapa.
- Nenhum build/teste foi repetido neste checkpoint.
- Nenhuma connection string foi usada; nenhum SQL/DML ou acesso a Neon ocorreu.
- Nenhum workflow foi iniciado.
- Nenhum executável legado, `MSVBVM60.DLL`, OCX ou ActiveX foi carregado.
- `main` e `decompiler` permanecem fora do escopo de escrita.

## Conclusão

Python está validado no escopo de compilação estática e 51 testes unitários no ambiente executado. C# está validado no escopo de build Release e self-test no runtime .NET 10 com roll-forward; a validação .NET 8 nativa continua pendente. VB6 permanece um shell de reconstrução estática, sem build. Nenhum desses resultados deve ser promovido a prova de integração SQL ou de equivalência dinâmica com o aplicativo legado.
