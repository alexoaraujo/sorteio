# AUD-394 — Resolução do MethodLink de IniciaRodada (004BA3C0)

Data: 2026-12-29  
Branch de auditoria: `docs/aud-242-form-descriptor-20261228`

## Objetivo

Resolver se a rotina VA `0x004BA3C0`, antes registrada apenas como `Proc_15_19_4BA3C0`, possui associação original de MethodLink no formulário `frmSorteioRandomico`.

## Evidência primária recuperada

No commit `fe6f4e152368ab93a9bb01476861ea7f2ee3cb1e` do repositório, foram lidos:

- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/FORM_METHODLINKS_V4.csv`
- `decompiler/15_SORTEIO_EXE/02_CODIGO/SORTEIO/REVISAO_METHODLINKS_RUNTIME.md`
- `decompiler/15_SORTEIO_EXE/02_CODIGO/SORTEIO/basEstadoFormularioRecuperado.bas`
- `decompiler/15_SORTEIO_EXE/03_CONTRATOS/FORM_METHODLINKS_CALLSITE_ANCHORS.csv`

A linha de `FORM_METHODLINKS_V4.csv` para o formulário principal registra:

| Campo | Valor |
|---|---|
| form | `frmSorteioRandomico` |
| ObjectInfo VA | `004151B0` |
| índice | `25` |
| slot candidate | `0000075C` |
| link VA | `00415D5C` |
| thunk VA | `00417B87` |
| target VA | `004BA3C0` |
| manifest_name | `IniciaRodada` |
| kind | `native_jmp` |
| basis | `anchored_base` |

A revisão runtime independente registra o mesmo vínculo: slot `+0x75C`, índice 25, link `0x00415D5C`, thunk `0x00417B87`, destino `0x004BA3C0`, nome `IniciaRodada`.

Assim, a ausência de callsite textual encontrada na busca anterior não significava ausência de MethodLink. A rotina é alcançável pelo mecanismo de despacho/ponteiro documentado na tabela do formulário.

## Contrato de chamada recuperado

A revisão `REVISAO_METHODLINKS_RUNTIME.md` documenta para o slot `+0x75C`:

- `Me`;
- `arg_C`: Word ByRef;
- `arg_10`: ponteiro para saída Word;
- limpeza da pilha `RET 0Ch`.

O mesmo relatório documenta no corpo de `IniciaRodada`:

- `0x004BA9F2`: inicializa `var_24=-1`;
- `0x004BAE20`: zera `var_24` no ramo de falha explícita quando `var_148` é não zero;
- `0x004BC806–0x004BC80D`: copia `var_24` para o endereço recebido em `arg_10`;
- `0x004BC810`: zera EAX antes do retorno;
- `0x004BC822`: epílogo `RET 0Ch`.

Portanto, a saída observada é escrita por referência em `arg_10`; o valor de EAX não deve ser tratado como retorno lógico.

O documento também registra um caminho em `0x004BABD8` no qual a saída pode permanecer `-1` após a inicialização, e alerta que outros caminhos de erro/Resume não foram modelados. Não reduzir todos os caminhos a sucesso/falha sem completar a análise de fluxo.

## Limites sobre arg_C

A rotina `IniciaRodada` consulta `arg_C` em seu fluxo. A fonte de proveniência semântica do argumento ainda não foi estabelecida de forma suficiente para chamá-lo de confirmação, autorização, resultado de diálogo ou estado de venda.

O módulo recuperado `basEstadoFormularioRecuperado.bas` descreve que `arg_C != 0` desvia da criação e que, quando `arg_C = 0`, uma condição adicional do slot `+0x7C0` governa a chamada a `sp_NovaRodada`. O próprio módulo ressalva que o significado funcional desse slot permanece sem nome.

A revisão MethodLink registra ainda que o slot `+0x7C0` corresponde ao destino `ProxSorteio` (`0x004D5EC0`), mas isso não autoriza atribuir significado de negócio a `arg_C` nem inferir resultado de execução SQL.

## Correção do entendimento anterior

A conclusão do AUD-393 deve ser lida com o seguinte ajuste:

- Correto: `0x004BA3C0` é membro público listado no inventário do formulário.
- Corrigido: não é apenas uma rotina pública sem associação conhecida; o MethodLink do formulário a associa nominalmente a `IniciaRodada`, por meio do slot `+0x75C`.
- Continua em aberto: quem fornece `arg_C` em cada chamada, sua semântica funcional e todos os caminhos de retorno.

O inventário de eventos nomeados e a tabela MethodLink são estruturas diferentes. A rotina não precisa aparecer como handler nomeado `*_Click` ou `*_Timer` para ter um MethodLink de método público.

## Próxima análise prioritária

1. Cruzar os callsites de `IniciaRodada` (`0x004BA3C0`) e reconstruir a origem concreta dos dois argumentos além de `Me`.
2. Seguir os chamadores identificados em `REVISAO_METHODLINKS_RUNTIME.md`, em especial os caminhos associados a `0x004B9F7B`, `0x004D348C` e ao fluxo de finalização.
3. Manter a semântica de `arg_C` como desconhecida até localizar sua atribuição e o contrato do chamador.
4. Não executar o binário original, runtime VB6, chamadas SQL ou operações no banco.

## Escopo e segurança

Análise estática de artefatos versionados. Nenhuma execução de `Sorteio.exe`, MSVBVM60, SQL ou banco. Nenhuma alteração em `main`, nenhum merge ou promoção. Este relatório registra a evidência já versionada na branch `decompiler`; não copia binários nem modifica o manifesto original.
