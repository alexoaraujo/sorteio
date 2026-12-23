# Fase de equivalencia — bancada VB6 isolada

## Escopo e execucao

Este projeto e uma bancada de regressao dos recortes recuperados, nao o projeto Sorteio original e nao um oraculo do binario. Abra `SorteioEquivalencia.vbp` em VB6 SP6 licenciado numa VM Windows de 32 bits ou ambiente Windows compativel, sem acesso a banco, rede de producao, credenciais ou OCXs do sistema. Use uma copia descartavel do checkout completo de `15_SORTEIO_EXE`, mantendo os caminhos relativos. Nao abra o VBP original para este teste.

1. Confira os blobs de fontes em VALIDACAO_MODULOS.json e os sete testes originais em MANIFESTO_TESTES.json. Se o checkout alterar fins de linha, compare os blobs do Git (git ls-tree), nao os hashes dos arquivos normalizados.
2. Abra o VBP. Se houver referencia padrao do runtime ausente, registre a mensagem e a versao/locale do ambiente; nao adicione ADO, Sheridan, drivers ou referencias de producao para contornar.
3. Compile com File > Make SorteioEquivalencia.exe. Registre erros de compilacao e nao use um EXE antigo. O projeto tem somente 20 modulos BAS (18 recortes e 2 da bancada) e uma classe mock.
4. Remova qualquer equivalencia.log anterior na pasta de teste; execute somente o novo SorteioEquivalencia.exe. O Sub Main cria equivalencia.log ao lado do executavel. Nao execute Sorteio.exe original neste passo.
5. Confira 242 linhas PASS, zero FAIL/ERROR/COUNT_MISMATCH, TOTAL=242, FAILURES=0 e RESULT=PASS, com as contagens de MANIFESTO_TESTES.json. Log incompleto ou ausente nao e aprovacao. Repita em pt-BR e en-US, registrando separadores e versao do runtime. Preserve erros e divergencias, nao ajuste expectativas para forcar sucesso.

Debug.Assert pode ser removido da compilacao; por isso 178 instrucoes anteriores foram convertidas em chamadas explicitas de Verificar, mantendo as expressoes e os testes originais. Foram adicionadas 14 verificacoes sobre estado e timer com mock. Existem 192 sites estaticos, mas 242 avaliacoes previstas (duas assercoes executadas 26 vezes no laco de catalogo).

A classe clsControleMock registra Enabled=False, Text=..., Enabled=True. O caso com falha injetada em Text verifica o estado parcial do adaptador (relogio avancado, timer desabilitado, erro propagado). Isso expoe uma lacuna do handler recuperado, nao comprova que o original se comporte assim. O runner usa contagem por suite e registra erros; uma falha interrompe apenas a suite corrente. Nenhum objeto ADODB e instanciado.

## Comparacao aritmetica executada nesta revisao

VALIDACAO_MODELO_CURRENCY.json: 56 pares de DWORD da matriz de fluxo recompostos em binary64, sem divergencia em relacao aos fatores catalogados; oito rotinas, oito entradas por rotina, 64 vetores, 320 comparacoes de campos, nenhuma divergencia. A comparacao foi entre um interpretador restrito das atribuicoes do modulo VB6 e um modelo independente da matriz de fluxo, ambos com fatores decimais exatos, escala Currency 10000 e arredondamento meio-par. Nao foi execucao VB6/x87. Quatorze vetores contêm pontos medios em pelo menos uma etapa do modelo e exigem confronto com __vbaR8Cy/__vbaFpCy, inclusive sinais negativos. Os quatro caminhos garantidos sao comparados apenas nos tres campos persistidos. Os demais campos zerados do modelo nao representam escrita nativa. Produtos intermediarios nao lidos e efeitos de overflow/handler ainda exigem verificacao. Entradas sao sinteticas; nao se trata de validacao financeira operacional.

## Gates de equivalencia

| Gate | Estado nesta revisao | Criterio de aceitacao |
|---|---|---|
| G0 Inventario | concluido para 94 entradas prioritarias | VA, evidencia, fonte e status |
| G1 Bancada | estrutura conferida | referencias presentes, suites e contagens verificadas |
| G2 Compilacao VB6 | pendente | compilacao limpa em ambiente identificado |
| G3 Regressao dos recortes | pendente VB6 | log completo, casos de erro, locale, arredondamento |
| G4 Diferencial nativo | pendente | mesmos dados sinteticos, retornos, ByRef, sequencia COM, erros e efeitos observaveis no original isolado |
| G5 Integracao | pendente | equivalencia dos fluxos completos em ambiente de teste e persistencia transacional demonstrada |

