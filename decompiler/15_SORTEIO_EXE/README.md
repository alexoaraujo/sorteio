# Sorteio.exe — desmontagem organizada por módulo e reconstrução incremental

Data: 2026-12-13. Branch de trabalho: decompiler. Binário original imutável: main/Sorteio/Sorteio.exe, blob Git 5019e05de395fb5f3878bb2cc6ec959b7fc03f49, 909.312 bytes, SHA-256 registrado 73cede2c98e088e0259e760f29802894eb3c6085fc2d4704bdc1becd5257b7a3. PE32 x86, ImageBase 0x00400000. .text RVA 0x1000, raw offset 0x1000, raw size 897024. O mapeamento VA-0x400000 vale para a seção .text deste arquivo, não genericamente para qualquer seção/PE.

## Status verificável

- 18 entradas do Project.vbp inventariadas; 15 com corpos nativos nos exports e três sem corpo (basCONST, basSORTEIO, Rotinas). A ausência de corpo nesses três arquivos não demonstra ausência de código no PE.
- 142 entradas de procedimento catalogadas, 98.933 endereços únicos dentro das faixas de seus procedimentos.
- 4.336 linhas de endereço fora da faixa do procedimento no export qryBINGO.bas foram excluídas da atribuição incorreta; os listings originais permanecem intactos.
- 394.579 bytes relidos e comparados, incluindo 142 registros de último endereço com somente um byte. 1.543 referências relativas E8/E9 relidas e verificadas.
- 98.933/98.933 registros e 1.543/1.543 referências concordam com o PE. Nenhuma divergência de byte na verificação após publicação.
- 16 contratos de acesso a dados; 27 parâmetros CreateParameter, com quatro copybacks de sp_SORTEIO e três de sp_AtuInfoRodada_Config identificados. Módulo/CSV comparados: concordância estática.
- Três módulos VB6 de referência novos: ADO offline, sequência/consumo sintético e formatação.
- Nenhum binário executado, nenhuma conexão SQL, nenhuma compilação VB6.

**Não confundir:** esta é uma cobertura integral do inventário dos 142 procedimentos exportados, com verificação dos bytes, não uma nova decodificação independente de toda a seção .text. Há dados, thunks e regiões não classificadas no PE. A extensão entre duas labels consecutivas (até 15 bytes) é uma faixa inferida, não o tamanho de instrução comprovado por decoder. Cada procedimento termina, para fins de índice, na próxima entrada conhecida; não é uma fronteira exata de função. Últimos endereços são marcados "?". Chamadas indiretas, IAT, callbacks e vtables requerem análise própria. A reconstrução dos corpos completos ainda não foi concluída.

## Estrutura

| Pasta | Conteúdo |
|---|---|
| [00_INVENTARIO](00_INVENTARIO/) | MODULOS.csv, PROCEDIMENTOS_A.csv e PROCEDIMENTOS_B.csv: blob, nomes, endereços, linhas e contagens. Grupo A: 62 métodos; grupo B: 80. |
| [01_DESMONTAGEM](01_DESMONTAGEM/) | Dez PE_MAP_A/B com VA, hex, linha do listing, mnemônico exportado; dois XREF_REL32 com alvo calculado diretamente de E8/E9. |
| [02_CODIGO/ADO](02_CODIGO/ADO/) | basQryBingoContratos.bas, fonte novo com consulta offline dos comandos e parâmetros. |
| [02_CODIGO/SORTEIO](02_CODIGO/SORTEIO/) | basSequenciaSorteioRecuperada.bas, caminhos isolados de inicialização, troca e consumo da sequência; sem PRNG real ou ADO. |
| [02_CODIGO/ROTINAS](02_CODIGO/ROTINAS/) | basRotinasFormatacaoRecuperada.bas, caminhos normais de StrZero e padZero. |
| [03_CONTRATOS](03_CONTRATOS/) | COMANDOS_ADO.csv, PARAMETROS_ADO.csv. |
| [04_FERRAMENTAS](04_FERRAMENTAS/) | desmontar_pe.py, utilitário de reprodução com GNU objdump. |
| [05_TESTES](05_TESTES/) | Resultados das verificações dos mapas e contratos publicados. |

Os exports integrais com operandos e designers estão em [02_CODIGO_RECUPERADO](../02_CODIGO_RECUPERADO/); os mapas apontam para as linhas e blob SHA exatos ali. Não duplicar os dumps como se fossem fontes compiláveis. O Project.vbp original permanece intacto.

## Descobertas novas em qryBINGO

