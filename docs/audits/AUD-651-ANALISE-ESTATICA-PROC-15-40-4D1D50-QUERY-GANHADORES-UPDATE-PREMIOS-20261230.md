# AUD-651 — Análise estática de Proc_15_40_4D1D50: consulta de ganhadores e atualização de prêmios (2026-12-30)

## Escopo e segurança

- Fonte: `Sorteio/decompile/Sorteio.bas`
- Blob SHA: `633dd994a7db6d281533b3d517be53262a5ba8e3`
- Procedimento: `Proc_15_40_4D1D50`, linhas 22559–22958
- VA de entrada: `004D1D79`
- Call site observado: `Proc_15_38_4D0750`, linha 22450, no ramo alternativo do frame de sorteio.
- Somente análise estática; nenhum SQL foi executado e nenhuma conexão foi aberta.

## Fluxo observável

1. O procedimento configura `On Error Resume Next`, acessa objetos por slots COM e desabilita `tmrSorteio.Enabled` (linhas 22566–22584).
2. Chama `Proc_004A3EE0` e cria um objeto via `__vbaNew` (linhas 22592–22594).
3. Monta uma consulta SQL como fragmentos de string:
   - `select Jog.Cd_Jogador, Jog.Apelido, Jog.EMail, Jog.FormatoEMail,`
   - `Gan.Cd_Jogada, Gan.Vl_Premio, EMail_FromName, EMail_FromAddress, EMail_RemoteHost`
   - `From GanhadoresRodada Gan left join Jogador Jog on Jog.Cd_Jogador = Gan.Cd_Jogador left join CadFranquia on CadFranquia.Cd_Franquia = Jog.Cd_Franquia`
   - `Where ID_Rodada =`
   (linhas 22624–22628).
4. O valor de rodada é concatenado na expressão decompilada que usa `edx+70h`; em seguida há uma chamada COM indireta no mesmo fluxo (linha 22629). A listagem não permite nomear o método invocado nem comprovar o mecanismo de execução/retorno.
5. Em um laço, o bloco referencia `Vl_Premio`, formata o valor com `#0.00` e monta outra instrução SQL:
   - `UPDATE Jogador SET Premios = Premios +`
   - valor formatado, com `Replace(...)`
   - `WHERE Cd_Jogador =`
   (linha 22680; leitura lexical de `Cd_Jogador` na linha 22688).
6. Seguem chamadas COM indiretas, `DoEvents` e controle de fluxo de repetição (linhas 22682–22727).
7. Outro caminho consulta `ID_Rodada` (linha 22749), executa helpers e pode chegar a `Proc_00487650` (linha 22779).
8. Na parte final há chamadas a `Proc_004A1DE0`, `Proc_15_45_4D64C0` e novamente `Proc_15_19_4BA3C0` (linhas 22882–22896); um ramo habilita `tmrIniSorteio.Enabled = True` (linha 22901).
9. O tratamento de erro usa `Proc_004D89D0` e rótulos de fluxo de erro (linhas 22917 em diante).

## O que está provado e o que não está

- **Alta:** o código decompilado monta texto SQL com uma consulta de ganhadores ligada a `GanhadoresRodada`, `Jogador` e `CadFranquia`, filtrada por `ID_Rodada`.
- **Alta:** o código decompilado monta texto SQL de atualização do campo lexical `Jogador.Premios`, adicionando um valor derivado de `Vl_Premio` e filtrando pelo identificador lexical `Cd_Jogador`.
- **Alta:** o procedimento está associado ao caminho alternativo de apresentação/fechamento após o frame de sorteio, pois há call site direto em `Proc_15_38_4D0750`.
- **Média:** a intenção aparente é processar dados de ganhadores e atualizar total de prêmios do jogador. A intenção é sustentada pelos nomes/strings SQL, mas não prova o resultado efetivo de cada iteração.
- **Não demonstrado:** qual método COM executa as strings, conexão/transaction/commit, parâmetros ou proteção contra SQL injection, cardinalidade do recordset, tratamento de duplicidades, idempotência, arredondamento/precisão, e se a atualização é confirmada ou revertida.
- **Não demonstrado:** envio efetivo de e-mail. A consulta inclui campos de e-mail e host remoto, mas não se conclui neste relatório que uma mensagem seja enviada.
- **Não demonstrado:** integridade transacional ou relação com procedures documentadas em C#/Python.

## Implicações críticas para a reconstrução

1. Não executar as strings SQL e não tentar reproduzir o fluxo contra banco de produção.
2. Não adicionar as tabelas/campos inferidos ao schema dos projetos: os nomes são evidência de SQL embutido na listagem, não um contrato de schema verificado.
3. Não alterar os adapters de lifecycle C#/Python nem associar esse UPDATE aos métodos de finalização/interrupção existentes.
4. Antes de portar a lógica, identificar o objeto COM/adaptador e sua assinatura, validar o SQL em ambiente isolado com schema sintético aprovado e obter contrato transacional independente.
5. Não alegar que o sistema envia e-mails, atualiza prêmios com sucesso ou garante atomicidade com base apenas na montagem de strings.

## Pendências técnicas

- Resolver o objeto e a interface chamados por `Unknown_VTable_Call[edx+70h]` e os slots subsequentes.
- Isolar o corpo do laço e determinar de onde vêm `Vl_Premio` e `Cd_Jogador`, sem supor a ordem de registros.
- Analisar `Proc_15_45_4D64C0` e `Proc_00487650` para mapear os caminhos de saída.
- Investigar se `Proc_004AA570` existe em outras listagens/artefatos, mantendo a ausência de definição na fonte principal como lacuna aberta.

## Validação

- Análise estática somente.
- Nenhum SQL, stored procedure, banco ou conexão foi executado.
- Nenhum executável/DLL/OCX/ActiveX/typelib foi carregado.
- Nenhuma alteração de Registry.
- Nenhum build ou teste dinâmico alegado.
