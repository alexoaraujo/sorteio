# Revisão TDBDate/Time/Number, Habilitar e extender

Base 49372ceec5eb6d661ee8096fe572e6a4de2db94d. Ver marcadores de blob em 03_CONTRATOS/TDB_INPUT_EXTRACAO_RESUMO.json. Três OCXs lidos diretamente, estrutura MSFT e tabela de segmentos; 131 TypeInfos, 999 registros de membro (incluem enums e interfaces auxiliares), 331 funções das três interfaces principais. TDB_INPUT_TYPEINFOS.csv e TDB_INPUT_MEMBROS.csv preservam offsets, IIDs, tipos/flags brutos, bytes e campos de função, sem afirmar interpretação completa de todos os TYPEDESC. Nomes e IDs dos registros extraídos conforme tabela de nomes/memids. Sem ativar ActiveX.

## Contratos principais

| Interface | IID | DISPID | Get / Put offsets | Registros MSFT |
|---|---|---|---|---|
| ITDBDate | A49CE0E2-C0F9-11D2-B0EA-00A024695830 | Value 0 | 1D0/1D4 | A668/A694 |
| ITDBTime | 66A5AC42-25A9-11D2-9BBF-00A024695830 | Value 0 | 1A8/1AC | 81AC/81D8 |
| ITDBNumber | 49CBFCC1-1337-11D2-9BBF-00A024695830 | Value 0 | 188/18C | 7DEC/7E18 |
| ITDBNumber | mesmo | Text 44h | 180/184 | 7D9C/7DC8 |

Value setter raw type 800C000C (VT_VARIANT), paramflags 1; getter retval flags A, descriptor indireto (não confundir retorno HRESULT com Variant). Text put raw 80080008 BSTR; ITDBDate ID 44h MinDate, ITDBTime ID 44h SelLength. Primeiro par 00494E79: dois pushes zero 00494E56/58, accessor +39C txtDt_Inicio 00494E63, __vbaLateIdCallLd 00494E79, concatena Variant 00494E8E. Identidade Value corroborada; flags Invoke efetivas dependem do helper.

ISSCommand TypeInfo relativo 157Ch, data1 DAC h aponta ISSButtonBase (impl_count 1), Caption FFFFFDFA, Get/Put 138h/13Ch, registros 9CA4/9CE0; chamadas 00496C92/00497207. ctrlCartela15 IID 0D7A3EF8-674C-48E1-92BC-B3656FEFDD0E: Inicializa 60030009 (record 964h, argc 6), NumerosCartela 6003000D (A3Ch, argc 3). ctrlPainel IID 2490DFF7-10CB-4411-8094-7A394BAE4669: Bola 60030005 (794h, argc 2). Novas leituras diretas dos dois OCXs próprios e Sheridan; preservados parâmetros brutos nos catálogos prévios. 59 novos nomes candidatos: 16 Date.Value, 16 Time.Value, 20 Number.Value, 2 Number.Text, 2 Caption, 3 próprios. 94/152 nomeados, 58 sem nome único. COM_LATEID_CORRELACAO_V2.csv mantém todas as colunas da revisão anterior e acrescenta interface, membro, base, registros e invkind candidatos. Nomes não certificam ABI ou execução.

## 0049E0A0 Habilitar
Nome do handler em 0049EA04; arg_C Word ByRef, ret 8 (Me + argumento). 22 atribuições identificadas e ordenadas no CSV HABILITAR_0049E0A0.csv. Primeiras quatro (txtDataInicio, txtHoraInicio, txtDataFim, txtHoraFim) leem Word, NOT cx e armazenam VT_BOOL 000B; demais 18 colocam ponteiro arg_C em VARIANT VT_BYREF|VT_BOOL 400B (0049E2D3/6/9 a 0049E99C/9F). O modelo anterior ContratoHabilitar preservava apenas valores; novo helper HabilitarTipoArgumento registra tipo nativo, não simula mutação por alias. Handler em 0049EA28 chama VBGuard, códigos 3 raise, 4 Resume(-2), 5 Resume(-1) (0049EBE3/F4). Não executar controles.

## 004BBFC0 e 8001000D
IniciaRodada: 004BBF5D valor FFFFFFFF, 004BBF67 VT_BOOL, 004BBFA0 push ID 8001000D, 004BBFAE accessor cboProgramacao +3A0, 004BBFC0 __vbaLateIdSt. 54 ocorrências, todas St; não aparece com esse ID nas interfaces TDB principais. O contexto e Habilitar sustentam Enabled como hipótese forte, mas _VBControlExtender.Enabled público é 8001300D, outro identificador (https://gist.github.com/wqweto/2ed92644768663e3e218333747d4ae1a). Tentativa de obter Sorteio/msvbvm60.dll retornou 404; sem runtime local ou prova de alias interno. Não nomear como fato; não interpretar como HRESULT. ContratoComboIniciaRodada retorna somente os dados observados.

80011000: quatro __vbaLateIdCall sem argumentos explícitos (push 0 seguido de ID), 00495258 txtVl_Cartela, 0049ABA2 txtQt_BolaMaxima, 00496F32 txtVl_Cartela, 004972D4 txtDataInicio. Contextos de validação/seleção sugerem SetFocus, sem ID exato verificado. Permanecem pendentes junto com 54 setters. Próximo: mapear ID interno em runtime licenciado/versão correspondente, ou trace IDispatch controlado, sem executar produção.

## Integração
39 novas verificações previstas: nomes por receptor, tipos de argumento e ordem de 22 chamadas Habilitar, valores sintéticos, contrato 004BBFC0, limites e ausência de resolução indevida. Manifesto mantém classificações (142 VAs, 132 abordadas); fontes de negócio existentes preservadas. Nenhuma compilação VB6, execução PE, COM, SQL, ou equivalência certificada.

## Evidências anteriores preservadas
- 004BA3C0: 02_CODIGO/FORMULARIOS_AUX/REVISAO_CONTROLINFO_COMPLETO.md
- 004BCDF0: 02_CODIGO/SORTEIO/REVISAO_EVENTOS_VISUAIS_BINDERS.md
- 004D0750: 02_CODIGO/SORTEIO/PROCEDIMENTOS_RECONSTRUCAO.md
- 004D38A0: 02_CODIGO/SORTEIO/REVISAO_EVENTOS_VISUAIS_BINDERS.md
- 00494DD0: 02_CODIGO/FORMULARIOS_AUX/REVISAO_CONTROLINFO_COMPLETO.md
- 00496850: 02_CODIGO/PROGRAMACAO/REVISAO_PROGRAMACAO_AUXILIARES.md
- 0049A830: 02_CODIGO/PROGRAMACAO/REVISAO_PROGRAMACAO_AUXILIARES.md
- 0049E0A0: 02_CODIGO/PROGRAMACAO/REVISAO_PROGRAMACAO_AUXILIARES.md
