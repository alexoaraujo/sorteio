# AUD-60 — Continuidade do build VB6 sem designer e inventário de controles
Data: 2026-12-24

## Objetivo
Avançar a validação do projeto sem alterar o VBP principal nem contornar o registro ausente do Data Environment. Criada cópia diagnóstica separada:
`D:\\Ghidra_Loto\\_build_validation_20261224\\project\\Project_NoDesigner_Diagnostic.vbp`.
A cópia remove somente a diretiva `Designer=envJogoBingo.dsr` e troca o nome do executável de saída para `Sorteio_NO_DESIGNER.exe`. O VBP principal permaneceu intacto.

## Resultado da tentativa
O VB6 iniciou a abertura/compilação do projeto de diagnóstico e produziu `frmDtIniSorteio.log`. A primeira forma não carregou completamente por classes ActiveX ausentes/não carregadas:
- `Threed.SSPanel` no controle `pnlFundo`.
- `TDBTime6Ctl.TDBTime` no controle `txtHr_IniSorteio`.
- `Threed.SSCommand` nos controles `cmdOk` e `cmdCancelar`.

Nenhum `Sorteio_NO_DESIGNER.exe` foi produzido. O VB6 foi observado responsivo durante a inspeção, com janela Microsoft Visual Basic; o resultado não foi considerado build bem-sucedido.

## Inventário de objetos do VBP
O projeto declara estes controles:
- tidate6.ocx
- titime6.ocx
- tinumb6.ocx
- ssa3d30.ocx
- ctrlPainel.ocx
- ssdw3bo.ocx
- todg6.ocx
- ctrlCartela15.ocx

Os arquivos existem no diretório de staging, com versões:
- ssa3d30.ocx 3.02.0005
- ssdw3bo.ocx 3.13.0021
- tidate6.ocx 6.0.1.1
- tinumb6.ocx 6.0.1.1
- titime6.ocx 6.0.1.1
- todg6.ocx 6.0.0253
- ctrlPainel.ocx 1.00
- ctrlCartela15.ocx 1.01

## Registro e dependências
- ProgIDs `Threed.SSPanel` e `Threed.SSCommand` resolvem para CLSIDs registrados em Registry32; InprocServer32 aponta para a cópia histórica `ssa3d30.OCX`, que existe.
- ProgID `TDBTime6Ctl.TDBTime` não foi encontrado na visão Registry32.
- Consultas equivalentes a `TDBDate6Ctl.TDBDate`, `TDBNumber6Ctl.TDBNumber` e `TDBGrid6Ctl.TDBGrid` também não localizaram ProgIDs nessa visão.
- As GUIDs da seção Object do VBP não devem ser tratadas automaticamente como CLSIDs; a reconciliação TypeLib/CoClass de cada OCX ainda precisa ser feita.

## Interpretação
A remoção temporária da diretiva Designer permite avançar para a carga de formulários, mas revela bloqueadores ActiveX adicionais. A ausência de TDBTime6Ctl.TDBTime é evidência direta de registro incompleto/inexistente desse controle na visão x86. Para Threed, o ProgID está registrado e o arquivo existe, mas o VB6 ainda não carrega a classe no contexto do formulário; investigar TypeLib, versão, dependências e registro do OCX, sem repetir SelfReg às cegas.

## Próximas ações seguras
1. Inventariar TypeLibs/CoClasses e dependências de cada OCX e reconciliar com os Object= do VBP.
2. Comparar hashes e versões das cópias de OCX em staging, no caminho legado apontado pelo Registro e em qualquer Common Files/OCX folder.
3. Preparar ambiente Windows x86 ou VM/snapshot com VB6 e dependências; registrar controles por instalador legítimo.
4. Reabrir o VBP principal, validar todos os designers/controles e executar build staging.
5. Não registrar DLL/OCX manualmente no host sem elevação legítima, backup e plano de reversão.

## Preservação
- Nenhuma chave COM foi alterada.
- Nenhum OCX/DLL foi copiado ou substituído.
- Nenhum banco foi alterado.
- `C:\\loto\\Sorteio.exe` não foi tocado.
- O projeto principal `Project.vbp` não foi modificado.
- O arquivo de diagnóstico sem designer é isolado e não é candidato a release.
