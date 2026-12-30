# AUD-690 — Crosswalk da consulta de programação futura

Data: 2026-12-30  
Branch: `docs/aud-242-form-descriptor-20261228`

## Escopo

Leitura estática de `Sorteio/decompile/Sorteio.bas`, com foco em `Proc_14_5_4A7190`, propriedades de programação e a apresentação `ProximaProgramacao`. Nenhuma consulta foi executada e nenhum banco foi acessado.

## Evidência positiva

1. `Proc_14_5_4A7190` (início VA `004A7190`, linhas 11133–11283) constrói uma consulta textual:
   - `SELECT TOP 8 ID_Programacao`;
   - data formatada como `Dt`;
   - `TpRodada.Descricao`, `Cd_Rodada`, `Vl_Linha`, `Vl_Bingo`;
   - `Fl_HabilitarPreVenda`, `Fl_HabilitarVendaAntecipada`, `Situacao` e descrição da situação;
   - `FROM Programacao Prog`, com `LEFT JOIN` a `DescTipoRodada` e `DescSituacaoProgramacao`;
   - filtro `Data > getDate() and Situacao <> 2`;
   - `ORDER BY Data`.
2. O SQL é despachado por `Unknown_VTable_Call[eax+30h]` em VA `004A744D`; o código segue com chamadas COM indiretas, incluindo offsets `+40h`, `+F0h`, `+4Ch`, `+5Ch` e `+A0h`. Não há identificação segura da conexão, executor, cursor ou método de preenchimento.
3. O nome `rsAcompProgramacao` aparece no mesmo procedimento (VA `004A78F7`), no ramo que lida com a rotina de acompanhamento. O trecho não prova que o objeto é o recordset da consulta anterior nem como seus registros são consumidos.
4. Busca exaustiva no arquivo fonte encontrou `ID_ProxProgramacao`, `ID_ProgramacaoAtual`, `Cd_RodadaProxProgramacao` e `Dt_IniProxSorteio` somente na enumeração de propriedades persistidas do formulário (linhas 23915–23988), sem atribuição explícita em outro trecho textual.
5. `ProximaProgramacao` aparece em `Proc_15_46_4D6DA0` (VA `004D7840`), em ramo de apresentação. Isso não demonstra que o primeiro resultado da consulta `TOP 8` seja atribuído a essa propriedade.
6. Não foi encontrada chamada nominal textual a `Proc_14_5_4A7190` em `Sorteio.bas`. Chamadas via evento/COM não nomeadas podem não ser recuperáveis da listagem textual; portanto, ausência de callsite nominal não prova que o procedimento seja inalcançável.

## Conclusões

- Está comprovada a construção de uma consulta que lista até oito programações futuras, excluindo `Situacao = 2` e ordenando por `Data`.
- Não está comprovado o significado funcional da situação 2, nem se a ordenação possui desempate.
- Não está comprovada a relação entre essa consulta, `rsAcompProgramacao`, `ProximaProgramacao` e as propriedades `ID_ProxProgramacao`/`Cd_RodadaProxProgramacao`.
- Não converter a consulta em repositório C#/Python nem implementar seleção automática da próxima programação com base apenas nesse trecho.

## Próximas evidências necessárias

Resolver a classe/typelibrary associada aos slots COM; obter FRM/FRX e classes originais para ligar eventos aos procedimentos; recuperar o export SQL primário e confirmar colunas, tipos, constraints e domínio de `Situacao`; então seguir a leitura do recordset e as atribuições efetivas de propriedades.

## Integridade

Fonte: `Sorteio/decompile/Sorteio.bas`, blob `633dd994a7db6d281533b3d517be53262a5ba8e3`, 24.574 linhas.  
Análise estática apenas. Sem SQL executado, sem acesso ao banco, sem alteração funcional.
