# basSenhaMes ↔ frmSenhaMes — evidência primária do fluxo de interface

Date: 2026-12-23
Branch: `work/bassenhames-update-cfg-20261223`
Scope: leitura estática de exports recuperados; nenhum executável, runtime VB6, COM ou banco foi executado.

## 1. Artefatos efetivamente localizados

- `D:\\Ghidra_Loto\\Nova pasta\\frmSenhaMes.frm`: export do formulário, 668 linhas, 35.783 bytes. Contém designer e listings x86 completos dos três procedimentos.
- `D:\\Ghidra_Loto\\Nova pasta\\basSenhaMes.bas`: listing x86 recuperado de `basSenhaMes`, 6.277 linhas.
- `D:\\Ghidra_Loto\\Nova pasta (2)\\basSenhaMes.bas`: export em pseudocódigo, 814 linhas, usado somente como leitura auxiliar do call-site.
- `RECOVERY_R63_MAPA_ESTRUTURAL_BASSENHAMES.md`: inventário estrutural anterior, coerente com os artefatos acima.

O arquivo `.frm` é um export de decompilação, não o fonte VB6 original. A listagem e as propriedades do designer foram lidas; não se executou nem recompilou o projeto.

## 2. Designer confirmado

O formulário declara:

- Nome: `frmSenhaMes`; legenda inicial: `Senha do Mês`.
- `BorderStyle = 3` (Fixed Dialog), sem maximizar/minimizar e centralizado na tela.
- Caixa de texto `txtSenha`, primeiro item na ordem de tabulação.
- Botão `cmdOK`, legenda `&OK`, segundo item na ordem de tabulação e botão padrão.
- Campo público `Tentativa As Integer`.
- Não há um botão Cancelar declarado no designer recuperado.

A propriedade Fixed Dialog descreve a moldura; não é, isoladamente, prova de modalidade. A modalidade é estabelecida pelo call-site da seção 4.

## 3. Comportamento dos eventos do formulário

### `Form_Load` — entrada `00490700`

A listagem x86 verifica o campo público `Tentativa`. Quando superior a 1, compõe uma legenda que inclui o número da tentativa e atualiza `Me.Caption`. Não há leitura do campo de texto nem decisão de aceitação nesse evento.

### `cmdOK_Click` — entrada `004902C0`

A sequência observável na listagem é:

1. Obtém o objeto de controle associado ao campo de texto.
2. Lê a propriedade `Text` de `txtSenha`.
3. Transfere o valor BSTR/Variant para o slot global de passagem `004DC180`.
4. Executa `Unload Me`.
5. Mantém o tratamento de erro e a limpeza de objetos/Variants gerados pelo VB6.

O evento do botão não contém a decisão de aceitação/rejeição. Ele coleta e devolve a entrada ao chamador. Este documento não registra o conteúdo digitado nem especifica o mecanismo proprietário que decide o resultado.

### `Proc_9_2_490AB0`

A listagem mostra preparação de um array auxiliar e uma propriedade identificada como `Tentativa`. A evidência disponível é compatível com código de suporte à serialização/PropertyBag do formulário; não se promove essa rotina a uma API de domínio.

## 4. Ligação com o módulo

No listing x86 de `basSenhaMes.bas`, o procedimento `Proc_8_2_48D730` contém o call-site em torno de `0048D965`:

- prepara a chamada de método do objeto de formulário;
- a chamada COM/vtable ocorre em `0048D965`, slot `+02B0h`;
- o pseudocódigo independente do mesmo módulo representa a chamada como `frmSenhaMes.Show 1, ...`, isto é, exibição modal (`1 = vbModal`);
- após o retorno do formulário, o fluxo do módulo retoma o controle do estado e da resposta.

Assim, a relação entre `Proc_8_2_48D730` e `frmSenhaMes` deixa de ser apenas uma associação inferida pelo nome: há um call-site primário no listing do módulo e uma leitura auxiliar de pseudocódigo que identifica o método como `Show 1`.

A sequência de decisão de autorização, os critérios de comparação e a política de tentativas permanecem deliberadamente fora deste documento. O limite documentado é a passagem da interface para o chamador.

## 5. Contrato não sensível para a reconstrução

Contrato proposto para o novo sistema, sem pretender reproduzir assinaturas VB6:

- Entrada da tela: contador de tentativa apenas para apresentação, quando aplicável.
- Ação principal: submeter o texto digitado a um serviço de aplicação.
- Saída: resultado tipado fornecido por provedor autorizado; a tela não decide autorização.
- Cancelamento/fechamento: representar como resultado distinto de submissão; o comportamento legado exato de fechamento sem clicar OK ainda precisa de confirmação específica.
- Segurança: não persistir texto secreto em estado de UI, logs, telemetria ou mensagens de erro.

O provedor autorizado permanece responsável pela decisão de autorização. Não se implementa, deriva ou contorna o algoritmo proprietário.

## 6. Matriz de evidências e lacunas

| Item | Estado | Evidência/limite |
|---|---|---|
| Designer e controles | Confirmado estaticamente | `frmSenhaMes.frm`, bloco inicial do designer |
| Título dependente de tentativa | Confirmado estaticamente | `Form_Load`, entrada `00490700` |
| Leitura de `txtSenha.Text` | Confirmado estaticamente | `cmdOK_Click`, entrada `004902C0` |
| Transferência ao slot global e unload | Confirmado estaticamente | Listagem x86 do evento |
| Chamador exibe o formulário modal | Confirmado por call-site + pseudocódigo | `0048D965`, slot `+02B0h`; pseudocódigo `Show 1` |
| Decisão de autorização | Fora do escopo operacional | Não documentar nem reconstruir o algoritmo |
| Fechamento por X/Esc e cancelamento | Pendente | Não há botão Cancelar; comportamento efetivo não foi exercitado |
| Equivalência runtime VB6/novo UI | Não demonstrada | Exige testes de contrato sintéticos e especificação aprovada |

## 7. Próximas verificações seguras

1. Inclusão de `frmSenhaMes.frm` no `Project.vbp`: confirmada por leitura estática.
2. Um call-site de exibição modal foi localizado em `Proc_8_2_48D730` (`0048D965`); a busca por instrução de slot encontrou também uma ocorrência em `modVBGuard.bas`, mas sem vínculo demonstrado com este formulário.
3. Exaustividade de callers alternativos e dispatches indiretos: ainda pendente; a busca textual não equivale a um grafo interprocedural completo.
4. Definir o contrato explícito de cancelamento/fechamento na nova UI com base em requisito aprovado, sem presumir o comportamento do VB6.
5. Criar testes sintéticos para abrir/fechar o diálogo, retorno de texto, cancelamento, provedor indisponível e falha de serviço.
6. Atualizar a matriz de rastreabilidade após revisão do call graph; não declarar equivalência funcional sem execução de testes autorizados.

## 8. Integridade e segurança

Não foi calculado hash criptográfico do export `.frm` nesta etapa; tamanho e contagem de linhas foram lidos por metadados do arquivo. Preservar o artefato original e calcular seu hash em ambiente de análise controlado antes de usá-lo como fixture versionada.

Nenhum executável legado, DLL, runtime VB6, componente COM ou banco foi iniciado, alterado ou consultado nesta etapa.
