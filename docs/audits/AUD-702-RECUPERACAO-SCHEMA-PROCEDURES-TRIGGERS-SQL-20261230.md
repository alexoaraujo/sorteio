# AUD-702 — Recuperação do schema, procedures e triggers SQL em outra branch

Data: 2026-12-30  
Branch de registro: `docs/aud-242-form-descriptor-20261228`  
Branch-fonte dos scripts SQL: `work/full-schema-legacy-regressions-20261223`  
Commit-fonte: `ca5f212fb0d9b95e4294bb74d9959f9de70c1786`

## 1. Descoberta

A inspeção da árvore da branch-fonte encontrou 266 artefatos em `decompiler/SQL/scripts/`, incluindo 161 definições de tabelas, 41 procedures, 8 views, 5 funções, 2 rules e 4 tipos definidos pelo usuário. Existem também 31 arquivos de triggers preservados no diretório `triggers_original/` (fora da contagem dos 266 itens acima).

O schema completo está em:

- `decompiler/SQL/scripts/schema_dbBingo_2004.sql`
- blob Git: `bd9ee06d43ce9c04a6534a5e85ca7847bfb5edb2`
- SHA-256 documentado em R100: `58e9ad380095b5b29ccb3a1aec01b623346d472a49aed33c6ae2a2520516413d`
- tamanho: 292.524 bytes
- 5.669 linhas
- cabeçalho/DDL usa `USE [dbBingo]`.

O relatório R100 documenta que este arquivo foi instalado em uma instância SQL Server 2022 descartável, não no banco original, com 161 tabelas, 41 procedures, 4 views locais e dependências externas de views ignoradas. A execução foi feita em cópia descartável.

## 2. Procedures com corpo disponível

Há 41 arquivos `dbo.*.StoredProcedure.sql`. Foram lidos integralmente, entre outros:

- `dbo.sp_SORTEIO.StoredProcedure.sql` (blob `af78b61a4615bdac3428502ca7d1c13f6d5cc490`);
- `dbo.sp_SORTEIO_Ganhadores.StoredProcedure.sql` (blob `b6dab9661aa2141b6ab7c4e8f392bbde166bb8e8`);
- `dbo.sp_InterrompeRodada.StoredProcedure.sql` (blob `59a13c04019f6b64aae30b073be731d9b5217324`);
- `dbo.sp_FinalizaRodada.StoredProcedure.sql` (blob `1530ac03c614f0c69a0d90f904af35d07233edce`);
- `dbo.sp_NovaRodada.StoredProcedure.sql` (blob `94ff1f71e923c0c228625235be6024d680927270`).

O corpo de `sp_SORTEIO` confirma a chamada a `sp_SORTEIO_Ganhadores` com quatro parâmetros OUTPUT. O corpo de `sp_SORTEIO_Ganhadores` documenta transições de status, critérios de vencedores, atualizações de `Rodadas`, inserções em `GanhadoresRodada` e valor de `FimRodada`. Esses corpos agora podem ser comparados com os binders VB6 e adapters, sem inferir os comportamentos a partir apenas dos nomes.

## 3. Triggers extraídos da origem

`decompiler/SQL/scripts/triggers_original/README.md` afirma que as 31 definições ativas foram extraídas por consultas read-only a `sys.triggers/sys.sql_modules` de `dbBingo_Origem_2004` em 2026-12-23. Cada arquivo preserva definição, opções ANSI_NULLS/QUOTED_IDENTIFIER e SHA-256 original; os scripts contêm guarda explícita `USE dbBingo` para a cópia de teste e alertam para nunca executar contra `dbBingo_Origem_2004`.

O subset principal de quatro triggers de rodada/cartelas e três triggers downstream de vendas/prêmios têm documentação separada. A própria documentação limita os testes comportamentais a subconjuntos e cenários específicos; as 24 triggers restantes têm fonte preservada e inventário de dependências, sem validação comportamental completa.

## 4. Limite de proveniência — não declarar ainda “export original completo”

É necessário separar três fatos:

1. O catálogo de 2026-12-15 da identidade `dbBingo_Origem_2004` (AUD-700) declara 41 procedures, 31 triggers, 8 views e 5 funções, mas seu PAYLOAD estava truncado e nenhum dos 85 corpos de módulos foi integralmente recuperado naquele export.
2. O schema `schema_dbBingo_2004.sql` e os 41 arquivos de procedures estão versionados na branch `work/full-schema-legacy-regressions-20261223`, mas são scripts com `USE dbBingo`. R99/R100 identificam a cópia descartável `dbBingo` como ambiente de reprodução e dizem expressamente que o original `dbBingo_origem_2004` não foi alterado. A evidência examinada não prova que os corpos das 41 procedures sejam byte a byte os mesmos corpos existentes na origem de 2004.
3. Em contraste, o README de `triggers_original/` afirma extração read-only das 31 triggers diretamente de `dbBingo_Origem_2004` em 2026-12-23, com hashes SHA-256 originais.

Portanto, há um schema completo de teste/cópia e corpos de 41 procedures disponíveis, além de 31 triggers extraídas da identidade de origem. Ainda não é correto classificar o conjunto inteiro como dump original integral de `dbBingo_Origem_2004` sem manifesto de origem que ligue cada corpo de procedure ao banco de origem.

## 5. Continuidade técnica

- Cruzar as 41 procedures com o catálogo de parâmetros e com os callsites/binders VB6 por assinatura e semântica.
- Usar os hashes e definições das 31 triggers para correlacionar os efeitos indiretos sobre rodada, cartelas, vendas e prêmios.
- Resolver a proveniência das procedures com comparação de hashes/definições reexportadas diretamente da origem, caso exista acesso autorizado e export offline. Não executar o script de extração nesta auditoria.
- Não aplicar correções ao SQL legado nem portar a lógica para C#/Python até terminar a comparação de versão, dependências e contratos.
- Não instalar scripts SQL, não conectar ao banco e não executar binários/OCX/ActiveX.

## 6. Identidade dos artefatos VB6/COM entre branches

Os blobs seguintes são idênticos entre `audit/dbbingo-origem-2004-20261215` (commit `676640f6769edf5c572ab3751fb934d3bc69eaf7`) e `work/full-schema-legacy-regressions-20261223` (commit `ca5f212fb0d9b95e4294bb74d9959f9de70c1786`):

- `Project.vbp`: `5f34802f65a5151aefb7590bd5e0eb95fcc8f1c0`;
- `frmSorteioRandomico.frm`: `325dc3fa76db877deacc3b7f3f4dc51d362e2840`;
- `frmSorteioRandomico.frx`: `31131ad6ae2b9c251ee160c739b4c26f6fc93779`;
- `COM/TYPELIBS.md`: `54ded4d05dae65dcf52ee98a04408dc66ca02427`;
- `MSDERUN_TYPELIB_1_1033.tlb`: `ea3a650f3a6a9c704f2cbe5da4e64f99b033053b`.

Isso confirma identidade byte a byte desses blobs entre as duas branches, não sua autoria original.

## Conclusão

A lacuna SQL foi reduzida substancialmente: os 41 corpos de procedures e o schema completo da cópia de teste estão versionados; as 31 triggers têm documentação explícita de extração da origem com hashes. O que permanece em aberto é a comprovação de identidade/versionamento dos corpos das procedures contra a base original de 2004. Nenhum banco ou binário foi acessado/executado nesta análise.
