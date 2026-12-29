# frmSorteioRandomico — mapa de estado reconstruido

Este documento centraliza somente os membros de instancia cujo nome foi correlacionado a offsets por evidencias de desassemblagem e/ou contratos ADO. Nao e um layout completo da classe VB6.

| Offset | Membro | Uso observado | Evidencia |
|---|---|---|---|
| `+0x60` | `Id_Programacao` | Estado de programacao da rodada | AUD-328 / AUD-330 |
| `+0x66` | `Cd_Rodada` | Codigo da rodada | AUD-330 |
| `+0x70` | `ID_Rodada` | Endereco passado ao binder `sp_SORTEIO` como entrada `@Id_Rodada` | AUD-328 / AUD-365 |
| `+0xA0` | `NBolaAtual` | Valor lido no frame `004D0750`, convertido para byte e passado como `@BolaSorteada` | AUD-368; metadados em `004D8659–004D86AB`, leitura em `004D138C–004D13A4` |

## Distincoes importantes

- `NBolaAtual` e o nome do membro de estado VB6; `BolaSorteada` e o nome do parametro ADO/SQL. A relacao observada e de origem do valor, nao identidade de nomes.
- O valor de `NBolaAtual` passa por `__vbaI2Str` e `__vbaUI1I2` antes de ser colocado em `var_EC`; a reconstrução deve preservar essa conversao quando reproduzir o callsite.
- O membro `+0xA0) foi identificado pela rotina de metadados: string `NBolaAtual`, ordinal `0x29), endereco `[ebx+0xA0]`. Os metadados adjacentes registram `QtBolaSorteada` no ordinal `0x28) e `qryAtu_DtHrSorteio` no ordinal `0x2A).
- O slot COM `+0x7B4) permanece sem identificacao de IID, membro ou semantica. Nao e parte do mapa de estado nomeado.
- Este mapa nao define tabelas, colunas, constraints ou regras de negocio adicionais.

## Uso nos projetos C# e Python

Os adaptadores recebem o valor ja resolvido como `bola_sorteada` / `bolaSorteada`. A camada de UI/reconstrução do estado do formulario pode mapear `NBolaAtual` para esse argumento, mas nao deve simular o metodo COM desconhecido em `+0x7B4`. A chamada SQL continua encapsulada em `dbo.sp_SORTEIO`; nao duplicar suas regras de negocio nos adaptadores.

## Seguranca da auditoria

A analise e estatica. O executavel original nao foi executado, OCX/ActiveX nao foi registrado ou carregado, e nenhum banco foi conectado ou alterado.
