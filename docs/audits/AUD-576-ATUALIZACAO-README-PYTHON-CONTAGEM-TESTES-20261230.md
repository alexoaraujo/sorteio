# AUD-576 — Atualização do README Python sobre a contagem de testes

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 7a8309436b54ff5b34d10704071919d116ff6e50

## Objetivo

Registrar a correção documental realizada após a AUD-575, distinguindo a contagem estática atual de métodos de teste das execuções históricas comprovadas.

## Alteração

Arquivo atualizado:
- reconstruction/sorteio_python/README.md

Commit:
- 7a8309436b54ff5b34d10704071919d116ff6e50

Blob SHA:
- 338ad07f2c50afe4523744858aa42a3cb61804cb

Readback:
- conteúdo relido após commit;
- SHA do blob confirmado;
- 78 linhas;
- conteúdo corresponde integralmente à versão enviada.

## Texto documental reconciliado

- AUD-379: 26 testes aprovados em snapshot anterior.
- AUD-391: 38/38 testes aprovados no staging, em snapshot posterior.
- AUD-575: árvore atual contém 50 métodos test_* em oito arquivos, contagem estática.
- A revisão atual não executou esses 50 métodos e não os declara aprovados.

A alteração evita que uma contagem histórica seja apresentada como estado atual da suíte e não transforma contagem estática em resultado de execução.

## C# e VB6

O README C# já registra que o build/self-test histórico foi executado em staging com runtime .NET 10 e roll-forward, enquanto o target permanece net8.0. Não foi necessário alterar esse texto.

O README VB6 já declara que o projeto é shell mínimo, não compilado nem aberto no IDE nesta etapa, com DTO parcial. Não foi alterado.

## Segurança e integridade

Somente README Python foi atualizado. Nenhum código C#/Python/VB6 foi alterado. Nenhum build/teste foi executado. Nenhuma conexão SQL foi aberta. Nenhum banco de produção/Neon foi acessado. Nenhum executável ou runtime foi iniciado. Nenhuma DLL, OCX ou ActiveX foi carregada. A branch main permaneceu inalterada.

## Próxima etapa — AUD-577

Revisar a documentação de validação C# e VB6 contra o estado atual dos arquivos e commits, para assegurar que nenhum README afirme build, teste, abertura em IDE ou equivalência que não esteja sustentada por execução registrada. Não executar build/testes. Manter HOLD para operações de runtime e banco.
