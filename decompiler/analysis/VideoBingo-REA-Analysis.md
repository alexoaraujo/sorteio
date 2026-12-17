# VideoBingo.dll — auditoria estática REA/Ghidra

## Identidade e proveniência

- Repositório: `alexoaraujo/sorteio`
- Branch: `decompiler`
- Arquivo: `decompiler/utilitários/VideoBingo.dll`
- SHA-256: `741ff9d6247b87ced999b6730138b294e3585c69029d1c113ac00c4e619f2afd`
- Revisão do alvo analisado: `d254ce9a5c1dfab16e031516c494e130f692bae7`
- Formato/arquitetura: PE32 / x86
- Tamanho: 430.080 bytes
- Ferramentas: REA CLI 7.1.0; Ghidra 12.2; JDK 25
- Execução de pseudocódigo integral: [GitHub Actions #50148637984](https://github.com/alexoaraujo/sorteio/actions/runs/50148637984)
- Execução dos dossiers focados: [GitHub Actions #50149779931](https://github.com/alexoaraujo/sorteio/actions/runs/50149779931)

A análise foi feita sobre cópias temporárias. O arquivo original no repositório não foi executado nem modificado.

## Cobertura Ghidra

| Item | Resultado |
|---|---:|
| Funções inventariadas | 328 |
| Pseudocódigos gravados | 215 |
| Funções externas | 113 |
| Falhas de descompilação | 0 |
| Pendentes | 0 |
| Strings definidas pelo Ghidra | 887 |
| Segmentos observados | 6 |

Os 113 itens externos incluem imports e funções/thunks do runtime `MSVBVM60.DLL`. Pseudocódigo é saída do descompilador, não fonte VB6 original.

## Evidência de VB6/COM

A DLL importa `MSVBVM60.DLL`, contém Type Library no formato Microsoft `MSFT` com 13.148 bytes e expõe quatro entradas COM:

| Export | Endereço | Destino observado |
|---|---:|---|
| `DllGetClassObject` | `0x110153f6` | `MSVBVM60.DLL::Ordinal_104` |
| `DllCanUnloadNow` | `0x11015422` | `MSVBVM60.DLL::Ordinal_102` |
| `DllRegisterServer` | `0x1101540c` | `MSVBVM60.DLL::Ordinal_103` |
| `DllUnregisterServer` | `0x110153e0` | `MSVBVM60.DLL::Ordinal_101` |

O ponto de entrada `0x1100aab4` chama `MSVBVM60.DLL::Ordinal_105`.

A Type Library contém interfaces com nomes `Cadastro`, `Login`, `Maquina`, `Premiacao`, `SessaoJogo` e `TransFinan`. Também expõe nomes de propriedades e operações como `StrConexao`, `Validar`, `AtualizaCreditos`, `SaldoPremiacao`, `Sacar`, `Inicializar`, `RecuperaSessao`, `GeraValidacao`, `Finalizar`, `DadosTransacao`, `Gerar` e `Efetivar`.

## Descobertas sobre conexão e banco de dados

As rotinas analisadas consultam a classe `ConfSite.clsConfSite` e percorrem campos de configuração, incluindo `ID_Site`, `TotCampo`, `NomeCampo`, `ConteudoCampo` e `connectionstring`. O provedor OLE DB identificado é `SQLOLEDB`.

**Conclusão sustentada:** a DLL obtém a string de conexão de configuração em tempo de execução; não foi identificada uma string completa com servidor/usuário/senha hardcoded nas rotinas focadas. A análise estática não determina o valor efetivo da conexão em uma execução real.

## Rotinas e contratos SQL observados

| Endereço | Responsabilidade inferida a partir das referências | SQL / procedimento armazenado |
|---|---|---|
| `0x11016cd0` | Consulta de jogador/login | `Jogador` por `Apelido = ?`; consulta de jogador por `Cd_Jogador = ?` |
| `0x1101e9e0` | Saldo e saque de premiação | `sp_SaldoPremiacao`, `sp_SacarPremio` |
| `0x1102a380` | Ciclo de sessão de jogo | `sp_InicializarSessao`, `sp_RecuperaSessao`, `sp_FinalizarSessao`; leitura de `SessaoJogo` por `Cd_SessaoJogo = ?` |
| `0x1102f610` | Geração/atualização de validação de sessão | `UPDATE SessaoJogo SET Validacao = ... WHERE Cd_SessaoJogo = ...` |
| `0x110348f0` | Inclusão e consulta de transação financeira | `sp_InsereTransFinan`; consulta `TransFinan` com junções a `CadConta` e `Jogador` |
| `0x1103f9c0` | Consulta de máquina | `SELECT * FROM Maquina WHERE Cd_Maquina = ?` |

### Parâmetros e campos identificados

- Login/jogador: `Apelido`, `Cd_Jogador`, `Nome`, `Senha`, `Creditos`, `Cd_Franquia`, `Cd_Associado`.
- Premiação/saque: `Cd_Jogador`, `TipoSaque`, `Valor`, `Vl_Imposto`, `Banco`, `Agencia`, `Conta`, `TipoConta`, `Cd_Usuario`.
- Sessão: `Cd_Maquina`, `CreditoInicial`, `Cd_SessaoJogo`, `BonusPendentes`, `Situacao`, `OperacaoFinal`.
- Transação: `Cd_Transacao`, `Cd_CanalGerador`, `Valor`, `Cd_Usuario`.
- Dados bancários de retorno: `Preposicao`, `Nm_Banco`, `Agencia`, `Conta`, `Nm_Correntista`, `URL`.

As consultas com `?` são observadas como comandos parametrizados no pseudocódigo. A rotina `0x1102f610` constrói a instrução de atualização da validação por concatenação de strings e do identificador de sessão; isso merece revisão específica do fluxo de dados, mas não é, isoladamente, prova de vulnerabilidade.

## Limitações e próximos pontos da auditoria

1. Recuperar assinaturas completas e ordinais do runtime VB6/COM, incluindo a semântica de `Ordinal_101`–`Ordinal_105`.
2. Associar cada método da Type Library aos endereços nativos e reconstruir as interfaces/vtables.
3. Recuperar os parâmetros, tipos, direção e valores de retorno dos cinco procedimentos armazenados.
4. Traçar a origem e o ciclo de vida de `connectionstring`, `ID_Site` e dos campos de configuração.
5. Analisar os fluxos de validação de sessão e os valores concatenados no `UPDATE`.
6. Correlacionar os contratos encontrados com o schema SQL Server legado, sem executar alterações no banco.

O inventário de funções Ghidra é completo dentro do inventário de funções definido pelo provider; isso não prova que todos os blocos de código tenham sido reconhecidos como funções. Os dossiers focados atingiram o limite de 3.000 operações de value-flow em cinco rotinas; essa parte da análise permanece truncada e deve ser ampliada antes de conclusões sobre dependências de dados.

## Evidências integrais

Os pseudocódigos, índices, journals, dossiers e envelopes Evidence estão nos artefatos das execuções Actions acima. Os artefatos expiram em 30 dias; este relatório preserva os resultados principais e a identidade do alvo.
