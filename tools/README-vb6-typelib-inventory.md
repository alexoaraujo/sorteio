# Inventário estático de TypeLib MSFT

Ferramenta genérica para examinar recursos TYPELIB/MSFT embutidos em PE (OCX/DLL), somente por leitura de bytes. Não usa LoadLibrary, COM, regsvr32, registro, execução ou instanciação de controles.

## Uso

```powershell
python tools/vb6_typelib_inventory.py --binary TDBNumber=Sorteio/tinumb6.ocx --binary TDBDate=Sorteio/tidate6.ocx --binary TDBTime=Sorteio/titime6.ocx --binary DataWidgets=Sorteio/ssdw3bo.ocx --out build/typelib-inventory
```

Saídas:
- typelib-inventory.json: recursos, SHA-256, TypeInfo/IID e membros.
- typelib-members.csv: uma linha por membro, com DISPID, invkind, offset de vtable, retorno e parâmetros.

function_count_parsed deve ser comparado com function_count_declared. Diferenças exigem revisão do layout/versão MSFT antes de usar os resultados. Tipos definidos pelo usuário, aliases, parâmetros opcionais e flags são representações estruturais; não equivalem a uma assinatura VB6 confirmada.

## Testes

```powershell
python -m unittest tools.tests.test_vb6_typelib_inventory -v
python -m unittest discover -s tools/tests -v
```

## Limites e segurança

- Não executa nem carrega EXE/DLL/OCX/TLB.
- Não registra nem instancia componentes COM.
- Não acessa banco de dados.
- O parser identifica recursos MSFT e lê tabelas TypeInfo/membros; não prova que o controle era usado em runtime.
- DISPID/invkind extraídos devem ser correlacionados com callsites e interfaces corretas antes de atribuir semântica.
- Formatos MSFT podem variar; qualquer parse truncado/inconsistente deve ser tratado como pendência, não preenchido por heurística.

## Estado experimental (AUD-780/AUD-781)

A ferramenta ainda não foi executada no Windows nem passou pela suíte de testes. A inspeção independente por bytes localizou recursos MSFT nos três OCX True DBInput e em `ssdw3bo.ocx`; os TypeInfo de `ITDBNumber`, `ITDBDate` e `ITDBTime` tiveram contagens de funções coincidentes e os membros `Value`/`Text` foram extraídos. No TypeInfo `_DSSDBCombo`, embora a contagem de funções coincida, a resolução de nomes de membros ficou desalinhada. Portanto, **não use os nomes de membros emitidos para interfaces DataWidgets como evidência** até corrigir o tratamento de segmentos/offsets e adicionar fixture. Contagens coincidentes não garantem que cada nome/DISPID/assinatura esteja correto.

Consulte `docs/audits/AUD-780-INVENTARIO-BINARIOS-TYPELIB-ESTADO-VALIDACAO-20261231.md` e `docs/audits/AUD-781-EXTRACAO-TYPELIB-TRUE-DBINPUT-LATEBOUND-20261231.md` para hashes, interfaces e limites. A ferramenta permanece protótipo de análise estática; não instancia COM nem carrega OCX.
