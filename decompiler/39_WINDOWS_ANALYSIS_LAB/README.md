# Bancada Windows isolada — Sorteio Decompiler

## O que foi criado

O workflow Sorteio Windows analysis lab toolchain provisiona uma VM Windows hospedada e descartável do GitHub Actions (windows-2022) com checkout somente leitura da branch decompiler. O runner é destruído ao fim do job; não é uma VM persistente nem oferece uma sessão RDP interativa.

A bancada instala e valida:

| Prioridade | Ferramenta | Provisão |
|---|---|---|
| P0 | Windows VM isolada | Runner Windows descartável; checkout read-only; sem credenciais persistidas |
| P0 | x32dbg | Snapshot oficial mais recente; SHA-256 do release validado |
| P0 | WinDbg | WinDbg x86/x64 pelo componente OptionId.WindowsDesktopDebuggers do Windows SDK; versão registrada |
| P0 | Unicorn Engine | Binding Python x86/x64; smoke test x86 |
| P0 | angr | Instalação Python isolada; carregamento estático dos três binários principais |
| P0 | Process Monitor | Sysinternals oficial; assinatura Authenticode validada |
| P0 | SQL Server | SQL Server Express LocalDB em instância privada de usuário SORTEIOAUDIT; versão efetiva registrada no manifesto |
| P0 | dbBingo MDF/LDF ou BAK | Script de restauração em cópia de trabalho e exportação do catálogo; requer os arquivos-fonte |
| P1 | API Monitor | Instalação manual do fornecedor; não se baixa executável de terceiro automaticamente |
| P1 | Visual Basic 6 SP6 | Requer mídia/licença original do IDE. A atualização cumulativa KB2708437 é separada do IDE |

## Segurança e limites

1. A instalação não executa Sorteio.exe, MSVBVM60.DLL nem MSDERUN.DLL.
2. Os binários originais são carregados apenas para análise estática.
3. O workflow tem contents: read, checkout sem persistência de credenciais e publica somente relatórios JSON de validação com retenção de um dia.
4. A opção manual run_original vem desativada. Se ativada, executa a observação x86 existente e captura um PML com Process Monitor. O workflow aplica bloqueio de saída aos executáveis copiados e ao Python observador.
5. Esse bloqueio por processo não equivale a uma rede virtual fisicamente isolada. Para análise interativa de amostras desconhecidas, a futura VM AWS dedicada deve passar por revisão de isolamento, sem compartilhamento de pastas/clipboard ou acesso a produção. Não confundir bloqueio de saída por processo com sandbox de rede; a execução interativa permanece bloqueada nesta etapa.
6. A instalação SQL é LocalDB (Express), executada em modo usuário e acessível por named pipe local; não abre listener TCP nem aceita conexões remotas. Não há acesso a Neon nem a bancos de produção.

## Como executar

1. Abra https://github.com/alexoaraujo/sorteio/actions/workflows/41-sorteio-windows-analysis-lab.yml.
2. Execute Sorteio Windows analysis lab toolchain na branch decompiler.
3. Deixe run_original=false na primeira execução. A instalação e os testes estáticos não precisam iniciar o aplicativo.
4. Baixe o artefato sorteio-windows-analysis-toolchain após o job concluir.
5. Para executar o rastreamento original com Procmon, faça uma execução manual posterior com run_original=true.

## SQL Server e dbBingo

A instalação é SQL Server 2017 Express, escolhido como ponte de migração porque a documentação da Microsoft lista suporte a upgrade de SQL Server 2008 R2 SP3 para SQL Server 2017. O nível de compatibilidade 100 de SQL Server 2008 R2 é suportado. Se o MDF não estiver no nível de serviço SP3, interromper e avaliar o caminho de migração; não forçar upgrade.

O repositório contém os scripts de inspeção, mas não contém dbBingo_AUDIT.mdf, dbBingo_AUDIT_log.ldf nem .bak. O relatório histórico registra um par MDF/LDF específico:
- MDF SHA-256: cb528e299e715b4993a6c038c6b9dc891fb68c342b362541ae54b7d433717b65
- LDF SHA-256: 16bda68709687aa4b80c7078d1b21a082f15a708e8b12f5f4414b958671f723f

O script restore_dbbingo.ps1 só aceita esse par verificado ou um backup .bak validado por RESTORE VERIFYONLY. Ele copia os arquivos para uma pasta WORK, anexa/restaura apenas a cópia, executa DBCC CHECKDB e só se não houver erros extrai o catálogo sys.* e as definições de procedures, funções, views e triggers. Não executa procedures de negócio e não executa comandos de reparo.

Os uploads binários anteriores da conversa expiraram e não estão no repositório. Para executar a restauração, reenvie o par MDF/LDF ou o backup BAK e coloque os arquivos em uma área privada acessível à VM. Não os publique em repositório público.

## VM persistente / desktop remoto

O GitHub Actions não oferece sessão RDP persistente. AWS é o único provedor de infraestrutura escolhido, região us-east-2, conforme [PR #47 do PEOS](https://github.com/alexoaraujo/peos-knowledge-hub/pull/47). CLOUD_ONLY / FREE_ONLY / PLAN_ONLY: nenhum recurso AWS criado, nenhuma conta autenticada, nenhum uso local exigido. A VM futura depende da comprovação de franquias e autorização explícita. RDP somente via bastion privado SSM; nunca pela Internet. Não conceder identidade AWS de implantação ao runner que analisa os binários.

## Checkpoint cloud — 2026-12-15

- Run [49552858600](https://github.com/alexoaraujo/sorteio/actions/runs/49552858600), commit 3ac370297fffdf27425ebe71e1a1ff766c9caeee, job 152571499929: PASS.
- x32dbg, WinDbg, Procmon, LocalDB: provisionados; angr: 3 originais carregados estaticamente com hashes Git conferidos; Unicorn: EAX=42.
- Artifact 16885452979, 1777 bytes, digest SHA-256 publicado pelo GitHub 87ce2366be79b0f5ee7526284a4950d635f1c14866f8604a5f2385b91f611f27. ZIP não reextraído nesta revisão.
- Job runtime-observation: SKIPPED. Sem execução original, sem recuperação de novo receptor COM, sem certificação de equivalência funcional.
- [PEOS Toolkit cloud preflight](https://github.com/alexoaraujo/peos-knowledge-hub/actions/runs/49552693689): PASS sem credenciais; autenticação AWS e VM ainda bloqueadas.

## Referências oficiais

- x64dbg releases: https://github.com/x64dbg/x64dbg/releases
- WinDbg: https://learn.microsoft.com/en-us/windows-hardware/drivers/debugger/
- Process Monitor: https://learn.microsoft.com/en-us/sysinternals/downloads/procmon
- Unicorn: https://www.unicorn-engine.org/docs/
- angr install: https://docs.angr.io/en/latest/getting-started/installing.html
- SQL Server 2017 upgrade paths: https://learn.microsoft.com/en-us/sql/database-engine/install-windows/supported-version-and-edition-upgrades-2017
- VB6 SP6 cumulative update: https://www.microsoft.com/en-us/download/details.aspx?id=7030
