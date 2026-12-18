# VideoBingo.dll — readback REA/Ghidra e contratos SQL

Data: 2026-12-18  
Branch: `decompiler`  
Componente: `decompiler/utilitários/VideoBingo.dll`

## Identidade e cadeia de custódia

| Campo | Valor |
|---|---|
| Tamanho | 430.080 bytes |
| Formato | PE32 / x86 |
| SHA-256 do alvo | `741ff9d6247b87ced999b6730138b294e3585c69029d1c113ac00c4e619f2afd` |
| Commit de origem da execução REA | `9e08dfb3ff0442d90adfab074fd6f55740c477c7` |
| Git blob do DLL no commit da execução e no HEAD atual | `1cdecfe87518871bc9b6af3a2e69cbb0fd637fff` (idêntico) |
| REA | 7.1.0 |
| Ghidra | 12.2 |
| Execução | [GitHub Actions #50156872365](https://github.com/alexoaraujo/sorteio/actions/runs/50156872365) |
| Artefato | `rea-videobingo-ghidra-50156872365-1`, ID `17163349830` |
| SHA-256 do ZIP | `3ba6c5b3cc46bf478d583168e16b7a9858bfa25b95c97df9ba91e6a36e5b1973` |

O ZIP foi recuperado pelo GitHub Actions e seu SHA-256 calculado localmente coincide com o digest publicado pela API de artefatos. A cópia de trabalho dentro do artefato tem o mesmo SHA-256 registrado acima. O arquivo do repositório não foi executado nem alterado.

## Cobertura de descompilação

| Métrica | Resultado |
|---|---:|
| Funções definidas pelo Ghidra | 328 |
| Pseudocódigos exportados | 215 |
| Externas/thunks | 113 |
| Falhas de descompilação | 0 |
| Funções pendentes no lote | 0 |
| Dossiers focados | 6 |
| Dossiers com value-flow truncado | 0 |
| Chamadas não resolvidas nos seis dossiers | 221 |

Cobertura bruta do pseudocódigo: **215/328 = 65,55%** do inventário de funções. Excluindo as 113 funções classificadas como externas/thunks, foram exportados pseudocódigos para **215/215 = 100%** das funções internas reconhecidas pelo Ghidra. Esses percentuais não medem a recuperação do fonte VB6 original, nem provam que o Ghidra tenha reconhecido todos os blocos de código como funções.

### Dossiers e métricas

| VA | Blocos básicos | Operações value-flow | Def-use | Chamadas não resolvidas |
|---|---:|---:|---:|---:|
| `0x11016CD0` — jogador/login | 83 | 10.675 | 12.124 | 27 |
| `0x1101E9E0` — premiação/saque | 182 | 20.685 | 24.441 | 60 |
| `0x1102A380` — ciclo de sessão | 212 | 23.349 | 27.780 | 70 |
| `0x1102F610` — validação de sessão | 14 | 747 | 689 | 3 |
| `0x110348F0` — transação financeira | 137 | 17.183 | 19.945 | 45 |
| `0x1103F9C0` — máquina | 50 | 6.332 | 7.009 | 16 |

O value-flow dos seis dossiers não foi truncado pelos limites configurados. Isso não elimina chamadas indiretas sem destino, efeitos colaterais, aliasing de memória ou relações entre funções.

## Integração COM/ADO e SQL Server

A DLL importa `MSVBVM60.DLL`, possui Type Library Microsoft `MSFT` e expõe as entradas COM `DllGetClassObject`, `DllCanUnloadNow`, `DllRegisterServer` e `DllUnregisterServer`. A Type Library contém tipos/interfaces chamados `Cadastro`, `Login`, `Maquina`, `Premiacao`, `SessaoJogo` e `TransFinan`.

O provider OLE DB observado é `SQLOLEDB`. O código consulta `ConfSite.clsConfSite` e percorre `ID_Site`, `TotCampo`, `NomeCampo`, `ConteudoCampo` e `connectionstring`. A análise estática confirma a origem configurável da string de conexão, mas não o servidor efetivo nem uma conexão real.

### Stored procedures e parâmetros observados

Os parâmetros abaixo foram extraídos das chamadas de criação de parâmetros no pseudocódigo Ghidra. Os valores numéricos correspondem às constantes ADO usadas pelo binário: DataTypeEnum 3=adInteger, 6=adCurrency, 16=adTinyInt, 129=adChar, 200=adVarChar; ParameterDirectionEnum 1=adParamInput, 2=adParamOutput, 3=adParamInputOutput.

| Procedimento | Parâmetro | Tipo ADO | Direção | Tamanho |
|---|---|---:|---:|---:|
| `sp_SaldoPremiacao` | `Cd_Jogador` | 3 | 1 | 4 |
| `sp_SacarPremio` | `Cd_Jogador` | 3 | 1 | 4 |
| `sp_SacarPremio` | `TipoSaque` | 16 | 1 | 0 |
| `sp_SacarPremio` | `Valor` | 6 | 1 | 0 |
| `sp_SacarPremio` | `Vl_Imposto` | 6 | 1 | 0 |
| `sp_SacarPremio` | `Banco` | 200 | 1 | 10 |
| `sp_SacarPremio` | `Agencia` | 200 | 1 | 7 |
| `sp_SacarPremio` | `Conta` | 200 | 1 | 10 |
| `sp_SacarPremio` | `TipoConta` | 16 | 1 | 0 |
| `sp_SacarPremio` | `Nome` | 200 | 1 | 50 |
| `sp_SacarPremio` | `Cd_Usuario` | 129 | 1 | 4 |
| `sp_RecuperaSessao` | `Cd_Maquina` | 3 | 1 | 4 |
| `sp_RecuperaSessao` | `Cd_Jogador` | 3 | 1 | 4 |
| `sp_RecuperaSessao` | `Cd_SessaoJogo` | 3 | 2 | 4 |
| `sp_RecuperaSessao` | `Creditos` | 3 | 2 | 4 |
| `sp_RecuperaSessao` | `BonusPendentes` | 3 | 2 | 4 |
| `sp_RecuperaSessao` | `Situacao` | 16 | 2 | 0 |
| `sp_FinalizarSessao` | `Cd_SessaoJogo` | 3 | 1 | 4 |
| `sp_FinalizarSessao` | `OperacaoFinal` | 16 | 1 | 0 |
| `sp_InsereTransFinan` | `Cd_Transacao` | 3 | 2 | 4 |
| `sp_InsereTransFinan` | `Cd_Jogador` | 3 | 1 | 4 |
| `sp_InsereTransFinan` | `Valor` | 6 | 3 | 0 |
| `sp_InsereTransFinan` | `Cd_CanalGerador` | 3 | 1 | 4 |
| `sp_InsereTransFinan` | `Cd_Usuario` | 129 | 1 | 4 |

O código define `CommandType=4` (adCmdStoredProc) nos caminhos de stored procedure, cria parâmetros e os acrescenta à coleção ADO. Os nomes, tipos, direções e tamanhos acima são evidência do cliente; não substituem a definição SQL efetivamente instalada no servidor.

### Consultas textuais confirmadas

- Jogador: consulta por `Apelido` e por `Cd_Jogador`.
- Sessão: `SELECT Cd_SessaoJogo, Dt_Termino, CreditoFinal FROM SessaoJogo WHERE Cd_SessaoJogo = ?`.
- Transação: seleção de `TransFinan` com `LEFT JOIN` em `CadConta` e `Jogador`, filtrada por `Cd_Transacao = ?`.
- Máquina: consulta em `Maquina` por `Cd_Maquina = ?`.
- Validação: atualização de `SessaoJogo.Validacao` com o identificador de sessão concatenado na instrução. O padrão deve ser mantido como observação de implementação; a concatenação, isoladamente, não prova vulnerabilidade nem revela o valor efetivo.

### Divergência a resolver

O relatório anterior menciona `sp_InicializarSessao`. Essa string/call não aparece nos 215 pseudocódigos exportados nesta execução nem nos seis dossiers focados. Não concluir que a rotina inexiste: manter o call-site como pendente e exigir endereço, xref ou evidência independente antes de promovê-lo a contrato confirmado.

## 6. Reconciliação com a cópia dbBingo disponível

O arquivo `dbBingo.mdf` preservado no projeto tem SHA-256 `4a2c637219ac72d9d4e33d1a75d4602d83c129cdc56bf0642203f7117217a0af`, é SQL Server 2008 R2 (versão interna 661) e fornece metadados de 177 tabelas/1.279 colunas. O catálogo recuperado não contém corpos de procedures, views, functions ou triggers; a auditoria também não exportou linhas de usuário. O dump histórico `dbBingo.sql` contém 177 instruções CREATE TABLE e não contém CREATE PROCEDURE identificado. Portanto, os parâmetros listados neste relatório são contratos observados no cliente VideoBingo, não contratos T-SQL verificados no servidor.

Referências existentes: `decompiler/17_BASE_CONHECIMENTO/DBBINGO_MDF_SCHEMA_AUDIT.md` e `decompiler/33_ALTERACONFIG/RELATORIO_CONTRATOS_DBBINGO.md`.

## Testes, limitações e estado

- **PASS:** identidade do alvo, SHA-256 do DLL, integridade do ZIP, inicialização REA/Ghidra, inventário Ghidra e exportação de pseudocódigo.
- **PASS:** seis dossiers foram produzidos; nenhum reportou truncamento do value-flow.
- **PENDENTE:** resolver as 221 chamadas não resolvidas, associar métodos da Type Library às implementações nativas e completar os parâmetros/retornos do schema SQL Server.
- **NÃO EXECUTADO:** ativação COM, execução do binário, conexão ao SQL Server, execução de stored procedures, captura dinâmica ou comparação funcional com fonte original.
- **Limite de fonte:** pseudocódigo Ghidra é uma representação derivada; não é fonte VB6 original nem necessariamente recompilável.

**Estado do componente: PARCIAL.** A cobertura de pseudocódigo está medida; equivalência semântica e recuperação integral do fonte não estão certificadas.
