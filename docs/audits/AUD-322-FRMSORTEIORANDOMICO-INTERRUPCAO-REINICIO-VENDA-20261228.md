# AUD-322 — frmSorteioRandomico: fluxos de interrupção e reinício de venda

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Escopo:** `Proc_15_18_4B0730` e `Proc_15_19_4BA3C0`.

## 1. Proc_15_18 — interrupção da rodada

Strings referenciadas:
- `Sorteio Randômico` (VA `0041F3D0`);
- `Confirma Interrupção da rodada ?` (VA `004204C8`);
- ` - Interrompida !!!` (VA `0042053C`);
- `A Pré-Venda foi desabilidata.` (VA `00420568`; grafia literal do binário);
- `CancelarRodada` (VA `00420480`).

CALL rel32:
- `004B0D68` → `Rotinas.Proc_14_1` (`004A3230`), com `Situacao=6` (`adTinyInt`) e a data passada por referência; o wrapper executa `UPDATE Programacao SET Situacao = ? WHERE Data = ?`;
- `004B0D9A` → `Rotinas.Proc_14_9` (`004AA570`), cujo CommandText é `sp_InterrompeRodada` e cujo parâmetro é `ID_Rodada` `adInteger` de entrada (AUD-315/316).

A ordem observada é atualização da situação para `6` e, em seguida, chamada de `sp_InterrompeRodada`.

A combinação de confirmação explícita, mensagem de interrupção e chamada ao wrapper `sp_InterrompeRodada` sustenta a classificação desta rotina como fluxo de interrupção da rodada. O token `CancelarRodada` não foi confirmado como CommandText.

## 2. Proc_15_19 — inicialização e reinício da venda

Strings referenciadas:
- `Aguarde... Inicializando rodada`;
- `Inicializando Rodada...`;
- `Falha na inicialização.`;
- `Falha na inicialização da rodada.`;
- `IniciaRodada`;
- `Venda de Bilhetes Iniciada !!!`;
- `Rodada `;
- ` - Aguardando p/início do sorteio`;
- campos `Cd_Rodada`, `ID_Programacao`, `Dt`, `ID_Rodada`.

CALL rel32:
- `004BBF3B` → `Rotinas.Proc_14_10` (`004AAF50`), cujo CommandText é `sp_RestartaVendaRodada` e cujo parâmetro é `ID_Rodada` `adInteger` de entrada (AUD-315/316).

As mensagens indicam uma rotina de inicialização/reinício do fluxo de venda de bilhetes, seguida de estado de espera para o início do sorteio. O nome `IniciaRodada` é uma string referenciada; não foi classificado como stored procedure sem CommandText/CommandType correspondentes.

## 3. Relação entre os dois fluxos

- `Proc_15_18` pede confirmação e executa o wrapper de interrupção.
- `Proc_15_19` executa o wrapper de reinício da venda e contém mensagens de inicialização, falha e início de venda.
- Ambos operam no contexto de `frmSorteioRandomico` e usam `ID_Rodada` nos wrappers de banco.

Os nomes genéricos `Proc_15_18` e `Proc_15_19` não foram renomeados para eventos de botão, pois o vínculo direto com um handler específico ainda não foi demonstrado.

## 4. Limites

1. Os CALLs demonstram vínculos estáticos; não demonstram execução real.
2. Os corpos SQL de `sp_InterrompeRodada` e `sp_RestartaVendaRodada` não estão no executável.
3. Não foi determinado se a interrupção altera também outros estados/tabelas além do que os nomes e mensagens sugerem.
4. Não foi determinada a condição exata de entrada em cada rotina.

## 5. Próxima sequência prioritária

- Relacionar os dois procedimentos com os handlers/event dispatch de `cmdPause`, `cmdPlay`, `cmdCancelar` e controles correlatos.
- Rastrear a origem de `ID_Rodada` e o estado anterior/posterior no objeto da tela.
- Obter as definições SQL das duas stored procedures para validar a transição de estado.

## 6. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Nenhuma stored procedure foi chamada, nenhum banco foi acessado, nenhum DML foi realizado, e não houve alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
