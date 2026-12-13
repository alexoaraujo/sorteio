# ADO 2.5 — parâmetros, tipos e herança

Base f8cfabfb0d8ea6ad3353ea518ff11aa9996f31cd. Extração estática repetida da mídia MDAC (blob 6947edcea1fb1775f866c9a7f75d5cc11fcb824e), commit 9cb863d7e44d2ba8e43fbd633c51d6799e2a0ec1: 173 registros de parâmetros e 92 TYPEDESC, 145 métodos relidos por argc/record size/oVft, sem executar DLL. Estrutura MSFT_ParameterInfo (12 bytes no final de cada registro), MSFT_FuncRecord, Name table e TYPEDESC segundo https://github.com/wine-mirror/wine/blob/wine-10.0/dlls/oleaut32/typelib.h e typelib.c. Não revalidado SHA-256 nesta nova descompressão; identidade do blob da mídia e checks estruturais conferidos. Defaults conservados brutos (offset ou encoding inline), sem afirmar decodificação de valor literal. Ponteiros em assinatura COM não equivalem automaticamente a ByRef de argumento lógico VB6.

## Resultado
145 assinaturas HRESULT, 73 retval, 38 opcionais, 21 com default, 78 parâmetros com VT_PTR explícito, 97 FIN, 76 FOUT. IDispatch* e IUnknown* inline são ponteiros de interface por natureza, não incluídos no contador VT_PTR. Tipos userdefined resolvidos pelos offsets HREFTYPE originais (i*100) e ponteiros recursivos. Tabela original expandida para 217 slots contando repetição da herança. Quatro métodos base recuperados em registros _Collection e _ADO (nomes corroborados pelo IDL online; bytes dos registros preservados). Sete slots IUnknown/IDispatch padrão não são novos métodos ADO. DISPIDs da TypeLib 2.5 prevalecem sobre Wine.

## DSX
Varredura dos dez mapas anotados (commit f8cfabfb0d8ea6ad3353ea518ff11aa9996f31cd): 142 call sites únicos FF1544104000/FF15D4114000, 32 com push imm32 compatível com DISPID de comando/recordset nos sete registros anteriores, todos pertencem ao conjunto anteriormente corroborado; nenhum candidato dos 23 pendentes. Filtro limitado, não prova ausência de uso indireto/late bound por nome, outro helper, alias ou código fora dos mapas. Manter 11/34 comandos corroborados, não alterar cobertura.

## Validação
5 novas asserções de metadados, 10 checks estáticos; sem execução VB6, SQL, COM ou PE. Probes x86 pendentes de compilação e execução. Não certificar equivalência. Originais preservados.
