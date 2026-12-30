# AUD-719 — Mapeamento de slots e chamadas prioritárias para VA do Sorteio

**Data:** 2026-12-30  
**Branch de evidência:** `audit/dbbingo-origem-2004-20261215`  
**Fonte:** `decompiler/15_SORTEIO_EXE/02_CODIGO/SORTEIO/basMethodLinksRecuperados.bas`  
**Blob SHA:** `857a82b31a452064497339f0da896cd5c9fc2d05`  
**Branch de documentação:** `docs/aud-242-form-descriptor-20261228`  
**HEAD antes da escrita:** `a1d89be293eebe72ae299421d0c5a0767c5e8c51`

## 1. Base de evidência

O módulo `basMethodLinksRecuperados.bas` declara uma função estática `DestinoSlotSorteio(Slot)` que mapeia valores de slot para endereços VA. O comentário da fonte diz que a base 0x6F8 foi ancorada por `FuncTypeDesc +710/+714` no formulário principal. A função não faz dispatch COM nem executa SQL: apenas retorna o endereço associado ao slot.

O arquivo também declara `DestinoChamadaPrioritaria(CallVA)`, que mapeia seis endereços de chamada para endereços de destino. O mapeamento é reproduzido literalmente abaixo e cruzado com o índice `Sorteio.txt` da branch de documentação.

## 2. Slots para endereços VA

**Mapeamentos encontrados:** 49.

| Slot | VA de destino | Nome literal em Sorteio.txt |
|---|---|---|
| `00000710` | `004CE2B0` | Public Function AchaJogoRodadaAtual(pID_Rodada) |
| `00000714` | `004D4E40` | Public Sub AtuInfoRodada() |
| `00000718` | `004AFC20` | Private Sub cboProgramacao_UnknownEvent_C |
| `0000071C` | `004B00D0` | Private Sub cboProgramacao_UnknownEvent_10 |
| `00000720` | `004B0420` | Private Sub cmdCancelar_UnknownEvent_9 |
| `00000724` | `004B0730` | Public Sub Proc_15_18_4B0730 |
| `00000728` | `004B12A0` | Private Sub cmdConfRodada_UnknownEvent_9 |
| `0000072C` | `004B1690` | Private Sub cmdDt_UnknownEvent_9 |
| `00000730` | `004B2140` | Private Sub cmdPause_UnknownEvent_9 |
| `00000734` | `004B2610` | Private Sub cmdPlay_UnknownEvent_9 |
| `00000738` | `004B3B00` | Private Sub cmdProgramacao_UnknownEvent_9 |
| `0000073C` | `004B46B0` | Private Sub cmdProgramaDia_UnknownEvent_9 |
| `00000740` | `004B4AA0` | Private Sub cmdVerVenda_UnknownEvent_9 |
| `00000744` | `004B4F50` | Private Sub Form_Load() |
| `00000748` | `004B6F90` | Private Sub Form_Unload(Cancel As Integer) |
| `0000074C` | `004B7730` | Private Sub tmrRelogio_Timer() |
| `00000750` | `004B7C50` | Private Sub tmrHora_Timer() |
| `00000754` | `004B8C80` | Private Sub tmrIniSorteio_Timer() |
| `00000758` | `004B9E10` | Private Sub tmrSorteio_Timer() |
| `0000075C` | `004BA3C0` | Public Sub Proc_15_19_4BA3C0 |
| `00000760` | `004BC830` | Public Sub Proc_15_20_4BC830 |
| `00000764` | `004BCDF0` | Public Sub Proc_15_21_4BCDF0 |
| `00000768` | `004BE0F0` | Public Sub Proc_15_22_4BE0F0 |
| `0000076C` | `004BF5E0` | Public Sub Proc_15_23_4BF5E0 |
| `00000770` | `004C1220` | Public Sub Proc_15_24_4C1220 |
| `00000774` | `004C1600` | Public Sub Proc_15_25_4C1600 |
| `00000778` | `004C18C0` | Public Sub Proc_15_26_4C18C0 |
| `0000077C` | `004C1B80` | Public Sub Proc_15_27_4C1B80 |
| `00000780` | `004C31C0` | Public Sub Proc_15_28_4C31C0 |
| `00000784` | `004C4800` | Public Sub Proc_15_29_4C4800 |
| `00000788` | `004C5E40` | Public Sub Proc_15_30_4C5E40 |
| `0000078C` | `004C7480` | Public Sub Proc_15_31_4C7480 |
| `00000790` | `004C8C10` | Public Sub Proc_15_32_4C8C10 |
| `00000794` | `004CA3A0` | Public Sub Proc_15_33_4CA3A0 |
| `00000798` | `004CBB30` | Public Sub Proc_15_34_4CBB30 |
| `0000079C` | `004CD2C0` | Public Sub Proc_15_35_4CD2C0 |
| `000007A0` | `004CDC20` | Public Sub Proc_15_36_4CDC20 |
| `000007A4` | `004CFD50` | Public Sub Proc_15_37_4CFD50 |
| `000007A8` | `004D0750` | Public Sub Proc_15_38_4D0750 |
| `000007AC` | `004D1A90` | Public Sub Proc_15_39_4D1A90 |
| `000007B0` | `004D1D50` | Public Sub Proc_15_40_4D1D50 |
| `000007B4` | `004D38A0` | Public Sub Proc_15_41_4D38A0 |
| `000007B8` | `004D3F70` | Public Sub Proc_15_42_4D3F70 |
| `000007BC` | `004D4230` | Public Sub Proc_15_43_4D4230 |
| `000007C0` | `004D5EC0` | Public Sub Proc_15_44_4D5EC0 |
| `000007C4` | `004D64C0` | Public Sub Proc_15_45_4D64C0 |
| `000007C8` | `004D6DA0` | Public Sub Proc_15_46_4D6DA0 |
| `000007CC` | `004D7AB0` | Public Sub Proc_15_47_4D7AB0 |
| `000007D0` | `004D7D70` | Public Sub Proc_15_48_4D7D70 |

