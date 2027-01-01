# AUD-846 — Evidência nativa de cmdImprimir_Click

## Alvo
- Objeto no listing: `frmVBGuard`
- Procedimento: `Private Sub cmdImprimir_Click()`
- VA inicial: `004DA960`
- Próxima rotina indicada pelo listing: `Form_Load` em `004DA9F0`
- Intervalo inspecionado: `004DA960–004DA9F0` (limite final exclusivo).

## Método
A validação executa `objdump -D -Mintel` diretamente sobre `Sorteio/Sorteio.exe`, limita a saída ao intervalo do procedimento e verifica que há bytes/instruções decodificados começando no VA esperado. A listagem do decompilador mostra preparação de frame em `004DA982` e uma chamada apresentada como `Me.PrintForm` em `004DA9A3`.

## Interpretação conservadora
A disassembly é evidência independente de bytes nativos e permite revisar a sequência real do procedimento. A simples presença de instruções decodificadas não prova por si só que a chamada seja semanticamente equivalente a `Form.PrintForm`, nem confirma a classe Form por metadados de designer. O relatório de assembly gerado pelo CI é a evidência primária para essa revisão; o candidato AUD-845 continua marcado como confiança média e não é promovido ao projeto VB6 editável.

## Artefato
`AUD-846-CMDIMPRIMIR-NATIVE-DISASSEMBLY.asm` é produzido e anexado ao artefato de validação do GitHub Actions.
