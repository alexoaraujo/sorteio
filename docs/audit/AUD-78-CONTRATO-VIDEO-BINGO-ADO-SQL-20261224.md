# AUD-78 — RECONCILIAÇÃO DO CONTRATO VIDEO BINGO COM ADO/SQL — 2026-12-24

## Fontes
- `decompiler/analysis/VideoBingo-REA-Analysis.md`
- `decompiler/analysis/VideoBingo-REA-Readback-2026-12-18.md`
- DLL `decompiler/utilitários/VideoBingo.dll`, PE32/x86, 430.080 bytes, SHA-256 `741ff9d6247b87ced999b6730138b294e3585c69029d1c113ac00c4e619f2afd`.
- Catálogo/schema legado dbBingo já recuperado e descrito no histórico AUD-54/AUD-55.

A leitura deste relatório é documental; não houve registro da DLL, conexão ao banco, execução de stored procedure nem modificação dos arquivos.

## 1. Contrato cliente ADO confirmado

O readback REA identifica os parâmetros criados pelo cliente VideoBingo e seus valores ADO:

| Procedure | Parâmetro | Tipo ADO | Direção | Tamanho |
|---|---|---:|---:|---:|
| sp_SaldoPremiacao | Cd_Jogador | 3 (adInteger) | 1 (Input) | 4 |
| sp_SacarPremio | Cd_Jogador | 3 | 1 | 4 |
| sp_SacarPremio | TipoSaque | 16 (adTinyInt) | 1 | 0 |
| sp_SacarPremio | Valor | 6 (adCurrency) | 1 | 0 |
| sp_SacarPremio | Vl_Imposto | 6 | 1 | 0 |
| sp_SacarPremio | Banco | 200 (adVarChar) | 1 | 10 |
| sp_SacarPremio | Agencia | 200 | 1 | 7 |
| sp_SacarPremio | Conta | 200 | 1 | 10 |
| sp_SacarPremio | TipoConta | 16 | 1 | 0 |
| sp_SacarPremio | Nome | 200 | 1 | 50 |
| sp_SacarPremio | Cd_Usuario | 129 (adChar) | 1 | 4 |
| sp_RecuperaSessao | Cd_Maquina | 3 | 1 | 4 |
| sp_RecuperaSessao | Cd_Jogador | 3 | 1 | 4 |
| sp_RecuperaSessao | Cd_SessaoJogo | 3 | 2 (Output) | 4 |
| sp_RecuperaSessao | Creditos | 3 | 2 | 4 |
| sp_RecuperaSessao | BonusPendentes | 3 | 2 | 4 |
| sp_RecuperaSessao | Situacao | 16 | 2 | 0 |
| sp_FinalizarSessao | Cd_SessaoJogo | 3 | 1 | 4 |
| sp_FinalizarSessao | OperacaoFinal | 16 | 1 | 0 |
| sp_InsereTransFinan | Cd_Transacao | 3 | 2 | 4 |
| sp_InsereTransFinan | Cd_Jogador | 3 | 1 | 4 |
| sp_InsereTransFinan | Valor | 6 | 3 (InputOutput) | 0 |
| sp_InsereTransFinan | Cd_CanalGerador | 3 | 1 | 4 |
| sp_InsereTransFinan | Cd_Usuario | 129 | 1 | 4 |

O cliente usa `CommandType=4` (`adCmdStoredProc`) nos caminhos identificados. Estes parâmetros são contratos observados no cliente COM/ADO; não comprovam por si só a assinatura, precisão SQL, nullability, defaults ou lógica interna das procedures no servidor.

## 2. Rotinas de negócio correlacionadas

A análise REA associa:
- `0x11016CD0`: login e consulta de jogador.
- `0x1101E9E0`: saldo e saque de premiação.
- `0x1102A380`: ciclo de sessão; chamadas observadas a `sp_RecuperaSessao` e `sp_FinalizarSessao`.
- `0x1102F610`: atualização de `SessaoJogo.Validacao`.
- `0x110348F0`: inclusão/consulta de transação financeira; `sp_InsereTransFinan`.
- `0x1103F9C0`: consulta de máquina.

A DLL obtém `connectionstring` de `ConfSite.clsConfSite`, passando por `ID_Site`, `TotCampo`, `NomeCampo` e `ConteudoCampo`; o provider observado é `SQLOLEDB`. Não foi demonstrado o destino efetivo de conexão em runtime.

## 3. Divergência de evidência: sp_InicializarSessao

Um relatório anterior menciona `sp_InicializarSessao`, mas essa chamada não aparece nos 215 pseudocódigos exportados nesta execução nem nos seis dossiers REA focados. A evidência atual não permite promovê-la a contrato confirmado. Também não permite afirmar inexistência: pode estar em trecho não exportado, chamada indireta, outra versão ou outro componente.

**Decisão:** manter `sp_InicializarSessao` como hipótese pendente até localizar call-site, endereço, xref ou evidência de outra versão.

## 4. Limite do catálogo dbBingo disponível

A cópia MDF preservada e o dump histórico fornecem catálogo/DDL, mas não os corpos das stored procedures nem linhas de usuário para estas tabelas. Assim, os parâmetros do cliente não foram reconciliados com uma definição T-SQL instalada. O relatório não propõe criar procedures, tabelas ou colunas com base apenas na assinatura do cliente.

## 5. Próxima sequência de validação

1. Localizar os corpos de procedures em backup SQL autorizado ou extração histórica de fonte, sem consultar/alterar os bancos originais.
2. Comparar tipos ADO com tipos SQL reais, inclusive precisão/escala de `adCurrency`, comprimento de `adVarChar` e direção de parâmetros.
3. Mapear cada parâmetro de saída para os campos efetivamente lidos pelo cliente.
4. Reconstituir a ordem de chamadas de sessão e transação, mantendo a distinção entre `Cd_Transacao`, `Cd_SessaoJogo` e `Cd_Maquina`.
5. Validar em instância descartável com dados sintéticos, verificando rollback, repetição e concorrência.

## 6. Estado

**Confirmado:** contratos de parâmetros do lado cliente ADO e as seis rotinas focadas da DLL.

**Parcial:** semântica das rotinas e fluxo de configuração da conexão.

**Pendente:** corpos T-SQL, destino efetivo da conexão, chamadas indiretas, parâmetros de retorno e equivalência dinâmica.

Nenhum banco original, executável, DLL, Registro ou instalação foi modificado.
