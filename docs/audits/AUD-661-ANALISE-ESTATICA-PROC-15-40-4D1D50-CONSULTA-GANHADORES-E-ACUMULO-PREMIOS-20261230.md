# AUD-661 — Análise estática de Proc_15_40_4D1D50: consulta de ganhadores e acúmulo de prêmios

**Data:** 30/12/2026  
**Repositório:** alexoaraujo/sorteio  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Fonte primária:** `Sorteio/decompile/Sorteio.bas`  
**Blob da fonte:** `633dd994a7db6d281533b3d517be53262a5ba8e3`

## Objetivo

Decompor `Proc_15_40_4D1D50`, localizado no objeto `frmSorteioRandomico`, e identificar as operações de dados explicitamente representadas na listagem decompilada. Esta auditoria é estática; nenhuma consulta ou atualização foi executada.

## Evidência direta

A rotina ocupa aproximadamente 400 linhas de listagem e começa em VA `004D1D50`. Foram localizadas duas ocorrências do identificador no arquivo: a declaração e um call site fora do corpo. O call site é compatível com o fluxo de sorteio, mas a assinatura efetiva dos argumentos continua parcialmente opaca devido à decompilação.

1. Em `004D2173`–`004D21A1`, a rotina monta uma consulta textual com os campos:
   - `Jog.Cd_Jogador`, `Jog.Apelido`, `Jog.EMail`, `Jog.FormatoEMail`;
   - `Gan.Cd_Jogada`, `Gan.Vl_Premio`;
   - `EMail_FromName`, `EMail_FromAddress`, `EMail_RemoteHost`.
2. A consulta usa `GanhadoresRodada Gan`, com `left join Jogador Jog` por `Cd_Jogador`, e `left join CadFranquia` por `Cd_Franquia`.
3. O filtro textual é montado como `Where ID_Rodada =`; o valor final e a forma de parametrização não podem ser determinados com segurança apenas pelo trecho decompilado.
4. Em `004D248D`, o nome de campo `Vl_Premio` é usado em operações subsequentes.
5. Em `004D261F`, a rotina monta texto de atualização: `UPDATE Jogador SET Premios = Premios + ... WHERE Cd_Jogador = ...`.
6. Mais adiante, `ID_Rodada` é novamente identificado em `004D2A6E`.
7. O fluxo chama `Proc_00487650` em `004D2CA4` e, em ramo posterior, `Proc_15_45_4D64C0` em `004D345F` e `Proc_15_19_4BA3C0` em `004D348C`.

## Interpretação limitada

- Há evidência textual de uma consulta de ganhadores e de uma atualização cumulativa do campo `Jogador.Premios`.
- A listagem não prova que a atualização foi efetivamente executada em todas as execuções; a execução depende de objetos e chamadas COM não resolvidos.
- Não está demonstrado se a atualização é transacional, idempotente, condicionada a status, ou protegida contra processamento duplicado.
- A presença de campos de e-mail na consulta não prova que a rotina envie mensagens. Não foi identificado, nesta inspeção, um contrato de envio confiável.
- Não se conclui que `Premios` representa saldo disponível, total histórico, crédito financeiro ou qualquer outra regra de negócio além do nome textual.
- Os slots `Unknown_VTable_Call` permanecem sem atribuição sem IID, typelib ou evidência independente.

## Impacto para reconstrução

Não portar ainda o acúmulo de `Premios` para C# ou Python. Antes, é necessário determinar:
1. a condição exata de entrada e a cardinalidade do conjunto de ganhadores;
2. como `ID_Rodada`, `Cd_Jogador` e `Vl_Premio` são obtidos e convertidos;
3. qual objeto executa os textos SQL e como reporta falhas;
4. se há transação, controle de repetição ou estado de conclusão;
5. se existe envio de e-mail e qual helper o realiza.

O shell VB6 permanece neutro; nenhuma rotina de persistência foi adicionada.

## Segurança e validação

- Apenas leitura estática de fonte versionada.
- Nenhum executável, DLL, OCX, ActiveX ou Registry foi acessado.
- Nenhum banco foi conectado e nenhum SQL/procedure foi executado.
- Nenhum build ou teste foi alegado.
- Branch de trabalho exclusiva; `main` e `decompiler` não foram alteradas.

## Conclusão

`Proc_15_40_4D1D50` contém evidência concreta de consulta a `GanhadoresRodada` e de montagem de `UPDATE Jogador SET Premios = Premios + ...`. Isso eleva a prioridade da investigação do contrato de persistência e de proteção contra duplicidade, mas não autoriza reproduzir a operação nos projetos novos sem resolver os executores COM e o ciclo transacional.

## Errata AUD-663 — identificação do helper chamado
O call site de `Proc_00487650` resolve por VA para `Proc_5_3_487650`, objeto `basRotinasBingo`. A rotina tem corpo próprio, mas a inspeção não encontrou nele executor SQL/procedure explícito. Portanto, não atribuir a esse helper a execução da consulta de ganhadores ou do `UPDATE Jogador.Premios`. O executor efetivo desses textos permanece não identificado. Ver AUD-663.
