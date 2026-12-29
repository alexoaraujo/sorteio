# AUD-335 — Limite do dump textual e fronteira de AchaJogoRodadaAtual

**Data:** 2026-12-29  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário de referência:** `Sorteio/Sorteio.exe`, ref `main`  
**Rotina:** `frmSorteioRandomico.AchaJogoRodadaAtual(pID_Rodada)`, VA `004CE2B0`.

## 1. Verificação adicional do artefato de decompilação

Foi relido integralmente `Sorteio/decompile/Sorteio.txt` no ref `main`. O arquivo contém 7.429 caracteres e, para a classe `frmSorteioRandomico`, registra nomes e endereços de procedimentos. A entrada relevante é:

```
Public Function AchaJogoRodadaAtual(pID_Rodada) Address: 4CE2B0
Public Sub AtuInfoRodada() Address: 4D4E40
```

O arquivo não contém corpo de pseudocódigo, instruções, referências de campos ou listagem de operações ADO. Portanto, não é fonte suficiente para atribuir a origem do Variant local `[EBP-0x68]`. A fronteira imediatamente seguinte no inventário é `AtuInfoRodada` em `004D4E40`; isso confirma a delimitação nominal da rotina no mapa, mas não substitui uma análise de fluxo de controle/instruções.

## 2. Estado probatório consolidado

Combinando AUD-331, AUD-333 e AUD-334, permanecem demonstrados:

- `AchaJogoRodadaAtual` contém uma chamada ao wrapper `Rotinas.Proc_14_8_4A9530`.
- O wrapper parametriza `UPDATE Rodadas Set StatusRodada = ?, Fl_Interrompida = ? Where ID_Rodada = ?`.
- O primeiro argumento é alimentado por um local que recebe o retorno de `MSVBVM60.__vbaI2Var`, chamado com o endereço de `[EBP-0x68]`.
- O segundo argumento recebe zero no trecho examinado; o terceiro corresponde ao parâmetro `pID_Rodada`.
- A rotina contém uma string compatível com `Select StatusRodada From Rodadas Where ID_Rodada = `, mas ainda não há prova de que ela alimente o Variant convertido.

## 3. Resultado da tentativa de fechar a origem

A inspeção do índice de decompilação não revelou corpo de rotina nem xrefs de campos. Assim, não foi possível, com esse artefato, estabelecer a escrita/inicialização de `[EBP-0x68]`, a identidade do Recordset ou a associação do SELECT ao Variant. Não se promove a string SQL a evidência de execução.

A próxima análise precisa operar diretamente sobre as instruções do PE e seus imports/xrefs, com uma conversão VA/RVA/file-offset validada contra cabeçalhos e seções. A tentativa de leitura binária desta sequência não produziu uma tabela de seções validada e, por isso, nenhum novo endereço de escrita foi inferido a partir dela.

## 4. Não inferências

- Não se declara que o SELECT é executado ou que seu resultado é lido.
- Não se declara valor numérico, estado de negócio ou faixa efetiva de `StatusRodada`.
- Não se declara que o UPDATE é executado, aceito pelo servidor ou confirmado por commit.
- O mapa de procedimentos não é tratado como pseudocódigo nem como prova de fluxo de dados.

## 5. Próxima etapa prioritária

Validar o parsing PE a partir dos cabeçalhos e seções antes de qualquer nova varredura de bytes. Depois, desassemblar o intervalo `004CE2B0–004D4E40`, identificar todas as referências a `[EBP-0x68]`, os argumentos de helpers VB6 e as chamadas COM/ADO de leitura de campos. Correlacionar os resultados com os imports e com o caminho de controle que alcança `004CE90E`.

## 6. Segurança e integridade

Auditoria estática somente leitura. O executável não foi iniciado; nenhum banco foi conectado; nenhum SQL/DML foi executado; não houve alteração de Registro, registro de OCX/ActiveX, build, deployment, merge ou promoção para `main`.
