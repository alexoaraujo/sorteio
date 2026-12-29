# AUD-317 — Proc_14_4: Command ADO, parâmetros e contexto sp_CompraCartelas

**Data:** 2026-12-28  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Binário:** `Sorteio/Sorteio.exe`, ref `main`  
**Procedimento:** `Rotinas.Proc_14_4_4A5D70`.

## 1. Command configurado

- `Command15.put_CommandType`: site `004A5F21`, valor `4` = `adCmdStoredProc`.
- `Command15.put_CommandText`: CALL virtual `004A5F7D`.
- BSTR utilizado: `sp_EfetivaCompraCartelas`, VA `0041E020`.

Assim, o Command mapeado é configurado explicitamente para executar `sp_EfetivaCompraCartelas`.

## 2. Parâmetros criados

| Ordem | Nome | CreateParameter | Tipo | Direção | Size |
|---:|---|---:|---|---|---:|
| 1 | `Cd_Jogador` | 004A6084 | adInteger (3) | adParamInput (1) | 4 |
| 2 | `Qt` | 004A6212 | adInteger (3) | adParamInput (1) | 4 |
| 3 | `Fl_VendaAntecipada` | 004A63A0 | adInteger (3) | adParamInput (1) | 4 |
| 4 | `Fl_ProcessandoPreReserva` | 004A653A | adInteger (3) | adParamInput (1) | 4 |

Os quatro parâmetros são adicionados à coleção `Parameters`.

## 3. Atribuições por nome

O procedimento recupera os parâmetros pelo nome e atribui valores:

| Parâmetro | Parameters.get_Item (HRESULT) | _Parameter.put_Value (HRESULT) |
|---|---:|---:|
| `Cd_Jogador` | 004A67CE | 004A686B |
| `Qt` | 004A6979 | 004A6A18 |
| `Fl_VendaAntecipada` | 004A6B26 | 004A6BEA |
| `Fl_ProcessandoPreReserva` | 004A6D0F | 004A6DD3 |

## 4. Pontos Command.Execute

Há dois CALLs virtuais `Command15.Execute`:
- `004A6655`, HRESULT check `004A667E`;
- `004A6E5E`, HRESULT check `004A6E87`.

No layout linear do código, o primeiro site precede as quatro sequências de `Parameters.get_Item/put_Value`; o segundo vem depois delas. Como o procedimento contém desvios condicionais, a ordem linear não basta para concluir que ambos sejam executados na mesma passagem nem para atribuir a cada um um conjunto específico de valores. A análise de fluxo de controle/objeto deve ser aprofundada antes de afirmar a semântica dos dois sites.

## 5. String sp_CompraCartelas e tratamento de erro

A string `sp_CompraCartelas` (VA `0041DFF8`) é referenciada em `004A6EDE`. O código a prepara como argumento de contexto e chama `modVBGuard.Proc_16_0_4D89D0` em `004A6F01`.

Não há uma segunda chamada `Command15.put_CommandText` identificada neste procedimento para `sp_CompraCartelas`. Portanto:
- `sp_EfetivaCompraCartelas` é o CommandText comprovado;
- `sp_CompraCartelas` aparece no caminho de contexto/guarda de erro;
- não está demonstrado que `sp_CompraCartelas` seja executada por este procedimento.

## 6. Conclusão limitada

`Proc_14_4` configura um Command como `adCmdStoredProc` para `sp_EfetivaCompraCartelas`, cria quatro parâmetros inteiros de entrada e os atribui por nome. Há dois sites `Command.Execute`; a relação de cada site com os valores atribuídos depende da resolução do fluxo de controle. A string `sp_CompraCartelas` não deve ser tratada como segundo CommandText sem evidência adicional.

As definições SQL das procedures não estão no executável. Os nomes dos parâmetros e os tipos ADO não revelam a lógica interna, validações, efeitos ou transações do lado SQL Server.

## 7. Segurança e integridade

Análise estática somente leitura. `Sorteio.exe` não foi executado. Nenhuma stored procedure foi chamada, nenhum banco foi acessado, nenhum DML foi realizado, e não houve alteração de Registro, registro de OCX/ActiveX, build, deployment ou promoção para `main`.
