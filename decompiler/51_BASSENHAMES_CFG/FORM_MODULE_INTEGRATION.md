# basSenhaMes ↔ frmSenhaMes — fluxo de integração e lacunas

Date: 2026-12-23
Branch: `work/bassenhames-update-cfg-20261223`
Scope: evidência estática; nenhum executável legado, runtime VB6, componente COM ou banco original foi executado.

## 1. Fronteiras dos objetos

O índice recuperado lista sete procedimentos em `basSenhaMes`:

- `Proc_8_0_489B40`
- `Proc_8_1_48D1E0`
- `Proc_8_2_48D730`
- `Proc_8_3_48DDD0`
- `Proc_8_4_48F4B0`
- `Proc_8_5_48F850`
- `Proc_8_6_48FEA0`

O objeto separado `frmSenhaMes` contém:

- `Form_Load` — `00490700`
- `cmdOK_Click` — `004902C0`
- `Proc_9_2_490AB0` — `00490AB0`

## 2. Evidência primária recuperada

Artefato `D:\\Ghidra_Loto\\Nova pasta\\frmSenhaMes.frm`: 668 linhas, 35.783 bytes. O export contém designer e listings x86 completos dos três procedimentos. É um export de decompilação, não o fonte VB6 original.

O `Project.vbp` examinado lista explicitamente `Form=frmSenhaMes.frm`, confirmando que o formulário integra o projeto legado.

O designer declara:
- título inicial `Senha do Mês`;
- `BorderStyle = 3` (Fixed Dialog), centralizado;
- campo `txtSenha`;
- botão padrão `cmdOK`, legenda `&OK`;
- campo público `Tentativa As Integer`;
- nenhum botão Cancelar declarado.

## 3. Comportamento dos eventos

### `Form_Load` — `00490700`

A listagem lê `Tentativa`; quando superior a 1, atualiza a legenda do formulário incluindo o número da tentativa. Não lê o texto digitado nem decide aceitação.

### `cmdOK_Click` — `004902C0`

A listagem x86 comprova a seguinte sequência:
1. obtém o controle `txtSenha`;
2. lê sua propriedade `Text`;
3. transfere o valor para o slot global de passagem `004DC180`;
4. executa `Unload Me`;
5. realiza limpeza de objetos/Variants e tratamento de erro VB6.

O evento coleta e devolve a entrada. A decisão de autorização não é feita no handler do botão.

### `Proc_9_2_490AB0`

A listagem mostra preparação de array auxiliar e propriedade identificada como `Tentativa`. A evidência é compatível com suporte de serialização/PropertyBag; não se promove a rotina a API de domínio.

## 4. Ligação confirmada entre módulo e formulário

No listing x86 de `basSenhaMes.bas`, dentro de `Proc_8_2_48D730`, foi localizado o call-site `0048D965`:
- chamada indireta COM/vtable pelo slot `+02B0h`;
- o pseudocódigo independente do módulo representa a operação como `frmSenhaMes.Show 1, ...`;
- o valor `1` corresponde a `vbModal` no método `Form.Show`;
- depois que a chamada retorna, o módulo retoma o processamento da resposta da interface.

A preparação do objeto é feita no mesmo bloco por meio do global de instância `004DC19C`. A busca no conjunto de módulos recuperados encontrou um call-site com a instrução de slot `FF91B0020000` em `basSenhaMes.bas`; há uma ocorrência de mesmo slot em `modVBGuard.bas`, mas ela pertence a outro contexto e não foi classificada como chamada deste formulário.

O call-site e o pseudocódigo corroboram a ligação de `Proc_8_2_48D730` a `frmSenhaMes`. Não se afirma que a busca textual seja um grafo interprocedural exaustivo de todos os dispatches indiretos do executável.

## 5. Contrato não sensível proposto para o novo sistema

Estes são contratos novos, não assinaturas VB6 recuperadas:

- `LoadMonthlyAccessView()`: fornece estado de apresentação não sensível.
- `SubmitMonthlyAccess(request)`: encaminha a entrada ao serviço/provedor autorizado e retorna resultado tipado.
- `CancelMonthlyAccess()`: representa cancelamento sem efeitos colaterais.
- `GetMonthlyAccessStatus()`: fornece estado necessário à UI, sem material secreto.

A tela nova não decide autorização. O provedor autorizado é responsável pela decisão; o serviço de aplicação orquestra estados, erros e persistência. Não se implementa nem contorna mecanismo proprietário.

## 6. Pendências reais

- Comportamento de fechamento por X/Esc e resultado de cancelamento no legado: não exercitado e não comprovado pela listagem.
- Exaustividade dos callers alternativos, inclusive dispatches indiretos: ainda não certificada.
- Semântica completa de `Proc_9_2_490AB0`: não promovida a contrato público.
- Mapeamento dos campos ADO/Recordset para ações da interface: exige atribuições e schema comprovados.
- Equivalência de runtime VB6/novo sistema: não demonstrada.

## 7. Próximas verificações seguras

1. Construir matriz de todos os call-sites e dispatches do formulário, distinguindo referências diretas, vtable e callbacks.
2. Definir o contrato de cancelamento/fechamento com requisito aprovado; não presumir comportamento legado.
3. Criar testes sintéticos para abrir/fechar o diálogo, retorno de entrada, cancelamento, provedor indisponível e falha de serviço.
4. Mapear persistência apenas a partir de identificadores e atribuições comprovados.
5. Não declarar equivalência funcional sem testes autorizados e rastreabilidade completa.

## 8. Segurança e integridade

Nenhum executável legado, DLL, runtime VB6, componente COM ou banco original foi iniciado, alterado ou consultado. A leitura foi estática e limitada a artefatos já recuperados.


## 9. Complemento: grafo, cancelamento e testes sintéticos

A inspeção textual adicional localizou o call-site do formulário em `basSenhaMes.bas` (0048D965) e uma instrução de mesmo slot em `modVBGuard.bas` (004D9435), mas esta última pertence a outro contexto e não foi ligada ao formulário. As ocorrências adicionais de `frmSenhaMes` e do slot global em cópias de recuperação não constituem callers independentes comprovados.

O export de 668 linhas não declara `Form_QueryUnload`, `Form_Unload`, `KeyPreview` nem botão Cancelar. Isso não determina o comportamento nativo do X/Esc; o resultado legado permanece desconhecido.

O contrato não sensível, a fronteira de persistência, a matriz de testes com provedor falso e a rastreabilidade estão detalhados em [FORM_MODULE_CALLGRAPH_CONTRACT_TESTS.md](FORM_MODULE_CALLGRAPH_CONTRACT_TESTS.md). Os testes são especificados, mas ainda não foram implementados nem executados no framework do novo sistema.
