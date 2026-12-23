# Pacote independente — frmSenhaMes

**Estado:** scaffold estrutural com propriedades visuais recuperadas e auditoria estática; não é substituto funcional do mecanismo original.

## Objetivo
Separar a interface VB6 do adaptador de persistência/validação, preservar as evidências e permitir compilar/testar a interface sem conectar ao banco real.

## Fontes de referência (branch decompiler)
- decompiler/02_CODIGO_RECUPERADO/frmSenhaMes.frm — SHA-1 do blob: e38dec5408b03b7ed44fd5655a95d02c7be34db7.
- decompiler/02_CODIGO_RECUPERADO/basSenhaMes.bas — SHA-1 do blob: 0d729dbdc92e46d1cf0e4c05b6d4474af10c273c.
- decompiler/02_CODIGO_RECUPERADO/RotinasSQL.bas — SHA-1 do blob: 6d8ccbe283da7e64dede0a414430e454f155a427.
- decompiler/15_SORTEIO_EXE/00_INVENTARIO/INVENTARIO_ESTRUTURAL_SENHA.csv — SHA-1 do blob: 77d9f7136176a43ccc7676994a3c8364c5a10e7a.
- MDF catalog audit: decompiler/17_BASE_CONHECIMENTO/DBBINGO_MDF_SCHEMA_AUDIT.md.

## Conteúdo
- frmSenhaMes.frm: layout/propriedades transcritos da fonte exportada, evento Form_Load com título condicional por Tentativa e evento cmdOK ligado somente ao adaptador mock.
- basSenhaMes.bas: contrato mínimo do adaptador; por padrão retorna smNotConfigured, sem autenticar, gerar, transformar ou persistir senhas.
- frmSenhaMes.vbp: projeto VB6 independente.
- DEPENDENCY_GRAPH.md: grafo com arestas classificadas por evidência.
- COM_CALL_CONTRACT.md: fronteira COM de cmdOK_Click, com contrato VBGlobal identificado.
- CROSS_AUDIT_CHECKPOINT.md: xrefs com VBGuard, cobertura real de tradução e limites da evidência DBBINGO.
- PROCEDURE_CROSS_REFERENCE.md: inventário dos dez procedimentos e chamadas diretas observadas.
- FORM_STATE_METADATA.md: evidência estática da propriedade Tentativa e da estrutura Variant criada por Proc_9_2.
- SCHEMA_AND_SQL_EVIDENCE.md: cruzamento com SQL e catálogo DBBINGO.
- TEST_MATRIX.md: casos sintéticos e critérios de aceite.

## Propriedades visuais recuperadas

A fonte original confirma: ScaleMode=1, AutoRedraw=False, FontTransparent=True, BorderStyle=3 (Fixed Dialog), LinkTopic="Form1", sem botões Max/Min, ClientLeft=45, ClientTop=330, ClientWidth=3255, ClientHeight=1050, ShowInTaskbar=False e StartUpPosition=2 (CenterScreen). O botão cmdOK tem Default=True, TabIndex 1 e geometria 2400/600/735/375; txtSenha tem TabIndex 0 e geometria 120/120/3015/375.

O Form_Load exportado não zera Tentativa: compara o campo com 1 e, se maior, altera apenas o Caption para incluir o número da tentativa. O scaffold agora preserva esse contrato de apresentação, sem reconstruir tratamento de erro ou telemetria.

O inventário de estado identifica `Proc_9_2` como construtor de um Variant array com a propriedade `Tentativa`, referenciada no campo da instância em `+0x34` e transferida à global `004DC038`. Esse fluxo está documentado apenas como metadado; não foi reproduzido como persistência no scaffold.

## Limites de segurança e fidelidade
1. O código original contém lógica de senha mensal e identificadores de rotina criptográfica/geração. Este pacote não reproduz algoritmo de senha, gerador de credenciais, cálculo de chave, nem caminho de aceitação.
2. O adaptador mock não acessa SQL Server, Neon, ADO ou arquivos de dados.
3. Não usar dados, senhas ou credenciais reais nos testes.
4. Não conectar este scaffold ao executável original nem promover equivalência funcional.
5. Não executar PE original, COM não confiável, procedures de negócio ou DDL/DML.
6. O scaffold demonstra somente a composição de interface e a separação arquitetural.

## Estado de compilação
O projeto é um ponto de partida VB6. A compilação deve ser feita em bancada Windows autorizada com VB6 instalado; não foi executada nesta auditoria. A presença de um .vbp não é evidência de build bem-sucedido.

## Próximos gates
- Obter catálogo SQL Server completo e verificável contendo a definição de _TabCod (nome, colunas, tipos e nulabilidade), sem exportar valores sensíveis.
- Revisar em bancada VB6 o layout e os eventos do scaffold.
- Manter a validação de senha fora do pacote; os sete procedimentos Proc_8_* permanecem rastreados sem tradução.


## Proveniência da entrada do gerador legado

A cadeia estática de entrada, a referência temporal e os limites para qualquer port Python estão documentados em [PASSWORD_INPUT_PROVENANCE.md](PASSWORD_INPUT_PROVENANCE.md). O adaptador de formatação não é tratado como gerador de credenciais validado; o scaffold permanece não autenticador.


## Dependências do catálogo `_TabCod`

A proveniência estática da chave `Cd_Meta`, dos acessos a `ULTIMO` e das dependências externas está em [CATALOG_DATA_DEPENDENCIES.md](CATALOG_DATA_DEPENDENCIES.md). Não há schema nem linha sanitizada disponível para validar o BSTR final; o scaffold continua não autenticador.


## Auditoria do helper de formatação

`RUNTIME_FORMAT_HELPER_AUDIT_2026-12-22.md` registra a revisão estática de `Proc_8_4_48F4B0`, distingue o caminho normal (`rtcStringBstr`/`rtcBstrFromFormatVar`) do ramo de recuperação com `StrZero` e documenta os limites de equivalência. Nenhuma credencial é gerada ou validada; o scaffold permanece `smNotConfigured`.
