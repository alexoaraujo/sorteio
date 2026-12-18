# AUD-02 — Relatório de exposição técnica (sem segredos)

**Data de corte:** 2026-12-18  
**Branch de referência:** `decompiler`  
**HEAD de referência:** `b28b3433c25c94fffea736aa7d25db0f26793ee6`

## Objetivo e método

Registrar classes de informação sensível identificadas nos artefatos e nos fluxos de configuração, sem reproduzir credenciais, valores de conexão, dados pessoais, tokens, chaves ou segredos. O relatório descreve exposição potencial e controles recomendados; não afirma que houve acesso indevido.

## Superfícies identificadas

| Superfície | Evidência técnica | Risco | Tratamento nesta auditoria |
|---|---|---|---|
| Configuração de conexão | Rotinas de leitura/gravação de `Conexao`, `User`, `Password`, `Nm_Server`, `Nm_Database` e `StrConexao` | Valores podem conter identificadores e credenciais; strings completas podem vazar em logs/artefatos | Nomes de campos apenas; valores e strings completas omitidos. |
| Transformação CRIPTO | Núcleo XOR reversível com chave embutida/convencional observado no código legado | Não oferece proteção criptográfica moderna; texto cifrado pode ser recuperável | Documentar como obfuscação reversível, sem publicar chaves nem exemplos com credenciais. |
| Registro do Windows | Uso de `SaveSetting/GetSetting` com namespaces de produto | Configurações podem persistir por usuário e ser coletadas em dumps/diagnósticos | Documentar caminhos lógicos sem exportar valores de Registro. |
| Metadados de configuração | Chaves de cliente/produto observadas no fluxo AlteraConfig e no Sorteio | Exposição de identificadores comerciais e divergência entre seções | Registrar somente nomes de chaves e divergência de namespace; não inferir valores. |
| Banco SQL Server / Neon | Catálogo e schema com nomes de tabelas/colunas | Metadados podem revelar estrutura interna; dados operacionais têm risco maior | Escopo estrutural; nenhuma linha operacional reproduzida neste relatório. |
| Artefatos CI / Ghidra | Pseudocódigo, strings, imports/exports, metadados PE | Strings podem carregar dados indevidos se a coleta for ampla | Revisar artefatos antes de publicação; manter retenção mínima e hashes. |

## Constatações

- O fluxo legado possui campos destinados a usuário, senha, servidor, banco e string de conexão. Este relatório não reproduz nenhum valor.
- O mecanismo denominado CRIPTO é compatível com XOR reversível e não deve ser apresentado como criptografia forte.
- Os nomes de campos e o comportamento de persistência não comprovam que uma conexão tenha sido bem-sucedida.
- A divergência entre a seção gravada pelo AlteraConfig e a seção lida pelo Sorteio permanece uma questão de compatibilidade/proveniência, não uma exposição de credencial.
- A reconciliação de catálogo não exportou linhas de negócio nem credenciais; a consulta Neon foi documentada como READ ONLY.
- O workflow REV32-BQ declara análise offline de PE/pseudocódigo, sem carregamento da DLL, ativação COM, alteração de Registro, conexão a banco ou execução SQL.

## Controles recomendados

1. Não versionar arquivos de configuração reais, dumps de Registro, connection strings, logs com parâmetros ou arquivos de ambiente.
2. Usar placeholders em exemplos e testes; nunca inserir credenciais reais em fixtures.
3. Redigir logs para remover senha, UID, tokens, strings de conexão e identificadores pessoais.
4. Tratar XOR/CRIPTO como obfuscação, migrando segredos para armazenamento protegido do sistema operacional em eventual modernização.
5. Restringir acesso e retenção de artefatos CI que contenham strings e pseudocódigo.
6. Fazer varredura de segredos antes de publicar relatórios e artefatos.
7. Não testar credenciais, licenças ou autorização em ambientes de produção.

## Limites

Este documento é uma avaliação estática e documental. Não é pentest, não atesta ausência absoluta de segredos em todo o histórico Git e não prova exploração, vazamento ou comprometimento. A varredura integral do histórico e dos artefatos binários deverá ser executada em ambiente controlado antes de uma declaração de ausência de segredos.

## Resultado

AUD-02 foi redigido sem incluir valores de credenciais, connection strings, chaves ou dados pessoais. Riscos de exposição potencial foram classificados e controles recomendados; nenhuma alteração foi feita nos artefatos originais ou em bancos de dados.
