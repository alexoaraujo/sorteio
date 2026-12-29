# AUD-383 — Chamada ADO sp_AtuTempoRodada no fluxo de início

**Data:** 2026-12-29  
**Branch:** docs/aud-242-form-descriptor-20261228  
**Fontes:** `original/Loto/Decompiler/Sorteio/frmSorteioRandomico.frm`, `original/Loto/Decompiler/Sorteio/qryBINGO.bas`  
**Caller:** `tmrIniSorteio_Timer`, VA `0x004B8C80`  
**Callee:** `Proc_11_14_4AB930`, VA `0x004AB930`  
**Método:** análise estática do fonte desassemblado.

## 1. Callsite no timer

Em `frmSorteioRandomico.frm`:

- `0x004B9ADD–0x004B9AE3`: calcula `EDX = arg_8 + 0x70` e passa esse endereço à rotina `0x004AB930`.
- `0x004AB930` está rotulada no fonte como `Proc_11_14_4AB930` em `qryBINGO.bas`.
- O argumento é ponteiro para o membro `ID_Rodada` do formulário, já correlacionado em AUD-365 e no mapa de estado.
- A chamada ocorre no fluxo de `tmrIniSorteio_Timer`, depois do cálculo de proximidade temporal e da chamada `rtcDateAdd` com 30 segundos.

## 2. Preparação do comando em 0x004AB930

A sequência observada em `qryBINGO.bas`:

- `0x004AB98B–0x004AB9A1`: verifica se o objeto em `[0x004DC138+0x74]` corresponde ao tipo esperado por `__vbaObjIs`; o ramo alternativo começa em `0x004ABE0C`.
- `0x004AB9AE–0x004AB9D8`: cria/atribui referências de objeto associadas a esse contexto.
- `0x004ABB1D`: carrega a string literal `sp_AtuTempoRodada`.
- `0x004ABB22–0x004ABB33`: chama slot `+0x30` no objeto local `var_D0`, após empilhar o objeto como `this` e o texto do comando.
- O inventário ADO versionado em `python_qt/ado_inventory.py` registra para esse binder `CommandType=4` (`adCmdStoredProc`) e um único parâmetro `ID_Rodada`, `adInteger`, `Input`, tamanho 4. Isso reconcilia os valores constantes `3, 1, 4` passados ao slot `+0x48`: `adInteger`, `adParamInput` e tamanho 4, respectivamente.
- `0x004ABB79–0x004ABBD0`: obtém um valor de um objeto e guarda o resultado em `var_C4`.
- `0x004ABC12–0x004ABC2C`: prepara e chama slot `+0x48` no objeto `var_D0`, passando a string `ID_Rodada` e os valores constantes `3`, `1`, `4` em posições de argumento observáveis.
- `0x004ABD85–0x004ABD97`: chama slot `+0x44` no objeto `var_D0`, com estruturas Variant opcionais e o objeto `var_D4`.
- O caminho alternativo `0x004ABE0C` também prepara um comando com o mesmo nome `sp_AtuTempoRodada` e parâmetro `ID_Rodada`, usando uma cadeia de objetos diferente.

## 3. Conclusões permitidas

1. O timer de início passa o endereço do membro `ID_Rodada` para uma rotina de acesso ADO em `qryBINGO.bas`.
2. A rotina contém o literal `sp_AtuTempoRodada` e configura um objeto COM com esse texto.
3. O nome de parâmetro `ID_Rodada` é passado ao slot `+0x48`, acompanhado dos valores constantes 3, 1 e 4; o inventário ADO confirma que representam `adInteger`, `adParamInput` e tamanho 4.
4. O fluxo chama ainda o slot `+0x44` do objeto configurado.
5. Há caminhos distintos conforme o teste de tipo do objeto em `[0x004DC138+0x74]`.

## 4. Limites

Sem IID/typelib/interface contratual, não atribuir nomes formais aos slots `+0x30`, `+0x48` e `+0x44`. A semântica dos constantes 3/1/4 está corroborada pelo inventário ADO `python_qt/ado_inventory.py`, que registra CommandType=4 e o parâmetro único ID_Rodada/adInteger/Input/size=4. O relatório não infere o corpo SQL da procedure nem seus efeitos transacionais. Também não prova que a operação tenha sido executada com sucesso em ambiente real.

A próxima etapa é localizar a definição SQL da procedure e recuperar o contrato ADO por evidência independente (typelib/IID ou documentação de interface já disponível), mantendo o schema dbBINGO como fonte de verdade. Até lá, C# e Python não devem chamar uma procedure com assinatura inventada.

## 5. Segurança

Somente leitura estática do fonte desassemblado. Nenhum binário foi executado/carregado; nenhum OCX foi registrado; nenhuma conexão de banco, chamada de procedure ou DML foi realizada; `main` não foi alterada.
