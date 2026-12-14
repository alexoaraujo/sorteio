# Revisao DSX: prefixos de comando e flags de parametro

Base 7f046c67a77048b3218b2ce00498612291405c89. DSX original blob cb29b8f2043ce0500117d80394c4c1df02243f5a; 15356 bytes. Analise estatica em bytes, sem executar PE, SQL, ADO ou VB6.

## Prefixo de 48 bytes
Os 33 intervalos entre o fim dos parametros e o cabecalho de 16 bytes seguinte sao prefixos do comando seguinte. O primeiro prefixo em 0128h (nome em 0168h) segue o mesmo layout. Para cada um dos 34 comandos, base = name_offset - 40h. O WORD +22h coincide com os 79 parametros agrupados por comando e com placeholders; DWORD +08h = 1 SQL / 4 SP; WORD +20h = FFFFh nos 19 recordsets e 0000h nos 15 restantes. DWORD +2Ch nao nulo exatamente nos mesmos 19. Constantes DWORD +00/+0C/+10/+14/+18/+24 = 3/3/100/0/30/0; WORD +1Eh = 0. DWORD +04 = 3 apenas em 04A8, 04AC, 04CA, 04CD (1 nos restantes); WORD +1C = FFFF apenas em 03F3 e 03F9. DWORD +28 e +2C sao valores brutos, nao enderecos ou IDs comprovados. Nao nomear propriedades ADO sem confronto adicional. Todos os 34 prefixos completos estao em DSX_PREFIXOS_COMANDO.csv.

## Parametros
Os 79 cabecalhos de 48 bytes conferem byte a byte com DSX_PARAMETROS_COMPLETO.csv e os nomes comecam em descriptor+30h. WORD +04 por tipo ADO: 2 -> 5 (5), 3 -> 10 (36), 6 -> 1043 (24), 17 -> 3 (10), 135 -> 0 (4). Correlacao 79/79, sem atribuir semantica de precisao/escala. WORD +06 = 015Ch, +12h = 0044h, +14h = 7154h, +16h = 015Ch em todos; +18h..+27h zero. DWORD +2Ch varia; preservar bruto. Ultimo parametro termina em EOF 3BFCh. Nao inferir identidade de ponteiros, atributos do provider ou reserializar DSX.

## Call sites e contratos
Nao se concluiu expansao do dataflow 004DC064 nesta etapa: 15 sites/9 comandos corroborados mantidos e 25 comandos ainda sem correlacao. A ocorrencia textual de sp_NovaRodada ou sp_AtuInfoRodada_Config em binders nao prova chamada do designer. 057A tem dois parametros no prefixo; nao equiparar ao binder manual 004A4860. Form_Load, FinalizarRodada, tres bases MethodLink e ABI/aliases continuam pendentes.

## Validacao
12 invariantes estaticos avaliados diretamente contra o blob original (ver JSON), todos verdadeiros. Metadados VB6 e 35 novos sites declarativos no teste existente; nenhuma compilacao ou execucao VB6. Nao elevar a cobertura funcional dos 142 procedimentos. Preservar originais e classificacoes.
