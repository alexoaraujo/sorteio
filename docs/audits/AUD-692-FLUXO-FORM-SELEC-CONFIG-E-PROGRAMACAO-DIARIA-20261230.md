# AUD-692 — Fluxo de seleção de configuração e programação diária

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`

## Escopo

Leitura estática dos procedimentos de `frmSelecConfig` e `frmProgramacao` em `Sorteio/decompile/Sorteio.bas`. Nenhum evento foi disparado e nenhum SQL foi executado.

## Seleção de configuração — evidência

1. `frmSelecConfig.Form_Load` chama `Proc_6_3_488BC0` (VA `00488BC0`; callsite `004887C1`).
2. `Proc_6_3_488BC0` constrói `Select * From Programacao Where Data >= <data> Order By Data` (VA `00488FA0`) e encaminha a string por `Unknown_VTable_Call[eax+70h]` (VA `00488FB6`).
3. O mesmo procedimento encaminha a abertura/preenchimento da grade por chamadas COM indiretas e contém a referência nominal `Abre_rsGrid` (VA `0048922D`–`00489249`).
4. `Proc_6_4_4894B0` enumera propriedades da grade `rsGrid`: `Fl_Cancelou`, `Dt`, `Cd_Rodada` e `ID_Programacao` (VA `004895AC`–`004896C4`).
5. `frmSelecConfig.cmdConfirmar_UnknownEvent_9` lê propriedades `Data`, `Cd_Rodada` e `ID_Programacao` (VA `00488132`, `00488229`, `00488321`) e depois invoca `Unknown_VTable_Call[ecx+000002B4h]` (VA `00488421`). O destino, assinatura e efeitos do slot não estão identificados.
6. `frmSelecConfig.Form_Load` exibe a mensagem `Não há programação definida.` em um ramo (VA `00488897`), mas a condição exata que leva a esse ramo não foi traduzida em semântica de negócio nesta auditoria.

## Programação diária — evidência adicional

1. `frmProgramacao.cmdAtualizar_UnknownEvent_9` pede confirmação com o texto `Confirma Atualização da Programação ?` (VA `004914AE`–`004914E6`).
2. O procedimento monta `DELETE FROM Programacao Where Data >= '...' and Data <= '...'` (VA `0049173D`–`004917E5`) e despacha a instrução por `Unknown_VTable_Call[ecx+40h]` (VA `004917FB`).
3. Em outro trecho, a listagem contém um `INSERT INTO Programacao` com colunas `Data`, `Vl_Cartela`, `Vl_Serie`, `Vl_Linha`, `Vl_Bingo`, `Qt_BolaMaxima`, `TipoSerie`, `Qt_CartJogador`, `TipoRodada`, `Fl_habilitarPreVenda` e `Situacao` (VA `00498496`–`004984DA`). O trecho isolado não prova que esse INSERT seja executado pelo mesmo fluxo do botão de atualização.
4. A listagem também contém consultas por intervalo de datas em `Programacao` (VA `0049BFCA`–`0049BFF7`). Não foram inferidos seus resultados nem a relação com o seletor.

## Conclusões e limites

- Há evidência direta de uma tela de seleção que consulta programações a partir de uma data, apresenta uma grade com `Dt`, `Cd_Rodada`, `ID_Programacao` e `Fl_Cancelou`, e lê três propriedades para confirmar a escolha.
- O ato final de confirmar delega a um slot COM desconhecido. Não é possível concluir qual estado é atualizado, se a escolha persiste, ou se define `ID_ProgramacaoAtual`/`ID_ProxProgramacao`.
- A rotina de atualização diária contém um DELETE limitado por intervalo de datas e um texto de confirmação; o caminho de INSERT encontrado separadamente não pode ser conectado ao DELETE sem callgraph/metadata adicional.
- Não inferir semântica de `Fl_Cancelou`, domínio de `Situacao`, integridade referencial, cascata, transação, atomicidade, ou efeitos de exclusão.
- Nenhum código funcional VB6/C#/Python foi alterado.

## Evidências necessárias

Projeto original VBP/FRM/FRX, classes e typelibs para resolver o slot `+2B4h`, identificar controles de grade e callgraph; export SQL original para validar tabela, colunas, constraints e domínio de status; rastreamento controlado em banco isolado somente após autorização específica e obtenção de fontes primárias.

## Integridade

Fonte: `Sorteio/decompile/Sorteio.bas`, blob `633dd994a7db6d281533b3d517be53262a5ba8e3`, 24.574 linhas.  
Análise estática somente. Nenhum SQL executado ou banco acessado.
