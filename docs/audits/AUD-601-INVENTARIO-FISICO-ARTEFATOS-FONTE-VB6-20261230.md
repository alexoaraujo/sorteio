# AUD-601 — Inventário físico dos artefatos-fonte VB6 versionados

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositório: alexoaraujo/sorteio  
Branch autorizada: docs/aud-242-form-descriptor-20261228  
HEAD esperado antes da escrita: d036f7758ae1a311fc471965e66a8a430299ee43

## Objetivo

Verificar diretamente a árvore Git da branch autorizada para distinguir o projeto VB6 de reconstrução dos módulos decompilados e do projeto-fonte canônico original. Não abrir IDE VB6, não compilar e não carregar componentes COM.

## Inventário por extensão

A busca recursiva na árvore Git encontrou nove arquivos com extensões típicas de fonte/projeto VB6:

| Caminho | Tipo | SHA do blob | Interpretação |
|---|---|---|---|
| reconstruction/sorteio_vb6/SorteioReconstrucao.vbp | VBP | 8ceaf48a551ca1380d3016d512ba69f6bfe5a6ab | Projeto mínimo |
| reconstruction/sorteio_vb6/frmMain.frm | FRM | 7855ada17ebea70c2d98336af0543a89db4bf958 | Formulário neutro, sem controles |
| reconstruction/sorteio_vb6/cSorteioRandomicoState.cls | CLS | f6bb944f1dca2bc8d109785e49f3ab083cb7dd56 | DTO parcial |
| Sorteio/decompile/Probe_Format_VB6_REV77.bas | BAS | 4ac6b014e9502ec5caaa52089905391709ce1ce6 | Sonda auxiliar |
| Sorteio/decompile/Sorteio.bas | BAS | 633dd994a7db6d281533b3d517be53262a5ba8e3 | Saída decompilada |
| Sorteio/decompile/Sorteio_inventariado_REV32_AN.bas | BAS | 6d35f00ad2f341f3465159695195844a362f8d86 | Saída decompilada/inventariada |
| Sorteio/decompile/Sorteio_inventariado_REV32_AO.bas | BAS | a3ab2aa6d170aa7345e71d2c6a63dec2b810dd0a | Saída decompilada/inventariada |
| Sorteio/decompile/Sorteio_reconstruido_REV32_AP.bas | BAS | 852e5029c1d375b76fdedec2264be141956a926e | Saída de reconstrução decompilada |
| Sorteio/decompile/Sorteio_reconstruido_REV32_AQ.bas | BAS | 9ce69a0ca503c17f12af5dd7d2d695f462d77e68 | Saída de reconstrução decompilada |

Não há arquivo .FRX, nem outros .VBP, .FRM, .CLS, .CTL, .CTX, .PAG, .DOB ou .DSR na árvore examinada.

## Conteúdo do projeto mínimo

SorteioReconstrucao.vbp referencia somente:
- frmMain.frm;
- cSorteioRandomicoState.cls.

frmMain é um Standard Form vazio, com caption e dimensões. Não contém controles, eventos, timers ou referências COM.

cSorteioRandomicoState expõe três propriedades:
- ID_Rodada As Long;
- QtBolaSorteada As Integer;
- NBolaAtual As String.

A classe não implementa formulário, eventos, timers, ADO, persistência ou interfaces COM. O slot +0x7B4 permanece deliberadamente sem contrato e sem implementação.

## Interpretação

O inventário confirma que:
1. existe um projeto VB6 editável, mas é apenas shell mínimo;
2. o DTO é parcial e não substitui frmSorteioRandomico;
3. os cinco BAS são produtos de decompilação/revisão e não podem ser promovidos automaticamente a fonte VB6 compilável;
4. o designer original, os recursos FRX, as declarações completas dos controles e as referências de projeto não estão versionados nesta árvore.

A ausência desses arquivos na árvore Git examinada não prova que não existam em backups ou em outra fonte externa; apenas estabelece que não estão disponíveis nesta branch.

## Decisão

Não adicionar formulários vazios para os nomes do inventário, não copiar BAS decompilados para o projeto VBP e não criar eventos/controles especulativos. A reconstrução VB6 permanece HOLD até obter os fontes/designer originais ou evidência independente suficiente para reconstrução controlada.

## Segurança e integridade

A inspeção foi somente de metadados e conteúdo versionado. Nenhum IDE, compilador ou executável VB6 foi iniciado. Nenhuma DLL, OCX ou ActiveX foi carregada ou registrada. Nenhuma conexão SQL foi aberta. Nenhum arquivo de código foi alterado.

## Próxima etapa — AUD-602

Revisar a cadeia de evidência do DTO parcial: confirmar quais fontes anteriores sustentam cada um dos três membros e se as declarações VB6 preservam os tipos com fidelidade. Não adicionar membros nem eventos. Manter HOLD para qualquer inferência sem callsite ou declaração independente.
