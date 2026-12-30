# AUD-75 — Origem observável do código Situacao=0 em cópia de programação — 2026-12-24

## Evidência adicional
A revisão do corpo SQL de `dbo.sp_CopiaProgramacao` recuperado em `decompiler/SQL/scripts/dbo.sp_CopiaProgramacao.StoredProcedure.sql` mostra inserção de nova linha em `Programacao`, copiando os parâmetros da programação-base, avançando `Data` em um dia e definindo explicitamente a coluna `Situacao` com literal `0`.

Trecho funcional:
```sql
INSERT INTO Programacao (..., Fl_HabilitarPreVenda, Situacao)
SELECT ..., Fl_HabilitarPreVenda, 0
FROM Programacao
WHERE dbo.f_RetornaData(Data) = @Dt_Base
ORDER BY Data
```

## Interpretação segura
- Há evidência de que a rotina de cópia cria programações com `Situacao=0`.
- Isso não prova que o código 0 seja a descrição "ativa", "pendente" ou qualquer outro rótulo específico.
- A consulta de `cboProgramacao` filtra `Situacao <> 2`, logo as linhas criadas com 0 não são excluídas por esse filtro.
- O esquema da tabela de descrição confirma apenas a relação por chave e o campo textual; o snapshot SQL não contém linhas-semente de `DescSituacaoProgramacao`.

## Estado da pendência
A semântica dos códigos de situação continua sem resolução. A evidência nova restringe um comportamento de escrita (cópia produz 0), mas não substitui dados reais da tabela de domínio nem uma fonte de negócio que documente os rótulos.

## Próxima validação segura
Obter os registros de `DescSituacaoProgramacao` e `Programacao` de backup/cópia autorizada, ou outra fonte de versão comprovada. Não consultar nem alterar os bancos originais para preencher essa lacuna.

## Integridade
Análise estática do script recuperado. Nenhum banco foi consultado ou modificado nesta etapa.
