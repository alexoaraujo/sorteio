# SORTEIO — Auditoria PEOS

Auditoria técnica READ-ONLY de software legado de sorteios, bingo e jogos.

**Escopo:** executável VB6, código descompilado, bibliotecas DLL/OCX/TLB, componentes COM/ActiveX e esquemas SQL históricos. Este projeto não é infraestrutura de votação eleitoral.

## Baseline

- Repositório: alexoaraujo/sorteio
- Branch original: main
- Commit de referência: 6d71e2628338a35b9429853f365157162c76d6c9
- Inventário: 39 arquivos, 20.706.438 bytes
- Ambiente: análise estática; nenhum executável original foi executado ou alterado.

## Documentação da auditoria

- [Painel e estado atual](docs/audit/README.md)
- [Baseline e proveniência](docs/audit/BASELINE.md)
- [Repositório histórico relacionado](docs/audit/RELATED-REPOSITORY.md)
- [Algoritmo de sorteio e BolasRodada](docs/audit/SORTEIO-ALGORITHM.md)
- [Esquemas SQL](docs/audit/SQL-SCHEMAS.md)
- [Dependências SQL recuperadas](docs/audit/SQL-DEPENDENCIES.csv)
- [COM/ActiveX, OCX, DLL e TLB](docs/audit/COM-ACTIVEX.md)
- [Matriz PEOS](docs/audit/PEOS-MATRIX.md)
- [Próximos gates](docs/audit/NEXT-STEPS.md)
- [Histórico de evidências](docs/audit/CHANGELOG.md)
- [Manifesto de arquivos](docs/audit/FILE-MANIFEST.csv)
- [Registro de evidências](docs/audit/EVIDENCE-REGISTER.csv)
- [Inventário de 62 objetos SQL](docs/audit/SQL-OBJECTS.csv)
- [Parâmetros ADO recuperados](docs/audit/SQL-PARAMETERS.csv)
- [Contrato ADO de sp_SORTEIO — sete parâmetros](docs/audit/SP-SORTEIO-ADO-PARAMETERS.csv)
- [Inventário de fragmentos SQL inline](docs/audit/SQL-STATEMENTS.csv)
- [Mapa de binders ADO/procedures](docs/audit/SQL-BINDERS.csv)
- [Observações de segurança](docs/audit/SECURITY-OBSERVATIONS.md)
- [Mapa de estado COM do sorteio](docs/audit/SORTEIO-STATE.csv)

## P0 atual — binder qryBINGO / sp_SORTEIO

- ADO Command.Execute confirmado estaticamente nos VAs 0x0049FC95 e 0x004A08EB.
- Sete parâmetros reconstruídos: três Input e quatro Output; os quatro Outputs são lidos após Execute.
- O export dbBingo.sql disponível não contém o corpo de sp_SORTEIO. A execução ADO não prova DML em BolasRodada, geração de Chave ou derivação de BolaNum.
- Próximo gate: rastrear o copyback/coerção dos quatro Outputs e recuperar o corpo T-SQL histórico. Auditoria permanece READ-ONLY.

## Governança

A documentação é publicada na branch independente **audit/sorteio-readonly-20261212**. A branch main e todos os arquivos originais permanecem intocados. Nenhuma PR será integrada sem autorização específica.

Toda conclusão é classificada como observada, parcial, bloqueada ou não testada. A existência de uma tabela, string, nome de método ou componente não é tratada como prova de execução ou equivalência funcional.
