# AUD-449 — Inventário de objetos VB6 e critério de reconstrução

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`

## Evidência examinada

- `Sorteio/decompile/Sorteio.txt`, blob `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c`, 7.429 caracteres.
- O índice nomeia 18 objetos: `frmDtIniSorteio`, `envJogoBingo`, `frmConfigGeralRodada`, `RotinasSQL`, `frmFundo`, `basRotinasBingo`, `frmSelecConfig`, `frmImgBola`, `basSenhaMes`, `frmSenhaMes`, `frmProgramacao`, `qryBINGO`, `basCONST`, `basSORTEIO`, `Rotinas`, `frmSorteioRandomico`, `modVBGuard`, `frmVBGuard`.
- O índice também associa nomes de procedures e endereços nativos a esses objetos. Isso não fornece, por si só, declarações completas de formulários/controles, propriedades, referências, tipos de classe ou metadados de projeto.

## Resultado

Foi criado `reconstruction/sorteio_vb6/OBJECT_INVENTORY.md` com o inventário nominal e as limitações de inferência.

Não foram criados 17 stubs de formulários/módulos adicionais. O prefixo de um nome não comprova o tipo de componente VB6 nem recupera seu designer. Não foram importados módulos decompilados para o projeto VBP: os arquivos `.bas` presentes são artefatos de reconstrução e não há prova de que sejam fontes originais completos e compiláveis.

## Critério para avançar

Cada componente será incorporado somente após:
1. inspeção estática de seu bloco integral no arquivo decompilado;
2. identificação das declarações, membros, eventos e dependências;
3. confirmação independente de interfaces COM/ActiveX quando aplicável;
4. documentação da proveniência e das lacunas;
5. readback do arquivo VB6 criado/alterado.

## Limites de execução

Nenhuma compilação/IDE VB6, execução do binário, carregamento de runtime/OCX, registro COM ou conexão SQL foi realizada. Não houve alteração em `main` nem merge.
