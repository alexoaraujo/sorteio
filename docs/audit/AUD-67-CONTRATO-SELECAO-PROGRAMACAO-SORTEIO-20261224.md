# AUD-67 — Contrato de seleção de programação em frmSorteioRandomico
Data: 2026-12-24

## Escopo
Leitura estática do `frmSorteioRandomico.frm`: declaração do combo `cboProgramacao`, handler CloseUp, rotina de próxima programação e pontos que leem a seleção durante o sorteio. Nenhuma interação real, escrita em banco ou alteração de fonte foi executada.

## Evidência de uso
- O controle é `SSDataWidgets_B_OLEDB.SSOleDBCombo`, não um ComboBox de texto.
- O blob FRX já identificado contém os campos `ID_Programacao`, `Data`, `Cd_Rodada`, `TipoRodada`, `Vl_Linha`, `Vl_Bingo`, `DescSituacao` e `Situacao`.
- O handler `cboProgramacao_CloseUp` consulta o objeto/recordset ligado ao controle, verifica a posição atual e lê o item corrente. As chamadas internas do componente aparecem como VCalls não resolvidas; não atribuir nomes de método sem typelib/documentação.
- A rotina `Proc_15_44_4D5EC0` lê a data associada à linha selecionada e atualiza o texto `Próx dd/mm - hh:mm:ss`.
- A rotina `Proc_15_46_4D6DA0` posiciona o conjunto de dados, obtém `ID_Programacao` e `Cd_Rodada`, grava-os em estado global numérico e atualiza a data/hora da próxima programação. Se não houver linha, limpa a seleção e zera os estados globais.
- Outros fluxos consultam a data do combo e chamam a rotina de próxima programação; a seleção tem efeito operacional, não apenas visual.

## Contrato mínimo para substituição
A implementação substituta precisa preservar:
1. Fonte tabular contendo pelo menos os oito campos recuperados.
2. Identidade de linha estável por `ID_Programacao`.
3. Relação com `Cd_Rodada` mantida separadamente da chave da programação.
4. Data/hora como valor Date/DateTime real, não apenas string formatada.
5. Seleção corrente, navegação entre linhas e evento equivalente ao fechamento da lista.
6. Exibição de situação e tipo sem perder a chave numérica.
7. Estado vazio explícito: limpar chave da programação, rodada e próxima data/hora.
8. Atualização do rótulo de próxima programação quando a seleção mudar.

## Riscos de migração
- Reproduzir só o texto visível perderia ID_Programacao e Cd_Rodada, podendo selecionar a rodada errada.
- Usar a data formatada como chave é incorreto: pode haver múltiplas programações na mesma data.
- Converter data para texto e voltar com CDate depende de locale; a camada de dados deve manter Date/DateTime tipado.
- Os DISPIDs/VCalls internos ainda não foram mapeados. A substituição deve usar os contratos observáveis do formulário, não tentar imitar o objeto COM por ordinal.
- A origem exata do Recordset que alimenta o combo ainda depende de rastrear a rotina `Proc_11_8_4A7190` e os módulos compartilhados.

## Testes de equivalência
1. Zero, uma e várias programações disponíveis.
2. Duas programações na mesma data com Cd_Rodada diferentes.
3. Alterar seleção e confirmar atualização do próximo sorteio.
4. Selecionar/limpar lista e confirmar zeragem dos estados globais.
5. Validar chave ID_Programacao sem truncamento/conversão para texto.
6. Confirmar que a rodada ativa é a correspondente ao Cd_Rodada da linha selecionada.
7. Validar datas em pt-BR e en-US sem mudança do valor interno.
8. Reabrir o formulário e verificar seleção inicial e estado vazio.

## Estado
- Contrato mínimo de seleção e estado foi parcialmente reconstruído.
- SQL/fonte exata do Recordset e semântica dos VCalls do combo permanecem pendentes.
- Nenhuma substituição foi implementada e nenhum build integral foi executado.
- Data Environment e dependências ActiveX não licenciadas continuam como bloqueios independentes.