| VA | Comando real / contexto |
|---|---|
| 004A1DE0 | SELECT getDate() as Dt_Atual, Recordset.Open em 004A211A. |
| 004A25E0 | SELECT Rodadas_Pausadas.*, Usuarios.Apelido as UsuPausa ... WHERE ID_Rodada = ?; adInteger Input, Size 4, valor inicial Variant de arg_8. |
| 004A7190 | SELECT TOP 8 de Programacao com joins de descrição, Data > getDate() e Situacao <> 2; literal 2 verificado em 004A7401. |
| 004A7BA0 | SELECT StatusRodada por ID_Rodada e getDate() as Dt; adInteger Input, Size 4. |
| 004A8C20 | SELECT Count(Distinct Cd_Jogador) as Qt From Cartelas Where Not Cd_Jogador is Null; sem parâmetro observado. |
| 004AC310 | SELECT TOP 1 de Rodadas ORDER BY ID_Rodada DESC, com prêmios e tempos. |

O módulo também consolida os contratos corrigidos na revisão anterior, incluindo UPDATE Rodadas, UPDATE Programacao e sp_EfetivaCompraCartelas. Os slots +44 da matriz são candidatos, não todos identificados como Execute (há outros receptores COM). As 27 tuplas de CreateParameter foram verificadas nos pushes imediatos do PE e os nomes lidos das strings UTF-16LE; VARTYPE inicial vem do listing. A coluna command_type=0 é sentinela para Recordset.Open, não enumeração ADO confirmada.

## Módulos com atribuição inconsistente

- 004ACC40: contexto Main/basSORTEIO em 004ADA8C/004ADA9A, configuração de acesso a dados e consulta de CadFranquia. Embora exportado sob qryBINGO, o contexto aponta para a inicialização. Não reconstruir valores de conexão nem abrir conexão.
- 004ADD10: contexto StrZero/Rotinas; Format com String de "0", 004ADD9D e 004ADDB3.
- 004AE070: contexto CRIPTO/Rotinas; corpo ainda não traduzido.
- 004AE990: contexto fSQL/Rotinas; classificação de tipos e tratamento completo ainda pendentes.
- 004AF690: contexto padZero/Rotinas; argumento opcional, default False, Trim, Len, String e concatenação. True prefixa zeros, False sufixa, no caminho normal. O texto "0" foi lido no PE em 0041CCE8. Handlers não traduzidos; wrappers não são assinaturas originais.

## Reproduzir a desmontagem linear integral

No checkout da branch, com Python 3 e GNU objdump disponíveis:

```bash
python decompiler/15_SORTEIO_EXE/04_FERRAMENTAS/desmontar_pe.py --output /tmp/sorteio-native
```

O utilitário verifica SHA-256, lê PE32, gera PE_HEADERS.txt e TEXT_LINEAR.asm e uma desmontagem por entrada conhecida (142 arquivos), e verifica os mapas. A desmontagem linear pode interpretar dados como código; não é um CFG provado. Nesta sessão o objdump existe localmente, mas o checkout/binário do GitHub não está montado no ambiente de shell e a rede do shell não resolveu GitHub. A ferramenta foi publicada, **não executada** nesta sessão. A verificação de bytes publicada foi executada separadamente, pela leitura do blob via conector GitHub.

## Próximas etapas

1. Executar o utilitário, confrontar endereços, tamanhos e mnemônicos com um decoder independente; classificar código/dados e thunks.
2. Recuperar IAT e chamadas indiretas por receptor; construir CFG por rotina e verificar stack/ByRef, retornos e handlers.
3. Traduzir os 142 corpos por prioridade: consumidor/timer, binders, finalização, Main e configuração; manter cada módulo de referência separado do export.
4. Recuperar corpos T-SQL de fonte autorizada correspondente; o executável não revela as implementações de sp_SORTEIO/sp_FinalizaRodada. Não inventar DML de BolasRodada.
5. Compilar e testar em VM VB6 isolada com dados sintéticos. Nenhuma equivalência operacional demonstrada.


## Reconstrução incremental dos sete módulos — 13/12/2026

94 entradas distintas verificadas no [manifesto de progresso](00_INVENTARIO/PROGRESSO_RECONSTRUCAO.csv). Não equivale a 94 corpos traduzidos. A revisão criou oito módulos VB6 adicionais de referência, sete relatórios de procedimentos e casos de regressão. Os 142 procedimentos da etapa anterior permanecem catalogados; esta revisão prioriza 94 deles.

