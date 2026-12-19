# AC-R34 — rastreamento dos campos +0x48 e +0x4C

Data: 2026-12-19  
Branch: decompiler  
Binário: `decompiler/utilitários/AlteraConfig.exe`  
Blob Git do PE: `4d85f6841e39be69c224c310b01ce9cf9d3063e3`  
Fonte analisada: `decompiler/vb decompiler/REFERENCIAS/Projeto_AlteraConfig/frmConfigura.frm`

## 1. Escopo

Prosseguir a partir de AC-R33, rastreando os campos do objeto recebido em `arg_8` que são exportados no SAFEARRAY de propriedades:
- `+0x48` — `AbreDialogoImpressao`;
- `+0x4C` — `ImprimeNotaAbaixoColorida`.

Não confundir offsets do objeto de configuração com slots de vtable/objetos COM, nem atribuir acessos ao EVENT_SINK sem provar a identidade do receptor.

## 2. Evidência positiva no construtor

Em `Proc_0_6_40B130`:
- `0x0040B210`: `mov ebx, arg_8`, estabelece a base usada na construção;
- `0x0040B3C8`: `lea edx, [ebx+0x48]`; endereço armazenado no descritor ByRef do elemento 11;
- `0x0040B3D6`: descritor `0x4008`;
- `0x0040B422`: `lea eax, [ebx+0x4C]`; endereço armazenado no descritor ByRef do elemento 13;
- `0x0040B433`: descritor `0x4008`;
- elemento 10 nomeado `AbreDialogoImpressao` em `0x0040B3F5`;
- elemento 12 nomeado `ImprimeNotaAbaixoColorida` em `0x0040B3F5` (a instrução seguinte registra o BSTR do nome).

A sequência demonstra que o construtor publica referências ByRef aos dois campos, pareadas com os nomes de propriedade no SAFEARRAY.

## 3. Busca por consumidores independentes

A busca textual integral no arquivo desassemblado encontrou uma ocorrência de cada nome de propriedade, ambas dentro do construtor:
- `AbreDialogoImpressao`: 1 ocorrência;
- `ImprimeNotaAbaixoColorida`: 1 ocorrência.

Não foi localizado nesse arquivo outro uso textual que possa ser atribuído com segurança aos campos. Isso é um resultado negativo limitado ao artefato pesquisado: não prova ausência de acessos indiretos, dispatch VB6, chamadas por ponteiro, consumidores em módulos externos ou código runtime.

A busca de código GitHub pelos nomes e pelo endereço `0x0040B130` não retornou resultados utilizáveis. Como o mecanismo de busca não cobre necessariamente o binário nem todas as referências da branch, esse resultado não é prova de ausência.

## 4. Invocação e consumidor do Variant

Continuam pendentes:
- descritor/tabela de procedimentos que invoca `Proc_0_6_40B130`;
- dispatcher/runtime que consome o Variant global `0x0040E038`;
- leitores e escritores independentes dos campos +0x48/+0x4C;
- identidade do objeto receptor em qualquer caminho COM relacionado.

O único xref literal já confirmado para `0x0040E038` continua sendo a publicação por `__vbaVarMove` em `0x0040B589` (AC-R32/R33).

## 5. Estado e próxima etapa

Estado: `PARTIAL`.

| Questão | Estado |
|---|---|
| Proveniência de +0x48 no construtor | Confirmada |
| Proveniência de +0x4C no construtor | Confirmada |
| Associação nome/campo no SAFEARRAY | Confirmada |
| Leitor/escritor independente de +0x48 | Pendente |
| Leitor/escritor independente de +0x4C | Pendente |
| Invocador/dispatcher do construtor | Pendente |
| Consumidor de `0x0040E038` | Pendente |
| Ligação com EVENT_SINK | Não demonstrada |

Próximo: AC-R35 — rastrear `PathFotos` (+0x50), mantendo em paralelo a busca pelo descritor/dispatcher e sem reclassificar evidência estrutural como equivalência semântica.

Preservação: análise somente leitura. Nenhum binário/DLL foi modificado, executado ou compilado; Registro do Windows não foi acessado.
