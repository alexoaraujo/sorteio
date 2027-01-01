# AUD-869 — Reconciliação TypeLib APEX e configuração Rodada_Config — 2027-01-01

## Objetivo e segurança
Reconciliar os controles APEX usados nos designers VB6 com os binários versionados, validar o parser TypeLib já existente no repositório contra esses binários e cruzar a persistência de `Rodada_Config` com o SQL recuperado. Análise somente por bytes/fontes: nenhuma OCX/DLL foi carregada, registrada, instanciada ou executada; nenhum SQL foi executado.

## 1. Identidade dos binários APEX
Os três binários PE32 x86 versionados em `Sorteio/` foram processados pelo `tools/vb6_typelib_inventory.py`:

| Binário | Bytes | SHA-256 | TypeLib GUID | Coclass CLSID | TypeInfos | Funções parseadas | Variáveis parseadas |
|---|---:|---|---|---|---:|---:|---:|
| `tinumb6.ocx` | 245.904 | `1ffff220dc8924e2c79de70cda16fed222ed9bdfc4318707c13e50172960e69d` | `49CBFCC0-1337-11D2-9BBF-00A024695830` | `49CBFCC2-1337-11D2-9BBF-00A024695830` | 40 | 205 | 86 |
| `titime6.ocx` | 244.880 | `fc028bab1beb7ec67146b54fafb8ebec3d23c4df8fd5f858e9ec3ae5d8ffdf5e` | `66A5AC41-25A9-11D2-9BBF-00A024695830` | `66A5AC44-25A9-11D2-9BBF-00A024695830` | 41 | 197 | 110 |
| `tidate6.ocx` | 274.064 | `916d58eb77db1b587431fb49f92b97311ddf8b73a3ccd3ea7ae91ea002ce7ecd` | `A49CE0E0-C0F9-11D2-B0EA-00A024695830` | `A49CE0E4-C0F9-11D2-B0EA-00A024695830` | 50 | 262 | 139 |

Os TypeLib GUIDs conferem com as referências `Object=` dos projetos/formulários VB6 inspecionados. O CLSID da coclass é diferente do GUID da TypeLib; ambos foram mantidos distintos. As classes dos designers correspondem a `TDBNumber`, `TDBTime` e `TDBDate`.

## 2. Validação do parser já existente
O repositório já contém o parser `tools/vb6_typelib_inventory.py`, seus testes e a ferramenta de busca de offsets `tools/vb6_typelib_vtable_offset_search.py`. Esta auditoria reutiliza o parser existente; não cria um parser paralelo.

Execução local no Desktop Commander:
- `python tools/vb6_typelib_inventory.py --binary tinumb6=... --binary titime6=... --binary tidate6=... --out D:\VALIDACAO_TYPLIB_APEX_20270101`
- Resultado: 3 binários, 131 TypeInfos, 664 funções e 335 variáveis; nenhum recurso MSFT foi ignorado.
- Verificação de consistência por TypeInfo: funções e variáveis parseadas iguais às quantidades declaradas em todos os 131 TypeInfos; zero divergências e zero erros de parse registrados.
- `python -m unittest tools.tests.test_vb6_typelib_inventory -v`: 13 testes passaram.

Arquivos de saída locais, fora do repositório: `D:\VALIDACAO_TYPLIB_APEX_20270101\typelib-inventory.json` (715.120 bytes) e `typelib-members.csv` (211.354 bytes). Os hashes são registrados no checkpoint local; os arquivos não foram promovidos como fontes originais.

A validação comprova consistência estrutural interna dos dados extraídos e cobertura dos testes sintéticos existentes; não constitui certificação completa da especificação MSFT nem prova de comportamento em runtime. Tipos complexos/alias devem continuar conservando o valor bruto e ser revistos antes de inferir assinaturas de alto nível.

## 3. Membros e offsets nas interfaces APEX
O CSV extraído associa, em cada interface principal, os seguintes membros aos offsets TypeLib (`oVft`):

| Interface / IID | Offset | Membro | Invkind | DISPID |
|---|---:|---|---|---|
| `ITDBNumber` / `49CBFCC1-1337-11D2-9BBF-00A024695830` | `0x30` | `BackColor` | PROPERTYPUT | `0xFFFFFE0B` |
| `ITDBNumber` | `0x40` | `EditMode` | PROPERTYPUT | `0x00000004` |
| `ITDBNumber` | `0x4C` | `Enabled` | PROPERTYPUT | `0xFFFFFDFE` |
| `ITDBNumber` | `0x50` | `ErrorBeep` | PROPERTYGET | `0x00000006` |
| `ITDBTime` / `66A5AC42-25A9-11D2-9BBF-00A024695830` | `0x30` | `BackColor` | PROPERTYPUT | `0xFFFFFE0B` |
| `ITDBTime` | `0x40` | `EditMode` | PROPERTYPUT | `0x00000004` |
| `ITDBTime` | `0x4C` | `Enabled` | PROPERTYPUT | `0xFFFFFDFE` |
| `ITDBTime` | `0x50` | `ErrorBeep` | PROPERTYGET | `0x00000006` |
| `ITDBDate` / `A49CE0E2-C0F9-11D2-B0EA-00A024695830` | `0x30` | `BackColor` | PROPERTYPUT | `0xFFFFFE0B` |
| `ITDBDate` | `0x40` | `EditMode` | PROPERTYPUT | `0x00000004` |
| `ITDBDate` | `0x4C` | `Enabled` | PROPERTYPUT | `0xFFFFFDFE` |
| `ITDBDate` | `0x50` | `ErrorBeep` | PROPERTYGET | `0x00000006` |

