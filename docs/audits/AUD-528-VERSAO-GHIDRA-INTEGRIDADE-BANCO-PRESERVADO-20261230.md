# AUD-528 — Identificação da versão Ghidra e integridade do banco preservado

**Data:** 2026-12-30  
**Repositório:** `alexoaraujo/sorteio`  
**Branch:** `docs/aud-242-form-descriptor-20261228`  
**Base verificada antes da escrita:** `23c7b4bcc0f8b8545578dc45597e295be2986023`  
**Escopo:** validação de proveniência e hashes dos artefatos históricos já baixados. Nenhum projeto Ghidra foi aberto.

## 1. Objetivo

Dar sequência à AUD-527 identificando a versão do ambiente Ghidra registrado no log de análise e fixando a identidade criptográfica do banco binário preservado. A intenção é evitar seleção arbitrária de leitor ou versão incompatível.

## 2. Versão observada no log

O arquivo `analysis.log` registra explicitamente:

- diretório de distribuição: `ghidra_12.2_PUBLIC`;
- arquivo de configuração de logging carregado de `Generic.jar` dessa distribuição;
- preferências em `~/.config/ghidra/ghidra_12.2_PUBLIC/preferences`;
- log de aplicação em `~/.config/ghidra/ghidra_12.2_PUBLIC/application.log`.

O log também registra runtime Java Temurin 25.0.5.1. A evidência permite afirmar que o ambiente de análise registrado utilizou a distribuição **Ghidra 12.2_PUBLIC**. Não permite, isoladamente, provar que qualquer banco de projeto foi criado originalmente nessa mesma versão; portanto, a compatibilidade exata deve ser validada em cópia isolada antes de qualquer abertura.

## 3. Identidade e integridade dos artefatos

| Artefato | Tamanho | SHA-256 |
|---|---:|---|
| `project.tar.gz` | 6.860.599 bytes | `0cf6c8813d36765cbbdcabb0832686b2a5cedacea769bae3ec4df04a1a461eab` |
| `db.1.gbf` | 22.511.616 bytes | `619bc0bf26ef11c296fac21724da21b048efedaf809259dd3641495d49375f48` |
| `analysis.log` | 11.023 bytes | `5d6568716e9c535597f560ff93c9d2eda0a20c37105ee95a0b729e0567513a46` |

O SHA-256 de `project.tar.gz` coincide com o valor declarado no `manifest.json` do pacote exportado. Isso confirma a integridade do arquivo compactado em relação ao manifesto. O hash do banco foi calculado diretamente sobre o conteúdo extraído em fluxo, sem modificá-lo.

## 4. Implicação para a recuperação

A primeira versão candidata para um leitor compatível é a distribuição **Ghidra 12.2_PUBLIC**, pois é a versão explicitamente registrada no log do ambiente que processou o artefato. A próxima ação técnica, se autorizada e disponível em ambiente isolado, deve:
1. preservar o ZIP e o TAR originais como imutáveis;
2. criar uma cópia de trabalho do projeto;
3. usar distribuição Ghidra 12.2_PUBLIC correspondente;
4. validar a abertura apenas na cópia, sem análise automática, execução de binários ou gravação no artefato original;
5. exportar metadados de Function Definitions, Function Data, Fragment Table e instruções para os endereços-alvo.

A simples correspondência da versão do runtime não garante compatibilidade do formato; a validação deve ser explícita e qualquer migração/conversão deve ocorrer somente em cópia descartável, nunca no artefato de custódia.

## 5. Limites da conclusão

Esta auditoria **não** abriu o projeto nem decodificou os registros internos. Portanto:
- não recupera body bounds;
- não confirma se `0xFD06C` pertence a `ProcCallEngine`;
- não identifica destinos dos fluxos computados;
- não explica individualmente os estados unavailable de `0x103C99` e `0xFD05D`.

A AUD-527 permanece válida quanto à existência de marcadores de tabelas internas, mas o conteúdo dessas tabelas continua por decodificar.

## 6. Segurança e integridade

- ZIP e TAR lidos como arquivos de dados.
- Banco lido em fluxo somente para cálculo de hash.
- Nenhum Ghidra foi iniciado.
- Nenhum executável ou `MSVBVM60.DLL` foi carregado.
- Nenhum OCX/ActiveX, Registry, banco de produção ou Neon foi acessado.
- Nenhum workflow foi executado.
- Nenhum projeto VB6/C#/Python foi modificado.
- Nenhum build ou teste foi executado.

## 7. Decisão

**HOLD — versão candidata identificada; registros de função ainda não recuperados.** O log aponta Ghidra 12.2_PUBLIC e os hashes agora fixam a identidade do projeto/banco preservado. A próxima etapa depende de validação de leitura em cópia isolada e extração explícita dos metadados de funções e instruções.
