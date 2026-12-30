# AUD-596 — Revisão dos gates de escrita e exposição dos repositórios SQL

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: 5cb8b6a00031301ecf61669be10aea2f42e6821e

## Objetivo

Revisar estaticamente os pontos de entrada CLI e os repositórios SQL para delimitar onde a confirmação explícita de escrita é aplicada e quais APIs podem executar procedures quando chamadas diretamente. Nenhuma conexão foi aberta.

## Python CLI

__main__.py:
- exige subcomando register-ball;
- exige --round e --ball;
- oferece --cancel com default 0;
- exige --confirm-write;
- exige SORTEIO_SQLSERVER_CONNECTION_STRING não vazia;
- somente então instancia SorteioRepository e chama register_ball.

O gate está na CLI. Não há conexão antes da confirmação e da leitura da variável.

## C# CLI

Program.cs:
- trata --self-test antes do ramo SQL;
- o ramo SQL exige exatamente --sorteio, id, bola, cancelar e --confirm-write;
- exige SORTEIO_SQLSERVER_CONNECTION_STRING não vazia;
- só então instancia SorteioRepository e executa RegisterBallAsync.

O self-test não instancia SqlConnection nem repositórios.

## Limite importante: repositórios públicos

SorteioRepository e RoundLifecycleRepository expõem métodos públicos que abrem conexão e executam procedures quando chamados diretamente. Eles não exigem internamente um token --confirm-write. A confirmação é responsabilidade da camada CLI/aplicação.

Isso não é uma falha da CLI atual, mas significa que qualquer futura UI, serviço ou integração deve implementar sua própria política explícita de confirmação/autorização antes de chamar esses métodos. Não expor os métodos diretamente em UI sem gate de escrita.

Os repositórios lifecycle não estão expostos na CLI atual. A sua existência no código não significa que haja fluxo de usuário implementado.

## Procedimentos com risco operacional

- dbo.sp_SORTEIO executa lógica de negócio e gravações no banco; não chamar sem confirmação.
- dbo.sp_InterrompeRodada contém UPDATE sem WHERE em Rodada_Config, conforme AUD-387; não expor como ação genérica/automática.
- dbo.sp_RestartaVendaRodada depende de guarda externa arg_C ainda sem proveniência completa; não chamar automaticamente.
- rowcount não representa confirmação de estado de negócio.

## Decisão

Os gates atuais da CLI estão presentes e precedem as operações de banco. Não adicionar confirmação redundante ao repositório nesta etapa; a política pertence à fronteira de aplicação. Registrar a obrigação de implementar autorização explícita em qualquer nova UI/serviço antes de invocar métodos públicos.

Nenhum código foi alterado.

## Segurança e integridade

Nenhuma conexão SQL foi aberta. Nenhuma procedure/DML foi executada. Nenhum banco de produção/Neon foi acessado. Nenhum executável, DLL, OCX ou ActiveX foi iniciado/carregado. Nenhum build/teste foi executado.

## Próxima etapa — AUD-597

Fazer checkpoint dos relatórios AUD-592–AUD-596 e da política de validação/confirm-write. Registrar que os métodos públicos de repositório exigem gate na camada chamadora e manter HOLD para qualquer integração SQL até existir autorização e ambiente isolado.
