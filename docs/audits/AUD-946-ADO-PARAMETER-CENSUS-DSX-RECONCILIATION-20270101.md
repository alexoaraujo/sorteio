# AUD-946 — Census ADO CreateParameter e reconciliação com DSX

Data: 2027-01-01
Branch: `reconstruction/vb6-source-parser-20261230`
Escopo: leitura estática do listing `qryBINGO.bas`, metadata `envJogoBingo.dsx` e TypeLibs MSADO20/MSADO21.

## 1. Resultado

Foram encontrados **27 endereços VA distintos** de chamadas indiretas no slot `+0x48`, contextualizadas em sequência ADO Command15 `CreateParameter` pela AUD-945. Os argumentos imediatos são compatíveis com a assinatura `CreateParameter(Name, Type, Direction, Size, Value)`: os callsites observados fornecem Name, Type, Direction e Size; o argumento opcional Value não aparece na sequência empilhada analisada.

A enumeração MSADO20 `DataTypeEnum` e `ParameterDirectionEnum` decodifica os argumentos:

| Valor | Enum ADO |
|---:|---|
| Type 3 | adInteger |
| Type 7 | adDate |
| Type 16 | adTinyInt |
| Type 17 | adUnsignedTinyInt |
| Type 135 (0x87) | adDBTimeStamp |
| Type 200 (0xC8) | adVarChar |
| Direction 1 | adParamInput |
| Direction 2 | adParamOutput |
| Direction 3 | adParamInputOutput |

Os valores foram cruzados com as VARDESCs dos TypeInfos `DataTypeEnum` e `ParameterDirectionEnum` em MSADO20; não foram inferidos a partir dos nomes dos parâmetros.

## 2. Census dos 27 endereços distintos

Os valores Size/Direction/Type abaixo refletem a ordem de argumentos reconstruída do stack: Size, Direction, Type, Name (push order). O campo `procedure_aliases` registra casos em que o mesmo VA reaparece em trechos sobrepostos do listing; esses aliases não são callsites adicionais.

| VA | Linha | Procedure principal | Parâmetro | Size | Direction | Type |
|---|---:|---|---|---:|---|---|
| 0049F207 | 186 | Proc_11_0_49EF10 | ID_Rodada | 0 | 1 | 3 |
| 0049F387 | 285 | Proc_11_0_49EF10 | BolaSorteada | 0 | 1 | 17 |
| 0049F509 | 384 | Proc_11_0_49EF10 | Fl_Cancelar | 0 | 1 | 3 |
| 0049F697 | 485 | Proc_11_0_49EF10 | Cd_Jogada | 0 | 2 | 3 |
| 0049F819 | 584 | Proc_11_0_49EF10 | Qt_JogadoresParaBater | 0 | 2 | 3 |
| 0049F99F | 683 | Proc_11_0_49EF10 | Cartela | 255 | 2 | 200 |
| 0049FB21 | 782 | Proc_11_0_49EF10 | FimRodada | 0 | 2 | 3 |
| 004A14DB | 2421 | Proc_11_1_4A11E0 | Cd_Rodada | 0 | 1 | 3 |
| 004A165D | 2518 | Proc_11_1_4A11E0 | Dt_IniSorteio | 0 | 1 | 135 |
| 004A28FA | 3718 | Proc_11_2_4A1DE0 | ID_Rodada | 4 | 1 | 3 |
| 004A352E | 5270 | Proc_11_4_4A3230 | Situacao | 0 | 1 | 16 |
| 004A36B4 | 5371 | Proc_11_4_4A3230 | Data | 0 | 1 | 7 |
| 004A41DC | 6090 | Proc_11_5_4A3EE0 | ID_Rodada | 4 | 1 | 3 |
| 004A4B7D | 6707 | Proc_11_6_4A4860 | Data | 0 | 3 | 7 |
| 004A4D09 | 6806 | Proc_11_6_4A4860 | Id_Programacao | 4 | 3 | 3 |
| 004A4E97 | 6905 | Proc_11_6_4A4860 | Cd_Rodada | 4 | 3 | 3 |
| 004A6084 | 8035 | Proc_11_7_4A5D70 | Cd_Jogador | 4 | 1 | 3 |
| 004A6212 | 8134 | Proc_11_7_4A5D70 | Qt | 4 | 1 | 3 |
| 004A63A0 | 8233 | Proc_11_7_4A5D70 | Fl_VendaAntecipada | 4 | 1 | 3 |
| 004A653A | 8334 | Proc_11_7_4A5D70 | Fl_ProcessandoPreReserva | 4 | 1 | 3 |
| 004A7EAE | 9950 | Proc_11_8_4A7190 | ID_Rodada | 4 | 1 | 3 |
| 004A982E | 12581 | Proc_11_10_4A8C20 | StatusRodada | 0 | 1 | 16 |
| 004A99B0 | 12680 | Proc_11_10_4A8C20 | Fl_Interrompida | 0 | 1 | 3 |
| 004A9B3C | 12781 | Proc_11_10_4A8C20 | ID_Rodada | 4 | 1 | 3 |
| 004AA86C | 14661 | Proc_11_12_4AA570 | ID_Rodada | 4 | 1 | 3 |
| 004AB24C | 15297 | Proc_11_13_4AAF50 | ID_Rodada | 4 | 1 | 3 |
| 004ABC2C | 15933 | Proc_11_14_4AB930 | ID_Rodada | 4 | 1 | 3 |

