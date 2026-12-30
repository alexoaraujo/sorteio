# AUD-654 — Correlação do call site Proc_0049EF10 com o binder ADO sp_SORTEIO (2026-12-30)

## Objetivo

Resolver a dependência `Proc_0049EF10` observada no frame de sorteio AUD-648, correlacionando-a com o inventário ADO e com o contrato `sp_SORTEIO` já validado estruturalmente em AUD-640.

## Evidências

1. `Sorteio/decompile/Sorteio.bas`, blob `633dd994a7db6d281533b3d517be53262a5ba8e3`, linha 22384, dentro de `Proc_15_38_4D0750`:
   - `loc_004D13CF: Proc_0049EF10(var_F0, Me, __vbaUI1I2(...))`
2. `python_qt/ado_inventory.py` registra `ADOCommandSpec("sp_SORTEIO", 4, "0x0049EF10", SP_SORTEIO_PARAMETERS, ...)`.
3. AUD-640 documenta e testa offline o contrato de parâmetros ADO/SqlCommand desconectado:
   - Inputs: `@Id_Rodada` Int, `@BolaSorteada` TinyInt, `@Cancelar` Int.
   - Outputs: `@Cd_Jogada` Int, `@Qt_JogadoresParaBater` Int, `@Cartela` VarChar(255), `@FimRodada` SmallInt.
   - Também documenta direções, valores de teste e mapeamento de saída.
4. AUD-365 é referenciado pelo inventário como fonte histórica do rastreamento de parâmetros e copyback.

## Conclusão

A correspondência do endereço `0x0049EF10` entre o call site VB6 e o inventário ADO permite correlacionar `Proc_0049EF10` ao binder `sp_SORTEIO` com alta confiança. Portanto, a dependência não deve permanecer descrita como totalmente sem definição: seu contrato ADO é conhecido e já possui teste estrutural offline.

## Limites

- Os argumentos concretos passados pelo frame de sorteio não podem ser totalmente reconstruídos apenas pela expressão decompilada exibida no call site.
- A associação não prova que o sorteio efetivamente tenha sido persistido em uma execução real, nem valida o banco/provider.
- AUD-640 testou um `SqlCommand` desconectado e valores de saída simulados; não executou `sp_SORTEIO` nem abriu conexão.
- Não se deve inferir que o helper de frame tenha o mesmo contrato completo de um método VB6 original sem resolver o wrapper e o copyback.
- Não há autorização para chamar a procedure ou alterar o adapter.

## Impacto

Manter o contrato ADO/SQL C# e Python já inventariado, sem duplicar o comando ou inventar outro contrato. Atualizar a rastreabilidade do frame para apontar a correlação e conservar a lacuna sobre valores concretos, wrapper e comportamento dinâmico.

## Segurança

Nenhum SQL executado; nenhum banco/conexão acessado; nenhum executável/DLL/OCX/ActiveX/typelib carregado; nenhuma chave Registry alterada; nenhum build ou teste dinâmico alegado nesta auditoria.