## 3. Chamadas prioritárias para destino VA

**Mapeamentos encontrados:** 6.

| VA da chamada | VA de destino | Nome literal em Sorteio.txt |
|---|---|---|
| `004B35C3` | `004BA3C0` | Public Sub Proc_15_19_4BA3C0 |
| `004B959A` | `004BA3C0` | Public Sub Proc_15_19_4BA3C0 |
| `004B95BB` | `004BE0F0` | Public Sub Proc_15_22_4BE0F0 |
| `004B9F7B` | `004BA3C0` | Public Sub Proc_15_19_4BA3C0 |
| `004D17E5` | `004D1D50` | Public Sub Proc_15_40_4D1D50 |
| `004D348C` | `004BA3C0` | Public Sub Proc_15_19_4BA3C0 |

## 4. Interpretação

- O mapeamento slot→VA fornece associação explícita entre identificadores de slot e endereços de entrada; não prova, por si só, que cada slot seja um método COM invocado em runtime.
- A associação de nomes usa apenas a igualdade de VA com `Sorteio.txt`; não resolve nomes `UnknownEvent` nem divergências de ordinal.
- O slot 0x744 aponta para `004B4F50` (`Form_Load`); 0x768 e 0x76C apontam para `004BE0F0` e `004BF5E0`, respectivamente.
- As chamadas prioritárias incluem `004B95BB → 004BE0F0` e outras rotas para `004BA3C0`. A interpretação de cada callsite requer o corpo de origem e os dados de chamada; não generalizar os comentários de sucesso para todos os caminhos.

## 5. Limites

1. A fonte é um módulo de links recuperado, não o typelib original nem uma execução do runtime.
2. Não carrega OCX/ActiveX, não resolve slots desconhecidos e não valida vtable dispatch em runtime.
3. O mapeamento cobre apenas os casos explícitos no Select Case; slots não listados permanecem sem destino.
4. Os seis endereços de chamada são mapeamentos estáticos; não são prova de que a chamada ocorreu em execução.
5. Nenhuma alteração de Registry, execução de binário ou teste dinâmico foi realizado.

**Conclusão:** foram identificados 49 mapeamentos slot→VA e 6 mapeamentos callsite→destino explícitos no arquivo citado. AUD-719 complementa os inventários AUD-716 a AUD-718 e melhora a associação de endereços a slots, mantendo a distinção entre mapeamento estático e dispatch efetivo.
