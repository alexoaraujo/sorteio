# Pacote independente — frmSenhaMes

**Estado:** scaffold estrutural e auditoria estática; não é substituto funcional do mecanismo original.

## Objetivo
Separar a interface VB6 do adaptador de persistência/validação, preservar as evidências e permitir compilar/testar a interface sem conectar ao banco real.

## Fontes de referência (branch `decompiler`)
- `decompiler/02_CODIGO_RECUPERADO/frmSenhaMes.frm` — SHA-1 do blob: `e38dec5408b03b7ed44fd5655a95d02c7be34db7`.
- `decompiler/02_CODIGO_RECUPERADO/basSenhaMes.bas` — SHA-1 do blob: `0d729dbdc92e46d1cf0e4c05b6d4474af10c273c`.
- `decompiler/02_CODIGO_RECUPERADO/RotinasSQL.bas` — SHA-1 do blob: `6d8ccbe283da7e64dede0a414430e454f155a427`.
- `decompiler/15_SORTEIO_EXE/00_INVENTARIO/INVENTARIO_ESTRUTURAL_SENHA.csv` — SHA-1 do blob: `77d9f7136176a43ccc7676994a3c8364c5a10e7a`.
- MDF catalog audit: `decompiler/17_BASE_CONHECIMENTO/DBBINGO_MDF_SCHEMA_AUDIT.md`.

## Conteúdo
- `frmSenhaMes.frm`: layout de diálogo compatível com o inventário recuperado; evento ligado apenas ao adaptador mock.
- `basSenhaMes.bas`: contrato mínimo do adaptador; por padrão retorna `smNotConfigured`, sem autenticar, gerar, transformar ou persistir senhas.
- `frmSenhaMes.vbp`: projeto VB6 independente.
- `DEPENDENCY_GRAPH.md`: grafo com arestas classificadas por evidência.
- `COM_CALL_CONTRACT.md`: fronteira COM de `cmdOK_Click`, com slots e incógnitas explicitadas.
- `CROSS_AUDIT_CHECKPOINT.md`: xrefs com VBGuard, cobertura real de tradução e limites da evidência DBBINGO.
- `PROCEDURE_CROSS_REFERENCE.md`: inventário dos dez procedimentos e chamadas diretas observadas.
- `SCHEMA_AND_SQL_EVIDENCE.md`: cruzamento com SQL e catálogo DBBINGO.
- `TEST_MATRIX.md`: casos sintéticos e critérios de aceite.

## Limites de segurança e fidelidade
1. O código original contém lógica de senha mensal e identificadores de rotina criptográfica/geração. Este pacote não reproduz algoritmo de senha, gerador de credenciais, cálculo de chave, nem caminho de aceitação.
2. O adaptador mock não acessa SQL Server, Neon, ADO ou arquivos de dados.
3. Não usar dados, senhas ou credenciais reais nos testes.
4. Não conectar este scaffold ao executável original nem promover equivalência funcional.
5. Não executar PE original, COM não confiável, procedures de negócio ou DDL/DML.
6. O scaffold demonstra somente a composição de interface e a separação arquitetural.

## Estado de compilação
O projeto é um ponto de partida VB6. A compilação deve ser feita em bancada Windows autorizada com VB6 instalado; não foi executada nesta auditoria. A presença de um `.vbp` não é evidência de build bem-sucedido.

## Próximos gates
- Obter catálogo SQL Server completo e verificável contendo a definição de `_TabCod` (nome, colunas, tipos e nulabilidade), sem exportar valores sensíveis.
- Conferir a query e os acessos ADO do procedimento `Proc_8_0_489B40` em nível de instrução/ABI.
- Distinguir as funções dos sete procedimentos auxiliares sem inferir semântica a partir apenas de nomes ou mensagens.
- Revisar em bancada VB6 o layout e os eventos do scaffold.
- Manter a validação de senha fora do pacote até existir especificação autorizada e revisão de segurança apropriada.
