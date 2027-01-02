# AUD-976 — qryExcluirJogadorPreVenda: execução do SQL por Connection.Execute em ProcessaPreReserva

Data: 2027-01-02
Branch de trabalho: reconstruction/vb6-source-parser-20261230
PE SHA-256: 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3
DSX SHA-1: cb29b8f2043ce0500117d80394c4c1df02243f5a.

## 1. Correspondência DSX/SQL

O DSX qryExcluirJogadorPreVenda (CommDispId 0x513) contém SQL Text:

DELETE FROM PreVenda WHERE Cd_PreVenda = 0

Não possui parâmetros, Recordset ou Recordset descriptor (recordset_id=FFFFFFFF). O xref do designer não tem callsite CommDispId corroborado e o scan de push imediato retorna zero.

## 2. Execução nativa em ProcessaPreReserva

O listing Ghidra externo D:\Ghidra_Loto\Nova pasta\frmSorteioRandomico.frm mostra a rotina ProcessaPreReserva (entry 004BE3DE) com duas fases de processamento de pré-reserva:

1. consulta PreReserva por Dt_Sorteio, abre o Recordset em 004BE519, percorre os registros, chama o binder de compra 004A5D70 em 004BE95A, avança em 004BE9A7 e fecha o Recordset em 004BEA09;
2. consulta PreVenda com Cd_PreVenda = 0 (004BEB24/004BEBD4), abre o Recordset em 004BED17, percorre os jogadores/cartelas, chama o binder de compra 004A5D70 em 004BF158, avança em 004BF1A5 e, após o loop, executa a limpeza abaixo.

A limpeza é explícita no listing:

- 004BF256: push 00421208, string UTF-16 Delete From PreVenda Where Cd_PreVenda = 0.
- 004BF26A: call [edx+0x40] no receiver var_D8.

O objeto receptor é criado/recuperado em 004BF201–004BF227 no global 004DC0A8, via __vbaNew2 com descriptor 00419654. Os bytes em 00419644 decodificam CLSID {00000514-0000-0010-8000-00AA006D2EA4} (ADODB.Connection). A interface Connection15 é IID {00000515-0000-0010-8000-00AA006D2EA4}; slot +0x40 é Execute no crosswalk ADO COM_VTABLE_SLOTS.md.

Portanto, o SQL do DSX é executado por um caminho manual ADODB.Connection.Execute, não por invocação do Command designer 0x513. A diferença de caixa é irrelevante; tabela, coluna, predicado e literal são idênticos.

## 3. Chamador/timer e contexto

tmrSorteio_Timer testa o resultado em 004B959A; em 004B95BB chama o método do form no slot +0x768, resolvido pelo MethodLinks runtime como ProcessaPreReserva. O delete acontece depois do loop de processamento de PreVenda, não dentro do corpo do binder de compra. O binder 004A5D70 e o CommandText sp_EfetivaCompraCartelas são uma operação separada.

O listing também mostra Recordset.Close em 004BF2E3 usando receiver var_24. Não presumir identidade entre var_24, var_D8 (Connection) e var_100 (Recordset da consulta anterior); a auditoria preserva esses receivers distintos.

## 4. Classificação corrigida

- qryExcluirJogadorPreVenda deixa a classe no_direct_reference e passa a manual_connection_execute_exact_sql_match.
- Não promover a designer_command_invocation_confirmed: nenhum callsite nativo do CommDispId 0x513 foi encontrado.
- O SQL literal é executado depois da rotina de compra da pré-venda. O objetivo provável é limpeza dos registros Cd_PreVenda=0, mas a regra do banco e a semântica de negócio não foram validadas.
- O predicado não é parametrizado e pode afetar todas as linhas com Cd_PreVenda=0; não executar nem supor cardinalidade sem schema/dados autorizados.

## 5. Limitações

Evidência estática do PE/listing. Não houve conexão com banco, execução SQL, execução da aplicação, nem inspeção do schema. O CLSID e vtable slot identificam o objeto ADO; não provam a configuração/provider real nem resultado de execução. O listing Ghidra é evidência de disassembly, não fonte VB6 original.
