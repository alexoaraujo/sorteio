# AUD-622 — Consistência do shell de reconstrução VB6
Data: 2026-12-30

## Escopo
Inspeção estática do manifesto VBP, formulário inicial, classe DTO, README e inventário de objetos. Objetivo: confirmar que o shell VB6 versionado corresponde ao escopo mínimo declarado e não sugere recuperação fictícia dos formulários legados.

Branch: `docs/aud-242-form-descriptor-20261228`
HEAD antes do relatório: `edf66bf39003ac7636d7af1869d38bf469d8c703`
`main` observada: `3486c9400db51205f512681472efee71cd3ae342`

## Arquivos e blobs inspecionados
- `reconstruction/sorteio_vb6/README.md`: `f6af3d4b3f0218e33a4c19758ca66a554e6872a5`
- `reconstruction/sorteio_vb6/OBJECT_INVENTORY.md`: `b6b764542f8ac1338d3feb051fe1b0ab6bc227b3`
- `reconstruction/sorteio_vb6/SorteioReconstrucao.vbp`: `8ceaf48a551ca1380d3016d512ba69f6bfe5a6ab`
- `reconstruction/sorteio_vb6/frmMain.frm`: `7855ada17ebea70c2d98336af0543a89db4bf958`
- `reconstruction/sorteio_vb6/cSorteioRandomicoState.cls`: `f6bb944f1dca2bc8d109785e49f3ab083cb7dd56`

## Conferência do manifesto
O VBP declara:
- `Type=Exe` (Standard EXE);
- `Form=frmMain.frm`;
- `Class=cSorteioRandomicoState; cSorteioRandomicoState.cls`;
- `Startup="frmMain"`.

A listagem efetiva dos arquivos VB6 versionados contém exatamente esses dois fontes de componente, além do VBP, README e inventário. O manifesto não contém entradas `Reference=` nem `Object=`; portanto não declara bibliotecas externas, controles OCX ou componentes ActiveX.

## Conferência do formulário
`frmMain.frm` declara apenas o formulário neutro `frmMain`, sem controles filhos, sem seção `OleObjectBlob`, sem arquivo FRX associado e sem handlers de negócio. O texto de comentário identifica explicitamente o shell e a ausência de regras inferidas.

## Conferência da classe DTO
`cSorteioRandomicoState.cls` declara apenas três propriedades com backing fields privados:
- `ID_Rodada As Long`;
- `QtBolaSorteada As Integer`;
- `NBolaAtual As String`.

As assinaturas Get/Let são coerentes com os tipos dos backing fields. Os comentários deixam explícito que a classe é parcial, não representa o formulário original e não implementa eventos, timers, ADO, controles ou o slot COM +0x7B4.

## Consistência com o inventário
`OBJECT_INVENTORY.md` classifica nomes extraídos da listagem decompilada como nominais/prováveis, não como declarações confirmadas. A decisão de não criar formulários vazios para os nomes listados é consistente com o VBP, que referencia somente `frmMain`. O inventário também explicita que a listagem não recupera controles, propriedades, eventos ou metadados do projeto original.

## Resultado
Não foi encontrada divergência entre o manifesto, os fontes efetivamente versionados e o escopo declarado no README. O shell permanece deliberadamente mínimo. A ausência do designer original, dos FRX, dos contratos COM e das referências do projeto original impede tratá-lo como reconstrução compilável/fiel da aplicação legada.

## Limitações e segurança
Auditoria estática; nenhum IDE VB6, compilador ou executável foi iniciado. Nenhuma DLL, OCX, ActiveX ou `MSVBVM60.DLL` foi carregada. Nenhuma alteração de Registry, banco, workflow ou código foi realizada. Não se declara build ou compilação VB6.

## Conclusão
O projeto VB6 versionado é consistente com um Standard EXE mínimo: um formulário neutro e uma classe DTO parcial, sem dependências COM externas declaradas. Nenhum formulário original foi reconstruído por inferência; a compilação VB6 permanece não verificada.
