# AUD-602 — Rastreabilidade e fidelidade de tipos do DTO VB6 parcial

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: d36b53a6b611b91971b684aec7cc2a7d696f8507

## Objetivo

Revisar a evidência independente dos três membros presentes em cSorteioRandomicoState.cls, separando nome/offset, largura, representação e contrato ADO. Não adicionar membros nem executar VB6.

## 1. ID_Rodada

Evidência:
- AUD-328 correlaciona quatro chamadores com o endereço [objeto+0x70].
- Os quatro wrappers criam parâmetro ADO nominal ID_Rodada, tipo adInteger, direção Input, size 4.
- AUD-365 confirma que o callsite do binder sp_SORTEIO passa o endereço [objeto+0x70] como arg_8, correspondente a ID_Rodada.
- O mapa reconstruction/frmSorteioRandomico-state-map.md registra +0x70 como ID_Rodada.

Implementação VB6: Long (32 bits, signed).

Avaliação:
- Nome e uso como identificador de rodada: sustentados por múltiplos callsites e nome do parâmetro ADO.
- Largura de 32 bits: sustentada pelo adInteger e size 4.
- O tipo VB6 Long é representação compatível com o contrato observado. Não foi recuperado o descriptor original completo de tipo da variável; registrar como mapeamento de compatibilidade, não como leitura direta de declaração fonte.

## 2. QtBolaSorteada

Evidência:
- AUD-369 associa string nominal QtBolaSorteada ao descritor de membro +0x9C por metadados do próprio formulário.
- O fluxo em 004D082D–004D0844 lê, incrementa e grava uma WORD em +0x9C.
- O valor é lido com extensão de sinal antes de ser usado como índice.
- O caminho de reinicialização em 004BC247 grava zero no membro.
- O mapa de estado registra explicitamente contador de 16 bits.

Implementação VB6: Integer (16 bits, signed).

Avaliação:
- Nome e offset: sustentados pelos metadados.
- Largura de 16 bits: sustentada pelas instruções de leitura/modificação/gravação.
- Extensão de sinal observada: consistente com Integer VB6.
- O valor operacional observado está em faixa de contador; não inferir limites gerais além dos fluxos documentados.

## 3. NBolaAtual

Evidência:
- AUD-369/AUD-368 associam o nome NBolaAtual ao descritor de membro +0xA0 por metadados.
- O fluxo de seleção copia o resultado para +0xA0 por __vbaStrCopy.
- O binder subsequente lê +0xA0, converte por __vbaI2Str e __vbaUI1I2 e encaminha o byte ao parâmetro ADO BolaSorteada (adUnsignedTinyInt, Input).
- AUD-365 documenta o contrato ADO e o callsite.

Implementação VB6: String.

Avaliação:
- Nome e offset: sustentados por metadados.
- Representação string: sustentada pela operação de cópia VB6 de string.
- O parâmetro ADO BolaSorteada é uma camada distinta; não renomear o membro nem presumir que ele já seja numericamente armazenado.

## 4. Revisão do arquivo VB6

Arquivo: reconstruction/sorteio_vb6/cSorteioRandomicoState.cls  
Blob SHA: f6bb944f1dca2bc8d109785e49f3ab083cb7dd56  
47 linhas.

As declarações:
- Private m_ID_Rodada As Long;
- Private m_QtBolaSorteada As Integer;
- Private m_NBolaAtual As String;

e seus Property Get/Let correspondem às representações acima. O DTO não contém o vetor matBolasSorteadas, campos temporais ainda sem nome, timers, controles, eventos, ADO ou método COM +0x7B4.

## Decisão

Os três membros do DTO têm evidência suficiente para manter os tipos de compatibilidade atuais. A declaração Long de ID_Rodada é a representação VB6 compatível com o parâmetro ADO de 32 bits, embora não substitua a recuperação do descriptor original de tipo. Não há justificativa para adicionar campos nem para promover o DTO a formulário.

## Segurança e integridade

Revisão somente estática dos relatórios e arquivos versionados. Nenhum IDE/compilador VB6 foi iniciado. Nenhum executável, DLL, OCX ou ActiveX foi carregado. Nenhuma conexão SQL foi aberta e nenhuma procedure/DML foi executada. Nenhum código foi alterado.

## Próxima etapa — AUD-603

Revisar a representação de matBolasSorteadas e a separação entre membro nomeado +0x84 e ponteiro de dados +0x90, confrontando AUD-369/AUD-370 com os modelos C#/Python. Não adicionar vetor ao DTO VB6 enquanto o layout/runtime não estiver tipado de forma independente.
