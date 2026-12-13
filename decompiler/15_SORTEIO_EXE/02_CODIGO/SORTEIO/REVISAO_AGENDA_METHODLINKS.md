# Agenda e MethodLinkTable — revisão estática

Base f50ef735f90bc37def26cb4cc9bfb07da4b20836. PE blob 5019e05de395fb5f3878bb2cc6ec959b7fc03f49; listing 325dc3fa76db877deacc3b7f3f4dc51d362e2840. Leitura ObjectInfo+60h (count), +68h (table), 10 objetos de GUI_DEFAULT_IIDS.csv. 122 links: 104 E9, 18 padrão 81 44 24 04 imm32 B9 imm32 FF E1. O thunk soma offset ao primeiro argumento na pilha, carrega destino em ECX e salta. IAT por ordinal, nomes corroborados por https://www.dllview.com/detail/25759/msvbvm60dll/: GetMem2/PutMem2 300/306 (004010E4/00401118); GetMem4/PutMem4 301/307 (004010EC/00401124); GetMem8/PutMem8 302/308 (00401100/00401128). 14 acessos de 2 bytes, 2 de 4, 2 de 8. Seis antigos: três pares +34/+36/+38 do formulário principal. Não inferir tipo lógico apenas pela largura. Base de slot 6F8+4*i ancorada nos dois formulários anteriores; demais candidata. [Inventário](../../03_CONTRATOS/FORM_METHODLINKS_V2.csv).

## Contratos
- ProxSorteio +7C0: RET 8 004D64BC, output Word arg_C 004D64A7, var_24 produzido por rtcTrimVar/VarCmpEq/rtcImmediateIf/BoolVar 004D6173..6216. sp_AtuInfoRodada_Config 004D5F47 recebe Date local, +60 e +66; copybacks +44/+64/+5C em 004D5F62/7C/90. rsAcompProgramacao 004D5F9A. CStr(Date) depende do locale. 004BABC7/004BABD6: arg_C=0 chama ProxSorteio, saída zero -> 004BABD8; arg_C não zero pula chamada. Saída antecipada não zera retorno IniciaRodada.
- VerHorarioSorteio +7C4: RET 4 004D6D94. Dt_Servidor 004D651B, ProxSorteio 004D6536, NOT output + DateDiff("n") comparação com 20 (004D65CE), VarOr 004D65D9, BoolVarNull; zero em 004D6610 salta a legenda. Não zero chama +730 004D6626, nova data servidor, DateDiff 004D66C1, VarTstGt 004D66E6; não zero segue SQL UPDATE Rodada_Config SET Dt_ProxTurno 004D67FA, fSQL 004D67D1. 004D6B09 chama 004A3230 com Word 5 e endereço +44. Modelo usa resultados brutos; nenhuma prova nova da ordem semântica dos helpers.
- ProximaProgramacao +7C8: RET 4 004D7AAA. Date global 004DC284, binder 004D6E29, rsAcompProgramacao 004D6E54, EOF 004D6F18/62. Sem EOF: +66 004D72FD, +60 004D7482, +44 004D74F3 pelo texto do combo; EOF zera +66/+60/+44 004D776C/7C/A4; +5C/+64 preservados no recorte. Ver REVISAO_AGENDA_CONSULTAS.md.
- LimpaTela +764 RET 4 004BE0E8; 004B550E e 004BAB8C. VerValoresVenda +76C RET 4 004C1213; Vl_Cartela, Vl_Linha, Vl_Bingo, Vl_Acumulado, Vl_SuperBingo, Qt_BolaMaxima, CartelaInicial/Final/QtCartelas/QtJogadores; 004B4CCA, 004BC3FA, 004CD719, 004D5C12. Corpos UI/COM ainda parciais.
- [16 arestas diretas](../../03_CONTRATOS/FORM_AGENDA_CALLS.csv), não traces; callbacks/erro/reentrância não modelados.

## Cobertura
[18 arquivos](../../00_INVENTARIO/COBERTURA_ARQUIVOS.csv): 142 VAs agrupadas por atribuição lógica; 21 exports qryBINGO repartidos em ADO=16, Main=1, Rotinas=4. Cobertura=(total-rastreado)/total; código parcial/adaptador=(parcial+adaptador)/total; certificado=0; N/A sem denominador. Não mede linhas ou equivalência. Recursos/OCX/T-SQL sem denominador comparável.

## Testes
45 verificações previstas, sem execução. 18 acessos + negativo, 16 chamadas + negativo, nove predicados. Runtime e 58 aliases pendentes. Preservados originais e classificações.
