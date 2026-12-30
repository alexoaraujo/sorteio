# AUD-612 — Checkpoint global da sequência AUD-601–AUD-611

Data: 2026-12-30  
Repositório: alexoaraujo/sorteio  
Branch de trabalho: `docs/aud-242-form-descriptor-20261228`

## Integridade da branch

HEAD confirmado antes da escrita: `856b564271e62ddfa199331a356945729f724f64`  
HEAD de `main`: `3486c9400db51205f512681472efee71cd3ae342`

A branch de trabalho permanece separada de `main`. Não houve merge, promoção, reset ou force-push nesta etapa.

## Escopo consolidado

A sequência AUD-601–AUD-611 registrou:

- inventário físico do shell VB6 disponível no repositório, sem declarar que os formulários/designer originais foram recuperados;
- evidências parciais do DTO e distinção entre descriptor e ponteiro de dados do vetor de bolas;
- reconstrução estática da fórmula de conversão RNG para índice, sem afirmar uniformidade estatística ou equivalência dinâmica com o runtime legado;
- separação dos vetores de RNG com e sem Randomize;
- reforço de uma asserção do self-test C# para verificar o contador após a 91ª leitura;
- documentação de comandos de validação isolada dos projetos Python e C#, sem banco;
- inventário Git das alterações entre AUD-600 e AUD-610.

## Alterações de código confirmadas no inventário AUD-611

O inventário de AUD-600 a AUD-610 reportou 13 arquivos alterados no total: dez relatórios de auditoria e três arquivos de projeto.

Os três arquivos de projeto foram:
- `reconstruction/sorteio_csharp/Sorteio.Frame4D0750/Program.cs`: duas linhas adicionadas à verificação do self-test;
- `reconstruction/sorteio_csharp/README.md`: nove linhas de instruções para validação isolada;
- `reconstruction/sorteio_python/README.md`: nove linhas de instruções para validação isolada.

O inventário não identificou alterações no runtime Python, no runtime C# fora do self-test, nas fontes VB6, nos adaptadores SQL, em schema/procedures/scripts de banco, nos workflows ou nas fontes decompiladas.

## Pendências operacionais

- Build e testes Python ainda não executados.
- Build e self-test C# ainda não executados.
- Nenhum workflow foi disparado nesta etapa.
- Nenhuma conexão SQL/Neon foi aberta; nenhum SQL/DML foi executado.
- Nenhum executável legado, DLL, OCX ou ActiveX foi iniciado/carregado.
- Nenhuma validação dinâmica do runtime legado foi realizada.

A execução dos comandos de validação permanece bloqueada até autorização operacional explícita para staging isolado. A documentação de comandos não constitui evidência de execução ou aprovação.

## Restrições preservadas

- Não executar `Sorteio.exe`.
- Não carregar `MSVBVM60.DLL), OCX ou ActiveX.
- Não alterar Registry.
- Não acessar banco de produção/Neon nem executar SQL/DML.
- Não inventar schema, campos, chaves, procedures ou semântica COM.
- Não modificar `main` ou `decompiler`.
- Antes de qualquer escrita futura, confirmar novamente o HEAD da branch autorizada.

## Decisão

AUD-601–AUD-611 fica consolidado como uma sequência de auditoria estática e documentação com uma pequena asserção adicional no self-test C#. Não há base para declarar os projetos validados em execução. A próxima etapa técnica de maior valor é a validação isolada Python/C# em staging, após autorização operacional explícita.