Nao promover os estados do manifesto de 94 entradas por aprovacao de um recorte. O diferencial exige oraculo independente (PE original isolado), nao apenas teste do proprio modelo.

Prioridade seguinte: copybacks de sp_SORTEIO (0049EF10) e sp_AtuInfoRodada_Config (004A4860), Variant de retorno de 004A5D70, injecao de falhas e despacho VBGuard 3/4/5; mocks de ADO com identidade/ordem/tipos e sem conexao. Depois resolver os seis contratos de slot, parametros DSX e interfaces Sheridan, e completar Form_Load, programacao, IniciaRodada e FinalizarRodada. Os corpos T-SQL ausentes continuam bloqueadores de equivalencia de persistencia.

## Evidencias

- MANIFESTO_TESTES.json: fontes originais, sites e contagens.
- VALIDACAO_MODULOS.json: 18 blobs selecionados, 99 declaracoes publicas sem duplicatas, nenhuma ocorrencia de padroes de criacao externa pesquisados (checagem lexical limitada).
- VALIDACAO_HARNESS.json: 20 modulos, uma classe, 192 IDs unicos, oito wrappers e contagens conferidos.
- VALIDACAO_MODELO_CURRENCY.json: comparacao decimal executada, dados e resultados.

Nenhuma compilacao VB6, execucao do PE original, conexao SQL ou teste COM real foi realizada nesta revisao. Projeto original, exports, binarios e manifesto de cobertura permanecem inalterados.


## Atualização — 142 entradas, ADO e fluxo

A configuração atual substitui as contagens históricas deste documento: 25 módulos BAS, cinco classes, 11 suítes, 232 sites e 282 avaliações previstas. Na etapa 5, exigir 282 PASS, TOTAL=282, FAILURES=0, RESULT=PASS e ausência de FAIL/ERROR/COUNT_MISMATCH. Conferir os blobs de todas as referências em VALIDACAO_HARNESS_ADO_FLUXO.json (VALIDACAO_MODULOS.json e VALIDACAO_HARNESS.json são registros históricos da bancada inicial). Os novos mocks não executam SQL e não possuem Recordset/provider. [Revisão completa](REVISAO_ADO_VBGUARD_DSX_142.md). Nenhuma compilação ou execução VB6 feita.


## Atualização — Recordset e runtime

As contagens anteriores são históricas. Configuração atual: 29 módulos BAS, oito classes, 14 suítes, 260 sites, 314 avaliações previstas. Exigir log completo com 314 PASS, TOTAL=314, FAILURES=0 e RESULT=PASS, sem FAIL/ERROR/COUNT_MISMATCH. Conferir os blobs em VALIDACAO_HARNESS_RECORDSET.json. Três mocks novos simulam apenas fixtures, sem provider ou SQL; Parameters e Fields usam índice numérico zero. Probes de linguagem não executam o PE original. [Relatório](REVISAO_RUNTIME_RECORDSET_DSX.md). Compilação e execução VB6 continuam pendentes.


## Atualização — formulários auxiliares

Configuração atual substitui as contagens históricas: 33 BAS, oito classes, 15 suítes, 288 pontos de verificação e 342 avaliações previstas. Exigir 342 PASS, TOTAL=342, FAILURES=0, RESULT=PASS e ausência de FAIL/ERROR/COUNT_MISMATCH. Conferir referências e hashes em VALIDACAO_FORMULARIOS_AUX.json. basEquivFormulariosAux.bas contém 28 novos casos de estado e contratos, sem SQL, OCX ou produção; inclui virada de dia em DateAdd, conversões ByRef e overflow parcial, além de metadados. Não executado nem compilado. [Relatório](../02_CODIGO/FORMULARIOS_AUX/REVISAO_FORMULARIOS_AUX.md).


## Revisão — formulários visuais e diagnóstico VBGuard

