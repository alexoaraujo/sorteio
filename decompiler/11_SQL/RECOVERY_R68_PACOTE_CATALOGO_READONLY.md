# R68 — pacote de extração read-only do catálogo SQL

Data: 2026-12-21  
Branch: `decompiler`

## Artefato criado

`decompiler/11_SQL/EXTRAIR_CONTRATOS_PROCEDURES_READONLY.sql`

O script consulta apenas metadados de catálogo:
- identidade da base e versão do SQL Server;
- nomes e definições disponíveis das procedures de interesse;
- parâmetros físicos (tipo, direção, tamanho, precisão e escala);
- colunas das tabelas operacionais;
- índices, chaves estrangeiras e triggers.

Não contém DML, não executa procedures, não anexa banco, não altera objetos e não lê linhas de jogadores. Deve ser executado somente em uma cópia isolada/restaurada da base correta. Se a definição estiver criptografada ou faltar permissão VIEW DEFINITION, o resultado pode vir NULL/incompleto.

## Por que é necessário

O inventário anterior do MDF reporta zero procedures exportadas, zero páginas de dados e ausência do arquivo de log correspondente. O contrato cliente de `sp_SORTEIO` está recuperado, mas a persistência e semântica server-side permanecem desconhecidas.

## Como usar quando houver uma restauração isolada

1. Abrir uma sessão com permissão de leitura de catálogo.
2. Selecionar a base restaurada correta.
3. Executar o script e salvar os seis conjuntos de resultados.
4. Remover nomes de usuários/servidores e quaisquer dados sensíveis antes de compartilhar.
5. Não executar em produção nem sobre MDF/LDF originais.

## Resultado

R68 prepara o próximo artefato de evidência, mas não desbloqueia a implementação SQL até que seja fornecido o resultado de uma restauração/cópia correspondente ao build.