**Limite de atribuição:** estes offsets são metadados de interfaces APEX específicas. Não se pode atribuir automaticamente qualquer `call [reg+offset]` de um formulário a esses membros. É necessário demonstrar que o receptor do callsite implementa o IID correspondente e que o ponteiro está ajustado para essa interface. Os offsets `+0x30`, `+0x40`, `+0x4C`, `+0x50` também ocorrem em outras interfaces com significados diferentes. O IID/receptor é parte obrigatória da resolução.

## 4. Designers VB6 reconciliados
`frmConfigGeralRodada.frm` declara oito controles `TDBNumber6Ctl.TDBNumber`, um `TDBTime6Ctl.TDBTime` (`txtHr_ProxTurno`, formato `hh:nn:ss`) e um `TDBDate6Ctl.TDBDate` (`txtDt_ProxTurno`, formato de designer `mm/dd/yyyy`). `frmDtIniSorteio.frm` declara um controle `TDBTime6Ctl.TDBTime` e um `TDBDate6Ctl.TDBDate`, com formatos `hh:nn:ss` e `dd/mm/yyyy`. A correspondência das classes com os três OCXs versionados está confirmada.

Os valores `Text`/`Value` serializados nos designers são defaults do arquivo, não valores atuais de banco. A diferença entre formatos de data é um risco de regionalização a testar no fluxo de conversão; não basta para concluir defeito.

## 5. `Rodada_Config` — reconciliação SQL
Fontes locais consultadas:
- `D:\PROJETO-AUDITORIA\AUDITORIA\data\schema_Tables_dbBingo.sql` — CREATE TABLE `dbo.Rodada_Config`.
- `D:\PROJETO-AUDITORIA\AUDITORIA\data\schema_Procedures_dbBingo.sql` — `sp_AtuInfoRodada_Config` e `sp_AtuConfigRodadaEmVenda`.
- Catálogos preservados `03_CATALOGO_LIVE_SQL.csv` e `03_DEPENDENCIAS_LIVE_SQL.csv`.
- `reconstruction/sorteio_vb6/frmConfigGeralRodada.frm` local — handler reconstruído `cmdAtualizar_UnknownEvent_9`.

Achados:
1. O CREATE TABLE preservado contém 14 colunas e não declara PK, UNIQUE, IDENTITY ou índice no bloco correspondente. O schema consultado não garante singleton.
2. `sp_AtuInfoRodada_Config` seleciona a próxima programação (`TOP 1`, `Data >= @Dt`, `ORDER BY Data`) e, quando há resultado, atualiza `Rodada_Config` sem WHERE.
3. `sp_AtuConfigRodadaEmVenda` lê `Rodada_Config` sem WHERE e aplica valores à rodada mais recente.
4. O handler VB6 reconstruído também emite UPDATE sem WHERE. Isso é consistente com uma convenção de linha global, mas não comprova a cardinalidade real.
5. `sp_AtuInfoRodada_Config` copia um subconjunto dos campos; `sp_AtuConfigRodadaEmVenda` lê, entre outros, `Vl_SuperBingo`, `Vl_Acumulado` e `Fl_ValorPremioFixo`.
6. Se existirem várias linhas, o UPDATE pode atingir todas e as leituras sem filtro podem ser ambíguas. Não foi feita conexão ao banco nem inferência sobre contagem de linhas em produção.

## 6. Outros componentes Gerencial
`arviewer.ocx` tem recurso TypeLib e strings de tipos relacionadas ao ActiveReports Viewer; `gtmask32.ocx` tem recurso TypeLib SLTG. Os GUIDs/CLSID esperados pelas referências Gerencial ainda não foram reconciliados com segurança. O parser MSFT não deve ser usado como se fosse parser SLTG; manter este item pendente.

## 7. Relação com auditorias anteriores e próximos passos
- AUD-780–AUD-786 registraram o inventário e a evolução da validação do parser.
- AUD-830 documentou inventário MSFT/SLTG ampliado e limites do corpus.
- AUD-849 pesquisou o slot `0x2B8` no corpus TypeLib e não encontrou correspondência, sem inferir inexistência de interface.
- AUD-869 valida as três TypeLibs APEX específicas e acrescenta a correlação de `Rodada_Config`.

Próximos passos:
1. Correlacionar os receptores/IIDs reais nos callsites VB6 com as interfaces APEX antes de promover nomes de método.
2. Investigar o recurso SLTG de `gtmask32.ocx` por parser/ferramenta compatível, sem carregar a OCX.
3. Resolver referências Gerencial por TypeLib GUID, CLSID e versão; manter pendente enquanto os GUIDs do VBP forem nulos/ausentes.
4. Buscar scripts de bootstrap/carga de `Rodada_Config` e evidência histórica de cardinalidade em arquivos existentes, sem acessar banco.
5. Revisar datas/locale e parametrização SQL em separado; não misturar defaults de designer com estado persistido.

## Integridade
A execução do parser e os testes ocorreram na cópia local do repositório, sem modificar fontes VB6, binários ou artefatos originais. A branch estava alinhada com `origin` antes desta documentação. Nenhum commit anterior foi reescrito e `main` não foi alterada.