Cinco recortes adicionais (00485D00, 00489790, 00489A70, 004D9580, 004D96F0) com evidências dos listings; 84 parciais, 20 adaptadores, cinco sem corpo, 13 contratos, 20 rastreados. Bancada: 35 BAS, oito classes, 16 suítes, 304 sites e 358 avaliações previstas. Nenhuma compilação ou execução VB6/PE; sem certificação. A suíte usa fixtures, não WinAPI ou COM. Delimitadores nativos de 004D96F0 e getters ainda pendentes. Exigir 358 PASS, TOTAL=358, FAILURES=0, RESULT=PASS e ausência de FAIL/ERROR/COUNT_MISMATCH. [Validação estática incremental](VALIDACAO_VISUAIS_DIAGNOSTICO.json). [Relatório](../02_CODIGO/FORMULARIOS_AUX/REVISAO_VISUAIS_DIAGNOSTICO.md).


## Revisão — basRotinasBingo e delimitadores VBGuard

Quatro entradas abordadas (00485DD0, 00486EA0, 004872C0, 00487650), mais complemento de 004D96F0. Manifesto 142: 88 parciais, 20 adaptadores, cinco sem corpo, 13 contratos, 16 rastreados (126 abordados). Bancada: 37 BAS, oito classes, 17 suítes, 327 sites, 381 avaliações previstas. Tabela de saltos e 14 BSTR confirmados diretamente no PE; sem compilação, execução VB6 ou certificação. Recortes offline sem registro, credenciais operacionais, SQL ou COM real. Exigir 381 PASS, TOTAL=381, FAILURES=0, RESULT=PASS e ausência de FAIL/ERROR/COUNT_MISMATCH. [Validação incremental](VALIDACAO_ROTINAS_BINGO.json). [Relatório](../02_CODIGO/ROTINAS/REVISAO_ROTINAS_BINGO.md).


## Revisão — frmVBGuard

Seis entradas abordadas: 004D9B60, 004DA2B0, 004DA760, 004DA8A0, 004DA960, 004DA9F0. Cinco recortes parciais e um contrato COM. Manifesto 142: 93 parciais, 20 adaptadores, cinco sem corpo, 14 contratos, dez rastreados (132 abordados). Bancada: 39 BAS, oito classes, 18 suítes, 350 sites e 404 avaliações previstas. 16 BSTRs e 11 recortes de bytes conferidos diretamente no PE. Nenhuma compilação, execução VB6/PE, envio MAPI, impressão, escrita em arquivo de log ou COM real. Exigir 404 PASS, TOTAL=404, FAILURES=0, RESULT=PASS e ausência de FAIL/ERROR/COUNT_MISMATCH. [Validação incremental](VALIDACAO_FRM_VBGUARD.json). [Relatório](../02_CODIGO/FORMULARIOS_AUX/REVISAO_FRM_VBGUARD.md).


## Revisão — COM VBGuard e inventário estrutural

004D96F0: VBGlobal.App e App.LegalCopyright identificados via IID e vtable de referência; duas leituras independentes modeladas. _App.Path/EXEName, _TextBox.Text, _CommandButton.Enabled/ToolTipText confirmados por referência; _Form.PrintForm compatível, IID custom e três accessors específicos pendentes. Mapa de membros é parcial (vazio significa não mapeado, não ausência do membro). Dez entradas remanescentes com inventário estrutural, mantidas rastreadas sem tradução. Manifesto 142, 132 abordados; 93 parciais, 20 adaptadores, 14 contratos, cinco sem corpo, dez rastreados. Bancada 41 BAS, oito classes, 19 suítes, 365 sites, 419 avaliações previstas. Nenhuma execução VB6/COM/PE ou certificação. Exigir 419 PASS, TOTAL=419, FAILURES=0, RESULT=PASS e ausência de FAIL/ERROR/COUNT_MISMATCH. [Validação](VALIDACAO_COM_VBGUARD.json).


## Revisão — ObjectInfo, controles e COM

