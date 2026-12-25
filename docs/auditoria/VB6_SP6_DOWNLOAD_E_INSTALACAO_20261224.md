# VB6 SP6 — verificação, pacote e limite de instalação — 2026-12-24

## Ambiente verificado

- Windows 10 Pro x64, build 19045.
- Visual Basic 6.0 Professional instalado em `D:\Program Files (x86)\Microsoft Visual Studio\VB98`.
- `VB6.EXE`: versão 6.00.8176, data de arquivo 25/06/1998.
- `MSVBVM60.DLL` em `D:\Windows\SysWOW64` e `C:\Windows\SysWOW64`: versão 6.00.9848.
- Controles em `C:\Windows\SysWOW64`:
  - `mscomctl.ocx`: 6.00.8177.
  - `comctl32.ocx`: 6.00.8022.
- A sessão remota não está elevada (token administrativo = false).

## Interpretação

O runtime VB6 instalado está na linha de versão 6.00.9848, compatível com a baseline SP6. Isso não prova que todos os componentes de desenvolvimento e controles estendidos estejam atualizados. As versões antigas dos dois OCX foram registradas para acompanhamento.

A página oficial Microsoft do pacote `VB60SP6-KB2708437-x86-ENU.msi` informa que se trata de uma atualização cumulativa de segurança para VB6 SP6, não da mídia completa de instalação do IDE. A página lista sistemas operacionais antigos, sem Windows 10. O pacote não deve ser confundido com o instalador integral do Service Pack 6.

## Pacote Microsoft baixado e verificado

Arquivo local:
`D:\Ghidra_Loto\_build_validation_20261224\installers\VB60SP6-KB2708437-x86-ENU.msi`

- Tamanho: 10.277.376 bytes.
- SHA1: `A15014CD5839C39FF7749E87B754E576910D949A`.
- SHA256: `350602B2E084B39C97D1394C8594B18E41EF622315D4A9635C5E8EA6AA977B5E`.
- Assinatura Authenticode: **Valid**.
- Signatário: Microsoft Corporation.
- Thumbprint: `19F8F76F4655074509769C20349FFAECCECD217D`.

O pacote foi baixado diretamente do domínio oficial `download.microsoft.com`. **Não foi instalado**: a sessão não possui token elevado e a página de requisitos do pacote não lista Windows 10. A página Microsoft informa que o rollup não é desinstalável; não foi aplicado de forma cega.

## Mídia integral SP6

A mídia original `Vs6sp6.exe` foi localizada no arquivo histórico do Microsoft Download Center, mas a tentativa de download via Wayback não produziu um arquivo local verificável. Não houve execução do instalador. A mídia integral deve ser obtida de fonte licenciada e íntegra; não usar espelhos desconhecidos.

## Data Environment

- `MSDE.DLL` 6.00.3005 e `MSDERUN.DLL` 6.00.8804 continuam presentes.
- A classe COM do designer permanece sem registro confirmado.
- Não houve modificação de Registro nem substituição de DLL.
- A correção do Data Environment exige sessão elevada e confirmação da origem/compatibilidade dos componentes, não apenas o rollup SP6.

## Resultado / gates

- VB6 Professional IDE: instalado.
- Runtime VB6 SP6: versão 6.00.9848 presente.
- Atualização cumulativa Microsoft KB2708437: baixada, assinatura validada, **não instalada**.
- Mídia integral SP6: download arquivado não concluído/verificado.
- Atualização de controles OCX: pendente de avaliação/instalação compatível.
- Data Environment COM: **BLOCKED**.
- Build do projeto Sorteio: **BLOCKED**.
- Executável original e banco original: preservados.

## Próximas ações

1. Obter a mídia SP6 de origem licenciada, validar assinatura/hash e extrair em staging.
2. Confirmar a versão dos componentes IDE/OCX a partir da mídia e do inventário instalado.
3. Antes de aplicar atualizações não desinstaláveis, confirmar compatibilidade no Windows 10 e manter ponto de restauração/backup.
4. Em sessão administrativa elevada, executar reparo/registro oficial do Data Environment somente após confirmar o pacote correto.
5. Repetir build VB6 em staging e preservar logs.