A tabela CSV complementar preserva os aliases de procedure e a forma textual dos valores.

## 3. Comandos e parâmetros: comparação com DSX

### 3.1 sp_NovaRodada

O DSX recuperado contém a definição `dbo.sp_NovaRodada{? = CALL dbo.sp_NovaRodada( ?, ?) }` e a sequência de nomes `RETURN_VALUE`, `Dt_IniRodada`, `Dt_IniSorteio`.

O listing nativo `Proc_11_1_4A11E0` configura CommandText `sp_NovaRodada` e cria/anexa dois parâmetros: `Cd_Rodada` (adInteger, input, size 0) e `Dt_IniSorteio` (adDBTimeStamp, input, size 0). A contagem de dois parâmetros de entrada coincide, mas o primeiro nome não coincide: `Dt_IniRodada` no DSX versus `Cd_Rodada` no listing. Não se deve corrigir ou substituir nenhum dos nomes sem resolver a proveniência/versão.

### 3.2 sp_AtuInfoRodada_Config

O DSX recuperado contém `dbo.sp_AtuInfoRodada_Config{? = CALL dbo.sp_AtuInfoRodada_Config( ?) }` e a sequência textual `RETURN_VALUE`, sem nomes adicionais de parâmetro encontrados no bloco de strings recuperado.

O listing `Proc_11_6_4A4860` configura CommandText `sp_AtuInfoRodada_Config` e cria/anexa três parâmetros:
- `Data`: adDate, adParamInputOutput, size 0;
- `Id_Programacao`: adInteger, adParamInputOutput, size 4;
- `Cd_Rodada`: adInteger, adParamInputOutput, size 4.

A forma DSX mostra um placeholder de entrada, enquanto o listing cria três parâmetros InputOutput. Trata-se de uma divergência objetiva entre artefatos. Não é prova isolada de defeito: o listing pode pertencer a uma versão/implementação diferente, os metadados DSX podem estar incompletos/obsoletos, ou o objeto Command pode não ser a instância definida pelo DSX. A identidade entre os dois objetos ainda precisa ser demonstrada.

## 4. Procedência e limites

- `qryBINGO.bas`: 1.211.715 bytes, SHA-256 `ba73a5dfda2a6f65e49582a13ebafc753557aa086754116e4f383645ddc4557a`.
- `envJogoBingo.dsr`: 47.865 bytes, SHA-256 `893027ee79011d6674ee4c8089c501d878b7f8443b11f6f923840a4433e0e8a7`.
- `envJogoBingo.dsx`: 15.356 bytes, SHA-256 `0587959b2880ef7e93d983af7755fbd980b35a993e50648d4f4f213fed36fb81`.
- O `Project.vbp` recuperado lista ambos `Designer=envJogoBingo.dsr` e `Module=qryBINGO; qryBINGO.bas`, além de versão declarada 2.04.0 e metadado de ferramenta VB Decompiler build 26.6.9813.1670 (16/12/2026). Isso os coloca no mesmo pacote de projeto recuperado, mas não prova que todos os artefatos vieram da mesma compilação executável original.
- Os valores enum foram lidos estaticamente da TypeLib MSADO20 (AUD-945). Nenhum ADO/COM foi instanciado.
- Endereços repetidos no listing: 004A28FA, 004A7EAE, 004A982E, 004A99B0 e 004A9B3C aparecem sob mais de um rótulo Proc_11 devido a trechos repetidos/sobrepostos. A contagem é por VA distinto, não por associação textual de procedure.

## 5. Próximas verificações

1. Confirmar se os objetos Command de `qryBINGO.bas` são os mesmos objetos/nomes persistidos em `envJogoBingo.dsx`, ou instâncias ADO criadas separadamente.
2. Obter proveniência/hash do executável correspondente e comparar timestamps/versões dos artefatos.
3. Rastrear a execução final de cada Command e os retornos de Recordset/RecordsAffected.
4. Investigar especificamente as divergências de parâmetros `sp_NovaRodada` e `sp_AtuInfoRodada_Config`; não normalizar metadata por suposição.

Nenhum arquivo fonte externo, binário, formulário, FRX ou banco foi alterado.

## 6. Addendum — identidade do objeto Command (AUD-948)

A AUD-948 demonstra que qryBINGO.bas instancia diretamente a coclass ADODB.Command (CLSID 00000507) e valida a interface _Command15 (IID 00000508). Assim, a divergência de parâmetros entre o listing nativo e envJogoBingo.dsx não prova que os artefatos descrevem a mesma instância Command: o módulo pode construir comandos ADO independentes da definição persistida pelo designer. A ligação entre cada comando dinâmico e cada definição DSX continua sem prova.
