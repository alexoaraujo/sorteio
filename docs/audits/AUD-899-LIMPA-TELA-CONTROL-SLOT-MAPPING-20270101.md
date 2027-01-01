# AUD-899 — mapeamento dos controles acessados por `LimpaTela`

**Data:** 2027-01-01
**Alvo nativo:** `frmSorteioRandomico.Proc_15_21_4BCDF0`, VA `004BCDF0`
**Escopo:** resolver os slots de acesso ao formulário usados no recorte de `LimpaTela`, cruzando-os com ControlInfo e com o recorte de chamadas já documentado. Não traduzir o corpo integral nem promover nomes de propriedades sem evidência.

## Base de identificação

AUD-898 demonstrou 61/61 correspondências únicas entre chamadas `direct_me_control_shape` e slots candidatos calculados a partir de `control_id` para `frmProgramacao` e `frmSorteioRandomico`. Para esta auditoria, cada slot listado abaixo foi cruzado com o registro ControlInfo de `frmSorteioRandomico`; todos os 21 slots consultados retornam exatamente um controle. A coluna de slot continua sendo candidata calculada por `0x2F8 + 4*control_id`, não um campo bruto independente.

## Quinze Caption setters

O recorte `REVISAO_EVENTOS_VISUAIS_BINDERS.md`, seção `004BCDF0`, registra 15 setters de Caption com string vazia e chamada ao membro/interface no slot `+0x54` (IID apontado em `00419F6C`). O join ControlInfo resolve os slots para:

| Getter slot candidato | Controle | ID | Tipo |
|---:|---|---:|---|
| `+0x324` | `lblOrdemBola` | 11 | `VB.Label` |
| `+0x334` | `lblStatus` | 15 | `VB.Label` |
| `+0x394` | `lblTipoRodada` | 39 | `VB.Label` |
| `+0x390` | `lblRodada` | 38 | `VB.Label` |
| `+0x304` | `lblAviso` | 3 | `VB.Label` |
| `+0x340` | `lblVl_Cartela` | 18 | `VB.Label` |
| `+0x348` | `lblVl_Linha` | 20 | `VB.Label` |
| `+0x350` | `lblVl_Bingo` | 22 | `VB.Label` |
| `+0x368` | `lblVl_Acumulado` | 28 | `VB.Label` |
| `+0x360` | `lblVl_SuperBingo` | 26 | `VB.Label` |
| `+0x358` | `lblQt_BolaMaxima` | 24 | `VB.Label` |
| `+0x384` | `lblQtCartelas` | 35 | `VB.Label` |
| `+0x37C` | `lblCartelaIni` | 33 | `VB.Label` |
| `+0x380` | `lblCartelaFim` | 34 | `VB.Label` |
| `+0x36C` | `lblQtJogador` | 29 | `VB.Label` |

Assim, os 15 alvos dos setters de Caption são Labels do formulário com identidade nominal recuperada no ControlInfo. A semântica do membro `+0x54` e do IID em `00419F6C` não é ampliada por esta correlação; apenas o controle alvo e o valor vazio, já observados no recorte, são mantidos.

## Outros controles observados no mesmo procedimento

| Slot candidato | Controle | ID | Tipo | Evidência adicional |
|---:|---|---:|---|---|
| `+0x328` | `imgBolaSorteada` | 12 | `VB.Image` | BSTR `00421028` e índice zero no recorte |
| `+0x330` | `lblBolasRecentes` | 14 | `VB.Label` | retorno usado com índices 1..4; propriedade não nomeada |
| `+0x398` | `pnlTela` | 40 | `Threed.SSPanel` | acesso observado; membro não nomeado |
| `+0x3A0` | `cboProgramacao` | 42 | `SSDataWidgets_B_OLEDB.SSOleDBCombo` | acesso observado; membro não nomeado |
| `+0x3AC` | `chkEnviarEmail` | 45 | `Threed.SSCheck` | acesso observado; membro não nomeado |
| `+0x3D0` | `Painel` | 54 | `Painel.ctrlPainel` | `CorSorteada`, `CorUltimaSorteada`, `CorNaoSorteada` e `ZeraPainel` correlacionados à TypeLib |

O controle `Bilhete` é acessado por `+0x39C` e tratado separadamente na AUD-898: `Inicializa` com DISPID `0x60030009`. A chamada de `Painel` usa `+0x3D0`; os três setters de cor e `ZeraPainel` têm DISPIDs correlacionados à TypeLib `ctrlPainel`.

## Conclusão e limites

O mapeamento nominal dos 15 alvos de Caption fica resolvido pelo ControlInfo: são Labels específicos, não uma lista genérica de offsets. Isso melhora a reconstrução estática de `LimpaTela` e permite reconstituir com segurança o alvo dos setters, mas **não** fornece ainda os nomes originais de todas as propriedades chamadas por `+0x54`, nem a sequência completa de efeitos do método. O procedimento possui 1.236 labels nativos e permanece apenas parcialmente traduzido; `PROCEDIMENTOS_RECONSTRUCAO.md` ainda o classifica como corpo não integralmente traduzido.

Não foi criado nem alterado um `LimpaTela` em VB6 como se fosse fonte original. O pseudocódigo em mocks permanece isolado em `basEventosVisuaisRecuperados.bas`. O CSV companheiro registra os 21 slots e a base de cada associação.

## Fontes

- `Nova pasta/frmSorteioRandomico.frm`, VA `004BCDF0` e calls `004BDD1D`/`004BDD2F`.
- `15_SORTEIO_EXE/03_CONTRATOS/OBJECTINFO_CONTROLES_COMPLETO.csv`.
- `15_SORTEIO_EXE/03_CONTRATOS/DE_LATE_CALL_FLOW_SHAPES.csv`.
- `44_P0_TLS_CALLERS/controls.py` (fórmula explícita de slot candidato e ressalva `actual_getter_receiver_proven=False`).
- `15_SORTEIO_EXE/02_CODIGO/SORTEIO/REVISAO_EVENTOS_VISUAIS_BINDERS.md`, seção `004BCDF0`.
- `15_SORTEIO_EXE/02_CODIGO/SORTEIO/PROCEDIMENTOS_RECONSTRUCAO.md`, seção `004BCDF0`.
- `AUD-898-OBJECTINFO-CONTROL-GETTER-SLOT-CORRELATION-20270101.md`.

### Complemento AUD-900 — semantica dos membros Label

O slot `+0x54` usado pelos 15 setters de Caption vazio corresponde a `VB6._Label.put_Caption` (IID `33AD4ED9-6699-11CF-B70C-00AA0060D393`). Cinco chamadas adicionais previamente rotuladas por nome de propriedade em `LIMPA_TELA_EXTRA.csv` foram corrigidas por IID+slot: `+0x6C=put_Left`, `+0x7C=put_Width`, `+0x8C=put_Enabled` e `+0xEC=put_DragMode`. Ver `AUD-900-LIMPA-TELA-LABEL-IID-SLOT-SEMANTICS-20270101.md` e CSV; não usar os antigos rótulos ForeColor/Top/Height/Alignment.
