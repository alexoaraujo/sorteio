# Projeto VB6 — Sorteio (base de reconstrução)

Este diretório contém um **projeto VB6 Standard EXE mínimo e isolado**, criado para fornecer uma estrutura editável no Visual Basic 6.

## Estado

- `SorteioReconstrucao.vbp`: arquivo de projeto.
- `frmMain.frm`: formulário inicial neutro, sem controles ActiveX.
- Nenhuma referência externa, biblioteca COM, OCX ou DLL foi adicionada.
- Nenhuma regra de negócio, autenticação, persistência ou integração com banco foi implementada.

## Limites importantes

O repositório contém artefatos binários do aplicativo legado e saídas de decompilação em `Sorteio/decompile`, mas não contém o projeto-fonte canônico original (`.vbp`, formulários e classes originais). Os módulos `.bas` decompilados não são tratados automaticamente como fonte confiável de um projeto compilável: podem conter declarações incompletas, metadados ausentes ou dependências não recuperadas.

Este projeto é, portanto, um **esqueleto de reconstrução**, não uma restauração funcional nem substituto do executável original. Os formulários, classes, eventos, interfaces COM e dependências devem ser incorporados somente após validação independente dos respectivos contratos.

## Segurança

- Não executar o executável legado.
- Não registrar nem carregar ActiveX/OCX ou `MSVBVM60.DLL`.
- Não adicionar credenciais, conexão de produção ou operações SQL.
- Não presumir semântica de parâmetros COM/ByRef sem evidência documental ou binária suficiente.

## Validação

O projeto foi criado por inspeção estática do repositório e escrita versionada. Não foi compilado nem aberto no IDE VB6 nesta etapa.

## Estado parcial de frmSorteioRandomico

O projeto inclui `cSorteioRandomicoState.cls`, um DTO explicitamente parcial com três membros cuja representação foi correlacionada estaticamente:

- `ID_Rodada As Long`: parâmetro ADO `@Id_Rodada` identificado como `adInteger` de entrada.
- `QtBolaSorteada As Integer`: contador de 16 bits no estado reconstruído.
- `NBolaAtual As String`: membro de texto atribuído por cópia de string e encaminhado ao fluxo de sorteio.

A classe não pretende reproduzir o formulário original. Não contém timers, controles, consultas, chamadas ADO, vetor de bolas ou método COM. Em particular, o slot `+0x7B4` permanece sem contrato/IID conhecido e não foi implementado. A tipagem dos demais membros do formulário não foi inferida.
