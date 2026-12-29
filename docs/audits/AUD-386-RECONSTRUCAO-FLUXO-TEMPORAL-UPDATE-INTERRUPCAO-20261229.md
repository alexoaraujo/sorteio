# AUD-386 — Reconstrução do fluxo temporal e da persistência de interrupção no timer de início

**Data:** 2026-12-29  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Fonte primária:** `D:\\PROJETO-AUDITORIA\\original\\Loto\\Decompiler\\Sorteio\\frmSorteioRandomico.frm`  
**Procedures:** `tmrIniSorteio_Timer` (VA `0x004B8C80`); rotina ADO `0x004AB930`  
**Método:** leitura estática do disassembly já recuperado; nenhuma execução do EXE, runtime ou SQL.

## 1. Guarda de entrada e primeira diferença temporal

- `0x004B8D74–0x004B8D84`: lê um inteiro com sinal de 16 bits em `[arg_8+0x36]`. Se for zero, sai pelo fluxo comum `0x004B9B6B`; se diferente de zero, continua.
- `0x004B8D8B–0x004B8DD0`: prepara `rtcDateDiff` com unidade textual `"s"`, usando os descritores associados a `arg_8+0x44` e ao global `0x004DC284`.
- `0x004B8DD6–0x004B8DE0`: converte o resultado Variant para inteiro de 32 bits.
- `0x004B8DF3–0x004B8E24`: divide por 60 com `IDIV`; armazena quociente e resto como inteiros de 16 bits.
- `0x004B8E28–0x004B8EE2`: forma uma string com os dois componentes separados por `":"`, armazenada no temporário `var_3C`.

O campo `+0x36` continua sem nome semântico confirmado. A guarda não permite chamá-lo de “timer ativo”, “status” ou outro conceito de negócio.

## 2. Comparação temporal e reagendamento

- `0x004B8F07–0x004B8F16`: copia os DWORDs dos endereços globais `0x004DC284` e `0x004DC288` para `var_38/var_34`.
- `0x004B8F20–0x004B8F6A`: prepara nova chamada `rtcDateDiff("s")` entre o valor temporal no membro `arg_8+0x44` e o valor global copiado.
- `0x004B8F74–0x004B8FA8`: compara o Variant retornado com o inteiro `2`, usando `__vbaVarTstLt`. O ramo de resultado falso/zero salta para `0x004B9946`; o ramo verdadeiro segue em `0x004B8FAE`.
- Não foi encontrada operação `ABS` nessa comparação. Portanto, não descrever a condição como “distância absoluta menor que dois segundos” nem convertê-la em tolerância simétrica.
- `0x004B8FB5–0x004B8FD0`: lê o inteiro de 16 bits em `[arg_8+0x3A]`; se não zero, zera o próprio campo.
- `0x004B8FD7–0x004B8FE6`: copia os oito bytes de `arg_8+0x44/+0x48` para `arg_8+0x4C/+0x50`.
- `0x004B8FF0–0x004B9030`: chama `rtcDateAdd` com unidade `"s"` e valor `30.0`, usando o valor temporal em `var_38` (copiado de `0x004DC284/0x004DC288`); converte o resultado para Date e grava o Double em `[arg_8+0x44]`.

O fluxo prova a atribuição de uma data calculada a partir do global com acréscimo de 30 segundos, além da cópia do valor anterior para `+0x4C/+0x50`. Não prova, por si só, a intenção funcional dos membros nem autoriza implementar um agendador com intervalo fixo sem reconstruir os ramos restantes.

## 3. Dois ramos distintos após a comparação

### 3.1 Resultado falso/zero do teste temporal: mensagem e atualização de tempo

Quando `__vbaVarTstLt` em `0x004B8F89` não resulta verdadeiro, o salto em `0x004B8FA8` leva a `0x004B9946`:

