# AUD-388 — Callsites VB6 das procedures de finalização, interrupção e reinício da venda

**Data:** 2026-12-29  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Fontes estáticas:** `original/Loto/Decompiler/Sorteio/frmSorteioRandomico.frm`, `qryBINGO.bas`; inventário `python_qt/ado_inventory.py`.  
**Método:** rastreamento estático dos endereços de chamada e dos argumentos. Nenhuma execução do EXE/runtime e nenhuma chamada SQL.

## 1. Matriz de callsites confirmados

| Procedure SQL | Binder ADO | Callsite no formulário | Condição observada |
|---|---:|---:|---|
| `sp_InterrompeRodada` | `0x004AA570` | `0x004B0D93` | Chamada direta no fluxo recuperado; sem teste condicional imediatamente antes do call |
| `sp_RestartaVendaRodada` | `0x004AAF50` | `0x004BBF34` | Executada somente se o inteiro signed 16-bit apontado por `arg_C` for diferente de zero |
| `sp_FinalizaRodada` | `0x004A3EE0` | `0x004D1F38` | Chamada direta no fluxo recuperado; sem teste condicional imediatamente antes do call |

Os três binders recebem o endereço de `arg_8+0x70`, correspondente ao membro de ID da rodada já usado nos contratos anteriores. Cada binder configura um único parâmetro ADO `ID_Rodada`, tipo `adInteger`, direção Input, tamanho 4.

## 2. Interrupção — `0x004B0D93`

Trecho de `frmSorteioRandomico.frm`:

- `0x004B0D76`: estado local de exceção `0x20`.
- `0x004B0D7D–0x004B0D86`: chamada COM indireta no slot `+0x7C8) do formulário.
- `0x004B0D8C`: estado local `0x22`.
- `0x004B0D93–0x004B0D9A`: calcula `arg_8+0x70), empilha o endereço e chama `0x004AA570`.
- `0x004B0D9F–0x004B0DA9`: em seguida grava `0xFFFF` no membro `+0x34) do formulário.

O trecho demonstra a chamada de `sp_InterrompeRodada` e uma gravação posterior em `+0x34). Não atribuir nome semântico ao membro `+0x34` sem descriptor independente. A chamada COM anterior em `+0x7C8` também permanece sem contrato identificado.

## 3. Reinício da venda — `0x004BBF34`

Trecho de `frmSorteioRandomico.frm`:

- `0x004BBF23–0x004BBF2B`: lê o valor de 16 bits com sinal apontado por `arg_C` e testa zero.
- `0x004BBF2B`: se zero, salta para `0x004BBF40), não chamando a procedure.
- `0x004BBF2D–0x004BBF3B`: se diferente de zero, calcula `arg_8+0x70` e chama `0x004AAF50` (`sp_RestartaVendaRodada`).
- `0x004BBF40): ambos os caminhos convergem e continuam com chamadas do formulário e preparação de dados temporais.

Conclusão estrita: a chamada SQL depende de um argumento externo de 16 bits não nulo. A semântica do parâmetro `arg_C` não está demonstrada nesse trecho; não chamá-lo de “confirmar reinício”, “modo venda” ou “flag de autorização” sem rastrear o chamador.

## 4. Finalização — `0x004D1F38`

Trecho de `frmSorteioRandomico.frm`:

- O frame começa em `0x004D1D50` (`Proc_15_40_4D1D50`).
- `0x004D1DCB` prepara o texto `"Rodada Finalizada !!!"`.
- `0x004D1F28–0x004D1F2B`: libera objeto temporário.
- `0x004D1F31`: define estado local `0x0A`.
- `0x004D1F38–0x004D1F3F`: passa `arg_8+0x70` ao binder `0x004A3EE0` (`sp_FinalizaRodada`).
- `0x004D1F44): segue para criação de outro objeto e preparação de chamadas adicionais.

O texto `"Rodada Finalizada !!!"` aparece antes da chamada SQL nesse frame. Isso prova a presença da mensagem no fluxo, mas não prova que a procedure concluiu com sucesso nem que a mensagem tenha sido efetivamente exibida ao usuário.

## 5. Relação com os corpos SQL (AUD-387)

- Interrupção: procedure define `StatusRodada=255`, `Fl_Interrompida=-1), `Dt_FimRodada=GETDATE()`, desabilita pré-venda em `Rodada_Config` e marca jogadas da rodada, exceto código 255.
- Reinício: procedure define `StatusRodada=1), `Fl_Interrompida=0), reabre `Cd_Jogada IN (10,12)`.
- Finalização: procedure grava `Dt_FimRodada`, marca jogadas exceto código 255 e programa associada como `Situacao=4`.

A existência do callsite e a definição SQL são evidências complementares. Nenhuma comprova o resultado de execução em ambiente real. Os três comandos devem permanecer operações distintas nos projetos C# e Python.

## 6. Regras para a reconstrução

1. Implementar contratos de comando separados para interrupção, reinício da venda e finalização, cada um com `ID_Rodada: int`.
2. Preservar a guarda do reinício: não invocar `sp_RestartaVendaRodada` quando o argumento correspondente for zero. A origem/semântica desse argumento ainda precisa ser rastreada antes de desenhar UI/CLI.
3. Não inserir automaticamente uma guarda adicional na interrupção ou finalização: o trecho recuperado não mostra teste imediatamente anterior ao call.
4. Não tratar texto de mensagem ou chamada COM sem contrato como confirmação transacional.
5. A persistência continua exclusivamente nas procedures conhecidas. Não copiar os UPDATEs internos para repositórios.
6. A implementação deve continuar sem conexão de banco até existir ambiente descartável autorizado para validação diferencial.

## 7. Limitações e segurança

- Os nomes dos eventos/handlers externos que conduzem aos frames ainda não foram integralmente reconstruídos.
- O argumento `arg_C` do fluxo de reinício ainda não tem semântica confirmada.
- Slots COM `+0x7C8` e demais chamadas de interface permanecem sem IID/typelib/contrato independente.
- Não foi executado `Sorteio.exe` nem `MSVBVM60.DLL`; nenhum OCX/ActiveX foi carregado ou registrado.
- Nenhuma conexão, consulta, procedure, DDL ou DML SQL foi executada; nenhum dado de produção acessado.
- `main` não foi alterada.
