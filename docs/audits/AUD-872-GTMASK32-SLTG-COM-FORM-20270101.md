# AUD-872 — Extração estática GTMask32 e reconciliação COM do Gerencial

Data: 2027-01-01
Projeto: Sorteio Decompiler — jogo de bingo online
Escopo: análise estática de bytes, projetos VB6 e designers; sem carregar/registrar OCX e sem executar binários.

## Estado Git antes da auditoria

- Repositório: `alexoaraujo/sorteio`
- Branch: `reconstruction/vb6-source-parser-20261230`
- HEAD local e remoto: `d97916e561fb56d8f8b5572473fac36a2bb84348`
- Alterações rastreadas: nenhuma.
- Arquivos não rastreados preservados: 215 (203 em `reconstruction/gerencial`, 12 em `reconstruction/sorteio_vb6`).
- Workflow `VB6 TypeLib parser validation`, run 343: completed/success no commit consultado.

## gtmask32.ocx — evidência binária

- Origem: `D:\PROJETO-AUDITORIA\original\Loto\Gerencial\Gerencial\gtmask32.ocx`
- Tamanho: 152.544 bytes.
- SHA-256: `3A902DDA2BBF6103B4164A4E17F3490662CDA60DE103FD660BABE38A23D0A79D`.
- Inventário PE estático: 0 recurso MSFT, 1 recurso SLTG, caminho de recurso `1033`, RVA `126976`, offset de arquivo `119576`, tamanho `18868`.
- Payload extraído: `D:\GTMASK32_SLTG_AUDIT_20270101\sltg-resources\gtmask32.sltg`.
- SHA-256 do payload: `129623E099225137F0FAA6AA47B5EC7468DE6E9F886EC73B1479A1454D8110D5`.
- Assinatura: `SLTG`.
- Strings ASCII incluem `GreenTree Masked Text Control`, `DATAMASK.HLP`, `GTMaskText` e nomes candidatos de propriedades/eventos. Strings isoladas não estabelecem IID, DISPID, assinatura, tipo de parâmetro ou offset de vtable.

## Uso comprovado no projeto VB6

- `reconstruction/gerencial/Project.vbp` declara `gtmask32.ocx` com CLSID nulo (`00000000-0000-0000-0000-000000000000`) e versão vazia.
- `reconstruction/gerencial/frmNovaOcorPadrao.frm` declara dois controles `GTMaskText.GTMaskText`: `txtCodigo` e `txtDescricao`, com blobs no `.frx`.
- O procedimento reconstruído `txtDescricao_UnknownEvent_13` inicia em VA `0063A370`; a listagem contém o literal `txtDescricao_Change`. O rótulo `UnknownEvent_13` é gerado e não prova o nome/contrato original do evento.
- O handler acessa o receptor de evento por chamadas indiretas nos offsets `+0x314` e `+0x318`, e usa helpers late-bound. Sem TypeLib decodificada e sem prova de identidade do receptor, esses offsets não podem ser nomeados.
- `txtCodigo` aparece no designer, mas não foi encontrada referência textual adicional no arquivo `.frm` durante esta busca; isso não exclui acessos indiretos por índices/estrutura de formulário.

## Reconciliação ActiveReports Viewer

- `arviewer.ocx` foi analisado separadamente e sua TypeLib MSFT foi decodificada pelo parser existente.
- LIBID: `698e14d0-8b82-11d1-8b57-00a0c98cd92b`.
- 40 TypeInfos, 254 funções e 66 variáveis no relatório produzido.
- `frmViewer.frm` declara `DDActiveReportsViewerCtl.ARViewer arv`, consistente com a família ActiveReports Viewer.
- O `Object=` do designer e a referência no VBP continuam com GUID nulo; o LIBID não deve ser copiado para esse campo sem identificar o CLSID/coclass correto.
- Na amostra `OpArqSalvar_Click`, os offsets `+0x1C` e `+0x44` são chamados em objetos obtidos por `rtcErrObj`; não há base para atribuí-los à interface `IARViewer`.

## Validação

- `tools.tests.test_vb6_sltg_typelib_audit` e `tools.tests.test_vb6_typelib_inventory`: 17 testes aprovados.
- A extração de SLTG foi realizada somente por leitura de bytes PE.
- `winedump-stable`/`winedump` não estão disponíveis no Windows remoto e não há distribuição WSL instalada. A etapa de decodificação estrutural integral da SLTG permanece pendente.
- O workflow GitHub instala `wine64-tools` e já possui etapa estática com `winedump-stable`; falta fornecer o payload GTMask32 como entrada de auditoria para obter o dump independente.

## Conclusão e bloqueios

A existência e o uso de `GTMaskText.GTMaskText` em `frmNovaOcorPadrao` estão comprovados. O recurso SLTG foi extraído e hasheado. Ainda não foram recuperados de forma verificável o LIBID, CLSID/coclass, IIDs, nomes/assinaturas de membros, offsets de vtable ou os contratos completos dos eventos de `gtmask32.ocx`.

Próximo passo: decodificar o payload SLTG com `winedump-stable` no ambiente Linux do workflow, arquivar stdout/stderr e extrair o inventário de TypeInfos/membros; depois cruzar IID + offset com os receptores e callsites de `frmNovaOcorPadrao`. Não inferir métodos a partir de strings ou offsets isolados.

## Complemento — fluxo estático de frmNovaOcorPadrao

- Designer: dois controles GTMaskText (`txtCodigo`, `txtDescricao`), um `SSOleDBCombo` (`cboTipoOcor`) e botões `cmdOK`/`cmdCancelar`.
- O handler de alteração da descrição (`txtDescricao_UnknownEvent_13`, VA `0063A370`) obtém uma string, testa o comprimento e, nos dois ramos, efetua uma atribuição late-bound de valor booleano (representações `-1` e `0`) a um objeto obtido do receptor do evento. O nome do membro/propriedade de destino não foi resolvido; não atribuir sem TypeLib e identidade do receptor.
- `cmdOK_Click` (VA `00638040`) contém um ramo condicionado por um campo interno em `arg_8+0x38` e inicializa/recupera um objeto em `arg_8+0x3C`. A rotina prepara atribuições late-bound para os membros nomeados `Cd_Ocor`, `descricao` e `TipoOcor`, com checagem HRESULT em chamadas COM subsequentes. A sequência sugere transferência de valores do formulário para um objeto de dados; não prova a gravação final nem identifica o objeto sem o mapeamento do receptor.
- Não foi encontrada instrução SQL literal `INSERT`, `UPDATE` ou `DELETE` no escopo textual desta forma. A persistência pode estar encapsulada no objeto delegado; isso permanece hipótese até mapear a interface e seguir o fluxo completo.
- `txtCodigo` não tem handler textual explícito neste arquivo; isso não significa ausência de validação ou leitura via designer/objeto de dados.

O relatório é um artefato de trabalho fora do repositório, ainda não publicado, porque a decodificação SLTG e a identificação dos contratos COM permanecem pendentes.


## Entrada reproduz?vel para decodifica??o CI

O payload SLTG extra?do foi preservado como Base64 ASCII em `decompiler/15_SORTEIO_EXE/03_CONTRATOS/GTMask32-SLTG-RESOURCE-20270101.b64`. O workflow restaura os bytes, valida assinatura, tamanho e SHA-256 e inclui `gtmask32.ocx.sltg` na decodifica??o `winedump-stable`. O arquivo Base64 ? uma c?pia derivada do recurso TypeLib, n?o uma substitui??o do OCX original.
