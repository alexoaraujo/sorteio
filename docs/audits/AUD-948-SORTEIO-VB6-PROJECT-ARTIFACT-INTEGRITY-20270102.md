# AUD-948 — Integridade e rastreabilidade do projeto reconstruction/sorteio_vb6

**Data:** 2027-01-02  
**Branch:** reconstruction/vb6-source-parser-20261230

A pasta reconstruction/sorteio_vb6 contém um projeto VB6 mínimo e um conjunto maior de artefatos de formulário decompilados. AUD-948 inventaria arquivos, hashes, dependências locais/externas e marcadores de decompilação.

## 1. Dois arquivos VBP com propósitos diferentes

- SorteioReconstrucao.vbp: esqueleto mínimo, com frmMain.frm e cSorteioRandomicoState.cls; as referências locais devem estar completas. Isso não equivale a uma compilação VB6 bem-sucedida.
- Project1.vbp: snapshot histórico de projeto, com seis formulários locais e três caminhos externos em ..\..\Ghidra_Loto\Nova pasta. Também declara controles ActiveX/OCX que não são instalados nem registrados por esta auditoria.

O arquivo Project1.vbw é estado local do IDE e fica fora do controle de versão.

## 2. Artefatos de formulário

Os arquivos .frm e .frx são preservados como material de reconstrução. Alguns .frm contêm labels loc_XXXXXXXX e Unknown_VTable_Call, indicando listagem decompilada. Eles não devem ser adicionados automaticamente ao VBP mínimo nem tratados como fontes compiláveis.

## 3. Atualização semântica

AUD-946 identificou frmSorteioRandomico.ID_Rodada no offset +0x70 e StatusRodada no offset +0x7C, além de corrigir a assinatura de Proc_15_37_4CFD50. AUD-947 mapeou os calls de erro para _ErrObject.Number e _ErrObject.Raise. Os detalhes e limites permanecem nos relatórios correspondentes.

## 4. Segurança e limites

A auditoria é estática: não abre o VB6 IDE, não compila, não registra OCX, não carrega DLLs, não executa o EXE e não conecta a banco. A presença de um .frm/.frx local não prova que seja o designer original nem que o formulário esteja completo.
