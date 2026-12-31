# AUD-749 — Inspeção dos quatro destinos do callgraph frmProgramacao — 2026-12-30

## Objetivo

Ler os corpos estáticos dos quatro destinos VA identificados em AUD-748 para separar rotinas de formatação, configuração de interface, construção textual SQL e inicialização de grid. Nenhum destino foi executado.

## Fontes

| Fonte | Blob SHA |
|---|---|
| `RotinasSQL.bas` export | `6d8ccbe283da7e64dede0a414430e454f155a427` |
| `qryBINGO.bas` export | `9611d8c76bc6657c6c6f2aab93a6e7615ff6b147` |
| `frmProgramacao.frm` export | `42e535ab11414f132102f91edf6b1a81dade9f61` |
| `PE_MAP_A_1.txt` | `663f2b98fdd484877a9d7ca879ceb5c57a917616` |
| `PE_MAP_A_4.txt` | `92ff3404ef28e7f55b61e9ac1e370f90ddce33ef` |
| `PE_MAP_B_2.txt` | `9e2c49d69c4e3cfd4d577515b14b56fe16739a29` |

## Destinos e evidência textual

### 004833F0 — RotinasSQL.Proc_3_1_4833F0

- Assinatura de listagem: `Private Sub Proc_3_1_4833F0() '4833F0`.
- Linhas 1554–1853 do export.
- Strings estáticas observadas: `hhmmss`, `mm/dd/yyyy hh:mm:ss`, `mm/dd/yyyy`, `FormataData`, `RotinasSQL`.
- Chamadas runtime visíveis incluem conversão/formatação de Variant e BSTR (`rtcVarFromFormatVar`, `rtcR8ValFromBstr`, `__vbaStrCopy`) e acessor de objeto em `[eax+1Ch]` / `[ecx+44h]`.

**Leitura limitada:** o conteúdo é compatível com formatação/conversão de data/hora, não com uma operação SQL por si só. O nome do módulo `RotinasSQL` não deve levar a classificar toda rotina do módulo como SQL. O chamador `cmdAtualizar` faz duas chamadas para esse mesmo VA.

### 00481A90 — RotinasSQL.Proc_3_0_481A90

- Assinatura: `Private Sub Proc_3_0_481A90() '481A90`.
- Linhas 2–1552 do export.
- Strings observadas incluem `ConnectionOptions`, `SelectTypeRow`, `TRUEDBGRID`, `TDBGRID`, `AlternatingRowStyle`, `EvenRowStyle`, `BackColor`, `BackColorOdd`, `ForeColorEven`, `StyleSets`, `Picture`, `AlignmentPicture`, `Columns`, `Fundo0`, `ConfiguraFormSQL`.
- A listagem contém chamadas tardias a propriedades/métodos, iteração de coleções e setters de propriedades. Não foi observado no trecho analisado texto SQL de consulta ou chamada explícita `Execute`.

**Leitura limitada:** rotina extensa de configuração de propriedades/coleções de controles/grade e configuração associada a SQL. A identidade de cada objeto/DISPID não está toda resolvida. O chamador `Form_Load` é que fornece o contexto de inicialização do formulário.

### 004AE990 — qryBINGO.Proc_11_19_4AE990

- Assinatura: `Private Sub Proc_11_19_4AE990() '4AE990`.
- Linhas 20344–21184 do export.
- Strings observadas: `fSQL`, `Rotinas`, `HH:MM:SS`, `yyyy-mm-dd`, `00:00:00`, separadores e `Null`.
- Operações observadas incluem concatenação e substituição de strings (`__vbaStrCat`, `rtcReplace`), leitura de argumentos Variant/array e formatação/conversão de valores.
- No trecho correlacionado, não há callgraph de ADO/Connection.Execute associado a esse VA.

**Leitura limitada:** função de transformação/formatação textual chamada pelo procedimento `cmdProcessar`. O literal `fSQL` sugere contexto de formatação SQL, mas não prova execução de comando nem identifica o texto final de toda chamada sem examinar os argumentos concretos.

### 0049BB10 — frmProgramacao.Proc_10_16_49BB10

- Assinatura: `Private Sub Proc_10_16_49BB10() '49BB10`.
- Linhas 12143–14430 do export.
- Strings SQL explícitas:
  - `Select Top 0 * From Programacao`
  - `Select * From Programacao `
  - `Where Data >= `
  - ` and `
  - `Data <= `
  - `Order By Data`
- Outros nomes/textos: `Fl_Inconsistente`, `Abre_rsGrid`, `frmProgramacao`.
- A listagem mostra concatenação de strings, criação de objetos, acessores COM, coerções Variant e sequência extensa de chamadas de interface/objeto.

**Leitura limitada:** rotina associada à inicialização/abertura da grade de programação, montando pelo menos dois formatos de SELECT e filtros por data. A existência do texto SQL não prova que cada ramo executa o SELECT; a execução efetiva e o objeto de conexão/recordset precisam ser correlacionados aos slots e às chamadas de destino. Nenhum SQL foi executado.

## Reinterpretação do grafo de AUD-748

| Origem | Destino | Evidência semântica estática disponível | Próximo limite |
|---|---|---|---|
| `cmdAtualizar` → `004833F0` (2 callsites) | Conversão/formatação de data/hora | Literais de formato e chamadas de conversão | Resolver argumentos e efeitos do accessor |
| `cmdProcessar` → `004AE990` | Formatação/transformação textual | `fSQL`, concatenação, Replace, Variant/arrays | Resolver argumentos e texto produzido por cada chamada |
| `Form_Load` → `00481A90` | Configuração de grade/controles | Propriedades e coleções TDBGRID | Resolver objetos e DISPID |
| `Form_Load` → `0049BB10` (slot +738h) | Montagem de SELECT e grade | Strings SQL e Abre_rsGrid | Resolver slot +738h e comprovar caminho de execução |
| Os quatro procedimentos → `004D89D0` | Tratamento/diagnóstico compartilhado | Módulo modVBGuard e listagem dedicada | Separar caminho normal de exceção |

## Pendências de reconstrução

1. Recuperar argumentos efetivos nos callsites para `004833F0` e confirmar se as duas chamadas formatam valores diferentes.
2. Reconstituir a assinatura lógica de `004AE990` a partir do ABI Variant/array; não usar apenas o nome `fSQL`.
3. Correlacionar os acessores de `00481A90` com os descritores dos controles e typelibs já inventariados, mantendo DISPID sem resolução quando faltar evidência.
4. Correlacionar o slot +738h com MethodLinks e o receptor concreto; só então associar a chamada de Form_Load a `0049BB10`.
5. Em `0049BB10`, mapear ramos que apenas montam o SELECT, ramos que chamam `Abre_rsGrid` e os copybacks; sem executar a consulta.
6. Manter os nomes UnknownEvent originais e os quatro candidatos lexicais de AUD-748 em coluna separada.

## Conclusão

A inspeção dos destinos melhora a semântica estática do callgraph: duas arestas de `cmdAtualizar` apontam para formatação de data/hora; `cmdProcessar` aponta para transformação textual Variant/SQL; `Form_Load` aponta para configuração de grade e para uma rotina que monta SELECTs de `Programacao`. Isso ainda não equivale a reconstrução integral dos quatro eventos: receptores, argumentos, ramos, efeitos de interface e execução ADO permanecem parcialmente não resolvidos.

## Salvaguardas

Somente leitura de listagens e mapas PE textuais. Nenhum binário/COM foi carregado; nenhum banco foi acessado e nenhum SQL foi executado. A análise não altera fontes originais.
