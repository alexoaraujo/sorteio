# Avaliação de atualização VB6 / Data Environment — 2026-12-24

## Estado da instalação

- Sistema: Windows 10 Pro 64-bit, build 19045.
- IDE: `D:\Program Files (x86)\Microsoft Visual Studio\VB98\VB6.EXE`, FileVersion `6.00.8176`.
- VBA6.DLL: FileVersion `6.0.8169`, SHA-256 `2335881BB3331CE013B20668BEF461816A0C077F545C6857CA6CE302486A6848`.
- VB6IDE.DLL: FileVersion `6.00.8169`, SHA-256 `6670180ABCA14045B4362C683C59F9F2E903CE976746E49599CACD0C8FFD05D2`.
- A instalação está registrada em `HKLM\SOFTWARE\WOW6432Node\Microsoft\VisualStudio\6.0\Setup\Microsoft Visual Basic`.
- O setup local `VB98\Setup\1033\SETUP.EXE` existe, mas o diretório examinado contém apenas arquivos auxiliares de setup e não contém mídia completa/CABs do produto.
- Não foi localizado instalador completo SP6 nos diretórios pesquisados.

## Data Environment

- `MSDE.DLL` existe em Common Files\Designer, versão `6.00.3005`, SHA-256 `2BECFA27E398DB7A31E7664909F830A387DD4851ED71661CC6973D43768E74CC`.
- `MSDERUN.DLL` existe, versão `6.00.8804`, SHA-256 `B49A5BDD1FD88DE34D807D68A8E18068EF906844D925D3A486F5BEA4A031EE84`.
- O CLSID do designer `{C0E45035-5775-11D0-B388-00A0C9055D8E}` permanece ausente do Registro.
- O TypeLib da instância está presente, mas não substitui o registro da classe do designer.

## Decisão sobre instalação/atualização

Não foi executada instalação nem atualização. A sessão remota está em integridade Média, com UAC habilitado; não tem token administrativo elevado. O instalador completo licenciado de VB6/SP6 não foi localizado. O pacote Microsoft KB2708437 é uma atualização de segurança de componentes Common Controls para instalações SP6 existentes; não é o instalador completo do IDE nem do Data Environment. Portanto, não deve ser aplicado como substituto do SP6 base.

A documentação Microsoft confirma a disponibilidade do pacote cumulativo SP6 e informa que ele atualiza Common Controls, e que o IDE VB6 deixou de receber suporte de produto; o runtime segue a política de compatibilidade descrita pela Microsoft. Fontes:
- https://www.microsoft.com/en-us/download/details.aspx?id=7030
- https://learn.microsoft.com/en-us/previous-versions/visualstudio/visual-basic-6/visual-basic-6.0-documentation

## Próximos passos seguros

1. Obter mídia licenciada original de Visual Studio 6/VB6 e Service Pack 6 pelo arquivo de assinante Visual Studio, se a licença estiver disponível.
2. Executar reparo/instalação personalizada do Data Environment em sessão elevada autorizada, a partir da mídia original.
3. Validar registro do CLSID e dependências antes de abrir o VBP.
4. Manter o build em staging e preservar o executável original.
5. Só instalar atualização de segurança cumulativa depois de comprovar que a base SP6 está instalada e verificar compatibilidade.

## Gate

- VB6 IDE: **presente; baseline SP6 não comprovada**.
- Data Environment: **arquivos presentes; classe COM não registrada**.
- Instalação/atualização: **adiada por ausência de mídia confiável e token elevado**.
- Build: **BLOCKED**.
