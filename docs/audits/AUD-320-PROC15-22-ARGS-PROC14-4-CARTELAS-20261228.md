# AUD-320 — Proc_15_22 → Proc_14_4: argumentos de compra de cartelas

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Chamador:** `frmSorteioRandomico.Proc_15_22_4BE0F0`  
**Wrapper:** `Rotinas.Proc_14_4_4A5D70`.

## 1. Assinatura efetiva do wrapper

O wrapper termina com `ret 0x14`, portanto remove cinco argumentos de stack. O corpo lê os argumentos:
- `[EBP+0x0C]` para o parâmetro ADO `Cd_Jogador`;
- `[EBP+0x10]` para `Qt`;
- `[EBP+0x14]` para `Fl_VendaAntecipada`;
- `[EBP+0x18]` para `Fl_ProcessandoPreReserva`.

O argumento em `[EBP+0x08]` é adicional e permanece sem semântica confirmada.

## 2. Dois CALLs de Proc_15_22

| CALL site | Destino | Chamador |
|---|---|---|
| 004BE95A | `Rotinas.Proc_14_4` (004A5D70) | `frmSorteioRandomico.Proc_15_22` |
| 004BF158 | `Rotinas.Proc_14_4` (004A5D70) | `frmSorteioRandomico.Proc_15_22` |

Nos dois sites, o chamador passa os mesmos cinco endereços de variáveis locais, na ordem lógica:
1. `[EBP-0xD0]` — argumento adicional ainda não identificado;
2. `[EBP-0xCC]` — valor consumido como `Cd_Jogador`;
3. `[EBP-0xC8]` — valor consumido como `Qt`;
4. `[EBP-0xD4]` — valor consumido como `Fl_VendaAntecipada`;
5. `[EBP-0x70]` — valor consumido como `Fl_ProcessandoPreReserva`.

Os mesmos slots são passados nos dois CALLs; o conteúdo desses locais pode ter sido alterado entre os pontos. Não foi afirmado que os valores sejam iguais.

## 3. Ligação com os parâmetros ADO

Conforme AUD-317, o wrapper configura `sp_EfetivaCompraCartelas` como `adCmdStoredProc` e cria:

| Parâmetro ADO | Tipo | Direção |
|---|---|---|
| `Cd_Jogador` | adInteger | adParamInput |
| `Qt` | adInteger | adParamInput |
| `Fl_VendaAntecipada` | adInteger | adParamInput |
| `Fl_ProcessandoPreReserva` | adInteger | adParamInput |

Os argumentos 2–5 do wrapper são lidos por referência e associados aos quatro parâmetros. O argumento 1 permanece não identificado.

## 4. Limites e próxima verificação

- Os dois CALLs demonstram duas invocações estáticas do wrapper no mesmo procedimento.
- O conteúdo das variáveis locais nos dois momentos não foi totalmente rastreado até controles, Recordset ou configuração.
- Não se atribui significado operacional aos dois CALLs (por exemplo, compra normal versus pré-venda) sem rastrear os valores e o fluxo condicional.
- A string `sp_CompraCartelas` continua sendo contexto de guarda/erro; o CommandText comprovado é `sp_EfetivaCompraCartelas` (AUD-317).
- A definição SQL da stored procedure não está no executável.

## 5. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Nenhuma stored procedure foi chamada, nenhum banco foi acessado, nenhum DML foi realizado, e não houve alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