- `0x004B996D–0x004B99B2`: obtém um objeto do formulário e prepara texto com `"Rodada Nº "`, o valor em `arg_8+0x74`, o temporário `var_3C` e o sufixo `" p/o início do sorteio"`.
- `0x004B9A43–0x004B9A5E`: converte a concatenação para string e a entrega a uma chamada COM indireta no slot `+0x54`. O slot permanece sem identificação de interface.
- `0x004B9ADD–0x004B9AE4`: passa o endereço de `arg_8+0x70` à rotina `0x004AB930`, identificada em AUD-383 como binder ADO de `sp_AtuTempoRodada`.
- `0x004B9AF0` em diante: seguem chamadas adicionais a slots do formulário, sem contrato COM independente que permita nomeá-los.

### 3.2 Resultado verdadeiro do teste temporal: ramo de atualização de interrupção

O ramo verdadeiro segue de `0x004B8FAE` e contém operações adicionais, incluindo:

- `0x004B8FB5–0x004B8FD0`: lê o inteiro de 16 bits em `[arg_8+0x3A]`; se não zero, zera o próprio campo.
- `0x004B8FD7–0x004B8FE6`: copia os oito bytes de `arg_8+0x44/+0x48` para `arg_8+0x4C/+0x50`.
- Mais adiante, no subfluxo que alcança `0x004B943A–0x004B94CE`, prepara o comando textual `UPDATE Rodadas SET Fl_Interrompida = -1 WHERE ID_Rodada = ` concatenado com o inteiro em `arg_8+0x70`, e chama o slot COM `+0x40` do objeto local.
- A montagem do texto e a chamada COM comprovam uma tentativa de executar esse UPDATE pelo cliente; não provam sucesso, commit ou efeito no banco.
- Esse UPDATE está no ramo verdadeiro iniciado em `0x004B8FAE`; **não** pertence ao ramo alternativo `0x004B9946` que prepara a mensagem de início e chama `sp_AtuTempoRodada`.

**Importante:** o UPDATE textual de `Fl_Interrompida` é distinto da stored procedure `sp_AtuTempoRodada`. Não confundir os dois comandos nem transferir o UPDATE para o corpo da procedure temporal. A análise estática também não prova que a chamada COM `+0x40` tenha concluído com sucesso.
 
## 4. Fluxo de erro e limites de interpretação

- `0x004B9B70–0x004B9B9B`: caminho de tratamento de erro identifica textualmente o evento `tmrIniSorteio_Timer` e o formulário `frmSorteioRandomico`, chamando o dispatcher de erro em `0x004D89D0`.
- O dispatcher devolve um código comparado com `3`, `4` e `5`; os caminhos 4/5 chamam `__vbaResume` com `-2`/ `-1`. Não atribuir nomes de erro ou intenção a esses códigos sem o contrato de `0x004D89D0`.
- `+0x36`, `+0x3A`, `+0x44`, `+0x4C` e os slots COM permanecem com semântica parcial. O fato de `+0x3A` ser zerado quando diferente de zero não revela seu nome.
- A ordem de execução/resultado da chamada ADO e dos métodos COM não foi observada em runtime.

## 5. Consequências para C# e Python

1. Manter `LegacyTimeFormat` / `time_format.py` como implementação isolada de `dbo.f_DifMinSeg`; não misturar o algoritmo de formatação SQL com a lógica de estado do timer.
2. Não introduzir ainda um timer automático, repetição de 30 segundos ou atualização de `Fl_Interrompida` nos novos projetos: faltam contratos completos dos campos, eventos e interfaces COM, bem como validação de sequência.
3. Representar a chamada de `sp_AtuTempoRodada` como operação explícita e separada; qualquer implementação de persistência deverá preservar a procedure e sua assinatura conhecida, sem DML direto inventado.
4. Tratar o UPDATE textual de `Fl_Interrompida` como comportamento legado observado que requer reconciliação funcional e de segurança antes de reproduzir. Não executá-lo nesta etapa.

## 6. Segurança e validação

Análise estática apenas. Não foi executado `Sorteio.exe` nem `MSVBVM60.DLL`; nenhum OCX/ActiveX foi carregado ou registrado; não houve conexão com banco, execução de procedure, SQL ou DML. Nenhum dado de produção foi acessado. `main` não foi alterada.
