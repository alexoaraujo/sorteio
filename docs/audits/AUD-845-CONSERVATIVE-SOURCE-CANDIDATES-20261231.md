# AUD-845 — Candidatos conservadores de fonte VB6

## Escopo
Examinar procedimentos com baixa dependência COM e emitir código-fonte candidato somente quando a listagem contém uma única chamada intrínseca VB6 reconhecida, sem lógica adicional.

## Resultado
- Procedimentos de entrada: 142.
- Candidato reconhecido: `frmVBGuard.cmdImprimir_Click`, VA `004DA960`.
- Reconstrução candidata:
  ```vb
  Private Sub cmdImprimir_Click()
      Me.PrintForm
  End Sub
  ```
- Confiança: média. A listagem mostra apenas a chamada decompilada `Me.PrintForm(edi, Me, ebx)`; os operandos de registradores são descartados porque não constituem parâmetros de origem do método intrínseco VB6 Form.PrintForm.

## Limites
- A identidade de classe Form é compatível com o nome `frmVBGuard`, mas não foi provada por FRM/VBP original.
- Não foi feita validação nativa independente do corpo em VA `004DA960`; portanto, não se afirma equivalência semântica nem compilabilidade.
- Não foram inferidos parâmetros, tipos, controles, nem vínculos de evento.
- O candidato permanece como artefato de auditoria e não foi incorporado ao projeto VB6 editável.
- Outros procedimentos com código adicional, chamadas desconhecidas, scaffolding de erro, ou dependências COM foram rejeitados.

## Política
Este relatório é triagem conservadora, não conversão automática geral. A próxima fase deve confrontar o candidato com bytes/disassembly do executável e obter evidência de designer antes de promover o trecho para o projeto reconstruído.
