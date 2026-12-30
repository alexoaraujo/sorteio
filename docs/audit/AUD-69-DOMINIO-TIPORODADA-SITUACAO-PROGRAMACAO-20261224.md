# AUD-69 — Domínio de TipoRodada e situação da programação

Data: 2026-12-24  
Escopo: reconciliação estática entre rotina recuperada, equivalência VB6 e DDL SQL. Somente leitura.

## 1. TipoRodada: mapeamento recuperado

A rotina Proc_5_2_4872C0 em basRotinasBingo.bas implementa Select Case explícito para TipoRodada:

| Código | Descrição |
|---:|---|
| 0 | Teste |
| 1 | Especial |
| 2 | Padrão |
| 3 | Prêmio Garantido |
| 4 | Especial (Prêmio Garantido) |
| demais | descrição vazia no caminho recuperado |

A mesma tabela de equivalência aparece em basEquivRotinasBingo.bas, com verificações para os cinco códigos e para valores -1 e 5 sem descrição. Isso confirma o domínio funcional observado, sem inferir valores adicionais.

## 2. Situação da programação: ainda sem enumeração

A consulta Proc_11_8_4A7190 usa LEFT JOIN DescSituacaoProgramacao e filtra Situacao <> 2. O DDL recuperado define Cd_SituacaoProgramacao int NOT NULL como chave primária e Descricao varchar(30) NOT NULL. Não há INSERT/seed de dados recuperado no conjunto SQL consultado.

A busca textual nos fontes recuperados encontrou a consulta e referências ao nome da tabela, mas não uma rotina equivalente a Select Case para Cd_SituacaoProgramacao nem dados de carga. Assim, o valor 2 é comprovadamente excluído da lista de próximas programações, mas sua descrição semântica não está comprovada. Não rotular como cancelada, concluída ou qualquer outro estado sem dados reais.

## 3. Impacto na reconstrução

- O domínio TipoRodada pode ser implementado com os cinco códigos comprovados e fallback explícito para desconhecido.
- A descrição de situação deve continuar vindo do LEFT JOIN/tabela de domínio; não codificar enumeração presumida.
- Preservar LEFT JOIN para não eliminar programação caso falte descrição.
- O filtro legado Situacao <> 2 deve ser reproduzido até que uma regra de negócio versionada determine mudança.
- A tela deve tolerar descrição nula/ausente sem corromper ID_Programacao ou Cd_Rodada.

## 4. Próxima coleta

A próxima evidência necessária é uma leitura somente de catálogo/dados da tabela DescSituacaoProgramacao em cópia autorizada ou backup restaurado de dbBingo da mesma versão. A consulta deve retornar Cd_SituacaoProgramacao e Descricao, além de versão/data de origem. Não consultar nem alterar bancos originais nesta etapa.

## 5. Integridade

Nenhuma escrita SQL foi executada. Nenhum banco original, executável, ActiveX ou registro COM foi modificado. Este relatório não certifica build nem equivalência funcional integral.
