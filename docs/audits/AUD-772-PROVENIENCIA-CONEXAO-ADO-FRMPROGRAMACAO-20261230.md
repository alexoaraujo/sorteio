# AUD-772 — Proveniência da conexão ADO usada por frmProgramacao — 2026-12-30

## Objetivo

Resolver a origem do objeto `Connection15` atribuído a `Recordset15.ActiveConnection` em `Abre_rsGrid`, sem revelar conteúdo de connection string nem abrir conexão.

## Fontes

- `qryBINGO.bas`, blob `9611d8c76bc6657c6c6f2aab93a6e7615ff6b147`.
- `frmProgramacao.frm`, blob `42e535ab11414f132102f91edf6b1a81dade9f61`.
- `ADO_25_RECEPTORES_V2.csv`, blob `57bda4990ce701c9e81971296f50f6848a29091d`.
- `ADO_25_CALLS_PE_V2.csv`, blob `d8803c3c455efd3f4e38e4e42a44f64538f98e40`.
- `ADO_25_VTABLE_INTEGRAL.csv`, blob `ddef51f603805b2952323d0000534cd64e580215`.

## Criação e configuração do objeto global

Em `Proc_11_16_4ACC40`:
1. `004ACCB4–004ACCC4` cria/reutiliza o objeto global `004DC0A8` por `__vbaNew2`, usando a classe referenciada por `00419654).
2. `004ACCEA–004ACD17` atribui `Provider = "SQLOLEDB"` pelo slot +84h.
3. `004ACD65–004ACD7B` atribui `ConnectionString` pelo slot +24h, usando o conteúdo global `004DC0AC`.
4. `004ACDC3–004ACDE3` chama `Connection15.Open` pelo slot +50h, com os argumentos opcionais visíveis no stack.
5. `004ACE41` consulta `Connection15.State` pelo slot +88h.

O manifesto ADO confirma os membros e o IID `Connection15` nos callsites correspondentes. O helper `00485DD0` é chamado antes da configuração; seu efeito completo ainda requer auditoria própria.

O valor de `004DC0AC` não é reproduzido neste relatório. A auditoria identifica somente que o connection string é lido de um global e passado ao setter ConnectionString.

## Uso em Abre_rsGrid

Em `Proc_10_16_49BB10`:
- `0049BB87–0049BB9C` cria um objeto Recordset local;
- `0049BBC1–0049BC46` carrega o objeto global `004DC0A8` como Variant `VT_DISPATCH` e atribui-o a `Recordset15.ActiveConnection` (+2Ch);
- depois configura:
  - `CursorLocation = 3` (+F0h), valor compatível com `adUseClient`;
  - `CursorType = 1` (+4Ch), valor compatível com `adOpenKeyset`;
  - `LockType = 4` (+5Ch), valor compatível com `adLockBatchOptimistic);
- em seguida configura Source/Open e atribui o Recordset a `Me+34h`.

A cadeia liga o Recordset usado por `cmdProcessar` à conexão global `Connection15`.

## Contrato estático consolidado

| Propriedade/método | Slot | Valor/argumento |
|---|---:|---|
| Connection15.Provider | +84h | `SQLOLEDB` |
| Connection15.ConnectionString | +24h | global `004DC0AC` (conteúdo não reproduzido) |
| Connection15.Open | +50h | chamada estática observada |
| Connection15.State | +88h | leitura após Open |
| Recordset15.ActiveConnection | +2Ch | global Connection15 `004DC0A8` |
| Recordset15.CursorLocation | +F0h | 3 (`adUseClient`) |
| Recordset15.CursorType | +4Ch | 1 (`adOpenKeyset`) |
| Recordset15.LockType | +5Ch | 4 (`adLockBatchOptimistic`) |
| Recordset15.Source | +70h | SQL SELECT |
| Recordset15.Open | +A0h | Source previamente atribuído |

## Conclusão e limites

A proveniência do receptor ADO está estaticamente resolvida: o Recordset de `frmProgramacao` usa a conexão global `Connection15` `004DC0A8`, configurada com provider SQLOLEDB e ConnectionString oriunda de `004DC0AC`.

Não se afirma que a conexão abriu com sucesso, que o servidor foi alcançado, que a string representa um ambiente específico ou que qualquer operação foi persistida. O conteúdo da connection string não é copiado nem divulgado.

## Próximas ações

1. Auditar `00485DD0` para identificar a origem do valor carregado em `004DC0AC`, mantendo segredo de credenciais/host.
2. Inspecionar o tratamento de HRESULT e State sem abrir conexão.
3. Correlacionar o global `004DC0A8` com os outros consumidores ADO do projeto.
4. Manter a classificação de execução e persistência como não observadas.

## Salvaguardas

Somente leitura de listagens e contratos ADO. Nenhuma conexão foi aberta, nenhum connection string foi reproduzido, nenhum SQL foi executado e nenhum banco foi acessado. Nenhum binário/COM/typelib foi carregado.
