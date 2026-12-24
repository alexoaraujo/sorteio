# Obtenção da mídia integral Visual Studio 6.0 SP6 — 2026-12-24

## Identificação correta

A mídia procurada é o pacote completo `Vs6sp6.exe` do Service Pack 6 para Visual Basic 6.0 / Visual C++ 6.0 / Visual SourceSafe 6.0d. Não é o runtime `vbrun60sp6.exe` e não é o MSI cumulativo KB2708437 baixado anteriormente.

A página arquivada do Microsoft Download Center (Legacy Update) identifica:
- Nome: `Vs6sp6.exe`
- SHA1 publicado: `2292437A8967349261C810AE8B456592EEB76620`
- Tamanho descrito em fontes históricas: cerca de 60.82 MiB / 63.8 MB decimal.
- Instruções originais: extrair o EXE em diretório de staging e executar `SetupSP6.exe` dali.
- Requisitos publicados na página histórica: Windows 2000, Windows Server 2003 ou Windows XP; MDAC 2.5+.

Referências:
- https://legacyupdate.net/download-center/download/9183/service-pack-6-for-visual-basic-6.0-visual-c-6.0-with-visual-source-safe-6.0d
- https://www.eac.gov/sites/default/files/voting_system/files/ESS%203400%20Test%20Plan%20Rev%20A%204-12-2012.pdf (lista o mesmo Vs6sp6.exe e SHA1)
- https://legacyupdate.net/download-center/download/5721/service-pack-6-for-visual-basic-6.0 (pacote apenas VB6, diferente do bundle Visual Studio)

## Tentativas de obtenção nesta sessão

1. Wayback Machine, URL de captura do download original Microsoft: conexão não completou; nenhum arquivo foi produzido.
2. URL original em `download.microsoft.com`: respondeu HTTP 400; nenhum arquivo foi produzido.
3. Internet Archive metadata API para o item `visual.-studio.v-6.0.-sp-6.-enterprise`: consultada com sucesso. O item comunitário contém RARs, não o EXE direto. O RAR `Service.Pack.6.for.Visual.Studio.6.rar` tem SHA1 de metadados `7DAEE2FAAD882A808DF9A919ACE732017AF93913`, tamanho 64.059.588 bytes. A tentativa de download desse RAR ficou sem transferência e foi interrompida; nenhum arquivo completo foi aceito.
4. Nenhum EXE parcial foi validado ou executado.

## Estado da pasta de instaladores

- O MSI cumulativo Microsoft KB2708437 permanece baixado e com assinatura Microsoft válida, mas não instalado.
- `Vs6sp6.exe` integral **não está presente**.
- Não considerar o RAR comunitário como mídia confiável nem executá-lo sem obter, extrair e conferir o hash SHA1 do EXE interno contra `2292437A8967349261C810AE8B456592EEB76620`.
- Não executar setup, não alterar IDE/Registro e não atualizar Data Environment nesta etapa.

## Conclusão

A mídia integral foi identificada e o hash de referência foi corroborado por uma fonte governamental independente, mas **não foi possível concluir o download nesta sessão**. Portanto, não declarar “mídia obtida” ou “SP6 instalado”.

Próxima ação segura: disponibilizar a mídia original licenciada ou permitir uma nova tentativa a partir de uma rede que alcance a captura Wayback/Internet Archive. Após obtenção, validar SHA1, SHA256, assinatura Authenticode (se presente), extração para staging e conteúdo de `SetupSP6.exe`; só então planejar a instalação em ambiente compatível e com backup.
