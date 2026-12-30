# AUD-634 — Fechamento do inventário de fontes e artefatos VB6
Data: 2026-12-30

## Origem
Branch: `docs/aud-242-form-descriptor-20261228`
HEAD de referência: `393e1372ca14f5df614b7c5e90e81fec4b157810`
`main`: `3486c9400db51205f512681472efee71cd3ae342`

## 1. Inventário físico da pasta de distribuição
Leitura da árvore GitHub `Sorteio/` no HEAD de referência. Foram encontrados:
- Executável legado `Sorteio.exe` (909.312 bytes; Git blob `5019e05de395fb5f3878bb2cc6ec959b7fc03f49`).
- Runtime `MSVBVM60.DLL` (1.386.496 bytes; blob `794c35890febf980e4d86402a72bb58d83139110`).
- Diversas bibliotecas e controles binários distribuídos: `SSLstBar.ocx`, `ctrlCartela15.ocx`, `ctrlPainel.ocx`, `gtdate32.ocx`, `ssa3d30.ocx`, `ssdw3bo.ocx`, `tidate6.ocx`, `tinumb6.ocx`, `titime6.ocx`, `todg6.ocx`, além de DLLs de suporte.
- `STDOLE2.TLB` (17.920 bytes; blob `337294a9cb34b5ed3e217e594943b6bb3997b70e`).
- Material decompilado em `Sorteio/decompile/`, incluindo `Sorteio.bas` (976.972 bytes; blob `633dd994a7db6d281533b3d517be53262a5ba8e3`), `Sorteio.txt` (7.429 bytes; blob `eeb2d5dda63c9fad5c6292e595de07ac8e269f5c`) e `Sorteio.vdd`.

Na árvore `Sorteio/` não há projeto-fonte canônico `.vbp`, formulários originais `.frm`, recursos `.frx` ou classes originais `.cls`. O único projeto VB6 editável encontrado está separado em `reconstruction/sorteio_vb6/` e contém o VBP mínimo, `frmMain.frm` neutro e DTO parcial `cSorteioRandomicoState.cls`.

## 2. Limite do material decompilado
`Sorteio.bas` e `Sorteio.txt` identificam objetos e handlers, inclusive `frmSorteioRandomico.Form_Load` em VA `004B4F50`, `tmrSorteio_Timer` em `004B9E10`, `Form_Unload` em `004B6F90` e handlers de botões. A listagem contém pseudocódigo e chamadas de vtable desconhecidas; não recupera propriedades de designer, posições/tamanhos, imagens, ordem Z, referências de projeto, nomes de controles completos, tipos COM nem índices/IIDs de slots desconhecidos. Os relatórios AUD-242, AUD-245, AUD-247 e AUD-622 mantêm essas ressalvas.

## 3. Bibliotecas/controles distribuídos
A presença dos binários na pasta de distribuição não comprova, por si só, qual formulário utiliza cada controle, versão exata registrada na máquina-alvo, interface IID, propriedades persistidas no designer ou compatibilidade com o ambiente atual. `STDOLE2.TLB` não substitui a tipelibrary específica de controles nem o designer original. Nenhum OCX/DLL/TLB foi carregado, registrado, instanciado ou executado nesta auditoria.

## 4. Decisão técnica
- Não criar formulários com controles fictícios.
- Não reconstruir `.frx` por aproximação.
- Não adicionar referências COM/OCX ao VBP mínimo.
- Não associar nomes de objetos a binários específicos sem evidência de GUID/IID e registro independente.
- Preservar a classe DTO parcial e os três membros comprovados.
- Manter Python headless, C# e Python Qt como reconstruções independentes, sem simular slots COM ainda não identificados.

## 5. Critérios objetivos para desbloqueio
A recuperação integral do projeto VB6 requer pelo menos um dos seguintes conjuntos de evidência:
1. Backup original do projeto contendo `.vbp`, `.frm`, `.frx`, `.cls` e `.bas`, com proveniência/hash verificáveis; ou
2. Recuperação independente do designer e referências COM a partir de backup/instalador validado, mais decodificação diferencial dos metadados binários que correlacione cada controle, IID, evento e handler.

Para compilar, também será necessário um ambiente VB6 compatível, com dependências disponíveis e identificadas. A simples presença de redistributables no repositório não demonstra que o IDE/compiler esteja instalado ou autorizado a executar.

## 6. Segurança
Somente leitura da árvore e das fontes textuais. Não houve execução de `Sorteio.exe`, `SETUP1.EXE`, `MDAC_TYP.EXE`, runtime VB6, DLL, OCX ou ActiveX; não houve registro de componentes, alteração de Registry, conexão SQL/Neon, DML, alteração de workflow ou acesso de escrita à branch `main`.

## Conclusão
O inventário de fontes VB6 está fechado quanto ao conteúdo versionado: há binários de distribuição e saídas de decompilação, mas não o projeto original nem seus designers. A reconstrução estática dos handlers e do estado comprovado pode continuar, mas uma restauração integral compilável do VB6 é tecnicamente bloqueada até recuperar os artefatos/contratos descritos na seção 5. Não será substituída por controles ou semânticas inventados.
