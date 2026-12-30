# Inventário estático de objetos VB6 decompilados

Fonte: `Sorteio/decompile/Sorteio.txt` (listagem de objetos/procedures produzida pela ferramenta de decompilação). Este inventário é nominal; não recupera declarações, controles, propriedades, referências, eventos reais nem metadados do projeto original.

| Objeto listado | Prefixo/nome | Classificação nominal (não confirmada) |
|---|---|---|
| frmDtIniSorteio | frm | formulário provável |
| envJogoBingo | env | classe/objeto, tipo não confirmado |
| frmConfigGeralRodada | frm | formulário provável |
| RotinasSQL | — | módulo/classe, tipo não confirmado |
| frmFundo | frm | formulário provável |
| basRotinasBingo | bas | módulo padrão provável |
| frmSelecConfig | frm | formulário provável |
| frmImgBola | frm | formulário provável |
| basSenhaMes | bas | módulo padrão provável |
| frmSenhaMes | frm | formulário provável |
| frmProgramacao | frm | formulário provável |
| qryBINGO | qry | objeto de consulta/classe, tipo não confirmado |
| basCONST | bas | módulo padrão provável |
| basSORTEIO | bas | módulo padrão provável |
| Rotinas | — | módulo/classe, tipo não confirmado |
| frmSorteioRandomico | frm | formulário provável |
| modVBGuard | mod | módulo, tipo não confirmado |
| frmVBGuard | frm | formulário provável |

## Decisão de reconstrução

O projeto em `reconstruction/sorteio_vb6/` permanece um Standard EXE isolado com apenas `frmMain`. Não foram criados formulários vazios para os nomes acima: fazê-lo poderia dar aparência enganosa de recuperação de controles, layouts, eventos e contratos que não estão presentes na listagem. Também não foram adicionados módulos `.bas` decompilados, porque os arquivos grandes de saída não equivalem a fontes originais validados.

## Próxima evidência necessária

Para promover qualquer objeto a fonte VB6 compilável, obter e revisar seu bloco completo no módulo decompilado, identificar declarações e dependências, comparar com referências independentes (tipelib/IID, inventário de controles e recursos) e registrar o grau de confiança. Componentes COM/ActiveX e referências externas continuam excluídos até validação independente.
