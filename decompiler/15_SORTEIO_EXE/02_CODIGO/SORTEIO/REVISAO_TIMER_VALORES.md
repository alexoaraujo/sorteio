# Revisão — argumentos de _Timer.Enabled.put

Base da análise: 1cac374ad19357fca13c1aa3c4f3a025f49fe2c7. Listing original frmSorteioRandomico.frm blob 325dc3fa76db877deacc3b7f3f4dc51d362e2840, lido em base64 e decodificado sem alterar bytes. Varredura de CALL [reg+0000005Ch] seguido em 18 linhas pelo push 0042050C e __vbaHresultCheckObj; nas 15 linhas anteriores, accessor +2FC/+308/+30C/+314, __vbaObjSet e push imediato 0 ou FFFFFFFF. Todas as 21 correspondências têm esse padrão; 15 anteriores e seis adicionais. O CSV conserva endereço do argumento, getter, ObjSet, IID, HRESULT e linha 1-based do listing. Não é uma prova de CFG completo ou cobertura de todos os métodos COM.

- tmrHora: 2 False, 1 True.
- tmrRelogio: 1 False, 1 True.
- tmrIniSorteio: 3 False, 5 True.
- tmrSorteio: 6 False, 2 True.
- Total: 12 False, 9 True. Nove procedimentos. 004D0A2D continua candidato de offset, excluído.
- Seis novas chamadas: 004B08E6, 004B735F, 004B73E1, 004B7463, 004D07DC, 004D1789.

## Limites de fluxo
A ordem é crescente por VA, não um trace. tmrSorteio_Timer testa contador +9C >=90 e +6C; tmrIniSorteio_Timer desabilita +308 antes de testar +36, e tem múltiplos ramos de reativação. Não impor sequência linear de cinco setters; recuperação de predicados completa fica pendente. Form_Unload contém três setters False, sem prova de execução incondicional em todos os caminhos. SortearBola tem False e True em endereços distintos; não presumir reativação em exceção. Nenhuma chamada real a controles.

## Extender / IIDs
Sem runtime VB6 correspondente disponível nesta revisão. Não converter 8001000D/80011000 em nomes confirmados. Mantêm-se 54+4 pares pendentes e IIDs 004196DC/00422B7C sem resolução; nenhuma nova extração TYPEDESC ou cadeia COM. A análise prosseguiu com o fallback do marcador.

## Integração e rastreabilidade
[CSV](../../03_CONTRATOS/TIMER_ENABLED_VALORES.csv), [módulo de contrato](basTimerValoresRecuperados.bas), [suíte declarativa](../../06_EQUIVALENCIA/basEquivTimerValores.bas). 21 verificações de receptor/valor e duas negativas; não foram executadas em VB6. Preservam-se classificação, fonte de negócio e 142 VAs. Evidências anteriores (linhas originais do manifesto):

```csv
"SORTEIO","004B0730","CancelarRodada","parcial","02_CODIGO/SORTEIO/REVISAO_CICLO_METADADOS.md","02_CODIGO/SORTEIO/basCicloRodadaRecuperado.bas"
"SORTEIO","004B6F90","Form_Unload","parcial","02_CODIGO/SORTEIO/REVISAO_AGENDA_CONSULTAS.md","02_CODIGO/SORTEIO/basAgendaEstadoRecuperado.bas"
"SORTEIO","004B7730","tmrRelogio_Timer","adaptador_caminho_normal","02_CODIGO/FORMULARIOS_AUX/REVISAO_CONTROLINFO_COMPLETO.md","02_CODIGO/SORTEIO/basEventosSorteioRecuperados.bas"
"SORTEIO","004B7C50","tmrHora_Timer","parcial","02_CODIGO/FORMULARIOS_AUX/REVISAO_CONTROLINFO_COMPLETO.md","02_CODIGO/SORTEIO/basEstadoFormularioRecuperado.bas"
"SORTEIO","004B8C80","tmrIniSorteio_Timer","parcial","02_CODIGO/FORMULARIOS_AUX/REVISAO_CONTROLINFO_COMPLETO.md","02_CODIGO/SORTEIO/basEventosSorteioRecuperados.bas"
"SORTEIO","004B9E10","tmrSorteio_Timer","parcial","02_CODIGO/FORMULARIOS_AUX/REVISAO_CONTROLINFO_COMPLETO.md","02_CODIGO/SORTEIO/basEventosSorteioRecuperados.bas"
"SORTEIO","004BA3C0","IniciaRodada","parcial","02_CODIGO/FORMULARIOS_AUX/REVISAO_TDB_INPUTS_EXTENDER.md","02_CODIGO/SORTEIO/basEstadoFormularioRecuperado.bas"
"SORTEIO","004D0750","SortearBola","parcial","02_CODIGO/FORMULARIOS_AUX/REVISAO_TDB_INPUTS_EXTENDER.md","02_CODIGO/SORTEIO/basSequenciaSorteioRecuperada.bas"
"SORTEIO","004D1D50","FinalizarRodada","parcial","02_CODIGO/FORMULARIOS_AUX/REVISAO_CONTROLINFO_COMPLETO.md","02_CODIGO/SORTEIO/basFinalizaRodadaClienteRecuperado.bas"
```