ObjectInfo frmVBGuard 0040E73C, OptionalObjectInfo 0040E774, 10 ControlInfo em 0040E7F8. +304 cmdEmail, +30C TxtCondErro, +314 TxtErro identificados; +2B8 PrintForm fortemente corroborado pelo prefixo Form, sem vtable viva. IID padrão C27D95D3... em 00422BAC, distinto de D49C70ED... em 00422B7C (papel exato pendente). Sheridan: +3AC chkEnviarEmail, +3A0 cboProgramacao; True OLE DBGrid +38C grd, cinco DISPIDs extraídos de todg6.ocx. 15 registros de controle, 13 pares selecionados de chamada tardia (12 nomeados, um pendente). Bancada: 43 BAS, oito classes, 20 suítes, 389 sites, 443 avaliações previstas. Baseline 49 fontes conferidas por estrutura/atributos, normalizados oito comentários não ASCII. Sem compilação VB6, execução PE, COM, impressão ou certificação. Manifesto 142, 132 abordados (93 parciais, 20 adaptadores, 14 contratos, cinco sem corpo, dez rastreados estruturais). Exigir 443 PASS, TOTAL=443, FAILURES=0, RESULT=PASS e ausência de FAIL/ERROR/COUNT_MISMATCH. [Validação](VALIDACAO_OBJECTINFO_COM.json). Compilar em VM Windows com VB6 licenciado, projeto SorteioEquivalencia.vbp isolado; checar erros do compilador antes de executar o EXE da bancada (não o PE original). Este exame estrutural não prova compilabilidade.


## Revisão — ControlInfo integral e contratos dos timers

122 registros (43 Programacao, 69 SorteioRandomico, 10 VBGuard), 119 getters únicos por formulário. 306 candidatos de callsite, 305 com padrão léxico arg_8, 152 pares tardios, 35 nomes candidatos únicos, 117 pendentes/ambíguos. _Timer IID 0042050C, +5C Enabled.put associado a 15 chamadas selecionadas. 8001000D aparece em 54 atribuições; Enabled do extender é hipótese, não confirmação; IID 0104BAD2... localizado em 004196DC/0042C0A1. TrueDB 183 registros (55 funcs, 128 vars) raw e campos decodificados. Manifesto 142/132 abordados, dez rastreados estruturais; 44 BAS, oito classes, 21 suítes, 505 sites, 559 avaliações previstas. Sem compilação, execução VB6/PE, COM ou certificação. Exigir 559 PASS, TOTAL=559, FAILURES=0, RESULT=PASS, ausência de FAIL/ERROR/COUNT_MISMATCH. [Validação](VALIDACAO_CONTROLINFO_COMPLETO.json).


## Revisão — TDB inputs, Habilitar e extender

131 TypeInfos e 999 registros MSFT de tidate6/titime6/tinumb6, 331 funções principais. 59 novas associações nominais, 94/152 nomeadas; 58 pendentes (54 ID 8001000D, quatro 80011000). Habilitar 0049E0A0: 22 atribuições, quatro VT_BOOL de NOT(arg_C), 18 VT_BYREF|VT_BOOL de arg_C. 004BBFC0: cboProgramacao, VT_BOOL True. Enabled/SetFocus são hipóteses de extender sem ID exato comprovado. Manifesto 142, 132 abordados; oito evidências refinadas sem alteração de status. Bancada 45 BAS, oito classes, 22 suítes, 544 sites, 598 avaliações previstas. Sem compilação, execução VB6/PE, COM, SQL ou certificação. Exigir 598 PASS, TOTAL=598, FAILURES=0, RESULT=PASS, ausência de FAIL/ERROR/COUNT_MISMATCH. [Validação](VALIDACAO_TDB_INPUTS_EXTENDER.json).

## Estado vigente do manifesto — 22/12/2026

Esta seção prevalece sobre as contagens históricas anteriores (242, 314 e 443 avaliações) descritas em snapshots anteriores deste README. O manifesto atual MANIFESTO_TESTES.json contém 31 suítes, 1.416 assertion sites e 1.470 avaliações esperadas; a soma das contagens por suíte confere exatamente com 1.470.

O projeto SorteioEquivalencia.vbp atualmente referencia 62 módulos BAS e oito classes. SorteioEquivalencia.consolidado.vbp é um VBP alternativo de 69 módulos BAS e oito classes; não substituir o VBP principal por esse candidato sem revisão específica.

Estado de execução comprovado pelo manifesto: compiled=false, executed=false e original_equivalence_certified=0. As validações VALIDACAO_HARNESS.json (242), VALIDACAO_HARNESS_RECORDSET.json (314) e os registros históricos de 443 avaliações são snapshots de escopos anteriores; não representam a contagem atual do manifesto de 1.470.

Gate ainda aberto: compilar a bancada com VB6 SP6 licenciado em Windows x86 isolado, confirmar as referências e dependências, executar as 31 suítes e registrar por caso PASS/FAIL/SKIP. Até esse gate ocorrer, 1.470 é uma quantidade planejada, não testes executados ou equivalência certificada. Não executar Sorteio.exe original, não conectar a banco real e preservar a autorização original.