| Grupo | Entradas | Evidências |
|---|---:|---|
| frmSorteioRandomico | 49 | [Eventos, timers e procedimentos](02_CODIGO/SORTEIO/PROCEDIMENTOS_RECONSTRUCAO.md) |
| qryBINGO | 16 | [Binders, erros e cache](02_CODIGO/ADO/BINDERS_CORPOS_E_ERROS.md) |
| Main/basSORTEIO | 1 | [Inicialização](02_CODIGO/INICIALIZACAO/MAIN_RECONSTRUCAO.md) |
| RotinasSQL | 3 | [Procedimentos](02_CODIGO/ROTINAS_SQL/PROCEDIMENTOS_RECONSTRUCAO.md) |
| Rotinas | 4 | [Funções auxiliares](02_CODIGO/ROTINAS/PROCEDIMENTOS_RECONSTRUCAO.md) |
| frmProgramacao | 19 | [Eventos e operações](02_CODIGO/PROGRAMACAO/PROCEDIMENTOS_RECONSTRUCAO.md) |
| envJogoBingo | 2 | [DataEnvironment](02_CODIGO/DATAENVIRONMENT/PROCEDIMENTOS_RECONSTRUCAO.md) |

Estado dos 94: 8 adaptadores de caminho normal, 5 caminhos normais sem corpo de negócio, 10 parciais, 4 contratos de slot, 12 somente contratos ADO, 55 rastreados sem tradução. Nenhum classificado como equivalência funcional completa. Os novos módulos são recuperações isoladas; os handlers, receptores COM e integração VB6 permanecem incompletos.

A atualização incremental é registrada em commits e no CSV; a ferramenta [progresso_reconstrucao.py](04_FERRAMENTAS/progresso_reconstrucao.py) calcula a situação lendo o manifesto e valida a presença dos arquivos:

```bash
python decompiler/15_SORTEIO_EXE/04_FERRAMENTAS/progresso_reconstrucao.py
```

[Validação estrutural](05_TESTES/VALIDACAO_RECONSTRUCAO_20261213.json): 94 VAs únicas, nenhuma referência ausente. [Teste VB6](05_TESTES/basTesteReconstrucao.bas) criado mas não executado. A ferramenta Python foi publicada, não executada no checkout; a validação equivalente foi realizada pela releitura dos arquivos no GitHub. Não há automação rodando continuamente nem conexão de produção. Preservados main, exports, binários e Project.vbp.

A próxima revisão deve priorizar os 37 corpos de frmSorteioRandomico apenas rastreados (Form_Load, tmrHora, inicialização/finalização e premiação) e completar os binders pela distinção dos receptores, branches de cache, parâmetros ByRef e handlers. Os corpos T-SQL continuam ausentes.


## Revisão prioritária — estado e configuração do formulário

[Relatório de revisão](02_CODIGO/SORTEIO/REVISAO_PRIORITARIA_ESTADO.md). Cinco procedimentos passam de rastreamento para reconstrução parcial: Form_Load, tmrHora_Timer, IniciaRodada, AtuInfoRodada e FinalizarRodada. Fontes adicionais: [estado](02_CODIGO/SORTEIO/basEstadoFormularioRecuperado.bas) e [contratos Form_Load](02_CODIGO/SORTEIO/basContratosFormLoadRecuperado.bas).

- 3 objetos Command e 9 declarações CreateParameter em Form_Load, além dos 16 contratos de acesso a dados e 27 parâmetros anteriormente documentados. Ver [FORM_LOAD_PARAMETROS.csv](03_CONTRATOS/FORM_LOAD_PARAMETROS.csv).
- 28 janelas de bytes de estado relidas do PE, e 56 constantes Double em oito rotinas CalcValores. [CONSTANTES_CALCVALORES.csv](03_CONTRATOS/CONSTANTES_CALCVALORES.csv) não demonstra as fórmulas completas.
- [Validação desta revisão](05_TESTES/VALIDACAO_REVISAO_PRIORITARIA.json): nove parâmetros coincidem com o fonte offline, 94 entradas únicas; 50 somente rastreadas (32 no formulário principal), 15 parciais, 8 adaptadores de caminho normal, 5 caminhos sem corpo de negócio, 4 contratos de slot e 12 contratos ADO. Substitui a contagem histórica acima.
- Nenhum corpo completo certificado; não houve compilação, execução do PE, conexão SQL nem alteração dos binários/exports/Project.vbp. As duas novas unidades VB6 não estão integradas ao projeto original.

Próxima prioridade: seguir os operandos Currency e destinos das oito rotinas de cálculo, identificar os receptores dos slots dos timers e completar o fluxo de Form_Load, IniciaRodada e FinalizarRodada. Continuar revisão de cache/ByRef/handlers nos binders; o código T-SQL servidor permanece ausente.
