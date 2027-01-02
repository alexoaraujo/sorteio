# AUD-972 — Crosswalk dos três P2 DSX com binders ADO independentes

Data: 2027-01-02
Branch de trabalho: `reconstruction/vb6-source-parser-20261230`
Branch de referência: `origin/decompiler`; PE SHA-256 `73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3`; DSX SHA-1 `cb29b8f2043ce0500117d80394c4c1df02243f5a`.

## 1. Resultado executivo

Os três P2 da matriz têm caminhos de binder ADO manual recuperados e quatro callsites nativos. Isso não significa que o código chame os Commands do DataEnvironment por seus CommDispIds: os callsites são `CALL rel32` para procedimentos auxiliares que constroem/reutilizam `ADODB.Command` e configuram seus próprios parâmetros.

| DSX Command | CommDispId | Binder manual | Caller(s) | Relação |
|---|---:|---|---|---|
| `sp_NovaRodada` | `0x3F3` | `004A11E0` | `IniciaRodada` (`004BABF2`) | Mesmo nome de stored procedure, assinatura diferente. |
| `qryAtuStatusRodada` | `0x46F` | `004A9530` | `AchaJogoRodadaAtual` (`004CE92D`) | Mesmo SQL UPDATE e nomes/ordem, tipos ADO diferentes em dois parâmetros. |
| `sp_AtuInfoRodada_Config` | `0x57A` | `004A4860` | `ProxSorteio` (`004D5F47`), `ProximaProgramacao` (`004D6E29`) | Mesmo nome de stored procedure, contrato de parâmetros diferente. |

## 2. sp_NovaRodada — mesmo texto, assinatura diferente

O binder `004A11E0` usa CommandType `4` (stored procedure), CommandText `sp_NovaRodada` e cache global em `004DC138+0x08`. Cria dois parâmetros Input: `Cd_Rodada` (ADO type `3`, initial Variant type `10`/Missing) e `Dt_IniSorteio` (ADO type `135`, initial Variant type `10`/Missing). O fluxo comum atribui `Cd_Rodada` em `004A18A3` e `Dt_IniSorteio` em `004A1A4B`; executa em `004A1AE8`.

O DSX `0x3F3` contém três parâmetros: `RETURN_VALUE` (Direction 4, type 3), `Dt_IniRodada` (Direction 1, type 135) e `Dt_IniSorteio` (Direction 1, type 135). Apenas `Dt_IniSorteio` coincide por nome/tipo/direction. O binder manual adiciona `Cd_Rodada` e não cria o ReturnValue nem `Dt_IniRodada`. Logo, não copiar a assinatura do DSX para a reconstrução do binder nem tratar o helper como invocação direta do designer Command.

## 3. qryAtuStatusRodada — SQL equivalente, tipos divergentes

O DSX `0x46F` contém exatamente:

`Update Rodadas Set StatusRodada = ?, Fl_Interrompida = ? Where ID_Rodada = ?`

O binder `004A9530` usa CommandType `1` (adCmdText) e o mesmo texto SQL, com três parâmetros na mesma ordem e nomes. Porém:

| Parâmetro | DSX (direction/type/raw size) | Binder manual (direction/type/size/initial Variant) |
|---|---|---|
| `StatusRodada` | `1 / 17 / 1` | `1 / 16 / 0 / VT_I2` |
| `Fl_Interrompida` | `1 / 2 / 2` | `1 / 3 / 0 / VT_BOOL` |
| `ID_Rodada` | `1 / 3 / 4` | `1 / 3 / 4 / VT_I4` |

O parâmetro `ID_Rodada` coincide nos metadados ADO recuperados. `StatusRodada` difere entre type 17 (`adUnsignedTinyInt`) e 16 (`adTinyInt`); `Fl_Interrompida` difere entre type 2 (`adSmallInt`) e 3 (`adInteger`). O Variant de origem do binder é VT_I2, VT_BOOL e VT_I4, respectivamente. A relação de SQL é forte, mas a assinatura ADO não é idêntica; manter os contratos separados.

## 4. sp_AtuInfoRodada_Config — mesmo nome, contratos incompatíveis

O binder `004A4860` usa CommandType `4`, CommandText `sp_AtuInfoRodada_Config` e cache em `004DC138+0x3C`. Possui três parâmetros Direction `3` (InputOutput):

- `Data`: ADO type `7`, initial Variant VT_DATE, copyback `004A5772` para `arg_C` Date;
- `Id_Programacao`: ADO type `3`, initial Variant VT_I4, copyback `004A58FC` para `arg_10` Long;
- `Cd_Rodada`: ADO type `3`, initial Variant VT_I2, copyback `004A5A88` para `arg_14` Integer.

Os chamadores são `ProxSorteio` e `ProximaProgramacao`. O DSX `0x57A` tem somente `RETURN_VALUE` (Direction 4, type 3) e `Dt` (Direction 3, type 135). O número de parâmetros, nomes e tipos diferem. Mesmo nome de stored procedure não prova que o binder e o Command serializado sejam a mesma definição nem que o corpo T-SQL seja igual.

## 5. Call graph confirmado

| Caller | Entry | Callsite | Target binder | Contexto |
|---|---|---|---|---|
| `IniciaRodada` | `004BA3C0` | `004BABF2` | `004A11E0` | `sp_NovaRodada` |
| `AchaJogoRodadaAtual` | `004CE2B0` | `004CE92D` | `004A9530` | UPDATE de StatusRodada |
| `ProxSorteio` | `004D5EC0` | `004D5F47` | `004A4860` | copyback Data/Id_Programacao/Cd_Rodada |
| `ProximaProgramacao` | `004D6DA0` | `004D6E29` | `004A4860` | mesmo binder e copybacks |

Os callsites são CALL rel32 estáticos; os parâmetros do binder e os pontos de Execute/CreateParameter estão documentados nas tabelas ADO da branch de referência. A existência de quatro chamadas não converte os três Commands DSX em chamadas CommDispId diretas.

## 6. Consequência para a priorização dos 23 pendentes

Os P2 são agora melhor descritos como `manual_ado_binder_correlated`, não `designer_command_invocation_confirmed`. Para a reconstrução:

1. usar os contratos dos binders manuais quando reconstruir esses quatro call paths;
2. manter separadas as assinaturas serializadas DSX;
3. procurar a origem das divergências (versão de designer, caminho manual alternativo ou metadado obsoleto) sem escolher uma hipótese como fato;
4. não executar stored procedures nem UPDATE para validar os contratos.

## 7. Limitações

Não foram recuperados corpos T-SQL do servidor, versão de banco, parâmetros negociados pelo provider ou resultados reais. `CommandType` e parâmetros são evidência estática do cliente. Nenhum SQL foi executado, nenhuma conexão aberta e nenhum OCX/COM ativado. Os módulos `.bas` recuperados na branch de referência são mocks/pseudocódigo, não fontes VB6 originais.
