# AUD-485 — DISTRIBUICAO ESTATICA DO SLOT 0x37C ENTRE TRES FORMULARIOS

Data: 2026-12-30  
Projeto: Sorteio Decompiler  
Repositorio: alexoaraujo/sorteio  
Branch exclusiva: docs/aud-242-form-descriptor-20261228  
HEAD verificado antes da escrita: 82e88d111efde643e814c05b73b3a2460b08e894

## 1. Objetivo

Ampliar a busca estatica por chamadas indiretas com deslocamento `+0x37C`, verificando se os usos observados em `frmConfigGeralRodada` tambem aparecem em outros formularios e procedimentos do executavel.

## 2. Metodo

Executavel: `C:\Loto\Sorteio.exe`, SHA-256 previamente confirmado em AUD-464:
`73CEDE2C98E088E0259E760F29802894EB3C6085FC2D4704BDC1BECD5257B7A3`.

Foi feita busca binaria estatica no arquivo por duas codificacoes x86 observadas nos callsites:
- `FF 90 7C 03 00 00` — chamada por `[eax+0x37C]`.
- `FF 92 7C 03 00 00` — chamada por `[edx+0x37C]`.

A busca encontrou seis correspondencias para essas duas codificacoes. A busca e especifica a esses bytes e nao pretende provar ausencia de outras formas de codificacao.

## 3. Correspondencias encontradas

| Endereco | Codificacao | Contexto do procedimento | Formulario |
|---|---|---|---|
| `0047BA0E` | `FF 90 7C 03 00 00` | `cboTipoRodada_UnknownEvent_10` (`0047B960`) | `frmConfigGeralRodada` |
| `0047C627` | `FF 92 7C 03 00 00` | `cmdAtualizar_UnknownEvent_9` (`0047BCB0`) | `frmConfigGeralRodada` |
| `0047C7BB` | `FF 90 7C 03 00 00` | `cmdAtualizar_UnknownEvent_9` (`0047BCB0`) | `frmConfigGeralRodada` |
| `0047E02F` | `FF 92 7C 03 00 00` | `Form_Activate` (`0047D770`) | `frmConfigGeralRodada` |
| `0049E8A5` | `FF 90 7C 03 00 00` | `Proc_10_17_49E0A0` | `frmProgramacao` |
| `004C090C` | `FF 92 7C 03 00 00` | `Proc_15_23_4BF5E0` | `frmSorteioRandomico` |

Os nomes e pertencimento dos procedimentos foram conferidos no inventario `Sorteio/decompile/Sorteio.txt`.

## 4. Evidencia adicional de contexto

No callsite `0049E8A5`, a desmontagem mostra a chamada `[eax+0x37C]`, seguida de `__vbaObjSet` e `__vbaLateIdSt`, padrao tambem observado no evento `cboTipoRodada`.

No callsite `004C090C`, a desmontagem mostra `[edx+0x37C]`, seguido de `__vbaObjSet`. Esse procedimento pertence a `frmSorteioRandomico`, nao ao formulario de configuracao da rodada.

No callsite `0047E02F`, dentro de `Form_Activate`, a mesma codificacao `[edx+0x37C]` ocorre em um contexto diferente dos dois handlers anteriores do formulario.

## 5. Conclusoes

1. As duas codificacoes pesquisadas apresentam seis correspondencias estaticas no executavel.
2. As correspondencias distribuem-se por tres formularios: `frmConfigGeralRodada`, `frmProgramacao` e `frmSorteioRandomico`.
3. O deslocamento `+0x37C` nao e exclusivo de `cmdAtualizar`, de `Fl_ValorPremioFixo`, nem do formulario `frmConfigGeralRodada`.
4. O mesmo deslocamento e usado em diferentes procedimentos, incluindo evento de combo, ativacao de formulario e procedimentos auxiliares.
5. A repeticao do deslocamento nao identifica por si so o tipo concreto do receiver nem o contrato da interface. Os objetos de origem podem pertencer a contratos diferentes ou a uma estrutura comum; os bytes isolados nao decidem entre essas hipoteses.
6. Nao e valido rotular `+0x37C` como membro de `_DSSDBCombo` apenas porque alguns controles do formulario usam essa classe declarada.
7. O argumento imediato e o comportamento subsequente precisam ser rastreados por callsite; nao devem ser generalizados a partir de uma unica ocorrencia.

## 6. Proxima etapa

Rastrear a preparacao do receiver e a cadeia de obtencao do objeto nos tres contextos, priorizando:
- `0047E02F` em `Form_Activate`;
- `0049E8A5` em `frmProgramacao.Proc_10_17_49E0A0`;
- `004C090C` em `frmSorteioRandomico.Proc_15_23_4BF5E0`.

Comparar os argumentos e as chamadas auxiliares anteriores/posteriores para determinar se o slot pertence a uma classe base, a um wrapper do runtime ou a contratos distintos. Nenhuma dessas possibilidades e assumida nesta auditoria.

## 7. Integridade e seguranca

- Analise estatica de bytes e desmontagem.
- Nenhum executavel iniciado.
- Nenhuma DLL/OCX/ActiveX carregada, instanciada ou registrada.
- Nenhuma alteracao de Registry.
- Nenhum acesso ao banco/Neon e nenhuma execucao SQL/DML.
- Nenhum build ou teste executado.
- Nenhuma alteracao funcional em VB6, C# ou Python.
- Branch exclusiva mantida; `main` intocada.
