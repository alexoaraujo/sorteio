# AUD-68 — Origem da lista e contrato de seleção de programação

Data: 2026-12-24  
Projeto: Sorteio Decompiler  
Escopo: análise estática de qryBINGO.bas e frmSorteioRandomico.frm no staging local. Nenhum binário, banco original ou registro COM foi alterado.

## 1. Evidência da consulta

Arquivo: D:\\Ghidra_Loto\\_build_validation_20261224\\project\\qryBINGO.bas  
Rotina: Proc_11_8_4A7190, endereço recuperado 0x004A7190, aproximadamente linhas 794–832.

A rotina constrói a consulta SQL:

~~~sql
Select Top 8 ID_Programacao,
 Convert(varchar(10), Data, 103) + ' ' + Convert(varchar(5), Data, 114) as Dt,
 TpRodada.Descricao As TipoRodada, Cd_Rodada, Vl_Linha, Vl_Bingo,
 Fl_HabilitarPreVenda, Fl_HabilitarVendaAntecipada, Situacao,
 StProgramacao.Descricao as DescSituacao
From Programacao Prog
left join DescTipoRodada TpRodada on TpRodada.Cd_TipoRodada = TipoRodada
left join DescSituacaoProgramacao StProgramacao on StProgramacao.Cd_SituacaoProgramacao = Situacao
Where Data > getDate() and Situacao <> 2 Order By Data
~~~

A string é formada em partes (endereços 0x004A7393 a 0x004A7437). O filtro exclui a situação numérica 2 e limita o resultado a oito linhas futuras. A data/hora textual Dt é formatada no SQL como dd/mm/aaaa e hh:mm; a ordenação é pela coluna Data, não pelo texto.

## 2. Contrato de dados comprovado

Campos projetados: ID_Programacao (identidade estável); Dt (apresentação textual); TipoRodada (descrição por LEFT JOIN); Cd_Rodada (chave operacional distinta); Vl_Linha; Vl_Bingo; Fl_HabilitarPreVenda; Fl_HabilitarVendaAntecipada; Situacao; DescSituacao.

A rotina Proc_15_46_4D6DA0 em frmSorteioRandomico.frm obtém ID_Programacao e Cd_Rodada por acessos distintos ao registro atual. Converte os valores em tipos numéricos e armazena-os em estados globais separados (global_102 e global_96). Também converte a data selecionada para Date e atualiza lblProxSorteio.

Quando não há linha corrente (ramo var_110 <> 0), o código limpa o valor de seleção do combo, zera global_102, global_96 e global_68, e apresenta apenas Próx. A seleção vazia é um estado funcional explícito.

## 3. Fluxo de atualização

cmdProgramacao_Click chama Proc_11_8_4A7190(1), lê a data/hora do item corrente, recalcula o horário exibido e atualiza propriedades do combo. Proc_15_44_4D5EC0 usa Proc_11_8_4A7190(global_102) e reposiciona o combo a partir do conjunto retornado. Consulta e seleção têm responsabilidades distintas: carregar as oito próximas programações elegíveis; posicionar uma linha; extrair separadamente as duas chaves; sincronizar data/hora e estado da rodada.

## 4. Limites da evidência

- Chamadas COM aparecem como UnkVCall_... e DISPIDs; nomes semânticos exatos dos métodos não foram recuperados.
- Identidade dos objetos criados por CreateObject(global_0041C3E0) e CreateObject(global_0041A6EC) ainda precisa ser resolvida nas tabelas de constantes/strings e TypeLib.
- Origem da conexão e momento exato da associação do recordset ao combo exigem rastreamento complementar.
- Dt é apresentação; não deve substituir ID_Programacao como chave.
- Não inferir que Situacao = 2 significa cancelada/concluída sem mapear DescSituacaoProgramacao.

## 5. Contrato recomendado

- Executar consulta equivalente com filtro de data atual e situação excluída, limite oito e ordenação por Data.
- Manter ID_Programacao e Cd_Rodada como campos numéricos distintos.
- Manter Data como DateTime tipado, sem reconstruir chave a partir de texto localizado.
- Preservar valores, flags de venda e situação/descrição.
- Modelar seleção vazia explicitamente, limpando chaves e data/hora.
- Atualizar o rótulo após seleção e limpeza.
- Não depender de conversão regional dd/mm para identificar registros.

## 6. Testes de regressão

1. Zero resultados: combo vazio, chaves zeradas e rótulo limpo.
2. Um resultado: campos e duas chaves preservados.
3. Oito ou mais resultados: apenas oito primeiros futuros, ordenados por Data.
4. Mesma data/hora de apresentação: identidade mantida por ID_Programacao.
5. Situação 2 excluída; demais situações mantidas.
6. LEFT JOIN sem descrição não elimina o registro.
7. Mudança de seleção sincroniza ID_Programacao, Cd_Rodada e data/hora.
8. Limpar seleção zera estado sem reaproveitar chave anterior.
9. Virada de dia e configurações regionais diferentes.
10. Falha de conexão/consulta reportada sem deixar estado anterior parcialmente válido.

## 7. Integridade

Análise somente leitura. Nenhum SQL foi executado nesta etapa. Nenhum banco original, executável original, registro COM ou controle ActiveX foi modificado. Este relatório não certifica o build integral do aplicativo.
